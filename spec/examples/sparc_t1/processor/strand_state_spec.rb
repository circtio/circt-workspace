# frozen_string_literal: true

require 'spec_helper'
require_relative 'parity'

RSpec.describe 'OpenSPARC T1 strand-local storage', timeout: 120 do
  include SparcT1::ProcessorParity

  def compare_irf(stimulus)
    compare_sram('bw_r_irf', <<~VERILOG)
      reg clk=0, ren=0, wen=0, swap=0;
      reg [1:0] tid=0;
      reg [4:0] pair=0, rs1=0;
      reg [71:0] data=0;
      reg [2:0] from=0, destination=0;
      wire [71:0] a_l,b_l,c_l;
      wire [31:0] h_l;
      bw_r_irf dut(
        .rclk(clk), .reset_l(1'b1), .si(1'b0), .se(1'b0), .sehold(1'b0), .rst_tri_en(1'b0),
        .ifu_exu_tid_s2(tid), .ifu_exu_rs1_s(rs1), .ifu_exu_rs2_s(pair+5'd1), .ifu_exu_rs3_s(pair),
        .ifu_exu_ren1_s(ren), .ifu_exu_ren2_s(ren), .ifu_exu_ren3_s(ren),
        .ecl_irf_wen_w(wen), .ecl_irf_wen_w2(wen), .ecl_irf_rd_m(pair), .ecl_irf_rd_g(pair+5'd1),
        .byp_irf_rd_data_w(data), .byp_irf_rd_data_w2(~data), .ecl_irf_tid_m(tid), .ecl_irf_tid_g(tid),
        .rml_irf_old_lo_cwp_e(from), .rml_irf_new_lo_cwp_e(destination),
        .rml_irf_old_e_cwp_e(from[2:1]), .rml_irf_new_e_cwp_e(destination[2:1]),
        .rml_irf_swap_even_e(swap), .rml_irf_swap_odd_e(swap), .rml_irf_swap_local_e(swap),
        .rml_irf_kill_restore_w(1'b0), .rml_irf_cwpswap_tid_e(tid),
        .rml_irf_old_agp(from[2:1]), .rml_irf_new_agp(destination[2:1]),
        .rml_irf_swap_global(swap), .rml_irf_global_tid(tid),
        .irf_byp_rs1_data_d_l(a_l), .irf_byp_rs2_data_d_l(b_l),
        .irf_byp_rs3_data_d_l(c_l), .irf_byp_rs3h_data_d_l(h_l));
      task tick; begin #5 clk=1; #5 clk=0; #5; end endtask
      task write_pair(input [4:0] address, input [71:0] value); begin
        pair=address; data=value; ren=0; wen=1; tick(); wen=0; tick();
      end endtask
      #{stimulus}
    VERILOG
  end

  it 'holds the falling-edge IRF sample through the consuming edge of the RED boot sethi/or pair' do
    compare_irf(<<~VERILOG)
      reg [71:0] rs1_e,rs2_e,rs3_e;
      reg [31:0] rs3h_e;
      always @(posedge clk) begin
        rs1_e <= ~a_l; rs2_e <= ~b_l; rs3_e <= ~c_l; rs3h_e <= ~h_l;
      end
      initial begin
        repeat(3) tick();
        // Power_On_Reset: sethi %hi(0x2dde30), %g1
        write_pair(1,72'h2ddc00);
        rs1=1; ren=1; tick();
        if (~a_l !== 72'h2ddc00) $fatal(1, "missing sethi result %h", ~a_l);
        // Late enables must not invalidate the low phase already sampled.
        wen=1;
        tick();
        if (rs1_e !== 72'h2ddc00 || rs2_e !== ~72'h2ddc00 || rs3_e !== 72'h2ddc00 ||
            rs3h_e !== 32'h2ddc00) $fatal(1,"late enable changed operands %h %h %h %h",rs1_e,rs2_e,rs3_e,rs3h_e);
        $display("sample jump %h",rs1_e[63:0] | 64'h230);
        $finish;
      end
    VERILOG
  end

  it 'preserves both integer write ports, g0, each strand and all four window banks during swaps' do
    compare_irf(<<~VERILOG)
      task check_pair(input [4:0] address, input [71:0] value); begin
        pair=address; ren=1; tick();
        if (~a_l !== 72'd0 || ~b_l !== ~value || ~c_l !== value || ~h_l !== ~value[31:0])
          $fatal(1,"strand %d pair %d expected %h got %h/%h",tid,pair,value,~c_l,~b_l);
        $display("sample %d %d %h %h %h",tid,pair,b_l,c_l,h_l);
      end endtask
      task exchange(input [2:0] old_index, input [2:0] next_index); begin
        from=old_index; destination=next_index;
        ren=0; swap=1; tick(); swap=0; tick(); tick();
      end endtask
      integer t,b;
      initial begin
        tick(); tick(); tick();
        for (t=0; t<4; t=t+1) begin
          tid=t;
          for (b=0; b<4; b=b+1)
            write_pair(b*8+6,72'hd2_0000000000000000+t*8+b);
        end
        for (t=0; t<4; t=t+1) begin
          tid=t; exchange(0,6);
          for (b=0; b<4; b=b+1)
            write_pair(b*8+6,72'h8c_abcdef7140809000+t*8+b);
        end
        for (t=3; t>=0; t=t-1) begin
          tid=t; exchange(6,0);
          for (b=0; b<4; b=b+1)
            check_pair(b*8+6,72'hd2_0000000000000000+t*8+b);
          exchange(0,6);
          for (b=0; b<4; b=b+1)
            check_pair(b*8+6,72'h8c_abcdef7140809000+t*8+b);
        end
        // The final pair commits at exactly the edge that saves window 6.
        pair=22; data=72'h91_00000000deadcafe; wen=1;
        from=6; destination=0; ren=0; swap=1; tick();
        wen=0; swap=0; tick(); tick();
        check_pair(22,72'hd2_0000000000000002);
        exchange(0,6);
        check_pair(22,72'h91_00000000deadcafe);
        $finish;
      end
    VERILOG
  end

  it 'searches all four eight-entry store queues with byte overlap, squash and multiple matches' do
    compare_sram('bw_r_scm', <<~VERILOG)
      reg clk=0, wen=0, ren=0, cam=0;
      reg [1:0] tid=0;
      reg [2:0] slot=0;
      reg [29:0] tag=0;
      reg [7:0] bytes=0, squash=0;
      wire [44:0] q;
      wire [7:0] full_hit,partial_hit;
      wire hit,multiple;
      wire [2:0] winner;
      bw_r_scm dut(.rclk(clk), .rst_tri_en(1'b0), .stb_cam_data(tag), .stb_alt_wr_data(30'd0),
        .stb_camwr_data({7'b0,bytes}), .stb_alt_wsel(1'b0), .stb_cam_vld(cam),
        .stb_cam_cm_tid(tid), .stb_cam_sqsh_msk(squash), .stb_cam_rw_ptr(slot),
        .stb_cam_wptr_vld(wen), .stb_cam_rptr_vld(ren), .stb_cam_rw_tid(tid),
        .stb_quad_ld_cam(1'b0), .stb_rdata_ramc(q), .stb_ld_full_raw(full_hit),
        .stb_ld_partial_raw(partial_hit), .stb_cam_hit_ptr(winner), .stb_cam_hit(hit),
        .stb_cam_mhit(multiple));
      task tick; begin #5 clk=1; #5 clk=0; #5; end endtask
      task check(input [7:0] expected_full, expected_partial, input many); begin
        tick();
        if (full_hit !== expected_full || partial_hit !== expected_partial || multiple !== many)
          $fatal(1, "store CAM %h %h %b", full_hit, partial_hit, multiple);
        $display("sample %h %h %h %b %b",full_hit,partial_hit,winner,hit,multiple);
      end endtask
      integer i;
      initial begin
        wen=1; bytes=8'h0f;
        for (i=0; i<32; i=i+1) begin
          tid=i/8; slot=i%8; tag=30'h30000000+i; tick();
        end
        wen=0; ren=1; tick();
        if (q !== {30'h3000001f,15'd15}) $fatal(1,"queue end");
        ren=0; cam=1; check(8'h80,0,0);
        tid=0; check(0,0,0); tid=3;
        bytes=8'hff; check(0,8'h80,0);
        squash=8'h80; check(0,0,0); squash=0;
        cam=0; wen=1; slot=3; tick(); wen=0; cam=1;
        check(8'h08,8'h80,1);
        squash=8'h80; check(8'h08,0,0);
        $finish;
      end
    VERILOG
  end
end
