# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_trl_ctl.v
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

# design/sys/iop/spc/tlu/rtl/tlu_trl_ctl.v:35 (fixed configuration)
class TluTrlCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_trl_ctl"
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
  input :tcu_shscanid, width: 3
  input :tcu_ss_mode
  input :tcu_do_mode
  input :thread_group
  input :mbi_run
  input :ftu_ifu_quiesce, width: 4
  input :pku_quiesce, width: 4
  input :exu_tlu_window_block
  input :lsu_stb_empty, width: 4
  input :fgu_fpx_ieee_trap_fw
  input :fgu_fpd_ieee_trap_fw
  input :fgu_fpx_unfin_fw
  input :fgu_fpd_unfin_fw
  input :fgu_fpd_idiv0_trap_fw
  input :fgu_fpx_trap_tid_fw, width: 3
  input :fgu_fpd_trap_tid_fw, width: 3
  input :mmu_write_itlb, width: 4
  input :mmu_reload_done, width: 4
  input :mmu_i_unauth_access, width: 4
  input :mmu_i_tsb_miss, width: 4
  input :mmu_d_tsb_miss, width: 4
  input :mmu_i_tte_outofrange, width: 4
  input :mmu_d_tte_outofrange, width: 4
  input :spu_pmu_ma_busy
  input :spu_tlu_cwq_busy
  input :spu_tlu_ma_int_req, width: 3
  input :fls_wstate0, width: 3
  input :fls_wstate1, width: 3
  input :fls_wstate2, width: 3
  input :fls_wstate3, width: 3
  input :fls_tcc_number_0, width: 8
  input :fls_tcc_number_1, width: 8
  input :fls_tcc_number_2, width: 8
  input :fls_tcc_number_3, width: 8
  input :fls_tid_d, width: 2
  input :fls_tid_dec_w_in, width: 4
  input :fls_por_request, width: 4
  input :fls_xir_request, width: 4
  input :fls_ivt_request, width: 4
  input :fls_sir_request, width: 4
  input :fls_itm_request, width: 4
  input :fls_iln_request, width: 4
  input :fls_hst_request, width: 4
  input :fls_tlz_request, width: 4
  input :fls_sma_request, width: 4
  input :fls_cwq_request, width: 4
  input :fls_ade_request, width: 4
  input :fls_iae_request, width: 4
  input :fls_ipe_request, width: 4
  input :fls_ipv_request
  input :fls_inp_request
  input :fls_iar_request
  input :fls_irr_request
  input :fls_mar_request
  input :fls_mrr_request
  input :fls_pro_request
  input :fls_ill_request
  input :fls_don_request
  input :fls_ret_request
  input :fls_fpd_request
  input :fls_snn_request
  input :fls_sno_request
  input :fls_fnn_request
  input :fls_fno_request
  input :fls_clw_request
  input :fls_dtm_request, width: 4
  input :fls_ldf_request
  input :fls_stf_request
  input :fls_dap_request
  input :fls_vaw_request
  input :fls_iaw_request
  input :fls_paw_request
  input :fls_maa_request
  input :fls_fpe_request
  input :fls_fei_request, width: 4
  input :fls_fof_request, width: 4
  input :fls_pra_request, width: 4
  input :fls_dia_request
  input :fls_ups_request, width: 4
  input :fls_dpv_request
  input :fls_dnc_request
  input :fls_dnf_request
  input :fls_dso_request
  input :fls_tof_request
  input :fls_dbz_request, width: 4
  input :fls_tcc_request
  input :fls_dae_request, width: 4
  input :fls_lsr_request, width: 4
  input :fls_irt_request
  input :fls_drt_request
  input :fls_pmu_request, width: 4
  input :fls_mqr_request, width: 4
  input :fls_dqr_request, width: 4
  input :fls_rqr_request, width: 4
  input :fls_idl_request, width: 4
  input :fls_res_request, width: 4
  input :fls_ssr_request, width: 4
  input :fls_ssc_request, width: 4
  input :fls_nns_request, width: 4
  input :fls_ime_request, width: 4
  input :fls_dme_request, width: 4
  input :fls_eer_request, width: 4
  input :fls_icp_request
  input :fls_ftt_request, width: 4
  input :fls_ibp_request
  input :fls_tct_request
  input :fls_ref_request
  input :fls_pc_valid, width: 4
  input :pmu_tlu_trap_m, width: 4
  input :fls_trl_l1en, width: 4
  input :fls_core_running, width: 4
  input :tlu_flush_ifu, width: 4
  input :pct_npc_is_nonseq, width: 4
  input :trlx_itw_wait
  input :trlx_itw_last
  input :tsa_gl, width: 2
  input :tsa_tnpc_nonseq
  input :tel_tsacu_exc, width: 4
  input :tlu_ceter_de, width: 4
  input :tlu_ceter_pscce, width: 4
  input :tsd_hpstate_red, width: 4
  input :tsd_hpstate_hpriv, width: 4
  input :tsd_hpstate_tlz, width: 4
  input :tsd_pstate_ie, width: 4
  input :tsd_pstate_am, width: 4
  input :tsd_htstate_hpriv
  input :tic_addr, width: 5
  input :tic_not_valid
  input :tic_match
  input :cel_tccd
  input :cel_tcud
  input :asi_tsa_rd_addr, width: 5
  input :asi_tsa_rd_iqr_ecc
  input :asi_tsa_tid, width: 2
  input :asi_rd_tl, width: 4
  input :asi_wr_tl, width: 4
  input :asi_rd_pil, width: 4
  input :asi_wr_pil, width: 4
  input :asi_rd_gl, width: 4
  input :asi_wr_gl, width: 4
  input :asi_wr_set_softint, width: 4
  input :asi_wr_clear_softint, width: 4
  input :asi_rd_softint, width: 4
  input :asi_wr_softint, width: 4
  input :asi_rd_hintp, width: 4
  input :asi_wr_hintp, width: 4
  input :asi_wr_data, width: 17
  input :asi_preempt_trap
  input :asi_preempt_done_retry
  input :asi_rmw_tsa
  input :asi_wr_asireg, width: 4
  input :asi_trl_pstate_en
  input :asi_mbist_addr, width: 5
  input :asi_mbist_tsa_rd_en
  input :asi_mbist_tsa_wr_en
  output :scan_out
  output :wmr_scan_out
  output :spc_core_running_status, width: 4
  output :trl_core_running_status, width: 4
  output :trl_pil_mask_15, width: 4
  output :trl_iln_exc, width: 4
  output :trl_hstick_match, width: 4
  output :trl_unhalt_, width: 4
  output :trl_tlz_exc, width: 4
  output :trl_nns_exc, width: 4
  output :trl_ssc_exc, width: 4
  output :trl_take_sma
  output :trl_take_cwq
  output :trl_take_xir
  output :trl_take_ftt
  output :trl_pc_sel_trap_pc, width: 4
  output :trl_npc_sel_trap_npc, width: 4
  output :trl_npc_sel_tnpc, width: 4
  output :trl_invalidate_pc, width: 4
  output :trl_invalidate_npc, width: 4
  output :trl_trap_type, width: 9
  output :trl_tsa_trap_type, width: 9
  output :trl_asireg_sel, width: 5
  output :trl_asireg_en
  output :trl_thread_sel, width: 4
  output :trl_tba_sel, width: 3
  output :trl_pstate_thread_sel, width: 5
  output :trl_don_ret_pstate_sel, width: 4
  output :trl_pstate_en
  output :trl_pc_thread_sel, width: 4
  output :trl_pc_pstate_am_
  output :trl_pc_sel_pc
  output :trl_pc_sel_npc
  output :trl_pc_sel_trap
  output :trl_pc_sel_reset
  output :trl_pc_done
  output :trl_pc_retry
  output :trl_pc_tte
  output :trl_pct_trap_pc_en
  output :trl_pct_tnpc_en
  output :trl_stay_in_priv
  output :trl_reset_trap
  output :trl_other_trap
  output :trl_tl_gt_0
  output :trl_tl_eq_0, width: 4
  output :trl_tsa_wr_en
  output :trl_tsa_rd_en
  output :trl_tsa_wr_addr, width: 5
  output :trl_tsa_rd_addr, width: 5
  output :trl_save_tsa
  output :trl_tsd_tsa_en
  output :trl_tsd_tsa_wd_en
  output :trl_capture_ss
  output :trl_rmw_tsa
  output :trl_tsa_gl, width: 2
  output :trl_asi_data, width: 17
  output :trl_ss_complete, width: 4
  output :trl_itw_wait
  output :trl_itw_last
  output :trl_shscanid, width: 2
  output :trl_shscanid_2
  output :trl_shadow_tl, width: 3
  output :trl_tl_for_tt, width: 3
  output :trl_fls_npc_en, width: 4
  output :trl_tel_en
  output :trl_trap_taken, width: 4
  output :trl_gl0, width: 2
  output :trl_gl1, width: 2
  output :trl_gl2, width: 2
  output :trl_gl3, width: 2
  output :trl_tsacu_en_in, width: 4
  output :tlu_tsa_index, width: 3
  output :tlu_tccd, width: 4
  output :tlu_tcud, width: 4
  output :tlu_tca_index, width: 2
  output :tlu_window_block
  output :tlu_trap_pc_valid
  output :tlu_retry
  output :tlu_ifu_invalidate
  output :tlu_trap_tid, width: 2
  output :tlu_itlb_reload
  output :tlu_ccr_cwp_valid
  output :tlu_ccr_cwp_tid, width: 2
  output :tlu_asi_valid
  output :tlu_asi_tid, width: 2
  output :tlu_gl0, width: 2
  output :tlu_gl1, width: 2
  output :tlu_gl2, width: 2
  output :tlu_gl3, width: 2
  output :tlu_tl_gt_0, width: 4
  output :tlu_mmu_tl_gt_0, width: 4
  output :tlu_release_tte, width: 4
  output :tlu_lsu_clear_ctl_reg_, width: 4
  output :tlu_pmu_trap_taken, width: 4
  output :tlu_pmu_trap_mask_e

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :maxtl, width: 3
  wire :maxptl, width: 3
  wire :maxtl_minus_one, width: 3
  wire :maxgl, width: 2
  wire :l1clk
  wire :thread_active, width: 4
  wire :core_running_status, width: 4
  wire :clear_l1en_per_thread_int, width: 4
  wire :trap_taken0, width: 4
  wire :take_itw_last
  wire :suppress_don_ret_taken_
  wire :flush_ifu_last_lat_scanin
  wire :flush_ifu_last_lat_scanout
  wire :flush_ifu_last, width: 4
  wire :l1en_per_thread_int_in, width: 4
  wire :l1en_per_thread_int, width: 4
  wire :l1en_per_thread_int_lat_scanin
  wire :l1en_per_thread_int_lat_scanout
  wire :l1en_don_ret_in, width: 4
  wire :take_don_last
  wire :take_ret_last
  wire :l1en_don_ret_lat_scanin
  wire :l1en_don_ret_lat_scanout
  wire :l1en_don_ret, width: 4
  wire :l1en_per_thread, width: 4
  wire :l1clk_pm4
  wire :l1clk_pm3
  wire :l1clk_pm2
  wire :l1clk_pm1
  wire :tid_dec_w_lat_scanin
  wire :tid_dec_w_lat_scanout
  wire :tid_dec_w, width: 4
  wire :cwq_busy_in
  wire :cwq_busy_lat_scanin
  wire :cwq_busy_lat_scanout
  wire :cwq_busy
  wire :cwq_interlock_, width: 4
  wire :quiesced_in, width: 4
  wire :stb_empty, width: 4
  wire :i_quiesce, width: 4
  wire :p_quiesce, width: 4
  wire :ma_idle, width: 4
  wire :pitw_req_in, width: 4
  wire :quiesced_last_lat_scanin
  wire :quiesced_last_lat_scanout
  wire :quiesced, width: 4
  wire :quiesced_last, width: 4
  wire :pidl_req_in, width: 4
  wire :idl_req, width: 4
  wire :idl_req_in, width: 4
  wire :idl_req_lat_scanin
  wire :idl_req_lat_scanout
  wire :i_quiesce_lat_scanin
  wire :i_quiesce_lat_scanout
  wire :p_quiesce_lat_scanin
  wire :p_quiesce_lat_scanout
  wire :ma_busy_lat_scanin
  wire :ma_busy_lat_scanout
  wire :ma_busy
  wire :ma_tid, width: 3
  wire :core_running_status_in, width: 4
  wire :trap_por_res_ssr, width: 4
  wire :core_running_status_lat_scanin
  wire :core_running_status_lat_scanout
  wire :ever_been_running_in, width: 4
  wire :ever_been_running, width: 4
  wire :ever_been_running_lat_scanin
  wire :ever_been_running_lat_scanout
  wire :pdisrupting_req, width: 4
  wire :disrupting_req, width: 4
  wire :por_req_in, width: 4
  wire :por_req, width: 4
  wire :por_req_in_ntt, width: 4
  wire :por_req_lat_scanin
  wire :por_req_lat_scanout
  wire :pxir_req_in, width: 4
  wire :xir_req, width: 4
  wire :xir_req_in, width: 4
  wire :pxir_req_in_ntt, width: 4
  wire :xir_req_lat_scanin
  wire :xir_req_lat_scanout
  wire :peer_req_in, width: 4
  wire :eer_req, width: 4
  wire :eer_req_in, width: 4
  wire :peer_req_in_ntt, width: 4
  wire :eer_req_lat_scanin
  wire :eer_req_lat_scanout
  wire :icp_req_in, width: 4
  wire :icp_req, width: 4
  wire :icp_req_in_ntt, width: 4
  wire :icp_req_lat_scanin
  wire :icp_req_lat_scanout
  wire :pftt_req_in, width: 4
  wire :ftt_req, width: 4
  wire :ftt_req_in, width: 4
  wire :pftt_req_in_ntt, width: 4
  wire :ftt_req_lat_scanin
  wire :ftt_req_lat_scanout
  wire :pivt_req_in, width: 4
  wire :ivt_req, width: 4
  wire :ivt_req_in, width: 4
  wire :stb_wait, width: 4
  wire :pivt_req_in_ntt, width: 4
  wire :ivt_req_lat_scanin
  wire :ivt_req_lat_scanout
  wire :pmqr_req_in, width: 4
  wire :mqr_req, width: 4
  wire :mqr_req_in, width: 4
  wire :pmqr_req_in_ntt, width: 4
  wire :mqr_req_lat_scanin
  wire :mqr_req_lat_scanout
  wire :pdqr_req_in, width: 4
  wire :dqr_req, width: 4
  wire :dqr_req_in, width: 4
  wire :pdqr_req_in_ntt, width: 4
  wire :dqr_req_lat_scanin
  wire :dqr_req_lat_scanout
  wire :prqr_req_in, width: 4
  wire :rqr_req, width: 4
  wire :rqr_req_in, width: 4
  wire :prqr_req_in_ntt, width: 4
  wire :rqr_req_lat_scanin
  wire :rqr_req_lat_scanout
  wire :pres_req_in, width: 4
  wire :res_req, width: 4
  wire :res_req_in, width: 4
  wire :pres_req_in_ntt, width: 4
  wire :res_req_lat_scanin
  wire :res_req_lat_scanout
  wire :pssr_req_in, width: 4
  wire :ssr_req, width: 4
  wire :ssr_req_in, width: 4
  wire :ssr_req_in_for_taken, width: 4
  wire :pssr_req_in_ntt, width: 4
  wire :take_ssr_last
  wire :ssr_req_lat_scanin
  wire :ssr_req_lat_scanout
  wire :ssc_req_in, width: 4
  wire :ssc_req, width: 4
  wire :fei_or_fof_incoming, width: 4
  wire :ssc_req_lat_scanin
  wire :ssc_req_lat_scanout
  wire :pnns_req_in, width: 4
  wire :nns_req, width: 4
  wire :nns_req_in, width: 4
  wire :pnns_req_in_ntt, width: 4
  wire :nns_req_lat_scanin
  wire :nns_req_lat_scanout
  wire :psir_req_in, width: 4
  wire :sir_req, width: 4
  wire :sir_req_in, width: 4
  wire :psir_req_in_ntt, width: 4
  wire :sir_req_lat_scanin
  wire :sir_req_lat_scanout
  wire :pitm_req_in, width: 4
  wire :itm_req, width: 4
  wire :itm_req_in, width: 4
  wire :irt_req_in, width: 4
  wire :tlz_req_in, width: 4
  wire :pmu_req_in, width: 4
  wire :pitm_req_in_ntt, width: 4
  wire :itm_req_lat_scanin
  wire :itm_req_lat_scanout
  wire :i_tte_outofrange_lat_scanin
  wire :i_tte_outofrange_lat_scanout
  wire :i_tte_outofrange, width: 4
  wire :piit_req_in, width: 4
  wire :iit_req, width: 4
  wire :iit_req_in, width: 4
  wire :piit_req_in_ntt, width: 4
  wire :iit_req_lat_scanin
  wire :iit_req_lat_scanout
  wire :piln_req_in, width: 4
  wire :iln_req, width: 4
  wire :iln_req_in, width: 4
  wire :piln_req_in_ntt, width: 4
  wire :iln_req_lat_scanin
  wire :iln_req_lat_scanout
  wire :phst_req_in, width: 4
  wire :hst_req, width: 4
  wire :hst_req_in, width: 4
  wire :phst_req_in_ntt, width: 4
  wire :hst_req_lat_scanin
  wire :hst_req_lat_scanout
  wire :ptlz_req_in, width: 4
  wire :tlz_req, width: 4
  wire :ptlz_req_in_ntt, width: 4
  wire :tlz_req_lat_scanin
  wire :tlz_req_lat_scanout
  wire :psma_req_in, width: 4
  wire :sma_req, width: 4
  wire :sma_req_in, width: 4
  wire :psma_req_in_ntt, width: 4
  wire :trap_taken1, width: 4
  wire :sma_req_lat_scanin
  wire :sma_req_lat_scanout
  wire :pcwq_req_in, width: 4
  wire :cwq_req, width: 4
  wire :cwq_req_in, width: 4
  wire :pcwq_req_in_ntt, width: 4
  wire :cwq_req_lat_scanin
  wire :cwq_req_lat_scanout
  wire :pade_req_in, width: 4
  wire :ade_req, width: 4
  wire :ade_req_in, width: 4
  wire :pade_req_in_ntt, width: 4
  wire :ade_req_lat_scanin
  wire :ade_req_lat_scanout
  wire :piae_req_in, width: 4
  wire :iae_req, width: 4
  wire :iae_req_in, width: 4
  wire :piae_req_in_ntt, width: 4
  wire :iae_req_lat_scanin
  wire :iae_req_lat_scanout
  wire :pipe_req_in, width: 4
  wire :ipe_req, width: 4
  wire :tpe_exc, width: 4
  wire :ipe_req_in, width: 4
  wire :pipe_req_in_ntt, width: 4
  wire :take_lsr_last
  wire :ipe_req_lat_scanin
  wire :ipe_req_lat_scanout
  wire :pipv_req_in, width: 4
  wire :ipv_req, width: 4
  wire :ipv_req_in, width: 4
  wire :pipv_req_in_ntt, width: 4
  wire :ipv_req_lat_scanin
  wire :ipv_req_lat_scanout
  wire :i_unauth_access_lat_scanin
  wire :i_unauth_access_lat_scanout
  wire :i_unauth_access, width: 4
  wire :piua_req_in, width: 4
  wire :iua_req, width: 4
  wire :iua_req_in, width: 4
  wire :piua_req_in_ntt, width: 4
  wire :iua_req_lat_scanin
  wire :iua_req_lat_scanout
  wire :pinp_req_in, width: 4
  wire :inp_req, width: 4
  wire :inp_req_in, width: 4
  wire :pinp_req_in_ntt, width: 4
  wire :inp_req_lat_scanin
  wire :inp_req_lat_scanout
  wire :piar_req_in, width: 4
  wire :iar_req, width: 4
  wire :iar_req_in, width: 4
  wire :piar_req_in_ntt, width: 4
  wire :iar_req_lat_scanin
  wire :iar_req_lat_scanout
  wire :pirr_req_in, width: 4
  wire :irr_req, width: 4
  wire :irr_req_in, width: 4
  wire :pirr_req_in_ntt, width: 4
  wire :irr_req_lat_scanin
  wire :irr_req_lat_scanout
  wire :pmar_req_in, width: 4
  wire :mar_req, width: 4
  wire :mar_req_in, width: 4
  wire :pmar_req_in_ntt, width: 4
  wire :mar_req_lat_scanin
  wire :mar_req_lat_scanout
  wire :pmrr_req_in, width: 4
  wire :mrr_req, width: 4
  wire :mrr_req_in, width: 4
  wire :pmrr_req_in_ntt, width: 4
  wire :mrr_req_lat_scanin
  wire :mrr_req_lat_scanout
  wire :ppro_req_in, width: 4
  wire :pro_req, width: 4
  wire :pro_req_in, width: 4
  wire :ppro_req_in_ntt, width: 4
  wire :pro_req_lat_scanin
  wire :pro_req_lat_scanout
  wire :pill_req_in, width: 4
  wire :ill_req, width: 4
  wire :ill_req_in, width: 4
  wire :pill_req_in_ntt, width: 4
  wire :ill_req_lat_scanin
  wire :ill_req_lat_scanout
  wire :pdon_req_in, width: 4
  wire :don_req, width: 4
  wire :don_req_in, width: 4
  wire :stall_don_ret
  wire :pdon_req_in_ntt, width: 4
  wire :hole_in_p
  wire :don_req_lat_scanin
  wire :don_req_lat_scanout
  wire :pret_req_in, width: 4
  wire :ret_req, width: 4
  wire :ret_req_in, width: 4
  wire :pret_req_in_ntt, width: 4
  wire :ret_req_lat_scanin
  wire :ret_req_lat_scanout
  wire :pfpd_req_in, width: 4
  wire :fpd_req, width: 4
  wire :fpd_req_in, width: 4
  wire :pfpd_req_in_ntt, width: 4
  wire :fpd_req_lat_scanin
  wire :fpd_req_lat_scanout
  wire :psnn_req_in, width: 4
  wire :snn_req, width: 4
  wire :snn_req_in, width: 4
  wire :psnn_req_in_ntt, width: 4
  wire :snn_req_lat_scanin
  wire :snn_req_lat_scanout
  wire :psno_req_in, width: 4
  wire :sno_req, width: 4
  wire :sno_req_in, width: 4
  wire :psno_req_in_ntt, width: 4
  wire :sno_req_lat_scanin
  wire :sno_req_lat_scanout
  wire :pfnn_req_in, width: 4
  wire :fnn_req, width: 4
  wire :fnn_req_in, width: 4
  wire :pfnn_req_in_ntt, width: 4
  wire :fnn_req_lat_scanin
  wire :fnn_req_lat_scanout
  wire :pfno_req_in, width: 4
  wire :fno_req, width: 4
  wire :fno_req_in, width: 4
  wire :pfno_req_in_ntt, width: 4
  wire :fno_req_lat_scanin
  wire :fno_req_lat_scanout
  wire :pclw_req_in, width: 4
  wire :clw_req, width: 4
  wire :clw_req_in, width: 4
  wire :pclw_req_in_ntt, width: 4
  wire :clw_req_lat_scanin
  wire :clw_req_lat_scanout
  wire :pdtm_req_in, width: 4
  wire :dtm_req, width: 4
  wire :dtm_req_in, width: 4
  wire :maa_req_in, width: 4
  wire :ldf_req_in, width: 4
  wire :stf_req_in, width: 4
  wire :pra_req_in, width: 4
  wire :pdtm_req_in_ntt, width: 4
  wire :trap_taken2, width: 4
  wire :dtm_req_lat_scanin
  wire :dtm_req_lat_scanout
  wire :pldf_req_in, width: 4
  wire :ldf_req, width: 4
  wire :pldf_req_in_ntt, width: 4
  wire :ldf_req_lat_scanin
  wire :ldf_req_lat_scanout
  wire :pstf_req_in, width: 4
  wire :stf_req, width: 4
  wire :pstf_req_in_ntt, width: 4
  wire :stf_req_lat_scanin
  wire :stf_req_lat_scanout
  wire :pdap_req_in, width: 4
  wire :dap_req, width: 4
  wire :dap_req_in, width: 4
  wire :pdap_req_in_ntt, width: 4
  wire :dap_req_lat_scanin
  wire :dap_req_lat_scanout
  wire :pvaw_req_in, width: 4
  wire :vaw_req, width: 4
  wire :vaw_req_in, width: 4
  wire :pvaw_req_in_ntt, width: 4
  wire :vaw_req_lat_scanin
  wire :vaw_req_lat_scanout
  wire :piaw_req_in, width: 4
  wire :iaw_req, width: 4
  wire :iaw_req_in, width: 4
  wire :piaw_req_in_ntt, width: 4
  wire :iaw_req_lat_scanin
  wire :iaw_req_lat_scanout
  wire :ppaw_req_in, width: 4
  wire :paw_req, width: 4
  wire :paw_req_in, width: 4
  wire :ppaw_req_in_ntt, width: 4
  wire :paw_req_lat_scanin
  wire :paw_req_lat_scanout
  wire :pmaa_req_in, width: 4
  wire :maa_req, width: 4
  wire :pmaa_req_in_ntt, width: 4
  wire :maa_req_lat_scanin
  wire :maa_req_lat_scanout
  wire :fpx_tid_dec_fw, width: 4
  wire :fpd_tid_dec_fw, width: 4
  wire :pfpe_req_in, width: 4
  wire :fpe_req, width: 4
  wire :fpe_req_in, width: 4
  wire :pfpe_req_in_ntt, width: 4
  wire :fpe_req_lat_scanin
  wire :fpe_req_lat_scanout
  wire :pfei_req_in, width: 4
  wire :fei_req, width: 4
  wire :fei_req_in, width: 4
  wire :pfei_req_in_ntt, width: 4
  wire :take_fpe_last
  wire :take_lsr_nns_last
  wire :fei_req_lat_scanin
  wire :fei_req_lat_scanout
  wire :pfof_req_in, width: 4
  wire :fof_req, width: 4
  wire :fof_req_in, width: 4
  wire :pfof_req_in_ntt, width: 4
  wire :fof_req_lat_scanin
  wire :fof_req_lat_scanout
  wire :ppra_req_in, width: 4
  wire :pra_req, width: 4
  wire :ppra_req_in_ntt, width: 4
  wire :pra_req_lat_scanin
  wire :pra_req_lat_scanout
  wire :pdia_req_in, width: 4
  wire :dia_req, width: 4
  wire :dia_req_in, width: 4
  wire :pdia_req_in_ntt, width: 4
  wire :dia_req_lat_scanin
  wire :dia_req_lat_scanout
  wire :pups_req_in, width: 4
  wire :ups_req, width: 4
  wire :ups_req_in, width: 4
  wire :pups_req_in_ntt, width: 4
  wire :ups_req_lat_scanin
  wire :ups_req_lat_scanout
  wire :pdpv_req_in, width: 4
  wire :dpv_req, width: 4
  wire :dpv_req_in, width: 4
  wire :pdpv_req_in_ntt, width: 4
  wire :dpv_req_lat_scanin
  wire :dpv_req_lat_scanout
  wire :pdnc_req_in, width: 4
  wire :dnc_req, width: 4
  wire :dnc_req_in, width: 4
  wire :pdnc_req_in_ntt, width: 4
  wire :dnc_req_lat_scanin
  wire :dnc_req_lat_scanout
  wire :pdnf_req_in, width: 4
  wire :dnf_req, width: 4
  wire :dnf_req_in, width: 4
  wire :pdnf_req_in_ntt, width: 4
  wire :dnf_req_lat_scanin
  wire :dnf_req_lat_scanout
  wire :pdso_req_in, width: 4
  wire :dso_req, width: 4
  wire :dso_req_in, width: 4
  wire :pdso_req_in_ntt, width: 4
  wire :dso_req_lat_scanin
  wire :dso_req_lat_scanout
  wire :ptof_req_in, width: 4
  wire :tof_req, width: 4
  wire :tof_req_in, width: 4
  wire :ptof_req_in_ntt, width: 4
  wire :tof_req_lat_scanin
  wire :tof_req_lat_scanout
  wire :pdbz_req_in, width: 4
  wire :dbz_req, width: 4
  wire :dbz_req_in, width: 4
  wire :pdbz_req_in_ntt, width: 4
  wire :dbz_req_lat_scanin
  wire :dbz_req_lat_scanout
  wire :tcc_h, width: 4
  wire :ptcc_req_in, width: 4
  wire :tcc_req, width: 4
  wire :tcc_req_in, width: 4
  wire :ptcc_req_in_ntt, width: 4
  wire :trap_taken3, width: 4
  wire :tcc_req_lat_scanin
  wire :tcc_req_lat_scanout
  wire :pdae_req_in, width: 4
  wire :dae_req, width: 4
  wire :dae_req_in, width: 4
  wire :pdae_req_in_ntt, width: 4
  wire :dae_req_lat_scanin
  wire :dae_req_lat_scanout
  wire :dbz_incoming, width: 4
  wire :plsr_req_in, width: 4
  wire :lsr_req, width: 4
  wire :real_trap_last, width: 4
  wire :lsr_req_in, width: 4
  wire :itw_req, width: 4
  wire :lsr_req_lat_scanin
  wire :lsr_req_lat_scanout
  wire :pirt_req_in, width: 4
  wire :irt_req, width: 4
  wire :pirt_req_in_ntt, width: 4
  wire :irt_req_lat_scanin
  wire :irt_req_lat_scanout
  wire :pdrt_req_in, width: 4
  wire :drt_req, width: 4
  wire :drt_req_in, width: 4
  wire :pdrt_req_in_ntt, width: 4
  wire :drt_req_lat_scanin
  wire :drt_req_lat_scanout
  wire :d_tte_outofrange_lat_scanin
  wire :d_tte_outofrange_lat_scanout
  wire :d_tte_outofrange, width: 4
  wire :pdit_req_in, width: 4
  wire :dit_req, width: 4
  wire :dit_req_in, width: 4
  wire :pdit_req_in_ntt, width: 4
  wire :dit_req_lat_scanin
  wire :dit_req_lat_scanout
  wire :ppmu_req_in, width: 4
  wire :pmu_req, width: 4
  wire :ppmu_req_in_ntt, width: 4
  wire :pmu_req_lat_scanin
  wire :pmu_req_lat_scanout
  wire :pime_req_in, width: 4
  wire :ime_req, width: 4
  wire :ime_req_in, width: 4
  wire :pime_req_in_ntt, width: 4
  wire :ime_req_lat_scanin
  wire :ime_req_lat_scanout
  wire :pdme_req_in, width: 4
  wire :dme_req, width: 4
  wire :dme_req_in, width: 4
  wire :pdme_req_in_ntt, width: 4
  wire :dme_req_lat_scanin
  wire :dme_req_lat_scanout
  wire :write_itlb_lat_scanin
  wire :write_itlb_lat_scanout
  wire :write_itlb, width: 4
  wire :itw_req_in, width: 4
  wire :itw_req_lat_scanin
  wire :itw_req_lat_scanout
  wire :reload_done_lat_scanin
  wire :reload_done_lat_scanout
  wire :reload_done, width: 4
  wire :phtd_req_in, width: 4
  wire :htd_req, width: 4
  wire :take_htd_last
  wire :htd_req_in, width: 4
  wire :htd_req_lat_scanin
  wire :htd_req_lat_scanout
  wire :i_tsb_miss_lat_scanin
  wire :i_tsb_miss_lat_scanout
  wire :i_tsb_miss, width: 4
  wire :phim_req_in, width: 4
  wire :him_req, width: 4
  wire :him_req_in, width: 4
  wire :phim_req_in_ntt, width: 4
  wire :him_req_lat_scanin
  wire :him_req_lat_scanout
  wire :d_tsb_miss_lat_scanin
  wire :d_tsb_miss_lat_scanout
  wire :d_tsb_miss, width: 4
  wire :phdm_req_in, width: 4
  wire :hdm_req, width: 4
  wire :hdm_req_in, width: 4
  wire :phdm_req_in_ntt, width: 4
  wire :hdm_req_lat_scanin
  wire :hdm_req_lat_scanout
  wire :pibp_req_in, width: 4
  wire :ibp_req, width: 4
  wire :ibp_req_in, width: 4
  wire :pibp_req_in_ntt, width: 4
  wire :ibp_req_lat_scanin
  wire :ibp_req_lat_scanout
  wire :ptct_req_in, width: 4
  wire :tct_req, width: 4
  wire :tct_req_in, width: 4
  wire :ptct_req_in_ntt, width: 4
  wire :tct_req_lat_scanin
  wire :tct_req_lat_scanout
  wire :reset_category, width: 4
  wire :trap_ndr, width: 4
  wire :trap_taken5, width: 4
  wire :disrupt_category, width: 4
  wire :divide_category, width: 4
  wire :long_category, width: 4
  wire :fgu_category, width: 4
  wire :don_ret_category, width: 4
  wire :trap, width: 4
  wire :notrap_category, width: 4
  wire :itw_category, width: 4
  wire :trap_itw, width: 4
  wire :trap_itw_taken, width: 4
  wire :other_category, width: 4
  wire :reset_pre_trap_in, width: 4
  wire :disrupt_pre_trap_in, width: 4
  wire :divide_pre_trap_in, width: 4
  wire :long_pre_trap_in, width: 4
  wire :fgu_pre_trap_in, width: 4
  wire :don_ret_pre_trap_in, width: 4
  wire :notrap_pre_trap_in, width: 4
  wire :itw_pre_trap_in, width: 4
  wire :other_pre_trap_in, width: 4
  wire :reset_pre_trap_lat_scanin
  wire :reset_pre_trap_lat_scanout
  wire :reset_pre_trap, width: 4
  wire :disrupt_pre_trap_lat_scanin
  wire :disrupt_pre_trap_lat_scanout
  wire :disrupt_pre_trap, width: 4
  wire :divide_pre_trap_lat_scanin
  wire :divide_pre_trap_lat_scanout
  wire :divide_pre_trap, width: 4
  wire :long_pre_trap_lat_scanin
  wire :long_pre_trap_lat_scanout
  wire :long_pre_trap, width: 4
  wire :fgu_pre_trap_lat_scanin
  wire :fgu_pre_trap_lat_scanout
  wire :fgu_pre_trap, width: 4
  wire :don_ret_pre_trap_lat_scanin
  wire :don_ret_pre_trap_lat_scanout
  wire :don_ret_pre_trap, width: 4
  wire :notrap_pre_trap_lat_scanin
  wire :notrap_pre_trap_lat_scanout
  wire :notrap_pre_trap, width: 4
  wire :itw_pre_trap_lat_scanin
  wire :itw_pre_trap_lat_scanout
  wire :itw_pre_trap, width: 4
  wire :other_pre_trap_lat_scanin
  wire :other_pre_trap_lat_scanout
  wire :other_pre_trap, width: 4
  wire :pre_allow_trap_in
  wire :take_don
  wire :take_ret
  wire :take_itw
  wire :pre_allow_trap_lat_scanin
  wire :pre_allow_trap_lat_scanout
  wire :pre_allow_trap
  wire :allow_trap
  wire :pre_allow_don_ret_in
  wire :pre_allow_don_ret_lat_scanin
  wire :pre_allow_don_ret_lat_scanout
  wire :pre_allow_don_ret
  wire :allow_don_ret
  wire :take_reset_in
  wire :take_disrupt_in
  wire :take_div_in
  wire :take_long_in
  wire :take_fgu_in
  wire :take_other_in
  wire :take_don_ret_in
  wire :take_itw_g_in
  wire :take_notrap_in
  wire :take_otr_in
  wire :take_reset_lat_scanin
  wire :take_reset_lat_scanout
  wire :ptake_reset
  wire :take_reset
  wire :take_disrupt_lat_scanin
  wire :take_disrupt_lat_scanout
  wire :ptake_disrupt
  wire :take_disrupt
  wire :take_div_lat_scanin
  wire :take_div_lat_scanout
  wire :ptake_div
  wire :take_div
  wire :take_long_lat_scanin
  wire :take_long_lat_scanout
  wire :ptake_long
  wire :take_long
  wire :take_fgu_lat_scanin
  wire :take_fgu_lat_scanout
  wire :ptake_fgu
  wire :take_fgu
  wire :take_other_lat_scanin
  wire :take_other_lat_scanout
  wire :ptake_other
  wire :take_other
  wire :take_don_ret_lat_scanin
  wire :take_don_ret_lat_scanout
  wire :ptake_don_ret
  wire :take_don_ret
  wire :take_notrap_lat_scanin
  wire :take_notrap_lat_scanout
  wire :ptake_notrap
  wire :take_notrap
  wire :take_itw_lat_scanin
  wire :take_itw_lat_scanout
  wire :ptake_itw_g
  wire :take_itw_g
  wire :take_otr_lat_scanin
  wire :take_otr_lat_scanout
  wire :ptake_otr
  wire :take_otr
  wire :take_any_dec, width: 4
  wire :real_trap, width: 4
  wire :take_any_dec_last, width: 4
  wire :take_por
  wire :take_por_dec, width: 4
  wire :take_por_dec_last, width: 4
  wire :take_por_last
  wire :take_xir
  wire :take_sir
  wire :take_ade
  wire :take_iln
  wire :take_ivt
  wire :take_mqr
  wire :take_dqr
  wire :take_rqr
  wire :take_eer
  wire :take_ftt
  wire :take_hst
  wire :take_tlz
  wire :take_sma
  wire :take_cwq
  wire :take_dae
  wire :take_fei
  wire :take_fof
  wire :take_htd
  wire :take_fpe
  wire :take_lsr
  wire :take_res
  wire :take_ssr
  wire :take_ssr_por
  wire :take_nns
  wire :take_icp
  wire :take_ipe
  wire :take_iae
  wire :take_ipv
  wire :take_inp
  wire :take_iua
  wire :take_iar
  wire :take_irr
  wire :take_mar
  wire :take_mrr
  wire :take_pro
  wire :take_ill
  wire :take_fpd
  wire :take_snn
  wire :take_sno
  wire :take_fnn
  wire :take_fno
  wire :take_clw
  wire :take_ldf
  wire :take_stf
  wire :take_dap
  wire :take_pra
  wire :take_vaw
  wire :take_iaw
  wire :take_paw
  wire :take_maa
  wire :take_dia
  wire :take_ups
  wire :take_dpv
  wire :take_dnc
  wire :take_dnf
  wire :take_dso
  wire :take_tof
  wire :take_tcc
  wire :take_itm
  wire :take_dtm
  wire :take_him
  wire :take_hdm
  wire :take_irt
  wire :take_drt
  wire :take_pmu
  wire :take_ime
  wire :take_dme
  wire :take_ibp
  wire :take_tct
  wire :take_iit
  wire :take_dit
  wire :take_pmu_lat_scanin
  wire :take_pmu_lat_scanout
  wire :take_pmu_last
  wire :take_ivt_lat_scanin
  wire :take_ivt_lat_scanout
  wire :take_sma_last
  wire :take_cwq_last
  wire :take_xir_last
  wire :take_ftt_last
  wire :take_rstnpor
  wire :trap_not_por, width: 4
  wire :trap_taken_in, width: 4
  wire :trap_taken_lat_scanin
  wire :trap_taken_lat_scanout
  wire :trap_taken, width: 4
  wire :trap_taken0_lat_scanin
  wire :trap_taken0_lat_scanout
  wire :trap_taken1_lat_scanin
  wire :trap_taken1_lat_scanout
  wire :trap_taken2_lat_scanin
  wire :trap_taken2_lat_scanout
  wire :trap_taken3_lat_scanin
  wire :trap_taken3_lat_scanout
  wire :trap_taken4_lat_scanin
  wire :trap_taken4_lat_scanout
  wire :trap_taken4, width: 4
  wire :trap_taken5_lat_scanin
  wire :trap_taken5_lat_scanout
  wire :trap_itw_taken_lat_scanin
  wire :trap_itw_taken_lat_scanout
  wire :take_reset_last_lat_scanin
  wire :take_reset_last_lat_scanout
  wire :take_reset_last
  wire :trap_type_in, width: 9
  wire :int_level_n, width: 4
  wire :wstate, width: 3
  wire :tcc_number, width: 8
  wire :no_special_trap
  wire :next_trap_to_red
  wire :next_trap_to_err
  wire :priv_overflow_tl
  wire :next_trap_to_hpriv
  wire :sip
  wire :trap_type_for_pc_in, width: 9
  wire :trap_type_lat_scanin
  wire :trap_type_lat_scanout
  wire :trap_type, width: 9
  wire :trap_type_for_pc_lat_scanin
  wire :trap_type_for_pc_lat_scanout
  wire :trap_type_for_pc, width: 9
  wire :hpstate_hpriv_lat_scanin
  wire :hpstate_hpriv_lat_scanout
  wire :hpstate_hpriv, width: 4
  wire :h_wr_tl, width: 4
  wire :n_wr_tl, width: 4
  wire :tl_h_wr_data, width: 3
  wire :tl_n_wr_data, width: 3
  wire :hold_tl, width: 4
  wire :npc_sel_tnpc, width: 4
  wire :tl3_incr, width: 3
  wire :tl3, width: 3
  wire :tl3_decr, width: 3
  wire :tl3_in, width: 3
  wire :tlz_in, width: 4
  wire :tl2_incr, width: 3
  wire :tl2, width: 3
  wire :tl2_decr, width: 3
  wire :tl2_in, width: 3
  wire :tl1_incr, width: 3
  wire :tl1, width: 3
  wire :tl1_decr, width: 3
  wire :tl1_in, width: 3
  wire :tl0_incr, width: 3
  wire :tl0, width: 3
  wire :tl0_decr, width: 3
  wire :tl0_in, width: 3
  wire :tl_lat_scanin
  wire :tl_lat_scanout
  wire :tlz_lat_scanin
  wire :tlz_lat_scanout
  wire :tlz, width: 4
  wire :thread_sel, width: 4
  wire :tl_gt_0_in, width: 4
  wire :tl_gt_0, width: 4
  wire :tl_gt_0_last_lat_scanin
  wire :tl_gt_0_last_lat_scanout
  wire :trap_tl, width: 3
  wire :trap_tl_m1, width: 3
  wire :rda_tl_m1, width: 3
  wire :wr_gl_data_in_in, width: 2
  wire :gl_data_in_in, width: 2
  wire :update_gl_in_in, width: 4
  wire :wr_gl_lat_scanin
  wire :wr_gl_lat_scanout
  wire :update_gl_in, width: 4
  wire :gl_data_in, width: 2
  wire :update_gl, width: 4
  wire :gl_data, width: 2
  wire :maxglc, width: 2
  wire :other_trap
  wire :hpriv_last
  wire :reset_trap
  wire :take_anr_dec_last, width: 4
  wire :hold_gl, width: 4
  wire :saturate_restore
  wire :pgl_rest_in, width: 2
  wire :gl_rest_in, width: 2
  wire :gl_rest_lat_scanin
  wire :gl_rest_lat_scanout
  wire :gl_rest, width: 2
  wire :gl3_incr, width: 2
  wire :gl3, width: 2
  wire :gl3_in, width: 2
  wire :gl2_incr, width: 2
  wire :gl2, width: 2
  wire :gl2_in, width: 2
  wire :gl1_incr, width: 2
  wire :gl1, width: 2
  wire :gl1_in, width: 2
  wire :gl0_incr, width: 2
  wire :gl0, width: 2
  wire :gl0_in, width: 2
  wire :trap_gl_in, width: 2
  wire :gl_lat_wmr_scanin
  wire :gl_lat_wmr_scanout
  wire :mbist_run_lat_scanin
  wire :mbist_run_lat_scanout
  wire :mbist_run
  wire :wr_addr_in_in, width: 5
  wire :wr_addr_func_in, width: 5
  wire :rmw_tsa
  wire :wr_addr_in_p, width: 5
  wire :rmw_addr, width: 5
  wire :wr_addr_in, width: 5
  wire :tsa_wr_addr_lat_scanin
  wire :tsa_wr_addr_lat_scanout
  wire :wr_addr, width: 5
  wire :don_ret_tl_m1, width: 3
  wire :rd_addr_in, width: 5
  wire :tsa_rd_addr_lat_scanin
  wire :tsa_rd_addr_lat_scanout
  wire :rd_addr, width: 5
  wire :rmw_addr_lat_scanin
  wire :rmw_addr_lat_scanout
  wire :rmw_tsa_lat_scanin
  wire :rmw_tsa_lat_scanout
  wire :rmw_next
  wire :pil3_in, width: 4
  wire :pil3, width: 4
  wire :pil2_in, width: 4
  wire :pil2, width: 4
  wire :pil1_in, width: 4
  wire :pil1, width: 4
  wire :pil0_in, width: 4
  wire :pil0, width: 4
  wire :pil3_lat_wmr_scanin
  wire :pil3_lat_wmr_scanout
  wire :pil2_lat_wmr_scanin
  wire :pil2_lat_wmr_scanout
  wire :pil1_lat_wmr_scanin
  wire :pil1_lat_wmr_scanout
  wire :pil0_lat_wmr_scanin
  wire :pil0_lat_wmr_scanout
  wire :tic_compare_in, width: 6
  wire :tic_compare_lat_scanin
  wire :tic_compare_lat_scanout
  wire :tic_compare, width: 6
  wire :tick3_compare, width: 17
  wire :softint3_mux, width: 17
  wire :softint3, width: 17
  wire :softint3_mask, width: 17
  wire :softint3_in, width: 17
  wire :tick2_compare, width: 17
  wire :softint2_mux, width: 17
  wire :softint2, width: 17
  wire :softint2_mask, width: 17
  wire :softint2_in, width: 17
  wire :tick1_compare, width: 17
  wire :softint1_mux, width: 17
  wire :softint1, width: 17
  wire :softint1_mask, width: 17
  wire :softint1_in, width: 17
  wire :tick0_compare, width: 17
  wire :softint0_mux, width: 17
  wire :softint0, width: 17
  wire :softint0_mask, width: 17
  wire :softint0_in, width: 17
  wire :softint3_lat_wmr_scanin
  wire :softint3_lat_wmr_scanout
  wire :softint2_lat_wmr_scanin
  wire :softint2_lat_wmr_scanout
  wire :softint1_lat_wmr_scanin
  wire :softint1_lat_wmr_scanout
  wire :softint0_lat_wmr_scanin
  wire :softint0_lat_wmr_scanout
  wire :pstate_ie_lat_scanin
  wire :pstate_ie_lat_scanout
  wire :pstate_ie, width: 4
  wire :pil3_mask, width: 17
  wire :pil2_mask, width: 17
  wire :pil1_mask, width: 17
  wire :pil0_mask, width: 17
  wire :pmu_trap_mask_d
  wire :pmu_trap_mask_lat_scanin
  wire :pmu_trap_mask_lat_scanout
  wire :pmu_trap_mask_e
  wire :sim3, width: 15
  wire :sim2, width: 15
  wire :sim1, width: 15
  wire :sim0, width: 15
  wire :int_level_n_3, width: 4
  wire :int_level_n_2, width: 4
  wire :int_level_n_1, width: 4
  wire :int_level_n_0, width: 4
  wire :int_level_n_3_last, width: 4
  wire :int_level_n_2_last, width: 4
  wire :int_level_n_1_last, width: 4
  wire :int_level_n_0_last, width: 4
  wire :int_level_n_lat_scanin
  wire :int_level_n_lat_scanout
  wire :hstick3_compare
  wire :hintp3_in
  wire :hintp3
  wire :hstick2_compare
  wire :hintp2_in
  wire :hintp2
  wire :hstick1_compare
  wire :hintp1_in
  wire :hintp1
  wire :hstick0_compare
  wire :hintp0_in
  wire :hintp0
  wire :hintp_lat_wmr_scanin
  wire :hintp_lat_wmr_scanout
  wire :tccd_in, width: 4
  wire :tcud_in, width: 4
  wire :tccd_exc_lat_scanin
  wire :tccd_exc_lat_scanout
  wire :tccd, width: 4
  wire :tcud_exc_lat_scanin
  wire :tcud_exc_lat_scanout
  wire :tcud, width: 4
  wire :tic_index_lat_scanin
  wire :tic_index_lat_scanout
  wire :tic_index, width: 2
  wire :tsacu_en_in, width: 4
  wire :tpe_exc_in, width: 4
  wire :tpe_exc_lat_scanin
  wire :tpe_exc_lat_scanout
  wire :tsa_index_lat_scanin
  wire :tsa_index_lat_scanout
  wire :tsa_index, width: 3
  wire :p_trap_lat_scanin
  wire :p_trap_lat_scanout
  wire :p_trap, width: 4
  wire :rd_softint3, width: 17
  wire :rd_softint2, width: 17
  wire :rd_softint1, width: 17
  wire :rd_softint0, width: 17
  wire :asi_data_in, width: 17
  wire :asi_data_lat_scanin
  wire :asi_data_lat_scanout
  wire :asi_data, width: 17
  wire :enter_red_in, width: 4
  wire :enter_red_lat_scanin
  wire :enter_red_lat_scanout
  wire :enter_red, width: 4
  wire :stb_empty_lat_scanin
  wire :stb_empty_lat_scanout
  wire :window_block_in
  wire :ccr_cwp_valid
  wire :window_block_lat_scanin
  wire :window_block_lat_scanout
  wire :don_ret_last_last
  wire :take_lat_scanin
  wire :take_lat_scanout
  wire :ptake_don_last
  wire :ptake_ret_last
  wire :take_res_last
  wire :take_ssr_por_last
  wire :take_icp_last
  wire :take_nns_last
  wire :take_htd_icp_last
  wire :take_last_lat_scanin
  wire :take_last_lat_scanout
  wire :don_ret_last
  wire :take_don_last_last
  wire :take_htd_icp_last_last
  wire :take_don_last_last_last
  wire :don_ret_last_last_last
  wire :thread_sel_lat_scanin
  wire :thread_sel_lat_scanout
  wire :no_pstate_update
  wire :pstate_am_lat_scanin
  wire :pstate_am_lat_scanout
  wire :pstate_am, width: 4
  wire :take_ssr_pc_valid
  wire :take_ssr_pc_invalid
  wire :pc_sel_pc_in
  wire :pc_sel_npc_in
  wire :pc_sel_trap_in
  wire :pc_sel_reset0_in
  wire :pc_sel_reset1_in
  wire :pc_done_in
  wire :pc_retry_in
  wire :pc_tte_in
  wire :pc_npc_sel_lat_scanin
  wire :pc_npc_sel_lat_scanout
  wire :pc_sel_pc
  wire :pc_sel_npc
  wire :pc_sel_trap
  wire :pc_sel_reset0
  wire :pc_sel_reset1
  wire :pc_done
  wire :pc_retry
  wire :pc_tte
  wire :wr_en_in_in
  wire :wr_en_func_in
  wire :wr_en_in_p
  wire :wr_en_in
  wire :rd_en_in
  wire :stack_lat_scanin
  wire :stack_lat_scanout
  wire :tsa_rd_en
  wire :tsa_wr_en
  wire :tsa_rd_en_last
  wire :check_tsa_ecc_in, width: 4
  wire :enable_tel_in
  wire :check_tel_lat_scanin
  wire :check_tel_lat_scanout
  wire :enable_tel
  wire :check_tel_in
  wire :check_tel
  wire :take_notrap_not_suppressed
  wire :m107773_suppress_notrap_
  wire :trap_pc_valid_in_in
  wire :trap_pc_valid_in
  wire :ptrap_pc_valid_in
  wire :kill_fpe
  wire :kill_lsr_nns
  wire :m107773_suppress_pcvi
  wire :real_trap_pc_valid_in
  wire :npc_is_nonseq
  wire :htd_res_icp_when_npc_nonseq
  wire :htd_res_icp_when_npc_nonseq_last_lat_scanin
  wire :htd_res_icp_when_npc_nonseq_last_lat_scanout
  wire :htd_res_icp_when_npc_nonseq_last
  wire :retry_in_in
  wire :nns_exc
  wire :retry_in
  wire :pretry_in
  wire :pc_valid_lat_scanin
  wire :pc_valid_lat_scanout
  wire :trap_pc_valid
  wire :trap_tid_in, width: 2
  wire :ccr_cwp_asi_tid, width: 2
  wire :trap_tid_lat_scanin
  wire :trap_tid_lat_scanout
  wire :trap_tid, width: 2
  wire :take_itw_last_lat_scanin
  wire :take_itw_last_lat_scanout
  wire :take_itw_last_last
  wire :icache_perr_lat_scanin
  wire :icache_perr_lat_scanout
  wire :take_icp_last_last
  wire :reset_trap_in
  wire :in_red
  wire :hpriv
  wire :next_trap_in_hpriv
  wire :take_tcc_nh
  wire :stay_in_priv_in
  wire :take_tcc_h
  wire :pre_oti
  wire :oti
  wire :other_trap_in
  wire :pstate_sel_lat_scanin
  wire :pstate_sel_lat_scanout
  wire :stay_in_priv
  wire :ccr_cwp_valid_per_thread, width: 4
  wire :ccr_cwp_asi_tid_in_in, width: 2
  wire :ccr_cwp_asi_tid_lat_scanin
  wire :ccr_cwp_asi_tid_lat_scanout
  wire :ccr_cwp_asi_tid_in, width: 2
  wire :clear_ctl_reg_in, width: 4
  wire :clear_ctl_reg_lat_scanin
  wire :clear_ctl_reg_lat_scanout
  wire :clear_ctl_reg, width: 4
  wire :pnpc_nonseq_in, width: 4
  wire :npc_nonseq_in, width: 4
  wire :nns_exc_in
  wire :npc_nonseq_lat_scanin
  wire :npc_nonseq_lat_scanout
  wire :npc_nonseq, width: 4
  wire :trap_tid_in_dec, width: 4
  wire :pc_sel_trap_pc_in, width: 4
  wire :pc_sel_trap_pc_lat_scanin
  wire :pc_sel_trap_pc_lat_scanout
  wire :pc_sel_trap_pc, width: 4
  wire :npc_sel_trap_npc_in, width: 4
  wire :npc_sel_trap_npc_lat_scanin
  wire :npc_sel_trap_npc_lat_scanout
  wire :npc_sel_trap_npc, width: 4
  wire :check_tsa_ecc_in_in, width: 4
  wire :tsacu_en_in_in, width: 4
  wire :check_tsa_ecc_lat_scanin
  wire :check_tsa_ecc_lat_scanout
  wire :check_tsa_ecc, width: 4
  wire :trap_tid_dec, width: 4
  wire :htd_icp_complete, width: 4
  wire :shscanid_lat_scanin
  wire :shscanid_lat_scanout
  wire :shscanid, width: 3
  wire :shadow_tl, width: 3
  wire :capture_ss_in
  wire :capture_ss_lat_scanin
  wire :capture_ss_lat_scanout
  wire :capture_ss
  wire :tl_for_tt_in, width: 3
  wire :tl_for_tt, width: 3
  wire :tl_for_tt_lat_scanin
  wire :tl_for_tt_lat_scanout
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :flush_ifu_last_lat_dout, width: 4
  wire :l1en_per_thread_int_lat_dout, width: 4
  wire :l1en_don_ret_lat_dout, width: 4
  wire :t3_clken_l1en
  wire :t2_clken_l1en
  wire :t1_clken_l1en
  wire :t0_clken_l1en
  wire :tid_dec_w_lat_dout, width: 4
  wire :quiesced_lat_din, width: 8
  wire :quiesced_lat_dout, width: 8
  wire :idl_req_lat_l1clk, width: 4
  wire :idl_req_lat_dout, width: 4
  wire :i_quiesce_lat_dout, width: 4
  wire :p_quiesce_lat_dout, width: 4
  wire :ma_busy_lat_din, width: 4
  wire :ma_busy_lat_dout, width: 4
  wire :core_running_status_lat_l1clk, width: 4
  wire :core_running_status_lat_dout, width: 4
  wire :ever_been_running_lat_dout, width: 4
  wire :por_req_lat_l1clk, width: 4
  wire :por_req_lat_dout, width: 4
  wire :xir_req_lat_l1clk, width: 4
  wire :xir_req_lat_dout, width: 4
  wire :eer_req_lat_l1clk, width: 4
  wire :eer_req_lat_dout, width: 4
  wire :icp_req_lat_l1clk, width: 4
  wire :icp_req_lat_dout, width: 4
  wire :ftt_req_lat_l1clk, width: 4
  wire :ftt_req_lat_dout, width: 4
  wire :ivt_req_lat_l1clk, width: 4
  wire :ivt_req_lat_dout, width: 4
  wire :mqr_req_lat_l1clk, width: 4
  wire :mqr_req_lat_dout, width: 4
  wire :dqr_req_lat_l1clk, width: 4
  wire :dqr_req_lat_dout, width: 4
  wire :rqr_req_lat_l1clk, width: 4
  wire :rqr_req_lat_dout, width: 4
  wire :res_req_lat_l1clk, width: 4
  wire :res_req_lat_dout, width: 4
  wire :ssr_req_lat_l1clk, width: 4
  wire :ssr_req_lat_dout, width: 4
  wire :ssc_req_lat_dout, width: 4
  wire :nns_req_lat_l1clk, width: 4
  wire :nns_req_lat_dout, width: 4
  wire :sir_req_lat_l1clk, width: 4
  wire :sir_req_lat_dout, width: 4
  wire :itm_req_lat_l1clk, width: 4
  wire :itm_req_lat_dout, width: 4
  wire :i_tte_outofrange_lat_dout, width: 4
  wire :iit_req_lat_dout, width: 4
  wire :iln_req_lat_l1clk, width: 4
  wire :iln_req_lat_dout, width: 4
  wire :hst_req_lat_l1clk, width: 4
  wire :hst_req_lat_dout, width: 4
  wire :tlz_req_lat_l1clk, width: 4
  wire :tlz_req_lat_dout, width: 4
  wire :sma_req_lat_l1clk, width: 4
  wire :sma_req_lat_dout, width: 4
  wire :cwq_req_lat_l1clk, width: 4
  wire :cwq_req_lat_dout, width: 4
  wire :ade_req_lat_l1clk, width: 4
  wire :ade_req_lat_dout, width: 4
  wire :iae_req_lat_l1clk, width: 4
  wire :iae_req_lat_dout, width: 4
  wire :ipe_req_lat_dout, width: 4
  wire :ipv_req_lat_l1clk, width: 4
  wire :ipv_req_lat_dout, width: 4
  wire :i_unauth_access_lat_dout, width: 4
  wire :iua_req_lat_l1clk, width: 4
  wire :iua_req_lat_dout, width: 4
  wire :inp_req_lat_l1clk, width: 4
  wire :inp_req_lat_dout, width: 4
  wire :iar_req_lat_l1clk, width: 4
  wire :iar_req_lat_dout, width: 4
  wire :irr_req_lat_l1clk, width: 4
  wire :irr_req_lat_dout, width: 4
  wire :mar_req_lat_l1clk, width: 4
  wire :mar_req_lat_dout, width: 4
  wire :mrr_req_lat_l1clk, width: 4
  wire :mrr_req_lat_dout, width: 4
  wire :pro_req_lat_l1clk, width: 4
  wire :pro_req_lat_dout, width: 4
  wire :ill_req_lat_l1clk, width: 4
  wire :ill_req_lat_dout, width: 4
  wire :don_req_lat_l1clk, width: 4
  wire :don_req_lat_dout, width: 4
  wire :ret_req_lat_l1clk, width: 4
  wire :ret_req_lat_dout, width: 4
  wire :fpd_req_lat_l1clk, width: 4
  wire :fpd_req_lat_dout, width: 4
  wire :snn_req_lat_l1clk, width: 4
  wire :snn_req_lat_dout, width: 4
  wire :sno_req_lat_l1clk, width: 4
  wire :sno_req_lat_dout, width: 4
  wire :fnn_req_lat_l1clk, width: 4
  wire :fnn_req_lat_dout, width: 4
  wire :fno_req_lat_l1clk, width: 4
  wire :fno_req_lat_dout, width: 4
  wire :clw_req_lat_l1clk, width: 4
  wire :clw_req_lat_dout, width: 4
  wire :dtm_req_lat_l1clk, width: 4
  wire :dtm_req_lat_dout, width: 4
  wire :ldf_req_lat_l1clk, width: 4
  wire :ldf_req_lat_dout, width: 4
  wire :stf_req_lat_l1clk, width: 4
  wire :stf_req_lat_dout, width: 4
  wire :dap_req_lat_l1clk, width: 4
  wire :dap_req_lat_dout, width: 4
  wire :vaw_req_lat_l1clk, width: 4
  wire :vaw_req_lat_dout, width: 4
  wire :iaw_req_lat_l1clk, width: 4
  wire :iaw_req_lat_dout, width: 4
  wire :paw_req_lat_l1clk, width: 4
  wire :paw_req_lat_dout, width: 4
  wire :maa_req_lat_l1clk, width: 4
  wire :maa_req_lat_dout, width: 4
  wire :fpe_req_lat_l1clk, width: 4
  wire :fpe_req_lat_dout, width: 4
  wire :fei_req_lat_l1clk, width: 4
  wire :fei_req_lat_dout, width: 4
  wire :fof_req_lat_l1clk, width: 4
  wire :fof_req_lat_dout, width: 4
  wire :pra_req_lat_l1clk, width: 4
  wire :pra_req_lat_dout, width: 4
  wire :dia_req_lat_l1clk, width: 4
  wire :dia_req_lat_dout, width: 4
  wire :ups_req_lat_l1clk, width: 4
  wire :ups_req_lat_dout, width: 4
  wire :dpv_req_lat_l1clk, width: 4
  wire :dpv_req_lat_dout, width: 4
  wire :dnc_req_lat_l1clk, width: 4
  wire :dnc_req_lat_dout, width: 4
  wire :dnf_req_lat_l1clk, width: 4
  wire :dnf_req_lat_dout, width: 4
  wire :dso_req_lat_l1clk, width: 4
  wire :dso_req_lat_dout, width: 4
  wire :tof_req_lat_l1clk, width: 4
  wire :tof_req_lat_dout, width: 4
  wire :dbz_req_lat_l1clk, width: 4
  wire :dbz_req_lat_dout, width: 4
  wire :tcc_req_lat_l1clk, width: 4
  wire :tcc_req_lat_dout, width: 4
  wire :dae_req_lat_l1clk, width: 4
  wire :dae_req_lat_dout, width: 4
  wire :lsr_req_lat_l1clk, width: 4
  wire :lsr_req_lat_dout, width: 4
  wire :irt_req_lat_l1clk, width: 4
  wire :irt_req_lat_dout, width: 4
  wire :drt_req_lat_l1clk, width: 4
  wire :drt_req_lat_dout, width: 4
  wire :d_tte_outofrange_lat_dout, width: 4
  wire :dit_req_lat_dout, width: 4
  wire :pmu_req_lat_l1clk, width: 4
  wire :pmu_req_lat_dout, width: 4
  wire :ime_req_lat_l1clk, width: 4
  wire :ime_req_lat_dout, width: 4
  wire :dme_req_lat_l1clk, width: 4
  wire :dme_req_lat_dout, width: 4
  wire :write_itlb_lat_dout, width: 4
  wire :itw_req_lat_dout, width: 4
  wire :reload_done_lat_dout, width: 4
  wire :htd_req_lat_dout, width: 4
  wire :i_tsb_miss_lat_dout, width: 4
  wire :him_req_lat_dout, width: 4
  wire :d_tsb_miss_lat_dout, width: 4
  wire :hdm_req_lat_dout, width: 4
  wire :ibp_req_lat_l1clk, width: 4
  wire :ibp_req_lat_dout, width: 4
  wire :tct_req_lat_l1clk, width: 4
  wire :tct_req_lat_dout, width: 4
  wire :reset_pre_trap_lat_l1clk, width: 4
  wire :reset_pre_trap_lat_dout, width: 4
  wire :disrupt_pre_trap_lat_l1clk, width: 4
  wire :disrupt_pre_trap_lat_dout, width: 4
  wire :divide_pre_trap_lat_l1clk, width: 4
  wire :divide_pre_trap_lat_dout, width: 4
  wire :long_pre_trap_lat_l1clk, width: 4
  wire :long_pre_trap_lat_dout, width: 4
  wire :fgu_pre_trap_lat_l1clk, width: 4
  wire :fgu_pre_trap_lat_dout, width: 4
  wire :don_ret_pre_trap_lat_l1clk, width: 4
  wire :don_ret_pre_trap_lat_dout, width: 4
  wire :notrap_pre_trap_lat_l1clk, width: 4
  wire :notrap_pre_trap_lat_dout, width: 4
  wire :itw_pre_trap_lat_l1clk, width: 4
  wire :itw_pre_trap_lat_dout, width: 4
  wire :other_pre_trap_lat_l1clk, width: 4
  wire :other_pre_trap_lat_dout, width: 4
  wire :take_ivt_lat_din, width: 4
  wire :take_ivt_lat_dout, width: 4
  wire :trap_taken_lat_l1clk, width: 4
  wire :trap_taken_lat_dout, width: 4
  wire :trap_taken0_lat_l1clk, width: 4
  wire :trap_taken0_lat_dout, width: 4
  wire :trap_taken1_lat_l1clk, width: 4
  wire :trap_taken1_lat_dout, width: 4
  wire :trap_taken2_lat_l1clk, width: 4
  wire :trap_taken2_lat_dout, width: 4
  wire :trap_taken3_lat_l1clk, width: 4
  wire :trap_taken3_lat_dout, width: 4
  wire :trap_taken4_lat_l1clk, width: 4
  wire :trap_taken4_lat_dout, width: 4
  wire :trap_taken5_lat_l1clk, width: 4
  wire :trap_taken5_lat_dout, width: 4
  wire :trap_itw_taken_lat_l1clk, width: 4
  wire :trap_itw_taken_lat_dout, width: 4
  wire :trap_type_lat_dout, width: 9
  wire :trap_type_for_pc_lat_dout, width: 9
  wire :hpstate_hpriv_lat_dout, width: 4
  wire :tl_lat_din, width: 12
  wire :tl_lat_dout, width: 12
  wire :tlz_lat_dout, width: 4
  wire :tl_gt_0_last_lat_dout, width: 4
  wire :wr_gl_lat_din, width: 12
  wire :wr_gl_lat_dout, width: 12
  wire :gl_rest_lat_din, width: 4
  wire :gl_rest_lat_dout, width: 4
  wire :gl_lat_din, width: 10
  wire :gl_lat_dout, width: 10
  wire :tsa_wr_addr_lat_din, width: 10
  wire :tsa_wr_addr_lat_dout, width: 10
  wire :tsa_rd_addr_lat_dout, width: 5
  wire :rmw_addr_lat_dout, width: 5
  wire :rmw_tsa_lat_din, width: 2
  wire :rmw_tsa_lat_dout, width: 2
  wire :pil3_lat_dout, width: 4
  wire :pil2_lat_dout, width: 4
  wire :pil1_lat_dout, width: 4
  wire :pil0_lat_dout, width: 4
  wire :tic_compare_lat_dout, width: 6
  wire :softint3_lat_dout, width: 17
  wire :softint2_lat_dout, width: 17
  wire :softint1_lat_dout, width: 17
  wire :softint0_lat_dout, width: 17
  wire :pstate_ie_lat_dout, width: 4
  wire :int_level_n_lat_din, width: 16
  wire :int_level_n_lat_dout, width: 16
  wire :hintp_lat_din, width: 4
  wire :hintp_lat_dout, width: 4
  wire :tccd_exc_lat_dout, width: 4
  wire :tcud_exc_lat_dout, width: 4
  wire :tic_index_lat_din, width: 2
  wire :tic_index_lat_dout, width: 2
  wire :tpe_exc_lat_dout, width: 4
  wire :tsa_index_lat_din, width: 3
  wire :tsa_index_lat_dout, width: 3
  wire :p_trap_lat_dout, width: 4
  wire :asi_data_lat_dout, width: 17
  wire :enter_red_lat_dout, width: 4
  wire :stb_empty_lat_dout, width: 4
  wire :take_lat_din, width: 11
  wire :take_lat_dout, width: 11
  wire :take_last_lat_din, width: 5
  wire :take_last_lat_dout, width: 5
  wire :thread_sel_lat_l1clk, width: 4
  wire :thread_sel_lat_dout, width: 4
  wire :pstate_am_lat_dout, width: 4
  wire :pc_npc_sel_lat_din, width: 8
  wire :pc_npc_sel_lat_dout, width: 8
  wire :stack_lat_din, width: 4
  wire :stack_lat_dout, width: 4
  wire :check_tel_lat_din, width: 3
  wire :check_tel_lat_dout, width: 3
  wire :pc_valid_lat_din, width: 4
  wire :pc_valid_lat_dout, width: 4
  wire :trap_tid_lat_dout, width: 2
  wire :take_itw_last_lat_din, width: 2
  wire :take_itw_last_lat_dout, width: 2
  wire :pstate_sel_lat_din, width: 3
  wire :pstate_sel_lat_dout, width: 3
  wire :ccr_cwp_asi_tid_lat_din, width: 4
  wire :ccr_cwp_asi_tid_lat_dout, width: 4
  wire :clear_ctl_reg_lat_dout, width: 4
  wire :npc_nonseq_lat_din, width: 5
  wire :npc_nonseq_lat_dout, width: 5
  wire :pc_sel_trap_pc_lat_dout, width: 4
  wire :npc_sel_trap_npc_lat_dout, width: 4
  wire :check_tsa_ecc_lat_din, width: 12
  wire :check_tsa_ecc_lat_dout, width: 12
  wire :shscanid_lat_dout, width: 3
  wire :tl_for_tt_lat_dout, width: 3
  wire :tlz_in_0_0
  wire :tlz_in_1_1
  wire :tlz_in_2_2
  wire :tlz_in_3_3
  wire :wr_gl_data_in_in_0_0
  wire :wr_gl_data_in_in_1_1
  wire :tick3_compare_0_0
  wire :tick3_compare_16_16
  wire :tick2_compare_0_0
  wire :tick2_compare_16_16
  wire :tick1_compare_0_0
  wire :tick1_compare_16_16
  wire :tick0_compare_0_0
  wire :tick0_compare_16_16
  wire :pil3_mask_0_0
  wire :pil3_mask_15_1, width: 15
  wire :pil3_mask_16_16
  wire :pil2_mask_0_0
  wire :pil2_mask_15_1, width: 15
  wire :pil2_mask_16_16
  wire :pil1_mask_0_0
  wire :pil1_mask_15_1, width: 15
  wire :pil1_mask_16_16
  wire :pil0_mask_0_0
  wire :pil0_mask_15_1, width: 15
  wire :pil0_mask_16_16
  wire :sim3_12_0, width: 13
  wire :sim3_13_13
  wire :sim3_14_14
  wire :sim2_12_0, width: 13
  wire :sim2_13_13
  wire :sim2_14_14
  wire :sim1_12_0, width: 13
  wire :sim1_13_13
  wire :sim1_14_14
  wire :sim0_12_0, width: 13
  wire :sim0_13_13
  wire :sim0_14_14
  wire :int_level_n_3_0_0
  wire :int_level_n_3_1_1
  wire :int_level_n_3_2_2
  wire :int_level_n_3_3_3
  wire :int_level_n_2_0_0
  wire :int_level_n_2_1_1
  wire :int_level_n_2_2_2
  wire :int_level_n_2_3_3
  wire :int_level_n_1_0_0
  wire :int_level_n_1_1_1
  wire :int_level_n_1_2_2
  wire :int_level_n_1_3_3
  wire :int_level_n_0_0_0
  wire :int_level_n_0_1_1
  wire :int_level_n_0_2_2
  wire :int_level_n_0_3_3
  wire :tccd_in_0_0
  wire :tccd_in_1_1
  wire :tccd_in_2_2
  wire :tccd_in_3_3
  wire :tcud_in_0_0
  wire :tcud_in_1_1
  wire :tcud_in_2_2
  wire :tcud_in_3_3
  wire :trl_tba_sel_0_0
  wire :trl_tba_sel_1_1
  wire :trl_tba_sel_2_2

  instance :clkgen, TluTrlCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :flush_ifu_last_lat, TluTrlCtlMsffCtlMacroWidth4
  port :tlu_flush_ifu => [:flush_ifu_last_lat, :din]
  port :l1clk => [:flush_ifu_last_lat, :l1clk]
  port :flush_ifu_last_lat_scanin => [:flush_ifu_last_lat, :scan_in]
  port :siclk => [:flush_ifu_last_lat, :siclk]
  port :soclk => [:flush_ifu_last_lat, :soclk]
  port [:flush_ifu_last_lat, :dout] => :flush_ifu_last_lat_dout
  port [:flush_ifu_last_lat, :scan_out] => :flush_ifu_last_lat_scanout

  instance :l1en_per_thread_int_lat, TluTrlCtlMsffCtlMacroWidth4
  port :l1en_per_thread_int_in => [:l1en_per_thread_int_lat, :din]
  port :l1clk => [:l1en_per_thread_int_lat, :l1clk]
  port :l1en_per_thread_int_lat_scanin => [:l1en_per_thread_int_lat, :scan_in]
  port :siclk => [:l1en_per_thread_int_lat, :siclk]
  port :soclk => [:l1en_per_thread_int_lat, :soclk]
  port [:l1en_per_thread_int_lat, :dout] => :l1en_per_thread_int_lat_dout
  port [:l1en_per_thread_int_lat, :scan_out] => :l1en_per_thread_int_lat_scanout

  instance :l1en_don_ret_lat, TluTrlCtlMsffCtlMacroWidth4
  port :l1en_don_ret_in => [:l1en_don_ret_lat, :din]
  port :l1clk => [:l1en_don_ret_lat, :l1clk]
  port :l1en_don_ret_lat_scanin => [:l1en_don_ret_lat, :scan_in]
  port :siclk => [:l1en_don_ret_lat, :siclk]
  port :soclk => [:l1en_don_ret_lat, :soclk]
  port [:l1en_don_ret_lat, :dout] => :l1en_don_ret_lat_dout
  port [:l1en_don_ret_lat, :scan_out] => :l1en_don_ret_lat_scanout

  instance :t3_clken, TluTrlCtlL1clkhdrCtlMacro
  port :l2clk => [:t3_clken, :l2clk]
  port :t3_clken_l1en => [:t3_clken, :l1en]
  port :pce_ov => [:t3_clken, :pce_ov]
  port :stop => [:t3_clken, :stop]
  port :se => [:t3_clken, :se]
  port [:t3_clken, :l1clk] => :l1clk_pm4

  instance :t2_clken, TluTrlCtlL1clkhdrCtlMacro
  port :l2clk => [:t2_clken, :l2clk]
  port :t2_clken_l1en => [:t2_clken, :l1en]
  port :pce_ov => [:t2_clken, :pce_ov]
  port :stop => [:t2_clken, :stop]
  port :se => [:t2_clken, :se]
  port [:t2_clken, :l1clk] => :l1clk_pm3

  instance :t1_clken, TluTrlCtlL1clkhdrCtlMacro
  port :l2clk => [:t1_clken, :l2clk]
  port :t1_clken_l1en => [:t1_clken, :l1en]
  port :pce_ov => [:t1_clken, :pce_ov]
  port :stop => [:t1_clken, :stop]
  port :se => [:t1_clken, :se]
  port [:t1_clken, :l1clk] => :l1clk_pm2

  instance :t0_clken, TluTrlCtlL1clkhdrCtlMacro
  port :l2clk => [:t0_clken, :l2clk]
  port :t0_clken_l1en => [:t0_clken, :l1en]
  port :pce_ov => [:t0_clken, :pce_ov]
  port :stop => [:t0_clken, :stop]
  port :se => [:t0_clken, :se]
  port [:t0_clken, :l1clk] => :l1clk_pm1

  instance :tid_dec_w_lat, TluTrlCtlMsffCtlMacroWidth4
  port :fls_tid_dec_w_in => [:tid_dec_w_lat, :din]
  port :l1clk => [:tid_dec_w_lat, :l1clk]
  port :tid_dec_w_lat_scanin => [:tid_dec_w_lat, :scan_in]
  port :siclk => [:tid_dec_w_lat, :siclk]
  port :soclk => [:tid_dec_w_lat, :soclk]
  port [:tid_dec_w_lat, :dout] => :tid_dec_w_lat_dout
  port [:tid_dec_w_lat, :scan_out] => :tid_dec_w_lat_scanout

  instance :cwq_busy_lat, TluTrlCtlMsffCtlMacroWidth1
  port :cwq_busy_in => [:cwq_busy_lat, :din]
  port :l1clk => [:cwq_busy_lat, :l1clk]
  port :cwq_busy_lat_scanin => [:cwq_busy_lat, :scan_in]
  port :siclk => [:cwq_busy_lat, :siclk]
  port :soclk => [:cwq_busy_lat, :soclk]
  port [:cwq_busy_lat, :dout] => :cwq_busy
  port [:cwq_busy_lat, :scan_out] => :cwq_busy_lat_scanout

  instance :quiesced_lat, TluTrlCtlMsffCtlMacroWidth8
  port :quiesced_lat_din => [:quiesced_lat, :din]
  port :l1clk => [:quiesced_lat, :l1clk]
  port :quiesced_last_lat_scanin => [:quiesced_lat, :scan_in]
  port :siclk => [:quiesced_lat, :siclk]
  port :soclk => [:quiesced_lat, :soclk]
  port [:quiesced_lat, :dout] => :quiesced_lat_dout
  port [:quiesced_lat, :scan_out] => :quiesced_last_lat_scanout

  instance :idl_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pidl_req_in => [:idl_req_lat, :din]
  port :idl_req_lat_l1clk => [:idl_req_lat, :l1clk]
  port :idl_req_lat_scanin => [:idl_req_lat, :scan_in]
  port :siclk => [:idl_req_lat, :siclk]
  port :soclk => [:idl_req_lat, :soclk]
  port [:idl_req_lat, :dout] => :idl_req_lat_dout
  port [:idl_req_lat, :scan_out] => :idl_req_lat_scanout

  instance :i_quiesce_lat, TluTrlCtlMsffCtlMacroWidth4
  port :ftu_ifu_quiesce => [:i_quiesce_lat, :din]
  port :l1clk => [:i_quiesce_lat, :l1clk]
  port :i_quiesce_lat_scanin => [:i_quiesce_lat, :scan_in]
  port :siclk => [:i_quiesce_lat, :siclk]
  port :soclk => [:i_quiesce_lat, :soclk]
  port [:i_quiesce_lat, :dout] => :i_quiesce_lat_dout
  port [:i_quiesce_lat, :scan_out] => :i_quiesce_lat_scanout

  instance :p_quiesce_lat, TluTrlCtlMsffCtlMacroWidth4
  port :pku_quiesce => [:p_quiesce_lat, :din]
  port :l1clk => [:p_quiesce_lat, :l1clk]
  port :p_quiesce_lat_scanin => [:p_quiesce_lat, :scan_in]
  port :siclk => [:p_quiesce_lat, :siclk]
  port :soclk => [:p_quiesce_lat, :soclk]
  port [:p_quiesce_lat, :dout] => :p_quiesce_lat_dout
  port [:p_quiesce_lat, :scan_out] => :p_quiesce_lat_scanout

  instance :ma_busy_lat, TluTrlCtlMsffCtlMacroWidth4
  port :ma_busy_lat_din => [:ma_busy_lat, :din]
  port :l1clk => [:ma_busy_lat, :l1clk]
  port :ma_busy_lat_scanin => [:ma_busy_lat, :scan_in]
  port :siclk => [:ma_busy_lat, :siclk]
  port :soclk => [:ma_busy_lat, :soclk]
  port [:ma_busy_lat, :dout] => :ma_busy_lat_dout
  port [:ma_busy_lat, :scan_out] => :ma_busy_lat_scanout

  instance :core_running_status_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :core_running_status_in => [:core_running_status_lat, :din]
  port :core_running_status_lat_l1clk => [:core_running_status_lat, :l1clk]
  port :core_running_status_lat_scanin => [:core_running_status_lat, :scan_in]
  port :siclk => [:core_running_status_lat, :siclk]
  port :soclk => [:core_running_status_lat, :soclk]
  port [:core_running_status_lat, :dout] => :core_running_status_lat_dout
  port [:core_running_status_lat, :scan_out] => :core_running_status_lat_scanout

  instance :ever_been_running_lat, TluTrlCtlMsffCtlMacroWidth4
  port :ever_been_running_in => [:ever_been_running_lat, :din]
  port :l1clk => [:ever_been_running_lat, :l1clk]
  port :ever_been_running_lat_scanin => [:ever_been_running_lat, :scan_in]
  port :siclk => [:ever_been_running_lat, :siclk]
  port :soclk => [:ever_been_running_lat, :soclk]
  port [:ever_been_running_lat, :dout] => :ever_been_running_lat_dout
  port [:ever_been_running_lat, :scan_out] => :ever_been_running_lat_scanout

  instance :por_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :por_req_in_ntt => [:por_req_lat, :din]
  port :por_req_lat_l1clk => [:por_req_lat, :l1clk]
  port :por_req_lat_scanin => [:por_req_lat, :scan_in]
  port :siclk => [:por_req_lat, :siclk]
  port :soclk => [:por_req_lat, :soclk]
  port [:por_req_lat, :dout] => :por_req_lat_dout
  port [:por_req_lat, :scan_out] => :por_req_lat_scanout

  instance :xir_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pxir_req_in_ntt => [:xir_req_lat, :din]
  port :xir_req_lat_l1clk => [:xir_req_lat, :l1clk]
  port :xir_req_lat_scanin => [:xir_req_lat, :scan_in]
  port :siclk => [:xir_req_lat, :siclk]
  port :soclk => [:xir_req_lat, :soclk]
  port [:xir_req_lat, :dout] => :xir_req_lat_dout
  port [:xir_req_lat, :scan_out] => :xir_req_lat_scanout

  instance :eer_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :peer_req_in_ntt => [:eer_req_lat, :din]
  port :eer_req_lat_l1clk => [:eer_req_lat, :l1clk]
  port :eer_req_lat_scanin => [:eer_req_lat, :scan_in]
  port :siclk => [:eer_req_lat, :siclk]
  port :soclk => [:eer_req_lat, :soclk]
  port [:eer_req_lat, :dout] => :eer_req_lat_dout
  port [:eer_req_lat, :scan_out] => :eer_req_lat_scanout

  instance :icp_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :icp_req_in_ntt => [:icp_req_lat, :din]
  port :icp_req_lat_l1clk => [:icp_req_lat, :l1clk]
  port :icp_req_lat_scanin => [:icp_req_lat, :scan_in]
  port :siclk => [:icp_req_lat, :siclk]
  port :soclk => [:icp_req_lat, :soclk]
  port [:icp_req_lat, :dout] => :icp_req_lat_dout
  port [:icp_req_lat, :scan_out] => :icp_req_lat_scanout

  instance :ftt_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pftt_req_in_ntt => [:ftt_req_lat, :din]
  port :ftt_req_lat_l1clk => [:ftt_req_lat, :l1clk]
  port :ftt_req_lat_scanin => [:ftt_req_lat, :scan_in]
  port :siclk => [:ftt_req_lat, :siclk]
  port :soclk => [:ftt_req_lat, :soclk]
  port [:ftt_req_lat, :dout] => :ftt_req_lat_dout
  port [:ftt_req_lat, :scan_out] => :ftt_req_lat_scanout

  instance :ivt_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pivt_req_in_ntt => [:ivt_req_lat, :din]
  port :ivt_req_lat_l1clk => [:ivt_req_lat, :l1clk]
  port :ivt_req_lat_scanin => [:ivt_req_lat, :scan_in]
  port :siclk => [:ivt_req_lat, :siclk]
  port :soclk => [:ivt_req_lat, :soclk]
  port [:ivt_req_lat, :dout] => :ivt_req_lat_dout
  port [:ivt_req_lat, :scan_out] => :ivt_req_lat_scanout

  instance :mqr_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pmqr_req_in_ntt => [:mqr_req_lat, :din]
  port :mqr_req_lat_l1clk => [:mqr_req_lat, :l1clk]
  port :mqr_req_lat_scanin => [:mqr_req_lat, :scan_in]
  port :siclk => [:mqr_req_lat, :siclk]
  port :soclk => [:mqr_req_lat, :soclk]
  port [:mqr_req_lat, :dout] => :mqr_req_lat_dout
  port [:mqr_req_lat, :scan_out] => :mqr_req_lat_scanout

  instance :dqr_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pdqr_req_in_ntt => [:dqr_req_lat, :din]
  port :dqr_req_lat_l1clk => [:dqr_req_lat, :l1clk]
  port :dqr_req_lat_scanin => [:dqr_req_lat, :scan_in]
  port :siclk => [:dqr_req_lat, :siclk]
  port :soclk => [:dqr_req_lat, :soclk]
  port [:dqr_req_lat, :dout] => :dqr_req_lat_dout
  port [:dqr_req_lat, :scan_out] => :dqr_req_lat_scanout

  instance :rqr_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :prqr_req_in_ntt => [:rqr_req_lat, :din]
  port :rqr_req_lat_l1clk => [:rqr_req_lat, :l1clk]
  port :rqr_req_lat_scanin => [:rqr_req_lat, :scan_in]
  port :siclk => [:rqr_req_lat, :siclk]
  port :soclk => [:rqr_req_lat, :soclk]
  port [:rqr_req_lat, :dout] => :rqr_req_lat_dout
  port [:rqr_req_lat, :scan_out] => :rqr_req_lat_scanout

  instance :res_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pres_req_in_ntt => [:res_req_lat, :din]
  port :res_req_lat_l1clk => [:res_req_lat, :l1clk]
  port :res_req_lat_scanin => [:res_req_lat, :scan_in]
  port :siclk => [:res_req_lat, :siclk]
  port :soclk => [:res_req_lat, :soclk]
  port [:res_req_lat, :dout] => :res_req_lat_dout
  port [:res_req_lat, :scan_out] => :res_req_lat_scanout

  instance :ssr_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pssr_req_in_ntt => [:ssr_req_lat, :din]
  port :ssr_req_lat_l1clk => [:ssr_req_lat, :l1clk]
  port :ssr_req_lat_scanin => [:ssr_req_lat, :scan_in]
  port :siclk => [:ssr_req_lat, :siclk]
  port :soclk => [:ssr_req_lat, :soclk]
  port [:ssr_req_lat, :dout] => :ssr_req_lat_dout
  port [:ssr_req_lat, :scan_out] => :ssr_req_lat_scanout

  instance :ssc_req_lat, TluTrlCtlMsffCtlMacroWidth4
  port :ssc_req_in => [:ssc_req_lat, :din]
  port :l1clk => [:ssc_req_lat, :l1clk]
  port :ssc_req_lat_scanin => [:ssc_req_lat, :scan_in]
  port :siclk => [:ssc_req_lat, :siclk]
  port :soclk => [:ssc_req_lat, :soclk]
  port [:ssc_req_lat, :dout] => :ssc_req_lat_dout
  port [:ssc_req_lat, :scan_out] => :ssc_req_lat_scanout

  instance :nns_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pnns_req_in_ntt => [:nns_req_lat, :din]
  port :nns_req_lat_l1clk => [:nns_req_lat, :l1clk]
  port :nns_req_lat_scanin => [:nns_req_lat, :scan_in]
  port :siclk => [:nns_req_lat, :siclk]
  port :soclk => [:nns_req_lat, :soclk]
  port [:nns_req_lat, :dout] => :nns_req_lat_dout
  port [:nns_req_lat, :scan_out] => :nns_req_lat_scanout

  instance :sir_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :psir_req_in_ntt => [:sir_req_lat, :din]
  port :sir_req_lat_l1clk => [:sir_req_lat, :l1clk]
  port :sir_req_lat_scanin => [:sir_req_lat, :scan_in]
  port :siclk => [:sir_req_lat, :siclk]
  port :soclk => [:sir_req_lat, :soclk]
  port [:sir_req_lat, :dout] => :sir_req_lat_dout
  port [:sir_req_lat, :scan_out] => :sir_req_lat_scanout

  instance :itm_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pitm_req_in_ntt => [:itm_req_lat, :din]
  port :itm_req_lat_l1clk => [:itm_req_lat, :l1clk]
  port :itm_req_lat_scanin => [:itm_req_lat, :scan_in]
  port :siclk => [:itm_req_lat, :siclk]
  port :soclk => [:itm_req_lat, :soclk]
  port [:itm_req_lat, :dout] => :itm_req_lat_dout
  port [:itm_req_lat, :scan_out] => :itm_req_lat_scanout

  instance :i_tte_outofrange_lat, TluTrlCtlMsffCtlMacroWidth4
  port :mmu_i_tte_outofrange => [:i_tte_outofrange_lat, :din]
  port :l1clk => [:i_tte_outofrange_lat, :l1clk]
  port :i_tte_outofrange_lat_scanin => [:i_tte_outofrange_lat, :scan_in]
  port :siclk => [:i_tte_outofrange_lat, :siclk]
  port :soclk => [:i_tte_outofrange_lat, :soclk]
  port [:i_tte_outofrange_lat, :dout] => :i_tte_outofrange_lat_dout
  port [:i_tte_outofrange_lat, :scan_out] => :i_tte_outofrange_lat_scanout

  instance :iit_req_lat, TluTrlCtlMsffCtlMacroWidth4
  port :piit_req_in_ntt => [:iit_req_lat, :din]
  port :l1clk => [:iit_req_lat, :l1clk]
  port :iit_req_lat_scanin => [:iit_req_lat, :scan_in]
  port :siclk => [:iit_req_lat, :siclk]
  port :soclk => [:iit_req_lat, :soclk]
  port [:iit_req_lat, :dout] => :iit_req_lat_dout
  port [:iit_req_lat, :scan_out] => :iit_req_lat_scanout

  instance :iln_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :piln_req_in_ntt => [:iln_req_lat, :din]
  port :iln_req_lat_l1clk => [:iln_req_lat, :l1clk]
  port :iln_req_lat_scanin => [:iln_req_lat, :scan_in]
  port :siclk => [:iln_req_lat, :siclk]
  port :soclk => [:iln_req_lat, :soclk]
  port [:iln_req_lat, :dout] => :iln_req_lat_dout
  port [:iln_req_lat, :scan_out] => :iln_req_lat_scanout

  instance :hst_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :phst_req_in_ntt => [:hst_req_lat, :din]
  port :hst_req_lat_l1clk => [:hst_req_lat, :l1clk]
  port :hst_req_lat_scanin => [:hst_req_lat, :scan_in]
  port :siclk => [:hst_req_lat, :siclk]
  port :soclk => [:hst_req_lat, :soclk]
  port [:hst_req_lat, :dout] => :hst_req_lat_dout
  port [:hst_req_lat, :scan_out] => :hst_req_lat_scanout

  instance :tlz_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :ptlz_req_in_ntt => [:tlz_req_lat, :din]
  port :tlz_req_lat_l1clk => [:tlz_req_lat, :l1clk]
  port :tlz_req_lat_scanin => [:tlz_req_lat, :scan_in]
  port :siclk => [:tlz_req_lat, :siclk]
  port :soclk => [:tlz_req_lat, :soclk]
  port [:tlz_req_lat, :dout] => :tlz_req_lat_dout
  port [:tlz_req_lat, :scan_out] => :tlz_req_lat_scanout

  instance :sma_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :psma_req_in_ntt => [:sma_req_lat, :din]
  port :sma_req_lat_l1clk => [:sma_req_lat, :l1clk]
  port :sma_req_lat_scanin => [:sma_req_lat, :scan_in]
  port :siclk => [:sma_req_lat, :siclk]
  port :soclk => [:sma_req_lat, :soclk]
  port [:sma_req_lat, :dout] => :sma_req_lat_dout
  port [:sma_req_lat, :scan_out] => :sma_req_lat_scanout

  instance :cwq_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pcwq_req_in_ntt => [:cwq_req_lat, :din]
  port :cwq_req_lat_l1clk => [:cwq_req_lat, :l1clk]
  port :cwq_req_lat_scanin => [:cwq_req_lat, :scan_in]
  port :siclk => [:cwq_req_lat, :siclk]
  port :soclk => [:cwq_req_lat, :soclk]
  port [:cwq_req_lat, :dout] => :cwq_req_lat_dout
  port [:cwq_req_lat, :scan_out] => :cwq_req_lat_scanout

  instance :ade_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pade_req_in_ntt => [:ade_req_lat, :din]
  port :ade_req_lat_l1clk => [:ade_req_lat, :l1clk]
  port :ade_req_lat_scanin => [:ade_req_lat, :scan_in]
  port :siclk => [:ade_req_lat, :siclk]
  port :soclk => [:ade_req_lat, :soclk]
  port [:ade_req_lat, :dout] => :ade_req_lat_dout
  port [:ade_req_lat, :scan_out] => :ade_req_lat_scanout

  instance :iae_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :piae_req_in_ntt => [:iae_req_lat, :din]
  port :iae_req_lat_l1clk => [:iae_req_lat, :l1clk]
  port :iae_req_lat_scanin => [:iae_req_lat, :scan_in]
  port :siclk => [:iae_req_lat, :siclk]
  port :soclk => [:iae_req_lat, :soclk]
  port [:iae_req_lat, :dout] => :iae_req_lat_dout
  port [:iae_req_lat, :scan_out] => :iae_req_lat_scanout

  instance :ipe_req_lat, TluTrlCtlMsffCtlMacroWidth4
  port :pipe_req_in_ntt => [:ipe_req_lat, :din]
  port :l1clk => [:ipe_req_lat, :l1clk]
  port :ipe_req_lat_scanin => [:ipe_req_lat, :scan_in]
  port :siclk => [:ipe_req_lat, :siclk]
  port :soclk => [:ipe_req_lat, :soclk]
  port [:ipe_req_lat, :dout] => :ipe_req_lat_dout
  port [:ipe_req_lat, :scan_out] => :ipe_req_lat_scanout

  instance :ipv_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pipv_req_in_ntt => [:ipv_req_lat, :din]
  port :ipv_req_lat_l1clk => [:ipv_req_lat, :l1clk]
  port :ipv_req_lat_scanin => [:ipv_req_lat, :scan_in]
  port :siclk => [:ipv_req_lat, :siclk]
  port :soclk => [:ipv_req_lat, :soclk]
  port [:ipv_req_lat, :dout] => :ipv_req_lat_dout
  port [:ipv_req_lat, :scan_out] => :ipv_req_lat_scanout

  instance :i_unauth_access_lat, TluTrlCtlMsffCtlMacroWidth4
  port :mmu_i_unauth_access => [:i_unauth_access_lat, :din]
  port :l1clk => [:i_unauth_access_lat, :l1clk]
  port :i_unauth_access_lat_scanin => [:i_unauth_access_lat, :scan_in]
  port :siclk => [:i_unauth_access_lat, :siclk]
  port :soclk => [:i_unauth_access_lat, :soclk]
  port [:i_unauth_access_lat, :dout] => :i_unauth_access_lat_dout
  port [:i_unauth_access_lat, :scan_out] => :i_unauth_access_lat_scanout

  instance :iua_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :piua_req_in_ntt => [:iua_req_lat, :din]
  port :iua_req_lat_l1clk => [:iua_req_lat, :l1clk]
  port :iua_req_lat_scanin => [:iua_req_lat, :scan_in]
  port :siclk => [:iua_req_lat, :siclk]
  port :soclk => [:iua_req_lat, :soclk]
  port [:iua_req_lat, :dout] => :iua_req_lat_dout
  port [:iua_req_lat, :scan_out] => :iua_req_lat_scanout

  instance :inp_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pinp_req_in_ntt => [:inp_req_lat, :din]
  port :inp_req_lat_l1clk => [:inp_req_lat, :l1clk]
  port :inp_req_lat_scanin => [:inp_req_lat, :scan_in]
  port :siclk => [:inp_req_lat, :siclk]
  port :soclk => [:inp_req_lat, :soclk]
  port [:inp_req_lat, :dout] => :inp_req_lat_dout
  port [:inp_req_lat, :scan_out] => :inp_req_lat_scanout

  instance :iar_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :piar_req_in_ntt => [:iar_req_lat, :din]
  port :iar_req_lat_l1clk => [:iar_req_lat, :l1clk]
  port :iar_req_lat_scanin => [:iar_req_lat, :scan_in]
  port :siclk => [:iar_req_lat, :siclk]
  port :soclk => [:iar_req_lat, :soclk]
  port [:iar_req_lat, :dout] => :iar_req_lat_dout
  port [:iar_req_lat, :scan_out] => :iar_req_lat_scanout

  instance :irr_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pirr_req_in_ntt => [:irr_req_lat, :din]
  port :irr_req_lat_l1clk => [:irr_req_lat, :l1clk]
  port :irr_req_lat_scanin => [:irr_req_lat, :scan_in]
  port :siclk => [:irr_req_lat, :siclk]
  port :soclk => [:irr_req_lat, :soclk]
  port [:irr_req_lat, :dout] => :irr_req_lat_dout
  port [:irr_req_lat, :scan_out] => :irr_req_lat_scanout

  instance :mar_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pmar_req_in_ntt => [:mar_req_lat, :din]
  port :mar_req_lat_l1clk => [:mar_req_lat, :l1clk]
  port :mar_req_lat_scanin => [:mar_req_lat, :scan_in]
  port :siclk => [:mar_req_lat, :siclk]
  port :soclk => [:mar_req_lat, :soclk]
  port [:mar_req_lat, :dout] => :mar_req_lat_dout
  port [:mar_req_lat, :scan_out] => :mar_req_lat_scanout

  instance :mrr_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pmrr_req_in_ntt => [:mrr_req_lat, :din]
  port :mrr_req_lat_l1clk => [:mrr_req_lat, :l1clk]
  port :mrr_req_lat_scanin => [:mrr_req_lat, :scan_in]
  port :siclk => [:mrr_req_lat, :siclk]
  port :soclk => [:mrr_req_lat, :soclk]
  port [:mrr_req_lat, :dout] => :mrr_req_lat_dout
  port [:mrr_req_lat, :scan_out] => :mrr_req_lat_scanout

  instance :pro_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :ppro_req_in_ntt => [:pro_req_lat, :din]
  port :pro_req_lat_l1clk => [:pro_req_lat, :l1clk]
  port :pro_req_lat_scanin => [:pro_req_lat, :scan_in]
  port :siclk => [:pro_req_lat, :siclk]
  port :soclk => [:pro_req_lat, :soclk]
  port [:pro_req_lat, :dout] => :pro_req_lat_dout
  port [:pro_req_lat, :scan_out] => :pro_req_lat_scanout

  instance :ill_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pill_req_in_ntt => [:ill_req_lat, :din]
  port :ill_req_lat_l1clk => [:ill_req_lat, :l1clk]
  port :ill_req_lat_scanin => [:ill_req_lat, :scan_in]
  port :siclk => [:ill_req_lat, :siclk]
  port :soclk => [:ill_req_lat, :soclk]
  port [:ill_req_lat, :dout] => :ill_req_lat_dout
  port [:ill_req_lat, :scan_out] => :ill_req_lat_scanout

  instance :don_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pdon_req_in_ntt => [:don_req_lat, :din]
  port :don_req_lat_l1clk => [:don_req_lat, :l1clk]
  port :don_req_lat_scanin => [:don_req_lat, :scan_in]
  port :siclk => [:don_req_lat, :siclk]
  port :soclk => [:don_req_lat, :soclk]
  port [:don_req_lat, :dout] => :don_req_lat_dout
  port [:don_req_lat, :scan_out] => :don_req_lat_scanout

  instance :ret_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pret_req_in_ntt => [:ret_req_lat, :din]
  port :ret_req_lat_l1clk => [:ret_req_lat, :l1clk]
  port :ret_req_lat_scanin => [:ret_req_lat, :scan_in]
  port :siclk => [:ret_req_lat, :siclk]
  port :soclk => [:ret_req_lat, :soclk]
  port [:ret_req_lat, :dout] => :ret_req_lat_dout
  port [:ret_req_lat, :scan_out] => :ret_req_lat_scanout

  instance :fpd_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pfpd_req_in_ntt => [:fpd_req_lat, :din]
  port :fpd_req_lat_l1clk => [:fpd_req_lat, :l1clk]
  port :fpd_req_lat_scanin => [:fpd_req_lat, :scan_in]
  port :siclk => [:fpd_req_lat, :siclk]
  port :soclk => [:fpd_req_lat, :soclk]
  port [:fpd_req_lat, :dout] => :fpd_req_lat_dout
  port [:fpd_req_lat, :scan_out] => :fpd_req_lat_scanout

  instance :snn_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :psnn_req_in_ntt => [:snn_req_lat, :din]
  port :snn_req_lat_l1clk => [:snn_req_lat, :l1clk]
  port :snn_req_lat_scanin => [:snn_req_lat, :scan_in]
  port :siclk => [:snn_req_lat, :siclk]
  port :soclk => [:snn_req_lat, :soclk]
  port [:snn_req_lat, :dout] => :snn_req_lat_dout
  port [:snn_req_lat, :scan_out] => :snn_req_lat_scanout

  instance :sno_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :psno_req_in_ntt => [:sno_req_lat, :din]
  port :sno_req_lat_l1clk => [:sno_req_lat, :l1clk]
  port :sno_req_lat_scanin => [:sno_req_lat, :scan_in]
  port :siclk => [:sno_req_lat, :siclk]
  port :soclk => [:sno_req_lat, :soclk]
  port [:sno_req_lat, :dout] => :sno_req_lat_dout
  port [:sno_req_lat, :scan_out] => :sno_req_lat_scanout

  instance :fnn_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pfnn_req_in_ntt => [:fnn_req_lat, :din]
  port :fnn_req_lat_l1clk => [:fnn_req_lat, :l1clk]
  port :fnn_req_lat_scanin => [:fnn_req_lat, :scan_in]
  port :siclk => [:fnn_req_lat, :siclk]
  port :soclk => [:fnn_req_lat, :soclk]
  port [:fnn_req_lat, :dout] => :fnn_req_lat_dout
  port [:fnn_req_lat, :scan_out] => :fnn_req_lat_scanout

  instance :fno_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pfno_req_in_ntt => [:fno_req_lat, :din]
  port :fno_req_lat_l1clk => [:fno_req_lat, :l1clk]
  port :fno_req_lat_scanin => [:fno_req_lat, :scan_in]
  port :siclk => [:fno_req_lat, :siclk]
  port :soclk => [:fno_req_lat, :soclk]
  port [:fno_req_lat, :dout] => :fno_req_lat_dout
  port [:fno_req_lat, :scan_out] => :fno_req_lat_scanout

  instance :clw_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pclw_req_in_ntt => [:clw_req_lat, :din]
  port :clw_req_lat_l1clk => [:clw_req_lat, :l1clk]
  port :clw_req_lat_scanin => [:clw_req_lat, :scan_in]
  port :siclk => [:clw_req_lat, :siclk]
  port :soclk => [:clw_req_lat, :soclk]
  port [:clw_req_lat, :dout] => :clw_req_lat_dout
  port [:clw_req_lat, :scan_out] => :clw_req_lat_scanout

  instance :dtm_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pdtm_req_in_ntt => [:dtm_req_lat, :din]
  port :dtm_req_lat_l1clk => [:dtm_req_lat, :l1clk]
  port :dtm_req_lat_scanin => [:dtm_req_lat, :scan_in]
  port :siclk => [:dtm_req_lat, :siclk]
  port :soclk => [:dtm_req_lat, :soclk]
  port [:dtm_req_lat, :dout] => :dtm_req_lat_dout
  port [:dtm_req_lat, :scan_out] => :dtm_req_lat_scanout

  instance :ldf_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pldf_req_in_ntt => [:ldf_req_lat, :din]
  port :ldf_req_lat_l1clk => [:ldf_req_lat, :l1clk]
  port :ldf_req_lat_scanin => [:ldf_req_lat, :scan_in]
  port :siclk => [:ldf_req_lat, :siclk]
  port :soclk => [:ldf_req_lat, :soclk]
  port [:ldf_req_lat, :dout] => :ldf_req_lat_dout
  port [:ldf_req_lat, :scan_out] => :ldf_req_lat_scanout

  instance :stf_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pstf_req_in_ntt => [:stf_req_lat, :din]
  port :stf_req_lat_l1clk => [:stf_req_lat, :l1clk]
  port :stf_req_lat_scanin => [:stf_req_lat, :scan_in]
  port :siclk => [:stf_req_lat, :siclk]
  port :soclk => [:stf_req_lat, :soclk]
  port [:stf_req_lat, :dout] => :stf_req_lat_dout
  port [:stf_req_lat, :scan_out] => :stf_req_lat_scanout

  instance :dap_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pdap_req_in_ntt => [:dap_req_lat, :din]
  port :dap_req_lat_l1clk => [:dap_req_lat, :l1clk]
  port :dap_req_lat_scanin => [:dap_req_lat, :scan_in]
  port :siclk => [:dap_req_lat, :siclk]
  port :soclk => [:dap_req_lat, :soclk]
  port [:dap_req_lat, :dout] => :dap_req_lat_dout
  port [:dap_req_lat, :scan_out] => :dap_req_lat_scanout

  instance :vaw_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pvaw_req_in_ntt => [:vaw_req_lat, :din]
  port :vaw_req_lat_l1clk => [:vaw_req_lat, :l1clk]
  port :vaw_req_lat_scanin => [:vaw_req_lat, :scan_in]
  port :siclk => [:vaw_req_lat, :siclk]
  port :soclk => [:vaw_req_lat, :soclk]
  port [:vaw_req_lat, :dout] => :vaw_req_lat_dout
  port [:vaw_req_lat, :scan_out] => :vaw_req_lat_scanout

  instance :iaw_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :piaw_req_in_ntt => [:iaw_req_lat, :din]
  port :iaw_req_lat_l1clk => [:iaw_req_lat, :l1clk]
  port :iaw_req_lat_scanin => [:iaw_req_lat, :scan_in]
  port :siclk => [:iaw_req_lat, :siclk]
  port :soclk => [:iaw_req_lat, :soclk]
  port [:iaw_req_lat, :dout] => :iaw_req_lat_dout
  port [:iaw_req_lat, :scan_out] => :iaw_req_lat_scanout

  instance :paw_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :ppaw_req_in_ntt => [:paw_req_lat, :din]
  port :paw_req_lat_l1clk => [:paw_req_lat, :l1clk]
  port :paw_req_lat_scanin => [:paw_req_lat, :scan_in]
  port :siclk => [:paw_req_lat, :siclk]
  port :soclk => [:paw_req_lat, :soclk]
  port [:paw_req_lat, :dout] => :paw_req_lat_dout
  port [:paw_req_lat, :scan_out] => :paw_req_lat_scanout

  instance :maa_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pmaa_req_in_ntt => [:maa_req_lat, :din]
  port :maa_req_lat_l1clk => [:maa_req_lat, :l1clk]
  port :maa_req_lat_scanin => [:maa_req_lat, :scan_in]
  port :siclk => [:maa_req_lat, :siclk]
  port :soclk => [:maa_req_lat, :soclk]
  port [:maa_req_lat, :dout] => :maa_req_lat_dout
  port [:maa_req_lat, :scan_out] => :maa_req_lat_scanout

  instance :fpe_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pfpe_req_in_ntt => [:fpe_req_lat, :din]
  port :fpe_req_lat_l1clk => [:fpe_req_lat, :l1clk]
  port :fpe_req_lat_scanin => [:fpe_req_lat, :scan_in]
  port :siclk => [:fpe_req_lat, :siclk]
  port :soclk => [:fpe_req_lat, :soclk]
  port [:fpe_req_lat, :dout] => :fpe_req_lat_dout
  port [:fpe_req_lat, :scan_out] => :fpe_req_lat_scanout

  instance :fei_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pfei_req_in_ntt => [:fei_req_lat, :din]
  port :fei_req_lat_l1clk => [:fei_req_lat, :l1clk]
  port :fei_req_lat_scanin => [:fei_req_lat, :scan_in]
  port :siclk => [:fei_req_lat, :siclk]
  port :soclk => [:fei_req_lat, :soclk]
  port [:fei_req_lat, :dout] => :fei_req_lat_dout
  port [:fei_req_lat, :scan_out] => :fei_req_lat_scanout

  instance :fof_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pfof_req_in_ntt => [:fof_req_lat, :din]
  port :fof_req_lat_l1clk => [:fof_req_lat, :l1clk]
  port :fof_req_lat_scanin => [:fof_req_lat, :scan_in]
  port :siclk => [:fof_req_lat, :siclk]
  port :soclk => [:fof_req_lat, :soclk]
  port [:fof_req_lat, :dout] => :fof_req_lat_dout
  port [:fof_req_lat, :scan_out] => :fof_req_lat_scanout

  instance :pra_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :ppra_req_in_ntt => [:pra_req_lat, :din]
  port :pra_req_lat_l1clk => [:pra_req_lat, :l1clk]
  port :pra_req_lat_scanin => [:pra_req_lat, :scan_in]
  port :siclk => [:pra_req_lat, :siclk]
  port :soclk => [:pra_req_lat, :soclk]
  port [:pra_req_lat, :dout] => :pra_req_lat_dout
  port [:pra_req_lat, :scan_out] => :pra_req_lat_scanout

  instance :dia_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pdia_req_in_ntt => [:dia_req_lat, :din]
  port :dia_req_lat_l1clk => [:dia_req_lat, :l1clk]
  port :dia_req_lat_scanin => [:dia_req_lat, :scan_in]
  port :siclk => [:dia_req_lat, :siclk]
  port :soclk => [:dia_req_lat, :soclk]
  port [:dia_req_lat, :dout] => :dia_req_lat_dout
  port [:dia_req_lat, :scan_out] => :dia_req_lat_scanout

  instance :ups_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pups_req_in_ntt => [:ups_req_lat, :din]
  port :ups_req_lat_l1clk => [:ups_req_lat, :l1clk]
  port :ups_req_lat_scanin => [:ups_req_lat, :scan_in]
  port :siclk => [:ups_req_lat, :siclk]
  port :soclk => [:ups_req_lat, :soclk]
  port [:ups_req_lat, :dout] => :ups_req_lat_dout
  port [:ups_req_lat, :scan_out] => :ups_req_lat_scanout

  instance :dpv_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pdpv_req_in_ntt => [:dpv_req_lat, :din]
  port :dpv_req_lat_l1clk => [:dpv_req_lat, :l1clk]
  port :dpv_req_lat_scanin => [:dpv_req_lat, :scan_in]
  port :siclk => [:dpv_req_lat, :siclk]
  port :soclk => [:dpv_req_lat, :soclk]
  port [:dpv_req_lat, :dout] => :dpv_req_lat_dout
  port [:dpv_req_lat, :scan_out] => :dpv_req_lat_scanout

  instance :dnc_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pdnc_req_in_ntt => [:dnc_req_lat, :din]
  port :dnc_req_lat_l1clk => [:dnc_req_lat, :l1clk]
  port :dnc_req_lat_scanin => [:dnc_req_lat, :scan_in]
  port :siclk => [:dnc_req_lat, :siclk]
  port :soclk => [:dnc_req_lat, :soclk]
  port [:dnc_req_lat, :dout] => :dnc_req_lat_dout
  port [:dnc_req_lat, :scan_out] => :dnc_req_lat_scanout

  instance :dnf_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pdnf_req_in_ntt => [:dnf_req_lat, :din]
  port :dnf_req_lat_l1clk => [:dnf_req_lat, :l1clk]
  port :dnf_req_lat_scanin => [:dnf_req_lat, :scan_in]
  port :siclk => [:dnf_req_lat, :siclk]
  port :soclk => [:dnf_req_lat, :soclk]
  port [:dnf_req_lat, :dout] => :dnf_req_lat_dout
  port [:dnf_req_lat, :scan_out] => :dnf_req_lat_scanout

  instance :dso_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pdso_req_in_ntt => [:dso_req_lat, :din]
  port :dso_req_lat_l1clk => [:dso_req_lat, :l1clk]
  port :dso_req_lat_scanin => [:dso_req_lat, :scan_in]
  port :siclk => [:dso_req_lat, :siclk]
  port :soclk => [:dso_req_lat, :soclk]
  port [:dso_req_lat, :dout] => :dso_req_lat_dout
  port [:dso_req_lat, :scan_out] => :dso_req_lat_scanout

  instance :tof_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :ptof_req_in_ntt => [:tof_req_lat, :din]
  port :tof_req_lat_l1clk => [:tof_req_lat, :l1clk]
  port :tof_req_lat_scanin => [:tof_req_lat, :scan_in]
  port :siclk => [:tof_req_lat, :siclk]
  port :soclk => [:tof_req_lat, :soclk]
  port [:tof_req_lat, :dout] => :tof_req_lat_dout
  port [:tof_req_lat, :scan_out] => :tof_req_lat_scanout

  instance :dbz_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pdbz_req_in_ntt => [:dbz_req_lat, :din]
  port :dbz_req_lat_l1clk => [:dbz_req_lat, :l1clk]
  port :dbz_req_lat_scanin => [:dbz_req_lat, :scan_in]
  port :siclk => [:dbz_req_lat, :siclk]
  port :soclk => [:dbz_req_lat, :soclk]
  port [:dbz_req_lat, :dout] => :dbz_req_lat_dout
  port [:dbz_req_lat, :scan_out] => :dbz_req_lat_scanout

  instance :tcc_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :ptcc_req_in_ntt => [:tcc_req_lat, :din]
  port :tcc_req_lat_l1clk => [:tcc_req_lat, :l1clk]
  port :tcc_req_lat_scanin => [:tcc_req_lat, :scan_in]
  port :siclk => [:tcc_req_lat, :siclk]
  port :soclk => [:tcc_req_lat, :soclk]
  port [:tcc_req_lat, :dout] => :tcc_req_lat_dout
  port [:tcc_req_lat, :scan_out] => :tcc_req_lat_scanout

  instance :dae_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pdae_req_in_ntt => [:dae_req_lat, :din]
  port :dae_req_lat_l1clk => [:dae_req_lat, :l1clk]
  port :dae_req_lat_scanin => [:dae_req_lat, :scan_in]
  port :siclk => [:dae_req_lat, :siclk]
  port :soclk => [:dae_req_lat, :soclk]
  port [:dae_req_lat, :dout] => :dae_req_lat_dout
  port [:dae_req_lat, :scan_out] => :dae_req_lat_scanout

  instance :lsr_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :plsr_req_in => [:lsr_req_lat, :din]
  port :lsr_req_lat_l1clk => [:lsr_req_lat, :l1clk]
  port :lsr_req_lat_scanin => [:lsr_req_lat, :scan_in]
  port :siclk => [:lsr_req_lat, :siclk]
  port :soclk => [:lsr_req_lat, :soclk]
  port [:lsr_req_lat, :dout] => :lsr_req_lat_dout
  port [:lsr_req_lat, :scan_out] => :lsr_req_lat_scanout

  instance :irt_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pirt_req_in_ntt => [:irt_req_lat, :din]
  port :irt_req_lat_l1clk => [:irt_req_lat, :l1clk]
  port :irt_req_lat_scanin => [:irt_req_lat, :scan_in]
  port :siclk => [:irt_req_lat, :siclk]
  port :soclk => [:irt_req_lat, :soclk]
  port [:irt_req_lat, :dout] => :irt_req_lat_dout
  port [:irt_req_lat, :scan_out] => :irt_req_lat_scanout

  instance :drt_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pdrt_req_in_ntt => [:drt_req_lat, :din]
  port :drt_req_lat_l1clk => [:drt_req_lat, :l1clk]
  port :drt_req_lat_scanin => [:drt_req_lat, :scan_in]
  port :siclk => [:drt_req_lat, :siclk]
  port :soclk => [:drt_req_lat, :soclk]
  port [:drt_req_lat, :dout] => :drt_req_lat_dout
  port [:drt_req_lat, :scan_out] => :drt_req_lat_scanout

  instance :d_tte_outofrange_lat, TluTrlCtlMsffCtlMacroWidth4
  port :mmu_d_tte_outofrange => [:d_tte_outofrange_lat, :din]
  port :l1clk => [:d_tte_outofrange_lat, :l1clk]
  port :d_tte_outofrange_lat_scanin => [:d_tte_outofrange_lat, :scan_in]
  port :siclk => [:d_tte_outofrange_lat, :siclk]
  port :soclk => [:d_tte_outofrange_lat, :soclk]
  port [:d_tte_outofrange_lat, :dout] => :d_tte_outofrange_lat_dout
  port [:d_tte_outofrange_lat, :scan_out] => :d_tte_outofrange_lat_scanout

  instance :dit_req_lat, TluTrlCtlMsffCtlMacroWidth4
  port :pdit_req_in_ntt => [:dit_req_lat, :din]
  port :l1clk => [:dit_req_lat, :l1clk]
  port :dit_req_lat_scanin => [:dit_req_lat, :scan_in]
  port :siclk => [:dit_req_lat, :siclk]
  port :soclk => [:dit_req_lat, :soclk]
  port [:dit_req_lat, :dout] => :dit_req_lat_dout
  port [:dit_req_lat, :scan_out] => :dit_req_lat_scanout

  instance :pmu_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :ppmu_req_in_ntt => [:pmu_req_lat, :din]
  port :pmu_req_lat_l1clk => [:pmu_req_lat, :l1clk]
  port :pmu_req_lat_scanin => [:pmu_req_lat, :scan_in]
  port :siclk => [:pmu_req_lat, :siclk]
  port :soclk => [:pmu_req_lat, :soclk]
  port [:pmu_req_lat, :dout] => :pmu_req_lat_dout
  port [:pmu_req_lat, :scan_out] => :pmu_req_lat_scanout

  instance :ime_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pime_req_in_ntt => [:ime_req_lat, :din]
  port :ime_req_lat_l1clk => [:ime_req_lat, :l1clk]
  port :ime_req_lat_scanin => [:ime_req_lat, :scan_in]
  port :siclk => [:ime_req_lat, :siclk]
  port :soclk => [:ime_req_lat, :soclk]
  port [:ime_req_lat, :dout] => :ime_req_lat_dout
  port [:ime_req_lat, :scan_out] => :ime_req_lat_scanout

  instance :dme_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pdme_req_in_ntt => [:dme_req_lat, :din]
  port :dme_req_lat_l1clk => [:dme_req_lat, :l1clk]
  port :dme_req_lat_scanin => [:dme_req_lat, :scan_in]
  port :siclk => [:dme_req_lat, :siclk]
  port :soclk => [:dme_req_lat, :soclk]
  port [:dme_req_lat, :dout] => :dme_req_lat_dout
  port [:dme_req_lat, :scan_out] => :dme_req_lat_scanout

  instance :write_itlb_lat, TluTrlCtlMsffCtlMacroWidth4
  port :mmu_write_itlb => [:write_itlb_lat, :din]
  port :l1clk => [:write_itlb_lat, :l1clk]
  port :write_itlb_lat_scanin => [:write_itlb_lat, :scan_in]
  port :siclk => [:write_itlb_lat, :siclk]
  port :soclk => [:write_itlb_lat, :soclk]
  port [:write_itlb_lat, :dout] => :write_itlb_lat_dout
  port [:write_itlb_lat, :scan_out] => :write_itlb_lat_scanout

  instance :itw_req_lat, TluTrlCtlMsffCtlMacroWidth4
  port :pitw_req_in => [:itw_req_lat, :din]
  port :l1clk => [:itw_req_lat, :l1clk]
  port :itw_req_lat_scanin => [:itw_req_lat, :scan_in]
  port :siclk => [:itw_req_lat, :siclk]
  port :soclk => [:itw_req_lat, :soclk]
  port [:itw_req_lat, :dout] => :itw_req_lat_dout
  port [:itw_req_lat, :scan_out] => :itw_req_lat_scanout

  instance :reload_done_lat, TluTrlCtlMsffCtlMacroWidth4
  port :mmu_reload_done => [:reload_done_lat, :din]
  port :l1clk => [:reload_done_lat, :l1clk]
  port :reload_done_lat_scanin => [:reload_done_lat, :scan_in]
  port :siclk => [:reload_done_lat, :siclk]
  port :soclk => [:reload_done_lat, :soclk]
  port [:reload_done_lat, :dout] => :reload_done_lat_dout
  port [:reload_done_lat, :scan_out] => :reload_done_lat_scanout

  instance :htd_req_lat, TluTrlCtlMsffCtlMacroWidth4
  port :phtd_req_in => [:htd_req_lat, :din]
  port :l1clk => [:htd_req_lat, :l1clk]
  port :htd_req_lat_scanin => [:htd_req_lat, :scan_in]
  port :siclk => [:htd_req_lat, :siclk]
  port :soclk => [:htd_req_lat, :soclk]
  port [:htd_req_lat, :dout] => :htd_req_lat_dout
  port [:htd_req_lat, :scan_out] => :htd_req_lat_scanout

  instance :i_tsb_miss_lat, TluTrlCtlMsffCtlMacroWidth4
  port :mmu_i_tsb_miss => [:i_tsb_miss_lat, :din]
  port :l1clk => [:i_tsb_miss_lat, :l1clk]
  port :i_tsb_miss_lat_scanin => [:i_tsb_miss_lat, :scan_in]
  port :siclk => [:i_tsb_miss_lat, :siclk]
  port :soclk => [:i_tsb_miss_lat, :soclk]
  port [:i_tsb_miss_lat, :dout] => :i_tsb_miss_lat_dout
  port [:i_tsb_miss_lat, :scan_out] => :i_tsb_miss_lat_scanout

  instance :him_req_lat, TluTrlCtlMsffCtlMacroWidth4
  port :phim_req_in_ntt => [:him_req_lat, :din]
  port :l1clk => [:him_req_lat, :l1clk]
  port :him_req_lat_scanin => [:him_req_lat, :scan_in]
  port :siclk => [:him_req_lat, :siclk]
  port :soclk => [:him_req_lat, :soclk]
  port [:him_req_lat, :dout] => :him_req_lat_dout
  port [:him_req_lat, :scan_out] => :him_req_lat_scanout

  instance :d_tsb_miss_lat, TluTrlCtlMsffCtlMacroWidth4
  port :mmu_d_tsb_miss => [:d_tsb_miss_lat, :din]
  port :l1clk => [:d_tsb_miss_lat, :l1clk]
  port :d_tsb_miss_lat_scanin => [:d_tsb_miss_lat, :scan_in]
  port :siclk => [:d_tsb_miss_lat, :siclk]
  port :soclk => [:d_tsb_miss_lat, :soclk]
  port [:d_tsb_miss_lat, :dout] => :d_tsb_miss_lat_dout
  port [:d_tsb_miss_lat, :scan_out] => :d_tsb_miss_lat_scanout

  instance :hdm_req_lat, TluTrlCtlMsffCtlMacroWidth4
  port :phdm_req_in_ntt => [:hdm_req_lat, :din]
  port :l1clk => [:hdm_req_lat, :l1clk]
  port :hdm_req_lat_scanin => [:hdm_req_lat, :scan_in]
  port :siclk => [:hdm_req_lat, :siclk]
  port :soclk => [:hdm_req_lat, :soclk]
  port [:hdm_req_lat, :dout] => :hdm_req_lat_dout
  port [:hdm_req_lat, :scan_out] => :hdm_req_lat_scanout

  instance :ibp_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :pibp_req_in_ntt => [:ibp_req_lat, :din]
  port :ibp_req_lat_l1clk => [:ibp_req_lat, :l1clk]
  port :ibp_req_lat_scanin => [:ibp_req_lat, :scan_in]
  port :siclk => [:ibp_req_lat, :siclk]
  port :soclk => [:ibp_req_lat, :soclk]
  port [:ibp_req_lat, :dout] => :ibp_req_lat_dout
  port [:ibp_req_lat, :scan_out] => :ibp_req_lat_scanout

  instance :tct_req_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :ptct_req_in_ntt => [:tct_req_lat, :din]
  port :tct_req_lat_l1clk => [:tct_req_lat, :l1clk]
  port :tct_req_lat_scanin => [:tct_req_lat, :scan_in]
  port :siclk => [:tct_req_lat, :siclk]
  port :soclk => [:tct_req_lat, :soclk]
  port [:tct_req_lat, :dout] => :tct_req_lat_dout
  port [:tct_req_lat, :scan_out] => :tct_req_lat_scanout

  instance :reset_pre_trap_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :reset_pre_trap_in => [:reset_pre_trap_lat, :din]
  port :reset_pre_trap_lat_l1clk => [:reset_pre_trap_lat, :l1clk]
  port :reset_pre_trap_lat_scanin => [:reset_pre_trap_lat, :scan_in]
  port :siclk => [:reset_pre_trap_lat, :siclk]
  port :soclk => [:reset_pre_trap_lat, :soclk]
  port [:reset_pre_trap_lat, :dout] => :reset_pre_trap_lat_dout
  port [:reset_pre_trap_lat, :scan_out] => :reset_pre_trap_lat_scanout

  instance :disrupt_pre_trap_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :disrupt_pre_trap_in => [:disrupt_pre_trap_lat, :din]
  port :disrupt_pre_trap_lat_l1clk => [:disrupt_pre_trap_lat, :l1clk]
  port :disrupt_pre_trap_lat_scanin => [:disrupt_pre_trap_lat, :scan_in]
  port :siclk => [:disrupt_pre_trap_lat, :siclk]
  port :soclk => [:disrupt_pre_trap_lat, :soclk]
  port [:disrupt_pre_trap_lat, :dout] => :disrupt_pre_trap_lat_dout
  port [:disrupt_pre_trap_lat, :scan_out] => :disrupt_pre_trap_lat_scanout

  instance :divide_pre_trap_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :divide_pre_trap_in => [:divide_pre_trap_lat, :din]
  port :divide_pre_trap_lat_l1clk => [:divide_pre_trap_lat, :l1clk]
  port :divide_pre_trap_lat_scanin => [:divide_pre_trap_lat, :scan_in]
  port :siclk => [:divide_pre_trap_lat, :siclk]
  port :soclk => [:divide_pre_trap_lat, :soclk]
  port [:divide_pre_trap_lat, :dout] => :divide_pre_trap_lat_dout
  port [:divide_pre_trap_lat, :scan_out] => :divide_pre_trap_lat_scanout

  instance :long_pre_trap_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :long_pre_trap_in => [:long_pre_trap_lat, :din]
  port :long_pre_trap_lat_l1clk => [:long_pre_trap_lat, :l1clk]
  port :long_pre_trap_lat_scanin => [:long_pre_trap_lat, :scan_in]
  port :siclk => [:long_pre_trap_lat, :siclk]
  port :soclk => [:long_pre_trap_lat, :soclk]
  port [:long_pre_trap_lat, :dout] => :long_pre_trap_lat_dout
  port [:long_pre_trap_lat, :scan_out] => :long_pre_trap_lat_scanout

  instance :fgu_pre_trap_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :fgu_pre_trap_in => [:fgu_pre_trap_lat, :din]
  port :fgu_pre_trap_lat_l1clk => [:fgu_pre_trap_lat, :l1clk]
  port :fgu_pre_trap_lat_scanin => [:fgu_pre_trap_lat, :scan_in]
  port :siclk => [:fgu_pre_trap_lat, :siclk]
  port :soclk => [:fgu_pre_trap_lat, :soclk]
  port [:fgu_pre_trap_lat, :dout] => :fgu_pre_trap_lat_dout
  port [:fgu_pre_trap_lat, :scan_out] => :fgu_pre_trap_lat_scanout

  instance :don_ret_pre_trap_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :don_ret_pre_trap_in => [:don_ret_pre_trap_lat, :din]
  port :don_ret_pre_trap_lat_l1clk => [:don_ret_pre_trap_lat, :l1clk]
  port :don_ret_pre_trap_lat_scanin => [:don_ret_pre_trap_lat, :scan_in]
  port :siclk => [:don_ret_pre_trap_lat, :siclk]
  port :soclk => [:don_ret_pre_trap_lat, :soclk]
  port [:don_ret_pre_trap_lat, :dout] => :don_ret_pre_trap_lat_dout
  port [:don_ret_pre_trap_lat, :scan_out] => :don_ret_pre_trap_lat_scanout

  instance :notrap_pre_trap_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :notrap_pre_trap_in => [:notrap_pre_trap_lat, :din]
  port :notrap_pre_trap_lat_l1clk => [:notrap_pre_trap_lat, :l1clk]
  port :notrap_pre_trap_lat_scanin => [:notrap_pre_trap_lat, :scan_in]
  port :siclk => [:notrap_pre_trap_lat, :siclk]
  port :soclk => [:notrap_pre_trap_lat, :soclk]
  port [:notrap_pre_trap_lat, :dout] => :notrap_pre_trap_lat_dout
  port [:notrap_pre_trap_lat, :scan_out] => :notrap_pre_trap_lat_scanout

  instance :itw_pre_trap_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :itw_pre_trap_in => [:itw_pre_trap_lat, :din]
  port :itw_pre_trap_lat_l1clk => [:itw_pre_trap_lat, :l1clk]
  port :itw_pre_trap_lat_scanin => [:itw_pre_trap_lat, :scan_in]
  port :siclk => [:itw_pre_trap_lat, :siclk]
  port :soclk => [:itw_pre_trap_lat, :soclk]
  port [:itw_pre_trap_lat, :dout] => :itw_pre_trap_lat_dout
  port [:itw_pre_trap_lat, :scan_out] => :itw_pre_trap_lat_scanout

  instance :other_pre_trap_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :other_pre_trap_in => [:other_pre_trap_lat, :din]
  port :other_pre_trap_lat_l1clk => [:other_pre_trap_lat, :l1clk]
  port :other_pre_trap_lat_scanin => [:other_pre_trap_lat, :scan_in]
  port :siclk => [:other_pre_trap_lat, :siclk]
  port :soclk => [:other_pre_trap_lat, :soclk]
  port [:other_pre_trap_lat, :dout] => :other_pre_trap_lat_dout
  port [:other_pre_trap_lat, :scan_out] => :other_pre_trap_lat_scanout

  instance :pre_allow_trap_lat, TluTrlCtlMsffCtlMacroWidth1
  port :pre_allow_trap_in => [:pre_allow_trap_lat, :din]
  port :l1clk => [:pre_allow_trap_lat, :l1clk]
  port :pre_allow_trap_lat_scanin => [:pre_allow_trap_lat, :scan_in]
  port :siclk => [:pre_allow_trap_lat, :siclk]
  port :soclk => [:pre_allow_trap_lat, :soclk]
  port [:pre_allow_trap_lat, :dout] => :pre_allow_trap
  port [:pre_allow_trap_lat, :scan_out] => :pre_allow_trap_lat_scanout

  instance :pre_allow_don_ret_lat, TluTrlCtlMsffCtlMacroWidth1
  port :pre_allow_don_ret_in => [:pre_allow_don_ret_lat, :din]
  port :l1clk => [:pre_allow_don_ret_lat, :l1clk]
  port :pre_allow_don_ret_lat_scanin => [:pre_allow_don_ret_lat, :scan_in]
  port :siclk => [:pre_allow_don_ret_lat, :siclk]
  port :soclk => [:pre_allow_don_ret_lat, :soclk]
  port [:pre_allow_don_ret_lat, :dout] => :pre_allow_don_ret
  port [:pre_allow_don_ret_lat, :scan_out] => :pre_allow_don_ret_lat_scanout

  instance :take_reset_lat, TluTrlCtlMsffCtlMacroWidth1
  port :take_reset_in => [:take_reset_lat, :din]
  port :l1clk => [:take_reset_lat, :l1clk]
  port :take_reset_lat_scanin => [:take_reset_lat, :scan_in]
  port :siclk => [:take_reset_lat, :siclk]
  port :soclk => [:take_reset_lat, :soclk]
  port [:take_reset_lat, :dout] => :ptake_reset
  port [:take_reset_lat, :scan_out] => :take_reset_lat_scanout

  instance :take_disrupt_lat, TluTrlCtlMsffCtlMacroWidth1
  port :take_disrupt_in => [:take_disrupt_lat, :din]
  port :l1clk => [:take_disrupt_lat, :l1clk]
  port :take_disrupt_lat_scanin => [:take_disrupt_lat, :scan_in]
  port :siclk => [:take_disrupt_lat, :siclk]
  port :soclk => [:take_disrupt_lat, :soclk]
  port [:take_disrupt_lat, :dout] => :ptake_disrupt
  port [:take_disrupt_lat, :scan_out] => :take_disrupt_lat_scanout

  instance :take_div_lat, TluTrlCtlMsffCtlMacroWidth1
  port :take_div_in => [:take_div_lat, :din]
  port :l1clk => [:take_div_lat, :l1clk]
  port :take_div_lat_scanin => [:take_div_lat, :scan_in]
  port :siclk => [:take_div_lat, :siclk]
  port :soclk => [:take_div_lat, :soclk]
  port [:take_div_lat, :dout] => :ptake_div
  port [:take_div_lat, :scan_out] => :take_div_lat_scanout

  instance :take_long_lat, TluTrlCtlMsffCtlMacroWidth1
  port :take_long_in => [:take_long_lat, :din]
  port :l1clk => [:take_long_lat, :l1clk]
  port :take_long_lat_scanin => [:take_long_lat, :scan_in]
  port :siclk => [:take_long_lat, :siclk]
  port :soclk => [:take_long_lat, :soclk]
  port [:take_long_lat, :dout] => :ptake_long
  port [:take_long_lat, :scan_out] => :take_long_lat_scanout

  instance :take_fgu_lat, TluTrlCtlMsffCtlMacroWidth1
  port :take_fgu_in => [:take_fgu_lat, :din]
  port :l1clk => [:take_fgu_lat, :l1clk]
  port :take_fgu_lat_scanin => [:take_fgu_lat, :scan_in]
  port :siclk => [:take_fgu_lat, :siclk]
  port :soclk => [:take_fgu_lat, :soclk]
  port [:take_fgu_lat, :dout] => :ptake_fgu
  port [:take_fgu_lat, :scan_out] => :take_fgu_lat_scanout

  instance :take_other_lat, TluTrlCtlMsffCtlMacroWidth1
  port :take_other_in => [:take_other_lat, :din]
  port :l1clk => [:take_other_lat, :l1clk]
  port :take_other_lat_scanin => [:take_other_lat, :scan_in]
  port :siclk => [:take_other_lat, :siclk]
  port :soclk => [:take_other_lat, :soclk]
  port [:take_other_lat, :dout] => :ptake_other
  port [:take_other_lat, :scan_out] => :take_other_lat_scanout

  instance :take_don_ret_lat, TluTrlCtlMsffCtlMacroWidth1
  port :take_don_ret_in => [:take_don_ret_lat, :din]
  port :l1clk => [:take_don_ret_lat, :l1clk]
  port :take_don_ret_lat_scanin => [:take_don_ret_lat, :scan_in]
  port :siclk => [:take_don_ret_lat, :siclk]
  port :soclk => [:take_don_ret_lat, :soclk]
  port [:take_don_ret_lat, :dout] => :ptake_don_ret
  port [:take_don_ret_lat, :scan_out] => :take_don_ret_lat_scanout

  instance :take_notrap_lat, TluTrlCtlMsffCtlMacroWidth1
  port :take_notrap_in => [:take_notrap_lat, :din]
  port :l1clk => [:take_notrap_lat, :l1clk]
  port :take_notrap_lat_scanin => [:take_notrap_lat, :scan_in]
  port :siclk => [:take_notrap_lat, :siclk]
  port :soclk => [:take_notrap_lat, :soclk]
  port [:take_notrap_lat, :dout] => :ptake_notrap
  port [:take_notrap_lat, :scan_out] => :take_notrap_lat_scanout

  instance :take_itw_lat, TluTrlCtlMsffCtlMacroWidth1
  port :take_itw_g_in => [:take_itw_lat, :din]
  port :l1clk => [:take_itw_lat, :l1clk]
  port :take_itw_lat_scanin => [:take_itw_lat, :scan_in]
  port :siclk => [:take_itw_lat, :siclk]
  port :soclk => [:take_itw_lat, :soclk]
  port [:take_itw_lat, :dout] => :ptake_itw_g
  port [:take_itw_lat, :scan_out] => :take_itw_lat_scanout

  instance :take_otr_lat, TluTrlCtlMsffCtlMacroWidth1
  port :take_otr_in => [:take_otr_lat, :din]
  port :l1clk => [:take_otr_lat, :l1clk]
  port :take_otr_lat_scanin => [:take_otr_lat, :scan_in]
  port :siclk => [:take_otr_lat, :siclk]
  port :soclk => [:take_otr_lat, :soclk]
  port [:take_otr_lat, :dout] => :ptake_otr
  port [:take_otr_lat, :scan_out] => :take_otr_lat_scanout

  instance :take_pmu_lat, TluTrlCtlMsffCtlMacroWidth1
  port :take_pmu => [:take_pmu_lat, :din]
  port :l1clk => [:take_pmu_lat, :l1clk]
  port :take_pmu_lat_scanin => [:take_pmu_lat, :scan_in]
  port :siclk => [:take_pmu_lat, :siclk]
  port :soclk => [:take_pmu_lat, :soclk]
  port [:take_pmu_lat, :dout] => :take_pmu_last
  port [:take_pmu_lat, :scan_out] => :take_pmu_lat_scanout

  instance :take_ivt_lat, TluTrlCtlMsffCtlMacroWidth4
  port :take_ivt_lat_din => [:take_ivt_lat, :din]
  port :l1clk => [:take_ivt_lat, :l1clk]
  port :take_ivt_lat_scanin => [:take_ivt_lat, :scan_in]
  port :siclk => [:take_ivt_lat, :siclk]
  port :soclk => [:take_ivt_lat, :soclk]
  port [:take_ivt_lat, :dout] => :take_ivt_lat_dout
  port [:take_ivt_lat, :scan_out] => :take_ivt_lat_scanout

  instance :trap_taken_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :trap_taken_in => [:trap_taken_lat, :din]
  port :trap_taken_lat_l1clk => [:trap_taken_lat, :l1clk]
  port :trap_taken_lat_scanin => [:trap_taken_lat, :scan_in]
  port :siclk => [:trap_taken_lat, :siclk]
  port :soclk => [:trap_taken_lat, :soclk]
  port [:trap_taken_lat, :dout] => :trap_taken_lat_dout
  port [:trap_taken_lat, :scan_out] => :trap_taken_lat_scanout

  instance :trap_taken0_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :trap_taken_in => [:trap_taken0_lat, :din]
  port :trap_taken0_lat_l1clk => [:trap_taken0_lat, :l1clk]
  port :trap_taken0_lat_scanin => [:trap_taken0_lat, :scan_in]
  port :siclk => [:trap_taken0_lat, :siclk]
  port :soclk => [:trap_taken0_lat, :soclk]
  port [:trap_taken0_lat, :dout] => :trap_taken0_lat_dout
  port [:trap_taken0_lat, :scan_out] => :trap_taken0_lat_scanout

  instance :trap_taken1_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :trap_taken_in => [:trap_taken1_lat, :din]
  port :trap_taken1_lat_l1clk => [:trap_taken1_lat, :l1clk]
  port :trap_taken1_lat_scanin => [:trap_taken1_lat, :scan_in]
  port :siclk => [:trap_taken1_lat, :siclk]
  port :soclk => [:trap_taken1_lat, :soclk]
  port [:trap_taken1_lat, :dout] => :trap_taken1_lat_dout
  port [:trap_taken1_lat, :scan_out] => :trap_taken1_lat_scanout

  instance :trap_taken2_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :trap_taken_in => [:trap_taken2_lat, :din]
  port :trap_taken2_lat_l1clk => [:trap_taken2_lat, :l1clk]
  port :trap_taken2_lat_scanin => [:trap_taken2_lat, :scan_in]
  port :siclk => [:trap_taken2_lat, :siclk]
  port :soclk => [:trap_taken2_lat, :soclk]
  port [:trap_taken2_lat, :dout] => :trap_taken2_lat_dout
  port [:trap_taken2_lat, :scan_out] => :trap_taken2_lat_scanout

  instance :trap_taken3_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :trap_taken_in => [:trap_taken3_lat, :din]
  port :trap_taken3_lat_l1clk => [:trap_taken3_lat, :l1clk]
  port :trap_taken3_lat_scanin => [:trap_taken3_lat, :scan_in]
  port :siclk => [:trap_taken3_lat, :siclk]
  port :soclk => [:trap_taken3_lat, :soclk]
  port [:trap_taken3_lat, :dout] => :trap_taken3_lat_dout
  port [:trap_taken3_lat, :scan_out] => :trap_taken3_lat_scanout

  instance :trap_taken4_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :trap_taken_in => [:trap_taken4_lat, :din]
  port :trap_taken4_lat_l1clk => [:trap_taken4_lat, :l1clk]
  port :trap_taken4_lat_scanin => [:trap_taken4_lat, :scan_in]
  port :siclk => [:trap_taken4_lat, :siclk]
  port :soclk => [:trap_taken4_lat, :soclk]
  port [:trap_taken4_lat, :dout] => :trap_taken4_lat_dout
  port [:trap_taken4_lat, :scan_out] => :trap_taken4_lat_scanout

  instance :trap_taken5_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :trap_taken_in => [:trap_taken5_lat, :din]
  port :trap_taken5_lat_l1clk => [:trap_taken5_lat, :l1clk]
  port :trap_taken5_lat_scanin => [:trap_taken5_lat, :scan_in]
  port :siclk => [:trap_taken5_lat, :siclk]
  port :soclk => [:trap_taken5_lat, :soclk]
  port [:trap_taken5_lat, :dout] => :trap_taken5_lat_dout
  port [:trap_taken5_lat, :scan_out] => :trap_taken5_lat_scanout

  instance :trap_itw_taken_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :trap_itw => [:trap_itw_taken_lat, :din]
  port :trap_itw_taken_lat_l1clk => [:trap_itw_taken_lat, :l1clk]
  port :trap_itw_taken_lat_scanin => [:trap_itw_taken_lat, :scan_in]
  port :siclk => [:trap_itw_taken_lat, :siclk]
  port :soclk => [:trap_itw_taken_lat, :soclk]
  port [:trap_itw_taken_lat, :dout] => :trap_itw_taken_lat_dout
  port [:trap_itw_taken_lat, :scan_out] => :trap_itw_taken_lat_scanout

  instance :take_reset_last_lat, TluTrlCtlMsffCtlMacroWidth1
  port :take_reset => [:take_reset_last_lat, :din]
  port :l1clk => [:take_reset_last_lat, :l1clk]
  port :take_reset_last_lat_scanin => [:take_reset_last_lat, :scan_in]
  port :siclk => [:take_reset_last_lat, :siclk]
  port :soclk => [:take_reset_last_lat, :soclk]
  port [:take_reset_last_lat, :dout] => :take_reset_last
  port [:take_reset_last_lat, :scan_out] => :take_reset_last_lat_scanout

  instance :trap_type_lat, TluTrlCtlMsffCtlMacroWidth9
  port :trap_type_in => [:trap_type_lat, :din]
  port :l1clk => [:trap_type_lat, :l1clk]
  port :trap_type_lat_scanin => [:trap_type_lat, :scan_in]
  port :siclk => [:trap_type_lat, :siclk]
  port :soclk => [:trap_type_lat, :soclk]
  port [:trap_type_lat, :dout] => :trap_type_lat_dout
  port [:trap_type_lat, :scan_out] => :trap_type_lat_scanout

  instance :trap_type_for_pc_lat, TluTrlCtlMsffCtlMacroWidth9
  port :trap_type_for_pc_in => [:trap_type_for_pc_lat, :din]
  port :l1clk => [:trap_type_for_pc_lat, :l1clk]
  port :trap_type_for_pc_lat_scanin => [:trap_type_for_pc_lat, :scan_in]
  port :siclk => [:trap_type_for_pc_lat, :siclk]
  port :soclk => [:trap_type_for_pc_lat, :soclk]
  port [:trap_type_for_pc_lat, :dout] => :trap_type_for_pc_lat_dout
  port [:trap_type_for_pc_lat, :scan_out] => :trap_type_for_pc_lat_scanout

  instance :hpstate_hpriv_lat, TluTrlCtlMsffCtlMacroWidth4
  port :tsd_hpstate_hpriv => [:hpstate_hpriv_lat, :din]
  port :l1clk => [:hpstate_hpriv_lat, :l1clk]
  port :hpstate_hpriv_lat_scanin => [:hpstate_hpriv_lat, :scan_in]
  port :siclk => [:hpstate_hpriv_lat, :siclk]
  port :soclk => [:hpstate_hpriv_lat, :soclk]
  port [:hpstate_hpriv_lat, :dout] => :hpstate_hpriv_lat_dout
  port [:hpstate_hpriv_lat, :scan_out] => :hpstate_hpriv_lat_scanout

  instance :tl_lat, TluTrlCtlMsffCtlMacroWidth12
  port :tl_lat_din => [:tl_lat, :din]
  port :l1clk => [:tl_lat, :l1clk]
  port :tl_lat_scanin => [:tl_lat, :scan_in]
  port :siclk => [:tl_lat, :siclk]
  port :soclk => [:tl_lat, :soclk]
  port [:tl_lat, :dout] => :tl_lat_dout
  port [:tl_lat, :scan_out] => :tl_lat_scanout

  instance :tlz_lat, TluTrlCtlMsffCtlMacroWidth4
  port :tlz_in => [:tlz_lat, :din]
  port :l1clk => [:tlz_lat, :l1clk]
  port :tlz_lat_scanin => [:tlz_lat, :scan_in]
  port :siclk => [:tlz_lat, :siclk]
  port :soclk => [:tlz_lat, :soclk]
  port [:tlz_lat, :dout] => :tlz_lat_dout
  port [:tlz_lat, :scan_out] => :tlz_lat_scanout

  instance :tl_gt_0_last_lat, TluTrlCtlMsffCtlMacroWidth4
  port :tl_gt_0_in => [:tl_gt_0_last_lat, :din]
  port :l1clk => [:tl_gt_0_last_lat, :l1clk]
  port :tl_gt_0_last_lat_scanin => [:tl_gt_0_last_lat, :scan_in]
  port :siclk => [:tl_gt_0_last_lat, :siclk]
  port :soclk => [:tl_gt_0_last_lat, :soclk]
  port [:tl_gt_0_last_lat, :dout] => :tl_gt_0_last_lat_dout
  port [:tl_gt_0_last_lat, :scan_out] => :tl_gt_0_last_lat_scanout

  instance :wr_gl_lat, TluTrlCtlMsffCtlMacroWidth12
  port :wr_gl_lat_din => [:wr_gl_lat, :din]
  port :l1clk => [:wr_gl_lat, :l1clk]
  port :wr_gl_lat_scanin => [:wr_gl_lat, :scan_in]
  port :siclk => [:wr_gl_lat, :siclk]
  port :soclk => [:wr_gl_lat, :soclk]
  port [:wr_gl_lat, :dout] => :wr_gl_lat_dout
  port [:wr_gl_lat, :scan_out] => :wr_gl_lat_scanout

  instance :gl_rest_lat, TluTrlCtlMsffCtlMacroWidth4
  port :gl_rest_lat_din => [:gl_rest_lat, :din]
  port :l1clk => [:gl_rest_lat, :l1clk]
  port :gl_rest_lat_scanin => [:gl_rest_lat, :scan_in]
  port :siclk => [:gl_rest_lat, :siclk]
  port :soclk => [:gl_rest_lat, :soclk]
  port [:gl_rest_lat, :dout] => :gl_rest_lat_dout
  port [:gl_rest_lat, :scan_out] => :gl_rest_lat_scanout

  instance :gl_lat, TluTrlCtlMsffCtlMacroWidth10
  port :gl_lat_din => [:gl_lat, :din]
  port :l1clk => [:gl_lat, :l1clk]
  port :gl_lat_wmr_scanin => [:gl_lat, :scan_in]
  port :spc_aclk_wmr => [:gl_lat, :siclk]
  port :soclk => [:gl_lat, :soclk]
  port [:gl_lat, :dout] => :gl_lat_dout
  port [:gl_lat, :scan_out] => :gl_lat_wmr_scanout

  instance :mbist_run_lat, TluTrlCtlMsffCtlMacroWidth1
  port :mbi_run => [:mbist_run_lat, :din]
  port :l1clk => [:mbist_run_lat, :l1clk]
  port :mbist_run_lat_scanin => [:mbist_run_lat, :scan_in]
  port :siclk => [:mbist_run_lat, :siclk]
  port :soclk => [:mbist_run_lat, :soclk]
  port [:mbist_run_lat, :dout] => :mbist_run
  port [:mbist_run_lat, :scan_out] => :mbist_run_lat_scanout

  instance :tsa_wr_addr_lat, TluTrlCtlMsffCtlMacroWidth10
  port :tsa_wr_addr_lat_din => [:tsa_wr_addr_lat, :din]
  port :l1clk => [:tsa_wr_addr_lat, :l1clk]
  port :tsa_wr_addr_lat_scanin => [:tsa_wr_addr_lat, :scan_in]
  port :siclk => [:tsa_wr_addr_lat, :siclk]
  port :soclk => [:tsa_wr_addr_lat, :soclk]
  port [:tsa_wr_addr_lat, :dout] => :tsa_wr_addr_lat_dout
  port [:tsa_wr_addr_lat, :scan_out] => :tsa_wr_addr_lat_scanout

  instance :tsa_rd_addr_lat, TluTrlCtlMsffCtlMacroWidth5
  port :rd_addr_in => [:tsa_rd_addr_lat, :din]
  port :l1clk => [:tsa_rd_addr_lat, :l1clk]
  port :tsa_rd_addr_lat_scanin => [:tsa_rd_addr_lat, :scan_in]
  port :siclk => [:tsa_rd_addr_lat, :siclk]
  port :soclk => [:tsa_rd_addr_lat, :soclk]
  port [:tsa_rd_addr_lat, :dout] => :tsa_rd_addr_lat_dout
  port [:tsa_rd_addr_lat, :scan_out] => :tsa_rd_addr_lat_scanout

  instance :rmw_addr_lat, TluTrlCtlMsffCtlMacroWidth5
  port :rd_addr => [:rmw_addr_lat, :din]
  port :l1clk => [:rmw_addr_lat, :l1clk]
  port :rmw_addr_lat_scanin => [:rmw_addr_lat, :scan_in]
  port :siclk => [:rmw_addr_lat, :siclk]
  port :soclk => [:rmw_addr_lat, :soclk]
  port [:rmw_addr_lat, :dout] => :rmw_addr_lat_dout
  port [:rmw_addr_lat, :scan_out] => :rmw_addr_lat_scanout

  instance :rmw_tsa_lat, TluTrlCtlMsffCtlMacroWidth2
  port :rmw_tsa_lat_din => [:rmw_tsa_lat, :din]
  port :l1clk => [:rmw_tsa_lat, :l1clk]
  port :rmw_tsa_lat_scanin => [:rmw_tsa_lat, :scan_in]
  port :siclk => [:rmw_tsa_lat, :siclk]
  port :soclk => [:rmw_tsa_lat, :soclk]
  port [:rmw_tsa_lat, :dout] => :rmw_tsa_lat_dout
  port [:rmw_tsa_lat, :scan_out] => :rmw_tsa_lat_scanout

  instance :pil3_lat, TluTrlCtlMsffCtlMacroWidth4
  port :pil3_in => [:pil3_lat, :din]
  port :l1clk => [:pil3_lat, :l1clk]
  port :pil3_lat_wmr_scanin => [:pil3_lat, :scan_in]
  port :spc_aclk_wmr => [:pil3_lat, :siclk]
  port :soclk => [:pil3_lat, :soclk]
  port [:pil3_lat, :dout] => :pil3_lat_dout
  port [:pil3_lat, :scan_out] => :pil3_lat_wmr_scanout

  instance :pil2_lat, TluTrlCtlMsffCtlMacroWidth4
  port :pil2_in => [:pil2_lat, :din]
  port :l1clk => [:pil2_lat, :l1clk]
  port :pil2_lat_wmr_scanin => [:pil2_lat, :scan_in]
  port :spc_aclk_wmr => [:pil2_lat, :siclk]
  port :soclk => [:pil2_lat, :soclk]
  port [:pil2_lat, :dout] => :pil2_lat_dout
  port [:pil2_lat, :scan_out] => :pil2_lat_wmr_scanout

  instance :pil1_lat, TluTrlCtlMsffCtlMacroWidth4
  port :pil1_in => [:pil1_lat, :din]
  port :l1clk => [:pil1_lat, :l1clk]
  port :pil1_lat_wmr_scanin => [:pil1_lat, :scan_in]
  port :spc_aclk_wmr => [:pil1_lat, :siclk]
  port :soclk => [:pil1_lat, :soclk]
  port [:pil1_lat, :dout] => :pil1_lat_dout
  port [:pil1_lat, :scan_out] => :pil1_lat_wmr_scanout

  instance :pil0_lat, TluTrlCtlMsffCtlMacroWidth4
  port :pil0_in => [:pil0_lat, :din]
  port :l1clk => [:pil0_lat, :l1clk]
  port :pil0_lat_wmr_scanin => [:pil0_lat, :scan_in]
  port :spc_aclk_wmr => [:pil0_lat, :siclk]
  port :soclk => [:pil0_lat, :soclk]
  port [:pil0_lat, :dout] => :pil0_lat_dout
  port [:pil0_lat, :scan_out] => :pil0_lat_wmr_scanout

  instance :tic_compare_lat, TluTrlCtlMsffCtlMacroWidth6
  port :tic_compare_in => [:tic_compare_lat, :din]
  port :l1clk => [:tic_compare_lat, :l1clk]
  port :tic_compare_lat_scanin => [:tic_compare_lat, :scan_in]
  port :siclk => [:tic_compare_lat, :siclk]
  port :soclk => [:tic_compare_lat, :soclk]
  port [:tic_compare_lat, :dout] => :tic_compare_lat_dout
  port [:tic_compare_lat, :scan_out] => :tic_compare_lat_scanout

  instance :softint3_lat, TluTrlCtlMsffCtlMacroWidth17
  port :softint3_in => [:softint3_lat, :din]
  port :l1clk => [:softint3_lat, :l1clk]
  port :softint3_lat_wmr_scanin => [:softint3_lat, :scan_in]
  port :spc_aclk_wmr => [:softint3_lat, :siclk]
  port :soclk => [:softint3_lat, :soclk]
  port [:softint3_lat, :dout] => :softint3_lat_dout
  port [:softint3_lat, :scan_out] => :softint3_lat_wmr_scanout

  instance :softint2_lat, TluTrlCtlMsffCtlMacroWidth17
  port :softint2_in => [:softint2_lat, :din]
  port :l1clk => [:softint2_lat, :l1clk]
  port :softint2_lat_wmr_scanin => [:softint2_lat, :scan_in]
  port :spc_aclk_wmr => [:softint2_lat, :siclk]
  port :soclk => [:softint2_lat, :soclk]
  port [:softint2_lat, :dout] => :softint2_lat_dout
  port [:softint2_lat, :scan_out] => :softint2_lat_wmr_scanout

  instance :softint1_lat, TluTrlCtlMsffCtlMacroWidth17
  port :softint1_in => [:softint1_lat, :din]
  port :l1clk => [:softint1_lat, :l1clk]
  port :softint1_lat_wmr_scanin => [:softint1_lat, :scan_in]
  port :spc_aclk_wmr => [:softint1_lat, :siclk]
  port :soclk => [:softint1_lat, :soclk]
  port [:softint1_lat, :dout] => :softint1_lat_dout
  port [:softint1_lat, :scan_out] => :softint1_lat_wmr_scanout

  instance :softint0_lat, TluTrlCtlMsffCtlMacroWidth17
  port :softint0_in => [:softint0_lat, :din]
  port :l1clk => [:softint0_lat, :l1clk]
  port :softint0_lat_wmr_scanin => [:softint0_lat, :scan_in]
  port :spc_aclk_wmr => [:softint0_lat, :siclk]
  port :soclk => [:softint0_lat, :soclk]
  port [:softint0_lat, :dout] => :softint0_lat_dout
  port [:softint0_lat, :scan_out] => :softint0_lat_wmr_scanout

  instance :pstate_ie_lat, TluTrlCtlMsffCtlMacroWidth4
  port :tsd_pstate_ie => [:pstate_ie_lat, :din]
  port :l1clk => [:pstate_ie_lat, :l1clk]
  port :pstate_ie_lat_scanin => [:pstate_ie_lat, :scan_in]
  port :siclk => [:pstate_ie_lat, :siclk]
  port :soclk => [:pstate_ie_lat, :soclk]
  port [:pstate_ie_lat, :dout] => :pstate_ie_lat_dout
  port [:pstate_ie_lat, :scan_out] => :pstate_ie_lat_scanout

  instance :pmu_trap_mask_lat, TluTrlCtlMsffCtlMacroWidth1
  port :pmu_trap_mask_d => [:pmu_trap_mask_lat, :din]
  port :l1clk => [:pmu_trap_mask_lat, :l1clk]
  port :pmu_trap_mask_lat_scanin => [:pmu_trap_mask_lat, :scan_in]
  port :siclk => [:pmu_trap_mask_lat, :siclk]
  port :soclk => [:pmu_trap_mask_lat, :soclk]
  port [:pmu_trap_mask_lat, :dout] => :pmu_trap_mask_e
  port [:pmu_trap_mask_lat, :scan_out] => :pmu_trap_mask_lat_scanout

  instance :int_level_n_lat, TluTrlCtlMsffCtlMacroWidth16
  port :int_level_n_lat_din => [:int_level_n_lat, :din]
  port :l1clk => [:int_level_n_lat, :l1clk]
  port :int_level_n_lat_scanin => [:int_level_n_lat, :scan_in]
  port :siclk => [:int_level_n_lat, :siclk]
  port :soclk => [:int_level_n_lat, :soclk]
  port [:int_level_n_lat, :dout] => :int_level_n_lat_dout
  port [:int_level_n_lat, :scan_out] => :int_level_n_lat_scanout

  instance :hintp_lat, TluTrlCtlMsffCtlMacroWidth4
  port :hintp_lat_din => [:hintp_lat, :din]
  port :l1clk => [:hintp_lat, :l1clk]
  port :hintp_lat_wmr_scanin => [:hintp_lat, :scan_in]
  port :spc_aclk_wmr => [:hintp_lat, :siclk]
  port :soclk => [:hintp_lat, :soclk]
  port [:hintp_lat, :dout] => :hintp_lat_dout
  port [:hintp_lat, :scan_out] => :hintp_lat_wmr_scanout

  instance :tccd_exc_lat, TluTrlCtlMsffCtlMacroWidth4
  port :tccd_in => [:tccd_exc_lat, :din]
  port :l1clk => [:tccd_exc_lat, :l1clk]
  port :tccd_exc_lat_scanin => [:tccd_exc_lat, :scan_in]
  port :siclk => [:tccd_exc_lat, :siclk]
  port :soclk => [:tccd_exc_lat, :soclk]
  port [:tccd_exc_lat, :dout] => :tccd_exc_lat_dout
  port [:tccd_exc_lat, :scan_out] => :tccd_exc_lat_scanout

  instance :tcud_exc_lat, TluTrlCtlMsffCtlMacroWidth4
  port :tcud_in => [:tcud_exc_lat, :din]
  port :l1clk => [:tcud_exc_lat, :l1clk]
  port :tcud_exc_lat_scanin => [:tcud_exc_lat, :scan_in]
  port :siclk => [:tcud_exc_lat, :siclk]
  port :soclk => [:tcud_exc_lat, :soclk]
  port [:tcud_exc_lat, :dout] => :tcud_exc_lat_dout
  port [:tcud_exc_lat, :scan_out] => :tcud_exc_lat_scanout

  instance :tic_index_lat, TluTrlCtlMsffCtlMacroWidth2
  port :tic_index_lat_din => [:tic_index_lat, :din]
  port :l1clk => [:tic_index_lat, :l1clk]
  port :tic_index_lat_scanin => [:tic_index_lat, :scan_in]
  port :siclk => [:tic_index_lat, :siclk]
  port :soclk => [:tic_index_lat, :soclk]
  port [:tic_index_lat, :dout] => :tic_index_lat_dout
  port [:tic_index_lat, :scan_out] => :tic_index_lat_scanout

  instance :tpe_exc_lat, TluTrlCtlMsffCtlMacroWidth4
  port :tpe_exc_in => [:tpe_exc_lat, :din]
  port :l1clk => [:tpe_exc_lat, :l1clk]
  port :tpe_exc_lat_scanin => [:tpe_exc_lat, :scan_in]
  port :siclk => [:tpe_exc_lat, :siclk]
  port :soclk => [:tpe_exc_lat, :soclk]
  port [:tpe_exc_lat, :dout] => :tpe_exc_lat_dout
  port [:tpe_exc_lat, :scan_out] => :tpe_exc_lat_scanout

  instance :tsa_index_lat, TluTrlCtlMsffCtlMacroWidth3
  port :tsa_index_lat_din => [:tsa_index_lat, :din]
  port :l1clk => [:tsa_index_lat, :l1clk]
  port :tsa_index_lat_scanin => [:tsa_index_lat, :scan_in]
  port :siclk => [:tsa_index_lat, :siclk]
  port :soclk => [:tsa_index_lat, :soclk]
  port [:tsa_index_lat, :dout] => :tsa_index_lat_dout
  port [:tsa_index_lat, :scan_out] => :tsa_index_lat_scanout

  instance :p_trap_lat, TluTrlCtlMsffCtlMacroWidth4
  port :pmu_tlu_trap_m => [:p_trap_lat, :din]
  port :l1clk => [:p_trap_lat, :l1clk]
  port :p_trap_lat_scanin => [:p_trap_lat, :scan_in]
  port :siclk => [:p_trap_lat, :siclk]
  port :soclk => [:p_trap_lat, :soclk]
  port [:p_trap_lat, :dout] => :p_trap_lat_dout
  port [:p_trap_lat, :scan_out] => :p_trap_lat_scanout

  instance :asi_data_lat, TluTrlCtlMsffCtlMacroWidth17
  port :asi_data_in => [:asi_data_lat, :din]
  port :l1clk => [:asi_data_lat, :l1clk]
  port :asi_data_lat_scanin => [:asi_data_lat, :scan_in]
  port :siclk => [:asi_data_lat, :siclk]
  port :soclk => [:asi_data_lat, :soclk]
  port [:asi_data_lat, :dout] => :asi_data_lat_dout
  port [:asi_data_lat, :scan_out] => :asi_data_lat_scanout

  instance :enter_red_lat, TluTrlCtlMsffCtlMacroWidth4
  port :enter_red_in => [:enter_red_lat, :din]
  port :l1clk => [:enter_red_lat, :l1clk]
  port :enter_red_lat_scanin => [:enter_red_lat, :scan_in]
  port :siclk => [:enter_red_lat, :siclk]
  port :soclk => [:enter_red_lat, :soclk]
  port [:enter_red_lat, :dout] => :enter_red_lat_dout
  port [:enter_red_lat, :scan_out] => :enter_red_lat_scanout

  instance :stb_empty_lat, TluTrlCtlMsffCtlMacroWidth4
  port :lsu_stb_empty => [:stb_empty_lat, :din]
  port :l1clk => [:stb_empty_lat, :l1clk]
  port :stb_empty_lat_scanin => [:stb_empty_lat, :scan_in]
  port :siclk => [:stb_empty_lat, :siclk]
  port :soclk => [:stb_empty_lat, :soclk]
  port [:stb_empty_lat, :dout] => :stb_empty_lat_dout
  port [:stb_empty_lat, :scan_out] => :stb_empty_lat_scanout

  instance :window_block_lat, TluTrlCtlMsffCtlMacroWidth1
  port :window_block_in => [:window_block_lat, :din]
  port :l1clk => [:window_block_lat, :l1clk]
  port :window_block_lat_scanin => [:window_block_lat, :scan_in]
  port :siclk => [:window_block_lat, :siclk]
  port :soclk => [:window_block_lat, :soclk]
  port [:window_block_lat, :dout] => :tlu_window_block
  port [:window_block_lat, :scan_out] => :window_block_lat_scanout

  instance :take_lat, TluTrlCtlMsffCtlMacroWidth11
  port :take_lat_din => [:take_lat, :din]
  port :l1clk => [:take_lat, :l1clk]
  port :take_lat_scanin => [:take_lat, :scan_in]
  port :siclk => [:take_lat, :siclk]
  port :soclk => [:take_lat, :soclk]
  port [:take_lat, :dout] => :take_lat_dout
  port [:take_lat, :scan_out] => :take_lat_scanout

  instance :take_last_lat, TluTrlCtlMsffCtlMacroWidth5
  port :take_last_lat_din => [:take_last_lat, :din]
  port :l1clk => [:take_last_lat, :l1clk]
  port :take_last_lat_scanin => [:take_last_lat, :scan_in]
  port :siclk => [:take_last_lat, :siclk]
  port :soclk => [:take_last_lat, :soclk]
  port [:take_last_lat, :dout] => :take_last_lat_dout
  port [:take_last_lat, :scan_out] => :take_last_lat_scanout

  instance :thread_sel_lat, TluTrlCtlMsffCtlMacroClockwidth1Width4
  port :real_trap => [:thread_sel_lat, :din]
  port :thread_sel_lat_l1clk => [:thread_sel_lat, :l1clk]
  port :thread_sel_lat_scanin => [:thread_sel_lat, :scan_in]
  port :siclk => [:thread_sel_lat, :siclk]
  port :soclk => [:thread_sel_lat, :soclk]
  port [:thread_sel_lat, :dout] => :thread_sel_lat_dout
  port [:thread_sel_lat, :scan_out] => :thread_sel_lat_scanout

  instance :pstate_am_lat, TluTrlCtlMsffCtlMacroWidth4
  port :tsd_pstate_am => [:pstate_am_lat, :din]
  port :l1clk => [:pstate_am_lat, :l1clk]
  port :pstate_am_lat_scanin => [:pstate_am_lat, :scan_in]
  port :siclk => [:pstate_am_lat, :siclk]
  port :soclk => [:pstate_am_lat, :soclk]
  port [:pstate_am_lat, :dout] => :pstate_am_lat_dout
  port [:pstate_am_lat, :scan_out] => :pstate_am_lat_scanout

  instance :pc_npc_sel_lat, TluTrlCtlMsffCtlMacroWidth8
  port :pc_npc_sel_lat_din => [:pc_npc_sel_lat, :din]
  port :l1clk => [:pc_npc_sel_lat, :l1clk]
  port :pc_npc_sel_lat_scanin => [:pc_npc_sel_lat, :scan_in]
  port :siclk => [:pc_npc_sel_lat, :siclk]
  port :soclk => [:pc_npc_sel_lat, :soclk]
  port [:pc_npc_sel_lat, :dout] => :pc_npc_sel_lat_dout
  port [:pc_npc_sel_lat, :scan_out] => :pc_npc_sel_lat_scanout

  instance :stack_lat, TluTrlCtlMsffCtlMacroWidth4
  port :stack_lat_din => [:stack_lat, :din]
  port :l1clk => [:stack_lat, :l1clk]
  port :stack_lat_scanin => [:stack_lat, :scan_in]
  port :siclk => [:stack_lat, :siclk]
  port :soclk => [:stack_lat, :soclk]
  port [:stack_lat, :dout] => :stack_lat_dout
  port [:stack_lat, :scan_out] => :stack_lat_scanout

  instance :check_tel_lat, TluTrlCtlMsffCtlMacroWidth3
  port :check_tel_lat_din => [:check_tel_lat, :din]
  port :l1clk => [:check_tel_lat, :l1clk]
  port :check_tel_lat_scanin => [:check_tel_lat, :scan_in]
  port :siclk => [:check_tel_lat, :siclk]
  port :soclk => [:check_tel_lat, :soclk]
  port [:check_tel_lat, :dout] => :check_tel_lat_dout
  port [:check_tel_lat, :scan_out] => :check_tel_lat_scanout

  instance :htd_res_icp_when_npc_nonseq_last_lat, TluTrlCtlMsffCtlMacroWidth1
  port :htd_res_icp_when_npc_nonseq => [:htd_res_icp_when_npc_nonseq_last_lat, :din]
  port :l1clk => [:htd_res_icp_when_npc_nonseq_last_lat, :l1clk]
  port :htd_res_icp_when_npc_nonseq_last_lat_scanin => [:htd_res_icp_when_npc_nonseq_last_lat, :scan_in]
  port :siclk => [:htd_res_icp_when_npc_nonseq_last_lat, :siclk]
  port :soclk => [:htd_res_icp_when_npc_nonseq_last_lat, :soclk]
  port [:htd_res_icp_when_npc_nonseq_last_lat, :dout] => :htd_res_icp_when_npc_nonseq_last
  port [:htd_res_icp_when_npc_nonseq_last_lat, :scan_out] => :htd_res_icp_when_npc_nonseq_last_lat_scanout

  instance :pc_valid_lat, TluTrlCtlMsffCtlMacroWidth4
  port :pc_valid_lat_din => [:pc_valid_lat, :din]
  port :l1clk => [:pc_valid_lat, :l1clk]
  port :pc_valid_lat_scanin => [:pc_valid_lat, :scan_in]
  port :siclk => [:pc_valid_lat, :siclk]
  port :soclk => [:pc_valid_lat, :soclk]
  port [:pc_valid_lat, :dout] => :pc_valid_lat_dout
  port [:pc_valid_lat, :scan_out] => :pc_valid_lat_scanout

  instance :trap_tid_lat, TluTrlCtlMsffCtlMacroWidth2
  port :trap_tid_in => [:trap_tid_lat, :din]
  port :l1clk => [:trap_tid_lat, :l1clk]
  port :trap_tid_lat_scanin => [:trap_tid_lat, :scan_in]
  port :siclk => [:trap_tid_lat, :siclk]
  port :soclk => [:trap_tid_lat, :soclk]
  port [:trap_tid_lat, :dout] => :trap_tid_lat_dout
  port [:trap_tid_lat, :scan_out] => :trap_tid_lat_scanout

  instance :take_itw_last_lat, TluTrlCtlMsffCtlMacroWidth2
  port :take_itw_last_lat_din => [:take_itw_last_lat, :din]
  port :l1clk => [:take_itw_last_lat, :l1clk]
  port :take_itw_last_lat_scanin => [:take_itw_last_lat, :scan_in]
  port :siclk => [:take_itw_last_lat, :siclk]
  port :soclk => [:take_itw_last_lat, :soclk]
  port [:take_itw_last_lat, :dout] => :take_itw_last_lat_dout
  port [:take_itw_last_lat, :scan_out] => :take_itw_last_lat_scanout

  instance :icache_perr_lat, TluTrlCtlMsffCtlMacroWidth1
  port :take_icp_last => [:icache_perr_lat, :din]
  port :l1clk => [:icache_perr_lat, :l1clk]
  port :icache_perr_lat_scanin => [:icache_perr_lat, :scan_in]
  port :siclk => [:icache_perr_lat, :siclk]
  port :soclk => [:icache_perr_lat, :soclk]
  port [:icache_perr_lat, :dout] => :take_icp_last_last
  port [:icache_perr_lat, :scan_out] => :icache_perr_lat_scanout

  instance :pstate_sel_lat, TluTrlCtlMsffCtlMacroWidth3
  port :pstate_sel_lat_din => [:pstate_sel_lat, :din]
  port :l1clk => [:pstate_sel_lat, :l1clk]
  port :pstate_sel_lat_scanin => [:pstate_sel_lat, :scan_in]
  port :siclk => [:pstate_sel_lat, :siclk]
  port :soclk => [:pstate_sel_lat, :soclk]
  port [:pstate_sel_lat, :dout] => :pstate_sel_lat_dout
  port [:pstate_sel_lat, :scan_out] => :pstate_sel_lat_scanout

  instance :ccr_cwp_asi_tid_lat, TluTrlCtlMsffCtlMacroWidth4
  port :ccr_cwp_asi_tid_lat_din => [:ccr_cwp_asi_tid_lat, :din]
  port :l1clk => [:ccr_cwp_asi_tid_lat, :l1clk]
  port :ccr_cwp_asi_tid_lat_scanin => [:ccr_cwp_asi_tid_lat, :scan_in]
  port :siclk => [:ccr_cwp_asi_tid_lat, :siclk]
  port :soclk => [:ccr_cwp_asi_tid_lat, :soclk]
  port [:ccr_cwp_asi_tid_lat, :dout] => :ccr_cwp_asi_tid_lat_dout
  port [:ccr_cwp_asi_tid_lat, :scan_out] => :ccr_cwp_asi_tid_lat_scanout

  instance :clear_ctl_reg_lat, TluTrlCtlMsffCtlMacroWidth4
  port :clear_ctl_reg_in => [:clear_ctl_reg_lat, :din]
  port :l1clk => [:clear_ctl_reg_lat, :l1clk]
  port :clear_ctl_reg_lat_scanin => [:clear_ctl_reg_lat, :scan_in]
  port :siclk => [:clear_ctl_reg_lat, :siclk]
  port :soclk => [:clear_ctl_reg_lat, :soclk]
  port [:clear_ctl_reg_lat, :dout] => :clear_ctl_reg_lat_dout
  port [:clear_ctl_reg_lat, :scan_out] => :clear_ctl_reg_lat_scanout

  instance :npc_nonseq_lat, TluTrlCtlMsffCtlMacroWidth5
  port :npc_nonseq_lat_din => [:npc_nonseq_lat, :din]
  port :l1clk => [:npc_nonseq_lat, :l1clk]
  port :npc_nonseq_lat_scanin => [:npc_nonseq_lat, :scan_in]
  port :siclk => [:npc_nonseq_lat, :siclk]
  port :soclk => [:npc_nonseq_lat, :soclk]
  port [:npc_nonseq_lat, :dout] => :npc_nonseq_lat_dout
  port [:npc_nonseq_lat, :scan_out] => :npc_nonseq_lat_scanout

  instance :pc_sel_trap_pc_lat, TluTrlCtlMsffCtlMacroWidth4
  port :pc_sel_trap_pc_in => [:pc_sel_trap_pc_lat, :din]
  port :l1clk => [:pc_sel_trap_pc_lat, :l1clk]
  port :pc_sel_trap_pc_lat_scanin => [:pc_sel_trap_pc_lat, :scan_in]
  port :siclk => [:pc_sel_trap_pc_lat, :siclk]
  port :soclk => [:pc_sel_trap_pc_lat, :soclk]
  port [:pc_sel_trap_pc_lat, :dout] => :pc_sel_trap_pc_lat_dout
  port [:pc_sel_trap_pc_lat, :scan_out] => :pc_sel_trap_pc_lat_scanout

  instance :npc_sel_trap_npc_lat, TluTrlCtlMsffCtlMacroWidth4
  port :npc_sel_trap_npc_in => [:npc_sel_trap_npc_lat, :din]
  port :l1clk => [:npc_sel_trap_npc_lat, :l1clk]
  port :npc_sel_trap_npc_lat_scanin => [:npc_sel_trap_npc_lat, :scan_in]
  port :siclk => [:npc_sel_trap_npc_lat, :siclk]
  port :soclk => [:npc_sel_trap_npc_lat, :soclk]
  port [:npc_sel_trap_npc_lat, :dout] => :npc_sel_trap_npc_lat_dout
  port [:npc_sel_trap_npc_lat, :scan_out] => :npc_sel_trap_npc_lat_scanout

  instance :check_tsa_ecc_lat, TluTrlCtlMsffCtlMacroWidth12
  port :check_tsa_ecc_lat_din => [:check_tsa_ecc_lat, :din]
  port :l1clk => [:check_tsa_ecc_lat, :l1clk]
  port :check_tsa_ecc_lat_scanin => [:check_tsa_ecc_lat, :scan_in]
  port :siclk => [:check_tsa_ecc_lat, :siclk]
  port :soclk => [:check_tsa_ecc_lat, :soclk]
  port [:check_tsa_ecc_lat, :dout] => :check_tsa_ecc_lat_dout
  port [:check_tsa_ecc_lat, :scan_out] => :check_tsa_ecc_lat_scanout

  instance :shscanid_lat, TluTrlCtlMsffCtlMacroWidth3
  port :tcu_shscanid => [:shscanid_lat, :din]
  port :l1clk => [:shscanid_lat, :l1clk]
  port :shscanid_lat_scanin => [:shscanid_lat, :scan_in]
  port :siclk => [:shscanid_lat, :siclk]
  port :soclk => [:shscanid_lat, :soclk]
  port [:shscanid_lat, :dout] => :shscanid_lat_dout
  port [:shscanid_lat, :scan_out] => :shscanid_lat_scanout

  instance :capture_ss_lat, TluTrlCtlMsffCtlMacroWidth1
  port :capture_ss_in => [:capture_ss_lat, :din]
  port :l1clk => [:capture_ss_lat, :l1clk]
  port :capture_ss_lat_scanin => [:capture_ss_lat, :scan_in]
  port :siclk => [:capture_ss_lat, :siclk]
  port :soclk => [:capture_ss_lat, :soclk]
  port [:capture_ss_lat, :dout] => :capture_ss
  port [:capture_ss_lat, :scan_out] => :capture_ss_lat_scanout

  instance :tl_for_tt_lat, TluTrlCtlMsffCtlMacroWidth3
  port :tl_for_tt_in => [:tl_for_tt_lat, :din]
  port :l1clk => [:tl_for_tt_lat, :l1clk]
  port :tl_for_tt_lat_scanin => [:tl_for_tt_lat, :scan_in]
  port :siclk => [:tl_for_tt_lat, :siclk]
  port :soclk => [:tl_for_tt_lat, :soclk]
  port [:tl_for_tt_lat, :dout] => :tl_for_tt_lat_dout
  port [:tl_for_tt_lat, :scan_out] => :tl_for_tt_lat_scanout

  instance :spares, TluTrlCtlSpareCtlMacroNum16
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
    maxtl <= lit(6, width: 3)
    maxptl <= lit(2, width: 3)
    maxtl_minus_one <= (maxtl - lit(1, width: 3))
    maxgl <= lit(3, width: 2)
    thread_active <= (fls_core_running | core_running_status)
    clear_l1en_per_thread_int <= ((trap_taken0 & (~take_itw_last.replicate(4))) & suppress_don_ret_taken_.replicate(4))
    _l1en_per_thread_int_in_1 = (((((tlu_flush_ifu | flush_ifu_last) | fls_res_request) | fls_lsr_request) | fls_nns_request) | fls_ssr_request)
    _l1en_per_thread_int_in_2 = ((_l1en_per_thread_int_in_1 | mmu_write_itlb) | ((l1en_per_thread_int & (~clear_l1en_per_thread_int)) & thread_active))
    l1en_per_thread_int_in <= (_l1en_per_thread_int_in_2 | (~lsu_tlu_pmen).replicate(4))
    l1en_don_ret_in <= (trap_taken0 & (take_don_last | take_ret_last).replicate(4))
    l1en_per_thread <= ((fls_trl_l1en | l1en_per_thread_int) | l1en_don_ret)
    cwq_busy_in <= spu_tlu_cwq_busy
    cwq_interlock_ <= (~cwq_busy.replicate(4))
    quiesced_in <= (((((stb_empty & i_quiesce) & p_quiesce) & ma_idle) & cwq_interlock_) & (~pitw_req_in))
    pidl_req_in <= ((fls_idl_request | idl_req) & core_running_status)
    idl_req_in <= (pidl_req_in & quiesced)
    _ma_idle_3 = cat(
      (ma_tid[1..0] == lit(3, width: 2)), (ma_tid[1..0] == lit(2, width: 2)),
      (ma_tid[1..0] == lit(1, width: 2)), (ma_tid[1..0] == lit(0, width: 2))
    )
    ma_idle <= (~((ma_busy & (ma_tid[2] == thread_group)).replicate(4) & _ma_idle_3))
    core_running_status_in <= ((core_running_status | trap_por_res_ssr) & (~idl_req_in))
    ever_been_running_in <= (ever_been_running | core_running_status)
    spc_core_running_status <= core_running_status
    trl_core_running_status <= core_running_status
    pdisrupting_req <= lit(0, width: 4)
    disrupting_req <= lit(0, width: 4)
    por_req_in <= (fls_por_request | por_req)
    por_req_in_ntt <= (por_req_in & (~trap_taken0))
    pxir_req_in <= (fls_xir_request | xir_req)
    xir_req_in <= (pxir_req_in & stb_empty)
    pxir_req_in_ntt <= (pxir_req_in & (~trap_taken0))
    peer_req_in <= (fls_eer_request | eer_req)
    eer_req_in <= (peer_req_in & stb_empty)
    peer_req_in_ntt <= (peer_req_in & (~trap_taken0))
    icp_req_in <= ((fls_icp_request.replicate(4) & tid_dec_w) | icp_req)
    icp_req_in_ntt <= (icp_req_in & (~trap_taken0))
    pftt_req_in <= (fls_ftt_request | ftt_req)
    ftt_req_in <= (pftt_req_in & stb_empty)
    pftt_req_in_ntt <= (pftt_req_in & (~trap_taken0))
    pivt_req_in <= (fls_ivt_request | ivt_req)
    ivt_req_in <= (pivt_req_in & (~stb_wait))
    pivt_req_in_ntt <= (pivt_req_in & (~trap_taken0))
    pmqr_req_in <= (fls_mqr_request | mqr_req)
    mqr_req_in <= (pmqr_req_in & (~stb_wait))
    pmqr_req_in_ntt <= (pmqr_req_in & (~trap_taken0))
    pdqr_req_in <= (fls_dqr_request | dqr_req)
    dqr_req_in <= (pdqr_req_in & (~stb_wait))
    pdqr_req_in_ntt <= (pdqr_req_in & (~trap_taken0))
    prqr_req_in <= (fls_rqr_request | rqr_req)
    rqr_req_in <= (prqr_req_in & (~stb_wait))
    prqr_req_in_ntt <= (prqr_req_in & (~trap_taken0))
    pres_req_in <= ((fls_res_request | res_req) & ever_been_running)
    res_req_in <= pres_req_in
    pres_req_in_ntt <= (pres_req_in & (~trap_taken0))
    pssr_req_in <= (fls_ssr_request | ssr_req)
    ssr_req_in <= (pssr_req_in & quiesced)
    ssr_req_in_for_taken <= (pssr_req_in & quiesced_last)
    pssr_req_in_ntt <= ((pssr_req_in & (~tlu_flush_ifu)) & (~(trap_taken0 & take_ssr_last.replicate(4))))
    _ssc_req_in_4 = (((((fls_ssc_request | ssc_req) & (~quiesced)) & (~fei_or_fof_incoming)) & (~fls_dae_request)) & (~fls_pra_request))
    ssc_req_in <= ((((_ssc_req_in_4 & (~fls_pmu_request)) & (~fls_ipe_request)) & (~fls_dbz_request)) & (~fls_ups_request))
    trl_ss_complete <= (ssc_req & quiesced)
    pnns_req_in <= (fls_nns_request | nns_req)
    nns_req_in <= pnns_req_in
    pnns_req_in_ntt <= (pnns_req_in & (~trap_taken0))
    psir_req_in <= ((fls_sir_request | sir_req) & (~pdisrupting_req))
    sir_req_in <= (psir_req_in & stb_empty)
    psir_req_in_ntt <= (psir_req_in & (~trap_taken0))
    pitm_req_in <= ((fls_itm_request | itm_req) & (~disrupting_req))
    itm_req_in <= ((((pitm_req_in & (~stb_wait)) & (~irt_req_in)) & (~tlz_req_in)) & (~pmu_req_in))
    pitm_req_in_ntt <= (pitm_req_in & (~trap_taken0))
    piit_req_in <= ((i_tte_outofrange | iit_req) & (~disrupting_req))
    iit_req_in <= (piit_req_in & (~stb_wait))
    piit_req_in_ntt <= (piit_req_in & (~trap_taken0))
    piln_req_in <= (((fls_iln_request | iln_req) & (~pdisrupting_req)) & (~sir_req))
    iln_req_in <= (piln_req_in & (~stb_wait))
    piln_req_in_ntt <= (piln_req_in & (~trap_taken0))
    phst_req_in <= (((fls_hst_request | hst_req) & (~pdisrupting_req)) & (~sir_req))
    hst_req_in <= (phst_req_in & (~stb_wait))
    phst_req_in_ntt <= (phst_req_in & (~trap_taken0))
    ptlz_req_in <= (((fls_tlz_request | tlz_req) & (~pdisrupting_req)) & (~sir_req))
    tlz_req_in <= (ptlz_req_in & (~stb_wait))
    ptlz_req_in_ntt <= (ptlz_req_in & (~trap_taken0))
    psma_req_in <= (((fls_sma_request | sma_req) & (~pdisrupting_req)) & (~sir_req))
    sma_req_in <= (psma_req_in & (~stb_wait))
    psma_req_in_ntt <= (psma_req_in & (~trap_taken1))
    pcwq_req_in <= (((fls_cwq_request | cwq_req) & (~pdisrupting_req)) & (~sir_req))
    cwq_req_in <= (pcwq_req_in & (~stb_wait))
    pcwq_req_in_ntt <= (pcwq_req_in & (~trap_taken1))
    pade_req_in <= (((fls_ade_request | ade_req) & (~pdisrupting_req)) & (~sir_req))
    ade_req_in <= (pade_req_in & stb_empty)
    pade_req_in_ntt <= (pade_req_in & (~trap_taken1))
    piae_req_in <= ((fls_iae_request | iae_req) & (~disrupting_req))
    iae_req_in <= (piae_req_in & stb_empty)
    piae_req_in_ntt <= (piae_req_in & (~trap_taken1))
    pipe_req_in <= (((fls_ipe_request | ipe_req) | tpe_exc) & (~disrupting_req))
    ipe_req_in <= (pipe_req_in & stb_empty)
    pipe_req_in_ntt <= (pipe_req_in & (~(trap_taken1 & (~take_lsr_last.replicate(4)))))
    pipv_req_in <= (((fls_ipv_request.replicate(4) & tid_dec_w) | ipv_req) & (~disrupting_req))
    ipv_req_in <= (pipv_req_in & (~stb_wait))
    pipv_req_in_ntt <= (pipv_req_in & (~trap_taken1))
    piua_req_in <= ((i_unauth_access | iua_req) & (~disrupting_req))
    iua_req_in <= (piua_req_in & (~stb_wait))
    piua_req_in_ntt <= (piua_req_in & (~trap_taken1))
    pinp_req_in <= (((fls_inp_request.replicate(4) & tid_dec_w) | inp_req) & (~disrupting_req))
    inp_req_in <= (pinp_req_in & (~stb_wait))
    pinp_req_in_ntt <= (pinp_req_in & (~trap_taken1))
    piar_req_in <= (((fls_iar_request.replicate(4) & tid_dec_w) | iar_req) & (~disrupting_req))
    iar_req_in <= (piar_req_in & (~stb_wait))
    piar_req_in_ntt <= (piar_req_in & (~trap_taken1))
    pirr_req_in <= (((fls_irr_request.replicate(4) & tid_dec_w) | irr_req) & (~disrupting_req))
    irr_req_in <= (pirr_req_in & (~stb_wait))
    pirr_req_in_ntt <= (pirr_req_in & (~trap_taken1))
    pmar_req_in <= (((fls_mar_request.replicate(4) & tid_dec_w) | mar_req) & (~disrupting_req))
    mar_req_in <= (pmar_req_in & (~stb_wait))
    pmar_req_in_ntt <= (pmar_req_in & (~trap_taken1))
    pmrr_req_in <= (((fls_mrr_request.replicate(4) & tid_dec_w) | mrr_req) & (~disrupting_req))
    mrr_req_in <= (pmrr_req_in & (~stb_wait))
    pmrr_req_in_ntt <= (pmrr_req_in & (~trap_taken1))
    ppro_req_in <= (((fls_pro_request.replicate(4) & tid_dec_w) | pro_req) & (~disrupting_req))
    pro_req_in <= (ppro_req_in & (~stb_wait))
    ppro_req_in_ntt <= (ppro_req_in & (~trap_taken1))
    pill_req_in <= (((fls_ill_request.replicate(4) & tid_dec_w) | ill_req) & (~disrupting_req))
    ill_req_in <= (pill_req_in & (~stb_wait))
    pill_req_in_ntt <= (pill_req_in & (~trap_taken1))
    pdon_req_in <= (((fls_don_request.replicate(4) & tid_dec_w) | don_req) & (~disrupting_req))
    don_req_in <= ((~stall_don_ret).replicate(4) & pdon_req_in)
    pdon_req_in_ntt <= (pdon_req_in & ((~trap_taken1) | hole_in_p.replicate(4)))
    pret_req_in <= (((fls_ret_request.replicate(4) & tid_dec_w) | ret_req) & (~disrupting_req))
    ret_req_in <= ((~stall_don_ret).replicate(4) & pret_req_in)
    pret_req_in_ntt <= (pret_req_in & ((~trap_taken1) | hole_in_p.replicate(4)))
    pfpd_req_in <= (((fls_fpd_request.replicate(4) & tid_dec_w) | fpd_req) & (~disrupting_req))
    fpd_req_in <= (pfpd_req_in & (~stb_wait))
    pfpd_req_in_ntt <= (pfpd_req_in & (~trap_taken1))
    psnn_req_in <= (((fls_snn_request.replicate(4) & tid_dec_w) | snn_req) & (~disrupting_req))
    snn_req_in <= (psnn_req_in & (~stb_wait))
    psnn_req_in_ntt <= (psnn_req_in & (~trap_taken1))
    psno_req_in <= (((fls_sno_request.replicate(4) & tid_dec_w) | sno_req) & (~disrupting_req))
    sno_req_in <= (psno_req_in & (~stb_wait))
    psno_req_in_ntt <= (psno_req_in & (~trap_taken1))
    pfnn_req_in <= (((fls_fnn_request.replicate(4) & tid_dec_w) | fnn_req) & (~disrupting_req))
    fnn_req_in <= (pfnn_req_in & (~stb_wait))
    pfnn_req_in_ntt <= (pfnn_req_in & (~trap_taken1))
    pfno_req_in <= (((fls_fno_request.replicate(4) & tid_dec_w) | fno_req) & (~disrupting_req))
    fno_req_in <= (pfno_req_in & (~stb_wait))
    pfno_req_in_ntt <= (pfno_req_in & (~trap_taken1))
    pclw_req_in <= (((fls_clw_request.replicate(4) & tid_dec_w) | clw_req) & (~disrupting_req))
    clw_req_in <= (pclw_req_in & (~stb_wait))
    pclw_req_in_ntt <= (pclw_req_in & (~trap_taken1))
    pdtm_req_in <= ((fls_dtm_request | dtm_req) & (~disrupting_req))
    _dtm_req_in_5 = (((((pdtm_req_in & (~stb_wait)) & (~ill_req_in)) & (~maa_req_in)) & (~ldf_req_in)) & (~stf_req_in))
    dtm_req_in <= (_dtm_req_in_5 & (~pra_req_in))
    pdtm_req_in_ntt <= (pdtm_req_in & (~trap_taken2))
    pldf_req_in <= (((fls_ldf_request.replicate(4) & tid_dec_w) | ldf_req) & (~disrupting_req))
    ldf_req_in <= (((pldf_req_in & (~stb_wait)) & (~ill_req_in)) & (~maa_req_in))
    pldf_req_in_ntt <= (pldf_req_in & (~trap_taken2))
    pstf_req_in <= (((fls_stf_request.replicate(4) & tid_dec_w) | stf_req) & (~disrupting_req))
    stf_req_in <= (((pstf_req_in & (~stb_wait)) & (~ill_req_in)) & (~maa_req_in))
    pstf_req_in_ntt <= (pstf_req_in & (~trap_taken2))
    pdap_req_in <= (((fls_dap_request.replicate(4) & tid_dec_w) | dap_req) & (~disrupting_req))
    _dap_req_in_6 = (((((pdap_req_in & (~stb_wait)) & (~ill_req_in)) & (~maa_req_in)) & (~ldf_req_in)) & (~stf_req_in))
    dap_req_in <= (_dap_req_in_6 & (~pra_req_in))
    pdap_req_in_ntt <= (pdap_req_in & (~trap_taken2))
    pvaw_req_in <= (((fls_vaw_request.replicate(4) & tid_dec_w) | vaw_req) & (~disrupting_req))
    vaw_req_in <= (pvaw_req_in & (~stb_wait))
    pvaw_req_in_ntt <= (pvaw_req_in & (~trap_taken2))
    piaw_req_in <= (((fls_iaw_request.replicate(4) & tid_dec_w) | iaw_req) & (~disrupting_req))
    iaw_req_in <= (piaw_req_in & (~stb_wait))
    piaw_req_in_ntt <= (piaw_req_in & (~trap_taken2))
    ppaw_req_in <= (((fls_paw_request.replicate(4) & tid_dec_w) | paw_req) & (~disrupting_req))
    paw_req_in <= (ppaw_req_in & (~stb_wait))
    ppaw_req_in_ntt <= (ppaw_req_in & (~trap_taken2))
    pmaa_req_in <= (((fls_maa_request.replicate(4) & tid_dec_w) | maa_req) & (~disrupting_req))
    maa_req_in <= ((pmaa_req_in & (~stb_wait)) & (~ill_req_in))
    pmaa_req_in_ntt <= (pmaa_req_in & (~trap_taken2))
    _fpx_tid_dec_fw_7 = cat(
      (fgu_fpx_trap_tid_fw[1] & fgu_fpx_trap_tid_fw[0]),
      (fgu_fpx_trap_tid_fw[1] & (~fgu_fpx_trap_tid_fw[0])),
      ((~fgu_fpx_trap_tid_fw[1]) & fgu_fpx_trap_tid_fw[0]),
      ((~fgu_fpx_trap_tid_fw[1]) & (~fgu_fpx_trap_tid_fw[0]))
    )
    fpx_tid_dec_fw <= ((thread_group == fgu_fpx_trap_tid_fw[2]).replicate(4) & _fpx_tid_dec_fw_7)
    _fpd_tid_dec_fw_8 = cat(
      (fgu_fpd_trap_tid_fw[1] & fgu_fpd_trap_tid_fw[0]),
      (fgu_fpd_trap_tid_fw[1] & (~fgu_fpd_trap_tid_fw[0])),
      ((~fgu_fpd_trap_tid_fw[1]) & fgu_fpd_trap_tid_fw[0]),
      ((~fgu_fpd_trap_tid_fw[1]) & (~fgu_fpd_trap_tid_fw[0]))
    )
    fpd_tid_dec_fw <= ((thread_group == fgu_fpd_trap_tid_fw[2]).replicate(4) & _fpd_tid_dec_fw_8)
    fei_or_fof_incoming <= (((fgu_fpx_ieee_trap_fw | fgu_fpx_unfin_fw).replicate(4) & fpx_tid_dec_fw) | ((fgu_fpd_ieee_trap_fw | fgu_fpd_unfin_fw).replicate(4) & fpd_tid_dec_fw))
    pfpe_req_in <= ((((fls_fpe_request.replicate(4) & tid_dec_w) | fpe_req) & (~disrupting_req)) & (~fei_or_fof_incoming))
    fpe_req_in <= pfpe_req_in
    pfpe_req_in_ntt <= (pfpe_req_in & (~trap_taken2))
    pfei_req_in <= ((fls_fei_request | fei_req) & (~disrupting_req))
    fei_req_in <= (pfei_req_in & (~stb_wait))
    pfei_req_in_ntt <= (pfei_req_in & ((~trap_taken2) | (take_fpe_last | take_lsr_nns_last).replicate(4)))
    pfof_req_in <= ((fls_fof_request | fof_req) & (~disrupting_req))
    fof_req_in <= (pfof_req_in & (~stb_wait))
    pfof_req_in_ntt <= (pfof_req_in & ((~trap_taken2) | (take_fpe_last | take_lsr_nns_last).replicate(4)))
    ppra_req_in <= ((fls_pra_request | pra_req) & (~disrupting_req))
    pra_req_in <= (((((ppra_req_in & (~stb_wait)) & (~ill_req_in)) & (~maa_req_in)) & (~ldf_req_in)) & (~stf_req_in))
    ppra_req_in_ntt <= (ppra_req_in & (~(trap_taken1 & (~take_lsr_last.replicate(4)))))
    pdia_req_in <= (((fls_dia_request.replicate(4) & tid_dec_w) | dia_req) & (~disrupting_req))
    _dia_req_in_9 = (((((pdia_req_in & (~stb_wait)) & (~ill_req_in)) & (~maa_req_in)) & (~ldf_req_in)) & (~stf_req_in))
    dia_req_in <= (_dia_req_in_9 & (~pra_req_in))
    pdia_req_in_ntt <= (pdia_req_in & (~trap_taken2))
    pups_req_in <= ((fls_ups_request | ups_req) & (~disrupting_req))
    _ups_req_in_10 = (((((pups_req_in & (~stb_wait)) & (~ill_req_in)) & (~maa_req_in)) & (~ldf_req_in)) & (~stf_req_in))
    ups_req_in <= (_ups_req_in_10 & (~pra_req_in))
    pups_req_in_ntt <= (pups_req_in & (~trap_taken2))
    pdpv_req_in <= (((fls_dpv_request.replicate(4) & tid_dec_w) | dpv_req) & (~disrupting_req))
    _dpv_req_in_11 = (((((pdpv_req_in & (~stb_wait)) & (~ill_req_in)) & (~maa_req_in)) & (~ldf_req_in)) & (~stf_req_in))
    dpv_req_in <= (_dpv_req_in_11 & (~pra_req_in))
    pdpv_req_in_ntt <= (pdpv_req_in & (~trap_taken2))
    pdnc_req_in <= (((fls_dnc_request.replicate(4) & tid_dec_w) | dnc_req) & (~disrupting_req))
    _dnc_req_in_12 = (((((pdnc_req_in & (~stb_wait)) & (~ill_req_in)) & (~maa_req_in)) & (~ldf_req_in)) & (~stf_req_in))
    dnc_req_in <= (_dnc_req_in_12 & (~pra_req_in))
    pdnc_req_in_ntt <= (pdnc_req_in & (~trap_taken2))
    pdnf_req_in <= (((fls_dnf_request.replicate(4) & tid_dec_w) | dnf_req) & (~disrupting_req))
    _dnf_req_in_13 = (((((pdnf_req_in & (~stb_wait)) & (~ill_req_in)) & (~maa_req_in)) & (~ldf_req_in)) & (~stf_req_in))
    dnf_req_in <= (_dnf_req_in_13 & (~pra_req_in))
    pdnf_req_in_ntt <= (pdnf_req_in & (~trap_taken2))
    pdso_req_in <= (((fls_dso_request.replicate(4) & tid_dec_w) | dso_req) & (~disrupting_req))
    _dso_req_in_14 = (((((pdso_req_in & (~stb_wait)) & (~ill_req_in)) & (~maa_req_in)) & (~ldf_req_in)) & (~stf_req_in))
    dso_req_in <= (_dso_req_in_14 & (~pra_req_in))
    pdso_req_in_ntt <= (pdso_req_in & (~trap_taken2))
    ptof_req_in <= (((fls_tof_request.replicate(4) & tid_dec_w) | tof_req) & (~disrupting_req))
    tof_req_in <= (ptof_req_in & (~stb_wait))
    ptof_req_in_ntt <= (ptof_req_in & (~trap_taken2))
    pdbz_req_in <= ((fls_dbz_request | dbz_req) & (~disrupting_req))
    dbz_req_in <= (pdbz_req_in & (~stb_wait))
    pdbz_req_in_ntt <= (pdbz_req_in & ((~trap_taken2) | take_lsr_nns_last.replicate(4)))
    tcc_h <= cat(fls_tcc_number_3[7], fls_tcc_number_2[7], fls_tcc_number_1[7], fls_tcc_number_0[7])
    ptcc_req_in <= (((fls_tcc_request.replicate(4) & tid_dec_w) | tcc_req) & (~disrupting_req))
    tcc_req_in <= (ptcc_req_in & (((~stb_wait) & tcc_h) | ((~stb_wait) & (~tcc_h))))
    ptcc_req_in_ntt <= (ptcc_req_in & (~trap_taken3))
    pdae_req_in <= ((fls_dae_request | dae_req) & (~disrupting_req))
    _dae_req_in_15 = (((((pdae_req_in & stb_empty) & (~ill_req_in)) & (~maa_req_in)) & (~ldf_req_in)) & (~stf_req_in))
    dae_req_in <= (_dae_req_in_15 & (~pra_req_in))
    pdae_req_in_ntt <= (pdae_req_in & (~trap_taken3))
    dbz_incoming <= (fgu_fpd_idiv0_trap_fw.replicate(4) & fpx_tid_dec_fw)
    _plsr_req_in_16 = (((trap_taken3 & (take_lsr_last | take_fpe_last).replicate(4)) | real_trap_last) | fei_or_fof_incoming)
    _plsr_req_in_17 = ((fls_lsr_request | lsr_req) & (~((_plsr_req_in_16 | (fls_fpd_request.replicate(4) & tid_dec_w)) | dbz_incoming)))
    plsr_req_in <= (_plsr_req_in_17 & (~disrupting_req))
    lsr_req_in <= (plsr_req_in & (~itw_req))
    pirt_req_in <= (((fls_irt_request.replicate(4) & tid_dec_w) | irt_req) & (~disrupting_req))
    irt_req_in <= (((pirt_req_in & (~stb_wait)) & (~tlz_req_in)) & (~pmu_req_in))
    pirt_req_in_ntt <= (pirt_req_in & (~trap_taken3))
    pdrt_req_in <= (((fls_drt_request.replicate(4) & tid_dec_w) | drt_req) & (~disrupting_req))
    drt_req_in <= (pdrt_req_in & (~stb_wait))
    pdrt_req_in_ntt <= (pdrt_req_in & (~trap_taken3))
    pdit_req_in <= ((d_tte_outofrange | dit_req) & (~disrupting_req))
    dit_req_in <= (pdit_req_in & (~stb_wait))
    pdit_req_in_ntt <= (pdit_req_in & (~trap_taken3))
    ppmu_req_in <= ((fls_pmu_request | pmu_req) & (~disrupting_req))
    pmu_req_in <= ((ppmu_req_in & (~stb_wait)) & (~tlz_req_in))
    ppmu_req_in_ntt <= (ppmu_req_in & (~trap_taken3))
    pime_req_in <= ((fls_ime_request | ime_req) & (~disrupting_req))
    ime_req_in <= (pime_req_in & stb_empty)
    pime_req_in_ntt <= (pime_req_in & (~trap_taken3))
    pdme_req_in <= ((fls_dme_request | dme_req) & (~disrupting_req))
    dme_req_in <= (pdme_req_in & stb_empty)
    pdme_req_in_ntt <= (pdme_req_in & (~trap_taken3))
    pitw_req_in <= (((write_itlb | itw_req) & (~(take_itw_last.replicate(4) & trap_taken3))) & (~disrupting_req))
    itw_req_in <= (pitw_req_in & ((~trlx_itw_wait) & (~trlx_itw_last)).replicate(4))
    trl_itw_wait <= reduce_or(cat(itw_req, write_itlb))
    trl_itw_last <= take_itw_last
    _phtd_req_in_18 = ((((reload_done | htd_req) & (~pssr_req_in)) | (fls_ref_request.replicate(4) & tid_dec_w)) & (~(take_htd_last.replicate(4) & trap_taken3)))
    phtd_req_in <= (_phtd_req_in_18 & (~disrupting_req))
    htd_req_in <= (phtd_req_in & (~itw_req))
    phim_req_in <= ((i_tsb_miss | him_req) & (~disrupting_req))
    him_req_in <= (phim_req_in & (~stb_wait))
    phim_req_in_ntt <= (phim_req_in & (~trap_taken3))
    phdm_req_in <= ((d_tsb_miss | hdm_req) & (~disrupting_req))
    hdm_req_in <= (phdm_req_in & (~stb_wait))
    phdm_req_in_ntt <= (phdm_req_in & (~trap_taken3))
    pibp_req_in <= (((fls_ibp_request.replicate(4) & tid_dec_w) | ibp_req) & (~disrupting_req))
    ibp_req_in <= ((pibp_req_in & (~stb_wait)) & (~tlz_req_in))
    pibp_req_in_ntt <= (pibp_req_in & (~trap_taken3))
    ptct_req_in <= (((fls_tct_request.replicate(4) & tid_dec_w) | tct_req) & (~disrupting_req))
    tct_req_in <= ((ptct_req_in & (~stb_wait)) & (~tlz_req_in))
    ptct_req_in_ntt <= (ptct_req_in & (~trap_taken3))
    reset_category <= ((((por_req_in | xir_req_in) | sir_req_in) & (~trap_ndr)) & (~trap_taken5))
    _disrupt_category_19 = ((((((ade_req_in | iln_req_in) | hst_req_in) | tlz_req_in) | sma_req_in) | cwq_req_in) | ivt_req_in)
    _disrupt_category_20 = ((((((_disrupt_category_19 | mqr_req_in) | dqr_req_in) | rqr_req_in) | eer_req_in) | ftt_req_in) & (~trap_ndr))
    disrupt_category <= (_disrupt_category_20 & (~trap_taken5))
    divide_category <= ((dbz_req_in & (~trap_ndr)) & (~trap_taken5))
    long_category <= ((dae_req_in & (~trap_ndr)) & (~trap_taken5))
    fgu_category <= (((fei_req_in | fof_req_in) & (~trap_ndr)) & (~trap_taken5))
    don_ret_category <= (((don_req_in | ret_req_in) & (~trap)) & ((~trap_taken5) | hole_in_p.replicate(4)))
    _notrap_category_21 = ((((((htd_req_in | fpe_req_in) | lsr_req_in) | res_req_in) | ssr_req_in) | nns_req_in) | icp_req_in)
    notrap_category <= ((_notrap_category_21 & (~trap_ndr)) & (~trap_taken5))
    itw_category <= ((itw_req_in & (~trap_itw)) & (~trap_itw_taken))
    _other_category_22 = ((((((iae_req_in | ipv_req_in) | inp_req_in) | iua_req_in) | ipe_req_in) | iar_req_in) | irr_req_in)
    _other_category_23 = ((((((_other_category_22 | mar_req_in) | mrr_req_in) | pro_req_in) | ill_req_in) | fpd_req_in) | snn_req_in)
    _other_category_24 = ((((((_other_category_23 | sno_req_in) | fnn_req_in) | fno_req_in) | clw_req_in) | ldf_req_in) | stf_req_in)
    _other_category_25 = ((((((_other_category_24 | dap_req_in) | vaw_req_in) | iaw_req_in) | paw_req_in) | maa_req_in) | pra_req_in)
    _other_category_26 = ((((((_other_category_25 | dia_req_in) | ups_req_in) | dpv_req_in) | dnc_req_in) | dnf_req_in) | dso_req_in)
    _other_category_27 = ((((((_other_category_26 | tof_req_in) | tcc_req_in) | itm_req_in) | dtm_req_in) | him_req_in) | hdm_req_in)
    _other_category_28 = ((((((_other_category_27 | irt_req_in) | drt_req_in) | pmu_req_in) | ime_req_in) | dme_req_in) | ibp_req_in)
    other_category <= (((((_other_category_28 | tct_req_in) | iit_req_in) | dit_req_in) & (~trap_ndr)) & (~trap_taken5))
    _reset_pre_trap_in_29 = cat(
      (reset_category[3] & (~reduce_or(reset_category[2..0]))),
      (reset_category[2] & (~reduce_or(reset_category[1..0]))),
      (reset_category[1] & (~reset_category[0])), reset_category[0]
    )
    reset_pre_trap_in <= (_reset_pre_trap_in_29 & (stb_empty | por_req_in))
    disrupt_pre_trap_in <= cat(
      (disrupt_category[3] & (~reduce_or(disrupt_category[2..0]))),
      (disrupt_category[2] & (~reduce_or(disrupt_category[1..0]))),
      (disrupt_category[1] & (~disrupt_category[0])), disrupt_category[0]
    )
    divide_pre_trap_in <= cat(
      (divide_category[3] & (~reduce_or(divide_category[2..0]))),
      (divide_category[2] & (~reduce_or(divide_category[1..0]))),
      (divide_category[1] & (~divide_category[0])), divide_category[0]
    )
    long_pre_trap_in <= cat(
      (long_category[3] & (~reduce_or(long_category[2..0]))),
      (long_category[2] & (~reduce_or(long_category[1..0]))),
      (long_category[1] & (~long_category[0])), long_category[0]
    )
    fgu_pre_trap_in <= cat(
      (fgu_category[3] & (~reduce_or(fgu_category[2..0]))),
      (fgu_category[2] & (~reduce_or(fgu_category[1..0]))), (fgu_category[1] & (~fgu_category[0])),
      fgu_category[0]
    )
    don_ret_pre_trap_in <= cat(
      (don_ret_category[3] & (~reduce_or(don_ret_category[2..0]))),
      (don_ret_category[2] & (~reduce_or(don_ret_category[1..0]))),
      (don_ret_category[1] & (~don_ret_category[0])), don_ret_category[0]
    )
    notrap_pre_trap_in <= cat(
      (notrap_category[3] & (~reduce_or(notrap_category[2..0]))),
      (notrap_category[2] & (~reduce_or(notrap_category[1..0]))),
      (notrap_category[1] & (~notrap_category[0])), notrap_category[0]
    )
    itw_pre_trap_in <= cat(
      (itw_category[3] & (~reduce_or(itw_category[2..0]))),
      (itw_category[2] & (~reduce_or(itw_category[1..0]))), (itw_category[1] & (~itw_category[0])),
      itw_category[0]
    )
    other_pre_trap_in <= cat(
      (other_category[3] & (~reduce_or(other_category[2..0]))),
      (other_category[2] & (~reduce_or(other_category[1..0]))),
      (other_category[1] & (~other_category[0])), other_category[0]
    )
    pre_allow_trap_in <= ((((((~asi_rmw_tsa) & (~take_don)) & (~take_ret)) & (~take_don_last)) & (~take_ret_last)) & (~take_itw))
    allow_trap <= ((~asi_preempt_trap) & pre_allow_trap)
    pre_allow_don_ret_in <= (((~take_don) & (~take_ret)) & (~take_itw))
    allow_don_ret <= ((~asi_preempt_done_retry) & pre_allow_don_ret)
    take_reset_in <= reduce_or((reset_category & (stb_empty | por_req_in)))
    take_disrupt_in <= (reduce_or(disrupt_category) & (~take_reset_in))
    take_div_in <= ((reduce_or(divide_category) & (~take_disrupt_in)) & (~take_reset_in))
    take_long_in <= (((reduce_or(long_category) & (~take_div_in)) & (~take_disrupt_in)) & (~take_reset_in))
    take_fgu_in <= ((((reduce_or(fgu_category) & (~take_long_in)) & (~take_div_in)) & (~take_disrupt_in)) & (~take_reset_in))
    _take_other_in_30 = ((((reduce_or(other_category) & (~take_fgu_in)) & (~take_long_in)) & (~take_div_in)) & (~take_disrupt_in))
    take_other_in <= (_take_other_in_30 & (~take_reset_in))
    _take_don_ret_in_31 = ((((reduce_or(don_ret_category) & (~take_other_in)) & (~take_fgu_in)) & (~take_long_in)) & (~take_div_in))
    take_don_ret_in <= (((_take_don_ret_in_31 & (~take_disrupt_in)) & (~take_disrupt_in)) & (~take_reset_in))
    _take_itw_g_in_32 = ((((reduce_or(itw_category) & (~take_don_ret_in)) & (~take_other_in)) & (~take_fgu_in)) & (~take_long_in))
    take_itw_g_in <= ((((_take_itw_g_in_32 & (~take_div_in)) & (~take_disrupt_in)) & (~take_disrupt_in)) & (~take_reset_in))
    _take_notrap_in_33 = ((((reduce_or(notrap_category) & (~take_don_ret_in)) & (~take_other_in)) & (~take_fgu_in)) & (~take_long_in))
    _take_notrap_in_34 = ((((_take_notrap_in_33 & (~take_div_in)) & (~take_disrupt_in)) & (~take_disrupt_in)) & (~take_reset_in))
    take_notrap_in <= (_take_notrap_in_34 & (~take_itw_g_in))
    take_otr_in <= ((((take_disrupt_in | take_div_in) | take_long_in) | take_fgu_in) | take_other_in)
    take_reset <= (ptake_reset & allow_trap)
    take_disrupt <= (ptake_disrupt & allow_trap)
    take_div <= (ptake_div & allow_trap)
    take_long <= (ptake_long & allow_trap)
    take_fgu <= (ptake_fgu & allow_trap)
    take_other <= (ptake_other & allow_trap)
    take_don_ret <= (ptake_don_ret & allow_don_ret)
    take_notrap <= (ptake_notrap & allow_trap)
    take_itw_g <= (((ptake_itw_g & allow_trap) & (~trlx_itw_wait)) & (~trlx_itw_last))
    take_otr <= (ptake_otr & allow_trap)
    take_any_dec <= real_trap
    take_any_dec_last <= real_trap_last
    take_por <= (reduce_or((por_req_in & reset_pre_trap)) & take_reset)
    take_por_dec <= ((por_req_in & reset_pre_trap) & take_reset.replicate(4))
    take_por_dec_last <= (take_por_last.replicate(4) & trap_taken3)
    take_xir <= (reduce_or(((xir_req_in & reset_pre_trap) & (~por_req_in))) & take_reset)
    take_sir <= (reduce_or((((sir_req_in & reset_pre_trap) & (~por_req_in)) & (~xir_req_in))) & take_reset)
    take_ade <= (reduce_or((ade_req_in & disrupt_pre_trap)) & take_disrupt)
    take_iln <= (reduce_or((iln_req_in & disrupt_pre_trap)) & take_disrupt)
    take_ivt <= (reduce_or((ivt_req_in & disrupt_pre_trap)) & take_disrupt)
    take_mqr <= (reduce_or((mqr_req_in & disrupt_pre_trap)) & take_disrupt)
    take_dqr <= (reduce_or((dqr_req_in & disrupt_pre_trap)) & take_disrupt)
    take_rqr <= (reduce_or((rqr_req_in & disrupt_pre_trap)) & take_disrupt)
    take_eer <= (reduce_or((eer_req_in & disrupt_pre_trap)) & take_disrupt)
    take_ftt <= (reduce_or((ftt_req_in & disrupt_pre_trap)) & take_disrupt)
    take_hst <= (reduce_or((hst_req_in & disrupt_pre_trap)) & take_disrupt)
    take_tlz <= (reduce_or((tlz_req_in & disrupt_pre_trap)) & take_disrupt)
    take_sma <= (reduce_or((sma_req_in & disrupt_pre_trap)) & take_disrupt)
    take_cwq <= (reduce_or((cwq_req_in & disrupt_pre_trap)) & take_disrupt)
    take_dae <= (reduce_or((dae_req_in & long_pre_trap)) & take_long)
    take_fei <= (reduce_or((fei_req_in & fgu_pre_trap)) & take_fgu)
    take_fof <= (reduce_or((fof_req_in & fgu_pre_trap)) & take_fgu)
    take_don <= (reduce_or((pdon_req_in & don_ret_pre_trap)) & take_don_ret)
    take_ret <= (reduce_or((pret_req_in & don_ret_pre_trap)) & take_don_ret)
    take_htd <= (reduce_or((htd_req_in & notrap_pre_trap)) & take_notrap)
    take_fpe <= (reduce_or((fpe_req & notrap_pre_trap)) & take_notrap)
    take_lsr <= ((reduce_or((lsr_req_in & notrap_pre_trap)) & take_notrap) & (~take_fpe))
    take_itw <= (reduce_or((itw_req_in & itw_pre_trap)) & take_itw_g)
    take_res <= ((reduce_or((res_req_in & notrap_pre_trap)) & take_notrap) & (~take_fpe))
    take_ssr <= ((reduce_or((ssr_req_in_for_taken & notrap_pre_trap)) & take_notrap) & (~take_fpe))
    take_ssr_por <= (take_por & reduce_or((ssr_req_in_for_taken & reset_pre_trap)))
    take_nns <= ((reduce_or((nns_req_in & notrap_pre_trap)) & take_notrap) & (~take_fpe))
    take_icp <= (reduce_or((icp_req_in & notrap_pre_trap)) & take_notrap)
    take_ipe <= (reduce_or((ipe_req_in & other_pre_trap)) & take_other)
    take_iae <= (reduce_or((iae_req_in & other_pre_trap)) & take_other)
    take_ipv <= (reduce_or((ipv_req_in & other_pre_trap)) & take_other)
    take_inp <= (reduce_or((inp_req_in & other_pre_trap)) & take_other)
    take_iua <= (reduce_or((iua_req_in & other_pre_trap)) & take_other)
    take_iar <= (reduce_or((iar_req_in & other_pre_trap)) & take_other)
    take_irr <= (reduce_or((irr_req_in & other_pre_trap)) & take_other)
    take_mar <= (reduce_or((mar_req_in & other_pre_trap)) & take_other)
    take_mrr <= (reduce_or((mrr_req_in & other_pre_trap)) & take_other)
    take_pro <= (reduce_or((pro_req_in & other_pre_trap)) & take_other)
    take_ill <= (reduce_or((ill_req_in & other_pre_trap)) & take_other)
    take_fpd <= (reduce_or((fpd_req_in & other_pre_trap)) & take_other)
    take_snn <= (reduce_or((snn_req_in & other_pre_trap)) & take_other)
    take_sno <= (reduce_or((sno_req_in & other_pre_trap)) & take_other)
    take_fnn <= (reduce_or((fnn_req_in & other_pre_trap)) & take_other)
    take_fno <= (reduce_or((fno_req_in & other_pre_trap)) & take_other)
    take_clw <= (reduce_or((clw_req_in & other_pre_trap)) & take_other)
    take_ldf <= (reduce_or((ldf_req_in & other_pre_trap)) & take_other)
    take_stf <= (reduce_or((stf_req_in & other_pre_trap)) & take_other)
    take_dap <= ((reduce_or((dap_req_in & other_pre_trap)) & take_other) & (~take_pra))
    take_vaw <= (reduce_or((vaw_req_in & other_pre_trap)) & take_other)
    take_iaw <= (reduce_or((iaw_req_in & other_pre_trap)) & take_other)
    take_paw <= (reduce_or((paw_req_in & other_pre_trap)) & take_other)
    take_maa <= (reduce_or((maa_req_in & other_pre_trap)) & take_other)
    take_pra <= (reduce_or((pra_req_in & other_pre_trap)) & take_other)
    take_dia <= ((reduce_or((dia_req_in & other_pre_trap)) & take_other) & (~take_pra))
    take_ups <= ((reduce_or((ups_req_in & other_pre_trap)) & take_other) & (~take_pra))
    take_dpv <= ((reduce_or((dpv_req_in & other_pre_trap)) & take_other) & (~take_pra))
    take_dnc <= ((reduce_or((dnc_req_in & other_pre_trap)) & take_other) & (~take_pra))
    take_dnf <= ((reduce_or((dnf_req_in & other_pre_trap)) & take_other) & (~take_pra))
    take_dso <= ((reduce_or((dso_req_in & other_pre_trap)) & take_other) & (~take_pra))
    take_tof <= (reduce_or((tof_req_in & other_pre_trap)) & take_other)
    take_tcc <= (reduce_or((tcc_req_in & other_pre_trap)) & take_other)
    take_itm <= (reduce_or((itm_req_in & other_pre_trap)) & take_other)
    take_dtm <= (reduce_or((dtm_req_in & other_pre_trap)) & take_other)
    take_him <= (reduce_or((him_req_in & other_pre_trap)) & take_other)
    take_hdm <= (reduce_or((hdm_req_in & other_pre_trap)) & take_other)
    take_irt <= (reduce_or((irt_req_in & other_pre_trap)) & take_other)
    take_drt <= (reduce_or((drt_req_in & other_pre_trap)) & take_other)
    take_pmu <= (reduce_or((pmu_req_in & other_pre_trap)) & take_other)
    take_ime <= (reduce_or((ime_req_in & other_pre_trap)) & take_other)
    take_dme <= (reduce_or((dme_req_in & other_pre_trap)) & take_other)
    take_ibp <= (reduce_or((ibp_req_in & other_pre_trap)) & take_other)
    take_tct <= (reduce_or((tct_req_in & other_pre_trap)) & take_other)
    take_iit <= (reduce_or((iit_req_in & other_pre_trap)) & take_other)
    take_dit <= (reduce_or((dit_req_in & other_pre_trap)) & take_other)
    tlu_pmu_trap_taken <= (trap_taken3 & take_pmu_last.replicate(4))
    trl_take_sma <= take_sma_last
    trl_take_cwq <= take_cwq_last
    trl_take_xir <= take_xir_last
    trl_take_ftt <= take_ftt_last
    _trap_35 = (((take_reset.replicate(4) & reset_pre_trap) | (take_disrupt.replicate(4) & disrupt_pre_trap)) | (take_div.replicate(4) & divide_pre_trap))
    _trap_36 = ((_trap_35 | (take_long.replicate(4) & long_pre_trap)) | (take_don_ret.replicate(4) & don_ret_pre_trap))
    _trap_37 = ((_trap_36 | (take_notrap.replicate(4) & notrap_pre_trap)) | (take_itw_g.replicate(4) & itw_pre_trap))
    trap <= ((_trap_37 | (take_fgu.replicate(4) & fgu_pre_trap)) | (take_other.replicate(4) & other_pre_trap))
    take_rstnpor <= (take_reset & (~take_por))
    _trap_not_por_38 = (((take_rstnpor.replicate(4) & reset_pre_trap) | (take_disrupt.replicate(4) & disrupt_pre_trap)) | (take_div.replicate(4) & divide_pre_trap))
    _trap_not_por_39 = ((_trap_not_por_38 | (take_long.replicate(4) & long_pre_trap)) | (take_fgu.replicate(4) & fgu_pre_trap))
    trap_not_por <= (_trap_not_por_39 | (take_other.replicate(4) & other_pre_trap))
    _real_trap_40 = ((_trap_35 | (take_long.replicate(4) & long_pre_trap)) | (take_fgu.replicate(4) & fgu_pre_trap))
    real_trap <= (_real_trap_40 | (take_other.replicate(4) & other_pre_trap))
    _trap_ndr_41 = ((_trap_35 | (take_long.replicate(4) & long_pre_trap)) | (take_notrap.replicate(4) & notrap_pre_trap))
    _trap_ndr_42 = ((_trap_ndr_41 | (take_itw_g.replicate(4) & itw_pre_trap)) | (take_fgu.replicate(4) & fgu_pre_trap))
    trap_ndr <= (_trap_ndr_42 | (take_other.replicate(4) & other_pre_trap))
    trap_itw <= (take_itw_g.replicate(4) & itw_pre_trap)
    trap_por_res_ssr <= (((take_por.replicate(4) & reset_pre_trap) | (take_res.replicate(4) & notrap_pre_trap)) | (take_ssr.replicate(4) & notrap_pre_trap))
    trap_taken_in <= (trap & (~(fei_or_fof_incoming | dbz_incoming)))
    trl_trap_taken <= trap_taken
    _trap_type_in_43 = (((take_por.replicate(9) & lit(1, width: 9)) | (take_xir.replicate(9) & lit(3, width: 9))) | (take_sir.replicate(9) & lit(4, width: 9)))
    _trap_type_in_44 = ((_trap_type_in_43 | (take_iln.replicate(9) & cat(lit(4, width: 5), int_level_n))) | (take_ivt.replicate(9) & lit(96, width: 9)))
    _trap_type_in_45 = ((_trap_type_in_44 | (take_mqr.replicate(9) & lit(124, width: 9))) | (take_dqr.replicate(9) & lit(125, width: 9)))
    _trap_type_in_46 = ((_trap_type_in_45 | (take_rqr.replicate(9) & lit(126, width: 9))) | (take_eer.replicate(9) & lit(99, width: 9)))
    _trap_type_in_47 = ((_trap_type_in_46 | (take_ftt.replicate(9) & lit(7, width: 9))) | (take_hst.replicate(9) & lit(94, width: 9)))
    _trap_type_in_48 = ((_trap_type_in_47 | (take_tlz.replicate(9) & lit(95, width: 9))) | (take_cwq.replicate(9) & lit(60, width: 9)))
    _trap_type_in_49 = ((_trap_type_in_48 | (take_sma.replicate(9) & lit(61, width: 9))) | (take_ade.replicate(9) & lit(64, width: 9)))
    _trap_type_in_50 = ((_trap_type_in_49 | (take_ipe.replicate(9) & lit(41, width: 9))) | (take_dae.replicate(9) & lit(50, width: 9)))
    _trap_type_in_51 = ((_trap_type_in_50 | (take_fei.replicate(9) & lit(33, width: 9))) | (take_fof.replicate(9) & lit(34, width: 9)))
    _trap_type_in_52 = ((_trap_type_in_51 | (take_iae.replicate(9) & lit(10, width: 9))) | (take_ipv.replicate(9) & lit(8, width: 9)))
    _trap_type_in_53 = ((_trap_type_in_52 | (take_iua.replicate(9) & lit(11, width: 9))) | (take_inp.replicate(9) & lit(12, width: 9)))
    _trap_type_in_54 = ((_trap_type_in_53 | (take_iar.replicate(9) & lit(13, width: 9))) | (take_irr.replicate(9) & lit(14, width: 9)))
    _trap_type_in_55 = ((_trap_type_in_54 | (take_mar.replicate(9) & lit(46, width: 9))) | (take_mrr.replicate(9) & lit(45, width: 9)))
    _trap_type_in_56 = ((_trap_type_in_55 | (take_pro.replicate(9) & lit(17, width: 9))) | (take_ill.replicate(9) & lit(16, width: 9)))
    _trap_type_in_57 = ((_trap_type_in_56 | (take_fpd.replicate(9) & lit(32, width: 9))) | (take_snn.replicate(9) & cat(lit(4, width: 4), wstate, lit(0, width: 2))))
    _trap_type_in_58 = ((_trap_type_in_57 | (take_sno.replicate(9) & cat(lit(5, width: 4), wstate, lit(0, width: 2)))) | (take_fnn.replicate(9) & cat(lit(6, width: 4), wstate, lit(0, width: 2))))
    _trap_type_in_59 = ((_trap_type_in_58 | (take_fno.replicate(9) & cat(lit(7, width: 4), wstate, lit(0, width: 2)))) | (take_clw.replicate(9) & lit(36, width: 9)))
    _trap_type_in_60 = ((_trap_type_in_59 | (take_ldf.replicate(9) & lit(53, width: 9))) | (take_stf.replicate(9) & lit(54, width: 9)))
    _trap_type_in_61 = ((_trap_type_in_60 | (take_dap.replicate(9) & lit(108, width: 9))) | (take_vaw.replicate(9) & lit(98, width: 9)))
    _trap_type_in_62 = ((_trap_type_in_61 | (take_iaw.replicate(9) & lit(117, width: 9))) | (take_paw.replicate(9) & lit(97, width: 9)))
    _trap_type_in_63 = ((_trap_type_in_62 | (take_maa.replicate(9) & lit(52, width: 9))) | (take_pra.replicate(9) & lit(55, width: 9)))
    _trap_type_in_64 = ((_trap_type_in_63 | (take_dia.replicate(9) & lit(20, width: 9))) | (take_ups.replicate(9) & lit(59, width: 9)))
    _trap_type_in_65 = ((_trap_type_in_64 | (take_dpv.replicate(9) & lit(21, width: 9))) | (take_dnc.replicate(9) & lit(22, width: 9)))
    _trap_type_in_66 = ((_trap_type_in_65 | (take_dnf.replicate(9) & lit(23, width: 9))) | (take_dso.replicate(9) & lit(48, width: 9)))
    _trap_type_in_67 = ((_trap_type_in_66 | (take_tof.replicate(9) & lit(35, width: 9))) | (take_tcc.replicate(9) & cat(lit(1, width: 1), tcc_number)))
    _trap_type_in_68 = ((_trap_type_in_67 | (take_itm.replicate(9) & lit(100, width: 9))) | (take_dtm.replicate(9) & lit(104, width: 9)))
    _trap_type_in_69 = ((_trap_type_in_68 | (take_him.replicate(9) & lit(9, width: 9))) | (take_hdm.replicate(9) & lit(49, width: 9)))
    _trap_type_in_70 = ((_trap_type_in_69 | (take_irt.replicate(9) & lit(62, width: 9))) | (take_drt.replicate(9) & lit(63, width: 9)))
    _trap_type_in_71 = ((_trap_type_in_70 | (take_pmu.replicate(9) & lit(79, width: 9))) | (take_div.replicate(9) & lit(40, width: 9)))
    _trap_type_in_72 = ((_trap_type_in_71 | (take_ime.replicate(9) & lit(113, width: 9))) | (take_dme.replicate(9) & lit(114, width: 9)))
    _trap_type_in_73 = ((_trap_type_in_72 | (take_ibp.replicate(9) & lit(118, width: 9))) | (take_tct.replicate(9) & lit(116, width: 9)))
    trap_type_in <= ((_trap_type_in_73 | (take_iit.replicate(9) & lit(42, width: 9))) | (take_dit.replicate(9) & lit(43, width: 9)))
    no_special_trap <= (((~next_trap_to_red) & (~next_trap_to_err)) & (~priv_overflow_tl))
    priv_overflow_tl <= (next_trap_to_hpriv & sip)
    _trap_type_for_pc_in_74 = (((take_por.replicate(9) & lit(1, width: 9)) | (take_xir.replicate(9) & lit(3, width: 9))) | ((take_sir & (~next_trap_to_err)).replicate(9) & lit(4, width: 9)))
    _trap_type_for_pc_in_75 = ((_trap_type_for_pc_in_74 | ((take_sir & next_trap_to_err).replicate(9) & lit(2, width: 9))) | (no_special_trap.replicate(9) & trap_type_in))
    _trap_type_for_pc_in_76 = ((_trap_type_for_pc_in_75 | ((take_otr & next_trap_to_red).replicate(9) & lit(5, width: 9))) | ((take_otr & next_trap_to_err).replicate(9) & lit(2, width: 9)))
    trap_type_for_pc_in <= (_trap_type_for_pc_in_76 | ((take_otr & priv_overflow_tl).replicate(9) & lit(2, width: 9)))
    _wstate_77 = (((real_trap[3].replicate(3) & fls_wstate3) | (real_trap[2].replicate(3) & fls_wstate2)) | (real_trap[1].replicate(3) & fls_wstate1))
    wstate <= (_wstate_77 | (real_trap[0].replicate(3) & fls_wstate0))
    _tcc_number_78 = ((real_trap[3].replicate(8) & fls_tcc_number_3) | (real_trap[2].replicate(8) & fls_tcc_number_2))
    tcc_number <= ((_tcc_number_78 | (real_trap[1].replicate(8) & fls_tcc_number_1)) | (real_trap[0].replicate(8) & fls_tcc_number_0))
    trl_trap_type <= trap_type_for_pc
    trl_tsa_trap_type <= trap_type
    h_wr_tl <= (asi_wr_tl & hpstate_hpriv)
    n_wr_tl <= (asi_wr_tl & (~hpstate_hpriv))
    tl_h_wr_data <= cat(asi_wr_data[2..1], (asi_wr_data[0] & (~reduce_and(asi_wr_data[2..1]))))
    tl_n_wr_data <= cat(
      lit(0, width: 1), reduce_or(asi_wr_data[2..1]),
      (asi_wr_data[0] & (~reduce_or(asi_wr_data[2..1])))
    )
    hold_tl <= (~((take_any_dec | npc_sel_tnpc) | asi_wr_tl))
    tl3_incr <= (tl3 + cat(lit(0, width: 2), (tl3 != maxtl))).resize(3)
    tl3_decr <= (tl3 - cat(lit(0, width: 2), (tl3 != lit(0, width: 3))))
    _tl3_in_79 = ((take_por_dec[3].replicate(3) & maxtl) | ((take_any_dec[3] & (~take_por_dec[3])).replicate(3) & tl3_incr))
    _tl3_in_80 = ((_tl3_in_79 | (npc_sel_tnpc[3].replicate(3) & tl3_decr)) | (h_wr_tl[3].replicate(3) & tl_h_wr_data))
    tl3_in <= ((_tl3_in_80 | (n_wr_tl[3].replicate(3) & tl_n_wr_data)) | (hold_tl[3].replicate(3) & tl3))
    tl2_incr <= (tl2 + cat(lit(0, width: 2), (tl2 != maxtl))).resize(3)
    tl2_decr <= (tl2 - cat(lit(0, width: 2), (tl2 != lit(0, width: 3))))
    _tl2_in_81 = ((take_por_dec[2].replicate(3) & maxtl) | ((take_any_dec[2] & (~take_por_dec[2])).replicate(3) & tl2_incr))
    _tl2_in_82 = ((_tl2_in_81 | (npc_sel_tnpc[2].replicate(3) & tl2_decr)) | (h_wr_tl[2].replicate(3) & tl_h_wr_data))
    tl2_in <= ((_tl2_in_82 | (n_wr_tl[2].replicate(3) & tl_n_wr_data)) | (hold_tl[2].replicate(3) & tl2))
    tl1_incr <= (tl1 + cat(lit(0, width: 2), (tl1 != maxtl))).resize(3)
    tl1_decr <= (tl1 - cat(lit(0, width: 2), (tl1 != lit(0, width: 3))))
    _tl1_in_83 = ((take_por_dec[1].replicate(3) & maxtl) | ((take_any_dec[1] & (~take_por_dec[1])).replicate(3) & tl1_incr))
    _tl1_in_84 = ((_tl1_in_83 | (npc_sel_tnpc[1].replicate(3) & tl1_decr)) | (h_wr_tl[1].replicate(3) & tl_h_wr_data))
    tl1_in <= ((_tl1_in_84 | (n_wr_tl[1].replicate(3) & tl_n_wr_data)) | (hold_tl[1].replicate(3) & tl1))
    tl0_incr <= (tl0 + cat(lit(0, width: 2), (tl0 != maxtl))).resize(3)
    tl0_decr <= (tl0 - cat(lit(0, width: 2), (tl0 != lit(0, width: 3))))
    _tl0_in_85 = ((take_por_dec[0].replicate(3) & maxtl) | ((take_any_dec[0] & (~take_por_dec[0])).replicate(3) & tl0_incr))
    _tl0_in_86 = ((_tl0_in_85 | (npc_sel_tnpc[0].replicate(3) & tl0_decr)) | (h_wr_tl[0].replicate(3) & tl_h_wr_data))
    tl0_in <= ((_tl0_in_86 | (n_wr_tl[0].replicate(3) & tl_n_wr_data)) | (hold_tl[0].replicate(3) & tl0))
    trl_tlz_exc <= (tlz & (~hpstate_hpriv))
    _trl_tl_gt_0_87 = (((thread_sel[3] & reduce_or(tl3[2..1])) & (~hpstate_hpriv[3])) | ((thread_sel[2] & reduce_or(tl2[2..1])) & (~hpstate_hpriv[2])))
    trl_tl_gt_0 <= ((_trl_tl_gt_0_87 | ((thread_sel[1] & reduce_or(tl1[2..1])) & (~hpstate_hpriv[1]))) | ((thread_sel[0] & reduce_or(tl0[2..1])) & (~hpstate_hpriv[0])))
    tl_gt_0_in <= cat(reduce_or(tl3_in), reduce_or(tl2_in), reduce_or(tl1_in), reduce_or(tl0_in))
    trl_tl_eq_0 <= (~tl_gt_0)
    tlu_tl_gt_0 <= tl_gt_0
    tlu_mmu_tl_gt_0 <= tl_gt_0
    _trap_tl_88 = (((trap_not_por[3].replicate(3) & tl3) | (trap_not_por[2].replicate(3) & tl2)) | (trap_not_por[1].replicate(3) & tl1))
    trap_tl <= ((_trap_tl_88 | (trap_not_por[0].replicate(3) & tl0)) | (take_por.replicate(3) & maxtl_minus_one))
    _trap_tl_m1_89 = (((trap_ndr[3].replicate(3) & tl3_decr) | (trap_ndr[2].replicate(3) & tl2_decr)) | (trap_ndr[1].replicate(3) & tl1_decr))
    trap_tl_m1 <= (_trap_tl_m1_89 | (trap_ndr[0].replicate(3) & tl0_decr))
    _rda_tl_m1_90 = (((asi_tsa_tid[1] & asi_tsa_tid[0]).replicate(3) & tl3_decr) | ((asi_tsa_tid[1] & (~asi_tsa_tid[0])).replicate(3) & tl2_decr))
    rda_tl_m1 <= ((_rda_tl_m1_90 | (((~asi_tsa_tid[1]) & asi_tsa_tid[0]).replicate(3) & tl1_decr)) | (((~asi_tsa_tid[1]) & (~asi_tsa_tid[0])).replicate(3) & tl0_decr))
    gl_data_in_in <= (reduce_or(asi_wr_gl).replicate(2) & wr_gl_data_in_in)
    update_gl_in_in <= asi_wr_gl
    maxglc <= ((((other_trap | hpriv_last) | take_reset_last) | reset_trap).replicate(2) | maxptl[1..0])
    take_anr_dec_last <= (take_any_dec_last & (~take_por_dec_last))
    hold_gl <= (~((take_any_dec_last | npc_sel_tnpc) | update_gl))
    saturate_restore <= ((pgl_rest_in > maxptl[1..0]) & (~tsd_htstate_hpriv))
    gl_rest_in <= ((saturate_restore.replicate(2) & maxptl[1..0]) | ((~saturate_restore).replicate(2) & pgl_rest_in))
    gl3_incr <= ((gl3 + cat(lit(0, width: 1), (gl3 < maxglc))).resize(2) & cat(lit(1, width: 1), ((~gl3[1]) | maxglc[0])))
    _gl3_in_91 = (((take_por_dec_last[3].replicate(2) & maxgl) | (take_anr_dec_last[3].replicate(2) & gl3_incr)) | (npc_sel_tnpc[3].replicate(2) & gl_rest))
    gl3_in <= ((_gl3_in_91 | (update_gl[3].replicate(2) & gl_data)) | (hold_gl[3].replicate(2) & gl3))
    gl2_incr <= ((gl2 + cat(lit(0, width: 1), (gl2 < maxglc))).resize(2) & cat(lit(1, width: 1), ((~gl2[1]) | maxglc[0])))
    _gl2_in_92 = (((take_por_dec_last[2].replicate(2) & maxgl) | (take_anr_dec_last[2].replicate(2) & gl2_incr)) | (npc_sel_tnpc[2].replicate(2) & gl_rest))
    gl2_in <= ((_gl2_in_92 | (update_gl[2].replicate(2) & gl_data)) | (hold_gl[2].replicate(2) & gl2))
    gl1_incr <= ((gl1 + cat(lit(0, width: 1), (gl1 < maxglc))).resize(2) & cat(lit(1, width: 1), ((~gl1[1]) | maxglc[0])))
    _gl1_in_93 = (((take_por_dec_last[1].replicate(2) & maxgl) | (take_anr_dec_last[1].replicate(2) & gl1_incr)) | (npc_sel_tnpc[1].replicate(2) & gl_rest))
    gl1_in <= ((_gl1_in_93 | (update_gl[1].replicate(2) & gl_data)) | (hold_gl[1].replicate(2) & gl1))
    gl0_incr <= ((gl0 + cat(lit(0, width: 1), (gl0 < maxglc))).resize(2) & cat(lit(1, width: 1), ((~gl0[1]) | maxglc[0])))
    _gl0_in_94 = (((take_por_dec_last[0].replicate(2) & maxgl) | (take_anr_dec_last[0].replicate(2) & gl0_incr)) | (npc_sel_tnpc[0].replicate(2) & gl_rest))
    gl0_in <= ((_gl0_in_94 | (update_gl[0].replicate(2) & gl_data)) | (hold_gl[0].replicate(2) & gl0))
    _trap_gl_in_95 = (((real_trap[3].replicate(2) & gl3) | (real_trap[2].replicate(2) & gl2)) | (real_trap[1].replicate(2) & gl1))
    trap_gl_in <= (_trap_gl_in_95 | (real_trap[0].replicate(2) & gl0))
    trl_gl3 <= gl3
    trl_gl2 <= gl2
    trl_gl1 <= gl1
    trl_gl0 <= gl0
    tlu_gl3 <= gl3
    tlu_gl2 <= gl2
    tlu_gl1 <= gl1
    tlu_gl0 <= gl0
    _wr_addr_in_in_96 = cat(
      (trap_ndr[3] | trap_ndr[2]), (trap_ndr[3] | trap_ndr[1]),
      (((~next_trap_to_err).replicate(3) & trap_tl) | (next_trap_to_err.replicate(3) & trap_tl_m1))
    )
    wr_addr_in_in <= (reduce_or(trap_ndr).replicate(5) & _wr_addr_in_in_96)
    wr_addr_func_in <= (((~rmw_tsa).replicate(5) & wr_addr_in_p) | (rmw_tsa.replicate(5) & rmw_addr))
    wr_addr_in <= ((wr_addr_func_in & (~mbist_run).replicate(5)) | (asi_mbist_addr & mbist_run.replicate(5)))
    trl_tsa_wr_addr <= wr_addr
    _don_ret_tl_m1_97 = (((don_ret_pre_trap[3].replicate(3) & tl3_decr) | (don_ret_pre_trap[2].replicate(3) & tl2_decr)) | (don_ret_pre_trap[1].replicate(3) & tl1_decr))
    don_ret_tl_m1 <= (_don_ret_tl_m1_97 | (don_ret_pre_trap[0].replicate(3) & tl0_decr))
    _rd_addr_in_98 = cat(
      (don_ret_pre_trap[3] | don_ret_pre_trap[2]), (don_ret_pre_trap[3] | don_ret_pre_trap[1]),
      don_ret_tl_m1
    )
    _rd_addr_in_99 = (((~asi_tsa_rd_iqr_ecc).replicate(3) & rda_tl_m1) | (asi_tsa_rd_iqr_ecc.replicate(3) & asi_tsa_rd_addr[2..0]))
    rd_addr_in <= (((~asi_preempt_done_retry).replicate(5) & _rd_addr_in_98) | (asi_preempt_done_retry.replicate(5) & cat(asi_tsa_rd_addr[4..3], _rd_addr_in_99)))
    trl_tsa_rd_addr <= rd_addr_in
    trl_rmw_tsa <= rmw_tsa
    pil3_in <= ((asi_wr_pil[3].replicate(4) & asi_wr_data[3..0]) | ((~asi_wr_pil[3]).replicate(4) & pil3))
    pil2_in <= ((asi_wr_pil[2].replicate(4) & asi_wr_data[3..0]) | ((~asi_wr_pil[2]).replicate(4) & pil2))
    pil1_in <= ((asi_wr_pil[1].replicate(4) & asi_wr_data[3..0]) | ((~asi_wr_pil[1]).replicate(4) & pil1))
    pil0_in <= ((asi_wr_pil[0].replicate(4) & asi_wr_data[3..0]) | ((~asi_wr_pil[0]).replicate(4) & pil0))
    tic_compare_in <= cat(
      ((tic_addr[2] == thread_group) & (~tic_not_valid)), tic_addr[4..3],
      (((tic_addr[2] == thread_group) & tic_match) & (~tic_not_valid)), tic_addr[1..0]
    )
    _softint3_mux_100 = ((asi_wr_softint[3].replicate(17) & asi_wr_data) | (asi_wr_set_softint[3].replicate(17) & asi_wr_data))
    softint3_mux <= ((_softint3_mux_100 | ((~asi_wr_softint[3]).replicate(17) & softint3)) | cat(lit(0, width: 1), fls_pmu_request[3], lit(0, width: 1).replicate(15)))
    softint3_mask <= ((~asi_wr_clear_softint[3]).replicate(17) | (asi_wr_clear_softint[3].replicate(17) & (~asi_wr_data)))
    softint3_in <= ((softint3_mux & softint3_mask) | tick3_compare)
    _softint2_mux_101 = ((asi_wr_softint[2].replicate(17) & asi_wr_data) | (asi_wr_set_softint[2].replicate(17) & asi_wr_data))
    softint2_mux <= ((_softint2_mux_101 | ((~asi_wr_softint[2]).replicate(17) & softint2)) | cat(lit(0, width: 1), fls_pmu_request[2], lit(0, width: 1).replicate(15)))
    softint2_mask <= ((~asi_wr_clear_softint[2]).replicate(17) | (asi_wr_clear_softint[2].replicate(17) & (~asi_wr_data)))
    softint2_in <= ((softint2_mux & softint2_mask) | tick2_compare)
    _softint1_mux_102 = ((asi_wr_softint[1].replicate(17) & asi_wr_data) | (asi_wr_set_softint[1].replicate(17) & asi_wr_data))
    softint1_mux <= ((_softint1_mux_102 | ((~asi_wr_softint[1]).replicate(17) & softint1)) | cat(lit(0, width: 1), fls_pmu_request[1], lit(0, width: 1).replicate(15)))
    softint1_mask <= ((~asi_wr_clear_softint[1]).replicate(17) | (asi_wr_clear_softint[1].replicate(17) & (~asi_wr_data)))
    softint1_in <= ((softint1_mux & softint1_mask) | tick1_compare)
    _softint0_mux_103 = ((asi_wr_softint[0].replicate(17) & asi_wr_data) | (asi_wr_set_softint[0].replicate(17) & asi_wr_data))
    softint0_mux <= ((_softint0_mux_103 | ((~asi_wr_softint[0]).replicate(17) & softint0)) | cat(lit(0, width: 1), fls_pmu_request[0], lit(0, width: 1).replicate(15)))
    softint0_mask <= ((~asi_wr_clear_softint[0]).replicate(17) | (asi_wr_clear_softint[0].replicate(17) & (~asi_wr_data)))
    softint0_in <= ((softint0_mux & softint0_mask) | tick0_compare)
    _trl_pil_mask_15_104 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])) & (~(((pil3[3] & pil3[2]) & pil3[1]) & pil3[0])))
    _trl_pil_mask_15_105 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])) & (~(((pil2[3] & pil2[2]) & pil2[1]) & pil2[0])))
    _trl_pil_mask_15_106 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])) & (~(((pil1[3] & pil1[2]) & pil1[1]) & pil1[0])))
    _trl_pil_mask_15_107 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])) & (~(((pil0[3] & pil0[2]) & pil0[1]) & pil0[0])))
    trl_pil_mask_15 <= cat(_trl_pil_mask_15_104, _trl_pil_mask_15_105, _trl_pil_mask_15_106, _trl_pil_mask_15_107)
    _pmu_trap_mask_d_108 = (((_trl_pil_mask_15_104 & fls_tid_d[1]) & fls_tid_d[0]) | ((_trl_pil_mask_15_105 & fls_tid_d[1]) & (~fls_tid_d[0])))
    pmu_trap_mask_d <= ((_pmu_trap_mask_d_108 | ((_trl_pil_mask_15_106 & (~fls_tid_d[1])) & fls_tid_d[0])) | ((_trl_pil_mask_15_107 & (~fls_tid_d[1])) & (~fls_tid_d[0])))
    tlu_pmu_trap_mask_e <= pmu_trap_mask_e
    trl_iln_exc <= cat(reduce_or(sim3), reduce_or(sim2), reduce_or(sim1), reduce_or(sim0))
    _int_level_n_109 = ((real_trap[3].replicate(4) & int_level_n_3_last) | (real_trap[2].replicate(4) & int_level_n_2_last))
    int_level_n <= ((_int_level_n_109 | (real_trap[1].replicate(4) & int_level_n_1_last)) | (real_trap[0].replicate(4) & int_level_n_0_last))
    _hstick3_compare_110 = (((tic_compare[4..3] == lit(2, width: 2)) & tic_compare[2]) & (tic_compare[1..0] == lit(3, width: 2)))
    hstick3_compare <= (_hstick3_compare_110 & (((~cel_tccd) & (~cel_tcud)) | (~tlu_ceter_de[3])))
    hintp3_in <= (((asi_wr_hintp[3] & asi_wr_data[0]) | ((~asi_wr_hintp[3]) & hintp3)) | hstick3_compare)
    _hstick2_compare_111 = (((tic_compare[4..3] == lit(2, width: 2)) & tic_compare[2]) & (tic_compare[1..0] == lit(2, width: 2)))
    hstick2_compare <= (_hstick2_compare_111 & (((~cel_tccd) & (~cel_tcud)) | (~tlu_ceter_de[2])))
    hintp2_in <= (((asi_wr_hintp[2] & asi_wr_data[0]) | ((~asi_wr_hintp[2]) & hintp2)) | hstick2_compare)
    _hstick1_compare_112 = (((tic_compare[4..3] == lit(2, width: 2)) & tic_compare[2]) & (tic_compare[1..0] == lit(1, width: 2)))
    hstick1_compare <= (_hstick1_compare_112 & (((~cel_tccd) & (~cel_tcud)) | (~tlu_ceter_de[1])))
    hintp1_in <= (((asi_wr_hintp[1] & asi_wr_data[0]) | ((~asi_wr_hintp[1]) & hintp1)) | hstick1_compare)
    _hstick0_compare_113 = (((tic_compare[4..3] == lit(2, width: 2)) & tic_compare[2]) & (tic_compare[1..0] == lit(0, width: 2)))
    hstick0_compare <= (_hstick0_compare_113 & (((~cel_tccd) & (~cel_tcud)) | (~tlu_ceter_de[0])))
    hintp0_in <= (((asi_wr_hintp[0] & asi_wr_data[0]) | ((~asi_wr_hintp[0]) & hintp0)) | hstick0_compare)
    trl_hstick_match <= ((cat(hintp3, hintp2, hintp1, hintp0) & ((~hpstate_hpriv) | pstate_ie)) & (~hst_req))
    _trl_unhalt__114 = (cat(hintp3, hintp2, hintp1, hintp0) | cat(softint3[16], softint2[16], softint1[16], softint0[16]))
    trl_unhalt_ <= (~(_trl_unhalt__114 | cat(softint3[0], softint2[0], softint1[0], softint0[0])))
    tlu_tccd <= tccd
    tlu_tcud <= tcud
    tlu_tca_index <= tic_index
    trl_tsacu_en_in <= tsacu_en_in
    tpe_exc_in <= tel_tsacu_exc
    tlu_tsa_index <= tsa_index
    rd_softint3 <= (softint3 | cat(lit(0, width: 1), p_trap[3], lit(0, width: 1).replicate(15)))
    rd_softint2 <= (softint2 | cat(lit(0, width: 1), p_trap[2], lit(0, width: 1).replicate(15)))
    rd_softint1 <= (softint1 | cat(lit(0, width: 1), p_trap[1], lit(0, width: 1).replicate(15)))
    rd_softint0 <= (softint0 | cat(lit(0, width: 1), p_trap[0], lit(0, width: 1).replicate(15)))
    _asi_data_in_115 = ((asi_rd_tl[3].replicate(17) & cat(lit(0, width: 14), tl3)) | (asi_rd_tl[2].replicate(17) & cat(lit(0, width: 14), tl2)))
    _asi_data_in_116 = ((_asi_data_in_115 | (asi_rd_tl[1].replicate(17) & cat(lit(0, width: 14), tl1))) | (asi_rd_tl[0].replicate(17) & cat(lit(0, width: 14), tl0)))
    _asi_data_in_117 = ((_asi_data_in_116 | (asi_rd_pil[3].replicate(17) & cat(lit(0, width: 13), pil3))) | (asi_rd_pil[2].replicate(17) & cat(lit(0, width: 13), pil2)))
    _asi_data_in_118 = ((_asi_data_in_117 | (asi_rd_pil[1].replicate(17) & cat(lit(0, width: 13), pil1))) | (asi_rd_pil[0].replicate(17) & cat(lit(0, width: 13), pil0)))
    _asi_data_in_119 = ((_asi_data_in_118 | (asi_rd_gl[3].replicate(17) & cat(lit(0, width: 15), gl3))) | (asi_rd_gl[2].replicate(17) & cat(lit(0, width: 15), gl2)))
    _asi_data_in_120 = ((_asi_data_in_119 | (asi_rd_gl[1].replicate(17) & cat(lit(0, width: 15), gl1))) | (asi_rd_gl[0].replicate(17) & cat(lit(0, width: 15), gl0)))
    _asi_data_in_121 = ((_asi_data_in_120 | (asi_rd_softint[3].replicate(17) & rd_softint3)) | (asi_rd_softint[2].replicate(17) & rd_softint2))
    _asi_data_in_122 = ((_asi_data_in_121 | (asi_rd_softint[1].replicate(17) & rd_softint1)) | (asi_rd_softint[0].replicate(17) & rd_softint0))
    _asi_data_in_123 = ((_asi_data_in_122 | (asi_rd_hintp[3].replicate(17) & cat(lit(0, width: 16), hintp3))) | (asi_rd_hintp[2].replicate(17) & cat(lit(0, width: 16), hintp2)))
    asi_data_in <= ((_asi_data_in_123 | (asi_rd_hintp[1].replicate(17) & cat(lit(0, width: 16), hintp1))) | (asi_rd_hintp[0].replicate(17) & cat(lit(0, width: 16), hintp0)))
    trl_asi_data <= asi_data
    enter_red_in <= cat(
      ((tl3 == maxtl_minus_one) & hpstate_hpriv[3]), ((tl2 == maxtl_minus_one) & hpstate_hpriv[2]),
      ((tl1 == maxtl_minus_one) & hpstate_hpriv[1]), ((tl0 == maxtl_minus_one) & hpstate_hpriv[0])
    )
    stb_wait <= (enter_red & (~stb_empty))
    window_block_in <= ((reduce_or(pdon_req_in) | reduce_or(pret_req_in)) | ccr_cwp_valid)
    hole_in_p <= exu_tlu_window_block
    stall_don_ret <= don_ret_last_last
    take_don_last <= (ptake_don_last & (~hole_in_p))
    take_ret_last <= (ptake_ret_last & (~hole_in_p))
    take_htd_icp_last <= (take_htd_last | take_icp_last)
    take_lsr_nns_last <= (take_lsr_last | take_nns_last)
    thread_sel <= real_trap_last
    trl_thread_sel <= thread_sel
    suppress_don_ret_taken_ <= ((~hole_in_p) | (~(ptake_don_last | ptake_ret_last)))
    _no_pstate_update_124 = (((((take_lsr_last | take_fpe_last) | take_itw_last) | take_htd_last) | take_res_last) | take_ssr_last)
    no_pstate_update <= ((((_no_pstate_update_124 | take_nns_last) | take_icp_last) | ptake_don_last) | ptake_ret_last)
    trl_pstate_thread_sel <= cat(
      (no_pstate_update | (~reduce_or(trap_taken3))),
      ((~no_pstate_update).replicate(4) & trap_taken3)
    )
    _trl_pstate_en_125 = (((reduce_or(trap_taken3) & suppress_don_ret_taken_) & (~no_pstate_update)) | asi_trl_pstate_en)
    trl_pstate_en <= (_trl_pstate_en_125 | reduce_or(npc_sel_tnpc))
    trl_pc_thread_sel <= trap_taken4
    trl_pc_pstate_am_ <= (~reduce_or((trap_taken4 & pstate_am)))
    take_ssr_pc_valid <= (take_ssr & reduce_or((trap & fls_pc_valid)))
    take_ssr_pc_invalid <= (take_ssr & reduce_or((trap & (~fls_pc_valid))))
    pc_sel_pc_in <= ((((take_htd | take_res) | take_ssr_pc_invalid) | take_nns) | take_icp)
    pc_sel_npc_in <= ((take_lsr | take_fpe) | take_ssr_pc_valid)
    _pc_sel_trap_in_126 = ((((((~take_htd) & (~take_res)) & (~take_ssr)) & (~take_nns)) & (~take_icp)) & (~take_don_last))
    _pc_sel_trap_in_127 = (((((_pc_sel_trap_in_126 & (~take_ret_last)) & (~take_reset)) & (~take_lsr)) & (~take_fpe)) & (~take_itw))
    _pc_sel_trap_in_128 = ((_pc_sel_trap_in_127 & reduce_or(((trap_ndr & (~dbz_incoming)) & (~fei_or_fof_incoming)))) & (~take_don))
    pc_sel_trap_in <= ((_pc_sel_trap_in_128 & (~take_ret)) & (~(next_trap_to_red | next_trap_to_err)))
    pc_sel_reset0_in <= ((_pc_sel_trap_in_126 & (~take_ret_last)) & take_reset)
    pc_sel_reset1_in <= (next_trap_to_red | next_trap_to_err)
    pc_done_in <= take_don_last
    pc_retry_in <= take_ret_last
    pc_tte_in <= (take_itw | take_itw_last)
    _trl_pct_trap_pc_en_129 = ((((((pc_sel_pc | pc_sel_npc) | pc_sel_trap) | pc_sel_reset0) | pc_sel_reset1) | pc_done) | pc_retry)
    trl_pct_trap_pc_en <= (_trl_pct_trap_pc_en_129 | pc_tte)
    trl_pc_sel_pc <= pc_sel_pc
    trl_pc_sel_npc <= pc_sel_npc
    trl_pc_done <= pc_done
    trl_pc_retry <= pc_retry
    trl_pc_tte <= pc_tte
    trl_pc_sel_trap <= (pc_sel_trap & reduce_or(trap_taken4))
    trl_pc_sel_reset <= (pc_sel_reset0 | (pc_sel_reset1 & reduce_or(trap_taken4)))
    wr_en_in_in <= ((((((take_reset | take_disrupt) | take_div) | take_long) | take_fgu) | take_other) & (~take_htd))
    wr_en_func_in <= (wr_en_in_p | rmw_tsa)
    wr_en_in <= ((wr_en_func_in & (~mbist_run)) | asi_mbist_tsa_wr_en)
    rd_en_in <= (((take_don_ret | asi_preempt_done_retry) & (~mbist_run)) | asi_mbist_tsa_rd_en)
    trl_tsa_wr_en <= tsa_wr_en
    trl_tsa_rd_en <= rd_en_in
    trl_save_tsa <= reduce_or(check_tsa_ecc_in)
    trl_tsd_tsa_en <= tsa_rd_en
    trl_tsd_tsa_wd_en <= (tsa_rd_en_last | wr_en_in)
    don_ret_last <= (take_don_last | take_ret_last)
    enable_tel_in <= (reduce_or((trap & tlu_ceter_pscce)) | lsu_tlu_pmen)
    trl_tel_en <= ((enable_tel | check_tel_in) | check_tel)
    take_notrap_not_suppressed <= (take_notrap & (~reduce_or((notrap_pre_trap & (dbz_incoming | fei_or_fof_incoming)))))
    m107773_suppress_notrap_ <= (~(take_notrap & reduce_or((notrap_pre_trap & (fls_ipe_request | fls_pra_request)))))
    _trap_pc_valid_in_in_130 = ((((((take_reset | take_disrupt) | take_div) | take_long) | take_fgu) | take_other) | take_notrap_not_suppressed)
    trap_pc_valid_in_in <= (_trap_pc_valid_in_in_130 & m107773_suppress_notrap_)
    trap_pc_valid_in <= (((ccr_cwp_valid | ptrap_pc_valid_in) & (~kill_fpe)) & (~kill_lsr_nns))
    kill_fpe <= (take_fpe_last & reduce_or(((fls_fei_request | fls_fof_request) & trap_taken4)))
    _kill_lsr_nns_131 = (((((fls_eer_request | fls_ftt_request) | fls_ipe_request) | fls_fof_request) | fls_dbz_request) | fls_dae_request)
    kill_lsr_nns <= (take_lsr_nns_last & reduce_or((((_kill_lsr_nns_131 | fls_ime_request) | fls_dme_request) & trap_taken4)))
    m107773_suppress_pcvi <= (take_lsr_nns_last & reduce_or((trap_taken4 & (fls_ipe_request | fls_pra_request))))
    real_trap_pc_valid_in <= (trap_pc_valid_in & (~m107773_suppress_pcvi))
    npc_is_nonseq <= reduce_or((trap_ndr & pct_npc_is_nonseq))
    htd_res_icp_when_npc_nonseq <= (((take_htd | take_res) | take_icp) & npc_is_nonseq)
    retry_in_in <= ((((nns_exc | take_nns) | take_ssr) | take_ssr_por) | htd_res_icp_when_npc_nonseq)
    retry_in <= ((pretry_in & (~reduce_or(tel_tsacu_exc))) | (trap_pc_valid_in & (tcu_ss_mode | tcu_do_mode)))
    trl_ssc_exc <= (trap_taken4 & (take_ssr_last | take_ssr_por_last).replicate(4))
    tlu_trap_pc_valid <= trap_pc_valid
    trap_tid_in <= ((don_ret_last_last_last.replicate(2) & ccr_cwp_asi_tid) | ((~don_ret_last_last_last).replicate(2) & wr_addr_in[4..3]))
    tlu_trap_tid <= trap_tid
    tlu_itlb_reload <= take_itw_last_last
    tlu_ifu_invalidate <= take_icp_last_last
    reset_trap_in <= ((((next_trap_to_red | next_trap_to_err) | take_por) | take_xir) | take_sir)
    in_red <= reduce_or((tsd_hpstate_red & real_trap))
    next_trap_to_red <= (((((trap_tl == maxtl_minus_one) & reduce_or(real_trap)) | in_red) & (~take_por)) & (~next_trap_to_err))
    next_trap_to_err <= (((trap_tl == maxtl) & reduce_or(real_trap)) & (~take_por))
    _next_trap_to_hpriv_132 = ((((trap_tl.uge(maxptl) & (trap_tl < maxtl_minus_one)) & (~take_por)) & (~take_xir)) & (~take_sir))
    next_trap_to_hpriv <= ((_next_trap_to_hpriv_132 & (~hpriv)) & (~in_red))
    hpriv <= reduce_or((real_trap & hpstate_hpriv))
    hpriv_last <= reduce_or((real_trap_last & hpstate_hpriv))
    next_trap_in_hpriv <= hpriv
    _sip_133 = (((((((take_fpd | take_fgu) | take_tof) | take_clw) | take_div) | take_snn) | take_sno) | take_fnn)
    _sip_134 = (((((((_sip_133 | take_fno) | take_pro) | take_iln) | take_pmu) | take_mqr) | take_dqr) | take_rqr)
    sip <= ((_sip_134 | take_tcc_nh) | take_tct)
    stay_in_priv_in <= ((((sip & (~next_trap_to_red)) & (~next_trap_to_err)) & (~next_trap_to_hpriv)) & (~next_trap_in_hpriv))
    take_tcc_nh <= (take_tcc & (~tcc_number[7]))
    take_tcc_h <= (take_tcc & tcc_number[7])
    _pre_oti_135 = (((((((take_itm | take_ipv) | take_inp) | take_iua) | take_iar) | take_irr) | take_mar) | take_mrr)
    _pre_oti_136 = (((((((_pre_oti_135 | take_ade) | take_ivt) | take_hst) | take_sma) | take_cwq) | take_iae) | take_ipe)
    _pre_oti_137 = (((((((_pre_oti_136 | take_ill) | take_ldf) | take_stf) | take_dap) | take_maa) | take_pra) | take_dia)
    _pre_oti_138 = (((((((_pre_oti_137 | take_ups) | take_dpv) | take_dnc) | take_dnf) | take_dso) | take_paw) | take_dae)
    _pre_oti_139 = (((((((_pre_oti_138 | take_dtm) | take_irt) | take_drt) | take_tlz) | take_him) | take_hdm) | take_tcc_h)
    _pre_oti_140 = (((((((_pre_oti_139 | take_ftt) | take_eer) | take_ime) | take_dme) | take_iit) | take_dit) | take_ibp)
    pre_oti <= ((_pre_oti_140 | take_vaw) | take_iaw)
    _oti_141 = (((pre_oti & (~next_trap_to_red)) & (~next_trap_to_err)) | ((next_trap_to_hpriv & (~next_trap_to_red)) & (~next_trap_to_err)))
    oti <= (_oti_141 | (((sip & next_trap_in_hpriv) & (~next_trap_to_red)) & (~next_trap_to_err)))
    other_trap_in <= oti
    trl_reset_trap <= reset_trap
    trl_stay_in_priv <= stay_in_priv
    trl_other_trap <= other_trap
    ccr_cwp_valid <= (don_ret_last_last_last & ((~reduce_or(tel_tsacu_exc)) | (~check_tel)))
    ccr_cwp_valid_per_thread <= (don_ret_last_last_last.replicate(4) & ((~tel_tsacu_exc) | (~check_tel).replicate(4)))
    tlu_ccr_cwp_valid <= ccr_cwp_valid
    tlu_asi_valid <= ccr_cwp_valid
    ccr_cwp_asi_tid_in_in <= cat((trap_taken[3] | trap_taken[2]), (trap_taken[3] | trap_taken[1]))
    tlu_ccr_cwp_tid <= ccr_cwp_asi_tid
    tlu_asi_tid <= ccr_cwp_asi_tid
    _trl_asireg_sel_142 = cat(
      (ccr_cwp_asi_tid[1] & ccr_cwp_asi_tid[0]), (ccr_cwp_asi_tid[1] & (~ccr_cwp_asi_tid[0])),
      ((~ccr_cwp_asi_tid[1]) & ccr_cwp_asi_tid[0]), ((~ccr_cwp_asi_tid[1]) & (~ccr_cwp_asi_tid[0]))
    )
    trl_asireg_sel <= cat((~ccr_cwp_valid), (ccr_cwp_valid_per_thread & _trl_asireg_sel_142))
    trl_asireg_en <= (reduce_or(asi_wr_asireg) | ccr_cwp_valid)
    tlu_release_tte <= (take_itw_last.replicate(4) & trap_taken4)
    clear_ctl_reg_in <= (reset_trap.replicate(4) & trap_taken4)
    tlu_lsu_clear_ctl_reg_ <= (~clear_ctl_reg)
    pnpc_nonseq_in <= (((tsa_tnpc_nonseq & take_ret_last) & suppress_don_ret_taken_).replicate(4) & trap_taken)
    npc_nonseq_in <= (pnpc_nonseq_in | (htd_res_icp_when_npc_nonseq_last.replicate(4) & trap_taken))
    nns_exc_in <= reduce_or(pnpc_nonseq_in)
    trl_nns_exc <= npc_nonseq
    trap_tid_in_dec <= cat(
      (trap_tid_in[1] & trap_tid_in[0]), (trap_tid_in[1] & (~trap_tid_in[0])),
      ((~trap_tid_in[1]) & trap_tid_in[0]), ((~trap_tid_in[1]) & (~trap_tid_in[0]))
    )
    _pc_sel_trap_pc_in_143 = ((((trap_pc_valid_in & (~take_lsr_last)) & (~take_htd_last)) & (~take_fpe_last)) & (~take_nns_last))
    pc_sel_trap_pc_in <= ((_pc_sel_trap_pc_in_143 & (~take_icp_last)).replicate(4) & trap_tid_in_dec)
    trl_pc_sel_trap_pc <= pc_sel_trap_pc
    _npc_sel_trap_npc_in_144 = ((((trap_pc_valid_in & (~don_ret_last_last_last)) & (~take_lsr_last)) & (~take_htd_last)) & (~take_fpe_last))
    _npc_sel_trap_npc_in_145 = ((((_npc_sel_trap_npc_in_144 & (~take_res_last)) & (~take_ssr_last)) & (~take_nns_last)) & (~take_icp_last))
    npc_sel_trap_npc_in <= (_npc_sel_trap_npc_in_145.replicate(4) & trap_tid_in_dec)
    trl_npc_sel_trap_npc <= npc_sel_trap_npc
    check_tsa_ecc_in_in <= ((don_ret_last & suppress_don_ret_taken_).replicate(4) & trap_taken)
    tsacu_en_in_in <= ((check_tsa_ecc_in_in & tlu_ceter_pscce) & enable_tel.replicate(4))
    trl_pct_tnpc_en <= reduce_or(check_tsa_ecc_in)
    trl_fls_npc_en <= (check_tsa_ecc | npc_sel_trap_npc)
    npc_sel_tnpc <= (check_tsa_ecc & ((~reduce_or(tel_tsacu_exc)) | (~check_tel)).replicate(4))
    trl_don_ret_pstate_sel <= npc_sel_tnpc
    trl_npc_sel_tnpc <= npc_sel_tnpc
    trap_tid_dec <= cat(
      (trap_tid[1] & trap_tid[0]), (trap_tid[1] & (~trap_tid[0])), ((~trap_tid[1]) & trap_tid[0]),
      ((~trap_tid[1]) & (~trap_tid[0]))
    )
    htd_icp_complete <= ((trap_pc_valid & take_htd_icp_last_last).replicate(4) & trap_tid_dec)
    trl_invalidate_pc <= (pc_sel_trap_pc | htd_icp_complete)
    trl_invalidate_npc <= (((npc_sel_tnpc & (~take_don_last_last_last.replicate(4))) | npc_sel_trap_npc) | htd_icp_complete)
    trl_shscanid <= shscanid[1..0]
    trl_shscanid_2 <= shscanid[2]
    _shadow_tl_146 = ((tl0 & ((~shscanid[1]) & (~shscanid[0])).replicate(3)) | (tl1 & ((~shscanid[1]) & shscanid[0]).replicate(3)))
    shadow_tl <= ((_shadow_tl_146 | (tl2 & (shscanid[1] & (~shscanid[0])).replicate(3))) | (tl3 & (shscanid[1] & shscanid[0]).replicate(3)))
    trl_shadow_tl <= shadow_tl
    _capture_ss_in_147 = (((real_trap_last[0] & (~shscanid[1])) & (~shscanid[0])) | ((real_trap_last[1] & (~shscanid[1])) & shscanid[0]))
    capture_ss_in <= ((_capture_ss_in_147 | ((real_trap_last[2] & shscanid[1]) & (~shscanid[0]))) | ((real_trap_last[3] & shscanid[1]) & shscanid[0]))
    trl_capture_ss <= capture_ss
    tl_for_tt_in <= ((tl_for_tt & (~capture_ss).replicate(3)) | (shadow_tl & capture_ss.replicate(3)))
    trl_tl_for_tt <= tl_for_tt
    flush_ifu_last_lat_scanin <= scan_in
    l1en_per_thread_int_lat_scanin <= flush_ifu_last_lat_scanout
    l1en_don_ret_lat_scanin <= l1en_per_thread_int_lat_scanout
    tid_dec_w_lat_scanin <= l1en_don_ret_lat_scanout
    cwq_busy_lat_scanin <= tid_dec_w_lat_scanout
    quiesced_last_lat_scanin <= cwq_busy_lat_scanout
    idl_req_lat_scanin <= quiesced_last_lat_scanout
    i_quiesce_lat_scanin <= idl_req_lat_scanout
    p_quiesce_lat_scanin <= i_quiesce_lat_scanout
    ma_busy_lat_scanin <= p_quiesce_lat_scanout
    core_running_status_lat_scanin <= ma_busy_lat_scanout
    ever_been_running_lat_scanin <= core_running_status_lat_scanout
    por_req_lat_scanin <= ever_been_running_lat_scanout
    xir_req_lat_scanin <= por_req_lat_scanout
    eer_req_lat_scanin <= xir_req_lat_scanout
    icp_req_lat_scanin <= eer_req_lat_scanout
    ftt_req_lat_scanin <= icp_req_lat_scanout
    ivt_req_lat_scanin <= ftt_req_lat_scanout
    mqr_req_lat_scanin <= ivt_req_lat_scanout
    dqr_req_lat_scanin <= mqr_req_lat_scanout
    rqr_req_lat_scanin <= dqr_req_lat_scanout
    res_req_lat_scanin <= rqr_req_lat_scanout
    ssr_req_lat_scanin <= res_req_lat_scanout
    ssc_req_lat_scanin <= ssr_req_lat_scanout
    nns_req_lat_scanin <= ssc_req_lat_scanout
    sir_req_lat_scanin <= nns_req_lat_scanout
    itm_req_lat_scanin <= sir_req_lat_scanout
    i_tte_outofrange_lat_scanin <= itm_req_lat_scanout
    iit_req_lat_scanin <= i_tte_outofrange_lat_scanout
    iln_req_lat_scanin <= iit_req_lat_scanout
    hst_req_lat_scanin <= iln_req_lat_scanout
    tlz_req_lat_scanin <= hst_req_lat_scanout
    sma_req_lat_scanin <= tlz_req_lat_scanout
    cwq_req_lat_scanin <= sma_req_lat_scanout
    ade_req_lat_scanin <= cwq_req_lat_scanout
    iae_req_lat_scanin <= ade_req_lat_scanout
    ipe_req_lat_scanin <= iae_req_lat_scanout
    ipv_req_lat_scanin <= ipe_req_lat_scanout
    i_unauth_access_lat_scanin <= ipv_req_lat_scanout
    iua_req_lat_scanin <= i_unauth_access_lat_scanout
    inp_req_lat_scanin <= iua_req_lat_scanout
    iar_req_lat_scanin <= inp_req_lat_scanout
    irr_req_lat_scanin <= iar_req_lat_scanout
    mar_req_lat_scanin <= irr_req_lat_scanout
    mrr_req_lat_scanin <= mar_req_lat_scanout
    pro_req_lat_scanin <= mrr_req_lat_scanout
    ill_req_lat_scanin <= pro_req_lat_scanout
    don_req_lat_scanin <= ill_req_lat_scanout
    ret_req_lat_scanin <= don_req_lat_scanout
    fpd_req_lat_scanin <= ret_req_lat_scanout
    snn_req_lat_scanin <= fpd_req_lat_scanout
    sno_req_lat_scanin <= snn_req_lat_scanout
    fnn_req_lat_scanin <= sno_req_lat_scanout
    fno_req_lat_scanin <= fnn_req_lat_scanout
    clw_req_lat_scanin <= fno_req_lat_scanout
    dtm_req_lat_scanin <= clw_req_lat_scanout
    ldf_req_lat_scanin <= dtm_req_lat_scanout
    stf_req_lat_scanin <= ldf_req_lat_scanout
    dap_req_lat_scanin <= stf_req_lat_scanout
    vaw_req_lat_scanin <= dap_req_lat_scanout
    iaw_req_lat_scanin <= vaw_req_lat_scanout
    paw_req_lat_scanin <= iaw_req_lat_scanout
    maa_req_lat_scanin <= paw_req_lat_scanout
    fpe_req_lat_scanin <= maa_req_lat_scanout
    fei_req_lat_scanin <= fpe_req_lat_scanout
    fof_req_lat_scanin <= fei_req_lat_scanout
    pra_req_lat_scanin <= fof_req_lat_scanout
    dia_req_lat_scanin <= pra_req_lat_scanout
    ups_req_lat_scanin <= dia_req_lat_scanout
    dpv_req_lat_scanin <= ups_req_lat_scanout
    dnc_req_lat_scanin <= dpv_req_lat_scanout
    dnf_req_lat_scanin <= dnc_req_lat_scanout
    dso_req_lat_scanin <= dnf_req_lat_scanout
    tof_req_lat_scanin <= dso_req_lat_scanout
    dbz_req_lat_scanin <= tof_req_lat_scanout
    tcc_req_lat_scanin <= dbz_req_lat_scanout
    dae_req_lat_scanin <= tcc_req_lat_scanout
    lsr_req_lat_scanin <= dae_req_lat_scanout
    irt_req_lat_scanin <= lsr_req_lat_scanout
    drt_req_lat_scanin <= irt_req_lat_scanout
    d_tte_outofrange_lat_scanin <= drt_req_lat_scanout
    dit_req_lat_scanin <= d_tte_outofrange_lat_scanout
    pmu_req_lat_scanin <= dit_req_lat_scanout
    ime_req_lat_scanin <= pmu_req_lat_scanout
    dme_req_lat_scanin <= ime_req_lat_scanout
    write_itlb_lat_scanin <= dme_req_lat_scanout
    itw_req_lat_scanin <= write_itlb_lat_scanout
    reload_done_lat_scanin <= itw_req_lat_scanout
    htd_req_lat_scanin <= reload_done_lat_scanout
    i_tsb_miss_lat_scanin <= htd_req_lat_scanout
    him_req_lat_scanin <= i_tsb_miss_lat_scanout
    d_tsb_miss_lat_scanin <= him_req_lat_scanout
    hdm_req_lat_scanin <= d_tsb_miss_lat_scanout
    ibp_req_lat_scanin <= hdm_req_lat_scanout
    tct_req_lat_scanin <= ibp_req_lat_scanout
    reset_pre_trap_lat_scanin <= tct_req_lat_scanout
    disrupt_pre_trap_lat_scanin <= reset_pre_trap_lat_scanout
    divide_pre_trap_lat_scanin <= disrupt_pre_trap_lat_scanout
    long_pre_trap_lat_scanin <= divide_pre_trap_lat_scanout
    fgu_pre_trap_lat_scanin <= long_pre_trap_lat_scanout
    don_ret_pre_trap_lat_scanin <= fgu_pre_trap_lat_scanout
    notrap_pre_trap_lat_scanin <= don_ret_pre_trap_lat_scanout
    itw_pre_trap_lat_scanin <= notrap_pre_trap_lat_scanout
    other_pre_trap_lat_scanin <= itw_pre_trap_lat_scanout
    pre_allow_trap_lat_scanin <= other_pre_trap_lat_scanout
    pre_allow_don_ret_lat_scanin <= pre_allow_trap_lat_scanout
    take_reset_lat_scanin <= pre_allow_don_ret_lat_scanout
    take_disrupt_lat_scanin <= take_reset_lat_scanout
    take_div_lat_scanin <= take_disrupt_lat_scanout
    take_long_lat_scanin <= take_div_lat_scanout
    take_fgu_lat_scanin <= take_long_lat_scanout
    take_other_lat_scanin <= take_fgu_lat_scanout
    take_don_ret_lat_scanin <= take_other_lat_scanout
    take_notrap_lat_scanin <= take_don_ret_lat_scanout
    take_itw_lat_scanin <= take_notrap_lat_scanout
    take_otr_lat_scanin <= take_itw_lat_scanout
    take_pmu_lat_scanin <= take_otr_lat_scanout
    take_ivt_lat_scanin <= take_pmu_lat_scanout
    trap_taken_lat_scanin <= take_ivt_lat_scanout
    trap_taken0_lat_scanin <= trap_taken_lat_scanout
    trap_taken1_lat_scanin <= trap_taken0_lat_scanout
    trap_taken2_lat_scanin <= trap_taken1_lat_scanout
    trap_taken3_lat_scanin <= trap_taken2_lat_scanout
    trap_taken4_lat_scanin <= trap_taken3_lat_scanout
    trap_taken5_lat_scanin <= trap_taken4_lat_scanout
    trap_itw_taken_lat_scanin <= trap_taken5_lat_scanout
    take_reset_last_lat_scanin <= trap_itw_taken_lat_scanout
    trap_type_lat_scanin <= take_reset_last_lat_scanout
    trap_type_for_pc_lat_scanin <= trap_type_lat_scanout
    hpstate_hpriv_lat_scanin <= trap_type_for_pc_lat_scanout
    tl_lat_scanin <= hpstate_hpriv_lat_scanout
    tlz_lat_scanin <= tl_lat_scanout
    tl_gt_0_last_lat_scanin <= tlz_lat_scanout
    wr_gl_lat_scanin <= tl_gt_0_last_lat_scanout
    gl_rest_lat_scanin <= wr_gl_lat_scanout
    mbist_run_lat_scanin <= gl_rest_lat_scanout
    tsa_wr_addr_lat_scanin <= mbist_run_lat_scanout
    tsa_rd_addr_lat_scanin <= tsa_wr_addr_lat_scanout
    rmw_addr_lat_scanin <= tsa_rd_addr_lat_scanout
    rmw_tsa_lat_scanin <= rmw_addr_lat_scanout
    tic_compare_lat_scanin <= rmw_tsa_lat_scanout
    pstate_ie_lat_scanin <= tic_compare_lat_scanout
    pmu_trap_mask_lat_scanin <= pstate_ie_lat_scanout
    int_level_n_lat_scanin <= pmu_trap_mask_lat_scanout
    tccd_exc_lat_scanin <= int_level_n_lat_scanout
    tcud_exc_lat_scanin <= tccd_exc_lat_scanout
    tic_index_lat_scanin <= tcud_exc_lat_scanout
    tpe_exc_lat_scanin <= tic_index_lat_scanout
    tsa_index_lat_scanin <= tpe_exc_lat_scanout
    p_trap_lat_scanin <= tsa_index_lat_scanout
    asi_data_lat_scanin <= p_trap_lat_scanout
    enter_red_lat_scanin <= asi_data_lat_scanout
    stb_empty_lat_scanin <= enter_red_lat_scanout
    window_block_lat_scanin <= stb_empty_lat_scanout
    take_lat_scanin <= window_block_lat_scanout
    take_last_lat_scanin <= take_lat_scanout
    thread_sel_lat_scanin <= take_last_lat_scanout
    pstate_am_lat_scanin <= thread_sel_lat_scanout
    pc_npc_sel_lat_scanin <= pstate_am_lat_scanout
    stack_lat_scanin <= pc_npc_sel_lat_scanout
    check_tel_lat_scanin <= stack_lat_scanout
    htd_res_icp_when_npc_nonseq_last_lat_scanin <= check_tel_lat_scanout
    pc_valid_lat_scanin <= htd_res_icp_when_npc_nonseq_last_lat_scanout
    trap_tid_lat_scanin <= pc_valid_lat_scanout
    take_itw_last_lat_scanin <= trap_tid_lat_scanout
    icache_perr_lat_scanin <= take_itw_last_lat_scanout
    pstate_sel_lat_scanin <= icache_perr_lat_scanout
    ccr_cwp_asi_tid_lat_scanin <= pstate_sel_lat_scanout
    clear_ctl_reg_lat_scanin <= ccr_cwp_asi_tid_lat_scanout
    npc_nonseq_lat_scanin <= clear_ctl_reg_lat_scanout
    pc_sel_trap_pc_lat_scanin <= npc_nonseq_lat_scanout
    npc_sel_trap_npc_lat_scanin <= pc_sel_trap_pc_lat_scanout
    check_tsa_ecc_lat_scanin <= npc_sel_trap_npc_lat_scanout
    shscanid_lat_scanin <= check_tsa_ecc_lat_scanout
    capture_ss_lat_scanin <= shscanid_lat_scanout
    tl_for_tt_lat_scanin <= capture_ss_lat_scanout
    spares_scanin <= tl_for_tt_lat_scanout
    scan_out <= spares_scanout
    gl_lat_wmr_scanin <= wmr_scan_in
    pil3_lat_wmr_scanin <= gl_lat_wmr_scanout
    pil2_lat_wmr_scanin <= pil3_lat_wmr_scanout
    pil1_lat_wmr_scanin <= pil2_lat_wmr_scanout
    pil0_lat_wmr_scanin <= pil1_lat_wmr_scanout
    softint3_lat_wmr_scanin <= pil0_lat_wmr_scanout
    softint2_lat_wmr_scanin <= softint3_lat_wmr_scanout
    softint1_lat_wmr_scanin <= softint2_lat_wmr_scanout
    softint0_lat_wmr_scanin <= softint1_lat_wmr_scanout
    hintp_lat_wmr_scanin <= softint0_lat_wmr_scanout
    wmr_scan_out <= hintp_lat_wmr_scanout
    clkgen_l1en <= lit(1, width: 1)
    flush_ifu_last <= flush_ifu_last_lat_dout
    l1en_per_thread_int <= l1en_per_thread_int_lat_dout
    l1en_don_ret <= l1en_don_ret_lat_dout
    t3_clken_l1en <= l1en_per_thread[3]
    t2_clken_l1en <= l1en_per_thread[2]
    t1_clken_l1en <= l1en_per_thread[1]
    t0_clken_l1en <= l1en_per_thread[0]
    tid_dec_w <= tid_dec_w_lat_dout
    quiesced_lat_din <= cat(quiesced_in, quiesced)
    quiesced_last <= quiesced_lat_dout[3..0]
    quiesced <= quiesced_lat_dout[7..4]
    idl_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    idl_req <= idl_req_lat_dout
    i_quiesce <= i_quiesce_lat_dout
    p_quiesce <= p_quiesce_lat_dout
    ma_busy_lat_din <= cat(spu_pmu_ma_busy, spu_tlu_ma_int_req)
    ma_tid <= ma_busy_lat_dout[2..0]
    ma_busy <= ma_busy_lat_dout[3]
    core_running_status_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    core_running_status <= core_running_status_lat_dout
    ever_been_running <= ever_been_running_lat_dout
    por_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    por_req <= por_req_lat_dout
    xir_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    xir_req <= xir_req_lat_dout
    eer_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    eer_req <= eer_req_lat_dout
    icp_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    icp_req <= icp_req_lat_dout
    ftt_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    ftt_req <= ftt_req_lat_dout
    ivt_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    ivt_req <= ivt_req_lat_dout
    mqr_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    mqr_req <= mqr_req_lat_dout
    dqr_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    dqr_req <= dqr_req_lat_dout
    rqr_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    rqr_req <= rqr_req_lat_dout
    res_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    res_req <= res_req_lat_dout
    ssr_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    ssr_req <= ssr_req_lat_dout
    ssc_req <= ssc_req_lat_dout
    nns_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    nns_req <= nns_req_lat_dout
    sir_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    sir_req <= sir_req_lat_dout
    itm_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    itm_req <= itm_req_lat_dout
    i_tte_outofrange <= i_tte_outofrange_lat_dout
    iit_req <= iit_req_lat_dout
    iln_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    iln_req <= iln_req_lat_dout
    hst_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    hst_req <= hst_req_lat_dout
    tlz_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    tlz_req <= tlz_req_lat_dout
    sma_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    sma_req <= sma_req_lat_dout
    cwq_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    cwq_req <= cwq_req_lat_dout
    ade_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    ade_req <= ade_req_lat_dout
    iae_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    iae_req <= iae_req_lat_dout
    ipe_req <= ipe_req_lat_dout
    ipv_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    ipv_req <= ipv_req_lat_dout
    i_unauth_access <= i_unauth_access_lat_dout
    iua_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    iua_req <= iua_req_lat_dout
    inp_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    inp_req <= inp_req_lat_dout
    iar_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    iar_req <= iar_req_lat_dout
    irr_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    irr_req <= irr_req_lat_dout
    mar_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    mar_req <= mar_req_lat_dout
    mrr_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    mrr_req <= mrr_req_lat_dout
    pro_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    pro_req <= pro_req_lat_dout
    ill_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    ill_req <= ill_req_lat_dout
    don_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    don_req <= don_req_lat_dout
    ret_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    ret_req <= ret_req_lat_dout
    fpd_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    fpd_req <= fpd_req_lat_dout
    snn_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    snn_req <= snn_req_lat_dout
    sno_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    sno_req <= sno_req_lat_dout
    fnn_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    fnn_req <= fnn_req_lat_dout
    fno_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    fno_req <= fno_req_lat_dout
    clw_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    clw_req <= clw_req_lat_dout
    dtm_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    dtm_req <= dtm_req_lat_dout
    ldf_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    ldf_req <= ldf_req_lat_dout
    stf_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    stf_req <= stf_req_lat_dout
    dap_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    dap_req <= dap_req_lat_dout
    vaw_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    vaw_req <= vaw_req_lat_dout
    iaw_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    iaw_req <= iaw_req_lat_dout
    paw_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    paw_req <= paw_req_lat_dout
    maa_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    maa_req <= maa_req_lat_dout
    fpe_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    fpe_req <= fpe_req_lat_dout
    fei_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    fei_req <= fei_req_lat_dout
    fof_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    fof_req <= fof_req_lat_dout
    pra_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    pra_req <= pra_req_lat_dout
    dia_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    dia_req <= dia_req_lat_dout
    ups_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    ups_req <= ups_req_lat_dout
    dpv_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    dpv_req <= dpv_req_lat_dout
    dnc_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    dnc_req <= dnc_req_lat_dout
    dnf_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    dnf_req <= dnf_req_lat_dout
    dso_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    dso_req <= dso_req_lat_dout
    tof_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    tof_req <= tof_req_lat_dout
    dbz_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    dbz_req <= dbz_req_lat_dout
    tcc_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    tcc_req <= tcc_req_lat_dout
    dae_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    dae_req <= dae_req_lat_dout
    lsr_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    lsr_req <= lsr_req_lat_dout
    irt_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    irt_req <= irt_req_lat_dout
    drt_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    drt_req <= drt_req_lat_dout
    d_tte_outofrange <= d_tte_outofrange_lat_dout
    dit_req <= dit_req_lat_dout
    pmu_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    pmu_req <= pmu_req_lat_dout
    ime_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    ime_req <= ime_req_lat_dout
    dme_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    dme_req <= dme_req_lat_dout
    write_itlb <= write_itlb_lat_dout
    itw_req <= itw_req_lat_dout
    reload_done <= reload_done_lat_dout
    htd_req <= htd_req_lat_dout
    i_tsb_miss <= i_tsb_miss_lat_dout
    him_req <= him_req_lat_dout
    d_tsb_miss <= d_tsb_miss_lat_dout
    hdm_req <= hdm_req_lat_dout
    ibp_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    ibp_req <= ibp_req_lat_dout
    tct_req_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    tct_req <= tct_req_lat_dout
    reset_pre_trap_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    reset_pre_trap <= reset_pre_trap_lat_dout
    disrupt_pre_trap_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    disrupt_pre_trap <= disrupt_pre_trap_lat_dout
    divide_pre_trap_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    divide_pre_trap <= divide_pre_trap_lat_dout
    long_pre_trap_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    long_pre_trap <= long_pre_trap_lat_dout
    fgu_pre_trap_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    fgu_pre_trap <= fgu_pre_trap_lat_dout
    don_ret_pre_trap_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    don_ret_pre_trap <= don_ret_pre_trap_lat_dout
    notrap_pre_trap_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    notrap_pre_trap <= notrap_pre_trap_lat_dout
    itw_pre_trap_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    itw_pre_trap <= itw_pre_trap_lat_dout
    other_pre_trap_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    other_pre_trap <= other_pre_trap_lat_dout
    take_ivt_lat_din <= cat(take_sma, take_cwq, take_xir, take_ftt)
    take_ftt_last <= take_ivt_lat_dout[0]
    take_xir_last <= take_ivt_lat_dout[1]
    take_cwq_last <= take_ivt_lat_dout[2]
    take_sma_last <= take_ivt_lat_dout[3]
    trap_taken_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    trap_taken <= trap_taken_lat_dout
    trap_taken0_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    trap_taken0 <= trap_taken0_lat_dout
    trap_taken1_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    trap_taken1 <= trap_taken1_lat_dout
    trap_taken2_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    trap_taken2 <= trap_taken2_lat_dout
    trap_taken3_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    trap_taken3 <= trap_taken3_lat_dout
    trap_taken4_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    trap_taken4 <= trap_taken4_lat_dout
    trap_taken5_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    trap_taken5 <= trap_taken5_lat_dout
    trap_itw_taken_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    trap_itw_taken <= trap_itw_taken_lat_dout
    trap_type <= trap_type_lat_dout
    trap_type_for_pc <= trap_type_for_pc_lat_dout
    hpstate_hpriv <= hpstate_hpriv_lat_dout
    tl_lat_din <= cat(tl3_in, tl2_in, tl1_in, tl0_in)
    tl0 <= tl_lat_dout[2..0]
    tl1 <= tl_lat_dout[5..3]
    tl2 <= tl_lat_dout[8..6]
    tl3 <= tl_lat_dout[11..9]
    tlz <= tlz_lat_dout
    tl_gt_0 <= tl_gt_0_last_lat_dout
    wr_gl_lat_din <= cat(update_gl_in_in, update_gl_in, gl_data_in_in, gl_data_in)
    gl_data <= wr_gl_lat_dout[1..0]
    gl_data_in <= wr_gl_lat_dout[3..2]
    update_gl <= wr_gl_lat_dout[7..4]
    update_gl_in <= wr_gl_lat_dout[11..8]
    gl_rest_lat_din <= cat(tsa_gl, gl_rest_in)
    gl_rest <= gl_rest_lat_dout[1..0]
    pgl_rest_in <= gl_rest_lat_dout[3..2]
    gl_lat_din <= cat(trap_gl_in, gl3_in, gl2_in, gl1_in, gl0_in)
    gl0 <= gl_lat_dout[1..0]
    gl1 <= gl_lat_dout[3..2]
    gl2 <= gl_lat_dout[5..4]
    gl3 <= gl_lat_dout[7..6]
    trl_tsa_gl <= gl_lat_dout[9..8]
    tsa_wr_addr_lat_din <= cat(wr_addr_in_in, wr_addr_in)
    wr_addr <= tsa_wr_addr_lat_dout[4..0]
    wr_addr_in_p <= tsa_wr_addr_lat_dout[9..5]
    rd_addr <= tsa_rd_addr_lat_dout
    rmw_addr <= rmw_addr_lat_dout
    rmw_tsa_lat_din <= cat(asi_rmw_tsa, rmw_next)
    rmw_tsa <= rmw_tsa_lat_dout[0]
    rmw_next <= rmw_tsa_lat_dout[1]
    pil3 <= pil3_lat_dout
    pil2 <= pil2_lat_dout
    pil1 <= pil1_lat_dout
    pil0 <= pil0_lat_dout
    tic_compare <= tic_compare_lat_dout
    softint3 <= softint3_lat_dout
    softint2 <= softint2_lat_dout
    softint1 <= softint1_lat_dout
    softint0 <= softint0_lat_dout
    pstate_ie <= pstate_ie_lat_dout
    int_level_n_lat_din <= cat(int_level_n_3, int_level_n_2, int_level_n_1, int_level_n_0)
    int_level_n_0_last <= int_level_n_lat_dout[3..0]
    int_level_n_1_last <= int_level_n_lat_dout[7..4]
    int_level_n_2_last <= int_level_n_lat_dout[11..8]
    int_level_n_3_last <= int_level_n_lat_dout[15..12]
    hintp_lat_din <= cat(hintp3_in, hintp2_in, hintp1_in, hintp0_in)
    hintp0 <= hintp_lat_dout[0]
    hintp1 <= hintp_lat_dout[1]
    hintp2 <= hintp_lat_dout[2]
    hintp3 <= hintp_lat_dout[3]
    tccd <= tccd_exc_lat_dout
    tcud <= tcud_exc_lat_dout
    tic_index_lat_din <= tic_compare[4..3]
    tic_index <= tic_index_lat_dout
    tpe_exc <= tpe_exc_lat_dout
    tsa_index_lat_din <= rmw_addr[2..0]
    tsa_index <= tsa_index_lat_dout
    p_trap <= p_trap_lat_dout
    asi_data <= asi_data_lat_dout
    enter_red <= enter_red_lat_dout
    stb_empty <= stb_empty_lat_dout
    take_lat_din <= cat(
      take_por, take_htd, take_lsr, take_fpe, take_don, take_ret, take_res, take_ssr, take_ssr_por,
      take_icp, take_nns
    )
    take_nns_last <= take_lat_dout[0]
    take_icp_last <= take_lat_dout[1]
    take_ssr_por_last <= take_lat_dout[2]
    take_ssr_last <= take_lat_dout[3]
    take_res_last <= take_lat_dout[4]
    ptake_ret_last <= take_lat_dout[5]
    ptake_don_last <= take_lat_dout[6]
    take_fpe_last <= take_lat_dout[7]
    take_lsr_last <= take_lat_dout[8]
    take_htd_last <= take_lat_dout[9]
    take_por_last <= take_lat_dout[10]
    take_last_lat_din <= cat(take_htd_icp_last, take_don_last, don_ret_last, take_don_last_last, don_ret_last_last)
    don_ret_last_last_last <= take_last_lat_dout[0]
    take_don_last_last_last <= take_last_lat_dout[1]
    don_ret_last_last <= take_last_lat_dout[2]
    take_don_last_last <= take_last_lat_dout[3]
    take_htd_icp_last_last <= take_last_lat_dout[4]
    thread_sel_lat_l1clk <= cat(l1clk_pm4, l1clk_pm3, l1clk_pm2, l1clk_pm1)
    real_trap_last <= thread_sel_lat_dout
    pstate_am <= pstate_am_lat_dout
    pc_npc_sel_lat_din <= cat(
      pc_sel_pc_in, pc_sel_npc_in, pc_sel_trap_in, pc_sel_reset0_in, pc_sel_reset1_in, pc_done_in,
      pc_retry_in, pc_tte_in
    )
    pc_tte <= pc_npc_sel_lat_dout[0]
    pc_retry <= pc_npc_sel_lat_dout[1]
    pc_done <= pc_npc_sel_lat_dout[2]
    pc_sel_reset1 <= pc_npc_sel_lat_dout[3]
    pc_sel_reset0 <= pc_npc_sel_lat_dout[4]
    pc_sel_trap <= pc_npc_sel_lat_dout[5]
    pc_sel_npc <= pc_npc_sel_lat_dout[6]
    pc_sel_pc <= pc_npc_sel_lat_dout[7]
    stack_lat_din <= cat(wr_en_in_in, wr_en_in, rd_en_in, tsa_rd_en)
    tsa_rd_en_last <= stack_lat_dout[0]
    tsa_rd_en <= stack_lat_dout[1]
    tsa_wr_en <= stack_lat_dout[2]
    wr_en_in_p <= stack_lat_dout[3]
    check_tel_lat_din <= cat(enable_tel_in, enable_tel, check_tel_in)
    check_tel <= check_tel_lat_dout[0]
    check_tel_in <= check_tel_lat_dout[1]
    enable_tel <= check_tel_lat_dout[2]
    pc_valid_lat_din <= cat(trap_pc_valid_in_in, real_trap_pc_valid_in, retry_in_in, retry_in)
    tlu_retry <= pc_valid_lat_dout[0]
    pretry_in <= pc_valid_lat_dout[1]
    trap_pc_valid <= pc_valid_lat_dout[2]
    ptrap_pc_valid_in <= pc_valid_lat_dout[3]
    trap_tid <= trap_tid_lat_dout
    take_itw_last_lat_din <= cat(take_itw, take_itw_last)
    take_itw_last_last <= take_itw_last_lat_dout[0]
    take_itw_last <= take_itw_last_lat_dout[1]
    pstate_sel_lat_din <= cat(reset_trap_in, stay_in_priv_in, other_trap_in)
    other_trap <= pstate_sel_lat_dout[0]
    stay_in_priv <= pstate_sel_lat_dout[1]
    reset_trap <= pstate_sel_lat_dout[2]
    ccr_cwp_asi_tid_lat_din <= cat(ccr_cwp_asi_tid_in_in, ccr_cwp_asi_tid_in)
    ccr_cwp_asi_tid <= ccr_cwp_asi_tid_lat_dout[1..0]
    ccr_cwp_asi_tid_in <= ccr_cwp_asi_tid_lat_dout[3..2]
    clear_ctl_reg <= clear_ctl_reg_lat_dout
    npc_nonseq_lat_din <= cat(npc_nonseq_in, nns_exc_in)
    nns_exc <= npc_nonseq_lat_dout[0]
    npc_nonseq <= npc_nonseq_lat_dout[4..1]
    pc_sel_trap_pc <= pc_sel_trap_pc_lat_dout
    npc_sel_trap_npc <= npc_sel_trap_npc_lat_dout
    check_tsa_ecc_lat_din <= cat(tsacu_en_in_in, check_tsa_ecc_in_in, check_tsa_ecc_in)
    check_tsa_ecc <= check_tsa_ecc_lat_dout[3..0]
    check_tsa_ecc_in <= check_tsa_ecc_lat_dout[7..4]
    tsacu_en_in <= check_tsa_ecc_lat_dout[11..8]
    shscanid <= shscanid_lat_dout
    tl_for_tt <= tl_for_tt_lat_dout
    tlz_in_0_0 <= (((tl0 == lit(0, width: 3)) & tsd_hpstate_tlz[0]) & (~ptlz_req_in[0]))
    tlz_in_1_1 <= (((tl1 == lit(0, width: 3)) & tsd_hpstate_tlz[1]) & (~ptlz_req_in[1]))
    tlz_in_2_2 <= (((tl2 == lit(0, width: 3)) & tsd_hpstate_tlz[2]) & (~ptlz_req_in[2]))
    tlz_in_3_3 <= (((tl3 == lit(0, width: 3)) & tsd_hpstate_tlz[3]) & (~ptlz_req_in[3]))
    tlz_in <= cat(tlz_in_3_3, tlz_in_2_2, tlz_in_1_1, tlz_in_0_0)
    _wr_gl_data_in_in_0_0_148 = (((((~asi_wr_data[3]) & (~asi_wr_data[2])) & (~asi_wr_data[1])) & asi_wr_data[0]) & reduce_or((asi_wr_gl & (~hpstate_hpriv))))
    wr_gl_data_in_in_0_0 <= ((reduce_or(cat(asi_wr_data[3..2], asi_wr_data[0])) & reduce_or((asi_wr_gl & hpstate_hpriv))) | _wr_gl_data_in_in_0_0_148)
    wr_gl_data_in_in_1_1 <= reduce_or(asi_wr_data[3..1])
    wr_gl_data_in_in <= cat(wr_gl_data_in_in_1_1, wr_gl_data_in_in_0_0)
    _tick3_compare_0_0_149 = (((tic_compare[4..3] == lit(0, width: 2)) & tic_compare[2]) & (tic_compare[1..0] == lit(3, width: 2)))
    tick3_compare_0_0 <= (_tick3_compare_0_0_149 & (((~cel_tccd) & (~cel_tcud)) | (~tlu_ceter_de[3])))
    _tick3_compare_16_16_150 = (((tic_compare[4..3] == lit(1, width: 2)) & tic_compare[2]) & (tic_compare[1..0] == lit(3, width: 2)))
    tick3_compare_16_16 <= (_tick3_compare_16_16_150 & (((~cel_tccd) & (~cel_tcud)) | (~tlu_ceter_de[3])))
    tick3_compare <= cat(tick3_compare_16_16, lit(0, width: 15), tick3_compare_0_0)
    _tick2_compare_0_0_151 = (((tic_compare[4..3] == lit(0, width: 2)) & tic_compare[2]) & (tic_compare[1..0] == lit(2, width: 2)))
    tick2_compare_0_0 <= (_tick2_compare_0_0_151 & (((~cel_tccd) & (~cel_tcud)) | (~tlu_ceter_de[2])))
    _tick2_compare_16_16_152 = (((tic_compare[4..3] == lit(1, width: 2)) & tic_compare[2]) & (tic_compare[1..0] == lit(2, width: 2)))
    tick2_compare_16_16 <= (_tick2_compare_16_16_152 & (((~cel_tccd) & (~cel_tcud)) | (~tlu_ceter_de[2])))
    tick2_compare <= cat(tick2_compare_16_16, lit(0, width: 15), tick2_compare_0_0)
    _tick1_compare_0_0_153 = (((tic_compare[4..3] == lit(0, width: 2)) & tic_compare[2]) & (tic_compare[1..0] == lit(1, width: 2)))
    tick1_compare_0_0 <= (_tick1_compare_0_0_153 & (((~cel_tccd) & (~cel_tcud)) | (~tlu_ceter_de[1])))
    _tick1_compare_16_16_154 = (((tic_compare[4..3] == lit(1, width: 2)) & tic_compare[2]) & (tic_compare[1..0] == lit(1, width: 2)))
    tick1_compare_16_16 <= (_tick1_compare_16_16_154 & (((~cel_tccd) & (~cel_tcud)) | (~tlu_ceter_de[1])))
    tick1_compare <= cat(tick1_compare_16_16, lit(0, width: 15), tick1_compare_0_0)
    _tick0_compare_0_0_155 = (((tic_compare[4..3] == lit(0, width: 2)) & tic_compare[2]) & (tic_compare[1..0] == lit(0, width: 2)))
    tick0_compare_0_0 <= (_tick0_compare_0_0_155 & (((~cel_tccd) & (~cel_tcud)) | (~tlu_ceter_de[0])))
    _tick0_compare_16_16_156 = (((tic_compare[4..3] == lit(1, width: 2)) & tic_compare[2]) & (tic_compare[1..0] == lit(0, width: 2)))
    tick0_compare_16_16 <= (_tick0_compare_16_16_156 & (((~cel_tccd) & (~cel_tcud)) | (~tlu_ceter_de[0])))
    tick0_compare <= cat(tick0_compare_16_16, lit(0, width: 15), tick0_compare_0_0)
    _pil3_mask_0_0_157 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])) & (~((pil3[3] & pil3[2]) & pil3[1])))
    pil3_mask_0_0 <= cat(_pil3_mask_0_0_157, _pil3_mask_0_0_157)[0]
    _pil3_mask_15_1_158 = cat(
      (~(((pil3[3] & pil3[2]) & pil3[1]) & pil3[0])), (~((pil3[3] & pil3[2]) & pil3[1])),
      (~(((pil3[3] & pil3[2]) & pil3[1]) | ((pil3[3] & pil3[2]) & pil3[0]))), (~(pil3[3] & pil3[2])),
      (~((pil3[3] & pil3[2]) | ((pil3[3] & pil3[1]) & pil3[0]))),
      (~((pil3[3] & pil3[2]) | (pil3[3] & pil3[1]))),
      (~(((pil3[3] & pil3[2]) | (pil3[3] & pil3[1])) | (pil3[3] & pil3[0]))), (~pil3[3]),
      (~(pil3[3] | ((pil3[2] & pil3[1]) & pil3[0]))), (~(pil3[3] | (pil3[2] & pil3[1]))),
      (~((pil3[3] | (pil3[2] & pil3[1])) | (pil3[2] & pil3[0]))), (~(pil3[3] | pil3[2])),
      (~((pil3[3] | pil3[2]) | (pil3[1] & pil3[0]))), (~((pil3[3] | pil3[2]) | pil3[1])),
      (~(((pil3[3] | pil3[2]) | pil3[1]) | pil3[0]))
    )
    pil3_mask_15_1 <= ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])).replicate(15) & _pil3_mask_15_1_158)
    pil3_mask_16_16 <= cat(_pil3_mask_0_0_157, _pil3_mask_0_0_157)[1]
    pil3_mask <= cat(pil3_mask_16_16, pil3_mask_15_1, pil3_mask_0_0)
    _pil2_mask_0_0_159 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])) & (~((pil2[3] & pil2[2]) & pil2[1])))
    pil2_mask_0_0 <= cat(_pil2_mask_0_0_159, _pil2_mask_0_0_159)[0]
    _pil2_mask_15_1_160 = cat(
      (~(((pil2[3] & pil2[2]) & pil2[1]) & pil2[0])), (~((pil2[3] & pil2[2]) & pil2[1])),
      (~(((pil2[3] & pil2[2]) & pil2[1]) | ((pil2[3] & pil2[2]) & pil2[0]))), (~(pil2[3] & pil2[2])),
      (~((pil2[3] & pil2[2]) | ((pil2[3] & pil2[1]) & pil2[0]))),
      (~((pil2[3] & pil2[2]) | (pil2[3] & pil2[1]))),
      (~(((pil2[3] & pil2[2]) | (pil2[3] & pil2[1])) | (pil2[3] & pil2[0]))), (~pil2[3]),
      (~(pil2[3] | ((pil2[2] & pil2[1]) & pil2[0]))), (~(pil2[3] | (pil2[2] & pil2[1]))),
      (~((pil2[3] | (pil2[2] & pil2[1])) | (pil2[2] & pil2[0]))), (~(pil2[3] | pil2[2])),
      (~((pil2[3] | pil2[2]) | (pil2[1] & pil2[0]))), (~((pil2[3] | pil2[2]) | pil2[1])),
      (~(((pil2[3] | pil2[2]) | pil2[1]) | pil2[0]))
    )
    pil2_mask_15_1 <= ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])).replicate(15) & _pil2_mask_15_1_160)
    pil2_mask_16_16 <= cat(_pil2_mask_0_0_159, _pil2_mask_0_0_159)[1]
    pil2_mask <= cat(pil2_mask_16_16, pil2_mask_15_1, pil2_mask_0_0)
    _pil1_mask_0_0_161 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])) & (~((pil1[3] & pil1[2]) & pil1[1])))
    pil1_mask_0_0 <= cat(_pil1_mask_0_0_161, _pil1_mask_0_0_161)[0]
    _pil1_mask_15_1_162 = cat(
      (~(((pil1[3] & pil1[2]) & pil1[1]) & pil1[0])), (~((pil1[3] & pil1[2]) & pil1[1])),
      (~(((pil1[3] & pil1[2]) & pil1[1]) | ((pil1[3] & pil1[2]) & pil1[0]))), (~(pil1[3] & pil1[2])),
      (~((pil1[3] & pil1[2]) | ((pil1[3] & pil1[1]) & pil1[0]))),
      (~((pil1[3] & pil1[2]) | (pil1[3] & pil1[1]))),
      (~(((pil1[3] & pil1[2]) | (pil1[3] & pil1[1])) | (pil1[3] & pil1[0]))), (~pil1[3]),
      (~(pil1[3] | ((pil1[2] & pil1[1]) & pil1[0]))), (~(pil1[3] | (pil1[2] & pil1[1]))),
      (~((pil1[3] | (pil1[2] & pil1[1])) | (pil1[2] & pil1[0]))), (~(pil1[3] | pil1[2])),
      (~((pil1[3] | pil1[2]) | (pil1[1] & pil1[0]))), (~((pil1[3] | pil1[2]) | pil1[1])),
      (~(((pil1[3] | pil1[2]) | pil1[1]) | pil1[0]))
    )
    pil1_mask_15_1 <= ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])).replicate(15) & _pil1_mask_15_1_162)
    pil1_mask_16_16 <= cat(_pil1_mask_0_0_161, _pil1_mask_0_0_161)[1]
    pil1_mask <= cat(pil1_mask_16_16, pil1_mask_15_1, pil1_mask_0_0)
    _pil0_mask_0_0_163 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])) & (~((pil0[3] & pil0[2]) & pil0[1])))
    pil0_mask_0_0 <= cat(_pil0_mask_0_0_163, _pil0_mask_0_0_163)[0]
    _pil0_mask_15_1_164 = cat(
      (~(((pil0[3] & pil0[2]) & pil0[1]) & pil0[0])), (~((pil0[3] & pil0[2]) & pil0[1])),
      (~(((pil0[3] & pil0[2]) & pil0[1]) | ((pil0[3] & pil0[2]) & pil0[0]))), (~(pil0[3] & pil0[2])),
      (~((pil0[3] & pil0[2]) | ((pil0[3] & pil0[1]) & pil0[0]))),
      (~((pil0[3] & pil0[2]) | (pil0[3] & pil0[1]))),
      (~(((pil0[3] & pil0[2]) | (pil0[3] & pil0[1])) | (pil0[3] & pil0[0]))), (~pil0[3]),
      (~(pil0[3] | ((pil0[2] & pil0[1]) & pil0[0]))), (~(pil0[3] | (pil0[2] & pil0[1]))),
      (~((pil0[3] | (pil0[2] & pil0[1])) | (pil0[2] & pil0[0]))), (~(pil0[3] | pil0[2])),
      (~((pil0[3] | pil0[2]) | (pil0[1] & pil0[0]))), (~((pil0[3] | pil0[2]) | pil0[1])),
      (~(((pil0[3] | pil0[2]) | pil0[1]) | pil0[0]))
    )
    pil0_mask_15_1 <= ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])).replicate(15) & _pil0_mask_15_1_164)
    pil0_mask_16_16 <= cat(_pil0_mask_0_0_163, _pil0_mask_0_0_163)[1]
    pil0_mask <= cat(pil0_mask_16_16, pil0_mask_15_1, pil0_mask_0_0)
    _sim3_12_0_165 = cat(
      (~(((pil3[3] & pil3[2]) & pil3[1]) | ((pil3[3] & pil3[2]) & pil3[0]))), (~(pil3[3] & pil3[2])),
      (~((pil3[3] & pil3[2]) | ((pil3[3] & pil3[1]) & pil3[0]))),
      (~((pil3[3] & pil3[2]) | (pil3[3] & pil3[1]))),
      (~(((pil3[3] & pil3[2]) | (pil3[3] & pil3[1])) | (pil3[3] & pil3[0]))), (~pil3[3]),
      (~(pil3[3] | ((pil3[2] & pil3[1]) & pil3[0]))), (~(pil3[3] | (pil3[2] & pil3[1]))),
      (~((pil3[3] | (pil3[2] & pil3[1])) | (pil3[2] & pil3[0]))), (~(pil3[3] | pil3[2])),
      (~((pil3[3] | pil3[2]) | (pil3[1] & pil3[0]))), (~((pil3[3] | pil3[2]) | pil3[1])),
      (~(((pil3[3] | pil3[2]) | pil3[1]) | pil3[0]))
    )
    sim3_12_0 <= (softint3[13..1] & ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])).replicate(13) & _sim3_12_0_165))
    sim3_13_13 <= (((softint3[16] & pil3_mask_16_16) | (softint3[14] & _pil3_mask_0_0_157)) | (softint3[0] & pil3_mask_0_0))
    sim3_14_14 <= (softint3[15] & _trl_pil_mask_15_104)
    sim3 <= cat(sim3_14_14, sim3_13_13, sim3_12_0)
    _sim2_12_0_166 = cat(
      (~(((pil2[3] & pil2[2]) & pil2[1]) | ((pil2[3] & pil2[2]) & pil2[0]))), (~(pil2[3] & pil2[2])),
      (~((pil2[3] & pil2[2]) | ((pil2[3] & pil2[1]) & pil2[0]))),
      (~((pil2[3] & pil2[2]) | (pil2[3] & pil2[1]))),
      (~(((pil2[3] & pil2[2]) | (pil2[3] & pil2[1])) | (pil2[3] & pil2[0]))), (~pil2[3]),
      (~(pil2[3] | ((pil2[2] & pil2[1]) & pil2[0]))), (~(pil2[3] | (pil2[2] & pil2[1]))),
      (~((pil2[3] | (pil2[2] & pil2[1])) | (pil2[2] & pil2[0]))), (~(pil2[3] | pil2[2])),
      (~((pil2[3] | pil2[2]) | (pil2[1] & pil2[0]))), (~((pil2[3] | pil2[2]) | pil2[1])),
      (~(((pil2[3] | pil2[2]) | pil2[1]) | pil2[0]))
    )
    sim2_12_0 <= (softint2[13..1] & ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])).replicate(13) & _sim2_12_0_166))
    sim2_13_13 <= (((softint2[16] & pil2_mask_16_16) | (softint2[14] & _pil2_mask_0_0_159)) | (softint2[0] & pil2_mask_0_0))
    sim2_14_14 <= (softint2[15] & _trl_pil_mask_15_105)
    sim2 <= cat(sim2_14_14, sim2_13_13, sim2_12_0)
    _sim1_12_0_167 = cat(
      (~(((pil1[3] & pil1[2]) & pil1[1]) | ((pil1[3] & pil1[2]) & pil1[0]))), (~(pil1[3] & pil1[2])),
      (~((pil1[3] & pil1[2]) | ((pil1[3] & pil1[1]) & pil1[0]))),
      (~((pil1[3] & pil1[2]) | (pil1[3] & pil1[1]))),
      (~(((pil1[3] & pil1[2]) | (pil1[3] & pil1[1])) | (pil1[3] & pil1[0]))), (~pil1[3]),
      (~(pil1[3] | ((pil1[2] & pil1[1]) & pil1[0]))), (~(pil1[3] | (pil1[2] & pil1[1]))),
      (~((pil1[3] | (pil1[2] & pil1[1])) | (pil1[2] & pil1[0]))), (~(pil1[3] | pil1[2])),
      (~((pil1[3] | pil1[2]) | (pil1[1] & pil1[0]))), (~((pil1[3] | pil1[2]) | pil1[1])),
      (~(((pil1[3] | pil1[2]) | pil1[1]) | pil1[0]))
    )
    sim1_12_0 <= (softint1[13..1] & ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])).replicate(13) & _sim1_12_0_167))
    sim1_13_13 <= (((softint1[16] & pil1_mask_16_16) | (softint1[14] & _pil1_mask_0_0_161)) | (softint1[0] & pil1_mask_0_0))
    sim1_14_14 <= (softint1[15] & _trl_pil_mask_15_106)
    sim1 <= cat(sim1_14_14, sim1_13_13, sim1_12_0)
    _sim0_12_0_168 = cat(
      (~(((pil0[3] & pil0[2]) & pil0[1]) | ((pil0[3] & pil0[2]) & pil0[0]))), (~(pil0[3] & pil0[2])),
      (~((pil0[3] & pil0[2]) | ((pil0[3] & pil0[1]) & pil0[0]))),
      (~((pil0[3] & pil0[2]) | (pil0[3] & pil0[1]))),
      (~(((pil0[3] & pil0[2]) | (pil0[3] & pil0[1])) | (pil0[3] & pil0[0]))), (~pil0[3]),
      (~(pil0[3] | ((pil0[2] & pil0[1]) & pil0[0]))), (~(pil0[3] | (pil0[2] & pil0[1]))),
      (~((pil0[3] | (pil0[2] & pil0[1])) | (pil0[2] & pil0[0]))), (~(pil0[3] | pil0[2])),
      (~((pil0[3] | pil0[2]) | (pil0[1] & pil0[0]))), (~((pil0[3] | pil0[2]) | pil0[1])),
      (~(((pil0[3] | pil0[2]) | pil0[1]) | pil0[0]))
    )
    sim0_12_0 <= (softint0[13..1] & ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])).replicate(13) & _sim0_12_0_168))
    sim0_13_13 <= (((softint0[16] & pil0_mask_16_16) | (softint0[14] & _pil0_mask_0_0_163)) | (softint0[0] & pil0_mask_0_0))
    sim0_14_14 <= (softint0[15] & _trl_pil_mask_15_107)
    sim0 <= cat(sim0_14_14, sim0_13_13, sim0_12_0)
    _int_level_n_3_0_0_169 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])) & (~(((pil3[3] & pil3[2]) & pil3[1]) | ((pil3[3] & pil3[2]) & pil3[0]))))
    _int_level_n_3_0_0_170 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])) & (~((pil3[3] & pil3[2]) | ((pil3[3] & pil3[1]) & pil3[0]))))
    _int_level_n_3_0_0_171 = (softint3[12] & ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])) & (~(pil3[3] & pil3[2]))))
    _int_level_n_3_0_0_172 = ((softint3[11] & _int_level_n_3_0_0_170) & (~reduce_or(cat(sim3_13_13, _int_level_n_3_0_0_171))))
    _int_level_n_3_0_0_173 = ((sim3_14_14 | ((softint3[13] & _int_level_n_3_0_0_169) & (~sim3_13_13))) | _int_level_n_3_0_0_172)
    _int_level_n_3_0_0_174 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])) & (~(((pil3[3] & pil3[2]) | (pil3[3] & pil3[1])) | (pil3[3] & pil3[0]))))
    _int_level_n_3_0_0_175 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])) & (~((pil3[3] & pil3[2]) | (pil3[3] & pil3[1]))))
    _int_level_n_3_0_0_176 = ((softint3[9] & _int_level_n_3_0_0_174) & (~reduce_or(cat(sim3_13_13, _int_level_n_3_0_0_171, (softint3[10] & _int_level_n_3_0_0_175)))))
    _int_level_n_3_0_0_177 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])) & (~(pil3[3] | ((pil3[2] & pil3[1]) & pil3[0]))))
    _int_level_n_3_0_0_178 = cat(
      sim3_13_13, _int_level_n_3_0_0_171, (softint3[10] & _int_level_n_3_0_0_175),
      (softint3[8] & ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])) & (~pil3[3])))
    )
    _int_level_n_3_0_0_179 = ((_int_level_n_3_0_0_173 | _int_level_n_3_0_0_176) | ((softint3[7] & _int_level_n_3_0_0_177) & (~reduce_or(_int_level_n_3_0_0_178))))
    _int_level_n_3_0_0_180 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])) & (~((pil3[3] | (pil3[2] & pil3[1])) | (pil3[2] & pil3[0]))))
    _int_level_n_3_0_0_181 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])) & (~(pil3[3] | (pil3[2] & pil3[1]))))
    _int_level_n_3_0_0_182 = cat(
      sim3_13_13, _int_level_n_3_0_0_171, (softint3[10] & _int_level_n_3_0_0_175),
      (softint3[8] & ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])) & (~pil3[3]))),
      (softint3[6] & _int_level_n_3_0_0_181)
    )
    _int_level_n_3_0_0_183 = (_int_level_n_3_0_0_179 | ((softint3[5] & _int_level_n_3_0_0_180) & (~reduce_or(_int_level_n_3_0_0_182))))
    _int_level_n_3_0_0_184 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])) & (~((pil3[3] | pil3[2]) | (pil3[1] & pil3[0]))))
    _int_level_n_3_0_0_185 = (softint3[4] & ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])) & (~(pil3[3] | pil3[2]))))
    _int_level_n_3_0_0_186 = cat(
      sim3_13_13, _int_level_n_3_0_0_171, (softint3[10] & _int_level_n_3_0_0_175),
      (softint3[8] & ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])) & (~pil3[3]))),
      (softint3[6] & _int_level_n_3_0_0_181), _int_level_n_3_0_0_185
    )
    _int_level_n_3_0_0_187 = (_int_level_n_3_0_0_183 | ((softint3[3] & _int_level_n_3_0_0_184) & (~reduce_or(_int_level_n_3_0_0_186))))
    _int_level_n_3_0_0_188 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])) & (~(((pil3[3] | pil3[2]) | pil3[1]) | pil3[0])))
    _int_level_n_3_0_0_189 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])) & (~((pil3[3] | pil3[2]) | pil3[1])))
    _int_level_n_3_0_0_190 = cat(
      sim3_13_13, _int_level_n_3_0_0_171, (softint3[10] & _int_level_n_3_0_0_175),
      (softint3[8] & ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])) & (~pil3[3]))),
      (softint3[6] & _int_level_n_3_0_0_181), _int_level_n_3_0_0_185,
      (softint3[2] & _int_level_n_3_0_0_189)
    )
    int_level_n_3_0_0 <= (_int_level_n_3_0_0_187 | ((softint3[1] & _int_level_n_3_0_0_188) & (~reduce_or(_int_level_n_3_0_0_190))))
    _int_level_n_3_1_1_191 = cat(
      (~((pil3[3] & pil3[2]) | ((pil3[3] & pil3[1]) & pil3[0]))),
      (~((pil3[3] & pil3[2]) | (pil3[3] & pil3[1])))
    )
    _int_level_n_3_1_1_192 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])).replicate(2) & _int_level_n_3_1_1_191)
    _int_level_n_3_1_1_193 = cat(
      (~(((pil3[3] & pil3[2]) & pil3[1]) | ((pil3[3] & pil3[2]) & pil3[0]))), (~(pil3[3] & pil3[2]))
    )
    _int_level_n_3_1_1_194 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])).replicate(2) & _int_level_n_3_1_1_193)
    _int_level_n_3_1_1_195 = (reduce_or((softint3[11..10] & _int_level_n_3_1_1_192)) & (~reduce_or((softint3[13..12] & _int_level_n_3_1_1_194))))
    _int_level_n_3_1_1_196 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])).replicate(2) & cat((~(pil3[3] | ((pil3[2] & pil3[1]) & pil3[0]))), (~(pil3[3] | (pil3[2] & pil3[1])))))
    _int_level_n_3_1_1_197 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])).replicate(2) & cat((~(((pil3[3] & pil3[2]) | (pil3[3] & pil3[1])) | (pil3[3] & pil3[0]))), (~pil3[3])))
    _int_level_n_3_1_1_198 = reduce_or(cat((softint3[13..12] & _int_level_n_3_1_1_194), (softint3[9..8] & _int_level_n_3_1_1_197)))
    _int_level_n_3_1_1_199 = ((reduce_or(cat(sim3_14_14, sim3_13_13)) | _int_level_n_3_1_1_195) | (reduce_or((softint3[7..6] & _int_level_n_3_1_1_196)) & (~_int_level_n_3_1_1_198)))
    _int_level_n_3_1_1_200 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])).replicate(2) & cat((~((pil3[3] | pil3[2]) | (pil3[1] & pil3[0]))), (~((pil3[3] | pil3[2]) | pil3[1]))))
    _int_level_n_3_1_1_201 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])).replicate(2) & cat((~((pil3[3] | (pil3[2] & pil3[1])) | (pil3[2] & pil3[0]))), (~(pil3[3] | pil3[2]))))
    _int_level_n_3_1_1_202 = cat(
      (softint3[13..12] & _int_level_n_3_1_1_194), (softint3[9..8] & _int_level_n_3_1_1_197),
      (softint3[5..4] & _int_level_n_3_1_1_201)
    )
    int_level_n_3_1_1 <= (_int_level_n_3_1_1_199 | (reduce_or((softint3[3..2] & _int_level_n_3_1_1_200)) & (~reduce_or(_int_level_n_3_1_1_202))))
    _int_level_n_3_2_2_203 = cat(
      (~(pil3[3] | ((pil3[2] & pil3[1]) & pil3[0]))), (~(pil3[3] | (pil3[2] & pil3[1]))),
      (~((pil3[3] | (pil3[2] & pil3[1])) | (pil3[2] & pil3[0]))), (~(pil3[3] | pil3[2]))
    )
    _int_level_n_3_2_2_204 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])).replicate(4) & _int_level_n_3_2_2_203)
    _int_level_n_3_2_2_205 = cat(
      (~((pil3[3] & pil3[2]) | ((pil3[3] & pil3[1]) & pil3[0]))),
      (~((pil3[3] & pil3[2]) | (pil3[3] & pil3[1]))),
      (~(((pil3[3] & pil3[2]) | (pil3[3] & pil3[1])) | (pil3[3] & pil3[0]))), (~pil3[3])
    )
    _int_level_n_3_2_2_206 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])).replicate(4) & _int_level_n_3_2_2_205)
    _int_level_n_3_2_2_207 = (reduce_or((softint3[7..4] & _int_level_n_3_2_2_204)) & (~reduce_or((softint3[11..8] & _int_level_n_3_2_2_206))))
    int_level_n_3_2_2 <= (reduce_or(cat(sim3_14_14, sim3_13_13, (softint3[13..12] & _int_level_n_3_1_1_194))) | _int_level_n_3_2_2_207)
    _int_level_n_3_3_3_208 = cat(
      (~(((pil3[3] & pil3[2]) & pil3[1]) | ((pil3[3] & pil3[2]) & pil3[0]))), (~(pil3[3] & pil3[2])),
      (~((pil3[3] & pil3[2]) | ((pil3[3] & pil3[1]) & pil3[0]))),
      (~((pil3[3] & pil3[2]) | (pil3[3] & pil3[1]))),
      (~(((pil3[3] & pil3[2]) | (pil3[3] & pil3[1])) | (pil3[3] & pil3[0]))), (~pil3[3])
    )
    _int_level_n_3_3_3_209 = ((((~hpstate_hpriv[3]) & pstate_ie[3]) & (~trap_taken3[3])).replicate(6) & _int_level_n_3_3_3_208)
    int_level_n_3_3_3 <= reduce_or(cat(sim3_14_14, sim3_13_13, (softint3[13..8] & _int_level_n_3_3_3_209)))
    int_level_n_3 <= cat(int_level_n_3_3_3, int_level_n_3_2_2, int_level_n_3_1_1, int_level_n_3_0_0)
    _int_level_n_2_0_0_210 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])) & (~(((pil2[3] & pil2[2]) & pil2[1]) | ((pil2[3] & pil2[2]) & pil2[0]))))
    _int_level_n_2_0_0_211 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])) & (~((pil2[3] & pil2[2]) | ((pil2[3] & pil2[1]) & pil2[0]))))
    _int_level_n_2_0_0_212 = (softint2[12] & ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])) & (~(pil2[3] & pil2[2]))))
    _int_level_n_2_0_0_213 = ((softint2[11] & _int_level_n_2_0_0_211) & (~reduce_or(cat(sim2_13_13, _int_level_n_2_0_0_212))))
    _int_level_n_2_0_0_214 = ((sim2_14_14 | ((softint2[13] & _int_level_n_2_0_0_210) & (~sim2_13_13))) | _int_level_n_2_0_0_213)
    _int_level_n_2_0_0_215 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])) & (~(((pil2[3] & pil2[2]) | (pil2[3] & pil2[1])) | (pil2[3] & pil2[0]))))
    _int_level_n_2_0_0_216 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])) & (~((pil2[3] & pil2[2]) | (pil2[3] & pil2[1]))))
    _int_level_n_2_0_0_217 = ((softint2[9] & _int_level_n_2_0_0_215) & (~reduce_or(cat(sim2_13_13, _int_level_n_2_0_0_212, (softint2[10] & _int_level_n_2_0_0_216)))))
    _int_level_n_2_0_0_218 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])) & (~(pil2[3] | ((pil2[2] & pil2[1]) & pil2[0]))))
    _int_level_n_2_0_0_219 = cat(
      sim2_13_13, _int_level_n_2_0_0_212, (softint2[10] & _int_level_n_2_0_0_216),
      (softint2[8] & ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])) & (~pil2[3])))
    )
    _int_level_n_2_0_0_220 = ((_int_level_n_2_0_0_214 | _int_level_n_2_0_0_217) | ((softint2[7] & _int_level_n_2_0_0_218) & (~reduce_or(_int_level_n_2_0_0_219))))
    _int_level_n_2_0_0_221 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])) & (~((pil2[3] | (pil2[2] & pil2[1])) | (pil2[2] & pil2[0]))))
    _int_level_n_2_0_0_222 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])) & (~(pil2[3] | (pil2[2] & pil2[1]))))
    _int_level_n_2_0_0_223 = cat(
      sim2_13_13, _int_level_n_2_0_0_212, (softint2[10] & _int_level_n_2_0_0_216),
      (softint2[8] & ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])) & (~pil2[3]))),
      (softint2[6] & _int_level_n_2_0_0_222)
    )
    _int_level_n_2_0_0_224 = (_int_level_n_2_0_0_220 | ((softint2[5] & _int_level_n_2_0_0_221) & (~reduce_or(_int_level_n_2_0_0_223))))
    _int_level_n_2_0_0_225 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])) & (~((pil2[3] | pil2[2]) | (pil2[1] & pil2[0]))))
    _int_level_n_2_0_0_226 = (softint2[4] & ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])) & (~(pil2[3] | pil2[2]))))
    _int_level_n_2_0_0_227 = cat(
      sim2_13_13, _int_level_n_2_0_0_212, (softint2[10] & _int_level_n_2_0_0_216),
      (softint2[8] & ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])) & (~pil2[3]))),
      (softint2[6] & _int_level_n_2_0_0_222), _int_level_n_2_0_0_226
    )
    _int_level_n_2_0_0_228 = (_int_level_n_2_0_0_224 | ((softint2[3] & _int_level_n_2_0_0_225) & (~reduce_or(_int_level_n_2_0_0_227))))
    _int_level_n_2_0_0_229 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])) & (~(((pil2[3] | pil2[2]) | pil2[1]) | pil2[0])))
    _int_level_n_2_0_0_230 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])) & (~((pil2[3] | pil2[2]) | pil2[1])))
    _int_level_n_2_0_0_231 = cat(
      sim2_13_13, _int_level_n_2_0_0_212, (softint2[10] & _int_level_n_2_0_0_216),
      (softint2[8] & ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])) & (~pil2[3]))),
      (softint2[6] & _int_level_n_2_0_0_222), _int_level_n_2_0_0_226,
      (softint2[2] & _int_level_n_2_0_0_230)
    )
    int_level_n_2_0_0 <= (_int_level_n_2_0_0_228 | ((softint2[1] & _int_level_n_2_0_0_229) & (~reduce_or(_int_level_n_2_0_0_231))))
    _int_level_n_2_1_1_232 = cat(
      (~((pil2[3] & pil2[2]) | ((pil2[3] & pil2[1]) & pil2[0]))),
      (~((pil2[3] & pil2[2]) | (pil2[3] & pil2[1])))
    )
    _int_level_n_2_1_1_233 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])).replicate(2) & _int_level_n_2_1_1_232)
    _int_level_n_2_1_1_234 = cat(
      (~(((pil2[3] & pil2[2]) & pil2[1]) | ((pil2[3] & pil2[2]) & pil2[0]))), (~(pil2[3] & pil2[2]))
    )
    _int_level_n_2_1_1_235 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])).replicate(2) & _int_level_n_2_1_1_234)
    _int_level_n_2_1_1_236 = (reduce_or((softint2[11..10] & _int_level_n_2_1_1_233)) & (~reduce_or((softint2[13..12] & _int_level_n_2_1_1_235))))
    _int_level_n_2_1_1_237 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])).replicate(2) & cat((~(pil2[3] | ((pil2[2] & pil2[1]) & pil2[0]))), (~(pil2[3] | (pil2[2] & pil2[1])))))
    _int_level_n_2_1_1_238 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])).replicate(2) & cat((~(((pil2[3] & pil2[2]) | (pil2[3] & pil2[1])) | (pil2[3] & pil2[0]))), (~pil2[3])))
    _int_level_n_2_1_1_239 = reduce_or(cat((softint2[13..12] & _int_level_n_2_1_1_235), (softint2[9..8] & _int_level_n_2_1_1_238)))
    _int_level_n_2_1_1_240 = ((reduce_or(cat(sim2_14_14, sim2_13_13)) | _int_level_n_2_1_1_236) | (reduce_or((softint2[7..6] & _int_level_n_2_1_1_237)) & (~_int_level_n_2_1_1_239)))
    _int_level_n_2_1_1_241 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])).replicate(2) & cat((~((pil2[3] | pil2[2]) | (pil2[1] & pil2[0]))), (~((pil2[3] | pil2[2]) | pil2[1]))))
    _int_level_n_2_1_1_242 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])).replicate(2) & cat((~((pil2[3] | (pil2[2] & pil2[1])) | (pil2[2] & pil2[0]))), (~(pil2[3] | pil2[2]))))
    _int_level_n_2_1_1_243 = cat(
      (softint2[13..12] & _int_level_n_2_1_1_235), (softint2[9..8] & _int_level_n_2_1_1_238),
      (softint2[5..4] & _int_level_n_2_1_1_242)
    )
    int_level_n_2_1_1 <= (_int_level_n_2_1_1_240 | (reduce_or((softint2[3..2] & _int_level_n_2_1_1_241)) & (~reduce_or(_int_level_n_2_1_1_243))))
    _int_level_n_2_2_2_244 = cat(
      (~(pil2[3] | ((pil2[2] & pil2[1]) & pil2[0]))), (~(pil2[3] | (pil2[2] & pil2[1]))),
      (~((pil2[3] | (pil2[2] & pil2[1])) | (pil2[2] & pil2[0]))), (~(pil2[3] | pil2[2]))
    )
    _int_level_n_2_2_2_245 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])).replicate(4) & _int_level_n_2_2_2_244)
    _int_level_n_2_2_2_246 = cat(
      (~((pil2[3] & pil2[2]) | ((pil2[3] & pil2[1]) & pil2[0]))),
      (~((pil2[3] & pil2[2]) | (pil2[3] & pil2[1]))),
      (~(((pil2[3] & pil2[2]) | (pil2[3] & pil2[1])) | (pil2[3] & pil2[0]))), (~pil2[3])
    )
    _int_level_n_2_2_2_247 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])).replicate(4) & _int_level_n_2_2_2_246)
    _int_level_n_2_2_2_248 = (reduce_or((softint2[7..4] & _int_level_n_2_2_2_245)) & (~reduce_or((softint2[11..8] & _int_level_n_2_2_2_247))))
    int_level_n_2_2_2 <= (reduce_or(cat(sim2_14_14, sim2_13_13, (softint2[13..12] & _int_level_n_2_1_1_235))) | _int_level_n_2_2_2_248)
    _int_level_n_2_3_3_249 = cat(
      (~(((pil2[3] & pil2[2]) & pil2[1]) | ((pil2[3] & pil2[2]) & pil2[0]))), (~(pil2[3] & pil2[2])),
      (~((pil2[3] & pil2[2]) | ((pil2[3] & pil2[1]) & pil2[0]))),
      (~((pil2[3] & pil2[2]) | (pil2[3] & pil2[1]))),
      (~(((pil2[3] & pil2[2]) | (pil2[3] & pil2[1])) | (pil2[3] & pil2[0]))), (~pil2[3])
    )
    _int_level_n_2_3_3_250 = ((((~hpstate_hpriv[2]) & pstate_ie[2]) & (~trap_taken3[2])).replicate(6) & _int_level_n_2_3_3_249)
    int_level_n_2_3_3 <= reduce_or(cat(sim2_14_14, sim2_13_13, (softint2[13..8] & _int_level_n_2_3_3_250)))
    int_level_n_2 <= cat(int_level_n_2_3_3, int_level_n_2_2_2, int_level_n_2_1_1, int_level_n_2_0_0)
    _int_level_n_1_0_0_251 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])) & (~(((pil1[3] & pil1[2]) & pil1[1]) | ((pil1[3] & pil1[2]) & pil1[0]))))
    _int_level_n_1_0_0_252 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])) & (~((pil1[3] & pil1[2]) | ((pil1[3] & pil1[1]) & pil1[0]))))
    _int_level_n_1_0_0_253 = (softint1[12] & ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])) & (~(pil1[3] & pil1[2]))))
    _int_level_n_1_0_0_254 = ((softint1[11] & _int_level_n_1_0_0_252) & (~reduce_or(cat(sim1_13_13, _int_level_n_1_0_0_253))))
    _int_level_n_1_0_0_255 = ((sim1_14_14 | ((softint1[13] & _int_level_n_1_0_0_251) & (~sim1_13_13))) | _int_level_n_1_0_0_254)
    _int_level_n_1_0_0_256 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])) & (~(((pil1[3] & pil1[2]) | (pil1[3] & pil1[1])) | (pil1[3] & pil1[0]))))
    _int_level_n_1_0_0_257 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])) & (~((pil1[3] & pil1[2]) | (pil1[3] & pil1[1]))))
    _int_level_n_1_0_0_258 = ((softint1[9] & _int_level_n_1_0_0_256) & (~reduce_or(cat(sim1_13_13, _int_level_n_1_0_0_253, (softint1[10] & _int_level_n_1_0_0_257)))))
    _int_level_n_1_0_0_259 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])) & (~(pil1[3] | ((pil1[2] & pil1[1]) & pil1[0]))))
    _int_level_n_1_0_0_260 = cat(
      sim1_13_13, _int_level_n_1_0_0_253, (softint1[10] & _int_level_n_1_0_0_257),
      (softint1[8] & ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])) & (~pil1[3])))
    )
    _int_level_n_1_0_0_261 = ((_int_level_n_1_0_0_255 | _int_level_n_1_0_0_258) | ((softint1[7] & _int_level_n_1_0_0_259) & (~reduce_or(_int_level_n_1_0_0_260))))
    _int_level_n_1_0_0_262 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])) & (~((pil1[3] | (pil1[2] & pil1[1])) | (pil1[2] & pil1[0]))))
    _int_level_n_1_0_0_263 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])) & (~(pil1[3] | (pil1[2] & pil1[1]))))
    _int_level_n_1_0_0_264 = cat(
      sim1_13_13, _int_level_n_1_0_0_253, (softint1[10] & _int_level_n_1_0_0_257),
      (softint1[8] & ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])) & (~pil1[3]))),
      (softint1[6] & _int_level_n_1_0_0_263)
    )
    _int_level_n_1_0_0_265 = (_int_level_n_1_0_0_261 | ((softint1[5] & _int_level_n_1_0_0_262) & (~reduce_or(_int_level_n_1_0_0_264))))
    _int_level_n_1_0_0_266 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])) & (~((pil1[3] | pil1[2]) | (pil1[1] & pil1[0]))))
    _int_level_n_1_0_0_267 = (softint1[4] & ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])) & (~(pil1[3] | pil1[2]))))
    _int_level_n_1_0_0_268 = cat(
      sim1_13_13, _int_level_n_1_0_0_253, (softint1[10] & _int_level_n_1_0_0_257),
      (softint1[8] & ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])) & (~pil1[3]))),
      (softint1[6] & _int_level_n_1_0_0_263), _int_level_n_1_0_0_267
    )
    _int_level_n_1_0_0_269 = (_int_level_n_1_0_0_265 | ((softint1[3] & _int_level_n_1_0_0_266) & (~reduce_or(_int_level_n_1_0_0_268))))
    _int_level_n_1_0_0_270 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])) & (~(((pil1[3] | pil1[2]) | pil1[1]) | pil1[0])))
    _int_level_n_1_0_0_271 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])) & (~((pil1[3] | pil1[2]) | pil1[1])))
    _int_level_n_1_0_0_272 = cat(
      sim1_13_13, _int_level_n_1_0_0_253, (softint1[10] & _int_level_n_1_0_0_257),
      (softint1[8] & ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])) & (~pil1[3]))),
      (softint1[6] & _int_level_n_1_0_0_263), _int_level_n_1_0_0_267,
      (softint1[2] & _int_level_n_1_0_0_271)
    )
    int_level_n_1_0_0 <= (_int_level_n_1_0_0_269 | ((softint1[1] & _int_level_n_1_0_0_270) & (~reduce_or(_int_level_n_1_0_0_272))))
    _int_level_n_1_1_1_273 = cat(
      (~((pil1[3] & pil1[2]) | ((pil1[3] & pil1[1]) & pil1[0]))),
      (~((pil1[3] & pil1[2]) | (pil1[3] & pil1[1])))
    )
    _int_level_n_1_1_1_274 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])).replicate(2) & _int_level_n_1_1_1_273)
    _int_level_n_1_1_1_275 = cat(
      (~(((pil1[3] & pil1[2]) & pil1[1]) | ((pil1[3] & pil1[2]) & pil1[0]))), (~(pil1[3] & pil1[2]))
    )
    _int_level_n_1_1_1_276 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])).replicate(2) & _int_level_n_1_1_1_275)
    _int_level_n_1_1_1_277 = (reduce_or((softint1[11..10] & _int_level_n_1_1_1_274)) & (~reduce_or((softint1[13..12] & _int_level_n_1_1_1_276))))
    _int_level_n_1_1_1_278 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])).replicate(2) & cat((~(pil1[3] | ((pil1[2] & pil1[1]) & pil1[0]))), (~(pil1[3] | (pil1[2] & pil1[1])))))
    _int_level_n_1_1_1_279 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])).replicate(2) & cat((~(((pil1[3] & pil1[2]) | (pil1[3] & pil1[1])) | (pil1[3] & pil1[0]))), (~pil1[3])))
    _int_level_n_1_1_1_280 = reduce_or(cat((softint1[13..12] & _int_level_n_1_1_1_276), (softint1[9..8] & _int_level_n_1_1_1_279)))
    _int_level_n_1_1_1_281 = ((reduce_or(cat(sim1_14_14, sim1_13_13)) | _int_level_n_1_1_1_277) | (reduce_or((softint1[7..6] & _int_level_n_1_1_1_278)) & (~_int_level_n_1_1_1_280)))
    _int_level_n_1_1_1_282 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])).replicate(2) & cat((~((pil1[3] | pil1[2]) | (pil1[1] & pil1[0]))), (~((pil1[3] | pil1[2]) | pil1[1]))))
    _int_level_n_1_1_1_283 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])).replicate(2) & cat((~((pil1[3] | (pil1[2] & pil1[1])) | (pil1[2] & pil1[0]))), (~(pil1[3] | pil1[2]))))
    _int_level_n_1_1_1_284 = cat(
      (softint1[13..12] & _int_level_n_1_1_1_276), (softint1[9..8] & _int_level_n_1_1_1_279),
      (softint1[5..4] & _int_level_n_1_1_1_283)
    )
    int_level_n_1_1_1 <= (_int_level_n_1_1_1_281 | (reduce_or((softint1[3..2] & _int_level_n_1_1_1_282)) & (~reduce_or(_int_level_n_1_1_1_284))))
    _int_level_n_1_2_2_285 = cat(
      (~(pil1[3] | ((pil1[2] & pil1[1]) & pil1[0]))), (~(pil1[3] | (pil1[2] & pil1[1]))),
      (~((pil1[3] | (pil1[2] & pil1[1])) | (pil1[2] & pil1[0]))), (~(pil1[3] | pil1[2]))
    )
    _int_level_n_1_2_2_286 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])).replicate(4) & _int_level_n_1_2_2_285)
    _int_level_n_1_2_2_287 = cat(
      (~((pil1[3] & pil1[2]) | ((pil1[3] & pil1[1]) & pil1[0]))),
      (~((pil1[3] & pil1[2]) | (pil1[3] & pil1[1]))),
      (~(((pil1[3] & pil1[2]) | (pil1[3] & pil1[1])) | (pil1[3] & pil1[0]))), (~pil1[3])
    )
    _int_level_n_1_2_2_288 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])).replicate(4) & _int_level_n_1_2_2_287)
    _int_level_n_1_2_2_289 = (reduce_or((softint1[7..4] & _int_level_n_1_2_2_286)) & (~reduce_or((softint1[11..8] & _int_level_n_1_2_2_288))))
    int_level_n_1_2_2 <= (reduce_or(cat(sim1_14_14, sim1_13_13, (softint1[13..12] & _int_level_n_1_1_1_276))) | _int_level_n_1_2_2_289)
    _int_level_n_1_3_3_290 = cat(
      (~(((pil1[3] & pil1[2]) & pil1[1]) | ((pil1[3] & pil1[2]) & pil1[0]))), (~(pil1[3] & pil1[2])),
      (~((pil1[3] & pil1[2]) | ((pil1[3] & pil1[1]) & pil1[0]))),
      (~((pil1[3] & pil1[2]) | (pil1[3] & pil1[1]))),
      (~(((pil1[3] & pil1[2]) | (pil1[3] & pil1[1])) | (pil1[3] & pil1[0]))), (~pil1[3])
    )
    _int_level_n_1_3_3_291 = ((((~hpstate_hpriv[1]) & pstate_ie[1]) & (~trap_taken3[1])).replicate(6) & _int_level_n_1_3_3_290)
    int_level_n_1_3_3 <= reduce_or(cat(sim1_14_14, sim1_13_13, (softint1[13..8] & _int_level_n_1_3_3_291)))
    int_level_n_1 <= cat(int_level_n_1_3_3, int_level_n_1_2_2, int_level_n_1_1_1, int_level_n_1_0_0)
    _int_level_n_0_0_0_292 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])) & (~(((pil0[3] & pil0[2]) & pil0[1]) | ((pil0[3] & pil0[2]) & pil0[0]))))
    _int_level_n_0_0_0_293 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])) & (~((pil0[3] & pil0[2]) | ((pil0[3] & pil0[1]) & pil0[0]))))
    _int_level_n_0_0_0_294 = (softint0[12] & ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])) & (~(pil0[3] & pil0[2]))))
    _int_level_n_0_0_0_295 = ((softint0[11] & _int_level_n_0_0_0_293) & (~reduce_or(cat(sim0_13_13, _int_level_n_0_0_0_294))))
    _int_level_n_0_0_0_296 = ((sim0_14_14 | ((softint0[13] & _int_level_n_0_0_0_292) & (~sim0_13_13))) | _int_level_n_0_0_0_295)
    _int_level_n_0_0_0_297 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])) & (~(((pil0[3] & pil0[2]) | (pil0[3] & pil0[1])) | (pil0[3] & pil0[0]))))
    _int_level_n_0_0_0_298 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])) & (~((pil0[3] & pil0[2]) | (pil0[3] & pil0[1]))))
    _int_level_n_0_0_0_299 = ((softint0[9] & _int_level_n_0_0_0_297) & (~reduce_or(cat(sim0_13_13, _int_level_n_0_0_0_294, (softint0[10] & _int_level_n_0_0_0_298)))))
    _int_level_n_0_0_0_300 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])) & (~(pil0[3] | ((pil0[2] & pil0[1]) & pil0[0]))))
    _int_level_n_0_0_0_301 = cat(
      sim0_13_13, _int_level_n_0_0_0_294, (softint0[10] & _int_level_n_0_0_0_298),
      (softint0[8] & ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])) & (~pil0[3])))
    )
    _int_level_n_0_0_0_302 = ((_int_level_n_0_0_0_296 | _int_level_n_0_0_0_299) | ((softint0[7] & _int_level_n_0_0_0_300) & (~reduce_or(_int_level_n_0_0_0_301))))
    _int_level_n_0_0_0_303 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])) & (~((pil0[3] | (pil0[2] & pil0[1])) | (pil0[2] & pil0[0]))))
    _int_level_n_0_0_0_304 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])) & (~(pil0[3] | (pil0[2] & pil0[1]))))
    _int_level_n_0_0_0_305 = cat(
      sim0_13_13, _int_level_n_0_0_0_294, (softint0[10] & _int_level_n_0_0_0_298),
      (softint0[8] & ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])) & (~pil0[3]))),
      (softint0[6] & _int_level_n_0_0_0_304)
    )
    _int_level_n_0_0_0_306 = (_int_level_n_0_0_0_302 | ((softint0[5] & _int_level_n_0_0_0_303) & (~reduce_or(_int_level_n_0_0_0_305))))
    _int_level_n_0_0_0_307 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])) & (~((pil0[3] | pil0[2]) | (pil0[1] & pil0[0]))))
    _int_level_n_0_0_0_308 = (softint0[4] & ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])) & (~(pil0[3] | pil0[2]))))
    _int_level_n_0_0_0_309 = cat(
      sim0_13_13, _int_level_n_0_0_0_294, (softint0[10] & _int_level_n_0_0_0_298),
      (softint0[8] & ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])) & (~pil0[3]))),
      (softint0[6] & _int_level_n_0_0_0_304), _int_level_n_0_0_0_308
    )
    _int_level_n_0_0_0_310 = (_int_level_n_0_0_0_306 | ((softint0[3] & _int_level_n_0_0_0_307) & (~reduce_or(_int_level_n_0_0_0_309))))
    _int_level_n_0_0_0_311 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])) & (~(((pil0[3] | pil0[2]) | pil0[1]) | pil0[0])))
    _int_level_n_0_0_0_312 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])) & (~((pil0[3] | pil0[2]) | pil0[1])))
    _int_level_n_0_0_0_313 = cat(
      sim0_13_13, _int_level_n_0_0_0_294, (softint0[10] & _int_level_n_0_0_0_298),
      (softint0[8] & ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])) & (~pil0[3]))),
      (softint0[6] & _int_level_n_0_0_0_304), _int_level_n_0_0_0_308,
      (softint0[2] & _int_level_n_0_0_0_312)
    )
    int_level_n_0_0_0 <= (_int_level_n_0_0_0_310 | ((softint0[1] & _int_level_n_0_0_0_311) & (~reduce_or(_int_level_n_0_0_0_313))))
    _int_level_n_0_1_1_314 = cat(
      (~((pil0[3] & pil0[2]) | ((pil0[3] & pil0[1]) & pil0[0]))),
      (~((pil0[3] & pil0[2]) | (pil0[3] & pil0[1])))
    )
    _int_level_n_0_1_1_315 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])).replicate(2) & _int_level_n_0_1_1_314)
    _int_level_n_0_1_1_316 = cat(
      (~(((pil0[3] & pil0[2]) & pil0[1]) | ((pil0[3] & pil0[2]) & pil0[0]))), (~(pil0[3] & pil0[2]))
    )
    _int_level_n_0_1_1_317 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])).replicate(2) & _int_level_n_0_1_1_316)
    _int_level_n_0_1_1_318 = (reduce_or((softint0[11..10] & _int_level_n_0_1_1_315)) & (~reduce_or((softint0[13..12] & _int_level_n_0_1_1_317))))
    _int_level_n_0_1_1_319 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])).replicate(2) & cat((~(pil0[3] | ((pil0[2] & pil0[1]) & pil0[0]))), (~(pil0[3] | (pil0[2] & pil0[1])))))
    _int_level_n_0_1_1_320 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])).replicate(2) & cat((~(((pil0[3] & pil0[2]) | (pil0[3] & pil0[1])) | (pil0[3] & pil0[0]))), (~pil0[3])))
    _int_level_n_0_1_1_321 = reduce_or(cat((softint0[13..12] & _int_level_n_0_1_1_317), (softint0[9..8] & _int_level_n_0_1_1_320)))
    _int_level_n_0_1_1_322 = ((reduce_or(cat(sim0_14_14, sim0_13_13)) | _int_level_n_0_1_1_318) | (reduce_or((softint0[7..6] & _int_level_n_0_1_1_319)) & (~_int_level_n_0_1_1_321)))
    _int_level_n_0_1_1_323 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])).replicate(2) & cat((~((pil0[3] | pil0[2]) | (pil0[1] & pil0[0]))), (~((pil0[3] | pil0[2]) | pil0[1]))))
    _int_level_n_0_1_1_324 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])).replicate(2) & cat((~((pil0[3] | (pil0[2] & pil0[1])) | (pil0[2] & pil0[0]))), (~(pil0[3] | pil0[2]))))
    _int_level_n_0_1_1_325 = cat(
      (softint0[13..12] & _int_level_n_0_1_1_317), (softint0[9..8] & _int_level_n_0_1_1_320),
      (softint0[5..4] & _int_level_n_0_1_1_324)
    )
    int_level_n_0_1_1 <= (_int_level_n_0_1_1_322 | (reduce_or((softint0[3..2] & _int_level_n_0_1_1_323)) & (~reduce_or(_int_level_n_0_1_1_325))))
    _int_level_n_0_2_2_326 = cat(
      (~(pil0[3] | ((pil0[2] & pil0[1]) & pil0[0]))), (~(pil0[3] | (pil0[2] & pil0[1]))),
      (~((pil0[3] | (pil0[2] & pil0[1])) | (pil0[2] & pil0[0]))), (~(pil0[3] | pil0[2]))
    )
    _int_level_n_0_2_2_327 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])).replicate(4) & _int_level_n_0_2_2_326)
    _int_level_n_0_2_2_328 = cat(
      (~((pil0[3] & pil0[2]) | ((pil0[3] & pil0[1]) & pil0[0]))),
      (~((pil0[3] & pil0[2]) | (pil0[3] & pil0[1]))),
      (~(((pil0[3] & pil0[2]) | (pil0[3] & pil0[1])) | (pil0[3] & pil0[0]))), (~pil0[3])
    )
    _int_level_n_0_2_2_329 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])).replicate(4) & _int_level_n_0_2_2_328)
    _int_level_n_0_2_2_330 = (reduce_or((softint0[7..4] & _int_level_n_0_2_2_327)) & (~reduce_or((softint0[11..8] & _int_level_n_0_2_2_329))))
    int_level_n_0_2_2 <= (reduce_or(cat(sim0_14_14, sim0_13_13, (softint0[13..12] & _int_level_n_0_1_1_317))) | _int_level_n_0_2_2_330)
    _int_level_n_0_3_3_331 = cat(
      (~(((pil0[3] & pil0[2]) & pil0[1]) | ((pil0[3] & pil0[2]) & pil0[0]))), (~(pil0[3] & pil0[2])),
      (~((pil0[3] & pil0[2]) | ((pil0[3] & pil0[1]) & pil0[0]))),
      (~((pil0[3] & pil0[2]) | (pil0[3] & pil0[1]))),
      (~(((pil0[3] & pil0[2]) | (pil0[3] & pil0[1])) | (pil0[3] & pil0[0]))), (~pil0[3])
    )
    _int_level_n_0_3_3_332 = ((((~hpstate_hpriv[0]) & pstate_ie[0]) & (~trap_taken3[0])).replicate(6) & _int_level_n_0_3_3_331)
    int_level_n_0_3_3 <= reduce_or(cat(sim0_14_14, sim0_13_13, (softint0[13..8] & _int_level_n_0_3_3_332)))
    int_level_n_0 <= cat(int_level_n_0_3_3, int_level_n_0_2_2, int_level_n_0_1_1, int_level_n_0_0_0)
    tccd_in_0_0 <= ((tic_compare[5] & (tic_compare[1..0] == lit(0, width: 2))) & cel_tccd)
    tccd_in_1_1 <= ((tic_compare[5] & (tic_compare[1..0] == lit(1, width: 2))) & cel_tccd)
    tccd_in_2_2 <= ((tic_compare[5] & (tic_compare[1..0] == lit(2, width: 2))) & cel_tccd)
    tccd_in_3_3 <= ((tic_compare[5] & (tic_compare[1..0] == lit(3, width: 2))) & cel_tccd)
    tccd_in <= cat(tccd_in_3_3, tccd_in_2_2, tccd_in_1_1, tccd_in_0_0)
    tcud_in_0_0 <= ((tic_compare[5] & (tic_compare[1..0] == lit(0, width: 2))) & cel_tcud)
    tcud_in_1_1 <= ((tic_compare[5] & (tic_compare[1..0] == lit(1, width: 2))) & cel_tcud)
    tcud_in_2_2 <= ((tic_compare[5] & (tic_compare[1..0] == lit(2, width: 2))) & cel_tcud)
    tcud_in_3_3 <= ((tic_compare[5] & (tic_compare[1..0] == lit(3, width: 2))) & cel_tcud)
    tcud_in <= cat(tcud_in_3_3, tcud_in_2_2, tcud_in_1_1, tcud_in_0_0)
    trl_tba_sel_0_0 <= (thread_sel[3] | thread_sel[1])
    trl_tba_sel_1_1 <= (thread_sel[3] | thread_sel[2])
    trl_tba_sel_2_2 <= ((reduce_or((thread_sel & hpstate_hpriv)) | other_trap) | reset_trap)
    trl_tba_sel <= cat(trl_tba_sel_2_2, trl_tba_sel_1_1, trl_tba_sel_0_0)
  end
end
