# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../../examples/sparc64/utilities/integration/programs'

RSpec.describe 'SPARC64 RTL Wishbone reference', slow: true, timeout: 3600 do
  include Sparc64IntegrationSupport
  include Sparc64WishboneProtocol

  it 'preserves every acknowledged transfer and both strand witnesses across resets and run batch sizes' do
    skip_unless_program_toolchain!
    runner = build_parity_runner(artifact: :staged_verilog_verilator)
    sparc64_benchmark_names.each do |name|
      # Start the reference on an unused board. The reused board below
      # fetches beyond the end of shorter programs in the same cache line.
      # Reloading that program twice on one board can hide stale RAM.
      cold = build_parity_runner(artifact: :staged_verilog_verilator)
      reference = expect_benchmark_trace!(cold, name)
      expect(reference.each_cons(2).all? { |a, b| a.fetch(:cycle) < b.fetch(:cycle) }).to be(true)
      expect(reference.last).to include(op: :write, addr: Sparc64IntegrationSupport::MAILBOX_STATUS_ADDR,
                                         sel: 0xff, write_data: 1)
      program = runner.load_benchmark(name)
      expect(runner.cycle_count).to eq(0)
      expect(runner.wishbone_trace).to be_empty
      result = runner.run_until_complete(max_cycles: program.max_cycles, batch_cycles: 257)
      expect(result.except(:wishbone_trace)).to include(completed: true, timeout: false, unmapped_accesses: [])
      actual = normalize_wishbone_trace(runner.wishbone_trace)
      expect_acknowledgments!(reference, actual, "#{name} after reset")
      expect(actual.last.fetch(:cycle)).to eq(result.fetch(:cycles) - 1)
    end
  end
end
