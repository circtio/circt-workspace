// SPDX-License-Identifier: MIT
// MR0A16A's single-port synchronous FPGA memory, initialized to AGC +0
// with the physical parity bit set, as in the upstream simulation model.
module core_memory(input wire [10:0] address, input wire clk,
                   input wire [15:0] data, input wire wren, output reg [15:0] q);
  reg [15:0] memory[0:2047];
  integer i;
  initial for (i=0; i<2048; i=i+1) memory[i] = 16'o40000;
  always @(posedge clk) begin
    if (wren) memory[address] <= data;
    q <= memory[address];
  end
endmodule
