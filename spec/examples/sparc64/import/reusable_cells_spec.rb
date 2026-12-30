# frozen_string_literal: true

require 'spec_helper'
require 'json'
require_relative '../../../../examples/sparc64/utilities/integration/import_loader'

RSpec.describe 'SPARC64 reusable cells' do
  # The report supplies the original elaboration widths. The implementation
  # always comes from the editable classes, including the specialized subclasses.
  before(:context) do
    loader = RHDL::Examples::SPARC64::Integration::ImportLoader
    dir = loader.source_import_dir
    tree = loader.load_tree!(import_dir: dir)
    @cells = tree.constants(false).filter_map do |name|
      klass = tree.const_get(name, false)
      [klass.verilog_module_name, klass] if klass.respond_to?(:verilog_module_name)
    end.to_h
    source = JSON.parse(File.read(File.join(dir, 'import_report.json'))).fetch('source_import')
    @families = source.fetch('modules')
                      .select { |_, info| info.fetch('configuration') == 'reusable' }
                      .group_by { |_, info| info.fetch('definition') }
  end

  def each_width(definition)
    @families.fetch(definition).each do |symbol, info|
      original = info.fetch('parameters').fetch('SIZE')
      # Cross a 128-bit boundary at a width the source never instantiated.
      [[original, {}], [131, { SIZE: 131 }]].each do |width, options|
        aggregate_failures "#{symbol} SIZE=#{width}" do
          yield @cells.fetch(symbol).new(:probe, **options), width
        end
      end
    end
  end

  def drive(cell, pins)
    pins.each { |pin, value| cell.set_input(pin, value) }
    cell.propagate
  end

  flip_flops = {
    'dff_ns' => {}, 'dff_s' => {}, 'dffe_s' => { enable: true },
    'dffr_s' => { reset: :rst }, 'dffre_s' => { reset: :rst, enable: true },
    'dffrl_ns' => { reset: :rst_l }, 'dffrl_async' => { reset: :rst_l, async: true },
    'dffrle_ns' => { reset: :rst_l, enable: true }, 'dffrle_s' => { reset: :rst_l, enable: true }
  }

  muxes = {
    'mux2ds' => [2, :one_hot], 'mux3ds' => [3, :one_hot], 'mux4ds' => [4, :one_hot],
    'dp_mux2es' => [2, :binary], 'dp_mux3ds' => [3, :active_low], 'dp_mux4ds' => [4, :active_low]
  }

  it 'exercises every reusable definition and specialization in the dual-core hierarchy' do
    expect(@families.keys).to match_array(flip_flops.keys + muxes.keys + %w[dp_buffer sink])
    expect(@families.values.sum(&:length)).to eq(264)
  end

  flip_flops.each do |name, controls|
    it "checks capture, hold and reset behavior of #{name} at default and overridden widths" do
      each_width(name) do |cell, width|
        expect(cell.inputs.fetch(:din).width).to eq(width)
        expect(cell.outputs.fetch(:q).width).to eq(width)
        high = 1 << (width - 1)
        pins = { clk: 0, din: high }
        reset = controls[:reset]
        pins[reset] = reset == :rst_l ? 1 : 0 if reset
        pins[:en] = 1 if controls[:enable]
        scan = !name.end_with?('_ns')
        pins.merge!(se: 1, si: 0) if scan

        # Start with a real capture. No power-on value is guaranteed.
        drive(cell, pins)
        drive(cell, clk: 1)
        expect(cell.get_output(:q)).to eq(high)
        if scan
          expect(cell.inputs.fetch(:si).width).to eq(width)
          expect(cell.outputs.fetch(:so).width).to eq(width)
          expect(cell.get_output(:so)).to eq(0)
        end

        pins[:din] = 0
        pins[:en] = 0 if controls[:enable]
        drive(cell, pins)
        expect(cell.get_output(:q)).to eq(high)
        drive(cell, clk: 1)
        expect(cell.get_output(:q)).to eq(controls[:enable] ? high : 0)
        next unless reset

        # Reset wins even while enable is low. Only the asynchronous
        # variant may clear before the next rising edge.
        drive(cell, clk: 0, din: high)
        drive(cell, clk: 1)
        drive(cell, clk: 0)
        drive(cell, reset => 1 - pins.fetch(reset))
        expect(cell.get_output(:q)).to eq(controls[:async] ? 0 : high)
        drive(cell, clk: 1)
        expect(cell.get_output(:q)).to eq(0)
      end
    end
  end

  muxes.each do |name, (count, selector)|
    it "selects each input of #{name} with contrasting unselected data" do
      each_width(name) do |cell, width|
        expect(cell.outputs.fetch(:dout).width).to eq(width)
        high = 1 << (width - 1)
        count.times do |selected|
          [high, 0].each do |data|
            pins = {}
            pins[:sel] = selected if selector == :binary
            count.times do |i|
              active = i == selected
              pins[:"in#{i}"] = active ? data : high ^ data
              pins[:"sel#{i}"] = active ? 1 : 0 if selector == :one_hot
              pins[:"sel#{i}_l"] = active ? 0 : 1 if selector == :active_low
            end
            drive(cell, pins)
            expect(cell.get_output(:dout)).to eq(data), "#{name} selected input #{selected}, expected #{data}"
          end
        end
      end
    end
  end

  %w[dp_buffer sink].each do |name|
    it "preserves the #{name} input width through parameter overrides" do
      each_width(name) do |cell, width|
        expect(cell.inputs.fetch(:_in).width).to eq(width)
        data = (1 << width) - 1
        drive(cell, _in: data)
        expect(cell.inputs.fetch(:_in).get).to eq(data)
        if name == 'dp_buffer'
          expect(cell.outputs.fetch(:dout).width).to eq(width)
          expect(cell.get_output(:dout)).to eq(data)
        else
          expect(cell.outputs).to be_empty
        end
      end
    end
  end
end
