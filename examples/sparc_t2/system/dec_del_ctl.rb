# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: dec_del_ctl.v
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

# design/sys/iop/spc/dec/rtl/dec_del_ctl.v:35 (fixed configuration)
class DecDelCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dec_del_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :lsu_dec_pmen
  input :lsu_exu_pmen
  input :spc_core_running_status, width: 8
  input :power_throttle, width: 3
  input :lb_lbist_running
  input :pku_idest_p, width: 8
  input :pku_fdest_p, width: 8
  input :pku_fsrc_rd_p, width: 8
  input :pku_lsu_p, width: 8
  input :pku_fgu_p, width: 8
  input :pku_pdist_p, width: 8
  input :pku_twocycle_p, width: 8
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
  input :exu_test_tid0, width: 2
  input :exu_test_addr0, width: 5
  input :exu_test_valid0
  input :exu_test_tid1, width: 2
  input :exu_test_addr1, width: 5
  input :exu_test_valid1
  input :ded_exc0_d, width: 5
  input :ded_exc1_d, width: 5
  input :tlu_dec_pstate_pef, width: 8
  input :fgu_fprs_fef, width: 8
  input :tlu_dec_hpstate_hpriv, width: 8
  input :tlu_dec_pstate_priv, width: 8
  input :dcd_wrtick_d, width: 2
  input :lsu_cpq_stall
  input :dcd_callclass_d, width: 2
  input :dcd_tcc_d, width: 2
  input :dcd_specbr_d, width: 2
  input :dcd_specfp_d, width: 2
  input :dcd_exu_src_d, width: 2
  input :dcd_killfgu_d, width: 2
  input :dcd_sir_d, width: 2
  input :dcd_stdfa_d, width: 2
  input :pku_valid_e, width: 8
  input :pku_annul_ds_dcti_brtaken0_e, width: 8
  input :pku_annul_ds_dcti_brtaken1_e, width: 8
  input :exu0_window_block
  input :exu1_window_block
  input :tlu_window_block, width: 2
  input :fgu_idiv_stall, width: 2
  input :fgu_fdiv_stall
  input :fgu_ecc_asi_stall
  input :dcd_fpdisable_d, width: 2
  input :dcd_lsize0_d, width: 2
  input :dcd_lsize1_d, width: 2
  input :dcd_lsu_sign_ext_d, width: 2
  input :dcd_load_d, width: 2
  input :dcd_store_d, width: 2
  input :dcd_sethi_d, width: 2
  input :dcd_lsdouble_d, width: 2
  input :dcd_prefetch_d, width: 2
  input :dcd_flush_d, width: 2
  input :dcd_memstbar_d, width: 2
  input :dcd_pr_d, width: 2
  input :dcd_priv_d, width: 2
  input :dcd_hpr_d, width: 2
  input :dcd_sr_d, width: 2
  input :dcd_casa_d, width: 2
  input :dcd_ldstub_d, width: 2
  input :dcd_alt_d, width: 2
  input :dcd_alti_d, width: 2
  input :dcd_swap_d, width: 2
  input :dcd_fsrc_rs1_d, width: 2
  input :dcd_fsrc_rs2_d, width: 2
  input :dcd_fpdest_single_d, width: 2
  input :dcd_fp_rs1_single_d, width: 2
  input :dcd_fp_rs2_single_d, width: 2
  input :dcd_fsrsync_d, width: 2
  input :dcd_done_d, width: 2
  input :dcd_retry_d, width: 2
  input :dec_inst0_rs1_d, width: 5
  input :dec_inst0_rs2_d, width: 5
  input :dec_inst0_raw_rd_d, width: 5
  input :dec_inst1_rs1_d, width: 5
  input :dec_inst1_rs2_d, width: 5
  input :dec_inst1_raw_rd_d, width: 5
  input :dcd_save_restore_d, width: 2
  input :ded_oddwin0_d
  input :ded_oddwin1_d
  input :ded_perr_p, width: 2
  input :ded_ferr_p, width: 2
  input :ded_legal_p, width: 2
  input :dec_inst0_b31
  input :dec_inst1_b31
  input :dec_inst0_op3_d, width: 6
  input :dec_inst1_op3_d, width: 6
  input :dec_inst0_opf_d, width: 8
  input :dec_inst1_opf_d, width: 8
  input :pku_base_pick_p, width: 8
  input :pku_raw_pick0_p, width: 4
  input :pku_raw_pick1_p, width: 4
  input :pku_ds_e, width: 8
  input :pku_load_flush_w, width: 8
  input :tlu_flush_ifu, width: 8
  input :pku_flush_f1, width: 8
  input :pku_flush_f2, width: 8
  input :pku_flush_lm, width: 8
  input :pku_flush_lb, width: 8
  input :pku_flush_m, width: 8
  input :pku_flush_b, width: 8
  input :dec_br_taken_e1, width: 2
  input :spu_mult_request
  input :lsu_block_store_stall
  input :lsu_block_store_rd, width: 2
  input :lsu_block_store_tid, width: 3
  input :tlu_dtlb_reload_stall
  input :tlu_pstate_am, width: 8
  output :dec_valid0_d
  output :dec_valid1_d
  output :dec_decode0_d
  output :dec_decode1_d
  output :del_noshift0_d
  output :del_noshift1_d
  output :dec_inst0_rd_d, width: 5
  output :dec_inst1_rd_d, width: 5
  output :dec_tid0_d, width: 2
  output :dec_tid1_d, width: 2
  output :dec_tid0_p, width: 2
  output :dec_tid1_p, width: 2
  output :dec_valid_e, width: 2
  output :dec_pmu_valid_e, width: 2
  output :dec_fgu_valid_e
  output :dec_frf_r1_addr_d, width: 5
  output :dec_frf_r2_addr_d, width: 5
  output :dec_frf_r2_addr_e, width: 2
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
  output :dec_spu_grant_d
  output :dec_spu_grant_fgu_d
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
  output :dec_block_store_b, width: 8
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
  output :dec_ds_m, width: 2
  output :dec_annul_ds_m, width: 2
  output :dec_fgu_sel_e, width: 2
  output :dec_fgu_sel_m, width: 2
  output :dec_lsu_sel0_e
  output :dec_lsu_sel1_e
  output :dec_rs1_addr0_e
  output :dec_rs1_addr1_e
  output :dec_lsu_sel0_upper_e
  output :dec_lsu_sel1_upper_e
  output :dec_lsu_sel0_lower_e
  output :dec_lsu_sel1_lower_e
  output :dec_rs1_addr0_upper_e
  output :dec_rs1_addr1_upper_e
  output :del_pick_d, width: 8
  output :dec_ld_inst_e
  output :dec_st_inst_e
  output :dec_fsr_ldst_e
  output :dec_fpldst_inst_e
  output :dec_ldst_dbl_e
  output :dec_pref_inst_e
  output :dec_flush_inst_e
  output :dec_memstbar_inst_e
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
  output :dec_ldst_sz_e, width: 2
  output :dec_ld_inst_d
  output :dec_lsu_tid0_d, width: 2
  output :dec_lsu_tid1_d, width: 2
  output :dec_lsu_tg_d
  output :dec_lsu_rd_e, width: 5
  output :del_test0_sel_p
  output :del_twocycle0_std_p
  output :del_twocycle0_rs2_p
  output :del_default0_sel_p
  output :del_test1_sel_p
  output :del_twocycle1_std_p
  output :del_twocycle1_rs2_p
  output :del_default1_sel_p
  output :del_test_addr0_p, width: 5
  output :del_test_addr1_p, width: 5
  output :dec_instr0_type_d, width: 10
  output :dec_instr1_type_d, width: 10
  output :dec_exu_clken, width: 2
  output :del_tg_clken, width: 2
  output :scan_out
  output :dec_true_valid_e, width: 2
  output :dec_load_flush_w, width: 2
  output :dec_lsu_sel0_d
  output :dec_raw_pick_p, width: 8
  output :dec_ierr_d, width: 2
  output :dec_block_store_stall, width: 8

  wire :l1clk
  wire :spares_scanin
  wire :spares_scanout
  wire :pmu_valid_d, width: 2
  wire :spare_5_0_lat_unused, width: 4
  wire :pmu_valid_e, width: 2
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :callinst0_d
  wire :callinst1_d
  wire :pdecode0_in, width: 7
  wire :pdecode1_in, width: 7
  wire :pdecode2_in, width: 7
  wire :pdecode3_in, width: 7
  wire :pdec0_in, width: 7
  wire :pdecode0_d, width: 7
  wire :pdecode0f_scanin
  wire :pdecode0f_scanout
  wire :idest0_d
  wire :fdest0_d
  wire :fsrc0_rd_d
  wire :lsu0_d
  wire :fgu0_d
  wire :pdist0_d
  wire :twocycle0_d
  wire :pdecode4_in, width: 7
  wire :pdecode5_in, width: 7
  wire :pdecode6_in, width: 7
  wire :pdecode7_in, width: 7
  wire :pdec1_in, width: 7
  wire :pdecode1_d, width: 7
  wire :pdecode1f_scanin
  wire :pdecode1f_scanout
  wire :idest1_d
  wire :fdest1_d
  wire :fsrc1_rd_d
  wire :lsu1_d
  wire :fgu1_d
  wire :pdist1_d
  wire :twocycle1_d
  wire :final_pick_p, width: 8
  wire :shift0_d
  wire :raw_pick0_in, width: 4
  wire :pick0_d, width: 4
  wire :pick0_in, width: 4
  wire :pick0f_scanin
  wire :pick0f_scanout
  wire :shift1_d
  wire :raw_pick1_in, width: 4
  wire :pick1_d, width: 4
  wire :pick1_in, width: 4
  wire :pick1f_scanin
  wire :pick1f_scanout
  wire :privstatef_scanin
  wire :privstatef_scanout
  wire :tlu_priv, width: 8
  wire :tlu_hpriv, width: 8
  wire :fef_scanin
  wire :fef_scanout
  wire :tlu_pef, width: 8
  wire :fgu_fef, width: 8
  wire :priv_d, width: 2
  wire :hpriv_d, width: 2
  wire :fpdis_d, width: 2
  wire :inst0_cnt_brtaken0, width: 2
  wire :inst0_cnt_brtaken1, width: 2
  wire :inst1_cnt_brtaken0, width: 2
  wire :inst1_cnt_brtaken1, width: 2
  wire :br_taken_e, width: 2
  wire :ifetch_err_e, width: 2
  wire :inst0_cnt, width: 2
  wire :inst1_cnt, width: 2
  wire :instcntf_scanin
  wire :instcntf_scanout
  wire :exutestf_scanin
  wire :exutestf_scanout
  wire :ttid0_p, width: 2
  wire :ttid1_p, width: 2
  wire :test_stall0_in
  wire :test_stall1_in
  wire :teststallf_scanin
  wire :teststallf_scanout
  wire :test_stall0
  wire :test_stall1
  wire :twocycle_p, width: 2
  wire :twocycle0_sel_p
  wire :twocycle1_sel_p
  wire :tid0_p, width: 2
  wire :tid1_p, width: 2
  wire :tid0_d, width: 2
  wire :tid1_d, width: 2
  wire :valid_d_in, width: 8
  wire :valid_d, width: 8
  wire :val_df_scanin
  wire :val_df_scanout
  wire :valid0_d_in
  wire :valid1_d_in
  wire :valid_df_scanin
  wire :valid_df_scanout
  wire :valid0_d
  wire :valid1_d
  wire :dtlb_reloadf_scanin
  wire :dtlb_reloadf_scanout
  wire :dtlb_reload, width: 2
  wire :dtlb_reload_stall
  wire :block_store0f_scanin
  wire :block_store0f_scanout
  wire :pre_block_store_stall
  wire :block_store_stall_in
  wire :block_store_stall
  wire :reset_block_store_stall
  wire :block_storef_scanin
  wire :block_storef_scanout
  wire :block_store_rd_in, width: 5
  wire :block_store_rd, width: 5
  wire :block_store_rdhif_scanin
  wire :block_store_rdhif_scanout
  wire :block_store_rdlof_scanin
  wire :block_store_rdlof_scanout
  wire :block_store_tid_in, width: 3
  wire :block_store_tid, width: 3
  wire :block_store_tidf_scanin
  wire :block_store_tidf_scanout
  wire :block_store_stall0
  wire :block_store_stall1
  wire :cpq_stall_in
  wire :cpq_stallf_scanin
  wire :cpq_stallf_scanout
  wire :cpq_stall
  wire :fecc_stall_in
  wire :fecc_stallf_scanin
  wire :fecc_stallf_scanout
  wire :fecc_stall
  wire :block_resetf_scanin
  wire :block_resetf_scanout
  wire :block_rst_cnt_in, width: 3
  wire :block_rst_cnt, width: 3
  wire :block_store_e_scanin
  wire :block_store_e_scanout
  wire :block_store_stall_e
  wire :block_store_tid_e, width: 3
  wire :block_store_m_scanin
  wire :block_store_m_scanout
  wire :block_store_stall_m
  wire :block_store_tid_m, width: 3
  wire :block_store_b_scanin
  wire :block_store_b_scanout
  wire :block_store_stall_b
  wire :block_store_tid_b, width: 3
  wire :set_lfavor
  wire :lsusel0_d
  wire :reset_lfavor
  wire :lfavor_in
  wire :lfavor
  wire :lfavorf_scanin
  wire :lfavorf_scanout
  wire :set_ffavor
  wire :fgusel0_d
  wire :reset_ffavor
  wire :ffavor_in
  wire :ffavor
  wire :ffavorf_scanin
  wire :ffavorf_scanout
  wire :set_sffavor
  wire :lsu_float_case
  wire :reset_sffavor
  wire :sffavor_in
  wire :sffavor
  wire :sffavorf_scanin
  wire :sffavorf_scanout
  wire :mult_request_in
  wire :mult_request
  wire :mulrequestf_scanin
  wire :mulrequestf_scanout
  wire :crypto_mult_case0
  wire :crypto_mult_case1
  wire :set_cmfavor
  wire :reset_cmfavor
  wire :cmfavor
  wire :cmfavor_grant_d
  wire :idiv_hole_d
  wire :idiv_stall_d, width: 2
  wire :pdistblock_d
  wire :cmfavor_in
  wire :cmfavorf_scanin
  wire :cmfavorf_scanout
  wire :pdistblock_in, width: 2
  wire :pdistblockf_scanin
  wire :pdistblockf_scanout
  wire :pdistblock, width: 2
  wire :pdistrdf_scanin
  wire :pdistrdf_scanout
  wire :pdist_rd, width: 5
  wire :pdisttidf_scanin
  wire :pdisttidf_scanout
  wire :pdist_tid, width: 3
  wire :twocycle0_d_in
  wire :twocycle0_df_scanin
  wire :twocycle0_df_scanout
  wire :twocycle0_stall
  wire :twocycle1_d_in
  wire :twocycle1_df_scanin
  wire :twocycle1_df_scanout
  wire :twocycle1_stall
  wire :int_hole0_in
  wire :inthole0_df_scanin
  wire :inthole0_df_scanout
  wire :int_hole0_stall, width: 3
  wire :int_hole1_in
  wire :inthole1_df_scanin
  wire :inthole1_df_scanout
  wire :int_hole1_stall, width: 3
  wire :divstall_df_scanin
  wire :divstall_df_scanout
  wire :fdiv_stall_d
  wire :window_stall_in, width: 2
  wire :windowstall_df_scanin
  wire :windowstall_df_scanout
  wire :window_stall_d, width: 2
  wire :exu_clken_in, width: 2
  wire :exu_clkenf_scanin
  wire :exu_clkenf_scanout
  wire :block0
  wire :power_stall, width: 8
  wire :block1
  wire :legal_f_scanin
  wire :legal_f_scanout
  wire :legal_d, width: 2
  wire :illegal0_d
  wire :ifetch_err_d, width: 2
  wire :illegal1_d
  wire :perr_d, width: 2
  wire :illegal_d, width: 2
  wire :illegal_f_scanin
  wire :illegal_f_scanout
  wire :illegal_e, width: 2
  wire :fpdisable_exc_d, width: 2
  wire :fpdisable_exc_f_scanin
  wire :fpdisable_exc_f_scanout
  wire :fpdisable_exc_e, width: 2
  wire :priv_exc_d, width: 2
  wire :hpriv_exc_d, width: 2
  wire :parity_err_f_scanin
  wire :parity_err_f_scanout
  wire :icdp_perr_d, width: 2
  wire :exc_f_scanin
  wire :exc_f_scanout
  wire :priv_exc_e, width: 2
  wire :hpriv_exc_e, width: 2
  wire :icdp_perr_e, width: 2
  wire :ffavor_real
  wire :lfavor_real
  wire :fguselect_d, width: 2
  wire :tgsel_f_scanin
  wire :tgsel_f_scanout
  wire :twocycle0_stall_e
  wire :twocycle1_stall_e
  wire :decode_lsu0_e
  wire :decode_lsu1_e
  wire :pstate_am_in, width: 2
  wire :rs1_addr0_d
  wire :decode_lsu0_d
  wire :casa_or_pst_d
  wire :rs1_addr1_d
  wire :decode_lsu1_d
  wire :lsu_sel0_lower_d
  wire :lsu_sel1_lower_d
  wire :lsu_sel0_upper_d
  wire :lsu_sel1_upper_d
  wire :rs1_addr0_upper_d
  wire :rs1_addr1_upper_d
  wire :exuself_scanin
  wire :exuself_scanout
  wire :tgselm_f_scanin
  wire :tgselm_f_scanout
  wire :store_float, width: 2
  wire :i0_rd, width: 5
  wire :i1_rd, width: 5
  wire :i0_rd_remap_d, width: 5
  wire :i1_rd_remap_d, width: 5
  wire :f0_rs1, width: 5
  wire :f0_rs2, width: 5
  wire :f0_rd, width: 5
  wire :f1_rs1, width: 5
  wire :f1_rs2, width: 5
  wire :f1_rd, width: 5
  wire :inst0_rs2, width: 5
  wire :inst1_rs2, width: 5
  wire :frf_r2addre_f_scanin
  wire :frf_r2addre_f_scanout
  wire :inst0_rs2_raw_bit0
  wire :inst1_rs2_raw_bit0
  wire :fsr_store0
  wire :fsr_store1
  wire :flush_lexc_m
  wire :ifetch_err_f_scanin
  wire :ifetch_err_f_scanout
  wire :ifetcherr_f_scanin
  wire :ifetcherr_f_scanout
  wire :true_valid_d, width: 2
  wire :truevalid_f_scanin
  wire :truevalid_f_scanout
  wire :illegal0_pmu_d
  wire :illegal1_pmu_d
  wire :illegal_pmu_d, width: 2
  wire :priv_exc_pmu_d, width: 2
  wire :hpriv_exc_pmu_d, width: 2
  wire :fpdisable_exc_pmu_d, width: 2
  wire :valid_e, width: 2
  wire :ls_valid_e, width: 2
  wire :decode_fgu0_d
  wire :decode_fgu1_d
  wire :fgudec_f_scanin
  wire :fgudec_f_scanout
  wire :decode_fgu0_e
  wire :decode_fgu1_e
  wire :lsudec_f_scanin
  wire :lsudec_f_scanout
  wire :st_inst_d
  wire :fsr_ldst_d
  wire :ldste_f_scanin
  wire :ldste_f_scanout
  wire :ld_inst_e
  wire :st_inst_e
  wire :fsr_ldst_e
  wire :lsu_valid_e
  wire :fpldst_d
  wire :load_float0_d
  wire :store_float0_d
  wire :load_float1_d
  wire :store_float1_d
  wire :lsdouble_d
  wire :prefetch_d
  wire :flush_d
  wire :memstbar_d
  wire :pr_d
  wire :hpr_d
  wire :sr_d
  wire :pst_d
  wire :casa_d
  wire :ldstub_d
  wire :swap_d
  wire :altspacei_d
  wire :sign_ext_d
  wire :lsize_d, width: 2
  wire :ldme_f_scanin
  wire :ldme_f_scanout
  wire :fpldst_e
  wire :lsdouble_e
  wire :prefetch_e
  wire :flush_e
  wire :memstbar_e
  wire :hpr_e
  wire :pr_e
  wire :sr_e
  wire :casa_e
  wire :ldstub_e
  wire :swap_e
  wire :sign_ext_e
  wire :lsize_e, width: 2
  wire :sraddr_d, width: 5
  wire :sraddr_f_scanin
  wire :sraddr_f_scanout
  wire :sraddr_e, width: 5
  wire :lsu_rd0_msb
  wire :lsu_rd1_msb
  wire :lsu_rd_d, width: 5
  wire :lsurd_f_scanin
  wire :lsurd_f_scanout
  wire :lsu_rd_e, width: 5
  wire :ds_m_in, width: 2
  wire :ds_m_scanin
  wire :ds_m_scanout
  wire :annul_ds_dcti_e, width: 8
  wire :annul_ds_m_in, width: 2
  wire :annul_m_scanin
  wire :annul_m_scanout
  wire :tid_e_scanin
  wire :tid_e_scanout
  wire :tid1_e, width: 2
  wire :tid0_e, width: 2
  wire :tid_m_scanin
  wire :tid_m_scanout
  wire :dec_e_scanin
  wire :dec_e_scanout
  wire :decode1_raw_e
  wire :decode0_raw_e
  wire :decode1_e
  wire :decode0_e
  wire :dec_m_scanin
  wire :dec_m_scanout
  wire :inst_valid_m, width: 2
  wire :is_lsu1_d
  wire :is_lsu0_d
  wire :is_fgu1_d
  wire :is_fgu0_d
  wire :cti_d, width: 2
  wire :inst_e_scanin
  wire :inst_e_scanout
  wire :exc1_e, width: 5
  wire :exc0_e, width: 5
  wire :is_lsu_e, width: 2
  wire :is_fgu_e, width: 2
  wire :cti_e, width: 2
  wire :inst_m_scanin
  wire :inst_m_scanout
  wire :exc1_m, width: 5
  wire :exc0_m, width: 5
  wire :flush_lexc_e
  wire :flush_lexc_f_scanin
  wire :flush_lexc_f_scanout
  wire :illegal_priv_m_scanin
  wire :illegal_priv_m_scanout
  wire :illegal_inst_m, width: 2
  wire :priv_exc_m, width: 2
  wire :hpriv_exc_m, width: 2
  wire :fpdisable_exc_m, width: 2
  wire :br_taken_m, width: 2
  wire :icdp_perr_m, width: 2
  wire :done_d, width: 2
  wire :retry_d, width: 2
  wire :sir_d, width: 2
  wire :done_retry_e_scanin
  wire :done_retry_e_scanout
  wire :done_e, width: 2
  wire :retry_e, width: 2
  wire :sir_e, width: 2
  wire :done_retry_m_scanin
  wire :done_retry_m_scanout
  wire :done_inst_m, width: 2
  wire :retry_inst_m, width: 2
  wire :sir_inst_m, width: 2
  wire :atomic_d, width: 2
  wire :l2miss0_d
  wire :l2miss1_d
  wire :itlbmiss0_d
  wire :itlbmiss1_d
  wire :icmiss0_d
  wire :icmiss1_d
  wire :other0_d
  wire :branch0_d
  wire :other1_d
  wire :branch1_d
  wire :power_stall1f_scanin
  wire :power_stall1f_scanout
  wire :power_stall_in, width: 8
  wire :thread_activef_scanin
  wire :thread_activef_scanout
  wire :thread_active, width: 8
  wire :power_throttle1f_scanin
  wire :power_throttle1f_scanout
  wire :power_throt0, width: 3
  wire :power_throttle1, width: 3
  wire :power_throttle02_f_scanin
  wire :power_throttle02_f_scanout
  wire :power_throttle0, width: 3
  wire :power_throttle01_f_scanin
  wire :power_throttle01_f_scanout
  wire :power_throttle00_f_scanin
  wire :power_throttle00_f_scanout
  wire :change_power_stall
  wire :new_power_stall, width: 8
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :spare_5_0_lat_din, width: 6
  wire :spare_5_0_lat_dout, width: 6
  wire :pdecode0f_dout, width: 7
  wire :pdecode1f_dout, width: 7
  wire :pick0f_dout, width: 4
  wire :pick1f_dout, width: 4
  wire :privstatef_din, width: 16
  wire :privstatef_dout, width: 16
  wire :fef_din, width: 16
  wire :fef_dout, width: 16
  wire :instcntf_din, width: 4
  wire :instcntf_dout, width: 4
  wire :exutestf_din, width: 16
  wire :exutestf_dout, width: 16
  wire :teststallf_din, width: 2
  wire :teststallf_dout, width: 2
  wire :val_df_dout, width: 8
  wire :valid_df_din, width: 2
  wire :valid_df_dout, width: 2
  wire :dtlb_reloadf_din, width: 2
  wire :dtlb_reloadf_dout, width: 2
  wire :block_store_rdhif_din, width: 2
  wire :block_store_rdhif_dout, width: 2
  wire :block_store_rdlof_din, width: 3
  wire :block_store_rdlof_dout, width: 3
  wire :block_store_tidf_dout, width: 3
  wire :block_resetf_dout, width: 3
  wire :block_store_e_din, width: 4
  wire :block_store_e_dout, width: 4
  wire :block_store_m_din, width: 4
  wire :block_store_m_dout, width: 4
  wire :block_store_b_din, width: 4
  wire :block_store_b_dout, width: 4
  wire :pdistblockf_dout, width: 2
  wire :pdistrdf_dout, width: 5
  wire :pdisttidf_dout, width: 3
  wire :inthole0_df_din, width: 3
  wire :inthole0_df_dout, width: 3
  wire :inthole1_df_din, width: 3
  wire :inthole1_df_dout, width: 3
  wire :divstall_df_din, width: 3
  wire :divstall_df_dout, width: 3
  wire :windowstall_df_dout, width: 2
  wire :exu_clkenf_dout, width: 2
  wire :legal_f_dout, width: 2
  wire :illegal_f_dout, width: 2
  wire :fpdisable_exc_f_dout, width: 2
  wire :parity_err_f_dout, width: 2
  wire :exc_f_din, width: 6
  wire :exc_f_dout, width: 6
  wire :tgsel_f_din, width: 4
  wire :tgsel_f_dout, width: 4
  wire :exuself_din, width: 8
  wire :exuself_dout, width: 8
  wire :tgselm_f_dout, width: 2
  wire :frf_r2addre_f_din, width: 2
  wire :frf_r2addre_f_dout, width: 2
  wire :ifetch_err_f_dout, width: 2
  wire :ifetcherr_f_dout, width: 2
  wire :truevalid_f_dout, width: 2
  wire :fgudec_f_din, width: 2
  wire :fgudec_f_dout, width: 2
  wire :lsudec_f_din, width: 2
  wire :lsudec_f_dout, width: 2
  wire :ldste_f_din, width: 3
  wire :ldste_f_dout, width: 3
  wire :ldme_f_din, width: 14
  wire :ldme_f_dout, width: 14
  wire :sraddr_f_dout, width: 5
  wire :lsurd_f_dout, width: 5
  wire :ds_m_dout, width: 2
  wire :annul_m_dout, width: 2
  wire :tid_e_din, width: 4
  wire :tid_e_dout, width: 4
  wire :tid_m_din, width: 4
  wire :tid_m_dout, width: 4
  wire :dec_e_din, width: 2
  wire :dec_e_dout, width: 2
  wire :dec_m_din, width: 2
  wire :dec_m_dout, width: 2
  wire :inst_e_din, width: 16
  wire :inst_e_dout, width: 16
  wire :inst_m_din, width: 16
  wire :inst_m_dout, width: 16
  wire :illegal_priv_m_din, width: 12
  wire :illegal_priv_m_dout, width: 12
  wire :done_retry_e_din, width: 6
  wire :done_retry_e_dout, width: 6
  wire :done_retry_m_din, width: 6
  wire :done_retry_m_dout, width: 6
  wire :power_stall1f_dout, width: 8
  wire :thread_activef_dout, width: 8
  wire :power_throttle1f_dout, width: 3
  wire :power_throttle02_f_d
  wire :power_throttle02_f_q
  wire :power_throttle01_f_d
  wire :power_throttle01_f_q
  wire :power_throttle00_f_d
  wire :power_throttle00_f_q
  wire :dec_inst0_rd_d_3_0, width: 4
  wire :dec_inst0_rd_d_4_4
  wire :dec_inst1_rd_d_3_0, width: 4
  wire :dec_inst1_rd_d_4_4
  wire :final_pick_p_3_0, width: 4
  wire :final_pick_p_7_4, width: 4
  wire :priv_d_0_0
  wire :priv_d_1_1
  wire :hpriv_d_0_0
  wire :hpriv_d_1_1
  wire :fpdis_d_0_0
  wire :fpdis_d_1_1
  wire :tid0_p_0_0
  wire :tid0_p_1_1
  wire :tid1_p_0_0
  wire :tid1_p_1_1
  wire :valid_d_in_3_0, width: 4
  wire :valid_d_in_7_4, width: 4
  wire :block_store_rd_in_2_0, width: 3
  wire :block_store_rd_in_4_3, width: 2
  wire :dec_block_store_b_0_0
  wire :dec_block_store_b_1_1
  wire :dec_block_store_b_2_2
  wire :dec_block_store_b_3_3
  wire :dec_block_store_b_4_4
  wire :dec_block_store_b_5_5
  wire :dec_block_store_b_6_6
  wire :dec_block_store_b_7_7
  wire :fguselect_d_0_0
  wire :fguselect_d_1_1
  wire :store_float_0_0
  wire :store_float_1_1
  wire :tid0_d_0_0
  wire :tid0_d_1_1
  wire :tid1_d_0_0
  wire :tid1_d_1_1
  wire :dec_flush_m_0_0
  wire :dec_flush_m_1_1
  wire :dec_flush_b_0_0
  wire :dec_flush_b_1_1
  wire :true_valid_d_0_0
  wire :true_valid_d_1_1
  wire :pmu_valid_d_0_0
  wire :pmu_valid_d_1_1
  wire :dec_pmu_valid_e_0_0
  wire :dec_pmu_valid_e_1_1
  wire :valid_e_0_0
  wire :valid_e_1_1
  wire :dec_valid_e_0_0
  wire :dec_valid_e_1_1
  wire :ls_valid_e_0_0
  wire :ls_valid_e_1_1
  wire :annul_ds_dcti_e_3_0, width: 4
  wire :annul_ds_dcti_e_7_4, width: 4
  wire :atomic_d_0_0
  wire :atomic_d_1_1
  wire :pmu_valid_e_0_0
  wire :pmu_valid_e_1_1
  wire :spare_5_0_lat_unused_0_0
  wire :spare_5_0_lat_unused_3_1, width: 3

  instance :clkgen, DecDelCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :spares, DecDelCtlSpareCtlMacroFlops0Num6

  instance :spare_5_0_lat, DecDelCtlMsffCtlMacroScanreverse1Width6
  port :spare_5_0_lat_din => [:spare_5_0_lat, :din]
  port :l1clk => [:spare_5_0_lat, :l1clk]
  port :spares_scanin => [:spare_5_0_lat, :scan_in]
  port :siclk => [:spare_5_0_lat, :siclk]
  port :soclk => [:spare_5_0_lat, :soclk]
  port [:spare_5_0_lat, :dout] => :spare_5_0_lat_dout
  port [:spare_5_0_lat, :scan_out] => :spares_scanout

  instance :pdecode0f, DecDelCtlMsffCtlMacroWidth7
  port :pdec0_in => [:pdecode0f, :din]
  port :l1clk => [:pdecode0f, :l1clk]
  port :pdecode0f_scanin => [:pdecode0f, :scan_in]
  port :siclk => [:pdecode0f, :siclk]
  port :soclk => [:pdecode0f, :soclk]
  port [:pdecode0f, :dout] => :pdecode0f_dout
  port [:pdecode0f, :scan_out] => :pdecode0f_scanout

  instance :pdecode1f, DecDelCtlMsffCtlMacroWidth7
  port :pdec1_in => [:pdecode1f, :din]
  port :l1clk => [:pdecode1f, :l1clk]
  port :pdecode1f_scanin => [:pdecode1f, :scan_in]
  port :siclk => [:pdecode1f, :siclk]
  port :soclk => [:pdecode1f, :soclk]
  port [:pdecode1f, :dout] => :pdecode1f_dout
  port [:pdecode1f, :scan_out] => :pdecode1f_scanout

  instance :pick0f, DecDelCtlMsffCtlMacroWidth4
  port :pick0_in => [:pick0f, :din]
  port :l1clk => [:pick0f, :l1clk]
  port :pick0f_scanin => [:pick0f, :scan_in]
  port :siclk => [:pick0f, :siclk]
  port :soclk => [:pick0f, :soclk]
  port [:pick0f, :dout] => :pick0f_dout
  port [:pick0f, :scan_out] => :pick0f_scanout

  instance :pick1f, DecDelCtlMsffCtlMacroWidth4
  port :pick1_in => [:pick1f, :din]
  port :l1clk => [:pick1f, :l1clk]
  port :pick1f_scanin => [:pick1f, :scan_in]
  port :siclk => [:pick1f, :siclk]
  port :soclk => [:pick1f, :soclk]
  port [:pick1f, :dout] => :pick1f_dout
  port [:pick1f, :scan_out] => :pick1f_scanout

  instance :privstatef, DecDelCtlMsffCtlMacroWidth16
  port :privstatef_din => [:privstatef, :din]
  port :l1clk => [:privstatef, :l1clk]
  port :privstatef_scanin => [:privstatef, :scan_in]
  port :siclk => [:privstatef, :siclk]
  port :soclk => [:privstatef, :soclk]
  port [:privstatef, :dout] => :privstatef_dout
  port [:privstatef, :scan_out] => :privstatef_scanout

  instance :fef, DecDelCtlMsffCtlMacroWidth16
  port :fef_din => [:fef, :din]
  port :l1clk => [:fef, :l1clk]
  port :fef_scanin => [:fef, :scan_in]
  port :siclk => [:fef, :siclk]
  port :soclk => [:fef, :soclk]
  port [:fef, :dout] => :fef_dout
  port [:fef, :scan_out] => :fef_scanout

  instance :instcntf, DecDelCtlMsffCtlMacroWidth4
  port :instcntf_din => [:instcntf, :din]
  port :l1clk => [:instcntf, :l1clk]
  port :instcntf_scanin => [:instcntf, :scan_in]
  port :siclk => [:instcntf, :siclk]
  port :soclk => [:instcntf, :soclk]
  port [:instcntf, :dout] => :instcntf_dout
  port [:instcntf, :scan_out] => :instcntf_scanout

  instance :exutestf, DecDelCtlMsffCtlMacroWidth16
  port :exutestf_din => [:exutestf, :din]
  port :l1clk => [:exutestf, :l1clk]
  port :exutestf_scanin => [:exutestf, :scan_in]
  port :siclk => [:exutestf, :siclk]
  port :soclk => [:exutestf, :soclk]
  port [:exutestf, :dout] => :exutestf_dout
  port [:exutestf, :scan_out] => :exutestf_scanout

  instance :teststallf, DecDelCtlMsffCtlMacroWidth2
  port :teststallf_din => [:teststallf, :din]
  port :l1clk => [:teststallf, :l1clk]
  port :teststallf_scanin => [:teststallf, :scan_in]
  port :siclk => [:teststallf, :siclk]
  port :soclk => [:teststallf, :soclk]
  port [:teststallf, :dout] => :teststallf_dout
  port [:teststallf, :scan_out] => :teststallf_scanout

  instance :val_df, DecDelCtlMsffCtlMacroWidth8
  port :valid_d_in => [:val_df, :din]
  port :l1clk => [:val_df, :l1clk]
  port :val_df_scanin => [:val_df, :scan_in]
  port :siclk => [:val_df, :siclk]
  port :soclk => [:val_df, :soclk]
  port [:val_df, :dout] => :val_df_dout
  port [:val_df, :scan_out] => :val_df_scanout

  instance :valid_df, DecDelCtlMsffCtlMacroWidth2
  port :valid_df_din => [:valid_df, :din]
  port :l1clk => [:valid_df, :l1clk]
  port :valid_df_scanin => [:valid_df, :scan_in]
  port :siclk => [:valid_df, :siclk]
  port :soclk => [:valid_df, :soclk]
  port [:valid_df, :dout] => :valid_df_dout
  port [:valid_df, :scan_out] => :valid_df_scanout

  instance :dtlb_reloadf, DecDelCtlMsffCtlMacroWidth2
  port :dtlb_reloadf_din => [:dtlb_reloadf, :din]
  port :l1clk => [:dtlb_reloadf, :l1clk]
  port :dtlb_reloadf_scanin => [:dtlb_reloadf, :scan_in]
  port :siclk => [:dtlb_reloadf, :siclk]
  port :soclk => [:dtlb_reloadf, :soclk]
  port [:dtlb_reloadf, :dout] => :dtlb_reloadf_dout
  port [:dtlb_reloadf, :scan_out] => :dtlb_reloadf_scanout

  instance :block_store0f, DecDelCtlMsffCtlMacroWidth1
  port :lsu_block_store_stall => [:block_store0f, :din]
  port :l1clk => [:block_store0f, :l1clk]
  port :block_store0f_scanin => [:block_store0f, :scan_in]
  port :siclk => [:block_store0f, :siclk]
  port :soclk => [:block_store0f, :soclk]
  port [:block_store0f, :dout] => :pre_block_store_stall
  port [:block_store0f, :scan_out] => :block_store0f_scanout

  instance :block_storef, DecDelCtlMsffCtlMacroWidth1
  port :block_store_stall_in => [:block_storef, :din]
  port :l1clk => [:block_storef, :l1clk]
  port :block_storef_scanin => [:block_storef, :scan_in]
  port :siclk => [:block_storef, :siclk]
  port :soclk => [:block_storef, :soclk]
  port [:block_storef, :dout] => :block_store_stall
  port [:block_storef, :scan_out] => :block_storef_scanout

  instance :block_store_rdhif, DecDelCtlMsffCtlMacroWidth2
  port :block_store_rdhif_din => [:block_store_rdhif, :din]
  port :l1clk => [:block_store_rdhif, :l1clk]
  port :block_store_rdhif_scanin => [:block_store_rdhif, :scan_in]
  port :siclk => [:block_store_rdhif, :siclk]
  port :soclk => [:block_store_rdhif, :soclk]
  port [:block_store_rdhif, :dout] => :block_store_rdhif_dout
  port [:block_store_rdhif, :scan_out] => :block_store_rdhif_scanout

  instance :block_store_rdlof, DecDelCtlMsffCtlMacroWidth3
  port :block_store_rdlof_din => [:block_store_rdlof, :din]
  port :l1clk => [:block_store_rdlof, :l1clk]
  port :block_store_rdlof_scanin => [:block_store_rdlof, :scan_in]
  port :siclk => [:block_store_rdlof, :siclk]
  port :soclk => [:block_store_rdlof, :soclk]
  port [:block_store_rdlof, :dout] => :block_store_rdlof_dout
  port [:block_store_rdlof, :scan_out] => :block_store_rdlof_scanout

  instance :block_store_tidf, DecDelCtlMsffCtlMacroWidth3
  port :block_store_tid_in => [:block_store_tidf, :din]
  port :l1clk => [:block_store_tidf, :l1clk]
  port :block_store_tidf_scanin => [:block_store_tidf, :scan_in]
  port :siclk => [:block_store_tidf, :siclk]
  port :soclk => [:block_store_tidf, :soclk]
  port [:block_store_tidf, :dout] => :block_store_tidf_dout
  port [:block_store_tidf, :scan_out] => :block_store_tidf_scanout

  instance :cpq_stallf, DecDelCtlMsffCtlMacroWidth1
  port :cpq_stall_in => [:cpq_stallf, :din]
  port :l1clk => [:cpq_stallf, :l1clk]
  port :cpq_stallf_scanin => [:cpq_stallf, :scan_in]
  port :siclk => [:cpq_stallf, :siclk]
  port :soclk => [:cpq_stallf, :soclk]
  port [:cpq_stallf, :dout] => :cpq_stall
  port [:cpq_stallf, :scan_out] => :cpq_stallf_scanout

  instance :fecc_stallf, DecDelCtlMsffCtlMacroWidth1
  port :fecc_stall_in => [:fecc_stallf, :din]
  port :l1clk => [:fecc_stallf, :l1clk]
  port :fecc_stallf_scanin => [:fecc_stallf, :scan_in]
  port :siclk => [:fecc_stallf, :siclk]
  port :soclk => [:fecc_stallf, :soclk]
  port [:fecc_stallf, :dout] => :fecc_stall
  port [:fecc_stallf, :scan_out] => :fecc_stallf_scanout

  instance :block_resetf, DecDelCtlMsffCtlMacroWidth3
  port :block_rst_cnt_in => [:block_resetf, :din]
  port :l1clk => [:block_resetf, :l1clk]
  port :block_resetf_scanin => [:block_resetf, :scan_in]
  port :siclk => [:block_resetf, :siclk]
  port :soclk => [:block_resetf, :soclk]
  port [:block_resetf, :dout] => :block_resetf_dout
  port [:block_resetf, :scan_out] => :block_resetf_scanout

  instance :block_store_e, DecDelCtlMsffCtlMacroWidth4
  port :block_store_e_din => [:block_store_e, :din]
  port :l1clk => [:block_store_e, :l1clk]
  port :block_store_e_scanin => [:block_store_e, :scan_in]
  port :siclk => [:block_store_e, :siclk]
  port :soclk => [:block_store_e, :soclk]
  port [:block_store_e, :dout] => :block_store_e_dout
  port [:block_store_e, :scan_out] => :block_store_e_scanout

  instance :block_store_m, DecDelCtlMsffCtlMacroWidth4
  port :block_store_m_din => [:block_store_m, :din]
  port :l1clk => [:block_store_m, :l1clk]
  port :block_store_m_scanin => [:block_store_m, :scan_in]
  port :siclk => [:block_store_m, :siclk]
  port :soclk => [:block_store_m, :soclk]
  port [:block_store_m, :dout] => :block_store_m_dout
  port [:block_store_m, :scan_out] => :block_store_m_scanout

  instance :block_store_b, DecDelCtlMsffCtlMacroWidth4
  port :block_store_b_din => [:block_store_b, :din]
  port :l1clk => [:block_store_b, :l1clk]
  port :block_store_b_scanin => [:block_store_b, :scan_in]
  port :siclk => [:block_store_b, :siclk]
  port :soclk => [:block_store_b, :soclk]
  port [:block_store_b, :dout] => :block_store_b_dout
  port [:block_store_b, :scan_out] => :block_store_b_scanout

  instance :lfavorf, DecDelCtlMsffCtlMacroWidth1
  port :lfavor_in => [:lfavorf, :din]
  port :l1clk => [:lfavorf, :l1clk]
  port :lfavorf_scanin => [:lfavorf, :scan_in]
  port :siclk => [:lfavorf, :siclk]
  port :soclk => [:lfavorf, :soclk]
  port [:lfavorf, :dout] => :lfavor
  port [:lfavorf, :scan_out] => :lfavorf_scanout

  instance :ffavorf, DecDelCtlMsffCtlMacroWidth1
  port :ffavor_in => [:ffavorf, :din]
  port :l1clk => [:ffavorf, :l1clk]
  port :ffavorf_scanin => [:ffavorf, :scan_in]
  port :siclk => [:ffavorf, :siclk]
  port :soclk => [:ffavorf, :soclk]
  port [:ffavorf, :dout] => :ffavor
  port [:ffavorf, :scan_out] => :ffavorf_scanout

  instance :sffavorf, DecDelCtlMsffCtlMacroWidth1
  port :sffavor_in => [:sffavorf, :din]
  port :l1clk => [:sffavorf, :l1clk]
  port :sffavorf_scanin => [:sffavorf, :scan_in]
  port :siclk => [:sffavorf, :siclk]
  port :soclk => [:sffavorf, :soclk]
  port [:sffavorf, :dout] => :sffavor
  port [:sffavorf, :scan_out] => :sffavorf_scanout

  instance :mulrequestf, DecDelCtlMsffCtlMacroWidth1
  port :mult_request_in => [:mulrequestf, :din]
  port :l1clk => [:mulrequestf, :l1clk]
  port :mulrequestf_scanin => [:mulrequestf, :scan_in]
  port :siclk => [:mulrequestf, :siclk]
  port :soclk => [:mulrequestf, :soclk]
  port [:mulrequestf, :dout] => :mult_request
  port [:mulrequestf, :scan_out] => :mulrequestf_scanout

  instance :cmfavorf, DecDelCtlMsffCtlMacroWidth1
  port :cmfavor_in => [:cmfavorf, :din]
  port :l1clk => [:cmfavorf, :l1clk]
  port :cmfavorf_scanin => [:cmfavorf, :scan_in]
  port :siclk => [:cmfavorf, :siclk]
  port :soclk => [:cmfavorf, :soclk]
  port [:cmfavorf, :dout] => :cmfavor
  port [:cmfavorf, :scan_out] => :cmfavorf_scanout

  instance :pdistblockf, DecDelCtlMsffCtlMacroWidth2
  port :pdistblock_in => [:pdistblockf, :din]
  port :l1clk => [:pdistblockf, :l1clk]
  port :pdistblockf_scanin => [:pdistblockf, :scan_in]
  port :siclk => [:pdistblockf, :siclk]
  port :soclk => [:pdistblockf, :soclk]
  port [:pdistblockf, :dout] => :pdistblockf_dout
  port [:pdistblockf, :scan_out] => :pdistblockf_scanout

  instance :pdistrdf, DecDelCtlMsffCtlMacroWidth5
  port :dec_frf_w_addr_d => [:pdistrdf, :din]
  port :l1clk => [:pdistrdf, :l1clk]
  port :pdistrdf_scanin => [:pdistrdf, :scan_in]
  port :siclk => [:pdistrdf, :siclk]
  port :soclk => [:pdistrdf, :soclk]
  port [:pdistrdf, :dout] => :pdistrdf_dout
  port [:pdistrdf, :scan_out] => :pdistrdf_scanout

  instance :pdisttidf, DecDelCtlMsffCtlMacroWidth3
  port :dec_fgu_tid_d => [:pdisttidf, :din]
  port :l1clk => [:pdisttidf, :l1clk]
  port :pdisttidf_scanin => [:pdisttidf, :scan_in]
  port :siclk => [:pdisttidf, :siclk]
  port :soclk => [:pdisttidf, :soclk]
  port [:pdisttidf, :dout] => :pdisttidf_dout
  port [:pdisttidf, :scan_out] => :pdisttidf_scanout

  instance :twocycle0_df, DecDelCtlMsffCtlMacroWidth1
  port :twocycle0_d_in => [:twocycle0_df, :din]
  port :l1clk => [:twocycle0_df, :l1clk]
  port :twocycle0_df_scanin => [:twocycle0_df, :scan_in]
  port :siclk => [:twocycle0_df, :siclk]
  port :soclk => [:twocycle0_df, :soclk]
  port [:twocycle0_df, :dout] => :twocycle0_stall
  port [:twocycle0_df, :scan_out] => :twocycle0_df_scanout

  instance :twocycle1_df, DecDelCtlMsffCtlMacroWidth1
  port :twocycle1_d_in => [:twocycle1_df, :din]
  port :l1clk => [:twocycle1_df, :l1clk]
  port :twocycle1_df_scanin => [:twocycle1_df, :scan_in]
  port :siclk => [:twocycle1_df, :siclk]
  port :soclk => [:twocycle1_df, :soclk]
  port [:twocycle1_df, :dout] => :twocycle1_stall
  port [:twocycle1_df, :scan_out] => :twocycle1_df_scanout

  instance :inthole0_df, DecDelCtlMsffCtlMacroWidth3
  port :inthole0_df_din => [:inthole0_df, :din]
  port :l1clk => [:inthole0_df, :l1clk]
  port :inthole0_df_scanin => [:inthole0_df, :scan_in]
  port :siclk => [:inthole0_df, :siclk]
  port :soclk => [:inthole0_df, :soclk]
  port [:inthole0_df, :dout] => :inthole0_df_dout
  port [:inthole0_df, :scan_out] => :inthole0_df_scanout

  instance :inthole1_df, DecDelCtlMsffCtlMacroWidth3
  port :inthole1_df_din => [:inthole1_df, :din]
  port :l1clk => [:inthole1_df, :l1clk]
  port :inthole1_df_scanin => [:inthole1_df, :scan_in]
  port :siclk => [:inthole1_df, :siclk]
  port :soclk => [:inthole1_df, :soclk]
  port [:inthole1_df, :dout] => :inthole1_df_dout
  port [:inthole1_df, :scan_out] => :inthole1_df_scanout

  instance :divstall_df, DecDelCtlMsffCtlMacroWidth3
  port :divstall_df_din => [:divstall_df, :din]
  port :l1clk => [:divstall_df, :l1clk]
  port :divstall_df_scanin => [:divstall_df, :scan_in]
  port :siclk => [:divstall_df, :siclk]
  port :soclk => [:divstall_df, :soclk]
  port [:divstall_df, :dout] => :divstall_df_dout
  port [:divstall_df, :scan_out] => :divstall_df_scanout

  instance :windowstall_df, DecDelCtlMsffCtlMacroWidth2
  port :window_stall_in => [:windowstall_df, :din]
  port :l1clk => [:windowstall_df, :l1clk]
  port :windowstall_df_scanin => [:windowstall_df, :scan_in]
  port :siclk => [:windowstall_df, :siclk]
  port :soclk => [:windowstall_df, :soclk]
  port [:windowstall_df, :dout] => :windowstall_df_dout
  port [:windowstall_df, :scan_out] => :windowstall_df_scanout

  instance :exu_clkenf, DecDelCtlMsffCtlMacroWidth2
  port :exu_clken_in => [:exu_clkenf, :din]
  port :l1clk => [:exu_clkenf, :l1clk]
  port :exu_clkenf_scanin => [:exu_clkenf, :scan_in]
  port :siclk => [:exu_clkenf, :siclk]
  port :soclk => [:exu_clkenf, :soclk]
  port [:exu_clkenf, :dout] => :exu_clkenf_dout
  port [:exu_clkenf, :scan_out] => :exu_clkenf_scanout

  instance :legal_f, DecDelCtlMsffCtlMacroWidth2
  port :ded_legal_p => [:legal_f, :din]
  port :l1clk => [:legal_f, :l1clk]
  port :legal_f_scanin => [:legal_f, :scan_in]
  port :siclk => [:legal_f, :siclk]
  port :soclk => [:legal_f, :soclk]
  port [:legal_f, :dout] => :legal_f_dout
  port [:legal_f, :scan_out] => :legal_f_scanout

  instance :illegal_f, DecDelCtlMsffCtlMacroWidth2
  port :illegal_d => [:illegal_f, :din]
  port :l1clk => [:illegal_f, :l1clk]
  port :illegal_f_scanin => [:illegal_f, :scan_in]
  port :siclk => [:illegal_f, :siclk]
  port :soclk => [:illegal_f, :soclk]
  port [:illegal_f, :dout] => :illegal_f_dout
  port [:illegal_f, :scan_out] => :illegal_f_scanout

  instance :fpdisable_exc_f, DecDelCtlMsffCtlMacroWidth2
  port :fpdisable_exc_d => [:fpdisable_exc_f, :din]
  port :l1clk => [:fpdisable_exc_f, :l1clk]
  port :fpdisable_exc_f_scanin => [:fpdisable_exc_f, :scan_in]
  port :siclk => [:fpdisable_exc_f, :siclk]
  port :soclk => [:fpdisable_exc_f, :soclk]
  port [:fpdisable_exc_f, :dout] => :fpdisable_exc_f_dout
  port [:fpdisable_exc_f, :scan_out] => :fpdisable_exc_f_scanout

  instance :parity_err_f, DecDelCtlMsffCtlMacroWidth2
  port :ded_perr_p => [:parity_err_f, :din]
  port :l1clk => [:parity_err_f, :l1clk]
  port :parity_err_f_scanin => [:parity_err_f, :scan_in]
  port :siclk => [:parity_err_f, :siclk]
  port :soclk => [:parity_err_f, :soclk]
  port [:parity_err_f, :dout] => :parity_err_f_dout
  port [:parity_err_f, :scan_out] => :parity_err_f_scanout

  instance :exc_f, DecDelCtlMsffCtlMacroWidth6
  port :exc_f_din => [:exc_f, :din]
  port :l1clk => [:exc_f, :l1clk]
  port :exc_f_scanin => [:exc_f, :scan_in]
  port :siclk => [:exc_f, :siclk]
  port :soclk => [:exc_f, :soclk]
  port [:exc_f, :dout] => :exc_f_dout
  port [:exc_f, :scan_out] => :exc_f_scanout

  instance :tgsel_f, DecDelCtlMsffCtlMacroWidth4
  port :tgsel_f_din => [:tgsel_f, :din]
  port :l1clk => [:tgsel_f, :l1clk]
  port :tgsel_f_scanin => [:tgsel_f, :scan_in]
  port :siclk => [:tgsel_f, :siclk]
  port :soclk => [:tgsel_f, :soclk]
  port [:tgsel_f, :dout] => :tgsel_f_dout
  port [:tgsel_f, :scan_out] => :tgsel_f_scanout

  instance :exuself, DecDelCtlMsffCtlMacroWidth8
  port :exuself_din => [:exuself, :din]
  port :l1clk => [:exuself, :l1clk]
  port :exuself_scanin => [:exuself, :scan_in]
  port :siclk => [:exuself, :siclk]
  port :soclk => [:exuself, :soclk]
  port [:exuself, :dout] => :exuself_dout
  port [:exuself, :scan_out] => :exuself_scanout

  instance :tgselm_f, DecDelCtlMsffCtlMacroWidth2
  port :dec_fgu_sel_e => [:tgselm_f, :din]
  port :l1clk => [:tgselm_f, :l1clk]
  port :tgselm_f_scanin => [:tgselm_f, :scan_in]
  port :siclk => [:tgselm_f, :siclk]
  port :soclk => [:tgselm_f, :soclk]
  port [:tgselm_f, :dout] => :tgselm_f_dout
  port [:tgselm_f, :scan_out] => :tgselm_f_scanout

  instance :frf_r2addre_f, DecDelCtlMsffCtlMacroWidth2
  port :frf_r2addre_f_din => [:frf_r2addre_f, :din]
  port :l1clk => [:frf_r2addre_f, :l1clk]
  port :frf_r2addre_f_scanin => [:frf_r2addre_f, :scan_in]
  port :siclk => [:frf_r2addre_f, :siclk]
  port :soclk => [:frf_r2addre_f, :soclk]
  port [:frf_r2addre_f, :dout] => :frf_r2addre_f_dout
  port [:frf_r2addre_f, :scan_out] => :frf_r2addre_f_scanout

  instance :ifetch_err_f, DecDelCtlMsffCtlMacroWidth2
  port :ded_ferr_p => [:ifetch_err_f, :din]
  port :l1clk => [:ifetch_err_f, :l1clk]
  port :ifetch_err_f_scanin => [:ifetch_err_f, :scan_in]
  port :siclk => [:ifetch_err_f, :siclk]
  port :soclk => [:ifetch_err_f, :soclk]
  port [:ifetch_err_f, :dout] => :ifetch_err_f_dout
  port [:ifetch_err_f, :scan_out] => :ifetch_err_f_scanout

  instance :ifetcherr_f, DecDelCtlMsffCtlMacroWidth2
  port :ifetch_err_d => [:ifetcherr_f, :din]
  port :l1clk => [:ifetcherr_f, :l1clk]
  port :ifetcherr_f_scanin => [:ifetcherr_f, :scan_in]
  port :siclk => [:ifetcherr_f, :siclk]
  port :soclk => [:ifetcherr_f, :soclk]
  port [:ifetcherr_f, :dout] => :ifetcherr_f_dout
  port [:ifetcherr_f, :scan_out] => :ifetcherr_f_scanout

  instance :truevalid_f, DecDelCtlMsffCtlMacroWidth2
  port :true_valid_d => [:truevalid_f, :din]
  port :l1clk => [:truevalid_f, :l1clk]
  port :truevalid_f_scanin => [:truevalid_f, :scan_in]
  port :siclk => [:truevalid_f, :siclk]
  port :soclk => [:truevalid_f, :soclk]
  port [:truevalid_f, :dout] => :truevalid_f_dout
  port [:truevalid_f, :scan_out] => :truevalid_f_scanout

  instance :fgudec_f, DecDelCtlMsffCtlMacroWidth2
  port :fgudec_f_din => [:fgudec_f, :din]
  port :l1clk => [:fgudec_f, :l1clk]
  port :fgudec_f_scanin => [:fgudec_f, :scan_in]
  port :siclk => [:fgudec_f, :siclk]
  port :soclk => [:fgudec_f, :soclk]
  port [:fgudec_f, :dout] => :fgudec_f_dout
  port [:fgudec_f, :scan_out] => :fgudec_f_scanout

  instance :lsudec_f, DecDelCtlMsffCtlMacroWidth2
  port :lsudec_f_din => [:lsudec_f, :din]
  port :l1clk => [:lsudec_f, :l1clk]
  port :lsudec_f_scanin => [:lsudec_f, :scan_in]
  port :siclk => [:lsudec_f, :siclk]
  port :soclk => [:lsudec_f, :soclk]
  port [:lsudec_f, :dout] => :lsudec_f_dout
  port [:lsudec_f, :scan_out] => :lsudec_f_scanout

  instance :ldste_f, DecDelCtlMsffCtlMacroWidth3
  port :ldste_f_din => [:ldste_f, :din]
  port :l1clk => [:ldste_f, :l1clk]
  port :ldste_f_scanin => [:ldste_f, :scan_in]
  port :siclk => [:ldste_f, :siclk]
  port :soclk => [:ldste_f, :soclk]
  port [:ldste_f, :dout] => :ldste_f_dout
  port [:ldste_f, :scan_out] => :ldste_f_scanout

  instance :ldme_f, DecDelCtlMsffCtlMacroWidth14
  port :ldme_f_din => [:ldme_f, :din]
  port :l1clk => [:ldme_f, :l1clk]
  port :ldme_f_scanin => [:ldme_f, :scan_in]
  port :siclk => [:ldme_f, :siclk]
  port :soclk => [:ldme_f, :soclk]
  port [:ldme_f, :dout] => :ldme_f_dout
  port [:ldme_f, :scan_out] => :ldme_f_scanout

  instance :sraddr_f, DecDelCtlMsffCtlMacroWidth5
  port :sraddr_d => [:sraddr_f, :din]
  port :l1clk => [:sraddr_f, :l1clk]
  port :sraddr_f_scanin => [:sraddr_f, :scan_in]
  port :siclk => [:sraddr_f, :siclk]
  port :soclk => [:sraddr_f, :soclk]
  port [:sraddr_f, :dout] => :sraddr_f_dout
  port [:sraddr_f, :scan_out] => :sraddr_f_scanout

  instance :lsurd_f, DecDelCtlMsffCtlMacroWidth5
  port :lsu_rd_d => [:lsurd_f, :din]
  port :l1clk => [:lsurd_f, :l1clk]
  port :lsurd_f_scanin => [:lsurd_f, :scan_in]
  port :siclk => [:lsurd_f, :siclk]
  port :soclk => [:lsurd_f, :soclk]
  port [:lsurd_f, :dout] => :lsurd_f_dout
  port [:lsurd_f, :scan_out] => :lsurd_f_scanout

  instance :ds_m, DecDelCtlMsffCtlMacroWidth2
  port :ds_m_in => [:ds_m, :din]
  port :l1clk => [:ds_m, :l1clk]
  port :ds_m_scanin => [:ds_m, :scan_in]
  port :siclk => [:ds_m, :siclk]
  port :soclk => [:ds_m, :soclk]
  port [:ds_m, :dout] => :ds_m_dout
  port [:ds_m, :scan_out] => :ds_m_scanout

  instance :annul_m, DecDelCtlMsffCtlMacroWidth2
  port :annul_ds_m_in => [:annul_m, :din]
  port :l1clk => [:annul_m, :l1clk]
  port :annul_m_scanin => [:annul_m, :scan_in]
  port :siclk => [:annul_m, :siclk]
  port :soclk => [:annul_m, :soclk]
  port [:annul_m, :dout] => :annul_m_dout
  port [:annul_m, :scan_out] => :annul_m_scanout

  instance :tid_e, DecDelCtlMsffCtlMacroWidth4
  port :tid_e_din => [:tid_e, :din]
  port :l1clk => [:tid_e, :l1clk]
  port :tid_e_scanin => [:tid_e, :scan_in]
  port :siclk => [:tid_e, :siclk]
  port :soclk => [:tid_e, :soclk]
  port [:tid_e, :dout] => :tid_e_dout
  port [:tid_e, :scan_out] => :tid_e_scanout

  instance :tid_m, DecDelCtlMsffCtlMacroWidth4
  port :tid_m_din => [:tid_m, :din]
  port :l1clk => [:tid_m, :l1clk]
  port :tid_m_scanin => [:tid_m, :scan_in]
  port :siclk => [:tid_m, :siclk]
  port :soclk => [:tid_m, :soclk]
  port [:tid_m, :dout] => :tid_m_dout
  port [:tid_m, :scan_out] => :tid_m_scanout

  instance :dec_e, DecDelCtlMsffCtlMacroWidth2
  port :dec_e_din => [:dec_e, :din]
  port :l1clk => [:dec_e, :l1clk]
  port :dec_e_scanin => [:dec_e, :scan_in]
  port :siclk => [:dec_e, :siclk]
  port :soclk => [:dec_e, :soclk]
  port [:dec_e, :dout] => :dec_e_dout
  port [:dec_e, :scan_out] => :dec_e_scanout

  instance :dec_m, DecDelCtlMsffCtlMacroWidth2
  port :dec_m_din => [:dec_m, :din]
  port :l1clk => [:dec_m, :l1clk]
  port :dec_m_scanin => [:dec_m, :scan_in]
  port :siclk => [:dec_m, :siclk]
  port :soclk => [:dec_m, :soclk]
  port [:dec_m, :dout] => :dec_m_dout
  port [:dec_m, :scan_out] => :dec_m_scanout

  instance :inst_e, DecDelCtlMsffCtlMacroWidth16
  port :inst_e_din => [:inst_e, :din]
  port :l1clk => [:inst_e, :l1clk]
  port :inst_e_scanin => [:inst_e, :scan_in]
  port :siclk => [:inst_e, :siclk]
  port :soclk => [:inst_e, :soclk]
  port [:inst_e, :dout] => :inst_e_dout
  port [:inst_e, :scan_out] => :inst_e_scanout

  instance :inst_m, DecDelCtlMsffCtlMacroWidth16
  port :inst_m_din => [:inst_m, :din]
  port :l1clk => [:inst_m, :l1clk]
  port :inst_m_scanin => [:inst_m, :scan_in]
  port :siclk => [:inst_m, :siclk]
  port :soclk => [:inst_m, :soclk]
  port [:inst_m, :dout] => :inst_m_dout
  port [:inst_m, :scan_out] => :inst_m_scanout

  instance :flush_lexc_f, DecDelCtlMsffCtlMacroWidth1
  port :flush_lexc_e => [:flush_lexc_f, :din]
  port :l1clk => [:flush_lexc_f, :l1clk]
  port :flush_lexc_f_scanin => [:flush_lexc_f, :scan_in]
  port :siclk => [:flush_lexc_f, :siclk]
  port :soclk => [:flush_lexc_f, :soclk]
  port [:flush_lexc_f, :dout] => :flush_lexc_m
  port [:flush_lexc_f, :scan_out] => :flush_lexc_f_scanout

  instance :illegal_priv_m, DecDelCtlMsffCtlMacroWidth12
  port :illegal_priv_m_din => [:illegal_priv_m, :din]
  port :l1clk => [:illegal_priv_m, :l1clk]
  port :illegal_priv_m_scanin => [:illegal_priv_m, :scan_in]
  port :siclk => [:illegal_priv_m, :siclk]
  port :soclk => [:illegal_priv_m, :soclk]
  port [:illegal_priv_m, :dout] => :illegal_priv_m_dout
  port [:illegal_priv_m, :scan_out] => :illegal_priv_m_scanout

  instance :done_retry_e, DecDelCtlMsffCtlMacroWidth6
  port :done_retry_e_din => [:done_retry_e, :din]
  port :l1clk => [:done_retry_e, :l1clk]
  port :done_retry_e_scanin => [:done_retry_e, :scan_in]
  port :siclk => [:done_retry_e, :siclk]
  port :soclk => [:done_retry_e, :soclk]
  port [:done_retry_e, :dout] => :done_retry_e_dout
  port [:done_retry_e, :scan_out] => :done_retry_e_scanout

  instance :done_retry_m, DecDelCtlMsffCtlMacroWidth6
  port :done_retry_m_din => [:done_retry_m, :din]
  port :l1clk => [:done_retry_m, :l1clk]
  port :done_retry_m_scanin => [:done_retry_m, :scan_in]
  port :siclk => [:done_retry_m, :siclk]
  port :soclk => [:done_retry_m, :soclk]
  port [:done_retry_m, :dout] => :done_retry_m_dout
  port [:done_retry_m, :scan_out] => :done_retry_m_scanout

  instance :power_stall1f, DecDelCtlMsffCtlMacroWidth8
  port :power_stall_in => [:power_stall1f, :din]
  port :l1clk => [:power_stall1f, :l1clk]
  port :power_stall1f_scanin => [:power_stall1f, :scan_in]
  port :siclk => [:power_stall1f, :siclk]
  port :soclk => [:power_stall1f, :soclk]
  port [:power_stall1f, :dout] => :power_stall1f_dout
  port [:power_stall1f, :scan_out] => :power_stall1f_scanout

  instance :thread_activef, DecDelCtlMsffCtlMacroWidth8
  port :spc_core_running_status => [:thread_activef, :din]
  port :l1clk => [:thread_activef, :l1clk]
  port :thread_activef_scanin => [:thread_activef, :scan_in]
  port :siclk => [:thread_activef, :siclk]
  port :soclk => [:thread_activef, :soclk]
  port [:thread_activef, :dout] => :thread_activef_dout
  port [:thread_activef, :scan_out] => :thread_activef_scanout

  instance :power_throttle1f, DecDelCtlMsffCtlMacroWidth3
  port :power_throt0 => [:power_throttle1f, :din]
  port :l1clk => [:power_throttle1f, :l1clk]
  port :power_throttle1f_scanin => [:power_throttle1f, :scan_in]
  port :siclk => [:power_throttle1f, :siclk]
  port :soclk => [:power_throttle1f, :soclk]
  port [:power_throttle1f, :dout] => :power_throttle1f_dout
  port [:power_throttle1f, :scan_out] => :power_throttle1f_scanout

  instance :power_throttle02_f, ClSc1Clksyncff4x
  port :l1clk => [:power_throttle02_f, :l1clk]
  port :power_throttle02_f_d => [:power_throttle02_f, :d]
  port :power_throttle02_f_scanin => [:power_throttle02_f, :si]
  port :siclk => [:power_throttle02_f, :siclk]
  port :soclk => [:power_throttle02_f, :soclk]
  port [:power_throttle02_f, :q] => :power_throttle02_f_q
  port [:power_throttle02_f, :so] => :power_throttle02_f_scanout

  instance :power_throttle01_f, ClSc1Clksyncff4x
  port :l1clk => [:power_throttle01_f, :l1clk]
  port :power_throttle01_f_d => [:power_throttle01_f, :d]
  port :power_throttle01_f_scanin => [:power_throttle01_f, :si]
  port :siclk => [:power_throttle01_f, :siclk]
  port :soclk => [:power_throttle01_f, :soclk]
  port [:power_throttle01_f, :q] => :power_throttle01_f_q
  port [:power_throttle01_f, :so] => :power_throttle01_f_scanout

  instance :power_throttle00_f, ClSc1Clksyncff4x
  port :l1clk => [:power_throttle00_f, :l1clk]
  port :power_throttle00_f_d => [:power_throttle00_f, :d]
  port :power_throttle00_f_scanin => [:power_throttle00_f, :si]
  port :siclk => [:power_throttle00_f, :siclk]
  port :soclk => [:power_throttle00_f, :soclk]
  port [:power_throttle00_f, :q] => :power_throttle00_f_q
  port [:power_throttle00_f, :so] => :power_throttle00_f_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    dec_load_flush_w <= cat(reduce_or(pku_load_flush_w[7..4]), reduce_or(pku_load_flush_w[3..0]))
    callinst0_d <= (dcd_callclass_d[0] & (~dec_inst0_b31))
    callinst1_d <= (dcd_callclass_d[1] & (~dec_inst1_b31))
    pdecode0_in <= cat(
      pku_idest_p[0], pku_fdest_p[0], pku_fsrc_rd_p[0], pku_lsu_p[0], pku_fgu_p[0], pku_pdist_p[0],
      (pku_twocycle_p[0] & pku_lsu_p[0])
    )
    pdecode1_in <= cat(
      pku_idest_p[1], pku_fdest_p[1], pku_fsrc_rd_p[1], pku_lsu_p[1], pku_fgu_p[1], pku_pdist_p[1],
      (pku_twocycle_p[1] & pku_lsu_p[1])
    )
    pdecode2_in <= cat(
      pku_idest_p[2], pku_fdest_p[2], pku_fsrc_rd_p[2], pku_lsu_p[2], pku_fgu_p[2], pku_pdist_p[2],
      (pku_twocycle_p[2] & pku_lsu_p[2])
    )
    pdecode3_in <= cat(
      pku_idest_p[3], pku_fdest_p[3], pku_fsrc_rd_p[3], pku_lsu_p[3], pku_fgu_p[3], pku_pdist_p[3],
      (pku_twocycle_p[3] & pku_lsu_p[3])
    )
    _pdec0_in_1 = (((((~del_noshift0_d) & pku_raw_pick0_p[0]) & ded_legal_p[0]) & (~ded_perr_p[0])) & (~ded_ferr_p[0]))
    _pdec0_in_2 = (((((~del_noshift0_d) & pku_raw_pick0_p[1]) & ded_legal_p[0]) & (~ded_perr_p[0])) & (~ded_ferr_p[0]))
    _pdec0_in_3 = (((del_noshift0_d.replicate(7) & pdecode0_d) | (_pdec0_in_1.replicate(7) & pdecode0_in)) | (_pdec0_in_2.replicate(7) & pdecode1_in))
    _pdec0_in_4 = (((((~del_noshift0_d) & pku_raw_pick0_p[2]) & ded_legal_p[0]) & (~ded_perr_p[0])) & (~ded_ferr_p[0]))
    _pdec0_in_5 = (((((~del_noshift0_d) & pku_raw_pick0_p[3]) & ded_legal_p[0]) & (~ded_perr_p[0])) & (~ded_ferr_p[0]))
    pdec0_in <= ((_pdec0_in_3 | (_pdec0_in_4.replicate(7) & pdecode2_in)) | (_pdec0_in_5.replicate(7) & pdecode3_in))
    twocycle0_d <= pdecode0_d[0]
    pdist0_d <= pdecode0_d[1]
    fgu0_d <= pdecode0_d[2]
    lsu0_d <= pdecode0_d[3]
    fsrc0_rd_d <= pdecode0_d[4]
    fdest0_d <= pdecode0_d[5]
    idest0_d <= pdecode0_d[6]
    pdecode4_in <= cat(
      pku_idest_p[4], pku_fdest_p[4], pku_fsrc_rd_p[4], pku_lsu_p[4], pku_fgu_p[4], pku_pdist_p[4],
      (pku_twocycle_p[4] & pku_lsu_p[4])
    )
    pdecode5_in <= cat(
      pku_idest_p[5], pku_fdest_p[5], pku_fsrc_rd_p[5], pku_lsu_p[5], pku_fgu_p[5], pku_pdist_p[5],
      (pku_twocycle_p[5] & pku_lsu_p[5])
    )
    pdecode6_in <= cat(
      pku_idest_p[6], pku_fdest_p[6], pku_fsrc_rd_p[6], pku_lsu_p[6], pku_fgu_p[6], pku_pdist_p[6],
      (pku_twocycle_p[6] & pku_lsu_p[6])
    )
    pdecode7_in <= cat(
      pku_idest_p[7], pku_fdest_p[7], pku_fsrc_rd_p[7], pku_lsu_p[7], pku_fgu_p[7], pku_pdist_p[7],
      (pku_twocycle_p[7] & pku_lsu_p[7])
    )
    _pdec1_in_6 = (((((~del_noshift1_d) & pku_raw_pick1_p[0]) & ded_legal_p[1]) & (~ded_perr_p[1])) & (~ded_ferr_p[1]))
    _pdec1_in_7 = (((((~del_noshift1_d) & pku_raw_pick1_p[1]) & ded_legal_p[1]) & (~ded_perr_p[1])) & (~ded_ferr_p[1]))
    _pdec1_in_8 = (((del_noshift1_d.replicate(7) & pdecode1_d) | (_pdec1_in_6.replicate(7) & pdecode4_in)) | (_pdec1_in_7.replicate(7) & pdecode5_in))
    _pdec1_in_9 = (((((~del_noshift1_d) & pku_raw_pick1_p[2]) & ded_legal_p[1]) & (~ded_perr_p[1])) & (~ded_ferr_p[1]))
    _pdec1_in_10 = (((((~del_noshift1_d) & pku_raw_pick1_p[3]) & ded_legal_p[1]) & (~ded_perr_p[1])) & (~ded_ferr_p[1]))
    pdec1_in <= ((_pdec1_in_8 | (_pdec1_in_9.replicate(7) & pdecode6_in)) | (_pdec1_in_10.replicate(7) & pdecode7_in))
    twocycle1_d <= pdecode1_d[0]
    pdist1_d <= pdecode1_d[1]
    fgu1_d <= pdecode1_d[2]
    lsu1_d <= pdecode1_d[3]
    fsrc1_rd_d <= pdecode1_d[4]
    fdest1_d <= pdecode1_d[5]
    idest1_d <= pdecode1_d[6]
    shift0_d <= (~del_noshift0_d)
    raw_pick0_in <= ((shift0_d.replicate(4) & pku_raw_pick0_p) | ((~shift0_d).replicate(4) & pick0_d))
    pick0_in <= ((shift0_d.replicate(4) & final_pick_p_3_0) | ((~shift0_d).replicate(4) & pick0_d))
    shift1_d <= (~del_noshift1_d)
    raw_pick1_in <= ((shift1_d.replicate(4) & pku_raw_pick1_p) | ((~shift1_d).replicate(4) & pick1_d))
    pick1_in <= ((shift1_d.replicate(4) & final_pick_p_7_4) | ((~shift1_d).replicate(4) & pick1_d))
    dec_raw_pick_p <= cat(raw_pick1_in, raw_pick0_in)
    _inst0_cnt_brtaken0_11 = ((raw_pick0_in[3].replicate(2) & pku_inst_cnt_brtaken03) | (raw_pick0_in[2].replicate(2) & pku_inst_cnt_brtaken02))
    inst0_cnt_brtaken0 <= ((_inst0_cnt_brtaken0_11 | (raw_pick0_in[1].replicate(2) & pku_inst_cnt_brtaken01)) | (raw_pick0_in[0].replicate(2) & pku_inst_cnt_brtaken00))
    _inst0_cnt_brtaken1_12 = ((raw_pick0_in[3].replicate(2) & pku_inst_cnt_brtaken13) | (raw_pick0_in[2].replicate(2) & pku_inst_cnt_brtaken12))
    inst0_cnt_brtaken1 <= ((_inst0_cnt_brtaken1_12 | (raw_pick0_in[1].replicate(2) & pku_inst_cnt_brtaken11)) | (raw_pick0_in[0].replicate(2) & pku_inst_cnt_brtaken10))
    _inst1_cnt_brtaken0_13 = ((raw_pick1_in[3].replicate(2) & pku_inst_cnt_brtaken07) | (raw_pick1_in[2].replicate(2) & pku_inst_cnt_brtaken06))
    inst1_cnt_brtaken0 <= ((_inst1_cnt_brtaken0_13 | (raw_pick1_in[1].replicate(2) & pku_inst_cnt_brtaken05)) | (raw_pick1_in[0].replicate(2) & pku_inst_cnt_brtaken04))
    _inst1_cnt_brtaken1_14 = ((raw_pick1_in[3].replicate(2) & pku_inst_cnt_brtaken17) | (raw_pick1_in[2].replicate(2) & pku_inst_cnt_brtaken16))
    inst1_cnt_brtaken1 <= ((_inst1_cnt_brtaken1_14 | (raw_pick1_in[1].replicate(2) & pku_inst_cnt_brtaken15)) | (raw_pick1_in[0].replicate(2) & pku_inst_cnt_brtaken14))
    br_taken_e <= ((dec_br_taken_e1 & dec_valid_e) & (~ifetch_err_e))
    inst0_cnt <= (((~br_taken_e[0]).replicate(2) & inst0_cnt_brtaken0) | (br_taken_e[0].replicate(2) & inst0_cnt_brtaken1))
    inst1_cnt <= (((~br_taken_e[1]).replicate(2) & inst1_cnt_brtaken0) | (br_taken_e[1].replicate(2) & inst1_cnt_brtaken1))
    del_test0_sel_p <= test_stall0_in
    del_twocycle0_std_p <= ((twocycle_p[0] & (~dec_inst0_op3_d[3])) & (~test_stall0_in))
    del_twocycle0_rs2_p <= ((twocycle_p[0] & dec_inst0_op3_d[3]) & (~test_stall0_in))
    twocycle0_sel_p <= (twocycle_p[0] & (~test_stall0_in))
    del_default0_sel_p <= ((~test_stall0_in) & (~twocycle_p[0]))
    del_test1_sel_p <= test_stall1_in
    del_twocycle1_std_p <= ((twocycle_p[1] & (~dec_inst1_op3_d[3])) & (~test_stall1_in))
    del_twocycle1_rs2_p <= ((twocycle_p[1] & dec_inst1_op3_d[3]) & (~test_stall1_in))
    twocycle1_sel_p <= (twocycle_p[1] & (~test_stall1_in))
    del_default1_sel_p <= ((~test_stall1_in) & (~twocycle_p[1]))
    dec_tid0_p <= (((del_default0_sel_p.replicate(2) & tid0_p) | (twocycle0_sel_p.replicate(2) & tid0_d)) | (del_test0_sel_p.replicate(2) & ttid0_p))
    dec_tid1_p <= (((del_default1_sel_p.replicate(2) & tid1_p) | (twocycle1_sel_p.replicate(2) & tid1_d)) | (del_test1_sel_p.replicate(2) & ttid1_p))
    valid0_d_in <= reduce_or(valid_d_in_3_0)
    valid1_d_in <= reduce_or(valid_d_in_7_4)
    dec_valid0_d <= valid0_d
    dec_valid1_d <= valid1_d
    dtlb_reload_stall <= reduce_or(dtlb_reload)
    block_store_stall_in <= ((block_store_stall | pre_block_store_stall) & (~reset_block_store_stall))
    block_store_tid_in <= ((lsu_block_store_stall.replicate(3) & lsu_block_store_tid) | ((~lsu_block_store_stall).replicate(3) & block_store_tid))
    block_store_stall0 <= ((block_store_stall | pre_block_store_stall) & (~block_store_tid[2]))
    block_store_stall1 <= ((block_store_stall | pre_block_store_stall) & block_store_tid[2])
    _dec_block_store_stall_15 = cat(
      (block_store_tid == lit(7, width: 3)), (block_store_tid == lit(6, width: 3)),
      (block_store_tid == lit(5, width: 3)), (block_store_tid == lit(4, width: 3)),
      (block_store_tid == lit(3, width: 3)), (block_store_tid == lit(2, width: 3)),
      (block_store_tid == lit(1, width: 3)), (block_store_tid == lit(0, width: 3))
    )
    dec_block_store_stall <= ((block_store_stall.replicate(8) & _dec_block_store_stall_15) & (~pre_block_store_stall).replicate(8))
    cpq_stall_in <= lsu_cpq_stall
    fecc_stall_in <= fgu_ecc_asi_stall
    block_rst_cnt_in <= ((block_store_stall.replicate(3) & (block_rst_cnt + lit(1, width: 3)).resize(3)) & (~pre_block_store_stall).replicate(3))
    reset_block_store_stall <= reduce_and(block_rst_cnt)
    set_lfavor <= (((((dec_decode0_d & lsusel0_d) & lsu0_d) & lsu1_d) & dec_valid1_d) & (~(fgu0_d & fgu1_d)))
    reset_lfavor <= (((((dec_decode1_d & (~lsusel0_d)) & lsu0_d) & lsu1_d) & dec_valid0_d) & (~(fgu0_d & fgu1_d)))
    lfavor_in <= ((lfavor | set_lfavor) & (~reset_lfavor))
    set_ffavor <= (((((dec_decode0_d & fgusel0_d) & fgu0_d) & fgu1_d) & dec_valid1_d) & (~(lsu0_d & lsu1_d)))
    reset_ffavor <= (((((dec_decode1_d & (~fgusel0_d)) & fgu0_d) & fgu1_d) & dec_valid0_d) & (~(lsu0_d & lsu1_d)))
    ffavor_in <= ((ffavor | set_ffavor) & (~reset_ffavor))
    set_sffavor <= ((dec_decode0_d & lsu_float_case) & dec_valid1_d)
    reset_sffavor <= ((dec_decode1_d & lsu_float_case) & dec_valid0_d)
    sffavor_in <= ((sffavor | set_sffavor) & (~reset_sffavor))
    mult_request_in <= ((spu_mult_request & ((~mult_request) | (mult_request & dec_spu_grant_d))) | (mult_request & (~dec_spu_grant_d)))
    crypto_mult_case0 <= (((mult_request & fgusel0_d) & fgu0_d) & dec_valid0_d)
    crypto_mult_case1 <= (((mult_request & (~fgusel0_d)) & fgu1_d) & dec_valid1_d)
    set_cmfavor <= ((dec_decode0_d & crypto_mult_case0) | (dec_decode1_d & crypto_mult_case1))
    reset_cmfavor <= ((cmfavor & cmfavor_grant_d) & (crypto_mult_case0 | crypto_mult_case1))
    idiv_hole_d <= reduce_or(idiv_stall_d)
    cmfavor_grant_d <= (((mult_request & (~idiv_hole_d)) & (~pdistblock_d)) & (~(block_store_stall | pre_block_store_stall)))
    _dec_spu_grant_d_16 = (((((~cmfavor) & mult_request) & (~idiv_hole_d)) & (~crypto_mult_case0)) & (~crypto_mult_case1))
    dec_spu_grant_d <= ((cmfavor & cmfavor_grant_d) | ((_dec_spu_grant_d_16 & (~pdistblock_d)) & (~(block_store_stall | pre_block_store_stall))))
    dec_spu_grant_fgu_d <= dec_spu_grant_d
    cmfavor_in <= ((cmfavor | set_cmfavor) & (~reset_cmfavor))
    pdistblock_in <= cat(((pdist1_d & (~fgusel0_d)) & dec_decode1_d), ((pdist0_d & fgusel0_d) & dec_decode0_d))
    pdistblock_d <= reduce_or(pdistblock)
    twocycle0_d_in <= (twocycle0_d & dec_decode0_d)
    twocycle1_d_in <= (twocycle1_d & dec_decode1_d)
    twocycle_p <= cat(twocycle1_d_in, twocycle0_d_in)
    int_hole0_in <= (((fgu0_d & idest0_d) & dec_decode0_d) | idiv_stall_d[0])
    int_hole1_in <= (((fgu1_d & idest1_d) & dec_decode1_d) | idiv_stall_d[1])
    window_stall_in <= cat((exu1_window_block | tlu_window_block[1]), (exu0_window_block | tlu_window_block[0]))
    exu_clken_in <= cat(
      (((valid1_d_in | test_stall1_in) | twocycle1_d_in) | (~lsu_exu_pmen)),
      (((valid0_d_in | test_stall0_in) | twocycle0_d_in) | (~lsu_exu_pmen))
    )
    lsu_float_case <= (((fgu0_d & lsu0_d) & fgu1_d) & lsu1_d)
    _block0_17 = (((((dec_valid1_d & lsu0_d) & lsu1_d) & lfavor) & (~lsu_float_case)) | ((((dec_valid1_d & fgu0_d) & fgu1_d) & ffavor) & (~lsu_float_case)))
    _block0_18 = ((_block0_17 | ((dec_valid1_d & lsu_float_case) & sffavor)) | (fgu0_d & ((pdistblock_d | (cmfavor & mult_request)) | fecc_stall)))
    _block0_19 = ((_block0_18 | (lsu0_d & (cpq_stall | dtlb_reload_stall))) | (block_store_stall0 | (block_store_stall1 & (lsu0_d | fgu0_d))))
    _block0_20 = (((_block0_19 | (twocycle0_stall | (twocycle1_stall & lsu0_d))) | pdistblock[0]) | ((reduce_or(idiv_stall_d) & fgu0_d) & idest0_d))
    _block0_21 = (((_block0_20 | int_hole0_stall[0]) | ((fdiv_stall_d & lsu0_d) & fdest0_d)) | window_stall_d[0])
    block0 <= ((_block0_21 | power_stall[0]) | test_stall0)
    dec_decode0_d <= (dec_valid0_d & (~block0))
    del_noshift0_d <= (dec_valid0_d & (~dec_decode0_d))
    _block1_22 = (((((dec_valid0_d & lsu0_d) & lsu1_d) & (~lfavor)) & (~lsu_float_case)) | ((((dec_valid0_d & fgu0_d) & fgu1_d) & (~ffavor)) & (~lsu_float_case)))
    _block1_23 = ((_block1_22 | ((dec_valid0_d & lsu_float_case) & (~sffavor))) | (fgu1_d & ((pdistblock_d | (cmfavor & mult_request)) | fecc_stall)))
    _block1_24 = ((_block1_23 | (lsu1_d & (cpq_stall | dtlb_reload_stall))) | (block_store_stall1 | (block_store_stall0 & (lsu1_d | fgu1_d))))
    _block1_25 = (((_block1_24 | (twocycle1_stall | (twocycle0_stall & lsu1_d))) | pdistblock[1]) | ((reduce_or(idiv_stall_d) & fgu1_d) & idest1_d))
    _block1_26 = (((_block1_25 | int_hole1_stall[0]) | ((fdiv_stall_d & lsu1_d) & fdest1_d)) | window_stall_d[1])
    block1 <= ((_block1_26 | power_stall[0]) | test_stall1)
    dec_decode1_d <= (dec_valid1_d & (~block1))
    del_noshift1_d <= (dec_valid1_d & (~dec_decode1_d))
    illegal0_d <= (((~legal_d[0]) | (dcd_wrtick_d[0] & (~hpriv_d_0_0))) & (~ifetch_err_d[0]))
    illegal1_d <= (((~legal_d[1]) | (dcd_wrtick_d[1] & (~hpriv_d_1_1))) & (~ifetch_err_d[1]))
    dec_ierr_d <= cat(
      (((~legal_d[1]) | perr_d[1]) | ifetch_err_d[1]),
      (((~legal_d[0]) | perr_d[0]) | ifetch_err_d[0])
    )
    illegal_d <= cat((dec_decode1_d & illegal1_d), (dec_decode0_d & illegal0_d))
    fpdisable_exc_d <= cat(
      (((dec_decode1_d & (~ifetch_err_d[1])) & dcd_fpdisable_d[1]) & fpdis_d_1_1),
      (((dec_decode0_d & (~ifetch_err_d[0])) & dcd_fpdisable_d[0]) & fpdis_d_0_0)
    )
    _priv_exc_d_27 = (((dcd_priv_d[1] & (~priv_d_1_1)) & (~hpriv_d_1_1)) | ((dcd_wrtick_d[1] & (~priv_d_1_1)) & (~hpriv_d_1_1)))
    _priv_exc_d_28 = (((dcd_priv_d[0] & (~priv_d_0_0)) & (~hpriv_d_0_0)) | ((dcd_wrtick_d[0] & (~priv_d_0_0)) & (~hpriv_d_0_0)))
    priv_exc_d <= cat(
      ((dec_decode1_d & (~ifetch_err_d[1])) & _priv_exc_d_27),
      ((dec_decode0_d & (~ifetch_err_d[0])) & _priv_exc_d_28)
    )
    hpriv_exc_d <= cat(
      (((dec_decode1_d & (~ifetch_err_d[1])) & dcd_hpr_d[1]) & (~hpriv_d_1_1)),
      (((dec_decode0_d & (~ifetch_err_d[0])) & dcd_hpr_d[0]) & (~hpriv_d_0_0))
    )
    icdp_perr_d <= cat((dec_decode1_d & perr_d[1]), (dec_decode0_d & perr_d[0]))
    ffavor_real <= (((~lsu_float_case) & ffavor) | (lsu_float_case & sffavor))
    lfavor_real <= (((~lsu_float_case) & lfavor) | (lsu_float_case & sffavor))
    fgusel0_d <= ((((~ffavor_real) & fgu0_d) & dec_valid0_d) | (ffavor_real & (~(fgu1_d & dec_valid1_d))))
    _lsusel0_d_29 = (((((~lfavor_real) & lsu0_d) & dec_valid0_d) | (lfavor_real & (~(lsu1_d & dec_valid1_d)))) & (~twocycle1_stall))
    lsusel0_d <= (_lsusel0_d_29 | twocycle0_stall)
    dec_lsu_sel0_d <= lsusel0_d
    dec_lsu_sel0_e <= (decode_lsu0_e | twocycle0_stall_e)
    dec_lsu_sel1_e <= (decode_lsu1_e | twocycle1_stall_e)
    pstate_am_in <= cat(reduce_or((tlu_pstate_am[7..4] & pick1_d)), reduce_or((tlu_pstate_am[3..0] & pick0_d)))
    rs1_addr0_d <= (decode_lsu0_d & casa_or_pst_d)
    rs1_addr1_d <= (decode_lsu1_d & casa_or_pst_d)
    lsu_sel0_lower_d <= (decode_lsu0_d & (~casa_or_pst_d))
    lsu_sel1_lower_d <= (decode_lsu1_d & (~casa_or_pst_d))
    lsu_sel0_upper_d <= ((decode_lsu0_d & (~casa_or_pst_d)) & (~reduce_or((tlu_pstate_am[3..0] & pick0_d))))
    lsu_sel1_upper_d <= ((decode_lsu1_d & (~casa_or_pst_d)) & (~reduce_or((tlu_pstate_am[7..4] & pick1_d))))
    rs1_addr0_upper_d <= ((decode_lsu0_d & casa_or_pst_d) & (~reduce_or((tlu_pstate_am[3..0] & pick0_d))))
    rs1_addr1_upper_d <= ((decode_lsu1_d & casa_or_pst_d) & (~reduce_or((tlu_pstate_am[7..4] & pick1_d))))
    i0_rd <= dec_inst0_raw_rd_d
    i1_rd <= dec_inst1_raw_rd_d
    _i0_rd_remap_d_30 = (idest0_d.replicate(5) & cat((i0_rd[4] ^ (i0_rd[3] & (ded_oddwin0_d ^ dcd_save_restore_d[0]))), i0_rd[3..0]))
    i0_rd_remap_d <= (_i0_rd_remap_d_30 | ((~idest0_d).replicate(5) & i0_rd))
    _i1_rd_remap_d_31 = (idest1_d.replicate(5) & cat((i1_rd[4] ^ (i1_rd[3] & (ded_oddwin1_d ^ dcd_save_restore_d[1]))), i1_rd[3..0]))
    i1_rd_remap_d <= (_i1_rd_remap_d_31 | ((~idest1_d).replicate(5) & i1_rd))
    dec_irf_w_addr_d <= ((fgusel0_d.replicate(5) & i0_rd_remap_d) | ((~fgusel0_d).replicate(5) & i1_rd_remap_d))
    f0_rs1 <= ((dcd_fp_rs1_single_d[0].replicate(5) & cat(lit(0, width: 1), dec_inst0_rs1_d[4..1])) | ((~dcd_fp_rs1_single_d[0]).replicate(5) & cat(dec_inst0_rs1_d[0], dec_inst0_rs1_d[4..1])))
    f0_rs2 <= ((dcd_fp_rs2_single_d[0].replicate(5) & cat(lit(0, width: 1), dec_inst0_rs2_d[4..1])) | ((~dcd_fp_rs2_single_d[0]).replicate(5) & cat(dec_inst0_rs2_d[0], dec_inst0_rs2_d[4..1])))
    f0_rd <= ((dcd_fpdest_single_d[0].replicate(5) & cat(lit(0, width: 1), dec_inst0_raw_rd_d[4..1])) | ((~dcd_fpdest_single_d[0]).replicate(5) & cat(dec_inst0_raw_rd_d[0], dec_inst0_raw_rd_d[4..1])))
    f1_rs1 <= ((dcd_fp_rs1_single_d[1].replicate(5) & cat(lit(0, width: 1), dec_inst1_rs1_d[4..1])) | ((~dcd_fp_rs1_single_d[1]).replicate(5) & cat(dec_inst1_rs1_d[0], dec_inst1_rs1_d[4..1])))
    f1_rs2 <= ((dcd_fp_rs2_single_d[1].replicate(5) & cat(lit(0, width: 1), dec_inst1_rs2_d[4..1])) | ((~dcd_fp_rs2_single_d[1]).replicate(5) & cat(dec_inst1_rs2_d[0], dec_inst1_rs2_d[4..1])))
    f1_rd <= ((dcd_fpdest_single_d[1].replicate(5) & cat(lit(0, width: 1), dec_inst1_raw_rd_d[4..1])) | ((~dcd_fpdest_single_d[1]).replicate(5) & cat(dec_inst1_raw_rd_d[0], dec_inst1_raw_rd_d[4..1])))
    dec_frf_r1_addr_d <= ((fgusel0_d.replicate(5) & f0_rs1) | ((~fgusel0_d).replicate(5) & f1_rs1))
    inst0_rs2 <= ((store_float_0_0.replicate(5) & f0_rd) | ((~store_float_0_0).replicate(5) & f0_rs2))
    inst1_rs2 <= ((store_float_1_1.replicate(5) & f1_rd) | ((~store_float_1_1).replicate(5) & f1_rs2))
    _dec_frf_r2_addr_d_32 = ((block_store_stall.replicate(5) & block_store_rd) | (((~block_store_stall) & pdistblock_d).replicate(5) & pdist_rd))
    _dec_frf_r2_addr_d_33 = (_dec_frf_r2_addr_d_32 | ((((~block_store_stall) & fgusel0_d) & (~pdistblock_d)).replicate(5) & inst0_rs2))
    dec_frf_r2_addr_d <= (_dec_frf_r2_addr_d_33 | ((((~block_store_stall) & (~fgusel0_d)) & (~pdistblock_d)).replicate(5) & inst1_rs2))
    dec_frf_w_addr_d <= ((fgusel0_d.replicate(5) & f0_rd) | ((~fgusel0_d).replicate(5) & f1_rd))
    _dec_frf_r1_vld_d_34 = ((((fgu0_d & dec_decode0_d) & fgusel0_d) & dcd_fsrc_rs1_d[0]) | (((fgu1_d & dec_decode1_d) & (~fgusel0_d)) & dcd_fsrc_rs1_d[1]))
    dec_frf_r1_vld_d <= ((_dec_frf_r1_vld_d_34 & (~pdistblock_d)) & (~block_store_stall))
    _dec_frf_r2_vld_d_35 = ((((fgu0_d & dec_decode0_d) & fgusel0_d) & (dcd_fsrc_rs2_d[0] | store_float_0_0)) | (((fgu1_d & dec_decode1_d) & (~fgusel0_d)) & (dcd_fsrc_rs2_d[1] | store_float_1_1)))
    dec_frf_r2_vld_d <= ((_dec_frf_r2_vld_d_35 | pdistblock_d) | block_store_stall)
    dec_frf_w_vld_d <= ((fgusel0_d & (fdest0_d & (~pdistblock_d))) | ((~fgusel0_d) & (fdest1_d & (~pdistblock_d))))
    dec_frf_r1_32b_d <= ((fgusel0_d & dcd_fp_rs1_single_d[0]) | ((~fgusel0_d) & dcd_fp_rs1_single_d[1]))
    dec_frf_r2_32b_d <= ((((fgusel0_d & dcd_fp_rs2_single_d[0]) & (~pdistblock_d)) & (~block_store_stall)) | ((((~fgusel0_d) & dcd_fp_rs2_single_d[1]) & (~pdistblock_d)) & (~block_store_stall)))
    dec_frf_r1_odd32b_d <= (((fgusel0_d & dcd_fp_rs1_single_d[0]) & dec_inst0_rs1_d[0]) | (((~fgusel0_d) & dcd_fp_rs1_single_d[1]) & dec_inst1_rs1_d[0]))
    inst0_rs2_raw_bit0 <= ((store_float_0_0 & dec_inst0_raw_rd_d[0]) | ((~store_float_0_0) & dec_inst0_rs2_d[0]))
    inst1_rs2_raw_bit0 <= ((store_float_1_1 & dec_inst1_raw_rd_d[0]) | ((~store_float_1_1) & dec_inst1_rs2_d[0]))
    _dec_frf_r2_odd32b_d_36 = ((((fgusel0_d & dcd_fp_rs2_single_d[0]) & inst0_rs2_raw_bit0) & (~pdistblock_d)) & (~block_store_stall))
    _dec_frf_r2_odd32b_d_37 = (((((~fgusel0_d) & dcd_fp_rs2_single_d[1]) & inst1_rs2_raw_bit0) & (~pdistblock_d)) & (~block_store_stall))
    dec_frf_r2_odd32b_d <= (_dec_frf_r2_odd32b_d_36 | _dec_frf_r2_odd32b_d_37)
    dec_frf_w_32b_d <= ((fgusel0_d & dcd_fpdest_single_d[0]) | ((~fgusel0_d) & dcd_fpdest_single_d[1]))
    dec_frf_w_odd32b_d <= (((fgusel0_d & dcd_fpdest_single_d[0]) & dec_inst0_raw_rd_d[0]) | (((~fgusel0_d) & dcd_fpdest_single_d[1]) & dec_inst1_raw_rd_d[0]))
    dec_exu_src_vld_d <= ((((fgusel0_d & dcd_exu_src_d[0]) & (~pdistblock_d)) & (~block_store_stall)) | ((((~fgusel0_d) & dcd_exu_src_d[1]) & (~pdistblock_d)) & (~block_store_stall)))
    _dec_frf_store_d_38 = (((fgusel0_d & store_float_0_0) & (~pdistblock_d)) | (((~fgusel0_d) & store_float_1_1) & (~pdistblock_d)))
    dec_frf_store_d <= (_dec_frf_store_d_38 | block_store_stall)
    fsr_store0 <= (dcd_store_d[0] & dcd_fsrsync_d[0])
    fsr_store1 <= (dcd_store_d[1] & dcd_fsrsync_d[1])
    dec_fsr_store_d <= ((((fgusel0_d & fsr_store0) & (~pdistblock_d)) & (~block_store_stall)) | ((((~fgusel0_d) & fsr_store1) & (~pdistblock_d)) & (~block_store_stall)))
    dec_fgu_op3_d <= ((fgusel0_d.replicate(6) & dec_inst0_op3_d) | ((~fgusel0_d).replicate(6) & dec_inst1_op3_d))
    dec_fgu_opf_d <= ((fgusel0_d.replicate(8) & dec_inst0_opf_d) | ((~fgusel0_d).replicate(8) & dec_inst1_opf_d))
    _dec_fgu_decode_d_39 = ((((dec_decode0_d & fgusel0_d) & fgu0_d) & (~(lsu0_d & (~fgu0_d)))) | (((dec_decode1_d & (~fgusel0_d)) & fgu1_d) & (~(lsu1_d & (~fgu1_d)))))
    dec_fgu_decode_d <= (_dec_fgu_decode_d_39 | block_store_stall)
    dec_tid0_d <= tid0_d
    dec_tid1_d <= tid1_d
    _dec_fgu_tid_d_40 = ((block_store_stall.replicate(3) & block_store_tid) | (((~block_store_stall) & pdistblock_d).replicate(3) & pdist_tid))
    _dec_fgu_tid_d_41 = ((((~block_store_stall) & fgusel0_d) & (~pdistblock_d)).replicate(3) & cat(lit(0, width: 1), tid0_d))
    _dec_fgu_tid_d_42 = ((((~block_store_stall) & (~fgusel0_d)) & (~pdistblock_d)).replicate(3) & cat(lit(1, width: 1), tid1_d))
    dec_fgu_tid_d <= ((_dec_fgu_tid_d_40 | _dec_fgu_tid_d_41) | _dec_fgu_tid_d_42)
    dec_flush_f1 <= reduce_or(pku_flush_f1)
    dec_flush_f2 <= reduce_or(pku_flush_f2)
    dec_flush_lm <= (reduce_or(pku_flush_lm) | flush_lexc_m)
    dec_flush_lb <= reduce_or(pku_flush_lb)
    illegal0_pmu_d <= (((~legal_d[0]) | (dcd_wrtick_d[0] & (~hpriv_d_0_0))) & (~ifetch_err_d[0]))
    illegal1_pmu_d <= (((~legal_d[1]) | (dcd_wrtick_d[1] & (~hpriv_d_1_1))) & (~ifetch_err_d[1]))
    illegal_pmu_d <= cat((dec_decode1_d & illegal1_pmu_d), (dec_decode0_d & illegal0_pmu_d))
    priv_exc_pmu_d <= cat(
      ((dec_decode1_d & (~ifetch_err_d[1])) & _priv_exc_d_27),
      ((dec_decode0_d & (~ifetch_err_d[0])) & _priv_exc_d_28)
    )
    hpriv_exc_pmu_d <= cat(
      ((dec_decode1_d & dcd_hpr_d[1]) & (~hpriv_d_1_1)),
      ((dec_decode0_d & dcd_hpr_d[0]) & (~hpriv_d_0_0))
    )
    fpdisable_exc_pmu_d <= cat(
      ((dec_decode1_d & dcd_fpdisable_d[1]) & fpdis_d_1_1),
      ((dec_decode0_d & dcd_fpdisable_d[0]) & fpdis_d_0_0)
    )
    decode_fgu0_d <= ((((dec_decode0_d & fgusel0_d) & fgu0_d) & (~lsu0_d)) & (~dcd_killfgu_d[0]))
    decode_fgu1_d <= ((((dec_decode1_d & (~fgusel0_d)) & fgu1_d) & (~lsu1_d)) & (~dcd_killfgu_d[1]))
    dec_fgu_valid_e <= ((decode_fgu0_e & dec_valid_e_0_0) | (decode_fgu1_e & dec_valid_e_1_1))
    decode_lsu0_d <= ((dec_decode0_d & lsusel0_d) & lsu0_d)
    decode_lsu1_d <= ((dec_decode1_d & (~lsusel0_d)) & lsu1_d)
    dec_ld_inst_d <= (((dec_decode0_d & lsusel0_d) & dcd_load_d[0]) | ((dec_decode1_d & (~lsusel0_d)) & dcd_load_d[1]))
    st_inst_d <= ((lsusel0_d & dcd_store_d[0]) | ((~lsusel0_d) & dcd_store_d[1]))
    fsr_ldst_d <= ((lsusel0_d & dcd_fsrsync_d[0]) | ((~lsusel0_d) & dcd_fsrsync_d[1]))
    dec_ld_inst_e <= (ld_inst_e & lsu_valid_e)
    dec_st_inst_e <= (st_inst_e & lsu_valid_e)
    dec_fsr_ldst_e <= fsr_ldst_e
    fpldst_d <= ((lsusel0_d & (load_float0_d | store_float0_d)) | ((~lsusel0_d) & (load_float1_d | store_float1_d)))
    lsdouble_d <= (((lsusel0_d & (dcd_load_d[0] | dcd_store_d[0])) & dcd_lsdouble_d[0]) | (((~lsusel0_d) & (dcd_load_d[1] | dcd_store_d[1])) & dcd_lsdouble_d[1]))
    prefetch_d <= ((lsusel0_d & dcd_prefetch_d[0]) | ((~lsusel0_d) & dcd_prefetch_d[1]))
    flush_d <= ((lsusel0_d & dcd_flush_d[0]) | ((~lsusel0_d) & dcd_flush_d[1]))
    memstbar_d <= ((lsusel0_d & dcd_memstbar_d[0]) | ((~lsusel0_d) & dcd_memstbar_d[1]))
    pr_d <= ((lsusel0_d & dcd_pr_d[0]) | ((~lsusel0_d) & dcd_pr_d[1]))
    hpr_d <= ((lsusel0_d & dcd_hpr_d[0]) | ((~lsusel0_d) & dcd_hpr_d[1]))
    sr_d <= ((lsusel0_d & dcd_sr_d[0]) | ((~lsusel0_d) & dcd_sr_d[1]))
    _pst_d_43 = (((lsusel0_d & dcd_stdfa_d[0]) & (dec_inst0_opf_d[7..4] == lit(12, width: 4))) & (dec_inst0_opf_d[2..1] != lit(3, width: 2)))
    _pst_d_44 = ((((~lsusel0_d) & dcd_stdfa_d[1]) & (dec_inst1_opf_d[7..4] == lit(12, width: 4))) & (dec_inst1_opf_d[2..1] != lit(3, width: 2)))
    pst_d <= (_pst_d_43 | _pst_d_44)
    casa_d <= ((lsusel0_d & dcd_casa_d[0]) | ((~lsusel0_d) & dcd_casa_d[1]))
    ldstub_d <= ((lsusel0_d & dcd_ldstub_d[0]) | ((~lsusel0_d) & dcd_ldstub_d[1]))
    swap_d <= ((lsusel0_d & dcd_swap_d[0]) | ((~lsusel0_d) & dcd_swap_d[1]))
    dec_altspace_d <= (((dec_decode0_d & lsusel0_d) & (dcd_alt_d[0] | dcd_alti_d[0])) | ((dec_decode1_d & (~lsusel0_d)) & (dcd_alt_d[1] | dcd_alti_d[1])))
    altspacei_d <= ((lsusel0_d & dcd_alt_d[0]) | ((~lsusel0_d) & dcd_alt_d[1]))
    sign_ext_d <= ((lsusel0_d & dcd_lsu_sign_ext_d[0]) | ((~lsusel0_d) & dcd_lsu_sign_ext_d[1]))
    lsize_d <= ((lsusel0_d.replicate(2) & dcd_lsize0_d) | ((~lsusel0_d).replicate(2) & dcd_lsize1_d))
    dec_imm_asi_vld_d <= altspacei_d
    casa_or_pst_d <= (casa_d | pst_d)
    dec_hpr_inst_e <= hpr_e
    dec_pr_inst_e <= pr_e
    dec_sr_inst_e <= sr_e
    dec_ldst_sz_e <= lsize_e
    dec_ldst_dbl_e <= lsdouble_e
    dec_casa_inst_e <= casa_e
    dec_ldstub_inst_e <= ldstub_e
    dec_swap_inst_e <= swap_e
    dec_sign_ext_e <= sign_ext_e
    dec_pref_inst_e <= prefetch_e
    dec_fpldst_inst_e <= (fpldst_e & lsu_valid_e)
    dec_flush_inst_e <= (flush_e & lsu_valid_e)
    dec_memstbar_inst_e <= (memstbar_e & lsu_valid_e)
    dec_imm_asi_d <= ((lsusel0_d.replicate(8) & dec_inst0_opf_d) | ((~lsusel0_d).replicate(8) & dec_inst1_opf_d))
    sraddr_d <= ((lsusel0_d.replicate(5) & dec_inst0_rs1_d) | ((~lsusel0_d).replicate(5) & dec_inst1_rs1_d))
    dec_sraddr_e <= sraddr_e
    dec_lsu_tid0_d <= tid0_d
    dec_lsu_tid1_d <= tid1_d
    dec_lsu_tg_d <= (~((((~lfavor_real) & lsu0_d) & dec_valid0_d) | (lfavor_real & (~(lsu1_d & dec_valid1_d)))))
    lsu_rd0_msb <= ((idest0_d & (dec_inst0_raw_rd_d[4] ^ (dec_inst0_raw_rd_d[3] & ded_oddwin0_d))) | ((~idest0_d) & dec_inst0_raw_rd_d[4]))
    lsu_rd1_msb <= ((idest1_d & (dec_inst1_raw_rd_d[4] ^ (dec_inst1_raw_rd_d[3] & ded_oddwin1_d))) | ((~idest1_d) & dec_inst1_raw_rd_d[4]))
    lsu_rd_d <= ((lsusel0_d.replicate(5) & cat(lsu_rd0_msb, dec_inst0_raw_rd_d[3..0])) | ((~lsusel0_d).replicate(5) & cat(lsu_rd1_msb, dec_inst1_raw_rd_d[3..0])))
    lsu_valid_e <= ((decode_lsu0_e & ls_valid_e_0_0) | (decode_lsu1_e & ls_valid_e_1_1))
    dec_lsu_rd_e <= lsu_rd_e
    ds_m_in <= (cat(reduce_or(pku_ds_e[7..4]), reduce_or(pku_ds_e[3..0])) & (~ifetch_err_e))
    annul_ds_m_in <= (cat(reduce_or(annul_ds_dcti_e_7_4), reduce_or(annul_ds_dcti_e_3_0)) & (~ifetch_err_e))
    decode1_e <= (decode1_raw_e & valid_e_1_1)
    decode0_e <= (decode0_raw_e & valid_e_0_0)
    dec_inst_valid_m <= cat(((~dec_flush_m_1_1) & inst_valid_m[1]), ((~dec_flush_m_0_0) & inst_valid_m[0]))
    store_float0_d <= (lsu0_d & fgu0_d)
    load_float0_d <= (lsu0_d & fdest0_d)
    store_float1_d <= (lsu1_d & fgu1_d)
    load_float1_d <= (lsu1_d & fdest1_d)
    is_lsu1_d <= (lsu1_d & (~ifetch_err_d[1]))
    is_lsu0_d <= (lsu0_d & (~ifetch_err_d[0]))
    is_fgu1_d <= (fgu1_d & (~ifetch_err_d[1]))
    is_fgu0_d <= (fgu0_d & (~ifetch_err_d[0]))
    cti_d <= cat(
      ((dcd_callclass_d[1] | dcd_tcc_d[1]) | dcd_specbr_d[1]),
      ((dcd_callclass_d[0] | dcd_tcc_d[0]) | dcd_specbr_d[0])
    )
    dec_exc0_m <= exc0_m
    dec_exc1_m <= exc1_m
    flush_lexc_e <= reduce_or((((fpdisable_exc_e | priv_exc_e) | hpriv_exc_e) & is_lsu_e))
    dec_illegal_inst_m <= cat(((~dec_flush_m_1_1) & illegal_inst_m[1]), ((~dec_flush_m_0_0) & illegal_inst_m[0]))
    dec_icache_perr_m <= cat(((~dec_flush_m_1_1) & icdp_perr_m[1]), ((~dec_flush_m_0_0) & icdp_perr_m[0]))
    dec_priv_exc_m <= cat(((~dec_flush_m_1_1) & priv_exc_m[1]), ((~dec_flush_m_0_0) & priv_exc_m[0]))
    dec_hpriv_exc_m <= cat(((~dec_flush_m_1_1) & hpriv_exc_m[1]), ((~dec_flush_m_0_0) & hpriv_exc_m[0]))
    dec_fpdisable_exc_m <= cat(((~dec_flush_m_1_1) & fpdisable_exc_m[1]), ((~dec_flush_m_0_0) & fpdisable_exc_m[0]))
    dec_br_taken_m <= cat(((~dec_flush_m_1_1) & br_taken_m[1]), ((~dec_flush_m_0_0) & br_taken_m[0]))
    done_d <= (dcd_done_d & (~ifetch_err_d))
    retry_d <= (dcd_retry_d & (~ifetch_err_d))
    sir_d <= (dcd_sir_d & (~ifetch_err_d))
    dec_done_inst_m <= cat(((~dec_flush_m_1_1) & done_inst_m[1]), ((~dec_flush_m_0_0) & done_inst_m[0]))
    dec_retry_inst_m <= cat(((~dec_flush_m_1_1) & retry_inst_m[1]), ((~dec_flush_m_0_0) & retry_inst_m[0]))
    dec_sir_inst_m <= cat(((~dec_flush_m_1_1) & sir_inst_m[1]), ((~dec_flush_m_0_0) & sir_inst_m[0]))
    _l2miss0_d_45 = (((ded_exc0_d == lit(5, width: 5)) | (ded_exc0_d == lit(30, width: 5))) | (ded_exc0_d == lit(23, width: 5)))
    l2miss0_d <= (_l2miss0_d_45 | (ded_exc0_d == lit(24, width: 5)))
    _l2miss1_d_46 = (((ded_exc1_d == lit(5, width: 5)) | (ded_exc1_d == lit(30, width: 5))) | (ded_exc1_d == lit(23, width: 5)))
    l2miss1_d <= (_l2miss1_d_46 | (ded_exc1_d == lit(24, width: 5)))
    itlbmiss0_d <= ((ded_exc0_d == lit(1, width: 5)) | (ded_exc0_d == lit(4, width: 5)))
    itlbmiss1_d <= ((ded_exc1_d == lit(1, width: 5)) | (ded_exc1_d == lit(4, width: 5)))
    _icmiss0_d_47 = (((ded_exc0_d == lit(6, width: 5)) | (ded_exc0_d == lit(14, width: 5))) | (ded_exc0_d == lit(15, width: 5)))
    _icmiss0_d_48 = (((_icmiss0_d_47 | (ded_exc0_d == lit(16, width: 5))) | (ded_exc0_d == lit(30, width: 5))) | (ded_exc0_d == lit(23, width: 5)))
    icmiss0_d <= ((_icmiss0_d_48 | (ded_exc0_d == lit(24, width: 5))) | (ded_exc0_d == lit(5, width: 5)))
    _icmiss1_d_49 = (((ded_exc1_d == lit(6, width: 5)) | (ded_exc1_d == lit(14, width: 5))) | (ded_exc1_d == lit(15, width: 5)))
    _icmiss1_d_50 = (((_icmiss1_d_49 | (ded_exc1_d == lit(16, width: 5))) | (ded_exc1_d == lit(30, width: 5))) | (ded_exc1_d == lit(23, width: 5)))
    icmiss1_d <= ((_icmiss1_d_50 | (ded_exc1_d == lit(24, width: 5))) | (ded_exc1_d == lit(5, width: 5)))
    other0_d <= (~((((dcd_sethi_d[0] | dcd_store_d[0]) | dcd_load_d[0]) | dcd_specfp_d[0]) | branch0_d))
    other1_d <= (~((((dcd_sethi_d[1] | dcd_store_d[1]) | dcd_load_d[1]) | dcd_specfp_d[1]) | branch1_d))
    branch0_d <= (dcd_specbr_d[0] | dcd_callclass_d[0])
    branch1_d <= (dcd_specbr_d[1] | dcd_callclass_d[1])
    dec_instr0_type_d <= cat(
      atomic_d_0_0, l2miss0_d, itlbmiss0_d, icmiss0_d, other0_d, dcd_sethi_d[0], dcd_store_d[0],
      dcd_load_d[0], dcd_specfp_d[0], branch0_d
    )
    dec_instr1_type_d <= cat(
      atomic_d_1_1, l2miss1_d, itlbmiss1_d, icmiss1_d, other1_d, dcd_sethi_d[1], dcd_store_d[1],
      dcd_load_d[1], dcd_specfp_d[1], branch1_d
    )
    del_tg_clken <= cat(
      (reduce_or(thread_active[7..4]) | (~lsu_dec_pmen)),
      (reduce_or(thread_active[3..0]) | (~lsu_dec_pmen))
    )
    power_throt0 <= ((~lb_lbist_running.replicate(3)) & power_throttle0)
    change_power_stall <= (power_throt0 != power_throttle1)
    _new_power_stall_51 = (((power_throt0 == lit(0, width: 3)).replicate(8) & lit(0, width: 8)) | ((power_throt0 == lit(1, width: 3)).replicate(8) & lit(1, width: 8)))
    _new_power_stall_52 = ((_new_power_stall_51 | ((power_throt0 == lit(2, width: 3)).replicate(8) & lit(17, width: 8))) | ((power_throt0 == lit(3, width: 3)).replicate(8) & lit(37, width: 8)))
    _new_power_stall_53 = ((_new_power_stall_52 | ((power_throt0 == lit(4, width: 3)).replicate(8) & lit(85, width: 8))) | ((power_throt0 == lit(5, width: 3)).replicate(8) & lit(218, width: 8)))
    new_power_stall <= ((_new_power_stall_53 | ((power_throt0 == lit(6, width: 3)).replicate(8) & lit(238, width: 8))) | ((power_throt0 == lit(7, width: 3)).replicate(8) & lit(254, width: 8)))
    power_stall_in <= ((change_power_stall.replicate(8) & new_power_stall) | ((~change_power_stall).replicate(8) & cat(power_stall[6..0], power_stall[7])))
    spares_scanin <= scan_in
    pdecode0f_scanin <= spares_scanout
    pdecode1f_scanin <= pdecode0f_scanout
    pick0f_scanin <= pdecode1f_scanout
    pick1f_scanin <= pick0f_scanout
    privstatef_scanin <= pick1f_scanout
    fef_scanin <= privstatef_scanout
    instcntf_scanin <= fef_scanout
    exutestf_scanin <= instcntf_scanout
    teststallf_scanin <= exutestf_scanout
    val_df_scanin <= teststallf_scanout
    valid_df_scanin <= val_df_scanout
    dtlb_reloadf_scanin <= valid_df_scanout
    block_store0f_scanin <= dtlb_reloadf_scanout
    block_storef_scanin <= block_store0f_scanout
    block_store_rdhif_scanin <= block_storef_scanout
    block_store_rdlof_scanin <= block_store_rdhif_scanout
    block_store_tidf_scanin <= block_store_rdlof_scanout
    cpq_stallf_scanin <= block_store_tidf_scanout
    fecc_stallf_scanin <= cpq_stallf_scanout
    block_resetf_scanin <= fecc_stallf_scanout
    block_store_e_scanin <= block_resetf_scanout
    block_store_m_scanin <= block_store_e_scanout
    block_store_b_scanin <= block_store_m_scanout
    lfavorf_scanin <= block_store_b_scanout
    ffavorf_scanin <= lfavorf_scanout
    sffavorf_scanin <= ffavorf_scanout
    mulrequestf_scanin <= sffavorf_scanout
    cmfavorf_scanin <= mulrequestf_scanout
    pdistblockf_scanin <= cmfavorf_scanout
    pdistrdf_scanin <= pdistblockf_scanout
    pdisttidf_scanin <= pdistrdf_scanout
    twocycle0_df_scanin <= pdisttidf_scanout
    twocycle1_df_scanin <= twocycle0_df_scanout
    inthole0_df_scanin <= twocycle1_df_scanout
    inthole1_df_scanin <= inthole0_df_scanout
    divstall_df_scanin <= inthole1_df_scanout
    windowstall_df_scanin <= divstall_df_scanout
    exu_clkenf_scanin <= windowstall_df_scanout
    legal_f_scanin <= exu_clkenf_scanout
    illegal_f_scanin <= legal_f_scanout
    fpdisable_exc_f_scanin <= illegal_f_scanout
    parity_err_f_scanin <= fpdisable_exc_f_scanout
    exc_f_scanin <= parity_err_f_scanout
    tgsel_f_scanin <= exc_f_scanout
    exuself_scanin <= tgsel_f_scanout
    tgselm_f_scanin <= exuself_scanout
    frf_r2addre_f_scanin <= tgselm_f_scanout
    ifetch_err_f_scanin <= frf_r2addre_f_scanout
    ifetcherr_f_scanin <= ifetch_err_f_scanout
    truevalid_f_scanin <= ifetcherr_f_scanout
    fgudec_f_scanin <= truevalid_f_scanout
    lsudec_f_scanin <= fgudec_f_scanout
    ldste_f_scanin <= lsudec_f_scanout
    ldme_f_scanin <= ldste_f_scanout
    sraddr_f_scanin <= ldme_f_scanout
    lsurd_f_scanin <= sraddr_f_scanout
    ds_m_scanin <= lsurd_f_scanout
    annul_m_scanin <= ds_m_scanout
    tid_e_scanin <= annul_m_scanout
    tid_m_scanin <= tid_e_scanout
    dec_e_scanin <= tid_m_scanout
    dec_m_scanin <= dec_e_scanout
    inst_e_scanin <= dec_m_scanout
    inst_m_scanin <= inst_e_scanout
    flush_lexc_f_scanin <= inst_m_scanout
    illegal_priv_m_scanin <= flush_lexc_f_scanout
    done_retry_e_scanin <= illegal_priv_m_scanout
    done_retry_m_scanin <= done_retry_e_scanout
    power_stall1f_scanin <= done_retry_m_scanout
    thread_activef_scanin <= power_stall1f_scanout
    power_throttle1f_scanin <= thread_activef_scanout
    power_throttle02_f_scanin <= power_throttle1f_scanout
    power_throttle01_f_scanin <= power_throttle02_f_scanout
    power_throttle00_f_scanin <= power_throttle01_f_scanout
    scan_out <= power_throttle00_f_scanout
    clkgen_l1en <= lit(1, width: 1)
    spare_5_0_lat_din <= cat(lit(0, width: 1).replicate(3), pmu_valid_d_0_0, lit(0, width: 1), pmu_valid_d_1_1)
    pdecode0_d <= pdecode0f_dout
    pdecode1_d <= pdecode1f_dout
    pick0_d <= pick0f_dout
    pick1_d <= pick1f_dout
    privstatef_din <= cat(tlu_dec_pstate_priv, tlu_dec_hpstate_hpriv)
    tlu_hpriv <= privstatef_dout[7..0]
    tlu_priv <= privstatef_dout[15..8]
    fef_din <= cat(tlu_dec_pstate_pef, fgu_fprs_fef)
    fgu_fef <= fef_dout[7..0]
    tlu_pef <= fef_dout[15..8]
    instcntf_din <= cat(inst0_cnt, inst1_cnt)
    dec_inst1_cnt <= instcntf_dout[1..0]
    dec_inst0_cnt <= instcntf_dout[3..2]
    exutestf_din <= cat(
      exu_test_tid0, exu_test_tid1, exu_test_addr0, exu_test_addr1, exu_test_valid0, exu_test_valid1
    )
    test_stall1_in <= exutestf_dout[0]
    test_stall0_in <= exutestf_dout[1]
    del_test_addr1_p <= exutestf_dout[6..2]
    del_test_addr0_p <= exutestf_dout[11..7]
    ttid1_p <= exutestf_dout[13..12]
    ttid0_p <= exutestf_dout[15..14]
    teststallf_din <= cat(test_stall0_in, test_stall1_in)
    test_stall1 <= teststallf_dout[0]
    test_stall0 <= teststallf_dout[1]
    valid_d <= val_df_dout
    valid_df_din <= cat(valid0_d_in, valid1_d_in)
    valid1_d <= valid_df_dout[0]
    valid0_d <= valid_df_dout[1]
    dtlb_reloadf_din <= cat(tlu_dtlb_reload_stall, dtlb_reload[1])
    dtlb_reload <= dtlb_reloadf_dout
    block_store_rdhif_din <= block_store_rd_in_4_3
    block_store_rdlof_din <= block_store_rd_in_2_0
    block_store_tid <= block_store_tidf_dout
    block_rst_cnt <= block_resetf_dout
    block_store_e_din <= cat(block_store_stall, block_store_tid)
    block_store_tid_e <= block_store_e_dout[2..0]
    block_store_stall_e <= block_store_e_dout[3]
    block_store_m_din <= cat(block_store_stall_e, block_store_tid_e)
    block_store_tid_m <= block_store_m_dout[2..0]
    block_store_stall_m <= block_store_m_dout[3]
    block_store_b_din <= cat(block_store_stall_m, block_store_tid_m)
    block_store_tid_b <= block_store_b_dout[2..0]
    block_store_stall_b <= block_store_b_dout[3]
    pdistblock <= pdistblockf_dout
    pdist_rd <= pdistrdf_dout
    pdist_tid <= pdisttidf_dout
    inthole0_df_din <= cat(int_hole0_in, int_hole0_stall[2..1])
    int_hole0_stall <= inthole0_df_dout
    inthole1_df_din <= cat(int_hole1_in, int_hole1_stall[2..1])
    int_hole1_stall <= inthole1_df_dout
    divstall_df_din <= cat(fgu_idiv_stall, fgu_fdiv_stall)
    fdiv_stall_d <= divstall_df_dout[0]
    idiv_stall_d <= divstall_df_dout[2..1]
    window_stall_d <= windowstall_df_dout
    dec_exu_clken <= exu_clkenf_dout
    legal_d <= legal_f_dout
    illegal_e <= illegal_f_dout
    fpdisable_exc_e <= fpdisable_exc_f_dout
    perr_d <= parity_err_f_dout
    exc_f_din <= cat(priv_exc_d, hpriv_exc_d, icdp_perr_d)
    icdp_perr_e <= exc_f_dout[1..0]
    hpriv_exc_e <= exc_f_dout[3..2]
    priv_exc_e <= exc_f_dout[5..4]
    tgsel_f_din <= cat(fguselect_d, twocycle0_stall, twocycle1_stall)
    twocycle1_stall_e <= tgsel_f_dout[0]
    twocycle0_stall_e <= tgsel_f_dout[1]
    dec_fgu_sel_e <= tgsel_f_dout[3..2]
    exuself_din <= cat(
      rs1_addr0_d, rs1_addr1_d, lsu_sel0_lower_d, lsu_sel1_lower_d, lsu_sel0_upper_d,
      lsu_sel1_upper_d, rs1_addr0_upper_d, rs1_addr1_upper_d
    )
    dec_rs1_addr1_upper_e <= exuself_dout[0]
    dec_rs1_addr0_upper_e <= exuself_dout[1]
    dec_lsu_sel1_upper_e <= exuself_dout[2]
    dec_lsu_sel0_upper_e <= exuself_dout[3]
    dec_lsu_sel1_lower_e <= exuself_dout[4]
    dec_lsu_sel0_lower_e <= exuself_dout[5]
    dec_rs1_addr1_e <= exuself_dout[6]
    dec_rs1_addr0_e <= exuself_dout[7]
    dec_fgu_sel_m <= tgselm_f_dout
    frf_r2addre_f_din <= dec_frf_r2_addr_d[4..3]
    dec_frf_r2_addr_e <= frf_r2addre_f_dout
    ifetch_err_d <= ifetch_err_f_dout
    ifetch_err_e <= ifetcherr_f_dout
    dec_true_valid_e <= truevalid_f_dout
    fgudec_f_din <= cat(decode_fgu0_d, decode_fgu1_d)
    decode_fgu1_e <= fgudec_f_dout[0]
    decode_fgu0_e <= fgudec_f_dout[1]
    lsudec_f_din <= cat(decode_lsu0_d, decode_lsu1_d)
    decode_lsu1_e <= lsudec_f_dout[0]
    decode_lsu0_e <= lsudec_f_dout[1]
    ldste_f_din <= cat(dec_ld_inst_d, st_inst_d, fsr_ldst_d)
    fsr_ldst_e <= ldste_f_dout[0]
    st_inst_e <= ldste_f_dout[1]
    ld_inst_e <= ldste_f_dout[2]
    ldme_f_din <= cat(
      fpldst_d, lsdouble_d, prefetch_d, flush_d, memstbar_d, hpr_d, pr_d, sr_d, casa_d, ldstub_d,
      swap_d, sign_ext_d, lsize_d
    )
    lsize_e <= ldme_f_dout[1..0]
    sign_ext_e <= ldme_f_dout[2]
    swap_e <= ldme_f_dout[3]
    ldstub_e <= ldme_f_dout[4]
    casa_e <= ldme_f_dout[5]
    sr_e <= ldme_f_dout[6]
    pr_e <= ldme_f_dout[7]
    hpr_e <= ldme_f_dout[8]
    memstbar_e <= ldme_f_dout[9]
    flush_e <= ldme_f_dout[10]
    prefetch_e <= ldme_f_dout[11]
    lsdouble_e <= ldme_f_dout[12]
    fpldst_e <= ldme_f_dout[13]
    sraddr_e <= sraddr_f_dout
    lsu_rd_e <= lsurd_f_dout
    dec_ds_m <= ds_m_dout
    dec_annul_ds_m <= annul_m_dout
    tid_e_din <= cat(tid1_d, tid0_d)
    tid0_e <= tid_e_dout[1..0]
    tid1_e <= tid_e_dout[3..2]
    tid_m_din <= cat(tid1_e, tid0_e)
    dec_tid0_m <= tid_m_dout[1..0]
    dec_tid1_m <= tid_m_dout[3..2]
    dec_e_din <= cat(dec_decode1_d, dec_decode0_d)
    decode0_raw_e <= dec_e_dout[0]
    decode1_raw_e <= dec_e_dout[1]
    dec_m_din <= cat(decode1_e, decode0_e)
    inst_valid_m <= dec_m_dout
    inst_e_din <= cat(ded_exc1_d, ded_exc0_d, is_lsu1_d, is_lsu0_d, is_fgu1_d, is_fgu0_d, cti_d)
    cti_e <= inst_e_dout[1..0]
    is_fgu_e <= inst_e_dout[3..2]
    is_lsu_e <= inst_e_dout[5..4]
    exc0_e <= inst_e_dout[10..6]
    exc1_e <= inst_e_dout[15..11]
    inst_m_din <= cat(exc1_e, exc0_e, is_lsu_e, is_fgu_e, cti_e)
    dec_cti_inst_m <= inst_m_dout[1..0]
    dec_fgu_inst_m <= inst_m_dout[3..2]
    dec_lsu_inst_m <= inst_m_dout[5..4]
    exc0_m <= inst_m_dout[10..6]
    exc1_m <= inst_m_dout[15..11]
    illegal_priv_m_din <= cat(illegal_e, priv_exc_e, hpriv_exc_e, fpdisable_exc_e, br_taken_e, icdp_perr_e)
    icdp_perr_m <= illegal_priv_m_dout[1..0]
    br_taken_m <= illegal_priv_m_dout[3..2]
    fpdisable_exc_m <= illegal_priv_m_dout[5..4]
    hpriv_exc_m <= illegal_priv_m_dout[7..6]
    priv_exc_m <= illegal_priv_m_dout[9..8]
    illegal_inst_m <= illegal_priv_m_dout[11..10]
    done_retry_e_din <= cat(done_d, retry_d, sir_d)
    sir_e <= done_retry_e_dout[1..0]
    retry_e <= done_retry_e_dout[3..2]
    done_e <= done_retry_e_dout[5..4]
    done_retry_m_din <= cat(done_e, retry_e, sir_e)
    sir_inst_m <= done_retry_m_dout[1..0]
    retry_inst_m <= done_retry_m_dout[3..2]
    done_inst_m <= done_retry_m_dout[5..4]
    power_stall <= power_stall1f_dout
    thread_active <= thread_activef_dout
    power_throttle1 <= power_throttle1f_dout
    power_throttle02_f_d <= power_throttle[2]
    power_throttle01_f_d <= power_throttle[1]
    power_throttle00_f_d <= power_throttle[0]
    dec_inst0_rd_d_3_0 <= (dec_inst0_raw_rd_d[3..0] | callinst0_d.replicate(4))
    dec_inst0_rd_d_4_4 <= ((dec_inst0_raw_rd_d[4] & (~callinst0_d)) ^ ((dec_inst0_raw_rd_d[3] | callinst0_d) & (ded_oddwin0_d ^ dcd_save_restore_d[0])))
    dec_inst0_rd_d <= cat(dec_inst0_rd_d_4_4, dec_inst0_rd_d_3_0)
    dec_inst1_rd_d_3_0 <= (dec_inst1_raw_rd_d[3..0] | callinst1_d.replicate(4))
    dec_inst1_rd_d_4_4 <= ((dec_inst1_raw_rd_d[4] & (~callinst1_d)) ^ ((dec_inst1_raw_rd_d[3] | callinst1_d) & (ded_oddwin1_d ^ dcd_save_restore_d[1])))
    dec_inst1_rd_d <= cat(dec_inst1_rd_d_4_4, dec_inst1_rd_d_3_0)
    final_pick_p_3_0 <= (pku_base_pick_p[3..0] & (~(dec_valid0_d & (~dec_decode0_d))).replicate(4))
    final_pick_p_7_4 <= (pku_base_pick_p[7..4] & (~(dec_valid1_d & (~dec_decode1_d))).replicate(4))
    final_pick_p <= cat(final_pick_p_7_4, final_pick_p_3_0)
    priv_d_0_0 <= reduce_or((pick0_d & tlu_priv[3..0]))
    priv_d_1_1 <= reduce_or((pick1_d & tlu_priv[7..4]))
    priv_d <= cat(priv_d_1_1, priv_d_0_0)
    hpriv_d_0_0 <= reduce_or((pick0_d & tlu_hpriv[3..0]))
    hpriv_d_1_1 <= reduce_or((pick1_d & tlu_hpriv[7..4]))
    hpriv_d <= cat(hpriv_d_1_1, hpriv_d_0_0)
    fpdis_d_0_0 <= reduce_or((pick0_d & (~(tlu_pef[3..0] & fgu_fef[3..0]))))
    fpdis_d_1_1 <= reduce_or((pick1_d & (~(tlu_pef[7..4] & fgu_fef[7..4]))))
    fpdis_d <= cat(fpdis_d_1_1, fpdis_d_0_0)
    del_pick_d <= cat(pick1_d, pick0_d)
    tid0_p_0_0 <= ((~raw_pick0_in[2]) & (~raw_pick0_in[0]))
    tid0_p_1_1 <= ((~raw_pick0_in[1]) & (~raw_pick0_in[0]))
    tid0_p <= cat(tid0_p_1_1, tid0_p_0_0)
    tid1_p_0_0 <= ((~raw_pick1_in[2]) & (~raw_pick1_in[0]))
    tid1_p_1_1 <= ((~raw_pick1_in[1]) & (~raw_pick1_in[0]))
    tid1_p <= cat(tid1_p_1_1, tid1_p_0_0)
    _valid_d_in_3_0_54 = ((pku_base_pick_p[3..0] | (valid_d[3..0] & (~dec_decode0_d.replicate(4)))) & (~tlu_flush_ifu[3..0]))
    valid_d_in_3_0 <= (_valid_d_in_3_0_54 & (~pku_load_flush_w[3..0]))
    _valid_d_in_7_4_55 = ((pku_base_pick_p[7..4] | (valid_d[7..4] & (~dec_decode1_d.replicate(4)))) & (~tlu_flush_ifu[7..4]))
    valid_d_in_7_4 <= (_valid_d_in_7_4_55 & (~pku_load_flush_w[7..4]))
    valid_d_in <= cat(valid_d_in_7_4, valid_d_in_3_0)
    block_store_rd_in_2_0 <= ((block_store_stall.replicate(3) & (block_store_rdlof_dout + lit(1, width: 3)).resize(3)) & (~pre_block_store_stall).replicate(3))
    block_store_rd_in_4_3 <= ((lsu_block_store_stall.replicate(2) & lsu_block_store_rd) | ((~lsu_block_store_stall).replicate(2) & block_store_rdhif_dout))
    block_store_rd_in <= cat(block_store_rd_in_4_3, block_store_rd_in_2_0)
    dec_block_store_b_0_0 <= (block_store_stall_b & (block_store_tid_b == lit(0, width: 3)))
    dec_block_store_b_1_1 <= (block_store_stall_b & (block_store_tid_b == lit(1, width: 3)))
    dec_block_store_b_2_2 <= (block_store_stall_b & (block_store_tid_b == lit(2, width: 3)))
    dec_block_store_b_3_3 <= (block_store_stall_b & (block_store_tid_b == lit(3, width: 3)))
    dec_block_store_b_4_4 <= (block_store_stall_b & (block_store_tid_b == lit(4, width: 3)))
    dec_block_store_b_5_5 <= (block_store_stall_b & (block_store_tid_b == lit(5, width: 3)))
    dec_block_store_b_6_6 <= (block_store_stall_b & (block_store_tid_b == lit(6, width: 3)))
    dec_block_store_b_7_7 <= (block_store_stall_b & (block_store_tid_b == lit(7, width: 3)))
    dec_block_store_b <= cat(
      dec_block_store_b_7_7, dec_block_store_b_6_6, dec_block_store_b_5_5, dec_block_store_b_4_4,
      dec_block_store_b_3_3, dec_block_store_b_2_2, dec_block_store_b_1_1, dec_block_store_b_0_0
    )
    fguselect_d_0_0 <= (fgusel0_d & dec_fgu_decode_d)
    fguselect_d_1_1 <= ((~fgusel0_d) & dec_fgu_decode_d)
    fguselect_d <= cat(fguselect_d_1_1, fguselect_d_0_0)
    store_float_0_0 <= (fsrc0_rd_d & fgu0_d)
    store_float_1_1 <= (fsrc1_rd_d & fgu1_d)
    store_float <= cat(store_float_1_1, store_float_0_0)
    tid0_d_0_0 <= ((~pick0_d[2]) & (~pick0_d[0]))
    tid0_d_1_1 <= ((~pick0_d[1]) & (~pick0_d[0]))
    tid0_d <= cat(tid0_d_1_1, tid0_d_0_0)
    tid1_d_0_0 <= ((~pick1_d[2]) & (~pick1_d[0]))
    tid1_d_1_1 <= ((~pick1_d[1]) & (~pick1_d[0]))
    tid1_d <= cat(tid1_d_1_1, tid1_d_0_0)
    dec_flush_m_0_0 <= reduce_or(pku_flush_m[3..0])
    dec_flush_m_1_1 <= reduce_or(pku_flush_m[7..4])
    dec_flush_m <= cat(dec_flush_m_1_1, dec_flush_m_0_0)
    dec_flush_b_0_0 <= reduce_or(pku_flush_b[3..0])
    dec_flush_b_1_1 <= reduce_or(pku_flush_b[7..4])
    dec_flush_b <= cat(dec_flush_b_1_1, dec_flush_b_0_0)
    _true_valid_d_0_0_56 = (((~(dec_decode0_d & illegal0_d)) & (~((dec_decode0_d & (~ifetch_err_d[0])) & _priv_exc_d_28))) & (~(((dec_decode0_d & (~ifetch_err_d[0])) & dcd_hpr_d[0]) & (~hpriv_d_0_0))))
    _true_valid_d_0_0_57 = (_true_valid_d_0_0_56 & (~(((dec_decode0_d & (~ifetch_err_d[0])) & dcd_fpdisable_d[0]) & fpdis_d_0_0)))
    true_valid_d_0_0 <= ((_true_valid_d_0_0_57 & (~(dec_decode0_d & perr_d[0]))) & (~ifetch_err_d[0]))
    _true_valid_d_1_1_58 = (((~(dec_decode1_d & illegal1_d)) & (~((dec_decode1_d & (~ifetch_err_d[1])) & _priv_exc_d_27))) & (~(((dec_decode1_d & (~ifetch_err_d[1])) & dcd_hpr_d[1]) & (~hpriv_d_1_1))))
    _true_valid_d_1_1_59 = (_true_valid_d_1_1_58 & (~(((dec_decode1_d & (~ifetch_err_d[1])) & dcd_fpdisable_d[1]) & fpdis_d_1_1)))
    true_valid_d_1_1 <= ((_true_valid_d_1_1_59 & (~(dec_decode1_d & perr_d[1]))) & (~ifetch_err_d[1]))
    true_valid_d <= cat(true_valid_d_1_1, true_valid_d_0_0)
    _pmu_valid_d_0_0_60 = ((~(dec_decode0_d & illegal0_pmu_d)) & (~((dec_decode0_d & (~ifetch_err_d[0])) & _priv_exc_d_28)))
    _pmu_valid_d_0_0_61 = ((_pmu_valid_d_0_0_60 & (~((dec_decode0_d & dcd_hpr_d[0]) & (~hpriv_d_0_0)))) & (~((dec_decode0_d & dcd_fpdisable_d[0]) & fpdis_d_0_0)))
    pmu_valid_d_0_0 <= (_pmu_valid_d_0_0_61 & (~(dec_decode0_d & perr_d[0])))
    _pmu_valid_d_1_1_62 = ((~(dec_decode1_d & illegal1_pmu_d)) & (~((dec_decode1_d & (~ifetch_err_d[1])) & _priv_exc_d_27)))
    _pmu_valid_d_1_1_63 = ((_pmu_valid_d_1_1_62 & (~((dec_decode1_d & dcd_hpr_d[1]) & (~hpriv_d_1_1)))) & (~((dec_decode1_d & dcd_fpdisable_d[1]) & fpdis_d_1_1)))
    pmu_valid_d_1_1 <= (_pmu_valid_d_1_1_63 & (~(dec_decode1_d & perr_d[1])))
    pmu_valid_d <= cat(pmu_valid_d_1_1, pmu_valid_d_0_0)
    dec_pmu_valid_e_0_0 <= (valid_e_0_0 & pmu_valid_e_0_0)
    dec_pmu_valid_e_1_1 <= (valid_e_1_1 & pmu_valid_e_1_1)
    dec_pmu_valid_e <= cat(dec_pmu_valid_e_1_1, dec_pmu_valid_e_0_0)
    valid_e_0_0 <= reduce_or(pku_valid_e[3..0])
    valid_e_1_1 <= reduce_or(pku_valid_e[7..4])
    valid_e <= cat(valid_e_1_1, valid_e_0_0)
    dec_valid_e_0_0 <= (valid_e_0_0 & dec_true_valid_e[0])
    dec_valid_e_1_1 <= (valid_e_1_1 & dec_true_valid_e[1])
    dec_valid_e <= cat(dec_valid_e_1_1, dec_valid_e_0_0)
    ls_valid_e_0_0 <= (((valid_e_0_0 & (~illegal_e[0])) & (~icdp_perr_e[0])) & (~ifetch_err_e[0]))
    ls_valid_e_1_1 <= (((valid_e_1_1 & (~illegal_e[1])) & (~icdp_perr_e[1])) & (~ifetch_err_e[1]))
    ls_valid_e <= cat(ls_valid_e_1_1, ls_valid_e_0_0)
    annul_ds_dcti_e_3_0 <= (((~br_taken_e[0]).replicate(4) & pku_annul_ds_dcti_brtaken0_e[3..0]) | (br_taken_e[0].replicate(4) & pku_annul_ds_dcti_brtaken1_e[3..0]))
    annul_ds_dcti_e_7_4 <= (((~br_taken_e[1]).replicate(4) & pku_annul_ds_dcti_brtaken0_e[7..4]) | (br_taken_e[1].replicate(4) & pku_annul_ds_dcti_brtaken1_e[7..4]))
    annul_ds_dcti_e <= cat(annul_ds_dcti_e_7_4, annul_ds_dcti_e_3_0)
    atomic_d_0_0 <= ((dcd_casa_d[0] | dcd_ldstub_d[0]) | dcd_swap_d[0])
    atomic_d_1_1 <= ((dcd_casa_d[1] | dcd_ldstub_d[1]) | dcd_swap_d[1])
    atomic_d <= cat(atomic_d_1_1, atomic_d_0_0)
    pmu_valid_e_0_0 <= spare_5_0_lat_dout[2]
    pmu_valid_e_1_1 <= spare_5_0_lat_dout[0]
    pmu_valid_e <= cat(pmu_valid_e_1_1, pmu_valid_e_0_0)
    spare_5_0_lat_unused_0_0 <= spare_5_0_lat_dout[1]
    spare_5_0_lat_unused_3_1 <= spare_5_0_lat_dout[5..3]
    spare_5_0_lat_unused <= cat(spare_5_0_lat_unused_3_1, spare_5_0_lat_unused_0_0)
    block_store_rd <= cat(block_store_rdhif_dout, block_store_rdlof_dout)
    power_throttle0 <= cat(power_throttle02_f_q, power_throttle01_f_q, power_throttle00_f_q)
  end
end
