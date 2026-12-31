# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: exu.v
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

# design/sys/iop/spc/exu/rtl/exu.v:35 (fixed configuration)
class Exu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "exu"
  end

  input :l2clk
  input :scan_in
  input :wmr_scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :spc_aclk_wmr
  input :tcu_scan_en
  input :tcu_array_wr_inhibit
  input :tcu_se_scancollar_in
  input :tcu_dectest
  input :tcu_muxtest
  input :in_rngl_cdbus, width: 65
  input :dec_tid_p, width: 2
  input :dec_inst_rs1_vld_p
  input :dec_inst_rs2_vld_p
  input :dec_inst_rs3_vld_p
  input :dec_inst_rs1_p, width: 5
  input :dec_inst_rs2_p, width: 5
  input :dec_inst_rs3_p, width: 5
  input :dec_exu_clken
  input :dec_inst_rd_d, width: 5
  input :dec_inst_d, width: 32
  input :dec_decode_d
  input :dec_thread_group
  input :tlu_pc_d, width: 46
  input :dec_valid_e
  input :tlu_itlb_bypass_e
  input :dec_flush_m
  input :dec_flush_b
  input :fgu_exu_icc_fx5, width: 4
  input :fgu_exu_xcc_fx5, width: 2
  input :fgu_exu_cc_vld_fx5
  input :fgu_exu_result_fx5, width: 64
  input :fgu_result_tid_fx5, width: 2
  input :fgu_irf_w_addr_fx5, width: 5
  input :fgu_exu_w_vld_fx5
  input :lsu_exu_ld_data_b, width: 64
  input :lsu_exu_ld_b
  input :lsu_exu_rd_m, width: 5
  input :lsu_exu_tid_m, width: 3
  input :lsu_exu_ld_vld_w
  input :tlu_flush_exu_b
  input :tlu_ccr, width: 8
  input :tlu_cwp, width: 3
  input :tlu_ccr_cwp_valid
  input :tlu_ccr_cwp_tid, width: 2
  input :tlu_pstate_am, width: 4
  input :tlu_gl_thr0, width: 2
  input :tlu_gl_thr1, width: 2
  input :tlu_gl_thr2, width: 2
  input :tlu_gl_thr3, width: 2
  input :tlu_cerer_irf
  input :tlu_ceter_pscce, width: 4
  input :lsu_asi_error_inject_b31
  input :lsu_asi_error_inject_b25
  input :lsu_asi_error_inject, width: 8
  input :lsu_exu_pmen
  input :lsu_asi_clken
  input :spc_core_running_status, width: 4
  input :mbi_run
  input :mbi_addr, width: 10
  input :mbi_write_data_p1, width: 8
  input :mbi_irf_read_en
  input :mbi_irf_write_en
  input :mbi_irf_save_en
  input :mbi_irf_restore_en
  input :fgu_fld_fcc_fx3, width: 8
  input :lsu_fgu_fld_tid_b, width: 3
  input :fgu_fld_fcc_vld_fx3, width: 2
  input :lsu_fgu_fld_vld_w
  input :fgu_cmp_fcc_fx3, width: 2
  input :fgu_cmp_fcc_tid_fx2, width: 3
  input :fgu_cmp_fcc_vld_fx3, width: 4
  input :dec_pick_d, width: 4
  output :exu_rngl_cdbus, width: 65
  output :exu_oddwin_b, width: 4
  output :exu_address_e, width: 48
  output :exu_mdp_mux_sel_e, width: 6
  output :exu_ms_icc_e
  output :exu_rs1_data_e, width: 64
  output :exu_rs2_data_e, width: 64
  output :exu_store_data_e, width: 64
  output :exu_y_data_e, width: 32
  output :exu_ecc_m
  output :exu_ecc_winop_flush_m
  output :exu_gsr_data_m, width: 32
  output :exu_gsr_vld_m, width: 2
  output :exu_lsu_va_error_m
  output :exu_ibp_m
  output :exu_ecc_addr_m, width: 5
  output :exu_ecc_check_m, width: 8
  output :exu_cecc_m
  output :exu_uecc_m
  output :exu_misalign_m
  output :exu_oor_va_m
  output :exu_tcc_m
  output :exu_tof_m
  output :exu_trap_number_b, width: 8
  output :exu_spill_b
  output :exu_fill_m
  output :exu_normal_b
  output :exu_cleanwin_b
  output :exu_wstate_b, width: 3
  output :exu_ccr0, width: 8
  output :exu_ccr1, width: 8
  output :exu_ccr2, width: 8
  output :exu_ccr3, width: 8
  output :exu_cwp_thr0, width: 3
  output :exu_cwp_thr1, width: 3
  output :exu_cwp_thr2, width: 3
  output :exu_cwp_thr3, width: 3
  output :exu_window_block_m
  output :exu_tlu_window_block
  output :exu_test_valid
  output :exu_test_tid, width: 2
  output :exu_test_addr, width: 5
  output :exu_mbi_irf_fail_, width: 2
  output :exu_br_taken_e
  output :exu_br_taken_e1
  output :exu_cmov_true_m
  output :scan_out
  output :wmr_scan_out

  wire :edp_scanin
  wire :edp_scanout
  wire :ect_wmr_scanin
  wire :ect_wmr_scanout
  wire :ect_scanin
  wire :ect_scanout
  wire :edp_rng_in_ff, width: 65
  wire :ecc_scanin
  wire :ecc_scanout
  wire :rml_wmr_scanin
  wire :rml_wmr_scanout
  wire :rml_scanin
  wire :rml_scanout
  wire :irf_scanin
  wire :irf_scanout
  wire :ect_tg_clken
  wire :ect_valid_lth_w
  wire :ect_tid_lth_w, width: 2
  wire :ect_rd_lth_w, width: 5
  wire :ecc_w_synd_w, width: 8
  wire :edp_rd_ff_w, width: 64
  wire :ect_valid_in_w2
  wire :ect_tid_lth_w2, width: 2
  wire :ect_rd_lth_w2, width: 5
  wire :ecc_w2_synd_w2, width: 8
  wire :edp_rd_ff_w2, width: 64
  wire :rml_irf_cwpswap_tid_m, width: 2
  wire :rml_irf_old_lo_cwp_m, width: 3
  wire :rml_irf_old_e_cwp_m, width: 2
  wire :rml_irf_save_even_m
  wire :rml_irf_save_odd_m
  wire :rml_irf_save_local_m
  wire :rml_irf_cwpswap_tid_b, width: 2
  wire :rml_irf_new_lo_cwp_b, width: 3
  wire :rml_irf_new_e_cwp_b, width: 2
  wire :rml_irf_restore_even_b
  wire :rml_irf_restore_odd_b
  wire :rml_irf_restore_local_b
  wire :rml_irf_save_global
  wire :rml_irf_global_tid, width: 2
  wire :rml_irf_old_agp, width: 2
  wire :rml_irf_restore_global
  wire :rml_irf_global_tid_ff, width: 2
  wire :rml_irf_new_agp_ff, width: 2
  wire :irf_rs1_data_d, width: 72
  wire :irf_rs2_data_d, width: 72
  wire :irf_rs3_data_d, width: 72
  wire :rml_rng_data_out, width: 6
  wire :rml_rng_rd_ctl, width: 5
  wire :rml_rng_ack_ctl, width: 2
  wire :rml_rng_ack_cwp_tid, width: 2
  wire :rml_rng_ack_ecc_tid, width: 2
  wire :rml_rng_ack_det_vld
  wire :rml_rng_wt_imask_ctl
  wire :rml_irf_ecc_data, width: 8
  wire :rml_rng_ack_sel_ctl
  wire :rml_rng_y_data, width: 32
  wire :ect_rng_ccr_data, width: 8
  wire :ect_mbist_sel
  wire :ecc_mbist_write_data_p4, width: 8
  wire :ect_rs1_early_sel_d, width: 5
  wire :ect_rs2_early_sel_d, width: 5
  wire :ect_rs3_early_sel_d, width: 5
  wire :ect_rs2_imm_sel_d, width: 8
  wire :ect_rs1_late_sel_d, width: 4
  wire :ect_rs2_late_sel_d, width: 4
  wire :ect_rs3_late_sel_d, width: 4
  wire :ect_logic_sel_d, width: 4
  wire :ect_shift_sel_d, width: 7
  wire :ect_br_taken_z0_e
  wire :ect_br_taken_z1_e
  wire :ect_alignaddress_little_e
  wire :ect_as_clip_e_
  wire :ect_as_cin_e
  wire :ect_array_sel_e, width: 2
  wire :ect_edge_lmask_e, width: 8
  wire :ect_edge_lrmask_e, width: 8
  wire :ect_pstate_am_e
  wire :ect_rm_early_sel_e, width: 6
  wire :ect_rm_late_sel_e, width: 3
  wire :ect_store_mux_sel_e
  wire :ect_ex_emb_clken
  wire :edp_br_flag_e, width: 2
  wire :edp_rcc_data_e, width: 64
  wire :edp_rs3_data_e, width: 64
  wire :edp_rcc_ecc_e, width: 8
  wire :edp_rs2_ecc_e, width: 8
  wire :edp_rs3_ecc_e, width: 8
  wire :edp_add_cout64_e
  wire :edp_add_data_e_b63
  wire :edp_add_zdetect_e_, width: 2
  wire :edp_sub_cout64_e
  wire :edp_sub_data_e_b63
  wire :edp_sub_data_e_b31
  wire :edp_sub_zdetect_e_, width: 2
  wire :edp_logical_data_e_b63
  wire :edp_logical_data_e_b31
  wire :edp_lg_zdetect_e, width: 2
  wire :edp_address_m, width: 17
  wire :edp_rd_ff_m, width: 17
  wire :rml_rng_wt_ccr_ctl
  wire :rml_test_valid_d
  wire :ect_tid_lth_e, width: 2
  wire :ect_rs1_addr_e, width: 5
  wire :ect_rs2_addr_e, width: 5
  wire :ect_rs3_addr_e, width: 5
  wire :ect_rs1_valid_e
  wire :ect_rs2_valid_e
  wire :ect_rs3_valid_e
  wire :ect_two_cycle_m
  wire :ect_yreg_wr_w
  wire :ect_misaligned_error_m
  wire :edp_exu_rngl_cdbus, width: 65
  wire :edp_exu_address_e, width: 48
  wire :edp_exu_gsr_data_m, width: 32
  wire :edp_exu_store_data_e, width: 64
  wire :edp_exu_trap_number_b, width: 8
  wire :edp_exu_mbi_irf_fail_, width: 2
  wire :edp_edp_rng_in_ff, width: 65
  wire :edp_edp_br_flag_e, width: 2
  wire :edp_exu_rs1_data_e, width: 64
  wire :edp_edp_rcc_data_e, width: 64
  wire :edp_exu_rs2_data_e, width: 64
  wire :edp_edp_rs3_data_e, width: 64
  wire :edp_edp_rcc_ecc_e, width: 8
  wire :edp_edp_rs2_ecc_e, width: 8
  wire :edp_edp_rs3_ecc_e, width: 8
  wire :edp_edp_add_zdetect_e_, width: 2
  wire :edp_edp_sub_zdetect_e_, width: 2
  wire :edp_edp_lg_zdetect_e, width: 2
  wire :edp_edp_address_m, width: 17
  wire :edp_edp_rd_ff_m, width: 17
  wire :edp_edp_rd_ff_w, width: 64
  wire :edp_edp_rd_ff_w2, width: 64
  wire :ect_dec_inst_d, width: 27
  wire :ect_mbi_addr, width: 7
  wire :ect_edp_rng_in_ff, width: 8
  wire :ect_edp_rng_in_ff_b56
  wire :ect_edp_rng_in_ff_b57
  wire :ect_edp_add_data_e_b31
  wire :ect_edp_add_data_e_b1
  wire :ect_edp_add_data_e_b0
  wire :ect_exu_mdp_mux_sel_e, width: 6
  wire :ect_exu_gsr_vld_m, width: 2
  wire :ect_exu_ccr0, width: 8
  wire :ect_exu_ccr1, width: 8
  wire :ect_exu_ccr2, width: 8
  wire :ect_exu_ccr3, width: 8
  wire :ect_ect_rs1_early_sel_d, width: 5
  wire :ect_ect_rs2_early_sel_d, width: 5
  wire :ect_ect_rs3_early_sel_d, width: 5
  wire :ect_ect_rs2_imm_sel_d, width: 8
  wire :ect_ect_rs1_late_sel_d, width: 4
  wire :ect_ect_rs2_late_sel_d, width: 4
  wire :ect_ect_rs3_late_sel_d, width: 4
  wire :ect_ect_logic_sel_d, width: 4
  wire :ect_ect_shift_sel_d, width: 7
  wire :ect_ect_array_sel_e, width: 2
  wire :ect_ect_edge_lmask_e, width: 8
  wire :ect_ect_edge_lrmask_e, width: 8
  wire :ect_ect_rm_early_sel_e, width: 6
  wire :ect_ect_rm_late_sel_e, width: 3
  wire :ect_ect_tid_lth_e, width: 2
  wire :ect_ect_rs1_addr_e, width: 5
  wire :ect_ect_rs2_addr_e, width: 5
  wire :ect_ect_rs3_addr_e, width: 5
  wire :ect_ect_rd_lth_w, width: 5
  wire :ect_ect_rd_lth_w2, width: 5
  wire :ect_ect_tid_lth_w, width: 2
  wire :ect_ect_tid_lth_w2, width: 2
  wire :ect_ect_rng_ccr_data, width: 8
  wire :ecc_ecc_w_synd_w, width: 8
  wire :ecc_ecc_w2_synd_w2, width: 8
  wire :ecc_ecc_mbist_write_data_p4, width: 8
  wire :ecc_exu_ecc_check_m, width: 8
  wire :ecc_exu_ecc_addr_m, width: 5
  wire :rml_dec_inst_d, width: 19
  wire :rml_edp_rd_ff_w, width: 32
  wire :rml_exu_y_data_e, width: 32
  wire :rml_exu_wstate_b, width: 3
  wire :rml_exu_cwp_thr0, width: 3
  wire :rml_exu_cwp_thr1, width: 3
  wire :rml_exu_cwp_thr2, width: 3
  wire :rml_exu_cwp_thr3, width: 3
  wire :rml_exu_oddwin_b, width: 4
  wire :rml_exu_test_tid, width: 2
  wire :rml_exu_test_addr, width: 5
  wire :rml_rml_rng_data_out, width: 6
  wire :rml_rml_rng_rd_ctl, width: 5
  wire :rml_rml_rng_ack_ctl, width: 2
  wire :rml_rml_rng_ack_cwp_tid, width: 2
  wire :rml_rml_rng_ack_ecc_tid, width: 2
  wire :rml_rml_irf_ecc_data, width: 8
  wire :rml_rml_rng_y_data, width: 32
  wire :rml_rml_irf_cwpswap_tid_m, width: 2
  wire :rml_rml_irf_old_lo_cwp_m, width: 3
  wire :rml_rml_irf_old_e_cwp_m, width: 2
  wire :rml_rml_irf_cwpswap_tid_b, width: 2
  wire :rml_rml_irf_new_lo_cwp_b, width: 3
  wire :rml_rml_irf_new_e_cwp_b, width: 2
  wire :rml_rml_irf_global_tid, width: 2
  wire :rml_rml_irf_global_tid_ff, width: 2
  wire :rml_rml_irf_old_agp, width: 2
  wire :rml_rml_irf_new_agp_ff, width: 2
  wire :irf_wr_data_p0, width: 72
  wire :irf_wr_data_p1, width: 72
  wire :irf_save_odd_addr, width: 2
  wire :irf_restore_odd_addr, width: 2
  wire :irf_dout_p0, width: 72
  wire :irf_dout_p1, width: 72
  wire :irf_dout_p2, width: 72

  instance :edp, ExuEdpDp
  port :l2clk => [:edp, :l2clk]
  port :edp_scanin => [:edp, :scan_in]
  port :tcu_pce_ov => [:edp, :tcu_pce_ov]
  port :spc_aclk => [:edp, :spc_aclk]
  port :spc_bclk => [:edp, :spc_bclk]
  port :tcu_scan_en => [:edp, :tcu_scan_en]
  port :tcu_dectest => [:edp, :tcu_dectest]
  port :tcu_muxtest => [:edp, :tcu_muxtest]
  port :in_rngl_cdbus => [:edp, :in_rngl_cdbus]
  port :tlu_pc_d => [:edp, :tlu_pc_d]
  port :dec_inst_d => [:edp, :dec_inst_d]
  port :dec_thread_group => [:edp, :dec_thread_group]
  port :dec_exu_clken => [:edp, :dec_exu_clken]
  port :fgu_exu_w_vld_fx5 => [:edp, :fgu_exu_w_vld_fx5]
  port :fgu_exu_result_fx5 => [:edp, :fgu_exu_result_fx5]
  port :irf_rs1_data_d => [:edp, :irf_rs1_data_d]
  port :irf_rs2_data_d => [:edp, :irf_rs2_data_d]
  port :irf_rs3_data_d => [:edp, :irf_rs3_data_d]
  port :lsu_asi_clken => [:edp, :lsu_asi_clken]
  port :lsu_exu_ld_data_b => [:edp, :lsu_exu_ld_data_b]
  port :mbi_write_data_p1 => [:edp, :mbi_write_data_p1]
  port :exu_y_data_e => [:edp, :exu_y_data_e]
  port :rml_rng_data_out => [:edp, :rml_rng_data_out]
  port :rml_rng_rd_ctl => [:edp, :rml_rng_rd_ctl]
  port :rml_rng_ack_ctl => [:edp, :rml_rng_ack_ctl]
  port :rml_rng_ack_cwp_tid => [:edp, :rml_rng_ack_cwp_tid]
  port :rml_rng_ack_ecc_tid => [:edp, :rml_rng_ack_ecc_tid]
  port :rml_rng_ack_det_vld => [:edp, :rml_rng_ack_det_vld]
  port :rml_rng_wt_imask_ctl => [:edp, :rml_rng_wt_imask_ctl]
  port :rml_irf_ecc_data => [:edp, :rml_irf_ecc_data]
  port :rml_rng_ack_sel_ctl => [:edp, :rml_rng_ack_sel_ctl]
  port :rml_rng_y_data => [:edp, :rml_rng_y_data]
  port :ect_rng_ccr_data => [:edp, :ect_rng_ccr_data]
  port :ect_mbist_sel => [:edp, :ect_mbist_sel]
  port :ecc_mbist_write_data_p4 => [:edp, :ecc_mbist_write_data_p4]
  port :ect_rs1_early_sel_d => [:edp, :ect_rs1_early_sel_d]
  port :ect_rs2_early_sel_d => [:edp, :ect_rs2_early_sel_d]
  port :ect_rs3_early_sel_d => [:edp, :ect_rs3_early_sel_d]
  port :ect_rs2_imm_sel_d => [:edp, :ect_rs2_imm_sel_d]
  port :ect_rs1_late_sel_d => [:edp, :ect_rs1_late_sel_d]
  port :ect_rs2_late_sel_d => [:edp, :ect_rs2_late_sel_d]
  port :ect_rs3_late_sel_d => [:edp, :ect_rs3_late_sel_d]
  port :ect_logic_sel_d => [:edp, :ect_logic_sel_d]
  port :ect_shift_sel_d => [:edp, :ect_shift_sel_d]
  port :ect_br_taken_z0_e => [:edp, :ect_br_taken_z0_e]
  port :ect_br_taken_z1_e => [:edp, :ect_br_taken_z1_e]
  port :ect_alignaddress_little_e => [:edp, :ect_alignaddress_little_e]
  port :ect_as_clip_e_ => [:edp, :ect_as_clip_e_]
  port :ect_as_cin_e => [:edp, :ect_as_cin_e]
  port :ect_array_sel_e => [:edp, :ect_array_sel_e]
  port :ect_edge_lmask_e => [:edp, :ect_edge_lmask_e]
  port :ect_edge_lrmask_e => [:edp, :ect_edge_lrmask_e]
  port :ect_pstate_am_e => [:edp, :ect_pstate_am_e]
  port :ect_rm_early_sel_e => [:edp, :ect_rm_early_sel_e]
  port :ect_rm_late_sel_e => [:edp, :ect_rm_late_sel_e]
  port :ect_store_mux_sel_e => [:edp, :ect_store_mux_sel_e]
  port :ect_ex_emb_clken => [:edp, :ect_ex_emb_clken]
  port :ect_tg_clken => [:edp, :ect_tg_clken]
  port [:edp, :exu_rngl_cdbus] => :edp_exu_rngl_cdbus
  port [:edp, :exu_br_taken_e] => :exu_br_taken_e
  port [:edp, :exu_br_taken_e1] => :exu_br_taken_e1
  port [:edp, :exu_address_e] => :edp_exu_address_e
  port [:edp, :exu_gsr_data_m] => :edp_exu_gsr_data_m
  port [:edp, :exu_store_data_e] => :edp_exu_store_data_e
  port [:edp, :exu_ibp_m] => :exu_ibp_m
  port [:edp, :exu_trap_number_b] => :edp_exu_trap_number_b
  port [:edp, :exu_mbi_irf_fail_] => :edp_exu_mbi_irf_fail_
  port [:edp, :edp_rng_in_ff] => :edp_edp_rng_in_ff
  port [:edp, :edp_br_flag_e] => :edp_edp_br_flag_e
  port [:edp, :exu_rs1_data_e] => :edp_exu_rs1_data_e
  port [:edp, :edp_rcc_data_e] => :edp_edp_rcc_data_e
  port [:edp, :exu_rs2_data_e] => :edp_exu_rs2_data_e
  port [:edp, :edp_rs3_data_e] => :edp_edp_rs3_data_e
  port [:edp, :edp_rcc_ecc_e] => :edp_edp_rcc_ecc_e
  port [:edp, :edp_rs2_ecc_e] => :edp_edp_rs2_ecc_e
  port [:edp, :edp_rs3_ecc_e] => :edp_edp_rs3_ecc_e
  port [:edp, :edp_add_cout64_e] => :edp_add_cout64_e
  port [:edp, :edp_add_data_e_b63] => :edp_add_data_e_b63
  port [:edp, :edp_add_zdetect_e_] => :edp_edp_add_zdetect_e_
  port [:edp, :edp_sub_cout64_e] => :edp_sub_cout64_e
  port [:edp, :edp_sub_data_e_b63] => :edp_sub_data_e_b63
  port [:edp, :edp_sub_data_e_b31] => :edp_sub_data_e_b31
  port [:edp, :edp_sub_zdetect_e_] => :edp_edp_sub_zdetect_e_
  port [:edp, :edp_logical_data_e_b63] => :edp_logical_data_e_b63
  port [:edp, :edp_logical_data_e_b31] => :edp_logical_data_e_b31
  port [:edp, :edp_lg_zdetect_e] => :edp_edp_lg_zdetect_e
  port [:edp, :edp_address_m] => :edp_edp_address_m
  port [:edp, :edp_rd_ff_m] => :edp_edp_rd_ff_m
  port [:edp, :edp_rd_ff_w] => :edp_edp_rd_ff_w
  port [:edp, :edp_rd_ff_w2] => :edp_edp_rd_ff_w2
  port [:edp, :scan_out] => :edp_scanout

  instance :ect, ExuEctCtl
  port :l2clk => [:ect, :l2clk]
  port :ect_scanin => [:ect, :scan_in]
  port :ect_wmr_scanin => [:ect, :wmr_scan_in]
  port :tcu_pce_ov => [:ect, :tcu_pce_ov]
  port :spc_aclk => [:ect, :spc_aclk]
  port :spc_bclk => [:ect, :spc_bclk]
  port :spc_aclk_wmr => [:ect, :spc_aclk_wmr]
  port :tcu_scan_en => [:ect, :tcu_scan_en]
  port :dec_tid_p => [:ect, :dec_tid_p]
  port :dec_inst_rs1_vld_p => [:ect, :dec_inst_rs1_vld_p]
  port :dec_inst_rs2_vld_p => [:ect, :dec_inst_rs2_vld_p]
  port :dec_inst_rs3_vld_p => [:ect, :dec_inst_rs3_vld_p]
  port :dec_inst_rs1_p => [:ect, :dec_inst_rs1_p]
  port :dec_inst_rs2_p => [:ect, :dec_inst_rs2_p]
  port :dec_inst_rs3_p => [:ect, :dec_inst_rs3_p]
  port :dec_inst_rd_d => [:ect, :dec_inst_rd_d]
  port :ect_dec_inst_d => [:ect, :dec_inst_d]
  port :dec_decode_d => [:ect, :dec_decode_d]
  port :dec_thread_group => [:ect, :dec_thread_group]
  port :dec_valid_e => [:ect, :dec_valid_e]
  port :tlu_itlb_bypass_e => [:ect, :tlu_itlb_bypass_e]
  port :dec_flush_m => [:ect, :dec_flush_m]
  port :dec_flush_b => [:ect, :dec_flush_b]
  port :fgu_exu_icc_fx5 => [:ect, :fgu_exu_icc_fx5]
  port :fgu_exu_xcc_fx5 => [:ect, :fgu_exu_xcc_fx5]
  port :fgu_exu_cc_vld_fx5 => [:ect, :fgu_exu_cc_vld_fx5]
  port :fgu_result_tid_fx5 => [:ect, :fgu_result_tid_fx5]
  port :fgu_irf_w_addr_fx5 => [:ect, :fgu_irf_w_addr_fx5]
  port :fgu_exu_w_vld_fx5 => [:ect, :fgu_exu_w_vld_fx5]
  port :lsu_exu_ld_b => [:ect, :lsu_exu_ld_b]
  port :lsu_exu_rd_m => [:ect, :lsu_exu_rd_m]
  port :lsu_exu_tid_m => [:ect, :lsu_exu_tid_m]
  port :lsu_exu_ld_vld_w => [:ect, :lsu_exu_ld_vld_w]
  port :tlu_flush_exu_b => [:ect, :tlu_flush_exu_b]
  port :tlu_ccr => [:ect, :tlu_ccr]
  port :tlu_ccr_cwp_valid => [:ect, :tlu_ccr_cwp_valid]
  port :tlu_ccr_cwp_tid => [:ect, :tlu_ccr_cwp_tid]
  port :tlu_pstate_am => [:ect, :tlu_pstate_am]
  port :lsu_exu_pmen => [:ect, :lsu_exu_pmen]
  port :spc_core_running_status => [:ect, :spc_core_running_status]
  port :mbi_run => [:ect, :mbi_run]
  port :ect_mbi_addr => [:ect, :mbi_addr]
  port :mbi_irf_write_en => [:ect, :mbi_irf_write_en]
  port :ect_edp_rng_in_ff => [:ect, :edp_rng_in_ff]
  port :ect_edp_rng_in_ff_b56 => [:ect, :edp_rng_in_ff_b56]
  port :ect_edp_rng_in_ff_b57 => [:ect, :edp_rng_in_ff_b57]
  port :rml_rng_wt_ccr_ctl => [:ect, :rml_rng_wt_ccr_ctl]
  port :edp_br_flag_e => [:ect, :edp_br_flag_e]
  port :exu_rs1_data_e => [:ect, :exu_rs1_data_e]
  port :exu_rs2_data_e => [:ect, :exu_rs2_data_e]
  port :edp_add_cout64_e => [:ect, :edp_add_cout64_e]
  port :edp_add_data_e_b63 => [:ect, :edp_add_data_e_b63]
  port :ect_edp_add_data_e_b31 => [:ect, :edp_add_data_e_b31]
  port :ect_edp_add_data_e_b1 => [:ect, :edp_add_data_e_b1]
  port :ect_edp_add_data_e_b0 => [:ect, :edp_add_data_e_b0]
  port :edp_add_zdetect_e_ => [:ect, :edp_add_zdetect_e_]
  port :edp_sub_cout64_e => [:ect, :edp_sub_cout64_e]
  port :edp_sub_data_e_b63 => [:ect, :edp_sub_data_e_b63]
  port :edp_sub_data_e_b31 => [:ect, :edp_sub_data_e_b31]
  port :edp_sub_zdetect_e_ => [:ect, :edp_sub_zdetect_e_]
  port :edp_logical_data_e_b63 => [:ect, :edp_logical_data_e_b63]
  port :edp_logical_data_e_b31 => [:ect, :edp_logical_data_e_b31]
  port :edp_lg_zdetect_e => [:ect, :edp_lg_zdetect_e]
  port :edp_address_m => [:ect, :edp_address_m]
  port :edp_rd_ff_m => [:ect, :edp_rd_ff_m]
  port :exu_ecc_m => [:ect, :exu_ecc_m]
  port :rml_test_valid_d => [:ect, :rml_test_valid_d]
  port :fgu_fld_fcc_fx3 => [:ect, :fgu_fld_fcc_fx3]
  port :lsu_fgu_fld_tid_b => [:ect, :lsu_fgu_fld_tid_b]
  port :fgu_fld_fcc_vld_fx3 => [:ect, :fgu_fld_fcc_vld_fx3]
  port :lsu_fgu_fld_vld_w => [:ect, :lsu_fgu_fld_vld_w]
  port :fgu_cmp_fcc_fx3 => [:ect, :fgu_cmp_fcc_fx3]
  port :fgu_cmp_fcc_tid_fx2 => [:ect, :fgu_cmp_fcc_tid_fx2]
  port :fgu_cmp_fcc_vld_fx3 => [:ect, :fgu_cmp_fcc_vld_fx3]
  port :dec_pick_d => [:ect, :dec_pick_d]
  port [:ect, :exu_mdp_mux_sel_e] => :ect_exu_mdp_mux_sel_e
  port [:ect, :exu_ms_icc_e] => :exu_ms_icc_e
  port [:ect, :exu_gsr_vld_m] => :ect_exu_gsr_vld_m
  port [:ect, :exu_cmov_true_m] => :exu_cmov_true_m
  port [:ect, :exu_lsu_va_error_m] => :exu_lsu_va_error_m
  port [:ect, :exu_misalign_m] => :exu_misalign_m
  port [:ect, :exu_oor_va_m] => :exu_oor_va_m
  port [:ect, :exu_tcc_m] => :exu_tcc_m
  port [:ect, :exu_tof_m] => :exu_tof_m
  port [:ect, :exu_ccr0] => :ect_exu_ccr0
  port [:ect, :exu_ccr1] => :ect_exu_ccr1
  port [:ect, :exu_ccr2] => :ect_exu_ccr2
  port [:ect, :exu_ccr3] => :ect_exu_ccr3
  port [:ect, :ect_mbist_sel] => :ect_mbist_sel
  port [:ect, :ect_rs1_early_sel_d] => :ect_ect_rs1_early_sel_d
  port [:ect, :ect_rs2_early_sel_d] => :ect_ect_rs2_early_sel_d
  port [:ect, :ect_rs3_early_sel_d] => :ect_ect_rs3_early_sel_d
  port [:ect, :ect_rs2_imm_sel_d] => :ect_ect_rs2_imm_sel_d
  port [:ect, :ect_rs1_late_sel_d] => :ect_ect_rs1_late_sel_d
  port [:ect, :ect_rs2_late_sel_d] => :ect_ect_rs2_late_sel_d
  port [:ect, :ect_rs3_late_sel_d] => :ect_ect_rs3_late_sel_d
  port [:ect, :ect_logic_sel_d] => :ect_ect_logic_sel_d
  port [:ect, :ect_shift_sel_d] => :ect_ect_shift_sel_d
  port [:ect, :ect_br_taken_z0_e] => :ect_br_taken_z0_e
  port [:ect, :ect_br_taken_z1_e] => :ect_br_taken_z1_e
  port [:ect, :ect_alignaddress_little_e] => :ect_alignaddress_little_e
  port [:ect, :ect_as_clip_e_] => :ect_as_clip_e_
  port [:ect, :ect_as_cin_e] => :ect_as_cin_e
  port [:ect, :ect_array_sel_e] => :ect_ect_array_sel_e
  port [:ect, :ect_edge_lmask_e] => :ect_ect_edge_lmask_e
  port [:ect, :ect_edge_lrmask_e] => :ect_ect_edge_lrmask_e
  port [:ect, :ect_pstate_am_e] => :ect_pstate_am_e
  port [:ect, :ect_rm_early_sel_e] => :ect_ect_rm_early_sel_e
  port [:ect, :ect_rm_late_sel_e] => :ect_ect_rm_late_sel_e
  port [:ect, :ect_store_mux_sel_e] => :ect_store_mux_sel_e
  port [:ect, :ect_tid_lth_e] => :ect_ect_tid_lth_e
  port [:ect, :ect_rs1_addr_e] => :ect_ect_rs1_addr_e
  port [:ect, :ect_rs2_addr_e] => :ect_ect_rs2_addr_e
  port [:ect, :ect_rs3_addr_e] => :ect_ect_rs3_addr_e
  port [:ect, :ect_rs1_valid_e] => :ect_rs1_valid_e
  port [:ect, :ect_rs2_valid_e] => :ect_rs2_valid_e
  port [:ect, :ect_rs3_valid_e] => :ect_rs3_valid_e
  port [:ect, :ect_two_cycle_m] => :ect_two_cycle_m
  port [:ect, :ect_rd_lth_w] => :ect_ect_rd_lth_w
  port [:ect, :ect_rd_lth_w2] => :ect_ect_rd_lth_w2
  port [:ect, :ect_tid_lth_w] => :ect_ect_tid_lth_w
  port [:ect, :ect_tid_lth_w2] => :ect_ect_tid_lth_w2
  port [:ect, :ect_valid_lth_w] => :ect_valid_lth_w
  port [:ect, :ect_valid_in_w2] => :ect_valid_in_w2
  port [:ect, :ect_yreg_wr_w] => :ect_yreg_wr_w
  port [:ect, :ect_rng_ccr_data] => :ect_ect_rng_ccr_data
  port [:ect, :ect_misaligned_error_m] => :ect_misaligned_error_m
  port [:ect, :ect_ex_emb_clken] => :ect_ex_emb_clken
  port [:ect, :ect_tg_clken] => :ect_tg_clken
  port [:ect, :scan_out] => :ect_scanout
  port [:ect, :wmr_scan_out] => :ect_wmr_scanout

  instance :ecc, ExuEccCtl
  port :l2clk => [:ecc, :l2clk]
  port :ecc_scanin => [:ecc, :scan_in]
  port :tcu_pce_ov => [:ecc, :tcu_pce_ov]
  port :spc_aclk => [:ecc, :spc_aclk]
  port :spc_bclk => [:ecc, :spc_bclk]
  port :tcu_scan_en => [:ecc, :tcu_scan_en]
  port :ect_mbist_sel => [:ecc, :ect_mbist_sel]
  port :mbi_write_data_p1 => [:ecc, :mbi_write_data_p1]
  port :edp_rd_ff_w => [:ecc, :edp_rd_ff_w]
  port :edp_rd_ff_w2 => [:ecc, :edp_rd_ff_w2]
  port :tlu_cerer_irf => [:ecc, :tlu_cerer_irf]
  port :tlu_ceter_pscce => [:ecc, :tlu_ceter_pscce]
  port :lsu_asi_error_inject_b31 => [:ecc, :lsu_asi_error_inject_b31]
  port :lsu_asi_error_inject_b25 => [:ecc, :lsu_asi_error_inject_b25]
  port :lsu_asi_error_inject => [:ecc, :lsu_asi_error_inject]
  port [:ecc, :ecc_w_synd_w] => :ecc_ecc_w_synd_w
  port [:ecc, :ecc_w2_synd_w2] => :ecc_ecc_w2_synd_w2
  port [:ecc, :ecc_mbist_write_data_p4] => :ecc_ecc_mbist_write_data_p4
  port :ect_ex_emb_clken => [:ecc, :ect_ex_emb_clken]
  port :ect_tg_clken => [:ecc, :ect_tg_clken]
  port :ect_tid_lth_e => [:ecc, :ect_tid_lth_e]
  port :ect_rs1_valid_e => [:ecc, :ect_rs1_valid_e]
  port :ect_rs2_valid_e => [:ecc, :ect_rs2_valid_e]
  port :ect_rs3_valid_e => [:ecc, :ect_rs3_valid_e]
  port :ect_two_cycle_m => [:ecc, :ect_two_cycle_m]
  port :ect_rs1_addr_e => [:ecc, :ect_rs1_addr_e]
  port :ect_rs2_addr_e => [:ecc, :ect_rs2_addr_e]
  port :ect_rs3_addr_e => [:ecc, :ect_rs3_addr_e]
  port :edp_rcc_data_e => [:ecc, :edp_rcc_data_e]
  port :exu_rs2_data_e => [:ecc, :exu_rs2_data_e]
  port :edp_rs3_data_e => [:ecc, :edp_rs3_data_e]
  port :edp_rcc_ecc_e => [:ecc, :edp_rcc_ecc_e]
  port :edp_rs2_ecc_e => [:ecc, :edp_rs2_ecc_e]
  port :edp_rs3_ecc_e => [:ecc, :edp_rs3_ecc_e]
  port :dec_valid_e => [:ecc, :dec_valid_e]
  port :dec_flush_m => [:ecc, :dec_flush_m]
  port [:ecc, :exu_ecc_check_m] => :ecc_exu_ecc_check_m
  port [:ecc, :exu_ecc_addr_m] => :ecc_exu_ecc_addr_m
  port [:ecc, :exu_ecc_m] => :exu_ecc_m
  port [:ecc, :exu_cecc_m] => :exu_cecc_m
  port [:ecc, :exu_uecc_m] => :exu_uecc_m
  port [:ecc, :scan_out] => :ecc_scanout

  instance :rml, ExuRmlCtl
  port :l2clk => [:rml, :l2clk]
  port :rml_scanin => [:rml, :scan_in]
  port :rml_wmr_scanin => [:rml, :wmr_scan_in]
  port :tcu_pce_ov => [:rml, :tcu_pce_ov]
  port :spc_aclk => [:rml, :spc_aclk]
  port :spc_bclk => [:rml, :spc_bclk]
  port :spc_aclk_wmr => [:rml, :spc_aclk_wmr]
  port :tcu_scan_en => [:rml, :tcu_scan_en]
  port :dec_tid_p => [:rml, :dec_tid_p]
  port :rml_dec_inst_d => [:rml, :dec_inst_d]
  port :dec_valid_e => [:rml, :dec_valid_e]
  port :dec_thread_group => [:rml, :dec_thread_group]
  port :tlu_flush_exu_b => [:rml, :tlu_flush_exu_b]
  port :dec_flush_m => [:rml, :dec_flush_m]
  port :dec_flush_b => [:rml, :dec_flush_b]
  port :tlu_gl_thr0 => [:rml, :tlu_gl_thr0]
  port :tlu_gl_thr1 => [:rml, :tlu_gl_thr1]
  port :tlu_gl_thr2 => [:rml, :tlu_gl_thr2]
  port :tlu_gl_thr3 => [:rml, :tlu_gl_thr3]
  port :tlu_ccr_cwp_valid => [:rml, :tlu_ccr_cwp_valid]
  port :tlu_ccr_cwp_tid => [:rml, :tlu_ccr_cwp_tid]
  port :tlu_cwp => [:rml, :tlu_cwp]
  port :mbi_run => [:rml, :mbi_run]
  port :mbi_addr => [:rml, :mbi_addr]
  port :mbi_irf_read_en => [:rml, :mbi_irf_read_en]
  port :mbi_irf_save_en => [:rml, :mbi_irf_save_en]
  port :mbi_irf_restore_en => [:rml, :mbi_irf_restore_en]
  port :edp_rng_in_ff => [:rml, :edp_rng_in_ff]
  port :rml_edp_rd_ff_w => [:rml, :edp_rd_ff_w]
  port :ect_misaligned_error_m => [:rml, :ect_misaligned_error_m]
  port :ect_yreg_wr_w => [:rml, :ect_yreg_wr_w]
  port :ect_tid_lth_w => [:rml, :ect_tid_lth_w]
  port :exu_lsu_va_error_m => [:rml, :exu_lsu_va_error_m]
  port :exu_ecc_m => [:rml, :exu_ecc_m]
  port :edp_rs3_ecc_e => [:rml, :edp_rs3_ecc_e]
  port :ect_tg_clken => [:rml, :ect_tg_clken]
  port [:rml, :exu_y_data_e] => :rml_exu_y_data_e
  port [:rml, :exu_fill_m] => :exu_fill_m
  port [:rml, :exu_spill_b] => :exu_spill_b
  port [:rml, :exu_normal_b] => :exu_normal_b
  port [:rml, :exu_cleanwin_b] => :exu_cleanwin_b
  port [:rml, :exu_wstate_b] => :rml_exu_wstate_b
  port [:rml, :exu_cwp_thr0] => :rml_exu_cwp_thr0
  port [:rml, :exu_cwp_thr1] => :rml_exu_cwp_thr1
  port [:rml, :exu_cwp_thr2] => :rml_exu_cwp_thr2
  port [:rml, :exu_cwp_thr3] => :rml_exu_cwp_thr3
  port [:rml, :exu_oddwin_b] => :rml_exu_oddwin_b
  port [:rml, :exu_window_block_m] => :exu_window_block_m
  port [:rml, :exu_tlu_window_block] => :exu_tlu_window_block
  port [:rml, :exu_ecc_winop_flush_m] => :exu_ecc_winop_flush_m
  port [:rml, :exu_test_valid] => :exu_test_valid
  port [:rml, :exu_test_tid] => :rml_exu_test_tid
  port [:rml, :exu_test_addr] => :rml_exu_test_addr
  port [:rml, :rml_test_valid_d] => :rml_test_valid_d
  port [:rml, :rml_rng_data_out] => :rml_rml_rng_data_out
  port [:rml, :rml_rng_rd_ctl] => :rml_rml_rng_rd_ctl
  port [:rml, :rml_rng_ack_ctl] => :rml_rml_rng_ack_ctl
  port [:rml, :rml_rng_ack_cwp_tid] => :rml_rml_rng_ack_cwp_tid
  port [:rml, :rml_rng_ack_ecc_tid] => :rml_rml_rng_ack_ecc_tid
  port [:rml, :rml_rng_ack_det_vld] => :rml_rng_ack_det_vld
  port [:rml, :rml_rng_wt_imask_ctl] => :rml_rng_wt_imask_ctl
  port [:rml, :rml_rng_wt_ccr_ctl] => :rml_rng_wt_ccr_ctl
  port [:rml, :rml_irf_ecc_data] => :rml_rml_irf_ecc_data
  port [:rml, :rml_rng_ack_sel_ctl] => :rml_rng_ack_sel_ctl
  port [:rml, :rml_rng_y_data] => :rml_rml_rng_y_data
  port [:rml, :rml_irf_cwpswap_tid_m] => :rml_rml_irf_cwpswap_tid_m
  port [:rml, :rml_irf_old_lo_cwp_m] => :rml_rml_irf_old_lo_cwp_m
  port [:rml, :rml_irf_old_e_cwp_m] => :rml_rml_irf_old_e_cwp_m
  port [:rml, :rml_irf_cwpswap_tid_b] => :rml_rml_irf_cwpswap_tid_b
  port [:rml, :rml_irf_new_lo_cwp_b] => :rml_rml_irf_new_lo_cwp_b
  port [:rml, :rml_irf_new_e_cwp_b] => :rml_rml_irf_new_e_cwp_b
  port [:rml, :rml_irf_save_even_m] => :rml_irf_save_even_m
  port [:rml, :rml_irf_save_odd_m] => :rml_irf_save_odd_m
  port [:rml, :rml_irf_save_local_m] => :rml_irf_save_local_m
  port [:rml, :rml_irf_restore_even_b] => :rml_irf_restore_even_b
  port [:rml, :rml_irf_restore_odd_b] => :rml_irf_restore_odd_b
  port [:rml, :rml_irf_restore_local_b] => :rml_irf_restore_local_b
  port [:rml, :rml_irf_global_tid] => :rml_rml_irf_global_tid
  port [:rml, :rml_irf_global_tid_ff] => :rml_rml_irf_global_tid_ff
  port [:rml, :rml_irf_old_agp] => :rml_rml_irf_old_agp
  port [:rml, :rml_irf_new_agp_ff] => :rml_rml_irf_new_agp_ff
  port [:rml, :rml_irf_save_global] => :rml_irf_save_global
  port [:rml, :rml_irf_restore_global] => :rml_irf_restore_global
  port [:rml, :scan_out] => :rml_scanout
  port [:rml, :wmr_scan_out] => :rml_wmr_scanout

  instance :irf, N2IrfMp128x72Cust
  port :l2clk => [:irf, :l2clk]
  port :irf_scanin => [:irf, :scan_in]
  port :tcu_pce_ov => [:irf, :tcu_pce_ov]
  port :spc_aclk => [:irf, :tcu_aclk]
  port :spc_bclk => [:irf, :tcu_bclk]
  port :tcu_array_wr_inhibit => [:irf, :tcu_array_wr_inhibit]
  port :tcu_scan_en => [:irf, :tcu_scan_en]
  port :tcu_se_scancollar_in => [:irf, :tcu_se_scancollar_in]
  port :ect_tg_clken => [:irf, :clken]
  port :dec_tid_p => [:irf, :rd_tid]
  port :dec_inst_rs1_p => [:irf, :rd_addr_p0]
  port :dec_inst_rs2_p => [:irf, :rd_addr_p1]
  port :dec_inst_rs3_p => [:irf, :rd_addr_p2]
  port :dec_inst_rs1_vld_p => [:irf, :rd_en_p0]
  port :dec_inst_rs2_vld_p => [:irf, :rd_en_p1]
  port :dec_inst_rs3_vld_p => [:irf, :rd_en_p2]
  port :ect_valid_lth_w => [:irf, :wr_en_p0]
  port :ect_valid_in_w2 => [:irf, :wr_en_p1]
  port :ect_tid_lth_w => [:irf, :wr_tid_p0]
  port :ect_tid_lth_w2 => [:irf, :wr_tid_p1]
  port :ect_rd_lth_w => [:irf, :wr_addr_p0]
  port :ect_rd_lth_w2 => [:irf, :wr_addr_p1]
  port :irf_wr_data_p0 => [:irf, :wr_data_p0]
  port :irf_wr_data_p1 => [:irf, :wr_data_p1]
  port :rml_irf_cwpswap_tid_m => [:irf, :save_tid]
  port :rml_irf_old_lo_cwp_m => [:irf, :save_local_addr]
  port :rml_irf_old_e_cwp_m => [:irf, :save_even_addr]
  port :irf_save_odd_addr => [:irf, :save_odd_addr]
  port :rml_irf_save_even_m => [:irf, :save_even_en]
  port :rml_irf_save_odd_m => [:irf, :save_odd_en]
  port :rml_irf_save_local_m => [:irf, :save_local_en]
  port :rml_irf_cwpswap_tid_b => [:irf, :restore_tid]
  port :rml_irf_new_lo_cwp_b => [:irf, :restore_local_addr]
  port :rml_irf_new_e_cwp_b => [:irf, :restore_even_addr]
  port :irf_restore_odd_addr => [:irf, :restore_odd_addr]
  port :rml_irf_restore_even_b => [:irf, :restore_even_en]
  port :rml_irf_restore_odd_b => [:irf, :restore_odd_en]
  port :rml_irf_restore_local_b => [:irf, :restore_local_en]
  port :rml_irf_save_global => [:irf, :save_global_en]
  port :rml_irf_global_tid => [:irf, :save_global_tid]
  port :rml_irf_old_agp => [:irf, :save_global_addr]
  port :rml_irf_restore_global => [:irf, :restore_global_en]
  port :rml_irf_global_tid_ff => [:irf, :restore_global_tid]
  port :rml_irf_new_agp_ff => [:irf, :restore_global_addr]
  port [:irf, :dout_p0] => :irf_dout_p0
  port [:irf, :dout_p1] => :irf_dout_p1
  port [:irf, :dout_p2] => :irf_dout_p2
  port [:irf, :scan_out] => :irf_scanout

  behavior do
    edp_scanin <= scan_in
    ect_scanin <= edp_scanout
    ecc_scanin <= ect_scanout
    rml_scanin <= ecc_scanout
    irf_scanin <= rml_scanout
    scan_out <= irf_scanout
    ect_wmr_scanin <= wmr_scan_in
    rml_wmr_scanin <= ect_wmr_scanout
    wmr_scan_out <= rml_wmr_scanout
    exu_rngl_cdbus <= edp_exu_rngl_cdbus
    exu_address_e <= edp_exu_address_e
    exu_gsr_data_m <= edp_exu_gsr_data_m
    exu_store_data_e <= edp_exu_store_data_e
    exu_trap_number_b <= edp_exu_trap_number_b
    exu_mbi_irf_fail_ <= edp_exu_mbi_irf_fail_
    edp_rng_in_ff <= edp_edp_rng_in_ff
    edp_br_flag_e <= edp_edp_br_flag_e
    exu_rs1_data_e <= edp_exu_rs1_data_e
    edp_rcc_data_e <= edp_edp_rcc_data_e
    exu_rs2_data_e <= edp_exu_rs2_data_e
    edp_rs3_data_e <= edp_edp_rs3_data_e
    edp_rcc_ecc_e <= edp_edp_rcc_ecc_e
    edp_rs2_ecc_e <= edp_edp_rs2_ecc_e
    edp_rs3_ecc_e <= edp_edp_rs3_ecc_e
    edp_add_zdetect_e_ <= edp_edp_add_zdetect_e_
    edp_sub_zdetect_e_ <= edp_edp_sub_zdetect_e_
    edp_lg_zdetect_e <= edp_edp_lg_zdetect_e
    edp_address_m <= edp_edp_address_m
    edp_rd_ff_m <= edp_edp_rd_ff_m
    edp_rd_ff_w <= edp_edp_rd_ff_w
    edp_rd_ff_w2 <= edp_edp_rd_ff_w2
    ect_dec_inst_d <= dec_inst_d[31..5]
    ect_mbi_addr <= mbi_addr[6..0]
    ect_edp_rng_in_ff <= edp_rng_in_ff[7..0]
    ect_edp_rng_in_ff_b56 <= edp_rng_in_ff[56]
    ect_edp_rng_in_ff_b57 <= edp_rng_in_ff[57]
    ect_edp_add_data_e_b31 <= exu_address_e[31]
    ect_edp_add_data_e_b1 <= exu_address_e[1]
    ect_edp_add_data_e_b0 <= exu_address_e[0]
    exu_mdp_mux_sel_e <= ect_exu_mdp_mux_sel_e
    exu_gsr_vld_m <= ect_exu_gsr_vld_m
    exu_ccr0 <= ect_exu_ccr0
    exu_ccr1 <= ect_exu_ccr1
    exu_ccr2 <= ect_exu_ccr2
    exu_ccr3 <= ect_exu_ccr3
    ect_rs1_early_sel_d <= ect_ect_rs1_early_sel_d
    ect_rs2_early_sel_d <= ect_ect_rs2_early_sel_d
    ect_rs3_early_sel_d <= ect_ect_rs3_early_sel_d
    ect_rs2_imm_sel_d <= ect_ect_rs2_imm_sel_d
    ect_rs1_late_sel_d <= ect_ect_rs1_late_sel_d
    ect_rs2_late_sel_d <= ect_ect_rs2_late_sel_d
    ect_rs3_late_sel_d <= ect_ect_rs3_late_sel_d
    ect_logic_sel_d <= ect_ect_logic_sel_d
    ect_shift_sel_d <= ect_ect_shift_sel_d
    ect_array_sel_e <= ect_ect_array_sel_e
    ect_edge_lmask_e <= ect_ect_edge_lmask_e
    ect_edge_lrmask_e <= ect_ect_edge_lrmask_e
    ect_rm_early_sel_e <= ect_ect_rm_early_sel_e
    ect_rm_late_sel_e <= ect_ect_rm_late_sel_e
    ect_tid_lth_e <= ect_ect_tid_lth_e
    ect_rs1_addr_e <= ect_ect_rs1_addr_e
    ect_rs2_addr_e <= ect_ect_rs2_addr_e
    ect_rs3_addr_e <= ect_ect_rs3_addr_e
    ect_rd_lth_w <= ect_ect_rd_lth_w
    ect_rd_lth_w2 <= ect_ect_rd_lth_w2
    ect_tid_lth_w <= ect_ect_tid_lth_w
    ect_tid_lth_w2 <= ect_ect_tid_lth_w2
    ect_rng_ccr_data <= ect_ect_rng_ccr_data
    ecc_w_synd_w <= ecc_ecc_w_synd_w
    ecc_w2_synd_w2 <= ecc_ecc_w2_synd_w2
    ecc_mbist_write_data_p4 <= ecc_ecc_mbist_write_data_p4
    exu_ecc_check_m <= ecc_exu_ecc_check_m
    exu_ecc_addr_m <= ecc_exu_ecc_addr_m
    rml_dec_inst_d <= dec_inst_d[31..13]
    rml_edp_rd_ff_w <= edp_rd_ff_w[63..32]
    exu_y_data_e <= rml_exu_y_data_e
    exu_wstate_b <= rml_exu_wstate_b
    exu_cwp_thr0 <= rml_exu_cwp_thr0
    exu_cwp_thr1 <= rml_exu_cwp_thr1
    exu_cwp_thr2 <= rml_exu_cwp_thr2
    exu_cwp_thr3 <= rml_exu_cwp_thr3
    exu_oddwin_b <= rml_exu_oddwin_b
    exu_test_tid <= rml_exu_test_tid
    exu_test_addr <= rml_exu_test_addr
    rml_rng_data_out <= rml_rml_rng_data_out
    rml_rng_rd_ctl <= rml_rml_rng_rd_ctl
    rml_rng_ack_ctl <= rml_rml_rng_ack_ctl
    rml_rng_ack_cwp_tid <= rml_rml_rng_ack_cwp_tid
    rml_rng_ack_ecc_tid <= rml_rml_rng_ack_ecc_tid
    rml_irf_ecc_data <= rml_rml_irf_ecc_data
    rml_rng_y_data <= rml_rml_rng_y_data
    rml_irf_cwpswap_tid_m <= rml_rml_irf_cwpswap_tid_m
    rml_irf_old_lo_cwp_m <= rml_rml_irf_old_lo_cwp_m
    rml_irf_old_e_cwp_m <= rml_rml_irf_old_e_cwp_m
    rml_irf_cwpswap_tid_b <= rml_rml_irf_cwpswap_tid_b
    rml_irf_new_lo_cwp_b <= rml_rml_irf_new_lo_cwp_b
    rml_irf_new_e_cwp_b <= rml_rml_irf_new_e_cwp_b
    rml_irf_global_tid <= rml_rml_irf_global_tid
    rml_irf_global_tid_ff <= rml_rml_irf_global_tid_ff
    rml_irf_old_agp <= rml_rml_irf_old_agp
    rml_irf_new_agp_ff <= rml_rml_irf_new_agp_ff
    irf_wr_data_p0 <= cat(ecc_w_synd_w, edp_rd_ff_w)
    irf_wr_data_p1 <= cat(ecc_w2_synd_w2, edp_rd_ff_w2)
    irf_save_odd_addr <= rml_irf_old_lo_cwp_m[2..1]
    irf_restore_odd_addr <= rml_irf_new_lo_cwp_b[2..1]
    irf_rs1_data_d <= irf_dout_p0
    irf_rs2_data_d <= irf_dout_p1
    irf_rs3_data_d <= irf_dout_p2
  end
end
