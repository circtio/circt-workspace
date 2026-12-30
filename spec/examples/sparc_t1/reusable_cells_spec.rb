# frozen_string_literal: true

require 'spec_helper'
require 'circt/raise'
require 'rhdl/codegen/source/component_tree'
require_relative '../../../examples/sparc_t1/utilities/importer'
require_relative '../../support/icarus_trace'

RSpec.describe 'OpenSPARC T1 reusable cells', :slow, timeout: 240 do
  before(:context) do
    root = SparcT1::Model::ROOT
    tree = RHDL::Codegen::Source::ComponentTree.load(root)
    @cells = tree.constants(false).filter_map do |constant|
      klass = tree.const_get(constant, false)
      [klass.verilog_module_name, klass] if klass.respond_to?(:verilog_module_name)
    end.to_h
    report = JSON.parse(File.read(File.join(root, 'import_report.json')))
    @reusable = report.fetch('source_import').fetch('modules')
                      .select { |_, info| info.fetch('configuration') == 'reusable' }
  end

  def vectors(width)
    generator = Random.new(1_777)
    Array.new(16) do |i|
      # First capture without scan or reset, then vary all combinations
      # of reset/set, enable and scan. Only use defined one-hot selects.
      active = (i >> 2) & 1
      pins = { se: i[1], en: 1 - i[0], rst: active, rst_l: 1 - active, set_l: 1 - active,
               sel: i[0], din: generator.rand(1 << width), si: generator.rand(1 << width) }
      pins[:in] = pins[:presyncdata] = pins[:din]
      # The two-stage synchronizer needs an initial asynchronous clear.
      pins.merge!(arst_l: i.zero? ? 0 : 1 - active, ctu_dram_tx_sync_early: 1 - i[0],
                  jbus_rx_sync: i[0], coin_edge: i[1], start_clk_cl: i[1], force_cken: i[0])
      4.times { |k| pins[:"in#{k}"] = generator.rand(1 << width) }
      pins
    end
  end

  def port_name(pin)
    pin == :_in ? :in : pin
  end

  # Use the original Sun files as the oracle for both clock phases.
  # The only cache is for repeated (definition, SIZE) pairs in this test.
  def compare(dir, cell, info, width, cache)
    top = info.fetch('definition')
    pins = cell.inputs.transform_keys { |pin| port_name(pin) }.transform_values(&:width)
    clock = %i[clk cmp_clk].select { |name| pins.delete(name) }
    pins.each do |pin, bits|
      expect(bits).to eq(pin.match?(/\A(?:din|si|presyncdata|in\d?)\z/) ? width : 1)
    end
    outputs = cell.outputs.transform_values(&:width)
    mux_inputs = pins.keys.grep(/\Ain\d\z/).length
    rows = vectors(width).each_with_index.map do |row, index|
      mux_inputs.times do |k|
        row[:"sel#{k}"] = index % mux_inputs == k ? 1 : 0
        row[:"sel#{k}_l"] = 1 - row[:"sel#{k}"]
      end
      pins.keys.map { |pin| row.fetch(pin) }
    end

    if top == 'sink'
      expect(outputs).to be_empty
      expect(pins).to eq(in: width)
      cell.set_input(:_in, (1 << width) - 1)
      cell.propagate
      expect(cell.inputs.fetch(:_in).get).to eq((1 << width) - 1)
      return
    end
    expect(outputs.values.uniq).to eq([width])
    iop = File.join(SparcT1::Source::ROOT, 'design/sys/iop')
    files = [File.join(SparcT1::Source::ROOT, info.fetch('source'))]
    files << File.join(iop, 'common/rtl/swrvr_clib.v') if info.fetch('instances').any?
    expected = cache[[top, width, pins, outputs]] ||= IcarusTrace.sample(
      dir, top, files, [pins, outputs], rows, parameters: { SIZE: width },
      include_dirs: [File.join(iop, 'include')], clocks: clock, both_phases: true
    )
    observed = rows.flat_map do |row|
      values = pins.keys.zip(row).to_h
      [0, 1].map do |level|
        cell.set_input(clock.first, level) unless clock.empty?
        cell.inputs.each_key { |pin| cell.set_input(pin, values.fetch(port_name(pin))) unless pin == clock.first }
        cell.propagate
        outputs.keys.map { |pin| cell.get_output(pin).to_s(2).rjust(width, '0') }.join
      end
    end
    # Low phase before the first capture may contain uninitialized state.
    start = clock.empty? ? 0 : 1
    expect(observed.drop(start)).to eq(expected.drop(start))
    yield pins, outputs, rows, expected if block_given?
  end

  it 'checks every reusable cell at its original and a new 131-bit width, comparing all outputs with Sun' do
    expect(@reusable.size).to eq(474)
    expect(@reusable.values.map { |info| info.fetch('definition') }.uniq.size).to eq(26)
    Dir.mktmpdir do |dir|
      cache = {}
      @reusable.each do |symbol, info|
        klass = @cells.fetch(symbol)
        original = info.fetch('parameters').fetch('SIZE')
        [[original, {}], [131, { SIZE: 131 }]].each do |width, parameters|
          aggregate_failures "#{symbol} SIZE=#{width}" do
            compare(dir, klass.new(:probe, **parameters), info, width, cache)
          end
        end
      end
    end
  end

  it 'resizes a three-bit dffsle_ns and the child it forwards SIZE to through fresh FIRRTL' do
    symbol, info = @reusable.find { |_, m| m['definition'] == 'dffsle_ns' && m.dig('parameters', 'SIZE') == 3 }
    klass = @cells.fetch(symbol)
    expect(klass._instance_defs.first.fetch(:parameters)).to eq(SIZE: :SIZE)
    Dir.mktmpdir do |dir|
      [1, 5, 67].each do |width|
        compare(dir, klass.new(:probe, SIZE: width), info, width, {}) do |pins, outputs, rows, expected|
          design = klass.to_circt_design(top_name: 'dut', parameters: { SIZE: width }, fresh: true)
          expect(design.source_map.values.uniq).to eq([:generated])
          expect(design.top.instances.first.parameters.fetch(:SIZE)).to eq(width)
          File.write(File.join(dir, 'fresh.sv'), RHDL::Codegen.verilog(design))
          emitted = IcarusTrace.sample(dir, 'dut', ['fresh.sv'], [pins, outputs], rows, both_phases: true)
          expect(emitted.drop(1)).to eq(expected.drop(1))

          sim = RHDL::Sim::Native::IR::Simulator.new(design.mlir, backend: :interpreter)
          trace = rows.flat_map do |row|
            pins.keys.zip(row) { |name, value| sim.poke(name.to_s, value) }
            [0, 1].map do |phase|
              sim.poke('clk', phase)
              phase.zero? ? sim.evaluate : sim.tick
              sim.peek('q').to_s(2).rjust(width, '0')
            end
          end
          expect(trace.drop(1)).to eq(expected.drop(1))
        ensure
          sim&.close
        end
      end
    end
  end
end
