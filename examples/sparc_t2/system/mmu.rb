# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: mmu.v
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

# design/sys/iop/spc/mmu/rtl/mmu.v:35 (fixed configuration)
class Mmu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmu"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :tcu_dectest
  input :tcu_muxtest
  input :tcu_array_wr_inhibit
  input :tcu_se_scancollar_in
  input :lb_scan_en_wmr
  input :spc_aclk_wmr
  input :wmr_scan_in
  input :lsu_mmu_pmen
  input :lsu_asi_clken
  input :tlu_tag_access_tid_0_b, width: 2
  input :tlu_i_tag_access_0_b
  input :tlu_d_tag_access_0_b
  input :tlu_tag_access_tid_1_b, width: 2
  input :tlu_i_tag_access_1_b
  input :tlu_d_tag_access_1_b
  input :spc_core_running_status, width: 8
  input :mbi_mra0_write_en
  input :mbi_mra1_write_en
  input :mbi_scp0_write_en
  input :mbi_scp1_write_en
  input :mbi_addr, width: 5
  input :mbi_run
  input :mbi_wdata, width: 8
  input :mbi_mra0_read_en
  input :mbi_mra1_read_en
  input :mbi_scp0_read_en
  input :mbi_scp1_read_en
  input :mbi_mmu_cmpsel, width: 2
  input :lsu_rngf_cdbus, width: 65
  input :lsu_va_b, width: 48
  input :lsu_context_b, width: 13
  input :lsu_tlu_dsfsr_ct_b, width: 2
  input :lsu_asi_error_inject, width: 32
  input :tlu_load_i_tag_access_p, width: 8
  input :tlu_load_i_tag_access_n, width: 8
  input :tlu_load_d_tag_access, width: 8
  input :tlu_load_d_tag_access_r, width: 8
  input :tlu_release_tte, width: 8
  input :tlu_pc_0_w, width: 35
  input :tlu_pc_1_w, width: 35
  input :tlu_iht_request, width: 8
  input :tlu_dht_request, width: 8
  input :tlu_mmu_tl_gt_0, width: 8
  input :tlu_ceter_pscce, width: 8
  input :tlu_cerer_mrau
  input :tlu_cerer_scac
  input :tlu_cerer_scau
  input :tlu_cerer_hwtwmu
  input :tlu_cerer_hwtwl2
  input :l15_mmu_grant
  input :l15_spc_data1, width: 128
  input :l15_mmu_cpkt, width: 18
  input :l15_mmu_valid
  output :scan_out
  output :wmr_scan_out
  output :mmu_mbi_mra0_fail
  output :mmu_mbi_mra1_fail
  output :mmu_mbi_scp0_fail
  output :mmu_mbi_scp1_fail
  output :mmu_l15_cpkt, width: 5
  output :mmu_l15_addr, width: 36
  output :mmu_l15_valid
  output :mmu_write_itlb, width: 8
  output :mmu_itte_tag_data, width: 48
  output :mmu_asi_data, width: 65
  output :mmu_asi_read
  output :mmu_dae_req
  output :mmu_dae_tid, width: 3
  output :mmu_dtlb_reload_stall
  output :mmu_dtlb_reload
  output :mmu_hw_tw_enable, width: 8
  output :mmu_reload_done, width: 8
  output :mmu_i_unauth_access, width: 8
  output :mmu_i_tsb_miss, width: 8
  output :mmu_d_tsb_miss, width: 8
  output :mmu_i_tte_outofrange, width: 8
  output :mmu_d_tte_outofrange, width: 8
  output :mmu_index, width: 7
  output :mmu_asi_cecc
  output :mmu_asi_uecc
  output :mmu_asi_tid, width: 3
  output :mmu_asi_index, width: 11
  output :mmu_asi_mra_not_sca
  output :mmu_i_l2cerr, width: 8
  output :mmu_d_l2cerr, width: 8
  output :mmu_i_eccerr, width: 8
  output :mmu_d_eccerr, width: 8
  output :mmu_thr0_err_type, width: 3
  output :mmu_thr1_err_type, width: 3
  output :mmu_thr2_err_type, width: 3
  output :mmu_thr3_err_type, width: 3
  output :mmu_thr4_err_type, width: 3
  output :mmu_thr5_err_type, width: 3
  output :mmu_thr6_err_type, width: 3
  output :mmu_thr7_err_type, width: 3
  output :mmu_thr0_err_index, width: 3
  output :mmu_thr1_err_index, width: 3
  output :mmu_thr2_err_index, width: 3
  output :mmu_thr3_err_index, width: 3
  output :mmu_thr4_err_index, width: 3
  output :mmu_thr5_err_index, width: 3
  output :mmu_thr6_err_index, width: 3
  output :mmu_thr7_err_index, width: 3
  output :mmu_pmu_l2ret
  output :mmu_pmu_l2miss
  output :mmu_pmu_dtlb
  output :mmu_pmu_tid, width: 3

  wire :rd_pce
  wire :wr_pce
  wire :bist_clk_mux_sel
  wire :tcu_scan_en_wmr
  wire :error_inject_unused, width: 23
  wire :asi_wmr_scanin
  wire :asi_wmr_scanout
  wire :asi_scanin
  wire :asi_scanout
  wire :asi_rd_dtte_unused
  wire :asi_rd_dtte, width: 7
  wire :asd0_wmr_scanin
  wire :asd0_wmr_scanout
  wire :asd0_scanin
  wire :asd0_scanout
  wire :asd_pc_0_w, width: 35
  wire :asi_mra_rd_en_last, width: 2
  wire :asi_rd_immu_tag_target, width: 8
  wire :asi_rd_immu_tag_access, width: 8
  wire :asi_rd_dmmu_tag_target, width: 8
  wire :asi_rd_dmmu_tag_access, width: 8
  wire :asi_rd_i_access_target, width: 2
  wire :asi_rd_d_access_target, width: 2
  wire :asi_rd_access_target, width: 2
  wire :asi_rd_itte_tag, width: 8
  wire :asi_rd_itte_data, width: 8
  wire :asi_wr_immu_tag_access, width: 8
  wire :asi_i_tag_access_en, width: 8
  wire :asi_wr_itlb_data_in, width: 8
  wire :asi_wr_itlb_data_access, width: 8
  wire :asi_wr_immu_demap, width: 8
  wire :asi_wr_immu_demap_p, width: 8
  wire :asi_wr_immu_demap_n, width: 8
  wire :asi_i_data_in_en, width: 8
  wire :asi_wr_dmmu_tag_access, width: 8
  wire :asi_d_tag_access_en, width: 8
  wire :asi_wr_dtlb_data_in, width: 8
  wire :asi_wr_dtlb_data_access, width: 8
  wire :asi_wr_dmmu_demap, width: 8
  wire :asi_wr_dmmu_demap_p, width: 8
  wire :asi_wr_dmmu_demap_s_n, width: 8
  wire :asi_d_data_in_en, width: 8
  wire :asi_wr_p_context_0, width: 8
  wire :asi_p_context_0_en, width: 2
  wire :asi_mra_rd_addr_0, width: 5
  wire :mra0_data, width: 82
  wire :htc_wr_itlb_data_in, width: 8
  wire :htc_wr_dtlb_data_in, width: 8
  wire :asd0_rd_data, width: 82
  wire :asd0_asi_rd_data, width: 64
  wire :asd0_dtte_tag, width: 48
  wire :asd0_dtte_data, width: 55
  wire :asd0_itte_tag_data_, width: 48
  wire :asd0_itte_index, width: 7
  wire :asd_i_p_ctx_0_0, width: 13
  wire :asd_i_p_ctx_0_1, width: 13
  wire :asd_i_p_ctx_0_2, width: 13
  wire :asd_i_p_ctx_0_3, width: 13
  wire :asd0_tag_access, width: 48
  wire :asd0_zero_context
  wire :asd0_asi_zero_context
  wire :asd0_mra_rd_addr_bit_1
  wire :asd1_wmr_scanin
  wire :asd1_wmr_scanout
  wire :asd1_scanin
  wire :asd1_scanout
  wire :asd_pc_1_w, width: 35
  wire :asi_mra_rd_addr_1, width: 5
  wire :mra1_data, width: 82
  wire :asd1_rd_data, width: 82
  wire :asd1_asi_rd_data, width: 64
  wire :asd1_dtte_tag, width: 48
  wire :asd1_dtte_data, width: 55
  wire :asd1_itte_tag_data_, width: 48
  wire :asd1_itte_index, width: 7
  wire :asd_i_p_ctx_0_4, width: 13
  wire :asd_i_p_ctx_0_5, width: 13
  wire :asd_i_p_ctx_0_6, width: 13
  wire :asd_i_p_ctx_0_7, width: 13
  wire :asd1_tag_access, width: 48
  wire :asd1_zero_context
  wire :asd1_asi_zero_context
  wire :asd1_mra_rd_addr_bit_1
  wire :ase_scanin
  wire :ase_scanout
  wire :ase_mra_wr_data, width: 82
  wire :meg_parity, width: 2
  wire :meg1_parity_err_unused
  wire :meg0_parity_err_unused
  wire :asi_error_mrau
  wire :asi_mbist_ecc, width: 2
  wire :mem_parity, width: 2
  wire :mel0_scanin
  wire :mel0_scanout
  wire :mra0_parity, width: 2
  wire :med00_parity_err
  wire :med01_parity_err
  wire :mel0_crit_parity, width: 2
  wire :mel0_parity, width: 2
  wire :mel0_parity_err
  wire :mel0_htc_parity_err
  wire :med01_parity_out_unused
  wire :med00_parity_out_unused
  wire :mra0_scanin
  wire :mra0_scanout
  wire :asi_mra_rd_en, width: 2
  wire :asi_mra_wr_addr, width: 5
  wire :asi_mra_wr_en, width: 2
  wire :ase_mra_wr_data_minbuf, width: 82
  wire :mel1_scanin
  wire :mel1_scanout
  wire :mra1_parity, width: 2
  wire :med10_parity_err
  wire :med11_parity_err
  wire :mel1_crit_parity, width: 2
  wire :mel1_parity, width: 2
  wire :mel1_parity_err
  wire :mel1_htc_parity_err
  wire :med11_parity_out_unused
  wire :med10_parity_out_unused
  wire :mra1_scanin
  wire :mra1_scanout
  wire :asi_seg_wr_data, width: 64
  wire :seg_ecc, width: 8
  wire :asi_error_scau
  wire :sem_ecc, width: 8
  wire :sel_scanin
  wire :sel_scanout
  wire :asi_rd_data, width: 64
  wire :sel_crit_ecc, width: 8
  wire :sed_syndrome, width: 8
  wire :sed_cecc_err
  wire :sed_uecc_err
  wire :scp0_scanin
  wire :scp0_scanout
  wire :asi_scp_addr, width: 5
  wire :asi_scp_rd_en, width: 2
  wire :asi_scp_wr_en, width: 2
  wire :asi_wr_data, width: 64
  wire :scp0_ecc, width: 8
  wire :scp0_data, width: 64
  wire :scp1_scanin
  wire :scp1_scanout
  wire :scp1_ecc, width: 8
  wire :scp1_data, width: 64
  wire :htc_wmr_scanin
  wire :htc_wmr_scanout
  wire :htc_scanin
  wire :htc_scanout
  wire :mmu_reload_done_unused, width: 8
  wire :htd_scanin
  wire :htd_scanout
  wire :tmc_scanin
  wire :tmc_scanout
  wire :trc_scanin
  wire :trc_scanout
  wire :htc_itlb_clken, width: 8
  wire :htc_dtlb_clken, width: 8
  wire :mbd_compare
  wire :sel_scac
  wire :sel_scau
  wire :ase_mra_rd_data, width: 64
  wire :htd_tsbptr, width: 36
  wire :htc_mra_addr_in, width: 5
  wire :htc_mra_rd_en, width: 2
  wire :asi_error_mask, width: 8
  wire :asi_rd_scp0
  wire :asi_rd_tsb_cfg_0_2
  wire :asi_rd_tsb_cfg_1_3
  wire :asi_rd_tsb_ptr_
  wire :asi_rd_real_range
  wire :asi_rd_physical_offset
  wire :asi_sel_mra_0_in
  wire :asi_mra_wr_en_next
  wire :asi_wr_partition_id, width: 8
  wire :asi_dmmu_demap_s
  wire :asi_tag_access_sel, width: 3
  wire :asi_tsb_ptr_req_valid
  wire :asi_tsb_ptr_req, width: 3
  wire :asi_tsb_ptr_number, width: 2
  wire :asi_tsb_hwtw_enable_0, width: 2
  wire :asi_tsb_hwtw_enable_1, width: 2
  wire :asi_data_in_real
  wire :asi_mra_wr_data, width: 64
  wire :asi_mra_req_grant
  wire :asi_demap_r_bit
  wire :asi_hwtw_config_0, width: 2
  wire :asi_hwtw_config_1, width: 2
  wire :asi_hwtw_config_2, width: 2
  wire :asi_hwtw_config_3, width: 2
  wire :asi_hwtw_config_4, width: 2
  wire :asi_hwtw_config_5, width: 2
  wire :asi_hwtw_config_6, width: 2
  wire :asi_hwtw_config_7, width: 2
  wire :asi_sel_en
  wire :asi_mbist_wdata, width: 8
  wire :asi_ase_compare_data, width: 8
  wire :asi_compare_data, width: 8
  wire :asi_mbd_scp_data, width: 32
  wire :asi_mbd_sel_scp
  wire :asi_mbist_ecc_in, width: 8
  wire :asi_mbist_run
  wire :asi_ecc_cmpsel_in
  wire :asi_ase_cmpsel_in, width: 2
  wire :ase_lsu_va_w, width: 35
  wire :ase_lsu_context_w, width: 13
  wire :htd_tagaccess_din, width: 48
  wire :htd_tlbdatain_din, width: 39
  wire :mmu_use_context_0
  wire :mmu_use_context_1
  wire :mmu_sec_context
  wire :ase_mbd_mbist_data, width: 32
  wire :htd_ra2pa_lower_hit_hw4
  wire :htd_ra2pa_upper_hit_hw4
  wire :htd_razero_hw4
  wire :htd_range_en_hw4
  wire :htd_zeroctx_m0, width: 8
  wire :htd_zeroctx_hw1
  wire :htd_usectx0_hw1
  wire :htd_usectx1_hw1
  wire :htd_ranotpa_hw1
  wire :htd_ptr_hit0_hw1
  wire :htd_ptr_hit1_hw1
  wire :htd_ptr_hit2_hw1
  wire :htd_ctx_hit_hw1
  wire :htd_tte_ep_hw1
  wire :htd_dmiss_hw1
  wire :htd_pred0_idx_m0, width: 6
  wire :htd_pred1_idx_m0, width: 6
  wire :htd_pred0_m0, width: 16
  wire :htd_pred1_m0, width: 16
  wire :htd_dmiss, width: 8
  wire :htd_sec_ctx, width: 8
  wire :tsm_rqv, width: 8
  wire :tsm_tsb_miss_hw2, width: 8
  wire :trs_rqv, width: 8
  wire :trs_null_st, width: 8
  wire :trs_waitrr3_st, width: 8
  wire :trs_ecc_err, width: 8
  wire :trs_ep_err, width: 8
  wire :trs0_err_type, width: 3
  wire :trs1_err_type, width: 3
  wire :trs2_err_type, width: 3
  wire :trs3_err_type, width: 3
  wire :trs4_err_type, width: 3
  wire :trs5_err_type, width: 3
  wire :trs6_err_type, width: 3
  wire :trs7_err_type, width: 3
  wire :trs0_err_index, width: 3
  wire :trs1_err_index, width: 3
  wire :trs2_err_index, width: 3
  wire :trs3_err_index, width: 3
  wire :trs4_err_index, width: 3
  wire :trs5_err_index, width: 3
  wire :trs6_err_index, width: 3
  wire :trs7_err_index, width: 3
  wire :htc_core_running, width: 8
  wire :htc_m1_clken
  wire :htc_hw3_clken
  wire :htc_hw4_clken
  wire :htc_zero_ctx_m2
  wire :htc_upd_pred_idx_hw2, width: 3
  wire :htc_upd_grp, width: 8
  wire :htc_upd_grp_x, width: 8
  wire :htc_new_pred_bit, width: 2
  wire :htc_wrpred0_hw2
  wire :htc_wrpred1_hw2
  wire :htc_wrpred2_hw2
  wire :htc_wrpred3_hw2
  wire :htc_tlb_miss_m, width: 8
  wire :htc_l15_en
  wire :htc_wr_q0new_nogrant
  wire :htc_wr_q0new_grant
  wire :htc_wr_q1new
  wire :htc_shift_q1_grant
  wire :htc_wr_m3new
  wire :htc_wr_m3q0
  wire :htc_mra_sel_0
  wire :htc_sel_mra_lo
  wire :htc_conf_index_m2, width: 2
  wire :htc_vld_tsbptr_m2, width: 8
  wire :htc_rd_tteq, width: 8
  wire :htc_ra2pahit_hw5, width: 8
  wire :htc_ranotpax_hw5, width: 8
  wire :htc_cindex_bit0, width: 8
  wire :htc_cindex_bit1, width: 8
  wire :htc_rrindex_bit0, width: 8
  wire :htc_rrindex_bit1, width: 8
  wire :htc_pid0_m0, width: 3
  wire :htc_pid1_m0, width: 3
  wire :htc_tsbrd_valid_m0, width: 8
  wire :htc_thr_valid_hw3, width: 8
  wire :htc_thr_prevalid_hw3, width: 8
  wire :htc_va_rd_m2_in, width: 8
  wire :htc_ranotpa_hw4
  wire :htc_data_rcvd_hw1, width: 8
  wire :htc_tsb_hit_hw1, width: 8
  wire :htc_tsb_done_hw2, width: 8
  wire :htc_thr_valid_m1, width: 8
  wire :htc_thr_valid_m0, width: 8
  wire :htc_hwtw_burst, width: 8
  wire :rr_ecc_err_type, width: 2
  wire :cfg_ecc_err_type, width: 2
  wire :l2_ecc_err_type, width: 2
  wire :rr_ecc_err_hw5, width: 8
  wire :cfg_ecc_err_m3, width: 8
  wire :l2_ecc_err_hw1, width: 8
  wire :htc_ep_miss_hw1, width: 8
  wire :cfg_ecc_err_index, width: 3
  wire :rr_ecc_err_index, width: 3
  wire :trs_eperr_st, width: 8
  wire :trs_eccerr_st, width: 8
  wire :tsm_waitfortte, width: 8
  wire :asi_error_inject_enable
  wire :asi_error_inject_mrau
  wire :asi_error_inject_scau
  wire :asi_error_inject_mask, width: 8
  wire :asi_asi_error_mask, width: 8
  wire :asi_asi_scp_addr, width: 5
  wire :asi_asi_scp_wr_en, width: 2
  wire :asi_asi_scp_rd_en, width: 2
  wire :asi_asi_mra_rd_addr_0, width: 5
  wire :asi_asi_mra_rd_addr_1, width: 5
  wire :asi_asi_mra_rd_en, width: 2
  wire :asi_asi_mra_wr_addr, width: 5
  wire :asi_asi_mra_wr_en, width: 2
  wire :asi_asi_mra_rd_en_last, width: 2
  wire :asi_asi_rd_immu_tag_target, width: 8
  wire :asi_asi_rd_immu_tag_access, width: 8
  wire :asi_asi_rd_dmmu_tag_target, width: 8
  wire :asi_asi_rd_dmmu_tag_access, width: 8
  wire :asi_asi_rd_i_access_target, width: 2
  wire :asi_asi_rd_d_access_target, width: 2
  wire :asi_asi_rd_access_target, width: 2
  wire :asi_asi_rd_itte_tag, width: 8
  wire :asi_asi_rd_itte_data, width: 8
  wire :asi_asi_rd_dtte, width: 7
  wire :asi_asi_wr_immu_tag_access, width: 8
  wire :asi_asi_wr_itlb_data_in, width: 8
  wire :asi_asi_wr_itlb_data_access, width: 8
  wire :asi_asi_wr_immu_demap, width: 8
  wire :asi_asi_wr_immu_demap_p, width: 8
  wire :asi_asi_wr_immu_demap_n, width: 8
  wire :asi_asi_wr_dmmu_tag_access, width: 8
  wire :asi_asi_wr_dtlb_data_in, width: 8
  wire :asi_asi_wr_dtlb_data_access, width: 8
  wire :asi_asi_wr_partition_id, width: 8
  wire :asi_asi_wr_dmmu_demap, width: 8
  wire :asi_asi_wr_dmmu_demap_p, width: 8
  wire :asi_asi_wr_dmmu_demap_s_n, width: 8
  wire :asi_asi_wr_p_context_0, width: 8
  wire :asi_asi_p_context_0_en, width: 2
  wire :asi_asi_tag_access_sel, width: 3
  wire :asi_asi_tsb_ptr_req, width: 3
  wire :asi_asi_tsb_ptr_number, width: 2
  wire :asi_asi_tsb_hwtw_enable_0, width: 2
  wire :asi_asi_tsb_hwtw_enable_1, width: 2
  wire :asi_asi_seg_wr_data, width: 64
  wire :asi_asi_wr_data, width: 64
  wire :asi_asi_mra_wr_data, width: 64
  wire :asi_asi_rd_data, width: 64
  wire :asi_asi_hwtw_config_0, width: 2
  wire :asi_asi_hwtw_config_1, width: 2
  wire :asi_asi_hwtw_config_2, width: 2
  wire :asi_asi_hwtw_config_3, width: 2
  wire :asi_asi_hwtw_config_4, width: 2
  wire :asi_asi_hwtw_config_5, width: 2
  wire :asi_asi_hwtw_config_6, width: 2
  wire :asi_asi_hwtw_config_7, width: 2
  wire :asi_asi_i_tag_access_en, width: 8
  wire :asi_asi_d_tag_access_en, width: 8
  wire :asi_asi_i_data_in_en, width: 8
  wire :asi_asi_d_data_in_en, width: 8
  wire :asi_asi_mbist_wdata, width: 8
  wire :asi_asi_ase_compare_data, width: 8
  wire :asi_asi_compare_data, width: 8
  wire :asi_asi_mbd_scp_data, width: 32
  wire :asi_asi_mbist_ecc_in, width: 8
  wire :asi_asi_mbist_ecc, width: 2
  wire :asi_asi_ase_cmpsel_in, width: 2
  wire :asi_mmu_asi_data, width: 65
  wire :asi_mmu_write_itlb, width: 8
  wire :asi_mmu_hw_tw_enable, width: 8
  wire :asi_mmu_asi_tid, width: 3
  wire :asi_mmu_asi_index, width: 3
  wire :asi_mmu_dae_tid, width: 3
  wire :asi_mmu_reload_done, width: 8
  wire :asi_mmu_index, width: 7
  wire :asd0_thread_group
  wire :asd0_asi_mra_rd_en_last
  wire :asd0_asi_rd_immu_tag_target, width: 4
  wire :asd0_asi_rd_immu_tag_access, width: 4
  wire :asd0_asi_rd_dmmu_tag_target, width: 4
  wire :asd0_asi_rd_dmmu_tag_access, width: 4
  wire :asd0_asi_rd_i_access_target
  wire :asd0_asi_rd_d_access_target
  wire :asd0_asi_rd_access_target
  wire :asd0_asi_rd_itte_tag, width: 4
  wire :asd0_asi_rd_itte_data, width: 4
  wire :asd0_asi_rd_dtte, width: 3
  wire :asd0_asi_wr_immu_tag_access, width: 4
  wire :asd0_asi_i_tag_access_en, width: 4
  wire :asd0_asi_wr_itlb_data_in, width: 4
  wire :asd0_asi_wr_itlb_data_access, width: 4
  wire :asd0_asi_wr_immu_demap, width: 4
  wire :asd0_asi_wr_immu_demap_p, width: 4
  wire :asd0_asi_wr_immu_demap_n, width: 4
  wire :asd0_asi_i_data_in_en, width: 4
  wire :asd0_asi_wr_dmmu_tag_access, width: 4
  wire :asd0_asi_d_tag_access_en, width: 4
  wire :asd0_asi_wr_dtlb_data_in, width: 4
  wire :asd0_asi_wr_dtlb_data_access, width: 4
  wire :asd0_asi_wr_dmmu_demap, width: 4
  wire :asd0_asi_wr_dmmu_demap_p, width: 4
  wire :asd0_asi_wr_dmmu_demap_s_n, width: 4
  wire :asd0_asi_d_data_in_en, width: 4
  wire :asd0_asi_wr_p_context_0, width: 4
  wire :asd0_asi_p_context_0_en
  wire :asd0_asi_mra_wr_data, width: 40
  wire :asd0_asi_mra_rd_addr_bit_1
  wire :asd0_tlu_load_i_tag_access_p, width: 4
  wire :asd0_tlu_load_i_tag_access_n, width: 4
  wire :asd0_tlu_load_d_tag_access, width: 4
  wire :asd0_tlu_load_d_tag_access_r, width: 4
  wire :asd0_htc_wr_itlb_data_in, width: 4
  wire :asd0_htc_wr_dtlb_data_in, width: 4
  wire :asd0_asd_rd_data, width: 82
  wire :asd0_asd_asi_rd_data, width: 64
  wire :asd0_asd_dtte_tag, width: 48
  wire :asd0_asd_dtte_data, width: 55
  wire :asd0_asd_itte_tag_data_, width: 48
  wire :asd0_asd_itte_index, width: 7
  wire :asd0_asd_iht_p_ctx_0_0, width: 13
  wire :asd0_asd_iht_p_ctx_0_1, width: 13
  wire :asd0_asd_iht_p_ctx_0_2, width: 13
  wire :asd0_asd_iht_p_ctx_0_3, width: 13
  wire :asd0_asd_tag_access, width: 48
  wire :asd0_asd_pc_w, width: 35
  wire :asd1_thread_group
  wire :asd1_asi_mra_rd_en_last
  wire :asd1_asi_rd_immu_tag_target, width: 4
  wire :asd1_asi_rd_immu_tag_access, width: 4
  wire :asd1_asi_rd_dmmu_tag_target, width: 4
  wire :asd1_asi_rd_dmmu_tag_access, width: 4
  wire :asd1_asi_rd_i_access_target
  wire :asd1_asi_rd_d_access_target
  wire :asd1_asi_rd_access_target
  wire :asd1_asi_rd_itte_tag, width: 4
  wire :asd1_asi_rd_itte_data, width: 4
  wire :asd1_asi_rd_dtte, width: 3
  wire :asd1_asi_wr_immu_tag_access, width: 4
  wire :asd1_asi_i_tag_access_en, width: 4
  wire :asd1_asi_wr_itlb_data_in, width: 4
  wire :asd1_asi_wr_itlb_data_access, width: 4
  wire :asd1_asi_wr_immu_demap, width: 4
  wire :asd1_asi_wr_immu_demap_p, width: 4
  wire :asd1_asi_wr_immu_demap_n, width: 4
  wire :asd1_asi_i_data_in_en, width: 4
  wire :asd1_asi_wr_dmmu_tag_access, width: 4
  wire :asd1_asi_d_tag_access_en, width: 4
  wire :asd1_asi_wr_dtlb_data_in, width: 4
  wire :asd1_asi_wr_dtlb_data_access, width: 4
  wire :asd1_asi_wr_dmmu_demap, width: 4
  wire :asd1_asi_wr_dmmu_demap_p, width: 4
  wire :asd1_asi_wr_dmmu_demap_s_n, width: 4
  wire :asd1_asi_d_data_in_en, width: 4
  wire :asd1_asi_wr_p_context_0, width: 4
  wire :asd1_asi_p_context_0_en
  wire :asd1_asi_mra_wr_data, width: 40
  wire :asd1_asi_mra_rd_addr_bit_1
  wire :asd1_tlu_load_i_tag_access_p, width: 4
  wire :asd1_tlu_load_i_tag_access_n, width: 4
  wire :asd1_tlu_load_d_tag_access, width: 4
  wire :asd1_tlu_load_d_tag_access_r, width: 4
  wire :asd1_htc_wr_itlb_data_in, width: 4
  wire :asd1_htc_wr_dtlb_data_in, width: 4
  wire :asd1_asd_rd_data, width: 82
  wire :asd1_asd_asi_rd_data, width: 64
  wire :asd1_asd_dtte_tag, width: 48
  wire :asd1_asd_dtte_data, width: 55
  wire :asd1_asd_itte_tag_data_, width: 48
  wire :asd1_asd_itte_index, width: 7
  wire :asd1_asd_iht_p_ctx_0_0, width: 13
  wire :asd1_asd_iht_p_ctx_0_1, width: 13
  wire :asd1_asd_iht_p_ctx_0_2, width: 13
  wire :asd1_asd_iht_p_ctx_0_3, width: 13
  wire :asd1_asd_tag_access, width: 48
  wire :asd1_asd_pc_w, width: 35
  wire :ase_ase_mra_wr_data, width: 82
  wire :ase_ase_mra_wr_data_minbuf, width: 82
  wire :ase_ase_mra_rd_data, width: 64
  wire :ase_ase_lsu_va_w, width: 35
  wire :ase_ase_lsu_context_w, width: 13
  wire :ase_ase_mbd_mbist_data, width: 32
  wire :ase_mmu_itte_tag_data, width: 48
  wire :meg1_data_in, width: 41
  wire :meg1_parity_in
  wire :meg1_parity_out
  wire :meg0_data_in, width: 41
  wire :meg0_parity_in
  wire :meg0_parity_out
  wire :mem1_asi_error_mask
  wire :mem1_asi_mbist_ecc
  wire :mem1_parity_in
  wire :mem1_parity_out
  wire :mem0_asi_error_mask
  wire :mem0_asi_mbist_ecc
  wire :mem0_parity_in
  wire :mem0_parity_out
  wire :mel0_mel_crit_parity, width: 2
  wire :mel0_mel_parity, width: 2
  wire :med01_data_in, width: 41
  wire :med01_parity_in
  wire :med00_data_in, width: 41
  wire :med00_parity_in
  wire :mra0_wr_en
  wire :mra0_rd_adr, width: 5
  wire :mra0_rd_en
  wire :mra0_din, width: 84
  wire :mra0_dout, width: 84
  wire :mel1_mel_crit_parity, width: 2
  wire :mel1_mel_parity, width: 2
  wire :med11_data_in, width: 41
  wire :med11_parity_in
  wire :med10_data_in, width: 41
  wire :med10_parity_in
  wire :mra1_wr_en
  wire :mra1_rd_adr, width: 5
  wire :mra1_rd_en
  wire :mra1_din, width: 84
  wire :mra1_dout, width: 84
  wire :seg_data_in, width: 67
  wire :seg_ecc_out, width: 8
  wire :sem_ecc_out, width: 8
  wire :sel_sel_syndrome, width: 8
  wire :sel_sel_crit_ecc, width: 8
  wire :sed_data_in, width: 67
  wire :sed_syndrome_2, width: 8
  wire :scp0_wr_en
  wire :scp0_rd_en
  wire :scp0_din, width: 72
  wire :scp0_dout, width: 72
  wire :scp1_wr_en
  wire :scp1_rd_en
  wire :scp1_din, width: 72
  wire :scp1_dout, width: 72
  wire :htc_asi_wr_data, width: 3
  wire :htc_htc_core_running, width: 8
  wire :htc_mmu_i_unauth_access, width: 8
  wire :htc_mmu_i_tsb_miss, width: 8
  wire :htc_mmu_d_tsb_miss, width: 8
  wire :htc_mmu_reload_done, width: 8
  wire :htc_htc_mra_addr_in, width: 5
  wire :htc_htc_mra_rd_en, width: 2
  wire :htc_htc_wr_itlb_data_in, width: 8
  wire :htc_htc_wr_dtlb_data_in, width: 8
  wire :htc_htc_dtlb_clken, width: 8
  wire :htc_htc_itlb_clken, width: 8
  wire :htc_htc_upd_pred_idx_hw2, width: 3
  wire :htc_htc_upd_grp, width: 8
  wire :htc_htc_upd_grp_x, width: 8
  wire :htc_htc_new_pred_bit, width: 2
  wire :htc_htc_tlb_miss_m, width: 8
  wire :htc_mmu_l15_cpkt, width: 5
  wire :htc_htc_conf_index_m2, width: 2
  wire :htc_htc_vld_tsbptr_m2, width: 8
  wire :htc_htc_rd_tteq, width: 8
  wire :htc_htc_ra2pahit_hw5, width: 8
  wire :htc_htc_ranotpax_hw5, width: 8
  wire :htc_htc_cindex_bit0, width: 8
  wire :htc_htc_cindex_bit1, width: 8
  wire :htc_htc_rrindex_bit0, width: 8
  wire :htc_htc_rrindex_bit1, width: 8
  wire :htc_htc_pid0_m0, width: 3
  wire :htc_htc_pid1_m0, width: 3
  wire :htc_htc_tsbrd_valid_m0, width: 8
  wire :htc_htc_thr_valid_hw3, width: 8
  wire :htc_htc_thr_prevalid_hw3, width: 8
  wire :htc_htc_va_rd_m2_in, width: 8
  wire :htc_htc_data_rcvd_hw1, width: 8
  wire :htc_htc_tsb_hit_hw1, width: 8
  wire :htc_htc_tsb_done_hw2, width: 8
  wire :htc_htc_thr_valid_m1, width: 8
  wire :htc_htc_thr_valid_m0, width: 8
  wire :htc_htc_hwtw_burst, width: 8
  wire :htc_mmu_i_tte_outofrange, width: 8
  wire :htc_mmu_d_tte_outofrange, width: 8
  wire :htc_rr_ecc_err_type, width: 2
  wire :htc_cfg_ecc_err_type, width: 2
  wire :htc_l2_ecc_err_type, width: 2
  wire :htc_rr_ecc_err_hw5, width: 8
  wire :htc_cfg_ecc_err_m3, width: 8
  wire :htc_l2_ecc_err_hw1, width: 8
  wire :htc_htc_ep_miss_hw1, width: 8
  wire :htc_cfg_ecc_err_index, width: 3
  wire :htc_rr_ecc_err_index, width: 3
  wire :htc_mmu_i_eccerr, width: 8
  wire :htc_mmu_d_eccerr, width: 8
  wire :htc_mmu_i_l2cerr, width: 8
  wire :htc_mmu_d_l2cerr, width: 8
  wire :htc_htc_thr0_err_type, width: 3
  wire :htc_htc_thr1_err_type, width: 3
  wire :htc_htc_thr2_err_type, width: 3
  wire :htc_htc_thr3_err_type, width: 3
  wire :htc_htc_thr4_err_type, width: 3
  wire :htc_htc_thr5_err_type, width: 3
  wire :htc_htc_thr6_err_type, width: 3
  wire :htc_htc_thr7_err_type, width: 3
  wire :htc_htc_thr0_err_index, width: 3
  wire :htc_htc_thr1_err_index, width: 3
  wire :htc_htc_thr2_err_index, width: 3
  wire :htc_htc_thr3_err_index, width: 3
  wire :htc_htc_thr4_err_index, width: 3
  wire :htc_htc_thr5_err_index, width: 3
  wire :htc_htc_thr6_err_index, width: 3
  wire :htc_htc_thr7_err_index, width: 3
  wire :htc_mmu_pmu_tid, width: 3
  wire :htd_asi_data_in_real
  wire :htd_l15_mmu_cpkt, width: 6
  wire :htd_htd_tagaccess_din, width: 48
  wire :htd_htd_tlbdatain_din, width: 39
  wire :htd_mmu_l15_addr, width: 36
  wire :htd_htd_dmiss, width: 8
  wire :htd_htd_sec_ctx, width: 8
  wire :htd_htd_pred0_idx_m0, width: 6
  wire :htd_htd_pred1_idx_m0, width: 6
  wire :htd_htd_pred0_m0, width: 16
  wire :htd_htd_pred1_m0, width: 16
  wire :htd_htd_tsbptr, width: 36
  wire :htd_htd_zeroctx_m0, width: 8
  wire :tmc_tsm_tsb_miss_hw2, width: 8
  wire :tmc_tsm_rqv, width: 8
  wire :tmc_tsm_waitfortte, width: 8
  wire :trc_trs_rqv, width: 8
  wire :trc_trs_null_st, width: 8
  wire :trc_trs_waitrr3_st, width: 8
  wire :trc_trs_ep_err, width: 8
  wire :trc_trs_ecc_err, width: 8
  wire :trc_trs0_err_type, width: 3
  wire :trc_trs1_err_type, width: 3
  wire :trc_trs2_err_type, width: 3
  wire :trc_trs3_err_type, width: 3
  wire :trc_trs4_err_type, width: 3
  wire :trc_trs5_err_type, width: 3
  wire :trc_trs6_err_type, width: 3
  wire :trc_trs7_err_type, width: 3
  wire :trc_trs0_err_index, width: 3
  wire :trc_trs1_err_index, width: 3
  wire :trc_trs2_err_index, width: 3
  wire :trc_trs3_err_index, width: 3
  wire :trc_trs4_err_index, width: 3
  wire :trc_trs5_err_index, width: 3
  wire :trc_trs6_err_index, width: 3
  wire :trc_trs7_err_index, width: 3
  wire :trc_trs_eccerr_st, width: 8
  wire :trc_trs_eperr_st, width: 8
  wire :error_inject_unused_11_0, width: 12
  wire :error_inject_unused_14_13, width: 2
  wire :error_inject_unused_22_16, width: 7

  instance :asi, MmuAsiCtl
  port :l2clk => [:asi, :l2clk]
  port :asi_scanin => [:asi, :scan_in]
  port :tcu_pce_ov => [:asi, :tcu_pce_ov]
  port :spc_aclk => [:asi, :spc_aclk]
  port :spc_bclk => [:asi, :spc_bclk]
  port :tcu_scan_en => [:asi, :tcu_scan_en]
  port :spc_aclk_wmr => [:asi, :spc_aclk_wmr]
  port :asi_wmr_scanin => [:asi, :wmr_scan_in]
  port :htc_itlb_clken => [:asi, :htc_itlb_clken]
  port :htc_dtlb_clken => [:asi, :htc_dtlb_clken]
  port :lsu_asi_clken => [:asi, :lsu_asi_clken]
  port :lsu_mmu_pmen => [:asi, :lsu_mmu_pmen]
  port :tlu_tag_access_tid_0_b => [:asi, :tlu_tag_access_tid_0_b]
  port :tlu_i_tag_access_0_b => [:asi, :tlu_i_tag_access_0_b]
  port :tlu_d_tag_access_0_b => [:asi, :tlu_d_tag_access_0_b]
  port :tlu_tag_access_tid_1_b => [:asi, :tlu_tag_access_tid_1_b]
  port :tlu_i_tag_access_1_b => [:asi, :tlu_i_tag_access_1_b]
  port :tlu_d_tag_access_1_b => [:asi, :tlu_d_tag_access_1_b]
  port :mbi_mra0_write_en => [:asi, :mbi_mra0_write_en]
  port :mbi_mra1_write_en => [:asi, :mbi_mra1_write_en]
  port :mbi_scp0_write_en => [:asi, :mbi_scp0_write_en]
  port :mbi_scp1_write_en => [:asi, :mbi_scp1_write_en]
  port :mbi_addr => [:asi, :mbi_addr]
  port :mbi_run => [:asi, :mbi_run]
  port :mbi_wdata => [:asi, :mbi_wdata]
  port :mbi_mra0_read_en => [:asi, :mbi_mra0_read_en]
  port :mbi_mra1_read_en => [:asi, :mbi_mra1_read_en]
  port :mbi_scp0_read_en => [:asi, :mbi_scp0_read_en]
  port :mbi_scp1_read_en => [:asi, :mbi_scp1_read_en]
  port :mbi_mmu_cmpsel => [:asi, :mbi_mmu_cmpsel]
  port :mbd_compare => [:asi, :mbd_compare]
  port :asi_error_inject_enable => [:asi, :error_inject_enable]
  port :asi_error_inject_mrau => [:asi, :error_inject_mrau]
  port :asi_error_inject_scau => [:asi, :error_inject_scau]
  port :asi_error_inject_mask => [:asi, :error_inject_mask]
  port :lsu_rngf_cdbus => [:asi, :lsu_rngf_cdbus]
  port :tlu_iht_request => [:asi, :tlu_iht_request]
  port :tlu_dht_request => [:asi, :tlu_dht_request]
  port :tlu_release_tte => [:asi, :tlu_release_tte]
  port :tlu_ceter_pscce => [:asi, :tlu_ceter_pscce]
  port :scp0_data => [:asi, :scp0_data]
  port :scp1_data => [:asi, :scp1_data]
  port :scp0_ecc => [:asi, :scp0_ecc]
  port :scp1_ecc => [:asi, :scp1_ecc]
  port :sel_scac => [:asi, :sel_scac]
  port :sel_scau => [:asi, :sel_scau]
  port :ase_mra_rd_data => [:asi, :ase_mra_rd_data]
  port :mel0_parity => [:asi, :mel0_parity]
  port :mel1_parity => [:asi, :mel1_parity]
  port :mel0_parity_err => [:asi, :mel0_parity_err]
  port :mel1_parity_err => [:asi, :mel1_parity_err]
  port :asd0_asi_rd_data => [:asi, :asd0_asi_rd_data]
  port :asd1_asi_rd_data => [:asi, :asd1_asi_rd_data]
  port :asd0_dtte_tag => [:asi, :asd0_dtte_tag]
  port :asd1_dtte_tag => [:asi, :asd1_dtte_tag]
  port :asd0_dtte_data => [:asi, :asd0_dtte_data]
  port :asd1_dtte_data => [:asi, :asd1_dtte_data]
  port :asd0_itte_index => [:asi, :asd0_itte_index]
  port :asd1_itte_index => [:asi, :asd1_itte_index]
  port :asd0_asi_zero_context => [:asi, :asd0_asi_zero_context]
  port :asd1_asi_zero_context => [:asi, :asd1_asi_zero_context]
  port :htd_tsbptr => [:asi, :htd_tsbptr]
  port :htc_mra_addr_in => [:asi, :htc_mra_addr_in]
  port :htc_mra_rd_en => [:asi, :htc_mra_rd_en]
  port :htc_wr_itlb_data_in => [:asi, :htc_wr_itlb_data_in]
  port :htc_wr_dtlb_data_in => [:asi, :htc_wr_dtlb_data_in]
  port :mmu_i_unauth_access => [:asi, :mmu_i_unauth_access]
  port :mmu_i_tsb_miss => [:asi, :mmu_i_tsb_miss]
  port :mmu_d_tsb_miss => [:asi, :mmu_d_tsb_miss]
  port :mmu_i_tte_outofrange => [:asi, :mmu_i_tte_outofrange]
  port :mmu_d_tte_outofrange => [:asi, :mmu_d_tte_outofrange]
  port :mmu_i_eccerr => [:asi, :mmu_i_eccerr]
  port :mmu_d_eccerr => [:asi, :mmu_d_eccerr]
  port [:asi, :scan_out] => :asi_scanout
  port [:asi, :wmr_scan_out] => :asi_wmr_scanout
  port [:asi, :asi_error_scau] => :asi_error_scau
  port [:asi, :asi_error_mrau] => :asi_error_mrau
  port [:asi, :asi_error_mask] => :asi_asi_error_mask
  port [:asi, :asi_scp_addr] => :asi_asi_scp_addr
  port [:asi, :asi_scp_wr_en] => :asi_asi_scp_wr_en
  port [:asi, :asi_scp_rd_en] => :asi_asi_scp_rd_en
  port [:asi, :asi_rd_scp0] => :asi_rd_scp0
  port [:asi, :asi_mra_rd_addr_0] => :asi_asi_mra_rd_addr_0
  port [:asi, :asi_mra_rd_addr_1] => :asi_asi_mra_rd_addr_1
  port [:asi, :asi_mra_rd_en] => :asi_asi_mra_rd_en
  port [:asi, :asi_mra_wr_addr] => :asi_asi_mra_wr_addr
  port [:asi, :asi_mra_wr_en] => :asi_asi_mra_wr_en
  port [:asi, :asi_mra_rd_en_last] => :asi_asi_mra_rd_en_last
  port [:asi, :asi_rd_tsb_cfg_0_2] => :asi_rd_tsb_cfg_0_2
  port [:asi, :asi_rd_tsb_cfg_1_3] => :asi_rd_tsb_cfg_1_3
  port [:asi, :asi_rd_tsb_ptr_] => :asi_rd_tsb_ptr_
  port [:asi, :asi_rd_real_range] => :asi_rd_real_range
  port [:asi, :asi_rd_physical_offset] => :asi_rd_physical_offset
  port [:asi, :asi_sel_mra_0_in] => :asi_sel_mra_0_in
  port [:asi, :asi_mra_wr_en_next] => :asi_mra_wr_en_next
  port [:asi, :asi_rd_immu_tag_target] => :asi_asi_rd_immu_tag_target
  port [:asi, :asi_rd_immu_tag_access] => :asi_asi_rd_immu_tag_access
  port [:asi, :asi_rd_dmmu_tag_target] => :asi_asi_rd_dmmu_tag_target
  port [:asi, :asi_rd_dmmu_tag_access] => :asi_asi_rd_dmmu_tag_access
  port [:asi, :asi_rd_i_access_target] => :asi_asi_rd_i_access_target
  port [:asi, :asi_rd_d_access_target] => :asi_asi_rd_d_access_target
  port [:asi, :asi_rd_access_target] => :asi_asi_rd_access_target
  port [:asi, :asi_rd_itte_tag] => :asi_asi_rd_itte_tag
  port [:asi, :asi_rd_itte_data] => :asi_asi_rd_itte_data
  port [:asi, :asi_rd_dtte] => :asi_asi_rd_dtte
  port [:asi, :asi_wr_immu_tag_access] => :asi_asi_wr_immu_tag_access
  port [:asi, :asi_wr_itlb_data_in] => :asi_asi_wr_itlb_data_in
  port [:asi, :asi_wr_itlb_data_access] => :asi_asi_wr_itlb_data_access
  port [:asi, :asi_wr_immu_demap] => :asi_asi_wr_immu_demap
  port [:asi, :asi_wr_immu_demap_p] => :asi_asi_wr_immu_demap_p
  port [:asi, :asi_wr_immu_demap_n] => :asi_asi_wr_immu_demap_n
  port [:asi, :asi_wr_dmmu_tag_access] => :asi_asi_wr_dmmu_tag_access
  port [:asi, :asi_wr_dtlb_data_in] => :asi_asi_wr_dtlb_data_in
  port [:asi, :asi_wr_dtlb_data_access] => :asi_asi_wr_dtlb_data_access
  port [:asi, :asi_wr_partition_id] => :asi_asi_wr_partition_id
  port [:asi, :asi_wr_dmmu_demap] => :asi_asi_wr_dmmu_demap
  port [:asi, :asi_wr_dmmu_demap_p] => :asi_asi_wr_dmmu_demap_p
  port [:asi, :asi_wr_dmmu_demap_s_n] => :asi_asi_wr_dmmu_demap_s_n
  port [:asi, :asi_dmmu_demap_s] => :asi_dmmu_demap_s
  port [:asi, :asi_wr_p_context_0] => :asi_asi_wr_p_context_0
  port [:asi, :asi_p_context_0_en] => :asi_asi_p_context_0_en
  port [:asi, :asi_tag_access_sel] => :asi_asi_tag_access_sel
  port [:asi, :asi_tsb_ptr_req_valid] => :asi_tsb_ptr_req_valid
  port [:asi, :asi_tsb_ptr_req] => :asi_asi_tsb_ptr_req
  port [:asi, :asi_tsb_ptr_number] => :asi_asi_tsb_ptr_number
  port [:asi, :asi_tsb_hwtw_enable_0] => :asi_asi_tsb_hwtw_enable_0
  port [:asi, :asi_tsb_hwtw_enable_1] => :asi_asi_tsb_hwtw_enable_1
  port [:asi, :asi_data_in_real] => :asi_data_in_real
  port [:asi, :asi_seg_wr_data] => :asi_asi_seg_wr_data
  port [:asi, :asi_wr_data] => :asi_asi_wr_data
  port [:asi, :asi_mra_wr_data] => :asi_asi_mra_wr_data
  port [:asi, :asi_mra_req_grant] => :asi_mra_req_grant
  port [:asi, :asi_demap_r_bit] => :asi_demap_r_bit
  port [:asi, :asi_rd_data] => :asi_asi_rd_data
  port [:asi, :asi_hwtw_config_0] => :asi_asi_hwtw_config_0
  port [:asi, :asi_hwtw_config_1] => :asi_asi_hwtw_config_1
  port [:asi, :asi_hwtw_config_2] => :asi_asi_hwtw_config_2
  port [:asi, :asi_hwtw_config_3] => :asi_asi_hwtw_config_3
  port [:asi, :asi_hwtw_config_4] => :asi_asi_hwtw_config_4
  port [:asi, :asi_hwtw_config_5] => :asi_asi_hwtw_config_5
  port [:asi, :asi_hwtw_config_6] => :asi_asi_hwtw_config_6
  port [:asi, :asi_hwtw_config_7] => :asi_asi_hwtw_config_7
  port [:asi, :asi_sel_en] => :asi_sel_en
  port [:asi, :asi_i_tag_access_en] => :asi_asi_i_tag_access_en
  port [:asi, :asi_d_tag_access_en] => :asi_asi_d_tag_access_en
  port [:asi, :asi_i_data_in_en] => :asi_asi_i_data_in_en
  port [:asi, :asi_d_data_in_en] => :asi_asi_d_data_in_en
  port [:asi, :asi_mbist_wdata] => :asi_asi_mbist_wdata
  port [:asi, :asi_ase_compare_data] => :asi_asi_ase_compare_data
  port [:asi, :asi_compare_data] => :asi_asi_compare_data
  port [:asi, :asi_mbd_scp_data] => :asi_asi_mbd_scp_data
  port [:asi, :asi_mbd_sel_scp] => :asi_mbd_sel_scp
  port [:asi, :asi_mbist_ecc_in] => :asi_asi_mbist_ecc_in
  port [:asi, :asi_mbist_ecc] => :asi_asi_mbist_ecc
  port [:asi, :asi_mbist_run] => :asi_mbist_run
  port [:asi, :asi_ecc_cmpsel_in] => :asi_ecc_cmpsel_in
  port [:asi, :asi_ase_cmpsel_in] => :asi_asi_ase_cmpsel_in
  port [:asi, :mmu_asi_data] => :asi_mmu_asi_data
  port [:asi, :mmu_asi_read] => :mmu_asi_read
  port [:asi, :mmu_write_itlb] => :asi_mmu_write_itlb
  port [:asi, :mmu_dtlb_reload_stall] => :mmu_dtlb_reload_stall
  port [:asi, :mmu_dtlb_reload] => :mmu_dtlb_reload
  port [:asi, :mmu_hw_tw_enable] => :asi_mmu_hw_tw_enable
  port [:asi, :mmu_asi_cecc] => :mmu_asi_cecc
  port [:asi, :mmu_asi_uecc] => :mmu_asi_uecc
  port [:asi, :mmu_asi_tid] => :asi_mmu_asi_tid
  port [:asi, :mmu_asi_index] => :asi_mmu_asi_index
  port [:asi, :mmu_asi_mra_not_sca] => :mmu_asi_mra_not_sca
  port [:asi, :mmu_dae_req] => :mmu_dae_req
  port [:asi, :mmu_dae_tid] => :asi_mmu_dae_tid
  port [:asi, :mmu_reload_done] => :asi_mmu_reload_done
  port [:asi, :mmu_index] => :asi_mmu_index
  port [:asi, :mmu_mbi_mra0_fail] => :mmu_mbi_mra0_fail
  port [:asi, :mmu_mbi_mra1_fail] => :mmu_mbi_mra1_fail
  port [:asi, :mmu_mbi_scp0_fail] => :mmu_mbi_scp0_fail
  port [:asi, :mmu_mbi_scp1_fail] => :mmu_mbi_scp1_fail

  instance :asd0, MmuAsdDp
  port :l2clk => [:asd0, :l2clk]
  port :asd0_scanin => [:asd0, :scan_in]
  port :tcu_pce_ov => [:asd0, :tcu_pce_ov]
  port :spc_aclk => [:asd0, :spc_aclk]
  port :spc_bclk => [:asd0, :spc_bclk]
  port :tcu_scan_en => [:asd0, :tcu_scan_en]
  port :tcu_scan_en_wmr => [:asd0, :tcu_scan_en_wmr]
  port :spc_aclk_wmr => [:asd0, :spc_aclk_wmr]
  port :asd0_wmr_scanin => [:asd0, :wmr_scan_in]
  port :asd0_thread_group => [:asd0, :thread_group]
  port :ase_lsu_va_w => [:asd0, :ase_lsu_va_w]
  port :ase_lsu_context_w => [:asd0, :ase_lsu_context_w]
  port :asd0_asi_mra_rd_en_last => [:asd0, :asi_mra_rd_en_last]
  port :asd0_asi_rd_immu_tag_target => [:asd0, :asi_rd_immu_tag_target]
  port :asd0_asi_rd_immu_tag_access => [:asd0, :asi_rd_immu_tag_access]
  port :asd0_asi_rd_dmmu_tag_target => [:asd0, :asi_rd_dmmu_tag_target]
  port :asd0_asi_rd_dmmu_tag_access => [:asd0, :asi_rd_dmmu_tag_access]
  port :asd0_asi_rd_i_access_target => [:asd0, :asi_rd_i_access_target]
  port :asd0_asi_rd_d_access_target => [:asd0, :asi_rd_d_access_target]
  port :asd0_asi_rd_access_target => [:asd0, :asi_rd_access_target]
  port :asd0_asi_rd_itte_tag => [:asd0, :asi_rd_itte_tag]
  port :asd0_asi_rd_itte_data => [:asd0, :asi_rd_itte_data]
  port :asd0_asi_rd_dtte => [:asd0, :asi_rd_dtte]
  port :asi_wr_data => [:asd0, :asi_wr_data]
  port :asd0_asi_wr_immu_tag_access => [:asd0, :asi_wr_immu_tag_access]
  port :asd0_asi_i_tag_access_en => [:asd0, :asi_i_tag_access_en]
  port :asd0_asi_wr_itlb_data_in => [:asd0, :asi_wr_itlb_data_in]
  port :asd0_asi_wr_itlb_data_access => [:asd0, :asi_wr_itlb_data_access]
  port :asd0_asi_wr_immu_demap => [:asd0, :asi_wr_immu_demap]
  port :asd0_asi_wr_immu_demap_p => [:asd0, :asi_wr_immu_demap_p]
  port :asd0_asi_wr_immu_demap_n => [:asd0, :asi_wr_immu_demap_n]
  port :asd0_asi_i_data_in_en => [:asd0, :asi_i_data_in_en]
  port :asd0_asi_wr_dmmu_tag_access => [:asd0, :asi_wr_dmmu_tag_access]
  port :asd0_asi_d_tag_access_en => [:asd0, :asi_d_tag_access_en]
  port :asd0_asi_wr_dtlb_data_in => [:asd0, :asi_wr_dtlb_data_in]
  port :asd0_asi_wr_dtlb_data_access => [:asd0, :asi_wr_dtlb_data_access]
  port :asd0_asi_wr_dmmu_demap => [:asd0, :asi_wr_dmmu_demap]
  port :asd0_asi_wr_dmmu_demap_p => [:asd0, :asi_wr_dmmu_demap_p]
  port :asd0_asi_wr_dmmu_demap_s_n => [:asd0, :asi_wr_dmmu_demap_s_n]
  port :asd0_asi_d_data_in_en => [:asd0, :asi_d_data_in_en]
  port :asi_dmmu_demap_s => [:asd0, :asi_dmmu_demap_s]
  port :asd0_asi_wr_p_context_0 => [:asd0, :asi_wr_p_context_0]
  port :asd0_asi_p_context_0_en => [:asd0, :asi_p_context_0_en]
  port :asi_data_in_real => [:asd0, :asi_data_in_real]
  port :asi_tag_access_sel => [:asd0, :asi_tag_access_sel]
  port :asd0_asi_mra_wr_data => [:asd0, :asi_mra_wr_data]
  port :asi_demap_r_bit => [:asd0, :asi_demap_r_bit]
  port :asd0_asi_mra_rd_addr_bit_1 => [:asd0, :asi_mra_rd_addr_bit_1]
  port :asi_rd_tsb_ptr_ => [:asd0, :asi_rd_tsb_ptr_]
  port :mra0_data => [:asd0, :mra_data]
  port :tlu_pc_0_w => [:asd0, :tlu_pc_w]
  port :asd0_tlu_load_i_tag_access_p => [:asd0, :tlu_load_i_tag_access_p]
  port :asd0_tlu_load_i_tag_access_n => [:asd0, :tlu_load_i_tag_access_n]
  port :asd0_tlu_load_d_tag_access => [:asd0, :tlu_load_d_tag_access]
  port :asd0_tlu_load_d_tag_access_r => [:asd0, :tlu_load_d_tag_access_r]
  port :htd_tagaccess_din => [:asd0, :htd_tagaccess_din]
  port :htd_tlbdatain_din => [:asd0, :htd_tlbdatain_din]
  port :asd0_htc_wr_itlb_data_in => [:asd0, :htc_wr_itlb_data_in]
  port :asd0_htc_wr_dtlb_data_in => [:asd0, :htc_wr_dtlb_data_in]
  port :mmu_use_context_0 => [:asd0, :mmu_use_context_0]
  port :mmu_use_context_1 => [:asd0, :mmu_use_context_1]
  port :mmu_sec_context => [:asd0, :mmu_sec_context]
  port [:asd0, :scan_out] => :asd0_scanout
  port [:asd0, :wmr_scan_out] => :asd0_wmr_scanout
  port [:asd0, :asd_rd_data] => :asd0_asd_rd_data
  port [:asd0, :asd_asi_rd_data] => :asd0_asd_asi_rd_data
  port [:asd0, :asd_dtte_tag] => :asd0_asd_dtte_tag
  port [:asd0, :asd_dtte_data] => :asd0_asd_dtte_data
  port [:asd0, :asd_itte_tag_data_] => :asd0_asd_itte_tag_data_
  port [:asd0, :asd_itte_index] => :asd0_asd_itte_index
  port [:asd0, :asd_iht_p_ctx_0_0] => :asd0_asd_iht_p_ctx_0_0
  port [:asd0, :asd_iht_p_ctx_0_1] => :asd0_asd_iht_p_ctx_0_1
  port [:asd0, :asd_iht_p_ctx_0_2] => :asd0_asd_iht_p_ctx_0_2
  port [:asd0, :asd_iht_p_ctx_0_3] => :asd0_asd_iht_p_ctx_0_3
  port [:asd0, :asd_tag_access] => :asd0_asd_tag_access
  port [:asd0, :asd_zero_context] => :asd0_zero_context
  port [:asd0, :asd_asi_zero_context] => :asd0_asi_zero_context
  port [:asd0, :asd_mra_rd_addr_bit_1] => :asd0_mra_rd_addr_bit_1
  port [:asd0, :asd_pc_w] => :asd0_asd_pc_w

  instance :asd1, MmuAsdDp
  port :l2clk => [:asd1, :l2clk]
  port :asd1_scanin => [:asd1, :scan_in]
  port :tcu_pce_ov => [:asd1, :tcu_pce_ov]
  port :spc_aclk => [:asd1, :spc_aclk]
  port :spc_bclk => [:asd1, :spc_bclk]
  port :tcu_scan_en => [:asd1, :tcu_scan_en]
  port :tcu_scan_en_wmr => [:asd1, :tcu_scan_en_wmr]
  port :spc_aclk_wmr => [:asd1, :spc_aclk_wmr]
  port :asd1_wmr_scanin => [:asd1, :wmr_scan_in]
  port :asd1_thread_group => [:asd1, :thread_group]
  port :ase_lsu_va_w => [:asd1, :ase_lsu_va_w]
  port :ase_lsu_context_w => [:asd1, :ase_lsu_context_w]
  port :asd1_asi_mra_rd_en_last => [:asd1, :asi_mra_rd_en_last]
  port :asd1_asi_rd_immu_tag_target => [:asd1, :asi_rd_immu_tag_target]
  port :asd1_asi_rd_immu_tag_access => [:asd1, :asi_rd_immu_tag_access]
  port :asd1_asi_rd_dmmu_tag_target => [:asd1, :asi_rd_dmmu_tag_target]
  port :asd1_asi_rd_dmmu_tag_access => [:asd1, :asi_rd_dmmu_tag_access]
  port :asd1_asi_rd_i_access_target => [:asd1, :asi_rd_i_access_target]
  port :asd1_asi_rd_d_access_target => [:asd1, :asi_rd_d_access_target]
  port :asd1_asi_rd_access_target => [:asd1, :asi_rd_access_target]
  port :asd1_asi_rd_itte_tag => [:asd1, :asi_rd_itte_tag]
  port :asd1_asi_rd_itte_data => [:asd1, :asi_rd_itte_data]
  port :asd1_asi_rd_dtte => [:asd1, :asi_rd_dtte]
  port :asi_wr_data => [:asd1, :asi_wr_data]
  port :asd1_asi_wr_immu_tag_access => [:asd1, :asi_wr_immu_tag_access]
  port :asd1_asi_i_tag_access_en => [:asd1, :asi_i_tag_access_en]
  port :asd1_asi_wr_itlb_data_in => [:asd1, :asi_wr_itlb_data_in]
  port :asd1_asi_wr_itlb_data_access => [:asd1, :asi_wr_itlb_data_access]
  port :asd1_asi_wr_immu_demap => [:asd1, :asi_wr_immu_demap]
  port :asd1_asi_wr_immu_demap_p => [:asd1, :asi_wr_immu_demap_p]
  port :asd1_asi_wr_immu_demap_n => [:asd1, :asi_wr_immu_demap_n]
  port :asd1_asi_i_data_in_en => [:asd1, :asi_i_data_in_en]
  port :asd1_asi_wr_dmmu_tag_access => [:asd1, :asi_wr_dmmu_tag_access]
  port :asd1_asi_d_tag_access_en => [:asd1, :asi_d_tag_access_en]
  port :asd1_asi_wr_dtlb_data_in => [:asd1, :asi_wr_dtlb_data_in]
  port :asd1_asi_wr_dtlb_data_access => [:asd1, :asi_wr_dtlb_data_access]
  port :asd1_asi_wr_dmmu_demap => [:asd1, :asi_wr_dmmu_demap]
  port :asd1_asi_wr_dmmu_demap_p => [:asd1, :asi_wr_dmmu_demap_p]
  port :asd1_asi_wr_dmmu_demap_s_n => [:asd1, :asi_wr_dmmu_demap_s_n]
  port :asd1_asi_d_data_in_en => [:asd1, :asi_d_data_in_en]
  port :asi_dmmu_demap_s => [:asd1, :asi_dmmu_demap_s]
  port :asd1_asi_wr_p_context_0 => [:asd1, :asi_wr_p_context_0]
  port :asd1_asi_p_context_0_en => [:asd1, :asi_p_context_0_en]
  port :asi_data_in_real => [:asd1, :asi_data_in_real]
  port :asi_tag_access_sel => [:asd1, :asi_tag_access_sel]
  port :asd1_asi_mra_wr_data => [:asd1, :asi_mra_wr_data]
  port :asi_demap_r_bit => [:asd1, :asi_demap_r_bit]
  port :asd1_asi_mra_rd_addr_bit_1 => [:asd1, :asi_mra_rd_addr_bit_1]
  port :asi_rd_tsb_ptr_ => [:asd1, :asi_rd_tsb_ptr_]
  port :mra1_data => [:asd1, :mra_data]
  port :tlu_pc_1_w => [:asd1, :tlu_pc_w]
  port :asd1_tlu_load_i_tag_access_p => [:asd1, :tlu_load_i_tag_access_p]
  port :asd1_tlu_load_i_tag_access_n => [:asd1, :tlu_load_i_tag_access_n]
  port :asd1_tlu_load_d_tag_access => [:asd1, :tlu_load_d_tag_access]
  port :asd1_tlu_load_d_tag_access_r => [:asd1, :tlu_load_d_tag_access_r]
  port :htd_tagaccess_din => [:asd1, :htd_tagaccess_din]
  port :htd_tlbdatain_din => [:asd1, :htd_tlbdatain_din]
  port :asd1_htc_wr_itlb_data_in => [:asd1, :htc_wr_itlb_data_in]
  port :asd1_htc_wr_dtlb_data_in => [:asd1, :htc_wr_dtlb_data_in]
  port :mmu_use_context_0 => [:asd1, :mmu_use_context_0]
  port :mmu_use_context_1 => [:asd1, :mmu_use_context_1]
  port :mmu_sec_context => [:asd1, :mmu_sec_context]
  port [:asd1, :scan_out] => :asd1_scanout
  port [:asd1, :wmr_scan_out] => :asd1_wmr_scanout
  port [:asd1, :asd_rd_data] => :asd1_asd_rd_data
  port [:asd1, :asd_asi_rd_data] => :asd1_asd_asi_rd_data
  port [:asd1, :asd_dtte_tag] => :asd1_asd_dtte_tag
  port [:asd1, :asd_dtte_data] => :asd1_asd_dtte_data
  port [:asd1, :asd_itte_tag_data_] => :asd1_asd_itte_tag_data_
  port [:asd1, :asd_itte_index] => :asd1_asd_itte_index
  port [:asd1, :asd_iht_p_ctx_0_0] => :asd1_asd_iht_p_ctx_0_0
  port [:asd1, :asd_iht_p_ctx_0_1] => :asd1_asd_iht_p_ctx_0_1
  port [:asd1, :asd_iht_p_ctx_0_2] => :asd1_asd_iht_p_ctx_0_2
  port [:asd1, :asd_iht_p_ctx_0_3] => :asd1_asd_iht_p_ctx_0_3
  port [:asd1, :asd_tag_access] => :asd1_asd_tag_access
  port [:asd1, :asd_zero_context] => :asd1_zero_context
  port [:asd1, :asd_asi_zero_context] => :asd1_asi_zero_context
  port [:asd1, :asd_mra_rd_addr_bit_1] => :asd1_mra_rd_addr_bit_1
  port [:asd1, :asd_pc_w] => :asd1_asd_pc_w

  instance :ase, MmuAseDp
  port :l2clk => [:ase, :l2clk]
  port :ase_scanin => [:ase, :scan_in]
  port :tcu_pce_ov => [:ase, :tcu_pce_ov]
  port :spc_aclk => [:ase, :spc_aclk]
  port :spc_bclk => [:ase, :spc_bclk]
  port :tcu_scan_en => [:ase, :tcu_scan_en]
  port :tcu_dectest => [:ase, :tcu_dectest]
  port :tcu_muxtest => [:ase, :tcu_muxtest]
  port :lsu_va_b => [:ase, :lsu_va_b]
  port :lsu_context_b => [:ase, :lsu_context_b]
  port :asi_rd_tsb_cfg_0_2 => [:ase, :asi_rd_tsb_cfg_0_2]
  port :asi_rd_tsb_cfg_1_3 => [:ase, :asi_rd_tsb_cfg_1_3]
  port :asi_rd_real_range => [:ase, :asi_rd_real_range]
  port :asi_rd_physical_offset => [:ase, :asi_rd_physical_offset]
  port :asi_sel_mra_0_in => [:ase, :asi_sel_mra_0_in]
  port :asi_mra_wr_en_next => [:ase, :asi_mra_wr_en_next]
  port :asi_mra_wr_data => [:ase, :asi_mra_wr_data]
  port :asd0_rd_data => [:ase, :asd0_rd_data]
  port :asd1_rd_data => [:ase, :asd1_rd_data]
  port :asd0_itte_tag_data_ => [:ase, :asd0_itte_tag_data_]
  port :asd1_itte_tag_data_ => [:ase, :asd1_itte_tag_data_]
  port :asi_mbist_run => [:ase, :asi_mbist_run]
  port :asi_ecc_cmpsel_in => [:ase, :asi_ecc_cmpsel_in]
  port :asi_ase_cmpsel_in => [:ase, :asi_ase_cmpsel_in]
  port :asi_mbist_wdata => [:ase, :asi_mbist_wdata]
  port :asi_ase_compare_data => [:ase, :asi_ase_compare_data]
  port :mel0_parity => [:ase, :mel0_parity]
  port :mel1_parity => [:ase, :mel1_parity]
  port [:ase, :scan_out] => :ase_scanout
  port [:ase, :ase_mra_wr_data] => :ase_ase_mra_wr_data
  port [:ase, :ase_mra_wr_data_minbuf] => :ase_ase_mra_wr_data_minbuf
  port [:ase, :ase_mra_rd_data] => :ase_ase_mra_rd_data
  port [:ase, :ase_lsu_va_w] => :ase_ase_lsu_va_w
  port [:ase, :ase_lsu_context_w] => :ase_ase_lsu_context_w
  port [:ase, :ase_mbd_mbist_data] => :ase_ase_mbd_mbist_data
  port [:ase, :mmu_itte_tag_data] => :ase_mmu_itte_tag_data

  instance :meg1, MmuMecDp
  port :meg1_data_in => [:meg1, :data_in]
  port :meg1_parity_in => [:meg1, :parity_in]
  port [:meg1, :parity_out] => :meg1_parity_out
  port [:meg1, :parity_err] => :meg1_parity_err_unused

  instance :meg0, MmuMecDp
  port :meg0_data_in => [:meg0, :data_in]
  port :meg0_parity_in => [:meg0, :parity_in]
  port [:meg0, :parity_out] => :meg0_parity_out
  port [:meg0, :parity_err] => :meg0_parity_err_unused

  instance :mem1, MmuMemDp
  port :asi_error_mrau => [:mem1, :asi_error_inject]
  port :mem1_asi_error_mask => [:mem1, :asi_error_mask]
  port :mem1_asi_mbist_ecc => [:mem1, :asi_mbist_ecc]
  port :asi_mbist_run => [:mem1, :asi_mbist_run]
  port :mem1_parity_in => [:mem1, :parity_in]
  port [:mem1, :parity_out] => :mem1_parity_out

  instance :mem0, MmuMemDp
  port :asi_error_mrau => [:mem0, :asi_error_inject]
  port :mem0_asi_error_mask => [:mem0, :asi_error_mask]
  port :mem0_asi_mbist_ecc => [:mem0, :asi_mbist_ecc]
  port :asi_mbist_run => [:mem0, :asi_mbist_run]
  port :mem0_parity_in => [:mem0, :parity_in]
  port [:mem0, :parity_out] => :mem0_parity_out

  instance :mel0, MmuMelDp
  port :l2clk => [:mel0, :l2clk]
  port :mel0_scanin => [:mel0, :scan_in]
  port :tcu_pce_ov => [:mel0, :tcu_pce_ov]
  port :spc_aclk => [:mel0, :spc_aclk]
  port :spc_bclk => [:mel0, :spc_bclk]
  port :tcu_scan_en => [:mel0, :tcu_scan_en]
  port :tlu_cerer_mrau => [:mel0, :tlu_cerer_mrau]
  port :tlu_cerer_hwtwmu => [:mel0, :tlu_cerer_hwtwmu]
  port :mra0_parity => [:mel0, :mra_parity]
  port :med00_parity_err => [:mel0, :med0_parity_err]
  port :med01_parity_err => [:mel0, :med1_parity_err]
  port [:mel0, :scan_out] => :mel0_scanout
  port [:mel0, :mel_crit_parity] => :mel0_mel_crit_parity
  port [:mel0, :mel_parity] => :mel0_mel_parity
  port [:mel0, :mel_parity_err] => :mel0_parity_err
  port [:mel0, :mel_htc_parity_err] => :mel0_htc_parity_err

  instance :med01, MmuMecDp
  port :med01_data_in => [:med01, :data_in]
  port :med01_parity_in => [:med01, :parity_in]
  port [:med01, :parity_out] => :med01_parity_out_unused
  port [:med01, :parity_err] => :med01_parity_err

  instance :med00, MmuMecDp
  port :med00_data_in => [:med00, :data_in]
  port :med00_parity_in => [:med00, :parity_in]
  port [:med00, :parity_out] => :med00_parity_out_unused
  port [:med00, :parity_err] => :med00_parity_err

  instance :mra0, N2ComDp32x84Cust
  port :asi_mra_wr_addr => [:mra0, :wr_adr]
  port :mra0_wr_en => [:mra0, :wr_en]
  port :mra0_rd_adr => [:mra0, :rd_adr]
  port :mra0_rd_en => [:mra0, :rd_en]
  port :mra0_din => [:mra0, :din]
  port [:mra0, :dout] => :mra0_dout
  port :l2clk => [:mra0, :rdclk]
  port :l2clk => [:mra0, :wrclk]
  port :mra0_scanin => [:mra0, :scan_in]
  port :tcu_pce_ov => [:mra0, :tcu_pce_ov]
  port :spc_aclk => [:mra0, :tcu_aclk]
  port :spc_bclk => [:mra0, :tcu_bclk]
  port :tcu_array_wr_inhibit => [:mra0, :tcu_array_wr_inhibit]
  port :tcu_se_scancollar_in => [:mra0, :tcu_se_scancollar_in]
  port :bist_clk_mux_sel => [:mra0, :bist_clk_mux_sel]
  port :rd_pce => [:mra0, :rd_pce]
  port :wr_pce => [:mra0, :wr_pce]
  port [:mra0, :scan_out] => :mra0_scanout

  instance :mel1, MmuMelDp
  port :l2clk => [:mel1, :l2clk]
  port :mel1_scanin => [:mel1, :scan_in]
  port :tcu_pce_ov => [:mel1, :tcu_pce_ov]
  port :spc_aclk => [:mel1, :spc_aclk]
  port :spc_bclk => [:mel1, :spc_bclk]
  port :tcu_scan_en => [:mel1, :tcu_scan_en]
  port :tlu_cerer_mrau => [:mel1, :tlu_cerer_mrau]
  port :tlu_cerer_hwtwmu => [:mel1, :tlu_cerer_hwtwmu]
  port :mra1_parity => [:mel1, :mra_parity]
  port :med10_parity_err => [:mel1, :med0_parity_err]
  port :med11_parity_err => [:mel1, :med1_parity_err]
  port [:mel1, :scan_out] => :mel1_scanout
  port [:mel1, :mel_crit_parity] => :mel1_mel_crit_parity
  port [:mel1, :mel_parity] => :mel1_mel_parity
  port [:mel1, :mel_parity_err] => :mel1_parity_err
  port [:mel1, :mel_htc_parity_err] => :mel1_htc_parity_err

  instance :med11, MmuMecDp
  port :med11_data_in => [:med11, :data_in]
  port :med11_parity_in => [:med11, :parity_in]
  port [:med11, :parity_out] => :med11_parity_out_unused
  port [:med11, :parity_err] => :med11_parity_err

  instance :med10, MmuMecDp
  port :med10_data_in => [:med10, :data_in]
  port :med10_parity_in => [:med10, :parity_in]
  port [:med10, :parity_out] => :med10_parity_out_unused
  port [:med10, :parity_err] => :med10_parity_err

  instance :mra1, N2ComDp32x84Cust
  port :asi_mra_wr_addr => [:mra1, :wr_adr]
  port :mra1_wr_en => [:mra1, :wr_en]
  port :mra1_rd_adr => [:mra1, :rd_adr]
  port :mra1_rd_en => [:mra1, :rd_en]
  port :mra1_din => [:mra1, :din]
  port [:mra1, :dout] => :mra1_dout
  port :l2clk => [:mra1, :rdclk]
  port :l2clk => [:mra1, :wrclk]
  port :mra1_scanin => [:mra1, :scan_in]
  port :tcu_pce_ov => [:mra1, :tcu_pce_ov]
  port :spc_aclk => [:mra1, :tcu_aclk]
  port :spc_bclk => [:mra1, :tcu_bclk]
  port :tcu_array_wr_inhibit => [:mra1, :tcu_array_wr_inhibit]
  port :tcu_se_scancollar_in => [:mra1, :tcu_se_scancollar_in]
  port :bist_clk_mux_sel => [:mra1, :bist_clk_mux_sel]
  port :rd_pce => [:mra1, :rd_pce]
  port :wr_pce => [:mra1, :wr_pce]
  port [:mra1, :scan_out] => :mra1_scanout

  instance :seg, MmuSegDp
  port :seg_data_in => [:seg, :data_in]
  port [:seg, :ecc_out] => :seg_ecc_out

  instance :sem, MmuEemDp
  port :asi_error_scau => [:sem, :asi_error_inject]
  port :asi_error_mask => [:sem, :asi_error_mask]
  port :asi_mbist_ecc_in => [:sem, :asi_mbist_ecc_in]
  port :asi_mbist_run => [:sem, :asi_mbist_run]
  port :seg_ecc => [:sem, :ecc_in]
  port [:sem, :ecc_out] => :sem_ecc_out

  instance :sel, MmuSelDp
  port :l2clk => [:sel, :l2clk]
  port :sel_scanin => [:sel, :scan_in]
  port :tcu_pce_ov => [:sel, :tcu_pce_ov]
  port :spc_aclk => [:sel, :spc_aclk]
  port :spc_bclk => [:sel, :spc_bclk]
  port :tcu_scan_en => [:sel, :tcu_scan_en]
  port :tlu_cerer_scac => [:sel, :tlu_cerer_scac]
  port :tlu_cerer_scau => [:sel, :tlu_cerer_scau]
  port :asi_sel_en => [:sel, :asi_sel_en]
  port :asi_rd_scp0 => [:sel, :asi_rd_scp0]
  port :sed_syndrome => [:sel, :sed_syndrome]
  port :scp0_ecc => [:sel, :scp0_ecc]
  port :scp1_ecc => [:sel, :scp1_ecc]
  port :sed_cecc_err => [:sel, :sed_cecc_err]
  port :sed_uecc_err => [:sel, :sed_uecc_err]
  port [:sel, :scan_out] => :sel_scanout
  port [:sel, :sel_syndrome] => :sel_sel_syndrome
  port [:sel, :sel_crit_ecc] => :sel_sel_crit_ecc
  port [:sel, :sel_scac] => :sel_scac
  port [:sel, :sel_scau] => :sel_scau

  instance :sed, MmuSedDp
  port :sed_data_in => [:sed, :data_in]
  port :sel_crit_ecc => [:sed, :ecc_in]
  port [:sed, :syndrome] => :sed_syndrome_2
  port [:sed, :cecc_err] => :sed_cecc_err
  port [:sed, :uecc_err] => :sed_uecc_err

  instance :scp0, N2ComDp32x72Cust
  port :asi_scp_addr => [:scp0, :wr_adr]
  port :scp0_wr_en => [:scp0, :wr_en]
  port :asi_scp_addr => [:scp0, :rd_adr]
  port :scp0_rd_en => [:scp0, :rd_en]
  port :scp0_din => [:scp0, :din]
  port [:scp0, :dout] => :scp0_dout
  port :l2clk => [:scp0, :rdclk]
  port :l2clk => [:scp0, :wrclk]
  port :scp0_scanin => [:scp0, :scan_in]
  port :tcu_pce_ov => [:scp0, :tcu_pce_ov]
  port :spc_aclk => [:scp0, :tcu_aclk]
  port :spc_bclk => [:scp0, :tcu_bclk]
  port :tcu_array_wr_inhibit => [:scp0, :tcu_array_wr_inhibit]
  port :tcu_se_scancollar_in => [:scp0, :tcu_se_scancollar_in]
  port :bist_clk_mux_sel => [:scp0, :bist_clk_mux_sel]
  port :rd_pce => [:scp0, :rd_pce]
  port :wr_pce => [:scp0, :wr_pce]
  port [:scp0, :scan_out] => :scp0_scanout

  instance :scp1, N2ComDp32x72Cust
  port :asi_scp_addr => [:scp1, :wr_adr]
  port :scp1_wr_en => [:scp1, :wr_en]
  port :asi_scp_addr => [:scp1, :rd_adr]
  port :scp1_rd_en => [:scp1, :rd_en]
  port :scp1_din => [:scp1, :din]
  port [:scp1, :dout] => :scp1_dout
  port :l2clk => [:scp1, :rdclk]
  port :l2clk => [:scp1, :wrclk]
  port :scp1_scanin => [:scp1, :scan_in]
  port :tcu_pce_ov => [:scp1, :tcu_pce_ov]
  port :spc_aclk => [:scp1, :tcu_aclk]
  port :spc_bclk => [:scp1, :tcu_bclk]
  port :tcu_array_wr_inhibit => [:scp1, :tcu_array_wr_inhibit]
  port :tcu_se_scancollar_in => [:scp1, :tcu_se_scancollar_in]
  port :bist_clk_mux_sel => [:scp1, :bist_clk_mux_sel]
  port :rd_pce => [:scp1, :rd_pce]
  port :wr_pce => [:scp1, :wr_pce]
  port [:scp1, :scan_out] => :scp1_scanout

  instance :htc, MmuHtcCtl
  port :l2clk => [:htc, :l2clk]
  port :htc_scanin => [:htc, :scan_in]
  port :tcu_pce_ov => [:htc, :tcu_pce_ov]
  port :spc_aclk => [:htc, :spc_aclk]
  port :spc_bclk => [:htc, :spc_bclk]
  port :tcu_scan_en => [:htc, :tcu_scan_en]
  port [:htc, :scan_out] => :htc_scanout
  port :lsu_mmu_pmen => [:htc, :lsu_mmu_pmen]
  port :spc_core_running_status => [:htc, :spc_core_running_status]
  port :l15_mmu_cpkt => [:htc, :l15_mmu_cpkt]
  port :l15_mmu_valid => [:htc, :l15_mmu_valid]
  port :asi_tsb_ptr_req_valid => [:htc, :asi_tsb_ptr_req_valid]
  port :asi_tsb_ptr_req => [:htc, :asi_tsb_ptr_req]
  port :asi_tsb_ptr_number => [:htc, :asi_tsb_ptr_number]
  port :asd0_zero_context => [:htc, :asd0_zero_context]
  port :asd1_zero_context => [:htc, :asd1_zero_context]
  port :asi_wr_partition_id => [:htc, :asi_wr_partition_id]
  port :htc_asi_wr_data => [:htc, :asi_wr_data]
  port :asi_hwtw_config_0 => [:htc, :asi_hwtw_config_0]
  port :asi_hwtw_config_1 => [:htc, :asi_hwtw_config_1]
  port :asi_hwtw_config_2 => [:htc, :asi_hwtw_config_2]
  port :asi_hwtw_config_3 => [:htc, :asi_hwtw_config_3]
  port :asi_hwtw_config_4 => [:htc, :asi_hwtw_config_4]
  port :asi_hwtw_config_5 => [:htc, :asi_hwtw_config_5]
  port :asi_hwtw_config_6 => [:htc, :asi_hwtw_config_6]
  port :asi_hwtw_config_7 => [:htc, :asi_hwtw_config_7]
  port :asi_tsb_hwtw_enable_0 => [:htc, :asi_tsb_hwtw_enable_0]
  port :asi_tsb_hwtw_enable_1 => [:htc, :asi_tsb_hwtw_enable_1]
  port :htd_ra2pa_lower_hit_hw4 => [:htc, :htd_ra2pa_lower_hit_hw4]
  port :htd_ra2pa_upper_hit_hw4 => [:htc, :htd_ra2pa_upper_hit_hw4]
  port :htd_razero_hw4 => [:htc, :htd_razero_hw4]
  port :htd_range_en_hw4 => [:htc, :htd_range_en_hw4]
  port :htd_zeroctx_m0 => [:htc, :htd_zeroctx_m0]
  port :htd_zeroctx_hw1 => [:htc, :htd_zeroctx_hw1]
  port :htd_usectx0_hw1 => [:htc, :htd_usectx0_hw1]
  port :htd_usectx1_hw1 => [:htc, :htd_usectx1_hw1]
  port :htd_ranotpa_hw1 => [:htc, :htd_ranotpa_hw1]
  port :htd_ptr_hit0_hw1 => [:htc, :htd_ptr_hit0_hw1]
  port :htd_ptr_hit1_hw1 => [:htc, :htd_ptr_hit1_hw1]
  port :htd_ptr_hit2_hw1 => [:htc, :htd_ptr_hit2_hw1]
  port :htd_ctx_hit_hw1 => [:htc, :htd_ctx_hit_hw1]
  port :htd_tte_ep_hw1 => [:htc, :htd_tte_ep_hw1]
  port :htd_dmiss_hw1 => [:htc, :htd_dmiss_hw1]
  port :htd_pred0_idx_m0 => [:htc, :htd_pred0_idx_m0]
  port :htd_pred1_idx_m0 => [:htc, :htd_pred1_idx_m0]
  port :htd_pred0_m0 => [:htc, :htd_pred0_m0]
  port :htd_pred1_m0 => [:htc, :htd_pred1_m0]
  port :htd_dmiss => [:htc, :htd_dmiss]
  port :htd_sec_ctx => [:htc, :htd_sec_ctx]
  port :tlu_iht_request => [:htc, :tlu_iht_request]
  port :tlu_dht_request => [:htc, :tlu_dht_request]
  port :l15_mmu_grant => [:htc, :l15_mmu_grant]
  port :asi_mra_req_grant => [:htc, :asi_mra_req_grant]
  port :tsm_rqv => [:htc, :tsm_rqv]
  port :tsm_tsb_miss_hw2 => [:htc, :tsm_tsb_miss_hw2]
  port :trs_rqv => [:htc, :trs_rqv]
  port :trs_null_st => [:htc, :trs_null_st]
  port :trs_waitrr3_st => [:htc, :trs_waitrr3_st]
  port :trs_ecc_err => [:htc, :trs_ecc_err]
  port :trs_ep_err => [:htc, :trs_ep_err]
  port :mel0_htc_parity_err => [:htc, :mel0_parity_err]
  port :mel1_htc_parity_err => [:htc, :mel1_parity_err]
  port :trs0_err_type => [:htc, :trs0_err_type]
  port :trs1_err_type => [:htc, :trs1_err_type]
  port :trs2_err_type => [:htc, :trs2_err_type]
  port :trs3_err_type => [:htc, :trs3_err_type]
  port :trs4_err_type => [:htc, :trs4_err_type]
  port :trs5_err_type => [:htc, :trs5_err_type]
  port :trs6_err_type => [:htc, :trs6_err_type]
  port :trs7_err_type => [:htc, :trs7_err_type]
  port :trs0_err_index => [:htc, :trs0_err_index]
  port :trs1_err_index => [:htc, :trs1_err_index]
  port :trs2_err_index => [:htc, :trs2_err_index]
  port :trs3_err_index => [:htc, :trs3_err_index]
  port :trs4_err_index => [:htc, :trs4_err_index]
  port :trs5_err_index => [:htc, :trs5_err_index]
  port :trs6_err_index => [:htc, :trs6_err_index]
  port :trs7_err_index => [:htc, :trs7_err_index]
  port :tlu_cerer_hwtwl2 => [:htc, :tlu_cerer_hwtwl2]
  port :tlu_cerer_hwtwmu => [:htc, :tlu_cerer_hwtwmu]
  port [:htc, :htc_core_running] => :htc_htc_core_running
  port [:htc, :htc_m1_clken] => :htc_m1_clken
  port [:htc, :htc_hw3_clken] => :htc_hw3_clken
  port [:htc, :htc_hw4_clken] => :htc_hw4_clken
  port [:htc, :mmu_i_unauth_access] => :htc_mmu_i_unauth_access
  port [:htc, :mmu_i_tsb_miss] => :htc_mmu_i_tsb_miss
  port [:htc, :mmu_d_tsb_miss] => :htc_mmu_d_tsb_miss
  port [:htc, :mmu_reload_done] => :htc_mmu_reload_done
  port [:htc, :mmu_use_context_0] => :mmu_use_context_0
  port [:htc, :mmu_use_context_1] => :mmu_use_context_1
  port [:htc, :mmu_sec_context] => :mmu_sec_context
  port [:htc, :htc_mra_addr_in] => :htc_htc_mra_addr_in
  port [:htc, :htc_mra_rd_en] => :htc_htc_mra_rd_en
  port [:htc, :htc_wr_itlb_data_in] => :htc_htc_wr_itlb_data_in
  port [:htc, :htc_wr_dtlb_data_in] => :htc_htc_wr_dtlb_data_in
  port [:htc, :htc_dtlb_clken] => :htc_htc_dtlb_clken
  port [:htc, :htc_itlb_clken] => :htc_htc_itlb_clken
  port [:htc, :htc_zero_ctx_m2] => :htc_zero_ctx_m2
  port [:htc, :htc_upd_pred_idx_hw2] => :htc_htc_upd_pred_idx_hw2
  port [:htc, :htc_upd_grp] => :htc_htc_upd_grp
  port [:htc, :htc_upd_grp_x] => :htc_htc_upd_grp_x
  port [:htc, :htc_new_pred_bit] => :htc_htc_new_pred_bit
  port [:htc, :htc_wrpred0_hw2] => :htc_wrpred0_hw2
  port [:htc, :htc_wrpred1_hw2] => :htc_wrpred1_hw2
  port [:htc, :htc_wrpred2_hw2] => :htc_wrpred2_hw2
  port [:htc, :htc_wrpred3_hw2] => :htc_wrpred3_hw2
  port [:htc, :htc_tlb_miss_m] => :htc_htc_tlb_miss_m
  port [:htc, :mmu_l15_cpkt] => :htc_mmu_l15_cpkt
  port [:htc, :htc_l15_en] => :htc_l15_en
  port [:htc, :mmu_l15_valid] => :mmu_l15_valid
  port [:htc, :htc_wr_q0new_nogrant] => :htc_wr_q0new_nogrant
  port [:htc, :htc_wr_q0new_grant] => :htc_wr_q0new_grant
  port [:htc, :htc_wr_q1new] => :htc_wr_q1new
  port [:htc, :htc_shift_q1_grant] => :htc_shift_q1_grant
  port [:htc, :htc_wr_m3new] => :htc_wr_m3new
  port [:htc, :htc_wr_m3q0] => :htc_wr_m3q0
  port [:htc, :htc_mra_sel_0] => :htc_mra_sel_0
  port [:htc, :htc_sel_mra_lo] => :htc_sel_mra_lo
  port [:htc, :htc_conf_index_m2] => :htc_htc_conf_index_m2
  port [:htc, :htc_vld_tsbptr_m2] => :htc_htc_vld_tsbptr_m2
  port [:htc, :htc_rd_tteq] => :htc_htc_rd_tteq
  port [:htc, :htc_ra2pahit_hw5] => :htc_htc_ra2pahit_hw5
  port [:htc, :htc_ranotpax_hw5] => :htc_htc_ranotpax_hw5
  port [:htc, :htc_cindex_bit0] => :htc_htc_cindex_bit0
  port [:htc, :htc_cindex_bit1] => :htc_htc_cindex_bit1
  port [:htc, :htc_rrindex_bit0] => :htc_htc_rrindex_bit0
  port [:htc, :htc_rrindex_bit1] => :htc_htc_rrindex_bit1
  port [:htc, :htc_pid0_m0] => :htc_htc_pid0_m0
  port [:htc, :htc_pid1_m0] => :htc_htc_pid1_m0
  port [:htc, :htc_tsbrd_valid_m0] => :htc_htc_tsbrd_valid_m0
  port [:htc, :htc_thr_valid_hw3] => :htc_htc_thr_valid_hw3
  port [:htc, :htc_thr_prevalid_hw3] => :htc_htc_thr_prevalid_hw3
  port [:htc, :htc_va_rd_m2_in] => :htc_htc_va_rd_m2_in
  port [:htc, :htc_ranotpa_hw4] => :htc_ranotpa_hw4
  port [:htc, :htc_data_rcvd_hw1] => :htc_htc_data_rcvd_hw1
  port [:htc, :htc_tsb_hit_hw1] => :htc_htc_tsb_hit_hw1
  port [:htc, :htc_tsb_done_hw2] => :htc_htc_tsb_done_hw2
  port [:htc, :htc_thr_valid_m1] => :htc_htc_thr_valid_m1
  port [:htc, :htc_thr_valid_m0] => :htc_htc_thr_valid_m0
  port [:htc, :htc_hwtw_burst] => :htc_htc_hwtw_burst
  port [:htc, :mmu_i_tte_outofrange] => :htc_mmu_i_tte_outofrange
  port [:htc, :mmu_d_tte_outofrange] => :htc_mmu_d_tte_outofrange
  port [:htc, :rr_ecc_err_type] => :htc_rr_ecc_err_type
  port [:htc, :cfg_ecc_err_type] => :htc_cfg_ecc_err_type
  port [:htc, :l2_ecc_err_type] => :htc_l2_ecc_err_type
  port [:htc, :rr_ecc_err_hw5] => :htc_rr_ecc_err_hw5
  port [:htc, :cfg_ecc_err_m3] => :htc_cfg_ecc_err_m3
  port [:htc, :l2_ecc_err_hw1] => :htc_l2_ecc_err_hw1
  port [:htc, :htc_ep_miss_hw1] => :htc_htc_ep_miss_hw1
  port [:htc, :cfg_ecc_err_index] => :htc_cfg_ecc_err_index
  port [:htc, :rr_ecc_err_index] => :htc_rr_ecc_err_index
  port [:htc, :mmu_i_eccerr] => :htc_mmu_i_eccerr
  port [:htc, :mmu_d_eccerr] => :htc_mmu_d_eccerr
  port [:htc, :mmu_i_l2cerr] => :htc_mmu_i_l2cerr
  port [:htc, :mmu_d_l2cerr] => :htc_mmu_d_l2cerr
  port [:htc, :htc_thr0_err_type] => :htc_htc_thr0_err_type
  port [:htc, :htc_thr1_err_type] => :htc_htc_thr1_err_type
  port [:htc, :htc_thr2_err_type] => :htc_htc_thr2_err_type
  port [:htc, :htc_thr3_err_type] => :htc_htc_thr3_err_type
  port [:htc, :htc_thr4_err_type] => :htc_htc_thr4_err_type
  port [:htc, :htc_thr5_err_type] => :htc_htc_thr5_err_type
  port [:htc, :htc_thr6_err_type] => :htc_htc_thr6_err_type
  port [:htc, :htc_thr7_err_type] => :htc_htc_thr7_err_type
  port [:htc, :htc_thr0_err_index] => :htc_htc_thr0_err_index
  port [:htc, :htc_thr1_err_index] => :htc_htc_thr1_err_index
  port [:htc, :htc_thr2_err_index] => :htc_htc_thr2_err_index
  port [:htc, :htc_thr3_err_index] => :htc_htc_thr3_err_index
  port [:htc, :htc_thr4_err_index] => :htc_htc_thr4_err_index
  port [:htc, :htc_thr5_err_index] => :htc_htc_thr5_err_index
  port [:htc, :htc_thr6_err_index] => :htc_htc_thr6_err_index
  port [:htc, :htc_thr7_err_index] => :htc_htc_thr7_err_index
  port [:htc, :mmu_pmu_l2ret] => :mmu_pmu_l2ret
  port [:htc, :mmu_pmu_l2miss] => :mmu_pmu_l2miss
  port [:htc, :mmu_pmu_dtlb] => :mmu_pmu_dtlb
  port [:htc, :mmu_pmu_tid] => :htc_mmu_pmu_tid
  port :spc_aclk_wmr => [:htc, :spc_aclk_wmr]
  port :htc_wmr_scanin => [:htc, :wmr_scan_in]
  port [:htc, :wmr_scan_out] => :htc_wmr_scanout

  instance :htd, MmuHtdDp
  port :l2clk => [:htd, :l2clk]
  port :htd_scanin => [:htd, :scan_in]
  port :tcu_pce_ov => [:htd, :tcu_pce_ov]
  port :spc_aclk => [:htd, :spc_aclk]
  port :spc_bclk => [:htd, :spc_bclk]
  port :tcu_scan_en => [:htd, :tcu_scan_en]
  port :tcu_muxtest => [:htd, :tcu_muxtest]
  port :tcu_dectest => [:htd, :tcu_dectest]
  port [:htd, :scan_out] => :htd_scanout
  port :htc_core_running => [:htd, :htc_core_running]
  port :htc_m1_clken => [:htd, :htc_m1_clken]
  port :htc_hw3_clken => [:htd, :htc_hw3_clken]
  port :htc_hw4_clken => [:htd, :htc_hw4_clken]
  port :asd0_tag_access => [:htd, :asd0_tag_access]
  port :asd1_tag_access => [:htd, :asd1_tag_access]
  port :htc_tsbrd_valid_m0 => [:htd, :htc_tsbrd_valid_m0]
  port :htd_asi_data_in_real => [:htd, :asi_data_in_real]
  port :ase_lsu_va_w => [:htd, :ase_lsu_va_w]
  port :lsu_context_b => [:htd, :lsu_context_b]
  port :lsu_tlu_dsfsr_ct_b => [:htd, :lsu_tlu_dsfsr_ct_b]
  port :l15_spc_data1 => [:htd, :l15_spc_data1]
  port :htd_l15_mmu_cpkt => [:htd, :l15_mmu_cpkt]
  port :l15_mmu_grant => [:htd, :l15_mmu_grant]
  port :htc_zero_ctx_m2 => [:htd, :htc_zero_ctx_m2]
  port :htc_ranotpa_hw4 => [:htd, :htc_ranotpa_hw4]
  port :htc_pid0_m0 => [:htd, :htc_pid0_m0]
  port :htc_pid1_m0 => [:htd, :htc_pid1_m0]
  port :htc_thr_prevalid_hw3 => [:htd, :htc_thr_prevalid_hw3]
  port :htc_va_rd_m2_in => [:htd, :htc_va_rd_m2_in]
  port :htc_l15_en => [:htd, :htc_l15_en]
  port :htc_vld_tsbptr_m2 => [:htd, :htc_vld_tsbptr_m2]
  port :trs_null_st => [:htd, :trs_null_st]
  port :htc_mra_sel_0 => [:htd, :htc_mra_sel_0]
  port :htc_sel_mra_lo => [:htd, :htc_sel_mra_lo]
  port :mra0_data => [:htd, :mra0_data]
  port :mra1_data => [:htd, :mra1_data]
  port :htc_conf_index_m2 => [:htd, :htc_conf_index_m2]
  port :htc_upd_pred_idx_hw2 => [:htd, :htc_upd_pred_idx_hw2]
  port :htc_upd_grp => [:htd, :htc_upd_grp]
  port :htc_upd_grp_x => [:htd, :htc_upd_grp_x]
  port :htc_new_pred_bit => [:htd, :htc_new_pred_bit]
  port :htc_wrpred0_hw2 => [:htd, :htc_wrpred0_hw2]
  port :htc_wrpred1_hw2 => [:htd, :htc_wrpred1_hw2]
  port :htc_wrpred2_hw2 => [:htd, :htc_wrpred2_hw2]
  port :htc_wrpred3_hw2 => [:htd, :htc_wrpred3_hw2]
  port :htc_wr_q0new_nogrant => [:htd, :htc_wr_q0new_nogrant]
  port :htc_wr_q0new_grant => [:htd, :htc_wr_q0new_grant]
  port :htc_wr_q1new => [:htd, :htc_wr_q1new]
  port :htc_shift_q1_grant => [:htd, :htc_shift_q1_grant]
  port :htc_wr_m3new => [:htd, :htc_wr_m3new]
  port :htc_wr_m3q0 => [:htd, :htc_wr_m3q0]
  port :htc_rd_tteq => [:htd, :htc_rd_tteq]
  port :tlu_iht_request => [:htd, :tlu_iht_request]
  port :tlu_dht_request => [:htd, :tlu_dht_request]
  port :tlu_mmu_tl_gt_0 => [:htd, :tlu_mmu_tl_gt_0]
  port :asd_pc_0_w => [:htd, :tlu_pc_0_w]
  port :asd_pc_1_w => [:htd, :tlu_pc_1_w]
  port :asd_i_p_ctx_0_0 => [:htd, :asd_i_p_ctx_0_0]
  port :asd_i_p_ctx_0_1 => [:htd, :asd_i_p_ctx_0_1]
  port :asd_i_p_ctx_0_2 => [:htd, :asd_i_p_ctx_0_2]
  port :asd_i_p_ctx_0_3 => [:htd, :asd_i_p_ctx_0_3]
  port :asd_i_p_ctx_0_4 => [:htd, :asd_i_p_ctx_0_4]
  port :asd_i_p_ctx_0_5 => [:htd, :asd_i_p_ctx_0_5]
  port :asd_i_p_ctx_0_6 => [:htd, :asd_i_p_ctx_0_6]
  port :asd_i_p_ctx_0_7 => [:htd, :asd_i_p_ctx_0_7]
  port [:htd, :htd_range_en_hw4] => :htd_range_en_hw4
  port [:htd, :htd_zeroctx_hw1] => :htd_zeroctx_hw1
  port [:htd, :htd_usectx0_hw1] => :htd_usectx0_hw1
  port [:htd, :htd_usectx1_hw1] => :htd_usectx1_hw1
  port [:htd, :htd_ranotpa_hw1] => :htd_ranotpa_hw1
  port [:htd, :htd_ptr_hit0_hw1] => :htd_ptr_hit0_hw1
  port [:htd, :htd_ptr_hit1_hw1] => :htd_ptr_hit1_hw1
  port [:htd, :htd_ptr_hit2_hw1] => :htd_ptr_hit2_hw1
  port [:htd, :htd_ctx_hit_hw1] => :htd_ctx_hit_hw1
  port [:htd, :htd_tte_ep_hw1] => :htd_tte_ep_hw1
  port [:htd, :htd_dmiss_hw1] => :htd_dmiss_hw1
  port [:htd, :htd_ra2pa_lower_hit_hw4] => :htd_ra2pa_lower_hit_hw4
  port [:htd, :htd_ra2pa_upper_hit_hw4] => :htd_ra2pa_upper_hit_hw4
  port [:htd, :htd_razero_hw4] => :htd_razero_hw4
  port [:htd, :htd_tagaccess_din] => :htd_htd_tagaccess_din
  port [:htd, :htd_tlbdatain_din] => :htd_htd_tlbdatain_din
  port [:htd, :mmu_l15_addr] => :htd_mmu_l15_addr
  port [:htd, :htd_dmiss] => :htd_htd_dmiss
  port [:htd, :htd_sec_ctx] => :htd_htd_sec_ctx
  port [:htd, :htd_pred0_idx_m0] => :htd_htd_pred0_idx_m0
  port [:htd, :htd_pred1_idx_m0] => :htd_htd_pred1_idx_m0
  port [:htd, :htd_pred0_m0] => :htd_htd_pred0_m0
  port [:htd, :htd_pred1_m0] => :htd_htd_pred1_m0
  port [:htd, :htd_tsbptr] => :htd_htd_tsbptr
  port [:htd, :htd_zeroctx_m0] => :htd_htd_zeroctx_m0

  instance :tmc, MmuTmcCtl
  port :l2clk => [:tmc, :l2clk]
  port :tmc_scanin => [:tmc, :scan_in]
  port :tcu_pce_ov => [:tmc, :tcu_pce_ov]
  port :spc_aclk => [:tmc, :spc_aclk]
  port :spc_bclk => [:tmc, :spc_bclk]
  port :tcu_scan_en => [:tmc, :tcu_scan_en]
  port :htc_data_rcvd_hw1 => [:tmc, :htc_data_rcvd_hw1]
  port :htc_tlb_miss_m => [:tmc, :htc_tlb_miss_m]
  port :htc_tsb_done_hw2 => [:tmc, :htc_tsb_done_hw2]
  port :htc_vld_tsbptr_m2 => [:tmc, :htc_vld_tsbptr_m2]
  port :htc_thr_valid_m1 => [:tmc, :htc_thr_valid_m1]
  port :htc_thr_valid_m0 => [:tmc, :htc_thr_valid_m0]
  port :htc_hwtw_burst => [:tmc, :htc_hwtw_burst]
  port :htc_cindex_bit0 => [:tmc, :htc_cindex_bit0]
  port :htc_cindex_bit1 => [:tmc, :htc_cindex_bit1]
  port :trs_eperr_st => [:tmc, :trs_eperr_st]
  port :trs_eccerr_st => [:tmc, :trs_eccerr_st]
  port [:tmc, :tsm_tsb_miss_hw2] => :tmc_tsm_tsb_miss_hw2
  port [:tmc, :tsm_rqv] => :tmc_tsm_rqv
  port [:tmc, :tsm_waitfortte] => :tmc_tsm_waitfortte
  port [:tmc, :scan_out] => :tmc_scanout

  instance :trc, MmuTrcCtl
  port :l2clk => [:trc, :l2clk]
  port :trc_scanin => [:trc, :scan_in]
  port :tcu_pce_ov => [:trc, :tcu_pce_ov]
  port :spc_aclk => [:trc, :spc_aclk]
  port :spc_bclk => [:trc, :spc_bclk]
  port :tcu_scan_en => [:trc, :tcu_scan_en]
  port :htc_tsb_hit_hw1 => [:trc, :htc_tsb_hit_hw1]
  port :htc_thr_valid_hw3 => [:trc, :htc_thr_valid_hw3]
  port :htc_ra2pahit_hw5 => [:trc, :htc_ra2pahit_hw5]
  port :htc_ranotpax_hw5 => [:trc, :htc_ranotpax_hw5]
  port :tsm_waitfortte => [:trc, :tsm_waitfortte]
  port :htc_ep_miss_hw1 => [:trc, :htc_ep_miss_hw1]
  port :htc_rrindex_bit0 => [:trc, :htc_rrindex_bit0]
  port :htc_rrindex_bit1 => [:trc, :htc_rrindex_bit1]
  port :l2_ecc_err_hw1 => [:trc, :l2_ecc_err_hw1]
  port :cfg_ecc_err_m3 => [:trc, :cfg_ecc_err_m3]
  port :rr_ecc_err_hw5 => [:trc, :rr_ecc_err_hw5]
  port :l2_ecc_err_type => [:trc, :l2_ecc_err_type]
  port :cfg_ecc_err_type => [:trc, :cfg_ecc_err_type]
  port :rr_ecc_err_type => [:trc, :rr_ecc_err_type]
  port :cfg_ecc_err_index => [:trc, :cfg_ecc_err_index]
  port :rr_ecc_err_index => [:trc, :rr_ecc_err_index]
  port [:trc, :trs_rqv] => :trc_trs_rqv
  port [:trc, :trs_null_st] => :trc_trs_null_st
  port [:trc, :trs_waitrr3_st] => :trc_trs_waitrr3_st
  port [:trc, :trs_ep_err] => :trc_trs_ep_err
  port [:trc, :trs_ecc_err] => :trc_trs_ecc_err
  port [:trc, :trs0_err_type] => :trc_trs0_err_type
  port [:trc, :trs1_err_type] => :trc_trs1_err_type
  port [:trc, :trs2_err_type] => :trc_trs2_err_type
  port [:trc, :trs3_err_type] => :trc_trs3_err_type
  port [:trc, :trs4_err_type] => :trc_trs4_err_type
  port [:trc, :trs5_err_type] => :trc_trs5_err_type
  port [:trc, :trs6_err_type] => :trc_trs6_err_type
  port [:trc, :trs7_err_type] => :trc_trs7_err_type
  port [:trc, :trs0_err_index] => :trc_trs0_err_index
  port [:trc, :trs1_err_index] => :trc_trs1_err_index
  port [:trc, :trs2_err_index] => :trc_trs2_err_index
  port [:trc, :trs3_err_index] => :trc_trs3_err_index
  port [:trc, :trs4_err_index] => :trc_trs4_err_index
  port [:trc, :trs5_err_index] => :trc_trs5_err_index
  port [:trc, :trs6_err_index] => :trc_trs6_err_index
  port [:trc, :trs7_err_index] => :trc_trs7_err_index
  port [:trc, :trs_eccerr_st] => :trc_trs_eccerr_st
  port [:trc, :trs_eperr_st] => :trc_trs_eperr_st
  port [:trc, :scan_out] => :trc_scanout

  instance :mbd, MmuMbdDp
  port :asi_mbd_scp_data => [:mbd, :asi_mbd_scp_data]
  port :asi_compare_data => [:mbd, :asi_compare_data]
  port :asi_mbd_sel_scp => [:mbd, :asi_mbd_sel_scp]
  port :ase_mbd_mbist_data => [:mbd, :ase_mbd_mbist_data]
  port [:mbd, :mbd_compare] => :mbd_compare

  behavior do
    rd_pce <= lit(1, width: 1)
    wr_pce <= lit(1, width: 1)
    bist_clk_mux_sel <= lit(0, width: 1)
    tcu_scan_en_wmr <= lb_scan_en_wmr
    asi_rd_dtte_unused <= asi_rd_dtte[3]
    asi_scanin <= scan_in
    asd0_scanin <= asi_scanout
    asd1_scanin <= asd0_scanout
    ase_scanin <= asd1_scanout
    mel0_scanin <= ase_scanout
    mra0_scanin <= mel0_scanout
    mel1_scanin <= mra0_scanout
    mra1_scanin <= mel1_scanout
    sel_scanin <= mra1_scanout
    scp0_scanin <= sel_scanout
    scp1_scanin <= scp0_scanout
    htc_scanin <= scp1_scanout
    htd_scanin <= htc_scanout
    tmc_scanin <= htd_scanout
    trc_scanin <= tmc_scanout
    scan_out <= trc_scanout
    asi_wmr_scanin <= wmr_scan_in
    asd0_wmr_scanin <= asi_wmr_scanout
    asd1_wmr_scanin <= asd0_wmr_scanout
    htc_wmr_scanin <= asd1_wmr_scanout
    wmr_scan_out <= htc_wmr_scanout
    asi_error_inject_enable <= lsu_asi_error_inject[31]
    asi_error_inject_mrau <= lsu_asi_error_inject[20]
    asi_error_inject_scau <= lsu_asi_error_inject[23]
    asi_error_inject_mask <= lsu_asi_error_inject[7..0]
    asi_error_mask <= asi_asi_error_mask
    asi_scp_addr <= asi_asi_scp_addr
    asi_scp_wr_en <= asi_asi_scp_wr_en
    asi_scp_rd_en <= asi_asi_scp_rd_en
    asi_mra_rd_addr_0 <= asi_asi_mra_rd_addr_0
    asi_mra_rd_addr_1 <= asi_asi_mra_rd_addr_1
    asi_mra_rd_en <= asi_asi_mra_rd_en
    asi_mra_wr_addr <= asi_asi_mra_wr_addr
    asi_mra_wr_en <= asi_asi_mra_wr_en
    asi_mra_rd_en_last <= asi_asi_mra_rd_en_last
    asi_rd_immu_tag_target <= asi_asi_rd_immu_tag_target
    asi_rd_immu_tag_access <= asi_asi_rd_immu_tag_access
    asi_rd_dmmu_tag_target <= asi_asi_rd_dmmu_tag_target
    asi_rd_dmmu_tag_access <= asi_asi_rd_dmmu_tag_access
    asi_rd_i_access_target <= asi_asi_rd_i_access_target
    asi_rd_d_access_target <= asi_asi_rd_d_access_target
    asi_rd_access_target <= asi_asi_rd_access_target
    asi_rd_itte_tag <= asi_asi_rd_itte_tag
    asi_rd_itte_data <= asi_asi_rd_itte_data
    asi_rd_dtte <= asi_asi_rd_dtte
    asi_wr_immu_tag_access <= asi_asi_wr_immu_tag_access
    asi_wr_itlb_data_in <= asi_asi_wr_itlb_data_in
    asi_wr_itlb_data_access <= asi_asi_wr_itlb_data_access
    asi_wr_immu_demap <= asi_asi_wr_immu_demap
    asi_wr_immu_demap_p <= asi_asi_wr_immu_demap_p
    asi_wr_immu_demap_n <= asi_asi_wr_immu_demap_n
    asi_wr_dmmu_tag_access <= asi_asi_wr_dmmu_tag_access
    asi_wr_dtlb_data_in <= asi_asi_wr_dtlb_data_in
    asi_wr_dtlb_data_access <= asi_asi_wr_dtlb_data_access
    asi_wr_partition_id <= asi_asi_wr_partition_id
    asi_wr_dmmu_demap <= asi_asi_wr_dmmu_demap
    asi_wr_dmmu_demap_p <= asi_asi_wr_dmmu_demap_p
    asi_wr_dmmu_demap_s_n <= asi_asi_wr_dmmu_demap_s_n
    asi_wr_p_context_0 <= asi_asi_wr_p_context_0
    asi_p_context_0_en <= asi_asi_p_context_0_en
    asi_tag_access_sel <= asi_asi_tag_access_sel
    asi_tsb_ptr_req <= asi_asi_tsb_ptr_req
    asi_tsb_ptr_number <= asi_asi_tsb_ptr_number
    asi_tsb_hwtw_enable_0 <= asi_asi_tsb_hwtw_enable_0
    asi_tsb_hwtw_enable_1 <= asi_asi_tsb_hwtw_enable_1
    asi_seg_wr_data <= asi_asi_seg_wr_data
    asi_wr_data <= asi_asi_wr_data
    asi_mra_wr_data <= asi_asi_mra_wr_data
    asi_rd_data <= asi_asi_rd_data
    asi_hwtw_config_0 <= asi_asi_hwtw_config_0
    asi_hwtw_config_1 <= asi_asi_hwtw_config_1
    asi_hwtw_config_2 <= asi_asi_hwtw_config_2
    asi_hwtw_config_3 <= asi_asi_hwtw_config_3
    asi_hwtw_config_4 <= asi_asi_hwtw_config_4
    asi_hwtw_config_5 <= asi_asi_hwtw_config_5
    asi_hwtw_config_6 <= asi_asi_hwtw_config_6
    asi_hwtw_config_7 <= asi_asi_hwtw_config_7
    asi_i_tag_access_en <= asi_asi_i_tag_access_en
    asi_d_tag_access_en <= asi_asi_d_tag_access_en
    asi_i_data_in_en <= asi_asi_i_data_in_en
    asi_d_data_in_en <= asi_asi_d_data_in_en
    asi_mbist_wdata <= asi_asi_mbist_wdata
    asi_ase_compare_data <= asi_asi_ase_compare_data
    asi_compare_data <= asi_asi_compare_data
    asi_mbd_scp_data <= asi_asi_mbd_scp_data
    asi_mbist_ecc_in <= asi_asi_mbist_ecc_in
    asi_mbist_ecc <= asi_asi_mbist_ecc
    asi_ase_cmpsel_in <= asi_asi_ase_cmpsel_in
    mmu_asi_data <= asi_mmu_asi_data
    mmu_write_itlb <= asi_mmu_write_itlb
    mmu_hw_tw_enable <= asi_mmu_hw_tw_enable
    mmu_asi_tid <= asi_mmu_asi_tid
    mmu_dae_tid <= asi_mmu_dae_tid
    mmu_reload_done <= asi_mmu_reload_done
    mmu_index <= asi_mmu_index
    asd0_thread_group <= lit(0, width: 1)
    asd0_asi_mra_rd_en_last <= asi_mra_rd_en_last[0]
    asd0_asi_rd_immu_tag_target <= asi_rd_immu_tag_target[3..0]
    asd0_asi_rd_immu_tag_access <= asi_rd_immu_tag_access[3..0]
    asd0_asi_rd_dmmu_tag_target <= asi_rd_dmmu_tag_target[3..0]
    asd0_asi_rd_dmmu_tag_access <= asi_rd_dmmu_tag_access[3..0]
    asd0_asi_rd_i_access_target <= asi_rd_i_access_target[0]
    asd0_asi_rd_d_access_target <= asi_rd_d_access_target[0]
    asd0_asi_rd_access_target <= asi_rd_access_target[0]
    asd0_asi_rd_itte_tag <= asi_rd_itte_tag[3..0]
    asd0_asi_rd_itte_data <= asi_rd_itte_data[3..0]
    asd0_asi_rd_dtte <= asi_rd_dtte[2..0]
    asd0_asi_wr_immu_tag_access <= asi_wr_immu_tag_access[3..0]
    asd0_asi_i_tag_access_en <= asi_i_tag_access_en[3..0]
    asd0_asi_wr_itlb_data_in <= asi_wr_itlb_data_in[3..0]
    asd0_asi_wr_itlb_data_access <= asi_wr_itlb_data_access[3..0]
    asd0_asi_wr_immu_demap <= asi_wr_immu_demap[3..0]
    asd0_asi_wr_immu_demap_p <= asi_wr_immu_demap_p[3..0]
    asd0_asi_wr_immu_demap_n <= asi_wr_immu_demap_n[3..0]
    asd0_asi_i_data_in_en <= asi_i_data_in_en[3..0]
    asd0_asi_wr_dmmu_tag_access <= asi_wr_dmmu_tag_access[3..0]
    asd0_asi_d_tag_access_en <= asi_d_tag_access_en[3..0]
    asd0_asi_wr_dtlb_data_in <= asi_wr_dtlb_data_in[3..0]
    asd0_asi_wr_dtlb_data_access <= asi_wr_dtlb_data_access[3..0]
    asd0_asi_wr_dmmu_demap <= asi_wr_dmmu_demap[3..0]
    asd0_asi_wr_dmmu_demap_p <= asi_wr_dmmu_demap_p[3..0]
    asd0_asi_wr_dmmu_demap_s_n <= asi_wr_dmmu_demap_s_n[3..0]
    asd0_asi_d_data_in_en <= asi_d_data_in_en[3..0]
    asd0_asi_wr_p_context_0 <= asi_wr_p_context_0[3..0]
    asd0_asi_p_context_0_en <= asi_p_context_0_en[0]
    asd0_asi_mra_wr_data <= asi_mra_wr_data[39..0]
    asd0_asi_mra_rd_addr_bit_1 <= asi_mra_rd_addr_0[1]
    asd0_tlu_load_i_tag_access_p <= tlu_load_i_tag_access_p[3..0]
    asd0_tlu_load_i_tag_access_n <= tlu_load_i_tag_access_n[3..0]
    asd0_tlu_load_d_tag_access <= tlu_load_d_tag_access[3..0]
    asd0_tlu_load_d_tag_access_r <= tlu_load_d_tag_access_r[3..0]
    asd0_htc_wr_itlb_data_in <= htc_wr_itlb_data_in[3..0]
    asd0_htc_wr_dtlb_data_in <= htc_wr_dtlb_data_in[3..0]
    asd0_rd_data <= asd0_asd_rd_data
    asd0_asi_rd_data <= asd0_asd_asi_rd_data
    asd0_dtte_tag <= asd0_asd_dtte_tag
    asd0_dtte_data <= asd0_asd_dtte_data
    asd0_itte_tag_data_ <= asd0_asd_itte_tag_data_
    asd0_itte_index <= asd0_asd_itte_index
    asd_i_p_ctx_0_0 <= asd0_asd_iht_p_ctx_0_0
    asd_i_p_ctx_0_1 <= asd0_asd_iht_p_ctx_0_1
    asd_i_p_ctx_0_2 <= asd0_asd_iht_p_ctx_0_2
    asd_i_p_ctx_0_3 <= asd0_asd_iht_p_ctx_0_3
    asd0_tag_access <= asd0_asd_tag_access
    asd_pc_0_w <= asd0_asd_pc_w
    asd1_thread_group <= lit(1, width: 1)
    asd1_asi_mra_rd_en_last <= asi_mra_rd_en_last[1]
    asd1_asi_rd_immu_tag_target <= asi_rd_immu_tag_target[7..4]
    asd1_asi_rd_immu_tag_access <= asi_rd_immu_tag_access[7..4]
    asd1_asi_rd_dmmu_tag_target <= asi_rd_dmmu_tag_target[7..4]
    asd1_asi_rd_dmmu_tag_access <= asi_rd_dmmu_tag_access[7..4]
    asd1_asi_rd_i_access_target <= asi_rd_i_access_target[1]
    asd1_asi_rd_d_access_target <= asi_rd_d_access_target[1]
    asd1_asi_rd_access_target <= asi_rd_access_target[1]
    asd1_asi_rd_itte_tag <= asi_rd_itte_tag[7..4]
    asd1_asi_rd_itte_data <= asi_rd_itte_data[7..4]
    asd1_asi_rd_dtte <= asi_rd_dtte[6..4]
    asd1_asi_wr_immu_tag_access <= asi_wr_immu_tag_access[7..4]
    asd1_asi_i_tag_access_en <= asi_i_tag_access_en[7..4]
    asd1_asi_wr_itlb_data_in <= asi_wr_itlb_data_in[7..4]
    asd1_asi_wr_itlb_data_access <= asi_wr_itlb_data_access[7..4]
    asd1_asi_wr_immu_demap <= asi_wr_immu_demap[7..4]
    asd1_asi_wr_immu_demap_p <= asi_wr_immu_demap_p[7..4]
    asd1_asi_wr_immu_demap_n <= asi_wr_immu_demap_n[7..4]
    asd1_asi_i_data_in_en <= asi_i_data_in_en[7..4]
    asd1_asi_wr_dmmu_tag_access <= asi_wr_dmmu_tag_access[7..4]
    asd1_asi_d_tag_access_en <= asi_d_tag_access_en[7..4]
    asd1_asi_wr_dtlb_data_in <= asi_wr_dtlb_data_in[7..4]
    asd1_asi_wr_dtlb_data_access <= asi_wr_dtlb_data_access[7..4]
    asd1_asi_wr_dmmu_demap <= asi_wr_dmmu_demap[7..4]
    asd1_asi_wr_dmmu_demap_p <= asi_wr_dmmu_demap_p[7..4]
    asd1_asi_wr_dmmu_demap_s_n <= asi_wr_dmmu_demap_s_n[7..4]
    asd1_asi_d_data_in_en <= asi_d_data_in_en[7..4]
    asd1_asi_wr_p_context_0 <= asi_wr_p_context_0[7..4]
    asd1_asi_p_context_0_en <= asi_p_context_0_en[1]
    asd1_asi_mra_wr_data <= asi_mra_wr_data[39..0]
    asd1_asi_mra_rd_addr_bit_1 <= asi_mra_rd_addr_1[1]
    asd1_tlu_load_i_tag_access_p <= tlu_load_i_tag_access_p[7..4]
    asd1_tlu_load_i_tag_access_n <= tlu_load_i_tag_access_n[7..4]
    asd1_tlu_load_d_tag_access <= tlu_load_d_tag_access[7..4]
    asd1_tlu_load_d_tag_access_r <= tlu_load_d_tag_access_r[7..4]
    asd1_htc_wr_itlb_data_in <= htc_wr_itlb_data_in[7..4]
    asd1_htc_wr_dtlb_data_in <= htc_wr_dtlb_data_in[7..4]
    asd1_rd_data <= asd1_asd_rd_data
    asd1_asi_rd_data <= asd1_asd_asi_rd_data
    asd1_dtte_tag <= asd1_asd_dtte_tag
    asd1_dtte_data <= asd1_asd_dtte_data
    asd1_itte_tag_data_ <= asd1_asd_itte_tag_data_
    asd1_itte_index <= asd1_asd_itte_index
    asd_i_p_ctx_0_4 <= asd1_asd_iht_p_ctx_0_0
    asd_i_p_ctx_0_5 <= asd1_asd_iht_p_ctx_0_1
    asd_i_p_ctx_0_6 <= asd1_asd_iht_p_ctx_0_2
    asd_i_p_ctx_0_7 <= asd1_asd_iht_p_ctx_0_3
    asd1_tag_access <= asd1_asd_tag_access
    asd_pc_1_w <= asd1_asd_pc_w
    ase_mra_wr_data <= ase_ase_mra_wr_data
    ase_mra_wr_data_minbuf <= ase_ase_mra_wr_data_minbuf
    ase_mra_rd_data <= ase_ase_mra_rd_data
    ase_lsu_va_w <= ase_ase_lsu_va_w
    ase_lsu_context_w <= ase_ase_lsu_context_w
    ase_mbd_mbist_data <= ase_ase_mbd_mbist_data
    mmu_itte_tag_data <= ase_mmu_itte_tag_data
    meg1_data_in <= ase_mra_wr_data[81..41]
    meg1_parity_in <= lit(0, width: 1)
    meg0_data_in <= ase_mra_wr_data[40..0]
    meg0_parity_in <= lit(0, width: 1)
    mem1_asi_error_mask <= lit(1, width: 1)
    mem1_asi_mbist_ecc <= asi_mbist_ecc[1]
    mem1_parity_in <= meg1_parity_out
    mem0_asi_error_mask <= lit(1, width: 1)
    mem0_asi_mbist_ecc <= asi_mbist_ecc[0]
    mem0_parity_in <= meg0_parity_out
    mel0_crit_parity <= mel0_mel_crit_parity
    mel0_parity <= mel0_mel_parity
    med01_data_in <= asd0_rd_data[81..41]
    med01_parity_in <= mel0_crit_parity[1]
    med00_data_in <= asd0_rd_data[40..0]
    med00_parity_in <= mel0_crit_parity[0]
    mra0_wr_en <= asi_mra_wr_en[0]
    mra0_rd_adr <= cat(asi_mra_rd_addr_0[4..2], asd0_mra_rd_addr_bit_1, asi_mra_rd_addr_0[0])
    mra0_rd_en <= asi_mra_rd_en[0]
    mra0_din <= cat(mem_parity, ase_mra_wr_data_minbuf)
    mra0_data <= mra0_dout[81..0]
    mra0_parity <= mra0_dout[83..82]
    mel1_crit_parity <= mel1_mel_crit_parity
    mel1_parity <= mel1_mel_parity
    med11_data_in <= asd1_rd_data[81..41]
    med11_parity_in <= mel1_crit_parity[1]
    med10_data_in <= asd1_rd_data[40..0]
    med10_parity_in <= mel1_crit_parity[0]
    mra1_wr_en <= asi_mra_wr_en[1]
    mra1_rd_adr <= cat(asi_mra_rd_addr_1[4..2], asd1_mra_rd_addr_bit_1, asi_mra_rd_addr_1[0])
    mra1_rd_en <= asi_mra_rd_en[1]
    mra1_din <= cat(mem_parity, ase_mra_wr_data_minbuf)
    mra1_data <= mra1_dout[81..0]
    mra1_parity <= mra1_dout[83..82]
    seg_data_in <= cat(lit(0, width: 1).replicate(3), asi_seg_wr_data)
    seg_ecc <= seg_ecc_out
    sem_ecc <= sem_ecc_out
    sel_crit_ecc <= sel_sel_crit_ecc
    sed_data_in <= cat(lit(0, width: 1).replicate(3), asi_rd_data)
    sed_syndrome <= sed_syndrome_2
    scp0_wr_en <= asi_scp_wr_en[0]
    scp0_rd_en <= asi_scp_rd_en[0]
    scp0_din <= cat(sem_ecc, asi_wr_data)
    scp0_data <= scp0_dout[63..0]
    scp0_ecc <= scp0_dout[71..64]
    scp1_wr_en <= asi_scp_wr_en[1]
    scp1_rd_en <= asi_scp_rd_en[1]
    scp1_din <= cat(sem_ecc, asi_wr_data)
    scp1_data <= scp1_dout[63..0]
    scp1_ecc <= scp1_dout[71..64]
    htc_asi_wr_data <= asi_wr_data[2..0]
    htc_core_running <= htc_htc_core_running
    mmu_i_unauth_access <= htc_mmu_i_unauth_access
    mmu_i_tsb_miss <= htc_mmu_i_tsb_miss
    mmu_d_tsb_miss <= htc_mmu_d_tsb_miss
    mmu_reload_done_unused <= htc_mmu_reload_done
    htc_mra_addr_in <= htc_htc_mra_addr_in
    htc_mra_rd_en <= htc_htc_mra_rd_en
    htc_wr_itlb_data_in <= htc_htc_wr_itlb_data_in
    htc_wr_dtlb_data_in <= htc_htc_wr_dtlb_data_in
    htc_dtlb_clken <= htc_htc_dtlb_clken
    htc_itlb_clken <= htc_htc_itlb_clken
    htc_upd_pred_idx_hw2 <= htc_htc_upd_pred_idx_hw2
    htc_upd_grp <= htc_htc_upd_grp
    htc_upd_grp_x <= htc_htc_upd_grp_x
    htc_new_pred_bit <= htc_htc_new_pred_bit
    htc_tlb_miss_m <= htc_htc_tlb_miss_m
    mmu_l15_cpkt <= htc_mmu_l15_cpkt
    htc_conf_index_m2 <= htc_htc_conf_index_m2
    htc_vld_tsbptr_m2 <= htc_htc_vld_tsbptr_m2
    htc_rd_tteq <= htc_htc_rd_tteq
    htc_ra2pahit_hw5 <= htc_htc_ra2pahit_hw5
    htc_ranotpax_hw5 <= htc_htc_ranotpax_hw5
    htc_cindex_bit0 <= htc_htc_cindex_bit0
    htc_cindex_bit1 <= htc_htc_cindex_bit1
    htc_rrindex_bit0 <= htc_htc_rrindex_bit0
    htc_rrindex_bit1 <= htc_htc_rrindex_bit1
    htc_pid0_m0 <= htc_htc_pid0_m0
    htc_pid1_m0 <= htc_htc_pid1_m0
    htc_tsbrd_valid_m0 <= htc_htc_tsbrd_valid_m0
    htc_thr_valid_hw3 <= htc_htc_thr_valid_hw3
    htc_thr_prevalid_hw3 <= htc_htc_thr_prevalid_hw3
    htc_va_rd_m2_in <= htc_htc_va_rd_m2_in
    htc_data_rcvd_hw1 <= htc_htc_data_rcvd_hw1
    htc_tsb_hit_hw1 <= htc_htc_tsb_hit_hw1
    htc_tsb_done_hw2 <= htc_htc_tsb_done_hw2
    htc_thr_valid_m1 <= htc_htc_thr_valid_m1
    htc_thr_valid_m0 <= htc_htc_thr_valid_m0
    htc_hwtw_burst <= htc_htc_hwtw_burst
    mmu_i_tte_outofrange <= htc_mmu_i_tte_outofrange
    mmu_d_tte_outofrange <= htc_mmu_d_tte_outofrange
    rr_ecc_err_type <= htc_rr_ecc_err_type
    cfg_ecc_err_type <= htc_cfg_ecc_err_type
    l2_ecc_err_type <= htc_l2_ecc_err_type
    rr_ecc_err_hw5 <= htc_rr_ecc_err_hw5
    cfg_ecc_err_m3 <= htc_cfg_ecc_err_m3
    l2_ecc_err_hw1 <= htc_l2_ecc_err_hw1
    htc_ep_miss_hw1 <= htc_htc_ep_miss_hw1
    cfg_ecc_err_index <= htc_cfg_ecc_err_index
    rr_ecc_err_index <= htc_rr_ecc_err_index
    mmu_i_eccerr <= htc_mmu_i_eccerr
    mmu_d_eccerr <= htc_mmu_d_eccerr
    mmu_i_l2cerr <= htc_mmu_i_l2cerr
    mmu_d_l2cerr <= htc_mmu_d_l2cerr
    mmu_thr0_err_type <= htc_htc_thr0_err_type
    mmu_thr1_err_type <= htc_htc_thr1_err_type
    mmu_thr2_err_type <= htc_htc_thr2_err_type
    mmu_thr3_err_type <= htc_htc_thr3_err_type
    mmu_thr4_err_type <= htc_htc_thr4_err_type
    mmu_thr5_err_type <= htc_htc_thr5_err_type
    mmu_thr6_err_type <= htc_htc_thr6_err_type
    mmu_thr7_err_type <= htc_htc_thr7_err_type
    mmu_thr0_err_index <= htc_htc_thr0_err_index
    mmu_thr1_err_index <= htc_htc_thr1_err_index
    mmu_thr2_err_index <= htc_htc_thr2_err_index
    mmu_thr3_err_index <= htc_htc_thr3_err_index
    mmu_thr4_err_index <= htc_htc_thr4_err_index
    mmu_thr5_err_index <= htc_htc_thr5_err_index
    mmu_thr6_err_index <= htc_htc_thr6_err_index
    mmu_thr7_err_index <= htc_htc_thr7_err_index
    mmu_pmu_tid <= htc_mmu_pmu_tid
    htd_asi_data_in_real <= lit(0, width: 1)
    htd_l15_mmu_cpkt <= l15_mmu_cpkt[8..3]
    htd_tagaccess_din <= htd_htd_tagaccess_din
    htd_tlbdatain_din <= htd_htd_tlbdatain_din
    mmu_l15_addr <= htd_mmu_l15_addr
    htd_dmiss <= htd_htd_dmiss
    htd_sec_ctx <= htd_htd_sec_ctx
    htd_pred0_idx_m0 <= htd_htd_pred0_idx_m0
    htd_pred1_idx_m0 <= htd_htd_pred1_idx_m0
    htd_pred0_m0 <= htd_htd_pred0_m0
    htd_pred1_m0 <= htd_htd_pred1_m0
    htd_tsbptr <= htd_htd_tsbptr
    htd_zeroctx_m0 <= htd_htd_zeroctx_m0
    tsm_tsb_miss_hw2 <= tmc_tsm_tsb_miss_hw2
    tsm_rqv <= tmc_tsm_rqv
    tsm_waitfortte <= tmc_tsm_waitfortte
    trs_rqv <= trc_trs_rqv
    trs_null_st <= trc_trs_null_st
    trs_waitrr3_st <= trc_trs_waitrr3_st
    trs_ep_err <= trc_trs_ep_err
    trs_ecc_err <= trc_trs_ecc_err
    trs0_err_type <= trc_trs0_err_type
    trs1_err_type <= trc_trs1_err_type
    trs2_err_type <= trc_trs2_err_type
    trs3_err_type <= trc_trs3_err_type
    trs4_err_type <= trc_trs4_err_type
    trs5_err_type <= trc_trs5_err_type
    trs6_err_type <= trc_trs6_err_type
    trs7_err_type <= trc_trs7_err_type
    trs0_err_index <= trc_trs0_err_index
    trs1_err_index <= trc_trs1_err_index
    trs2_err_index <= trc_trs2_err_index
    trs3_err_index <= trc_trs3_err_index
    trs4_err_index <= trc_trs4_err_index
    trs5_err_index <= trc_trs5_err_index
    trs6_err_index <= trc_trs6_err_index
    trs7_err_index <= trc_trs7_err_index
    trs_eccerr_st <= trc_trs_eccerr_st
    trs_eperr_st <= trc_trs_eperr_st
    error_inject_unused_11_0 <= lsu_asi_error_inject[19..8]
    error_inject_unused_14_13 <= lsu_asi_error_inject[22..21]
    error_inject_unused_22_16 <= lsu_asi_error_inject[30..24]
    error_inject_unused <= cat(
      error_inject_unused_22_16, lit(0, width: 1), error_inject_unused_14_13, lit(0, width: 1),
      error_inject_unused_11_0
    )
    mmu_asi_index <= cat(sel_sel_syndrome, asi_mmu_asi_index)
    meg_parity <= cat(meg1_parity_out, meg0_parity_out)
    mem_parity <= cat(mem1_parity_out, mem0_parity_out)
  end
end
