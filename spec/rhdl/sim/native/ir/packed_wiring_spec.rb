# frozen_string_literal: true

require 'spec_helper'
require 'circt'

module RHDL
  module SpecFixtures
    # Each bus passes its peer's high bits back through its own low bits.
    # The word-level dependency graph cycles, but no bit feeds itself.
    class PackedWiring < RHDL::Sim::Component
      input :a, width: 3
      input :b, width: 3
      output :left, width: 6
      output :right, width: 6
      output :combined, width: 6
      wire :copy, width: 6
      include RHDL::DSL::Behavior

      behavior do
        combined <= cat(left[2..0], right[2..0])
        left <= cat(a[2], a[1..0], right[5..3])
        right <= cat(b[2], b[1..0], copy[5..3])
        copy <= left
      end
    end
  end
end

RSpec.describe 'CIRCT packed bus dependencies' do
  def cross_buffers(low_feedback: false)
    buffer = stub_const('LaneBuffer', Class.new(CIRCT::Component) do
      input :din, width: 4
      output :dout, width: 4
      behavior { dout <= din }
    end)
    stub_const('LanePair', Class.new(CIRCT::Component) do
      input :a, width: 2
      input :b, width: 2
      output :x, width: 4
      output :y, width: 4
      wire :x_in, width: 4
      wire :y_in, width: 4
      instance :left_buffer, buffer
      instance :right_buffer, buffer
      port :x_in => [:left_buffer, :din]
      port :y_in => [:right_buffer, :din]
      port [:left_buffer, :dout] => :x
      port [:right_buffer, :dout] => :y
      behavior do
        x_in <= cat(a, low_feedback ? y[1..0] : y[3..2])
        y_in <= cat(b, x[1..0])
      end
    end)
  end

  it 'traces disjoint packed fields through two transparent child buffers' do
    definition = cross_buffers.elaborate
    ruby = definition.klass.from_definition(definition, backend: :ruby)
    design = definition.compile
    expect(design.top.instances.map { |i| i.name.to_s }).to contain_exactly('left_buffer', 'right_buffer')
    expect(design.provenance.fetch('latches')).to be_empty
    expect(CIRCT.compile(design.firrtl, frontend: :firrtl).bytecode).to eq(design.bytecode)
    CIRCT::Session.open(design, backend: :interpreter) do |sim|
      [0, 1, 2, 3].repeated_permutation(2) do |a, b|
        [ruby, sim].each do |dut|
          dut.poke(:a, a).poke(:b, b).evaluate
          dut.expect(:x, (a << 2) | b).expect(:y, (b << 2) | b)
        end
      end
    end
  end

  it 'still rejects packed feedback on the same bits across child buffers' do
    expect { cross_buffers(low_feedback: true).to_circt_design(fresh: true) }
      .to raise_error(ArgumentError, /combinational cycle/i)
  end

  it 'emits independent slice connections that also pass the external FIRRTL frontend' do
    design = RHDL::SpecFixtures::PackedWiring.to_circt_design(fresh: true)
    expect(design.provenance.fetch('latches')).to be_empty
    rebuilt = CIRCT.compile(design.firrtl, frontend: :firrtl)
    expect(rebuilt.bytecode).to eq(design.bytecode)
  end

  it 'follows a slice spanning several fields and a narrowing alias' do
    component = Class.new(RHDL::Sim::Component) do
      input :hi, width: 3
      input :lo, width: 2
      wire :copy, width: 4
      output :x, width: 5
      output :y, width: 4
      behavior do
        x <= cat(hi[2..1], hi[0], y[3..2])
        y <= cat(lo, copy[3..2])
        copy <= x
      end
    end
    design = component.to_circt_design(top_name: 'Crossing', fresh: true)
    RHDL::Sim::Session.open(design, backend: :interpreter) do |sim|
      8.times do |hi|
        4.times do |lo|
          sim.poke(:hi, hi).poke(:lo, lo).evaluate
          expect(sim.peek(:x)).to eq((hi << 2) | lo)
          expect(sim.peek(:y)).to eq((lo << 2) | (hi & 3))
        end
      end
    end
  end

  it 'follows deep alias chains without consuming the Ruby call stack' do
    chain = Class.new(CIRCT::Component) do
      input :data
      output :q, width: 2
      8000.times { |i| wire :"n_#{i}", width: 2 }
      behavior do
        7999.times { |i| self[:"n_#{i}"] <= self[:"n_#{i + 1}"] }
        n_7999 <= cat(data, n_0[1])
        q <= n_7999
      end
    end
    definition = chain.elaborate
    source = definition.export(:firrtl).fetch('text')
    expect(source).to include('cat(data, data)')
    dut = chain.from_definition(definition)
    [0, 1].each { |d| expect(dut.poke(:data, d).evaluate.peek(:q)).to eq(d * 3) }
  end

  it 'continues to reject a packed connection that feeds a bit back to itself' do
    component = Class.new(RHDL::Sim::Component) do
      input :a
      output :x, width: 2
      output :y, width: 2
      behavior do
        x <= cat(a, y[0])
        y <= cat(a, x[0])
      end
    end
    expect { component.to_circt_design(top_name: 'Loop', fresh: true) }
      .to raise_error(ArgumentError, /combinational cycle/i)
  end

  %i[interpreter jit compiler].each do |backend|
    %i[plan json].each do |input|
      it "propagates independent slices in one #{backend} evaluation from #{input}" do
        design = RHDL::SpecFixtures::PackedWiring.to_circt_design
        payload = input == :plan ? design : design.runtime_json
        sim = RHDL::Sim::Native::IR::Simulator.new(payload, backend: backend)
        [[3, 5], [7, 0], [2, 6]].each do |a, b|
          sim.poke('a', a)
          sim.poke('b', b)
          sim.evaluate
          expect(sim.peek('combined')).to eq((b << 3) | a)
          expect(sim.peek('left')).to eq((a << 3) | b)
          expect(sim.peek('right')).to eq((b << 3) | a)
        end
      ensure
        sim&.close if sim.respond_to?(:close)
      end
    end
  end
end
