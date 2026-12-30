# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AO486UnitSupport::ModuleSignature do
  def signature(source)
    report = RHDL::Codegen.import_circt_mlir(source, strict: true, top: 'Cache')
    expect(report.success?).to be(true), report.diagnostics.map(&:message).join("\n")
    described_class.new.signature(report.modules.find { |mod| mod.name == 'Cache' })
  end

  let(:hierarchy) do
    <<~MLIR
      hw.module @Bank(in %a : i8, out q : i8) {
        hw.output %a : i8
      }
      hw.module @Cache(in %x : i8, in %y : i8, out first : i8, out second : i8) {
        %q0 = hw.instance "way.0" @Bank(a: %x: i8) -> (q: i8)
        %q1 = hw.instance "way.1" @Bank(a: %y: i8) -> (q: i8)
        hw.output %q0, %q1 : i8, i8
      }
    MLIR
  end

  it 'traces through named probes and escaped instance names' do
    probe = hierarchy.gsub('way.', 'way_').sub('hw.output %q0,', <<~MLIR.strip)
      %p = hw.wire %q0 name "way_0_q" : i8
        hw.output %p,
    MLIR
    expect(signature(probe)).to eq(signature(hierarchy))
  end

  it 'detects a swapped result or changed same-width instance operand' do
    original = signature(hierarchy)
    expect(signature(hierarchy.sub('%q0, %q1', '%q1, %q0'))).not_to eq(original)
    expect(signature(hierarchy.sub('a: %y', 'a: %x'))).not_to eq(original)
  end

  it 'rejects a collision between an escaped scope and an existing name' do
    expect { signature(hierarchy.sub('way.1', 'way_0')) }.to raise_error(/Ambiguous instance way_0/)
  end

  it 'checks the source and range of a descending slice through a named concatenation' do
    raised = Class.new(RHDL::Sim::Component) do
      input :a, width: 8
      input :b, width: 8
      output :q, width: 3
      behavior do
        pair = local(:pair, cat(a, b), width: 16)
        q <= pair[10..8]
      end
    end
    source = <<~MLIR
      hw.module @Cache(in %a : i8, in %b : i8, out q : i3) {
        %value = comb.extract %a from 0 : (i8) -> i3
        hw.output %value : i3
      }
    MLIR
    actual = described_class.new.signature(raised.build_circt_module(top_name: 'Cache'))
    expect(actual).to eq(signature(source))
    expect(actual).not_to eq(signature(source.sub('extract %a', 'extract %b')))
    expect(actual).not_to eq(signature(source.sub('from 0', 'from 1')))
  end

  it 'keeps both operands and the low bits of a nested, padded arithmetic result' do
    raised = Class.new(RHDL::Sim::Component) do
      input :a, width: 4
      input :b, width: 4
      output :q, width: 4
      behavior do
        lhs = local(:lhs, cat(lit(0, width: 1), a), width: 5)
        rhs = local(:rhs, cat(lit(0, width: 1), b), width: 5)
        difference = local(:difference, (lhs - rhs)[4..0], width: 5)
        q <= difference[3..0]
      end
    end
    source = <<~MLIR
      hw.module @Cache(in %a : i4, in %b : i4, out q : i4) {
        %value = comb.sub %a, %b : i4
        hw.output %value : i4
      }
    MLIR
    actual = described_class.new.signature(raised.build_circt_module(top_name: 'Cache'))
    expect(actual).to eq(signature(source))
    expect(actual).not_to eq(signature(source.sub('sub %a, %b', 'sub %b, %a')))
    expect(actual).not_to eq(signature(source.sub('sub', 'add')))
  end

  it 'distinguishes same-width fields when a slice selects a complete concatenated member' do
    fields = lambda do |high|
      Class.new(RHDL::Sim::Component) do
        input :a, width: 4
        input :b, width: 4
        output :q, width: 4
        behavior do
          pair = local(:pair, cat(a, b), width: 8)
          q <= (high ? pair[7..4] : pair[3..0])
        end
      end
    end
    high = described_class.new.signature(fields.call(true).build_circt_module(top_name: 'Cache'))
    low = described_class.new.signature(fields.call(false).build_circt_module(top_name: 'Cache'))
    expect(high).not_to eq(low)
  end

  it 'matches a register mux to paired assignments while preserving the guard, value and target' do
    ir = RHDL::Codegen::CIRCT::IR
    guard = ir::Signal.new(name: 'clear', width: 1)
    data = ir::Signal.new(name: 'd', width: 4)
    zero = ir::Literal.new(value: 0, width: 4)
    update = ir::SeqAssign.new(target: 'q', expr: data)
    signature_for = lambda do |stmt, preset = 0|
      process = ir::Process.new(name: 'q', statements: [stmt], clocked: true, clock: 'inclock',
                                reset: 'clear', reset_values: { q: preset })
      described_class.new.signature(ir::ModuleOp.new(name: 'RAM', ports: [], nets: [], regs: [],
                                                     assigns: [], processes: [process]))
    end
    conditional = lambda do |test, value, target = 'q'|
      ir::If.new(condition: test, then_statements: [ir::SeqAssign.new(target: target, expr: value)],
                 else_statements: [update])
    end
    mux = ir::Mux.new(condition: guard, when_true: zero, when_false: data, width: 4)
    expected = signature_for.call(ir::SeqAssign.new(target: 'q', expr: mux))
    expect(signature_for.call(conditional.call(guard, zero))).to eq(expected)
    expect(signature_for.call(conditional.call(guard, zero), 1)).not_to eq(expected)
    expect(signature_for.call(conditional.call(guard, zero, 'r'))).not_to eq(expected)
    expect(signature_for.call(conditional.call(guard, ir::Literal.new(value: 1, width: 4)))).not_to eq(expected)
    expect(signature_for.call(conditional.call(ir::Signal.new(name: 'enable', width: 1), zero))).not_to eq(expected)
  end

  it 'matches the two-state default image without overlooking a changed word or reset sensitivity' do
    ir = RHDL::Codegen::CIRCT::IR
    layout = AO486UnitSupport::CompiledLayout.new
    image = lambda do |data, reset_kind|
      mem = ir::Memory.new(name: 'ram', depth: 2, width: 8, initial_data: data)
      process = ir::Process.new(name: 'q', statements: [], clocked: true, clock: 'clk', reset: 'rst', reset_kind: reset_kind)
      layout.signature(ir::ModuleOp.new(name: 'Test', ports: [], nets: [], regs: [], assigns: [],
                                       processes: [process], memories: [mem]))
    end
    expected = image.call(nil, :sync)
    expect(image.call([0, 0], :sync)).to eq(expected)
    expect(image.call([0, 1], :sync)).not_to eq(expected)
    expect(image.call([0, 0], :async)).not_to eq(expected)
  end
end
