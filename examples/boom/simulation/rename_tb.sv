// Compare all outputs on both sides of every active edge. The reference
// contains the original three Chipyard modules, under separate names.
module rename_tb;
  reg clock = 0, reset = 1, branch = 0, flush = 0, recover = 0;
  reg request = 0, release_valid = 0;
  reg [7:0] resolved = 0, keep = 0;
  reg [2:0] bad_tag = 0, writeback = 0;
  reg [5:0] released = 0, src1 = 0, src2 = 0, wb0 = 0, wb1 = 0, wb2 = 0;
  wire [2:0] expected_tag, tag;
  wire [7:0] expected_mask, mask;
  wire [5:0] expected_dest, dest;
  wire expected_full, expected_available, expected_busy1, expected_busy2;
  wire full, available, busy1, busy2;

  GoldenBoomRename original(
    clock, reset, branch, flush, resolved, keep, recover, bad_tag,
    request, release_valid, released, src1, src2, wb0, wb1, wb2, writeback,
    expected_tag, expected_mask, expected_full, expected_available, expected_dest,
    expected_busy1, expected_busy2
  );
  BoomRename exported(.*);

  wire [20:0] expected = {expected_tag, expected_mask, expected_full, expected_available,
                          expected_available ? expected_dest : 6'b0, expected_busy1, expected_busy2};
  wire [20:0] actual = {tag, mask, full, available, available ? dest : 6'b0, busy1, busy2};
  integer i, seed = 742;
  task compare_outputs;
    if ((^expected === 1'bx) || actual !== expected)
      $fatal(1, "BOOM mismatch at cycle %0d clock %b, expected %h got %h", i, clock, expected, actual);
  endtask

  initial begin
    #1; clock = 1; #1; clock = 0; reset = 0;
    // Initialize all eight allocation checkpoints before using rollback.
    branch = 1;
    for (i = 0; i < 8; i = i + 1) begin
      #1; clock = 1; #1; clock = 0;
    end
    for (i = 0; i < 8192; i = i + 1) begin
      {src1, src2, wb0, wb1, wb2} = $random(seed);
      {branch, request, release_valid, released, writeback, bad_tag, keep} = $random(seed);
      recover = (i % 19 == 0);
      flush = (i % 173 == 0);
      resolved = (i % 3 == 0) ? (8'b1 << bad_tag) : 0;
      #1; compare_outputs();
      clock = 1;
      #1; compare_outputs();
      clock = 0;
    end
    $display("Matched 8192 BOOM branch and rename cycles");
    $finish;
  end
endmodule
