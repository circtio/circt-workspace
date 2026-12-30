# frozen_string_literal: true

require 'spec_helper'
require 'open3'
require 'tmpdir'
require_relative '../../../../examples/sparc_t1/utilities/processor'
require_relative 'parity'

RSpec.describe SparcT1::Processor, 'cluster clock distribution', timeout: 120 do
  include SparcT1::ProcessorParity

  let(:release) { File.expand_path('../../../../examples/sparc_t1/reference/OpenSPARCT1.1.7', __dir__) }
  let(:headers) { %w[cluster_header cluster_header_dup cluster_header_ctu] }
  let(:cells) do
    %w[design/sys/iop/common/rtl/synchronizer_asr.v
       design/sys/iop/common/rtl/synchronizer_asr_dup.v
       design/sys/iop/analog/bw_clk/rtl/bw_clk_cclk_scanlasr_2x.v
       lib/u1/u1.behV]
  end

  def header_cells(profile)
    headers.each_with_index.map do |header, i|
      <<~SV
        #{header} h#{i}(
          .gclk(gclk), .cluster_cken(en), .arst_l(arst_l), .grst_l(grst_l),
          .adbginit_l(arst_l), .gdbginit_l(dbg_l), .si(si), .se(se),
          #{'.phase_10ps(phase_10ps),' if profile == :raised}
          .rclk(clk[#{i}]), .cluster_grst_l(rst[#{i}]), .dbginit_l(dbg[#{i}]), .so(so[#{i}]));
      SV
    end.join
  end

  def stimulus(profile)
    <<~SV
      `timescale 1ps/1ps
      module test;
        reg gclk=0, phase_10ps=0, en=0, arst_l=1, grst_l=0, dbg_l=0, si=0, se=0;
        wire [2:0] clk, rst, dbg, so;
        #{profile == :compiled ? 'ClockArray cells(.*);' : header_cells(profile)}
        task sample(input reg next_gclk); begin
          gclk=next_gclk;
          #9 $display("before %b %b %b %b", clk, rst, dbg, so);
          #1 phase_10ps=1;
          #1 $display("after  %b %b %b %b", clk, rst, dbg, so);
          #1 phase_10ps=0; #38;
        end endtask
        initial begin
          // Prime both clock gates and scan latches before observing them.
          #1 arst_l=0; #19 gclk=1; #10 phase_10ps=1; #1 phase_10ps=0;
          #39 gclk=0; #10 phase_10ps=1; #1 phase_10ps=0; #39;
          arst_l=1; en=1;
          sample(1); sample(0);
          // The second stage must capture this edge's NEW reset at t+10.
          grst_l=1; sample(1); sample(0);
          en=0; dbg_l=1; sample(1); sample(0);
          grst_l=0; sample(1); sample(0);
          arst_l=0; en=1; sample(1); sample(0);
          arst_l=1; grst_l=1; sample(1); sample(0);
          se=1; si=1; sample(1); sample(0);
          si=0; sample(1); sample(0);
          $finish;
        end
      endmodule
    SV
  end

  def simulate_headers(profile, compiled: nil)
    Dir.mktmpdir('t1-clock') do |dir|
      staged = compiled ? [compiled] : headers.map do |header|
        path = "design/sys/iop/common/rtl/#{header}.v"
        original = File.read(File.join(release, path))
        changes = []
        result = described_class.prepare(path, original, ->(kind, reason) { changes << [kind, reason] }, profile: profile)
        if profile == :raised
          expect(changes).to contain_exactly([:clock_phase, a_string_including('10 ps')])
        else
          expect(changes).to be_empty
          expect(result).to eq(original)
        end
        File.join(dir, "#{header}.v").tap { |file| File.write(file, result) }
      end
      tb = File.join(dir, 'test.sv')
      exe = File.join(dir, 'test')
      File.write(tb, stimulus(profile))
      support = compiled ? [] : cells.map { |cell| File.join(release, cell) }
      output, status = Open3.capture2e('iverilog', '-g2012', '-s', 'test', '-o', exe,
                                       "-I#{release}/design/sys/iop/include", *staged, *support, tb)
      expect(status.success?).to be(true), output
      output, status = Open3.capture2e('vvp', exe)
      expect(status.success?).to be(true), output
      expect(output).not_to match(/^\s*(?:ERROR|FATAL):/), output
      output.lines.grep(/^(before|after)/).map(&:strip)
    end
  end

  it 'preserves gated and ungated clocks, reset release, debug reset and scan through both phases' do
    original = simulate_headers(:reference)
    expect(original.length).to eq(32)
    expect(original[1]).to eq('after  100 000 000 111')
    expect(original[4]).to eq('before 000 000 000 111')
    expect(original[5]).to eq('after  111 111 000 111')
    expect(original[13]).to eq('after  100 011 111 111')
    expect(simulate_headers(:raised)).to eq(original)
  end

  it 'preserves the two clock phases after source import, Ruby elaboration and FIRRTL lowering' do
    paths = headers.map { |header| "design/sys/iop/common/rtl/#{header}.v" }
    generated = raise_verilog('ClockArray', paths + cells, wrapper: <<~SV)
      module ClockArray(input gclk, phase_10ps, en, arst_l, grst_l, dbg_l, si, se,
                        output [2:0] clk, rst, dbg, so);
        #{header_cells(:raised)}
      endmodule
    SV
    expect(simulate_headers(:compiled, compiled: generated)).to eq(simulate_headers(:reference))
  end
end
