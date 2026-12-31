// The snapshot has the Chipyard memory port wrappers but omits the *_ext
// implementations. Model one clock of read latency. On a coincident read
// and write the old word is returned. A disabled read holds its output.
// The address widths, word widths and mask widths come from rtl/*.sv.
`define SEPARATE(NAME, A, D, MASK_PORT, LANES, ENABLE) \
module NAME(input [A-1:0] R0_addr, input R0_en, R0_clk, output reg [D-1:0] R0_data, \
            input [A-1:0] W0_addr, input W0_en, W0_clk, input [D-1:0] W0_data MASK_PORT); \
  localparam integer BITS = D / LANES; \
  reg [D-1:0] mem [0:(1<<A)-1]; \
  always @(posedge R0_clk) if (R0_en) R0_data <= mem[R0_addr]; \
  wire [D-1:0] bitmask; \
  for (genvar i = 0; i < LANES; i++) assign bitmask[i*BITS+:BITS] = {BITS{ENABLE}}; \
  always @(posedge W0_clk) if (W0_en) \
    mem[W0_addr] <= (W0_data & bitmask) | (mem[W0_addr] & ~bitmask); \
endmodule

`define COMBINED(NAME, A, D, MASK_PORT, LANES, ENABLE) \
module NAME(input [A-1:0] RW0_addr, input RW0_en, RW0_clk, RW0_wmode, \
            input [D-1:0] RW0_wdata, output reg [D-1:0] RW0_rdata MASK_PORT); \
  localparam integer BITS = D / LANES; \
  reg [D-1:0] mem [0:(1<<A)-1]; \
  always @(posedge RW0_clk) if (RW0_en && !RW0_wmode) RW0_rdata <= mem[RW0_addr]; \
  wire [D-1:0] bitmask; \
  for (genvar i = 0; i < LANES; i++) assign bitmask[i*BITS+:BITS] = {BITS{ENABLE}}; \
  always @(posedge RW0_clk) if (RW0_en && RW0_wmode) \
    mem[RW0_addr] <= (RW0_wdata & bitmask) | (mem[RW0_addr] & ~bitmask); \
endmodule

`define MASK_W , input [3:0] W0_mask
`define MASK_RW , input [3:0] RW0_wmask
`SEPARATE(table_ext,         7,  44, `MASK_W, 4, W0_mask[i])
`SEPARATE(table_0_ext,       8,  48, `MASK_W, 4, W0_mask[i])
`SEPARATE(table_1_ext,       7,  52, `MASK_W, 4, W0_mask[i])
`SEPARATE(hi_us_ext,         7,   4, `MASK_W, 4, W0_mask[i])
`SEPARATE(hi_us_0_ext,       8,   4, `MASK_W, 4, W0_mask[i])
`SEPARATE(data_ext,         11,   8, `MASK_W, 4, W0_mask[i])
`SEPARATE(btb_0_ext,         7,  56, `MASK_W, 4, W0_mask[i])
`SEPARATE(meta_0_ext,        7, 124, `MASK_W, 4, W0_mask[i])
`SEPARATE(ebtb_ext,          7,  40, , 1, 1'b1)
`SEPARATE(ghist_0_ext,       4,  72, , 1, 1'b1)
`SEPARATE(meta_0_0_ext,      4, 120, , 1, 1'b1)
`SEPARATE(array_0_0_0_ext,   9,  64, , 1, 1'b1)
`SEPARATE(rob_debug_inst_mem_0_ext, 5, 32, , 1, 1'b1)
`COMBINED(tag_array_ext,     6,  88, `MASK_RW, 4, RW0_wmask[i])
`COMBINED(tag_array_0_ext,   6,  80, `MASK_RW, 4, RW0_wmask[i])
`COMBINED(dataArrayWay_0_ext,9,  64, , 1, 1'b1)
`COMBINED(l2_tlb_ram_0_ext,  9,  45, , 1, 1'b1)
`undef SEPARATE
`undef COMBINED
`undef MASK_W
`undef MASK_RW
