# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu.v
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

# design/sys/iop/spc/tlu/rtl/tlu.v:35 (fixed configuration)
class Tlu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu"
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
  input :hver_mask_minor_rev, width: 4
  input :spc_aclk_wmr
  input :lb_scan_en_wmr
  input :wmr_scan_in
  input :tcu_wmr_vec_mask
  input :cmp_tick_enable
  input :lsu_asi_clken
  input :lsu_tlu_pmen
  input :mbi_tsa0_write_en
  input :mbi_tsa1_write_en
  input :mbi_tca_write_en
  input :mbi_addr, width: 5
  input :mbi_run
  input :mbi_wdata, width: 8
  input :mbi_tsa0_read_en
  input :mbi_tsa1_read_en
  input :mbi_tca_read_en
  input :mbi_tlu_cmpsel, width: 4
  input :tcu_shscan_pce_ov
  input :tcu_shscan_clk_stop
  input :tcu_shscan_aclk
  input :tcu_shscan_bclk
  input :tcu_shscan_scan_in
  input :tcu_shscan_scan_en
  input :tcu_shscanid, width: 3
  input :tcu_core_running, width: 8
  input :tcu_ss_mode
  input :tcu_do_mode
  input :tcu_ss_request
  input :ftu_ifu_quiesce, width: 8
  input :pku_quiesce, width: 8
  input :ftu_excp_way_d, width: 3
  input :ftu_excp_tid_d, width: 3
  input :ftu_excp_way_valid_d
  input :dec_inst0_cnt, width: 2
  input :dec_inst1_cnt, width: 2
  input :dec_raw_pick_p, width: 8
  input :dec_tid0_m, width: 2
  input :dec_tid1_m, width: 2
  input :dec_inst_valid_m, width: 2
  input :dec_lsu_inst_m, width: 2
  input :dec_fgu_inst_m, width: 2
  input :dec_illegal_inst_m, width: 2
  input :dec_exc0_m, width: 5
  input :dec_exc1_m, width: 5
  input :dec_done_inst_m, width: 2
  input :dec_retry_inst_m, width: 2
  input :dec_sir_inst_m, width: 2
  input :dec_hpriv_exc_m, width: 2
  input :dec_priv_exc_m, width: 2
  input :dec_fpdisable_exc_m, width: 2
  input :dec_br_taken_m, width: 2
  input :dec_annul_ds_m, width: 2
  input :dec_ds_m, width: 2
  input :dec_icache_perr_m, width: 2
  input :dec_cti_inst_m, width: 2
  input :dec_flush_b, width: 2
  input :exu_ibp_m, width: 2
  input :exu_tcc_m, width: 2
  input :exu_tof_m, width: 2
  input :exu_cecc_m, width: 2
  input :exu_uecc_m, width: 2
  input :exu0_ecc_addr_m, width: 5
  input :exu1_ecc_addr_m, width: 5
  input :exu0_ecc_check_m, width: 8
  input :exu1_ecc_check_m, width: 8
  input :exu_oor_va_m, width: 2
  input :exu_misalign_m, width: 2
  input :exu_spill_b, width: 2
  input :exu_fill_m, width: 2
  input :exu_normal_b, width: 2
  input :exu_cleanwin_b, width: 2
  input :exu0_wstate_b, width: 3
  input :exu1_wstate_b, width: 3
  input :exu0_ccr0, width: 8
  input :exu0_ccr1, width: 8
  input :exu0_ccr2, width: 8
  input :exu0_ccr3, width: 8
  input :exu1_ccr0, width: 8
  input :exu1_ccr1, width: 8
  input :exu1_ccr2, width: 8
  input :exu1_ccr3, width: 8
  input :exu0_cwp0, width: 3
  input :exu0_cwp1, width: 3
  input :exu0_cwp2, width: 3
  input :exu0_cwp3, width: 3
  input :exu1_cwp0, width: 3
  input :exu1_cwp1, width: 3
  input :exu1_cwp2, width: 3
  input :exu1_cwp3, width: 3
  input :exu0_trap_number_b, width: 8
  input :exu1_trap_number_b, width: 8
  input :exu_tlu_window_block, width: 2
  input :exu_address0_e, width: 48
  input :exu_address1_e, width: 48
  input :lsu_lddf_align_b
  input :lsu_stdf_align_b
  input :lsu_illegal_inst_b
  input :lsu_daccess_prot_b
  input :lsu_priv_action_b
  input :lsu_va_watchpoint_b
  input :lsu_pa_watchpoint_b
  input :lsu_align_b
  input :lsu_tlb_miss_b_
  input :lsu_dae_invalid_asi_b
  input :lsu_dae_nc_page_b
  input :lsu_dae_nfo_page_b
  input :lsu_dae_priv_viol_b
  input :lsu_dae_so_page
  input :lsu_priv_action_g
  input :lsu_tid_g, width: 3
  input :lsu_trap_flush, width: 8
  input :lsu_tlb_bypass_b
  input :lsu_tlb_real_b
  input :lsu_sync_inst_b
  input :lsu_stb_empty, width: 8
  input :lsu_tlu_twocycle_m
  input :lsu_block_store_b, width: 8
  input :lsu_dcmh_err_g
  input :lsu_dcvp_err_g
  input :lsu_dctp_err_g
  input :lsu_dcdp_err_g
  input :lsu_dcl2c_err_g
  input :lsu_dcl2u_err_g
  input :lsu_dcl2nd_err_g
  input :lsu_dcsoc_err_g
  input :lsu_dcerr_tid_g, width: 3
  input :lsu_dcerr_sfar_g, width: 9
  input :lsu_sbdlc_err_g
  input :lsu_sbdlu_err_g
  input :lsu_sbdpc_err_g
  input :lsu_sbdpu_err_g
  input :lsu_sbapp_err_g
  input :lsu_sbdiou_err_g
  input :lsu_stberr_tid_g, width: 3
  input :lsu_stberr_index_g, width: 3
  input :lsu_stberr_priv_g, width: 2
  input :lsu_stb_flush_g
  input :lsu_dttp_err_b
  input :lsu_dtdp_err_b
  input :lsu_dtmh_err_b
  input :lsu_perfmon_trap_b
  input :lsu_perfmon_trap_g
  input :lsu_va_b, width: 48
  input :lsu_ext_interrupt
  input :lsu_ext_int_type, width: 2
  input :lsu_ext_int_vec, width: 6
  input :lsu_ext_int_tid, width: 3
  input :l15_spc_data1, width: 16
  input :l15_spc_cpkt, width: 18
  input :l15_spc_valid
  input :lsu_asi_error_inject, width: 32
  input :lsu_rngf_cdbus, width: 65
  input :fgu_pdist_beat2_fx1
  input :fgu_predict_fx2
  input :fgu_cecc_fx2
  input :fgu_uecc_fx2
  input :fgu_ecc_addr_fx2, width: 6
  input :fgu_ecc_check_fx2, width: 14
  input :fgu_fpx_ieee_trap_fw
  input :fgu_fpd_ieee_trap_fw
  input :fgu_fpx_unfin_fw
  input :fgu_fpx_trap_tid_fw, width: 3
  input :fgu_fpd_unfin_fw
  input :fgu_fpd_idiv0_trap_fw
  input :fgu_fpd_trap_tid_fw, width: 3
  input :mmu_hw_tw_enable, width: 8
  input :mmu_write_itlb, width: 8
  input :mmu_reload_done, width: 8
  input :mmu_i_unauth_access, width: 8
  input :mmu_i_tsb_miss, width: 8
  input :mmu_d_tsb_miss, width: 8
  input :mmu_i_tte_outofrange, width: 8
  input :mmu_d_tte_outofrange, width: 8
  input :mmu_itte_tag_data, width: 48
  input :mmu_asi_data, width: 65
  input :mmu_asi_read
  input :mmu_dae_req
  input :mmu_dae_tid, width: 3
  input :mmu_asi_cecc
  input :mmu_asi_uecc
  input :mmu_asi_tid, width: 3
  input :mmu_asi_index, width: 11
  input :mmu_asi_mra_not_sca
  input :mmu_i_l2cerr, width: 8
  input :mmu_d_l2cerr, width: 8
  input :mmu_i_eccerr, width: 8
  input :mmu_d_eccerr, width: 8
  input :mmu_thr0_err_type, width: 3
  input :mmu_thr1_err_type, width: 3
  input :mmu_thr2_err_type, width: 3
  input :mmu_thr3_err_type, width: 3
  input :mmu_thr4_err_type, width: 3
  input :mmu_thr5_err_type, width: 3
  input :mmu_thr6_err_type, width: 3
  input :mmu_thr7_err_type, width: 3
  input :mmu_thr0_err_index, width: 3
  input :mmu_thr1_err_index, width: 3
  input :mmu_thr2_err_index, width: 3
  input :mmu_thr3_err_index, width: 3
  input :mmu_thr4_err_index, width: 3
  input :mmu_thr5_err_index, width: 3
  input :mmu_thr6_err_index, width: 3
  input :mmu_thr7_err_index, width: 3
  input :spu_pmu_ma_busy
  input :spu_tlu_cwq_busy
  input :spu_tlu_mamu_err_req, width: 11
  input :spu_tlu_ma_int_req, width: 5
  input :spu_tlu_cwq_int_req, width: 4
  input :spu_tlu_l2_error, width: 6
  input :pmu_tlu_trap_m, width: 8
  input :pmu_tlu_debug_event, width: 8
  output :scan_out
  output :wmr_scan_out
  output :spc_shscan_scan_out
  output :tlu_core_running_status, width: 8
  output :tlu_ss_complete
  output :tlu_hardstop_request
  output :tlu_softstop_request
  output :tlu_trigger_pulse
  output :tlu_dbg_instr_cmt_grp0, width: 2
  output :tlu_dbg_instr_cmt_grp1, width: 2
  output :tlu_flush_ifu, width: 8
  output :tlu_window_block, width: 2
  output :tlu_retry_state, width: 8
  output :tlu_halted, width: 8
  output :tlu_pc_0_d, width: 46
  output :tlu_pc_1_d, width: 46
  output :tlu_flush_exu_b, width: 2
  output :tlu_ccr_0, width: 8
  output :tlu_ccr_1, width: 8
  output :tlu_cwp_0, width: 3
  output :tlu_cwp_1, width: 3
  output :tlu_ccr_cwp_0_valid
  output :tlu_ccr_cwp_1_valid
  output :tlu_ccr_cwp_0_tid, width: 2
  output :tlu_ccr_cwp_1_tid, width: 2
  output :tlu_gl0, width: 2
  output :tlu_gl1, width: 2
  output :tlu_gl2, width: 2
  output :tlu_gl3, width: 2
  output :tlu_gl4, width: 2
  output :tlu_gl5, width: 2
  output :tlu_gl6, width: 2
  output :tlu_gl7, width: 2
  output :tlu_itlb_bypass_e, width: 2
  output :tlu_flush_lsu_b
  output :tlu_flush_fgu_b
  output :tlu_trap_pc_0, width: 48
  output :tlu_trap_pc_0_valid
  output :tlu_trap_0_tid, width: 2
  output :tlu_trap_pc_1, width: 48
  output :tlu_trap_pc_1_valid
  output :tlu_trap_1_tid, width: 2
  output :tlu_retry, width: 2
  output :tlu_ifu_invalidate, width: 2
  output :tlu_itlb_reload, width: 2
  output :tlu_itlb_bypass, width: 8
  output :tlu_release_tte, width: 8
  output :tlu_rngf_cdbus, width: 65
  output :tlu_rngf_cdbus_error
  output :tlu_asi_0, width: 8
  output :tlu_asi_1, width: 8
  output :tlu_asi_0_valid
  output :tlu_asi_1_valid
  output :tlu_asi_0_tid, width: 2
  output :tlu_asi_1_tid, width: 2
  output :tlu_tl_gt_0, width: 8
  output :tlu_lsu_clear_ctl_reg_, width: 8
  output :tlu_load_i_tag_access_p, width: 8
  output :tlu_load_i_tag_access_n, width: 8
  output :tlu_load_d_tag_access, width: 8
  output :tlu_load_d_tag_access_r, width: 8
  output :tlu_npc_w, width: 46
  output :tlu_pc_0_w, width: 35
  output :tlu_pc_1_w, width: 35
  output :tlu_iht_request, width: 8
  output :tlu_dht_request, width: 8
  output :tlu_mmu_tl_gt_0, width: 8
  output :tlu_flush_pmu_b, width: 2
  output :tlu_flush_pmu_w, width: 2
  output :tlu_pmu_trap_taken, width: 8
  output :tlu_pmu_trap_mask_e, width: 2
  output :tlu_lsu_hpstate_hpriv, width: 8
  output :tlu_lsu_pstate_priv, width: 8
  output :tlu_ifu_hpstate_hpriv, width: 8
  output :tlu_ifu_pstate_priv, width: 8
  output :tlu_pmu_hpstate_hpriv, width: 8
  output :tlu_pmu_pstate_priv, width: 8
  output :tlu_dec_hpstate_hpriv, width: 8
  output :tlu_dec_pstate_priv, width: 8
  output :tlu_dec_pstate_pef, width: 8
  output :tlu_pstate_cle, width: 8
  output :tlu_pstate_am, width: 8
  output :tlu_cerer_ittp
  output :tlu_cerer_itdp
  output :tlu_cerer_ittm
  output :tlu_cerer_hwtwmu
  output :tlu_cerer_hwtwl2
  output :tlu_cerer_icl2c
  output :tlu_cerer_icl2u
  output :tlu_cerer_icl2nd
  output :tlu_cerer_irf
  output :tlu_cerer_frf
  output :tlu_cerer_dttp
  output :tlu_cerer_dttm
  output :tlu_cerer_dtdp
  output :tlu_cerer_dcl2c
  output :tlu_cerer_dcl2u
  output :tlu_cerer_dcl2nd
  output :tlu_cerer_sbdlc
  output :tlu_cerer_sbdlu
  output :tlu_cerer_mrau
  output :tlu_cerer_scac
  output :tlu_cerer_scau
  output :tlu_cerer_sbapp
  output :tlu_cerer_l2c_socc
  output :tlu_cerer_l2u_socu
  output :tlu_cerer_icvp
  output :tlu_cerer_ictp
  output :tlu_cerer_ictm
  output :tlu_cerer_icdp
  output :tlu_cerer_dcvp
  output :tlu_cerer_dctp
  output :tlu_cerer_dctm
  output :tlu_cerer_dcdp
  output :tlu_cerer_sbdpc
  output :tlu_cerer_sbdpu
  output :tlu_cerer_mamu
  output :tlu_cerer_mal2c
  output :tlu_cerer_mal2u
  output :tlu_cerer_mal2nd
  output :tlu_cerer_cwql2c
  output :tlu_cerer_cwql2u
  output :tlu_cerer_cwql2nd
  output :tlu_cerer_sbdiou
  output :tlu_ceter_pscce, width: 8
  output :tlu_tag_access_tid_0_b, width: 2
  output :tlu_i_tag_access_0_b
  output :tlu_d_tag_access_0_b
  output :tlu_tag_access_tid_1_b, width: 2
  output :tlu_i_tag_access_1_b
  output :tlu_d_tag_access_1_b
  output :tlu_mbi_tsa0_fail
  output :tlu_mbi_tsa1_fail
  output :tlu_mbi_tca_fail
  output :tlu_spec_enable, width: 8

  wire :error_inject_unused, width: 23
  wire :rd_pce
  wire :wr_pce
  wire :bist_clk_mux_sel
  wire :tcu_scan_en_wmr
  wire :fls0_wmr_scanin
  wire :fls0_wmr_scanout
  wire :fls0_scanin
  wire :fls0_scanout
  wire :trl0_shscanid_2
  wire :trl0_shscanid, width: 2
  wire :cxi_xir, width: 8
  wire :cxi_ivt, width: 8
  wire :asi_spec_enable, width: 8
  wire :asi_immu_enable, width: 8
  wire :asi_irl_cleared, width: 8
  wire :asi_halt, width: 8
  wire :asi_clear_spu_trap_req, width: 8
  wire :tel_tsacu_exc, width: 8
  wire :pct0_iaw_exc_e, width: 2
  wire :pct_npc_0_w, width: 2
  wire :pct_npc_1_w, width: 2
  wire :pct_npc_2_w, width: 2
  wire :pct_npc_3_w, width: 2
  wire :pct_pc_oor_va_e, width: 2
  wire :trl_tl_eq_0, width: 8
  wire :trl_pil_mask_15, width: 8
  wire :trl_iln_exc, width: 8
  wire :trl_hstick_match, width: 8
  wire :trl_unhalt_, width: 8
  wire :trl_tlz_exc, width: 8
  wire :trl_nns_exc, width: 8
  wire :trl_ssc_exc, width: 8
  wire :trl_invalidate_pc, width: 8
  wire :trl_invalidate_npc, width: 8
  wire :trl_pc_sel_trap_pc, width: 8
  wire :trl_fls_npc_en, width: 8
  wire :trl_trap_taken, width: 8
  wire :trl0_take_sma
  wire :trl0_take_cwq
  wire :trl0_take_xir
  wire :trl0_take_ftt
  wire :trl_core_running_status, width: 8
  wire :trl0_tsa_wr_addr, width: 5
  wire :tlu_ceter_de, width: 8
  wire :tlu_ceter_dhcce, width: 8
  wire :tsd_hpstate_ibe, width: 8
  wire :tsd_hpstate_hpriv, width: 8
  wire :tsd_hpstate_red, width: 8
  wire :tsd_pstate_tct, width: 8
  wire :tsd_pstate_priv, width: 8
  wire :tsd_pstate_ie, width: 8
  wire :tsd_pstate_am, width: 8
  wire :tsd_itlb_bypass, width: 8
  wire :tsd0_mrqr_exc_
  wire :tsd0_dqr_exc_
  wire :asi_check_qr_exc, width: 8
  wire :dfd_fls_desr_f, width: 8
  wire :dfd_fls_desr_s, width: 8
  wire :ras_precise_error, width: 8
  wire :ras_disrupting_error, width: 8
  wire :ras_deferred_error, width: 8
  wire :fls0_spc_hardstop_request
  wire :fls0_spc_softstop_request
  wire :fls0_spc_trigger_pulse
  wire :tlu_flush_lsu_b_unused
  wire :tlu_flush_fgu_b_unused
  wire :fls0_flush_lsu_b
  wire :fls0_flush_fgu_b
  wire :fls0_tid_d, width: 2
  wire :fls0_tid_dec_b, width: 4
  wire :fls0_tid_dec_w, width: 4
  wire :fls_pc_sel_npc, width: 8
  wire :fls_pc_sel_npc_plus_4, width: 8
  wire :fls_npc_sel_npc_plus_4, width: 8
  wire :fls_npc_sel_npc_plus_8, width: 8
  wire :fls_npc_sel_target, width: 8
  wire :fls0_npc_b_sel_npc
  wire :fls0_pc_is_npc
  wire :fls_pstate_am_d_, width: 2
  wire :fls_pstate_am_b_, width: 2
  wire :fls_pstate_am_w_, width: 2
  wire :fls0_lsu_inst_w_unused
  wire :fls0_dfd_lsu_inst_b
  wire :fls_wstate0, width: 3
  wire :fls_wstate1, width: 3
  wire :fls_wstate2, width: 3
  wire :fls_wstate3, width: 3
  wire :fls_tcc_number_0, width: 8
  wire :fls_tcc_number_1, width: 8
  wire :fls_tcc_number_2, width: 8
  wire :fls_tcc_number_3, width: 8
  wire :fls_tid_dec_w_in, width: 8
  wire :fls_por_request, width: 8
  wire :fls_xir_request, width: 8
  wire :fls_ivt_request, width: 8
  wire :fls_sir_request, width: 8
  wire :fls_itm_request, width: 8
  wire :fls_iln_request, width: 8
  wire :fls_hst_request, width: 8
  wire :fls_tlz_request, width: 8
  wire :fls_sma_request, width: 8
  wire :fls_cwq_request, width: 8
  wire :fls_ade_request, width: 8
  wire :fls_iae_request, width: 8
  wire :fls_ipe_request, width: 8
  wire :fls_ipv_request, width: 2
  wire :fls_inp_request, width: 2
  wire :fls_iar_request, width: 2
  wire :fls_irr_request, width: 2
  wire :fls_mar_request, width: 2
  wire :fls_mrr_request, width: 2
  wire :fls_pro_request, width: 2
  wire :fls_ill_request, width: 2
  wire :fls_don_request, width: 2
  wire :fls_ret_request, width: 2
  wire :fls_fpd_request, width: 2
  wire :fls_snn_request, width: 2
  wire :fls_sno_request, width: 2
  wire :fls_fnn_request, width: 2
  wire :fls_fno_request, width: 2
  wire :fls_clw_request, width: 2
  wire :fls_dtm_request, width: 8
  wire :fls_ldf_request, width: 2
  wire :fls_stf_request, width: 2
  wire :fls_dap_request, width: 2
  wire :fls_vaw_request, width: 2
  wire :fls_iaw_request, width: 2
  wire :fls_paw_request, width: 2
  wire :fls_maa_request, width: 2
  wire :fls_fpe_request, width: 2
  wire :fls_fei_request, width: 8
  wire :fls_fof_request, width: 8
  wire :fls_pra_request, width: 8
  wire :fls_dia_request, width: 2
  wire :fls_ups_request, width: 8
  wire :fls_dpv_request, width: 2
  wire :fls_dnc_request, width: 2
  wire :fls_dnf_request, width: 2
  wire :fls_dso_request, width: 2
  wire :fls_tof_request, width: 2
  wire :fls_dbz_request, width: 8
  wire :fls_tcc_request, width: 2
  wire :fls_dae_request, width: 8
  wire :fls_lsr_request, width: 8
  wire :fls_irt_request, width: 2
  wire :fls_drt_request, width: 2
  wire :fls_pmu_request, width: 8
  wire :fls_mqr_request, width: 8
  wire :fls_dqr_request, width: 8
  wire :fls_rqr_request, width: 8
  wire :fls_idl_request, width: 8
  wire :fls_res_request, width: 8
  wire :fls_ssr_request, width: 8
  wire :fls_ssc_request, width: 8
  wire :fls_nns_request, width: 8
  wire :fls_ime_request, width: 8
  wire :fls_dme_request, width: 8
  wire :fls_eer_request, width: 8
  wire :fls_icp_request, width: 2
  wire :fls_ftt_request, width: 8
  wire :fls_ibp_request, width: 2
  wire :fls_tct_request, width: 2
  wire :fls_ref_request, width: 2
  wire :fls_ipe_dme_request, width: 2
  wire :fls_pc_valid, width: 8
  wire :fls_load_dsfar, width: 8
  wire :fls_irf_cecc_b, width: 2
  wire :fls_irf_uecc_b, width: 2
  wire :fls_kill_irf_ecc_w, width: 2
  wire :fls0_cwp0, width: 3
  wire :fls0_cwp1, width: 3
  wire :fls0_cwp2, width: 3
  wire :fls0_cwp3, width: 3
  wire :fls_core_running, width: 8
  wire :fls_ss_request
  wire :fls_pct_pc_en, width: 8
  wire :fls_pct_npc_en, width: 8
  wire :fls_trl_l1en, width: 8
  wire :fls0_npc_if_cnt_eq_1_d, width: 3
  wire :fls0_npc_if_cnt_eq_2_d, width: 3
  wire :fls0_npc_if_cnt_eq_3_d, width: 3
  wire :fls_flush, width: 8
  wire :fls_disrupting_flush_w, width: 2
  wire :fls_f_cecc_w
  wire :fls_f_uecc_w
  wire :fls_ss_update_pc_w, width: 2
  wire :fls1_wmr_scanin
  wire :fls1_wmr_scanout
  wire :fls1_scanin
  wire :fls1_scanout
  wire :trl1_shscanid_2
  wire :trl1_shscanid, width: 2
  wire :pct1_iaw_exc_e, width: 2
  wire :pct_npc_4_w, width: 2
  wire :pct_npc_5_w, width: 2
  wire :pct_npc_6_w, width: 2
  wire :pct_npc_7_w, width: 2
  wire :trl1_take_sma
  wire :trl1_take_cwq
  wire :trl1_take_xir
  wire :trl1_take_ftt
  wire :trl1_tsa_wr_addr, width: 5
  wire :tsd1_mrqr_exc_
  wire :tsd1_dqr_exc_
  wire :fls1_spc_hardstop_request
  wire :fls1_spc_softstop_request
  wire :fls1_spc_trigger_pulse
  wire :fls1_flush_lsu_b_unused
  wire :fls1_flush_fgu_b_unused
  wire :fls1_tid_d, width: 2
  wire :fls1_tid_dec_b, width: 4
  wire :fls1_tid_dec_w, width: 4
  wire :fls1_npc_b_sel_npc
  wire :fls1_pc_is_npc
  wire :fls1_lsu_inst_w
  wire :fls1_dfd_lsu_inst_b
  wire :fls_wstate4, width: 3
  wire :fls_wstate5, width: 3
  wire :fls_wstate6, width: 3
  wire :fls_wstate7, width: 3
  wire :fls_tcc_number_4, width: 8
  wire :fls_tcc_number_5, width: 8
  wire :fls_tcc_number_6, width: 8
  wire :fls_tcc_number_7, width: 8
  wire :fls1_cwp0, width: 3
  wire :fls1_cwp1, width: 3
  wire :fls1_cwp2, width: 3
  wire :fls1_cwp3, width: 3
  wire :fls_ss_request_unused
  wire :fls1_npc_if_cnt_eq_1_d, width: 3
  wire :fls1_npc_if_cnt_eq_2_d, width: 3
  wire :fls1_npc_if_cnt_eq_3_d, width: 3
  wire :fls_f_cecc_w_unused
  wire :fls_f_uecc_w_unused
  wire :pct0_wmr_scanin
  wire :pct0_wmr_scanout
  wire :pct0_scanin
  wire :pct0_scanout
  wire :tic_exu_address0_m, width: 46
  wire :asi_rd_pc, width: 8
  wire :asi_wr_iaw, width: 2
  wire :asi_wr_data_0, width: 64
  wire :trl_npc_sel_trap_npc, width: 8
  wire :trl_npc_sel_tnpc, width: 8
  wire :trl0_trap_type, width: 9
  wire :trl0_pc_thread_sel, width: 4
  wire :trl_pc_pstate_am_, width: 2
  wire :trl_pc_sel_pc, width: 2
  wire :trl_pc_sel_npc, width: 2
  wire :trl_pc_sel_trap, width: 2
  wire :trl_pc_sel_reset, width: 2
  wire :trl_pc_done, width: 2
  wire :trl_pc_retry, width: 2
  wire :trl_pc_tte, width: 2
  wire :trl_pct_trap_pc_en, width: 2
  wire :trl_pct_tnpc_en, width: 2
  wire :tsd0_tba, width: 34
  wire :tsd0_tpc, width: 46
  wire :tsd_tpc_oor_va, width: 2
  wire :tsd0_tnpc, width: 46
  wire :tsd_tnpc_oor_va, width: 2
  wire :tsd_tnpc_nonseq, width: 2
  wire :tsd0_asi_data_, width: 46
  wire :pct0_asi_data, width: 47
  wire :pct0_tsa_pc, width: 46
  wire :pct_tsa_pc_oor_va, width: 2
  wire :pct0_tsa_npc, width: 46
  wire :pct_tsa_npc_oor_va, width: 2
  wire :pct_tsa_npc_nonseq, width: 2
  wire :pct_npc_is_nonseq, width: 8
  wire :pct0_shadow_pc_d, width: 46
  wire :pct0_npc_w, width: 46
  wire :pct0_target_b, width: 46
  wire :pct0_trl_wr_data, width: 17
  wire :tsd_pc_0_w, width: 6
  wire :tlu_pc_0_prebuf_d, width: 46
  wire :pct1_wmr_scanin
  wire :pct1_wmr_scanout
  wire :pct1_scanin
  wire :pct1_scanout
  wire :tic_exu_address1_m, width: 46
  wire :asi_wr_data_1, width: 63
  wire :trl1_trap_type, width: 9
  wire :trl1_pc_thread_sel, width: 4
  wire :tsd1_tba, width: 34
  wire :tsd1_tpc, width: 46
  wire :tsd1_tnpc, width: 46
  wire :tsd1_asi_data_, width: 46
  wire :pct1_asi_data, width: 47
  wire :pct1_tsa_pc, width: 46
  wire :pct1_tsa_npc, width: 46
  wire :pct1_shadow_pc_d, width: 46
  wire :pct1_npc_w, width: 46
  wire :pct1_target_b, width: 46
  wire :pct1_trl_wr_data, width: 17
  wire :tsd_pc_1_w, width: 6
  wire :cxi_scanin
  wire :cxi_scanout
  wire :l15_spc_cpkt_unused, width: 13
  wire :l15_spc_data1_unused, width: 8
  wire :cth_wmr_scanin
  wire :cth_wmr_scanout
  wire :cth_scanin
  wire :cth_scanout
  wire :trl0_wmr_scanin
  wire :trl0_wmr_scanout
  wire :trl0_scanin
  wire :trl0_scanout
  wire :trl1_itw_last
  wire :tsa0_gl, width: 2
  wire :tsa_tnpc_nonseq, width: 2
  wire :tsd_hpstate_tlz, width: 8
  wire :tsd_htstate_hpriv, width: 2
  wire :asi_rd_tl, width: 8
  wire :asi_wr_tl, width: 8
  wire :asi_rd_pil, width: 8
  wire :asi_wr_pil, width: 8
  wire :asi_rd_gl, width: 8
  wire :asi_wr_gl, width: 8
  wire :asi_wr_set_softint, width: 8
  wire :asi_wr_clear_softint, width: 8
  wire :asi_rd_softint, width: 8
  wire :asi_wr_softint, width: 8
  wire :asi_rd_hintp, width: 8
  wire :asi_wr_hintp, width: 8
  wire :asi_preempt_trap, width: 2
  wire :asi_preempt_done_retry, width: 2
  wire :asi_rmw_tsa, width: 2
  wire :asi_wr_asireg, width: 8
  wire :asi_trl_pstate_en, width: 2
  wire :asi_mbist_tsa_rd_en, width: 2
  wire :asi_mbist_tsa_wr_en, width: 2
  wire :trl0_tsa_trap_type, width: 9
  wire :trl0_asireg_sel, width: 5
  wire :trl0_asireg_en
  wire :trl0_thread_sel, width: 4
  wire :trl0_tba_sel, width: 3
  wire :trl0_pstate_thread_sel, width: 5
  wire :trl0_don_ret_pstate_sel, width: 4
  wire :trl0_pstate_en
  wire :trl_reset_trap, width: 2
  wire :trl_other_trap, width: 2
  wire :trl_stay_in_priv, width: 2
  wire :trl_tsa_wr_en_pre, width: 2
  wire :trl_tsa_rd_en, width: 2
  wire :trl0_tsa_rd_addr, width: 5
  wire :trl0_save_tsa
  wire :trl0_tsd_tsa_en
  wire :trl0_tsd_tsa_wd_en
  wire :trl0_capture_ss
  wire :trl0_rmw_tsa
  wire :trl_tl_gt_0, width: 2
  wire :trl0_tsa_gl, width: 2
  wire :trl0_asi_data, width: 17
  wire :trl_ss_complete, width: 8
  wire :trl0_itw_wait
  wire :trl0_itw_last
  wire :trl0_shadow_tl, width: 3
  wire :trl0_tl_for_tt, width: 3
  wire :trl_tel_en, width: 2
  wire :trl_gl0, width: 2
  wire :trl_gl1, width: 2
  wire :trl_gl2, width: 2
  wire :trl_gl3, width: 2
  wire :trl_tsacu_en_in, width: 8
  wire :tlu_tsa_index_0, width: 3
  wire :tlu_tccd, width: 8
  wire :tlu_tcud, width: 8
  wire :tlu_tca_index_0, width: 2
  wire :trl1_wmr_scanin
  wire :trl1_wmr_scanout
  wire :trl1_scanin
  wire :trl1_scanout
  wire :tsa1_gl, width: 2
  wire :trl1_tsa_trap_type, width: 9
  wire :trl1_asireg_sel, width: 5
  wire :trl1_asireg_en
  wire :trl1_thread_sel, width: 4
  wire :trl1_tba_sel, width: 3
  wire :trl1_pstate_thread_sel, width: 5
  wire :trl1_don_ret_pstate_sel, width: 4
  wire :trl1_pstate_en
  wire :trl1_tsa_rd_addr, width: 5
  wire :trl1_save_tsa
  wire :trl1_tsd_tsa_en
  wire :trl1_tsd_tsa_wd_en
  wire :trl1_capture_ss
  wire :trl1_rmw_tsa
  wire :trl1_tsa_gl, width: 2
  wire :trl1_asi_data, width: 17
  wire :trl1_itw_wait_unused
  wire :trl1_shadow_tl, width: 3
  wire :trl1_tl_for_tt, width: 3
  wire :trl_gl4, width: 2
  wire :trl_gl5, width: 2
  wire :trl_gl6, width: 2
  wire :trl_gl7, width: 2
  wire :tlu_tsa_index_1, width: 3
  wire :tlu_tca_index_1, width: 2
  wire :teg0_data_in, width: 136
  wire :tsd_wr_tpc_oor_va, width: 2
  wire :tsd_wr_tnpc_oor_va, width: 2
  wire :tsd_wr_tnpc_nonseq, width: 2
  wire :tsd0_wr_gl, width: 2
  wire :tsd0_wr_data, width: 30
  wire :tsd0_wr_trap_type, width: 9
  wire :tsd0_wr_tpc, width: 46
  wire :tsd0_wr_tnpc, width: 46
  wire :teg0_ecc, width: 16
  wire :asi_error_tsau
  wire :asi_mbist_tsa_ecc_in, width: 8
  wire :tem0_ecc, width: 16
  wire :tel0_scanin
  wire :tel0_scanout
  wire :asi_mbist_tel_en, width: 2
  wire :tsa0_ecc, width: 16
  wire :ted0_syndrome, width: 16
  wire :ted00_cecc_err
  wire :ted00_uecc_err
  wire :ted00_uecc_err_
  wire :ted01_cecc_err
  wire :ted01_uecc_err
  wire :ted01_uecc_err_
  wire :tel0_syndrome, width: 16
  wire :tel0_ecc, width: 16
  wire :tel0_crit_ecc, width: 16
  wire :tel0_tsac
  wire :tel0_tsau
  wire :tlu_tsac, width: 8
  wire :tlu_tsau, width: 8
  wire :tsd0_ted_mra_rd_data, width: 136
  wire :tlu_cerer_tsac
  wire :tlu_cerer_tsau
  wire :asi_tsacu, width: 2
  wire :tsb0_data_out, width: 136
  wire :trl_tsa_wr_en, width: 2
  wire :tsa0_scanin
  wire :tsa0_scanout
  wire :tsa_tpc_oor_va, width: 2
  wire :tsa_tnpc_oor_va, width: 2
  wire :tsa0_rd_data, width: 30
  wire :tsa0_trap_type, width: 9
  wire :tsa0_tpc, width: 46
  wire :tsa0_tnpc, width: 46
  wire :teg1_data_in, width: 136
  wire :tsd1_wr_gl, width: 2
  wire :tsd1_wr_data, width: 30
  wire :tsd1_wr_trap_type, width: 9
  wire :tsd1_wr_tpc, width: 46
  wire :tsd1_wr_tnpc, width: 46
  wire :teg1_ecc, width: 16
  wire :tem1_ecc, width: 16
  wire :tel1_scanin
  wire :tel1_scanout
  wire :tsa1_ecc, width: 16
  wire :ted1_syndrome, width: 16
  wire :ted10_cecc_err
  wire :ted10_uecc_err
  wire :ted10_uecc_err_
  wire :ted11_cecc_err
  wire :ted11_uecc_err
  wire :ted11_uecc_err_
  wire :tel1_syndrome, width: 16
  wire :tel1_ecc, width: 16
  wire :tel1_crit_ecc, width: 16
  wire :tel1_tsac
  wire :tel1_tsau
  wire :tsd1_ted_mra_rd_data, width: 136
  wire :tsb1_data_out, width: 136
  wire :tsa1_scanin
  wire :tsa1_scanout
  wire :tsa1_rd_data, width: 30
  wire :tsa1_trap_type, width: 9
  wire :tsa1_tpc, width: 46
  wire :tsa1_tnpc, width: 46
  wire :tsd0_wmr_scanin
  wire :tsd0_wmr_scanout
  wire :tsd0_scanin
  wire :tsd0_scanout
  wire :asi_wr_mondo_head, width: 2
  wire :asi_wr_mondo_tail, width: 2
  wire :asi_wr_device_head, width: 2
  wire :asi_wr_device_tail, width: 2
  wire :asi_wr_res_err_head, width: 2
  wire :asi_wr_res_err_tail, width: 2
  wire :asi_wr_nonres_err_head, width: 2
  wire :asi_wr_nonres_err_tail, width: 2
  wire :asi_rd_iqr_reg, width: 2
  wire :asi_rd_tpc, width: 2
  wire :asi_wr_tpc, width: 2
  wire :asi_rd_tnpc, width: 2
  wire :asi_wr_tnpc, width: 2
  wire :asi_rd_tstate, width: 2
  wire :asi_wr_tstate, width: 2
  wire :asi_rd_tt, width: 2
  wire :asi_wr_tt, width: 2
  wire :asi_rd_htstate, width: 2
  wire :asi_wr_htstate, width: 2
  wire :asi_wr_tba, width: 8
  wire :asi_wr_pstate, width: 8
  wire :asi_wr_hpstate, width: 8
  wire :asi_wr_htba, width: 8
  wire :asi_rd_asireg, width: 8
  wire :asi_rd_tba_htba, width: 2
  wire :asi_rd_pstate_hpstate, width: 2
  wire :asi_tsd0_wr_data_12
  wire :asi_tsd0_wr_data_10_08, width: 3
  wire :asi_tsd0_wr_data_05_00, width: 6
  wire :tsd0_asi_data, width: 2
  wire :tsd0_shadow_pstate, width: 11
  wire :tsd0_shadow_tpc, width: 46
  wire :tsd0_shadow_tt, width: 9
  wire :tsd0_mbist_data, width: 32
  wire :tsd1_wmr_scanin
  wire :tsd1_wmr_scanout
  wire :tsd1_scanin
  wire :tsd1_scanout
  wire :asi_tsd1_wr_data_12
  wire :asi_tsd1_wr_data_10_08, width: 3
  wire :asi_tsd1_wr_data_05_00, width: 6
  wire :tsd1_asi_data, width: 2
  wire :tsd1_shadow_pstate, width: 11
  wire :tsd1_shadow_tpc, width: 46
  wire :tsd1_shadow_tt, width: 9
  wire :tsd1_mbist_data, width: 32
  wire :asi_wmr_scanin
  wire :asi_wmr_scanout
  wire :asi_scanin
  wire :asi_scanout
  wire :tic_scanin
  wire :tic_scanout
  wire :tca_scanin
  wire :tca_scanout
  wire :tic_cmpr_addr, width: 5
  wire :tic_cmpr_rd_en
  wire :tic_cmpr_wr_en
  wire :cem_ecc, width: 8
  wire :asi_tca_wr_data_63
  wire :tca_ecc, width: 8
  wire :tca_cmpr_data_in, width: 64
  wire :cep_scanin
  wire :cep_scanout
  wire :cep_wr_data, width: 64
  wire :ceg_ecc, width: 8
  wire :asi_error_tccu
  wire :cel_scanin
  wire :cel_scanout
  wire :tic_cmpr_data, width: 64
  wire :cel_crit_ecc, width: 8
  wire :ced_syndrome, width: 8
  wire :ced_cecc_err
  wire :ced_uecc_err
  wire :ced_uecc_err__unused
  wire :cer_scanin
  wire :cer_scanout
  wire :ras_wmr_scanin
  wire :ras_wmr_scanout
  wire :ras_scanin
  wire :ras_scanout
  wire :cth_wr_data, width: 62
  wire :dfd_wmr_scanin
  wire :dfd_wmr_scanout
  wire :dfd_scanin
  wire :dfd_scanout
  wire :sse_scanin
  wire :sse_scanout
  wire :shscan_l2clk
  wire :asi_ece_exc
  wire :asi_eue_exc
  wire :asi_ecc_tid, width: 3
  wire :asi_decr, width: 18
  wire :asi_rd_iaw
  wire :cth_irl_cleared, width: 64
  wire :tlu_cerer_l2nd
  wire :cxi_wr_int_dis, width: 8
  wire :cxi_int_dis_vec, width: 6
  wire :cxi_l2_soc_sre
  wire :cxi_l2_soc_err_type, width: 2
  wire :cxi_l2_soc_tid, width: 3
  wire :cxi_l2_err
  wire :cxi_soc_err
  wire :asi_wr_int_rec, width: 8
  wire :asi_rd_inc_vec_2, width: 8
  wire :asi_int_rec_mux_sel_in, width: 3
  wire :asi_rd_int_rec
  wire :asi_rd_inc_vec
  wire :asi_wr_any_int_rec
  wire :asi_rd_stage_1
  wire :dfd_asi_data, width: 48
  wire :dfd_asi_desr, width: 19
  wire :cth_asi_data, width: 64
  wire :tic_addr, width: 5
  wire :tic_not_valid
  wire :tic_match
  wire :cel_tccd
  wire :cel_tcud
  wire :asi_tsa_rd_addr, width: 5
  wire :asi_tsa_rd_iqr_ecc
  wire :asi_tsa_tid, width: 2
  wire :asi_mbist_addr, width: 5
  wire :asi_error_mask, width: 8
  wire :asi_mbist_run
  wire :asi_rd_iqr, width: 3
  wire :asi_rd_h_pstate_tba, width: 3
  wire :asi_tsa_wr_data, width: 48
  wire :asi_tsa_wr_data_npc_oor_va
  wire :asi_tsa_wr_data_npc_nonseq
  wire :asi_mbist_ecc_in, width: 8
  wire :asi_mbist_cmpsel, width: 4
  wire :mbd_compare
  wire :tic_asi_data, width: 64
  wire :cel_ecc, width: 8
  wire :cer_asi_data, width: 64
  wire :cel_tccp
  wire :cel_tcup
  wire :dfd_desr_f, width: 8
  wire :dfd_fesr_f, width: 8
  wire :asi_rd_tick
  wire :asi_wr_tick
  wire :asi_tca_addr, width: 5
  wire :asi_tca_addr_valid
  wire :asi_tca_wr
  wire :asi_rd_cerer
  wire :asi_rd_ceter
  wire :asi_wr_cerer
  wire :asi_ceter_tid, width: 3
  wire :asi_wr_ceter
  wire :asi_rd_tid, width: 3
  wire :asi_rd_isfsr
  wire :asi_rd_dsfsr
  wire :asi_rd_dsfar
  wire :asi_rd_desr
  wire :asi_rd_fesr
  wire :asi_wr_isfsr, width: 8
  wire :asi_wr_dsfsr, width: 8
  wire :asi_wr_dsfar, width: 8
  wire :asi_tsac
  wire :asi_tsau
  wire :asi_tsacu_tid, width: 3
  wire :asi_stg1_en
  wire :asi_mbd_compare_data, width: 8
  wire :asi_mbd_sel_tsd0
  wire :asi_mbd_sel_tsd1
  wire :asi_mbd_sel_tic
  wire :asi_tccup_in
  wire :asi_tccud_in
  wire :tlu_tca_tid, width: 3
  wire :tlu_tca_index, width: 2
  wire :tic_mbist_data, width: 32
  wire :tic_exu_address0_b, width: 2
  wire :tic_exu_address1_b, width: 2
  wire :tlu_cerer_tccp
  wire :tlu_cerer_tcup
  wire :tlu_cerer_tccd
  wire :tlu_cerer_tcud
  wire :cel_syndrome, width: 8
  wire :dfd_desr_s, width: 8
  wire :dfd_fesr_priv_0, width: 2
  wire :dfd_fesr_priv_1, width: 2
  wire :dfd_fesr_priv_2, width: 2
  wire :dfd_fesr_priv_3, width: 2
  wire :dfd_fesr_priv_4, width: 2
  wire :dfd_fesr_priv_5, width: 2
  wire :dfd_fesr_priv_6, width: 2
  wire :dfd_fesr_priv_7, width: 2
  wire :ras_asi_data, width: 4
  wire :ras_dsfar_0, width: 20
  wire :ras_dsfar_1, width: 20
  wire :ras_dsfar_2, width: 20
  wire :ras_dsfar_3, width: 20
  wire :ras_dsfar_4, width: 20
  wire :ras_dsfar_5, width: 20
  wire :ras_dsfar_6, width: 20
  wire :ras_dsfar_7, width: 20
  wire :ras_dsfar_sel_lsu_va, width: 8
  wire :ras_dsfar_sel_ras, width: 8
  wire :ras_dsfar_sel_tsa, width: 8
  wire :ras_rd_dsfar, width: 8
  wire :ras_desr_et_0, width: 6
  wire :ras_desr_et_1, width: 6
  wire :ras_desr_et_2, width: 6
  wire :ras_desr_et_3, width: 6
  wire :ras_desr_et_4, width: 6
  wire :ras_desr_et_5, width: 6
  wire :ras_desr_et_6, width: 6
  wire :ras_desr_et_7, width: 6
  wire :ras_desr_ea_0, width: 11
  wire :ras_desr_ea_1, width: 11
  wire :ras_desr_ea_2, width: 11
  wire :ras_desr_ea_3, width: 11
  wire :ras_desr_ea_4, width: 11
  wire :ras_desr_ea_5, width: 11
  wire :ras_desr_ea_6, width: 11
  wire :ras_desr_ea_7, width: 11
  wire :ras_desr_me_0
  wire :ras_desr_me_1
  wire :ras_desr_me_2
  wire :ras_desr_me_3
  wire :ras_desr_me_4
  wire :ras_desr_me_5
  wire :ras_desr_me_6
  wire :ras_desr_me_7
  wire :ras_desr_en, width: 8
  wire :ras_write_desr_1st, width: 8
  wire :ras_write_desr_2nd, width: 8
  wire :ras_rd_desr, width: 8
  wire :ras_fesr_et_0, width: 2
  wire :ras_fesr_et_1, width: 2
  wire :ras_fesr_et_2, width: 2
  wire :ras_fesr_et_3, width: 2
  wire :ras_fesr_et_4, width: 2
  wire :ras_fesr_et_5, width: 2
  wire :ras_fesr_et_6, width: 2
  wire :ras_fesr_et_7, width: 2
  wire :ras_fesr_ea_0, width: 5
  wire :ras_fesr_ea_1, width: 5
  wire :ras_fesr_ea_2, width: 5
  wire :ras_fesr_ea_3, width: 5
  wire :ras_fesr_ea_4, width: 5
  wire :ras_fesr_ea_5, width: 5
  wire :ras_fesr_ea_6, width: 5
  wire :ras_fesr_ea_7, width: 5
  wire :ras_fesr_en, width: 8
  wire :ras_write_fesr, width: 8
  wire :ras_fesr_priv, width: 2
  wire :ras_update_priv, width: 8
  wire :ras_rd_fesr, width: 8
  wire :sse_shscan_clk_stop
  wire :sse_shadow_pc, width: 46
  wire :fls0_thread_group
  wire :fls0_trl_shscanid, width: 3
  wire :fls0_tcu_core_running, width: 4
  wire :fls0_cxi_xir, width: 4
  wire :fls0_cxi_ivt, width: 4
  wire :fls0_dec_raw_pick_p, width: 3
  wire :fls0_dec_inst_valid_m
  wire :fls0_dec_lsu_inst_m
  wire :fls0_dec_fgu_inst_m
  wire :fls0_dec_illegal_inst_m
  wire :fls0_dec_done_inst_m
  wire :fls0_dec_retry_inst_m
  wire :fls0_dec_sir_inst_m
  wire :fls0_dec_hpriv_exc_m
  wire :fls0_dec_priv_exc_m
  wire :fls0_dec_fpdisable_exc_m
  wire :fls0_dec_br_taken_m
  wire :fls0_dec_annul_ds_m
  wire :fls0_dec_ds_m
  wire :fls0_dec_icache_perr_m
  wire :fls0_dec_cti_inst_m
  wire :fls0_dec_flush_b
  wire :fls0_exu_ibp_m
  wire :fls0_exu_tcc_m
  wire :fls0_exu_tof_m
  wire :fls0_exu_cecc_m
  wire :fls0_exu_uecc_m
  wire :fls0_exu_oor_va_m
  wire :fls0_exu_misalign_m
  wire :fls0_exu_spill_b
  wire :fls0_exu_fill_m
  wire :fls0_exu_normal_b
  wire :fls0_exu_cleanwin_b
  wire :fls0_lsu_trap_flush, width: 4
  wire :fls0_lsu_spec_enable, width: 4
  wire :fls0_lsu_block_store_b, width: 4
  wire :fls0_lsu_immu_enable, width: 4
  wire :fls0_asi_irl_cleared, width: 4
  wire :fls0_asi_halt, width: 4
  wire :fls0_asi_clear_spu_trap_req, width: 4
  wire :fls0_tel_tsacu_exc, width: 4
  wire :fls0_mmu_hw_tw_enable, width: 4
  wire :fls0_mmu_i_unauth_access, width: 4
  wire :fls0_mmu_i_tsb_miss, width: 4
  wire :fls0_mmu_d_tsb_miss, width: 4
  wire :fls0_mmu_i_tte_outofrange, width: 4
  wire :fls0_mmu_d_tte_outofrange, width: 4
  wire :fls0_mmu_i_eccerr, width: 4
  wire :fls0_mmu_d_eccerr, width: 4
  wire :fls0_mmu_thr0_err_type_b1
  wire :fls0_mmu_thr1_err_type_b1
  wire :fls0_mmu_thr2_err_type_b1
  wire :fls0_mmu_thr3_err_type_b1
  wire :fls0_pmu_tlu_trap_m, width: 4
  wire :fls0_pmu_tlu_debug_event, width: 4
  wire :fls0_pct_pc_oor_va_e
  wire :fls0_flsx_flush_lsu_b
  wire :fls0_flsx_flush_fgu_b
  wire :fls0_trl_tl_eq_0, width: 4
  wire :fls0_trl_pil_mask_15, width: 4
  wire :fls0_trl_iln_exc, width: 4
  wire :fls0_trl_hstick_match, width: 4
  wire :fls0_trl_unhalt_, width: 4
  wire :fls0_trl_tlz_exc, width: 4
  wire :fls0_trl_nns_exc, width: 4
  wire :fls0_trl_ssc_exc, width: 4
  wire :fls0_trl_invalidate_pc, width: 4
  wire :fls0_trl_invalidate_npc, width: 4
  wire :fls0_trl_pc_sel_trap_pc, width: 4
  wire :fls0_trl_fls_npc_en, width: 4
  wire :fls0_trl_trap_taken, width: 4
  wire :fls0_trl_core_running_status, width: 4
  wire :fls0_trl_check_rqr
  wire :fls0_tlu_ceter_de, width: 4
  wire :fls0_tlu_ceter_dhcce, width: 4
  wire :fls0_tsd_hpstate_ibe, width: 4
  wire :fls0_tsd_hpstate_hpriv, width: 4
  wire :fls0_tsd_hpstate_red, width: 4
  wire :fls0_tsd_pstate_tct, width: 4
  wire :fls0_tsd_pstate_priv, width: 4
  wire :fls0_tsd_pstate_ie, width: 4
  wire :fls0_tsd_pstate_am, width: 4
  wire :fls0_tsd_itlb_bypass, width: 4
  wire :fls0_asi_check_qr_exc, width: 4
  wire :fls0_dfd_fls_desr_f, width: 4
  wire :fls0_dfd_fls_desr_s, width: 4
  wire :fls0_ras_precise_error, width: 4
  wire :fls0_ras_disrupting_error, width: 4
  wire :fls0_ras_deferred_error, width: 4
  wire :fls0_tlu_dbg_instr_cmt_grp, width: 2
  wire :fls0_tlu_flush_ifu, width: 4
  wire :fls0_tlu_flush_exu_b
  wire :fls0_tlu_flush_pmu_b
  wire :fls0_tlu_flush_pmu_w
  wire :fls0_tlu_load_i_tag_access_p, width: 4
  wire :fls0_tlu_load_i_tag_access_n, width: 4
  wire :fls0_tlu_load_d_tag_access, width: 4
  wire :fls0_tlu_load_d_tag_access_r, width: 4
  wire :fls0_fls_tid_d, width: 2
  wire :fls0_fls_tid_dec_b, width: 4
  wire :fls0_fls_tid_dec_w, width: 4
  wire :fls0_fls_pc_sel_npc, width: 4
  wire :fls0_fls_pc_sel_npc_plus_4, width: 4
  wire :fls0_fls_npc_sel_npc_plus_4, width: 4
  wire :fls0_fls_npc_sel_npc_plus_8, width: 4
  wire :fls0_fls_npc_sel_target, width: 4
  wire :fls0_fls_pstate_am_d_
  wire :fls0_fls_pstate_am_b_
  wire :fls0_fls_pstate_am_w_
  wire :fls0_fls_wstate0, width: 3
  wire :fls0_fls_wstate1, width: 3
  wire :fls0_fls_wstate2, width: 3
  wire :fls0_fls_wstate3, width: 3
  wire :fls0_fls_tcc_number_0, width: 8
  wire :fls0_fls_tcc_number_1, width: 8
  wire :fls0_fls_tcc_number_2, width: 8
  wire :fls0_fls_tcc_number_3, width: 8
  wire :fls0_fls_tid_dec_w_in, width: 4
  wire :fls0_fls_por_request, width: 4
  wire :fls0_fls_xir_request, width: 4
  wire :fls0_fls_ivt_request, width: 4
  wire :fls0_fls_sir_request, width: 4
  wire :fls0_fls_itm_request, width: 4
  wire :fls0_fls_iln_request, width: 4
  wire :fls0_fls_hst_request, width: 4
  wire :fls0_fls_tlz_request, width: 4
  wire :fls0_fls_sma_request, width: 4
  wire :fls0_fls_cwq_request, width: 4
  wire :fls0_fls_ade_request, width: 4
  wire :fls0_fls_iae_request, width: 4
  wire :fls0_fls_ipe_request, width: 4
  wire :fls0_fls_ipv_request
  wire :fls0_fls_inp_request
  wire :fls0_fls_iar_request
  wire :fls0_fls_irr_request
  wire :fls0_fls_mar_request
  wire :fls0_fls_mrr_request
  wire :fls0_fls_pro_request
  wire :fls0_fls_ill_request
  wire :fls0_fls_don_request
  wire :fls0_fls_ret_request
  wire :fls0_fls_fpd_request
  wire :fls0_fls_snn_request
  wire :fls0_fls_sno_request
  wire :fls0_fls_fnn_request
  wire :fls0_fls_fno_request
  wire :fls0_fls_clw_request
  wire :fls0_fls_dtm_request, width: 4
  wire :fls0_fls_ldf_request
  wire :fls0_fls_stf_request
  wire :fls0_fls_dap_request
  wire :fls0_fls_vaw_request
  wire :fls0_fls_iaw_request
  wire :fls0_fls_paw_request
  wire :fls0_fls_maa_request
  wire :fls0_fls_fpe_request
  wire :fls0_fls_fei_request, width: 4
  wire :fls0_fls_fof_request, width: 4
  wire :fls0_fls_pra_request, width: 4
  wire :fls0_fls_dia_request
  wire :fls0_fls_ups_request, width: 4
  wire :fls0_fls_dpv_request
  wire :fls0_fls_dnc_request
  wire :fls0_fls_dnf_request
  wire :fls0_fls_dso_request
  wire :fls0_fls_tof_request
  wire :fls0_fls_dbz_request, width: 4
  wire :fls0_fls_tcc_request
  wire :fls0_fls_dae_request, width: 4
  wire :fls0_fls_lsr_request, width: 4
  wire :fls0_fls_irt_request
  wire :fls0_fls_drt_request
  wire :fls0_fls_pmu_request, width: 4
  wire :fls0_fls_mqr_request, width: 4
  wire :fls0_fls_dqr_request, width: 4
  wire :fls0_fls_rqr_request, width: 4
  wire :fls0_fls_idl_request, width: 4
  wire :fls0_fls_res_request, width: 4
  wire :fls0_fls_ssr_request, width: 4
  wire :fls0_fls_ssc_request, width: 4
  wire :fls0_fls_nns_request, width: 4
  wire :fls0_fls_ime_request, width: 4
  wire :fls0_fls_dme_request, width: 4
  wire :fls0_fls_eer_request, width: 4
  wire :fls0_fls_icp_request
  wire :fls0_fls_ftt_request, width: 4
  wire :fls0_fls_ibp_request
  wire :fls0_fls_tct_request
  wire :fls0_fls_ref_request
  wire :fls0_fls_ipe_dme_request
  wire :fls0_fls_pc_valid, width: 4
  wire :fls0_fls_load_dsfar, width: 4
  wire :fls0_fls_irf_cecc_b
  wire :fls0_fls_irf_uecc_b
  wire :fls0_fls_kill_irf_ecc_w
  wire :fls0_fls_cwp0, width: 3
  wire :fls0_fls_cwp1, width: 3
  wire :fls0_fls_cwp2, width: 3
  wire :fls0_fls_cwp3, width: 3
  wire :fls0_fls_core_running, width: 4
  wire :fls0_fls_pct_pc_en, width: 4
  wire :fls0_fls_pct_npc_en, width: 4
  wire :fls0_fls_trl_l1en, width: 4
  wire :fls0_fls_npc_if_cnt_eq_1_d, width: 3
  wire :fls0_fls_npc_if_cnt_eq_2_d, width: 3
  wire :fls0_fls_npc_if_cnt_eq_3_d, width: 3
  wire :fls0_fls_flush, width: 4
  wire :fls0_fls_disrupting_flush_w
  wire :fls0_fls_ss_update_pc_w
  wire :fls0_tlu_iht_request, width: 4
  wire :fls0_tlu_dht_request, width: 4
  wire :fls0_tlu_itlb_bypass_e
  wire :fls0_tlu_tag_access_tid_b, width: 2
  wire :fls0_tlu_retry_state, width: 4
  wire :fls0_tlu_halted, width: 4
  wire :fls1_thread_group
  wire :fls1_trl_shscanid, width: 3
  wire :fls1_tcu_core_running, width: 4
  wire :fls1_cxi_xir, width: 4
  wire :fls1_cxi_ivt, width: 4
  wire :fls1_dec_raw_pick_p, width: 3
  wire :fls1_dec_inst_valid_m
  wire :fls1_dec_lsu_inst_m
  wire :fls1_dec_fgu_inst_m
  wire :fls1_dec_illegal_inst_m
  wire :fls1_dec_done_inst_m
  wire :fls1_dec_retry_inst_m
  wire :fls1_dec_sir_inst_m
  wire :fls1_dec_hpriv_exc_m
  wire :fls1_dec_priv_exc_m
  wire :fls1_dec_fpdisable_exc_m
  wire :fls1_dec_br_taken_m
  wire :fls1_dec_annul_ds_m
  wire :fls1_dec_ds_m
  wire :fls1_dec_icache_perr_m
  wire :fls1_dec_cti_inst_m
  wire :fls1_dec_flush_b
  wire :fls1_exu_ibp_m
  wire :fls1_exu_tcc_m
  wire :fls1_exu_tof_m
  wire :fls1_exu_cecc_m
  wire :fls1_exu_uecc_m
  wire :fls1_exu_oor_va_m
  wire :fls1_exu_misalign_m
  wire :fls1_exu_spill_b
  wire :fls1_exu_fill_m
  wire :fls1_exu_normal_b
  wire :fls1_exu_cleanwin_b
  wire :fls1_lsu_trap_flush, width: 4
  wire :fls1_lsu_spec_enable, width: 4
  wire :fls1_lsu_block_store_b, width: 4
  wire :fls1_lsu_immu_enable, width: 4
  wire :fls1_asi_irl_cleared, width: 4
  wire :fls1_asi_halt, width: 4
  wire :fls1_asi_clear_spu_trap_req, width: 4
  wire :fls1_tel_tsacu_exc, width: 4
  wire :fls1_mmu_hw_tw_enable, width: 4
  wire :fls1_mmu_i_unauth_access, width: 4
  wire :fls1_mmu_i_tsb_miss, width: 4
  wire :fls1_mmu_d_tsb_miss, width: 4
  wire :fls1_mmu_i_tte_outofrange, width: 4
  wire :fls1_mmu_d_tte_outofrange, width: 4
  wire :fls1_mmu_i_eccerr, width: 4
  wire :fls1_mmu_d_eccerr, width: 4
  wire :fls1_mmu_thr0_err_type_b1
  wire :fls1_mmu_thr1_err_type_b1
  wire :fls1_mmu_thr2_err_type_b1
  wire :fls1_mmu_thr3_err_type_b1
  wire :fls1_pmu_tlu_trap_m, width: 4
  wire :fls1_pmu_tlu_debug_event, width: 4
  wire :fls1_pct_pc_oor_va_e
  wire :fls1_trl_tl_eq_0, width: 4
  wire :fls1_trl_pil_mask_15, width: 4
  wire :fls1_trl_iln_exc, width: 4
  wire :fls1_trl_hstick_match, width: 4
  wire :fls1_trl_unhalt_, width: 4
  wire :fls1_trl_tlz_exc, width: 4
  wire :fls1_trl_nns_exc, width: 4
  wire :fls1_trl_ssc_exc, width: 4
  wire :fls1_trl_invalidate_pc, width: 4
  wire :fls1_trl_invalidate_npc, width: 4
  wire :fls1_trl_pc_sel_trap_pc, width: 4
  wire :fls1_trl_fls_npc_en, width: 4
  wire :fls1_trl_trap_taken, width: 4
  wire :fls1_trl_core_running_status, width: 4
  wire :fls1_trl_check_rqr
  wire :fls1_tlu_ceter_de, width: 4
  wire :fls1_tlu_ceter_dhcce, width: 4
  wire :fls1_tsd_hpstate_ibe, width: 4
  wire :fls1_tsd_hpstate_hpriv, width: 4
  wire :fls1_tsd_hpstate_red, width: 4
  wire :fls1_tsd_pstate_tct, width: 4
  wire :fls1_tsd_pstate_priv, width: 4
  wire :fls1_tsd_pstate_ie, width: 4
  wire :fls1_tsd_pstate_am, width: 4
  wire :fls1_tsd_itlb_bypass, width: 4
  wire :fls1_asi_check_qr_exc, width: 4
  wire :fls1_dfd_fls_desr_f, width: 4
  wire :fls1_dfd_fls_desr_s, width: 4
  wire :fls1_ras_precise_error, width: 4
  wire :fls1_ras_disrupting_error, width: 4
  wire :fls1_ras_deferred_error, width: 4
  wire :fls1_tlu_dbg_instr_cmt_grp, width: 2
  wire :fls1_tlu_flush_ifu, width: 4
  wire :fls1_tlu_flush_exu_b
  wire :fls1_tlu_flush_pmu_b
  wire :fls1_tlu_flush_pmu_w
  wire :fls1_tlu_load_i_tag_access_p, width: 4
  wire :fls1_tlu_load_i_tag_access_n, width: 4
  wire :fls1_tlu_load_d_tag_access, width: 4
  wire :fls1_tlu_load_d_tag_access_r, width: 4
  wire :fls1_fls_tid_d, width: 2
  wire :fls1_fls_tid_dec_b, width: 4
  wire :fls1_fls_tid_dec_w, width: 4
  wire :fls1_fls_pc_sel_npc, width: 4
  wire :fls1_fls_pc_sel_npc_plus_4, width: 4
  wire :fls1_fls_npc_sel_npc_plus_4, width: 4
  wire :fls1_fls_npc_sel_npc_plus_8, width: 4
  wire :fls1_fls_npc_sel_target, width: 4
  wire :fls1_fls_pstate_am_d_
  wire :fls1_fls_pstate_am_b_
  wire :fls1_fls_pstate_am_w_
  wire :fls1_fls_wstate0, width: 3
  wire :fls1_fls_wstate1, width: 3
  wire :fls1_fls_wstate2, width: 3
  wire :fls1_fls_wstate3, width: 3
  wire :fls1_fls_tcc_number_0, width: 8
  wire :fls1_fls_tcc_number_1, width: 8
  wire :fls1_fls_tcc_number_2, width: 8
  wire :fls1_fls_tcc_number_3, width: 8
  wire :fls1_fls_tid_dec_w_in, width: 4
  wire :fls1_fls_por_request, width: 4
  wire :fls1_fls_xir_request, width: 4
  wire :fls1_fls_ivt_request, width: 4
  wire :fls1_fls_sir_request, width: 4
  wire :fls1_fls_itm_request, width: 4
  wire :fls1_fls_iln_request, width: 4
  wire :fls1_fls_hst_request, width: 4
  wire :fls1_fls_tlz_request, width: 4
  wire :fls1_fls_sma_request, width: 4
  wire :fls1_fls_cwq_request, width: 4
  wire :fls1_fls_ade_request, width: 4
  wire :fls1_fls_iae_request, width: 4
  wire :fls1_fls_ipe_request, width: 4
  wire :fls1_fls_ipv_request
  wire :fls1_fls_inp_request
  wire :fls1_fls_iar_request
  wire :fls1_fls_irr_request
  wire :fls1_fls_mar_request
  wire :fls1_fls_mrr_request
  wire :fls1_fls_pro_request
  wire :fls1_fls_ill_request
  wire :fls1_fls_don_request
  wire :fls1_fls_ret_request
  wire :fls1_fls_fpd_request
  wire :fls1_fls_snn_request
  wire :fls1_fls_sno_request
  wire :fls1_fls_fnn_request
  wire :fls1_fls_fno_request
  wire :fls1_fls_clw_request
  wire :fls1_fls_dtm_request, width: 4
  wire :fls1_fls_ldf_request
  wire :fls1_fls_stf_request
  wire :fls1_fls_dap_request
  wire :fls1_fls_vaw_request
  wire :fls1_fls_iaw_request
  wire :fls1_fls_paw_request
  wire :fls1_fls_maa_request
  wire :fls1_fls_fpe_request
  wire :fls1_fls_fei_request, width: 4
  wire :fls1_fls_fof_request, width: 4
  wire :fls1_fls_pra_request, width: 4
  wire :fls1_fls_dia_request
  wire :fls1_fls_ups_request, width: 4
  wire :fls1_fls_dpv_request
  wire :fls1_fls_dnc_request
  wire :fls1_fls_dnf_request
  wire :fls1_fls_dso_request
  wire :fls1_fls_tof_request
  wire :fls1_fls_dbz_request, width: 4
  wire :fls1_fls_tcc_request
  wire :fls1_fls_dae_request, width: 4
  wire :fls1_fls_lsr_request, width: 4
  wire :fls1_fls_irt_request
  wire :fls1_fls_drt_request
  wire :fls1_fls_pmu_request, width: 4
  wire :fls1_fls_mqr_request, width: 4
  wire :fls1_fls_dqr_request, width: 4
  wire :fls1_fls_rqr_request, width: 4
  wire :fls1_fls_idl_request, width: 4
  wire :fls1_fls_res_request, width: 4
  wire :fls1_fls_ssr_request, width: 4
  wire :fls1_fls_ssc_request, width: 4
  wire :fls1_fls_nns_request, width: 4
  wire :fls1_fls_ime_request, width: 4
  wire :fls1_fls_dme_request, width: 4
  wire :fls1_fls_eer_request, width: 4
  wire :fls1_fls_icp_request
  wire :fls1_fls_ftt_request, width: 4
  wire :fls1_fls_ibp_request
  wire :fls1_fls_tct_request
  wire :fls1_fls_ref_request
  wire :fls1_fls_ipe_dme_request
  wire :fls1_fls_pc_valid, width: 4
  wire :fls1_fls_load_dsfar, width: 4
  wire :fls1_fls_irf_cecc_b
  wire :fls1_fls_irf_uecc_b
  wire :fls1_fls_kill_irf_ecc_w
  wire :fls1_fls_cwp0, width: 3
  wire :fls1_fls_cwp1, width: 3
  wire :fls1_fls_cwp2, width: 3
  wire :fls1_fls_cwp3, width: 3
  wire :fls1_fls_core_running, width: 4
  wire :fls1_fls_pct_pc_en, width: 4
  wire :fls1_fls_pct_npc_en, width: 4
  wire :fls1_fls_trl_l1en, width: 4
  wire :fls1_fls_npc_if_cnt_eq_1_d, width: 3
  wire :fls1_fls_npc_if_cnt_eq_2_d, width: 3
  wire :fls1_fls_npc_if_cnt_eq_3_d, width: 3
  wire :fls1_fls_flush, width: 4
  wire :fls1_fls_disrupting_flush_w
  wire :fls1_fls_ss_update_pc_w
  wire :fls1_tlu_iht_request, width: 4
  wire :fls1_tlu_dht_request, width: 4
  wire :fls1_tlu_itlb_bypass_e
  wire :fls1_tlu_tag_access_tid_b, width: 2
  wire :fls1_tlu_retry_state, width: 4
  wire :fls1_tlu_halted, width: 4
  wire :pct0_dec_flush_b
  wire :pct0_dec_raw_pick_p, width: 4
  wire :pct0_exu_oor_va_m
  wire :pct0_asi_rd_pc, width: 4
  wire :pct0_asi_wr_iaw
  wire :pct0_asi_wr_data, width: 48
  wire :pct0_fls_pc_sel_npc, width: 4
  wire :pct0_fls_pc_sel_npc_plus_4, width: 4
  wire :pct0_fls_npc_sel_npc_plus_4, width: 4
  wire :pct0_fls_npc_sel_npc_plus_8, width: 4
  wire :pct0_fls_npc_sel_target, width: 4
  wire :pct0_fls_pstate_am_d_
  wire :pct0_fls_pstate_am_b_
  wire :pct0_fls_pstate_am_w_
  wire :pct0_fls_pct_pc_en, width: 4
  wire :pct0_fls_pct_npc_en, width: 4
  wire :pct0_trl_pc_sel_trap_pc, width: 4
  wire :pct0_trl_npc_sel_trap_npc, width: 4
  wire :pct0_trl_npc_sel_tnpc, width: 4
  wire :pct0_trl_pc_pstate_am_
  wire :pct0_trl_pc_sel_pc
  wire :pct0_trl_pc_sel_npc
  wire :pct0_trl_pc_sel_trap
  wire :pct0_trl_pc_sel_reset
  wire :pct0_trl_pc_done
  wire :pct0_trl_pc_retry
  wire :pct0_trl_pc_tte
  wire :pct0_trl_pct_trap_pc_en
  wire :pct0_trl_pct_tnpc_en
  wire :pct0_tsd_tpc_oor_va
  wire :pct0_tsd_tnpc_oor_va
  wire :pct0_tsd_tnpc_nonseq
  wire :pct0_tsd_pstate_am, width: 4
  wire :pct0_pct_asi_data, width: 47
  wire :pct0_pct_npc_0_w, width: 2
  wire :pct0_pct_npc_1_w, width: 2
  wire :pct0_pct_npc_2_w, width: 2
  wire :pct0_pct_npc_3_w, width: 2
  wire :pct0_pct_tsa_pc, width: 46
  wire :pct0_pct_tsa_pc_oor_va
  wire :pct0_pct_tsa_npc, width: 46
  wire :pct0_pct_tsa_npc_oor_va
  wire :pct0_pct_tsa_npc_nonseq
  wire :pct0_pct_npc_is_nonseq, width: 4
  wire :pct0_pct_pc_oor_va_e
  wire :pct0_pct_iaw_exc_e, width: 2
  wire :pct0_pct_shadow_pc_d, width: 46
  wire :pct0_pct_npc_w, width: 46
  wire :pct0_pct_target_b, width: 46
  wire :pct0_pct_trl_wr_data, width: 17
  wire :pct0_tsd_pc_w, width: 6
  wire :pct0_tlu_pc_d, width: 46
  wire :pct0_tlu_pc_w, width: 35
  wire :pct0_tlu_trap_pc, width: 48
  wire :pct1_dec_flush_b
  wire :pct1_dec_raw_pick_p, width: 4
  wire :pct1_exu_oor_va_m
  wire :pct1_asi_rd_pc, width: 4
  wire :pct1_asi_wr_iaw
  wire :pct1_asi_wr_data, width: 48
  wire :pct1_fls_pc_sel_npc, width: 4
  wire :pct1_fls_pc_sel_npc_plus_4, width: 4
  wire :pct1_fls_npc_sel_npc_plus_4, width: 4
  wire :pct1_fls_npc_sel_npc_plus_8, width: 4
  wire :pct1_fls_npc_sel_target, width: 4
  wire :pct1_fls_pstate_am_d_
  wire :pct1_fls_pstate_am_b_
  wire :pct1_fls_pstate_am_w_
  wire :pct1_fls_pct_pc_en, width: 4
  wire :pct1_fls_pct_npc_en, width: 4
  wire :pct1_trl_pc_sel_trap_pc, width: 4
  wire :pct1_trl_npc_sel_trap_npc, width: 4
  wire :pct1_trl_npc_sel_tnpc, width: 4
  wire :pct1_trl_pc_pstate_am_
  wire :pct1_trl_pc_sel_pc
  wire :pct1_trl_pc_sel_npc
  wire :pct1_trl_pc_sel_trap
  wire :pct1_trl_pc_sel_reset
  wire :pct1_trl_pc_done
  wire :pct1_trl_pc_retry
  wire :pct1_trl_pc_tte
  wire :pct1_trl_pct_trap_pc_en
  wire :pct1_trl_pct_tnpc_en
  wire :pct1_tsd_tpc_oor_va
  wire :pct1_tsd_tnpc_oor_va
  wire :pct1_tsd_tnpc_nonseq
  wire :pct1_tsd_pstate_am, width: 4
  wire :pct1_pct_asi_data, width: 47
  wire :pct1_pct_npc_0_w, width: 2
  wire :pct1_pct_npc_1_w, width: 2
  wire :pct1_pct_npc_2_w, width: 2
  wire :pct1_pct_npc_3_w, width: 2
  wire :pct1_pct_tsa_pc, width: 46
  wire :pct1_pct_tsa_pc_oor_va
  wire :pct1_pct_tsa_npc, width: 46
  wire :pct1_pct_tsa_npc_oor_va
  wire :pct1_pct_tsa_npc_nonseq
  wire :pct1_pct_npc_is_nonseq, width: 4
  wire :pct1_pct_pc_oor_va_e
  wire :pct1_pct_iaw_exc_e, width: 2
  wire :pct1_pct_shadow_pc_d, width: 46
  wire :pct1_pct_npc_w, width: 46
  wire :pct1_pct_target_b, width: 46
  wire :pct1_pct_trl_wr_data, width: 17
  wire :pct1_tsd_pc_w, width: 6
  wire :pct1_tlu_pc_d, width: 46
  wire :pct1_tlu_pc_w, width: 35
  wire :pct1_tlu_trap_pc, width: 48
  wire :npc_tlu_npc_w, width: 46
  wire :cxi_lsu_cpx_req, width: 4
  wire :cxi_lsu_cpx_err, width: 2
  wire :cxi_lsu_cpx_sre
  wire :cxi_lsu_cpx_err_thread_id, width: 3
  wire :cxi_lsu_cpx_thread_id, width: 3
  wire :cxi_lsu_cpx_type, width: 2
  wire :cxi_lsu_cpx_vector, width: 6
  wire :cxi_lsu_cpx_prefetch
  wire :cxi_cxi_xir, width: 8
  wire :cxi_cxi_ivt, width: 8
  wire :cxi_cxi_wr_int_dis, width: 8
  wire :cxi_cxi_int_dis_vec, width: 6
  wire :cxi_cxi_l2_soc_err_type, width: 2
  wire :cxi_cxi_l2_soc_tid, width: 3
  wire :cth_lsu_rngf_cdbus, width: 9
  wire :cth_cth_wr_data, width: 62
  wire :cth_cth_asi_data, width: 64
  wire :cth_cth_irl_cleared, width: 64
  wire :trl0_thread_group
  wire :trl0_ftu_ifu_quiesce, width: 4
  wire :trl0_pku_quiesce, width: 4
  wire :trl0_exu_tlu_window_block
  wire :trl0_lsu_stb_empty, width: 4
  wire :trl0_mmu_write_itlb, width: 4
  wire :trl0_mmu_reload_done, width: 4
  wire :trl0_mmu_i_unauth_access, width: 4
  wire :trl0_mmu_i_tsb_miss, width: 4
  wire :trl0_mmu_d_tsb_miss, width: 4
  wire :trl0_mmu_i_tte_outofrange, width: 4
  wire :trl0_mmu_d_tte_outofrange, width: 4
  wire :trl0_spu_tlu_ma_int_req, width: 3
  wire :trl0_fls_tid_dec_w_in, width: 4
  wire :trl0_fls_por_request, width: 4
  wire :trl0_fls_xir_request, width: 4
  wire :trl0_fls_ivt_request, width: 4
  wire :trl0_fls_sir_request, width: 4
  wire :trl0_fls_itm_request, width: 4
  wire :trl0_fls_iln_request, width: 4
  wire :trl0_fls_hst_request, width: 4
  wire :trl0_fls_tlz_request, width: 4
  wire :trl0_fls_sma_request, width: 4
  wire :trl0_fls_cwq_request, width: 4
  wire :trl0_fls_ade_request, width: 4
  wire :trl0_fls_iae_request, width: 4
  wire :trl0_fls_ipe_request, width: 4
  wire :trl0_fls_ipv_request
  wire :trl0_fls_inp_request
  wire :trl0_fls_iar_request
  wire :trl0_fls_irr_request
  wire :trl0_fls_mar_request
  wire :trl0_fls_mrr_request
  wire :trl0_fls_pro_request
  wire :trl0_fls_ill_request
  wire :trl0_fls_don_request
  wire :trl0_fls_ret_request
  wire :trl0_fls_fpd_request
  wire :trl0_fls_snn_request
  wire :trl0_fls_sno_request
  wire :trl0_fls_fnn_request
  wire :trl0_fls_fno_request
  wire :trl0_fls_clw_request
  wire :trl0_fls_dtm_request, width: 4
  wire :trl0_fls_ldf_request
  wire :trl0_fls_stf_request
  wire :trl0_fls_dap_request
  wire :trl0_fls_vaw_request
  wire :trl0_fls_iaw_request
  wire :trl0_fls_paw_request
  wire :trl0_fls_maa_request
  wire :trl0_fls_fpe_request
  wire :trl0_fls_fei_request, width: 4
  wire :trl0_fls_fof_request, width: 4
  wire :trl0_fls_pra_request, width: 4
  wire :trl0_fls_dia_request
  wire :trl0_fls_ups_request, width: 4
  wire :trl0_fls_dpv_request
  wire :trl0_fls_dnc_request
  wire :trl0_fls_dnf_request
  wire :trl0_fls_dso_request
  wire :trl0_fls_tof_request
  wire :trl0_fls_dbz_request, width: 4
  wire :trl0_fls_tcc_request
  wire :trl0_fls_dae_request, width: 4
  wire :trl0_fls_lsr_request, width: 4
  wire :trl0_fls_irt_request
  wire :trl0_fls_drt_request
  wire :trl0_fls_pmu_request, width: 4
  wire :trl0_fls_mqr_request, width: 4
  wire :trl0_fls_dqr_request, width: 4
  wire :trl0_fls_rqr_request, width: 4
  wire :trl0_fls_idl_request, width: 4
  wire :trl0_fls_res_request, width: 4
  wire :trl0_fls_ssr_request, width: 4
  wire :trl0_fls_ssc_request, width: 4
  wire :trl0_fls_nns_request, width: 4
  wire :trl0_fls_ime_request, width: 4
  wire :trl0_fls_dme_request, width: 4
  wire :trl0_fls_eer_request, width: 4
  wire :trl0_fls_icp_request
  wire :trl0_fls_ftt_request, width: 4
  wire :trl0_fls_ibp_request
  wire :trl0_fls_tct_request
  wire :trl0_fls_ref_request
  wire :trl0_fls_pc_valid, width: 4
  wire :trl0_pmu_tlu_trap_m, width: 4
  wire :trl0_fls_trl_l1en, width: 4
  wire :trl0_fls_core_running, width: 4
  wire :trl0_tlu_flush_ifu, width: 4
  wire :trl0_pct_npc_is_nonseq, width: 4
  wire :trl0_trlx_itw_wait
  wire :trl0_tsa_tnpc_nonseq
  wire :trl0_tel_tsacu_exc, width: 4
  wire :trl0_tlu_ceter_de, width: 4
  wire :trl0_tlu_ceter_pscce, width: 4
  wire :trl0_tsd_hpstate_red, width: 4
  wire :trl0_tsd_hpstate_hpriv, width: 4
  wire :trl0_tsd_hpstate_tlz, width: 4
  wire :trl0_tsd_pstate_ie, width: 4
  wire :trl0_tsd_pstate_am, width: 4
  wire :trl0_tsd_htstate_hpriv
  wire :trl0_asi_rd_tl, width: 4
  wire :trl0_asi_wr_tl, width: 4
  wire :trl0_asi_rd_pil, width: 4
  wire :trl0_asi_wr_pil, width: 4
  wire :trl0_asi_rd_gl, width: 4
  wire :trl0_asi_wr_gl, width: 4
  wire :trl0_asi_wr_set_softint, width: 4
  wire :trl0_asi_wr_clear_softint, width: 4
  wire :trl0_asi_rd_softint, width: 4
  wire :trl0_asi_wr_softint, width: 4
  wire :trl0_asi_rd_hintp, width: 4
  wire :trl0_asi_wr_hintp, width: 4
  wire :trl0_asi_preempt_trap
  wire :trl0_asi_preempt_done_retry
  wire :trl0_asi_rmw_tsa
  wire :trl0_asi_wr_asireg, width: 4
  wire :trl0_asi_trl_pstate_en
  wire :trl0_asi_mbist_tsa_rd_en
  wire :trl0_asi_mbist_tsa_wr_en
  wire :trl0_spc_core_running_status, width: 4
  wire :trl0_trl_core_running_status, width: 4
  wire :trl0_trl_pil_mask_15, width: 4
  wire :trl0_trl_iln_exc, width: 4
  wire :trl0_trl_hstick_match, width: 4
  wire :trl0_trl_unhalt_, width: 4
  wire :trl0_trl_tlz_exc, width: 4
  wire :trl0_trl_nns_exc, width: 4
  wire :trl0_trl_ssc_exc, width: 4
  wire :trl0_trl_pc_sel_trap_pc, width: 4
  wire :trl0_trl_npc_sel_trap_npc, width: 4
  wire :trl0_trl_npc_sel_tnpc, width: 4
  wire :trl0_trl_invalidate_pc, width: 4
  wire :trl0_trl_invalidate_npc, width: 4
  wire :trl0_trl_trap_type, width: 9
  wire :trl0_trl_tsa_trap_type, width: 9
  wire :trl0_trl_asireg_sel, width: 5
  wire :trl0_trl_thread_sel, width: 4
  wire :trl0_trl_tba_sel, width: 3
  wire :trl0_trl_pstate_thread_sel, width: 5
  wire :trl0_trl_don_ret_pstate_sel, width: 4
  wire :trl0_trl_pc_thread_sel, width: 4
  wire :trl0_trl_pc_pstate_am_
  wire :trl0_trl_pc_sel_pc
  wire :trl0_trl_pc_sel_npc
  wire :trl0_trl_pc_sel_trap
  wire :trl0_trl_pc_sel_reset
  wire :trl0_trl_pc_done
  wire :trl0_trl_pc_retry
  wire :trl0_trl_pc_tte
  wire :trl0_trl_pct_trap_pc_en
  wire :trl0_trl_pct_tnpc_en
  wire :trl0_trl_stay_in_priv
  wire :trl0_trl_reset_trap
  wire :trl0_trl_other_trap
  wire :trl0_trl_tl_gt_0
  wire :trl0_trl_tl_eq_0, width: 4
  wire :trl0_trl_tsa_wr_en
  wire :trl0_trl_tsa_rd_en
  wire :trl0_trl_tsa_wr_addr, width: 5
  wire :trl0_trl_tsa_rd_addr, width: 5
  wire :trl0_trl_tsa_gl, width: 2
  wire :trl0_trl_asi_data, width: 17
  wire :trl0_trl_ss_complete, width: 4
  wire :trl0_trl_shscanid, width: 2
  wire :trl0_trl_shadow_tl, width: 3
  wire :trl0_trl_tl_for_tt, width: 3
  wire :trl0_trl_fls_npc_en, width: 4
  wire :trl0_trl_tel_en
  wire :trl0_trl_trap_taken, width: 4
  wire :trl0_trl_gl0, width: 2
  wire :trl0_trl_gl1, width: 2
  wire :trl0_trl_gl2, width: 2
  wire :trl0_trl_gl3, width: 2
  wire :trl0_trl_tsacu_en_in, width: 4
  wire :trl0_tlu_tsa_index, width: 3
  wire :trl0_tlu_tccd, width: 4
  wire :trl0_tlu_tcud, width: 4
  wire :trl0_tlu_tca_index, width: 2
  wire :trl0_tlu_window_block
  wire :trl0_tlu_retry
  wire :trl0_tlu_ifu_invalidate
  wire :trl0_tlu_trap_tid, width: 2
  wire :trl0_tlu_itlb_reload
  wire :trl0_tlu_ccr_cwp_tid, width: 2
  wire :trl0_tlu_asi_tid, width: 2
  wire :trl0_tlu_gl0, width: 2
  wire :trl0_tlu_gl1, width: 2
  wire :trl0_tlu_gl2, width: 2
  wire :trl0_tlu_gl3, width: 2
  wire :trl0_tlu_tl_gt_0, width: 4
  wire :trl0_tlu_mmu_tl_gt_0, width: 4
  wire :trl0_tlu_release_tte, width: 4
  wire :trl0_tlu_lsu_clear_ctl_reg_, width: 4
  wire :trl0_tlu_pmu_trap_taken, width: 4
  wire :trl0_tlu_pmu_trap_mask_e
  wire :trl1_thread_group
  wire :trl1_ftu_ifu_quiesce, width: 4
  wire :trl1_pku_quiesce, width: 4
  wire :trl1_exu_tlu_window_block
  wire :trl1_lsu_stb_empty, width: 4
  wire :trl1_mmu_write_itlb, width: 4
  wire :trl1_mmu_reload_done, width: 4
  wire :trl1_mmu_i_unauth_access, width: 4
  wire :trl1_mmu_i_tsb_miss, width: 4
  wire :trl1_mmu_d_tsb_miss, width: 4
  wire :trl1_mmu_i_tte_outofrange, width: 4
  wire :trl1_mmu_d_tte_outofrange, width: 4
  wire :trl1_spu_tlu_ma_int_req, width: 3
  wire :trl1_fls_tid_dec_w_in, width: 4
  wire :trl1_fls_por_request, width: 4
  wire :trl1_fls_xir_request, width: 4
  wire :trl1_fls_ivt_request, width: 4
  wire :trl1_fls_sir_request, width: 4
  wire :trl1_fls_itm_request, width: 4
  wire :trl1_fls_iln_request, width: 4
  wire :trl1_fls_hst_request, width: 4
  wire :trl1_fls_tlz_request, width: 4
  wire :trl1_fls_sma_request, width: 4
  wire :trl1_fls_cwq_request, width: 4
  wire :trl1_fls_ade_request, width: 4
  wire :trl1_fls_iae_request, width: 4
  wire :trl1_fls_ipe_request, width: 4
  wire :trl1_fls_ipv_request
  wire :trl1_fls_inp_request
  wire :trl1_fls_iar_request
  wire :trl1_fls_irr_request
  wire :trl1_fls_mar_request
  wire :trl1_fls_mrr_request
  wire :trl1_fls_pro_request
  wire :trl1_fls_ill_request
  wire :trl1_fls_don_request
  wire :trl1_fls_ret_request
  wire :trl1_fls_fpd_request
  wire :trl1_fls_snn_request
  wire :trl1_fls_sno_request
  wire :trl1_fls_fnn_request
  wire :trl1_fls_fno_request
  wire :trl1_fls_clw_request
  wire :trl1_fls_dtm_request, width: 4
  wire :trl1_fls_ldf_request
  wire :trl1_fls_stf_request
  wire :trl1_fls_dap_request
  wire :trl1_fls_vaw_request
  wire :trl1_fls_iaw_request
  wire :trl1_fls_paw_request
  wire :trl1_fls_maa_request
  wire :trl1_fls_fpe_request
  wire :trl1_fls_fei_request, width: 4
  wire :trl1_fls_fof_request, width: 4
  wire :trl1_fls_pra_request, width: 4
  wire :trl1_fls_dia_request
  wire :trl1_fls_ups_request, width: 4
  wire :trl1_fls_dpv_request
  wire :trl1_fls_dnc_request
  wire :trl1_fls_dnf_request
  wire :trl1_fls_dso_request
  wire :trl1_fls_tof_request
  wire :trl1_fls_dbz_request, width: 4
  wire :trl1_fls_tcc_request
  wire :trl1_fls_dae_request, width: 4
  wire :trl1_fls_lsr_request, width: 4
  wire :trl1_fls_irt_request
  wire :trl1_fls_drt_request
  wire :trl1_fls_pmu_request, width: 4
  wire :trl1_fls_mqr_request, width: 4
  wire :trl1_fls_dqr_request, width: 4
  wire :trl1_fls_rqr_request, width: 4
  wire :trl1_fls_idl_request, width: 4
  wire :trl1_fls_res_request, width: 4
  wire :trl1_fls_ssr_request, width: 4
  wire :trl1_fls_ssc_request, width: 4
  wire :trl1_fls_nns_request, width: 4
  wire :trl1_fls_ime_request, width: 4
  wire :trl1_fls_dme_request, width: 4
  wire :trl1_fls_eer_request, width: 4
  wire :trl1_fls_icp_request
  wire :trl1_fls_ftt_request, width: 4
  wire :trl1_fls_ibp_request
  wire :trl1_fls_tct_request
  wire :trl1_fls_ref_request
  wire :trl1_fls_pc_valid, width: 4
  wire :trl1_pmu_tlu_trap_m, width: 4
  wire :trl1_fls_trl_l1en, width: 4
  wire :trl1_fls_core_running, width: 4
  wire :trl1_tlu_flush_ifu, width: 4
  wire :trl1_pct_npc_is_nonseq, width: 4
  wire :trl1_tsa_tnpc_nonseq
  wire :trl1_tel_tsacu_exc, width: 4
  wire :trl1_tlu_ceter_de, width: 4
  wire :trl1_tlu_ceter_pscce, width: 4
  wire :trl1_tsd_hpstate_red, width: 4
  wire :trl1_tsd_hpstate_hpriv, width: 4
  wire :trl1_tsd_hpstate_tlz, width: 4
  wire :trl1_tsd_pstate_ie, width: 4
  wire :trl1_tsd_pstate_am, width: 4
  wire :trl1_tsd_htstate_hpriv
  wire :trl1_asi_rd_tl, width: 4
  wire :trl1_asi_wr_tl, width: 4
  wire :trl1_asi_rd_pil, width: 4
  wire :trl1_asi_wr_pil, width: 4
  wire :trl1_asi_rd_gl, width: 4
  wire :trl1_asi_wr_gl, width: 4
  wire :trl1_asi_wr_set_softint, width: 4
  wire :trl1_asi_wr_clear_softint, width: 4
  wire :trl1_asi_rd_softint, width: 4
  wire :trl1_asi_wr_softint, width: 4
  wire :trl1_asi_rd_hintp, width: 4
  wire :trl1_asi_wr_hintp, width: 4
  wire :trl1_asi_preempt_trap
  wire :trl1_asi_preempt_done_retry
  wire :trl1_asi_rmw_tsa
  wire :trl1_asi_wr_asireg, width: 4
  wire :trl1_asi_trl_pstate_en
  wire :trl1_asi_mbist_tsa_rd_en
  wire :trl1_asi_mbist_tsa_wr_en
  wire :trl1_spc_core_running_status, width: 4
  wire :trl1_trl_core_running_status, width: 4
  wire :trl1_trl_pil_mask_15, width: 4
  wire :trl1_trl_iln_exc, width: 4
  wire :trl1_trl_hstick_match, width: 4
  wire :trl1_trl_unhalt_, width: 4
  wire :trl1_trl_tlz_exc, width: 4
  wire :trl1_trl_nns_exc, width: 4
  wire :trl1_trl_ssc_exc, width: 4
  wire :trl1_trl_pc_sel_trap_pc, width: 4
  wire :trl1_trl_npc_sel_trap_npc, width: 4
  wire :trl1_trl_npc_sel_tnpc, width: 4
  wire :trl1_trl_invalidate_pc, width: 4
  wire :trl1_trl_invalidate_npc, width: 4
  wire :trl1_trl_trap_type, width: 9
  wire :trl1_trl_tsa_trap_type, width: 9
  wire :trl1_trl_asireg_sel, width: 5
  wire :trl1_trl_thread_sel, width: 4
  wire :trl1_trl_tba_sel, width: 3
  wire :trl1_trl_pstate_thread_sel, width: 5
  wire :trl1_trl_don_ret_pstate_sel, width: 4
  wire :trl1_trl_pc_thread_sel, width: 4
  wire :trl1_trl_pc_pstate_am_
  wire :trl1_trl_pc_sel_pc
  wire :trl1_trl_pc_sel_npc
  wire :trl1_trl_pc_sel_trap
  wire :trl1_trl_pc_sel_reset
  wire :trl1_trl_pc_done
  wire :trl1_trl_pc_retry
  wire :trl1_trl_pc_tte
  wire :trl1_trl_pct_trap_pc_en
  wire :trl1_trl_pct_tnpc_en
  wire :trl1_trl_stay_in_priv
  wire :trl1_trl_reset_trap
  wire :trl1_trl_other_trap
  wire :trl1_trl_tl_gt_0
  wire :trl1_trl_tl_eq_0, width: 4
  wire :trl1_trl_tsa_wr_en
  wire :trl1_trl_tsa_rd_en
  wire :trl1_trl_tsa_wr_addr, width: 5
  wire :trl1_trl_tsa_rd_addr, width: 5
  wire :trl1_trl_tsa_gl, width: 2
  wire :trl1_trl_asi_data, width: 17
  wire :trl1_trl_ss_complete, width: 4
  wire :trl1_trl_shscanid, width: 2
  wire :trl1_trl_shadow_tl, width: 3
  wire :trl1_trl_tl_for_tt, width: 3
  wire :trl1_trl_fls_npc_en, width: 4
  wire :trl1_trl_tel_en
  wire :trl1_trl_trap_taken, width: 4
  wire :trl1_trl_gl0, width: 2
  wire :trl1_trl_gl1, width: 2
  wire :trl1_trl_gl2, width: 2
  wire :trl1_trl_gl3, width: 2
  wire :trl1_trl_tsacu_en_in, width: 4
  wire :trl1_tlu_tsa_index, width: 3
  wire :trl1_tlu_tccd, width: 4
  wire :trl1_tlu_tcud, width: 4
  wire :trl1_tlu_tca_index, width: 2
  wire :trl1_tlu_window_block
  wire :trl1_tlu_retry
  wire :trl1_tlu_ifu_invalidate
  wire :trl1_tlu_trap_tid, width: 2
  wire :trl1_tlu_itlb_reload
  wire :trl1_tlu_ccr_cwp_tid, width: 2
  wire :trl1_tlu_asi_tid, width: 2
  wire :trl1_tlu_gl0, width: 2
  wire :trl1_tlu_gl1, width: 2
  wire :trl1_tlu_gl2, width: 2
  wire :trl1_tlu_gl3, width: 2
  wire :trl1_tlu_tl_gt_0, width: 4
  wire :trl1_tlu_mmu_tl_gt_0, width: 4
  wire :trl1_tlu_release_tte, width: 4
  wire :trl1_tlu_lsu_clear_ctl_reg_, width: 4
  wire :trl1_tlu_pmu_trap_taken, width: 4
  wire :trl1_tlu_pmu_trap_mask_e
  wire :teg01_data_in, width: 68
  wire :teg01_ecc_out, width: 8
  wire :teg00_data_in, width: 68
  wire :teg00_ecc_out, width: 8
  wire :tem01_ecc_in, width: 8
  wire :tem01_ecc_out, width: 8
  wire :tem00_ecc_in, width: 8
  wire :tem00_ecc_out, width: 8
  wire :tel0_trl_tel_en
  wire :tel0_asi_mbist_tel_en
  wire :tel0_trl_tsacu_en_in, width: 4
  wire :tel0_tel_syndrome, width: 16
  wire :tel0_tel_ecc, width: 16
  wire :tel0_tel_crit_ecc, width: 16
  wire :tel0_tel_tsacu_exc, width: 4
  wire :tel0_tel_tsac_exc, width: 4
  wire :tel0_tel_tsau_exc, width: 4
  wire :ted01_data_in, width: 68
  wire :ted01_ecc_in, width: 8
  wire :ted01_syndrome, width: 8
  wire :ted00_data_in, width: 68
  wire :ted00_ecc_in, width: 8
  wire :ted00_syndrome, width: 8
  wire :tsb0_wr_en_in
  wire :tsb0_ecc_error
  wire :tsb0_tsb_out, width: 136
  wire :tsb0_wr_en_out
  wire :tsa0_wr_en
  wire :tsa0_rd_en
  wire :tsa0_din, width: 152
  wire :tsa0_dout, width: 152
  wire :teg11_data_in, width: 68
  wire :teg11_ecc_out, width: 8
  wire :teg10_data_in, width: 68
  wire :teg10_ecc_out, width: 8
  wire :tem11_ecc_in, width: 8
  wire :tem11_ecc_out, width: 8
  wire :tem10_ecc_in, width: 8
  wire :tem10_ecc_out, width: 8
  wire :tel1_trl_tel_en
  wire :tel1_asi_mbist_tel_en
  wire :tel1_trl_tsacu_en_in, width: 4
  wire :tel1_tel_syndrome, width: 16
  wire :tel1_tel_ecc, width: 16
  wire :tel1_tel_crit_ecc, width: 16
  wire :tel1_tel_tsacu_exc, width: 4
  wire :tel1_tel_tsac_exc, width: 4
  wire :tel1_tel_tsau_exc, width: 4
  wire :ted11_data_in, width: 68
  wire :ted11_ecc_in, width: 8
  wire :ted11_syndrome, width: 8
  wire :ted10_data_in, width: 68
  wire :ted10_ecc_in, width: 8
  wire :ted10_syndrome, width: 8
  wire :tsb1_wr_en_in
  wire :tsb1_ecc_error
  wire :tsb1_tsb_out, width: 136
  wire :tsb1_wr_en_out
  wire :tsa1_wr_en
  wire :tsa1_rd_en
  wire :tsa1_din, width: 152
  wire :tsa1_dout, width: 152
  wire :tsd0_pct_tsa_pc_oor_va
  wire :tsd0_pct_tsa_npc_oor_va
  wire :tsd0_pct_tsa_npc_nonseq
  wire :tsd0_trl_reset_trap
  wire :tsd0_trl_stay_in_priv
  wire :tsd0_trl_other_trap
  wire :tsd0_trl_tl_gt_0
  wire :tsd0_tsa_tpc_oor_va
  wire :tsd0_tsa_tnpc_oor_va
  wire :tsd0_tsa_tnpc_nonseq
  wire :tsd0_asi_wr_mondo_head
  wire :tsd0_asi_wr_mondo_tail
  wire :tsd0_asi_wr_device_head
  wire :tsd0_asi_wr_device_tail
  wire :tsd0_asi_wr_res_err_head
  wire :tsd0_asi_wr_res_err_tail
  wire :tsd0_asi_wr_nonres_err_head
  wire :tsd0_asi_wr_nonres_err_tail
  wire :tsd0_asi_rd_iqr_reg
  wire :tsd0_asi_rd_tpc
  wire :tsd0_asi_wr_tpc
  wire :tsd0_asi_rd_tnpc
  wire :tsd0_asi_wr_tnpc
  wire :tsd0_asi_rd_tstate
  wire :tsd0_asi_wr_tstate
  wire :tsd0_asi_rd_tt
  wire :tsd0_asi_wr_tt
  wire :tsd0_asi_rd_htstate
  wire :tsd0_asi_wr_htstate
  wire :tsd0_asi_wr_tba, width: 4
  wire :tsd0_asi_wr_pstate, width: 4
  wire :tsd0_asi_wr_hpstate, width: 4
  wire :tsd0_asi_wr_htba, width: 4
  wire :tsd0_asi_rd_asireg, width: 4
  wire :tsd0_asi_wr_asireg, width: 4
  wire :tsd0_asi_rd_tba_htba
  wire :tsd0_asi_rd_pstate_hpstate
  wire :tsd0_asi_wr_data_47_14, width: 34
  wire :tsd0_asi_wr_data_07_00, width: 8
  wire :tsd0_tsd_tba, width: 34
  wire :tsd0_tsd_wr_tpc, width: 46
  wire :tsd0_tsd_wr_tpc_oor_va
  wire :tsd0_tsd_wr_tnpc, width: 46
  wire :tsd0_tsd_wr_tnpc_oor_va
  wire :tsd0_tsd_wr_tnpc_nonseq
  wire :tsd0_tsd_wr_gl, width: 2
  wire :tsd0_tsd_wr_data, width: 30
  wire :tsd0_tsd_wr_trap_type, width: 9
  wire :tsd0_tsd_tpc, width: 46
  wire :tsd0_tsd_tpc_oor_va
  wire :tsd0_tsd_tnpc, width: 46
  wire :tsd0_tsd_tnpc_oor_va
  wire :tsd0_tsd_tnpc_nonseq
  wire :tsd0_tsd_asi_data_, width: 46
  wire :tsd0_tsd_asi_data, width: 2
  wire :tsd0_tsd_ted_mra_rd_data, width: 136
  wire :tsd0_tsd_hpstate_ibe, width: 4
  wire :tsd0_tsd_hpstate_red, width: 4
  wire :tsd0_tsd_hpstate_hpriv, width: 4
  wire :tsd0_tsd_hpstate_tlz, width: 4
  wire :tsd0_tsd_pstate_tct, width: 4
  wire :tsd0_tsd_pstate_priv, width: 4
  wire :tsd0_tsd_pstate_ie, width: 4
  wire :tsd0_tsd_pstate_am, width: 4
  wire :tsd0_tsd_htstate_hpriv
  wire :tsd0_tsd_shadow_pstate, width: 11
  wire :tsd0_tsd_shadow_tpc, width: 46
  wire :tsd0_tsd_shadow_tt, width: 9
  wire :tsd0_tsd_mbist_data, width: 32
  wire :tsd0_tsd_itlb_bypass, width: 4
  wire :tsd0_tlu_itlb_bypass, width: 4
  wire :tsd0_tlu_lsu_hpstate_hpriv, width: 4
  wire :tsd0_tlu_lsu_pstate_priv, width: 4
  wire :tsd0_tlu_ifu_hpstate_hpriv, width: 4
  wire :tsd0_tlu_ifu_pstate_priv, width: 4
  wire :tsd0_tlu_pmu_hpstate_hpriv, width: 4
  wire :tsd0_tlu_pmu_pstate_priv, width: 4
  wire :tsd0_tlu_dec_hpstate_hpriv, width: 4
  wire :tsd0_tlu_dec_pstate_priv, width: 4
  wire :tsd0_tlu_dec_pstate_pef, width: 4
  wire :tsd0_tlu_pstate_cle, width: 4
  wire :tsd0_tlu_pstate_am, width: 4
  wire :tsd0_tlu_ccr, width: 8
  wire :tsd0_tlu_asi, width: 8
  wire :tsd0_tlu_cwp, width: 3
  wire :tsd1_pct_tsa_pc_oor_va
  wire :tsd1_pct_tsa_npc_oor_va
  wire :tsd1_pct_tsa_npc_nonseq
  wire :tsd1_trl_reset_trap
  wire :tsd1_trl_stay_in_priv
  wire :tsd1_trl_other_trap
  wire :tsd1_trl_tl_gt_0
  wire :tsd1_tsa_tpc_oor_va
  wire :tsd1_tsa_tnpc_oor_va
  wire :tsd1_tsa_tnpc_nonseq
  wire :tsd1_asi_wr_mondo_head
  wire :tsd1_asi_wr_mondo_tail
  wire :tsd1_asi_wr_device_head
  wire :tsd1_asi_wr_device_tail
  wire :tsd1_asi_wr_res_err_head
  wire :tsd1_asi_wr_res_err_tail
  wire :tsd1_asi_wr_nonres_err_head
  wire :tsd1_asi_wr_nonres_err_tail
  wire :tsd1_asi_rd_iqr_reg
  wire :tsd1_asi_rd_tpc
  wire :tsd1_asi_wr_tpc
  wire :tsd1_asi_rd_tnpc
  wire :tsd1_asi_wr_tnpc
  wire :tsd1_asi_rd_tstate
  wire :tsd1_asi_wr_tstate
  wire :tsd1_asi_rd_tt
  wire :tsd1_asi_wr_tt
  wire :tsd1_asi_rd_htstate
  wire :tsd1_asi_wr_htstate
  wire :tsd1_asi_wr_tba, width: 4
  wire :tsd1_asi_wr_pstate, width: 4
  wire :tsd1_asi_wr_hpstate, width: 4
  wire :tsd1_asi_wr_htba, width: 4
  wire :tsd1_asi_rd_asireg, width: 4
  wire :tsd1_asi_wr_asireg, width: 4
  wire :tsd1_asi_rd_tba_htba
  wire :tsd1_asi_rd_pstate_hpstate
  wire :tsd1_asi_wr_data_47_14, width: 34
  wire :tsd1_asi_wr_data_07_00, width: 8
  wire :tsd1_tsd_tba, width: 34
  wire :tsd1_tsd_wr_tpc, width: 46
  wire :tsd1_tsd_wr_tpc_oor_va
  wire :tsd1_tsd_wr_tnpc, width: 46
  wire :tsd1_tsd_wr_tnpc_oor_va
  wire :tsd1_tsd_wr_tnpc_nonseq
  wire :tsd1_tsd_wr_gl, width: 2
  wire :tsd1_tsd_wr_data, width: 30
  wire :tsd1_tsd_wr_trap_type, width: 9
  wire :tsd1_tsd_tpc, width: 46
  wire :tsd1_tsd_tpc_oor_va
  wire :tsd1_tsd_tnpc, width: 46
  wire :tsd1_tsd_tnpc_oor_va
  wire :tsd1_tsd_tnpc_nonseq
  wire :tsd1_tsd_asi_data_, width: 46
  wire :tsd1_tsd_asi_data, width: 2
  wire :tsd1_tsd_ted_mra_rd_data, width: 136
  wire :tsd1_tsd_hpstate_ibe, width: 4
  wire :tsd1_tsd_hpstate_red, width: 4
  wire :tsd1_tsd_hpstate_hpriv, width: 4
  wire :tsd1_tsd_hpstate_tlz, width: 4
  wire :tsd1_tsd_pstate_tct, width: 4
  wire :tsd1_tsd_pstate_priv, width: 4
  wire :tsd1_tsd_pstate_ie, width: 4
  wire :tsd1_tsd_pstate_am, width: 4
  wire :tsd1_tsd_htstate_hpriv
  wire :tsd1_tsd_shadow_pstate, width: 11
  wire :tsd1_tsd_shadow_tpc, width: 46
  wire :tsd1_tsd_shadow_tt, width: 9
  wire :tsd1_tsd_mbist_data, width: 32
  wire :tsd1_tsd_itlb_bypass, width: 4
  wire :tsd1_tlu_itlb_bypass, width: 4
  wire :tsd1_tlu_lsu_hpstate_hpriv, width: 4
  wire :tsd1_tlu_lsu_pstate_priv, width: 4
  wire :tsd1_tlu_ifu_hpstate_hpriv, width: 4
  wire :tsd1_tlu_ifu_pstate_priv, width: 4
  wire :tsd1_tlu_pmu_hpstate_hpriv, width: 4
  wire :tsd1_tlu_pmu_pstate_priv, width: 4
  wire :tsd1_tlu_dec_hpstate_hpriv, width: 4
  wire :tsd1_tlu_dec_pstate_priv, width: 4
  wire :tsd1_tlu_dec_pstate_pef, width: 4
  wire :tsd1_tlu_pstate_cle, width: 4
  wire :tsd1_tlu_pstate_am, width: 4
  wire :tsd1_tlu_ccr, width: 8
  wire :tsd1_tlu_asi, width: 8
  wire :tsd1_tlu_cwp, width: 3
  wire :asi_error_inject_enable
  wire :asi_error_inject_tccu
  wire :asi_error_inject_tsau
  wire :asi_error_inject_mask, width: 8
  wire :asi_hver_mask_major_rev, width: 4
  wire :asi_asi_error_mask, width: 8
  wire :asi_asi_tsa_rd_addr, width: 5
  wire :asi_asi_tsa_tid, width: 2
  wire :asi_asi_rd_asireg, width: 8
  wire :asi_asi_wr_asireg, width: 8
  wire :asi_asi_rd_pc, width: 8
  wire :asi_asi_wr_set_softint, width: 8
  wire :asi_asi_wr_clear_softint, width: 8
  wire :asi_asi_rd_softint, width: 8
  wire :asi_asi_wr_softint, width: 8
  wire :asi_asi_tca_addr, width: 5
  wire :asi_asi_wr_mondo_head, width: 2
  wire :asi_asi_wr_mondo_tail, width: 2
  wire :asi_asi_wr_device_head, width: 2
  wire :asi_asi_wr_device_tail, width: 2
  wire :asi_asi_wr_res_err_head, width: 2
  wire :asi_asi_wr_res_err_tail, width: 2
  wire :asi_asi_wr_nonres_err_head, width: 2
  wire :asi_asi_wr_nonres_err_tail, width: 2
  wire :asi_asi_rd_iqr_reg, width: 2
  wire :asi_asi_rd_iqr, width: 3
  wire :asi_asi_rd_tpc, width: 2
  wire :asi_asi_wr_tpc, width: 2
  wire :asi_asi_rd_tnpc, width: 2
  wire :asi_asi_wr_tnpc, width: 2
  wire :asi_asi_rd_tstate, width: 2
  wire :asi_asi_wr_tstate, width: 2
  wire :asi_asi_rd_tt, width: 2
  wire :asi_asi_wr_tt, width: 2
  wire :asi_asi_wr_tba, width: 8
  wire :asi_asi_wr_pstate, width: 8
  wire :asi_asi_rd_tl, width: 8
  wire :asi_asi_wr_tl, width: 8
  wire :asi_asi_rd_pil, width: 8
  wire :asi_asi_wr_pil, width: 8
  wire :asi_asi_rd_gl, width: 8
  wire :asi_asi_wr_gl, width: 8
  wire :asi_asi_wr_hpstate, width: 8
  wire :asi_asi_rd_htstate, width: 2
  wire :asi_asi_wr_htstate, width: 2
  wire :asi_asi_rd_hintp, width: 8
  wire :asi_asi_wr_hintp, width: 8
  wire :asi_asi_wr_htba, width: 8
  wire :asi_asi_rd_h_pstate_tba, width: 3
  wire :asi_asi_rd_tba_htba, width: 2
  wire :asi_asi_rd_pstate_hpstate, width: 2
  wire :asi_asi_preempt_trap, width: 2
  wire :asi_asi_preempt_done_retry, width: 2
  wire :asi_asi_rmw_tsa, width: 2
  wire :asi_asi_wr_int_rec, width: 8
  wire :asi_asi_rd_inc_vec_2, width: 8
  wire :asi_asi_int_rec_mux_sel_in, width: 3
  wire :asi_asi_check_qr_exc, width: 8
  wire :asi_asi_wr_data_0, width: 64
  wire :asi_asi_wr_data_1, width: 63
  wire :asi_asi_tsd0_wr_data_10_08, width: 3
  wire :asi_asi_tsd0_wr_data_05_00, width: 6
  wire :asi_asi_tsd1_wr_data_10_08, width: 3
  wire :asi_asi_tsd1_wr_data_05_00, width: 6
  wire :asi_asi_tsa_wr_data, width: 48
  wire :asi_asi_ceter_tid, width: 3
  wire :asi_asi_rd_tid, width: 3
  wire :asi_asi_wr_isfsr, width: 8
  wire :asi_asi_wr_dsfsr, width: 8
  wire :asi_asi_wr_dsfar, width: 8
  wire :asi_asi_wr_iaw, width: 2
  wire :asi_asi_decr, width: 18
  wire :asi_asi_ecc_tid, width: 3
  wire :asi_asi_tsacu, width: 2
  wire :asi_asi_tsacu_tid, width: 3
  wire :asi_asi_irl_cleared, width: 8
  wire :asi_asi_trl_pstate_en, width: 2
  wire :asi_asi_mbist_ecc_in, width: 8
  wire :asi_asi_mbist_tsa_ecc_in, width: 8
  wire :asi_asi_mbist_cmpsel, width: 4
  wire :asi_asi_mbd_compare_data, width: 8
  wire :asi_asi_mbist_addr, width: 5
  wire :asi_asi_mbist_tsa_rd_en, width: 2
  wire :asi_asi_mbist_tsa_wr_en, width: 2
  wire :asi_asi_mbist_tel_en, width: 2
  wire :asi_asi_immu_enable, width: 8
  wire :asi_asi_spec_enable, width: 8
  wire :asi_asi_halt, width: 8
  wire :asi_asi_clear_spu_trap_req, width: 8
  wire :asi_tlu_spec_enable, width: 8
  wire :asi_tlu_tca_tid, width: 3
  wire :asi_tlu_tca_index, width: 2
  wire :asi_tlu_rngf_cdbus, width: 65
  wire :tic_asi_mbist_cmpsel, width: 2
  wire :tic_tic_cmpr_addr, width: 5
  wire :tic_tic_asi_data, width: 64
  wire :tic_tic_cmpr_data, width: 64
  wire :tic_tic_addr, width: 5
  wire :tic_tic_mbist_data, width: 32
  wire :tic_tic_exu_address0_m, width: 46
  wire :tic_tic_exu_address1_m, width: 46
  wire :tic_tic_exu_address0_b, width: 2
  wire :tic_tic_exu_address1_b, width: 2
  wire :tca_din, width: 72
  wire :tca_dout, width: 72
  wire :cep_lsu_rngf_cdbus, width: 64
  wire :cep_cep_wr_data, width: 64
  wire :ceg_data_in, width: 68
  wire :ceg_ecc_out, width: 8
  wire :cem_ecc_out, width: 8
  wire :cel_cel_syndrome, width: 8
  wire :cel_cel_ecc, width: 8
  wire :cel_cel_crit_ecc, width: 8
  wire :ced_data_in, width: 68
  wire :ced_cerer_ce
  wire :ced_cerer_ue
  wire :ced_syndrome_2, width: 8
  wire :cer_cer_asi_data, width: 64
  wire :cer_tlu_ceter_pscce, width: 8
  wire :cer_tlu_ceter_de, width: 8
  wire :cer_tlu_ceter_dhcce, width: 8
  wire :ras_spu_tlu_mamu_err_req_v
  wire :ras_spu_tlu_ma_int_req, width: 3
  wire :ras_spu_tlu_cwq_int_req, width: 3
  wire :ras_asi_wr_data, width: 4
  wire :ras_ras_asi_data, width: 4
  wire :ras_ras_dsfar_0, width: 20
  wire :ras_ras_dsfar_1, width: 20
  wire :ras_ras_dsfar_2, width: 20
  wire :ras_ras_dsfar_3, width: 20
  wire :ras_ras_dsfar_4, width: 20
  wire :ras_ras_dsfar_5, width: 20
  wire :ras_ras_dsfar_6, width: 20
  wire :ras_ras_dsfar_7, width: 20
  wire :ras_ras_dsfar_sel_lsu_va, width: 8
  wire :ras_ras_dsfar_sel_ras, width: 8
  wire :ras_ras_dsfar_sel_tsa, width: 8
  wire :ras_ras_rd_dsfar, width: 8
  wire :ras_ras_desr_et_0, width: 6
  wire :ras_ras_desr_et_1, width: 6
  wire :ras_ras_desr_et_2, width: 6
  wire :ras_ras_desr_et_3, width: 6
  wire :ras_ras_desr_et_4, width: 6
  wire :ras_ras_desr_et_5, width: 6
  wire :ras_ras_desr_et_6, width: 6
  wire :ras_ras_desr_et_7, width: 6
  wire :ras_ras_desr_ea_0, width: 11
  wire :ras_ras_desr_ea_1, width: 11
  wire :ras_ras_desr_ea_2, width: 11
  wire :ras_ras_desr_ea_3, width: 11
  wire :ras_ras_desr_ea_4, width: 11
  wire :ras_ras_desr_ea_5, width: 11
  wire :ras_ras_desr_ea_6, width: 11
  wire :ras_ras_desr_ea_7, width: 11
  wire :ras_ras_desr_en, width: 8
  wire :ras_ras_write_desr_1st, width: 8
  wire :ras_ras_write_desr_2nd, width: 8
  wire :ras_ras_rd_desr, width: 8
  wire :ras_ras_fesr_et_0, width: 2
  wire :ras_ras_fesr_et_1, width: 2
  wire :ras_ras_fesr_et_2, width: 2
  wire :ras_ras_fesr_et_3, width: 2
  wire :ras_ras_fesr_et_4, width: 2
  wire :ras_ras_fesr_et_5, width: 2
  wire :ras_ras_fesr_et_6, width: 2
  wire :ras_ras_fesr_et_7, width: 2
  wire :ras_ras_fesr_ea_0, width: 5
  wire :ras_ras_fesr_ea_1, width: 5
  wire :ras_ras_fesr_ea_2, width: 5
  wire :ras_ras_fesr_ea_3, width: 5
  wire :ras_ras_fesr_ea_4, width: 5
  wire :ras_ras_fesr_ea_5, width: 5
  wire :ras_ras_fesr_ea_6, width: 5
  wire :ras_ras_fesr_ea_7, width: 5
  wire :ras_ras_fesr_en, width: 8
  wire :ras_ras_write_fesr, width: 8
  wire :ras_ras_fesr_priv, width: 2
  wire :ras_ras_update_priv, width: 8
  wire :ras_ras_rd_fesr, width: 8
  wire :ras_ras_precise_error, width: 8
  wire :ras_ras_disrupting_error, width: 8
  wire :ras_ras_deferred_error, width: 8
  wire :dfd_dfd_desr_f, width: 8
  wire :dfd_dfd_desr_s, width: 8
  wire :dfd_dfd_fls_desr_f, width: 8
  wire :dfd_dfd_fls_desr_s, width: 8
  wire :dfd_dfd_fesr_f, width: 8
  wire :dfd_dfd_fesr_priv_0, width: 2
  wire :dfd_dfd_fesr_priv_1, width: 2
  wire :dfd_dfd_fesr_priv_2, width: 2
  wire :dfd_dfd_fesr_priv_3, width: 2
  wire :dfd_dfd_fesr_priv_4, width: 2
  wire :dfd_dfd_fesr_priv_5, width: 2
  wire :dfd_dfd_fesr_priv_6, width: 2
  wire :dfd_dfd_fesr_priv_7, width: 2
  wire :dfd_dfd_asi_data, width: 48
  wire :dfd_dfd_asi_desr, width: 19
  wire :sse_sse_shadow_pc, width: 46
  wire :mbd_tlu_pc_0_d, width: 46
  wire :error_inject_unused_12_0, width: 13
  wire :error_inject_unused_22_15, width: 8
  wire :l15_spc_cpkt_unused_4_0, width: 5
  wire :l15_spc_cpkt_unused_12_11, width: 2
  wire :l15_spc_data1_unused_1_0, width: 2
  wire :l15_spc_data1_unused_7_5, width: 3
  wire :tsa_tnpc_nonseq_0_0
  wire :tsa_tnpc_nonseq_1_1
  wire :tsa_tnpc_oor_va_0_0
  wire :tsa_tnpc_oor_va_1_1
  wire :tsa_tpc_oor_va_0_0
  wire :tsa_tpc_oor_va_1_1

  instance :fls0, TluFlsCtl
  port :l2clk => [:fls0, :l2clk]
  port :fls0_scanin => [:fls0, :scan_in]
  port :tcu_pce_ov => [:fls0, :tcu_pce_ov]
  port :spc_aclk => [:fls0, :spc_aclk]
  port :spc_bclk => [:fls0, :spc_bclk]
  port :tcu_scan_en => [:fls0, :tcu_scan_en]
  port :spc_aclk_wmr => [:fls0, :spc_aclk_wmr]
  port :fls0_wmr_scanin => [:fls0, :wmr_scan_in]
  port :lsu_tlu_pmen => [:fls0, :lsu_tlu_pmen]
  port :fls0_thread_group => [:fls0, :thread_group]
  port :fls0_trl_shscanid => [:fls0, :trl_shscanid]
  port :fls0_tcu_core_running => [:fls0, :tcu_core_running]
  port :tcu_ss_mode => [:fls0, :tcu_ss_mode]
  port :tcu_do_mode => [:fls0, :tcu_do_mode]
  port :tcu_ss_request => [:fls0, :tcu_ss_request]
  port :fls0_cxi_xir => [:fls0, :cxi_xir]
  port :fls0_cxi_ivt => [:fls0, :cxi_ivt]
  port :fls0_dec_raw_pick_p => [:fls0, :dec_raw_pick_p]
  port :dec_tid0_m => [:fls0, :dec_tid_m]
  port :fls0_dec_inst_valid_m => [:fls0, :dec_inst_valid_m]
  port :fls0_dec_lsu_inst_m => [:fls0, :dec_lsu_inst_m]
  port :fls0_dec_fgu_inst_m => [:fls0, :dec_fgu_inst_m]
  port :fls0_dec_illegal_inst_m => [:fls0, :dec_illegal_inst_m]
  port :dec_exc0_m => [:fls0, :dec_exc_m]
  port :fls0_dec_done_inst_m => [:fls0, :dec_done_inst_m]
  port :fls0_dec_retry_inst_m => [:fls0, :dec_retry_inst_m]
  port :fls0_dec_sir_inst_m => [:fls0, :dec_sir_inst_m]
  port :fls0_dec_hpriv_exc_m => [:fls0, :dec_hpriv_exc_m]
  port :fls0_dec_priv_exc_m => [:fls0, :dec_priv_exc_m]
  port :fls0_dec_fpdisable_exc_m => [:fls0, :dec_fpdisable_exc_m]
  port :fls0_dec_br_taken_m => [:fls0, :dec_br_taken_m]
  port :fls0_dec_annul_ds_m => [:fls0, :dec_annul_ds_m]
  port :fls0_dec_ds_m => [:fls0, :dec_ds_m]
  port :fls0_dec_icache_perr_m => [:fls0, :dec_icache_perr_m]
  port :fls0_dec_cti_inst_m => [:fls0, :dec_cti_inst_m]
  port :fls0_dec_flush_b => [:fls0, :dec_flush_b]
  port :fls0_exu_ibp_m => [:fls0, :exu_ibp_m]
  port :fls0_exu_tcc_m => [:fls0, :exu_tcc_m]
  port :fls0_exu_tof_m => [:fls0, :exu_tof_m]
  port :fls0_exu_cecc_m => [:fls0, :exu_cecc_m]
  port :fls0_exu_uecc_m => [:fls0, :exu_uecc_m]
  port :fls0_exu_oor_va_m => [:fls0, :exu_oor_va_m]
  port :fls0_exu_misalign_m => [:fls0, :exu_misalign_m]
  port :fls0_exu_spill_b => [:fls0, :exu_spill_b]
  port :fls0_exu_fill_m => [:fls0, :exu_fill_m]
  port :fls0_exu_normal_b => [:fls0, :exu_normal_b]
  port :fls0_exu_cleanwin_b => [:fls0, :exu_cleanwin_b]
  port :exu0_wstate_b => [:fls0, :exu_wstate_b]
  port :exu0_trap_number_b => [:fls0, :exu_trap_number_b]
  port :exu0_cwp0 => [:fls0, :exu_cwp0]
  port :exu0_cwp1 => [:fls0, :exu_cwp1]
  port :exu0_cwp2 => [:fls0, :exu_cwp2]
  port :exu0_cwp3 => [:fls0, :exu_cwp3]
  port :lsu_lddf_align_b => [:fls0, :lsu_lddf_align_b]
  port :lsu_stdf_align_b => [:fls0, :lsu_stdf_align_b]
  port :lsu_illegal_inst_b => [:fls0, :lsu_illegal_inst_b]
  port :lsu_daccess_prot_b => [:fls0, :lsu_daccess_prot_b]
  port :lsu_priv_action_b => [:fls0, :lsu_priv_action_b]
  port :lsu_va_watchpoint_b => [:fls0, :lsu_va_watchpoint_b]
  port :lsu_pa_watchpoint_b => [:fls0, :lsu_pa_watchpoint_b]
  port :lsu_align_b => [:fls0, :lsu_align_b]
  port :lsu_tlb_miss_b_ => [:fls0, :lsu_tlb_miss_b_]
  port :lsu_dae_invalid_asi_b => [:fls0, :lsu_dae_invalid_asi_b]
  port :lsu_dae_nc_page_b => [:fls0, :lsu_dae_nc_page_b]
  port :lsu_dae_nfo_page_b => [:fls0, :lsu_dae_nfo_page_b]
  port :lsu_dae_priv_viol_b => [:fls0, :lsu_dae_priv_viol_b]
  port :lsu_dae_so_page => [:fls0, :lsu_dae_so_page]
  port :lsu_priv_action_g => [:fls0, :lsu_priv_action_g]
  port :lsu_tid_g => [:fls0, :lsu_tid_g]
  port :fls0_lsu_trap_flush => [:fls0, :lsu_trap_flush]
  port :fls0_lsu_spec_enable => [:fls0, :lsu_spec_enable]
  port :lsu_tlb_bypass_b => [:fls0, :lsu_tlb_bypass_b]
  port :lsu_tlb_real_b => [:fls0, :lsu_tlb_real_b]
  port :lsu_sync_inst_b => [:fls0, :lsu_sync_inst_b]
  port :lsu_tlu_twocycle_m => [:fls0, :lsu_tlu_twocycle_m]
  port :fls0_lsu_block_store_b => [:fls0, :lsu_block_store_b]
  port :lsu_dcl2u_err_g => [:fls0, :lsu_dcl2u_err_g]
  port :lsu_dcl2nd_err_g => [:fls0, :lsu_dcl2nd_err_g]
  port :lsu_dcerr_tid_g => [:fls0, :lsu_dcerr_tid_g]
  port :lsu_sbdlc_err_g => [:fls0, :lsu_sbdlc_err_g]
  port :lsu_sbdlu_err_g => [:fls0, :lsu_sbdlu_err_g]
  port :lsu_sbapp_err_g => [:fls0, :lsu_sbapp_err_g]
  port :lsu_sbdiou_err_g => [:fls0, :lsu_sbdiou_err_g]
  port :lsu_stberr_tid_g => [:fls0, :lsu_stberr_tid_g]
  port :lsu_dttp_err_b => [:fls0, :lsu_dttp_err_b]
  port :lsu_dtdp_err_b => [:fls0, :lsu_dtdp_err_b]
  port :lsu_dtmh_err_b => [:fls0, :lsu_dtmh_err_b]
  port :lsu_perfmon_trap_b => [:fls0, :lsu_perfmon_trap_b]
  port :lsu_perfmon_trap_g => [:fls0, :lsu_perfmon_trap_g]
  port :fls0_lsu_immu_enable => [:fls0, :lsu_immu_enable]
  port :fgu_predict_fx2 => [:fls0, :fgu_predict_fx2]
  port :fgu_pdist_beat2_fx1 => [:fls0, :fgu_pdist_beat2_fx1]
  port :fgu_cecc_fx2 => [:fls0, :fgu_cecc_fx2]
  port :fgu_uecc_fx2 => [:fls0, :fgu_uecc_fx2]
  port :fgu_fpx_ieee_trap_fw => [:fls0, :fgu_fpx_ieee_trap_fw]
  port :fgu_fpd_ieee_trap_fw => [:fls0, :fgu_fpd_ieee_trap_fw]
  port :fgu_fpx_unfin_fw => [:fls0, :fgu_fpx_unfin_fw]
  port :fgu_fpd_unfin_fw => [:fls0, :fgu_fpd_unfin_fw]
  port :fgu_fpd_idiv0_trap_fw => [:fls0, :fgu_fpd_idiv0_trap_fw]
  port :fgu_fpx_trap_tid_fw => [:fls0, :fgu_fpx_trap_tid_fw]
  port :fgu_fpd_trap_tid_fw => [:fls0, :fgu_fpd_trap_tid_fw]
  port :asi_ece_exc => [:fls0, :asi_ece_exc]
  port :asi_eue_exc => [:fls0, :asi_eue_exc]
  port :asi_ecc_tid => [:fls0, :asi_ecc_tid]
  port :fls0_asi_irl_cleared => [:fls0, :asi_irl_cleared]
  port :fls0_asi_halt => [:fls0, :asi_halt]
  port :asi_decr => [:fls0, :asi_decr]
  port :fls0_asi_clear_spu_trap_req => [:fls0, :asi_clear_spu_trap_req]
  port :fls0_tel_tsacu_exc => [:fls0, :tel_tsacu_exc]
  port :fls0_mmu_hw_tw_enable => [:fls0, :mmu_hw_tw_enable]
  port :fls0_mmu_i_unauth_access => [:fls0, :mmu_i_unauth_access]
  port :fls0_mmu_i_tsb_miss => [:fls0, :mmu_i_tsb_miss]
  port :fls0_mmu_d_tsb_miss => [:fls0, :mmu_d_tsb_miss]
  port :fls0_mmu_i_tte_outofrange => [:fls0, :mmu_i_tte_outofrange]
  port :fls0_mmu_d_tte_outofrange => [:fls0, :mmu_d_tte_outofrange]
  port :mmu_asi_cecc => [:fls0, :mmu_asi_cecc]
  port :mmu_asi_uecc => [:fls0, :mmu_asi_uecc]
  port :mmu_asi_tid => [:fls0, :mmu_asi_tid]
  port :fls0_mmu_i_eccerr => [:fls0, :mmu_i_eccerr]
  port :fls0_mmu_d_eccerr => [:fls0, :mmu_d_eccerr]
  port :fls0_mmu_thr0_err_type_b1 => [:fls0, :mmu_thr0_err_type_b1]
  port :fls0_mmu_thr1_err_type_b1 => [:fls0, :mmu_thr1_err_type_b1]
  port :fls0_mmu_thr2_err_type_b1 => [:fls0, :mmu_thr2_err_type_b1]
  port :fls0_mmu_thr3_err_type_b1 => [:fls0, :mmu_thr3_err_type_b1]
  port :mmu_dae_req => [:fls0, :mmu_dae_req]
  port :mmu_dae_tid => [:fls0, :mmu_dae_tid]
  port :spu_tlu_ma_int_req => [:fls0, :spu_tlu_ma_int_req]
  port :spu_tlu_cwq_int_req => [:fls0, :spu_tlu_cwq_int_req]
  port :fls0_pmu_tlu_trap_m => [:fls0, :pmu_tlu_trap_m]
  port :fls0_pmu_tlu_debug_event => [:fls0, :pmu_tlu_debug_event]
  port :pct0_iaw_exc_e => [:fls0, :pct_iaw_exc_e]
  port :pct_npc_0_w => [:fls0, :pct_npc_0_w]
  port :pct_npc_1_w => [:fls0, :pct_npc_1_w]
  port :pct_npc_2_w => [:fls0, :pct_npc_2_w]
  port :pct_npc_3_w => [:fls0, :pct_npc_3_w]
  port :fls0_pct_pc_oor_va_e => [:fls0, :pct_pc_oor_va_e]
  port :fls0_flsx_flush_lsu_b => [:fls0, :flsx_flush_lsu_b]
  port :fls0_flsx_flush_fgu_b => [:fls0, :flsx_flush_fgu_b]
  port :fls0_trl_tl_eq_0 => [:fls0, :trl_tl_eq_0]
  port :fls0_trl_pil_mask_15 => [:fls0, :trl_pil_mask_15]
  port :fls0_trl_iln_exc => [:fls0, :trl_iln_exc]
  port :fls0_trl_hstick_match => [:fls0, :trl_hstick_match]
  port :fls0_trl_unhalt_ => [:fls0, :trl_unhalt_]
  port :fls0_trl_tlz_exc => [:fls0, :trl_tlz_exc]
  port :fls0_trl_nns_exc => [:fls0, :trl_nns_exc]
  port :fls0_trl_ssc_exc => [:fls0, :trl_ssc_exc]
  port :fls0_trl_invalidate_pc => [:fls0, :trl_invalidate_pc]
  port :fls0_trl_invalidate_npc => [:fls0, :trl_invalidate_npc]
  port :fls0_trl_pc_sel_trap_pc => [:fls0, :trl_pc_sel_trap_pc]
  port :fls0_trl_fls_npc_en => [:fls0, :trl_fls_npc_en]
  port :fls0_trl_trap_taken => [:fls0, :trl_trap_taken]
  port :trl0_take_sma => [:fls0, :trl_take_sma]
  port :trl0_take_cwq => [:fls0, :trl_take_cwq]
  port :trl0_take_xir => [:fls0, :trl_take_xir]
  port :trl0_take_ftt => [:fls0, :trl_take_ftt]
  port :fls0_trl_core_running_status => [:fls0, :trl_core_running_status]
  port :fls0_trl_check_rqr => [:fls0, :trl_check_rqr]
  port :fls0_tlu_ceter_de => [:fls0, :tlu_ceter_de]
  port :fls0_tlu_ceter_dhcce => [:fls0, :tlu_ceter_dhcce]
  port :fls0_tsd_hpstate_ibe => [:fls0, :tsd_hpstate_ibe]
  port :fls0_tsd_hpstate_hpriv => [:fls0, :tsd_hpstate_hpriv]
  port :fls0_tsd_hpstate_red => [:fls0, :tsd_hpstate_red]
  port :fls0_tsd_pstate_tct => [:fls0, :tsd_pstate_tct]
  port :fls0_tsd_pstate_priv => [:fls0, :tsd_pstate_priv]
  port :fls0_tsd_pstate_ie => [:fls0, :tsd_pstate_ie]
  port :fls0_tsd_pstate_am => [:fls0, :tsd_pstate_am]
  port :fls0_tsd_itlb_bypass => [:fls0, :tsd_itlb_bypass]
  port :tsd0_mrqr_exc_ => [:fls0, :tsd_mrqr_exc_]
  port :tsd0_dqr_exc_ => [:fls0, :tsd_dqr_exc_]
  port :fls0_asi_check_qr_exc => [:fls0, :asi_check_qr_exc]
  port :fls0_dfd_fls_desr_f => [:fls0, :dfd_fls_desr_f]
  port :fls0_dfd_fls_desr_s => [:fls0, :dfd_fls_desr_s]
  port :fls0_ras_precise_error => [:fls0, :ras_precise_error]
  port :fls0_ras_disrupting_error => [:fls0, :ras_disrupting_error]
  port :fls0_ras_deferred_error => [:fls0, :ras_deferred_error]
  port [:fls0, :scan_out] => :fls0_scanout
  port [:fls0, :wmr_scan_out] => :fls0_wmr_scanout
  port [:fls0, :fls_spc_hardstop_request] => :fls0_spc_hardstop_request
  port [:fls0, :fls_spc_softstop_request] => :fls0_spc_softstop_request
  port [:fls0, :fls_spc_trigger_pulse] => :fls0_spc_trigger_pulse
  port [:fls0, :tlu_dbg_instr_cmt_grp] => :fls0_tlu_dbg_instr_cmt_grp
  port [:fls0, :tlu_flush_ifu] => :fls0_tlu_flush_ifu
  port [:fls0, :tlu_flush_exu_b] => :fls0_tlu_flush_exu_b
  port [:fls0, :tlu_flush_lsu_b] => :tlu_flush_lsu_b_unused
  port [:fls0, :tlu_flush_fgu_b] => :tlu_flush_fgu_b_unused
  port [:fls0, :tlu_flush_pmu_b] => :fls0_tlu_flush_pmu_b
  port [:fls0, :tlu_flush_pmu_w] => :fls0_tlu_flush_pmu_w
  port [:fls0, :tlu_load_i_tag_access_p] => :fls0_tlu_load_i_tag_access_p
  port [:fls0, :tlu_load_i_tag_access_n] => :fls0_tlu_load_i_tag_access_n
  port [:fls0, :tlu_load_d_tag_access] => :fls0_tlu_load_d_tag_access
  port [:fls0, :tlu_load_d_tag_access_r] => :fls0_tlu_load_d_tag_access_r
  port [:fls0, :fls_flush_lsu_b] => :fls0_flush_lsu_b
  port [:fls0, :fls_flush_fgu_b] => :fls0_flush_fgu_b
  port [:fls0, :fls_pc_is_npc] => :fls0_pc_is_npc
  port [:fls0, :fls_tid_d] => :fls0_fls_tid_d
  port [:fls0, :fls_tid_dec_b] => :fls0_fls_tid_dec_b
  port [:fls0, :fls_tid_dec_w] => :fls0_fls_tid_dec_w
  port [:fls0, :fls_pc_sel_npc] => :fls0_fls_pc_sel_npc
  port [:fls0, :fls_pc_sel_npc_plus_4] => :fls0_fls_pc_sel_npc_plus_4
  port [:fls0, :fls_npc_sel_npc_plus_4] => :fls0_fls_npc_sel_npc_plus_4
  port [:fls0, :fls_npc_sel_npc_plus_8] => :fls0_fls_npc_sel_npc_plus_8
  port [:fls0, :fls_npc_sel_target] => :fls0_fls_npc_sel_target
  port [:fls0, :fls_npc_b_sel_npc] => :fls0_npc_b_sel_npc
  port [:fls0, :fls_pstate_am_d_] => :fls0_fls_pstate_am_d_
  port [:fls0, :fls_pstate_am_b_] => :fls0_fls_pstate_am_b_
  port [:fls0, :fls_pstate_am_w_] => :fls0_fls_pstate_am_w_
  port [:fls0, :fls_lsu_inst_w] => :fls0_lsu_inst_w_unused
  port [:fls0, :fls_dfd_lsu_inst_b] => :fls0_dfd_lsu_inst_b
  port [:fls0, :fls_wstate0] => :fls0_fls_wstate0
  port [:fls0, :fls_wstate1] => :fls0_fls_wstate1
  port [:fls0, :fls_wstate2] => :fls0_fls_wstate2
  port [:fls0, :fls_wstate3] => :fls0_fls_wstate3
  port [:fls0, :fls_tcc_number_0] => :fls0_fls_tcc_number_0
  port [:fls0, :fls_tcc_number_1] => :fls0_fls_tcc_number_1
  port [:fls0, :fls_tcc_number_2] => :fls0_fls_tcc_number_2
  port [:fls0, :fls_tcc_number_3] => :fls0_fls_tcc_number_3
  port [:fls0, :fls_tid_dec_w_in] => :fls0_fls_tid_dec_w_in
  port [:fls0, :fls_por_request] => :fls0_fls_por_request
  port [:fls0, :fls_xir_request] => :fls0_fls_xir_request
  port [:fls0, :fls_ivt_request] => :fls0_fls_ivt_request
  port [:fls0, :fls_sir_request] => :fls0_fls_sir_request
  port [:fls0, :fls_itm_request] => :fls0_fls_itm_request
  port [:fls0, :fls_iln_request] => :fls0_fls_iln_request
  port [:fls0, :fls_hst_request] => :fls0_fls_hst_request
  port [:fls0, :fls_tlz_request] => :fls0_fls_tlz_request
  port [:fls0, :fls_sma_request] => :fls0_fls_sma_request
  port [:fls0, :fls_cwq_request] => :fls0_fls_cwq_request
  port [:fls0, :fls_ade_request] => :fls0_fls_ade_request
  port [:fls0, :fls_iae_request] => :fls0_fls_iae_request
  port [:fls0, :fls_ipe_request] => :fls0_fls_ipe_request
  port [:fls0, :fls_ipv_request] => :fls0_fls_ipv_request
  port [:fls0, :fls_inp_request] => :fls0_fls_inp_request
  port [:fls0, :fls_iar_request] => :fls0_fls_iar_request
  port [:fls0, :fls_irr_request] => :fls0_fls_irr_request
  port [:fls0, :fls_mar_request] => :fls0_fls_mar_request
  port [:fls0, :fls_mrr_request] => :fls0_fls_mrr_request
  port [:fls0, :fls_pro_request] => :fls0_fls_pro_request
  port [:fls0, :fls_ill_request] => :fls0_fls_ill_request
  port [:fls0, :fls_don_request] => :fls0_fls_don_request
  port [:fls0, :fls_ret_request] => :fls0_fls_ret_request
  port [:fls0, :fls_fpd_request] => :fls0_fls_fpd_request
  port [:fls0, :fls_snn_request] => :fls0_fls_snn_request
  port [:fls0, :fls_sno_request] => :fls0_fls_sno_request
  port [:fls0, :fls_fnn_request] => :fls0_fls_fnn_request
  port [:fls0, :fls_fno_request] => :fls0_fls_fno_request
  port [:fls0, :fls_clw_request] => :fls0_fls_clw_request
  port [:fls0, :fls_dtm_request] => :fls0_fls_dtm_request
  port [:fls0, :fls_ldf_request] => :fls0_fls_ldf_request
  port [:fls0, :fls_stf_request] => :fls0_fls_stf_request
  port [:fls0, :fls_dap_request] => :fls0_fls_dap_request
  port [:fls0, :fls_vaw_request] => :fls0_fls_vaw_request
  port [:fls0, :fls_iaw_request] => :fls0_fls_iaw_request
  port [:fls0, :fls_paw_request] => :fls0_fls_paw_request
  port [:fls0, :fls_maa_request] => :fls0_fls_maa_request
  port [:fls0, :fls_fpe_request] => :fls0_fls_fpe_request
  port [:fls0, :fls_fei_request] => :fls0_fls_fei_request
  port [:fls0, :fls_fof_request] => :fls0_fls_fof_request
  port [:fls0, :fls_pra_request] => :fls0_fls_pra_request
  port [:fls0, :fls_dia_request] => :fls0_fls_dia_request
  port [:fls0, :fls_ups_request] => :fls0_fls_ups_request
  port [:fls0, :fls_dpv_request] => :fls0_fls_dpv_request
  port [:fls0, :fls_dnc_request] => :fls0_fls_dnc_request
  port [:fls0, :fls_dnf_request] => :fls0_fls_dnf_request
  port [:fls0, :fls_dso_request] => :fls0_fls_dso_request
  port [:fls0, :fls_tof_request] => :fls0_fls_tof_request
  port [:fls0, :fls_dbz_request] => :fls0_fls_dbz_request
  port [:fls0, :fls_tcc_request] => :fls0_fls_tcc_request
  port [:fls0, :fls_dae_request] => :fls0_fls_dae_request
  port [:fls0, :fls_lsr_request] => :fls0_fls_lsr_request
  port [:fls0, :fls_irt_request] => :fls0_fls_irt_request
  port [:fls0, :fls_drt_request] => :fls0_fls_drt_request
  port [:fls0, :fls_pmu_request] => :fls0_fls_pmu_request
  port [:fls0, :fls_mqr_request] => :fls0_fls_mqr_request
  port [:fls0, :fls_dqr_request] => :fls0_fls_dqr_request
  port [:fls0, :fls_rqr_request] => :fls0_fls_rqr_request
  port [:fls0, :fls_idl_request] => :fls0_fls_idl_request
  port [:fls0, :fls_res_request] => :fls0_fls_res_request
  port [:fls0, :fls_ssr_request] => :fls0_fls_ssr_request
  port [:fls0, :fls_ssc_request] => :fls0_fls_ssc_request
  port [:fls0, :fls_nns_request] => :fls0_fls_nns_request
  port [:fls0, :fls_ime_request] => :fls0_fls_ime_request
  port [:fls0, :fls_dme_request] => :fls0_fls_dme_request
  port [:fls0, :fls_eer_request] => :fls0_fls_eer_request
  port [:fls0, :fls_icp_request] => :fls0_fls_icp_request
  port [:fls0, :fls_ftt_request] => :fls0_fls_ftt_request
  port [:fls0, :fls_ibp_request] => :fls0_fls_ibp_request
  port [:fls0, :fls_tct_request] => :fls0_fls_tct_request
  port [:fls0, :fls_ref_request] => :fls0_fls_ref_request
  port [:fls0, :fls_ipe_dme_request] => :fls0_fls_ipe_dme_request
  port [:fls0, :fls_pc_valid] => :fls0_fls_pc_valid
  port [:fls0, :fls_load_dsfar] => :fls0_fls_load_dsfar
  port [:fls0, :fls_irf_cecc_b] => :fls0_fls_irf_cecc_b
  port [:fls0, :fls_irf_uecc_b] => :fls0_fls_irf_uecc_b
  port [:fls0, :fls_kill_irf_ecc_w] => :fls0_fls_kill_irf_ecc_w
  port [:fls0, :fls_cwp0] => :fls0_fls_cwp0
  port [:fls0, :fls_cwp1] => :fls0_fls_cwp1
  port [:fls0, :fls_cwp2] => :fls0_fls_cwp2
  port [:fls0, :fls_cwp3] => :fls0_fls_cwp3
  port [:fls0, :fls_core_running] => :fls0_fls_core_running
  port [:fls0, :fls_ss_request] => :fls_ss_request
  port [:fls0, :fls_pct_pc_en] => :fls0_fls_pct_pc_en
  port [:fls0, :fls_pct_npc_en] => :fls0_fls_pct_npc_en
  port [:fls0, :fls_trl_l1en] => :fls0_fls_trl_l1en
  port [:fls0, :fls_npc_if_cnt_eq_1_d] => :fls0_fls_npc_if_cnt_eq_1_d
  port [:fls0, :fls_npc_if_cnt_eq_2_d] => :fls0_fls_npc_if_cnt_eq_2_d
  port [:fls0, :fls_npc_if_cnt_eq_3_d] => :fls0_fls_npc_if_cnt_eq_3_d
  port [:fls0, :fls_flush] => :fls0_fls_flush
  port [:fls0, :fls_disrupting_flush_w] => :fls0_fls_disrupting_flush_w
  port [:fls0, :fls_f_cecc_w] => :fls_f_cecc_w
  port [:fls0, :fls_f_uecc_w] => :fls_f_uecc_w
  port [:fls0, :fls_ss_update_pc_w] => :fls0_fls_ss_update_pc_w
  port [:fls0, :tlu_iht_request] => :fls0_tlu_iht_request
  port [:fls0, :tlu_dht_request] => :fls0_tlu_dht_request
  port [:fls0, :tlu_itlb_bypass_e] => :fls0_tlu_itlb_bypass_e
  port [:fls0, :tlu_tag_access_tid_b] => :fls0_tlu_tag_access_tid_b
  port [:fls0, :tlu_i_tag_access_b] => :tlu_i_tag_access_0_b
  port [:fls0, :tlu_d_tag_access_b] => :tlu_d_tag_access_0_b
  port [:fls0, :tlu_retry_state] => :fls0_tlu_retry_state
  port [:fls0, :tlu_halted] => :fls0_tlu_halted

  instance :fls1, TluFlsCtl
  port :l2clk => [:fls1, :l2clk]
  port :fls1_scanin => [:fls1, :scan_in]
  port :tcu_pce_ov => [:fls1, :tcu_pce_ov]
  port :spc_aclk => [:fls1, :spc_aclk]
  port :spc_bclk => [:fls1, :spc_bclk]
  port :tcu_scan_en => [:fls1, :tcu_scan_en]
  port :spc_aclk_wmr => [:fls1, :spc_aclk_wmr]
  port :fls1_wmr_scanin => [:fls1, :wmr_scan_in]
  port :lsu_tlu_pmen => [:fls1, :lsu_tlu_pmen]
  port :fls1_thread_group => [:fls1, :thread_group]
  port :fls1_trl_shscanid => [:fls1, :trl_shscanid]
  port :fls1_tcu_core_running => [:fls1, :tcu_core_running]
  port :tcu_ss_mode => [:fls1, :tcu_ss_mode]
  port :tcu_do_mode => [:fls1, :tcu_do_mode]
  port :tcu_ss_request => [:fls1, :tcu_ss_request]
  port :fls1_cxi_xir => [:fls1, :cxi_xir]
  port :fls1_cxi_ivt => [:fls1, :cxi_ivt]
  port :fls1_dec_raw_pick_p => [:fls1, :dec_raw_pick_p]
  port :dec_tid1_m => [:fls1, :dec_tid_m]
  port :fls1_dec_inst_valid_m => [:fls1, :dec_inst_valid_m]
  port :fls1_dec_lsu_inst_m => [:fls1, :dec_lsu_inst_m]
  port :fls1_dec_fgu_inst_m => [:fls1, :dec_fgu_inst_m]
  port :fls1_dec_illegal_inst_m => [:fls1, :dec_illegal_inst_m]
  port :dec_exc1_m => [:fls1, :dec_exc_m]
  port :fls1_dec_done_inst_m => [:fls1, :dec_done_inst_m]
  port :fls1_dec_retry_inst_m => [:fls1, :dec_retry_inst_m]
  port :fls1_dec_sir_inst_m => [:fls1, :dec_sir_inst_m]
  port :fls1_dec_hpriv_exc_m => [:fls1, :dec_hpriv_exc_m]
  port :fls1_dec_priv_exc_m => [:fls1, :dec_priv_exc_m]
  port :fls1_dec_fpdisable_exc_m => [:fls1, :dec_fpdisable_exc_m]
  port :fls1_dec_br_taken_m => [:fls1, :dec_br_taken_m]
  port :fls1_dec_annul_ds_m => [:fls1, :dec_annul_ds_m]
  port :fls1_dec_ds_m => [:fls1, :dec_ds_m]
  port :fls1_dec_icache_perr_m => [:fls1, :dec_icache_perr_m]
  port :fls1_dec_cti_inst_m => [:fls1, :dec_cti_inst_m]
  port :fls1_dec_flush_b => [:fls1, :dec_flush_b]
  port :fls1_exu_ibp_m => [:fls1, :exu_ibp_m]
  port :fls1_exu_tcc_m => [:fls1, :exu_tcc_m]
  port :fls1_exu_tof_m => [:fls1, :exu_tof_m]
  port :fls1_exu_cecc_m => [:fls1, :exu_cecc_m]
  port :fls1_exu_uecc_m => [:fls1, :exu_uecc_m]
  port :fls1_exu_oor_va_m => [:fls1, :exu_oor_va_m]
  port :fls1_exu_misalign_m => [:fls1, :exu_misalign_m]
  port :fls1_exu_spill_b => [:fls1, :exu_spill_b]
  port :fls1_exu_fill_m => [:fls1, :exu_fill_m]
  port :fls1_exu_normal_b => [:fls1, :exu_normal_b]
  port :fls1_exu_cleanwin_b => [:fls1, :exu_cleanwin_b]
  port :exu1_wstate_b => [:fls1, :exu_wstate_b]
  port :exu1_trap_number_b => [:fls1, :exu_trap_number_b]
  port :exu1_cwp0 => [:fls1, :exu_cwp0]
  port :exu1_cwp1 => [:fls1, :exu_cwp1]
  port :exu1_cwp2 => [:fls1, :exu_cwp2]
  port :exu1_cwp3 => [:fls1, :exu_cwp3]
  port :lsu_lddf_align_b => [:fls1, :lsu_lddf_align_b]
  port :lsu_stdf_align_b => [:fls1, :lsu_stdf_align_b]
  port :lsu_illegal_inst_b => [:fls1, :lsu_illegal_inst_b]
  port :lsu_daccess_prot_b => [:fls1, :lsu_daccess_prot_b]
  port :lsu_priv_action_b => [:fls1, :lsu_priv_action_b]
  port :lsu_va_watchpoint_b => [:fls1, :lsu_va_watchpoint_b]
  port :lsu_pa_watchpoint_b => [:fls1, :lsu_pa_watchpoint_b]
  port :lsu_align_b => [:fls1, :lsu_align_b]
  port :lsu_tlb_miss_b_ => [:fls1, :lsu_tlb_miss_b_]
  port :lsu_dae_invalid_asi_b => [:fls1, :lsu_dae_invalid_asi_b]
  port :lsu_dae_nc_page_b => [:fls1, :lsu_dae_nc_page_b]
  port :lsu_dae_nfo_page_b => [:fls1, :lsu_dae_nfo_page_b]
  port :lsu_dae_priv_viol_b => [:fls1, :lsu_dae_priv_viol_b]
  port :lsu_dae_so_page => [:fls1, :lsu_dae_so_page]
  port :lsu_priv_action_g => [:fls1, :lsu_priv_action_g]
  port :lsu_tid_g => [:fls1, :lsu_tid_g]
  port :fls1_lsu_trap_flush => [:fls1, :lsu_trap_flush]
  port :fls1_lsu_spec_enable => [:fls1, :lsu_spec_enable]
  port :lsu_tlb_bypass_b => [:fls1, :lsu_tlb_bypass_b]
  port :lsu_tlb_real_b => [:fls1, :lsu_tlb_real_b]
  port :lsu_sync_inst_b => [:fls1, :lsu_sync_inst_b]
  port :lsu_tlu_twocycle_m => [:fls1, :lsu_tlu_twocycle_m]
  port :fls1_lsu_block_store_b => [:fls1, :lsu_block_store_b]
  port :lsu_dcl2u_err_g => [:fls1, :lsu_dcl2u_err_g]
  port :lsu_dcl2nd_err_g => [:fls1, :lsu_dcl2nd_err_g]
  port :lsu_dcerr_tid_g => [:fls1, :lsu_dcerr_tid_g]
  port :lsu_sbdlc_err_g => [:fls1, :lsu_sbdlc_err_g]
  port :lsu_sbdlu_err_g => [:fls1, :lsu_sbdlu_err_g]
  port :lsu_sbapp_err_g => [:fls1, :lsu_sbapp_err_g]
  port :lsu_sbdiou_err_g => [:fls1, :lsu_sbdiou_err_g]
  port :lsu_stberr_tid_g => [:fls1, :lsu_stberr_tid_g]
  port :lsu_dttp_err_b => [:fls1, :lsu_dttp_err_b]
  port :lsu_dtdp_err_b => [:fls1, :lsu_dtdp_err_b]
  port :lsu_dtmh_err_b => [:fls1, :lsu_dtmh_err_b]
  port :lsu_perfmon_trap_b => [:fls1, :lsu_perfmon_trap_b]
  port :lsu_perfmon_trap_g => [:fls1, :lsu_perfmon_trap_g]
  port :fls1_lsu_immu_enable => [:fls1, :lsu_immu_enable]
  port :fgu_predict_fx2 => [:fls1, :fgu_predict_fx2]
  port :fgu_pdist_beat2_fx1 => [:fls1, :fgu_pdist_beat2_fx1]
  port :fgu_cecc_fx2 => [:fls1, :fgu_cecc_fx2]
  port :fgu_uecc_fx2 => [:fls1, :fgu_uecc_fx2]
  port :fgu_fpx_ieee_trap_fw => [:fls1, :fgu_fpx_ieee_trap_fw]
  port :fgu_fpd_ieee_trap_fw => [:fls1, :fgu_fpd_ieee_trap_fw]
  port :fgu_fpx_unfin_fw => [:fls1, :fgu_fpx_unfin_fw]
  port :fgu_fpd_unfin_fw => [:fls1, :fgu_fpd_unfin_fw]
  port :fgu_fpd_idiv0_trap_fw => [:fls1, :fgu_fpd_idiv0_trap_fw]
  port :fgu_fpx_trap_tid_fw => [:fls1, :fgu_fpx_trap_tid_fw]
  port :fgu_fpd_trap_tid_fw => [:fls1, :fgu_fpd_trap_tid_fw]
  port :asi_ece_exc => [:fls1, :asi_ece_exc]
  port :asi_eue_exc => [:fls1, :asi_eue_exc]
  port :asi_ecc_tid => [:fls1, :asi_ecc_tid]
  port :fls1_asi_irl_cleared => [:fls1, :asi_irl_cleared]
  port :fls1_asi_halt => [:fls1, :asi_halt]
  port :asi_decr => [:fls1, :asi_decr]
  port :fls1_asi_clear_spu_trap_req => [:fls1, :asi_clear_spu_trap_req]
  port :fls1_tel_tsacu_exc => [:fls1, :tel_tsacu_exc]
  port :fls1_mmu_hw_tw_enable => [:fls1, :mmu_hw_tw_enable]
  port :fls1_mmu_i_unauth_access => [:fls1, :mmu_i_unauth_access]
  port :fls1_mmu_i_tsb_miss => [:fls1, :mmu_i_tsb_miss]
  port :fls1_mmu_d_tsb_miss => [:fls1, :mmu_d_tsb_miss]
  port :fls1_mmu_i_tte_outofrange => [:fls1, :mmu_i_tte_outofrange]
  port :fls1_mmu_d_tte_outofrange => [:fls1, :mmu_d_tte_outofrange]
  port :mmu_asi_cecc => [:fls1, :mmu_asi_cecc]
  port :mmu_asi_uecc => [:fls1, :mmu_asi_uecc]
  port :mmu_asi_tid => [:fls1, :mmu_asi_tid]
  port :fls1_mmu_i_eccerr => [:fls1, :mmu_i_eccerr]
  port :fls1_mmu_d_eccerr => [:fls1, :mmu_d_eccerr]
  port :fls1_mmu_thr0_err_type_b1 => [:fls1, :mmu_thr0_err_type_b1]
  port :fls1_mmu_thr1_err_type_b1 => [:fls1, :mmu_thr1_err_type_b1]
  port :fls1_mmu_thr2_err_type_b1 => [:fls1, :mmu_thr2_err_type_b1]
  port :fls1_mmu_thr3_err_type_b1 => [:fls1, :mmu_thr3_err_type_b1]
  port :mmu_dae_req => [:fls1, :mmu_dae_req]
  port :mmu_dae_tid => [:fls1, :mmu_dae_tid]
  port :spu_tlu_ma_int_req => [:fls1, :spu_tlu_ma_int_req]
  port :spu_tlu_cwq_int_req => [:fls1, :spu_tlu_cwq_int_req]
  port :fls1_pmu_tlu_trap_m => [:fls1, :pmu_tlu_trap_m]
  port :fls1_pmu_tlu_debug_event => [:fls1, :pmu_tlu_debug_event]
  port :pct1_iaw_exc_e => [:fls1, :pct_iaw_exc_e]
  port :pct_npc_4_w => [:fls1, :pct_npc_0_w]
  port :pct_npc_5_w => [:fls1, :pct_npc_1_w]
  port :pct_npc_6_w => [:fls1, :pct_npc_2_w]
  port :pct_npc_7_w => [:fls1, :pct_npc_3_w]
  port :fls1_pct_pc_oor_va_e => [:fls1, :pct_pc_oor_va_e]
  port :fls0_flush_lsu_b => [:fls1, :flsx_flush_lsu_b]
  port :fls0_flush_fgu_b => [:fls1, :flsx_flush_fgu_b]
  port :fls1_trl_tl_eq_0 => [:fls1, :trl_tl_eq_0]
  port :fls1_trl_pil_mask_15 => [:fls1, :trl_pil_mask_15]
  port :fls1_trl_iln_exc => [:fls1, :trl_iln_exc]
  port :fls1_trl_hstick_match => [:fls1, :trl_hstick_match]
  port :fls1_trl_unhalt_ => [:fls1, :trl_unhalt_]
  port :fls1_trl_tlz_exc => [:fls1, :trl_tlz_exc]
  port :fls1_trl_nns_exc => [:fls1, :trl_nns_exc]
  port :fls1_trl_ssc_exc => [:fls1, :trl_ssc_exc]
  port :fls1_trl_invalidate_pc => [:fls1, :trl_invalidate_pc]
  port :fls1_trl_invalidate_npc => [:fls1, :trl_invalidate_npc]
  port :fls1_trl_pc_sel_trap_pc => [:fls1, :trl_pc_sel_trap_pc]
  port :fls1_trl_fls_npc_en => [:fls1, :trl_fls_npc_en]
  port :fls1_trl_trap_taken => [:fls1, :trl_trap_taken]
  port :trl1_take_sma => [:fls1, :trl_take_sma]
  port :trl1_take_cwq => [:fls1, :trl_take_cwq]
  port :trl1_take_xir => [:fls1, :trl_take_xir]
  port :trl1_take_ftt => [:fls1, :trl_take_ftt]
  port :fls1_trl_core_running_status => [:fls1, :trl_core_running_status]
  port :fls1_trl_check_rqr => [:fls1, :trl_check_rqr]
  port :fls1_tlu_ceter_de => [:fls1, :tlu_ceter_de]
  port :fls1_tlu_ceter_dhcce => [:fls1, :tlu_ceter_dhcce]
  port :fls1_tsd_hpstate_ibe => [:fls1, :tsd_hpstate_ibe]
  port :fls1_tsd_hpstate_hpriv => [:fls1, :tsd_hpstate_hpriv]
  port :fls1_tsd_hpstate_red => [:fls1, :tsd_hpstate_red]
  port :fls1_tsd_pstate_tct => [:fls1, :tsd_pstate_tct]
  port :fls1_tsd_pstate_priv => [:fls1, :tsd_pstate_priv]
  port :fls1_tsd_pstate_ie => [:fls1, :tsd_pstate_ie]
  port :fls1_tsd_pstate_am => [:fls1, :tsd_pstate_am]
  port :fls1_tsd_itlb_bypass => [:fls1, :tsd_itlb_bypass]
  port :tsd1_mrqr_exc_ => [:fls1, :tsd_mrqr_exc_]
  port :tsd1_dqr_exc_ => [:fls1, :tsd_dqr_exc_]
  port :fls1_asi_check_qr_exc => [:fls1, :asi_check_qr_exc]
  port :fls1_dfd_fls_desr_f => [:fls1, :dfd_fls_desr_f]
  port :fls1_dfd_fls_desr_s => [:fls1, :dfd_fls_desr_s]
  port :fls1_ras_precise_error => [:fls1, :ras_precise_error]
  port :fls1_ras_disrupting_error => [:fls1, :ras_disrupting_error]
  port :fls1_ras_deferred_error => [:fls1, :ras_deferred_error]
  port [:fls1, :scan_out] => :fls1_scanout
  port [:fls1, :wmr_scan_out] => :fls1_wmr_scanout
  port [:fls1, :fls_spc_hardstop_request] => :fls1_spc_hardstop_request
  port [:fls1, :fls_spc_softstop_request] => :fls1_spc_softstop_request
  port [:fls1, :fls_spc_trigger_pulse] => :fls1_spc_trigger_pulse
  port [:fls1, :tlu_dbg_instr_cmt_grp] => :fls1_tlu_dbg_instr_cmt_grp
  port [:fls1, :tlu_flush_ifu] => :fls1_tlu_flush_ifu
  port [:fls1, :tlu_flush_exu_b] => :fls1_tlu_flush_exu_b
  port [:fls1, :tlu_flush_lsu_b] => :tlu_flush_lsu_b
  port [:fls1, :tlu_flush_fgu_b] => :tlu_flush_fgu_b
  port [:fls1, :tlu_flush_pmu_b] => :fls1_tlu_flush_pmu_b
  port [:fls1, :tlu_flush_pmu_w] => :fls1_tlu_flush_pmu_w
  port [:fls1, :tlu_load_i_tag_access_p] => :fls1_tlu_load_i_tag_access_p
  port [:fls1, :tlu_load_i_tag_access_n] => :fls1_tlu_load_i_tag_access_n
  port [:fls1, :tlu_load_d_tag_access] => :fls1_tlu_load_d_tag_access
  port [:fls1, :tlu_load_d_tag_access_r] => :fls1_tlu_load_d_tag_access_r
  port [:fls1, :fls_flush_lsu_b] => :fls1_flush_lsu_b_unused
  port [:fls1, :fls_flush_fgu_b] => :fls1_flush_fgu_b_unused
  port [:fls1, :fls_pc_is_npc] => :fls1_pc_is_npc
  port [:fls1, :fls_tid_d] => :fls1_fls_tid_d
  port [:fls1, :fls_tid_dec_b] => :fls1_fls_tid_dec_b
  port [:fls1, :fls_tid_dec_w] => :fls1_fls_tid_dec_w
  port [:fls1, :fls_pc_sel_npc] => :fls1_fls_pc_sel_npc
  port [:fls1, :fls_pc_sel_npc_plus_4] => :fls1_fls_pc_sel_npc_plus_4
  port [:fls1, :fls_npc_sel_npc_plus_4] => :fls1_fls_npc_sel_npc_plus_4
  port [:fls1, :fls_npc_sel_npc_plus_8] => :fls1_fls_npc_sel_npc_plus_8
  port [:fls1, :fls_npc_sel_target] => :fls1_fls_npc_sel_target
  port [:fls1, :fls_npc_b_sel_npc] => :fls1_npc_b_sel_npc
  port [:fls1, :fls_pstate_am_d_] => :fls1_fls_pstate_am_d_
  port [:fls1, :fls_pstate_am_b_] => :fls1_fls_pstate_am_b_
  port [:fls1, :fls_pstate_am_w_] => :fls1_fls_pstate_am_w_
  port [:fls1, :fls_lsu_inst_w] => :fls1_lsu_inst_w
  port [:fls1, :fls_dfd_lsu_inst_b] => :fls1_dfd_lsu_inst_b
  port [:fls1, :fls_wstate0] => :fls1_fls_wstate0
  port [:fls1, :fls_wstate1] => :fls1_fls_wstate1
  port [:fls1, :fls_wstate2] => :fls1_fls_wstate2
  port [:fls1, :fls_wstate3] => :fls1_fls_wstate3
  port [:fls1, :fls_tcc_number_0] => :fls1_fls_tcc_number_0
  port [:fls1, :fls_tcc_number_1] => :fls1_fls_tcc_number_1
  port [:fls1, :fls_tcc_number_2] => :fls1_fls_tcc_number_2
  port [:fls1, :fls_tcc_number_3] => :fls1_fls_tcc_number_3
  port [:fls1, :fls_tid_dec_w_in] => :fls1_fls_tid_dec_w_in
  port [:fls1, :fls_por_request] => :fls1_fls_por_request
  port [:fls1, :fls_xir_request] => :fls1_fls_xir_request
  port [:fls1, :fls_ivt_request] => :fls1_fls_ivt_request
  port [:fls1, :fls_sir_request] => :fls1_fls_sir_request
  port [:fls1, :fls_itm_request] => :fls1_fls_itm_request
  port [:fls1, :fls_iln_request] => :fls1_fls_iln_request
  port [:fls1, :fls_hst_request] => :fls1_fls_hst_request
  port [:fls1, :fls_tlz_request] => :fls1_fls_tlz_request
  port [:fls1, :fls_sma_request] => :fls1_fls_sma_request
  port [:fls1, :fls_cwq_request] => :fls1_fls_cwq_request
  port [:fls1, :fls_ade_request] => :fls1_fls_ade_request
  port [:fls1, :fls_iae_request] => :fls1_fls_iae_request
  port [:fls1, :fls_ipe_request] => :fls1_fls_ipe_request
  port [:fls1, :fls_ipv_request] => :fls1_fls_ipv_request
  port [:fls1, :fls_inp_request] => :fls1_fls_inp_request
  port [:fls1, :fls_iar_request] => :fls1_fls_iar_request
  port [:fls1, :fls_irr_request] => :fls1_fls_irr_request
  port [:fls1, :fls_mar_request] => :fls1_fls_mar_request
  port [:fls1, :fls_mrr_request] => :fls1_fls_mrr_request
  port [:fls1, :fls_pro_request] => :fls1_fls_pro_request
  port [:fls1, :fls_ill_request] => :fls1_fls_ill_request
  port [:fls1, :fls_don_request] => :fls1_fls_don_request
  port [:fls1, :fls_ret_request] => :fls1_fls_ret_request
  port [:fls1, :fls_fpd_request] => :fls1_fls_fpd_request
  port [:fls1, :fls_snn_request] => :fls1_fls_snn_request
  port [:fls1, :fls_sno_request] => :fls1_fls_sno_request
  port [:fls1, :fls_fnn_request] => :fls1_fls_fnn_request
  port [:fls1, :fls_fno_request] => :fls1_fls_fno_request
  port [:fls1, :fls_clw_request] => :fls1_fls_clw_request
  port [:fls1, :fls_dtm_request] => :fls1_fls_dtm_request
  port [:fls1, :fls_ldf_request] => :fls1_fls_ldf_request
  port [:fls1, :fls_stf_request] => :fls1_fls_stf_request
  port [:fls1, :fls_dap_request] => :fls1_fls_dap_request
  port [:fls1, :fls_vaw_request] => :fls1_fls_vaw_request
  port [:fls1, :fls_iaw_request] => :fls1_fls_iaw_request
  port [:fls1, :fls_paw_request] => :fls1_fls_paw_request
  port [:fls1, :fls_maa_request] => :fls1_fls_maa_request
  port [:fls1, :fls_fpe_request] => :fls1_fls_fpe_request
  port [:fls1, :fls_fei_request] => :fls1_fls_fei_request
  port [:fls1, :fls_fof_request] => :fls1_fls_fof_request
  port [:fls1, :fls_pra_request] => :fls1_fls_pra_request
  port [:fls1, :fls_dia_request] => :fls1_fls_dia_request
  port [:fls1, :fls_ups_request] => :fls1_fls_ups_request
  port [:fls1, :fls_dpv_request] => :fls1_fls_dpv_request
  port [:fls1, :fls_dnc_request] => :fls1_fls_dnc_request
  port [:fls1, :fls_dnf_request] => :fls1_fls_dnf_request
  port [:fls1, :fls_dso_request] => :fls1_fls_dso_request
  port [:fls1, :fls_tof_request] => :fls1_fls_tof_request
  port [:fls1, :fls_dbz_request] => :fls1_fls_dbz_request
  port [:fls1, :fls_tcc_request] => :fls1_fls_tcc_request
  port [:fls1, :fls_dae_request] => :fls1_fls_dae_request
  port [:fls1, :fls_lsr_request] => :fls1_fls_lsr_request
  port [:fls1, :fls_irt_request] => :fls1_fls_irt_request
  port [:fls1, :fls_drt_request] => :fls1_fls_drt_request
  port [:fls1, :fls_pmu_request] => :fls1_fls_pmu_request
  port [:fls1, :fls_mqr_request] => :fls1_fls_mqr_request
  port [:fls1, :fls_dqr_request] => :fls1_fls_dqr_request
  port [:fls1, :fls_rqr_request] => :fls1_fls_rqr_request
  port [:fls1, :fls_idl_request] => :fls1_fls_idl_request
  port [:fls1, :fls_res_request] => :fls1_fls_res_request
  port [:fls1, :fls_ssr_request] => :fls1_fls_ssr_request
  port [:fls1, :fls_ssc_request] => :fls1_fls_ssc_request
  port [:fls1, :fls_nns_request] => :fls1_fls_nns_request
  port [:fls1, :fls_ime_request] => :fls1_fls_ime_request
  port [:fls1, :fls_dme_request] => :fls1_fls_dme_request
  port [:fls1, :fls_eer_request] => :fls1_fls_eer_request
  port [:fls1, :fls_icp_request] => :fls1_fls_icp_request
  port [:fls1, :fls_ftt_request] => :fls1_fls_ftt_request
  port [:fls1, :fls_ibp_request] => :fls1_fls_ibp_request
  port [:fls1, :fls_tct_request] => :fls1_fls_tct_request
  port [:fls1, :fls_ref_request] => :fls1_fls_ref_request
  port [:fls1, :fls_ipe_dme_request] => :fls1_fls_ipe_dme_request
  port [:fls1, :fls_pc_valid] => :fls1_fls_pc_valid
  port [:fls1, :fls_load_dsfar] => :fls1_fls_load_dsfar
  port [:fls1, :fls_irf_cecc_b] => :fls1_fls_irf_cecc_b
  port [:fls1, :fls_irf_uecc_b] => :fls1_fls_irf_uecc_b
  port [:fls1, :fls_kill_irf_ecc_w] => :fls1_fls_kill_irf_ecc_w
  port [:fls1, :fls_cwp0] => :fls1_fls_cwp0
  port [:fls1, :fls_cwp1] => :fls1_fls_cwp1
  port [:fls1, :fls_cwp2] => :fls1_fls_cwp2
  port [:fls1, :fls_cwp3] => :fls1_fls_cwp3
  port [:fls1, :fls_core_running] => :fls1_fls_core_running
  port [:fls1, :fls_ss_request] => :fls_ss_request_unused
  port [:fls1, :fls_pct_pc_en] => :fls1_fls_pct_pc_en
  port [:fls1, :fls_pct_npc_en] => :fls1_fls_pct_npc_en
  port [:fls1, :fls_trl_l1en] => :fls1_fls_trl_l1en
  port [:fls1, :fls_npc_if_cnt_eq_1_d] => :fls1_fls_npc_if_cnt_eq_1_d
  port [:fls1, :fls_npc_if_cnt_eq_2_d] => :fls1_fls_npc_if_cnt_eq_2_d
  port [:fls1, :fls_npc_if_cnt_eq_3_d] => :fls1_fls_npc_if_cnt_eq_3_d
  port [:fls1, :fls_flush] => :fls1_fls_flush
  port [:fls1, :fls_disrupting_flush_w] => :fls1_fls_disrupting_flush_w
  port [:fls1, :fls_f_cecc_w] => :fls_f_cecc_w_unused
  port [:fls1, :fls_f_uecc_w] => :fls_f_uecc_w_unused
  port [:fls1, :fls_ss_update_pc_w] => :fls1_fls_ss_update_pc_w
  port [:fls1, :tlu_iht_request] => :fls1_tlu_iht_request
  port [:fls1, :tlu_dht_request] => :fls1_tlu_dht_request
  port [:fls1, :tlu_itlb_bypass_e] => :fls1_tlu_itlb_bypass_e
  port [:fls1, :tlu_tag_access_tid_b] => :fls1_tlu_tag_access_tid_b
  port [:fls1, :tlu_i_tag_access_b] => :tlu_i_tag_access_1_b
  port [:fls1, :tlu_d_tag_access_b] => :tlu_d_tag_access_1_b
  port [:fls1, :tlu_retry_state] => :fls1_tlu_retry_state
  port [:fls1, :tlu_halted] => :fls1_tlu_halted

  instance :pct0, TluPctDp
  port :l2clk => [:pct0, :l2clk]
  port :pct0_scanin => [:pct0, :scan_in]
  port :tcu_pce_ov => [:pct0, :tcu_pce_ov]
  port :spc_aclk => [:pct0, :spc_aclk]
  port :spc_bclk => [:pct0, :spc_bclk]
  port :tcu_scan_en => [:pct0, :tcu_scan_en]
  port :tcu_dectest => [:pct0, :tcu_dectest]
  port :tcu_muxtest => [:pct0, :tcu_muxtest]
  port :tcu_scan_en_wmr => [:pct0, :tcu_scan_en_wmr]
  port :spc_aclk_wmr => [:pct0, :spc_aclk_wmr]
  port :pct0_wmr_scanin => [:pct0, :wmr_scan_in]
  port :tcu_wmr_vec_mask => [:pct0, :tcu_wmr_vec_mask]
  port :pct0_dec_flush_b => [:pct0, :dec_flush_b]
  port :dec_inst0_cnt => [:pct0, :dec_inst_cnt]
  port :pct0_dec_raw_pick_p => [:pct0, :dec_raw_pick_p]
  port :tic_exu_address0_m => [:pct0, :exu_address_m]
  port :pct0_exu_oor_va_m => [:pct0, :exu_oor_va_m]
  port :mmu_itte_tag_data => [:pct0, :mmu_itte_tag_data]
  port :pct0_asi_rd_pc => [:pct0, :asi_rd_pc]
  port :asi_rd_iaw => [:pct0, :asi_rd_iaw]
  port :pct0_asi_wr_iaw => [:pct0, :asi_wr_iaw]
  port :pct0_asi_wr_data => [:pct0, :asi_wr_data]
  port :fls0_tid_dec_b => [:pct0, :fls_tid_dec_b]
  port :fls0_tid_dec_w => [:pct0, :fls_tid_dec_w]
  port :pct0_fls_pc_sel_npc => [:pct0, :fls_pc_sel_npc]
  port :pct0_fls_pc_sel_npc_plus_4 => [:pct0, :fls_pc_sel_npc_plus_4]
  port :pct0_fls_npc_sel_npc_plus_4 => [:pct0, :fls_npc_sel_npc_plus_4]
  port :pct0_fls_npc_sel_npc_plus_8 => [:pct0, :fls_npc_sel_npc_plus_8]
  port :pct0_fls_npc_sel_target => [:pct0, :fls_npc_sel_target]
  port :fls0_npc_b_sel_npc => [:pct0, :fls_npc_b_sel_npc]
  port :fls0_pc_is_npc => [:pct0, :fls_pc_is_npc]
  port :pct0_fls_pstate_am_d_ => [:pct0, :fls_pstate_am_d_]
  port :pct0_fls_pstate_am_b_ => [:pct0, :fls_pstate_am_b_]
  port :pct0_fls_pstate_am_w_ => [:pct0, :fls_pstate_am_w_]
  port :fls0_npc_if_cnt_eq_1_d => [:pct0, :fls_npc_if_cnt_eq_1_d]
  port :fls0_npc_if_cnt_eq_2_d => [:pct0, :fls_npc_if_cnt_eq_2_d]
  port :fls0_npc_if_cnt_eq_3_d => [:pct0, :fls_npc_if_cnt_eq_3_d]
  port :pct0_fls_pct_pc_en => [:pct0, :fls_pct_pc_en]
  port :pct0_fls_pct_npc_en => [:pct0, :fls_pct_npc_en]
  port :pct0_trl_pc_sel_trap_pc => [:pct0, :trl_pc_sel_trap_pc]
  port :pct0_trl_npc_sel_trap_npc => [:pct0, :trl_npc_sel_trap_npc]
  port :pct0_trl_npc_sel_tnpc => [:pct0, :trl_npc_sel_tnpc]
  port :trl0_trap_type => [:pct0, :trl_trap_type]
  port :trl0_pc_thread_sel => [:pct0, :trl_pc_thread_sel]
  port :pct0_trl_pc_pstate_am_ => [:pct0, :trl_pc_pstate_am_]
  port :pct0_trl_pc_sel_pc => [:pct0, :trl_pc_sel_pc]
  port :pct0_trl_pc_sel_npc => [:pct0, :trl_pc_sel_npc]
  port :pct0_trl_pc_sel_trap => [:pct0, :trl_pc_sel_trap]
  port :pct0_trl_pc_sel_reset => [:pct0, :trl_pc_sel_reset]
  port :pct0_trl_pc_done => [:pct0, :trl_pc_done]
  port :pct0_trl_pc_retry => [:pct0, :trl_pc_retry]
  port :pct0_trl_pc_tte => [:pct0, :trl_pc_tte]
  port :pct0_trl_pct_trap_pc_en => [:pct0, :trl_pct_trap_pc_en]
  port :pct0_trl_pct_tnpc_en => [:pct0, :trl_pct_tnpc_en]
  port :tsd0_tba => [:pct0, :tsd_tba]
  port :tsd0_tpc => [:pct0, :tsd_tpc]
  port :pct0_tsd_tpc_oor_va => [:pct0, :tsd_tpc_oor_va]
  port :tsd0_tnpc => [:pct0, :tsd_tnpc]
  port :pct0_tsd_tnpc_oor_va => [:pct0, :tsd_tnpc_oor_va]
  port :pct0_tsd_tnpc_nonseq => [:pct0, :tsd_tnpc_nonseq]
  port :tsd0_asi_data_ => [:pct0, :tsd_asi_data_]
  port :pct0_tsd_pstate_am => [:pct0, :tsd_pstate_am]
  port [:pct0, :scan_out] => :pct0_scanout
  port [:pct0, :wmr_scan_out] => :pct0_wmr_scanout
  port [:pct0, :pct_asi_data] => :pct0_pct_asi_data
  port [:pct0, :pct_npc_0_w] => :pct0_pct_npc_0_w
  port [:pct0, :pct_npc_1_w] => :pct0_pct_npc_1_w
  port [:pct0, :pct_npc_2_w] => :pct0_pct_npc_2_w
  port [:pct0, :pct_npc_3_w] => :pct0_pct_npc_3_w
  port [:pct0, :pct_tsa_pc] => :pct0_pct_tsa_pc
  port [:pct0, :pct_tsa_pc_oor_va] => :pct0_pct_tsa_pc_oor_va
  port [:pct0, :pct_tsa_npc] => :pct0_pct_tsa_npc
  port [:pct0, :pct_tsa_npc_oor_va] => :pct0_pct_tsa_npc_oor_va
  port [:pct0, :pct_tsa_npc_nonseq] => :pct0_pct_tsa_npc_nonseq
  port [:pct0, :pct_npc_is_nonseq] => :pct0_pct_npc_is_nonseq
  port [:pct0, :pct_pc_oor_va_e] => :pct0_pct_pc_oor_va_e
  port [:pct0, :pct_iaw_exc_e] => :pct0_pct_iaw_exc_e
  port [:pct0, :pct_shadow_pc_d] => :pct0_pct_shadow_pc_d
  port [:pct0, :pct_npc_w] => :pct0_pct_npc_w
  port [:pct0, :pct_target_b] => :pct0_pct_target_b
  port [:pct0, :pct_trl_wr_data] => :pct0_pct_trl_wr_data
  port [:pct0, :tsd_pc_w] => :pct0_tsd_pc_w
  port [:pct0, :tlu_pc_d] => :pct0_tlu_pc_d
  port [:pct0, :tlu_pc_w] => :pct0_tlu_pc_w
  port [:pct0, :tlu_trap_pc] => :pct0_tlu_trap_pc

  instance :pct1, TluPctDp
  port :l2clk => [:pct1, :l2clk]
  port :pct1_scanin => [:pct1, :scan_in]
  port :tcu_pce_ov => [:pct1, :tcu_pce_ov]
  port :spc_aclk => [:pct1, :spc_aclk]
  port :spc_bclk => [:pct1, :spc_bclk]
  port :tcu_scan_en => [:pct1, :tcu_scan_en]
  port :tcu_dectest => [:pct1, :tcu_dectest]
  port :tcu_muxtest => [:pct1, :tcu_muxtest]
  port :tcu_scan_en_wmr => [:pct1, :tcu_scan_en_wmr]
  port :spc_aclk_wmr => [:pct1, :spc_aclk_wmr]
  port :pct1_wmr_scanin => [:pct1, :wmr_scan_in]
  port :tcu_wmr_vec_mask => [:pct1, :tcu_wmr_vec_mask]
  port :pct1_dec_flush_b => [:pct1, :dec_flush_b]
  port :dec_inst1_cnt => [:pct1, :dec_inst_cnt]
  port :pct1_dec_raw_pick_p => [:pct1, :dec_raw_pick_p]
  port :tic_exu_address1_m => [:pct1, :exu_address_m]
  port :pct1_exu_oor_va_m => [:pct1, :exu_oor_va_m]
  port :mmu_itte_tag_data => [:pct1, :mmu_itte_tag_data]
  port :pct1_asi_rd_pc => [:pct1, :asi_rd_pc]
  port :asi_rd_iaw => [:pct1, :asi_rd_iaw]
  port :pct1_asi_wr_iaw => [:pct1, :asi_wr_iaw]
  port :pct1_asi_wr_data => [:pct1, :asi_wr_data]
  port :fls1_tid_dec_b => [:pct1, :fls_tid_dec_b]
  port :fls1_tid_dec_w => [:pct1, :fls_tid_dec_w]
  port :pct1_fls_pc_sel_npc => [:pct1, :fls_pc_sel_npc]
  port :pct1_fls_pc_sel_npc_plus_4 => [:pct1, :fls_pc_sel_npc_plus_4]
  port :pct1_fls_npc_sel_npc_plus_4 => [:pct1, :fls_npc_sel_npc_plus_4]
  port :pct1_fls_npc_sel_npc_plus_8 => [:pct1, :fls_npc_sel_npc_plus_8]
  port :pct1_fls_npc_sel_target => [:pct1, :fls_npc_sel_target]
  port :fls1_npc_b_sel_npc => [:pct1, :fls_npc_b_sel_npc]
  port :fls1_pc_is_npc => [:pct1, :fls_pc_is_npc]
  port :pct1_fls_pstate_am_d_ => [:pct1, :fls_pstate_am_d_]
  port :pct1_fls_pstate_am_b_ => [:pct1, :fls_pstate_am_b_]
  port :pct1_fls_pstate_am_w_ => [:pct1, :fls_pstate_am_w_]
  port :fls1_npc_if_cnt_eq_1_d => [:pct1, :fls_npc_if_cnt_eq_1_d]
  port :fls1_npc_if_cnt_eq_2_d => [:pct1, :fls_npc_if_cnt_eq_2_d]
  port :fls1_npc_if_cnt_eq_3_d => [:pct1, :fls_npc_if_cnt_eq_3_d]
  port :pct1_fls_pct_pc_en => [:pct1, :fls_pct_pc_en]
  port :pct1_fls_pct_npc_en => [:pct1, :fls_pct_npc_en]
  port :pct1_trl_pc_sel_trap_pc => [:pct1, :trl_pc_sel_trap_pc]
  port :pct1_trl_npc_sel_trap_npc => [:pct1, :trl_npc_sel_trap_npc]
  port :pct1_trl_npc_sel_tnpc => [:pct1, :trl_npc_sel_tnpc]
  port :trl1_trap_type => [:pct1, :trl_trap_type]
  port :trl1_pc_thread_sel => [:pct1, :trl_pc_thread_sel]
  port :pct1_trl_pc_pstate_am_ => [:pct1, :trl_pc_pstate_am_]
  port :pct1_trl_pc_sel_pc => [:pct1, :trl_pc_sel_pc]
  port :pct1_trl_pc_sel_npc => [:pct1, :trl_pc_sel_npc]
  port :pct1_trl_pc_sel_trap => [:pct1, :trl_pc_sel_trap]
  port :pct1_trl_pc_sel_reset => [:pct1, :trl_pc_sel_reset]
  port :pct1_trl_pc_done => [:pct1, :trl_pc_done]
  port :pct1_trl_pc_retry => [:pct1, :trl_pc_retry]
  port :pct1_trl_pc_tte => [:pct1, :trl_pc_tte]
  port :pct1_trl_pct_trap_pc_en => [:pct1, :trl_pct_trap_pc_en]
  port :pct1_trl_pct_tnpc_en => [:pct1, :trl_pct_tnpc_en]
  port :tsd1_tba => [:pct1, :tsd_tba]
  port :tsd1_tpc => [:pct1, :tsd_tpc]
  port :pct1_tsd_tpc_oor_va => [:pct1, :tsd_tpc_oor_va]
  port :tsd1_tnpc => [:pct1, :tsd_tnpc]
  port :pct1_tsd_tnpc_oor_va => [:pct1, :tsd_tnpc_oor_va]
  port :pct1_tsd_tnpc_nonseq => [:pct1, :tsd_tnpc_nonseq]
  port :tsd1_asi_data_ => [:pct1, :tsd_asi_data_]
  port :pct1_tsd_pstate_am => [:pct1, :tsd_pstate_am]
  port [:pct1, :scan_out] => :pct1_scanout
  port [:pct1, :wmr_scan_out] => :pct1_wmr_scanout
  port [:pct1, :pct_asi_data] => :pct1_pct_asi_data
  port [:pct1, :pct_npc_0_w] => :pct1_pct_npc_0_w
  port [:pct1, :pct_npc_1_w] => :pct1_pct_npc_1_w
  port [:pct1, :pct_npc_2_w] => :pct1_pct_npc_2_w
  port [:pct1, :pct_npc_3_w] => :pct1_pct_npc_3_w
  port [:pct1, :pct_tsa_pc] => :pct1_pct_tsa_pc
  port [:pct1, :pct_tsa_pc_oor_va] => :pct1_pct_tsa_pc_oor_va
  port [:pct1, :pct_tsa_npc] => :pct1_pct_tsa_npc
  port [:pct1, :pct_tsa_npc_oor_va] => :pct1_pct_tsa_npc_oor_va
  port [:pct1, :pct_tsa_npc_nonseq] => :pct1_pct_tsa_npc_nonseq
  port [:pct1, :pct_npc_is_nonseq] => :pct1_pct_npc_is_nonseq
  port [:pct1, :pct_pc_oor_va_e] => :pct1_pct_pc_oor_va_e
  port [:pct1, :pct_iaw_exc_e] => :pct1_pct_iaw_exc_e
  port [:pct1, :pct_shadow_pc_d] => :pct1_pct_shadow_pc_d
  port [:pct1, :pct_npc_w] => :pct1_pct_npc_w
  port [:pct1, :pct_target_b] => :pct1_pct_target_b
  port [:pct1, :pct_trl_wr_data] => :pct1_pct_trl_wr_data
  port [:pct1, :tsd_pc_w] => :pct1_tsd_pc_w
  port [:pct1, :tlu_pc_d] => :pct1_tlu_pc_d
  port [:pct1, :tlu_pc_w] => :pct1_tlu_pc_w
  port [:pct1, :tlu_trap_pc] => :pct1_tlu_trap_pc

  instance :npc, TluNpcDp
  port :pct0_npc_w => [:npc, :pct0_npc_w]
  port :pct1_npc_w => [:npc, :pct1_npc_w]
  port :fls1_lsu_inst_w => [:npc, :fls1_lsu_inst_w]
  port [:npc, :tlu_npc_w] => :npc_tlu_npc_w

  instance :cxi, TluCxiCtl
  port :l2clk => [:cxi, :l2clk]
  port :cxi_scanin => [:cxi, :scan_in]
  port :tcu_pce_ov => [:cxi, :tcu_pce_ov]
  port :spc_aclk => [:cxi, :spc_aclk]
  port :spc_bclk => [:cxi, :spc_bclk]
  port :tcu_scan_en => [:cxi, :tcu_scan_en]
  port :fls_core_running => [:cxi, :fls_core_running]
  port :fls_ss_request => [:cxi, :fls_ss_request]
  port :cxi_lsu_cpx_req => [:cxi, :lsu_cpx_req]
  port :cxi_lsu_cpx_err => [:cxi, :lsu_cpx_err]
  port :cxi_lsu_cpx_sre => [:cxi, :lsu_cpx_sre]
  port :cxi_lsu_cpx_err_thread_id => [:cxi, :lsu_cpx_err_thread_id]
  port :cxi_lsu_cpx_thread_id => [:cxi, :lsu_cpx_thread_id]
  port :l15_spc_valid => [:cxi, :lsu_cpx_valid]
  port :cxi_lsu_cpx_type => [:cxi, :lsu_cpx_type]
  port :cxi_lsu_cpx_vector => [:cxi, :lsu_cpx_vector]
  port :cxi_lsu_cpx_prefetch => [:cxi, :lsu_cpx_prefetch]
  port :lsu_ext_interrupt => [:cxi, :lsu_ext_interrupt]
  port :lsu_ext_int_type => [:cxi, :lsu_ext_int_type]
  port :lsu_ext_int_vec => [:cxi, :lsu_ext_int_vec]
  port :lsu_ext_int_tid => [:cxi, :lsu_ext_int_tid]
  port :trl_ss_complete => [:cxi, :trl_ss_complete]
  port :asi_irl_cleared => [:cxi, :asi_irl_cleared]
  port :cth_irl_cleared => [:cxi, :cth_irl_cleared]
  port :tlu_cerer_l2c_socc => [:cxi, :tlu_cerer_l2c_socc]
  port :tlu_cerer_l2u_socu => [:cxi, :tlu_cerer_l2u_socu]
  port :tlu_cerer_l2nd => [:cxi, :tlu_cerer_l2nd]
  port [:cxi, :scan_out] => :cxi_scanout
  port [:cxi, :cxi_xir] => :cxi_cxi_xir
  port [:cxi, :cxi_ivt] => :cxi_cxi_ivt
  port [:cxi, :cxi_wr_int_dis] => :cxi_cxi_wr_int_dis
  port [:cxi, :cxi_int_dis_vec] => :cxi_cxi_int_dis_vec
  port [:cxi, :cxi_l2_soc_sre] => :cxi_l2_soc_sre
  port [:cxi, :cxi_l2_soc_err_type] => :cxi_cxi_l2_soc_err_type
  port [:cxi, :cxi_l2_soc_tid] => :cxi_cxi_l2_soc_tid
  port [:cxi, :cxi_l2_err] => :cxi_l2_err
  port [:cxi, :cxi_soc_err] => :cxi_soc_err
  port [:cxi, :spc_ss_complete] => :tlu_ss_complete

  instance :cth, TluCthDp
  port :l2clk => [:cth, :l2clk]
  port :cth_scanin => [:cth, :scan_in]
  port :tcu_pce_ov => [:cth, :tcu_pce_ov]
  port :spc_aclk => [:cth, :spc_aclk]
  port :spc_bclk => [:cth, :spc_bclk]
  port :tcu_scan_en => [:cth, :tcu_scan_en]
  port :tcu_dectest => [:cth, :tcu_dectest]
  port :tcu_muxtest => [:cth, :tcu_muxtest]
  port :tcu_scan_en_wmr => [:cth, :tcu_scan_en_wmr]
  port :spc_aclk_wmr => [:cth, :spc_aclk_wmr]
  port :cth_wmr_scanin => [:cth, :wmr_scan_in]
  port :cth_lsu_rngf_cdbus => [:cth, :lsu_rngf_cdbus]
  port :cxi_wr_int_dis => [:cth, :cxi_wr_int_dis]
  port :cxi_int_dis_vec => [:cth, :cxi_int_dis_vec]
  port :asi_wr_int_rec => [:cth, :asi_wr_int_rec]
  port :asi_rd_inc_vec_2 => [:cth, :asi_rd_inc_vec_2]
  port :asi_int_rec_mux_sel_in => [:cth, :asi_int_rec_mux_sel_in]
  port :asi_rd_int_rec => [:cth, :asi_rd_int_rec]
  port :asi_rd_inc_vec => [:cth, :asi_rd_inc_vec]
  port :asi_wr_any_int_rec => [:cth, :asi_wr_any_int_rec]
  port :asi_wr_data_0 => [:cth, :asi_wr_data]
  port :asi_rd_stage_1 => [:cth, :asi_rd_stage_1]
  port :dfd_asi_data => [:cth, :dfd_asi_data]
  port :dfd_asi_desr => [:cth, :dfd_asi_desr]
  port [:cth, :scan_out] => :cth_scanout
  port [:cth, :wmr_scan_out] => :cth_wmr_scanout
  port [:cth, :cth_wr_data] => :cth_cth_wr_data
  port [:cth, :cth_asi_data] => :cth_cth_asi_data
  port [:cth, :cth_irl_cleared] => :cth_cth_irl_cleared

  instance :trl0, TluTrlCtl
  port :l2clk => [:trl0, :l2clk]
  port :trl0_scanin => [:trl0, :scan_in]
  port :tcu_pce_ov => [:trl0, :tcu_pce_ov]
  port :spc_aclk => [:trl0, :spc_aclk]
  port :spc_bclk => [:trl0, :spc_bclk]
  port :tcu_scan_en => [:trl0, :tcu_scan_en]
  port :spc_aclk_wmr => [:trl0, :spc_aclk_wmr]
  port :trl0_wmr_scanin => [:trl0, :wmr_scan_in]
  port :lsu_tlu_pmen => [:trl0, :lsu_tlu_pmen]
  port :tcu_shscanid => [:trl0, :tcu_shscanid]
  port :tcu_ss_mode => [:trl0, :tcu_ss_mode]
  port :tcu_do_mode => [:trl0, :tcu_do_mode]
  port :trl0_thread_group => [:trl0, :thread_group]
  port :mbi_run => [:trl0, :mbi_run]
  port :trl0_ftu_ifu_quiesce => [:trl0, :ftu_ifu_quiesce]
  port :trl0_pku_quiesce => [:trl0, :pku_quiesce]
  port :trl0_exu_tlu_window_block => [:trl0, :exu_tlu_window_block]
  port :trl0_lsu_stb_empty => [:trl0, :lsu_stb_empty]
  port :fgu_fpx_ieee_trap_fw => [:trl0, :fgu_fpx_ieee_trap_fw]
  port :fgu_fpd_ieee_trap_fw => [:trl0, :fgu_fpd_ieee_trap_fw]
  port :fgu_fpx_unfin_fw => [:trl0, :fgu_fpx_unfin_fw]
  port :fgu_fpd_unfin_fw => [:trl0, :fgu_fpd_unfin_fw]
  port :fgu_fpd_idiv0_trap_fw => [:trl0, :fgu_fpd_idiv0_trap_fw]
  port :fgu_fpx_trap_tid_fw => [:trl0, :fgu_fpx_trap_tid_fw]
  port :fgu_fpd_trap_tid_fw => [:trl0, :fgu_fpd_trap_tid_fw]
  port :trl0_mmu_write_itlb => [:trl0, :mmu_write_itlb]
  port :trl0_mmu_reload_done => [:trl0, :mmu_reload_done]
  port :trl0_mmu_i_unauth_access => [:trl0, :mmu_i_unauth_access]
  port :trl0_mmu_i_tsb_miss => [:trl0, :mmu_i_tsb_miss]
  port :trl0_mmu_d_tsb_miss => [:trl0, :mmu_d_tsb_miss]
  port :trl0_mmu_i_tte_outofrange => [:trl0, :mmu_i_tte_outofrange]
  port :trl0_mmu_d_tte_outofrange => [:trl0, :mmu_d_tte_outofrange]
  port :spu_pmu_ma_busy => [:trl0, :spu_pmu_ma_busy]
  port :spu_tlu_cwq_busy => [:trl0, :spu_tlu_cwq_busy]
  port :trl0_spu_tlu_ma_int_req => [:trl0, :spu_tlu_ma_int_req]
  port :fls_wstate0 => [:trl0, :fls_wstate0]
  port :fls_wstate1 => [:trl0, :fls_wstate1]
  port :fls_wstate2 => [:trl0, :fls_wstate2]
  port :fls_wstate3 => [:trl0, :fls_wstate3]
  port :fls_tcc_number_0 => [:trl0, :fls_tcc_number_0]
  port :fls_tcc_number_1 => [:trl0, :fls_tcc_number_1]
  port :fls_tcc_number_2 => [:trl0, :fls_tcc_number_2]
  port :fls_tcc_number_3 => [:trl0, :fls_tcc_number_3]
  port :fls0_tid_d => [:trl0, :fls_tid_d]
  port :trl0_fls_tid_dec_w_in => [:trl0, :fls_tid_dec_w_in]
  port :trl0_fls_por_request => [:trl0, :fls_por_request]
  port :trl0_fls_xir_request => [:trl0, :fls_xir_request]
  port :trl0_fls_ivt_request => [:trl0, :fls_ivt_request]
  port :trl0_fls_sir_request => [:trl0, :fls_sir_request]
  port :trl0_fls_itm_request => [:trl0, :fls_itm_request]
  port :trl0_fls_iln_request => [:trl0, :fls_iln_request]
  port :trl0_fls_hst_request => [:trl0, :fls_hst_request]
  port :trl0_fls_tlz_request => [:trl0, :fls_tlz_request]
  port :trl0_fls_sma_request => [:trl0, :fls_sma_request]
  port :trl0_fls_cwq_request => [:trl0, :fls_cwq_request]
  port :trl0_fls_ade_request => [:trl0, :fls_ade_request]
  port :trl0_fls_iae_request => [:trl0, :fls_iae_request]
  port :trl0_fls_ipe_request => [:trl0, :fls_ipe_request]
  port :trl0_fls_ipv_request => [:trl0, :fls_ipv_request]
  port :trl0_fls_inp_request => [:trl0, :fls_inp_request]
  port :trl0_fls_iar_request => [:trl0, :fls_iar_request]
  port :trl0_fls_irr_request => [:trl0, :fls_irr_request]
  port :trl0_fls_mar_request => [:trl0, :fls_mar_request]
  port :trl0_fls_mrr_request => [:trl0, :fls_mrr_request]
  port :trl0_fls_pro_request => [:trl0, :fls_pro_request]
  port :trl0_fls_ill_request => [:trl0, :fls_ill_request]
  port :trl0_fls_don_request => [:trl0, :fls_don_request]
  port :trl0_fls_ret_request => [:trl0, :fls_ret_request]
  port :trl0_fls_fpd_request => [:trl0, :fls_fpd_request]
  port :trl0_fls_snn_request => [:trl0, :fls_snn_request]
  port :trl0_fls_sno_request => [:trl0, :fls_sno_request]
  port :trl0_fls_fnn_request => [:trl0, :fls_fnn_request]
  port :trl0_fls_fno_request => [:trl0, :fls_fno_request]
  port :trl0_fls_clw_request => [:trl0, :fls_clw_request]
  port :trl0_fls_dtm_request => [:trl0, :fls_dtm_request]
  port :trl0_fls_ldf_request => [:trl0, :fls_ldf_request]
  port :trl0_fls_stf_request => [:trl0, :fls_stf_request]
  port :trl0_fls_dap_request => [:trl0, :fls_dap_request]
  port :trl0_fls_vaw_request => [:trl0, :fls_vaw_request]
  port :trl0_fls_iaw_request => [:trl0, :fls_iaw_request]
  port :trl0_fls_paw_request => [:trl0, :fls_paw_request]
  port :trl0_fls_maa_request => [:trl0, :fls_maa_request]
  port :trl0_fls_fpe_request => [:trl0, :fls_fpe_request]
  port :trl0_fls_fei_request => [:trl0, :fls_fei_request]
  port :trl0_fls_fof_request => [:trl0, :fls_fof_request]
  port :trl0_fls_pra_request => [:trl0, :fls_pra_request]
  port :trl0_fls_dia_request => [:trl0, :fls_dia_request]
  port :trl0_fls_ups_request => [:trl0, :fls_ups_request]
  port :trl0_fls_dpv_request => [:trl0, :fls_dpv_request]
  port :trl0_fls_dnc_request => [:trl0, :fls_dnc_request]
  port :trl0_fls_dnf_request => [:trl0, :fls_dnf_request]
  port :trl0_fls_dso_request => [:trl0, :fls_dso_request]
  port :trl0_fls_tof_request => [:trl0, :fls_tof_request]
  port :trl0_fls_dbz_request => [:trl0, :fls_dbz_request]
  port :trl0_fls_tcc_request => [:trl0, :fls_tcc_request]
  port :trl0_fls_dae_request => [:trl0, :fls_dae_request]
  port :trl0_fls_lsr_request => [:trl0, :fls_lsr_request]
  port :trl0_fls_irt_request => [:trl0, :fls_irt_request]
  port :trl0_fls_drt_request => [:trl0, :fls_drt_request]
  port :trl0_fls_pmu_request => [:trl0, :fls_pmu_request]
  port :trl0_fls_mqr_request => [:trl0, :fls_mqr_request]
  port :trl0_fls_dqr_request => [:trl0, :fls_dqr_request]
  port :trl0_fls_rqr_request => [:trl0, :fls_rqr_request]
  port :trl0_fls_idl_request => [:trl0, :fls_idl_request]
  port :trl0_fls_res_request => [:trl0, :fls_res_request]
  port :trl0_fls_ssr_request => [:trl0, :fls_ssr_request]
  port :trl0_fls_ssc_request => [:trl0, :fls_ssc_request]
  port :trl0_fls_nns_request => [:trl0, :fls_nns_request]
  port :trl0_fls_ime_request => [:trl0, :fls_ime_request]
  port :trl0_fls_dme_request => [:trl0, :fls_dme_request]
  port :trl0_fls_eer_request => [:trl0, :fls_eer_request]
  port :trl0_fls_icp_request => [:trl0, :fls_icp_request]
  port :trl0_fls_ftt_request => [:trl0, :fls_ftt_request]
  port :trl0_fls_ibp_request => [:trl0, :fls_ibp_request]
  port :trl0_fls_tct_request => [:trl0, :fls_tct_request]
  port :trl0_fls_ref_request => [:trl0, :fls_ref_request]
  port :trl0_fls_pc_valid => [:trl0, :fls_pc_valid]
  port :trl0_pmu_tlu_trap_m => [:trl0, :pmu_tlu_trap_m]
  port :trl0_fls_trl_l1en => [:trl0, :fls_trl_l1en]
  port :trl0_fls_core_running => [:trl0, :fls_core_running]
  port :trl0_tlu_flush_ifu => [:trl0, :tlu_flush_ifu]
  port :trl0_pct_npc_is_nonseq => [:trl0, :pct_npc_is_nonseq]
  port :trl0_trlx_itw_wait => [:trl0, :trlx_itw_wait]
  port :trl1_itw_last => [:trl0, :trlx_itw_last]
  port :tsa0_gl => [:trl0, :tsa_gl]
  port :trl0_tsa_tnpc_nonseq => [:trl0, :tsa_tnpc_nonseq]
  port :trl0_tel_tsacu_exc => [:trl0, :tel_tsacu_exc]
  port :trl0_tlu_ceter_de => [:trl0, :tlu_ceter_de]
  port :trl0_tlu_ceter_pscce => [:trl0, :tlu_ceter_pscce]
  port :trl0_tsd_hpstate_red => [:trl0, :tsd_hpstate_red]
  port :trl0_tsd_hpstate_hpriv => [:trl0, :tsd_hpstate_hpriv]
  port :trl0_tsd_hpstate_tlz => [:trl0, :tsd_hpstate_tlz]
  port :trl0_tsd_pstate_ie => [:trl0, :tsd_pstate_ie]
  port :trl0_tsd_pstate_am => [:trl0, :tsd_pstate_am]
  port :trl0_tsd_htstate_hpriv => [:trl0, :tsd_htstate_hpriv]
  port :tic_addr => [:trl0, :tic_addr]
  port :tic_not_valid => [:trl0, :tic_not_valid]
  port :tic_match => [:trl0, :tic_match]
  port :cel_tccd => [:trl0, :cel_tccd]
  port :cel_tcud => [:trl0, :cel_tcud]
  port :asi_tsa_rd_addr => [:trl0, :asi_tsa_rd_addr]
  port :asi_tsa_rd_iqr_ecc => [:trl0, :asi_tsa_rd_iqr_ecc]
  port :asi_tsa_tid => [:trl0, :asi_tsa_tid]
  port :trl0_asi_rd_tl => [:trl0, :asi_rd_tl]
  port :trl0_asi_wr_tl => [:trl0, :asi_wr_tl]
  port :trl0_asi_rd_pil => [:trl0, :asi_rd_pil]
  port :trl0_asi_wr_pil => [:trl0, :asi_wr_pil]
  port :trl0_asi_rd_gl => [:trl0, :asi_rd_gl]
  port :trl0_asi_wr_gl => [:trl0, :asi_wr_gl]
  port :trl0_asi_wr_set_softint => [:trl0, :asi_wr_set_softint]
  port :trl0_asi_wr_clear_softint => [:trl0, :asi_wr_clear_softint]
  port :trl0_asi_rd_softint => [:trl0, :asi_rd_softint]
  port :trl0_asi_wr_softint => [:trl0, :asi_wr_softint]
  port :trl0_asi_rd_hintp => [:trl0, :asi_rd_hintp]
  port :trl0_asi_wr_hintp => [:trl0, :asi_wr_hintp]
  port :pct0_trl_wr_data => [:trl0, :asi_wr_data]
  port :trl0_asi_preempt_trap => [:trl0, :asi_preempt_trap]
  port :trl0_asi_preempt_done_retry => [:trl0, :asi_preempt_done_retry]
  port :trl0_asi_rmw_tsa => [:trl0, :asi_rmw_tsa]
  port :trl0_asi_wr_asireg => [:trl0, :asi_wr_asireg]
  port :trl0_asi_trl_pstate_en => [:trl0, :asi_trl_pstate_en]
  port :asi_mbist_addr => [:trl0, :asi_mbist_addr]
  port :trl0_asi_mbist_tsa_rd_en => [:trl0, :asi_mbist_tsa_rd_en]
  port :trl0_asi_mbist_tsa_wr_en => [:trl0, :asi_mbist_tsa_wr_en]
  port [:trl0, :scan_out] => :trl0_scanout
  port [:trl0, :wmr_scan_out] => :trl0_wmr_scanout
  port [:trl0, :spc_core_running_status] => :trl0_spc_core_running_status
  port [:trl0, :trl_core_running_status] => :trl0_trl_core_running_status
  port [:trl0, :trl_pil_mask_15] => :trl0_trl_pil_mask_15
  port [:trl0, :trl_iln_exc] => :trl0_trl_iln_exc
  port [:trl0, :trl_hstick_match] => :trl0_trl_hstick_match
  port [:trl0, :trl_unhalt_] => :trl0_trl_unhalt_
  port [:trl0, :trl_tlz_exc] => :trl0_trl_tlz_exc
  port [:trl0, :trl_nns_exc] => :trl0_trl_nns_exc
  port [:trl0, :trl_ssc_exc] => :trl0_trl_ssc_exc
  port [:trl0, :trl_take_sma] => :trl0_take_sma
  port [:trl0, :trl_take_cwq] => :trl0_take_cwq
  port [:trl0, :trl_take_xir] => :trl0_take_xir
  port [:trl0, :trl_take_ftt] => :trl0_take_ftt
  port [:trl0, :trl_pc_sel_trap_pc] => :trl0_trl_pc_sel_trap_pc
  port [:trl0, :trl_npc_sel_trap_npc] => :trl0_trl_npc_sel_trap_npc
  port [:trl0, :trl_npc_sel_tnpc] => :trl0_trl_npc_sel_tnpc
  port [:trl0, :trl_invalidate_pc] => :trl0_trl_invalidate_pc
  port [:trl0, :trl_invalidate_npc] => :trl0_trl_invalidate_npc
  port [:trl0, :trl_trap_type] => :trl0_trl_trap_type
  port [:trl0, :trl_tsa_trap_type] => :trl0_trl_tsa_trap_type
  port [:trl0, :trl_asireg_sel] => :trl0_trl_asireg_sel
  port [:trl0, :trl_asireg_en] => :trl0_asireg_en
  port [:trl0, :trl_thread_sel] => :trl0_trl_thread_sel
  port [:trl0, :trl_tba_sel] => :trl0_trl_tba_sel
  port [:trl0, :trl_pstate_thread_sel] => :trl0_trl_pstate_thread_sel
  port [:trl0, :trl_don_ret_pstate_sel] => :trl0_trl_don_ret_pstate_sel
  port [:trl0, :trl_pstate_en] => :trl0_pstate_en
  port [:trl0, :trl_pc_thread_sel] => :trl0_trl_pc_thread_sel
  port [:trl0, :trl_pc_pstate_am_] => :trl0_trl_pc_pstate_am_
  port [:trl0, :trl_pc_sel_pc] => :trl0_trl_pc_sel_pc
  port [:trl0, :trl_pc_sel_npc] => :trl0_trl_pc_sel_npc
  port [:trl0, :trl_pc_sel_trap] => :trl0_trl_pc_sel_trap
  port [:trl0, :trl_pc_sel_reset] => :trl0_trl_pc_sel_reset
  port [:trl0, :trl_pc_done] => :trl0_trl_pc_done
  port [:trl0, :trl_pc_retry] => :trl0_trl_pc_retry
  port [:trl0, :trl_pc_tte] => :trl0_trl_pc_tte
  port [:trl0, :trl_pct_trap_pc_en] => :trl0_trl_pct_trap_pc_en
  port [:trl0, :trl_pct_tnpc_en] => :trl0_trl_pct_tnpc_en
  port [:trl0, :trl_stay_in_priv] => :trl0_trl_stay_in_priv
  port [:trl0, :trl_reset_trap] => :trl0_trl_reset_trap
  port [:trl0, :trl_other_trap] => :trl0_trl_other_trap
  port [:trl0, :trl_tl_gt_0] => :trl0_trl_tl_gt_0
  port [:trl0, :trl_tl_eq_0] => :trl0_trl_tl_eq_0
  port [:trl0, :trl_tsa_wr_en] => :trl0_trl_tsa_wr_en
  port [:trl0, :trl_tsa_rd_en] => :trl0_trl_tsa_rd_en
  port [:trl0, :trl_tsa_wr_addr] => :trl0_trl_tsa_wr_addr
  port [:trl0, :trl_tsa_rd_addr] => :trl0_trl_tsa_rd_addr
  port [:trl0, :trl_save_tsa] => :trl0_save_tsa
  port [:trl0, :trl_tsd_tsa_en] => :trl0_tsd_tsa_en
  port [:trl0, :trl_tsd_tsa_wd_en] => :trl0_tsd_tsa_wd_en
  port [:trl0, :trl_capture_ss] => :trl0_capture_ss
  port [:trl0, :trl_rmw_tsa] => :trl0_rmw_tsa
  port [:trl0, :trl_tsa_gl] => :trl0_trl_tsa_gl
  port [:trl0, :trl_asi_data] => :trl0_trl_asi_data
  port [:trl0, :trl_ss_complete] => :trl0_trl_ss_complete
  port [:trl0, :trl_itw_wait] => :trl0_itw_wait
  port [:trl0, :trl_itw_last] => :trl0_itw_last
  port [:trl0, :trl_shscanid] => :trl0_trl_shscanid
  port [:trl0, :trl_shscanid_2] => :trl0_shscanid_2
  port [:trl0, :trl_shadow_tl] => :trl0_trl_shadow_tl
  port [:trl0, :trl_tl_for_tt] => :trl0_trl_tl_for_tt
  port [:trl0, :trl_fls_npc_en] => :trl0_trl_fls_npc_en
  port [:trl0, :trl_tel_en] => :trl0_trl_tel_en
  port [:trl0, :trl_trap_taken] => :trl0_trl_trap_taken
  port [:trl0, :trl_gl0] => :trl0_trl_gl0
  port [:trl0, :trl_gl1] => :trl0_trl_gl1
  port [:trl0, :trl_gl2] => :trl0_trl_gl2
  port [:trl0, :trl_gl3] => :trl0_trl_gl3
  port [:trl0, :trl_tsacu_en_in] => :trl0_trl_tsacu_en_in
  port [:trl0, :tlu_tsa_index] => :trl0_tlu_tsa_index
  port [:trl0, :tlu_tccd] => :trl0_tlu_tccd
  port [:trl0, :tlu_tcud] => :trl0_tlu_tcud
  port [:trl0, :tlu_tca_index] => :trl0_tlu_tca_index
  port [:trl0, :tlu_window_block] => :trl0_tlu_window_block
  port [:trl0, :tlu_trap_pc_valid] => :tlu_trap_pc_0_valid
  port [:trl0, :tlu_retry] => :trl0_tlu_retry
  port [:trl0, :tlu_ifu_invalidate] => :trl0_tlu_ifu_invalidate
  port [:trl0, :tlu_trap_tid] => :trl0_tlu_trap_tid
  port [:trl0, :tlu_itlb_reload] => :trl0_tlu_itlb_reload
  port [:trl0, :tlu_ccr_cwp_valid] => :tlu_ccr_cwp_0_valid
  port [:trl0, :tlu_ccr_cwp_tid] => :trl0_tlu_ccr_cwp_tid
  port [:trl0, :tlu_asi_valid] => :tlu_asi_0_valid
  port [:trl0, :tlu_asi_tid] => :trl0_tlu_asi_tid
  port [:trl0, :tlu_gl0] => :trl0_tlu_gl0
  port [:trl0, :tlu_gl1] => :trl0_tlu_gl1
  port [:trl0, :tlu_gl2] => :trl0_tlu_gl2
  port [:trl0, :tlu_gl3] => :trl0_tlu_gl3
  port [:trl0, :tlu_tl_gt_0] => :trl0_tlu_tl_gt_0
  port [:trl0, :tlu_mmu_tl_gt_0] => :trl0_tlu_mmu_tl_gt_0
  port [:trl0, :tlu_release_tte] => :trl0_tlu_release_tte
  port [:trl0, :tlu_lsu_clear_ctl_reg_] => :trl0_tlu_lsu_clear_ctl_reg_
  port [:trl0, :tlu_pmu_trap_taken] => :trl0_tlu_pmu_trap_taken
  port [:trl0, :tlu_pmu_trap_mask_e] => :trl0_tlu_pmu_trap_mask_e

  instance :trl1, TluTrlCtl
  port :l2clk => [:trl1, :l2clk]
  port :trl1_scanin => [:trl1, :scan_in]
  port :tcu_pce_ov => [:trl1, :tcu_pce_ov]
  port :spc_aclk => [:trl1, :spc_aclk]
  port :spc_bclk => [:trl1, :spc_bclk]
  port :tcu_scan_en => [:trl1, :tcu_scan_en]
  port :spc_aclk_wmr => [:trl1, :spc_aclk_wmr]
  port :trl1_wmr_scanin => [:trl1, :wmr_scan_in]
  port :lsu_tlu_pmen => [:trl1, :lsu_tlu_pmen]
  port :tcu_shscanid => [:trl1, :tcu_shscanid]
  port :tcu_ss_mode => [:trl1, :tcu_ss_mode]
  port :tcu_do_mode => [:trl1, :tcu_do_mode]
  port :trl1_thread_group => [:trl1, :thread_group]
  port :mbi_run => [:trl1, :mbi_run]
  port :trl1_ftu_ifu_quiesce => [:trl1, :ftu_ifu_quiesce]
  port :trl1_pku_quiesce => [:trl1, :pku_quiesce]
  port :trl1_exu_tlu_window_block => [:trl1, :exu_tlu_window_block]
  port :trl1_lsu_stb_empty => [:trl1, :lsu_stb_empty]
  port :fgu_fpx_ieee_trap_fw => [:trl1, :fgu_fpx_ieee_trap_fw]
  port :fgu_fpd_ieee_trap_fw => [:trl1, :fgu_fpd_ieee_trap_fw]
  port :fgu_fpx_unfin_fw => [:trl1, :fgu_fpx_unfin_fw]
  port :fgu_fpd_unfin_fw => [:trl1, :fgu_fpd_unfin_fw]
  port :fgu_fpd_idiv0_trap_fw => [:trl1, :fgu_fpd_idiv0_trap_fw]
  port :fgu_fpx_trap_tid_fw => [:trl1, :fgu_fpx_trap_tid_fw]
  port :fgu_fpd_trap_tid_fw => [:trl1, :fgu_fpd_trap_tid_fw]
  port :trl1_mmu_write_itlb => [:trl1, :mmu_write_itlb]
  port :trl1_mmu_reload_done => [:trl1, :mmu_reload_done]
  port :trl1_mmu_i_unauth_access => [:trl1, :mmu_i_unauth_access]
  port :trl1_mmu_i_tsb_miss => [:trl1, :mmu_i_tsb_miss]
  port :trl1_mmu_d_tsb_miss => [:trl1, :mmu_d_tsb_miss]
  port :trl1_mmu_i_tte_outofrange => [:trl1, :mmu_i_tte_outofrange]
  port :trl1_mmu_d_tte_outofrange => [:trl1, :mmu_d_tte_outofrange]
  port :spu_pmu_ma_busy => [:trl1, :spu_pmu_ma_busy]
  port :spu_tlu_cwq_busy => [:trl1, :spu_tlu_cwq_busy]
  port :trl1_spu_tlu_ma_int_req => [:trl1, :spu_tlu_ma_int_req]
  port :fls_wstate4 => [:trl1, :fls_wstate0]
  port :fls_wstate5 => [:trl1, :fls_wstate1]
  port :fls_wstate6 => [:trl1, :fls_wstate2]
  port :fls_wstate7 => [:trl1, :fls_wstate3]
  port :fls_tcc_number_4 => [:trl1, :fls_tcc_number_0]
  port :fls_tcc_number_5 => [:trl1, :fls_tcc_number_1]
  port :fls_tcc_number_6 => [:trl1, :fls_tcc_number_2]
  port :fls_tcc_number_7 => [:trl1, :fls_tcc_number_3]
  port :fls1_tid_d => [:trl1, :fls_tid_d]
  port :trl1_fls_tid_dec_w_in => [:trl1, :fls_tid_dec_w_in]
  port :trl1_fls_por_request => [:trl1, :fls_por_request]
  port :trl1_fls_xir_request => [:trl1, :fls_xir_request]
  port :trl1_fls_ivt_request => [:trl1, :fls_ivt_request]
  port :trl1_fls_sir_request => [:trl1, :fls_sir_request]
  port :trl1_fls_itm_request => [:trl1, :fls_itm_request]
  port :trl1_fls_iln_request => [:trl1, :fls_iln_request]
  port :trl1_fls_hst_request => [:trl1, :fls_hst_request]
  port :trl1_fls_tlz_request => [:trl1, :fls_tlz_request]
  port :trl1_fls_sma_request => [:trl1, :fls_sma_request]
  port :trl1_fls_cwq_request => [:trl1, :fls_cwq_request]
  port :trl1_fls_ade_request => [:trl1, :fls_ade_request]
  port :trl1_fls_iae_request => [:trl1, :fls_iae_request]
  port :trl1_fls_ipe_request => [:trl1, :fls_ipe_request]
  port :trl1_fls_ipv_request => [:trl1, :fls_ipv_request]
  port :trl1_fls_inp_request => [:trl1, :fls_inp_request]
  port :trl1_fls_iar_request => [:trl1, :fls_iar_request]
  port :trl1_fls_irr_request => [:trl1, :fls_irr_request]
  port :trl1_fls_mar_request => [:trl1, :fls_mar_request]
  port :trl1_fls_mrr_request => [:trl1, :fls_mrr_request]
  port :trl1_fls_pro_request => [:trl1, :fls_pro_request]
  port :trl1_fls_ill_request => [:trl1, :fls_ill_request]
  port :trl1_fls_don_request => [:trl1, :fls_don_request]
  port :trl1_fls_ret_request => [:trl1, :fls_ret_request]
  port :trl1_fls_fpd_request => [:trl1, :fls_fpd_request]
  port :trl1_fls_snn_request => [:trl1, :fls_snn_request]
  port :trl1_fls_sno_request => [:trl1, :fls_sno_request]
  port :trl1_fls_fnn_request => [:trl1, :fls_fnn_request]
  port :trl1_fls_fno_request => [:trl1, :fls_fno_request]
  port :trl1_fls_clw_request => [:trl1, :fls_clw_request]
  port :trl1_fls_dtm_request => [:trl1, :fls_dtm_request]
  port :trl1_fls_ldf_request => [:trl1, :fls_ldf_request]
  port :trl1_fls_stf_request => [:trl1, :fls_stf_request]
  port :trl1_fls_dap_request => [:trl1, :fls_dap_request]
  port :trl1_fls_vaw_request => [:trl1, :fls_vaw_request]
  port :trl1_fls_iaw_request => [:trl1, :fls_iaw_request]
  port :trl1_fls_paw_request => [:trl1, :fls_paw_request]
  port :trl1_fls_maa_request => [:trl1, :fls_maa_request]
  port :trl1_fls_fpe_request => [:trl1, :fls_fpe_request]
  port :trl1_fls_fei_request => [:trl1, :fls_fei_request]
  port :trl1_fls_fof_request => [:trl1, :fls_fof_request]
  port :trl1_fls_pra_request => [:trl1, :fls_pra_request]
  port :trl1_fls_dia_request => [:trl1, :fls_dia_request]
  port :trl1_fls_ups_request => [:trl1, :fls_ups_request]
  port :trl1_fls_dpv_request => [:trl1, :fls_dpv_request]
  port :trl1_fls_dnc_request => [:trl1, :fls_dnc_request]
  port :trl1_fls_dnf_request => [:trl1, :fls_dnf_request]
  port :trl1_fls_dso_request => [:trl1, :fls_dso_request]
  port :trl1_fls_tof_request => [:trl1, :fls_tof_request]
  port :trl1_fls_dbz_request => [:trl1, :fls_dbz_request]
  port :trl1_fls_tcc_request => [:trl1, :fls_tcc_request]
  port :trl1_fls_dae_request => [:trl1, :fls_dae_request]
  port :trl1_fls_lsr_request => [:trl1, :fls_lsr_request]
  port :trl1_fls_irt_request => [:trl1, :fls_irt_request]
  port :trl1_fls_drt_request => [:trl1, :fls_drt_request]
  port :trl1_fls_pmu_request => [:trl1, :fls_pmu_request]
  port :trl1_fls_mqr_request => [:trl1, :fls_mqr_request]
  port :trl1_fls_dqr_request => [:trl1, :fls_dqr_request]
  port :trl1_fls_rqr_request => [:trl1, :fls_rqr_request]
  port :trl1_fls_idl_request => [:trl1, :fls_idl_request]
  port :trl1_fls_res_request => [:trl1, :fls_res_request]
  port :trl1_fls_ssr_request => [:trl1, :fls_ssr_request]
  port :trl1_fls_ssc_request => [:trl1, :fls_ssc_request]
  port :trl1_fls_nns_request => [:trl1, :fls_nns_request]
  port :trl1_fls_ime_request => [:trl1, :fls_ime_request]
  port :trl1_fls_dme_request => [:trl1, :fls_dme_request]
  port :trl1_fls_eer_request => [:trl1, :fls_eer_request]
  port :trl1_fls_icp_request => [:trl1, :fls_icp_request]
  port :trl1_fls_ftt_request => [:trl1, :fls_ftt_request]
  port :trl1_fls_ibp_request => [:trl1, :fls_ibp_request]
  port :trl1_fls_tct_request => [:trl1, :fls_tct_request]
  port :trl1_fls_ref_request => [:trl1, :fls_ref_request]
  port :trl1_fls_pc_valid => [:trl1, :fls_pc_valid]
  port :trl1_pmu_tlu_trap_m => [:trl1, :pmu_tlu_trap_m]
  port :trl1_fls_trl_l1en => [:trl1, :fls_trl_l1en]
  port :trl1_fls_core_running => [:trl1, :fls_core_running]
  port :trl1_tlu_flush_ifu => [:trl1, :tlu_flush_ifu]
  port :trl1_pct_npc_is_nonseq => [:trl1, :pct_npc_is_nonseq]
  port :trl0_itw_wait => [:trl1, :trlx_itw_wait]
  port :trl0_itw_last => [:trl1, :trlx_itw_last]
  port :tsa1_gl => [:trl1, :tsa_gl]
  port :trl1_tsa_tnpc_nonseq => [:trl1, :tsa_tnpc_nonseq]
  port :trl1_tel_tsacu_exc => [:trl1, :tel_tsacu_exc]
  port :trl1_tlu_ceter_de => [:trl1, :tlu_ceter_de]
  port :trl1_tlu_ceter_pscce => [:trl1, :tlu_ceter_pscce]
  port :trl1_tsd_hpstate_red => [:trl1, :tsd_hpstate_red]
  port :trl1_tsd_hpstate_hpriv => [:trl1, :tsd_hpstate_hpriv]
  port :trl1_tsd_hpstate_tlz => [:trl1, :tsd_hpstate_tlz]
  port :trl1_tsd_pstate_ie => [:trl1, :tsd_pstate_ie]
  port :trl1_tsd_pstate_am => [:trl1, :tsd_pstate_am]
  port :trl1_tsd_htstate_hpriv => [:trl1, :tsd_htstate_hpriv]
  port :tic_addr => [:trl1, :tic_addr]
  port :tic_not_valid => [:trl1, :tic_not_valid]
  port :tic_match => [:trl1, :tic_match]
  port :cel_tccd => [:trl1, :cel_tccd]
  port :cel_tcud => [:trl1, :cel_tcud]
  port :asi_tsa_rd_addr => [:trl1, :asi_tsa_rd_addr]
  port :asi_tsa_rd_iqr_ecc => [:trl1, :asi_tsa_rd_iqr_ecc]
  port :asi_tsa_tid => [:trl1, :asi_tsa_tid]
  port :trl1_asi_rd_tl => [:trl1, :asi_rd_tl]
  port :trl1_asi_wr_tl => [:trl1, :asi_wr_tl]
  port :trl1_asi_rd_pil => [:trl1, :asi_rd_pil]
  port :trl1_asi_wr_pil => [:trl1, :asi_wr_pil]
  port :trl1_asi_rd_gl => [:trl1, :asi_rd_gl]
  port :trl1_asi_wr_gl => [:trl1, :asi_wr_gl]
  port :trl1_asi_wr_set_softint => [:trl1, :asi_wr_set_softint]
  port :trl1_asi_wr_clear_softint => [:trl1, :asi_wr_clear_softint]
  port :trl1_asi_rd_softint => [:trl1, :asi_rd_softint]
  port :trl1_asi_wr_softint => [:trl1, :asi_wr_softint]
  port :trl1_asi_rd_hintp => [:trl1, :asi_rd_hintp]
  port :trl1_asi_wr_hintp => [:trl1, :asi_wr_hintp]
  port :pct1_trl_wr_data => [:trl1, :asi_wr_data]
  port :trl1_asi_preempt_trap => [:trl1, :asi_preempt_trap]
  port :trl1_asi_preempt_done_retry => [:trl1, :asi_preempt_done_retry]
  port :trl1_asi_rmw_tsa => [:trl1, :asi_rmw_tsa]
  port :trl1_asi_wr_asireg => [:trl1, :asi_wr_asireg]
  port :trl1_asi_trl_pstate_en => [:trl1, :asi_trl_pstate_en]
  port :asi_mbist_addr => [:trl1, :asi_mbist_addr]
  port :trl1_asi_mbist_tsa_rd_en => [:trl1, :asi_mbist_tsa_rd_en]
  port :trl1_asi_mbist_tsa_wr_en => [:trl1, :asi_mbist_tsa_wr_en]
  port [:trl1, :scan_out] => :trl1_scanout
  port [:trl1, :wmr_scan_out] => :trl1_wmr_scanout
  port [:trl1, :spc_core_running_status] => :trl1_spc_core_running_status
  port [:trl1, :trl_core_running_status] => :trl1_trl_core_running_status
  port [:trl1, :trl_pil_mask_15] => :trl1_trl_pil_mask_15
  port [:trl1, :trl_iln_exc] => :trl1_trl_iln_exc
  port [:trl1, :trl_hstick_match] => :trl1_trl_hstick_match
  port [:trl1, :trl_unhalt_] => :trl1_trl_unhalt_
  port [:trl1, :trl_tlz_exc] => :trl1_trl_tlz_exc
  port [:trl1, :trl_nns_exc] => :trl1_trl_nns_exc
  port [:trl1, :trl_ssc_exc] => :trl1_trl_ssc_exc
  port [:trl1, :trl_take_sma] => :trl1_take_sma
  port [:trl1, :trl_take_cwq] => :trl1_take_cwq
  port [:trl1, :trl_take_xir] => :trl1_take_xir
  port [:trl1, :trl_take_ftt] => :trl1_take_ftt
  port [:trl1, :trl_pc_sel_trap_pc] => :trl1_trl_pc_sel_trap_pc
  port [:trl1, :trl_npc_sel_trap_npc] => :trl1_trl_npc_sel_trap_npc
  port [:trl1, :trl_npc_sel_tnpc] => :trl1_trl_npc_sel_tnpc
  port [:trl1, :trl_invalidate_pc] => :trl1_trl_invalidate_pc
  port [:trl1, :trl_invalidate_npc] => :trl1_trl_invalidate_npc
  port [:trl1, :trl_trap_type] => :trl1_trl_trap_type
  port [:trl1, :trl_tsa_trap_type] => :trl1_trl_tsa_trap_type
  port [:trl1, :trl_asireg_sel] => :trl1_trl_asireg_sel
  port [:trl1, :trl_asireg_en] => :trl1_asireg_en
  port [:trl1, :trl_thread_sel] => :trl1_trl_thread_sel
  port [:trl1, :trl_tba_sel] => :trl1_trl_tba_sel
  port [:trl1, :trl_pstate_thread_sel] => :trl1_trl_pstate_thread_sel
  port [:trl1, :trl_don_ret_pstate_sel] => :trl1_trl_don_ret_pstate_sel
  port [:trl1, :trl_pstate_en] => :trl1_pstate_en
  port [:trl1, :trl_pc_thread_sel] => :trl1_trl_pc_thread_sel
  port [:trl1, :trl_pc_pstate_am_] => :trl1_trl_pc_pstate_am_
  port [:trl1, :trl_pc_sel_pc] => :trl1_trl_pc_sel_pc
  port [:trl1, :trl_pc_sel_npc] => :trl1_trl_pc_sel_npc
  port [:trl1, :trl_pc_sel_trap] => :trl1_trl_pc_sel_trap
  port [:trl1, :trl_pc_sel_reset] => :trl1_trl_pc_sel_reset
  port [:trl1, :trl_pc_done] => :trl1_trl_pc_done
  port [:trl1, :trl_pc_retry] => :trl1_trl_pc_retry
  port [:trl1, :trl_pc_tte] => :trl1_trl_pc_tte
  port [:trl1, :trl_pct_trap_pc_en] => :trl1_trl_pct_trap_pc_en
  port [:trl1, :trl_pct_tnpc_en] => :trl1_trl_pct_tnpc_en
  port [:trl1, :trl_stay_in_priv] => :trl1_trl_stay_in_priv
  port [:trl1, :trl_reset_trap] => :trl1_trl_reset_trap
  port [:trl1, :trl_other_trap] => :trl1_trl_other_trap
  port [:trl1, :trl_tl_gt_0] => :trl1_trl_tl_gt_0
  port [:trl1, :trl_tl_eq_0] => :trl1_trl_tl_eq_0
  port [:trl1, :trl_tsa_wr_en] => :trl1_trl_tsa_wr_en
  port [:trl1, :trl_tsa_rd_en] => :trl1_trl_tsa_rd_en
  port [:trl1, :trl_tsa_wr_addr] => :trl1_trl_tsa_wr_addr
  port [:trl1, :trl_tsa_rd_addr] => :trl1_trl_tsa_rd_addr
  port [:trl1, :trl_save_tsa] => :trl1_save_tsa
  port [:trl1, :trl_tsd_tsa_en] => :trl1_tsd_tsa_en
  port [:trl1, :trl_tsd_tsa_wd_en] => :trl1_tsd_tsa_wd_en
  port [:trl1, :trl_capture_ss] => :trl1_capture_ss
  port [:trl1, :trl_rmw_tsa] => :trl1_rmw_tsa
  port [:trl1, :trl_tsa_gl] => :trl1_trl_tsa_gl
  port [:trl1, :trl_asi_data] => :trl1_trl_asi_data
  port [:trl1, :trl_ss_complete] => :trl1_trl_ss_complete
  port [:trl1, :trl_itw_wait] => :trl1_itw_wait_unused
  port [:trl1, :trl_itw_last] => :trl1_itw_last
  port [:trl1, :trl_shscanid] => :trl1_trl_shscanid
  port [:trl1, :trl_shscanid_2] => :trl1_shscanid_2
  port [:trl1, :trl_shadow_tl] => :trl1_trl_shadow_tl
  port [:trl1, :trl_tl_for_tt] => :trl1_trl_tl_for_tt
  port [:trl1, :trl_fls_npc_en] => :trl1_trl_fls_npc_en
  port [:trl1, :trl_tel_en] => :trl1_trl_tel_en
  port [:trl1, :trl_trap_taken] => :trl1_trl_trap_taken
  port [:trl1, :trl_gl0] => :trl1_trl_gl0
  port [:trl1, :trl_gl1] => :trl1_trl_gl1
  port [:trl1, :trl_gl2] => :trl1_trl_gl2
  port [:trl1, :trl_gl3] => :trl1_trl_gl3
  port [:trl1, :trl_tsacu_en_in] => :trl1_trl_tsacu_en_in
  port [:trl1, :tlu_tsa_index] => :trl1_tlu_tsa_index
  port [:trl1, :tlu_tccd] => :trl1_tlu_tccd
  port [:trl1, :tlu_tcud] => :trl1_tlu_tcud
  port [:trl1, :tlu_tca_index] => :trl1_tlu_tca_index
  port [:trl1, :tlu_window_block] => :trl1_tlu_window_block
  port [:trl1, :tlu_trap_pc_valid] => :tlu_trap_pc_1_valid
  port [:trl1, :tlu_retry] => :trl1_tlu_retry
  port [:trl1, :tlu_ifu_invalidate] => :trl1_tlu_ifu_invalidate
  port [:trl1, :tlu_trap_tid] => :trl1_tlu_trap_tid
  port [:trl1, :tlu_itlb_reload] => :trl1_tlu_itlb_reload
  port [:trl1, :tlu_ccr_cwp_valid] => :tlu_ccr_cwp_1_valid
  port [:trl1, :tlu_ccr_cwp_tid] => :trl1_tlu_ccr_cwp_tid
  port [:trl1, :tlu_asi_valid] => :tlu_asi_1_valid
  port [:trl1, :tlu_asi_tid] => :trl1_tlu_asi_tid
  port [:trl1, :tlu_gl0] => :trl1_tlu_gl0
  port [:trl1, :tlu_gl1] => :trl1_tlu_gl1
  port [:trl1, :tlu_gl2] => :trl1_tlu_gl2
  port [:trl1, :tlu_gl3] => :trl1_tlu_gl3
  port [:trl1, :tlu_tl_gt_0] => :trl1_tlu_tl_gt_0
  port [:trl1, :tlu_mmu_tl_gt_0] => :trl1_tlu_mmu_tl_gt_0
  port [:trl1, :tlu_release_tte] => :trl1_tlu_release_tte
  port [:trl1, :tlu_lsu_clear_ctl_reg_] => :trl1_tlu_lsu_clear_ctl_reg_
  port [:trl1, :tlu_pmu_trap_taken] => :trl1_tlu_pmu_trap_taken
  port [:trl1, :tlu_pmu_trap_mask_e] => :trl1_tlu_pmu_trap_mask_e

  instance :teg01, TluEcgDp
  port :teg01_data_in => [:teg01, :data_in]
  port [:teg01, :ecc_out] => :teg01_ecc_out

  instance :teg00, TluEcgDp
  port :teg00_data_in => [:teg00, :data_in]
  port [:teg00, :ecc_out] => :teg00_ecc_out

  instance :tem01, TluEemDp
  port :asi_error_tsau => [:tem01, :asi_error_inject]
  port :asi_error_mask => [:tem01, :asi_error_mask]
  port :asi_mbist_tsa_ecc_in => [:tem01, :asi_mbist_ecc_in]
  port :asi_mbist_run => [:tem01, :asi_mbist_run]
  port :tem01_ecc_in => [:tem01, :ecc_in]
  port [:tem01, :ecc_out] => :tem01_ecc_out

  instance :tem00, TluEemDp
  port :asi_error_tsau => [:tem00, :asi_error_inject]
  port :asi_error_mask => [:tem00, :asi_error_mask]
  port :asi_mbist_tsa_ecc_in => [:tem00, :asi_mbist_ecc_in]
  port :asi_mbist_run => [:tem00, :asi_mbist_run]
  port :tem00_ecc_in => [:tem00, :ecc_in]
  port [:tem00, :ecc_out] => :tem00_ecc_out

  instance :tel0, TluTelDp
  port :l2clk => [:tel0, :l2clk]
  port :tel0_scanin => [:tel0, :scan_in]
  port :tcu_pce_ov => [:tel0, :tcu_pce_ov]
  port :spc_aclk => [:tel0, :spc_aclk]
  port :spc_bclk => [:tel0, :spc_bclk]
  port :tcu_scan_en => [:tel0, :tcu_scan_en]
  port :tel0_trl_tel_en => [:tel0, :trl_tel_en]
  port :tel0_asi_mbist_tel_en => [:tel0, :asi_mbist_tel_en]
  port :ted0_syndrome => [:tel0, :ted_syndrome]
  port :tsa0_ecc => [:tel0, :tsa_ecc]
  port :ted00_cecc_err => [:tel0, :ted0_cecc_err]
  port :ted00_uecc_err => [:tel0, :ted0_uecc_err]
  port :ted00_uecc_err_ => [:tel0, :ted0_uecc_err_]
  port :ted01_cecc_err => [:tel0, :ted1_cecc_err]
  port :ted01_uecc_err => [:tel0, :ted1_uecc_err]
  port :ted01_uecc_err_ => [:tel0, :ted1_uecc_err_]
  port :tel0_trl_tsacu_en_in => [:tel0, :trl_tsacu_en_in]
  port [:tel0, :scan_out] => :tel0_scanout
  port [:tel0, :tel_syndrome] => :tel0_tel_syndrome
  port [:tel0, :tel_ecc] => :tel0_tel_ecc
  port [:tel0, :tel_crit_ecc] => :tel0_tel_crit_ecc
  port [:tel0, :tel_tsac] => :tel0_tsac
  port [:tel0, :tel_tsau] => :tel0_tsau
  port [:tel0, :tel_tsacu_exc] => :tel0_tel_tsacu_exc
  port [:tel0, :tel_tsac_exc] => :tel0_tel_tsac_exc
  port [:tel0, :tel_tsau_exc] => :tel0_tel_tsau_exc

  instance :ted01, TluEcdDp
  port :ted01_data_in => [:ted01, :data_in]
  port :ted01_ecc_in => [:ted01, :ecc_in]
  port :tlu_cerer_tsac => [:ted01, :cerer_ce]
  port :tlu_cerer_tsau => [:ted01, :cerer_ue]
  port [:ted01, :syndrome] => :ted01_syndrome
  port [:ted01, :cecc_err] => :ted01_cecc_err
  port [:ted01, :uecc_err] => :ted01_uecc_err
  port [:ted01, :uecc_err_] => :ted01_uecc_err_

  instance :ted00, TluEcdDp
  port :ted00_data_in => [:ted00, :data_in]
  port :ted00_ecc_in => [:ted00, :ecc_in]
  port :tlu_cerer_tsac => [:ted00, :cerer_ce]
  port :tlu_cerer_tsau => [:ted00, :cerer_ue]
  port [:ted00, :syndrome] => :ted00_syndrome
  port [:ted00, :cecc_err] => :ted00_cecc_err
  port [:ted00, :uecc_err] => :ted00_uecc_err
  port [:ted00, :uecc_err_] => :ted00_uecc_err_

  instance :tsb0, TluTsbDp
  port :teg0_data_in => [:tsb0, :tsb_in]
  port :tsb0_wr_en_in => [:tsb0, :wr_en_in]
  port :tsb0_ecc_error => [:tsb0, :ecc_error]
  port [:tsb0, :tsb_out] => :tsb0_tsb_out
  port [:tsb0, :wr_en_out] => :tsb0_wr_en_out

  instance :tsa0, N2ComDp32x152Cust
  port :trl0_tsa_wr_addr => [:tsa0, :wr_adr]
  port :tsa0_wr_en => [:tsa0, :wr_en]
  port :trl0_tsa_rd_addr => [:tsa0, :rd_adr]
  port :tsa0_rd_en => [:tsa0, :rd_en]
  port :tsa0_din => [:tsa0, :din]
  port [:tsa0, :dout] => :tsa0_dout
  port :l2clk => [:tsa0, :rdclk]
  port :l2clk => [:tsa0, :wrclk]
  port :tsa0_scanin => [:tsa0, :scan_in]
  port :tcu_pce_ov => [:tsa0, :tcu_pce_ov]
  port :spc_aclk => [:tsa0, :tcu_aclk]
  port :spc_bclk => [:tsa0, :tcu_bclk]
  port :tcu_array_wr_inhibit => [:tsa0, :tcu_array_wr_inhibit]
  port :tcu_se_scancollar_in => [:tsa0, :tcu_se_scancollar_in]
  port :bist_clk_mux_sel => [:tsa0, :bist_clk_mux_sel]
  port :rd_pce => [:tsa0, :rd_pce]
  port :wr_pce => [:tsa0, :wr_pce]
  port [:tsa0, :scan_out] => :tsa0_scanout

  instance :teg11, TluEcgDp
  port :teg11_data_in => [:teg11, :data_in]
  port [:teg11, :ecc_out] => :teg11_ecc_out

  instance :teg10, TluEcgDp
  port :teg10_data_in => [:teg10, :data_in]
  port [:teg10, :ecc_out] => :teg10_ecc_out

  instance :tem11, TluEemDp
  port :asi_error_tsau => [:tem11, :asi_error_inject]
  port :asi_error_mask => [:tem11, :asi_error_mask]
  port :asi_mbist_tsa_ecc_in => [:tem11, :asi_mbist_ecc_in]
  port :asi_mbist_run => [:tem11, :asi_mbist_run]
  port :tem11_ecc_in => [:tem11, :ecc_in]
  port [:tem11, :ecc_out] => :tem11_ecc_out

  instance :tem10, TluEemDp
  port :asi_error_tsau => [:tem10, :asi_error_inject]
  port :asi_error_mask => [:tem10, :asi_error_mask]
  port :asi_mbist_tsa_ecc_in => [:tem10, :asi_mbist_ecc_in]
  port :asi_mbist_run => [:tem10, :asi_mbist_run]
  port :tem10_ecc_in => [:tem10, :ecc_in]
  port [:tem10, :ecc_out] => :tem10_ecc_out

  instance :tel1, TluTelDp
  port :l2clk => [:tel1, :l2clk]
  port :tel1_scanin => [:tel1, :scan_in]
  port :tcu_pce_ov => [:tel1, :tcu_pce_ov]
  port :spc_aclk => [:tel1, :spc_aclk]
  port :spc_bclk => [:tel1, :spc_bclk]
  port :tcu_scan_en => [:tel1, :tcu_scan_en]
  port :tel1_trl_tel_en => [:tel1, :trl_tel_en]
  port :tel1_asi_mbist_tel_en => [:tel1, :asi_mbist_tel_en]
  port :ted1_syndrome => [:tel1, :ted_syndrome]
  port :tsa1_ecc => [:tel1, :tsa_ecc]
  port :ted10_cecc_err => [:tel1, :ted0_cecc_err]
  port :ted10_uecc_err => [:tel1, :ted0_uecc_err]
  port :ted10_uecc_err_ => [:tel1, :ted0_uecc_err_]
  port :ted11_cecc_err => [:tel1, :ted1_cecc_err]
  port :ted11_uecc_err => [:tel1, :ted1_uecc_err]
  port :ted11_uecc_err_ => [:tel1, :ted1_uecc_err_]
  port :tel1_trl_tsacu_en_in => [:tel1, :trl_tsacu_en_in]
  port [:tel1, :scan_out] => :tel1_scanout
  port [:tel1, :tel_syndrome] => :tel1_tel_syndrome
  port [:tel1, :tel_ecc] => :tel1_tel_ecc
  port [:tel1, :tel_crit_ecc] => :tel1_tel_crit_ecc
  port [:tel1, :tel_tsac] => :tel1_tsac
  port [:tel1, :tel_tsau] => :tel1_tsau
  port [:tel1, :tel_tsacu_exc] => :tel1_tel_tsacu_exc
  port [:tel1, :tel_tsac_exc] => :tel1_tel_tsac_exc
  port [:tel1, :tel_tsau_exc] => :tel1_tel_tsau_exc

  instance :ted11, TluEcdDp
  port :ted11_data_in => [:ted11, :data_in]
  port :ted11_ecc_in => [:ted11, :ecc_in]
  port :tlu_cerer_tsac => [:ted11, :cerer_ce]
  port :tlu_cerer_tsau => [:ted11, :cerer_ue]
  port [:ted11, :syndrome] => :ted11_syndrome
  port [:ted11, :cecc_err] => :ted11_cecc_err
  port [:ted11, :uecc_err] => :ted11_uecc_err
  port [:ted11, :uecc_err_] => :ted11_uecc_err_

  instance :ted10, TluEcdDp
  port :ted10_data_in => [:ted10, :data_in]
  port :ted10_ecc_in => [:ted10, :ecc_in]
  port :tlu_cerer_tsac => [:ted10, :cerer_ce]
  port :tlu_cerer_tsau => [:ted10, :cerer_ue]
  port [:ted10, :syndrome] => :ted10_syndrome
  port [:ted10, :cecc_err] => :ted10_cecc_err
  port [:ted10, :uecc_err] => :ted10_uecc_err
  port [:ted10, :uecc_err_] => :ted10_uecc_err_

  instance :tsb1, TluTsbDp
  port :teg1_data_in => [:tsb1, :tsb_in]
  port :tsb1_wr_en_in => [:tsb1, :wr_en_in]
  port :tsb1_ecc_error => [:tsb1, :ecc_error]
  port [:tsb1, :tsb_out] => :tsb1_tsb_out
  port [:tsb1, :wr_en_out] => :tsb1_wr_en_out

  instance :tsa1, N2ComDp32x152Cust
  port :trl1_tsa_wr_addr => [:tsa1, :wr_adr]
  port :tsa1_wr_en => [:tsa1, :wr_en]
  port :trl1_tsa_rd_addr => [:tsa1, :rd_adr]
  port :tsa1_rd_en => [:tsa1, :rd_en]
  port :tsa1_din => [:tsa1, :din]
  port [:tsa1, :dout] => :tsa1_dout
  port :l2clk => [:tsa1, :rdclk]
  port :l2clk => [:tsa1, :wrclk]
  port :tsa1_scanin => [:tsa1, :scan_in]
  port :tcu_pce_ov => [:tsa1, :tcu_pce_ov]
  port :spc_aclk => [:tsa1, :tcu_aclk]
  port :spc_bclk => [:tsa1, :tcu_bclk]
  port :tcu_array_wr_inhibit => [:tsa1, :tcu_array_wr_inhibit]
  port :tcu_se_scancollar_in => [:tsa1, :tcu_se_scancollar_in]
  port :bist_clk_mux_sel => [:tsa1, :bist_clk_mux_sel]
  port :rd_pce => [:tsa1, :rd_pce]
  port :wr_pce => [:tsa1, :wr_pce]
  port [:tsa1, :scan_out] => :tsa1_scanout

  instance :tsd0, TluTsdDp
  port :l2clk => [:tsd0, :l2clk]
  port :tsd0_scanin => [:tsd0, :scan_in]
  port :tcu_pce_ov => [:tsd0, :tcu_pce_ov]
  port :spc_aclk => [:tsd0, :spc_aclk]
  port :spc_bclk => [:tsd0, :spc_bclk]
  port :tcu_scan_en => [:tsd0, :tcu_scan_en]
  port :tcu_dectest => [:tsd0, :tcu_dectest]
  port :tcu_muxtest => [:tsd0, :tcu_muxtest]
  port :tcu_scan_en_wmr => [:tsd0, :tcu_scan_en_wmr]
  port :spc_aclk_wmr => [:tsd0, :spc_aclk_wmr]
  port :tsd0_wmr_scanin => [:tsd0, :wmr_scan_in]
  port :trl0_shscanid => [:tsd0, :trl_shscanid]
  port :exu0_ccr0 => [:tsd0, :exu_ccr0]
  port :exu0_ccr1 => [:tsd0, :exu_ccr1]
  port :exu0_ccr2 => [:tsd0, :exu_ccr2]
  port :exu0_ccr3 => [:tsd0, :exu_ccr3]
  port :fls0_cwp0 => [:tsd0, :fls_cwp0]
  port :fls0_cwp1 => [:tsd0, :fls_cwp1]
  port :fls0_cwp2 => [:tsd0, :fls_cwp2]
  port :fls0_cwp3 => [:tsd0, :fls_cwp3]
  port :pct0_tsa_pc => [:tsd0, :pct_tsa_pc]
  port :tsd0_pct_tsa_pc_oor_va => [:tsd0, :pct_tsa_pc_oor_va]
  port :pct0_tsa_npc => [:tsd0, :pct_tsa_npc]
  port :tsd0_pct_tsa_npc_oor_va => [:tsd0, :pct_tsa_npc_oor_va]
  port :tsd0_pct_tsa_npc_nonseq => [:tsd0, :pct_tsa_npc_nonseq]
  port :trl0_tsa_gl => [:tsd0, :trl_tsa_gl]
  port :trl0_tsa_trap_type => [:tsd0, :trl_tsa_trap_type]
  port :trl0_asireg_sel => [:tsd0, :trl_asireg_sel]
  port :trl0_asireg_en => [:tsd0, :trl_asireg_en]
  port :trl0_thread_sel => [:tsd0, :trl_thread_sel]
  port :trl0_tba_sel => [:tsd0, :trl_tba_sel]
  port :trl0_pstate_thread_sel => [:tsd0, :trl_pstate_thread_sel]
  port :trl0_don_ret_pstate_sel => [:tsd0, :trl_don_ret_pstate_sel]
  port :trl0_pstate_en => [:tsd0, :trl_pstate_en]
  port :tsd0_trl_reset_trap => [:tsd0, :trl_reset_trap]
  port :tsd0_trl_stay_in_priv => [:tsd0, :trl_stay_in_priv]
  port :tsd0_trl_other_trap => [:tsd0, :trl_other_trap]
  port :tsd0_trl_tl_gt_0 => [:tsd0, :trl_tl_gt_0]
  port :trl0_tsd_tsa_en => [:tsd0, :trl_tsd_tsa_en]
  port :trl0_tsd_tsa_wd_en => [:tsd0, :trl_tsd_tsa_wd_en]
  port :trl0_save_tsa => [:tsd0, :trl_save_tsa]
  port :trl0_capture_ss => [:tsd0, :trl_capture_ss]
  port :trl0_rmw_tsa => [:tsd0, :trl_rmw_tsa]
  port :tsa0_tpc => [:tsd0, :tsa_tpc]
  port :tsd0_tsa_tpc_oor_va => [:tsd0, :tsa_tpc_oor_va]
  port :tsa0_tnpc => [:tsd0, :tsa_tnpc]
  port :tsd0_tsa_tnpc_oor_va => [:tsd0, :tsa_tnpc_oor_va]
  port :tsd0_tsa_tnpc_nonseq => [:tsd0, :tsa_tnpc_nonseq]
  port :tsa0_gl => [:tsd0, :tsa_gl]
  port :tsa0_rd_data => [:tsd0, :tsa_rd_data]
  port :tsa0_trap_type => [:tsd0, :tsa_trap_type]
  port :tsd0_asi_wr_mondo_head => [:tsd0, :asi_wr_mondo_head]
  port :tsd0_asi_wr_mondo_tail => [:tsd0, :asi_wr_mondo_tail]
  port :tsd0_asi_wr_device_head => [:tsd0, :asi_wr_device_head]
  port :tsd0_asi_wr_device_tail => [:tsd0, :asi_wr_device_tail]
  port :tsd0_asi_wr_res_err_head => [:tsd0, :asi_wr_res_err_head]
  port :tsd0_asi_wr_res_err_tail => [:tsd0, :asi_wr_res_err_tail]
  port :tsd0_asi_wr_nonres_err_head => [:tsd0, :asi_wr_nonres_err_head]
  port :tsd0_asi_wr_nonres_err_tail => [:tsd0, :asi_wr_nonres_err_tail]
  port :tsd0_asi_rd_iqr_reg => [:tsd0, :asi_rd_iqr_reg]
  port :asi_rd_iqr => [:tsd0, :asi_rd_iqr]
  port :tsd0_asi_rd_tpc => [:tsd0, :asi_rd_tpc]
  port :tsd0_asi_wr_tpc => [:tsd0, :asi_wr_tpc]
  port :tsd0_asi_rd_tnpc => [:tsd0, :asi_rd_tnpc]
  port :tsd0_asi_wr_tnpc => [:tsd0, :asi_wr_tnpc]
  port :tsd0_asi_rd_tstate => [:tsd0, :asi_rd_tstate]
  port :tsd0_asi_wr_tstate => [:tsd0, :asi_wr_tstate]
  port :tsd0_asi_rd_tt => [:tsd0, :asi_rd_tt]
  port :tsd0_asi_wr_tt => [:tsd0, :asi_wr_tt]
  port :tsd0_asi_rd_htstate => [:tsd0, :asi_rd_htstate]
  port :tsd0_asi_wr_htstate => [:tsd0, :asi_wr_htstate]
  port :tsd0_asi_wr_tba => [:tsd0, :asi_wr_tba]
  port :tsd0_asi_wr_pstate => [:tsd0, :asi_wr_pstate]
  port :tsd0_asi_wr_hpstate => [:tsd0, :asi_wr_hpstate]
  port :tsd0_asi_wr_htba => [:tsd0, :asi_wr_htba]
  port :tsd0_asi_rd_asireg => [:tsd0, :asi_rd_asireg]
  port :tsd0_asi_wr_asireg => [:tsd0, :asi_wr_asireg]
  port :asi_rd_h_pstate_tba => [:tsd0, :asi_rd_h_pstate_tba]
  port :tsd0_asi_rd_tba_htba => [:tsd0, :asi_rd_tba_htba]
  port :tsd0_asi_rd_pstate_hpstate => [:tsd0, :asi_rd_pstate_hpstate]
  port :tsd0_asi_wr_data_47_14 => [:tsd0, :asi_wr_data_47_14]
  port :tsd0_asi_wr_data_07_00 => [:tsd0, :asi_wr_data_07_00]
  port :asi_tsd0_wr_data_12 => [:tsd0, :asi_tsd_wr_data_12]
  port :asi_tsd0_wr_data_10_08 => [:tsd0, :asi_tsd_wr_data_10_08]
  port :asi_tsd0_wr_data_05_00 => [:tsd0, :asi_tsd_wr_data_05_00]
  port :asi_tsa_wr_data => [:tsd0, :asi_tsa_wr_data]
  port :asi_tsa_wr_data_npc_oor_va => [:tsd0, :asi_tsa_wr_data_npc_oor_va]
  port :asi_tsa_wr_data_npc_nonseq => [:tsd0, :asi_tsa_wr_data_npc_nonseq]
  port :asi_mbist_ecc_in => [:tsd0, :asi_mbist_ecc_in]
  port :asi_mbist_run => [:tsd0, :asi_mbist_run]
  port :asi_mbist_cmpsel => [:tsd0, :asi_mbist_cmpsel]
  port :tel0_ecc => [:tsd0, :tel_ecc]
  port [:tsd0, :scan_out] => :tsd0_scanout
  port [:tsd0, :wmr_scan_out] => :tsd0_wmr_scanout
  port [:tsd0, :tsd_tba] => :tsd0_tsd_tba
  port [:tsd0, :tsd_wr_tpc] => :tsd0_tsd_wr_tpc
  port [:tsd0, :tsd_wr_tpc_oor_va] => :tsd0_tsd_wr_tpc_oor_va
  port [:tsd0, :tsd_wr_tnpc] => :tsd0_tsd_wr_tnpc
  port [:tsd0, :tsd_wr_tnpc_oor_va] => :tsd0_tsd_wr_tnpc_oor_va
  port [:tsd0, :tsd_wr_tnpc_nonseq] => :tsd0_tsd_wr_tnpc_nonseq
  port [:tsd0, :tsd_wr_gl] => :tsd0_tsd_wr_gl
  port [:tsd0, :tsd_wr_data] => :tsd0_tsd_wr_data
  port [:tsd0, :tsd_wr_trap_type] => :tsd0_tsd_wr_trap_type
  port [:tsd0, :tsd_tpc] => :tsd0_tsd_tpc
  port [:tsd0, :tsd_tpc_oor_va] => :tsd0_tsd_tpc_oor_va
  port [:tsd0, :tsd_tnpc] => :tsd0_tsd_tnpc
  port [:tsd0, :tsd_tnpc_oor_va] => :tsd0_tsd_tnpc_oor_va
  port [:tsd0, :tsd_tnpc_nonseq] => :tsd0_tsd_tnpc_nonseq
  port [:tsd0, :tsd_mrqr_exc_] => :tsd0_mrqr_exc_
  port [:tsd0, :tsd_dqr_exc_] => :tsd0_dqr_exc_
  port [:tsd0, :tsd_asi_data_] => :tsd0_tsd_asi_data_
  port [:tsd0, :tsd_asi_data] => :tsd0_tsd_asi_data
  port [:tsd0, :tsd_ted_mra_rd_data] => :tsd0_tsd_ted_mra_rd_data
  port [:tsd0, :tsd_hpstate_ibe] => :tsd0_tsd_hpstate_ibe
  port [:tsd0, :tsd_hpstate_red] => :tsd0_tsd_hpstate_red
  port [:tsd0, :tsd_hpstate_hpriv] => :tsd0_tsd_hpstate_hpriv
  port [:tsd0, :tsd_hpstate_tlz] => :tsd0_tsd_hpstate_tlz
  port [:tsd0, :tsd_pstate_tct] => :tsd0_tsd_pstate_tct
  port [:tsd0, :tsd_pstate_priv] => :tsd0_tsd_pstate_priv
  port [:tsd0, :tsd_pstate_ie] => :tsd0_tsd_pstate_ie
  port [:tsd0, :tsd_pstate_am] => :tsd0_tsd_pstate_am
  port [:tsd0, :tsd_htstate_hpriv] => :tsd0_tsd_htstate_hpriv
  port [:tsd0, :tsd_shadow_pstate] => :tsd0_tsd_shadow_pstate
  port [:tsd0, :tsd_shadow_tpc] => :tsd0_tsd_shadow_tpc
  port [:tsd0, :tsd_shadow_tt] => :tsd0_tsd_shadow_tt
  port [:tsd0, :tsd_mbist_data] => :tsd0_tsd_mbist_data
  port [:tsd0, :tsd_itlb_bypass] => :tsd0_tsd_itlb_bypass
  port [:tsd0, :tlu_itlb_bypass] => :tsd0_tlu_itlb_bypass
  port [:tsd0, :tlu_lsu_hpstate_hpriv] => :tsd0_tlu_lsu_hpstate_hpriv
  port [:tsd0, :tlu_lsu_pstate_priv] => :tsd0_tlu_lsu_pstate_priv
  port [:tsd0, :tlu_ifu_hpstate_hpriv] => :tsd0_tlu_ifu_hpstate_hpriv
  port [:tsd0, :tlu_ifu_pstate_priv] => :tsd0_tlu_ifu_pstate_priv
  port [:tsd0, :tlu_pmu_hpstate_hpriv] => :tsd0_tlu_pmu_hpstate_hpriv
  port [:tsd0, :tlu_pmu_pstate_priv] => :tsd0_tlu_pmu_pstate_priv
  port [:tsd0, :tlu_dec_hpstate_hpriv] => :tsd0_tlu_dec_hpstate_hpriv
  port [:tsd0, :tlu_dec_pstate_priv] => :tsd0_tlu_dec_pstate_priv
  port [:tsd0, :tlu_dec_pstate_pef] => :tsd0_tlu_dec_pstate_pef
  port [:tsd0, :tlu_pstate_cle] => :tsd0_tlu_pstate_cle
  port [:tsd0, :tlu_pstate_am] => :tsd0_tlu_pstate_am
  port [:tsd0, :tlu_ccr] => :tsd0_tlu_ccr
  port [:tsd0, :tlu_asi] => :tsd0_tlu_asi
  port [:tsd0, :tlu_cwp] => :tsd0_tlu_cwp

  instance :tsd1, TluTsdDp
  port :l2clk => [:tsd1, :l2clk]
  port :tsd1_scanin => [:tsd1, :scan_in]
  port :tcu_pce_ov => [:tsd1, :tcu_pce_ov]
  port :spc_aclk => [:tsd1, :spc_aclk]
  port :spc_bclk => [:tsd1, :spc_bclk]
  port :tcu_scan_en => [:tsd1, :tcu_scan_en]
  port :tcu_dectest => [:tsd1, :tcu_dectest]
  port :tcu_muxtest => [:tsd1, :tcu_muxtest]
  port :tcu_scan_en_wmr => [:tsd1, :tcu_scan_en_wmr]
  port :spc_aclk_wmr => [:tsd1, :spc_aclk_wmr]
  port :tsd1_wmr_scanin => [:tsd1, :wmr_scan_in]
  port :trl1_shscanid => [:tsd1, :trl_shscanid]
  port :exu1_ccr0 => [:tsd1, :exu_ccr0]
  port :exu1_ccr1 => [:tsd1, :exu_ccr1]
  port :exu1_ccr2 => [:tsd1, :exu_ccr2]
  port :exu1_ccr3 => [:tsd1, :exu_ccr3]
  port :fls1_cwp0 => [:tsd1, :fls_cwp0]
  port :fls1_cwp1 => [:tsd1, :fls_cwp1]
  port :fls1_cwp2 => [:tsd1, :fls_cwp2]
  port :fls1_cwp3 => [:tsd1, :fls_cwp3]
  port :pct1_tsa_pc => [:tsd1, :pct_tsa_pc]
  port :tsd1_pct_tsa_pc_oor_va => [:tsd1, :pct_tsa_pc_oor_va]
  port :pct1_tsa_npc => [:tsd1, :pct_tsa_npc]
  port :tsd1_pct_tsa_npc_oor_va => [:tsd1, :pct_tsa_npc_oor_va]
  port :tsd1_pct_tsa_npc_nonseq => [:tsd1, :pct_tsa_npc_nonseq]
  port :trl1_tsa_gl => [:tsd1, :trl_tsa_gl]
  port :trl1_tsa_trap_type => [:tsd1, :trl_tsa_trap_type]
  port :trl1_asireg_sel => [:tsd1, :trl_asireg_sel]
  port :trl1_asireg_en => [:tsd1, :trl_asireg_en]
  port :trl1_thread_sel => [:tsd1, :trl_thread_sel]
  port :trl1_tba_sel => [:tsd1, :trl_tba_sel]
  port :trl1_pstate_thread_sel => [:tsd1, :trl_pstate_thread_sel]
  port :trl1_don_ret_pstate_sel => [:tsd1, :trl_don_ret_pstate_sel]
  port :trl1_pstate_en => [:tsd1, :trl_pstate_en]
  port :tsd1_trl_reset_trap => [:tsd1, :trl_reset_trap]
  port :tsd1_trl_stay_in_priv => [:tsd1, :trl_stay_in_priv]
  port :tsd1_trl_other_trap => [:tsd1, :trl_other_trap]
  port :tsd1_trl_tl_gt_0 => [:tsd1, :trl_tl_gt_0]
  port :trl1_tsd_tsa_en => [:tsd1, :trl_tsd_tsa_en]
  port :trl1_tsd_tsa_wd_en => [:tsd1, :trl_tsd_tsa_wd_en]
  port :trl1_save_tsa => [:tsd1, :trl_save_tsa]
  port :trl1_capture_ss => [:tsd1, :trl_capture_ss]
  port :trl1_rmw_tsa => [:tsd1, :trl_rmw_tsa]
  port :tsa1_tpc => [:tsd1, :tsa_tpc]
  port :tsd1_tsa_tpc_oor_va => [:tsd1, :tsa_tpc_oor_va]
  port :tsa1_tnpc => [:tsd1, :tsa_tnpc]
  port :tsd1_tsa_tnpc_oor_va => [:tsd1, :tsa_tnpc_oor_va]
  port :tsd1_tsa_tnpc_nonseq => [:tsd1, :tsa_tnpc_nonseq]
  port :tsa1_gl => [:tsd1, :tsa_gl]
  port :tsa1_rd_data => [:tsd1, :tsa_rd_data]
  port :tsa1_trap_type => [:tsd1, :tsa_trap_type]
  port :tsd1_asi_wr_mondo_head => [:tsd1, :asi_wr_mondo_head]
  port :tsd1_asi_wr_mondo_tail => [:tsd1, :asi_wr_mondo_tail]
  port :tsd1_asi_wr_device_head => [:tsd1, :asi_wr_device_head]
  port :tsd1_asi_wr_device_tail => [:tsd1, :asi_wr_device_tail]
  port :tsd1_asi_wr_res_err_head => [:tsd1, :asi_wr_res_err_head]
  port :tsd1_asi_wr_res_err_tail => [:tsd1, :asi_wr_res_err_tail]
  port :tsd1_asi_wr_nonres_err_head => [:tsd1, :asi_wr_nonres_err_head]
  port :tsd1_asi_wr_nonres_err_tail => [:tsd1, :asi_wr_nonres_err_tail]
  port :tsd1_asi_rd_iqr_reg => [:tsd1, :asi_rd_iqr_reg]
  port :asi_rd_iqr => [:tsd1, :asi_rd_iqr]
  port :tsd1_asi_rd_tpc => [:tsd1, :asi_rd_tpc]
  port :tsd1_asi_wr_tpc => [:tsd1, :asi_wr_tpc]
  port :tsd1_asi_rd_tnpc => [:tsd1, :asi_rd_tnpc]
  port :tsd1_asi_wr_tnpc => [:tsd1, :asi_wr_tnpc]
  port :tsd1_asi_rd_tstate => [:tsd1, :asi_rd_tstate]
  port :tsd1_asi_wr_tstate => [:tsd1, :asi_wr_tstate]
  port :tsd1_asi_rd_tt => [:tsd1, :asi_rd_tt]
  port :tsd1_asi_wr_tt => [:tsd1, :asi_wr_tt]
  port :tsd1_asi_rd_htstate => [:tsd1, :asi_rd_htstate]
  port :tsd1_asi_wr_htstate => [:tsd1, :asi_wr_htstate]
  port :tsd1_asi_wr_tba => [:tsd1, :asi_wr_tba]
  port :tsd1_asi_wr_pstate => [:tsd1, :asi_wr_pstate]
  port :tsd1_asi_wr_hpstate => [:tsd1, :asi_wr_hpstate]
  port :tsd1_asi_wr_htba => [:tsd1, :asi_wr_htba]
  port :tsd1_asi_rd_asireg => [:tsd1, :asi_rd_asireg]
  port :tsd1_asi_wr_asireg => [:tsd1, :asi_wr_asireg]
  port :asi_rd_h_pstate_tba => [:tsd1, :asi_rd_h_pstate_tba]
  port :tsd1_asi_rd_tba_htba => [:tsd1, :asi_rd_tba_htba]
  port :tsd1_asi_rd_pstate_hpstate => [:tsd1, :asi_rd_pstate_hpstate]
  port :tsd1_asi_wr_data_47_14 => [:tsd1, :asi_wr_data_47_14]
  port :tsd1_asi_wr_data_07_00 => [:tsd1, :asi_wr_data_07_00]
  port :asi_tsd1_wr_data_12 => [:tsd1, :asi_tsd_wr_data_12]
  port :asi_tsd1_wr_data_10_08 => [:tsd1, :asi_tsd_wr_data_10_08]
  port :asi_tsd1_wr_data_05_00 => [:tsd1, :asi_tsd_wr_data_05_00]
  port :asi_tsa_wr_data => [:tsd1, :asi_tsa_wr_data]
  port :asi_tsa_wr_data_npc_oor_va => [:tsd1, :asi_tsa_wr_data_npc_oor_va]
  port :asi_tsa_wr_data_npc_nonseq => [:tsd1, :asi_tsa_wr_data_npc_nonseq]
  port :asi_mbist_ecc_in => [:tsd1, :asi_mbist_ecc_in]
  port :asi_mbist_run => [:tsd1, :asi_mbist_run]
  port :asi_mbist_cmpsel => [:tsd1, :asi_mbist_cmpsel]
  port :tel1_ecc => [:tsd1, :tel_ecc]
  port [:tsd1, :scan_out] => :tsd1_scanout
  port [:tsd1, :wmr_scan_out] => :tsd1_wmr_scanout
  port [:tsd1, :tsd_tba] => :tsd1_tsd_tba
  port [:tsd1, :tsd_wr_tpc] => :tsd1_tsd_wr_tpc
  port [:tsd1, :tsd_wr_tpc_oor_va] => :tsd1_tsd_wr_tpc_oor_va
  port [:tsd1, :tsd_wr_tnpc] => :tsd1_tsd_wr_tnpc
  port [:tsd1, :tsd_wr_tnpc_oor_va] => :tsd1_tsd_wr_tnpc_oor_va
  port [:tsd1, :tsd_wr_tnpc_nonseq] => :tsd1_tsd_wr_tnpc_nonseq
  port [:tsd1, :tsd_wr_gl] => :tsd1_tsd_wr_gl
  port [:tsd1, :tsd_wr_data] => :tsd1_tsd_wr_data
  port [:tsd1, :tsd_wr_trap_type] => :tsd1_tsd_wr_trap_type
  port [:tsd1, :tsd_tpc] => :tsd1_tsd_tpc
  port [:tsd1, :tsd_tpc_oor_va] => :tsd1_tsd_tpc_oor_va
  port [:tsd1, :tsd_tnpc] => :tsd1_tsd_tnpc
  port [:tsd1, :tsd_tnpc_oor_va] => :tsd1_tsd_tnpc_oor_va
  port [:tsd1, :tsd_tnpc_nonseq] => :tsd1_tsd_tnpc_nonseq
  port [:tsd1, :tsd_mrqr_exc_] => :tsd1_mrqr_exc_
  port [:tsd1, :tsd_dqr_exc_] => :tsd1_dqr_exc_
  port [:tsd1, :tsd_asi_data_] => :tsd1_tsd_asi_data_
  port [:tsd1, :tsd_asi_data] => :tsd1_tsd_asi_data
  port [:tsd1, :tsd_ted_mra_rd_data] => :tsd1_tsd_ted_mra_rd_data
  port [:tsd1, :tsd_hpstate_ibe] => :tsd1_tsd_hpstate_ibe
  port [:tsd1, :tsd_hpstate_red] => :tsd1_tsd_hpstate_red
  port [:tsd1, :tsd_hpstate_hpriv] => :tsd1_tsd_hpstate_hpriv
  port [:tsd1, :tsd_hpstate_tlz] => :tsd1_tsd_hpstate_tlz
  port [:tsd1, :tsd_pstate_tct] => :tsd1_tsd_pstate_tct
  port [:tsd1, :tsd_pstate_priv] => :tsd1_tsd_pstate_priv
  port [:tsd1, :tsd_pstate_ie] => :tsd1_tsd_pstate_ie
  port [:tsd1, :tsd_pstate_am] => :tsd1_tsd_pstate_am
  port [:tsd1, :tsd_htstate_hpriv] => :tsd1_tsd_htstate_hpriv
  port [:tsd1, :tsd_shadow_pstate] => :tsd1_tsd_shadow_pstate
  port [:tsd1, :tsd_shadow_tpc] => :tsd1_tsd_shadow_tpc
  port [:tsd1, :tsd_shadow_tt] => :tsd1_tsd_shadow_tt
  port [:tsd1, :tsd_mbist_data] => :tsd1_tsd_mbist_data
  port [:tsd1, :tsd_itlb_bypass] => :tsd1_tsd_itlb_bypass
  port [:tsd1, :tlu_itlb_bypass] => :tsd1_tlu_itlb_bypass
  port [:tsd1, :tlu_lsu_hpstate_hpriv] => :tsd1_tlu_lsu_hpstate_hpriv
  port [:tsd1, :tlu_lsu_pstate_priv] => :tsd1_tlu_lsu_pstate_priv
  port [:tsd1, :tlu_ifu_hpstate_hpriv] => :tsd1_tlu_ifu_hpstate_hpriv
  port [:tsd1, :tlu_ifu_pstate_priv] => :tsd1_tlu_ifu_pstate_priv
  port [:tsd1, :tlu_pmu_hpstate_hpriv] => :tsd1_tlu_pmu_hpstate_hpriv
  port [:tsd1, :tlu_pmu_pstate_priv] => :tsd1_tlu_pmu_pstate_priv
  port [:tsd1, :tlu_dec_hpstate_hpriv] => :tsd1_tlu_dec_hpstate_hpriv
  port [:tsd1, :tlu_dec_pstate_priv] => :tsd1_tlu_dec_pstate_priv
  port [:tsd1, :tlu_dec_pstate_pef] => :tsd1_tlu_dec_pstate_pef
  port [:tsd1, :tlu_pstate_cle] => :tsd1_tlu_pstate_cle
  port [:tsd1, :tlu_pstate_am] => :tsd1_tlu_pstate_am
  port [:tsd1, :tlu_ccr] => :tsd1_tlu_ccr
  port [:tsd1, :tlu_asi] => :tsd1_tlu_asi
  port [:tsd1, :tlu_cwp] => :tsd1_tlu_cwp

  instance :asi, TluAsiCtl
  port :l2clk => [:asi, :l2clk]
  port :asi_scanin => [:asi, :scan_in]
  port :tcu_pce_ov => [:asi, :tcu_pce_ov]
  port :spc_aclk => [:asi, :spc_aclk]
  port :spc_bclk => [:asi, :spc_bclk]
  port :tcu_scan_en => [:asi, :tcu_scan_en]
  port :spc_aclk_wmr => [:asi, :spc_aclk_wmr]
  port :asi_wmr_scanin => [:asi, :wmr_scan_in]
  port :lsu_asi_clken => [:asi, :lsu_asi_clken]
  port :lsu_tlu_pmen => [:asi, :lsu_tlu_pmen]
  port :mbi_tsa0_write_en => [:asi, :mbi_tsa0_write_en]
  port :mbi_tsa1_write_en => [:asi, :mbi_tsa1_write_en]
  port :mbi_tca_write_en => [:asi, :mbi_tca_write_en]
  port :mbi_addr => [:asi, :mbi_addr]
  port :mbi_run => [:asi, :mbi_run]
  port :mbi_wdata => [:asi, :mbi_wdata]
  port :mbi_tsa0_read_en => [:asi, :mbi_tsa0_read_en]
  port :mbi_tsa1_read_en => [:asi, :mbi_tsa1_read_en]
  port :mbi_tca_read_en => [:asi, :mbi_tca_read_en]
  port :mbi_tlu_cmpsel => [:asi, :mbi_tlu_cmpsel]
  port :mbd_compare => [:asi, :mbd_compare]
  port :asi_error_inject_enable => [:asi, :error_inject_enable]
  port :asi_error_inject_tccu => [:asi, :error_inject_tccu]
  port :asi_error_inject_tsau => [:asi, :error_inject_tsau]
  port :asi_error_inject_mask => [:asi, :error_inject_mask]
  port :lsu_rngf_cdbus => [:asi, :lsu_rngf_cdbus]
  port :pct0_asi_data => [:asi, :pct0_asi_data]
  port :pct1_asi_data => [:asi, :pct1_asi_data]
  port :trl0_asi_data => [:asi, :trl0_asi_data]
  port :trl1_asi_data => [:asi, :trl1_asi_data]
  port :tlu_ceter_pscce => [:asi, :tlu_ceter_pscce]
  port :tsd_hpstate_hpriv => [:asi, :tsd_hpstate_hpriv]
  port :tsd_pstate_priv => [:asi, :tsd_pstate_priv]
  port :tsd0_asi_data => [:asi, :tsd0_asi_data]
  port :tsd1_asi_data => [:asi, :tsd1_asi_data]
  port :tel0_ecc => [:asi, :tel0_ecc]
  port :tel0_tsac => [:asi, :tel0_tsac]
  port :tel0_tsau => [:asi, :tel0_tsau]
  port :tel1_ecc => [:asi, :tel1_ecc]
  port :tel1_tsac => [:asi, :tel1_tsac]
  port :tel1_tsau => [:asi, :tel1_tsau]
  port :tic_asi_data => [:asi, :tic_asi_data]
  port :cel_ecc => [:asi, :cel_ecc]
  port :cer_asi_data => [:asi, :cer_asi_data]
  port :cel_tccp => [:asi, :cel_tccp]
  port :cel_tcup => [:asi, :cel_tcup]
  port :mmu_asi_data => [:asi, :mmu_asi_data]
  port :mmu_asi_read => [:asi, :mmu_asi_read]
  port :mmu_asi_cecc => [:asi, :mmu_asi_cecc]
  port :mmu_asi_uecc => [:asi, :mmu_asi_uecc]
  port :dfd_desr_f => [:asi, :dfd_desr_f]
  port :dfd_fesr_f => [:asi, :dfd_fesr_f]
  port :tlu_lsu_clear_ctl_reg_ => [:asi, :tlu_lsu_clear_ctl_reg_]
  port :asi_hver_mask_major_rev => [:asi, :hver_mask_major_rev]
  port :hver_mask_minor_rev => [:asi, :hver_mask_minor_rev]
  port [:asi, :wmr_scan_out] => :asi_wmr_scanout
  port [:asi, :scan_out] => :asi_scanout
  port [:asi, :asi_error_tccu] => :asi_error_tccu
  port [:asi, :asi_error_tsau] => :asi_error_tsau
  port [:asi, :asi_error_mask] => :asi_asi_error_mask
  port [:asi, :asi_tsa_rd_addr] => :asi_asi_tsa_rd_addr
  port [:asi, :asi_tsa_rd_iqr_ecc] => :asi_tsa_rd_iqr_ecc
  port [:asi, :asi_tsa_tid] => :asi_asi_tsa_tid
  port [:asi, :asi_rd_asireg] => :asi_asi_rd_asireg
  port [:asi, :asi_wr_asireg] => :asi_asi_wr_asireg
  port [:asi, :asi_rd_tick] => :asi_rd_tick
  port [:asi, :asi_wr_tick] => :asi_wr_tick
  port [:asi, :asi_rd_pc] => :asi_asi_rd_pc
  port [:asi, :asi_wr_set_softint] => :asi_asi_wr_set_softint
  port [:asi, :asi_wr_clear_softint] => :asi_asi_wr_clear_softint
  port [:asi, :asi_rd_softint] => :asi_asi_rd_softint
  port [:asi, :asi_wr_softint] => :asi_asi_wr_softint
  port [:asi, :asi_tca_addr] => :asi_asi_tca_addr
  port [:asi, :asi_tca_addr_valid] => :asi_tca_addr_valid
  port [:asi, :asi_tca_wr] => :asi_tca_wr
  port [:asi, :asi_wr_mondo_head] => :asi_asi_wr_mondo_head
  port [:asi, :asi_wr_mondo_tail] => :asi_asi_wr_mondo_tail
  port [:asi, :asi_wr_device_head] => :asi_asi_wr_device_head
  port [:asi, :asi_wr_device_tail] => :asi_asi_wr_device_tail
  port [:asi, :asi_wr_res_err_head] => :asi_asi_wr_res_err_head
  port [:asi, :asi_wr_res_err_tail] => :asi_asi_wr_res_err_tail
  port [:asi, :asi_wr_nonres_err_head] => :asi_asi_wr_nonres_err_head
  port [:asi, :asi_wr_nonres_err_tail] => :asi_asi_wr_nonres_err_tail
  port [:asi, :asi_rd_iqr_reg] => :asi_asi_rd_iqr_reg
  port [:asi, :asi_rd_iqr] => :asi_asi_rd_iqr
  port [:asi, :asi_rd_tpc] => :asi_asi_rd_tpc
  port [:asi, :asi_wr_tpc] => :asi_asi_wr_tpc
  port [:asi, :asi_rd_tnpc] => :asi_asi_rd_tnpc
  port [:asi, :asi_wr_tnpc] => :asi_asi_wr_tnpc
  port [:asi, :asi_rd_tstate] => :asi_asi_rd_tstate
  port [:asi, :asi_wr_tstate] => :asi_asi_wr_tstate
  port [:asi, :asi_rd_tt] => :asi_asi_rd_tt
  port [:asi, :asi_wr_tt] => :asi_asi_wr_tt
  port [:asi, :asi_wr_tba] => :asi_asi_wr_tba
  port [:asi, :asi_wr_pstate] => :asi_asi_wr_pstate
  port [:asi, :asi_rd_tl] => :asi_asi_rd_tl
  port [:asi, :asi_wr_tl] => :asi_asi_wr_tl
  port [:asi, :asi_rd_pil] => :asi_asi_rd_pil
  port [:asi, :asi_wr_pil] => :asi_asi_wr_pil
  port [:asi, :asi_rd_gl] => :asi_asi_rd_gl
  port [:asi, :asi_wr_gl] => :asi_asi_wr_gl
  port [:asi, :asi_wr_hpstate] => :asi_asi_wr_hpstate
  port [:asi, :asi_rd_htstate] => :asi_asi_rd_htstate
  port [:asi, :asi_wr_htstate] => :asi_asi_wr_htstate
  port [:asi, :asi_rd_hintp] => :asi_asi_rd_hintp
  port [:asi, :asi_wr_hintp] => :asi_asi_wr_hintp
  port [:asi, :asi_wr_htba] => :asi_asi_wr_htba
  port [:asi, :asi_rd_h_pstate_tba] => :asi_asi_rd_h_pstate_tba
  port [:asi, :asi_rd_tba_htba] => :asi_asi_rd_tba_htba
  port [:asi, :asi_rd_pstate_hpstate] => :asi_asi_rd_pstate_hpstate
  port [:asi, :asi_preempt_trap] => :asi_asi_preempt_trap
  port [:asi, :asi_preempt_done_retry] => :asi_asi_preempt_done_retry
  port [:asi, :asi_rmw_tsa] => :asi_asi_rmw_tsa
  port [:asi, :asi_wr_int_rec] => :asi_asi_wr_int_rec
  port [:asi, :asi_wr_any_int_rec] => :asi_wr_any_int_rec
  port [:asi, :asi_rd_inc_vec_2] => :asi_asi_rd_inc_vec_2
  port [:asi, :asi_int_rec_mux_sel_in] => :asi_asi_int_rec_mux_sel_in
  port [:asi, :asi_rd_int_rec] => :asi_rd_int_rec
  port [:asi, :asi_rd_inc_vec] => :asi_rd_inc_vec
  port [:asi, :asi_check_qr_exc] => :asi_asi_check_qr_exc
  port [:asi, :asi_tca_wr_data_63] => :asi_tca_wr_data_63
  port [:asi, :asi_wr_data_0] => :asi_asi_wr_data_0
  port [:asi, :asi_wr_data_1] => :asi_asi_wr_data_1
  port [:asi, :asi_tsd0_wr_data_12] => :asi_tsd0_wr_data_12
  port [:asi, :asi_tsd0_wr_data_10_08] => :asi_asi_tsd0_wr_data_10_08
  port [:asi, :asi_tsd0_wr_data_05_00] => :asi_asi_tsd0_wr_data_05_00
  port [:asi, :asi_tsd1_wr_data_12] => :asi_tsd1_wr_data_12
  port [:asi, :asi_tsd1_wr_data_10_08] => :asi_asi_tsd1_wr_data_10_08
  port [:asi, :asi_tsd1_wr_data_05_00] => :asi_asi_tsd1_wr_data_05_00
  port [:asi, :asi_tsa_wr_data] => :asi_asi_tsa_wr_data
  port [:asi, :asi_tsa_wr_data_npc_oor_va] => :asi_tsa_wr_data_npc_oor_va
  port [:asi, :asi_tsa_wr_data_npc_nonseq] => :asi_tsa_wr_data_npc_nonseq
  port [:asi, :asi_rd_cerer] => :asi_rd_cerer
  port [:asi, :asi_rd_ceter] => :asi_rd_ceter
  port [:asi, :asi_wr_cerer] => :asi_wr_cerer
  port [:asi, :asi_ceter_tid] => :asi_asi_ceter_tid
  port [:asi, :asi_wr_ceter] => :asi_wr_ceter
  port [:asi, :asi_rd_tid] => :asi_asi_rd_tid
  port [:asi, :asi_rd_isfsr] => :asi_rd_isfsr
  port [:asi, :asi_rd_dsfsr] => :asi_rd_dsfsr
  port [:asi, :asi_rd_dsfar] => :asi_rd_dsfar
  port [:asi, :asi_rd_desr] => :asi_rd_desr
  port [:asi, :asi_rd_fesr] => :asi_rd_fesr
  port [:asi, :asi_wr_isfsr] => :asi_asi_wr_isfsr
  port [:asi, :asi_wr_dsfsr] => :asi_asi_wr_dsfsr
  port [:asi, :asi_wr_dsfar] => :asi_asi_wr_dsfar
  port [:asi, :asi_rd_iaw] => :asi_rd_iaw
  port [:asi, :asi_wr_iaw] => :asi_asi_wr_iaw
  port [:asi, :asi_decr] => :asi_asi_decr
  port [:asi, :asi_ece_exc] => :asi_ece_exc
  port [:asi, :asi_eue_exc] => :asi_eue_exc
  port [:asi, :asi_ecc_tid] => :asi_asi_ecc_tid
  port [:asi, :asi_tsac] => :asi_tsac
  port [:asi, :asi_tsau] => :asi_tsau
  port [:asi, :asi_tsacu] => :asi_asi_tsacu
  port [:asi, :asi_tsacu_tid] => :asi_asi_tsacu_tid
  port [:asi, :asi_irl_cleared] => :asi_asi_irl_cleared
  port [:asi, :asi_rd_stage_1] => :asi_rd_stage_1
  port [:asi, :asi_trl_pstate_en] => :asi_asi_trl_pstate_en
  port [:asi, :asi_stg1_en] => :asi_stg1_en
  port [:asi, :asi_mbist_ecc_in] => :asi_asi_mbist_ecc_in
  port [:asi, :asi_mbist_tsa_ecc_in] => :asi_asi_mbist_tsa_ecc_in
  port [:asi, :asi_mbist_run] => :asi_mbist_run
  port [:asi, :asi_mbist_cmpsel] => :asi_asi_mbist_cmpsel
  port [:asi, :asi_mbd_compare_data] => :asi_asi_mbd_compare_data
  port [:asi, :asi_mbd_sel_tsd0] => :asi_mbd_sel_tsd0
  port [:asi, :asi_mbd_sel_tsd1] => :asi_mbd_sel_tsd1
  port [:asi, :asi_mbd_sel_tic] => :asi_mbd_sel_tic
  port [:asi, :asi_mbist_addr] => :asi_asi_mbist_addr
  port [:asi, :asi_mbist_tsa_rd_en] => :asi_asi_mbist_tsa_rd_en
  port [:asi, :asi_mbist_tsa_wr_en] => :asi_asi_mbist_tsa_wr_en
  port [:asi, :asi_mbist_tel_en] => :asi_asi_mbist_tel_en
  port [:asi, :asi_tccup_in] => :asi_tccup_in
  port [:asi, :asi_tccud_in] => :asi_tccud_in
  port [:asi, :asi_immu_enable] => :asi_asi_immu_enable
  port [:asi, :asi_spec_enable] => :asi_asi_spec_enable
  port [:asi, :asi_halt] => :asi_asi_halt
  port [:asi, :asi_clear_spu_trap_req] => :asi_asi_clear_spu_trap_req
  port [:asi, :tlu_spec_enable] => :asi_tlu_spec_enable
  port [:asi, :tlu_tca_tid] => :asi_tlu_tca_tid
  port [:asi, :tlu_tca_index] => :asi_tlu_tca_index
  port [:asi, :tlu_mbi_tsa0_fail] => :tlu_mbi_tsa0_fail
  port [:asi, :tlu_mbi_tsa1_fail] => :tlu_mbi_tsa1_fail
  port [:asi, :tlu_mbi_tca_fail] => :tlu_mbi_tca_fail
  port [:asi, :tlu_rngf_cdbus] => :asi_tlu_rngf_cdbus
  port [:asi, :tlu_rngf_cdbus_error] => :tlu_rngf_cdbus_error

  instance :tic, TluTicDp
  port :l2clk => [:tic, :l2clk]
  port :tic_scanin => [:tic, :scan_in]
  port :tcu_pce_ov => [:tic, :tcu_pce_ov]
  port :spc_aclk => [:tic, :spc_aclk]
  port :spc_bclk => [:tic, :spc_bclk]
  port :tcu_scan_en => [:tic, :tcu_scan_en]
  port :tcu_dectest => [:tic, :tcu_dectest]
  port :tcu_muxtest => [:tic, :tcu_muxtest]
  port :cmp_tick_enable => [:tic, :cmp_tick_enable]
  port :asi_rd_tick => [:tic, :asi_rd_tick]
  port :asi_wr_tick => [:tic, :asi_wr_tick]
  port :asi_tca_addr => [:tic, :asi_tca_addr]
  port :asi_tca_addr_valid => [:tic, :asi_tca_addr_valid]
  port :asi_tca_wr => [:tic, :asi_tca_wr]
  port :asi_wr_data_1 => [:tic, :asi_wr_data]
  port :asi_mbist_run => [:tic, :asi_mbist_run]
  port :tic_asi_mbist_cmpsel => [:tic, :asi_mbist_cmpsel]
  port :tca_cmpr_data_in => [:tic, :tca_cmpr_data_in]
  port :cel_ecc => [:tic, :cel_ecc]
  port :exu_address0_e => [:tic, :exu_address0_e]
  port :exu_address1_e => [:tic, :exu_address1_e]
  port [:tic, :scan_out] => :tic_scanout
  port [:tic, :tic_cmpr_addr] => :tic_tic_cmpr_addr
  port [:tic, :tic_cmpr_wr_en] => :tic_cmpr_wr_en
  port [:tic, :tic_cmpr_rd_en] => :tic_cmpr_rd_en
  port [:tic, :tic_asi_data] => :tic_tic_asi_data
  port [:tic, :tic_cmpr_data] => :tic_tic_cmpr_data
  port [:tic, :tic_addr] => :tic_tic_addr
  port [:tic, :tic_not_valid] => :tic_not_valid
  port [:tic, :tic_match] => :tic_match
  port [:tic, :tic_mbist_data] => :tic_tic_mbist_data
  port [:tic, :tic_exu_address0_m] => :tic_tic_exu_address0_m
  port [:tic, :tic_exu_address1_m] => :tic_tic_exu_address1_m
  port [:tic, :tic_exu_address0_b] => :tic_tic_exu_address0_b
  port [:tic, :tic_exu_address1_b] => :tic_tic_exu_address1_b

  instance :tca, N2ComDp32x72Cust
  port :tic_cmpr_addr => [:tca, :wr_adr]
  port :tic_cmpr_wr_en => [:tca, :wr_en]
  port :tic_cmpr_addr => [:tca, :rd_adr]
  port :tic_cmpr_rd_en => [:tca, :rd_en]
  port :tca_din => [:tca, :din]
  port [:tca, :dout] => :tca_dout
  port :l2clk => [:tca, :rdclk]
  port :l2clk => [:tca, :wrclk]
  port :tca_scanin => [:tca, :scan_in]
  port :tcu_pce_ov => [:tca, :tcu_pce_ov]
  port :spc_aclk => [:tca, :tcu_aclk]
  port :spc_bclk => [:tca, :tcu_bclk]
  port :tcu_array_wr_inhibit => [:tca, :tcu_array_wr_inhibit]
  port :tcu_se_scancollar_in => [:tca, :tcu_se_scancollar_in]
  port :bist_clk_mux_sel => [:tca, :bist_clk_mux_sel]
  port :rd_pce => [:tca, :rd_pce]
  port :wr_pce => [:tca, :wr_pce]
  port [:tca, :scan_out] => :tca_scanout

  instance :cep, TluCepDp
  port :l2clk => [:cep, :l2clk]
  port :cep_scanin => [:cep, :scan_in]
  port :tcu_pce_ov => [:cep, :tcu_pce_ov]
  port :spc_aclk => [:cep, :spc_aclk]
  port :spc_bclk => [:cep, :spc_bclk]
  port :tcu_scan_en => [:cep, :tcu_scan_en]
  port :cep_lsu_rngf_cdbus => [:cep, :lsu_rngf_cdbus]
  port :asi_stg1_en => [:cep, :asi_stg1_en]
  port [:cep, :scan_out] => :cep_scanout
  port [:cep, :cep_wr_data] => :cep_cep_wr_data

  instance :ceg, TluEcgDp
  port :ceg_data_in => [:ceg, :data_in]
  port [:ceg, :ecc_out] => :ceg_ecc_out

  instance :cem, TluEemDp
  port :asi_error_tccu => [:cem, :asi_error_inject]
  port :asi_error_mask => [:cem, :asi_error_mask]
  port :asi_mbist_ecc_in => [:cem, :asi_mbist_ecc_in]
  port :asi_mbist_run => [:cem, :asi_mbist_run]
  port :ceg_ecc => [:cem, :ecc_in]
  port [:cem, :ecc_out] => :cem_ecc_out

  instance :cel, TluCelDp
  port :l2clk => [:cel, :l2clk]
  port :cel_scanin => [:cel, :scan_in]
  port :tcu_pce_ov => [:cel, :tcu_pce_ov]
  port :spc_aclk => [:cel, :spc_aclk]
  port :spc_bclk => [:cel, :spc_bclk]
  port :tcu_scan_en => [:cel, :tcu_scan_en]
  port :tlu_cerer_tccp => [:cel, :tlu_cerer_tccp]
  port :tlu_cerer_tcup => [:cel, :tlu_cerer_tcup]
  port :tlu_cerer_tccd => [:cel, :tlu_cerer_tccd]
  port :tlu_cerer_tcud => [:cel, :tlu_cerer_tcud]
  port :ced_syndrome => [:cel, :ced_syndrome]
  port :tca_ecc => [:cel, :tca_ecc]
  port :ced_cecc_err => [:cel, :ced_cecc_err]
  port :ced_uecc_err => [:cel, :ced_uecc_err]
  port :asi_tccup_in => [:cel, :asi_tccup_in]
  port :asi_tccud_in => [:cel, :asi_tccud_in]
  port [:cel, :scan_out] => :cel_scanout
  port [:cel, :cel_syndrome] => :cel_cel_syndrome
  port [:cel, :cel_ecc] => :cel_cel_ecc
  port [:cel, :cel_crit_ecc] => :cel_cel_crit_ecc
  port [:cel, :cel_tccp] => :cel_tccp
  port [:cel, :cel_tcup] => :cel_tcup
  port [:cel, :cel_tccd] => :cel_tccd
  port [:cel, :cel_tcud] => :cel_tcud

  instance :ced, TluEcdDp
  port :ced_data_in => [:ced, :data_in]
  port :cel_crit_ecc => [:ced, :ecc_in]
  port :ced_cerer_ce => [:ced, :cerer_ce]
  port :ced_cerer_ue => [:ced, :cerer_ue]
  port [:ced, :syndrome] => :ced_syndrome_2
  port [:ced, :cecc_err] => :ced_cecc_err
  port [:ced, :uecc_err] => :ced_uecc_err
  port [:ced, :uecc_err_] => :ced_uecc_err__unused

  instance :cer, TluCerDp
  port :l2clk => [:cer, :l2clk]
  port :cer_scanin => [:cer, :scan_in]
  port :tcu_pce_ov => [:cer, :tcu_pce_ov]
  port :spc_aclk => [:cer, :spc_aclk]
  port :spc_bclk => [:cer, :spc_bclk]
  port :tcu_scan_en => [:cer, :tcu_scan_en]
  port :asi_rd_cerer => [:cer, :asi_rd_cerer]
  port :asi_rd_ceter => [:cer, :asi_rd_ceter]
  port :asi_wr_cerer => [:cer, :asi_wr_cerer]
  port :asi_ceter_tid => [:cer, :asi_ceter_tid]
  port :asi_wr_ceter => [:cer, :asi_wr_ceter]
  port :asi_wr_data_0 => [:cer, :asi_wr_data]
  port :cth_asi_data => [:cer, :cth_asi_data]
  port [:cer, :scan_out] => :cer_scanout
  port [:cer, :cer_asi_data] => :cer_cer_asi_data
  port [:cer, :tlu_cerer_ittp] => :tlu_cerer_ittp
  port [:cer, :tlu_cerer_itdp] => :tlu_cerer_itdp
  port [:cer, :tlu_cerer_ittm] => :tlu_cerer_ittm
  port [:cer, :tlu_cerer_hwtwmu] => :tlu_cerer_hwtwmu
  port [:cer, :tlu_cerer_hwtwl2] => :tlu_cerer_hwtwl2
  port [:cer, :tlu_cerer_icl2c] => :tlu_cerer_icl2c
  port [:cer, :tlu_cerer_icl2u] => :tlu_cerer_icl2u
  port [:cer, :tlu_cerer_icl2nd] => :tlu_cerer_icl2nd
  port [:cer, :tlu_cerer_irf] => :tlu_cerer_irf
  port [:cer, :tlu_cerer_frf] => :tlu_cerer_frf
  port [:cer, :tlu_cerer_dttp] => :tlu_cerer_dttp
  port [:cer, :tlu_cerer_dttm] => :tlu_cerer_dttm
  port [:cer, :tlu_cerer_dtdp] => :tlu_cerer_dtdp
  port [:cer, :tlu_cerer_dcl2c] => :tlu_cerer_dcl2c
  port [:cer, :tlu_cerer_dcl2u] => :tlu_cerer_dcl2u
  port [:cer, :tlu_cerer_dcl2nd] => :tlu_cerer_dcl2nd
  port [:cer, :tlu_cerer_sbdlc] => :tlu_cerer_sbdlc
  port [:cer, :tlu_cerer_sbdlu] => :tlu_cerer_sbdlu
  port [:cer, :tlu_cerer_mrau] => :tlu_cerer_mrau
  port [:cer, :tlu_cerer_tsac] => :tlu_cerer_tsac
  port [:cer, :tlu_cerer_tsau] => :tlu_cerer_tsau
  port [:cer, :tlu_cerer_scac] => :tlu_cerer_scac
  port [:cer, :tlu_cerer_scau] => :tlu_cerer_scau
  port [:cer, :tlu_cerer_tccp] => :tlu_cerer_tccp
  port [:cer, :tlu_cerer_tcup] => :tlu_cerer_tcup
  port [:cer, :tlu_cerer_sbapp] => :tlu_cerer_sbapp
  port [:cer, :tlu_cerer_l2c_socc] => :tlu_cerer_l2c_socc
  port [:cer, :tlu_cerer_l2u_socu] => :tlu_cerer_l2u_socu
  port [:cer, :tlu_cerer_l2nd] => :tlu_cerer_l2nd
  port [:cer, :tlu_cerer_icvp] => :tlu_cerer_icvp
  port [:cer, :tlu_cerer_ictp] => :tlu_cerer_ictp
  port [:cer, :tlu_cerer_ictm] => :tlu_cerer_ictm
  port [:cer, :tlu_cerer_icdp] => :tlu_cerer_icdp
  port [:cer, :tlu_cerer_dcvp] => :tlu_cerer_dcvp
  port [:cer, :tlu_cerer_dctp] => :tlu_cerer_dctp
  port [:cer, :tlu_cerer_dctm] => :tlu_cerer_dctm
  port [:cer, :tlu_cerer_dcdp] => :tlu_cerer_dcdp
  port [:cer, :tlu_cerer_sbdpc] => :tlu_cerer_sbdpc
  port [:cer, :tlu_cerer_sbdpu] => :tlu_cerer_sbdpu
  port [:cer, :tlu_cerer_mamu] => :tlu_cerer_mamu
  port [:cer, :tlu_cerer_tccd] => :tlu_cerer_tccd
  port [:cer, :tlu_cerer_tcud] => :tlu_cerer_tcud
  port [:cer, :tlu_cerer_mal2c] => :tlu_cerer_mal2c
  port [:cer, :tlu_cerer_mal2u] => :tlu_cerer_mal2u
  port [:cer, :tlu_cerer_mal2nd] => :tlu_cerer_mal2nd
  port [:cer, :tlu_cerer_cwql2c] => :tlu_cerer_cwql2c
  port [:cer, :tlu_cerer_cwql2u] => :tlu_cerer_cwql2u
  port [:cer, :tlu_cerer_cwql2nd] => :tlu_cerer_cwql2nd
  port [:cer, :tlu_ceter_pscce] => :cer_tlu_ceter_pscce
  port [:cer, :tlu_ceter_de] => :cer_tlu_ceter_de
  port [:cer, :tlu_ceter_dhcce] => :cer_tlu_ceter_dhcce

  instance :ras, TluRasCtl
  port :l2clk => [:ras, :l2clk]
  port :ras_scanin => [:ras, :scan_in]
  port :tcu_pce_ov => [:ras, :tcu_pce_ov]
  port :spc_aclk => [:ras, :spc_aclk]
  port :spc_bclk => [:ras, :spc_bclk]
  port :tcu_scan_en => [:ras, :tcu_scan_en]
  port :spc_aclk_wmr => [:ras, :spc_aclk_wmr]
  port :ras_wmr_scanin => [:ras, :wmr_scan_in]
  port :lsu_tlu_pmen => [:ras, :lsu_tlu_pmen]
  port :ftu_excp_way_d => [:ras, :ftu_excp_way_d]
  port :ftu_excp_tid_d => [:ras, :ftu_excp_tid_d]
  port :ftu_excp_way_valid_d => [:ras, :ftu_excp_way_valid_d]
  port :dec_exc0_m => [:ras, :dec_exc0_m]
  port :dec_exc1_m => [:ras, :dec_exc1_m]
  port :dec_icache_perr_m => [:ras, :dec_icache_perr_m]
  port :dec_tid0_m => [:ras, :dec_tid0_m]
  port :dec_tid1_m => [:ras, :dec_tid1_m]
  port :dec_inst_valid_m => [:ras, :dec_inst_valid_m]
  port :dec_fgu_inst_m => [:ras, :dec_fgu_inst_m]
  port :dec_lsu_inst_m => [:ras, :dec_lsu_inst_m]
  port :dec_flush_b => [:ras, :dec_flush_b]
  port :fls_irf_cecc_b => [:ras, :fls_irf_cecc_b]
  port :fls_irf_uecc_b => [:ras, :fls_irf_uecc_b]
  port :fls_kill_irf_ecc_w => [:ras, :fls_kill_irf_ecc_w]
  port :exu0_ecc_addr_m => [:ras, :exu0_ecc_addr_m]
  port :exu1_ecc_addr_m => [:ras, :exu1_ecc_addr_m]
  port :exu0_ecc_check_m => [:ras, :exu0_ecc_check_m]
  port :exu1_ecc_check_m => [:ras, :exu1_ecc_check_m]
  port :fls_f_cecc_w => [:ras, :fls_f_cecc_w]
  port :fls_f_uecc_w => [:ras, :fls_f_uecc_w]
  port :fgu_ecc_addr_fx2 => [:ras, :fgu_ecc_addr_fx2]
  port :fgu_ecc_check_fx2 => [:ras, :fgu_ecc_check_fx2]
  port :fgu_pdist_beat2_fx1 => [:ras, :fgu_pdist_beat2_fx1]
  port :lsu_tlu_twocycle_m => [:ras, :lsu_tlu_twocycle_m]
  port :lsu_block_store_b => [:ras, :lsu_block_store_b]
  port :fls_load_dsfar => [:ras, :fls_load_dsfar]
  port :fls_ipe_dme_request => [:ras, :fls_ipe_dme_request]
  port :lsu_dttp_err_b => [:ras, :lsu_dttp_err_b]
  port :lsu_dtdp_err_b => [:ras, :lsu_dtdp_err_b]
  port :lsu_dtmh_err_b => [:ras, :lsu_dtmh_err_b]
  port :lsu_dcmh_err_g => [:ras, :lsu_dcmh_err_g]
  port :lsu_dcvp_err_g => [:ras, :lsu_dcvp_err_g]
  port :lsu_dctp_err_g => [:ras, :lsu_dctp_err_g]
  port :lsu_dcdp_err_g => [:ras, :lsu_dcdp_err_g]
  port :lsu_dcl2c_err_g => [:ras, :lsu_dcl2c_err_g]
  port :lsu_dcl2u_err_g => [:ras, :lsu_dcl2u_err_g]
  port :lsu_dcl2nd_err_g => [:ras, :lsu_dcl2nd_err_g]
  port :lsu_dcsoc_err_g => [:ras, :lsu_dcsoc_err_g]
  port :lsu_dcerr_tid_g => [:ras, :lsu_dcerr_tid_g]
  port :lsu_dcerr_sfar_g => [:ras, :lsu_dcerr_sfar_g]
  port :lsu_sbdlc_err_g => [:ras, :lsu_sbdlc_err_g]
  port :lsu_sbdlu_err_g => [:ras, :lsu_sbdlu_err_g]
  port :lsu_sbdpc_err_g => [:ras, :lsu_sbdpc_err_g]
  port :lsu_sbdpu_err_g => [:ras, :lsu_sbdpu_err_g]
  port :lsu_sbapp_err_g => [:ras, :lsu_sbapp_err_g]
  port :lsu_sbdiou_err_g => [:ras, :lsu_sbdiou_err_g]
  port :lsu_stberr_tid_g => [:ras, :lsu_stberr_tid_g]
  port :lsu_stberr_index_g => [:ras, :lsu_stberr_index_g]
  port :lsu_stberr_priv_g => [:ras, :lsu_stberr_priv_g]
  port :lsu_stb_flush_g => [:ras, :lsu_stb_flush_g]
  port :cel_tccp => [:ras, :cel_tccp]
  port :cel_tcup => [:ras, :cel_tcup]
  port :cel_syndrome => [:ras, :cel_syndrome]
  port :tlu_tca_tid => [:ras, :tlu_tca_tid]
  port :tlu_tca_index => [:ras, :tlu_tca_index]
  port :tlu_tsac => [:ras, :tlu_tsac]
  port :tlu_tsau => [:ras, :tlu_tsau]
  port :asi_tsac => [:ras, :asi_tsac]
  port :asi_tsau => [:ras, :asi_tsau]
  port :asi_tsacu_tid => [:ras, :asi_tsacu_tid]
  port :tlu_tccd => [:ras, :tlu_tccd]
  port :tlu_tcud => [:ras, :tlu_tcud]
  port :tlu_tca_index_0 => [:ras, :tlu_tca_index_0]
  port :tlu_tca_index_1 => [:ras, :tlu_tca_index_1]
  port :tsd_pc_0_w => [:ras, :tsd_pc_0_w]
  port :tsd_pc_1_w => [:ras, :tsd_pc_1_w]
  port :fls_flush => [:ras, :fls_flush]
  port :fls_disrupting_flush_w => [:ras, :fls_disrupting_flush_w]
  port :trl_gl0 => [:ras, :trl_gl0]
  port :trl_gl1 => [:ras, :trl_gl1]
  port :trl_gl2 => [:ras, :trl_gl2]
  port :trl_gl3 => [:ras, :trl_gl3]
  port :trl_gl4 => [:ras, :trl_gl4]
  port :trl_gl5 => [:ras, :trl_gl5]
  port :trl_gl6 => [:ras, :trl_gl6]
  port :trl_gl7 => [:ras, :trl_gl7]
  port :mmu_asi_cecc => [:ras, :mmu_asi_cecc]
  port :mmu_asi_uecc => [:ras, :mmu_asi_uecc]
  port :mmu_asi_index => [:ras, :mmu_asi_index]
  port :mmu_asi_mra_not_sca => [:ras, :mmu_asi_mra_not_sca]
  port :mmu_i_l2cerr => [:ras, :mmu_i_l2cerr]
  port :mmu_d_l2cerr => [:ras, :mmu_d_l2cerr]
  port :mmu_i_eccerr => [:ras, :mmu_i_eccerr]
  port :mmu_d_eccerr => [:ras, :mmu_d_eccerr]
  port :mmu_thr0_err_type => [:ras, :mmu_thr0_err_type]
  port :mmu_thr1_err_type => [:ras, :mmu_thr1_err_type]
  port :mmu_thr2_err_type => [:ras, :mmu_thr2_err_type]
  port :mmu_thr3_err_type => [:ras, :mmu_thr3_err_type]
  port :mmu_thr4_err_type => [:ras, :mmu_thr4_err_type]
  port :mmu_thr5_err_type => [:ras, :mmu_thr5_err_type]
  port :mmu_thr6_err_type => [:ras, :mmu_thr6_err_type]
  port :mmu_thr7_err_type => [:ras, :mmu_thr7_err_type]
  port :mmu_thr0_err_index => [:ras, :mmu_thr0_err_index]
  port :mmu_thr1_err_index => [:ras, :mmu_thr1_err_index]
  port :mmu_thr2_err_index => [:ras, :mmu_thr2_err_index]
  port :mmu_thr3_err_index => [:ras, :mmu_thr3_err_index]
  port :mmu_thr4_err_index => [:ras, :mmu_thr4_err_index]
  port :mmu_thr5_err_index => [:ras, :mmu_thr5_err_index]
  port :mmu_thr6_err_index => [:ras, :mmu_thr6_err_index]
  port :mmu_thr7_err_index => [:ras, :mmu_thr7_err_index]
  port :ras_spu_tlu_mamu_err_req_v => [:ras, :spu_tlu_mamu_err_req_v]
  port :spu_tlu_mamu_err_req => [:ras, :spu_tlu_mamu_err_req]
  port :ras_spu_tlu_ma_int_req => [:ras, :spu_tlu_ma_int_req]
  port :ras_spu_tlu_cwq_int_req => [:ras, :spu_tlu_cwq_int_req]
  port :spu_tlu_l2_error => [:ras, :spu_tlu_l2_error]
  port :cxi_l2_soc_sre => [:ras, :cxi_l2_soc_sre]
  port :cxi_l2_soc_err_type => [:ras, :cxi_l2_soc_err_type]
  port :cxi_l2_soc_tid => [:ras, :cxi_l2_soc_tid]
  port :cxi_l2_err => [:ras, :cxi_l2_err]
  port :cxi_soc_err => [:ras, :cxi_soc_err]
  port :asi_rd_isfsr => [:ras, :asi_rd_isfsr]
  port :asi_rd_dsfsr => [:ras, :asi_rd_dsfsr]
  port :asi_rd_dsfar => [:ras, :asi_rd_dsfar]
  port :asi_rd_desr => [:ras, :asi_rd_desr]
  port :asi_rd_fesr => [:ras, :asi_rd_fesr]
  port :asi_rd_tid => [:ras, :asi_rd_tid]
  port :asi_wr_isfsr => [:ras, :asi_wr_isfsr]
  port :asi_wr_dsfsr => [:ras, :asi_wr_dsfsr]
  port :ras_asi_wr_data => [:ras, :asi_wr_data]
  port :dfd_desr_f => [:ras, :dfd_desr_f]
  port :dfd_desr_s => [:ras, :dfd_desr_s]
  port :dfd_fesr_f => [:ras, :dfd_fesr_f]
  port :dfd_fesr_priv_0 => [:ras, :dfd_fesr_priv_0]
  port :dfd_fesr_priv_1 => [:ras, :dfd_fesr_priv_1]
  port :dfd_fesr_priv_2 => [:ras, :dfd_fesr_priv_2]
  port :dfd_fesr_priv_3 => [:ras, :dfd_fesr_priv_3]
  port :dfd_fesr_priv_4 => [:ras, :dfd_fesr_priv_4]
  port :dfd_fesr_priv_5 => [:ras, :dfd_fesr_priv_5]
  port :dfd_fesr_priv_6 => [:ras, :dfd_fesr_priv_6]
  port :dfd_fesr_priv_7 => [:ras, :dfd_fesr_priv_7]
  port [:ras, :wmr_scan_out] => :ras_wmr_scanout
  port [:ras, :scan_out] => :ras_scanout
  port [:ras, :ras_asi_data] => :ras_ras_asi_data
  port [:ras, :ras_dsfar_0] => :ras_ras_dsfar_0
  port [:ras, :ras_dsfar_1] => :ras_ras_dsfar_1
  port [:ras, :ras_dsfar_2] => :ras_ras_dsfar_2
  port [:ras, :ras_dsfar_3] => :ras_ras_dsfar_3
  port [:ras, :ras_dsfar_4] => :ras_ras_dsfar_4
  port [:ras, :ras_dsfar_5] => :ras_ras_dsfar_5
  port [:ras, :ras_dsfar_6] => :ras_ras_dsfar_6
  port [:ras, :ras_dsfar_7] => :ras_ras_dsfar_7
  port [:ras, :ras_dsfar_sel_lsu_va] => :ras_ras_dsfar_sel_lsu_va
  port [:ras, :ras_dsfar_sel_ras] => :ras_ras_dsfar_sel_ras
  port [:ras, :ras_dsfar_sel_tsa] => :ras_ras_dsfar_sel_tsa
  port [:ras, :ras_rd_dsfar] => :ras_ras_rd_dsfar
  port [:ras, :ras_desr_et_0] => :ras_ras_desr_et_0
  port [:ras, :ras_desr_et_1] => :ras_ras_desr_et_1
  port [:ras, :ras_desr_et_2] => :ras_ras_desr_et_2
  port [:ras, :ras_desr_et_3] => :ras_ras_desr_et_3
  port [:ras, :ras_desr_et_4] => :ras_ras_desr_et_4
  port [:ras, :ras_desr_et_5] => :ras_ras_desr_et_5
  port [:ras, :ras_desr_et_6] => :ras_ras_desr_et_6
  port [:ras, :ras_desr_et_7] => :ras_ras_desr_et_7
  port [:ras, :ras_desr_ea_0] => :ras_ras_desr_ea_0
  port [:ras, :ras_desr_ea_1] => :ras_ras_desr_ea_1
  port [:ras, :ras_desr_ea_2] => :ras_ras_desr_ea_2
  port [:ras, :ras_desr_ea_3] => :ras_ras_desr_ea_3
  port [:ras, :ras_desr_ea_4] => :ras_ras_desr_ea_4
  port [:ras, :ras_desr_ea_5] => :ras_ras_desr_ea_5
  port [:ras, :ras_desr_ea_6] => :ras_ras_desr_ea_6
  port [:ras, :ras_desr_ea_7] => :ras_ras_desr_ea_7
  port [:ras, :ras_desr_me_0] => :ras_desr_me_0
  port [:ras, :ras_desr_me_1] => :ras_desr_me_1
  port [:ras, :ras_desr_me_2] => :ras_desr_me_2
  port [:ras, :ras_desr_me_3] => :ras_desr_me_3
  port [:ras, :ras_desr_me_4] => :ras_desr_me_4
  port [:ras, :ras_desr_me_5] => :ras_desr_me_5
  port [:ras, :ras_desr_me_6] => :ras_desr_me_6
  port [:ras, :ras_desr_me_7] => :ras_desr_me_7
  port [:ras, :ras_desr_en] => :ras_ras_desr_en
  port [:ras, :ras_write_desr_1st] => :ras_ras_write_desr_1st
  port [:ras, :ras_write_desr_2nd] => :ras_ras_write_desr_2nd
  port [:ras, :ras_rd_desr] => :ras_ras_rd_desr
  port [:ras, :ras_fesr_et_0] => :ras_ras_fesr_et_0
  port [:ras, :ras_fesr_et_1] => :ras_ras_fesr_et_1
  port [:ras, :ras_fesr_et_2] => :ras_ras_fesr_et_2
  port [:ras, :ras_fesr_et_3] => :ras_ras_fesr_et_3
  port [:ras, :ras_fesr_et_4] => :ras_ras_fesr_et_4
  port [:ras, :ras_fesr_et_5] => :ras_ras_fesr_et_5
  port [:ras, :ras_fesr_et_6] => :ras_ras_fesr_et_6
  port [:ras, :ras_fesr_et_7] => :ras_ras_fesr_et_7
  port [:ras, :ras_fesr_ea_0] => :ras_ras_fesr_ea_0
  port [:ras, :ras_fesr_ea_1] => :ras_ras_fesr_ea_1
  port [:ras, :ras_fesr_ea_2] => :ras_ras_fesr_ea_2
  port [:ras, :ras_fesr_ea_3] => :ras_ras_fesr_ea_3
  port [:ras, :ras_fesr_ea_4] => :ras_ras_fesr_ea_4
  port [:ras, :ras_fesr_ea_5] => :ras_ras_fesr_ea_5
  port [:ras, :ras_fesr_ea_6] => :ras_ras_fesr_ea_6
  port [:ras, :ras_fesr_ea_7] => :ras_ras_fesr_ea_7
  port [:ras, :ras_fesr_en] => :ras_ras_fesr_en
  port [:ras, :ras_write_fesr] => :ras_ras_write_fesr
  port [:ras, :ras_fesr_priv] => :ras_ras_fesr_priv
  port [:ras, :ras_update_priv] => :ras_ras_update_priv
  port [:ras, :ras_rd_fesr] => :ras_ras_rd_fesr
  port [:ras, :ras_precise_error] => :ras_ras_precise_error
  port [:ras, :ras_disrupting_error] => :ras_ras_disrupting_error
  port [:ras, :ras_deferred_error] => :ras_ras_deferred_error

  instance :dfd, TluDfdDp
  port :l2clk => [:dfd, :l2clk]
  port :tcu_pce_ov => [:dfd, :tcu_pce_ov]
  port :spc_aclk => [:dfd, :spc_aclk]
  port :spc_bclk => [:dfd, :spc_bclk]
  port :tcu_scan_en => [:dfd, :tcu_scan_en]
  port :dfd_scanin => [:dfd, :scan_in]
  port :tcu_scan_en_wmr => [:dfd, :tcu_scan_en_wmr]
  port :spc_aclk_wmr => [:dfd, :spc_aclk_wmr]
  port :dfd_wmr_scanin => [:dfd, :wmr_scan_in]
  port :lsu_va_b => [:dfd, :lsu_va_b]
  port :pct0_target_b => [:dfd, :pct0_target_b]
  port :pct1_target_b => [:dfd, :pct1_target_b]
  port :tic_exu_address0_b => [:dfd, :tic_exu_address0_b]
  port :tic_exu_address1_b => [:dfd, :tic_exu_address1_b]
  port :fls0_dfd_lsu_inst_b => [:dfd, :fls0_dfd_lsu_inst_b]
  port :fls1_dfd_lsu_inst_b => [:dfd, :fls1_dfd_lsu_inst_b]
  port :tel0_syndrome => [:dfd, :tel0_syndrome]
  port :tel1_syndrome => [:dfd, :tel1_syndrome]
  port :tlu_tsa_index_0 => [:dfd, :tlu_tsa_index_0]
  port :tlu_tsa_index_1 => [:dfd, :tlu_tsa_index_1]
  port :ras_dsfar_0 => [:dfd, :ras_dsfar_0]
  port :ras_dsfar_1 => [:dfd, :ras_dsfar_1]
  port :ras_dsfar_2 => [:dfd, :ras_dsfar_2]
  port :ras_dsfar_3 => [:dfd, :ras_dsfar_3]
  port :ras_dsfar_4 => [:dfd, :ras_dsfar_4]
  port :ras_dsfar_5 => [:dfd, :ras_dsfar_5]
  port :ras_dsfar_6 => [:dfd, :ras_dsfar_6]
  port :ras_dsfar_7 => [:dfd, :ras_dsfar_7]
  port :ras_dsfar_sel_lsu_va => [:dfd, :ras_dsfar_sel_lsu_va]
  port :ras_dsfar_sel_ras => [:dfd, :ras_dsfar_sel_ras]
  port :ras_dsfar_sel_tsa => [:dfd, :ras_dsfar_sel_tsa]
  port :ras_desr_et_0 => [:dfd, :ras_desr_et_0]
  port :ras_desr_et_1 => [:dfd, :ras_desr_et_1]
  port :ras_desr_et_2 => [:dfd, :ras_desr_et_2]
  port :ras_desr_et_3 => [:dfd, :ras_desr_et_3]
  port :ras_desr_et_4 => [:dfd, :ras_desr_et_4]
  port :ras_desr_et_5 => [:dfd, :ras_desr_et_5]
  port :ras_desr_et_6 => [:dfd, :ras_desr_et_6]
  port :ras_desr_et_7 => [:dfd, :ras_desr_et_7]
  port :ras_desr_ea_0 => [:dfd, :ras_desr_ea_0]
  port :ras_desr_ea_1 => [:dfd, :ras_desr_ea_1]
  port :ras_desr_ea_2 => [:dfd, :ras_desr_ea_2]
  port :ras_desr_ea_3 => [:dfd, :ras_desr_ea_3]
  port :ras_desr_ea_4 => [:dfd, :ras_desr_ea_4]
  port :ras_desr_ea_5 => [:dfd, :ras_desr_ea_5]
  port :ras_desr_ea_6 => [:dfd, :ras_desr_ea_6]
  port :ras_desr_ea_7 => [:dfd, :ras_desr_ea_7]
  port :ras_desr_me_0 => [:dfd, :ras_desr_me_0]
  port :ras_desr_me_1 => [:dfd, :ras_desr_me_1]
  port :ras_desr_me_2 => [:dfd, :ras_desr_me_2]
  port :ras_desr_me_3 => [:dfd, :ras_desr_me_3]
  port :ras_desr_me_4 => [:dfd, :ras_desr_me_4]
  port :ras_desr_me_5 => [:dfd, :ras_desr_me_5]
  port :ras_desr_me_6 => [:dfd, :ras_desr_me_6]
  port :ras_desr_me_7 => [:dfd, :ras_desr_me_7]
  port :ras_desr_en => [:dfd, :ras_desr_en]
  port :ras_write_desr_1st => [:dfd, :ras_write_desr_1st]
  port :ras_write_desr_2nd => [:dfd, :ras_write_desr_2nd]
  port :ras_fesr_et_0 => [:dfd, :ras_fesr_et_0]
  port :ras_fesr_et_1 => [:dfd, :ras_fesr_et_1]
  port :ras_fesr_et_2 => [:dfd, :ras_fesr_et_2]
  port :ras_fesr_et_3 => [:dfd, :ras_fesr_et_3]
  port :ras_fesr_et_4 => [:dfd, :ras_fesr_et_4]
  port :ras_fesr_et_5 => [:dfd, :ras_fesr_et_5]
  port :ras_fesr_et_6 => [:dfd, :ras_fesr_et_6]
  port :ras_fesr_et_7 => [:dfd, :ras_fesr_et_7]
  port :ras_fesr_ea_0 => [:dfd, :ras_fesr_ea_0]
  port :ras_fesr_ea_1 => [:dfd, :ras_fesr_ea_1]
  port :ras_fesr_ea_2 => [:dfd, :ras_fesr_ea_2]
  port :ras_fesr_ea_3 => [:dfd, :ras_fesr_ea_3]
  port :ras_fesr_ea_4 => [:dfd, :ras_fesr_ea_4]
  port :ras_fesr_ea_5 => [:dfd, :ras_fesr_ea_5]
  port :ras_fesr_ea_6 => [:dfd, :ras_fesr_ea_6]
  port :ras_fesr_ea_7 => [:dfd, :ras_fesr_ea_7]
  port :ras_fesr_en => [:dfd, :ras_fesr_en]
  port :ras_write_fesr => [:dfd, :ras_write_fesr]
  port :ras_fesr_priv => [:dfd, :ras_fesr_priv]
  port :ras_update_priv => [:dfd, :ras_update_priv]
  port :ras_asi_data => [:dfd, :ras_asi_data]
  port :ras_rd_dsfar => [:dfd, :ras_rd_dsfar]
  port :ras_rd_desr => [:dfd, :ras_rd_desr]
  port :ras_rd_fesr => [:dfd, :ras_rd_fesr]
  port :asi_wr_dsfar => [:dfd, :asi_wr_dsfar]
  port :cth_wr_data => [:dfd, :asi_wr_data]
  port [:dfd, :scan_out] => :dfd_scanout
  port [:dfd, :wmr_scan_out] => :dfd_wmr_scanout
  port [:dfd, :dfd_desr_f] => :dfd_dfd_desr_f
  port [:dfd, :dfd_desr_s] => :dfd_dfd_desr_s
  port [:dfd, :dfd_fls_desr_f] => :dfd_dfd_fls_desr_f
  port [:dfd, :dfd_fls_desr_s] => :dfd_dfd_fls_desr_s
  port [:dfd, :dfd_fesr_f] => :dfd_dfd_fesr_f
  port [:dfd, :dfd_fesr_priv_0] => :dfd_dfd_fesr_priv_0
  port [:dfd, :dfd_fesr_priv_1] => :dfd_dfd_fesr_priv_1
  port [:dfd, :dfd_fesr_priv_2] => :dfd_dfd_fesr_priv_2
  port [:dfd, :dfd_fesr_priv_3] => :dfd_dfd_fesr_priv_3
  port [:dfd, :dfd_fesr_priv_4] => :dfd_dfd_fesr_priv_4
  port [:dfd, :dfd_fesr_priv_5] => :dfd_dfd_fesr_priv_5
  port [:dfd, :dfd_fesr_priv_6] => :dfd_dfd_fesr_priv_6
  port [:dfd, :dfd_fesr_priv_7] => :dfd_dfd_fesr_priv_7
  port [:dfd, :dfd_asi_data] => :dfd_dfd_asi_data
  port [:dfd, :dfd_asi_desr] => :dfd_dfd_asi_desr

  instance :sse, TluSseDp
  port :l2clk => [:sse, :l2clk]
  port :tcu_pce_ov => [:sse, :tcu_pce_ov]
  port :spc_aclk => [:sse, :spc_aclk]
  port :spc_bclk => [:sse, :spc_bclk]
  port :tcu_scan_en => [:sse, :tcu_scan_en]
  port :sse_scanin => [:sse, :scan_in]
  port :tcu_shscan_clk_stop => [:sse, :tcu_shscan_clk_stop]
  port :trl1_shscanid_2 => [:sse, :trl1_shscanid_2]
  port :fls_ss_update_pc_w => [:sse, :fls_ss_update_pc_w]
  port :pct0_shadow_pc_d => [:sse, :pct0_shadow_pc_d]
  port :pct1_shadow_pc_d => [:sse, :pct1_shadow_pc_d]
  port :fls0_spc_hardstop_request => [:sse, :fls0_spc_hardstop_request]
  port :fls0_spc_softstop_request => [:sse, :fls0_spc_softstop_request]
  port :fls0_spc_trigger_pulse => [:sse, :fls0_spc_trigger_pulse]
  port :fls1_spc_hardstop_request => [:sse, :fls1_spc_hardstop_request]
  port :fls1_spc_softstop_request => [:sse, :fls1_spc_softstop_request]
  port :fls1_spc_trigger_pulse => [:sse, :fls1_spc_trigger_pulse]
  port [:sse, :scan_out] => :sse_scanout
  port [:sse, :sse_shscan_clk_stop] => :sse_shscan_clk_stop
  port [:sse, :sse_shadow_pc] => :sse_sse_shadow_pc
  port [:sse, :tlu_hardstop_request] => :tlu_hardstop_request
  port [:sse, :tlu_softstop_request] => :tlu_softstop_request
  port [:sse, :tlu_trigger_pulse] => :tlu_trigger_pulse

  instance :ssd, TluSsdDp
  port :shscan_l2clk => [:ssd, :shscan_l2clk]
  port :tcu_shscan_scan_in => [:ssd, :tcu_shscan_scan_in]
  port :tcu_shscan_pce_ov => [:ssd, :tcu_shscan_pce_ov]
  port :tcu_shscan_aclk => [:ssd, :tcu_shscan_aclk]
  port :tcu_shscan_bclk => [:ssd, :tcu_shscan_bclk]
  port :tcu_shscan_scan_en => [:ssd, :tcu_shscan_scan_en]
  port :trl1_shscanid_2 => [:ssd, :trl1_shscanid_2]
  port :sse_shscan_clk_stop => [:ssd, :sse_shscan_clk_stop]
  port :sse_shadow_pc => [:ssd, :sse_shadow_pc]
  port :tsd0_shadow_pstate => [:ssd, :tsd0_shadow_pstate]
  port :tsd1_shadow_pstate => [:ssd, :tsd1_shadow_pstate]
  port :tsd0_shadow_tpc => [:ssd, :tsd0_shadow_tpc]
  port :tsd1_shadow_tpc => [:ssd, :tsd1_shadow_tpc]
  port :tsd0_shadow_tt => [:ssd, :tsd0_shadow_tt]
  port :tsd1_shadow_tt => [:ssd, :tsd1_shadow_tt]
  port :trl0_shadow_tl => [:ssd, :trl0_shadow_tl]
  port :trl1_shadow_tl => [:ssd, :trl1_shadow_tl]
  port :trl0_tl_for_tt => [:ssd, :trl0_tl_for_tt]
  port :trl1_tl_for_tt => [:ssd, :trl1_tl_for_tt]
  port [:ssd, :spc_shscan_scan_out] => :spc_shscan_scan_out

  instance :mbd, TluMbdDp
  port :asi_mbd_compare_data => [:mbd, :asi_mbd_compare_data]
  port :asi_mbd_sel_tsd0 => [:mbd, :asi_mbd_sel_tsd0]
  port :asi_mbd_sel_tsd1 => [:mbd, :asi_mbd_sel_tsd1]
  port :asi_mbd_sel_tic => [:mbd, :asi_mbd_sel_tic]
  port :tic_mbist_data => [:mbd, :tic_mbist_data]
  port :tsd0_mbist_data => [:mbd, :tsd0_mbist_data]
  port :tsd1_mbist_data => [:mbd, :tsd1_mbist_data]
  port :tlu_pc_0_prebuf_d => [:mbd, :tlu_pc_0_prebuf_d]
  port [:mbd, :mbd_compare] => :mbd_compare
  port [:mbd, :tlu_pc_0_d] => :mbd_tlu_pc_0_d

  behavior do
    tlu_cerer_sbdiou <= tlu_cerer_sbdpu
    rd_pce <= lit(1, width: 1)
    wr_pce <= lit(1, width: 1)
    bist_clk_mux_sel <= lit(0, width: 1)
    tcu_scan_en_wmr <= lb_scan_en_wmr
    teg0_data_in <= cat(
      tsd0_tsd_wr_tpc_oor_va, tsd0_tsd_wr_tnpc_oor_va, tsd0_tsd_wr_tnpc_nonseq, tsd0_wr_gl,
      tsd0_wr_data, tsd0_wr_trap_type, tsd0_wr_tpc[45..21], tsd0_wr_tpc[20..0], tsd0_wr_tnpc
    )
    teg1_data_in <= cat(
      tsd1_tsd_wr_tpc_oor_va, tsd1_tsd_wr_tnpc_oor_va, tsd1_tsd_wr_tnpc_nonseq, tsd1_wr_gl,
      tsd1_wr_data, tsd1_wr_trap_type, tsd1_wr_tpc[45..21], tsd1_wr_tpc[20..0], tsd1_wr_tnpc
    )
    shscan_l2clk <= l2clk
    fls0_scanin <= scan_in
    fls1_scanin <= fls0_scanout
    pct0_scanin <= fls1_scanout
    pct1_scanin <= pct0_scanout
    cxi_scanin <= pct1_scanout
    cth_scanin <= cxi_scanout
    trl0_scanin <= cth_scanout
    trl1_scanin <= trl0_scanout
    tel0_scanin <= trl1_scanout
    tsa0_scanin <= tel0_scanout
    tel1_scanin <= tsa0_scanout
    tsa1_scanin <= tel1_scanout
    tsd0_scanin <= tsa1_scanout
    tsd1_scanin <= tsd0_scanout
    asi_scanin <= tsd1_scanout
    tic_scanin <= asi_scanout
    tca_scanin <= tic_scanout
    cep_scanin <= tca_scanout
    cel_scanin <= cep_scanout
    cer_scanin <= cel_scanout
    ras_scanin <= cer_scanout
    dfd_scanin <= ras_scanout
    sse_scanin <= dfd_scanout
    scan_out <= sse_scanout
    fls0_wmr_scanin <= wmr_scan_in
    fls1_wmr_scanin <= fls0_wmr_scanout
    pct0_wmr_scanin <= fls1_wmr_scanout
    pct1_wmr_scanin <= pct0_wmr_scanout
    cth_wmr_scanin <= pct1_wmr_scanout
    trl0_wmr_scanin <= cth_wmr_scanout
    trl1_wmr_scanin <= trl0_wmr_scanout
    tsd0_wmr_scanin <= trl1_wmr_scanout
    tsd1_wmr_scanin <= tsd0_wmr_scanout
    asi_wmr_scanin <= tsd1_wmr_scanout
    ras_wmr_scanin <= asi_wmr_scanout
    dfd_wmr_scanin <= ras_wmr_scanout
    wmr_scan_out <= dfd_wmr_scanout
    fls0_thread_group <= lit(0, width: 1)
    fls0_trl_shscanid <= cat(trl0_shscanid_2, trl0_shscanid)
    fls0_tcu_core_running <= tcu_core_running[3..0]
    fls0_cxi_xir <= cxi_xir[3..0]
    fls0_cxi_ivt <= cxi_ivt[3..0]
    fls0_dec_raw_pick_p <= dec_raw_pick_p[3..1]
    fls0_dec_inst_valid_m <= dec_inst_valid_m[0]
    fls0_dec_lsu_inst_m <= dec_lsu_inst_m[0]
    fls0_dec_fgu_inst_m <= dec_fgu_inst_m[0]
    fls0_dec_illegal_inst_m <= dec_illegal_inst_m[0]
    fls0_dec_done_inst_m <= dec_done_inst_m[0]
    fls0_dec_retry_inst_m <= dec_retry_inst_m[0]
    fls0_dec_sir_inst_m <= dec_sir_inst_m[0]
    fls0_dec_hpriv_exc_m <= dec_hpriv_exc_m[0]
    fls0_dec_priv_exc_m <= dec_priv_exc_m[0]
    fls0_dec_fpdisable_exc_m <= dec_fpdisable_exc_m[0]
    fls0_dec_br_taken_m <= dec_br_taken_m[0]
    fls0_dec_annul_ds_m <= dec_annul_ds_m[0]
    fls0_dec_ds_m <= dec_ds_m[0]
    fls0_dec_icache_perr_m <= dec_icache_perr_m[0]
    fls0_dec_cti_inst_m <= dec_cti_inst_m[0]
    fls0_dec_flush_b <= dec_flush_b[0]
    fls0_exu_ibp_m <= exu_ibp_m[0]
    fls0_exu_tcc_m <= exu_tcc_m[0]
    fls0_exu_tof_m <= exu_tof_m[0]
    fls0_exu_cecc_m <= exu_cecc_m[0]
    fls0_exu_uecc_m <= exu_uecc_m[0]
    fls0_exu_oor_va_m <= exu_oor_va_m[0]
    fls0_exu_misalign_m <= exu_misalign_m[0]
    fls0_exu_spill_b <= exu_spill_b[0]
    fls0_exu_fill_m <= exu_fill_m[0]
    fls0_exu_normal_b <= exu_normal_b[0]
    fls0_exu_cleanwin_b <= exu_cleanwin_b[0]
    fls0_lsu_trap_flush <= lsu_trap_flush[3..0]
    fls0_lsu_spec_enable <= asi_spec_enable[3..0]
    fls0_lsu_block_store_b <= lsu_block_store_b[3..0]
    fls0_lsu_immu_enable <= asi_immu_enable[3..0]
    fls0_asi_irl_cleared <= asi_irl_cleared[3..0]
    fls0_asi_halt <= asi_halt[3..0]
    fls0_asi_clear_spu_trap_req <= asi_clear_spu_trap_req[3..0]
    fls0_tel_tsacu_exc <= tel0_tel_tsacu_exc
    fls0_mmu_hw_tw_enable <= mmu_hw_tw_enable[3..0]
    fls0_mmu_i_unauth_access <= mmu_i_unauth_access[3..0]
    fls0_mmu_i_tsb_miss <= mmu_i_tsb_miss[3..0]
    fls0_mmu_d_tsb_miss <= mmu_d_tsb_miss[3..0]
    fls0_mmu_i_tte_outofrange <= mmu_i_tte_outofrange[3..0]
    fls0_mmu_d_tte_outofrange <= mmu_d_tte_outofrange[3..0]
    fls0_mmu_i_eccerr <= mmu_i_eccerr[3..0]
    fls0_mmu_d_eccerr <= mmu_d_eccerr[3..0]
    fls0_mmu_thr0_err_type_b1 <= mmu_thr0_err_type[1]
    fls0_mmu_thr1_err_type_b1 <= mmu_thr1_err_type[1]
    fls0_mmu_thr2_err_type_b1 <= mmu_thr2_err_type[1]
    fls0_mmu_thr3_err_type_b1 <= mmu_thr3_err_type[1]
    fls0_pmu_tlu_trap_m <= pmu_tlu_trap_m[3..0]
    fls0_pmu_tlu_debug_event <= pmu_tlu_debug_event[3..0]
    fls0_pct_pc_oor_va_e <= pct0_pct_pc_oor_va_e
    fls0_flsx_flush_lsu_b <= lit(0, width: 1)
    fls0_flsx_flush_fgu_b <= lit(0, width: 1)
    fls0_trl_tl_eq_0 <= trl0_trl_tl_eq_0
    fls0_trl_pil_mask_15 <= trl0_trl_pil_mask_15
    fls0_trl_iln_exc <= trl0_trl_iln_exc
    fls0_trl_hstick_match <= trl0_trl_hstick_match
    fls0_trl_unhalt_ <= trl0_trl_unhalt_
    fls0_trl_tlz_exc <= trl0_trl_tlz_exc
    fls0_trl_nns_exc <= trl0_trl_nns_exc
    fls0_trl_ssc_exc <= trl0_trl_ssc_exc
    fls0_trl_invalidate_pc <= trl0_trl_invalidate_pc
    fls0_trl_invalidate_npc <= trl0_trl_invalidate_npc
    fls0_trl_pc_sel_trap_pc <= trl0_trl_pc_sel_trap_pc
    fls0_trl_fls_npc_en <= trl0_trl_fls_npc_en
    fls0_trl_trap_taken <= trl0_trl_trap_taken
    fls0_trl_core_running_status <= trl0_trl_core_running_status
    fls0_trl_check_rqr <= trl0_tsa_wr_addr[0]
    fls0_tlu_ceter_de <= tlu_ceter_de[3..0]
    fls0_tlu_ceter_dhcce <= tlu_ceter_dhcce[3..0]
    fls0_tsd_hpstate_ibe <= tsd0_tsd_hpstate_ibe
    fls0_tsd_hpstate_hpriv <= tsd0_tsd_hpstate_hpriv
    fls0_tsd_hpstate_red <= tsd0_tsd_hpstate_red
    fls0_tsd_pstate_tct <= tsd0_tsd_pstate_tct
    fls0_tsd_pstate_priv <= tsd0_tsd_pstate_priv
    fls0_tsd_pstate_ie <= tsd0_tsd_pstate_ie
    fls0_tsd_pstate_am <= tsd0_tsd_pstate_am
    fls0_tsd_itlb_bypass <= tsd0_tsd_itlb_bypass
    fls0_asi_check_qr_exc <= asi_check_qr_exc[3..0]
    fls0_dfd_fls_desr_f <= dfd_fls_desr_f[3..0]
    fls0_dfd_fls_desr_s <= dfd_fls_desr_s[3..0]
    fls0_ras_precise_error <= ras_precise_error[3..0]
    fls0_ras_disrupting_error <= ras_disrupting_error[3..0]
    fls0_ras_deferred_error <= ras_deferred_error[3..0]
    tlu_dbg_instr_cmt_grp0 <= fls0_tlu_dbg_instr_cmt_grp
    fls0_tid_d <= fls0_fls_tid_d
    fls0_tid_dec_b <= fls0_fls_tid_dec_b
    fls0_tid_dec_w <= fls0_fls_tid_dec_w
    fls_wstate0 <= fls0_fls_wstate0
    fls_wstate1 <= fls0_fls_wstate1
    fls_wstate2 <= fls0_fls_wstate2
    fls_wstate3 <= fls0_fls_wstate3
    fls_tcc_number_0 <= fls0_fls_tcc_number_0
    fls_tcc_number_1 <= fls0_fls_tcc_number_1
    fls_tcc_number_2 <= fls0_fls_tcc_number_2
    fls_tcc_number_3 <= fls0_fls_tcc_number_3
    fls0_cwp0 <= fls0_fls_cwp0
    fls0_cwp1 <= fls0_fls_cwp1
    fls0_cwp2 <= fls0_fls_cwp2
    fls0_cwp3 <= fls0_fls_cwp3
    fls0_npc_if_cnt_eq_1_d <= fls0_fls_npc_if_cnt_eq_1_d
    fls0_npc_if_cnt_eq_2_d <= fls0_fls_npc_if_cnt_eq_2_d
    fls0_npc_if_cnt_eq_3_d <= fls0_fls_npc_if_cnt_eq_3_d
    tlu_tag_access_tid_0_b <= fls0_tlu_tag_access_tid_b
    fls1_thread_group <= lit(1, width: 1)
    fls1_trl_shscanid <= cat(trl1_shscanid_2, trl1_shscanid)
    fls1_tcu_core_running <= tcu_core_running[7..4]
    fls1_cxi_xir <= cxi_xir[7..4]
    fls1_cxi_ivt <= cxi_ivt[7..4]
    fls1_dec_raw_pick_p <= dec_raw_pick_p[7..5]
    fls1_dec_inst_valid_m <= dec_inst_valid_m[1]
    fls1_dec_lsu_inst_m <= dec_lsu_inst_m[1]
    fls1_dec_fgu_inst_m <= dec_fgu_inst_m[1]
    fls1_dec_illegal_inst_m <= dec_illegal_inst_m[1]
    fls1_dec_done_inst_m <= dec_done_inst_m[1]
    fls1_dec_retry_inst_m <= dec_retry_inst_m[1]
    fls1_dec_sir_inst_m <= dec_sir_inst_m[1]
    fls1_dec_hpriv_exc_m <= dec_hpriv_exc_m[1]
    fls1_dec_priv_exc_m <= dec_priv_exc_m[1]
    fls1_dec_fpdisable_exc_m <= dec_fpdisable_exc_m[1]
    fls1_dec_br_taken_m <= dec_br_taken_m[1]
    fls1_dec_annul_ds_m <= dec_annul_ds_m[1]
    fls1_dec_ds_m <= dec_ds_m[1]
    fls1_dec_icache_perr_m <= dec_icache_perr_m[1]
    fls1_dec_cti_inst_m <= dec_cti_inst_m[1]
    fls1_dec_flush_b <= dec_flush_b[1]
    fls1_exu_ibp_m <= exu_ibp_m[1]
    fls1_exu_tcc_m <= exu_tcc_m[1]
    fls1_exu_tof_m <= exu_tof_m[1]
    fls1_exu_cecc_m <= exu_cecc_m[1]
    fls1_exu_uecc_m <= exu_uecc_m[1]
    fls1_exu_oor_va_m <= exu_oor_va_m[1]
    fls1_exu_misalign_m <= exu_misalign_m[1]
    fls1_exu_spill_b <= exu_spill_b[1]
    fls1_exu_fill_m <= exu_fill_m[1]
    fls1_exu_normal_b <= exu_normal_b[1]
    fls1_exu_cleanwin_b <= exu_cleanwin_b[1]
    fls1_lsu_trap_flush <= lsu_trap_flush[7..4]
    fls1_lsu_spec_enable <= asi_spec_enable[7..4]
    fls1_lsu_block_store_b <= lsu_block_store_b[7..4]
    fls1_lsu_immu_enable <= asi_immu_enable[7..4]
    fls1_asi_irl_cleared <= asi_irl_cleared[7..4]
    fls1_asi_halt <= asi_halt[7..4]
    fls1_asi_clear_spu_trap_req <= asi_clear_spu_trap_req[7..4]
    fls1_tel_tsacu_exc <= tel1_tel_tsacu_exc
    fls1_mmu_hw_tw_enable <= mmu_hw_tw_enable[7..4]
    fls1_mmu_i_unauth_access <= mmu_i_unauth_access[7..4]
    fls1_mmu_i_tsb_miss <= mmu_i_tsb_miss[7..4]
    fls1_mmu_d_tsb_miss <= mmu_d_tsb_miss[7..4]
    fls1_mmu_i_tte_outofrange <= mmu_i_tte_outofrange[7..4]
    fls1_mmu_d_tte_outofrange <= mmu_d_tte_outofrange[7..4]
    fls1_mmu_i_eccerr <= mmu_i_eccerr[7..4]
    fls1_mmu_d_eccerr <= mmu_d_eccerr[7..4]
    fls1_mmu_thr0_err_type_b1 <= mmu_thr4_err_type[1]
    fls1_mmu_thr1_err_type_b1 <= mmu_thr5_err_type[1]
    fls1_mmu_thr2_err_type_b1 <= mmu_thr6_err_type[1]
    fls1_mmu_thr3_err_type_b1 <= mmu_thr7_err_type[1]
    fls1_pmu_tlu_trap_m <= pmu_tlu_trap_m[7..4]
    fls1_pmu_tlu_debug_event <= pmu_tlu_debug_event[7..4]
    fls1_pct_pc_oor_va_e <= pct1_pct_pc_oor_va_e
    fls1_trl_tl_eq_0 <= trl1_trl_tl_eq_0
    fls1_trl_pil_mask_15 <= trl1_trl_pil_mask_15
    fls1_trl_iln_exc <= trl1_trl_iln_exc
    fls1_trl_hstick_match <= trl1_trl_hstick_match
    fls1_trl_unhalt_ <= trl1_trl_unhalt_
    fls1_trl_tlz_exc <= trl1_trl_tlz_exc
    fls1_trl_nns_exc <= trl1_trl_nns_exc
    fls1_trl_ssc_exc <= trl1_trl_ssc_exc
    fls1_trl_invalidate_pc <= trl1_trl_invalidate_pc
    fls1_trl_invalidate_npc <= trl1_trl_invalidate_npc
    fls1_trl_pc_sel_trap_pc <= trl1_trl_pc_sel_trap_pc
    fls1_trl_fls_npc_en <= trl1_trl_fls_npc_en
    fls1_trl_trap_taken <= trl1_trl_trap_taken
    fls1_trl_core_running_status <= trl1_trl_core_running_status
    fls1_trl_check_rqr <= trl1_tsa_wr_addr[0]
    fls1_tlu_ceter_de <= tlu_ceter_de[7..4]
    fls1_tlu_ceter_dhcce <= tlu_ceter_dhcce[7..4]
    fls1_tsd_hpstate_ibe <= tsd1_tsd_hpstate_ibe
    fls1_tsd_hpstate_hpriv <= tsd1_tsd_hpstate_hpriv
    fls1_tsd_hpstate_red <= tsd1_tsd_hpstate_red
    fls1_tsd_pstate_tct <= tsd1_tsd_pstate_tct
    fls1_tsd_pstate_priv <= tsd1_tsd_pstate_priv
    fls1_tsd_pstate_ie <= tsd1_tsd_pstate_ie
    fls1_tsd_pstate_am <= tsd1_tsd_pstate_am
    fls1_tsd_itlb_bypass <= tsd1_tsd_itlb_bypass
    fls1_asi_check_qr_exc <= asi_check_qr_exc[7..4]
    fls1_dfd_fls_desr_f <= dfd_fls_desr_f[7..4]
    fls1_dfd_fls_desr_s <= dfd_fls_desr_s[7..4]
    fls1_ras_precise_error <= ras_precise_error[7..4]
    fls1_ras_disrupting_error <= ras_disrupting_error[7..4]
    fls1_ras_deferred_error <= ras_deferred_error[7..4]
    tlu_dbg_instr_cmt_grp1 <= fls1_tlu_dbg_instr_cmt_grp
    fls1_tid_d <= fls1_fls_tid_d
    fls1_tid_dec_b <= fls1_fls_tid_dec_b
    fls1_tid_dec_w <= fls1_fls_tid_dec_w
    fls_wstate4 <= fls1_fls_wstate0
    fls_wstate5 <= fls1_fls_wstate1
    fls_wstate6 <= fls1_fls_wstate2
    fls_wstate7 <= fls1_fls_wstate3
    fls_tcc_number_4 <= fls1_fls_tcc_number_0
    fls_tcc_number_5 <= fls1_fls_tcc_number_1
    fls_tcc_number_6 <= fls1_fls_tcc_number_2
    fls_tcc_number_7 <= fls1_fls_tcc_number_3
    fls1_cwp0 <= fls1_fls_cwp0
    fls1_cwp1 <= fls1_fls_cwp1
    fls1_cwp2 <= fls1_fls_cwp2
    fls1_cwp3 <= fls1_fls_cwp3
    fls1_npc_if_cnt_eq_1_d <= fls1_fls_npc_if_cnt_eq_1_d
    fls1_npc_if_cnt_eq_2_d <= fls1_fls_npc_if_cnt_eq_2_d
    fls1_npc_if_cnt_eq_3_d <= fls1_fls_npc_if_cnt_eq_3_d
    tlu_tag_access_tid_1_b <= fls1_tlu_tag_access_tid_b
    pct0_dec_flush_b <= dec_flush_b[0]
    pct0_dec_raw_pick_p <= dec_raw_pick_p[3..0]
    pct0_exu_oor_va_m <= exu_oor_va_m[0]
    pct0_asi_rd_pc <= asi_rd_pc[3..0]
    pct0_asi_wr_iaw <= asi_wr_iaw[0]
    pct0_asi_wr_data <= asi_wr_data_0[47..0]
    pct0_fls_pc_sel_npc <= fls0_fls_pc_sel_npc
    pct0_fls_pc_sel_npc_plus_4 <= fls0_fls_pc_sel_npc_plus_4
    pct0_fls_npc_sel_npc_plus_4 <= fls0_fls_npc_sel_npc_plus_4
    pct0_fls_npc_sel_npc_plus_8 <= fls0_fls_npc_sel_npc_plus_8
    pct0_fls_npc_sel_target <= fls0_fls_npc_sel_target
    pct0_fls_pstate_am_d_ <= fls0_fls_pstate_am_d_
    pct0_fls_pstate_am_b_ <= fls0_fls_pstate_am_b_
    pct0_fls_pstate_am_w_ <= fls0_fls_pstate_am_w_
    pct0_fls_pct_pc_en <= fls0_fls_pct_pc_en
    pct0_fls_pct_npc_en <= fls0_fls_pct_npc_en
    pct0_trl_pc_sel_trap_pc <= trl0_trl_pc_sel_trap_pc
    pct0_trl_npc_sel_trap_npc <= trl0_trl_npc_sel_trap_npc
    pct0_trl_npc_sel_tnpc <= trl0_trl_npc_sel_tnpc
    pct0_trl_pc_pstate_am_ <= trl0_trl_pc_pstate_am_
    pct0_trl_pc_sel_pc <= trl0_trl_pc_sel_pc
    pct0_trl_pc_sel_npc <= trl0_trl_pc_sel_npc
    pct0_trl_pc_sel_trap <= trl0_trl_pc_sel_trap
    pct0_trl_pc_sel_reset <= trl0_trl_pc_sel_reset
    pct0_trl_pc_done <= trl0_trl_pc_done
    pct0_trl_pc_retry <= trl0_trl_pc_retry
    pct0_trl_pc_tte <= trl0_trl_pc_tte
    pct0_trl_pct_trap_pc_en <= trl0_trl_pct_trap_pc_en
    pct0_trl_pct_tnpc_en <= trl0_trl_pct_tnpc_en
    pct0_tsd_tpc_oor_va <= tsd0_tsd_tpc_oor_va
    pct0_tsd_tnpc_oor_va <= tsd0_tsd_tnpc_oor_va
    pct0_tsd_tnpc_nonseq <= tsd0_tsd_tnpc_nonseq
    pct0_tsd_pstate_am <= tsd0_tsd_pstate_am
    pct0_asi_data <= pct0_pct_asi_data
    pct_npc_0_w <= pct0_pct_npc_0_w
    pct_npc_1_w <= pct0_pct_npc_1_w
    pct_npc_2_w <= pct0_pct_npc_2_w
    pct_npc_3_w <= pct0_pct_npc_3_w
    pct0_tsa_pc <= pct0_pct_tsa_pc
    pct0_tsa_npc <= pct0_pct_tsa_npc
    pct0_iaw_exc_e <= pct0_pct_iaw_exc_e
    pct0_shadow_pc_d <= pct0_pct_shadow_pc_d
    pct0_npc_w <= pct0_pct_npc_w
    pct0_target_b <= pct0_pct_target_b
    pct0_trl_wr_data <= pct0_pct_trl_wr_data
    tsd_pc_0_w <= pct0_tsd_pc_w
    tlu_pc_0_prebuf_d <= pct0_tlu_pc_d
    tlu_pc_0_w <= pct0_tlu_pc_w
    tlu_trap_pc_0 <= pct0_tlu_trap_pc
    pct1_dec_flush_b <= dec_flush_b[1]
    pct1_dec_raw_pick_p <= dec_raw_pick_p[7..4]
    pct1_exu_oor_va_m <= exu_oor_va_m[1]
    pct1_asi_rd_pc <= asi_rd_pc[7..4]
    pct1_asi_wr_iaw <= asi_wr_iaw[1]
    pct1_asi_wr_data <= asi_wr_data_1[47..0]
    pct1_fls_pc_sel_npc <= fls1_fls_pc_sel_npc
    pct1_fls_pc_sel_npc_plus_4 <= fls1_fls_pc_sel_npc_plus_4
    pct1_fls_npc_sel_npc_plus_4 <= fls1_fls_npc_sel_npc_plus_4
    pct1_fls_npc_sel_npc_plus_8 <= fls1_fls_npc_sel_npc_plus_8
    pct1_fls_npc_sel_target <= fls1_fls_npc_sel_target
    pct1_fls_pstate_am_d_ <= fls1_fls_pstate_am_d_
    pct1_fls_pstate_am_b_ <= fls1_fls_pstate_am_b_
    pct1_fls_pstate_am_w_ <= fls1_fls_pstate_am_w_
    pct1_fls_pct_pc_en <= fls1_fls_pct_pc_en
    pct1_fls_pct_npc_en <= fls1_fls_pct_npc_en
    pct1_trl_pc_sel_trap_pc <= trl1_trl_pc_sel_trap_pc
    pct1_trl_npc_sel_trap_npc <= trl1_trl_npc_sel_trap_npc
    pct1_trl_npc_sel_tnpc <= trl1_trl_npc_sel_tnpc
    pct1_trl_pc_pstate_am_ <= trl1_trl_pc_pstate_am_
    pct1_trl_pc_sel_pc <= trl1_trl_pc_sel_pc
    pct1_trl_pc_sel_npc <= trl1_trl_pc_sel_npc
    pct1_trl_pc_sel_trap <= trl1_trl_pc_sel_trap
    pct1_trl_pc_sel_reset <= trl1_trl_pc_sel_reset
    pct1_trl_pc_done <= trl1_trl_pc_done
    pct1_trl_pc_retry <= trl1_trl_pc_retry
    pct1_trl_pc_tte <= trl1_trl_pc_tte
    pct1_trl_pct_trap_pc_en <= trl1_trl_pct_trap_pc_en
    pct1_trl_pct_tnpc_en <= trl1_trl_pct_tnpc_en
    pct1_tsd_tpc_oor_va <= tsd1_tsd_tpc_oor_va
    pct1_tsd_tnpc_oor_va <= tsd1_tsd_tnpc_oor_va
    pct1_tsd_tnpc_nonseq <= tsd1_tsd_tnpc_nonseq
    pct1_tsd_pstate_am <= tsd1_tsd_pstate_am
    pct1_asi_data <= pct1_pct_asi_data
    pct_npc_4_w <= pct1_pct_npc_0_w
    pct_npc_5_w <= pct1_pct_npc_1_w
    pct_npc_6_w <= pct1_pct_npc_2_w
    pct_npc_7_w <= pct1_pct_npc_3_w
    pct1_tsa_pc <= pct1_pct_tsa_pc
    pct1_tsa_npc <= pct1_pct_tsa_npc
    pct1_iaw_exc_e <= pct1_pct_iaw_exc_e
    pct1_shadow_pc_d <= pct1_pct_shadow_pc_d
    pct1_npc_w <= pct1_pct_npc_w
    pct1_target_b <= pct1_pct_target_b
    pct1_trl_wr_data <= pct1_pct_trl_wr_data
    tsd_pc_1_w <= pct1_tsd_pc_w
    tlu_pc_1_d <= pct1_tlu_pc_d
    tlu_pc_1_w <= pct1_tlu_pc_w
    tlu_trap_pc_1 <= pct1_tlu_trap_pc
    tlu_npc_w <= npc_tlu_npc_w
    cxi_lsu_cpx_req <= l15_spc_cpkt[17..14]
    cxi_lsu_cpx_err <= l15_spc_cpkt[11..10]
    cxi_lsu_cpx_sre <= l15_spc_cpkt[9]
    cxi_lsu_cpx_err_thread_id <= l15_spc_cpkt[8..6]
    cxi_lsu_cpx_thread_id <= l15_spc_data1[10..8]
    cxi_lsu_cpx_type <= l15_spc_data1[15..14]
    cxi_lsu_cpx_vector <= l15_spc_data1[5..0]
    cxi_lsu_cpx_prefetch <= l15_spc_cpkt[0]
    cxi_xir <= cxi_cxi_xir
    cxi_ivt <= cxi_cxi_ivt
    cxi_wr_int_dis <= cxi_cxi_wr_int_dis
    cxi_int_dis_vec <= cxi_cxi_int_dis_vec
    cxi_l2_soc_err_type <= cxi_cxi_l2_soc_err_type
    cxi_l2_soc_tid <= cxi_cxi_l2_soc_tid
    cth_lsu_rngf_cdbus <= lsu_rngf_cdbus[64..56]
    cth_wr_data <= cth_cth_wr_data
    cth_asi_data <= cth_cth_asi_data
    cth_irl_cleared <= cth_cth_irl_cleared
    trl0_thread_group <= lit(0, width: 1)
    trl0_ftu_ifu_quiesce <= ftu_ifu_quiesce[3..0]
    trl0_pku_quiesce <= pku_quiesce[3..0]
    trl0_exu_tlu_window_block <= exu_tlu_window_block[0]
    trl0_lsu_stb_empty <= lsu_stb_empty[3..0]
    trl0_mmu_write_itlb <= mmu_write_itlb[3..0]
    trl0_mmu_reload_done <= mmu_reload_done[3..0]
    trl0_mmu_i_unauth_access <= mmu_i_unauth_access[3..0]
    trl0_mmu_i_tsb_miss <= mmu_i_tsb_miss[3..0]
    trl0_mmu_d_tsb_miss <= mmu_d_tsb_miss[3..0]
    trl0_mmu_i_tte_outofrange <= mmu_i_tte_outofrange[3..0]
    trl0_mmu_d_tte_outofrange <= mmu_d_tte_outofrange[3..0]
    trl0_spu_tlu_ma_int_req <= spu_tlu_ma_int_req[2..0]
    trl0_fls_tid_dec_w_in <= fls0_fls_tid_dec_w_in
    trl0_fls_por_request <= fls0_fls_por_request
    trl0_fls_xir_request <= fls0_fls_xir_request
    trl0_fls_ivt_request <= fls0_fls_ivt_request
    trl0_fls_sir_request <= fls0_fls_sir_request
    trl0_fls_itm_request <= fls0_fls_itm_request
    trl0_fls_iln_request <= fls0_fls_iln_request
    trl0_fls_hst_request <= fls0_fls_hst_request
    trl0_fls_tlz_request <= fls0_fls_tlz_request
    trl0_fls_sma_request <= fls0_fls_sma_request
    trl0_fls_cwq_request <= fls0_fls_cwq_request
    trl0_fls_ade_request <= fls0_fls_ade_request
    trl0_fls_iae_request <= fls0_fls_iae_request
    trl0_fls_ipe_request <= fls0_fls_ipe_request
    trl0_fls_ipv_request <= fls0_fls_ipv_request
    trl0_fls_inp_request <= fls0_fls_inp_request
    trl0_fls_iar_request <= fls0_fls_iar_request
    trl0_fls_irr_request <= fls0_fls_irr_request
    trl0_fls_mar_request <= fls0_fls_mar_request
    trl0_fls_mrr_request <= fls0_fls_mrr_request
    trl0_fls_pro_request <= fls0_fls_pro_request
    trl0_fls_ill_request <= fls0_fls_ill_request
    trl0_fls_don_request <= fls0_fls_don_request
    trl0_fls_ret_request <= fls0_fls_ret_request
    trl0_fls_fpd_request <= fls0_fls_fpd_request
    trl0_fls_snn_request <= fls0_fls_snn_request
    trl0_fls_sno_request <= fls0_fls_sno_request
    trl0_fls_fnn_request <= fls0_fls_fnn_request
    trl0_fls_fno_request <= fls0_fls_fno_request
    trl0_fls_clw_request <= fls0_fls_clw_request
    trl0_fls_dtm_request <= fls0_fls_dtm_request
    trl0_fls_ldf_request <= fls0_fls_ldf_request
    trl0_fls_stf_request <= fls0_fls_stf_request
    trl0_fls_dap_request <= fls0_fls_dap_request
    trl0_fls_vaw_request <= fls0_fls_vaw_request
    trl0_fls_iaw_request <= fls0_fls_iaw_request
    trl0_fls_paw_request <= fls0_fls_paw_request
    trl0_fls_maa_request <= fls0_fls_maa_request
    trl0_fls_fpe_request <= fls0_fls_fpe_request
    trl0_fls_fei_request <= fls0_fls_fei_request
    trl0_fls_fof_request <= fls0_fls_fof_request
    trl0_fls_pra_request <= fls0_fls_pra_request
    trl0_fls_dia_request <= fls0_fls_dia_request
    trl0_fls_ups_request <= fls0_fls_ups_request
    trl0_fls_dpv_request <= fls0_fls_dpv_request
    trl0_fls_dnc_request <= fls0_fls_dnc_request
    trl0_fls_dnf_request <= fls0_fls_dnf_request
    trl0_fls_dso_request <= fls0_fls_dso_request
    trl0_fls_tof_request <= fls0_fls_tof_request
    trl0_fls_dbz_request <= fls0_fls_dbz_request
    trl0_fls_tcc_request <= fls0_fls_tcc_request
    trl0_fls_dae_request <= fls0_fls_dae_request
    trl0_fls_lsr_request <= fls0_fls_lsr_request
    trl0_fls_irt_request <= fls0_fls_irt_request
    trl0_fls_drt_request <= fls0_fls_drt_request
    trl0_fls_pmu_request <= fls0_fls_pmu_request
    trl0_fls_mqr_request <= fls0_fls_mqr_request
    trl0_fls_dqr_request <= fls0_fls_dqr_request
    trl0_fls_rqr_request <= fls0_fls_rqr_request
    trl0_fls_idl_request <= fls0_fls_idl_request
    trl0_fls_res_request <= fls0_fls_res_request
    trl0_fls_ssr_request <= fls0_fls_ssr_request
    trl0_fls_ssc_request <= fls0_fls_ssc_request
    trl0_fls_nns_request <= fls0_fls_nns_request
    trl0_fls_ime_request <= fls0_fls_ime_request
    trl0_fls_dme_request <= fls0_fls_dme_request
    trl0_fls_eer_request <= fls0_fls_eer_request
    trl0_fls_icp_request <= fls0_fls_icp_request
    trl0_fls_ftt_request <= fls0_fls_ftt_request
    trl0_fls_ibp_request <= fls0_fls_ibp_request
    trl0_fls_tct_request <= fls0_fls_tct_request
    trl0_fls_ref_request <= fls0_fls_ref_request
    trl0_fls_pc_valid <= fls0_fls_pc_valid
    trl0_pmu_tlu_trap_m <= pmu_tlu_trap_m[3..0]
    trl0_fls_trl_l1en <= fls0_fls_trl_l1en
    trl0_fls_core_running <= fls0_fls_core_running
    trl0_tlu_flush_ifu <= fls0_tlu_flush_ifu
    trl0_pct_npc_is_nonseq <= pct0_pct_npc_is_nonseq
    trl0_trlx_itw_wait <= lit(0, width: 1)
    trl0_tsa_tnpc_nonseq <= tsa_tnpc_nonseq_0_0
    trl0_tel_tsacu_exc <= tel0_tel_tsacu_exc
    trl0_tlu_ceter_de <= tlu_ceter_de[3..0]
    trl0_tlu_ceter_pscce <= tlu_ceter_pscce[3..0]
    trl0_tsd_hpstate_red <= tsd0_tsd_hpstate_red
    trl0_tsd_hpstate_hpriv <= tsd0_tsd_hpstate_hpriv
    trl0_tsd_hpstate_tlz <= tsd0_tsd_hpstate_tlz
    trl0_tsd_pstate_ie <= tsd0_tsd_pstate_ie
    trl0_tsd_pstate_am <= tsd0_tsd_pstate_am
    trl0_tsd_htstate_hpriv <= tsd0_tsd_htstate_hpriv
    trl0_asi_rd_tl <= asi_rd_tl[3..0]
    trl0_asi_wr_tl <= asi_wr_tl[3..0]
    trl0_asi_rd_pil <= asi_rd_pil[3..0]
    trl0_asi_wr_pil <= asi_wr_pil[3..0]
    trl0_asi_rd_gl <= asi_rd_gl[3..0]
    trl0_asi_wr_gl <= asi_wr_gl[3..0]
    trl0_asi_wr_set_softint <= asi_wr_set_softint[3..0]
    trl0_asi_wr_clear_softint <= asi_wr_clear_softint[3..0]
    trl0_asi_rd_softint <= asi_rd_softint[3..0]
    trl0_asi_wr_softint <= asi_wr_softint[3..0]
    trl0_asi_rd_hintp <= asi_rd_hintp[3..0]
    trl0_asi_wr_hintp <= asi_wr_hintp[3..0]
    trl0_asi_preempt_trap <= asi_preempt_trap[0]
    trl0_asi_preempt_done_retry <= asi_preempt_done_retry[0]
    trl0_asi_rmw_tsa <= asi_rmw_tsa[0]
    trl0_asi_wr_asireg <= asi_wr_asireg[3..0]
    trl0_asi_trl_pstate_en <= asi_trl_pstate_en[0]
    trl0_asi_mbist_tsa_rd_en <= asi_mbist_tsa_rd_en[0]
    trl0_asi_mbist_tsa_wr_en <= asi_mbist_tsa_wr_en[0]
    trl0_trap_type <= trl0_trl_trap_type
    trl0_tsa_trap_type <= trl0_trl_tsa_trap_type
    trl0_asireg_sel <= trl0_trl_asireg_sel
    trl0_thread_sel <= trl0_trl_thread_sel
    trl0_tba_sel <= trl0_trl_tba_sel
    trl0_pstate_thread_sel <= trl0_trl_pstate_thread_sel
    trl0_don_ret_pstate_sel <= trl0_trl_don_ret_pstate_sel
    trl0_pc_thread_sel <= trl0_trl_pc_thread_sel
    trl0_tsa_wr_addr <= trl0_trl_tsa_wr_addr
    trl0_tsa_rd_addr <= trl0_trl_tsa_rd_addr
    trl0_tsa_gl <= trl0_trl_tsa_gl
    trl0_asi_data <= trl0_trl_asi_data
    trl0_shscanid <= trl0_trl_shscanid
    trl0_shadow_tl <= trl0_trl_shadow_tl
    trl0_tl_for_tt <= trl0_trl_tl_for_tt
    trl_gl0 <= trl0_trl_gl0
    trl_gl1 <= trl0_trl_gl1
    trl_gl2 <= trl0_trl_gl2
    trl_gl3 <= trl0_trl_gl3
    tlu_tsa_index_0 <= trl0_tlu_tsa_index
    tlu_tca_index_0 <= trl0_tlu_tca_index
    tlu_trap_0_tid <= trl0_tlu_trap_tid
    tlu_ccr_cwp_0_tid <= trl0_tlu_ccr_cwp_tid
    tlu_asi_0_tid <= trl0_tlu_asi_tid
    tlu_gl0 <= trl0_tlu_gl0
    tlu_gl1 <= trl0_tlu_gl1
    tlu_gl2 <= trl0_tlu_gl2
    tlu_gl3 <= trl0_tlu_gl3
    trl1_thread_group <= lit(1, width: 1)
    trl1_ftu_ifu_quiesce <= ftu_ifu_quiesce[7..4]
    trl1_pku_quiesce <= pku_quiesce[7..4]
    trl1_exu_tlu_window_block <= exu_tlu_window_block[1]
    trl1_lsu_stb_empty <= lsu_stb_empty[7..4]
    trl1_mmu_write_itlb <= mmu_write_itlb[7..4]
    trl1_mmu_reload_done <= mmu_reload_done[7..4]
    trl1_mmu_i_unauth_access <= mmu_i_unauth_access[7..4]
    trl1_mmu_i_tsb_miss <= mmu_i_tsb_miss[7..4]
    trl1_mmu_d_tsb_miss <= mmu_d_tsb_miss[7..4]
    trl1_mmu_i_tte_outofrange <= mmu_i_tte_outofrange[7..4]
    trl1_mmu_d_tte_outofrange <= mmu_d_tte_outofrange[7..4]
    trl1_spu_tlu_ma_int_req <= spu_tlu_ma_int_req[2..0]
    trl1_fls_tid_dec_w_in <= fls1_fls_tid_dec_w_in
    trl1_fls_por_request <= fls1_fls_por_request
    trl1_fls_xir_request <= fls1_fls_xir_request
    trl1_fls_ivt_request <= fls1_fls_ivt_request
    trl1_fls_sir_request <= fls1_fls_sir_request
    trl1_fls_itm_request <= fls1_fls_itm_request
    trl1_fls_iln_request <= fls1_fls_iln_request
    trl1_fls_hst_request <= fls1_fls_hst_request
    trl1_fls_tlz_request <= fls1_fls_tlz_request
    trl1_fls_sma_request <= fls1_fls_sma_request
    trl1_fls_cwq_request <= fls1_fls_cwq_request
    trl1_fls_ade_request <= fls1_fls_ade_request
    trl1_fls_iae_request <= fls1_fls_iae_request
    trl1_fls_ipe_request <= fls1_fls_ipe_request
    trl1_fls_ipv_request <= fls1_fls_ipv_request
    trl1_fls_inp_request <= fls1_fls_inp_request
    trl1_fls_iar_request <= fls1_fls_iar_request
    trl1_fls_irr_request <= fls1_fls_irr_request
    trl1_fls_mar_request <= fls1_fls_mar_request
    trl1_fls_mrr_request <= fls1_fls_mrr_request
    trl1_fls_pro_request <= fls1_fls_pro_request
    trl1_fls_ill_request <= fls1_fls_ill_request
    trl1_fls_don_request <= fls1_fls_don_request
    trl1_fls_ret_request <= fls1_fls_ret_request
    trl1_fls_fpd_request <= fls1_fls_fpd_request
    trl1_fls_snn_request <= fls1_fls_snn_request
    trl1_fls_sno_request <= fls1_fls_sno_request
    trl1_fls_fnn_request <= fls1_fls_fnn_request
    trl1_fls_fno_request <= fls1_fls_fno_request
    trl1_fls_clw_request <= fls1_fls_clw_request
    trl1_fls_dtm_request <= fls1_fls_dtm_request
    trl1_fls_ldf_request <= fls1_fls_ldf_request
    trl1_fls_stf_request <= fls1_fls_stf_request
    trl1_fls_dap_request <= fls1_fls_dap_request
    trl1_fls_vaw_request <= fls1_fls_vaw_request
    trl1_fls_iaw_request <= fls1_fls_iaw_request
    trl1_fls_paw_request <= fls1_fls_paw_request
    trl1_fls_maa_request <= fls1_fls_maa_request
    trl1_fls_fpe_request <= fls1_fls_fpe_request
    trl1_fls_fei_request <= fls1_fls_fei_request
    trl1_fls_fof_request <= fls1_fls_fof_request
    trl1_fls_pra_request <= fls1_fls_pra_request
    trl1_fls_dia_request <= fls1_fls_dia_request
    trl1_fls_ups_request <= fls1_fls_ups_request
    trl1_fls_dpv_request <= fls1_fls_dpv_request
    trl1_fls_dnc_request <= fls1_fls_dnc_request
    trl1_fls_dnf_request <= fls1_fls_dnf_request
    trl1_fls_dso_request <= fls1_fls_dso_request
    trl1_fls_tof_request <= fls1_fls_tof_request
    trl1_fls_dbz_request <= fls1_fls_dbz_request
    trl1_fls_tcc_request <= fls1_fls_tcc_request
    trl1_fls_dae_request <= fls1_fls_dae_request
    trl1_fls_lsr_request <= fls1_fls_lsr_request
    trl1_fls_irt_request <= fls1_fls_irt_request
    trl1_fls_drt_request <= fls1_fls_drt_request
    trl1_fls_pmu_request <= fls1_fls_pmu_request
    trl1_fls_mqr_request <= fls1_fls_mqr_request
    trl1_fls_dqr_request <= fls1_fls_dqr_request
    trl1_fls_rqr_request <= fls1_fls_rqr_request
    trl1_fls_idl_request <= fls1_fls_idl_request
    trl1_fls_res_request <= fls1_fls_res_request
    trl1_fls_ssr_request <= fls1_fls_ssr_request
    trl1_fls_ssc_request <= fls1_fls_ssc_request
    trl1_fls_nns_request <= fls1_fls_nns_request
    trl1_fls_ime_request <= fls1_fls_ime_request
    trl1_fls_dme_request <= fls1_fls_dme_request
    trl1_fls_eer_request <= fls1_fls_eer_request
    trl1_fls_icp_request <= fls1_fls_icp_request
    trl1_fls_ftt_request <= fls1_fls_ftt_request
    trl1_fls_ibp_request <= fls1_fls_ibp_request
    trl1_fls_tct_request <= fls1_fls_tct_request
    trl1_fls_ref_request <= fls1_fls_ref_request
    trl1_fls_pc_valid <= fls1_fls_pc_valid
    trl1_pmu_tlu_trap_m <= pmu_tlu_trap_m[7..4]
    trl1_fls_trl_l1en <= fls1_fls_trl_l1en
    trl1_fls_core_running <= fls1_fls_core_running
    trl1_tlu_flush_ifu <= fls1_tlu_flush_ifu
    trl1_pct_npc_is_nonseq <= pct1_pct_npc_is_nonseq
    trl1_tsa_tnpc_nonseq <= tsa_tnpc_nonseq_1_1
    trl1_tel_tsacu_exc <= tel1_tel_tsacu_exc
    trl1_tlu_ceter_de <= tlu_ceter_de[7..4]
    trl1_tlu_ceter_pscce <= tlu_ceter_pscce[7..4]
    trl1_tsd_hpstate_red <= tsd1_tsd_hpstate_red
    trl1_tsd_hpstate_hpriv <= tsd1_tsd_hpstate_hpriv
    trl1_tsd_hpstate_tlz <= tsd1_tsd_hpstate_tlz
    trl1_tsd_pstate_ie <= tsd1_tsd_pstate_ie
    trl1_tsd_pstate_am <= tsd1_tsd_pstate_am
    trl1_tsd_htstate_hpriv <= tsd1_tsd_htstate_hpriv
    trl1_asi_rd_tl <= asi_rd_tl[7..4]
    trl1_asi_wr_tl <= asi_wr_tl[7..4]
    trl1_asi_rd_pil <= asi_rd_pil[7..4]
    trl1_asi_wr_pil <= asi_wr_pil[7..4]
    trl1_asi_rd_gl <= asi_rd_gl[7..4]
    trl1_asi_wr_gl <= asi_wr_gl[7..4]
    trl1_asi_wr_set_softint <= asi_wr_set_softint[7..4]
    trl1_asi_wr_clear_softint <= asi_wr_clear_softint[7..4]
    trl1_asi_rd_softint <= asi_rd_softint[7..4]
    trl1_asi_wr_softint <= asi_wr_softint[7..4]
    trl1_asi_rd_hintp <= asi_rd_hintp[7..4]
    trl1_asi_wr_hintp <= asi_wr_hintp[7..4]
    trl1_asi_preempt_trap <= asi_preempt_trap[1]
    trl1_asi_preempt_done_retry <= asi_preempt_done_retry[1]
    trl1_asi_rmw_tsa <= asi_rmw_tsa[1]
    trl1_asi_wr_asireg <= asi_wr_asireg[7..4]
    trl1_asi_trl_pstate_en <= asi_trl_pstate_en[1]
    trl1_asi_mbist_tsa_rd_en <= asi_mbist_tsa_rd_en[1]
    trl1_asi_mbist_tsa_wr_en <= asi_mbist_tsa_wr_en[1]
    trl1_trap_type <= trl1_trl_trap_type
    trl1_tsa_trap_type <= trl1_trl_tsa_trap_type
    trl1_asireg_sel <= trl1_trl_asireg_sel
    trl1_thread_sel <= trl1_trl_thread_sel
    trl1_tba_sel <= trl1_trl_tba_sel
    trl1_pstate_thread_sel <= trl1_trl_pstate_thread_sel
    trl1_don_ret_pstate_sel <= trl1_trl_don_ret_pstate_sel
    trl1_pc_thread_sel <= trl1_trl_pc_thread_sel
    trl1_tsa_wr_addr <= trl1_trl_tsa_wr_addr
    trl1_tsa_rd_addr <= trl1_trl_tsa_rd_addr
    trl1_tsa_gl <= trl1_trl_tsa_gl
    trl1_asi_data <= trl1_trl_asi_data
    trl1_shscanid <= trl1_trl_shscanid
    trl1_shadow_tl <= trl1_trl_shadow_tl
    trl1_tl_for_tt <= trl1_trl_tl_for_tt
    trl_gl4 <= trl1_trl_gl0
    trl_gl5 <= trl1_trl_gl1
    trl_gl6 <= trl1_trl_gl2
    trl_gl7 <= trl1_trl_gl3
    tlu_tsa_index_1 <= trl1_tlu_tsa_index
    tlu_tca_index_1 <= trl1_tlu_tca_index
    tlu_trap_1_tid <= trl1_tlu_trap_tid
    tlu_ccr_cwp_1_tid <= trl1_tlu_ccr_cwp_tid
    tlu_asi_1_tid <= trl1_tlu_asi_tid
    tlu_gl4 <= trl1_tlu_gl0
    tlu_gl5 <= trl1_tlu_gl1
    tlu_gl6 <= trl1_tlu_gl2
    tlu_gl7 <= trl1_tlu_gl3
    teg01_data_in <= cat(
      tsd0_tsd_wr_tpc_oor_va, tsd0_tsd_wr_tnpc_oor_va, tsd0_tsd_wr_tnpc_nonseq, tsd0_wr_gl,
      tsd0_wr_data, tsd0_wr_trap_type, tsd0_wr_tpc[45..22]
    )
    teg00_data_in <= cat(tsd0_wr_tpc[21], tsd0_wr_tpc[20..0], tsd0_wr_tnpc)
    tem01_ecc_in <= teg01_ecc_out
    tem00_ecc_in <= teg00_ecc_out
    tel0_trl_tel_en <= trl0_trl_tel_en
    tel0_asi_mbist_tel_en <= asi_mbist_tel_en[0]
    tel0_trl_tsacu_en_in <= trl0_trl_tsacu_en_in
    tel0_syndrome <= tel0_tel_syndrome
    tel0_ecc <= tel0_tel_ecc
    tel0_crit_ecc <= tel0_tel_crit_ecc
    ted01_data_in <= tsd0_ted_mra_rd_data[135..68]
    ted01_ecc_in <= tel0_crit_ecc[15..8]
    ted00_data_in <= tsd0_ted_mra_rd_data[67..0]
    ted00_ecc_in <= tel0_crit_ecc[7..0]
    tsb0_wr_en_in <= trl0_trl_tsa_wr_en
    tsb0_ecc_error <= asi_tsacu[0]
    tsb0_data_out <= tsb0_tsb_out
    tsa0_wr_en <= tsb0_wr_en_out
    tsa0_rd_en <= trl0_trl_tsa_rd_en
    tsa0_din <= cat(tsb0_data_out[135..134], tem0_ecc, tsb0_data_out[133..0])
    tsa0_tnpc <= tsa0_dout[45..0]
    tsa0_tpc <= tsa0_dout[91..46]
    tsa0_trap_type <= tsa0_dout[100..92]
    tsa0_rd_data <= tsa0_dout[130..101]
    tsa0_gl <= tsa0_dout[132..131]
    tsa0_ecc <= tsa0_dout[149..134]
    teg11_data_in <= cat(
      tsd1_tsd_wr_tpc_oor_va, tsd1_tsd_wr_tnpc_oor_va, tsd1_tsd_wr_tnpc_nonseq, tsd1_wr_gl,
      tsd1_wr_data, tsd1_wr_trap_type, tsd1_wr_tpc[45..22]
    )
    teg10_data_in <= cat(tsd1_wr_tpc[21], tsd1_wr_tpc[20..0], tsd1_wr_tnpc)
    tem11_ecc_in <= teg11_ecc_out
    tem10_ecc_in <= teg10_ecc_out
    tel1_trl_tel_en <= trl1_trl_tel_en
    tel1_asi_mbist_tel_en <= asi_mbist_tel_en[1]
    tel1_trl_tsacu_en_in <= trl1_trl_tsacu_en_in
    tel1_syndrome <= tel1_tel_syndrome
    tel1_ecc <= tel1_tel_ecc
    tel1_crit_ecc <= tel1_tel_crit_ecc
    ted11_data_in <= tsd1_ted_mra_rd_data[135..68]
    ted11_ecc_in <= tel1_crit_ecc[15..8]
    ted10_data_in <= tsd1_ted_mra_rd_data[67..0]
    ted10_ecc_in <= tel1_crit_ecc[7..0]
    tsb1_wr_en_in <= trl1_trl_tsa_wr_en
    tsb1_ecc_error <= asi_tsacu[1]
    tsb1_data_out <= tsb1_tsb_out
    tsa1_wr_en <= tsb1_wr_en_out
    tsa1_rd_en <= trl1_trl_tsa_rd_en
    tsa1_din <= cat(tsb1_data_out[135..134], tem1_ecc, tsb1_data_out[133..0])
    tsa1_tnpc <= tsa1_dout[45..0]
    tsa1_tpc <= tsa1_dout[91..46]
    tsa1_trap_type <= tsa1_dout[100..92]
    tsa1_rd_data <= tsa1_dout[130..101]
    tsa1_gl <= tsa1_dout[132..131]
    tsa1_ecc <= tsa1_dout[149..134]
    tsd0_pct_tsa_pc_oor_va <= pct0_pct_tsa_pc_oor_va
    tsd0_pct_tsa_npc_oor_va <= pct0_pct_tsa_npc_oor_va
    tsd0_pct_tsa_npc_nonseq <= pct0_pct_tsa_npc_nonseq
    tsd0_trl_reset_trap <= trl0_trl_reset_trap
    tsd0_trl_stay_in_priv <= trl0_trl_stay_in_priv
    tsd0_trl_other_trap <= trl0_trl_other_trap
    tsd0_trl_tl_gt_0 <= trl0_trl_tl_gt_0
    tsd0_tsa_tpc_oor_va <= tsa_tpc_oor_va_0_0
    tsd0_tsa_tnpc_oor_va <= tsa_tnpc_oor_va_0_0
    tsd0_tsa_tnpc_nonseq <= tsa_tnpc_nonseq_0_0
    tsd0_asi_wr_mondo_head <= asi_wr_mondo_head[0]
    tsd0_asi_wr_mondo_tail <= asi_wr_mondo_tail[0]
    tsd0_asi_wr_device_head <= asi_wr_device_head[0]
    tsd0_asi_wr_device_tail <= asi_wr_device_tail[0]
    tsd0_asi_wr_res_err_head <= asi_wr_res_err_head[0]
    tsd0_asi_wr_res_err_tail <= asi_wr_res_err_tail[0]
    tsd0_asi_wr_nonres_err_head <= asi_wr_nonres_err_head[0]
    tsd0_asi_wr_nonres_err_tail <= asi_wr_nonres_err_tail[0]
    tsd0_asi_rd_iqr_reg <= asi_rd_iqr_reg[0]
    tsd0_asi_rd_tpc <= asi_rd_tpc[0]
    tsd0_asi_wr_tpc <= asi_wr_tpc[0]
    tsd0_asi_rd_tnpc <= asi_rd_tnpc[0]
    tsd0_asi_wr_tnpc <= asi_wr_tnpc[0]
    tsd0_asi_rd_tstate <= asi_rd_tstate[0]
    tsd0_asi_wr_tstate <= asi_wr_tstate[0]
    tsd0_asi_rd_tt <= asi_rd_tt[0]
    tsd0_asi_wr_tt <= asi_wr_tt[0]
    tsd0_asi_rd_htstate <= asi_rd_htstate[0]
    tsd0_asi_wr_htstate <= asi_wr_htstate[0]
    tsd0_asi_wr_tba <= asi_wr_tba[3..0]
    tsd0_asi_wr_pstate <= asi_wr_pstate[3..0]
    tsd0_asi_wr_hpstate <= asi_wr_hpstate[3..0]
    tsd0_asi_wr_htba <= asi_wr_htba[3..0]
    tsd0_asi_rd_asireg <= asi_rd_asireg[3..0]
    tsd0_asi_wr_asireg <= asi_wr_asireg[3..0]
    tsd0_asi_rd_tba_htba <= asi_rd_tba_htba[0]
    tsd0_asi_rd_pstate_hpstate <= asi_rd_pstate_hpstate[0]
    tsd0_asi_wr_data_47_14 <= asi_wr_data_0[47..14]
    tsd0_asi_wr_data_07_00 <= asi_wr_data_0[7..0]
    tsd0_tba <= tsd0_tsd_tba
    tsd0_wr_tpc <= tsd0_tsd_wr_tpc
    tsd0_wr_tnpc <= tsd0_tsd_wr_tnpc
    tsd0_wr_gl <= tsd0_tsd_wr_gl
    tsd0_wr_data <= tsd0_tsd_wr_data
    tsd0_wr_trap_type <= tsd0_tsd_wr_trap_type
    tsd0_tpc <= tsd0_tsd_tpc
    tsd0_tnpc <= tsd0_tsd_tnpc
    tsd0_asi_data_ <= tsd0_tsd_asi_data_
    tsd0_asi_data <= tsd0_tsd_asi_data
    tsd0_ted_mra_rd_data <= tsd0_tsd_ted_mra_rd_data
    tsd0_shadow_pstate <= tsd0_tsd_shadow_pstate
    tsd0_shadow_tpc <= tsd0_tsd_shadow_tpc
    tsd0_shadow_tt <= tsd0_tsd_shadow_tt
    tsd0_mbist_data <= tsd0_tsd_mbist_data
    tlu_ccr_0 <= tsd0_tlu_ccr
    tlu_asi_0 <= tsd0_tlu_asi
    tlu_cwp_0 <= tsd0_tlu_cwp
    tsd1_pct_tsa_pc_oor_va <= pct1_pct_tsa_pc_oor_va
    tsd1_pct_tsa_npc_oor_va <= pct1_pct_tsa_npc_oor_va
    tsd1_pct_tsa_npc_nonseq <= pct1_pct_tsa_npc_nonseq
    tsd1_trl_reset_trap <= trl1_trl_reset_trap
    tsd1_trl_stay_in_priv <= trl1_trl_stay_in_priv
    tsd1_trl_other_trap <= trl1_trl_other_trap
    tsd1_trl_tl_gt_0 <= trl1_trl_tl_gt_0
    tsd1_tsa_tpc_oor_va <= tsa_tpc_oor_va_1_1
    tsd1_tsa_tnpc_oor_va <= tsa_tnpc_oor_va_1_1
    tsd1_tsa_tnpc_nonseq <= tsa_tnpc_nonseq_1_1
    tsd1_asi_wr_mondo_head <= asi_wr_mondo_head[1]
    tsd1_asi_wr_mondo_tail <= asi_wr_mondo_tail[1]
    tsd1_asi_wr_device_head <= asi_wr_device_head[1]
    tsd1_asi_wr_device_tail <= asi_wr_device_tail[1]
    tsd1_asi_wr_res_err_head <= asi_wr_res_err_head[1]
    tsd1_asi_wr_res_err_tail <= asi_wr_res_err_tail[1]
    tsd1_asi_wr_nonres_err_head <= asi_wr_nonres_err_head[1]
    tsd1_asi_wr_nonres_err_tail <= asi_wr_nonres_err_tail[1]
    tsd1_asi_rd_iqr_reg <= asi_rd_iqr_reg[1]
    tsd1_asi_rd_tpc <= asi_rd_tpc[1]
    tsd1_asi_wr_tpc <= asi_wr_tpc[1]
    tsd1_asi_rd_tnpc <= asi_rd_tnpc[1]
    tsd1_asi_wr_tnpc <= asi_wr_tnpc[1]
    tsd1_asi_rd_tstate <= asi_rd_tstate[1]
    tsd1_asi_wr_tstate <= asi_wr_tstate[1]
    tsd1_asi_rd_tt <= asi_rd_tt[1]
    tsd1_asi_wr_tt <= asi_wr_tt[1]
    tsd1_asi_rd_htstate <= asi_rd_htstate[1]
    tsd1_asi_wr_htstate <= asi_wr_htstate[1]
    tsd1_asi_wr_tba <= asi_wr_tba[7..4]
    tsd1_asi_wr_pstate <= asi_wr_pstate[7..4]
    tsd1_asi_wr_hpstate <= asi_wr_hpstate[7..4]
    tsd1_asi_wr_htba <= asi_wr_htba[7..4]
    tsd1_asi_rd_asireg <= asi_rd_asireg[7..4]
    tsd1_asi_wr_asireg <= asi_wr_asireg[7..4]
    tsd1_asi_rd_tba_htba <= asi_rd_tba_htba[1]
    tsd1_asi_rd_pstate_hpstate <= asi_rd_pstate_hpstate[1]
    tsd1_asi_wr_data_47_14 <= asi_wr_data_1[47..14]
    tsd1_asi_wr_data_07_00 <= asi_wr_data_1[7..0]
    tsd1_tba <= tsd1_tsd_tba
    tsd1_wr_tpc <= tsd1_tsd_wr_tpc
    tsd1_wr_tnpc <= tsd1_tsd_wr_tnpc
    tsd1_wr_gl <= tsd1_tsd_wr_gl
    tsd1_wr_data <= tsd1_tsd_wr_data
    tsd1_wr_trap_type <= tsd1_tsd_wr_trap_type
    tsd1_tpc <= tsd1_tsd_tpc
    tsd1_tnpc <= tsd1_tsd_tnpc
    tsd1_asi_data_ <= tsd1_tsd_asi_data_
    tsd1_asi_data <= tsd1_tsd_asi_data
    tsd1_ted_mra_rd_data <= tsd1_tsd_ted_mra_rd_data
    tsd1_shadow_pstate <= tsd1_tsd_shadow_pstate
    tsd1_shadow_tpc <= tsd1_tsd_shadow_tpc
    tsd1_shadow_tt <= tsd1_tsd_shadow_tt
    tsd1_mbist_data <= tsd1_tsd_mbist_data
    tlu_ccr_1 <= tsd1_tlu_ccr
    tlu_asi_1 <= tsd1_tlu_asi
    tlu_cwp_1 <= tsd1_tlu_cwp
    asi_error_inject_enable <= lsu_asi_error_inject[31]
    asi_error_inject_tccu <= lsu_asi_error_inject[22]
    asi_error_inject_tsau <= lsu_asi_error_inject[21]
    asi_error_inject_mask <= lsu_asi_error_inject[7..0]
    asi_hver_mask_major_rev <= lit(2, width: 4)
    asi_error_mask <= asi_asi_error_mask
    asi_tsa_rd_addr <= asi_asi_tsa_rd_addr
    asi_tsa_tid <= asi_asi_tsa_tid
    asi_rd_asireg <= asi_asi_rd_asireg
    asi_wr_asireg <= asi_asi_wr_asireg
    asi_rd_pc <= asi_asi_rd_pc
    asi_wr_set_softint <= asi_asi_wr_set_softint
    asi_wr_clear_softint <= asi_asi_wr_clear_softint
    asi_rd_softint <= asi_asi_rd_softint
    asi_wr_softint <= asi_asi_wr_softint
    asi_tca_addr <= asi_asi_tca_addr
    asi_wr_mondo_head <= asi_asi_wr_mondo_head
    asi_wr_mondo_tail <= asi_asi_wr_mondo_tail
    asi_wr_device_head <= asi_asi_wr_device_head
    asi_wr_device_tail <= asi_asi_wr_device_tail
    asi_wr_res_err_head <= asi_asi_wr_res_err_head
    asi_wr_res_err_tail <= asi_asi_wr_res_err_tail
    asi_wr_nonres_err_head <= asi_asi_wr_nonres_err_head
    asi_wr_nonres_err_tail <= asi_asi_wr_nonres_err_tail
    asi_rd_iqr_reg <= asi_asi_rd_iqr_reg
    asi_rd_iqr <= asi_asi_rd_iqr
    asi_rd_tpc <= asi_asi_rd_tpc
    asi_wr_tpc <= asi_asi_wr_tpc
    asi_rd_tnpc <= asi_asi_rd_tnpc
    asi_wr_tnpc <= asi_asi_wr_tnpc
    asi_rd_tstate <= asi_asi_rd_tstate
    asi_wr_tstate <= asi_asi_wr_tstate
    asi_rd_tt <= asi_asi_rd_tt
    asi_wr_tt <= asi_asi_wr_tt
    asi_wr_tba <= asi_asi_wr_tba
    asi_wr_pstate <= asi_asi_wr_pstate
    asi_rd_tl <= asi_asi_rd_tl
    asi_wr_tl <= asi_asi_wr_tl
    asi_rd_pil <= asi_asi_rd_pil
    asi_wr_pil <= asi_asi_wr_pil
    asi_rd_gl <= asi_asi_rd_gl
    asi_wr_gl <= asi_asi_wr_gl
    asi_wr_hpstate <= asi_asi_wr_hpstate
    asi_rd_htstate <= asi_asi_rd_htstate
    asi_wr_htstate <= asi_asi_wr_htstate
    asi_rd_hintp <= asi_asi_rd_hintp
    asi_wr_hintp <= asi_asi_wr_hintp
    asi_wr_htba <= asi_asi_wr_htba
    asi_rd_h_pstate_tba <= asi_asi_rd_h_pstate_tba
    asi_rd_tba_htba <= asi_asi_rd_tba_htba
    asi_rd_pstate_hpstate <= asi_asi_rd_pstate_hpstate
    asi_preempt_trap <= asi_asi_preempt_trap
    asi_preempt_done_retry <= asi_asi_preempt_done_retry
    asi_rmw_tsa <= asi_asi_rmw_tsa
    asi_wr_int_rec <= asi_asi_wr_int_rec
    asi_rd_inc_vec_2 <= asi_asi_rd_inc_vec_2
    asi_int_rec_mux_sel_in <= asi_asi_int_rec_mux_sel_in
    asi_check_qr_exc <= asi_asi_check_qr_exc
    asi_wr_data_0 <= asi_asi_wr_data_0
    asi_wr_data_1 <= asi_asi_wr_data_1
    asi_tsd0_wr_data_10_08 <= asi_asi_tsd0_wr_data_10_08
    asi_tsd0_wr_data_05_00 <= asi_asi_tsd0_wr_data_05_00
    asi_tsd1_wr_data_10_08 <= asi_asi_tsd1_wr_data_10_08
    asi_tsd1_wr_data_05_00 <= asi_asi_tsd1_wr_data_05_00
    asi_tsa_wr_data <= asi_asi_tsa_wr_data
    asi_ceter_tid <= asi_asi_ceter_tid
    asi_rd_tid <= asi_asi_rd_tid
    asi_wr_isfsr <= asi_asi_wr_isfsr
    asi_wr_dsfsr <= asi_asi_wr_dsfsr
    asi_wr_dsfar <= asi_asi_wr_dsfar
    asi_wr_iaw <= asi_asi_wr_iaw
    asi_decr <= asi_asi_decr
    asi_ecc_tid <= asi_asi_ecc_tid
    asi_tsacu <= asi_asi_tsacu
    asi_tsacu_tid <= asi_asi_tsacu_tid
    asi_irl_cleared <= asi_asi_irl_cleared
    asi_trl_pstate_en <= asi_asi_trl_pstate_en
    asi_mbist_ecc_in <= asi_asi_mbist_ecc_in
    asi_mbist_tsa_ecc_in <= asi_asi_mbist_tsa_ecc_in
    asi_mbist_cmpsel <= asi_asi_mbist_cmpsel
    asi_mbd_compare_data <= asi_asi_mbd_compare_data
    asi_mbist_addr <= asi_asi_mbist_addr
    asi_mbist_tsa_rd_en <= asi_asi_mbist_tsa_rd_en
    asi_mbist_tsa_wr_en <= asi_asi_mbist_tsa_wr_en
    asi_mbist_tel_en <= asi_asi_mbist_tel_en
    asi_immu_enable <= asi_asi_immu_enable
    asi_spec_enable <= asi_asi_spec_enable
    asi_halt <= asi_asi_halt
    asi_clear_spu_trap_req <= asi_asi_clear_spu_trap_req
    tlu_spec_enable <= asi_tlu_spec_enable
    tlu_tca_tid <= asi_tlu_tca_tid
    tlu_tca_index <= asi_tlu_tca_index
    tlu_rngf_cdbus <= asi_tlu_rngf_cdbus
    tic_asi_mbist_cmpsel <= asi_mbist_cmpsel[1..0]
    tic_cmpr_addr <= tic_tic_cmpr_addr
    tic_asi_data <= tic_tic_asi_data
    tic_cmpr_data <= tic_tic_cmpr_data
    tic_addr <= tic_tic_addr
    tic_mbist_data <= tic_tic_mbist_data
    tic_exu_address0_m <= tic_tic_exu_address0_m
    tic_exu_address1_m <= tic_tic_exu_address1_m
    tic_exu_address0_b <= tic_tic_exu_address0_b
    tic_exu_address1_b <= tic_tic_exu_address1_b
    tca_din <= cat(cem_ecc, asi_tca_wr_data_63, asi_wr_data_1)
    tca_cmpr_data_in <= tca_dout[63..0]
    tca_ecc <= tca_dout[71..64]
    cep_lsu_rngf_cdbus <= lsu_rngf_cdbus[63..0]
    cep_wr_data <= cep_cep_wr_data
    ceg_data_in <= cat(lit(0, width: 1).replicate(4), cep_wr_data)
    ceg_ecc <= ceg_ecc_out
    cem_ecc <= cem_ecc_out
    cel_syndrome <= cel_cel_syndrome
    cel_ecc <= cel_cel_ecc
    cel_crit_ecc <= cel_cel_crit_ecc
    ced_data_in <= cat(lit(0, width: 1).replicate(4), tic_cmpr_data)
    ced_cerer_ce <= lit(1, width: 1)
    ced_cerer_ue <= lit(1, width: 1)
    ced_syndrome <= ced_syndrome_2
    cer_asi_data <= cer_cer_asi_data
    tlu_ceter_pscce <= cer_tlu_ceter_pscce
    tlu_ceter_de <= cer_tlu_ceter_de
    tlu_ceter_dhcce <= cer_tlu_ceter_dhcce
    ras_spu_tlu_mamu_err_req_v <= spu_tlu_ma_int_req[4]
    ras_spu_tlu_ma_int_req <= spu_tlu_ma_int_req[2..0]
    ras_spu_tlu_cwq_int_req <= spu_tlu_cwq_int_req[2..0]
    ras_asi_wr_data <= cth_wr_data[3..0]
    ras_asi_data <= ras_ras_asi_data
    ras_dsfar_0 <= ras_ras_dsfar_0
    ras_dsfar_1 <= ras_ras_dsfar_1
    ras_dsfar_2 <= ras_ras_dsfar_2
    ras_dsfar_3 <= ras_ras_dsfar_3
    ras_dsfar_4 <= ras_ras_dsfar_4
    ras_dsfar_5 <= ras_ras_dsfar_5
    ras_dsfar_6 <= ras_ras_dsfar_6
    ras_dsfar_7 <= ras_ras_dsfar_7
    ras_dsfar_sel_lsu_va <= ras_ras_dsfar_sel_lsu_va
    ras_dsfar_sel_ras <= ras_ras_dsfar_sel_ras
    ras_dsfar_sel_tsa <= ras_ras_dsfar_sel_tsa
    ras_rd_dsfar <= ras_ras_rd_dsfar
    ras_desr_et_0 <= ras_ras_desr_et_0
    ras_desr_et_1 <= ras_ras_desr_et_1
    ras_desr_et_2 <= ras_ras_desr_et_2
    ras_desr_et_3 <= ras_ras_desr_et_3
    ras_desr_et_4 <= ras_ras_desr_et_4
    ras_desr_et_5 <= ras_ras_desr_et_5
    ras_desr_et_6 <= ras_ras_desr_et_6
    ras_desr_et_7 <= ras_ras_desr_et_7
    ras_desr_ea_0 <= ras_ras_desr_ea_0
    ras_desr_ea_1 <= ras_ras_desr_ea_1
    ras_desr_ea_2 <= ras_ras_desr_ea_2
    ras_desr_ea_3 <= ras_ras_desr_ea_3
    ras_desr_ea_4 <= ras_ras_desr_ea_4
    ras_desr_ea_5 <= ras_ras_desr_ea_5
    ras_desr_ea_6 <= ras_ras_desr_ea_6
    ras_desr_ea_7 <= ras_ras_desr_ea_7
    ras_desr_en <= ras_ras_desr_en
    ras_write_desr_1st <= ras_ras_write_desr_1st
    ras_write_desr_2nd <= ras_ras_write_desr_2nd
    ras_rd_desr <= ras_ras_rd_desr
    ras_fesr_et_0 <= ras_ras_fesr_et_0
    ras_fesr_et_1 <= ras_ras_fesr_et_1
    ras_fesr_et_2 <= ras_ras_fesr_et_2
    ras_fesr_et_3 <= ras_ras_fesr_et_3
    ras_fesr_et_4 <= ras_ras_fesr_et_4
    ras_fesr_et_5 <= ras_ras_fesr_et_5
    ras_fesr_et_6 <= ras_ras_fesr_et_6
    ras_fesr_et_7 <= ras_ras_fesr_et_7
    ras_fesr_ea_0 <= ras_ras_fesr_ea_0
    ras_fesr_ea_1 <= ras_ras_fesr_ea_1
    ras_fesr_ea_2 <= ras_ras_fesr_ea_2
    ras_fesr_ea_3 <= ras_ras_fesr_ea_3
    ras_fesr_ea_4 <= ras_ras_fesr_ea_4
    ras_fesr_ea_5 <= ras_ras_fesr_ea_5
    ras_fesr_ea_6 <= ras_ras_fesr_ea_6
    ras_fesr_ea_7 <= ras_ras_fesr_ea_7
    ras_fesr_en <= ras_ras_fesr_en
    ras_write_fesr <= ras_ras_write_fesr
    ras_fesr_priv <= ras_ras_fesr_priv
    ras_update_priv <= ras_ras_update_priv
    ras_rd_fesr <= ras_ras_rd_fesr
    ras_precise_error <= ras_ras_precise_error
    ras_disrupting_error <= ras_ras_disrupting_error
    ras_deferred_error <= ras_ras_deferred_error
    dfd_desr_f <= dfd_dfd_desr_f
    dfd_desr_s <= dfd_dfd_desr_s
    dfd_fls_desr_f <= dfd_dfd_fls_desr_f
    dfd_fls_desr_s <= dfd_dfd_fls_desr_s
    dfd_fesr_f <= dfd_dfd_fesr_f
    dfd_fesr_priv_0 <= dfd_dfd_fesr_priv_0
    dfd_fesr_priv_1 <= dfd_dfd_fesr_priv_1
    dfd_fesr_priv_2 <= dfd_dfd_fesr_priv_2
    dfd_fesr_priv_3 <= dfd_dfd_fesr_priv_3
    dfd_fesr_priv_4 <= dfd_dfd_fesr_priv_4
    dfd_fesr_priv_5 <= dfd_dfd_fesr_priv_5
    dfd_fesr_priv_6 <= dfd_dfd_fesr_priv_6
    dfd_fesr_priv_7 <= dfd_dfd_fesr_priv_7
    dfd_asi_data <= dfd_dfd_asi_data
    dfd_asi_desr <= dfd_dfd_asi_desr
    sse_shadow_pc <= sse_sse_shadow_pc
    tlu_pc_0_d <= mbd_tlu_pc_0_d
    error_inject_unused_12_0 <= lsu_asi_error_inject[20..8]
    error_inject_unused_22_15 <= lsu_asi_error_inject[30..23]
    error_inject_unused <= cat(error_inject_unused_22_15, lit(0, width: 2), error_inject_unused_12_0)
    l15_spc_cpkt_unused_4_0 <= l15_spc_cpkt[5..1]
    l15_spc_cpkt_unused_12_11 <= l15_spc_cpkt[13..12]
    l15_spc_cpkt_unused <= cat(l15_spc_cpkt_unused_12_11, lit(0, width: 6), l15_spc_cpkt_unused_4_0)
    l15_spc_data1_unused_1_0 <= l15_spc_data1[7..6]
    l15_spc_data1_unused_7_5 <= l15_spc_data1[13..11]
    l15_spc_data1_unused <= cat(l15_spc_data1_unused_7_5, lit(0, width: 3), l15_spc_data1_unused_1_0)
    tlu_flush_ifu <= cat(fls1_tlu_flush_ifu, fls0_tlu_flush_ifu)
    tlu_flush_exu_b <= cat(fls1_tlu_flush_exu_b, fls0_tlu_flush_exu_b)
    tlu_flush_pmu_b <= cat(fls1_tlu_flush_pmu_b, fls0_tlu_flush_pmu_b)
    tlu_flush_pmu_w <= cat(fls1_tlu_flush_pmu_w, fls0_tlu_flush_pmu_w)
    tlu_load_i_tag_access_p <= cat(fls1_tlu_load_i_tag_access_p, fls0_tlu_load_i_tag_access_p)
    tlu_load_i_tag_access_n <= cat(fls1_tlu_load_i_tag_access_n, fls0_tlu_load_i_tag_access_n)
    tlu_load_d_tag_access <= cat(fls1_tlu_load_d_tag_access, fls0_tlu_load_d_tag_access)
    tlu_load_d_tag_access_r <= cat(fls1_tlu_load_d_tag_access_r, fls0_tlu_load_d_tag_access_r)
    fls_pc_sel_npc <= cat(fls1_fls_pc_sel_npc, fls0_fls_pc_sel_npc)
    fls_pc_sel_npc_plus_4 <= cat(fls1_fls_pc_sel_npc_plus_4, fls0_fls_pc_sel_npc_plus_4)
    fls_npc_sel_npc_plus_4 <= cat(fls1_fls_npc_sel_npc_plus_4, fls0_fls_npc_sel_npc_plus_4)
    fls_npc_sel_npc_plus_8 <= cat(fls1_fls_npc_sel_npc_plus_8, fls0_fls_npc_sel_npc_plus_8)
    fls_npc_sel_target <= cat(fls1_fls_npc_sel_target, fls0_fls_npc_sel_target)
    fls_pstate_am_d_ <= cat(fls1_fls_pstate_am_d_, fls0_fls_pstate_am_d_)
    fls_pstate_am_b_ <= cat(fls1_fls_pstate_am_b_, fls0_fls_pstate_am_b_)
    fls_pstate_am_w_ <= cat(fls1_fls_pstate_am_w_, fls0_fls_pstate_am_w_)
    fls_tid_dec_w_in <= cat(fls1_fls_tid_dec_w_in, fls0_fls_tid_dec_w_in)
    fls_por_request <= cat(fls1_fls_por_request, fls0_fls_por_request)
    fls_xir_request <= cat(fls1_fls_xir_request, fls0_fls_xir_request)
    fls_ivt_request <= cat(fls1_fls_ivt_request, fls0_fls_ivt_request)
    fls_sir_request <= cat(fls1_fls_sir_request, fls0_fls_sir_request)
    fls_itm_request <= cat(fls1_fls_itm_request, fls0_fls_itm_request)
    fls_iln_request <= cat(fls1_fls_iln_request, fls0_fls_iln_request)
    fls_hst_request <= cat(fls1_fls_hst_request, fls0_fls_hst_request)
    fls_tlz_request <= cat(fls1_fls_tlz_request, fls0_fls_tlz_request)
    fls_sma_request <= cat(fls1_fls_sma_request, fls0_fls_sma_request)
    fls_cwq_request <= cat(fls1_fls_cwq_request, fls0_fls_cwq_request)
    fls_ade_request <= cat(fls1_fls_ade_request, fls0_fls_ade_request)
    fls_iae_request <= cat(fls1_fls_iae_request, fls0_fls_iae_request)
    fls_ipe_request <= cat(fls1_fls_ipe_request, fls0_fls_ipe_request)
    fls_ipv_request <= cat(fls1_fls_ipv_request, fls0_fls_ipv_request)
    fls_inp_request <= cat(fls1_fls_inp_request, fls0_fls_inp_request)
    fls_iar_request <= cat(fls1_fls_iar_request, fls0_fls_iar_request)
    fls_irr_request <= cat(fls1_fls_irr_request, fls0_fls_irr_request)
    fls_mar_request <= cat(fls1_fls_mar_request, fls0_fls_mar_request)
    fls_mrr_request <= cat(fls1_fls_mrr_request, fls0_fls_mrr_request)
    fls_pro_request <= cat(fls1_fls_pro_request, fls0_fls_pro_request)
    fls_ill_request <= cat(fls1_fls_ill_request, fls0_fls_ill_request)
    fls_don_request <= cat(fls1_fls_don_request, fls0_fls_don_request)
    fls_ret_request <= cat(fls1_fls_ret_request, fls0_fls_ret_request)
    fls_fpd_request <= cat(fls1_fls_fpd_request, fls0_fls_fpd_request)
    fls_snn_request <= cat(fls1_fls_snn_request, fls0_fls_snn_request)
    fls_sno_request <= cat(fls1_fls_sno_request, fls0_fls_sno_request)
    fls_fnn_request <= cat(fls1_fls_fnn_request, fls0_fls_fnn_request)
    fls_fno_request <= cat(fls1_fls_fno_request, fls0_fls_fno_request)
    fls_clw_request <= cat(fls1_fls_clw_request, fls0_fls_clw_request)
    fls_dtm_request <= cat(fls1_fls_dtm_request, fls0_fls_dtm_request)
    fls_ldf_request <= cat(fls1_fls_ldf_request, fls0_fls_ldf_request)
    fls_stf_request <= cat(fls1_fls_stf_request, fls0_fls_stf_request)
    fls_dap_request <= cat(fls1_fls_dap_request, fls0_fls_dap_request)
    fls_vaw_request <= cat(fls1_fls_vaw_request, fls0_fls_vaw_request)
    fls_iaw_request <= cat(fls1_fls_iaw_request, fls0_fls_iaw_request)
    fls_paw_request <= cat(fls1_fls_paw_request, fls0_fls_paw_request)
    fls_maa_request <= cat(fls1_fls_maa_request, fls0_fls_maa_request)
    fls_fpe_request <= cat(fls1_fls_fpe_request, fls0_fls_fpe_request)
    fls_fei_request <= cat(fls1_fls_fei_request, fls0_fls_fei_request)
    fls_fof_request <= cat(fls1_fls_fof_request, fls0_fls_fof_request)
    fls_pra_request <= cat(fls1_fls_pra_request, fls0_fls_pra_request)
    fls_dia_request <= cat(fls1_fls_dia_request, fls0_fls_dia_request)
    fls_ups_request <= cat(fls1_fls_ups_request, fls0_fls_ups_request)
    fls_dpv_request <= cat(fls1_fls_dpv_request, fls0_fls_dpv_request)
    fls_dnc_request <= cat(fls1_fls_dnc_request, fls0_fls_dnc_request)
    fls_dnf_request <= cat(fls1_fls_dnf_request, fls0_fls_dnf_request)
    fls_dso_request <= cat(fls1_fls_dso_request, fls0_fls_dso_request)
    fls_tof_request <= cat(fls1_fls_tof_request, fls0_fls_tof_request)
    fls_dbz_request <= cat(fls1_fls_dbz_request, fls0_fls_dbz_request)
    fls_tcc_request <= cat(fls1_fls_tcc_request, fls0_fls_tcc_request)
    fls_dae_request <= cat(fls1_fls_dae_request, fls0_fls_dae_request)
    fls_lsr_request <= cat(fls1_fls_lsr_request, fls0_fls_lsr_request)
    fls_irt_request <= cat(fls1_fls_irt_request, fls0_fls_irt_request)
    fls_drt_request <= cat(fls1_fls_drt_request, fls0_fls_drt_request)
    fls_pmu_request <= cat(fls1_fls_pmu_request, fls0_fls_pmu_request)
    fls_mqr_request <= cat(fls1_fls_mqr_request, fls0_fls_mqr_request)
    fls_dqr_request <= cat(fls1_fls_dqr_request, fls0_fls_dqr_request)
    fls_rqr_request <= cat(fls1_fls_rqr_request, fls0_fls_rqr_request)
    fls_idl_request <= cat(fls1_fls_idl_request, fls0_fls_idl_request)
    fls_res_request <= cat(fls1_fls_res_request, fls0_fls_res_request)
    fls_ssr_request <= cat(fls1_fls_ssr_request, fls0_fls_ssr_request)
    fls_ssc_request <= cat(fls1_fls_ssc_request, fls0_fls_ssc_request)
    fls_nns_request <= cat(fls1_fls_nns_request, fls0_fls_nns_request)
    fls_ime_request <= cat(fls1_fls_ime_request, fls0_fls_ime_request)
    fls_dme_request <= cat(fls1_fls_dme_request, fls0_fls_dme_request)
    fls_eer_request <= cat(fls1_fls_eer_request, fls0_fls_eer_request)
    fls_icp_request <= cat(fls1_fls_icp_request, fls0_fls_icp_request)
    fls_ftt_request <= cat(fls1_fls_ftt_request, fls0_fls_ftt_request)
    fls_ibp_request <= cat(fls1_fls_ibp_request, fls0_fls_ibp_request)
    fls_tct_request <= cat(fls1_fls_tct_request, fls0_fls_tct_request)
    fls_ref_request <= cat(fls1_fls_ref_request, fls0_fls_ref_request)
    fls_ipe_dme_request <= cat(fls1_fls_ipe_dme_request, fls0_fls_ipe_dme_request)
    fls_pc_valid <= cat(fls1_fls_pc_valid, fls0_fls_pc_valid)
    fls_load_dsfar <= cat(fls1_fls_load_dsfar, fls0_fls_load_dsfar)
    fls_irf_cecc_b <= cat(fls1_fls_irf_cecc_b, fls0_fls_irf_cecc_b)
    fls_irf_uecc_b <= cat(fls1_fls_irf_uecc_b, fls0_fls_irf_uecc_b)
    fls_kill_irf_ecc_w <= cat(fls1_fls_kill_irf_ecc_w, fls0_fls_kill_irf_ecc_w)
    fls_core_running <= cat(fls1_fls_core_running, fls0_fls_core_running)
    fls_pct_pc_en <= cat(fls1_fls_pct_pc_en, fls0_fls_pct_pc_en)
    fls_pct_npc_en <= cat(fls1_fls_pct_npc_en, fls0_fls_pct_npc_en)
    fls_trl_l1en <= cat(fls1_fls_trl_l1en, fls0_fls_trl_l1en)
    fls_flush <= cat(fls1_fls_flush, fls0_fls_flush)
    fls_disrupting_flush_w <= cat(fls1_fls_disrupting_flush_w, fls0_fls_disrupting_flush_w)
    fls_ss_update_pc_w <= cat(fls1_fls_ss_update_pc_w, fls0_fls_ss_update_pc_w)
    tlu_iht_request <= cat(fls1_tlu_iht_request, fls0_tlu_iht_request)
    tlu_dht_request <= cat(fls1_tlu_dht_request, fls0_tlu_dht_request)
    tlu_itlb_bypass_e <= cat(fls1_tlu_itlb_bypass_e, fls0_tlu_itlb_bypass_e)
    tlu_retry_state <= cat(fls1_tlu_retry_state, fls0_tlu_retry_state)
    tlu_halted <= cat(fls1_tlu_halted, fls0_tlu_halted)
    pct_tsa_pc_oor_va <= cat(pct1_pct_tsa_pc_oor_va, pct0_pct_tsa_pc_oor_va)
    pct_tsa_npc_oor_va <= cat(pct1_pct_tsa_npc_oor_va, pct0_pct_tsa_npc_oor_va)
    pct_tsa_npc_nonseq <= cat(pct1_pct_tsa_npc_nonseq, pct0_pct_tsa_npc_nonseq)
    pct_npc_is_nonseq <= cat(pct1_pct_npc_is_nonseq, pct0_pct_npc_is_nonseq)
    pct_pc_oor_va_e <= cat(pct1_pct_pc_oor_va_e, pct0_pct_pc_oor_va_e)
    tlu_core_running_status <= cat(trl1_spc_core_running_status, trl0_spc_core_running_status)
    trl_core_running_status <= cat(trl1_trl_core_running_status, trl0_trl_core_running_status)
    trl_pil_mask_15 <= cat(trl1_trl_pil_mask_15, trl0_trl_pil_mask_15)
    trl_iln_exc <= cat(trl1_trl_iln_exc, trl0_trl_iln_exc)
    trl_hstick_match <= cat(trl1_trl_hstick_match, trl0_trl_hstick_match)
    trl_unhalt_ <= cat(trl1_trl_unhalt_, trl0_trl_unhalt_)
    trl_tlz_exc <= cat(trl1_trl_tlz_exc, trl0_trl_tlz_exc)
    trl_nns_exc <= cat(trl1_trl_nns_exc, trl0_trl_nns_exc)
    trl_ssc_exc <= cat(trl1_trl_ssc_exc, trl0_trl_ssc_exc)
    trl_pc_sel_trap_pc <= cat(trl1_trl_pc_sel_trap_pc, trl0_trl_pc_sel_trap_pc)
    trl_npc_sel_trap_npc <= cat(trl1_trl_npc_sel_trap_npc, trl0_trl_npc_sel_trap_npc)
    trl_npc_sel_tnpc <= cat(trl1_trl_npc_sel_tnpc, trl0_trl_npc_sel_tnpc)
    trl_invalidate_pc <= cat(trl1_trl_invalidate_pc, trl0_trl_invalidate_pc)
    trl_invalidate_npc <= cat(trl1_trl_invalidate_npc, trl0_trl_invalidate_npc)
    trl_pc_pstate_am_ <= cat(trl1_trl_pc_pstate_am_, trl0_trl_pc_pstate_am_)
    trl_pc_sel_pc <= cat(trl1_trl_pc_sel_pc, trl0_trl_pc_sel_pc)
    trl_pc_sel_npc <= cat(trl1_trl_pc_sel_npc, trl0_trl_pc_sel_npc)
    trl_pc_sel_trap <= cat(trl1_trl_pc_sel_trap, trl0_trl_pc_sel_trap)
    trl_pc_sel_reset <= cat(trl1_trl_pc_sel_reset, trl0_trl_pc_sel_reset)
    trl_pc_done <= cat(trl1_trl_pc_done, trl0_trl_pc_done)
    trl_pc_retry <= cat(trl1_trl_pc_retry, trl0_trl_pc_retry)
    trl_pc_tte <= cat(trl1_trl_pc_tte, trl0_trl_pc_tte)
    trl_pct_trap_pc_en <= cat(trl1_trl_pct_trap_pc_en, trl0_trl_pct_trap_pc_en)
    trl_pct_tnpc_en <= cat(trl1_trl_pct_tnpc_en, trl0_trl_pct_tnpc_en)
    trl_stay_in_priv <= cat(trl1_trl_stay_in_priv, trl0_trl_stay_in_priv)
    trl_reset_trap <= cat(trl1_trl_reset_trap, trl0_trl_reset_trap)
    trl_other_trap <= cat(trl1_trl_other_trap, trl0_trl_other_trap)
    trl_tl_gt_0 <= cat(trl1_trl_tl_gt_0, trl0_trl_tl_gt_0)
    trl_tl_eq_0 <= cat(trl1_trl_tl_eq_0, trl0_trl_tl_eq_0)
    trl_tsa_wr_en_pre <= cat(trl1_trl_tsa_wr_en, trl0_trl_tsa_wr_en)
    trl_tsa_rd_en <= cat(trl1_trl_tsa_rd_en, trl0_trl_tsa_rd_en)
    trl_ss_complete <= cat(trl1_trl_ss_complete, trl0_trl_ss_complete)
    trl_fls_npc_en <= cat(trl1_trl_fls_npc_en, trl0_trl_fls_npc_en)
    trl_tel_en <= cat(trl1_trl_tel_en, trl0_trl_tel_en)
    trl_trap_taken <= cat(trl1_trl_trap_taken, trl0_trl_trap_taken)
    trl_tsacu_en_in <= cat(trl1_trl_tsacu_en_in, trl0_trl_tsacu_en_in)
    tlu_tccd <= cat(trl1_tlu_tccd, trl0_tlu_tccd)
    tlu_tcud <= cat(trl1_tlu_tcud, trl0_tlu_tcud)
    tlu_window_block <= cat(trl1_tlu_window_block, trl0_tlu_window_block)
    tlu_retry <= cat(trl1_tlu_retry, trl0_tlu_retry)
    tlu_ifu_invalidate <= cat(trl1_tlu_ifu_invalidate, trl0_tlu_ifu_invalidate)
    tlu_itlb_reload <= cat(trl1_tlu_itlb_reload, trl0_tlu_itlb_reload)
    tlu_tl_gt_0 <= cat(trl1_tlu_tl_gt_0, trl0_tlu_tl_gt_0)
    tlu_mmu_tl_gt_0 <= cat(trl1_tlu_mmu_tl_gt_0, trl0_tlu_mmu_tl_gt_0)
    tlu_release_tte <= cat(trl1_tlu_release_tte, trl0_tlu_release_tte)
    tlu_lsu_clear_ctl_reg_ <= cat(trl1_tlu_lsu_clear_ctl_reg_, trl0_tlu_lsu_clear_ctl_reg_)
    tlu_pmu_trap_taken <= cat(trl1_tlu_pmu_trap_taken, trl0_tlu_pmu_trap_taken)
    tlu_pmu_trap_mask_e <= cat(trl1_tlu_pmu_trap_mask_e, trl0_tlu_pmu_trap_mask_e)
    teg0_ecc <= cat(teg01_ecc_out, teg00_ecc_out)
    tem0_ecc <= cat(tem01_ecc_out, tem00_ecc_out)
    tel_tsacu_exc <= cat(tel1_tel_tsacu_exc, tel0_tel_tsacu_exc)
    tlu_tsac <= cat(tel1_tel_tsac_exc, tel0_tel_tsac_exc)
    tlu_tsau <= cat(tel1_tel_tsau_exc, tel0_tel_tsau_exc)
    ted0_syndrome <= cat(ted01_syndrome, ted00_syndrome)
    trl_tsa_wr_en <= cat(tsb1_wr_en_out, tsb0_wr_en_out)
    tsa_tnpc_nonseq_0_0 <= tsa0_dout[133]
    tsa_tnpc_nonseq_1_1 <= tsa1_dout[133]
    tsa_tnpc_nonseq <= cat(tsa_tnpc_nonseq_1_1, tsa_tnpc_nonseq_0_0)
    tsa_tnpc_oor_va_0_0 <= tsa0_dout[150]
    tsa_tnpc_oor_va_1_1 <= tsa1_dout[150]
    tsa_tnpc_oor_va <= cat(tsa_tnpc_oor_va_1_1, tsa_tnpc_oor_va_0_0)
    tsa_tpc_oor_va_0_0 <= tsa0_dout[151]
    tsa_tpc_oor_va_1_1 <= tsa1_dout[151]
    tsa_tpc_oor_va <= cat(tsa_tpc_oor_va_1_1, tsa_tpc_oor_va_0_0)
    teg1_ecc <= cat(teg11_ecc_out, teg10_ecc_out)
    tem1_ecc <= cat(tem11_ecc_out, tem10_ecc_out)
    ted1_syndrome <= cat(ted11_syndrome, ted10_syndrome)
    tsd_wr_tpc_oor_va <= cat(tsd1_tsd_wr_tpc_oor_va, tsd0_tsd_wr_tpc_oor_va)
    tsd_wr_tnpc_oor_va <= cat(tsd1_tsd_wr_tnpc_oor_va, tsd0_tsd_wr_tnpc_oor_va)
    tsd_wr_tnpc_nonseq <= cat(tsd1_tsd_wr_tnpc_nonseq, tsd0_tsd_wr_tnpc_nonseq)
    tsd_tpc_oor_va <= cat(tsd1_tsd_tpc_oor_va, tsd0_tsd_tpc_oor_va)
    tsd_tnpc_oor_va <= cat(tsd1_tsd_tnpc_oor_va, tsd0_tsd_tnpc_oor_va)
    tsd_tnpc_nonseq <= cat(tsd1_tsd_tnpc_nonseq, tsd0_tsd_tnpc_nonseq)
    tsd_hpstate_ibe <= cat(tsd1_tsd_hpstate_ibe, tsd0_tsd_hpstate_ibe)
    tsd_hpstate_red <= cat(tsd1_tsd_hpstate_red, tsd0_tsd_hpstate_red)
    tsd_hpstate_hpriv <= cat(tsd1_tsd_hpstate_hpriv, tsd0_tsd_hpstate_hpriv)
    tsd_hpstate_tlz <= cat(tsd1_tsd_hpstate_tlz, tsd0_tsd_hpstate_tlz)
    tsd_pstate_tct <= cat(tsd1_tsd_pstate_tct, tsd0_tsd_pstate_tct)
    tsd_pstate_priv <= cat(tsd1_tsd_pstate_priv, tsd0_tsd_pstate_priv)
    tsd_pstate_ie <= cat(tsd1_tsd_pstate_ie, tsd0_tsd_pstate_ie)
    tsd_pstate_am <= cat(tsd1_tsd_pstate_am, tsd0_tsd_pstate_am)
    tsd_htstate_hpriv <= cat(tsd1_tsd_htstate_hpriv, tsd0_tsd_htstate_hpriv)
    tsd_itlb_bypass <= cat(tsd1_tsd_itlb_bypass, tsd0_tsd_itlb_bypass)
    tlu_itlb_bypass <= cat(tsd1_tlu_itlb_bypass, tsd0_tlu_itlb_bypass)
    tlu_lsu_hpstate_hpriv <= cat(tsd1_tlu_lsu_hpstate_hpriv, tsd0_tlu_lsu_hpstate_hpriv)
    tlu_lsu_pstate_priv <= cat(tsd1_tlu_lsu_pstate_priv, tsd0_tlu_lsu_pstate_priv)
    tlu_ifu_hpstate_hpriv <= cat(tsd1_tlu_ifu_hpstate_hpriv, tsd0_tlu_ifu_hpstate_hpriv)
    tlu_ifu_pstate_priv <= cat(tsd1_tlu_ifu_pstate_priv, tsd0_tlu_ifu_pstate_priv)
    tlu_pmu_hpstate_hpriv <= cat(tsd1_tlu_pmu_hpstate_hpriv, tsd0_tlu_pmu_hpstate_hpriv)
    tlu_pmu_pstate_priv <= cat(tsd1_tlu_pmu_pstate_priv, tsd0_tlu_pmu_pstate_priv)
    tlu_dec_hpstate_hpriv <= cat(tsd1_tlu_dec_hpstate_hpriv, tsd0_tlu_dec_hpstate_hpriv)
    tlu_dec_pstate_priv <= cat(tsd1_tlu_dec_pstate_priv, tsd0_tlu_dec_pstate_priv)
    tlu_dec_pstate_pef <= cat(tsd1_tlu_dec_pstate_pef, tsd0_tlu_dec_pstate_pef)
    tlu_pstate_cle <= cat(tsd1_tlu_pstate_cle, tsd0_tlu_pstate_cle)
    tlu_pstate_am <= cat(tsd1_tlu_pstate_am, tsd0_tlu_pstate_am)
  end
end
