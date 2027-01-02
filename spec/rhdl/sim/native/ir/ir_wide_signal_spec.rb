# frozen_string_literal: true

require 'spec_helper'
require 'json'
require 'open3'
require 'tmpdir'
require 'rbconfig'

RSpec.describe 'IR native wide signal support' do
  OVERWIDE_INPUT = (0x8899_AABB_CCDD_EEFF << 192) |
                   (0x0123_4567_89AB_CDEF << 128) |
                   (0xFEDC_BA98_7654_3210 << 64) |
                   0x0F1E_2D3C_4B5A_6978

  def wide_probe
    Class.new(CIRCT::SequentialComponent) do
      input :clk
      input :rst
      input :wide_in, width: 128
      input :hi64, width: 64
      input :lo64, width: 64
      output :concat_out, width: 128
      output :slice_hi, width: 64
      output :slice_lo, width: 64
      output :q, width: 128
      output :q_hi, width: 64
      output :q_lo, width: 64

      behavior do
        concat_out <= cat(hi64, lo64)
        slice_hi <= wide_in[127..64]
        slice_lo <= wide_in[63..0]
        q_hi <= q[127..64]
        q_lo <= q[63..0]
      end

      sequential(clock: :clk) { q <= wide_in }
    end.to_circt_design(top_name: 'wide_probe')
  end

  def overwide_slice_probe
    Class.new(CIRCT::Component) do
      input :clk
      input :rst
      input :wide_in, width: 256
      output :slice_above_128, width: 64
      output :slice_low, width: 64

      behavior do
        slice_above_128 <= wide_in[191..128]
        slice_low <= wide_in[63..0]
      end
    end.to_circt_design(top_name: 'overwide_slice_probe')
  end

  def overwide_bridge_probe
    bridge = Class.new(CIRCT::Component) do
      module_name 'WideBridge'
      input :in3, width: 145
      4.times { |i| input :"sel#{i}_l" }
      output :dout, width: 145
      behavior do
        selects = cat(sel3_l, sel2_l, sel1_l, sel0_l)
        dout <= mux(selects == 7, in3, lit(0, width: 145))
      end
    end

    Class.new(CIRCT::SequentialComponent) do
      input :clk
      input :rst
      input :en
      input :pkt, width: 145
      4.times { |i| input :"sel#{i}_l" }
      output :q, width: 145
      output :vld
      wire :bridge_out, width: 145
      instance :bridge, bridge
      port :pkt => [:bridge, :in3]
      4.times { |i| port :"sel#{i}_l" => [:bridge, :"sel#{i}_l"] }
      port [:bridge, :dout] => :bridge_out
      behavior { vld <= q[144] }
      sequential(clock: :clk) { q <= mux(en, bridge_out, q) }
    end.to_circt_design(top_name: 'overwide_bridge_probe')
  end

  def run_probe(backend)
    json_payload = RHDL::Sim::Native::IR.sim_json(wide_probe, backend: backend)

    Dir.mktmpdir('ir_wide_signal_probe') do |dir|
      json_path = File.join(dir, 'wide_probe.json')
      script_path = File.join(dir, 'probe.rb')
      File.write(json_path, json_payload)
      File.write(script_path, <<~RUBY)
        require 'json'
        require 'rhdl'

        json_path = ARGV.fetch(0)
        backend = ARGV.fetch(1).to_sym

        sim = RHDL::Sim::Native::IR::Simulator.new(File.read(json_path), backend: backend)
        test_value = 0x1122_3344_5566_7788_99AA_BBCC_DDEE_FF00
        hi64 = 0x0123_4567_89AB_CDEF
        lo64 = 0xFEDC_BA98_7654_3210

        sim.reset
        sim.poke('rst', 0)
        sim.poke('wide_in', test_value)
        sim.poke('hi64', hi64)
        sim.poke('lo64', lo64)
        sim.evaluate

        comb = {
          slice_hi: sim.peek('slice_hi'),
          slice_lo: sim.peek('slice_lo'),
          concat_out: sim.peek('concat_out')
        }

        sim.poke('clk', 0)
        sim.evaluate
        sim.poke('clk', 1)
        sim.tick
        sim.poke('clk', 0)
        sim.evaluate

        seq = {
          q: sim.peek('q'),
          q_hi: sim.peek('q_hi'),
          q_lo: sim.peek('q_lo')
        }

        puts JSON.generate({ comb: comb, seq: seq })
      RUBY

      stdout, stderr, status = Open3.capture3(
        RbConfig.ruby,
        '-Ilib',
        script_path,
        json_path,
        backend.to_s,
        chdir: File.expand_path('../../../../..', __dir__)
      )

      expect(status.success?).to be(true), stderr
      JSON.parse(stdout, symbolize_names: true)
    end
  end

  def expect_probe_to_round_trip_128_bits(backend)
    result = run_probe(backend)

    expect(result[:comb]).to eq(
      slice_hi: 0x1122_3344_5566_7788,
      slice_lo: 0x99AA_BBCC_DDEE_FF00,
      concat_out: 0x0123_4567_89AB_CDEF_FEDC_BA98_7654_3210
    )

    expect(result[:seq]).to eq(
      q: 0x1122_3344_5566_7788_99AA_BBCC_DDEE_FF00,
      q_hi: 0x1122_3344_5566_7788,
      q_lo: 0x99AA_BBCC_DDEE_FF00
    )
  end

  def run_overwide_slice_probe(backend)
    json_payload = RHDL::Sim::Native::IR.sim_json(overwide_slice_probe, backend: backend)

    Dir.mktmpdir('ir_overwide_slice_probe') do |dir|
      json_path = File.join(dir, 'overwide_slice_probe.json')
      script_path = File.join(dir, 'probe.rb')
      File.write(json_path, json_payload)
      File.write(script_path, <<~RUBY)
        require 'json'
        require 'rhdl'

        json_path = ARGV.fetch(0)
        backend = ARGV.fetch(1).to_sym

        sim = RHDL::Sim::Native::IR::Simulator.new(File.read(json_path), backend: backend)
        sim.reset
        sim.poke('rst', 0)
        sim.poke('wide_in', #{OVERWIDE_INPUT})
        sim.evaluate

        puts JSON.generate(
          slice_above_128: sim.peek('slice_above_128'),
          slice_low: sim.peek('slice_low')
        )
      RUBY

      stdout, stderr, status = Open3.capture3(
        RbConfig.ruby,
        '-Ilib',
        script_path,
        json_path,
        backend.to_s,
        chdir: File.expand_path('../../../../..', __dir__)
      )

      expect(status.success?).to be(true), stderr
      JSON.parse(stdout, symbolize_names: true)
    end
  end

  def expect_overwide_slice_probe(backend)
    expect(run_overwide_slice_probe(backend)).to eq(
      slice_above_128: 0x0123_4567_89AB_CDEF,
      slice_low: 0x0F1E_2D3C_4B5A_6978
    )
  end

  def run_overwide_bridge_probe(backend)
    json_payload = RHDL::Sim::Native::IR.sim_json(overwide_bridge_probe, backend: backend)

    Dir.mktmpdir('ir_overwide_bridge_probe') do |dir|
      json_path = File.join(dir, 'overwide_bridge_probe.json')
      script_path = File.join(dir, 'probe.rb')
      File.write(json_path, json_payload)
      File.write(script_path, <<~RUBY)
        require 'json'
        require 'rhdl'

        json_path = ARGV.fetch(0)
        backend = ARGV.fetch(1).to_sym

        sim = RHDL::Sim::Native::IR::Simulator.new(File.read(json_path), backend: backend)
        pkt = 1 << 144

        sim.reset
        sim.poke('rst', 0)
        sim.poke('en', 1)
        sim.poke('pkt', pkt)
        sim.poke('sel0_l', 1)
        sim.poke('sel1_l', 1)
        sim.poke('sel2_l', 1)
        sim.poke('sel3_l', 0)
        sim.poke('clk', 0)
        sim.evaluate

        pre = {
          vld: sim.peek('vld'),
          q_top: (sim.peek('q') >> 144) & 1
        }

        sim.poke('clk', 1)
        sim.tick
        sim.poke('clk', 0)
        sim.evaluate

        post_q = sim.peek('q')
        puts JSON.generate(
          pre: pre,
          post: {
            vld: sim.peek('vld'),
            q_top: (post_q >> 144) & 1,
            hi17: (post_q >> 128) & ((1 << 17) - 1)
          }
        )
      RUBY

      stdout, stderr, status = Open3.capture3(
        RbConfig.ruby,
        '-Ilib',
        script_path,
        json_path,
        backend.to_s,
        chdir: File.expand_path('../../../../..', __dir__)
      )

      expect(status.success?).to be(true), stderr
      JSON.parse(stdout, symbolize_names: true)
    end
  end

  def expect_overwide_bridge_probe(backend)
    expect(run_overwide_bridge_probe(backend)).to eq(
      pre: {
        vld: 0,
        q_top: 0
      },
      post: {
        vld: 1,
        q_top: 1,
        hi17: 65_536
      }
    )
  end

  it 'round-trips 128-bit signals on the interpreter backend', timeout: 0 do
    skip 'IR interpreter backend unavailable' unless RHDL::Sim::Native::IR::INTERPRETER_AVAILABLE

    expect_probe_to_round_trip_128_bits(:interpreter)
  end

  it 'round-trips 128-bit signals on the JIT backend', timeout: 0 do
    skip 'IR JIT backend unavailable' unless RHDL::Sim::Native::IR::JIT_AVAILABLE

    expect_probe_to_round_trip_128_bits(:jit)
  end

  it 'supports slices above bit 127 on the interpreter backend', timeout: 0 do
    skip 'IR interpreter backend unavailable' unless RHDL::Sim::Native::IR::INTERPRETER_AVAILABLE

    expect_overwide_slice_probe(:interpreter)
  end

  it 'supports slices above bit 127 on the JIT backend', timeout: 0 do
    skip 'IR JIT backend unavailable' unless RHDL::Sim::Native::IR::JIT_AVAILABLE

    expect_overwide_slice_probe(:jit)
  end

  it 'supports slices above bit 127 on the compiler backend', timeout: 0 do
    skip 'IR compiler backend unavailable' unless RHDL::Sim::Native::IR::COMPILER_AVAILABLE

    expect_overwide_slice_probe(:compiler)
  end

  it 'preserves wide bridge nets into a 145-bit sequential capture on the interpreter backend', timeout: 0 do
    skip 'IR interpreter backend unavailable' unless RHDL::Sim::Native::IR::INTERPRETER_AVAILABLE

    expect_overwide_bridge_probe(:interpreter)
  end

  it 'preserves wide bridge nets into a 145-bit sequential capture on the JIT backend', timeout: 0 do
    skip 'IR JIT backend unavailable' unless RHDL::Sim::Native::IR::JIT_AVAILABLE

    expect_overwide_bridge_probe(:jit)
  end

  it 'preserves wide bridge nets into a 145-bit sequential capture on the compiler backend', timeout: 0 do
    skip 'IR compiler backend unavailable' unless RHDL::Sim::Native::IR::COMPILER_AVAILABLE

    expect_overwide_bridge_probe(:compiler)
  end
end
