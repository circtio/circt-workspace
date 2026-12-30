# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require 'circt'
require 'circt/raise'

RSpec.describe 'FIRRTL compiler boundary' do
  let(:core) { RHDL::Codegen::CIRCT }
  let(:source) do
    <<~FIR
      FIRRTL version 5.1.0
      circuit Mask:
        public module Mask:
          input d: UInt<8>
          output y: UInt<8>
          connect y, xor(d, UInt<8>(170)) @[example.rb 19:1]
    FIR
  end

  it 'lowers external text with its source location and keeps an immutable copy' do
    data = source.dup
    unit = CIRCT.compile(data, frontend: :firrtl)
    data.replace('overwritten')
    expect(unit.firrtl).to eq(source)
    expect(unit.firrtl).to be_frozen
    expect(unit.top_name).to eq('Mask')
    expect(unit.mlir).to include('hw.module @Mask', 'comb.xor')
    expect(unit.bytecode).to start_with("ML\xefR".b)
    expect(unit.debug_map.resolve(:y).map { |s| [s.file, s.line] }).to include(['example.rb', 19])
    expect(unit.provenance.fetch('frontend')).to eq('firrtl')
    expect(CIRCT.compile(unit.bytecode, frontend: :mlir).top_name).to eq('Mask')
  end

  it 'lets firtool infer widths and lower conditional CHIRRTL memory ports' do
    text = <<~FIR
      FIRRTL version 5.1.0
      circuit File:
        public module File:
          input clk: Clock
          input write: UInt<1>
          input addr: UInt<2>
          input data: UInt<8>
          output q: UInt<8>
          wire result: UInt
          cmem words: UInt<8>[4]
          read mport r = words[addr], clk
          connect result, r
          connect q, result
          when write:
            write mport w = words[addr], clk
            connect w, data
    FIR
    unit = CIRCT.compile(text, frontend: :firrtl)
    expect(unit.firrtl).to eq(text)
    expect(unit.top.memories.map { |mem| [mem.depth, mem.width] }).to eq([[4, 8]])
    CIRCT::Session.open(unit, backend: :interpreter) do |sim|
      sim.poke(:clk, 0).poke(:addr, 1).poke(:data, 0xa5).poke(:write, 1).evaluate.step(:clk).expect(:q, 0xa5)
      sim.poke(:addr, 2).poke(:data, 0x7c).step(:clk).expect(:q, 0x7c)
      sim.poke(:addr, 1).poke(:write, 0).step(:clk).expect(:q, 0xa5)
    end
  end

  it 'uses the declared circuit as the default top even with other public roots' do
    text = source.sub('circuit Mask:', <<~FIR.chomp)
      ; circuit Decoy:
      circuit Mask :
        public module Spare:
          input a: UInt<4>
          output y: UInt<4>
          connect y, a
    FIR
    entry = CIRCT.compile(text, frontend: :firrtl)
    expect(entry.top_name).to eq('Mask')
    expect(entry.hierarchy.keys).to eq(['Mask'])
    expect(CIRCT.compile(text, frontend: :firrtl, top: 'Spare').top_name).to eq('Spare')
  end

  it 'retains external definitions verbatim when supplied in the FIRRTL input' do
    text = <<~FIR
      FIRRTL version 5.1.0
      circuit Top:
        extmodule BlackBox:
          input a: UInt<1>
          output y: UInt<1>
          defname = ExternalInverter
        public module Top:
          input a: UInt<1>
          output y: UInt<1>
          inst box of BlackBox
          connect box.a, a
          connect y, box.y
    FIR
    entry = CIRCT.compile(text, frontend: :firrtl)
    expect(entry.hierarchy.values.select(&:external?).size).to eq(1)
    expect(entry.firrtl).to eq(text)
    expect { entry.executable! }.to raise_error(ArgumentError, /Unbound/)
  end

  it 'rejects malformed FIRRTL and missing tops before execution' do
    expect { CIRCT.compile(source.sub('xor(d,', 'xor(missing,'), frontend: :firrtl) }
      .to raise_error(CIRCT::FrontendError, /firtool.*missing/m)
    expect { CIRCT.compile(source, frontend: :firrtl, top: 'Other') }
      .to raise_error(ArgumentError, /Other/)
  end

  it 'uses emitted FIRRTL as the compiler input, independent of the direct HW writer' do
    expect(core::MLIR).not_to receive(:generate_module)
    expect(core::MLIR).not_to receive(:generate)
    component = CIRCT::HDL::HalfAdder
    unit = CIRCT.compile(component, frontend: :ruby, fresh: true)
    expect(unit.provenance).to include('frontend' => 'ruby', 'lowering' => 'firrtl')
    expect(unit.firrtl).to start_with('FIRRTL version')
    expect(component.to_firrtl).to eq(unit.firrtl)
    expect(CIRCT.compile(unit.firrtl, frontend: :firrtl).bytecode).to eq(unit.bytecode)
    expect(unit.source_map.values.uniq).to eq([:generated])
  end

  it 'regenerates hardware from raised Ruby without the imported MLIR as a shortcut' do
    original = CIRCT.compile(source, frontend: :firrtl)
    result = CIRCT::Raise.to_components(original, strict: true)
    expect(result.success?).to be(true), result.diagnostics.inspect
    raised = result.components.fetch('Mask')
    regenerated = CIRCT.compile(raised, frontend: :ruby, top: 'Again', fresh: true)
    expect(regenerated.firrtl).to include('circuit Again')
    expect(regenerated.provenance.fetch('lowering')).to eq('firrtl')
    expect(regenerated.fingerprint).not_to eq(original.fingerprint)
    expect(regenerated.mlir).to include('hw.module @Again', 'comb.xor')
  end

  it 'lets exports and live instances request the same fresh Ruby elaboration' do
    component = CIRCT::HDL::HalfAdder
    instance = component.new('adder')
    expect(component).not_to receive(:cached_imported_circt_module)
    expect(core::MLIR).not_to receive(:generate_module)
    compiled = CIRCT.compile(instance, frontend: :ruby, fresh: true, top: 'Adder')
    expect(compiled.firrtl).to eq(component.to_firrtl(top_name: 'Adder', fresh: true))
    expect(compiled.firrtl).to eq(component.to_firrtl_hierarchy(top_name: 'Adder', fresh: true))
    expect { CIRCT.compile(instance, frontend: :ruby, fresh: true, parameters: { width: 2 }) }
      .to raise_error(CIRCT::FrontendError, /fixed parameters/)
  end

  it 'checks the firtool executable on a Ruby cache hit and preserves the verified artifact' do
    cached = CIRCT.compile(CIRCT::HDL::HalfAdder, frontend: :ruby)
    original = ENV.fetch('PATH')
    Dir.mktmpdir do |bin|
      File.symlink(HdlToolchain.which('circt-opt'), File.join(bin, 'circt-opt'))
      ENV['PATH'] = bin
      expect { CIRCT.compile(CIRCT::HDL::HalfAdder, frontend: :ruby) }
        .to raise_error(RuntimeError, /firtool .*required for compilation/)
      tool = File.join(bin, 'firtool')
      File.write(tool, "#!/bin/sh\necho 'CIRCT firtool-1.0.0'\n")
      File.chmod(0o700, tool)
      expect { CIRCT.compile(CIRCT::HDL::HalfAdder, frontend: :ruby) }
        .to raise_error(RuntimeError, /firtool requires CIRCT .*found firtool-1\.0\.0/)
      expect { CIRCT.compile(cached.firrtl, frontend: :firrtl) }
        .to raise_error(RuntimeError, /firtool requires CIRCT .*found firtool-1\.0\.0/)
      expect(cached.bytecode).to start_with("ML\xefR".b)
      expect(cached.firrtl).to include('circuit half_adder')
    end
  ensure
    ENV['PATH'] = original
  end

  it 'preserves intentional latch behavior and rejects unstable loops even on that path' do
    latch = CIRCT.compile(CIRCT::HDL::SRLatch, frontend: :ruby, fresh: true)
    expect(latch.provenance.fetch('latches')).to eq(['sr_latch.q'])
    expect { CIRCT.compile(latch.firrtl, frontend: :firrtl) }.to raise_error(CIRCT::FrontendError, /cycle|loop/i)
    unit = CIRCT.compile(latch.firrtl, frontend: :firrtl, allow_latches: true)
    expect(unit.bytecode).to eq(latch.bytecode)
    unstable = <<~FIR
      FIRRTL version 5.1.0
      circuit Toggle:
        public module Toggle:
          input enable: UInt<1>
          output y: UInt<1>
          connect y, xor(y, enable)
    FIR
    expect { CIRCT.compile(unstable, frontend: :firrtl, allow_latches: true) }
      .to raise_error(core::TypedView::Unsupported, /combinational cycle/)
  end

  it 'keeps transparent holds across an assignment width change' do
    latch = Class.new(RHDL::Sim::Component) do
      input :d, width: 4
      input :enable
      output :q
      behavior { q <= mux(enable, d, q) }
    end
    design = CIRCT.compile(latch, frontend: :ruby, top: 'NarrowHold', fresh: true)
    expect(design.provenance.fetch('latches')).to eq(['NarrowHold.q'])
    RHDL::Sim::Session.open(design, backend: :interpreter) do |sim|
      [[1, 3, 1], [0, 8, 1], [1, 12, 0], [0, 15, 0]].each do |enable, d, expected|
        sim.poke(:enable, enable).poke(:d, d).evaluate
        expect(sim.peek(:q)).to eq(expected)
      end
    end
  end

  it 'retains legal dollar signs in HDL names across FIRRTL lowering' do
    pass = Class.new(RHDL::Sim::Component) do
      input :'in$data', width: 4
      input :in_data, width: 4
      output :'out$data', width: 4
      behavior { public_send(:'out$data') <= public_send(:'in$data') ^ in_data }
    end
    unit = CIRCT.compile(pass, frontend: :ruby, top: 'Pass$4', fresh: true)
    expect(unit.top_name).to eq('Pass$4')
    expect(unit.interface.map(&:name)).to contain_exactly('in$data', 'in_data', 'out$data')
    RHDL::Sim::Session.open(unit, backend: :interpreter) do |sim|
      sim.poke('in$data', 13).poke('in_data', 5).evaluate
      expect(sim.peek('out$data')).to eq(8)
    end
  end

  it 'checks long conditional expressions for self-references without using the Ruby call stack' do
    ir = core::IR
    gate = ir::Signal.new(name: 'gate', width: 1)
    data = ir::Signal.new(name: 'data', width: 1)
    expression = 16_000.times.reduce(data) do |prior, _|
      ir::Mux.new(condition: gate, when_true: gate, when_false: prior, width: 1)
    end
    expect(ir.references_signal?(expression, 'q')).to be(false)
    expect(ir.references_signal?(expression, 'data')).to be(true)
  end

  it 'keeps source locations on the two connects when both use the same node' do
    ir = core::IR
    ports = %w[a y z].map do |name|
      ir::Port.new(name: name, direction: name == 'a' ? :in : :out, width: name == 'a' ? 1 : 2)
    end
    bit = ir::Signal.new(name: 'a', width: 1)
    both = ir::Concat.new(parts: [bit, bit], width: 2)
    assigns = %w[y z].each_with_index.map do |name, index|
      ir::Assign.new(target: name, expr: both, origin: ['same.rb', 11 + index])
    end
    mod = ir::ModuleOp.new(name: 'Shared', ports: ports, nets: [], regs: [], assigns: assigns, processes: [])
    fir = core::FIRRTL.generate(mod)
    expect(fir.lines.grep(/node /).map(&:strip)).to eq(['node _expr = cat(a, a)'])
    expect(fir).to include('connect y, _expr @[same.rb 11:1]', 'connect z, _expr @[same.rb 12:1]')
  end

  it 'rejects ambiguous FIRRTL port names before wiring up an instance' do
    ir = core::IR
    ports = %w[a-b a_b].map { |name| ir::Port.new(name: name, direction: :in, width: 1) }
    mod = ir::ModuleOp.new(name: 'Names', ports: ports, nets: [], regs: [], assigns: [], processes: [])
    expect { core::FIRRTL.generate(mod) }.to raise_error(ArgumentError, /a-b.*a_b/)
  end

  it 'validates the complete hierarchy when a different output is a latch' do
    circuit = <<~FIR
      FIRRTL version 5.1.0
      circuit Top:
        public module Inv:
          input d: UInt<1>
          output y: UInt<1>
          connect y, not(d)
        public module Top:
          input en: UInt<1>
          input d: UInt<1>
          output q: UInt<1>
          output z: UInt<1>
          inst child of Inv
          connect q, mux(en, d, q)
          connect child.d, child.y
          connect z, child.y
    FIR
    expect { CIRCT.compile(circuit, frontend: :firrtl, allow_latches: true) }
      .to raise_error(core::TypedView::Unsupported, /combinational cycle/)
    valid = circuit.sub('connect child.d, child.y', 'connect child.d, q')
    unit = CIRCT.compile(valid, frontend: :firrtl, allow_latches: true)
    expect(unit.hierarchy.keys).to contain_exactly('Top', 'Inv')
  end

  it 'proves disjoint lanes across repeated instances without flattening a latched hierarchy' do
    circuit = <<~FIR
      FIRRTL version 5.1.0
      circuit Top:
        public module Slice:
          input d: UInt<2>
          output y: UInt<1>
          connect y, bits(d, 0, 0)
        public module Top:
          input en: UInt<1>
          input d: UInt<1>
          output q: UInt<1>
          output z: UInt<1>
          inst a of Slice
          inst b of Slice
          connect q, mux(en, d, q)
          connect a.d, cat(not(b.y), q)
          connect b.d, cat(d, a.y)
          connect z, b.y
    FIR
    tools = []
    allow(core::FIRRTL::Lowering).to receive(:run).and_wrap_original do |original, tool, flags, source|
      tools.concat(flags)
      original.call(tool, flags, source)
    end
    unit = CIRCT.compile(circuit, frontend: :firrtl, allow_latches: true)
    expect(unit.hierarchy.keys).to contain_exactly('Top', 'Slice')
    expect(tools.grep(/hw-flatten/)).to be_empty
    unstable = circuit.sub('cat(not(b.y), q)', 'cat(q, not(b.y))')
    expect { CIRCT.compile(unstable, frontend: :firrtl, allow_latches: true) }
      .to raise_error(core::TypedView::Unsupported, /combinational cycle/)
  end

  it 'breaks a feedback path at a synchronous read port and rejects the asynchronous version' do
    memory = <<~FIR
      FIRRTL version 5.1.0
      circuit Top:
        public module Words:
          input clk: Clock
          input a: UInt<1>
          input d: UInt<1>
          output y: UInt<1>
          smem data: UInt<1>[2]
          read mport r = data[a], clk
          write mport w = data[UInt<1>(0)], clk
          connect w, d
          connect y, r
        public module Top:
          input en: UInt<1>
          input clk: Clock
          input d: UInt<1>
          output q: UInt<1>
          output y: UInt<1>
          inst words of Words
          connect q, mux(en, d, q)
          connect words.clk, clk
          connect words.a, not(words.y)
          connect words.d, q
          connect y, words.y
    FIR
    design = CIRCT.compile(memory, frontend: :firrtl, allow_latches: true)
    expect(core::FIRRTL::Feedback.independent?(design.hierarchy)).to be(true)
    expect { CIRCT.compile(memory.sub('smem data', 'cmem data'), frontend: :firrtl, allow_latches: true) }
      .to raise_error(core::TypedView::Unsupported, /combinational cycle/)
  end

  it 'rejects public names that would disagree with the verified symbols' do
    expect { CIRCT.compile(CIRCT::HDL::HalfAdder, frontend: :ruby, top: '5-bad.name', fresh: true) }
      .to raise_error(ArgumentError, /5-bad.name/)
    invalid = Class.new(RHDL::Sim::Component) { output :'bad-port' }
    expect { CIRCT.compile(invalid, frontend: :ruby, top: 'PortName') }
      .to raise_error(ArgumentError, /bad-port/)
  end

  it 'updates cached source locations when the workspace root changes' do
    old = ENV['CIRCT_WORKSPACE_ROOT']
    ENV['CIRCT_WORKSPACE_ROOT'] = Dir.pwd
    full = CIRCT.compile(CIRCT::HDL::HalfAdder, frontend: :ruby)
    ENV['CIRCT_WORKSPACE_ROOT'] = File.expand_path('packages/circt-rb')
    local = CIRCT.compile(CIRCT::HDL::HalfAdder, frontend: :ruby)
    expect(local.firrtl).to include('@[gems/circt-components/')
    expect(full.firrtl).to include('@[packages/circt-rb/gems/circt-components/')
    expect(local.fingerprint).not_to eq(full.fingerprint)
  ensure
    ENV['CIRCT_WORKSPACE_ROOT'] = old
  end

  it 'keeps FIRRTL source locations and fingerprints across a linked checkout' do
    old = ENV['CIRCT_WORKSPACE_ROOT']
    Dir.mktmpdir do |dir|
      link = File.join(dir, 'linked')
      File.symlink(Dir.pwd, link)
      ENV['CIRCT_WORKSPACE_ROOT'] = Dir.pwd
      physical = CIRCT.compile(CIRCT::HDL::HalfAdder, frontend: :ruby, fresh: true)
      ENV['CIRCT_WORKSPACE_ROOT'] = link
      linked = CIRCT.compile(CIRCT::HDL::HalfAdder, frontend: :ruby, fresh: true)
      expect(linked.firrtl).to eq(physical.firrtl)
      expect(linked.fingerprint).to eq(physical.fingerprint)
    end
  ensure
    ENV['CIRCT_WORKSPACE_ROOT'] = old
  end

  it 'updates the source digest on a cache hit even if the logic is unchanged' do
    Dir.mktmpdir do |dir|
      file = File.join(dir, 'logic.rb')
      text = "input :d\noutput :y\nbehavior { y <= ~d }\n"
      File.write(file, text)
      component = Class.new(RHDL::Sim::Component)
      component.class_eval(text, file)
      first = CIRCT.compile(component, frontend: :ruby, top: 'SourceDigest')
      File.write(file, text + "# documentation\n")
      second = CIRCT.compile(component, frontend: :ruby, top: 'SourceDigest')
      expect(first.debug_map.to_h.fetch('files').fetch('logic.rb')).to eq(Digest::SHA256.hexdigest(text))
      expect(second.debug_map.to_h.fetch('files').fetch('logic.rb')).to eq(Digest::SHA256.file(file).hexdigest)
      expect(first.bytecode).to eq(second.bytecode)
    end
  end
end
