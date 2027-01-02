# frozen_string_literal: true

require 'spec_helper'
require 'circt'
require 'rhdl/codegen/circt/native_builder'

RSpec.describe RHDL::Codegen::CIRCT::NativeBuilder do
  let(:core) { RHDL::Codegen::CIRCT::NativeCore }
  let(:submission) { described_class::Submission }

  it 'sends typed items and ordered statements before entering native code' do
    allow(core).to receive(:request).and_call_original
    expect(core).to receive(:request).with('build', anything).once.and_wrap_original do |method, op, payload|
      expect(payload.fetch(:format)).to eq('circt.construction.v2')
      definitions = payload.fetch(:modules)
      expect(definitions).not_to be_empty
      definitions.each do |definition|
        expect(definition.fetch(:items)).to all(include(:op))
        expect(definition.fetch(:body)).to all(include(:op))
        expect(definition.keys & %i[exprs assigns ports processes]).to be_empty
      end
      expect(definitions.last.fetch(:items)).to include(a_hash_including(op: :prim, name: :xor))
      method.call(op, payload)
    end
    CIRCT.compile(CIRCT::HDL::HalfAdder, frontend: :ruby, fresh: true)
  end

  it 'retains the wide divisor and portable source labels without changing the generator graph' do
    component = Class.new(CIRCT::Component) do
      input :a, width: 8
      output :q, width: 8
      behavior { q <= a / lit(256, width: 9) }
    end
    graph = component.elaborate(top_name: 'Pass').native_graph
    original = JSON.generate(graph)
    expect(core).to receive(:request).with('build', anything).once.and_wrap_original do |method, op, payload|
      items = payload.fetch(:modules).first.fetch(:items)
      divisions = items.select { |item| item[:op] == :prim && item[:name] == :div }
      expect(divisions.size).to eq(1)
      numerator, divisor = divisions.first.fetch(:args).map { |id| items.fetch(id) }
      expect(numerator).to include(op: :input, name: :a)
      expect(divisor).to include(op: :literal, value: '256', type: { kind: :uint, width: 9 })
      expect(JSON.generate(payload)).not_to include(File.dirname(__FILE__))
      method.call(op, payload)
    end
    submission = described_class::Submission.new(graph)
    fir = submission.compile.fetch('firrtl')
    expect(JSON.generate(graph)).to eq(original)
    file, digest = submission.sources.first
    expect(digest).to eq(Digest::SHA256.file(__FILE__).hexdigest)
    expect(fir).to include('div(a, UInt<9>(256))', "@[#{file} ")
    CIRCT::Session.open(CIRCT::Design.from_firrtl(fir), backend: :interpreter) do |sim|
      sim.poke(:a, 255).evaluate.expect(:q, 0)
    end
  end

  it 'rejects unversioned construction and hand-built inspection projections' do
    expect { described_class.build(top: 'Empty', modules: []) }.to raise_error(CIRCT::FrontendError, /construction.v2/)
    expect { core.request('build', top: 'Empty', modules: []) }.to raise_error(ArgumentError, /format/)
    expect { core.request('build', format: 'circt.construction.v2', top: 'Bad',
                                   modules: [{ name: 'Bad', items: [], exprs: [] }]) }.to raise_error(ArgumentError, /exprs/)
    mod = RHDL::Codegen::CIRCT::IR::ModuleOp.new(name: 'Bare', ports: [], nets: [], regs: [], assigns: [], processes: [])
    expect { CIRCT::Design.runtime_module(mod) }.to raise_error(ArgumentError, /verified flat projection/)
  end

  it 'selects the requested MLIR root without dropping an independent declaration' do
    source = <<~MLIR
      hw.module @Chosen(in %a: i8, out q: i8) { hw.output %a : i8 }
      hw.module @Pass(in %a: i8, out q: i8) { hw.output %a : i8 }
    MLIR
    expect { CIRCT::Design.from_mlir(source) }.to raise_error(ArgumentError, /single top/)
    expect { CIRCT::Design.from_mlir(source, top: 'absent') }.to raise_error(ArgumentError, /absent/)
    unit = CIRCT::Design.from_mlir(source, top: 'Chosen')
    expect(unit.top_name).to eq('Chosen')
    expect(unit.definitions.keys).to contain_exactly('Chosen', 'Pass')
    expect(unit.runtime_mlir).not_to include('@Pass')
    expect(CIRCT::Design.runtime_module(unit.flat)).to equal(unit.flat)
  end

  it 'assembles child-first batches with the same interfaces, annotations and sources' do
    leaf = Class.new(CIRCT::Component) do
      module_name 'Leaf'
      parameter :bias, default: 3
      input :a, width: 8
      output :q, width: 8
      behavior { q <= a + param(:bias) }
    end
    board = Class.new(CIRCT::Component) do
      input :a, width: 8
      output :q, width: 8
      instance :cell, leaf
      port :a => [:cell, :a]
      port [:cell, :q] => :q
    end
    graph = board.elaborate(top_name: 'Top').native_graph
    whole = submission.new(graph)
    full = whole.compile
    expect(full.fetch('firrtl')).to include('inst cell of Leaf')
    stub_const("#{described_class}::BATCH_SIZE", 1)
    requests = []
    expect(core).to receive(:request).exactly(3).times.and_wrap_original do |method, op, payload|
      expect(op).to eq('build')
      expect(payload.fetch(:format)).to eq('circt.construction.v2')
      requests << payload
      method.call(op, payload)
    end
    batched = submission.new(graph)
    expect(batched.compile).to eq(full.except('files'))
    expect(batched.sources).to eq(whole.sources)
    expect(requests[1].fetch(:dependencies).first).to include('name' => 'Leaf')
    expect(requests[2].fetch(:header)).to include(names: %w[Leaf Top])
  end

  it 'preserves expression identity in deep shared generators without tree expansion' do
    generator = Class.new(CIRCT::Component) do
      input :a, width: 8
      output :q, width: 8
      behavior do
        value = 5000.times.reduce(a) { |acc| acc.add_wrap(acc) }
        q <= value
      end
    end
    graph = generator.elaborate.native_graph
    adds = graph.fetch(:modules).first.fetch(:items).select { |item| item[:op] == :prim }
    expect(adds.size).to eq(5000)
    expect(adds).to all(satisfy { |item| item.fetch(:args).uniq.length == 1 })
    expect(submission.new(graph).compile.fetch('firrtl').scan('add(').size).to eq(5000)
  end

  it 'resolves distinct specializations and omitted input defaults before calling the host' do
    child = stub_const('NativeBoundCell', Class.new(CIRCT::Component) do
      parameter :mask, default: 0
      input :a, width: 4, default: ->(_bits, params) { params.fetch(:mask) }
      output :q, width: 4
      behavior { q <= a }
    end)
    parent = stub_const('NativeBoundParent', Class.new(CIRCT::Component) do
      output :left, width: 4
      output :right, width: 4
      instance :first, child, mask: 5
      instance :second, child, mask: 9
      port [:first, :q] => :left
      port [:second, :q] => :right
    end)
    allow(core).to receive(:request).and_call_original
    expect(core).to receive(:request).with('build', anything).once.and_wrap_original do |request, op, payload|
      defs = payload.fetch(:modules)
      children = defs.last.fetch(:items).select { |item| item[:op] == :instance }
      names = children.map { |item| item.fetch(:module) }
      expect(names.uniq.size).to eq(2)
      expect(defs.map { |mod| mod.fetch(:name) }).to eq(names + [payload.fetch(:top)])
      defaults = defs.last.fetch(:items).select { |item| item[:op] == :literal }
      expect(defaults.map { |item| item.fetch(:value) }).to contain_exactly('5', '9')
      request.call(op, payload)
    end
    unit = parent.to_circt_design(fresh: true)
    CIRCT::Session.open(unit, backend: :interpreter) do |sim|
      sim.evaluate.expect(:left, 5).expect(:right, 9)
    end
  end

  it 'preserves omitted child defaults and explicit zeroes in the Ruby reference and native circuit' do
    child = stub_const('NativeDefaultPin', Class.new(CIRCT::Component) do
      parameter :bits, default: 2
      parameter :offset, default: 1
      input :a, width: :bits, default: ->(w, p) { (1 << w) - p.fetch(:offset) }
      input :a, width: :bits, default: 1 # Repeated scalar declarations keep the first binding.
      output :q, width: :bits
      behavior { q <= a }
    end)
    parent = stub_const('NativeDefaultParent', Class.new(CIRCT::Component) do
      input :x, width: 4
      output :omitted, width: 4
      output :connected, width: 4
      instance :first, child, bits: 4, offset: 3
      instance :second, child, bits: 4
      port [:first, :q] => :omitted
      port :x => [:second, :a]
      port [:second, :q] => :connected
    end)
    ruby = RubyReference.build(parent)
    ruby.set_input(:x, 0)
    ruby.propagate
    expect([ruby.get_output(:omitted), ruby.get_output(:connected)]).to eq([13, 0])
    CIRCT::Session.open(parent.to_circt_design(fresh: true), backend: :interpreter) do |sim|
      sim.poke(:x, 0).evaluate.expect(:omitted, 13).expect(:connected, 0)
    end
  end

  it 'compiles Ruby classes via the builder and replays the result through FIRRTL' do
    allow(core).to receive(:request).and_call_original
    expect(core).to receive(:request).with('build', anything).once.and_call_original
    klass = stub_const('NativeBuilderProbe', Class.new(RHDL::Sim::Component) do
      input :a, width: 8
      output :q, width: 8
      behavior { q <= ~a }
    end)
    unit = klass.to_circt_design(fresh: true)
    expect(unit.firrtl).to include('not(a)')
    replay = CIRCT.compile(unit.firrtl, frontend: :firrtl)
    expect(replay.mlir).to eq(unit.mlir)
  end
