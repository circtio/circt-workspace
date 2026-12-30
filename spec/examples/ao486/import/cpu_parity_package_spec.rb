# frozen_string_literal: true

require 'spec_helper'

require_relative '../../../../examples/ao486/utilities/import/cpu_importer'

RSpec.describe 'AO486 Ruby CPU package' do
  def require_ir_backend!
    backend = AO486SpecSupport::IRBackendHelper.preferred_ir_backend
    skip 'IR compiler/JIT backend unavailable' unless backend

    backend
  end

  it 'builds a parity package that issues the reset-vector code fetch with cache disabled', timeout: 240 do
    backend = require_ir_backend!
    package = AO486SpecSupport::ParityPackage.load
    plan = RHDL::Sim::Native::IR.compiled_plan(package.design, backend: backend)
    sim = RHDL::Sim::Native::IR::Simulator.new(plan, backend: backend, input_format: :plan)

    {
      'a20_enable' => 1,
      'cache_disable' => 1,
      'interrupt_do' => 0,
      'interrupt_vector' => 0,
      'avm_waitrequest' => 0,
      'avm_readdatavalid' => 0,
      'avm_readdata' => 0,
      'dma_address' => 0,
      'dma_16bit' => 0,
      'dma_write' => 0,
      'dma_writedata' => 0,
      'dma_read' => 0,
      'io_read_data' => 0,
      'io_read_done' => 0,
      'io_write_done' => 0
    }.each { |name, value| sim.poke(name, value) }

    sim.poke('clk', 0)
    sim.poke('rst_n', 0)
    sim.evaluate
    sim.poke('clk', 1)
    sim.tick

    readcode_request = nil
    avalon_request = nil
    160.times do |cycle|
      sim.poke('clk', 0)
      sim.poke('rst_n', 1)
      sim.evaluate
      sim.poke('clk', 1)
      sim.poke('rst_n', 1)
      sim.tick

      if sim.peek('memory_inst__icache_inst__readcode_do') == 1
        readcode_request ||= [cycle + 1, sim.peek('memory_inst__icache_inst__readcode_address')]
      end
      if sim.peek('avm_read') == 1
        avalon_request ||= [cycle + 1, sim.peek('avm_address'), sim.peek('avm_burstcount')]
      end
      break if readcode_request && avalon_request
    end

    expect(readcode_request).to match([be_between(101, 159), 0xFFFE0])
    expect(avalon_request).to match([be_between(101, 159), 0x3FFF8, 8])
  ensure
    sim&.close
  end
end
