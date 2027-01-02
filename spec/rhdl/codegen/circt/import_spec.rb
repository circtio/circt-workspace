# frozen_string_literal: true

require 'spec_helper'
require 'circt/import'

RSpec.describe CIRCT::Import do
  let(:ir) { RHDL::Codegen::CIRCT::IR }
  let(:design) { RHDL::Codegen::CIRCT::Design }
  let(:instance) do
    <<~MLIR
      hw.module @top(in %a: i1, out y: i1) {
        %result = hw.instance "leaf" @child(a: %a : i1) -> (y: i1)
        hw.output %result : i1
      }
    MLIR
  end

  describe '.from_mlir' do
    it 'rejects dangling instances and nonstandard assembly even for non-strict reports' do
      old_signature = 'hw.module @old(%a: i1) -> (y: i1) { hw.output %a : i1 }'
      [instance, old_signature].each do |text|
        [true, false].each do |strict|
          result = described_class.from_mlir(text, strict: strict)
          expect(result).not_to be_success
          expect(result.modules).to be_empty
          expect(result.diagnostics.map(&:op)).to include('import.verify')
        end
      end
    end

    it 'retains typed external declarations in inspection reports without making a runnable hierarchy' do
      text = "hw.module.extern @child(in %a : i1, out y : i1)\n#{instance}"
      result, executable = design.import_mlir(text, top: 'top')
      expect(result).to be_success
      expect(result.modules.map(&:name)).to eq(['top'])
      expect(result.external_modules).to eq(['child'])
      expect(executable).to be_nil
    end

    it 'reads real bytecode and counts operations independently of comments or attributes' do
      text = <<~MLIR
        hw.module @Count(in %a: i8, out y: i8) {
          // hw.instance hw.output comb.add
          %v = comb.add %a, %a {sv.namehint = "comb.add"} : i8 loc("source.sv":5:14)
          hw.output %v : i8
        }
      MLIR
      compiled = design.from_mlir(text)
      [text, compiled.bytecode].each do |payload|
        report = described_class.from_mlir(payload, top: 'Count', strict: true)
        expect(report).to be_success, report.diagnostics.map(&:message).join("\n")
        expect(report.op_census).to eq('hw.module' => 1, 'comb.add' => 1, 'hw.output' => 1)
        span = report.module_spans.fetch('Count')
        expect(span.fetch(:end_line)).to be > span.fetch(:start_line)
        expr = report.modules.fetch(0).assigns.fetch(0).expr
        expect(expr.left).to equal(expr.right)
      end
    end

    it 'does not substitute another root when a named top is missing' do
      text = instance + "hw.module @child(in %a : i1, out y : i1) { hw.output %a : i1 }"
      result, executable = design.import_mlir(text, top: 'missing')
      expect(result).not_to be_success
      expect(result.diagnostics.map(&:op)).to include('import.closure')
      expect(executable).to be_nil
    end

    it 'shares the inputs to every operation in a deep expression graph' do
      depth = 1_024
      chain = (1..depth).map { |i| "%s#{i} = comb.add %s#{i - 1}, %s#{i - 1} : i8" }
      result = described_class.from_mlir(<<~MLIR, strict: true)
        hw.module @Deep(in %s0 : i8, out y : i8) {
          #{chain.join("\n")}
          hw.output %s#{depth} : i8
        }
      MLIR
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      expect(result.op_census['comb.add']).to eq(depth)
      expr = result.modules.first.assigns.first.expr
      depth.times do
        expect(expr.left).to equal(expr.right)
        expr = expr.left
      end
      expect(expr.name).to eq('s0')
    end

    it 'imports combinational and sequential modules' do
      mlir = <<~MLIR
        hw.module @adder(in %a: i8, in %b: i8, out y: i8) {
          %eq = comb.icmp eq %a, %b : i8
          %sum = comb.add %a, %b : i8
          %out = comb.mux %eq, %sum, %b : i8
          hw.output %out : i8
        }

        hw.module @regwrap(in %d: i8, in %clk: i1, out q: i8) {
          %clock = seq.to_clock %clk
          %state = seq.compreg %d, %clock : i8
          hw.output %state : i8
        }
      MLIR

      result = described_class.from_mlir(mlir)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      expect(result.modules.map(&:name)).to eq(%w[adder regwrap])

      adder = result.modules.find { |m| m.name == 'adder' }
      expect(adder.assigns.length).to eq(1)
      expect(adder.assigns.first.target).to eq('y')
      expect(adder.assigns.first.expr).to be_a(ir::Mux)
      expect(adder.assigns.first.expr.when_true.left.width).to eq(8)
      expect(adder.assigns.first.expr.when_true.right.width).to eq(8)

      regwrap = result.modules.find { |m| m.name == 'regwrap' }
      expect(regwrap.regs.map(&:name)).to include('state')
      process = regwrap.processes.first
      expect(process).to be_a(ir::Process)
      expect(process.clocked).to be(true)
      expect(process.clock).to eq('clk')
      expect(process.statements.first).to be_a(ir::SeqAssign)
      expect(process.statements.first.expr.width).to eq(8)
    end

    it 'does not intern same-named signals across different modules' do
      mlir = <<~MLIR
        hw.module @first(in %a: i1, out y: i1) {
          hw.output %a : i1
        }

        hw.module @second(in %a: i1, out y: i1) {
          hw.output %a : i1
        }
      MLIR

      result = described_class.from_mlir(mlir)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")

      first = result.modules.find { |mod| mod.name == 'first' }
      second = result.modules.find { |mod| mod.name == 'second' }
      first_signal = first.assigns.first.expr
      second_signal = second.assigns.first.expr

      aggregate_failures do
        expect(first_signal).to be_a(ir::Signal)
        expect(second_signal).to be_a(ir::Signal)
        expect(first_signal.name).to eq('a')
        expect(second_signal.name).to eq('a')
        expect(first_signal).not_to equal(second_signal)
      end
    end

    it 'imports comb.parity in strict mode' do
      mlir = <<~MLIR
        hw.module @parity_mod(in %a: i2, out y: i1) {
          %p = comb.parity %a : i2
          hw.output %p : i1
        }
      MLIR

      result = described_class.from_mlir(mlir, strict: true)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      mod = result.modules.first
      expect(mod.assigns.length).to eq(1)
      expect(mod.assigns.first.target).to eq('y')
      expect(mod.assigns.first.expr).to be_a(ir::UnaryOp)
      expect(mod.assigns.first.expr.op).to eq(:reduce_xor)
    end

    it 'imports modules with multiline hw.module signatures' do
      mlir = <<~MLIR
        hw.module @wide_adder(
          in %a: i8,
          in %b: i8,
          out y: i8
        ) {
          %sum = comb.add %a, %b : i8
          hw.output %sum : i8
        }
      MLIR

      result = described_class.from_mlir(mlir)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      expect(result.modules.length).to eq(1)

      mod = result.modules.first
      expect(mod.name).to eq('wide_adder')
      expect(mod.assigns.length).to eq(1)
      expect(mod.assigns.first.target).to eq('y')
      expect(mod.assigns.first.expr).to be_a(ir::BinaryOp)
      expect(mod.assigns.first.expr.left.width).to eq(8)
      expect(mod.assigns.first.expr.right.width).to eq(8)
    end

    it 'imports hw.module headers with attributes blocks' do
      mlir = <<~MLIR
        hw.module @attr_mod(in %a: i8, out y: i8) attributes {output_file = "attr_mod.sv"} {
          hw.output %a : i8
        }
      MLIR

      result = described_class.from_mlir(mlir)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      expect(result.modules.length).to eq(1)
      mod = result.modules.first
      expect(mod.name).to eq('attr_mod')
      expect(mod.assigns.length).to eq(1)
      expect(mod.assigns.first.target).to eq('y')
      expect(mod.assigns.first.expr).to be_a(ir::Signal)
      expect(mod.assigns.first.expr.name).to eq('a')
      expect(mod.assigns.first.expr.width).to eq(8)
    end

    it 'imports hw.module headers with nested attribute dictionaries' do
      mlir = <<~MLIR
        hw.module @attr_nested(in %a: i8, out y: i8)
        attributes {
          output_file = "attr_nested.sv",
          sv.module.flags = { keep = true, note = "x,y" }
        } {
          hw.output %a : i8
        }
      MLIR

      result = described_class.from_mlir(mlir)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      expect(result.modules.length).to eq(1)
      mod = result.modules.first
      expect(mod.name).to eq('attr_nested')
      expect(mod.assigns.length).to eq(1)
      expect(mod.assigns.first.target).to eq('y')
      expect(mod.assigns.first.expr).to be_a(ir::Signal)
      expect(mod.assigns.first.expr.name).to eq('a')
      expect(mod.assigns.first.expr.width).to eq(8)
    end

    it 'imports parameterized hw.module headers' do
      mlir = <<~MLIR
        hw.module @param_mod<WIDTH: i32 = 8, ENABLE: i1 = 1>(in %a: i8, out y: i8) {
          hw.output %a : i8
        }
      MLIR

      result = described_class.from_mlir(mlir)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      expect(result.modules.length).to eq(1)
      mod = result.modules.first
      expect(mod.name).to eq('param_mod')
      expect(mod.parameters).to eq({ 'WIDTH' => 8, 'ENABLE' => 1 })
      expect(mod.assigns.length).to eq(1)
      expect(mod.assigns.first.target).to eq('y')
    end

    it 'imports input/output ports with inline attributes' do
      mlir = <<~MLIR
        hw.module @port_attrs(in %a: i8 {sv.namehint = "a"}, out y: i8 {sv.namehint = "y"}) {
          hw.output %a : i8
        }
      MLIR

      result = described_class.from_mlir(mlir)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      expect(result.modules.length).to eq(1)
      mod = result.modules.first
      expect(mod.ports.map(&:name)).to eq(%w[a y])
      expect(mod.ports.map(&:width)).to eq([8, 8])
      expect(mod.assigns.length).to eq(1)
      expect(mod.assigns.first.target).to eq('y')
    end

    it 'imports ports when attribute strings include commas' do
      mlir = <<~MLIR
        hw.module @port_attr_commas(in %a: i8 {sv.attributes = "keep,mark"}, out y: i8 {sv.attributes = "out,mark"}) {
          hw.output %a : i8
        }
      MLIR

      result = described_class.from_mlir(mlir)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      expect(result.modules.length).to eq(1)
      mod = result.modules.first
      expect(mod.name).to eq('port_attr_commas')
      expect(mod.ports.map(&:name)).to eq(%w[a y])
      expect(mod.ports.map(&:width)).to eq([8, 8])
      expect(mod.assigns.length).to eq(1)
      expect(mod.assigns.first.target).to eq('y')
    end

    it 'imports seq.compreg reset form into muxed sequential assignment' do
      mlir = <<~MLIR
        hw.module @reg_with_reset(in %d: i8, in %clk: i1, in %rst: i1, out q: i8) {
          %c0 = hw.constant 0 : i8
          %clock = seq.to_clock %clk
          %state = seq.compreg %d, %clock reset %rst, %c0 : i8
          hw.output %state : i8
        }
      MLIR

      result = described_class.from_mlir(mlir)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      mod = result.modules.first
      expect(mod.regs.length).to eq(1)
      expect(mod.regs.first.name).to eq('state')
      expect(mod.regs.first.reset_value).to eq(0)

      process = mod.processes.first
      expect(process.reset).to eq('rst')
      expect(process.reset_active_low).to be(false)
      expect(process.reset_values).to eq('state' => 0)
      stmt = process.statements.first
      expect(stmt).to be_a(ir::SeqAssign)
      expect(stmt.expr).to be_a(ir::Mux)
      expect(stmt.expr.condition).to be_a(ir::Signal)
      expect(stmt.expr.condition.name).to eq('rst')
      expect(stmt.expr.when_true).to be_a(ir::Literal)
      expect(stmt.expr.when_true.value).to eq(0)
      expect(stmt.expr.when_false).to be_a(ir::Signal)
      expect(stmt.expr.when_false.name).to eq('d')
    end

    it 'imports seq.compreg with trailing attributes' do
      mlir = <<~MLIR
        hw.module @reg_attr(in %d: i8, in %clk: i1, in %rst: i1, out q: i8) {
          %c0 = hw.constant 0 : i8
          %clock = seq.to_clock %clk
          %state = seq.compreg %d, %clock reset %rst, %c0 {sv.namehint = "q"} : i8
          hw.output %state : i8
        }
      MLIR

      result = described_class.from_mlir(mlir)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      expect(result.modules.first.regs.first.name).to eq('state')
      expect(result.modules.first.processes.first.statements.first.expr).to be_a(ir::Mux)
    end

    it 'imports seq.to_clock plus seq.firreg as sequential state' do
      mlir = <<~MLIR
        hw.module @firreg_wrap(in %clk: i1, in %d: i8, out q: i8) {
          %clock = seq.to_clock %clk
          %state = seq.firreg %d clock %clock : i8
          hw.output %state : i8
        }
      MLIR

      result = described_class.from_mlir(mlir, strict: true)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")

      mod = result.modules.first
      expect(mod.regs.map(&:name)).to include('state')
      process = mod.processes.first
      expect(process.clocked).to be(true)
      expect(process.clock).to eq('clk')
      expect(process.statements.first).to be_a(ir::SeqAssign)
      expect(process.statements.first.expr).to be_a(ir::Signal)
      expect(process.statements.first.expr.name).to eq('d')
    end

    it 'preserves expression-based seq.to_clock values as real clock nets' do
      mlir = <<~MLIR
        hw.module @inv_clock_wrap(in %clk: i1, in %d: i8, out q: i8) {
          %one = hw.constant 1 : i1
          %nclk = comb.xor %clk, %one : i1
          %clock = seq.to_clock %nclk
          %state = seq.firreg %d clock %clock : i8
          hw.output %state : i8
        }
      MLIR

      result = described_class.from_mlir(mlir, strict: true)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")

      mod = result.modules.first
      clock = mod.processes.first.clock
      expect(mod.nets.map(&:name)).to include(clock)
      clock_assign = mod.assigns.find { |assign| assign.target.to_s == clock }
      expect(clock_assign).not_to be_nil
      expect(clock_assign.expr).to be_a(ir::BinaryOp)
      expect(clock_assign.expr.op).to eq(:^)

      process = mod.processes.first
      expect(process.clocked).to be(true)
      expect(process.clock).not_to eq('clk')
    end

    it 'imports multiline hw.instance operations' do
      mlir = <<~MLIR
        hw.module @child(in %a: i8, in %b: i8, out y: i8) {
          %sum = comb.add %a, %b : i8
          hw.output %sum : i8
        }

        hw.module @top(in %a: i8, in %b: i8, out y: i8) {
          %u_y = hw.instance "u" @child(
            a: %a: i8,
            b: %b: i8
          ) -> (
            y: i8
          )
          hw.output %u_y : i8
        }
      MLIR

      result = described_class.from_mlir(mlir)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      top = result.modules.find { |m| m.name == 'top' }
      expect(top).not_to be_nil
      expect(top.instances.length).to eq(1)

      inst = top.instances.first
      expect(inst.name).to eq('u')
      expect(inst.module_name).to eq('child')
      expect(inst.connections.map(&:port_name)).to include('a', 'b', 'y')
      expect(top.assigns.find { |a| a.target == 'y' }).not_to be_nil
    end

    it 'imports comb.extract and comb.concat expressions' do
      mlir = <<~MLIR
        hw.module @slice_concat(in %a: i8, in %b: i8, out y: i12) {
          %a_low = comb.extract %a from 0 : (i8) -> i4
          %cat = comb.concat %a_low, %b : i4, i8
          hw.output %cat : i12
        }
      MLIR

      result = described_class.from_mlir(mlir)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      mod = result.modules.first
      expect(mod.assigns.length).to eq(1)
      expr = mod.assigns.first.expr
      expect(expr).to be_a(ir::Concat)
      expect(expr.parts.first).to be_a(ir::Slice)
      expect(expr.width).to eq(12)
    end

    it 'imports additional arithmetic ops including div/mod/signed shift-right' do
      mlir = <<~MLIR
        hw.module @arith_ops(in %a: i8, in %b: i8, out q: i8, out r: i8, out s: i8) {
          %qv = comb.divu %a, %b : i8
          %rv = comb.modu %a, %b : i8
          %sv = comb.shrs %a, %b : i8
          hw.output %qv, %rv, %sv : i8, i8, i8
        }
      MLIR

      result = described_class.from_mlir(mlir)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      mod = result.modules.first
      by_target = mod.assigns.each_with_object({}) { |a, h| h[a.target] = a.expr }
      expect(by_target['q'].op).to eq(:/)
      expect(by_target['r'].op).to eq(:%)
      expect(by_target['s'].op).to eq(:'>>>')
    end

    it 'imports lines with trailing loc annotations' do
      mlir = <<~MLIR
        hw.module @passthrough(in %a: i8, out y: i8) {
          hw.output %a : i8 loc("rtl.sv":10:3)
        }

        hw.module @loc_annotated(in %a: i8, in %b: i8, in %clk: i1, out y: i8, out q: i8) {
          %sum = comb.add %a, %b : i8 loc("rtl.sv":20:5)
          %clock = seq.to_clock %clk
          %qv = seq.compreg %sum, %clock : i8 loc("rtl.sv":21:5)
          %iy = hw.instance "u" @passthrough(a: %a: i8) -> (y: i8) loc("rtl.sv":22:5)
          hw.output %iy, %qv : i8, i8 loc("rtl.sv":23:5)
        }
      MLIR

      result = described_class.from_mlir(mlir)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      mod = result.modules.find { |m| m.name == 'loc_annotated' }
      expect(mod).not_to be_nil
      expect(mod.instances.length).to eq(1)
      expect(mod.regs.map(&:name)).to include('qv')
      expect(mod.assigns.map(&:target)).to include('y', 'q')
    end

    it 'imports lines with trailing attribute dictionaries' do
      mlir = <<~MLIR
        hw.module @attr_line_ops(in %a: i8, in %b: i8, out y: i8) {
          %sum = comb.add %a, %b {sv.namehint = "sum"} : i8
          hw.output %sum : i8
        }
      MLIR

      result = described_class.from_mlir(mlir)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      expect(result.modules.length).to eq(1)
      mod = result.modules.first
      expect(mod.assigns.length).to eq(1)
      expect(mod.assigns.first.target).to eq('y')
      expect(mod.assigns.first.expr).to be_a(ir::BinaryOp)
      expect(mod.assigns.first.expr.op).to eq(:+)
      expect(mod.assigns.first.expr.width).to eq(8)
    end

    it 'preserves comb.icmp predicates as comparison operators' do
      mlir = <<~MLIR
        hw.module @cmp_ops(in %a: i8, in %b: i8, out lt: i1, out gt: i1, out ne: i1) {
          %ltv = comb.icmp ult %a, %b : i8
          %gtv = comb.icmp ugt %a, %b : i8
          %nev = comb.icmp ne %a, %b : i8
          hw.output %ltv, %gtv, %nev : i1, i1, i1
        }
      MLIR

      result = described_class.from_mlir(mlir)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      mod = result.modules.first
      expect(mod.assigns.length).to eq(3)

      by_target = mod.assigns.each_with_object({}) { |a, h| h[a.target] = a.expr }
      expect(by_target['lt'].op).to eq(:<)
      expect(by_target['gt'].op).to eq(:>)
      expect(by_target['ne'].op).to eq(:'!=')
    end

    it 'accepts hw.output with no values for modules without outputs' do
      mlir = <<~MLIR
        hw.module @no_outputs(in %a: i1) {
          hw.output
        }
      MLIR

      result = described_class.from_mlir(mlir)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      expect(result.modules.length).to eq(1)
      expect(result.modules.first.assigns).to be_empty
    end

    it 'imports multiline hw.output where values are on following lines' do
      mlir = <<~MLIR
        hw.module @wrapped_output(in %a: i8, in %b: i8, out y: i8) {
          %sum = comb.add %a, %b : i8
          hw.output
            %sum
            : i8
        }
      MLIR

      result = described_class.from_mlir(mlir)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      expect(result.modules.length).to eq(1)

      mod = result.modules.first
      expect(mod.assigns.length).to eq(1)
      expect(mod.assigns.first.target).to eq('y')
      expect(mod.assigns.first.expr).to be_a(ir::BinaryOp)
      expect(mod.assigns.first.expr.op).to eq(:+)
      expect(mod.assigns.first.expr.width).to eq(8)
    end

    it 'imports variadic comb.or/comb.and operations' do
      mlir = <<~MLIR
        hw.module @variadic_logic(in %a: i1, in %b: i1, in %c: i1, out yo: i1, out ya: i1) {
          %orv = comb.or %a, %b, %c : i1
          %andv = comb.and %a, %b, %c : i1
          hw.output %orv, %andv : i1, i1
        }
      MLIR

      result = described_class.from_mlir(mlir, strict: true)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      mod = result.modules.first

      by_target = mod.assigns.each_with_object({}) { |assign, h| h[assign.target] = assign.expr }
      expect(by_target['yo']).to be_a(ir::BinaryOp)
      expect(by_target['yo'].op).to eq(:|)
      expect(by_target['ya']).to be_a(ir::BinaryOp)
      expect(by_target['ya'].op).to eq(:&)
    end

    it 'parses comb.icmp operands when rhs has an inline attribute dict' do
      mlir = <<~MLIR
        hw.module @icmp_rhs_attr(in %a: i8, out y: i1) {
          %c-16_i8 = hw.constant -16 : i8
          %cmp = comb.icmp eq %a, %c-16_i8 {sv.namehint = "cmp_rhs"} : i8
          hw.output %cmp : i1
        }
      MLIR

      result = described_class.from_mlir(mlir, strict: true)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      assign = result.modules.first.assigns.first
      expect(assign.target).to eq('y')
      expect(assign.expr).to be_a(ir::BinaryOp)
      expect(assign.expr.op).to eq(:==)
    end

    it 'accepts untyped boolean hw.constant forms' do
      mlir = <<~MLIR
        hw.module @bool_const_untyped(out y: i1) {
          %false = hw.constant false
          hw.output %false : i1
        }
      MLIR

      result = described_class.from_mlir(mlir, strict: true)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      assign = result.modules.first.assigns.first
      expect(assign.target).to eq('y')
      expect(assign.expr).to be_a(ir::Literal)
      expect(assign.expr.value).to eq(0)
      expect(assign.expr.width).to eq(1)
    end

    it 'parses attr-bearing comb.mux and comb.extract operations' do
      mlir = <<~MLIR
        hw.module @attr_ops(in %sel: i1, in %a: i8, in %b: i8, out y: i1) {
          %m = comb.mux %sel, %a, %b {sv.namehint = "mx"} : i8
          %bit = comb.extract %m from 3 {sv.namehint = "bit3"} : (i8) -> i1
          hw.output %bit : i1
        }
      MLIR

      result = described_class.from_mlir(mlir, strict: true)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      assign = result.modules.first.assigns.first
      expect(assign.expr).to be_a(ir::Slice)
    end

    it 'parses comb.mux bin syntax emitted by circt-verilog' do
      mlir = <<~MLIR
        hw.module @bin_mux(in %sel: i1, in %a: i8, in %b: i8, out y: i8) {
          %m = comb.mux bin %sel, %a, %b : i8
          hw.output %m : i8
        }
      MLIR

      result = described_class.from_mlir(mlir, strict: true)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      assign = result.modules.first.assigns.first
      expect(assign.expr).to be_a(ir::Mux)
      expect(assign.expr.condition).to be_a(ir::Signal)
      expect(assign.expr.condition.name).to eq('sel')
    end

    it 'parses comb.replicate by lowering to concat expression' do
      mlir = <<~MLIR
        hw.module @replicate(in %a: i1, out y: i4) {
          %rep = comb.replicate %a : (i1) -> i4
          hw.output %rep : i4
        }
      MLIR

      result = described_class.from_mlir(mlir, strict: true)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      expr = result.modules.first.assigns.first.expr
      expect(expr).to be_a(ir::Concat)
      expect(expr.parts.length).to eq(4)
    end

    it 'parses variadic comb.add as folded binary additions' do
      mlir = <<~MLIR
        hw.module @variadic_add(in %a: i8, in %b: i8, in %c: i8, out y: i8) {
          %sum = comb.add %a, %b, %c : i8
          hw.output %sum : i8
        }
      MLIR

      result = described_class.from_mlir(mlir, strict: true)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      expect(result.diagnostics.none? { |diag| diag.message.include?('Unsupported variadic comb.add') }).to be(true)
      expr = result.modules.first.assigns.first.expr
      expect(expr).to be_a(ir::BinaryOp)
      expect(expr.op).to eq(:+)
    end

    it 'supports ceq/cne comb.icmp predicates without fallback diagnostics' do
      mlir = <<~MLIR
        hw.module @ceq_ops(in %a: i8, in %b: i8, out yeq: i1, out yne: i1) {
          %eqv = comb.icmp ceq %a, %b : i8
          %nev = comb.icmp cne %a, %b : i8
          hw.output %eqv, %nev : i1, i1
        }
      MLIR

      result = described_class.from_mlir(mlir, strict: true)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      expect(result.diagnostics.none? { |diag| diag.op == 'comb.icmp' && diag.message.include?('Unsupported') }).to be(true)
      by_target = result.modules.first.assigns.each_with_object({}) { |assign, h| h[assign.target] = assign.expr }
      expect(by_target['yeq'].op).to eq(:==)
      expect(by_target['yne'].op).to eq(:'!=')
    end

    it 'slices arrays in CIRCT index order with unsigned offsets' do
      mlir = <<~MLIR
        hw.module @array_slice(in %a: i8, in %b: i8, in %c: i8, in %d: i8, out y: i16) {
          %arr = hw.array_create %a, %b, %c, %d : i8
          %offset = hw.constant -2 : i2
          %slice = hw.array_slice %arr[%offset] : (!hw.array<4xi8>) -> !hw.array<2xi8>
          %packed = hw.bitcast %slice : (!hw.array<2xi8>) -> i16
          hw.output %packed : i16
        }
      MLIR

      result = described_class.from_mlir(mlir, strict: true)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      expect(result.modules.first.assigns.first.expr.parts.map(&:name)).to eq(%w[a b])
    end

    it 'parses seq.firmem read and write ports as CIRCT memory IR' do
      mlir = <<~MLIR
        hw.module @firmem_mod(in %clk: i1, in %addr: i2, in %waddr: i2, in %din: i8, in %we: i1, out y: i8) {
          %clock = seq.to_clock %clk
          %ram = seq.firmem 0, 1, undefined, port_order : <4 x 8>
          %rd = seq.firmem.read_port %ram[%addr], clock %clock : <4 x 8>
          seq.firmem.write_port %ram[%waddr] = %din, clock %clock enable %we : <4 x 8>
          hw.output %rd : i8
        }
      MLIR

      result = described_class.from_mlir(mlir, strict: true)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")

      mod = result.modules.first
      expect(mod.memories.map(&:name)).to eq(['ram'])
      expect(mod.memories.first.depth).to eq(4)
      expect(mod.memories.first.width).to eq(8)
      expect(mod.write_ports.length).to eq(1)
      expect(mod.write_ports.first.memory).to eq('ram')
      expect(mod.write_ports.first.clock).to eq('clk')
      expect(mod.assigns.first.expr).to be_a(ir::MemoryRead)
      expect(mod.assigns.first.expr.memory).to eq('ram')
      expect(mod.assigns.first.expr.addr).to be_a(ir::Signal)
      expect(mod.assigns.first.expr.addr.name).to eq('addr')
    end

    it 'parses masked seq.firmem forms as CIRCT memory IR' do
      mlir = <<~MLIR
        hw.module @firmem_masked_mod(in %clk: i1, in %addr: i5, in %waddr: i5, in %din: i72, in %we: i1, out y: i72) {
          %clock = seq.to_clock %clk
          %ram = seq.firmem 0, 1, undefined, undefined : <32 x 72, mask 1>
          %rd = seq.firmem.read_port %ram[%addr], clock %clock : <32 x 72, mask 1>
          seq.firmem.write_port %ram[%waddr] = %din, clock %clock enable %we : <32 x 72, mask 1>
          hw.output %rd : i72
        }
      MLIR

      result = described_class.from_mlir(mlir, strict: true)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")

      mod = result.modules.first
      expect(mod.memories.map(&:name)).to eq(['ram'])
      expect(mod.memories.first.depth).to eq(32)
      expect(mod.memories.first.width).to eq(72)
      expect(mod.write_ports.length).to eq(1)
      expect(mod.write_ports.first.memory).to eq('ram')
      expect(mod.write_ports.first.clock).to eq('clk')
      expect(mod.assigns.first.expr).to be_a(ir::MemoryRead)
      expect(mod.assigns.first.expr.memory).to eq('ram')
      expect(mod.assigns.first.expr.addr).to be_a(ir::Signal)
      expect(mod.assigns.first.expr.addr.name).to eq('addr')
    end

    it 'resolves forward SSA references used before definition' do
      mlir = <<~MLIR
        hw.module @forward_ref(in %a: i8, in %b: i8, out y: i1) {
          %use = comb.and %cmp, %c1_i1 : i1
          %c1_i1 = hw.constant 1 : i1
          %cmp = comb.icmp eq %a, %b : i8
          hw.output %use : i1
        }
      MLIR

      result = described_class.from_mlir(mlir, strict: true)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")

      expr = result.modules.first.assigns.first.expr
      expect(expr).to be_a(ir::BinaryOp)
      expect(expr.left).to be_a(ir::BinaryOp)
      expect(expr.left.op).to eq(:==)
    end
  end
end
