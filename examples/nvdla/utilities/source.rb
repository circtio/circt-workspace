# frozen_string_literal: true

require 'open3'
require_relative 'system'
require_relative 'layer'
require_relative 'mnist'

module NVDLA
  ROOT = File.expand_path('..', __dir__)
  COMMAND = 'nvdla'
  SUMMARY = 'NVIDIA nv_small recognizes MNIST digits. The demo runs the final convolution on the editable INT8 MAC.'
  REVISION = '1a65f1f5b48268accaa47c95f95c2601918be095'
  SOURCES = %w[LICENSE spec/defs spec/manual/NVDLA_CFGROM.rdl tools/bin tools/make vmod].freeze
  NOTICE = 'Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.'
  EXPORT_NOTICE = NOTICE.sub('../LICENSE', 'the accompanying LICENSE').freeze
  BLOCK = 'NV_NVDLA_CMAC_CORE_mac'
  MODEL = System::TOP
  DRIVER_HEADERS = %w[accelerator.hpp layer.hpp mnist.hpp mnist/weights.inc mnist/shifts.inc mnist/images.inc].freeze
  MAC_PATH = "outdir/nv_small/vmod/nvdla/cmac/#{BLOCK}.v"
  CASES = { 'mnist' => [3, 7], 'identity' => [0, 0], 'edges' => [1, 0], 'sharpen' => [2, 0] }.freeze
  SWEEP = ((0..2).to_a.product([0, 1, 2, 3]) + [3].product((0..9).to_a)).freeze

  module_function

  # Use the pinned template tools on an extracted Git tree. The upstream
  # top-level flow also builds software and register manuals. Neither is
  # needed to generate hardware for the synthesis configuration.
  def prepare(root, unit: false)
    File.write(File.join(root, 'tree.make'), <<~MAKE)
      PROJECTS := nv_small
      CPP := cpp
      PYTHON := python3
      PERL := perl
      USE_DESIGNWARE := 0
    MAKE
    make(root, 'spec/defs', 'project.h')
    if unit
      make(root, 'vmod/nvdla/cmac', "../../../#{MAC_PATH}")
    else
      System.expand(root)
    end
  end

  def make(root, *args)
    output, status = Open3.capture2e('make', '-s', '-C', *args, chdir: root)
    errors = output.lines.grep(/(?:fatal )?error:|^make.*\*\*\*/i)
    return if status.success? && errors.empty?

    raise "NVDLA template expansion failed for #{args.first}\n#{(errors.empty? ? output.lines.last(12) : errors).join}"
  end

  def stage(source)
    prepare(source, unit: true)
    File.read(File.join(source, MAC_PATH))
  end

  def install(source, rtl)
    FileUtils.cp(rtl, File.join(source, MAC_PATH))
  end

  def build_args(_source, _dir)
    # Verilate the original files directly. Only the import path reorders
    # declarations or converts register part-selects into separate lanes.
    ['--x-initial', '0', '--x-assign', '0', "-I#{System::VMOD}/include",
     *System::CONFIG.map { |name| "-D#{name}" }, '-Wno-MODDUP', *System::RTL.values]
  end

  def check(source, rtl, dir)
    original = File.join(dir, 'original.v')
    File.write(original, stage(source).sub("module #{BLOCK} ", 'module GoldenMac '))
    image = File.join(dir, 'mac.vvp')
    bench = File.join(ROOT, 'simulation/mac_tb.sv')
    raise 'Cannot build NVDLA MAC test' unless system('iverilog', '-g2012', '-s', 'mac_tb', '-o', image, original, rtl, bench)
    raise 'NVDLA MAC comparison failed' unless system('vvp', image)
  end

  class Mac
    def initialize(component)
      @dut = component.new('cmac')
      3.times { step }
    end

    def step(data = nil, weights = nil, data_mask: 255, weight_mask: 255)
      unless [data_mask, weight_mask].all? { |n| n.is_a?(Integer) && n.between?(0, 255) }
        raise ArgumentError, 'Expected 8-bit masks'
      end

      valid = data.nil? && weights.nil? ? 0 : 255
      pins = {
        nvdla_wg_clk: 0, nvdla_core_rstn: 1, cfg_is_wg: 0, cfg_reg_en: 1,
        dat_actv_data: valid.zero? ? 0 : pack(data), wt_actv_data: valid.zero? ? 0 : pack(weights),
        dat_actv_nz: data_mask, wt_actv_nz: weight_mask,
        dat_actv_pvld: valid, wt_actv_pvld: valid
      }
      pins.each { |name, value| @dut.set_input(name, value) }
      [0, 1].each do |clk|
        @dut.set_input(:nvdla_core_clk, clk)
        3.times { @dut.propagate }
      end
      return if @dut.get_output(:mac_out_pvld).zero?

      raw = @dut.get_output(:mac_out_data)
      raw[18].zero? ? raw : raw - (1 << 19)
    end

    # Feed the last layer's 4 × 4 × 24 products in eight-lane groups.
    # The final two valid outputs emerge during idle clocks.
    def dot(data, weights)
      parts = data.each_slice(8).with_index.map { |lanes, i| step(lanes, weights.slice(i * 8, 8)) }
      results = (parts + [step, step]).compact
      raise 'Incomplete NVDLA MAC pipeline' unless results.size == parts.size

      results.sum
    end

    private

    def pack(values)
      unless values.is_a?(Array) && values.size == 8 && values.all? { |n| n.is_a?(Integer) && n.between?(-128, 127) }
        raise ArgumentError, 'Expected eight signed INT8 lanes'
      end

      values.pack('c8').unpack1('Q<')
    end
  end

  def demo(component)
    digit = CASES.fetch('mnist').last
    puts "MNIST test image ##{Mnist::INDICES.fetch(digit)}   28 × 28"
    Mnist::IMAGES.fetch(digit).each_slice(56) do |rows|
      puts Array.new(28) { |x| ' .:-=+*#%@'[[rows[x], rows[x + 28]].max * 9 / 255] }.join.rstrip
    end
    puts 'Layers 1–4 use the Ruby reference. Layer 5 uses the editable nv_small MAC.'
    scores = Mnist.new(digit, mac: Mac.new(component)).scores
    puts "INT8 scores for digits 0–9   #{scores.join(' ')}"
    puts "Prediction #{scores.index(scores.max)}   Label #{digit}"
  end
end
