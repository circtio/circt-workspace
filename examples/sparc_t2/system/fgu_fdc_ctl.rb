# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: fgu_fdc_ctl.v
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

# design/sys/iop/spc/fgu/rtl/fgu_fdc_ctl.v:35 (fixed configuration)
class FguFdcCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fgu_fdc_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  output :scan_out
  input :fac_div_flush_fx3
  input :fpe_rs2_fmt_fx1_b0
  input :fpf_hi_bof_fx1
  input :fpf_lo_bof_fx1
  input :fpf_sa_xor_sb_fx1
  input :fac_div_valid_fx1
  input :fac_divq_valid_fx1
  input :fac_div_control_fx1, width: 5
  input :fpc_rd_mode_fx3, width: 2
  input :fpc_emin_fx3
  input :div_clken
  input :fdd_pe_clth, width: 64
  input :fdd_cla_zero32_
  input :fdd_cla_zero64_
  input :fdd_result, width: 55
  input :fdd_fdx_din0
  input :fdd_fdx_din1
  input :fdd_fdx_cin64
  input :fdd_fdq00_10_sum, width: 5
  input :fdd_fdq00_10_carry, width: 5
  input :fdd_fdq1p_sum, width: 4
  input :fdd_fdq1p_carry, width: 4
  input :fdd_fdq1n_sum, width: 4
  input :fdd_fdq1n_carry, width: 4
  output :fgu_fdiv_stall
  output :fgu_idiv_stall, width: 2
  output :fdc_dec_exp_early
  output :fdc_icc_v_early
  output :fdc_xicc_z_early, width: 2
  output :fdc_finish_int_early
  output :fdc_finish_fltd_early
  output :fdc_finish_flts_early
  output :fdc_flt_inexact
  output :fdc_asign_lth
  output :fdc_bsign_lth
  output :fdc_bsign_lth_
  output :fdc_pe_cycle3
  output :fdc_pe_cmux_sel
  output :fdc_pe_smux_sel, width: 3
  output :fdc_pe_xsht_ctl, width: 6
  output :fdc_ie_fsqrt_valid_even
  output :fdc_ie_fsqrt_valid_even_
  output :fdc_ie_fsqrt_valid_odd
  output :fdc_ie_fsqrt_valid_odd_
  output :fdc_ie_rmux_sel, width: 5
  output :fdc_ie_dmux_sel, width: 3
  output :fdc_flt_increment
  output :fdc_pte_clasel, width: 2
  output :fdc_pte_csa_cin
  output :fdc_pte_cycle2
  output :fdc_emin_lth
  output :fdc_pte_qsel, width: 3
  output :fdc_pte_stall_
  output :fdc_flt_round, width: 2
  output :fdc_idiv_ctl, width: 5
  output :fdc_fdx_cin_in
  output :fdc_qsel00, width: 3
  output :fdc_qsel1, width: 3
  output :fdc_q_in, width: 2
  output :fdc_qm1_in, width: 2

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk_pm1
  wire :spares_scanin
  wire :spares_scanout
  wire :incoming_sign_fx1
  wire :qcontrol_in, width: 8
  wire :fsqrt_fract_all_ones
  wire :qcontrol_fx1, width: 8
  wire :qdata_lth_scanin
  wire :qdata_lth_scanout
  wire :valid_in
  wire :valid_lth
  wire :fdc_pte_cycle, width: 4
  wire :div_flush_lth
  wire :pe_cycle_in, width: 3
  wire :fdc_pe_cycle, width: 3
  wire :engine_running_in
  wire :engine_stop
  wire :engine_running_lth
  wire :engine_on
  wire :pe_ndq, width: 8
  wire :pte_cycle_in, width: 4
  wire :control_lth, width: 5
  wire :cntl_lth_scanin
  wire :cntl_lth_scanout
  wire :pe_hmux_sel, width: 3
  wire :b_neg_one
  wire :pe_xsht_amt, width: 8
  wire :a_neg_max
  wire :ovfl_64_in
  wire :b_neg_one_lth
  wire :finish_raw
  wire :ovfl_64_lth
  wire :flt_shift_sel_
  wire :ovlf_lth_scanin
  wire :ovlf_lth_scanout
  wire :cla_zero64_lth_
  wire :cla_zero32_lth_
  wire :fdiv_stall_in
  wire :stall_hold
  wire :idiv_stall_in
  wire :stall_hold_in
  wire :stall_cnt_raw, width: 4
  wire :stall_cnt_in, width: 4
  wire :finish_lth
  wire :stall_cnt, width: 4
  wire :stall_lth_scanin
  wire :stall_lth_scanout
  wire :finish_lth_in
  wire :idiv_stall_lth
  wire :control_in, width: 5
  wire :asign_in
  wire :bsign_in
  wire :ndq_odd_in
  wire :data_lth_scanin
  wire :data_lth_scanout
  wire :ndq_odd_lth
  wire :ndq_odd_2lth
  wire :clth, width: 64
  wire :b0_nor_76
  wire :b0_nor_54
  wire :b0_nor_32
  wire :b0_nor_10
  wire :b0_zeroh_
  wire :b0_zerol_
  wire :b0_zero_
  wire :b0_cnth, width: 2
  wire :b0_cntl, width: 2
  wire :b0_cnt, width: 3
  wire :b1_nor_76
  wire :b1_nor_54
  wire :b1_nor_32
  wire :b1_nor_10
  wire :b1_zeroh_
  wire :b1_zerol_
  wire :b1_zero_
  wire :b1_cnth, width: 2
  wire :b1_cntl, width: 2
  wire :b1_cnt, width: 3
  wire :b2_nor_76
  wire :b2_nor_54
  wire :b2_nor_32
  wire :b2_nor_10
  wire :b2_zeroh_
  wire :b2_zerol_
  wire :b2_zero_
  wire :b2_cnth, width: 2
  wire :b2_cntl, width: 2
  wire :b2_cnt, width: 3
  wire :b3_nor_76
  wire :b3_nor_54
  wire :b3_nor_32
  wire :b3_nor_10
  wire :b3_zeroh_
  wire :b3_zerol_
  wire :b3_zero_
  wire :b3_cnth, width: 2
  wire :b3_cntl, width: 2
  wire :b3_cnt, width: 3
  wire :b4_nor_76
  wire :b4_nor_54
  wire :b4_nor_32
  wire :b4_nor_10
  wire :b4_zeroh_
  wire :b4_zerol_
  wire :b4_zero_
  wire :b4_cnth, width: 2
  wire :b4_cntl, width: 2
  wire :b4_cnt, width: 3
  wire :b5_nor_76
  wire :b5_nor_54
  wire :b5_nor_32
  wire :b5_nor_10
  wire :b5_zeroh_
  wire :b5_zerol_
  wire :b5_zero_
  wire :b5_cnth, width: 2
  wire :b5_cntl, width: 2
  wire :b5_cnt, width: 3
  wire :b6_nor_76
  wire :b6_nor_54
  wire :b6_nor_32
  wire :b6_nor_10
  wire :b6_zeroh_
  wire :b6_zerol_
  wire :b6_zero_
  wire :b6_cnth, width: 2
  wire :b6_cntl, width: 2
  wire :b6_cnt, width: 3
  wire :b7_nor_76
  wire :b7_nor_54
  wire :b7_nor_32
  wire :b7_nor_10
  wire :b7_zeroh_
  wire :b7_zerol_
  wire :b7_zero_
  wire :b7_cnth, width: 2
  wire :b7_cntl, width: 2
  wire :b7_cnt, width: 3
  wire :b3_0sel
  wire :b2_0sel
  wire :b1_0sel
  wire :b0_0sel
  wire :cntl0l, width: 5
  wire :b7_0sel
  wire :b6_0sel
  wire :b5_0sel
  wire :b4_0sel
  wire :cntl0h, width: 5
  wire :cntl0_selh
  wire :cntl0_sell
  wire :cntl0, width: 7
  wire :b7_nand_74
  wire :b7_nand_30
  wire :b7_ones
  wire :b7_ones_
  wire :b7_cnt1h, width: 2
  wire :b7_cnt1l, width: 2
  wire :b7_cnt1, width: 3
  wire :b6_nand_74
  wire :b6_nand_30
  wire :b6_ones
  wire :b6_ones_
  wire :b6_cnt1h, width: 2
  wire :b6_cnt1l, width: 2
  wire :b6_cnt1, width: 3
  wire :b5_nand_74
  wire :b5_nand_30
  wire :b5_ones
  wire :b5_ones_
  wire :b5_cnt1h, width: 2
  wire :b5_cnt1l, width: 2
  wire :b5_cnt1, width: 3
  wire :b4_nand_74
  wire :b4_nand_30
  wire :b4_ones
  wire :b4_ones_
  wire :b4_cnt1h, width: 2
  wire :b4_cnt1l, width: 2
  wire :b4_cnt1, width: 3
  wire :b3_nand_74
  wire :b3_nand_30
  wire :b3_ones
  wire :b3_ones_
  wire :b3_cnt1h, width: 2
  wire :b3_cnt1l, width: 2
  wire :b3_cnt1, width: 3
  wire :b2_nand_74
  wire :b2_nand_30
  wire :b2_ones
  wire :b2_ones_
  wire :b2_cnt1h, width: 2
  wire :b2_cnt1l, width: 2
  wire :b2_cnt1, width: 3
  wire :b1_nand_74
  wire :b1_nand_30
  wire :b1_ones
  wire :b1_ones_
  wire :b1_cnt1h, width: 2
  wire :b1_cnt1l, width: 2
  wire :b1_cnt1, width: 3
  wire :b0_nand_74
  wire :b0_cnt1h, width: 2
  wire :b0_cnt1l, width: 2
  wire :b0_cnt1, width: 3
  wire :b3_1sel
  wire :b2_1sel
  wire :b1_1sel
  wire :b0_1sel
  wire :cntl1l, width: 5
  wire :b7_1sel
  wire :b6_1sel
  wire :b5_1sel
  wire :b4_1sel
  wire :cntl1h, width: 5
  wire :cntl1_selh
  wire :cntl1, width: 6
  wire :xsht_amt_sel10
  wire :xsht_amt_sel11
  wire :xsht_amt_sel20
  wire :xsht_amt_sel21
  wire :xsht_amt_in, width: 8
  wire :pe_hamt_lth, width: 8
  wire :pe_hamt_in, width: 8
  wire :xsht_lth_scanin
  wire :xsht_lth_scanout
  wire :hamt_lth_scanin
  wire :hamt_lth_scanout
  wire :xsht_ctl_in, width: 6
  wire :xcntl_lth_scanin
  wire :xcntl_lth_scanout
  wire :engine_valid_fx1
  wire :engine_valid_fx2
  wire :queue_valid_lth_fx2
  wire :engine_valid_lth_fx2
  wire :engine_valid_fx3
  wire :queue_valid_lth_fx3
  wire :engine_valid_lth_fx3
  wire :queue_valid_fx1
  wire :queue_valid_fx2
  wire :q2e_fx3p
  wire :xrnd_vld_lth_scanin
  wire :xrnd_vld_lth_scanout
  wire :eround_mode_in, width: 2
  wire :qround_mode_lth, width: 2
  wire :eround_mode_lth, width: 2
  wire :e_emin_in
  wire :q_emin_lth
  wire :qround_mode_in, width: 2
  wire :q_emin_in
  wire :float_sign_in
  wire :float_sign_lth
  wire :flt_sqrte_kill_dec
  wire :inexact_in
  wire :final_sticky
  wire :final_guard
  wire :xrnd_lth_scanin
  wire :xrnd_lth_scanout
  wire :sticky_pte1
  wire :sticky_pte0
  wire :final_lsb
  wire :flt_rnd00_en
  wire :flt_rnd1x_en
  wire :fsqrt_special_in
  wire :fsqrt_special_lth
  wire :spec_sqrt_lth_scanin
  wire :spec_sqrt_lth_scanout
  wire :cla_64
  wire :cin_in_raw
  wire :fdq00_sum, width: 4
  wire :fdq00_carry, width: 4
  wire :pr00, width: 4
  wire :pr1p, width: 4
  wire :qsel1p, width: 3
  wire :fdq10_sum, width: 4
  wire :fdq10_carry, width: 4
  wire :pr10, width: 4
  wire :qsel10, width: 3
  wire :pr1n, width: 4
  wire :qsel1n, width: 3
  wire :engine_start
  wire :vss
  wire :vdd
  wire :qdata_lth_dout, width: 8
  wire :cntl_lth_din, width: 10
  wire :cntl_lth_dout, width: 10
  wire :ovlf_lth_din, width: 4
  wire :ovlf_lth_dout, width: 4
  wire :stall_lth_din, width: 8
  wire :stall_lth_dout, width: 8
  wire :data_lth_din, width: 9
  wire :data_lth_dout, width: 9
  wire :xsht_lth_dout, width: 8
  wire :hamt_lth_dout, width: 8
  wire :xcntl_lth_dout, width: 6
  wire :xrnd_vld_lth_din, width: 4
  wire :xrnd_vld_lth_dout, width: 4
  wire :xrnd_lth_din, width: 10
  wire :xrnd_lth_dout, width: 10
  wire :pe_cycle_in_0_0
  wire :pe_cycle_in_2_1, width: 2
  wire :pte_cycle_in_0_0
  wire :pte_cycle_in_3_1, width: 3
  wire :fdc_pe_smux_sel_0_0
  wire :fdc_pe_smux_sel_1_1
  wire :fdc_pe_smux_sel_2_2
  wire :pe_hmux_sel_0_0
  wire :pe_hmux_sel_1_1
  wire :pe_hmux_sel_2_2
  wire :fdc_idiv_ctl_0_0
  wire :fdc_idiv_ctl_1_1
  wire :fdc_idiv_ctl_2_2
  wire :fdc_idiv_ctl_3_3
  wire :fdc_idiv_ctl_4_4
  wire :fdc_xicc_z_early_0_0
  wire :fdc_xicc_z_early_1_1
  wire :stall_cnt_raw_0_0
  wire :stall_cnt_raw_1_1
  wire :stall_cnt_raw_2_2
  wire :stall_cnt_raw_3_3
  wire :fgu_idiv_stall_0_0
  wire :fgu_idiv_stall_1_1
  wire :fdc_pte_clasel_0_0
  wire :fdc_pte_clasel_1_1
  wire :fdc_pte_qsel_0_0
  wire :fdc_pte_qsel_1_1
  wire :fdc_pte_qsel_2_2
  wire :fdc_ie_rmux_sel_0_0
  wire :fdc_ie_rmux_sel_1_1
  wire :fdc_ie_rmux_sel_2_2
  wire :fdc_ie_rmux_sel_3_3
  wire :fdc_ie_rmux_sel_4_4
  wire :fdc_ie_dmux_sel_0_0
  wire :fdc_ie_dmux_sel_1_1
  wire :fdc_ie_dmux_sel_2_2
  wire :b0_cnth_0_0
  wire :b0_cnth_1_1
  wire :b0_cntl_0_0
  wire :b0_cntl_1_1
  wire :b0_cnt_0_0
  wire :b0_cnt_1_1
  wire :b0_cnt_2_2
  wire :b1_cnth_0_0
  wire :b1_cnth_1_1
  wire :b1_cntl_0_0
  wire :b1_cntl_1_1
  wire :b1_cnt_0_0
  wire :b1_cnt_1_1
  wire :b1_cnt_2_2
  wire :b2_cnth_0_0
  wire :b2_cnth_1_1
  wire :b2_cntl_0_0
  wire :b2_cntl_1_1
  wire :b2_cnt_0_0
  wire :b2_cnt_1_1
  wire :b2_cnt_2_2
  wire :b3_cnth_0_0
  wire :b3_cnth_1_1
  wire :b3_cntl_0_0
  wire :b3_cntl_1_1
  wire :b3_cnt_0_0
  wire :b3_cnt_1_1
  wire :b3_cnt_2_2
  wire :b4_cnth_0_0
  wire :b4_cnth_1_1
  wire :b4_cntl_0_0
  wire :b4_cntl_1_1
  wire :b4_cnt_0_0
  wire :b4_cnt_1_1
  wire :b4_cnt_2_2
  wire :b5_cnth_0_0
  wire :b5_cnth_1_1
  wire :b5_cntl_0_0
  wire :b5_cntl_1_1
  wire :b5_cnt_0_0
  wire :b5_cnt_1_1
  wire :b5_cnt_2_2
  wire :b6_cnth_0_0
  wire :b6_cnth_1_1
  wire :b6_cntl_0_0
  wire :b6_cntl_1_1
  wire :b6_cnt_0_0
  wire :b6_cnt_1_1
  wire :b6_cnt_2_2
  wire :b7_cnth_0_0
  wire :b7_cnth_1_1
  wire :b7_cntl_0_0
  wire :b7_cntl_1_1
  wire :b7_cnt_0_0
  wire :b7_cnt_1_1
  wire :b7_cnt_2_2
  wire :cntl0_5_0, width: 6
  wire :cntl0_6_6
  wire :b7_cnt1h_0_0
  wire :b7_cnt1h_1_1
  wire :b7_cnt1l_0_0
  wire :b7_cnt1l_1_1
  wire :b7_cnt1_0_0
  wire :b7_cnt1_1_1
  wire :b7_cnt1_2_2
  wire :b6_cnt1h_0_0
  wire :b6_cnt1h_1_1
  wire :b6_cnt1l_0_0
  wire :b6_cnt1l_1_1
  wire :b6_cnt1_0_0
  wire :b6_cnt1_1_1
  wire :b6_cnt1_2_2
  wire :b5_cnt1h_0_0
  wire :b5_cnt1h_1_1
  wire :b5_cnt1l_0_0
  wire :b5_cnt1l_1_1
  wire :b5_cnt1_0_0
  wire :b5_cnt1_1_1
  wire :b5_cnt1_2_2
  wire :b4_cnt1h_0_0
  wire :b4_cnt1h_1_1
  wire :b4_cnt1l_0_0
  wire :b4_cnt1l_1_1
  wire :b4_cnt1_0_0
  wire :b4_cnt1_1_1
  wire :b4_cnt1_2_2
  wire :b3_cnt1h_0_0
  wire :b3_cnt1h_1_1
  wire :b3_cnt1l_0_0
  wire :b3_cnt1l_1_1
  wire :b3_cnt1_0_0
  wire :b3_cnt1_1_1
  wire :b3_cnt1_2_2
  wire :b2_cnt1h_0_0
  wire :b2_cnt1h_1_1
  wire :b2_cnt1l_0_0
  wire :b2_cnt1l_1_1
  wire :b2_cnt1_0_0
  wire :b2_cnt1_1_1
  wire :b2_cnt1_2_2
  wire :b1_cnt1h_0_0
  wire :b1_cnt1h_1_1
  wire :b1_cnt1l_0_0
  wire :b1_cnt1l_1_1
  wire :b1_cnt1_0_0
  wire :b1_cnt1_1_1
  wire :b1_cnt1_2_2
  wire :b0_cnt1h_0_0
  wire :b0_cnt1h_1_1
  wire :b0_cnt1l_0_0
  wire :b0_cnt1l_1_1
  wire :b0_cnt1_0_0
  wire :b0_cnt1_1_1
  wire :b0_cnt1_2_2
  wire :fdc_flt_round_0_0
  wire :fdc_flt_round_1_1
  wire :pr00_0_0
  wire :pr00_3_1, width: 3
  wire :fdc_qsel00_0_0
  wire :fdc_qsel00_1_1
  wire :fdc_qsel00_2_2
  wire :pr1p_0_0
  wire :pr1p_3_1, width: 3
  wire :qsel1p_0_0
  wire :qsel1p_1_1
  wire :qsel1p_2_2
  wire :pr10_0_0
  wire :pr10_3_1, width: 3
  wire :qsel10_0_0
  wire :qsel10_1_1
  wire :qsel10_2_2
  wire :pr1n_0_0
  wire :pr1n_3_1, width: 3
  wire :qsel1n_0_0
  wire :qsel1n_1_1
  wire :qsel1n_2_2
  wire :fdc_q_in_0_0
  wire :fdc_q_in_1_1
  wire :fdc_qm1_in_0_0
  wire :fdc_qm1_in_1_1

  instance :clkgen_pm1, FguFdcCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_pm1, :l2clk]
  port :div_clken => [:clkgen_pm1, :l1en]
  port :pce_ov => [:clkgen_pm1, :pce_ov]
  port :stop => [:clkgen_pm1, :stop]
  port :se => [:clkgen_pm1, :se]
  port [:clkgen_pm1, :l1clk] => :l1clk_pm1

  instance :spares, FguFdcCtlSpareCtlMacroNum3
  port :l1clk_pm1 => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  instance :qdata_lth, FguFdcCtlMsffCtlMacroWidth8
  port :qcontrol_in => [:qdata_lth, :din]
  port :l1clk_pm1 => [:qdata_lth, :l1clk]
  port :qdata_lth_scanin => [:qdata_lth, :scan_in]
  port :siclk => [:qdata_lth, :siclk]
  port :soclk => [:qdata_lth, :soclk]
  port [:qdata_lth, :dout] => :qdata_lth_dout
  port [:qdata_lth, :scan_out] => :qdata_lth_scanout

  instance :cntl_lth, FguFdcCtlMsffCtlMacroWidth10
  port :cntl_lth_din => [:cntl_lth, :din]
  port :l1clk_pm1 => [:cntl_lth, :l1clk]
  port :cntl_lth_scanin => [:cntl_lth, :scan_in]
  port :siclk => [:cntl_lth, :siclk]
  port :soclk => [:cntl_lth, :soclk]
  port [:cntl_lth, :dout] => :cntl_lth_dout
  port [:cntl_lth, :scan_out] => :cntl_lth_scanout

  instance :ovlf_lth, FguFdcCtlMsffCtlMacroWidth4
  port :ovlf_lth_din => [:ovlf_lth, :din]
  port :l1clk_pm1 => [:ovlf_lth, :l1clk]
  port :ovlf_lth_scanin => [:ovlf_lth, :scan_in]
  port :siclk => [:ovlf_lth, :siclk]
  port :soclk => [:ovlf_lth, :soclk]
  port [:ovlf_lth, :dout] => :ovlf_lth_dout
  port [:ovlf_lth, :scan_out] => :ovlf_lth_scanout

  instance :stall_lth, FguFdcCtlMsffCtlMacroWidth8
  port :stall_lth_din => [:stall_lth, :din]
  port :l1clk_pm1 => [:stall_lth, :l1clk]
  port :stall_lth_scanin => [:stall_lth, :scan_in]
  port :siclk => [:stall_lth, :siclk]
  port :soclk => [:stall_lth, :soclk]
  port [:stall_lth, :dout] => :stall_lth_dout
  port [:stall_lth, :scan_out] => :stall_lth_scanout

  instance :data_lth, FguFdcCtlMsffCtlMacroWidth9
  port :data_lth_din => [:data_lth, :din]
  port :l1clk_pm1 => [:data_lth, :l1clk]
  port :data_lth_scanin => [:data_lth, :scan_in]
  port :siclk => [:data_lth, :siclk]
  port :soclk => [:data_lth, :soclk]
  port [:data_lth, :dout] => :data_lth_dout
  port [:data_lth, :scan_out] => :data_lth_scanout

  instance :xsht_lth, FguFdcCtlMsffCtlMacroWidth8
  port :xsht_amt_in => [:xsht_lth, :din]
  port :l1clk_pm1 => [:xsht_lth, :l1clk]
  port :xsht_lth_scanin => [:xsht_lth, :scan_in]
  port :siclk => [:xsht_lth, :siclk]
  port :soclk => [:xsht_lth, :soclk]
  port [:xsht_lth, :dout] => :xsht_lth_dout
  port [:xsht_lth, :scan_out] => :xsht_lth_scanout

  instance :hamt_lth, FguFdcCtlMsffCtlMacroWidth8
  port :pe_hamt_in => [:hamt_lth, :din]
  port :l1clk_pm1 => [:hamt_lth, :l1clk]
  port :hamt_lth_scanin => [:hamt_lth, :scan_in]
  port :siclk => [:hamt_lth, :siclk]
  port :soclk => [:hamt_lth, :soclk]
  port [:hamt_lth, :dout] => :hamt_lth_dout
  port [:hamt_lth, :scan_out] => :hamt_lth_scanout

  instance :xcntl_lth, FguFdcCtlMsffCtlMacroWidth6
  port :xsht_ctl_in => [:xcntl_lth, :din]
  port :l1clk_pm1 => [:xcntl_lth, :l1clk]
  port :xcntl_lth_scanin => [:xcntl_lth, :scan_in]
  port :siclk => [:xcntl_lth, :siclk]
  port :soclk => [:xcntl_lth, :soclk]
  port [:xcntl_lth, :dout] => :xcntl_lth_dout
  port [:xcntl_lth, :scan_out] => :xcntl_lth_scanout

  instance :xrnd_vld_lth, FguFdcCtlMsffCtlMacroWidth4
  port :xrnd_vld_lth_din => [:xrnd_vld_lth, :din]
  port :l1clk_pm1 => [:xrnd_vld_lth, :l1clk]
  port :xrnd_vld_lth_scanin => [:xrnd_vld_lth, :scan_in]
  port :siclk => [:xrnd_vld_lth, :siclk]
  port :soclk => [:xrnd_vld_lth, :soclk]
  port [:xrnd_vld_lth, :dout] => :xrnd_vld_lth_dout
  port [:xrnd_vld_lth, :scan_out] => :xrnd_vld_lth_scanout

  instance :xrnd_lth, FguFdcCtlMsffCtlMacroWidth10
  port :xrnd_lth_din => [:xrnd_lth, :din]
  port :l1clk_pm1 => [:xrnd_lth, :l1clk]
  port :xrnd_lth_scanin => [:xrnd_lth, :scan_in]
  port :siclk => [:xrnd_lth, :siclk]
  port :soclk => [:xrnd_lth, :soclk]
  port [:xrnd_lth, :dout] => :xrnd_lth_dout
  port [:xrnd_lth, :scan_out] => :xrnd_lth_scanout

  instance :spec_sqrt_lth, FguFdcCtlMsffCtlMacroWidth1
  port :fsqrt_special_in => [:spec_sqrt_lth, :din]
  port :l1clk_pm1 => [:spec_sqrt_lth, :l1clk]
  port :spec_sqrt_lth_scanin => [:spec_sqrt_lth, :scan_in]
  port :siclk => [:spec_sqrt_lth, :siclk]
  port :soclk => [:spec_sqrt_lth, :soclk]
  port [:spec_sqrt_lth, :dout] => :fsqrt_special_lth
  port [:spec_sqrt_lth, :scan_out] => :spec_sqrt_lth_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    incoming_sign_fx1 <= (fpf_sa_xor_sb_fx1 & (~fac_div_control_fx1[3]))
    _qcontrol_in_1 = (fac_divq_valid_fx1.replicate(8) & cat(fsqrt_fract_all_ones, incoming_sign_fx1, fpe_rs2_fmt_fx1_b0, fac_div_control_fx1))
    qcontrol_in <= (_qcontrol_in_1 | ((~fac_divq_valid_fx1).replicate(8) & qcontrol_fx1))
    valid_in <= (fac_div_valid_fx1 | ((valid_lth & (~fdc_pte_cycle[2])) & (~div_flush_lth)))
    _engine_running_in_2 = (((fac_div_valid_fx1 & (~fac_div_control_fx1[2])) & (~fac_divq_valid_fx1)) | ((fac_div_valid_fx1 & (~qcontrol_fx1[2])) & fac_divq_valid_fx1))
    engine_running_in <= ((_engine_running_in_2 | ((fdc_pe_cycle[2] & (~engine_stop)) & (~div_flush_lth))) | ((engine_running_lth & (~engine_stop)) & (~div_flush_lth)))
    engine_on <= (fdc_pe_cycle[2] | engine_running_lth)
    engine_stop <= (((pe_ndq[6..1] == lit(0, width: 6)) & engine_on) | (pe_ndq[7] & engine_on))
    fdc_pe_cycle3 <= fdc_pe_cycle[2]
    fdc_pte_cycle2 <= fdc_pte_cycle[2]
    fdc_pe_cmux_sel <= (fdc_pe_cycle[0] | fdc_pe_cycle[1])
    b_neg_one <= ((fdc_pe_cycle[1] & fdc_bsign_lth) & (pe_xsht_amt[6..0] == lit(63, width: 7)))
    a_neg_max <= ((fdc_pe_cycle[2] & fdc_asign_lth) & (pe_xsht_amt[6..0] == lit(127, width: 7)))
    ovfl_64_in <= (((a_neg_max & b_neg_one_lth) & (~div_flush_lth)) | (((~finish_raw) & ovfl_64_lth) & (~div_flush_lth)))
    fdc_icc_v_early <= reduce_or(cat(fdc_idiv_ctl_3_3, fdc_idiv_ctl_2_2, fdc_idiv_ctl_1_1, fdc_idiv_ctl_0_0))
    fdiv_stall_in <= ((((pe_ndq[6..1] == lit(0, width: 6)) & engine_on) & (~control_lth[2])) & (~stall_hold))
    _idiv_stall_in_3 = (((((pe_ndq[6..1] == lit(4, width: 6)) & engine_on) & control_lth[2]) & control_lth[1]) & (~stall_hold))
    _idiv_stall_in_4 = (((((pe_ndq[6..3] == lit(0, width: 4)) & engine_on) & control_lth[2]) & (~stall_hold)) & (~div_flush_lth))
    idiv_stall_in <= (((_idiv_stall_in_3 & (~div_flush_lth)) | _idiv_stall_in_4) | ((((pe_ndq[7] & engine_on) & control_lth[2]) & (~stall_hold)) & (~div_flush_lth)))
    stall_hold_in <= (((fdiv_stall_in & (~div_flush_lth)) | (idiv_stall_in & (~div_flush_lth))) | ((stall_hold & (~div_flush_lth)) & (~finish_raw)))
    _stall_cnt_in_5 = (((fdc_pe_cycle[2] & (~control_lth[1])) & (~div_flush_lth)).replicate(4) & cat(lit(0, width: 1), cat(stall_cnt_raw_3_3, stall_cnt_raw_2_2, stall_cnt_raw_1_1)))
    _stall_cnt_in_6 = ((((fdc_pe_cycle[2] & control_lth[1]) & (~div_flush_lth)).replicate(4) & stall_cnt_raw) | _stall_cnt_in_5)
    _stall_cnt_in_7 = (_stall_cnt_in_6 | ((((~fdc_pe_cycle[2]) & (~finish_lth)) & (~div_flush_lth)).replicate(4) & stall_cnt))
    stall_cnt_in <= (_stall_cnt_in_7 | ((finish_lth & (~div_flush_lth)).replicate(4) & cat(lit(0, width: 1), stall_cnt[3..1])))
    _finish_lth_in_8 = ((fdc_pte_cycle[0] & (~div_flush_lth)) | (((fdc_pte_cycle[1] & control_lth[2]) & control_lth[1]) & (~div_flush_lth)))
    finish_lth_in <= (_finish_lth_in_8 | ((finish_lth & stall_cnt[0]) & (~div_flush_lth)))
    finish_raw <= (finish_lth & (~stall_cnt[0]))
    _fdc_finish_int_early_9 = (((fdc_pte_cycle[0] & (~stall_cnt[0])) & control_lth[2]) | (((fdc_pte_cycle[1] & (~stall_cnt[0])) & control_lth[2]) & control_lth[1]))
    fdc_finish_int_early <= (_fdc_finish_int_early_9 | (((finish_lth & stall_cnt[0]) & (~stall_cnt[1])) & control_lth[2]))
    fdc_finish_fltd_early <= ((fdc_pte_cycle[0] & (~control_lth[2])) & control_lth[1])
    fdc_finish_flts_early <= ((fdc_pte_cycle[0] & (~control_lth[2])) & (~control_lth[1]))
    _fdc_pte_stall__10 = ((((fdc_pte_cycle[1] | fdc_idiv_ctl_0_0) | fdc_idiv_ctl_1_1) | fdc_idiv_ctl_2_2) | fdc_idiv_ctl_3_3)
    fdc_pte_stall_ <= ((_fdc_pte_stall__10 | ((fdc_pte_cycle[0] & (~flt_shift_sel_)) & (~control_lth[2]))) | (fdc_pte_cycle[0] & fdc_flt_increment))
    _control_in_11 = (((fac_div_valid_fx1 & (~fac_divq_valid_fx1)).replicate(5) & fac_div_control_fx1) | ((fac_div_valid_fx1 & fac_divq_valid_fx1).replicate(5) & qcontrol_fx1[4..0]))
    control_in <= (_control_in_11 | ((~fac_div_valid_fx1).replicate(5) & control_lth))
    asign_in <= (((fdc_pe_cycle[1] & fdd_pe_clth[63]) & control_lth[0]) | (((~fdc_pe_cycle[1]) & fdc_asign_lth) & (~fac_div_valid_fx1)))
    bsign_in <= (((fdc_pe_cycle[0] & fdd_pe_clth[63]) & control_lth[0]) | (((~fdc_pe_cycle[0]) & fdc_bsign_lth) & (~fac_div_valid_fx1)))
    ndq_odd_in <= ((~pe_ndq[7]) & pe_ndq[0])
    fdc_bsign_lth_ <= (~fdc_bsign_lth)
    fdc_pte_csa_cin <= (fdc_asign_lth ^ fdc_bsign_lth)
    fdc_ie_fsqrt_valid_even <= ((((fac_div_valid_fx1 & fac_div_control_fx1[3]) & fpe_rs2_fmt_fx1_b0) & (~fac_divq_valid_fx1)) | (((fac_div_valid_fx1 & qcontrol_fx1[3]) & qcontrol_fx1[5]) & fac_divq_valid_fx1))
    _fdc_ie_fsqrt_valid_odd_12 = (((fac_div_valid_fx1 & fac_div_control_fx1[3]) & (~fpe_rs2_fmt_fx1_b0)) & (~fac_divq_valid_fx1))
    fdc_ie_fsqrt_valid_odd <= (_fdc_ie_fsqrt_valid_odd_12 | (((fac_div_valid_fx1 & qcontrol_fx1[3]) & (~qcontrol_fx1[5])) & fac_divq_valid_fx1))
    fdc_ie_fsqrt_valid_even_ <= (~fdc_ie_fsqrt_valid_even)
    fdc_ie_fsqrt_valid_odd_ <= (~fdc_ie_fsqrt_valid_odd)
    clth <= fdd_pe_clth
    b0_nor_76 <= (~(clth[7] | clth[6]))
    b0_nor_54 <= (~(clth[5] | clth[4]))
    b0_nor_32 <= (~(clth[3] | clth[2]))
    b0_nor_10 <= (~(clth[1] | clth[0]))
    b0_zeroh_ <= (~(b0_nor_76 & b0_nor_54))
    b0_zerol_ <= (~(b0_nor_32 & b0_nor_10))
    b0_zero_ <= (~(((b0_nor_76 & b0_nor_54) & b0_nor_32) & b0_nor_10))
    b1_nor_76 <= (~(clth[15] | clth[14]))
    b1_nor_54 <= (~(clth[13] | clth[12]))
    b1_nor_32 <= (~(clth[11] | clth[10]))
    b1_nor_10 <= (~(clth[9] | clth[8]))
    b1_zeroh_ <= (~(b1_nor_76 & b1_nor_54))
    b1_zerol_ <= (~(b1_nor_32 & b1_nor_10))
    b1_zero_ <= (~(((b1_nor_76 & b1_nor_54) & b1_nor_32) & b1_nor_10))
    b2_nor_76 <= (~(clth[23] | clth[22]))
    b2_nor_54 <= (~(clth[21] | clth[20]))
    b2_nor_32 <= (~(clth[19] | clth[18]))
    b2_nor_10 <= (~(clth[17] | clth[16]))
    b2_zeroh_ <= (~(b2_nor_76 & b2_nor_54))
    b2_zerol_ <= (~(b2_nor_32 & b2_nor_10))
    b2_zero_ <= (~(((b2_nor_76 & b2_nor_54) & b2_nor_32) & b2_nor_10))
    b3_nor_76 <= (~(clth[31] | clth[30]))
    b3_nor_54 <= (~(clth[29] | clth[28]))
    b3_nor_32 <= (~(clth[27] | clth[26]))
    b3_nor_10 <= (~(clth[25] | clth[24]))
    b3_zeroh_ <= (~(b3_nor_76 & b3_nor_54))
    b3_zerol_ <= (~(b3_nor_32 & b3_nor_10))
    b3_zero_ <= (~(((b3_nor_76 & b3_nor_54) & b3_nor_32) & b3_nor_10))
    b4_nor_76 <= (~(clth[39] | clth[38]))
    b4_nor_54 <= (~(clth[37] | clth[36]))
    b4_nor_32 <= (~(clth[35] | clth[34]))
    b4_nor_10 <= (~(clth[33] | clth[32]))
    b4_zeroh_ <= (~(b4_nor_76 & b4_nor_54))
    b4_zerol_ <= (~(b4_nor_32 & b4_nor_10))
    b4_zero_ <= (~(((b4_nor_76 & b4_nor_54) & b4_nor_32) & b4_nor_10))
    b5_nor_76 <= (~(clth[47] | clth[46]))
    b5_nor_54 <= (~(clth[45] | clth[44]))
    b5_nor_32 <= (~(clth[43] | clth[42]))
    b5_nor_10 <= (~(clth[41] | clth[40]))
    b5_zeroh_ <= (~(b5_nor_76 & b5_nor_54))
    b5_zerol_ <= (~(b5_nor_32 & b5_nor_10))
    b5_zero_ <= (~(((b5_nor_76 & b5_nor_54) & b5_nor_32) & b5_nor_10))
    b6_nor_76 <= (~(clth[55] | clth[54]))
    b6_nor_54 <= (~(clth[53] | clth[52]))
    b6_nor_32 <= (~(clth[51] | clth[50]))
    b6_nor_10 <= (~(clth[49] | clth[48]))
    b6_zeroh_ <= (~(b6_nor_76 & b6_nor_54))
    b6_zerol_ <= (~(b6_nor_32 & b6_nor_10))
    b6_zero_ <= (~(((b6_nor_76 & b6_nor_54) & b6_nor_32) & b6_nor_10))
    b7_nor_76 <= (~(clth[63] | clth[62]))
    b7_nor_54 <= (~(clth[61] | clth[60]))
    b7_nor_32 <= (~(clth[59] | clth[58]))
    b7_nor_10 <= (~(clth[57] | clth[56]))
    b7_zeroh_ <= (~(b7_nor_76 & b7_nor_54))
    b7_zerol_ <= (~(b7_nor_32 & b7_nor_10))
    b7_zero_ <= (~(((b7_nor_76 & b7_nor_54) & b7_nor_32) & b7_nor_10))
    b3_0sel <= b3_zero_
    b2_0sel <= ((~b3_zero_) & b2_zero_)
    b1_0sel <= (((~b3_zero_) & (~b2_zero_)) & b1_zero_)
    b0_0sel <= (((~b3_zero_) & (~b2_zero_)) & (~b1_zero_))
    _cntl0l_13 = ((b3_0sel.replicate(5) & cat(lit(0, width: 2), b3_cnt)) | (b2_0sel.replicate(5) & cat(lit(1, width: 2), b2_cnt)))
    cntl0l <= ((_cntl0l_13 | (b1_0sel.replicate(5) & cat(lit(2, width: 2), b1_cnt))) | (b0_0sel.replicate(5) & cat(lit(3, width: 2), b0_cnt)))
    b7_0sel <= b7_zero_
    b6_0sel <= ((~b7_zero_) & b6_zero_)
    b5_0sel <= (((~b7_zero_) & (~b6_zero_)) & b5_zero_)
    b4_0sel <= (((~b7_zero_) & (~b6_zero_)) & (~b5_zero_))
    _cntl0h_14 = ((b7_0sel.replicate(5) & cat(lit(0, width: 2), b7_cnt)) | (b6_0sel.replicate(5) & cat(lit(1, width: 2), b6_cnt)))
    cntl0h <= ((_cntl0h_14 | (b5_0sel.replicate(5) & cat(lit(2, width: 2), b5_cnt))) | (b4_0sel.replicate(5) & cat(lit(3, width: 2), b4_cnt)))
    cntl0_selh <= (((b7_zero_ | b6_zero_) | b5_zero_) | b4_zero_)
    cntl0_sell <= (((b3_zero_ | b2_zero_) | b1_zero_) | b0_zero_)
    b7_nand_74 <= (~(((clth[62] & clth[61]) & clth[60]) & clth[59]))
    b7_nand_30 <= (~(((clth[58] & clth[57]) & clth[56]) & clth[55]))
    b7_ones <= (~(b7_nand_74 | b7_nand_30))
    b7_ones_ <= (~b7_ones)
    b6_nand_74 <= (~(((clth[54] & clth[53]) & clth[52]) & clth[51]))
    b6_nand_30 <= (~(((clth[50] & clth[49]) & clth[48]) & clth[47]))
    b6_ones <= (~(b6_nand_74 | b6_nand_30))
    b6_ones_ <= (~b6_ones)
    b5_nand_74 <= (~(((clth[46] & clth[45]) & clth[44]) & clth[43]))
    b5_nand_30 <= (~(((clth[42] & clth[41]) & clth[40]) & clth[39]))
    b5_ones <= (~(b5_nand_74 | b5_nand_30))
    b5_ones_ <= (~b5_ones)
    b4_nand_74 <= (~(((clth[38] & clth[37]) & clth[36]) & clth[35]))
    b4_nand_30 <= (~(((clth[34] & clth[33]) & clth[32]) & clth[31]))
    b4_ones <= (~(b4_nand_74 | b4_nand_30))
    b4_ones_ <= (~b4_ones)
    b3_nand_74 <= (~(((clth[30] & clth[29]) & clth[28]) & clth[27]))
    b3_nand_30 <= (~(((clth[26] & clth[25]) & clth[24]) & clth[23]))
    b3_ones <= (~(b3_nand_74 | b3_nand_30))
    b3_ones_ <= (~b3_ones)
    b2_nand_74 <= (~(((clth[22] & clth[21]) & clth[20]) & clth[19]))
    b2_nand_30 <= (~(((clth[18] & clth[17]) & clth[16]) & clth[15]))
    b2_ones <= (~(b2_nand_74 | b2_nand_30))
    b2_ones_ <= (~b2_ones)
    b1_nand_74 <= (~(((clth[14] & clth[13]) & clth[12]) & clth[11]))
    b1_nand_30 <= (~(((clth[10] & clth[9]) & clth[8]) & clth[7]))
    b1_ones <= (~(b1_nand_74 | b1_nand_30))
    b1_ones_ <= (~b1_ones)
    b0_nand_74 <= (~(((clth[6] & clth[5]) & clth[4]) & clth[3]))
    b3_1sel <= b3_ones_
    b2_1sel <= ((~b3_ones_) & b2_ones_)
    b1_1sel <= (((~b3_ones_) & (~b2_ones_)) & b1_ones_)
    b0_1sel <= (((~b3_ones_) & (~b2_ones_)) & (~b1_ones_))
    _cntl1l_15 = ((b3_1sel.replicate(5) & cat(lit(0, width: 2), b3_cnt1)) | (b2_1sel.replicate(5) & cat(lit(1, width: 2), b2_cnt1)))
    cntl1l <= ((_cntl1l_15 | (b1_1sel.replicate(5) & cat(lit(2, width: 2), b1_cnt1))) | (b0_1sel.replicate(5) & cat(lit(3, width: 2), b0_cnt1)))
    b7_1sel <= b7_ones_
    b6_1sel <= ((~b7_ones_) & b6_ones_)
    b5_1sel <= (((~b7_ones_) & (~b6_ones_)) & b5_ones_)
    b4_1sel <= (((~b7_ones_) & (~b6_ones_)) & (~b5_ones_))
    _cntl1h_16 = ((b7_1sel.replicate(5) & cat(lit(0, width: 2), b7_cnt1)) | (b6_1sel.replicate(5) & cat(lit(1, width: 2), b6_cnt1)))
    cntl1h <= ((_cntl1h_16 | (b5_1sel.replicate(5) & cat(lit(2, width: 2), b5_cnt1))) | (b4_1sel.replicate(5) & cat(lit(3, width: 2), b4_cnt1)))
    cntl1_selh <= (((b7_ones_ | b6_ones_) | b5_ones_) | b4_ones_)
    cntl1 <= ((cntl1_selh.replicate(6) & cat(lit(0, width: 1), cntl1h)) | ((~cntl1_selh).replicate(6) & cat(lit(1, width: 1), cntl1l)))
    xsht_amt_sel10 <= ((~(fdd_pe_clth[63] & control_lth[0])) & fdc_pe_cycle[0])
    xsht_amt_sel11 <= ((fdd_pe_clth[63] & control_lth[0]) & fdc_pe_cycle[0])
    xsht_amt_sel20 <= ((~(fdd_pe_clth[63] & control_lth[0])) & fdc_pe_cycle[1])
    xsht_amt_sel21 <= ((fdd_pe_clth[63] & control_lth[0]) & fdc_pe_cycle[1])
    _xsht_amt_in_17 = ((engine_on.replicate(8) & lit(253, width: 8)) | (xsht_amt_sel10.replicate(8) & cat(lit(0, width: 1), cntl0)))
    _xsht_amt_in_18 = ((_xsht_amt_in_17 | (xsht_amt_sel11.replicate(8) & cat(lit(0, width: 2), cntl1))) | (xsht_amt_sel20.replicate(8) & cat(lit(1, width: 1), (~cntl0))))
    xsht_amt_in <= (_xsht_amt_in_18 | (xsht_amt_sel21.replicate(8) & cat(lit(3, width: 2), (~cntl1))))
    pe_ndq <= ((pe_hamt_lth + pe_xsht_amt).resize(8) + lit(1, width: 8)).resize(8)
    _pe_hamt_in_19 = ((pe_hmux_sel_0_0.replicate(8) & lit(52, width: 8)) | (pe_hmux_sel_1_1.replicate(8) & lit(23, width: 8)))
    pe_hamt_in <= ((_pe_hamt_in_19 | (fdc_pe_smux_sel_0_0.replicate(8) & lit(1, width: 8))) | (pe_hmux_sel_2_2.replicate(8) & pe_ndq))
    _xsht_ctl_in_20 = (((xsht_amt_sel10.replicate(6) & cntl0_5_0) | (xsht_amt_sel11.replicate(6) & cntl1)) | (xsht_amt_sel20.replicate(6) & cntl0_5_0))
    xsht_ctl_in <= (_xsht_ctl_in_20 | (xsht_amt_sel21.replicate(6) & cntl1))
    engine_valid_fx1 <= (fac_div_valid_fx1 & (~fac_divq_valid_fx1))
    engine_valid_fx2 <= ((queue_valid_lth_fx2 & (fac_div_valid_fx1 & fac_divq_valid_fx1)) | engine_valid_lth_fx2)
    engine_valid_fx3 <= ((queue_valid_lth_fx3 & (fac_div_valid_fx1 & fac_divq_valid_fx1)) | engine_valid_lth_fx3)
    queue_valid_fx1 <= ((~fac_div_valid_fx1) & fac_divq_valid_fx1)
    queue_valid_fx2 <= (queue_valid_lth_fx2 & (~(fac_div_valid_fx1 & fac_divq_valid_fx1)))
    q2e_fx3p <= (((fac_div_valid_fx1 & fac_divq_valid_fx1) & (~queue_valid_lth_fx2)) & (~queue_valid_lth_fx3))
    eround_mode_in <= (((engine_valid_fx3.replicate(2) & fpc_rd_mode_fx3) | (q2e_fx3p.replicate(2) & qround_mode_lth)) | (((~engine_valid_fx3) & (~q2e_fx3p)).replicate(2) & eround_mode_lth))
    e_emin_in <= (((engine_valid_fx3 & fpc_emin_fx3) | (q2e_fx3p & q_emin_lth)) | (((~engine_valid_fx3) & (~q2e_fx3p)) & fdc_emin_lth))
    qround_mode_in <= ((queue_valid_lth_fx3.replicate(2) & fpc_rd_mode_fx3) | ((~queue_valid_lth_fx3).replicate(2) & qround_mode_lth))
    q_emin_in <= ((queue_valid_lth_fx3 & fpc_emin_fx3) | ((~queue_valid_lth_fx3) & q_emin_lth))
    _float_sign_in_21 = (((fac_div_valid_fx1 & (~fac_divq_valid_fx1)) & incoming_sign_fx1) | ((fac_div_valid_fx1 & fac_divq_valid_fx1) & qcontrol_fx1[6]))
    float_sign_in <= (_float_sign_in_21 | ((~fac_div_valid_fx1) & float_sign_lth))
    fdc_dec_exp_early <= (((fdc_pte_cycle[0] & (~control_lth[2])) & (~fdd_result[54])) & (~flt_sqrte_kill_dec))
    inexact_in <= ((fdc_pte_cycle[0] & (~control_lth[2])) & (final_sticky | final_guard))
    flt_shift_sel_ <= (fdd_result[54] | fdc_emin_lth)
    _final_sticky_22 = (((control_lth[1] & flt_shift_sel_) & (fdd_result[0] | sticky_pte0)) | ((control_lth[1] & (~flt_shift_sel_)) & sticky_pte0))
    final_sticky <= ((_final_sticky_22 | (((~control_lth[1]) & flt_shift_sel_) & (fdd_result[29] | sticky_pte0))) | (((~control_lth[1]) & (~flt_shift_sel_)) & sticky_pte0))
    _final_guard_23 = (((control_lth[1] & flt_shift_sel_) & fdd_result[1]) | ((control_lth[1] & (~flt_shift_sel_)) & fdd_result[0]))
    final_guard <= ((_final_guard_23 | (((~control_lth[1]) & flt_shift_sel_) & fdd_result[30])) | (((~control_lth[1]) & (~flt_shift_sel_)) & fdd_result[29]))
    _final_lsb_24 = (((control_lth[1] & flt_shift_sel_) & fdd_result[2]) | ((control_lth[1] & (~flt_shift_sel_)) & fdd_result[1]))
    final_lsb <= ((_final_lsb_24 | (((~control_lth[1]) & flt_shift_sel_) & fdd_result[31])) | (((~control_lth[1]) & (~flt_shift_sel_)) & fdd_result[30]))
    flt_rnd00_en <= ((~control_lth[2]) & (eround_mode_lth == lit(0, width: 2)))
    flt_rnd1x_en <= ((((~control_lth[2]) & (eround_mode_lth == lit(2, width: 2))) & (~float_sign_lth)) | (((~control_lth[2]) & (eround_mode_lth == lit(3, width: 2))) & float_sign_lth))
    _fdc_flt_increment_25 = ((((flt_rnd00_en & final_guard) & final_sticky) | ((flt_rnd00_en & final_guard) & final_lsb)) | (flt_rnd1x_en & final_guard))
    fdc_flt_increment <= (_fdc_flt_increment_25 | (flt_rnd1x_en & final_sticky))
    fsqrt_fract_all_ones <= ((((~fac_div_control_fx1[1]) & fac_div_control_fx1[3]) & fpf_hi_bof_fx1) | (((fac_div_control_fx1[1] & fac_div_control_fx1[3]) & fpf_hi_bof_fx1) & fpf_lo_bof_fx1))
    _fsqrt_special_in_26 = (((fac_div_valid_fx1 & (~fac_divq_valid_fx1)) & fsqrt_fract_all_ones) | ((fac_div_valid_fx1 & fac_divq_valid_fx1) & qcontrol_fx1[7]))
    fsqrt_special_in <= (_fsqrt_special_in_26 | ((~fac_div_valid_fx1) & fsqrt_special_lth))
    flt_sqrte_kill_dec <= (fsqrt_special_lth & (eround_mode_lth == lit(2, width: 2)))
    cla_64 <= ((fdd_fdx_din0 ^ fdd_fdx_din1) ^ fdd_fdx_cin64)
    _cin_in_raw_27 = ((((~fdc_asign_lth) & (~fdc_bsign_lth)) & (~cla_64)) | (((~fdc_asign_lth) & fdc_bsign_lth) & cla_64))
    _cin_in_raw_28 = ((_cin_in_raw_27 | (((fdc_asign_lth & (~fdc_bsign_lth)) & (~cla_64)) & fdd_cla_zero64_)) | ((fdc_asign_lth & fdc_bsign_lth) & (~fdd_cla_zero64_)))
    cin_in_raw <= (_cin_in_raw_28 | ((fdc_asign_lth & fdc_bsign_lth) & cla_64))
    fdc_fdx_cin_in <= (fdc_pte_cycle2 & cin_in_raw)
    fdq00_sum <= fdd_fdq00_10_sum[4..1]
    fdq00_carry <= fdd_fdq00_10_carry[4..1]
    fdq10_sum <= fdd_fdq00_10_sum[3..0]
    fdq10_carry <= fdd_fdq00_10_carry[3..0]
    engine_start <= (fac_div_valid_fx1 | fdc_pe_cycle3)
    _fdc_qsel1_29 = ((((~engine_start) & fdc_qsel00_0_0).replicate(3) & qsel1p) | (((~engine_start) & fdc_qsel00_1_1).replicate(3) & qsel10))
    fdc_qsel1 <= (_fdc_qsel1_29 | (((~engine_start) & fdc_qsel00_2_2).replicate(3) & qsel1n))
    spares_scanin <= scan_in
    qdata_lth_scanin <= spares_scanout
    cntl_lth_scanin <= qdata_lth_scanout
    ovlf_lth_scanin <= cntl_lth_scanout
    stall_lth_scanin <= ovlf_lth_scanout
    data_lth_scanin <= stall_lth_scanout
    xsht_lth_scanin <= data_lth_scanout
    hamt_lth_scanin <= xsht_lth_scanout
    xcntl_lth_scanin <= hamt_lth_scanout
    xrnd_vld_lth_scanin <= xcntl_lth_scanout
    xrnd_lth_scanin <= xrnd_vld_lth_scanout
    spec_sqrt_lth_scanin <= xrnd_lth_scanout
    scan_out <= spec_sqrt_lth_scanout
    qcontrol_fx1 <= qdata_lth_dout
    cntl_lth_din <= cat(valid_in, pe_cycle_in, engine_running_in, pte_cycle_in, fac_div_flush_fx3)
    div_flush_lth <= cntl_lth_dout[0]
    fdc_pte_cycle <= cntl_lth_dout[4..1]
    engine_running_lth <= cntl_lth_dout[5]
    fdc_pe_cycle <= cntl_lth_dout[8..6]
    valid_lth <= cntl_lth_dout[9]
    ovlf_lth_din <= cat(ovfl_64_in, b_neg_one, fdd_cla_zero64_, fdd_cla_zero32_)
    cla_zero32_lth_ <= ovlf_lth_dout[0]
    cla_zero64_lth_ <= ovlf_lth_dout[1]
    b_neg_one_lth <= ovlf_lth_dout[2]
    ovfl_64_lth <= ovlf_lth_dout[3]
    stall_lth_din <= cat(finish_lth_in, fdiv_stall_in, idiv_stall_in, stall_hold_in, stall_cnt_in)
    stall_cnt <= stall_lth_dout[3..0]
    stall_hold <= stall_lth_dout[4]
    idiv_stall_lth <= stall_lth_dout[5]
    fgu_fdiv_stall <= stall_lth_dout[6]
    finish_lth <= stall_lth_dout[7]
    data_lth_din <= cat(control_in, asign_in, bsign_in, ndq_odd_in, ndq_odd_lth)
    ndq_odd_2lth <= data_lth_dout[0]
    ndq_odd_lth <= data_lth_dout[1]
    fdc_bsign_lth <= data_lth_dout[2]
    fdc_asign_lth <= data_lth_dout[3]
    control_lth <= data_lth_dout[8..4]
    pe_xsht_amt <= xsht_lth_dout
    pe_hamt_lth <= hamt_lth_dout
    fdc_pe_xsht_ctl <= xcntl_lth_dout
    xrnd_vld_lth_din <= cat(engine_valid_fx1, engine_valid_fx2, queue_valid_fx1, queue_valid_fx2)
    queue_valid_lth_fx3 <= xrnd_vld_lth_dout[0]
    queue_valid_lth_fx2 <= xrnd_vld_lth_dout[1]
    engine_valid_lth_fx3 <= xrnd_vld_lth_dout[2]
    engine_valid_lth_fx2 <= xrnd_vld_lth_dout[3]
    xrnd_lth_din <= cat(
      float_sign_in, eround_mode_in, qround_mode_in, fdd_cla_zero64_, sticky_pte1, inexact_in,
      e_emin_in, q_emin_in
    )
    q_emin_lth <= xrnd_lth_dout[0]
    fdc_emin_lth <= xrnd_lth_dout[1]
    fdc_flt_inexact <= xrnd_lth_dout[2]
    sticky_pte0 <= xrnd_lth_dout[3]
    sticky_pte1 <= xrnd_lth_dout[4]
    qround_mode_lth <= xrnd_lth_dout[6..5]
    eround_mode_lth <= xrnd_lth_dout[8..7]
    float_sign_lth <= xrnd_lth_dout[9]
    pe_cycle_in_0_0 <= (((fac_div_valid_fx1 & fac_div_control_fx1[2]) & (~fac_divq_valid_fx1)) | ((fac_div_valid_fx1 & qcontrol_fx1[2]) & fac_divq_valid_fx1))
    pe_cycle_in_2_1 <= (fdc_pe_cycle[1..0] & (~div_flush_lth).replicate(2))
    pe_cycle_in <= cat(pe_cycle_in_2_1, pe_cycle_in_0_0)
    pte_cycle_in_0_0 <= ((fdc_pte_cycle[1] & (~(control_lth[2] & control_lth[1]))) & (~div_flush_lth))
    pte_cycle_in_3_1 <= (cat(engine_stop, fdc_pte_cycle[3..2]) & (~div_flush_lth).replicate(3))
    pte_cycle_in <= cat(pte_cycle_in_3_1, pte_cycle_in_0_0)
    fdc_pe_smux_sel_0_0 <= ((fdc_pe_cycle[0] & fdd_pe_clth[63]) & control_lth[0])
    fdc_pe_smux_sel_1_1 <= (fdc_pe_cycle[0] | fdc_pe_cycle[1])
    fdc_pe_smux_sel_2_2 <= (fac_div_valid_fx1 & (~fac_divq_valid_fx1))
    fdc_pe_smux_sel <= cat(fdc_pe_smux_sel_2_2, fdc_pe_smux_sel_1_1, fdc_pe_smux_sel_0_0)
    _pe_hmux_sel_0_0_30 = (((fac_div_valid_fx1 & (~fac_div_control_fx1[2])) & fac_div_control_fx1[1]) & (~fac_divq_valid_fx1))
    pe_hmux_sel_0_0 <= (_pe_hmux_sel_0_0_30 | (((fac_div_valid_fx1 & (~qcontrol_fx1[2])) & qcontrol_fx1[1]) & fac_divq_valid_fx1))
    _pe_hmux_sel_1_1_31 = (((fac_div_valid_fx1 & (~fac_div_control_fx1[2])) & (~fac_div_control_fx1[1])) & (~fac_divq_valid_fx1))
    pe_hmux_sel_1_1 <= (_pe_hmux_sel_1_1_31 | (((fac_div_valid_fx1 & (~qcontrol_fx1[2])) & (~qcontrol_fx1[1])) & fac_divq_valid_fx1))
    pe_hmux_sel_2_2 <= ((~fdc_pe_cycle[0]) & valid_lth)
    pe_hmux_sel <= cat(pe_hmux_sel_2_2, pe_hmux_sel_1_1, pe_hmux_sel_0_0)
    fdc_idiv_ctl_0_0 <= ((fdc_pte_cycle[0] & ovfl_64_lth) & control_lth[1])
    _fdc_idiv_ctl_1_1_32 = (((fdc_pte_cycle[0] & (control_lth[2..0] == lit(5, width: 3))) & fdd_result[54]) & (fdd_result[53..22] != lit(0xffffffff, width: 32)))
    fdc_idiv_ctl_1_1 <= (_fdc_idiv_ctl_1_1_32 & (~ovfl_64_lth))
    fdc_idiv_ctl_2_2 <= ((fdc_pte_cycle[0] & (control_lth[2..0] == lit(5, width: 3))) & (((~fdd_result[54]) & (fdd_result[53..22] != lit(0, width: 32))) | ovfl_64_lth))
    fdc_idiv_ctl_3_3 <= ((fdc_pte_cycle[0] & (control_lth[2..0] == lit(4, width: 3))) & (fdd_result[54..23] != lit(0, width: 32)))
    fdc_idiv_ctl_4_4 <= (((fdc_pte_cycle[0] & (~control_lth[2])) & (~flt_shift_sel_)) & (~fdc_flt_increment))
    fdc_idiv_ctl <= cat(fdc_idiv_ctl_4_4, fdc_idiv_ctl_3_3, fdc_idiv_ctl_2_2, fdc_idiv_ctl_1_1, fdc_idiv_ctl_0_0)
    fdc_xicc_z_early_0_0 <= ((~cla_zero32_lth_) & (~fdc_icc_v_early))
    fdc_xicc_z_early_1_1 <= (~cla_zero64_lth_)
    fdc_xicc_z_early <= cat(fdc_xicc_z_early_1_1, fdc_xicc_z_early_0_0)
    stall_cnt_raw_0_0 <= ((pe_ndq[6..3] == lit(0, width: 4)) | pe_ndq[7])
    stall_cnt_raw_1_1 <= (((pe_ndq[6..1] == lit(2, width: 6)) | (pe_ndq[6..2] == lit(0, width: 5))) | pe_ndq[7])
    stall_cnt_raw_2_2 <= ((pe_ndq[6..2] == lit(0, width: 5)) | pe_ndq[7])
    stall_cnt_raw_3_3 <= ((pe_ndq[6..1] == lit(0, width: 6)) | pe_ndq[7])
    stall_cnt_raw <= cat(stall_cnt_raw_3_3, stall_cnt_raw_2_2, stall_cnt_raw_1_1, stall_cnt_raw_0_0)
    fgu_idiv_stall_0_0 <= ((~control_lth[4]) & idiv_stall_lth)
    fgu_idiv_stall_1_1 <= (control_lth[4] & idiv_stall_lth)
    fgu_idiv_stall <= cat(fgu_idiv_stall_1_1, fgu_idiv_stall_0_0)
    fdc_pte_clasel_0_0 <= (fdc_pte_cycle[3] & (~ndq_odd_lth))
    fdc_pte_clasel_1_1 <= (fdc_pte_cycle[3] & ndq_odd_lth)
    fdc_pte_clasel <= cat(fdc_pte_clasel_1_1, fdc_pte_clasel_0_0)
    fdc_pte_qsel_0_0 <= (control_lth[2] & (~ndq_odd_2lth))
    fdc_pte_qsel_1_1 <= (control_lth[2] & ndq_odd_2lth)
    fdc_pte_qsel_2_2 <= ((~control_lth[2]) & control_lth[1])
    fdc_pte_qsel <= cat(fdc_pte_qsel_2_2, fdc_pte_qsel_1_1, fdc_pte_qsel_0_0)
    fdc_ie_rmux_sel_0_0 <= (~fac_div_valid_fx1)
    fdc_ie_rmux_sel_1_1 <= ((fac_div_valid_fx1 & fac_div_control_fx1[3]) & (~fac_divq_valid_fx1))
    fdc_ie_rmux_sel_2_2 <= ((fac_div_valid_fx1 & (~fac_div_control_fx1[3])) & (~fac_divq_valid_fx1))
    fdc_ie_rmux_sel_3_3 <= ((fac_div_valid_fx1 & qcontrol_fx1[3]) & fac_divq_valid_fx1)
    fdc_ie_rmux_sel_4_4 <= ((fac_div_valid_fx1 & (~qcontrol_fx1[3])) & fac_divq_valid_fx1)
    fdc_ie_rmux_sel <= cat(
      fdc_ie_rmux_sel_4_4, fdc_ie_rmux_sel_3_3, fdc_ie_rmux_sel_2_2, fdc_ie_rmux_sel_1_1,
      fdc_ie_rmux_sel_0_0
    )
    fdc_ie_dmux_sel_0_0 <= (~fac_div_valid_fx1)
    fdc_ie_dmux_sel_1_1 <= ((fac_div_valid_fx1 & (~fac_div_control_fx1[3])) & (~fac_divq_valid_fx1))
    fdc_ie_dmux_sel_2_2 <= ((fac_div_valid_fx1 & (~qcontrol_fx1[3])) & fac_divq_valid_fx1)
    fdc_ie_dmux_sel <= cat(fdc_ie_dmux_sel_2_2, fdc_ie_dmux_sel_1_1, fdc_ie_dmux_sel_0_0)
    b0_cnth_0_0 <= (((~clth[7]) & clth[6]) | (((~clth[7]) & (~clth[5])) & clth[4]))
    b0_cnth_1_1 <= ((((~clth[7]) & (~clth[6])) & clth[5]) | (((~clth[7]) & (~clth[6])) & clth[4]))
    b0_cnth <= cat(b0_cnth_1_1, b0_cnth_0_0)
    b0_cntl_0_0 <= (((~clth[3]) & clth[2]) | (((~clth[3]) & (~clth[1])) & clth[0]))
    b0_cntl_1_1 <= ((((~clth[3]) & (~clth[2])) & clth[1]) | (((~clth[3]) & (~clth[2])) & clth[0]))
    b0_cntl <= cat(b0_cntl_1_1, b0_cntl_0_0)
    b0_cnt_0_0 <= ((b0_zeroh_ & b0_cnth_0_0) | ((~b0_zeroh_) & b0_cntl_0_0))
    b0_cnt_1_1 <= ((b0_zeroh_ & b0_cnth_1_1) | ((~b0_zeroh_) & b0_cntl_1_1))
    b0_cnt_2_2 <= ((~b0_zeroh_) & b0_zerol_)
    b0_cnt <= cat(b0_cnt_2_2, b0_cnt_1_1, b0_cnt_0_0)
    b1_cnth_0_0 <= (((~clth[15]) & clth[14]) | (((~clth[15]) & (~clth[13])) & clth[12]))
    b1_cnth_1_1 <= ((((~clth[15]) & (~clth[14])) & clth[13]) | (((~clth[15]) & (~clth[14])) & clth[12]))
    b1_cnth <= cat(b1_cnth_1_1, b1_cnth_0_0)
    b1_cntl_0_0 <= (((~clth[11]) & clth[10]) | (((~clth[11]) & (~clth[9])) & clth[8]))
    b1_cntl_1_1 <= ((((~clth[11]) & (~clth[10])) & clth[9]) | (((~clth[11]) & (~clth[10])) & clth[8]))
    b1_cntl <= cat(b1_cntl_1_1, b1_cntl_0_0)
    b1_cnt_0_0 <= ((b1_zeroh_ & b1_cnth_0_0) | ((~b1_zeroh_) & b1_cntl_0_0))
    b1_cnt_1_1 <= ((b1_zeroh_ & b1_cnth_1_1) | ((~b1_zeroh_) & b1_cntl_1_1))
    b1_cnt_2_2 <= ((~b1_zeroh_) & b1_zerol_)
    b1_cnt <= cat(b1_cnt_2_2, b1_cnt_1_1, b1_cnt_0_0)
    b2_cnth_0_0 <= (((~clth[23]) & clth[22]) | (((~clth[23]) & (~clth[21])) & clth[20]))
    b2_cnth_1_1 <= ((((~clth[23]) & (~clth[22])) & clth[21]) | (((~clth[23]) & (~clth[22])) & clth[20]))
    b2_cnth <= cat(b2_cnth_1_1, b2_cnth_0_0)
    b2_cntl_0_0 <= (((~clth[19]) & clth[18]) | (((~clth[19]) & (~clth[17])) & clth[16]))
    b2_cntl_1_1 <= ((((~clth[19]) & (~clth[18])) & clth[17]) | (((~clth[19]) & (~clth[18])) & clth[16]))
    b2_cntl <= cat(b2_cntl_1_1, b2_cntl_0_0)
    b2_cnt_0_0 <= ((b2_zeroh_ & b2_cnth_0_0) | ((~b2_zeroh_) & b2_cntl_0_0))
    b2_cnt_1_1 <= ((b2_zeroh_ & b2_cnth_1_1) | ((~b2_zeroh_) & b2_cntl_1_1))
    b2_cnt_2_2 <= ((~b2_zeroh_) & b2_zerol_)
    b2_cnt <= cat(b2_cnt_2_2, b2_cnt_1_1, b2_cnt_0_0)
    b3_cnth_0_0 <= (((~clth[31]) & clth[30]) | (((~clth[31]) & (~clth[29])) & clth[28]))
    b3_cnth_1_1 <= ((((~clth[31]) & (~clth[30])) & clth[29]) | (((~clth[31]) & (~clth[30])) & clth[28]))
    b3_cnth <= cat(b3_cnth_1_1, b3_cnth_0_0)
    b3_cntl_0_0 <= (((~clth[27]) & clth[26]) | (((~clth[27]) & (~clth[25])) & clth[24]))
    b3_cntl_1_1 <= ((((~clth[27]) & (~clth[26])) & clth[25]) | (((~clth[27]) & (~clth[26])) & clth[24]))
    b3_cntl <= cat(b3_cntl_1_1, b3_cntl_0_0)
    b3_cnt_0_0 <= ((b3_zeroh_ & b3_cnth_0_0) | ((~b3_zeroh_) & b3_cntl_0_0))
    b3_cnt_1_1 <= ((b3_zeroh_ & b3_cnth_1_1) | ((~b3_zeroh_) & b3_cntl_1_1))
    b3_cnt_2_2 <= ((~b3_zeroh_) & b3_zerol_)
    b3_cnt <= cat(b3_cnt_2_2, b3_cnt_1_1, b3_cnt_0_0)
    b4_cnth_0_0 <= (((~clth[39]) & clth[38]) | (((~clth[39]) & (~clth[37])) & clth[36]))
    b4_cnth_1_1 <= ((((~clth[39]) & (~clth[38])) & clth[37]) | (((~clth[39]) & (~clth[38])) & clth[36]))
    b4_cnth <= cat(b4_cnth_1_1, b4_cnth_0_0)
    b4_cntl_0_0 <= (((~clth[35]) & clth[34]) | (((~clth[35]) & (~clth[33])) & clth[32]))
    b4_cntl_1_1 <= ((((~clth[35]) & (~clth[34])) & clth[33]) | (((~clth[35]) & (~clth[34])) & clth[32]))
    b4_cntl <= cat(b4_cntl_1_1, b4_cntl_0_0)
    b4_cnt_0_0 <= ((b4_zeroh_ & b4_cnth_0_0) | ((~b4_zeroh_) & b4_cntl_0_0))
    b4_cnt_1_1 <= ((b4_zeroh_ & b4_cnth_1_1) | ((~b4_zeroh_) & b4_cntl_1_1))
    b4_cnt_2_2 <= ((~b4_zeroh_) & b4_zerol_)
    b4_cnt <= cat(b4_cnt_2_2, b4_cnt_1_1, b4_cnt_0_0)
    b5_cnth_0_0 <= (((~clth[47]) & clth[46]) | (((~clth[47]) & (~clth[45])) & clth[44]))
    b5_cnth_1_1 <= ((((~clth[47]) & (~clth[46])) & clth[45]) | (((~clth[47]) & (~clth[46])) & clth[44]))
    b5_cnth <= cat(b5_cnth_1_1, b5_cnth_0_0)
    b5_cntl_0_0 <= (((~clth[43]) & clth[42]) | (((~clth[43]) & (~clth[41])) & clth[40]))
    b5_cntl_1_1 <= ((((~clth[43]) & (~clth[42])) & clth[41]) | (((~clth[43]) & (~clth[42])) & clth[40]))
    b5_cntl <= cat(b5_cntl_1_1, b5_cntl_0_0)
    b5_cnt_0_0 <= ((b5_zeroh_ & b5_cnth_0_0) | ((~b5_zeroh_) & b5_cntl_0_0))
    b5_cnt_1_1 <= ((b5_zeroh_ & b5_cnth_1_1) | ((~b5_zeroh_) & b5_cntl_1_1))
    b5_cnt_2_2 <= ((~b5_zeroh_) & b5_zerol_)
    b5_cnt <= cat(b5_cnt_2_2, b5_cnt_1_1, b5_cnt_0_0)
    b6_cnth_0_0 <= (((~clth[55]) & clth[54]) | (((~clth[55]) & (~clth[53])) & clth[52]))
    b6_cnth_1_1 <= ((((~clth[55]) & (~clth[54])) & clth[53]) | (((~clth[55]) & (~clth[54])) & clth[52]))
    b6_cnth <= cat(b6_cnth_1_1, b6_cnth_0_0)
    b6_cntl_0_0 <= (((~clth[51]) & clth[50]) | (((~clth[51]) & (~clth[49])) & clth[48]))
    b6_cntl_1_1 <= ((((~clth[51]) & (~clth[50])) & clth[49]) | (((~clth[51]) & (~clth[50])) & clth[48]))
    b6_cntl <= cat(b6_cntl_1_1, b6_cntl_0_0)
    b6_cnt_0_0 <= ((b6_zeroh_ & b6_cnth_0_0) | ((~b6_zeroh_) & b6_cntl_0_0))
    b6_cnt_1_1 <= ((b6_zeroh_ & b6_cnth_1_1) | ((~b6_zeroh_) & b6_cntl_1_1))
    b6_cnt_2_2 <= ((~b6_zeroh_) & b6_zerol_)
    b6_cnt <= cat(b6_cnt_2_2, b6_cnt_1_1, b6_cnt_0_0)
    b7_cnth_0_0 <= (((~clth[63]) & clth[62]) | (((~clth[63]) & (~clth[61])) & clth[60]))
    b7_cnth_1_1 <= ((((~clth[63]) & (~clth[62])) & clth[61]) | (((~clth[63]) & (~clth[62])) & clth[60]))
    b7_cnth <= cat(b7_cnth_1_1, b7_cnth_0_0)
    b7_cntl_0_0 <= (((~clth[59]) & clth[58]) | (((~clth[59]) & (~clth[57])) & clth[56]))
    b7_cntl_1_1 <= ((((~clth[59]) & (~clth[58])) & clth[57]) | (((~clth[59]) & (~clth[58])) & clth[56]))
    b7_cntl <= cat(b7_cntl_1_1, b7_cntl_0_0)
    b7_cnt_0_0 <= ((b7_zeroh_ & b7_cnth_0_0) | ((~b7_zeroh_) & b7_cntl_0_0))
    b7_cnt_1_1 <= ((b7_zeroh_ & b7_cnth_1_1) | ((~b7_zeroh_) & b7_cntl_1_1))
    b7_cnt_2_2 <= ((~b7_zeroh_) & b7_zerol_)
    b7_cnt <= cat(b7_cnt_2_2, b7_cnt_1_1, b7_cnt_0_0)
    cntl0_5_0 <= ((cntl0_selh.replicate(6) & cat(lit(0, width: 1), cntl0h)) | ((~cntl0_selh).replicate(6) & cat(lit(1, width: 1), cntl0l)))
    cntl0_6_6 <= (~(cntl0_selh | cntl0_sell))
    cntl0 <= cat(cntl0_6_6, cntl0_5_0)
    b7_cnt1h_0_0 <= ((clth[62] & (~clth[61])) | ((clth[62] & clth[60]) & (~clth[59])))
    b7_cnt1h_1_1 <= (((clth[62] & clth[61]) & (~clth[60])) | ((clth[62] & clth[61]) & (~clth[59])))
    b7_cnt1h <= cat(b7_cnt1h_1_1, b7_cnt1h_0_0)
    b7_cnt1l_0_0 <= ((clth[58] & (~clth[57])) | ((clth[58] & clth[56]) & (~clth[55])))
    b7_cnt1l_1_1 <= (((clth[58] & clth[57]) & (~clth[56])) | ((clth[58] & clth[57]) & (~clth[55])))
    b7_cnt1l <= cat(b7_cnt1l_1_1, b7_cnt1l_0_0)
    b7_cnt1_0_0 <= ((b7_nand_74 & b7_cnt1h_0_0) | ((~b7_nand_74) & b7_cnt1l_0_0))
    b7_cnt1_1_1 <= ((b7_nand_74 & b7_cnt1h_1_1) | ((~b7_nand_74) & b7_cnt1l_1_1))
    b7_cnt1_2_2 <= ((~b7_nand_74) & b7_nand_30)
    b7_cnt1 <= cat(b7_cnt1_2_2, b7_cnt1_1_1, b7_cnt1_0_0)
    b6_cnt1h_0_0 <= ((clth[54] & (~clth[53])) | ((clth[54] & clth[52]) & (~clth[51])))
    b6_cnt1h_1_1 <= (((clth[54] & clth[53]) & (~clth[52])) | ((clth[54] & clth[53]) & (~clth[51])))
    b6_cnt1h <= cat(b6_cnt1h_1_1, b6_cnt1h_0_0)
    b6_cnt1l_0_0 <= ((clth[50] & (~clth[49])) | ((clth[50] & clth[48]) & (~clth[47])))
    b6_cnt1l_1_1 <= (((clth[50] & clth[49]) & (~clth[48])) | ((clth[50] & clth[49]) & (~clth[47])))
    b6_cnt1l <= cat(b6_cnt1l_1_1, b6_cnt1l_0_0)
    b6_cnt1_0_0 <= ((b6_nand_74 & b6_cnt1h_0_0) | ((~b6_nand_74) & b6_cnt1l_0_0))
    b6_cnt1_1_1 <= ((b6_nand_74 & b6_cnt1h_1_1) | ((~b6_nand_74) & b6_cnt1l_1_1))
    b6_cnt1_2_2 <= ((~b6_nand_74) & b6_nand_30)
    b6_cnt1 <= cat(b6_cnt1_2_2, b6_cnt1_1_1, b6_cnt1_0_0)
    b5_cnt1h_0_0 <= ((clth[46] & (~clth[45])) | ((clth[46] & clth[44]) & (~clth[43])))
    b5_cnt1h_1_1 <= (((clth[46] & clth[45]) & (~clth[44])) | ((clth[46] & clth[45]) & (~clth[43])))
    b5_cnt1h <= cat(b5_cnt1h_1_1, b5_cnt1h_0_0)
    b5_cnt1l_0_0 <= ((clth[42] & (~clth[41])) | ((clth[42] & clth[40]) & (~clth[39])))
    b5_cnt1l_1_1 <= (((clth[42] & clth[41]) & (~clth[40])) | ((clth[42] & clth[41]) & (~clth[39])))
    b5_cnt1l <= cat(b5_cnt1l_1_1, b5_cnt1l_0_0)
    b5_cnt1_0_0 <= ((b5_nand_74 & b5_cnt1h_0_0) | ((~b5_nand_74) & b5_cnt1l_0_0))
    b5_cnt1_1_1 <= ((b5_nand_74 & b5_cnt1h_1_1) | ((~b5_nand_74) & b5_cnt1l_1_1))
    b5_cnt1_2_2 <= ((~b5_nand_74) & b5_nand_30)
    b5_cnt1 <= cat(b5_cnt1_2_2, b5_cnt1_1_1, b5_cnt1_0_0)
    b4_cnt1h_0_0 <= ((clth[38] & (~clth[37])) | ((clth[38] & clth[36]) & (~clth[35])))
    b4_cnt1h_1_1 <= (((clth[38] & clth[37]) & (~clth[36])) | ((clth[38] & clth[37]) & (~clth[35])))
    b4_cnt1h <= cat(b4_cnt1h_1_1, b4_cnt1h_0_0)
    b4_cnt1l_0_0 <= ((clth[34] & (~clth[33])) | ((clth[34] & clth[32]) & (~clth[31])))
    b4_cnt1l_1_1 <= (((clth[34] & clth[33]) & (~clth[32])) | ((clth[34] & clth[33]) & (~clth[31])))
    b4_cnt1l <= cat(b4_cnt1l_1_1, b4_cnt1l_0_0)
    b4_cnt1_0_0 <= ((b4_nand_74 & b4_cnt1h_0_0) | ((~b4_nand_74) & b4_cnt1l_0_0))
    b4_cnt1_1_1 <= ((b4_nand_74 & b4_cnt1h_1_1) | ((~b4_nand_74) & b4_cnt1l_1_1))
    b4_cnt1_2_2 <= ((~b4_nand_74) & b4_nand_30)
    b4_cnt1 <= cat(b4_cnt1_2_2, b4_cnt1_1_1, b4_cnt1_0_0)
    b3_cnt1h_0_0 <= ((clth[30] & (~clth[29])) | ((clth[30] & clth[28]) & (~clth[27])))
    b3_cnt1h_1_1 <= (((clth[30] & clth[29]) & (~clth[28])) | ((clth[30] & clth[29]) & (~clth[27])))
    b3_cnt1h <= cat(b3_cnt1h_1_1, b3_cnt1h_0_0)
    b3_cnt1l_0_0 <= ((clth[26] & (~clth[25])) | ((clth[26] & clth[24]) & (~clth[23])))
    b3_cnt1l_1_1 <= (((clth[26] & clth[25]) & (~clth[24])) | ((clth[26] & clth[25]) & (~clth[23])))
    b3_cnt1l <= cat(b3_cnt1l_1_1, b3_cnt1l_0_0)
    b3_cnt1_0_0 <= ((b3_nand_74 & b3_cnt1h_0_0) | ((~b3_nand_74) & b3_cnt1l_0_0))
    b3_cnt1_1_1 <= ((b3_nand_74 & b3_cnt1h_1_1) | ((~b3_nand_74) & b3_cnt1l_1_1))
    b3_cnt1_2_2 <= ((~b3_nand_74) & b3_nand_30)
    b3_cnt1 <= cat(b3_cnt1_2_2, b3_cnt1_1_1, b3_cnt1_0_0)
    b2_cnt1h_0_0 <= ((clth[22] & (~clth[21])) | ((clth[22] & clth[20]) & (~clth[19])))
    b2_cnt1h_1_1 <= (((clth[22] & clth[21]) & (~clth[20])) | ((clth[22] & clth[21]) & (~clth[19])))
    b2_cnt1h <= cat(b2_cnt1h_1_1, b2_cnt1h_0_0)
    b2_cnt1l_0_0 <= ((clth[18] & (~clth[17])) | ((clth[18] & clth[16]) & (~clth[15])))
    b2_cnt1l_1_1 <= (((clth[18] & clth[17]) & (~clth[16])) | ((clth[18] & clth[17]) & (~clth[15])))
    b2_cnt1l <= cat(b2_cnt1l_1_1, b2_cnt1l_0_0)
    b2_cnt1_0_0 <= ((b2_nand_74 & b2_cnt1h_0_0) | ((~b2_nand_74) & b2_cnt1l_0_0))
    b2_cnt1_1_1 <= ((b2_nand_74 & b2_cnt1h_1_1) | ((~b2_nand_74) & b2_cnt1l_1_1))
    b2_cnt1_2_2 <= ((~b2_nand_74) & b2_nand_30)
    b2_cnt1 <= cat(b2_cnt1_2_2, b2_cnt1_1_1, b2_cnt1_0_0)
    b1_cnt1h_0_0 <= ((clth[14] & (~clth[13])) | ((clth[14] & clth[12]) & (~clth[11])))
    b1_cnt1h_1_1 <= (((clth[14] & clth[13]) & (~clth[12])) | ((clth[14] & clth[13]) & (~clth[11])))
    b1_cnt1h <= cat(b1_cnt1h_1_1, b1_cnt1h_0_0)
    b1_cnt1l_0_0 <= ((clth[10] & (~clth[9])) | ((clth[10] & clth[8]) & (~clth[7])))
    b1_cnt1l_1_1 <= (((clth[10] & clth[9]) & (~clth[8])) | ((clth[10] & clth[9]) & (~clth[7])))
    b1_cnt1l <= cat(b1_cnt1l_1_1, b1_cnt1l_0_0)
    b1_cnt1_0_0 <= ((b1_nand_74 & b1_cnt1h_0_0) | ((~b1_nand_74) & b1_cnt1l_0_0))
    b1_cnt1_1_1 <= ((b1_nand_74 & b1_cnt1h_1_1) | ((~b1_nand_74) & b1_cnt1l_1_1))
    b1_cnt1_2_2 <= ((~b1_nand_74) & b1_nand_30)
    b1_cnt1 <= cat(b1_cnt1_2_2, b1_cnt1_1_1, b1_cnt1_0_0)
    b0_cnt1h_0_0 <= ((clth[6] & (~clth[5])) | ((clth[6] & clth[4]) & (~clth[3])))
    b0_cnt1h_1_1 <= (((clth[6] & clth[5]) & (~clth[4])) | ((clth[6] & clth[5]) & (~clth[3])))
    b0_cnt1h <= cat(b0_cnt1h_1_1, b0_cnt1h_0_0)
    b0_cnt1l_0_0 <= ((clth[2] & (~clth[1])) | (clth[2] & clth[0]))
    b0_cnt1l_1_1 <= (clth[2] & clth[1])
    b0_cnt1l <= cat(b0_cnt1l_1_1, b0_cnt1l_0_0)
    b0_cnt1_0_0 <= ((b0_nand_74 & b0_cnt1h_0_0) | ((~b0_nand_74) & b0_cnt1l_0_0))
    b0_cnt1_1_1 <= ((b0_nand_74 & b0_cnt1h_1_1) | ((~b0_nand_74) & b0_cnt1l_1_1))
    b0_cnt1_2_2 <= (~b0_nand_74)
    b0_cnt1 <= cat(b0_cnt1_2_2, b0_cnt1_1_1, b0_cnt1_0_0)
    fdc_flt_round_0_0 <= ((~control_lth[2]) & control_lth[1])
    fdc_flt_round_1_1 <= ((~control_lth[2]) & (~control_lth[1]))
    fdc_flt_round <= cat(fdc_flt_round_1_1, fdc_flt_round_0_0)
    pr00_0_0 <= (fdq00_sum[0] | fdq00_carry[0])
    pr00_3_1 <= (fdq00_sum[3..1] + fdq00_carry[3..1]).resize(3)
    pr00 <= cat(pr00_3_1, pr00_0_0)
    _fdc_qsel00_0_0_33 = ((fdq00_sum[3..1] + fdq00_carry[3..1]).resize(3)[2] & (~(fdq00_sum[3..1] + fdq00_carry[3..1]).resize(3)[1]))
    _fdc_qsel00_0_0_34 = ((fdq00_sum[3..1] + fdq00_carry[3..1]).resize(3)[2] & (~(fdq00_sum[3..1] + fdq00_carry[3..1]).resize(3)[0]))
    fdc_qsel00_0_0 <= ((_fdc_qsel00_0_0_33 | _fdc_qsel00_0_0_34) | ((fdq00_sum[3..1] + fdq00_carry[3..1]).resize(3)[2] & (~pr00_0_0)))
    _fdc_qsel00_1_1_35 = ((fdq00_sum[3..1] + fdq00_carry[3..1]).resize(3)[2] & (fdq00_sum[3..1] + fdq00_carry[3..1]).resize(3)[1])
    _fdc_qsel00_1_1_36 = ((~(fdq00_sum[3..1] + fdq00_carry[3..1]).resize(3)[2]) & (~(fdq00_sum[3..1] + fdq00_carry[3..1]).resize(3)[1]))
    fdc_qsel00_1_1 <= (((_fdc_qsel00_1_1_35 & (fdq00_sum[3..1] + fdq00_carry[3..1]).resize(3)[0]) & pr00_0_0) | ((_fdc_qsel00_1_1_36 & (~(fdq00_sum[3..1] + fdq00_carry[3..1]).resize(3)[0])) & (~pr00_0_0)))
    _fdc_qsel00_2_2_37 = ((~(fdq00_sum[3..1] + fdq00_carry[3..1]).resize(3)[2]) & (fdq00_sum[3..1] + fdq00_carry[3..1]).resize(3)[1])
    _fdc_qsel00_2_2_38 = ((~(fdq00_sum[3..1] + fdq00_carry[3..1]).resize(3)[2]) & (fdq00_sum[3..1] + fdq00_carry[3..1]).resize(3)[0])
    fdc_qsel00_2_2 <= ((_fdc_qsel00_2_2_37 | _fdc_qsel00_2_2_38) | ((~(fdq00_sum[3..1] + fdq00_carry[3..1]).resize(3)[2]) & pr00_0_0))
    fdc_qsel00 <= cat(fdc_qsel00_2_2, fdc_qsel00_1_1, fdc_qsel00_0_0)
    pr1p_0_0 <= (fdd_fdq1p_sum[0] | fdd_fdq1p_carry[0])
    pr1p_3_1 <= (fdd_fdq1p_sum[3..1] + fdd_fdq1p_carry[3..1]).resize(3)
    pr1p <= cat(pr1p_3_1, pr1p_0_0)
    _qsel1p_0_0_39 = ((fdd_fdq1p_sum[3..1] + fdd_fdq1p_carry[3..1]).resize(3)[2] & (~(fdd_fdq1p_sum[3..1] + fdd_fdq1p_carry[3..1]).resize(3)[1]))
    _qsel1p_0_0_40 = ((fdd_fdq1p_sum[3..1] + fdd_fdq1p_carry[3..1]).resize(3)[2] & (~(fdd_fdq1p_sum[3..1] + fdd_fdq1p_carry[3..1]).resize(3)[0]))
    qsel1p_0_0 <= ((_qsel1p_0_0_39 | _qsel1p_0_0_40) | ((fdd_fdq1p_sum[3..1] + fdd_fdq1p_carry[3..1]).resize(3)[2] & (~pr1p_0_0)))
    _qsel1p_1_1_41 = ((fdd_fdq1p_sum[3..1] + fdd_fdq1p_carry[3..1]).resize(3)[2] & (fdd_fdq1p_sum[3..1] + fdd_fdq1p_carry[3..1]).resize(3)[1])
    _qsel1p_1_1_42 = ((~(fdd_fdq1p_sum[3..1] + fdd_fdq1p_carry[3..1]).resize(3)[2]) & (~(fdd_fdq1p_sum[3..1] + fdd_fdq1p_carry[3..1]).resize(3)[1]))
    _qsel1p_1_1_43 = ((_qsel1p_1_1_42 & (~(fdd_fdq1p_sum[3..1] + fdd_fdq1p_carry[3..1]).resize(3)[0])) & (~pr1p_0_0))
    qsel1p_1_1 <= (((_qsel1p_1_1_41 & (fdd_fdq1p_sum[3..1] + fdd_fdq1p_carry[3..1]).resize(3)[0]) & pr1p_0_0) | _qsel1p_1_1_43)
    _qsel1p_2_2_44 = ((~(fdd_fdq1p_sum[3..1] + fdd_fdq1p_carry[3..1]).resize(3)[2]) & (fdd_fdq1p_sum[3..1] + fdd_fdq1p_carry[3..1]).resize(3)[1])
    _qsel1p_2_2_45 = ((~(fdd_fdq1p_sum[3..1] + fdd_fdq1p_carry[3..1]).resize(3)[2]) & (fdd_fdq1p_sum[3..1] + fdd_fdq1p_carry[3..1]).resize(3)[0])
    qsel1p_2_2 <= ((_qsel1p_2_2_44 | _qsel1p_2_2_45) | ((~(fdd_fdq1p_sum[3..1] + fdd_fdq1p_carry[3..1]).resize(3)[2]) & pr1p_0_0))
    qsel1p <= cat(qsel1p_2_2, qsel1p_1_1, qsel1p_0_0)
    pr10_0_0 <= (fdq10_sum[0] | fdq10_carry[0])
    pr10_3_1 <= (fdq10_sum[3..1] + fdq10_carry[3..1]).resize(3)
    pr10 <= cat(pr10_3_1, pr10_0_0)
    _qsel10_0_0_46 = ((fdq10_sum[3..1] + fdq10_carry[3..1]).resize(3)[2] & (~(fdq10_sum[3..1] + fdq10_carry[3..1]).resize(3)[1]))
    _qsel10_0_0_47 = ((fdq10_sum[3..1] + fdq10_carry[3..1]).resize(3)[2] & (~(fdq10_sum[3..1] + fdq10_carry[3..1]).resize(3)[0]))
    qsel10_0_0 <= ((_qsel10_0_0_46 | _qsel10_0_0_47) | ((fdq10_sum[3..1] + fdq10_carry[3..1]).resize(3)[2] & (~pr10_0_0)))
    _qsel10_1_1_48 = ((fdq10_sum[3..1] + fdq10_carry[3..1]).resize(3)[2] & (fdq10_sum[3..1] + fdq10_carry[3..1]).resize(3)[1])
    _qsel10_1_1_49 = ((~(fdq10_sum[3..1] + fdq10_carry[3..1]).resize(3)[2]) & (~(fdq10_sum[3..1] + fdq10_carry[3..1]).resize(3)[1]))
    qsel10_1_1 <= (((_qsel10_1_1_48 & (fdq10_sum[3..1] + fdq10_carry[3..1]).resize(3)[0]) & pr10_0_0) | ((_qsel10_1_1_49 & (~(fdq10_sum[3..1] + fdq10_carry[3..1]).resize(3)[0])) & (~pr10_0_0)))
    _qsel10_2_2_50 = ((~(fdq10_sum[3..1] + fdq10_carry[3..1]).resize(3)[2]) & (fdq10_sum[3..1] + fdq10_carry[3..1]).resize(3)[1])
    _qsel10_2_2_51 = ((~(fdq10_sum[3..1] + fdq10_carry[3..1]).resize(3)[2]) & (fdq10_sum[3..1] + fdq10_carry[3..1]).resize(3)[0])
    qsel10_2_2 <= ((_qsel10_2_2_50 | _qsel10_2_2_51) | ((~(fdq10_sum[3..1] + fdq10_carry[3..1]).resize(3)[2]) & pr10_0_0))
    qsel10 <= cat(qsel10_2_2, qsel10_1_1, qsel10_0_0)
    pr1n_0_0 <= (fdd_fdq1n_sum[0] | fdd_fdq1n_carry[0])
    pr1n_3_1 <= (fdd_fdq1n_sum[3..1] + fdd_fdq1n_carry[3..1]).resize(3)
    pr1n <= cat(pr1n_3_1, pr1n_0_0)
    _qsel1n_0_0_52 = ((fdd_fdq1n_sum[3..1] + fdd_fdq1n_carry[3..1]).resize(3)[2] & (~(fdd_fdq1n_sum[3..1] + fdd_fdq1n_carry[3..1]).resize(3)[1]))
    _qsel1n_0_0_53 = ((fdd_fdq1n_sum[3..1] + fdd_fdq1n_carry[3..1]).resize(3)[2] & (~(fdd_fdq1n_sum[3..1] + fdd_fdq1n_carry[3..1]).resize(3)[0]))
    qsel1n_0_0 <= ((_qsel1n_0_0_52 | _qsel1n_0_0_53) | ((fdd_fdq1n_sum[3..1] + fdd_fdq1n_carry[3..1]).resize(3)[2] & (~pr1n_0_0)))
    _qsel1n_1_1_54 = ((fdd_fdq1n_sum[3..1] + fdd_fdq1n_carry[3..1]).resize(3)[2] & (fdd_fdq1n_sum[3..1] + fdd_fdq1n_carry[3..1]).resize(3)[1])
    _qsel1n_1_1_55 = ((~(fdd_fdq1n_sum[3..1] + fdd_fdq1n_carry[3..1]).resize(3)[2]) & (~(fdd_fdq1n_sum[3..1] + fdd_fdq1n_carry[3..1]).resize(3)[1]))
    _qsel1n_1_1_56 = ((_qsel1n_1_1_55 & (~(fdd_fdq1n_sum[3..1] + fdd_fdq1n_carry[3..1]).resize(3)[0])) & (~pr1n_0_0))
    qsel1n_1_1 <= (((_qsel1n_1_1_54 & (fdd_fdq1n_sum[3..1] + fdd_fdq1n_carry[3..1]).resize(3)[0]) & pr1n_0_0) | _qsel1n_1_1_56)
    _qsel1n_2_2_57 = ((~(fdd_fdq1n_sum[3..1] + fdd_fdq1n_carry[3..1]).resize(3)[2]) & (fdd_fdq1n_sum[3..1] + fdd_fdq1n_carry[3..1]).resize(3)[1])
    _qsel1n_2_2_58 = ((~(fdd_fdq1n_sum[3..1] + fdd_fdq1n_carry[3..1]).resize(3)[2]) & (fdd_fdq1n_sum[3..1] + fdd_fdq1n_carry[3..1]).resize(3)[0])
    qsel1n_2_2 <= ((_qsel1n_2_2_57 | _qsel1n_2_2_58) | ((~(fdd_fdq1n_sum[3..1] + fdd_fdq1n_carry[3..1]).resize(3)[2]) & pr1n_0_0))
    qsel1n <= cat(qsel1n_2_2, qsel1n_1_1, qsel1n_0_0)
    fdc_q_in_0_0 <= ((fdc_qsel1[0] & fdc_bsign_lth) | (fdc_qsel1[2] & fdc_bsign_lth_))
    fdc_q_in_1_1 <= ((((~engine_start) & fdc_qsel00_0_0) & fdc_bsign_lth) | (((~engine_start) & fdc_qsel00_2_2) & fdc_bsign_lth_))
    fdc_q_in <= cat(fdc_q_in_1_1, fdc_q_in_0_0)
    fdc_qm1_in_0_0 <= ((fdc_qsel1[0] & fdc_bsign_lth_) | (fdc_qsel1[2] & fdc_bsign_lth))
    fdc_qm1_in_1_1 <= ((((~engine_start) & fdc_qsel00_0_0) & fdc_bsign_lth_) | (((~engine_start) & fdc_qsel00_2_2) & fdc_bsign_lth))
    fdc_qm1_in <= cat(fdc_qm1_in_1_1, fdc_qm1_in_0_0)
  end
end
