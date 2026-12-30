# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_dcd.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/srams/rtl/bw_r_dcd.v:54 (fixed configuration)
class BwRDcd < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_r_dcd"
  end

  output :so
  output :dcache_rdata_wb, width: 64
  output :dcache_rparity_wb, width: 8
  output :dcache_rparity_err_wb
  output :dcache_rdata_msb_w0_m, width: 8
  output :dcache_rdata_msb_w1_m, width: 8
  output :dcache_rdata_msb_w2_m, width: 8
  output :dcache_rdata_msb_w3_m, width: 8
  output :dcd_fuse_repair_value, width: 8
  output :dcd_fuse_repair_en, width: 2
  input :dcache_rd_addr_e, width: 8
  input :dcache_alt_addr_e, width: 8
  input :dcache_rvld_e
  input :dcache_wvld_e
  input :dcache_wdata_e, width: 144
  input :dcache_wr_rway_e, width: 4
  input :dcache_byte_wr_en_e, width: 16
  input :dcache_alt_rsel_way_e, width: 4
  input :dcache_rsel_way_wb, width: 4
  input :dcache_alt_mx_sel_e
  input :si
  input :se
  input :sehold
  input :rst_tri_en
  input :arst_l
  input :rclk
  input :dcache_alt_data_w0_m, width: 64
  input :dcache_arry_data_sel_m
  input :efc_spc_fuse_clk1
  input :fuse_dcd_wren
  input :fuse_dcd_rid, width: 3
  input :fuse_dcd_repair_value, width: 8
  input :fuse_dcd_repair_en, width: 2

  wire :temp_w0a_reg, width: 144
  wire :temp_w1a_reg, width: 144
  wire :temp_w2a_reg, width: 144
  wire :temp_w3a_reg, width: 144
  wire :temp_w0a, width: 144
  wire :temp_w1a, width: 144
  wire :temp_w2a, width: 144
  wire :temp_w3a, width: 144
  wire :temp_w0, width: 144
  wire :temp_w1, width: 144
  wire :temp_w2, width: 144
  wire :temp_w3, width: 144
  wire :dcache_rwaddr_m, width: 8
  wire :dcache_raddr_m, width: 8
  wire :dcache_rvld_m
  wire :wvld_m
  wire :dcache_wdata_m, width: 144
  wire :rw_wdline, width: 128
  wire :dcache_wr_rway_m, width: 4
  wire :dcache_rdata_w0_wb, width: 64
  wire :dcache_rdata_w1_wb, width: 64
  wire :dcache_rdata_w2_wb, width: 64
  wire :dcache_rdata_w3_wb, width: 64
  wire :byte_wr_enable, width: 16
  wire :ctr, width: 8
  wire :dcache_alt_mx_sel_m
  wire :dcache_alt_mx_sel_wb
  wire :dcache_alt_rsel_way_m, width: 4
  wire :dcache_alt_rsel_way_wb, width: 4
  wire :i, width: 32
  wire :j, width: 32
  wire :dcache_wvld_m
  wire :dcache_rdata_w0_m, width: 64
  wire :dcache_rdata_w1_m, width: 64
  wire :dcache_rdata_w2_m, width: 64
  wire :dcache_rdata_w3_m, width: 64
  wire :dcache_rparity_w0_m, width: 8
  wire :dcache_rparity_w1_m, width: 8
  wire :dcache_rparity_w2_m, width: 8
  wire :dcache_rparity_w3_m, width: 8
  wire :rd_parity_err_w0_m, width: 8
  wire :rd_parity_err_w1_m, width: 8
  wire :rd_parity_err_w2_m, width: 8
  wire :rd_parity_err_w3_m, width: 8
  wire :way_mask, width: 144
  wire :way_mask_inv, width: 144
  wire :dcache_rwaddr_e, width: 8
  wire :dcache_raddr_e, width: 8
  wire :gen_dcache_parity_w0_m, width: 8
  wire :gen_dcache_parity_w1_m, width: 8
  wire :gen_dcache_parity_w2_m, width: 8
  wire :gen_dcache_parity_w3_m, width: 8
  wire :clk
  wire :dcache_row, width: 7
  wire :dcache_msb_w0_m, width: 8
  wire :dcache_alt_data_w0_msb_m, width: 8
  wire :rdata_w0_m, width: 64
  wire :rdata_w1_m, width: 64
  wire :rdata_w2_m, width: 64
  wire :rdata_w3_m, width: 64
  wire :dcache_rparity_w0_wb, width: 8
  wire :dcache_rparity_w1_wb, width: 8
  wire :dcache_rparity_w2_wb, width: 8
  wire :dcache_rparity_w3_wb, width: 8
  wire :rd_parity_err_w0_wb, width: 8
  wire :rd_parity_err_w1_wb, width: 8
  wire :rd_parity_err_w2_wb, width: 8
  wire :rd_parity_err_w3_wb, width: 8
  wire :rd_parity_err_w0
  wire :rd_parity_err_w1
  wire :rd_parity_err_w2
  wire :rd_parity_err_w3
  wire :dcache_rd_sel_way_wb, width: 4
  wire :clk_n
  wire :w0_write_en
  wire :w0_write_data, width: 144
  wire :w1_write_en
  wire :w1_write_data, width: 144
  wire :w2_write_en
  wire :w2_write_data, width: 144
  wire :w3_write_en
  wire :w3_write_data, width: 144
  wire :parity_gen_w0_parity_out, width: 8
  wire :parity_gen_w1_parity_out, width: 8
  wire :parity_gen_w2_parity_out, width: 8
  wire :parity_gen_w3_parity_out, width: 8

  memory :w0, depth: 128, width: 144
  memory :w1, depth: 128, width: 144
  memory :w2, depth: 128, width: 144
  memory :w3, depth: 128, width: 144
  sync_write :w0, clock: :clk_n, enable: :w0_write_en,
             addr: :dcache_row, data: :w0_write_data
  sync_write :w1, clock: :clk_n, enable: :w1_write_en,
             addr: :dcache_row, data: :w1_write_data
  sync_write :w2, clock: :clk_n, enable: :w2_write_en,
             addr: :dcache_row, data: :w2_write_data
  sync_write :w3, clock: :clk_n, enable: :w3_write_en,
             addr: :dcache_row, data: :w3_write_data

  instance :parity_gen_w0, LsuDcParityGen
  port [:parity_gen_w0, :parity_out] => :parity_gen_w0_parity_out
  port :dcache_rdata_w0_m => [:parity_gen_w0, :data_in]

  instance :parity_gen_w1, LsuDcParityGen
  port [:parity_gen_w1, :parity_out] => :parity_gen_w1_parity_out
  port :dcache_rdata_w1_m => [:parity_gen_w1, :data_in]

  instance :parity_gen_w2, LsuDcParityGen
  port [:parity_gen_w2, :parity_out] => :parity_gen_w2_parity_out
  port :dcache_rdata_w2_m => [:parity_gen_w2, :data_in]

  instance :parity_gen_w3, LsuDcParityGen
  port [:parity_gen_w3, :parity_out] => :parity_gen_w3_parity_out
  port :dcache_rdata_w3_m => [:parity_gen_w3, :data_in]

  sequential clock: :clk do
    dcache_alt_mx_sel_m <= mux(sehold, dcache_alt_mx_sel_m, dcache_alt_mx_sel_e)
    dcache_alt_rsel_way_m <= mux(sehold, dcache_alt_rsel_way_m, dcache_alt_rsel_way_e)
    dcache_rwaddr_m <= mux(sehold, dcache_rwaddr_m, dcache_rwaddr_e)
    dcache_raddr_m <= mux(sehold, dcache_raddr_m, dcache_raddr_e)
    dcache_rvld_m <= mux(sehold, dcache_rvld_m, dcache_rvld_e)
    wvld_m <= mux(sehold, wvld_m, dcache_wvld_e)
    dcache_wdata_m <= mux(sehold, dcache_wdata_m, dcache_wdata_e)
    dcache_wr_rway_m <= mux(sehold, dcache_wr_rway_m, dcache_wr_rway_e)
    byte_wr_enable <= mux(sehold, byte_wr_enable, dcache_byte_wr_en_e)
  end

  sequential clock: :clk do
    dcache_alt_mx_sel_wb <= mux(sehold, dcache_alt_mx_sel_wb, dcache_alt_mx_sel_m)
    dcache_alt_rsel_way_wb <= mux(sehold, dcache_alt_rsel_way_wb, dcache_alt_rsel_way_m)
  end

  sequential clock: :clk_n do
    temp_w0a_reg <= mux(dcache_rvld_m, mem_read_expr(:w0, dcache_row, width: 144), temp_w0a_reg)
    temp_w1a_reg <= mux(dcache_rvld_m, mem_read_expr(:w1, dcache_row, width: 144), temp_w1a_reg)
    temp_w2a_reg <= mux(dcache_rvld_m, mem_read_expr(:w2, dcache_row, width: 144), temp_w2a_reg)
    temp_w3a_reg <= mux(dcache_rvld_m, mem_read_expr(:w3, dcache_row, width: 144), temp_w3a_reg)
  end

  sequential clock: :clk do
    dcache_rdata_w0_wb <= rdata_w0_m
    dcache_rdata_w1_wb <= rdata_w1_m
    dcache_rdata_w2_wb <= rdata_w2_m
    dcache_rdata_w3_wb <= rdata_w3_m
    dcache_rparity_w0_wb <= dcache_rparity_w0_m
    dcache_rparity_w1_wb <= dcache_rparity_w1_m
    dcache_rparity_w2_wb <= dcache_rparity_w2_m
    dcache_rparity_w3_wb <= dcache_rparity_w3_m
    rd_parity_err_w0_wb <= rd_parity_err_w0_m
    rd_parity_err_w1_wb <= rd_parity_err_w1_m
    rd_parity_err_w2_wb <= rd_parity_err_w2_m
    rd_parity_err_w3_wb <= rd_parity_err_w3_m
  end

  behavior do
    clk <= rclk
    dcache_rwaddr_e <= mux(dcache_alt_mx_sel_e, dcache_alt_addr_e, dcache_rd_addr_e)
    dcache_raddr_e <= mux(dcache_alt_mx_sel_e, dcache_alt_addr_e, dcache_rd_addr_e)
    dcache_wvld_m <= (wvld_m & (~rst_tri_en))
    dcache_row <= mux(clk, dcache_rwaddr_m[7..1], dcache_row)
    clk_n <= (~clk)
    temp_w0a <= mux(dcache_rvld_m, temp_w0a_reg, lit(0, width: 144))
    temp_w1a <= mux(dcache_rvld_m, temp_w1a_reg, lit(0, width: 144))
    temp_w2a <= mux(dcache_rvld_m, temp_w2a_reg, lit(0, width: 144))
    temp_w3a <= mux(dcache_rvld_m, temp_w3a_reg, lit(0, width: 144))
    dcache_rdata_w0_m <= mux((~dcache_rwaddr_m[0]), temp_w0a[143..80], temp_w0a[79..16])
    dcache_rdata_w1_m <= mux((~dcache_rwaddr_m[0]), temp_w1a[143..80], temp_w1a[79..16])
    dcache_rdata_w2_m <= mux((~dcache_rwaddr_m[0]), temp_w2a[143..80], temp_w2a[79..16])
    dcache_rdata_w3_m <= mux((~dcache_rwaddr_m[0]), temp_w3a[143..80], temp_w3a[79..16])
    dcache_msb_w0_m <= cat(
      dcache_rdata_w0_m[63], dcache_rdata_w0_m[55], dcache_rdata_w0_m[47], dcache_rdata_w0_m[39],
      dcache_rdata_w0_m[31], dcache_rdata_w0_m[23], dcache_rdata_w0_m[15], dcache_rdata_w0_m[7]
    )
    dcache_alt_data_w0_msb_m <= cat(
      dcache_alt_data_w0_m[63], dcache_alt_data_w0_m[55], dcache_alt_data_w0_m[47],
      dcache_alt_data_w0_m[39], dcache_alt_data_w0_m[31], dcache_alt_data_w0_m[23],
      dcache_alt_data_w0_m[15], dcache_alt_data_w0_m[7]
    )
    dcache_rdata_msb_w0_m <= mux(dcache_arry_data_sel_m, dcache_msb_w0_m, dcache_alt_data_w0_msb_m)
    dcache_rdata_msb_w1_m <= cat(
      dcache_rdata_w1_m[63], dcache_rdata_w1_m[55], dcache_rdata_w1_m[47], dcache_rdata_w1_m[39],
      dcache_rdata_w1_m[31], dcache_rdata_w1_m[23], dcache_rdata_w1_m[15], dcache_rdata_w1_m[7]
    )
    dcache_rdata_msb_w2_m <= cat(
      dcache_rdata_w2_m[63], dcache_rdata_w2_m[55], dcache_rdata_w2_m[47], dcache_rdata_w2_m[39],
      dcache_rdata_w2_m[31], dcache_rdata_w2_m[23], dcache_rdata_w2_m[15], dcache_rdata_w2_m[7]
    )
    dcache_rdata_msb_w3_m <= cat(
      dcache_rdata_w3_m[63], dcache_rdata_w3_m[55], dcache_rdata_w3_m[47], dcache_rdata_w3_m[39],
      dcache_rdata_w3_m[31], dcache_rdata_w3_m[23], dcache_rdata_w3_m[15], dcache_rdata_w3_m[7]
    )
    rdata_w0_m <= mux(dcache_arry_data_sel_m, dcache_rdata_w0_m, dcache_alt_data_w0_m)
    rdata_w1_m <= dcache_rdata_w1_m
    rdata_w2_m <= dcache_rdata_w2_m
    rdata_w3_m <= dcache_rdata_w3_m
    dcache_rparity_w0_m <= mux((~dcache_rwaddr_m[0]), temp_w0a[15..8], temp_w0a[7..0])
    dcache_rparity_w1_m <= mux((~dcache_rwaddr_m[0]), temp_w1a[15..8], temp_w1a[7..0])
    dcache_rparity_w2_m <= mux((~dcache_rwaddr_m[0]), temp_w2a[15..8], temp_w2a[7..0])
    dcache_rparity_w3_m <= mux((~dcache_rwaddr_m[0]), temp_w3a[15..8], temp_w3a[7..0])
    rd_parity_err_w0_m <= mux(dcache_rvld_m, (dcache_rparity_w0_m ^ gen_dcache_parity_w0_m), lit(255, width: 8))
    rd_parity_err_w1_m <= mux(dcache_rvld_m, (dcache_rparity_w1_m ^ gen_dcache_parity_w1_m), lit(255, width: 8))
    rd_parity_err_w2_m <= mux(dcache_rvld_m, (dcache_rparity_w2_m ^ gen_dcache_parity_w2_m), lit(255, width: 8))
    rd_parity_err_w3_m <= mux(dcache_rvld_m, (dcache_rparity_w3_m ^ gen_dcache_parity_w3_m), lit(255, width: 8))
    dcache_rd_sel_way_wb <= mux(dcache_alt_mx_sel_wb, dcache_alt_rsel_way_wb, dcache_rsel_way_wb)
    _dcache_rdata_wb_1 = (mux(dcache_rd_sel_way_wb[0], dcache_rdata_w0_wb, lit(0, width: 64)) | mux(dcache_rd_sel_way_wb[1], dcache_rdata_w1_wb, lit(0, width: 64)))
    dcache_rdata_wb <= ((_dcache_rdata_wb_1 | mux(dcache_rd_sel_way_wb[2], dcache_rdata_w2_wb, lit(0, width: 64))) | mux(dcache_rd_sel_way_wb[3], dcache_rdata_w3_wb, lit(0, width: 64)))
    rd_parity_err_w0 <= reduce_or(rd_parity_err_w0_wb)
    rd_parity_err_w1 <= reduce_or(rd_parity_err_w1_wb)
    rd_parity_err_w2 <= reduce_or(rd_parity_err_w2_wb)
    rd_parity_err_w3 <= reduce_or(rd_parity_err_w3_wb)
    _dcache_rparity_err_wb_2 = (((rd_parity_err_w3 & dcache_rd_sel_way_wb[3]) | (rd_parity_err_w2 & dcache_rd_sel_way_wb[2])) | (rd_parity_err_w1 & dcache_rd_sel_way_wb[1]))
    dcache_rparity_err_wb <= (_dcache_rparity_err_wb_2 | (rd_parity_err_w0 & dcache_rd_sel_way_wb[0]))
    _dcache_rparity_wb_3 = (mux(dcache_rd_sel_way_wb[0], dcache_rparity_w0_wb, lit(0, width: 8)) | mux(dcache_rd_sel_way_wb[1], dcache_rparity_w1_wb, lit(0, width: 8)))
    dcache_rparity_wb <= ((_dcache_rparity_wb_3 | mux(dcache_rd_sel_way_wb[2], dcache_rparity_w2_wb, lit(0, width: 8))) | mux(dcache_rd_sel_way_wb[3], dcache_rparity_w3_wb, lit(0, width: 8)))
    way_mask <= cat(
      byte_wr_enable[15].replicate(8), byte_wr_enable[14].replicate(8),
      byte_wr_enable[13].replicate(8), byte_wr_enable[12].replicate(8),
      byte_wr_enable[11].replicate(8), byte_wr_enable[10].replicate(8),
      byte_wr_enable[9].replicate(8), byte_wr_enable[8].replicate(8), byte_wr_enable[7].replicate(8),
      byte_wr_enable[6].replicate(8), byte_wr_enable[5].replicate(8), byte_wr_enable[4].replicate(8),
      byte_wr_enable[3].replicate(8), byte_wr_enable[2].replicate(8), byte_wr_enable[1].replicate(8),
      byte_wr_enable[0].replicate(8), byte_wr_enable
    )
    way_mask_inv <= (~way_mask)
    w0_write_en <= (dcache_wvld_m & dcache_wr_rway_m[0])
    w0_write_data <= ((mem_read_expr(:w0, dcache_row, width: 144) & way_mask_inv) | (dcache_wdata_m & way_mask))
    w1_write_en <= (dcache_wvld_m & dcache_wr_rway_m[1])
    w1_write_data <= ((mem_read_expr(:w1, dcache_row, width: 144) & way_mask_inv) | (dcache_wdata_m & way_mask))
    w2_write_en <= (dcache_wvld_m & dcache_wr_rway_m[2])
    w2_write_data <= ((mem_read_expr(:w2, dcache_row, width: 144) & way_mask_inv) | (dcache_wdata_m & way_mask))
    w3_write_en <= (dcache_wvld_m & dcache_wr_rway_m[3])
    w3_write_data <= ((mem_read_expr(:w3, dcache_row, width: 144) & way_mask_inv) | (dcache_wdata_m & way_mask))
    gen_dcache_parity_w0_m <= parity_gen_w0_parity_out
    gen_dcache_parity_w1_m <= parity_gen_w1_parity_out
    gen_dcache_parity_w2_m <= parity_gen_w2_parity_out
    gen_dcache_parity_w3_m <= parity_gen_w3_parity_out
    dcd_fuse_repair_en <= lit(0, width: 2)
    dcd_fuse_repair_value <= lit(0, width: 8)
    so <= lit(0, width: 1)
  end
end
