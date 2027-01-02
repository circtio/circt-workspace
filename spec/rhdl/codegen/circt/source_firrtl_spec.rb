# frozen_string_literal: true

require 'spec_helper'
require 'circt'
require 'rhdl/codegen/circt/source/firrtl'
require 'rhdl/codegen/source/component_tree'
require 'open3'
require 'tmpdir'

RSpec.describe RHDL::Codegen::CIRCT::Source::FIRRTL do
  def circuit(body)
    "FIRRTL version 3.3.0\ncircuit Top :\n" + body.lines.map { |l| "  #{l}" }.join
  end

  def read_fir(body, top: 'Top')
    described_class.read(circuit(body), top: top, path: 'Top.fir')
  end

  def elaborate(result)
    expect(result.diagnostics.select { |d| d.severity.to_s == 'error' }).to be_empty
    Dir.mktmpdir do |dir|
      result.sources.each { |name, source| File.write(File.join(dir, "#{name}.rb"), source) }
      component = RHDL::Codegen::Source::ComponentTree.load(dir).const_get(:Top, false)
      design = component.to_circt_design(top_name: 'Top', fresh: true)
      expect(design.source_map.values.uniq).to eq([:generated])
      yield design, component
    end
  end

  it 'keeps hierarchy, bundles, vectors, signed expressions and the originating Scala locations' do
    result = read_fir(<<~FIR)
      module Select : @[src/Select.scala 16:5]
        input lanes : SInt<4>[2]
        input index : UInt<1>
        output result : SInt<8>
        node word = lanes[index] @[src/Select.scala 21:9]
        connect result, pad(word, 8)
      module Top : @[src/Top.scala 6:4]
        output io : { flip a : SInt<4>, flip b : SInt<4>, ctrl : { flip index : UInt<1> }, out : SInt<8> }
        inst sel of Select
        connect sel.lanes[0], io.a
        connect sel.lanes[1], io.b
        connect sel.index, io.ctrl.index
        connect io.out, sel.result
    FIR
    expect(result.sources.keys).to contain_exactly('Select', 'Top')
    expect(result.sources['Top']).to include('instance :sel, Select', 'output_bundle :io')
    expect(result.sources['Select']).to include('input_vec :lanes', 'word', 'src/Select.scala')
    expect(result.metadata.fetch('modules').fetch('Select')).to include(
      'configuration' => 'fixed', 'parameters' => {}, 'source' => 'src/Select.scala'
    )
    elaborate(result) do |design|
      CIRCT::Session.open(design, backend: :interpreter) do |sim|
        sim.poke(:io_a, 15).poke(:io_b, 5)
        sim.poke(:io_ctrl_index, 0).evaluate.expect(:io_out, 255)
        sim.poke(:io_ctrl_index, 1).evaluate.expect(:io_out, 5)
      end
    end
  end

  it 'keeps source locations portable and resolves Ruby pseudo-constants as pins' do
    result = read_fir(<<~'FIR')
      module Top : @[/var/tmp/chisel build/src/main/scala/Block.scala 16:5]
        input __LINE__ : UInt<4>
        output y : UInt<4>
        node kept = __LINE__ @[D:\build\demo\src\main\scala\Other.scala 21:9]
        node named = kept @[../outside/Library.scala 22:3]
        connect y, named
    FIR
    mod = result.metadata.fetch('modules').fetch('Top')
    expect(mod.fetch('source')).to eq('src/main/scala/Block.scala')
    expect(mod.dig('locations', 'kept', 0)).to include('file' => 'src/main/scala/Other.scala', 'line' => 21)
    expect(mod.dig('locations', 'named', 0, 'file')).to eq('Library.scala')
    expect(result.sources.fetch('Top')).to include('src/main/scala/Block.scala:16:5', 'self.send(:__LINE__)')
    expect(result.sources.fetch('Top')).not_to include('/var/tmp/')
    elaborate(result) do |design|
      CIRCT::Session.open(design, backend: :interpreter) do |sim|
        sim.poke(:__LINE__, 3).evaluate.expect(:y, 3)
      end
    end
  end

  it 'rejects pins that would replace the Ruby evaluator before emitting any source' do
    %w[evaluate instance_eval send define_singleton_method].each do |name|
      result = read_fir(<<~FIR)
        module Top :
          input #{name} : UInt<1>
          output y : UInt<1>
          connect y, #{name}
      FIR
      expect(result.sources).to be_empty
      expect(result.diagnostics.first.message).to include(name)
    end
  end

  it 'extends unequal signed operands before widening arithmetic and shifting' do
    result = read_fir(<<~FIR)
      module Top :
        input a : SInt<4>
        input b : SInt<3>
        output sum : SInt<5>
        output difference : SInt<5>
        output product : SInt<7>
        output smaller : UInt<1>
        output shifted : SInt<4>
        connect sum, add(a, b)
        connect difference, sub(a, b)
        connect product, mul(a, b)
        connect smaller, lt(a, b)
        connect shifted, dshr(a, asUInt(b))
    FIR
    elaborate(result) do |design|
      CIRCT::Session.open(design, backend: :interpreter) do |sim|
        (-8..7).each do |a|
          (-4..3).each do |b|
            sim.poke(:a, a & 15).poke(:b, b & 7).evaluate
            sim.expect(:sum, (a + b) & 31).expect(:difference, (a - b) & 31)
            sim.expect(:product, (a * b) & 127).expect(:smaller, a < b ? 1 : 0)
            sim.expect(:shifted, (a >> (b & 7)) & 15)
          end
        end
      end
    end
  end

  it 'sign extends narrow register resets and pads zero-width unsigned shifts with zeros' do
    result = read_fir(<<~FIR)
      module Top :
        input clock : Clock
        input reset : UInt<1>
        input data : UInt<4>
        output value : SInt<5>
        output shifted : UInt<5>
        regreset count : SInt<5>, clock, reset, SInt<3>(-1)
        connect count, asSInt(data)
        connect value, count
        connect shifted, shr(data, 4)
    FIR
    elaborate(result) do |design|
      CIRCT::Session.open(design, backend: :interpreter) do |sim|
        sim.poke(:data, 8).poke(:reset, 1).step(:clock)
        sim.expect(:value, 31).expect(:shifted, 0)
        sim.poke(:reset, 0).step(:clock).expect(:value, 24)
      end
    end
  end

  it 'retains last-connect priority, nested guards, synchronous reset and register hold' do
    result = read_fir(<<~FIR)
      module Top :
        input clock : Clock
        input reset : UInt<1>
        input set : UInt<1>
        input inc : UInt<1>
        output value : UInt<4>
        regreset count : UInt<4>, clock, reset, UInt<4>(3)
        when set :
          connect count, UInt<4>(8)
        when inc :
          when set :
            connect count, UInt<4>(12)
          else :
            connect count, tail(add(count, UInt<1>(1)), 1)
        connect value, count
    FIR
    expect(result.sources['Top']).to include('sequential clock: :clock', 'reset_kind: :sync')
    elaborate(result) do |design, component|
      ruby = RubyReference.build(component)
      CIRCT::Session.open(design, backend: :interpreter) do |sim|
        [[1, 1, 1, 3], [0, 0, 0, 3], [0, 0, 1, 4], [0, 1, 0, 8], [0, 1, 1, 12]].each do |rst, set, inc, want|
          ruby.set_input(:reset, rst)
          ruby.set_input(:set, set)
          ruby.set_input(:inc, inc)
          [0, 1].each do |level|
            ruby.set_input(:clock, level)
            ruby.propagate
          end
          expect(ruby.get_output(:value)).to eq(want)
          sim.poke(:reset, rst).poke(:set, set).poke(:inc, inc)
          sim.step(:clock).expect(:value, want)
        end
      end
    end
  end

  it 'infers CHIRRTL memory ports, preserving the write guard and combinational reads' do
    result = read_fir(<<~FIR)
      module Top :
        input clock : Clock
        input addr : UInt<2>
        input write : UInt<1>
        input data : UInt<8>
        output out : UInt<8>
        cmem words : UInt<8>[4]
        infer mport r = words[addr], clock
        connect out, r
        when write :
          infer mport w = words[addr], clock
          connect w, data
    FIR
    expect(result.sources['Top']).to include('memory :words, depth: 4, width: 8', 'sync_write', 'mem_read_expr')
    elaborate(result) do |design|
      CIRCT::Session.open(design, backend: :interpreter) do |sim|
        [[1, 1, 27, 27], [3, 1, 42, 42], [1, 0, 99, 27], [3, 0, 0, 42]].each do |addr, write, data, want|
          sim.poke(:addr, addr).poke(:write, write).poke(:data, data)
          sim.step(:clock)
          sim.expect(:out, want)
        end
      end
    end
  end

  it 'distinguishes old and new data on a synchronous memory read during a write' do
    %w[old new].each do |mode|
      body = <<~FIR
        module Top :
          input clock : Clock
          input addr : UInt<2>
          input write : UInt<1>
          input data : UInt<8>
          output out : UInt<8>
          mem words :
            data-type => UInt<8>
            depth => 4
            read-latency => 1
            write-latency => 1
            reader => r
            writer => w
            read-under-write => #{mode}
          connect words.r.clk, clock
          connect words.r.en, UInt<1>(1)
          connect words.r.addr, addr
          connect out, words.r.data
          connect words.w.clk, clock
          connect words.w.en, write
          connect words.w.addr, addr
          connect words.w.mask, UInt<1>(1)
          connect words.w.data, data
      FIR
      # Check against firtool's typed memory. The pinned standalone SV
      # exporter emits the same memory wrapper for these two policies.
      tool = RHDL::Codegen::CIRCT::Verifier.require_tool!('firtool')
      hw, err, status = Open3.capture3(tool, '--format=fir', '--ir-hw', '-', stdin_data: circuit(body))
      expect(status.success?).to be(true), err
      memory = CIRCT::Host.source_operations(CIRCT::Host.inspect_source(hw)).find { |op| op[:name] == 'seq.firmem' }
      policy = memory.fetch(:attributes).fetch('ruw')
      expect(policy).to eq({ 'old' => 1, 'new' => 2 }.fetch(mode))
      expected = { 1 => 27, 2 => 42 }.fetch(policy)

      result = read_fir(body)
      expect(result.metadata.dig('modules', 'Top', 'memories', 'words', 'readUnderWrite')).to eq(mode)
      elaborate(result) do |design|
        CIRCT::Session.open(design, backend: :interpreter) do |sim|
          sim.poke(:addr, 1).poke(:write, 1).poke(:data, 27).step(:clock)
          sim.poke(:data, 42).step(:clock).expect(:out, expected)
          sim.poke(:write, 0).step(:clock).expect(:out, 42)
          sim.poke(:addr, 2).evaluate.expect(:out, 42)
        end
      end
    end
  end

  it 'reports unsupported effects at the Scala origin and rejects parameter overrides' do
    report = read_fir(<<~FIR)
      module Top :
        input clock : Clock
        input enable : UInt<1>
        printf(clock, enable, "event") @[Effects.scala 24:6]
    FIR
    expect(report.sources).to be_empty
    expect(report.diagnostics.first.message).to include('printf', 'Effects.scala:24:6')
    override = CIRCT::Import.from_firrtl('...', top: 'Top', parameters: { WIDTH: 2 })
    expect(override).not_to be_success
    expect(override.diagnostics.first.message).to include('fixed')
  end

  it 'does not invent behavior for invalid outputs or missing tops' do
    ["module Top :\n  output y : UInt<1>\n  invalidate y\n",
     "module Top :\n  output y : UInt<1>\n  connect y, UInt<1>(0)\n"].each_with_index do |text, index|
      result = read_fir(text, top: index.zero? ? 'Top' : 'Missing')
      expect(result.sources).to be_empty
      expect(result.diagnostics.map(&:severity)).to include(:error)
      expect(result.diagnostics.first.message).to match(index.zero? ? /invalid/i : /Missing/)
    end
  end
end
