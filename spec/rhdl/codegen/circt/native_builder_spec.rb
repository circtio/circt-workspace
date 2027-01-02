# frozen_string_literal: true

require 'spec_helper'
require 'circt'
require 'rhdl/codegen/circt/native_builder'

RSpec.describe RHDL::Codegen::CIRCT::NativeBuilder do
  let(:core) { RHDL::Codegen::CIRCT::NativeCore }
  let(:ir) { RHDL::Codegen::CIRCT::IR }
  let(:ports) do
    [ir::Port.new(name: 'a', width: 8, direction: :in),
     ir::Port.new(name: 'q', width: 8, direction: :out)]
  end
  let(:a) { ir::Signal.new(name: 'a', width: 8) }
  let(:increment) do
    one = ir::Literal.new(value: 1, width: 8)
    ir::BinaryOp.new(op: :+, left: a, right: one, width: 8)
  end

  def example_module(value, name: 'Pass', parameters: {})
    assign = ir::Assign.new(target: 'q', expr: value, origin: [__FILE__, 24])
    ir::ModuleOp.new(name: name, ports: ports, nets: [], regs: [], assigns: [assign],
                     processes: [], parameters: parameters)
  end

  it 'sends typed operations once and records only the portable source label' do
    expect(core).to receive(:request).once.and_wrap_original do |request, op, payload|
      expect(op).to eq('build')
      expect(payload[:modules].first[:exprs]).to eq([{ signal: [8, 'a'] }, { literal: [8, '1'] },
                                                    { binary: [8, '+', 0, 1] }])
      expect(JSON.generate(payload)).not_to include(File.dirname(__FILE__))
      request.call(op, payload)
    end
    sources = {}
    fir = described_class.generate_hierarchy([example_module(increment)], top_name: 'Pass', sources: sources)
    file, digest = sources.first
    expect(digest).to eq(Digest::SHA256.file(__FILE__).hexdigest)
    expect(fir).to eq(<<~FIR)
      FIRRTL version 7.0.0
      circuit Pass:
        public module Pass:
          input a: UInt<8>
          output q: UInt<8> @[#{file} 24:1]
          connect q, bits(add(a, UInt<8>(1)), 7, 0) @[#{file} 24:1]
    FIR
  end

  it 'maps native operation IDs back to shared source objects for raising' do
    expr = ir::BinaryOp.new(op: :^, left: increment, right: increment, width: 8)
    encoded, refs = described_class.for_raising(example_module(expr))
    expect(encoded[:exprs].last).to eq(binary: [8, '^', 2, 2])
    expect(refs.size).to eq(encoded[:exprs].size)
    expect(refs[0]).to equal(a)
    expect(refs[2]).to equal(increment)
    expect(refs[3]).to equal(expr)
  end

  it 'compiles complete node packages and node-only adapters through the same builder' do
    divisor = ir::Literal.new(value: 256, width: 9)
    divide = ir::BinaryOp.from_dsl(op: :/, left: a, right: divisor, width: 8)
    mod = example_module(divide)
    package = ir::Package.new(modules: [mod])
    provider = Object.new
    provider.define_singleton_method(:to_circt_nodes) { |top_name:| mod.with(name: top_name || mod.name) }
    expect(RHDL::Codegen::CIRCT::MLIR::ModuleEmitter).not_to receive(:new)
    unit = CIRCT::Design.from_nodes(package)
    expect(unit.firrtl).to include('div(pad(a, 9), UInt<9>(256))')
    expect(RHDL::Codegen.mlir_for_verilog(provider, top_name: 'Pass')).to eq(unit.mlir)
    expect(CIRCT::Design.runtime_module(package).name).to eq('Pass')
    expect(RHDL::Codegen::CIRCT::Flatten.to_flat_module(package, top: :Pass).name).to eq('Pass')
    CIRCT::Session.open(unit, backend: :interpreter) do |sim|
      sim.poke(:a, 255).evaluate.expect(:q, 0)
    end
  end

  it 'selects the requested root without dropping an independent node definition' do
    package = ir::Package.new(modules: [example_module(a, name: 'Chosen'), example_module(increment)])
    expect { CIRCT::Design.from_nodes(package) }.to raise_error(ArgumentError, /single top/)
    expect { CIRCT::Design.from_nodes(package, top: :absent) }.to raise_error(KeyError, /absent/)
    unit = CIRCT::Design.from_nodes(package, top: :Chosen)
    expect(unit.top_name).to eq('Chosen')
    expect(unit.definitions.keys).to contain_exactly('Chosen', 'Pass')
    expect(unit.runtime_mlir).not_to include('@Pass')
  end

  it 'agrees on inferred widths between the reference interpreter, Ruby generator and C ABI' do
    require 'fiddle/import'
    host = File.join(core.bin_dir, core::LIBRARY)
    api = Module.new do
      extend Fiddle::Importer
      dlload host
      extern 'unsigned int circtio_infix_width(void*, size_t, unsigned int, unsigned int)'
    end

    operators = %i[+ - * / % & | ^ << >> == != < <= > >=] + RHDL::DSL::Signed::METHODS.keys
    [1, 5, 8, 65].repeated_permutation(2) do |left, right|
      ruby_a, ruby_b = [left, right].map { |width| RHDL::Sim::ValueProxy.new(1, width, nil) }
      expr_a, expr_b = [left, right].map { |width| RHDL::Synth::Expr.new(width) }
      operators.each do |name|
        op = RHDL::DSL::Signed::METHODS.fetch(name, name).to_s
        width = api.circtio_infix_width(op, op.bytesize, left, right)
        actual = [ruby_a.public_send(name, ruby_b).width, expr_a.public_send(name, expr_b).width]
        expect(actual).to eq([width, width]),
                          "width mismatch for #{left} #{op} #{right}, Ruby #{actual} vs C #{width}"
      end
    end
  end

  it 'passes unsized generator operations to the builder, including a wide divisor' do
    divisor = ir::Literal.new(value: 256, width: 9)
    op = ir::BinaryOp.from_dsl(op: :/, left: a, right: divisor, width: 8)
    expect(core).to receive(:request).once.and_wrap_original do |request, name, payload|
      expect(payload[:modules].first[:exprs]).to eq([{ signal: [8, 'a'] }, { literal: [9, '256'] },
                                                    { infix: [8, '/', 0, 1] }])
      request.call(name, payload)
    end
    result = described_class.generate_hierarchy([example_module(op)], top_name: 'Pass')
    expect(result).to include('div(pad(a, 9), UInt<9>(256))')
  end

  it 'replays child-first batches with the same instances, attributes and sources' do
    leaf = example_module(increment, name: 'Leaf', parameters: { BIAS: -3, ENABLED: true })
    links = [ir::PortConnection.new(port_name: 'a', signal: :a),
             ir::PortConnection.new(port_name: 'q', signal: :q)]
    child = ir::Instance.new(name: 'u', module_name: 'Leaf', connections: links)
    top = ir::ModuleOp.new(name: 'Top', ports: ports, nets: [], regs: [], assigns: [], processes: [], instances: [child])
    full = described_class.generate_hierarchy([leaf, top], top_name: 'Top')
    expect(full).to include('inst u of Leaf', 'circt_rb_param_v1_s3_5_BIAS', 'circt_rb_param_v1_1_1_ENABLED')
    stub_const("#{described_class}::BATCH_SIZE", 1)
    expect(core).to receive(:request).exactly(3).times.and_call_original
    expect(described_class.generate_hierarchy([leaf, top], top_name: 'Top')).to eq(full)
  end

  it 'preserves expression identity and safely handles very deep generators' do
    value = 5000.times.reduce(a) { |acc| ir::BinaryOp.new(op: :+, left: acc, right: acc, width: 8) }
    result = described_class.generate_hierarchy([example_module(value)], top_name: 'Pass')
    expect(result.scan('add(').size).to eq(5000)
  end

  it 'delegates specialization names and omitted inputs to the native builder' do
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
    expect(core).to receive(:request).with('specialize', anything).once.and_call_original
    expect(core).to receive(:request).with('build', anything).once.and_wrap_original do |request, op, payload|
      children = payload.fetch(:modules).last.fetch(:instances)
      expect(children.first.fetch(:connections)).not_to have_key('a')
      request.call(op, payload)
    end
    unit = parent.to_circt_design(fresh: true)
    expect(unit.definitions.keys).to contain_exactly('native_bound_cell__db73148017f3',
                                                    'native_bound_cell__e02b63d5caff', 'native_bound_parent')
    expect(unit.firrtl).to include('connect first.a, UInt<4>(5)', 'connect second.a, UInt<4>(9)')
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
    ruby = parent.new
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
    expect(unit.firrtl).to include('connect q, not(a)')
    replay = CIRCT.compile(unit.firrtl, frontend: :firrtl)
    expect(replay.mlir).to eq(unit.mlir)
  end
end

RSpec.describe 'Native wrappers over selected hardware modules' do
  let(:ir) { RHDL::Codegen::CIRCT::IR }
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

  def child(name, dependency, pins)
    links = pins.map { |port, signal| ir::PortConnection.new(port_name: port, signal: signal) }
    ir::Instance.new(name: name, module_name: dependency, connections: links)
  end

  def wrapper
    ports = [[:clk, :in, 1], [:data, :in, 8], [:q, :out, 8], [:echo, :out, 1]].map do |name, direction, width|
      ir::Port.new(name: name, direction: direction, width: width)
    end
    children = [child('storage', 'Clocked', clk: :clk, d: :data, q: :held, echo: :echo),
                child('logic', 'Invert', d: :held, q: :q)]
    ir::ModuleOp.new(name: 'Board', ports: ports, nets: [], regs: [], assigns: [], processes: [], instances: children)
  end

  it 'lists only direct top instances without materializing the native operation table' do
    design = CIRCT.compile(hardware, frontend: :mlir, top: 'Clocked')
    linked = design.wrap { wrapper }
    expect(CIRCT::Host).not_to receive(:definitions)
    expect(design.top_instances).to eq({})
    expect(linked.top_instances).to eq('storage' => 'Clocked', 'logic' => 'Invert')
    expect(linked.top_instances).to be_frozen
    expect(linked.top_instances.values).to all(be_frozen)
  end

  it 'links two original implementations and adapts both clock directions without Ruby MLIR generation' do
    design = CIRCT.compile(hardware, frontend: :mlir, top: 'Clocked')
    expect(RHDL::Codegen::CIRCT::MLIR::ModuleEmitter).not_to receive(:new)
    linked = design.wrap { wrapper }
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
    expect(design.wrap { wrapper }.mlir).to include('hw.instance "storage" @Clocked<WIDTH: i32 = 8>')
    board = wrapper
    board.instances.first.parameters[:WIDTH] = 8
    expect(design.wrap { board }.mlir).to include('hw.instance "storage" @Clocked<WIDTH: i32 = 8>')
    board.instances.first.parameters[:WIDTH] = 16
    expect { design.wrap { board } }.to raise_error(ArgumentError, /Clocked.WIDTH is fixed at 8/)
  end

  it 'keeps the generated operation source in the linked debug map' do
    design = CIRCT.compile(hardware, frontend: :mlir, top: 'Clocked')
    board = wrapper
    board.ports << ir::Port.new(name: :negated, direction: :out, width: 8)
    data = ir::Signal.new(name: :data, width: 8)
    negation = ir::UnaryOp.new(op: :~, operand: data, width: 8)
    board.assigns << ir::Assign.new(target: :negated, expr: negation, origin: [__FILE__, 97])
    index = design.wrap { board }.debug_map
    filename = index.resolve(:negated).find { |span| span.line == 97 }&.file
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
    bad = wrapper
    bad.instances << child('array', 'Packed', {})
    expect { design.wrap { bad } }.to raise_error(ArgumentError, /Unsupported wrapper port Packed.d of type !hw.array/)
  end

  it 'rejects an unknown sibling before lowering the wrapper' do
    design = CIRCT.compile(hardware, frontend: :mlir, top: 'Clocked')
    bad = wrapper
    bad.instances << child('missing', 'Missing', {})
    expect { design.wrap { bad } }.to raise_error(ArgumentError, /Unknown wrapper dependency Missing/)
  end

  it 'rejects a wrapper that shadows an imported definition' do
    design = CIRCT.compile(hardware, frontend: :mlir, top: 'Clocked')
    expect { design.wrap { wrapper.with(name: 'Invert') } }.to raise_error(ArgumentError, /already defined.*Invert/)
  end
end
