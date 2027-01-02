# frozen_string_literal: true

require 'spec_helper'
require 'rhdl'
require 'tmpdir'

RSpec.describe 'CIRCT library parity', timeout: 90 do
  def with_sim(payload)
    sim = RHDL::Sim::Native::IR::Simulator.new(payload, backend: :interpreter)
    yield sim
  ensure
    sim&.close
  end

  def check_vectors(klass, width, cases)
    design = klass.to_circt_design(parameters: { width: width })
    [design, design.mlir].each do |payload|
      with_sim(payload) do |sim|
        cases.each do |inputs, outputs|
          inputs.each { |port, value| sim.poke(port.to_s, value) }
          sim.evaluate
          expect(outputs.keys.to_h { |port| [port, sim.peek(port.to_s)] }).to eq(outputs)
        end
      end
    end

    component = RubyReference.build(klass, width: width)
    cases.each do |inputs, outputs|
      inputs.each { |port, value| component.set_input(port, value) }
      component.propagate
      expect(outputs.keys.to_h { |port| [port, component.get_output(port)] }).to eq(outputs)
    end
  end

  it 'holds the reset-priority SR latch and its complement across MLIR serialization' do
    design = RHDL::HDL::SRLatch.to_circt_design
    [design, design.mlir, RHDL::Codegen::CIRCT::Design.from_mlir(design.mlir)].each do |payload|
      with_sim(payload) do |sim|
        [[0, 1, 1, 0], [1, 0, 1, 1], [0, 0, 1, 1], [1, 1, 0, 1], [1, 1, 1, 0]].each do |s, r, en, q|
          sim.poke('s', s)
          sim.poke('r', r)
          sim.poke('en', en)
          sim.evaluate
          expect([sim.peek('q'), sim.peek('qn')]).to eq([q, q ^ 1])
        end
      end
    end
  end

  it 'distinguishes a simultaneous latch update from an observable pulse' do
    latch = RHDL::HDL::SRLatch.new
    with_sim(latch.class.to_circt_design) do |sim|
      drive = lambda do |values, q|
        values.each do |name, value|
          latch.set_input(name, value)
          sim.poke(name.to_s, value)
        end
        latch.propagate
        sim.evaluate
        expect([latch.get_output(:q), latch.get_output(:qn)]).to eq([q, q ^ 1])
        expect([sim.peek('q'), sim.peek('qn')]).to eq([q, q ^ 1])
      end
      drive.call({ s: 0, r: 1, en: 1 }, 0)
      drive.call({ r: 0 }, 0)
      drive.call({ s: 1, en: 0 }, 0)
      drive.call({ s: 0, en: 1 }, 0)
      drive.call({ s: 1 }, 1)
      drive.call({ en: 0 }, 1)
      drive.call({ s: 0 }, 1)
    end
  end

  it 'uses the stack pointer reset parameter for Ruby and compiled simulation' do
    component = RubyReference.build(RHDL::HDL::StackPointer, width: 12, initial_rhdl: 0xabc)
    component.set_input(:rst, 1)
    component.propagate
    expect([component.get_output(:q), component.get_output(:empty)]).to eq([0xabc, 1])
    design = RHDL::Codegen::CIRCT::Design.compile_instance(component)
    with_sim(design.mlir) do |sim|
      sim.poke('rst', 1)
      sim.poke('clk', 1)
      sim.tick
      sim.evaluate
      expect([sim.peek('q'), sim.peek('empty')]).to eq([0xabc, 1])
    end
  end

  [4, 8, 12].each do |width|
    mask = (1 << width) - 1
    sign = 1 << (width - 1)

    it "preserves the carry into the borrow test for width #{width}" do
      check_vectors(RHDL::HDL::Subtractor, width, [
        [{ a: mask, b: mask, bin: 1 }, { diff: mask, bout: 1, overflow: 0 }],
        [{ a: sign - 1, b: mask, bin: 0 }, { diff: sign, bout: 1, overflow: 1 }]
      ])
    end

    it "indicates carry and borrow at width #{width}" do
      check_vectors(RHDL::HDL::IncDec, width, [
        [{ a: mask, inc: 1 }, { result: 0, cout: 1 }],
        [{ a: 0, inc: 0 }, { result: mask, cout: 1 }]
      ])
    end

    it "takes the sign and overflow flags from the #{width}-bit result" do
      check_vectors(RHDL::HDL::AddSub, width, [
        [{ a: sign - 1, b: 1, sub: 0 }, { result: sign, negative: 1, overflow: 1, cout: 0 }],
        [{ a: mask, b: 1, sub: 0 }, { result: 0, zero: 1, cout: 1 }],
        [{ a: 0, b: 1, sub: 1 }, { result: mask, negative: 1, cout: 1 }]
      ])
    end

    it "compares signed #{width}-bit operands using their top bit" do
      check_vectors(RHDL::HDL::Comparator, width, [
        [{ a: sign, b: 1, signed_cmp: 1 }, { lt: 1, gt: 0 }],
        [{ a: sign, b: 1, signed_cmp: 0 }, { lt: 0, gt: 1 }]
      ])
    end

    it "uses the configured ALU width of #{width} for arithmetic and rotation" do
      alu = RHDL::HDL::ALU
      check_vectors(alu, width, [
        [{ a: mask, b: mask, cin: 1, op: alu::OP_SUB }, { result: mask, cout: 1 }],
        [{ a: sign - 1, b: 1, cin: 0, op: alu::OP_ADD }, { result: sign, overflow: 1, negative: 1 }],
        [{ a: mask, b: 2, cin: 0, op: alu::OP_MUL }, { result: mask - 1, cout: 1 }],
        [{ a: mask, b: 0, cin: 0, op: alu::OP_DIV }, { result: 0, cout: 1, zero: 1 }],
        [{ a: mask, b: 0, cin: 0, op: alu::OP_MOD }, { result: 0, cout: 1, zero: 1 }],
        [{ a: sign, b: 2, cin: 0, op: alu::OP_ROL }, { result: 2 }],
        [{ a: 1, b: 1, cin: 0, op: alu::OP_ROR }, { result: sign }],
        [{ a: sign, b: 1, cin: 0, op: alu::OP_SAR }, { result: sign | (sign >> 1) }]
      ])
    end

    it "resets the stack pointer to the maximum #{width}-bit value" do
      design = RHDL::HDL::StackPointer.to_circt_design(parameters: { width: width })
      [design, design.mlir].each do |payload|
        with_sim(payload) do |sim|
          sim.poke('rst', 1)
          sim.poke('clk', 1)
          sim.tick
          sim.evaluate
          expect([sim.peek('q'), sim.peek('empty')]).to eq([mask, 1])
        end
      end
    end
  end

  # Use the directly named library classes. The 8-bit example also
  # defines nested RHDL::HDL classes with its own integration tests.
  library = RHDL::Codegen.discover_components.select { |klass| klass.name.match?(/\ARHDL::HDL::[^:]+\z/) }
                         .sort_by(&:name)

  # Compare the default in-process graph and compiled hardware to the Ruby interpreter.
  # Sample both clock levels so an asynchronous reset cannot pass as synchronous.
  def compare_trace(klass, *simulators)
    chip = RubyReference.build(klass)
    graph = klass.from_definition(chip.definition)
    expect([chip.backend, graph.backend]).to eq(%i[ruby graph])
    inputs = chip.inputs.transform_values(&:width)
    outputs = chip.outputs.keys
    expect(outputs).not_to be_empty
    random = Random.new(123_444)
    clocks = inputs.key?(:clk) ? [0, 1] : [nil]
    64.times do |step|
      values = inputs.transform_values do |width|
        case step
        when 0 then 0
        when 1 then (1 << width) - 1
        when 2 then 1
        when 3 then 1 << (width - 1)
        else random.rand(1 << width)
        end
      end
      values[:rst] = (step.zero? || step == 32) ? 1 : 0 if inputs.key?(:rst)
      clocks.each do |clk|
        values[:clk] = clk unless clk.nil?
        [chip, graph].each do |model|
          values.each { |name, value| model.set_input(name, value) }
          model.propagate
        end
        expected = outputs.to_h { |name| [name, chip.get_output(name)] }
        observed = outputs.to_h { |name| [name, graph.get_output(name)] }
        expect(observed).to eq(expected), "step #{step}, inputs #{values}, Ruby #{expected}, graph #{observed}"
        simulators.each do |sim|
          # Each row is one sample. Settling between pins can introduce
          # a spurious pulse on an enabled latch.
          values.each { |name, value| sim.poke(name.to_s, value) }
          sim.tick unless clk.nil?
          sim.evaluate
          actual = outputs.to_h { |name| [name, sim.peek(name.to_s)] }
          expect(actual).to eq(expected), "step #{step}, inputs #{values}, Ruby #{expected}, compiled #{actual}"
        end
      end
    end
  ensure
    graph&.close
  end

  context 'fresh FIRRTL compilation' do
    library.each do |klass|
      it "matches every Ruby output of #{klass}" do
        design = klass.to_circt_design(fresh: true)
        expect(design.provenance).to include('frontend' => 'ruby', 'lowering' => 'firrtl')
        with_sim(design) { |sim| compare_trace(klass, sim) }
      end
    end
  end

  context 'Verilog round trip', slow: true do
    def round_trip(design)
      top = design.top.name.to_s
      Dir.mktmpdir do |dir|
        path = File.join(dir, 'design.v')
        output = File.join(dir, 'design.mlir')
        File.write(path, RHDL::Codegen.verilog(design))
        result = RHDL::Codegen::CIRCT::Tooling.verilog_to_circt_mlir(
          verilog_path: path, out_path: output, extra_args: ["--top=#{top}"]
        )
        expect(result[:success]).to be(true), result[:stderr]
        raised = RHDL::Codegen.raise_circt_components(File.read(output), namespace: Module.new, top: top, strict: true)
        expect(raised.success?).to be(true), raised.diagnostics.map(&:message).join("\n")
        raised.components.fetch(top).to_circt_design(fresh: true)
      end
    end

    library.each do |klass|
      it "preserves every output of #{klass} after strict import and fresh Ruby elaboration" do
        design = klass.to_circt_design
        fresh = round_trip(design)
        expect(fresh.source_map.values).to all(eq(:generated))
        with_sim(design) do |original|
          with_sim(fresh) { |rebuilt| compare_trace(klass, original, rebuilt) }
        end
      end
    end
  end
end
