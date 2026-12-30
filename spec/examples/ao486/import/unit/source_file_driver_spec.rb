# frozen_string_literal: true

require 'spec_helper'

RSpec.describe RHDL::Examples::AO486::Unit::SourceFileDriver do
  let(:ir) { RHDL::Codegen::CIRCT::IR }
  let(:input) { ir::Signal.new(name: 'a', width: 4) }
  let(:limit) { ir::Literal.new(value: 7, width: 4) }

  def binary(op, left, right)
    ir::BinaryOp.new(op: op, left: left, right: right, width: 1)
  end

  def signature(expr)
    ports = [ir::Port.new(name: 'a', direction: :in, width: 4), ir::Port.new(name: 'q', direction: :out, width: 1)]
    mod = ir::ModuleOp.new(name: 'Compare', ports: ports, nets: [], regs: [], processes: [],
                          assigns: [ir::Assign.new(target: 'q', expr: expr)])
    described_class.normalized_semantic_signature_from_mlir(RHDL::Codegen::CIRCT::MLIR.generate(mod))
  end

  it 'checks fresh Ruby instance wiring before the compiler rewrites the logic' do
    child = Class.new(RHDL::Sim::Component) do
      def self.verilog_module_name = 'Bank'
      input :d
      output :y
      behavior { y <= d }
    end
    top = Class.new(RHDL::Sim::Component) do
      input :a
      input :b
      output :q
      instance :way, child
      port :a => [:way, :d]
      port [:way, :y] => :q
    end
    reference = <<~MLIR
      hw.module @Bank(in %d : i1, out y : i1) { hw.output %d : i1 }
      hw.module @Top(in %a : i1, in %b : i1, out q : i1) {
        %v = hw.instance "way" @Bank(d: %a: i1) -> (y: i1)
        hw.output %v : i1
      }
    MLIR
    expect(top).not_to receive(:to_ir_hierarchy)
    actual = described_class.raised_component_signature(top, 'Top')
    expected = described_class.normalized_semantic_signature_from_mlir(reference, module_names: ['Top'])
    swapped = described_class.normalized_semantic_signature_from_mlir(reference.sub('d: %a:', 'd: %b:'), module_names: ['Top'])
    expect(actual).to eq(expected.to_h.fetch('Top'))
    expect(actual).not_to eq(swapped.to_h.fetch('Top'))
  end

  it 'detects incorrect next state with an identical interface and reset after fresh FIRRTL compilation', timeout: 60 do
    register = lambda do |invert|
      Class.new(RHDL::Sim::SequentialComponent) do
        include RHDL::DSL::Sequential
        input :clk
        input :rst_n
        input :d
        output :q
        sequential clock: :clk do
          q <= mux(rst_n, invert ? ~d : d, 0)
        end
      end
    end
    correct = register.call(false)
    original = CIRCT.compile(correct, frontend: :ruby, top: 'State', fresh: true)
    reference = CIRCT.compile(original.bytecode, frontend: :mlir)
    expect(correct).to receive(:to_circt_design).with(top_name: 'State', fresh: true).and_call_original
    expect { described_class.check_compiled_outputs!(reference, correct) }.not_to raise_error
    expect { described_class.check_compiled_outputs!(reference, register.call(true)) }
      .to raise_error(RuntimeError, /cycle=.*q expected=.*actual=/)
  end

  it 'advances system and memory clocks and catches a stuck register after lowering', timeout: 60 do
    source = <<~MLIR
      hw.module @Register(in %clk_sys : i1, in %inclock : i1, in %clock0 : i1, in %d : i1, out q : i1) {
        %c1 = seq.to_clock %clk_sys
        %c2 = seq.to_clock %inclock
        %c3 = seq.to_clock %clock0
        %first = seq.compreg %d, %c1 : i1
        %second = seq.compreg %first, %c2 : i1
        %third = seq.compreg %second, %c3 : i1
        hw.output %third : i1
      }
    MLIR
    design = RHDL::Codegen::CIRCT::Design
    original = design.from_mlir(source)
    wrong = design.from_mlir(source.sub('compreg %d,', 'compreg %first,'))
    expect { described_class.check_design_outputs!(original, wrong) }
      .to raise_error(RuntimeError, /cycle=.*q expected=1 actual=0/)
  end

  it 'exercises both caches after their 128-clock startup' do
    %w[l1_icache l2_cache].each do |name|
      checks = {}
      vectors = described_class.comparison_vectors(name, [], checkpoints: checks)
      expect(vectors.fetch(32).fetch('RESET')).to eq(1)
      expect(vectors[33, 128]).to all(include('RESET' => 0))
      request, response = name == 'l1_icache' ? %w[CPU_REQ MEM_REQ] : %w[CPU_WE DDRAM_WE]
      expect(vectors.drop(161)).to include(include(request => 1))
      expect(checks.values).to include(include(response => 1))
    end
  end

  it 'detects tied-low TLB outputs that miss the VGA memory window', timeout: 60 do
    reference = RHDL::Codegen::CIRCT::Design.from_mlir(<<~MLIR)
      hw.module @tlb_memtype(in %physical: i32, out cache_disable: i1, out write_transparent: i1) {
        %start = hw.constant 0xa0000 : i32
        %end = hw.constant 0xc0000 : i32
        %above = comb.icmp uge %physical, %start : i32
        %below = comb.icmp ult %physical, %end : i32
        %vga = comb.and %above, %below : i1
        hw.output %vga, %vga : i1, i1
      }
    MLIR
    tied_low = Class.new(RHDL::Sim::Component) do
      input :physical, width: 32
      output :cache_disable
      output :write_transparent
      behavior do
        cache_disable <= lit(0, width: 1)
        write_transparent <= lit(0, width: 1)
      end
    end
    expect { described_class.check_compiled_outputs!(reference, tied_low) }
      .to raise_error(RuntimeError, /cache_disable expected=1 actual=0/)
  end

  it 'adds VGA boundaries, all conditions and completed arithmetic transactions to the base vectors' do
    physical = ir::Port.new(name: 'physical', direction: :in, width: 32)
    addresses = described_class.comparison_vectors('tlb_memtype', [physical])
    expect(addresses.take(32)).to eq(described_class.comparison_vectors('other', [physical]))
    expect(addresses.drop(32).map { |pins| pins.fetch('physical') }).to eq([0x9ffff, 0xa0000, 0xbffff, 0xc0000])

    flags = %w[oflag cflag sflag zflag pflag]
    inputs = flags.map { |name| ir::Port.new(name: name, direction: :in, width: 1) }
    inputs << ir::Port.new(name: 'index', direction: :in, width: 4)
    vectors = described_class.comparison_vectors('condition', inputs)
    expect(vectors.take(32)).to eq(described_class.comparison_vectors('other', inputs))
    combinations = vectors.drop(32).map { |pins| pins.values_at('index', *flags) }
    expect(combinations.sort).to eq((0..15).to_a.product(*Array.new(5, [0, 1])))

    { 'execute_divide' => [42, 43, 32], 'execute_multiply' => [59, 54, 31] }.each do |name, (unsigned, signed, decimal)|
      divide = name == 'execute_divide'
      busy = divide ? 'div_busy' : 'mult_busy'
      result = divide ? 'div_result_quotient' : 'mult_result'
      checks = {}
      trace = described_class.comparison_vectors(name, [], checkpoints: checks)
      completed = checks.filter_map do |step, outputs|
        next unless outputs[busy] == 0

        pins = trace.fetch(step)
        width = [8, 16, 32].fetch(pins.values_at('exe_is_8bit', 'exe_operand_16bit', 'exe_operand_32bit').index(1))
        start = step - (divide ? width + 2 : 1)
        expect(trace.fetch(start - 1).fetch('rst_n')).to eq(0)
        expect(trace[start..step]).to all(eq(pins))
        expect(pins).to include('rst_n' => 1, 'exe_reset' => 0)
        expect(checks.fetch(start)).to include(busy => 1)
        expect(outputs.fetch(result)).to be_positive
        [pins.fetch('exe_cmd'), width]
      end
      expect(completed).to match_array([unsigned, signed].product([8, 16, 32]) + [[decimal, 8]])
    end
  end

  { :<= => :<, :>= => :> }.each do |inclusive, strict|
    it "matches #{inclusive} only when the strict comparison and equality use the same operands" do
      expected = signature(binary(inclusive, input, limit))
      comparison = binary(strict, input, limit)
      equality = binary(:==, input, limit)
      different = binary(:==, input, ir::Literal.new(value: 8, width: 4))

      expect(signature(binary(:|, comparison, equality))).to eq(expected)
      expect(signature(comparison)).not_to eq(expected)
      expect(signature(binary(:|, comparison, different))).not_to eq(expected)
      expect(signature(binary(inclusive, limit, input))).not_to eq(expected)
    end
  end
end
