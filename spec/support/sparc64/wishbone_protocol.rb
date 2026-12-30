# frozen_string_literal: true

# Compare physical bus transactions rather than a final guest checksum. A
# single failed transfer is much easier to diagnose than a multi-MB array diff.
module Sparc64WishboneProtocol
  CANDIDATES = %i[rhdl_ir_compiler rhdl_mlir_arcilator rhdl_verilog_verilator].freeze

  def expect_acknowledgments!(reference, actual, label)
    expect(reference).not_to be_empty
    expect(actual.length).to eq(reference.length), "#{label}: expected #{reference.length} transfers, got #{actual.length}"
    reference.each_index do |index|
      next if actual[index] == reference[index]

      expect(actual[index]).to eq(reference[index]),
        "#{label} transaction #{index}: expected #{reference[index]}, got #{actual[index]}"
    end
  end
end
