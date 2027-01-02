// SPDX-License-Identifier: GPL-3.0-or-later
// Word-oriented simulation implementation of JT51's jt51_sh delay.
module jt51_sh #(parameter width=5, stages=32, rstval=1'b0) (
    input rst, clk, cen,
    input [width-1:0] din,
    output [width-1:0] drop
);
    // The board changes reset on a disabled clock. Latch its output
    // mask there so the operator logic only needs settling on edges.
    // Reset does not clear storage. Enabled clocks still shift data in.
    reg reset_mask;
    always @(posedge clk) reset_mask <= rst;
    wire [width-1:0] delayed;
    assign drop = reset_mask ? {width{rstval[0]}} : delayed;

    generate
        if (stages * width <= 64) begin: short_delay
            reg [stages*width-1:0] data;
            always @(posedge clk) if (cen)
                data <= {data[(stages-1)*width-1:0], din};
            assign delayed = data[stages*width-1 -: width];
        end else begin: long_delay
            // The oldest word is also the next write location.
            reg [width-1:0] data[0:stages-1];
            reg [$clog2(stages)-1:0] index = 0;
            always @(posedge clk) if (cen) begin
                data[index] <= din;
                index <= index == $clog2(stages)'(stages-1) ? 0 : index + 1'b1;
            end
            assign delayed = data[index];
        end
    endgenerate
endmodule
