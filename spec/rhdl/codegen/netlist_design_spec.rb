# frozen_string_literal: true

require 'spec_helper'
require 'rhdl'
require_relative '../../support/synth_memory'

module RHDL::SpecFixtures
  class ModifiedAndGate < RHDL::HDL::AndGate
    behavior { y <= a0 ^ a1 }
  end

  class ReadOnlyChild < RHDL::Sim::Component
    input :addr, width: 4
    output :q, width: 11
    instance :child, InitializedRam
    port :addr => [:child, :addr]
    port [:child, :q] => :q
  end

  class SynthOps < RHDL::Sim::Component
    parameter :bits, default: 4
    input :a, width: :bits
    input :b, width: :bits
    output :left, width: :bits
    output :right, width: :bits
    output :arithmetic, width: :bits
    output :product, width: :bits
    output :quotient, width: :bits
    output :rest, width: :bits
    output :signed_quotient, width: :bits
    output :signed_rest, width: :bits
    behavior do
      left <= a << b
      right <= a >> b
      arithmetic <= a.shrs(b)
      product <= a * b
      quotient <= a / b
      rest <= a % b
      signed_quotient <= a.divs(b)
      signed_rest <= a.mods(b)
    end
  end

end

RSpec.describe 'Verified CIRCT netlist lowering' do
  def simulator(component)
    RHDL::Sim.gate_level([component], lanes: 1)
  end

  def value(sim, signal)
    Array(sim.peek("dut.#{signal}")).each_with_index.sum { |bit, i| (bit & 1) << i }
  end

  it 'executes CIRCT Synth on a copy and imports complemented edges by value identity' do
    design = RHDL::Codegen::CIRCT::Design.from_mlir(<<~MLIR)
      hw.module @adder(in %clk: !seq.clock, in %a: i4, in %b: i4, out sum: i4) {
        %d = comb.add %a, %b : i4
        %q = seq.compreg %d, %clk : i4
        hw.output %q : i4
      }
    MLIR
    original = design.bytecode.dup
    expect(RHDL::Codegen::Netlist::Synthesis).to receive(:lower).with(design).and_call_original
    expect_any_instance_of(RHDL::Codegen::CIRCT::Design).not_to receive(:flat)
    ir = RHDL::Codegen::Netlist::Lower.from_components(design)
    expect(design.bytecode).to eq(original)
    expect(design.operations.map(&:name)).to include('comb.add')
    expect(ir.gates.map(&:type).uniq - %i[not and buf const]).to be_empty
    expect(ir.gates.map(&:type)).to include(:and, :not)
    expect(ir.dffs.size).to eq(4)
    saved = RHDL::Codegen::Netlist::IR.from_json(ir.to_json)
    sim = RHDL::Sim::Native::Netlist::RubySimulator.new(saved, lanes: 1)
    (0..15).to_a.product((0..15).to_a).each do |a, b|
      sim.poke('adder.a', [a])
      sim.poke('adder.b', [b])
      sim.tick
      expect(Array(sim.peek('adder.sum')).each_with_index.sum { |bit, i| (bit & 1) << i }).to eq((a + b) & 15)
    end
  end

  it 'keeps an instance pin independent of a same-spelled top input after synthesis' do
    design = RHDL::Codegen::CIRCT::Design.from_mlir(<<~MLIR)
      hw.module @Pass(in %a : i8, out y : i8) {
        hw.output %a : i8
      }
      hw.module @dut(in %u__y : i8, in %d : i8, out result : i8) {
        %child = hw.instance "u" @Pass(a: %d : i8) -> (y: i8)
        %v = comb.xor %u__y, %child : i8
        hw.output %v : i8
      }
    MLIR
    ir = RHDL::Codegen::Netlist::Lower.from_components(design)
    sim = RHDL::Sim::Native::Netlist::RubySimulator.new(ir, lanes: 1)
    sim.poke('dut.u__y', [5])
    sim.poke('dut.d', [3])
    sim.evaluate
    expect(value(sim, :result)).to eq(6)
  end

  it 'uses actual operations even for subclasses of a built-in gate' do
    sim = simulator(RHDL::SpecFixtures::ModifiedAndGate.new('dut'))
    sim.poke('dut.a0', 1)
    sim.poke('dut.a1', 1)
    sim.evaluate
    expect(value(sim, :y)).to eq(0)
  end

  it 'selects live packed words across every threshold after CIRCT synthesis' do
    design = RHDL::Codegen::CIRCT::Design.from_mlir(<<~MLIR)
      hw.module @dut(in %a: i4, in %b: i4, in %c: i4, in %addr: i2, out y: i4) {
        %words = hw.array_create %c, %b, %a : i4
        %word = hw.array_get %words[%addr] : !hw.array<3xi4>, i2
        hw.output %word : i4
      }
    MLIR
    sim = RHDL::Sim.gate_level(design, lanes: 1)
    sim.poke('dut.a', [5])
    sim.poke('dut.b', [11])
    sim.poke('dut.c', [14])
    [5, 11, 14, 0].each_with_index do |expected, address|
      sim.poke('dut.addr', [address])
      sim.evaluate
      expect(value(sim, :y)).to eq(expected)
    end
  ensure
    sim&.close
  end

  it 'lowers typed operations without serializing an intermediate runtime payload' do
    expect(RHDL::Codegen::CIRCT::RuntimeJSON).not_to receive(:dump)
    sim = simulator(RHDL::SpecFixtures::SynthOps.new('dut', bits: 8))
    [[129, 2], [7, 3], [255, 255], [128, 255], [13, 8], [127, 250], [0, 0]].each do |a, b|
      sim.poke('dut.a', [a])
      sim.poke('dut.b', [b])
      sim.evaluate
      sa, sb = [a, b].map { |v| v >= 128 ? v - 256 : v }
      q = sb.zero? ? 0 : (sa.abs / sb.abs) * (sa * sb < 0 ? -1 : 1)
      expect(%i[left right arithmetic product quotient rest signed_quotient signed_rest].map { |s| value(sim, s) })
        .to eq([a << b, a >> b, sa >> b, a * b, b.zero? ? 0 : a / b, b.zero? ? 0 : a % b,
                q, sb.zero? ? 0 : sa - q * sb].map { |v| v & 255 })
    end
  end

  it 'preserves a child memory image without storage gates when writes are tied off' do
    dut = RHDL::SpecFixtures::ReadOnlyChild.new('dut')
    ir = RHDL::Codegen::Netlist::Lower.from_components([dut])
    expect(ir.dffs.size).to eq(0)
    sim = simulator(dut)
    16.times do |addr|
      sim.poke('dut.addr', [addr])
      sim.tick
      expect(value(sim, :q)).to eq(0x7ff - addr)
    end
  end

  def guarded_ram_pair(idle)
    ram_class = stub_const('GuardedRam', Class.new(RHDL::Sim::Component) do
      include RHDL::DSL::Memory
      input :clk
      input :we, default: idle
      input :addr, width: 4
      input :d, width: 8
      output :q, width: 8
      memory :words, depth: 5, width: 8
      sync_write :words, clock: :clk, enable: idle.zero? ? :we : [:we, :^, 1], addr: :addr, data: :d
      async_read :q, from: :words, addr: :addr
    end)
    parent = stub_const('GuardedRamPair', Class.new(RHDL::Sim::Component) do
      input :clk
      input :we
      input :addr, width: 4
      input :d, width: 8
      %i[fixed live].each do |child|
        instance child, ram_class
        %i[clk addr d].each { |pin| port pin => [child, pin] }
        output :"#{child}_q", width: 8
        port [child, :q] => :"#{child}_q"
      end
      port :we => [:live, :we]
    end)

    parent.new('dut')
  end

  [0, 1].each do |idle|
    it "keeps only live storage when a bounds check gates a child write tied off at #{idle}" do
      ir = RHDL::Codegen::Netlist::Lower.from_components([guarded_ram_pair(idle)])
      expect(ir.dffs.size).to eq(5 * 8)
      sim = RHDL::Sim::Native::Netlist::RubySimulator.new(ir, lanes: 1)
      sim.poke('dut.we', 1 - idle)
      [[4, 42, 42], [12, 55, 0]].each do |address, data, expected|
        sim.poke('dut.addr', [address])
        sim.poke('dut.d', [data])
        sim.tick
        expect([value(sim, :fixed_q), value(sim, :live_q)]).to eq([0, expected])
      end
      sim.poke('dut.addr', [4])
      sim.evaluate
      expect(value(sim, :live_q)).to eq(42)
    end
  end

  it 'samples the prior memory value on a synchronous read during a write' do
    sim = simulator(RHDL::SpecFixtures::SynthMemory.new('dut'))
    sim.poke('dut.addr', [2])
    sim.poke('dut.d', [0xa5])
    sim.poke('dut.we', 1)
    sim.tick
    expect(value(sim, :q)).to eq(0xa5)
    expect(value(sim, :sample)).to eq(0)
    sim.poke('dut.we', 0)
    sim.tick
    expect(value(sim, :sample)).to eq(0xa5)
    sim.poke('dut.addr', [1])
    sim.evaluate
    expect(value(sim, :q)).to eq(0)
  end

  it 'keeps the per-word update muxes of an initialized FIRRTL RAM' do
    ir = RHDL::Codegen::Netlist::Lower.from_components([RHDL::SpecFixtures::InitializedRam.new('dut')])
    drivers = ir.gates.to_h { |gate| [gate.output, gate.type] }
    expect(ir.dffs.size).to eq(16 * 11)
    expect(ir.dffs.map(&:other_writes).compact).to be_empty
    expect(ir.dffs.map { |cell| drivers.fetch(cell.d) }.uniq).to eq([:mux])
  end

  it 'connects a constant read and write directly to the addressed word' do
    design = RHDL::Codegen::CIRCT::Design.from_mlir(<<~MLIR)
      hw.module @dut(in %clk: i1, in %d: i8, out q: i8, out untouched: i8) {
        %clock = seq.to_clock %clk
        %a = hw.constant 2 : i2
        %b = hw.constant 3 : i2
        %mem = seq.firmem 0, 1, old, port_order : <4 x 8>
        seq.firmem.write_port %mem[%a] = %d, clock %clock : <4 x 8>
        %q = seq.firmem.read_port %mem[%a], clock %clock : <4 x 8>
        %zero = seq.firmem.read_port %mem[%b], clock %clock : <4 x 8>
        hw.output %q, %zero : i8, i8
      }
    MLIR
    ir = RHDL::Codegen::Netlist::Lower.from_components(design)
    expect(ir.dffs.size).to eq(8)
    expect(ir.gates.map(&:type)).not_to include(:mux)
    sim = RHDL::Sim::Native::Netlist::RubySimulator.new(ir, lanes: 1)
    sim.poke('dut.d', [42])
    sim.tick
    expect([value(sim, :q), value(sim, :untouched)]).to eq([42, 0])
  end

  it 'preserves port order and old samples for mixed fixed and dynamic addresses' do
    design = RHDL::Codegen::CIRCT::Design.from_mlir(<<~MLIR)
      hw.module @dut(in %clk: i1, in %addr: i2, in %first: i1, in %fixed: i1, in %last: i1,
                     out selected: i8, out q: i8, out sample: i8) {
        %clock = seq.to_clock %clk
        %a = hw.constant 1 : i2
        %x = hw.constant 17 : i8
        %y = hw.constant 34 : i8
        %z = hw.constant 51 : i8
        %mem = seq.firmem 0, 1, old, port_order : <4 x 8>
        seq.firmem.write_port %mem[%addr] = %x, clock %clock enable %first : <4 x 8>
        seq.firmem.write_port %mem[%a] = %y, clock %clock enable %fixed : <4 x 8>
        seq.firmem.write_port %mem[%addr] = %z, clock %clock enable %last : <4 x 8>
        %rd = seq.firmem.read_port %mem[%addr], clock %clock : <4 x 8>
        %q = seq.firmem.read_port %mem[%a], clock %clock : <4 x 8>
        %sample = seq.firreg %q clock %clock : i8
        hw.output %rd, %q, %sample : i8, i8, i8
      }
    MLIR
    ir = RHDL::Codegen::Netlist::Lower.from_components(design)
    sim = RHDL::Sim::Native::Netlist::RubySimulator.new(ir, lanes: 1)
    vectors = [[1, 1, 1, 0], [1, 1, 1, 1], [2, 1, 1, 0], [2, 0, 0, 1]]
    trace = vectors.map do |pins|
      %w[addr first fixed last].zip(pins).each { |name, input| sim.poke("dut.#{name}", [input]) }
      sim.tick
      %i[selected q sample].map { |name| value(sim, name) }
    end
    expect(trace).to eq([[34, 34, 0], [51, 51, 34], [17, 34, 51], [51, 34, 34]])
    expect(ir.dffs.count { |cell| Array(cell.other_writes).size == 2 }).to eq(8)
  end
end
