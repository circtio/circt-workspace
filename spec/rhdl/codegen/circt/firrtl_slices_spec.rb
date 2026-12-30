# frozen_string_literal: true

require 'spec_helper'
require 'circt'

RSpec.describe 'Ruby and FIRRTL bit slices' do
  it 'excludes the final endpoint in either direction on signals, expressions and locals' do
    component = Class.new(CIRCT::Component) do
      input :a, width: 8
      output :q, width: 8
      output :packed, width: 10
      output :computed, width: 6
      behavior do
        q <= a[7...4]
        packed <= cat(a[4...7], a[4..7], a[7...4])
        word = local(:word, a ^ 0xa5, width: 8)
        computed <= cat((a ^ 0xa5)[7...4], word[4...7])
      end
    end
    ruby = component.new('reference')
    design = component.to_circt_design(top_name: 'Slices', fresh: true)
    CIRCT::Session.open(design, backend: :interpreter) do |sim|
      [0x80, 0x10, 0x00, 0xa5, 0xff].each do |a|
        ruby.set_input(:a, a)
        ruby.propagate
        sim.poke(:a, a).evaluate
        flipped = a ^ 0xa5
        expected = { q: a >> 5, packed: (((a >> 4) & 7) << 7) | ((a >> 4) << 3) | (a >> 5),
                     computed: ((flipped >> 5) << 3) | ((flipped >> 4) & 7) }
        expected.each { |pin, value| expect([ruby.get_output(pin), sim.peek(pin)]).to eq([value, value]) }
      end
    end
  end

  it 'keeps exclusive and inclusive cache entries distinct for the same endpoints' do
    [RHDL::Synth::SignalProxy.new(:a, 8), RHDL::DSL::Behavior::BehaviorSignalRef.new(:a, width: 8)].each do |a|
      cache = {}
      expect(a[7..4].to_ir(cache)).to have_attributes(range: 7..4, width: 4)
      expect(a[7...4].to_ir(cache)).to have_attributes(range: 7..5, width: 3)
      expect(a[4...5].to_ir(cache)).to have_attributes(range: 4..4, width: 1)
      expect(a[4..5].to_ir(cache)).to have_attributes(range: 4..5, width: 2)
    end
  end

  it 'uses the same endpoints for standalone DSL signal references' do
    signal = RHDL::DSL::SignalRef.new(:a, width: 8)
    expect(signal[7...4].to_verilog).to eq('a[7:5]')
    expect(signal[4...7].to_verilog).to eq('a[6:4]')
    expect(signal[7..4].to_verilog).to eq('a[7:4]')
  end

  it 'rejects an empty exclusive slice during both Ruby evaluation and fresh compilation' do
    component = Class.new(CIRCT::Component) do
      input :a, width: 8
      output :q
      behavior { q <= a[3...3] }
    end
    expect { component.new('reference').propagate }.to raise_error(ArgumentError, /empty.*slice/i)
    expect { component.to_circt_design(top_name: 'Empty', fresh: true) }.to raise_error(ArgumentError, /empty.*slice/i)
  end
end
