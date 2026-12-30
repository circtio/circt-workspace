# frozen_string_literal: true

require 'spec_helper'

module Sparc64TriangleSupport
  def run_guest
    runner.run_until_complete(max_cycles: program.max_cycles, batch_cycles: 4096)
  end

  def word(addr)
    runner.read_memory(addr, 8).pack('C*').unpack1('Q>')
  end

  def check_row_stores(writes, address, published)
    4.times do |i|
      stores = writes.fetch(address + (8 * i))
      expect(stores).to contain_exactly(have_attributes(sel: 0xff, cycle: be < published.cycle))
    end
  end

  def row_publication(writes, row)
    index = row / 2
    published = writes.fetch(row.even? ? 0x1048 : 0x1068).fetch(index)
    expect(published.write_data).to eq(index + 1)
    published
  end

  def framebuffer_row(address)
    runner.read_memory(address, 32).pack('C*').unpack1('H*').hex
  end

  def check_framebuffer(writes)
    row = 1 << 128
    128.times do |y|
      address = 0x2000 + (32 * y)
      expect(framebuffer_row(address)).to eq(row)
      check_row_stores(writes, address, row_publication(writes, y))
      row = (row << 1) ^ (row >> 1)
    end
  end

  def check_completion(result, trace)
    expect(result.except(:wishbone_trace)).to include(
      completed: true, timeout: false, cycles: 94_039, mailbox_status: 1, mailbox_value: 128, unmapped_accesses: []
    )
    expect(trace.size).to eq(22_859)
    expect(trace.last).to have_attributes(op: :write, addr: 0x1000, cycle: result[:cycles] - 1)
  end

  def check_core_mailbox(core, base)
    expect(word(base) & 0x3f01).to eq((core << 10) | 1)
    expect(word(base + 24)).to eq(64)
  end

  def check_core_results(writes)
    result_cycle = writes.fetch(0x1008).first.cycle
    2.times do |core|
      base = 0x1040 + (32 * core)
      check_core_mailbox(core, base)
      expect(writes.fetch(base + 24).first.cycle).to be < result_cycle
    end
  end

  def checksum_offset(core)
    table = images.program_bytes.index([0x1451_4514_5145_1451, 0xa28a_28a2_8a28_a28a].pack('Q>*'))
    expect(table).not_to be_nil
    core.zero? ? table : table + 15
  end

  def load_bad_checksum(core)
    damaged = images.program_bytes.dup
    index = checksum_offset(core)
    damaged.setbyte(index, damaged.getbyte(index) ^ 1)
    runner.runner.load_images(boot_image: images.boot_bytes, program_image: damaged)
  end

  def check_checksum_failure(core)
    expect(run_guest.except(:wishbone_trace)).to include(
      completed: true, timeout: false, mailbox_status: 0xffff_ffff_ffff_ffff, mailbox_value: 0, unmapped_accesses: []
    )
    expect(word(0x1058 + (32 * core))).to eq(0)
  end

  def run_with_one_core(active)
    boot = images.boot_bytes.dup
    boot[active * 32, 16] = Array.new(4, 0x3080_0000).pack('N*') # ba,a .
    runner.runner.load_images(boot_image: boot, program_image: images.program_bytes)
    runner.run_until_complete(max_cycles: 5000)
  end

  def check_unclaimed_rows(active)
    counts = [word(0x1048), word(0x1068)]
    expect(counts[active]).to be_positive
    expect(counts[1 - active]).to eq(0)
  end
end

RSpec.describe 'SPARC64 dual-core triangle', slow: true, timeout: 3600 do
  include Sparc64IntegrationSupport
  include Sparc64TriangleSupport

  let(:runner) { build_parity_runner(artifact: :staged_verilog_verilator) }
  let(:program) { runner.load_benchmark(:dual_core_triangle) }
  let(:images) { runner.builder.build(program) }

  before { skip_unless_program_toolchain! }

  it 'publishes the row count after all four framebuffer writes and verifies each core before completion' do
    result = run_guest
    trace = runner.wishbone_trace
    check_completion(result, trace)
    writes = trace.select { |event| event.op == :write }.group_by(&:addr)
    check_framebuffer(writes)
    check_core_results(writes)
  end

  2.times do |core|
    it "rejects a mismatch in the #{core.zero? ? 'high' : 'low'} half of core #{core}'s checksum" do
      load_bad_checksum(core)
      check_checksum_failure(core)
    end

    it "leaves half the rows unclaimed when only core #{core} runs" do
      result = run_with_one_core(core)
      expect(result.except(:wishbone_trace)).to include(timeout: true, mailbox_status: 0, mailbox_value: 0)
      check_unclaimed_rows(core)
    end
  end
end
