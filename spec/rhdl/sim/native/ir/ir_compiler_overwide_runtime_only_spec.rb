# frozen_string_literal: true

require 'spec_helper'
require 'rhdl/codegen'

RSpec.describe 'IR compiler overwide runtime-only support' do
  it 'clocks wide registers on a compiled Game Boy bus without discarding its clock schedule', timeout: 90 do
    skip 'IR compiler unavailable' unless RHDL::Sim::Native::IR::COMPILER_AVAILABLE

    component = stub_const('WidePalette', Class.new(RHDL::Sim::Component))
    component.include(RHDL::DSL::Sequential)
    component.input :clk_sys
    component.input :ce
    component.input :palette_data, width: 512
    component.output :lcd_clkena
    component.output :lcd_data_gb, width: 2
    component.output :palette, width: 512
    component.behavior do
      lcd_clkena <= ce
      lcd_data_gb <= palette[511..510]
    end
    component.sequential(clock: :clk_sys) { palette <= palette_data }

    sim = RHDL::Sim::Native::IR::Simulator.new(
      component.to_circt_design.runtime_json, backend: :compiler, trim_batched_gameboy_state: true
    )
    expect(sim).to be_compiled
    expect(sim.runner_kind).to eq(:gameboy)
    [1, 3, 0, 2].each do |pixel|
      value = (pixel << 510) | 0x1234
      sim.poke('palette_data', value)
      expect(sim.run_gb_cycles(1).fetch(:cycles_run)).to eq(1)
      expect(sim.peek('palette')).to eq(value)
      expect(sim.peek('lcd_data_gb')).to eq(pixel)
    end
  ensure
    sim&.close
  end

  def packet_probe
    Class.new(CIRCT::SequentialComponent) do
      input :clk
      input :rst
      input :load
      input :flag
      input :opcode, width: 4
      input :tag, width: 12
      input :payload_hi, width: 64
      input :payload_lo, width: 64
      wire :packet, width: 145
      output :packet_msb
      output :packet_opcode, width: 4
      output :packet_tag, width: 12
      output :packet_hi, width: 64
      output :packet_lo, width: 64

      sequential(clock: :clk) do
        packet <= mux(load, cat(flag, opcode, tag, payload_hi, payload_lo), packet)
      end

      behavior do
        packet_msb <= packet[144]
        packet_opcode <= packet[143..140]
        packet_tag <= packet[139..128]
        packet_hi <= packet[127..64]
        packet_lo <= packet[63..0]
      end
    end.to_circt_design(top_name: 'compiler_overwide_packet_probe')
  end

  def repeated_bit_concat
    Class.new(CIRCT::Component) do
      input :bit
      output :packed, width: 34
      behavior { packed <= cat(*Array.new(34) { bit }) }
    end.to_circt_design(top_name: 'compiler_repeated_bit_concat_probe')
  end

  def distinct_concat(bits)
    Class.new(CIRCT::Component) do
      input :word, width: 20
      output :packed, width: 20
      behavior { packed <= cat(*bits.map { |index| word[index] }) }
    end.to_circt_design(top_name: 'compiler_large_distinct_concat_probe')
  end

  def compare_mux
    Class.new(CIRCT::Component) do
      input :a, width: 8
      input :b, width: 8
      input :sel
      output :lt
      output :eq
      output :chosen, width: 8
      behavior do
        lt <= (a < b)
        eq <= (a == b)
        chosen <= mux(sel, a, b)
      end
    end.to_circt_design(top_name: 'compiler_compare_mux_probe')
  end

  def word_packet(count)
    indices = (count - 1).downto(0).to_a
    slices = count == 5 ? [4, 3, 0] : indices
    Class.new(CIRCT::SequentialComponent) do
      input :clk
      input :rst
      input :load
      indices.each { |i| input :"word#{i}", width: 64 }
      wire :packet, width: count * 64
      slices.each { |i| output :"packet_word#{i}", width: 64 }

      sequential(clock: :clk) do
        packet <= mux(load, cat(*indices.map { |i| self[:"word#{i}"] }), packet)
      end

      behavior do
        slices.each { |i| self[:"packet_word#{i}"] <= packet[(i * 64 + 63)..(i * 64)] }
      end
    end.to_circt_design(top_name: "compiler_overwide_packet#{count * 64}_probe")
  end

  def repeated_packet
    Class.new(CIRCT::Component) do
      input :word, width: 64
      output :packed, width: 256
      4.times { |i| output :"packet_word#{i}", width: 64 }

      behavior do
        packed <= cat(word, word, word, word)
        4.times { |i| self[:"packet_word#{i}"] <= packed[(i * 64 + 63)..(i * 64)] }
      end
    end.to_circt_design(top_name: 'compiler_repeated_packet256_probe')
  end

  # Supply a shared expression explicitly. FIRRTL can legally inline these
  # slices, which would no longer exercise the simulator's expr_ref cache.
  def wide_expr_ref_json
    source = { kind: 'signal', name: 'word', width: 64 }
    parts = 3.downto(0).map { |i| "packet_word#{i}" }
    JSON.generate(
      circt_json_version: 1, dialects: %w[hw comb seq],
      modules: [{
        name: 'compiler_wide_expr_ref_probe',
        ports: [{ name: 'word', direction: 'in', width: 64 }] +
               parts.map { |name| { name: name, direction: 'out', width: 64 } },
        exprs: [{ kind: 'concat', parts: [source] * 4, width: 256 }],
        assigns: parts.map.with_index do |name, index|
          low = (3 - index) * 64
          slice = { kind: 'slice', base: { kind: 'expr_ref', id: 0, width: 256 },
                    range_begin: low + 63, range_end: low, width: 64 }
          { target: name, expr: slice }
        end,
        nets: [], regs: [], processes: [], instances: [], memories: [], write_ports: [], sync_read_ports: [], parameters: {}
      }]
    )
  end

  def mul_acc
    Class.new(CIRCT::SequentialComponent) do
      input :clk
      input :rst
      input :load
      input :a, width: 65
      input :b, width: 65
      wire :acc, width: 139
      output :acc_hi, width: 11
      output :acc_mid, width: 64
      output :acc_lo, width: 64

      sequential(clock: :clk) do
        acc <= mux(load, (a * b).resize(139).add_wrap(3), acc)
      end

      behavior do
        acc_hi <= acc[138..128]
        acc_mid <= acc[127..64]
        acc_lo <= acc[63..0]
      end
    end.to_circt_design(top_name: 'compiler_overwide_mul_acc_probe')
  end

  # Exercise the simulator's signed JSON integer parser directly. The frontend
  # masks and folds this literal before emitting the verified hardware.
  def negative_literal_json
    literal = { kind: 'literal', value: (-((1 << 140) - 0x1234)).to_s, width: 145 }
    JSON.generate(
      circt_json_version: 1, dialects: %w[hw comb seq],
      modules: [{
        name: 'compiler_overwide_negative_literal_probe',
        ports: [
          { name: 'literal_top', direction: 'out', width: 17 },
          { name: 'literal_low', direction: 'out', width: 64 }
        ],
        assigns: [
          { target: 'literal_top', expr: { kind: 'slice', base: literal, range_begin: 144, range_end: 128, width: 17 } },
          { target: 'literal_low', expr: { kind: 'slice', base: literal, range_begin: 63, range_end: 0, width: 64 } }
        ],
        nets: [], regs: [], processes: [], instances: [], memories: [], write_ports: [], sync_read_ports: [], parameters: {}
      }]
    )
  end

  def overwide_memory
    Class.new(CIRCT::Component) do
      input :clk
      input :rst
      input :we
      input :write_addr, width: 2
      input :read_addr, width: 2
      input :flag, width: 2
      input :payload_hi, width: 64
      input :payload_lo, width: 64
      wire :packet, width: 130
      %i[sync comb].each do |port|
        wire :"#{port}_packet", width: 130
        output :"#{port}_flag", width: 2
        output :"#{port}_hi", width: 64
        output :"#{port}_lo", width: 64
      end
      memory :packet_mem, depth: 4, width: 130
      sync_write :packet_mem, clock: :clk, enable: :we, addr: :write_addr, data: :packet
      sync_read :sync_packet, from: :packet_mem, clock: :clk, addr: :read_addr
      async_read :comb_packet, from: :packet_mem, addr: :read_addr

      behavior do
        packet <= cat(flag, payload_hi, payload_lo)
        %i[sync comb].each do |port|
          data = self[:"#{port}_packet"]
          self[:"#{port}_flag"] <= data[129..128]
          self[:"#{port}_hi"] <= data[127..64]
          self[:"#{port}_lo"] <= data[63..0]
        end
      end
    end.to_circt_design(top_name: 'compiler_overwide_memory_probe')
  end

  def create_compiler(design_or_runtime)
    skip 'IR compiler backend unavailable' unless RHDL::Sim::Native::IR::COMPILER_AVAILABLE

    runtime_json = RHDL::Sim::Native::IR.sim_json(design_or_runtime, backend: :compiler)
    RHDL::Sim::Native::IR::Simulator.new(runtime_json, backend: :compiler)
  end

  def step(sim)
    sim.poke('clk', 0)
    sim.evaluate
    sim.poke('clk', 1)
    sim.tick
    sim.poke('clk', 0)
    sim.evaluate
  end

  it 'captures and slices a 145-bit packet register on the compiler backend' do
    sim = create_compiler(packet_probe)
    sim.reset

    sim.poke('rst', 0)
    sim.poke('load', 1)
    sim.poke('flag', 1)
    sim.poke('opcode', 0xA)
    sim.poke('tag', 0xBEE)
    sim.poke('payload_hi', 0x0123_4567_89AB_CDEF)
    sim.poke('payload_lo', 0xFEDC_BA98_7654_3210)

    step(sim)

    aggregate_failures do
      expect(sim.compiled?).to be(true)
      expect(sim.peek('packet_msb')).to eq(1)
      expect(sim.peek('packet_opcode')).to eq(0xA)
      expect(sim.peek('packet_tag')).to eq(0xBEE)
      expect(sim.peek('packet_hi')).to eq(0x0123_4567_89AB_CDEF)
      expect(sim.peek('packet_lo')).to eq(0xFEDC_BA98_7654_3210)
    end
  end

  it 'uses the repeat helper for repeated narrow concat patterns on the compiler backend' do
    sim = create_compiler(repeated_bit_concat)
    sim.reset

    sim.poke('bit', 1)
    sim.evaluate

    aggregate_failures do
      expect(sim.compiled?).to be(true)
      expect(sim.peek('packed')).to eq((1 << 34) - 1)
      expect(sim.generated_code.scan(/repeat_pattern_u128\(/).length).to be >= 2
    end
  end

  let(:concat_words) { [0xABCDE, 0, 0xFFFFF] + Array.new(20) { |bit| 1 << bit } }

  it 'preserves every bit when the frontend folds contiguous slices into a wire' do
    sim = create_compiler(distinct_concat(19.downto(0)))
    sim.reset
    expect(sim.compiled?).to be(true)
    concat_words.each do |word|
      sim.poke('word', word)
      sim.evaluate
      expect(sim.peek('packed')).to eq(word)
    end
  ensure
    sim&.close
  end

  it 'materializes large distinct narrow concat patterns on the compiler backend' do
    # A high-to-low run reconstructs the input and CIRCT can fold it to a
    # wire. Reverse the bit order so all 20 slices reach the Rust emitter.
    sim = create_compiler(distinct_concat(0.upto(19)))
    sim.reset

    concat_words.each do |word|
      sim.poke('word', word)
      sim.evaluate
      expect(sim.peek('packed')).to eq(format('%020b', word).reverse.to_i(2))
    end
    aggregate_failures do
      expect(sim.compiled?).to be(true)
      expect(sim.generated_code).to include('let mut concat_')
      expect(sim.generated_code.scan(/concat_\d+ \|=.*signal_slice_u128\(/).length).to eq(20)
    end
  ensure
    sim&.close
  end

  it 'uses compact helpers for narrow compare and mux patterns on the compiler backend' do
    sim = create_compiler(compare_mux)
    sim.reset

    sim.poke('a', 0x12)
    sim.poke('b', 0x34)
    sim.poke('sel', 1)
    sim.evaluate

    aggregate_failures do
      expect(sim.compiled?).to be(true)
      expect(sim.peek('lt')).to eq(1)
      expect(sim.peek('eq')).to eq(0)
      expect(sim.peek('chosen')).to eq(0x12)
      expect(sim.generated_code).to include('bool_to_u128(')
      expect(sim.generated_code).to include('mux_u128(')
    end
  end

  it 'captures and slices a 256-bit packet register on the compiler backend' do
    sim = create_compiler(word_packet(4))
    sim.reset

    sim.poke('rst', 0)
    sim.poke('load', 1)
    sim.poke('word3', 0x0123_4567_89AB_CDEF)
    sim.poke('word2', 0x1111_2222_3333_4444)
    sim.poke('word1', 0x5555_6666_7777_8888)
    sim.poke('word0', 0x9999_AAAA_BBBB_CCCC)

    step(sim)

    aggregate_failures do
      expect(sim.compiled?).to be(true)
      expect(sim.peek('packet_word3')).to eq(0x0123_4567_89AB_CDEF)
      expect(sim.peek('packet_word2')).to eq(0x1111_2222_3333_4444)
      expect(sim.peek('packet_word1')).to eq(0x5555_6666_7777_8888)
      expect(sim.peek('packet_word0')).to eq(0x9999_AAAA_BBBB_CCCC)
    end
  end

  it 'reuses a single wide signal load across repeated 256-bit slices on the compiler backend' do
    sim = create_compiler(word_packet(4))
    sim.reset

    sim.poke('rst', 0)
    sim.poke('load', 1)
    sim.poke('word3', 0x0123_4567_89AB_CDEF)
    sim.poke('word2', 0x1111_2222_3333_4444)
    sim.poke('word1', 0x5555_6666_7777_8888)
    sim.poke('word0', 0x9999_AAAA_BBBB_CCCC)

    step(sim)

    aggregate_failures do
      expect(sim.compiled?).to be(true)
      expect(sim.generated_code.scan(/wide_load_signal\(s, wh, /).length).to eq(1)
      expect(sim.generated_code.scan(/wide_slice_u128\(wide_load_signal\(s, wh, /).length).to eq(0)
    end
  end

  it 'uses a compact helper for repeated 256-bit concat patterns on the compiler backend' do
    sim = create_compiler(repeated_packet)
    sim.reset

    sim.poke('word', 0x0123_4567_89AB_CDEF)
    sim.evaluate

    aggregate_failures do
      expect(sim.compiled?).to be(true)
      expect(sim.peek('packet_word3')).to eq(0x0123_4567_89AB_CDEF)
      expect(sim.peek('packet_word2')).to eq(0x0123_4567_89AB_CDEF)
      expect(sim.peek('packet_word1')).to eq(0x0123_4567_89AB_CDEF)
      expect(sim.peek('packet_word0')).to eq(0x0123_4567_89AB_CDEF)
      expect(sim.generated_code.scan(/wide_repeat_pattern\(/).length).to be >= 2
    end
  end

  it 'materializes reused wide expr_ref trees once on the compiler backend' do
    sim = create_compiler(wide_expr_ref_json)
    sim.reset

    sim.poke('word', 0x0123_4567_89AB_CDEF)
    sim.evaluate

    aggregate_failures do
      expect(sim.compiled?).to be(true)
      expect(sim.peek('packet_word3')).to eq(0x0123_4567_89AB_CDEF)
      expect(sim.peek('packet_word2')).to eq(0x0123_4567_89AB_CDEF)
      expect(sim.peek('packet_word1')).to eq(0x0123_4567_89AB_CDEF)
      expect(sim.peek('packet_word0')).to eq(0x0123_4567_89AB_CDEF)
      expect(sim.generated_code.scan(/wide_repeat_pattern\(/).length).to eq(2)
    end
  end

  it 'captures narrow slices from a >256-bit register on the compiler backend' do
    sim = create_compiler(word_packet(5))
    sim.reset

    sim.poke('rst', 0)
    sim.poke('load', 1)
    sim.poke('word4', 0x0123_4567_89AB_CDEF)
    sim.poke('word3', 0x1111_2222_3333_4444)
    sim.poke('word2', 0x5555_6666_7777_8888)
    sim.poke('word1', 0x9999_AAAA_BBBB_CCCC)
    sim.poke('word0', 0xDDDD_EEEE_FFFF_0000)

    step(sim)

    aggregate_failures do
      expect(sim.compiled?).to be(true)
      expect(sim.peek('packet_word4')).to eq(0x0123_4567_89AB_CDEF)
      expect(sim.peek('packet_word3')).to eq(0x1111_2222_3333_4444)
      expect(sim.peek('packet_word0')).to eq(0xDDDD_EEEE_FFFF_0000)
    end
  end

  it 'evaluates overwide multiply-plus-resize expressions on the compiler backend' do
    sim = create_compiler(mul_acc)
    sim.reset

    a = (1 << 64) + 3
    b = (1 << 64) + 5
    acc = (a * b) + 3

    sim.poke('rst', 0)
    sim.poke('load', 1)
    sim.poke('a', a)
    sim.poke('b', b)

    step(sim)

    aggregate_failures do
      expect(sim.compiled?).to be(true)
      expect(sim.peek('acc_hi')).to eq((acc >> 128) & 0x7FF)
      expect(sim.peek('acc_mid')).to eq((acc >> 64) & 0xFFFF_FFFF_FFFF_FFFF)
      expect(sim.peek('acc_lo')).to eq(acc & 0xFFFF_FFFF_FFFF_FFFF)
    end
  end

  it 'parses and evaluates overwide negative literals on the compiler backend' do
    sim = create_compiler(negative_literal_json)
    sim.reset
    sim.evaluate

    value = -((1 << 140) - 0x1234)
    masked = value & ((1 << 145) - 1)

    aggregate_failures do
      expect(sim.compiled?).to be(true)
      expect(sim.peek('literal_top')).to eq((masked >> 128) & 0x1_FFFF)
      expect(sim.peek('literal_low')).to eq(masked & 0xFFFF_FFFF_FFFF_FFFF)
    end
  end

  it 'preserves all 130 bits on synchronous and combinational memory reads' do
    sim = create_compiler(overwide_memory)
    sim.reset
    sim.poke('we', 1)
    sim.poke('write_addr', 2)
    sim.poke('read_addr', 0)
    sim.poke('flag', 3)
    sim.poke('payload_hi', 0x8123_4567_89AB_CDEF)
    sim.poke('payload_lo', 0xFEDC_BA98_7654_3210)
    step(sim)

    sim.poke('we', 0)
    sim.poke('read_addr', 2)
    sim.evaluate
    expect(sim.peek('sync_flag')).to eq(0)
    expect(sim.peek('comb_flag')).to eq(3)
    step(sim)

    %w[sync comb].each do |port|
      expect(sim.peek("#{port}_flag")).to eq(3)
      expect(sim.peek("#{port}_hi")).to eq(0x8123_4567_89AB_CDEF)
      expect(sim.peek("#{port}_lo")).to eq(0xFEDC_BA98_7654_3210)
    end
  end

  it 'can force the full rustc compiler path for overwide plain-core runtime state' do
    previous = ENV['RHDL_IR_COMPILER_FORCE_RUSTC']
    ENV['RHDL_IR_COMPILER_FORCE_RUSTC'] = '1'

    sim = create_compiler(packet_probe)
    sim.reset

    sim.poke('rst', 0)
    sim.poke('load', 1)
    sim.poke('flag', 1)
    sim.poke('opcode', 0xA)
    sim.poke('tag', 0xBEE)
    sim.poke('payload_hi', 0x0123_4567_89AB_CDEF)
    sim.poke('payload_lo', 0xFEDC_BA98_7654_3210)

    step(sim)

    aggregate_failures do
      expect(sim.compiled?).to be(true)
      expect(sim.peek('packet_msb')).to eq(1)
      expect(sim.peek('packet_opcode')).to eq(0xA)
      expect(sim.peek('packet_tag')).to eq(0xBEE)
      expect(sim.peek('packet_hi')).to eq(0x0123_4567_89AB_CDEF)
      expect(sim.peek('packet_lo')).to eq(0xFEDC_BA98_7654_3210)
    end
  ensure
    if previous.nil?
      ENV.delete('RHDL_IR_COMPILER_FORCE_RUSTC')
    else
      ENV['RHDL_IR_COMPILER_FORCE_RUSTC'] = previous
    end
  end
end
