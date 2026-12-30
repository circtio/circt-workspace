# frozen_string_literal: true

require 'spec_helper'

RSpec.describe RHDL::Examples::AO486::Unit::SourceFileDriver do
  let(:ir) { RHDL::Codegen::CIRCT::IR }
  def compare!(mlir, component)
    reference = RHDL::Codegen::CIRCT::Design.from_mlir(mlir, top: 'Top')
    described_class.check_compiled_outputs!(reference, component)
  end

  it 'detects swapped same-width child wiring in a freshly compiled hierarchy', timeout: 90 do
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
    expect { compare!(reference, top) }.not_to raise_error
    expect { compare!(reference.sub('d: %a:', 'd: %b:'), top) }
      .to raise_error(RuntimeError, /q expected=.*actual=/)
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

  it 'checks the source and range of a descending slice through a named concatenation', timeout: 90 do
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
      hw.module @Top(in %a : i8, in %b : i8, out q : i3) {
        %value = comb.extract %a from 0 : (i8) -> i3
        hw.output %value : i3
      }
    MLIR
    expect { compare!(source, raised) }.not_to raise_error
    expect { compare!(source.sub('extract %a', 'extract %b'), raised) }
      .to raise_error(RuntimeError, /q expected=.*actual=/)
    expect { compare!(source.sub('from 0', 'from 1'), raised) }
      .to raise_error(RuntimeError, /q expected=.*actual=/)
  end

  it 'keeps both operands and the low bits of a nested, padded arithmetic result', timeout: 90 do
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
      hw.module @Top(in %a : i4, in %b : i4, out q : i4) {
        %value = comb.sub %a, %b : i4
        hw.output %value : i4
      }
    MLIR
    expect { compare!(source, raised) }.not_to raise_error
    expect { compare!(source.sub('sub %a, %b', 'sub %b, %a'), raised) }
      .to raise_error(RuntimeError, /q expected=.*actual=/)
    expect { compare!(source.sub('sub', 'add'), raised) }
      .to raise_error(RuntimeError, /q expected=.*actual=/)
  end
end
