# frozen_string_literal: true

require 'spec_helper'
require_relative 'parity'

RSpec.describe 'OpenSPARC T1 L2 buffer arrays', timeout: 120 do
  include SparcT1::ProcessorParity

  it 'preserves paired directory lookup, eight invalidation groups, parity and warm reset' do
    compare_sram('dcm_panel', <<~VERILOG, source_file: 'bw_r_dcm')
      reg clk=0, reset_l=1, warm=0, wen=0, ren=0, cam=0, tri_en=0;
      reg [5:0] row=0;
      reg [32:0] data;
      reg [7:0] mask=0;
      wire [31:0] hit, q;
      dcm_panel dut(.rclk(clk), .se(1'b0), .si(1'b0), .sehold(1'b0), .rst_l(reset_l),
        .rd_en(ren), .wr_en(wen), .cam_en(cam), .wr_data(data), .rw_addr(row),
        .inv_mask(mask), .rst_warm(warm), .rst_tri_en(tri_en), .rd_data(q), .lkup_hit(hit));
      integer i;
      task tick; begin #5 clk=1; #5 clk=0; #5; end endtask
      task check(input [31:0] expected); begin
        tick();
        if (hit !== expected) $fatal(1,"L2 directory %h expected %h",hit,expected);
        $display("sample %h",hit);
      end endtask
      initial begin
        #1 reset_l=0; data=0; tick(); tick(); reset_l=1;
        wen=1; data={30'h21234567,3'b011};
        for(i=0;i<8;i=i+1) begin row=i*8; tick(); end
        row=63; tick();
        wen=0; ren=1; tick(); tick();
        if (q !== {30'h21234567,2'b11}) $fatal(1,"L2 tag+parity+valid");
        $display("sample %h",q);
        ren=0; cam=1; check(32'h11111111);
        data[2]=1; check(32'h80000000);
        data[2]=0; check(32'h11111111);
        mask=8'h81; tick(); tick(); mask=0; check(32'h01111110);
        cam=0; ren=1; row=0; tick();
        if (q !== {30'h21234567,2'b10}) $fatal(1,"invalidated readback");
        $display("sample %h",q);
        // Overwrite a valid row in ph2. The next legal CAM sees its new
        // address even though the valid bit and the query remain stable.
        ren=0; wen=1; row=8; data={30'h12345678,3'b011}; tick();
        wen=0; cam=1; check(32'h10);
        data={30'h21234567,3'b011}; check(32'h01111100);
        warm=1; tick(); tick(); warm=0; check(0);
        $finish;
      end
    VERILOG
  end

  it 'uses one-hot 16x128 addresses, preserves previous reads and blocks writes during scan' do
    compare_sram('bw_r_rf16x128d', <<~VERILOG)
      reg clk=0, reset_l=1, wen=0, ren=0, tri_en=0, hold=0;
      reg [15:0] write_lines=0, read_lines=0;
      reg [127:0] data=0;
      wire [127:0] q;
      bw_r_rf16x128d dut(.rclk(clk), .se(1'b0), .si(1'b0), .sehold(hold), .reset_l(reset_l),
        .wr_wl(write_lines), .rd_wl(read_lines), .wr_en(wen), .read_en(ren),
        .rst_tri_en(tri_en), .din(data), .dout(q));
      integer i;
      task tick; begin #5 clk=1; #5 clk=0; #5; end endtask
      task check(input [127:0] expected); begin
        if (q !== expected) $fatal(1,"16x128 %h expected %h",q,expected);
        $display("sample %h",q);
      end endtask
      initial begin
        #1 reset_l=0; tick(); check(0); reset_l=1;
        wen=1;
        for (i=0; i<16; i=i+1) begin
          write_lines=1 << i;
          data=128'h9000000000000000_0000000000000050+i;
          tick();
        end
        ren=1; wen=0;
        for (i=15; i>=0; i=i-1) begin
          read_lines=1 << i; tick(); check(128'h9000000000000000_0000000000000050+i);
        end
        read_lines=16'h8000; hold=1; tick(); check(128'h9000000000000000_0000000000000050);
        hold=0; ren=0; tick(); check(128'h9000000000000000_0000000000000050);
        tri_en=1; ren=1; wen=1; data=0; tick(); check(~128'h0);
        tri_en=0; wen=0; tick(); check(128'h9000000000000000_000000000000005f);
        $finish;
      end
    VERILOG
  end

  %w[bw_r_cm16x40 bw_r_cm16x40b].each do |cell|
    it "checks #{cell} lookup phase, independent tag and index hits, and all write lines" do
      compare_sram(cell, <<~VERILOG)
        reg clk=0, reset_l=1, wen=0, ren=0, lookup=0, tri_en=0, hold=0;
        reg [15:0] write_lines=0, read_lines=0;
        reg [39:0] data=0;
        reg [31:0] key=0;
        wire [39:0] q;
        wire [15:0] hit, idx;
        #{cell} dut(.rclk(clk), .se(1'b0), .si(1'b0), .sehold(hold), .rst_l(reset_l),
          .adr_w(write_lines), .adr_r(read_lines), .write_en(wen), .read_en(ren), .lookup_en(lookup),
          .rst_tri_en(tri_en), .din(data), .dout(q), .key(key), .match(hit), .match_idx(idx));
        integer i;
        task tick; begin #5 clk=1; #5 clk=0; #5; end endtask
        task check(input [15:0] full, input [15:0] index_only); begin
          if (hit !== full || idx !== index_only) $fatal(1,"CAM %h/%h expected %h/%h",hit,idx,full,index_only);
          $display("sample %h %h %h",hit,idx,q);
        end endtask
        initial begin
          #1 reset_l=0; tick(); tick(); check(0,0); reset_l=1;
          wen=1;
          for (i=0; i<16; i=i+1) begin
            write_lines=1 << i;
            data=40'ha0_00000081+(i << 8);
            if (i==15) data=40'hbc_00000181;
            tick();
          end
          wen=0; ren=1; lookup=1; key=32'ha0000001; read_lines=2;
          tick(); check(#{cell.end_with?('b') ? "16'h0,16'h0" : "16'h2,16'h8002"});
          if (q !== 40'ha0_00000181) $fatal(1,"CAM read");
          tick(); check(16'h2,16'h8002);
          read_lines=16'h8000; key=32'hbc000001;
          tick(); tick(); check(16'h8000,16'h8002);
          if (q !== 40'hbc_00000181) $fatal(1,"CAM top row");
          ren=0; lookup=0; tick(); tick(); check(0,0);
          ren=1; tri_en=1; tick();
          if (q !== 40'hff_ffffffff) $fatal(1,"scan data");
          tri_en=0; read_lines=16'h0001; tick(); check(0,0);
          if (q !== 40'ha0_00000081) $fatal(1,"CAM bottom row");
          $finish;
        end
      VERILOG
    end
  end
end
