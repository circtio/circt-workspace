# frozen_string_literal: true

require 'spec_helper'
require 'rhdl'

RSpec.describe RHDL::Codegen::CIRCT::Design, '#register_driver' do
  it 'follows only direct aliases from an exported pin to the storage cell' do
    design = RHDL::HDL::Register.to_circt_design(parameters: { width: 9 })
    storage = design.flat.regs.fetch(0)
    expect(storage.width).to eq(9)
    expect(design.register_driver(:q)).to eq(storage.name)
    expect(design.register_driver(storage.name)).to eq(storage.name)
  end

  it 'rejects unknown signals, live inputs and combinational outputs' do
    design = RHDL::HDL::BitwiseNot.to_circt_design
    %w[unknown a y].each do |pin|
      expect { design.register_driver(pin) }.to raise_error(ArgumentError, /#{pin}/)
    end
  end

  it 'rejects multiple drivers and alias cycles instead of picking a write target' do
    ir = RHDL::Codegen::CIRCT::IR
    design = described_class.allocate
    assigns = [%w[loop next], %w[next loop], %w[ambiguous q], %w[ambiguous other]].map do |target, source|
      ir::Assign.new(target: target, expr: ir::Signal.new(name: source, width: 8))
    end
    allow(design).to receive(:flat).and_return(double(regs: [double(name: 'q')], assigns: assigns))
    expect { design.register_driver('loop') }.to raise_error(ArgumentError, /loop/)
    expect { design.register_driver('ambiguous') }.to raise_error(ArgumentError, /ambiguous/)
  end
end
