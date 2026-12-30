# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../../examples/sparc64/utilities/integration/programs'

RSpec.describe 'SPARC64 dual-core triangle', slow: true, timeout: 3600 do
  include Sparc64IntegrationSupport
  include Sparc64WishboneProtocol

  let(:runner) { build_parity_runner(artifact: :staged_verilog_verilator) }
  let(:program) { RHDL::Examples::SPARC64::Integration::Programs.fetch(:dual_core_triangle) }
  let(:images) { runner.builder.build(program) }

  before { skip_unless_program_toolchain! }

  def run_guest(machine)
    machine.run_until_complete(max_cycles: program.max_cycles, batch_cycles: 4096)
  end

  def word(machine, addr)
    machine.read_memory(addr, 8).pack('C*').unpack1('Q>')
  end

  def check_row_stores(writes, address, row, published)
    4.times do |i|
      stores = writes.fetch(address + (8 * i))
      expect(stores.size).to eq(1)
      expect(stores.first.sel).to eq(0xff)
      expect(stores.first.write_data).to eq((row >> (64 * (3 - i))) & 0xffff_ffff_ffff_ffff)
      expect(stores.first.cycle).to be < published.cycle
    end
  end

  def check_framebuffer(machine, writes)
    row = 1 << 128
    128.times do |y|
      address = 0x2000 + (32 * y)
      expect(machine.read_memory(address, 32).pack('C*').unpack1('H*').hex).to eq(row)
      published = writes.fetch(y.even? ? 0x1048 : 0x1068).fetch(y / 2)
      expect(published.write_data).to eq(1 + (y / 2))
      check_row_stores(writes, address, row, published)
      row = (row << 1) ^ (row >> 1)
    end
  end

  def execute_triangle!(machine)
    machine.load_benchmark(program)
    result = run_guest(machine)
    expect(result.except(:wishbone_trace)).to include(
      completed: true, timeout: false, cycles: 94_039, mailbox_status: 1, mailbox_value: 128, unmapped_accesses: []
    )
    trace = machine.wishbone_trace
    expect(trace.size).to eq(22_859)
    writes = trace.select { |event| event.op == :write }.group_by(&:addr)
    expect(trace.last).to have_attributes(op: :write, addr: 0x1000, cycle: result[:cycles] - 1)
    check_framebuffer(machine, writes)
    [0, 1].each do |core|
      base = 0x1040 + (32 * core)
      expect(word(machine, base) & 0x3f01).to eq((core << 10) | 1)
      expect(word(machine, base + 24)).to eq(64)
      expect(writes.fetch(base + 24).first.cycle).to be < writes.fetch(0x1008).first.cycle
    end
    trace
  end

  it 'matches all Rule 90 rows and staged RTL acknowledgments on rhdl_verilog_verilator', timeout: 10_800 do
    candidate = build_parity_runner(artifact: :rhdl_verilog_verilator)
    expect(runner.runner.source_kind).to eq(:staged_verilog)
    expect(candidate.runner.source_kind).to eq(:rhdl_verilog)
    reference = execute_triangle!(runner)
    actual = execute_triangle!(candidate)
    expect_acknowledgments!(reference, actual, 'dual_core_triangle')
  end

  it 'rejects a mismatch in either half of the two 64-bit checksums' do
    bytes = images.program_bytes
    table = bytes.index([0x1451_4514_5145_1451, 0xa28a_28a2_8a28_a28a].pack('Q>*'))
    expect(table).not_to be_nil
    [table, table + 15].each_with_index do |index, core|
      damaged = bytes.dup
      damaged.setbyte(index, bytes.getbyte(index) ^ 1)
      runner.runner.load_images(boot_image: images.boot_bytes, program_image: damaged)
      expect(run_guest(runner).except(:wishbone_trace)).to include(
        completed: true, timeout: false, mailbox_status: 0xffff_ffff_ffff_ffff, mailbox_value: 0, unmapped_accesses: []
      )
      expect(word(runner, 0x1058 + (32 * core))).to eq(0)
    end
  end

  it 'leaves half the rows unclaimed when either core stays at the reset vector' do
    [0, 1].each do |active|
      boot = images.boot_bytes.dup
      boot[active * 32, 16] = Array.new(4, 0x3080_0000).pack('N*') # ba,a .
      runner.runner.load_images(boot_image: boot, program_image: images.program_bytes)
      result = runner.run_until_complete(max_cycles: 5000)
      expect(result.except(:wishbone_trace)).to include(timeout: true, mailbox_status: 0, mailbox_value: 0)
      counts = [word(runner, 0x1048), word(runner, 0x1068)]
      expect(counts[active]).to be_positive
      expect(counts[1 - active]).to eq(0)
    end
  end
end
