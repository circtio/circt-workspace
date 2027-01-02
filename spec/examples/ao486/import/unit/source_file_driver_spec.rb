# frozen_string_literal: true

require 'spec_helper'

RSpec.describe RHDL::Examples::AO486::Unit::SourceFileDriver do
  let(:ir) { RHDL::Codegen::CIRCT::IR }
  def compare!(mlir, component)
    reference = RHDL::Codegen::CIRCT::Design.from_mlir(mlir, top: 'Top')
    described_class.check_compiled_outputs!(reference, component)
  end

  def sampled_value(name, pin, flags = {}, bits: '1xx0', step: 8, level: 1, inputs: {})
    sample = flags.merge(pin => bits)
    described_class.expected_output(name, pin, sample, step: step, level: level, inputs: inputs) { 0b0011 }
  end

  it 'rejects Icarus X on a combinational output even when the two-state models agree' do
    component = Class.new(RHDL::Sim::Component) do
      input :a
      output :q
      behavior { q <= a }
    end
    reference = RHDL::Codegen::CIRCT::Design.from_mlir(<<~MLIR, top: 'Top')
      hw.module @Top(in %a : i1, out q : i1) { hw.output %a : i1 }
    MLIR
    allow(described_class).to receive(:sample_original).and_return(Array.new(32, 'x'))
    expect { described_class.check_compiled_outputs!(reference, component, session: true) }
      .to raise_error(RuntimeError, /Top\.q .*X.*step=0/)
  end

  it 'uses Icarus for known bits and the two-state reference only for inactive payload X bits' do
    [
      ['ao486', 'avm_address', { 'avm_read' => '0', 'avm_write' => '0' }],
      ['memory', 'avm_byteenable', { 'avm_read' => '0', 'avm_write' => '0' }],
      ['avalon_mem', 'avm_writedata', { 'avm_read' => '0', 'avm_write' => '0' }],
      ['avalon_mem', 'readburst_data_out', { 'readburst_done' => '0' }],
      ['avalon_mem', 'snoop_be', { 'snoop_we' => '0' }],
      ['icache', 'readcode_address', { 'readcode_do' => '0' }],
      ['icache', 'prefetchfifo_write_data', { 'prefetchfifo_write_do' => '0' }],
      ['l1_icache', 'CPU_DATA', { 'CPU_VALID' => '0', 'CPU_DONE' => '0' }],
      ['l1_icache', 'MEM_ADDR', { 'MEM_REQ' => '0' }],
      ['memory_read', 'read_data', { 'read_done' => '0' }],
      ['prefetch_fifo', 'prefetchfifo_accept_data', { 'prefetchfifo_accept_empty' => '1' }],
      ['simple_fifo_mlab', 'q', { 'empty' => '1' }]
    ].each do |name, pin, idle|
      expect(sampled_value(name, pin, idle)).to eq(0b1010)
      idle.each do |flag, inactive|
        [inactive.tr('01', '10'), 'x'].each do |bad|
          expect { sampled_value(name, pin, idle.merge(flag => bad)) }.to raise_error(RuntimeError, /X.*step=8/)
        end
      end
    end
  end

  it 'bounds startup X by reset and the measured pipeline depth on both clock phases' do
    reset = { 'rst_n' => 0 }
    expect(sampled_value('ao486', 'trace_wr_eip', step: 0, level: 0, inputs: reset)).to eq(0b1010)
    expect { sampled_value('ao486', 'trace_wr_eip', step: 0, level: 1, inputs: reset) }.to raise_error(/X/)
    expect { sampled_value('ao486', 'trace_wr_eip', step: 16, level: 0, inputs: reset) }.to raise_error(/X/)
    [
      ['simple_mult', 'out', 2, {}],
      ['execute_multiply', 'mult_result', 2, { 'mult_busy' => '1' }],
      ['execute', 'exe_mult_overflow', 3, { 'exe_ready' => '0' }],
      ['memory', 'read_done', 2, {}],
      ['read', 'rd_debug_read', 2, { 'rd_ready' => '0' }],
      ['prefetch', 'delivered_eip', 2, {}]
    ].each do |name, pin, depth, flags|
      expect(sampled_value(name, pin, flags, step: depth - 1, level: 0)).to eq(0b1010)
      expect { sampled_value(name, pin, flags, step: depth - 1, level: 1) }.to raise_error(/X/)
    end
    expect { sampled_value('execute_multiply', 'mult_result', { 'mult_busy' => '0' }, step: 0) }.to raise_error(/X/)
  end

  it 'rejects high impedance at startup and on inactive buses' do
    expect { sampled_value('simple_mult', 'out', bits: 'z', step: 0, level: 0) }.to raise_error(/high-impedance/)
    expect { sampled_value('memory', 'read_data', { 'read_done' => '0' }, bits: 'z0x') }
      .to raise_error(/high-impedance/)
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
    expect(top).to receive(:to_circt_design).with(top_name: 'Top', fresh: true).twice.and_call_original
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

  it 'checks a register mux against a conditional update, including its guard, value, destination and reset', timeout: 90 do
    register = Class.new(RHDL::Sim::SequentialComponent) do
      include RHDL::DSL::Sequential
      input :inclock
      input :rst_n
      input :clear
      input :enable
      input :d, width: 4
      output :q, width: 4
      output :r, width: 4
      sequential clock: :inclock, reset: :rst_n, reset_active_low: true, reset_kind: :sync, reset_values: { q: 0, r: 0 } do
        q <= if_chain(width: 4).when_cond(clear, 0).else_val(d)
        r <= d
      end
    end
    mux = <<~MLIR
      hw.module @Register(in %inclock : i1, in %rst_n : i1, in %clear : i1, in %enable : i1, in %d : i4,
                          out q : i4, out r : i4) {
        %clk = seq.to_clock %inclock
        %zero = hw.constant 0 : i4
        %one = hw.constant 1 : i4
        %value = comb.mux %clear, %zero, %d : i4
        %next = comb.mux %rst_n, %value, %zero : i4
        %other = comb.mux %rst_n, %d, %zero : i4
        %q = seq.compreg %next, %clk : i4
        %r = seq.compreg %other, %clk : i4
        hw.output %q, %r : i4, i4
      }
    MLIR
    design = RHDL::Codegen::CIRCT::Design
    lowered = register.to_circt_design(top_name: 'Register', fresh: true)
    expect(lowered.provenance.fetch('lowering')).to eq('firrtl')
    expect { described_class.check_design_outputs!(design.from_mlir(mux), lowered) }.not_to raise_error
    [mux.sub('%clear, %zero', '%enable, %zero'), mux.sub('%clear, %zero', '%clear, %one'),
     mux.sub('%value, %zero', '%value, %one'), mux.sub('%q, %r', '%r, %q')].each do |wrong|
      expect { described_class.check_design_outputs!(design.from_mlir(wrong), lowered) }
        .to raise_error(RuntimeError, /cycle=.*q expected=.*actual=/)
    end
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
