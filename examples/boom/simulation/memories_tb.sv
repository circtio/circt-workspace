// Exercise the two clocked port conventions and sub-word writes.
module memories_tb;
  reg clock = 0, read_en = 0, write_en = 1, enable = 1;
  reg [3:0] mask = 15;
  reg [51:0] wdata = 0;
  reg [79:0] tag = 0;
  wire [51:0] rdata;
  wire [79:0] rtag;
  table_1_ext separate(7'd44, read_en, clock, rdata, 7'd44, write_en, clock, wdata, mask);
  tag_array_0_ext combined(6'd14, enable, clock, write_en, tag, rtag, mask);
  task tick;
    begin
      #1; clock = 1; #1; clock = 0;
    end
  endtask
  initial begin
    tick();
    wdata = '1;
    tag = '1;
    mask = 4'b1010;
    read_en = 1;
    tick();
    if (rdata !== 0) $fatal(1, "Expected the old word on a simultaneous read");
    write_en = 0;
    tick();
    if (rdata !== {13'h1fff, 13'h0, 13'h1fff, 13'h0}) $fatal(1, "Incorrect masked table data");
    if (rtag !== 80'hfffff00000fffff00000) $fatal(1, "Incorrect masked tag");
    read_en = 0;
    enable = 0;
    write_en = 1;
    mask = 15;
    tick();
    if (rdata !== {13'h1fff, 13'h0, 13'h1fff, 13'h0}) $fatal(1, "Disabled read did not hold");
    enable = 1;
    write_en = 0;
    tick();
    if (rtag !== 80'hfffff00000fffff00000) $fatal(1, "Disabled write modified tags");
    $display("Checked BOOM SRAM latency, holds and masks");
    $finish;
  end
endmodule
