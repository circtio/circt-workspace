# frozen_string_literal: true

require 'spec_helper'
require 'circt'

module RHDL
  module SpecFixtures
    class FirrtlStream < RHDL::Sim::Bundle
      field :data, width: 8, direction: :output
      field :valid, direction: :output
      field :ready, direction: :input
    end

    class FirrtlPair < RHDL::Sim::Component
      input_vec :pair, count: 2, width: 8
      input_bundle :stream, FirrtlStream
      behavior do
        stream_data <= pair_0 ^ pair_1
        stream_valid <= stream_ready
      end
    end

    class FirrtlPortTop < RHDL::Sim::Component
      input_vec :args, count: 2, width: 8
      output_vec :values, count: 2, width: 8
      output_bundle :incoming, FirrtlStream
      instance :pair_logic, FirrtlPair
      port :args_0 => [:pair_logic, :pair_0]
      port :args_1 => [:pair_logic, :pair_1]
      port :incoming_valid => [:pair_logic, :stream_ready]
      port [:pair_logic, :stream_data] => :values_0
      port [:pair_logic, :stream_valid] => :incoming_ready
      behavior { values_1 <= incoming_data }
    end
  end
end

RSpec.describe 'FIRRTL aggregate ports' do
  it 'distinguishes negative parameters from positive values with the same low bits on replay' do
    component = Class.new(RHDL::Sim::Component) do
      parameter :delta, default: -7
      parameter :size, default: 9
      parameter :bias, default: -((1 << 74) + 3)
      input :a, width: 8
      output :y, width: 8
      behavior { y <= a }
    end
    design = component.to_circt_design(top_name: 'Offsets', fresh: true)
    [design, CIRCT.compile(design.firrtl, frontend: :firrtl), CIRCT.compile(design.mlir, frontend: :mlir)].each do |compiled|
      expect(compiled.top.parameters).to eq(delta: -7, size: 9, bias: -((1 << 74) + 3))
    end
  end

  it 'keeps a parameter visible when a vector or bundle shares its name' do
    component = Class.new(RHDL::Sim::Component) do
      parameter :lanes, default: 2
      parameter :stream, default: 3
      input_vec :lanes, count: :lanes, width: 8
      input_bundle :stream, RHDL::SpecFixtures::FirrtlStream
      behavior do
        stream_data <= lanes[param(:lanes) - 1]
        stream_valid <= stream_ready
      end
    end
    reference = RubyReference.build(component, lanes: 4)
    expect(reference.parameter_values).to eq(lanes: 4, stream: 3)
    reference.set_input(:lanes_3, 0xa7)
    reference.propagate
    design = CIRCT.compile(reference, frontend: :ruby, top: 'SharedName')
    expect(design.top.parameters).to eq(lanes: 4, stream: 3)
    RHDL::Sim::Session.open(design, backend: :interpreter) do |sim|
      sim.poke(:lanes_3, 0xa7).evaluate
      expect([reference.get_output(:stream_data), sim.peek(:stream_data)]).to eq([0xa7, 0xa7])
    end
  end

  it 'resolves dependent computed defaults with the current instance parameters' do
    component = Class.new(RHDL::Sim::Component) do
      parameter :rows, default: 1
      parameter :bits, default: -> { @rows * 3 }
      parameter :lanes, default: -> { @bits + 1 }
      input_vec :words, count: :lanes, width: :bits
      input :index, width: 3
      output :result, width: :bits
      behavior { result <= words[index] }
    end

    expect(component._ports.first.width).to eq(3)
    expect(component._ports(rows: 2).first.width).to eq(6)
    reference = RubyReference.build(component, rows: 2)
    design = component.to_circt_design(top_name: 'Computed', parameters: { rows: 2 }, fresh: true)
    expect(design.firrtl).to include('input words: UInt<6>[7]')
    expect(design.top.parameters).to eq(rows: 2, bits: 6, lanes: 7)
    reference.set_input(:words_6, 59)
    reference.set_input(:index, 6)
    reference.propagate
    RHDL::Sim::Session.open(design, backend: :interpreter) do |sim|
      sim.poke(:words_6, 59).poke(:index, 6).evaluate
      expect([reference.get_output(:result), sim.peek(:result)]).to eq([59, 59])
    end
  end

  it 'rejects a newly expanded lane that would shadow an existing pin' do
    component = Class.new(RHDL::Sim::Component) do
      parameter :lanes, default: 2
      input_vec :words, count: :lanes, width: 8
      input :words_3, width: 2
      output :z, width: 8
      behavior { z <= words_3 }
    end
    expect(component.new('reference').inputs.fetch(:words_3).width).to eq(2)
    expect { component.new('reference', lanes: 4) }.to raise_error(ArgumentError, /conflicting.*words_3/i)
    expect { component.to_circt_design(top_name: 'Collision', parameters: { lanes: 4 }) }
      .to raise_error(ArgumentError, /conflicting.*words_3/i)
  end

  it 'checks fixed aggregate names in either order and retains repeated scalar declarations' do
    component = Class.new(RHDL::Sim::Component) do
      input :en
      input :en
      input_vec :words, count: 2
    end
    design = component.to_circt_design(top_name: 'Repeated')
    expect(design.interface.map(&:name)).to contain_exactly('en', 'words_0', 'words_1')
    component.input :stream_data, width: 8
    component.input_bundle :stream, RHDL::SpecFixtures::FirrtlStream
    expect { component.new('reference') }.to raise_error(ArgumentError, /conflicting.*stream_data/i)
  end

  it 'keeps the Ruby pin names when bundle fields need FIRRTL escaping' do
    fields = Class.new(RHDL::Sim::Bundle) do
      field :flip, width: 8, direction: :input
      field :'1st', width: 8, direction: :output
      field :'$ready', direction: :input
    end
    component = Class.new(RHDL::Sim::Component) do
      input_bundle :bus, fields
      behavior { bus_1st <= bus_flip }
    end
    reference = RubyReference.build(component)
    design = component.to_circt_design(top_name: 'EscapedFields', fresh: true)
    expect(design.interface.map(&:name)).to match_array((reference.inputs.keys + reference.outputs.keys).map(&:to_s))
    RHDL::Sim::Session.open(design, backend: :interpreter) do |sim|
      sim.poke(:bus_flip, 0xa7).evaluate
      expect(sim.peek(:bus_1st)).to eq(0xa7)
    end
  end

  it 'keeps vector indices and mixed-direction fields through the hierarchy and scalarizes the simulation pins' do
    design = RHDL::SpecFixtures::FirrtlPortTop.to_circt_design(fresh: true)
    expect(design.firrtl).to include('input args: UInt<8>[2]', 'output values: UInt<8>[2]',
                                      'input incoming: { data: UInt<8>, valid: UInt<1>, flip ready: UInt<1> }',
                                      'output stream: { data: UInt<8>, valid: UInt<1>, flip ready: UInt<1> }')
    expect(design.firrtl).to include('connect pair_logic.pair[0], args[0]',
                                      'connect pair_logic.stream.ready, incoming.valid')
    expect(design.interface.map(&:name)).to contain_exactly(
      'args_0', 'args_1', 'values_0', 'values_1', 'incoming_data', 'incoming_valid', 'incoming_ready'
    )
    RHDL::Sim::Session.open(design, backend: :interpreter) do |sim|
      sim.poke(:args_0, 0x33).poke(:args_1, 0x55).poke(:incoming_data, 0xab)
      [0, 1].each do |valid|
        sim.poke(:incoming_valid, valid).evaluate
        expect([sim.peek(:values_0), sim.peek(:values_1), sim.peek(:incoming_ready)]).to eq([0x66, 0xab, valid])
      end
    end
  end

  it 'resolves lane count and width on each elaboration, including the Ruby reference' do
    component = Class.new(RHDL::Sim::Component) do
      parameter :lanes, default: 2
      parameter :bits, default: 4
      input_vec :words, count: :lanes, width: :bits
      input :index, width: 3
      output :result, width: :bits
      behavior { result <= words[index] }
    end

    [1, 4, 2].each do |lanes|
      params = { lanes: lanes, bits: 9 }
      chip = RubyReference.build(component, **params)
      design = component.to_circt_design(top_name: 'Select', parameters: params, fresh: true)
      expect(design.firrtl).to include("input words: UInt<9>[#{lanes}]")
      expect(chip.inputs.keys).to contain_exactly(:index, *lanes.times.map { |i| :"words_#{i}" })
      expect(design.interface.map(&:name)).to match_array((chip.inputs.keys + chip.outputs.keys).map(&:to_s))
      RHDL::Sim::Session.open(design, backend: :interpreter) do |sim|
        lanes.times do |index|
          pin = :"words_#{index}"
          chip.set_input(pin, 256 + index)
          sim.poke(pin, 256 + index)
        end
        8.times do |i|
          sim.poke(:index, i).evaluate
          chip.set_input(:index, i)
          chip.propagate
          expected = 256 + [i, lanes - 1].min
          expect([chip.get_output(:result), sim.peek(:result)]).to eq([expected, expected])
        end
      end
    end
  end
end
