# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_fls_ctl.v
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

# design/sys/iop/spc/tlu/rtl/tlu_fls_ctl.v:35 (fixed configuration)
class TluFlsCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_fls_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :spc_aclk_wmr
  input :wmr_scan_in
  input :lsu_tlu_pmen
  input :thread_group
  input :trl_shscanid, width: 3
  input :tcu_core_running, width: 4
  input :tcu_ss_mode
  input :tcu_do_mode
  input :tcu_ss_request
  input :cxi_xir, width: 4
  input :cxi_ivt, width: 4
  input :dec_raw_pick_p, width: 3
  input :dec_tid_m, width: 2
  input :dec_inst_valid_m
  input :dec_lsu_inst_m
  input :dec_fgu_inst_m
  input :dec_illegal_inst_m
  input :dec_exc_m, width: 5
  input :dec_done_inst_m
  input :dec_retry_inst_m
  input :dec_sir_inst_m
  input :dec_hpriv_exc_m
  input :dec_priv_exc_m
  input :dec_fpdisable_exc_m
  input :dec_br_taken_m
  input :dec_annul_ds_m
  input :dec_ds_m
  input :dec_icache_perr_m
  input :dec_cti_inst_m
  input :dec_flush_b
  input :exu_ibp_m
  input :exu_tcc_m
  input :exu_tof_m
  input :exu_cecc_m
  input :exu_uecc_m
  input :exu_oor_va_m
  input :exu_misalign_m
  input :exu_spill_b
  input :exu_fill_m
  input :exu_normal_b
  input :exu_cleanwin_b
  input :exu_wstate_b, width: 3
  input :exu_trap_number_b, width: 8
  input :exu_cwp0, width: 3
  input :exu_cwp1, width: 3
  input :exu_cwp2, width: 3
  input :exu_cwp3, width: 3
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
  input :lsu_trap_flush, width: 4
  input :lsu_spec_enable, width: 4
  input :lsu_tlb_bypass_b
  input :lsu_tlb_real_b
  input :lsu_sync_inst_b
  input :lsu_tlu_twocycle_m
  input :lsu_block_store_b, width: 4
  input :lsu_dcl2u_err_g
  input :lsu_dcl2nd_err_g
  input :lsu_dcerr_tid_g, width: 3
  input :lsu_sbdlc_err_g
  input :lsu_sbdlu_err_g
  input :lsu_sbapp_err_g
  input :lsu_sbdiou_err_g
  input :lsu_stberr_tid_g, width: 3
  input :lsu_dttp_err_b
  input :lsu_dtdp_err_b
  input :lsu_dtmh_err_b
  input :lsu_perfmon_trap_b
  input :lsu_perfmon_trap_g
  input :lsu_immu_enable, width: 4
  input :fgu_predict_fx2
  input :fgu_pdist_beat2_fx1
  input :fgu_cecc_fx2
  input :fgu_uecc_fx2
  input :fgu_fpx_ieee_trap_fw
  input :fgu_fpd_ieee_trap_fw
  input :fgu_fpx_unfin_fw
  input :fgu_fpd_unfin_fw
  input :fgu_fpd_idiv0_trap_fw
  input :fgu_fpx_trap_tid_fw, width: 3
  input :fgu_fpd_trap_tid_fw, width: 3
  input :asi_ece_exc
  input :asi_eue_exc
  input :asi_ecc_tid, width: 3
  input :asi_irl_cleared, width: 4
  input :asi_halt, width: 4
  input :asi_decr, width: 18
  input :asi_clear_spu_trap_req, width: 4
  input :tel_tsacu_exc, width: 4
  input :mmu_hw_tw_enable, width: 4
  input :mmu_i_unauth_access, width: 4
  input :mmu_i_tsb_miss, width: 4
  input :mmu_d_tsb_miss, width: 4
  input :mmu_i_tte_outofrange, width: 4
  input :mmu_d_tte_outofrange, width: 4
  input :mmu_asi_cecc
  input :mmu_asi_uecc
  input :mmu_asi_tid, width: 3
  input :mmu_i_eccerr, width: 4
  input :mmu_d_eccerr, width: 4
  input :mmu_thr0_err_type_b1
  input :mmu_thr1_err_type_b1
  input :mmu_thr2_err_type_b1
  input :mmu_thr3_err_type_b1
  input :mmu_dae_req
  input :mmu_dae_tid, width: 3
  input :spu_tlu_ma_int_req, width: 5
  input :spu_tlu_cwq_int_req, width: 4
  input :pmu_tlu_trap_m, width: 4
  input :pmu_tlu_debug_event, width: 4
  input :pct_iaw_exc_e, width: 2
  input :pct_npc_0_w, width: 2
  input :pct_npc_1_w, width: 2
  input :pct_npc_2_w, width: 2
  input :pct_npc_3_w, width: 2
  input :pct_pc_oor_va_e
  input :flsx_flush_lsu_b
  input :flsx_flush_fgu_b
  input :trl_tl_eq_0, width: 4
  input :trl_pil_mask_15, width: 4
  input :trl_iln_exc, width: 4
  input :trl_hstick_match, width: 4
  input :trl_unhalt_, width: 4
  input :trl_tlz_exc, width: 4
  input :trl_nns_exc, width: 4
  input :trl_ssc_exc, width: 4
  input :trl_invalidate_pc, width: 4
  input :trl_invalidate_npc, width: 4
  input :trl_pc_sel_trap_pc, width: 4
  input :trl_fls_npc_en, width: 4
  input :trl_trap_taken, width: 4
  input :trl_take_sma
  input :trl_take_cwq
  input :trl_take_xir
  input :trl_take_ftt
  input :trl_core_running_status, width: 4
  input :trl_check_rqr
  input :tlu_ceter_de, width: 4
  input :tlu_ceter_dhcce, width: 4
  input :tsd_hpstate_ibe, width: 4
  input :tsd_hpstate_hpriv, width: 4
  input :tsd_hpstate_red, width: 4
  input :tsd_pstate_tct, width: 4
  input :tsd_pstate_priv, width: 4
  input :tsd_pstate_ie, width: 4
  input :tsd_pstate_am, width: 4
  input :tsd_itlb_bypass, width: 4
  input :tsd_mrqr_exc_
  input :tsd_dqr_exc_
  input :asi_check_qr_exc, width: 4
  input :dfd_fls_desr_f, width: 4
  input :dfd_fls_desr_s, width: 4
  input :ras_precise_error, width: 4
  input :ras_disrupting_error, width: 4
  input :ras_deferred_error, width: 4
  output :scan_out
  output :wmr_scan_out
  output :fls_spc_hardstop_request
  output :fls_spc_softstop_request
  output :fls_spc_trigger_pulse
  output :tlu_dbg_instr_cmt_grp, width: 2
  output :tlu_flush_ifu, width: 4
  output :tlu_flush_exu_b
  output :tlu_flush_lsu_b
  output :tlu_flush_fgu_b
  output :tlu_flush_pmu_b
  output :tlu_flush_pmu_w
  output :tlu_load_i_tag_access_p, width: 4
  output :tlu_load_i_tag_access_n, width: 4
  output :tlu_load_d_tag_access, width: 4
  output :tlu_load_d_tag_access_r, width: 4
  output :fls_flush_lsu_b
  output :fls_flush_fgu_b
  output :fls_pc_is_npc
  output :fls_tid_d, width: 2
  output :fls_tid_dec_b, width: 4
  output :fls_tid_dec_w, width: 4
  output :fls_pc_sel_npc, width: 4
  output :fls_pc_sel_npc_plus_4, width: 4
  output :fls_npc_sel_npc_plus_4, width: 4
  output :fls_npc_sel_npc_plus_8, width: 4
  output :fls_npc_sel_target, width: 4
  output :fls_npc_b_sel_npc
  output :fls_pstate_am_d_
  output :fls_pstate_am_b_
  output :fls_pstate_am_w_
  output :fls_lsu_inst_w
  output :fls_dfd_lsu_inst_b
  output :fls_wstate0, width: 3
  output :fls_wstate1, width: 3
  output :fls_wstate2, width: 3
  output :fls_wstate3, width: 3
  output :fls_tcc_number_0, width: 8
  output :fls_tcc_number_1, width: 8
  output :fls_tcc_number_2, width: 8
  output :fls_tcc_number_3, width: 8
  output :fls_tid_dec_w_in, width: 4
  output :fls_por_request, width: 4
  output :fls_xir_request, width: 4
  output :fls_ivt_request, width: 4
  output :fls_sir_request, width: 4
  output :fls_itm_request, width: 4
  output :fls_iln_request, width: 4
  output :fls_hst_request, width: 4
  output :fls_tlz_request, width: 4
  output :fls_sma_request, width: 4
  output :fls_cwq_request, width: 4
  output :fls_ade_request, width: 4
  output :fls_iae_request, width: 4
  output :fls_ipe_request, width: 4
  output :fls_ipv_request
  output :fls_inp_request
  output :fls_iar_request
  output :fls_irr_request
  output :fls_mar_request
  output :fls_mrr_request
  output :fls_pro_request
  output :fls_ill_request
  output :fls_don_request
  output :fls_ret_request
  output :fls_fpd_request
  output :fls_snn_request
  output :fls_sno_request
  output :fls_fnn_request
  output :fls_fno_request
  output :fls_clw_request
  output :fls_dtm_request, width: 4
  output :fls_ldf_request
  output :fls_stf_request
  output :fls_dap_request
  output :fls_vaw_request
  output :fls_iaw_request
  output :fls_paw_request
  output :fls_maa_request
  output :fls_fpe_request
  output :fls_fei_request, width: 4
  output :fls_fof_request, width: 4
  output :fls_pra_request, width: 4
  output :fls_dia_request
  output :fls_ups_request, width: 4
  output :fls_dpv_request
  output :fls_dnc_request
  output :fls_dnf_request
  output :fls_dso_request
  output :fls_tof_request
  output :fls_dbz_request, width: 4
  output :fls_tcc_request
  output :fls_dae_request, width: 4
  output :fls_lsr_request, width: 4
  output :fls_irt_request
  output :fls_drt_request
  output :fls_pmu_request, width: 4
  output :fls_mqr_request, width: 4
  output :fls_dqr_request, width: 4
  output :fls_rqr_request, width: 4
  output :fls_idl_request, width: 4
  output :fls_res_request, width: 4
  output :fls_ssr_request, width: 4
  output :fls_ssc_request, width: 4
  output :fls_nns_request, width: 4
  output :fls_ime_request, width: 4
  output :fls_dme_request, width: 4
  output :fls_eer_request, width: 4
  output :fls_icp_request
  output :fls_ftt_request, width: 4
  output :fls_ibp_request
  output :fls_tct_request
  output :fls_ref_request
  output :fls_ipe_dme_request
  output :fls_pc_valid, width: 4
  output :fls_load_dsfar, width: 4
  output :fls_irf_cecc_b
  output :fls_irf_uecc_b
  output :fls_kill_irf_ecc_w
  output :fls_cwp0, width: 3
  output :fls_cwp1, width: 3
  output :fls_cwp2, width: 3
  output :fls_cwp3, width: 3
  output :fls_core_running, width: 4
  output :fls_ss_request
  output :fls_pct_pc_en, width: 4
  output :fls_pct_npc_en, width: 4
  output :fls_trl_l1en, width: 4
  output :fls_npc_if_cnt_eq_1_d, width: 3
  output :fls_npc_if_cnt_eq_2_d, width: 3
  output :fls_npc_if_cnt_eq_3_d, width: 3
  output :fls_flush, width: 4
  output :fls_disrupting_flush_w
  output :fls_f_cecc_w
  output :fls_f_uecc_w
  output :fls_ss_update_pc_w
  output :tlu_iht_request, width: 4
  output :tlu_dht_request, width: 4
  output :tlu_itlb_bypass_e
  output :tlu_tag_access_tid_b, width: 2
  output :tlu_i_tag_access_b
  output :tlu_d_tag_access_b
  output :tlu_retry_state, width: 4
  output :tlu_halted, width: 4

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :beat_two_b_in
  wire :l_tlu_twocycle_b
  wire :fgu_inst_b
  wire :beat_two_b_lat_scanin
  wire :beat_two_b_lat_scanout
  wire :beat_two_b
  wire :pbeat_two_b
  wire :beat_two_w
  wire :exc_for_w
  wire :l1en_b2w_in
  wire :pre_inst_valid_b
  wire :l1en_b2w
  wire :tid_dec_w, width: 4
  wire :flush_gfb, width: 4
  wire :m_dae_req_w, width: 4
  wire :por_req, width: 4
  wire :res_req, width: 4
  wire :trap_flush, width: 4
  wire :pdist_ecc_w, width: 4
  wire :ssr_req, width: 4
  wire :multicycle_nns_to_npc_w, width: 4
  wire :l1en_b2w_lat_scanin
  wire :l1en_b2w_lat_scanout
  wire :l1clk_pm1
  wire :l1clk
  wire :hpstate_hpriv_lat_scanin
  wire :hpstate_hpriv_lat_scanout
  wire :hpstate_hpriv, width: 4
  wire :hpriv_bar_or_ie_in, width: 4
  wire :hpriv_bar_or_ie_lat_scanin
  wire :hpriv_bar_or_ie_lat_scanout
  wire :phpriv_bar_or_ie, width: 4
  wire :hpriv_bar_or_ie_m, width: 4
  wire :tid_dec_m, width: 4
  wire :hpriv_bar_and_ie_in, width: 4
  wire :hpriv_bar_and_ie_lat_scanin
  wire :hpriv_bar_and_ie_lat_scanout
  wire :hpriv_bar_and_ie, width: 4
  wire :tid_p, width: 2
  wire :tid_dec_d_lat_scanin
  wire :tid_dec_d_lat_scanout
  wire :tid_d, width: 2
  wire :tid_dec_d, width: 4
  wire :itlb_bypass_lat_scanin
  wire :itlb_bypass_lat_scanout
  wire :itlb_bypass, width: 4
  wire :itlb_bypass_d
  wire :itlb_bypass_e_lat_scanin
  wire :itlb_bypass_e_lat_scanout
  wire :itlb_bypass_e
  wire :l_tlu_twocycle_b_in
  wire :l_tlu_twocycle_b_lat_scanin
  wire :l_tlu_twocycle_b_lat_scanout
  wire :tid_m, width: 2
  wire :twocycle_inst_b
  wire :tid_b, width: 2
  wire :tid_b_lat_scanin
  wire :tid_b_lat_scanout
  wire :fast_tid_dec_b_lat_scanin
  wire :fast_tid_dec_b_lat_scanout
  wire :fast_tid_dec_b, width: 4
  wire :inst_valid_m
  wire :pre_inst_valid_b_lat_scanin
  wire :pre_inst_valid_b_lat_scanout
  wire :tid_dec_b, width: 4
  wire :tl_eq_0_lat_scanin
  wire :tl_eq_0_lat_scanout
  wire :tl_eq_0, width: 4
  wire :tl_eq_0_b
  wire :inst_valid_b
  wire :flush_b
  wire :preflush_exu_b
  wire :exception_for_w
  wire :bsee_flush_b
  wire :lsu_inst_m
  wire :lsu_inst_b
  wire :lsu_inst_b_lat_scanin
  wire :lsu_inst_b_lat_scanout
  wire :fgu_inst_m
  wire :fgu_inst_b_lat_scanin
  wire :fgu_inst_b_lat_scanout
  wire :illegal_inst_b_in
  wire :illegal_inst_b_lat_scanin
  wire :illegal_inst_b_lat_scanout
  wire :pillegal_inst_b
  wire :illegal_inst_b
  wire :illegal_sir_b
  wire :illegal_done_inst_b
  wire :illegal_retry_inst_b
  wire :itlb_miss_m
  wire :itlb_miss_b_lat_scanin
  wire :itlb_miss_b_lat_scanout
  wire :itlb_miss_b
  wire :ra_itlb_miss_m
  wire :ra_itlb_miss_b_lat_scanin
  wire :ra_itlb_miss_b_lat_scanout
  wire :ra_itlb_miss_b
  wire :itlb_priv_exc_m
  wire :itlb_priv_exc_b_lat_scanin
  wire :itlb_priv_exc_b_lat_scanout
  wire :itlb_priv_exc_b
  wire :itlb_nfo_exc_m
  wire :itlb_nfo_exc_b_lat_scanin
  wire :itlb_nfo_exc_b_lat_scanout
  wire :itlb_nfo_exc_b
  wire :i_l2_unde_m
  wire :i_l2_unde_b_lat_scanin
  wire :i_l2_unde_b_lat_scanout
  wire :i_l2_unde_b
  wire :i_oor_va_m
  wire :i_oor_va_b_lat_scanin
  wire :i_oor_va_b_lat_scanout
  wire :i_oor_va_b
  wire :i_ra_oor_va_m
  wire :i_ra_oor_va_b_lat_scanin
  wire :i_ra_oor_va_b_lat_scanout
  wire :i_ra_oor_va_b
  wire :itlb_err_m
  wire :itlb_err_b_lat_scanin
  wire :itlb_err_b_lat_scanout
  wire :itlb_err_b
  wire :pre_icache_exc_m
  wire :ic_err_m
  wire :ic_err_b_lat_scanin
  wire :ic_err_b_lat_scanout
  wire :ic_err_b
  wire :done_inst_b_in
  wire :done_inst_b_lat_scanin
  wire :done_inst_b_lat_scanout
  wire :pdone_inst_b
  wire :done_inst_b
  wire :priv_exc_b
  wire :retry_inst_b_in
  wire :retry_inst_b_lat_scanin
  wire :retry_inst_b_lat_scanout
  wire :pretry_inst_b
  wire :retry_inst_b
  wire :sir_b_in
  wire :sir_b_lat_scanin
  wire :sir_b_lat_scanout
  wire :psir_b
  wire :in_hpriv_b
  wire :sir_b
  wire :hpriv_exc_b_in
  wire :hpriv_exc_b_lat_scanin
  wire :hpriv_exc_b_lat_scanout
  wire :hpriv_exc_b
  wire :priv_exc_b_in
  wire :priv_exc_b_lat_scanin
  wire :priv_exc_b_lat_scanout
  wire :fpdisable_exc_b_in
  wire :fpdisable_exc_b_lat_scanin
  wire :fpdisable_exc_b_lat_scanout
  wire :fpdisable_exc_b
  wire :e_cecc_b_in
  wire :e_uecc_b_in
  wire :ecc_b_lat_scanin
  wire :ecc_b_lat_scanout
  wire :e_cecc_b
  wire :e_uecc_b
  wire :misalign_b_in
  wire :misalign_b_lat_scanin
  wire :misalign_b_lat_scanout
  wire :misalign_b
  wire :e_oor_va_b_lat_scanin
  wire :e_oor_va_b_lat_scanout
  wire :pe_oor_va_b
  wire :e_oor_va_b
  wire :pstate_am_b
  wire :e_tcc_b_in
  wire :e_tcc_b_lat_scanin
  wire :e_tcc_b_lat_scanout
  wire :e_tcc_b
  wire :e_tof_b_in
  wire :e_tof_b_lat_scanin
  wire :e_tof_b_lat_scanout
  wire :e_tof_b
  wire :e_fill_b_in
  wire :e_fill_b_lat_scanin
  wire :e_fill_b_lat_scanout
  wire :e_fill_b
  wire :br_exc_b
  wire :pdec_exc_b
  wire :br_oor_va_b
  wire :br_ra_oor_va_b
  wire :perf_trap_b, width: 4
  wire :ibp_b
  wire :iaw_b
  wire :tct_b
  wire :target_oor_b
  wire :disrupting_flush_pending_tid_dec_b
  wire :br_taken_b_in
  wire :br_taken_b_lat_scanin
  wire :br_taken_b_lat_scanout
  wire :pre_br_taken_b
  wire :br_taken_b
  wire :annul_ds_m_lat_scanin
  wire :annul_ds_m_lat_scanout
  wire :pre_annul_ds_b
  wire :annul_ds_b
  wire :ds_b_lat_scanin
  wire :ds_b_lat_scanout
  wire :pre_ds_b
  wire :ds_b
  wire :perf_trap_m, width: 4
  wire :pil_mask_15, width: 4
  wire :perf_trap_b_lat_scanin
  wire :perf_trap_b_lat_scanout
  wire :pil_mask_15_lat_scanin
  wire :pil_mask_15_lat_scanout
  wire :ibe_m
  wire :ibp_b_in
  wire :ibp_b_lat_scanin
  wire :ibp_b_lat_scanout
  wire :itlb_va_pa_enabled
  wire :immu_enable, width: 4
  wire :iaw_exc_m_in
  wire :iaw_exc_m_lat_scanin
  wire :iaw_exc_m_lat_scanout
  wire :iaw_exc_m
  wire :iaw_b_in
  wire :iaw_b_lat_scanin
  wire :iaw_b_lat_scanout
  wire :pstate_tct_m
  wire :pstate_tct_b_lat_scanin
  wire :pstate_tct_b_lat_scanout
  wire :pstate_tct_b
  wire :tct_b_in_b
  wire :tct_b_in
  wire :tct_b_lat_scanin
  wire :tct_b_lat_scanout
  wire :ptct_b
  wire :cti_b_in
  wire :cti_b_lat_scanin
  wire :cti_b_lat_scanout
  wire :cti_b
  wire :disrupting_flush_b
  wire :pmu_debug_exc_b
  wire :twocycle_inst_w_lat_scanin
  wire :twocycle_inst_w_lat_scanout
  wire :ptwocycle_inst_w
  wire :twocycle_inst_w
  wire :d_flush_w_lat_scanin
  wire :d_flush_w_lat_scanout
  wire :d_flush_w
  wire :dec_inst_valid_b, width: 4
  wire :tid_dec_w_in, width: 4
  wire :tid_dec_w_lat_scanin
  wire :tid_dec_w_lat_scanout
  wire :pstate_am_b_in
  wire :pstate_am_b_lat_scanin
  wire :pstate_am_b_lat_scanout
  wire :pstate_am_w_lat_scanin
  wire :pstate_am_w_lat_scanout
  wire :pstate_am_w
  wire :dec_two_tid_b, width: 4
  wire :two_tid_dec_w_in, width: 4
  wire :two_tid_dec_w_lat_scanin
  wire :two_tid_dec_w_lat_scanout
  wire :two_tid_dec_w, width: 4
  wire :inst_valid_w_lat_scanin
  wire :inst_valid_w_lat_scanout
  wire :pre_inst_valid_w
  wire :inst_valid_w
  wire :illegal_inst_w_in
  wire :kill_exc_gt_6_lt_7_b_
  wire :illegal_inst_w_lat_scanin
  wire :illegal_inst_w_lat_scanout
  wire :illegal_inst_w
  wire :itlb_miss_w_in
  wire :m103663_exc_b
  wire :kill_exc_lt_6_b_
  wire :itlb_miss_w_lat_scanin
  wire :itlb_miss_w_lat_scanout
  wire :itlb_miss_w
  wire :ra_itlb_miss_w_in
  wire :ra_itlb_miss_w_lat_scanin
  wire :ra_itlb_miss_w_lat_scanout
  wire :ra_itlb_miss_w
  wire :itlb_priv_exc_w_in
  wire :itlb_priv_exc_w_lat_scanin
  wire :itlb_priv_exc_w_lat_scanout
  wire :itlb_priv_exc_w
  wire :itlb_nfo_exc_w_in
  wire :itlb_nfo_exc_w_lat_scanin
  wire :itlb_nfo_exc_w_lat_scanout
  wire :itlb_nfo_exc_w
  wire :i_l2_unde_w_in
  wire :i_l2_err_w_lat_scanin
  wire :i_l2_err_w_lat_scanout
  wire :i_l2_unde_w
  wire :i_oor_va_w_in
  wire :target_oor_va_b
  wire :kill_exc_iar_irr_b_
  wire :i_oor_va_w_lat_scanin
  wire :i_oor_va_w_lat_scanout
  wire :i_oor_va_w
  wire :i_ra_oor_va_w_in
  wire :target_ra_oor_va_b
  wire :i_ra_oor_va_w_lat_scanin
  wire :i_ra_oor_va_w_lat_scanout
  wire :i_ra_oor_va_w
  wire :itlb_err_w_in
  wire :itlb_err_w_lat_scanin
  wire :itlb_err_w_lat_scanout
  wire :itlb_err_w
  wire :ic_err_w_in
  wire :icp_req_in
  wire :ic_err_w_lat_scanin
  wire :ic_err_w_lat_scanout
  wire :icp_req
  wire :done_inst_w_in
  wire :kill_exc_b_
  wire :done_inst_w_lat_scanin
  wire :done_inst_w_lat_scanout
  wire :done_inst_w
  wire :retry_inst_w_in
  wire :retry_inst_w_lat_scanin
  wire :retry_inst_w_lat_scanout
  wire :retry_inst_w
  wire :sir_w_in
  wire :dsc_req_in
  wire :sir_w_lat_scanin
  wire :sir_w_lat_scanout
  wire :sir_w
  wire :hpriv_exc_w_in
  wire :hpriv_exc_w_lat_scanin
  wire :hpriv_exc_w_lat_scanout
  wire :hpriv_exc_w
  wire :priv_exc_w_in
  wire :kill_exc_ge_7_lt_11_b_
  wire :priv_exc_w_lat_scanin
  wire :priv_exc_w_lat_scanout
  wire :priv_exc_w
  wire :fpdisable_exc_w_in
  wire :fpdisable_exc_w_lat_scanin
  wire :fpdisable_exc_w_lat_scanout
  wire :fpdisable_exc_w
  wire :tcc_w_in
  wire :tcc_w_lat_scanin
  wire :tcc_w_lat_scanout
  wire :tcc_w
  wire :tof_w_in
  wire :tof_w_lat_scanin
  wire :tof_w_lat_scanout
  wire :tof_w
  wire :kill_e_f_ecc_b
  wire :e_ecc_b
  wire :e_f_ecc_w_in
  wire :f_ecc_b
  wire :e_ecc_w_lat_scanin
  wire :e_ecc_w_lat_scanout
  wire :e_f_ecc_w
  wire :kill_irf_ecc_w_lat_scanin
  wire :kill_irf_ecc_w_lat_scanout
  wire :kill_e_f_ecc_w
  wire :e_misalign_b
  wire :fnn_b
  wire :fno_b
  wire :e_misalign_w_in
  wire :e_misalign_w_lat_scanin
  wire :e_misalign_w_lat_scanout
  wire :e_misalign_w
  wire :immu_enable_lat_scanin
  wire :immu_enable_lat_scanout
  wire :br_real_b
  wire :br_bypass_b
  wire :ld_oor_va_b
  wire :br_oor_va_w_in
  wire :br_ld_oor_va_w_in
  wire :br_ld_oor_va_w_lat_scanin
  wire :br_ld_oor_va_w_lat_scanout
  wire :br_ld_oor_va_w
  wire :ld_ra_oor_va_b
  wire :br_ra_oor_va_w_in
  wire :br_ld_ra_oor_va_w_in
  wire :br_ld_ra_oor_va_w_lat_scanin
  wire :br_ld_ra_oor_va_w_lat_scanout
  wire :br_ld_ra_oor_va_w
  wire :pc_oor_va_b_lat_scanin
  wire :pc_oor_va_b_lat_scanout
  wire :pc_oor_va_m
  wire :pc_oor_va_b
  wire :snn_b
  wire :sno_b
  wire :snn_w_in
  wire :sno_w_in
  wire :fnn_w_in
  wire :fno_w_in
  wire :snn_w_lat_scanin
  wire :snn_w_lat_scanout
  wire :snn_w
  wire :sno_w_lat_scanin
  wire :sno_w_lat_scanout
  wire :sno_w
  wire :fnn_w_lat_scanin
  wire :fnn_w_lat_scanout
  wire :fnn_w
  wire :fno_w_lat_scanin
  wire :fno_w_lat_scanout
  wire :fno_w
  wire :clw_b
  wire :clw_w_in
  wire :clw_w_lat_scanin
  wire :clw_w_lat_scanout
  wire :clw_w
  wire :lsu_inst_w_lat_scanin
  wire :lsu_inst_w_lat_scanout
  wire :lsu_inst_w
  wire :cti_w_lat_scanin
  wire :cti_w_lat_scanout
  wire :cti_w
  wire :wstate3_b, width: 3
  wire :wstate3_w, width: 3
  wire :wstate3_w_lat_scanin
  wire :wstate3_w_lat_scanout
  wire :wstate2_b, width: 3
  wire :wstate2_w, width: 3
  wire :wstate2_w_lat_scanin
  wire :wstate2_w_lat_scanout
  wire :wstate1_b, width: 3
  wire :wstate1_w, width: 3
  wire :wstate1_w_lat_scanin
  wire :wstate1_w_lat_scanout
  wire :wstate0_b, width: 3
  wire :wstate0_w, width: 3
  wire :wstate0_w_lat_scanin
  wire :wstate0_w_lat_scanout
  wire :in_user_b
  wire :trap_number_b, width: 8
  wire :trap_number_w_lat_scanin
  wire :trap_number_w_lat_scanout
  wire :trap_number_w, width: 8
  wire :trap_number_3_in, width: 8
  wire :trap_number_3, width: 8
  wire :trap_number_3_lat_scanin
  wire :trap_number_3_lat_scanout
  wire :trap_number_2_in, width: 8
  wire :trap_number_2, width: 8
  wire :trap_number_2_lat_scanin
  wire :trap_number_2_lat_scanout
  wire :trap_number_1_in, width: 8
  wire :trap_number_1, width: 8
  wire :trap_number_1_lat_scanin
  wire :trap_number_1_lat_scanout
  wire :trap_number_0_in, width: 8
  wire :trap_number_0, width: 8
  wire :trap_number_0_lat_scanin
  wire :trap_number_0_lat_scanout
  wire :lddf_align_b
  wire :lddf_align_w_in
  wire :lddf_align_w_lat_scanin
  wire :lddf_align_w_lat_scanout
  wire :lddf_align_w
  wire :stdf_align_b
  wire :stdf_align_w_in
  wire :stdf_align_w_lat_scanin
  wire :stdf_align_w_lat_scanout
  wire :stdf_align_w
  wire :daccess_prot_b
  wire :dtlb_error_b
  wire :daccess_prot_w_in
  wire :daccess_prot_w_lat_scanin
  wire :daccess_prot_w_lat_scanout
  wire :daccess_prot_w
  wire :priv_action_b
  wire :priv_action_w_in
  wire :priv_action_w_lat_scanin
  wire :priv_action_w_lat_scanout
  wire :priv_action_w
  wire :va_watchpoint_b
  wire :va_watchpoint_w_in
  wire :va_watchpoint_w_lat_scanin
  wire :va_watchpoint_w_lat_scanout
  wire :va_watchpoint_w
  wire :pa_watchpoint_b
  wire :pa_watchpoint_w_in
  wire :pa_watchpoint_w_lat_scanin
  wire :pa_watchpoint_w_lat_scanout
  wire :pa_watchpoint_w
  wire :align_b
  wire :align_w_in
  wire :align_w_lat_scanin
  wire :align_w_lat_scanout
  wire :align_w
  wire :dtlb_miss_b
  wire :perfmon_trap_b
  wire :dtlb_miss_w_in
  wire :dtlb_w_lat_scanin
  wire :dtlb_w_lat_scanout
  wire :dtlb_miss_w
  wire :ra_dtlb_miss_b
  wire :ra_dtlb_miss_w_in
  wire :ra_dtlb_w_lat_scanin
  wire :ra_dtlb_w_lat_scanout
  wire :ra_dtlb_miss_w
  wire :l_real_w_lat_scanin
  wire :l_real_w_lat_scanout
  wire :l_real_w
  wire :dae_invalid_asi_b
  wire :dae_invalid_asi_w_in
  wire :dae_invalid_asi_w_lat_scanin
  wire :dae_invalid_asi_w_lat_scanout
  wire :dae_invalid_asi_w
  wire :dae_nc_page_b
  wire :dae_nc_page_w_in
  wire :dae_nc_page_w_lat_scanin
  wire :dae_nc_page_w_lat_scanout
  wire :dae_nc_page_w
  wire :dae_nfo_page_b
  wire :dae_nfo_page_w_in
  wire :dae_nfo_page_w_lat_scanin
  wire :dae_nfo_page_w_lat_scanout
  wire :dae_nfo_page_w
  wire :dae_priv_viol_b
  wire :dae_priv_viol_w_in
  wire :dae_priv_viol_w_lat_scanin
  wire :dae_priv_viol_w_lat_scanout
  wire :dae_priv_viol_w
  wire :dae_so_page_b
  wire :dae_so_page_w_in
  wire :dae_so_page_w_lat_scanin
  wire :dae_so_page_w_lat_scanout
  wire :dae_so_page_w
  wire :dtlb_error_w_in
  wire :dtlb_error_w_lat_scanin
  wire :dtlb_error_w_lat_scanout
  wire :dtlb_error_w
  wire :pil_mask_15_b
  wire :precise_perf_trap_b
  wire :tlz_exc_dec_b
  wire :por_req_in
  wire :xir_req_in
  wire :ftt_req_in
  wire :debug_exc_b
  wire :precise_perf_trap_w_in
  wire :precise_perf_trap_w_lat_scanin
  wire :precise_perf_trap_w_lat_scanout
  wire :precise_perf_trap_w
  wire :perf_trap_w_in
  wire :perf_trap_w_lat_scanin
  wire :perf_trap_w_lat_scanout
  wire :perf_trap_w
  wire :ibp_w_in
  wire :ibp_w_lat_scanin
  wire :ibp_w_lat_scanout
  wire :ibp_w
  wire :iaw_w_in
  wire :kill_exc_iaw_b_
  wire :iaw_w_lat_scanin
  wire :iaw_w_lat_scanout
  wire :iaw_w
  wire :tct_w_in
  wire :tct_w_lat_scanin
  wire :tct_w_lat_scanout
  wire :tct_w
  wire :l_spec_enable_lat_scanin
  wire :l_spec_enable_lat_scanout
  wire :l_spec_enable, width: 4
  wire :spec_enable
  wire :f_predict_b
  wire :f_predict_w_in
  wire :f_predict_w_lat_scanin
  wire :f_predict_w_lat_scanout
  wire :f_predict_w
  wire :pdist_beat2_fx2_in
  wire :pdist_beat2_fx2_lat_scanin
  wire :pdist_beat2_fx2_lat_scanout
  wire :pdist_beat2_fx2
  wire :f_cecc_w_lat_scanin
  wire :f_cecc_w_lat_scanout
  wire :f_uecc_w_lat_scanin
  wire :f_uecc_w_lat_scanout
  wire :pdist_ecc_b
  wire :pdist_ecc_w_in, width: 4
  wire :pdist_ecc_w_lat_scanin
  wire :pdist_ecc_w_lat_scanout
  wire :m_asi_ecc_b, width: 4
  wire :asi_ecc_b, width: 4
  wire :asi_ecc_w_lat_scanin
  wire :asi_ecc_w_lat_scanout
  wire :asi_ecc_w, width: 4
  wire :ime_b, width: 4
  wire :ime_w_lat_scanin
  wire :ime_w_lat_scanout
  wire :ime_w, width: 4
  wire :dme_b, width: 4
  wire :dme_w_lat_scanin
  wire :dme_w_lat_scanout
  wire :dme_w, width: 4
  wire :m_dae_req_m, width: 4
  wire :m_dae_req_b_lat_scanin
  wire :m_dae_req_b_lat_scanout
  wire :pm_dae_req_b, width: 4
  wire :m_dae_req_b, width: 4
  wire :m_dae_req_w_lat_scanin
  wire :m_dae_req_w_lat_scanout
  wire :br_taken_not_annul_ds_w_in
  wire :br_taken_not_annul_ds_w_lat_scanin
  wire :br_taken_not_annul_ds_w_lat_scanout
  wire :br_taken_not_annul_ds_w
  wire :hold_nns_exc_w, width: 4
  wire :clear_nns_exc_w, width: 4
  wire :flush_not_tablewalk, width: 4
  wire :flush_ifu, width: 4
  wire :iht_request, width: 4
  wire :dht_request, width: 4
  wire :hwtw_exception, width: 4
  wire :nns_exc_in, width: 4
  wire :nns_exc, width: 4
  wire :nns_exc_lat_scanin
  wire :nns_exc_lat_scanout
  wire :ssmode
  wire :domode
  wire :sync_inst_b
  wire :nns_to_pc_b, width: 4
  wire :tid_dec_valid_b, width: 4
  wire :nns_to_npc_b, width: 4
  wire :bsee_req_in, width: 4
  wire :multicycle_nns_to_npc_b, width: 4
  wire :bsee_req_w_in
  wire :block_store_w, width: 4
  wire :nns_exc_w_lat_scanin
  wire :nns_exc_w_lat_scanout
  wire :pnns_to_pc_w, width: 4
  wire :pnns_to_npc_w, width: 4
  wire :nns_to_pc_w, width: 4
  wire :nns_to_npc_w, width: 4
  wire :same_thread_b_m
  wire :pbsee_pending_in, width: 4
  wire :bsee_pending, width: 4
  wire :itlb_exc_b
  wire :dtlb_exc_b
  wire :dec_exc_b
  wire :exu_exc_b
  wire :lsu_exc_b
  wire :fgu_exc_b
  wire :exc_w_lat_scanin
  wire :exc_w_lat_scanout
  wire :dec_exc_w
  wire :exu_exc_w
  wire :lsu_exc_w
  wire :fgu_exc_w
  wire :bsee_req_w
  wire :trap_flush_lat_scanin
  wire :trap_flush_lat_scanout
  wire :ptrap_flush, width: 4
  wire :preflush_exu_m
  wire :preflush_lsu_m
  wire :preflush_fgu_m
  wire :preflush_b_lat_scanin
  wire :preflush_b_lat_scanout
  wire :preflush_lsu_b
  wire :preflush_fgu_b
  wire :flush_lsu_b
  wire :flush_fgu_b
  wire :sync_flush_ifu, width: 4
  wire :flush_not_disrupting, width: 4
  wire :bsee_req, width: 4
  wire :clear_disrupting_flush_pending_w, width: 4
  wire :core_running, width: 4
  wire :clear_disrupting_flush_pending, width: 4
  wire :tlz_exc_b
  wire :l_tid_dec_g, width: 4
  wire :fpx_tid_dec_fb, width: 4
  wire :fpd_tid_dec_fb, width: 4
  wire :dcerr_tid_dec_g, width: 4
  wire :l_l2_ecc_g, width: 4
  wire :l_sbdl_ecc_g, width: 4
  wire :priv_action_g, width: 4
  wire :precise_perf_trap_g, width: 4
  wire :fpx_ieee_exc_fb, width: 4
  wire :fpd_ieee_exc_fb, width: 4
  wire :fpx_unfin_exc_fb, width: 4
  wire :fpd_unfin_exc_fb, width: 4
  wire :idiv0_exc_fb, width: 4
  wire :flush_gfb_in, width: 4
  wire :flush_gfb_lat_scanin
  wire :flush_gfb_lat_scanout
  wire :l_l2_ecc_w_lat_scanin
  wire :l_l2_ecc_w_lat_scanout
  wire :l_l2_ecc_w, width: 4
  wire :l_sbdl_ecc_w_lat_scanin
  wire :l_sbdl_ecc_w_lat_scanout
  wire :l_sbdl_ecc_w, width: 4
  wire :priv_action_g_w_lat_scanin
  wire :priv_action_g_w_lat_scanout
  wire :priv_action_g_w, width: 4
  wire :precise_perf_trap_g_w_lat_scanin
  wire :precise_perf_trap_g_w_lat_scanout
  wire :precise_perf_trap_g_w, width: 4
  wire :ieee_exc_fb, width: 4
  wire :ieee_exc_fw_lat_scanin
  wire :ieee_exc_fw_lat_scanout
  wire :ieee_exc_fw, width: 4
  wire :unfin_fb, width: 4
  wire :unfin_fw_lat_scanin
  wire :unfin_fw_lat_scanout
  wire :unfin_fw, width: 4
  wire :idiv0_exc_fw_lat_scanin
  wire :idiv0_exc_fw_lat_scanout
  wire :idiv0_exc_fw, width: 4
  wire :xir_flush_in, width: 4
  wire :pre_xir_flush, width: 4
  wire :xir_flush_lat_scanin
  wire :xir_flush_lat_scanout
  wire :xir_flush_m, width: 4
  wire :xir_flush_b_in
  wire :xir_flush_b_lat_scanin
  wire :xir_flush_b_lat_scanout
  wire :xir_flush_b
  wire :pre_desr_f_lat_scanin
  wire :pre_desr_f_lat_scanout
  wire :pre_desr_f, width: 4
  wire :desr_f_in, width: 4
  wire :desr_f, width: 4
  wire :desr_f_lat_scanin
  wire :desr_f_lat_scanout
  wire :desr_s_lat_scanin
  wire :desr_s_lat_scanout
  wire :desr_s, width: 4
  wire :eer_err_m, width: 4
  wire :eer_err_b_in
  wire :eer_err_b_lat_scanin
  wire :eer_err_b_lat_scanout
  wire :eer_err_b
  wire :ade_err_m, width: 4
  wire :ade_err_b_in
  wire :ade_err_b_lat_scanin
  wire :ade_err_b_lat_scanout
  wire :ade_err_b
  wire :l_sbpp_in, width: 4
  wire :pre_l_sbpp, width: 4
  wire :l_sbpp_lat_scanin
  wire :l_sbpp_lat_scanout
  wire :l_sbpp_m, width: 4
  wire :l_sbpp_b_in
  wire :l_sbpp_b_lat_scanin
  wire :l_sbpp_b_lat_scanout
  wire :l_sbpp_b
  wire :ma_flush_in, width: 4
  wire :pre_ma_flush, width: 4
  wire :ma_flush_lat_scanin
  wire :ma_flush_lat_scanout
  wire :ma_flush_m, width: 4
  wire :ma_flush_b_in
  wire :ma_flush_b_lat_scanin
  wire :ma_flush_b_lat_scanout
  wire :ma_flush_b
  wire :cwq_flush_in, width: 4
  wire :pre_cwq_flush, width: 4
  wire :cwq_flush_lat_scanin
  wire :cwq_flush_lat_scanout
  wire :cwq_flush_m, width: 4
  wire :cwq_flush_b_in
  wire :cwq_flush_b_lat_scanin
  wire :cwq_flush_b_lat_scanout
  wire :cwq_flush_b
  wire :tsa_tca_ecc_error
  wire :check_mqr_dqr_, width: 4
  wire :check_mqr_dqr, width: 4
  wire :check_rqr_, width: 4
  wire :check_rqr, width: 4
  wire :pmqr_exc_in, width: 4
  wire :pmqr_exc, width: 4
  wire :pmqr_exc_lat_wmr_scanin
  wire :pmqr_exc_lat_wmr_scanout
  wire :mqr_exc_m, width: 4
  wire :mqr_exc_b_in
  wire :mqr_exc_b_lat_scanin
  wire :mqr_exc_b_lat_scanout
  wire :mqr_exc_b
  wire :pdqr_exc_in, width: 4
  wire :pdqr_exc, width: 4
  wire :pdqr_exc_lat_wmr_scanin
  wire :pdqr_exc_lat_wmr_scanout
  wire :dqr_exc_m, width: 4
  wire :dqr_exc_b_in
  wire :dqr_exc_b_lat_scanin
  wire :dqr_exc_b_lat_scanout
  wire :dqr_exc_b
  wire :prqr_exc_in, width: 4
  wire :prqr_exc, width: 4
  wire :prqr_exc_lat_wmr_scanin
  wire :prqr_exc_lat_wmr_scanout
  wire :rqr_exc_m, width: 4
  wire :rqr_exc_b_in
  wire :rqr_exc_b_lat_scanin
  wire :rqr_exc_b_lat_scanout
  wire :rqr_exc_b
  wire :ivt_lat_scanin
  wire :ivt_lat_scanout
  wire :ivt_last, width: 4
  wire :ivt_flush_in, width: 4
  wire :pre_ivt_flush, width: 4
  wire :ivt_flush_lat_wmr_scanin
  wire :ivt_flush_lat_wmr_scanout
  wire :ivt_flush_m, width: 4
  wire :ivt_flush_b_in
  wire :ivt_flush_b_lat_scanin
  wire :ivt_flush_b_lat_scanout
  wire :ivt_flush_b
  wire :iln_exc_m, width: 4
  wire :iln_exc_b_in
  wire :iln_exc_b_lat_scanin
  wire :iln_exc_b_lat_scanout
  wire :iln_exc_b
  wire :tlz_exc_m, width: 4
  wire :tlz_exc_b_in
  wire :tlz_exc_b_lat_scanin
  wire :tlz_exc_b_lat_scanout
  wire :hst_exc_m, width: 4
  wire :hst_exc_b_in
  wire :hst_exc_b_lat_scanin
  wire :hst_exc_b_lat_scanout
  wire :hst_exc_b
  wire :no_hold_disrupting_flush_in, width: 4
  wire :idl_exc_in, width: 4
  wire :disrupting_ssc_exc, width: 4
  wire :no_hold_disrupting_flush_lat_scanin
  wire :no_hold_disrupting_flush_lat_scanout
  wire :no_hold_disrupting_flush, width: 4
  wire :disrupting_flush_pending, width: 4
  wire :disrupting_flush_pending_tid_dec_m
  wire :disrupting_flush_pending_tid_dec_b_lat_scanin
  wire :disrupting_flush_pending_tid_dec_b_lat_scanout
  wire :kill_pmu_debug_exc_b_
  wire :pmu_debug_exc_ge_7_lt_11_b
  wire :clear_disrupting_flush_pending_w_in, width: 4
  wire :cdfpw_lat_scanin
  wire :cdfpw_lat_scanout
  wire :disrupting_flush_w_in
  wire :refetch_b
  wire :disrupting_flush_w_lat_scanin
  wire :disrupting_flush_w_lat_scanout
  wire :disrupting_flush_w
  wire :block_store_w_lat_scanin
  wire :block_store_w_lat_scanout
  wire :bsee_pending_in, width: 4
  wire :bsee_pending_lat_scanin
  wire :bsee_pending_lat_scanout
  wire :bsee_req_lat_scanin
  wire :bsee_req_lat_scanout
  wire :bsee_req_w_lat_scanin
  wire :bsee_req_w_lat_scanout
  wire :bsee_flush_b_in
  wire :bsee_flush_b_lat_scanin
  wire :bsee_flush_b_lat_scanout
  wire :core_running_lat_scanin
  wire :core_running_lat_scanout
  wire :core_running_last_lat_scanin
  wire :core_running_last_lat_scanout
  wire :core_running_last, width: 4
  wire :core_running_status_lat_scanin
  wire :core_running_status_lat_scanout
  wire :core_running_status, width: 4
  wire :idl_exc_new, width: 4
  wire :idl_exc, width: 4
  wire :idl_exc_lat_scanin
  wire :idl_exc_lat_scanout
  wire :idl_exc_b
  wire :idl_req_in
  wire :rqr_req_in
  wire :ade_req_in
  wire :eer_req_in
  wire :iln_req_in
  wire :dqr_req_in
  wire :mqr_req_in
  wire :cwq_req_in
  wire :ma_req_in
  wire :ivt_req_in
  wire :tlz_req_in
  wire :hst_req_in
  wire :idl_req_lat_scanin
  wire :idl_req_lat_scanout
  wire :idl_req
  wire :res_exc, width: 4
  wire :ever_been_running, width: 4
  wire :ssmode_lat_scanin
  wire :ssmode_lat_scanout
  wire :domode_lat_scanin
  wire :domode_lat_scanout
  wire :ssreq_lat_scanin
  wire :ssreq_lat_scanout
  wire :ssreq
  wire :ssr_exc_forces_por, width: 4
  wire :ssr_exc_b, width: 4
  wire :por_exc, width: 4
  wire :ssc_req, width: 4
  wire :ssr_req_in, width: 4
  wire :ssr_req_lat_scanin
  wire :ssr_req_lat_scanout
  wire :ever_been_running_in, width: 4
  wire :ever_been_running_lat_scanin
  wire :ever_been_running_lat_scanout
  wire :por_req_vec_in, width: 4
  wire :por_req_lat_scanin
  wire :por_req_lat_scanout
  wire :xir_request_in, width: 4
  wire :xir_req_lat_scanin
  wire :xir_req_lat_scanout
  wire :xir_request, width: 4
  wire :ftt_request_in, width: 4
  wire :ftt_req_lat_scanin
  wire :ftt_req_lat_scanout
  wire :ftt_request, width: 4
  wire :ade_req_lat_scanin
  wire :ade_req_lat_scanout
  wire :ade_req
  wire :eer_req_lat_scanin
  wire :eer_req_lat_scanout
  wire :eer_req
  wire :ivt_req_lat_scanin
  wire :ivt_req_lat_scanout
  wire :ivt_req
  wire :ma_req_lat_scanin
  wire :ma_req_lat_scanout
  wire :ma_req
  wire :cwq_req_lat_scanin
  wire :cwq_req_lat_scanout
  wire :cwq_req
  wire :mqr_req_lat_scanin
  wire :mqr_req_lat_scanout
  wire :mqr_req
  wire :dqr_req_lat_scanin
  wire :dqr_req_lat_scanout
  wire :dqr_req
  wire :rqr_req_lat_scanin
  wire :rqr_req_lat_scanout
  wire :rqr_req
  wire :iln_req_lat_scanin
  wire :iln_req_lat_scanout
  wire :iln_req
  wire :hst_req_lat_scanin
  wire :hst_req_lat_scanout
  wire :hst_req
  wire :tlz_request_in, width: 4
  wire :tlz_req_lat_scanin
  wire :tlz_req_lat_scanout
  wire :tlz_request, width: 4
  wire :ssc_req_in, width: 4
  wire :ssc_req_lat_scanin
  wire :ssc_req_lat_scanout
  wire :disrupting_ssc_exc_in, width: 4
  wire :idl_request, width: 4
  wire :disrupting_ssc_req, width: 4
  wire :disrupting_ssc_exc_lat_scanin
  wire :disrupting_ssc_exc_lat_scanout
  wire :hw_tw_enabled_lat_scanin
  wire :hw_tw_enabled_lat_scanout
  wire :hw_tw_enabled, width: 4
  wire :hw_tw_disabled, width: 4
  wire :itm_request, width: 4
  wire :load_i_tag_access_in
  wire :load_i_tag_access_lat_scanin
  wire :load_i_tag_access_lat_scanout
  wire :load_i_tag_access_pre
  wire :load_i_tag_access, width: 4
  wire :ipe_request, width: 4
  wire :dtm_request, width: 4
  wire :load_d_tag_access_in
  wire :load_d_tag_access_lat_scanin
  wire :load_d_tag_access_lat_scanout
  wire :load_d_tag_access
  wire :vaw_request, width: 4
  wire :iaw_request, width: 4
  wire :paw_request, width: 4
  wire :irt_request, width: 4
  wire :i_real_w, width: 4
  wire :load_i_tag_access_r, width: 4
  wire :drt_request, width: 4
  wire :pre_lsr_request, width: 4
  wire :ibp_request, width: 4
  wire :tct_request, width: 4
  wire :refetch_w
  wire :m103663_in, width: 4
  wire :m103663, width: 4
  wire :m103663_lat_scanin
  wire :m103663_lat_scanout
  wire :refetch_w_in
  wire :refetch_w_lat_scanin
  wire :refetch_w_lat_scanout
  wire :cwp3_in, width: 3
  wire :cwp3, width: 3
  wire :cwp2_in, width: 3
  wire :cwp2, width: 3
  wire :cwp1_in, width: 3
  wire :cwp1, width: 3
  wire :cwp0_in, width: 3
  wire :cwp0, width: 3
  wire :cwp_lat_wmr_scanin
  wire :cwp_lat_wmr_scanout
  wire :pc_valid, width: 4
  wire :pc_sel_npc_plus_4, width: 4
  wire :npc_valid, width: 4
  wire :prevent_valid
  wire :inst_b, width: 4
  wire :pc_valid_in, width: 4
  wire :pc_valid_lat_scanin
  wire :pc_valid_lat_scanout
  wire :npc_valid_in, width: 4
  wire :npc_valid_lat_scanin
  wire :npc_valid_lat_scanout
  wire :npc_is_valid
  wire :pc_is_npc_in, width: 4
  wire :pc_is_npc, width: 4
  wire :pc_is_npc_lat_scanin
  wire :pc_is_npc_lat_scanout
  wire :pre_npc_d, width: 3
  wire :sel_inst_cnt_m_1
  wire :npc_plus_0, width: 3
  wire :npc_plus_1, width: 3
  wire :npc_plus_2, width: 3
  wire :npc_plus_3, width: 3
  wire :debug_event_lat_scanin
  wire :debug_event_lat_scanout
  wire :debug_event, width: 4
  wire :softstop_req_in
  wire :hardstop_req_in
  wire :pulse_req_in
  wire :softstop_req_lat_scanin
  wire :softstop_req_lat_scanout
  wire :softstop_req
  wire :hardstop_req_lat_scanin
  wire :hardstop_req_lat_scanout
  wire :hardstop_req
  wire :pulse_req_lat_scanin
  wire :pulse_req_lat_scanout
  wire :pulse_req
  wire :instr_cmt_grp_in, width: 2
  wire :instr_cmt_grp_lat_scanin
  wire :instr_cmt_grp_lat_scanout
  wire :instr_cmt_grp, width: 2
  wire :m114419_nor3_0, width: 4
  wire :m114419_nor3_1, width: 4
  wire :m114419_nor3_2, width: 4
  wire :m114419_nand3_0, width: 4
  wire :m114419_inv_0, width: 4
  wire :unhalt, width: 4
  wire :halted_in, width: 4
  wire :halted, width: 4
  wire :spares_scanin
  wire :spares_scanout
  wire :unused, width: 16
  wire :vss
  wire :vdd
  wire :beat_two_b_lat_din, width: 2
  wire :beat_two_b_lat_dout, width: 2
  wire :clkgen_l1en
  wire :hpstate_hpriv_lat_dout, width: 4
  wire :hpriv_bar_or_ie_lat_dout, width: 4
  wire :hpriv_bar_and_ie_lat_dout, width: 4
  wire :tid_dec_d_lat_dout, width: 2
  wire :itlb_bypass_lat_dout, width: 4
  wire :tid_b_lat_dout, width: 2
  wire :fast_tid_dec_b_lat_dout, width: 4
  wire :tl_eq_0_lat_dout, width: 4
  wire :ecc_b_lat_din, width: 2
  wire :ecc_b_lat_dout, width: 2
  wire :perf_trap_b_lat_dout, width: 4
  wire :pil_mask_15_lat_dout, width: 4
  wire :tid_dec_w_lat_dout, width: 4
  wire :two_tid_dec_w_lat_dout, width: 4
  wire :immu_enable_lat_dout, width: 4
  wire :pc_oor_va_b_lat_din, width: 2
  wire :pc_oor_va_b_lat_dout, width: 2
  wire :wstate3_w_lat_dout, width: 3
  wire :wstate2_w_lat_dout, width: 3
  wire :wstate1_w_lat_dout, width: 3
  wire :wstate0_w_lat_dout, width: 3
  wire :trap_number_w_lat_dout, width: 8
  wire :trap_number_3_lat_dout, width: 8
  wire :trap_number_2_lat_dout, width: 8
  wire :trap_number_1_lat_dout, width: 8
  wire :trap_number_0_lat_dout, width: 8
  wire :l_spec_enable_lat_dout, width: 4
  wire :pdist_ecc_w_lat_dout, width: 4
  wire :asi_ecc_w_lat_dout, width: 4
  wire :ime_w_lat_dout, width: 4
  wire :dme_w_lat_dout, width: 4
  wire :m_dae_req_b_lat_dout, width: 4
  wire :m_dae_req_w_lat_dout, width: 4
  wire :nns_exc_lat_dout, width: 4
  wire :nns_exc_w_lat_din, width: 12
  wire :nns_exc_w_lat_dout, width: 12
  wire :exc_w_lat_din, width: 4
  wire :exc_w_lat_dout, width: 4
  wire :trap_flush_lat_dout, width: 4
  wire :preflush_b_lat_din, width: 3
  wire :preflush_b_lat_dout, width: 3
  wire :flush_gfb_lat_dout, width: 4
  wire :l_l2_ecc_w_lat_dout, width: 4
  wire :l_sbdl_ecc_w_lat_dout, width: 4
  wire :priv_action_g_w_lat_dout, width: 4
  wire :precise_perf_trap_g_w_lat_dout, width: 4
  wire :ieee_exc_fw_lat_dout, width: 4
  wire :unfin_fw_lat_dout, width: 4
  wire :idiv0_exc_fw_lat_dout, width: 4
  wire :xir_flush_lat_dout, width: 4
  wire :pre_desr_f_lat_dout, width: 4
  wire :desr_f_lat_dout, width: 4
  wire :desr_s_lat_dout, width: 4
  wire :l_sbpp_lat_dout, width: 4
  wire :ma_flush_lat_dout, width: 4
  wire :cwq_flush_lat_dout, width: 4
  wire :pmqr_exc_lat_dout, width: 4
  wire :pdqr_exc_lat_dout, width: 4
  wire :prqr_exc_lat_dout, width: 4
  wire :ivt_lat_dout, width: 4
  wire :ivt_flush_lat_dout, width: 4
  wire :no_hold_disrupting_flush_lat_dout, width: 4
  wire :cdfpw_lat_dout, width: 4
  wire :block_store_w_lat_dout, width: 4
  wire :bsee_pending_lat_dout, width: 4
  wire :bsee_req_lat_dout, width: 4
  wire :core_running_lat_dout, width: 4
  wire :core_running_last_lat_dout, width: 4
  wire :core_running_status_lat_dout, width: 4
  wire :idl_exc_lat_dout, width: 4
  wire :ssr_req_lat_dout, width: 4
  wire :ever_been_running_lat_dout, width: 4
  wire :por_req_lat_dout, width: 4
  wire :xir_req_lat_dout, width: 4
  wire :ftt_req_lat_dout, width: 4
  wire :tlz_req_lat_dout, width: 4
  wire :ssc_req_lat_dout, width: 4
  wire :disrupting_ssc_exc_lat_dout, width: 4
  wire :hw_tw_enabled_lat_dout, width: 4
  wire :m103663_lat_dout, width: 4
  wire :cwp_lat_din, width: 12
  wire :cwp_lat_dout, width: 12
  wire :pc_valid_lat_dout, width: 4
  wire :npc_valid_lat_dout, width: 4
  wire :pc_is_npc_lat_dout, width: 4
  wire :debug_event_lat_dout, width: 4
  wire :instr_cmt_grp_lat_dout, width: 2
  wire :spare_15_0_lat_din, width: 16
  wire :spare_15_0_lat_dout, width: 16
  wire :dec_inst_valid_b_0_0
  wire :dec_inst_valid_b_1_1
  wire :dec_inst_valid_b_2_2
  wire :dec_inst_valid_b_3_3
  wire :pre_npc_d_1_0, width: 2
  wire :unused_2_0, width: 3
  wire :unused_4_4
  wire :unused_6_6
  wire :unused_8_8
  wire :unused_15_10, width: 6
  wire :halted_0_0
  wire :halted_1_1
  wire :halted_2_2
  wire :halted_3_3

  instance :beat_two_b_lat, TluFlsCtlMsffCtlMacroWidth2
  port :beat_two_b_lat_din => [:beat_two_b_lat, :din]
  port :l1clk => [:beat_two_b_lat, :l1clk]
  port :beat_two_b_lat_scanin => [:beat_two_b_lat, :scan_in]
  port :siclk => [:beat_two_b_lat, :siclk]
  port :soclk => [:beat_two_b_lat, :soclk]
  port [:beat_two_b_lat, :dout] => :beat_two_b_lat_dout
  port [:beat_two_b_lat, :scan_out] => :beat_two_b_lat_scanout

  instance :l1en_b2w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :l1en_b2w_in => [:l1en_b2w_lat, :din]
  port :l1clk => [:l1en_b2w_lat, :l1clk]
  port :l1en_b2w_lat_scanin => [:l1en_b2w_lat, :scan_in]
  port :siclk => [:l1en_b2w_lat, :siclk]
  port :soclk => [:l1en_b2w_lat, :soclk]
  port [:l1en_b2w_lat, :dout] => :l1en_b2w
  port [:l1en_b2w_lat, :scan_out] => :l1en_b2w_lat_scanout

  instance :b2w_clken, TluFlsCtlL1clkhdrCtlMacro
  port :l2clk => [:b2w_clken, :l2clk]
  port :l1en_b2w => [:b2w_clken, :l1en]
  port :pce_ov => [:b2w_clken, :pce_ov]
  port :stop => [:b2w_clken, :stop]
  port :se => [:b2w_clken, :se]
  port [:b2w_clken, :l1clk] => :l1clk_pm1

  instance :clkgen, TluFlsCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :hpstate_hpriv_lat, TluFlsCtlMsffCtlMacroWidth4
  port :tsd_hpstate_hpriv => [:hpstate_hpriv_lat, :din]
  port :l1clk => [:hpstate_hpriv_lat, :l1clk]
  port :hpstate_hpriv_lat_scanin => [:hpstate_hpriv_lat, :scan_in]
  port :siclk => [:hpstate_hpriv_lat, :siclk]
  port :soclk => [:hpstate_hpriv_lat, :soclk]
  port [:hpstate_hpriv_lat, :dout] => :hpstate_hpriv_lat_dout
  port [:hpstate_hpriv_lat, :scan_out] => :hpstate_hpriv_lat_scanout

  instance :hpriv_bar_or_ie_lat, TluFlsCtlMsffCtlMacroWidth4
  port :hpriv_bar_or_ie_in => [:hpriv_bar_or_ie_lat, :din]
  port :l1clk => [:hpriv_bar_or_ie_lat, :l1clk]
  port :hpriv_bar_or_ie_lat_scanin => [:hpriv_bar_or_ie_lat, :scan_in]
  port :siclk => [:hpriv_bar_or_ie_lat, :siclk]
  port :soclk => [:hpriv_bar_or_ie_lat, :soclk]
  port [:hpriv_bar_or_ie_lat, :dout] => :hpriv_bar_or_ie_lat_dout
  port [:hpriv_bar_or_ie_lat, :scan_out] => :hpriv_bar_or_ie_lat_scanout

  instance :hpriv_bar_and_ie_lat, TluFlsCtlMsffCtlMacroWidth4
  port :hpriv_bar_and_ie_in => [:hpriv_bar_and_ie_lat, :din]
  port :l1clk => [:hpriv_bar_and_ie_lat, :l1clk]
  port :hpriv_bar_and_ie_lat_scanin => [:hpriv_bar_and_ie_lat, :scan_in]
  port :siclk => [:hpriv_bar_and_ie_lat, :siclk]
  port :soclk => [:hpriv_bar_and_ie_lat, :soclk]
  port [:hpriv_bar_and_ie_lat, :dout] => :hpriv_bar_and_ie_lat_dout
  port [:hpriv_bar_and_ie_lat, :scan_out] => :hpriv_bar_and_ie_lat_scanout

  instance :tid_dec_d_lat, TluFlsCtlMsffCtlMacroWidth2
  port :tid_p => [:tid_dec_d_lat, :din]
  port :l1clk => [:tid_dec_d_lat, :l1clk]
  port :tid_dec_d_lat_scanin => [:tid_dec_d_lat, :scan_in]
  port :siclk => [:tid_dec_d_lat, :siclk]
  port :soclk => [:tid_dec_d_lat, :soclk]
  port [:tid_dec_d_lat, :dout] => :tid_dec_d_lat_dout
  port [:tid_dec_d_lat, :scan_out] => :tid_dec_d_lat_scanout

  instance :itlb_bypass_lat, TluFlsCtlMsffCtlMacroWidth4
  port :tsd_itlb_bypass => [:itlb_bypass_lat, :din]
  port :l1clk => [:itlb_bypass_lat, :l1clk]
  port :itlb_bypass_lat_scanin => [:itlb_bypass_lat, :scan_in]
  port :siclk => [:itlb_bypass_lat, :siclk]
  port :soclk => [:itlb_bypass_lat, :soclk]
  port [:itlb_bypass_lat, :dout] => :itlb_bypass_lat_dout
  port [:itlb_bypass_lat, :scan_out] => :itlb_bypass_lat_scanout

  instance :itlb_bypass_e_lat, TluFlsCtlMsffCtlMacroWidth1
  port :itlb_bypass_d => [:itlb_bypass_e_lat, :din]
  port :l1clk => [:itlb_bypass_e_lat, :l1clk]
  port :itlb_bypass_e_lat_scanin => [:itlb_bypass_e_lat, :scan_in]
  port :siclk => [:itlb_bypass_e_lat, :siclk]
  port :soclk => [:itlb_bypass_e_lat, :soclk]
  port [:itlb_bypass_e_lat, :dout] => :itlb_bypass_e
  port [:itlb_bypass_e_lat, :scan_out] => :itlb_bypass_e_lat_scanout

  instance :l_tlu_twocycle_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :l_tlu_twocycle_b_in => [:l_tlu_twocycle_b_lat, :din]
  port :l1clk => [:l_tlu_twocycle_b_lat, :l1clk]
  port :l_tlu_twocycle_b_lat_scanin => [:l_tlu_twocycle_b_lat, :scan_in]
  port :siclk => [:l_tlu_twocycle_b_lat, :siclk]
  port :soclk => [:l_tlu_twocycle_b_lat, :soclk]
  port [:l_tlu_twocycle_b_lat, :dout] => :l_tlu_twocycle_b
  port [:l_tlu_twocycle_b_lat, :scan_out] => :l_tlu_twocycle_b_lat_scanout

  instance :tid_b_lat, TluFlsCtlMsffCtlMacroWidth2
  port :tid_m => [:tid_b_lat, :din]
  port :l1clk => [:tid_b_lat, :l1clk]
  port :tid_b_lat_scanin => [:tid_b_lat, :scan_in]
  port :siclk => [:tid_b_lat, :siclk]
  port :soclk => [:tid_b_lat, :soclk]
  port [:tid_b_lat, :dout] => :tid_b_lat_dout
  port [:tid_b_lat, :scan_out] => :tid_b_lat_scanout

  instance :fast_tid_dec_b_lat, TluFlsCtlMsffCtlMacroWidth4
  port :tid_dec_m => [:fast_tid_dec_b_lat, :din]
  port :l1clk => [:fast_tid_dec_b_lat, :l1clk]
  port :fast_tid_dec_b_lat_scanin => [:fast_tid_dec_b_lat, :scan_in]
  port :siclk => [:fast_tid_dec_b_lat, :siclk]
  port :soclk => [:fast_tid_dec_b_lat, :soclk]
  port [:fast_tid_dec_b_lat, :dout] => :fast_tid_dec_b_lat_dout
  port [:fast_tid_dec_b_lat, :scan_out] => :fast_tid_dec_b_lat_scanout

  instance :pre_inst_valid_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :inst_valid_m => [:pre_inst_valid_b_lat, :din]
  port :l1clk => [:pre_inst_valid_b_lat, :l1clk]
  port :pre_inst_valid_b_lat_scanin => [:pre_inst_valid_b_lat, :scan_in]
  port :siclk => [:pre_inst_valid_b_lat, :siclk]
  port :soclk => [:pre_inst_valid_b_lat, :soclk]
  port [:pre_inst_valid_b_lat, :dout] => :pre_inst_valid_b
  port [:pre_inst_valid_b_lat, :scan_out] => :pre_inst_valid_b_lat_scanout

  instance :tl_eq_0_lat, TluFlsCtlMsffCtlMacroWidth4
  port :trl_tl_eq_0 => [:tl_eq_0_lat, :din]
  port :l1clk => [:tl_eq_0_lat, :l1clk]
  port :tl_eq_0_lat_scanin => [:tl_eq_0_lat, :scan_in]
  port :siclk => [:tl_eq_0_lat, :siclk]
  port :soclk => [:tl_eq_0_lat, :soclk]
  port [:tl_eq_0_lat, :dout] => :tl_eq_0_lat_dout
  port [:tl_eq_0_lat, :scan_out] => :tl_eq_0_lat_scanout

  instance :lsu_inst_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :lsu_inst_m => [:lsu_inst_b_lat, :din]
  port :l1clk => [:lsu_inst_b_lat, :l1clk]
  port :lsu_inst_b_lat_scanin => [:lsu_inst_b_lat, :scan_in]
  port :siclk => [:lsu_inst_b_lat, :siclk]
  port :soclk => [:lsu_inst_b_lat, :soclk]
  port [:lsu_inst_b_lat, :dout] => :lsu_inst_b
  port [:lsu_inst_b_lat, :scan_out] => :lsu_inst_b_lat_scanout

  instance :fgu_inst_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :fgu_inst_m => [:fgu_inst_b_lat, :din]
  port :l1clk => [:fgu_inst_b_lat, :l1clk]
  port :fgu_inst_b_lat_scanin => [:fgu_inst_b_lat, :scan_in]
  port :siclk => [:fgu_inst_b_lat, :siclk]
  port :soclk => [:fgu_inst_b_lat, :soclk]
  port [:fgu_inst_b_lat, :dout] => :fgu_inst_b
  port [:fgu_inst_b_lat, :scan_out] => :fgu_inst_b_lat_scanout

  instance :illegal_inst_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :illegal_inst_b_in => [:illegal_inst_b_lat, :din]
  port :l1clk => [:illegal_inst_b_lat, :l1clk]
  port :illegal_inst_b_lat_scanin => [:illegal_inst_b_lat, :scan_in]
  port :siclk => [:illegal_inst_b_lat, :siclk]
  port :soclk => [:illegal_inst_b_lat, :soclk]
  port [:illegal_inst_b_lat, :dout] => :pillegal_inst_b
  port [:illegal_inst_b_lat, :scan_out] => :illegal_inst_b_lat_scanout

  instance :itlb_miss_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :itlb_miss_m => [:itlb_miss_b_lat, :din]
  port :l1clk => [:itlb_miss_b_lat, :l1clk]
  port :itlb_miss_b_lat_scanin => [:itlb_miss_b_lat, :scan_in]
  port :siclk => [:itlb_miss_b_lat, :siclk]
  port :soclk => [:itlb_miss_b_lat, :soclk]
  port [:itlb_miss_b_lat, :dout] => :itlb_miss_b
  port [:itlb_miss_b_lat, :scan_out] => :itlb_miss_b_lat_scanout

  instance :ra_itlb_miss_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :ra_itlb_miss_m => [:ra_itlb_miss_b_lat, :din]
  port :l1clk => [:ra_itlb_miss_b_lat, :l1clk]
  port :ra_itlb_miss_b_lat_scanin => [:ra_itlb_miss_b_lat, :scan_in]
  port :siclk => [:ra_itlb_miss_b_lat, :siclk]
  port :soclk => [:ra_itlb_miss_b_lat, :soclk]
  port [:ra_itlb_miss_b_lat, :dout] => :ra_itlb_miss_b
  port [:ra_itlb_miss_b_lat, :scan_out] => :ra_itlb_miss_b_lat_scanout

  instance :itlb_priv_exc_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :itlb_priv_exc_m => [:itlb_priv_exc_b_lat, :din]
  port :l1clk => [:itlb_priv_exc_b_lat, :l1clk]
  port :itlb_priv_exc_b_lat_scanin => [:itlb_priv_exc_b_lat, :scan_in]
  port :siclk => [:itlb_priv_exc_b_lat, :siclk]
  port :soclk => [:itlb_priv_exc_b_lat, :soclk]
  port [:itlb_priv_exc_b_lat, :dout] => :itlb_priv_exc_b
  port [:itlb_priv_exc_b_lat, :scan_out] => :itlb_priv_exc_b_lat_scanout

  instance :itlb_nfo_exc_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :itlb_nfo_exc_m => [:itlb_nfo_exc_b_lat, :din]
  port :l1clk => [:itlb_nfo_exc_b_lat, :l1clk]
  port :itlb_nfo_exc_b_lat_scanin => [:itlb_nfo_exc_b_lat, :scan_in]
  port :siclk => [:itlb_nfo_exc_b_lat, :siclk]
  port :soclk => [:itlb_nfo_exc_b_lat, :soclk]
  port [:itlb_nfo_exc_b_lat, :dout] => :itlb_nfo_exc_b
  port [:itlb_nfo_exc_b_lat, :scan_out] => :itlb_nfo_exc_b_lat_scanout

  instance :i_l2_unde_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :i_l2_unde_m => [:i_l2_unde_b_lat, :din]
  port :l1clk => [:i_l2_unde_b_lat, :l1clk]
  port :i_l2_unde_b_lat_scanin => [:i_l2_unde_b_lat, :scan_in]
  port :siclk => [:i_l2_unde_b_lat, :siclk]
  port :soclk => [:i_l2_unde_b_lat, :soclk]
  port [:i_l2_unde_b_lat, :dout] => :i_l2_unde_b
  port [:i_l2_unde_b_lat, :scan_out] => :i_l2_unde_b_lat_scanout

  instance :i_oor_va_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :i_oor_va_m => [:i_oor_va_b_lat, :din]
  port :l1clk => [:i_oor_va_b_lat, :l1clk]
  port :i_oor_va_b_lat_scanin => [:i_oor_va_b_lat, :scan_in]
  port :siclk => [:i_oor_va_b_lat, :siclk]
  port :soclk => [:i_oor_va_b_lat, :soclk]
  port [:i_oor_va_b_lat, :dout] => :i_oor_va_b
  port [:i_oor_va_b_lat, :scan_out] => :i_oor_va_b_lat_scanout

  instance :i_ra_oor_va_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :i_ra_oor_va_m => [:i_ra_oor_va_b_lat, :din]
  port :l1clk => [:i_ra_oor_va_b_lat, :l1clk]
  port :i_ra_oor_va_b_lat_scanin => [:i_ra_oor_va_b_lat, :scan_in]
  port :siclk => [:i_ra_oor_va_b_lat, :siclk]
  port :soclk => [:i_ra_oor_va_b_lat, :soclk]
  port [:i_ra_oor_va_b_lat, :dout] => :i_ra_oor_va_b
  port [:i_ra_oor_va_b_lat, :scan_out] => :i_ra_oor_va_b_lat_scanout

  instance :itlb_err_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :itlb_err_m => [:itlb_err_b_lat, :din]
  port :l1clk => [:itlb_err_b_lat, :l1clk]
  port :itlb_err_b_lat_scanin => [:itlb_err_b_lat, :scan_in]
  port :siclk => [:itlb_err_b_lat, :siclk]
  port :soclk => [:itlb_err_b_lat, :soclk]
  port [:itlb_err_b_lat, :dout] => :itlb_err_b
  port [:itlb_err_b_lat, :scan_out] => :itlb_err_b_lat_scanout

  instance :ic_err_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :ic_err_m => [:ic_err_b_lat, :din]
  port :l1clk => [:ic_err_b_lat, :l1clk]
  port :ic_err_b_lat_scanin => [:ic_err_b_lat, :scan_in]
  port :siclk => [:ic_err_b_lat, :siclk]
  port :soclk => [:ic_err_b_lat, :soclk]
  port [:ic_err_b_lat, :dout] => :ic_err_b
  port [:ic_err_b_lat, :scan_out] => :ic_err_b_lat_scanout

  instance :done_inst_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :done_inst_b_in => [:done_inst_b_lat, :din]
  port :l1clk => [:done_inst_b_lat, :l1clk]
  port :done_inst_b_lat_scanin => [:done_inst_b_lat, :scan_in]
  port :siclk => [:done_inst_b_lat, :siclk]
  port :soclk => [:done_inst_b_lat, :soclk]
  port [:done_inst_b_lat, :dout] => :pdone_inst_b
  port [:done_inst_b_lat, :scan_out] => :done_inst_b_lat_scanout

  instance :retry_inst_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :retry_inst_b_in => [:retry_inst_b_lat, :din]
  port :l1clk => [:retry_inst_b_lat, :l1clk]
  port :retry_inst_b_lat_scanin => [:retry_inst_b_lat, :scan_in]
  port :siclk => [:retry_inst_b_lat, :siclk]
  port :soclk => [:retry_inst_b_lat, :soclk]
  port [:retry_inst_b_lat, :dout] => :pretry_inst_b
  port [:retry_inst_b_lat, :scan_out] => :retry_inst_b_lat_scanout

  instance :sir_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :sir_b_in => [:sir_b_lat, :din]
  port :l1clk => [:sir_b_lat, :l1clk]
  port :sir_b_lat_scanin => [:sir_b_lat, :scan_in]
  port :siclk => [:sir_b_lat, :siclk]
  port :soclk => [:sir_b_lat, :soclk]
  port [:sir_b_lat, :dout] => :psir_b
  port [:sir_b_lat, :scan_out] => :sir_b_lat_scanout

  instance :hpriv_exc_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :hpriv_exc_b_in => [:hpriv_exc_b_lat, :din]
  port :l1clk => [:hpriv_exc_b_lat, :l1clk]
  port :hpriv_exc_b_lat_scanin => [:hpriv_exc_b_lat, :scan_in]
  port :siclk => [:hpriv_exc_b_lat, :siclk]
  port :soclk => [:hpriv_exc_b_lat, :soclk]
  port [:hpriv_exc_b_lat, :dout] => :hpriv_exc_b
  port [:hpriv_exc_b_lat, :scan_out] => :hpriv_exc_b_lat_scanout

  instance :priv_exc_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :priv_exc_b_in => [:priv_exc_b_lat, :din]
  port :l1clk => [:priv_exc_b_lat, :l1clk]
  port :priv_exc_b_lat_scanin => [:priv_exc_b_lat, :scan_in]
  port :siclk => [:priv_exc_b_lat, :siclk]
  port :soclk => [:priv_exc_b_lat, :soclk]
  port [:priv_exc_b_lat, :dout] => :priv_exc_b
  port [:priv_exc_b_lat, :scan_out] => :priv_exc_b_lat_scanout

  instance :fpdisable_exc_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :fpdisable_exc_b_in => [:fpdisable_exc_b_lat, :din]
  port :l1clk => [:fpdisable_exc_b_lat, :l1clk]
  port :fpdisable_exc_b_lat_scanin => [:fpdisable_exc_b_lat, :scan_in]
  port :siclk => [:fpdisable_exc_b_lat, :siclk]
  port :soclk => [:fpdisable_exc_b_lat, :soclk]
  port [:fpdisable_exc_b_lat, :dout] => :fpdisable_exc_b
  port [:fpdisable_exc_b_lat, :scan_out] => :fpdisable_exc_b_lat_scanout

  instance :ecc_b_lat, TluFlsCtlMsffCtlMacroWidth2
  port :ecc_b_lat_din => [:ecc_b_lat, :din]
  port :l1clk => [:ecc_b_lat, :l1clk]
  port :ecc_b_lat_scanin => [:ecc_b_lat, :scan_in]
  port :siclk => [:ecc_b_lat, :siclk]
  port :soclk => [:ecc_b_lat, :soclk]
  port [:ecc_b_lat, :dout] => :ecc_b_lat_dout
  port [:ecc_b_lat, :scan_out] => :ecc_b_lat_scanout

  instance :misalign_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :misalign_b_in => [:misalign_b_lat, :din]
  port :l1clk => [:misalign_b_lat, :l1clk]
  port :misalign_b_lat_scanin => [:misalign_b_lat, :scan_in]
  port :siclk => [:misalign_b_lat, :siclk]
  port :soclk => [:misalign_b_lat, :soclk]
  port [:misalign_b_lat, :dout] => :misalign_b
  port [:misalign_b_lat, :scan_out] => :misalign_b_lat_scanout

  instance :e_oor_va_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :exu_oor_va_m => [:e_oor_va_b_lat, :din]
  port :l1clk => [:e_oor_va_b_lat, :l1clk]
  port :e_oor_va_b_lat_scanin => [:e_oor_va_b_lat, :scan_in]
  port :siclk => [:e_oor_va_b_lat, :siclk]
  port :soclk => [:e_oor_va_b_lat, :soclk]
  port [:e_oor_va_b_lat, :dout] => :pe_oor_va_b
  port [:e_oor_va_b_lat, :scan_out] => :e_oor_va_b_lat_scanout

  instance :e_tcc_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :e_tcc_b_in => [:e_tcc_b_lat, :din]
  port :l1clk => [:e_tcc_b_lat, :l1clk]
  port :e_tcc_b_lat_scanin => [:e_tcc_b_lat, :scan_in]
  port :siclk => [:e_tcc_b_lat, :siclk]
  port :soclk => [:e_tcc_b_lat, :soclk]
  port [:e_tcc_b_lat, :dout] => :e_tcc_b
  port [:e_tcc_b_lat, :scan_out] => :e_tcc_b_lat_scanout

  instance :e_tof_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :e_tof_b_in => [:e_tof_b_lat, :din]
  port :l1clk => [:e_tof_b_lat, :l1clk]
  port :e_tof_b_lat_scanin => [:e_tof_b_lat, :scan_in]
  port :siclk => [:e_tof_b_lat, :siclk]
  port :soclk => [:e_tof_b_lat, :soclk]
  port [:e_tof_b_lat, :dout] => :e_tof_b
  port [:e_tof_b_lat, :scan_out] => :e_tof_b_lat_scanout

  instance :e_fill_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :e_fill_b_in => [:e_fill_b_lat, :din]
  port :l1clk => [:e_fill_b_lat, :l1clk]
  port :e_fill_b_lat_scanin => [:e_fill_b_lat, :scan_in]
  port :siclk => [:e_fill_b_lat, :siclk]
  port :soclk => [:e_fill_b_lat, :soclk]
  port [:e_fill_b_lat, :dout] => :e_fill_b
  port [:e_fill_b_lat, :scan_out] => :e_fill_b_lat_scanout

  instance :br_taken_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :br_taken_b_in => [:br_taken_b_lat, :din]
  port :l1clk => [:br_taken_b_lat, :l1clk]
  port :br_taken_b_lat_scanin => [:br_taken_b_lat, :scan_in]
  port :siclk => [:br_taken_b_lat, :siclk]
  port :soclk => [:br_taken_b_lat, :soclk]
  port [:br_taken_b_lat, :dout] => :pre_br_taken_b
  port [:br_taken_b_lat, :scan_out] => :br_taken_b_lat_scanout

  instance :annul_ds_m_lat, TluFlsCtlMsffCtlMacroWidth1
  port :dec_annul_ds_m => [:annul_ds_m_lat, :din]
  port :l1clk => [:annul_ds_m_lat, :l1clk]
  port :annul_ds_m_lat_scanin => [:annul_ds_m_lat, :scan_in]
  port :siclk => [:annul_ds_m_lat, :siclk]
  port :soclk => [:annul_ds_m_lat, :soclk]
  port [:annul_ds_m_lat, :dout] => :pre_annul_ds_b
  port [:annul_ds_m_lat, :scan_out] => :annul_ds_m_lat_scanout

  instance :ds_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :dec_ds_m => [:ds_b_lat, :din]
  port :l1clk => [:ds_b_lat, :l1clk]
  port :ds_b_lat_scanin => [:ds_b_lat, :scan_in]
  port :siclk => [:ds_b_lat, :siclk]
  port :soclk => [:ds_b_lat, :soclk]
  port [:ds_b_lat, :dout] => :pre_ds_b
  port [:ds_b_lat, :scan_out] => :ds_b_lat_scanout

  instance :perf_trap_b_lat, TluFlsCtlMsffCtlMacroWidth4
  port :perf_trap_m => [:perf_trap_b_lat, :din]
  port :l1clk => [:perf_trap_b_lat, :l1clk]
  port :perf_trap_b_lat_scanin => [:perf_trap_b_lat, :scan_in]
  port :siclk => [:perf_trap_b_lat, :siclk]
  port :soclk => [:perf_trap_b_lat, :soclk]
  port [:perf_trap_b_lat, :dout] => :perf_trap_b_lat_dout
  port [:perf_trap_b_lat, :scan_out] => :perf_trap_b_lat_scanout

  instance :pil_mask_15_lat, TluFlsCtlMsffCtlMacroWidth4
  port :trl_pil_mask_15 => [:pil_mask_15_lat, :din]
  port :l1clk => [:pil_mask_15_lat, :l1clk]
  port :pil_mask_15_lat_scanin => [:pil_mask_15_lat, :scan_in]
  port :siclk => [:pil_mask_15_lat, :siclk]
  port :soclk => [:pil_mask_15_lat, :soclk]
  port [:pil_mask_15_lat, :dout] => :pil_mask_15_lat_dout
  port [:pil_mask_15_lat, :scan_out] => :pil_mask_15_lat_scanout

  instance :ibp_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :ibp_b_in => [:ibp_b_lat, :din]
  port :l1clk => [:ibp_b_lat, :l1clk]
  port :ibp_b_lat_scanin => [:ibp_b_lat, :scan_in]
  port :siclk => [:ibp_b_lat, :siclk]
  port :soclk => [:ibp_b_lat, :soclk]
  port [:ibp_b_lat, :dout] => :ibp_b
  port [:ibp_b_lat, :scan_out] => :ibp_b_lat_scanout

  instance :iaw_exc_m_lat, TluFlsCtlMsffCtlMacroWidth1
  port :iaw_exc_m_in => [:iaw_exc_m_lat, :din]
  port :l1clk => [:iaw_exc_m_lat, :l1clk]
  port :iaw_exc_m_lat_scanin => [:iaw_exc_m_lat, :scan_in]
  port :siclk => [:iaw_exc_m_lat, :siclk]
  port :soclk => [:iaw_exc_m_lat, :soclk]
  port [:iaw_exc_m_lat, :dout] => :iaw_exc_m
  port [:iaw_exc_m_lat, :scan_out] => :iaw_exc_m_lat_scanout

  instance :iaw_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :iaw_b_in => [:iaw_b_lat, :din]
  port :l1clk => [:iaw_b_lat, :l1clk]
  port :iaw_b_lat_scanin => [:iaw_b_lat, :scan_in]
  port :siclk => [:iaw_b_lat, :siclk]
  port :soclk => [:iaw_b_lat, :soclk]
  port [:iaw_b_lat, :dout] => :iaw_b
  port [:iaw_b_lat, :scan_out] => :iaw_b_lat_scanout

  instance :pstate_tct_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :pstate_tct_m => [:pstate_tct_b_lat, :din]
  port :l1clk => [:pstate_tct_b_lat, :l1clk]
  port :pstate_tct_b_lat_scanin => [:pstate_tct_b_lat, :scan_in]
  port :siclk => [:pstate_tct_b_lat, :siclk]
  port :soclk => [:pstate_tct_b_lat, :soclk]
  port [:pstate_tct_b_lat, :dout] => :pstate_tct_b
  port [:pstate_tct_b_lat, :scan_out] => :pstate_tct_b_lat_scanout

  instance :tct_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :tct_b_in => [:tct_b_lat, :din]
  port :l1clk => [:tct_b_lat, :l1clk]
  port :tct_b_lat_scanin => [:tct_b_lat, :scan_in]
  port :siclk => [:tct_b_lat, :siclk]
  port :soclk => [:tct_b_lat, :soclk]
  port [:tct_b_lat, :dout] => :ptct_b
  port [:tct_b_lat, :scan_out] => :tct_b_lat_scanout

  instance :cti_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :cti_b_in => [:cti_b_lat, :din]
  port :l1clk => [:cti_b_lat, :l1clk]
  port :cti_b_lat_scanin => [:cti_b_lat, :scan_in]
  port :siclk => [:cti_b_lat, :siclk]
  port :soclk => [:cti_b_lat, :soclk]
  port [:cti_b_lat, :dout] => :cti_b
  port [:cti_b_lat, :scan_out] => :cti_b_lat_scanout

  instance :twocycle_inst_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :twocycle_inst_b => [:twocycle_inst_w_lat, :din]
  port :l1clk_pm1 => [:twocycle_inst_w_lat, :l1clk]
  port :twocycle_inst_w_lat_scanin => [:twocycle_inst_w_lat, :scan_in]
  port :siclk => [:twocycle_inst_w_lat, :siclk]
  port :soclk => [:twocycle_inst_w_lat, :soclk]
  port [:twocycle_inst_w_lat, :dout] => :ptwocycle_inst_w
  port [:twocycle_inst_w_lat, :scan_out] => :twocycle_inst_w_lat_scanout

  instance :d_flush_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :dec_flush_b => [:d_flush_w_lat, :din]
  port :l1clk_pm1 => [:d_flush_w_lat, :l1clk]
  port :d_flush_w_lat_scanin => [:d_flush_w_lat, :scan_in]
  port :siclk => [:d_flush_w_lat, :siclk]
  port :soclk => [:d_flush_w_lat, :soclk]
  port [:d_flush_w_lat, :dout] => :d_flush_w
  port [:d_flush_w_lat, :scan_out] => :d_flush_w_lat_scanout

  instance :tid_dec_w_lat, TluFlsCtlMsffCtlMacroWidth4
  port :tid_dec_w_in => [:tid_dec_w_lat, :din]
  port :l1clk_pm1 => [:tid_dec_w_lat, :l1clk]
  port :tid_dec_w_lat_scanin => [:tid_dec_w_lat, :scan_in]
  port :siclk => [:tid_dec_w_lat, :siclk]
  port :soclk => [:tid_dec_w_lat, :soclk]
  port [:tid_dec_w_lat, :dout] => :tid_dec_w_lat_dout
  port [:tid_dec_w_lat, :scan_out] => :tid_dec_w_lat_scanout

  instance :pstate_am_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :pstate_am_b_in => [:pstate_am_b_lat, :din]
  port :l1clk => [:pstate_am_b_lat, :l1clk]
  port :pstate_am_b_lat_scanin => [:pstate_am_b_lat, :scan_in]
  port :siclk => [:pstate_am_b_lat, :siclk]
  port :soclk => [:pstate_am_b_lat, :soclk]
  port [:pstate_am_b_lat, :dout] => :pstate_am_b
  port [:pstate_am_b_lat, :scan_out] => :pstate_am_b_lat_scanout

  instance :pstate_am_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :pstate_am_b => [:pstate_am_w_lat, :din]
  port :l1clk_pm1 => [:pstate_am_w_lat, :l1clk]
  port :pstate_am_w_lat_scanin => [:pstate_am_w_lat, :scan_in]
  port :siclk => [:pstate_am_w_lat, :siclk]
  port :soclk => [:pstate_am_w_lat, :soclk]
  port [:pstate_am_w_lat, :dout] => :pstate_am_w
  port [:pstate_am_w_lat, :scan_out] => :pstate_am_w_lat_scanout

  instance :two_tid_dec_w_lat, TluFlsCtlMsffCtlMacroWidth4
  port :two_tid_dec_w_in => [:two_tid_dec_w_lat, :din]
  port :l1clk_pm1 => [:two_tid_dec_w_lat, :l1clk]
  port :two_tid_dec_w_lat_scanin => [:two_tid_dec_w_lat, :scan_in]
  port :siclk => [:two_tid_dec_w_lat, :siclk]
  port :soclk => [:two_tid_dec_w_lat, :soclk]
  port [:two_tid_dec_w_lat, :dout] => :two_tid_dec_w_lat_dout
  port [:two_tid_dec_w_lat, :scan_out] => :two_tid_dec_w_lat_scanout

  instance :inst_valid_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :inst_valid_b => [:inst_valid_w_lat, :din]
  port :l1clk_pm1 => [:inst_valid_w_lat, :l1clk]
  port :inst_valid_w_lat_scanin => [:inst_valid_w_lat, :scan_in]
  port :siclk => [:inst_valid_w_lat, :siclk]
  port :soclk => [:inst_valid_w_lat, :soclk]
  port [:inst_valid_w_lat, :dout] => :pre_inst_valid_w
  port [:inst_valid_w_lat, :scan_out] => :inst_valid_w_lat_scanout

  instance :illegal_inst_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :illegal_inst_w_in => [:illegal_inst_w_lat, :din]
  port :l1clk_pm1 => [:illegal_inst_w_lat, :l1clk]
  port :illegal_inst_w_lat_scanin => [:illegal_inst_w_lat, :scan_in]
  port :siclk => [:illegal_inst_w_lat, :siclk]
  port :soclk => [:illegal_inst_w_lat, :soclk]
  port [:illegal_inst_w_lat, :dout] => :illegal_inst_w
  port [:illegal_inst_w_lat, :scan_out] => :illegal_inst_w_lat_scanout

  instance :itlb_miss_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :itlb_miss_w_in => [:itlb_miss_w_lat, :din]
  port :l1clk_pm1 => [:itlb_miss_w_lat, :l1clk]
  port :itlb_miss_w_lat_scanin => [:itlb_miss_w_lat, :scan_in]
  port :siclk => [:itlb_miss_w_lat, :siclk]
  port :soclk => [:itlb_miss_w_lat, :soclk]
  port [:itlb_miss_w_lat, :dout] => :itlb_miss_w
  port [:itlb_miss_w_lat, :scan_out] => :itlb_miss_w_lat_scanout

  instance :ra_itlb_miss_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :ra_itlb_miss_w_in => [:ra_itlb_miss_w_lat, :din]
  port :l1clk_pm1 => [:ra_itlb_miss_w_lat, :l1clk]
  port :ra_itlb_miss_w_lat_scanin => [:ra_itlb_miss_w_lat, :scan_in]
  port :siclk => [:ra_itlb_miss_w_lat, :siclk]
  port :soclk => [:ra_itlb_miss_w_lat, :soclk]
  port [:ra_itlb_miss_w_lat, :dout] => :ra_itlb_miss_w
  port [:ra_itlb_miss_w_lat, :scan_out] => :ra_itlb_miss_w_lat_scanout

  instance :itlb_priv_exc_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :itlb_priv_exc_w_in => [:itlb_priv_exc_w_lat, :din]
  port :l1clk_pm1 => [:itlb_priv_exc_w_lat, :l1clk]
  port :itlb_priv_exc_w_lat_scanin => [:itlb_priv_exc_w_lat, :scan_in]
  port :siclk => [:itlb_priv_exc_w_lat, :siclk]
  port :soclk => [:itlb_priv_exc_w_lat, :soclk]
  port [:itlb_priv_exc_w_lat, :dout] => :itlb_priv_exc_w
  port [:itlb_priv_exc_w_lat, :scan_out] => :itlb_priv_exc_w_lat_scanout

  instance :itlb_nfo_exc_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :itlb_nfo_exc_w_in => [:itlb_nfo_exc_w_lat, :din]
  port :l1clk_pm1 => [:itlb_nfo_exc_w_lat, :l1clk]
  port :itlb_nfo_exc_w_lat_scanin => [:itlb_nfo_exc_w_lat, :scan_in]
  port :siclk => [:itlb_nfo_exc_w_lat, :siclk]
  port :soclk => [:itlb_nfo_exc_w_lat, :soclk]
  port [:itlb_nfo_exc_w_lat, :dout] => :itlb_nfo_exc_w
  port [:itlb_nfo_exc_w_lat, :scan_out] => :itlb_nfo_exc_w_lat_scanout

  instance :i_l2_err_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :i_l2_unde_w_in => [:i_l2_err_w_lat, :din]
  port :l1clk_pm1 => [:i_l2_err_w_lat, :l1clk]
  port :i_l2_err_w_lat_scanin => [:i_l2_err_w_lat, :scan_in]
  port :siclk => [:i_l2_err_w_lat, :siclk]
  port :soclk => [:i_l2_err_w_lat, :soclk]
  port [:i_l2_err_w_lat, :dout] => :i_l2_unde_w
  port [:i_l2_err_w_lat, :scan_out] => :i_l2_err_w_lat_scanout

  instance :i_oor_va_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :i_oor_va_w_in => [:i_oor_va_w_lat, :din]
  port :l1clk_pm1 => [:i_oor_va_w_lat, :l1clk]
  port :i_oor_va_w_lat_scanin => [:i_oor_va_w_lat, :scan_in]
  port :siclk => [:i_oor_va_w_lat, :siclk]
  port :soclk => [:i_oor_va_w_lat, :soclk]
  port [:i_oor_va_w_lat, :dout] => :i_oor_va_w
  port [:i_oor_va_w_lat, :scan_out] => :i_oor_va_w_lat_scanout

  instance :i_ra_oor_va_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :i_ra_oor_va_w_in => [:i_ra_oor_va_w_lat, :din]
  port :l1clk_pm1 => [:i_ra_oor_va_w_lat, :l1clk]
  port :i_ra_oor_va_w_lat_scanin => [:i_ra_oor_va_w_lat, :scan_in]
  port :siclk => [:i_ra_oor_va_w_lat, :siclk]
  port :soclk => [:i_ra_oor_va_w_lat, :soclk]
  port [:i_ra_oor_va_w_lat, :dout] => :i_ra_oor_va_w
  port [:i_ra_oor_va_w_lat, :scan_out] => :i_ra_oor_va_w_lat_scanout

  instance :itlb_err_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :itlb_err_w_in => [:itlb_err_w_lat, :din]
  port :l1clk_pm1 => [:itlb_err_w_lat, :l1clk]
  port :itlb_err_w_lat_scanin => [:itlb_err_w_lat, :scan_in]
  port :siclk => [:itlb_err_w_lat, :siclk]
  port :soclk => [:itlb_err_w_lat, :soclk]
  port [:itlb_err_w_lat, :dout] => :itlb_err_w
  port [:itlb_err_w_lat, :scan_out] => :itlb_err_w_lat_scanout

  instance :ic_err_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :icp_req_in => [:ic_err_w_lat, :din]
  port :l1clk_pm1 => [:ic_err_w_lat, :l1clk]
  port :ic_err_w_lat_scanin => [:ic_err_w_lat, :scan_in]
  port :siclk => [:ic_err_w_lat, :siclk]
  port :soclk => [:ic_err_w_lat, :soclk]
  port [:ic_err_w_lat, :dout] => :icp_req
  port [:ic_err_w_lat, :scan_out] => :ic_err_w_lat_scanout

  instance :done_inst_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :done_inst_w_in => [:done_inst_w_lat, :din]
  port :l1clk_pm1 => [:done_inst_w_lat, :l1clk]
  port :done_inst_w_lat_scanin => [:done_inst_w_lat, :scan_in]
  port :siclk => [:done_inst_w_lat, :siclk]
  port :soclk => [:done_inst_w_lat, :soclk]
  port [:done_inst_w_lat, :dout] => :done_inst_w
  port [:done_inst_w_lat, :scan_out] => :done_inst_w_lat_scanout

  instance :retry_inst_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :retry_inst_w_in => [:retry_inst_w_lat, :din]
  port :l1clk_pm1 => [:retry_inst_w_lat, :l1clk]
  port :retry_inst_w_lat_scanin => [:retry_inst_w_lat, :scan_in]
  port :siclk => [:retry_inst_w_lat, :siclk]
  port :soclk => [:retry_inst_w_lat, :soclk]
  port [:retry_inst_w_lat, :dout] => :retry_inst_w
  port [:retry_inst_w_lat, :scan_out] => :retry_inst_w_lat_scanout

  instance :sir_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :sir_w_in => [:sir_w_lat, :din]
  port :l1clk_pm1 => [:sir_w_lat, :l1clk]
  port :sir_w_lat_scanin => [:sir_w_lat, :scan_in]
  port :siclk => [:sir_w_lat, :siclk]
  port :soclk => [:sir_w_lat, :soclk]
  port [:sir_w_lat, :dout] => :sir_w
  port [:sir_w_lat, :scan_out] => :sir_w_lat_scanout

  instance :hpriv_exc_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :hpriv_exc_w_in => [:hpriv_exc_w_lat, :din]
  port :l1clk_pm1 => [:hpriv_exc_w_lat, :l1clk]
  port :hpriv_exc_w_lat_scanin => [:hpriv_exc_w_lat, :scan_in]
  port :siclk => [:hpriv_exc_w_lat, :siclk]
  port :soclk => [:hpriv_exc_w_lat, :soclk]
  port [:hpriv_exc_w_lat, :dout] => :hpriv_exc_w
  port [:hpriv_exc_w_lat, :scan_out] => :hpriv_exc_w_lat_scanout

  instance :priv_exc_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :priv_exc_w_in => [:priv_exc_w_lat, :din]
  port :l1clk_pm1 => [:priv_exc_w_lat, :l1clk]
  port :priv_exc_w_lat_scanin => [:priv_exc_w_lat, :scan_in]
  port :siclk => [:priv_exc_w_lat, :siclk]
  port :soclk => [:priv_exc_w_lat, :soclk]
  port [:priv_exc_w_lat, :dout] => :priv_exc_w
  port [:priv_exc_w_lat, :scan_out] => :priv_exc_w_lat_scanout

  instance :fpdisable_exc_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :fpdisable_exc_w_in => [:fpdisable_exc_w_lat, :din]
  port :l1clk_pm1 => [:fpdisable_exc_w_lat, :l1clk]
  port :fpdisable_exc_w_lat_scanin => [:fpdisable_exc_w_lat, :scan_in]
  port :siclk => [:fpdisable_exc_w_lat, :siclk]
  port :soclk => [:fpdisable_exc_w_lat, :soclk]
  port [:fpdisable_exc_w_lat, :dout] => :fpdisable_exc_w
  port [:fpdisable_exc_w_lat, :scan_out] => :fpdisable_exc_w_lat_scanout

  instance :tcc_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :tcc_w_in => [:tcc_w_lat, :din]
  port :l1clk_pm1 => [:tcc_w_lat, :l1clk]
  port :tcc_w_lat_scanin => [:tcc_w_lat, :scan_in]
  port :siclk => [:tcc_w_lat, :siclk]
  port :soclk => [:tcc_w_lat, :soclk]
  port [:tcc_w_lat, :dout] => :tcc_w
  port [:tcc_w_lat, :scan_out] => :tcc_w_lat_scanout

  instance :tof_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :tof_w_in => [:tof_w_lat, :din]
  port :l1clk_pm1 => [:tof_w_lat, :l1clk]
  port :tof_w_lat_scanin => [:tof_w_lat, :scan_in]
  port :siclk => [:tof_w_lat, :siclk]
  port :soclk => [:tof_w_lat, :soclk]
  port [:tof_w_lat, :dout] => :tof_w
  port [:tof_w_lat, :scan_out] => :tof_w_lat_scanout

  instance :e_ecc_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :e_f_ecc_w_in => [:e_ecc_w_lat, :din]
  port :l1clk_pm1 => [:e_ecc_w_lat, :l1clk]
  port :e_ecc_w_lat_scanin => [:e_ecc_w_lat, :scan_in]
  port :siclk => [:e_ecc_w_lat, :siclk]
  port :soclk => [:e_ecc_w_lat, :soclk]
  port [:e_ecc_w_lat, :dout] => :e_f_ecc_w
  port [:e_ecc_w_lat, :scan_out] => :e_ecc_w_lat_scanout

  instance :kill_irf_ecc_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :kill_e_f_ecc_b => [:kill_irf_ecc_w_lat, :din]
  port :l1clk => [:kill_irf_ecc_w_lat, :l1clk]
  port :kill_irf_ecc_w_lat_scanin => [:kill_irf_ecc_w_lat, :scan_in]
  port :siclk => [:kill_irf_ecc_w_lat, :siclk]
  port :soclk => [:kill_irf_ecc_w_lat, :soclk]
  port [:kill_irf_ecc_w_lat, :dout] => :kill_e_f_ecc_w
  port [:kill_irf_ecc_w_lat, :scan_out] => :kill_irf_ecc_w_lat_scanout

  instance :e_misalign_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :e_misalign_w_in => [:e_misalign_w_lat, :din]
  port :l1clk_pm1 => [:e_misalign_w_lat, :l1clk]
  port :e_misalign_w_lat_scanin => [:e_misalign_w_lat, :scan_in]
  port :siclk => [:e_misalign_w_lat, :siclk]
  port :soclk => [:e_misalign_w_lat, :soclk]
  port [:e_misalign_w_lat, :dout] => :e_misalign_w
  port [:e_misalign_w_lat, :scan_out] => :e_misalign_w_lat_scanout

  instance :immu_enable_lat, TluFlsCtlMsffCtlMacroWidth4
  port :lsu_immu_enable => [:immu_enable_lat, :din]
  port :l1clk => [:immu_enable_lat, :l1clk]
  port :immu_enable_lat_scanin => [:immu_enable_lat, :scan_in]
  port :siclk => [:immu_enable_lat, :siclk]
  port :soclk => [:immu_enable_lat, :soclk]
  port [:immu_enable_lat, :dout] => :immu_enable_lat_dout
  port [:immu_enable_lat, :scan_out] => :immu_enable_lat_scanout

  instance :br_ld_oor_va_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :br_ld_oor_va_w_in => [:br_ld_oor_va_w_lat, :din]
  port :l1clk_pm1 => [:br_ld_oor_va_w_lat, :l1clk]
  port :br_ld_oor_va_w_lat_scanin => [:br_ld_oor_va_w_lat, :scan_in]
  port :siclk => [:br_ld_oor_va_w_lat, :siclk]
  port :soclk => [:br_ld_oor_va_w_lat, :soclk]
  port [:br_ld_oor_va_w_lat, :dout] => :br_ld_oor_va_w
  port [:br_ld_oor_va_w_lat, :scan_out] => :br_ld_oor_va_w_lat_scanout

  instance :br_ld_ra_oor_va_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :br_ld_ra_oor_va_w_in => [:br_ld_ra_oor_va_w_lat, :din]
  port :l1clk_pm1 => [:br_ld_ra_oor_va_w_lat, :l1clk]
  port :br_ld_ra_oor_va_w_lat_scanin => [:br_ld_ra_oor_va_w_lat, :scan_in]
  port :siclk => [:br_ld_ra_oor_va_w_lat, :siclk]
  port :soclk => [:br_ld_ra_oor_va_w_lat, :soclk]
  port [:br_ld_ra_oor_va_w_lat, :dout] => :br_ld_ra_oor_va_w
  port [:br_ld_ra_oor_va_w_lat, :scan_out] => :br_ld_ra_oor_va_w_lat_scanout

  instance :pc_oor_va_b_lat, TluFlsCtlMsffCtlMacroWidth2
  port :pc_oor_va_b_lat_din => [:pc_oor_va_b_lat, :din]
  port :l1clk => [:pc_oor_va_b_lat, :l1clk]
  port :pc_oor_va_b_lat_scanin => [:pc_oor_va_b_lat, :scan_in]
  port :siclk => [:pc_oor_va_b_lat, :siclk]
  port :soclk => [:pc_oor_va_b_lat, :soclk]
  port [:pc_oor_va_b_lat, :dout] => :pc_oor_va_b_lat_dout
  port [:pc_oor_va_b_lat, :scan_out] => :pc_oor_va_b_lat_scanout

  instance :snn_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :snn_w_in => [:snn_w_lat, :din]
  port :l1clk_pm1 => [:snn_w_lat, :l1clk]
  port :snn_w_lat_scanin => [:snn_w_lat, :scan_in]
  port :siclk => [:snn_w_lat, :siclk]
  port :soclk => [:snn_w_lat, :soclk]
  port [:snn_w_lat, :dout] => :snn_w
  port [:snn_w_lat, :scan_out] => :snn_w_lat_scanout

  instance :sno_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :sno_w_in => [:sno_w_lat, :din]
  port :l1clk_pm1 => [:sno_w_lat, :l1clk]
  port :sno_w_lat_scanin => [:sno_w_lat, :scan_in]
  port :siclk => [:sno_w_lat, :siclk]
  port :soclk => [:sno_w_lat, :soclk]
  port [:sno_w_lat, :dout] => :sno_w
  port [:sno_w_lat, :scan_out] => :sno_w_lat_scanout

  instance :fnn_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :fnn_w_in => [:fnn_w_lat, :din]
  port :l1clk_pm1 => [:fnn_w_lat, :l1clk]
  port :fnn_w_lat_scanin => [:fnn_w_lat, :scan_in]
  port :siclk => [:fnn_w_lat, :siclk]
  port :soclk => [:fnn_w_lat, :soclk]
  port [:fnn_w_lat, :dout] => :fnn_w
  port [:fnn_w_lat, :scan_out] => :fnn_w_lat_scanout

  instance :fno_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :fno_w_in => [:fno_w_lat, :din]
  port :l1clk_pm1 => [:fno_w_lat, :l1clk]
  port :fno_w_lat_scanin => [:fno_w_lat, :scan_in]
  port :siclk => [:fno_w_lat, :siclk]
  port :soclk => [:fno_w_lat, :soclk]
  port [:fno_w_lat, :dout] => :fno_w
  port [:fno_w_lat, :scan_out] => :fno_w_lat_scanout

  instance :clw_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :clw_w_in => [:clw_w_lat, :din]
  port :l1clk_pm1 => [:clw_w_lat, :l1clk]
  port :clw_w_lat_scanin => [:clw_w_lat, :scan_in]
  port :siclk => [:clw_w_lat, :siclk]
  port :soclk => [:clw_w_lat, :soclk]
  port [:clw_w_lat, :dout] => :clw_w
  port [:clw_w_lat, :scan_out] => :clw_w_lat_scanout

  instance :lsu_inst_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :lsu_inst_b => [:lsu_inst_w_lat, :din]
  port :l1clk_pm1 => [:lsu_inst_w_lat, :l1clk]
  port :lsu_inst_w_lat_scanin => [:lsu_inst_w_lat, :scan_in]
  port :siclk => [:lsu_inst_w_lat, :siclk]
  port :soclk => [:lsu_inst_w_lat, :soclk]
  port [:lsu_inst_w_lat, :dout] => :lsu_inst_w
  port [:lsu_inst_w_lat, :scan_out] => :lsu_inst_w_lat_scanout

  instance :cti_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :cti_b => [:cti_w_lat, :din]
  port :l1clk_pm1 => [:cti_w_lat, :l1clk]
  port :cti_w_lat_scanin => [:cti_w_lat, :scan_in]
  port :siclk => [:cti_w_lat, :siclk]
  port :soclk => [:cti_w_lat, :soclk]
  port [:cti_w_lat, :dout] => :cti_w
  port [:cti_w_lat, :scan_out] => :cti_w_lat_scanout

  instance :wstate3_w_lat, TluFlsCtlMsffCtlMacroWidth3
  port :wstate3_b => [:wstate3_w_lat, :din]
  port :l1clk_pm1 => [:wstate3_w_lat, :l1clk]
  port :wstate3_w_lat_scanin => [:wstate3_w_lat, :scan_in]
  port :siclk => [:wstate3_w_lat, :siclk]
  port :soclk => [:wstate3_w_lat, :soclk]
  port [:wstate3_w_lat, :dout] => :wstate3_w_lat_dout
  port [:wstate3_w_lat, :scan_out] => :wstate3_w_lat_scanout

  instance :wstate2_w_lat, TluFlsCtlMsffCtlMacroWidth3
  port :wstate2_b => [:wstate2_w_lat, :din]
  port :l1clk_pm1 => [:wstate2_w_lat, :l1clk]
  port :wstate2_w_lat_scanin => [:wstate2_w_lat, :scan_in]
  port :siclk => [:wstate2_w_lat, :siclk]
  port :soclk => [:wstate2_w_lat, :soclk]
  port [:wstate2_w_lat, :dout] => :wstate2_w_lat_dout
  port [:wstate2_w_lat, :scan_out] => :wstate2_w_lat_scanout

  instance :wstate1_w_lat, TluFlsCtlMsffCtlMacroWidth3
  port :wstate1_b => [:wstate1_w_lat, :din]
  port :l1clk_pm1 => [:wstate1_w_lat, :l1clk]
  port :wstate1_w_lat_scanin => [:wstate1_w_lat, :scan_in]
  port :siclk => [:wstate1_w_lat, :siclk]
  port :soclk => [:wstate1_w_lat, :soclk]
  port [:wstate1_w_lat, :dout] => :wstate1_w_lat_dout
  port [:wstate1_w_lat, :scan_out] => :wstate1_w_lat_scanout

  instance :wstate0_w_lat, TluFlsCtlMsffCtlMacroWidth3
  port :wstate0_b => [:wstate0_w_lat, :din]
  port :l1clk_pm1 => [:wstate0_w_lat, :l1clk]
  port :wstate0_w_lat_scanin => [:wstate0_w_lat, :scan_in]
  port :siclk => [:wstate0_w_lat, :siclk]
  port :soclk => [:wstate0_w_lat, :soclk]
  port [:wstate0_w_lat, :dout] => :wstate0_w_lat_dout
  port [:wstate0_w_lat, :scan_out] => :wstate0_w_lat_scanout

  instance :trap_number_w_lat, TluFlsCtlMsffCtlMacroWidth8
  port :trap_number_b => [:trap_number_w_lat, :din]
  port :l1clk_pm1 => [:trap_number_w_lat, :l1clk]
  port :trap_number_w_lat_scanin => [:trap_number_w_lat, :scan_in]
  port :siclk => [:trap_number_w_lat, :siclk]
  port :soclk => [:trap_number_w_lat, :soclk]
  port [:trap_number_w_lat, :dout] => :trap_number_w_lat_dout
  port [:trap_number_w_lat, :scan_out] => :trap_number_w_lat_scanout

  instance :trap_number_3_lat, TluFlsCtlMsffCtlMacroWidth8
  port :trap_number_3_in => [:trap_number_3_lat, :din]
  port :l1clk => [:trap_number_3_lat, :l1clk]
  port :trap_number_3_lat_scanin => [:trap_number_3_lat, :scan_in]
  port :siclk => [:trap_number_3_lat, :siclk]
  port :soclk => [:trap_number_3_lat, :soclk]
  port [:trap_number_3_lat, :dout] => :trap_number_3_lat_dout
  port [:trap_number_3_lat, :scan_out] => :trap_number_3_lat_scanout

  instance :trap_number_2_lat, TluFlsCtlMsffCtlMacroWidth8
  port :trap_number_2_in => [:trap_number_2_lat, :din]
  port :l1clk => [:trap_number_2_lat, :l1clk]
  port :trap_number_2_lat_scanin => [:trap_number_2_lat, :scan_in]
  port :siclk => [:trap_number_2_lat, :siclk]
  port :soclk => [:trap_number_2_lat, :soclk]
  port [:trap_number_2_lat, :dout] => :trap_number_2_lat_dout
  port [:trap_number_2_lat, :scan_out] => :trap_number_2_lat_scanout

  instance :trap_number_1_lat, TluFlsCtlMsffCtlMacroWidth8
  port :trap_number_1_in => [:trap_number_1_lat, :din]
  port :l1clk => [:trap_number_1_lat, :l1clk]
  port :trap_number_1_lat_scanin => [:trap_number_1_lat, :scan_in]
  port :siclk => [:trap_number_1_lat, :siclk]
  port :soclk => [:trap_number_1_lat, :soclk]
  port [:trap_number_1_lat, :dout] => :trap_number_1_lat_dout
  port [:trap_number_1_lat, :scan_out] => :trap_number_1_lat_scanout

  instance :trap_number_0_lat, TluFlsCtlMsffCtlMacroWidth8
  port :trap_number_0_in => [:trap_number_0_lat, :din]
  port :l1clk => [:trap_number_0_lat, :l1clk]
  port :trap_number_0_lat_scanin => [:trap_number_0_lat, :scan_in]
  port :siclk => [:trap_number_0_lat, :siclk]
  port :soclk => [:trap_number_0_lat, :soclk]
  port [:trap_number_0_lat, :dout] => :trap_number_0_lat_dout
  port [:trap_number_0_lat, :scan_out] => :trap_number_0_lat_scanout

  instance :lddf_align_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :lddf_align_w_in => [:lddf_align_w_lat, :din]
  port :l1clk_pm1 => [:lddf_align_w_lat, :l1clk]
  port :lddf_align_w_lat_scanin => [:lddf_align_w_lat, :scan_in]
  port :siclk => [:lddf_align_w_lat, :siclk]
  port :soclk => [:lddf_align_w_lat, :soclk]
  port [:lddf_align_w_lat, :dout] => :lddf_align_w
  port [:lddf_align_w_lat, :scan_out] => :lddf_align_w_lat_scanout

  instance :stdf_align_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :stdf_align_w_in => [:stdf_align_w_lat, :din]
  port :l1clk_pm1 => [:stdf_align_w_lat, :l1clk]
  port :stdf_align_w_lat_scanin => [:stdf_align_w_lat, :scan_in]
  port :siclk => [:stdf_align_w_lat, :siclk]
  port :soclk => [:stdf_align_w_lat, :soclk]
  port [:stdf_align_w_lat, :dout] => :stdf_align_w
  port [:stdf_align_w_lat, :scan_out] => :stdf_align_w_lat_scanout

  instance :daccess_prot_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :daccess_prot_w_in => [:daccess_prot_w_lat, :din]
  port :l1clk_pm1 => [:daccess_prot_w_lat, :l1clk]
  port :daccess_prot_w_lat_scanin => [:daccess_prot_w_lat, :scan_in]
  port :siclk => [:daccess_prot_w_lat, :siclk]
  port :soclk => [:daccess_prot_w_lat, :soclk]
  port [:daccess_prot_w_lat, :dout] => :daccess_prot_w
  port [:daccess_prot_w_lat, :scan_out] => :daccess_prot_w_lat_scanout

  instance :priv_action_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :priv_action_w_in => [:priv_action_w_lat, :din]
  port :l1clk_pm1 => [:priv_action_w_lat, :l1clk]
  port :priv_action_w_lat_scanin => [:priv_action_w_lat, :scan_in]
  port :siclk => [:priv_action_w_lat, :siclk]
  port :soclk => [:priv_action_w_lat, :soclk]
  port [:priv_action_w_lat, :dout] => :priv_action_w
  port [:priv_action_w_lat, :scan_out] => :priv_action_w_lat_scanout

  instance :va_watchpoint_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :va_watchpoint_w_in => [:va_watchpoint_w_lat, :din]
  port :l1clk_pm1 => [:va_watchpoint_w_lat, :l1clk]
  port :va_watchpoint_w_lat_scanin => [:va_watchpoint_w_lat, :scan_in]
  port :siclk => [:va_watchpoint_w_lat, :siclk]
  port :soclk => [:va_watchpoint_w_lat, :soclk]
  port [:va_watchpoint_w_lat, :dout] => :va_watchpoint_w
  port [:va_watchpoint_w_lat, :scan_out] => :va_watchpoint_w_lat_scanout

  instance :pa_watchpoint_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :pa_watchpoint_w_in => [:pa_watchpoint_w_lat, :din]
  port :l1clk_pm1 => [:pa_watchpoint_w_lat, :l1clk]
  port :pa_watchpoint_w_lat_scanin => [:pa_watchpoint_w_lat, :scan_in]
  port :siclk => [:pa_watchpoint_w_lat, :siclk]
  port :soclk => [:pa_watchpoint_w_lat, :soclk]
  port [:pa_watchpoint_w_lat, :dout] => :pa_watchpoint_w
  port [:pa_watchpoint_w_lat, :scan_out] => :pa_watchpoint_w_lat_scanout

  instance :align_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :align_w_in => [:align_w_lat, :din]
  port :l1clk_pm1 => [:align_w_lat, :l1clk]
  port :align_w_lat_scanin => [:align_w_lat, :scan_in]
  port :siclk => [:align_w_lat, :siclk]
  port :soclk => [:align_w_lat, :soclk]
  port [:align_w_lat, :dout] => :align_w
  port [:align_w_lat, :scan_out] => :align_w_lat_scanout

  instance :dtlb_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :dtlb_miss_w_in => [:dtlb_w_lat, :din]
  port :l1clk_pm1 => [:dtlb_w_lat, :l1clk]
  port :dtlb_w_lat_scanin => [:dtlb_w_lat, :scan_in]
  port :siclk => [:dtlb_w_lat, :siclk]
  port :soclk => [:dtlb_w_lat, :soclk]
  port [:dtlb_w_lat, :dout] => :dtlb_miss_w
  port [:dtlb_w_lat, :scan_out] => :dtlb_w_lat_scanout

  instance :ra_dtlb_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :ra_dtlb_miss_w_in => [:ra_dtlb_w_lat, :din]
  port :l1clk_pm1 => [:ra_dtlb_w_lat, :l1clk]
  port :ra_dtlb_w_lat_scanin => [:ra_dtlb_w_lat, :scan_in]
  port :siclk => [:ra_dtlb_w_lat, :siclk]
  port :soclk => [:ra_dtlb_w_lat, :soclk]
  port [:ra_dtlb_w_lat, :dout] => :ra_dtlb_miss_w
  port [:ra_dtlb_w_lat, :scan_out] => :ra_dtlb_w_lat_scanout

  instance :l_real_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :lsu_tlb_real_b => [:l_real_w_lat, :din]
  port :l1clk_pm1 => [:l_real_w_lat, :l1clk]
  port :l_real_w_lat_scanin => [:l_real_w_lat, :scan_in]
  port :siclk => [:l_real_w_lat, :siclk]
  port :soclk => [:l_real_w_lat, :soclk]
  port [:l_real_w_lat, :dout] => :l_real_w
  port [:l_real_w_lat, :scan_out] => :l_real_w_lat_scanout

  instance :dae_invalid_asi_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :dae_invalid_asi_w_in => [:dae_invalid_asi_w_lat, :din]
  port :l1clk_pm1 => [:dae_invalid_asi_w_lat, :l1clk]
  port :dae_invalid_asi_w_lat_scanin => [:dae_invalid_asi_w_lat, :scan_in]
  port :siclk => [:dae_invalid_asi_w_lat, :siclk]
  port :soclk => [:dae_invalid_asi_w_lat, :soclk]
  port [:dae_invalid_asi_w_lat, :dout] => :dae_invalid_asi_w
  port [:dae_invalid_asi_w_lat, :scan_out] => :dae_invalid_asi_w_lat_scanout

  instance :dae_nc_page_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :dae_nc_page_w_in => [:dae_nc_page_w_lat, :din]
  port :l1clk_pm1 => [:dae_nc_page_w_lat, :l1clk]
  port :dae_nc_page_w_lat_scanin => [:dae_nc_page_w_lat, :scan_in]
  port :siclk => [:dae_nc_page_w_lat, :siclk]
  port :soclk => [:dae_nc_page_w_lat, :soclk]
  port [:dae_nc_page_w_lat, :dout] => :dae_nc_page_w
  port [:dae_nc_page_w_lat, :scan_out] => :dae_nc_page_w_lat_scanout

  instance :dae_nfo_page_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :dae_nfo_page_w_in => [:dae_nfo_page_w_lat, :din]
  port :l1clk_pm1 => [:dae_nfo_page_w_lat, :l1clk]
  port :dae_nfo_page_w_lat_scanin => [:dae_nfo_page_w_lat, :scan_in]
  port :siclk => [:dae_nfo_page_w_lat, :siclk]
  port :soclk => [:dae_nfo_page_w_lat, :soclk]
  port [:dae_nfo_page_w_lat, :dout] => :dae_nfo_page_w
  port [:dae_nfo_page_w_lat, :scan_out] => :dae_nfo_page_w_lat_scanout

  instance :dae_priv_viol_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :dae_priv_viol_w_in => [:dae_priv_viol_w_lat, :din]
  port :l1clk_pm1 => [:dae_priv_viol_w_lat, :l1clk]
  port :dae_priv_viol_w_lat_scanin => [:dae_priv_viol_w_lat, :scan_in]
  port :siclk => [:dae_priv_viol_w_lat, :siclk]
  port :soclk => [:dae_priv_viol_w_lat, :soclk]
  port [:dae_priv_viol_w_lat, :dout] => :dae_priv_viol_w
  port [:dae_priv_viol_w_lat, :scan_out] => :dae_priv_viol_w_lat_scanout

  instance :dae_so_page_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :dae_so_page_w_in => [:dae_so_page_w_lat, :din]
  port :l1clk_pm1 => [:dae_so_page_w_lat, :l1clk]
  port :dae_so_page_w_lat_scanin => [:dae_so_page_w_lat, :scan_in]
  port :siclk => [:dae_so_page_w_lat, :siclk]
  port :soclk => [:dae_so_page_w_lat, :soclk]
  port [:dae_so_page_w_lat, :dout] => :dae_so_page_w
  port [:dae_so_page_w_lat, :scan_out] => :dae_so_page_w_lat_scanout

  instance :dtlb_error_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :dtlb_error_w_in => [:dtlb_error_w_lat, :din]
  port :l1clk_pm1 => [:dtlb_error_w_lat, :l1clk]
  port :dtlb_error_w_lat_scanin => [:dtlb_error_w_lat, :scan_in]
  port :siclk => [:dtlb_error_w_lat, :siclk]
  port :soclk => [:dtlb_error_w_lat, :soclk]
  port [:dtlb_error_w_lat, :dout] => :dtlb_error_w
  port [:dtlb_error_w_lat, :scan_out] => :dtlb_error_w_lat_scanout

  instance :precise_perf_trap_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :precise_perf_trap_w_in => [:precise_perf_trap_w_lat, :din]
  port :l1clk_pm1 => [:precise_perf_trap_w_lat, :l1clk]
  port :precise_perf_trap_w_lat_scanin => [:precise_perf_trap_w_lat, :scan_in]
  port :siclk => [:precise_perf_trap_w_lat, :siclk]
  port :soclk => [:precise_perf_trap_w_lat, :soclk]
  port [:precise_perf_trap_w_lat, :dout] => :precise_perf_trap_w
  port [:precise_perf_trap_w_lat, :scan_out] => :precise_perf_trap_w_lat_scanout

  instance :perf_trap_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :perf_trap_w_in => [:perf_trap_w_lat, :din]
  port :l1clk_pm1 => [:perf_trap_w_lat, :l1clk]
  port :perf_trap_w_lat_scanin => [:perf_trap_w_lat, :scan_in]
  port :siclk => [:perf_trap_w_lat, :siclk]
  port :soclk => [:perf_trap_w_lat, :soclk]
  port [:perf_trap_w_lat, :dout] => :perf_trap_w
  port [:perf_trap_w_lat, :scan_out] => :perf_trap_w_lat_scanout

  instance :ibp_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :ibp_w_in => [:ibp_w_lat, :din]
  port :l1clk_pm1 => [:ibp_w_lat, :l1clk]
  port :ibp_w_lat_scanin => [:ibp_w_lat, :scan_in]
  port :siclk => [:ibp_w_lat, :siclk]
  port :soclk => [:ibp_w_lat, :soclk]
  port [:ibp_w_lat, :dout] => :ibp_w
  port [:ibp_w_lat, :scan_out] => :ibp_w_lat_scanout

  instance :iaw_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :iaw_w_in => [:iaw_w_lat, :din]
  port :l1clk_pm1 => [:iaw_w_lat, :l1clk]
  port :iaw_w_lat_scanin => [:iaw_w_lat, :scan_in]
  port :siclk => [:iaw_w_lat, :siclk]
  port :soclk => [:iaw_w_lat, :soclk]
  port [:iaw_w_lat, :dout] => :iaw_w
  port [:iaw_w_lat, :scan_out] => :iaw_w_lat_scanout

  instance :tct_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :tct_w_in => [:tct_w_lat, :din]
  port :l1clk_pm1 => [:tct_w_lat, :l1clk]
  port :tct_w_lat_scanin => [:tct_w_lat, :scan_in]
  port :siclk => [:tct_w_lat, :siclk]
  port :soclk => [:tct_w_lat, :soclk]
  port [:tct_w_lat, :dout] => :tct_w
  port [:tct_w_lat, :scan_out] => :tct_w_lat_scanout

  instance :l_spec_enable_lat, TluFlsCtlMsffCtlMacroWidth4
  port :lsu_spec_enable => [:l_spec_enable_lat, :din]
  port :l1clk => [:l_spec_enable_lat, :l1clk]
  port :l_spec_enable_lat_scanin => [:l_spec_enable_lat, :scan_in]
  port :siclk => [:l_spec_enable_lat, :siclk]
  port :soclk => [:l_spec_enable_lat, :soclk]
  port [:l_spec_enable_lat, :dout] => :l_spec_enable_lat_dout
  port [:l_spec_enable_lat, :scan_out] => :l_spec_enable_lat_scanout

  instance :f_predict_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :f_predict_w_in => [:f_predict_w_lat, :din]
  port :l1clk_pm1 => [:f_predict_w_lat, :l1clk]
  port :f_predict_w_lat_scanin => [:f_predict_w_lat, :scan_in]
  port :siclk => [:f_predict_w_lat, :siclk]
  port :soclk => [:f_predict_w_lat, :soclk]
  port [:f_predict_w_lat, :dout] => :f_predict_w
  port [:f_predict_w_lat, :scan_out] => :f_predict_w_lat_scanout

  instance :pdist_beat2_fx2_lat, TluFlsCtlMsffCtlMacroWidth1
  port :pdist_beat2_fx2_in => [:pdist_beat2_fx2_lat, :din]
  port :l1clk_pm1 => [:pdist_beat2_fx2_lat, :l1clk]
  port :pdist_beat2_fx2_lat_scanin => [:pdist_beat2_fx2_lat, :scan_in]
  port :siclk => [:pdist_beat2_fx2_lat, :siclk]
  port :soclk => [:pdist_beat2_fx2_lat, :soclk]
  port [:pdist_beat2_fx2_lat, :dout] => :pdist_beat2_fx2
  port [:pdist_beat2_fx2_lat, :scan_out] => :pdist_beat2_fx2_lat_scanout

  instance :f_cecc_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :fgu_cecc_fx2 => [:f_cecc_w_lat, :din]
  port :l1clk => [:f_cecc_w_lat, :l1clk]
  port :f_cecc_w_lat_scanin => [:f_cecc_w_lat, :scan_in]
  port :siclk => [:f_cecc_w_lat, :siclk]
  port :soclk => [:f_cecc_w_lat, :soclk]
  port [:f_cecc_w_lat, :dout] => :fls_f_cecc_w
  port [:f_cecc_w_lat, :scan_out] => :f_cecc_w_lat_scanout

  instance :f_uecc_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :fgu_uecc_fx2 => [:f_uecc_w_lat, :din]
  port :l1clk => [:f_uecc_w_lat, :l1clk]
  port :f_uecc_w_lat_scanin => [:f_uecc_w_lat, :scan_in]
  port :siclk => [:f_uecc_w_lat, :siclk]
  port :soclk => [:f_uecc_w_lat, :soclk]
  port [:f_uecc_w_lat, :dout] => :fls_f_uecc_w
  port [:f_uecc_w_lat, :scan_out] => :f_uecc_w_lat_scanout

  instance :pdist_ecc_w_lat, TluFlsCtlMsffCtlMacroWidth4
  port :pdist_ecc_w_in => [:pdist_ecc_w_lat, :din]
  port :l1clk_pm1 => [:pdist_ecc_w_lat, :l1clk]
  port :pdist_ecc_w_lat_scanin => [:pdist_ecc_w_lat, :scan_in]
  port :siclk => [:pdist_ecc_w_lat, :siclk]
  port :soclk => [:pdist_ecc_w_lat, :soclk]
  port [:pdist_ecc_w_lat, :dout] => :pdist_ecc_w_lat_dout
  port [:pdist_ecc_w_lat, :scan_out] => :pdist_ecc_w_lat_scanout

  instance :asi_ecc_w_lat, TluFlsCtlMsffCtlMacroWidth4
  port :asi_ecc_b => [:asi_ecc_w_lat, :din]
  port :l1clk => [:asi_ecc_w_lat, :l1clk]
  port :asi_ecc_w_lat_scanin => [:asi_ecc_w_lat, :scan_in]
  port :siclk => [:asi_ecc_w_lat, :siclk]
  port :soclk => [:asi_ecc_w_lat, :soclk]
  port [:asi_ecc_w_lat, :dout] => :asi_ecc_w_lat_dout
  port [:asi_ecc_w_lat, :scan_out] => :asi_ecc_w_lat_scanout

  instance :ime_w_lat, TluFlsCtlMsffCtlMacroWidth4
  port :ime_b => [:ime_w_lat, :din]
  port :l1clk => [:ime_w_lat, :l1clk]
  port :ime_w_lat_scanin => [:ime_w_lat, :scan_in]
  port :siclk => [:ime_w_lat, :siclk]
  port :soclk => [:ime_w_lat, :soclk]
  port [:ime_w_lat, :dout] => :ime_w_lat_dout
  port [:ime_w_lat, :scan_out] => :ime_w_lat_scanout

  instance :dme_w_lat, TluFlsCtlMsffCtlMacroWidth4
  port :dme_b => [:dme_w_lat, :din]
  port :l1clk => [:dme_w_lat, :l1clk]
  port :dme_w_lat_scanin => [:dme_w_lat, :scan_in]
  port :siclk => [:dme_w_lat, :siclk]
  port :soclk => [:dme_w_lat, :soclk]
  port [:dme_w_lat, :dout] => :dme_w_lat_dout
  port [:dme_w_lat, :scan_out] => :dme_w_lat_scanout

  instance :m_dae_req_b_lat, TluFlsCtlMsffCtlMacroWidth4
  port :m_dae_req_m => [:m_dae_req_b_lat, :din]
  port :l1clk => [:m_dae_req_b_lat, :l1clk]
  port :m_dae_req_b_lat_scanin => [:m_dae_req_b_lat, :scan_in]
  port :siclk => [:m_dae_req_b_lat, :siclk]
  port :soclk => [:m_dae_req_b_lat, :soclk]
  port [:m_dae_req_b_lat, :dout] => :m_dae_req_b_lat_dout
  port [:m_dae_req_b_lat, :scan_out] => :m_dae_req_b_lat_scanout

  instance :m_dae_req_w_lat, TluFlsCtlMsffCtlMacroWidth4
  port :m_dae_req_b => [:m_dae_req_w_lat, :din]
  port :l1clk => [:m_dae_req_w_lat, :l1clk]
  port :m_dae_req_w_lat_scanin => [:m_dae_req_w_lat, :scan_in]
  port :siclk => [:m_dae_req_w_lat, :siclk]
  port :soclk => [:m_dae_req_w_lat, :soclk]
  port [:m_dae_req_w_lat, :dout] => :m_dae_req_w_lat_dout
  port [:m_dae_req_w_lat, :scan_out] => :m_dae_req_w_lat_scanout

  instance :br_taken_not_annul_ds_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :br_taken_not_annul_ds_w_in => [:br_taken_not_annul_ds_w_lat, :din]
  port :l1clk => [:br_taken_not_annul_ds_w_lat, :l1clk]
  port :br_taken_not_annul_ds_w_lat_scanin => [:br_taken_not_annul_ds_w_lat, :scan_in]
  port :siclk => [:br_taken_not_annul_ds_w_lat, :siclk]
  port :soclk => [:br_taken_not_annul_ds_w_lat, :soclk]
  port [:br_taken_not_annul_ds_w_lat, :dout] => :br_taken_not_annul_ds_w
  port [:br_taken_not_annul_ds_w_lat, :scan_out] => :br_taken_not_annul_ds_w_lat_scanout

  instance :nns_exc_lat, TluFlsCtlMsffCtlMacroWidth4
  port :nns_exc_in => [:nns_exc_lat, :din]
  port :l1clk => [:nns_exc_lat, :l1clk]
  port :nns_exc_lat_scanin => [:nns_exc_lat, :scan_in]
  port :siclk => [:nns_exc_lat, :siclk]
  port :soclk => [:nns_exc_lat, :soclk]
  port [:nns_exc_lat, :dout] => :nns_exc_lat_dout
  port [:nns_exc_lat, :scan_out] => :nns_exc_lat_scanout

  instance :nns_exc_w_lat, TluFlsCtlMsffCtlMacroWidth12
  port :nns_exc_w_lat_din => [:nns_exc_w_lat, :din]
  port :l1clk_pm1 => [:nns_exc_w_lat, :l1clk]
  port :nns_exc_w_lat_scanin => [:nns_exc_w_lat, :scan_in]
  port :siclk => [:nns_exc_w_lat, :siclk]
  port :soclk => [:nns_exc_w_lat, :soclk]
  port [:nns_exc_w_lat, :dout] => :nns_exc_w_lat_dout
  port [:nns_exc_w_lat, :scan_out] => :nns_exc_w_lat_scanout

  instance :exc_w_lat, TluFlsCtlMsffCtlMacroWidth4
  port :exc_w_lat_din => [:exc_w_lat, :din]
  port :l1clk_pm1 => [:exc_w_lat, :l1clk]
  port :exc_w_lat_scanin => [:exc_w_lat, :scan_in]
  port :siclk => [:exc_w_lat, :siclk]
  port :soclk => [:exc_w_lat, :soclk]
  port [:exc_w_lat, :dout] => :exc_w_lat_dout
  port [:exc_w_lat, :scan_out] => :exc_w_lat_scanout

  instance :trap_flush_lat, TluFlsCtlMsffCtlMacroWidth4
  port :lsu_trap_flush => [:trap_flush_lat, :din]
  port :l1clk => [:trap_flush_lat, :l1clk]
  port :trap_flush_lat_scanin => [:trap_flush_lat, :scan_in]
  port :siclk => [:trap_flush_lat, :siclk]
  port :soclk => [:trap_flush_lat, :soclk]
  port [:trap_flush_lat, :dout] => :trap_flush_lat_dout
  port [:trap_flush_lat, :scan_out] => :trap_flush_lat_scanout

  instance :preflush_b_lat, TluFlsCtlMsffCtlMacroWidth3
  port :preflush_b_lat_din => [:preflush_b_lat, :din]
  port :l1clk => [:preflush_b_lat, :l1clk]
  port :preflush_b_lat_scanin => [:preflush_b_lat, :scan_in]
  port :siclk => [:preflush_b_lat, :siclk]
  port :soclk => [:preflush_b_lat, :soclk]
  port [:preflush_b_lat, :dout] => :preflush_b_lat_dout
  port [:preflush_b_lat, :scan_out] => :preflush_b_lat_scanout

  instance :flush_gfb_lat, TluFlsCtlMsffCtlMacroWidth4
  port :flush_gfb_in => [:flush_gfb_lat, :din]
  port :l1clk => [:flush_gfb_lat, :l1clk]
  port :flush_gfb_lat_scanin => [:flush_gfb_lat, :scan_in]
  port :siclk => [:flush_gfb_lat, :siclk]
  port :soclk => [:flush_gfb_lat, :soclk]
  port [:flush_gfb_lat, :dout] => :flush_gfb_lat_dout
  port [:flush_gfb_lat, :scan_out] => :flush_gfb_lat_scanout

  instance :l_l2_ecc_w_lat, TluFlsCtlMsffCtlMacroWidth4
  port :l_l2_ecc_g => [:l_l2_ecc_w_lat, :din]
  port :l1clk => [:l_l2_ecc_w_lat, :l1clk]
  port :l_l2_ecc_w_lat_scanin => [:l_l2_ecc_w_lat, :scan_in]
  port :siclk => [:l_l2_ecc_w_lat, :siclk]
  port :soclk => [:l_l2_ecc_w_lat, :soclk]
  port [:l_l2_ecc_w_lat, :dout] => :l_l2_ecc_w_lat_dout
  port [:l_l2_ecc_w_lat, :scan_out] => :l_l2_ecc_w_lat_scanout

  instance :l_sbdl_ecc_w_lat, TluFlsCtlMsffCtlMacroWidth4
  port :l_sbdl_ecc_g => [:l_sbdl_ecc_w_lat, :din]
  port :l1clk => [:l_sbdl_ecc_w_lat, :l1clk]
  port :l_sbdl_ecc_w_lat_scanin => [:l_sbdl_ecc_w_lat, :scan_in]
  port :siclk => [:l_sbdl_ecc_w_lat, :siclk]
  port :soclk => [:l_sbdl_ecc_w_lat, :soclk]
  port [:l_sbdl_ecc_w_lat, :dout] => :l_sbdl_ecc_w_lat_dout
  port [:l_sbdl_ecc_w_lat, :scan_out] => :l_sbdl_ecc_w_lat_scanout

  instance :priv_action_g_w_lat, TluFlsCtlMsffCtlMacroWidth4
  port :priv_action_g => [:priv_action_g_w_lat, :din]
  port :l1clk => [:priv_action_g_w_lat, :l1clk]
  port :priv_action_g_w_lat_scanin => [:priv_action_g_w_lat, :scan_in]
  port :siclk => [:priv_action_g_w_lat, :siclk]
  port :soclk => [:priv_action_g_w_lat, :soclk]
  port [:priv_action_g_w_lat, :dout] => :priv_action_g_w_lat_dout
  port [:priv_action_g_w_lat, :scan_out] => :priv_action_g_w_lat_scanout

  instance :precise_perf_trap_g_w_lat, TluFlsCtlMsffCtlMacroWidth4
  port :precise_perf_trap_g => [:precise_perf_trap_g_w_lat, :din]
  port :l1clk => [:precise_perf_trap_g_w_lat, :l1clk]
  port :precise_perf_trap_g_w_lat_scanin => [:precise_perf_trap_g_w_lat, :scan_in]
  port :siclk => [:precise_perf_trap_g_w_lat, :siclk]
  port :soclk => [:precise_perf_trap_g_w_lat, :soclk]
  port [:precise_perf_trap_g_w_lat, :dout] => :precise_perf_trap_g_w_lat_dout
  port [:precise_perf_trap_g_w_lat, :scan_out] => :precise_perf_trap_g_w_lat_scanout

  instance :ieee_exc_fw_lat, TluFlsCtlMsffCtlMacroWidth4
  port :ieee_exc_fb => [:ieee_exc_fw_lat, :din]
  port :l1clk => [:ieee_exc_fw_lat, :l1clk]
  port :ieee_exc_fw_lat_scanin => [:ieee_exc_fw_lat, :scan_in]
  port :siclk => [:ieee_exc_fw_lat, :siclk]
  port :soclk => [:ieee_exc_fw_lat, :soclk]
  port [:ieee_exc_fw_lat, :dout] => :ieee_exc_fw_lat_dout
  port [:ieee_exc_fw_lat, :scan_out] => :ieee_exc_fw_lat_scanout

  instance :unfin_fw_lat, TluFlsCtlMsffCtlMacroWidth4
  port :unfin_fb => [:unfin_fw_lat, :din]
  port :l1clk => [:unfin_fw_lat, :l1clk]
  port :unfin_fw_lat_scanin => [:unfin_fw_lat, :scan_in]
  port :siclk => [:unfin_fw_lat, :siclk]
  port :soclk => [:unfin_fw_lat, :soclk]
  port [:unfin_fw_lat, :dout] => :unfin_fw_lat_dout
  port [:unfin_fw_lat, :scan_out] => :unfin_fw_lat_scanout

  instance :idiv0_exc_fw_lat, TluFlsCtlMsffCtlMacroWidth4
  port :idiv0_exc_fb => [:idiv0_exc_fw_lat, :din]
  port :l1clk => [:idiv0_exc_fw_lat, :l1clk]
  port :idiv0_exc_fw_lat_scanin => [:idiv0_exc_fw_lat, :scan_in]
  port :siclk => [:idiv0_exc_fw_lat, :siclk]
  port :soclk => [:idiv0_exc_fw_lat, :soclk]
  port [:idiv0_exc_fw_lat, :dout] => :idiv0_exc_fw_lat_dout
  port [:idiv0_exc_fw_lat, :scan_out] => :idiv0_exc_fw_lat_scanout

  instance :xir_flush_lat, TluFlsCtlMsffCtlMacroWidth4
  port :xir_flush_in => [:xir_flush_lat, :din]
  port :l1clk => [:xir_flush_lat, :l1clk]
  port :xir_flush_lat_scanin => [:xir_flush_lat, :scan_in]
  port :siclk => [:xir_flush_lat, :siclk]
  port :soclk => [:xir_flush_lat, :soclk]
  port [:xir_flush_lat, :dout] => :xir_flush_lat_dout
  port [:xir_flush_lat, :scan_out] => :xir_flush_lat_scanout

  instance :xir_flush_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :xir_flush_b_in => [:xir_flush_b_lat, :din]
  port :l1clk => [:xir_flush_b_lat, :l1clk]
  port :xir_flush_b_lat_scanin => [:xir_flush_b_lat, :scan_in]
  port :siclk => [:xir_flush_b_lat, :siclk]
  port :soclk => [:xir_flush_b_lat, :soclk]
  port [:xir_flush_b_lat, :dout] => :xir_flush_b
  port [:xir_flush_b_lat, :scan_out] => :xir_flush_b_lat_scanout

  instance :pre_desr_f_lat, TluFlsCtlMsffCtlMacroWidth4
  port :dfd_fls_desr_f => [:pre_desr_f_lat, :din]
  port :l1clk => [:pre_desr_f_lat, :l1clk]
  port :pre_desr_f_lat_scanin => [:pre_desr_f_lat, :scan_in]
  port :siclk => [:pre_desr_f_lat, :siclk]
  port :soclk => [:pre_desr_f_lat, :soclk]
  port [:pre_desr_f_lat, :dout] => :pre_desr_f_lat_dout
  port [:pre_desr_f_lat, :scan_out] => :pre_desr_f_lat_scanout

  instance :desr_f_lat, TluFlsCtlMsffCtlMacroWidth4
  port :desr_f_in => [:desr_f_lat, :din]
  port :l1clk => [:desr_f_lat, :l1clk]
  port :desr_f_lat_scanin => [:desr_f_lat, :scan_in]
  port :siclk => [:desr_f_lat, :siclk]
  port :soclk => [:desr_f_lat, :soclk]
  port [:desr_f_lat, :dout] => :desr_f_lat_dout
  port [:desr_f_lat, :scan_out] => :desr_f_lat_scanout

  instance :desr_s_lat, TluFlsCtlMsffCtlMacroWidth4
  port :dfd_fls_desr_s => [:desr_s_lat, :din]
  port :l1clk => [:desr_s_lat, :l1clk]
  port :desr_s_lat_scanin => [:desr_s_lat, :scan_in]
  port :siclk => [:desr_s_lat, :siclk]
  port :soclk => [:desr_s_lat, :soclk]
  port [:desr_s_lat, :dout] => :desr_s_lat_dout
  port [:desr_s_lat, :scan_out] => :desr_s_lat_scanout

  instance :eer_err_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :eer_err_b_in => [:eer_err_b_lat, :din]
  port :l1clk => [:eer_err_b_lat, :l1clk]
  port :eer_err_b_lat_scanin => [:eer_err_b_lat, :scan_in]
  port :siclk => [:eer_err_b_lat, :siclk]
  port :soclk => [:eer_err_b_lat, :soclk]
  port [:eer_err_b_lat, :dout] => :eer_err_b
  port [:eer_err_b_lat, :scan_out] => :eer_err_b_lat_scanout

  instance :ade_err_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :ade_err_b_in => [:ade_err_b_lat, :din]
  port :l1clk => [:ade_err_b_lat, :l1clk]
  port :ade_err_b_lat_scanin => [:ade_err_b_lat, :scan_in]
  port :siclk => [:ade_err_b_lat, :siclk]
  port :soclk => [:ade_err_b_lat, :soclk]
  port [:ade_err_b_lat, :dout] => :ade_err_b
  port [:ade_err_b_lat, :scan_out] => :ade_err_b_lat_scanout

  instance :l_sbpp_lat, TluFlsCtlMsffCtlMacroWidth4
  port :l_sbpp_in => [:l_sbpp_lat, :din]
  port :l1clk => [:l_sbpp_lat, :l1clk]
  port :l_sbpp_lat_scanin => [:l_sbpp_lat, :scan_in]
  port :siclk => [:l_sbpp_lat, :siclk]
  port :soclk => [:l_sbpp_lat, :soclk]
  port [:l_sbpp_lat, :dout] => :l_sbpp_lat_dout
  port [:l_sbpp_lat, :scan_out] => :l_sbpp_lat_scanout

  instance :l_sbpp_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :l_sbpp_b_in => [:l_sbpp_b_lat, :din]
  port :l1clk => [:l_sbpp_b_lat, :l1clk]
  port :l_sbpp_b_lat_scanin => [:l_sbpp_b_lat, :scan_in]
  port :siclk => [:l_sbpp_b_lat, :siclk]
  port :soclk => [:l_sbpp_b_lat, :soclk]
  port [:l_sbpp_b_lat, :dout] => :l_sbpp_b
  port [:l_sbpp_b_lat, :scan_out] => :l_sbpp_b_lat_scanout

  instance :ma_flush_lat, TluFlsCtlMsffCtlMacroWidth4
  port :ma_flush_in => [:ma_flush_lat, :din]
  port :l1clk => [:ma_flush_lat, :l1clk]
  port :ma_flush_lat_scanin => [:ma_flush_lat, :scan_in]
  port :siclk => [:ma_flush_lat, :siclk]
  port :soclk => [:ma_flush_lat, :soclk]
  port [:ma_flush_lat, :dout] => :ma_flush_lat_dout
  port [:ma_flush_lat, :scan_out] => :ma_flush_lat_scanout

  instance :ma_flush_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :ma_flush_b_in => [:ma_flush_b_lat, :din]
  port :l1clk => [:ma_flush_b_lat, :l1clk]
  port :ma_flush_b_lat_scanin => [:ma_flush_b_lat, :scan_in]
  port :siclk => [:ma_flush_b_lat, :siclk]
  port :soclk => [:ma_flush_b_lat, :soclk]
  port [:ma_flush_b_lat, :dout] => :ma_flush_b
  port [:ma_flush_b_lat, :scan_out] => :ma_flush_b_lat_scanout

  instance :cwq_flush_lat, TluFlsCtlMsffCtlMacroWidth4
  port :cwq_flush_in => [:cwq_flush_lat, :din]
  port :l1clk => [:cwq_flush_lat, :l1clk]
  port :cwq_flush_lat_scanin => [:cwq_flush_lat, :scan_in]
  port :siclk => [:cwq_flush_lat, :siclk]
  port :soclk => [:cwq_flush_lat, :soclk]
  port [:cwq_flush_lat, :dout] => :cwq_flush_lat_dout
  port [:cwq_flush_lat, :scan_out] => :cwq_flush_lat_scanout

  instance :cwq_flush_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :cwq_flush_b_in => [:cwq_flush_b_lat, :din]
  port :l1clk => [:cwq_flush_b_lat, :l1clk]
  port :cwq_flush_b_lat_scanin => [:cwq_flush_b_lat, :scan_in]
  port :siclk => [:cwq_flush_b_lat, :siclk]
  port :soclk => [:cwq_flush_b_lat, :soclk]
  port [:cwq_flush_b_lat, :dout] => :cwq_flush_b
  port [:cwq_flush_b_lat, :scan_out] => :cwq_flush_b_lat_scanout

  instance :pmqr_exc_lat, TluFlsCtlMsffCtlMacroWidth4
  port :pmqr_exc_in => [:pmqr_exc_lat, :din]
  port :l1clk => [:pmqr_exc_lat, :l1clk]
  port :pmqr_exc_lat_wmr_scanin => [:pmqr_exc_lat, :scan_in]
  port :spc_aclk_wmr => [:pmqr_exc_lat, :siclk]
  port :soclk => [:pmqr_exc_lat, :soclk]
  port [:pmqr_exc_lat, :dout] => :pmqr_exc_lat_dout
  port [:pmqr_exc_lat, :scan_out] => :pmqr_exc_lat_wmr_scanout

  instance :mqr_exc_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :mqr_exc_b_in => [:mqr_exc_b_lat, :din]
  port :l1clk => [:mqr_exc_b_lat, :l1clk]
  port :mqr_exc_b_lat_scanin => [:mqr_exc_b_lat, :scan_in]
  port :siclk => [:mqr_exc_b_lat, :siclk]
  port :soclk => [:mqr_exc_b_lat, :soclk]
  port [:mqr_exc_b_lat, :dout] => :mqr_exc_b
  port [:mqr_exc_b_lat, :scan_out] => :mqr_exc_b_lat_scanout

  instance :pdqr_exc_lat, TluFlsCtlMsffCtlMacroWidth4
  port :pdqr_exc_in => [:pdqr_exc_lat, :din]
  port :l1clk => [:pdqr_exc_lat, :l1clk]
  port :pdqr_exc_lat_wmr_scanin => [:pdqr_exc_lat, :scan_in]
  port :spc_aclk_wmr => [:pdqr_exc_lat, :siclk]
  port :soclk => [:pdqr_exc_lat, :soclk]
  port [:pdqr_exc_lat, :dout] => :pdqr_exc_lat_dout
  port [:pdqr_exc_lat, :scan_out] => :pdqr_exc_lat_wmr_scanout

  instance :dqr_exc_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :dqr_exc_b_in => [:dqr_exc_b_lat, :din]
  port :l1clk => [:dqr_exc_b_lat, :l1clk]
  port :dqr_exc_b_lat_scanin => [:dqr_exc_b_lat, :scan_in]
  port :siclk => [:dqr_exc_b_lat, :siclk]
  port :soclk => [:dqr_exc_b_lat, :soclk]
  port [:dqr_exc_b_lat, :dout] => :dqr_exc_b
  port [:dqr_exc_b_lat, :scan_out] => :dqr_exc_b_lat_scanout

  instance :prqr_exc_lat, TluFlsCtlMsffCtlMacroWidth4
  port :prqr_exc_in => [:prqr_exc_lat, :din]
  port :l1clk => [:prqr_exc_lat, :l1clk]
  port :prqr_exc_lat_wmr_scanin => [:prqr_exc_lat, :scan_in]
  port :spc_aclk_wmr => [:prqr_exc_lat, :siclk]
  port :soclk => [:prqr_exc_lat, :soclk]
  port [:prqr_exc_lat, :dout] => :prqr_exc_lat_dout
  port [:prqr_exc_lat, :scan_out] => :prqr_exc_lat_wmr_scanout

  instance :rqr_exc_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :rqr_exc_b_in => [:rqr_exc_b_lat, :din]
  port :l1clk => [:rqr_exc_b_lat, :l1clk]
  port :rqr_exc_b_lat_scanin => [:rqr_exc_b_lat, :scan_in]
  port :siclk => [:rqr_exc_b_lat, :siclk]
  port :soclk => [:rqr_exc_b_lat, :soclk]
  port [:rqr_exc_b_lat, :dout] => :rqr_exc_b
  port [:rqr_exc_b_lat, :scan_out] => :rqr_exc_b_lat_scanout

  instance :ivt_lat, TluFlsCtlMsffCtlMacroWidth4
  port :cxi_ivt => [:ivt_lat, :din]
  port :l1clk => [:ivt_lat, :l1clk]
  port :ivt_lat_scanin => [:ivt_lat, :scan_in]
  port :siclk => [:ivt_lat, :siclk]
  port :soclk => [:ivt_lat, :soclk]
  port [:ivt_lat, :dout] => :ivt_lat_dout
  port [:ivt_lat, :scan_out] => :ivt_lat_scanout

  instance :ivt_flush_lat, TluFlsCtlMsffCtlMacroWidth4
  port :ivt_flush_in => [:ivt_flush_lat, :din]
  port :l1clk => [:ivt_flush_lat, :l1clk]
  port :ivt_flush_lat_wmr_scanin => [:ivt_flush_lat, :scan_in]
  port :spc_aclk_wmr => [:ivt_flush_lat, :siclk]
  port :soclk => [:ivt_flush_lat, :soclk]
  port [:ivt_flush_lat, :dout] => :ivt_flush_lat_dout
  port [:ivt_flush_lat, :scan_out] => :ivt_flush_lat_wmr_scanout

  instance :ivt_flush_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :ivt_flush_b_in => [:ivt_flush_b_lat, :din]
  port :l1clk => [:ivt_flush_b_lat, :l1clk]
  port :ivt_flush_b_lat_scanin => [:ivt_flush_b_lat, :scan_in]
  port :siclk => [:ivt_flush_b_lat, :siclk]
  port :soclk => [:ivt_flush_b_lat, :soclk]
  port [:ivt_flush_b_lat, :dout] => :ivt_flush_b
  port [:ivt_flush_b_lat, :scan_out] => :ivt_flush_b_lat_scanout

  instance :iln_exc_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :iln_exc_b_in => [:iln_exc_b_lat, :din]
  port :l1clk => [:iln_exc_b_lat, :l1clk]
  port :iln_exc_b_lat_scanin => [:iln_exc_b_lat, :scan_in]
  port :siclk => [:iln_exc_b_lat, :siclk]
  port :soclk => [:iln_exc_b_lat, :soclk]
  port [:iln_exc_b_lat, :dout] => :iln_exc_b
  port [:iln_exc_b_lat, :scan_out] => :iln_exc_b_lat_scanout

  instance :tlz_exc_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :tlz_exc_b_in => [:tlz_exc_b_lat, :din]
  port :l1clk => [:tlz_exc_b_lat, :l1clk]
  port :tlz_exc_b_lat_scanin => [:tlz_exc_b_lat, :scan_in]
  port :siclk => [:tlz_exc_b_lat, :siclk]
  port :soclk => [:tlz_exc_b_lat, :soclk]
  port [:tlz_exc_b_lat, :dout] => :tlz_exc_b
  port [:tlz_exc_b_lat, :scan_out] => :tlz_exc_b_lat_scanout

  instance :hst_exc_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :hst_exc_b_in => [:hst_exc_b_lat, :din]
  port :l1clk => [:hst_exc_b_lat, :l1clk]
  port :hst_exc_b_lat_scanin => [:hst_exc_b_lat, :scan_in]
  port :siclk => [:hst_exc_b_lat, :siclk]
  port :soclk => [:hst_exc_b_lat, :soclk]
  port [:hst_exc_b_lat, :dout] => :hst_exc_b
  port [:hst_exc_b_lat, :scan_out] => :hst_exc_b_lat_scanout

  instance :no_hold_disrupting_flush_lat, TluFlsCtlMsffCtlMacroWidth4
  port :no_hold_disrupting_flush_in => [:no_hold_disrupting_flush_lat, :din]
  port :l1clk => [:no_hold_disrupting_flush_lat, :l1clk]
  port :no_hold_disrupting_flush_lat_scanin => [:no_hold_disrupting_flush_lat, :scan_in]
  port :siclk => [:no_hold_disrupting_flush_lat, :siclk]
  port :soclk => [:no_hold_disrupting_flush_lat, :soclk]
  port [:no_hold_disrupting_flush_lat, :dout] => :no_hold_disrupting_flush_lat_dout
  port [:no_hold_disrupting_flush_lat, :scan_out] => :no_hold_disrupting_flush_lat_scanout

  instance :disrupting_flush_pending_tid_dec_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :disrupting_flush_pending_tid_dec_m => [:disrupting_flush_pending_tid_dec_b_lat, :din]
  port :l1clk => [:disrupting_flush_pending_tid_dec_b_lat, :l1clk]
  port :disrupting_flush_pending_tid_dec_b_lat_scanin => [:disrupting_flush_pending_tid_dec_b_lat, :scan_in]
  port :siclk => [:disrupting_flush_pending_tid_dec_b_lat, :siclk]
  port :soclk => [:disrupting_flush_pending_tid_dec_b_lat, :soclk]
  port [:disrupting_flush_pending_tid_dec_b_lat, :dout] => :disrupting_flush_pending_tid_dec_b
  port [:disrupting_flush_pending_tid_dec_b_lat, :scan_out] => :disrupting_flush_pending_tid_dec_b_lat_scanout

  instance :cdfpw_lat, TluFlsCtlMsffCtlMacroWidth4
  port :clear_disrupting_flush_pending_w_in => [:cdfpw_lat, :din]
  port :l1clk_pm1 => [:cdfpw_lat, :l1clk]
  port :cdfpw_lat_scanin => [:cdfpw_lat, :scan_in]
  port :siclk => [:cdfpw_lat, :siclk]
  port :soclk => [:cdfpw_lat, :soclk]
  port [:cdfpw_lat, :dout] => :cdfpw_lat_dout
  port [:cdfpw_lat, :scan_out] => :cdfpw_lat_scanout

  instance :disrupting_flush_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :disrupting_flush_w_in => [:disrupting_flush_w_lat, :din]
  port :l1clk_pm1 => [:disrupting_flush_w_lat, :l1clk]
  port :disrupting_flush_w_lat_scanin => [:disrupting_flush_w_lat, :scan_in]
  port :siclk => [:disrupting_flush_w_lat, :siclk]
  port :soclk => [:disrupting_flush_w_lat, :soclk]
  port [:disrupting_flush_w_lat, :dout] => :disrupting_flush_w
  port [:disrupting_flush_w_lat, :scan_out] => :disrupting_flush_w_lat_scanout

  instance :block_store_w_lat, TluFlsCtlMsffCtlMacroWidth4
  port :lsu_block_store_b => [:block_store_w_lat, :din]
  port :l1clk => [:block_store_w_lat, :l1clk]
  port :block_store_w_lat_scanin => [:block_store_w_lat, :scan_in]
  port :siclk => [:block_store_w_lat, :siclk]
  port :soclk => [:block_store_w_lat, :soclk]
  port [:block_store_w_lat, :dout] => :block_store_w_lat_dout
  port [:block_store_w_lat, :scan_out] => :block_store_w_lat_scanout

  instance :bsee_pending_lat, TluFlsCtlMsffCtlMacroWidth4
  port :bsee_pending_in => [:bsee_pending_lat, :din]
  port :l1clk => [:bsee_pending_lat, :l1clk]
  port :bsee_pending_lat_scanin => [:bsee_pending_lat, :scan_in]
  port :siclk => [:bsee_pending_lat, :siclk]
  port :soclk => [:bsee_pending_lat, :soclk]
  port [:bsee_pending_lat, :dout] => :bsee_pending_lat_dout
  port [:bsee_pending_lat, :scan_out] => :bsee_pending_lat_scanout

  instance :bsee_req_lat, TluFlsCtlMsffCtlMacroWidth4
  port :bsee_req_in => [:bsee_req_lat, :din]
  port :l1clk => [:bsee_req_lat, :l1clk]
  port :bsee_req_lat_scanin => [:bsee_req_lat, :scan_in]
  port :siclk => [:bsee_req_lat, :siclk]
  port :soclk => [:bsee_req_lat, :soclk]
  port [:bsee_req_lat, :dout] => :bsee_req_lat_dout
  port [:bsee_req_lat, :scan_out] => :bsee_req_lat_scanout

  instance :bsee_req_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :bsee_req_w_in => [:bsee_req_w_lat, :din]
  port :l1clk => [:bsee_req_w_lat, :l1clk]
  port :bsee_req_w_lat_scanin => [:bsee_req_w_lat, :scan_in]
  port :siclk => [:bsee_req_w_lat, :siclk]
  port :soclk => [:bsee_req_w_lat, :soclk]
  port [:bsee_req_w_lat, :dout] => :bsee_req_w
  port [:bsee_req_w_lat, :scan_out] => :bsee_req_w_lat_scanout

  instance :bsee_flush_b_lat, TluFlsCtlMsffCtlMacroWidth1
  port :bsee_flush_b_in => [:bsee_flush_b_lat, :din]
  port :l1clk => [:bsee_flush_b_lat, :l1clk]
  port :bsee_flush_b_lat_scanin => [:bsee_flush_b_lat, :scan_in]
  port :siclk => [:bsee_flush_b_lat, :siclk]
  port :soclk => [:bsee_flush_b_lat, :soclk]
  port [:bsee_flush_b_lat, :dout] => :bsee_flush_b
  port [:bsee_flush_b_lat, :scan_out] => :bsee_flush_b_lat_scanout

  instance :core_running_lat, TluFlsCtlMsffCtlMacroWidth4
  port :tcu_core_running => [:core_running_lat, :din]
  port :l1clk => [:core_running_lat, :l1clk]
  port :core_running_lat_scanin => [:core_running_lat, :scan_in]
  port :siclk => [:core_running_lat, :siclk]
  port :soclk => [:core_running_lat, :soclk]
  port [:core_running_lat, :dout] => :core_running_lat_dout
  port [:core_running_lat, :scan_out] => :core_running_lat_scanout

  instance :core_running_last_lat, TluFlsCtlMsffCtlMacroWidth4
  port :core_running => [:core_running_last_lat, :din]
  port :l1clk => [:core_running_last_lat, :l1clk]
  port :core_running_last_lat_scanin => [:core_running_last_lat, :scan_in]
  port :siclk => [:core_running_last_lat, :siclk]
  port :soclk => [:core_running_last_lat, :soclk]
  port [:core_running_last_lat, :dout] => :core_running_last_lat_dout
  port [:core_running_last_lat, :scan_out] => :core_running_last_lat_scanout

  instance :core_running_status_lat, TluFlsCtlMsffCtlMacroWidth4
  port :trl_core_running_status => [:core_running_status_lat, :din]
  port :l1clk => [:core_running_status_lat, :l1clk]
  port :core_running_status_lat_scanin => [:core_running_status_lat, :scan_in]
  port :siclk => [:core_running_status_lat, :siclk]
  port :soclk => [:core_running_status_lat, :soclk]
  port [:core_running_status_lat, :dout] => :core_running_status_lat_dout
  port [:core_running_status_lat, :scan_out] => :core_running_status_lat_scanout

  instance :idl_exc_lat, TluFlsCtlMsffCtlMacroWidth4
  port :idl_exc_in => [:idl_exc_lat, :din]
  port :l1clk => [:idl_exc_lat, :l1clk]
  port :idl_exc_lat_scanin => [:idl_exc_lat, :scan_in]
  port :siclk => [:idl_exc_lat, :siclk]
  port :soclk => [:idl_exc_lat, :soclk]
  port [:idl_exc_lat, :dout] => :idl_exc_lat_dout
  port [:idl_exc_lat, :scan_out] => :idl_exc_lat_scanout

  instance :idl_req_lat, TluFlsCtlMsffCtlMacroWidth1
  port :idl_req_in => [:idl_req_lat, :din]
  port :l1clk_pm1 => [:idl_req_lat, :l1clk]
  port :idl_req_lat_scanin => [:idl_req_lat, :scan_in]
  port :siclk => [:idl_req_lat, :siclk]
  port :soclk => [:idl_req_lat, :soclk]
  port [:idl_req_lat, :dout] => :idl_req
  port [:idl_req_lat, :scan_out] => :idl_req_lat_scanout

  instance :ssmode_lat, TluFlsCtlMsffCtlMacroWidth1
  port :tcu_ss_mode => [:ssmode_lat, :din]
  port :l1clk => [:ssmode_lat, :l1clk]
  port :ssmode_lat_scanin => [:ssmode_lat, :scan_in]
  port :siclk => [:ssmode_lat, :siclk]
  port :soclk => [:ssmode_lat, :soclk]
  port [:ssmode_lat, :dout] => :ssmode
  port [:ssmode_lat, :scan_out] => :ssmode_lat_scanout

  instance :domode_lat, TluFlsCtlMsffCtlMacroWidth1
  port :tcu_do_mode => [:domode_lat, :din]
  port :l1clk => [:domode_lat, :l1clk]
  port :domode_lat_scanin => [:domode_lat, :scan_in]
  port :siclk => [:domode_lat, :siclk]
  port :soclk => [:domode_lat, :soclk]
  port [:domode_lat, :dout] => :domode
  port [:domode_lat, :scan_out] => :domode_lat_scanout

  instance :ssreq_lat, TluFlsCtlMsffCtlMacroWidth1
  port :tcu_ss_request => [:ssreq_lat, :din]
  port :l1clk => [:ssreq_lat, :l1clk]
  port :ssreq_lat_scanin => [:ssreq_lat, :scan_in]
  port :siclk => [:ssreq_lat, :siclk]
  port :soclk => [:ssreq_lat, :soclk]
  port [:ssreq_lat, :dout] => :ssreq
  port [:ssreq_lat, :scan_out] => :ssreq_lat_scanout

  instance :ssr_req_lat, TluFlsCtlMsffCtlMacroWidth4
  port :ssr_req_in => [:ssr_req_lat, :din]
  port :l1clk => [:ssr_req_lat, :l1clk]
  port :ssr_req_lat_scanin => [:ssr_req_lat, :scan_in]
  port :siclk => [:ssr_req_lat, :siclk]
  port :soclk => [:ssr_req_lat, :soclk]
  port [:ssr_req_lat, :dout] => :ssr_req_lat_dout
  port [:ssr_req_lat, :scan_out] => :ssr_req_lat_scanout

  instance :ever_been_running_lat, TluFlsCtlMsffCtlMacroWidth4
  port :ever_been_running_in => [:ever_been_running_lat, :din]
  port :l1clk => [:ever_been_running_lat, :l1clk]
  port :ever_been_running_lat_scanin => [:ever_been_running_lat, :scan_in]
  port :siclk => [:ever_been_running_lat, :siclk]
  port :soclk => [:ever_been_running_lat, :soclk]
  port [:ever_been_running_lat, :dout] => :ever_been_running_lat_dout
  port [:ever_been_running_lat, :scan_out] => :ever_been_running_lat_scanout

  instance :por_req_lat, TluFlsCtlMsffCtlMacroWidth4
  port :por_req_vec_in => [:por_req_lat, :din]
  port :l1clk => [:por_req_lat, :l1clk]
  port :por_req_lat_scanin => [:por_req_lat, :scan_in]
  port :siclk => [:por_req_lat, :siclk]
  port :soclk => [:por_req_lat, :soclk]
  port [:por_req_lat, :dout] => :por_req_lat_dout
  port [:por_req_lat, :scan_out] => :por_req_lat_scanout

  instance :xir_req_lat, TluFlsCtlMsffCtlMacroWidth4
  port :xir_request_in => [:xir_req_lat, :din]
  port :l1clk => [:xir_req_lat, :l1clk]
  port :xir_req_lat_scanin => [:xir_req_lat, :scan_in]
  port :siclk => [:xir_req_lat, :siclk]
  port :soclk => [:xir_req_lat, :soclk]
  port [:xir_req_lat, :dout] => :xir_req_lat_dout
  port [:xir_req_lat, :scan_out] => :xir_req_lat_scanout

  instance :ftt_req_lat, TluFlsCtlMsffCtlMacroWidth4
  port :ftt_request_in => [:ftt_req_lat, :din]
  port :l1clk => [:ftt_req_lat, :l1clk]
  port :ftt_req_lat_scanin => [:ftt_req_lat, :scan_in]
  port :siclk => [:ftt_req_lat, :siclk]
  port :soclk => [:ftt_req_lat, :soclk]
  port [:ftt_req_lat, :dout] => :ftt_req_lat_dout
  port [:ftt_req_lat, :scan_out] => :ftt_req_lat_scanout

  instance :ade_req_lat, TluFlsCtlMsffCtlMacroWidth1
  port :ade_req_in => [:ade_req_lat, :din]
  port :l1clk_pm1 => [:ade_req_lat, :l1clk]
  port :ade_req_lat_scanin => [:ade_req_lat, :scan_in]
  port :siclk => [:ade_req_lat, :siclk]
  port :soclk => [:ade_req_lat, :soclk]
  port [:ade_req_lat, :dout] => :ade_req
  port [:ade_req_lat, :scan_out] => :ade_req_lat_scanout

  instance :eer_req_lat, TluFlsCtlMsffCtlMacroWidth1
  port :eer_req_in => [:eer_req_lat, :din]
  port :l1clk_pm1 => [:eer_req_lat, :l1clk]
  port :eer_req_lat_scanin => [:eer_req_lat, :scan_in]
  port :siclk => [:eer_req_lat, :siclk]
  port :soclk => [:eer_req_lat, :soclk]
  port [:eer_req_lat, :dout] => :eer_req
  port [:eer_req_lat, :scan_out] => :eer_req_lat_scanout

  instance :ivt_req_lat, TluFlsCtlMsffCtlMacroWidth1
  port :ivt_req_in => [:ivt_req_lat, :din]
  port :l1clk_pm1 => [:ivt_req_lat, :l1clk]
  port :ivt_req_lat_scanin => [:ivt_req_lat, :scan_in]
  port :siclk => [:ivt_req_lat, :siclk]
  port :soclk => [:ivt_req_lat, :soclk]
  port [:ivt_req_lat, :dout] => :ivt_req
  port [:ivt_req_lat, :scan_out] => :ivt_req_lat_scanout

  instance :ma_req_lat, TluFlsCtlMsffCtlMacroWidth1
  port :ma_req_in => [:ma_req_lat, :din]
  port :l1clk_pm1 => [:ma_req_lat, :l1clk]
  port :ma_req_lat_scanin => [:ma_req_lat, :scan_in]
  port :siclk => [:ma_req_lat, :siclk]
  port :soclk => [:ma_req_lat, :soclk]
  port [:ma_req_lat, :dout] => :ma_req
  port [:ma_req_lat, :scan_out] => :ma_req_lat_scanout

  instance :cwq_req_lat, TluFlsCtlMsffCtlMacroWidth1
  port :cwq_req_in => [:cwq_req_lat, :din]
  port :l1clk_pm1 => [:cwq_req_lat, :l1clk]
  port :cwq_req_lat_scanin => [:cwq_req_lat, :scan_in]
  port :siclk => [:cwq_req_lat, :siclk]
  port :soclk => [:cwq_req_lat, :soclk]
  port [:cwq_req_lat, :dout] => :cwq_req
  port [:cwq_req_lat, :scan_out] => :cwq_req_lat_scanout

  instance :mqr_req_lat, TluFlsCtlMsffCtlMacroWidth1
  port :mqr_req_in => [:mqr_req_lat, :din]
  port :l1clk_pm1 => [:mqr_req_lat, :l1clk]
  port :mqr_req_lat_scanin => [:mqr_req_lat, :scan_in]
  port :siclk => [:mqr_req_lat, :siclk]
  port :soclk => [:mqr_req_lat, :soclk]
  port [:mqr_req_lat, :dout] => :mqr_req
  port [:mqr_req_lat, :scan_out] => :mqr_req_lat_scanout

  instance :dqr_req_lat, TluFlsCtlMsffCtlMacroWidth1
  port :dqr_req_in => [:dqr_req_lat, :din]
  port :l1clk_pm1 => [:dqr_req_lat, :l1clk]
  port :dqr_req_lat_scanin => [:dqr_req_lat, :scan_in]
  port :siclk => [:dqr_req_lat, :siclk]
  port :soclk => [:dqr_req_lat, :soclk]
  port [:dqr_req_lat, :dout] => :dqr_req
  port [:dqr_req_lat, :scan_out] => :dqr_req_lat_scanout

  instance :rqr_req_lat, TluFlsCtlMsffCtlMacroWidth1
  port :rqr_req_in => [:rqr_req_lat, :din]
  port :l1clk_pm1 => [:rqr_req_lat, :l1clk]
  port :rqr_req_lat_scanin => [:rqr_req_lat, :scan_in]
  port :siclk => [:rqr_req_lat, :siclk]
  port :soclk => [:rqr_req_lat, :soclk]
  port [:rqr_req_lat, :dout] => :rqr_req
  port [:rqr_req_lat, :scan_out] => :rqr_req_lat_scanout

  instance :iln_req_lat, TluFlsCtlMsffCtlMacroWidth1
  port :iln_req_in => [:iln_req_lat, :din]
  port :l1clk_pm1 => [:iln_req_lat, :l1clk]
  port :iln_req_lat_scanin => [:iln_req_lat, :scan_in]
  port :siclk => [:iln_req_lat, :siclk]
  port :soclk => [:iln_req_lat, :soclk]
  port [:iln_req_lat, :dout] => :iln_req
  port [:iln_req_lat, :scan_out] => :iln_req_lat_scanout

  instance :hst_req_lat, TluFlsCtlMsffCtlMacroWidth1
  port :hst_req_in => [:hst_req_lat, :din]
  port :l1clk_pm1 => [:hst_req_lat, :l1clk]
  port :hst_req_lat_scanin => [:hst_req_lat, :scan_in]
  port :siclk => [:hst_req_lat, :siclk]
  port :soclk => [:hst_req_lat, :soclk]
  port [:hst_req_lat, :dout] => :hst_req
  port [:hst_req_lat, :scan_out] => :hst_req_lat_scanout

  instance :tlz_req_lat, TluFlsCtlMsffCtlMacroWidth4
  port :tlz_request_in => [:tlz_req_lat, :din]
  port :l1clk_pm1 => [:tlz_req_lat, :l1clk]
  port :tlz_req_lat_scanin => [:tlz_req_lat, :scan_in]
  port :siclk => [:tlz_req_lat, :siclk]
  port :soclk => [:tlz_req_lat, :soclk]
  port [:tlz_req_lat, :dout] => :tlz_req_lat_dout
  port [:tlz_req_lat, :scan_out] => :tlz_req_lat_scanout

  instance :ssc_req_lat, TluFlsCtlMsffCtlMacroWidth4
  port :ssc_req_in => [:ssc_req_lat, :din]
  port :l1clk => [:ssc_req_lat, :l1clk]
  port :ssc_req_lat_scanin => [:ssc_req_lat, :scan_in]
  port :siclk => [:ssc_req_lat, :siclk]
  port :soclk => [:ssc_req_lat, :soclk]
  port [:ssc_req_lat, :dout] => :ssc_req_lat_dout
  port [:ssc_req_lat, :scan_out] => :ssc_req_lat_scanout

  instance :disrupting_ssc_exc_lat, TluFlsCtlMsffCtlMacroWidth4
  port :disrupting_ssc_exc_in => [:disrupting_ssc_exc_lat, :din]
  port :l1clk => [:disrupting_ssc_exc_lat, :l1clk]
  port :disrupting_ssc_exc_lat_scanin => [:disrupting_ssc_exc_lat, :scan_in]
  port :siclk => [:disrupting_ssc_exc_lat, :siclk]
  port :soclk => [:disrupting_ssc_exc_lat, :soclk]
  port [:disrupting_ssc_exc_lat, :dout] => :disrupting_ssc_exc_lat_dout
  port [:disrupting_ssc_exc_lat, :scan_out] => :disrupting_ssc_exc_lat_scanout

  instance :hw_tw_enabled_lat, TluFlsCtlMsffCtlMacroWidth4
  port :mmu_hw_tw_enable => [:hw_tw_enabled_lat, :din]
  port :l1clk_pm1 => [:hw_tw_enabled_lat, :l1clk]
  port :hw_tw_enabled_lat_scanin => [:hw_tw_enabled_lat, :scan_in]
  port :siclk => [:hw_tw_enabled_lat, :siclk]
  port :soclk => [:hw_tw_enabled_lat, :soclk]
  port [:hw_tw_enabled_lat, :dout] => :hw_tw_enabled_lat_dout
  port [:hw_tw_enabled_lat, :scan_out] => :hw_tw_enabled_lat_scanout

  instance :load_i_tag_access_lat, TluFlsCtlMsffCtlMacroWidth1
  port :load_i_tag_access_in => [:load_i_tag_access_lat, :din]
  port :l1clk_pm1 => [:load_i_tag_access_lat, :l1clk]
  port :load_i_tag_access_lat_scanin => [:load_i_tag_access_lat, :scan_in]
  port :siclk => [:load_i_tag_access_lat, :siclk]
  port :soclk => [:load_i_tag_access_lat, :soclk]
  port [:load_i_tag_access_lat, :dout] => :load_i_tag_access_pre
  port [:load_i_tag_access_lat, :scan_out] => :load_i_tag_access_lat_scanout

  instance :load_d_tag_access_lat, TluFlsCtlMsffCtlMacroWidth1
  port :load_d_tag_access_in => [:load_d_tag_access_lat, :din]
  port :l1clk_pm1 => [:load_d_tag_access_lat, :l1clk]
  port :load_d_tag_access_lat_scanin => [:load_d_tag_access_lat, :scan_in]
  port :siclk => [:load_d_tag_access_lat, :siclk]
  port :soclk => [:load_d_tag_access_lat, :soclk]
  port [:load_d_tag_access_lat, :dout] => :load_d_tag_access
  port [:load_d_tag_access_lat, :scan_out] => :load_d_tag_access_lat_scanout

  instance :m103663_lat, TluFlsCtlMsffCtlMacroWidth4
  port :m103663_in => [:m103663_lat, :din]
  port :l1clk => [:m103663_lat, :l1clk]
  port :m103663_lat_scanin => [:m103663_lat, :scan_in]
  port :siclk => [:m103663_lat, :siclk]
  port :soclk => [:m103663_lat, :soclk]
  port [:m103663_lat, :dout] => :m103663_lat_dout
  port [:m103663_lat, :scan_out] => :m103663_lat_scanout

  instance :refetch_w_lat, TluFlsCtlMsffCtlMacroWidth1
  port :refetch_w_in => [:refetch_w_lat, :din]
  port :l1clk => [:refetch_w_lat, :l1clk]
  port :refetch_w_lat_scanin => [:refetch_w_lat, :scan_in]
  port :siclk => [:refetch_w_lat, :siclk]
  port :soclk => [:refetch_w_lat, :soclk]
  port [:refetch_w_lat, :dout] => :refetch_w
  port [:refetch_w_lat, :scan_out] => :refetch_w_lat_scanout

  instance :cwp_lat, TluFlsCtlMsffCtlMacroWidth12
  port :cwp_lat_din => [:cwp_lat, :din]
  port :l1clk => [:cwp_lat, :l1clk]
  port :cwp_lat_wmr_scanin => [:cwp_lat, :scan_in]
  port :spc_aclk_wmr => [:cwp_lat, :siclk]
  port :soclk => [:cwp_lat, :soclk]
  port [:cwp_lat, :dout] => :cwp_lat_dout
  port [:cwp_lat, :scan_out] => :cwp_lat_wmr_scanout

  instance :pc_valid_lat, TluFlsCtlMsffCtlMacroWidth4
  port :pc_valid_in => [:pc_valid_lat, :din]
  port :l1clk => [:pc_valid_lat, :l1clk]
  port :pc_valid_lat_scanin => [:pc_valid_lat, :scan_in]
  port :siclk => [:pc_valid_lat, :siclk]
  port :soclk => [:pc_valid_lat, :soclk]
  port [:pc_valid_lat, :dout] => :pc_valid_lat_dout
  port [:pc_valid_lat, :scan_out] => :pc_valid_lat_scanout

  instance :npc_valid_lat, TluFlsCtlMsffCtlMacroWidth4
  port :npc_valid_in => [:npc_valid_lat, :din]
  port :l1clk => [:npc_valid_lat, :l1clk]
  port :npc_valid_lat_scanin => [:npc_valid_lat, :scan_in]
  port :siclk => [:npc_valid_lat, :siclk]
  port :soclk => [:npc_valid_lat, :soclk]
  port [:npc_valid_lat, :dout] => :npc_valid_lat_dout
  port [:npc_valid_lat, :scan_out] => :npc_valid_lat_scanout

  instance :pc_is_npc_lat, TluFlsCtlMsffCtlMacroWidth4
  port :pc_is_npc_in => [:pc_is_npc_lat, :din]
  port :l1clk => [:pc_is_npc_lat, :l1clk]
  port :pc_is_npc_lat_scanin => [:pc_is_npc_lat, :scan_in]
  port :siclk => [:pc_is_npc_lat, :siclk]
  port :soclk => [:pc_is_npc_lat, :soclk]
  port [:pc_is_npc_lat, :dout] => :pc_is_npc_lat_dout
  port [:pc_is_npc_lat, :scan_out] => :pc_is_npc_lat_scanout

  instance :debug_event_lat, TluFlsCtlMsffCtlMacroWidth4
  port :pmu_tlu_debug_event => [:debug_event_lat, :din]
  port :l1clk => [:debug_event_lat, :l1clk]
  port :debug_event_lat_scanin => [:debug_event_lat, :scan_in]
  port :siclk => [:debug_event_lat, :siclk]
  port :soclk => [:debug_event_lat, :soclk]
  port [:debug_event_lat, :dout] => :debug_event_lat_dout
  port [:debug_event_lat, :scan_out] => :debug_event_lat_scanout

  instance :softstop_req_lat, TluFlsCtlMsffCtlMacroWidth1
  port :softstop_req_in => [:softstop_req_lat, :din]
  port :l1clk => [:softstop_req_lat, :l1clk]
  port :softstop_req_lat_scanin => [:softstop_req_lat, :scan_in]
  port :siclk => [:softstop_req_lat, :siclk]
  port :soclk => [:softstop_req_lat, :soclk]
  port [:softstop_req_lat, :dout] => :softstop_req
  port [:softstop_req_lat, :scan_out] => :softstop_req_lat_scanout

  instance :hardstop_req_lat, TluFlsCtlMsffCtlMacroWidth1
  port :hardstop_req_in => [:hardstop_req_lat, :din]
  port :l1clk => [:hardstop_req_lat, :l1clk]
  port :hardstop_req_lat_scanin => [:hardstop_req_lat, :scan_in]
  port :siclk => [:hardstop_req_lat, :siclk]
  port :soclk => [:hardstop_req_lat, :soclk]
  port [:hardstop_req_lat, :dout] => :hardstop_req
  port [:hardstop_req_lat, :scan_out] => :hardstop_req_lat_scanout

  instance :pulse_req_lat, TluFlsCtlMsffCtlMacroWidth1
  port :pulse_req_in => [:pulse_req_lat, :din]
  port :l1clk => [:pulse_req_lat, :l1clk]
  port :pulse_req_lat_scanin => [:pulse_req_lat, :scan_in]
  port :siclk => [:pulse_req_lat, :siclk]
  port :soclk => [:pulse_req_lat, :soclk]
  port [:pulse_req_lat, :dout] => :pulse_req
  port [:pulse_req_lat, :scan_out] => :pulse_req_lat_scanout

  instance :instr_cmt_grp_lat, TluFlsCtlMsffCtlMacroWidth2
  port :instr_cmt_grp_in => [:instr_cmt_grp_lat, :din]
  port :l1clk => [:instr_cmt_grp_lat, :l1clk]
  port :instr_cmt_grp_lat_scanin => [:instr_cmt_grp_lat, :scan_in]
  port :siclk => [:instr_cmt_grp_lat, :siclk]
  port :soclk => [:instr_cmt_grp_lat, :soclk]
  port [:instr_cmt_grp_lat, :dout] => :instr_cmt_grp_lat_dout
  port [:instr_cmt_grp_lat, :scan_out] => :instr_cmt_grp_lat_scanout

  instance :spare_15_0_lat, TluFlsCtlMsffCtlMacroScanreverse1Width16
  port :spare_15_0_lat_din => [:spare_15_0_lat, :din]
  port :l1clk => [:spare_15_0_lat, :l1clk]
  port :spares_scanin => [:spare_15_0_lat, :scan_in]
  port :siclk => [:spare_15_0_lat, :siclk]
  port :soclk => [:spare_15_0_lat, :soclk]
  port [:spare_15_0_lat, :dout] => :spare_15_0_lat_dout
  port [:spare_15_0_lat, :scan_out] => :spares_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    beat_two_b_in <= ((l_tlu_twocycle_b | (fgu_pdist_beat2_fx1 & fgu_inst_b)) & (~dec_flush_b))
    beat_two_b <= (pbeat_two_b & (~exc_for_w))
    l1en_b2w_in <= (((dec_inst_valid_m | pre_inst_valid_b) | (~lsu_tlu_pmen)) | beat_two_b)
    _fls_trl_l1en_1 = ((((((l1en_b2w.replicate(4) & tid_dec_w) | flush_gfb) | m_dae_req_w) | por_req) | res_req) | trap_flush)
    fls_trl_l1en <= (((_fls_trl_l1en_1 | pdist_ecc_w) | ssr_req) | multicycle_nns_to_npc_w)
    hpriv_bar_or_ie_in <= ((~tsd_hpstate_hpriv) | tsd_pstate_ie)
    hpriv_bar_or_ie_m <= ((phpriv_bar_or_ie & tid_dec_m) & dec_inst_valid_m.replicate(4))
    hpriv_bar_and_ie_in <= ((~tsd_hpstate_hpriv) & tsd_pstate_ie)
    tid_p <= cat((dec_raw_pick_p[2] | dec_raw_pick_p[1]), (dec_raw_pick_p[2] | dec_raw_pick_p[0]))
    tid_dec_d <= cat(
      (tid_d[1] & tid_d[0]), (tid_d[1] & (~tid_d[0])), ((~tid_d[1]) & tid_d[0]),
      ((~tid_d[1]) & (~tid_d[0]))
    )
    fls_tid_d <= tid_d
    fls_pstate_am_d_ <= reduce_or(((~tsd_pstate_am) & tid_dec_d))
    itlb_bypass_d <= reduce_or((itlb_bypass & tid_dec_d))
    tlu_itlb_bypass_e <= itlb_bypass_e
    l_tlu_twocycle_b_in <= ((lsu_tlu_twocycle_m & dec_inst_valid_m) & dec_lsu_inst_m)
    tid_m <= ((dec_tid_m & (~twocycle_inst_b).replicate(2)) | (tid_b & twocycle_inst_b.replicate(2)))
    tid_dec_m <= cat(
      (tid_m[1] & tid_m[0]), (tid_m[1] & (~tid_m[0])), ((~tid_m[1]) & tid_m[0]),
      ((~tid_m[1]) & (~tid_m[0]))
    )
    fls_tid_dec_b <= fast_tid_dec_b
    inst_valid_m <= dec_inst_valid_m
    tid_dec_b <= cat(
      (tid_b[1] & tid_b[0]), (tid_b[1] & (~tid_b[0])), ((~tid_b[1]) & tid_b[0]),
      ((~tid_b[1]) & (~tid_b[0]))
    )
    tl_eq_0_b <= reduce_or((tl_eq_0 & tid_dec_b))
    inst_valid_b <= (pre_inst_valid_b & (~flush_b))
    flush_b <= ((preflush_exu_b & exception_for_w) | bsee_flush_b)
    lsu_inst_m <= (((dec_lsu_inst_m & (~twocycle_inst_b)) & dec_inst_valid_m) | (lsu_inst_b & twocycle_inst_b))
    fls_dfd_lsu_inst_b <= (lsu_inst_b & pre_inst_valid_b)
    fgu_inst_m <= (dec_fgu_inst_m & dec_inst_valid_m)
    illegal_inst_b_in <= (dec_illegal_inst_m & (~dec_icache_perr_m))
    illegal_inst_b <= ((((pillegal_inst_b | (lsu_illegal_inst_b & lsu_inst_b)) | illegal_sir_b) | illegal_done_inst_b) | illegal_retry_inst_b)
    itlb_miss_m <= (dec_exc_m == lit(1, width: 5))
    ra_itlb_miss_m <= (dec_exc_m == lit(4, width: 5))
    itlb_priv_exc_m <= (dec_exc_m == lit(2, width: 5))
    itlb_nfo_exc_m <= (dec_exc_m == lit(17, width: 5))
    _i_l2_unde_m_2 = (((dec_exc_m == lit(15, width: 5)) | (dec_exc_m == lit(16, width: 5))) | (dec_exc_m == lit(23, width: 5)))
    i_l2_unde_m <= (_i_l2_unde_m_2 | (dec_exc_m == lit(24, width: 5)))
    i_oor_va_m <= (dec_exc_m == lit(3, width: 5))
    i_ra_oor_va_m <= (dec_exc_m == lit(19, width: 5))
    itlb_err_m <= (((dec_exc_m == lit(7, width: 5)) | (dec_exc_m == lit(31, width: 5))) | (dec_exc_m == lit(9, width: 5)))
    _pre_icache_exc_m_3 = (((((itlb_miss_m | ra_itlb_miss_m) | itlb_priv_exc_m) | itlb_nfo_exc_m) | i_oor_va_m) | i_ra_oor_va_m)
    pre_icache_exc_m <= (_pre_icache_exc_m_3 | itlb_err_m)
    _ic_err_m_4 = (((dec_exc_m == lit(10, width: 5)) | (dec_exc_m == lit(11, width: 5))) | (dec_exc_m == lit(12, width: 5)))
    ic_err_m <= (_ic_err_m_4 | (dec_icache_perr_m & (~pre_icache_exc_m)))
    done_inst_b_in <= ((dec_done_inst_m & (~dec_illegal_inst_m)) & (~dec_icache_perr_m))
    done_inst_b <= ((pdone_inst_b & (~tl_eq_0_b)) & (~priv_exc_b))
    illegal_done_inst_b <= ((pdone_inst_b & tl_eq_0_b) & (~priv_exc_b))
    retry_inst_b_in <= ((dec_retry_inst_m & (~dec_illegal_inst_m)) & (~dec_icache_perr_m))
    retry_inst_b <= ((pretry_inst_b & (~tl_eq_0_b)) & (~priv_exc_b))
    illegal_retry_inst_b <= ((pretry_inst_b & tl_eq_0_b) & (~priv_exc_b))
    sir_b_in <= ((dec_sir_inst_m & (~dec_illegal_inst_m)) & (~dec_icache_perr_m))
    in_hpriv_b <= reduce_or((tid_dec_b & hpstate_hpriv))
    sir_b <= (psir_b & in_hpriv_b)
    illegal_sir_b <= (psir_b & (~in_hpriv_b))
    hpriv_exc_b_in <= ((dec_hpriv_exc_m & (~dec_illegal_inst_m)) & (~dec_icache_perr_m))
    priv_exc_b_in <= (dec_priv_exc_m & (~dec_icache_perr_m))
    fpdisable_exc_b_in <= ((dec_fpdisable_exc_m & (~dec_illegal_inst_m)) & (~dec_icache_perr_m))
    e_cecc_b_in <= (exu_cecc_m & (dec_inst_valid_m | twocycle_inst_b))
    e_uecc_b_in <= (exu_uecc_m & (dec_inst_valid_m | twocycle_inst_b))
    fls_irf_cecc_b <= e_cecc_b
    fls_irf_uecc_b <= e_uecc_b
    misalign_b_in <= (((exu_misalign_m & (~exu_cecc_m)) & (~exu_uecc_m)) & dec_inst_valid_m)
    e_oor_va_b <= ((((pe_oor_va_b & (~e_cecc_b)) & (~e_uecc_b)) & pre_inst_valid_b) & (~pstate_am_b))
    e_tcc_b_in <= (((exu_tcc_m & (~exu_cecc_m)) & (~exu_uecc_m)) & dec_inst_valid_m)
    e_tof_b_in <= (((exu_tof_m & (~exu_cecc_m)) & (~exu_uecc_m)) & dec_inst_valid_m)
    e_fill_b_in <= (((exu_fill_m & (~exu_cecc_m)) & (~exu_uecc_m)) & dec_inst_valid_m)
    _br_exc_b_5 = ((((((pdec_exc_b | br_oor_va_b) | br_ra_oor_va_b) | misalign_b) | e_fill_b) | e_cecc_b) | e_uecc_b)
    br_exc_b <= ((((((_br_exc_b_5 | reduce_or(perf_trap_b)) | ibp_b) | iaw_b) | tct_b) | target_oor_b) | disrupting_flush_pending_tid_dec_b)
    br_taken_b_in <= ((dec_br_taken_m & dec_inst_valid_m) & (~dec_illegal_inst_m))
    br_taken_b <= (pre_br_taken_b & (~br_exc_b))
    annul_ds_b <= (pre_annul_ds_b & (~br_exc_b))
    ds_b <= (((((pre_ds_b & (~ibp_b)) & (~iaw_b)) & (~tct_b)) & (~target_oor_b)) & (~reduce_or(cat(perf_trap_b, disrupting_flush_pending_tid_dec_b))))
    perf_trap_m <= (((pmu_tlu_trap_m & tid_dec_m) & pil_mask_15) & dec_inst_valid_m.replicate(4))
    ibe_m <= reduce_or((tsd_hpstate_ibe & tid_dec_m))
    ibp_b_in <= (((((exu_ibp_m & ibe_m) & dec_inst_valid_m) & (~itlb_err_m)) & (~i_l2_unde_m)) & (~ic_err_m))
    itlb_va_pa_enabled <= reduce_or((((tid_dec_m & (~hpstate_hpriv)) & (~tsd_hpstate_red)) & immu_enable))
    iaw_exc_m_in <= reduce_and(pct_iaw_exc_e)
    iaw_b_in <= ((iaw_exc_m & itlb_va_pa_enabled) & dec_inst_valid_m)
    pstate_tct_m <= reduce_or((tid_dec_m & tsd_pstate_tct))
    _tct_b_in_b_6 = (((((dec_br_taken_m & (~exu_cecc_m)) & (~exu_uecc_m)) | dec_done_inst_m) | dec_retry_inst_m) & dec_inst_valid_m)
    tct_b_in_b <= (~((_tct_b_in_b_6 & (~dec_illegal_inst_m)) & pstate_tct_m))
    tct_b_in <= (~(tct_b_in_b | exu_fill_m))
    tct_b <= (ptct_b | (e_tcc_b & pstate_tct_b))
    cti_b_in <= ((dec_cti_inst_m | dec_done_inst_m) | dec_retry_inst_m)
    _twocycle_inst_b_7 = (((((l_tlu_twocycle_b & lsu_inst_b) & inst_valid_b) & (~disrupting_flush_b)) & (~e_cecc_b)) & (~e_uecc_b))
    twocycle_inst_b <= ((_twocycle_inst_b_7 & (~pmu_debug_exc_b)) & (~dec_flush_b))
    twocycle_inst_w <= (ptwocycle_inst_w & (~exc_for_w))
    tid_dec_w_in <= (dec_inst_valid_b & (~dec_flush_b).replicate(4))
    fls_tid_dec_w_in <= tid_dec_w_in
    fls_tid_dec_w <= tid_dec_w
    pstate_am_b_in <= reduce_or((tsd_pstate_am & tid_dec_m))
    fls_pstate_am_b_ <= (~pstate_am_b)
    fls_pstate_am_w_ <= (~pstate_am_w)
    _dec_two_tid_b_8 = cat(
      (tid_b[1] & tid_b[0]), (tid_b[1] & (~tid_b[0])), ((~tid_b[1]) & tid_b[0]),
      ((~tid_b[1]) & (~tid_b[0]))
    )
    dec_two_tid_b <= (_dec_two_tid_b_8 & (inst_valid_b | twocycle_inst_w).replicate(4))
    two_tid_dec_w_in <= (dec_two_tid_b & (~dec_flush_b).replicate(4))
    inst_valid_w <= (pre_inst_valid_w & (~d_flush_w))
    illegal_inst_w_in <= (illegal_inst_b & kill_exc_gt_6_lt_7_b_)
    itlb_miss_w_in <= ((itlb_miss_b & (~m103663_exc_b)) & kill_exc_lt_6_b_)
    ra_itlb_miss_w_in <= ((ra_itlb_miss_b & (~m103663_exc_b)) & kill_exc_lt_6_b_)
    itlb_priv_exc_w_in <= ((itlb_priv_exc_b & (~m103663_exc_b)) & kill_exc_lt_6_b_)
    itlb_nfo_exc_w_in <= ((itlb_nfo_exc_b & (~m103663_exc_b)) & kill_exc_lt_6_b_)
    i_l2_unde_w_in <= ((i_l2_unde_b & (~m103663_exc_b)) & kill_exc_lt_6_b_)
    i_oor_va_w_in <= ((i_oor_va_b | target_oor_va_b) & kill_exc_iar_irr_b_)
    i_ra_oor_va_w_in <= ((i_ra_oor_va_b | target_ra_oor_va_b) & kill_exc_iar_irr_b_)
    itlb_err_w_in <= ((itlb_err_b & (~m103663_exc_b)) & kill_exc_lt_6_b_)
    ic_err_w_in <= (((ic_err_b & (~itlb_err_b)) & (~m103663_exc_b)) & kill_exc_lt_6_b_)
    icp_req_in <= ic_err_w_in
    done_inst_w_in <= (done_inst_b & kill_exc_b_)
    retry_inst_w_in <= (retry_inst_b & kill_exc_b_)
    sir_w_in <= ((sir_b & (~dsc_req_in)) & (~target_oor_b))
    hpriv_exc_w_in <= (hpriv_exc_b & kill_exc_gt_6_lt_7_b_)
    priv_exc_w_in <= (((priv_exc_b & (~illegal_inst_b)) & (~hpriv_exc_b)) & kill_exc_ge_7_lt_11_b_)
    fpdisable_exc_w_in <= ((fpdisable_exc_b & (~(lsu_inst_b & lsu_illegal_inst_b))) & kill_exc_ge_7_lt_11_b_)
    tcc_w_in <= (e_tcc_b & kill_exc_b_)
    tof_w_in <= (e_tof_b & kill_exc_b_)
    kill_e_f_ecc_b <= (lsu_inst_b & lsu_illegal_inst_b)
    e_ecc_b <= (e_cecc_b | e_uecc_b)
    e_f_ecc_w_in <= (((e_ecc_b & (~kill_e_f_ecc_b)) & kill_exc_ge_7_lt_11_b_) | (((f_ecc_b & fgu_inst_b) & (~kill_e_f_ecc_b)) & kill_exc_ge_7_lt_11_b_))
    fls_kill_irf_ecc_w <= kill_e_f_ecc_w
    e_misalign_b <= ((misalign_b & (~fnn_b)) & (~fno_b))
    e_misalign_w_in <= (e_misalign_b & kill_exc_ge_7_lt_11_b_)
    br_real_b <= reduce_or((((~itlb_bypass) & (~immu_enable)) & tid_dec_b))
    br_bypass_b <= reduce_or((itlb_bypass & tid_dec_b))
    br_oor_va_b <= ((((((e_oor_va_b & pre_br_taken_b) & (~e_fill_b)) & (~misalign_b)) & (~tct_b)) & (~br_real_b)) & (~br_bypass_b))
    _ld_oor_va_b_9 = ((((e_oor_va_b & (~lsu_va_watchpoint_b)) & (~lsu_tlb_bypass_b)) & (~lsu_align_b)) & (~lsu_stdf_align_b))
    _ld_oor_va_b_10 = ((((_ld_oor_va_b_9 & (~lsu_lddf_align_b)) & (~lsu_priv_action_b)) & (~lsu_tlb_real_b)) & (~lsu_illegal_inst_b))
    ld_oor_va_b <= (((_ld_oor_va_b_10 & (~fpdisable_exc_b)) & lsu_inst_b) & ((~fgu_inst_b) | (~f_ecc_b)))
    br_oor_va_w_in <= (br_oor_va_b & kill_exc_ge_7_lt_11_b_)
    br_ld_oor_va_w_in <= ((br_oor_va_b | ld_oor_va_b) & kill_exc_ge_7_lt_11_b_)
    br_ra_oor_va_b <= (((((e_oor_va_b & pre_br_taken_b) & (~e_fill_b)) & (~misalign_b)) & (~tct_b)) & br_real_b)
    _ld_ra_oor_va_b_11 = ((((_ld_oor_va_b_9 & (~lsu_lddf_align_b)) & (~lsu_priv_action_b)) & (~lsu_illegal_inst_b)) & (~fpdisable_exc_b))
    ld_ra_oor_va_b <= (((_ld_ra_oor_va_b_11 & lsu_inst_b) & lsu_tlb_real_b) & ((~fgu_inst_b) | (~f_ecc_b)))
    br_ra_oor_va_w_in <= (br_ra_oor_va_b & kill_exc_ge_7_lt_11_b_)
    br_ld_ra_oor_va_w_in <= ((br_ra_oor_va_b | ld_ra_oor_va_b) & kill_exc_ge_7_lt_11_b_)
    target_oor_b <= ((((pc_oor_va_b & pre_inst_valid_b) & (~br_bypass_b)) & (~pstate_am_b)) & (~iaw_b))
    target_oor_va_b <= (target_oor_b & (~br_real_b))
    target_ra_oor_va_b <= (target_oor_b & br_real_b)
    snn_b <= (((exu_spill_b & exu_normal_b) & (~e_cecc_b)) & (~e_uecc_b))
    sno_b <= (((exu_spill_b & (~exu_normal_b)) & (~e_cecc_b)) & (~e_uecc_b))
    fnn_b <= (((e_fill_b & exu_normal_b) & (~e_cecc_b)) & (~e_uecc_b))
    fno_b <= (((e_fill_b & (~exu_normal_b)) & (~e_cecc_b)) & (~e_uecc_b))
    snn_w_in <= (snn_b & kill_exc_ge_7_lt_11_b_)
    sno_w_in <= (sno_b & kill_exc_ge_7_lt_11_b_)
    fnn_w_in <= (fnn_b & kill_exc_ge_7_lt_11_b_)
    fno_w_in <= (fno_b & kill_exc_ge_7_lt_11_b_)
    clw_b <= ((exu_cleanwin_b & (~e_cecc_b)) & (~e_uecc_b))
    clw_w_in <= (clw_b & kill_exc_ge_7_lt_11_b_)
    fls_lsu_inst_w <= (lsu_inst_w & pre_inst_valid_w)
    wstate3_b <= ((dec_inst_valid_b_3_3.replicate(3) & exu_wstate_b) | ((~dec_inst_valid_b_3_3).replicate(3) & wstate3_w))
    wstate2_b <= ((dec_inst_valid_b_2_2.replicate(3) & exu_wstate_b) | ((~dec_inst_valid_b_2_2).replicate(3) & wstate2_w))
    wstate1_b <= ((dec_inst_valid_b_1_1.replicate(3) & exu_wstate_b) | ((~dec_inst_valid_b_1_1).replicate(3) & wstate1_w))
    wstate0_b <= ((dec_inst_valid_b_0_0.replicate(3) & exu_wstate_b) | ((~dec_inst_valid_b_0_0).replicate(3) & wstate0_w))
    fls_wstate3 <= wstate3_w
    fls_wstate2 <= wstate2_w
    fls_wstate1 <= wstate1_w
    fls_wstate0 <= wstate0_w
    in_user_b <= reduce_or((tid_dec_b & (~(hpstate_hpriv | tsd_pstate_priv))))
    trap_number_b <= cat((exu_trap_number_b[7] & (~in_user_b)), exu_trap_number_b[6..0])
    trap_number_3_in <= ((tid_dec_w[3].replicate(8) & trap_number_w) | ((~tid_dec_w[3]).replicate(8) & trap_number_3))
    trap_number_2_in <= ((tid_dec_w[2].replicate(8) & trap_number_w) | ((~tid_dec_w[2]).replicate(8) & trap_number_2))
    trap_number_1_in <= ((tid_dec_w[1].replicate(8) & trap_number_w) | ((~tid_dec_w[1]).replicate(8) & trap_number_1))
    trap_number_0_in <= ((tid_dec_w[0].replicate(8) & trap_number_w) | ((~tid_dec_w[0]).replicate(8) & trap_number_0))
    fls_tcc_number_3 <= trap_number_3_in
    fls_tcc_number_2 <= trap_number_2_in
    fls_tcc_number_1 <= trap_number_1_in
    fls_tcc_number_0 <= trap_number_0_in
    _lddf_align_b_12 = (((((lsu_lddf_align_b & lsu_inst_b) & (~e_cecc_b)) & (~e_uecc_b)) & (~f_ecc_b)) & (~lsu_illegal_inst_b))
    lddf_align_b <= (_lddf_align_b_12 & (~fpdisable_exc_b))
    lddf_align_w_in <= (lddf_align_b & kill_exc_ge_7_lt_11_b_)
    _stdf_align_b_13 = (((((lsu_stdf_align_b & lsu_inst_b) & (~e_cecc_b)) & (~e_uecc_b)) & (~f_ecc_b)) & (~lsu_illegal_inst_b))
    stdf_align_b <= (_stdf_align_b_13 & (~fpdisable_exc_b))
    stdf_align_w_in <= (stdf_align_b & kill_exc_ge_7_lt_11_b_)
    _daccess_prot_b_14 = ((((lsu_daccess_prot_b & (~(e_oor_va_b & (~lsu_tlb_bypass_b)))) & (~lsu_align_b)) & (~e_cecc_b)) & (~e_uecc_b))
    _daccess_prot_b_15 = ((((_daccess_prot_b_14 & (~f_ecc_b)) & (~lsu_priv_action_b)) & (~lsu_stdf_align_b)) & (~lsu_lddf_align_b))
    _daccess_prot_b_16 = (((_daccess_prot_b_15 & (~lsu_va_watchpoint_b)) & (~lsu_dae_invalid_asi_b)) & (~lsu_dae_priv_viol_b))
    _daccess_prot_b_17 = ((((_daccess_prot_b_16 & (~lsu_dae_nc_page_b)) & (~lsu_dae_nfo_page_b)) & (~lsu_dae_so_page)) & (~dtlb_error_b))
    daccess_prot_b <= (((_daccess_prot_b_17 & lsu_inst_b) & (~lsu_illegal_inst_b)) & (~fpdisable_exc_b))
    daccess_prot_w_in <= (daccess_prot_b & kill_exc_b_)
    _priv_action_b_18 = (((((lsu_priv_action_b & (~lsu_align_b)) & (~e_cecc_b)) & (~e_uecc_b)) & (~f_ecc_b)) & (~lsu_stdf_align_b))
    priv_action_b <= ((((_priv_action_b_18 & (~lsu_lddf_align_b)) & lsu_inst_b) & (~lsu_illegal_inst_b)) & (~fpdisable_exc_b))
    priv_action_w_in <= (priv_action_b & kill_exc_ge_7_lt_11_b_)
    _va_watchpoint_b_19 = (((((lsu_va_watchpoint_b & (~lsu_tlb_bypass_b)) & (~lsu_align_b)) & (~e_cecc_b)) & (~e_uecc_b)) & (~f_ecc_b))
    _va_watchpoint_b_20 = ((((_va_watchpoint_b_19 & (~lsu_priv_action_b)) & (~lsu_stdf_align_b)) & (~lsu_lddf_align_b)) & (~lsu_illegal_inst_b))
    va_watchpoint_b <= ((_va_watchpoint_b_20 & (~fpdisable_exc_b)) & lsu_inst_b)
    va_watchpoint_w_in <= (va_watchpoint_b & kill_exc_ge_7_lt_11_b_)
    _pa_watchpoint_b_21 = (((lsu_pa_watchpoint_b & (~(e_oor_va_b & (~lsu_tlb_bypass_b)))) & lsu_tlb_miss_b_) & (~lsu_align_b))
    _pa_watchpoint_b_22 = (((((_pa_watchpoint_b_21 & (~e_cecc_b)) & (~e_uecc_b)) & (~f_ecc_b)) & (~lsu_priv_action_b)) & (~lsu_stdf_align_b))
    _pa_watchpoint_b_23 = (((_pa_watchpoint_b_22 & (~lsu_lddf_align_b)) & (~lsu_va_watchpoint_b)) & (~lsu_dae_invalid_asi_b))
    _pa_watchpoint_b_24 = (((_pa_watchpoint_b_23 & (~lsu_dae_priv_viol_b)) & (~lsu_dae_nc_page_b)) & (~lsu_dae_nfo_page_b))
    _pa_watchpoint_b_25 = ((((_pa_watchpoint_b_24 & (~lsu_dae_so_page)) & (~dtlb_error_b)) & (~lsu_daccess_prot_b)) & lsu_inst_b)
    pa_watchpoint_b <= ((_pa_watchpoint_b_25 & (~lsu_illegal_inst_b)) & (~fpdisable_exc_b))
    pa_watchpoint_w_in <= (pa_watchpoint_b & kill_exc_b_)
    _align_b_26 = (((((lsu_align_b & (~e_cecc_b)) & (~e_uecc_b)) & (~f_ecc_b)) & lsu_inst_b) & (~lsu_illegal_inst_b))
    align_b <= (_align_b_26 & (~fpdisable_exc_b))
    align_w_in <= (align_b & kill_exc_ge_7_lt_11_b_)
    _dtlb_miss_b_27 = (((((~lsu_tlb_miss_b_) & lsu_inst_b) & (~lsu_tlb_real_b)) & (~lsu_priv_action_b)) & (~lsu_align_b))
    _dtlb_miss_b_28 = (((((_dtlb_miss_b_27 & (~lsu_lddf_align_b)) & (~lsu_stdf_align_b)) & (~e_cecc_b)) & (~e_uecc_b)) & (~f_ecc_b))
    _dtlb_miss_b_29 = ((((_dtlb_miss_b_28 & (~e_oor_va_b)) & (~lsu_va_watchpoint_b)) & (~lsu_illegal_inst_b)) & (~fpdisable_exc_b))
    _dtlb_miss_b_30 = ((((_dtlb_miss_b_29 & (~lsu_dae_invalid_asi_b)) & (~perfmon_trap_b)) & (~ld_oor_va_b)) & (~ld_ra_oor_va_b))
    dtlb_miss_b <= (_dtlb_miss_b_30 & (~dtlb_error_b))
    dtlb_miss_w_in <= (dtlb_miss_b & kill_exc_b_)
    _ra_dtlb_miss_b_31 = (((((~lsu_tlb_miss_b_) & lsu_inst_b) & lsu_tlb_real_b) & (~lsu_priv_action_b)) & (~lsu_align_b))
    _ra_dtlb_miss_b_32 = ((((_ra_dtlb_miss_b_31 & (~lsu_lddf_align_b)) & (~lsu_stdf_align_b)) & (~e_cecc_b)) & (~e_uecc_b))
    _ra_dtlb_miss_b_33 = ((((_ra_dtlb_miss_b_32 & (~f_ecc_b)) & (~e_oor_va_b)) & (~lsu_va_watchpoint_b)) & (~lsu_illegal_inst_b))
    _ra_dtlb_miss_b_34 = ((((_ra_dtlb_miss_b_33 & (~fpdisable_exc_b)) & (~lsu_dae_invalid_asi_b)) & (~perfmon_trap_b)) & (~ld_oor_va_b))
    ra_dtlb_miss_b <= ((_ra_dtlb_miss_b_34 & (~ld_ra_oor_va_b)) & (~dtlb_error_b))
    ra_dtlb_miss_w_in <= (ra_dtlb_miss_b & kill_exc_b_)
    _dae_invalid_asi_b_35 = (((lsu_dae_invalid_asi_b & (~(e_oor_va_b & (~lsu_tlb_bypass_b)))) & (~lsu_align_b)) & (~lsu_lddf_align_b))
    _dae_invalid_asi_b_36 = (((((_dae_invalid_asi_b_35 & (~lsu_stdf_align_b)) & (~e_cecc_b)) & (~e_uecc_b)) & (~f_ecc_b)) & (~lsu_priv_action_b))
    _dae_invalid_asi_b_37 = (((_dae_invalid_asi_b_36 & (~lsu_va_watchpoint_b)) & (~lsu_illegal_inst_b)) & (~fpdisable_exc_b))
    dae_invalid_asi_b <= (_dae_invalid_asi_b_37 & lsu_inst_b)
    dae_invalid_asi_w_in <= (dae_invalid_asi_b & kill_exc_b_)
    _dae_nc_page_b_38 = (((lsu_dae_nc_page_b & (~(e_oor_va_b & (~lsu_tlb_bypass_b)))) & (~lsu_align_b)) & (~lsu_lddf_align_b))
    _dae_nc_page_b_39 = (((((_dae_nc_page_b_38 & (~lsu_stdf_align_b)) & (~e_cecc_b)) & (~e_uecc_b)) & (~f_ecc_b)) & (~lsu_dae_invalid_asi_b))
    _dae_nc_page_b_40 = (((_dae_nc_page_b_39 & (~lsu_dae_priv_viol_b)) & (~lsu_priv_action_b)) & (~lsu_va_watchpoint_b))
    dae_nc_page_b <= ((((_dae_nc_page_b_40 & (~lsu_illegal_inst_b)) & (~fpdisable_exc_b)) & (~dtlb_error_b)) & lsu_inst_b)
    dae_nc_page_w_in <= (dae_nc_page_b & kill_exc_b_)
    _dae_nfo_page_b_41 = (((lsu_dae_nfo_page_b & (~(e_oor_va_b & (~lsu_tlb_bypass_b)))) & (~lsu_align_b)) & (~lsu_lddf_align_b))
    _dae_nfo_page_b_42 = (((((_dae_nfo_page_b_41 & (~lsu_stdf_align_b)) & (~e_cecc_b)) & (~e_uecc_b)) & (~f_ecc_b)) & (~lsu_dae_invalid_asi_b))
    _dae_nfo_page_b_43 = ((((_dae_nfo_page_b_42 & (~lsu_dae_priv_viol_b)) & (~lsu_dae_nc_page_b)) & (~lsu_priv_action_b)) & (~lsu_va_watchpoint_b))
    dae_nfo_page_b <= ((((_dae_nfo_page_b_43 & (~lsu_illegal_inst_b)) & (~fpdisable_exc_b)) & (~dtlb_error_b)) & lsu_inst_b)
    dae_nfo_page_w_in <= (dae_nfo_page_b & kill_exc_b_)
    _dae_priv_viol_b_44 = (((lsu_dae_priv_viol_b & (~(e_oor_va_b & (~lsu_tlb_bypass_b)))) & (~lsu_align_b)) & (~lsu_lddf_align_b))
    _dae_priv_viol_b_45 = (((((_dae_priv_viol_b_44 & (~lsu_stdf_align_b)) & (~e_cecc_b)) & (~e_uecc_b)) & (~f_ecc_b)) & (~lsu_dae_invalid_asi_b))
    _dae_priv_viol_b_46 = (((_dae_priv_viol_b_45 & (~lsu_priv_action_b)) & (~lsu_va_watchpoint_b)) & (~lsu_illegal_inst_b))
    dae_priv_viol_b <= (((_dae_priv_viol_b_46 & (~fpdisable_exc_b)) & (~dtlb_error_b)) & lsu_inst_b)
    dae_priv_viol_w_in <= (dae_priv_viol_b & kill_exc_b_)
    _dae_so_page_b_47 = (((lsu_dae_so_page & (~(e_oor_va_b & (~lsu_tlb_bypass_b)))) & (~lsu_align_b)) & (~lsu_lddf_align_b))
    _dae_so_page_b_48 = (((((_dae_so_page_b_47 & (~lsu_stdf_align_b)) & (~e_cecc_b)) & (~e_uecc_b)) & (~f_ecc_b)) & (~lsu_dae_invalid_asi_b))
    _dae_so_page_b_49 = ((((_dae_so_page_b_48 & (~lsu_dae_priv_viol_b)) & (~lsu_dae_nc_page_b)) & (~lsu_priv_action_b)) & (~lsu_va_watchpoint_b))
    dae_so_page_b <= ((((_dae_so_page_b_49 & (~lsu_illegal_inst_b)) & (~fpdisable_exc_b)) & (~dtlb_error_b)) & lsu_inst_b)
    dae_so_page_w_in <= (dae_so_page_b & kill_exc_b_)
    _dtlb_error_b_50 = ((((lsu_dttp_err_b | lsu_dtmh_err_b) | lsu_dtdp_err_b) & (~lsu_dae_invalid_asi_b)) & (~(e_oor_va_b & (~lsu_tlb_bypass_b))))
    _dtlb_error_b_51 = ((((_dtlb_error_b_50 & (~lsu_align_b)) & (~lsu_lddf_align_b)) & (~lsu_stdf_align_b)) & (~e_cecc_b))
    _dtlb_error_b_52 = ((((_dtlb_error_b_51 & (~e_uecc_b)) & (~f_ecc_b)) & (~lsu_priv_action_b)) & (~lsu_va_watchpoint_b))
    dtlb_error_b <= (((_dtlb_error_b_52 & (~lsu_illegal_inst_b)) & (~fpdisable_exc_b)) & lsu_inst_b)
    dtlb_error_w_in <= (dtlb_error_b & kill_exc_b_)
    perfmon_trap_b <= ((lsu_perfmon_trap_b & pil_mask_15_b) & lsu_inst_b)
    _precise_perf_trap_b_53 = (((((perfmon_trap_b & (~tlz_exc_dec_b)) & (~dsc_req_in)) & (~por_req_in)) & (~xir_req_in)) & (~ftt_req_in))
    _precise_perf_trap_b_54 = (((_precise_perf_trap_b_53 & (~sir_b)) & (~lsu_pa_watchpoint_b)) & (~(e_oor_va_b & (~lsu_tlb_bypass_b))))
    _precise_perf_trap_b_55 = (((((_precise_perf_trap_b_54 & (~lsu_align_b)) & (~e_cecc_b)) & (~e_uecc_b)) & (~f_ecc_b)) & (~lsu_priv_action_b))
    _precise_perf_trap_b_56 = (((_precise_perf_trap_b_55 & (~lsu_stdf_align_b)) & (~lsu_lddf_align_b)) & (~lsu_va_watchpoint_b))
    _precise_perf_trap_b_57 = (((_precise_perf_trap_b_56 & (~lsu_dae_invalid_asi_b)) & (~lsu_dae_priv_viol_b)) & (~lsu_dae_nc_page_b))
    _precise_perf_trap_b_58 = ((((_precise_perf_trap_b_57 & (~lsu_dae_nfo_page_b)) & (~lsu_dae_so_page)) & (~dtlb_error_b)) & (~lsu_daccess_prot_b))
    _precise_perf_trap_b_59 = ((((_precise_perf_trap_b_58 & lsu_inst_b) & (~lsu_illegal_inst_b)) & (~fpdisable_exc_b)) & (~debug_exc_b))
    precise_perf_trap_b <= (_precise_perf_trap_b_59 & (~target_oor_b))
    pil_mask_15_b <= reduce_or((pil_mask_15 & tid_dec_b))
    tlz_exc_dec_b <= reduce_or((trl_tlz_exc & tid_dec_b))
    precise_perf_trap_w_in <= (precise_perf_trap_b & (~disrupting_flush_b))
    _perf_trap_w_in_60 = ((((reduce_or((perf_trap_b & (~trl_tlz_exc))) & (~dsc_req_in)) & (~por_req_in)) & (~xir_req_in)) & (~ftt_req_in))
    perf_trap_w_in <= (_perf_trap_w_in_60 & (~sir_b))
    _ibp_w_in_61 = ((((((ibp_b & (~ic_err_b)) & (~itlb_err_b)) & (~illegal_inst_b)) & (~hpriv_exc_b)) & (~sir_b)) & (~itlb_miss_b))
    _ibp_w_in_62 = (((((_ibp_w_in_61 & (~ra_itlb_miss_b)) & (~iaw_b)) & (~i_oor_va_b)) & (~i_ra_oor_va_b)) & (~target_oor_b))
    ibp_w_in <= ((((_ibp_w_in_62 & (~i_l2_unde_b)) & (~itlb_priv_exc_b)) & (~itlb_nfo_exc_b)) & kill_exc_lt_6_b_)
    iaw_w_in <= (iaw_b & kill_exc_iaw_b_)
    _tct_w_in_63 = (((((tct_b & kill_exc_ge_7_lt_11_b_) & (~e_misalign_w_in)) & (~align_w_in)) & (~br_oor_va_w_in)) & (~br_ra_oor_va_w_in))
    tct_w_in <= ((((_tct_w_in_63 & (~illegal_inst_w_in)) & (~hpriv_exc_w_in)) & (~priv_exc_w_in)) & (~ic_err_w_in))
    spec_enable <= reduce_or((l_spec_enable & tid_dec_b))
    f_predict_b <= ((((fgu_inst_b & fgu_predict_fx2) & (~fgu_cecc_fx2)) & (~fgu_uecc_fx2)) & spec_enable)
    f_predict_w_in <= (f_predict_b & kill_exc_b_)
    _pdist_beat2_fx2_in_64 = ((((fgu_pdist_beat2_fx1 & fgu_inst_b) & inst_valid_b) & (~disrupting_flush_b)) & (~pmu_debug_exc_b))
    pdist_beat2_fx2_in <= (_pdist_beat2_fx2_in_64 & (~dec_flush_b))
    f_ecc_b <= (fgu_inst_b & (fgu_cecc_fx2 | fgu_uecc_fx2))
    pdist_ecc_b <= (pdist_beat2_fx2 & (fgu_cecc_fx2 | fgu_uecc_fx2))
    pdist_ecc_w_in <= (pdist_ecc_b.replicate(4) & tid_dec_w)
    _m_asi_ecc_b_65 = cat(
      (mmu_asi_tid[1] & mmu_asi_tid[0]), (mmu_asi_tid[1] & (~mmu_asi_tid[0])),
      ((~mmu_asi_tid[1]) & mmu_asi_tid[0]), ((~mmu_asi_tid[1]) & (~mmu_asi_tid[0]))
    )
    m_asi_ecc_b <= (((mmu_asi_cecc | mmu_asi_uecc).replicate(4) & (mmu_asi_tid[2] == thread_group).replicate(4)) & _m_asi_ecc_b_65)
    _asi_ecc_b_66 = cat(
      (asi_ecc_tid[1] & asi_ecc_tid[0]), (asi_ecc_tid[1] & (~asi_ecc_tid[0])),
      ((~asi_ecc_tid[1]) & asi_ecc_tid[0]), ((~asi_ecc_tid[1]) & (~asi_ecc_tid[0]))
    )
    _asi_ecc_b_67 = (((asi_ece_exc | asi_eue_exc).replicate(4) & (asi_ecc_tid[2] == thread_group).replicate(4)) & _asi_ecc_b_66)
    asi_ecc_b <= ((m_asi_ecc_b | _asi_ecc_b_67) | tel_tsacu_exc)
    ime_b <= (mmu_i_eccerr & cat(mmu_thr3_err_type_b1, mmu_thr2_err_type_b1, mmu_thr1_err_type_b1, mmu_thr0_err_type_b1))
    dme_b <= (mmu_d_eccerr & cat(mmu_thr3_err_type_b1, mmu_thr2_err_type_b1, mmu_thr1_err_type_b1, mmu_thr0_err_type_b1))
    _m_dae_req_m_68 = cat(
      (mmu_dae_tid[1] & mmu_dae_tid[0]), (mmu_dae_tid[1] & (~mmu_dae_tid[0])),
      ((~mmu_dae_tid[1]) & mmu_dae_tid[0]), ((~mmu_dae_tid[1]) & (~mmu_dae_tid[0]))
    )
    m_dae_req_m <= ((mmu_dae_req.replicate(4) & (mmu_dae_tid[2] == thread_group).replicate(4)) & _m_dae_req_m_68)
    m_dae_req_b <= (pm_dae_req_b & (~m_asi_ecc_b))
    br_taken_not_annul_ds_w_in <= (br_taken_b & (~annul_ds_b))
    hold_nns_exc_w <= (((~tid_dec_w) | br_taken_not_annul_ds_w.replicate(4)) | lsu_block_store_b)
    clear_nns_exc_w <= (((~exc_for_w).replicate(4) & tid_dec_w) | multicycle_nns_to_npc_w)
    flush_not_tablewalk <= (((flush_ifu & (~iht_request)) & (~dht_request)) | hwtw_exception)
    _hwtw_exception_69 = ((((mmu_i_unauth_access | mmu_i_tsb_miss) | mmu_d_tsb_miss) | mmu_i_tte_outofrange) | mmu_d_tte_outofrange)
    hwtw_exception <= (((_hwtw_exception_69 | ime_b) | dme_b) | m_dae_req_b)
    nns_exc_in <= (trl_nns_exc | ((nns_exc & (hold_nns_exc_w | (~clear_nns_exc_w))) & (~flush_not_tablewalk)))
    tlu_retry_state <= (nns_exc | (ssmode | domode).replicate(4))
    sync_inst_b <= (lsu_sync_inst_b & lsu_inst_b)
    nns_to_pc_b <= ((nns_exc & ((br_taken_b & (~annul_ds_b)) & (~sync_inst_b)).replicate(4)) & tid_dec_valid_b)
    _nns_to_npc_b_70 = ((((~(br_taken_b & (~annul_ds_b))) & (~sync_inst_b)) & (~(fgu_pdist_beat2_fx1 & fgu_inst_b))) & (~l_tlu_twocycle_b))
    _nns_to_npc_b_71 = (((_nns_to_npc_b_70.replicate(4) & (~(lsu_block_store_b & bsee_req_in))) & tid_dec_valid_b) | multicycle_nns_to_npc_b)
    nns_to_npc_b <= (nns_exc & _nns_to_npc_b_71)
    multicycle_nns_to_npc_b <= (((tid_dec_w & (beat_two_b & (~bsee_req_w_in)).replicate(4)) & (~pdist_ecc_w_in)) | (((~lsu_block_store_b) & block_store_w) & (~bsee_req_in)))
    nns_to_pc_w <= (pnns_to_pc_w & clear_nns_exc_w)
    nns_to_npc_w <= (pnns_to_npc_w & clear_nns_exc_w)
    _same_thread_b_m_72 = (((tid_m == tid_b) & (pre_inst_valid_b | twocycle_inst_w)) | reduce_or((tid_dec_m & pbsee_pending_in)))
    _same_thread_b_m_73 = ((_same_thread_b_m_72 | reduce_or((tid_dec_m & bsee_pending))) | reduce_or((tid_dec_m & pdist_ecc_w_in)))
    same_thread_b_m <= (_same_thread_b_m_73 & inst_valid_m)
    itlb_exc_b <= (itlb_miss_b | ra_itlb_miss_b)
    dtlb_exc_b <= (~lsu_tlb_miss_b_)
    _pdec_exc_b_74 = ((((((i_l2_unde_b | i_oor_va_b) | i_ra_oor_va_b) | itlb_err_b) | ic_err_b) | pdone_inst_b) | pretry_inst_b)
    _pdec_exc_b_75 = (((((_pdec_exc_b_74 | itlb_exc_b) | itlb_priv_exc_b) | itlb_nfo_exc_b) | pillegal_inst_b) | psir_b)
    _pdec_exc_b_76 = (((((_pdec_exc_b_75 | hpriv_exc_b) | priv_exc_b) | fpdisable_exc_b) | pmu_debug_exc_b) | disrupting_flush_b)
    pdec_exc_b <= (_pdec_exc_b_76 & inst_valid_b)
    _dec_exc_b_77 = ((((((i_l2_unde_b | i_oor_va_b) | i_ra_oor_va_b) | itlb_err_b) | ic_err_b) | done_inst_b) | retry_inst_b)
    _dec_exc_b_78 = (((((_dec_exc_b_77 | itlb_exc_b) | itlb_priv_exc_b) | itlb_nfo_exc_b) | illegal_inst_b) | sir_b)
    _dec_exc_b_79 = (((((_dec_exc_b_78 | hpriv_exc_b) | priv_exc_b) | fpdisable_exc_b) | pmu_debug_exc_b) | disrupting_flush_b)
    dec_exc_b <= (_dec_exc_b_79 & inst_valid_b)
    _exu_exc_b_80 = (((((((e_tcc_b | e_tof_b) | e_cecc_b) | e_uecc_b) | misalign_b) | br_oor_va_b) | br_ra_oor_va_b) | ld_oor_va_b)
    exu_exc_b <= ((((_exu_exc_b_80 | ld_ra_oor_va_b) | exu_spill_b) | e_fill_b) | exu_cleanwin_b)
    _lsu_exc_b_81 = ((((lsu_align_b | dtlb_exc_b) | lsu_dae_invalid_asi_b) | lsu_dae_nc_page_b) | lsu_dae_nfo_page_b)
    _lsu_exc_b_82 = ((((_lsu_exc_b_81 | lsu_dae_priv_viol_b) | lsu_dae_so_page) | lsu_lddf_align_b) | lsu_stdf_align_b)
    _lsu_exc_b_83 = ((((_lsu_exc_b_82 | lsu_daccess_prot_b) | lsu_priv_action_b) | lsu_va_watchpoint_b) | lsu_pa_watchpoint_b)
    lsu_exc_b <= (((((_lsu_exc_b_83 | lsu_dttp_err_b) | lsu_dtdp_err_b) | lsu_dtmh_err_b) | perfmon_trap_b) & lsu_inst_b)
    fgu_exc_b <= (f_predict_b | ((fgu_cecc_fx2 | fgu_uecc_fx2) & fgu_inst_b))
    exc_for_w <= ((((dec_exc_w | exu_exc_w) | lsu_exc_w) | fgu_exc_w) & (inst_valid_w | beat_two_w))
    exception_for_w <= ((exc_for_w | bsee_req_w) | reduce_or((pdist_ecc_w & tid_dec_b)))
    trap_flush <= (ptrap_flush & (~domode).replicate(4))
    preflush_exu_m <= same_thread_b_m
    preflush_lsu_m <= (same_thread_b_m & dec_lsu_inst_m)
    preflush_fgu_m <= (same_thread_b_m & dec_fgu_inst_m)
    pmu_debug_exc_b <= (reduce_or(perf_trap_b) | debug_exc_b)
    debug_exc_b <= (((ibp_b | iaw_b) | tct_b) | target_oor_b)
    _tlu_flush_exu_b_84 = (((preflush_exu_b & exception_for_w) | (preflush_lsu_b & exception_for_w)) | disrupting_flush_b)
    tlu_flush_exu_b <= (_tlu_flush_exu_b_84 | pmu_debug_exc_b)
    flush_lsu_b <= (((preflush_lsu_b & exception_for_w) | (disrupting_flush_b & lsu_inst_b)) | (pmu_debug_exc_b & lsu_inst_b))
    flush_fgu_b <= (((preflush_fgu_b & exception_for_w) | (disrupting_flush_b & fgu_inst_b)) | (pmu_debug_exc_b & fgu_inst_b))
    fls_flush_lsu_b <= flush_lsu_b
    fls_flush_fgu_b <= flush_fgu_b
    tlu_flush_lsu_b <= (flush_lsu_b | flsx_flush_lsu_b)
    tlu_flush_fgu_b <= (flush_fgu_b | flsx_flush_fgu_b)
    sync_flush_ifu <= ((exc_for_w.replicate(4) & two_tid_dec_w) | trap_flush)
    flush_not_disrupting <= ((((flush_gfb | sync_flush_ifu) | m_dae_req_w) | bsee_req) | pdist_ecc_w)
    flush_ifu <= ((flush_not_disrupting | clear_disrupting_flush_pending_w) | (por_req & core_running))
    tlu_flush_ifu <= flush_ifu
    fls_flush <= flush_ifu
    _tlu_flush_pmu_b_85 = ((flush_b | reduce_or((clear_disrupting_flush_pending & (~perf_trap_b)))) | (debug_exc_b & (~reduce_or(perf_trap_b))))
    tlu_flush_pmu_b <= (_tlu_flush_pmu_b_85 | tlz_exc_b)
    tlu_flush_pmu_w <= ((exc_for_w & (~perf_trap_w)) & (~precise_perf_trap_w))
    _l_tid_dec_g_86 = cat(
      (lsu_tid_g[1] & lsu_tid_g[0]), (lsu_tid_g[1] & (~lsu_tid_g[0])),
      ((~lsu_tid_g[1]) & lsu_tid_g[0]), ((~lsu_tid_g[1]) & (~lsu_tid_g[0]))
    )
    l_tid_dec_g <= ((thread_group == lsu_tid_g[2]).replicate(4) & _l_tid_dec_g_86)
    _fpx_tid_dec_fb_87 = cat(
      (fgu_fpx_trap_tid_fw[1] & fgu_fpx_trap_tid_fw[0]),
      (fgu_fpx_trap_tid_fw[1] & (~fgu_fpx_trap_tid_fw[0])),
      ((~fgu_fpx_trap_tid_fw[1]) & fgu_fpx_trap_tid_fw[0]),
      ((~fgu_fpx_trap_tid_fw[1]) & (~fgu_fpx_trap_tid_fw[0]))
    )
    fpx_tid_dec_fb <= ((thread_group == fgu_fpx_trap_tid_fw[2]).replicate(4) & _fpx_tid_dec_fb_87)
    _fpd_tid_dec_fb_88 = cat(
      (fgu_fpd_trap_tid_fw[1] & fgu_fpd_trap_tid_fw[0]),
      (fgu_fpd_trap_tid_fw[1] & (~fgu_fpd_trap_tid_fw[0])),
      ((~fgu_fpd_trap_tid_fw[1]) & fgu_fpd_trap_tid_fw[0]),
      ((~fgu_fpd_trap_tid_fw[1]) & (~fgu_fpd_trap_tid_fw[0]))
    )
    fpd_tid_dec_fb <= ((thread_group == fgu_fpd_trap_tid_fw[2]).replicate(4) & _fpd_tid_dec_fb_88)
    _dcerr_tid_dec_g_89 = cat(
      (lsu_dcerr_tid_g[1] & lsu_dcerr_tid_g[0]), (lsu_dcerr_tid_g[1] & (~lsu_dcerr_tid_g[0])),
      ((~lsu_dcerr_tid_g[1]) & lsu_dcerr_tid_g[0]), ((~lsu_dcerr_tid_g[1]) & (~lsu_dcerr_tid_g[0]))
    )
    dcerr_tid_dec_g <= ((thread_group == lsu_dcerr_tid_g[2]).replicate(4) & _dcerr_tid_dec_g_89)
    l_l2_ecc_g <= ((lsu_dcl2u_err_g | lsu_dcl2nd_err_g).replicate(4) & dcerr_tid_dec_g)
    _l_sbdl_ecc_g_90 = cat(
      (lsu_stberr_tid_g[1] & lsu_stberr_tid_g[0]), (lsu_stberr_tid_g[1] & (~lsu_stberr_tid_g[0])),
      ((~lsu_stberr_tid_g[1]) & lsu_stberr_tid_g[0]),
      ((~lsu_stberr_tid_g[1]) & (~lsu_stberr_tid_g[0]))
    )
    l_sbdl_ecc_g <= (((lsu_sbdlc_err_g | lsu_sbdlu_err_g) & (thread_group == lsu_stberr_tid_g[2])).replicate(4) & _l_sbdl_ecc_g_90)
    priv_action_g <= (lsu_priv_action_g.replicate(4) & l_tid_dec_g)
    precise_perf_trap_g <= ((((lsu_perfmon_trap_g & (~lsu_dcl2u_err_g)) & (~lsu_dcl2nd_err_g)).replicate(4) & pil_mask_15) & dcerr_tid_dec_g)
    fpx_ieee_exc_fb <= (fgu_fpx_ieee_trap_fw.replicate(4) & fpx_tid_dec_fb)
    fpd_ieee_exc_fb <= (fgu_fpd_ieee_trap_fw.replicate(4) & fpd_tid_dec_fb)
    fpx_unfin_exc_fb <= (fgu_fpx_unfin_fw.replicate(4) & fpx_tid_dec_fb)
    fpd_unfin_exc_fb <= (fgu_fpd_unfin_fw.replicate(4) & fpd_tid_dec_fb)
    idiv0_exc_fb <= (fgu_fpd_idiv0_trap_fw.replicate(4) & fpx_tid_dec_fb)
    _flush_gfb_in_91 = (((((l_l2_ecc_g | priv_action_g) | precise_perf_trap_g) | l_sbdl_ecc_g) | fpx_ieee_exc_fb) | fpd_ieee_exc_fb)
    flush_gfb_in <= ((((_flush_gfb_in_91 | fpx_unfin_exc_fb) | fpd_unfin_exc_fb) | idiv0_exc_fb) | asi_ecc_b)
    ieee_exc_fb <= (fpx_ieee_exc_fb | fpd_ieee_exc_fb)
    unfin_fb <= (fpx_unfin_exc_fb | fpd_unfin_exc_fb)
    xir_flush_in <= (cxi_xir | (pre_xir_flush & (~(trl_trap_taken & trl_take_xir.replicate(4)))))
    xir_flush_m <= ((pre_xir_flush & tid_dec_m) & dec_inst_valid_m.replicate(4))
    xir_flush_b_in <= reduce_or(xir_flush_m)
    _desr_f_in_92 = ((((pre_desr_f & tid_dec_m) & dec_inst_valid_m.replicate(4)) | (desr_f & (~tid_dec_m))) | (desr_f & (~dec_inst_valid_m).replicate(4)))
    desr_f_in <= (dfd_fls_desr_f & _desr_f_in_92)
    eer_err_m <= ((((pre_desr_f & desr_f) & (~desr_s)) & tlu_ceter_dhcce) & hpriv_bar_or_ie_m)
    eer_err_b_in <= reduce_or(eer_err_m)
    ade_err_m <= ((((pre_desr_f & desr_f) & desr_s) & tlu_ceter_de) & hpriv_bar_or_ie_m)
    ade_err_b_in <= reduce_or(ade_err_m)
    _l_sbpp_in_93 = (((lsu_sbapp_err_g | lsu_sbdiou_err_g) & (thread_group == lsu_stberr_tid_g[2])).replicate(4) & _l_sbdl_ecc_g_90)
    l_sbpp_in <= (_l_sbpp_in_93 | (pre_l_sbpp & (~(trl_take_ftt.replicate(4) & trl_trap_taken))))
    l_sbpp_m <= ((pre_l_sbpp & tid_dec_m) & dec_inst_valid_m.replicate(4))
    l_sbpp_b_in <= reduce_or(l_sbpp_m)
    _ma_flush_in_94 = cat(
      (spu_tlu_ma_int_req[1] & spu_tlu_ma_int_req[0]),
      (spu_tlu_ma_int_req[1] & (~spu_tlu_ma_int_req[0])),
      ((~spu_tlu_ma_int_req[1]) & spu_tlu_ma_int_req[0]),
      ((~spu_tlu_ma_int_req[1]) & (~spu_tlu_ma_int_req[0]))
    )
    _ma_flush_in_95 = ((spu_tlu_ma_int_req[3] & (thread_group == spu_tlu_ma_int_req[2])).replicate(4) & _ma_flush_in_94)
    ma_flush_in <= (_ma_flush_in_95 | ((pre_ma_flush & (~(trl_take_sma.replicate(4) & trl_trap_taken))) & (~asi_clear_spu_trap_req)))
    ma_flush_m <= (pre_ma_flush & hpriv_bar_or_ie_m)
    ma_flush_b_in <= reduce_or(ma_flush_m)
    _cwq_flush_in_96 = cat(
      (spu_tlu_cwq_int_req[1] & spu_tlu_cwq_int_req[0]),
      (spu_tlu_cwq_int_req[1] & (~spu_tlu_cwq_int_req[0])),
      ((~spu_tlu_cwq_int_req[1]) & spu_tlu_cwq_int_req[0]),
      ((~spu_tlu_cwq_int_req[1]) & (~spu_tlu_cwq_int_req[0]))
    )
    _cwq_flush_in_97 = ((spu_tlu_cwq_int_req[3] & (thread_group == spu_tlu_cwq_int_req[2])).replicate(4) & _cwq_flush_in_96)
    cwq_flush_in <= (_cwq_flush_in_97 | ((pre_cwq_flush & (~(trl_take_cwq.replicate(4) & trl_trap_taken))) & (~asi_clear_spu_trap_req)))
    cwq_flush_m <= (pre_cwq_flush & hpriv_bar_or_ie_m)
    cwq_flush_b_in <= reduce_or(cwq_flush_m)
    tsa_tca_ecc_error <= (asi_ece_exc | asi_eue_exc)
    check_mqr_dqr_ <= (~(asi_check_qr_exc & (~trl_check_rqr).replicate(4)))
    check_mqr_dqr <= (~check_mqr_dqr_)
    check_rqr_ <= (~(asi_check_qr_exc & trl_check_rqr.replicate(4)))
    check_rqr <= (~check_rqr_)
    pmqr_exc_in <= ((((~tsd_mrqr_exc_) & (~tsa_tca_ecc_error)).replicate(4) & check_mqr_dqr) | (pmqr_exc & check_mqr_dqr_))
    mqr_exc_m <= ((pmqr_exc & hpriv_bar_and_ie) & (tid_dec_m & dec_inst_valid_m.replicate(4)))
    mqr_exc_b_in <= reduce_or(mqr_exc_m)
    pdqr_exc_in <= ((((~tsd_dqr_exc_) & (~tsa_tca_ecc_error)).replicate(4) & check_mqr_dqr) | (pdqr_exc & check_mqr_dqr_))
    dqr_exc_m <= ((pdqr_exc & hpriv_bar_and_ie) & (tid_dec_m & dec_inst_valid_m.replicate(4)))
    dqr_exc_b_in <= reduce_or(dqr_exc_m)
    prqr_exc_in <= ((((~tsd_mrqr_exc_) & (~tsa_tca_ecc_error)).replicate(4) & check_rqr) | (prqr_exc & check_rqr_))
    rqr_exc_m <= ((prqr_exc & hpriv_bar_and_ie) & (tid_dec_m & dec_inst_valid_m.replicate(4)))
    rqr_exc_b_in <= reduce_or(rqr_exc_m)
    ivt_flush_in <= (ivt_last | (pre_ivt_flush & (~asi_irl_cleared)))
    ivt_flush_m <= (pre_ivt_flush & hpriv_bar_or_ie_m)
    ivt_flush_b_in <= reduce_or(ivt_flush_m)
    iln_exc_m <= ((trl_iln_exc & tid_dec_m) & dec_inst_valid_m.replicate(4))
    iln_exc_b_in <= reduce_or(iln_exc_m)
    tlz_exc_m <= ((trl_tlz_exc & tid_dec_m) & dec_inst_valid_m.replicate(4))
    tlz_exc_b_in <= reduce_or(tlz_exc_m)
    hst_exc_m <= ((trl_hstick_match & tid_dec_m) & dec_inst_valid_m.replicate(4))
    hst_exc_b_in <= reduce_or(hst_exc_m)
    _no_hold_disrupting_flush_in_98 = ((((((xir_flush_m | l_sbpp_m) | iln_exc_m) | tlz_exc_m) | hst_exc_m) | ma_flush_m) | cwq_flush_m)
    _no_hold_disrupting_flush_in_99 = (((((_no_hold_disrupting_flush_in_98 | eer_err_m) | ade_err_m) | mqr_exc_m) | dqr_exc_m) | rqr_exc_m)
    no_hold_disrupting_flush_in <= (((_no_hold_disrupting_flush_in_99 | ivt_flush_m) | idl_exc_in) | disrupting_ssc_exc)
    disrupting_flush_pending <= no_hold_disrupting_flush
    disrupting_flush_pending_tid_dec_m <= reduce_or((no_hold_disrupting_flush_in & tid_dec_m))
    clear_disrupting_flush_pending <= ((disrupting_flush_pending & tid_dec_b) & pre_inst_valid_b.replicate(4))
    kill_pmu_debug_exc_b_ <= (~reduce_or(clear_disrupting_flush_pending))
    kill_exc_b_ <= ((kill_pmu_debug_exc_b_ & (~pmu_debug_exc_b)) & (~target_oor_b))
    kill_exc_ge_7_lt_11_b_ <= (kill_pmu_debug_exc_b_ & (~pmu_debug_exc_ge_7_lt_11_b))
    pmu_debug_exc_ge_7_lt_11_b <= (((reduce_or(perf_trap_b) | ibp_b) | iaw_b) | target_oor_b)
    kill_exc_gt_6_lt_7_b_ <= (kill_pmu_debug_exc_b_ & (~reduce_or(cat(perf_trap_b, iaw_b, target_oor_b))))
    kill_exc_lt_6_b_ <= (kill_pmu_debug_exc_b_ & (~reduce_or(cat(perf_trap_b, iaw_b, target_oor_b))))
    kill_exc_iar_irr_b_ <= (kill_pmu_debug_exc_b_ & (~reduce_or(cat(perf_trap_b, iaw_b))))
    kill_exc_iaw_b_ <= (kill_pmu_debug_exc_b_ & (~reduce_or(perf_trap_b)))
    disrupting_flush_b <= reduce_or(clear_disrupting_flush_pending)
    clear_disrupting_flush_pending_w_in <= (clear_disrupting_flush_pending & tid_dec_w_in)
    disrupting_flush_w_in <= reduce_or(cat((clear_disrupting_flush_pending & tid_dec_w_in), target_oor_b, refetch_b))
    fls_disrupting_flush_w <= disrupting_flush_w
    pbsee_pending_in <= ((lsu_block_store_b & (fgu_cecc_fx2 | fgu_uecc_fx2).replicate(4)) | (bsee_pending & lsu_block_store_b))
    bsee_pending_in <= (pbsee_pending_in & (~(tid_dec_m & inst_valid_m.replicate(4))))
    bsee_req_in <= (((pbsee_pending_in & tid_dec_m) & inst_valid_m.replicate(4)) | (((~lsu_block_store_b) & block_store_w) & bsee_pending))
    bsee_req_w_in <= reduce_or((bsee_req_in & tid_dec_m))
    bsee_flush_b_in <= reduce_or((tid_dec_m & bsee_req_in))
    fls_core_running <= core_running
    idl_exc_new <= (((~core_running) & core_running_last) & core_running_status)
    idl_exc_in <= (idl_exc_new | (idl_exc & core_running_status))
    idl_exc_b <= (reduce_or((idl_exc & tid_dec_b)) & pre_inst_valid_b)
    _idl_req_in_100 = (((((idl_exc_b & (~rqr_req_in)) & (~ade_req_in)) & (~eer_req_in)) & (~iln_req_in)) & (~dqr_req_in))
    _idl_req_in_101 = (((((_idl_req_in_100 & (~mqr_req_in)) & (~cwq_req_in)) & (~ma_req_in)) & (~ivt_req_in)) & (~tlz_req_in))
    _idl_req_in_102 = (((((_idl_req_in_101 & (~hst_req_in)) & (~ftt_req_in)) & (~xir_req_in)) & (~por_req_in)) & (~perf_trap_w_in))
    idl_req_in <= (_idl_req_in_102 & (~sir_w_in))
    res_exc <= ((((core_running & (~core_running_last)) & (~ssmode.replicate(4))) & ever_been_running) & (~core_running_status))
    res_req <= (res_exc & (~domode.replicate(4)))
    fls_ss_request <= (ssmode & ssreq)
    ssr_exc_forces_por <= (((ssmode & ssreq).replicate(4) & core_running) & (~ever_been_running))
    _ssr_exc_b_103 = (((ssmode & ssreq).replicate(4) & core_running) | ((domode & (~idl_req_in)).replicate(4) & ((por_exc | res_exc) | (ssc_req & tid_dec_w_in))))
    ssr_exc_b <= (_ssr_exc_b_103 | (ssmode.replicate(4) & idl_exc_new))
    ssr_req_in <= ssr_exc_b
    ever_been_running_in <= (core_running_last | ever_been_running)
    por_exc <= ((core_running & (~core_running_last)) & (~ever_been_running))
    por_req_vec_in <= ((por_exc & (~ssmode.replicate(4))) | ssr_exc_forces_por)
    por_req_in <= reduce_or((por_req_vec_in & clear_disrupting_flush_pending))
    xir_req_in <= (((xir_flush_b & (~dec_flush_b)) & (~dsc_req_in)) & (~por_req_in))
    xir_request_in <= ((xir_req_in.replicate(4) & clear_disrupting_flush_pending) & tid_dec_w_in)
    ftt_req_in <= (((((l_sbpp_b & (~dec_flush_b)) & (~sir_b)) & (~xir_req_in)) & (~dsc_req_in)) & (~por_req_in))
    ftt_request_in <= ((ftt_req_in.replicate(4) & clear_disrupting_flush_pending) & tid_dec_w_in)
    _ade_req_in_104 = (((((ade_err_b & (~dec_flush_b)) & (~iln_req_in)) & (~dqr_req_in)) & (~mqr_req_in)) & (~cwq_req_in))
    _ade_req_in_105 = (((((_ade_req_in_104 & (~ma_req_in)) & (~ivt_req_in)) & (~tlz_req_in)) & (~hst_req_in)) & (~ftt_req_in))
    ade_req_in <= (((((_ade_req_in_105 & (~sir_b)) & (~xir_req_in)) & (~dsc_req_in)) & (~por_req_in)) & (~perf_trap_w_in))
    _eer_req_in_106 = (((((eer_err_b & (~dec_flush_b)) & (~ade_req_in)) & (~iln_req_in)) & (~dqr_req_in)) & (~mqr_req_in))
    _eer_req_in_107 = (((((_eer_req_in_106 & (~cwq_req_in)) & (~ma_req_in)) & (~ivt_req_in)) & (~tlz_req_in)) & (~hst_req_in))
    _eer_req_in_108 = (((((_eer_req_in_107 & (~ftt_req_in)) & (~sir_b)) & (~xir_req_in)) & (~dsc_req_in)) & (~por_req_in))
    eer_req_in <= (_eer_req_in_108 & (~perf_trap_w_in))
    _ivt_req_in_109 = (((((ivt_flush_b & (~dec_flush_b)) & (~tlz_req_in)) & (~hst_req_in)) & (~ftt_req_in)) & (~sir_b))
    ivt_req_in <= ((((_ivt_req_in_109 & (~xir_req_in)) & (~dsc_req_in)) & (~por_req_in)) & (~perf_trap_w_in))
    _ma_req_in_110 = (((((ma_flush_b & (~dec_flush_b)) & (~ivt_req_in)) & (~tlz_req_in)) & (~hst_req_in)) & (~ftt_req_in))
    ma_req_in <= (((((_ma_req_in_110 & (~sir_b)) & (~xir_req_in)) & (~dsc_req_in)) & (~por_req_in)) & (~perf_trap_w_in))
    _cwq_req_in_111 = (((((cwq_flush_b & (~dec_flush_b)) & (~ma_req_in)) & (~ivt_req_in)) & (~tlz_req_in)) & (~hst_req_in))
    _cwq_req_in_112 = (((((_cwq_req_in_111 & (~ftt_req_in)) & (~sir_b)) & (~xir_req_in)) & (~dsc_req_in)) & (~por_req_in))
    cwq_req_in <= (_cwq_req_in_112 & (~perf_trap_w_in))
    _mqr_req_in_113 = (((((mqr_exc_b & (~dec_flush_b)) & (~cwq_req_in)) & (~ma_req_in)) & (~ivt_req_in)) & (~tlz_req_in))
    _mqr_req_in_114 = (((((_mqr_req_in_113 & (~hst_req_in)) & (~ftt_req_in)) & (~sir_b)) & (~xir_req_in)) & (~dsc_req_in))
    mqr_req_in <= ((_mqr_req_in_114 & (~por_req_in)) & (~perf_trap_w_in))
    _dqr_req_in_115 = (((((dqr_exc_b & (~dec_flush_b)) & (~mqr_req_in)) & (~cwq_req_in)) & (~ma_req_in)) & (~ivt_req_in))
    _dqr_req_in_116 = (((((_dqr_req_in_115 & (~tlz_req_in)) & (~hst_req_in)) & (~ftt_req_in)) & (~sir_b)) & (~xir_req_in))
    dqr_req_in <= (((_dqr_req_in_116 & (~dsc_req_in)) & (~por_req_in)) & (~perf_trap_w_in))
    _rqr_req_in_117 = (((((rqr_exc_b & (~dec_flush_b)) & (~iln_req_in)) & (~dqr_req_in)) & (~mqr_req_in)) & (~cwq_req_in))
    _rqr_req_in_118 = (((((_rqr_req_in_117 & (~ma_req_in)) & (~ivt_req_in)) & (~tlz_req_in)) & (~hst_req_in)) & (~ade_req_in))
    _rqr_req_in_119 = (((((_rqr_req_in_118 & (~eer_req_in)) & (~ftt_req_in)) & (~sir_b)) & (~xir_req_in)) & (~dsc_req_in))
    rqr_req_in <= ((_rqr_req_in_119 & (~por_req_in)) & (~perf_trap_w_in))
    _iln_req_in_120 = (((((iln_exc_b & (~dec_flush_b)) & (~dqr_req_in)) & (~mqr_req_in)) & (~cwq_req_in)) & (~ma_req_in))
    _iln_req_in_121 = (((((_iln_req_in_120 & (~ivt_req_in)) & (~tlz_req_in)) & (~hst_req_in)) & (~ftt_req_in)) & (~sir_b))
    iln_req_in <= ((((_iln_req_in_121 & (~xir_req_in)) & (~dsc_req_in)) & (~por_req_in)) & (~perf_trap_w_in))
    _hst_req_in_122 = ((((((hst_exc_b & (~dec_flush_b)) & (~tlz_req_in)) & (~ftt_req_in)) & (~sir_b)) & (~xir_req_in)) & (~dsc_req_in))
    hst_req_in <= ((_hst_req_in_122 & (~por_req_in)) & (~perf_trap_w_in))
    tlz_req_in <= ((((((tlz_exc_b & (~dec_flush_b)) & (~ftt_req_in)) & (~sir_b)) & (~xir_req_in)) & (~dsc_req_in)) & (~por_req_in))
    tlz_request_in <= ((tlz_req_in.replicate(4) & clear_disrupting_flush_pending) & tid_dec_w_in)
    _ssc_req_in_123 = ((((flush_gfb | m_dae_req_w) | (two_tid_dec_w & e_f_ecc_w.replicate(4))) | bsee_req) | pdist_ecc_w)
    ssc_req_in <= (((trl_ssc_exc | (_ssc_req_in_123 & domode.replicate(4))) | ssc_req) & (~(tid_dec_w & (~flush_ifu))))
    _disrupting_ssc_exc_in_124 = (((((flush_ifu & tid_dec_w) & (~disrupting_ssc_exc)) & (~idl_request)) & (~iht_request)) & (~dht_request))
    _disrupting_ssc_exc_in_125 = (((_disrupting_ssc_exc_in_124 | flush_gfb) | hwtw_exception) | (two_tid_dec_w & e_f_ecc_w.replicate(4)))
    _disrupting_ssc_exc_in_126 = (((_disrupting_ssc_exc_in_125 | bsee_req) | pdist_ecc_w) | (disrupting_ssc_exc & (~disrupting_ssc_req)))
    disrupting_ssc_exc_in <= (ssmode.replicate(4) & _disrupting_ssc_exc_in_126)
    dsc_req_in <= reduce_or((disrupting_ssc_exc & clear_disrupting_flush_pending))
    disrupting_ssc_req <= (((disrupting_ssc_exc & flush_ifu) & (~por_req)) & (~(((flush_gfb | m_dae_req_w) | bsee_req) | pdist_ecc_w)))
    fls_ssc_request <= (((ssc_req & tid_dec_w) & (~flush_ifu)) | disrupting_ssc_req)
    fls_ssr_request <= ssr_req
    fls_res_request <= res_req
    fls_nns_request <= (nns_to_pc_w & (~(domode | ssmode)).replicate(4))
    fls_por_request <= por_req
    fls_xir_request <= xir_request
    fls_tlz_request <= tlz_request
    fls_hst_request <= (hst_req.replicate(4) & clear_disrupting_flush_pending_w)
    fls_ivt_request <= (ivt_req.replicate(4) & clear_disrupting_flush_pending_w)
    fls_sma_request <= (ma_req.replicate(4) & clear_disrupting_flush_pending_w)
    fls_cwq_request <= (cwq_req.replicate(4) & clear_disrupting_flush_pending_w)
    fls_mqr_request <= (mqr_req.replicate(4) & clear_disrupting_flush_pending_w)
    fls_dqr_request <= (dqr_req.replicate(4) & clear_disrupting_flush_pending_w)
    fls_iln_request <= (iln_req.replicate(4) & clear_disrupting_flush_pending_w)
    fls_rqr_request <= (rqr_req.replicate(4) & clear_disrupting_flush_pending_w)
    fls_ade_request <= (ade_req.replicate(4) & clear_disrupting_flush_pending_w)
    idl_request <= (idl_req.replicate(4) & clear_disrupting_flush_pending_w)
    fls_idl_request <= idl_request
    fls_sir_request <= (sir_w.replicate(4) & tid_dec_w)
    hw_tw_disabled <= (~hw_tw_enabled)
    itm_request <= (itlb_miss_w.replicate(4) & tid_dec_w)
    fls_itm_request <= (itm_request & hw_tw_disabled)
    iht_request <= (itm_request & hw_tw_enabled)
    tlu_iht_request <= iht_request
    load_i_tag_access_in <= (((itlb_priv_exc_w_in | itlb_nfo_exc_w_in) | i_oor_va_w_in) | itlb_err_w_in)
    load_i_tag_access <= (itm_request | (load_i_tag_access_pre.replicate(4) & tid_dec_w))
    fls_iae_request <= (i_l2_unde_w.replicate(4) & tid_dec_w)
    ipe_request <= (((((e_f_ecc_w.replicate(4) & two_tid_dec_w) | bsee_req) | asi_ecc_w) | l_sbdl_ecc_w) | pdist_ecc_w)
    fls_ipe_request <= ipe_request
    fls_ipv_request <= itlb_priv_exc_w
    fls_inp_request <= itlb_nfo_exc_w
    fls_iar_request <= i_oor_va_w
    fls_irr_request <= i_ra_oor_va_w
    fls_mar_request <= br_ld_oor_va_w
    fls_mrr_request <= br_ld_ra_oor_va_w
    fls_pro_request <= priv_exc_w
    fls_ill_request <= (illegal_inst_w | hpriv_exc_w)
    fls_don_request <= done_inst_w
    fls_ret_request <= retry_inst_w
    fls_fpd_request <= fpdisable_exc_w
    fls_snn_request <= snn_w
    fls_sno_request <= sno_w
    fls_fnn_request <= fnn_w
    fls_fno_request <= fno_w
    fls_clw_request <= clw_w
    dtm_request <= (dtlb_miss_w.replicate(4) & tid_dec_w)
    fls_dtm_request <= (dtm_request & hw_tw_disabled)
    dht_request <= (dtm_request & hw_tw_enabled)
    tlu_dht_request <= dht_request
    _load_d_tag_access_in_127 = ((((dae_priv_viol_w_in | dae_nc_page_w_in) | dae_nfo_page_w_in) | dae_so_page_w_in) | daccess_prot_w_in)
    load_d_tag_access_in <= (_load_d_tag_access_in_127 | dtlb_error_w_in)
    tlu_load_d_tag_access <= (dtm_request | ((load_d_tag_access & (~l_real_w)).replicate(4) & tid_dec_w))
    fls_ldf_request <= lddf_align_w
    fls_stf_request <= stdf_align_w
    fls_dap_request <= daccess_prot_w
    vaw_request <= (va_watchpoint_w.replicate(4) & tid_dec_w)
    fls_vaw_request <= va_watchpoint_w
    iaw_request <= (iaw_w.replicate(4) & tid_dec_w)
    fls_iaw_request <= iaw_w
    paw_request <= (pa_watchpoint_w.replicate(4) & tid_dec_w)
    fls_paw_request <= pa_watchpoint_w
    fls_maa_request <= (align_w | e_misalign_w)
    fls_fpe_request <= f_predict_w
    fls_fei_request <= ieee_exc_fw
    fls_fof_request <= unfin_fw
    fls_pra_request <= ((priv_action_w.replicate(4) & tid_dec_w) | priv_action_g_w)
    fls_dia_request <= dae_invalid_asi_w
    fls_ups_request <= m_dae_req_w
    fls_dnc_request <= dae_nc_page_w
    fls_dnf_request <= dae_nfo_page_w
    fls_dpv_request <= dae_priv_viol_w
    fls_dso_request <= dae_so_page_w
    fls_tof_request <= tof_w
    fls_dbz_request <= idiv0_exc_fw
    fls_tcc_request <= tcc_w
    fls_dae_request <= l_l2_ecc_w
    irt_request <= (ra_itlb_miss_w.replicate(4) & tid_dec_w)
    i_real_w <= ((~itlb_bypass) & (~immu_enable))
    load_i_tag_access_r <= ((i_ra_oor_va_w.replicate(4) & tid_dec_w) | irt_request)
    tlu_load_i_tag_access_p <= ((load_i_tag_access & tl_eq_0) & (~i_real_w))
    tlu_load_i_tag_access_n <= (((load_i_tag_access & (~tl_eq_0)) | (load_i_tag_access & i_real_w)) | load_i_tag_access_r)
    fls_irt_request <= ra_itlb_miss_w
    drt_request <= (ra_dtlb_miss_w.replicate(4) & tid_dec_w)
    tlu_load_d_tag_access_r <= (drt_request | ((load_d_tag_access & l_real_w).replicate(4) & tid_dec_w))
    fls_drt_request <= ra_dtlb_miss_w
    fls_pmu_request <= (((perf_trap_w | precise_perf_trap_w).replicate(4) & tid_dec_w) | precise_perf_trap_g_w)
    pre_lsr_request <= ((nns_to_npc_w | trap_flush) & (~(domode | ssmode)).replicate(4))
    fls_lsr_request <= (~((~pre_lsr_request) | ipe_request))
    fls_ime_request <= (ime_w | (itlb_err_w.replicate(4) & tid_dec_w))
    fls_dme_request <= (dme_w | (dtlb_error_w.replicate(4) & tid_dec_w))
    fls_eer_request <= (eer_req.replicate(4) & clear_disrupting_flush_pending_w)
    fls_icp_request <= icp_req
    fls_ftt_request <= ftt_request
    ibp_request <= (ibp_w.replicate(4) & tid_dec_w)
    fls_ibp_request <= ibp_w
    tct_request <= (tct_w.replicate(4) & tid_dec_w)
    fls_tct_request <= tct_w
    fls_ref_request <= refetch_w
    fls_ipe_dme_request <= ((((e_f_ecc_w | dtlb_error_w) & reduce_or(two_tid_dec_w)) | reduce_or(bsee_req)) | reduce_or(pdist_ecc_w))
    _fls_load_dsfar_128 = (((((align_w | e_misalign_w) | dae_invalid_asi_w) | dae_priv_viol_w) | dae_nc_page_w) | dae_nfo_page_w)
    _fls_load_dsfar_129 = ((((_fls_load_dsfar_128 | dae_so_page_w) | br_ld_oor_va_w) | br_ld_ra_oor_va_w) | daccess_prot_w)
    _fls_load_dsfar_130 = ((((_fls_load_dsfar_129 | pa_watchpoint_w) | va_watchpoint_w) | lddf_align_w) | stdf_align_w).replicate(4)
    fls_load_dsfar <= (_fls_load_dsfar_130 & tid_dec_w)
    m103663_in <= ((tid_dec_w_in & (annul_ds_b & (~br_taken_b)).replicate(4)) | ((~tid_dec_w_in) & m103663))
    m103663_exc_b <= (reduce_or((m103663 & tid_dec_b)) & pre_inst_valid_b)
    _refetch_b_131 = (((((itlb_miss_b | ra_itlb_miss_b) | itlb_priv_exc_b) | itlb_nfo_exc_b) | i_l2_unde_b) | itlb_err_b)
    refetch_b <= (m103663_exc_b & (_refetch_b_131 | ic_err_b))
    refetch_w_in <= (refetch_b & kill_exc_lt_6_b_)
    cwp3_in <= ((flush_ifu[3].replicate(3) & exu_cwp3) | ((~flush_ifu[3]).replicate(3) & cwp3))
    cwp2_in <= ((flush_ifu[2].replicate(3) & exu_cwp2) | ((~flush_ifu[2]).replicate(3) & cwp2))
    cwp1_in <= ((flush_ifu[1].replicate(3) & exu_cwp1) | ((~flush_ifu[1]).replicate(3) & cwp1))
    cwp0_in <= ((flush_ifu[0].replicate(3) & exu_cwp0) | ((~flush_ifu[0]).replicate(3) & cwp0))
    fls_cwp3 <= cwp3
    fls_cwp2 <= cwp2
    fls_cwp1 <= cwp1
    fls_cwp0 <= cwp0
    tid_dec_valid_b <= (tid_dec_b & inst_valid_b.replicate(4))
    fls_pc_sel_npc <= ((pc_valid | (br_taken_b | annul_ds_b).replicate(4)) & tid_dec_valid_b)
    pc_sel_npc_plus_4 <= ((npc_valid & (br_taken_b | (annul_ds_b & (~ds_b))).replicate(4)) & tid_dec_valid_b)
    fls_pc_sel_npc_plus_4 <= pc_sel_npc_plus_4
    fls_npc_sel_npc_plus_4 <= (((npc_valid & (~annul_ds_b).replicate(4)) | annul_ds_b.replicate(4)) & tid_dec_valid_b)
    fls_npc_sel_npc_plus_8 <= ((npc_valid & (annul_ds_b & (~ds_b)).replicate(4)) & tid_dec_valid_b)
    fls_npc_sel_target <= (br_taken_b.replicate(4) & tid_dec_valid_b)
    prevent_valid <= ((((br_taken_b & (~annul_ds_b)) | disrupting_flush_b) | pmu_debug_exc_b) | refetch_b)
    inst_b <= (tid_dec_valid_b & (~dec_flush_b).replicate(4))
    pc_valid_in <= ((inst_b & (~prevent_valid.replicate(4))) | (((~inst_b) & pc_valid) & (~trl_invalidate_pc)))
    fls_pc_valid <= pc_valid
    npc_valid_in <= ((inst_b & (~prevent_valid.replicate(4))) | (((~inst_b) & npc_valid) & (~trl_invalidate_npc)))
    npc_is_valid <= (reduce_or((tid_dec_b & npc_valid)) & inst_valid_b)
    fls_npc_b_sel_npc <= (~npc_is_valid)
    pc_is_npc_in <= (((inst_b & (br_taken_b & (~annul_ds_b)).replicate(4)) | trl_invalidate_pc) | (pc_is_npc & (~inst_b)))
    fls_pc_is_npc <= reduce_or((pc_is_npc & tid_dec_d))
    sel_inst_cnt_m_1 <= reduce_or(((pc_is_npc & (~npc_valid)) & tid_dec_d))
    npc_plus_0 <= pre_npc_d
    npc_plus_1 <= (pre_npc_d + lit(1, width: 3)).resize(3)
    npc_plus_2 <= (pre_npc_d + lit(2, width: 3)).resize(3)
    npc_plus_3 <= (pre_npc_d + lit(3, width: 3)).resize(3)
    fls_npc_if_cnt_eq_1_d <= ((sel_inst_cnt_m_1.replicate(3) & npc_plus_0) | ((~sel_inst_cnt_m_1).replicate(3) & npc_plus_1))
    fls_npc_if_cnt_eq_2_d <= ((sel_inst_cnt_m_1.replicate(3) & npc_plus_1) | ((~sel_inst_cnt_m_1).replicate(3) & npc_plus_2))
    fls_npc_if_cnt_eq_3_d <= ((sel_inst_cnt_m_1.replicate(3) & npc_plus_2) | ((~sel_inst_cnt_m_1).replicate(3) & npc_plus_3))
    fls_pct_pc_en <= (trl_pc_sel_trap_pc | (tid_dec_b & pre_inst_valid_b.replicate(4)))
    fls_pct_npc_en <= (trl_fls_npc_en | (tid_dec_b & pre_inst_valid_b.replicate(4)))
    _softstop_req_in_132 = (((asi_decr[17..16] == lit(1, width: 2)).replicate(4) & ibp_request) | ((asi_decr[15..14] == lit(1, width: 2)).replicate(4) & iaw_request))
    _softstop_req_in_133 = ((_softstop_req_in_132 | ((asi_decr[13..12] == lit(1, width: 2)).replicate(4) & vaw_request)) | ((asi_decr[11..10] == lit(1, width: 2)).replicate(4) & paw_request))
    _softstop_req_in_134 = ((_softstop_req_in_133 | ((asi_decr[9..8] == lit(1, width: 2)).replicate(4) & tct_request)) | ((asi_decr[7..6] == lit(1, width: 2)).replicate(4) & ras_precise_error))
    _softstop_req_in_135 = (_softstop_req_in_134 | ((asi_decr[5..4] == lit(1, width: 2)).replicate(4) & ras_disrupting_error))
    _softstop_req_in_136 = (_softstop_req_in_135 | ((asi_decr[3..2] == lit(1, width: 2)).replicate(4) & ras_deferred_error))
    softstop_req_in <= reduce_or((_softstop_req_in_136 | ((asi_decr[1..0] == lit(1, width: 2)).replicate(4) & debug_event)))
    _hardstop_req_in_137 = (((asi_decr[17..16] == lit(2, width: 2)).replicate(4) & ibp_request) | ((asi_decr[15..14] == lit(2, width: 2)).replicate(4) & iaw_request))
    _hardstop_req_in_138 = ((_hardstop_req_in_137 | ((asi_decr[13..12] == lit(2, width: 2)).replicate(4) & vaw_request)) | ((asi_decr[11..10] == lit(2, width: 2)).replicate(4) & paw_request))
    _hardstop_req_in_139 = ((_hardstop_req_in_138 | ((asi_decr[9..8] == lit(2, width: 2)).replicate(4) & tct_request)) | ((asi_decr[7..6] == lit(2, width: 2)).replicate(4) & ras_precise_error))
    _hardstop_req_in_140 = (_hardstop_req_in_139 | ((asi_decr[5..4] == lit(2, width: 2)).replicate(4) & ras_disrupting_error))
    _hardstop_req_in_141 = (_hardstop_req_in_140 | ((asi_decr[3..2] == lit(2, width: 2)).replicate(4) & ras_deferred_error))
    hardstop_req_in <= reduce_or((_hardstop_req_in_141 | ((asi_decr[1..0] == lit(2, width: 2)).replicate(4) & debug_event)))
    _pulse_req_in_142 = (((asi_decr[17..16] == lit(3, width: 2)).replicate(4) & ibp_request) | ((asi_decr[15..14] == lit(3, width: 2)).replicate(4) & iaw_request))
    _pulse_req_in_143 = ((_pulse_req_in_142 | ((asi_decr[13..12] == lit(3, width: 2)).replicate(4) & vaw_request)) | ((asi_decr[11..10] == lit(3, width: 2)).replicate(4) & paw_request))
    _pulse_req_in_144 = ((_pulse_req_in_143 | ((asi_decr[9..8] == lit(3, width: 2)).replicate(4) & tct_request)) | ((asi_decr[7..6] == lit(3, width: 2)).replicate(4) & ras_precise_error))
    _pulse_req_in_145 = (_pulse_req_in_144 | ((asi_decr[5..4] == lit(3, width: 2)).replicate(4) & ras_disrupting_error))
    _pulse_req_in_146 = ((_pulse_req_in_145 | ((asi_decr[3..2] == lit(3, width: 2)).replicate(4) & ras_deferred_error)) | ((asi_decr[1..0] == lit(3, width: 2)).replicate(4) & debug_event))
    pulse_req_in <= reduce_or(_pulse_req_in_146)
    fls_spc_softstop_request <= softstop_req
    fls_spc_hardstop_request <= hardstop_req
    fls_spc_trigger_pulse <= pulse_req
    instr_cmt_grp_in <= ((inst_valid_w & (~reduce_or((flush_ifu & tid_dec_w)))).replicate(2) & cat((~cti_w), (cti_w | lsu_inst_w)))
    tlu_dbg_instr_cmt_grp <= instr_cmt_grp
    tlu_tag_access_tid_b <= tid_b
    _tlu_i_tag_access_b_147 = (((((itlb_miss_b | ra_itlb_miss_b) | itlb_priv_exc_b) | itlb_nfo_exc_b) | i_oor_va_b) | i_ra_oor_va_b)
    tlu_i_tag_access_b <= ((_tlu_i_tag_access_b_147 | itlb_err_b) | target_oor_b)
    tlu_d_tag_access_b <= lsu_inst_b
    _fls_ss_update_pc_w_148 = (((trl_shscanid[1] & trl_shscanid[0]) & tid_dec_w_in[3]) | ((trl_shscanid[1] & (~trl_shscanid[0])) & tid_dec_w_in[2]))
    _fls_ss_update_pc_w_149 = ((_fls_ss_update_pc_w_148 | (((~trl_shscanid[1]) & trl_shscanid[0]) & tid_dec_w_in[1])) | (((~trl_shscanid[1]) & (~trl_shscanid[0])) & tid_dec_w_in[0]))
    fls_ss_update_pc_w <= ((trl_shscanid[2] == thread_group) & _fls_ss_update_pc_w_149)
    m114419_nor3_0 <= (~((pre_xir_flush | pre_desr_f) | pre_l_sbpp))
    m114419_nor3_1 <= (~((pre_ma_flush | pre_cwq_flush) | pre_ivt_flush))
    m114419_nor3_2 <= (~(idl_exc | (ssmode | domode).replicate(4)))
    m114419_nand3_0 <= (~((m114419_nor3_0 & m114419_nor3_1) & m114419_nor3_2))
    m114419_inv_0 <= (~m114419_nand3_0)
    unhalt <= (~(trl_unhalt_ & m114419_inv_0))
    halted_in <= (~((~(halted | asi_halt)) | unhalt))
    tlu_halted <= halted
    beat_two_b_lat_scanin <= scan_in
    l1en_b2w_lat_scanin <= beat_two_b_lat_scanout
    hpstate_hpriv_lat_scanin <= l1en_b2w_lat_scanout
    hpriv_bar_or_ie_lat_scanin <= hpstate_hpriv_lat_scanout
    hpriv_bar_and_ie_lat_scanin <= hpriv_bar_or_ie_lat_scanout
    tid_dec_d_lat_scanin <= hpriv_bar_and_ie_lat_scanout
    itlb_bypass_lat_scanin <= tid_dec_d_lat_scanout
    itlb_bypass_e_lat_scanin <= itlb_bypass_lat_scanout
    l_tlu_twocycle_b_lat_scanin <= itlb_bypass_e_lat_scanout
    tid_b_lat_scanin <= l_tlu_twocycle_b_lat_scanout
    fast_tid_dec_b_lat_scanin <= tid_b_lat_scanout
    pre_inst_valid_b_lat_scanin <= fast_tid_dec_b_lat_scanout
    tl_eq_0_lat_scanin <= pre_inst_valid_b_lat_scanout
    lsu_inst_b_lat_scanin <= tl_eq_0_lat_scanout
    fgu_inst_b_lat_scanin <= lsu_inst_b_lat_scanout
    illegal_inst_b_lat_scanin <= fgu_inst_b_lat_scanout
    itlb_miss_b_lat_scanin <= illegal_inst_b_lat_scanout
    ra_itlb_miss_b_lat_scanin <= itlb_miss_b_lat_scanout
    itlb_priv_exc_b_lat_scanin <= ra_itlb_miss_b_lat_scanout
    itlb_nfo_exc_b_lat_scanin <= itlb_priv_exc_b_lat_scanout
    i_l2_unde_b_lat_scanin <= itlb_nfo_exc_b_lat_scanout
    i_oor_va_b_lat_scanin <= i_l2_unde_b_lat_scanout
    i_ra_oor_va_b_lat_scanin <= i_oor_va_b_lat_scanout
    itlb_err_b_lat_scanin <= i_ra_oor_va_b_lat_scanout
    ic_err_b_lat_scanin <= itlb_err_b_lat_scanout
    done_inst_b_lat_scanin <= ic_err_b_lat_scanout
    retry_inst_b_lat_scanin <= done_inst_b_lat_scanout
    sir_b_lat_scanin <= retry_inst_b_lat_scanout
    hpriv_exc_b_lat_scanin <= sir_b_lat_scanout
    priv_exc_b_lat_scanin <= hpriv_exc_b_lat_scanout
    fpdisable_exc_b_lat_scanin <= priv_exc_b_lat_scanout
    ecc_b_lat_scanin <= fpdisable_exc_b_lat_scanout
    misalign_b_lat_scanin <= ecc_b_lat_scanout
    e_oor_va_b_lat_scanin <= misalign_b_lat_scanout
    e_tcc_b_lat_scanin <= e_oor_va_b_lat_scanout
    e_tof_b_lat_scanin <= e_tcc_b_lat_scanout
    e_fill_b_lat_scanin <= e_tof_b_lat_scanout
    br_taken_b_lat_scanin <= e_fill_b_lat_scanout
    annul_ds_m_lat_scanin <= br_taken_b_lat_scanout
    ds_b_lat_scanin <= annul_ds_m_lat_scanout
    perf_trap_b_lat_scanin <= ds_b_lat_scanout
    pil_mask_15_lat_scanin <= perf_trap_b_lat_scanout
    ibp_b_lat_scanin <= pil_mask_15_lat_scanout
    iaw_exc_m_lat_scanin <= ibp_b_lat_scanout
    iaw_b_lat_scanin <= iaw_exc_m_lat_scanout
    pstate_tct_b_lat_scanin <= iaw_b_lat_scanout
    tct_b_lat_scanin <= pstate_tct_b_lat_scanout
    cti_b_lat_scanin <= tct_b_lat_scanout
    twocycle_inst_w_lat_scanin <= cti_b_lat_scanout
    d_flush_w_lat_scanin <= twocycle_inst_w_lat_scanout
    tid_dec_w_lat_scanin <= d_flush_w_lat_scanout
    pstate_am_b_lat_scanin <= tid_dec_w_lat_scanout
    pstate_am_w_lat_scanin <= pstate_am_b_lat_scanout
    two_tid_dec_w_lat_scanin <= pstate_am_w_lat_scanout
    inst_valid_w_lat_scanin <= two_tid_dec_w_lat_scanout
    illegal_inst_w_lat_scanin <= inst_valid_w_lat_scanout
    itlb_miss_w_lat_scanin <= illegal_inst_w_lat_scanout
    ra_itlb_miss_w_lat_scanin <= itlb_miss_w_lat_scanout
    itlb_priv_exc_w_lat_scanin <= ra_itlb_miss_w_lat_scanout
    itlb_nfo_exc_w_lat_scanin <= itlb_priv_exc_w_lat_scanout
    i_l2_err_w_lat_scanin <= itlb_nfo_exc_w_lat_scanout
    i_oor_va_w_lat_scanin <= i_l2_err_w_lat_scanout
    i_ra_oor_va_w_lat_scanin <= i_oor_va_w_lat_scanout
    itlb_err_w_lat_scanin <= i_ra_oor_va_w_lat_scanout
    ic_err_w_lat_scanin <= itlb_err_w_lat_scanout
    done_inst_w_lat_scanin <= ic_err_w_lat_scanout
    retry_inst_w_lat_scanin <= done_inst_w_lat_scanout
    sir_w_lat_scanin <= retry_inst_w_lat_scanout
    hpriv_exc_w_lat_scanin <= sir_w_lat_scanout
    priv_exc_w_lat_scanin <= hpriv_exc_w_lat_scanout
    fpdisable_exc_w_lat_scanin <= priv_exc_w_lat_scanout
    tcc_w_lat_scanin <= fpdisable_exc_w_lat_scanout
    tof_w_lat_scanin <= tcc_w_lat_scanout
    e_ecc_w_lat_scanin <= tof_w_lat_scanout
    kill_irf_ecc_w_lat_scanin <= e_ecc_w_lat_scanout
    e_misalign_w_lat_scanin <= kill_irf_ecc_w_lat_scanout
    immu_enable_lat_scanin <= e_misalign_w_lat_scanout
    br_ld_oor_va_w_lat_scanin <= immu_enable_lat_scanout
    br_ld_ra_oor_va_w_lat_scanin <= br_ld_oor_va_w_lat_scanout
    pc_oor_va_b_lat_scanin <= br_ld_ra_oor_va_w_lat_scanout
    snn_w_lat_scanin <= pc_oor_va_b_lat_scanout
    sno_w_lat_scanin <= snn_w_lat_scanout
    fnn_w_lat_scanin <= sno_w_lat_scanout
    fno_w_lat_scanin <= fnn_w_lat_scanout
    clw_w_lat_scanin <= fno_w_lat_scanout
    lsu_inst_w_lat_scanin <= clw_w_lat_scanout
    cti_w_lat_scanin <= lsu_inst_w_lat_scanout
    wstate3_w_lat_scanin <= cti_w_lat_scanout
    wstate2_w_lat_scanin <= wstate3_w_lat_scanout
    wstate1_w_lat_scanin <= wstate2_w_lat_scanout
    wstate0_w_lat_scanin <= wstate1_w_lat_scanout
    trap_number_w_lat_scanin <= wstate0_w_lat_scanout
    trap_number_3_lat_scanin <= trap_number_w_lat_scanout
    trap_number_2_lat_scanin <= trap_number_3_lat_scanout
    trap_number_1_lat_scanin <= trap_number_2_lat_scanout
    trap_number_0_lat_scanin <= trap_number_1_lat_scanout
    lddf_align_w_lat_scanin <= trap_number_0_lat_scanout
    stdf_align_w_lat_scanin <= lddf_align_w_lat_scanout
    daccess_prot_w_lat_scanin <= stdf_align_w_lat_scanout
    priv_action_w_lat_scanin <= daccess_prot_w_lat_scanout
    va_watchpoint_w_lat_scanin <= priv_action_w_lat_scanout
    pa_watchpoint_w_lat_scanin <= va_watchpoint_w_lat_scanout
    align_w_lat_scanin <= pa_watchpoint_w_lat_scanout
    dtlb_w_lat_scanin <= align_w_lat_scanout
    ra_dtlb_w_lat_scanin <= dtlb_w_lat_scanout
    l_real_w_lat_scanin <= ra_dtlb_w_lat_scanout
    dae_invalid_asi_w_lat_scanin <= l_real_w_lat_scanout
    dae_nc_page_w_lat_scanin <= dae_invalid_asi_w_lat_scanout
    dae_nfo_page_w_lat_scanin <= dae_nc_page_w_lat_scanout
    dae_priv_viol_w_lat_scanin <= dae_nfo_page_w_lat_scanout
    dae_so_page_w_lat_scanin <= dae_priv_viol_w_lat_scanout
    dtlb_error_w_lat_scanin <= dae_so_page_w_lat_scanout
    precise_perf_trap_w_lat_scanin <= dtlb_error_w_lat_scanout
    perf_trap_w_lat_scanin <= precise_perf_trap_w_lat_scanout
    ibp_w_lat_scanin <= perf_trap_w_lat_scanout
    iaw_w_lat_scanin <= ibp_w_lat_scanout
    tct_w_lat_scanin <= iaw_w_lat_scanout
    l_spec_enable_lat_scanin <= tct_w_lat_scanout
    f_predict_w_lat_scanin <= l_spec_enable_lat_scanout
    pdist_beat2_fx2_lat_scanin <= f_predict_w_lat_scanout
    f_cecc_w_lat_scanin <= pdist_beat2_fx2_lat_scanout
    f_uecc_w_lat_scanin <= f_cecc_w_lat_scanout
    pdist_ecc_w_lat_scanin <= f_uecc_w_lat_scanout
    asi_ecc_w_lat_scanin <= pdist_ecc_w_lat_scanout
    ime_w_lat_scanin <= asi_ecc_w_lat_scanout
    dme_w_lat_scanin <= ime_w_lat_scanout
    m_dae_req_b_lat_scanin <= dme_w_lat_scanout
    m_dae_req_w_lat_scanin <= m_dae_req_b_lat_scanout
    br_taken_not_annul_ds_w_lat_scanin <= m_dae_req_w_lat_scanout
    nns_exc_lat_scanin <= br_taken_not_annul_ds_w_lat_scanout
    nns_exc_w_lat_scanin <= nns_exc_lat_scanout
    exc_w_lat_scanin <= nns_exc_w_lat_scanout
    trap_flush_lat_scanin <= exc_w_lat_scanout
    preflush_b_lat_scanin <= trap_flush_lat_scanout
    flush_gfb_lat_scanin <= preflush_b_lat_scanout
    l_l2_ecc_w_lat_scanin <= flush_gfb_lat_scanout
    l_sbdl_ecc_w_lat_scanin <= l_l2_ecc_w_lat_scanout
    priv_action_g_w_lat_scanin <= l_sbdl_ecc_w_lat_scanout
    precise_perf_trap_g_w_lat_scanin <= priv_action_g_w_lat_scanout
    ieee_exc_fw_lat_scanin <= precise_perf_trap_g_w_lat_scanout
    unfin_fw_lat_scanin <= ieee_exc_fw_lat_scanout
    idiv0_exc_fw_lat_scanin <= unfin_fw_lat_scanout
    xir_flush_lat_scanin <= idiv0_exc_fw_lat_scanout
    xir_flush_b_lat_scanin <= xir_flush_lat_scanout
    pre_desr_f_lat_scanin <= xir_flush_b_lat_scanout
    desr_f_lat_scanin <= pre_desr_f_lat_scanout
    desr_s_lat_scanin <= desr_f_lat_scanout
    eer_err_b_lat_scanin <= desr_s_lat_scanout
    ade_err_b_lat_scanin <= eer_err_b_lat_scanout
    l_sbpp_lat_scanin <= ade_err_b_lat_scanout
    l_sbpp_b_lat_scanin <= l_sbpp_lat_scanout
    ma_flush_lat_scanin <= l_sbpp_b_lat_scanout
    ma_flush_b_lat_scanin <= ma_flush_lat_scanout
    cwq_flush_lat_scanin <= ma_flush_b_lat_scanout
    cwq_flush_b_lat_scanin <= cwq_flush_lat_scanout
    mqr_exc_b_lat_scanin <= cwq_flush_b_lat_scanout
    dqr_exc_b_lat_scanin <= mqr_exc_b_lat_scanout
    rqr_exc_b_lat_scanin <= dqr_exc_b_lat_scanout
    ivt_lat_scanin <= rqr_exc_b_lat_scanout
    ivt_flush_b_lat_scanin <= ivt_lat_scanout
    iln_exc_b_lat_scanin <= ivt_flush_b_lat_scanout
    tlz_exc_b_lat_scanin <= iln_exc_b_lat_scanout
    hst_exc_b_lat_scanin <= tlz_exc_b_lat_scanout
    no_hold_disrupting_flush_lat_scanin <= hst_exc_b_lat_scanout
    disrupting_flush_pending_tid_dec_b_lat_scanin <= no_hold_disrupting_flush_lat_scanout
    cdfpw_lat_scanin <= disrupting_flush_pending_tid_dec_b_lat_scanout
    disrupting_flush_w_lat_scanin <= cdfpw_lat_scanout
    block_store_w_lat_scanin <= disrupting_flush_w_lat_scanout
    bsee_pending_lat_scanin <= block_store_w_lat_scanout
    bsee_req_lat_scanin <= bsee_pending_lat_scanout
    bsee_req_w_lat_scanin <= bsee_req_lat_scanout
    bsee_flush_b_lat_scanin <= bsee_req_w_lat_scanout
    core_running_lat_scanin <= bsee_flush_b_lat_scanout
    core_running_last_lat_scanin <= core_running_lat_scanout
    core_running_status_lat_scanin <= core_running_last_lat_scanout
    idl_exc_lat_scanin <= core_running_status_lat_scanout
    idl_req_lat_scanin <= idl_exc_lat_scanout
    ssmode_lat_scanin <= idl_req_lat_scanout
    domode_lat_scanin <= ssmode_lat_scanout
    ssreq_lat_scanin <= domode_lat_scanout
    ssr_req_lat_scanin <= ssreq_lat_scanout
    ever_been_running_lat_scanin <= ssr_req_lat_scanout
    por_req_lat_scanin <= ever_been_running_lat_scanout
    xir_req_lat_scanin <= por_req_lat_scanout
    ftt_req_lat_scanin <= xir_req_lat_scanout
    ade_req_lat_scanin <= ftt_req_lat_scanout
    eer_req_lat_scanin <= ade_req_lat_scanout
    ivt_req_lat_scanin <= eer_req_lat_scanout
    ma_req_lat_scanin <= ivt_req_lat_scanout
    cwq_req_lat_scanin <= ma_req_lat_scanout
    mqr_req_lat_scanin <= cwq_req_lat_scanout
    dqr_req_lat_scanin <= mqr_req_lat_scanout
    rqr_req_lat_scanin <= dqr_req_lat_scanout
    iln_req_lat_scanin <= rqr_req_lat_scanout
    hst_req_lat_scanin <= iln_req_lat_scanout
    tlz_req_lat_scanin <= hst_req_lat_scanout
    ssc_req_lat_scanin <= tlz_req_lat_scanout
    disrupting_ssc_exc_lat_scanin <= ssc_req_lat_scanout
    hw_tw_enabled_lat_scanin <= disrupting_ssc_exc_lat_scanout
    load_i_tag_access_lat_scanin <= hw_tw_enabled_lat_scanout
    load_d_tag_access_lat_scanin <= load_i_tag_access_lat_scanout
    m103663_lat_scanin <= load_d_tag_access_lat_scanout
    refetch_w_lat_scanin <= m103663_lat_scanout
    pc_valid_lat_scanin <= refetch_w_lat_scanout
    npc_valid_lat_scanin <= pc_valid_lat_scanout
    pc_is_npc_lat_scanin <= npc_valid_lat_scanout
    debug_event_lat_scanin <= pc_is_npc_lat_scanout
    softstop_req_lat_scanin <= debug_event_lat_scanout
    hardstop_req_lat_scanin <= softstop_req_lat_scanout
    pulse_req_lat_scanin <= hardstop_req_lat_scanout
    instr_cmt_grp_lat_scanin <= pulse_req_lat_scanout
    spares_scanin <= instr_cmt_grp_lat_scanout
    scan_out <= spares_scanout
    pmqr_exc_lat_wmr_scanin <= wmr_scan_in
    pdqr_exc_lat_wmr_scanin <= pmqr_exc_lat_wmr_scanout
    prqr_exc_lat_wmr_scanin <= pdqr_exc_lat_wmr_scanout
    ivt_flush_lat_wmr_scanin <= prqr_exc_lat_wmr_scanout
    cwp_lat_wmr_scanin <= ivt_flush_lat_wmr_scanout
    wmr_scan_out <= cwp_lat_wmr_scanout
    beat_two_b_lat_din <= cat(beat_two_b_in, beat_two_b)
    beat_two_w <= beat_two_b_lat_dout[0]
    pbeat_two_b <= beat_two_b_lat_dout[1]
    clkgen_l1en <= lit(1, width: 1)
    hpstate_hpriv <= hpstate_hpriv_lat_dout
    phpriv_bar_or_ie <= hpriv_bar_or_ie_lat_dout
    hpriv_bar_and_ie <= hpriv_bar_and_ie_lat_dout
    tid_d <= tid_dec_d_lat_dout
    itlb_bypass <= itlb_bypass_lat_dout
    tid_b <= tid_b_lat_dout
    fast_tid_dec_b <= fast_tid_dec_b_lat_dout
    tl_eq_0 <= tl_eq_0_lat_dout
    ecc_b_lat_din <= cat(e_cecc_b_in, e_uecc_b_in)
    e_uecc_b <= ecc_b_lat_dout[0]
    e_cecc_b <= ecc_b_lat_dout[1]
    perf_trap_b <= perf_trap_b_lat_dout
    pil_mask_15 <= pil_mask_15_lat_dout
    tid_dec_w <= tid_dec_w_lat_dout
    two_tid_dec_w <= two_tid_dec_w_lat_dout
    immu_enable <= immu_enable_lat_dout
    pc_oor_va_b_lat_din <= cat(pct_pc_oor_va_e, pc_oor_va_m)
    pc_oor_va_b <= pc_oor_va_b_lat_dout[0]
    pc_oor_va_m <= pc_oor_va_b_lat_dout[1]
    wstate3_w <= wstate3_w_lat_dout
    wstate2_w <= wstate2_w_lat_dout
    wstate1_w <= wstate1_w_lat_dout
    wstate0_w <= wstate0_w_lat_dout
    trap_number_w <= trap_number_w_lat_dout
    trap_number_3 <= trap_number_3_lat_dout
    trap_number_2 <= trap_number_2_lat_dout
    trap_number_1 <= trap_number_1_lat_dout
    trap_number_0 <= trap_number_0_lat_dout
    l_spec_enable <= l_spec_enable_lat_dout
    pdist_ecc_w <= pdist_ecc_w_lat_dout
    asi_ecc_w <= asi_ecc_w_lat_dout
    ime_w <= ime_w_lat_dout
    dme_w <= dme_w_lat_dout
    pm_dae_req_b <= m_dae_req_b_lat_dout
    m_dae_req_w <= m_dae_req_w_lat_dout
    nns_exc <= nns_exc_lat_dout
    nns_exc_w_lat_din <= cat(nns_to_pc_b, nns_to_npc_b, multicycle_nns_to_npc_b)
    multicycle_nns_to_npc_w <= nns_exc_w_lat_dout[3..0]
    pnns_to_npc_w <= nns_exc_w_lat_dout[7..4]
    pnns_to_pc_w <= nns_exc_w_lat_dout[11..8]
    exc_w_lat_din <= cat(dec_exc_b, exu_exc_b, lsu_exc_b, fgu_exc_b)
    fgu_exc_w <= exc_w_lat_dout[0]
    lsu_exc_w <= exc_w_lat_dout[1]
    exu_exc_w <= exc_w_lat_dout[2]
    dec_exc_w <= exc_w_lat_dout[3]
    ptrap_flush <= trap_flush_lat_dout
    preflush_b_lat_din <= cat(preflush_exu_m, preflush_lsu_m, preflush_fgu_m)
    preflush_fgu_b <= preflush_b_lat_dout[0]
    preflush_lsu_b <= preflush_b_lat_dout[1]
    preflush_exu_b <= preflush_b_lat_dout[2]
    flush_gfb <= flush_gfb_lat_dout
    l_l2_ecc_w <= l_l2_ecc_w_lat_dout
    l_sbdl_ecc_w <= l_sbdl_ecc_w_lat_dout
    priv_action_g_w <= priv_action_g_w_lat_dout
    precise_perf_trap_g_w <= precise_perf_trap_g_w_lat_dout
    ieee_exc_fw <= ieee_exc_fw_lat_dout
    unfin_fw <= unfin_fw_lat_dout
    idiv0_exc_fw <= idiv0_exc_fw_lat_dout
    pre_xir_flush <= xir_flush_lat_dout
    pre_desr_f <= pre_desr_f_lat_dout
    desr_f <= desr_f_lat_dout
    desr_s <= desr_s_lat_dout
    pre_l_sbpp <= l_sbpp_lat_dout
    pre_ma_flush <= ma_flush_lat_dout
    pre_cwq_flush <= cwq_flush_lat_dout
    pmqr_exc <= pmqr_exc_lat_dout
    pdqr_exc <= pdqr_exc_lat_dout
    prqr_exc <= prqr_exc_lat_dout
    ivt_last <= ivt_lat_dout
    pre_ivt_flush <= ivt_flush_lat_dout
    no_hold_disrupting_flush <= no_hold_disrupting_flush_lat_dout
    clear_disrupting_flush_pending_w <= cdfpw_lat_dout
    block_store_w <= block_store_w_lat_dout
    bsee_pending <= bsee_pending_lat_dout
    bsee_req <= bsee_req_lat_dout
    core_running <= core_running_lat_dout
    core_running_last <= core_running_last_lat_dout
    core_running_status <= core_running_status_lat_dout
    idl_exc <= idl_exc_lat_dout
    ssr_req <= ssr_req_lat_dout
    ever_been_running <= ever_been_running_lat_dout
    por_req <= por_req_lat_dout
    xir_request <= xir_req_lat_dout
    ftt_request <= ftt_req_lat_dout
    tlz_request <= tlz_req_lat_dout
    ssc_req <= ssc_req_lat_dout
    disrupting_ssc_exc <= disrupting_ssc_exc_lat_dout
    hw_tw_enabled <= hw_tw_enabled_lat_dout
    m103663 <= m103663_lat_dout
    cwp_lat_din <= cat(cwp3_in, cwp2_in, cwp1_in, cwp0_in)
    cwp0 <= cwp_lat_dout[2..0]
    cwp1 <= cwp_lat_dout[5..3]
    cwp2 <= cwp_lat_dout[8..6]
    cwp3 <= cwp_lat_dout[11..9]
    pc_valid <= pc_valid_lat_dout
    npc_valid <= npc_valid_lat_dout
    pc_is_npc <= pc_is_npc_lat_dout
    debug_event <= debug_event_lat_dout
    instr_cmt_grp <= instr_cmt_grp_lat_dout
    spare_15_0_lat_din <= cat(
      lit(0, width: 1).replicate(6), halted_in[3], lit(0, width: 1), halted_in[0], lit(0, width: 1),
      halted_in[1], lit(0, width: 1), halted_in[2], lit(0, width: 1).replicate(3)
    )
    dec_inst_valid_b_0_0 <= (((~tid_b[1]) & (~tid_b[0])) & inst_valid_b)
    dec_inst_valid_b_1_1 <= (((~tid_b[1]) & tid_b[0]) & inst_valid_b)
    dec_inst_valid_b_2_2 <= ((tid_b[1] & (~tid_b[0])) & inst_valid_b)
    dec_inst_valid_b_3_3 <= ((tid_b[1] & tid_b[0]) & inst_valid_b)
    dec_inst_valid_b <= cat(dec_inst_valid_b_3_3, dec_inst_valid_b_2_2, dec_inst_valid_b_1_1, dec_inst_valid_b_0_0)
    _pre_npc_d_1_0_150 = ((((~tid_d[1]) & (~tid_d[0])).replicate(2) & pct_npc_0_w) | (((~tid_d[1]) & tid_d[0]).replicate(2) & pct_npc_1_w))
    pre_npc_d_1_0 <= ((_pre_npc_d_1_0_150 | ((tid_d[1] & (~tid_d[0])).replicate(2) & pct_npc_2_w)) | ((tid_d[1] & tid_d[0]).replicate(2) & pct_npc_3_w))
    pre_npc_d <= cat(lit(0, width: 1), pre_npc_d_1_0)
    unused_2_0 <= spare_15_0_lat_dout[2..0]
    unused_4_4 <= spare_15_0_lat_dout[4]
    unused_6_6 <= spare_15_0_lat_dout[6]
    unused_8_8 <= spare_15_0_lat_dout[8]
    unused_15_10 <= spare_15_0_lat_dout[15..10]
    unused <= cat(
      unused_15_10, lit(0, width: 1), unused_8_8, lit(0, width: 1), unused_6_6, lit(0, width: 1),
      unused_4_4, lit(0, width: 1), unused_2_0
    )
    halted_0_0 <= spare_15_0_lat_dout[7]
    halted_1_1 <= spare_15_0_lat_dout[5]
    halted_2_2 <= spare_15_0_lat_dout[3]
    halted_3_3 <= spare_15_0_lat_dout[9]
    halted <= cat(halted_3_3, halted_2_2, halted_1_1, halted_0_0)
  end
end
