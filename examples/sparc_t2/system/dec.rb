# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: dec.v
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

# design/sys/iop/spc/dec/rtl/dec.v:35 (fixed configuration)
class Dec < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dec"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :power_throttle, width: 3
  input :lb_lbist_running
  input :lsu_dec_pmen
  input :lsu_exu_pmen
  input :spc_core_running_status, width: 8
  input :exu_test_tid0, width: 2
  input :exu_test_addr0, width: 5
  input :exu_test_valid0
  input :exu_test_tid1, width: 2
  input :exu_test_addr1, width: 5
  input :exu_test_valid1
  input :tlu_cerer_icdp
  input :tlu_dec_pstate_pef, width: 8
  input :fgu_fprs_fef, width: 8
  input :tlu_dec_hpstate_hpriv, width: 8
  input :tlu_dec_pstate_priv, width: 8
  input :tlu_pstate_am, width: 8
  input :tlu_window_block, width: 2
  input :exu0_window_block
  input :exu1_window_block
  input :lsu_cpq_stall
  input :ifu_buf0_inst0, width: 33
  input :ifu_buf0_inst1, width: 33
  input :ifu_buf0_inst2, width: 33
  input :ifu_buf0_inst3, width: 33
  input :ifu_buf0_inst4, width: 33
  input :ifu_buf0_inst5, width: 33
  input :ifu_buf0_inst6, width: 33
  input :ifu_buf0_inst7, width: 33
  input :ifu_buf0_excp0, width: 5
  input :ifu_buf0_excp1, width: 5
  input :ifu_buf0_excp2, width: 5
  input :ifu_buf0_excp3, width: 5
  input :ifu_buf0_excp4, width: 5
  input :ifu_buf0_excp5, width: 5
  input :ifu_buf0_excp6, width: 5
  input :ifu_buf0_excp7, width: 5
  input :tlu_flush_ifu, width: 8
  input :pku_load_flush_w, width: 8
  input :pku_inst_cnt_brtaken00, width: 2
  input :pku_inst_cnt_brtaken01, width: 2
  input :pku_inst_cnt_brtaken02, width: 2
  input :pku_inst_cnt_brtaken03, width: 2
  input :pku_inst_cnt_brtaken04, width: 2
  input :pku_inst_cnt_brtaken05, width: 2
  input :pku_inst_cnt_brtaken06, width: 2
  input :pku_inst_cnt_brtaken07, width: 2
  input :pku_inst_cnt_brtaken10, width: 2
  input :pku_inst_cnt_brtaken11, width: 2
  input :pku_inst_cnt_brtaken12, width: 2
  input :pku_inst_cnt_brtaken13, width: 2
  input :pku_inst_cnt_brtaken14, width: 2
  input :pku_inst_cnt_brtaken15, width: 2
  input :pku_inst_cnt_brtaken16, width: 2
  input :pku_inst_cnt_brtaken17, width: 2
  input :pku_base_pick_p, width: 8
  input :pku_raw_pick0_p, width: 4
  input :pku_raw_pick1_p, width: 4
  input :pku_annul_ds_dcti_brtaken0_e, width: 8
  input :pku_annul_ds_dcti_brtaken1_e, width: 8
  input :pku_valid_e, width: 8
  input :pku_ds_e, width: 8
  input :pku_lsu_p, width: 8
  input :pku_fgu_p, width: 8
  input :pku_pdist_p, width: 8
  input :pku_twocycle_p, width: 8
  input :pku_idest_p, width: 8
  input :pku_fdest_p, width: 8
  input :pku_fsrc_rd_p, width: 8
  input :pku_isrc_rs1_p, width: 8
  input :pku_isrc_rs2_p, width: 8
  input :pku_isrc_rd_p, width: 8
  input :pku_flush_f1, width: 8
  input :pku_flush_f2, width: 8
  input :pku_flush_lm, width: 8
  input :pku_flush_lb, width: 8
  input :pku_flush_m, width: 8
  input :pku_flush_b, width: 8
  input :spu_mult_request
  input :lsu_block_store_stall
  input :lsu_block_store_rd, width: 2
  input :lsu_block_store_tid, width: 3
  input :tlu_dtlb_reload_stall
  input :fgu_ecc_asi_stall
  input :exu0_oddwin_b, width: 4
  input :exu1_oddwin_b, width: 4
  input :fgu_idiv_stall, width: 2
  input :fgu_fdiv_stall
  input :dec_br_taken_e1, width: 2
  output :del_pick_d, width: 8
  output :dec_inst0_rd_d, width: 5
  output :dec_inst1_rd_d, width: 5
  output :dec_rs1_addr0_e
  output :dec_rs1_addr1_e
  output :dec_inst0_d, width: 33
  output :dec_inst1_d, width: 33
  output :dec_decode0_d
  output :dec_decode1_d
  output :dec_valid0_d
  output :dec_valid1_d
  output :dec_true_valid_e, width: 2
  output :dec_tid0_d, width: 2
  output :dec_tid1_d, width: 2
  output :dec_tid0_p, width: 2
  output :dec_tid1_p, width: 2
  output :dec_raw_pick_p, width: 8
  output :dec_inst0_rs1_p, width: 5
  output :dec_inst0_rs2_p, width: 5
  output :dec_inst0_rs3_p, width: 5
  output :dec_inst0_rs1_vld_p
  output :dec_inst0_rs2_vld_p
  output :dec_inst0_rs3_vld_p
  output :dec_inst1_rs1_p, width: 5
  output :dec_inst1_rs2_p, width: 5
  output :dec_inst1_rs3_p, width: 5
  output :dec_inst1_rs1_vld_p
  output :dec_inst1_rs2_vld_p
  output :dec_inst1_rs3_vld_p
  output :dec_frf_r1_addr_d, width: 5
  output :dec_frf_r2_addr_d, width: 5
  output :dec_frf_r1_vld_d
  output :dec_frf_r2_vld_d
  output :dec_frf_r1_32b_d
  output :dec_frf_r2_32b_d
  output :dec_frf_r1_odd32b_d
  output :dec_frf_r2_odd32b_d
  output :dec_frf_w_addr_d, width: 5
  output :dec_frf_w_vld_d
  output :dec_frf_w_32b_d
  output :dec_frf_w_odd32b_d
  output :dec_exu_src_vld_d
  output :dec_irf_w_addr_d, width: 5
  output :dec_frf_store_d
  output :dec_fsr_store_d
  output :dec_fgu_op3_d, width: 6
  output :dec_fgu_opf_d, width: 8
  output :dec_fgu_decode_d
  output :dec_fgu_tid_d, width: 3
  output :dec_flush_f1
  output :dec_flush_f2
  output :dec_flush_lm
  output :dec_flush_lb
  output :dec_flush_m, width: 2
  output :dec_flush_b, width: 2
  output :dec_spu_grant_d
  output :dec_spu_grant_fgu_d
  output :dec_block_store_b, width: 8
  output :dec_load_flush_w, width: 2
  output :dec_exc0_m, width: 5
  output :dec_exc1_m, width: 5
  output :dec_inst0_cnt, width: 2
  output :dec_inst1_cnt, width: 2
  output :dec_tid0_m, width: 2
  output :dec_tid1_m, width: 2
  output :dec_inst_valid_m, width: 2
  output :dec_lsu_inst_m, width: 2
  output :dec_fgu_inst_m, width: 2
  output :dec_cti_inst_m, width: 2
  output :dec_illegal_inst_m, width: 2
  output :dec_icache_perr_m, width: 2
  output :dec_priv_exc_m, width: 2
  output :dec_hpriv_exc_m, width: 2
  output :dec_fpdisable_exc_m, width: 2
  output :dec_br_taken_m, width: 2
  output :dec_done_inst_m, width: 2
  output :dec_retry_inst_m, width: 2
  output :dec_sir_inst_m, width: 2
  output :dec_annul_ds_m, width: 2
  output :dec_ds_m, width: 2
  output :dec_fgu_sel_e, width: 2
  output :dec_fgu_sel_m, width: 2
  output :dec_lsu_sel0_e
  output :dec_lsu_sel1_e
  output :dec_lsu_sel0_lower_e
  output :dec_lsu_sel1_lower_e
  output :dec_lsu_sel0_upper_e
  output :dec_lsu_sel1_upper_e
  output :dec_rs1_addr0_upper_e
  output :dec_rs1_addr1_upper_e
  output :dec_ld_inst_e
  output :dec_st_inst_e
  output :dec_fsr_ldst_e
  output :dec_fpldst_inst_e
  output :dec_ldst_dbl_e
  output :dec_pref_inst_e
  output :dec_flush_inst_e
  output :dec_memstbar_inst_e
  output :dec_ldst_sz_e, width: 2
  output :dec_frf_r2_addr_e, width: 2
  output :dec_sr_inst_e
  output :dec_pr_inst_e
  output :dec_hpr_inst_e
  output :dec_casa_inst_e
  output :dec_ldstub_inst_e
  output :dec_swap_inst_e
  output :dec_altspace_d
  output :dec_sign_ext_e
  output :dec_sraddr_e, width: 5
  output :dec_imm_asi_vld_d
  output :dec_imm_asi_d, width: 8
  output :dec_lsu_tid0_d, width: 2
  output :dec_lsu_tid1_d, width: 2
  output :dec_lsu_tg_d
  output :dec_lsu_rd_e, width: 5
  output :dec_ld_inst_d
  output :dec_instr0_type_d, width: 10
  output :dec_instr1_type_d, width: 10
  output :dec_valid_e, width: 2
  output :dec_pmu_valid_e, width: 2
  output :dec_fgu_valid_e
  output :dec_exu_clken, width: 2
  output :dec_lsu_sel0_d
  output :dec_ierr_d, width: 2
  output :dec_block_store_stall, width: 8
  output :scan_out

  wire :del_scanin
  wire :del_scanout
  wire :ded0_scanin
  wire :ded0_scanout
  wire :del_tg_clken, width: 2
  wire :del_test0_sel_p
  wire :del_twocycle0_std_p
  wire :del_twocycle0_rs2_p
  wire :del_default0_sel_p
  wire :del_test_addr0_p, width: 5
  wire :del_noshift0_d
  wire :ded_ferr_p, width: 2
  wire :ded_perr_p, width: 2
  wire :ded_ferr_d, width: 2
  wire :ded_perr_d, width: 2
  wire :ded_legal_p, width: 2
  wire :ded_oddwin0_d
  wire :ded_exc0_d, width: 5
  wire :ded1_scanin
  wire :ded1_scanout
  wire :del_test1_sel_p
  wire :del_twocycle1_std_p
  wire :del_twocycle1_rs2_p
  wire :del_default1_sel_p
  wire :del_test_addr1_p, width: 5
  wire :del_noshift1_d
  wire :ded_oddwin1_d
  wire :ded_exc1_d, width: 5
  wire :dcd_sir_d, width: 2
  wire :dcd_stdfa_d, width: 2
  wire :dcd_save_restore_d, width: 2
  wire :dcd_exu_src_d, width: 2
  wire :dcd_killfgu_d, width: 2
  wire :dcd_lsize0_d, width: 2
  wire :dcd_lsu_sign_ext_d, width: 2
  wire :dcd_load_d, width: 2
  wire :dcd_store_d, width: 2
  wire :dcd_lsdouble_d, width: 2
  wire :dcd_prefetch_d, width: 2
  wire :dcd_flush_d, width: 2
  wire :dcd_memstbar_d, width: 2
  wire :dcd_hpr_d, width: 2
  wire :dcd_pr_d, width: 2
  wire :dcd_priv_d, width: 2
  wire :dcd_sr_d, width: 2
  wire :dcd_casa_d, width: 2
  wire :dcd_ldstub_d, width: 2
  wire :dcd_alt_d, width: 2
  wire :dcd_alti_d, width: 2
  wire :dcd_swap_d, width: 2
  wire :dcd_done_d, width: 2
  wire :dcd_retry_d, width: 2
  wire :dcd_fsrc_rs1_d, width: 2
  wire :dcd_fsrc_rs2_d, width: 2
  wire :dcd_fpdest_single_d, width: 2
  wire :dcd_fp_rs1_single_d, width: 2
  wire :dcd_fp_rs2_single_d, width: 2
  wire :dcd_fsrsync_d, width: 2
  wire :dcd_callclass_d, width: 2
  wire :dcd_specbr_d, width: 2
  wire :dcd_specfp_d, width: 2
  wire :dcd_tcc_d, width: 2
  wire :dcd_sethi_d, width: 2
  wire :dcd_fpdisable_d, width: 2
  wire :dcd_wrtick_d, width: 2
  wire :dcd_lsize1_d, width: 2
  wire :del_dec_inst0_rs1_d, width: 5
  wire :del_dec_inst0_rs2_d, width: 5
  wire :del_dec_inst0_raw_rd_d, width: 5
  wire :del_dec_inst1_rs1_d, width: 5
  wire :del_dec_inst1_rs2_d, width: 5
  wire :del_dec_inst1_raw_rd_d, width: 5
  wire :del_dec_inst0_b31
  wire :del_dec_inst1_b31
  wire :del_dec_inst0_op3_d, width: 6
  wire :del_dec_inst1_op3_d, width: 6
  wire :del_dec_inst0_opf_d, width: 8
  wire :del_dec_inst1_opf_d, width: 8
  wire :del_dec_inst0_rd_d, width: 5
  wire :del_dec_inst1_rd_d, width: 5
  wire :del_dec_tid0_d, width: 2
  wire :del_dec_tid1_d, width: 2
  wire :del_dec_tid0_p, width: 2
  wire :del_dec_tid1_p, width: 2
  wire :del_dec_valid_e, width: 2
  wire :del_dec_pmu_valid_e, width: 2
  wire :del_dec_frf_r1_addr_d, width: 5
  wire :del_dec_frf_r2_addr_d, width: 5
  wire :del_dec_frf_r2_addr_e, width: 2
  wire :del_dec_frf_w_addr_d, width: 5
  wire :del_dec_irf_w_addr_d, width: 5
  wire :del_dec_fgu_op3_d, width: 6
  wire :del_dec_fgu_opf_d, width: 8
  wire :del_dec_fgu_tid_d, width: 3
  wire :del_dec_flush_m, width: 2
  wire :del_dec_flush_b, width: 2
  wire :del_dec_block_store_b, width: 8
  wire :del_dec_exc0_m, width: 5
  wire :del_dec_exc1_m, width: 5
  wire :del_dec_inst0_cnt, width: 2
  wire :del_dec_inst1_cnt, width: 2
  wire :del_dec_tid0_m, width: 2
  wire :del_dec_tid1_m, width: 2
  wire :del_dec_inst_valid_m, width: 2
  wire :del_dec_lsu_inst_m, width: 2
  wire :del_dec_fgu_inst_m, width: 2
  wire :del_dec_cti_inst_m, width: 2
  wire :del_dec_illegal_inst_m, width: 2
  wire :del_dec_icache_perr_m, width: 2
  wire :del_dec_priv_exc_m, width: 2
  wire :del_dec_hpriv_exc_m, width: 2
  wire :del_dec_fpdisable_exc_m, width: 2
  wire :del_dec_br_taken_m, width: 2
  wire :del_dec_done_inst_m, width: 2
  wire :del_dec_retry_inst_m, width: 2
  wire :del_dec_sir_inst_m, width: 2
  wire :del_dec_ds_m, width: 2
  wire :del_dec_annul_ds_m, width: 2
  wire :del_dec_fgu_sel_e, width: 2
  wire :del_dec_fgu_sel_m, width: 2
  wire :del_del_pick_d, width: 8
  wire :del_dec_sraddr_e, width: 5
  wire :del_dec_imm_asi_d, width: 8
  wire :del_dec_ldst_sz_e, width: 2
  wire :del_dec_lsu_tid0_d, width: 2
  wire :del_dec_lsu_tid1_d, width: 2
  wire :del_dec_lsu_rd_e, width: 5
  wire :del_del_test_addr0_p, width: 5
  wire :del_del_test_addr1_p, width: 5
  wire :del_dec_instr0_type_d, width: 10
  wire :del_dec_instr1_type_d, width: 10
  wire :del_dec_exu_clken, width: 2
  wire :del_del_tg_clken, width: 2
  wire :del_dec_true_valid_e, width: 2
  wire :del_dec_load_flush_w, width: 2
  wire :del_dec_raw_pick_p, width: 8
  wire :del_dec_ierr_d, width: 2
  wire :del_dec_block_store_stall, width: 8
  wire :ded0_clken
  wire :ded0_pku_isrc_rs1_p, width: 4
  wire :ded0_pku_isrc_rs2_p, width: 4
  wire :ded0_pku_isrc_rd_p, width: 4
  wire :ded0_dec_inst_d, width: 33
  wire :ded0_dec_inst_rs1_p, width: 5
  wire :ded0_dec_inst_rs2_p, width: 5
  wire :ded0_dec_inst_rs3_p, width: 5
  wire :ded0_ded_exc_d, width: 5
  wire :ded0_ded_perr_p
  wire :ded0_ded_ferr_p
  wire :ded0_ded_perr_d
  wire :ded0_ded_ferr_d
  wire :ded0_ded_legal_p
  wire :ded1_clken
  wire :ded1_pku_isrc_rs1_p, width: 4
  wire :ded1_pku_isrc_rs2_p, width: 4
  wire :ded1_pku_isrc_rd_p, width: 4
  wire :ded1_dec_inst_d, width: 33
  wire :ded1_dec_inst_rs1_p, width: 5
  wire :ded1_dec_inst_rs2_p, width: 5
  wire :ded1_dec_inst_rs3_p, width: 5
  wire :ded1_ded_exc_d, width: 5
  wire :ded1_ded_perr_p
  wire :ded1_ded_ferr_p
  wire :ded1_ded_perr_d
  wire :ded1_ded_ferr_d
  wire :ded1_ded_legal_p
  wire :dcd0_dec_inst_d, width: 32
  wire :dcd0_ded_perr_d
  wire :dcd0_ded_ferr_d
  wire :dcd0_dcd_lsu_sign_ext_d
  wire :dcd0_dcd_sethi_d
  wire :dcd0_dcd_priv_d
  wire :dcd0_dcd_fsrc_rs1_d
  wire :dcd0_dcd_fsrc_rs2_d
  wire :dcd0_dcd_fpdest_single_d
  wire :dcd0_dcd_fp_rs1_single_d
  wire :dcd0_dcd_fp_rs2_single_d
  wire :dcd0_dcd_fsrsync_d
  wire :dcd0_dcd_callclass_d
  wire :dcd0_dcd_specbr_d
  wire :dcd0_dcd_specfp_d
  wire :dcd0_dcd_tcc_d
  wire :dcd0_dcd_done_d
  wire :dcd0_dcd_retry_d
  wire :dcd0_dcd_load_d
  wire :dcd0_dcd_store_d
  wire :dcd0_dcd_lsdouble_d
  wire :dcd0_dcd_prefetch_d
  wire :dcd0_dcd_flush_d
  wire :dcd0_dcd_memstbar_d
  wire :dcd0_dcd_sr_d
  wire :dcd0_dcd_pr_d
  wire :dcd0_dcd_hpr_d
  wire :dcd0_dcd_casa_d
  wire :dcd0_dcd_ldstub_d
  wire :dcd0_dcd_alt_d
  wire :dcd0_dcd_alti_d
  wire :dcd0_dcd_swap_d
  wire :dcd0_dcd_lsize_d, width: 2
  wire :dcd0_dcd_killfgu_d
  wire :dcd0_dcd_exu_src_d
  wire :dcd0_dcd_save_restore_d
  wire :dcd0_dcd_sir_d
  wire :dcd0_dcd_stdfa_d
  wire :dcd0_dcd_fpdisable_d
  wire :dcd0_dcd_wrtick_d
  wire :dcd1_dec_inst_d, width: 32
  wire :dcd1_ded_perr_d
  wire :dcd1_ded_ferr_d
  wire :dcd1_dcd_lsu_sign_ext_d
  wire :dcd1_dcd_sethi_d
  wire :dcd1_dcd_priv_d
  wire :dcd1_dcd_fsrc_rs1_d
  wire :dcd1_dcd_fsrc_rs2_d
  wire :dcd1_dcd_fpdest_single_d
  wire :dcd1_dcd_fp_rs1_single_d
  wire :dcd1_dcd_fp_rs2_single_d
  wire :dcd1_dcd_fsrsync_d
  wire :dcd1_dcd_callclass_d
  wire :dcd1_dcd_specbr_d
  wire :dcd1_dcd_specfp_d
  wire :dcd1_dcd_tcc_d
  wire :dcd1_dcd_done_d
  wire :dcd1_dcd_retry_d
  wire :dcd1_dcd_load_d
  wire :dcd1_dcd_store_d
  wire :dcd1_dcd_lsdouble_d
  wire :dcd1_dcd_prefetch_d
  wire :dcd1_dcd_flush_d
  wire :dcd1_dcd_memstbar_d
  wire :dcd1_dcd_sr_d
  wire :dcd1_dcd_pr_d
  wire :dcd1_dcd_hpr_d
  wire :dcd1_dcd_casa_d
  wire :dcd1_dcd_ldstub_d
  wire :dcd1_dcd_alt_d
  wire :dcd1_dcd_alti_d
  wire :dcd1_dcd_swap_d
  wire :dcd1_dcd_lsize_d, width: 2
  wire :dcd1_dcd_killfgu_d
  wire :dcd1_dcd_exu_src_d
  wire :dcd1_dcd_save_restore_d
  wire :dcd1_dcd_sir_d
  wire :dcd1_dcd_stdfa_d
  wire :dcd1_dcd_fpdisable_d
  wire :dcd1_dcd_wrtick_d

  instance :del, DecDelCtl
  port :l2clk => [:del, :l2clk]
  port :del_scanin => [:del, :scan_in]
  port :tcu_pce_ov => [:del, :tcu_pce_ov]
  port :spc_aclk => [:del, :spc_aclk]
  port :spc_bclk => [:del, :spc_bclk]
  port :tcu_scan_en => [:del, :tcu_scan_en]
  port :lsu_dec_pmen => [:del, :lsu_dec_pmen]
  port :lsu_exu_pmen => [:del, :lsu_exu_pmen]
  port :spc_core_running_status => [:del, :spc_core_running_status]
  port :power_throttle => [:del, :power_throttle]
  port :lb_lbist_running => [:del, :lb_lbist_running]
  port :pku_idest_p => [:del, :pku_idest_p]
  port :pku_fdest_p => [:del, :pku_fdest_p]
  port :pku_fsrc_rd_p => [:del, :pku_fsrc_rd_p]
  port :pku_lsu_p => [:del, :pku_lsu_p]
  port :pku_fgu_p => [:del, :pku_fgu_p]
  port :pku_pdist_p => [:del, :pku_pdist_p]
  port :pku_twocycle_p => [:del, :pku_twocycle_p]
  port :pku_inst_cnt_brtaken00 => [:del, :pku_inst_cnt_brtaken00]
  port :pku_inst_cnt_brtaken01 => [:del, :pku_inst_cnt_brtaken01]
  port :pku_inst_cnt_brtaken02 => [:del, :pku_inst_cnt_brtaken02]
  port :pku_inst_cnt_brtaken03 => [:del, :pku_inst_cnt_brtaken03]
  port :pku_inst_cnt_brtaken04 => [:del, :pku_inst_cnt_brtaken04]
  port :pku_inst_cnt_brtaken05 => [:del, :pku_inst_cnt_brtaken05]
  port :pku_inst_cnt_brtaken06 => [:del, :pku_inst_cnt_brtaken06]
  port :pku_inst_cnt_brtaken07 => [:del, :pku_inst_cnt_brtaken07]
  port :pku_inst_cnt_brtaken10 => [:del, :pku_inst_cnt_brtaken10]
  port :pku_inst_cnt_brtaken11 => [:del, :pku_inst_cnt_brtaken11]
  port :pku_inst_cnt_brtaken12 => [:del, :pku_inst_cnt_brtaken12]
  port :pku_inst_cnt_brtaken13 => [:del, :pku_inst_cnt_brtaken13]
  port :pku_inst_cnt_brtaken14 => [:del, :pku_inst_cnt_brtaken14]
  port :pku_inst_cnt_brtaken15 => [:del, :pku_inst_cnt_brtaken15]
  port :pku_inst_cnt_brtaken16 => [:del, :pku_inst_cnt_brtaken16]
  port :pku_inst_cnt_brtaken17 => [:del, :pku_inst_cnt_brtaken17]
  port :exu_test_tid0 => [:del, :exu_test_tid0]
  port :exu_test_addr0 => [:del, :exu_test_addr0]
  port :exu_test_valid0 => [:del, :exu_test_valid0]
  port :exu_test_tid1 => [:del, :exu_test_tid1]
  port :exu_test_addr1 => [:del, :exu_test_addr1]
  port :exu_test_valid1 => [:del, :exu_test_valid1]
  port :ded_exc0_d => [:del, :ded_exc0_d]
  port :ded_exc1_d => [:del, :ded_exc1_d]
  port :tlu_dec_pstate_pef => [:del, :tlu_dec_pstate_pef]
  port :fgu_fprs_fef => [:del, :fgu_fprs_fef]
  port :tlu_dec_hpstate_hpriv => [:del, :tlu_dec_hpstate_hpriv]
  port :tlu_dec_pstate_priv => [:del, :tlu_dec_pstate_priv]
  port :dcd_wrtick_d => [:del, :dcd_wrtick_d]
  port :lsu_cpq_stall => [:del, :lsu_cpq_stall]
  port :dcd_callclass_d => [:del, :dcd_callclass_d]
  port :dcd_tcc_d => [:del, :dcd_tcc_d]
  port :dcd_specbr_d => [:del, :dcd_specbr_d]
  port :dcd_specfp_d => [:del, :dcd_specfp_d]
  port :dcd_exu_src_d => [:del, :dcd_exu_src_d]
  port :dcd_killfgu_d => [:del, :dcd_killfgu_d]
  port :dcd_sir_d => [:del, :dcd_sir_d]
  port :dcd_stdfa_d => [:del, :dcd_stdfa_d]
  port :pku_valid_e => [:del, :pku_valid_e]
  port :pku_annul_ds_dcti_brtaken0_e => [:del, :pku_annul_ds_dcti_brtaken0_e]
  port :pku_annul_ds_dcti_brtaken1_e => [:del, :pku_annul_ds_dcti_brtaken1_e]
  port :exu0_window_block => [:del, :exu0_window_block]
  port :exu1_window_block => [:del, :exu1_window_block]
  port :tlu_window_block => [:del, :tlu_window_block]
  port :fgu_idiv_stall => [:del, :fgu_idiv_stall]
  port :fgu_fdiv_stall => [:del, :fgu_fdiv_stall]
  port :fgu_ecc_asi_stall => [:del, :fgu_ecc_asi_stall]
  port :dcd_fpdisable_d => [:del, :dcd_fpdisable_d]
  port :dcd_lsize0_d => [:del, :dcd_lsize0_d]
  port :dcd_lsize1_d => [:del, :dcd_lsize1_d]
  port :dcd_lsu_sign_ext_d => [:del, :dcd_lsu_sign_ext_d]
  port :dcd_load_d => [:del, :dcd_load_d]
  port :dcd_store_d => [:del, :dcd_store_d]
  port :dcd_sethi_d => [:del, :dcd_sethi_d]
  port :dcd_lsdouble_d => [:del, :dcd_lsdouble_d]
  port :dcd_prefetch_d => [:del, :dcd_prefetch_d]
  port :dcd_flush_d => [:del, :dcd_flush_d]
  port :dcd_memstbar_d => [:del, :dcd_memstbar_d]
  port :dcd_pr_d => [:del, :dcd_pr_d]
  port :dcd_priv_d => [:del, :dcd_priv_d]
  port :dcd_hpr_d => [:del, :dcd_hpr_d]
  port :dcd_sr_d => [:del, :dcd_sr_d]
  port :dcd_casa_d => [:del, :dcd_casa_d]
  port :dcd_ldstub_d => [:del, :dcd_ldstub_d]
  port :dcd_alt_d => [:del, :dcd_alt_d]
  port :dcd_alti_d => [:del, :dcd_alti_d]
  port :dcd_swap_d => [:del, :dcd_swap_d]
  port :dcd_fsrc_rs1_d => [:del, :dcd_fsrc_rs1_d]
  port :dcd_fsrc_rs2_d => [:del, :dcd_fsrc_rs2_d]
  port :dcd_fpdest_single_d => [:del, :dcd_fpdest_single_d]
  port :dcd_fp_rs1_single_d => [:del, :dcd_fp_rs1_single_d]
  port :dcd_fp_rs2_single_d => [:del, :dcd_fp_rs2_single_d]
  port :dcd_fsrsync_d => [:del, :dcd_fsrsync_d]
  port :dcd_done_d => [:del, :dcd_done_d]
  port :dcd_retry_d => [:del, :dcd_retry_d]
  port :del_dec_inst0_rs1_d => [:del, :dec_inst0_rs1_d]
  port :del_dec_inst0_rs2_d => [:del, :dec_inst0_rs2_d]
  port :del_dec_inst0_raw_rd_d => [:del, :dec_inst0_raw_rd_d]
  port :del_dec_inst1_rs1_d => [:del, :dec_inst1_rs1_d]
  port :del_dec_inst1_rs2_d => [:del, :dec_inst1_rs2_d]
  port :del_dec_inst1_raw_rd_d => [:del, :dec_inst1_raw_rd_d]
  port :dcd_save_restore_d => [:del, :dcd_save_restore_d]
  port :ded_oddwin0_d => [:del, :ded_oddwin0_d]
  port :ded_oddwin1_d => [:del, :ded_oddwin1_d]
  port :ded_perr_p => [:del, :ded_perr_p]
  port :ded_ferr_p => [:del, :ded_ferr_p]
  port :ded_legal_p => [:del, :ded_legal_p]
  port :del_dec_inst0_b31 => [:del, :dec_inst0_b31]
  port :del_dec_inst1_b31 => [:del, :dec_inst1_b31]
  port :del_dec_inst0_op3_d => [:del, :dec_inst0_op3_d]
  port :del_dec_inst1_op3_d => [:del, :dec_inst1_op3_d]
  port :del_dec_inst0_opf_d => [:del, :dec_inst0_opf_d]
  port :del_dec_inst1_opf_d => [:del, :dec_inst1_opf_d]
  port :pku_base_pick_p => [:del, :pku_base_pick_p]
  port :pku_raw_pick0_p => [:del, :pku_raw_pick0_p]
  port :pku_raw_pick1_p => [:del, :pku_raw_pick1_p]
  port :pku_ds_e => [:del, :pku_ds_e]
  port :pku_load_flush_w => [:del, :pku_load_flush_w]
  port :tlu_flush_ifu => [:del, :tlu_flush_ifu]
  port :pku_flush_f1 => [:del, :pku_flush_f1]
  port :pku_flush_f2 => [:del, :pku_flush_f2]
  port :pku_flush_lm => [:del, :pku_flush_lm]
  port :pku_flush_lb => [:del, :pku_flush_lb]
  port :pku_flush_m => [:del, :pku_flush_m]
  port :pku_flush_b => [:del, :pku_flush_b]
  port :dec_br_taken_e1 => [:del, :dec_br_taken_e1]
  port :spu_mult_request => [:del, :spu_mult_request]
  port :lsu_block_store_stall => [:del, :lsu_block_store_stall]
  port :lsu_block_store_rd => [:del, :lsu_block_store_rd]
  port :lsu_block_store_tid => [:del, :lsu_block_store_tid]
  port :tlu_dtlb_reload_stall => [:del, :tlu_dtlb_reload_stall]
  port :tlu_pstate_am => [:del, :tlu_pstate_am]
  port [:del, :dec_valid0_d] => :dec_valid0_d
  port [:del, :dec_valid1_d] => :dec_valid1_d
  port [:del, :dec_decode0_d] => :dec_decode0_d
  port [:del, :dec_decode1_d] => :dec_decode1_d
  port [:del, :del_noshift0_d] => :del_noshift0_d
  port [:del, :del_noshift1_d] => :del_noshift1_d
  port [:del, :dec_inst0_rd_d] => :del_dec_inst0_rd_d
  port [:del, :dec_inst1_rd_d] => :del_dec_inst1_rd_d
  port [:del, :dec_tid0_d] => :del_dec_tid0_d
  port [:del, :dec_tid1_d] => :del_dec_tid1_d
  port [:del, :dec_tid0_p] => :del_dec_tid0_p
  port [:del, :dec_tid1_p] => :del_dec_tid1_p
  port [:del, :dec_valid_e] => :del_dec_valid_e
  port [:del, :dec_pmu_valid_e] => :del_dec_pmu_valid_e
  port [:del, :dec_fgu_valid_e] => :dec_fgu_valid_e
  port [:del, :dec_frf_r1_addr_d] => :del_dec_frf_r1_addr_d
  port [:del, :dec_frf_r2_addr_d] => :del_dec_frf_r2_addr_d
  port [:del, :dec_frf_r2_addr_e] => :del_dec_frf_r2_addr_e
  port [:del, :dec_frf_r1_vld_d] => :dec_frf_r1_vld_d
  port [:del, :dec_frf_r2_vld_d] => :dec_frf_r2_vld_d
  port [:del, :dec_frf_r1_32b_d] => :dec_frf_r1_32b_d
  port [:del, :dec_frf_r2_32b_d] => :dec_frf_r2_32b_d
  port [:del, :dec_frf_r1_odd32b_d] => :dec_frf_r1_odd32b_d
  port [:del, :dec_frf_r2_odd32b_d] => :dec_frf_r2_odd32b_d
  port [:del, :dec_frf_w_addr_d] => :del_dec_frf_w_addr_d
  port [:del, :dec_frf_w_vld_d] => :dec_frf_w_vld_d
  port [:del, :dec_frf_w_32b_d] => :dec_frf_w_32b_d
  port [:del, :dec_frf_w_odd32b_d] => :dec_frf_w_odd32b_d
  port [:del, :dec_spu_grant_d] => :dec_spu_grant_d
  port [:del, :dec_spu_grant_fgu_d] => :dec_spu_grant_fgu_d
  port [:del, :dec_exu_src_vld_d] => :dec_exu_src_vld_d
  port [:del, :dec_irf_w_addr_d] => :del_dec_irf_w_addr_d
  port [:del, :dec_frf_store_d] => :dec_frf_store_d
  port [:del, :dec_fsr_store_d] => :dec_fsr_store_d
  port [:del, :dec_fgu_op3_d] => :del_dec_fgu_op3_d
  port [:del, :dec_fgu_opf_d] => :del_dec_fgu_opf_d
  port [:del, :dec_fgu_decode_d] => :dec_fgu_decode_d
  port [:del, :dec_fgu_tid_d] => :del_dec_fgu_tid_d
  port [:del, :dec_flush_f1] => :dec_flush_f1
  port [:del, :dec_flush_f2] => :dec_flush_f2
  port [:del, :dec_flush_lm] => :dec_flush_lm
  port [:del, :dec_flush_lb] => :dec_flush_lb
  port [:del, :dec_flush_m] => :del_dec_flush_m
  port [:del, :dec_flush_b] => :del_dec_flush_b
  port [:del, :dec_block_store_b] => :del_dec_block_store_b
  port [:del, :dec_exc0_m] => :del_dec_exc0_m
  port [:del, :dec_exc1_m] => :del_dec_exc1_m
  port [:del, :dec_inst0_cnt] => :del_dec_inst0_cnt
  port [:del, :dec_inst1_cnt] => :del_dec_inst1_cnt
  port [:del, :dec_tid0_m] => :del_dec_tid0_m
  port [:del, :dec_tid1_m] => :del_dec_tid1_m
  port [:del, :dec_inst_valid_m] => :del_dec_inst_valid_m
  port [:del, :dec_lsu_inst_m] => :del_dec_lsu_inst_m
  port [:del, :dec_fgu_inst_m] => :del_dec_fgu_inst_m
  port [:del, :dec_cti_inst_m] => :del_dec_cti_inst_m
  port [:del, :dec_illegal_inst_m] => :del_dec_illegal_inst_m
  port [:del, :dec_icache_perr_m] => :del_dec_icache_perr_m
  port [:del, :dec_priv_exc_m] => :del_dec_priv_exc_m
  port [:del, :dec_hpriv_exc_m] => :del_dec_hpriv_exc_m
  port [:del, :dec_fpdisable_exc_m] => :del_dec_fpdisable_exc_m
  port [:del, :dec_br_taken_m] => :del_dec_br_taken_m
  port [:del, :dec_done_inst_m] => :del_dec_done_inst_m
  port [:del, :dec_retry_inst_m] => :del_dec_retry_inst_m
  port [:del, :dec_sir_inst_m] => :del_dec_sir_inst_m
  port [:del, :dec_ds_m] => :del_dec_ds_m
  port [:del, :dec_annul_ds_m] => :del_dec_annul_ds_m
  port [:del, :dec_fgu_sel_e] => :del_dec_fgu_sel_e
  port [:del, :dec_fgu_sel_m] => :del_dec_fgu_sel_m
  port [:del, :dec_lsu_sel0_e] => :dec_lsu_sel0_e
  port [:del, :dec_lsu_sel1_e] => :dec_lsu_sel1_e
  port [:del, :dec_rs1_addr0_e] => :dec_rs1_addr0_e
  port [:del, :dec_rs1_addr1_e] => :dec_rs1_addr1_e
  port [:del, :dec_lsu_sel0_upper_e] => :dec_lsu_sel0_upper_e
  port [:del, :dec_lsu_sel1_upper_e] => :dec_lsu_sel1_upper_e
  port [:del, :dec_lsu_sel0_lower_e] => :dec_lsu_sel0_lower_e
  port [:del, :dec_lsu_sel1_lower_e] => :dec_lsu_sel1_lower_e
  port [:del, :dec_rs1_addr0_upper_e] => :dec_rs1_addr0_upper_e
  port [:del, :dec_rs1_addr1_upper_e] => :dec_rs1_addr1_upper_e
  port [:del, :del_pick_d] => :del_del_pick_d
  port [:del, :dec_ld_inst_e] => :dec_ld_inst_e
  port [:del, :dec_st_inst_e] => :dec_st_inst_e
  port [:del, :dec_fsr_ldst_e] => :dec_fsr_ldst_e
  port [:del, :dec_fpldst_inst_e] => :dec_fpldst_inst_e
  port [:del, :dec_ldst_dbl_e] => :dec_ldst_dbl_e
  port [:del, :dec_pref_inst_e] => :dec_pref_inst_e
  port [:del, :dec_flush_inst_e] => :dec_flush_inst_e
  port [:del, :dec_memstbar_inst_e] => :dec_memstbar_inst_e
  port [:del, :dec_sr_inst_e] => :dec_sr_inst_e
  port [:del, :dec_pr_inst_e] => :dec_pr_inst_e
  port [:del, :dec_hpr_inst_e] => :dec_hpr_inst_e
  port [:del, :dec_casa_inst_e] => :dec_casa_inst_e
  port [:del, :dec_ldstub_inst_e] => :dec_ldstub_inst_e
  port [:del, :dec_swap_inst_e] => :dec_swap_inst_e
  port [:del, :dec_altspace_d] => :dec_altspace_d
  port [:del, :dec_sign_ext_e] => :dec_sign_ext_e
  port [:del, :dec_sraddr_e] => :del_dec_sraddr_e
  port [:del, :dec_imm_asi_vld_d] => :dec_imm_asi_vld_d
  port [:del, :dec_imm_asi_d] => :del_dec_imm_asi_d
  port [:del, :dec_ldst_sz_e] => :del_dec_ldst_sz_e
  port [:del, :dec_ld_inst_d] => :dec_ld_inst_d
  port [:del, :dec_lsu_tid0_d] => :del_dec_lsu_tid0_d
  port [:del, :dec_lsu_tid1_d] => :del_dec_lsu_tid1_d
  port [:del, :dec_lsu_tg_d] => :dec_lsu_tg_d
  port [:del, :dec_lsu_rd_e] => :del_dec_lsu_rd_e
  port [:del, :del_test0_sel_p] => :del_test0_sel_p
  port [:del, :del_twocycle0_std_p] => :del_twocycle0_std_p
  port [:del, :del_twocycle0_rs2_p] => :del_twocycle0_rs2_p
  port [:del, :del_default0_sel_p] => :del_default0_sel_p
  port [:del, :del_test1_sel_p] => :del_test1_sel_p
  port [:del, :del_twocycle1_std_p] => :del_twocycle1_std_p
  port [:del, :del_twocycle1_rs2_p] => :del_twocycle1_rs2_p
  port [:del, :del_default1_sel_p] => :del_default1_sel_p
  port [:del, :del_test_addr0_p] => :del_del_test_addr0_p
  port [:del, :del_test_addr1_p] => :del_del_test_addr1_p
  port [:del, :dec_instr0_type_d] => :del_dec_instr0_type_d
  port [:del, :dec_instr1_type_d] => :del_dec_instr1_type_d
  port [:del, :dec_exu_clken] => :del_dec_exu_clken
  port [:del, :del_tg_clken] => :del_del_tg_clken
  port [:del, :scan_out] => :del_scanout
  port [:del, :dec_true_valid_e] => :del_dec_true_valid_e
  port [:del, :dec_load_flush_w] => :del_dec_load_flush_w
  port [:del, :dec_lsu_sel0_d] => :dec_lsu_sel0_d
  port [:del, :dec_raw_pick_p] => :del_dec_raw_pick_p
  port [:del, :dec_ierr_d] => :del_dec_ierr_d
  port [:del, :dec_block_store_stall] => :del_dec_block_store_stall

  instance :ded0, DecDedCtl
  port :l2clk => [:ded0, :l2clk]
  port :ded0_scanin => [:ded0, :scan_in]
  port :tcu_pce_ov => [:ded0, :tcu_pce_ov]
  port :spc_aclk => [:ded0, :spc_aclk]
  port :spc_bclk => [:ded0, :spc_bclk]
  port :tcu_scan_en => [:ded0, :tcu_scan_en]
  port :ded0_clken => [:ded0, :clken]
  port :tlu_cerer_icdp => [:ded0, :tlu_cerer_icdp]
  port :del_test0_sel_p => [:ded0, :del_test_sel_p]
  port :del_twocycle0_std_p => [:ded0, :del_twocycle_std_p]
  port :del_twocycle0_rs2_p => [:ded0, :del_twocycle_rs2_p]
  port :del_default0_sel_p => [:ded0, :del_default_sel_p]
  port :del_test_addr0_p => [:ded0, :del_test_addr_p]
  port :ifu_buf0_inst0 => [:ded0, :ifu_buf0_inst0]
  port :ifu_buf0_inst1 => [:ded0, :ifu_buf0_inst1]
  port :ifu_buf0_inst2 => [:ded0, :ifu_buf0_inst2]
  port :ifu_buf0_inst3 => [:ded0, :ifu_buf0_inst3]
  port :ifu_buf0_excp0 => [:ded0, :ifu_buf0_excp0]
  port :ifu_buf0_excp1 => [:ded0, :ifu_buf0_excp1]
  port :ifu_buf0_excp2 => [:ded0, :ifu_buf0_excp2]
  port :ifu_buf0_excp3 => [:ded0, :ifu_buf0_excp3]
  port :del_noshift0_d => [:ded0, :del_noshift_d]
  port :pku_raw_pick0_p => [:ded0, :pku_raw_pick_p]
  port :ded0_pku_isrc_rs1_p => [:ded0, :pku_isrc_rs1_p]
  port :ded0_pku_isrc_rs2_p => [:ded0, :pku_isrc_rs2_p]
  port :ded0_pku_isrc_rd_p => [:ded0, :pku_isrc_rd_p]
  port :exu0_oddwin_b => [:ded0, :exu_oddwin_b]
  port [:ded0, :ded_oddwin_d] => :ded_oddwin0_d
  port [:ded0, :dec_inst_d] => :ded0_dec_inst_d
  port [:ded0, :dec_inst_rs1_p] => :ded0_dec_inst_rs1_p
  port [:ded0, :dec_inst_rs2_p] => :ded0_dec_inst_rs2_p
  port [:ded0, :dec_inst_rs3_p] => :ded0_dec_inst_rs3_p
  port [:ded0, :dec_inst_rs1_vld_p] => :dec_inst0_rs1_vld_p
  port [:ded0, :dec_inst_rs2_vld_p] => :dec_inst0_rs2_vld_p
  port [:ded0, :dec_inst_rs3_vld_p] => :dec_inst0_rs3_vld_p
  port [:ded0, :ded_exc_d] => :ded0_ded_exc_d
  port [:ded0, :ded_perr_p] => :ded0_ded_perr_p
  port [:ded0, :ded_ferr_p] => :ded0_ded_ferr_p
  port [:ded0, :ded_perr_d] => :ded0_ded_perr_d
  port [:ded0, :ded_ferr_d] => :ded0_ded_ferr_d
  port [:ded0, :ded_legal_p] => :ded0_ded_legal_p
  port [:ded0, :scan_out] => :ded0_scanout

  instance :ded1, DecDedCtl
  port :l2clk => [:ded1, :l2clk]
  port :ded1_scanin => [:ded1, :scan_in]
  port :tcu_pce_ov => [:ded1, :tcu_pce_ov]
  port :spc_aclk => [:ded1, :spc_aclk]
  port :spc_bclk => [:ded1, :spc_bclk]
  port :tcu_scan_en => [:ded1, :tcu_scan_en]
  port :ded1_clken => [:ded1, :clken]
  port :tlu_cerer_icdp => [:ded1, :tlu_cerer_icdp]
  port :del_test1_sel_p => [:ded1, :del_test_sel_p]
  port :del_twocycle1_std_p => [:ded1, :del_twocycle_std_p]
  port :del_twocycle1_rs2_p => [:ded1, :del_twocycle_rs2_p]
  port :del_default1_sel_p => [:ded1, :del_default_sel_p]
  port :del_test_addr1_p => [:ded1, :del_test_addr_p]
  port :ifu_buf0_inst4 => [:ded1, :ifu_buf0_inst0]
  port :ifu_buf0_inst5 => [:ded1, :ifu_buf0_inst1]
  port :ifu_buf0_inst6 => [:ded1, :ifu_buf0_inst2]
  port :ifu_buf0_inst7 => [:ded1, :ifu_buf0_inst3]
  port :ifu_buf0_excp4 => [:ded1, :ifu_buf0_excp0]
  port :ifu_buf0_excp5 => [:ded1, :ifu_buf0_excp1]
  port :ifu_buf0_excp6 => [:ded1, :ifu_buf0_excp2]
  port :ifu_buf0_excp7 => [:ded1, :ifu_buf0_excp3]
  port :del_noshift1_d => [:ded1, :del_noshift_d]
  port :pku_raw_pick1_p => [:ded1, :pku_raw_pick_p]
  port :ded1_pku_isrc_rs1_p => [:ded1, :pku_isrc_rs1_p]
  port :ded1_pku_isrc_rs2_p => [:ded1, :pku_isrc_rs2_p]
  port :ded1_pku_isrc_rd_p => [:ded1, :pku_isrc_rd_p]
  port :exu1_oddwin_b => [:ded1, :exu_oddwin_b]
  port [:ded1, :ded_oddwin_d] => :ded_oddwin1_d
  port [:ded1, :dec_inst_d] => :ded1_dec_inst_d
  port [:ded1, :dec_inst_rs1_p] => :ded1_dec_inst_rs1_p
  port [:ded1, :dec_inst_rs2_p] => :ded1_dec_inst_rs2_p
  port [:ded1, :dec_inst_rs3_p] => :ded1_dec_inst_rs3_p
  port [:ded1, :dec_inst_rs1_vld_p] => :dec_inst1_rs1_vld_p
  port [:ded1, :dec_inst_rs2_vld_p] => :dec_inst1_rs2_vld_p
  port [:ded1, :dec_inst_rs3_vld_p] => :dec_inst1_rs3_vld_p
  port [:ded1, :ded_exc_d] => :ded1_ded_exc_d
  port [:ded1, :ded_perr_p] => :ded1_ded_perr_p
  port [:ded1, :ded_ferr_p] => :ded1_ded_ferr_p
  port [:ded1, :ded_perr_d] => :ded1_ded_perr_d
  port [:ded1, :ded_ferr_d] => :ded1_ded_ferr_d
  port [:ded1, :ded_legal_p] => :ded1_ded_legal_p
  port [:ded1, :scan_out] => :ded1_scanout

  instance :dcd0, DecDcdCtl
  port :dcd0_dec_inst_d => [:dcd0, :dec_inst_d]
  port :dcd0_ded_perr_d => [:dcd0, :ded_perr_d]
  port :dcd0_ded_ferr_d => [:dcd0, :ded_ferr_d]
  port [:dcd0, :dcd_lsu_sign_ext_d] => :dcd0_dcd_lsu_sign_ext_d
  port [:dcd0, :dcd_sethi_d] => :dcd0_dcd_sethi_d
  port [:dcd0, :dcd_priv_d] => :dcd0_dcd_priv_d
  port [:dcd0, :dcd_fsrc_rs1_d] => :dcd0_dcd_fsrc_rs1_d
  port [:dcd0, :dcd_fsrc_rs2_d] => :dcd0_dcd_fsrc_rs2_d
  port [:dcd0, :dcd_fpdest_single_d] => :dcd0_dcd_fpdest_single_d
  port [:dcd0, :dcd_fp_rs1_single_d] => :dcd0_dcd_fp_rs1_single_d
  port [:dcd0, :dcd_fp_rs2_single_d] => :dcd0_dcd_fp_rs2_single_d
  port [:dcd0, :dcd_fsrsync_d] => :dcd0_dcd_fsrsync_d
  port [:dcd0, :dcd_callclass_d] => :dcd0_dcd_callclass_d
  port [:dcd0, :dcd_specbr_d] => :dcd0_dcd_specbr_d
  port [:dcd0, :dcd_specfp_d] => :dcd0_dcd_specfp_d
  port [:dcd0, :dcd_tcc_d] => :dcd0_dcd_tcc_d
  port [:dcd0, :dcd_done_d] => :dcd0_dcd_done_d
  port [:dcd0, :dcd_retry_d] => :dcd0_dcd_retry_d
  port [:dcd0, :dcd_load_d] => :dcd0_dcd_load_d
  port [:dcd0, :dcd_store_d] => :dcd0_dcd_store_d
  port [:dcd0, :dcd_lsdouble_d] => :dcd0_dcd_lsdouble_d
  port [:dcd0, :dcd_prefetch_d] => :dcd0_dcd_prefetch_d
  port [:dcd0, :dcd_flush_d] => :dcd0_dcd_flush_d
  port [:dcd0, :dcd_memstbar_d] => :dcd0_dcd_memstbar_d
  port [:dcd0, :dcd_sr_d] => :dcd0_dcd_sr_d
  port [:dcd0, :dcd_pr_d] => :dcd0_dcd_pr_d
  port [:dcd0, :dcd_hpr_d] => :dcd0_dcd_hpr_d
  port [:dcd0, :dcd_casa_d] => :dcd0_dcd_casa_d
  port [:dcd0, :dcd_ldstub_d] => :dcd0_dcd_ldstub_d
  port [:dcd0, :dcd_alt_d] => :dcd0_dcd_alt_d
  port [:dcd0, :dcd_alti_d] => :dcd0_dcd_alti_d
  port [:dcd0, :dcd_swap_d] => :dcd0_dcd_swap_d
  port [:dcd0, :dcd_lsize_d] => :dcd0_dcd_lsize_d
  port [:dcd0, :dcd_killfgu_d] => :dcd0_dcd_killfgu_d
  port [:dcd0, :dcd_exu_src_d] => :dcd0_dcd_exu_src_d
  port [:dcd0, :dcd_save_restore_d] => :dcd0_dcd_save_restore_d
  port [:dcd0, :dcd_sir_d] => :dcd0_dcd_sir_d
  port [:dcd0, :dcd_stdfa_d] => :dcd0_dcd_stdfa_d
  port [:dcd0, :dcd_fpdisable_d] => :dcd0_dcd_fpdisable_d
  port [:dcd0, :dcd_wrtick_d] => :dcd0_dcd_wrtick_d

  instance :dcd1, DecDcdCtl
  port :dcd1_dec_inst_d => [:dcd1, :dec_inst_d]
  port :dcd1_ded_perr_d => [:dcd1, :ded_perr_d]
  port :dcd1_ded_ferr_d => [:dcd1, :ded_ferr_d]
  port [:dcd1, :dcd_lsu_sign_ext_d] => :dcd1_dcd_lsu_sign_ext_d
  port [:dcd1, :dcd_sethi_d] => :dcd1_dcd_sethi_d
  port [:dcd1, :dcd_priv_d] => :dcd1_dcd_priv_d
  port [:dcd1, :dcd_fsrc_rs1_d] => :dcd1_dcd_fsrc_rs1_d
  port [:dcd1, :dcd_fsrc_rs2_d] => :dcd1_dcd_fsrc_rs2_d
  port [:dcd1, :dcd_fpdest_single_d] => :dcd1_dcd_fpdest_single_d
  port [:dcd1, :dcd_fp_rs1_single_d] => :dcd1_dcd_fp_rs1_single_d
  port [:dcd1, :dcd_fp_rs2_single_d] => :dcd1_dcd_fp_rs2_single_d
  port [:dcd1, :dcd_fsrsync_d] => :dcd1_dcd_fsrsync_d
  port [:dcd1, :dcd_callclass_d] => :dcd1_dcd_callclass_d
  port [:dcd1, :dcd_specbr_d] => :dcd1_dcd_specbr_d
  port [:dcd1, :dcd_specfp_d] => :dcd1_dcd_specfp_d
  port [:dcd1, :dcd_tcc_d] => :dcd1_dcd_tcc_d
  port [:dcd1, :dcd_done_d] => :dcd1_dcd_done_d
  port [:dcd1, :dcd_retry_d] => :dcd1_dcd_retry_d
  port [:dcd1, :dcd_load_d] => :dcd1_dcd_load_d
  port [:dcd1, :dcd_store_d] => :dcd1_dcd_store_d
  port [:dcd1, :dcd_lsdouble_d] => :dcd1_dcd_lsdouble_d
  port [:dcd1, :dcd_prefetch_d] => :dcd1_dcd_prefetch_d
  port [:dcd1, :dcd_flush_d] => :dcd1_dcd_flush_d
  port [:dcd1, :dcd_memstbar_d] => :dcd1_dcd_memstbar_d
  port [:dcd1, :dcd_sr_d] => :dcd1_dcd_sr_d
  port [:dcd1, :dcd_pr_d] => :dcd1_dcd_pr_d
  port [:dcd1, :dcd_hpr_d] => :dcd1_dcd_hpr_d
  port [:dcd1, :dcd_casa_d] => :dcd1_dcd_casa_d
  port [:dcd1, :dcd_ldstub_d] => :dcd1_dcd_ldstub_d
  port [:dcd1, :dcd_alt_d] => :dcd1_dcd_alt_d
  port [:dcd1, :dcd_alti_d] => :dcd1_dcd_alti_d
  port [:dcd1, :dcd_swap_d] => :dcd1_dcd_swap_d
  port [:dcd1, :dcd_lsize_d] => :dcd1_dcd_lsize_d
  port [:dcd1, :dcd_killfgu_d] => :dcd1_dcd_killfgu_d
  port [:dcd1, :dcd_exu_src_d] => :dcd1_dcd_exu_src_d
  port [:dcd1, :dcd_save_restore_d] => :dcd1_dcd_save_restore_d
  port [:dcd1, :dcd_sir_d] => :dcd1_dcd_sir_d
  port [:dcd1, :dcd_stdfa_d] => :dcd1_dcd_stdfa_d
  port [:dcd1, :dcd_fpdisable_d] => :dcd1_dcd_fpdisable_d
  port [:dcd1, :dcd_wrtick_d] => :dcd1_dcd_wrtick_d

  behavior do
    del_scanin <= scan_in
    ded0_scanin <= del_scanout
    ded1_scanin <= ded0_scanout
    scan_out <= ded1_scanout
    del_dec_inst0_rs1_d <= dec_inst0_d[18..14]
    del_dec_inst0_rs2_d <= dec_inst0_d[4..0]
    del_dec_inst0_raw_rd_d <= dec_inst0_d[29..25]
    del_dec_inst1_rs1_d <= dec_inst1_d[18..14]
    del_dec_inst1_rs2_d <= dec_inst1_d[4..0]
    del_dec_inst1_raw_rd_d <= dec_inst1_d[29..25]
    del_dec_inst0_b31 <= dec_inst0_d[31]
    del_dec_inst1_b31 <= dec_inst1_d[31]
    del_dec_inst0_op3_d <= dec_inst0_d[24..19]
    del_dec_inst1_op3_d <= dec_inst1_d[24..19]
    del_dec_inst0_opf_d <= dec_inst0_d[12..5]
    del_dec_inst1_opf_d <= dec_inst1_d[12..5]
    dec_inst0_rd_d <= del_dec_inst0_rd_d
    dec_inst1_rd_d <= del_dec_inst1_rd_d
    dec_tid0_d <= del_dec_tid0_d
    dec_tid1_d <= del_dec_tid1_d
    dec_tid0_p <= del_dec_tid0_p
    dec_tid1_p <= del_dec_tid1_p
    dec_valid_e <= del_dec_valid_e
    dec_pmu_valid_e <= del_dec_pmu_valid_e
    dec_frf_r1_addr_d <= del_dec_frf_r1_addr_d
    dec_frf_r2_addr_d <= del_dec_frf_r2_addr_d
    dec_frf_r2_addr_e <= del_dec_frf_r2_addr_e
    dec_frf_w_addr_d <= del_dec_frf_w_addr_d
    dec_irf_w_addr_d <= del_dec_irf_w_addr_d
    dec_fgu_op3_d <= del_dec_fgu_op3_d
    dec_fgu_opf_d <= del_dec_fgu_opf_d
    dec_fgu_tid_d <= del_dec_fgu_tid_d
    dec_flush_m <= del_dec_flush_m
    dec_flush_b <= del_dec_flush_b
    dec_block_store_b <= del_dec_block_store_b
    dec_exc0_m <= del_dec_exc0_m
    dec_exc1_m <= del_dec_exc1_m
    dec_inst0_cnt <= del_dec_inst0_cnt
    dec_inst1_cnt <= del_dec_inst1_cnt
    dec_tid0_m <= del_dec_tid0_m
    dec_tid1_m <= del_dec_tid1_m
    dec_inst_valid_m <= del_dec_inst_valid_m
    dec_lsu_inst_m <= del_dec_lsu_inst_m
    dec_fgu_inst_m <= del_dec_fgu_inst_m
    dec_cti_inst_m <= del_dec_cti_inst_m
    dec_illegal_inst_m <= del_dec_illegal_inst_m
    dec_icache_perr_m <= del_dec_icache_perr_m
    dec_priv_exc_m <= del_dec_priv_exc_m
    dec_hpriv_exc_m <= del_dec_hpriv_exc_m
    dec_fpdisable_exc_m <= del_dec_fpdisable_exc_m
    dec_br_taken_m <= del_dec_br_taken_m
    dec_done_inst_m <= del_dec_done_inst_m
    dec_retry_inst_m <= del_dec_retry_inst_m
    dec_sir_inst_m <= del_dec_sir_inst_m
    dec_ds_m <= del_dec_ds_m
    dec_annul_ds_m <= del_dec_annul_ds_m
    dec_fgu_sel_e <= del_dec_fgu_sel_e
    dec_fgu_sel_m <= del_dec_fgu_sel_m
    del_pick_d <= del_del_pick_d
    dec_sraddr_e <= del_dec_sraddr_e
    dec_imm_asi_d <= del_dec_imm_asi_d
    dec_ldst_sz_e <= del_dec_ldst_sz_e
    dec_lsu_tid0_d <= del_dec_lsu_tid0_d
    dec_lsu_tid1_d <= del_dec_lsu_tid1_d
    dec_lsu_rd_e <= del_dec_lsu_rd_e
    del_test_addr0_p <= del_del_test_addr0_p
    del_test_addr1_p <= del_del_test_addr1_p
    dec_instr0_type_d <= del_dec_instr0_type_d
    dec_instr1_type_d <= del_dec_instr1_type_d
    dec_exu_clken <= del_dec_exu_clken
    del_tg_clken <= del_del_tg_clken
    dec_true_valid_e <= del_dec_true_valid_e
    dec_load_flush_w <= del_dec_load_flush_w
    dec_raw_pick_p <= del_dec_raw_pick_p
    dec_ierr_d <= del_dec_ierr_d
    dec_block_store_stall <= del_dec_block_store_stall
    ded0_clken <= del_tg_clken[0]
    ded0_pku_isrc_rs1_p <= pku_isrc_rs1_p[3..0]
    ded0_pku_isrc_rs2_p <= pku_isrc_rs2_p[3..0]
    ded0_pku_isrc_rd_p <= pku_isrc_rd_p[3..0]
    dec_inst0_d <= ded0_dec_inst_d
    dec_inst0_rs1_p <= ded0_dec_inst_rs1_p
    dec_inst0_rs2_p <= ded0_dec_inst_rs2_p
    dec_inst0_rs3_p <= ded0_dec_inst_rs3_p
    ded_exc0_d <= ded0_ded_exc_d
    ded1_clken <= del_tg_clken[1]
    ded1_pku_isrc_rs1_p <= pku_isrc_rs1_p[7..4]
    ded1_pku_isrc_rs2_p <= pku_isrc_rs2_p[7..4]
    ded1_pku_isrc_rd_p <= pku_isrc_rd_p[7..4]
    dec_inst1_d <= ded1_dec_inst_d
    dec_inst1_rs1_p <= ded1_dec_inst_rs1_p
    dec_inst1_rs2_p <= ded1_dec_inst_rs2_p
    dec_inst1_rs3_p <= ded1_dec_inst_rs3_p
    ded_exc1_d <= ded1_ded_exc_d
    dcd0_dec_inst_d <= dec_inst0_d[31..0]
    dcd0_ded_perr_d <= ded0_ded_perr_d
    dcd0_ded_ferr_d <= ded0_ded_ferr_d
    dcd_lsize0_d <= dcd0_dcd_lsize_d
    dcd1_dec_inst_d <= dec_inst1_d[31..0]
    dcd1_ded_perr_d <= ded1_ded_perr_d
    dcd1_ded_ferr_d <= ded1_ded_ferr_d
    dcd_lsize1_d <= dcd1_dcd_lsize_d
    ded_perr_p <= cat(ded1_ded_perr_p, ded0_ded_perr_p)
    ded_ferr_p <= cat(ded1_ded_ferr_p, ded0_ded_ferr_p)
    ded_perr_d <= cat(ded1_ded_perr_d, ded0_ded_perr_d)
    ded_ferr_d <= cat(ded1_ded_ferr_d, ded0_ded_ferr_d)
    ded_legal_p <= cat(ded1_ded_legal_p, ded0_ded_legal_p)
    dcd_lsu_sign_ext_d <= cat(dcd1_dcd_lsu_sign_ext_d, dcd0_dcd_lsu_sign_ext_d)
    dcd_sethi_d <= cat(dcd1_dcd_sethi_d, dcd0_dcd_sethi_d)
    dcd_priv_d <= cat(dcd1_dcd_priv_d, dcd0_dcd_priv_d)
    dcd_fsrc_rs1_d <= cat(dcd1_dcd_fsrc_rs1_d, dcd0_dcd_fsrc_rs1_d)
    dcd_fsrc_rs2_d <= cat(dcd1_dcd_fsrc_rs2_d, dcd0_dcd_fsrc_rs2_d)
    dcd_fpdest_single_d <= cat(dcd1_dcd_fpdest_single_d, dcd0_dcd_fpdest_single_d)
    dcd_fp_rs1_single_d <= cat(dcd1_dcd_fp_rs1_single_d, dcd0_dcd_fp_rs1_single_d)
    dcd_fp_rs2_single_d <= cat(dcd1_dcd_fp_rs2_single_d, dcd0_dcd_fp_rs2_single_d)
    dcd_fsrsync_d <= cat(dcd1_dcd_fsrsync_d, dcd0_dcd_fsrsync_d)
    dcd_callclass_d <= cat(dcd1_dcd_callclass_d, dcd0_dcd_callclass_d)
    dcd_specbr_d <= cat(dcd1_dcd_specbr_d, dcd0_dcd_specbr_d)
    dcd_specfp_d <= cat(dcd1_dcd_specfp_d, dcd0_dcd_specfp_d)
    dcd_tcc_d <= cat(dcd1_dcd_tcc_d, dcd0_dcd_tcc_d)
    dcd_done_d <= cat(dcd1_dcd_done_d, dcd0_dcd_done_d)
    dcd_retry_d <= cat(dcd1_dcd_retry_d, dcd0_dcd_retry_d)
    dcd_load_d <= cat(dcd1_dcd_load_d, dcd0_dcd_load_d)
    dcd_store_d <= cat(dcd1_dcd_store_d, dcd0_dcd_store_d)
    dcd_lsdouble_d <= cat(dcd1_dcd_lsdouble_d, dcd0_dcd_lsdouble_d)
    dcd_prefetch_d <= cat(dcd1_dcd_prefetch_d, dcd0_dcd_prefetch_d)
    dcd_flush_d <= cat(dcd1_dcd_flush_d, dcd0_dcd_flush_d)
    dcd_memstbar_d <= cat(dcd1_dcd_memstbar_d, dcd0_dcd_memstbar_d)
    dcd_sr_d <= cat(dcd1_dcd_sr_d, dcd0_dcd_sr_d)
    dcd_pr_d <= cat(dcd1_dcd_pr_d, dcd0_dcd_pr_d)
    dcd_hpr_d <= cat(dcd1_dcd_hpr_d, dcd0_dcd_hpr_d)
    dcd_casa_d <= cat(dcd1_dcd_casa_d, dcd0_dcd_casa_d)
    dcd_ldstub_d <= cat(dcd1_dcd_ldstub_d, dcd0_dcd_ldstub_d)
    dcd_alt_d <= cat(dcd1_dcd_alt_d, dcd0_dcd_alt_d)
    dcd_alti_d <= cat(dcd1_dcd_alti_d, dcd0_dcd_alti_d)
    dcd_swap_d <= cat(dcd1_dcd_swap_d, dcd0_dcd_swap_d)
    dcd_killfgu_d <= cat(dcd1_dcd_killfgu_d, dcd0_dcd_killfgu_d)
    dcd_exu_src_d <= cat(dcd1_dcd_exu_src_d, dcd0_dcd_exu_src_d)
    dcd_save_restore_d <= cat(dcd1_dcd_save_restore_d, dcd0_dcd_save_restore_d)
    dcd_sir_d <= cat(dcd1_dcd_sir_d, dcd0_dcd_sir_d)
    dcd_stdfa_d <= cat(dcd1_dcd_stdfa_d, dcd0_dcd_stdfa_d)
    dcd_fpdisable_d <= cat(dcd1_dcd_fpdisable_d, dcd0_dcd_fpdisable_d)
    dcd_wrtick_d <= cat(dcd1_dcd_wrtick_d, dcd0_dcd_wrtick_d)
  end
end