end

RSpec.describe 'Native wrappers over selected hardware modules' do
  let(:hardware) do
    <<~MLIR
      hw.module @Clocked(in %clk: !seq.clock, in %d: i8, out q: i8, out echo: !seq.clock) {
        %value = seq.compreg %d, %clk : i8
        hw.output %value, %clk : i8, !seq.clock
      }
      hw.module @Invert(in %d: i8, out q: i8) {
        %ones = hw.constant 255 : i8
        %value = comb.xor %d, %ones : i8
        hw.output %value : i8
      }
    MLIR
  end

  def board(**params)
    # These local implementations deliberately have the imported names
    # but different behavior. Only explicit bindings may replace them.
    cell = Class.new(CIRCT::Component) do
      module_name 'Clocked'
      parameter :WIDTH, default: 8
      input :clk
      input :d, width: 8
      output :q, width: 8
      output :echo
      behavior do
        q <= d
        echo <= clk
      end
    end
    inverter = Class.new(CIRCT::Component) do
      module_name 'Invert'
      input :d, width: 8
      output :q, width: 8
      behavior { q <= d }
    end
    Class.new(CIRCT::Component) do
      input :clk
      input :data, width: 8
      output :q, width: 8
      output :echo
      instance :storage, cell, **params
      instance :logic, inverter
      port :clk => [:storage, :clk]
      port :data => [:storage, :d]
      port [:storage, :q] => [:logic, :d]
      port [:storage, :echo] => :echo
      port [:logic, :q] => :q
    end
  end

  def link(design, wrapper = board, top: 'Board', **others)
    design.wrap(wrapper, top_name: top, bindings: { storage: 'Clocked', logic: 'Invert', **others })
  end

  it 'does not bind a local implementation by matching the imported top name' do
    design = CIRCT.compile(hardware, frontend: :mlir, top: 'Clocked')
    expect { design.wrap(board, top_name: 'Board', bindings: {}) }
      .to raise_error(ArgumentError, /Unbound wrapper instance storage/)
  end

  it 'does not replace an unbound sibling with a same-named imported definition' do
    design = CIRCT.compile(hardware, frontend: :mlir, top: 'Clocked')
    expect { design.wrap(board, top_name: 'Board', bindings: { storage: 'Clocked' }) }
      .to raise_error(ArgumentError, /Unbound wrapper instance logic/)
  end

  it 'lists only direct top instances without materializing the native operation table' do
    design = CIRCT.compile(hardware, frontend: :mlir, top: 'Clocked')
    linked = link(design)
    expect(CIRCT::Host).not_to receive(:definitions)
    expect(design.top_instances).to eq({})
    expect(linked.top_instances).to eq('storage' => 'Clocked', 'logic' => 'Invert')
    expect(linked.top_instances).to be_frozen
    expect(linked.top_instances.values).to all(be_frozen)
  end

  it 'links two original implementations and adapts both clock directions without Ruby MLIR generation' do
    design = CIRCT.compile(hardware, frontend: :mlir, top: 'Clocked')
    linked = link(design)
    expect(linked.provenance).to include('wrapper_construction' => 'circt.construction.v2')
    expect(linked.provenance).not_to have_key('construction')
    expect(linked.source_map).to eq('Clocked' => :source, 'Invert' => :source, 'Board' => :generated)
    expect(linked.mlir).to include('seq.to_clock', 'seq.from_clock', 'hw.instance "storage"', 'hw.instance "logic"')
    CIRCT::Session.open(linked, backend: :interpreter) do |sim|
      sim.poke(:clk, 0).poke(:data, 0x5a).evaluate.step(:clk).expect(:q, 0xa5)
    end
  end

  it 'retains the typed defaults of a fixed imported configuration and rejects overrides' do
    source = hardware.sub('@Clocked(', '@Clocked<WIDTH: i32 = 8>(')
    design = CIRCT.compile(source, frontend: :mlir, top: 'Clocked')
    expect(link(design).mlir).to include('hw.instance "storage" @Clocked<WIDTH: i32 = 8>')
    expect(link(design, board(WIDTH: 8)).mlir).to include('hw.instance "storage" @Clocked<WIDTH: i32 = 8>')
    expect { link(design, board(WIDTH: 16)) }.to raise_error(ArgumentError, /Clocked.WIDTH is fixed at 8/)
  end

  it 'keeps the generated operation source in the linked debug map' do
    design = CIRCT.compile(hardware, frontend: :mlir, top: 'Clocked')
    wrapper = board
    wrapper.output :negated, width: 8
    line = __LINE__ + 1
    wrapper.behavior { negated <= ~data }
    index = link(design, wrapper).debug_map
    filename = index.resolve(:negated).find { |span| span.line == line }&.file
    expect(filename).to end_with(File.basename(__FILE__))
    expect(index.to_h.fetch('files').fetch(filename)).to eq(Digest::SHA256.file(__FILE__).hexdigest)
  end

  it 'rejects aggregate ports instead of silently reinterpreting their total bit count' do
    source = hardware + <<~MLIR
      hw.module @Packed(in %d: !hw.array<2xi8>, out q: !hw.array<2xi8>) {
        hw.output %d : !hw.array<2xi8>
      }
    MLIR
    design = CIRCT.compile(source, frontend: :mlir, top: 'Clocked')
    expect { link(design, array: 'Packed') }.to raise_error(ArgumentError, /Unsupported wrapper port Packed.d of type !hw.array/)
  end

  it 'rejects an unknown sibling before lowering the wrapper' do
    design = CIRCT.compile(hardware, frontend: :mlir, top: 'Clocked')
    expect { link(design, missing: 'Missing') }.to raise_error(ArgumentError, /Unknown wrapper dependency Missing/)
  end

  it 'rejects a wrapper that shadows an imported definition' do
    design = CIRCT.compile(hardware, frontend: :mlir, top: 'Clocked')
    expect { link(design, top: 'Invert') }.to raise_error(ArgumentError, /already defined.*Invert/)
  end
end
