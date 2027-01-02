# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'FIRRTL instance bindings' do
  let(:child) do
    stub_const('BindingInverter', Class.new(RHDL::Sim::Component) do
      input :d
      output :y
      behavior { y <= ~d }
    end)
  end
  let(:parent) { stub_const('BindingParent', Class.new(RHDL::Sim::Component)) }

  it 'keeps a parent pin distinct from a child output and all its consumers' do
    parent.input :a
    parent.output :u__y
    parent.output :z
    parent.output :restored
    parent.instance :u, child
    parent.instance :v, child
    parent.port :a => [:u, :d]
    parent.port [:u, :y] => :z
    parent.port [:u, :y] => [:v, :d]
    parent.port [:v, :y] => :restored
    parent.behavior { u__y <= a }

    reference = RubyReference.build(parent)
    design = parent.to_circt_design(fresh: true)
    RHDL::Sim::Session.open(design, backend: :interpreter) do |sim|
      [1, 0].each do |bit|
        reference.set_input(:a, bit)
        reference.propagate
        sim.poke(:a, bit).evaluate
        outputs = %i[u__y z restored]
        expect(outputs.map { |pin| sim.peek(pin) }).to eq(outputs.map { |pin| reference.get_output(pin) })
      end
    end
  end

  it 'reserves inputs and private wire names before allocating child outputs' do
    parent.input :u__y
    parent.input :_u__y
    parent.output :z
    parent.instance :u, child
    parent.port :u__y => [:u, :d]
    parent.port [:u, :y] => :z
    design = parent.to_circt_design(fresh: true)
    RHDL::Sim::Session.open(design, backend: :interpreter) do |sim|
      [1, 0].each do |bit|
        sim.poke(:u__y, bit).poke(:_u__y, bit).evaluate
        expect(sim.peek(:z)).to eq(1 - bit)
      end
    end
  end

  it 'allows a parent to intentionally expose an output with its flattened child name' do
    parent.input :a
    parent.output :u__y
    parent.instance :u, child
    parent.port :a => [:u, :d]
    parent.port [:u, :y] => :u__y
    design = parent.to_circt_design(fresh: true)
    RHDL::Sim::Session.open(design, backend: :interpreter) do |sim|
      [1, 0].each do |bit|
        sim.poke(:a, bit).evaluate
        expect(sim.peek(:u__y)).to eq(1 - bit)
      end
    end
  end

  it 'rejects a port that would change a public instance name' do
    parent.input :u
    parent.output :z
    parent.instance :u, child
    parent.port :u => [:u, :d]
    parent.port [:u, :y] => :z
    expect { parent.to_circt_design(fresh: true) }.to raise_error(ArgumentError, /instance.*port.*\bu\b/i)
  end
end
