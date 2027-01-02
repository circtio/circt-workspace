# frozen_string_literal: true

require 'spec_helper'
require 'rhdl'
require 'open3'
require 'tmpdir'

RSpec.describe 'CIRCT combinational feedback', timeout: 30 do
  def simulate(mlir, inputs)
    design = RHDL::Codegen::CIRCT::Design.from_mlir(mlir)
    from_plan = trace_feedback(design, inputs)
    expect(trace_feedback(design.runtime_json, inputs)).to eq(from_plan)
    from_plan
  end

  def trace_feedback(payload, inputs)
    sim = RHDL::Sim::Native::IR::Simulator.new(payload, backend: :interpreter)
    inputs.map do |a, b|
      sim.poke('a', a)
      sim.poke('b', b)
      sim.evaluate
      sim.peek('out')
    end
  ensure
    sim&.close
  end

  def decoder(&block)
    Class.new(CIRCT::Component) do
      input :a
      input :b
      output :out, width: 2
      wire :word, width: 2
      behavior(&block)
      behavior { out <= word }
    end.to_mlir_hierarchy(top_name: 'decode', fresh: true)
  end

  def check_decoder(mlir)
    expect(simulate(mlir, [[0, 0], [1, 0], [0, 1], [1, 1]])).to eq([0, 1, 2, 3])
    return unless HdlToolchain.which('arcilator')

    Dir.mktmpdir('decode') do |dir|
      _, errors, status = Open3.capture3('arcilator', '-o', File.join(dir, 'decode.ll'), stdin_data: mlir)
      expect(status).to be_success, errors
    end
  end

  it 'removes dead feedback after masked writes cover every bit' do
    check_decoder(decoder do
      first = mux(a, (word & 2) | 1, word & 2)
      word <= mux(b, (first & 1) | 2, first & 1)
    end)
  end

  it 'removes dead feedback when each slice of a word is replaced' do
    check_decoder(decoder do
      first = mux(a, cat(word[1], 1), cat(word[1], 0))
      word <= mux(b, cat(1, first[0]), cat(0, first[0]))
    end)
  end

  it 'keeps a held bit when a second write overwrites only the other bit' do
    mlir = decoder do
      first = mux(a, lit(1, width: 2), word)
      word <= mux(b, cat(1, first[0]), cat(0, first[0]))
    end
    expect(simulate(mlir, [[0, 1], [1, 0], [0, 1], [0, 0]])).to eq([2, 1, 3, 1])
  end

  it 'retains reset priority after one-bit latch muxes fold to AND and OR' do
    mlir = <<~MLIR
      hw.module @latch(in %a: i1, in %b: i1, out out: i1) {
        %on = hw.constant true
        %allow = comb.xor %b, %on : i1
        %set = comb.or %a, %held : i1
        %held = comb.and %allow, %set : i1
        hw.output %held : i1
      }
    MLIR
    vectors = [[1, 0], [0, 0], [1, 1], [0, 0], [1, 0], [0, 1]]
    expect(simulate(mlir, vectors)).to eq([1, 1, 0, 0, 1, 0])
    raised = RHDL::Codegen.raise_circt_components(mlir, strict: true)
    expect(raised).to be_success
    rebuilt = raised.components.fetch('latch').to_circt_design(fresh: true)
    expect(trace_feedback(rebuilt, vectors)).to eq([1, 1, 0, 0, 1, 0])
    unstable = mlir.sub('comb.or %a, %held', 'comb.xor %a, %held')
    expect { RHDL::Codegen::CIRCT::Design.from_mlir(unstable).flat }
      .to raise_error(RHDL::Codegen::CIRCT::TypedView::Unsupported, /combinational cycle/)
  end

  it 'routes disjoint bus slices through named wires and rejects a real loop on one lane' do
    mlir = <<~MLIR
      hw.module @scan(in %a: i1, in %b: i1, out out: i1) {
        %source = comb.extract %bus from 0 : (i2) -> i1
        %other = comb.xor %source, %b : i1
        %lanes = comb.concat %other, %a : i1, i1
        %alias = hw.wire %lanes name "inside" : i2
        %bus = hw.wire %alias name "outside" : i2
        %y = comb.extract %bus from 1 : (i2) -> i1
        hw.output %y : i1
      }
    MLIR
    expect(simulate(mlir, [[0, 0], [0, 1], [1, 0], [1, 1]])).to eq([0, 1, 1, 0])
    unstable = mlir.sub('%bus from 0', '%bus from 1')
    expect { RHDL::Codegen::CIRCT::Design.from_mlir(unstable).flat }
      .to raise_error(RHDL::Codegen::CIRCT::TypedView::Unsupported, /combinational cycle/)
  end

  it 'retains a real hold path through nested muxes when importing an internal wire' do
    mlir = <<~MLIR
      hw.module @latch(in %a: i1, in %b: i1, out out: i1) {
        %on = hw.constant true
        %off = hw.constant false
        %set = comb.mux %a, %on, %held : i1
        %held = comb.mux %b, %off, %set : i1
        hw.output %held : i1
      }
    MLIR
    expect(simulate(mlir, [[1, 0], [0, 0], [1, 1], [0, 0]])).to eq([1, 1, 0, 0])
  end
end
