// Synchronous tag store shared by the instruction and data directories.
// Both outputs sample the old contents and hold while enable is low.
// l1idir splits the port addresses by way. l1ddir initializes even/odd pairs.
module cachedir(
  input clock, input enable,
  input wren_a, input [7:0] address_a, input [28:0] data_a, output reg [28:0] q_a,
  input wren_b, input [7:0] address_b, input [28:0] data_b, output reg [28:0] q_b
);
  reg [28:0] tags [0:255];
  always @(posedge clock) begin
    if (enable) begin
      q_a <= tags[address_a];
      q_b <= tags[address_b];
      if (wren_a) tags[address_a] <= data_a;
      if (wren_b) tags[address_b] <= data_b;
    end
  end
`ifdef VERILATOR
  always @(posedge clock)
    if (enable && wren_a && wren_b && address_a == address_b && data_a != data_b)
      $fatal(1, "W1 tag RAM conflicting writes");
`endif
endmodule
