# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../../examples/sparc64/utilities/integration/programs'

RSpec.describe 'SPARC64 original RTL and source-raised Ruby', slow: true do
  include Sparc64IntegrationSupport
  include Sparc64WishboneProtocol

  RHDL::Examples::SPARC64::Integration::Programs.all.map(&:name).each do |program_name|
    Sparc64WishboneProtocol::CANDIDATES.each do |artifact|
      it "matches exact acknowledged Wishbone traces for #{program_name} on #{artifact}", timeout: 10_800 do
        skip_unless_program_toolchain!
        candidate = build_parity_runner(artifact: artifact)
        baseline = build_parity_runner(artifact: :staged_verilog_verilator)
        actual = expect_benchmark_trace!(candidate, program_name)
        reference = expect_benchmark_trace!(baseline, program_name)
        expect_acknowledgments!(reference, actual, "#{program_name} #{artifact}")
      end
    end
  end
end
