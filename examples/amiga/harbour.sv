// SPDX-License-Identifier: MIT
// Old data on a same-address read/write, registered read address.
module denise_colortable_ram_mf(input wire clock, enable, wren,
    input wire [3:0] byteena_a, input wire [7:0] rdaddress, wraddress,
    input wire [31:0] data, output reg [31:0] q);
  reg [31:0] table_mem[0:255];
  always @(posedge clock) if (enable) begin
    q <= table_mem[rdaddress];
    for (integer i=0; i<4; i=i+1)
      if (wren && byteena_a[i]) table_mem[wraddress][8*i+:8] <= data[8*i+:8];
  end
endmodule

module Harbour(
    input wire clk, reset, input wire [15:0] controls, ram_in,
    output wire [23:1] ram_addr, cpu_addr, output wire [15:0] ram_out, cpu_out,
    output wire we_n, bhe_n, ble_n, as_n, ack_n, rw, rst_n,
    output wire [8:0] xpos, output wire [10:0] ypos,
    output wire [23:0] rgb, output wire sample, dma, cop);
  wire c1, c3, cck, en, nen, reset_out;
  wire [9:0] eclk;
  wire [2:0] ipl, fc;
  wire [15:0] cpu_in;
  wire uds_n, lds_n;

  amiga_clk divider(.clk_28(clk), .clk7_en(en), .clk7n_en(nen), .c1, .c3, .cck,
                    .eclk, .reset_n(!reset));
  fx68k cpu(.clk, .enPhi1(en), .enPhi2(nen), .extReset(!rst_n), .pwrUp(!rst_n),
    .oRESETn(reset_out), .HALTn(1'b1), .eRWn(rw), .ASn(as_n), .LDSn(lds_n),
    .UDSn(uds_n), .DTACKn(ack_n), .FC0(fc[0]), .FC1(fc[1]), .FC2(fc[2]),
    .VPAn(~&fc), .BERRn(1'b1), .BRn(1'b1), .BGACKn(1'b1),
    .IPL0n(ipl[0]), .IPL1n(ipl[1]), .IPL2n(ipl[2]),
    .iEdb(cpu_in), .oEdb(cpu_out), .eab(cpu_addr));

  minimig amiga(.clk, .clk7_en(en), .clk7n_en(nen), .c1, .c3, .cck, .eclk,
    .rst_ext(reset), ._cpu_reset(rst_n), ._cpu_reset_in(reset_out),
    .cpu_address(cpu_addr), .cpu_data(cpu_in), .cpudata_in(cpu_out),
    ._cpu_ipl(ipl), ._cpu_as(as_n), ._cpu_uds(uds_n), ._cpu_lds(lds_n),
    .cpu_r_w(rw), ._cpu_dtack(ack_n), .cpu_long(1'b0),
    .nmi_addr(0), .cart_ar(0), .ar_fetch(0),
    .ram_address(ram_addr), .ram_data(ram_out), .ramdata_in(ram_in),
    ._ram_bhe(bhe_n), ._ram_ble(ble_n), ._ram_we(we_n), .chip48(0),
    ._joy1(controls), ._joy2(controls), ._joy3('1), ._joy4('1), .joya1(0), .joya2(0),
    .rxd(1), .cts(1), .cd(1), .dsr(1), .ri(1), .USER_IN('1),
    .mouse_btn(0), .kms_level(0), .kbd_mouse_type(0), .kbd_mouse_data(0),
    .IO_UIO(0), .IO_FPGA(0), .IO_DIN(0), .IO_STROBE(0), .rtc(0),
    .ide_ext_irq(0), .akiko_irq(0), .a2065_ena(0), .toccata_ena(0),
    .red(rgb[23:16]), .green(rgb[15:8]), .blue(rgb[7:0]));
  assign sample = en;
  assign xpos = amiga.AGNUS1.hpos;
  assign ypos = amiga.AGNUS1.vpos;
  assign dma = amiga.dbr;
  assign cop = amiga.AGNUS1.ack_cop;
endmodule
