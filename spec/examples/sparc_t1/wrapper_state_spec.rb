# frozen_string_literal: true

require 'spec_helper'
load File.expand_path('../../../examples/sparc_t1/tools/verify-wrappers', __dir__)

RSpec.describe Chip8Wrappers do
  it 'follows the direct driver of q across generated names and vector widths' do
    %w[q_q q_reg state_2].each do |name|
      rtl = <<~SV
        reg unrelated;
        reg [4:0] #{name};
        // assign q = unrelated;
        assign q = #{name}; /* source location */
      SV
      expect(described_class.state_register('dff', rtl)).to eq(name)
    end
  end

  it 'rejects computed outputs, missing storage and multiple assignments' do
    ["assign q = ~state;", "assign q = wire_only;", "assign q = state;\nassign q = second;"].each do |logic|
      expect do
        described_class.state_register('dff', "reg state;\nreg second;\n#{logic}")
      end.to raise_error(/single register driving dff\.q/)
    end
  end
end
