# frozen_string_literal: true

require 'spec_helper'
require 'circt'
require 'tmpdir'

RSpec.describe 'Verified hardware MLIR from Ruby' do
  it 'records the same source locations and hashes for real and linked paths' do
    old = ENV['CIRCT_WORKSPACE_ROOT']
    Dir.mktmpdir do |root|
      checkout = File.join(File.realpath(root), 'project')
      link = File.join(root, 'linked')
      FileUtils.mkdir_p(File.join(checkout, 'rtl'))
      File.symlink(checkout, link)
      ENV['CIRCT_WORKSPACE_ROOT'] = link
      source = "input :x, width: 3\noutput :y, width: 3\nbehavior { y <= x ^ 5 }\n"
      File.write(File.join(checkout, 'rtl/foo.rb'), source)
      designs = [checkout, link].map do |path|
        component = Class.new(CIRCT::Component)
        component.class_eval(source, File.join(path, 'rtl/foo.rb'), 1)
        unit = CIRCT.compile(component, frontend: :ruby, top: 'foo', fresh: true)
        expect(unit.debug_map.to_h.fetch('files')).to include('rtl/foo.rb' => Digest::SHA256.hexdigest(source))
        expect(unit.debug_map.resolve('y').map { |loc| [loc.file, loc.line] }).to include(['rtl/foo.rb', 3])
        unit
      end
      expect(designs.map(&:bytecode).uniq.size).to eq(1)
    end
  ensure
    ENV['CIRCT_WORKSPACE_ROOT'] = old
  end

  it 'resolves later instance outputs, reversed input bindings and unused child pins' do
    child = Class.new(CIRCT::Component) do
      parameter :bits, default: 1
      input :lhs, width: :bits
      input :rhs, type: uint(:bits)
      output :diff, width: :bits
      output :borrow
      behavior do
        diff <= lhs - rhs
        borrow <= (lhs < rhs)
      end
    end
    parent = Class.new(CIRCT::Component) do
      %i[a b c].each { |name| input name, width: 8 }
      output :q, width: 8
      instance :outer, child, bits: 8
      instance :inner, child, bits: 8
      port :c => [:outer, :rhs]
      port [:inner, :diff] => [:outer, :lhs]
      port :b => [:inner, :rhs]
      port :a => [:inner, :lhs]
      port [:outer, :diff] => :q
    end
    design = CIRCT.compile(parent, frontend: :ruby, top: 'Subtractions')
    expect(design.hierarchy_names.length).to eq(2)
    expect(design.top_instances.keys.map(&:to_s)).to contain_exactly('outer', 'inner')
    expect(design.top_instances.values.uniq.size).to eq(1)
    text = CIRCT.compile(design.mlir, frontend: :mlir, top: design.top_name)
    binary = CIRCT.compile(design.bytecode, frontend: :mlir, top: design.top_name)
    [design, text, binary].each do |unit|
      CIRCT::Session.open(unit, backend: :interpreter) do |sim|
        [[3, 5, 7], [255, 0, 200], [111, 222, 145]].each do |a, b, c|
          sim.poke(:a, a).poke(:b, b).poke(:c, c).evaluate.expect(:q, (a - b - c) & 255)
        end
      end
    end
  end

  it 'preserves width, hold, truncation and reset across FIRRTL and bytecode replay' do
    generator = Class.new(CIRCT::SequentialComponent) do
      input :clk
      input :rst_n
      input :en
      input :x, width: 8
      output :q, width: 8
      output :negative
      sequential clock: :clk, reset: :rst_n, reset_values: { q: 0xfe } do
        q <= mux(en, q + x, q)
      end
      behavior { negative <= (q.as_sint < 0) }
    end
    design = CIRCT.compile(generator, frontend: :ruby, top: 'Accumulator')
    expect(design.mlir).to include('hw.module', 'seq.firreg')
    [design, CIRCT.compile(design.firrtl, frontend: :firrtl),
     CIRCT.compile(design.bytecode, frontend: :mlir)].each do |unit|
      CIRCT::Session.open(unit, backend: :interpreter) do |sim|
        sim.reset(:rst_n, clock: :clk, active_low: true).expect(:q, 254).expect(:negative, 1)
        sim.poke(:x, 13).poke(:en, 0).step(:clk).expect(:q, 254)
        sim.poke(:en, 1).step(:clk).expect(:q, 11).expect(:negative, 0)
      end
    end
  end
end
