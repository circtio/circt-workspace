// Exercise the real JBI serial interface, CTU divider and HSTL pin cells.
// Scan control is inactive. Only the clock and MOSI pads transmit.
module SerialPin(input clk, input rst_n, input arst_n, input en, input data,
                 input from_board, output rcv, output driven);
`ifdef STAGED
  wire pad_oe, pad_out;
  assign driven = pad_out & pad_oe;
`else
  tri pad;
  assign pad = en ? 1'bz : from_board;
  assign driven = pad;
`endif
  bw_io_hstl_pad p(.clk(clk), .reset_l(rst_n), .por_l(arst_n), .oe(en), .data(data),
`ifdef STAGED
    .pad_in(from_board), .pad_oe(pad_oe), .pad_out(pad_out),
`else
    .pad(pad),
`endif
    .vref(1'b0), .vddo(1'b1), .to_core(rcv), .obsel(2'b00), .ckd(1'b0),
    .clock_dr(1'b0), .update_dr(1'b0), .shift_dr(1'b0), .rst_io_l(arst_n), .hiz_l(1'b1),
    .rst_val_dn(1'b0), .rst_val_up(1'b0), .bsr_si(1'b0), .mode_ctl(1'b0),
    .sel_bypass(1'b0), .si(1'b0), .se(1'b0));
endmodule

module SerialBridge(input clk, input arst_n, input rst_n, input req, input is_read,
                    input [1:0] size, input [27:0] addr, input [63:0] wdata,
                    input miso, output clk_pin, output out_pin,
                    output busy, output expired, output parity, output valid, output [63:0] rdata);
  wire ctr, mosi, sck, in_data;
  ctu_clsp_clkgn_ssiclk divider(.jbus_clk(clk), .io_pwron_rst_l(arst_n),
    .ssiclk_enable(1'b1), .ctu_jbi_ssiclk(ctr));
  jbi_ssi_sif sif(.clk(clk), .rst_l(rst_n), .arst_l(arst_n), .ctu_jbi_ssiclk(ctr),
    .ucbif_sif_timeval(24'd1500), .ucbif_sif_timeout_accpt(1'b0), .ucbif_sif_vld(req),
    .ucbif_sif_rw(is_read), .ucbif_sif_size(size), .ucbif_sif_addr(addr),
    .ucbif_sif_wdata(wdata), .ucbif_sif_rdata_accpt(1'b1), .io_jbi_ssi_miso(in_data),
    .sif_ucbif_timeout(expired), .sif_ucbif_par_err(parity), .sif_ucbif_busy(busy),
    .sif_ucbif_rdata(rdata), .sif_ucbif_rdata_vld(valid),
    .jbi_io_ssi_mosi(mosi), .jbi_io_ssi_sck(sck));

  SerialPin p0(clk, rst_n, arst_n, 1'b1, mosi, 1'b0, , out_pin);
  SerialPin p1(clk, rst_n, arst_n, 1'b1, sck, 1'b0, , clk_pin);
  SerialPin p2(clk, rst_n, arst_n, 1'b0, 1'b0, miso, in_data, );
endmodule
