# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_pct_dp.v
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

# design/sys/iop/spc/tlu/rtl/tlu_pct_dp.v:35 (fixed configuration)
class TluPctDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_pct_dp"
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
  input :tcu_wmr_vec_mask
  input :dec_flush_b
  input :dec_inst_cnt, width: 2
  input :dec_raw_pick_p, width: 4
  input :exu_address_m, width: 46
  input :exu_oor_va_m
  input :mmu_itte_tag_data, width: 48
  input :asi_rd_pc, width: 4
  input :asi_rd_iaw
  input :asi_wr_iaw
  input :asi_wr_data, width: 48
  input :fls_tid_dec_b, width: 4
  input :fls_tid_dec_w, width: 4
  input :fls_pc_sel_npc, width: 4
  input :fls_pc_sel_npc_plus_4, width: 4
  input :fls_npc_sel_npc_plus_4, width: 4
  input :fls_npc_sel_npc_plus_8, width: 4
  input :fls_npc_sel_target, width: 4
  input :fls_npc_b_sel_npc
  input :fls_pc_is_npc
  input :fls_pstate_am_d_
  input :fls_pstate_am_b_
  input :fls_pstate_am_w_
  input :fls_npc_if_cnt_eq_1_d, width: 3
  input :fls_npc_if_cnt_eq_2_d, width: 3
  input :fls_npc_if_cnt_eq_3_d, width: 3
  input :fls_pct_pc_en, width: 4
  input :fls_pct_npc_en, width: 4
  input :trl_pc_sel_trap_pc, width: 4
  input :trl_npc_sel_trap_npc, width: 4
  input :trl_npc_sel_tnpc, width: 4
  input :trl_trap_type, width: 9
  input :trl_pc_thread_sel, width: 4
  input :trl_pc_pstate_am_
  input :trl_pc_sel_pc
  input :trl_pc_sel_npc
  input :trl_pc_sel_trap
  input :trl_pc_sel_reset
  input :trl_pc_done
  input :trl_pc_retry
  input :trl_pc_tte
  input :trl_pct_trap_pc_en
  input :trl_pct_tnpc_en
  input :tsd_tba, width: 34
  input :tsd_tpc, width: 46
  input :tsd_tpc_oor_va
  input :tsd_tnpc, width: 46
  input :tsd_tnpc_oor_va
  input :tsd_tnpc_nonseq
  input :tsd_asi_data_, width: 46
  input :tsd_pstate_am, width: 4
  output :scan_out
  output :wmr_scan_out
  output :pct_asi_data, width: 47
  output :pct_npc_0_w, width: 2
  output :pct_npc_1_w, width: 2
  output :pct_npc_2_w, width: 2
  output :pct_npc_3_w, width: 2
  output :pct_tsa_pc, width: 46
  output :pct_tsa_pc_oor_va
  output :pct_tsa_npc, width: 46
  output :pct_tsa_npc_oor_va
  output :pct_tsa_npc_nonseq
  output :pct_npc_is_nonseq, width: 4
  output :pct_pc_oor_va_e
  output :pct_iaw_exc_e, width: 2
  output :pct_shadow_pc_d, width: 46
  output :pct_npc_w, width: 46
  output :pct_target_b, width: 46
  output :pct_trl_wr_data, width: 17
  output :tsd_pc_w, width: 6
  output :tlu_pc_d, width: 46
  output :tlu_pc_w, width: 35
  output :tlu_trap_pc, width: 48

  wire :en
  wire :clk
  wire :stop
  wire :test
  wire :pce_ov
  wire :se
  wire :siclk
  wire :soclk
  wire :target_b_lat_scanin
  wire :target_b_lat_scanout
  wire :wmr_vec_mask
  wire :oor_va_b
  wire :target_b, width: 46
  wire :flush_b
  wire :pc_3_w_lat_scanin
  wire :pc_3_w_lat_scanout
  wire :trap_pc_oor_va
  wire :trap_pc, width: 48
  wire :pc_3_oor_va_w
  wire :pc_3_w, width: 46
  wire :npc_plus_4_noncrit_b, width: 46
  wire :npc_oor_va_b
  wire :npc_noncrit_b, width: 46
  wire :pc_2_w_lat_scanin
  wire :pc_2_w_lat_scanout
  wire :pc_2_oor_va_w
  wire :pc_2_w, width: 46
  wire :pc_1_w_lat_scanin
  wire :pc_1_w_lat_scanout
  wire :pc_1_oor_va_w
  wire :pc_1_w, width: 46
  wire :pc_0_w_lat_scanin
  wire :pc_0_w_lat_scanout
  wire :pc_0_oor_va_w
  wire :pc_0_w, width: 46
  wire :tnpc_lat_scanin
  wire :tnpc_lat_scanout
  wire :tnpc_nonseq
  wire :tnpc_oor_va
  wire :tnpc, width: 46
  wire :npc_3_w_lat_scanin
  wire :npc_3_w_lat_scanout
  wire :npc_3_nonseq
  wire :npc_3_oor_va_w
  wire :npc_3_w, width: 46
  wire :npc_plus_8_b, width: 46
  wire :npc_3_crit_w, width: 2
  wire :npc_2_w_lat_scanin
  wire :npc_2_w_lat_scanout
  wire :npc_2_nonseq
  wire :npc_2_oor_va_w
  wire :npc_2_w, width: 46
  wire :npc_2_crit_w, width: 2
  wire :npc_1_w_lat_scanin
  wire :npc_1_w_lat_scanout
  wire :npc_1_nonseq
  wire :npc_1_oor_va_w
  wire :npc_1_w, width: 46
  wire :npc_1_crit_w, width: 2
  wire :npc_0_w_lat_scanin
  wire :npc_0_w_lat_scanout
  wire :npc_0_nonseq
  wire :npc_0_oor_va_w
  wire :npc_0_w, width: 46
  wire :npc_0_crit_w, width: 2
  wire :npc_b, width: 46
  wire :npc_plus_4_b, width: 46
  wire :npc_33_02_plus_4_cout_b
  wire :npc_plus_4_b_unused, width: 2
  wire :npc_49_34_plus_4_cout_b_unused
  wire :npc_34_03_plus_8_cout_b
  wire :npc_plus_8_b_unused, width: 3
  wire :npc_50_35_plus_8_cout_b_unused
  wire :npc_b_mux_scanin
  wire :npc_b_mux_scanout
  wire :tsa_pc_oor_va_w
  wire :tsa_pc_unmasked_w, width: 46
  wire :tsa_pc_w, width: 16
  wire :npc_nonseq
  wire :tsa_npc_oor_va_w
  wire :tsa_npc_unmasked_w, width: 46
  wire :tsa_npc_w, width: 16
  wire :any_trap_pc, width: 46
  wire :wmr_vec_mask_, width: 5
  wire :reset_pc, width: 46
  wire :trap_pc_lat_scanin
  wire :trap_pc_lat_scanout
  wire :piped_pc_w, width: 43
  wire :piped_pc_pre_buf_w, width: 27
  wire :piped_pc_pre_buf_w_unused, width: 2
  wire :piped_pc_w_unused, width: 2
  wire :masked_pc_w, width: 16
  wire :tid_dec_buf_d, width: 4
  wire :pre_pc_oor_va_d
  wire :pre_pc_d, width: 46
  wire :pstate_am_, width: 4
  wire :rd_pc_pstate_am_in
  wire :tid_d_lat_scanin
  wire :tid_d_lat_scanout
  wire :prd_pc_pstate_am
  wire :rd_iaw
  wire :rd_pc, width: 4
  wire :tid_dec_d, width: 4
  wire :rd_iaw_
  wire :rd_pc_pstate_am_
  wire :pre_npc_oor_va_d
  wire :pre_npc_d, width: 46
  wire :pre_npc_noncrit_d, width: 46
  wire :npc_inc_unused, width: 42
  wire :npc_inc_d, width: 46
  wire :npc_inc_cout_d_unused
  wire :inst_cnt_nz
  wire :inst_cnt_, width: 2
  wire :npc_inc_0_d, width: 3
  wire :npc_inc_1_d, width: 3
  wire :npc_inc_2_d, width: 3
  wire :npc_inc_3_d, width: 3
  wire :pc_4_carry_d
  wire :tcu_muxtest_rep3
  wire :pc_oor_va_d
  wire :pc_d, width: 46
  wire :pc_noncrit_d, width: 46
  wire :masked_pc_oor_va_d
  wire :masked_pc_d, width: 16
  wire :pc_e_lat_scanin
  wire :pc_e_lat_scanout
  wire :pc_oor_va_e
  wire :pc_e, width: 46
  wire :iaw_lat_wmr_scanin
  wire :iaw_lat_wmr_scanout
  wire :iaw_en
  wire :iaw_va, width: 46
  wire :asi_data, width: 47
  wire :asi_data_0_, width: 47
  wire :clk_control_buf_din, width: 4
  wire :clk_control_buf_dout, width: 4
  wire :target_b_lat_din, width: 48
  wire :target_b_lat_dout, width: 48
  wire :target_b_buf_din1, width: 46
  wire :target_b_buf_dout, width: 46
  wire :pc_3_w_lat_din0, width: 47
  wire :pc_3_w_lat_din1, width: 47
  wire :pc_3_w_lat_din2, width: 47
  wire :pc_3_w_lat_din3, width: 47
  wire :pc_3_w_lat_din4, width: 47
  wire :pc_3_w_lat_sel0
  wire :pc_3_w_lat_sel2
  wire :pc_3_w_lat_sel3
  wire :pc_3_w_lat_en
  wire :pc_3_w_lat_dout, width: 47
  wire :pc_2_w_lat_din0, width: 47
  wire :pc_2_w_lat_din1, width: 47
  wire :pc_2_w_lat_din2, width: 47
  wire :pc_2_w_lat_din3, width: 47
  wire :pc_2_w_lat_din4, width: 47
  wire :pc_2_w_lat_sel0
  wire :pc_2_w_lat_sel2
  wire :pc_2_w_lat_sel3
  wire :pc_2_w_lat_en
  wire :pc_2_w_lat_dout, width: 47
  wire :pc_1_w_lat_din0, width: 47
  wire :pc_1_w_lat_din1, width: 47
  wire :pc_1_w_lat_din2, width: 47
  wire :pc_1_w_lat_din3, width: 47
  wire :pc_1_w_lat_din4, width: 47
  wire :pc_1_w_lat_sel0
  wire :pc_1_w_lat_sel2
  wire :pc_1_w_lat_sel3
  wire :pc_1_w_lat_en
  wire :pc_1_w_lat_dout, width: 47
  wire :pc_0_w_lat_din0, width: 47
  wire :pc_0_w_lat_din1, width: 47
  wire :pc_0_w_lat_din2, width: 47
  wire :pc_0_w_lat_din3, width: 47
  wire :pc_0_w_lat_din4, width: 47
  wire :pc_0_w_lat_sel0
  wire :pc_0_w_lat_sel2
  wire :pc_0_w_lat_sel3
  wire :pc_0_w_lat_en
  wire :pc_0_w_lat_dout, width: 47
  wire :tnpc_lat_din, width: 48
  wire :tnpc_lat_dout, width: 48
  wire :npc_3_w_lat_din0, width: 48
  wire :npc_3_w_lat_din1, width: 48
  wire :npc_3_w_lat_din2, width: 48
  wire :npc_3_w_lat_din3, width: 48
  wire :npc_3_w_lat_din4, width: 48
  wire :npc_3_w_lat_din5, width: 48
  wire :npc_3_w_lat_din6, width: 48
  wire :npc_3_w_lat_sel0
  wire :npc_3_w_lat_sel1
  wire :npc_3_w_lat_sel3
  wire :npc_3_w_lat_sel4
  wire :npc_3_w_lat_sel5
  wire :npc_3_w_lat_en
  wire :npc_3_w_lat_dout, width: 48
  wire :npc_3_w_buf_dout, width: 2
  wire :npc_2_w_lat_din0, width: 48
  wire :npc_2_w_lat_din1, width: 48
  wire :npc_2_w_lat_din2, width: 48
  wire :npc_2_w_lat_din3, width: 48
  wire :npc_2_w_lat_din4, width: 48
  wire :npc_2_w_lat_din5, width: 48
  wire :npc_2_w_lat_din6, width: 48
  wire :npc_2_w_lat_sel0
  wire :npc_2_w_lat_sel1
  wire :npc_2_w_lat_sel3
  wire :npc_2_w_lat_sel4
  wire :npc_2_w_lat_sel5
  wire :npc_2_w_lat_en
  wire :npc_2_w_lat_dout, width: 48
  wire :npc_2_w_buf_dout, width: 2
  wire :npc_1_w_lat_din0, width: 48
  wire :npc_1_w_lat_din1, width: 48
  wire :npc_1_w_lat_din2, width: 48
  wire :npc_1_w_lat_din3, width: 48
  wire :npc_1_w_lat_din4, width: 48
  wire :npc_1_w_lat_din5, width: 48
  wire :npc_1_w_lat_din6, width: 48
  wire :npc_1_w_lat_sel0
  wire :npc_1_w_lat_sel1
  wire :npc_1_w_lat_sel3
  wire :npc_1_w_lat_sel4
  wire :npc_1_w_lat_sel5
  wire :npc_1_w_lat_en
  wire :npc_1_w_lat_dout, width: 48
  wire :npc_1_w_buf_dout, width: 2
  wire :npc_0_w_lat_din0, width: 48
  wire :npc_0_w_lat_din1, width: 48
  wire :npc_0_w_lat_din2, width: 48
  wire :npc_0_w_lat_din3, width: 48
  wire :npc_0_w_lat_din4, width: 48
  wire :npc_0_w_lat_din5, width: 48
  wire :npc_0_w_lat_din6, width: 48
  wire :npc_0_w_lat_sel0
  wire :npc_0_w_lat_sel1
  wire :npc_0_w_lat_sel3
  wire :npc_0_w_lat_sel4
  wire :npc_0_w_lat_sel5
  wire :npc_0_w_lat_en
  wire :npc_0_w_lat_dout, width: 48
  wire :npc_0_w_buf_dout, width: 2
  wire :npc_incr_mux_din0, width: 47
  wire :npc_incr_mux_sel0
  wire :npc_incr_mux_din1, width: 47
  wire :npc_incr_mux_sel1
  wire :npc_incr_mux_din2, width: 47
  wire :npc_incr_mux_sel2
  wire :npc_incr_mux_din3, width: 47
  wire :npc_incr_mux_sel3
  wire :npc_incr_mux_dout, width: 47
  wire :npc_buf_dout, width: 46
  wire :npc_33_02_plus_4_b_inc_din, width: 32
  wire :npc_33_02_plus_4_b_inc_cin
  wire :npc_33_02_plus_4_b_inc_dout, width: 32
  wire :npc_plus_4_u_b_inc_din, width: 16
  wire :npc_plus_4_u_b_inc_dout, width: 16
  wire :npc_plus_4_noncrit_b_buf_dout, width: 46
  wire :npc_34_03_plus_8_b_inc_din, width: 32
  wire :npc_34_03_plus_8_b_inc_cin
  wire :npc_34_03_plus_8_b_inc_dout, width: 32
  wire :npc_47_35_plus_8_b_inc_din, width: 16
  wire :npc_47_35_plus_8_b_inc_dout, width: 16
  wire :npc_w_lat_dout, width: 46
  wire :pc_mux_din0, width: 47
  wire :pc_mux_sel0
  wire :pc_mux_din1, width: 47
  wire :pc_mux_sel1
  wire :pc_mux_din2, width: 47
  wire :pc_mux_sel2
  wire :pc_mux_din3, width: 47
  wire :pc_mux_sel3
  wire :pc_mux_dout, width: 47
  wire :tsa_pc_w_and_din0, width: 16
  wire :tsa_pc_w_and_din1, width: 16
  wire :tsa_pc_w_and_dout, width: 16
  wire :npc_mux_din0, width: 48
  wire :npc_mux_sel0
  wire :npc_mux_din1, width: 48
  wire :npc_mux_sel1
  wire :npc_mux_din2, width: 48
  wire :npc_mux_sel2
  wire :npc_mux_din3, width: 48
  wire :npc_mux_sel3
  wire :npc_mux_dout, width: 48
  wire :tsa_npc_w_and_din0, width: 16
  wire :tsa_npc_w_and_din1, width: 16
  wire :tsa_npc_w_and_dout, width: 16
  wire :reset_pc_inv_din, width: 5
  wire :reset_pc_inv_dout, width: 5
  wire :trap_pc_lat_din0, width: 48
  wire :trap_pc_lat_din1, width: 48
  wire :trap_pc_lat_din2, width: 48
  wire :trap_pc_lat_din3, width: 48
  wire :trap_pc_lat_din4, width: 48
  wire :trap_pc_lat_din5, width: 48
  wire :trap_pc_lat_dout, width: 48
  wire :piped_pc_w_mux_din0, width: 43
  wire :piped_pc_w_mux_sel0
  wire :piped_pc_w_mux_din1, width: 43
  wire :piped_pc_w_mux_sel1
  wire :piped_pc_w_mux_din2, width: 43
  wire :piped_pc_w_mux_sel2
  wire :piped_pc_w_mux_din3, width: 43
  wire :piped_pc_w_mux_sel3
  wire :piped_pc_w_mux_dout, width: 43
  wire :piped_pc_w_buf_dout, width: 27
  wire :masked_pc_w_and_din0, width: 16
  wire :masked_pc_w_and_din1, width: 16
  wire :masked_pc_w_and_dout, width: 16
  wire :pre_pc_d_mux_din0, width: 47
  wire :pre_pc_d_mux_sel0
  wire :pre_pc_d_mux_din1, width: 47
  wire :pre_pc_d_mux_sel1
  wire :pre_pc_d_mux_din2, width: 47
  wire :pre_pc_d_mux_sel2
  wire :pre_pc_d_mux_din3, width: 47
  wire :pre_pc_d_mux_sel3
  wire :pre_pc_d_mux_dout, width: 47
  wire :pstate_am_b_nand_dout, width: 4
  wire :rd_pc_pstate_am_in_nand_din0
  wire :rd_pc_pstate_am_in_nand_din1
  wire :rd_pc_pstate_am_in_nand_din2
  wire :rd_pc_pstate_am_in_nand_din3
  wire :tid_d_lat_din, width: 10
  wire :tid_d_lat_dout, width: 10
  wire :tid_d_buf_dout, width: 4
  wire :pre_npc_d_mux_din0, width: 47
  wire :pre_npc_d_mux_sel0
  wire :pre_npc_d_mux_din1, width: 47
  wire :pre_npc_d_mux_sel1
  wire :pre_npc_d_mux_din2, width: 47
  wire :pre_npc_d_mux_sel2
  wire :pre_npc_d_mux_din3, width: 47
  wire :pre_npc_d_mux_sel3
  wire :pre_npc_d_mux_dout, width: 47
  wire :pre_npc_noncrit_d_buf_dout, width: 46
  wire :pc_d_47_04_inc_din, width: 64
  wire :pc_d_47_04_inc_cin
  wire :pc_d_47_04_inc_dout, width: 64
  wire :inst_cnt_nz_or_din0
  wire :inst_cnt_nz_or_din1
  wire :inst_cnt_inv_inv_dout, width: 2
  wire :npc_inc_0_d_nand_din0, width: 3
  wire :npc_inc_0_d_nand_din1, width: 3
  wire :npc_inc_0_d_nand_din2, width: 3
  wire :npc_inc_0_d_nand_dout, width: 3
  wire :npc_inc_1_d_nand_din1, width: 3
  wire :npc_inc_1_d_nand_din2, width: 3
  wire :npc_inc_1_d_nand_dout, width: 3
  wire :npc_inc_2_d_nand_din1, width: 3
  wire :npc_inc_2_d_nand_din2, width: 3
  wire :npc_inc_2_d_nand_dout, width: 3
  wire :npc_inc_3_d_nand_din1, width: 3
  wire :npc_inc_3_d_nand_din2, width: 3
  wire :npc_inc_3_d_nand_dout, width: 3
  wire :npc_inc_d_nand_dout, width: 3
  wire :pc_d_mux_din0, width: 47
  wire :pc_d_mux_din1, width: 47
  wire :pc_d_mux_din2, width: 47
  wire :pc_d_mux_din3, width: 47
  wire :pc_d_mux_dout, width: 47
  wire :pc_noncrit_d_buf_dout, width: 46
  wire :am_and_din0, width: 17
  wire :am_and_din1, width: 17
  wire :am_and_dout, width: 17
  wire :pc_e_lat_din, width: 47
  wire :pc_e_lat_dout, width: 47
  wire :iaw_lat_din, width: 47
  wire :iaw_lat_dout, width: 47
  wire :wr_data_buf_din, width: 17
  wire :wr_data_buf_dout, width: 17
  wire :iaw_47_34_cmp_din0, width: 16
  wire :iaw_47_34_cmp_din1, width: 16
  wire :iaw_47_34_cmp_dout
  wire :iaw_33_02_cmp_din0, width: 32
  wire :iaw_33_02_cmp_din1, width: 32
  wire :iaw_33_02_cmp_dout
  wire :asi_pc_mux_din0, width: 47
  wire :asi_pc_mux_sel0
  wire :asi_pc_mux_din1, width: 47
  wire :asi_pc_mux_sel1
  wire :asi_pc_mux_din2, width: 47
  wire :asi_pc_mux_sel2
  wire :asi_pc_mux_din3, width: 47
  wire :asi_pc_mux_sel3
  wire :asi_pc_mux_din4, width: 47
  wire :asi_pc_mux_dout, width: 47
  wire :asi_data_0_b_nand_din0, width: 47
  wire :asi_data_0_b_nand_dout, width: 47
  wire :asi_data_nand_din0, width: 47
  wire :asi_data_nand_dout, width: 47
  wire :npc_plus_8_b_0_0
  wire :npc_plus_8_b_45_33, width: 13
  wire :reset_pc_5_3, width: 3
  wire :reset_pc_45_6, width: 40
  wire :npc_3_w_45_2, width: 44
  wire :npc_2_w_45_2, width: 44
  wire :npc_1_w_45_2, width: 44
  wire :npc_0_w_45_2, width: 44
  wire :npc_plus_4_b_45_32, width: 14
  wire :piped_pc_w_42_27, width: 16
  wire :npc_inc_d_1_0, width: 2
  wire :npc_inc_d_23_2, width: 22
  wire :npc_inc_d_45_24, width: 22
  wire :npc_inc_unused_7_0, width: 8
  wire :npc_inc_unused_41_30, width: 12
  wire :pct_trl_wr_data_1_0, width: 2
  wire :pct_trl_wr_data_16_2, width: 15

  instance :clk_control_buf, TluPctDpBuffMacroWidth4
  port :clk_control_buf_din => [:clk_control_buf, :din]
  port [:clk_control_buf, :dout] => :clk_control_buf_dout

  instance :target_b_lat, TluPctDpMsffMacroStack48cWidth48
  port :target_b_lat_din => [:target_b_lat, :din]
  port :clk => [:target_b_lat, :clk]
  port :en => [:target_b_lat, :en]
  port :se => [:target_b_lat, :se]
  port :target_b_lat_scanin => [:target_b_lat, :scan_in]
  port :siclk => [:target_b_lat, :siclk]
  port :soclk => [:target_b_lat, :soclk]
  port :pce_ov => [:target_b_lat, :pce_ov]
  port :stop => [:target_b_lat, :stop]
  port [:target_b_lat, :dout] => :target_b_lat_dout
  port [:target_b_lat, :scan_out] => :target_b_lat_scanout

  instance :target_b_buf, TluPctDpAndMacroPorts2Stack48cWidth46
  port :target_b => [:target_b_buf, :din0]
  port :target_b_buf_din1 => [:target_b_buf, :din1]
  port [:target_b_buf, :dout] => :target_b_buf_dout

  instance :flush_b_buf, TluPctDpBuffMacroStack48cWidth1
  port :dec_flush_b => [:flush_b_buf, :din]
  port [:flush_b_buf, :dout] => :flush_b

  instance :pc_3_w_lat, TluPctDpMsffMacroMuxAopePorts5Stack48cWidth47
  port :pc_3_w_lat_din0 => [:pc_3_w_lat, :din0]
  port :pc_3_w_lat_din1 => [:pc_3_w_lat, :din1]
  port :pc_3_w_lat_din2 => [:pc_3_w_lat, :din2]
  port :pc_3_w_lat_din3 => [:pc_3_w_lat, :din3]
  port :pc_3_w_lat_din4 => [:pc_3_w_lat, :din4]
  port :pc_3_w_lat_sel0 => [:pc_3_w_lat, :sel0]
  port :flush_b => [:pc_3_w_lat, :sel1]
  port :pc_3_w_lat_sel2 => [:pc_3_w_lat, :sel2]
  port :pc_3_w_lat_sel3 => [:pc_3_w_lat, :sel3]
  port :clk => [:pc_3_w_lat, :clk]
  port :pc_3_w_lat_en => [:pc_3_w_lat, :en]
  port :se => [:pc_3_w_lat, :se]
  port :pc_3_w_lat_scanin => [:pc_3_w_lat, :scan_in]
  port :siclk => [:pc_3_w_lat, :siclk]
  port :soclk => [:pc_3_w_lat, :soclk]
  port :pce_ov => [:pc_3_w_lat, :pce_ov]
  port :stop => [:pc_3_w_lat, :stop]
  port [:pc_3_w_lat, :dout] => :pc_3_w_lat_dout
  port [:pc_3_w_lat, :scan_out] => :pc_3_w_lat_scanout

  instance :pc_2_w_lat, TluPctDpMsffMacroMuxAopePorts5Stack48cWidth47
  port :pc_2_w_lat_din0 => [:pc_2_w_lat, :din0]
  port :pc_2_w_lat_din1 => [:pc_2_w_lat, :din1]
  port :pc_2_w_lat_din2 => [:pc_2_w_lat, :din2]
  port :pc_2_w_lat_din3 => [:pc_2_w_lat, :din3]
  port :pc_2_w_lat_din4 => [:pc_2_w_lat, :din4]
  port :pc_2_w_lat_sel0 => [:pc_2_w_lat, :sel0]
  port :flush_b => [:pc_2_w_lat, :sel1]
  port :pc_2_w_lat_sel2 => [:pc_2_w_lat, :sel2]
  port :pc_2_w_lat_sel3 => [:pc_2_w_lat, :sel3]
  port :clk => [:pc_2_w_lat, :clk]
  port :pc_2_w_lat_en => [:pc_2_w_lat, :en]
  port :se => [:pc_2_w_lat, :se]
  port :pc_2_w_lat_scanin => [:pc_2_w_lat, :scan_in]
  port :siclk => [:pc_2_w_lat, :siclk]
  port :soclk => [:pc_2_w_lat, :soclk]
  port :pce_ov => [:pc_2_w_lat, :pce_ov]
  port :stop => [:pc_2_w_lat, :stop]
  port [:pc_2_w_lat, :dout] => :pc_2_w_lat_dout
  port [:pc_2_w_lat, :scan_out] => :pc_2_w_lat_scanout

  instance :pc_1_w_lat, TluPctDpMsffMacroMuxAopePorts5Stack48cWidth47
  port :pc_1_w_lat_din0 => [:pc_1_w_lat, :din0]
  port :pc_1_w_lat_din1 => [:pc_1_w_lat, :din1]
  port :pc_1_w_lat_din2 => [:pc_1_w_lat, :din2]
  port :pc_1_w_lat_din3 => [:pc_1_w_lat, :din3]
  port :pc_1_w_lat_din4 => [:pc_1_w_lat, :din4]
  port :pc_1_w_lat_sel0 => [:pc_1_w_lat, :sel0]
  port :flush_b => [:pc_1_w_lat, :sel1]
  port :pc_1_w_lat_sel2 => [:pc_1_w_lat, :sel2]
  port :pc_1_w_lat_sel3 => [:pc_1_w_lat, :sel3]
  port :clk => [:pc_1_w_lat, :clk]
  port :pc_1_w_lat_en => [:pc_1_w_lat, :en]
  port :se => [:pc_1_w_lat, :se]
  port :pc_1_w_lat_scanin => [:pc_1_w_lat, :scan_in]
  port :siclk => [:pc_1_w_lat, :siclk]
  port :soclk => [:pc_1_w_lat, :soclk]
  port :pce_ov => [:pc_1_w_lat, :pce_ov]
  port :stop => [:pc_1_w_lat, :stop]
  port [:pc_1_w_lat, :dout] => :pc_1_w_lat_dout
  port [:pc_1_w_lat, :scan_out] => :pc_1_w_lat_scanout

  instance :pc_0_w_lat, TluPctDpMsffMacroMuxAopePorts5Stack48cWidth47
  port :pc_0_w_lat_din0 => [:pc_0_w_lat, :din0]
  port :pc_0_w_lat_din1 => [:pc_0_w_lat, :din1]
  port :pc_0_w_lat_din2 => [:pc_0_w_lat, :din2]
  port :pc_0_w_lat_din3 => [:pc_0_w_lat, :din3]
  port :pc_0_w_lat_din4 => [:pc_0_w_lat, :din4]
  port :pc_0_w_lat_sel0 => [:pc_0_w_lat, :sel0]
  port :flush_b => [:pc_0_w_lat, :sel1]
  port :pc_0_w_lat_sel2 => [:pc_0_w_lat, :sel2]
  port :pc_0_w_lat_sel3 => [:pc_0_w_lat, :sel3]
  port :clk => [:pc_0_w_lat, :clk]
  port :pc_0_w_lat_en => [:pc_0_w_lat, :en]
  port :se => [:pc_0_w_lat, :se]
  port :pc_0_w_lat_scanin => [:pc_0_w_lat, :scan_in]
  port :siclk => [:pc_0_w_lat, :siclk]
  port :soclk => [:pc_0_w_lat, :soclk]
  port :pce_ov => [:pc_0_w_lat, :pce_ov]
  port :stop => [:pc_0_w_lat, :stop]
  port [:pc_0_w_lat, :dout] => :pc_0_w_lat_dout
  port [:pc_0_w_lat, :scan_out] => :pc_0_w_lat_scanout

  instance :tnpc_lat, TluPctDpMsffMacroMinbuff1Stack48cWidth48
  port :tnpc_lat_din => [:tnpc_lat, :din]
  port :clk => [:tnpc_lat, :clk]
  port :trl_pct_tnpc_en => [:tnpc_lat, :en]
  port :se => [:tnpc_lat, :se]
  port :tnpc_lat_scanin => [:tnpc_lat, :scan_in]
  port :siclk => [:tnpc_lat, :siclk]
  port :soclk => [:tnpc_lat, :soclk]
  port :pce_ov => [:tnpc_lat, :pce_ov]
  port :stop => [:tnpc_lat, :stop]
  port [:tnpc_lat, :dout] => :tnpc_lat_dout
  port [:tnpc_lat, :scan_out] => :tnpc_lat_scanout

  instance :npc_3_w_lat, TluPctDpMsffMacroMuxAopePorts7Stack48cWidth48
  port :npc_3_w_lat_din0 => [:npc_3_w_lat, :din0]
  port :npc_3_w_lat_din1 => [:npc_3_w_lat, :din1]
  port :npc_3_w_lat_din2 => [:npc_3_w_lat, :din2]
  port :npc_3_w_lat_din3 => [:npc_3_w_lat, :din3]
  port :npc_3_w_lat_din4 => [:npc_3_w_lat, :din4]
  port :npc_3_w_lat_din5 => [:npc_3_w_lat, :din5]
  port :npc_3_w_lat_din6 => [:npc_3_w_lat, :din6]
  port :npc_3_w_lat_sel0 => [:npc_3_w_lat, :sel0]
  port :npc_3_w_lat_sel1 => [:npc_3_w_lat, :sel1]
  port :flush_b => [:npc_3_w_lat, :sel2]
  port :npc_3_w_lat_sel3 => [:npc_3_w_lat, :sel3]
  port :npc_3_w_lat_sel4 => [:npc_3_w_lat, :sel4]
  port :npc_3_w_lat_sel5 => [:npc_3_w_lat, :sel5]
  port :clk => [:npc_3_w_lat, :clk]
  port :npc_3_w_lat_en => [:npc_3_w_lat, :en]
  port :se => [:npc_3_w_lat, :se]
  port :npc_3_w_lat_scanin => [:npc_3_w_lat, :scan_in]
  port :siclk => [:npc_3_w_lat, :siclk]
  port :soclk => [:npc_3_w_lat, :soclk]
  port :pce_ov => [:npc_3_w_lat, :pce_ov]
  port :stop => [:npc_3_w_lat, :stop]
  port [:npc_3_w_lat, :dout] => :npc_3_w_lat_dout
  port [:npc_3_w_lat, :scan_out] => :npc_3_w_lat_scanout

  instance :npc_3_w_buf, TluPctDpBuffMacroStack48cWidth2
  port :npc_3_crit_w => [:npc_3_w_buf, :din]
  port [:npc_3_w_buf, :dout] => :npc_3_w_buf_dout

  instance :npc_2_w_lat, TluPctDpMsffMacroMuxAopePorts7Stack48cWidth48
  port :npc_2_w_lat_din0 => [:npc_2_w_lat, :din0]
  port :npc_2_w_lat_din1 => [:npc_2_w_lat, :din1]
  port :npc_2_w_lat_din2 => [:npc_2_w_lat, :din2]
  port :npc_2_w_lat_din3 => [:npc_2_w_lat, :din3]
  port :npc_2_w_lat_din4 => [:npc_2_w_lat, :din4]
  port :npc_2_w_lat_din5 => [:npc_2_w_lat, :din5]
  port :npc_2_w_lat_din6 => [:npc_2_w_lat, :din6]
  port :npc_2_w_lat_sel0 => [:npc_2_w_lat, :sel0]
  port :npc_2_w_lat_sel1 => [:npc_2_w_lat, :sel1]
  port :flush_b => [:npc_2_w_lat, :sel2]
  port :npc_2_w_lat_sel3 => [:npc_2_w_lat, :sel3]
  port :npc_2_w_lat_sel4 => [:npc_2_w_lat, :sel4]
  port :npc_2_w_lat_sel5 => [:npc_2_w_lat, :sel5]
  port :clk => [:npc_2_w_lat, :clk]
  port :npc_2_w_lat_en => [:npc_2_w_lat, :en]
  port :se => [:npc_2_w_lat, :se]
  port :npc_2_w_lat_scanin => [:npc_2_w_lat, :scan_in]
  port :siclk => [:npc_2_w_lat, :siclk]
  port :soclk => [:npc_2_w_lat, :soclk]
  port :pce_ov => [:npc_2_w_lat, :pce_ov]
  port :stop => [:npc_2_w_lat, :stop]
  port [:npc_2_w_lat, :dout] => :npc_2_w_lat_dout
  port [:npc_2_w_lat, :scan_out] => :npc_2_w_lat_scanout

  instance :npc_2_w_buf, TluPctDpBuffMacroStack48cWidth2
  port :npc_2_crit_w => [:npc_2_w_buf, :din]
  port [:npc_2_w_buf, :dout] => :npc_2_w_buf_dout

  instance :npc_1_w_lat, TluPctDpMsffMacroMuxAopePorts7Stack48cWidth48
  port :npc_1_w_lat_din0 => [:npc_1_w_lat, :din0]
  port :npc_1_w_lat_din1 => [:npc_1_w_lat, :din1]
  port :npc_1_w_lat_din2 => [:npc_1_w_lat, :din2]
  port :npc_1_w_lat_din3 => [:npc_1_w_lat, :din3]
  port :npc_1_w_lat_din4 => [:npc_1_w_lat, :din4]
  port :npc_1_w_lat_din5 => [:npc_1_w_lat, :din5]
  port :npc_1_w_lat_din6 => [:npc_1_w_lat, :din6]
  port :npc_1_w_lat_sel0 => [:npc_1_w_lat, :sel0]
  port :npc_1_w_lat_sel1 => [:npc_1_w_lat, :sel1]
  port :flush_b => [:npc_1_w_lat, :sel2]
  port :npc_1_w_lat_sel3 => [:npc_1_w_lat, :sel3]
  port :npc_1_w_lat_sel4 => [:npc_1_w_lat, :sel4]
  port :npc_1_w_lat_sel5 => [:npc_1_w_lat, :sel5]
  port :clk => [:npc_1_w_lat, :clk]
  port :npc_1_w_lat_en => [:npc_1_w_lat, :en]
  port :se => [:npc_1_w_lat, :se]
  port :npc_1_w_lat_scanin => [:npc_1_w_lat, :scan_in]
  port :siclk => [:npc_1_w_lat, :siclk]
  port :soclk => [:npc_1_w_lat, :soclk]
  port :pce_ov => [:npc_1_w_lat, :pce_ov]
  port :stop => [:npc_1_w_lat, :stop]
  port [:npc_1_w_lat, :dout] => :npc_1_w_lat_dout
  port [:npc_1_w_lat, :scan_out] => :npc_1_w_lat_scanout

  instance :npc_1_w_buf, TluPctDpBuffMacroStack48cWidth2
  port :npc_1_crit_w => [:npc_1_w_buf, :din]
  port [:npc_1_w_buf, :dout] => :npc_1_w_buf_dout

  instance :npc_0_w_lat, TluPctDpMsffMacroMuxAopePorts7Stack48cWidth48
  port :npc_0_w_lat_din0 => [:npc_0_w_lat, :din0]
  port :npc_0_w_lat_din1 => [:npc_0_w_lat, :din1]
  port :npc_0_w_lat_din2 => [:npc_0_w_lat, :din2]
  port :npc_0_w_lat_din3 => [:npc_0_w_lat, :din3]
  port :npc_0_w_lat_din4 => [:npc_0_w_lat, :din4]
  port :npc_0_w_lat_din5 => [:npc_0_w_lat, :din5]
  port :npc_0_w_lat_din6 => [:npc_0_w_lat, :din6]
  port :npc_0_w_lat_sel0 => [:npc_0_w_lat, :sel0]
  port :npc_0_w_lat_sel1 => [:npc_0_w_lat, :sel1]
  port :flush_b => [:npc_0_w_lat, :sel2]
  port :npc_0_w_lat_sel3 => [:npc_0_w_lat, :sel3]
  port :npc_0_w_lat_sel4 => [:npc_0_w_lat, :sel4]
  port :npc_0_w_lat_sel5 => [:npc_0_w_lat, :sel5]
  port :clk => [:npc_0_w_lat, :clk]
  port :npc_0_w_lat_en => [:npc_0_w_lat, :en]
  port :se => [:npc_0_w_lat, :se]
  port :npc_0_w_lat_scanin => [:npc_0_w_lat, :scan_in]
  port :siclk => [:npc_0_w_lat, :siclk]
  port :soclk => [:npc_0_w_lat, :soclk]
  port :pce_ov => [:npc_0_w_lat, :pce_ov]
  port :stop => [:npc_0_w_lat, :stop]
  port [:npc_0_w_lat, :dout] => :npc_0_w_lat_dout
  port [:npc_0_w_lat, :scan_out] => :npc_0_w_lat_scanout

  instance :npc_0_w_buf, TluPctDpBuffMacroStack48cWidth2
  port :npc_0_crit_w => [:npc_0_w_buf, :din]
  port [:npc_0_w_buf, :dout] => :npc_0_w_buf_dout

  instance :npc_incr_mux, TluPctDpMuxMacroDmux8xMuxAonpePorts4Stack48cWidth47
  port :npc_incr_mux_din0 => [:npc_incr_mux, :din0]
  port :npc_incr_mux_sel0 => [:npc_incr_mux, :sel0]
  port :npc_incr_mux_din1 => [:npc_incr_mux, :din1]
  port :npc_incr_mux_sel1 => [:npc_incr_mux, :sel1]
  port :npc_incr_mux_din2 => [:npc_incr_mux, :din2]
  port :npc_incr_mux_sel2 => [:npc_incr_mux, :sel2]
  port :npc_incr_mux_din3 => [:npc_incr_mux, :din3]
  port :npc_incr_mux_sel3 => [:npc_incr_mux, :sel3]
  port [:npc_incr_mux, :dout] => :npc_incr_mux_dout

  instance :npc_buf, TluPctDpBuffMacroStack48cWidth46
  port :npc_b => [:npc_buf, :din]
  port [:npc_buf, :dout] => :npc_buf_dout

  instance :npc_33_02_plus_4_b_inc, TluPctDpIncrementMacroWidth32
  port :npc_33_02_plus_4_b_inc_din => [:npc_33_02_plus_4_b_inc, :din]
  port :npc_33_02_plus_4_b_inc_cin => [:npc_33_02_plus_4_b_inc, :cin]
  port [:npc_33_02_plus_4_b_inc, :dout] => :npc_33_02_plus_4_b_inc_dout
  port [:npc_33_02_plus_4_b_inc, :cout] => :npc_33_02_plus_4_cout_b

  instance :npc_plus_4_u_b_inc, TluPctDpIncrementMacroWidth16
  port :npc_plus_4_u_b_inc_din => [:npc_plus_4_u_b_inc, :din]
  port :npc_33_02_plus_4_cout_b => [:npc_plus_4_u_b_inc, :cin]
  port [:npc_plus_4_u_b_inc, :dout] => :npc_plus_4_u_b_inc_dout
  port [:npc_plus_4_u_b_inc, :cout] => :npc_49_34_plus_4_cout_b_unused

  instance :npc_plus_4_noncrit_b_buf, TluPctDpBuffMacroStack48cWidth46
  port :npc_plus_4_b => [:npc_plus_4_noncrit_b_buf, :din]
  port [:npc_plus_4_noncrit_b_buf, :dout] => :npc_plus_4_noncrit_b_buf_dout

  instance :npc_34_03_plus_8_b_inc, TluPctDpIncrementMacroWidth32
  port :npc_34_03_plus_8_b_inc_din => [:npc_34_03_plus_8_b_inc, :din]
  port :npc_34_03_plus_8_b_inc_cin => [:npc_34_03_plus_8_b_inc, :cin]
  port [:npc_34_03_plus_8_b_inc, :dout] => :npc_34_03_plus_8_b_inc_dout
  port [:npc_34_03_plus_8_b_inc, :cout] => :npc_34_03_plus_8_cout_b

  instance :npc_47_35_plus_8_b_inc, TluPctDpIncrementMacroWidth16
  port :npc_47_35_plus_8_b_inc_din => [:npc_47_35_plus_8_b_inc, :din]
  port :npc_34_03_plus_8_cout_b => [:npc_47_35_plus_8_b_inc, :cin]
  port [:npc_47_35_plus_8_b_inc, :dout] => :npc_47_35_plus_8_b_inc_dout
  port [:npc_47_35_plus_8_b_inc, :cout] => :npc_50_35_plus_8_cout_b_unused

  instance :npc_w_lat, TluPctDpMsffMacroMuxPgpePorts2Stack48cWidth46
  port :npc_noncrit_b => [:npc_w_lat, :din0]
  port :npc_plus_4_b => [:npc_w_lat, :din1]
  port :fls_npc_b_sel_npc => [:npc_w_lat, :sel0]
  port :clk => [:npc_w_lat, :clk]
  port :en => [:npc_w_lat, :en]
  port :se => [:npc_w_lat, :se]
  port :npc_b_mux_scanin => [:npc_w_lat, :scan_in]
  port :siclk => [:npc_w_lat, :siclk]
  port :soclk => [:npc_w_lat, :soclk]
  port :pce_ov => [:npc_w_lat, :pce_ov]
  port :stop => [:npc_w_lat, :stop]
  port [:npc_w_lat, :dout] => :npc_w_lat_dout
  port [:npc_w_lat, :scan_out] => :npc_b_mux_scanout

  instance :pc_mux, TluPctDpMuxMacroMuxAonpePorts4Stack48cWidth47
  port :pc_mux_din0 => [:pc_mux, :din0]
  port :pc_mux_sel0 => [:pc_mux, :sel0]
  port :pc_mux_din1 => [:pc_mux, :din1]
  port :pc_mux_sel1 => [:pc_mux, :sel1]
  port :pc_mux_din2 => [:pc_mux, :din2]
  port :pc_mux_sel2 => [:pc_mux, :sel2]
  port :pc_mux_din3 => [:pc_mux, :din3]
  port :pc_mux_sel3 => [:pc_mux, :sel3]
  port [:pc_mux, :dout] => :pc_mux_dout

  instance :tsa_pc_w_and, TluPctDpAndMacroLeft30Ports2Stack48cWidth16
  port :tsa_pc_w_and_din0 => [:tsa_pc_w_and, :din0]
  port :tsa_pc_w_and_din1 => [:tsa_pc_w_and, :din1]
  port [:tsa_pc_w_and, :dout] => :tsa_pc_w_and_dout

  instance :npc_mux, TluPctDpMuxMacroMuxAonpePorts4Stack48cWidth48
  port :npc_mux_din0 => [:npc_mux, :din0]
  port :npc_mux_sel0 => [:npc_mux, :sel0]
  port :npc_mux_din1 => [:npc_mux, :din1]
  port :npc_mux_sel1 => [:npc_mux, :sel1]
  port :npc_mux_din2 => [:npc_mux, :din2]
  port :npc_mux_sel2 => [:npc_mux, :sel2]
  port :npc_mux_din3 => [:npc_mux, :din3]
  port :npc_mux_sel3 => [:npc_mux, :sel3]
  port [:npc_mux, :dout] => :npc_mux_dout

  instance :tsa_npc_w_and, TluPctDpAndMacroLeft30Ports2Stack48cWidth16
  port :tsa_npc_w_and_din0 => [:tsa_npc_w_and, :din0]
  port :tsa_npc_w_and_din1 => [:tsa_npc_w_and, :din1]
  port [:tsa_npc_w_and, :dout] => :tsa_npc_w_and_dout

  instance :reset_pc_inv, TluPctDpInvMacroStack48cWidth5
  port :reset_pc_inv_din => [:reset_pc_inv, :din]
  port [:reset_pc_inv, :dout] => :reset_pc_inv_dout

  instance :trap_pc_lat, TluPctDpMsffMacroMuxAopePorts8Stack48cWidth48
  port :trap_pc_lat_din0 => [:trap_pc_lat, :din0]
  port :trap_pc_lat_din1 => [:trap_pc_lat, :din1]
  port :trap_pc_lat_din2 => [:trap_pc_lat, :din2]
  port :trap_pc_lat_din3 => [:trap_pc_lat, :din3]
  port :trap_pc_lat_din4 => [:trap_pc_lat, :din4]
  port :trap_pc_lat_din5 => [:trap_pc_lat, :din5]
  port :mmu_itte_tag_data => [:trap_pc_lat, :din6]
  port :trap_pc => [:trap_pc_lat, :din7]
  port :trl_pc_sel_pc => [:trap_pc_lat, :sel0]
  port :trl_pc_sel_npc => [:trap_pc_lat, :sel1]
  port :trl_pc_sel_trap => [:trap_pc_lat, :sel2]
  port :trl_pc_sel_reset => [:trap_pc_lat, :sel3]
  port :trl_pc_retry => [:trap_pc_lat, :sel4]
  port :trl_pc_done => [:trap_pc_lat, :sel5]
  port :trl_pc_tte => [:trap_pc_lat, :sel6]
  port :clk => [:trap_pc_lat, :clk]
  port :trl_pct_trap_pc_en => [:trap_pc_lat, :en]
  port :se => [:trap_pc_lat, :se]
  port :trap_pc_lat_scanin => [:trap_pc_lat, :scan_in]
  port :siclk => [:trap_pc_lat, :siclk]
  port :soclk => [:trap_pc_lat, :soclk]
  port :pce_ov => [:trap_pc_lat, :pce_ov]
  port :stop => [:trap_pc_lat, :stop]
  port [:trap_pc_lat, :dout] => :trap_pc_lat_dout
  port [:trap_pc_lat, :scan_out] => :trap_pc_lat_scanout

  instance :piped_pc_w_mux, TluPctDpMuxMacroLeft3MuxAonpePorts4Stack48cWidth43
  port :piped_pc_w_mux_din0 => [:piped_pc_w_mux, :din0]
  port :piped_pc_w_mux_sel0 => [:piped_pc_w_mux, :sel0]
  port :piped_pc_w_mux_din1 => [:piped_pc_w_mux, :din1]
  port :piped_pc_w_mux_sel1 => [:piped_pc_w_mux, :sel1]
  port :piped_pc_w_mux_din2 => [:piped_pc_w_mux, :din2]
  port :piped_pc_w_mux_sel2 => [:piped_pc_w_mux, :sel2]
  port :piped_pc_w_mux_din3 => [:piped_pc_w_mux, :din3]
  port :piped_pc_w_mux_sel3 => [:piped_pc_w_mux, :sel3]
  port [:piped_pc_w_mux, :dout] => :piped_pc_w_mux_dout

  instance :piped_pc_w_buf, TluPctDpBuffMacroLeft3Rep1Stack48cWidth27
  port :piped_pc_pre_buf_w => [:piped_pc_w_buf, :din]
  port [:piped_pc_w_buf, :dout] => :piped_pc_w_buf_dout

  instance :masked_pc_w_and, TluPctDpAndMacroLeft30Ports2Stack48cWidth16
  port :masked_pc_w_and_din0 => [:masked_pc_w_and, :din0]
  port :masked_pc_w_and_din1 => [:masked_pc_w_and, :din1]
  port [:masked_pc_w_and, :dout] => :masked_pc_w_and_dout

  instance :pre_pc_d_mux, TluPctDpMuxMacroDmux8xMuxAonpePorts4Stack48cWidth47
  port :pre_pc_d_mux_din0 => [:pre_pc_d_mux, :din0]
  port :pre_pc_d_mux_sel0 => [:pre_pc_d_mux, :sel0]
  port :pre_pc_d_mux_din1 => [:pre_pc_d_mux, :din1]
  port :pre_pc_d_mux_sel1 => [:pre_pc_d_mux, :sel1]
  port :pre_pc_d_mux_din2 => [:pre_pc_d_mux, :din2]
  port :pre_pc_d_mux_sel2 => [:pre_pc_d_mux, :sel2]
  port :pre_pc_d_mux_din3 => [:pre_pc_d_mux, :din3]
  port :pre_pc_d_mux_sel3 => [:pre_pc_d_mux, :sel3]
  port [:pre_pc_d_mux, :dout] => :pre_pc_d_mux_dout

  instance :pstate_am_b_nand, TluPctDpNandMacroPorts2Width4
  port :asi_rd_pc => [:pstate_am_b_nand, :din0]
  port :tsd_pstate_am => [:pstate_am_b_nand, :din1]
  port [:pstate_am_b_nand, :dout] => :pstate_am_b_nand_dout

  instance :rd_pc_pstate_am_in_nand, TluPctDpNandMacroPorts4Width1
  port :rd_pc_pstate_am_in_nand_din0 => [:rd_pc_pstate_am_in_nand, :din0]
  port :rd_pc_pstate_am_in_nand_din1 => [:rd_pc_pstate_am_in_nand, :din1]
  port :rd_pc_pstate_am_in_nand_din2 => [:rd_pc_pstate_am_in_nand, :din2]
  port :rd_pc_pstate_am_in_nand_din3 => [:rd_pc_pstate_am_in_nand, :din3]
  port [:rd_pc_pstate_am_in_nand, :dout] => :rd_pc_pstate_am_in

  instance :tid_d_lat, TluPctDpMsffMacroLeft20Stack48cWidth10
  port :tid_d_lat_din => [:tid_d_lat, :din]
  port :clk => [:tid_d_lat, :clk]
  port :en => [:tid_d_lat, :en]
  port :se => [:tid_d_lat, :se]
  port :tid_d_lat_scanin => [:tid_d_lat, :scan_in]
  port :siclk => [:tid_d_lat, :siclk]
  port :soclk => [:tid_d_lat, :soclk]
  port :pce_ov => [:tid_d_lat, :pce_ov]
  port :stop => [:tid_d_lat, :stop]
  port [:tid_d_lat, :dout] => :tid_d_lat_dout
  port [:tid_d_lat, :scan_out] => :tid_d_lat_scanout

  instance :rd_iaw_b_inv, TluPctDpInvMacroWidth1
  port :rd_iaw => [:rd_iaw_b_inv, :din]
  port [:rd_iaw_b_inv, :dout] => :rd_iaw_

  instance :rd_pc_pstate_am_b_nand, TluPctDpNandMacroPorts2Width1
  port :rd_iaw_ => [:rd_pc_pstate_am_b_nand, :din0]
  port :prd_pc_pstate_am => [:rd_pc_pstate_am_b_nand, :din1]
  port [:rd_pc_pstate_am_b_nand, :dout] => :rd_pc_pstate_am_

  instance :tid_d_buf, TluPctDpBuffMacroStack48cWidth4
  port :tid_dec_d => [:tid_d_buf, :din]
  port [:tid_d_buf, :dout] => :tid_d_buf_dout

  instance :pre_npc_d_mux, TluPctDpMuxMacroDmux8xMuxAonpePorts4Stack48cWidth47
  port :pre_npc_d_mux_din0 => [:pre_npc_d_mux, :din0]
  port :pre_npc_d_mux_sel0 => [:pre_npc_d_mux, :sel0]
  port :pre_npc_d_mux_din1 => [:pre_npc_d_mux, :din1]
  port :pre_npc_d_mux_sel1 => [:pre_npc_d_mux, :sel1]
  port :pre_npc_d_mux_din2 => [:pre_npc_d_mux, :din2]
  port :pre_npc_d_mux_sel2 => [:pre_npc_d_mux, :sel2]
  port :pre_npc_d_mux_din3 => [:pre_npc_d_mux, :din3]
  port :pre_npc_d_mux_sel3 => [:pre_npc_d_mux, :sel3]
  port [:pre_npc_d_mux, :dout] => :pre_npc_d_mux_dout

  instance :pre_npc_noncrit_d_buf, TluPctDpBuffMacroStack48cWidth46
  port :pre_npc_d => [:pre_npc_noncrit_d_buf, :din]
  port [:pre_npc_noncrit_d_buf, :dout] => :pre_npc_noncrit_d_buf_dout

  instance :pc_d_47_04_inc, TluPctDpIncrementMacroWidth64
  port :pc_d_47_04_inc_din => [:pc_d_47_04_inc, :din]
  port :pc_d_47_04_inc_cin => [:pc_d_47_04_inc, :cin]
  port [:pc_d_47_04_inc, :dout] => :pc_d_47_04_inc_dout
  port [:pc_d_47_04_inc, :cout] => :npc_inc_cout_d_unused

  instance :inst_cnt_nz_or, TluPctDpOrMacroStack48cWidth1
  port :inst_cnt_nz_or_din0 => [:inst_cnt_nz_or, :din0]
  port :inst_cnt_nz_or_din1 => [:inst_cnt_nz_or, :din1]
  port [:inst_cnt_nz_or, :dout] => :inst_cnt_nz

  instance :inst_cnt_inv_inv, TluPctDpInvMacroWidth2
  port :dec_inst_cnt => [:inst_cnt_inv_inv, :din]
  port [:inst_cnt_inv_inv, :dout] => :inst_cnt_inv_inv_dout

  instance :npc_inc_0_d_nand, TluPctDpNandMacroPorts3Width3
  port :npc_inc_0_d_nand_din0 => [:npc_inc_0_d_nand, :din0]
  port :npc_inc_0_d_nand_din1 => [:npc_inc_0_d_nand, :din1]
  port :npc_inc_0_d_nand_din2 => [:npc_inc_0_d_nand, :din2]
  port [:npc_inc_0_d_nand, :dout] => :npc_inc_0_d_nand_dout

  instance :npc_inc_1_d_nand, TluPctDpNandMacroPorts3Width3
  port :fls_npc_if_cnt_eq_1_d => [:npc_inc_1_d_nand, :din0]
  port :npc_inc_1_d_nand_din1 => [:npc_inc_1_d_nand, :din1]
  port :npc_inc_1_d_nand_din2 => [:npc_inc_1_d_nand, :din2]
  port [:npc_inc_1_d_nand, :dout] => :npc_inc_1_d_nand_dout

  instance :npc_inc_2_d_nand, TluPctDpNandMacroPorts3Width3
  port :fls_npc_if_cnt_eq_2_d => [:npc_inc_2_d_nand, :din0]
  port :npc_inc_2_d_nand_din1 => [:npc_inc_2_d_nand, :din1]
  port :npc_inc_2_d_nand_din2 => [:npc_inc_2_d_nand, :din2]
  port [:npc_inc_2_d_nand, :dout] => :npc_inc_2_d_nand_dout

  instance :npc_inc_3_d_nand, TluPctDpNandMacroPorts3Width3
  port :fls_npc_if_cnt_eq_3_d => [:npc_inc_3_d_nand, :din0]
  port :npc_inc_3_d_nand_din1 => [:npc_inc_3_d_nand, :din1]
  port :npc_inc_3_d_nand_din2 => [:npc_inc_3_d_nand, :din2]
  port [:npc_inc_3_d_nand, :dout] => :npc_inc_3_d_nand_dout

  instance :npc_inc_d_nand, TluPctDpNandMacroPorts4Width3
  port :npc_inc_0_d => [:npc_inc_d_nand, :din0]
  port :npc_inc_1_d => [:npc_inc_d_nand, :din1]
  port :npc_inc_2_d => [:npc_inc_d_nand, :din2]
  port :npc_inc_3_d => [:npc_inc_d_nand, :din3]
  port [:npc_inc_d_nand, :dout] => :npc_inc_d_nand_dout

  instance :tst_mux_rep3, TluPctDpBuffMacroDbuff48xWidth1
  port :tcu_muxtest => [:tst_mux_rep3, :din]
  port [:tst_mux_rep3, :dout] => :tcu_muxtest_rep3

  instance :pc_d_mux, TluPctDpMuxMacroMuxPgpePorts4Stack48cWidth47
  port :pc_d_mux_din0 => [:pc_d_mux, :din0]
  port :pc_d_mux_din1 => [:pc_d_mux, :din1]
  port :pc_d_mux_din2 => [:pc_d_mux, :din2]
  port :pc_d_mux_din3 => [:pc_d_mux, :din3]
  port :pc_4_carry_d => [:pc_d_mux, :sel0]
  port :inst_cnt_nz => [:pc_d_mux, :sel1]
  port :fls_pc_is_npc => [:pc_d_mux, :sel2]
  port :tcu_muxtest_rep3 => [:pc_d_mux, :muxtst]
  port :test => [:pc_d_mux, :test]
  port [:pc_d_mux, :dout] => :pc_d_mux_dout

  instance :pc_noncrit_d_buf, TluPctDpBuffMacroRep1Stack48cWidth46
  port :pc_d => [:pc_noncrit_d_buf, :din]
  port [:pc_noncrit_d_buf, :dout] => :pc_noncrit_d_buf_dout

  instance :am_and, TluPctDpAndMacroLeft30Ports2Stack48cWidth17
  port :am_and_din0 => [:am_and, :din0]
  port :am_and_din1 => [:am_and, :din1]
  port [:am_and, :dout] => :am_and_dout

  instance :pc_e_lat, TluPctDpMsffMacroStack48cWidth47
  port :pc_e_lat_din => [:pc_e_lat, :din]
  port :clk => [:pc_e_lat, :clk]
  port :en => [:pc_e_lat, :en]
  port :se => [:pc_e_lat, :se]
  port :pc_e_lat_scanin => [:pc_e_lat, :scan_in]
  port :siclk => [:pc_e_lat, :siclk]
  port :soclk => [:pc_e_lat, :soclk]
  port :pce_ov => [:pc_e_lat, :pce_ov]
  port :stop => [:pc_e_lat, :stop]
  port [:pc_e_lat, :dout] => :pc_e_lat_dout
  port [:pc_e_lat, :scan_out] => :pc_e_lat_scanout

  instance :iaw_lat, TluPctDpMsffMacroStack48cWidth47
  port :iaw_lat_din => [:iaw_lat, :din]
  port :clk => [:iaw_lat, :clk]
  port :asi_wr_iaw => [:iaw_lat, :en]
  port :tcu_scan_en_wmr => [:iaw_lat, :se]
  port :iaw_lat_wmr_scanin => [:iaw_lat, :scan_in]
  port :spc_aclk_wmr => [:iaw_lat, :siclk]
  port :soclk => [:iaw_lat, :soclk]
  port :pce_ov => [:iaw_lat, :pce_ov]
  port :stop => [:iaw_lat, :stop]
  port [:iaw_lat, :dout] => :iaw_lat_dout
  port [:iaw_lat, :scan_out] => :iaw_lat_wmr_scanout

  instance :wr_data_buf, TluPctDpBuffMacroRep1Stack48cWidth17
  port :wr_data_buf_din => [:wr_data_buf, :din]
  port [:wr_data_buf, :dout] => :wr_data_buf_dout

  instance :iaw_47_34_cmp, TluPctDpCmpMacroWidth16
  port :iaw_47_34_cmp_din0 => [:iaw_47_34_cmp, :din0]
  port :iaw_47_34_cmp_din1 => [:iaw_47_34_cmp, :din1]
  port [:iaw_47_34_cmp, :dout] => :iaw_47_34_cmp_dout

  instance :iaw_33_02_cmp, TluPctDpCmpMacroWidth32
  port :iaw_33_02_cmp_din0 => [:iaw_33_02_cmp, :din0]
  port :iaw_33_02_cmp_din1 => [:iaw_33_02_cmp, :din1]
  port [:iaw_33_02_cmp, :dout] => :iaw_33_02_cmp_dout

  instance :asi_pc_mux, TluPctDpMuxMacroMuxAonpePorts5Stack48cWidth47
  port :asi_pc_mux_din0 => [:asi_pc_mux, :din0]
  port :asi_pc_mux_sel0 => [:asi_pc_mux, :sel0]
  port :asi_pc_mux_din1 => [:asi_pc_mux, :din1]
  port :asi_pc_mux_sel1 => [:asi_pc_mux, :sel1]
  port :asi_pc_mux_din2 => [:asi_pc_mux, :din2]
  port :asi_pc_mux_sel2 => [:asi_pc_mux, :sel2]
  port :asi_pc_mux_din3 => [:asi_pc_mux, :din3]
  port :asi_pc_mux_sel3 => [:asi_pc_mux, :sel3]
  port :asi_pc_mux_din4 => [:asi_pc_mux, :din4]
  port :rd_iaw => [:asi_pc_mux, :sel4]
  port [:asi_pc_mux, :dout] => :asi_pc_mux_dout

  instance :asi_data_0_b_nand, TluPctDpNandMacroPorts2Stack48cWidth47
  port :asi_data_0_b_nand_din0 => [:asi_data_0_b_nand, :din0]
  port :asi_data => [:asi_data_0_b_nand, :din1]
  port [:asi_data_0_b_nand, :dout] => :asi_data_0_b_nand_dout

  instance :asi_data_nand, TluPctDpNandMacroPorts2Stack48cWidth47
  port :asi_data_nand_din0 => [:asi_data_nand, :din0]
  port :asi_data_0_ => [:asi_data_nand, :din1]
  port [:asi_data_nand, :dout] => :asi_data_nand_dout

  behavior do
    en <= lit(1, width: 1)
    clk <= l2clk
    stop <= lit(0, width: 1)
    test <= tcu_dectest
    pct_npc_is_nonseq <= cat(npc_3_nonseq, npc_2_nonseq, npc_1_nonseq, npc_0_nonseq)
    pct_tsa_pc <= cat(tsa_pc_w, tsa_pc_unmasked_w[29..0])
    pct_tsa_pc_oor_va <= tsa_pc_oor_va_w
    pct_tsa_npc <= cat(tsa_npc_w, tsa_npc_unmasked_w[29..0])
    pct_tsa_npc_oor_va <= tsa_npc_oor_va_w
    pct_tsa_npc_nonseq <= npc_nonseq
    tlu_trap_pc <= trap_pc
    trap_pc_oor_va <= trap_pc[1]
    tsd_pc_w <= piped_pc_w_buf_dout[5..0]
    piped_pc_pre_buf_w_unused <= piped_pc_pre_buf_w[7..6]
    piped_pc_w_unused <= piped_pc_w_buf_dout[7..6]
    tlu_pc_w <= cat(masked_pc_w, piped_pc_w_buf_dout[26..8])
    pct_npc_3_w <= npc_3_crit_w
    pct_npc_2_w <= npc_2_crit_w
    pct_npc_1_w <= npc_1_crit_w
    pct_npc_0_w <= npc_0_crit_w
    tlu_pc_d <= pc_d
    pct_shadow_pc_d <= pc_noncrit_d
    pct_pc_oor_va_e <= pc_oor_va_e
    target_b_lat_scanin <= scan_in
    pc_3_w_lat_scanin <= target_b_lat_scanout
    pc_2_w_lat_scanin <= pc_3_w_lat_scanout
    pc_1_w_lat_scanin <= pc_2_w_lat_scanout
    pc_0_w_lat_scanin <= pc_1_w_lat_scanout
    tnpc_lat_scanin <= pc_0_w_lat_scanout
    npc_3_w_lat_scanin <= tnpc_lat_scanout
    npc_2_w_lat_scanin <= npc_3_w_lat_scanout
    npc_1_w_lat_scanin <= npc_2_w_lat_scanout
    npc_0_w_lat_scanin <= npc_1_w_lat_scanout
    npc_b_mux_scanin <= npc_0_w_lat_scanout
    trap_pc_lat_scanin <= npc_b_mux_scanout
    tid_d_lat_scanin <= trap_pc_lat_scanout
    pc_e_lat_scanin <= tid_d_lat_scanout
    scan_out <= pc_e_lat_scanout
    iaw_lat_wmr_scanin <= wmr_scan_in
    wmr_scan_out <= iaw_lat_wmr_scanout
    clk_control_buf_din <= cat(tcu_pce_ov, tcu_scan_en, spc_aclk, spc_bclk)
    soclk <= clk_control_buf_dout[0]
    siclk <= clk_control_buf_dout[1]
    se <= clk_control_buf_dout[2]
    pce_ov <= clk_control_buf_dout[3]
    target_b_lat_din <= cat(tcu_wmr_vec_mask, exu_oor_va_m, exu_address_m)
    target_b <= target_b_lat_dout[45..0]
    oor_va_b <= target_b_lat_dout[46]
    wmr_vec_mask <= target_b_lat_dout[47]
    target_b_buf_din1 <= cat(fls_pstate_am_b_.replicate(16), lit(1, width: 1).replicate(30))
    pct_target_b <= target_b_buf_dout
    pc_3_w_lat_din0 <= cat(trap_pc_oor_va, trap_pc[47..2])
    pc_3_w_lat_din1 <= cat(pc_3_oor_va_w, pc_3_w)
    pc_3_w_lat_din2 <= cat(lit(0, width: 1), npc_plus_4_noncrit_b)
    pc_3_w_lat_din3 <= cat(npc_oor_va_b, npc_noncrit_b)
    pc_3_w_lat_din4 <= cat(pc_3_oor_va_w, pc_3_w)
    pc_3_w_lat_sel0 <= trl_pc_sel_trap_pc[3]
    pc_3_w_lat_sel2 <= fls_pc_sel_npc_plus_4[3]
    pc_3_w_lat_sel3 <= fls_pc_sel_npc[3]
    pc_3_w_lat_en <= fls_pct_pc_en[3]
    pc_3_w <= pc_3_w_lat_dout[45..0]
    pc_3_oor_va_w <= pc_3_w_lat_dout[46]
    pc_2_w_lat_din0 <= cat(trap_pc_oor_va, trap_pc[47..2])
    pc_2_w_lat_din1 <= cat(pc_2_oor_va_w, pc_2_w)
    pc_2_w_lat_din2 <= cat(lit(0, width: 1), npc_plus_4_noncrit_b)
    pc_2_w_lat_din3 <= cat(npc_oor_va_b, npc_noncrit_b)
    pc_2_w_lat_din4 <= cat(pc_2_oor_va_w, pc_2_w)
    pc_2_w_lat_sel0 <= trl_pc_sel_trap_pc[2]
    pc_2_w_lat_sel2 <= fls_pc_sel_npc_plus_4[2]
    pc_2_w_lat_sel3 <= fls_pc_sel_npc[2]
    pc_2_w_lat_en <= fls_pct_pc_en[2]
    pc_2_w <= pc_2_w_lat_dout[45..0]
    pc_2_oor_va_w <= pc_2_w_lat_dout[46]
    pc_1_w_lat_din0 <= cat(trap_pc_oor_va, trap_pc[47..2])
    pc_1_w_lat_din1 <= cat(pc_1_oor_va_w, pc_1_w)
    pc_1_w_lat_din2 <= cat(lit(0, width: 1), npc_plus_4_noncrit_b)
    pc_1_w_lat_din3 <= cat(npc_oor_va_b, npc_noncrit_b)
    pc_1_w_lat_din4 <= cat(pc_1_oor_va_w, pc_1_w)
    pc_1_w_lat_sel0 <= trl_pc_sel_trap_pc[1]
    pc_1_w_lat_sel2 <= fls_pc_sel_npc_plus_4[1]
    pc_1_w_lat_sel3 <= fls_pc_sel_npc[1]
    pc_1_w_lat_en <= fls_pct_pc_en[1]
    pc_1_w <= pc_1_w_lat_dout[45..0]
    pc_1_oor_va_w <= pc_1_w_lat_dout[46]
    pc_0_w_lat_din0 <= cat(trap_pc_oor_va, trap_pc[47..2])
    pc_0_w_lat_din1 <= cat(pc_0_oor_va_w, pc_0_w)
    pc_0_w_lat_din2 <= cat(lit(0, width: 1), npc_plus_4_noncrit_b)
    pc_0_w_lat_din3 <= cat(npc_oor_va_b, npc_noncrit_b)
    pc_0_w_lat_din4 <= cat(pc_0_oor_va_w, pc_0_w)
    pc_0_w_lat_sel0 <= trl_pc_sel_trap_pc[0]
    pc_0_w_lat_sel2 <= fls_pc_sel_npc_plus_4[0]
    pc_0_w_lat_sel3 <= fls_pc_sel_npc[0]
    pc_0_w_lat_en <= fls_pct_pc_en[0]
    pc_0_w <= pc_0_w_lat_dout[45..0]
    pc_0_oor_va_w <= pc_0_w_lat_dout[46]
    tnpc_lat_din <= cat(tsd_tnpc_nonseq, tsd_tnpc_oor_va, tsd_tnpc)
    tnpc <= tnpc_lat_dout[45..0]
    tnpc_oor_va <= tnpc_lat_dout[46]
    tnpc_nonseq <= tnpc_lat_dout[47]
    npc_3_w_lat_din0 <= cat(lit(0, width: 1), trap_pc_oor_va, trap_pc[47..3], lit(1, width: 1))
    npc_3_w_lat_din1 <= cat(tnpc_nonseq, tnpc_oor_va, tnpc)
    npc_3_w_lat_din2 <= cat(npc_3_nonseq, npc_3_oor_va_w, npc_3_w)
    npc_3_w_lat_din3 <= cat(lit(1, width: 1), oor_va_b, target_b)
    npc_3_w_lat_din4 <= cat(lit(0, width: 1).replicate(2), npc_plus_8_b)
    npc_3_w_lat_din5 <= cat(lit(0, width: 1).replicate(2), npc_plus_4_noncrit_b)
    npc_3_w_lat_din6 <= cat(npc_3_nonseq, npc_3_oor_va_w, npc_3_w)
    npc_3_w_lat_sel0 <= trl_npc_sel_trap_npc[3]
    npc_3_w_lat_sel1 <= trl_npc_sel_tnpc[3]
    npc_3_w_lat_sel3 <= fls_npc_sel_target[3]
    npc_3_w_lat_sel4 <= fls_npc_sel_npc_plus_8[3]
    npc_3_w_lat_sel5 <= fls_npc_sel_npc_plus_4[3]
    npc_3_w_lat_en <= fls_pct_npc_en[3]
    npc_3_crit_w <= npc_3_w_lat_dout[1..0]
    npc_3_oor_va_w <= npc_3_w_lat_dout[46]
    npc_3_nonseq <= npc_3_w_lat_dout[47]
    npc_2_w_lat_din0 <= cat(lit(0, width: 1), trap_pc_oor_va, trap_pc[47..3], lit(1, width: 1))
    npc_2_w_lat_din1 <= cat(tnpc_nonseq, tnpc_oor_va, tnpc)
    npc_2_w_lat_din2 <= cat(npc_2_nonseq, npc_2_oor_va_w, npc_2_w)
    npc_2_w_lat_din3 <= cat(lit(1, width: 1), oor_va_b, target_b)
    npc_2_w_lat_din4 <= cat(lit(0, width: 1).replicate(2), npc_plus_8_b)
    npc_2_w_lat_din5 <= cat(lit(0, width: 1).replicate(2), npc_plus_4_noncrit_b)
    npc_2_w_lat_din6 <= cat(npc_2_nonseq, npc_2_oor_va_w, npc_2_w)
    npc_2_w_lat_sel0 <= trl_npc_sel_trap_npc[2]
    npc_2_w_lat_sel1 <= trl_npc_sel_tnpc[2]
    npc_2_w_lat_sel3 <= fls_npc_sel_target[2]
    npc_2_w_lat_sel4 <= fls_npc_sel_npc_plus_8[2]
    npc_2_w_lat_sel5 <= fls_npc_sel_npc_plus_4[2]
    npc_2_w_lat_en <= fls_pct_npc_en[2]
    npc_2_crit_w <= npc_2_w_lat_dout[1..0]
    npc_2_oor_va_w <= npc_2_w_lat_dout[46]
    npc_2_nonseq <= npc_2_w_lat_dout[47]
    npc_1_w_lat_din0 <= cat(lit(0, width: 1), trap_pc_oor_va, trap_pc[47..3], lit(1, width: 1))
    npc_1_w_lat_din1 <= cat(tnpc_nonseq, tnpc_oor_va, tnpc)
    npc_1_w_lat_din2 <= cat(npc_1_nonseq, npc_1_oor_va_w, npc_1_w)
    npc_1_w_lat_din3 <= cat(lit(1, width: 1), oor_va_b, target_b)
    npc_1_w_lat_din4 <= cat(lit(0, width: 1).replicate(2), npc_plus_8_b)
    npc_1_w_lat_din5 <= cat(lit(0, width: 1).replicate(2), npc_plus_4_noncrit_b)
    npc_1_w_lat_din6 <= cat(npc_1_nonseq, npc_1_oor_va_w, npc_1_w)
    npc_1_w_lat_sel0 <= trl_npc_sel_trap_npc[1]
    npc_1_w_lat_sel1 <= trl_npc_sel_tnpc[1]
    npc_1_w_lat_sel3 <= fls_npc_sel_target[1]
    npc_1_w_lat_sel4 <= fls_npc_sel_npc_plus_8[1]
    npc_1_w_lat_sel5 <= fls_npc_sel_npc_plus_4[1]
    npc_1_w_lat_en <= fls_pct_npc_en[1]
    npc_1_crit_w <= npc_1_w_lat_dout[1..0]
    npc_1_oor_va_w <= npc_1_w_lat_dout[46]
    npc_1_nonseq <= npc_1_w_lat_dout[47]
    npc_0_w_lat_din0 <= cat(lit(0, width: 1), trap_pc_oor_va, trap_pc[47..3], lit(1, width: 1))
    npc_0_w_lat_din1 <= cat(tnpc_nonseq, tnpc_oor_va, tnpc)
    npc_0_w_lat_din2 <= cat(npc_0_nonseq, npc_0_oor_va_w, npc_0_w)
    npc_0_w_lat_din3 <= cat(lit(1, width: 1), oor_va_b, target_b)
    npc_0_w_lat_din4 <= cat(lit(0, width: 1).replicate(2), npc_plus_8_b)
    npc_0_w_lat_din5 <= cat(lit(0, width: 1).replicate(2), npc_plus_4_noncrit_b)
    npc_0_w_lat_din6 <= cat(npc_0_nonseq, npc_0_oor_va_w, npc_0_w)
    npc_0_w_lat_sel0 <= trl_npc_sel_trap_npc[0]
    npc_0_w_lat_sel1 <= trl_npc_sel_tnpc[0]
    npc_0_w_lat_sel3 <= fls_npc_sel_target[0]
    npc_0_w_lat_sel4 <= fls_npc_sel_npc_plus_8[0]
    npc_0_w_lat_sel5 <= fls_npc_sel_npc_plus_4[0]
    npc_0_w_lat_en <= fls_pct_npc_en[0]
    npc_0_crit_w <= npc_0_w_lat_dout[1..0]
    npc_0_oor_va_w <= npc_0_w_lat_dout[46]
    npc_0_nonseq <= npc_0_w_lat_dout[47]
    npc_incr_mux_din0 <= cat(npc_0_oor_va_w, npc_0_w)
    npc_incr_mux_sel0 <= fls_tid_dec_b[0]
    npc_incr_mux_din1 <= cat(npc_1_oor_va_w, npc_1_w)
    npc_incr_mux_sel1 <= fls_tid_dec_b[1]
    npc_incr_mux_din2 <= cat(npc_2_oor_va_w, npc_2_w)
    npc_incr_mux_sel2 <= fls_tid_dec_b[2]
    npc_incr_mux_din3 <= cat(npc_3_oor_va_w, npc_3_w)
    npc_incr_mux_sel3 <= fls_tid_dec_b[3]
    npc_b <= npc_incr_mux_dout[45..0]
    npc_oor_va_b <= npc_incr_mux_dout[46]
    npc_noncrit_b <= npc_buf_dout
    npc_33_02_plus_4_b_inc_din <= npc_b[31..0]
    npc_33_02_plus_4_b_inc_cin <= lit(1, width: 1)
    npc_plus_4_u_b_inc_din <= cat(lit(0, width: 2), npc_b[45..32])
    npc_plus_4_b_unused <= npc_plus_4_u_b_inc_dout[15..14]
    npc_plus_4_noncrit_b <= npc_plus_4_noncrit_b_buf_dout
    npc_34_03_plus_8_b_inc_din <= npc_b[32..1]
    npc_34_03_plus_8_b_inc_cin <= lit(1, width: 1)
    npc_47_35_plus_8_b_inc_din <= cat(lit(0, width: 3), npc_b[45..33])
    npc_plus_8_b_unused <= npc_47_35_plus_8_b_inc_dout[15..13]
    pct_npc_w <= npc_w_lat_dout
    pc_mux_din0 <= cat(pc_0_oor_va_w, pc_0_w)
    pc_mux_sel0 <= trl_pc_thread_sel[0]
    pc_mux_din1 <= cat(pc_1_oor_va_w, pc_1_w)
    pc_mux_sel1 <= trl_pc_thread_sel[1]
    pc_mux_din2 <= cat(pc_2_oor_va_w, pc_2_w)
    pc_mux_sel2 <= trl_pc_thread_sel[2]
    pc_mux_din3 <= cat(pc_3_oor_va_w, pc_3_w)
    pc_mux_sel3 <= trl_pc_thread_sel[3]
    tsa_pc_unmasked_w <= pc_mux_dout[45..0]
    tsa_pc_oor_va_w <= pc_mux_dout[46]
    tsa_pc_w_and_din0 <= tsa_pc_unmasked_w[45..30]
    tsa_pc_w_and_din1 <= trl_pc_pstate_am_.replicate(16)
    tsa_pc_w <= tsa_pc_w_and_dout
    npc_mux_din0 <= cat(npc_0_nonseq, npc_0_oor_va_w, npc_0_w)
    npc_mux_sel0 <= trl_pc_thread_sel[0]
    npc_mux_din1 <= cat(npc_1_nonseq, npc_1_oor_va_w, npc_1_w)
    npc_mux_sel1 <= trl_pc_thread_sel[1]
    npc_mux_din2 <= cat(npc_2_nonseq, npc_2_oor_va_w, npc_2_w)
    npc_mux_sel2 <= trl_pc_thread_sel[2]
    npc_mux_din3 <= cat(npc_3_nonseq, npc_3_oor_va_w, npc_3_w)
    npc_mux_sel3 <= trl_pc_thread_sel[3]
    tsa_npc_unmasked_w <= npc_mux_dout[45..0]
    tsa_npc_oor_va_w <= npc_mux_dout[46]
    npc_nonseq <= npc_mux_dout[47]
    tsa_npc_w_and_din0 <= tsa_npc_unmasked_w[45..30]
    tsa_npc_w_and_din1 <= trl_pc_pstate_am_.replicate(16)
    tsa_npc_w <= tsa_npc_w_and_dout
    reset_pc_inv_din <= wmr_vec_mask.replicate(5)
    wmr_vec_mask_ <= reset_pc_inv_dout
    trap_pc_lat_din0 <= cat(tsa_pc_unmasked_w, tsa_pc_oor_va_w, lit(0, width: 1).replicate(1))
    trap_pc_lat_din1 <= cat(tsa_npc_unmasked_w, tsa_npc_oor_va_w, lit(0, width: 1).replicate(1))
    trap_pc_lat_din2 <= cat(any_trap_pc, lit(0, width: 1).replicate(2))
    trap_pc_lat_din3 <= cat(reset_pc, lit(0, width: 1).replicate(2))
    trap_pc_lat_din4 <= cat(tsd_tpc, tsd_tpc_oor_va, lit(0, width: 1).replicate(1))
    trap_pc_lat_din5 <= cat(tsd_tnpc, tsd_tnpc_oor_va, lit(0, width: 1).replicate(1))
    trap_pc <= trap_pc_lat_dout
    piped_pc_w_mux_din0 <= pc_0_w[45..3]
    piped_pc_w_mux_sel0 <= fls_tid_dec_w[0]
    piped_pc_w_mux_din1 <= pc_1_w[45..3]
    piped_pc_w_mux_sel1 <= fls_tid_dec_w[1]
    piped_pc_w_mux_din2 <= pc_2_w[45..3]
    piped_pc_w_mux_sel2 <= fls_tid_dec_w[2]
    piped_pc_w_mux_din3 <= pc_3_w[45..3]
    piped_pc_w_mux_sel3 <= fls_tid_dec_w[3]
    piped_pc_pre_buf_w <= piped_pc_w_mux_dout[26..0]
    masked_pc_w_and_din0 <= piped_pc_w_42_27
    masked_pc_w_and_din1 <= fls_pstate_am_w_.replicate(16)
    masked_pc_w <= masked_pc_w_and_dout
    pre_pc_d_mux_din0 <= cat(pc_0_oor_va_w, pc_0_w)
    pre_pc_d_mux_sel0 <= tid_dec_buf_d[0]
    pre_pc_d_mux_din1 <= cat(pc_1_oor_va_w, pc_1_w)
    pre_pc_d_mux_sel1 <= tid_dec_buf_d[1]
    pre_pc_d_mux_din2 <= cat(pc_2_oor_va_w, pc_2_w)
    pre_pc_d_mux_sel2 <= tid_dec_buf_d[2]
    pre_pc_d_mux_din3 <= cat(pc_3_oor_va_w, pc_3_w)
    pre_pc_d_mux_sel3 <= tid_dec_buf_d[3]
    pre_pc_d <= pre_pc_d_mux_dout[45..0]
    pre_pc_oor_va_d <= pre_pc_d_mux_dout[46]
    pstate_am_ <= pstate_am_b_nand_dout
    rd_pc_pstate_am_in_nand_din0 <= pstate_am_[0]
    rd_pc_pstate_am_in_nand_din1 <= pstate_am_[1]
    rd_pc_pstate_am_in_nand_din2 <= pstate_am_[2]
    rd_pc_pstate_am_in_nand_din3 <= pstate_am_[3]
    tid_d_lat_din <= cat(rd_pc_pstate_am_in, asi_rd_iaw, asi_rd_pc, dec_raw_pick_p)
    tid_dec_d <= tid_d_lat_dout[3..0]
    rd_pc <= tid_d_lat_dout[7..4]
    rd_iaw <= tid_d_lat_dout[8]
    prd_pc_pstate_am <= tid_d_lat_dout[9]
    tid_dec_buf_d <= tid_d_buf_dout
    pre_npc_d_mux_din0 <= cat(npc_0_oor_va_w, npc_0_w)
    pre_npc_d_mux_sel0 <= tid_dec_d[0]
    pre_npc_d_mux_din1 <= cat(npc_1_oor_va_w, npc_1_w)
    pre_npc_d_mux_sel1 <= tid_dec_d[1]
    pre_npc_d_mux_din2 <= cat(npc_2_oor_va_w, npc_2_w)
    pre_npc_d_mux_sel2 <= tid_dec_d[2]
    pre_npc_d_mux_din3 <= cat(npc_3_oor_va_w, npc_3_w)
    pre_npc_d_mux_sel3 <= tid_dec_d[3]
    pre_npc_d <= pre_npc_d_mux_dout[45..0]
    pre_npc_oor_va_d <= pre_npc_d_mux_dout[46]
    pre_npc_noncrit_d <= pre_npc_noncrit_d_buf_dout
    pc_d_47_04_inc_din <= cat(lit(0, width: 12), pre_npc_d[45..24], lit(255, width: 8), pre_npc_d[23..2])
    pc_d_47_04_inc_cin <= lit(1, width: 1)
    inst_cnt_nz_or_din0 <= dec_inst_cnt[1]
    inst_cnt_nz_or_din1 <= dec_inst_cnt[0]
    inst_cnt_ <= inst_cnt_inv_inv_dout
    npc_inc_0_d_nand_din0 <= cat(lit(0, width: 1), pre_npc_d[1..0])
    npc_inc_0_d_nand_din1 <= inst_cnt_[1].replicate(3)
    npc_inc_0_d_nand_din2 <= inst_cnt_[0].replicate(3)
    npc_inc_0_d <= npc_inc_0_d_nand_dout
    npc_inc_1_d_nand_din1 <= inst_cnt_[1].replicate(3)
    npc_inc_1_d_nand_din2 <= dec_inst_cnt[0].replicate(3)
    npc_inc_1_d <= npc_inc_1_d_nand_dout
    npc_inc_2_d_nand_din1 <= dec_inst_cnt[1].replicate(3)
    npc_inc_2_d_nand_din2 <= inst_cnt_[0].replicate(3)
    npc_inc_2_d <= npc_inc_2_d_nand_dout
    npc_inc_3_d_nand_din1 <= dec_inst_cnt[1].replicate(3)
    npc_inc_3_d_nand_din2 <= dec_inst_cnt[0].replicate(3)
    npc_inc_3_d <= npc_inc_3_d_nand_dout
    pc_4_carry_d <= npc_inc_d_nand_dout[2]
    pc_d_mux_din0 <= cat(pre_npc_oor_va_d, npc_inc_d)
    pc_d_mux_din1 <= cat(pre_npc_oor_va_d, pre_npc_noncrit_d[45..2], npc_inc_d_1_0)
    pc_d_mux_din2 <= cat(pre_pc_oor_va_d, pre_pc_d)
    pc_d_mux_din3 <= cat(pre_npc_oor_va_d, pre_npc_noncrit_d)
    pc_d <= pc_d_mux_dout[45..0]
    pc_oor_va_d <= pc_d_mux_dout[46]
    pc_noncrit_d <= pc_noncrit_d_buf_dout
    am_and_din0 <= cat(pc_oor_va_d, pc_noncrit_d[45..30])
    am_and_din1 <= fls_pstate_am_d_.replicate(17)
    masked_pc_d <= am_and_dout[15..0]
    masked_pc_oor_va_d <= am_and_dout[16]
    pc_e_lat_din <= cat(masked_pc_oor_va_d, masked_pc_d, pc_noncrit_d[29..0])
    pc_e <= pc_e_lat_dout[45..0]
    pc_oor_va_e <= pc_e_lat_dout[46]
    iaw_lat_din <= cat(asi_wr_data[0], asi_wr_data[47..2])
    iaw_va <= iaw_lat_dout[45..0]
    iaw_en <= iaw_lat_dout[46]
    wr_data_buf_din <= cat(asi_wr_data[1..0], asi_wr_data[16..2])
    iaw_47_34_cmp_din0 <= cat(lit(0, width: 1), lit(1, width: 1), pc_e[45..32])
    iaw_47_34_cmp_din1 <= cat(lit(0, width: 1), iaw_en, iaw_va[45..32])
    iaw_33_02_cmp_din0 <= pc_e[31..0]
    iaw_33_02_cmp_din1 <= iaw_va[31..0]
    asi_pc_mux_din0 <= cat(lit(0, width: 1), pc_0_w)
    asi_pc_mux_sel0 <= rd_pc[0]
    asi_pc_mux_din1 <= cat(lit(0, width: 1), pc_1_w)
    asi_pc_mux_sel1 <= rd_pc[1]
    asi_pc_mux_din2 <= cat(lit(0, width: 1), pc_2_w)
    asi_pc_mux_sel2 <= rd_pc[2]
    asi_pc_mux_din3 <= cat(lit(0, width: 1), pc_3_w)
    asi_pc_mux_sel3 <= rd_pc[3]
    asi_pc_mux_din4 <= cat(iaw_en, iaw_va)
    asi_data <= asi_pc_mux_dout
    asi_data_0_b_nand_din0 <= cat(rd_pc_pstate_am_.replicate(17), lit(1, width: 1).replicate(30))
    asi_data_0_ <= asi_data_0_b_nand_dout
    asi_data_nand_din0 <= cat(lit(1, width: 1), tsd_asi_data_)
    pct_asi_data <= asi_data_nand_dout
    npc_plus_8_b_0_0 <= npc_noncrit_b[0]
    npc_plus_8_b_45_33 <= npc_47_35_plus_8_b_inc_dout[12..0]
    npc_plus_8_b <= cat(npc_plus_8_b_45_33, npc_34_03_plus_8_b_inc_dout, npc_plus_8_b_0_0)
    any_trap_pc <= cat(tsd_tba, trl_trap_type, lit(0, width: 3))
    reset_pc_5_3 <= trl_trap_type[2..0]
    reset_pc_45_6 <= cat(
      wmr_vec_mask_[4].replicate(4), wmr_vec_mask_[3].replicate(4), wmr_vec_mask_[2].replicate(4),
      wmr_vec_mask_[1].replicate(4), wmr_vec_mask_[0].replicate(4), lit(0, width: 1).replicate(20)
    )
    reset_pc <= cat(reset_pc_45_6, reset_pc_5_3, lit(0, width: 3))
    npc_3_w_45_2 <= npc_3_w_lat_dout[45..2]
    npc_3_w <= cat(npc_3_w_45_2, npc_3_w_buf_dout)
    npc_2_w_45_2 <= npc_2_w_lat_dout[45..2]
    npc_2_w <= cat(npc_2_w_45_2, npc_2_w_buf_dout)
    npc_1_w_45_2 <= npc_1_w_lat_dout[45..2]
    npc_1_w <= cat(npc_1_w_45_2, npc_1_w_buf_dout)
    npc_0_w_45_2 <= npc_0_w_lat_dout[45..2]
    npc_0_w <= cat(npc_0_w_45_2, npc_0_w_buf_dout)
    npc_plus_4_b_45_32 <= npc_plus_4_u_b_inc_dout[13..0]
    npc_plus_4_b <= cat(npc_plus_4_b_45_32, npc_33_02_plus_4_b_inc_dout)
    piped_pc_w_42_27 <= piped_pc_w_mux_dout[42..27]
    piped_pc_w <= cat(piped_pc_w_42_27, piped_pc_w_buf_dout)
    npc_inc_d_1_0 <= npc_inc_d_nand_dout[1..0]
    npc_inc_d_23_2 <= pc_d_47_04_inc_dout[21..0]
    npc_inc_d_45_24 <= pc_d_47_04_inc_dout[51..30]
    npc_inc_d <= cat(npc_inc_d_45_24, npc_inc_d_23_2, npc_inc_d_1_0)
    npc_inc_unused_7_0 <= pc_d_47_04_inc_dout[29..22]
    npc_inc_unused_41_30 <= pc_d_47_04_inc_dout[63..52]
    npc_inc_unused <= cat(npc_inc_unused_41_30, lit(0, width: 22), npc_inc_unused_7_0)
    pct_trl_wr_data_1_0 <= wr_data_buf_dout[16..15]
    pct_trl_wr_data_16_2 <= wr_data_buf_dout[14..0]
    pct_trl_wr_data <= cat(pct_trl_wr_data_16_2, pct_trl_wr_data_1_0)
    pct_iaw_exc_e <= cat(iaw_47_34_cmp_dout, iaw_33_02_cmp_dout)
  end
end
