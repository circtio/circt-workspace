# frozen_string_literal: true

require 'spec_helper'
require_relative 'parity'

RSpec.describe 'OpenSPARC T1 cache arrays', timeout: 120 do
  include SparcT1::ProcessorParity

  it 'reads both data-cache halves from four ways and keeps byte masks aligned with parity' do
    compare_sram('bw_r_dcd', <<~VERILOG, extra: ['design/sys/iop/sparc/lsu/rtl/lsu_dc_parity_gen.v'])
      reg clk=0, ren=0, wen=0, tri_en=0;
      reg [3:0] ways=1;
      reg [15:0] enables=16'hffff;
      reg [143:0] data;
      reg [7:0] address=8'hfe;
      wire [63:0] q;
      wire [7:0] parity_bits;
      wire bad_parity;
      bw_r_dcd dut(.rclk(clk), .se(1'b0), .si(1'b0), .sehold(1'b0), .arst_l(1'b1),
        .rst_tri_en(tri_en), .dcache_rd_addr_e(address), .dcache_alt_addr_e(8'd0), .dcache_rvld_e(ren),
        .dcache_wvld_e(wen), .dcache_wdata_e(data), .dcache_byte_wr_en_e(enables),
        .dcache_wr_rway_e(ways), .dcache_rsel_way_wb(ways), .dcache_alt_rsel_way_e(4'd0),
        .dcache_alt_mx_sel_e(1'b0), .dcache_alt_data_w0_m(64'd0), .dcache_arry_data_sel_m(1'b1),
        .efc_spc_fuse_clk1(1'b0), .fuse_dcd_wren(1'b0), .fuse_dcd_rid(3'd0),
        .fuse_dcd_repair_value(8'd0), .fuse_dcd_repair_en(2'd0),
        .dcache_rdata_wb(q), .dcache_rparity_wb(parity_bits), .dcache_rparity_err_wb(bad_parity));
      task tick; begin #5 clk=1; #5 clk=0; #5; end endtask
      task check(input [63:0] expected, input [7:0] par); begin
        tick(); tick();
        if (q !== expected || parity_bits !== par) $fatal(1, "data cache %h/%h expected %h/%h",q,parity_bits,expected,par);
        $display("sample %h %h %b", q, parity_bits, bad_parity);
      end endtask
      integer i;
      initial begin
        wen=1;
        for (i=0; i<4; i=i+1) begin
          ways=1 << i;
          data={64'h8000+i,64'h4000+i,16'ha581};
          tick();
        end
        wen=0; ren=1;
        for (i=0; i<4; i=i+1) begin
          ways=1 << i;
          address=8'hfe; check(64'h8000+i,8'ha5);
          address=8'hff; check(64'h4000+i,8'h81);
        end
        ren=0; wen=1; enables=16'h8001; data={128'hff00000000000000_00000000000000be,16'h0}; tick();
        ren=1; wen=0; check(64'h40be,8'h80);
        address=8'hfe; check(64'hff00000000008003,8'h25);
        $finish;
      end
    VERILOG
  end

  it 'stores and invalidates 64-entry TLB translations, including PID, context and asynchronous reset' do
    compare_sram('bw_r_tlb', <<~VERILOG)
      reg clk=0, wr=0, rd=0, cam=0, arst_l=1, soft_l=1, demap=0, tri_en=0;
      reg [5:0] slot=6'd63;
      reg [2:0] pid=3;
      reg [12:0] ctx=13'h127;
      reg [58:0] tag;
      reg [42:0] data;
      wire [58:0] qtag;
      wire [42:0] qdata;
      wire hit;
      bw_r_tlb dut(.rclk(clk), .arst_l(arst_l), .rst_soft_l(soft_l), .rst_tri_en(tri_en),
        .se(1'b0), .si(1'b0), .hold(1'b0), .adj(8'd0), .tlb_cam_vld(cam), .tlb_cam_key(41'd0),
        .tlb_cam_pid(pid), .tlb_demap_key(41'd0), .tlb_addr_mask_l(1'b1), .tlb_ctxt(ctx),
        .tlb_wr_vld(wr), .tlb_wr_tte_tag(tag), .tlb_wr_tte_data(data), .tlb_rd_tag_vld(rd),
        .tlb_rd_data_vld(rd), .tlb_rw_index(slot), .tlb_rw_index_vld(1'b1),
        .tlb_demap(demap), .tlb_demap_auto(1'b0), .tlb_demap_all(1'b0),
        .cache_ptag_w0(30'd0), .cache_ptag_w1(30'd0), .cache_ptag_w2(30'd0), .cache_ptag_w3(30'd0),
        .cache_set_vld(4'b0), .tlb_bypass_va(3'b0), .tlb_bypass(1'b0),
        .tlb_rd_tte_tag(qtag), .tlb_rd_tte_data(qdata), .tlb_cam_hit(hit));
      task tick; begin #5 clk=1; #5 clk=0; #5; end endtask
      task check(input expected); begin
        tick();
        if (hit !== expected) $fatal(1,"tlb hit %b expected %b",hit,expected);
        $display("sample %b",hit);
      end endtask
      initial begin
        #2 arst_l=0; tick(); arst_l=1;
        tag={pid,29'b0,1'b1,13'b0,ctx}; data=43'h4123456789a;
        wr=1; tick(); wr=0; rd=1; tick(); tick();
        if (qtag !== tag || qdata !== data) $fatal(1, "TLB readback %h/%h expected %h/%h",qtag,qdata,tag,data);
        $display("sample %h %h", qtag, qdata);
        rd=0; cam=1; check(1);
        // The chip8 TLB samples the CAM inhibit at *both* clock edges.
        // Pulsing it between edges must not change an observed hit.
        tri_en=1; #2 if (hit !== 1) $fatal(1,"low-phase bypassed mask %b",hit);
        clk=1; #2 if (hit !== 0) $fatal(1,"rising-edge mask %b",hit);
        tri_en=0; #2 if (hit !== 0) $fatal(1,"high-phase bypassed mask %b",hit);
        clk=0; #2 if (hit !== 1) $fatal(1,"falling-edge mask %b",hit);
        $display("sample mask %b",hit);
        pid=2; check(0); pid=3;
        ctx=13'h122; check(0); ctx=13'h127; check(1);
        cam=0; demap=1; tick(); demap=0; cam=1; check(0);
        slot=0; cam=0; wr=1; tick(); wr=0; cam=1; check(1);
        arst_l=0; #1 if (hit !== 0) $fatal(1,"asynchronous valid clear");
        arst_l=1; check(0);
        $finish;
      end
    VERILOG
  end

  it 'writes valid bits by way, decodes all four subindices and holds the sense result through low clock' do
    compare_sram('bw_r_rf16x32', <<~VERILOG)
      reg clk=0, reset_l=1, ren=0, wen=0, sel=1, din=0, tri_en=0;
      reg [6:0] raddr=124;
      reg [15:0] mask=0;
      wire [3:0] q;
      bw_r_rf16x32 dut(.rclk(clk), .se(1'b0), .si(1'b0), .reset_l(reset_l), .sehold(1'b0),
        .rst_tri_en(tri_en), .rd_adr1(raddr), .rd_adr2(7'd124), .rd_adr1_sel(sel),
        .rd_en(ren), .wr_adr(5'd31), .wr_en(wen), .bit_wen(mask), .din(din), .dout(q));
      task tick; begin #5 clk=1; #5 clk=0; #5; end endtask
      task check(input [3:0] expected); begin
        if (q !== expected) $fatal(1, "valid %h expected %h", q, expected);
        $display("sample %h", q);
      end endtask
      initial begin
        tick(); check(0);
        wen=1; mask=16'hffff; tick();
        mask=16'h8421; din=1; tick();
        wen=0; ren=1; tick(); check(1);
        raddr=125; tick(); check(2);
        raddr=126; tick(); check(4);
        raddr=127; tick(); check(8);
        sel=0; tick(); check(1);
        reset_l=0; #1 check(0);
        $finish;
      end
    VERILOG
  end

  it 'retains four independent 33-bit tag ways, the low-phase latch and write inhibition' do
    compare_sram('bw_r_idct', <<~VERILOG)
      reg clk=0, ren=0, wen=0, sel=1, tri_en=0;
      reg [3:0] ways=15;
      reg [32:0] tag=33'h1_12345670;
      wire [32:0] a,b,c,d;
      bw_r_idct dut(.rclk(clk), .se(1'b0), .si(1'b0), .reset_l(1'b1), .sehold(1'b0),
        .rst_tri_en(tri_en), .index0_x(7'h0), .index1_x(7'h7f), .index_sel_x(sel),
        .dec_wrway_x(ways), .rdreq_x(ren), .wrreq_x(wen), .adj(4'd0),
        .wrtag_w0_y(tag), .wrtag_w1_y(tag+33'd1), .wrtag_w2_y(tag+33'd2), .wrtag_w3_y(tag+33'd3),
        .rdtag_w0_y(a), .rdtag_w1_y(b), .rdtag_w2_y(c), .rdtag_w3_y(d));
      task tick; begin #5 clk=1; #5 clk=0; #5; end endtask
      task check; begin $display("sample %h", {a,b,c,d}); end endtask
      initial begin
        wen=1; tick();
        sel=0; tag=33'h20; tick();
        sel=1; wen=0; ren=1; tick(); check();
        if (a !== 33'h1_12345670 || d !== 33'h1_12345673) $fatal(1,"tag bank");
        wen=1; ren=0; ways=4'b0101; tick(); check();
        wen=0; ren=1; tick(); check();
        if (a !== 33'h20 || b !== 33'h1_12345671 || c !== 33'h22) $fatal(1,"partial write");
        ren=0; wen=1; ways=15; tri_en=1; tag=33'd1; tick();
        wen=0; ren=1; tri_en=0; tick(); check();
        sel=0; tick(); check();
        $finish;
      end
    VERILOG
  end

  it 'interleaves four instruction ways and four 34-bit words, including paired fetch and masked writes' do
    compare_sram('bw_r_icd', <<~VERILOG)
      reg clk=0, ren=0, wen=0, fill=1, bist=0, reset_l=1;
      reg [1:0] way=0;
      reg [3:0] mask=15;
      reg [9:0] index=10'h3fc;
      reg [135:0] data;
      wire [135:0] fetch, top_pair;
      bw_r_icd dut(.rclk(clk), .se(1'b0), .si(1'b0), .reset_l(reset_l), .sehold(1'b0),
        .rst_tri_en(1'b0), .fdp_icd_index_bf(index), .ifq_icd_index_bf(10'b0),
        .fcl_icd_index_sel_ifq_bf(1'b0), .ifq_icd_wrway_bf(way), .ifq_icd_worden_bf(mask),
        .ifq_icd_wrdata_i2(data), .fcl_icd_rdreq_bf(ren), .fcl_icd_wrreq_bf(wen), .bist_ic_data(8'h5a),
        .ifq_icd_data_sel_old_i2(1'b0), .ifq_icd_data_sel_fill_i2(fill), .ifq_icd_data_sel_bist_i2(bist),
        .fuse_icd_wren(1'b0), .fuse_icd_rid(4'b0), .fuse_icd_repair_value(8'b0),
        .fuse_icd_repair_en(2'b0), .efc_spc_fuse_clk1(1'b0),
        .icd_wsel_fetdata_s1(fetch), .icd_wsel_topdata_s1(top_pair));
      task tick; begin #5 clk=1; #5 clk=0; #5; end endtask
      integer i;
      initial begin
        reset_l=0; tick(); reset_l=1; wen=1;
        for (i=0; i<4; i=i+1) begin
          way=i;
          data={34'h310000000+i,34'h220000000+i,34'h130000000+i,34'h040000000+i};
          tick();
        end
        wen=0; ren=1; tick();
        for (i=1; i<=4; i=i+1) begin
          index=10'h3fc + (i % 4); tick();
          $display("sample %h %h", fetch, top_pair);
        end
        if (fetch[33:0] !== 34'h040000000 || fetch !== top_pair) $fatal(1, "way selection");
        ren=0; wen=1; fill=0; bist=1; mask=1; way=2; tick();
        ren=1; wen=0; tick(); tick();
        $display("sample %h %h", fetch, top_pair);
        if (fetch[101:68] !== {2'b10,{4{8'h5a}}} || fetch[33:0] !== 34'h310000000) $fatal(1,"BIST");
        $finish;
      end
    VERILOG
  end
end
