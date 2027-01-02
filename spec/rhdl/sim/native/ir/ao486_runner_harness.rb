# frozen_string_literal: true

require 'rhdl/codegen'

# These components drive the real AO486 runner ABI from a small, deterministic
# bus master. Only the handshake and capture logic replace the CPU.
module AO486RunnerHarness
  PORTS = [
    ['clk', 'in', 1],
    ['rst_n', 'in', 1],
    ['a20_enable', 'in', 1],
    ['cache_disable', 'in', 1],
    ['interrupt_do', 'in', 1],
    ['interrupt_vector', 'in', 8],
    ['interrupt_done', 'out', 1],
    ['avm_address', 'out', 30],
    ['avm_writedata', 'out', 32],
    ['avm_byteenable', 'out', 4],
    ['avm_burstcount', 'out', 4],
    ['avm_write', 'out', 1],
    ['avm_read', 'out', 1],
    ['avm_waitrequest', 'in', 1],
    ['avm_readdatavalid', 'in', 1],
    ['avm_readdata', 'in', 32],
    ['dma_address', 'in', 24],
    ['dma_16bit', 'in', 1],
    ['dma_write', 'in', 1],
    ['dma_writedata', 'in', 16],
    ['dma_read', 'in', 1],
    ['dma_readdata', 'out', 16],
    ['dma_readdatavalid', 'out', 1],
    ['dma_waitrequest', 'out', 1],
    ['io_read_do', 'out', 1],
    ['io_read_address', 'out', 16],
    ['io_read_length', 'out', 3],
    ['io_read_data', 'in', 32],
    ['io_read_done', 'in', 1],
    ['io_write_do', 'out', 1],
    ['io_write_address', 'out', 16],
    ['io_write_length', 'out', 3],
    ['io_write_data', 'out', 32],
    ['io_write_done', 'in', 1]
  ].freeze

  def harness(drives = {}, &block)
    klass = Class.new(CIRCT::SequentialComponent)
    constants = {}
    PORTS.each do |name, direction, width|
      pin = name.to_sym
      klass.public_send(direction == 'in' ? :input : :output, pin, width: width)
      next if direction == 'in'

      value = drives.fetch(pin, 0)
      constants[pin] = [value, width] unless value == :dynamic
    end
    klass.behavior do
      constants.each { |pin, (value, width)| self[pin] <= lit(value, width: width) }
    end
    klass.class_eval(&block) if block
    klass.to_circt_design(top_name: 'ao486', fresh: true)
  end

  def signature_json(backend = :compiler)
    RHDL::Sim::Native::IR.sim_json(harness, backend: backend)
  end

  def read_harness(beats: 1, address: 0xF0000, code_address: 0x1000, code_request: false)
    harness(avm_address: address >> 2, avm_byteenable: 0xF, avm_burstcount: beats, avm_read: 1) do
      output :observed_word, width: 32
      if code_address
        output :memory_inst__icache_inst__readcode_address, width: 32
        behavior { memory_inst__icache_inst__readcode_address <= lit(code_address, width: 32) }
      end
      if code_request
        output :memory_inst__icache_inst__readcode_do
        behavior { memory_inst__icache_inst__readcode_do <= lit(1, width: 1) }
      end
      sequential(clock: :clk) { observed_word <= mux(avm_readdatavalid, avm_readdata, observed_word) }
    end
  end

  def read_harness_json(backend = :compiler, **options)
    RHDL::Sim::Native::IR.sim_json(read_harness(**options), backend: backend)
  end

  def io_read_harness_json(backend = :compiler, address: 0x61, once: false)
    design = harness(io_read_do: 1, io_read_address: address, io_read_length: 1) do
      output :observed_word, width: 32
      output :observed_done
      sequential clock: :clk do
        capture = once ? io_read_done & ~observed_done : io_read_done
        observed_word <= mux(capture, io_read_data, observed_word)
        observed_done <= mux(io_read_done, 1, observed_done)
      end
    end
    RHDL::Sim::Native::IR.sim_json(design, backend: backend)
  end
end
