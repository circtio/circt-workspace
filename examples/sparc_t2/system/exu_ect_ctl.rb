# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: exu_ect_ctl.v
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

# design/sys/iop/spc/exu/rtl/exu_ect_ctl.v:35 (fixed configuration)
class ExuEctCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "exu_ect_ctl"
  end

  input :l2clk
  input :scan_in
  input :wmr_scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :spc_aclk_wmr
  input :tcu_scan_en
  input :dec_tid_p, width: 2
  input :dec_inst_rs1_vld_p
  input :dec_inst_rs2_vld_p
  input :dec_inst_rs3_vld_p
  input :dec_inst_rs1_p, width: 5
  input :dec_inst_rs2_p, width: 5
  input :dec_inst_rs3_p, width: 5
  input :dec_inst_rd_d, width: 5
  input :dec_inst_d, width: 27
  input :dec_decode_d
  input :dec_thread_group
  input :dec_valid_e
  input :tlu_itlb_bypass_e
  input :dec_flush_m
  input :dec_flush_b
  input :fgu_exu_icc_fx5, width: 4
  input :fgu_exu_xcc_fx5, width: 2
  input :fgu_exu_cc_vld_fx5
  input :fgu_result_tid_fx5, width: 2
  input :fgu_irf_w_addr_fx5, width: 5
  input :fgu_exu_w_vld_fx5
  input :lsu_exu_ld_b
  input :lsu_exu_rd_m, width: 5
  input :lsu_exu_tid_m, width: 3
  input :lsu_exu_ld_vld_w
  input :tlu_flush_exu_b
  input :tlu_ccr, width: 8
  input :tlu_ccr_cwp_valid
  input :tlu_ccr_cwp_tid, width: 2
  input :tlu_pstate_am, width: 4
  input :lsu_exu_pmen
  input :spc_core_running_status, width: 4
  input :mbi_run
  input :mbi_addr, width: 7
  input :mbi_irf_write_en
  input :edp_rng_in_ff, width: 8
  input :edp_rng_in_ff_b56
  input :edp_rng_in_ff_b57
  input :rml_rng_wt_ccr_ctl
  input :edp_br_flag_e, width: 2
  input :exu_rs1_data_e, width: 64
  input :exu_rs2_data_e, width: 64
  input :edp_add_cout64_e
  input :edp_add_data_e_b63
  input :edp_add_data_e_b31
  input :edp_add_data_e_b1
  input :edp_add_data_e_b0
  input :edp_add_zdetect_e_, width: 2
  input :edp_sub_cout64_e
  input :edp_sub_data_e_b63
  input :edp_sub_data_e_b31
  input :edp_sub_zdetect_e_, width: 2
  input :edp_logical_data_e_b63
  input :edp_logical_data_e_b31
  input :edp_lg_zdetect_e, width: 2
  input :edp_address_m, width: 17
  input :edp_rd_ff_m, width: 17
  input :exu_ecc_m
  input :rml_test_valid_d
  input :fgu_fld_fcc_fx3, width: 8
  input :lsu_fgu_fld_tid_b, width: 3
  input :fgu_fld_fcc_vld_fx3, width: 2
  input :lsu_fgu_fld_vld_w
  input :fgu_cmp_fcc_fx3, width: 2
  input :fgu_cmp_fcc_tid_fx2, width: 3
  input :fgu_cmp_fcc_vld_fx3, width: 4
  input :dec_pick_d, width: 4
  output :exu_mdp_mux_sel_e, width: 6
  output :exu_ms_icc_e
  output :exu_gsr_vld_m, width: 2
  output :exu_cmov_true_m
  output :exu_lsu_va_error_m
  output :exu_misalign_m
  output :exu_oor_va_m
  output :exu_tcc_m
  output :exu_tof_m
  output :exu_ccr0, width: 8
  output :exu_ccr1, width: 8
  output :exu_ccr2, width: 8
  output :exu_ccr3, width: 8
  output :ect_mbist_sel
  output :ect_rs1_early_sel_d, width: 5
  output :ect_rs2_early_sel_d, width: 5
  output :ect_rs3_early_sel_d, width: 5
  output :ect_rs2_imm_sel_d, width: 8
  output :ect_rs1_late_sel_d, width: 4
  output :ect_rs2_late_sel_d, width: 4
  output :ect_rs3_late_sel_d, width: 4
  output :ect_logic_sel_d, width: 4
  output :ect_shift_sel_d, width: 7
  output :ect_br_taken_z0_e
  output :ect_br_taken_z1_e
  output :ect_alignaddress_little_e
  output :ect_as_clip_e_
  output :ect_as_cin_e
  output :ect_array_sel_e, width: 2
  output :ect_edge_lmask_e, width: 8
  output :ect_edge_lrmask_e, width: 8
  output :ect_pstate_am_e
  output :ect_rm_early_sel_e, width: 6
  output :ect_rm_late_sel_e, width: 3
  output :ect_store_mux_sel_e
  output :ect_tid_lth_e, width: 2
  output :ect_rs1_addr_e, width: 5
  output :ect_rs2_addr_e, width: 5
  output :ect_rs3_addr_e, width: 5
  output :ect_rs1_valid_e
  output :ect_rs2_valid_e
  output :ect_rs3_valid_e
  output :ect_two_cycle_m
  output :ect_rd_lth_w, width: 5
  output :ect_rd_lth_w2, width: 5
  output :ect_tid_lth_w, width: 2
  output :ect_tid_lth_w2, width: 2
  output :ect_valid_lth_w
  output :ect_valid_in_w2
  output :ect_yreg_wr_w
  output :ect_rng_ccr_data, width: 8
  output :ect_misaligned_error_m
  output :ect_ex_emb_clken
  output :ect_tg_clken
  output :scan_out
  output :wmr_scan_out

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk
  wire :l1clk_pm1
  wire :ex_dw1_clken
  wire :l1clk_pm2
  wire :tg_active
  wire :i_pwr0_lth_scanin
  wire :i_pwr0_lth_scanout
  wire :lsu_exu_tid_b, width: 3
  wire :pmen_lth_
  wire :tg_active_lth
  wire :mbi_run_lth
  wire :tid_lth_w2
  wire :i_pwr1_lth_scanin
  wire :i_pwr1_lth_scanout
  wire :pwr_m
  wire :pwr_b
  wire :pwr_w
  wire :pwr_e
  wire :pwr_w_p1
  wire :i_mbist_lth_scanin
  wire :i_mbist_lth_scanout
  wire :mbi_irf_write_en_p1
  wire :mbi_addr_p1, width: 7
  wire :as_cin_d
  wire :as_cin_set_d
  wire :as_cin_ccr0_d
  wire :ccr_byp_data_b0
  wire :as_cin_ccr1_d
  wire :wrxx_d
  wire :wrxx_raw_d
  wire :rs1_m_cmp
  wire :rs1_b_cmp
  wire :rs1_w_cmp
  wire :rs1_w2_cmp
  wire :rs1_w_plus1_cmp
  wire :branch_d
  wire :rs1_e_cmp
  wire :rs1_l_cmp
  wire :rs1_byp_early
  wire :rs2_imm_sel7_d
  wire :rs2_imm_sel6_d
  wire :rs2_imm_sel5_d
  wire :rs2_imm_sel4_d
  wire :rs2_imm_sel3_d
  wire :rs2_imm_sel2_d
  wire :rs2_imm_sel1_d
  wire :rs2_imm_sel0_d
  wire :rs2_m_cmp
  wire :rs2_b_cmp
  wire :rs2_w_cmp
  wire :rs2_w2_cmp
  wire :rs2_w_plus1_cmp
  wire :rs2_imm_data_d
  wire :rs2_e_cmp
  wire :rs2_l_cmp
  wire :rs2_byp_early
  wire :rs3_m_cmp
  wire :rs3_b_cmp
  wire :rs3_w_cmp
  wire :rs3_w2_cmp
  wire :rs3_w_plus1_cmp
  wire :rs1_late_sel4_d
  wire :rs3_e_cmp
  wire :rs3_l_cmp
  wire :rs3_byp_early
  wire :i, width: 27
  wire :as_subtract_d
  wire :as_cc_d
  wire :tas_cc_d
  wire :tas_tv_d
  wire :logic_sel3_d
  wire :logic_sel2_d
  wire :logic_sel1_d
  wire :logic_sel0_d
  wire :lg_cc_d
  wire :shift_sel6_d
  wire :shift_sel5_d
  wire :shift_sel4_d
  wire :shift_sel3_d
  wire :shift_sel2_d
  wire :shift_sel1_d
  wire :shift_sel0_d
  wire :edgele_d
  wire :edge08_d
  wire :edge16_d
  wire :edge32_d
  wire :array08_d
  wire :array16_d
  wire :call_d
  wire :mov_cond_d
  wire :bmask_d
  wire :alignaddress_d
  wire :alignaddress_little_d
  wire :mux_mdp_sel0_d
  wire :mux_mdp_sel1_d
  wire :mux_mdp_sel2_d
  wire :mux_mdp_sel3_d
  wire :mux_mdp_sel4_d
  wire :mux_mdp_sel5_d
  wire :tcc_d
  wire :address_d
  wire :exu_op_d
  wire :rm_late_sel0_d
  wire :rm_late_sel1_d
  wire :rm_late_sel2_d
  wire :rm_early_sel0_d
  wire :rm_early_sel1_d
  wire :rm_early_sel2_d
  wire :rm_early_sel4_d
  wire :misalign_d
  wire :ls_special_sel_d
  wire :cmov_d
  wire :regop_d
  wire :specbr_d
  wire :callclass_d
  wire :movcc_d
  wire :movr_d
  wire :br_or_tcc_d
  wire :bcc_d
  wire :bpcc_d
  wire :fmov_d
  wire :imov_d
  wire :fp_d
  wire :two_cycle_d
  wire :i_estage_lth_scanin
  wire :i_estage_lth_scanout
  wire :address_e
  wire :branch_e
  wire :ls_special_sel_e
  wire :two_cycle_e
  wire :rm_early_sel34
  wire :as_subtract_e
  wire :as_cc_e
  wire :lg_cc_e
  wire :misalign_e
  wire :mov_cond_e
  wire :tas_cc_e
  wire :tas_tv_e
  wire :tcc_e
  wire :bmask_e
  wire :alignaddress_e
  wire :edge08_e
  wire :edge16_e
  wire :edge32_e
  wire :edgele_e
  wire :gsr_vld_e_in, width: 2
  wire :address_e_in
  wire :br_special_sel_e
  wire :two_cycle_e_in
  wire :i_mstage_lth_scanin
  wire :i_mstage_lth_scanout
  wire :address_m
  wire :ls_special_sel_m
  wire :br_special_sel_m
  wire :fgu_valid_b
  wire :lsu_valid_w2
  wire :lsu_exu_ld_w
  wire :valid_in_d
  wire :valid_in_e
  wire :valid_out_e
  wire :valid_in_m
  wire :valid_lth_m
  wire :address_error_m
  wire :valid_in_b
  wire :valid_lth_b
  wire :tof_b
  wire :misalign_b
  wire :ect_tid_in_b, width: 2
  wire :tid_lth_b, width: 2
  wire :rd_in_d, width: 5
  wire :inst_rs3_d, width: 5
  wire :rd_in_m, width: 5
  wire :rd_lth_m, width: 5
  wire :ect_rd_in_b, width: 5
  wire :rd_lth_b, width: 5
  wire :rs1_valid_d
  wire :rs1_rd_en_d
  wire :rs2_valid_d
  wire :rs2_rd_en_d
  wire :rs3_valid_d
  wire :rs3_rd_en_d
  wire :ren_lth_scanin
  wire :ren_lth_scanout
  wire :rs_lth_scanin
  wire :rs_lth_scanout
  wire :inst_rs1_d, width: 5
  wire :inst_rs2_d, width: 5
  wire :i_byp_lth_scanin
  wire :i_byp_lth_scanout
  wire :tid_lth_d, width: 2
  wire :rd_lth_e, width: 5
  wire :movcc_true_e
  wire :tid_lth_m, width: 2
  wire :lsu_exu_rd_b, width: 5
  wire :valid_lth_e
  wire :valid_lth_w_plus1
  wire :tid_lth_w_plus1, width: 2
  wire :rd_lth_w_plus1, width: 5
  wire :valid_lth_w2_plus1
  wire :tid_lth_w2_plus1, width: 2
  wire :rd_lth_w2_plus1, width: 5
  wire :dec_cmov_z00_e
  wire :dec_cmov_z01_e
  wire :dec_cmov_z10_e
  wire :tas_tv_overflow_e
  wire :misalign_error_e
  wire :raw_valid_out_e
  wire :rs1_w2_plus1_cmp
  wire :rs2_w2_plus1_cmp
  wire :rs3_w2_plus1_cmp
  wire :lg_cc, width: 8
  wire :as_cc, width: 8
  wire :ccr_data_e, width: 8
  wire :ccr_data_b, width: 8
  wire :fgu_ccr_valid_b
  wire :ccr_data_lth_b, width: 8
  wire :ccr_valid_in_d
  wire :ccr_valid_in_e
  wire :ccr_valid_out_e
  wire :ccr_valid_in_m
  wire :ccr_valid_lth_m
  wire :ccr_valid_in_b
  wire :ccr_valid_lth_b
  wire :wr_ccr_w_tid0
  wire :ccr_valid_lth_w
  wire :wr_ccr_w_tid1
  wire :wr_ccr_w_tid2
  wire :wr_ccr_w_tid3
  wire :wr_ccr_tlu0
  wire :wr_ccr_tlu1
  wire :wr_ccr_tlu2
  wire :wr_ccr_tlu3
  wire :wr_ccr_asi0
  wire :rng_tid, width: 2
  wire :wr_ccr_asi1
  wire :wr_ccr_asi2
  wire :wr_ccr_asi3
  wire :arch_ccr_tid0_in, width: 8
  wire :ccr_data_lth_w, width: 8
  wire :arch_ccr_tid0_lth, width: 8
  wire :arch_ccr_tid1_in, width: 8
  wire :arch_ccr_tid1_lth, width: 8
  wire :arch_ccr_tid2_in, width: 8
  wire :arch_ccr_tid2_lth, width: 8
  wire :arch_ccr_tid3_in, width: 8
  wire :arch_ccr_tid3_lth, width: 8
  wire :i_ccr_pipe_lth_scanin
  wire :i_ccr_pipe_lth_scanout
  wire :ccr_data_lth_m, width: 8
  wire :ccr_valid_lth_e
  wire :i_ccr_arch_lth_wmr_scanin
  wire :i_ccr_arch_lth_wmr_scanout
  wire :ccr_e_cmp
  wire :ccr_m_cmp
  wire :ccr_b_cmp
  wire :ccr_w_cmp
  wire :ccr_sel_e
  wire :ccr_sel_m
  wire :ccr_sel_b
  wire :ccr_sel_w
  wire :ccr_sel_a0
  wire :ccr_sel_a1
  wire :ccr_sel_a2
  wire :ccr_sel_a3
  wire :exu_ccr_byp_data0, width: 8
  wire :exu_ccr_byp_data1, width: 8
  wire :ccr_byp_data_b1
  wire :ccr_byp_data_b3
  wire :trap_taken_e
  wire :tcc_taken_e
  wire :trap_taken_m_lth
  wire :ms_icc_in
  wire :tas_tv_overflow_m_in
  wire :tas_tv_overflow_m_lth
  wire :normal_va_hole_m_
  wire :special_ls_va_hole_m_
  wire :special_br_va_hole_m_
  wire :va_hole_m
  wire :pstate_am_m
  wire :itlb_bypass_m
  wire :misalign_error_m_in
  wire :pstate_am_d
  wire :i_tlu_lth_scanin
  wire :i_tlu_lth_scanout
  wire :yreg_mwr_valid_em3_in
  wire :yreg_mwr_valid_em2_in
  wire :yreg_mwr_valid_em2_lth
  wire :yreg_mwr_valid_em1_in
  wire :yreg_mwr_valid_em1_lth
  wire :yreg_mwr_valid_e_in
  wire :yreg_mwr_valid_e_lth
  wire :yreg_mwr_valid_m_in
  wire :yreg_mwr_valid_m_lth
  wire :yreg_swr_valid_e_in
  wire :yreg_swr_valid_m_in
  wire :yreg_swr_valid_m_lth
  wire :yreg_wr_valid_b_in
  wire :yreg_mwr_valid_b_lth
  wire :yreg_swr_valid_b_lth
  wire :i_yreg_mpipe_lth_scanin
  wire :i_yreg_mpipe_lth_scanout
  wire :i_yreg_spipe_lth_scanin
  wire :i_yreg_spipe_lth_scanout
  wire :lmask_e, width: 8
  wire :rmask_e, width: 8
  wire :lrmask_e, width: 8
  wire :lmask_le8, width: 8
  wire :lmask_le16, width: 8
  wire :lmask_le32, width: 8
  wire :lrmask_le8, width: 8
  wire :lrmask_le16, width: 8
  wire :lrmask_le32, width: 8
  wire :cctype_d, width: 3
  wire :brcond_d, width: 4
  wire :fgu_tid_ff_scanin
  wire :fgu_tid_ff_scanout
  wire :fgu_cmp_fcc_tid_fx3, width: 3
  wire :fgu_fld_fcc_tid_fx3, width: 3
  wire :fcc_cw_valid, width: 4
  wire :sel_ct0
  wire :sel_ct1
  wire :sel_ct2
  wire :sel_ct3
  wire :fcc_cw_t0, width: 4
  wire :fcc_cw_t1, width: 4
  wire :fcc_cw_t2, width: 4
  wire :fcc_cw_t3, width: 4
  wire :fcc_lw_valid, width: 2
  wire :sel_lt0
  wire :sel_lt1
  wire :sel_lt2
  wire :sel_lt3
  wire :fcc_lw_t0, width: 2
  wire :fcc_lw_t1, width: 2
  wire :fcc_lw_t2, width: 2
  wire :fcc_lw_t3, width: 2
  wire :t0_data_in, width: 8
  wire :t0_hold_in, width: 8
  wire :fcc_t0_d, width: 8
  wire :fcc_nxt_t0, width: 8
  wire :fcc_t0_ff_wmr_scanin
  wire :fcc_t0_ff_wmr_scanout
  wire :t1_data_in, width: 8
  wire :t1_hold_in, width: 8
  wire :fcc_t1_d, width: 8
  wire :fcc_nxt_t1, width: 8
  wire :fcc_t1_ff_wmr_scanin
  wire :fcc_t1_ff_wmr_scanout
  wire :t2_data_in, width: 8
  wire :t2_hold_in, width: 8
  wire :fcc_t2_d, width: 8
  wire :fcc_nxt_t2, width: 8
  wire :fcc_t2_ff_wmr_scanin
  wire :fcc_t2_ff_wmr_scanout
  wire :t3_data_in, width: 8
  wire :t3_hold_in, width: 8
  wire :fcc_t3_d, width: 8
  wire :fcc_nxt_t3, width: 8
  wire :fcc_t3_ff_wmr_scanin
  wire :fcc_t3_ff_wmr_scanout
  wire :fcc_d, width: 8
  wire :use_fcc0_d
  wire :use_fcc1_d
  wire :use_fcc2_d
  wire :use_fcc3_d
  wire :curr_fcc_d, width: 2
  wire :fcc_dec_d, width: 4
  wire :fcce_ff_scanin
  wire :fcce_ff_scanout
  wire :fcc_dec_e, width: 4
  wire :brcond_e_reg_scanin
  wire :brcond_e_reg_scanout
  wire :br_cond_e, width: 4
  wire :use_xcc_d
  wire :ccr_byp_data, width: 8
  wire :cc_d, width: 4
  wire :ccreg_e_scanin
  wire :ccreg_e_scanout
  wire :cc_e, width: 4
  wire :brcond_e, width: 4
  wire :ltz_e
  wire :cc_breval_e, width: 8
  wire :cc_eval0
  wire :cc_eval1
  wire :fp_breval_e, width: 8
  wire :fp_eval0
  wire :fp_eval1
  wire :cctype_reg_scanin
  wire :cctype_reg_scanout
  wire :cctype_e
  wire :fpcond_mvbr_e
  wire :cc_eval
  wire :cond_true_e
  wire :misc_ff_scanin
  wire :misc_ff_scanout
  wire :callclass_e
  wire :specbr_e
  wire :cmov_e
  wire :regop_e
  wire :r_eval1
  wire :r_eval0
  wire :final_cond_true_z0_e
  wire :final_cond_true_z1_e
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :i_pwr0_lth_din, width: 5
  wire :i_pwr0_lth_dout, width: 5
  wire :i_pwr1_lth_din, width: 5
  wire :i_pwr1_lth_dout, width: 5
  wire :i_mbist_lth_din, width: 8
  wire :i_mbist_lth_dout, width: 8
  wire :i_estage_lth_din, width: 37
  wire :i_estage_lth_dout, width: 37
  wire :i_mstage_lth_din, width: 6
  wire :i_mstage_lth_dout, width: 6
  wire :ren_lth_din, width: 6
  wire :ren_lth_dout, width: 6
  wire :rs_lth_din, width: 15
  wire :rs_lth_dout, width: 15
  wire :i_byp_lth_din, width: 76
  wire :i_byp_lth_dout, width: 76
  wire :i_ccr_pipe_lth_din, width: 28
  wire :i_ccr_pipe_lth_dout, width: 28
  wire :i_ccr_arch_lth_din, width: 32
  wire :i_ccr_arch_lth_dout, width: 32
  wire :i_tlu_lth_din, width: 9
  wire :i_tlu_lth_dout, width: 9
  wire :i_yreg_mpipe_lth_din, width: 5
  wire :i_yreg_mpipe_lth_dout, width: 5
  wire :i_yreg_spipe_lth_din, width: 5
  wire :i_yreg_spipe_lth_dout, width: 5
  wire :fgu_tid_ff_din, width: 6
  wire :fgu_tid_ff_dout, width: 6
  wire :fcc_t0_ff_dout, width: 8
  wire :fcc_t1_ff_dout, width: 8
  wire :fcc_t2_ff_dout, width: 8
  wire :fcc_t3_ff_dout, width: 8
  wire :fcce_ff_dout, width: 4
  wire :brcond_e_reg_dout, width: 4
  wire :ccreg_e_dout, width: 4
  wire :cctype_reg_din
  wire :cctype_reg_dout
  wire :misc_ff_din, width: 4
  wire :misc_ff_dout, width: 4
  wire :ect_rs1_late_sel_d_2_2
  wire :ect_rs2_late_sel_d_2_2
  wire :ect_rs3_late_sel_d_0_0
  wire :ect_rs3_late_sel_d_1_1
  wire :ect_rs3_late_sel_d_2_2
  wire :ect_rs3_late_sel_d_3_3
  wire :ect_rm_early_sel_e_2_0, width: 3
  wire :ect_rm_early_sel_e_3_3
  wire :ect_rm_early_sel_e_4_4
  wire :ect_rm_early_sel_e_5_5
  wire :gsr_vld_e_in_0_0
  wire :gsr_vld_e_in_1_1
  wire :lg_cc_2_2
  wire :lg_cc_6_6
  wire :as_cc_0_0
  wire :as_cc_1_1
  wire :as_cc_2_2
  wire :as_cc_3_3
  wire :as_cc_4_4
  wire :as_cc_5_5
  wire :as_cc_6_6
  wire :as_cc_7_7
  wire :lmask_e_1_1
  wire :lmask_e_2_2
  wire :lmask_e_3_3
  wire :lmask_e_4_4
  wire :lmask_e_5_5
  wire :lmask_e_6_6
  wire :lmask_e_7_7
  wire :rmask_e_0_0
  wire :rmask_e_1_1
  wire :rmask_e_2_2
  wire :rmask_e_3_3
  wire :rmask_e_4_4
  wire :rmask_e_5_5
  wire :rmask_e_6_6
  wire :fcc_dec_d_0_0
  wire :fcc_dec_d_1_1
  wire :fcc_dec_d_2_2
  wire :fcc_dec_d_3_3
  wire :brcond_e_0_0
  wire :brcond_e_1_1
  wire :brcond_e_2_2
  wire :brcond_e_3_3
  wire :cc_breval_e_1_1
  wire :cc_breval_e_2_2
  wire :cc_breval_e_4_4
  wire :cc_breval_e_5_5
  wire :cc_breval_e_6_6
  wire :cc_breval_e_7_7
  wire :fp_breval_e_1_1
  wire :fp_breval_e_2_2
  wire :fp_breval_e_3_3
  wire :fp_breval_e_4_4
  wire :fp_breval_e_5_5
  wire :fp_breval_e_6_6
  wire :fp_breval_e_7_7
  wire :lsu_exu_tid_b_1_0, width: 2
  wire :lsu_exu_tid_b_2_2

  instance :clkgen, ExuEctCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :clkgen_pm1, ExuEctCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_pm1, :l2clk]
  port :ect_tg_clken => [:clkgen_pm1, :l1en]
  port :pce_ov => [:clkgen_pm1, :pce_ov]
  port :stop => [:clkgen_pm1, :stop]
  port :se => [:clkgen_pm1, :se]
  port [:clkgen_pm1, :l1clk] => :l1clk_pm1

  instance :clkgen_pm2, ExuEctCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_pm2, :l2clk]
  port :ex_dw1_clken => [:clkgen_pm2, :l1en]
  port :pce_ov => [:clkgen_pm2, :pce_ov]
  port :stop => [:clkgen_pm2, :stop]
  port :se => [:clkgen_pm2, :se]
  port [:clkgen_pm2, :l1clk] => :l1clk_pm2

  instance :i_pwr0_lth, ExuEctCtlMsffCtlMacroWidth5
  port :i_pwr0_lth_din => [:i_pwr0_lth, :din]
  port :l1clk => [:i_pwr0_lth, :l1clk]
  port :i_pwr0_lth_scanin => [:i_pwr0_lth, :scan_in]
  port :siclk => [:i_pwr0_lth, :siclk]
  port :soclk => [:i_pwr0_lth, :soclk]
  port [:i_pwr0_lth, :dout] => :i_pwr0_lth_dout
  port [:i_pwr0_lth, :scan_out] => :i_pwr0_lth_scanout

  instance :i_pwr1_lth, ExuEctCtlMsffCtlMacroWidth5
  port :i_pwr1_lth_din => [:i_pwr1_lth, :din]
  port :l1clk_pm1 => [:i_pwr1_lth, :l1clk]
  port :i_pwr1_lth_scanin => [:i_pwr1_lth, :scan_in]
  port :siclk => [:i_pwr1_lth, :siclk]
  port :soclk => [:i_pwr1_lth, :soclk]
  port [:i_pwr1_lth, :dout] => :i_pwr1_lth_dout
  port [:i_pwr1_lth, :scan_out] => :i_pwr1_lth_scanout

  instance :i_mbist_lth, ExuEctCtlMsffCtlMacroWidth8
  port :i_mbist_lth_din => [:i_mbist_lth, :din]
  port :l1clk_pm1 => [:i_mbist_lth, :l1clk]
  port :i_mbist_lth_scanin => [:i_mbist_lth, :scan_in]
  port :siclk => [:i_mbist_lth, :siclk]
  port :soclk => [:i_mbist_lth, :soclk]
  port [:i_mbist_lth, :dout] => :i_mbist_lth_dout
  port [:i_mbist_lth, :scan_out] => :i_mbist_lth_scanout

  instance :i_estage_lth, ExuEctCtlMsffCtlMacroWidth37
  port :i_estage_lth_din => [:i_estage_lth, :din]
  port :l1clk_pm2 => [:i_estage_lth, :l1clk]
  port :i_estage_lth_scanin => [:i_estage_lth, :scan_in]
  port :siclk => [:i_estage_lth, :siclk]
  port :soclk => [:i_estage_lth, :soclk]
  port [:i_estage_lth, :dout] => :i_estage_lth_dout
  port [:i_estage_lth, :scan_out] => :i_estage_lth_scanout

  instance :i_mstage_lth, ExuEctCtlMsffCtlMacroWidth6
  port :i_mstage_lth_din => [:i_mstage_lth, :din]
  port :l1clk_pm2 => [:i_mstage_lth, :l1clk]
  port :i_mstage_lth_scanin => [:i_mstage_lth, :scan_in]
  port :siclk => [:i_mstage_lth, :siclk]
  port :soclk => [:i_mstage_lth, :soclk]
  port [:i_mstage_lth, :dout] => :i_mstage_lth_dout
  port [:i_mstage_lth, :scan_out] => :i_mstage_lth_scanout

  instance :ren_lth, ExuEctCtlMsffCtlMacroWidth6
  port :ren_lth_din => [:ren_lth, :din]
  port :l1clk_pm1 => [:ren_lth, :l1clk]
  port :ren_lth_scanin => [:ren_lth, :scan_in]
  port :siclk => [:ren_lth, :siclk]
  port :soclk => [:ren_lth, :soclk]
  port [:ren_lth, :dout] => :ren_lth_dout
  port [:ren_lth, :scan_out] => :ren_lth_scanout

  instance :rs_lth, ExuEctCtlMsffCtlMacroWidth15
  port :rs_lth_din => [:rs_lth, :din]
  port :l1clk_pm1 => [:rs_lth, :l1clk]
  port :rs_lth_scanin => [:rs_lth, :scan_in]
  port :siclk => [:rs_lth, :siclk]
  port :soclk => [:rs_lth, :soclk]
  port [:rs_lth, :dout] => :rs_lth_dout
  port [:rs_lth, :scan_out] => :rs_lth_scanout

  instance :i_byp_lth, ExuEctCtlMsffCtlMacroWidth76
  port :i_byp_lth_din => [:i_byp_lth, :din]
  port :l1clk_pm1 => [:i_byp_lth, :l1clk]
  port :i_byp_lth_scanin => [:i_byp_lth, :scan_in]
  port :siclk => [:i_byp_lth, :siclk]
  port :soclk => [:i_byp_lth, :soclk]
  port [:i_byp_lth, :dout] => :i_byp_lth_dout
  port [:i_byp_lth, :scan_out] => :i_byp_lth_scanout

  instance :i_ccr_pipe_lth, ExuEctCtlMsffCtlMacroWidth28
  port :i_ccr_pipe_lth_din => [:i_ccr_pipe_lth, :din]
  port :l1clk_pm1 => [:i_ccr_pipe_lth, :l1clk]
  port :i_ccr_pipe_lth_scanin => [:i_ccr_pipe_lth, :scan_in]
  port :siclk => [:i_ccr_pipe_lth, :siclk]
  port :soclk => [:i_ccr_pipe_lth, :soclk]
  port [:i_ccr_pipe_lth, :dout] => :i_ccr_pipe_lth_dout
  port [:i_ccr_pipe_lth, :scan_out] => :i_ccr_pipe_lth_scanout

  instance :i_ccr_arch_lth, ExuEctCtlMsffCtlMacroWidth32
  port :i_ccr_arch_lth_din => [:i_ccr_arch_lth, :din]
  port :l1clk_pm1 => [:i_ccr_arch_lth, :l1clk]
  port :i_ccr_arch_lth_wmr_scanin => [:i_ccr_arch_lth, :scan_in]
  port :spc_aclk_wmr => [:i_ccr_arch_lth, :siclk]
  port :soclk => [:i_ccr_arch_lth, :soclk]
  port [:i_ccr_arch_lth, :dout] => :i_ccr_arch_lth_dout
  port [:i_ccr_arch_lth, :scan_out] => :i_ccr_arch_lth_wmr_scanout

  instance :i_tlu_lth, ExuEctCtlMsffCtlMacroWidth9
  port :i_tlu_lth_din => [:i_tlu_lth, :din]
  port :l1clk_pm2 => [:i_tlu_lth, :l1clk]
  port :i_tlu_lth_scanin => [:i_tlu_lth, :scan_in]
  port :siclk => [:i_tlu_lth, :siclk]
  port :soclk => [:i_tlu_lth, :soclk]
  port [:i_tlu_lth, :dout] => :i_tlu_lth_dout
  port [:i_tlu_lth, :scan_out] => :i_tlu_lth_scanout

  instance :i_yreg_mpipe_lth, ExuEctCtlMsffCtlMacroWidth5
  port :i_yreg_mpipe_lth_din => [:i_yreg_mpipe_lth, :din]
  port :l1clk_pm1 => [:i_yreg_mpipe_lth, :l1clk]
  port :i_yreg_mpipe_lth_scanin => [:i_yreg_mpipe_lth, :scan_in]
  port :siclk => [:i_yreg_mpipe_lth, :siclk]
  port :soclk => [:i_yreg_mpipe_lth, :soclk]
  port [:i_yreg_mpipe_lth, :dout] => :i_yreg_mpipe_lth_dout
  port [:i_yreg_mpipe_lth, :scan_out] => :i_yreg_mpipe_lth_scanout

  instance :i_yreg_spipe_lth, ExuEctCtlMsffCtlMacroWidth5
  port :i_yreg_spipe_lth_din => [:i_yreg_spipe_lth, :din]
  port :l1clk_pm1 => [:i_yreg_spipe_lth, :l1clk]
  port :i_yreg_spipe_lth_scanin => [:i_yreg_spipe_lth, :scan_in]
  port :siclk => [:i_yreg_spipe_lth, :siclk]
  port :soclk => [:i_yreg_spipe_lth, :soclk]
  port [:i_yreg_spipe_lth, :dout] => :i_yreg_spipe_lth_dout
  port [:i_yreg_spipe_lth, :scan_out] => :i_yreg_spipe_lth_scanout

  instance :fgu_tid_ff, ExuEctCtlMsffCtlMacroWidth6
  port :fgu_tid_ff_din => [:fgu_tid_ff, :din]
  port :l1clk => [:fgu_tid_ff, :l1clk]
  port :fgu_tid_ff_scanin => [:fgu_tid_ff, :scan_in]
  port :siclk => [:fgu_tid_ff, :siclk]
  port :soclk => [:fgu_tid_ff, :soclk]
  port [:fgu_tid_ff, :dout] => :fgu_tid_ff_dout
  port [:fgu_tid_ff, :scan_out] => :fgu_tid_ff_scanout

  instance :fcc_t0_ff, ExuEctCtlMsffCtlMacroWidth8
  port :fcc_nxt_t0 => [:fcc_t0_ff, :din]
  port :l1clk_pm1 => [:fcc_t0_ff, :l1clk]
  port :fcc_t0_ff_wmr_scanin => [:fcc_t0_ff, :scan_in]
  port :spc_aclk_wmr => [:fcc_t0_ff, :siclk]
  port :soclk => [:fcc_t0_ff, :soclk]
  port [:fcc_t0_ff, :dout] => :fcc_t0_ff_dout
  port [:fcc_t0_ff, :scan_out] => :fcc_t0_ff_wmr_scanout

  instance :fcc_t1_ff, ExuEctCtlMsffCtlMacroWidth8
  port :fcc_nxt_t1 => [:fcc_t1_ff, :din]
  port :l1clk_pm1 => [:fcc_t1_ff, :l1clk]
  port :fcc_t1_ff_wmr_scanin => [:fcc_t1_ff, :scan_in]
  port :spc_aclk_wmr => [:fcc_t1_ff, :siclk]
  port :soclk => [:fcc_t1_ff, :soclk]
  port [:fcc_t1_ff, :dout] => :fcc_t1_ff_dout
  port [:fcc_t1_ff, :scan_out] => :fcc_t1_ff_wmr_scanout

  instance :fcc_t2_ff, ExuEctCtlMsffCtlMacroWidth8
  port :fcc_nxt_t2 => [:fcc_t2_ff, :din]
  port :l1clk_pm1 => [:fcc_t2_ff, :l1clk]
  port :fcc_t2_ff_wmr_scanin => [:fcc_t2_ff, :scan_in]
  port :spc_aclk_wmr => [:fcc_t2_ff, :siclk]
  port :soclk => [:fcc_t2_ff, :soclk]
  port [:fcc_t2_ff, :dout] => :fcc_t2_ff_dout
  port [:fcc_t2_ff, :scan_out] => :fcc_t2_ff_wmr_scanout

  instance :fcc_t3_ff, ExuEctCtlMsffCtlMacroWidth8
  port :fcc_nxt_t3 => [:fcc_t3_ff, :din]
  port :l1clk_pm1 => [:fcc_t3_ff, :l1clk]
  port :fcc_t3_ff_wmr_scanin => [:fcc_t3_ff, :scan_in]
  port :spc_aclk_wmr => [:fcc_t3_ff, :siclk]
  port :soclk => [:fcc_t3_ff, :soclk]
  port [:fcc_t3_ff, :dout] => :fcc_t3_ff_dout
  port [:fcc_t3_ff, :scan_out] => :fcc_t3_ff_wmr_scanout

  instance :fcce_ff, ExuEctCtlMsffCtlMacroWidth4
  port :fcc_dec_d => [:fcce_ff, :din]
  port :l1clk_pm1 => [:fcce_ff, :l1clk]
  port :fcce_ff_scanin => [:fcce_ff, :scan_in]
  port :siclk => [:fcce_ff, :siclk]
  port :soclk => [:fcce_ff, :soclk]
  port [:fcce_ff, :dout] => :fcce_ff_dout
  port [:fcce_ff, :scan_out] => :fcce_ff_scanout

  instance :brcond_e_reg, ExuEctCtlMsffCtlMacroWidth4
  port :brcond_d => [:brcond_e_reg, :din]
  port :l1clk_pm1 => [:brcond_e_reg, :l1clk]
  port :brcond_e_reg_scanin => [:brcond_e_reg, :scan_in]
  port :siclk => [:brcond_e_reg, :siclk]
  port :soclk => [:brcond_e_reg, :soclk]
  port [:brcond_e_reg, :dout] => :brcond_e_reg_dout
  port [:brcond_e_reg, :scan_out] => :brcond_e_reg_scanout

  instance :ccreg_e, ExuEctCtlMsffCtlMacroWidth4
  port :cc_d => [:ccreg_e, :din]
  port :l1clk_pm1 => [:ccreg_e, :l1clk]
  port :ccreg_e_scanin => [:ccreg_e, :scan_in]
  port :siclk => [:ccreg_e, :siclk]
  port :soclk => [:ccreg_e, :soclk]
  port [:ccreg_e, :dout] => :ccreg_e_dout
  port [:ccreg_e, :scan_out] => :ccreg_e_scanout

  instance :cctype_reg, ExuEctCtlMsffCtlMacroWidth1
  port :cctype_reg_din => [:cctype_reg, :din]
  port :l1clk_pm1 => [:cctype_reg, :l1clk]
  port :cctype_reg_scanin => [:cctype_reg, :scan_in]
  port :siclk => [:cctype_reg, :siclk]
  port :soclk => [:cctype_reg, :soclk]
  port [:cctype_reg, :dout] => :cctype_reg_dout
  port [:cctype_reg, :scan_out] => :cctype_reg_scanout

  instance :misc_ff, ExuEctCtlMsffCtlMacroWidth4
  port :misc_ff_din => [:misc_ff, :din]
  port :l1clk_pm1 => [:misc_ff, :l1clk]
  port :misc_ff_scanin => [:misc_ff, :scan_in]
  port :siclk => [:misc_ff, :siclk]
  port :soclk => [:misc_ff, :soclk]
  port [:misc_ff, :dout] => :misc_ff_dout
  port [:misc_ff, :scan_out] => :misc_ff_scanout

  instance :spares, ExuEctCtlSpareCtlMacroNum6
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    tg_active <= (spc_core_running_status != lit(0, width: 4))
    ect_tg_clken <= ((pmen_lth_ | tg_active_lth) | mbi_run_lth)
    ect_ex_emb_clken <= ((((pmen_lth_ | mbi_run_lth) | pwr_e) | pwr_m) | pwr_b)
    ex_dw1_clken <= (((((((pmen_lth_ | mbi_run_lth) | dec_decode_d) | pwr_e) | pwr_m) | pwr_b) | pwr_w) | pwr_w_p1)
    ect_mbist_sel <= mbi_run_lth
    as_cin_d <= ((as_cin_set_d | (as_cin_ccr0_d & (~ccr_byp_data_b0))) | (as_cin_ccr1_d & ccr_byp_data_b0))
    wrxx_d <= (wrxx_raw_d & dec_decode_d)
    ect_rs2_imm_sel_d <= cat(
      rs2_imm_sel7_d, rs2_imm_sel6_d, rs2_imm_sel5_d, rs2_imm_sel4_d, rs2_imm_sel3_d, rs2_imm_sel2_d,
      rs2_imm_sel1_d, rs2_imm_sel0_d
    )
    i <= dec_inst_d
    _as_subtract_d_1 = (((((((((i[26] & (~i[25])) & i[19]) & i[18]) & (~i[17])) & i[16]) & i[15]) & (~i[7])) & (~i[6])) & (~i[5]))
    _as_subtract_d_2 = ((_as_subtract_d_1 & (~i[4])) | ((((((i[26] & (~i[25])) & i[19]) & (~i[18])) & (~i[17])) & (~i[16])) & i[14]))
    as_subtract_d <= (_as_subtract_d_2 | (((((i[26] & (~i[25])) & (~i[19])) & i[16]) & (~i[15])) & (~i[14])))
    _as_cc_d_3 = (((((((((i[26] & (~i[25])) & i[19]) & i[18]) & (~i[17])) & i[16]) & i[15]) & (~i[6])) & (~i[5])) & (~i[4]))
    as_cc_d <= (((_as_cc_d_3 & (~i[0])) | (((((i[26] & (~i[25])) & (~i[19])) & i[18]) & (~i[15])) & (~i[14]))) | (((((i[26] & (~i[25])) & i[19]) & (~i[18])) & (~i[17])) & (~i[16])))
    tas_cc_d <= (((((i[26] & (~i[25])) & i[19]) & (~i[18])) & (~i[17])) & (~i[16]))
    tas_tv_d <= ((((((i[26] & (~i[25])) & i[19]) & (~i[18])) & (~i[17])) & (~i[16])) & i[15])
    as_cin_set_d <= (_as_subtract_d_2 | ((((((i[26] & (~i[25])) & (~i[19])) & (~i[17])) & i[16]) & (~i[15])) & (~i[14])))
    as_cin_ccr0_d <= (((((i[26] & (~i[19])) & i[17]) & i[16]) & (~i[15])) & (~i[14]))
    as_cin_ccr1_d <= ((((((i[26] & (~i[25])) & (~i[19])) & i[17]) & (~i[16])) & (~i[15])) & (~i[14]))
    _logic_sel3_d_4 = (((((((((i[26] & i[19]) & i[18]) & i[16]) & i[15]) & i[14]) & (~i[8])) & i[7]) & i[6]) & (~i[5]))
    _logic_sel3_d_5 = (((_logic_sel3_d_4 & (~i[4])) | ((((i[26] & i[25]) & i[19]) & i[17]) & (~i[14]))) | ((((((i[26] & (~i[25])) & (~i[19])) & (~i[17])) & (~i[16])) & (~i[15])) & i[14]))
    _logic_sel3_d_6 = ((_logic_sel3_d_5 | (((((i[26] & (~i[25])) & (~i[19])) & (~i[17])) & i[16]) & i[15])) | ((((((i[26] & i[19]) & (~i[18])) & i[17]) & i[16]) & (~i[15])) & (~i[14])))
    _logic_sel3_d_7 = ((_logic_sel3_d_6 | (((((i[26] & i[19]) & i[17]) & i[16]) & i[15]) & i[14])) | (((((i[26] & (~i[25])) & (~i[19])) & (~i[17])) & i[15]) & (~i[14])))
    logic_sel3_d <= (_logic_sel3_d_7 | ((((~i[26]) & (~i[25])) & (~i[18])) & (~i[17])))
    _logic_sel2_d_8 = ((_logic_sel3_d_4 & (~i[4])) | ((((((i[26] & (~i[25])) & (~i[19])) & (~i[17])) & i[16]) & (~i[15])) & i[14]))
    _logic_sel2_d_9 = ((_logic_sel2_d_8 | ((((i[26] & i[25]) & i[19]) & i[17]) & (~i[14]))) | (((((i[26] & (~i[25])) & (~i[19])) & (~i[17])) & (~i[16])) & i[15]))
    logic_sel2_d <= (_logic_sel2_d_9 | (((((i[26] & (~i[25])) & (~i[19])) & (~i[17])) & i[15]) & (~i[14])))
    _logic_sel1_d_10 = (((((((i[26] & i[19]) & (~i[18])) & i[17]) & i[16]) & (~i[15])) & (~i[14])) | (((((i[26] & i[19]) & i[17]) & i[16]) & i[15]) & i[14]))
    logic_sel1_d <= ((_logic_sel1_d_10 | (((((i[26] & (~i[25])) & (~i[19])) & (~i[17])) & (~i[16])) & i[15])) | ((((~i[26]) & (~i[25])) & (~i[18])) & (~i[17])))
    logic_sel0_d <= (((((i[26] & (~i[25])) & (~i[19])) & (~i[17])) & i[16]) & i[15])
    lg_cc_d <= ((((((i[26] & (~i[25])) & (~i[19])) & i[18]) & (~i[15])) & i[14]) | (((((i[26] & (~i[25])) & (~i[19])) & i[18]) & (~i[17])) & i[15]))
    shift_sel6_d <= ((((((((i[26] & (~i[25])) & i[19]) & (~i[18])) & (~i[17])) & i[16]) & i[15]) & i[7]) | (((((((i[26] & (~i[25])) & i[19]) & (~i[18])) & (~i[17])) & i[16]) & i[14]) & i[7]))
    shift_sel5_d <= ((((((i[26] & (~i[25])) & i[19]) & (~i[18])) & (~i[17])) & i[16]) & i[15])
    shift_sel4_d <= (((((((i[26] & (~i[25])) & i[19]) & (~i[18])) & (~i[17])) & i[16]) & (~i[15])) & i[14])
    shift_sel3_d <= (((((((i[26] & (~i[25])) & i[19]) & (~i[17])) & i[16]) & i[15]) & i[14]) & i[7])
    shift_sel2_d <= (((((((i[26] & (~i[25])) & i[19]) & (~i[17])) & i[16]) & i[15]) & i[14]) & (~i[7]))
    shift_sel1_d <= (((((((i[26] & (~i[25])) & i[19]) & (~i[18])) & (~i[17])) & i[16]) & i[15]) & i[7])
    shift_sel0_d <= ((((((((i[26] & (~i[25])) & i[19]) & (~i[18])) & (~i[17])) & i[16]) & (~i[15])) & i[14]) & i[7])
    edgele_d <= (_as_cc_d_3 & i[1])
    _edge08_d_11 = (((((((((i[26] & (~i[25])) & i[19]) & i[18]) & (~i[17])) & i[16]) & i[15]) & (~i[7])) & (~i[5])) & (~i[4]))
    edge08_d <= ((_edge08_d_11 & (~i[3])) & (~i[2]))
    _edge16_d_12 = (((((((((i[26] & (~i[25])) & i[19]) & i[18]) & (~i[17])) & i[16]) & i[15]) & (~i[5])) & (~i[4])) & (~i[3]))
    edge16_d <= (_edge16_d_12 & i[2])
    edge32_d <= (_as_cc_d_3 & i[3])
    _array08_d_13 = (((((((((i[26] & (~i[25])) & i[19]) & i[18]) & (~i[17])) & i[16]) & (~i[6])) & i[4]) & (~i[3])) & (~i[2]))
    array08_d <= ((_array08_d_13 & (~i[1])) & (~i[0]))
    _array16_d_14 = (((((((((i[26] & (~i[25])) & i[19]) & i[18]) & (~i[17])) & i[16]) & (~i[6])) & (~i[5])) & i[4]) & (~i[3]))
    array16_d <= (_array16_d_14 & i[1])
    call_d <= ((~i[26]) & i[25])
    branch_d <= ((((~i[26]) & i[18]) | ((~i[26]) & i[17])) | ((~i[26]) & i[25]))
    mov_cond_d <= ((((((i[26] & i[19]) & i[17]) & i[16]) & i[15]) & i[14]) | ((((((i[26] & i[19]) & (~i[18])) & i[17]) & i[16]) & (~i[15])) & (~i[14])))
    bmask_d <= (((((((((i[26] & (~i[25])) & i[19]) & i[18]) & (~i[17])) & i[16]) & (~i[5])) & i[4]) & i[3]) & i[0])
    _alignaddress_d_15 = (((((((((i[26] & (~i[25])) & i[19]) & i[18]) & (~i[17])) & i[16]) & (~i[5])) & i[4]) & i[3]) & (~i[1]))
    alignaddress_d <= (_alignaddress_d_15 & (~i[0]))
    alignaddress_little_d <= (((((((((i[26] & (~i[25])) & i[19]) & i[18]) & (~i[17])) & i[16]) & (~i[5])) & i[4]) & i[3]) & i[1])
    mux_mdp_sel0_d <= ((((((i[26] & (~i[25])) & (~i[19])) & i[17]) & (~i[16])) & i[15]) & i[14])
    mux_mdp_sel1_d <= ((((((i[26] & (~i[25])) & (~i[19])) & i[17]) & (~i[16])) & i[15]) & (~i[14]))
    mux_mdp_sel2_d <= (((((i[26] & (~i[25])) & (~i[19])) & i[17]) & i[16]) & i[15])
    mux_mdp_sel3_d <= (((((((i[26] & (~i[25])) & i[19]) & (~i[18])) & (~i[17])) & i[16]) & (~i[15])) & (~i[14]))
    mux_mdp_sel4_d <= (((((i[26] & (~i[25])) & (~i[19])) & i[17]) & i[15]) & i[14])
    mux_mdp_sel5_d <= ((((((((i[26] & (~i[25])) & i[19]) & (~i[18])) & (~i[17])) & i[16]) & (~i[15])) & (~i[14])) | (((((i[26] & (~i[25])) & (~i[19])) & i[17]) & i[15]) & (~i[14])))
    tcc_d <= (((((((~i[25]) & i[19]) & i[18]) & i[17]) & (~i[16])) & i[15]) & (~i[14]))
    wrxx_raw_d <= (((((((i[26] & (~i[25])) & i[19]) & i[18]) & (~i[17])) & i[15]) & i[14]) | ((((((i[26] & (~i[25])) & i[19]) & i[18]) & (~i[17])) & (~i[16])) & (~i[14])))
    _address_d_16 = ((((i[25] & i[17]) & (~i[14])) | ((i[25] & (~i[17])) & i[14])) | ((i[25] & (~i[15])) & (~i[14])))
    _address_d_17 = (((_address_d_16 | ((~i[26]) & i[17])) | ((~i[26]) & i[18])) | ((((i[19] & i[18]) & i[17]) & (~i[16])) & (~i[15])))
    address_d <= ((_address_d_17 | (i[25] & (~i[19]))) | ((~i[26]) & i[25]))
    _exu_op_d_18 = ((((((((i[26] & (~i[25])) & (~i[17])) & i[16]) & i[15]) & (~i[7])) & (~i[6])) & (~i[5])) | ((((((i[26] & i[19]) & i[18]) & i[17]) & (~i[16])) & (~i[15])) & (~i[14])))
    _exu_op_d_19 = ((_exu_op_d_18 | (((((i[26] & i[19]) & i[17]) & i[16]) & i[15]) & i[14])) | (((((i[26] & (~i[18])) & i[17]) & i[16]) & (~i[15])) & (~i[14])))
    _exu_op_d_20 = ((_exu_op_d_19 | ((((~i[25]) & (~i[18])) & (~i[17])) & i[14])) | ((((i[26] & (~i[25])) & (~i[19])) & (~i[15])) & (~i[14])))
    _exu_op_d_21 = ((_exu_op_d_20 | ((((~i[25]) & (~i[18])) & (~i[17])) & i[15])) | (((i[26] & (~i[25])) & (~i[19])) & (~i[17])))
    exu_op_d <= ((_exu_op_d_21 | ((((~i[25]) & (~i[18])) & (~i[17])) & (~i[16]))) | ((((~i[26]) & (~i[25])) & (~i[18])) & (~i[17])))
    rs1_late_sel4_d <= ((((((i[19] & i[18]) & i[17]) & (~i[16])) & (~i[15])) & (~i[14])) | ((~i[26]) & i[25]))
    rs2_imm_sel0_d <= ((((~i[26]) & (~i[25])) & i[18]) & i[17])
    rs2_imm_sel1_d <= ((((~i[26]) & (~i[25])) & i[18]) & (~i[17]))
    rs2_imm_sel2_d <= ((((~i[26]) & (~i[25])) & (~i[18])) & i[17])
    rs2_imm_sel3_d <= ((~i[26]) & i[25])
    rs2_imm_sel4_d <= ((((~i[26]) & (~i[25])) & (~i[18])) & (~i[17]))
    rs2_imm_sel5_d <= ((((((i[26] & i[19]) & (~i[18])) & i[17]) & i[16]) & (~i[15])) & (~i[14]))
    rs2_imm_sel6_d <= (((((i[26] & i[19]) & i[17]) & i[16]) & i[15]) & i[14])
    _rs2_imm_sel7_d_22 = (((((((i[26] & (~i[18])) & i[17]) & i[16]) & i[15]) & (~i[14])) & i[8]) | (((((i[26] & (~i[25])) & i[18]) & (~i[16])) & (~i[14])) & i[8]))
    _rs2_imm_sel7_d_23 = ((_rs2_imm_sel7_d_22 | (((((i[26] & i[17]) & i[16]) & (~i[15])) & i[14]) & i[8])) | ((((((~i[25]) & i[19]) & i[18]) & i[17]) & (~i[15])) & i[8]))
    _rs2_imm_sel7_d_24 = ((_rs2_imm_sel7_d_23 | ((((i[26] & (~i[17])) & i[15]) & i[14]) & i[8])) | ((((i[26] & i[25]) & (~i[17])) & (~i[15])) & i[8]))
    rs2_imm_sel7_d <= ((_rs2_imm_sel7_d_24 | ((((i[26] & (~i[25])) & (~i[18])) & (~i[17])) & i[8])) | ((i[26] & (~i[19])) & i[8]))
    _rs2_imm_data_d_25 = ((((((i[18] & i[17]) & (~i[16])) & (~i[14])) & i[8]) | ((((~i[18]) & (~i[17])) & i[14]) & i[8])) | (((((~i[25]) & i[18]) & i[17]) & (~i[15])) & i[8]))
    _rs2_imm_data_d_26 = ((_rs2_imm_data_d_25 | ((((~i[25]) & (~i[17])) & i[15]) & i[8])) | ((((~i[17]) & (~i[15])) & (~i[14])) & i[8]))
    _rs2_imm_data_d_27 = (((_rs2_imm_data_d_26 | ((((~i[25]) & (~i[18])) & i[16]) & i[8])) | ((i[25] & i[14]) & i[8])) | (~i[26]))
    rs2_imm_data_d <= (_rs2_imm_data_d_27 | ((~i[19]) & i[8]))
    rm_late_sel0_d <= (((((((i[26] & (~i[25])) & i[19]) & (~i[18])) & (~i[17])) & (~i[16])) & i[14]) | (((((i[26] & (~i[25])) & (~i[19])) & i[16]) & (~i[15])) & (~i[14])))
    _rm_late_sel1_d_28 = (((((i[26] & i[25]) & (~i[15])) & i[14]) | (((i[26] & i[25]) & i[14]) & i[8])) | (((((((~i[25]) & i[19]) & i[18]) & i[17]) & (~i[16])) & i[15]) & (~i[14])))
    _rm_late_sel1_d_29 = ((_rm_late_sel1_d_28 | (((i[26] & i[25]) & i[14]) & (~i[7]))) | (((((~i[25]) & (~i[19])) & (~i[16])) & (~i[15])) & (~i[14])))
    _rm_late_sel1_d_30 = ((_rm_late_sel1_d_29 | ((((((~i[25]) & i[18]) & i[17]) & (~i[16])) & (~i[15])) & i[14])) | (((i[26] & i[25]) & i[14]) & (~i[6])))
    _rm_late_sel1_d_31 = ((_rm_late_sel1_d_30 | (((i[26] & i[25]) & i[14]) & i[5])) | (((i[26] & i[25]) & i[14]) & i[4]))
    _rm_late_sel1_d_32 = (_rm_late_sel1_d_31 | ((((((((~i[25]) & i[19]) & i[18]) & (~i[17])) & i[16]) & (~i[5])) & i[4]) & i[3]))
    _rm_late_sel1_d_33 = ((_rm_late_sel1_d_32 | (((i[26] & i[25]) & (~i[18])) & i[14])) | (((~i[26]) & (~i[25])) & i[17]))
    _rm_late_sel1_d_34 = (((_rm_late_sel1_d_33 | (((~i[26]) & (~i[25])) & i[18])) | ((i[26] & i[25]) & (~i[19]))) | ((((((i[26] & (~i[25])) & i[19]) & (~i[18])) & (~i[17])) & (~i[16])) & (~i[14])))
    rm_late_sel1_d <= ((_rm_late_sel1_d_34 | (((i[26] & i[25]) & (~i[17])) & (~i[15]))) | (((i[26] & i[25]) & (~i[16])) & i[14]))
    rm_late_sel2_d <= (((((((i[26] & (~i[25])) & i[19]) & (~i[18])) & (~i[17])) & i[16]) & i[15]) | ((((((i[26] & (~i[25])) & i[19]) & (~i[18])) & (~i[17])) & i[16]) & i[14]))
    _rm_early_sel0_d_35 = (((_logic_sel3_d_4 & (~i[4])) | ((((i[26] & i[25]) & i[19]) & i[17]) & (~i[14]))) | ((((i[26] & (~i[25])) & (~i[19])) & (~i[17])) & i[14]))
    _rm_early_sel0_d_36 = (_rm_early_sel0_d_35 | ((((((i[26] & i[19]) & (~i[18])) & i[17]) & i[16]) & (~i[15])) & (~i[14])))
    _rm_early_sel0_d_37 = ((_rm_early_sel0_d_36 | (((((i[26] & i[19]) & i[17]) & i[16]) & i[15]) & i[14])) | ((((i[26] & (~i[25])) & (~i[19])) & (~i[17])) & i[15]))
    rm_early_sel0_d <= (_rm_early_sel0_d_37 | ((((~i[26]) & (~i[25])) & (~i[18])) & (~i[17])))
    rm_early_sel1_d <= _array16_d_14
    rm_early_sel2_d <= (((((((i[26] & (~i[25])) & i[19]) & (~i[18])) & (~i[17])) & i[16]) & (~i[15])) & (~i[14]))
    rm_early_sel4_d <= (_as_subtract_d_1 & (~i[4]))
    misalign_d <= ((((((~i[25]) & i[19]) & i[18]) & i[17]) & (~i[16])) & (~i[15]))
    ls_special_sel_d <= ((_logic_sel3_d_4 & (~i[4])) | ((((i[26] & i[25]) & i[19]) & i[17]) & (~i[14])))
    _cmov_d_38 = (((((((((i[26] & i[19]) & i[18]) & (~i[17])) & i[16]) & (~i[15])) & i[14]) & (~i[4])) & (~i[0])) | ((((((((i[26] & i[19]) & i[18]) & (~i[17])) & i[16]) & (~i[15])) & i[14]) & (~i[4])) & (~i[1])))
    cmov_d <= ((_cmov_d_38 | ((((((i[26] & i[19]) & (~i[18])) & i[17]) & i[16]) & (~i[15])) & (~i[14]))) | (((((i[26] & i[19]) & i[17]) & i[16]) & i[15]) & i[14]))
    _regop_d_39 = (((((((((i[26] & i[19]) & i[18]) & (~i[17])) & i[16]) & (~i[15])) & i[14]) & (~i[4])) & i[2]) & (~i[0]))
    _regop_d_40 = (((((((((i[26] & i[19]) & i[18]) & (~i[17])) & i[16]) & (~i[15])) & i[14]) & (~i[4])) & i[2]) & (~i[1]))
    regop_d <= (((_regop_d_39 | _regop_d_40) | ((((~i[26]) & (~i[25])) & i[18]) & i[17])) | (((((i[26] & i[19]) & i[17]) & i[16]) & i[15]) & i[14]))
    specbr_d <= ((((~i[26]) & (~i[25])) & i[18]) | (((~i[26]) & (~i[25])) & i[17]))
    callclass_d <= (((((i[19] & i[18]) & i[17]) & (~i[16])) & (~i[15])) | ((~i[26]) & i[25]))
    _movcc_d_41 = (((((((((i[26] & i[19]) & i[18]) & (~i[17])) & i[16]) & (~i[15])) & i[14]) & (~i[4])) & (~i[2])) & (~i[0]))
    _movcc_d_42 = (((((((((i[26] & i[19]) & i[18]) & (~i[17])) & i[16]) & (~i[15])) & i[14]) & (~i[4])) & (~i[2])) & (~i[1]))
    movcc_d <= ((_movcc_d_41 | _movcc_d_42) | ((((((i[26] & i[19]) & (~i[18])) & i[17]) & i[16]) & (~i[15])) & (~i[14])))
    movr_d <= ((_regop_d_39 | _regop_d_40) | (((((i[26] & i[19]) & i[17]) & i[16]) & i[15]) & i[14]))
    _br_or_tcc_d_43 = ((((((((~i[25]) & i[19]) & i[18]) & i[17]) & (~i[16])) & i[15]) & (~i[14])) | (((~i[26]) & (~i[25])) & i[18]))
    br_or_tcc_d <= (_br_or_tcc_d_43 | (((~i[26]) & (~i[25])) & i[17]))
    bcc_d <= ((((~i[26]) & (~i[25])) & i[18]) & (~i[17]))
    bpcc_d <= ((((~i[26]) & (~i[25])) & (~i[18])) & i[17])
    fmov_d <= ((_movcc_d_41 | _movcc_d_42) | (((((((~i[25]) & i[19]) & i[18]) & i[17]) & (~i[16])) & i[15]) & (~i[14])))
    imov_d <= ((((((i[26] & i[19]) & (~i[18])) & i[17]) & i[16]) & (~i[15])) & (~i[14]))
    fp_d <= (((((~i[26]) & (~i[25])) & i[19]) & i[18]) | ((((~i[26]) & (~i[25])) & i[19]) & i[17]))
    two_cycle_d <= (((((i[26] & i[25]) & i[19]) & i[17]) & (~i[14])) | ((((((i[26] & i[25]) & (~i[19])) & (~i[17])) & i[16]) & i[15]) & i[14]))
    ect_logic_sel_d <= cat(logic_sel3_d, logic_sel2_d, logic_sel1_d, logic_sel0_d)
    ect_shift_sel_d <= cat(
      shift_sel6_d, shift_sel5_d, shift_sel4_d, shift_sel3_d, shift_sel2_d, shift_sel1_d,
      shift_sel0_d
    )
    ect_as_clip_e_ <= (~(alignaddress_e | ect_alignaddress_little_e))
    address_e_in <= (address_e & dec_valid_e)
    br_special_sel_e <= (branch_e & exu_rs1_data_e[47])
    two_cycle_e_in <= (dec_valid_e & two_cycle_e)
    fgu_valid_b <= (fgu_exu_w_vld_fx5 & (~(fgu_irf_w_addr_fx5 == lit(0, width: 5))))
    lsu_valid_w2 <= ((lsu_exu_ld_w & (dec_thread_group == tid_lth_w2)) & (~(ect_rd_lth_w2 == lit(0, width: 5))))
    _ect_valid_in_w2_44 = ((lsu_exu_ld_vld_w & (dec_thread_group == tid_lth_w2)) & (~(ect_rd_lth_w2 == lit(0, width: 5))))
    ect_valid_in_w2 <= (_ect_valid_in_w2_44 & (~ect_mbist_sel))
    valid_in_d <= ((exu_op_d & (~(dec_inst_d[24..20] == lit(0, width: 5)))) | call_d)
    valid_in_e <= valid_out_e
    valid_in_m <= (((valid_lth_m & (~dec_flush_m)) & (~exu_ecc_m)) & (~address_error_m))
    _valid_in_b_45 = (((((valid_lth_b & (~dec_flush_b)) & (~tlu_flush_exu_b)) & (~tof_b)) & (~misalign_b)) & (~ect_mbist_sel))
    valid_in_b <= ((_valid_in_b_45 | (fgu_valid_b & (~ect_mbist_sel))) | mbi_irf_write_en_p1)
    _ect_tid_in_b_46 = ((((~ect_mbist_sel) & fgu_exu_w_vld_fx5).replicate(2) & fgu_result_tid_fx5) | (((~ect_mbist_sel) & (~fgu_exu_w_vld_fx5)).replicate(2) & tid_lth_b))
    ect_tid_in_b <= (_ect_tid_in_b_46 | (ect_mbist_sel.replicate(2) & mbi_addr_p1[6..5]))
    rd_in_d <= (((~two_cycle_e_in).replicate(5) & dec_inst_rd_d) | (two_cycle_e_in.replicate(5) & inst_rs3_d))
    rd_in_m <= rd_lth_m
    _ect_rd_in_b_47 = ((((~ect_mbist_sel) & fgu_valid_b).replicate(5) & fgu_irf_w_addr_fx5) | (((~ect_mbist_sel) & (~fgu_valid_b)).replicate(5) & rd_lth_b))
    ect_rd_in_b <= (_ect_rd_in_b_47 | (ect_mbist_sel.replicate(5) & mbi_addr_p1[4..0]))
    rs1_valid_d <= (((cat(rs1_byp_early, ect_rs1_late_sel_d_2_2, rs1_e_cmp) == lit(0, width: 3)) & rs1_rd_en_d) & (~two_cycle_e_in))
    rs2_valid_d <= (((ect_rs2_late_sel_d == lit(0, width: 4)) & rs2_rd_en_d) & (~two_cycle_e_in))
    _rs3_valid_d_48 = (cat(ect_rs3_late_sel_d_3_3, ect_rs3_late_sel_d_2_2, ect_rs3_late_sel_d_1_1) == lit(0, width: 3))
    rs3_valid_d <= (_rs3_valid_d_48 & rs3_rd_en_d)
    ect_rs3_addr_e <= rd_lth_e
    _movcc_true_e_49 = (((dec_cmov_z00_e & (~edp_br_flag_e[0])) & (~edp_br_flag_e[1])) | ((dec_cmov_z01_e & (~edp_br_flag_e[0])) & edp_br_flag_e[1]))
    movcc_true_e <= (_movcc_true_e_49 | ((dec_cmov_z10_e & edp_br_flag_e[0]) & (~edp_br_flag_e[1])))
    valid_out_e <= ((((valid_lth_e & dec_valid_e) & (~(mov_cond_e & (~movcc_true_e)))) & (~tas_tv_overflow_e)) & (~misalign_error_e))
    raw_valid_out_e <= ((valid_lth_e & dec_valid_e) & (~(mov_cond_e & (~movcc_true_e))))
    rs1_e_cmp <= ((raw_valid_out_e & (ect_tid_lth_e == tid_lth_d)) & (rd_lth_e == inst_rs1_d))
    rs1_m_cmp <= ((valid_lth_m & (tid_lth_m == tid_lth_d)) & (rd_lth_m == inst_rs1_d))
    rs1_b_cmp <= ((valid_lth_b & (tid_lth_b == tid_lth_d)) & (rd_lth_b == inst_rs1_d))
    rs1_w_cmp <= ((ect_valid_lth_w & (ect_tid_lth_w == tid_lth_d)) & (ect_rd_lth_w == inst_rs1_d))
    rs1_w2_cmp <= ((lsu_valid_w2 & (ect_tid_lth_w2 == tid_lth_d)) & (ect_rd_lth_w2 == inst_rs1_d))
    rs1_w_plus1_cmp <= ((valid_lth_w_plus1 & (tid_lth_w_plus1 == tid_lth_d)) & (rd_lth_w_plus1 == inst_rs1_d))
    rs1_w2_plus1_cmp <= ((valid_lth_w2_plus1 & (tid_lth_w2_plus1 == tid_lth_d)) & (rd_lth_w2_plus1 == inst_rs1_d))
    rs2_e_cmp <= ((raw_valid_out_e & (ect_tid_lth_e == tid_lth_d)) & (rd_lth_e == inst_rs2_d))
    rs2_m_cmp <= ((valid_lth_m & (tid_lth_m == tid_lth_d)) & (rd_lth_m == inst_rs2_d))
    rs2_b_cmp <= ((valid_lth_b & (tid_lth_b == tid_lth_d)) & (rd_lth_b == inst_rs2_d))
    rs2_w_cmp <= ((ect_valid_lth_w & (ect_tid_lth_w == tid_lth_d)) & (ect_rd_lth_w == inst_rs2_d))
    rs2_w2_cmp <= ((lsu_valid_w2 & (ect_tid_lth_w2 == tid_lth_d)) & (ect_rd_lth_w2 == inst_rs2_d))
    rs2_w_plus1_cmp <= ((valid_lth_w_plus1 & (tid_lth_w_plus1 == tid_lth_d)) & (rd_lth_w_plus1 == inst_rs2_d))
    rs2_w2_plus1_cmp <= ((valid_lth_w2_plus1 & (tid_lth_w2_plus1 == tid_lth_d)) & (rd_lth_w2_plus1 == inst_rs2_d))
    rs3_e_cmp <= ((raw_valid_out_e & (ect_tid_lth_e == tid_lth_d)) & (rd_lth_e == inst_rs3_d))
    rs3_m_cmp <= ((valid_lth_m & (tid_lth_m == tid_lth_d)) & (rd_lth_m == inst_rs3_d))
    rs3_b_cmp <= ((valid_lth_b & (tid_lth_b == tid_lth_d)) & (rd_lth_b == inst_rs3_d))
    rs3_w_cmp <= ((ect_valid_lth_w & (ect_tid_lth_w == tid_lth_d)) & (ect_rd_lth_w == inst_rs3_d))
    rs3_w2_cmp <= ((lsu_valid_w2 & (ect_tid_lth_w2 == tid_lth_d)) & (ect_rd_lth_w2 == inst_rs3_d))
    rs3_w_plus1_cmp <= ((valid_lth_w_plus1 & (tid_lth_w_plus1 == tid_lth_d)) & (rd_lth_w_plus1 == inst_rs3_d))
    rs3_w2_plus1_cmp <= ((valid_lth_w2_plus1 & (tid_lth_w2_plus1 == tid_lth_d)) & (rd_lth_w2_plus1 == inst_rs3_d))
    _rs1_l_cmp_50 = ((lsu_exu_ld_b & (lsu_exu_tid_b == cat(dec_thread_group, tid_lth_d))) & (lsu_exu_rd_b == inst_rs1_d))
    rs1_l_cmp <= (_rs1_l_cmp_50 & (~(lsu_exu_rd_b == lit(0, width: 5))))
    _rs2_l_cmp_51 = ((lsu_exu_ld_b & (lsu_exu_tid_b == cat(dec_thread_group, tid_lth_d))) & (lsu_exu_rd_b == inst_rs2_d))
    rs2_l_cmp <= (_rs2_l_cmp_51 & (~(lsu_exu_rd_b == lit(0, width: 5))))
    _rs3_l_cmp_52 = ((lsu_exu_ld_b & (lsu_exu_tid_b == cat(dec_thread_group, tid_lth_d))) & (lsu_exu_rd_b == inst_rs3_d))
    rs3_l_cmp <= (_rs3_l_cmp_52 & (~(lsu_exu_rd_b == lit(0, width: 5))))
    rs1_byp_early <= (((((rs1_m_cmp | rs1_b_cmp) | rs1_w_cmp) | rs1_w2_cmp) | rs1_w_plus1_cmp) | rs1_w2_plus1_cmp)
    rs2_byp_early <= (((((rs2_m_cmp | rs2_b_cmp) | rs2_w_cmp) | rs2_w2_cmp) | rs2_w_plus1_cmp) | rs2_w2_plus1_cmp)
    rs3_byp_early <= (((((rs3_m_cmp | rs3_b_cmp) | rs3_w_cmp) | rs3_w2_cmp) | rs3_w_plus1_cmp) | rs3_w2_plus1_cmp)
    ccr_data_e <= ((as_cc_e.replicate(8) & as_cc) | (lg_cc_e.replicate(8) & lg_cc))
    ccr_data_b <= (((~fgu_ccr_valid_b).replicate(8) & ccr_data_lth_b) | (fgu_ccr_valid_b.replicate(8) & cat(fgu_exu_xcc_fx5, lit(0, width: 2), fgu_exu_icc_fx5)))
    fgu_ccr_valid_b <= (fgu_exu_cc_vld_fx5 & fgu_exu_w_vld_fx5)
    ccr_valid_in_d <= (as_cc_d | lg_cc_d)
    ccr_valid_in_e <= ccr_valid_out_e
    ccr_valid_in_m <= (((ccr_valid_lth_m & (~dec_flush_m)) & (~exu_ecc_m)) & (~address_error_m))
    ccr_valid_in_b <= (((((ccr_valid_lth_b & (~dec_flush_b)) & (~tlu_flush_exu_b)) & (~tof_b)) & (~misalign_b)) | fgu_ccr_valid_b)
    wr_ccr_w_tid0 <= (ccr_valid_lth_w & (ect_tid_lth_w == lit(0, width: 2)))
    wr_ccr_w_tid1 <= (ccr_valid_lth_w & (ect_tid_lth_w == lit(1, width: 2)))
    wr_ccr_w_tid2 <= (ccr_valid_lth_w & (ect_tid_lth_w == lit(2, width: 2)))
    wr_ccr_w_tid3 <= (ccr_valid_lth_w & (ect_tid_lth_w == lit(3, width: 2)))
    wr_ccr_tlu0 <= (tlu_ccr_cwp_valid & (tlu_ccr_cwp_tid == lit(0, width: 2)))
    wr_ccr_tlu1 <= (tlu_ccr_cwp_valid & (tlu_ccr_cwp_tid == lit(1, width: 2)))
    wr_ccr_tlu2 <= (tlu_ccr_cwp_valid & (tlu_ccr_cwp_tid == lit(2, width: 2)))
    wr_ccr_tlu3 <= (tlu_ccr_cwp_valid & (tlu_ccr_cwp_tid == lit(3, width: 2)))
    wr_ccr_asi0 <= (rml_rng_wt_ccr_ctl & (rng_tid == lit(0, width: 2)))
    wr_ccr_asi1 <= (rml_rng_wt_ccr_ctl & (rng_tid == lit(1, width: 2)))
    wr_ccr_asi2 <= (rml_rng_wt_ccr_ctl & (rng_tid == lit(2, width: 2)))
    wr_ccr_asi3 <= (rml_rng_wt_ccr_ctl & (rng_tid == lit(3, width: 2)))
    _arch_ccr_tid0_in_53 = (((wr_ccr_w_tid0.replicate(8) & ccr_data_lth_w) | (wr_ccr_tlu0.replicate(8) & tlu_ccr)) | (wr_ccr_asi0.replicate(8) & edp_rng_in_ff))
    arch_ccr_tid0_in <= (_arch_ccr_tid0_in_53 | ((((~wr_ccr_w_tid0) & (~wr_ccr_tlu0)) & (~wr_ccr_asi0)).replicate(8) & arch_ccr_tid0_lth))
    _arch_ccr_tid1_in_54 = (((wr_ccr_w_tid1.replicate(8) & ccr_data_lth_w) | (wr_ccr_tlu1.replicate(8) & tlu_ccr)) | (wr_ccr_asi1.replicate(8) & edp_rng_in_ff))
    arch_ccr_tid1_in <= (_arch_ccr_tid1_in_54 | ((((~wr_ccr_w_tid1) & (~wr_ccr_tlu1)) & (~wr_ccr_asi1)).replicate(8) & arch_ccr_tid1_lth))
    _arch_ccr_tid2_in_55 = (((wr_ccr_w_tid2.replicate(8) & ccr_data_lth_w) | (wr_ccr_tlu2.replicate(8) & tlu_ccr)) | (wr_ccr_asi2.replicate(8) & edp_rng_in_ff))
    arch_ccr_tid2_in <= (_arch_ccr_tid2_in_55 | ((((~wr_ccr_w_tid2) & (~wr_ccr_tlu2)) & (~wr_ccr_asi2)).replicate(8) & arch_ccr_tid2_lth))
    _arch_ccr_tid3_in_56 = (((wr_ccr_w_tid3.replicate(8) & ccr_data_lth_w) | (wr_ccr_tlu3.replicate(8) & tlu_ccr)) | (wr_ccr_asi3.replicate(8) & edp_rng_in_ff))
    arch_ccr_tid3_in <= (_arch_ccr_tid3_in_56 | ((((~wr_ccr_w_tid3) & (~wr_ccr_tlu3)) & (~wr_ccr_asi3)).replicate(8) & arch_ccr_tid3_lth))
    ccr_valid_out_e <= ((ccr_valid_lth_e & dec_valid_e) & (~tas_tv_overflow_e))
    ccr_e_cmp <= (ccr_valid_lth_e & (tid_lth_d == ect_tid_lth_e))
    ccr_m_cmp <= (ccr_valid_lth_m & (tid_lth_d == tid_lth_m))
    ccr_b_cmp <= (ccr_valid_lth_b & (tid_lth_d == tid_lth_b))
    ccr_w_cmp <= (ccr_valid_lth_w & (tid_lth_d == ect_tid_lth_w))
    ccr_sel_e <= ccr_e_cmp
    ccr_sel_m <= ccr_m_cmp
    ccr_sel_b <= ((~ccr_m_cmp) & ccr_b_cmp)
    ccr_sel_w <= (((~ccr_m_cmp) & (~ccr_b_cmp)) & ccr_w_cmp)
    ccr_sel_a0 <= ((((~ccr_m_cmp) & (~ccr_b_cmp)) & (~ccr_w_cmp)) & (tid_lth_d == lit(0, width: 2)))
    ccr_sel_a1 <= ((((~ccr_m_cmp) & (~ccr_b_cmp)) & (~ccr_w_cmp)) & (tid_lth_d == lit(1, width: 2)))
    ccr_sel_a2 <= ((((~ccr_m_cmp) & (~ccr_b_cmp)) & (~ccr_w_cmp)) & (tid_lth_d == lit(2, width: 2)))
    ccr_sel_a3 <= ((((~ccr_m_cmp) & (~ccr_b_cmp)) & (~ccr_w_cmp)) & (tid_lth_d == lit(3, width: 2)))
    _exu_ccr_byp_data0_57 = (((ccr_sel_m.replicate(8) & ccr_data_lth_m) | (ccr_sel_b.replicate(8) & ccr_data_lth_b)) | (ccr_sel_w.replicate(8) & ccr_data_lth_w))
    _exu_ccr_byp_data0_58 = ((_exu_ccr_byp_data0_57 | (ccr_sel_a0.replicate(8) & arch_ccr_tid0_lth)) | (ccr_sel_a1.replicate(8) & arch_ccr_tid1_lth))
    exu_ccr_byp_data0 <= ((_exu_ccr_byp_data0_58 | (ccr_sel_a2.replicate(8) & arch_ccr_tid2_lth)) | (ccr_sel_a3.replicate(8) & arch_ccr_tid3_lth))
    _exu_ccr_byp_data1_59 = ((ccr_sel_e.replicate(8) & ccr_data_e) | (((~ccr_sel_e) & ccr_sel_m).replicate(8) & ccr_data_lth_m))
    _exu_ccr_byp_data1_60 = ((_exu_ccr_byp_data1_59 | (((~ccr_sel_e) & ccr_sel_b).replicate(8) & ccr_data_lth_b)) | (((~ccr_sel_e) & ccr_sel_w).replicate(8) & ccr_data_lth_w))
    _exu_ccr_byp_data1_61 = ((_exu_ccr_byp_data1_60 | (((~ccr_sel_e) & ccr_sel_a0).replicate(8) & arch_ccr_tid0_lth)) | (((~ccr_sel_e) & ccr_sel_a1).replicate(8) & arch_ccr_tid1_lth))
    exu_ccr_byp_data1 <= ((_exu_ccr_byp_data1_61 | (((~ccr_sel_e) & ccr_sel_a2).replicate(8) & arch_ccr_tid2_lth)) | (((~ccr_sel_e) & ccr_sel_a3).replicate(8) & arch_ccr_tid3_lth))
    ccr_byp_data_b0 <= (((~dec_valid_e) & exu_ccr_byp_data0[0]) | (dec_valid_e & exu_ccr_byp_data1[0]))
    ccr_byp_data_b1 <= (((~dec_valid_e) & exu_ccr_byp_data0[1]) | (dec_valid_e & exu_ccr_byp_data1[1]))
    ccr_byp_data_b3 <= (((~dec_valid_e) & exu_ccr_byp_data0[3]) | (dec_valid_e & exu_ccr_byp_data1[3]))
    exu_ccr0 <= arch_ccr_tid0_lth
    exu_ccr1 <= arch_ccr_tid1_lth
    exu_ccr2 <= arch_ccr_tid2_lth
    exu_ccr3 <= arch_ccr_tid3_lth
    _ect_rng_ccr_data_62 = (((rng_tid == lit(0, width: 2)).replicate(8) & arch_ccr_tid0_lth) | ((rng_tid == lit(1, width: 2)).replicate(8) & arch_ccr_tid1_lth))
    ect_rng_ccr_data <= ((_ect_rng_ccr_data_62 | ((rng_tid == lit(2, width: 2)).replicate(8) & arch_ccr_tid2_lth)) | ((rng_tid == lit(3, width: 2)).replicate(8) & arch_ccr_tid3_lth))
    trap_taken_e <= ((dec_valid_e & tcc_e) & tcc_taken_e)
    exu_tcc_m <= trap_taken_m_lth
    ms_icc_in <= (ccr_byp_data_b3 ^ ccr_byp_data_b1)
    tas_tv_overflow_e <= ((dec_valid_e & tas_tv_e) & as_cc_1_1)
    tas_tv_overflow_m_in <= (tas_tv_overflow_m_lth & (~dec_flush_m))
    exu_tof_m <= tas_tv_overflow_m_lth
    normal_va_hole_m_ <= (edp_address_m[16..1] == edp_address_m[0].replicate(16))
    special_ls_va_hole_m_ <= (edp_rd_ff_m[16..1] == edp_rd_ff_m[0].replicate(16))
    special_br_va_hole_m_ <= (((edp_address_m[16..1] == lit(1, width: 16)) & (~edp_address_m[0])) | ((edp_address_m[16..1] == lit(0, width: 16)) & edp_address_m[0]))
    va_hole_m <= (((ls_special_sel_m & (~special_ls_va_hole_m_)) | (br_special_sel_m & (~special_br_va_hole_m_))) | (((~ls_special_sel_m) & (~br_special_sel_m)) & (~normal_va_hole_m_)))
    exu_lsu_va_error_m <= ((va_hole_m & address_m) & (~pstate_am_m))
    exu_oor_va_m <= (va_hole_m & address_m)
    address_error_m <= (((va_hole_m & address_m) & (~pstate_am_m)) & (~itlb_bypass_m))
    misalign_error_e <= ((misalign_e & dec_valid_e) & (edp_add_data_e_b1 | edp_add_data_e_b0))
    misalign_error_m_in <= (ect_misaligned_error_m & (~dec_flush_m))
    exu_misalign_m <= ect_misaligned_error_m
    _pstate_am_d_63 = ((tlu_pstate_am[0] & (tid_lth_d == lit(0, width: 2))) | (tlu_pstate_am[1] & (tid_lth_d == lit(1, width: 2))))
    pstate_am_d <= ((_pstate_am_d_63 | (tlu_pstate_am[2] & (tid_lth_d == lit(2, width: 2)))) | (tlu_pstate_am[3] & (tid_lth_d == lit(3, width: 2))))
    yreg_mwr_valid_em3_in <= (dec_valid_e & (exu_mdp_mux_sel_e[0] | exu_mdp_mux_sel_e[1]))
    yreg_mwr_valid_em2_in <= ((yreg_mwr_valid_em2_lth & (~dec_flush_m)) & (~exu_ecc_m))
    yreg_mwr_valid_em1_in <= ((yreg_mwr_valid_em1_lth & (~dec_flush_b)) & (~tlu_flush_exu_b))
    yreg_mwr_valid_e_in <= yreg_mwr_valid_e_lth
    yreg_mwr_valid_m_in <= yreg_mwr_valid_m_lth
    yreg_swr_valid_e_in <= (dec_valid_e & exu_mdp_mux_sel_e[3])
    yreg_swr_valid_m_in <= ((yreg_swr_valid_m_lth & (~dec_flush_m)) & (~exu_ecc_m))
    yreg_wr_valid_b_in <= (yreg_mwr_valid_b_lth | ((yreg_swr_valid_b_lth & (~dec_flush_b)) & (~tlu_flush_exu_b)))
    lrmask_e <= (lmask_e & rmask_e)
    lmask_le8 <= cat(
      lit(1, width: 1), lmask_e_1_1, lmask_e_2_2, lmask_e_3_3, lmask_e_4_4, lmask_e_5_5, lmask_e_6_6,
      lmask_e_7_7
    )
    lmask_le16 <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(1, width: 1),
      lmask_e_1_1, lmask_e_2_2, lmask_e_3_3
    )
    lmask_le32 <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(1, width: 1), lmask_e_1_1
    )
    lrmask_le8 <= cat(
      lrmask_e[0], lrmask_e[1], lrmask_e[2], lrmask_e[3], lrmask_e[4], lrmask_e[5], lrmask_e[6],
      lrmask_e[7]
    )
    lrmask_le16 <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lrmask_e[0],
      lrmask_e[1], lrmask_e[2], lrmask_e[3]
    )
    lrmask_le32 <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lrmask_e[0], lrmask_e[1]
    )
    _ect_edge_lmask_e_64 = ((((~edgele_e).replicate(8) & lmask_e) | ((edgele_e & edge08_e).replicate(8) & lmask_le8)) | ((edgele_e & edge16_e).replicate(8) & lmask_le16))
    ect_edge_lmask_e <= (_ect_edge_lmask_e_64 | ((edgele_e & edge32_e).replicate(8) & lmask_le32))
    _ect_edge_lrmask_e_65 = ((((~edgele_e).replicate(8) & lrmask_e) | ((edgele_e & edge08_e).replicate(8) & lrmask_le8)) | ((edgele_e & edge16_e).replicate(8) & lrmask_le16))
    ect_edge_lrmask_e <= (_ect_edge_lrmask_e_65 | ((edgele_e & edge32_e).replicate(8) & lrmask_le32))
    _cctype_d_66 = ((imov_d.replicate(3) & cat(i[13], i[7..6])) | (fmov_d.replicate(3) & cat((i[8] | tcc_d), i[7..6])))
    cctype_d <= ((_cctype_d_66 | (bpcc_d.replicate(3) & cat((~fp_d), i[16..15]))) | (bcc_d.replicate(3) & cat((~fp_d), lit(0, width: 2))))
    brcond_d <= (((movcc_d.replicate(4) & i[12..9]) | (movr_d.replicate(4) & cat(lit(0, width: 1), i[7..5]))) | (br_or_tcc_d.replicate(4) & i[23..20]))
    fcc_cw_valid <= fgu_cmp_fcc_vld_fx3
    sel_ct0 <= (fgu_cmp_fcc_tid_fx3 == cat(dec_thread_group, lit(0, width: 2)))
    sel_ct1 <= (fgu_cmp_fcc_tid_fx3 == cat(dec_thread_group, lit(1, width: 2)))
    sel_ct2 <= (fgu_cmp_fcc_tid_fx3 == cat(dec_thread_group, lit(2, width: 2)))
    sel_ct3 <= (fgu_cmp_fcc_tid_fx3 == cat(dec_thread_group, lit(3, width: 2)))
    fcc_cw_t0 <= (sel_ct0.replicate(4) & fcc_cw_valid)
    fcc_cw_t1 <= (sel_ct1.replicate(4) & fcc_cw_valid)
    fcc_cw_t2 <= (sel_ct2.replicate(4) & fcc_cw_valid)
    fcc_cw_t3 <= (sel_ct3.replicate(4) & fcc_cw_valid)
    fcc_lw_valid <= (lsu_fgu_fld_vld_w.replicate(2) & fgu_fld_fcc_vld_fx3)
    sel_lt0 <= (fgu_fld_fcc_tid_fx3 == cat(dec_thread_group, lit(0, width: 2)))
    sel_lt1 <= (fgu_fld_fcc_tid_fx3 == cat(dec_thread_group, lit(1, width: 2)))
    sel_lt2 <= (fgu_fld_fcc_tid_fx3 == cat(dec_thread_group, lit(2, width: 2)))
    sel_lt3 <= (fgu_fld_fcc_tid_fx3 == cat(dec_thread_group, lit(3, width: 2)))
    fcc_lw_t0 <= (sel_lt0.replicate(2) & fcc_lw_valid)
    fcc_lw_t1 <= (sel_lt1.replicate(2) & fcc_lw_valid)
    fcc_lw_t2 <= (sel_lt2.replicate(2) & fcc_lw_valid)
    fcc_lw_t3 <= (sel_lt3.replicate(2) & fcc_lw_valid)
    _t0_data_in_67 = ((fcc_lw_t0[1].replicate(2) & fgu_fld_fcc_fx3[7..6]) | (fcc_cw_t0[3].replicate(2) & fgu_cmp_fcc_fx3))
    _t0_data_in_68 = ((fcc_lw_t0[1].replicate(2) & fgu_fld_fcc_fx3[5..4]) | (fcc_cw_t0[2].replicate(2) & fgu_cmp_fcc_fx3))
    _t0_data_in_69 = ((fcc_lw_t0[1].replicate(2) & fgu_fld_fcc_fx3[3..2]) | (fcc_cw_t0[1].replicate(2) & fgu_cmp_fcc_fx3))
    _t0_data_in_70 = ((fcc_lw_t0[0].replicate(2) & fgu_fld_fcc_fx3[1..0]) | (fcc_cw_t0[0].replicate(2) & fgu_cmp_fcc_fx3))
    t0_data_in <= cat(_t0_data_in_67, _t0_data_in_68, _t0_data_in_69, _t0_data_in_70)
    t0_hold_in <= cat(
      (((~fcc_lw_t0[1]) & (~fcc_cw_t0[3])).replicate(2) & fcc_t0_d[7..6]),
      (((~fcc_lw_t0[1]) & (~fcc_cw_t0[2])).replicate(2) & fcc_t0_d[5..4]),
      (((~fcc_lw_t0[1]) & (~fcc_cw_t0[1])).replicate(2) & fcc_t0_d[3..2]),
      (((~fcc_lw_t0[0]) & (~fcc_cw_t0[0])).replicate(2) & fcc_t0_d[1..0])
    )
    fcc_nxt_t0 <= (t0_data_in | t0_hold_in)
    _t1_data_in_71 = ((fcc_lw_t1[1].replicate(2) & fgu_fld_fcc_fx3[7..6]) | (fcc_cw_t1[3].replicate(2) & fgu_cmp_fcc_fx3))
    _t1_data_in_72 = ((fcc_lw_t1[1].replicate(2) & fgu_fld_fcc_fx3[5..4]) | (fcc_cw_t1[2].replicate(2) & fgu_cmp_fcc_fx3))
    _t1_data_in_73 = ((fcc_lw_t1[1].replicate(2) & fgu_fld_fcc_fx3[3..2]) | (fcc_cw_t1[1].replicate(2) & fgu_cmp_fcc_fx3))
    _t1_data_in_74 = ((fcc_lw_t1[0].replicate(2) & fgu_fld_fcc_fx3[1..0]) | (fcc_cw_t1[0].replicate(2) & fgu_cmp_fcc_fx3))
    t1_data_in <= cat(_t1_data_in_71, _t1_data_in_72, _t1_data_in_73, _t1_data_in_74)
    t1_hold_in <= cat(
      (((~fcc_lw_t1[1]) & (~fcc_cw_t1[3])).replicate(2) & fcc_t1_d[7..6]),
      (((~fcc_lw_t1[1]) & (~fcc_cw_t1[2])).replicate(2) & fcc_t1_d[5..4]),
      (((~fcc_lw_t1[1]) & (~fcc_cw_t1[1])).replicate(2) & fcc_t1_d[3..2]),
      (((~fcc_lw_t1[0]) & (~fcc_cw_t1[0])).replicate(2) & fcc_t1_d[1..0])
    )
    fcc_nxt_t1 <= (t1_data_in | t1_hold_in)
    _t2_data_in_75 = ((fcc_lw_t2[1].replicate(2) & fgu_fld_fcc_fx3[7..6]) | (fcc_cw_t2[3].replicate(2) & fgu_cmp_fcc_fx3))
    _t2_data_in_76 = ((fcc_lw_t2[1].replicate(2) & fgu_fld_fcc_fx3[5..4]) | (fcc_cw_t2[2].replicate(2) & fgu_cmp_fcc_fx3))
    _t2_data_in_77 = ((fcc_lw_t2[1].replicate(2) & fgu_fld_fcc_fx3[3..2]) | (fcc_cw_t2[1].replicate(2) & fgu_cmp_fcc_fx3))
    _t2_data_in_78 = ((fcc_lw_t2[0].replicate(2) & fgu_fld_fcc_fx3[1..0]) | (fcc_cw_t2[0].replicate(2) & fgu_cmp_fcc_fx3))
    t2_data_in <= cat(_t2_data_in_75, _t2_data_in_76, _t2_data_in_77, _t2_data_in_78)
    t2_hold_in <= cat(
      (((~fcc_lw_t2[1]) & (~fcc_cw_t2[3])).replicate(2) & fcc_t2_d[7..6]),
      (((~fcc_lw_t2[1]) & (~fcc_cw_t2[2])).replicate(2) & fcc_t2_d[5..4]),
      (((~fcc_lw_t2[1]) & (~fcc_cw_t2[1])).replicate(2) & fcc_t2_d[3..2]),
      (((~fcc_lw_t2[0]) & (~fcc_cw_t2[0])).replicate(2) & fcc_t2_d[1..0])
    )
    fcc_nxt_t2 <= (t2_data_in | t2_hold_in)
    _t3_data_in_79 = ((fcc_lw_t3[1].replicate(2) & fgu_fld_fcc_fx3[7..6]) | (fcc_cw_t3[3].replicate(2) & fgu_cmp_fcc_fx3))
    _t3_data_in_80 = ((fcc_lw_t3[1].replicate(2) & fgu_fld_fcc_fx3[5..4]) | (fcc_cw_t3[2].replicate(2) & fgu_cmp_fcc_fx3))
    _t3_data_in_81 = ((fcc_lw_t3[1].replicate(2) & fgu_fld_fcc_fx3[3..2]) | (fcc_cw_t3[1].replicate(2) & fgu_cmp_fcc_fx3))
    _t3_data_in_82 = ((fcc_lw_t3[0].replicate(2) & fgu_fld_fcc_fx3[1..0]) | (fcc_cw_t3[0].replicate(2) & fgu_cmp_fcc_fx3))
    t3_data_in <= cat(_t3_data_in_79, _t3_data_in_80, _t3_data_in_81, _t3_data_in_82)
    t3_hold_in <= cat(
      (((~fcc_lw_t3[1]) & (~fcc_cw_t3[3])).replicate(2) & fcc_t3_d[7..6]),
      (((~fcc_lw_t3[1]) & (~fcc_cw_t3[2])).replicate(2) & fcc_t3_d[5..4]),
      (((~fcc_lw_t3[1]) & (~fcc_cw_t3[1])).replicate(2) & fcc_t3_d[3..2]),
      (((~fcc_lw_t3[0]) & (~fcc_cw_t3[0])).replicate(2) & fcc_t3_d[1..0])
    )
    fcc_nxt_t3 <= (t3_data_in | t3_hold_in)
    _fcc_d_83 = (((dec_pick_d[0].replicate(8) & fcc_t0_d) | (dec_pick_d[1].replicate(8) & fcc_t1_d)) | (dec_pick_d[2].replicate(8) & fcc_t2_d))
    fcc_d <= (_fcc_d_83 | (dec_pick_d[3].replicate(8) & fcc_t3_d))
    use_fcc0_d <= ((~cctype_d[1]) & (~cctype_d[0]))
    use_fcc1_d <= ((~cctype_d[1]) & cctype_d[0])
    use_fcc2_d <= (cctype_d[1] & (~cctype_d[0]))
    use_fcc3_d <= (cctype_d[1] & cctype_d[0])
    _curr_fcc_d_84 = (((use_fcc0_d.replicate(2) & fcc_d[1..0]) | (use_fcc1_d.replicate(2) & fcc_d[3..2])) | (use_fcc2_d.replicate(2) & fcc_d[5..4]))
    curr_fcc_d <= (_curr_fcc_d_84 | (use_fcc3_d.replicate(2) & fcc_d[7..6]))
    use_xcc_d <= (cctype_d[2] & cctype_d[1])
    ccr_byp_data <= mux(dec_valid_e, exu_ccr_byp_data1, exu_ccr_byp_data0)
    cc_d <= mux(use_xcc_d, ccr_byp_data[7..4], ccr_byp_data[3..0])
    ltz_e <= (cc_e[3] ^ cc_e[1])
    _cc_eval0_85 = (((lit(0, width: 1) & brcond_e_0_0) | (cc_breval_e_1_1 & brcond_e_1_1)) | (cc_breval_e_2_2 & brcond_e_2_2))
    cc_eval0 <= (_cc_eval0_85 | (ltz_e & brcond_e_3_3))
    _cc_eval1_86 = (((cc_breval_e_4_4 & brcond_e_0_0) | (cc_breval_e_5_5 & brcond_e_1_1)) | (cc_breval_e_6_6 & brcond_e_2_2))
    cc_eval1 <= (_cc_eval1_86 | (cc_breval_e_7_7 & brcond_e_3_3))
    _fp_eval0_87 = (((lit(0, width: 1) & brcond_e_0_0) | (fp_breval_e_1_1 & brcond_e_1_1)) | (fp_breval_e_2_2 & brcond_e_2_2))
    fp_eval0 <= (_fp_eval0_87 | (fp_breval_e_3_3 & brcond_e_3_3))
    _fp_eval1_88 = (((fp_breval_e_4_4 & brcond_e_0_0) | (fp_breval_e_5_5 & brcond_e_1_1)) | (fp_breval_e_6_6 & brcond_e_2_2))
    fp_eval1 <= (_fp_eval1_88 | (fp_breval_e_7_7 & brcond_e_3_3))
    fpcond_mvbr_e <= (~cctype_e)
    _cc_eval_89 = ((((~fpcond_mvbr_e) & (~br_cond_e[2])) & cc_eval0) | (((~fpcond_mvbr_e) & br_cond_e[2]) & cc_eval1))
    cc_eval <= ((_cc_eval_89 | ((fpcond_mvbr_e & (~br_cond_e[2])) & fp_eval0)) | ((fpcond_mvbr_e & br_cond_e[2]) & fp_eval1))
    cond_true_e <= (cc_eval ^ br_cond_e[3])
    r_eval1 <= (((edp_br_flag_e[1] | (~br_cond_e[1])) | (~br_cond_e[0])) ^ br_cond_e[2])
    r_eval0 <= ((edp_br_flag_e[1] & br_cond_e[1]) ^ br_cond_e[2])
    final_cond_true_z0_e <= (((~regop_e) & cond_true_e) | (regop_e & r_eval0))
    final_cond_true_z1_e <= (((~regop_e) & cond_true_e) | (regop_e & r_eval1))
    ect_br_taken_z0_e <= (callclass_e | (specbr_e & final_cond_true_z0_e))
    ect_br_taken_z1_e <= (callclass_e | (specbr_e & final_cond_true_z1_e))
    dec_cmov_z00_e <= (cmov_e & (((~regop_e) & cond_true_e) | (regop_e & br_cond_e[2])))
    dec_cmov_z01_e <= (cmov_e & (((~regop_e) & cond_true_e) | (regop_e & (br_cond_e[1] ^ br_cond_e[2]))))
    dec_cmov_z10_e <= (cmov_e & (((~regop_e) & cond_true_e) | (regop_e & (((~br_cond_e[1]) | (~br_cond_e[0])) ^ br_cond_e[2]))))
    tcc_taken_e <= (((tcc_e & final_cond_true_z0_e) & (~edp_br_flag_e[0])) | ((tcc_e & final_cond_true_z1_e) & edp_br_flag_e[0]))
    i_pwr0_lth_scanin <= scan_in
    i_pwr1_lth_scanin <= i_pwr0_lth_scanout
    i_mbist_lth_scanin <= i_pwr1_lth_scanout
    i_estage_lth_scanin <= i_mbist_lth_scanout
    i_mstage_lth_scanin <= i_estage_lth_scanout
    ren_lth_scanin <= i_mstage_lth_scanout
    rs_lth_scanin <= ren_lth_scanout
    i_byp_lth_scanin <= rs_lth_scanout
    i_ccr_pipe_lth_scanin <= i_byp_lth_scanout
    i_tlu_lth_scanin <= i_ccr_pipe_lth_scanout
    i_yreg_mpipe_lth_scanin <= i_tlu_lth_scanout
    i_yreg_spipe_lth_scanin <= i_yreg_mpipe_lth_scanout
    fgu_tid_ff_scanin <= i_yreg_spipe_lth_scanout
    fcce_ff_scanin <= fgu_tid_ff_scanout
    brcond_e_reg_scanin <= fcce_ff_scanout
    ccreg_e_scanin <= brcond_e_reg_scanout
    cctype_reg_scanin <= ccreg_e_scanout
    misc_ff_scanin <= cctype_reg_scanout
    spares_scanin <= misc_ff_scanout
    scan_out <= spares_scanout
    i_ccr_arch_lth_wmr_scanin <= wmr_scan_in
    fcc_t0_ff_wmr_scanin <= i_ccr_arch_lth_wmr_scanout
    fcc_t1_ff_wmr_scanin <= fcc_t0_ff_wmr_scanout
    fcc_t2_ff_wmr_scanin <= fcc_t1_ff_wmr_scanout
    fcc_t3_ff_wmr_scanin <= fcc_t2_ff_wmr_scanout
    wmr_scan_out <= fcc_t3_ff_wmr_scanout
    clkgen_l1en <= lit(1, width: 1)
    i_pwr0_lth_din <= cat((~lsu_exu_pmen), tg_active, mbi_run, lsu_exu_tid_m[2], lsu_exu_tid_b_2_2)
    tid_lth_w2 <= i_pwr0_lth_dout[0]
    mbi_run_lth <= i_pwr0_lth_dout[2]
    tg_active_lth <= i_pwr0_lth_dout[3]
    pmen_lth_ <= i_pwr0_lth_dout[4]
    i_pwr1_lth_din <= cat(dec_decode_d, dec_valid_e, pwr_m, pwr_b, pwr_w)
    pwr_w_p1 <= i_pwr1_lth_dout[0]
    pwr_w <= i_pwr1_lth_dout[1]
    pwr_b <= i_pwr1_lth_dout[2]
    pwr_m <= i_pwr1_lth_dout[3]
    pwr_e <= i_pwr1_lth_dout[4]
    i_mbist_lth_din <= cat(mbi_irf_write_en, mbi_addr)
    mbi_addr_p1 <= i_mbist_lth_dout[6..0]
    mbi_irf_write_en_p1 <= i_mbist_lth_dout[7]
    i_estage_lth_din <= cat(
      address_d, branch_d, ls_special_sel_d, two_cycle_d, ((~mux_mdp_sel5_d) & (~mux_mdp_sel4_d)),
      mux_mdp_sel4_d, mux_mdp_sel3_d, mux_mdp_sel2_d, mux_mdp_sel1_d, mux_mdp_sel0_d, rm_early_sel4_d,
      rs1_late_sel4_d, rm_early_sel2_d, rm_early_sel1_d, rm_early_sel0_d, rm_late_sel2_d,
      rm_late_sel1_d, rm_late_sel0_d, as_cin_d, as_subtract_d, as_cc_d, lg_cc_d, misalign_d,
      mov_cond_d, tas_cc_d, tas_tv_d, tcc_d, wrxx_d, bmask_d, alignaddress_d, alignaddress_little_d,
      array16_d, array08_d, edge08_d, edge16_d, edge32_d, edgele_d
    )
    edgele_e <= i_estage_lth_dout[0]
    edge32_e <= i_estage_lth_dout[1]
    edge16_e <= i_estage_lth_dout[2]
    edge08_e <= i_estage_lth_dout[3]
    ect_array_sel_e <= i_estage_lth_dout[5..4]
    ect_alignaddress_little_e <= i_estage_lth_dout[6]
    alignaddress_e <= i_estage_lth_dout[7]
    bmask_e <= i_estage_lth_dout[8]
    ect_store_mux_sel_e <= i_estage_lth_dout[9]
    tcc_e <= i_estage_lth_dout[10]
    tas_tv_e <= i_estage_lth_dout[11]
    tas_cc_e <= i_estage_lth_dout[12]
    mov_cond_e <= i_estage_lth_dout[13]
    misalign_e <= i_estage_lth_dout[14]
    lg_cc_e <= i_estage_lth_dout[15]
    as_cc_e <= i_estage_lth_dout[16]
    as_subtract_e <= i_estage_lth_dout[17]
    ect_as_cin_e <= i_estage_lth_dout[18]
    ect_rm_late_sel_e <= i_estage_lth_dout[21..19]
    rm_early_sel34 <= i_estage_lth_dout[25]
    exu_mdp_mux_sel_e <= i_estage_lth_dout[32..27]
    two_cycle_e <= i_estage_lth_dout[33]
    ls_special_sel_e <= i_estage_lth_dout[34]
    branch_e <= i_estage_lth_dout[35]
    address_e <= i_estage_lth_dout[36]
    i_mstage_lth_din <= cat(gsr_vld_e_in, address_e_in, ls_special_sel_e, br_special_sel_e, two_cycle_e_in)
    ect_two_cycle_m <= i_mstage_lth_dout[0]
    br_special_sel_m <= i_mstage_lth_dout[1]
    ls_special_sel_m <= i_mstage_lth_dout[2]
    address_m <= i_mstage_lth_dout[3]
    exu_gsr_vld_m <= i_mstage_lth_dout[5..4]
    ren_lth_din <= cat(
      dec_inst_rs1_vld_p, dec_inst_rs2_vld_p, dec_inst_rs3_vld_p, rs1_valid_d, rs2_valid_d,
      rs3_valid_d
    )
    ect_rs3_valid_e <= ren_lth_dout[0]
    ect_rs2_valid_e <= ren_lth_dout[1]
    ect_rs1_valid_e <= ren_lth_dout[2]
    rs3_rd_en_d <= ren_lth_dout[3]
    rs2_rd_en_d <= ren_lth_dout[4]
    rs1_rd_en_d <= ren_lth_dout[5]
    rs_lth_din <= cat(dec_inst_rs1_p, dec_inst_rs2_p, dec_inst_rs3_p)
    inst_rs3_d <= rs_lth_dout[4..0]
    inst_rs2_d <= rs_lth_dout[9..5]
    inst_rs1_d <= rs_lth_dout[14..10]
    i_byp_lth_din <= cat(
      dec_tid_p, valid_in_d, tid_lth_d, rd_in_d, inst_rs1_d, inst_rs2_d, valid_in_e, ect_tid_lth_e,
      rd_lth_e, movcc_true_e, valid_in_m, tid_lth_m, rd_in_m, valid_in_b, ect_tid_in_b, ect_rd_in_b,
      ect_valid_lth_w, ect_tid_lth_w, ect_rd_lth_w, lsu_exu_tid_m[1..0], lsu_exu_rd_m,
      lsu_exu_tid_b_1_0, lsu_exu_rd_b, lsu_exu_ld_b, ect_valid_in_w2, ect_tid_lth_w2, ect_rd_lth_w2
    )
    rd_lth_w2_plus1 <= i_byp_lth_dout[4..0]
    tid_lth_w2_plus1 <= i_byp_lth_dout[6..5]
    valid_lth_w2_plus1 <= i_byp_lth_dout[7]
    lsu_exu_ld_w <= i_byp_lth_dout[8]
    ect_rd_lth_w2 <= i_byp_lth_dout[13..9]
    ect_tid_lth_w2 <= i_byp_lth_dout[15..14]
    lsu_exu_rd_b <= i_byp_lth_dout[20..16]
    rd_lth_w_plus1 <= i_byp_lth_dout[27..23]
    tid_lth_w_plus1 <= i_byp_lth_dout[29..28]
    valid_lth_w_plus1 <= i_byp_lth_dout[30]
    ect_rd_lth_w <= i_byp_lth_dout[35..31]
    ect_tid_lth_w <= i_byp_lth_dout[37..36]
    ect_valid_lth_w <= i_byp_lth_dout[38]
    rd_lth_b <= i_byp_lth_dout[43..39]
    tid_lth_b <= i_byp_lth_dout[45..44]
    valid_lth_b <= i_byp_lth_dout[46]
    exu_cmov_true_m <= i_byp_lth_dout[47]
    rd_lth_m <= i_byp_lth_dout[52..48]
    tid_lth_m <= i_byp_lth_dout[54..53]
    valid_lth_m <= i_byp_lth_dout[55]
    ect_rs2_addr_e <= i_byp_lth_dout[60..56]
    ect_rs1_addr_e <= i_byp_lth_dout[65..61]
    rd_lth_e <= i_byp_lth_dout[70..66]
    ect_tid_lth_e <= i_byp_lth_dout[72..71]
    valid_lth_e <= i_byp_lth_dout[73]
    tid_lth_d <= i_byp_lth_dout[75..74]
    i_ccr_pipe_lth_din <= cat(
      ccr_valid_in_d, ccr_valid_in_e, ccr_data_e, ccr_valid_in_m, ccr_data_lth_m, ccr_valid_in_b,
      ccr_data_b
    )
    ccr_data_lth_w <= i_ccr_pipe_lth_dout[7..0]
    ccr_valid_lth_w <= i_ccr_pipe_lth_dout[8]
    ccr_data_lth_b <= i_ccr_pipe_lth_dout[16..9]
    ccr_valid_lth_b <= i_ccr_pipe_lth_dout[17]
    ccr_data_lth_m <= i_ccr_pipe_lth_dout[25..18]
    ccr_valid_lth_m <= i_ccr_pipe_lth_dout[26]
    ccr_valid_lth_e <= i_ccr_pipe_lth_dout[27]
    i_ccr_arch_lth_din <= cat(arch_ccr_tid0_in, arch_ccr_tid1_in, arch_ccr_tid2_in, arch_ccr_tid3_in)
    arch_ccr_tid3_lth <= i_ccr_arch_lth_dout[7..0]
    arch_ccr_tid2_lth <= i_ccr_arch_lth_dout[15..8]
    arch_ccr_tid1_lth <= i_ccr_arch_lth_dout[23..16]
    arch_ccr_tid0_lth <= i_ccr_arch_lth_dout[31..24]
    i_tlu_lth_din <= cat(
      trap_taken_e, ms_icc_in, tas_tv_overflow_e, tas_tv_overflow_m_in, misalign_error_e,
      misalign_error_m_in, pstate_am_d, ect_pstate_am_e, tlu_itlb_bypass_e
    )
    itlb_bypass_m <= i_tlu_lth_dout[0]
    pstate_am_m <= i_tlu_lth_dout[1]
    ect_pstate_am_e <= i_tlu_lth_dout[2]
    misalign_b <= i_tlu_lth_dout[3]
    ect_misaligned_error_m <= i_tlu_lth_dout[4]
    tof_b <= i_tlu_lth_dout[5]
    tas_tv_overflow_m_lth <= i_tlu_lth_dout[6]
    exu_ms_icc_e <= i_tlu_lth_dout[7]
    trap_taken_m_lth <= i_tlu_lth_dout[8]
    i_yreg_mpipe_lth_din <= cat(
      yreg_mwr_valid_em3_in, yreg_mwr_valid_em2_in, yreg_mwr_valid_em1_in, yreg_mwr_valid_e_in,
      yreg_mwr_valid_m_in
    )
    yreg_mwr_valid_b_lth <= i_yreg_mpipe_lth_dout[0]
    yreg_mwr_valid_m_lth <= i_yreg_mpipe_lth_dout[1]
    yreg_mwr_valid_e_lth <= i_yreg_mpipe_lth_dout[2]
    yreg_mwr_valid_em1_lth <= i_yreg_mpipe_lth_dout[3]
    yreg_mwr_valid_em2_lth <= i_yreg_mpipe_lth_dout[4]
    i_yreg_spipe_lth_din <= cat(
      yreg_swr_valid_e_in, yreg_swr_valid_m_in, yreg_wr_valid_b_in, edp_rng_in_ff_b57,
      edp_rng_in_ff_b56
    )
    rng_tid <= i_yreg_spipe_lth_dout[1..0]
    ect_yreg_wr_w <= i_yreg_spipe_lth_dout[2]
    yreg_swr_valid_b_lth <= i_yreg_spipe_lth_dout[3]
    yreg_swr_valid_m_lth <= i_yreg_spipe_lth_dout[4]
    fgu_tid_ff_din <= cat(fgu_cmp_fcc_tid_fx2, lsu_fgu_fld_tid_b)
    fgu_fld_fcc_tid_fx3 <= fgu_tid_ff_dout[2..0]
    fgu_cmp_fcc_tid_fx3 <= fgu_tid_ff_dout[5..3]
    fcc_t0_d <= fcc_t0_ff_dout
    fcc_t1_d <= fcc_t1_ff_dout
    fcc_t2_d <= fcc_t2_ff_dout
    fcc_t3_d <= fcc_t3_ff_dout
    fcc_dec_e <= fcce_ff_dout
    br_cond_e <= brcond_e_reg_dout
    cc_e <= ccreg_e_dout
    cctype_reg_din <= cctype_d[2]
    cctype_e <= cctype_reg_dout
    misc_ff_din <= cat(callclass_d, specbr_d, cmov_d, regop_d)
    regop_e <= misc_ff_dout[0]
    cmov_e <= misc_ff_dout[1]
    specbr_e <= misc_ff_dout[2]
    callclass_e <= misc_ff_dout[3]
    ect_rs1_early_sel_d <= cat(rs1_w_plus1_cmp, rs1_w2_cmp, rs1_w_cmp, rs1_b_cmp, rs1_m_cmp)
    ect_rs1_late_sel_d_2_2 <= (rs1_l_cmp & (~rs1_m_cmp))
    ect_rs1_late_sel_d <= cat(rs1_byp_early, ect_rs1_late_sel_d_2_2, rs1_e_cmp, branch_d)
    ect_rs2_early_sel_d <= cat(rs2_w_plus1_cmp, rs2_w2_cmp, rs2_w_cmp, rs2_b_cmp, rs2_m_cmp)
    ect_rs2_late_sel_d_2_2 <= (rs2_l_cmp & (~rs2_m_cmp))
    ect_rs2_late_sel_d <= cat(rs2_byp_early, ect_rs2_late_sel_d_2_2, rs2_e_cmp, rs2_imm_data_d)
    ect_rs3_early_sel_d <= cat(rs3_w_plus1_cmp, rs3_w2_cmp, rs3_w_cmp, rs3_b_cmp, rs3_m_cmp)
    ect_rs3_late_sel_d_0_0 <= ((rs1_late_sel4_d & dec_decode_d) & (~rml_test_valid_d))
    ect_rs3_late_sel_d_1_1 <= (rs3_e_cmp & (~rml_test_valid_d))
    ect_rs3_late_sel_d_2_2 <= ((rs3_l_cmp & (~rs3_m_cmp)) & (~rml_test_valid_d))
    ect_rs3_late_sel_d_3_3 <= (rs3_byp_early & (~rml_test_valid_d))
    ect_rs3_late_sel_d <= cat(
      ect_rs3_late_sel_d_3_3, ect_rs3_late_sel_d_2_2, ect_rs3_late_sel_d_1_1, ect_rs3_late_sel_d_0_0
    )
    ect_rm_early_sel_e_2_0 <= i_estage_lth_dout[24..22]
    ect_rm_early_sel_e_3_3 <= (rm_early_sel34 & (~ect_pstate_am_e))
    ect_rm_early_sel_e_4_4 <= (rm_early_sel34 & ect_pstate_am_e)
    ect_rm_early_sel_e_5_5 <= i_estage_lth_dout[26]
    ect_rm_early_sel_e <= cat(
      ect_rm_early_sel_e_5_5, ect_rm_early_sel_e_4_4, ect_rm_early_sel_e_3_3, ect_rm_early_sel_e_2_0
    )
    gsr_vld_e_in_0_0 <= (dec_valid_e & bmask_e)
    gsr_vld_e_in_1_1 <= (dec_valid_e & (alignaddress_e | ect_alignaddress_little_e))
    gsr_vld_e_in <= cat(gsr_vld_e_in_1_1, gsr_vld_e_in_0_0)
    lg_cc_2_2 <= edp_lg_zdetect_e[0]
    lg_cc_6_6 <= (edp_lg_zdetect_e[1] & edp_lg_zdetect_e[0])
    lg_cc <= cat(
      edp_logical_data_e_b63, lg_cc_6_6, lit(0, width: 1), lit(0, width: 1), edp_logical_data_e_b31,
      lg_cc_2_2, lit(0, width: 1), lit(0, width: 1)
    )
    _as_cc_0_0_90 = (((~as_subtract_e) & (exu_rs1_data_e[31] & exu_rs2_data_e[31])) | (((~as_subtract_e) & (exu_rs1_data_e[31] | exu_rs2_data_e[31])) & (~edp_add_data_e_b31)))
    as_cc_0_0 <= ((_as_cc_0_0_90 | (as_subtract_e & ((~exu_rs1_data_e[31]) & exu_rs2_data_e[31]))) | ((as_subtract_e & ((~exu_rs1_data_e[31]) | exu_rs2_data_e[31])) & edp_sub_data_e_b31))
    _as_cc_1_1_91 = (((((~as_subtract_e) & (~exu_rs1_data_e[31])) & (~exu_rs2_data_e[31])) & edp_add_data_e_b31) | ((((~as_subtract_e) & exu_rs1_data_e[31]) & exu_rs2_data_e[31]) & (~edp_add_data_e_b31)))
    _as_cc_1_1_92 = (_as_cc_1_1_91 | (((as_subtract_e & (~exu_rs1_data_e[31])) & exu_rs2_data_e[31]) & edp_sub_data_e_b31))
    _as_cc_1_1_93 = (_as_cc_1_1_92 | (((as_subtract_e & exu_rs1_data_e[31]) & (~exu_rs2_data_e[31])) & (~edp_sub_data_e_b31)))
    as_cc_1_1 <= ((_as_cc_1_1_93 | (tas_cc_e & (exu_rs1_data_e[0] | exu_rs2_data_e[0]))) | (tas_cc_e & (exu_rs1_data_e[1] | exu_rs2_data_e[1])))
    as_cc_2_2 <= (((~as_subtract_e) & (~edp_add_zdetect_e_[0])) | (as_subtract_e & (~edp_sub_zdetect_e_[0])))
    as_cc_3_3 <= (((~as_subtract_e) & edp_add_data_e_b31) | (as_subtract_e & edp_sub_data_e_b31))
    as_cc_4_4 <= (((~as_subtract_e) & edp_add_cout64_e) | (as_subtract_e & (~edp_sub_cout64_e)))
    _as_cc_5_5_94 = (((((~as_subtract_e) & (~exu_rs1_data_e[63])) & (~exu_rs2_data_e[63])) & edp_add_data_e_b63) | ((((~as_subtract_e) & exu_rs1_data_e[63]) & exu_rs2_data_e[63]) & (~edp_add_data_e_b63)))
    _as_cc_5_5_95 = (_as_cc_5_5_94 | (((as_subtract_e & (~exu_rs1_data_e[63])) & exu_rs2_data_e[63]) & edp_sub_data_e_b63))
    as_cc_5_5 <= (_as_cc_5_5_95 | (((as_subtract_e & exu_rs1_data_e[63]) & (~exu_rs2_data_e[63])) & (~edp_sub_data_e_b63)))
    as_cc_6_6 <= ((((~as_subtract_e) & (~edp_add_zdetect_e_[1])) & (~edp_add_zdetect_e_[0])) | ((as_subtract_e & (~edp_sub_zdetect_e_[1])) & (~edp_sub_zdetect_e_[0])))
    as_cc_7_7 <= (((~as_subtract_e) & edp_add_data_e_b63) | (as_subtract_e & edp_sub_data_e_b63))
    as_cc <= cat(as_cc_7_7, as_cc_6_6, as_cc_5_5, as_cc_4_4, as_cc_3_3, as_cc_2_2, as_cc_1_1, as_cc_0_0)
    _lmask_e_1_1_96 = (((edge08_e & (~exu_rs1_data_e[2])) | (edge08_e & (~exu_rs1_data_e[1]))) | (edge08_e & (~exu_rs1_data_e[0])))
    lmask_e_1_1 <= (((_lmask_e_1_1_96 | (edge16_e & (~exu_rs1_data_e[2]))) | (edge16_e & (~exu_rs1_data_e[1]))) | (edge32_e & (~exu_rs1_data_e[2])))
    lmask_e_2_2 <= (((edge08_e & (~exu_rs1_data_e[2])) | (edge08_e & (~exu_rs1_data_e[1]))) | (edge16_e & (~exu_rs1_data_e[2])))
    _lmask_e_3_3_97 = ((edge08_e & (~exu_rs1_data_e[2])) | ((edge08_e & (~exu_rs1_data_e[1])) & (~exu_rs1_data_e[0])))
    lmask_e_3_3 <= (_lmask_e_3_3_97 | ((edge16_e & (~exu_rs1_data_e[2])) & (~exu_rs1_data_e[1])))
    lmask_e_4_4 <= (edge08_e & (~exu_rs1_data_e[2]))
    lmask_e_5_5 <= (((edge08_e & (~exu_rs1_data_e[2])) & (~exu_rs1_data_e[1])) | ((edge08_e & (~exu_rs1_data_e[2])) & (~exu_rs1_data_e[0])))
    lmask_e_6_6 <= ((edge08_e & (~exu_rs1_data_e[2])) & (~exu_rs1_data_e[1]))
    lmask_e_7_7 <= (((edge08_e & (~exu_rs1_data_e[2])) & (~exu_rs1_data_e[1])) & (~exu_rs1_data_e[0]))
    lmask_e <= cat(
      lmask_e_7_7, lmask_e_6_6, lmask_e_5_5, lmask_e_4_4, lmask_e_3_3, lmask_e_2_2, lmask_e_1_1,
      lit(1, width: 1)
    )
    _rmask_e_0_0_98 = ((((edge08_e & exu_rs2_data_e[2]) & exu_rs2_data_e[1]) & exu_rs2_data_e[0]) | ((edge16_e & exu_rs2_data_e[2]) & exu_rs2_data_e[1]))
    rmask_e_0_0 <= (_rmask_e_0_0_98 | (edge32_e & exu_rs2_data_e[2]))
    rmask_e_1_1 <= ((((edge08_e & exu_rs2_data_e[2]) & exu_rs2_data_e[1]) | (edge16_e & exu_rs2_data_e[2])) | edge32_e)
    _rmask_e_2_2_99 = (((edge08_e & exu_rs2_data_e[2]) & exu_rs2_data_e[1]) | ((edge08_e & exu_rs2_data_e[2]) & exu_rs2_data_e[0]))
    rmask_e_2_2 <= ((_rmask_e_2_2_99 | (edge16_e & exu_rs2_data_e[2])) | (edge16_e & exu_rs2_data_e[1]))
    rmask_e_3_3 <= ((edge08_e & exu_rs2_data_e[2]) | edge16_e)
    rmask_e_4_4 <= ((edge08_e & exu_rs2_data_e[2]) | ((edge08_e & exu_rs2_data_e[1]) & exu_rs2_data_e[0]))
    rmask_e_5_5 <= ((edge08_e & exu_rs2_data_e[2]) | (edge08_e & exu_rs2_data_e[1]))
    rmask_e_6_6 <= (((edge08_e & exu_rs2_data_e[2]) | (edge08_e & exu_rs2_data_e[1])) | (edge08_e & exu_rs2_data_e[0]))
    rmask_e <= cat(
      lit(1, width: 1), rmask_e_6_6, rmask_e_5_5, rmask_e_4_4, rmask_e_3_3, rmask_e_2_2, rmask_e_1_1,
      rmask_e_0_0
    )
    fcc_dec_d_0_0 <= ((~curr_fcc_d[1]) & (~curr_fcc_d[0]))
    fcc_dec_d_1_1 <= ((~curr_fcc_d[1]) & curr_fcc_d[0])
    fcc_dec_d_2_2 <= (curr_fcc_d[1] & (~curr_fcc_d[0]))
    fcc_dec_d_3_3 <= (curr_fcc_d[1] & curr_fcc_d[0])
    fcc_dec_d <= cat(fcc_dec_d_3_3, fcc_dec_d_2_2, fcc_dec_d_1_1, fcc_dec_d_0_0)
    brcond_e_0_0 <= ((~br_cond_e[1]) & (~br_cond_e[0]))
    brcond_e_1_1 <= ((~br_cond_e[1]) & br_cond_e[0])
    brcond_e_2_2 <= (br_cond_e[1] & (~br_cond_e[0]))
    brcond_e_3_3 <= (br_cond_e[1] & br_cond_e[0])
    brcond_e <= cat(brcond_e_3_3, brcond_e_2_2, brcond_e_1_1, brcond_e_0_0)
    cc_breval_e_1_1 <= cc_e[2]
    cc_breval_e_2_2 <= (cc_e[2] | ltz_e)
    cc_breval_e_4_4 <= (cc_e[2] | cc_e[0])
    cc_breval_e_5_5 <= cc_e[0]
    cc_breval_e_6_6 <= cc_e[3]
    cc_breval_e_7_7 <= cc_e[1]
    cc_breval_e <= cat(
      cc_breval_e_7_7, cc_breval_e_6_6, cc_breval_e_5_5, cc_breval_e_4_4, ltz_e, cc_breval_e_2_2,
      cc_breval_e_1_1, lit(0, width: 1)
    )
    fp_breval_e_1_1 <= (~fcc_dec_e[0])
    fp_breval_e_2_2 <= (fcc_dec_e[1] | fcc_dec_e[2])
    fp_breval_e_3_3 <= (fcc_dec_e[1] | fcc_dec_e[3])
    fp_breval_e_4_4 <= fcc_dec_e[1]
    fp_breval_e_5_5 <= (fcc_dec_e[3] | fcc_dec_e[2])
    fp_breval_e_6_6 <= fcc_dec_e[2]
    fp_breval_e_7_7 <= fcc_dec_e[3]
    fp_breval_e <= cat(
      fp_breval_e_7_7, fp_breval_e_6_6, fp_breval_e_5_5, fp_breval_e_4_4, fp_breval_e_3_3,
      fp_breval_e_2_2, fp_breval_e_1_1, lit(0, width: 1)
    )
    lsu_exu_tid_b_1_0 <= i_byp_lth_dout[22..21]
    lsu_exu_tid_b_2_2 <= i_pwr0_lth_dout[1]
    lsu_exu_tid_b <= cat(lsu_exu_tid_b_2_2, lsu_exu_tid_b_1_0)
  end
end
