# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_l2t.v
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

# design/sys/iop/srams/rtl/bw_r_l2t.v:28 (fixed configuration)
class BwRL2t < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "bw_r_l2t"
  end

  output :so
  output :l2t_fuse_repair_value, width: 7
  output :l2t_fuse_repair_en, width: 2
  output :way_sel, width: 12
  output :way_sel_1, width: 12
  output :tag_way0, width: 28
  output :tag_way1, width: 28
  output :tag_way2, width: 28
  output :tag_way3, width: 28
  output :tag_way4, width: 28
  output :tag_way5, width: 28
  output :tag_way6, width: 28
  output :tag_way7, width: 28
  output :tag_way8, width: 28
  output :tag_way9, width: 28
  output :tag_way10, width: 28
  output :tag_way11, width: 28
  input :index, width: 10
  input :bist_index, width: 10
  input :rd_en
  input :bist_rd_en
  input :way, width: 12
  input :bist_way, width: 12
  input :wr_en
  input :bist_wr_en
  input :wrdata0, width: 28
  input :bist_wrdata0, width: 8
  input :wrdata1, width: 28
  input :bist_wrdata1, width: 8
  input :lkup_tag_d1, width: 27
  input :rclk
  input :fuse_l2t_wren
  input :fuse_l2t_rid, width: 6
  input :fuse_l2t_repair_value, width: 7
  input :fuse_l2t_repair_en, width: 2
  input :efc_sctag_fuse_clk1
  input :rst_tri_en
  input :si
  input :se
  input :arst_l
  input :sehold

  wire :wrdata0_d1_l, width: 28
  wire :wrdata1_d1_l, width: 28
  wire :gbl_red_bank_id, width: 12
  wire :red_reg_q_ab, width: 7
  wire :red_reg_q_89, width: 7
  wire :red_reg_q_67, width: 7
  wire :red_reg_q_45, width: 7
  wire :red_reg_q_01, width: 7
  wire :red_reg_q_23, width: 7
  wire :red_reg_enq_ab, width: 2
  wire :red_reg_enq_89, width: 2
  wire :red_reg_enq_67, width: 2
  wire :red_reg_enq_45, width: 2
  wire :red_reg_enq_01, width: 2
  wire :red_reg_enq_23, width: 2
  wire :wr_en_subbank, width: 6
  wire :tag_wrdata0_px2, width: 28
  wire :tag_wrdata1_px2, width: 28
  wire :subbank01_wayselect0
  wire :subbank01_wayselect1
  wire :subbank01_tag_way0, width: 28
  wire :subbank01_tag_way1, width: 28
  wire :subbank01_red_reg_q_array2, width: 7
  wire :subbank01_red_reg_enq_array2, width: 2
  wire :subbank01_way, width: 2
  wire :subbank01_bist_way, width: 2
  wire :subbank01_sin
  wire :subbank01_gbl_red_rid, width: 2
  wire :subbank01_gbl_red_bank_id_top
  wire :subbank01_gbl_red_bank_id_bottom
  wire :subbank01_gbl_red_wr_en
  wire :subbank45_wayselect0
  wire :subbank45_wayselect1
  wire :subbank45_tag_way0, width: 28
  wire :subbank45_tag_way1, width: 28
  wire :subbank45_red_reg_q_array2, width: 7
  wire :subbank45_red_reg_enq_array2, width: 2
  wire :subbank45_way, width: 2
  wire :subbank45_bist_way, width: 2
  wire :subbank45_sin
  wire :subbank45_gbl_red_rid, width: 2
  wire :subbank45_gbl_red_bank_id_top
  wire :subbank45_gbl_red_bank_id_bottom
  wire :subbank45_gbl_red_wr_en
  wire :subbank89_wayselect0
  wire :subbank89_wayselect1
  wire :subbank89_tag_way0, width: 28
  wire :subbank89_tag_way1, width: 28
  wire :subbank89_red_reg_q_array2, width: 7
  wire :subbank89_red_reg_enq_array2, width: 2
  wire :subbank89_way, width: 2
  wire :subbank89_bist_way, width: 2
  wire :subbank89_sin
  wire :subbank89_gbl_red_rid, width: 2
  wire :subbank89_gbl_red_bank_id_top
  wire :subbank89_gbl_red_bank_id_bottom
  wire :subbank89_gbl_red_wr_en
  wire :subbank23_wayselect0
  wire :subbank23_wayselect1
  wire :subbank23_tag_way0, width: 28
  wire :subbank23_tag_way1, width: 28
  wire :subbank23_red_reg_q_array2, width: 7
  wire :subbank23_red_reg_enq_array2, width: 2
  wire :subbank23_way, width: 2
  wire :subbank23_bist_way, width: 2
  wire :subbank23_sin
  wire :subbank23_gbl_red_rid, width: 2
  wire :subbank23_gbl_red_bank_id_top
  wire :subbank23_gbl_red_bank_id_bottom
  wire :subbank23_gbl_red_wr_en
  wire :subbank67_wayselect0
  wire :subbank67_wayselect1
  wire :subbank67_tag_way0, width: 28
  wire :subbank67_tag_way1, width: 28
  wire :subbank67_red_reg_q_array2, width: 7
  wire :subbank67_red_reg_enq_array2, width: 2
  wire :subbank67_way, width: 2
  wire :subbank67_bist_way, width: 2
  wire :subbank67_sin
  wire :subbank67_gbl_red_rid, width: 2
  wire :subbank67_gbl_red_bank_id_top
  wire :subbank67_gbl_red_bank_id_bottom
  wire :subbank67_gbl_red_wr_en
  wire :subbankab_wayselect0
  wire :subbankab_wayselect1
  wire :subbankab_tag_way0, width: 28
  wire :subbankab_tag_way1, width: 28
  wire :subbankab_red_reg_q_array2, width: 7
  wire :subbankab_red_reg_enq_array2, width: 2
  wire :subbankab_way, width: 2
  wire :subbankab_bist_way, width: 2
  wire :subbankab_sin
  wire :subbankab_gbl_red_rid, width: 2
  wire :subbankab_gbl_red_bank_id_top
  wire :subbankab_gbl_red_bank_id_bottom
  wire :subbankab_gbl_red_wr_en
  wire :gbl_red_bank_id_0_0
  wire :gbl_red_bank_id_1_1
  wire :gbl_red_bank_id_2_2
  wire :gbl_red_bank_id_3_3
  wire :gbl_red_bank_id_4_4
  wire :gbl_red_bank_id_5_5
  wire :gbl_red_bank_id_6_6
  wire :gbl_red_bank_id_7_7
  wire :gbl_red_bank_id_8_8
  wire :gbl_red_bank_id_9_9
  wire :gbl_red_bank_id_10_10
  wire :gbl_red_bank_id_11_11

  instance :subbank01, BwRL2tSubbank
  port [:subbank01, :wayselect0] => :subbank01_wayselect0
  port [:subbank01, :wayselect1] => :subbank01_wayselect1
  port [:subbank01, :tag_way0] => :subbank01_tag_way0
  port [:subbank01, :tag_way1] => :subbank01_tag_way1
  port [:subbank01, :red_reg_q_array2] => :subbank01_red_reg_q_array2
  port [:subbank01, :red_reg_enq_array2] => :subbank01_red_reg_enq_array2
  port :index => [:subbank01, :index]
  port :bist_index => [:subbank01, :bist_index]
  port :wr_en => [:subbank01, :wr_en]
  port :bist_wr_en => [:subbank01, :bist_wr_en]
  port :rd_en => [:subbank01, :rd_en]
  port :bist_rd_en => [:subbank01, :bist_rd_en]
  port :subbank01_way => [:subbank01, :way]
  port :subbank01_bist_way => [:subbank01, :bist_way]
  port :wrdata0_d1_l => [:subbank01, :wd_b_l]
  port :lkup_tag_d1 => [:subbank01, :lkuptag]
  port :rclk => [:subbank01, :rclk]
  port :sehold => [:subbank01, :sehold]
  port :se => [:subbank01, :se]
  port :subbank01_sin => [:subbank01, :sin]
  port :rst_tri_en => [:subbank01, :rst_tri_en]
  port :arst_l => [:subbank01, :arst_l]
  port :subbank01_gbl_red_rid => [:subbank01, :gbl_red_rid]
  port :fuse_l2t_repair_en => [:subbank01, :gbl_red_reg_en]
  port :fuse_l2t_repair_value => [:subbank01, :gbl_red_reg_d]
  port :efc_sctag_fuse_clk1 => [:subbank01, :fclk1]
  port :subbank01_gbl_red_bank_id_top => [:subbank01, :gbl_red_bank_id_top]
  port :subbank01_gbl_red_bank_id_bottom => [:subbank01, :gbl_red_bank_id_bottom]
  port :subbank01_gbl_red_wr_en => [:subbank01, :gbl_red_wr_en]

  instance :subbank45, BwRL2tSubbank
  port [:subbank45, :wayselect0] => :subbank45_wayselect0
  port [:subbank45, :wayselect1] => :subbank45_wayselect1
  port [:subbank45, :tag_way0] => :subbank45_tag_way0
  port [:subbank45, :tag_way1] => :subbank45_tag_way1
  port [:subbank45, :red_reg_q_array2] => :subbank45_red_reg_q_array2
  port [:subbank45, :red_reg_enq_array2] => :subbank45_red_reg_enq_array2
  port :index => [:subbank45, :index]
  port :bist_index => [:subbank45, :bist_index]
  port :wr_en => [:subbank45, :wr_en]
  port :bist_wr_en => [:subbank45, :bist_wr_en]
  port :rd_en => [:subbank45, :rd_en]
  port :bist_rd_en => [:subbank45, :bist_rd_en]
  port :subbank45_way => [:subbank45, :way]
  port :subbank45_bist_way => [:subbank45, :bist_way]
  port :wrdata0_d1_l => [:subbank45, :wd_b_l]
  port :lkup_tag_d1 => [:subbank45, :lkuptag]
  port :rclk => [:subbank45, :rclk]
  port :sehold => [:subbank45, :sehold]
  port :se => [:subbank45, :se]
  port :subbank45_sin => [:subbank45, :sin]
  port :rst_tri_en => [:subbank45, :rst_tri_en]
  port :arst_l => [:subbank45, :arst_l]
  port :subbank45_gbl_red_rid => [:subbank45, :gbl_red_rid]
  port :fuse_l2t_repair_en => [:subbank45, :gbl_red_reg_en]
  port :fuse_l2t_repair_value => [:subbank45, :gbl_red_reg_d]
  port :efc_sctag_fuse_clk1 => [:subbank45, :fclk1]
  port :subbank45_gbl_red_bank_id_top => [:subbank45, :gbl_red_bank_id_top]
  port :subbank45_gbl_red_bank_id_bottom => [:subbank45, :gbl_red_bank_id_bottom]
  port :subbank45_gbl_red_wr_en => [:subbank45, :gbl_red_wr_en]

  instance :subbank89, BwRL2tSubbank
  port [:subbank89, :wayselect0] => :subbank89_wayselect0
  port [:subbank89, :wayselect1] => :subbank89_wayselect1
  port [:subbank89, :tag_way0] => :subbank89_tag_way0
  port [:subbank89, :tag_way1] => :subbank89_tag_way1
  port [:subbank89, :red_reg_q_array2] => :subbank89_red_reg_q_array2
  port [:subbank89, :red_reg_enq_array2] => :subbank89_red_reg_enq_array2
  port :index => [:subbank89, :index]
  port :bist_index => [:subbank89, :bist_index]
  port :wr_en => [:subbank89, :wr_en]
  port :bist_wr_en => [:subbank89, :bist_wr_en]
  port :rd_en => [:subbank89, :rd_en]
  port :bist_rd_en => [:subbank89, :bist_rd_en]
  port :subbank89_way => [:subbank89, :way]
  port :subbank89_bist_way => [:subbank89, :bist_way]
  port :wrdata0_d1_l => [:subbank89, :wd_b_l]
  port :lkup_tag_d1 => [:subbank89, :lkuptag]
  port :rclk => [:subbank89, :rclk]
  port :sehold => [:subbank89, :sehold]
  port :se => [:subbank89, :se]
  port :subbank89_sin => [:subbank89, :sin]
  port :rst_tri_en => [:subbank89, :rst_tri_en]
  port :arst_l => [:subbank89, :arst_l]
  port :subbank89_gbl_red_rid => [:subbank89, :gbl_red_rid]
  port :fuse_l2t_repair_en => [:subbank89, :gbl_red_reg_en]
  port :fuse_l2t_repair_value => [:subbank89, :gbl_red_reg_d]
  port :efc_sctag_fuse_clk1 => [:subbank89, :fclk1]
  port :subbank89_gbl_red_bank_id_top => [:subbank89, :gbl_red_bank_id_top]
  port :subbank89_gbl_red_bank_id_bottom => [:subbank89, :gbl_red_bank_id_bottom]
  port :subbank89_gbl_red_wr_en => [:subbank89, :gbl_red_wr_en]

  instance :subbank23, BwRL2tSubbank
  port [:subbank23, :wayselect0] => :subbank23_wayselect0
  port [:subbank23, :wayselect1] => :subbank23_wayselect1
  port [:subbank23, :tag_way0] => :subbank23_tag_way0
  port [:subbank23, :tag_way1] => :subbank23_tag_way1
  port [:subbank23, :red_reg_q_array2] => :subbank23_red_reg_q_array2
  port [:subbank23, :red_reg_enq_array2] => :subbank23_red_reg_enq_array2
  port :index => [:subbank23, :index]
  port :bist_index => [:subbank23, :bist_index]
  port :wr_en => [:subbank23, :wr_en]
  port :bist_wr_en => [:subbank23, :bist_wr_en]
  port :rd_en => [:subbank23, :rd_en]
  port :bist_rd_en => [:subbank23, :bist_rd_en]
  port :subbank23_way => [:subbank23, :way]
  port :subbank23_bist_way => [:subbank23, :bist_way]
  port :wrdata1_d1_l => [:subbank23, :wd_b_l]
  port :lkup_tag_d1 => [:subbank23, :lkuptag]
  port :rclk => [:subbank23, :rclk]
  port :sehold => [:subbank23, :sehold]
  port :se => [:subbank23, :se]
  port :subbank23_sin => [:subbank23, :sin]
  port :rst_tri_en => [:subbank23, :rst_tri_en]
  port :arst_l => [:subbank23, :arst_l]
  port :subbank23_gbl_red_rid => [:subbank23, :gbl_red_rid]
  port :fuse_l2t_repair_en => [:subbank23, :gbl_red_reg_en]
  port :fuse_l2t_repair_value => [:subbank23, :gbl_red_reg_d]
  port :efc_sctag_fuse_clk1 => [:subbank23, :fclk1]
  port :subbank23_gbl_red_bank_id_top => [:subbank23, :gbl_red_bank_id_top]
  port :subbank23_gbl_red_bank_id_bottom => [:subbank23, :gbl_red_bank_id_bottom]
  port :subbank23_gbl_red_wr_en => [:subbank23, :gbl_red_wr_en]

  instance :subbank67, BwRL2tSubbank
  port [:subbank67, :wayselect0] => :subbank67_wayselect0
  port [:subbank67, :wayselect1] => :subbank67_wayselect1
  port [:subbank67, :tag_way0] => :subbank67_tag_way0
  port [:subbank67, :tag_way1] => :subbank67_tag_way1
  port [:subbank67, :red_reg_q_array2] => :subbank67_red_reg_q_array2
  port [:subbank67, :red_reg_enq_array2] => :subbank67_red_reg_enq_array2
  port :index => [:subbank67, :index]
  port :bist_index => [:subbank67, :bist_index]
  port :wr_en => [:subbank67, :wr_en]
  port :bist_wr_en => [:subbank67, :bist_wr_en]
  port :rd_en => [:subbank67, :rd_en]
  port :bist_rd_en => [:subbank67, :bist_rd_en]
  port :subbank67_way => [:subbank67, :way]
  port :subbank67_bist_way => [:subbank67, :bist_way]
  port :wrdata1_d1_l => [:subbank67, :wd_b_l]
  port :lkup_tag_d1 => [:subbank67, :lkuptag]
  port :rclk => [:subbank67, :rclk]
  port :sehold => [:subbank67, :sehold]
  port :se => [:subbank67, :se]
  port :subbank67_sin => [:subbank67, :sin]
  port :rst_tri_en => [:subbank67, :rst_tri_en]
  port :arst_l => [:subbank67, :arst_l]
  port :subbank67_gbl_red_rid => [:subbank67, :gbl_red_rid]
  port :fuse_l2t_repair_en => [:subbank67, :gbl_red_reg_en]
  port :fuse_l2t_repair_value => [:subbank67, :gbl_red_reg_d]
  port :efc_sctag_fuse_clk1 => [:subbank67, :fclk1]
  port :subbank67_gbl_red_bank_id_top => [:subbank67, :gbl_red_bank_id_top]
  port :subbank67_gbl_red_bank_id_bottom => [:subbank67, :gbl_red_bank_id_bottom]
  port :subbank67_gbl_red_wr_en => [:subbank67, :gbl_red_wr_en]

  instance :subbankab, BwRL2tSubbank
  port [:subbankab, :wayselect0] => :subbankab_wayselect0
  port [:subbankab, :wayselect1] => :subbankab_wayselect1
  port [:subbankab, :tag_way0] => :subbankab_tag_way0
  port [:subbankab, :tag_way1] => :subbankab_tag_way1
  port [:subbankab, :red_reg_q_array2] => :subbankab_red_reg_q_array2
  port [:subbankab, :red_reg_enq_array2] => :subbankab_red_reg_enq_array2
  port :index => [:subbankab, :index]
  port :bist_index => [:subbankab, :bist_index]
  port :wr_en => [:subbankab, :wr_en]
  port :bist_wr_en => [:subbankab, :bist_wr_en]
  port :rd_en => [:subbankab, :rd_en]
  port :bist_rd_en => [:subbankab, :bist_rd_en]
  port :subbankab_way => [:subbankab, :way]
  port :subbankab_bist_way => [:subbankab, :bist_way]
  port :wrdata1_d1_l => [:subbankab, :wd_b_l]
  port :lkup_tag_d1 => [:subbankab, :lkuptag]
  port :rclk => [:subbankab, :rclk]
  port :sehold => [:subbankab, :sehold]
  port :se => [:subbankab, :se]
  port :subbankab_sin => [:subbankab, :sin]
  port :rst_tri_en => [:subbankab, :rst_tri_en]
  port :arst_l => [:subbankab, :arst_l]
  port :subbankab_gbl_red_rid => [:subbankab, :gbl_red_rid]
  port :fuse_l2t_repair_en => [:subbankab, :gbl_red_reg_en]
  port :fuse_l2t_repair_value => [:subbankab, :gbl_red_reg_d]
  port :efc_sctag_fuse_clk1 => [:subbankab, :fclk1]
  port :subbankab_gbl_red_bank_id_top => [:subbankab, :gbl_red_bank_id_top]
  port :subbankab_gbl_red_bank_id_bottom => [:subbankab, :gbl_red_bank_id_bottom]
  port :subbankab_gbl_red_wr_en => [:subbankab, :gbl_red_wr_en]

  sequential clock: :rclk do
    wrdata0_d1_l <= mux(sehold, wrdata0_d1_l, (~tag_wrdata0_px2))
    wrdata1_d1_l <= mux(sehold, wrdata1_d1_l, (~tag_wrdata1_px2))
  end

  behavior do
    tag_wrdata0_px2 <= mux(bist_wr_en, cat(bist_wrdata0[3..0], bist_wrdata0.replicate(3)), wrdata0)
    tag_wrdata1_px2 <= mux(bist_wr_en, cat(bist_wrdata1[3..0], bist_wrdata1.replicate(3)), wrdata1)
    way_sel_1 <= way_sel
    l2t_fuse_repair_value <= case_expr(gbl_red_bank_id, {
      1 => cat(red_reg_enq_01, red_reg_q_01)[6..0],
      2 => cat(red_reg_enq_01, red_reg_q_01)[6..0],
      4 => cat(red_reg_enq_23, red_reg_q_23)[6..0],
      8 => cat(red_reg_enq_23, red_reg_q_23)[6..0],
      16 => cat(red_reg_enq_45, red_reg_q_45)[6..0],
      32 => cat(red_reg_enq_45, red_reg_q_45)[6..0],
      64 => cat(red_reg_enq_67, red_reg_q_67)[6..0],
      128 => cat(red_reg_enq_67, red_reg_q_67)[6..0],
      0x100 => cat(red_reg_enq_89, red_reg_q_89)[6..0],
      0x200 => cat(red_reg_enq_89, red_reg_q_89)[6..0],
      0x400 => cat(red_reg_enq_ab, red_reg_q_ab)[6..0],
      0x800 => cat(red_reg_enq_ab, red_reg_q_ab)[6..0]
    }, default: lit(0, width: 7), width: 7)
    l2t_fuse_repair_en <= case_expr(gbl_red_bank_id, {
      1 => cat(red_reg_enq_01, red_reg_q_01)[8..7],
      2 => cat(red_reg_enq_01, red_reg_q_01)[8..7],
      4 => cat(red_reg_enq_23, red_reg_q_23)[8..7],
      8 => cat(red_reg_enq_23, red_reg_q_23)[8..7],
      16 => cat(red_reg_enq_45, red_reg_q_45)[8..7],
      32 => cat(red_reg_enq_45, red_reg_q_45)[8..7],
      64 => cat(red_reg_enq_67, red_reg_q_67)[8..7],
      128 => cat(red_reg_enq_67, red_reg_q_67)[8..7],
      0x100 => cat(red_reg_enq_89, red_reg_q_89)[8..7],
      0x200 => cat(red_reg_enq_89, red_reg_q_89)[8..7],
      0x400 => cat(red_reg_enq_ab, red_reg_q_ab)[8..7],
      0x800 => cat(red_reg_enq_ab, red_reg_q_ab)[8..7]
    }, default: lit(0, width: 2), width: 2)
    tag_way0 <= subbank01_tag_way0
    tag_way1 <= subbank01_tag_way1
    red_reg_q_01 <= subbank01_red_reg_q_array2
    red_reg_enq_01 <= subbank01_red_reg_enq_array2
    subbank01_way <= way[1..0]
    subbank01_bist_way <= bist_way[1..0]
    subbank01_sin <= lit(0, width: 1)
    subbank01_gbl_red_rid <= fuse_l2t_rid[1..0]
    subbank01_gbl_red_bank_id_top <= gbl_red_bank_id_0_0
    subbank01_gbl_red_bank_id_bottom <= gbl_red_bank_id_1_1
    subbank01_gbl_red_wr_en <= fuse_l2t_wren
    tag_way4 <= subbank45_tag_way0
    tag_way5 <= subbank45_tag_way1
    red_reg_q_45 <= subbank45_red_reg_q_array2
    red_reg_enq_45 <= subbank45_red_reg_enq_array2
    subbank45_way <= way[5..4]
    subbank45_bist_way <= bist_way[5..4]
    subbank45_sin <= lit(0, width: 1)
    subbank45_gbl_red_rid <= fuse_l2t_rid[1..0]
    subbank45_gbl_red_bank_id_top <= gbl_red_bank_id_4_4
    subbank45_gbl_red_bank_id_bottom <= gbl_red_bank_id_5_5
    subbank45_gbl_red_wr_en <= fuse_l2t_wren
    tag_way8 <= subbank89_tag_way0
    tag_way9 <= subbank89_tag_way1
    red_reg_q_89 <= subbank89_red_reg_q_array2
    red_reg_enq_89 <= subbank89_red_reg_enq_array2
    subbank89_way <= way[9..8]
    subbank89_bist_way <= bist_way[9..8]
    subbank89_sin <= lit(0, width: 1)
    subbank89_gbl_red_rid <= fuse_l2t_rid[1..0]
    subbank89_gbl_red_bank_id_top <= gbl_red_bank_id_8_8
    subbank89_gbl_red_bank_id_bottom <= gbl_red_bank_id_9_9
    subbank89_gbl_red_wr_en <= fuse_l2t_wren
    tag_way2 <= subbank23_tag_way0
    tag_way3 <= subbank23_tag_way1
    red_reg_q_23 <= subbank23_red_reg_q_array2
    red_reg_enq_23 <= subbank23_red_reg_enq_array2
    subbank23_way <= way[3..2]
    subbank23_bist_way <= bist_way[3..2]
    subbank23_sin <= lit(0, width: 1)
    subbank23_gbl_red_rid <= fuse_l2t_rid[1..0]
    subbank23_gbl_red_bank_id_top <= gbl_red_bank_id_2_2
    subbank23_gbl_red_bank_id_bottom <= gbl_red_bank_id_3_3
    subbank23_gbl_red_wr_en <= fuse_l2t_wren
    tag_way6 <= subbank67_tag_way0
    tag_way7 <= subbank67_tag_way1
    red_reg_q_67 <= subbank67_red_reg_q_array2
    red_reg_enq_67 <= subbank67_red_reg_enq_array2
    subbank67_way <= way[7..6]
    subbank67_bist_way <= bist_way[7..6]
    subbank67_sin <= lit(0, width: 1)
    subbank67_gbl_red_rid <= fuse_l2t_rid[1..0]
    subbank67_gbl_red_bank_id_top <= gbl_red_bank_id_6_6
    subbank67_gbl_red_bank_id_bottom <= gbl_red_bank_id_7_7
    subbank67_gbl_red_wr_en <= fuse_l2t_wren
    tag_way10 <= subbankab_tag_way0
    tag_way11 <= subbankab_tag_way1
    red_reg_q_ab <= subbankab_red_reg_q_array2
    red_reg_enq_ab <= subbankab_red_reg_enq_array2
    subbankab_way <= way[11..10]
    subbankab_bist_way <= bist_way[11..10]
    subbankab_sin <= lit(0, width: 1)
    subbankab_gbl_red_rid <= fuse_l2t_rid[1..0]
    subbankab_gbl_red_bank_id_top <= gbl_red_bank_id_10_10
    subbankab_gbl_red_bank_id_bottom <= gbl_red_bank_id_11_11
    subbankab_gbl_red_wr_en <= fuse_l2t_wren
    gbl_red_bank_id_0_0 <= (fuse_l2t_rid[5..2] == lit(0, width: 4))
    gbl_red_bank_id_1_1 <= (fuse_l2t_rid[5..2] == lit(1, width: 4))
    gbl_red_bank_id_2_2 <= (fuse_l2t_rid[5..2] == lit(2, width: 4))
    gbl_red_bank_id_3_3 <= (fuse_l2t_rid[5..2] == lit(3, width: 4))
    gbl_red_bank_id_4_4 <= (fuse_l2t_rid[5..2] == lit(4, width: 4))
    gbl_red_bank_id_5_5 <= (fuse_l2t_rid[5..2] == lit(5, width: 4))
    gbl_red_bank_id_6_6 <= (fuse_l2t_rid[5..2] == lit(6, width: 4))
    gbl_red_bank_id_7_7 <= (fuse_l2t_rid[5..2] == lit(7, width: 4))
    gbl_red_bank_id_8_8 <= (fuse_l2t_rid[5..2] == lit(8, width: 4))
    gbl_red_bank_id_9_9 <= (fuse_l2t_rid[5..2] == lit(9, width: 4))
    gbl_red_bank_id_10_10 <= (fuse_l2t_rid[5..2] == lit(10, width: 4))
    gbl_red_bank_id_11_11 <= (fuse_l2t_rid[5..2] == lit(11, width: 4))
    gbl_red_bank_id <= cat(
      gbl_red_bank_id_11_11, gbl_red_bank_id_10_10, gbl_red_bank_id_9_9, gbl_red_bank_id_8_8,
      gbl_red_bank_id_7_7, gbl_red_bank_id_6_6, gbl_red_bank_id_5_5, gbl_red_bank_id_4_4,
      gbl_red_bank_id_3_3, gbl_red_bank_id_2_2, gbl_red_bank_id_1_1, gbl_red_bank_id_0_0
    )
    wr_en_subbank <= cat(fuse_l2t_wren, fuse_l2t_wren, fuse_l2t_wren, fuse_l2t_wren, fuse_l2t_wren, fuse_l2t_wren)
    way_sel <= cat(
      subbankab_wayselect1, subbankab_wayselect0, subbank89_wayselect1, subbank89_wayselect0,
      subbank67_wayselect1, subbank67_wayselect0, subbank45_wayselect1, subbank45_wayselect0,
      subbank23_wayselect1, subbank23_wayselect0, subbank01_wayselect1, subbank01_wayselect0
    )
    so <= lit(0, width: 1)
  end
end
