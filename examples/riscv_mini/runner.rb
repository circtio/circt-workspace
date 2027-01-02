# frozen_string_literal: true

require 'circt'
require 'open3'
require 'rhdl/codegen/source/component_tree'

module RiscvMini
  # TestConfig.scala's ISA suite. Excludes fence_i and timer, which upstream
  # also leaves disabled. No guest cross-compiler is required.
  USER = %w[simple add addi auipc and andi sb sh sw lb lbu lh lhu lui lw beq bge bgeu blt bltu bne
            j jal jalr or ori sll slli slt slti sra srai sub xor xori].freeze
  MACHINE = %w[sbreak scall illegal ma_fetch ma_addr csr].freeze
  ISA = (USER.map { |name| "rv32ui-p-#{name}" } + MACHINE.map { |name| "rv32mi-p-#{name}" }).freeze
  SMOKE = %w[rv32ui-p-simple rv32ui-p-add rv32ui-p-lw rv32ui-p-sb rv32ui-p-beq rv32ui-p-jalr].freeze

  # The candidate loads only editable Ruby files. Neither the Chisel compiler
  # nor raw FIRRTL/MLIR participates in this build.
  def self.core(ruby_dir)
    RHDL::Codegen::Source::ComponentTree.load(ruby_dir).const_get(:Core, false)
  end

  def self.design(ruby_dir)
    design = core(ruby_dir).to_circt_design(top_name: 'Core', fresh: true)
    raise 'Expected generated Ruby modules throughout Core' unless design.source_map.values.uniq == [:generated]

    design
  end

  # Run the same pin sequence on the Ruby hierarchy, without compiling it.
  # Start each program with fresh registers and memory, as for the RTL oracle.
  class RubyPins
    def self.open(core)
      yield new(core.from_definition(core.elaborate, backend: :ruby))
    end

    def initialize(dut)
      @dut = dut
    end

    def backend = @dut.backend

    def poke(name, value)
      @dut.inputs.fetch(name).set(value)
      self
    end

    def peek(name)
      @dut.outputs.fetch(name).get
    end

    def evaluate
      @dut.propagate
      self
    end
    alias commit evaluate
  end

  class Runner
    FIELDS = %w[cycle i_valid pc i_abort d_valid address mask write_data d_abort tohost].freeze
    MASK = (1 << 20) - 1

    def initialize(model, oracle, session: CIRCT::Session)
      @session = session
      @model = model
      @oracle = oracle
    end

    def verify(name)
      raise ArgumentError, "Unknown riscv-mini ISA test #{name}" unless ISA.include?(name)

      path = File.join(__dir__, 'reference', 'tests', "#{name}.hex")
      limit = name == 'rv32ui-p-simple' ? 100 : 15_000
      out, err, status = Open3.capture3(@oracle, path, limit.to_s)
      raise "#{name} reference failure: #{err} #{out.lines.last}" unless status.success?

      expected = out.lines.map { |line| line.split.map { |n| Integer(n, 10) } }
      unless expected.first&.slice(1, 2) == [1, 0x200] && expected.last.last == 1 && expected.size <= limit
        raise "#{name} invalid reference trace"
      end

      @session.open(@model) do |sim|
        execute(sim, path, expected, name)
      end
      { cycles: expected.size, writes: expected.count { |event| !event[6].zero? }, tohost: expected.last.last }
    end

    private

    def execute(sim, path, expected, name)
      # Match CoreTests.scala: separate 1M-word Harvard images, independent
      # one-cycle responses and four little-endian write enables.
      instructions = File.readlines(path, chomp: true).reject(&:empty?).flat_map do |row|
        raise "Malformed 128-bit hex row in #{path}" unless row.match?(/\A[0-9a-fA-F]{32}\z/)

        word = Integer(row, 16)
        Array.new(4) { |i| (word >> (32 * i)) & 0xffff_ffff }
      end
      data = instructions.each_with_index.to_h { |value, index| [index, value] }
      sim.poke(:io_host_fromhost_valid, 0).poke(:io_host_fromhost_bits, 0)
      iresp = dresp = 0
      (-4...expected.size).each do |cycle|
        active = cycle.negative? ? 0 : 1
        sim.poke(:clock, 0).poke(:reset, 1 - active)
        sim.poke(:io_icache_resp_valid, active).poke(:io_icache_resp_bits_data, iresp)
        sim.poke(:io_dcache_resp_valid, active).poke(:io_dcache_resp_bits_data, dresp).evaluate
        pc = sim.peek(:io_icache_req_bits_addr)
        address = sim.peek(:io_dcache_req_bits_addr)
        inst = sim.peek(:io_icache_req_valid)
        req = sim.peek(:io_dcache_req_valid)
        mask = req.zero? ? 0 : sim.peek(:io_dcache_req_bits_mask)
        lanes = 4.times.sum { |index| mask[index].zero? ? 0 : 0xff << (8 * index) }
        write = sim.peek(:io_dcache_req_bits_data) & lanes
        index = (address >> 2) & MASK
        iresp = instructions.fetch((pc >> 2) & MASK, 0)
        dresp = data.fetch(index, 0)
        data[index] = (dresp & ~lanes) | write unless mask.zero?

        unless cycle.negative?
          actual = [cycle, inst, inst.zero? ? 0 : pc, sim.peek(:io_icache_abort),
                    req, req.zero? ? 0 : address, mask, write, sim.peek(:io_dcache_abort), sim.peek(:io_host_tohost)]
          compare(name, cycle, expected.fetch(cycle), actual)
        end
        sim.poke(:clock, 1).commit
      end
    end

    def compare(name, cycle, expected, actual)
      return if expected == actual

      differences = FIELDS.zip(expected, actual).filter_map do |signal, want, got|
        "#{signal}: expected #{want}, observed #{got}" unless want == got
      end
      raise "#{name} cycle #{cycle}: #{differences.join(', ')}"
    end
  end
end
