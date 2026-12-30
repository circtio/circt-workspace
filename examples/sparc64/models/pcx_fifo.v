// The W1 bridge grants PCX requests before the consumer can stall the
// producer. Match the documented 32-word first-word-fall-through queue
// (os2wb/os2wb_dual.v). Each entry includes the six request metadata bits.
module pcx_fifo(aclr, clock, data, rdreq, wrreq, empty, q);
  input aclr, clock, rdreq, wrreq;
  input [129:0] data;
  output empty;
  output [129:0] q;

  reg [129:0] words [0:31];
  reg [4:0] rd_ptr, wr_ptr;
  reg [5:0] count;
  wire pop = rdreq && !empty;
  wire push = wrreq && (pop || count < 6'd32);

  assign empty = count == 0;
  assign q = empty ? 130'd0 : words[rd_ptr];

  always @(posedge clock) begin
    if (!aclr && push) words[wr_ptr] <= data;
  end

  always @(posedge clock or posedge aclr) begin
    if (aclr) begin
      rd_ptr <= 5'd0;
      wr_ptr <= 5'd0;
      count <= 6'd0;
    end else begin
      if (pop) rd_ptr <= rd_ptr + 5'd1;
      if (push) wr_ptr <= wr_ptr + 5'd1;
      if (push && !pop) count <= count + 6'd1;
      if (!push && pop) count <= count - 6'd1;
    end
  end

  // The peripheral has no full signal. Treat an unaccepted request as
  // a protocol violation in the independent reference simulation.
`ifdef VERILATOR
  always @(posedge clock)
    if (!aclr && wrreq && !push) $fatal(1, "W1 PCX FIFO overflow");
`endif
endmodule
