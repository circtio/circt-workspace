// Functional clocks only. Drive inputs while the clock gate is transparent.
module picker_tb;
  reg clk = 0, clear = 0;
  reg [3:0] ready, speculative, valid, accepted;
  reg power_save;
  wire [3:0] reference_pick, ruby_pick;
  wire ref_so, ruby_so;
  pku_pck_ctl sun(power_save, accepted, ready, speculative, valid,
                  1'b0, clk, 1'b0, clear, 1'b0, 1'b0, reference_pick, ref_so);
  ruby_picker rtl(power_save, accepted, ready, speculative, valid,
                  1'b0, clk, 1'b0, clear, 1'b0, 1'b0, ruby_pick, ruby_so);
  integer i;
  task check;
    begin
      if ((^reference_pick === 1'bx) || reference_pick !== ruby_pick ||
          sun.lru_out !== rtl.state || ref_so !== ruby_so)
        $fatal(1, "T2 selection mismatch at vector %0d: %x/%x, state %x/%x",
               i, reference_pick, ruby_pick, sun.lru_out, rtl.state);
    end
  endtask

  initial begin
    accepted = 0;
    #1 clear = 1;
    #2 clear = 0;
    for (i = 0; i < 8192; i = i + 1) begin
      {power_save, valid, speculative, ready} = i[12:0];
      #2 check();
      accepted = (i % 5 == 0) ? 0 : reference_pick;
      #2 clk = 1;
      #2 check();
      clk = 0;
      #1;
    end
    $display("Matched 8192 T2 picker transactions");
    $finish;
  end
endmodule
