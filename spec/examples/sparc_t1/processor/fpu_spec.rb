# frozen_string_literal: true

require 'spec_helper'
require_relative 'parity'

RSpec.describe 'OpenSPARC T1 shared floating-point unit', timeout: 180 do
  include SparcT1::ProcessorParity

  # A request travels as two consecutive PCX packets, right operand first.
  # Two divides occupy the long pipeline while multiply and add results
  # compete for a return slot. Each request targets a different core.
  let(:requests) do
    [
      # CPU, strand, opf, left, right, result, IEEE flags
      [5, 3, 0x42, 2.0, 1.0, 3.0, 0], # faddd
      [0, 3, 0x46, 2.0, 1.0, 1.0, 0], # fsubd
      [4, 2, 0x4a, 2.0, 1.0, 2.0, 0], # fmuld
      [7, 1, 0x4e, 2.0, 1.0, 2.0, 0], # fdivd
      [1, 0, 0x4e, 2.0, 0.0, Float::INFINITY, 0b00010],
      [2, 2, 0x4a, 2.0, -1.5, -3.0, 0],
      [3, 1, 0x41, 1.5, 1.5, 3.0, 0], # fadds, upper half only
      [6, 3, 0x42, 2.0, 2.0, 4.0, 0]
    ]
  end

  def bits(number, opf)
    opf.odd? ? [number].pack('g').unpack1('N') << 32 : [number].pack('G').unpack1('Q>')
  end

  def bench(phase:)
    packets = requests.map do |cpu, strand, opf, left, right, *|
      "send(#{opf}, #{(cpu << 2) | strand}, 64'h#{bits(right, opf).to_s(16)}, 64'h#{bits(left, opf).to_s(16)});"
    end
    <<~VERILOG
      reg clk=0, phase=0, async_l=1, sync_l=1, ready=0, observe=0;
      reg [123:0] packet=0;
      wire [7:0] req;
      wire [144:0] answer;
      fpu dut(.pcx_fpio_data_rdy_px2(ready), .pcx_fpio_data_px2(packet),
        .arst_l(async_l), .grst_l(sync_l), .gclk(clk), .cluster_cken(1'b1),
        #{'.phase_10ps(phase),' if phase}
        .fp_cpx_req_cq(req), .fp_cpx_data_ca(answer), .ctu_tst_pre_grst_l(async_l),
        .global_shift_enable(1'b0), .ctu_tst_scan_disable(1'b1), .ctu_tst_scanmode(1'b0),
        .ctu_tst_macrotest(1'b0), .ctu_tst_short_chain(1'b0), .si(1'b0));
      task tick; begin
        #30 clk=1; #10 phase=1; #10 phase=0;
        #30 clk=0; #10 phase=1; #10 phase=0;
        if (observe) $display("sample %h %h",req,answer);
      end endtask
      task send(input [7:0] opf, input [4:0] destination, input [63:0] a, input [63:0] b); begin
        packet[123]=1; packet[116:112]=destination; packet[79:72]=opf;
        ready=1;
        packet[122:118]=5'h0a; packet[63:0]=a; tick();
        packet[122:118]=5'h0b; packet[63:0]=b; tick();
        ready=0; packet=0;
      end endtask
      initial begin
        #1 async_l=0; sync_l=0; repeat(10) tick();
        async_l=1; repeat(8) tick(); sync_l=1; repeat(16) tick();
        observe=1;
        #{packets.join("\n")}
        repeat(154) tick();
        $finish;
      end
    VERILOG
  end

  def check_responses(trace)
    pending = 0
    responses = []
    trace.each do |line|
      _, req, data = line.split
      if pending.zero?
        expect(data.hex).to eq(0)
      else
        responses << [pending, data.hex]
      end
      pending = req.hex
    end
    expect(pending).to eq(0)
    # The response bus carries data one cycle after the CPX request.
    expected = requests.map do |cpu, strand, opf, _, _, result, flags|
      [1 << cpu, (0b11000 << 140) | (strand << 134) | (flags << 72) | bits(result, opf)]
    end
    expect(responses).to match_array(expected)
  end

  it 'issues PCX add, subtract, multiply and divide and returns exact CPX grants, strands, results and flags' do
    paths = @source.files.grep(%r{\Alib/|/(?:common|fpu|pr_macro)/rtl/|/srams/rtl/bw_r_rf16x160\.v\z})
    original = simulate_source(paths, bench(phase: false))
    check_responses(original)
    generated = raise_verilog('fpu', paths)
    expect(simulate(['-g2012', generated], bench(phase: true))).to eq(original)
  end
end
