# frozen_string_literal: true

require 'spec_helper'

RSpec.describe RHDL::Debug::SignalProbe do
  let(:wire) { RHDL::Sim::Wire.new("test_signal", width: 8) }
  let!(:probe) { RHDL::Debug::SignalProbe.new(wire, name: "test_probe") }  # Use let! for eager evaluation

  it 'records signal transitions' do
    wire.set(10)
    wire.set(20)
    wire.set(30)

    expect(probe.history.size).to eq(3)
    expect(probe.history.map(&:last)).to eq([10, 20, 30])
  end

  it 'samples declared wires and child pins from their own live frame' do
    child = stub_const('ObservedChild', Class.new(CIRCT::Component) do
      input :d, width: 4
      wire :shifted, width: 4
      output :q, width: 4
      behavior do
        shifted <= d << 1
        q <= shifted
      end
    end)
    top = Class.new(CIRCT::Component) do
      input :x, width: 4
      output :y, width: 4
      instance :cell, child
      port :x => [:cell, :d]
      port [:cell, :q] => :y
    end
    circuit = top.new
    cell = circuit.subcomponents.fetch(:cell)
    live = cell.internal_signals.fetch(:shifted)
    trace = described_class.new(live)
    [2, 2, 7].each do |value|
      circuit.set_input(:x, value)
      circuit.propagate
      expect(cell.inputs.fetch(:d).get).to eq(value)
      expect(cell.get_output(:q)).to eq(value * 2)
      expect(trace.current_value).to eq(live.value.to_i).and eq(value * 2)
    end
    expect(live.bit(3)).to eq(1)
    expect(trace.history.map(&:last)).to eq([4, 14])
  end

  it 'tracks current value' do
    wire.set(42)
    expect(probe.current_value).to eq(42)
  end

  it 'can be enabled and disabled' do
    probe.disable!
    wire.set(100)
    expect(probe.history).to be_empty

    probe.enable!
    wire.set(200)
    expect(probe.history.size).to eq(1)
  end

  it 'clears history' do
    wire.set(10)
    wire.set(20)
    expect(probe.history.size).to eq(2)

    probe.clear!
    expect(probe.history).to be_empty
  end

  it 'counts transitions' do
    wire.set(1)
    wire.set(2)
    wire.set(3)
    expect(probe.transitions).to eq(3)
  end

  it 'generates waveform string' do
    wire.set(1)
    wire.set(0)
    wire.set(1)
    waveform = probe.to_waveform(width: 20)
    expect(waveform).to be_a(String)
    expect(waveform.length).to be > 0
  end
end
