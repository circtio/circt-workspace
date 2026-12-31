# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_cth_dp.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/spc/tlu/rtl/tlu_cth_dp.v:35 (fixed configuration)
class TluCthDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_cth_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :tcu_dectest
  input :tcu_muxtest
  input :tcu_scan_en_wmr
  input :spc_aclk_wmr
  input :wmr_scan_in
  input :lsu_rngf_cdbus, width: 9
  input :cxi_wr_int_dis, width: 8
  input :cxi_int_dis_vec, width: 6
  input :asi_wr_int_rec, width: 8
  input :asi_rd_inc_vec_2, width: 8
  input :asi_int_rec_mux_sel_in, width: 3
  input :asi_rd_int_rec
  input :asi_rd_inc_vec
  input :asi_wr_any_int_rec
  input :asi_wr_data, width: 64
  input :asi_rd_stage_1
  input :dfd_asi_data, width: 48
  input :dfd_asi_desr, width: 19
  output :scan_out
  output :wmr_scan_out
  output :cth_wr_data, width: 62
  output :cth_asi_data, width: 64
  output :cth_irl_cleared, width: 64

  wire :clk
  wire :en
  wire :stop
  wire :test
  wire :pce_ov
  wire :se
  wire :siclk
  wire :soclk
  wire :irl_en, width: 8
  wire :any_irl_en_0_2
  wire :any_irl_en_3_5
  wire :any_irl_en_6_7
  wire :any_irl_en
  wire :interrupt_receive7_lat_wmr_scanin
  wire :interrupt_receive7_lat_wmr_scanout
  wire :int_dis, width: 64
  wire :int_rec, width: 64
  wire :inc_vec, width: 64
  wire :int_rec7, width: 64
  wire :interrupt_receive6_lat_wmr_scanin
  wire :interrupt_receive6_lat_wmr_scanout
  wire :int_rec6, width: 64
  wire :interrupt_receive5_lat_wmr_scanin
  wire :interrupt_receive5_lat_wmr_scanout
  wire :int_rec5, width: 64
  wire :interrupt_receive4_lat_wmr_scanin
  wire :interrupt_receive4_lat_wmr_scanout
  wire :int_rec4, width: 64
  wire :interrupt_receive3_lat_wmr_scanin
  wire :interrupt_receive3_lat_wmr_scanout
  wire :int_rec3, width: 64
  wire :interrupt_receive2_lat_wmr_scanin
  wire :interrupt_receive2_lat_wmr_scanout
  wire :int_rec2, width: 64
  wire :interrupt_receive1_lat_wmr_scanin
  wire :interrupt_receive1_lat_wmr_scanout
  wire :int_rec1, width: 64
  wire :interrupt_receive0_lat_wmr_scanin
  wire :interrupt_receive0_lat_wmr_scanout
  wire :int_rec0, width: 64
  wire :int_rec_mux_sel_lat_scanin
  wire :int_rec_mux_sel_lat_scanout
  wire :int_rec_mux_sel, width: 3
  wire :rngf_cdbus_unused, width: 5
  wire :int_rec_muxed, width: 64
  wire :ivr_63_56, width: 3
  wire :ivr_55_48, width: 3
  wire :ivr_47_40, width: 3
  wire :ivr_39_32, width: 3
  wire :ivr_31_24, width: 3
  wire :ivr_23_16, width: 3
  wire :ivr_15_08, width: 3
  wire :ivr_07_00, width: 3
  wire :ivl_sel, width: 28
  wire :incoming_vector_mux_sel, width: 7
  wire :incoming_vector_in, width: 6
  wire :incoming_vector_lat_scanin
  wire :incoming_vector_lat_scanout
  wire :incoming_vector, width: 6
  wire :dec_inc_vec_first, width: 8
  wire :dec_inc_vec, width: 64
  wire :int_rec_muxed_, width: 64
  wire :int_rec_dis_muxed, width: 64
  wire :wr_int_rec
  wire :rd_inc_vec_2
  wire :set_clear_same_thread
  wire :s_c_idvw_irw_
  wire :s_c_idvw_irw
  wire :s_c_idvw_ivr_
  wire :s_c_idvw_ivr
  wire :neither_match
  wire :tcu_muxtest_rep0
  wire :dec_int_dis_first, width: 8
  wire :tcu_muxtest_rep1
  wire :dec_int_dis, width: 64
  wire :asi_lat_scanin
  wire :asi_lat_scanout
  wire :asi_data, width: 64
  wire :irl_cleared_lat_scanin
  wire :irl_cleared_lat_scanout
  wire :clk_control_buf_din, width: 4
  wire :clk_control_buf_dout, width: 4
  wire :irl_en_or_dout, width: 8
  wire :any_irl_0_2_en_or_din0
  wire :any_irl_0_2_en_or_din1
  wire :any_irl_0_2_en_or_din2
  wire :any_irl_3_5_en_or_din0
  wire :any_irl_3_5_en_or_din1
  wire :any_irl_3_5_en_or_din2
  wire :any_irl_6_7_en_or_din0
  wire :any_irl_6_7_en_or_din1
  wire :interrupt_receive7_lat_sel0
  wire :interrupt_receive7_lat_sel1
  wire :interrupt_receive7_lat_en
  wire :interrupt_receive7_lat_dout, width: 64
  wire :interrupt_receive6_lat_sel0
  wire :interrupt_receive6_lat_sel1
  wire :interrupt_receive6_lat_en
  wire :interrupt_receive6_lat_dout, width: 64
  wire :interrupt_receive5_lat_sel0
  wire :interrupt_receive5_lat_sel1
  wire :interrupt_receive5_lat_en
  wire :interrupt_receive5_lat_dout, width: 64
  wire :interrupt_receive4_lat_sel0
  wire :interrupt_receive4_lat_sel1
  wire :interrupt_receive4_lat_en
  wire :interrupt_receive4_lat_dout, width: 64
  wire :interrupt_receive3_lat_sel0
  wire :interrupt_receive3_lat_sel1
  wire :interrupt_receive3_lat_en
  wire :interrupt_receive3_lat_dout, width: 64
  wire :interrupt_receive2_lat_sel0
  wire :interrupt_receive2_lat_sel1
  wire :interrupt_receive2_lat_en
  wire :interrupt_receive2_lat_dout, width: 64
  wire :interrupt_receive1_lat_sel0
  wire :interrupt_receive1_lat_sel1
  wire :interrupt_receive1_lat_en
  wire :interrupt_receive1_lat_dout, width: 64
  wire :interrupt_receive0_lat_sel0
  wire :interrupt_receive0_lat_sel1
  wire :interrupt_receive0_lat_en
  wire :interrupt_receive0_lat_dout, width: 64
  wire :int_rec_mux_sel_lat_din0, width: 3
  wire :int_rec_mux_sel_lat_sel0
  wire :int_rec_mux_sel_lat_en
  wire :int_rec_mux_sel_lat_dout, width: 3
  wire :int_rec_mux_dout, width: 64
  wire :wr_data_buf_din, width: 62
  wire :wr_data_buf_dout, width: 62
  wire :int_rec_and_din1, width: 64
  wire :int_rec_and_dout, width: 64
  wire :ivr_63_56_mux_din0, width: 3
  wire :ivr_63_56_mux_din1, width: 3
  wire :ivr_63_56_mux_din2, width: 3
  wire :ivr_63_56_mux_din3, width: 3
  wire :ivr_63_56_mux_din4, width: 3
  wire :ivr_63_56_mux_din5, width: 3
  wire :ivr_63_56_mux_din6, width: 3
  wire :ivr_63_56_mux_din7, width: 3
  wire :ivr_63_56_mux_sel0
  wire :ivr_63_56_mux_sel1
  wire :ivr_63_56_mux_sel2
  wire :ivr_63_56_mux_sel3
  wire :ivr_63_56_mux_sel4
  wire :ivr_63_56_mux_sel5
  wire :ivr_63_56_mux_sel6
  wire :ivr_63_56_mux_dout, width: 3
  wire :ivr_55_48_mux_din0, width: 3
  wire :ivr_55_48_mux_din1, width: 3
  wire :ivr_55_48_mux_din2, width: 3
  wire :ivr_55_48_mux_din3, width: 3
  wire :ivr_55_48_mux_din4, width: 3
  wire :ivr_55_48_mux_din5, width: 3
  wire :ivr_55_48_mux_din6, width: 3
  wire :ivr_55_48_mux_din7, width: 3
  wire :ivr_55_48_mux_sel0
  wire :ivr_55_48_mux_sel1
  wire :ivr_55_48_mux_sel2
  wire :ivr_55_48_mux_sel3
  wire :ivr_55_48_mux_sel4
  wire :ivr_55_48_mux_sel5
  wire :ivr_55_48_mux_sel6
  wire :ivr_55_48_mux_dout, width: 3
  wire :ivr_47_40_mux_din0, width: 3
  wire :ivr_47_40_mux_din1, width: 3
  wire :ivr_47_40_mux_din2, width: 3
  wire :ivr_47_40_mux_din3, width: 3
  wire :ivr_47_40_mux_din4, width: 3
  wire :ivr_47_40_mux_din5, width: 3
  wire :ivr_47_40_mux_din6, width: 3
  wire :ivr_47_40_mux_din7, width: 3
  wire :ivr_47_40_mux_sel0
  wire :ivr_47_40_mux_sel1
  wire :ivr_47_40_mux_sel2
  wire :ivr_47_40_mux_sel3
  wire :ivr_47_40_mux_sel4
  wire :ivr_47_40_mux_sel5
  wire :ivr_47_40_mux_sel6
  wire :ivr_47_40_mux_dout, width: 3
  wire :ivr_39_32_mux_din0, width: 3
  wire :ivr_39_32_mux_din1, width: 3
  wire :ivr_39_32_mux_din2, width: 3
  wire :ivr_39_32_mux_din3, width: 3
  wire :ivr_39_32_mux_din4, width: 3
  wire :ivr_39_32_mux_din5, width: 3
  wire :ivr_39_32_mux_din6, width: 3
  wire :ivr_39_32_mux_din7, width: 3
  wire :ivr_39_32_mux_sel0
  wire :ivr_39_32_mux_sel1
  wire :ivr_39_32_mux_sel2
  wire :ivr_39_32_mux_sel3
  wire :ivr_39_32_mux_sel4
  wire :ivr_39_32_mux_sel5
  wire :ivr_39_32_mux_sel6
  wire :ivr_39_32_mux_dout, width: 3
  wire :ivr_31_24_mux_din0, width: 3
  wire :ivr_31_24_mux_din1, width: 3
  wire :ivr_31_24_mux_din2, width: 3
  wire :ivr_31_24_mux_din3, width: 3
  wire :ivr_31_24_mux_din4, width: 3
  wire :ivr_31_24_mux_din5, width: 3
  wire :ivr_31_24_mux_din6, width: 3
  wire :ivr_31_24_mux_din7, width: 3
  wire :ivr_31_24_mux_sel0
  wire :ivr_31_24_mux_sel1
  wire :ivr_31_24_mux_sel2
  wire :ivr_31_24_mux_sel3
  wire :ivr_31_24_mux_sel4
  wire :ivr_31_24_mux_sel5
  wire :ivr_31_24_mux_sel6
  wire :ivr_31_24_mux_dout, width: 3
  wire :ivr_23_16_mux_din0, width: 3
  wire :ivr_23_16_mux_din1, width: 3
  wire :ivr_23_16_mux_din2, width: 3
  wire :ivr_23_16_mux_din3, width: 3
  wire :ivr_23_16_mux_din4, width: 3
  wire :ivr_23_16_mux_din5, width: 3
  wire :ivr_23_16_mux_din6, width: 3
  wire :ivr_23_16_mux_din7, width: 3
  wire :ivr_23_16_mux_sel0
  wire :ivr_23_16_mux_sel1
  wire :ivr_23_16_mux_sel2
  wire :ivr_23_16_mux_sel3
  wire :ivr_23_16_mux_sel4
  wire :ivr_23_16_mux_sel5
  wire :ivr_23_16_mux_sel6
  wire :ivr_23_16_mux_dout, width: 3
  wire :ivr_15_08_mux_din0, width: 3
  wire :ivr_15_08_mux_din1, width: 3
  wire :ivr_15_08_mux_din2, width: 3
  wire :ivr_15_08_mux_din3, width: 3
  wire :ivr_15_08_mux_din4, width: 3
  wire :ivr_15_08_mux_din5, width: 3
  wire :ivr_15_08_mux_din6, width: 3
  wire :ivr_15_08_mux_din7, width: 3
  wire :ivr_15_08_mux_sel0
  wire :ivr_15_08_mux_sel1
  wire :ivr_15_08_mux_sel2
  wire :ivr_15_08_mux_sel3
  wire :ivr_15_08_mux_sel4
  wire :ivr_15_08_mux_sel5
  wire :ivr_15_08_mux_sel6
  wire :ivr_15_08_mux_dout, width: 3
  wire :ivr_07_00_mux_din0, width: 3
  wire :ivr_07_00_mux_din1, width: 3
  wire :ivr_07_00_mux_din2, width: 3
  wire :ivr_07_00_mux_din3, width: 3
  wire :ivr_07_00_mux_din4, width: 3
  wire :ivr_07_00_mux_din5, width: 3
  wire :ivr_07_00_mux_din6, width: 3
  wire :ivr_07_00_mux_din7, width: 3
  wire :ivr_07_00_mux_sel0
  wire :ivr_07_00_mux_sel1
  wire :ivr_07_00_mux_sel2
  wire :ivr_07_00_mux_sel3
  wire :ivr_07_00_mux_sel4
  wire :ivr_07_00_mux_sel5
  wire :ivr_07_00_mux_sel6
  wire :ivr_07_00_mux_dout, width: 3
  wire :ivr_nor_din0, width: 28
  wire :ivr_nor_din1, width: 28
  wire :ivr_nor_dout, width: 28
  wire :ivr_nand_din0, width: 7
  wire :ivr_nand_din1, width: 7
  wire :ivr_nand_din2, width: 7
  wire :ivr_nand_din3, width: 7
  wire :ivr_nand_dout, width: 7
  wire :incoming_vector_mux_din0, width: 6
  wire :incoming_vector_mux_din1, width: 6
  wire :incoming_vector_mux_din2, width: 6
  wire :incoming_vector_mux_din3, width: 6
  wire :incoming_vector_mux_din4, width: 6
  wire :incoming_vector_mux_din5, width: 6
  wire :incoming_vector_mux_din6, width: 6
  wire :incoming_vector_mux_din7, width: 6
  wire :incoming_vector_mux_sel0
  wire :incoming_vector_mux_sel1
  wire :incoming_vector_mux_sel2
  wire :incoming_vector_mux_sel3
  wire :incoming_vector_mux_sel4
  wire :incoming_vector_mux_sel5
  wire :incoming_vector_mux_sel6
  wire :incoming_vector_mux_dout, width: 6
  wire :incoming_vector_lat_dout, width: 6
  wire :enc_inc_vec_first_mux_din0, width: 8
  wire :enc_inc_vec_first_mux_din1, width: 8
  wire :enc_inc_vec_first_mux_din2, width: 8
  wire :enc_inc_vec_first_mux_din3, width: 8
  wire :enc_inc_vec_first_mux_din4, width: 8
  wire :enc_inc_vec_first_mux_din5, width: 8
  wire :enc_inc_vec_first_mux_din6, width: 8
  wire :enc_inc_vec_first_mux_din7, width: 8
  wire :enc_inc_vec_first_mux_sel, width: 3
  wire :enc_inc_vec_first_mux_dout, width: 8
  wire :dec_inc_vec_mux_din0, width: 64
  wire :dec_inc_vec_mux_din1, width: 64
  wire :dec_inc_vec_mux_din2, width: 64
  wire :dec_inc_vec_mux_din3, width: 64
  wire :dec_inc_vec_mux_din4, width: 64
  wire :dec_inc_vec_mux_din5, width: 64
  wire :dec_inc_vec_mux_din6, width: 64
  wire :dec_inc_vec_mux_din7, width: 64
  wire :dec_inc_vec_mux_sel, width: 3
  wire :dec_inc_vec_mux_dout, width: 64
  wire :int_rec_muxed_inv_dout, width: 64
  wire :inc_vec_nor_dout, width: 64
  wire :int_rec_dis_mux_sel0
  wire :int_rec_dis_mux_sel1
  wire :int_rec_dis_mux_sel2
  wire :int_rec_dis_mux_sel3
  wire :int_rec_dis_mux_sel4
  wire :int_rec_dis_mux_sel5
  wire :int_rec_dis_mux_sel6
  wire :int_rec_dis_mux_sel7
  wire :int_rec_dis_mux_dout, width: 64
  wire :set_clear_same_thread_mux_din0, width: 3
  wire :set_clear_same_thread_mux_din1, width: 3
  wire :set_clear_same_thread_mux_din2, width: 3
  wire :set_clear_same_thread_mux_din3, width: 3
  wire :set_clear_same_thread_mux_din4, width: 3
  wire :set_clear_same_thread_mux_din5, width: 3
  wire :set_clear_same_thread_mux_din6, width: 3
  wire :set_clear_same_thread_mux_din7, width: 3
  wire :set_clear_same_thread_mux_dout, width: 3
  wire :enc_int_dis_first_mux_din0, width: 8
  wire :enc_int_dis_first_mux_din1, width: 8
  wire :enc_int_dis_first_mux_din2, width: 8
  wire :enc_int_dis_first_mux_din3, width: 8
  wire :enc_int_dis_first_mux_din4, width: 8
  wire :enc_int_dis_first_mux_din5, width: 8
  wire :enc_int_dis_first_mux_din6, width: 8
  wire :enc_int_dis_first_mux_din7, width: 8
  wire :enc_int_dis_first_mux_sel, width: 3
  wire :enc_int_dis_first_mux_dout, width: 8
  wire :dec_int_dis_mux_din0, width: 64
  wire :dec_int_dis_mux_din1, width: 64
  wire :dec_int_dis_mux_din2, width: 64
  wire :dec_int_dis_mux_din3, width: 64
  wire :dec_int_dis_mux_din4, width: 64
  wire :dec_int_dis_mux_din5, width: 64
  wire :dec_int_dis_mux_din6, width: 64
  wire :dec_int_dis_mux_din7, width: 64
  wire :dec_int_dis_mux_sel, width: 3
  wire :dec_int_dis_mux_dout, width: 64
  wire :int_rec_dis_muxed_mux_sel0
  wire :int_rec_dis_muxed_mux_dout, width: 64
  wire :asi_lat_din1, width: 64
  wire :asi_lat_dout, width: 64
  wire :asi_data_or_din0, width: 64
  wire :asi_data_or_din1, width: 64
  wire :asi_data_or_dout, width: 64
  wire :irl_cleared_lat_dout, width: 64

  instance :clk_control_buf, TluCthDpBuffMacroWidth4
  port :clk_control_buf_din => [:clk_control_buf, :din]
  port [:clk_control_buf, :dout] => :clk_control_buf_dout

  instance :irl_en_or, TluCthDpOrMacroPorts3Width8
  port :cxi_wr_int_dis => [:irl_en_or, :din0]
  port :asi_wr_int_rec => [:irl_en_or, :din1]
  port :asi_rd_inc_vec_2 => [:irl_en_or, :din2]
  port [:irl_en_or, :dout] => :irl_en_or_dout

  instance :any_irl_0_2_en_or, TluCthDpOrMacroPorts3Width1
  port :any_irl_0_2_en_or_din0 => [:any_irl_0_2_en_or, :din0]
  port :any_irl_0_2_en_or_din1 => [:any_irl_0_2_en_or, :din1]
  port :any_irl_0_2_en_or_din2 => [:any_irl_0_2_en_or, :din2]
  port [:any_irl_0_2_en_or, :dout] => :any_irl_en_0_2

  instance :any_irl_3_5_en_or, TluCthDpOrMacroPorts3Width1
  port :any_irl_3_5_en_or_din0 => [:any_irl_3_5_en_or, :din0]
  port :any_irl_3_5_en_or_din1 => [:any_irl_3_5_en_or, :din1]
  port :any_irl_3_5_en_or_din2 => [:any_irl_3_5_en_or, :din2]
  port [:any_irl_3_5_en_or, :dout] => :any_irl_en_3_5

  instance :any_irl_6_7_en_or, TluCthDpOrMacroPorts2Width1
  port :any_irl_6_7_en_or_din0 => [:any_irl_6_7_en_or, :din0]
  port :any_irl_6_7_en_or_din1 => [:any_irl_6_7_en_or, :din1]
  port [:any_irl_6_7_en_or, :dout] => :any_irl_en_6_7

  instance :any_irl_en_or, TluCthDpOrMacroPorts3Width1
  port :any_irl_en_0_2 => [:any_irl_en_or, :din0]
  port :any_irl_en_3_5 => [:any_irl_en_or, :din1]
  port :any_irl_en_6_7 => [:any_irl_en_or, :din2]
  port [:any_irl_en_or, :dout] => :any_irl_en

  instance :interrupt_receive7_lat, TluCthDpMsffMacroMuxAopePorts3Width64
  port :int_dis => [:interrupt_receive7_lat, :din0]
  port :int_rec => [:interrupt_receive7_lat, :din1]
  port :inc_vec => [:interrupt_receive7_lat, :din2]
  port :interrupt_receive7_lat_sel0 => [:interrupt_receive7_lat, :sel0]
  port :interrupt_receive7_lat_sel1 => [:interrupt_receive7_lat, :sel1]
  port :clk => [:interrupt_receive7_lat, :clk]
  port :interrupt_receive7_lat_en => [:interrupt_receive7_lat, :en]
  port :tcu_scan_en_wmr => [:interrupt_receive7_lat, :se]
  port :interrupt_receive7_lat_wmr_scanin => [:interrupt_receive7_lat, :scan_in]
  port :spc_aclk_wmr => [:interrupt_receive7_lat, :siclk]
  port :soclk => [:interrupt_receive7_lat, :soclk]
  port :pce_ov => [:interrupt_receive7_lat, :pce_ov]
  port :stop => [:interrupt_receive7_lat, :stop]
  port [:interrupt_receive7_lat, :dout] => :interrupt_receive7_lat_dout
  port [:interrupt_receive7_lat, :scan_out] => :interrupt_receive7_lat_wmr_scanout

  instance :interrupt_receive6_lat, TluCthDpMsffMacroMuxAopePorts3Width64
  port :int_dis => [:interrupt_receive6_lat, :din0]
  port :int_rec => [:interrupt_receive6_lat, :din1]
  port :inc_vec => [:interrupt_receive6_lat, :din2]
  port :interrupt_receive6_lat_sel0 => [:interrupt_receive6_lat, :sel0]
  port :interrupt_receive6_lat_sel1 => [:interrupt_receive6_lat, :sel1]
  port :clk => [:interrupt_receive6_lat, :clk]
  port :interrupt_receive6_lat_en => [:interrupt_receive6_lat, :en]
  port :tcu_scan_en_wmr => [:interrupt_receive6_lat, :se]
  port :interrupt_receive6_lat_wmr_scanin => [:interrupt_receive6_lat, :scan_in]
  port :spc_aclk_wmr => [:interrupt_receive6_lat, :siclk]
  port :soclk => [:interrupt_receive6_lat, :soclk]
  port :pce_ov => [:interrupt_receive6_lat, :pce_ov]
  port :stop => [:interrupt_receive6_lat, :stop]
  port [:interrupt_receive6_lat, :dout] => :interrupt_receive6_lat_dout
  port [:interrupt_receive6_lat, :scan_out] => :interrupt_receive6_lat_wmr_scanout

  instance :interrupt_receive5_lat, TluCthDpMsffMacroMuxAopePorts3Width64
  port :int_dis => [:interrupt_receive5_lat, :din0]
  port :int_rec => [:interrupt_receive5_lat, :din1]
  port :inc_vec => [:interrupt_receive5_lat, :din2]
  port :interrupt_receive5_lat_sel0 => [:interrupt_receive5_lat, :sel0]
  port :interrupt_receive5_lat_sel1 => [:interrupt_receive5_lat, :sel1]
  port :clk => [:interrupt_receive5_lat, :clk]
  port :interrupt_receive5_lat_en => [:interrupt_receive5_lat, :en]
  port :tcu_scan_en_wmr => [:interrupt_receive5_lat, :se]
  port :interrupt_receive5_lat_wmr_scanin => [:interrupt_receive5_lat, :scan_in]
  port :spc_aclk_wmr => [:interrupt_receive5_lat, :siclk]
  port :soclk => [:interrupt_receive5_lat, :soclk]
  port :pce_ov => [:interrupt_receive5_lat, :pce_ov]
  port :stop => [:interrupt_receive5_lat, :stop]
  port [:interrupt_receive5_lat, :dout] => :interrupt_receive5_lat_dout
  port [:interrupt_receive5_lat, :scan_out] => :interrupt_receive5_lat_wmr_scanout

  instance :interrupt_receive4_lat, TluCthDpMsffMacroMuxAopePorts3Width64
  port :int_dis => [:interrupt_receive4_lat, :din0]
  port :int_rec => [:interrupt_receive4_lat, :din1]
  port :inc_vec => [:interrupt_receive4_lat, :din2]
  port :interrupt_receive4_lat_sel0 => [:interrupt_receive4_lat, :sel0]
  port :interrupt_receive4_lat_sel1 => [:interrupt_receive4_lat, :sel1]
  port :clk => [:interrupt_receive4_lat, :clk]
  port :interrupt_receive4_lat_en => [:interrupt_receive4_lat, :en]
  port :tcu_scan_en_wmr => [:interrupt_receive4_lat, :se]
  port :interrupt_receive4_lat_wmr_scanin => [:interrupt_receive4_lat, :scan_in]
  port :spc_aclk_wmr => [:interrupt_receive4_lat, :siclk]
  port :soclk => [:interrupt_receive4_lat, :soclk]
  port :pce_ov => [:interrupt_receive4_lat, :pce_ov]
  port :stop => [:interrupt_receive4_lat, :stop]
  port [:interrupt_receive4_lat, :dout] => :interrupt_receive4_lat_dout
  port [:interrupt_receive4_lat, :scan_out] => :interrupt_receive4_lat_wmr_scanout

  instance :interrupt_receive3_lat, TluCthDpMsffMacroMuxAopePorts3Width64
  port :int_dis => [:interrupt_receive3_lat, :din0]
  port :int_rec => [:interrupt_receive3_lat, :din1]
  port :inc_vec => [:interrupt_receive3_lat, :din2]
  port :interrupt_receive3_lat_sel0 => [:interrupt_receive3_lat, :sel0]
  port :interrupt_receive3_lat_sel1 => [:interrupt_receive3_lat, :sel1]
  port :clk => [:interrupt_receive3_lat, :clk]
  port :interrupt_receive3_lat_en => [:interrupt_receive3_lat, :en]
  port :tcu_scan_en_wmr => [:interrupt_receive3_lat, :se]
  port :interrupt_receive3_lat_wmr_scanin => [:interrupt_receive3_lat, :scan_in]
  port :spc_aclk_wmr => [:interrupt_receive3_lat, :siclk]
  port :soclk => [:interrupt_receive3_lat, :soclk]
  port :pce_ov => [:interrupt_receive3_lat, :pce_ov]
  port :stop => [:interrupt_receive3_lat, :stop]
  port [:interrupt_receive3_lat, :dout] => :interrupt_receive3_lat_dout
  port [:interrupt_receive3_lat, :scan_out] => :interrupt_receive3_lat_wmr_scanout

  instance :interrupt_receive2_lat, TluCthDpMsffMacroMuxAopePorts3Width64
  port :int_dis => [:interrupt_receive2_lat, :din0]
  port :int_rec => [:interrupt_receive2_lat, :din1]
  port :inc_vec => [:interrupt_receive2_lat, :din2]
  port :interrupt_receive2_lat_sel0 => [:interrupt_receive2_lat, :sel0]
  port :interrupt_receive2_lat_sel1 => [:interrupt_receive2_lat, :sel1]
  port :clk => [:interrupt_receive2_lat, :clk]
  port :interrupt_receive2_lat_en => [:interrupt_receive2_lat, :en]
  port :tcu_scan_en_wmr => [:interrupt_receive2_lat, :se]
  port :interrupt_receive2_lat_wmr_scanin => [:interrupt_receive2_lat, :scan_in]
  port :spc_aclk_wmr => [:interrupt_receive2_lat, :siclk]
  port :soclk => [:interrupt_receive2_lat, :soclk]
  port :pce_ov => [:interrupt_receive2_lat, :pce_ov]
  port :stop => [:interrupt_receive2_lat, :stop]
  port [:interrupt_receive2_lat, :dout] => :interrupt_receive2_lat_dout
  port [:interrupt_receive2_lat, :scan_out] => :interrupt_receive2_lat_wmr_scanout

  instance :interrupt_receive1_lat, TluCthDpMsffMacroMuxAopePorts3Width64
  port :int_dis => [:interrupt_receive1_lat, :din0]
  port :int_rec => [:interrupt_receive1_lat, :din1]
  port :inc_vec => [:interrupt_receive1_lat, :din2]
  port :interrupt_receive1_lat_sel0 => [:interrupt_receive1_lat, :sel0]
  port :interrupt_receive1_lat_sel1 => [:interrupt_receive1_lat, :sel1]
  port :clk => [:interrupt_receive1_lat, :clk]
  port :interrupt_receive1_lat_en => [:interrupt_receive1_lat, :en]
  port :tcu_scan_en_wmr => [:interrupt_receive1_lat, :se]
  port :interrupt_receive1_lat_wmr_scanin => [:interrupt_receive1_lat, :scan_in]
  port :spc_aclk_wmr => [:interrupt_receive1_lat, :siclk]
  port :soclk => [:interrupt_receive1_lat, :soclk]
  port :pce_ov => [:interrupt_receive1_lat, :pce_ov]
  port :stop => [:interrupt_receive1_lat, :stop]
  port [:interrupt_receive1_lat, :dout] => :interrupt_receive1_lat_dout
  port [:interrupt_receive1_lat, :scan_out] => :interrupt_receive1_lat_wmr_scanout

  instance :interrupt_receive0_lat, TluCthDpMsffMacroMuxAopePorts3Width64
  port :int_dis => [:interrupt_receive0_lat, :din0]
  port :int_rec => [:interrupt_receive0_lat, :din1]
  port :inc_vec => [:interrupt_receive0_lat, :din2]
  port :interrupt_receive0_lat_sel0 => [:interrupt_receive0_lat, :sel0]
  port :interrupt_receive0_lat_sel1 => [:interrupt_receive0_lat, :sel1]
  port :clk => [:interrupt_receive0_lat, :clk]
  port :interrupt_receive0_lat_en => [:interrupt_receive0_lat, :en]
  port :tcu_scan_en_wmr => [:interrupt_receive0_lat, :se]
  port :interrupt_receive0_lat_wmr_scanin => [:interrupt_receive0_lat, :scan_in]
  port :spc_aclk_wmr => [:interrupt_receive0_lat, :siclk]
  port :soclk => [:interrupt_receive0_lat, :soclk]
  port :pce_ov => [:interrupt_receive0_lat, :pce_ov]
  port :stop => [:interrupt_receive0_lat, :stop]
  port [:interrupt_receive0_lat, :dout] => :interrupt_receive0_lat_dout
  port [:interrupt_receive0_lat, :scan_out] => :interrupt_receive0_lat_wmr_scanout

  instance :int_rec_mux_sel_lat, TluCthDpMsffMacroDmux8xLeft29MuxAopePorts2Width3
  port :int_rec_mux_sel_lat_din0 => [:int_rec_mux_sel_lat, :din0]
  port :asi_int_rec_mux_sel_in => [:int_rec_mux_sel_lat, :din1]
  port :int_rec_mux_sel_lat_sel0 => [:int_rec_mux_sel_lat, :sel0]
  port :clk => [:int_rec_mux_sel_lat, :clk]
  port :int_rec_mux_sel_lat_en => [:int_rec_mux_sel_lat, :en]
  port :se => [:int_rec_mux_sel_lat, :se]
  port :int_rec_mux_sel_lat_scanin => [:int_rec_mux_sel_lat, :scan_in]
  port :siclk => [:int_rec_mux_sel_lat, :siclk]
  port :soclk => [:int_rec_mux_sel_lat, :soclk]
  port :pce_ov => [:int_rec_mux_sel_lat, :pce_ov]
  port :stop => [:int_rec_mux_sel_lat, :stop]
  port [:int_rec_mux_sel_lat, :dout] => :int_rec_mux_sel_lat_dout
  port [:int_rec_mux_sel_lat, :scan_out] => :int_rec_mux_sel_lat_scanout

  instance :int_rec_mux, TluCthDpMuxMacroDmux8xMuxAodecPorts8Width64
  port :int_rec0 => [:int_rec_mux, :din0]
  port :int_rec1 => [:int_rec_mux, :din1]
  port :int_rec2 => [:int_rec_mux, :din2]
  port :int_rec3 => [:int_rec_mux, :din3]
  port :int_rec4 => [:int_rec_mux, :din4]
  port :int_rec5 => [:int_rec_mux, :din5]
  port :int_rec6 => [:int_rec_mux, :din6]
  port :int_rec7 => [:int_rec_mux, :din7]
  port :int_rec_mux_sel => [:int_rec_mux, :sel]
  port [:int_rec_mux, :dout] => :int_rec_mux_dout

  instance :wr_data_buf, TluCthDpBuffMacroWidth62
  port :wr_data_buf_din => [:wr_data_buf, :din]
  port [:wr_data_buf, :dout] => :wr_data_buf_dout

  instance :int_rec_and, TluCthDpAndMacroPorts2Width64
  port :int_rec_muxed => [:int_rec_and, :din0]
  port :int_rec_and_din1 => [:int_rec_and, :din1]
  port [:int_rec_and, :dout] => :int_rec_and_dout

  instance :ivr_63_56_mux, TluCthDpMuxMacroMuxAopePorts8Width3
  port :ivr_63_56_mux_din0 => [:ivr_63_56_mux, :din0]
  port :ivr_63_56_mux_din1 => [:ivr_63_56_mux, :din1]
  port :ivr_63_56_mux_din2 => [:ivr_63_56_mux, :din2]
  port :ivr_63_56_mux_din3 => [:ivr_63_56_mux, :din3]
  port :ivr_63_56_mux_din4 => [:ivr_63_56_mux, :din4]
  port :ivr_63_56_mux_din5 => [:ivr_63_56_mux, :din5]
  port :ivr_63_56_mux_din6 => [:ivr_63_56_mux, :din6]
  port :ivr_63_56_mux_din7 => [:ivr_63_56_mux, :din7]
  port :ivr_63_56_mux_sel0 => [:ivr_63_56_mux, :sel0]
  port :ivr_63_56_mux_sel1 => [:ivr_63_56_mux, :sel1]
  port :ivr_63_56_mux_sel2 => [:ivr_63_56_mux, :sel2]
  port :ivr_63_56_mux_sel3 => [:ivr_63_56_mux, :sel3]
  port :ivr_63_56_mux_sel4 => [:ivr_63_56_mux, :sel4]
  port :ivr_63_56_mux_sel5 => [:ivr_63_56_mux, :sel5]
  port :ivr_63_56_mux_sel6 => [:ivr_63_56_mux, :sel6]
  port [:ivr_63_56_mux, :dout] => :ivr_63_56_mux_dout

  instance :ivr_55_48_mux, TluCthDpMuxMacroMuxAopePorts8Width3
  port :ivr_55_48_mux_din0 => [:ivr_55_48_mux, :din0]
  port :ivr_55_48_mux_din1 => [:ivr_55_48_mux, :din1]
  port :ivr_55_48_mux_din2 => [:ivr_55_48_mux, :din2]
  port :ivr_55_48_mux_din3 => [:ivr_55_48_mux, :din3]
  port :ivr_55_48_mux_din4 => [:ivr_55_48_mux, :din4]
  port :ivr_55_48_mux_din5 => [:ivr_55_48_mux, :din5]
  port :ivr_55_48_mux_din6 => [:ivr_55_48_mux, :din6]
  port :ivr_55_48_mux_din7 => [:ivr_55_48_mux, :din7]
  port :ivr_55_48_mux_sel0 => [:ivr_55_48_mux, :sel0]
  port :ivr_55_48_mux_sel1 => [:ivr_55_48_mux, :sel1]
  port :ivr_55_48_mux_sel2 => [:ivr_55_48_mux, :sel2]
  port :ivr_55_48_mux_sel3 => [:ivr_55_48_mux, :sel3]
  port :ivr_55_48_mux_sel4 => [:ivr_55_48_mux, :sel4]
  port :ivr_55_48_mux_sel5 => [:ivr_55_48_mux, :sel5]
  port :ivr_55_48_mux_sel6 => [:ivr_55_48_mux, :sel6]
  port [:ivr_55_48_mux, :dout] => :ivr_55_48_mux_dout

  instance :ivr_47_40_mux, TluCthDpMuxMacroMuxAopePorts8Width3
  port :ivr_47_40_mux_din0 => [:ivr_47_40_mux, :din0]
  port :ivr_47_40_mux_din1 => [:ivr_47_40_mux, :din1]
  port :ivr_47_40_mux_din2 => [:ivr_47_40_mux, :din2]
  port :ivr_47_40_mux_din3 => [:ivr_47_40_mux, :din3]
  port :ivr_47_40_mux_din4 => [:ivr_47_40_mux, :din4]
  port :ivr_47_40_mux_din5 => [:ivr_47_40_mux, :din5]
  port :ivr_47_40_mux_din6 => [:ivr_47_40_mux, :din6]
  port :ivr_47_40_mux_din7 => [:ivr_47_40_mux, :din7]
  port :ivr_47_40_mux_sel0 => [:ivr_47_40_mux, :sel0]
  port :ivr_47_40_mux_sel1 => [:ivr_47_40_mux, :sel1]
  port :ivr_47_40_mux_sel2 => [:ivr_47_40_mux, :sel2]
  port :ivr_47_40_mux_sel3 => [:ivr_47_40_mux, :sel3]
  port :ivr_47_40_mux_sel4 => [:ivr_47_40_mux, :sel4]
  port :ivr_47_40_mux_sel5 => [:ivr_47_40_mux, :sel5]
  port :ivr_47_40_mux_sel6 => [:ivr_47_40_mux, :sel6]
  port [:ivr_47_40_mux, :dout] => :ivr_47_40_mux_dout

  instance :ivr_39_32_mux, TluCthDpMuxMacroMuxAopePorts8Width3
  port :ivr_39_32_mux_din0 => [:ivr_39_32_mux, :din0]
  port :ivr_39_32_mux_din1 => [:ivr_39_32_mux, :din1]
  port :ivr_39_32_mux_din2 => [:ivr_39_32_mux, :din2]
  port :ivr_39_32_mux_din3 => [:ivr_39_32_mux, :din3]
  port :ivr_39_32_mux_din4 => [:ivr_39_32_mux, :din4]
  port :ivr_39_32_mux_din5 => [:ivr_39_32_mux, :din5]
  port :ivr_39_32_mux_din6 => [:ivr_39_32_mux, :din6]
  port :ivr_39_32_mux_din7 => [:ivr_39_32_mux, :din7]
  port :ivr_39_32_mux_sel0 => [:ivr_39_32_mux, :sel0]
  port :ivr_39_32_mux_sel1 => [:ivr_39_32_mux, :sel1]
  port :ivr_39_32_mux_sel2 => [:ivr_39_32_mux, :sel2]
  port :ivr_39_32_mux_sel3 => [:ivr_39_32_mux, :sel3]
  port :ivr_39_32_mux_sel4 => [:ivr_39_32_mux, :sel4]
  port :ivr_39_32_mux_sel5 => [:ivr_39_32_mux, :sel5]
  port :ivr_39_32_mux_sel6 => [:ivr_39_32_mux, :sel6]
  port [:ivr_39_32_mux, :dout] => :ivr_39_32_mux_dout

  instance :ivr_31_24_mux, TluCthDpMuxMacroMuxAopePorts8Width3
  port :ivr_31_24_mux_din0 => [:ivr_31_24_mux, :din0]
  port :ivr_31_24_mux_din1 => [:ivr_31_24_mux, :din1]
  port :ivr_31_24_mux_din2 => [:ivr_31_24_mux, :din2]
  port :ivr_31_24_mux_din3 => [:ivr_31_24_mux, :din3]
  port :ivr_31_24_mux_din4 => [:ivr_31_24_mux, :din4]
  port :ivr_31_24_mux_din5 => [:ivr_31_24_mux, :din5]
  port :ivr_31_24_mux_din6 => [:ivr_31_24_mux, :din6]
  port :ivr_31_24_mux_din7 => [:ivr_31_24_mux, :din7]
  port :ivr_31_24_mux_sel0 => [:ivr_31_24_mux, :sel0]
  port :ivr_31_24_mux_sel1 => [:ivr_31_24_mux, :sel1]
  port :ivr_31_24_mux_sel2 => [:ivr_31_24_mux, :sel2]
  port :ivr_31_24_mux_sel3 => [:ivr_31_24_mux, :sel3]
  port :ivr_31_24_mux_sel4 => [:ivr_31_24_mux, :sel4]
  port :ivr_31_24_mux_sel5 => [:ivr_31_24_mux, :sel5]
  port :ivr_31_24_mux_sel6 => [:ivr_31_24_mux, :sel6]
  port [:ivr_31_24_mux, :dout] => :ivr_31_24_mux_dout

  instance :ivr_23_16_mux, TluCthDpMuxMacroMuxAopePorts8Width3
  port :ivr_23_16_mux_din0 => [:ivr_23_16_mux, :din0]
  port :ivr_23_16_mux_din1 => [:ivr_23_16_mux, :din1]
  port :ivr_23_16_mux_din2 => [:ivr_23_16_mux, :din2]
  port :ivr_23_16_mux_din3 => [:ivr_23_16_mux, :din3]
  port :ivr_23_16_mux_din4 => [:ivr_23_16_mux, :din4]
  port :ivr_23_16_mux_din5 => [:ivr_23_16_mux, :din5]
  port :ivr_23_16_mux_din6 => [:ivr_23_16_mux, :din6]
  port :ivr_23_16_mux_din7 => [:ivr_23_16_mux, :din7]
  port :ivr_23_16_mux_sel0 => [:ivr_23_16_mux, :sel0]
  port :ivr_23_16_mux_sel1 => [:ivr_23_16_mux, :sel1]
  port :ivr_23_16_mux_sel2 => [:ivr_23_16_mux, :sel2]
  port :ivr_23_16_mux_sel3 => [:ivr_23_16_mux, :sel3]
  port :ivr_23_16_mux_sel4 => [:ivr_23_16_mux, :sel4]
  port :ivr_23_16_mux_sel5 => [:ivr_23_16_mux, :sel5]
  port :ivr_23_16_mux_sel6 => [:ivr_23_16_mux, :sel6]
  port [:ivr_23_16_mux, :dout] => :ivr_23_16_mux_dout

  instance :ivr_15_08_mux, TluCthDpMuxMacroMuxAopePorts8Width3
  port :ivr_15_08_mux_din0 => [:ivr_15_08_mux, :din0]
  port :ivr_15_08_mux_din1 => [:ivr_15_08_mux, :din1]
  port :ivr_15_08_mux_din2 => [:ivr_15_08_mux, :din2]
  port :ivr_15_08_mux_din3 => [:ivr_15_08_mux, :din3]
  port :ivr_15_08_mux_din4 => [:ivr_15_08_mux, :din4]
  port :ivr_15_08_mux_din5 => [:ivr_15_08_mux, :din5]
  port :ivr_15_08_mux_din6 => [:ivr_15_08_mux, :din6]
  port :ivr_15_08_mux_din7 => [:ivr_15_08_mux, :din7]
  port :ivr_15_08_mux_sel0 => [:ivr_15_08_mux, :sel0]
  port :ivr_15_08_mux_sel1 => [:ivr_15_08_mux, :sel1]
  port :ivr_15_08_mux_sel2 => [:ivr_15_08_mux, :sel2]
  port :ivr_15_08_mux_sel3 => [:ivr_15_08_mux, :sel3]
  port :ivr_15_08_mux_sel4 => [:ivr_15_08_mux, :sel4]
  port :ivr_15_08_mux_sel5 => [:ivr_15_08_mux, :sel5]
  port :ivr_15_08_mux_sel6 => [:ivr_15_08_mux, :sel6]
  port [:ivr_15_08_mux, :dout] => :ivr_15_08_mux_dout

  instance :ivr_07_00_mux, TluCthDpMuxMacroMuxAopePorts8Width3
  port :ivr_07_00_mux_din0 => [:ivr_07_00_mux, :din0]
  port :ivr_07_00_mux_din1 => [:ivr_07_00_mux, :din1]
  port :ivr_07_00_mux_din2 => [:ivr_07_00_mux, :din2]
  port :ivr_07_00_mux_din3 => [:ivr_07_00_mux, :din3]
  port :ivr_07_00_mux_din4 => [:ivr_07_00_mux, :din4]
  port :ivr_07_00_mux_din5 => [:ivr_07_00_mux, :din5]
  port :ivr_07_00_mux_din6 => [:ivr_07_00_mux, :din6]
  port :ivr_07_00_mux_din7 => [:ivr_07_00_mux, :din7]
  port :ivr_07_00_mux_sel0 => [:ivr_07_00_mux, :sel0]
  port :ivr_07_00_mux_sel1 => [:ivr_07_00_mux, :sel1]
  port :ivr_07_00_mux_sel2 => [:ivr_07_00_mux, :sel2]
  port :ivr_07_00_mux_sel3 => [:ivr_07_00_mux, :sel3]
  port :ivr_07_00_mux_sel4 => [:ivr_07_00_mux, :sel4]
  port :ivr_07_00_mux_sel5 => [:ivr_07_00_mux, :sel5]
  port :ivr_07_00_mux_sel6 => [:ivr_07_00_mux, :sel6]
  port [:ivr_07_00_mux, :dout] => :ivr_07_00_mux_dout

  instance :ivr_nor, TluCthDpNorMacroPorts2Width28
  port :ivr_nor_din0 => [:ivr_nor, :din0]
  port :ivr_nor_din1 => [:ivr_nor, :din1]
  port [:ivr_nor, :dout] => :ivr_nor_dout

  instance :ivr_nand, TluCthDpNandMacroPorts4Width7
  port :ivr_nand_din0 => [:ivr_nand, :din0]
  port :ivr_nand_din1 => [:ivr_nand, :din1]
  port :ivr_nand_din2 => [:ivr_nand, :din2]
  port :ivr_nand_din3 => [:ivr_nand, :din3]
  port [:ivr_nand, :dout] => :ivr_nand_dout

  instance :incoming_vector_mux, TluCthDpMuxMacroDmux6xMuxAopePorts8Width6
  port :incoming_vector_mux_din0 => [:incoming_vector_mux, :din0]
  port :incoming_vector_mux_din1 => [:incoming_vector_mux, :din1]
  port :incoming_vector_mux_din2 => [:incoming_vector_mux, :din2]
  port :incoming_vector_mux_din3 => [:incoming_vector_mux, :din3]
  port :incoming_vector_mux_din4 => [:incoming_vector_mux, :din4]
  port :incoming_vector_mux_din5 => [:incoming_vector_mux, :din5]
  port :incoming_vector_mux_din6 => [:incoming_vector_mux, :din6]
  port :incoming_vector_mux_din7 => [:incoming_vector_mux, :din7]
  port :incoming_vector_mux_sel0 => [:incoming_vector_mux, :sel0]
  port :incoming_vector_mux_sel1 => [:incoming_vector_mux, :sel1]
  port :incoming_vector_mux_sel2 => [:incoming_vector_mux, :sel2]
  port :incoming_vector_mux_sel3 => [:incoming_vector_mux, :sel3]
  port :incoming_vector_mux_sel4 => [:incoming_vector_mux, :sel4]
  port :incoming_vector_mux_sel5 => [:incoming_vector_mux, :sel5]
  port :incoming_vector_mux_sel6 => [:incoming_vector_mux, :sel6]
  port [:incoming_vector_mux, :dout] => :incoming_vector_mux_dout

  instance :incoming_vector_lat, TluCthDpMsffMacroWidth6
  port :incoming_vector_in => [:incoming_vector_lat, :din]
  port :clk => [:incoming_vector_lat, :clk]
  port :en => [:incoming_vector_lat, :en]
  port :se => [:incoming_vector_lat, :se]
  port :incoming_vector_lat_scanin => [:incoming_vector_lat, :scan_in]
  port :siclk => [:incoming_vector_lat, :siclk]
  port :soclk => [:incoming_vector_lat, :soclk]
  port :pce_ov => [:incoming_vector_lat, :pce_ov]
  port :stop => [:incoming_vector_lat, :stop]
  port [:incoming_vector_lat, :dout] => :incoming_vector_lat_dout
  port [:incoming_vector_lat, :scan_out] => :incoming_vector_lat_scanout

  instance :enc_inc_vec_first_mux, TluCthDpMuxMacroMuxAodecPorts8Width8
  port :enc_inc_vec_first_mux_din0 => [:enc_inc_vec_first_mux, :din0]
  port :enc_inc_vec_first_mux_din1 => [:enc_inc_vec_first_mux, :din1]
  port :enc_inc_vec_first_mux_din2 => [:enc_inc_vec_first_mux, :din2]
  port :enc_inc_vec_first_mux_din3 => [:enc_inc_vec_first_mux, :din3]
  port :enc_inc_vec_first_mux_din4 => [:enc_inc_vec_first_mux, :din4]
  port :enc_inc_vec_first_mux_din5 => [:enc_inc_vec_first_mux, :din5]
  port :enc_inc_vec_first_mux_din6 => [:enc_inc_vec_first_mux, :din6]
  port :enc_inc_vec_first_mux_din7 => [:enc_inc_vec_first_mux, :din7]
  port :enc_inc_vec_first_mux_sel => [:enc_inc_vec_first_mux, :sel]
  port [:enc_inc_vec_first_mux, :dout] => :enc_inc_vec_first_mux_dout

  instance :dec_inc_vec_mux, TluCthDpMuxMacroMuxAodecPorts8Width64
  port :dec_inc_vec_mux_din0 => [:dec_inc_vec_mux, :din0]
  port :dec_inc_vec_mux_din1 => [:dec_inc_vec_mux, :din1]
  port :dec_inc_vec_mux_din2 => [:dec_inc_vec_mux, :din2]
  port :dec_inc_vec_mux_din3 => [:dec_inc_vec_mux, :din3]
  port :dec_inc_vec_mux_din4 => [:dec_inc_vec_mux, :din4]
  port :dec_inc_vec_mux_din5 => [:dec_inc_vec_mux, :din5]
  port :dec_inc_vec_mux_din6 => [:dec_inc_vec_mux, :din6]
  port :dec_inc_vec_mux_din7 => [:dec_inc_vec_mux, :din7]
  port :dec_inc_vec_mux_sel => [:dec_inc_vec_mux, :sel]
  port [:dec_inc_vec_mux, :dout] => :dec_inc_vec_mux_dout

  instance :int_rec_muxed_inv, TluCthDpInvMacroWidth64
  port :int_rec_muxed => [:int_rec_muxed_inv, :din]
  port [:int_rec_muxed_inv, :dout] => :int_rec_muxed_inv_dout

  instance :inc_vec_nor, TluCthDpNorMacroPorts2Width64
  port :dec_inc_vec => [:inc_vec_nor, :din0]
  port :int_rec_muxed_ => [:inc_vec_nor, :din1]
  port [:inc_vec_nor, :dout] => :inc_vec_nor_dout

  instance :int_rec_dis_mux, TluCthDpMuxMacroMuxAonpePorts8Width64
  port :int_rec0 => [:int_rec_dis_mux, :din0]
  port :int_rec_dis_mux_sel0 => [:int_rec_dis_mux, :sel0]
  port :int_rec1 => [:int_rec_dis_mux, :din1]
  port :int_rec_dis_mux_sel1 => [:int_rec_dis_mux, :sel1]
  port :int_rec2 => [:int_rec_dis_mux, :din2]
  port :int_rec_dis_mux_sel2 => [:int_rec_dis_mux, :sel2]
  port :int_rec3 => [:int_rec_dis_mux, :din3]
  port :int_rec_dis_mux_sel3 => [:int_rec_dis_mux, :sel3]
  port :int_rec4 => [:int_rec_dis_mux, :din4]
  port :int_rec_dis_mux_sel4 => [:int_rec_dis_mux, :sel4]
  port :int_rec5 => [:int_rec_dis_mux, :din5]
  port :int_rec_dis_mux_sel5 => [:int_rec_dis_mux, :sel5]
  port :int_rec6 => [:int_rec_dis_mux, :din6]
  port :int_rec_dis_mux_sel6 => [:int_rec_dis_mux, :sel6]
  port :int_rec7 => [:int_rec_dis_mux, :din7]
  port :int_rec_dis_mux_sel7 => [:int_rec_dis_mux, :sel7]
  port [:int_rec_dis_mux, :dout] => :int_rec_dis_mux_dout

  instance :set_clear_same_thread_mux, TluCthDpMuxMacroMuxAodecPorts8Width3
  port :set_clear_same_thread_mux_din0 => [:set_clear_same_thread_mux, :din0]
  port :set_clear_same_thread_mux_din1 => [:set_clear_same_thread_mux, :din1]
  port :set_clear_same_thread_mux_din2 => [:set_clear_same_thread_mux, :din2]
  port :set_clear_same_thread_mux_din3 => [:set_clear_same_thread_mux, :din3]
  port :set_clear_same_thread_mux_din4 => [:set_clear_same_thread_mux, :din4]
  port :set_clear_same_thread_mux_din5 => [:set_clear_same_thread_mux, :din5]
  port :set_clear_same_thread_mux_din6 => [:set_clear_same_thread_mux, :din6]
  port :set_clear_same_thread_mux_din7 => [:set_clear_same_thread_mux, :din7]
  port :int_rec_mux_sel => [:set_clear_same_thread_mux, :sel]
  port [:set_clear_same_thread_mux, :dout] => :set_clear_same_thread_mux_dout

  instance :s_c_idvw_irw_b_nand, TluCthDpNandMacroPorts2Width1
  port :wr_int_rec => [:s_c_idvw_irw_b_nand, :din0]
  port :set_clear_same_thread => [:s_c_idvw_irw_b_nand, :din1]
  port [:s_c_idvw_irw_b_nand, :dout] => :s_c_idvw_irw_

  instance :s_c_idvw_irw_inv, TluCthDpInvMacroWidth1
  port :s_c_idvw_irw_ => [:s_c_idvw_irw_inv, :din]
  port [:s_c_idvw_irw_inv, :dout] => :s_c_idvw_irw

  instance :s_c_idvw_ivr_b_nand, TluCthDpNandMacroPorts2Width1
  port :rd_inc_vec_2 => [:s_c_idvw_ivr_b_nand, :din0]
  port :set_clear_same_thread => [:s_c_idvw_ivr_b_nand, :din1]
  port [:s_c_idvw_ivr_b_nand, :dout] => :s_c_idvw_ivr_

  instance :s_c_idvw_ivr_inv, TluCthDpInvMacroWidth1
  port :s_c_idvw_ivr_ => [:s_c_idvw_ivr_inv, :din]
  port [:s_c_idvw_ivr_inv, :dout] => :s_c_idvw_ivr

  instance :neither_match_and, TluCthDpAndMacroPorts2Width1
  port :s_c_idvw_irw_ => [:neither_match_and, :din0]
  port :s_c_idvw_ivr_ => [:neither_match_and, :din1]
  port [:neither_match_and, :dout] => :neither_match

  instance :tst_mux_rep0, TluCthDpBuffMacroDbuff32xWidth1
  port :tcu_muxtest => [:tst_mux_rep0, :din]
  port [:tst_mux_rep0, :dout] => :tcu_muxtest_rep0

  instance :enc_int_dis_first_mux, TluCthDpMuxMacroMuxPgdecPorts8Width8
  port :enc_int_dis_first_mux_din0 => [:enc_int_dis_first_mux, :din0]
  port :enc_int_dis_first_mux_din1 => [:enc_int_dis_first_mux, :din1]
  port :enc_int_dis_first_mux_din2 => [:enc_int_dis_first_mux, :din2]
  port :enc_int_dis_first_mux_din3 => [:enc_int_dis_first_mux, :din3]
  port :enc_int_dis_first_mux_din4 => [:enc_int_dis_first_mux, :din4]
  port :enc_int_dis_first_mux_din5 => [:enc_int_dis_first_mux, :din5]
  port :enc_int_dis_first_mux_din6 => [:enc_int_dis_first_mux, :din6]
  port :enc_int_dis_first_mux_din7 => [:enc_int_dis_first_mux, :din7]
  port :enc_int_dis_first_mux_sel => [:enc_int_dis_first_mux, :sel]
  port :tcu_muxtest_rep0 => [:enc_int_dis_first_mux, :muxtst]
  port :test => [:enc_int_dis_first_mux, :test]
  port [:enc_int_dis_first_mux, :dout] => :enc_int_dis_first_mux_dout

  instance :tst_mux_rep1, TluCthDpBuffMacroDbuff48xWidth1
  port :tcu_muxtest => [:tst_mux_rep1, :din]
  port [:tst_mux_rep1, :dout] => :tcu_muxtest_rep1

  instance :dec_int_dis_mux, TluCthDpMuxMacroMuxPgdecPorts8Width64
  port :dec_int_dis_mux_din0 => [:dec_int_dis_mux, :din0]
  port :dec_int_dis_mux_din1 => [:dec_int_dis_mux, :din1]
  port :dec_int_dis_mux_din2 => [:dec_int_dis_mux, :din2]
  port :dec_int_dis_mux_din3 => [:dec_int_dis_mux, :din3]
  port :dec_int_dis_mux_din4 => [:dec_int_dis_mux, :din4]
  port :dec_int_dis_mux_din5 => [:dec_int_dis_mux, :din5]
  port :dec_int_dis_mux_din6 => [:dec_int_dis_mux, :din6]
  port :dec_int_dis_mux_din7 => [:dec_int_dis_mux, :din7]
  port :dec_int_dis_mux_sel => [:dec_int_dis_mux, :sel]
  port :tcu_muxtest_rep1 => [:dec_int_dis_mux, :muxtst]
  port :test => [:dec_int_dis_mux, :test]
  port [:dec_int_dis_mux, :dout] => :dec_int_dis_mux_dout

  instance :int_rec_dis_muxed_mux, TluCthDpMuxMacroMuxAonpePorts4Width64
  port :dec_int_dis => [:int_rec_dis_muxed_mux, :din0]
  port :int_rec_dis_muxed_mux_sel0 => [:int_rec_dis_muxed_mux, :sel0]
  port :int_rec => [:int_rec_dis_muxed_mux, :din1]
  port :s_c_idvw_irw => [:int_rec_dis_muxed_mux, :sel1]
  port :inc_vec => [:int_rec_dis_muxed_mux, :din2]
  port :s_c_idvw_ivr => [:int_rec_dis_muxed_mux, :sel2]
  port :int_rec_dis_muxed => [:int_rec_dis_muxed_mux, :din3]
  port :neither_match => [:int_rec_dis_muxed_mux, :sel3]
  port [:int_rec_dis_muxed_mux, :dout] => :int_rec_dis_muxed_mux_dout

  instance :asi_lat, TluCthDpMsffMacroMuxAonpePorts2Width64
  port :int_rec_muxed => [:asi_lat, :din0]
  port :asi_rd_int_rec => [:asi_lat, :sel0]
  port :asi_lat_din1 => [:asi_lat, :din1]
  port :asi_rd_inc_vec => [:asi_lat, :sel1]
  port :clk => [:asi_lat, :clk]
  port :asi_rd_stage_1 => [:asi_lat, :en]
  port :se => [:asi_lat, :se]
  port :asi_lat_scanin => [:asi_lat, :scan_in]
  port :siclk => [:asi_lat, :siclk]
  port :soclk => [:asi_lat, :soclk]
  port :pce_ov => [:asi_lat, :pce_ov]
  port :stop => [:asi_lat, :stop]
  port [:asi_lat, :dout] => :asi_lat_dout
  port [:asi_lat, :scan_out] => :asi_lat_scanout

  instance :asi_data_or, TluCthDpOrMacroPorts3Width64
  port :asi_data_or_din0 => [:asi_data_or, :din0]
  port :asi_data_or_din1 => [:asi_data_or, :din1]
  port :asi_data => [:asi_data_or, :din2]
  port [:asi_data_or, :dout] => :asi_data_or_dout

  instance :irl_cleared_lat, TluCthDpMsffMacroMuxAopePorts2Width64
  port :int_rec => [:irl_cleared_lat, :din0]
  port :inc_vec => [:irl_cleared_lat, :din1]
  port :asi_wr_any_int_rec => [:irl_cleared_lat, :sel0]
  port :clk => [:irl_cleared_lat, :clk]
  port :any_irl_en => [:irl_cleared_lat, :en]
  port :se => [:irl_cleared_lat, :se]
  port :irl_cleared_lat_scanin => [:irl_cleared_lat, :scan_in]
  port :siclk => [:irl_cleared_lat, :siclk]
  port :soclk => [:irl_cleared_lat, :soclk]
  port :pce_ov => [:irl_cleared_lat, :pce_ov]
  port :stop => [:irl_cleared_lat, :stop]
  port [:irl_cleared_lat, :dout] => :irl_cleared_lat_dout
  port [:irl_cleared_lat, :scan_out] => :irl_cleared_lat_scanout

  behavior do
    clk <= l2clk
    en <= lit(1, width: 1)
    stop <= lit(0, width: 1)
    test <= tcu_dectest
    rngf_cdbus_unused <= lsu_rngf_cdbus[7..3]
    int_rec_mux_sel_lat_scanin <= scan_in
    incoming_vector_lat_scanin <= int_rec_mux_sel_lat_scanout
    asi_lat_scanin <= incoming_vector_lat_scanout
    irl_cleared_lat_scanin <= asi_lat_scanout
    scan_out <= irl_cleared_lat_scanout
    interrupt_receive7_lat_wmr_scanin <= wmr_scan_in
    interrupt_receive6_lat_wmr_scanin <= interrupt_receive7_lat_wmr_scanout
    interrupt_receive5_lat_wmr_scanin <= interrupt_receive6_lat_wmr_scanout
    interrupt_receive4_lat_wmr_scanin <= interrupt_receive5_lat_wmr_scanout
    interrupt_receive3_lat_wmr_scanin <= interrupt_receive4_lat_wmr_scanout
    interrupt_receive2_lat_wmr_scanin <= interrupt_receive3_lat_wmr_scanout
    interrupt_receive1_lat_wmr_scanin <= interrupt_receive2_lat_wmr_scanout
    interrupt_receive0_lat_wmr_scanin <= interrupt_receive1_lat_wmr_scanout
    wmr_scan_out <= interrupt_receive0_lat_wmr_scanout
    clk_control_buf_din <= cat(tcu_pce_ov, tcu_scan_en, spc_aclk, spc_bclk)
    soclk <= clk_control_buf_dout[0]
    siclk <= clk_control_buf_dout[1]
    se <= clk_control_buf_dout[2]
    pce_ov <= clk_control_buf_dout[3]
    irl_en <= irl_en_or_dout
    any_irl_0_2_en_or_din0 <= irl_en[0]
    any_irl_0_2_en_or_din1 <= irl_en[1]
    any_irl_0_2_en_or_din2 <= irl_en[2]
    any_irl_3_5_en_or_din0 <= irl_en[3]
    any_irl_3_5_en_or_din1 <= irl_en[4]
    any_irl_3_5_en_or_din2 <= irl_en[5]
    any_irl_6_7_en_or_din0 <= irl_en[6]
    any_irl_6_7_en_or_din1 <= irl_en[7]
    interrupt_receive7_lat_sel0 <= cxi_wr_int_dis[7]
    interrupt_receive7_lat_sel1 <= asi_wr_int_rec[7]
    interrupt_receive7_lat_en <= irl_en[7]
    int_rec7 <= interrupt_receive7_lat_dout
    interrupt_receive6_lat_sel0 <= cxi_wr_int_dis[6]
    interrupt_receive6_lat_sel1 <= asi_wr_int_rec[6]
    interrupt_receive6_lat_en <= irl_en[6]
    int_rec6 <= interrupt_receive6_lat_dout
    interrupt_receive5_lat_sel0 <= cxi_wr_int_dis[5]
    interrupt_receive5_lat_sel1 <= asi_wr_int_rec[5]
    interrupt_receive5_lat_en <= irl_en[5]
    int_rec5 <= interrupt_receive5_lat_dout
    interrupt_receive4_lat_sel0 <= cxi_wr_int_dis[4]
    interrupt_receive4_lat_sel1 <= asi_wr_int_rec[4]
    interrupt_receive4_lat_en <= irl_en[4]
    int_rec4 <= interrupt_receive4_lat_dout
    interrupt_receive3_lat_sel0 <= cxi_wr_int_dis[3]
    interrupt_receive3_lat_sel1 <= asi_wr_int_rec[3]
    interrupt_receive3_lat_en <= irl_en[3]
    int_rec3 <= interrupt_receive3_lat_dout
    interrupt_receive2_lat_sel0 <= cxi_wr_int_dis[2]
    interrupt_receive2_lat_sel1 <= asi_wr_int_rec[2]
    interrupt_receive2_lat_en <= irl_en[2]
    int_rec2 <= interrupt_receive2_lat_dout
    interrupt_receive1_lat_sel0 <= cxi_wr_int_dis[1]
    interrupt_receive1_lat_sel1 <= asi_wr_int_rec[1]
    interrupt_receive1_lat_en <= irl_en[1]
    int_rec1 <= interrupt_receive1_lat_dout
    interrupt_receive0_lat_sel0 <= cxi_wr_int_dis[0]
    interrupt_receive0_lat_sel1 <= asi_wr_int_rec[0]
    interrupt_receive0_lat_en <= irl_en[0]
    int_rec0 <= interrupt_receive0_lat_dout
    int_rec_mux_sel_lat_din0 <= lsu_rngf_cdbus[2..0]
    int_rec_mux_sel_lat_sel0 <= lsu_rngf_cdbus[8]
    int_rec_mux_sel_lat_en <= lit(1, width: 1)
    int_rec_mux_sel <= int_rec_mux_sel_lat_dout
    int_rec_muxed <= int_rec_mux_dout
    wr_data_buf_din <= asi_wr_data[61..0]
    cth_wr_data <= wr_data_buf_dout
    int_rec_and_din1 <= cat(asi_wr_data[63..62], cth_wr_data)
    int_rec <= int_rec_and_dout
    ivr_63_56_mux_din0 <= lit(7, width: 3)
    ivr_63_56_mux_din1 <= lit(6, width: 3)
    ivr_63_56_mux_din2 <= lit(5, width: 3)
    ivr_63_56_mux_din3 <= lit(4, width: 3)
    ivr_63_56_mux_din4 <= lit(3, width: 3)
    ivr_63_56_mux_din5 <= lit(2, width: 3)
    ivr_63_56_mux_din6 <= lit(1, width: 3)
    ivr_63_56_mux_din7 <= lit(0, width: 3)
    ivr_63_56_mux_sel0 <= int_rec_muxed[63]
    ivr_63_56_mux_sel1 <= int_rec_muxed[62]
    ivr_63_56_mux_sel2 <= int_rec_muxed[61]
    ivr_63_56_mux_sel3 <= int_rec_muxed[60]
    ivr_63_56_mux_sel4 <= int_rec_muxed[59]
    ivr_63_56_mux_sel5 <= int_rec_muxed[58]
    ivr_63_56_mux_sel6 <= int_rec_muxed[57]
    ivr_63_56 <= ivr_63_56_mux_dout
    ivr_55_48_mux_din0 <= lit(7, width: 3)
    ivr_55_48_mux_din1 <= lit(6, width: 3)
    ivr_55_48_mux_din2 <= lit(5, width: 3)
    ivr_55_48_mux_din3 <= lit(4, width: 3)
    ivr_55_48_mux_din4 <= lit(3, width: 3)
    ivr_55_48_mux_din5 <= lit(2, width: 3)
    ivr_55_48_mux_din6 <= lit(1, width: 3)
    ivr_55_48_mux_din7 <= lit(0, width: 3)
    ivr_55_48_mux_sel0 <= int_rec_muxed[55]
    ivr_55_48_mux_sel1 <= int_rec_muxed[54]
    ivr_55_48_mux_sel2 <= int_rec_muxed[53]
    ivr_55_48_mux_sel3 <= int_rec_muxed[52]
    ivr_55_48_mux_sel4 <= int_rec_muxed[51]
    ivr_55_48_mux_sel5 <= int_rec_muxed[50]
    ivr_55_48_mux_sel6 <= int_rec_muxed[49]
    ivr_55_48 <= ivr_55_48_mux_dout
    ivr_47_40_mux_din0 <= lit(7, width: 3)
    ivr_47_40_mux_din1 <= lit(6, width: 3)
    ivr_47_40_mux_din2 <= lit(5, width: 3)
    ivr_47_40_mux_din3 <= lit(4, width: 3)
    ivr_47_40_mux_din4 <= lit(3, width: 3)
    ivr_47_40_mux_din5 <= lit(2, width: 3)
    ivr_47_40_mux_din6 <= lit(1, width: 3)
    ivr_47_40_mux_din7 <= lit(0, width: 3)
    ivr_47_40_mux_sel0 <= int_rec_muxed[47]
    ivr_47_40_mux_sel1 <= int_rec_muxed[46]
    ivr_47_40_mux_sel2 <= int_rec_muxed[45]
    ivr_47_40_mux_sel3 <= int_rec_muxed[44]
    ivr_47_40_mux_sel4 <= int_rec_muxed[43]
    ivr_47_40_mux_sel5 <= int_rec_muxed[42]
    ivr_47_40_mux_sel6 <= int_rec_muxed[41]
    ivr_47_40 <= ivr_47_40_mux_dout
    ivr_39_32_mux_din0 <= lit(7, width: 3)
    ivr_39_32_mux_din1 <= lit(6, width: 3)
    ivr_39_32_mux_din2 <= lit(5, width: 3)
    ivr_39_32_mux_din3 <= lit(4, width: 3)
    ivr_39_32_mux_din4 <= lit(3, width: 3)
    ivr_39_32_mux_din5 <= lit(2, width: 3)
    ivr_39_32_mux_din6 <= lit(1, width: 3)
    ivr_39_32_mux_din7 <= lit(0, width: 3)
    ivr_39_32_mux_sel0 <= int_rec_muxed[39]
    ivr_39_32_mux_sel1 <= int_rec_muxed[38]
    ivr_39_32_mux_sel2 <= int_rec_muxed[37]
    ivr_39_32_mux_sel3 <= int_rec_muxed[36]
    ivr_39_32_mux_sel4 <= int_rec_muxed[35]
    ivr_39_32_mux_sel5 <= int_rec_muxed[34]
    ivr_39_32_mux_sel6 <= int_rec_muxed[33]
    ivr_39_32 <= ivr_39_32_mux_dout
    ivr_31_24_mux_din0 <= lit(7, width: 3)
    ivr_31_24_mux_din1 <= lit(6, width: 3)
    ivr_31_24_mux_din2 <= lit(5, width: 3)
    ivr_31_24_mux_din3 <= lit(4, width: 3)
    ivr_31_24_mux_din4 <= lit(3, width: 3)
    ivr_31_24_mux_din5 <= lit(2, width: 3)
    ivr_31_24_mux_din6 <= lit(1, width: 3)
    ivr_31_24_mux_din7 <= lit(0, width: 3)
    ivr_31_24_mux_sel0 <= int_rec_muxed[31]
    ivr_31_24_mux_sel1 <= int_rec_muxed[30]
    ivr_31_24_mux_sel2 <= int_rec_muxed[29]
    ivr_31_24_mux_sel3 <= int_rec_muxed[28]
    ivr_31_24_mux_sel4 <= int_rec_muxed[27]
    ivr_31_24_mux_sel5 <= int_rec_muxed[26]
    ivr_31_24_mux_sel6 <= int_rec_muxed[25]
    ivr_31_24 <= ivr_31_24_mux_dout
    ivr_23_16_mux_din0 <= lit(7, width: 3)
    ivr_23_16_mux_din1 <= lit(6, width: 3)
    ivr_23_16_mux_din2 <= lit(5, width: 3)
    ivr_23_16_mux_din3 <= lit(4, width: 3)
    ivr_23_16_mux_din4 <= lit(3, width: 3)
    ivr_23_16_mux_din5 <= lit(2, width: 3)
    ivr_23_16_mux_din6 <= lit(1, width: 3)
    ivr_23_16_mux_din7 <= lit(0, width: 3)
    ivr_23_16_mux_sel0 <= int_rec_muxed[23]
    ivr_23_16_mux_sel1 <= int_rec_muxed[22]
    ivr_23_16_mux_sel2 <= int_rec_muxed[21]
    ivr_23_16_mux_sel3 <= int_rec_muxed[20]
    ivr_23_16_mux_sel4 <= int_rec_muxed[19]
    ivr_23_16_mux_sel5 <= int_rec_muxed[18]
    ivr_23_16_mux_sel6 <= int_rec_muxed[17]
    ivr_23_16 <= ivr_23_16_mux_dout
    ivr_15_08_mux_din0 <= lit(7, width: 3)
    ivr_15_08_mux_din1 <= lit(6, width: 3)
    ivr_15_08_mux_din2 <= lit(5, width: 3)
    ivr_15_08_mux_din3 <= lit(4, width: 3)
    ivr_15_08_mux_din4 <= lit(3, width: 3)
    ivr_15_08_mux_din5 <= lit(2, width: 3)
    ivr_15_08_mux_din6 <= lit(1, width: 3)
    ivr_15_08_mux_din7 <= lit(0, width: 3)
    ivr_15_08_mux_sel0 <= int_rec_muxed[15]
    ivr_15_08_mux_sel1 <= int_rec_muxed[14]
    ivr_15_08_mux_sel2 <= int_rec_muxed[13]
    ivr_15_08_mux_sel3 <= int_rec_muxed[12]
    ivr_15_08_mux_sel4 <= int_rec_muxed[11]
    ivr_15_08_mux_sel5 <= int_rec_muxed[10]
    ivr_15_08_mux_sel6 <= int_rec_muxed[9]
    ivr_15_08 <= ivr_15_08_mux_dout
    ivr_07_00_mux_din0 <= lit(7, width: 3)
    ivr_07_00_mux_din1 <= lit(6, width: 3)
    ivr_07_00_mux_din2 <= lit(5, width: 3)
    ivr_07_00_mux_din3 <= lit(4, width: 3)
    ivr_07_00_mux_din4 <= lit(3, width: 3)
    ivr_07_00_mux_din5 <= lit(2, width: 3)
    ivr_07_00_mux_din6 <= lit(1, width: 3)
    ivr_07_00_mux_din7 <= lit(0, width: 3)
    ivr_07_00_mux_sel0 <= int_rec_muxed[7]
    ivr_07_00_mux_sel1 <= int_rec_muxed[6]
    ivr_07_00_mux_sel2 <= int_rec_muxed[5]
    ivr_07_00_mux_sel3 <= int_rec_muxed[4]
    ivr_07_00_mux_sel4 <= int_rec_muxed[3]
    ivr_07_00_mux_sel5 <= int_rec_muxed[2]
    ivr_07_00_mux_sel6 <= int_rec_muxed[1]
    ivr_07_00 <= ivr_07_00_mux_dout
    ivr_nor_din0 <= cat(
      int_rec_muxed[63..60], int_rec_muxed[55..52], int_rec_muxed[47..44], int_rec_muxed[39..36],
      int_rec_muxed[31..28], int_rec_muxed[23..20], int_rec_muxed[15..12]
    )
    ivr_nor_din1 <= cat(
      int_rec_muxed[59..56], int_rec_muxed[51..48], int_rec_muxed[43..40], int_rec_muxed[35..32],
      int_rec_muxed[27..24], int_rec_muxed[19..16], int_rec_muxed[11..8]
    )
    ivl_sel <= ivr_nor_dout
    ivr_nand_din0 <= cat(ivl_sel[27], ivl_sel[23], ivl_sel[19], ivl_sel[15], ivl_sel[11], ivl_sel[7], ivl_sel[3])
    ivr_nand_din1 <= cat(ivl_sel[26], ivl_sel[22], ivl_sel[18], ivl_sel[14], ivl_sel[10], ivl_sel[6], ivl_sel[2])
    ivr_nand_din2 <= cat(ivl_sel[25], ivl_sel[21], ivl_sel[17], ivl_sel[13], ivl_sel[9], ivl_sel[5], ivl_sel[1])
    ivr_nand_din3 <= cat(ivl_sel[24], ivl_sel[20], ivl_sel[16], ivl_sel[12], ivl_sel[8], ivl_sel[4], ivl_sel[0])
    incoming_vector_mux_sel <= ivr_nand_dout
    incoming_vector_mux_din0 <= cat(lit(7, width: 3), ivr_63_56)
    incoming_vector_mux_din1 <= cat(lit(6, width: 3), ivr_55_48)
    incoming_vector_mux_din2 <= cat(lit(5, width: 3), ivr_47_40)
    incoming_vector_mux_din3 <= cat(lit(4, width: 3), ivr_39_32)
    incoming_vector_mux_din4 <= cat(lit(3, width: 3), ivr_31_24)
    incoming_vector_mux_din5 <= cat(lit(2, width: 3), ivr_23_16)
    incoming_vector_mux_din6 <= cat(lit(1, width: 3), ivr_15_08)
    incoming_vector_mux_din7 <= cat(lit(0, width: 3), ivr_07_00)
    incoming_vector_mux_sel0 <= incoming_vector_mux_sel[6]
    incoming_vector_mux_sel1 <= incoming_vector_mux_sel[5]
    incoming_vector_mux_sel2 <= incoming_vector_mux_sel[4]
    incoming_vector_mux_sel3 <= incoming_vector_mux_sel[3]
    incoming_vector_mux_sel4 <= incoming_vector_mux_sel[2]
    incoming_vector_mux_sel5 <= incoming_vector_mux_sel[1]
    incoming_vector_mux_sel6 <= incoming_vector_mux_sel[0]
    incoming_vector_in <= incoming_vector_mux_dout
    incoming_vector <= incoming_vector_lat_dout
    enc_inc_vec_first_mux_din0 <= lit(1, width: 8)
    enc_inc_vec_first_mux_din1 <= lit(2, width: 8)
    enc_inc_vec_first_mux_din2 <= lit(4, width: 8)
    enc_inc_vec_first_mux_din3 <= lit(8, width: 8)
    enc_inc_vec_first_mux_din4 <= lit(16, width: 8)
    enc_inc_vec_first_mux_din5 <= lit(32, width: 8)
    enc_inc_vec_first_mux_din6 <= lit(64, width: 8)
    enc_inc_vec_first_mux_din7 <= lit(128, width: 8)
    enc_inc_vec_first_mux_sel <= incoming_vector[2..0]
    dec_inc_vec_first <= enc_inc_vec_first_mux_dout
    dec_inc_vec_mux_din0 <= cat(lit(0, width: 56), dec_inc_vec_first)
    dec_inc_vec_mux_din1 <= cat(lit(0, width: 48), dec_inc_vec_first, lit(0, width: 8))
    dec_inc_vec_mux_din2 <= cat(lit(0, width: 40), dec_inc_vec_first, lit(0, width: 16))
    dec_inc_vec_mux_din3 <= cat(lit(0, width: 32), dec_inc_vec_first, lit(0, width: 24))
    dec_inc_vec_mux_din4 <= cat(lit(0, width: 24), dec_inc_vec_first, lit(0, width: 32))
    dec_inc_vec_mux_din5 <= cat(lit(0, width: 16), dec_inc_vec_first, lit(0, width: 40))
    dec_inc_vec_mux_din6 <= cat(lit(0, width: 8), dec_inc_vec_first, lit(0, width: 48))
    dec_inc_vec_mux_din7 <= cat(dec_inc_vec_first, lit(0, width: 56))
    dec_inc_vec_mux_sel <= incoming_vector[5..3]
    dec_inc_vec <= dec_inc_vec_mux_dout
    int_rec_muxed_ <= int_rec_muxed_inv_dout
    inc_vec <= inc_vec_nor_dout
    int_rec_dis_mux_sel0 <= cxi_wr_int_dis[0]
    int_rec_dis_mux_sel1 <= cxi_wr_int_dis[1]
    int_rec_dis_mux_sel2 <= cxi_wr_int_dis[2]
    int_rec_dis_mux_sel3 <= cxi_wr_int_dis[3]
    int_rec_dis_mux_sel4 <= cxi_wr_int_dis[4]
    int_rec_dis_mux_sel5 <= cxi_wr_int_dis[5]
    int_rec_dis_mux_sel6 <= cxi_wr_int_dis[6]
    int_rec_dis_mux_sel7 <= cxi_wr_int_dis[7]
    int_rec_dis_muxed <= int_rec_dis_mux_dout
    set_clear_same_thread_mux_din0 <= cat(asi_wr_int_rec[0], asi_rd_inc_vec_2[0], cxi_wr_int_dis[0])
    set_clear_same_thread_mux_din1 <= cat(asi_wr_int_rec[1], asi_rd_inc_vec_2[1], cxi_wr_int_dis[1])
    set_clear_same_thread_mux_din2 <= cat(asi_wr_int_rec[2], asi_rd_inc_vec_2[2], cxi_wr_int_dis[2])
    set_clear_same_thread_mux_din3 <= cat(asi_wr_int_rec[3], asi_rd_inc_vec_2[3], cxi_wr_int_dis[3])
    set_clear_same_thread_mux_din4 <= cat(asi_wr_int_rec[4], asi_rd_inc_vec_2[4], cxi_wr_int_dis[4])
    set_clear_same_thread_mux_din5 <= cat(asi_wr_int_rec[5], asi_rd_inc_vec_2[5], cxi_wr_int_dis[5])
    set_clear_same_thread_mux_din6 <= cat(asi_wr_int_rec[6], asi_rd_inc_vec_2[6], cxi_wr_int_dis[6])
    set_clear_same_thread_mux_din7 <= cat(asi_wr_int_rec[7], asi_rd_inc_vec_2[7], cxi_wr_int_dis[7])
    set_clear_same_thread <= set_clear_same_thread_mux_dout[0]
    rd_inc_vec_2 <= set_clear_same_thread_mux_dout[1]
    wr_int_rec <= set_clear_same_thread_mux_dout[2]
    enc_int_dis_first_mux_din0 <= lit(1, width: 8)
    enc_int_dis_first_mux_din1 <= lit(2, width: 8)
    enc_int_dis_first_mux_din2 <= lit(4, width: 8)
    enc_int_dis_first_mux_din3 <= lit(8, width: 8)
    enc_int_dis_first_mux_din4 <= lit(16, width: 8)
    enc_int_dis_first_mux_din5 <= lit(32, width: 8)
    enc_int_dis_first_mux_din6 <= lit(64, width: 8)
    enc_int_dis_first_mux_din7 <= lit(128, width: 8)
    enc_int_dis_first_mux_sel <= cxi_int_dis_vec[2..0]
    dec_int_dis_first <= enc_int_dis_first_mux_dout
    dec_int_dis_mux_din0 <= cat(lit(0, width: 56), dec_int_dis_first)
    dec_int_dis_mux_din1 <= cat(lit(0, width: 48), dec_int_dis_first, lit(0, width: 8))
    dec_int_dis_mux_din2 <= cat(lit(0, width: 40), dec_int_dis_first, lit(0, width: 16))
    dec_int_dis_mux_din3 <= cat(lit(0, width: 32), dec_int_dis_first, lit(0, width: 24))
    dec_int_dis_mux_din4 <= cat(lit(0, width: 24), dec_int_dis_first, lit(0, width: 32))
    dec_int_dis_mux_din5 <= cat(lit(0, width: 16), dec_int_dis_first, lit(0, width: 40))
    dec_int_dis_mux_din6 <= cat(lit(0, width: 8), dec_int_dis_first, lit(0, width: 48))
    dec_int_dis_mux_din7 <= cat(dec_int_dis_first, lit(0, width: 56))
    dec_int_dis_mux_sel <= cxi_int_dis_vec[5..3]
    dec_int_dis <= dec_int_dis_mux_dout
    int_rec_dis_muxed_mux_sel0 <= lit(1, width: 1)
    int_dis <= int_rec_dis_muxed_mux_dout
    asi_lat_din1 <= cat(lit(0, width: 58), incoming_vector_in)
    asi_data <= asi_lat_dout
    asi_data_or_din0 <= cat(lit(0, width: 1).replicate(16), dfd_asi_data)
    asi_data_or_din1 <= cat(lit(0, width: 1).replicate(45), dfd_asi_desr)
    cth_asi_data <= asi_data_or_dout
    cth_irl_cleared <= irl_cleared_lat_dout
  end
end
