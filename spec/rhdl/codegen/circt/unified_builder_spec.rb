# frozen_string_literal: true

require 'spec_helper'
require 'circt'

RSpec.describe 'Shared typed construction' do
  let(:unannotated) do
    Class.new(CIRCT::Component) do
      input :a, width: 4
      input :b, width: 4
      output :sum, width: 5
      behavior { sum <= a + b }
    end
  end

  let(:annotated) do
    Class.new(CIRCT::Component) do
      input :a, width: 4, type: :uint
      input :b, type: uint(4)
      output :sum, type: uint(5)
      behavior { sum <= a + b }
    end
  end

  it 'checks native construction for both Ruby syntaxes and retains carry and source origins' do
    [unannotated, annotated].each do |generator|
      design = CIRCT.compile(generator, top: 'Sum', frontend: :ruby, fresh: true)
      expect(design.provenance).to include('frontend' => 'ruby', 'construction' => 'circt.construction.v2',
                                           'lowering' => 'firrtl')
      expect(design.firrtl.lines.first).to eq("FIRRTL version 7.0.0\n")
      expect(design.source_map).to eq('Sum' => :generated)
      expect(design.debug_map.resolve('sum').map { |s| File.basename(s.file) }).to include(File.basename(__FILE__))
      expect(design.top.ports.map { |p| [p.name.to_s, p.width] }).to eq([['a', 4], ['b', 4], ['sum', 5]])
      CIRCT::Session.open(design, backend: :interpreter) do |sim|
        16.times do |a|
          16.times { |b| sim.poke(:a, a).poke(:b, b).evaluate.expect(:sum, a + b) }
        end
      end
    end
  end

  it 'retains replayed FIRRTL and source paths without claiming a new typed build' do
    input = CIRCT.compile(annotated, top: 'Sum', frontend: :ruby, fresh: true).firrtl.dup
    replayed = CIRCT::Design.from_firrtl(input, top: 'Sum', files: [__FILE__, '(irb)'])
    expect(replayed.provenance).to include('frontend' => 'firrtl', 'lowering' => 'firrtl')
    expect(replayed.provenance).not_to have_key('construction')
    expect(replayed.source_map).to eq('Sum' => :source)
    expect(replayed.firrtl).to eq(input)
    expect(replayed.debug_map.resolve('sum').map { |s| File.basename(s.file) }).to include(File.basename(__FILE__))
    expect(input).not_to be_frozen
  end

  it 'exposes the verified hierarchy order without decoding every operation' do
    design = CIRCT.compile(CIRCT::HDL::FullAdder, frontend: :ruby, fresh: true)
    expect(CIRCT::Host).not_to receive(:definitions)
    expect(design.hierarchy_names).to be_frozen
    expect(design.hierarchy_names).to include(design.top_name)
    expect(design.hierarchy_names).to all(be_frozen)
    expect(design.hierarchy_names).to match_array(design.component_names.keys)
  end

  %i[unannotated annotated].product(%i[class instance]).each do |syntax, kind|
    it "exports the #{syntax} #{kind} through the existing Codegen API", timeout: 60 do
      generator = public_send(syntax)
      design = kind == :instance ? generator.new('adder') : generator
      expect(CIRCT::Codegen.firrtl(design, top_name: 'Sum')).to include('circuit Sum:')
      expect(CIRCT::Codegen.mlir(design, top_name: 'Sum')).to include('hw.module @Sum')
      expect(CIRCT::Codegen.verilog(design, top_name: 'Sum')).to match(/module Sum\b/)
    end
  end

  it 'rejects an older native host before assigning typed provenance or accepting its output' do
    allow(CIRCT::NativeCore).to receive(:request).and_call_original
    allow(CIRCT::NativeCore).to receive(:request).with('build', anything).and_wrap_original do |build, *args|
      build.call(*args).reject { |key, _| key == 'construction' }
    end
    [unannotated, annotated].each do |generator|
      expect { CIRCT.compile(generator, top: 'Sum', frontend: :ruby, fresh: true) }
        .to raise_error(CIRCT::FrontendError, /circt-host.*circt\.construction\.v2/)
    end
  end
end
