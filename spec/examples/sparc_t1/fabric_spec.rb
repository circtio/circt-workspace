# frozen_string_literal: true

require 'spec_helper'
require_relative '../../support/icarus_trace'
require_relative 'processor/parity'

RSpec.describe SparcT1::Fabric, timeout: 120 do
  include SparcT1::ProcessorParity

  U1 = 'lib/u1/u1.behV'
  TIMER = 'design/sys/iop/jbi/jbi_mout/rtl/jbi_timer.v'
  COMMON = 'design/sys/iop/common/rtl/swrvr_clib.v'

  it 'routes the selected boot mode to every DRAM controller in both hardware builds' do
    reference = SparcT1::Stage.new(source: @source).build(out_dir: File.join(@directory, 'original'), profile: :reference)
    [reference, @stage].each do |profile|
      root = File.join(profile.root, 'design/sys/iop')
      top = File.read(File.join(root, 'rtl/iop.v'))
      expect(top.scan(/\bdram\s+(dram(?:02|13))\s*\((?:\.phase_10ps\(phase_10ps\), )?\.fast_boot\(fast_boot\),/).flatten).to eq(%w[dram02 dram13])
      { dram: 2, dramctl: 1, dram_dctl: 1, dram_que: 0 }.each do |name, children|
        text = File.read(File.join(root, "dram/rtl/#{name}.v"))
        expect(text.scan(/input fast_boot;/).size).to eq(1)
        expect(text.scan(/\.fast_boot\(fast_boot\),/).size).to eq(children)
      end
    end
  end

  it 'requires the chip8 asynchronous controls to be mutually exclusive by construction' do
    sources = @source.files.to_h { |name| [name, @source.read(name)] }
    expect(described_class.check_async!(sources)).to be(true)
    path = sources.keys.find { |file| file.end_with?('/ctu_clsp_clkgn_clksel.v') }
    sources[path] = sources.fetch(path).sub(/\.arst_l\(\s*1'b1\)/, '.arst_l(reset)')
    expect { described_class.check_async!(sources) }.to raise_error(/asynchronous/)
  end

  it 'reproduces both active-low reset modes before and after rising edges including scan capture' do
    top = 'bw_u1_soffasr_2x'
    generated = raise_verilog(top, [U1])
    ports = [{ d: 1, r_l: 1, s_l: 1, se: 1, sd: 1 }, { q: 1, so: 1 }]
    %i[reset preset].each do |mode|
      rows = [0, 1].repeated_permutation(4).map do |data, enable, scan, inactive|
        [data, mode == :reset ? inactive : 1, mode == :preset ? inactive : 1, enable, scan]
      end
      original, actual = [@source.abs(U1), generated].map do |file|
        IcarusTrace.sample(@directory, top, [file], ports, rows, clocks: [:ck], both_phases: true)
      end
      expect(original.join).not_to match(/[xz]/)
      expect(actual).to eq(original)
    end
  end

  [3, 4].each do |width|
    it "preserves all defined #{width}-way inverted mux outputs and records the invalid encoding policy" do
      top = "zmuxi#{width}1d_prim"
      generated = raise_verilog(top, [U1])
      data = width.times.to_h { |n| ["d#{n}", 1] }
      selects = width.times.to_h { |n| ["s#{n}", 1] }
      rows = [0, 1].repeated_permutation(2 * width).to_a
      original, actual = [@source.abs(U1), generated].map do |file|
        IcarusTrace.sample(@directory, top, [file], [data.merge(selects), { z: 1 }], rows, clocks: [])
      end
      expect(original.uniq).to contain_exactly('0', '1', 'x')
      expect(actual).to eq(original.map { |bit| bit == 'x' ? '0' : bit })
      expect(@stage.changes.fetch(U1).map { |entry| entry[:kind] }).to include('invalid')
    end
  end

  it 'matches every JBus timer state and input combination with the original casex wildcards' do
    top = 'jbi_timer'
    generated = raise_verilog(top, [COMMON, TIMER])
    # Icarus does not provide Sun's diagnostic $dispmon. Keep the entire
    # original state machine and its X-valued parameters.
    source = File.join(@directory, 'timer.v')
    File.write(source, @source.read(TIMER).sub(%r{// synopsys translate_off.*?// synopsys translate_on}m, ''))
    ports = [{ rst_l: 1, start: 1, stopnclear: 1, tick: 1 }, { busy: 1, error: 1 }]
    rows = [[], [[1, 1, 0, 0]], [[1, 1, 0, 0], [1, 0, 0, 1]],
            [[1, 1, 0, 0], [1, 0, 0, 1], [1, 0, 0, 1]]].flat_map do |prefix|
      [0, 1].repeated_permutation(3).flat_map { |bits| [[0, 0, 0, 0], *prefix, [1, *bits]] }
    end
    includes = @source.includes.map { |dir| @source.abs(dir) }
    original = IcarusTrace.sample(@directory, top, [@source.abs(COMMON), source], ports, rows,
                                  both_phases: true, include_dirs: includes)
    actual = IcarusTrace.sample(@directory, top, [generated], ports, rows, both_phases: true)
    expect(original.drop(1).uniq).to include('00', '10', '11')
    expect(actual.drop(1)).to eq(original.drop(1))
  end
end
