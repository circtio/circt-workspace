# frozen_string_literal: true

require 'spec_helper'
require 'circt'
require 'circt/sim/arcilator'
require_relative '../../../support/synth_memory'

RSpec.describe 'FIRRTL memories' do
  def compile(component)
    source = component.export(:firrtl, top_name: 'dut')
    CIRCT.compile(source, frontend: :firrtl, top: 'dut')
  end

  it 'does not elaborate one wire per word for empty read-only memory' do
    component = Class.new(RHDL::Sim::Component) do
      include RHDL::DSL::Memory
      input :addr, width: 15
      output :q, width: 8
      memory :empty, depth: 32_768, width: 8, readonly: true
      async_read :q, from: :empty, addr: :addr
    end
    source = component.export(:firrtl, top_name: 'dut')
    expect(source.bytesize).to be < 4096
    CIRCT::Session.open(compile(component), backend: :arcilator) do |sim|
      sim.poke(:addr, 0).evaluate.expect(:q, 0)
      sim.poke(:addr, 32_767).evaluate.expect(:q, 0)
    end
  end

  it 'keeps small anonymous lookup tables combinational, including their unused index' do
    design = RHDL::Codegen::CIRCT::Design.from_mlir(<<~MLIR)
      hw.module @lookup(in %addr: i2, out data: i15) {
        %lut = hw.aggregate_constant [-1 : i15, 10570 : i15, 42 : i15] : !hw.array<3xi15>
        %word = hw.array_get %lut[%addr] : !hw.array<3xi15>, i2
        hw.output %word : i15
      }
    MLIR
    expect(design.flat.memories).to be_empty
    CIRCT::Session.open(design, backend: :interpreter) do |sim|
      [42, 10570, 32767, 0].each_with_index do |word, i|
        sim.poke(:addr, i).evaluate.expect(:data, word)
      end
    end
  end

  it 'preserves named lookup tables and large anonymous ROMs as indexed storage' do
    depth = 1024
    values = (0...depth).map { |n| n % 256 }
    design = RHDL::Codegen::CIRCT::Design.from_mlir(<<~MLIR)
      hw.module @lookup(in %a: i1, in %addr: i10, out q: i8, out data: i8) {
        %small = hw.aggregate_constant [22 : i8, 11 : i8] {rhdl.memory = "named"} : !hw.array<2xi8>
        %large = hw.aggregate_constant [#{values.reverse.map { |n| "#{n} : i8" }.join(', ')}] : !hw.array<1024xi8>
        %byte = hw.array_get %small[%a] : !hw.array<2xi8>, i1
        %word = hw.array_get %large[%addr] : !hw.array<1024xi8>, i10
        hw.output %byte, %word : i8, i8
      }
    MLIR
    expect(design.flat.memories).to contain_exactly(
      have_attributes(name: 'named', initial_data: [11, 22]),
      have_attributes(depth: depth, initial_data: values)
    )
  end

  [5, 8, 65, 129].each do |bits|
    it "packs a named #{bits}-bit ROM across machine-word boundaries" do
      words = Array.new(17) { |i| ((1 << (bits - 1)) + i) & ((1 << bits) - 1) }
      component = Class.new(RHDL::Sim::Component) do
        include RHDL::DSL::Memory
        input :addr, width: 5
        output :q, width: bits
        memory :table, depth: 17, width: bits, initial: words, readonly: true
        async_read :q, from: :table, addr: :addr
      end
      design = compile(component)
      expect(design.top.memories).to contain_exactly(have_attributes(name: 'table', initial_data: words))
      expect(design.mlir).to include('hw.bitcast')
      expect(design.mlir).not_to include('hw.aggregate_constant')
    end
  end

  [1, 3].each do |depth|
    it "reads zero outside a #{depth}-word ROM and guards writes to padding addresses" do
      component = Class.new(RHDL::Sim::Component) do
        include RHDL::DSL::Memory
        input :addr, width: [1, (depth - 1).bit_length].max
        input :clk
        input :we
        input :d, width: 8
        output :rom_q, width: 8
        output :ram_q, width: 8
        memory :rom, depth: depth, width: 8, initial: (1..depth).to_a, readonly: true
        memory :ram, depth: depth, width: 8
        async_read :rom_q, from: :rom, addr: :addr
        async_read :ram_q, from: :ram, addr: :addr
        sync_write :ram, clock: :clk, enable: :we, addr: :addr, data: :d
      end
      CIRCT::Session.open(compile(component), backend: :arcilator) do |sim|
        sim.poke(:addr, 0).poke(:d, 22).poke(:we, 1).step(:clk).expect(:rom_q, 1).expect(:ram_q, 22)
        sim.poke(:addr, depth).poke(:d, 99).step(:clk).expect(:rom_q, 0).expect(:ram_q, 0)
        sim.poke(:addr, 0).evaluate.expect(:ram_q, 22)
        sim.poke(:addr, depth - 1).evaluate.expect(:rom_q, depth)
      end
    end
  end

  [3, 4].each do |depth|
    it "checks the full address before indexing a #{depth}-word memory in Ruby and CIRCT" do
      component = Class.new(RHDL::Sim::Component) do
        include RHDL::DSL::Memory
        include RHDL::DSL::Behavior
        input :addr, width: 4
        input :d, width: 8
        %i[clk we re].each { |pin| input pin }
        %i[async_q sync_q expr_q].each { |pin| output pin, width: 8 }
        memory :words, depth: depth, width: 8
        async_read :async_q, from: :words, addr: :addr
        sync_read :sync_q, from: :words, addr: :addr, clock: :clk, enable: :re
        sync_write :words, addr: :addr, data: :d, clock: :clk, enable: :we
        behavior { expr_q <= mem_read_expr(:words, addr ^ lit(4, width: 4)) }
      end
      # Address four must neither wrap to word zero nor grow the array.
      steps = [[0, 1, 18, 1], [0, 0, 0, 1], [4, 0, 0, 0], [4, 1, 52, 1], [4, 0, 0, 1], [0, 0, 0, 1]]
      expected = [[18, 0, 0], [18, 18, 0], [0, 18, 18], [0, 0, 18], [0, 0, 18], [18, 18, 0]]
      outputs = %i[async_q sync_q expr_q]
      ruby = RubyReference.build(component)
      actual = steps.map do |values|
        %i[addr we d re].zip(values) { |pin, value| ruby.set_input(pin, value) }
        [0, 1].each do |clk|
          ruby.set_input(:clk, clk)
          ruby.propagate
        end
        outputs.map { |pin| ruby.get_output(pin) }
      end
      design = compile(component)
      aggregate_failures do
        expect(actual).to eq(expected)
        %i[interpreter arcilator].each do |backend|
          CIRCT::Session.open(design, backend: backend) do |sim|
            result = steps.map do |addr, we, data, re|
              sim.poke(:addr, addr).poke(:we, we).poke(:d, data).poke(:re, re).step(:clk)
              outputs.map { |pin| sim.peek(pin) }
            end
            expect(result).to eq(expected)
          end
        end
      end
    end
  end

  it 'embeds non-byte-aligned writable images and preserves unmodified words' do
    design = compile(RHDL::SpecFixtures::InitializedRam)
    expect(design.top.memories.fetch(0).initial_data).to eq((2032..2047).to_a.reverse)
    CIRCT::Session.open(design, backend: :arcilator) do |sim|
      sim.poke(:addr, 0).poke(:we, 1).poke(:d, 17).evaluate.expect(:q, 2047)
      sim.step(:clk).expect(:q, 17)
      sim.poke(:addr, 15).evaluate.expect(:q, 2032)
    end
  end

  it 'retains a constant clock as data without firing a register or a memory write', timeout: 60 do
    design = RHDL::Codegen::CIRCT::Design.from_mlir(<<~MLIR)
      hw.module @levels(in %clk: i1, in %d: i8, in %a: i2, out off: i1, out on: i1, out q: i8, out word: i8, out live: i8) {
        %low = seq.const_clock low
        %high = seq.const_clock high
        %off = seq.from_clock %low
        %on = seq.from_clock %high
        %clock = seq.to_clock %clk
        %q = seq.firreg %d clock %high preset 42 : i8
        %m = seq.firmem 0, 1, old, port_order : <4 x 8>
        seq.firmem.write_port %m[%a] = %d, clock %high : <4 x 8>
        %word = seq.firmem.read_port %m[%a], clock %high : <4 x 8>
        %live = seq.firreg %d clock %clock : i8
        hw.output %off, %on, %q, %word, %live : i1, i1, i8, i8, i8
      }
    MLIR
    %i[interpreter arcilator].each do |backend|
      CIRCT::Session.open(design, backend: backend) do |sim|
        [90, 91].each do |data|
          sim.poke(:a, 1).poke(:d, data).step(:clk)
          sim.expect(:off, 0).expect(:on, 1).expect(:q, 42).expect(:word, 0).expect(:live, data)
        end
      end
    end
  end

  it 'keeps reads and initialized writes idle on a constant clock while gated ports run', timeout: 60 do
    component = Class.new(RHDL::Sim::Component) do
      include RHDL::DSL::Memory
      include RHDL::DSL::Behavior
      input :clk
      input :gate
      input :addr, width: 2
      input :d, width: 8
      %i[low high gated].each do |pin|
        output pin
        output :"q_#{pin}", width: 8
        output :"prev_#{pin}", width: 8
        memory :"words_#{pin}", depth: 4, width: 8, initial: [1, 22, 33, 44]
        sync_write :"words_#{pin}", clock: pin, enable: 1, addr: :addr, data: :d
        async_read :"q_#{pin}", from: :"words_#{pin}", addr: :addr
        sync_read :"prev_#{pin}", from: :"words_#{pin}", clock: pin, addr: :addr
      end
      behavior do
        low <= lit(0, width: 1)
        high <= lit(1, width: 1)
        gated <= clk & gate
      end
    end

    design = compile(component)
    %i[interpreter jit compiler arcilator].each do |backend|
      CIRCT::Session.open(design, backend: backend) do |sim|
        sim.poke(:addr, 1)
        [[0, 99, 22, 0], [1, 24, 24, 22], [0, 62, 24, 22], [1, 42, 42, 24]].each do |gate, data, word, prior|
          sim.poke(:clk, 0).poke(:gate, gate).poke(:d, data).evaluate.step(:clk)
          sim.expect(:low, 0).expect(:high, 1)
          sim.expect(:q_low, 22).expect(:prev_low, 0)
          sim.expect(:q_high, 22).expect(:prev_high, 0)
          sim.expect(:q_gated, word).expect(:prev_gated, prior)
        end
      end
    end
  end

  it 'retains declared priority when write port indices enter double digits' do
    component = Class.new(RHDL::Sim::Component) do
      include RHDL::DSL::Memory
      input :clk
      input :addr, width: 2
      output :q, width: 8
      memory :store, depth: 4, width: 8
      11.times do |i|
        input :"data_#{i}", width: 8
        input :"enable_#{i}"
        sync_write :store, clock: :clk, enable: :"enable_#{i}", addr: :addr, data: :"data_#{i}"
      end
      async_read :q, from: :store, addr: :addr
    end
    CIRCT::Session.open(compile(component), backend: :arcilator) do |sim|
      sim.poke(:addr, 2)
      11.times { |i| sim.poke(:"enable_#{i}", 1).poke(:"data_#{i}", 10 + i) }
      sim.step(:clk).expect(:q, 20)
      sim.poke(:enable_10, 0).step(:clk).expect(:q, 19)
    end
  end

  it 'keeps combinational reads distinct from enabled synchronous reads of the old word' do
    component = Class.new(RHDL::Sim::Component) do
      include RHDL::DSL::Memory

      %i[clk we re].each { |pin| input pin }
      input :addr, width: 2
      input :d, width: 8
      output :q, width: 8
      output :sample, width: 8
      memory :mem, depth: 4, width: 8
      sync_write :mem, clock: :clk, enable: :we, addr: :addr, data: :d
      async_read :q, from: :mem, addr: :addr
      sync_read :sample, from: :mem, addr: :addr, clock: :clk, enable: :re
    end
    CIRCT::Session.open(compile(component), backend: :arcilator) do |sim|
      sim.poke(:addr, 2).poke(:we, 1).poke(:re, 1).poke(:d, 170).step(:clk).expect(:q, 170)
      sim.poke(:d, 85).step(:clk).expect(:q, 85).expect(:sample, 170)
      sim.poke(:we, 0).poke(:re, 0).step(:clk).expect(:sample, 170)
      sim.poke(:re, 1).step(:clk).expect(:sample, 85)
    end
  end

  it 'binds physical read clocks and guards the address before narrowing it for the RAM' do
    component = Class.new(CIRCT::SequentialComponent) do
      %i[clk_a clk_b sample].each { |clk| input clk }
      memory :words, depth: 5, width: 8
      %i[a b].each do |pin|
        input :"addr_#{pin}", width: 6
        input :"d_#{pin}", width: 8
        input :"we_#{pin}"
        output :"q_#{pin}", width: 8
        sync_write :words, addr: :"addr_#{pin}", clock: :"clk_#{pin}", enable: :"we_#{pin}", data: :"d_#{pin}"
        async_read :"q_#{pin}", from: :words, addr: :"addr_#{pin}"
      end
      output :q, width: 8
      sync_read :q, from: :words, addr: :addr_a, clock: :sample
    end
    items = component.elaborate.native_graph.fetch(:modules).first.fetch(:items)
    reads = items.select { |op| op[:op] == :read }
    writes = items.select { |op| op[:op] == :write }
    clock_pin = lambda do |port|
      node = items.fetch(port[:clock])
      node = items.fetch(node[:args].first) while %i[asClock asUInt].include?(node[:name])
      node.fetch(:name)
    end
    expect(reads.map(&clock_pin)).to eq(%i[clk_a clk_b sample])
    expect(writes.map(&clock_pin)).to eq(%i[clk_a clk_b])
    (reads + writes).each do |op|
      index = items.fetch(op[:addr])
      expect(index).to include(name: :bits, params: [2, 0])
      guarded = items.fetch(index[:args].first)
      expect(guarded[:name]).to eq(:mux)
      valid, address, invalid = guarded[:args]
      expect(items.fetch(valid)).to include(name: :lt, args: [address, anything])
      expect(items.fetch(invalid)).to include(op: :literal, value: '0')
    end
  end

  it 'keeps large independent-clock memories indexed with a one-bit word mask per writer' do
    component = Class.new(RHDL::Sim::Component) do
      include RHDL::DSL::Memory

      memory :store, depth: 65_536, width: 13
      %i[a b].each do |port|
        input :"clk_#{port}"
        input :"we_#{port}"
        input :"addr_#{port}", width: 16
        input :"data_#{port}", width: 13
        output :"q_#{port}", width: 13
        sync_write :store, clock: :"clk_#{port}", enable: :"we_#{port}", addr: :"addr_#{port}", data: :"data_#{port}"
        async_read :"q_#{port}", from: :store, addr: :"addr_#{port}"
      end
    end
    design = compile(component)
    # Check the memory structure independently of source path lengths.
    stripped = design.firrtl.gsub(/ @\[.*?\]$/, '')
    expect(stripped.bytesize).to be < 4096
    expect(design.firrtl.scan(/\.mask, UInt<1>\(1\)/).size).to eq(2)
    expect(design.top.write_ports.map(&:clock).map(&:to_s)).to match_array(%w[clk_a clk_b])
    expect(design.mlir.scan('seq.firmem.read_port').size).to eq(2)
    CIRCT::Session.open(design, backend: :arcilator) do |sim|
      sim.poke(:clk_a, 0).poke(:clk_b, 0).poke(:we_a, 1).poke(:we_b, 1)
      sim.poke(:addr_a, 65_535).poke(:addr_b, 0).poke(:data_a, 4097).poke(:data_b, 42)
      sim.step(:clk_a).expect(:q_a, 4097)
      sim.step(:clk_b).expect(:q_a, 4097).expect(:q_b, 42)
      sim.poke(:addr_b, 65_535).step(:clk_a, :clk_b).expect(:q_a, 42).expect(:q_b, 42)
    end
  end
end
