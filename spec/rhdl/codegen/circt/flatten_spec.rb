# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'Native hierarchy projection' do
  let(:ir) { RHDL::Codegen::CIRCT::IR }

  it 'rejects conflicting definitions before flattening' do
    repeated = "hw.module @child() { hw.output }\n" * 2
    expect { CIRCT.compile(repeated, frontend: :mlir, top: 'child') }
      .to raise_error(ArgumentError, /redefinition|already defined|duplicate/i)
  end

  it 'projects the verified hierarchy with bridge signals and optional prefixes' do
    child = Class.new(CIRCT::Component) do
      module_name 'child'
      input :a, width: 8
      output :y, width: 8
      behavior { y <= a.add_wrap(1) }
    end
    top = Class.new(CIRCT::Component) do
      input :a, width: 8
      output :y, width: 8
      instance :u, child
      port :a => [:u, :a]
      port [:u, :y] => :y
    end
    design = top.to_circt_design(top_name: 'top')
    flat = design.flat

    expect(flat.name).to eq('top')
    expect(flat.instances).to eq([])
    expect(flat.ports.map { |port| [port.name.to_s, port.direction.to_s] }).to eq(
      [%w[a in], %w[y out]]
    )
    expect(flat.nets.map { |net| net.name.to_s }).to include('u__a', 'u__y')

    child_assign = flat.assigns.find { |assign| assign.target.to_s == 'u__y' }
    expect(child_assign).not_to be_nil
    expect(child_assign.expr).to be_a(ir::BinaryOp)
    expect(child_assign.expr.left).to be_a(ir::Signal)
    expect(child_assign.expr.left.name.to_s).to eq('u__a')

    input_bridge = flat.assigns.find { |assign| assign.target.to_s == 'u__a' }
    expect(input_bridge).not_to be_nil
    expect(input_bridge.expr).to be_a(ir::Signal)
    expect(input_bridge.expr.name.to_s).to eq('a')

    output_bridge = flat.assigns.find { |assign| assign.target.to_s == 'y' }
    expect(output_bridge).not_to be_nil
    expect(output_bridge.expr).to be_a(ir::Signal)
    expect(output_bridge.expr.name.to_s).to eq('u__y')

    nested = design.flat(prefix: 'inner__')
    expect(nested.ports).to be_empty
    expect(nested.nets.map(&:name)).to include('inner__a', 'inner__y', 'inner__u__y')
    expect(design.flat(prefix: 'inner').nets.map(&:name)).to eq(nested.nets.map(&:name))
    expect(CIRCT::Design.runtime_module(design)).to equal(flat)
    expect(CIRCT::Design.runtime_module(flat)).to equal(flat)
  end
end
