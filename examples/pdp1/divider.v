// SPDX-License-Identifier: MIT
// Portable unsigned datapath for the optional Intel FPGA divider.
module pdp1_cpu_alu_div(input wire in_clock, input wire [33:0] numer,
                        input wire [16:0] denom, output reg [33:0] quotient,
                        output reg [16:0] remain);
  always @(posedge in_clock) begin
    quotient <= denom == 0 ? 34'b0 : numer / {17'b0,denom};
    remain <= denom == 0 ? 17'b0 : numer % {17'b0,denom};
  end
endmodule
