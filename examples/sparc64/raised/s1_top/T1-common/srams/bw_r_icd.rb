# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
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

# T1-common/srams/bw_r_icd.v:61 (fixed configuration)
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
  wire :top_index, width: 10
  wire :fetch_00_00, width: 34
  wire :fetch_00_01, width: 34
  wire :fetch_00_10, width: 34
  wire :fetch_00_11, width: 34
  wire :fetch_01_00, width: 34
  wire :fetch_01_01, width: 34
  wire :fetch_01_10, width: 34
  wire :fetch_01_11, width: 34
  wire :fetch_10_00, width: 34
  wire :fetch_10_01, width: 34
  wire :fetch_10_10, width: 34
  wire :fetch_10_11, width: 34
  wire :fetch_11_00, width: 34
  wire :fetch_11_01, width: 34
  wire :fetch_11_10, width: 34
  wire :fetch_11_11, width: 34
  wire :clk_n
  wire :icdata_ary_00_00_write_en
  wire :icdata_ary_00_00_write_addr, width: 8
  wire :icdata_ary_00_00_write_data, width: 34
  wire :icdata_ary_00_01_write_en
  wire :icdata_ary_00_01_write_addr, width: 8
  wire :icdata_ary_00_01_write_data, width: 34
  wire :icdata_ary_00_10_write_en
  wire :icdata_ary_00_10_write_addr, width: 8
  wire :icdata_ary_00_10_write_data, width: 34
  wire :icdata_ary_00_11_write_en
  wire :icdata_ary_00_11_write_addr, width: 8
  wire :icdata_ary_00_11_write_data, width: 34
  wire :icdata_ary_01_00_write_en
  wire :icdata_ary_01_00_write_addr, width: 8
  wire :icdata_ary_01_00_write_data, width: 34
  wire :icdata_ary_01_01_write_en
  wire :icdata_ary_01_01_write_addr, width: 8
  wire :icdata_ary_01_01_write_data, width: 34
  wire :icdata_ary_01_10_write_en
  wire :icdata_ary_01_10_write_addr, width: 8
  wire :icdata_ary_01_10_write_data, width: 34
  wire :icdata_ary_01_11_write_en
  wire :icdata_ary_01_11_write_addr, width: 8
  wire :icdata_ary_01_11_write_data, width: 34
  wire :icdata_ary_10_00_write_en
  wire :icdata_ary_10_00_write_addr, width: 8
  wire :icdata_ary_10_00_write_data, width: 34
  wire :icdata_ary_10_01_write_en
  wire :icdata_ary_10_01_write_addr, width: 8
  wire :icdata_ary_10_01_write_data, width: 34
  wire :icdata_ary_10_10_write_en
  wire :icdata_ary_10_10_write_addr, width: 8
  wire :icdata_ary_10_10_write_data, width: 34
  wire :icdata_ary_10_11_write_en
  wire :icdata_ary_10_11_write_addr, width: 8
  wire :icdata_ary_10_11_write_data, width: 34
  wire :icdata_ary_11_00_write_en
  wire :icdata_ary_11_00_write_addr, width: 8
  wire :icdata_ary_11_00_write_data, width: 34
  wire :icdata_ary_11_01_write_en
  wire :icdata_ary_11_01_write_addr, width: 8
  wire :icdata_ary_11_01_write_data, width: 34
  wire :icdata_ary_11_10_write_en
  wire :icdata_ary_11_10_write_addr, width: 8
  wire :icdata_ary_11_10_write_data, width: 34
  wire :icdata_ary_11_11_write_en
  wire :icdata_ary_11_11_write_addr, width: 8
  wire :icdata_ary_11_11_write_data, width: 34
  wire :wrdata_reg_en
  wire :wrdata_reg_si, width: 136

  memory :icdata_ary_00_00, depth: 256, width: 34
  memory :icdata_ary_00_01, depth: 256, width: 34
  memory :icdata_ary_00_10, depth: 256, width: 34
  memory :icdata_ary_00_11, depth: 256, width: 34
  memory :icdata_ary_01_00, depth: 256, width: 34
  memory :icdata_ary_01_01, depth: 256, width: 34
  memory :icdata_ary_01_10, depth: 256, width: 34
  memory :icdata_ary_01_11, depth: 256, width: 34
  memory :icdata_ary_10_00, depth: 256, width: 34
  memory :icdata_ary_10_01, depth: 256, width: 34
  memory :icdata_ary_10_10, depth: 256, width: 34
  memory :icdata_ary_10_11, depth: 256, width: 34
  memory :icdata_ary_11_00, depth: 256, width: 34
  memory :icdata_ary_11_01, depth: 256, width: 34
  memory :icdata_ary_11_10, depth: 256, width: 34
  memory :icdata_ary_11_11, depth: 256, width: 34
  sync_write :icdata_ary_00_00, clock: :clk_n, enable: :icdata_ary_00_00_write_en,
             addr: :icdata_ary_00_00_write_addr, data: :icdata_ary_00_00_write_data
  sync_write :icdata_ary_00_01, clock: :clk_n, enable: :icdata_ary_00_01_write_en,
             addr: :icdata_ary_00_01_write_addr, data: :icdata_ary_00_01_write_data
  sync_write :icdata_ary_00_10, clock: :clk_n, enable: :icdata_ary_00_10_write_en,
             addr: :icdata_ary_00_10_write_addr, data: :icdata_ary_00_10_write_data
  sync_write :icdata_ary_00_11, clock: :clk_n, enable: :icdata_ary_00_11_write_en,
             addr: :icdata_ary_00_11_write_addr, data: :icdata_ary_00_11_write_data
  sync_write :icdata_ary_01_00, clock: :clk_n, enable: :icdata_ary_01_00_write_en,
             addr: :icdata_ary_01_00_write_addr, data: :icdata_ary_01_00_write_data
  sync_write :icdata_ary_01_01, clock: :clk_n, enable: :icdata_ary_01_01_write_en,
             addr: :icdata_ary_01_01_write_addr, data: :icdata_ary_01_01_write_data
  sync_write :icdata_ary_01_10, clock: :clk_n, enable: :icdata_ary_01_10_write_en,
             addr: :icdata_ary_01_10_write_addr, data: :icdata_ary_01_10_write_data
  sync_write :icdata_ary_01_11, clock: :clk_n, enable: :icdata_ary_01_11_write_en,
             addr: :icdata_ary_01_11_write_addr, data: :icdata_ary_01_11_write_data
  sync_write :icdata_ary_10_00, clock: :clk_n, enable: :icdata_ary_10_00_write_en,
             addr: :icdata_ary_10_00_write_addr, data: :icdata_ary_10_00_write_data
  sync_write :icdata_ary_10_01, clock: :clk_n, enable: :icdata_ary_10_01_write_en,
             addr: :icdata_ary_10_01_write_addr, data: :icdata_ary_10_01_write_data
  sync_write :icdata_ary_10_10, clock: :clk_n, enable: :icdata_ary_10_10_write_en,
             addr: :icdata_ary_10_10_write_addr, data: :icdata_ary_10_10_write_data
  sync_write :icdata_ary_10_11, clock: :clk_n, enable: :icdata_ary_10_11_write_en,
             addr: :icdata_ary_10_11_write_addr, data: :icdata_ary_10_11_write_data
  sync_write :icdata_ary_11_00, clock: :clk_n, enable: :icdata_ary_11_00_write_en,
             addr: :icdata_ary_11_00_write_addr, data: :icdata_ary_11_00_write_data
  sync_write :icdata_ary_11_01, clock: :clk_n, enable: :icdata_ary_11_01_write_en,
             addr: :icdata_ary_11_01_write_addr, data: :icdata_ary_11_01_write_data
  sync_write :icdata_ary_11_10, clock: :clk_n, enable: :icdata_ary_11_10_write_en,
             addr: :icdata_ary_11_10_write_addr, data: :icdata_ary_11_10_write_data
  sync_write :icdata_ary_11_11, clock: :clk_n, enable: :icdata_ary_11_11_write_en,
             addr: :icdata_ary_11_11_write_addr, data: :icdata_ary_11_11_write_data

  instance :icden_mux, Mux3ds34, SIZE: 136
  port [:icden_mux, :dout] => :next_wrdata_bf
  port :wrdata_f => [:icden_mux, :in0]
  port :ifq_icd_wrdata_i2 => [:icden_mux, :in1]
  port :bist_data_expand => [:icden_mux, :in2]
  port :ifq_icd_data_sel_old_i2 => [:icden_mux, :sel0]
  port :ifq_icd_data_sel_fill_i2 => [:icden_mux, :sel1]
  port :ifq_icd_data_sel_bist_i2 => [:icden_mux, :sel2]

  instance :wrdata_reg, DffeS35, SIZE: 136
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
    wr_index0 <= mux((~sehold), cat(index_bf[9..2], lit(0, width: 2), ifq_icd_wrway_bf), wr_index0)
    wr_index1 <= mux((~sehold), cat(index_bf[9..2], lit(1, width: 2), ifq_icd_wrway_bf), wr_index1)
    wr_index2 <= mux((~sehold), cat(index_bf[9..2], lit(2, width: 2), ifq_icd_wrway_bf), wr_index2)
    wr_index3 <= mux((~sehold), cat(index_bf[9..2], lit(3, width: 2), ifq_icd_wrway_bf), wr_index3)
    fetdata_s1 <= fetdata_f
    topdata_s1 <= topdata_f
  end

  sequential clock: :clk do
    fetch_00_00 <= mem_read_expr(:icdata_ary_00_00, index_bf[9..2], width: 34)
    fetch_00_01 <= mem_read_expr(:icdata_ary_00_01, index_bf[9..2], width: 34)
    fetch_00_10 <= mem_read_expr(:icdata_ary_00_10, index_bf[9..2], width: 34)
    fetch_00_11 <= mem_read_expr(:icdata_ary_00_11, index_bf[9..2], width: 34)
    fetch_01_00 <= mem_read_expr(:icdata_ary_01_00, index_bf[9..2], width: 34)
    fetch_01_01 <= mem_read_expr(:icdata_ary_01_01, index_bf[9..2], width: 34)
    fetch_01_10 <= mem_read_expr(:icdata_ary_01_10, index_bf[9..2], width: 34)
    fetch_01_11 <= mem_read_expr(:icdata_ary_01_11, index_bf[9..2], width: 34)
    fetch_10_00 <= mem_read_expr(:icdata_ary_10_00, index_bf[9..2], width: 34)
    fetch_10_01 <= mem_read_expr(:icdata_ary_10_01, index_bf[9..2], width: 34)
    fetch_10_10 <= mem_read_expr(:icdata_ary_10_10, index_bf[9..2], width: 34)
    fetch_10_11 <= mem_read_expr(:icdata_ary_10_11, index_bf[9..2], width: 34)
    fetch_11_00 <= mem_read_expr(:icdata_ary_11_00, index_bf[9..2], width: 34)
    fetch_11_01 <= mem_read_expr(:icdata_ary_11_01, index_bf[9..2], width: 34)
    fetch_11_10 <= mem_read_expr(:icdata_ary_11_10, index_bf[9..2], width: 34)
    fetch_11_11 <= mem_read_expr(:icdata_ary_11_11, index_bf[9..2], width: 34)
  end

  behavior do
    clk <= rclk
    index_bf <= mux(fcl_icd_index_sel_ifq_bf, ifq_icd_index_bf, fdp_icd_index_bf)
    top_index <= cat(index_f[9..1], lit(1, width: 1))
    bist_data_expand <= lit(0, width: 136)
    icd_wsel_fetdata_s1 <= fetdata_s1
    icd_wsel_topdata_s1 <= topdata_s1
    _fetdata_f_1 = case_expr(index_f[1..0], {
      0 => cat(lit(0, width: 102), fetch_00_00),
      1 => cat(lit(0, width: 102), fetch_01_00),
      2 => cat(lit(0, width: 102), fetch_10_00)
    }, default: cat(lit(0, width: 102), fetch_11_00), width: 136)
    _fetdata_f_2 = case_expr(index_f[1..0], {
      0 => cat(_fetdata_f_1[135..68], fetch_00_01, _fetdata_f_1[33..0]),
      1 => cat(_fetdata_f_1[135..68], fetch_01_01, _fetdata_f_1[33..0]),
      2 => cat(_fetdata_f_1[135..68], fetch_10_01, _fetdata_f_1[33..0])
    }, default: cat(_fetdata_f_1[135..68], fetch_11_01, _fetdata_f_1[33..0]), width: 136)
    _fetdata_f_3 = case_expr(index_f[1..0], {
      0 => cat(_fetdata_f_2[135..102], fetch_00_10, _fetdata_f_2[67..0]),
      1 => cat(_fetdata_f_2[135..102], fetch_01_10, _fetdata_f_2[67..0]),
      2 => cat(_fetdata_f_2[135..102], fetch_10_10, _fetdata_f_2[67..0])
    }, default: cat(_fetdata_f_2[135..102], fetch_11_10, _fetdata_f_2[67..0]), width: 136)
    fetdata_f <= case_expr(index_f[1..0], {
      0 => cat(fetch_00_11, _fetdata_f_3[101..0]),
      1 => cat(fetch_01_11, _fetdata_f_3[101..0]),
      2 => cat(fetch_10_11, _fetdata_f_3[101..0])
    }, default: cat(fetch_11_11, _fetdata_f_3[101..0]), width: 136)
    _topdata_f_4 = mux((index_f[1] == lit(0, width: 1)), cat(lit(0, width: 102), fetch_01_00), cat(lit(0, width: 102), fetch_11_00))
    _topdata_f_5 = mux((index_f[1] == lit(0, width: 1)), cat(_topdata_f_4[135..68], fetch_01_01, _topdata_f_4[33..0]), cat(_topdata_f_4[135..68], fetch_11_01, _topdata_f_4[33..0]))
    _topdata_f_6 = mux((index_f[1] == lit(0, width: 1)), cat(_topdata_f_5[135..102], fetch_01_10, _topdata_f_5[67..0]), cat(_topdata_f_5[135..102], fetch_11_10, _topdata_f_5[67..0]))
    topdata_f <= mux((index_f[1] == lit(0, width: 1)), cat(fetch_01_11, _topdata_f_6[101..0]), cat(fetch_11_11, _topdata_f_6[101..0]))
    clk_n <= (~clk)
    icdata_ary_00_00_write_en <= (((wrreq_f & (~rst_tri_en)) & worden_f[0]) & (wr_index0[1..0] == lit(0, width: 2)))
    icdata_ary_00_00_write_addr <= wr_index0[11..4]
    icdata_ary_00_00_write_data <= wrdata_f[135..102]
    icdata_ary_00_01_write_en <= (((wrreq_f & (~rst_tri_en)) & worden_f[0]) & (wr_index0[1..0] == lit(1, width: 2)))
    icdata_ary_00_01_write_addr <= wr_index0[11..4]
    icdata_ary_00_01_write_data <= wrdata_f[135..102]
    icdata_ary_00_10_write_en <= (((wrreq_f & (~rst_tri_en)) & worden_f[0]) & (wr_index0[1..0] == lit(2, width: 2)))
    icdata_ary_00_10_write_addr <= wr_index0[11..4]
    icdata_ary_00_10_write_data <= wrdata_f[135..102]
    icdata_ary_00_11_write_en <= (((wrreq_f & (~rst_tri_en)) & worden_f[0]) & (wr_index0[1..0] == lit(3, width: 2)))
    icdata_ary_00_11_write_addr <= wr_index0[11..4]
    icdata_ary_00_11_write_data <= wrdata_f[135..102]
    icdata_ary_01_00_write_en <= (((wrreq_f & (~rst_tri_en)) & worden_f[1]) & (wr_index1[1..0] == lit(0, width: 2)))
    icdata_ary_01_00_write_addr <= wr_index1[11..4]
    icdata_ary_01_00_write_data <= wrdata_f[101..68]
    icdata_ary_01_01_write_en <= (((wrreq_f & (~rst_tri_en)) & worden_f[1]) & (wr_index1[1..0] == lit(1, width: 2)))
    icdata_ary_01_01_write_addr <= wr_index1[11..4]
    icdata_ary_01_01_write_data <= wrdata_f[101..68]
    icdata_ary_01_10_write_en <= (((wrreq_f & (~rst_tri_en)) & worden_f[1]) & (wr_index1[1..0] == lit(2, width: 2)))
    icdata_ary_01_10_write_addr <= wr_index1[11..4]
    icdata_ary_01_10_write_data <= wrdata_f[101..68]
    icdata_ary_01_11_write_en <= (((wrreq_f & (~rst_tri_en)) & worden_f[1]) & (wr_index1[1..0] == lit(3, width: 2)))
    icdata_ary_01_11_write_addr <= wr_index1[11..4]
    icdata_ary_01_11_write_data <= wrdata_f[101..68]
    icdata_ary_10_00_write_en <= (((wrreq_f & (~rst_tri_en)) & worden_f[2]) & (wr_index2[1..0] == lit(0, width: 2)))
    icdata_ary_10_00_write_addr <= wr_index2[11..4]
    icdata_ary_10_00_write_data <= wrdata_f[67..34]
    icdata_ary_10_01_write_en <= (((wrreq_f & (~rst_tri_en)) & worden_f[2]) & (wr_index2[1..0] == lit(1, width: 2)))
    icdata_ary_10_01_write_addr <= wr_index2[11..4]
    icdata_ary_10_01_write_data <= wrdata_f[67..34]
    icdata_ary_10_10_write_en <= (((wrreq_f & (~rst_tri_en)) & worden_f[2]) & (wr_index2[1..0] == lit(2, width: 2)))
    icdata_ary_10_10_write_addr <= wr_index2[11..4]
    icdata_ary_10_10_write_data <= wrdata_f[67..34]
    icdata_ary_10_11_write_en <= (((wrreq_f & (~rst_tri_en)) & worden_f[2]) & (wr_index2[1..0] == lit(3, width: 2)))
    icdata_ary_10_11_write_addr <= wr_index2[11..4]
    icdata_ary_10_11_write_data <= wrdata_f[67..34]
    icdata_ary_11_00_write_en <= (((wrreq_f & (~rst_tri_en)) & worden_f[3]) & (wr_index3[1..0] == lit(0, width: 2)))
    icdata_ary_11_00_write_addr <= wr_index3[11..4]
    icdata_ary_11_00_write_data <= wrdata_f[33..0]
    icdata_ary_11_01_write_en <= (((wrreq_f & (~rst_tri_en)) & worden_f[3]) & (wr_index3[1..0] == lit(1, width: 2)))
    icdata_ary_11_01_write_addr <= wr_index3[11..4]
    icdata_ary_11_01_write_data <= wrdata_f[33..0]
    icdata_ary_11_10_write_en <= (((wrreq_f & (~rst_tri_en)) & worden_f[3]) & (wr_index3[1..0] == lit(2, width: 2)))
    icdata_ary_11_10_write_addr <= wr_index3[11..4]
    icdata_ary_11_10_write_data <= wrdata_f[33..0]
    icdata_ary_11_11_write_en <= (((wrreq_f & (~rst_tri_en)) & worden_f[3]) & (wr_index3[1..0] == lit(3, width: 2)))
    icdata_ary_11_11_write_addr <= wr_index3[11..4]
    icdata_ary_11_11_write_data <= wrdata_f[33..0]
    wrdata_reg_en <= (~sehold)
    wrdata_reg_si <= lit(0, width: 136)
    icd_fuse_repair_en <= lit(0, width: 2)
    icd_fuse_repair_value <= lit(0, width: 8)
    so <= lit(0, width: 1)
  end
end
