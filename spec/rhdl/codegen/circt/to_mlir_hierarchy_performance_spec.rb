# frozen_string_literal: true

require 'spec_helper'
require 'circt'

RSpec.describe 'Elaboration and native submission' do
  it 'retains shared operands by index even for an exponentially large expression tree' do
    depth = 1024
    component = Class.new(CIRCT::Component) do
      input :x, width: 8
      output :y, width: 8
      behavior do
        t = x
        depth.times { t = t.add_wrap(t) }
        y <= t
      end
    end

    definition = component.elaborate(top_name: 'Doubling')
    items = definition.native_graph.fetch(:modules).fetch(0).fetch(:items)
    expect(items.size).to eq(depth + 2)
    previous = 0
    items.drop(2).each_with_index do |op, i|
      expect(op).to include(name: :add_wrap, args: [previous, previous])
      previous = i + 2
    end
    expect(definition.compile.hierarchy_names).to eq(['Doubling'])
    component.from_definition(definition).poke(:x, 1).evaluate.expect(:y, 0)
  end

  it 'shares one computed value across several sequential targets' do
    component = Class.new(CIRCT::SequentialComponent) do
      input :clk
      input :x, width: 8
      output :a, width: 4
      output :b, width: 4
      sequential clock: :clk do
        nibble = x[7..4]
        a <= nibble
        b <= nibble
      end
    end

    definition = component.elaborate(top_name: 'Pair')
    items = definition.native_graph.fetch(:modules).first.fetch(:items)
    expect(items.count { |op| op[:name] == :bits }).to eq(1)
    CIRCT::Session.open(definition.compile, backend: :interpreter) do |sim|
      sim.poke(:x, 0xb3).step(:clk).expect(:a, 11).expect(:b, 11)
    end
  end

  it 'submits each specialization once and links child interfaces across fragment boundaries' do
    executions = []
    stage = Class.new(CIRCT::Component) do
      parameter :index, default: 0
      input :x, width: 8
      output :y, width: 8
      behavior do
        executions << index
        y <= x ^ index
      end
    end
    chain = Class.new(CIRCT::Component) do
      input :x, width: 8
      output :y, width: 8
      behavior do
        value = x
        65.times do |i|
          child = instance(:"stage_#{i}", stage, index: i)
          child.x <= value
          value = child.y
        end
        y <= value
      end
    end
    requests = []
    allow(RHDL::Codegen::CIRCT::NativeCore).to receive(:request).and_wrap_original do |method, op, payload|
      requests << payload if op == 'build'
      method.call(op, payload)
    end

    definition = chain.elaborate(top_name: 'Chain')
    names = definition.native_graph.fetch(:modules).map { |mod| mod.fetch(:name) }
    design = definition.compile
    expect(design.hierarchy_names).to match_array(names)
    expect(names.uniq.size).to eq(66)
    expect(requests.map { |r| r[:format] }.uniq).to eq(['circt.construction.v2'])
    expect(requests.last.fetch(:header).fetch(:names)).to eq(names)
    fragments = requests.select { |r| r[:fragment] }
    expect(fragments.map { |r| r[:modules].size }).to eq([32, 32, 2])
    expect(fragments.flat_map { |r| r[:modules].map { |m| m[:name] } }).to eq(names)
    expect(fragments.last[:dependencies].map { |d| d['name'] }).to match_array(names.first(64))
    result = (0...65).reduce(0x42, :^)
    chain.from_definition(definition).poke(:x, 0x42).evaluate.expect(:y, result)
    CIRCT::Session.open(design, backend: :interpreter) do |sim|
      sim.poke(:x, 0x42).evaluate.expect(:y, result)
    end
    expect(executions).to match_array(0...65)
  end
end
