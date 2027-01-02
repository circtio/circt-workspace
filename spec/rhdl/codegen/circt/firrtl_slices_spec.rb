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
    ruby = RubyReference.build(component)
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

  it 'retains distinct inclusive and exclusive endpoints in a shared definition' do
    component = Class.new(CIRCT::Component) do
      input :a, width: 8
      output :joined, width: 13
      behavior { joined <= cat(a[7..4], a[7...4], a[4...5], a[4..5], a[4...7]) }
    end
    definition = component.elaborate
    slices = definition.items.select { |op| op[:name] == :bits }
    expect(slices.map { |op| op.fetch(:params) }).to eq([[7, 4], [7, 5], [4, 4], [5, 4], [6, 4]])
    source = definition.export(:firrtl).fetch('text')
    slices.each do |op|
      hi, lo = op.fetch(:params)
      expect(source).to include("bits(a, #{hi}, #{lo})")
    end
  end

  it 'rejects an empty exclusive slice during both Ruby evaluation and fresh compilation' do
    component = Class.new(CIRCT::Component) do
      input :a, width: 8
      output :q
      behavior { q <= a[3...3] }
    end
    expect { RubyReference.build(component).propagate }.to raise_error(ArgumentError, /empty.*slice/i)
    expect { component.to_circt_design(top_name: 'Empty', fresh: true) }.to raise_error(ArgumentError, /empty.*slice/i)
  end
end
