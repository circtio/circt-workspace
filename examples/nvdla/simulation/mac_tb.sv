// Compare the generated unit with the upstream INT8 lane on every edge.
// Include bubbles because the output data flops only update on valid slots.
module mac_tb;
  reg clk = 0;
  reg [63:0] data, weight;
  reg [7:0] dn, wn, dv, wv;
  wire [18:0] golden, actual;
  wire golden_valid, actual_valid;

  GoldenMac ref_mac(clk, 1'b0, 1'b1, 1'b0, 1'b1, data, dn, dv,
                    weight, wn, wv, golden, golden_valid);
  NV_NVDLA_CMAC_CORE_mac mac(
    .nvdla_core_clk(clk), .nvdla_wg_clk(1'b0), .nvdla_core_rstn(1'b1),
    .cfg_is_wg(1'b0), .cfg_reg_en(1'b1),
    .dat_actv_data(data), .dat_actv_nz(dn), .dat_actv_pvld(dv),
    .wt_actv_data(weight), .wt_actv_nz(wn), .wt_actv_pvld(wv),
    .mac_out_data(actual), .mac_out_pvld(actual_valid));

  integer t, count;
  initial begin
    count = 0;
    for (t = 0; t < 69634; t = t + 1) begin
      // Every pair of signed bytes, then independent per-lane masks.
      if (t < 65536) begin
        data = {8{t[7:0]}};
        weight = {8{t[15:8]}};
        dn = '1;
        wn = '1;
        dv = '1;
        wv = '1;
      end else if (t < 69632) begin
        data = {$random, $random};
        weight = {$random, $random};
        {dn, wn, dv, wv} = $random;
      end else begin
        dv = '0;
        wv = '0;
      end
      #1 clk = 1;
      #1;
      if (t >= 2) begin
        if (actual_valid !== golden_valid || (golden_valid && actual !== golden))
          $fatal(1, "cycle %0d expected %b %h got %b %h", t, golden_valid, golden, actual_valid, actual);
        if (actual_valid) count = count + 1;
      end
      clk = 0;
    end
    if (count < 65536) $fatal(1, "missing products");
    $display("CMAC matched 69632 pipeline slots, %0d valid", count);
    $finish;
  end
endmodule
