// The two-bit increment is a pair of lane valids, not a binary integer.
module tags_tb;
  reg [6:0] a, b;
  reg [1:0] valid;
  wire [6:0] expected0, expected1, actual0, actual1;
  wire newer_or_equal, actual_newer;
  iuq_cpl_ctrl_inc #(.SIZE(7), .WRAP(31)) first(valid, a, expected0);
  iuq_cpl_ctrl_inc #(.SIZE(7), .WRAP(31)) second(valid, b, expected1);
  tri_agecmp #(.SIZE(7)) reference(a, b, newer_or_equal);
  A2oTags rtl(a, b, valid, actual0, actual1, actual_newer);

  integer i;
  initial begin
    for (i = 0; i < 65536; i = i + 1) begin
      {a, b, valid} = i[15:0];
      #1;
      if ((^{expected0, expected1, newer_or_equal} === 1'bx) ||
          {actual0, actual1, actual_newer} !== {expected0, expected1, newer_or_equal})
        $fatal(1, "Wrong tag update at %x %x %b", a, b, valid);
    end
    $display("Matched 65536 A2O tag vectors");
    $finish;
  end
endmodule
