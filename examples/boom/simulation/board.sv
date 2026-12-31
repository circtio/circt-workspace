// One RV64 SonicBOOM TileLink client with a passive retirement monitor.
module BoomBoard(
  input clock, reset,
  input a_ready, output a_valid,
  output [2:0] a_opcode, a_param, a_source,
  output [3:0] a_size,
  output [31:0] a_address,
  output [7:0] a_mask,
  output [63:0] a_data,
  output c_valid,
  input d_valid, output d_ready,
  input [2:0] d_opcode, d_source,
  input [1:0] d_param,
  input [3:0] d_size,
  input [63:0] d_data,
  output e_valid, output [2:0] e_sink,
  output commit, exception, mispredict, allocate,
  output [4:0] head,
  output [31:0] instruction,
  output [2:0] tag,
  output [7:0] mask, resolve
);
  BoomTile tile(
    .clock(clock), .reset(reset),
    .auto_hartid_in(1'b0),
    .auto_int_local_in_0_0(1'b0), .auto_int_local_in_1_0(1'b0),
    .auto_int_local_in_1_1(1'b0), .auto_int_local_in_2_0(1'b0),
    .auto_int_local_in_3_0(1'b0),
    .auto_buffer_out_a_ready(a_ready), .auto_buffer_out_a_valid(a_valid),
    .auto_buffer_out_a_bits_opcode(a_opcode), .auto_buffer_out_a_bits_param(a_param),
    .auto_buffer_out_a_bits_size(a_size), .auto_buffer_out_a_bits_source(a_source),
    .auto_buffer_out_a_bits_address(a_address), .auto_buffer_out_a_bits_mask(a_mask),
    .auto_buffer_out_a_bits_data(a_data),
    .auto_buffer_out_b_ready(), .auto_buffer_out_b_valid(1'b0),
    .auto_buffer_out_b_bits_opcode('0), .auto_buffer_out_b_bits_param('0),
    .auto_buffer_out_b_bits_size('0), .auto_buffer_out_b_bits_source('0),
    .auto_buffer_out_b_bits_address('0), .auto_buffer_out_b_bits_mask('0),
    .auto_buffer_out_b_bits_corrupt(1'b0),
    .auto_buffer_out_c_ready(1'b1), .auto_buffer_out_c_valid(c_valid),
    .auto_buffer_out_c_bits_opcode(), .auto_buffer_out_c_bits_param(),
    .auto_buffer_out_c_bits_size(), .auto_buffer_out_c_bits_source(),
    .auto_buffer_out_c_bits_address(), .auto_buffer_out_c_bits_data(),
    .auto_buffer_out_d_valid(d_valid), .auto_buffer_out_d_ready(d_ready),
    .auto_buffer_out_d_bits_opcode(d_opcode), .auto_buffer_out_d_bits_param(d_param),
    .auto_buffer_out_d_bits_size(d_size), .auto_buffer_out_d_bits_source(d_source),
    .auto_buffer_out_d_bits_sink(3'b0), .auto_buffer_out_d_bits_data(d_data),
    .auto_buffer_out_d_bits_denied(1'b0), .auto_buffer_out_d_bits_corrupt(1'b0),
    .auto_buffer_out_e_ready(1'b1), .auto_buffer_out_e_valid(e_valid),
    .auto_buffer_out_e_bits_sink(e_sink)
  );

  assign commit = tile.core.rob.io_commit_arch_valids_0;
  assign head = tile.core.rob.rob_head;
  // The ROB already writes its debug instruction memory at allocation.
  // Tap the live entry before the edge that retires it.
  `ifdef CIRCT_RAISED_TILE
    // FIRRTL emits a separate memory module for this array.
    assign instruction = tile.core.rob.rob_debug_inst_mem_0.rob_debug_inst_mem_0_ext.mem_ext.Memory[head];
  `else
    assign instruction = tile.core.rob.rob_debug_inst_mem_0.rob_debug_inst_mem_0_ext.mem[head];
  `endif
  assign exception = tile.core.rob.io_com_xcpt_valid;
  assign mispredict = tile.core.dec_brmask_logic.io_brupdate_b2_mispredict;
  assign allocate = tile.core.dec_brmask_logic.io_will_fire_0;
  assign mask = tile.core.dec_brmask_logic.io_br_mask_0;
  assign tag = tile.core.dec_brmask_logic.io_br_tag_0;
  assign resolve = tile.core.dec_brmask_logic.io_brupdate_b1_resolve_mask;
endmodule
