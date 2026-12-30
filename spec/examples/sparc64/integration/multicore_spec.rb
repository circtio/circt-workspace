# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../../examples/sparc64/utilities/integration/programs'

RSpec.describe 'SPARC64 physical dual-core execution', slow: true, timeout: 3600 do
  include Sparc64IntegrationSupport
  include Sparc64WishboneProtocol
  include Sparc64Multicore

  before { skip_unless_program_toolchain! }

  it 'starts fresh on sequential single-core, dual-core and corrupted dual-core images' do
    runner = build_parity_runner(artifact: :staged_verilog_verilator)
    expect_benchmark_trace!(runner, :game_of_life)
    execute_dual!(runner)
    execute_dual!(runner, corrupt: true)
  end

  [0, 1].each do |active_core|
    it "cannot complete with only core #{active_core} running" do
      execute_one_core!(build_parity_runner(artifact: :staged_verilog_verilator), active_core)
    end
  end

  Sparc64WishboneProtocol::CANDIDATES.each do |artifact|
    budget = artifact == :rhdl_ir_compiler ? 3 * 3600 : 3600
    it "matches every staged RTL Wishbone acknowledgment on #{artifact}", timeout: budget do
      candidate = build_parity_runner(artifact: artifact)
      baseline = build_parity_runner(artifact: :staged_verilog_verilator)
      expect_multicore_match!(baseline, candidate, artifact)

      # Reuse each backend after both strands have run, then elect and
      # park again. This exposes stale completion or privilege state.
      reference = expect_benchmark_trace!(baseline, :game_of_life)
      actual = expect_benchmark_trace!(candidate, :game_of_life)
      expect_acknowledgments!(reference, actual, "#{artifact} after reset")
    end
  end
end
