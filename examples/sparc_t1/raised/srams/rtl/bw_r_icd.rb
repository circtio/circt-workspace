# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_icd.v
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

# design/sys/iop/srams/rtl/bw_r_icd.v:409 (fixed configuration)
class BwRIcd < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_r_icd"
  end

  output :icd_wsel_fetdata_s1, width: 136
  output :icd_wsel_topdata_s1, width: 136
  output :icd_fuse_repair_value, width: 8
  output :icd_fuse_repair_en, width: 2
  output :so
  input :rclk
  input :se
  input :si
  input :reset_l
  input :sehold
  input :fdp_icd_index_bf, width: 10
  input :ifq_icd_index_bf, width: 10
  input :fcl_icd_index_sel_ifq_bf
  input :ifq_icd_wrway_bf, width: 2
  input :ifq_icd_worden_bf, width: 4
  input :ifq_icd_wrdata_i2, width: 136
  input :fcl_icd_rdreq_bf
  input :fcl_icd_wrreq_bf
  input :bist_ic_data, width: 8
  input :rst_tri_en
  input :ifq_icd_data_sel_old_i2
  input :ifq_icd_data_sel_fill_i2
  input :ifq_icd_data_sel_bist_i2
  input :fuse_icd_wren
  input :fuse_icd_rid, width: 4
  input :fuse_icd_repair_value, width: 8
  input :fuse_icd_repair_en, width: 2
  input :efc_spc_fuse_clk1

  wire :fetdata_f, width: 136
  wire :topdata_f, width: 136
  wire :fetdata_sa, width: 136
  wire :topdata_sa, width: 136
  wire :fetdata_s1, width: 136
  wire :topdata_s1, width: 136
  wire :clk
  wire :next_wrdata_bf, width: 136
  wire :wrdata_f, width: 136
  wire :bist_data_expand, width: 136
  wire :top_index, width: 10
  wire :index_bf, width: 10
  wire :index_f, width: 10
  wire :wr_index0, width: 12
  wire :wr_index1, width: 12
  wire :wr_index2, width: 12
  wire :wr_index3, width: 12
  wire :rdreq_f
  wire :wrreq_f
  wire :worden_f, width: 4
  wire :wrway_f, width: 2
  wire :red0_ev_row, width: 8
  wire :red0_od_row, width: 8
  wire :red0_ev_col, width: 10
  wire :red0_od_col, width: 10
  wire :red1_ev_row, width: 8
  wire :red1_od_row, width: 8
  wire :red1_ev_col, width: 10
  wire :red1_od_col, width: 10
  wire :red2_ev_row, width: 8
  wire :red2_od_row, width: 8
  wire :red2_ev_col, width: 10
  wire :red2_od_col, width: 10
  wire :red3_ev_row, width: 8
  wire :red3_od_row, width: 8
  wire :red3_ev_col, width: 10
  wire :red3_od_col, width: 10
  wire :clk_n
  wire :icdata_ary_write_en
  wire :icdata_ary_write_data, width: 34
  wire :icdata_ary_write_en_2
  wire :icdata_ary_write_data_2, width: 34
  wire :icdata_ary_write_en_3
  wire :icdata_ary_write_data_3, width: 34
  wire :icdata_ary_write_en_4
  wire :icdata_ary_write_data_4, width: 34
  wire :wrdata_reg_en
  wire :wrdata_reg_si, width: 136

  memory :icdata_ary, depth: 4096, width: 34
  sync_write :icdata_ary, clock: :clk_n, enable: :icdata_ary_write_en,
             addr: :wr_index0, data: :icdata_ary_write_data
  sync_write :icdata_ary, clock: :clk_n, enable: :icdata_ary_write_en_2,
             addr: :wr_index1, data: :icdata_ary_write_data_2
  sync_write :icdata_ary, clock: :clk_n, enable: :icdata_ary_write_en_3,
             addr: :wr_index2, data: :icdata_ary_write_data_3
  sync_write :icdata_ary, clock: :clk_n, enable: :icdata_ary_write_en_4,
             addr: :wr_index3, data: :icdata_ary_write_data_4

  instance :icden_mux, Mux3ds262, SIZE: 136
  port [:icden_mux, :dout] => :next_wrdata_bf
  port :wrdata_f => [:icden_mux, :in0]
  port :ifq_icd_wrdata_i2 => [:icden_mux, :in1]
  port :bist_data_expand => [:icden_mux, :in2]
  port :ifq_icd_data_sel_old_i2 => [:icden_mux, :sel0]
  port :ifq_icd_data_sel_fill_i2 => [:icden_mux, :sel1]
  port :ifq_icd_data_sel_bist_i2 => [:icden_mux, :sel2]

  instance :wrdata_reg, DffeS263, SIZE: 136
  port :next_wrdata_bf => [:wrdata_reg, :din]
  port :wrdata_reg_en => [:wrdata_reg, :en]
  port :clk => [:wrdata_reg, :clk]
  port [:wrdata_reg, :q] => :wrdata_f
  port :se => [:wrdata_reg, :se]
  port :wrdata_reg_si => [:wrdata_reg, :si]

  sequential clock: :clk do
    rdreq_f <= mux((~sehold), fcl_icd_rdreq_bf, rdreq_f)
    wrreq_f <= mux((~sehold), fcl_icd_wrreq_bf, wrreq_f)
    index_f <= mux((~sehold), index_bf, index_f)
    wrway_f <= mux((~sehold), ifq_icd_wrway_bf, wrway_f)
    worden_f <= mux((~sehold), ifq_icd_worden_bf, worden_f)
    fetdata_s1 <= fetdata_sa
    topdata_s1 <= topdata_sa
  end

  sequential clock: :efc_spc_fuse_clk1, reset: :reset_l, reset_active_low: true,
             reset_values: { red0_ev_row: 0, red1_ev_row: 0, red2_ev_row: 0, red3_ev_row: 0, red0_od_row: 0, red1_od_row: 0, red2_od_row: 0, red3_od_row: 0, red0_ev_col: 0, red1_ev_col: 0, red2_ev_col: 0, red3_ev_col: 0, red0_od_col: 0, red1_od_col: 0, red2_od_col: 0, red3_od_col: 0 } do
    _red0_ev_row_1 = mux((fuse_icd_rid == lit(0, width: 4)), cat(fuse_icd_repair_en, fuse_icd_repair_value[5..0]), red0_ev_row)
    red0_ev_row <= mux((fuse_icd_wren & reset_l), _red0_ev_row_1, red0_ev_row)
    _red0_od_row_2 = case_expr(fuse_icd_rid, {
      0 => red0_od_row,
      1 => cat(fuse_icd_repair_en, fuse_icd_repair_value[5..0])
    }, default: red0_od_row, width: 8)
    red0_od_row <= mux((fuse_icd_wren & reset_l), _red0_od_row_2, red0_od_row)
    _red0_ev_col_3 = case_expr(fuse_icd_rid, {
      0 => red0_ev_col,
      1 => red0_ev_col,
      2 => cat(fuse_icd_repair_en, fuse_icd_repair_value)
    }, default: red0_ev_col, width: 10)
    red0_ev_col <= mux((fuse_icd_wren & reset_l), _red0_ev_col_3, red0_ev_col)
    _red0_od_col_4 = case_expr(fuse_icd_rid, {
      0 => red0_od_col,
      1 => red0_od_col,
      2 => red0_od_col,
      3 => cat(fuse_icd_repair_en, fuse_icd_repair_value)
    }, default: red0_od_col, width: 10)
    red0_od_col <= mux((fuse_icd_wren & reset_l), _red0_od_col_4, red0_od_col)
    _red1_ev_row_5 = case_expr(fuse_icd_rid, {
      0 => red1_ev_row,
      1 => red1_ev_row,
      2 => red1_ev_row,
      3 => red1_ev_row,
      4 => cat(fuse_icd_repair_en, fuse_icd_repair_value[5..0])
    }, default: red1_ev_row, width: 8)
    red1_ev_row <= mux((fuse_icd_wren & reset_l), _red1_ev_row_5, red1_ev_row)
    _red1_od_row_6 = case_expr(fuse_icd_rid, {
      0 => red1_od_row,
      1 => red1_od_row,
      2 => red1_od_row,
      3 => red1_od_row,
      4 => red1_od_row,
      5 => cat(fuse_icd_repair_en, fuse_icd_repair_value[5..0])
    }, default: red1_od_row, width: 8)
    red1_od_row <= mux((fuse_icd_wren & reset_l), _red1_od_row_6, red1_od_row)
    _red1_ev_col_7 = case_expr(fuse_icd_rid, {
      0 => red1_ev_col,
      1 => red1_ev_col,
      2 => red1_ev_col,
      3 => red1_ev_col,
      4 => red1_ev_col,
      5 => red1_ev_col,
      6 => cat(fuse_icd_repair_en, fuse_icd_repair_value)
    }, default: red1_ev_col, width: 10)
    red1_ev_col <= mux((fuse_icd_wren & reset_l), _red1_ev_col_7, red1_ev_col)
    _red1_od_col_8 = case_expr(fuse_icd_rid, {
      0 => red1_od_col,
      1 => red1_od_col,
      2 => red1_od_col,
      3 => red1_od_col,
      4 => red1_od_col,
      5 => red1_od_col,
      6 => red1_od_col,
      7 => cat(fuse_icd_repair_en, fuse_icd_repair_value)
    }, default: red1_od_col, width: 10)
    red1_od_col <= mux((fuse_icd_wren & reset_l), _red1_od_col_8, red1_od_col)
    _red2_ev_row_9 = case_expr(fuse_icd_rid, {
      0 => red2_ev_row,
      1 => red2_ev_row,
      2 => red2_ev_row,
      3 => red2_ev_row,
      4 => red2_ev_row,
      5 => red2_ev_row,
      6 => red2_ev_row,
      7 => red2_ev_row,
      8 => cat(fuse_icd_repair_en, fuse_icd_repair_value[5..0])
    }, default: red2_ev_row, width: 8)
    red2_ev_row <= mux((fuse_icd_wren & reset_l), _red2_ev_row_9, red2_ev_row)
    _red2_od_row_10 = case_expr(fuse_icd_rid, {
      0 => red2_od_row,
      1 => red2_od_row,
      2 => red2_od_row,
      3 => red2_od_row,
      4 => red2_od_row,
      5 => red2_od_row,
      6 => red2_od_row,
      7 => red2_od_row,
      8 => red2_od_row,
      9 => cat(fuse_icd_repair_en, fuse_icd_repair_value[5..0])
    }, default: red2_od_row, width: 8)
    red2_od_row <= mux((fuse_icd_wren & reset_l), _red2_od_row_10, red2_od_row)
    _red2_ev_col_11 = case_expr(fuse_icd_rid, {
      0 => red2_ev_col,
      1 => red2_ev_col,
      2 => red2_ev_col,
      3 => red2_ev_col,
      4 => red2_ev_col,
      5 => red2_ev_col,
      6 => red2_ev_col,
      7 => red2_ev_col,
      8 => red2_ev_col,
      9 => red2_ev_col,
      10 => cat(fuse_icd_repair_en, fuse_icd_repair_value)
    }, default: red2_ev_col, width: 10)
    red2_ev_col <= mux((fuse_icd_wren & reset_l), _red2_ev_col_11, red2_ev_col)
    _red2_od_col_12 = case_expr(fuse_icd_rid, {
      0 => red2_od_col,
      1 => red2_od_col,
      2 => red2_od_col,
      3 => red2_od_col,
      4 => red2_od_col,
      5 => red2_od_col,
      6 => red2_od_col,
      7 => red2_od_col,
      8 => red2_od_col,
      9 => red2_od_col,
      10 => red2_od_col,
      11 => cat(fuse_icd_repair_en, fuse_icd_repair_value)
    }, default: red2_od_col, width: 10)
    red2_od_col <= mux((fuse_icd_wren & reset_l), _red2_od_col_12, red2_od_col)
    _red3_ev_row_13 = case_expr(fuse_icd_rid, {
      0 => red3_ev_row,
      1 => red3_ev_row,
      2 => red3_ev_row,
      3 => red3_ev_row,
      4 => red3_ev_row,
      5 => red3_ev_row,
      6 => red3_ev_row,
      7 => red3_ev_row,
      8 => red3_ev_row,
      9 => red3_ev_row,
      10 => red3_ev_row,
      11 => red3_ev_row,
      12 => cat(fuse_icd_repair_en, fuse_icd_repair_value[5..0])
    }, default: red3_ev_row, width: 8)
    red3_ev_row <= mux((fuse_icd_wren & reset_l), _red3_ev_row_13, red3_ev_row)
    _red3_od_row_14 = case_expr(fuse_icd_rid, {
      0 => red3_od_row,
      1 => red3_od_row,
      2 => red3_od_row,
      3 => red3_od_row,
      4 => red3_od_row,
      5 => red3_od_row,
      6 => red3_od_row,
      7 => red3_od_row,
      8 => red3_od_row,
      9 => red3_od_row,
      10 => red3_od_row,
      11 => red3_od_row,
      12 => red3_od_row,
      13 => cat(fuse_icd_repair_en, fuse_icd_repair_value[5..0])
    }, default: red3_od_row, width: 8)
    red3_od_row <= mux((fuse_icd_wren & reset_l), _red3_od_row_14, red3_od_row)
    _red3_ev_col_15 = case_expr(fuse_icd_rid, {
      0 => red3_ev_col,
      1 => red3_ev_col,
      2 => red3_ev_col,
      3 => red3_ev_col,
      4 => red3_ev_col,
      5 => red3_ev_col,
      6 => red3_ev_col,
      7 => red3_ev_col,
      8 => red3_ev_col,
      9 => red3_ev_col,
      10 => red3_ev_col,
      11 => red3_ev_col,
      12 => red3_ev_col,
      13 => red3_ev_col,
      14 => cat(fuse_icd_repair_en, fuse_icd_repair_value)
    }, default: red3_ev_col, width: 10)
    red3_ev_col <= mux((fuse_icd_wren & reset_l), _red3_ev_col_15, red3_ev_col)
    _red3_od_col_16 = case_expr(fuse_icd_rid, {
      0 => red3_od_col,
      1 => red3_od_col,
      2 => red3_od_col,
      3 => red3_od_col,
      4 => red3_od_col,
      5 => red3_od_col,
      6 => red3_od_col,
      7 => red3_od_col,
      8 => red3_od_col,
      9 => red3_od_col,
      10 => red3_od_col,
      11 => red3_od_col,
      12 => red3_od_col,
      13 => red3_od_col,
      14 => red3_od_col
    }, default: cat(fuse_icd_repair_en, fuse_icd_repair_value), width: 10)
    red3_od_col <= mux((fuse_icd_wren & reset_l), _red3_od_col_16, red3_od_col)
  end

  behavior do
    clk <= rclk
    index_bf <= mux(fcl_icd_index_sel_ifq_bf, ifq_icd_index_bf, fdp_icd_index_bf)
    bist_data_expand <= cat(
      bist_ic_data[1..0], bist_ic_data.replicate(4), bist_ic_data[1..0], bist_ic_data.replicate(4),
      bist_ic_data[1..0], bist_ic_data.replicate(4), bist_ic_data[1..0], bist_ic_data.replicate(4)
    )
    top_index <= cat(index_f[9..1], lit(1, width: 1))
    _fetdata_f_17 = cat(lit(0, width: 102), mem_read_expr(:icdata_ary, cat(index_f, lit(0, width: 2)), width: 34))[135..68]
    _fetdata_f_18 = cat(lit(0, width: 102), mem_read_expr(:icdata_ary, cat(index_f, lit(0, width: 2)), width: 34))[33..0]
    _fetdata_f_19 = cat(
      _fetdata_f_17, mem_read_expr(:icdata_ary, cat(index_f, lit(1, width: 2)), width: 34),
      _fetdata_f_18
    )
    _fetdata_f_20 = cat(
      _fetdata_f_19[135..102], mem_read_expr(:icdata_ary, cat(index_f, lit(2, width: 2)), width: 34),
      _fetdata_f_19[67..0]
    )
    _fetdata_f_21 = cat(
      mem_read_expr(:icdata_ary, cat(index_f, lit(3, width: 2)), width: 34), _fetdata_f_20[101..0]
    )
    fetdata_f <= mux(rdreq_f, mux(wrreq_f, lit(0, width: 136), _fetdata_f_21), lit(0, width: 136))
    _topdata_f_22 = cat(
      lit(0, width: 102), mem_read_expr(:icdata_ary, cat(top_index, lit(0, width: 2)), width: 34)
    )
    _topdata_f_23 = cat(
      _topdata_f_22[135..68], mem_read_expr(:icdata_ary, cat(top_index, lit(1, width: 2)), width: 34),
      _topdata_f_22[33..0]
    )
    _topdata_f_24 = cat(
      _topdata_f_23[135..102],
      mem_read_expr(:icdata_ary, cat(top_index, lit(2, width: 2)), width: 34), _topdata_f_23[67..0]
    )
    _topdata_f_25 = cat(
      mem_read_expr(:icdata_ary, cat(top_index, lit(3, width: 2)), width: 34), _topdata_f_24[101..0]
    )
    topdata_f <= mux(rdreq_f, mux(wrreq_f, lit(0, width: 136), _topdata_f_25), lit(0, width: 136))
    fetdata_sa <= mux((~clk), fetdata_f, fetdata_sa)
    topdata_sa <= mux((~clk), topdata_f, topdata_sa)
    icd_wsel_fetdata_s1 <= fetdata_s1
    icd_wsel_topdata_s1 <= topdata_s1
    wr_index0 <= cat(index_f[9..2], lit(0, width: 2), wrway_f)
    wr_index1 <= cat(index_f[9..2], lit(1, width: 2), wrway_f)
    wr_index2 <= cat(index_f[9..2], lit(2, width: 2), wrway_f)
    wr_index3 <= cat(index_f[9..2], lit(3, width: 2), wrway_f)
    clk_n <= (~clk)
    icdata_ary_write_en <= ((wrreq_f & (~rst_tri_en)) & worden_f[0])
    icdata_ary_write_data <= wrdata_f[135..102]
    icdata_ary_write_en_2 <= ((wrreq_f & (~rst_tri_en)) & worden_f[1])
    icdata_ary_write_data_2 <= wrdata_f[101..68]
    icdata_ary_write_en_3 <= ((wrreq_f & (~rst_tri_en)) & worden_f[2])
    icdata_ary_write_data_3 <= wrdata_f[67..34]
    icdata_ary_write_en_4 <= ((wrreq_f & (~rst_tri_en)) & worden_f[3])
    icdata_ary_write_data_4 <= wrdata_f[33..0]
    icd_fuse_repair_value <= case_expr(fuse_icd_rid, {
      0 => cat(lit(0, width: 2), red0_ev_row[5..0]),
      1 => cat(lit(0, width: 2), red0_od_row[5..0]),
      2 => red0_ev_col[7..0],
      3 => red0_od_col[7..0],
      4 => cat(lit(0, width: 2), red1_ev_row[5..0]),
      5 => cat(lit(0, width: 2), red1_od_row[5..0]),
      6 => red1_ev_col[7..0],
      7 => red1_od_col[7..0],
      8 => cat(lit(0, width: 2), red2_ev_row[5..0]),
      9 => cat(lit(0, width: 2), red2_od_row[5..0]),
      10 => red2_ev_col[7..0],
      11 => red2_od_col[7..0],
      12 => cat(lit(0, width: 2), red3_ev_row[5..0]),
      13 => cat(lit(0, width: 2), red3_od_row[5..0]),
      14 => red3_ev_col[7..0]
    }, default: red3_od_col[7..0], width: 8)
    icd_fuse_repair_en <= case_expr(fuse_icd_rid, {
      0 => red0_ev_row[7..6],
      1 => red0_od_row[7..6],
      2 => red0_ev_col[9..8],
      3 => red0_od_col[9..8],
      4 => red1_ev_row[7..6],
      5 => red1_od_row[7..6],
      6 => red1_ev_col[9..8],
      7 => red1_od_col[9..8],
      8 => red2_ev_row[7..6],
      9 => red2_od_row[7..6],
      10 => red2_ev_col[9..8],
      11 => red2_od_col[9..8],
      12 => red3_ev_row[7..6],
      13 => red3_od_row[7..6],
      14 => red3_ev_col[9..8]
    }, default: red3_od_col[9..8], width: 2)
    wrdata_reg_en <= (~sehold)
    wrdata_reg_si <= lit(0, width: 136)
    so <= lit(0, width: 1)
  end
end
