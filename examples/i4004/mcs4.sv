// SPDX-License-Identifier: MIT
module MCS4(input wire clk, rst, input wire [7:0] load_addr, load_byte,
  output wire [11:0] pc, output wire [7:0] instruction, output wire sync,
  output wire [3:0] bus_value, acc, leds, output wire carry, store, strobe);

  wire [3:0] c, r, m, select_ram;
  wire select_rom;
  assign bus_value = c | r | m;
  i4004 cpu(.clk, .rst, .test(1'b0), .dbus_in(bus_value), .dbus_out(c),
    .sync, .cm_rom(select_rom), .cm_ram(select_ram),
    .dbg_pc(pc), .dbg_instr(instruction), .dbg_idx_reg());
  i4001 program_store(.clk, .rst, .sync, .cl_rom(1'b0), .cm_rom(select_rom),
    .dbus_in(bus_value), .dbus_out(r), .io_in(4'd0), .io_out(),
    .dbg_addr({4'b0,load_addr}), .dbg_wdata(load_byte), .dbg_wen(rst), .dbg_ren(1'b0),
    .dbg_rdata(), .dbg_rdata_vld());
  i4002 data_store(.clk, .rst, .sync, .cm_ram(select_ram[0]),
    .dbus_in(bus_value), .dbus_out(m), .io_out(leds),
    .dbg_addr('0), .dbg_wdata('0), .dbg_wen(1'b0), .dbg_ren(1'b0),
    .dbg_rdata(), .dbg_rdata_vld());
  assign acc = cpu.accum;
  assign carry = cpu.carry;
  wire write_cycle = data_store.icyc == mcs4::X2 && data_store.opa_received && data_store.chip_sel;
  assign store = write_cycle && data_store.opa == mcs4::WRM;
  assign strobe = write_cycle && data_store.opa == mcs4::WMP;
endmodule
