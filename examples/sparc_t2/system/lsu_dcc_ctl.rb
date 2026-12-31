# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_dcc_ctl.v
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

# design/sys/iop/spc/lsu/rtl/lsu_dcc_ctl.v:35 (fixed configuration)
class LsuDccCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_dcc_ctl"
  end

  input :dec_lsu_tg_d
  input :dec_ld_inst_d
  input :dec_ld_inst_e
  input :dec_st_inst_e
  input :dec_fpldst_inst_e
  input :dec_fsr_ldst_e
  input :dec_ldst_dbl_e
  input :dec_pref_inst_e
  input :dec_flush_inst_e
  input :dec_memstbar_inst_e
  input :dec_sr_inst_e
  input :dec_pr_inst_e
  input :dec_hpr_inst_e
  input :dec_casa_inst_e
  input :dec_ldstub_inst_e
  input :dec_swap_inst_e
  input :dec_altspace_d
  input :dec_sign_ext_e
  input :dec_ldst_sz_e, width: 2
  input :dec_lsu_rd_e, width: 5
  input :dec_sraddr_e, width: 5
  input :dec_imm_asi_vld_d
  input :dec_imm_asi_d, width: 8
  input :dec_flush_lm
  input :dec_flush_lb
  input :dec_lsu_tid0_d, width: 2
  input :dec_lsu_tid1_d, width: 2
  input :tlu_pstate_cle, width: 8
  input :tlu_asi_0_tid, width: 2
  input :tlu_asi_1_tid, width: 2
  input :tlu_asi_0_valid
  input :tlu_asi_1_valid
  input :tlu_flush_lsu_b
  input :tlu_lsu_hpstate_hpriv, width: 8
  input :tlu_lsu_pstate_priv, width: 8
  input :tlu_tl_gt_0, width: 8
  input :tlu_lsu_clear_ctl_reg_, width: 8
  input :tlu_cerer_dttp
  input :tlu_cerer_dttm
  input :tlu_cerer_dtdp
  input :tlu_cerer_dcvp
  input :tlu_cerer_dctp
  input :tlu_cerer_dctm
  input :tlu_cerer_dcdp
  input :tlc_use_primary_context_c0
  input :tlc_use_secondary_context_c0
  input :tld_tid, width: 3
  input :tlc_wr_or_demap
  input :tld_va_m_eq_zero
  input :exu_lsu_va_error_m, width: 2
  input :exu_ecc_m, width: 2
  input :exu_lsu_rs2_e, width: 8
  input :fgu_fst_ecc_error_fx2
  input :lmd_sz_m, width: 2
  input :lmd_fpld_m
  input :lmd_sxt_fsr_m
  input :lmd_rd_m, width: 5
  input :lmd_fpodd32b_m
  input :lmd_fp32b_m
  input :lmd_bendian_m
  input :lmd_fill_addr_e, width: 8
  input :lmd_ld_addr_m, width: 3
  input :lmd_fill_way_e, width: 2
  input :lmd_wrtag_parity_e
  input :lmc_cpq_tid_m, width: 3
  input :lmc_thrd_byp_sel_e, width: 8
  input :lmc_byp_tid_m, width: 3
  input :lmc_byp_vld_m
  input :lmc_asi_bypass_m
  input :lmc_pref_issued, width: 8
  input :lmc_bld_annul
  input :lmc_bld_last_e
  input :lmc_bld_miss_e
  input :lmc_full_raw_w
  input :lmc_ld_stall
  input :lmc_l2_err_noup
  input :lmc_l2_uerr
  input :tlb_tte_ie_b
  input :tlb_tte_cp_b
  input :tlb_tte_wbit_b
  input :tlb_tte_ebit_b
  input :tlb_tte_pbit_b
  input :tlb_tte_nfo_b
  input :tlb_cache_way_hit_b, width: 4
  input :tlb_cache_hit_b
  input :tlb_pgnum_b39
  input :tlb_cam_hit
  input :tlb_cam_mhit
  input :tlb_pgsize, width: 3
  input :tlb_context0_hit
  input :tlb_tag_parity
  input :tlb_tte_data_parity
  input :dcs_asi_d, width: 8
  input :dcs_wpt_mask_m, width: 8
  input :dcs_wpt_enable_m, width: 2
  input :dcs_wpt_mode_m, width: 2
  input :dcs_dc_enable, width: 8
  input :dcs_dmmu_enable_d
  input :lsu_va_m, width: 16
  input :lsu_va_b, width: 18
  input :cic_l2fill_vld_e
  input :cic_cpq_ld_sel
  input :cic_invalidate_e
  input :cic_xinval_e
  input :cic_st_update_e
  input :cic_rtn_cmplt
  input :cic_oddrd_e
  input :cic_inv_wen_e, width: 16
  input :cic_cpq_stall
  input :cid_tid, width: 3
  input :cid_xway, width: 2
  input :cid_st_addr, width: 8
  input :cid_st_way, width: 2
  input :cid_st_bmask, width: 8
  input :cid_inv_index, width: 5
  input :cid_ncache
  input :cid_atomic
  input :cid_l2miss
  input :stb_cam_hit
  input :sbc_bst_in_prog_m
  input :sbc_tid_m, width: 3
  input :lsu_block_store_alloc, width: 8
  input :lsu_block_store_kill, width: 8
  input :sbd_st_data_b, width: 2
  input :tgd_w0_parity_b
  input :tgd_w1_parity_b
  input :tgd_w2_parity_b
  input :tgd_w3_parity_b
  input :tgd_va_wp_47_16
  input :tgd_va_wp_15_3
  input :tgd_pa_wp_39_16
  input :tgd_pa_wp_15_3
  input :tgd_prty_256m_b
  input :tgd_prty_4m_b
  input :tgd_prty_64k_b
  input :tgd_prty_8k_b
  input :tgd_prty_ctxt0_b
  input :tgd_prty_ctxt1_b
  input :tgc_cache_way_vld_m, width: 4
  input :tgc_verr_b, width: 4
  input :dca_perr_w0_b
  input :dca_perr_w1_b
  input :dca_perr_w2_b
  input :dca_perr_w3_b
  input :dca_rparity_b, width: 8
  input :lru_rdata_m, width: 24
  input :ifu_lsu_if_vld
  input :ifu_lsu_if_tid, width: 3
  input :ifu_lsu_if_addr, width: 6
  input :arc_pid_ctl_2f, width: 7
  input :dcd_dca_data_compare, width: 2
  input :lbist_run
  input :mbi_addr, width: 9
  input :mbi_wdata, width: 8
  input :mbi_run
  input :mbi_dca_read_en
  input :mbi_dca_write_en
  input :mbi_cmpsel
  input :mbi_dta_read_en
  input :mbi_dta_write_en
  input :mbi_dva_read_en
  input :mbi_dva_write_en
  input :mbi_lru_read_en
  input :mbi_lru_write_en
  input :mbi_dtb_read_en
  input :mbi_dtb_cam_en_pre
  input :mbi_scm_cam_en_pre
  input :dmo_dcmuxctl
  input :bist_cmp_data, width: 8
  input :bist_cmpsel_1, width: 2
  input :bist_addr_1, width: 4
  input :bist_srm_rd_1
  input :bist_scm_rd_1
  input :lsu_trap_flush, width: 8
  output :dcc_exception_flush_b
  output :dcc_asi_load_m
  output :dcc_asi_load_b
  output :dcc_asi_store_b
  output :dcc_asi_iomap_m
  output :dcc_asi_iomap_b
  output :dcc_asi_rngf_b
  output :dcc_asi_indet_b
  output :dcc_binit_st_b
  output :dcc_dca_rvld_e
  output :dcc_dca_wvld_e
  output :dcc_dca_clk_en_e
  output :dcc_dca_wclk_en_e
  output :dcc_dca_rclk_en_m
  output :dcc_dca_bypass_e_
  output :dcc_dca_fill_way_e, width: 2
  output :dcc_dca_fill_addr_e, width: 8
  output :dcc_dca_byte_wr_en_e, width: 16
  output :dcc_parity_invert, width: 8
  output :dcc_dta_parity
  output :dcc_alt_addr_sel_e
  output :dcc_alt_way_sel_m
  output :dcc_alt_rsel_way_m, width: 4
  output :dcc_dta_fill_addr_e, width: 7
  output :dcc_dta_fill_way_e, width: 2
  output :dcc_dta_wvld_e
  output :dcc_dta_rvld_e
  output :dcc_dta_index1_sel_e
  output :dcc_dta_clken
  output :dcc_dva_wvld_e
  output :dcc_dva_rvld_e
  output :dcc_dva_din_e
  output :dcc_dva_din2_e
  output :dcc_dva_wr_addr_e, width: 5
  output :dcc_dva_bit_wen_e, width: 16
  output :dcc_cache_diag_wr_m
  output :dcc_cache_diag_wr_b
  output :dcc_lru_rvld_e
  output :dcc_lru_wvld_w
  output :dcc_lru_wdata_w, width: 6
  output :dcc_lru_wen_w, width: 4
  output :dcc_lru_wr_addr_w, width: 5
  output :dcc_ldst_bmask, width: 8
  output :dcc_bmask_parity_b
  output :dcc_ld_miss_b
  output :dcc_early_ld_b
  output :dcc_stb_quad_ld_cam
  output :dcc_l2fill_vld_m
  output :dcc_ctxt_tid0_d, width: 2
  output :dcc_ctxt_tid1_d, width: 2
  output :dcc_ctxt_tg_d
  output :dcc_tid_e, width: 3
  output :dcc_tid_m, width: 3
  output :dcc_tid_b, width: 3
  output :dcc_asi_m, width: 8
  output :dcc_ld_inst_unqual_e
  output :dcc_ld_inst_vld_m
  output :dcc_stb_cam_vld_m
  output :dcc_baddr_m, width: 3
  output :dcc_signed_m
  output :dcc_pref_inst_m
  output :dcc_std_inst_m
  output :dcc_ldstub_inst_m
  output :dcc_atomic_b
  output :dcc_casa_inst_b
  output :dcc_lendian_pre_m
  output :dcc_bendian_byp_m
  output :dcc_pst_asi_b
  output :dcc_tte_vld_m
  output :dcc_ldst_sz_m, width: 2
  output :dcc_ld_sz_m, width: 2
  output :dcc_fp32b_sel_m
  output :dcc_blk_inst_m
  output :dcc_blk_inst_b
  output :dcc_ldbl_b
  output :dcc_ncache_b
  output :dcc_st_rq_type_w, width: 2
  output :dcc_sync_pipe_w
  output :dcc_priv_b
  output :dcc_hpriv_b
  output :dcc_pctxt_sel_e
  output :dcc_sctxt_sel_e
  output :dcc_ld_miss_ldd
  output :dcc_ld_miss_ctl, width: 21
  output :dcc_sync_inst_w, width: 8
  output :dcc_asi_reload_sel, width: 8
  output :dcc_wr_wtchpt, width: 8
  output :dcc_wr_lsu_ctl_reg, width: 8
  output :dcc_wr_pwr_mgmt
  output :dcc_ceter_wr_w
  output :dcc_p0ctxt_rd_m
  output :dcc_p1ctxt_rd_m
  output :dcc_s0ctxt_rd_m
  output :dcc_s1ctxt_rd_m
  output :dcc_pid_rd_m
  output :dcc_wtchpt_sel_m
  output :dcc_demap_asi_m
  output :dcc_wtchpt_rd_b
  output :dcc_rd_lsu_ctl_reg_b
  output :dcc_rd_diag_reg_b
  output :dcc_rd_diag_dca_b
  output :dcc_rd_core_id_b
  output :dcc_rd_intr_id_b
  output :dcc_rd_dt_diag_m
  output :dcc_rd_dt_diag_b
  output :dcc_stb_diag_rd_m
  output :dcc_rd_error_inj_b
  output :dcc_rd_pwr_mgmt_b
  output :dcc_wr_error_inj_m
  output :dcc_wr_error_inj_w
  output :dcc_tlb_data_read_b
  output :dcc_tlb_tag0_read_b
  output :dcc_tlb_tag1_read_b
  output :dcc_tlb_rw_index_e
  output :dcc_rd_rhs_asi_b
  output :dcc_lsu_asi_rd_b
  output :dcc_lsu_asi_sel_w
  output :dcc_stb_diag_sel_w3
  output :dcc_stb_data_rd_w3
  output :dcc_stb_ecc_rd_w3
  output :dcc_stb_ctl_rd_w3
  output :dcc_stb_addr_sel_w3
  output :dcc_stb_ptr_rd_w3
  output :dcc_direct_map
  output :dcc_dcs_memref_e
  output :dcc_tlb_lookup
  output :dcc_tlb_bypass
  output :dcc_tlb_real
  output :dcc_tlb_rd_e
  output :dcc_perror_b
  output :dcc_perr_enc_b, width: 2
  output :dcc_dmo_parity, width: 4
  output :lsu_va_w, width: 10
  output :dcc_sbd_e_clken
  output :dcc_sbd_m_clken
  output :dcc_ldst_m_clken
  output :dcc_asi_rtn_vld, width: 8
  output :dcc_asi_rtn_excp
  output :dcc_asi_rtn_rd
  output :lsu_exu_ld_vld_w
  output :lsu_exu_ld_b
  output :lsu_exu_tid_m, width: 3
  output :lsu_exu_rd_m, width: 5
  output :lsu_fgu_fld_vld_w
  output :lsu_fgu_fld_b
  output :lsu_fgu_fld_32b_b
  output :lsu_fgu_fld_odd32b_b
  output :lsu_fgu_fsr_load_b
  output :lsu_fgu_fld_tid_b, width: 3
  output :lsu_fgu_fld_addr_b, width: 5
  output :lsu_fgu_exception_w
  output :lsu_sync, width: 8
  output :lsu_complete, width: 8
  output :lsu_cpq_stall
  output :lsu_tlu_twocycle_m
  output :lsu_tlb_bypass_b
  output :lsu_tlb_real_b
  output :lsu_align_b
  output :lsu_lddf_align_b
  output :lsu_stdf_align_b
  output :lsu_dae_invalid_asi_b
  output :lsu_dae_nc_page_b
  output :lsu_dae_nfo_page_b
  output :lsu_dae_priv_viol_b
  output :lsu_dae_so_page
  output :lsu_priv_action_b
  output :lsu_va_watchpoint_b
  output :lsu_pa_watchpoint_b
  output :lsu_illegal_inst_b
  output :lsu_daccess_prot_b
  output :lsu_tlb_miss_b_
  output :lsu_perfmon_trap_b
  output :lsu_perfmon_trap_g
  output :lsu_tlu_dsfsr_ct_b, width: 2
  output :lsu_sync_inst_b
  output :lsu_dttp_err_b
  output :lsu_dtdp_err_b
  output :lsu_dtmh_err_b
  output :lsu_ifu_direct_map
  output :dcc_mbi_run
  output :lsu_mbi_dca_fail
  output :lsu_mbi_lru_fail
  input :pmu_lsu_dcmiss_trap_m
  input :pmu_lsu_dtmiss_trap_m
  input :pmu_lsu_l2dmiss_trap_m, width: 8
  output :lsu_pmu_mem_type_b, width: 3
  input :lsu_dc_pmen
  input :lsu_lsu_pmen
  output :lsu_lsu_pmen_
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk
  input :spc_bclk
  output :scan_out

  wire :se
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :dcc_pm_clken
  wire :l1clk_pm1
  wire :ifu_indx_clken
  wire :l1clk_pm2
  wire :l1clk
  wire :dff_cerer_scanin
  wire :dff_cerer_scanout
  wire :cerer_dttp
  wire :cerer_dttm
  wire :cerer_dtdp
  wire :cerer_dcvp
  wire :cerer_dctp
  wire :cerer_dctm
  wire :cerer_dcdp
  wire :exu_error_m
  wire :tid_m, width: 3
  wire :tlb_bypass_m
  wire :exu_error_qual_m
  wire :ld_inst_vld_m
  wire :st_inst_vld_m
  wire :flush_inst_m
  wire :mb_inst_m
  wire :exu_va_oor_m
  wire :dff_flush_b_scanin
  wire :dff_flush_b_scanout
  wire :pipe_flush_b
  wire :exu_error_pre_b
  wire :exu_va_oor_b
  wire :exu_error_b
  wire :tid_b, width: 3
  wire :twocycle_b
  wire :fgu_error_b
  wire :st_inst_vld_b
  wire :fpldst_inst_vld_b
  wire :dcc_any_exception_b
  wire :flush_b
  wire :flush_all_b
  wire :dff_flush_w_scanin
  wire :dff_flush_w_scanout
  wire :flush_w
  wire :dff_asi_d_scanin
  wire :dff_asi_d_scanout
  wire :asi_d, width: 8
  wire :dcc_imm_asi_vld_e
  wire :dcc_asi_e, width: 8
  wire :altspace_e
  wire :dmmu_enable_e
  wire :ld_inst_unqual_e
  wire :asx_e, width: 8
  wire :asi_use_rd_e
  wire :asi_use_sr_e
  wire :mbi_run_local
  wire :bist_cam_en
  wire :asi_internal_e
  wire :pref_inst_qual_e
  wire :dff_dec_inst1_m_scanin
  wire :dff_dec_inst1_m_scanout
  wire :fpldst_inst_vld_m
  wire :pref_inst_m
  wire :casa_inst_pre_m
  wire :ldstub_inst_pre_m
  wire :swap_inst_pre_m
  wire :ldst_dbl_m
  wire :sr_inst_m
  wire :pr_inst_m
  wire :hpr_inst_m
  wire :fsr_ldst_m
  wire :imm_asi_vld_m
  wire :casa_inst_m
  wire :swap_inst_m
  wire :ldstub_inst_m
  wire :dff_sync_inst_scanin
  wire :dff_sync_inst_scanout
  wire :sync_inst_m
  wire :sync_inst_pre_b
  wire :mbi_scm_cam_en
  wire :atomic_m
  wire :asi_internal_m
  wire :blk_inst_m
  wire :ldst_sz_mod_m, width: 2
  wire :asi_iomap_m
  wire :asi_sync_m
  wire :dff_dec_ctl_m_scanin
  wire :dff_dec_ctl_m_scanout
  wire :ldst_sz_m, width: 2
  wire :ld_rd_inst_m, width: 5
  wire :sign_ext_m
  wire :asi_sz_byte_m
  wire :asi_sz_hw_m
  wire :asi_legal_m
  wire :sxt_fsr_m
  wire :ld_rd_m, width: 5
  wire :asi_type_m, width: 2
  wire :dff_dec_inst_b_scanin
  wire :dff_dec_inst_b_scanout
  wire :ld_inst_vld_b
  wire :pref_inst_b
  wire :casa_inst_b
  wire :ldst_dbl_b
  wire :atomic_b
  wire :asi_type_b, width: 2
  wire :sync_inst_b
  wire :pst_asi_b
  wire :tlb_tte_vld_b
  wire :dff_dec_ctl_b_scanin
  wire :dff_dec_ctl_b_scanout
  wire :ldst_sz_b, width: 2
  wire :ld_rd_b, width: 5
  wire :ldst_sz_b0_b
  wire :quad_asi_b
  wire :tid_d, width: 3
  wire :thread0_d
  wire :thread1_d
  wire :thread2_d
  wire :thread3_d
  wire :thread4_d
  wire :thread5_d
  wire :thread6_d
  wire :thread7_d
  wire :dff_tid_e_scanin
  wire :dff_tid_e_scanout
  wire :tid_e, width: 3
  wire :thread0_e
  wire :thread1_e
  wire :thread2_e
  wire :thread3_e
  wire :thread4_e
  wire :thread5_e
  wire :thread6_e
  wire :thread7_e
  wire :dff_tid_m_scanin
  wire :dff_tid_m_scanout
  wire :dff_tid_b_scanin
  wire :dff_tid_b_scanout
  wire :thread0_b
  wire :thread1_b
  wire :thread2_b
  wire :thread3_b
  wire :thread4_b
  wire :thread5_b
  wire :thread6_b
  wire :thread7_b
  wire :dff_tid_w_scanin
  wire :dff_tid_w_scanout
  wire :tid_w, width: 3
  wire :thread_w, width: 8
  wire :fpld_32b_m
  wire :fpld_odd32b_m
  wire :altspace_ldst_e
  wire :dff_altspace_m_scanin
  wire :dff_altspace_m_scanout
  wire :altspace_ldst_m
  wire :dff_altspace_b_scanin
  wire :dff_altspace_b_scanout
  wire :altspace_ldst_b
  wire :fpld_inst_m
  wire :dff_fpld_b_scanin
  wire :dff_fpld_b_scanout
  wire :fpld_inst_b
  wire :blk_asi_m
  wire :blk_asi_b
  wire :dff_oddrd_scanin
  wire :dff_oddrd_scanout
  wire :oddrd_m
  wire :dff_rs2_m_scanin
  wire :dff_rs2_m_scanout
  wire :rs2_m, width: 8
  wire :ldst_byte
  wire :bad_fp_asi
  wire :ldst_hword
  wire :ldst_word
  wire :ldst_dword
  wire :ldst_bmask, width: 8
  wire :pst_bmask, width: 8
  wire :asi_pst32_m
  wire :asi_pst16_m
  wire :asi_pst8_m
  wire :lend_pst_bmask, width: 8
  wire :ldst_bmask_mod, width: 8
  wire :asi_store_m
  wire :pst_asi_m
  wire :lendian_asi_m
  wire :st_bmask_parity_m
  wire :dff_sba_par_scanin
  wire :dff_sba_par_scanout
  wire :l1_ld_miss_b
  wire :dcache_enable_b
  wire :ncache_rq_b
  wire :early_ld_m
  wire :dcache_enable_m
  wire :dff_early_ld_scanin
  wire :dff_early_ld_scanout
  wire :sync_pipe
  wire :asi_dcd_diag_rd_b
  wire :asi_sync_b
  wire :dff_sync_pipe_scanin
  wire :dff_sync_pipe_scanout
  wire :sync_st_in, width: 8
  wire :st_inst_vld_w
  wire :sync_st, width: 8
  wire :dff_sync_st_scanin
  wire :dff_sync_st_scanout
  wire :stb_diag_rd_e
  wire :asi_cache_diag_wr_m
  wire :dcache_enable_e
  wire :dcache_read_e
  wire :asi_dca_diag_rd_e
  wire :asi_dta_diag_rd_e
  wire :dcache_nodiag_read_e
  wire :dc_enable_scanin
  wire :dc_enable_scanout
  wire :dcache_read_m
  wire :dcache_nodiag_read_m
  wire :dcache_read_b
  wire :dcc_dca_rvld_m
  wire :ld_fill_e
  wire :dca_diag_wr_e
  wire :l2fill_vld_m
  wire :asi_dca_diag_rd_m
  wire :dta_diag_wr_e
  wire :diag_write_e
  wire :va_w, width: 18
  wire :xinv_index, width: 7
  wire :st_data_w, width: 2
  wire :fill_bit_wen_e, width: 16
  wire :xinval_bit_wen_e, width: 16
  wire :l2fill_vld_e
  wire :dff_l2fill_m_scanin
  wire :dff_l2fill_m_scanout
  wire :int_fill_or_byp_m
  wire :l2_perfmon_wb_cancel_m
  wire :fp_fill_or_byp_m
  wire :exu_ld_m
  wire :fgu_fld_m
  wire :dff_l2fill_b_scanin
  wire :dff_l2fill_b_scanout
  wire :int_fill_or_byp_b
  wire :fp_fill_or_byp_b
  wire :fld_32b_m
  wire :fld_odd32b_m
  wire :fld_sxt_fsr_m
  wire :return_rd_m, width: 5
  wire :ld_tid_m, width: 3
  wire :dff_ld_tid_b_scanin
  wire :dff_ld_tid_b_scanout
  wire :ld_tid_b, width: 3
  wire :dff_fp32_b_scanin
  wire :dff_fp32_b_scanout
  wire :fld_32b_b
  wire :fld_odd32b_b
  wire :fld_sxt_fsr_b
  wire :return_rd_b, width: 5
  wire :fsr_load_unqual_b
  wire :ld_inst_qual_b
  wire :exu_ld_vld_b
  wire :fgu_fld_vld_b
  wire :dff_ld_vld_w_scanin
  wire :dff_ld_vld_w_scanout
  wire :exu_ld_vld_w
  wire :fgu_fld_vld_w
  wire :ld_inst_vld_w
  wire :pstate_cle_d
  wire :pstate_cle_m
  wire :dff_le_bits_scanin
  wire :dff_le_bits_scanout
  wire :pstate_cle_e
  wire :pstate_cle_b
  wire :l1hit_lendian_b
  wire :asi_internal_b
  wire :lendian_asi_b
  wire :byp_baddr_m, width: 3
  wire :asi_legal_e_unqual
  wire :tl_gt_0_d
  wire :tl_gt_0, width: 8
  wire :dff_tl_gt_0_scanin
  wire :dff_tl_gt_0_scanout
  wire :tl_gt_0_e
  wire :tl_gt_0_m
  wire :dff_tlc_scanin
  wire :dff_tlc_scanout
  wire :tlc_use_primary_context_c1
  wire :tlc_use_secondary_context_c1
  wire :wr_or_demap
  wire :tlc_use_primary_context_c2
  wire :tlc_use_secondary_context_c2
  wire :tlc_use_secondary_context
  wire :tlc_use_primary_context
  wire :primary_asi_e
  wire :secondary_asi_e
  wire :context_enc_e, width: 2
  wire :dff_ct_scanin
  wire :dff_ct_scanout
  wire :context_enc_m, width: 2
  wire :context_enc_b, width: 2
  wire :hpstate_hpriv_e
  wire :real_asi_e
  wire :as_if_user_asi_e
  wire :as_if_priv_asi_e
  wire :dff_asi_m_scanin
  wire :dff_asi_m_scanout
  wire :blk_asi_e
  wire :as_if_user_asi_m
  wire :asi_legal_m_unqual
  wire :dff_asi_b_scanin
  wire :dff_asi_b_scanout
  wire :asi_rngf_m
  wire :quad_asi_m
  wire :atomic_asi_m
  wire :asi_indet_m
  wire :binit_quad_asi_m
  wire :nofault_asi_m
  wire :quad_ld_m
  wire :asi_rngf_b
  wire :atomic_asi_b
  wire :asi_store_b
  wire :asi_indet_b
  wire :binit_quad_asi_b
  wire :nofault_asi_b
  wire :quad_ldd_b
  wire :dcc_asi_b, width: 8
  wire :asi_legal_b
  wire :bist_dtb_read_en
  wire :asi_dca_diag_e
  wire :asi_dta_diag_e
  wire :dff_int_asi_m_scanin
  wire :dff_int_asi_m_scanout
  wire :asi_dca_diag_m
  wire :asi_dta_diag_m
  wire :asi_dta_diag_rd_m
  wire :dcc_wtchpt_rd_m
  wire :tlb_tag_read_m
  wire :tlb_data_read_m
  wire :asi_dcd_diag_rd_m
  wire :lsu_asi_rd_m
  wire :dff_int_asi_b_scanin
  wire :dff_int_asi_b_scanout
  wire :wr_error_inj_m
  wire :lsu_asi_rd_b
  wire :asi_dca_diag_rd_b
  wire :stb_diag_rd_b
  wire :wr_error_inj_b
  wire :asi_cache_diag_wr_b
  wire :dcc_tlb_tag_read_b
  wire :dff_int_asi_w_scanin
  wire :dff_int_asi_w_scanout
  wire :lsu_asi_sel_b
  wire :lsu_asi_sel_w
  wire :stb_diag_rd_w
  wire :asi_cache_diag_wr_w
  wire :asi_dta_not_dca_diag_w
  wire :asi_wtchpt_wr_b
  wire :asi_ctl_reg_wr_b
  wire :asi_diag_reg_wr_b
  wire :asi_wr_pwr_mgmt_b
  wire :asi_ceter_wr_b
  wire :dff_wr_state_w_scanin
  wire :dff_wr_state_w_scanout
  wire :asi_wtchpt_wr_w
  wire :asi_ctl_reg_wr_w
  wire :asi_diag_reg_wr_w
  wire :asi_wr_pwr_mgmt_w
  wire :wr_error_inj_w
  wire :asi_ceter_wr_w
  wire :dff_tlu_asi_scanin
  wire :dff_tlu_asi_scanout
  wire :reload_asi_0_valid
  wire :reload_asi_1_valid
  wire :reload_asi_0_tid, width: 2
  wire :reload_asi_1_tid, width: 2
  wire :stb_diag_rd_w_qual
  wire :stb_ptr_rd_w2
  wire :stb_diag_rd_w2
  wire :va_w2, width: 7
  wire :stb_data_rd_w2
  wire :stb_ecc_rd_w2
  wire :stb_ctl_rd_w2
  wire :stb_addr_rd_w2
  wire :dff_stb_w3_scanin
  wire :dff_stb_w3_scanout
  wire :stb_data_rd_w3
  wire :stb_ecc_rd_w3
  wire :stb_ctl_rd_w3
  wire :stb_ptr_rd_w3
  wire :stb_addr_rd_w3
  wire :diag_reg_in, width: 2
  wire :diag_reg, width: 2
  wire :dff_diag_reg_scanin
  wire :dff_diag_reg_scanout
  wire :way_hit_enc, width: 2
  wire :ld_way_b, width: 2
  wire :way_err_enc, width: 2
  wire :rway, width: 2
  wire :lru_line_sel, width: 4
  wire :lru_rd_data_m, width: 6
  wire :bypass_from_w2
  wire :ld_inst_vld_w2
  wire :bypass_from_w
  wire :bypass_from_b
  wire :lru_state_in_m, width: 6
  wire :new_lru_state_b, width: 6
  wire :lru_state_w, width: 6
  wire :lru_state_w2, width: 6
  wire :dff_lru_data_b_scanin
  wire :dff_lru_data_b_scanout
  wire :lru_state_in_b, width: 6
  wire :lru_state_b, width: 6
  wire :lru_way, width: 4
  wire :ldhit_b
  wire :used_way, width: 4
  wire :dff_new_lru_w_scanin
  wire :dff_new_lru_w_scanout
  wire :new_lru_state_w, width: 6
  wire :old_lru_state_w, width: 6
  wire :dff_new_lru_w2_scanin
  wire :dff_new_lru_w2_scanout
  wire :update_lru_noraw_b
  wire :update_lru_raw_b
  wire :dff_update_lru_scanin
  wire :dff_update_lru_scanout
  wire :update_lru_noraw_w
  wire :update_lru_raw_w
  wire :lru_new_state
  wire :ld_rq_type, width: 3
  wire :pgnum_b39_qual
  wire :ld_pkt_way_b, width: 2
  wire :mem_ld_miss_ctl, width: 21
  wire :pref_ice_b
  wire :asi_ld_miss_ctl, width: 21
  wire :dff_sync_inst_w_scanin
  wire :dff_sync_inst_w_scanout
  wire :sync_inst_w
  wire :st_rq_type_b, width: 2
  wire :dff_st_type_w_scanin
  wire :dff_st_type_w_scanout
  wire :pstate_priv_d
  wire :hpstate_hpriv_d
  wire :dff_priv_state_e_scanin
  wire :dff_priv_state_e_scanout
  wire :pstate_priv_e
  wire :dff_priv_state_m_scanin
  wire :dff_priv_state_m_scanout
  wire :pstate_priv_m
  wire :hpstate_hpriv_m
  wire :bst_priv_m
  wire :bst_hpriv_m
  wire :pstate_priv_m_in
  wire :pstate_priv_b
  wire :hpstate_hpriv_m_in
  wire :hpstate_hpriv_b
  wire :dff_priv_state_b_scanin
  wire :dff_priv_state_b_scanout
  wire :tlb_bypass_b
  wire :blk_rd_align_err_m
  wire :rd_odd_align_err_m
  wire :illegal_spr_m
  wire :asr_legal_m
  wire :pst_with_imm_m
  wire :asi_wo_viol
  wire :priv_wrpr_tick_m
  wire :wrhpr_ver_m
  wire :tl_eq_0_m
  wire :illegal_inst_m
  wire :hw_aligned
  wire :wd_aligned
  wire :dw_aligned
  wire :qw_aligned
  wire :bl_aligned
  wire :hw_size
  wire :wd_size
  wire :dw_size
  wire :bl_size
  wire :qw_size
  wire :mem_addr_not_aligned
  wire :lddf_not_aligned
  wire :stdf_not_aligned
  wire :hpriv_asi
  wire :hpriv_asi_excp
  wire :priv_action_m
  wire :illegal_asi_m
  wire :non_atomic_asi_m
  wire :atomic_uncache_b
  wire :nfo_pg_nonnfo_asi_b
  wire :nfo_asi_ebit_b
  wire :user_page_access_m
  wire :dff_usr_pg_access_b_scanin
  wire :dff_usr_pg_access_b_scanout
  wire :user_page_access_b
  wire :priv_page_viol_b
  wire :ldxa_asi_exception
  wire :quad_ldda_exception
  wire :block_inst_exception
  wire :bld_to_io_b
  wire :nofault_st_exception
  wire :bis_with_fp
  wire :asi_ro_viol
  wire :asi_read_only_m
  wire :asi_write_only_m
  wire :bad_asi_va_exception_m
  wire :asi_no_va_check_m
  wire :legal_asi_va_m
  wire :wrpriv_intq_reg_m
  wire :dae_invalid_asi_m
  wire :dff_excp_b_scanin
  wire :dff_excp_b_scanout
  wire :tlb_real_m
  wire :dae_invalid_asi_b
  wire :tlb_real_b
  wire :access_exception_b
  wire :va_wpt_en_m
  wire :pa_wpt_en_m
  wire :va_wpt_rd_en_m
  wire :va_wpt_wr_en_m
  wire :pa_wpt_rd_en_m
  wire :pa_wpt_wr_en_m
  wire :wpt_bmask, width: 8
  wire :mask_match_m
  wire :va_wpt_check_m
  wire :pa_wpt_check_m
  wire :dff_wpt_scanin
  wire :dff_wpt_scanout
  wire :va_wpt_check_b
  wire :pa_wpt_check_b
  wire :asi_rtn_vld_2f
  wire :asi_rtn_excp_2f
  wire :asi_rtn_rd_2f
  wire :asi_rtn_tid_2f, width: 3
  wire :dff_asi_g_scanin
  wire :dff_asi_g_scanout
  wire :asi_rtn_vld_3f
  wire :asi_rtn_excp_3f
  wire :asi_rtn_rd_3f
  wire :asi_rtn_tid_3f, width: 3
  wire :dff_except_scanin
  wire :dff_except_scanout
  wire :priv_action_b
  wire :nop_pref_func
  wire :pref_nop_b
  wire :dff_fgu_excp_w_scanin
  wire :dff_fgu_excp_w_scanout
  wire :if_indx_0_in, width: 6
  wire :if_indx_0, width: 6
  wire :if_indx_1_in, width: 6
  wire :if_indx_1, width: 6
  wire :if_indx_2_in, width: 6
  wire :if_indx_2, width: 6
  wire :if_indx_3_in, width: 6
  wire :if_indx_3, width: 6
  wire :if_indx_4_in, width: 6
  wire :if_indx_4, width: 6
  wire :if_indx_5_in, width: 6
  wire :if_indx_5, width: 6
  wire :if_indx_6_in, width: 6
  wire :if_indx_6, width: 6
  wire :if_indx_7_in, width: 6
  wire :if_indx_7, width: 6
  wire :dff_if_indx_0_scanin
  wire :dff_if_indx_0_scanout
  wire :dff_if_indx_1_scanin
  wire :dff_if_indx_1_scanout
  wire :dff_if_indx_2_scanin
  wire :dff_if_indx_2_scanout
  wire :dff_if_indx_3_scanin
  wire :dff_if_indx_3_scanout
  wire :dff_if_indx_4_scanin
  wire :dff_if_indx_4_scanout
  wire :dff_if_indx_5_scanin
  wire :dff_if_indx_5_scanout
  wire :dff_if_indx_6_scanin
  wire :dff_if_indx_6_scanout
  wire :dff_if_indx_7_scanin
  wire :dff_if_indx_7_scanout
  wire :dff_way_vld_b_scanin
  wire :dff_way_vld_b_scanout
  wire :cache_way_vld_b, width: 4
  wire :dval_perr_b, width: 4
  wire :dval_perror_b
  wire :dtag_perr_b, width: 4
  wire :dtag_perror_b
  wire :mhit_err_b
  wire :mhit_error_b
  wire :data_perr_b, width: 4
  wire :data_perror_b
  wire :way_err, width: 3
  wire :prty_ctxt
  wire :tag_parity
  wire :dcmiss_trap_m
  wire :dtmiss_trap_m
  wire :dcmiss_trap_b
  wire :dtmiss_trap_b
  wire :l2miss_no_atomic_e
  wire :dff_l2miss_scanin
  wire :dff_l2miss_scanout
  wire :l2miss_no_atomic_m
  wire :l2lmiss_trap_e
  wire :dff_pmu_trap_scanin
  wire :dff_pmu_trap_scanout
  wire :load_complete_e
  wire :l2lmiss_trap_m
  wire :load_complete_m
  wire :sbd_m_clken
  wire :dff_pwr_mgmt_scanin
  wire :dff_pwr_mgmt_scanout
  wire :dff_bist_run_scanin
  wire :dff_bist_run_scanout
  wire :dff_bist_in_scanin
  wire :dff_bist_in_scanout
  wire :bist_dca_rd_1
  wire :bist_lru_rd_1
  wire :tlb_cam_en_pre
  wire :bist_dca_cmp_en
  wire :bist_lru_cmp_en
  wire :dca_parity_compare
  wire :dca_fail
  wire :lru_fail
  wire :dff_bist_fail_scanin
  wire :dff_bist_fail_scanout
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :dff_cerer_din, width: 7
  wire :dff_cerer_dout, width: 7
  wire :dff_flush_b_din, width: 3
  wire :dff_flush_b_dout, width: 3
  wire :dff_asi_d_din, width: 12
  wire :dff_asi_d_dout, width: 12
  wire :dff_dec_inst1_m_din, width: 13
  wire :dff_dec_inst1_m_dout, width: 13
  wire :dff_sync_inst_din, width: 3
  wire :dff_sync_inst_dout, width: 3
  wire :dff_dec_ctl_m_din, width: 8
  wire :dff_dec_ctl_m_dout, width: 8
  wire :dff_dec_inst_b_din, width: 9
  wire :dff_dec_inst_b_dout, width: 9
  wire :dff_dec_ctl_b_din, width: 7
  wire :dff_dec_ctl_b_dout, width: 7
  wire :dff_tid_e_dout, width: 3
  wire :dff_tid_m_dout, width: 3
  wire :dff_tid_b_dout, width: 3
  wire :dff_tid_w_dout, width: 3
  wire :dff_rs2_m_dout, width: 8
  wire :dff_sync_st_dout, width: 8
  wire :dc_enable_din, width: 5
  wire :dc_enable_dout, width: 5
  wire :dff_l2fill_b_din, width: 4
  wire :dff_l2fill_b_dout, width: 4
  wire :dff_ld_tid_b_dout, width: 3
  wire :dff_fp32_b_din, width: 8
  wire :dff_fp32_b_dout, width: 8
  wire :dff_ld_vld_w_din, width: 2
  wire :dff_ld_vld_w_dout, width: 2
  wire :dff_le_bits_din, width: 3
  wire :dff_le_bits_dout, width: 3
  wire :adc_lsu_va_m, width: 9
  wire :dff_tl_gt_0_din, width: 10
  wire :dff_tl_gt_0_dout, width: 10
  wire :dff_tlc_din, width: 5
  wire :dff_tlc_dout, width: 5
  wire :dff_ct_din, width: 4
  wire :dff_ct_dout, width: 4
  wire :dff_asi_m_din, width: 12
  wire :dff_asi_m_dout, width: 12
  wire :dff_asi_b_din, width: 24
  wire :dff_asi_b_dout, width: 24
  wire :dff_int_asi_m_din, width: 3
  wire :dff_int_asi_m_dout, width: 3
  wire :dff_int_asi_b_din, width: 10
  wire :dff_int_asi_b_dout, width: 10
  wire :dff_int_asi_w_din, width: 4
  wire :dff_int_asi_w_dout, width: 4
  wire :dff_wr_state_w_din, width: 8
  wire :dff_wr_state_w_dout, width: 8
  wire :dff_tlu_asi_din, width: 6
  wire :dff_tlu_asi_dout, width: 6
  wire :dff_stb_w3_din, width: 13
  wire :dff_stb_w3_dout, width: 13
  wire :dff_diag_reg_dout, width: 2
  wire :dff_lru_data_b_dout, width: 6
  wire :dff_new_lru_w_din, width: 13
  wire :dff_new_lru_w_dout, width: 13
  wire :dff_new_lru_w2_din, width: 7
  wire :dff_new_lru_w2_dout, width: 7
  wire :dff_update_lru_din, width: 20
  wire :dff_update_lru_dout, width: 20
  wire :dff_st_type_w_din, width: 3
  wire :dff_st_type_w_dout, width: 3
  wire :dff_priv_state_e_din, width: 2
  wire :dff_priv_state_e_dout, width: 2
  wire :dff_priv_state_m_din, width: 2
  wire :dff_priv_state_m_dout, width: 2
  wire :dff_priv_state_b_din, width: 2
  wire :dff_priv_state_b_dout, width: 2
  wire :dff_excp_b_din, width: 5
  wire :dff_excp_b_dout, width: 5
  wire :dff_wpt_din, width: 2
  wire :dff_wpt_dout, width: 2
  wire :dff_asi_g_din, width: 6
  wire :dff_asi_g_dout, width: 6
  wire :dff_except_din, width: 5
  wire :dff_except_dout, width: 5
  wire :dff_fgu_excp_w_din
  wire :dff_if_indx_0_dout, width: 6
  wire :dff_if_indx_1_dout, width: 6
  wire :dff_if_indx_2_dout, width: 6
  wire :dff_if_indx_3_dout, width: 6
  wire :dff_if_indx_4_dout, width: 6
  wire :dff_if_indx_5_dout, width: 6
  wire :dff_if_indx_6_dout, width: 6
  wire :dff_if_indx_7_dout, width: 6
  wire :dff_way_vld_b_dout, width: 4
  wire :dff_pmu_trap_din, width: 4
  wire :dff_pmu_trap_dout, width: 4
  wire :dff_bist_in_din, width: 8
  wire :dff_bist_in_dout, width: 8
  wire :dff_bist_fail_din, width: 2
  wire :dff_bist_fail_dout, width: 2
  wire :ldst_sz_mod_m_0_0
  wire :ldst_sz_mod_m_1_1
  wire :asi_type_m_0_0
  wire :asi_type_m_1_1
  wire :thread_w_0_0
  wire :thread_w_1_1
  wire :thread_w_2_2
  wire :thread_w_3_3
  wire :thread_w_4_4
  wire :thread_w_5_5
  wire :thread_w_6_6
  wire :thread_w_7_7
  wire :ldst_bmask_0_0
  wire :ldst_bmask_1_1
  wire :ldst_bmask_2_2
  wire :ldst_bmask_3_3
  wire :ldst_bmask_4_4
  wire :ldst_bmask_5_5
  wire :ldst_bmask_6_6
  wire :ldst_bmask_7_7
  wire :lsu_sync_0_0
  wire :lsu_sync_1_1
  wire :lsu_sync_2_2
  wire :lsu_sync_3_3
  wire :lsu_sync_4_4
  wire :lsu_sync_5_5
  wire :lsu_sync_6_6
  wire :lsu_sync_7_7
  wire :lsu_complete_0_0
  wire :lsu_complete_1_1
  wire :lsu_complete_2_2
  wire :lsu_complete_3_3
  wire :lsu_complete_4_4
  wire :lsu_complete_5_5
  wire :lsu_complete_6_6
  wire :lsu_complete_7_7
  wire :dcc_alt_rsel_way_m_0_0
  wire :dcc_alt_rsel_way_m_1_1
  wire :dcc_alt_rsel_way_m_2_2
  wire :dcc_alt_rsel_way_m_3_3
  wire :fill_bit_wen_e_0_0
  wire :fill_bit_wen_e_1_1
  wire :fill_bit_wen_e_2_2
  wire :fill_bit_wen_e_3_3
  wire :fill_bit_wen_e_4_4
  wire :fill_bit_wen_e_5_5
  wire :fill_bit_wen_e_6_6
  wire :fill_bit_wen_e_7_7
  wire :fill_bit_wen_e_8_8
  wire :fill_bit_wen_e_9_9
  wire :fill_bit_wen_e_10_10
  wire :fill_bit_wen_e_11_11
  wire :fill_bit_wen_e_12_12
  wire :fill_bit_wen_e_13_13
  wire :fill_bit_wen_e_14_14
  wire :fill_bit_wen_e_15_15
  wire :dcc_asi_reload_sel_0_0
  wire :dcc_asi_reload_sel_1_1
  wire :dcc_asi_reload_sel_2_2
  wire :dcc_asi_reload_sel_3_3
  wire :dcc_asi_reload_sel_4_4
  wire :dcc_asi_reload_sel_5_5
  wire :dcc_asi_reload_sel_6_6
  wire :dcc_asi_reload_sel_7_7
  wire :dcc_wr_wtchpt_0_0
  wire :dcc_wr_wtchpt_1_1
  wire :dcc_wr_wtchpt_2_2
  wire :dcc_wr_wtchpt_3_3
  wire :dcc_wr_wtchpt_4_4
  wire :dcc_wr_wtchpt_5_5
  wire :dcc_wr_wtchpt_6_6
  wire :dcc_wr_wtchpt_7_7
  wire :dcc_wr_lsu_ctl_reg_0_0
  wire :dcc_wr_lsu_ctl_reg_1_1
  wire :dcc_wr_lsu_ctl_reg_2_2
  wire :dcc_wr_lsu_ctl_reg_3_3
  wire :dcc_wr_lsu_ctl_reg_4_4
  wire :dcc_wr_lsu_ctl_reg_5_5
  wire :dcc_wr_lsu_ctl_reg_6_6
  wire :dcc_wr_lsu_ctl_reg_7_7
  wire :way_hit_enc_0_0
  wire :way_hit_enc_1_1
  wire :lru_line_sel_0_0
  wire :lru_line_sel_1_1
  wire :lru_line_sel_2_2
  wire :lru_line_sel_3_3
  wire :lru_way_0_0
  wire :lru_way_1_1
  wire :lru_way_2_2
  wire :lru_way_3_3
  wire :rway_0_0
  wire :rway_1_1
  wire :new_lru_state_b_0_0
  wire :new_lru_state_b_1_1
  wire :new_lru_state_b_2_2
  wire :new_lru_state_b_3_3
  wire :new_lru_state_b_4_4
  wire :new_lru_state_b_5_5
  wire :dcc_lru_wen_w_0_0
  wire :dcc_lru_wen_w_1_1
  wire :dcc_lru_wen_w_2_2
  wire :dcc_lru_wen_w_3_3
  wire :dcc_sync_inst_w_0_0
  wire :dcc_sync_inst_w_1_1
  wire :dcc_sync_inst_w_2_2
  wire :dcc_sync_inst_w_3_3
  wire :dcc_sync_inst_w_4_4
  wire :dcc_sync_inst_w_5_5
  wire :dcc_sync_inst_w_6_6
  wire :dcc_sync_inst_w_7_7
  wire :st_rq_type_b_0_0
  wire :st_rq_type_b_1_1
  wire :dcc_asi_rtn_vld_0_0
  wire :dcc_asi_rtn_vld_1_1
  wire :dcc_asi_rtn_vld_2_2
  wire :dcc_asi_rtn_vld_3_3
  wire :dcc_asi_rtn_vld_4_4
  wire :dcc_asi_rtn_vld_5_5
  wire :dcc_asi_rtn_vld_6_6
  wire :dcc_asi_rtn_vld_7_7
  wire :xinv_index_6_1, width: 6
  wire :xinval_bit_wen_e_0_0
  wire :xinval_bit_wen_e_1_1
  wire :xinval_bit_wen_e_2_2
  wire :xinval_bit_wen_e_3_3
  wire :xinval_bit_wen_e_4_4
  wire :xinval_bit_wen_e_5_5
  wire :xinval_bit_wen_e_6_6
  wire :xinval_bit_wen_e_7_7
  wire :xinval_bit_wen_e_8_8
  wire :xinval_bit_wen_e_9_9
  wire :xinval_bit_wen_e_10_10
  wire :xinval_bit_wen_e_11_11
  wire :xinval_bit_wen_e_12_12
  wire :xinval_bit_wen_e_13_13
  wire :xinval_bit_wen_e_14_14
  wire :xinval_bit_wen_e_15_15
  wire :dval_perr_b_0_0
  wire :dval_perr_b_1_1
  wire :dval_perr_b_2_2
  wire :dval_perr_b_3_3
  wire :dtag_perr_b_0_0
  wire :dtag_perr_b_1_1
  wire :dtag_perr_b_2_2
  wire :dtag_perr_b_3_3
  wire :data_perr_b_0_0
  wire :data_perr_b_1_1
  wire :data_perr_b_2_2
  wire :data_perr_b_3_3
  wire :dcc_perr_enc_b_0_0
  wire :dcc_perr_enc_b_1_1
  wire :way_err_0_0
  wire :way_err_1_1
  wire :way_err_2_2
  wire :way_err_enc_0_0
  wire :way_err_enc_1_1
  wire :lsu_pmu_mem_type_b_0_0
  wire :lsu_pmu_mem_type_b_1_1
  wire :lsu_pmu_mem_type_b_2_2

  instance :clkgen_pm, LsuDccCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_pm, :l2clk]
  port :dcc_pm_clken => [:clkgen_pm, :l1en]
  port :pce_ov => [:clkgen_pm, :pce_ov]
  port :stop => [:clkgen_pm, :stop]
  port :se => [:clkgen_pm, :se]
  port [:clkgen_pm, :l1clk] => :l1clk_pm1

  instance :clkgen_ifu_indx, LsuDccCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_ifu_indx, :l2clk]
  port :ifu_indx_clken => [:clkgen_ifu_indx, :l1en]
  port :pce_ov => [:clkgen_ifu_indx, :pce_ov]
  port :stop => [:clkgen_ifu_indx, :stop]
  port :se => [:clkgen_ifu_indx, :se]
  port [:clkgen_ifu_indx, :l1clk] => :l1clk_pm2

  instance :clkgen, LsuDccCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :dff_cerer, LsuDccCtlMsffCtlMacroWidth7
  port :dff_cerer_din => [:dff_cerer, :din]
  port :l1clk_pm1 => [:dff_cerer, :l1clk]
  port :dff_cerer_scanin => [:dff_cerer, :scan_in]
  port :siclk => [:dff_cerer, :siclk]
  port :soclk => [:dff_cerer, :soclk]
  port [:dff_cerer, :dout] => :dff_cerer_dout
  port [:dff_cerer, :scan_out] => :dff_cerer_scanout

  instance :dff_flush_b, LsuDccCtlMsffCtlMacroWidth3
  port :dff_flush_b_din => [:dff_flush_b, :din]
  port :l1clk_pm1 => [:dff_flush_b, :l1clk]
  port :dff_flush_b_scanin => [:dff_flush_b, :scan_in]
  port :siclk => [:dff_flush_b, :siclk]
  port :soclk => [:dff_flush_b, :soclk]
  port [:dff_flush_b, :dout] => :dff_flush_b_dout
  port [:dff_flush_b, :scan_out] => :dff_flush_b_scanout

  instance :dff_flush_w, LsuDccCtlMsffCtlMacroWidth1
  port :flush_all_b => [:dff_flush_w, :din]
  port :l1clk_pm1 => [:dff_flush_w, :l1clk]
  port :dff_flush_w_scanin => [:dff_flush_w, :scan_in]
  port :siclk => [:dff_flush_w, :siclk]
  port :soclk => [:dff_flush_w, :soclk]
  port [:dff_flush_w, :dout] => :flush_w
  port [:dff_flush_w, :scan_out] => :dff_flush_w_scanout

  instance :dff_asi_d, LsuDccCtlMsffCtlMacroWidth12
  port :dff_asi_d_din => [:dff_asi_d, :din]
  port :l1clk => [:dff_asi_d, :l1clk]
  port :dff_asi_d_scanin => [:dff_asi_d, :scan_in]
  port :siclk => [:dff_asi_d, :siclk]
  port :soclk => [:dff_asi_d, :soclk]
  port [:dff_asi_d, :dout] => :dff_asi_d_dout
  port [:dff_asi_d, :scan_out] => :dff_asi_d_scanout

  instance :dff_dec_inst1_m, LsuDccCtlMsffCtlMacroWidth13
  port :dff_dec_inst1_m_din => [:dff_dec_inst1_m, :din]
  port :l1clk_pm1 => [:dff_dec_inst1_m, :l1clk]
  port :dff_dec_inst1_m_scanin => [:dff_dec_inst1_m, :scan_in]
  port :siclk => [:dff_dec_inst1_m, :siclk]
  port :soclk => [:dff_dec_inst1_m, :soclk]
  port [:dff_dec_inst1_m, :dout] => :dff_dec_inst1_m_dout
  port [:dff_dec_inst1_m, :scan_out] => :dff_dec_inst1_m_scanout

  instance :dff_sync_inst, LsuDccCtlMsffCtlMacroWidth3
  port :dff_sync_inst_din => [:dff_sync_inst, :din]
  port :l1clk_pm1 => [:dff_sync_inst, :l1clk]
  port :dff_sync_inst_scanin => [:dff_sync_inst, :scan_in]
  port :siclk => [:dff_sync_inst, :siclk]
  port :soclk => [:dff_sync_inst, :soclk]
  port [:dff_sync_inst, :dout] => :dff_sync_inst_dout
  port [:dff_sync_inst, :scan_out] => :dff_sync_inst_scanout

  instance :dff_dec_ctl_m, LsuDccCtlMsffCtlMacroWidth8
  port :dff_dec_ctl_m_din => [:dff_dec_ctl_m, :din]
  port :l1clk_pm1 => [:dff_dec_ctl_m, :l1clk]
  port :dff_dec_ctl_m_scanin => [:dff_dec_ctl_m, :scan_in]
  port :siclk => [:dff_dec_ctl_m, :siclk]
  port :soclk => [:dff_dec_ctl_m, :soclk]
  port [:dff_dec_ctl_m, :dout] => :dff_dec_ctl_m_dout
  port [:dff_dec_ctl_m, :scan_out] => :dff_dec_ctl_m_scanout

  instance :dff_dec_inst_b, LsuDccCtlMsffCtlMacroWidth9
  port :dff_dec_inst_b_din => [:dff_dec_inst_b, :din]
  port :l1clk_pm1 => [:dff_dec_inst_b, :l1clk]
  port :dff_dec_inst_b_scanin => [:dff_dec_inst_b, :scan_in]
  port :siclk => [:dff_dec_inst_b, :siclk]
  port :soclk => [:dff_dec_inst_b, :soclk]
  port [:dff_dec_inst_b, :dout] => :dff_dec_inst_b_dout
  port [:dff_dec_inst_b, :scan_out] => :dff_dec_inst_b_scanout

  instance :dff_dec_ctl_b, LsuDccCtlMsffCtlMacroWidth7
  port :dff_dec_ctl_b_din => [:dff_dec_ctl_b, :din]
  port :l1clk_pm1 => [:dff_dec_ctl_b, :l1clk]
  port :dff_dec_ctl_b_scanin => [:dff_dec_ctl_b, :scan_in]
  port :siclk => [:dff_dec_ctl_b, :siclk]
  port :soclk => [:dff_dec_ctl_b, :soclk]
  port [:dff_dec_ctl_b, :dout] => :dff_dec_ctl_b_dout
  port [:dff_dec_ctl_b, :scan_out] => :dff_dec_ctl_b_scanout

  instance :dff_tid_e, LsuDccCtlMsffCtlMacroWidth3
  port :tid_d => [:dff_tid_e, :din]
  port :l1clk => [:dff_tid_e, :l1clk]
  port :dff_tid_e_scanin => [:dff_tid_e, :scan_in]
  port :siclk => [:dff_tid_e, :siclk]
  port :soclk => [:dff_tid_e, :soclk]
  port [:dff_tid_e, :dout] => :dff_tid_e_dout
  port [:dff_tid_e, :scan_out] => :dff_tid_e_scanout

  instance :dff_tid_m, LsuDccCtlMsffCtlMacroWidth3
  port :tid_e => [:dff_tid_m, :din]
  port :l1clk_pm1 => [:dff_tid_m, :l1clk]
  port :dff_tid_m_scanin => [:dff_tid_m, :scan_in]
  port :siclk => [:dff_tid_m, :siclk]
  port :soclk => [:dff_tid_m, :soclk]
  port [:dff_tid_m, :dout] => :dff_tid_m_dout
  port [:dff_tid_m, :scan_out] => :dff_tid_m_scanout

  instance :dff_tid_b, LsuDccCtlMsffCtlMacroWidth3
  port :tid_m => [:dff_tid_b, :din]
  port :l1clk_pm1 => [:dff_tid_b, :l1clk]
  port :dff_tid_b_scanin => [:dff_tid_b, :scan_in]
  port :siclk => [:dff_tid_b, :siclk]
  port :soclk => [:dff_tid_b, :soclk]
  port [:dff_tid_b, :dout] => :dff_tid_b_dout
  port [:dff_tid_b, :scan_out] => :dff_tid_b_scanout

  instance :dff_tid_w, LsuDccCtlMsffCtlMacroWidth3
  port :tid_b => [:dff_tid_w, :din]
  port :l1clk_pm1 => [:dff_tid_w, :l1clk]
  port :dff_tid_w_scanin => [:dff_tid_w, :scan_in]
  port :siclk => [:dff_tid_w, :siclk]
  port :soclk => [:dff_tid_w, :soclk]
  port [:dff_tid_w, :dout] => :dff_tid_w_dout
  port [:dff_tid_w, :scan_out] => :dff_tid_w_scanout

  instance :dff_altspace_m, LsuDccCtlMsffCtlMacroWidth1
  port :altspace_ldst_e => [:dff_altspace_m, :din]
  port :l1clk_pm1 => [:dff_altspace_m, :l1clk]
  port :dff_altspace_m_scanin => [:dff_altspace_m, :scan_in]
  port :siclk => [:dff_altspace_m, :siclk]
  port :soclk => [:dff_altspace_m, :soclk]
  port [:dff_altspace_m, :dout] => :altspace_ldst_m
  port [:dff_altspace_m, :scan_out] => :dff_altspace_m_scanout

  instance :dff_altspace_b, LsuDccCtlMsffCtlMacroWidth1
  port :altspace_ldst_m => [:dff_altspace_b, :din]
  port :l1clk_pm1 => [:dff_altspace_b, :l1clk]
  port :dff_altspace_b_scanin => [:dff_altspace_b, :scan_in]
  port :siclk => [:dff_altspace_b, :siclk]
  port :soclk => [:dff_altspace_b, :soclk]
  port [:dff_altspace_b, :dout] => :altspace_ldst_b
  port [:dff_altspace_b, :scan_out] => :dff_altspace_b_scanout

  instance :dff_fpld_b, LsuDccCtlMsffCtlMacroWidth1
  port :fpld_inst_m => [:dff_fpld_b, :din]
  port :l1clk_pm1 => [:dff_fpld_b, :l1clk]
  port :dff_fpld_b_scanin => [:dff_fpld_b, :scan_in]
  port :siclk => [:dff_fpld_b, :siclk]
  port :soclk => [:dff_fpld_b, :soclk]
  port [:dff_fpld_b, :dout] => :fpld_inst_b
  port [:dff_fpld_b, :scan_out] => :dff_fpld_b_scanout

  instance :dff_oddrd, LsuDccCtlMsffCtlMacroWidth1
  port :cic_oddrd_e => [:dff_oddrd, :din]
  port :l1clk => [:dff_oddrd, :l1clk]
  port :dff_oddrd_scanin => [:dff_oddrd, :scan_in]
  port :siclk => [:dff_oddrd, :siclk]
  port :soclk => [:dff_oddrd, :soclk]
  port [:dff_oddrd, :dout] => :oddrd_m
  port [:dff_oddrd, :scan_out] => :dff_oddrd_scanout

  instance :dff_rs2_m, LsuDccCtlMsffCtlMacroWidth8
  port :exu_lsu_rs2_e => [:dff_rs2_m, :din]
  port :l1clk_pm1 => [:dff_rs2_m, :l1clk]
  port :dff_rs2_m_scanin => [:dff_rs2_m, :scan_in]
  port :siclk => [:dff_rs2_m, :siclk]
  port :soclk => [:dff_rs2_m, :soclk]
  port [:dff_rs2_m, :dout] => :dff_rs2_m_dout
  port [:dff_rs2_m, :scan_out] => :dff_rs2_m_scanout

  instance :dff_sba_par, LsuDccCtlMsffCtlMacroWidth1
  port :st_bmask_parity_m => [:dff_sba_par, :din]
  port :l1clk => [:dff_sba_par, :l1clk]
  port :dff_sba_par_scanin => [:dff_sba_par, :scan_in]
  port :siclk => [:dff_sba_par, :siclk]
  port :soclk => [:dff_sba_par, :soclk]
  port [:dff_sba_par, :dout] => :dcc_bmask_parity_b
  port [:dff_sba_par, :scan_out] => :dff_sba_par_scanout

  instance :dff_early_ld, LsuDccCtlMsffCtlMacroWidth1
  port :early_ld_m => [:dff_early_ld, :din]
  port :l1clk_pm1 => [:dff_early_ld, :l1clk]
  port :dff_early_ld_scanin => [:dff_early_ld, :scan_in]
  port :siclk => [:dff_early_ld, :siclk]
  port :soclk => [:dff_early_ld, :soclk]
  port [:dff_early_ld, :dout] => :dcc_early_ld_b
  port [:dff_early_ld, :scan_out] => :dff_early_ld_scanout

  instance :dff_sync_pipe, LsuDccCtlMsffCtlMacroWidth1
  port :sync_pipe => [:dff_sync_pipe, :din]
  port :l1clk_pm1 => [:dff_sync_pipe, :l1clk]
  port :dff_sync_pipe_scanin => [:dff_sync_pipe, :scan_in]
  port :siclk => [:dff_sync_pipe, :siclk]
  port :soclk => [:dff_sync_pipe, :soclk]
  port [:dff_sync_pipe, :dout] => :dcc_sync_pipe_w
  port [:dff_sync_pipe, :scan_out] => :dff_sync_pipe_scanout

  instance :dff_sync_st, LsuDccCtlMsffCtlMacroWidth8
  port :sync_st_in => [:dff_sync_st, :din]
  port :l1clk => [:dff_sync_st, :l1clk]
  port :dff_sync_st_scanin => [:dff_sync_st, :scan_in]
  port :siclk => [:dff_sync_st, :siclk]
  port :soclk => [:dff_sync_st, :soclk]
  port [:dff_sync_st, :dout] => :dff_sync_st_dout
  port [:dff_sync_st, :scan_out] => :dff_sync_st_scanout

  instance :dc_enable, LsuDccCtlMsffCtlMacroWidth5
  port :dc_enable_din => [:dc_enable, :din]
  port :l1clk_pm1 => [:dc_enable, :l1clk]
  port :dc_enable_scanin => [:dc_enable, :scan_in]
  port :siclk => [:dc_enable, :siclk]
  port :soclk => [:dc_enable, :soclk]
  port [:dc_enable, :dout] => :dc_enable_dout
  port [:dc_enable, :scan_out] => :dc_enable_scanout

  instance :dff_l2fill_m, LsuDccCtlMsffCtlMacroWidth1
  port :l2fill_vld_e => [:dff_l2fill_m, :din]
  port :l1clk => [:dff_l2fill_m, :l1clk]
  port :dff_l2fill_m_scanin => [:dff_l2fill_m, :scan_in]
  port :siclk => [:dff_l2fill_m, :siclk]
  port :soclk => [:dff_l2fill_m, :soclk]
  port [:dff_l2fill_m, :dout] => :l2fill_vld_m
  port [:dff_l2fill_m, :scan_out] => :dff_l2fill_m_scanout

  instance :dff_l2fill_b, LsuDccCtlMsffCtlMacroWidth4
  port :dff_l2fill_b_din => [:dff_l2fill_b, :din]
  port :l1clk => [:dff_l2fill_b, :l1clk]
  port :dff_l2fill_b_scanin => [:dff_l2fill_b, :scan_in]
  port :siclk => [:dff_l2fill_b, :siclk]
  port :soclk => [:dff_l2fill_b, :soclk]
  port [:dff_l2fill_b, :dout] => :dff_l2fill_b_dout
  port [:dff_l2fill_b, :scan_out] => :dff_l2fill_b_scanout

  instance :dff_ld_tid_b, LsuDccCtlMsffCtlMacroWidth3
  port :ld_tid_m => [:dff_ld_tid_b, :din]
  port :l1clk => [:dff_ld_tid_b, :l1clk]
  port :dff_ld_tid_b_scanin => [:dff_ld_tid_b, :scan_in]
  port :siclk => [:dff_ld_tid_b, :siclk]
  port :soclk => [:dff_ld_tid_b, :soclk]
  port [:dff_ld_tid_b, :dout] => :dff_ld_tid_b_dout
  port [:dff_ld_tid_b, :scan_out] => :dff_ld_tid_b_scanout

  instance :dff_fp32_b, LsuDccCtlMsffCtlMacroWidth8
  port :dff_fp32_b_din => [:dff_fp32_b, :din]
  port :l1clk => [:dff_fp32_b, :l1clk]
  port :dff_fp32_b_scanin => [:dff_fp32_b, :scan_in]
  port :siclk => [:dff_fp32_b, :siclk]
  port :soclk => [:dff_fp32_b, :soclk]
  port [:dff_fp32_b, :dout] => :dff_fp32_b_dout
  port [:dff_fp32_b, :scan_out] => :dff_fp32_b_scanout

  instance :dff_ld_vld_w, LsuDccCtlMsffCtlMacroWidth2
  port :dff_ld_vld_w_din => [:dff_ld_vld_w, :din]
  port :l1clk => [:dff_ld_vld_w, :l1clk]
  port :dff_ld_vld_w_scanin => [:dff_ld_vld_w, :scan_in]
  port :siclk => [:dff_ld_vld_w, :siclk]
  port :soclk => [:dff_ld_vld_w, :soclk]
  port [:dff_ld_vld_w, :dout] => :dff_ld_vld_w_dout
  port [:dff_ld_vld_w, :scan_out] => :dff_ld_vld_w_scanout

  instance :dff_le_bits, LsuDccCtlMsffCtlMacroWidth3
  port :dff_le_bits_din => [:dff_le_bits, :din]
  port :l1clk => [:dff_le_bits, :l1clk]
  port :dff_le_bits_scanin => [:dff_le_bits, :scan_in]
  port :siclk => [:dff_le_bits, :siclk]
  port :soclk => [:dff_le_bits, :soclk]
  port [:dff_le_bits, :dout] => :dff_le_bits_dout
  port [:dff_le_bits, :scan_out] => :dff_le_bits_scanout

  instance :adc, LsuAdcCtl
  port :dcc_asi_e => [:adc, :asi_e]
  port :dcc_asi_m => [:adc, :asi_m]
  port :adc_lsu_va_m => [:adc, :lsu_va_m]
  port :dec_sr_inst_e => [:adc, :sr_inst_e]
  port :dec_pr_inst_e => [:adc, :pr_inst_e]
  port :dec_hpr_inst_e => [:adc, :hpr_inst_e]
  port :sr_inst_m => [:adc, :sr_inst_m]
  port :pr_inst_m => [:adc, :pr_inst_m]
  port :hpr_inst_m => [:adc, :hpr_inst_m]
  port :altspace_e => [:adc, :altspace_ldst_e]
  port :altspace_ldst_m => [:adc, :altspace_ldst_m]
  port :ld_inst_vld_m => [:adc, :ld_inst_vld_m]
  port [:adc, :legal_asi_va_m] => :legal_asi_va_m
  port [:adc, :asi_legal_e] => :asi_legal_e_unqual
  port [:adc, :asr_legal_m] => :asr_legal_m
  port [:adc, :asi_sync_m] => :asi_sync_m
  port [:adc, :asi_internal_e] => :asi_internal_e
  port [:adc, :asi_rngf_m] => :asi_rngf_m
  port [:adc, :asi_indet_m] => :asi_indet_m
  port [:adc, :lendian_asi_m] => :lendian_asi_m
  port [:adc, :asi_sz_byte_m] => :asi_sz_byte_m
  port [:adc, :asi_sz_hw_m] => :asi_sz_hw_m
  port [:adc, :pst_asi_m] => :pst_asi_m
  port [:adc, :asi_pst8_m] => :asi_pst8_m
  port [:adc, :asi_pst16_m] => :asi_pst16_m
  port [:adc, :asi_pst32_m] => :asi_pst32_m
  port [:adc, :asi_read_only_m] => :asi_read_only_m
  port [:adc, :asi_write_only_m] => :asi_write_only_m
  port [:adc, :quad_asi_m] => :quad_asi_m
  port [:adc, :binit_quad_asi_m] => :binit_quad_asi_m
  port [:adc, :primary_asi_e] => :primary_asi_e
  port [:adc, :secondary_asi_e] => :secondary_asi_e
  port [:adc, :real_asi_e] => :real_asi_e
  port [:adc, :as_if_user_asi_e] => :as_if_user_asi_e
  port [:adc, :as_if_priv_asi_e] => :as_if_priv_asi_e
  port [:adc, :atomic_asi_m] => :atomic_asi_m
  port [:adc, :blk_asi_e] => :blk_asi_e
  port [:adc, :nofault_asi_m] => :nofault_asi_m
  port [:adc, :asi_iomap_m] => :asi_iomap_m
  port [:adc, :asi_no_va_check_m] => :asi_no_va_check_m

  instance :dff_tl_gt_0, LsuDccCtlMsffCtlMacroWidth10
  port :dff_tl_gt_0_din => [:dff_tl_gt_0, :din]
  port :l1clk => [:dff_tl_gt_0, :l1clk]
  port :dff_tl_gt_0_scanin => [:dff_tl_gt_0, :scan_in]
  port :siclk => [:dff_tl_gt_0, :siclk]
  port :soclk => [:dff_tl_gt_0, :soclk]
  port [:dff_tl_gt_0, :dout] => :dff_tl_gt_0_dout
  port [:dff_tl_gt_0, :scan_out] => :dff_tl_gt_0_scanout

  instance :dff_tlc, LsuDccCtlMsffCtlMacroWidth5
  port :dff_tlc_din => [:dff_tlc, :din]
  port :l1clk => [:dff_tlc, :l1clk]
  port :dff_tlc_scanin => [:dff_tlc, :scan_in]
  port :siclk => [:dff_tlc, :siclk]
  port :soclk => [:dff_tlc, :soclk]
  port [:dff_tlc, :dout] => :dff_tlc_dout
  port [:dff_tlc, :scan_out] => :dff_tlc_scanout

  instance :dff_ct, LsuDccCtlMsffCtlMacroWidth4
  port :dff_ct_din => [:dff_ct, :din]
  port :l1clk_pm1 => [:dff_ct, :l1clk]
  port :dff_ct_scanin => [:dff_ct, :scan_in]
  port :siclk => [:dff_ct, :siclk]
  port :soclk => [:dff_ct, :soclk]
  port [:dff_ct, :dout] => :dff_ct_dout
  port [:dff_ct, :scan_out] => :dff_ct_scanout

  instance :dff_asi_m, LsuDccCtlMsffCtlMacroWidth12
  port :dff_asi_m_din => [:dff_asi_m, :din]
  port :l1clk_pm1 => [:dff_asi_m, :l1clk]
  port :dff_asi_m_scanin => [:dff_asi_m, :scan_in]
  port :siclk => [:dff_asi_m, :siclk]
  port :soclk => [:dff_asi_m, :soclk]
  port [:dff_asi_m, :dout] => :dff_asi_m_dout
  port [:dff_asi_m, :scan_out] => :dff_asi_m_scanout

  instance :dff_asi_b, LsuDccCtlMsffCtlMacroWidth24
  port :dff_asi_b_din => [:dff_asi_b, :din]
  port :l1clk_pm1 => [:dff_asi_b, :l1clk]
  port :dff_asi_b_scanin => [:dff_asi_b, :scan_in]
  port :siclk => [:dff_asi_b, :siclk]
  port :soclk => [:dff_asi_b, :soclk]
  port [:dff_asi_b, :dout] => :dff_asi_b_dout
  port [:dff_asi_b, :scan_out] => :dff_asi_b_scanout

  instance :dff_int_asi_m, LsuDccCtlMsffCtlMacroWidth3
  port :dff_int_asi_m_din => [:dff_int_asi_m, :din]
  port :l1clk_pm1 => [:dff_int_asi_m, :l1clk]
  port :dff_int_asi_m_scanin => [:dff_int_asi_m, :scan_in]
  port :siclk => [:dff_int_asi_m, :siclk]
  port :soclk => [:dff_int_asi_m, :soclk]
  port [:dff_int_asi_m, :dout] => :dff_int_asi_m_dout
  port [:dff_int_asi_m, :scan_out] => :dff_int_asi_m_scanout

  instance :dff_int_asi_b, LsuDccCtlMsffCtlMacroWidth10
  port :dff_int_asi_b_din => [:dff_int_asi_b, :din]
  port :l1clk_pm1 => [:dff_int_asi_b, :l1clk]
  port :dff_int_asi_b_scanin => [:dff_int_asi_b, :scan_in]
  port :siclk => [:dff_int_asi_b, :siclk]
  port :soclk => [:dff_int_asi_b, :soclk]
  port [:dff_int_asi_b, :dout] => :dff_int_asi_b_dout
  port [:dff_int_asi_b, :scan_out] => :dff_int_asi_b_scanout

  instance :dff_int_asi_w, LsuDccCtlMsffCtlMacroWidth4
  port :dff_int_asi_w_din => [:dff_int_asi_w, :din]
  port :l1clk_pm1 => [:dff_int_asi_w, :l1clk]
  port :dff_int_asi_w_scanin => [:dff_int_asi_w, :scan_in]
  port :siclk => [:dff_int_asi_w, :siclk]
  port :soclk => [:dff_int_asi_w, :soclk]
  port [:dff_int_asi_w, :dout] => :dff_int_asi_w_dout
  port [:dff_int_asi_w, :scan_out] => :dff_int_asi_w_scanout

  instance :dff_wr_state_w, LsuDccCtlMsffCtlMacroWidth8
  port :dff_wr_state_w_din => [:dff_wr_state_w, :din]
  port :l1clk_pm1 => [:dff_wr_state_w, :l1clk]
  port :dff_wr_state_w_scanin => [:dff_wr_state_w, :scan_in]
  port :siclk => [:dff_wr_state_w, :siclk]
  port :soclk => [:dff_wr_state_w, :soclk]
  port [:dff_wr_state_w, :dout] => :dff_wr_state_w_dout
  port [:dff_wr_state_w, :scan_out] => :dff_wr_state_w_scanout

  instance :dff_tlu_asi, LsuDccCtlMsffCtlMacroWidth6
  port :dff_tlu_asi_din => [:dff_tlu_asi, :din]
  port :l1clk => [:dff_tlu_asi, :l1clk]
  port :dff_tlu_asi_scanin => [:dff_tlu_asi, :scan_in]
  port :siclk => [:dff_tlu_asi, :siclk]
  port :soclk => [:dff_tlu_asi, :soclk]
  port [:dff_tlu_asi, :dout] => :dff_tlu_asi_dout
  port [:dff_tlu_asi, :scan_out] => :dff_tlu_asi_scanout

  instance :dff_stb_w3, LsuDccCtlMsffCtlMacroWidth13
  port :dff_stb_w3_din => [:dff_stb_w3, :din]
  port :l1clk => [:dff_stb_w3, :l1clk]
  port :dff_stb_w3_scanin => [:dff_stb_w3, :scan_in]
  port :siclk => [:dff_stb_w3, :siclk]
  port :soclk => [:dff_stb_w3, :soclk]
  port [:dff_stb_w3, :dout] => :dff_stb_w3_dout
  port [:dff_stb_w3, :scan_out] => :dff_stb_w3_scanout

  instance :dff_diag_reg, LsuDccCtlMsffCtlMacroWidth2
  port :diag_reg_in => [:dff_diag_reg, :din]
  port :l1clk_pm1 => [:dff_diag_reg, :l1clk]
  port :dff_diag_reg_scanin => [:dff_diag_reg, :scan_in]
  port :siclk => [:dff_diag_reg, :siclk]
  port :soclk => [:dff_diag_reg, :soclk]
  port [:dff_diag_reg, :dout] => :dff_diag_reg_dout
  port [:dff_diag_reg, :scan_out] => :dff_diag_reg_scanout

  instance :dff_lru_data_b, LsuDccCtlMsffCtlMacroWidth6
  port :lru_state_in_m => [:dff_lru_data_b, :din]
  port :l1clk_pm1 => [:dff_lru_data_b, :l1clk]
  port :dff_lru_data_b_scanin => [:dff_lru_data_b, :scan_in]
  port :siclk => [:dff_lru_data_b, :siclk]
  port :soclk => [:dff_lru_data_b, :soclk]
  port [:dff_lru_data_b, :dout] => :dff_lru_data_b_dout
  port [:dff_lru_data_b, :scan_out] => :dff_lru_data_b_scanout

  instance :dff_new_lru_w, LsuDccCtlMsffCtlMacroWidth13
  port :dff_new_lru_w_din => [:dff_new_lru_w, :din]
  port :l1clk_pm1 => [:dff_new_lru_w, :l1clk]
  port :dff_new_lru_w_scanin => [:dff_new_lru_w, :scan_in]
  port :siclk => [:dff_new_lru_w, :siclk]
  port :soclk => [:dff_new_lru_w, :soclk]
  port [:dff_new_lru_w, :dout] => :dff_new_lru_w_dout
  port [:dff_new_lru_w, :scan_out] => :dff_new_lru_w_scanout

  instance :dff_new_lru_w2, LsuDccCtlMsffCtlMacroWidth7
  port :dff_new_lru_w2_din => [:dff_new_lru_w2, :din]
  port :l1clk => [:dff_new_lru_w2, :l1clk]
  port :dff_new_lru_w2_scanin => [:dff_new_lru_w2, :scan_in]
  port :siclk => [:dff_new_lru_w2, :siclk]
  port :soclk => [:dff_new_lru_w2, :soclk]
  port [:dff_new_lru_w2, :dout] => :dff_new_lru_w2_dout
  port [:dff_new_lru_w2, :scan_out] => :dff_new_lru_w2_scanout

  instance :dff_update_lru, LsuDccCtlMsffCtlMacroWidth20
  port :dff_update_lru_din => [:dff_update_lru, :din]
  port :l1clk_pm1 => [:dff_update_lru, :l1clk]
  port :dff_update_lru_scanin => [:dff_update_lru, :scan_in]
  port :siclk => [:dff_update_lru, :siclk]
  port :soclk => [:dff_update_lru, :soclk]
  port [:dff_update_lru, :dout] => :dff_update_lru_dout
  port [:dff_update_lru, :scan_out] => :dff_update_lru_scanout

  instance :dff_sync_inst_w, LsuDccCtlMsffCtlMacroWidth1
  port :sync_inst_b => [:dff_sync_inst_w, :din]
  port :l1clk_pm1 => [:dff_sync_inst_w, :l1clk]
  port :dff_sync_inst_w_scanin => [:dff_sync_inst_w, :scan_in]
  port :siclk => [:dff_sync_inst_w, :siclk]
  port :soclk => [:dff_sync_inst_w, :soclk]
  port [:dff_sync_inst_w, :dout] => :sync_inst_w
  port [:dff_sync_inst_w, :scan_out] => :dff_sync_inst_w_scanout

  instance :dff_st_type_w, LsuDccCtlMsffCtlMacroWidth3
  port :dff_st_type_w_din => [:dff_st_type_w, :din]
  port :l1clk_pm1 => [:dff_st_type_w, :l1clk]
  port :dff_st_type_w_scanin => [:dff_st_type_w, :scan_in]
  port :siclk => [:dff_st_type_w, :siclk]
  port :soclk => [:dff_st_type_w, :soclk]
  port [:dff_st_type_w, :dout] => :dff_st_type_w_dout
  port [:dff_st_type_w, :scan_out] => :dff_st_type_w_scanout

  instance :dff_priv_state_e, LsuDccCtlMsffCtlMacroWidth2
  port :dff_priv_state_e_din => [:dff_priv_state_e, :din]
  port :l1clk => [:dff_priv_state_e, :l1clk]
  port :dff_priv_state_e_scanin => [:dff_priv_state_e, :scan_in]
  port :siclk => [:dff_priv_state_e, :siclk]
  port :soclk => [:dff_priv_state_e, :soclk]
  port [:dff_priv_state_e, :dout] => :dff_priv_state_e_dout
  port [:dff_priv_state_e, :scan_out] => :dff_priv_state_e_scanout

  instance :dff_priv_state_m, LsuDccCtlMsffCtlMacroWidth2
  port :dff_priv_state_m_din => [:dff_priv_state_m, :din]
  port :l1clk_pm1 => [:dff_priv_state_m, :l1clk]
  port :dff_priv_state_m_scanin => [:dff_priv_state_m, :scan_in]
  port :siclk => [:dff_priv_state_m, :siclk]
  port :soclk => [:dff_priv_state_m, :soclk]
  port [:dff_priv_state_m, :dout] => :dff_priv_state_m_dout
  port [:dff_priv_state_m, :scan_out] => :dff_priv_state_m_scanout

  instance :dff_priv_state_b, LsuDccCtlMsffCtlMacroWidth2
  port :dff_priv_state_b_din => [:dff_priv_state_b, :din]
  port :l1clk => [:dff_priv_state_b, :l1clk]
  port :dff_priv_state_b_scanin => [:dff_priv_state_b, :scan_in]
  port :siclk => [:dff_priv_state_b, :siclk]
  port :soclk => [:dff_priv_state_b, :soclk]
  port [:dff_priv_state_b, :dout] => :dff_priv_state_b_dout
  port [:dff_priv_state_b, :scan_out] => :dff_priv_state_b_scanout

  instance :dff_usr_pg_access_b, LsuDccCtlMsffCtlMacroWidth1
  port :user_page_access_m => [:dff_usr_pg_access_b, :din]
  port :l1clk_pm1 => [:dff_usr_pg_access_b, :l1clk]
  port :dff_usr_pg_access_b_scanin => [:dff_usr_pg_access_b, :scan_in]
  port :siclk => [:dff_usr_pg_access_b, :siclk]
  port :soclk => [:dff_usr_pg_access_b, :soclk]
  port [:dff_usr_pg_access_b, :dout] => :user_page_access_b
  port [:dff_usr_pg_access_b, :scan_out] => :dff_usr_pg_access_b_scanout

  instance :dff_excp_b, LsuDccCtlMsffCtlMacroWidth5
  port :dff_excp_b_din => [:dff_excp_b, :din]
  port :l1clk_pm1 => [:dff_excp_b, :l1clk]
  port :dff_excp_b_scanin => [:dff_excp_b, :scan_in]
  port :siclk => [:dff_excp_b, :siclk]
  port :soclk => [:dff_excp_b, :soclk]
  port [:dff_excp_b, :dout] => :dff_excp_b_dout
  port [:dff_excp_b, :scan_out] => :dff_excp_b_scanout

  instance :dff_wpt, LsuDccCtlMsffCtlMacroWidth2
  port :dff_wpt_din => [:dff_wpt, :din]
  port :l1clk_pm1 => [:dff_wpt, :l1clk]
  port :dff_wpt_scanin => [:dff_wpt, :scan_in]
  port :siclk => [:dff_wpt, :siclk]
  port :soclk => [:dff_wpt, :soclk]
  port [:dff_wpt, :dout] => :dff_wpt_dout
  port [:dff_wpt, :scan_out] => :dff_wpt_scanout

  instance :dff_asi_g, LsuDccCtlMsffCtlMacroWidth6
  port :dff_asi_g_din => [:dff_asi_g, :din]
  port :l1clk => [:dff_asi_g, :l1clk]
  port :dff_asi_g_scanin => [:dff_asi_g, :scan_in]
  port :siclk => [:dff_asi_g, :siclk]
  port :soclk => [:dff_asi_g, :soclk]
  port [:dff_asi_g, :dout] => :dff_asi_g_dout
  port [:dff_asi_g, :scan_out] => :dff_asi_g_scanout

  instance :dff_except, LsuDccCtlMsffCtlMacroWidth5
  port :dff_except_din => [:dff_except, :din]
  port :l1clk_pm1 => [:dff_except, :l1clk]
  port :dff_except_scanin => [:dff_except, :scan_in]
  port :siclk => [:dff_except, :siclk]
  port :soclk => [:dff_except, :soclk]
  port [:dff_except, :dout] => :dff_except_dout
  port [:dff_except, :scan_out] => :dff_except_scanout

  instance :dff_fgu_excp_w, LsuDccCtlMsffCtlMacroWidth1
  port :dff_fgu_excp_w_din => [:dff_fgu_excp_w, :din]
  port :l1clk_pm1 => [:dff_fgu_excp_w, :l1clk]
  port :dff_fgu_excp_w_scanin => [:dff_fgu_excp_w, :scan_in]
  port :siclk => [:dff_fgu_excp_w, :siclk]
  port :soclk => [:dff_fgu_excp_w, :soclk]
  port [:dff_fgu_excp_w, :dout] => :lsu_fgu_exception_w
  port [:dff_fgu_excp_w, :scan_out] => :dff_fgu_excp_w_scanout

  instance :dff_if_indx_0, LsuDccCtlMsffCtlMacroWidth6
  port :if_indx_0_in => [:dff_if_indx_0, :din]
  port :l1clk_pm2 => [:dff_if_indx_0, :l1clk]
  port :dff_if_indx_0_scanin => [:dff_if_indx_0, :scan_in]
  port :siclk => [:dff_if_indx_0, :siclk]
  port :soclk => [:dff_if_indx_0, :soclk]
  port [:dff_if_indx_0, :dout] => :dff_if_indx_0_dout
  port [:dff_if_indx_0, :scan_out] => :dff_if_indx_0_scanout

  instance :dff_if_indx_1, LsuDccCtlMsffCtlMacroWidth6
  port :if_indx_1_in => [:dff_if_indx_1, :din]
  port :l1clk_pm2 => [:dff_if_indx_1, :l1clk]
  port :dff_if_indx_1_scanin => [:dff_if_indx_1, :scan_in]
  port :siclk => [:dff_if_indx_1, :siclk]
  port :soclk => [:dff_if_indx_1, :soclk]
  port [:dff_if_indx_1, :dout] => :dff_if_indx_1_dout
  port [:dff_if_indx_1, :scan_out] => :dff_if_indx_1_scanout

  instance :dff_if_indx_2, LsuDccCtlMsffCtlMacroWidth6
  port :if_indx_2_in => [:dff_if_indx_2, :din]
  port :l1clk_pm2 => [:dff_if_indx_2, :l1clk]
  port :dff_if_indx_2_scanin => [:dff_if_indx_2, :scan_in]
  port :siclk => [:dff_if_indx_2, :siclk]
  port :soclk => [:dff_if_indx_2, :soclk]
  port [:dff_if_indx_2, :dout] => :dff_if_indx_2_dout
  port [:dff_if_indx_2, :scan_out] => :dff_if_indx_2_scanout

  instance :dff_if_indx_3, LsuDccCtlMsffCtlMacroWidth6
  port :if_indx_3_in => [:dff_if_indx_3, :din]
  port :l1clk_pm2 => [:dff_if_indx_3, :l1clk]
  port :dff_if_indx_3_scanin => [:dff_if_indx_3, :scan_in]
  port :siclk => [:dff_if_indx_3, :siclk]
  port :soclk => [:dff_if_indx_3, :soclk]
  port [:dff_if_indx_3, :dout] => :dff_if_indx_3_dout
  port [:dff_if_indx_3, :scan_out] => :dff_if_indx_3_scanout

  instance :dff_if_indx_4, LsuDccCtlMsffCtlMacroWidth6
  port :if_indx_4_in => [:dff_if_indx_4, :din]
  port :l1clk_pm2 => [:dff_if_indx_4, :l1clk]
  port :dff_if_indx_4_scanin => [:dff_if_indx_4, :scan_in]
  port :siclk => [:dff_if_indx_4, :siclk]
  port :soclk => [:dff_if_indx_4, :soclk]
  port [:dff_if_indx_4, :dout] => :dff_if_indx_4_dout
  port [:dff_if_indx_4, :scan_out] => :dff_if_indx_4_scanout

  instance :dff_if_indx_5, LsuDccCtlMsffCtlMacroWidth6
  port :if_indx_5_in => [:dff_if_indx_5, :din]
  port :l1clk_pm2 => [:dff_if_indx_5, :l1clk]
  port :dff_if_indx_5_scanin => [:dff_if_indx_5, :scan_in]
  port :siclk => [:dff_if_indx_5, :siclk]
  port :soclk => [:dff_if_indx_5, :soclk]
  port [:dff_if_indx_5, :dout] => :dff_if_indx_5_dout
  port [:dff_if_indx_5, :scan_out] => :dff_if_indx_5_scanout

  instance :dff_if_indx_6, LsuDccCtlMsffCtlMacroWidth6
  port :if_indx_6_in => [:dff_if_indx_6, :din]
  port :l1clk_pm2 => [:dff_if_indx_6, :l1clk]
  port :dff_if_indx_6_scanin => [:dff_if_indx_6, :scan_in]
  port :siclk => [:dff_if_indx_6, :siclk]
  port :soclk => [:dff_if_indx_6, :soclk]
  port [:dff_if_indx_6, :dout] => :dff_if_indx_6_dout
  port [:dff_if_indx_6, :scan_out] => :dff_if_indx_6_scanout

  instance :dff_if_indx_7, LsuDccCtlMsffCtlMacroWidth6
  port :if_indx_7_in => [:dff_if_indx_7, :din]
  port :l1clk_pm2 => [:dff_if_indx_7, :l1clk]
  port :dff_if_indx_7_scanin => [:dff_if_indx_7, :scan_in]
  port :siclk => [:dff_if_indx_7, :siclk]
  port :soclk => [:dff_if_indx_7, :soclk]
  port [:dff_if_indx_7, :dout] => :dff_if_indx_7_dout
  port [:dff_if_indx_7, :scan_out] => :dff_if_indx_7_scanout

  instance :dff_way_vld_b, LsuDccCtlMsffCtlMacroWidth4
  port :tgc_cache_way_vld_m => [:dff_way_vld_b, :din]
  port :l1clk_pm1 => [:dff_way_vld_b, :l1clk]
  port :dff_way_vld_b_scanin => [:dff_way_vld_b, :scan_in]
  port :siclk => [:dff_way_vld_b, :siclk]
  port :soclk => [:dff_way_vld_b, :soclk]
  port [:dff_way_vld_b, :dout] => :dff_way_vld_b_dout
  port [:dff_way_vld_b, :scan_out] => :dff_way_vld_b_scanout

  instance :dff_l2miss, LsuDccCtlMsffCtlMacroWidth1
  port :l2miss_no_atomic_e => [:dff_l2miss, :din]
  port :l1clk => [:dff_l2miss, :l1clk]
  port :dff_l2miss_scanin => [:dff_l2miss, :scan_in]
  port :siclk => [:dff_l2miss, :siclk]
  port :soclk => [:dff_l2miss, :soclk]
  port [:dff_l2miss, :dout] => :l2miss_no_atomic_m
  port [:dff_l2miss, :scan_out] => :dff_l2miss_scanout

  instance :dff_pmu_trap, LsuDccCtlMsffCtlMacroWidth4
  port :dff_pmu_trap_din => [:dff_pmu_trap, :din]
  port :l1clk => [:dff_pmu_trap, :l1clk]
  port :dff_pmu_trap_scanin => [:dff_pmu_trap, :scan_in]
  port :siclk => [:dff_pmu_trap, :siclk]
  port :soclk => [:dff_pmu_trap, :soclk]
  port [:dff_pmu_trap, :dout] => :dff_pmu_trap_dout
  port [:dff_pmu_trap, :scan_out] => :dff_pmu_trap_scanout

  instance :dff_pwr_mgmt, LsuDccCtlMsffCtlMacroWidth1
  port :dcc_sbd_e_clken => [:dff_pwr_mgmt, :din]
  port :l1clk => [:dff_pwr_mgmt, :l1clk]
  port :dff_pwr_mgmt_scanin => [:dff_pwr_mgmt, :scan_in]
  port :siclk => [:dff_pwr_mgmt, :siclk]
  port :soclk => [:dff_pwr_mgmt, :soclk]
  port [:dff_pwr_mgmt, :dout] => :sbd_m_clken
  port [:dff_pwr_mgmt, :scan_out] => :dff_pwr_mgmt_scanout

  instance :dff_bist_run, LsuDccCtlMsffCtlMacroWidth1
  port :mbi_run => [:dff_bist_run, :din]
  port :l1clk => [:dff_bist_run, :l1clk]
  port :dff_bist_run_scanin => [:dff_bist_run, :scan_in]
  port :siclk => [:dff_bist_run, :siclk]
  port :soclk => [:dff_bist_run, :soclk]
  port [:dff_bist_run, :dout] => :mbi_run_local
  port [:dff_bist_run, :scan_out] => :dff_bist_run_scanout

  instance :dff_bist_in, LsuDccCtlMsffCtlMacroWidth8
  port :dff_bist_in_din => [:dff_bist_in, :din]
  port :l1clk_pm1 => [:dff_bist_in, :l1clk]
  port :dff_bist_in_scanin => [:dff_bist_in, :scan_in]
  port :siclk => [:dff_bist_in, :siclk]
  port :soclk => [:dff_bist_in, :soclk]
  port [:dff_bist_in, :dout] => :dff_bist_in_dout
  port [:dff_bist_in, :scan_out] => :dff_bist_in_scanout

  instance :dff_bist_fail, LsuDccCtlMsffCtlMacroWidth2
  port :dff_bist_fail_din => [:dff_bist_fail, :din]
  port :l1clk_pm1 => [:dff_bist_fail, :l1clk]
  port :dff_bist_fail_scanin => [:dff_bist_fail, :scan_in]
  port :siclk => [:dff_bist_fail, :siclk]
  port :soclk => [:dff_bist_fail, :soclk]
  port [:dff_bist_fail, :dout] => :dff_bist_fail_dout
  port [:dff_bist_fail, :scan_out] => :dff_bist_fail_scanout

  instance :spares, LsuDccCtlSpareCtlMacroNum9
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    se <= tcu_scan_en
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    exu_error_m <= mux(tid_m[2], (exu_ecc_m[1] | (exu_lsu_va_error_m[1] & (~tlb_bypass_m))), (exu_ecc_m[0] | (exu_lsu_va_error_m[0] & (~tlb_bypass_m))))
    exu_error_qual_m <= (exu_error_m & (((ld_inst_vld_m | st_inst_vld_m) | flush_inst_m) | mb_inst_m))
    exu_va_oor_m <= mux(tid_m[2], exu_lsu_va_error_m[1], exu_lsu_va_error_m[0])
    exu_error_b <= (exu_error_pre_b | (mux(tid_b[2], exu_ecc_m[1], exu_ecc_m[0]) & twocycle_b))
    fgu_error_b <= ((fgu_fst_ecc_error_fx2 & st_inst_vld_b) & fpldst_inst_vld_b)
    dcc_exception_flush_b <= ((dcc_any_exception_b | exu_error_b) | fgu_error_b)
    flush_b <= ((((dec_flush_lb | pipe_flush_b) | dcc_any_exception_b) | exu_error_b) | fgu_error_b)
    flush_all_b <= (flush_b | tlu_flush_lsu_b)
    dcc_ld_inst_unqual_e <= ld_inst_unqual_e
    asi_d <= mux(dec_imm_asi_vld_d, dec_imm_asi_d, dcs_asi_d)
    _asx_e_1 = ((asi_use_rd_e.replicate(8) & cat(lit(0, width: 3), dec_lsu_rd_e)) | (asi_use_sr_e.replicate(8) & cat(lit(0, width: 3), dec_sraddr_e)))
    asx_e <= (_asx_e_1 | ((~(asi_use_rd_e | asi_use_sr_e)).replicate(8) & dcc_asi_e))
    dcc_tlb_lookup <= mux(mbi_run_local, bist_cam_en, (((dec_ld_inst_e | dec_st_inst_e) & (~asi_internal_e)) & (~dcc_tlb_bypass)))
    dcc_tlb_rw_index_e <= ld_inst_unqual_e
    dcc_dcs_memref_e <= (((dec_ld_inst_e | dec_st_inst_e) | mbi_run_local) | lsu_lsu_pmen_)
    pref_inst_qual_e <= (dec_ld_inst_e & dec_pref_inst_e)
    casa_inst_m <= (casa_inst_pre_m & st_inst_vld_m)
    swap_inst_m <= (swap_inst_pre_m & st_inst_vld_m)
    ldstub_inst_m <= (ldstub_inst_pre_m & st_inst_vld_m)
    dcc_ldstub_inst_m <= ldstub_inst_m
    dcc_ld_inst_vld_m <= ld_inst_vld_m
    _dcc_stb_cam_vld_m_2 = (((((ld_inst_vld_m & (~pref_inst_m)) & (~atomic_m)) & (~asi_internal_m)) & (~dec_flush_lm)) & (~blk_inst_m))
    dcc_stb_cam_vld_m <= mux(mbi_run_local, mbi_scm_cam_en, _dcc_stb_cam_vld_m_2)
    dcc_pref_inst_m <= pref_inst_m
    dcc_std_inst_m <= ((ldst_dbl_m & st_inst_vld_m) & (~fpldst_inst_vld_m))
    dcc_fp32b_sel_m <= ((fpldst_inst_vld_m & ldst_sz_mod_m_1_1) & (~ldst_sz_mod_m_0_0))
    atomic_m <= ((casa_inst_m | ldstub_inst_m) | swap_inst_m)
    dcc_asi_iomap_m <= asi_iomap_m
    sync_inst_m <= ((flush_inst_m | mb_inst_m) | (asi_sync_m & st_inst_vld_m))
    sxt_fsr_m <= (fsr_ldst_m | sign_ext_m)
    dcc_ldst_sz_m <= ldst_sz_mod_m
    _ld_rd_m_3 = (((~fpldst_inst_vld_m).replicate(5) & ld_rd_inst_m) | ((fpldst_inst_vld_m & ldst_sz_m[0]).replicate(5) & cat(ld_rd_inst_m[0], ld_rd_inst_m[4..1])))
    _ld_rd_m_4 = ((fpldst_inst_vld_m & (~ldst_sz_m[0])).replicate(5) & cat(lit(0, width: 1), ld_rd_inst_m[4..1]))
    ld_rd_m <= (_ld_rd_m_3 | _ld_rd_m_4)
    sync_inst_b <= (sync_inst_pre_b | (((pst_asi_b & tlb_tte_ie_b) & tlb_tte_vld_b) & st_inst_vld_b))
    lsu_sync_inst_b <= sync_inst_b
    dcc_atomic_b <= atomic_b
    dcc_casa_inst_b <= casa_inst_b
    lsu_tlu_twocycle_m <= (casa_inst_m | ((ldst_dbl_m & st_inst_vld_m) & (~fpldst_inst_vld_m)))
    twocycle_b <= (casa_inst_b | ((ldst_dbl_b & st_inst_vld_b) & (~fpldst_inst_vld_b)))
    ldst_sz_b0_b <= ((ldst_sz_b[0] & ((~ldst_dbl_b) | fpldst_inst_vld_b)) | ((ldst_dbl_b & (~fpldst_inst_vld_b)) & quad_asi_b))
    tid_d <= mux(dec_lsu_tg_d, cat(lit(1, width: 1), dec_lsu_tid1_d), cat(lit(0, width: 1), dec_lsu_tid0_d))
    thread0_d <= (((~tid_d[2]) & (~tid_d[1])) & (~tid_d[0]))
    thread1_d <= (((~tid_d[2]) & (~tid_d[1])) & tid_d[0])
    thread2_d <= (((~tid_d[2]) & tid_d[1]) & (~tid_d[0]))
    thread3_d <= (((~tid_d[2]) & tid_d[1]) & tid_d[0])
    thread4_d <= ((tid_d[2] & (~tid_d[1])) & (~tid_d[0]))
    thread5_d <= ((tid_d[2] & (~tid_d[1])) & tid_d[0])
    thread6_d <= ((tid_d[2] & tid_d[1]) & (~tid_d[0]))
    thread7_d <= ((tid_d[2] & tid_d[1]) & tid_d[0])
    thread0_e <= (((~tid_e[2]) & (~tid_e[1])) & (~tid_e[0]))
    thread1_e <= (((~tid_e[2]) & (~tid_e[1])) & tid_e[0])
    thread2_e <= (((~tid_e[2]) & tid_e[1]) & (~tid_e[0]))
    thread3_e <= (((~tid_e[2]) & tid_e[1]) & tid_e[0])
    thread4_e <= ((tid_e[2] & (~tid_e[1])) & (~tid_e[0]))
    thread5_e <= ((tid_e[2] & (~tid_e[1])) & tid_e[0])
    thread6_e <= ((tid_e[2] & tid_e[1]) & (~tid_e[0]))
    thread7_e <= ((tid_e[2] & tid_e[1]) & tid_e[0])
    dcc_tid_e <= tid_e
    dcc_tid_m <= tid_m
    dcc_tid_b <= tid_b
    thread0_b <= (((~tid_b[2]) & (~tid_b[1])) & (~tid_b[0]))
    thread1_b <= (((~tid_b[2]) & (~tid_b[1])) & tid_b[0])
    thread2_b <= (((~tid_b[2]) & tid_b[1]) & (~tid_b[0]))
    thread3_b <= (((~tid_b[2]) & tid_b[1]) & tid_b[0])
    thread4_b <= ((tid_b[2] & (~tid_b[1])) & (~tid_b[0]))
    thread5_b <= ((tid_b[2] & (~tid_b[1])) & tid_b[0])
    thread6_b <= ((tid_b[2] & tid_b[1]) & (~tid_b[0]))
    thread7_b <= ((tid_b[2] & tid_b[1]) & tid_b[0])
    fpld_32b_m <= (~ldst_sz_m[0])
    fpld_odd32b_m <= ((~ldst_sz_m[0]) & ld_rd_inst_m[0])
    altspace_ldst_e <= (altspace_e & (dec_ld_inst_e | dec_st_inst_e))
    fpld_inst_m <= (ld_inst_vld_m & (fpldst_inst_vld_m | fsr_ldst_m))
    blk_inst_m <= (((blk_asi_m & asi_legal_m) & ldst_dbl_m) & fpldst_inst_vld_m)
    dcc_blk_inst_m <= blk_inst_m
    dcc_blk_inst_b <= ((blk_asi_b & altspace_ldst_b) & ldst_dbl_b)
    dcc_ldbl_b <= ((ld_inst_vld_b & ldst_dbl_b) & (~fpld_inst_b))
    ldst_byte <= mux(bad_fp_asi, (ldst_sz_m == lit(0, width: 2)), (ldst_sz_mod_m == lit(0, width: 2)))
    ldst_hword <= mux(bad_fp_asi, (ldst_sz_m == lit(1, width: 2)), (ldst_sz_mod_m == lit(1, width: 2)))
    ldst_word <= mux(bad_fp_asi, (ldst_sz_m == lit(2, width: 2)), (ldst_sz_mod_m == lit(2, width: 2)))
    ldst_dword <= mux(bad_fp_asi, (ldst_sz_m == lit(3, width: 2)), (ldst_sz_mod_m == lit(3, width: 2)))
    _pst_bmask_5 = (asi_pst16_m.replicate(8) & cat(rs2_m[3].replicate(2), rs2_m[2].replicate(2), rs2_m[1].replicate(2), rs2_m[0].replicate(2)))
    pst_bmask <= (((asi_pst32_m.replicate(8) & cat(rs2_m[1].replicate(4), rs2_m[0].replicate(4))) | _pst_bmask_5) | (asi_pst8_m.replicate(8) & rs2_m))
    lend_pst_bmask <= cat(
      pst_bmask[0], pst_bmask[1], pst_bmask[2], pst_bmask[3], pst_bmask[4], pst_bmask[5],
      pst_bmask[6], pst_bmask[7]
    )
    _ldst_bmask_mod_6 = ((asi_store_m.replicate(8) & (dcc_asi_m | asi_iomap_m.replicate(8))) | ((pst_asi_m & lendian_asi_m).replicate(8) & lend_pst_bmask))
    ldst_bmask_mod <= ((_ldst_bmask_mod_6 | ((pst_asi_m & (~lendian_asi_m)).replicate(8) & pst_bmask)) | (((~asi_store_m) & (~pst_asi_m)).replicate(8) & (ldst_bmask | sbc_bst_in_prog_m.replicate(8))))
    dcc_ldst_bmask <= mux(mbi_run_local, mbi_wdata, ldst_bmask_mod)
    st_bmask_parity_m <= reduce_xor(ldst_bmask_mod)
    l1_ld_miss_b <= (ld_inst_vld_b & (~(tlb_cache_hit_b & dcache_enable_b)))
    dcc_ld_miss_b <= (((l1_ld_miss_b | ncache_rq_b) | dcc_perror_b) & ld_inst_vld_b)
    _early_ld_m_7 = (((ld_inst_vld_m & (~asi_internal_m)) & (~((blk_asi_m & altspace_ldst_m) & ldst_dbl_m))) & (~atomic_m))
    early_ld_m <= ((((_early_ld_m_7 & (~(ldst_dbl_m & (~fpld_inst_m)))) & (~pref_inst_m)) & dcache_enable_m) & (~dec_flush_lm))
    _sync_pipe_8 = ((((altspace_ldst_b & blk_asi_b) | asi_sync_b) | ((pst_asi_b & tlb_tte_ie_b) & tlb_tte_vld_b)) & st_inst_vld_b)
    _sync_pipe_9 = (((((l1_ld_miss_b | ncache_rq_b) | dcc_perror_b) & (~asi_dcd_diag_rd_b)) & ld_inst_vld_b) | _sync_pipe_8)
    sync_pipe <= ((((_sync_pipe_9 | lsu_dtmh_err_b) & (~pipe_flush_b)) | stb_cam_hit) | lbist_run)
    sync_st_in <= (((thread_w & ((dcc_sync_pipe_w & st_inst_vld_w) & (~flush_w)).replicate(8)) | sync_st) & (~lsu_complete))
    lsu_cpq_stall <= (((cic_cpq_stall | lmc_ld_stall) | stb_diag_rd_e) | asi_cache_diag_wr_m)
    _dcache_enable_e_10 = (((thread0_e & dcs_dc_enable[0]) | (thread1_e & dcs_dc_enable[1])) | (thread2_e & dcs_dc_enable[2]))
    _dcache_enable_e_11 = (((_dcache_enable_e_10 | (thread3_e & dcs_dc_enable[3])) | (thread4_e & dcs_dc_enable[4])) | (thread5_e & dcs_dc_enable[5]))
    dcache_enable_e <= ((_dcache_enable_e_11 | (thread6_e & dcs_dc_enable[6])) | (thread7_e & dcs_dc_enable[7]))
    _dcache_read_e_12 = ((((asi_internal_e | dec_pref_inst_e) | dec_casa_inst_e) | dec_ldstub_inst_e) | dec_swap_inst_e)
    dcache_read_e <= ((dec_ld_inst_e & ((~_dcache_read_e_12) & dcache_enable_e)) | (asi_internal_e & (asi_dca_diag_rd_e | asi_dta_diag_rd_e)))
    dcache_nodiag_read_e <= (ld_inst_unqual_e & ((~_dcache_read_e_12) & dcache_enable_e))
    dcache_read_m <= (dcache_nodiag_read_m & ld_inst_vld_m)
    ld_fill_e <= (cic_l2fill_vld_e & (~cid_ncache))
    dcc_dca_wvld_e <= mux(mbi_run_local, mbi_dca_write_en, ((ld_fill_e | cic_st_update_e) | dca_diag_wr_e))
    dcc_dca_rvld_e <= mux(mbi_run_local, mbi_dca_read_en, dcache_read_e)
    dcc_dca_clk_en_e <= (((ld_inst_unqual_e | dcc_dca_wvld_e) | mbi_run_local) | (~lsu_dc_pmen))
    dcc_dca_wclk_en_e <= ((dcc_dca_wvld_e | mbi_run_local) | (~lsu_dc_pmen))
    dcc_dca_rclk_en_m <= ((((dcc_dca_rvld_m | l2fill_vld_m) | lmc_byp_vld_m) | mbi_run_local) | (~lsu_dc_pmen))
    dcc_dca_bypass_e_ <= (ld_inst_unqual_e | mbi_run_local)
    dcc_alt_addr_sel_e <= ((~ld_inst_unqual_e) | mbi_run_local)
    dcc_alt_way_sel_m <= ((asi_dca_diag_rd_m | (~ld_inst_vld_m)) | mbi_run_local)
    dcc_dta_rvld_e <= mux(mbi_run_local, mbi_dta_read_en, dcache_read_e)
    dcc_dta_wvld_e <= mux(mbi_run_local, mbi_dta_write_en, (ld_fill_e | dta_diag_wr_e))
    dcc_dta_clken <= ((((ld_inst_unqual_e | cic_cpq_ld_sel) | dta_diag_wr_e) | mbi_run_local) | (~lsu_dc_pmen))
    dcc_dta_index1_sel_e <= ((~ld_inst_unqual_e) | mbi_run_local)
    _dcc_dca_fill_way_e_13 = ((mbi_run_local.replicate(2) & mbi_addr[8..7]) | (((cic_cpq_ld_sel | diag_write_e) & (~mbi_run_local)).replicate(2) & lmd_fill_way_e))
    dcc_dca_fill_way_e <= (_dcc_dca_fill_way_e_13 | ((~((mbi_run_local | cic_cpq_ld_sel) | dca_diag_wr_e)).replicate(2) & cid_st_way))
    dcc_dta_fill_way_e <= mux(mbi_run_local, mbi_addr[8..7], lmd_fill_way_e)
    _dcc_dca_fill_addr_e_14 = ((mbi_run_local.replicate(8) & cat(mbi_addr[6..0], mbi_cmpsel)) | (((cic_cpq_ld_sel | diag_write_e) & (~mbi_run_local)).replicate(8) & lmd_fill_addr_e))
    dcc_dca_fill_addr_e <= (_dcc_dca_fill_addr_e_14 | ((~((mbi_run_local | cic_cpq_ld_sel) | diag_write_e)).replicate(8) & cid_st_addr))
    dcc_dta_fill_addr_e <= mux(mbi_run_local, mbi_addr[6..0], lmd_fill_addr_e[7..1])
    _dcc_dca_byte_wr_en_e_15 = ((dca_diag_wr_e.replicate(16) & cat((~va_w[0]).replicate(8), va_w[0].replicate(8))) | ((cic_cpq_ld_sel & (~dca_diag_wr_e)) | mbi_run_local).replicate(16))
    _dcc_dca_byte_wr_en_e_16 = cat(
      ((~cid_st_addr[0]).replicate(8) & cid_st_bmask), (cid_st_addr[0].replicate(8) & cid_st_bmask)
    )
    _dcc_dca_byte_wr_en_e_17 = ((~((dca_diag_wr_e | cic_cpq_ld_sel) | mbi_run_local)).replicate(16) & _dcc_dca_byte_wr_en_e_16)
    dcc_dca_byte_wr_en_e <= (_dcc_dca_byte_wr_en_e_15 | _dcc_dca_byte_wr_en_e_17)
    dcc_dva_rvld_e <= mux(mbi_run_local, mbi_dva_read_en, (dcache_read_e | asi_dta_diag_rd_e))
    dcc_dva_wvld_e <= mux(mbi_run_local, mbi_dva_write_en, (((ld_fill_e | dta_diag_wr_e) | cic_invalidate_e) | cic_xinval_e))
    _dcc_dva_wr_addr_e_18 = (((cid_tid == lit(0, width: 3)).replicate(5) & if_indx_0[5..1]) | ((cid_tid == lit(1, width: 3)).replicate(5) & if_indx_1[5..1]))
    _dcc_dva_wr_addr_e_19 = ((_dcc_dva_wr_addr_e_18 | ((cid_tid == lit(2, width: 3)).replicate(5) & if_indx_2[5..1])) | ((cid_tid == lit(3, width: 3)).replicate(5) & if_indx_3[5..1]))
    _dcc_dva_wr_addr_e_20 = ((_dcc_dva_wr_addr_e_19 | ((cid_tid == lit(4, width: 3)).replicate(5) & if_indx_4[5..1])) | ((cid_tid == lit(5, width: 3)).replicate(5) & if_indx_5[5..1]))
    _dcc_dva_wr_addr_e_21 = ((_dcc_dva_wr_addr_e_20 | ((cid_tid == lit(6, width: 3)).replicate(5) & if_indx_6[5..1])) | ((cid_tid == lit(7, width: 3)).replicate(5) & if_indx_7[5..1]))
    _dcc_dva_wr_addr_e_22 = ((cic_invalidate_e.replicate(5) & cid_inv_index) | (cic_xinval_e.replicate(5) & _dcc_dva_wr_addr_e_21))
    _dcc_dva_wr_addr_e_23 = (_dcc_dva_wr_addr_e_22 | ((cic_l2fill_vld_e | dta_diag_wr_e).replicate(5) & dcc_dta_fill_addr_e[6..2]))
    dcc_dva_wr_addr_e <= mux(mbi_run_local, mbi_addr[4..0], _dcc_dva_wr_addr_e_23)
    dcc_dva_din_e <= mux(mbi_run_local, mbi_wdata[1], ((cic_cpq_ld_sel & (~dta_diag_wr_e)) | (dta_diag_wr_e & st_data_w[1])))
    dcc_dva_din2_e <= mux(mbi_run_local, mbi_wdata[0], ((cic_cpq_ld_sel & (~dta_diag_wr_e)) | (dta_diag_wr_e & (st_data_w[1] ^ va_w[11]))))
    _dcc_dva_bit_wen_e_24 = ((mbi_run_local.replicate(16) | (cic_invalidate_e.replicate(16) & cic_inv_wen_e)) | (cic_xinval_e.replicate(16) & xinval_bit_wen_e))
    dcc_dva_bit_wen_e <= (_dcc_dva_bit_wen_e_24 | ((cic_l2fill_vld_e | dta_diag_wr_e).replicate(16) & fill_bit_wen_e))
    l2fill_vld_e <= (cic_l2fill_vld_e & (~lmc_l2_err_noup))
    dcc_l2fill_vld_m <= l2fill_vld_m
    int_fill_or_byp_m <= (((l2fill_vld_m & (~l2_perfmon_wb_cancel_m)) | lmc_byp_vld_m) & (~lmd_fpld_m))
    fp_fill_or_byp_m <= (((l2fill_vld_m & (~l2_perfmon_wb_cancel_m)) | lmc_byp_vld_m) & lmd_fpld_m)
    exu_ld_m <= ((ld_inst_vld_m & (~fpld_inst_m)) | int_fill_or_byp_m)
    fgu_fld_m <= ((ld_inst_vld_m & fpld_inst_m) | fp_fill_or_byp_m)
    fld_32b_m <= mux(ld_inst_vld_m, fpld_32b_m, lmd_fp32b_m)
    fld_odd32b_m <= mux(ld_inst_vld_m, fpld_odd32b_m, lmd_fpodd32b_m)
    fld_sxt_fsr_m <= mux(ld_inst_vld_m, sxt_fsr_m, lmd_sxt_fsr_m)
    return_rd_m <= mux(ld_inst_vld_m, ld_rd_m, lmd_rd_m)
    lsu_exu_rd_m <= mux(ld_inst_vld_m, ld_rd_inst_m, lmd_rd_m)
    ld_tid_m <= (((ld_inst_vld_m.replicate(3) & tid_m) | (l2fill_vld_m.replicate(3) & lmc_cpq_tid_m)) | (lmc_byp_vld_m.replicate(3) & lmc_byp_tid_m))
    lsu_exu_tid_m <= ld_tid_m
    lsu_fgu_fld_32b_b <= fld_32b_b
    lsu_fgu_fld_odd32b_b <= fld_odd32b_b
    fsr_load_unqual_b <= fld_sxt_fsr_b
    ld_inst_qual_b <= (((ld_inst_vld_b & (~sync_pipe)) & (~pipe_flush_b)) & (~dcc_any_exception_b))
    exu_ld_vld_b <= ((ld_inst_qual_b & (~fpld_inst_b)) | int_fill_or_byp_b)
    fgu_fld_vld_b <= ((ld_inst_qual_b & fpld_inst_b) | fp_fill_or_byp_b)
    lsu_exu_ld_vld_w <= (exu_ld_vld_w & (~(ld_inst_vld_w & flush_w)))
    lsu_fgu_fld_vld_w <= (fgu_fld_vld_w & (~(ld_inst_vld_w & flush_w)))
    lsu_fgu_fld_tid_b <= ld_tid_b
    lsu_fgu_fld_addr_b <= return_rd_b
    lsu_fgu_fsr_load_b <= (fsr_load_unqual_b & lsu_fgu_fld_b)
    _pstate_cle_d_25 = (((tlu_pstate_cle[0] & thread0_d) | (tlu_pstate_cle[1] & thread1_d)) | (tlu_pstate_cle[2] & thread2_d))
    _pstate_cle_d_26 = (((_pstate_cle_d_25 | (tlu_pstate_cle[3] & thread3_d)) | (tlu_pstate_cle[4] & thread4_d)) | (tlu_pstate_cle[5] & thread5_d))
    pstate_cle_d <= ((_pstate_cle_d_26 | (tlu_pstate_cle[6] & thread6_d)) | (tlu_pstate_cle[7] & thread7_d))
    dcc_lendian_pre_m <= mux(altspace_ldst_m, lendian_asi_m, (pstate_cle_m & (~asi_internal_m)))
    dcc_bendian_byp_m <= ((((~ld_inst_vld_m) & lmd_bendian_m) | lmc_asi_bypass_m) | dcc_asi_load_m)
    _l1hit_lendian_b_27 = (((~altspace_ldst_b) & (pstate_cle_b ^ (tlb_tte_ie_b & tlb_tte_vld_b))) | (altspace_ldst_b & (lendian_asi_b ^ (tlb_tte_ie_b & tlb_tte_vld_b))))
    l1hit_lendian_b <= (((ld_inst_vld_b | st_inst_vld_b) & (~asi_internal_b)) & _l1hit_lendian_b_27)
    byp_baddr_m <= cat((lmd_ld_addr_m[2] ^ (oddrd_m & (~lmd_sz_m[0]))), lmd_ld_addr_m[1..0])
    dcc_baddr_m <= mux(ld_inst_vld_m, lsu_va_m[2..0], byp_baddr_m)
    dcc_ld_sz_m <= mux(ld_inst_vld_m, ldst_sz_mod_m, lmd_sz_m)
    dcc_signed_m <= mux(ld_inst_vld_m, sxt_fsr_m, (lmd_sxt_fsr_m & (~lmc_asi_bypass_m)))
    _tl_gt_0_d_28 = ((((thread0_d & tl_gt_0[0]) | (thread1_d & tl_gt_0[1])) | (thread2_d & tl_gt_0[2])) | (thread3_d & tl_gt_0[3]))
    _tl_gt_0_d_29 = (((_tl_gt_0_d_28 | (thread4_d & tl_gt_0[4])) | (thread5_d & tl_gt_0[5])) | (thread6_d & tl_gt_0[6]))
    tl_gt_0_d <= (_tl_gt_0_d_29 | (thread7_d & tl_gt_0[7]))
    tlc_use_secondary_context <= (tlc_use_secondary_context_c1 | tlc_use_secondary_context_c2)
    tlc_use_primary_context <= (tlc_use_primary_context_c1 | tlc_use_primary_context_c2)
    dcc_ctxt_tid0_d <= mux(tlc_wr_or_demap, tld_tid[1..0], dec_lsu_tid0_d)
    dcc_ctxt_tid1_d <= mux(tlc_wr_or_demap, tld_tid[1..0], dec_lsu_tid1_d)
    dcc_ctxt_tg_d <= mux(tlc_wr_or_demap, tld_tid[2], dec_lsu_tg_d)
    dcc_pctxt_sel_e <= mux(wr_or_demap, tlc_use_primary_context, mux(altspace_e, primary_asi_e, (~tl_gt_0_e)))
    dcc_sctxt_sel_e <= mux(wr_or_demap, tlc_use_secondary_context, (altspace_e & secondary_asi_e))
    context_enc_e <= cat(
      (asi_internal_e | (~(dcc_pctxt_sel_e | dcc_sctxt_sel_e))), (asi_internal_e | dcc_sctxt_sel_e)
    )
    dcc_tlb_bypass <= mux(mbi_run_local, (~bist_cam_en), ((hpstate_hpriv_e & (~((real_asi_e | as_if_user_asi_e) | as_if_priv_asi_e))) | asi_internal_e))
    dcc_tlb_real <= (((~dmmu_enable_e) & (~hpstate_hpriv_e)) | real_asi_e)
    asi_legal_m <= (asi_legal_m_unqual & (ld_inst_vld_m | st_inst_vld_m))
    dcc_asi_load_m <= (asi_internal_m & ld_inst_vld_m)
    asi_store_m <= (asi_internal_m & st_inst_vld_m)
    dcc_asi_store_b <= asi_store_b
    dcc_binit_st_b <= (binit_quad_asi_b & st_inst_vld_b)
    dcc_pst_asi_b <= pst_asi_b
    dcc_asi_indet_b <= asi_indet_b
    dcc_asi_rngf_b <= (asi_rngf_b | ((st_inst_vld_b & asi_internal_b) & (dcc_asi_b == lit(85, width: 8))))
    asi_use_rd_e <= (((dec_sr_inst_e | dec_pr_inst_e) | dec_hpr_inst_e) & dec_st_inst_e)
    asi_use_sr_e <= (((dec_sr_inst_e | dec_pr_inst_e) | dec_hpr_inst_e) & ld_inst_unqual_e)
    quad_ld_m <= (((ld_inst_vld_m & ldst_dbl_m) & quad_asi_m) & (~fpldst_inst_vld_m))
    dcc_stb_quad_ld_cam <= (quad_ld_m & (~mbi_run_local))
    _dcc_tlb_rd_e_30 = ((ld_inst_unqual_e & altspace_e) & ((dcc_asi_e == lit(93, width: 8)) | (dcc_asi_e == lit(94, width: 8))))
    dcc_tlb_rd_e <= mux(mbi_run_local, bist_dtb_read_en, _dcc_tlb_rd_e_30)
    stb_diag_rd_e <= ((((dec_ld_inst_e & (~dec_pref_inst_e)) & (~dec_st_inst_e)) & altspace_e) & (dcc_asi_e == lit(74, width: 8)))
    asi_dca_diag_e <= (altspace_e & (dcc_asi_e == lit(70, width: 8)))
    asi_dta_diag_e <= (altspace_e & (dcc_asi_e == lit(71, width: 8)))
    asi_dca_diag_rd_e <= ((dec_ld_inst_e & (~dec_pref_inst_e)) & asi_dca_diag_e)
    asi_dta_diag_rd_e <= ((dec_ld_inst_e & (~dec_pref_inst_e)) & asi_dta_diag_e)
    asi_dca_diag_rd_m <= ((ld_inst_vld_m & (~pref_inst_m)) & asi_dca_diag_m)
    asi_dta_diag_rd_m <= ((ld_inst_vld_m & (~pref_inst_m)) & asi_dta_diag_m)
    asi_cache_diag_wr_m <= ((st_inst_vld_m & (~atomic_m)) & (asi_dca_diag_m | asi_dta_diag_m))
    dcc_cache_diag_wr_m <= (asi_cache_diag_wr_m | lbist_run)
    dcc_p0ctxt_rd_m <= ((((ld_inst_vld_m & altspace_ldst_m) & (dcc_asi_m == lit(33, width: 8))) & (~lsu_va_m[8])) & lsu_va_m[3])
    dcc_p1ctxt_rd_m <= ((((ld_inst_vld_m & altspace_ldst_m) & (dcc_asi_m == lit(33, width: 8))) & lsu_va_m[8]) & lsu_va_m[3])
    dcc_s0ctxt_rd_m <= ((((ld_inst_vld_m & altspace_ldst_m) & (dcc_asi_m == lit(33, width: 8))) & (~lsu_va_m[8])) & lsu_va_m[4])
    dcc_s1ctxt_rd_m <= ((((ld_inst_vld_m & altspace_ldst_m) & (dcc_asi_m == lit(33, width: 8))) & lsu_va_m[8]) & lsu_va_m[4])
    dcc_pid_rd_m <= (((ld_inst_vld_m & altspace_ldst_m) & (dcc_asi_m == lit(88, width: 8))) & lsu_va_m[7])
    dcc_wtchpt_rd_m <= (((ld_inst_vld_m & altspace_ldst_m) & (dcc_asi_m == lit(88, width: 8))) & ((lsu_va_m[5] & lsu_va_m[4]) & lsu_va_m[3]))
    tlb_tag_read_m <= ((ld_inst_vld_m & altspace_ldst_m) & (dcc_asi_m == lit(94, width: 8)))
    tlb_data_read_m <= ((ld_inst_vld_m & altspace_ldst_m) & (dcc_asi_m == lit(93, width: 8)))
    asi_dcd_diag_rd_m <= (asi_dca_diag_rd_m & lsu_va_m[13])
    dcc_rd_dt_diag_m <= (asi_dta_diag_rd_m | mbi_run_local)
    _lsu_asi_rd_m_31 = (((((dcc_p0ctxt_rd_m | dcc_p1ctxt_rd_m) | dcc_s0ctxt_rd_m) | dcc_s1ctxt_rd_m) | dcc_pid_rd_m) | dcc_wtchpt_rd_m)
    lsu_asi_rd_m <= ((_lsu_asi_rd_m_31 | dcc_stb_diag_rd_m) | asi_dca_diag_rd_m)
    dcc_wtchpt_sel_m <= dcc_wtchpt_rd_m
    dcc_cache_diag_wr_b <= asi_cache_diag_wr_b
    dca_diag_wr_e <= (((asi_cache_diag_wr_w & (~asi_dta_not_dca_diag_w)) & (~flush_w)) & (~mbi_run_local))
    dta_diag_wr_e <= (((asi_cache_diag_wr_w & asi_dta_not_dca_diag_w) & (~flush_w)) & (~mbi_run_local))
    diag_write_e <= (asi_cache_diag_wr_w & (~mbi_run_local))
    lsu_asi_sel_b <= (dcc_lsu_asi_rd_b & (~(stb_diag_rd_b | asi_dcd_diag_rd_b)))
    dcc_lsu_asi_sel_w <= lsu_asi_sel_w
    dcc_rd_diag_dca_b <= asi_dca_diag_rd_b
    dcc_rd_lsu_ctl_reg_b <= (((ld_inst_vld_b & altspace_ldst_b) & (dcc_asi_b == lit(69, width: 8))) & (~reduce_or(lsu_va_b[1..0])))
    dcc_rd_intr_id_b <= (((ld_inst_vld_b & altspace_ldst_b) & (dcc_asi_b == lit(99, width: 8))) & (~lsu_va_b[1]))
    dcc_rd_core_id_b <= (((ld_inst_vld_b & altspace_ldst_b) & (dcc_asi_b == lit(99, width: 8))) & lsu_va_b[1])
    dcc_rd_diag_reg_b <= (((ld_inst_vld_b & altspace_ldst_b) & (dcc_asi_b == lit(66, width: 8))) & lsu_va_b[1])
    dcc_rd_error_inj_b <= ((ld_inst_vld_b & altspace_ldst_b) & (dcc_asi_b == lit(67, width: 8)))
    dcc_rd_pwr_mgmt_b <= ((ld_inst_vld_b & altspace_ldst_b) & (dcc_asi_b == lit(78, width: 8)))
    dcc_tlb_tag0_read_b <= (dcc_tlb_tag_read_b & (~lsu_va_b[7]))
    dcc_tlb_tag1_read_b <= (dcc_tlb_tag_read_b & lsu_va_b[7])
    dcc_rd_rhs_asi_b <= ((dcc_rd_dt_diag_b | dcc_tlb_tag_read_b) | dcc_tlb_data_read_b)
    _dcc_lsu_asi_rd_b_32 = ((((lsu_asi_rd_b | dcc_rd_lsu_ctl_reg_b) | dcc_rd_intr_id_b) | dcc_rd_core_id_b) | dcc_rd_diag_reg_b)
    _dcc_lsu_asi_rd_b_33 = ((((_dcc_lsu_asi_rd_b_32 | dcc_rd_dt_diag_b) | dcc_rd_diag_dca_b) | dcc_tlb_tag_read_b) | dcc_tlb_data_read_b)
    dcc_lsu_asi_rd_b <= ((_dcc_lsu_asi_rd_b_33 | dcc_rd_error_inj_b) | dcc_rd_pwr_mgmt_b)
    wr_error_inj_m <= ((st_inst_vld_m & altspace_ldst_m) & (dcc_asi_m == lit(67, width: 8)))
    dcc_wr_error_inj_m <= wr_error_inj_m
    dcc_demap_asi_m <= ((st_inst_vld_m & altspace_ldst_m) & ((dcc_asi_m == lit(87, width: 8)) | (dcc_asi_m == lit(95, width: 8))))
    asi_wtchpt_wr_b <= (((st_inst_vld_b & altspace_ldst_b) & (dcc_asi_b == lit(88, width: 8))) & ((lsu_va_b[2] & lsu_va_b[1]) & lsu_va_b[0]))
    asi_ctl_reg_wr_b <= (((st_inst_vld_b & altspace_ldst_b) & (dcc_asi_b == lit(69, width: 8))) & (~reduce_or(lsu_va_b[1..0])))
    asi_diag_reg_wr_b <= (((st_inst_vld_b & altspace_ldst_b) & (dcc_asi_b == lit(66, width: 8))) & lsu_va_b[1])
    asi_wr_pwr_mgmt_b <= ((st_inst_vld_b & altspace_ldst_b) & (dcc_asi_b == lit(78, width: 8)))
    asi_ceter_wr_b <= (((st_inst_vld_b & altspace_ldst_b) & (dcc_asi_b == lit(76, width: 8))) & (((~lsu_va_b[2]) & lsu_va_b[1]) & lsu_va_b[0]))
    dcc_wr_pwr_mgmt <= (asi_wr_pwr_mgmt_w & (~flush_w))
    dcc_wr_error_inj_w <= (wr_error_inj_w & (~flush_w))
    dcc_ceter_wr_w <= (asi_ceter_wr_w & (~flush_w))
    stb_diag_rd_w_qual <= ((stb_diag_rd_w & (~flush_w)) & (~mbi_run_local))
    stb_ptr_rd_w2 <= ((stb_diag_rd_w2 & va_w2[4]) & (~mbi_run_local))
    stb_data_rd_w2 <= ((((stb_diag_rd_w2 & (~va_w2[4])) & (~va_w2[3])) & (~va_w2[2])) | (((mbi_run_local & bist_srm_rd_1) & (~bist_cmpsel_1[1])) & (~bist_cmpsel_1[0])))
    stb_ecc_rd_w2 <= ((((stb_diag_rd_w2 & (~va_w2[4])) & (~va_w2[3])) & va_w2[2]) | (((mbi_run_local & bist_srm_rd_1) & (~bist_cmpsel_1[1])) & bist_cmpsel_1[0]))
    stb_ctl_rd_w2 <= ((((stb_diag_rd_w2 & (~va_w2[4])) & va_w2[3]) & (~va_w2[2])) | (((mbi_run_local & bist_srm_rd_1) & bist_cmpsel_1[1]) & (~bist_cmpsel_1[0])))
    stb_addr_rd_w2 <= ((((stb_diag_rd_w2 & (~va_w2[4])) & va_w2[3]) & va_w2[2]) | (mbi_run_local & bist_scm_rd_1))
    dcc_stb_ptr_rd_w3 <= stb_ptr_rd_w3
    dcc_stb_data_rd_w3 <= stb_data_rd_w3
    dcc_stb_ecc_rd_w3 <= stb_ecc_rd_w3
    dcc_stb_ctl_rd_w3 <= stb_ctl_rd_w3
    dcc_stb_addr_sel_w3 <= stb_addr_rd_w3
    dcc_stb_diag_sel_w3 <= ((((stb_ptr_rd_w3 | stb_data_rd_w3) | stb_ecc_rd_w3) | stb_ctl_rd_w3) | stb_addr_rd_w3)
    diag_reg_in <= mux((asi_diag_reg_wr_w & (~flush_w)), st_data_w, diag_reg)
    lsu_ifu_direct_map <= diag_reg[0]
    dcc_direct_map <= (diag_reg[1] | asi_cache_diag_wr_b)
    ld_way_b <= mux(dcc_perror_b, way_err_enc, mux((tlb_cache_hit_b & ld_inst_vld_b), way_hit_enc, mux(dcc_direct_map, lsu_va_b[9..8], rway)))
    _lru_rd_data_m_34 = ((lru_line_sel_3_3.replicate(6) & lru_rdata_m[23..18]) | (lru_line_sel_2_2.replicate(6) & lru_rdata_m[17..12]))
    lru_rd_data_m <= ((_lru_rd_data_m_34 | (lru_line_sel_1_1.replicate(6) & lru_rdata_m[11..6])) | (lru_line_sel_0_0.replicate(6) & lru_rdata_m[5..0]))
    bypass_from_w2 <= (((lsu_va_m[10..4] == va_w2) & ld_inst_vld_w2) & (~mbi_run_local))
    bypass_from_w <= (((lsu_va_m[10..4] == va_w[7..1]) & ld_inst_vld_w) & (~mbi_run_local))
    bypass_from_b <= (((lsu_va_m[10..4] == lsu_va_b[7..1]) & ld_inst_vld_b) & (~mbi_run_local))
    lru_state_in_m <= mux(bypass_from_b, new_lru_state_b, mux(bypass_from_w, lru_state_w, mux(bypass_from_w2, lru_state_w2, lru_rd_data_m)))
    lru_state_b <= lru_state_in_b
    ldhit_b <= (ld_inst_vld_b & (tlb_cache_hit_b & dcache_enable_b))
    used_way <= mux(ldhit_b, tlb_cache_way_hit_b, lru_way)
    update_lru_noraw_b <= (ld_inst_vld_b & (~ncache_rq_b))
    update_lru_raw_b <= ((ld_inst_vld_b & (~ncache_rq_b)) & tlb_cache_hit_b)
    lsu_va_w <= va_w[9..0]
    dcc_lru_wr_addr_w <= mux(mbi_run_local, mbi_addr[4..0], va_w[7..3])
    dcc_lru_rvld_e <= mux(mbi_run_local, mbi_lru_read_en, dcache_read_e)
    lru_new_state <= (mux(lmc_full_raw_w, update_lru_raw_w, update_lru_noraw_w) & (~flush_w))
    dcc_lru_wvld_w <= mux(mbi_run_local, mbi_lru_write_en, lru_new_state)
    lru_state_w <= mux(lru_new_state, new_lru_state_w, old_lru_state_w)
    dcc_lru_wdata_w <= mux(mbi_run_local, mbi_wdata[5..0], new_lru_state_w)
    ld_rq_type <= mux(atomic_b, lit(3, width: 3), lit(0, width: 3))
    _ncache_rq_b_35 = ((((tlb_tte_vld_b & (~tlb_tte_cp_b)) | (tlb_tte_vld_b & tlb_tte_ie_b)) | atomic_b) | pgnum_b39_qual)
    _ncache_rq_b_36 = ((_ncache_rq_b_35 | (ldst_dbl_b & ((~fpld_inst_b) | (altspace_ldst_b & blk_asi_b)))) | dcc_asi_load_b)
    ncache_rq_b <= ((_ncache_rq_b_36 | pref_inst_b) | (~dcache_enable_b))
    dcc_ncache_b <= ncache_rq_b
    ld_pkt_way_b <= ld_way_b
    mem_ld_miss_ctl <= cat(
      lit(0, width: 1), fld_odd32b_b, fld_32b_b, fpld_inst_b, fld_sxt_fsr_b, (~l1hit_lendian_b),
      ld_rd_b, ((ldst_dbl_b & ((~fpld_inst_b) | (altspace_ldst_b & blk_asi_b))) | pref_ice_b),
      ldst_sz_b[1], ldst_sz_b0_b, ld_rq_type, ncache_rq_b, pref_inst_b, ld_pkt_way_b
    )
    dcc_ld_miss_ldd <= (mem_ld_miss_ctl[9] & (~pref_ice_b))
    asi_ld_miss_ctl <= cat(
      lit(1, width: 1), lit(0, width: 3), asi_indet_b, asi_rngf_b, ld_rd_b, asi_type_b, dcc_asi_b
    )
    dcc_ld_miss_ctl <= mux((dcc_asi_load_b & (~dcc_asi_iomap_b)), asi_ld_miss_ctl, mem_ld_miss_ctl)
    dcc_parity_invert <= ((va_w[17..10] & dca_diag_wr_e.replicate(8)) | (cic_cpq_ld_sel & lmc_l2_uerr).replicate(8))
    dcc_dta_parity <= mux(mbi_run_local, mbi_wdata[5], ((dta_diag_wr_e & va_w[10]) ^ lmd_wrtag_parity_e))
    _pstate_priv_d_37 = (((thread0_d & tlu_lsu_pstate_priv[0]) | (thread1_d & tlu_lsu_pstate_priv[1])) | (thread2_d & tlu_lsu_pstate_priv[2]))
    _pstate_priv_d_38 = ((_pstate_priv_d_37 | (thread3_d & tlu_lsu_pstate_priv[3])) | (thread4_d & tlu_lsu_pstate_priv[4]))
    _pstate_priv_d_39 = ((_pstate_priv_d_38 | (thread5_d & tlu_lsu_pstate_priv[5])) | (thread6_d & tlu_lsu_pstate_priv[6]))
    pstate_priv_d <= (_pstate_priv_d_39 | (thread7_d & tlu_lsu_pstate_priv[7]))
    _hpstate_hpriv_d_40 = (((thread0_d & tlu_lsu_hpstate_hpriv[0]) | (thread1_d & tlu_lsu_hpstate_hpriv[1])) | (thread2_d & tlu_lsu_hpstate_hpriv[2]))
    _hpstate_hpriv_d_41 = ((_hpstate_hpriv_d_40 | (thread3_d & tlu_lsu_hpstate_hpriv[3])) | (thread4_d & tlu_lsu_hpstate_hpriv[4]))
    _hpstate_hpriv_d_42 = ((_hpstate_hpriv_d_41 | (thread5_d & tlu_lsu_hpstate_hpriv[5])) | (thread6_d & tlu_lsu_hpstate_hpriv[6]))
    hpstate_hpriv_d <= (_hpstate_hpriv_d_42 | (thread7_d & tlu_lsu_hpstate_hpriv[7]))
    _bst_priv_m_43 = (((sbc_tid_m == lit(0, width: 3)) & tlu_lsu_pstate_priv[0]) | ((sbc_tid_m == lit(1, width: 3)) & tlu_lsu_pstate_priv[1]))
    _bst_priv_m_44 = ((_bst_priv_m_43 | ((sbc_tid_m == lit(2, width: 3)) & tlu_lsu_pstate_priv[2])) | ((sbc_tid_m == lit(3, width: 3)) & tlu_lsu_pstate_priv[3]))
    _bst_priv_m_45 = ((_bst_priv_m_44 | ((sbc_tid_m == lit(4, width: 3)) & tlu_lsu_pstate_priv[4])) | ((sbc_tid_m == lit(5, width: 3)) & tlu_lsu_pstate_priv[5]))
    bst_priv_m <= ((_bst_priv_m_45 | ((sbc_tid_m == lit(6, width: 3)) & tlu_lsu_pstate_priv[6])) | ((sbc_tid_m == lit(7, width: 3)) & tlu_lsu_pstate_priv[7]))
    _bst_hpriv_m_46 = (((sbc_tid_m == lit(0, width: 3)) & tlu_lsu_hpstate_hpriv[0]) | ((sbc_tid_m == lit(1, width: 3)) & tlu_lsu_hpstate_hpriv[1]))
    _bst_hpriv_m_47 = ((_bst_hpriv_m_46 | ((sbc_tid_m == lit(2, width: 3)) & tlu_lsu_hpstate_hpriv[2])) | ((sbc_tid_m == lit(3, width: 3)) & tlu_lsu_hpstate_hpriv[3]))
    _bst_hpriv_m_48 = ((_bst_hpriv_m_47 | ((sbc_tid_m == lit(4, width: 3)) & tlu_lsu_hpstate_hpriv[4])) | ((sbc_tid_m == lit(5, width: 3)) & tlu_lsu_hpstate_hpriv[5]))
    bst_hpriv_m <= ((_bst_hpriv_m_48 | ((sbc_tid_m == lit(6, width: 3)) & tlu_lsu_hpstate_hpriv[6])) | ((sbc_tid_m == lit(7, width: 3)) & tlu_lsu_hpstate_hpriv[7]))
    pstate_priv_m_in <= (((sbc_bst_in_prog_m & bst_priv_m) | (twocycle_b & pstate_priv_b)) | ((~(sbc_bst_in_prog_m | twocycle_b)) & pstate_priv_m))
    hpstate_hpriv_m_in <= (((sbc_bst_in_prog_m & bst_hpriv_m) | (twocycle_b & hpstate_hpriv_b)) | ((~(sbc_bst_in_prog_m | twocycle_b)) & hpstate_hpriv_m))
    dcc_priv_b <= pstate_priv_b
    dcc_hpriv_b <= hpstate_hpriv_b
    _tlb_tte_vld_b_49 = (((((ld_inst_vld_b | st_inst_vld_b) & (~tlb_bypass_b)) & tlb_cam_hit) & (~tlb_cam_mhit)) & (~asi_internal_b))
    tlb_tte_vld_b <= (_tlb_tte_vld_b_49 & (~exu_va_oor_b))
    pgnum_b39_qual <= (tlb_pgnum_b39 & (~tlb_cam_mhit))
    dcc_tte_vld_m <= (((ld_inst_vld_m | st_inst_vld_m) & (~tlb_bypass_m)) & (~asi_internal_m))
    blk_rd_align_err_m <= (((blk_inst_m & asi_legal_m) & (~bad_fp_asi)) & reduce_or(ld_rd_m[2..0]))
    rd_odd_align_err_m <= (((ld_inst_vld_m | st_inst_vld_m) & (ldst_dbl_m & (~fpldst_inst_vld_m))) & ld_rd_m[0])
    illegal_spr_m <= ((~asr_legal_m) & (~altspace_ldst_m))
    pst_with_imm_m <= ((((pst_asi_m & asi_legal_m) & (~imm_asi_vld_m)) & (~bad_fp_asi)) & (~asi_wo_viol))
    priv_wrpr_tick_m <= ((st_inst_vld_m & (ld_rd_inst_m == lit(4, width: 5))) & (((pr_inst_m & (~hpstate_hpriv_m)) & pstate_priv_m) | sr_inst_m))
    wrhpr_ver_m <= ((hpr_inst_m & st_inst_vld_m) & (ld_rd_inst_m[3..0] == lit(6, width: 4)))
    _tl_eq_0_m_50 = ((pr_inst_m & (dcc_asi_m[4..2] == lit(0, width: 3))) | (hpr_inst_m & (dcc_asi_m[4..0] == lit(1, width: 5))))
    tl_eq_0_m <= ((((ld_inst_vld_m | st_inst_vld_m) & (~tl_gt_0_m)) & (pstate_priv_m | hpstate_hpriv_m)) & _tl_eq_0_m_50)
    _illegal_inst_m_51 = ((((blk_rd_align_err_m | rd_odd_align_err_m) | pst_with_imm_m) | illegal_spr_m) | priv_wrpr_tick_m)
    illegal_inst_m <= (((_illegal_inst_m_51 | wrhpr_ver_m) | tl_eq_0_m) & (ld_inst_vld_m | st_inst_vld_m))
    hw_aligned <= (~lsu_va_m[0])
    wd_aligned <= (~reduce_or(lsu_va_m[1..0]))
    dw_aligned <= (~reduce_or(lsu_va_m[2..0]))
    qw_aligned <= (~reduce_or(lsu_va_m[3..0]))
    bl_aligned <= (~reduce_or(lsu_va_m[5..0]))
    hw_size <= mux(bad_fp_asi, (ldst_sz_m == lit(1, width: 2)), (ldst_sz_mod_m == lit(1, width: 2)))
    wd_size <= mux(bad_fp_asi, (ldst_sz_m == lit(2, width: 2)), (ldst_sz_mod_m == lit(2, width: 2)))
    dw_size <= (mux(bad_fp_asi, (ldst_sz_m == lit(3, width: 2)), (ldst_sz_mod_m == lit(3, width: 2))) & (~bl_size))
    qw_size <= quad_ld_m
    bl_size <= blk_inst_m
    _mem_addr_not_aligned_52 = ((st_inst_vld_m | (ld_inst_vld_m & (~pref_inst_m))) & (~((sr_inst_m | pr_inst_m) | hpr_inst_m)))
    _mem_addr_not_aligned_53 = ((((hw_size & (~hw_aligned)) | (wd_size & (~wd_aligned))) | (dw_size & (~dw_aligned))) | (qw_size & (~qw_aligned)))
    mem_addr_not_aligned <= ((_mem_addr_not_aligned_52 & (_mem_addr_not_aligned_53 | (bl_size & (~bl_aligned)))) & (~(lddf_not_aligned | stdf_not_aligned)))
    lddf_not_aligned <= (((((fpldst_inst_vld_m & ldst_dbl_m) & ld_inst_vld_m) & dw_size) & wd_aligned) & (~dw_aligned))
    stdf_not_aligned <= (((((fpldst_inst_vld_m & ldst_dbl_m) & st_inst_vld_m) & dw_size) & wd_aligned) & (~dw_aligned))
    hpriv_asi <= ((~dcc_asi_m[7]) & (dcc_asi_m[6] | (dcc_asi_m[5] & dcc_asi_m[4])))
    hpriv_asi_excp <= (altspace_ldst_m & ((hpriv_asi & (~hpstate_hpriv_m)) & pstate_priv_m))
    _priv_action_m_54 = (((altspace_ldst_m & (~dcc_asi_m[7])) | ((~altspace_ldst_m) & tl_gt_0_m)) & (~(hpstate_hpriv_m | pstate_priv_m)))
    priv_action_m <= (((ld_inst_vld_m | st_inst_vld_m) & (~((sr_inst_m | pr_inst_m) | hpr_inst_m))) & (_priv_action_m_54 | hpriv_asi_excp))
    illegal_asi_m <= ((~asi_legal_m) & altspace_ldst_m)
    non_atomic_asi_m <= (atomic_m & (~atomic_asi_m))
    atomic_uncache_b <= ((atomic_b | quad_ldd_b) & ((tlb_tte_vld_b & (~tlb_tte_cp_b)) | (pgnum_b39_qual & tlb_cam_hit)))
    nfo_pg_nonnfo_asi_b <= ((((ld_inst_vld_b | st_inst_vld_b) & tlb_tte_nfo_b) & (~nofault_asi_b)) & tlb_tte_vld_b)
    nfo_asi_ebit_b <= ((ld_inst_vld_b & nofault_asi_b) & ((tlb_tte_ebit_b & tlb_tte_vld_b) | (tlb_bypass_b & pgnum_b39_qual)))
    user_page_access_m <= ((ld_inst_vld_m | st_inst_vld_m) & (as_if_user_asi_m | (~(hpstate_hpriv_m | pstate_priv_m))))
    priv_page_viol_b <= ((user_page_access_b & tlb_tte_pbit_b) & tlb_tte_vld_b)
    ldxa_asi_exception <= (((ld_inst_vld_m | st_inst_vld_m) & asi_internal_m) & ((~(ldst_sz_mod_m == lit(3, width: 2))) | ldst_dbl_m))
    quad_ldda_exception <= (((ld_inst_vld_m & quad_asi_m) & (fpldst_inst_vld_m | (~ldst_dbl_m))) | ((st_inst_vld_m & quad_asi_m) & (~binit_quad_asi_m)))
    block_inst_exception <= ((blk_asi_m & (~(ldst_dbl_m & fpldst_inst_vld_m))) & (ld_inst_vld_m | st_inst_vld_m))
    _bld_to_io_b_55 = (((((ld_inst_vld_b & blk_asi_b) & altspace_ldst_b) & fpldst_inst_vld_b) & ldst_dbl_b) & pgnum_b39_qual)
    bld_to_io_b <= (_bld_to_io_b_55 & tlb_cam_hit)
    nofault_st_exception <= (st_inst_vld_m & nofault_asi_m)
    bad_fp_asi <= ((((asi_sz_byte_m | asi_sz_hw_m) | pst_asi_m) & (~(ldst_dbl_m & fpldst_inst_vld_m))) & (ld_inst_vld_m | st_inst_vld_m))
    bis_with_fp <= ((st_inst_vld_m & binit_quad_asi_m) & fpldst_inst_vld_m)
    _asi_ro_viol_56 = ((dcc_asi_m == lit(64, width: 8)) & ((lsu_va_m[7..5] == lit(5, width: 3)) | (lsu_va_m[5..4] == lit(3, width: 2))))
    _asi_ro_viol_57 = ((dcc_asi_m == lit(65, width: 8)) & ((lsu_va_m[7..5] == lit(0, width: 3)) | (lsu_va_m[7..3] == lit(11, width: 5))))
    _asi_ro_viol_58 = (((asi_read_only_m | _asi_ro_viol_56) | _asi_ro_viol_57) | ((dcc_asi_m == lit(80, width: 8)) & (lsu_va_m[7..4] == lit(0, width: 4))))
    _asi_ro_viol_59 = ((dcc_asi_m == lit(88, width: 8)) & ((lsu_va_m[7..4] == lit(0, width: 4)) | (lsu_va_m[7..4] == lit(2, width: 4))))
    _asi_ro_viol_60 = ((((lsu_va_m[7] & (~lsu_va_m[4])) | (lsu_va_m[7] & lsu_va_m[3])) | (lsu_va_m[6] & lsu_va_m[5])) | (lsu_va_m[6] & lsu_va_m[4]))
    _asi_ro_viol_61 = (((_asi_ro_viol_58 | _asi_ro_viol_59) | ((dcc_asi_m == lit(84, width: 8)) & _asi_ro_viol_60)) | ((dcc_asi_m == lit(76, width: 8)) & (lsu_va_m[5] | (lsu_va_m[5..4] == lit(0, width: 2)))))
    asi_ro_viol <= ((altspace_ldst_m & st_inst_vld_m) & _asi_ro_viol_61)
    _asi_wo_viol_62 = ((asi_write_only_m | ((dcc_asi_m == lit(64, width: 8)) & (lsu_va_m[5..3] == lit(5, width: 3)))) | ((dcc_asi_m == lit(65, width: 8)) & (lsu_va_m[7..4] == lit(6, width: 4))))
    asi_wo_viol <= ((altspace_ldst_m & ld_inst_vld_m) & (_asi_wo_viol_62 | ((dcc_asi_m == lit(84, width: 8)) & (lsu_va_m[7..4] == lit(0, width: 4)))))
    bad_asi_va_exception_m <= (((altspace_ldst_m & asi_internal_m) & (~asi_no_va_check_m)) & (((~legal_asi_va_m) | reduce_or(lsu_va_m[15..12])) | (~tld_va_m_eq_zero)))
    _wrpriv_intq_reg_m_63 = ((((altspace_ldst_m & st_inst_vld_m) & (dcc_asi_m == lit(37, width: 8))) & lsu_va_m[3]) & (~hpstate_hpriv_m))
    wrpriv_intq_reg_m <= (_wrpriv_intq_reg_m_63 & pstate_priv_m)
    _dae_invalid_asi_m_64 = (((((illegal_asi_m | ldxa_asi_exception) | quad_ldda_exception) | asi_ro_viol) | asi_wo_viol) | non_atomic_asi_m)
    _dae_invalid_asi_m_65 = (((_dae_invalid_asi_m_64 | bad_asi_va_exception_m) | block_inst_exception) | nofault_st_exception)
    dae_invalid_asi_m <= (((_dae_invalid_asi_m_65 | bad_fp_asi) | bis_with_fp) | wrpriv_intq_reg_m)
    lsu_tlb_bypass_b <= tlb_bypass_b
    lsu_tlb_real_b <= tlb_real_b
    _access_exception_b_66 = ((((dae_invalid_asi_b | nfo_pg_nonnfo_asi_b) | priv_page_viol_b) | atomic_uncache_b) | nfo_asi_ebit_b)
    access_exception_b <= ((~pref_inst_b) & (_access_exception_b_66 | bld_to_io_b))
    lsu_dae_invalid_asi_b <= ((~pref_inst_b) & dae_invalid_asi_b)
    lsu_dae_nc_page_b <= ((~pref_inst_b) & (atomic_uncache_b | bld_to_io_b))
    lsu_dae_nfo_page_b <= ((~pref_inst_b) & nfo_pg_nonnfo_asi_b)
    lsu_dae_priv_viol_b <= ((~pref_inst_b) & priv_page_viol_b)
    lsu_dae_so_page <= ((~pref_inst_b) & nfo_asi_ebit_b)
    _va_wpt_en_m_67 = ((((dcs_wpt_mode_m[1] & dcs_wpt_mode_m[0]) & (~asi_internal_m)) & (~illegal_asi_m)) & (~tlb_bypass_m))
    va_wpt_en_m <= ((_va_wpt_en_m_67 & (~tlb_real_m)) & (~hpstate_hpriv_m))
    pa_wpt_en_m <= (((dcs_wpt_mode_m[1] & (~dcs_wpt_mode_m[0])) & (~asi_internal_m)) & (~illegal_asi_m))
    va_wpt_rd_en_m <= (dcs_wpt_enable_m[1] & va_wpt_en_m)
    va_wpt_wr_en_m <= (dcs_wpt_enable_m[0] & va_wpt_en_m)
    pa_wpt_rd_en_m <= (dcs_wpt_enable_m[1] & pa_wpt_en_m)
    pa_wpt_wr_en_m <= (dcs_wpt_enable_m[0] & pa_wpt_en_m)
    wpt_bmask <= (ldst_bmask | (pst_asi_m & (~bad_fp_asi)).replicate(8))
    _mask_match_m_68 = (((wpt_bmask[7] & dcs_wpt_mask_m[0]) | (wpt_bmask[6] & dcs_wpt_mask_m[1])) | (wpt_bmask[5] & dcs_wpt_mask_m[2]))
    _mask_match_m_69 = (((_mask_match_m_68 | (wpt_bmask[4] & dcs_wpt_mask_m[3])) | (wpt_bmask[3] & dcs_wpt_mask_m[4])) | (wpt_bmask[2] & dcs_wpt_mask_m[5]))
    mask_match_m <= ((_mask_match_m_69 | (wpt_bmask[1] & dcs_wpt_mask_m[6])) | (wpt_bmask[0] & dcs_wpt_mask_m[7]))
    va_wpt_check_m <= (mask_match_m & (((va_wpt_rd_en_m & ld_inst_vld_m) & (~pref_inst_m)) | (va_wpt_wr_en_m & st_inst_vld_m)))
    pa_wpt_check_m <= (mask_match_m & (((pa_wpt_rd_en_m & ld_inst_vld_m) & (~pref_inst_m)) | (pa_wpt_wr_en_m & st_inst_vld_m)))
    lsu_va_watchpoint_b <= ((tgd_va_wp_47_16 & tgd_va_wp_15_3) & va_wpt_check_b)
    lsu_pa_watchpoint_b <= (((tgd_pa_wp_39_16 & tgd_pa_wp_15_3) & pa_wpt_check_b) & (~tlb_cam_mhit))
    asi_rtn_vld_2f <= arc_pid_ctl_2f[6]
    asi_rtn_excp_2f <= (arc_pid_ctl_2f[5] | arc_pid_ctl_2f[4])
    asi_rtn_rd_2f <= arc_pid_ctl_2f[3]
    asi_rtn_tid_2f <= arc_pid_ctl_2f[2..0]
    dcc_asi_rtn_excp <= asi_rtn_excp_3f
    dcc_asi_rtn_rd <= asi_rtn_rd_3f
    lsu_priv_action_b <= (priv_action_b & (~pref_inst_b))
    lsu_tlb_miss_b_ <= ((tlb_cam_hit | pref_inst_b) | dae_invalid_asi_b)
    lsu_daccess_prot_b <= (((st_inst_vld_b & (~tlb_tte_wbit_b)) & tlb_tte_vld_b) & (~access_exception_b))
    nop_pref_func <= (((~ld_rd_b[4]) & ld_rd_b[2]) | (ld_rd_b[3] & reduce_or(ld_rd_b[2..0])))
    pref_ice_b <= (pref_inst_b & (ld_rd_b[3..0] == lit(8, width: 4)))
    _pref_nop_b_70 = ((pgnum_b39_qual | nop_pref_func) | (altspace_ldst_b & ((~asi_legal_b) | ((~nofault_asi_b) & (~atomic_asi_b)))))
    _pref_nop_b_71 = (_pref_nop_b_70 | ((ld_rd_b[3..0] == lit(8, width: 4)) & (altspace_ldst_b | (~hpstate_hpriv_b))))
    pref_nop_b <= (pref_inst_b & _pref_nop_b_71)
    _dcc_any_exception_b_72 = ((((lsu_align_b | lsu_lddf_align_b) | lsu_stdf_align_b) | lsu_va_watchpoint_b) | lsu_pa_watchpoint_b)
    _dcc_any_exception_b_73 = ((((_dcc_any_exception_b_72 | lsu_dtmh_err_b) | priv_action_b) | (~tlb_cam_hit)) | lsu_dttp_err_b)
    _dcc_any_exception_b_74 = ((((_dcc_any_exception_b_73 | lsu_illegal_inst_b) | lsu_daccess_prot_b) | lsu_dtdp_err_b) | access_exception_b)
    dcc_any_exception_b <= ((_dcc_any_exception_b_74 | pref_nop_b) | lsu_perfmon_trap_b)
    lsu_tlu_dsfsr_ct_b <= context_enc_b
    if_indx_0_in <= mux((ifu_lsu_if_vld & (ifu_lsu_if_tid == lit(0, width: 3))), ifu_lsu_if_addr, if_indx_0)
    if_indx_1_in <= mux((ifu_lsu_if_vld & (ifu_lsu_if_tid == lit(1, width: 3))), ifu_lsu_if_addr, if_indx_1)
    if_indx_2_in <= mux((ifu_lsu_if_vld & (ifu_lsu_if_tid == lit(2, width: 3))), ifu_lsu_if_addr, if_indx_2)
    if_indx_3_in <= mux((ifu_lsu_if_vld & (ifu_lsu_if_tid == lit(3, width: 3))), ifu_lsu_if_addr, if_indx_3)
    if_indx_4_in <= mux((ifu_lsu_if_vld & (ifu_lsu_if_tid == lit(4, width: 3))), ifu_lsu_if_addr, if_indx_4)
    if_indx_5_in <= mux((ifu_lsu_if_vld & (ifu_lsu_if_tid == lit(5, width: 3))), ifu_lsu_if_addr, if_indx_5)
    if_indx_6_in <= mux((ifu_lsu_if_vld & (ifu_lsu_if_tid == lit(6, width: 3))), ifu_lsu_if_addr, if_indx_6)
    if_indx_7_in <= mux((ifu_lsu_if_vld & (ifu_lsu_if_tid == lit(7, width: 3))), ifu_lsu_if_addr, if_indx_7)
    dval_perror_b <= reduce_or(dval_perr_b)
    dtag_perror_b <= ((~dval_perror_b) & reduce_or(dtag_perr_b))
    _mhit_err_b_75 = ((tlb_cache_way_hit_b[0] & tlb_cache_way_hit_b[1]) | (tlb_cache_way_hit_b[0] & tlb_cache_way_hit_b[2]))
    _mhit_err_b_76 = ((_mhit_err_b_75 | (tlb_cache_way_hit_b[0] & tlb_cache_way_hit_b[3])) | (tlb_cache_way_hit_b[1] & tlb_cache_way_hit_b[2]))
    _mhit_err_b_77 = ((_mhit_err_b_76 | (tlb_cache_way_hit_b[1] & tlb_cache_way_hit_b[3])) | (tlb_cache_way_hit_b[2] & tlb_cache_way_hit_b[3]))
    mhit_err_b <= (((_mhit_err_b_77 & dcache_read_b) & cerer_dctm) & (~pgnum_b39_qual))
    mhit_error_b <= (mhit_err_b & (~(dval_perror_b | dtag_perror_b)))
    data_perror_b <= ((~((dval_perror_b | dtag_perror_b) | mhit_error_b)) & reduce_or(data_perr_b))
    dcc_perror_b <= (((dval_perror_b | reduce_or(dtag_perr_b)) | mhit_err_b) | reduce_or(data_perr_b))
    prty_ctxt <= (mux(tlb_context0_hit, tgd_prty_ctxt0_b, tgd_prty_ctxt1_b) & (~tlb_real_b))
    _tag_parity_78 = (((tlb_pgsize[2] & tgd_prty_256m_b) | (((~tlb_pgsize[2]) & tlb_pgsize[1]) & tgd_prty_4m_b)) | ((((~tlb_pgsize[2]) & (~tlb_pgsize[1])) & tlb_pgsize[0]) & tgd_prty_64k_b))
    tag_parity <= ((_tag_parity_78 | ((((~tlb_pgsize[2]) & (~tlb_pgsize[1])) & (~tlb_pgsize[0])) & tgd_prty_8k_b)) ^ prty_ctxt)
    lsu_dttp_err_b <= ((cerer_dttp & tlb_tte_vld_b) & (tag_parity ^ tlb_tag_parity))
    lsu_dtdp_err_b <= ((cerer_dtdp & tlb_tte_vld_b) & tlb_tte_data_parity)
    lsu_dtmh_err_b <= (cerer_dttm & tlb_cam_mhit)
    dcmiss_trap_m <= pmu_lsu_dcmiss_trap_m
    dtmiss_trap_m <= pmu_lsu_dtmiss_trap_m
    lsu_perfmon_trap_b <= ((dcmiss_trap_b & lsu_pmu_mem_type_b_0_0) | (dtmiss_trap_b & lsu_pmu_mem_type_b_1_1))
    l2miss_no_atomic_e <= (mux((lmc_bld_annul | lmc_bld_last_e), lmc_bld_miss_e, cid_l2miss) & (~cid_atomic))
    _l2lmiss_trap_e_79 = (((cid_tid == lit(0, width: 3)) & pmu_lsu_l2dmiss_trap_m[0]) | ((cid_tid == lit(1, width: 3)) & pmu_lsu_l2dmiss_trap_m[1]))
    _l2lmiss_trap_e_80 = ((_l2lmiss_trap_e_79 | ((cid_tid == lit(2, width: 3)) & pmu_lsu_l2dmiss_trap_m[2])) | ((cid_tid == lit(3, width: 3)) & pmu_lsu_l2dmiss_trap_m[3]))
    _l2lmiss_trap_e_81 = ((_l2lmiss_trap_e_80 | ((cid_tid == lit(4, width: 3)) & pmu_lsu_l2dmiss_trap_m[4])) | ((cid_tid == lit(5, width: 3)) & pmu_lsu_l2dmiss_trap_m[5]))
    l2lmiss_trap_e <= ((_l2lmiss_trap_e_81 | ((cid_tid == lit(6, width: 3)) & pmu_lsu_l2dmiss_trap_m[6])) | ((cid_tid == lit(7, width: 3)) & pmu_lsu_l2dmiss_trap_m[7]))
    load_complete_e <= (cic_rtn_cmplt & (~lmc_bld_annul))
    l2_perfmon_wb_cancel_m <= ((l2fill_vld_m & l2miss_no_atomic_m) & l2lmiss_trap_m)
    lsu_perfmon_trap_g <= ((l2lmiss_trap_m & l2miss_no_atomic_m) & load_complete_m)
    lsu_lsu_pmen_ <= (~lsu_lsu_pmen)
    dcc_sbd_e_clken <= (((dec_st_inst_e | casa_inst_m) | dcc_std_inst_m) | lsu_lsu_pmen_)
    dcc_sbd_m_clken <= ((sbd_m_clken | sbc_bst_in_prog_m) | lsu_lsu_pmen_)
    dcc_ldst_m_clken <= ((ld_inst_vld_m | st_inst_vld_m) | lsu_lsu_pmen_)
    _dcc_pm_clken_82 = (((((lsu_lsu_pmen_ | mbi_run_local) | ld_inst_unqual_e) | dec_st_inst_e) | dec_flush_inst_e) | dec_memstbar_inst_e)
    _dcc_pm_clken_83 = (((((_dcc_pm_clken_82 | ld_inst_vld_m) | st_inst_vld_m) | sync_inst_m) | ld_inst_vld_b) | st_inst_vld_b)
    dcc_pm_clken <= ((((_dcc_pm_clken_83 | sync_inst_b) | ld_inst_vld_w) | st_inst_vld_w) | sync_inst_w)
    ifu_indx_clken <= (lsu_lsu_pmen_ | ifu_lsu_if_vld)
    dcc_mbi_run <= mbi_run_local
    dca_parity_compare <= (dca_rparity_b == bist_cmp_data)
    dca_fail <= (bist_dca_cmp_en & (((~dcd_dca_data_compare[1]) | (~dcd_dca_data_compare[0])) | (~dca_parity_compare)))
    lru_fail <= (bist_lru_cmp_en & (lru_state_in_b != bist_cmp_data[5..0]))
    dcc_dmo_parity <= mux(dmo_dcmuxctl, dca_rparity_b[7..4], dca_rparity_b[3..0])
    dff_cerer_scanin <= scan_in
    dff_flush_b_scanin <= dff_cerer_scanout
    dff_flush_w_scanin <= dff_flush_b_scanout
    dff_asi_d_scanin <= dff_flush_w_scanout
    dff_dec_inst1_m_scanin <= dff_asi_d_scanout
    dff_sync_inst_scanin <= dff_dec_inst1_m_scanout
    dff_dec_ctl_m_scanin <= dff_sync_inst_scanout
    dff_dec_inst_b_scanin <= dff_dec_ctl_m_scanout
    dff_dec_ctl_b_scanin <= dff_dec_inst_b_scanout
    dff_tid_e_scanin <= dff_dec_ctl_b_scanout
    dff_tid_m_scanin <= dff_tid_e_scanout
    dff_tid_b_scanin <= dff_tid_m_scanout
    dff_tid_w_scanin <= dff_tid_b_scanout
    dff_altspace_m_scanin <= dff_tid_w_scanout
    dff_altspace_b_scanin <= dff_altspace_m_scanout
    dff_fpld_b_scanin <= dff_altspace_b_scanout
    dff_oddrd_scanin <= dff_fpld_b_scanout
    dff_rs2_m_scanin <= dff_oddrd_scanout
    dff_sba_par_scanin <= dff_rs2_m_scanout
    dff_early_ld_scanin <= dff_sba_par_scanout
    dff_sync_pipe_scanin <= dff_early_ld_scanout
    dff_sync_st_scanin <= dff_sync_pipe_scanout
    dc_enable_scanin <= dff_sync_st_scanout
    dff_l2fill_m_scanin <= dc_enable_scanout
    dff_l2fill_b_scanin <= dff_l2fill_m_scanout
    dff_ld_tid_b_scanin <= dff_l2fill_b_scanout
    dff_fp32_b_scanin <= dff_ld_tid_b_scanout
    dff_ld_vld_w_scanin <= dff_fp32_b_scanout
    dff_le_bits_scanin <= dff_ld_vld_w_scanout
    dff_tl_gt_0_scanin <= dff_le_bits_scanout
    dff_tlc_scanin <= dff_tl_gt_0_scanout
    dff_ct_scanin <= dff_tlc_scanout
    dff_asi_m_scanin <= dff_ct_scanout
    dff_asi_b_scanin <= dff_asi_m_scanout
    dff_int_asi_m_scanin <= dff_asi_b_scanout
    dff_int_asi_b_scanin <= dff_int_asi_m_scanout
    dff_int_asi_w_scanin <= dff_int_asi_b_scanout
    dff_wr_state_w_scanin <= dff_int_asi_w_scanout
    dff_tlu_asi_scanin <= dff_wr_state_w_scanout
    dff_stb_w3_scanin <= dff_tlu_asi_scanout
    dff_diag_reg_scanin <= dff_stb_w3_scanout
    dff_lru_data_b_scanin <= dff_diag_reg_scanout
    dff_new_lru_w_scanin <= dff_lru_data_b_scanout
    dff_new_lru_w2_scanin <= dff_new_lru_w_scanout
    dff_update_lru_scanin <= dff_new_lru_w2_scanout
    dff_sync_inst_w_scanin <= dff_update_lru_scanout
    dff_st_type_w_scanin <= dff_sync_inst_w_scanout
    dff_priv_state_e_scanin <= dff_st_type_w_scanout
    dff_priv_state_m_scanin <= dff_priv_state_e_scanout
    dff_priv_state_b_scanin <= dff_priv_state_m_scanout
    dff_usr_pg_access_b_scanin <= dff_priv_state_b_scanout
    dff_excp_b_scanin <= dff_usr_pg_access_b_scanout
    dff_wpt_scanin <= dff_excp_b_scanout
    dff_asi_g_scanin <= dff_wpt_scanout
    dff_except_scanin <= dff_asi_g_scanout
    dff_fgu_excp_w_scanin <= dff_except_scanout
    dff_if_indx_0_scanin <= dff_fgu_excp_w_scanout
    dff_if_indx_1_scanin <= dff_if_indx_0_scanout
    dff_if_indx_2_scanin <= dff_if_indx_1_scanout
    dff_if_indx_3_scanin <= dff_if_indx_2_scanout
    dff_if_indx_4_scanin <= dff_if_indx_3_scanout
    dff_if_indx_5_scanin <= dff_if_indx_4_scanout
    dff_if_indx_6_scanin <= dff_if_indx_5_scanout
    dff_if_indx_7_scanin <= dff_if_indx_6_scanout
    dff_way_vld_b_scanin <= dff_if_indx_7_scanout
    dff_l2miss_scanin <= dff_way_vld_b_scanout
    dff_pmu_trap_scanin <= dff_l2miss_scanout
    dff_pwr_mgmt_scanin <= dff_pmu_trap_scanout
    dff_bist_run_scanin <= dff_pwr_mgmt_scanout
    dff_bist_in_scanin <= dff_bist_run_scanout
    dff_bist_fail_scanin <= dff_bist_in_scanout
    spares_scanin <= dff_bist_fail_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    dff_cerer_din <= cat(
      tlu_cerer_dttp, tlu_cerer_dttm, tlu_cerer_dtdp, tlu_cerer_dcvp, tlu_cerer_dctp, tlu_cerer_dctm,
      tlu_cerer_dcdp
    )
    cerer_dcdp <= dff_cerer_dout[0]
    cerer_dctm <= dff_cerer_dout[1]
    cerer_dctp <= dff_cerer_dout[2]
    cerer_dcvp <= dff_cerer_dout[3]
    cerer_dtdp <= dff_cerer_dout[4]
    cerer_dttm <= dff_cerer_dout[5]
    cerer_dttp <= dff_cerer_dout[6]
    dff_flush_b_din <= cat(dec_flush_lm, exu_error_qual_m, exu_va_oor_m)
    exu_va_oor_b <= dff_flush_b_dout[0]
    exu_error_pre_b <= dff_flush_b_dout[1]
    pipe_flush_b <= dff_flush_b_dout[2]
    dff_asi_d_din <= cat(dec_imm_asi_vld_d, asi_d, dec_altspace_d, dcs_dmmu_enable_d, dec_ld_inst_d)
    ld_inst_unqual_e <= dff_asi_d_dout[0]
    dmmu_enable_e <= dff_asi_d_dout[1]
    altspace_e <= dff_asi_d_dout[2]
    dcc_asi_e <= dff_asi_d_dout[10..3]
    dcc_imm_asi_vld_e <= dff_asi_d_dout[11]
    dff_dec_inst1_m_din <= cat(
      dec_ld_inst_e, dec_st_inst_e, dec_fpldst_inst_e, pref_inst_qual_e, dec_casa_inst_e,
      dec_ldstub_inst_e, dec_swap_inst_e, dec_ldst_dbl_e, dec_sr_inst_e, dec_pr_inst_e,
      dec_hpr_inst_e, dec_fsr_ldst_e, dcc_imm_asi_vld_e
    )
    imm_asi_vld_m <= dff_dec_inst1_m_dout[0]
    fsr_ldst_m <= dff_dec_inst1_m_dout[1]
    hpr_inst_m <= dff_dec_inst1_m_dout[2]
    pr_inst_m <= dff_dec_inst1_m_dout[3]
    sr_inst_m <= dff_dec_inst1_m_dout[4]
    ldst_dbl_m <= dff_dec_inst1_m_dout[5]
    swap_inst_pre_m <= dff_dec_inst1_m_dout[6]
    ldstub_inst_pre_m <= dff_dec_inst1_m_dout[7]
    casa_inst_pre_m <= dff_dec_inst1_m_dout[8]
    pref_inst_m <= dff_dec_inst1_m_dout[9]
    fpldst_inst_vld_m <= dff_dec_inst1_m_dout[10]
    st_inst_vld_m <= dff_dec_inst1_m_dout[11]
    ld_inst_vld_m <= dff_dec_inst1_m_dout[12]
    dff_sync_inst_din <= cat(dec_memstbar_inst_e, dec_flush_inst_e, sync_inst_m)
    sync_inst_pre_b <= dff_sync_inst_dout[0]
    flush_inst_m <= dff_sync_inst_dout[1]
    mb_inst_m <= dff_sync_inst_dout[2]
    dff_dec_ctl_m_din <= cat(dec_ldst_sz_e, dec_lsu_rd_e, dec_sign_ext_e)
    sign_ext_m <= dff_dec_ctl_m_dout[0]
    ld_rd_inst_m <= dff_dec_ctl_m_dout[5..1]
    ldst_sz_m <= dff_dec_ctl_m_dout[7..6]
    dff_dec_inst_b_din <= cat(
      ld_inst_vld_m, st_inst_vld_m, fpldst_inst_vld_m, pref_inst_m, casa_inst_m, ldst_dbl_m, atomic_m,
      asi_type_m
    )
    asi_type_b <= dff_dec_inst_b_dout[1..0]
    atomic_b <= dff_dec_inst_b_dout[2]
    ldst_dbl_b <= dff_dec_inst_b_dout[3]
    casa_inst_b <= dff_dec_inst_b_dout[4]
    pref_inst_b <= dff_dec_inst_b_dout[5]
    fpldst_inst_vld_b <= dff_dec_inst_b_dout[6]
    st_inst_vld_b <= dff_dec_inst_b_dout[7]
    ld_inst_vld_b <= dff_dec_inst_b_dout[8]
    dff_dec_ctl_b_din <= cat(ldst_sz_mod_m, ld_rd_m)
    ld_rd_b <= dff_dec_ctl_b_dout[4..0]
    ldst_sz_b <= dff_dec_ctl_b_dout[6..5]
    tid_e <= dff_tid_e_dout
    tid_m <= dff_tid_m_dout
    tid_b <= dff_tid_b_dout
    tid_w <= dff_tid_w_dout
    rs2_m <= dff_rs2_m_dout
    sync_st <= dff_sync_st_dout
    dc_enable_din <= cat(dcache_enable_e, dcache_enable_m, dcache_nodiag_read_e, dcache_read_m, dcc_dca_rvld_e)
    dcc_dca_rvld_m <= dc_enable_dout[0]
    dcache_read_b <= dc_enable_dout[1]
    dcache_nodiag_read_m <= dc_enable_dout[2]
    dcache_enable_b <= dc_enable_dout[3]
    dcache_enable_m <= dc_enable_dout[4]
    dff_l2fill_b_din <= cat(int_fill_or_byp_m, fp_fill_or_byp_m, exu_ld_m, fgu_fld_m)
    lsu_fgu_fld_b <= dff_l2fill_b_dout[0]
    lsu_exu_ld_b <= dff_l2fill_b_dout[1]
    fp_fill_or_byp_b <= dff_l2fill_b_dout[2]
    int_fill_or_byp_b <= dff_l2fill_b_dout[3]
    ld_tid_b <= dff_ld_tid_b_dout
    dff_fp32_b_din <= cat(fld_32b_m, fld_odd32b_m, fld_sxt_fsr_m, return_rd_m)
    return_rd_b <= dff_fp32_b_dout[4..0]
    fld_sxt_fsr_b <= dff_fp32_b_dout[5]
    fld_odd32b_b <= dff_fp32_b_dout[6]
    fld_32b_b <= dff_fp32_b_dout[7]
    dff_ld_vld_w_din <= cat(exu_ld_vld_b, fgu_fld_vld_b)
    fgu_fld_vld_w <= dff_ld_vld_w_dout[0]
    exu_ld_vld_w <= dff_ld_vld_w_dout[1]
    dff_le_bits_din <= cat(pstate_cle_d, pstate_cle_e, pstate_cle_m)
    pstate_cle_b <= dff_le_bits_dout[0]
    pstate_cle_m <= dff_le_bits_dout[1]
    pstate_cle_e <= dff_le_bits_dout[2]
    adc_lsu_va_m <= lsu_va_m[11..3]
    dff_tl_gt_0_din <= cat(tlu_tl_gt_0, tl_gt_0_d, tl_gt_0_e)
    tl_gt_0_m <= dff_tl_gt_0_dout[0]
    tl_gt_0_e <= dff_tl_gt_0_dout[1]
    tl_gt_0 <= dff_tl_gt_0_dout[9..2]
    dff_tlc_din <= cat(
      tlc_wr_or_demap, tlc_use_primary_context_c0, tlc_use_secondary_context_c0,
      tlc_use_primary_context_c1, tlc_use_secondary_context_c1
    )
    tlc_use_secondary_context_c2 <= dff_tlc_dout[0]
    tlc_use_primary_context_c2 <= dff_tlc_dout[1]
    tlc_use_secondary_context_c1 <= dff_tlc_dout[2]
    tlc_use_primary_context_c1 <= dff_tlc_dout[3]
    wr_or_demap <= dff_tlc_dout[4]
    dff_ct_din <= cat(context_enc_e, context_enc_m)
    context_enc_b <= dff_ct_dout[1..0]
    context_enc_m <= dff_ct_dout[3..2]
    dff_asi_m_din <= cat(blk_asi_e, asi_internal_e, as_if_user_asi_e, asi_legal_e_unqual, asx_e)
    dcc_asi_m <= dff_asi_m_dout[7..0]
    asi_legal_m_unqual <= dff_asi_m_dout[8]
    as_if_user_asi_m <= dff_asi_m_dout[9]
    asi_internal_m <= dff_asi_m_dout[10]
    blk_asi_m <= dff_asi_m_dout[11]
    dff_asi_b_din <= cat(
      asi_internal_m, lendian_asi_m, asi_rngf_m, asi_sync_m, blk_asi_m, quad_asi_m, atomic_asi_m,
      dcc_asi_load_m, asi_store_m, asi_iomap_m, asi_indet_m, binit_quad_asi_m, pst_asi_m,
      nofault_asi_m, quad_ld_m, dcc_asi_m, asi_legal_m
    )
    asi_legal_b <= dff_asi_b_dout[0]
    dcc_asi_b <= dff_asi_b_dout[8..1]
    quad_ldd_b <= dff_asi_b_dout[9]
    nofault_asi_b <= dff_asi_b_dout[10]
    pst_asi_b <= dff_asi_b_dout[11]
    binit_quad_asi_b <= dff_asi_b_dout[12]
    asi_indet_b <= dff_asi_b_dout[13]
    dcc_asi_iomap_b <= dff_asi_b_dout[14]
    asi_store_b <= dff_asi_b_dout[15]
    dcc_asi_load_b <= dff_asi_b_dout[16]
    atomic_asi_b <= dff_asi_b_dout[17]
    quad_asi_b <= dff_asi_b_dout[18]
    blk_asi_b <= dff_asi_b_dout[19]
    asi_sync_b <= dff_asi_b_dout[20]
    asi_rngf_b <= dff_asi_b_dout[21]
    lendian_asi_b <= dff_asi_b_dout[22]
    asi_internal_b <= dff_asi_b_dout[23]
    dff_int_asi_m_din <= cat(stb_diag_rd_e, asi_dca_diag_e, asi_dta_diag_e)
    asi_dta_diag_m <= dff_int_asi_m_dout[0]
    asi_dca_diag_m <= dff_int_asi_m_dout[1]
    dcc_stb_diag_rd_m <= dff_int_asi_m_dout[2]
    dff_int_asi_b_din <= cat(
      lsu_asi_rd_m, dcc_wtchpt_rd_m, asi_dca_diag_rd_m, dcc_stb_diag_rd_m, asi_dcd_diag_rd_m,
      asi_dta_diag_rd_m, wr_error_inj_m, asi_cache_diag_wr_m, tlb_tag_read_m, tlb_data_read_m
    )
    dcc_tlb_data_read_b <= dff_int_asi_b_dout[0]
    dcc_tlb_tag_read_b <= dff_int_asi_b_dout[1]
    asi_cache_diag_wr_b <= dff_int_asi_b_dout[2]
    wr_error_inj_b <= dff_int_asi_b_dout[3]
    dcc_rd_dt_diag_b <= dff_int_asi_b_dout[4]
    asi_dcd_diag_rd_b <= dff_int_asi_b_dout[5]
    stb_diag_rd_b <= dff_int_asi_b_dout[6]
    asi_dca_diag_rd_b <= dff_int_asi_b_dout[7]
    dcc_wtchpt_rd_b <= dff_int_asi_b_dout[8]
    lsu_asi_rd_b <= dff_int_asi_b_dout[9]
    dff_int_asi_w_din <= cat(lsu_asi_sel_b, stb_diag_rd_b, asi_cache_diag_wr_b, dcc_asi_b[0])
    asi_dta_not_dca_diag_w <= dff_int_asi_w_dout[0]
    asi_cache_diag_wr_w <= dff_int_asi_w_dout[1]
    stb_diag_rd_w <= dff_int_asi_w_dout[2]
    lsu_asi_sel_w <= dff_int_asi_w_dout[3]
    dff_wr_state_w_din <= cat(
      asi_wtchpt_wr_b, asi_ctl_reg_wr_b, asi_diag_reg_wr_b, sbd_st_data_b, asi_wr_pwr_mgmt_b,
      wr_error_inj_b, asi_ceter_wr_b
    )
    asi_ceter_wr_w <= dff_wr_state_w_dout[0]
    wr_error_inj_w <= dff_wr_state_w_dout[1]
    asi_wr_pwr_mgmt_w <= dff_wr_state_w_dout[2]
    st_data_w <= dff_wr_state_w_dout[4..3]
    asi_diag_reg_wr_w <= dff_wr_state_w_dout[5]
    asi_ctl_reg_wr_w <= dff_wr_state_w_dout[6]
    asi_wtchpt_wr_w <= dff_wr_state_w_dout[7]
    dff_tlu_asi_din <= cat(tlu_asi_0_valid, tlu_asi_1_valid, tlu_asi_0_tid, tlu_asi_1_tid)
    reload_asi_1_tid <= dff_tlu_asi_dout[1..0]
    reload_asi_0_tid <= dff_tlu_asi_dout[3..2]
    reload_asi_1_valid <= dff_tlu_asi_dout[4]
    reload_asi_0_valid <= dff_tlu_asi_dout[5]
    dff_stb_w3_din <= cat(
      stb_diag_rd_w_qual, va_w[7..1], stb_data_rd_w2, stb_ecc_rd_w2, stb_ctl_rd_w2, stb_ptr_rd_w2,
      stb_addr_rd_w2
    )
    stb_addr_rd_w3 <= dff_stb_w3_dout[0]
    stb_ptr_rd_w3 <= dff_stb_w3_dout[1]
    stb_ctl_rd_w3 <= dff_stb_w3_dout[2]
    stb_ecc_rd_w3 <= dff_stb_w3_dout[3]
    stb_data_rd_w3 <= dff_stb_w3_dout[4]
    va_w2 <= dff_stb_w3_dout[11..5]
    stb_diag_rd_w2 <= dff_stb_w3_dout[12]
    diag_reg <= dff_diag_reg_dout
    lru_state_in_b <= dff_lru_data_b_dout
    dff_new_lru_w_din <= cat(new_lru_state_b, lru_state_b, ld_inst_vld_b)
    ld_inst_vld_w <= dff_new_lru_w_dout[0]
    old_lru_state_w <= dff_new_lru_w_dout[6..1]
    new_lru_state_w <= dff_new_lru_w_dout[12..7]
    dff_new_lru_w2_din <= cat(lru_state_w, ld_inst_vld_w)
    ld_inst_vld_w2 <= dff_new_lru_w2_dout[0]
    lru_state_w2 <= dff_new_lru_w2_dout[6..1]
    dff_update_lru_din <= cat(update_lru_noraw_b, update_lru_raw_b, lsu_va_b)
    va_w <= dff_update_lru_dout[17..0]
    update_lru_raw_w <= dff_update_lru_dout[18]
    update_lru_noraw_w <= dff_update_lru_dout[19]
    dff_st_type_w_din <= cat(st_rq_type_b, st_inst_vld_b)
    st_inst_vld_w <= dff_st_type_w_dout[0]
    dcc_st_rq_type_w <= dff_st_type_w_dout[2..1]
    dff_priv_state_e_din <= cat(pstate_priv_d, hpstate_hpriv_d)
    hpstate_hpriv_e <= dff_priv_state_e_dout[0]
    pstate_priv_e <= dff_priv_state_e_dout[1]
    dff_priv_state_m_din <= cat(pstate_priv_e, hpstate_hpriv_e)
    hpstate_hpriv_m <= dff_priv_state_m_dout[0]
    pstate_priv_m <= dff_priv_state_m_dout[1]
    dff_priv_state_b_din <= cat(pstate_priv_m_in, hpstate_hpriv_m_in)
    hpstate_hpriv_b <= dff_priv_state_b_dout[0]
    pstate_priv_b <= dff_priv_state_b_dout[1]
    dff_excp_b_din <= cat(dae_invalid_asi_m, dcc_tlb_bypass, tlb_bypass_m, dcc_tlb_real, tlb_real_m)
    tlb_real_b <= dff_excp_b_dout[0]
    tlb_real_m <= dff_excp_b_dout[1]
    tlb_bypass_b <= dff_excp_b_dout[2]
    tlb_bypass_m <= dff_excp_b_dout[3]
    dae_invalid_asi_b <= dff_excp_b_dout[4]
    dff_wpt_din <= cat(va_wpt_check_m, pa_wpt_check_m)
    pa_wpt_check_b <= dff_wpt_dout[0]
    va_wpt_check_b <= dff_wpt_dout[1]
    dff_asi_g_din <= cat(asi_rtn_vld_2f, asi_rtn_excp_2f, asi_rtn_rd_2f, asi_rtn_tid_2f)
    asi_rtn_tid_3f <= dff_asi_g_dout[2..0]
    asi_rtn_rd_3f <= dff_asi_g_dout[3]
    asi_rtn_excp_3f <= dff_asi_g_dout[4]
    asi_rtn_vld_3f <= dff_asi_g_dout[5]
    dff_except_din <= cat(mem_addr_not_aligned, lddf_not_aligned, stdf_not_aligned, priv_action_m, illegal_inst_m)
    lsu_illegal_inst_b <= dff_except_dout[0]
    priv_action_b <= dff_except_dout[1]
    lsu_stdf_align_b <= dff_except_dout[2]
    lsu_lddf_align_b <= dff_except_dout[3]
    lsu_align_b <= dff_except_dout[4]
    dff_fgu_excp_w_din <= (dcc_any_exception_b | exu_error_b)
    if_indx_0 <= dff_if_indx_0_dout
    if_indx_1 <= dff_if_indx_1_dout
    if_indx_2 <= dff_if_indx_2_dout
    if_indx_3 <= dff_if_indx_3_dout
    if_indx_4 <= dff_if_indx_4_dout
    if_indx_5 <= dff_if_indx_5_dout
    if_indx_6 <= dff_if_indx_6_dout
    if_indx_7 <= dff_if_indx_7_dout
    cache_way_vld_b <= dff_way_vld_b_dout
    dff_pmu_trap_din <= cat(dcmiss_trap_m, dtmiss_trap_m, l2lmiss_trap_e, load_complete_e)
    load_complete_m <= dff_pmu_trap_dout[0]
    l2lmiss_trap_m <= dff_pmu_trap_dout[1]
    dtmiss_trap_b <= dff_pmu_trap_dout[2]
    dcmiss_trap_b <= dff_pmu_trap_dout[3]
    dff_bist_in_din <= cat(
      mbi_dca_read_en, bist_dca_rd_1, mbi_lru_read_en, bist_lru_rd_1, mbi_dtb_cam_en_pre,
      tlb_cam_en_pre, mbi_scm_cam_en_pre, mbi_dtb_read_en
    )
    bist_dtb_read_en <= dff_bist_in_dout[0]
    mbi_scm_cam_en <= dff_bist_in_dout[1]
    bist_cam_en <= dff_bist_in_dout[2]
    tlb_cam_en_pre <= dff_bist_in_dout[3]
    bist_lru_cmp_en <= dff_bist_in_dout[4]
    bist_lru_rd_1 <= dff_bist_in_dout[5]
    bist_dca_cmp_en <= dff_bist_in_dout[6]
    bist_dca_rd_1 <= dff_bist_in_dout[7]
    dff_bist_fail_din <= cat(dca_fail, lru_fail)
    lsu_mbi_lru_fail <= dff_bist_fail_dout[0]
    lsu_mbi_dca_fail <= dff_bist_fail_dout[1]
    ldst_sz_mod_m_0_0 <= ((ldst_sz_m[0] & ((~asi_sz_byte_m) | (~asi_legal_m))) | (asi_sz_hw_m & asi_legal_m))
    ldst_sz_mod_m_1_1 <= (((ldst_sz_m[1] & (~asi_sz_byte_m)) & (~asi_sz_hw_m)) | (ldst_sz_m[1] & (~asi_legal_m)))
    ldst_sz_mod_m <= cat(ldst_sz_mod_m_1_1, ldst_sz_mod_m_0_0)
    asi_type_m_0_0 <= ((sr_inst_m | hpr_inst_m) & (ld_inst_vld_m | st_inst_vld_m))
    asi_type_m_1_1 <= ((pr_inst_m | hpr_inst_m) & (ld_inst_vld_m | st_inst_vld_m))
    asi_type_m <= cat(asi_type_m_1_1, asi_type_m_0_0)
    thread_w_0_0 <= (((~tid_w[2]) & (~tid_w[1])) & (~tid_w[0]))
    thread_w_1_1 <= (((~tid_w[2]) & (~tid_w[1])) & tid_w[0])
    thread_w_2_2 <= (((~tid_w[2]) & tid_w[1]) & (~tid_w[0]))
    thread_w_3_3 <= (((~tid_w[2]) & tid_w[1]) & tid_w[0])
    thread_w_4_4 <= ((tid_w[2] & (~tid_w[1])) & (~tid_w[0]))
    thread_w_5_5 <= ((tid_w[2] & (~tid_w[1])) & tid_w[0])
    thread_w_6_6 <= ((tid_w[2] & tid_w[1]) & (~tid_w[0]))
    thread_w_7_7 <= ((tid_w[2] & tid_w[1]) & tid_w[0])
    thread_w <= cat(
      thread_w_7_7, thread_w_6_6, thread_w_5_5, thread_w_4_4, thread_w_3_3, thread_w_2_2,
      thread_w_1_1, thread_w_0_0
    )
    ldst_bmask_0_0 <= (((ldst_dword | ((lsu_va_m[2] & lsu_va_m[1]) & ldst_hword)) | (lsu_va_m[2] & ldst_word)) | ((lsu_va_m[2] & lsu_va_m[1]) & lsu_va_m[0]))
    ldst_bmask_1_1 <= ((ldst_dword | (lsu_va_m[2] & ldst_word)) | ((lsu_va_m[2] & lsu_va_m[1]) & (~lsu_va_m[0])))
    ldst_bmask_2_2 <= ((ldst_dword | ((lsu_va_m[2] & (~lsu_va_m[1])) & (~ldst_byte))) | ((lsu_va_m[2] & (~lsu_va_m[1])) & lsu_va_m[0]))
    ldst_bmask_3_3 <= (ldst_dword | ((lsu_va_m[2] & (~lsu_va_m[1])) & (~lsu_va_m[0])))
    _ldst_bmask_4_4_84 = ((((~lsu_va_m[2]) & lsu_va_m[1]) & ldst_hword) | (((~lsu_va_m[2]) & (~ldst_byte)) & (~ldst_hword)))
    ldst_bmask_4_4 <= (_ldst_bmask_4_4_84 | (((~lsu_va_m[2]) & lsu_va_m[1]) & lsu_va_m[0]))
    ldst_bmask_5_5 <= ((((~lsu_va_m[2]) & (~ldst_byte)) & (~ldst_hword)) | (((~lsu_va_m[2]) & lsu_va_m[1]) & (~lsu_va_m[0])))
    ldst_bmask_6_6 <= ((((~lsu_va_m[2]) & (~lsu_va_m[1])) & (~ldst_byte)) | (((~lsu_va_m[2]) & (~lsu_va_m[1])) & lsu_va_m[0]))
    ldst_bmask_7_7 <= (((~lsu_va_m[2]) & (~lsu_va_m[1])) & (~lsu_va_m[0]))
    ldst_bmask <= cat(
      ldst_bmask_7_7, ldst_bmask_6_6, ldst_bmask_5_5, ldst_bmask_4_4, ldst_bmask_3_3, ldst_bmask_2_2,
      ldst_bmask_1_1, ldst_bmask_0_0
    )
    lsu_sync_0_0 <= (sync_pipe & thread0_b)
    lsu_sync_1_1 <= (sync_pipe & thread1_b)
    lsu_sync_2_2 <= (sync_pipe & thread2_b)
    lsu_sync_3_3 <= (sync_pipe & thread3_b)
    lsu_sync_4_4 <= (sync_pipe & thread4_b)
    lsu_sync_5_5 <= (sync_pipe & thread5_b)
    lsu_sync_6_6 <= (sync_pipe & thread6_b)
    lsu_sync_7_7 <= (sync_pipe & thread7_b)
    lsu_sync <= cat(
      lsu_sync_7_7, lsu_sync_6_6, lsu_sync_5_5, lsu_sync_4_4, lsu_sync_3_3, lsu_sync_2_2,
      lsu_sync_1_1, lsu_sync_0_0
    )
    _lsu_complete_0_0_85 = ((((cic_rtn_cmplt & (cid_tid == lit(0, width: 3))) & (~lmc_bld_annul)) | lmc_thrd_byp_sel_e[0]) | lsu_block_store_alloc[0])
    lsu_complete_0_0 <= (((_lsu_complete_0_0_85 | lmc_pref_issued[0]) | lsu_trap_flush[0]) | (sync_st[0] & lsu_block_store_kill[0]))
    _lsu_complete_1_1_86 = ((((cic_rtn_cmplt & (cid_tid == lit(1, width: 3))) & (~lmc_bld_annul)) | lmc_thrd_byp_sel_e[1]) | lsu_block_store_alloc[1])
    lsu_complete_1_1 <= (((_lsu_complete_1_1_86 | lmc_pref_issued[1]) | lsu_trap_flush[1]) | (sync_st[1] & lsu_block_store_kill[1]))
    _lsu_complete_2_2_87 = ((((cic_rtn_cmplt & (cid_tid == lit(2, width: 3))) & (~lmc_bld_annul)) | lmc_thrd_byp_sel_e[2]) | lsu_block_store_alloc[2])
    lsu_complete_2_2 <= (((_lsu_complete_2_2_87 | lmc_pref_issued[2]) | lsu_trap_flush[2]) | (sync_st[2] & lsu_block_store_kill[2]))
    _lsu_complete_3_3_88 = ((((cic_rtn_cmplt & (cid_tid == lit(3, width: 3))) & (~lmc_bld_annul)) | lmc_thrd_byp_sel_e[3]) | lsu_block_store_alloc[3])
    lsu_complete_3_3 <= (((_lsu_complete_3_3_88 | lmc_pref_issued[3]) | lsu_trap_flush[3]) | (sync_st[3] & lsu_block_store_kill[3]))
    _lsu_complete_4_4_89 = ((((cic_rtn_cmplt & (cid_tid == lit(4, width: 3))) & (~lmc_bld_annul)) | lmc_thrd_byp_sel_e[4]) | lsu_block_store_alloc[4])
    lsu_complete_4_4 <= (((_lsu_complete_4_4_89 | lmc_pref_issued[4]) | lsu_trap_flush[4]) | (sync_st[4] & lsu_block_store_kill[4]))
    _lsu_complete_5_5_90 = ((((cic_rtn_cmplt & (cid_tid == lit(5, width: 3))) & (~lmc_bld_annul)) | lmc_thrd_byp_sel_e[5]) | lsu_block_store_alloc[5])
    lsu_complete_5_5 <= (((_lsu_complete_5_5_90 | lmc_pref_issued[5]) | lsu_trap_flush[5]) | (sync_st[5] & lsu_block_store_kill[5]))
    _lsu_complete_6_6_91 = ((((cic_rtn_cmplt & (cid_tid == lit(6, width: 3))) & (~lmc_bld_annul)) | lmc_thrd_byp_sel_e[6]) | lsu_block_store_alloc[6])
    lsu_complete_6_6 <= (((_lsu_complete_6_6_91 | lmc_pref_issued[6]) | lsu_trap_flush[6]) | (sync_st[6] & lsu_block_store_kill[6]))
    _lsu_complete_7_7_92 = ((((cic_rtn_cmplt & (cid_tid == lit(7, width: 3))) & (~lmc_bld_annul)) | lmc_thrd_byp_sel_e[7]) | lsu_block_store_alloc[7])
    lsu_complete_7_7 <= (((_lsu_complete_7_7_92 | lmc_pref_issued[7]) | lsu_trap_flush[7]) | (sync_st[7] & lsu_block_store_kill[7]))
    lsu_complete <= cat(
      lsu_complete_7_7, lsu_complete_6_6, lsu_complete_5_5, lsu_complete_4_4, lsu_complete_3_3,
      lsu_complete_2_2, lsu_complete_1_1, lsu_complete_0_0
    )
    _dcc_alt_rsel_way_m_0_0_93 = ((((asi_dca_diag_rd_m & (~mbi_run_local)) & (~lsu_va_m[12])) & (~lsu_va_m[11])) | ((mbi_run_local & (~bist_addr_1[3])) & (~bist_addr_1[2])))
    dcc_alt_rsel_way_m_0_0 <= (_dcc_alt_rsel_way_m_0_0_93 | (~(asi_dca_diag_rd_m | mbi_run_local)))
    dcc_alt_rsel_way_m_1_1 <= mux(mbi_run_local, ((~bist_addr_1[3]) & bist_addr_1[2]), ((asi_dca_diag_rd_m & (~lsu_va_m[12])) & lsu_va_m[11]))
    dcc_alt_rsel_way_m_2_2 <= mux(mbi_run_local, (bist_addr_1[3] & (~bist_addr_1[2])), ((asi_dca_diag_rd_m & lsu_va_m[12]) & (~lsu_va_m[11])))
    dcc_alt_rsel_way_m_3_3 <= mux(mbi_run_local, (bist_addr_1[3] & bist_addr_1[2]), ((asi_dca_diag_rd_m & lsu_va_m[12]) & lsu_va_m[11]))
    dcc_alt_rsel_way_m <= cat(
      dcc_alt_rsel_way_m_3_3, dcc_alt_rsel_way_m_2_2, dcc_alt_rsel_way_m_1_1, dcc_alt_rsel_way_m_0_0
    )
    fill_bit_wen_e_0_0 <= ((((~lmd_fill_addr_e[2]) & (~lmd_fill_addr_e[1])) & (~lmd_fill_way_e[1])) & (~lmd_fill_way_e[0]))
    fill_bit_wen_e_1_1 <= ((((~lmd_fill_addr_e[2]) & (~lmd_fill_addr_e[1])) & (~lmd_fill_way_e[1])) & lmd_fill_way_e[0])
    fill_bit_wen_e_2_2 <= ((((~lmd_fill_addr_e[2]) & (~lmd_fill_addr_e[1])) & lmd_fill_way_e[1]) & (~lmd_fill_way_e[0]))
    fill_bit_wen_e_3_3 <= ((((~lmd_fill_addr_e[2]) & (~lmd_fill_addr_e[1])) & lmd_fill_way_e[1]) & lmd_fill_way_e[0])
    fill_bit_wen_e_4_4 <= ((((~lmd_fill_addr_e[2]) & lmd_fill_addr_e[1]) & (~lmd_fill_way_e[1])) & (~lmd_fill_way_e[0]))
    fill_bit_wen_e_5_5 <= ((((~lmd_fill_addr_e[2]) & lmd_fill_addr_e[1]) & (~lmd_fill_way_e[1])) & lmd_fill_way_e[0])
    fill_bit_wen_e_6_6 <= ((((~lmd_fill_addr_e[2]) & lmd_fill_addr_e[1]) & lmd_fill_way_e[1]) & (~lmd_fill_way_e[0]))
    fill_bit_wen_e_7_7 <= ((((~lmd_fill_addr_e[2]) & lmd_fill_addr_e[1]) & lmd_fill_way_e[1]) & lmd_fill_way_e[0])
    fill_bit_wen_e_8_8 <= (((lmd_fill_addr_e[2] & (~lmd_fill_addr_e[1])) & (~lmd_fill_way_e[1])) & (~lmd_fill_way_e[0]))
    fill_bit_wen_e_9_9 <= (((lmd_fill_addr_e[2] & (~lmd_fill_addr_e[1])) & (~lmd_fill_way_e[1])) & lmd_fill_way_e[0])
    fill_bit_wen_e_10_10 <= (((lmd_fill_addr_e[2] & (~lmd_fill_addr_e[1])) & lmd_fill_way_e[1]) & (~lmd_fill_way_e[0]))
    fill_bit_wen_e_11_11 <= (((lmd_fill_addr_e[2] & (~lmd_fill_addr_e[1])) & lmd_fill_way_e[1]) & lmd_fill_way_e[0])
    fill_bit_wen_e_12_12 <= (((lmd_fill_addr_e[2] & lmd_fill_addr_e[1]) & (~lmd_fill_way_e[1])) & (~lmd_fill_way_e[0]))
    fill_bit_wen_e_13_13 <= (((lmd_fill_addr_e[2] & lmd_fill_addr_e[1]) & (~lmd_fill_way_e[1])) & lmd_fill_way_e[0])
    fill_bit_wen_e_14_14 <= (((lmd_fill_addr_e[2] & lmd_fill_addr_e[1]) & lmd_fill_way_e[1]) & (~lmd_fill_way_e[0]))
    fill_bit_wen_e_15_15 <= (((lmd_fill_addr_e[2] & lmd_fill_addr_e[1]) & lmd_fill_way_e[1]) & lmd_fill_way_e[0])
    fill_bit_wen_e <= cat(
      fill_bit_wen_e_15_15, fill_bit_wen_e_14_14, fill_bit_wen_e_13_13, fill_bit_wen_e_12_12,
      fill_bit_wen_e_11_11, fill_bit_wen_e_10_10, fill_bit_wen_e_9_9, fill_bit_wen_e_8_8,
      fill_bit_wen_e_7_7, fill_bit_wen_e_6_6, fill_bit_wen_e_5_5, fill_bit_wen_e_4_4,
      fill_bit_wen_e_3_3, fill_bit_wen_e_2_2, fill_bit_wen_e_1_1, fill_bit_wen_e_0_0
    )
    dcc_asi_reload_sel_0_0 <= (((~reload_asi_0_tid[1]) & (~reload_asi_0_tid[0])) & reload_asi_0_valid)
    dcc_asi_reload_sel_1_1 <= (((~reload_asi_0_tid[1]) & reload_asi_0_tid[0]) & reload_asi_0_valid)
    dcc_asi_reload_sel_2_2 <= ((reload_asi_0_tid[1] & (~reload_asi_0_tid[0])) & reload_asi_0_valid)
    dcc_asi_reload_sel_3_3 <= ((reload_asi_0_tid[1] & reload_asi_0_tid[0]) & reload_asi_0_valid)
    dcc_asi_reload_sel_4_4 <= (((~reload_asi_1_tid[1]) & (~reload_asi_1_tid[0])) & reload_asi_1_valid)
    dcc_asi_reload_sel_5_5 <= (((~reload_asi_1_tid[1]) & reload_asi_1_tid[0]) & reload_asi_1_valid)
    dcc_asi_reload_sel_6_6 <= ((reload_asi_1_tid[1] & (~reload_asi_1_tid[0])) & reload_asi_1_valid)
    dcc_asi_reload_sel_7_7 <= ((reload_asi_1_tid[1] & reload_asi_1_tid[0]) & reload_asi_1_valid)
    dcc_asi_reload_sel <= cat(
      dcc_asi_reload_sel_7_7, dcc_asi_reload_sel_6_6, dcc_asi_reload_sel_5_5, dcc_asi_reload_sel_4_4,
      dcc_asi_reload_sel_3_3, dcc_asi_reload_sel_2_2, dcc_asi_reload_sel_1_1, dcc_asi_reload_sel_0_0
    )
    dcc_wr_wtchpt_0_0 <= ((asi_wtchpt_wr_w & thread_w_0_0) & (~flush_w))
    dcc_wr_wtchpt_1_1 <= ((asi_wtchpt_wr_w & thread_w_1_1) & (~flush_w))
    dcc_wr_wtchpt_2_2 <= ((asi_wtchpt_wr_w & thread_w_2_2) & (~flush_w))
    dcc_wr_wtchpt_3_3 <= ((asi_wtchpt_wr_w & thread_w_3_3) & (~flush_w))
    dcc_wr_wtchpt_4_4 <= ((asi_wtchpt_wr_w & thread_w_4_4) & (~flush_w))
    dcc_wr_wtchpt_5_5 <= ((asi_wtchpt_wr_w & thread_w_5_5) & (~flush_w))
    dcc_wr_wtchpt_6_6 <= ((asi_wtchpt_wr_w & thread_w_6_6) & (~flush_w))
    dcc_wr_wtchpt_7_7 <= ((asi_wtchpt_wr_w & thread_w_7_7) & (~flush_w))
    dcc_wr_wtchpt <= cat(
      dcc_wr_wtchpt_7_7, dcc_wr_wtchpt_6_6, dcc_wr_wtchpt_5_5, dcc_wr_wtchpt_4_4, dcc_wr_wtchpt_3_3,
      dcc_wr_wtchpt_2_2, dcc_wr_wtchpt_1_1, dcc_wr_wtchpt_0_0
    )
    dcc_wr_lsu_ctl_reg_0_0 <= (((asi_ctl_reg_wr_w & thread_w_0_0) & (~flush_w)) | (~tlu_lsu_clear_ctl_reg_[0]))
    dcc_wr_lsu_ctl_reg_1_1 <= (((asi_ctl_reg_wr_w & thread_w_1_1) & (~flush_w)) | (~tlu_lsu_clear_ctl_reg_[1]))
    dcc_wr_lsu_ctl_reg_2_2 <= (((asi_ctl_reg_wr_w & thread_w_2_2) & (~flush_w)) | (~tlu_lsu_clear_ctl_reg_[2]))
    dcc_wr_lsu_ctl_reg_3_3 <= (((asi_ctl_reg_wr_w & thread_w_3_3) & (~flush_w)) | (~tlu_lsu_clear_ctl_reg_[3]))
    dcc_wr_lsu_ctl_reg_4_4 <= (((asi_ctl_reg_wr_w & thread_w_4_4) & (~flush_w)) | (~tlu_lsu_clear_ctl_reg_[4]))
    dcc_wr_lsu_ctl_reg_5_5 <= (((asi_ctl_reg_wr_w & thread_w_5_5) & (~flush_w)) | (~tlu_lsu_clear_ctl_reg_[5]))
    dcc_wr_lsu_ctl_reg_6_6 <= (((asi_ctl_reg_wr_w & thread_w_6_6) & (~flush_w)) | (~tlu_lsu_clear_ctl_reg_[6]))
    dcc_wr_lsu_ctl_reg_7_7 <= (((asi_ctl_reg_wr_w & thread_w_7_7) & (~flush_w)) | (~tlu_lsu_clear_ctl_reg_[7]))
    dcc_wr_lsu_ctl_reg <= cat(
      dcc_wr_lsu_ctl_reg_7_7, dcc_wr_lsu_ctl_reg_6_6, dcc_wr_lsu_ctl_reg_5_5, dcc_wr_lsu_ctl_reg_4_4,
      dcc_wr_lsu_ctl_reg_3_3, dcc_wr_lsu_ctl_reg_2_2, dcc_wr_lsu_ctl_reg_1_1, dcc_wr_lsu_ctl_reg_0_0
    )
    way_hit_enc_0_0 <= (tlb_cache_way_hit_b[1] | tlb_cache_way_hit_b[3])
    way_hit_enc_1_1 <= (tlb_cache_way_hit_b[2] | tlb_cache_way_hit_b[3])
    way_hit_enc <= cat(way_hit_enc_1_1, way_hit_enc_0_0)
    lru_line_sel_0_0 <= mux(mbi_run_local, ((~bist_addr_1[1]) & (~bist_addr_1[0])), ((~lsu_va_m[5]) & (~lsu_va_m[4])))
    lru_line_sel_1_1 <= mux(mbi_run_local, ((~bist_addr_1[1]) & bist_addr_1[0]), ((~lsu_va_m[5]) & lsu_va_m[4]))
    lru_line_sel_2_2 <= mux(mbi_run_local, (bist_addr_1[1] & (~bist_addr_1[0])), (lsu_va_m[5] & (~lsu_va_m[4])))
    lru_line_sel_3_3 <= mux(mbi_run_local, (bist_addr_1[1] & bist_addr_1[0]), (lsu_va_m[5] & lsu_va_m[4]))
    lru_line_sel <= cat(lru_line_sel_3_3, lru_line_sel_2_2, lru_line_sel_1_1, lru_line_sel_0_0)
    lru_way_0_0 <= (~((lru_state_b[0] | lru_state_b[1]) | lru_state_b[2]))
    lru_way_1_1 <= ((~(lru_state_b[3] | lru_state_b[4])) & lru_state_b[0])
    lru_way_2_2 <= (((~lru_state_b[5]) & lru_state_b[1]) & lru_state_b[3])
    lru_way_3_3 <= ((lru_state_b[2] & lru_state_b[4]) & lru_state_b[5])
    lru_way <= cat(lru_way_3_3, lru_way_2_2, lru_way_1_1, lru_way_0_0)
    rway_0_0 <= (lru_way_1_1 | lru_way_3_3)
    rway_1_1 <= (lru_way_2_2 | lru_way_3_3)
    rway <= cat(rway_1_1, rway_0_0)
    new_lru_state_b_0_0 <= ((lru_state_b[0] & (~used_way[1])) | used_way[0])
    new_lru_state_b_1_1 <= ((lru_state_b[1] & (~used_way[2])) | used_way[0])
    new_lru_state_b_2_2 <= ((lru_state_b[2] & (~used_way[3])) | used_way[0])
    new_lru_state_b_3_3 <= ((lru_state_b[3] & (~used_way[2])) | used_way[1])
    new_lru_state_b_4_4 <= ((lru_state_b[4] & (~used_way[3])) | used_way[1])
    new_lru_state_b_5_5 <= ((lru_state_b[5] & (~used_way[3])) | used_way[2])
    new_lru_state_b <= cat(
      new_lru_state_b_5_5, new_lru_state_b_4_4, new_lru_state_b_3_3, new_lru_state_b_2_2,
      new_lru_state_b_1_1, new_lru_state_b_0_0
    )
    dcc_lru_wen_w_0_0 <= mux(mbi_run_local, ((~mbi_addr[6]) & (~mbi_addr[5])), ((~va_w[2]) & (~va_w[1])))
    dcc_lru_wen_w_1_1 <= mux(mbi_run_local, ((~mbi_addr[6]) & mbi_addr[5]), ((~va_w[2]) & va_w[1]))
    dcc_lru_wen_w_2_2 <= mux(mbi_run_local, (mbi_addr[6] & (~mbi_addr[5])), (va_w[2] & (~va_w[1])))
    dcc_lru_wen_w_3_3 <= mux(mbi_run_local, (mbi_addr[6] & mbi_addr[5]), (va_w[2] & va_w[1]))
    dcc_lru_wen_w <= cat(dcc_lru_wen_w_3_3, dcc_lru_wen_w_2_2, dcc_lru_wen_w_1_1, dcc_lru_wen_w_0_0)
    dcc_sync_inst_w_0_0 <= ((sync_inst_w & thread_w_0_0) & (~flush_w))
    dcc_sync_inst_w_1_1 <= ((sync_inst_w & thread_w_1_1) & (~flush_w))
    dcc_sync_inst_w_2_2 <= ((sync_inst_w & thread_w_2_2) & (~flush_w))
    dcc_sync_inst_w_3_3 <= ((sync_inst_w & thread_w_3_3) & (~flush_w))
    dcc_sync_inst_w_4_4 <= ((sync_inst_w & thread_w_4_4) & (~flush_w))
    dcc_sync_inst_w_5_5 <= ((sync_inst_w & thread_w_5_5) & (~flush_w))
    dcc_sync_inst_w_6_6 <= ((sync_inst_w & thread_w_6_6) & (~flush_w))
    dcc_sync_inst_w_7_7 <= ((sync_inst_w & thread_w_7_7) & (~flush_w))
    dcc_sync_inst_w <= cat(
      dcc_sync_inst_w_7_7, dcc_sync_inst_w_6_6, dcc_sync_inst_w_5_5, dcc_sync_inst_w_4_4,
      dcc_sync_inst_w_3_3, dcc_sync_inst_w_2_2, dcc_sync_inst_w_1_1, dcc_sync_inst_w_0_0
    )
    st_rq_type_b_0_0 <= (atomic_b | asi_type_b[0])
    st_rq_type_b_1_1 <= ((atomic_b & (~casa_inst_b)) | asi_type_b[1])
    st_rq_type_b <= cat(st_rq_type_b_1_1, st_rq_type_b_0_0)
    dcc_asi_rtn_vld_0_0 <= (asi_rtn_vld_3f & (asi_rtn_tid_3f == lit(0, width: 3)))
    dcc_asi_rtn_vld_1_1 <= (asi_rtn_vld_3f & (asi_rtn_tid_3f == lit(1, width: 3)))
    dcc_asi_rtn_vld_2_2 <= (asi_rtn_vld_3f & (asi_rtn_tid_3f == lit(2, width: 3)))
    dcc_asi_rtn_vld_3_3 <= (asi_rtn_vld_3f & (asi_rtn_tid_3f == lit(3, width: 3)))
    dcc_asi_rtn_vld_4_4 <= (asi_rtn_vld_3f & (asi_rtn_tid_3f == lit(4, width: 3)))
    dcc_asi_rtn_vld_5_5 <= (asi_rtn_vld_3f & (asi_rtn_tid_3f == lit(5, width: 3)))
    dcc_asi_rtn_vld_6_6 <= (asi_rtn_vld_3f & (asi_rtn_tid_3f == lit(6, width: 3)))
    dcc_asi_rtn_vld_7_7 <= (asi_rtn_vld_3f & (asi_rtn_tid_3f == lit(7, width: 3)))
    dcc_asi_rtn_vld <= cat(
      dcc_asi_rtn_vld_7_7, dcc_asi_rtn_vld_6_6, dcc_asi_rtn_vld_5_5, dcc_asi_rtn_vld_4_4,
      dcc_asi_rtn_vld_3_3, dcc_asi_rtn_vld_2_2, dcc_asi_rtn_vld_1_1, dcc_asi_rtn_vld_0_0
    )
    _xinv_index_6_1_94 = (((cid_tid == lit(0, width: 3)).replicate(6) & if_indx_0) | ((cid_tid == lit(1, width: 3)).replicate(6) & if_indx_1))
    _xinv_index_6_1_95 = ((_xinv_index_6_1_94 | ((cid_tid == lit(2, width: 3)).replicate(6) & if_indx_2)) | ((cid_tid == lit(3, width: 3)).replicate(6) & if_indx_3))
    _xinv_index_6_1_96 = ((_xinv_index_6_1_95 | ((cid_tid == lit(4, width: 3)).replicate(6) & if_indx_4)) | ((cid_tid == lit(5, width: 3)).replicate(6) & if_indx_5))
    xinv_index_6_1 <= ((_xinv_index_6_1_96 | ((cid_tid == lit(6, width: 3)).replicate(6) & if_indx_6)) | ((cid_tid == lit(7, width: 3)).replicate(6) & if_indx_7))
    xinv_index <= cat(xinv_index_6_1, cid_atomic)
    _xinval_bit_wen_e_0_0_97 = (((cid_tid == lit(0, width: 3)) & if_indx_0[0]) | ((cid_tid == lit(1, width: 3)) & if_indx_1[0]))
    _xinval_bit_wen_e_0_0_98 = ((_xinval_bit_wen_e_0_0_97 | ((cid_tid == lit(2, width: 3)) & if_indx_2[0])) | ((cid_tid == lit(3, width: 3)) & if_indx_3[0]))
    _xinval_bit_wen_e_0_0_99 = ((_xinval_bit_wen_e_0_0_98 | ((cid_tid == lit(4, width: 3)) & if_indx_4[0])) | ((cid_tid == lit(5, width: 3)) & if_indx_5[0]))
    _xinval_bit_wen_e_0_0_100 = ((_xinval_bit_wen_e_0_0_99 | ((cid_tid == lit(6, width: 3)) & if_indx_6[0])) | ((cid_tid == lit(7, width: 3)) & if_indx_7[0]))
    xinval_bit_wen_e_0_0 <= ((((~_xinval_bit_wen_e_0_0_100) & (~cid_atomic)) & (~cid_xway[1])) & (~cid_xway[0]))
    xinval_bit_wen_e_1_1 <= ((((~_xinval_bit_wen_e_0_0_100) & (~cid_atomic)) & (~cid_xway[1])) & cid_xway[0])
    xinval_bit_wen_e_2_2 <= ((((~_xinval_bit_wen_e_0_0_100) & (~cid_atomic)) & cid_xway[1]) & (~cid_xway[0]))
    xinval_bit_wen_e_3_3 <= ((((~_xinval_bit_wen_e_0_0_100) & (~cid_atomic)) & cid_xway[1]) & cid_xway[0])
    xinval_bit_wen_e_4_4 <= ((((~_xinval_bit_wen_e_0_0_100) & cid_atomic) & (~cid_xway[1])) & (~cid_xway[0]))
    xinval_bit_wen_e_5_5 <= ((((~_xinval_bit_wen_e_0_0_100) & cid_atomic) & (~cid_xway[1])) & cid_xway[0])
    xinval_bit_wen_e_6_6 <= ((((~_xinval_bit_wen_e_0_0_100) & cid_atomic) & cid_xway[1]) & (~cid_xway[0]))
    xinval_bit_wen_e_7_7 <= ((((~_xinval_bit_wen_e_0_0_100) & cid_atomic) & cid_xway[1]) & cid_xway[0])
    xinval_bit_wen_e_8_8 <= (((_xinval_bit_wen_e_0_0_100 & (~cid_atomic)) & (~cid_xway[1])) & (~cid_xway[0]))
    xinval_bit_wen_e_9_9 <= (((_xinval_bit_wen_e_0_0_100 & (~cid_atomic)) & (~cid_xway[1])) & cid_xway[0])
    xinval_bit_wen_e_10_10 <= (((_xinval_bit_wen_e_0_0_100 & (~cid_atomic)) & cid_xway[1]) & (~cid_xway[0]))
    xinval_bit_wen_e_11_11 <= (((_xinval_bit_wen_e_0_0_100 & (~cid_atomic)) & cid_xway[1]) & cid_xway[0])
    xinval_bit_wen_e_12_12 <= (((_xinval_bit_wen_e_0_0_100 & cid_atomic) & (~cid_xway[1])) & (~cid_xway[0]))
    xinval_bit_wen_e_13_13 <= (((_xinval_bit_wen_e_0_0_100 & cid_atomic) & (~cid_xway[1])) & cid_xway[0])
    xinval_bit_wen_e_14_14 <= (((_xinval_bit_wen_e_0_0_100 & cid_atomic) & cid_xway[1]) & (~cid_xway[0]))
    xinval_bit_wen_e_15_15 <= (((_xinval_bit_wen_e_0_0_100 & cid_atomic) & cid_xway[1]) & cid_xway[0])
    xinval_bit_wen_e <= cat(
      xinval_bit_wen_e_15_15, xinval_bit_wen_e_14_14, xinval_bit_wen_e_13_13, xinval_bit_wen_e_12_12,
      xinval_bit_wen_e_11_11, xinval_bit_wen_e_10_10, xinval_bit_wen_e_9_9, xinval_bit_wen_e_8_8,
      xinval_bit_wen_e_7_7, xinval_bit_wen_e_6_6, xinval_bit_wen_e_5_5, xinval_bit_wen_e_4_4,
      xinval_bit_wen_e_3_3, xinval_bit_wen_e_2_2, xinval_bit_wen_e_1_1, xinval_bit_wen_e_0_0
    )
    dval_perr_b_0_0 <= (((dcache_read_b & tgc_verr_b[0]) & cerer_dcvp) & (~pgnum_b39_qual))
    dval_perr_b_1_1 <= (((dcache_read_b & tgc_verr_b[1]) & cerer_dcvp) & (~pgnum_b39_qual))
    dval_perr_b_2_2 <= (((dcache_read_b & tgc_verr_b[2]) & cerer_dcvp) & (~pgnum_b39_qual))
    dval_perr_b_3_3 <= (((dcache_read_b & tgc_verr_b[3]) & cerer_dcvp) & (~pgnum_b39_qual))
    dval_perr_b <= cat(dval_perr_b_3_3, dval_perr_b_2_2, dval_perr_b_1_1, dval_perr_b_0_0)
    dtag_perr_b_0_0 <= (((dcache_read_b & (tgd_w0_parity_b & cache_way_vld_b[0])) & cerer_dctp) & (~pgnum_b39_qual))
    dtag_perr_b_1_1 <= (((dcache_read_b & (tgd_w1_parity_b & cache_way_vld_b[1])) & cerer_dctp) & (~pgnum_b39_qual))
    dtag_perr_b_2_2 <= (((dcache_read_b & (tgd_w2_parity_b & cache_way_vld_b[2])) & cerer_dctp) & (~pgnum_b39_qual))
    dtag_perr_b_3_3 <= (((dcache_read_b & (tgd_w3_parity_b & cache_way_vld_b[3])) & cerer_dctp) & (~pgnum_b39_qual))
    dtag_perr_b <= cat(dtag_perr_b_3_3, dtag_perr_b_2_2, dtag_perr_b_1_1, dtag_perr_b_0_0)
    data_perr_b_0_0 <= ((((dcache_read_b & dca_perr_w0_b) & cache_way_vld_b[0]) & cerer_dcdp) & (~pgnum_b39_qual))
    data_perr_b_1_1 <= ((((dcache_read_b & dca_perr_w1_b) & cache_way_vld_b[1]) & cerer_dcdp) & (~pgnum_b39_qual))
    data_perr_b_2_2 <= ((((dcache_read_b & dca_perr_w2_b) & cache_way_vld_b[2]) & cerer_dcdp) & (~pgnum_b39_qual))
    data_perr_b_3_3 <= ((((dcache_read_b & dca_perr_w3_b) & cache_way_vld_b[3]) & cerer_dcdp) & (~pgnum_b39_qual))
    data_perr_b <= cat(data_perr_b_3_3, data_perr_b_2_2, data_perr_b_1_1, data_perr_b_0_0)
    dcc_perr_enc_b_0_0 <= (dtag_perror_b | data_perror_b)
    dcc_perr_enc_b_1_1 <= (mhit_error_b | data_perror_b)
    dcc_perr_enc_b <= cat(dcc_perr_enc_b_1_1, dcc_perr_enc_b_0_0)
    _way_err_0_0_101 = (((dval_perror_b & dval_perr_b_0_0) | (dtag_perror_b & dtag_perr_b_0_0)) | (data_perror_b & data_perr_b_0_0))
    way_err_0_0 <= (_way_err_0_0_101 | (mhit_error_b & tlb_cache_way_hit_b[0]))
    _way_err_1_1_102 = (((dval_perror_b & dval_perr_b_1_1) | (dtag_perror_b & dtag_perr_b_1_1)) | (data_perror_b & data_perr_b_1_1))
    way_err_1_1 <= (_way_err_1_1_102 | (mhit_error_b & tlb_cache_way_hit_b[1]))
    _way_err_2_2_103 = (((dval_perror_b & dval_perr_b_2_2) | (dtag_perror_b & dtag_perr_b_2_2)) | (data_perror_b & data_perr_b_2_2))
    way_err_2_2 <= (_way_err_2_2_103 | (mhit_error_b & tlb_cache_way_hit_b[2]))
    way_err <= cat(way_err_2_2, way_err_1_1, way_err_0_0)
    way_err_enc_0_0 <= ((~way_err_0_0) & (way_err_1_1 | (~way_err_2_2)))
    way_err_enc_1_1 <= ((~way_err_0_0) & (~way_err_1_1))
    way_err_enc <= cat(way_err_enc_1_1, way_err_enc_0_0)
    _lsu_pmu_mem_type_b_0_0_104 = (((ld_inst_vld_b & (~(tlb_cache_hit_b & dcache_enable_b))) & (~asi_internal_b)) & (~ncache_rq_b))
    lsu_pmu_mem_type_b_0_0 <= ((_lsu_pmu_mem_type_b_0_0_104 & (~pipe_flush_b)) & tlb_cam_hit)
    lsu_pmu_mem_type_b_1_1 <= ((~lsu_tlb_miss_b_) & (~pipe_flush_b))
    lsu_pmu_mem_type_b_2_2 <= (l2miss_no_atomic_m & load_complete_m)
    lsu_pmu_mem_type_b <= cat(lsu_pmu_mem_type_b_2_2, lsu_pmu_mem_type_b_1_1, lsu_pmu_mem_type_b_0_0)
  end
end
