# frozen_string_literal: true

require 'spec_helper'
require_relative 'parity'

RSpec.describe 'OpenSPARC T1 processor register files', timeout: 120 do
  include SparcT1::ProcessorParity

  it 'stores both ends of the 32x152 data queue and honors hold and scan write inhibit' do
    compare_sram('bw_r_rf32x152b', <<~VERILOG, extra: ['design/sys/iop/common/rtl/swrvr_dlib.v'])
      reg clk=0, ren=0, wen=0, tri_en=0, hold=0, reset_l=0;
      reg [4:0] raddr=0, waddr=0;
      reg [151:0] data=0;
      wire [151:0] q;
      bw_r_rf32x152b dut(.rclk(clk), .se(1'b0), .si(1'b0), .sehold(hold), .reset_l(reset_l),
        .rst_tri_en(tri_en), .rd_en(ren), .wr_en(wen), .rd_adr(raddr), .wr_adr(waddr),
        .din(data), .dout(q));
      task tick; begin #5 clk=1; #5 clk=0; #5; end endtask
      task check(input [151:0] expected); begin
        if (q !== expected) $fatal(1, "data queue %h expected %h", q, expected);
        $display("sample %h", q);
      end endtask
      initial begin
        tick(); reset_l=1;
        wen=1; data={8'h91,144'h77}; tick();
        waddr=31; ren=1; data=152'h123; tick(); check({8'h91,144'h77});
        wen=0; raddr=31; tick(); check(152'h123);
        hold=1; raddr=0; tick(); check(152'h123);
        hold=0; tri_en=1; wen=1; data=152'hbbb; tick(); check({8'h91,144'h77});
        wen=0; raddr=31; tick(); check(152'h123);
        $finish;
      end
    VERILOG
  end

  it 'registers only selected trap-stack nibbles and applies a reset release during high clock' do
    compare_sram('bw_r_rf32x80', <<~VERILOG, extra: ['design/sys/iop/common/rtl/swrvr_dlib.v'])
      reg clk=0, ren=0, wen=0, reset_l=0, hold=0;
      reg [4:0] raddr=31, waddr=31;
      reg [19:0] nibbles=20'hfffff;
      reg [79:0] data=0;
      wire [79:0] q;
      bw_r_rf32x80 dut(.rclk(clk), .se(1'b0), .si(1'b0), .sehold(hold), .reset_l(reset_l),
        .rst_tri_en(1'b0), .rd_en(ren), .wr_en(wen), .rd_adr(raddr), .wr_adr(waddr),
        .nib_wr_en(nibbles), .din(data), .dout(q));
      task tick; begin #5 clk=1; #5 clk=0; #5; end endtask
      task check(input [79:0] expected); begin
        if (q !== expected) $fatal(1, "trap stack %h expected %h", q, expected);
        $display("sample %h", q);
      end endtask
      initial begin
        tick(); reset_l=1;
        wen=1; data=80'h8123; tick();
        nibbles=20'h80001; data=~80'b0; tick();
        wen=0; ren=1; tick(); check(80'hf000_0000_0000_0000_812f);
        reset_l=0; #1 check(0);
        ren=0; wen=1; waddr=0; nibbles=20'hfffff; data=80'hcdef;
        #5 clk=1; #5 waddr=31; data=0; #2 reset_l=1; #5 clk=0;
        wen=0; ren=1; raddr=0; tick(); check(80'hcdef);
        hold=1; raddr=31; tick(); check(80'hcdef);
        hold=0; tick(); check(80'hf000_0000_0000_0000_812f);
        $finish;
      end
    VERILOG
  end

  it 'preserves both 39-bit floating point lanes, scan hold and the registered output' do
    compare_sram('bw_r_frf', <<~VERILOG)
      reg clk=0, ren=0, tri_en=0, hold=0;
      reg [1:0] wen=0;
      reg [6:0] addr=0;
      reg [77:0] din=0;
      wire [77:0] q;
      bw_r_frf dut(.rclk(clk), .si(1'b0), .se(1'b0), .sehold(hold), .rst_tri_en(tri_en),
                   .ctl_frf_wen(wen), .ctl_frf_ren(ren), .dp_frf_data(din), .ctl_frf_addr(addr),
                   .frf_dp_data(q));
      task tick; begin #5 clk=1; #5 clk=0; #5; end endtask
      task check(input [77:0] expected); begin
        if (q !== expected) $fatal(1, "FRF %h expected %h", q, expected);
        $display("sample %h", q);
      end endtask
      initial begin
        tick();
        addr=127; wen=3; din={39'h42_12345678,39'h71_11223344}; tick();
        addr=0; din=78'h1234; tick();
        addr=127; ren=1; wen=0; tick(); check(0);
        addr=0; tick(); check({39'h42_12345678,39'h71_11223344});
        addr=127; wen=2; ren=0; din={39'h77_98765432,39'h56}; tick(); check(78'h1234);
        ren=1; wen=0; tick();
        addr=0; hold=1; tick(); check({39'h77_98765432,39'h71_11223344});
        hold=0; tick(); check({39'h77_98765432,39'h71_11223344});
        tick(); check(78'h1234);
        $finish;
      end
    VERILOG
  end

  it 'applies the 20 byte and four interleaved word enables of the 16x160 CPU and FPU queues' do
    compare_sram('bw_r_rf16x160', <<~VERILOG)
      reg rclk=0, wclk=0, reset_l=1, ren=0, wen=0, hold=0, tri_en=0;
      reg [3:0] raddr=0, waddr=0, words=15;
      reg [19:0] bytes=20'hfffff;
      reg [159:0] din=0;
      wire [159:0] q;
      bw_r_rf16x160 dut(.rd_clk(rclk), .wr_clk(wclk), .din(din), .dout(q),
        .rd_adr(raddr), .wr_adr(waddr), .read_en(ren), .wr_en(wen),
        .word_wen(words), .byte_wen(bytes), .se(1'b0), .si_r(1'b0), .si_w(1'b0),
        .reset_l(reset_l), .rst_tri_en(tri_en), .sehold(hold));
      task step(input rd, input wr); begin
        #5 rclk=rd; wclk=wr; #5 rclk=0; wclk=0; #5;
      end endtask
      task check(input [159:0] expected); begin
        if (q !== expected) $fatal(1, "16x160 %h expected %h", q, expected);
        $display("sample %h",q);
      end endtask
      initial begin
        #1 reset_l=0; step(1,1); check(0); reset_l=1;
        wen=1; waddr=0; din=160'ha581; step(0,1);
        waddr=15; din=0; step(0,1);
        ren=1; raddr=0; words=5; bytes=20'h80001; din=~160'b0; step(1,1); check(160'ha581);
        wen=0; raddr=15; step(1,1); check({8'h55,144'h0,8'h55});
        hold=1; raddr=0; step(1,0); check({8'h55,144'h0,8'h55});
        hold=0; tri_en=1; din=0; wen=1; step(1,1); check(160'ha581);
        tri_en=0; wen=0; raddr=15; step(1,1); check({8'h55,144'h0,8'h55});
        ren=0; raddr=0; step(1,1); check({8'h55,144'h0,8'h55});
        $finish;
      end
    VERILOG
  end
end
