# frozen_string_literal: true

require 'spec_helper'
require 'circt'

RSpec.describe 'Ruby hardware declarations' do
  it 'maps existing component names to the same frontend' do
    expect(CIRCT::Component).to equal(RHDL::Sim::Component)
    expect(CIRCT::Component).to equal(RHDL::HDL::Component)
    expect(CIRCT::SequentialComponent).to be < CIRCT::Component
  end

  it 'resolves unannotated, annotated and aggregate declarations per specialization' do
    generator = Class.new(CIRCT::Component) do
      parameter :bits, default: 5
      input :enable
      input :a, width: :bits
      input :b, type: :uint, width: :bits
      input :delta, type: sint(:bits)
      input :request, type: bundle(data: uint(:bits), valid: bool)
      wire :operand, type: uint(:bits)
      output :sum, width: -> { @bits + 1 }
      output :valid, type: bool

      behavior do
        operand <= mux(enable, a, request.data)
        sum <= operand + b
        valid <= request.valid & (delta < 0)
      end
    end
    [5, 2, 8, 5].each do |n|
      graph = generator.elaborate(bits: n)
      expect(graph.ports.fetch(:enable).width).to eq(1)
      expect(graph[:a].type).to be_compatible(graph[:b].type)
      expect(graph[:a].width).to eq(n)
      expect(graph[:delta].type).to be_signed
      expect(graph[:operand].width).to eq(n)
      expect(graph[:sum].width).to eq(n + 1)
      graph.simulate do |dut|
        expect(dut.backend).to eq(:graph)
        dut.poke(:request, data: 1, valid: 1).poke(:delta, -1).poke(:b, (1 << n) - 1)
        dut.evaluate.expect(:valid, 1).expect(:sum, 1 << n)
      end
    end
  end

  it 'preserves width, signedness and carry in Ruby, the default graph and compiled hardware' do
    component = Class.new(CIRCT::Component) do
      input :x, type: :sint, width: 4
      input :y, type: sint(4)
      input :distance, width: 2
      output :sum, type: uint(5)
      output :lt
      output :shifted, width: 8
      behavior do
        sum <= (x + y).as_uint
        lt <= (x < y)
        shifted <= (x >> distance).resize(8).as_uint
      end
    end
    definition = component.elaborate
    reference = component.from_definition(definition, backend: :ruby)
    graph = component.from_definition(definition)
    expect([reference.backend, graph.backend]).to eq(%i[ruby graph])
    CIRCT::Session.open(definition.compile, backend: :interpreter) do |native|
      (-8..7).to_a.product([-8, -1, 0, 7], (0..3).to_a) do |x, y, shift|
        [reference, graph].each { |dut| dut.poke(:x, x).poke(:y, y).poke(:distance, shift).evaluate }
        native.poke(:x, x & 15).poke(:y, y & 15).poke(:distance, shift).evaluate
        [reference, graph, native].each do |sim|
          sim.expect(:sum, (x + y) & 31).expect(:lt, x < y ? 1 : 0).expect(:shifted, (x >> shift) & 255)
        end
      end
    end
  ensure
    graph&.close
  end

  it 'inherits the addition rule and executes it once, independently of instances and backends' do
    calls = []
    family = Class.new(CIRCT::Component) do
      define_singleton_method(:add) do |lhs, rhs|
        calls << [lhs.width, rhs.width]
        lhs.add_wrap(rhs)
      end
    end
    leaf = Class.new(family) do
      module_name 'Leaf'
      parameter :bits, default: 4
      input :a, width: :bits
      input :b, type: uint(:bits)
      output :normal, width: 5
      output :full, width: 5
      output :wrapped, width: 5
      behavior do
        normal <= a + b
        full <= a.add_full(b)
        wrapped <= a.add_wrap(b)
      end
    end
    parent = Class.new(CIRCT::Component) do
      input :type, width: 4
      input :other, width: 4
      output :result, width: 5
      output :carry, width: 5
      output :small, width: 5
      instance :left, leaf
      instance :right, leaf
      port :type => [:left, :a]
      port :other => [:left, :b]
      port :other => [:right, :a]
      port :type => [:right, :b]
      port [:left, :normal] => :result
      port [:left, :full] => :carry
      port [:right, :wrapped] => :small
    end

    graph = parent.elaborate(top_name: 'Paired')
    expect(calls).to eq([[4, 4]])
    left, right = graph.children.values
    expect(left).to equal(right)
    first, second = Array.new(2) { parent.from_definition(graph) }
    first.poke(:type, 15).poke(:other, 1).evaluate
    second.poke(:type, 3).poke(:other, 4).evaluate.expect(:result, 7)
    first.expect(:result, 0).expect(:small, 0).expect(:carry, 16)
    design = CIRCT.compile(first, frontend: :ruby, fresh: true)
    expect_typed_ruby_design(design)
    expect(design.hierarchy_names).to contain_exactly('Leaf', 'Paired')
    [design, graph.compile].each do |unit|
      CIRCT::Session.open(unit, backend: :interpreter) do |sim|
        sim.poke(:type, 15).poke(:other, 1).evaluate
        sim.expect(:result, 0).expect(:small, 0).expect(:carry, 16)
      end
    end
    expect(calls).to eq([[4, 4]])
  end

  it 'rejects conflicting declarations and invalid operators during elaboration' do
    expect do
      Class.new(CIRCT::Component) { input :a, type: sint(5), width: 4 }.elaborate
    end.to raise_error(ArgumentError, /width/i)
    parent = Class.new(CIRCT::Component) do
      input :a, width: 4
      output :q, width: 5
      behavior { q <= a + 1 }
    end
    recursive = Class.new(parent) { def self.add(lhs, rhs) = lhs + rhs }
    expect { recursive.elaborate }.to raise_error(ArgumentError, /recursive.*dsl_spec.rb/i)
    non_hardware = Class.new(parent) { def self.add(*) = 7 }
    expect { non_hardware.elaborate }.to raise_error(ArgumentError)
    foreign = parent.elaborate[:a]
    wrong_owner = Class.new(parent) { define_singleton_method(:add) { |*| foreign } }
    expect { wrong_owner.elaborate }.to raise_error(ArgumentError)
  end
end
