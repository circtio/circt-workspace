# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_ftu_agc_ctl.v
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

# design/sys/iop/spc/ifu/rtl/ifu_ftu_agc_ctl.v:35 (fixed configuration)
class IfuFtuAgcCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_ftu_agc_ctl"
  end

  input :tcu_se_scancollar_out
  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tlu_trap_pc_0_valid
  input :tlu_retry, width: 2
  input :tlu_ceter_pscce, width: 8
  input :tlu_trap_pc_1_valid
  input :tlu_ifu_invalidate, width: 2
  input :tlu_trap_0_tid, width: 2
  input :tlu_trap_1_tid, width: 2
  input :spc_core_running_status, width: 8
  input :mbi_wdata, width: 8
  input :mbi_addr, width: 3
  input :mbi_cmpsel, width: 3
  input :mbi_run
  input :mbi_icv_write_en
  input :tlu_flush_ifu, width: 8
  input :tlu_ifu_hpstate_hpriv, width: 8
  input :tlu_ifu_pstate_priv, width: 8
  input :tlu_cerer_ittp
  input :tlu_cerer_itdp
  input :tlu_cerer_ittm
  input :tlu_cerer_icl2c
  input :tlu_cerer_icl2u
  input :tlu_cerer_icl2nd
  input :tlu_cerer_icvp
  input :tlu_cerer_ictp
  input :tlu_cerer_ictm
  input :tlb_nfo
  input :agd_va_hole_excp_f
  input :agd_itlb_valid_f, width: 8
  input :agd_itlb_valid_dupl_f, width: 8
  input :asi_ith_det_req
  input :asi_vl_arr_data, width: 2
  input :ftp_asi_tg_wr_req_hold
  input :ftp_itlb_cam_vld_f
  input :asi_addr_bf, width: 4
  input :asi_way_bf, width: 3
  input :ifu_agd_pc_f, width: 46
  input :agd_thr0_pc_4_2_f, width: 3
  input :agd_thr1_pc_4_2_f, width: 3
  input :agd_thr2_pc_4_2_f, width: 3
  input :agd_thr3_pc_4_2_f, width: 3
  input :agd_thr4_pc_4_2_f, width: 3
  input :agd_thr5_pc_4_2_f, width: 3
  input :agd_thr6_pc_4_2_f, width: 3
  input :agd_thr7_pc_4_2_f, width: 3
  input :dec_load_flush_w, width: 2
  input :itc_bypass_bf
  input :itc_real_bf
  input :itc_demap_next
  input :ftp_curr_fetch_thr_f, width: 8
  input :ftp_fetch_thr_q_f, width: 8
  input :ftp_fill_req_q_bf
  input :ftp_any_thr_clken
  input :err_w0_8b_parity_f, width: 4
  input :err_w1_8b_parity_f, width: 4
  input :err_w2_8b_parity_f, width: 4
  input :err_w3_8b_parity_f, width: 4
  input :err_w4_8b_parity_f, width: 4
  input :err_w5_8b_parity_f, width: 4
  input :err_w6_8b_parity_f, width: 4
  input :err_w7_8b_parity_f, width: 4
  input :tsm_thr0_ignore_by_pass
  input :tsm_thr1_ignore_by_pass
  input :tsm_thr2_ignore_by_pass
  input :tsm_thr3_ignore_by_pass
  input :tsm_thr4_ignore_by_pass
  input :tsm_thr5_ignore_by_pass
  input :tsm_thr6_ignore_by_pass
  input :tsm_thr7_ignore_by_pass
  input :tsm_thr0_no_new_miss
  input :tsm_thr1_no_new_miss
  input :tsm_thr2_no_new_miss
  input :tsm_thr3_no_new_miss
  input :tsm_thr4_no_new_miss
  input :tsm_thr5_no_new_miss
  input :tsm_thr6_no_new_miss
  input :tsm_thr7_no_new_miss
  input :cmu_any_data_ready
  input :cmu_any_un_cacheable
  input :cmu_l2_err, width: 2
  input :cmu_l2miss
  input :cmu_thr0_data_ready
  input :cmu_thr1_data_ready
  input :cmu_thr2_data_ready
  input :cmu_thr3_data_ready
  input :cmu_thr4_data_ready
  input :cmu_thr5_data_ready
  input :cmu_thr6_data_ready
  input :cmu_thr7_data_ready
  input :cmu_fill_wrway, width: 3
  input :cmu_icache_invalidate
  input :cmu_evic_invalidate
  input :cmu_icache_invalidate_way, width: 3
  input :cmu_icache_inv_way1, width: 3
  input :fill_paddr_bit_5
  input :inv_paddr_bit_5
  input :ftu_paddr_unq_39
  input :cmu_instr_v, width: 4
  input :dec_br_taken_e, width: 2
  input :dec_valid_e, width: 2
  input :ftp_tid0_e, width: 2
  input :ftp_tid1_e, width: 2
  input :ftp_fetch_v_f
  input :itb_chit_c
  input :itb_cam_hit_c
  input :itb_tte_p_c
  input :itb_itb_mhit_c
  input :itb_tte_tag_parity
  input :itb_tte_data_parity
  input :itb_icd_waysel_c, width: 8
  input :lsu_ifu_tid_w, width: 3
  input :lsu_ifu_wr_p0ctxt
  input :lsu_ifu_wr_p1ctxt
  input :lsu_ifu_no_miss, width: 8
  input :lsu_ic_enable, width: 8
  input :cmu_inval_ack, width: 8
  input :ftp_asi_mbist_access_bf
  input :itd_prty_256m
  input :itd_prty_4m
  input :itd_prty_64k
  input :itd_prty_8k
  input :itd_prty_ctxt0
  input :itd_prty_ctxt1
  input :tlb_pgsize, width: 3
  input :tlb_context0_hit
  output :ftu_buffer_wr_en_f, width: 8
  output :agc_itb_tag_perr_c
  output :agc_vl_data_c, width: 2
  output :agc_asi_sel_word_c, width: 4
  output :agc_sel_tg_data_f, width: 8
  output :agc_word_en_bf, width: 8
  output :agc_by_pass_update_lru_bf, width: 8
  output :agc_invalidation_req_ff, width: 8
  output :agc_any_invalidation_req_f
  output :agc_thr0_sf_valid_f
  output :agc_thr1_sf_valid_f
  output :agc_thr2_sf_valid_f
  output :agc_thr3_sf_valid_f
  output :agc_thr4_sf_valid_f
  output :agc_thr5_sf_valid_f
  output :agc_thr6_sf_valid_f
  output :agc_thr7_sf_valid_f
  output :agc_thr0_micro_flush_unq_c
  output :agc_thr1_micro_flush_unq_c
  output :agc_thr2_micro_flush_unq_c
  output :agc_thr3_micro_flush_unq_c
  output :agc_thr4_micro_flush_unq_c
  output :agc_thr5_micro_flush_unq_c
  output :agc_thr6_micro_flush_unq_c
  output :agc_thr7_micro_flush_unq_c
  output :agc_thr0_err_detect_c
  output :agc_thr1_err_detect_c
  output :agc_thr2_err_detect_c
  output :agc_thr3_err_detect_c
  output :agc_thr4_err_detect_c
  output :agc_thr5_err_detect_c
  output :agc_thr6_err_detect_c
  output :agc_thr7_err_detect_c
  output :agc_thr0_cmiss_stm_c
  output :agc_thr1_cmiss_stm_c
  output :agc_thr2_cmiss_stm_c
  output :agc_thr3_cmiss_stm_c
  output :agc_thr4_cmiss_stm_c
  output :agc_thr5_cmiss_stm_c
  output :agc_thr6_cmiss_stm_c
  output :agc_thr7_cmiss_stm_c
  output :ftu_agc_thr0_cmiss_c
  output :ftu_agc_thr1_cmiss_c
  output :ftu_agc_thr2_cmiss_c
  output :ftu_agc_thr3_cmiss_c
  output :ftu_agc_thr4_cmiss_c
  output :ftu_agc_thr5_cmiss_c
  output :ftu_agc_thr6_cmiss_c
  output :ftu_agc_thr7_cmiss_c
  output :ftu_thr0_inv_req_c
  output :ftu_thr1_inv_req_c
  output :ftu_thr2_inv_req_c
  output :ftu_thr3_inv_req_c
  output :ftu_thr4_inv_req_c
  output :ftu_thr5_inv_req_c
  output :ftu_thr6_inv_req_c
  output :ftu_thr7_inv_req_c
  output :ifu_ibuffer_write_c, width: 8
  output :ftu_fetch_thr_c, width: 8
  output :ftu_instr_sf_valid_c
  output :ftu_excp_way_d, width: 3
  output :ftu_excp_tid_d, width: 3
  output :ftu_excp_way_valid_d
  output :agc_fill_wrway_bf, width: 3
  output :agc_sel_inv_index, width: 4
  output :agc_thr0_lsu_no_ic_miss
  output :agc_thr1_lsu_no_ic_miss
  output :agc_thr2_lsu_no_ic_miss
  output :agc_thr3_lsu_no_ic_miss
  output :agc_thr4_lsu_no_ic_miss
  output :agc_thr5_lsu_no_ic_miss
  output :agc_thr6_lsu_no_ic_miss
  output :agc_thr7_lsu_no_ic_miss
  output :agc_thr0_itb_miss_c
  output :agc_thr1_itb_miss_c
  output :agc_thr2_itb_miss_c
  output :agc_thr3_itb_miss_c
  output :agc_thr4_itb_miss_c
  output :agc_thr5_itb_miss_c
  output :agc_thr6_itb_miss_c
  output :agc_thr7_itb_miss_c
  output :ftu_ic_no_err_c
  output :ftu_bus_0_is_first
  output :ftu_bus_1_is_first
  output :ftu_bus_2_is_first
  output :ftu_bus_3_is_first
  output :ftu_instr_valid_c, width: 4
  output :ftu_exception_valid_c
  output :ftu_instr_exceptions_c, width: 5
  output :agc_thr0_pcf_sel_bf, width: 4
  output :agc_thr1_pcf_sel_bf, width: 4
  output :agc_thr2_pcf_sel_bf, width: 4
  output :agc_thr3_pcf_sel_bf, width: 4
  output :agc_thr4_pcf_sel_bf, width: 4
  output :agc_thr5_pcf_sel_bf, width: 4
  output :agc_thr6_pcf_sel_bf, width: 4
  output :agc_thr7_pcf_sel_bf, width: 4
  output :agc_thr0_pcf_sel_last_bf, width: 2
  output :agc_thr1_pcf_sel_last_bf, width: 2
  output :agc_thr2_pcf_sel_last_bf, width: 2
  output :agc_thr3_pcf_sel_last_bf, width: 2
  output :agc_thr4_pcf_sel_last_bf, width: 2
  output :agc_thr5_pcf_sel_last_bf, width: 2
  output :agc_thr6_pcf_sel_last_bf, width: 2
  output :agc_thr7_pcf_sel_last_bf, width: 2
  output :agc_icv_wr_req_bf
  output :agc_icv_wrdata_bf, width: 32
  output :agc_icv_wren_bf, width: 32
  output :ftu_thr0_redirect_bf
  output :ftu_thr1_redirect_bf
  output :ftu_thr2_redirect_bf
  output :ftu_thr3_redirect_bf
  output :ftu_thr4_redirect_bf
  output :ftu_thr5_redirect_bf
  output :ftu_thr6_redirect_bf
  output :ftu_thr7_redirect_bf
  output :ftu_ibu_redirect_bf, width: 8
  output :agc_thr0_tlu_redirect_bf
  output :agc_thr1_tlu_redirect_bf
  output :agc_thr2_tlu_redirect_bf
  output :agc_thr3_tlu_redirect_bf
  output :agc_thr4_tlu_redirect_bf
  output :agc_thr5_tlu_redirect_bf
  output :agc_thr6_tlu_redirect_bf
  output :agc_thr7_tlu_redirect_bf
  output :agc_kill_fetch_cv_c
  output :agc_pc_sel_for_c, width: 4
  output :agc_instr_bp_sel_c, width: 3
  output :agc_thr0_byp_incr_bit5
  output :agc_thr1_byp_incr_bit5
  output :agc_thr2_byp_incr_bit5
  output :agc_thr3_byp_incr_bit5
  output :agc_thr4_byp_incr_bit5
  output :agc_thr5_byp_incr_bit5
  output :agc_thr6_byp_incr_bit5
  output :agc_thr7_byp_incr_bit5
  output :agc_thr0_byp_pc_update_bf, width: 3
  output :agc_thr1_byp_pc_update_bf, width: 3
  output :agc_thr2_byp_pc_update_bf, width: 3
  output :agc_thr3_byp_pc_update_bf, width: 3
  output :agc_thr4_byp_pc_update_bf, width: 3
  output :agc_thr5_byp_pc_update_bf, width: 3
  output :agc_thr6_byp_pc_update_bf, width: 3
  output :agc_thr7_byp_pc_update_bf, width: 3
  output :agc_thr0_cntx_0_sel, width: 2
  output :agc_thr0_cntx_1_sel, width: 2
  output :agc_thr1_cntx_0_sel, width: 2
  output :agc_thr1_cntx_1_sel, width: 2
  output :agc_thr2_cntx_0_sel, width: 2
  output :agc_thr2_cntx_1_sel, width: 2
  output :agc_thr3_cntx_0_sel, width: 2
  output :agc_thr3_cntx_1_sel, width: 2
  output :agc_thr4_cntx_0_sel, width: 2
  output :agc_thr4_cntx_1_sel, width: 2
  output :agc_thr5_cntx_0_sel, width: 2
  output :agc_thr5_cntx_1_sel, width: 2
  output :agc_thr6_cntx_0_sel, width: 2
  output :agc_thr6_cntx_1_sel, width: 2
  output :agc_thr7_cntx_0_sel, width: 2
  output :agc_thr7_cntx_1_sel, width: 2
  output :agc_thr0_cntx_0_sel_ff
  output :agc_thr0_cntx_1_sel_ff
  output :agc_thr1_cntx_0_sel_ff
  output :agc_thr1_cntx_1_sel_ff
  output :agc_thr2_cntx_0_sel_ff
  output :agc_thr2_cntx_1_sel_ff
  output :agc_thr3_cntx_0_sel_ff
  output :agc_thr3_cntx_1_sel_ff
  output :agc_thr4_cntx_0_sel_ff
  output :agc_thr4_cntx_1_sel_ff
  output :agc_thr5_cntx_0_sel_ff
  output :agc_thr5_cntx_1_sel_ff
  output :agc_thr6_cntx_0_sel_ff
  output :agc_thr6_cntx_1_sel_ff
  output :agc_thr7_cntx_0_sel_ff
  output :agc_thr7_cntx_1_sel_ff
  output :ftu_mbi_tlb_cam_hit
  output :ftu_mbi_tlb_ctxt0_hit
  output :ftu_mbi_tlb_cam_mhit
  output :scan_out

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :l1clk
  wire :l1clk_pm1
  wire :l1clk_out
  wire :thr0_first_level_sel_bf
  wire :thr0_trap_pcaddr_is_valid_bf
  wire :thr0_lsu_sync_bf
  wire :thr0_replay_pc
  wire :last_fetch_was_thr0_bf
  wire :agc_by_pass_valid_bf
  wire :agc_by_pass_sel_bf, width: 8
  wire :thr0_br_misp_f
  wire :thr0_matches_curr_f
  wire :agc_thr0_br_misp_f
  wire :thr1_first_level_sel_bf
  wire :thr1_trap_pcaddr_is_valid_bf
  wire :thr1_lsu_sync_bf
  wire :thr1_replay_pc
  wire :last_fetch_was_thr1_bf
  wire :thr1_br_misp_f
  wire :thr1_matches_curr_f
  wire :agc_thr1_br_misp_f
  wire :thr2_first_level_sel_bf
  wire :thr2_trap_pcaddr_is_valid_bf
  wire :thr2_lsu_sync_bf
  wire :thr2_replay_pc
  wire :last_fetch_was_thr2_bf
  wire :thr2_br_misp_f
  wire :thr2_matches_curr_f
  wire :agc_thr2_br_misp_f
  wire :thr3_first_level_sel_bf
  wire :thr3_trap_pcaddr_is_valid_bf
  wire :thr3_lsu_sync_bf
  wire :thr3_replay_pc
  wire :last_fetch_was_thr3_bf
  wire :thr3_br_misp_f
  wire :thr3_matches_curr_f
  wire :agc_thr3_br_misp_f
  wire :thr4_first_level_sel_bf
  wire :thr4_trap_pcaddr_is_valid_bf
  wire :thr4_lsu_sync_bf
  wire :thr4_replay_pc
  wire :last_fetch_was_thr4_bf
  wire :thr4_br_misp_f
  wire :thr4_matches_curr_f
  wire :agc_thr4_br_misp_f
  wire :thr5_first_level_sel_bf
  wire :thr5_trap_pcaddr_is_valid_bf
  wire :thr5_lsu_sync_bf
  wire :thr5_replay_pc
  wire :last_fetch_was_thr5_bf
  wire :thr5_br_misp_f
  wire :thr5_matches_curr_f
  wire :agc_thr5_br_misp_f
  wire :thr6_first_level_sel_bf
  wire :thr6_trap_pcaddr_is_valid_bf
  wire :thr6_lsu_sync_bf
  wire :thr6_replay_pc
  wire :last_fetch_was_thr6_bf
  wire :thr6_br_misp_f
  wire :thr6_matches_curr_f
  wire :agc_thr6_br_misp_f
  wire :thr7_first_level_sel_bf
  wire :thr7_trap_pcaddr_is_valid_bf
  wire :thr7_lsu_sync_bf
  wire :thr7_replay_pc
  wire :last_fetch_was_thr7_bf
  wire :thr7_br_misp_f
  wire :thr7_matches_curr_f
  wire :agc_thr7_br_misp_f
  wire :trap_thread_g0, width: 4
  wire :trap_thread_g1, width: 4
  wire :thr0_sf_is_valid_bf
  wire :thr1_sf_is_valid_bf
  wire :thr2_sf_is_valid_bf
  wire :thr3_sf_is_valid_bf
  wire :thr4_sf_is_valid_bf
  wire :thr5_sf_is_valid_bf
  wire :thr6_sf_is_valid_bf
  wire :thr7_sf_is_valid_bf
  wire :load_flush_w, width: 8
  wire :tid_dec_w, width: 8
  wire :tlu_ceter_pscce_reg_scanin
  wire :tlu_ceter_pscce_reg_scanout
  wire :ceter_pscce_ff, width: 8
  wire :br_misp_data_reg_scanin
  wire :br_misp_data_reg_scanout
  wire :tid1_m, width: 2
  wire :tid0_m, width: 2
  wire :agc_br_taken_m, width: 2
  wire :agc_valid_m, width: 2
  wire :br_taken_ff, width: 2
  wire :br_taken_dup_ff, width: 2
  wire :agc_br_taken_dup_m, width: 2
  wire :agc_valid_dup_m, width: 2
  wire :br_misp_data_dup_reg_scanin
  wire :br_misp_data_dup_reg_scanout
  wire :tid1_dup_m, width: 2
  wire :tid0_dup_m, width: 2
  wire :tid1_dup_b, width: 2
  wire :tid0_dup_b, width: 2
  wire :next_tid_dec_b, width: 8
  wire :tid_dec_w_reg_scanin
  wire :tid_dec_w_reg_scanout
  wire :curr_fetch_thr_c_reg_scanin
  wire :curr_fetch_thr_c_reg_scanout
  wire :curr_fetch_thr_c, width: 8
  wire :cms_curr_fetch_thr_c_reg_scanin
  wire :cms_curr_fetch_thr_c_reg_scanout
  wire :cms_curr_fetch_thr_c, width: 8
  wire :thr0_matches_curr_c
  wire :thr1_matches_curr_c
  wire :thr2_matches_curr_c
  wire :thr3_matches_curr_c
  wire :thr4_matches_curr_c
  wire :thr5_matches_curr_c
  wire :thr6_matches_curr_c
  wire :thr7_matches_curr_c
  wire :set_thr0_sf_valid_bf
  wire :agc_thr0_reset_sf_c
  wire :sf_valid_c
  wire :reset_thr0_sf_valid_bf
  wire :invalidation_req_f
  wire :agc_by_pass_sel_f, width: 8
  wire :agc_by_pass_valid_f
  wire :tlu_flush_ifu_f, width: 8
  wire :hold_thr0_sf_valid_bf
  wire :next_thr0_sf_valid_bf
  wire :thr0_sf_valid_f
  wire :set_thr1_sf_valid_bf
  wire :agc_thr1_reset_sf_c
  wire :reset_thr1_sf_valid_bf
  wire :hold_thr1_sf_valid_bf
  wire :next_thr1_sf_valid_bf
  wire :thr1_sf_valid_f
  wire :set_thr2_sf_valid_bf
  wire :agc_thr2_reset_sf_c
  wire :reset_thr2_sf_valid_bf
  wire :hold_thr2_sf_valid_bf
  wire :next_thr2_sf_valid_bf
  wire :thr2_sf_valid_f
  wire :set_thr3_sf_valid_bf
  wire :agc_thr3_reset_sf_c
  wire :reset_thr3_sf_valid_bf
  wire :hold_thr3_sf_valid_bf
  wire :next_thr3_sf_valid_bf
  wire :thr3_sf_valid_f
  wire :set_thr4_sf_valid_bf
  wire :agc_thr4_reset_sf_c
  wire :reset_thr4_sf_valid_bf
  wire :hold_thr4_sf_valid_bf
  wire :next_thr4_sf_valid_bf
  wire :thr4_sf_valid_f
  wire :set_thr5_sf_valid_bf
  wire :agc_thr5_reset_sf_c
  wire :reset_thr5_sf_valid_bf
  wire :hold_thr5_sf_valid_bf
  wire :next_thr5_sf_valid_bf
  wire :thr5_sf_valid_f
  wire :set_thr6_sf_valid_bf
  wire :agc_thr6_reset_sf_c
  wire :reset_thr6_sf_valid_bf
  wire :hold_thr6_sf_valid_bf
  wire :next_thr6_sf_valid_bf
  wire :thr6_sf_valid_f
  wire :set_thr7_sf_valid_bf
  wire :agc_thr7_reset_sf_c
  wire :reset_thr7_sf_valid_bf
  wire :hold_thr7_sf_valid_bf
  wire :next_thr7_sf_valid_bf
  wire :thr7_sf_valid_f
  wire :sf_valid_reg_scanin
  wire :sf_valid_reg_scanout
  wire :sf_valid_dup_reg_scanin
  wire :sf_valid_dup_reg_scanout
  wire :instr_sf_valid_f
  wire :sf_valid_by_pass_bf
  wire :sf_valid_by_pass_f_reg_scanin
  wire :sf_valid_by_pass_f_reg_scanout
  wire :sf_valid_by_pass_f
  wire :sf_valid_by_pass_c_reg_scanin
  wire :sf_valid_by_pass_c_reg_scanout
  wire :sf_valid_by_pass_c
  wire :sf_v_c_scanin
  wire :sf_v_c_scanout
  wire :instr_sf_valid_c
  wire :set_thr0_unc_valid_bf
  wire :thr0_unc_is_valid
  wire :reset_thr0_unc_valid_bf
  wire :hold_thr0_unc_valid_bf
  wire :next_thr0_unc_valid_bf
  wire :thr0_unc_valid_f
  wire :set_thr1_unc_valid_bf
  wire :thr1_unc_is_valid
  wire :reset_thr1_unc_valid_bf
  wire :hold_thr1_unc_valid_bf
  wire :next_thr1_unc_valid_bf
  wire :thr1_unc_valid_f
  wire :set_thr2_unc_valid_bf
  wire :thr2_unc_is_valid
  wire :reset_thr2_unc_valid_bf
  wire :hold_thr2_unc_valid_bf
  wire :next_thr2_unc_valid_bf
  wire :thr2_unc_valid_f
  wire :set_thr3_unc_valid_bf
  wire :thr3_unc_is_valid
  wire :reset_thr3_unc_valid_bf
  wire :hold_thr3_unc_valid_bf
  wire :next_thr3_unc_valid_bf
  wire :thr3_unc_valid_f
  wire :set_thr4_unc_valid_bf
  wire :thr4_unc_is_valid
  wire :reset_thr4_unc_valid_bf
  wire :hold_thr4_unc_valid_bf
  wire :next_thr4_unc_valid_bf
  wire :thr4_unc_valid_f
  wire :set_thr5_unc_valid_bf
  wire :thr5_unc_is_valid
  wire :reset_thr5_unc_valid_bf
  wire :hold_thr5_unc_valid_bf
  wire :next_thr5_unc_valid_bf
  wire :thr5_unc_valid_f
  wire :set_thr6_unc_valid_bf
  wire :thr6_unc_is_valid
  wire :reset_thr6_unc_valid_bf
  wire :hold_thr6_unc_valid_bf
  wire :next_thr6_unc_valid_bf
  wire :thr6_unc_valid_f
  wire :set_thr7_unc_valid_bf
  wire :thr7_unc_is_valid
  wire :reset_thr7_unc_valid_bf
  wire :hold_thr7_unc_valid_bf
  wire :next_thr7_unc_valid_bf
  wire :thr7_unc_valid_f
  wire :unc_valid_reg_scanin
  wire :unc_valid_reg_scanout
  wire :thr0_by_pass_pc_incr_bit5
  wire :thr0_by_pass_inc_pc_bf, width: 3
  wire :thr0_pc_f_inc_reg_scanin
  wire :thr0_pc_f_inc_reg_scanout
  wire :thr1_by_pass_pc_incr_bit5
  wire :thr1_by_pass_inc_pc_bf, width: 3
  wire :thr1_pc_f_inc_reg_scanin
  wire :thr1_pc_f_inc_reg_scanout
  wire :thr2_by_pass_pc_incr_bit5
  wire :thr2_by_pass_inc_pc_bf, width: 3
  wire :thr2_pc_f_inc_reg_scanin
  wire :thr2_pc_f_inc_reg_scanout
  wire :thr3_by_pass_pc_incr_bit5
  wire :thr3_by_pass_inc_pc_bf, width: 3
  wire :thr3_pc_f_inc_reg_scanin
  wire :thr3_pc_f_inc_reg_scanout
  wire :thr4_by_pass_pc_incr_bit5
  wire :thr4_by_pass_inc_pc_bf, width: 3
  wire :thr4_pc_f_inc_reg_scanin
  wire :thr4_pc_f_inc_reg_scanout
  wire :thr5_by_pass_pc_incr_bit5
  wire :thr5_by_pass_inc_pc_bf, width: 3
  wire :thr5_pc_f_inc_reg_scanin
  wire :thr5_pc_f_inc_reg_scanout
  wire :thr6_by_pass_pc_incr_bit5
  wire :thr6_by_pass_inc_pc_bf, width: 3
  wire :thr6_pc_f_inc_reg_scanin
  wire :thr6_pc_f_inc_reg_scanout
  wire :thr7_by_pass_pc_incr_bit5
  wire :thr7_by_pass_inc_pc_bf, width: 3
  wire :thr7_pc_f_inc_reg_scanin
  wire :thr7_pc_f_inc_reg_scanout
  wire :tlu_flush_ifu_reg_scanin
  wire :tlu_flush_ifu_reg_scanout
  wire :tlu_flush_ifu_d_reg_scanin
  wire :tlu_flush_ifu_d_reg_scanout
  wire :tlu_flush_ifu_f_d, width: 8
  wire :tlu_flush_ifu_f_dd, width: 8
  wire :cms_tlu_flush_ifu_reg_scanin
  wire :cms_tlu_flush_ifu_reg_scanout
  wire :cms_tlu_flush_f, width: 8
  wire :load_flush_reg_scanin
  wire :load_flush_reg_scanout
  wire :load_flush_f, width: 8
  wire :agc_kill_fetch_cv_f
  wire :ftu_thr0_redirect_int_bf
  wire :thr0_sf_kill
  wire :thr0_sf_kill_d
  wire :thr0_br_misp_no_match_f
  wire :thr0_kill_after_invalidation
  wire :thr0_kill_after_invalidation_d
  wire :thr0_exception_valid_kill_c2
  wire :ftu_thr1_redirect_int_bf
  wire :thr1_sf_kill
  wire :thr1_sf_kill_d
  wire :thr1_br_misp_no_match_f
  wire :thr1_kill_after_invalidation
  wire :thr1_kill_after_invalidation_d
  wire :thr1_exception_valid_kill_c2
  wire :ftu_thr2_redirect_int_bf
  wire :thr2_sf_kill
  wire :thr2_sf_kill_d
  wire :thr2_br_misp_no_match_f
  wire :thr2_kill_after_invalidation
  wire :thr2_kill_after_invalidation_d
  wire :thr2_exception_valid_kill_c2
  wire :ftu_thr3_redirect_int_bf
  wire :thr3_sf_kill
  wire :thr3_sf_kill_d
  wire :thr3_br_misp_no_match_f
  wire :thr3_kill_after_invalidation
  wire :thr3_kill_after_invalidation_d
  wire :thr3_exception_valid_kill_c2
  wire :ftu_thr4_redirect_int_bf
  wire :thr4_sf_kill
  wire :thr4_sf_kill_d
  wire :thr4_br_misp_no_match_f
  wire :thr4_kill_after_invalidation
  wire :thr4_kill_after_invalidation_d
  wire :thr4_exception_valid_kill_c2
  wire :ftu_thr5_redirect_int_bf
  wire :thr5_sf_kill
  wire :thr5_sf_kill_d
  wire :thr5_br_misp_no_match_f
  wire :thr5_kill_after_invalidation
  wire :thr5_kill_after_invalidation_d
  wire :thr5_exception_valid_kill_c2
  wire :ftu_thr6_redirect_int_bf
  wire :thr6_sf_kill
  wire :thr6_sf_kill_d
  wire :thr6_br_misp_no_match_f
  wire :thr6_kill_after_invalidation
  wire :thr6_kill_after_invalidation_d
  wire :thr6_exception_valid_kill_c2
  wire :ftu_thr7_redirect_int_bf
  wire :thr7_sf_kill
  wire :thr7_sf_kill_d
  wire :thr7_br_misp_no_match_f
  wire :thr7_kill_after_invalidation
  wire :thr7_kill_after_invalidation_d
  wire :thr7_exception_valid_kill_c2
  wire :next_br_misp_match
  wire :next_br_misp_match_int
  wire :kill_fetch_vc_reg_scanin
  wire :kill_fetch_vc_reg_scanout
  wire :kill_fetch_cv_c_unq
  wire :kill_fetch_vc_2_reg_scanin
  wire :kill_fetch_vc_2_reg_scanout
  wire :kill_fetch_cv_c_unq2
  wire :exception_valid_kill_in
  wire :exception_valid_c
  wire :exception_valid_kill_reg_scanin
  wire :exception_valid_kill_reg_scanout
  wire :exception_valid_kill_c
  wire :exception_valid_kill1_reg_scanin
  wire :exception_valid_kill1_reg_scanout
  wire :exception_valid_kill_int_c
  wire :agc_kill_fetch_cv_int1_c
  wire :agc_kill_fetch_cv_int2_c
  wire :thr0_exception_valid_kill_in
  wire :thr1_exception_valid_kill_in
  wire :thr2_exception_valid_kill_in
  wire :thr3_exception_valid_kill_in
  wire :thr4_exception_valid_kill_in
  wire :thr5_exception_valid_kill_in
  wire :thr6_exception_valid_kill_in
  wire :thr7_exception_valid_kill_in
  wire :thrx_exception_valid_kill_reg_scanin
  wire :thrx_exception_valid_kill_reg_scanout
  wire :thr7_exception_valid_kill_c2_in
  wire :thr6_exception_valid_kill_c2_in
  wire :thr5_exception_valid_kill_c2_in
  wire :thr4_exception_valid_kill_c2_in
  wire :thr3_exception_valid_kill_c2_in
  wire :thr2_exception_valid_kill_c2_in
  wire :thr1_exception_valid_kill_c2_in
  wire :thr0_exception_valid_kill_c2_in
  wire :thr7_exception_valid_kill_c
  wire :thr6_exception_valid_kill_c
  wire :thr5_exception_valid_kill_c
  wire :thr4_exception_valid_kill_c
  wire :thr3_exception_valid_kill_c
  wire :thr2_exception_valid_kill_c
  wire :thr1_exception_valid_kill_c
  wire :thr0_exception_valid_kill_c
  wire :thrx_redirect_reg_scanin
  wire :thrx_redirect_reg_scanout
  wire :ftu_thr7_redirect_part_bf
  wire :ftu_thr6_redirect_part_bf
  wire :ftu_thr5_redirect_part_bf
  wire :ftu_thr4_redirect_part_bf
  wire :ftu_thr3_redirect_part_bf
  wire :ftu_thr2_redirect_part_bf
  wire :ftu_thr1_redirect_part_bf
  wire :ftu_thr0_redirect_part_bf
  wire :thrx_ibu_redirect_reg_scanin
  wire :thrx_ibu_redirect_reg_scanout
  wire :to_ibu_redirect_part_bf, width: 8
  wire :single_thread_active
  wire :other_flushes_in, width: 8
  wire :other_flushes_reg_scanin
  wire :other_flushes_reg_scanout
  wire :other_flushes_del, width: 8
  wire :redirect_ibu_int_bf, width: 8
  wire :next_by_pass_sel_bbf, width: 8
  wire :cmu_fill_byp_thread_reg_scanin
  wire :cmu_fill_byp_thread_reg_scanout
  wire :by_pass_thread_bf_reg_scanin
  wire :by_pass_thread_bf_reg_scanout
  wire :by_pass_thread_bf, width: 8
  wire :by_pass_sel_f_reg_scanin
  wire :by_pass_sel_f_reg_scanout
  wire :by_pass_sel_c_reg_scanin
  wire :by_pass_sel_c_reg_scanout
  wire :by_pass_thread_c, width: 8
  wire :by_pass_thread_f_reg_scanin
  wire :by_pass_thread_f_reg_scanout
  wire :by_pass_thread_f, width: 8
  wire :fetchalid_cnq_reg_scanin
  wire :fetchalid_cnq_reg_scanout
  wire :agc_fetch_v_c_unq
  wire :fetch_v_dup_c_reg_scanin
  wire :fetch_v_dup_c_reg_scanout
  wire :agc_fetch_v_c_dup_unq
  wire :prev_by_pass_at_cycle_1
  wire :agc_cycle_2_by_pass_ok_f
  wire :agc_cycle_3_by_pass_ok_c
  wire :prev_by_pass_at_cycle_2
  wire :agc_cycle_3_by_pass_ok_f
  wire :agc_fetch_v_int_c
  wire :agc_fetch_v_c
  wire :agc_cycle_2_by_pass_ok_bf
  wire :agc_cycle_3_by_pass_ok_bf
  wire :cycle_2_by_pass_f_reg_scanin
  wire :cycle_2_by_pass_f_reg_scanout
  wire :cycle_3_by_pass_f_reg_scanin
  wire :cycle_3_by_pass_f_reg_scanout
  wire :cycle_3_by_pass_c_reg_scanin
  wire :cycle_3_by_pass_c_reg_scanout
  wire :byp_valid_in
  wire :thr0_kill_by_pass_bbf
  wire :thr1_kill_by_pass_bbf
  wire :thr2_kill_by_pass_bbf
  wire :thr3_kill_by_pass_bbf
  wire :thr4_kill_by_pass_bbf
  wire :thr5_kill_by_pass_bbf
  wire :thr6_kill_by_pass_bbf
  wire :thr7_kill_by_pass_bbf
  wire :cmu_any_data_ready_reg_scanin
  wire :cmu_any_data_ready_reg_scanout
  wire :agc_byp_valid
  wire :tsm_thrx_kill_by_pass_reg_scanin
  wire :tsm_thrx_kill_by_pass_reg_scanout
  wire :thr7_kill_by_pass_bf
  wire :thr6_kill_by_pass_bf
  wire :thr5_kill_by_pass_bf
  wire :thr4_kill_by_pass_bf
  wire :thr3_kill_by_pass_bf
  wire :thr2_kill_by_pass_bf
  wire :thr1_kill_by_pass_bf
  wire :thr0_kill_by_pass_bf
  wire :kill2_by_pass_bf
  wire :bypass_thread_killed
  wire :next_by_pass_f_valid
  wire :by_pass_v_f_reg_scanin
  wire :by_pass_v_f_reg_scanout
  wire :agc_by_pass_valid_unq_f
  wire :bypass_thread_redirected_p_f
  wire :bypass_thread_redirected_f
  wire :agc_sel_by_pass_cycle_2_f
  wire :agc_sel_by_pass_cycle_3_c
  wire :agc_by_pass_valid_c
  wire :next_by_pass_c_valid
  wire :by_pass_v_c_reg_scanin
  wire :by_pass_v_c_reg_scanout
  wire :agc_sel_by_pass_cycle_2_int_f
  wire :agc_sel_by_pass_cycle_3_int_c
  wire :agc_bypass_selects, width: 3
  wire :by_pass_valid_instr_bf, width: 4
  wire :by_pass_instr_v_f_reg_scanin
  wire :by_pass_instr_v_f_reg_scanout
  wire :by_pass_valid_instr_f, width: 4
  wire :by_pass_instr_v_c_reg_scanin
  wire :by_pass_instr_v_c_reg_scanout
  wire :by_pass_valid_instr_c, width: 4
  wire :instr_0_v_q_c
  wire :instr_1_v_q_c
  wire :instr_2_v_q_c
  wire :instr_3_v_q_c
  wire :bus_3_is_first_in
  wire :bus_2_is_first_in
  wire :bus_1_is_first_in
  wire :bus_0_is_first_in
  wire :bus_first_reg_scanin
  wire :bus_first_reg_scanout
  wire :exception_valid_int_c
  wire :thr0_byp_bf_kill_sf
  wire :thr0_byp_f_kill_sf
  wire :thr0_byp_c_kill_sf
  wire :thr0_instr_kill_sf
  wire :thr1_byp_bf_kill_sf
  wire :thr1_byp_f_kill_sf
  wire :thr1_byp_c_kill_sf
  wire :thr1_instr_kill_sf
  wire :thr2_byp_bf_kill_sf
  wire :thr2_byp_f_kill_sf
  wire :thr2_byp_c_kill_sf
  wire :thr2_instr_kill_sf
  wire :thr3_byp_bf_kill_sf
  wire :thr3_byp_f_kill_sf
  wire :thr3_byp_c_kill_sf
  wire :thr3_instr_kill_sf
  wire :thr4_byp_bf_kill_sf
  wire :thr4_byp_f_kill_sf
  wire :thr4_byp_c_kill_sf
  wire :thr4_instr_kill_sf
  wire :thr5_byp_bf_kill_sf
  wire :thr5_byp_f_kill_sf
  wire :thr5_byp_c_kill_sf
  wire :thr5_instr_kill_sf
  wire :thr6_byp_bf_kill_sf
  wire :thr6_byp_f_kill_sf
  wire :thr6_byp_c_kill_sf
  wire :thr6_instr_kill_sf
  wire :thr7_byp_bf_kill_sf
  wire :thr7_byp_f_kill_sf
  wire :thr7_byp_c_kill_sf
  wire :thr7_instr_kill_sf
  wire :thrx_sf_kill_reg_scanin
  wire :thrx_sf_kill_reg_scanout
  wire :any_instr_v_q_c
  wire :mbist_data_in_reg_scanin
  wire :mbist_data_in_reg_scanout
  wire :mbi_bist_way_bf, width: 3
  wire :mbi_bist_word_en_bf, width: 3
  wire :mbi_run_bf
  wire :mbi_icv_write_en_bf
  wire :mbi_wdata_bf, width: 8
  wire :agc_data_ready_bf
  wire :agc_cmu_fill_wrway_bf, width: 3
  wire :cmu_fill_wrway_reg_scanin
  wire :cmu_fill_wrway_reg_scanout
  wire :asi_mbist_way_f_reg_scanin
  wire :asi_mbist_way_f_reg_scanout
  wire :agc_asi_mbist_way_f, width: 3
  wire :next_wrway_bbf, width: 8
  wire :vl_data, width: 2
  wire :vl_data_reg_scanin
  wire :vl_data_reg_scanout
  wire :itlb_valid_reg_scanin
  wire :itlb_valid_reg_scanout
  wire :itlb_valid_c, width: 8
  wire :itlb_valid_dupl_reg_scanin
  wire :itlb_valid_dupl_reg_scanout
  wire :itlb_valid_dupl_c, width: 8
  wire :va_hole_excp_extra
  wire :next_va_hole_excp
  wire :agc_itb_bypass_f
  wire :va_hole_excp_c_reg_scanin
  wire :va_hole_excp_c_reg_scanout
  wire :va_hole_excp_c
  wire :inv_ack
  wire :next_inv_way_bbf, width: 8
  wire :next_inv_way1_bbf, width: 8
  wire :asi_way_dec_bf, width: 8
  wire :addr_bit_5_bf_reg_scanin
  wire :addr_bit_5_bf_reg_scanout
  wire :phys_addr_bit_5_bf
  wire :inv_bit_5_bf_reg_scanin
  wire :inv_bit_5_bf_reg_scanout
  wire :inv_addr_bit_5_bf
  wire :inv_or_phys_addr_bit_5_bf
  wire :agc_inv_line_bf
  wire :wrway_bf_reg_scanin
  wire :wrway_bf_reg_scanout
  wire :wrway_bf, width: 8
  wire :inv_way_bf_reg_scanin
  wire :inv_way_bf_reg_scanout
  wire :inv_way_bf, width: 8
  wire :inv_way1_bf_reg_scanin
  wire :inv_way1_bf_reg_scanout
  wire :inv_way1_bf, width: 8
  wire :inv_or_wrway_bf, width: 8
  wire :way1_inv, width: 8
  wire :agc_evic_line_bf
  wire :next_inv_line
  wire :inv_line_bf_reg_scanin
  wire :inv_line_bf_reg_scanout
  wire :evic_line_bf_reg_scanin
  wire :evic_line_bf_reg_scanout
  wire :icv_wrdata, width: 2
  wire :next_data_ready_bbf
  wire :data_ready_bf_reg_scanin
  wire :data_ready_bf_reg_scanout
  wire :l2_cache_miss_in_reg_scanin
  wire :l2_cache_miss_in_reg_scanout
  wire :l1_miss_in
  wire :l2_miss_in
  wire :l2_err_corr_in
  wire :l2_err_ucorr_in
  wire :l2_err_ndata_in
  wire :l1_cache_1_miss
  wire :l2_cache_1_miss
  wire :l2_err_corr_1_ff
  wire :l2_err_ucorr_1_ff
  wire :l2_err_ndata_1_ff
  wire :l2_cache_miss_1_reg_scanin
  wire :l2_cache_miss_1_reg_scanout
  wire :l1_cache_2_miss
  wire :l2_cache_2_miss
  wire :l2_err_corr_2_ff
  wire :l2_err_ucorr_2_ff
  wire :l2_err_ndata_2_ff
  wire :l2_cache_miss_2_reg_scanin
  wire :l2_cache_miss_2_reg_scanout
  wire :l1_cache_3_miss
  wire :l2_cache_3_miss
  wire :l2_err_corr_3_ff
  wire :l2_err_ucorr_3_ff
  wire :l2_err_ndata_3_ff
  wire :precise_en_bp_in
  wire :cerer_icl2c_ff
  wire :cerer_icl2u_ff
  wire :cerer_icl2nd_ff
  wire :l2_ucorr_err_byp_1
  wire :l2_ucorr_err_byp_2
  wire :l2_ucorr_err_byp_3
  wire :l2_ucorr_err
  wire :l2_corr_err_byp_1
  wire :l2_corr_err_byp_2
  wire :l2_corr_err_byp_3
  wire :l2_corr_err
  wire :l2_ndata_err_byp_1
  wire :l2_ndata_err_byp_2
  wire :l2_ndata_err_byp_3
  wire :l2_ndata_err
  wire :l2_cache_miss_byp_1
  wire :l2_cache_miss_byp_2
  wire :l2_cache_miss_byp_3
  wire :l2_cache_miss
  wire :l1_cache_miss
  wire :itb_cmiss_c
  wire :agc_ic_disable_thr_c
  wire :itb_itb_miss_c
  wire :agc_itb_cmiss_c_q
  wire :ic_valid_err_no_priority
  wire :itb_itb_acc_viol_c
  wire :invalidation_req_c
  wire :itb_tag_perr
  wire :cerer_ittp_ff
  wire :cerer_itdp_ff
  wire :agc_tag_perror_c
  wire :cerer_ictp_ff
  wire :itb_mhit_en_c
  wire :agc_qualify_cmiss
  wire :agc_thrx_un_cacheable
  wire :bus_0_valid_f
  wire :bus_1_valid_f
  wire :bus_2_valid_f
  wire :bus_3_valid_f
  wire :ic_instr_v_reg_scanin
  wire :ic_instr_v_reg_scanout
  wire :bus_3_valid_c
  wire :bus_2_valid_c
  wire :bus_1_valid_c
  wire :bus_0_valid_c
  wire :next_any_instr_v_c
  wire :any_instr_v_c_reg_scanin
  wire :any_instr_v_c_reg_scanout
  wire :any_instr_v_c
  wire :agc_itb_itb_miss_c_q
  wire :agc_itb_itb_miss_c_int_q
  wire :itb_itb_acc_viol_no_priority
  wire :va_hole_exception_c
  wire :nfo_tlb_exception_no_priority
  wire :tag_perror_no_priority
  wire :itb_mhit_no_priority
  wire :tte_tag_parity_no_priority
  wire :tag_multiple_hit_no_priority
  wire :tte_data_parity_no_priority
  wire :itb_itb_acc_viol_int_c
  wire :va_hole_exception_int_c
  wire :hpstate_reg_scanin
  wire :hpstate_reg_scanout
  wire :hpstate_hpriv_ff, width: 8
  wire :pstate_priv_ff, width: 8
  wire :next_priv_state
  wire :priv_state_c_reg_scanin
  wire :priv_state_c_reg_scanout
  wire :agc_priv_state_c
  wire :tlb_parity_reg_scanin
  wire :tlb_parity_reg_scanout
  wire :prty_256m_c
  wire :prty_4m_c
  wire :prty_64k_c
  wire :prty_8k_c
  wire :prty_ctxt0_c
  wire :prty_ctxt1_c
  wire :prty_ctxt
  wire :tag_parity_gen
  wire :agc_itc_real_c
  wire :itlb_cam_vld_c_reg_scanin
  wire :itlb_cam_vld_c_reg_scanout
  wire :itlb_cam_vld_c
  wire :cerer_en_reg_scanin
  wire :cerer_en_reg_scanout
  wire :cerer_ittm_ff
  wire :cerer_icvp_ff
  wire :cerer_ictm_ff
  wire :tte_tag_parity_en_c
  wire :tte_data_parity_en_c
  wire :nfo_tlb_exception
  wire :ic_valid_err_c_en
  wire :ic_valid_err_c
  wire :tag_perror_en_c
  wire :tag_multiple_hit_en
  wire :ic_tag_multiple_hit
  wire :agc_ic_enable_thr_c
  wire :l2_ucorr_err_en
  wire :l2_corr_err_en
  wire :l2_ndata_err_en
  wire :l2_cache_miss_no_error
  wire :l2_uncorr_err_en_no_l2_miss
  wire :l2_cache_miss_n_corr
  wire :l2_cache_miss_n_uncorr
  wire :l2_cache_miss_n_ndata
  wire :agc_itc_real_c_q
  wire :va_hole_exception_c_r
  wire :way_sel_all_but_0
  wire :way_sel_all_but_1
  wire :way_sel_all_but_2
  wire :way_sel_all_but_3
  wire :way_sel_all_but_4
  wire :way_sel_all_but_5
  wire :way_sel_all_but_6
  wire :way_sel_all_but_7
  wire :itc_real_f_reg_scanin
  wire :itc_real_f_reg_scanout
  wire :agc_itc_real_f
  wire :itc_real_c_reg_scanin
  wire :itc_real_c_reg_scanout
  wire :cntx_sel_reg_scanin
  wire :cntx_sel_reg_scanout
  wire :lsu_no_icm_reg_scanin
  wire :lsu_no_icm_reg_scanout
  wire :ic_enable_reg_scanin
  wire :ic_enable_reg_scanout
  wire :agc_icache_enable, width: 8
  wire :next_ic_enable_thr_c
  wire :thr_c_ic_enable_reg_scanin
  wire :thr_c_ic_enable_reg_scanout
  wire :next_ic_enable_thr_c_l
  wire :thr_c_ic_disable_reg_scanin
  wire :thr_c_ic_disable_reg_scanout
  wire :ic_valid_err_unq
  wire :dff_8b_prty_7_scanin
  wire :dff_8b_prty_7_scanout
  wire :w7_8b_parity_c, width: 4
  wire :w6_8b_parity_c, width: 4
  wire :dff_8b_prty_5_scanin
  wire :dff_8b_prty_5_scanout
  wire :w5_8b_parity_c, width: 4
  wire :w4_8b_parity_c, width: 4
  wire :dff_8b_prty_3_scanin
  wire :dff_8b_prty_3_scanout
  wire :w3_8b_parity_c, width: 4
  wire :w2_8b_parity_c, width: 4
  wire :dff_8b_prty_1_scanin
  wire :dff_8b_prty_1_scanout
  wire :w1_8b_parity_c, width: 4
  wire :w0_8b_parity_c, width: 4
  wire :err_tag_w0_parity_c
  wire :err_tag_w1_parity_c
  wire :err_tag_w2_parity_c
  wire :err_tag_w3_parity_c
  wire :err_tag_w4_parity_c
  wire :err_tag_w5_parity_c
  wire :err_tag_w6_parity_c
  wire :err_tag_w7_parity_c
  wire :agc_tag_pe_c, width: 8
  wire :err_excp_set
  wire :asi_mbist_addr_bf, width: 3
  wire :word_en_asi, width: 8
  wire :asi_sel_word_reg_scanin
  wire :asi_sel_word_reg_scanout
  wire :asi_mbist_addr_f, width: 2
  wire :asi_mbist_addr_c, width: 2
  wire :thr0_valid_exception_p
  wire :thr1_valid_exception_p
  wire :thr2_valid_exception_p
  wire :thr3_valid_exception_p
  wire :thr4_valid_exception_p
  wire :thr5_valid_exception_p
  wire :thr6_valid_exception_p
  wire :thr7_valid_exception_p
  wire :thr0_way_write_en
  wire :thr1_way_write_en
  wire :thr2_way_write_en
  wire :thr3_way_write_en
  wire :thr4_way_write_en
  wire :thr5_way_write_en
  wire :thr6_way_write_en
  wire :thr7_way_write_en
  wire :error_way_muxed_p, width: 3
  wire :ic_valid_err_p_en
  wire :valid_err_way_p, width: 3
  wire :tag_perror_en_p
  wire :perr_way_p, width: 3
  wire :tag_multiple_hit_en_p
  wire :fetch_way_p, width: 3
  wire :thr0_excp_way_in, width: 3
  wire :ftu_thr0_excp_way, width: 3
  wire :thr1_excp_way_in, width: 3
  wire :ftu_thr1_excp_way, width: 3
  wire :thr2_excp_way_in, width: 3
  wire :ftu_thr2_excp_way, width: 3
  wire :thr3_excp_way_in, width: 3
  wire :ftu_thr3_excp_way, width: 3
  wire :thr4_excp_way_in, width: 3
  wire :ftu_thr4_excp_way, width: 3
  wire :thr5_excp_way_in, width: 3
  wire :ftu_thr5_excp_way, width: 3
  wire :thr6_excp_way_in, width: 3
  wire :ftu_thr6_excp_way, width: 3
  wire :thr7_excp_way_in, width: 3
  wire :ftu_thr7_excp_way, width: 3
  wire :fetch_way_p_in, width: 3
  wire :fetch_way_p_reg_scanin
  wire :fetch_way_p_reg_scanout
  wire :valid_err_way, width: 8
  wire :valid_err_way_p_in, width: 3
  wire :valid_err_way_p_reg_scanin
  wire :valid_err_way_p_reg_scanout
  wire :perr_way_p_in, width: 3
  wire :tag_pe_way_scanin
  wire :tag_pe_way_scanout
  wire :tag_perror_en_reg_scanin
  wire :tag_perror_en_reg_scanout
  wire :way_thr0_keep_reg_scanin
  wire :way_thr0_keep_reg_scanout
  wire :way_thr1_keep_reg_scanin
  wire :way_thr1_keep_reg_scanout
  wire :way_thr2_keep_reg_scanin
  wire :way_thr2_keep_reg_scanout
  wire :way_thr3_keep_reg_scanin
  wire :way_thr3_keep_reg_scanout
  wire :way_thr4_keep_reg_scanin
  wire :way_thr4_keep_reg_scanout
  wire :way_thr5_keep_reg_scanin
  wire :way_thr5_keep_reg_scanout
  wire :way_thr6_keep_reg_scanin
  wire :way_thr6_keep_reg_scanout
  wire :way_thr7_keep_reg_scanin
  wire :way_thr7_keep_reg_scanout
  wire :excp_way_valid_in
  wire :excp_way_d_reg_scanin
  wire :excp_way_d_reg_scanout
  wire :excp_tid_d_in, width: 3
  wire :excp_tid_d_reg_scanin
  wire :excp_tid_d_reg_scanout
  wire :next_itlb_busy
  wire :itlb_busy_reg_scanin
  wire :itlb_busy_reg_scanout
  wire :itlb_busy_bf
  wire :itlb_busy_f_reg_scanin
  wire :itlb_busy_f_reg_scanout
  wire :itlb_busy_f
  wire :ith_det_req_bbf
  wire :ith_det_req_ff
  wire :ith_det_req_ff_reg_scanin
  wire :ith_det_req_ff_reg_scanout
  wire :next_enabled_thread, width: 8
  wire :enabled_thr_reg_dup_scanin
  wire :enabled_thr_reg_dup_scanout
  wire :enabled_threads_dup, width: 8
  wire :next_single_thread_active
  wire :single_thread_active_reg_scanin
  wire :single_thread_active_reg_scanout
  wire :reset_invalidation_req, width: 8
  wire :new_invalidation_req, width: 8
  wire :set_invalidation_req, width: 8
  wire :next_invalidation_req, width: 8
  wire :invalidation_req_ff, width: 8
  wire :invalidation_req_reg_scanin
  wire :invalidation_req_reg_scanout
  wire :invalidation_req_dup_reg_scanin
  wire :invalidation_req_dup_reg_scanout
  wire :invalidation_req_c_reg_scanin
  wire :invalidation_req_c_reg_scanout
  wire :thrx_inv_kill_reg_scanin
  wire :thrx_inv_kill_reg_scanout
  wire :cms_itb_cmiss_c_q
  wire :spares_scanin
  wire :spares_scanout
  wire :mbist_output_scanin
  wire :mbist_output_scanout
  wire :itb_cam_hit_c_1
  wire :tlb_context0_hit_1
  wire :itb_itb_mhit_c_1
  wire :se
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :scancollar_out_clkgen_l1en
  wire :tlu_ceter_pscce_reg_dout, width: 8
  wire :br_misp_data_reg_din, width: 8
  wire :br_misp_data_reg_dout, width: 8
  wire :br_misp_data_dup_reg_din, width: 12
  wire :br_misp_data_dup_reg_dout, width: 12
  wire :tid_dec_w_reg_dout, width: 8
  wire :curr_fetch_thr_c_reg_dout, width: 8
  wire :cms_curr_fetch_thr_c_reg_dout, width: 8
  wire :sf_valid_reg_din, width: 8
  wire :sf_valid_reg_dout, width: 8
  wire :sf_valid_dup_reg_din, width: 8
  wire :sf_valid_dup_reg_dout, width: 8
  wire :unc_valid_reg_din, width: 8
  wire :unc_valid_reg_dout, width: 8
  wire :thr0_pc_f_inc_reg_din, width: 4
  wire :thr0_pc_f_inc_reg_dout, width: 4
  wire :thr1_pc_f_inc_reg_din, width: 4
  wire :thr1_pc_f_inc_reg_dout, width: 4
  wire :thr2_pc_f_inc_reg_din, width: 4
  wire :thr2_pc_f_inc_reg_dout, width: 4
  wire :thr3_pc_f_inc_reg_din, width: 4
  wire :thr3_pc_f_inc_reg_dout, width: 4
  wire :thr4_pc_f_inc_reg_din, width: 4
  wire :thr4_pc_f_inc_reg_dout, width: 4
  wire :thr5_pc_f_inc_reg_din, width: 4
  wire :thr5_pc_f_inc_reg_dout, width: 4
  wire :thr6_pc_f_inc_reg_din, width: 4
  wire :thr6_pc_f_inc_reg_dout, width: 4
  wire :thr7_pc_f_inc_reg_din, width: 4
  wire :thr7_pc_f_inc_reg_dout, width: 4
  wire :tlu_flush_ifu_reg_dout, width: 8
  wire :tlu_flush_ifu_d_reg_din, width: 16
  wire :tlu_flush_ifu_d_reg_dout, width: 16
  wire :cms_tlu_flush_ifu_reg_dout, width: 8
  wire :load_flush_reg_dout, width: 8
  wire :thrx_exception_valid_kill_reg_din, width: 16
  wire :thrx_exception_valid_kill_reg_dout, width: 16
  wire :thrx_redirect_reg_din, width: 8
  wire :thrx_redirect_reg_dout, width: 8
  wire :thrx_ibu_redirect_reg_din, width: 8
  wire :thrx_ibu_redirect_reg_dout, width: 8
  wire :other_flushes_reg_dout, width: 8
  wire :cmu_fill_byp_thread_reg_dout, width: 8
  wire :by_pass_thread_bf_reg_dout, width: 8
  wire :by_pass_sel_f_reg_dout, width: 8
  wire :by_pass_sel_c_reg_dout, width: 8
  wire :by_pass_thread_f_reg_dout, width: 8
  wire :tsm_thrx_kill_by_pass_reg_din, width: 8
  wire :tsm_thrx_kill_by_pass_reg_dout, width: 8
  wire :by_pass_instr_v_f_reg_dout, width: 4
  wire :by_pass_instr_v_c_reg_dout, width: 4
  wire :bus_first_reg_din, width: 4
  wire :bus_first_reg_dout, width: 4
  wire :thrx_sf_kill_reg_din, width: 8
  wire :thrx_sf_kill_reg_dout, width: 8
  wire :mbist_data_in_reg_din, width: 16
  wire :mbist_data_in_reg_dout, width: 16
  wire :cmu_fill_wrway_reg_dout, width: 3
  wire :asi_mbist_way_f_reg_dout, width: 3
  wire :vl_data_reg_dout, width: 2
  wire :itlb_valid_reg_dout, width: 8
  wire :itlb_valid_dupl_reg_dout, width: 8
  wire :wrway_bf_reg_dout, width: 8
  wire :inv_way_bf_reg_dout, width: 8
  wire :inv_way1_bf_reg_dout, width: 8
  wire :l2_cache_miss_in_reg_din, width: 5
  wire :l2_cache_miss_in_reg_dout, width: 5
  wire :l2_cache_miss_1_reg_din, width: 5
  wire :l2_cache_miss_1_reg_dout, width: 5
  wire :l2_cache_miss_2_reg_din, width: 5
  wire :l2_cache_miss_2_reg_dout, width: 5
  wire :ic_instr_v_reg_din, width: 4
  wire :ic_instr_v_reg_dout, width: 4
  wire :hpstate_reg_din, width: 16
  wire :hpstate_reg_dout, width: 16
  wire :tlb_parity_reg_din, width: 6
  wire :tlb_parity_reg_dout, width: 6
  wire :cerer_en_reg_din, width: 9
  wire :cerer_en_reg_dout, width: 9
  wire :itc_real_f_reg_din, width: 2
  wire :itc_real_f_reg_dout, width: 2
  wire :cntx_sel_reg_din, width: 16
  wire :cntx_sel_reg_dout, width: 16
  wire :lsu_no_icm_reg_dout, width: 8
  wire :ic_enable_reg_dout, width: 8
  wire :dff_8b_prty_7_din, width: 8
  wire :dff_8b_prty_7_dout, width: 8
  wire :dff_8b_prty_5_din, width: 8
  wire :dff_8b_prty_5_dout, width: 8
  wire :dff_8b_prty_3_din, width: 8
  wire :dff_8b_prty_3_dout, width: 8
  wire :dff_8b_prty_1_din, width: 8
  wire :dff_8b_prty_1_dout, width: 8
  wire :asi_sel_word_reg_din, width: 4
  wire :asi_sel_word_reg_dout, width: 4
  wire :fetch_way_p_reg_dout, width: 3
  wire :valid_err_way_p_reg_dout, width: 3
  wire :tag_pe_way_dout, width: 3
  wire :tag_perror_en_reg_din, width: 3
  wire :tag_perror_en_reg_dout, width: 3
  wire :way_thr0_keep_reg_dout, width: 3
  wire :way_thr1_keep_reg_dout, width: 3
  wire :way_thr2_keep_reg_dout, width: 3
  wire :way_thr3_keep_reg_dout, width: 3
  wire :way_thr4_keep_reg_dout, width: 3
  wire :way_thr5_keep_reg_dout, width: 3
  wire :way_thr6_keep_reg_dout, width: 3
  wire :way_thr7_keep_reg_dout, width: 3
  wire :excp_way_d_reg_din, width: 4
  wire :excp_way_d_reg_dout, width: 4
  wire :excp_tid_d_reg_dout, width: 3
  wire :enabled_thr_reg_dup_dout, width: 8
  wire :invalidation_req_reg_dout, width: 8
  wire :invalidation_req_dup_reg_dout, width: 8
  wire :thrx_inv_kill_reg_din, width: 8
  wire :thrx_inv_kill_reg_dout, width: 8
  wire :mbist_output_din, width: 6
  wire :mbist_output_dout, width: 6
  wire :agc_thr0_pcf_sel_bf_0_0
  wire :agc_thr0_pcf_sel_bf_1_1
  wire :agc_thr0_pcf_sel_bf_2_2
  wire :agc_thr0_pcf_sel_bf_3_3
  wire :agc_thr0_pcf_sel_last_bf_0_0
  wire :agc_thr0_pcf_sel_last_bf_1_1
  wire :agc_thr1_pcf_sel_bf_0_0
  wire :agc_thr1_pcf_sel_bf_1_1
  wire :agc_thr1_pcf_sel_bf_2_2
  wire :agc_thr1_pcf_sel_bf_3_3
  wire :agc_thr1_pcf_sel_last_bf_0_0
  wire :agc_thr1_pcf_sel_last_bf_1_1
  wire :agc_thr2_pcf_sel_bf_0_0
  wire :agc_thr2_pcf_sel_bf_1_1
  wire :agc_thr2_pcf_sel_bf_2_2
  wire :agc_thr2_pcf_sel_bf_3_3
  wire :agc_thr2_pcf_sel_last_bf_0_0
  wire :agc_thr2_pcf_sel_last_bf_1_1
  wire :agc_thr3_pcf_sel_bf_0_0
  wire :agc_thr3_pcf_sel_bf_1_1
  wire :agc_thr3_pcf_sel_bf_2_2
  wire :agc_thr3_pcf_sel_bf_3_3
  wire :agc_thr3_pcf_sel_last_bf_0_0
  wire :agc_thr3_pcf_sel_last_bf_1_1
  wire :agc_thr4_pcf_sel_bf_0_0
  wire :agc_thr4_pcf_sel_bf_1_1
  wire :agc_thr4_pcf_sel_bf_2_2
  wire :agc_thr4_pcf_sel_bf_3_3
  wire :agc_thr4_pcf_sel_last_bf_0_0
  wire :agc_thr4_pcf_sel_last_bf_1_1
  wire :agc_thr5_pcf_sel_bf_0_0
  wire :agc_thr5_pcf_sel_bf_1_1
  wire :agc_thr5_pcf_sel_bf_2_2
  wire :agc_thr5_pcf_sel_bf_3_3
  wire :agc_thr5_pcf_sel_last_bf_0_0
  wire :agc_thr5_pcf_sel_last_bf_1_1
  wire :agc_thr6_pcf_sel_bf_0_0
  wire :agc_thr6_pcf_sel_bf_1_1
  wire :agc_thr6_pcf_sel_bf_2_2
  wire :agc_thr6_pcf_sel_bf_3_3
  wire :agc_thr6_pcf_sel_last_bf_0_0
  wire :agc_thr6_pcf_sel_last_bf_1_1
  wire :agc_thr7_pcf_sel_bf_0_0
  wire :agc_thr7_pcf_sel_bf_1_1
  wire :agc_thr7_pcf_sel_bf_2_2
  wire :agc_thr7_pcf_sel_bf_3_3
  wire :agc_thr7_pcf_sel_last_bf_0_0
  wire :agc_thr7_pcf_sel_last_bf_1_1
  wire :trap_thread_g0_0_0
  wire :trap_thread_g0_1_1
  wire :trap_thread_g0_2_2
  wire :trap_thread_g0_3_3
  wire :trap_thread_g1_0_0
  wire :trap_thread_g1_1_1
  wire :trap_thread_g1_2_2
  wire :trap_thread_g1_3_3
  wire :load_flush_w_0_0
  wire :load_flush_w_1_1
  wire :load_flush_w_2_2
  wire :load_flush_w_3_3
  wire :load_flush_w_4_4
  wire :load_flush_w_5_5
  wire :load_flush_w_6_6
  wire :load_flush_w_7_7
  wire :next_tid_dec_b_0_0
  wire :next_tid_dec_b_1_1
  wire :next_tid_dec_b_2_2
  wire :next_tid_dec_b_3_3
  wire :next_tid_dec_b_4_4
  wire :next_tid_dec_b_5_5
  wire :next_tid_dec_b_6_6
  wire :next_tid_dec_b_7_7
  wire :thr0_by_pass_inc_pc_bf_0_0
  wire :thr0_by_pass_inc_pc_bf_1_1
  wire :thr0_by_pass_inc_pc_bf_2_2
  wire :thr1_by_pass_inc_pc_bf_0_0
  wire :thr1_by_pass_inc_pc_bf_1_1
  wire :thr1_by_pass_inc_pc_bf_2_2
  wire :thr2_by_pass_inc_pc_bf_0_0
  wire :thr2_by_pass_inc_pc_bf_1_1
  wire :thr2_by_pass_inc_pc_bf_2_2
  wire :thr3_by_pass_inc_pc_bf_0_0
  wire :thr3_by_pass_inc_pc_bf_1_1
  wire :thr3_by_pass_inc_pc_bf_2_2
  wire :thr4_by_pass_inc_pc_bf_0_0
  wire :thr4_by_pass_inc_pc_bf_1_1
  wire :thr4_by_pass_inc_pc_bf_2_2
  wire :thr5_by_pass_inc_pc_bf_0_0
  wire :thr5_by_pass_inc_pc_bf_1_1
  wire :thr5_by_pass_inc_pc_bf_2_2
  wire :thr6_by_pass_inc_pc_bf_0_0
  wire :thr6_by_pass_inc_pc_bf_1_1
  wire :thr6_by_pass_inc_pc_bf_2_2
  wire :thr7_by_pass_inc_pc_bf_0_0
  wire :thr7_by_pass_inc_pc_bf_1_1
  wire :thr7_by_pass_inc_pc_bf_2_2
  wire :other_flushes_in_0_0
  wire :other_flushes_in_1_1
  wire :other_flushes_in_2_2
  wire :other_flushes_in_3_3
  wire :other_flushes_in_4_4
  wire :other_flushes_in_5_5
  wire :other_flushes_in_6_6
  wire :other_flushes_in_7_7
  wire :ftu_ibu_redirect_bf_0_0
  wire :ftu_ibu_redirect_bf_1_1
  wire :ftu_ibu_redirect_bf_2_2
  wire :ftu_ibu_redirect_bf_3_3
  wire :ftu_ibu_redirect_bf_4_4
  wire :ftu_ibu_redirect_bf_5_5
  wire :ftu_ibu_redirect_bf_6_6
  wire :ftu_ibu_redirect_bf_7_7
  wire :redirect_ibu_int_bf_0_0
  wire :redirect_ibu_int_bf_1_1
  wire :redirect_ibu_int_bf_2_2
  wire :redirect_ibu_int_bf_3_3
  wire :redirect_ibu_int_bf_4_4
  wire :redirect_ibu_int_bf_5_5
  wire :redirect_ibu_int_bf_6_6
  wire :redirect_ibu_int_bf_7_7
  wire :agc_by_pass_update_lru_bf_0_0
  wire :agc_by_pass_update_lru_bf_1_1
  wire :agc_by_pass_update_lru_bf_2_2
  wire :agc_by_pass_update_lru_bf_3_3
  wire :agc_by_pass_update_lru_bf_4_4
  wire :agc_by_pass_update_lru_bf_5_5
  wire :agc_by_pass_update_lru_bf_6_6
  wire :agc_by_pass_update_lru_bf_7_7
  wire :agc_pc_sel_for_c_1_1
  wire :agc_instr_bp_sel_c_1_1
  wire :agc_instr_bp_sel_c_2_2
  wire :agc_bypass_selects_0_0
  wire :agc_bypass_selects_1_1
  wire :agc_bypass_selects_2_2
  wire :by_pass_valid_instr_bf_0_0
  wire :by_pass_valid_instr_bf_1_1
  wire :by_pass_valid_instr_bf_2_2
  wire :by_pass_valid_instr_bf_3_3
  wire :ftu_instr_valid_c_0_0
  wire :ftu_instr_valid_c_1_1
  wire :ftu_instr_valid_c_2_2
  wire :ftu_instr_valid_c_3_3
  wire :ftu_fetch_thr_c_0_0
  wire :ftu_fetch_thr_c_1_1
  wire :ftu_fetch_thr_c_2_2
  wire :ftu_fetch_thr_c_3_3
  wire :ftu_fetch_thr_c_4_4
  wire :ftu_fetch_thr_c_5_5
  wire :ftu_fetch_thr_c_6_6
  wire :ftu_fetch_thr_c_7_7
  wire :agc_sel_tg_data_f_0_0
  wire :agc_sel_tg_data_f_1_1
  wire :agc_sel_tg_data_f_2_2
  wire :agc_sel_tg_data_f_3_3
  wire :agc_sel_tg_data_f_4_4
  wire :agc_sel_tg_data_f_5_5
  wire :agc_sel_tg_data_f_6_6
  wire :agc_sel_tg_data_f_7_7
  wire :next_wrway_bbf_0_0
  wire :next_wrway_bbf_1_1
  wire :next_wrway_bbf_2_2
  wire :next_wrway_bbf_3_3
  wire :next_wrway_bbf_4_4
  wire :next_wrway_bbf_5_5
  wire :next_wrway_bbf_6_6
  wire :next_wrway_bbf_7_7
  wire :vl_data_0_0
  wire :vl_data_1_1
  wire :next_inv_way_bbf_0_0
  wire :next_inv_way_bbf_1_1
  wire :next_inv_way_bbf_2_2
  wire :next_inv_way_bbf_3_3
  wire :next_inv_way_bbf_4_4
  wire :next_inv_way_bbf_5_5
  wire :next_inv_way_bbf_6_6
  wire :next_inv_way_bbf_7_7
  wire :next_inv_way1_bbf_0_0
  wire :next_inv_way1_bbf_1_1
  wire :next_inv_way1_bbf_2_2
  wire :next_inv_way1_bbf_3_3
  wire :next_inv_way1_bbf_4_4
  wire :next_inv_way1_bbf_5_5
  wire :next_inv_way1_bbf_6_6
  wire :next_inv_way1_bbf_7_7
  wire :asi_way_dec_bf_0_0
  wire :asi_way_dec_bf_1_1
  wire :asi_way_dec_bf_2_2
  wire :asi_way_dec_bf_3_3
  wire :asi_way_dec_bf_4_4
  wire :asi_way_dec_bf_5_5
  wire :asi_way_dec_bf_6_6
  wire :asi_way_dec_bf_7_7
  wire :icv_wrdata_0_0
  wire :icv_wrdata_1_1
  wire :ftu_instr_exceptions_c_0_0
  wire :ftu_instr_exceptions_c_1_1
  wire :ftu_instr_exceptions_c_2_2
  wire :ftu_instr_exceptions_c_3_3
  wire :ftu_instr_exceptions_c_4_4
  wire :agc_sel_inv_index_0_0
  wire :agc_sel_inv_index_1_1
  wire :agc_sel_inv_index_2_2
  wire :agc_thr0_cntx_0_sel_0_0
  wire :agc_thr0_cntx_0_sel_1_1
  wire :agc_thr1_cntx_0_sel_0_0
  wire :agc_thr1_cntx_0_sel_1_1
  wire :agc_thr2_cntx_0_sel_0_0
  wire :agc_thr2_cntx_0_sel_1_1
  wire :agc_thr3_cntx_0_sel_0_0
  wire :agc_thr3_cntx_0_sel_1_1
  wire :agc_thr4_cntx_0_sel_0_0
  wire :agc_thr4_cntx_0_sel_1_1
  wire :agc_thr5_cntx_0_sel_0_0
  wire :agc_thr5_cntx_0_sel_1_1
  wire :agc_thr6_cntx_0_sel_0_0
  wire :agc_thr6_cntx_0_sel_1_1
  wire :agc_thr7_cntx_0_sel_0_0
  wire :agc_thr7_cntx_0_sel_1_1
  wire :agc_thr0_cntx_1_sel_0_0
  wire :agc_thr0_cntx_1_sel_1_1
  wire :agc_thr1_cntx_1_sel_0_0
  wire :agc_thr1_cntx_1_sel_1_1
  wire :agc_thr2_cntx_1_sel_0_0
  wire :agc_thr2_cntx_1_sel_1_1
  wire :agc_thr3_cntx_1_sel_0_0
  wire :agc_thr3_cntx_1_sel_1_1
  wire :agc_thr4_cntx_1_sel_0_0
  wire :agc_thr4_cntx_1_sel_1_1
  wire :agc_thr5_cntx_1_sel_0_0
  wire :agc_thr5_cntx_1_sel_1_1
  wire :agc_thr6_cntx_1_sel_0_0
  wire :agc_thr6_cntx_1_sel_1_1
  wire :agc_thr7_cntx_1_sel_0_0
  wire :agc_thr7_cntx_1_sel_1_1
  wire :agc_tag_pe_c_0_0
  wire :agc_tag_pe_c_1_1
  wire :agc_tag_pe_c_2_2
  wire :agc_tag_pe_c_3_3
  wire :agc_tag_pe_c_4_4
  wire :agc_tag_pe_c_5_5
  wire :agc_tag_pe_c_6_6
  wire :agc_tag_pe_c_7_7
  wire :word_en_asi_0_0
  wire :word_en_asi_1_1
  wire :word_en_asi_2_2
  wire :word_en_asi_3_3
  wire :word_en_asi_4_4
  wire :word_en_asi_5_5
  wire :word_en_asi_6_6
  wire :word_en_asi_7_7
  wire :agc_asi_sel_word_c_0_0
  wire :agc_asi_sel_word_c_1_1
  wire :agc_asi_sel_word_c_2_2
  wire :agc_asi_sel_word_c_3_3
  wire :ftu_buffer_wr_en_f_0_0
  wire :ftu_buffer_wr_en_f_1_1
  wire :ftu_buffer_wr_en_f_2_2
  wire :ftu_buffer_wr_en_f_3_3
  wire :ftu_buffer_wr_en_f_4_4
  wire :ftu_buffer_wr_en_f_5_5
  wire :ftu_buffer_wr_en_f_6_6
  wire :ftu_buffer_wr_en_f_7_7
  wire :fetch_way_p_in_0_0
  wire :fetch_way_p_in_1_1
  wire :fetch_way_p_in_2_2
  wire :valid_err_way_0_0
  wire :valid_err_way_1_1
  wire :valid_err_way_2_2
  wire :valid_err_way_3_3
  wire :valid_err_way_4_4
  wire :valid_err_way_5_5
  wire :valid_err_way_6_6
  wire :valid_err_way_7_7
  wire :valid_err_way_p_in_0_0
  wire :valid_err_way_p_in_1_1
  wire :valid_err_way_p_in_2_2
  wire :perr_way_p_in_0_0
  wire :perr_way_p_in_1_1
  wire :perr_way_p_in_2_2
  wire :excp_tid_d_in_0_0
  wire :excp_tid_d_in_1_1
  wire :excp_tid_d_in_2_2
  wire :reset_invalidation_req_0_0
  wire :reset_invalidation_req_1_1
  wire :reset_invalidation_req_2_2
  wire :reset_invalidation_req_3_3
  wire :reset_invalidation_req_4_4
  wire :reset_invalidation_req_5_5
  wire :reset_invalidation_req_6_6
  wire :reset_invalidation_req_7_7
  wire :new_invalidation_req_0_0
  wire :new_invalidation_req_1_1
  wire :new_invalidation_req_2_2
  wire :new_invalidation_req_3_3
  wire :new_invalidation_req_4_4
  wire :new_invalidation_req_5_5
  wire :new_invalidation_req_6_6
  wire :new_invalidation_req_7_7
  wire :set_invalidation_req_0_0
  wire :set_invalidation_req_1_1
  wire :set_invalidation_req_2_2
  wire :set_invalidation_req_3_3
  wire :set_invalidation_req_4_4
  wire :set_invalidation_req_5_5
  wire :set_invalidation_req_6_6
  wire :set_invalidation_req_7_7
  wire :next_invalidation_req_0_0
  wire :next_invalidation_req_1_1
  wire :next_invalidation_req_2_2
  wire :next_invalidation_req_3_3
  wire :next_invalidation_req_4_4
  wire :next_invalidation_req_5_5
  wire :next_invalidation_req_6_6
  wire :next_invalidation_req_7_7
  wire :ifu_ibuffer_write_c_0_0
  wire :ifu_ibuffer_write_c_1_1
  wire :ifu_ibuffer_write_c_2_2
  wire :ifu_ibuffer_write_c_3_3
  wire :ifu_ibuffer_write_c_4_4
  wire :ifu_ibuffer_write_c_5_5
  wire :ifu_ibuffer_write_c_6_6
  wire :ifu_ibuffer_write_c_7_7

  instance :clkgen, IfuFtuAgcCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :clkgen_pm, IfuFtuAgcCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_pm, :l2clk]
  port :ftp_any_thr_clken => [:clkgen_pm, :l1en]
  port :pce_ov => [:clkgen_pm, :pce_ov]
  port :stop => [:clkgen_pm, :stop]
  port :se => [:clkgen_pm, :se]
  port [:clkgen_pm, :l1clk] => :l1clk_pm1

  instance :scancollar_out_clkgen, IfuFtuAgcCtlL1clkhdrCtlMacro
  port :l2clk => [:scancollar_out_clkgen, :l2clk]
  port :scancollar_out_clkgen_l1en => [:scancollar_out_clkgen, :l1en]
  port :pce_ov => [:scancollar_out_clkgen, :pce_ov]
  port :stop => [:scancollar_out_clkgen, :stop]
  port :tcu_se_scancollar_out => [:scancollar_out_clkgen, :se]
  port [:scancollar_out_clkgen, :l1clk] => :l1clk_out

  instance :tlu_ceter_pscce_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :tlu_ceter_pscce => [:tlu_ceter_pscce_reg, :din]
  port :l1clk => [:tlu_ceter_pscce_reg, :l1clk]
  port :tlu_ceter_pscce_reg_scanin => [:tlu_ceter_pscce_reg, :scan_in]
  port :siclk => [:tlu_ceter_pscce_reg, :siclk]
  port :soclk => [:tlu_ceter_pscce_reg, :soclk]
  port [:tlu_ceter_pscce_reg, :dout] => :tlu_ceter_pscce_reg_dout
  port [:tlu_ceter_pscce_reg, :scan_out] => :tlu_ceter_pscce_reg_scanout

  instance :br_misp_data_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :br_misp_data_reg_din => [:br_misp_data_reg, :din]
  port :l1clk => [:br_misp_data_reg, :l1clk]
  port :br_misp_data_reg_scanin => [:br_misp_data_reg, :scan_in]
  port :siclk => [:br_misp_data_reg, :siclk]
  port :soclk => [:br_misp_data_reg, :soclk]
  port [:br_misp_data_reg, :dout] => :br_misp_data_reg_dout
  port [:br_misp_data_reg, :scan_out] => :br_misp_data_reg_scanout

  instance :br_misp_data_dup_reg, IfuFtuAgcCtlMsffCtlMacroWidth12
  port :br_misp_data_dup_reg_din => [:br_misp_data_dup_reg, :din]
  port :l1clk => [:br_misp_data_dup_reg, :l1clk]
  port :br_misp_data_dup_reg_scanin => [:br_misp_data_dup_reg, :scan_in]
  port :siclk => [:br_misp_data_dup_reg, :siclk]
  port :soclk => [:br_misp_data_dup_reg, :soclk]
  port [:br_misp_data_dup_reg, :dout] => :br_misp_data_dup_reg_dout
  port [:br_misp_data_dup_reg, :scan_out] => :br_misp_data_dup_reg_scanout

  instance :tid_dec_w_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :next_tid_dec_b => [:tid_dec_w_reg, :din]
  port :l1clk => [:tid_dec_w_reg, :l1clk]
  port :tid_dec_w_reg_scanin => [:tid_dec_w_reg, :scan_in]
  port :siclk => [:tid_dec_w_reg, :siclk]
  port :soclk => [:tid_dec_w_reg, :soclk]
  port [:tid_dec_w_reg, :dout] => :tid_dec_w_reg_dout
  port [:tid_dec_w_reg, :scan_out] => :tid_dec_w_reg_scanout

  instance :curr_fetch_thr_c_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :ftp_curr_fetch_thr_f => [:curr_fetch_thr_c_reg, :din]
  port :l1clk => [:curr_fetch_thr_c_reg, :l1clk]
  port :curr_fetch_thr_c_reg_scanin => [:curr_fetch_thr_c_reg, :scan_in]
  port :siclk => [:curr_fetch_thr_c_reg, :siclk]
  port :soclk => [:curr_fetch_thr_c_reg, :soclk]
  port [:curr_fetch_thr_c_reg, :dout] => :curr_fetch_thr_c_reg_dout
  port [:curr_fetch_thr_c_reg, :scan_out] => :curr_fetch_thr_c_reg_scanout

  instance :cms_curr_fetch_thr_c_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :ftp_curr_fetch_thr_f => [:cms_curr_fetch_thr_c_reg, :din]
  port :l1clk => [:cms_curr_fetch_thr_c_reg, :l1clk]
  port :cms_curr_fetch_thr_c_reg_scanin => [:cms_curr_fetch_thr_c_reg, :scan_in]
  port :siclk => [:cms_curr_fetch_thr_c_reg, :siclk]
  port :soclk => [:cms_curr_fetch_thr_c_reg, :soclk]
  port [:cms_curr_fetch_thr_c_reg, :dout] => :cms_curr_fetch_thr_c_reg_dout
  port [:cms_curr_fetch_thr_c_reg, :scan_out] => :cms_curr_fetch_thr_c_reg_scanout

  instance :sf_valid_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :sf_valid_reg_din => [:sf_valid_reg, :din]
  port :l1clk => [:sf_valid_reg, :l1clk]
  port :sf_valid_reg_scanin => [:sf_valid_reg, :scan_in]
  port :siclk => [:sf_valid_reg, :siclk]
  port :soclk => [:sf_valid_reg, :soclk]
  port [:sf_valid_reg, :dout] => :sf_valid_reg_dout
  port [:sf_valid_reg, :scan_out] => :sf_valid_reg_scanout

  instance :sf_valid_dup_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :sf_valid_dup_reg_din => [:sf_valid_dup_reg, :din]
  port :l1clk => [:sf_valid_dup_reg, :l1clk]
  port :sf_valid_dup_reg_scanin => [:sf_valid_dup_reg, :scan_in]
  port :siclk => [:sf_valid_dup_reg, :siclk]
  port :soclk => [:sf_valid_dup_reg, :soclk]
  port [:sf_valid_dup_reg, :dout] => :sf_valid_dup_reg_dout
  port [:sf_valid_dup_reg, :scan_out] => :sf_valid_dup_reg_scanout

  instance :sf_valid_by_pass_f_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :sf_valid_by_pass_bf => [:sf_valid_by_pass_f_reg, :din]
  port :l1clk_pm1 => [:sf_valid_by_pass_f_reg, :l1clk]
  port :sf_valid_by_pass_f_reg_scanin => [:sf_valid_by_pass_f_reg, :scan_in]
  port :siclk => [:sf_valid_by_pass_f_reg, :siclk]
  port :soclk => [:sf_valid_by_pass_f_reg, :soclk]
  port [:sf_valid_by_pass_f_reg, :dout] => :sf_valid_by_pass_f
  port [:sf_valid_by_pass_f_reg, :scan_out] => :sf_valid_by_pass_f_reg_scanout

  instance :sf_valid_by_pass_c_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :sf_valid_by_pass_f => [:sf_valid_by_pass_c_reg, :din]
  port :l1clk_pm1 => [:sf_valid_by_pass_c_reg, :l1clk]
  port :sf_valid_by_pass_c_reg_scanin => [:sf_valid_by_pass_c_reg, :scan_in]
  port :siclk => [:sf_valid_by_pass_c_reg, :siclk]
  port :soclk => [:sf_valid_by_pass_c_reg, :soclk]
  port [:sf_valid_by_pass_c_reg, :dout] => :sf_valid_by_pass_c
  port [:sf_valid_by_pass_c_reg, :scan_out] => :sf_valid_by_pass_c_reg_scanout

  instance :sf_v_c, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :instr_sf_valid_f => [:sf_v_c, :din]
  port :l1clk_pm1 => [:sf_v_c, :l1clk]
  port :sf_v_c_scanin => [:sf_v_c, :scan_in]
  port :siclk => [:sf_v_c, :siclk]
  port :soclk => [:sf_v_c, :soclk]
  port [:sf_v_c, :dout] => :instr_sf_valid_c
  port [:sf_v_c, :scan_out] => :sf_v_c_scanout

  instance :unc_valid_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :unc_valid_reg_din => [:unc_valid_reg, :din]
  port :l1clk => [:unc_valid_reg, :l1clk]
  port :unc_valid_reg_scanin => [:unc_valid_reg, :scan_in]
  port :siclk => [:unc_valid_reg, :siclk]
  port :soclk => [:unc_valid_reg, :soclk]
  port [:unc_valid_reg, :dout] => :unc_valid_reg_dout
  port [:unc_valid_reg, :scan_out] => :unc_valid_reg_scanout

  instance :thr0_pc_f_inc_reg, IfuFtuAgcCtlMsffCtlMacroWidth4
  port :thr0_pc_f_inc_reg_din => [:thr0_pc_f_inc_reg, :din]
  port :l1clk_pm1 => [:thr0_pc_f_inc_reg, :l1clk]
  port :thr0_pc_f_inc_reg_scanin => [:thr0_pc_f_inc_reg, :scan_in]
  port :siclk => [:thr0_pc_f_inc_reg, :siclk]
  port :soclk => [:thr0_pc_f_inc_reg, :soclk]
  port [:thr0_pc_f_inc_reg, :dout] => :thr0_pc_f_inc_reg_dout
  port [:thr0_pc_f_inc_reg, :scan_out] => :thr0_pc_f_inc_reg_scanout

  instance :thr1_pc_f_inc_reg, IfuFtuAgcCtlMsffCtlMacroWidth4
  port :thr1_pc_f_inc_reg_din => [:thr1_pc_f_inc_reg, :din]
  port :l1clk_pm1 => [:thr1_pc_f_inc_reg, :l1clk]
  port :thr1_pc_f_inc_reg_scanin => [:thr1_pc_f_inc_reg, :scan_in]
  port :siclk => [:thr1_pc_f_inc_reg, :siclk]
  port :soclk => [:thr1_pc_f_inc_reg, :soclk]
  port [:thr1_pc_f_inc_reg, :dout] => :thr1_pc_f_inc_reg_dout
  port [:thr1_pc_f_inc_reg, :scan_out] => :thr1_pc_f_inc_reg_scanout

  instance :thr2_pc_f_inc_reg, IfuFtuAgcCtlMsffCtlMacroWidth4
  port :thr2_pc_f_inc_reg_din => [:thr2_pc_f_inc_reg, :din]
  port :l1clk_pm1 => [:thr2_pc_f_inc_reg, :l1clk]
  port :thr2_pc_f_inc_reg_scanin => [:thr2_pc_f_inc_reg, :scan_in]
  port :siclk => [:thr2_pc_f_inc_reg, :siclk]
  port :soclk => [:thr2_pc_f_inc_reg, :soclk]
  port [:thr2_pc_f_inc_reg, :dout] => :thr2_pc_f_inc_reg_dout
  port [:thr2_pc_f_inc_reg, :scan_out] => :thr2_pc_f_inc_reg_scanout

  instance :thr3_pc_f_inc_reg, IfuFtuAgcCtlMsffCtlMacroWidth4
  port :thr3_pc_f_inc_reg_din => [:thr3_pc_f_inc_reg, :din]
  port :l1clk_pm1 => [:thr3_pc_f_inc_reg, :l1clk]
  port :thr3_pc_f_inc_reg_scanin => [:thr3_pc_f_inc_reg, :scan_in]
  port :siclk => [:thr3_pc_f_inc_reg, :siclk]
  port :soclk => [:thr3_pc_f_inc_reg, :soclk]
  port [:thr3_pc_f_inc_reg, :dout] => :thr3_pc_f_inc_reg_dout
  port [:thr3_pc_f_inc_reg, :scan_out] => :thr3_pc_f_inc_reg_scanout

  instance :thr4_pc_f_inc_reg, IfuFtuAgcCtlMsffCtlMacroWidth4
  port :thr4_pc_f_inc_reg_din => [:thr4_pc_f_inc_reg, :din]
  port :l1clk_pm1 => [:thr4_pc_f_inc_reg, :l1clk]
  port :thr4_pc_f_inc_reg_scanin => [:thr4_pc_f_inc_reg, :scan_in]
  port :siclk => [:thr4_pc_f_inc_reg, :siclk]
  port :soclk => [:thr4_pc_f_inc_reg, :soclk]
  port [:thr4_pc_f_inc_reg, :dout] => :thr4_pc_f_inc_reg_dout
  port [:thr4_pc_f_inc_reg, :scan_out] => :thr4_pc_f_inc_reg_scanout

  instance :thr5_pc_f_inc_reg, IfuFtuAgcCtlMsffCtlMacroWidth4
  port :thr5_pc_f_inc_reg_din => [:thr5_pc_f_inc_reg, :din]
  port :l1clk_pm1 => [:thr5_pc_f_inc_reg, :l1clk]
  port :thr5_pc_f_inc_reg_scanin => [:thr5_pc_f_inc_reg, :scan_in]
  port :siclk => [:thr5_pc_f_inc_reg, :siclk]
  port :soclk => [:thr5_pc_f_inc_reg, :soclk]
  port [:thr5_pc_f_inc_reg, :dout] => :thr5_pc_f_inc_reg_dout
  port [:thr5_pc_f_inc_reg, :scan_out] => :thr5_pc_f_inc_reg_scanout

  instance :thr6_pc_f_inc_reg, IfuFtuAgcCtlMsffCtlMacroWidth4
  port :thr6_pc_f_inc_reg_din => [:thr6_pc_f_inc_reg, :din]
  port :l1clk_pm1 => [:thr6_pc_f_inc_reg, :l1clk]
  port :thr6_pc_f_inc_reg_scanin => [:thr6_pc_f_inc_reg, :scan_in]
  port :siclk => [:thr6_pc_f_inc_reg, :siclk]
  port :soclk => [:thr6_pc_f_inc_reg, :soclk]
  port [:thr6_pc_f_inc_reg, :dout] => :thr6_pc_f_inc_reg_dout
  port [:thr6_pc_f_inc_reg, :scan_out] => :thr6_pc_f_inc_reg_scanout

  instance :thr7_pc_f_inc_reg, IfuFtuAgcCtlMsffCtlMacroWidth4
  port :thr7_pc_f_inc_reg_din => [:thr7_pc_f_inc_reg, :din]
  port :l1clk_pm1 => [:thr7_pc_f_inc_reg, :l1clk]
  port :thr7_pc_f_inc_reg_scanin => [:thr7_pc_f_inc_reg, :scan_in]
  port :siclk => [:thr7_pc_f_inc_reg, :siclk]
  port :soclk => [:thr7_pc_f_inc_reg, :soclk]
  port [:thr7_pc_f_inc_reg, :dout] => :thr7_pc_f_inc_reg_dout
  port [:thr7_pc_f_inc_reg, :scan_out] => :thr7_pc_f_inc_reg_scanout

  instance :tlu_flush_ifu_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :tlu_flush_ifu => [:tlu_flush_ifu_reg, :din]
  port :l1clk => [:tlu_flush_ifu_reg, :l1clk]
  port :tlu_flush_ifu_reg_scanin => [:tlu_flush_ifu_reg, :scan_in]
  port :siclk => [:tlu_flush_ifu_reg, :siclk]
  port :soclk => [:tlu_flush_ifu_reg, :soclk]
  port [:tlu_flush_ifu_reg, :dout] => :tlu_flush_ifu_reg_dout
  port [:tlu_flush_ifu_reg, :scan_out] => :tlu_flush_ifu_reg_scanout

  instance :tlu_flush_ifu_d_reg, IfuFtuAgcCtlMsffCtlMacroWidth16
  port :tlu_flush_ifu_d_reg_din => [:tlu_flush_ifu_d_reg, :din]
  port :l1clk => [:tlu_flush_ifu_d_reg, :l1clk]
  port :tlu_flush_ifu_d_reg_scanin => [:tlu_flush_ifu_d_reg, :scan_in]
  port :siclk => [:tlu_flush_ifu_d_reg, :siclk]
  port :soclk => [:tlu_flush_ifu_d_reg, :soclk]
  port [:tlu_flush_ifu_d_reg, :dout] => :tlu_flush_ifu_d_reg_dout
  port [:tlu_flush_ifu_d_reg, :scan_out] => :tlu_flush_ifu_d_reg_scanout

  instance :cms_tlu_flush_ifu_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :tlu_flush_ifu => [:cms_tlu_flush_ifu_reg, :din]
  port :l1clk => [:cms_tlu_flush_ifu_reg, :l1clk]
  port :cms_tlu_flush_ifu_reg_scanin => [:cms_tlu_flush_ifu_reg, :scan_in]
  port :siclk => [:cms_tlu_flush_ifu_reg, :siclk]
  port :soclk => [:cms_tlu_flush_ifu_reg, :soclk]
  port [:cms_tlu_flush_ifu_reg, :dout] => :cms_tlu_flush_ifu_reg_dout
  port [:cms_tlu_flush_ifu_reg, :scan_out] => :cms_tlu_flush_ifu_reg_scanout

  instance :load_flush_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :load_flush_w => [:load_flush_reg, :din]
  port :l1clk_pm1 => [:load_flush_reg, :l1clk]
  port :load_flush_reg_scanin => [:load_flush_reg, :scan_in]
  port :siclk => [:load_flush_reg, :siclk]
  port :soclk => [:load_flush_reg, :soclk]
  port [:load_flush_reg, :dout] => :load_flush_reg_dout
  port [:load_flush_reg, :scan_out] => :load_flush_reg_scanout

  instance :kill_fetch_vc_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :agc_kill_fetch_cv_f => [:kill_fetch_vc_reg, :din]
  port :l1clk_pm1 => [:kill_fetch_vc_reg, :l1clk]
  port :kill_fetch_vc_reg_scanin => [:kill_fetch_vc_reg, :scan_in]
  port :siclk => [:kill_fetch_vc_reg, :siclk]
  port :soclk => [:kill_fetch_vc_reg, :soclk]
  port [:kill_fetch_vc_reg, :dout] => :kill_fetch_cv_c_unq
  port [:kill_fetch_vc_reg, :scan_out] => :kill_fetch_vc_reg_scanout

  instance :kill_fetch_vc_2_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :agc_kill_fetch_cv_f => [:kill_fetch_vc_2_reg, :din]
  port :l1clk_pm1 => [:kill_fetch_vc_2_reg, :l1clk]
  port :kill_fetch_vc_2_reg_scanin => [:kill_fetch_vc_2_reg, :scan_in]
  port :siclk => [:kill_fetch_vc_2_reg, :siclk]
  port :soclk => [:kill_fetch_vc_2_reg, :soclk]
  port [:kill_fetch_vc_2_reg, :dout] => :kill_fetch_cv_c_unq2
  port [:kill_fetch_vc_2_reg, :scan_out] => :kill_fetch_vc_2_reg_scanout

  instance :exception_valid_kill_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :exception_valid_kill_in => [:exception_valid_kill_reg, :din]
  port :l1clk_pm1 => [:exception_valid_kill_reg, :l1clk]
  port :exception_valid_kill_reg_scanin => [:exception_valid_kill_reg, :scan_in]
  port :siclk => [:exception_valid_kill_reg, :siclk]
  port :soclk => [:exception_valid_kill_reg, :soclk]
  port [:exception_valid_kill_reg, :dout] => :exception_valid_kill_c
  port [:exception_valid_kill_reg, :scan_out] => :exception_valid_kill_reg_scanout

  instance :exception_valid_kill1_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :exception_valid_kill_in => [:exception_valid_kill1_reg, :din]
  port :l1clk_pm1 => [:exception_valid_kill1_reg, :l1clk]
  port :exception_valid_kill1_reg_scanin => [:exception_valid_kill1_reg, :scan_in]
  port :siclk => [:exception_valid_kill1_reg, :siclk]
  port :soclk => [:exception_valid_kill1_reg, :soclk]
  port [:exception_valid_kill1_reg, :dout] => :exception_valid_kill_int_c
  port [:exception_valid_kill1_reg, :scan_out] => :exception_valid_kill1_reg_scanout

  instance :thrx_exception_valid_kill_reg, IfuFtuAgcCtlMsffCtlMacroWidth16
  port :thrx_exception_valid_kill_reg_din => [:thrx_exception_valid_kill_reg, :din]
  port :l1clk_pm1 => [:thrx_exception_valid_kill_reg, :l1clk]
  port :thrx_exception_valid_kill_reg_scanin => [:thrx_exception_valid_kill_reg, :scan_in]
  port :siclk => [:thrx_exception_valid_kill_reg, :siclk]
  port :soclk => [:thrx_exception_valid_kill_reg, :soclk]
  port [:thrx_exception_valid_kill_reg, :dout] => :thrx_exception_valid_kill_reg_dout
  port [:thrx_exception_valid_kill_reg, :scan_out] => :thrx_exception_valid_kill_reg_scanout

  instance :thrx_redirect_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :thrx_redirect_reg_din => [:thrx_redirect_reg, :din]
  port :l1clk => [:thrx_redirect_reg, :l1clk]
  port :thrx_redirect_reg_scanin => [:thrx_redirect_reg, :scan_in]
  port :siclk => [:thrx_redirect_reg, :siclk]
  port :soclk => [:thrx_redirect_reg, :soclk]
  port [:thrx_redirect_reg, :dout] => :thrx_redirect_reg_dout
  port [:thrx_redirect_reg, :scan_out] => :thrx_redirect_reg_scanout

  instance :thrx_ibu_redirect_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :thrx_ibu_redirect_reg_din => [:thrx_ibu_redirect_reg, :din]
  port :l1clk => [:thrx_ibu_redirect_reg, :l1clk]
  port :thrx_ibu_redirect_reg_scanin => [:thrx_ibu_redirect_reg, :scan_in]
  port :siclk => [:thrx_ibu_redirect_reg, :siclk]
  port :soclk => [:thrx_ibu_redirect_reg, :soclk]
  port [:thrx_ibu_redirect_reg, :dout] => :thrx_ibu_redirect_reg_dout
  port [:thrx_ibu_redirect_reg, :scan_out] => :thrx_ibu_redirect_reg_scanout

  instance :other_flushes_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :other_flushes_in => [:other_flushes_reg, :din]
  port :l1clk => [:other_flushes_reg, :l1clk]
  port :other_flushes_reg_scanin => [:other_flushes_reg, :scan_in]
  port :siclk => [:other_flushes_reg, :siclk]
  port :soclk => [:other_flushes_reg, :soclk]
  port [:other_flushes_reg, :dout] => :other_flushes_reg_dout
  port [:other_flushes_reg, :scan_out] => :other_flushes_reg_scanout

  instance :cmu_fill_byp_thread_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :next_by_pass_sel_bbf => [:cmu_fill_byp_thread_reg, :din]
  port :l1clk_pm1 => [:cmu_fill_byp_thread_reg, :l1clk]
  port :cmu_fill_byp_thread_reg_scanin => [:cmu_fill_byp_thread_reg, :scan_in]
  port :siclk => [:cmu_fill_byp_thread_reg, :siclk]
  port :soclk => [:cmu_fill_byp_thread_reg, :soclk]
  port [:cmu_fill_byp_thread_reg, :dout] => :cmu_fill_byp_thread_reg_dout
  port [:cmu_fill_byp_thread_reg, :scan_out] => :cmu_fill_byp_thread_reg_scanout

  instance :by_pass_thread_bf_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :next_by_pass_sel_bbf => [:by_pass_thread_bf_reg, :din]
  port :l1clk_pm1 => [:by_pass_thread_bf_reg, :l1clk]
  port :by_pass_thread_bf_reg_scanin => [:by_pass_thread_bf_reg, :scan_in]
  port :siclk => [:by_pass_thread_bf_reg, :siclk]
  port :soclk => [:by_pass_thread_bf_reg, :soclk]
  port [:by_pass_thread_bf_reg, :dout] => :by_pass_thread_bf_reg_dout
  port [:by_pass_thread_bf_reg, :scan_out] => :by_pass_thread_bf_reg_scanout

  instance :by_pass_sel_f_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :agc_by_pass_sel_bf => [:by_pass_sel_f_reg, :din]
  port :l1clk_pm1 => [:by_pass_sel_f_reg, :l1clk]
  port :by_pass_sel_f_reg_scanin => [:by_pass_sel_f_reg, :scan_in]
  port :siclk => [:by_pass_sel_f_reg, :siclk]
  port :soclk => [:by_pass_sel_f_reg, :soclk]
  port [:by_pass_sel_f_reg, :dout] => :by_pass_sel_f_reg_dout
  port [:by_pass_sel_f_reg, :scan_out] => :by_pass_sel_f_reg_scanout

  instance :by_pass_sel_c_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :agc_by_pass_sel_f => [:by_pass_sel_c_reg, :din]
  port :l1clk_pm1 => [:by_pass_sel_c_reg, :l1clk]
  port :by_pass_sel_c_reg_scanin => [:by_pass_sel_c_reg, :scan_in]
  port :siclk => [:by_pass_sel_c_reg, :siclk]
  port :soclk => [:by_pass_sel_c_reg, :soclk]
  port [:by_pass_sel_c_reg, :dout] => :by_pass_sel_c_reg_dout
  port [:by_pass_sel_c_reg, :scan_out] => :by_pass_sel_c_reg_scanout

  instance :by_pass_thread_f_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :agc_by_pass_sel_bf => [:by_pass_thread_f_reg, :din]
  port :l1clk_pm1 => [:by_pass_thread_f_reg, :l1clk]
  port :by_pass_thread_f_reg_scanin => [:by_pass_thread_f_reg, :scan_in]
  port :siclk => [:by_pass_thread_f_reg, :siclk]
  port :soclk => [:by_pass_thread_f_reg, :soclk]
  port [:by_pass_thread_f_reg, :dout] => :by_pass_thread_f_reg_dout
  port [:by_pass_thread_f_reg, :scan_out] => :by_pass_thread_f_reg_scanout

  instance :fetchalid_cnq_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :ftp_fetch_v_f => [:fetchalid_cnq_reg, :din]
  port :l1clk_pm1 => [:fetchalid_cnq_reg, :l1clk]
  port :fetchalid_cnq_reg_scanin => [:fetchalid_cnq_reg, :scan_in]
  port :siclk => [:fetchalid_cnq_reg, :siclk]
  port :soclk => [:fetchalid_cnq_reg, :soclk]
  port [:fetchalid_cnq_reg, :dout] => :agc_fetch_v_c_unq
  port [:fetchalid_cnq_reg, :scan_out] => :fetchalid_cnq_reg_scanout

  instance :fetch_v_dup_c_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :ftp_fetch_v_f => [:fetch_v_dup_c_reg, :din]
  port :l1clk_pm1 => [:fetch_v_dup_c_reg, :l1clk]
  port :fetch_v_dup_c_reg_scanin => [:fetch_v_dup_c_reg, :scan_in]
  port :siclk => [:fetch_v_dup_c_reg, :siclk]
  port :soclk => [:fetch_v_dup_c_reg, :soclk]
  port [:fetch_v_dup_c_reg, :dout] => :agc_fetch_v_c_dup_unq
  port [:fetch_v_dup_c_reg, :scan_out] => :fetch_v_dup_c_reg_scanout

  instance :cycle_2_by_pass_f_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :agc_cycle_2_by_pass_ok_bf => [:cycle_2_by_pass_f_reg, :din]
  port :l1clk_pm1 => [:cycle_2_by_pass_f_reg, :l1clk]
  port :cycle_2_by_pass_f_reg_scanin => [:cycle_2_by_pass_f_reg, :scan_in]
  port :siclk => [:cycle_2_by_pass_f_reg, :siclk]
  port :soclk => [:cycle_2_by_pass_f_reg, :soclk]
  port [:cycle_2_by_pass_f_reg, :dout] => :agc_cycle_2_by_pass_ok_f
  port [:cycle_2_by_pass_f_reg, :scan_out] => :cycle_2_by_pass_f_reg_scanout

  instance :cycle_3_by_pass_f_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :agc_cycle_3_by_pass_ok_bf => [:cycle_3_by_pass_f_reg, :din]
  port :l1clk_pm1 => [:cycle_3_by_pass_f_reg, :l1clk]
  port :cycle_3_by_pass_f_reg_scanin => [:cycle_3_by_pass_f_reg, :scan_in]
  port :siclk => [:cycle_3_by_pass_f_reg, :siclk]
  port :soclk => [:cycle_3_by_pass_f_reg, :soclk]
  port [:cycle_3_by_pass_f_reg, :dout] => :agc_cycle_3_by_pass_ok_f
  port [:cycle_3_by_pass_f_reg, :scan_out] => :cycle_3_by_pass_f_reg_scanout

  instance :cycle_3_by_pass_c_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :agc_cycle_3_by_pass_ok_f => [:cycle_3_by_pass_c_reg, :din]
  port :l1clk_pm1 => [:cycle_3_by_pass_c_reg, :l1clk]
  port :cycle_3_by_pass_c_reg_scanin => [:cycle_3_by_pass_c_reg, :scan_in]
  port :siclk => [:cycle_3_by_pass_c_reg, :siclk]
  port :soclk => [:cycle_3_by_pass_c_reg, :soclk]
  port [:cycle_3_by_pass_c_reg, :dout] => :agc_cycle_3_by_pass_ok_c
  port [:cycle_3_by_pass_c_reg, :scan_out] => :cycle_3_by_pass_c_reg_scanout

  instance :cmu_any_data_ready_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :byp_valid_in => [:cmu_any_data_ready_reg, :din]
  port :l1clk_pm1 => [:cmu_any_data_ready_reg, :l1clk]
  port :cmu_any_data_ready_reg_scanin => [:cmu_any_data_ready_reg, :scan_in]
  port :siclk => [:cmu_any_data_ready_reg, :siclk]
  port :soclk => [:cmu_any_data_ready_reg, :soclk]
  port [:cmu_any_data_ready_reg, :dout] => :agc_byp_valid
  port [:cmu_any_data_ready_reg, :scan_out] => :cmu_any_data_ready_reg_scanout

  instance :tsm_thrx_kill_by_pass_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :tsm_thrx_kill_by_pass_reg_din => [:tsm_thrx_kill_by_pass_reg, :din]
  port :l1clk => [:tsm_thrx_kill_by_pass_reg, :l1clk]
  port :tsm_thrx_kill_by_pass_reg_scanin => [:tsm_thrx_kill_by_pass_reg, :scan_in]
  port :siclk => [:tsm_thrx_kill_by_pass_reg, :siclk]
  port :soclk => [:tsm_thrx_kill_by_pass_reg, :soclk]
  port [:tsm_thrx_kill_by_pass_reg, :dout] => :tsm_thrx_kill_by_pass_reg_dout
  port [:tsm_thrx_kill_by_pass_reg, :scan_out] => :tsm_thrx_kill_by_pass_reg_scanout

  instance :by_pass_v_f_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :next_by_pass_f_valid => [:by_pass_v_f_reg, :din]
  port :l1clk_pm1 => [:by_pass_v_f_reg, :l1clk]
  port :by_pass_v_f_reg_scanin => [:by_pass_v_f_reg, :scan_in]
  port :siclk => [:by_pass_v_f_reg, :siclk]
  port :soclk => [:by_pass_v_f_reg, :soclk]
  port [:by_pass_v_f_reg, :dout] => :agc_by_pass_valid_unq_f
  port [:by_pass_v_f_reg, :scan_out] => :by_pass_v_f_reg_scanout

  instance :by_pass_v_c_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :next_by_pass_c_valid => [:by_pass_v_c_reg, :din]
  port :l1clk_pm1 => [:by_pass_v_c_reg, :l1clk]
  port :by_pass_v_c_reg_scanin => [:by_pass_v_c_reg, :scan_in]
  port :siclk => [:by_pass_v_c_reg, :siclk]
  port :soclk => [:by_pass_v_c_reg, :soclk]
  port [:by_pass_v_c_reg, :dout] => :agc_by_pass_valid_c
  port [:by_pass_v_c_reg, :scan_out] => :by_pass_v_c_reg_scanout

  instance :by_pass_instr_v_f_reg, IfuFtuAgcCtlMsffCtlMacroWidth4
  port :by_pass_valid_instr_bf => [:by_pass_instr_v_f_reg, :din]
  port :l1clk_pm1 => [:by_pass_instr_v_f_reg, :l1clk]
  port :by_pass_instr_v_f_reg_scanin => [:by_pass_instr_v_f_reg, :scan_in]
  port :siclk => [:by_pass_instr_v_f_reg, :siclk]
  port :soclk => [:by_pass_instr_v_f_reg, :soclk]
  port [:by_pass_instr_v_f_reg, :dout] => :by_pass_instr_v_f_reg_dout
  port [:by_pass_instr_v_f_reg, :scan_out] => :by_pass_instr_v_f_reg_scanout

  instance :by_pass_instr_v_c_reg, IfuFtuAgcCtlMsffCtlMacroWidth4
  port :by_pass_valid_instr_f => [:by_pass_instr_v_c_reg, :din]
  port :l1clk_pm1 => [:by_pass_instr_v_c_reg, :l1clk]
  port :by_pass_instr_v_c_reg_scanin => [:by_pass_instr_v_c_reg, :scan_in]
  port :siclk => [:by_pass_instr_v_c_reg, :siclk]
  port :soclk => [:by_pass_instr_v_c_reg, :soclk]
  port [:by_pass_instr_v_c_reg, :dout] => :by_pass_instr_v_c_reg_dout
  port [:by_pass_instr_v_c_reg, :scan_out] => :by_pass_instr_v_c_reg_scanout

  instance :bus_first_reg, IfuFtuAgcCtlMsffCtlMacroWidth4
  port :bus_first_reg_din => [:bus_first_reg, :din]
  port :l1clk_pm1 => [:bus_first_reg, :l1clk]
  port :bus_first_reg_scanin => [:bus_first_reg, :scan_in]
  port :siclk => [:bus_first_reg, :siclk]
  port :soclk => [:bus_first_reg, :soclk]
  port [:bus_first_reg, :dout] => :bus_first_reg_dout
  port [:bus_first_reg, :scan_out] => :bus_first_reg_scanout

  instance :thrx_sf_kill_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :thrx_sf_kill_reg_din => [:thrx_sf_kill_reg, :din]
  port :l1clk => [:thrx_sf_kill_reg, :l1clk]
  port :thrx_sf_kill_reg_scanin => [:thrx_sf_kill_reg, :scan_in]
  port :siclk => [:thrx_sf_kill_reg, :siclk]
  port :soclk => [:thrx_sf_kill_reg, :soclk]
  port [:thrx_sf_kill_reg, :dout] => :thrx_sf_kill_reg_dout
  port [:thrx_sf_kill_reg, :scan_out] => :thrx_sf_kill_reg_scanout

  instance :mbist_data_in_reg, IfuFtuAgcCtlMsffCtlMacroWidth16
  port :mbist_data_in_reg_din => [:mbist_data_in_reg, :din]
  port :l1clk => [:mbist_data_in_reg, :l1clk]
  port :mbist_data_in_reg_scanin => [:mbist_data_in_reg, :scan_in]
  port :siclk => [:mbist_data_in_reg, :siclk]
  port :soclk => [:mbist_data_in_reg, :soclk]
  port [:mbist_data_in_reg, :dout] => :mbist_data_in_reg_dout
  port [:mbist_data_in_reg, :scan_out] => :mbist_data_in_reg_scanout

  instance :cmu_fill_wrway_reg, IfuFtuAgcCtlMsffCtlMacroWidth3
  port :cmu_fill_wrway => [:cmu_fill_wrway_reg, :din]
  port :l1clk => [:cmu_fill_wrway_reg, :l1clk]
  port :cmu_fill_wrway_reg_scanin => [:cmu_fill_wrway_reg, :scan_in]
  port :siclk => [:cmu_fill_wrway_reg, :siclk]
  port :soclk => [:cmu_fill_wrway_reg, :soclk]
  port [:cmu_fill_wrway_reg, :dout] => :cmu_fill_wrway_reg_dout
  port [:cmu_fill_wrway_reg, :scan_out] => :cmu_fill_wrway_reg_scanout

  instance :asi_mbist_way_f_reg, IfuFtuAgcCtlMsffCtlMacroWidth3
  port :agc_fill_wrway_bf => [:asi_mbist_way_f_reg, :din]
  port :l1clk_pm1 => [:asi_mbist_way_f_reg, :l1clk]
  port :asi_mbist_way_f_reg_scanin => [:asi_mbist_way_f_reg, :scan_in]
  port :siclk => [:asi_mbist_way_f_reg, :siclk]
  port :soclk => [:asi_mbist_way_f_reg, :soclk]
  port [:asi_mbist_way_f_reg, :dout] => :asi_mbist_way_f_reg_dout
  port [:asi_mbist_way_f_reg, :scan_out] => :asi_mbist_way_f_reg_scanout

  instance :vl_data_reg, IfuFtuAgcCtlMsffCtlMacroWidth2
  port :vl_data => [:vl_data_reg, :din]
  port :l1clk_pm1 => [:vl_data_reg, :l1clk]
  port :vl_data_reg_scanin => [:vl_data_reg, :scan_in]
  port :siclk => [:vl_data_reg, :siclk]
  port :soclk => [:vl_data_reg, :soclk]
  port [:vl_data_reg, :dout] => :vl_data_reg_dout
  port [:vl_data_reg, :scan_out] => :vl_data_reg_scanout

  instance :itlb_valid_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :agd_itlb_valid_f => [:itlb_valid_reg, :din]
  port :l1clk => [:itlb_valid_reg, :l1clk]
  port :itlb_valid_reg_scanin => [:itlb_valid_reg, :scan_in]
  port :siclk => [:itlb_valid_reg, :siclk]
  port :soclk => [:itlb_valid_reg, :soclk]
  port [:itlb_valid_reg, :dout] => :itlb_valid_reg_dout
  port [:itlb_valid_reg, :scan_out] => :itlb_valid_reg_scanout

  instance :itlb_valid_dupl_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :agd_itlb_valid_dupl_f => [:itlb_valid_dupl_reg, :din]
  port :l1clk => [:itlb_valid_dupl_reg, :l1clk]
  port :itlb_valid_dupl_reg_scanin => [:itlb_valid_dupl_reg, :scan_in]
  port :siclk => [:itlb_valid_dupl_reg, :siclk]
  port :soclk => [:itlb_valid_dupl_reg, :soclk]
  port [:itlb_valid_dupl_reg, :dout] => :itlb_valid_dupl_reg_dout
  port [:itlb_valid_dupl_reg, :scan_out] => :itlb_valid_dupl_reg_scanout

  instance :va_hole_excp_c_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :next_va_hole_excp => [:va_hole_excp_c_reg, :din]
  port :l1clk_pm1 => [:va_hole_excp_c_reg, :l1clk]
  port :va_hole_excp_c_reg_scanin => [:va_hole_excp_c_reg, :scan_in]
  port :siclk => [:va_hole_excp_c_reg, :siclk]
  port :soclk => [:va_hole_excp_c_reg, :soclk]
  port [:va_hole_excp_c_reg, :dout] => :va_hole_excp_c
  port [:va_hole_excp_c_reg, :scan_out] => :va_hole_excp_c_reg_scanout

  instance :addr_bit_5_bf_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :fill_paddr_bit_5 => [:addr_bit_5_bf_reg, :din]
  port :l1clk => [:addr_bit_5_bf_reg, :l1clk]
  port :addr_bit_5_bf_reg_scanin => [:addr_bit_5_bf_reg, :scan_in]
  port :siclk => [:addr_bit_5_bf_reg, :siclk]
  port :soclk => [:addr_bit_5_bf_reg, :soclk]
  port [:addr_bit_5_bf_reg, :dout] => :phys_addr_bit_5_bf
  port [:addr_bit_5_bf_reg, :scan_out] => :addr_bit_5_bf_reg_scanout

  instance :inv_bit_5_bf_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :inv_paddr_bit_5 => [:inv_bit_5_bf_reg, :din]
  port :l1clk => [:inv_bit_5_bf_reg, :l1clk]
  port :inv_bit_5_bf_reg_scanin => [:inv_bit_5_bf_reg, :scan_in]
  port :siclk => [:inv_bit_5_bf_reg, :siclk]
  port :soclk => [:inv_bit_5_bf_reg, :soclk]
  port [:inv_bit_5_bf_reg, :dout] => :inv_addr_bit_5_bf
  port [:inv_bit_5_bf_reg, :scan_out] => :inv_bit_5_bf_reg_scanout

  instance :wrway_bf_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :next_wrway_bbf => [:wrway_bf_reg, :din]
  port :l1clk_pm1 => [:wrway_bf_reg, :l1clk]
  port :wrway_bf_reg_scanin => [:wrway_bf_reg, :scan_in]
  port :siclk => [:wrway_bf_reg, :siclk]
  port :soclk => [:wrway_bf_reg, :soclk]
  port [:wrway_bf_reg, :dout] => :wrway_bf_reg_dout
  port [:wrway_bf_reg, :scan_out] => :wrway_bf_reg_scanout

  instance :inv_way_bf_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :next_inv_way_bbf => [:inv_way_bf_reg, :din]
  port :l1clk => [:inv_way_bf_reg, :l1clk]
  port :inv_way_bf_reg_scanin => [:inv_way_bf_reg, :scan_in]
  port :siclk => [:inv_way_bf_reg, :siclk]
  port :soclk => [:inv_way_bf_reg, :soclk]
  port [:inv_way_bf_reg, :dout] => :inv_way_bf_reg_dout
  port [:inv_way_bf_reg, :scan_out] => :inv_way_bf_reg_scanout

  instance :inv_way1_bf_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :next_inv_way1_bbf => [:inv_way1_bf_reg, :din]
  port :l1clk => [:inv_way1_bf_reg, :l1clk]
  port :inv_way1_bf_reg_scanin => [:inv_way1_bf_reg, :scan_in]
  port :siclk => [:inv_way1_bf_reg, :siclk]
  port :soclk => [:inv_way1_bf_reg, :soclk]
  port [:inv_way1_bf_reg, :dout] => :inv_way1_bf_reg_dout
  port [:inv_way1_bf_reg, :scan_out] => :inv_way1_bf_reg_scanout

  instance :inv_line_bf_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :next_inv_line => [:inv_line_bf_reg, :din]
  port :l1clk => [:inv_line_bf_reg, :l1clk]
  port :inv_line_bf_reg_scanin => [:inv_line_bf_reg, :scan_in]
  port :siclk => [:inv_line_bf_reg, :siclk]
  port :soclk => [:inv_line_bf_reg, :soclk]
  port [:inv_line_bf_reg, :dout] => :agc_inv_line_bf
  port [:inv_line_bf_reg, :scan_out] => :inv_line_bf_reg_scanout

  instance :evic_line_bf_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :cmu_evic_invalidate => [:evic_line_bf_reg, :din]
  port :l1clk => [:evic_line_bf_reg, :l1clk]
  port :evic_line_bf_reg_scanin => [:evic_line_bf_reg, :scan_in]
  port :siclk => [:evic_line_bf_reg, :siclk]
  port :soclk => [:evic_line_bf_reg, :soclk]
  port [:evic_line_bf_reg, :dout] => :agc_evic_line_bf
  port [:evic_line_bf_reg, :scan_out] => :evic_line_bf_reg_scanout

  instance :data_ready_bf_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :next_data_ready_bbf => [:data_ready_bf_reg, :din]
  port :l1clk_pm1 => [:data_ready_bf_reg, :l1clk]
  port :data_ready_bf_reg_scanin => [:data_ready_bf_reg, :scan_in]
  port :siclk => [:data_ready_bf_reg, :siclk]
  port :soclk => [:data_ready_bf_reg, :soclk]
  port [:data_ready_bf_reg, :dout] => :agc_data_ready_bf
  port [:data_ready_bf_reg, :scan_out] => :data_ready_bf_reg_scanout

  instance :l2_cache_miss_in_reg, IfuFtuAgcCtlMsffCtlMacroWidth5
  port :l2_cache_miss_in_reg_din => [:l2_cache_miss_in_reg, :din]
  port :l1clk_pm1 => [:l2_cache_miss_in_reg, :l1clk]
  port :l2_cache_miss_in_reg_scanin => [:l2_cache_miss_in_reg, :scan_in]
  port :siclk => [:l2_cache_miss_in_reg, :siclk]
  port :soclk => [:l2_cache_miss_in_reg, :soclk]
  port [:l2_cache_miss_in_reg, :dout] => :l2_cache_miss_in_reg_dout
  port [:l2_cache_miss_in_reg, :scan_out] => :l2_cache_miss_in_reg_scanout

  instance :l2_cache_miss_1_reg, IfuFtuAgcCtlMsffCtlMacroWidth5
  port :l2_cache_miss_1_reg_din => [:l2_cache_miss_1_reg, :din]
  port :l1clk_pm1 => [:l2_cache_miss_1_reg, :l1clk]
  port :l2_cache_miss_1_reg_scanin => [:l2_cache_miss_1_reg, :scan_in]
  port :siclk => [:l2_cache_miss_1_reg, :siclk]
  port :soclk => [:l2_cache_miss_1_reg, :soclk]
  port [:l2_cache_miss_1_reg, :dout] => :l2_cache_miss_1_reg_dout
  port [:l2_cache_miss_1_reg, :scan_out] => :l2_cache_miss_1_reg_scanout

  instance :l2_cache_miss_2_reg, IfuFtuAgcCtlMsffCtlMacroWidth5
  port :l2_cache_miss_2_reg_din => [:l2_cache_miss_2_reg, :din]
  port :l1clk_pm1 => [:l2_cache_miss_2_reg, :l1clk]
  port :l2_cache_miss_2_reg_scanin => [:l2_cache_miss_2_reg, :scan_in]
  port :siclk => [:l2_cache_miss_2_reg, :siclk]
  port :soclk => [:l2_cache_miss_2_reg, :soclk]
  port [:l2_cache_miss_2_reg, :dout] => :l2_cache_miss_2_reg_dout
  port [:l2_cache_miss_2_reg, :scan_out] => :l2_cache_miss_2_reg_scanout

  instance :ic_instr_v_reg, IfuFtuAgcCtlMsffCtlMacroWidth4
  port :ic_instr_v_reg_din => [:ic_instr_v_reg, :din]
  port :l1clk_pm1 => [:ic_instr_v_reg, :l1clk]
  port :ic_instr_v_reg_scanin => [:ic_instr_v_reg, :scan_in]
  port :siclk => [:ic_instr_v_reg, :siclk]
  port :soclk => [:ic_instr_v_reg, :soclk]
  port [:ic_instr_v_reg, :dout] => :ic_instr_v_reg_dout
  port [:ic_instr_v_reg, :scan_out] => :ic_instr_v_reg_scanout

  instance :any_instr_v_c_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :next_any_instr_v_c => [:any_instr_v_c_reg, :din]
  port :l1clk_pm1 => [:any_instr_v_c_reg, :l1clk]
  port :any_instr_v_c_reg_scanin => [:any_instr_v_c_reg, :scan_in]
  port :siclk => [:any_instr_v_c_reg, :siclk]
  port :soclk => [:any_instr_v_c_reg, :soclk]
  port [:any_instr_v_c_reg, :dout] => :any_instr_v_c
  port [:any_instr_v_c_reg, :scan_out] => :any_instr_v_c_reg_scanout

  instance :hpstate_reg, IfuFtuAgcCtlMsffCtlMacroWidth16
  port :hpstate_reg_din => [:hpstate_reg, :din]
  port :l1clk => [:hpstate_reg, :l1clk]
  port :hpstate_reg_scanin => [:hpstate_reg, :scan_in]
  port :siclk => [:hpstate_reg, :siclk]
  port :soclk => [:hpstate_reg, :soclk]
  port [:hpstate_reg, :dout] => :hpstate_reg_dout
  port [:hpstate_reg, :scan_out] => :hpstate_reg_scanout

  instance :priv_state_c_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :next_priv_state => [:priv_state_c_reg, :din]
  port :l1clk_pm1 => [:priv_state_c_reg, :l1clk]
  port :priv_state_c_reg_scanin => [:priv_state_c_reg, :scan_in]
  port :siclk => [:priv_state_c_reg, :siclk]
  port :soclk => [:priv_state_c_reg, :soclk]
  port [:priv_state_c_reg, :dout] => :agc_priv_state_c
  port [:priv_state_c_reg, :scan_out] => :priv_state_c_reg_scanout

  instance :tlb_parity_reg, IfuFtuAgcCtlMsffCtlMacroWidth6
  port :tlb_parity_reg_din => [:tlb_parity_reg, :din]
  port :l1clk => [:tlb_parity_reg, :l1clk]
  port :tlb_parity_reg_scanin => [:tlb_parity_reg, :scan_in]
  port :siclk => [:tlb_parity_reg, :siclk]
  port :soclk => [:tlb_parity_reg, :soclk]
  port [:tlb_parity_reg, :dout] => :tlb_parity_reg_dout
  port [:tlb_parity_reg, :scan_out] => :tlb_parity_reg_scanout

  instance :itlb_cam_vld_c_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :ftp_itlb_cam_vld_f => [:itlb_cam_vld_c_reg, :din]
  port :l1clk_pm1 => [:itlb_cam_vld_c_reg, :l1clk]
  port :itlb_cam_vld_c_reg_scanin => [:itlb_cam_vld_c_reg, :scan_in]
  port :siclk => [:itlb_cam_vld_c_reg, :siclk]
  port :soclk => [:itlb_cam_vld_c_reg, :soclk]
  port [:itlb_cam_vld_c_reg, :dout] => :itlb_cam_vld_c
  port [:itlb_cam_vld_c_reg, :scan_out] => :itlb_cam_vld_c_reg_scanout

  instance :cerer_en_reg, IfuFtuAgcCtlMsffCtlMacroWidth9
  port :cerer_en_reg_din => [:cerer_en_reg, :din]
  port :l1clk => [:cerer_en_reg, :l1clk]
  port :cerer_en_reg_scanin => [:cerer_en_reg, :scan_in]
  port :siclk => [:cerer_en_reg, :siclk]
  port :soclk => [:cerer_en_reg, :soclk]
  port [:cerer_en_reg, :dout] => :cerer_en_reg_dout
  port [:cerer_en_reg, :scan_out] => :cerer_en_reg_scanout

  instance :itc_real_f_reg, IfuFtuAgcCtlMsffCtlMacroWidth2
  port :itc_real_f_reg_din => [:itc_real_f_reg, :din]
  port :l1clk_pm1 => [:itc_real_f_reg, :l1clk]
  port :itc_real_f_reg_scanin => [:itc_real_f_reg, :scan_in]
  port :siclk => [:itc_real_f_reg, :siclk]
  port :soclk => [:itc_real_f_reg, :soclk]
  port [:itc_real_f_reg, :dout] => :itc_real_f_reg_dout
  port [:itc_real_f_reg, :scan_out] => :itc_real_f_reg_scanout

  instance :itc_real_c_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :agc_itc_real_f => [:itc_real_c_reg, :din]
  port :l1clk_pm1 => [:itc_real_c_reg, :l1clk]
  port :itc_real_c_reg_scanin => [:itc_real_c_reg, :scan_in]
  port :siclk => [:itc_real_c_reg, :siclk]
  port :soclk => [:itc_real_c_reg, :soclk]
  port [:itc_real_c_reg, :dout] => :agc_itc_real_c
  port [:itc_real_c_reg, :scan_out] => :itc_real_c_reg_scanout

  instance :cntx_sel_reg, IfuFtuAgcCtlMsffCtlMacroWidth16
  port :cntx_sel_reg_din => [:cntx_sel_reg, :din]
  port :l1clk => [:cntx_sel_reg, :l1clk]
  port :cntx_sel_reg_scanin => [:cntx_sel_reg, :scan_in]
  port :siclk => [:cntx_sel_reg, :siclk]
  port :soclk => [:cntx_sel_reg, :soclk]
  port [:cntx_sel_reg, :dout] => :cntx_sel_reg_dout
  port [:cntx_sel_reg, :scan_out] => :cntx_sel_reg_scanout

  instance :lsu_no_icm_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :lsu_ifu_no_miss => [:lsu_no_icm_reg, :din]
  port :l1clk => [:lsu_no_icm_reg, :l1clk]
  port :lsu_no_icm_reg_scanin => [:lsu_no_icm_reg, :scan_in]
  port :siclk => [:lsu_no_icm_reg, :siclk]
  port :soclk => [:lsu_no_icm_reg, :soclk]
  port [:lsu_no_icm_reg, :dout] => :lsu_no_icm_reg_dout
  port [:lsu_no_icm_reg, :scan_out] => :lsu_no_icm_reg_scanout

  instance :ic_enable_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :lsu_ic_enable => [:ic_enable_reg, :din]
  port :l1clk => [:ic_enable_reg, :l1clk]
  port :ic_enable_reg_scanin => [:ic_enable_reg, :scan_in]
  port :siclk => [:ic_enable_reg, :siclk]
  port :soclk => [:ic_enable_reg, :soclk]
  port [:ic_enable_reg, :dout] => :ic_enable_reg_dout
  port [:ic_enable_reg, :scan_out] => :ic_enable_reg_scanout

  instance :thr_c_ic_enable_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :next_ic_enable_thr_c => [:thr_c_ic_enable_reg, :din]
  port :l1clk_pm1 => [:thr_c_ic_enable_reg, :l1clk]
  port :thr_c_ic_enable_reg_scanin => [:thr_c_ic_enable_reg, :scan_in]
  port :siclk => [:thr_c_ic_enable_reg, :siclk]
  port :soclk => [:thr_c_ic_enable_reg, :soclk]
  port [:thr_c_ic_enable_reg, :dout] => :agc_ic_enable_thr_c
  port [:thr_c_ic_enable_reg, :scan_out] => :thr_c_ic_enable_reg_scanout

  instance :thr_c_ic_disable_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :next_ic_enable_thr_c_l => [:thr_c_ic_disable_reg, :din]
  port :l1clk_pm1 => [:thr_c_ic_disable_reg, :l1clk]
  port :thr_c_ic_disable_reg_scanin => [:thr_c_ic_disable_reg, :scan_in]
  port :siclk => [:thr_c_ic_disable_reg, :siclk]
  port :soclk => [:thr_c_ic_disable_reg, :soclk]
  port [:thr_c_ic_disable_reg, :dout] => :agc_ic_disable_thr_c
  port [:thr_c_ic_disable_reg, :scan_out] => :thr_c_ic_disable_reg_scanout

  instance :dff_8b_prty_7, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :dff_8b_prty_7_din => [:dff_8b_prty_7, :din]
  port :l1clk_out => [:dff_8b_prty_7, :l1clk]
  port :dff_8b_prty_7_scanin => [:dff_8b_prty_7, :scan_in]
  port :siclk => [:dff_8b_prty_7, :siclk]
  port :soclk => [:dff_8b_prty_7, :soclk]
  port [:dff_8b_prty_7, :dout] => :dff_8b_prty_7_dout
  port [:dff_8b_prty_7, :scan_out] => :dff_8b_prty_7_scanout

  instance :dff_8b_prty_5, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :dff_8b_prty_5_din => [:dff_8b_prty_5, :din]
  port :l1clk_out => [:dff_8b_prty_5, :l1clk]
  port :dff_8b_prty_5_scanin => [:dff_8b_prty_5, :scan_in]
  port :siclk => [:dff_8b_prty_5, :siclk]
  port :soclk => [:dff_8b_prty_5, :soclk]
  port [:dff_8b_prty_5, :dout] => :dff_8b_prty_5_dout
  port [:dff_8b_prty_5, :scan_out] => :dff_8b_prty_5_scanout

  instance :dff_8b_prty_3, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :dff_8b_prty_3_din => [:dff_8b_prty_3, :din]
  port :l1clk_out => [:dff_8b_prty_3, :l1clk]
  port :dff_8b_prty_3_scanin => [:dff_8b_prty_3, :scan_in]
  port :siclk => [:dff_8b_prty_3, :siclk]
  port :soclk => [:dff_8b_prty_3, :soclk]
  port [:dff_8b_prty_3, :dout] => :dff_8b_prty_3_dout
  port [:dff_8b_prty_3, :scan_out] => :dff_8b_prty_3_scanout

  instance :dff_8b_prty_1, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :dff_8b_prty_1_din => [:dff_8b_prty_1, :din]
  port :l1clk_out => [:dff_8b_prty_1, :l1clk]
  port :dff_8b_prty_1_scanin => [:dff_8b_prty_1, :scan_in]
  port :siclk => [:dff_8b_prty_1, :siclk]
  port :soclk => [:dff_8b_prty_1, :soclk]
  port [:dff_8b_prty_1, :dout] => :dff_8b_prty_1_dout
  port [:dff_8b_prty_1, :scan_out] => :dff_8b_prty_1_scanout

  instance :asi_sel_word_reg, IfuFtuAgcCtlMsffCtlMacroWidth4
  port :asi_sel_word_reg_din => [:asi_sel_word_reg, :din]
  port :l1clk => [:asi_sel_word_reg, :l1clk]
  port :asi_sel_word_reg_scanin => [:asi_sel_word_reg, :scan_in]
  port :siclk => [:asi_sel_word_reg, :siclk]
  port :soclk => [:asi_sel_word_reg, :soclk]
  port [:asi_sel_word_reg, :dout] => :asi_sel_word_reg_dout
  port [:asi_sel_word_reg, :scan_out] => :asi_sel_word_reg_scanout

  instance :fetch_way_p_reg, IfuFtuAgcCtlMsffCtlMacroWidth3
  port :fetch_way_p_in => [:fetch_way_p_reg, :din]
  port :l1clk_pm1 => [:fetch_way_p_reg, :l1clk]
  port :fetch_way_p_reg_scanin => [:fetch_way_p_reg, :scan_in]
  port :siclk => [:fetch_way_p_reg, :siclk]
  port :soclk => [:fetch_way_p_reg, :soclk]
  port [:fetch_way_p_reg, :dout] => :fetch_way_p_reg_dout
  port [:fetch_way_p_reg, :scan_out] => :fetch_way_p_reg_scanout

  instance :valid_err_way_p_reg, IfuFtuAgcCtlMsffCtlMacroWidth3
  port :valid_err_way_p_in => [:valid_err_way_p_reg, :din]
  port :l1clk_pm1 => [:valid_err_way_p_reg, :l1clk]
  port :valid_err_way_p_reg_scanin => [:valid_err_way_p_reg, :scan_in]
  port :siclk => [:valid_err_way_p_reg, :siclk]
  port :soclk => [:valid_err_way_p_reg, :soclk]
  port [:valid_err_way_p_reg, :dout] => :valid_err_way_p_reg_dout
  port [:valid_err_way_p_reg, :scan_out] => :valid_err_way_p_reg_scanout

  instance :tag_pe_way, IfuFtuAgcCtlMsffCtlMacroWidth3
  port :perr_way_p_in => [:tag_pe_way, :din]
  port :l1clk_pm1 => [:tag_pe_way, :l1clk]
  port :tag_pe_way_scanin => [:tag_pe_way, :scan_in]
  port :siclk => [:tag_pe_way, :siclk]
  port :soclk => [:tag_pe_way, :soclk]
  port [:tag_pe_way, :dout] => :tag_pe_way_dout
  port [:tag_pe_way, :scan_out] => :tag_pe_way_scanout

  instance :tag_perror_en_reg, IfuFtuAgcCtlMsffCtlMacroWidth3
  port :tag_perror_en_reg_din => [:tag_perror_en_reg, :din]
  port :l1clk_pm1 => [:tag_perror_en_reg, :l1clk]
  port :tag_perror_en_reg_scanin => [:tag_perror_en_reg, :scan_in]
  port :siclk => [:tag_perror_en_reg, :siclk]
  port :soclk => [:tag_perror_en_reg, :soclk]
  port [:tag_perror_en_reg, :dout] => :tag_perror_en_reg_dout
  port [:tag_perror_en_reg, :scan_out] => :tag_perror_en_reg_scanout

  instance :way_thr0_keep_reg, IfuFtuAgcCtlMsffCtlMacroWidth3
  port :thr0_excp_way_in => [:way_thr0_keep_reg, :din]
  port :l1clk_pm1 => [:way_thr0_keep_reg, :l1clk]
  port :way_thr0_keep_reg_scanin => [:way_thr0_keep_reg, :scan_in]
  port :siclk => [:way_thr0_keep_reg, :siclk]
  port :soclk => [:way_thr0_keep_reg, :soclk]
  port [:way_thr0_keep_reg, :dout] => :way_thr0_keep_reg_dout
  port [:way_thr0_keep_reg, :scan_out] => :way_thr0_keep_reg_scanout

  instance :way_thr1_keep_reg, IfuFtuAgcCtlMsffCtlMacroWidth3
  port :thr1_excp_way_in => [:way_thr1_keep_reg, :din]
  port :l1clk_pm1 => [:way_thr1_keep_reg, :l1clk]
  port :way_thr1_keep_reg_scanin => [:way_thr1_keep_reg, :scan_in]
  port :siclk => [:way_thr1_keep_reg, :siclk]
  port :soclk => [:way_thr1_keep_reg, :soclk]
  port [:way_thr1_keep_reg, :dout] => :way_thr1_keep_reg_dout
  port [:way_thr1_keep_reg, :scan_out] => :way_thr1_keep_reg_scanout

  instance :way_thr2_keep_reg, IfuFtuAgcCtlMsffCtlMacroWidth3
  port :thr2_excp_way_in => [:way_thr2_keep_reg, :din]
  port :l1clk_pm1 => [:way_thr2_keep_reg, :l1clk]
  port :way_thr2_keep_reg_scanin => [:way_thr2_keep_reg, :scan_in]
  port :siclk => [:way_thr2_keep_reg, :siclk]
  port :soclk => [:way_thr2_keep_reg, :soclk]
  port [:way_thr2_keep_reg, :dout] => :way_thr2_keep_reg_dout
  port [:way_thr2_keep_reg, :scan_out] => :way_thr2_keep_reg_scanout

  instance :way_thr3_keep_reg, IfuFtuAgcCtlMsffCtlMacroWidth3
  port :thr3_excp_way_in => [:way_thr3_keep_reg, :din]
  port :l1clk_pm1 => [:way_thr3_keep_reg, :l1clk]
  port :way_thr3_keep_reg_scanin => [:way_thr3_keep_reg, :scan_in]
  port :siclk => [:way_thr3_keep_reg, :siclk]
  port :soclk => [:way_thr3_keep_reg, :soclk]
  port [:way_thr3_keep_reg, :dout] => :way_thr3_keep_reg_dout
  port [:way_thr3_keep_reg, :scan_out] => :way_thr3_keep_reg_scanout

  instance :way_thr4_keep_reg, IfuFtuAgcCtlMsffCtlMacroWidth3
  port :thr4_excp_way_in => [:way_thr4_keep_reg, :din]
  port :l1clk_pm1 => [:way_thr4_keep_reg, :l1clk]
  port :way_thr4_keep_reg_scanin => [:way_thr4_keep_reg, :scan_in]
  port :siclk => [:way_thr4_keep_reg, :siclk]
  port :soclk => [:way_thr4_keep_reg, :soclk]
  port [:way_thr4_keep_reg, :dout] => :way_thr4_keep_reg_dout
  port [:way_thr4_keep_reg, :scan_out] => :way_thr4_keep_reg_scanout

  instance :way_thr5_keep_reg, IfuFtuAgcCtlMsffCtlMacroWidth3
  port :thr5_excp_way_in => [:way_thr5_keep_reg, :din]
  port :l1clk_pm1 => [:way_thr5_keep_reg, :l1clk]
  port :way_thr5_keep_reg_scanin => [:way_thr5_keep_reg, :scan_in]
  port :siclk => [:way_thr5_keep_reg, :siclk]
  port :soclk => [:way_thr5_keep_reg, :soclk]
  port [:way_thr5_keep_reg, :dout] => :way_thr5_keep_reg_dout
  port [:way_thr5_keep_reg, :scan_out] => :way_thr5_keep_reg_scanout

  instance :way_thr6_keep_reg, IfuFtuAgcCtlMsffCtlMacroWidth3
  port :thr6_excp_way_in => [:way_thr6_keep_reg, :din]
  port :l1clk_pm1 => [:way_thr6_keep_reg, :l1clk]
  port :way_thr6_keep_reg_scanin => [:way_thr6_keep_reg, :scan_in]
  port :siclk => [:way_thr6_keep_reg, :siclk]
  port :soclk => [:way_thr6_keep_reg, :soclk]
  port [:way_thr6_keep_reg, :dout] => :way_thr6_keep_reg_dout
  port [:way_thr6_keep_reg, :scan_out] => :way_thr6_keep_reg_scanout

  instance :way_thr7_keep_reg, IfuFtuAgcCtlMsffCtlMacroWidth3
  port :thr7_excp_way_in => [:way_thr7_keep_reg, :din]
  port :l1clk_pm1 => [:way_thr7_keep_reg, :l1clk]
  port :way_thr7_keep_reg_scanin => [:way_thr7_keep_reg, :scan_in]
  port :siclk => [:way_thr7_keep_reg, :siclk]
  port :soclk => [:way_thr7_keep_reg, :soclk]
  port [:way_thr7_keep_reg, :dout] => :way_thr7_keep_reg_dout
  port [:way_thr7_keep_reg, :scan_out] => :way_thr7_keep_reg_scanout

  instance :excp_way_d_reg, IfuFtuAgcCtlMsffCtlMacroWidth4
  port :excp_way_d_reg_din => [:excp_way_d_reg, :din]
  port :l1clk_pm1 => [:excp_way_d_reg, :l1clk]
  port :excp_way_d_reg_scanin => [:excp_way_d_reg, :scan_in]
  port :siclk => [:excp_way_d_reg, :siclk]
  port :soclk => [:excp_way_d_reg, :soclk]
  port [:excp_way_d_reg, :dout] => :excp_way_d_reg_dout
  port [:excp_way_d_reg, :scan_out] => :excp_way_d_reg_scanout

  instance :excp_tid_d_reg, IfuFtuAgcCtlMsffCtlMacroWidth3
  port :excp_tid_d_in => [:excp_tid_d_reg, :din]
  port :l1clk_pm1 => [:excp_tid_d_reg, :l1clk]
  port :excp_tid_d_reg_scanin => [:excp_tid_d_reg, :scan_in]
  port :siclk => [:excp_tid_d_reg, :siclk]
  port :soclk => [:excp_tid_d_reg, :soclk]
  port [:excp_tid_d_reg, :dout] => :excp_tid_d_reg_dout
  port [:excp_tid_d_reg, :scan_out] => :excp_tid_d_reg_scanout

  instance :itlb_busy_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :next_itlb_busy => [:itlb_busy_reg, :din]
  port :l1clk_pm1 => [:itlb_busy_reg, :l1clk]
  port :itlb_busy_reg_scanin => [:itlb_busy_reg, :scan_in]
  port :siclk => [:itlb_busy_reg, :siclk]
  port :soclk => [:itlb_busy_reg, :soclk]
  port [:itlb_busy_reg, :dout] => :itlb_busy_bf
  port [:itlb_busy_reg, :scan_out] => :itlb_busy_reg_scanout

  instance :itlb_busy_f_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :itlb_busy_bf => [:itlb_busy_f_reg, :din]
  port :l1clk_pm1 => [:itlb_busy_f_reg, :l1clk]
  port :itlb_busy_f_reg_scanin => [:itlb_busy_f_reg, :scan_in]
  port :siclk => [:itlb_busy_f_reg, :siclk]
  port :soclk => [:itlb_busy_f_reg, :soclk]
  port [:itlb_busy_f_reg, :dout] => :itlb_busy_f
  port [:itlb_busy_f_reg, :scan_out] => :itlb_busy_f_reg_scanout

  instance :ith_det_req_ff_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :ith_det_req_bbf => [:ith_det_req_ff_reg, :din]
  port :l1clk_pm1 => [:ith_det_req_ff_reg, :l1clk]
  port :ith_det_req_ff_reg_scanin => [:ith_det_req_ff_reg, :scan_in]
  port :siclk => [:ith_det_req_ff_reg, :siclk]
  port :soclk => [:ith_det_req_ff_reg, :soclk]
  port [:ith_det_req_ff_reg, :dout] => :ith_det_req_ff
  port [:ith_det_req_ff_reg, :scan_out] => :ith_det_req_ff_reg_scanout

  instance :enabled_thr_reg_dup, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :next_enabled_thread => [:enabled_thr_reg_dup, :din]
  port :l1clk => [:enabled_thr_reg_dup, :l1clk]
  port :enabled_thr_reg_dup_scanin => [:enabled_thr_reg_dup, :scan_in]
  port :siclk => [:enabled_thr_reg_dup, :siclk]
  port :soclk => [:enabled_thr_reg_dup, :soclk]
  port [:enabled_thr_reg_dup, :dout] => :enabled_thr_reg_dup_dout
  port [:enabled_thr_reg_dup, :scan_out] => :enabled_thr_reg_dup_scanout

  instance :single_thread_active_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :next_single_thread_active => [:single_thread_active_reg, :din]
  port :l1clk => [:single_thread_active_reg, :l1clk]
  port :single_thread_active_reg_scanin => [:single_thread_active_reg, :scan_in]
  port :siclk => [:single_thread_active_reg, :siclk]
  port :soclk => [:single_thread_active_reg, :soclk]
  port [:single_thread_active_reg, :dout] => :single_thread_active
  port [:single_thread_active_reg, :scan_out] => :single_thread_active_reg_scanout

  instance :invalidation_req_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :next_invalidation_req => [:invalidation_req_reg, :din]
  port :l1clk => [:invalidation_req_reg, :l1clk]
  port :invalidation_req_reg_scanin => [:invalidation_req_reg, :scan_in]
  port :siclk => [:invalidation_req_reg, :siclk]
  port :soclk => [:invalidation_req_reg, :soclk]
  port [:invalidation_req_reg, :dout] => :invalidation_req_reg_dout
  port [:invalidation_req_reg, :scan_out] => :invalidation_req_reg_scanout

  instance :invalidation_req_dup_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :next_invalidation_req => [:invalidation_req_dup_reg, :din]
  port :l1clk => [:invalidation_req_dup_reg, :l1clk]
  port :invalidation_req_dup_reg_scanin => [:invalidation_req_dup_reg, :scan_in]
  port :siclk => [:invalidation_req_dup_reg, :siclk]
  port :soclk => [:invalidation_req_dup_reg, :soclk]
  port [:invalidation_req_dup_reg, :dout] => :invalidation_req_dup_reg_dout
  port [:invalidation_req_dup_reg, :scan_out] => :invalidation_req_dup_reg_scanout

  instance :invalidation_req_c_reg, IfuFtuAgcCtlMsffCtlMacroWidth1
  port :invalidation_req_f => [:invalidation_req_c_reg, :din]
  port :l1clk => [:invalidation_req_c_reg, :l1clk]
  port :invalidation_req_c_reg_scanin => [:invalidation_req_c_reg, :scan_in]
  port :siclk => [:invalidation_req_c_reg, :siclk]
  port :soclk => [:invalidation_req_c_reg, :soclk]
  port [:invalidation_req_c_reg, :dout] => :invalidation_req_c
  port [:invalidation_req_c_reg, :scan_out] => :invalidation_req_c_reg_scanout

  instance :thrx_inv_kill_reg, IfuFtuAgcCtlMsffCtlMacroWidth8
  port :thrx_inv_kill_reg_din => [:thrx_inv_kill_reg, :din]
  port :l1clk => [:thrx_inv_kill_reg, :l1clk]
  port :thrx_inv_kill_reg_scanin => [:thrx_inv_kill_reg, :scan_in]
  port :siclk => [:thrx_inv_kill_reg, :siclk]
  port :soclk => [:thrx_inv_kill_reg, :soclk]
  port [:thrx_inv_kill_reg, :dout] => :thrx_inv_kill_reg_dout
  port [:thrx_inv_kill_reg, :scan_out] => :thrx_inv_kill_reg_scanout

  instance :spares, IfuFtuAgcCtlSpareCtlMacroNum8
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  instance :mbist_output, IfuFtuAgcCtlMsffCtlMacroWidth6
  port :mbist_output_din => [:mbist_output, :din]
  port :l1clk => [:mbist_output, :l1clk]
  port :mbist_output_scanin => [:mbist_output, :scan_in]
  port :siclk => [:mbist_output, :siclk]
  port :soclk => [:mbist_output, :soclk]
  port [:mbist_output, :dout] => :mbist_output_dout
  port [:mbist_output, :scan_out] => :mbist_output_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    thr0_first_level_sel_bf <= ((thr0_trap_pcaddr_is_valid_bf | thr0_lsu_sync_bf) | thr0_replay_pc)
    agc_thr0_br_misp_f <= thr0_br_misp_f
    thr1_first_level_sel_bf <= ((thr1_trap_pcaddr_is_valid_bf | thr1_lsu_sync_bf) | thr1_replay_pc)
    agc_thr1_br_misp_f <= thr1_br_misp_f
    thr2_first_level_sel_bf <= ((thr2_trap_pcaddr_is_valid_bf | thr2_lsu_sync_bf) | thr2_replay_pc)
    agc_thr2_br_misp_f <= thr2_br_misp_f
    thr3_first_level_sel_bf <= ((thr3_trap_pcaddr_is_valid_bf | thr3_lsu_sync_bf) | thr3_replay_pc)
    agc_thr3_br_misp_f <= thr3_br_misp_f
    thr4_first_level_sel_bf <= ((thr4_trap_pcaddr_is_valid_bf | thr4_lsu_sync_bf) | thr4_replay_pc)
    agc_thr4_br_misp_f <= thr4_br_misp_f
    thr5_first_level_sel_bf <= ((thr5_trap_pcaddr_is_valid_bf | thr5_lsu_sync_bf) | thr5_replay_pc)
    agc_thr5_br_misp_f <= thr5_br_misp_f
    thr6_first_level_sel_bf <= ((thr6_trap_pcaddr_is_valid_bf | thr6_lsu_sync_bf) | thr6_replay_pc)
    agc_thr6_br_misp_f <= thr6_br_misp_f
    thr7_first_level_sel_bf <= ((thr7_trap_pcaddr_is_valid_bf | thr7_lsu_sync_bf) | thr7_replay_pc)
    agc_thr7_br_misp_f <= thr7_br_misp_f
    thr0_trap_pcaddr_is_valid_bf <= (tlu_trap_pc_0_valid & trap_thread_g0_0_0)
    thr1_trap_pcaddr_is_valid_bf <= (tlu_trap_pc_0_valid & trap_thread_g0_1_1)
    thr2_trap_pcaddr_is_valid_bf <= (tlu_trap_pc_0_valid & trap_thread_g0_2_2)
    thr3_trap_pcaddr_is_valid_bf <= (tlu_trap_pc_0_valid & trap_thread_g0_3_3)
    thr4_trap_pcaddr_is_valid_bf <= (tlu_trap_pc_1_valid & trap_thread_g1_0_0)
    thr5_trap_pcaddr_is_valid_bf <= (tlu_trap_pc_1_valid & trap_thread_g1_1_1)
    thr6_trap_pcaddr_is_valid_bf <= (tlu_trap_pc_1_valid & trap_thread_g1_2_2)
    thr7_trap_pcaddr_is_valid_bf <= (tlu_trap_pc_1_valid & trap_thread_g1_3_3)
    thr0_sf_is_valid_bf <= ((tlu_retry[0] & trap_thread_g0_0_0) & tlu_trap_pc_0_valid)
    thr1_sf_is_valid_bf <= ((tlu_retry[0] & trap_thread_g0_1_1) & tlu_trap_pc_0_valid)
    thr2_sf_is_valid_bf <= ((tlu_retry[0] & trap_thread_g0_2_2) & tlu_trap_pc_0_valid)
    thr3_sf_is_valid_bf <= ((tlu_retry[0] & trap_thread_g0_3_3) & tlu_trap_pc_0_valid)
    thr4_sf_is_valid_bf <= ((tlu_retry[1] & trap_thread_g1_0_0) & tlu_trap_pc_1_valid)
    thr5_sf_is_valid_bf <= ((tlu_retry[1] & trap_thread_g1_1_1) & tlu_trap_pc_1_valid)
    thr6_sf_is_valid_bf <= ((tlu_retry[1] & trap_thread_g1_2_2) & tlu_trap_pc_1_valid)
    thr7_sf_is_valid_bf <= ((tlu_retry[1] & trap_thread_g1_3_3) & tlu_trap_pc_1_valid)
    thr0_lsu_sync_bf <= load_flush_w_0_0
    thr1_lsu_sync_bf <= load_flush_w_1_1
    thr2_lsu_sync_bf <= load_flush_w_2_2
    thr3_lsu_sync_bf <= load_flush_w_3_3
    thr4_lsu_sync_bf <= load_flush_w_4_4
    thr5_lsu_sync_bf <= load_flush_w_5_5
    thr6_lsu_sync_bf <= load_flush_w_6_6
    thr7_lsu_sync_bf <= load_flush_w_7_7
    br_taken_ff <= (agc_br_taken_m & agc_valid_m)
    br_taken_dup_ff <= (agc_br_taken_dup_m & agc_valid_dup_m)
    thr0_matches_curr_f <= (((~tid0_m[1]) & (~tid0_m[0])) & ftp_curr_fetch_thr_f[0])
    thr1_matches_curr_f <= (((~tid0_m[1]) & tid0_m[0]) & ftp_curr_fetch_thr_f[1])
    thr2_matches_curr_f <= ((tid0_m[1] & (~tid0_m[0])) & ftp_curr_fetch_thr_f[2])
    thr3_matches_curr_f <= ((tid0_m[1] & tid0_m[0]) & ftp_curr_fetch_thr_f[3])
    thr4_matches_curr_f <= (((~tid1_m[1]) & (~tid1_m[0])) & ftp_curr_fetch_thr_f[4])
    thr5_matches_curr_f <= (((~tid1_m[1]) & tid1_m[0]) & ftp_curr_fetch_thr_f[5])
    thr6_matches_curr_f <= ((tid1_m[1] & (~tid1_m[0])) & ftp_curr_fetch_thr_f[6])
    thr7_matches_curr_f <= ((tid1_m[1] & tid1_m[0]) & ftp_curr_fetch_thr_f[7])
    thr0_matches_curr_c <= (((~tid0_m[1]) & (~tid0_m[0])) & curr_fetch_thr_c[0])
    thr1_matches_curr_c <= (((~tid0_m[1]) & tid0_m[0]) & curr_fetch_thr_c[1])
    thr2_matches_curr_c <= ((tid0_m[1] & (~tid0_m[0])) & curr_fetch_thr_c[2])
    thr3_matches_curr_c <= ((tid0_m[1] & tid0_m[0]) & curr_fetch_thr_c[3])
    thr4_matches_curr_c <= (((~tid1_m[1]) & (~tid1_m[0])) & curr_fetch_thr_c[4])
    thr5_matches_curr_c <= (((~tid1_m[1]) & tid1_m[0]) & curr_fetch_thr_c[5])
    thr6_matches_curr_c <= ((tid1_m[1] & (~tid1_m[0])) & curr_fetch_thr_c[6])
    thr7_matches_curr_c <= ((tid1_m[1] & tid1_m[0]) & curr_fetch_thr_c[7])
    thr0_br_misp_f <= (((~tid0_dup_m[1]) & (~tid0_dup_m[0])) & br_taken_dup_ff[0])
    thr1_br_misp_f <= (((~tid0_dup_m[1]) & tid0_dup_m[0]) & br_taken_dup_ff[0])
    thr2_br_misp_f <= ((tid0_dup_m[1] & (~tid0_dup_m[0])) & br_taken_dup_ff[0])
    thr3_br_misp_f <= ((tid0_dup_m[1] & tid0_dup_m[0]) & br_taken_dup_ff[0])
    thr4_br_misp_f <= (((~tid1_dup_m[1]) & (~tid1_dup_m[0])) & br_taken_dup_ff[1])
    thr5_br_misp_f <= (((~tid1_dup_m[1]) & tid1_dup_m[0]) & br_taken_dup_ff[1])
    thr6_br_misp_f <= ((tid1_dup_m[1] & (~tid1_dup_m[0])) & br_taken_dup_ff[1])
    thr7_br_misp_f <= ((tid1_dup_m[1] & tid1_dup_m[0]) & br_taken_dup_ff[1])
    set_thr0_sf_valid_bf <= (thr0_sf_is_valid_bf | (agc_thr0_reset_sf_c & sf_valid_c))
    reset_thr0_sf_valid_bf <= (((ftp_fetch_thr_q_f[0] & (~invalidation_req_f)) | (agc_by_pass_sel_f[0] & agc_by_pass_valid_f)) | tlu_flush_ifu_f[0])
    hold_thr0_sf_valid_bf <= ((~set_thr0_sf_valid_bf) & (~reset_thr0_sf_valid_bf))
    next_thr0_sf_valid_bf <= (set_thr0_sf_valid_bf | (hold_thr0_sf_valid_bf & thr0_sf_valid_f))
    set_thr1_sf_valid_bf <= (thr1_sf_is_valid_bf | (agc_thr1_reset_sf_c & sf_valid_c))
    reset_thr1_sf_valid_bf <= (((ftp_fetch_thr_q_f[1] & (~invalidation_req_f)) | (agc_by_pass_sel_f[1] & agc_by_pass_valid_f)) | tlu_flush_ifu_f[1])
    hold_thr1_sf_valid_bf <= ((~set_thr1_sf_valid_bf) & (~reset_thr1_sf_valid_bf))
    next_thr1_sf_valid_bf <= (set_thr1_sf_valid_bf | (hold_thr1_sf_valid_bf & thr1_sf_valid_f))
    set_thr2_sf_valid_bf <= (thr2_sf_is_valid_bf | (agc_thr2_reset_sf_c & sf_valid_c))
    reset_thr2_sf_valid_bf <= (((ftp_fetch_thr_q_f[2] & (~invalidation_req_f)) | (agc_by_pass_sel_f[2] & agc_by_pass_valid_f)) | tlu_flush_ifu_f[2])
    hold_thr2_sf_valid_bf <= ((~set_thr2_sf_valid_bf) & (~reset_thr2_sf_valid_bf))
    next_thr2_sf_valid_bf <= (set_thr2_sf_valid_bf | (hold_thr2_sf_valid_bf & thr2_sf_valid_f))
    set_thr3_sf_valid_bf <= (thr3_sf_is_valid_bf | (agc_thr3_reset_sf_c & sf_valid_c))
    reset_thr3_sf_valid_bf <= (((ftp_fetch_thr_q_f[3] & (~invalidation_req_f)) | (agc_by_pass_sel_f[3] & agc_by_pass_valid_f)) | tlu_flush_ifu_f[3])
    hold_thr3_sf_valid_bf <= ((~set_thr3_sf_valid_bf) & (~reset_thr3_sf_valid_bf))
    next_thr3_sf_valid_bf <= (set_thr3_sf_valid_bf | (hold_thr3_sf_valid_bf & thr3_sf_valid_f))
    set_thr4_sf_valid_bf <= (thr4_sf_is_valid_bf | (agc_thr4_reset_sf_c & sf_valid_c))
    reset_thr4_sf_valid_bf <= (((ftp_fetch_thr_q_f[4] & (~invalidation_req_f)) | (agc_by_pass_sel_f[4] & agc_by_pass_valid_f)) | tlu_flush_ifu_f[4])
    hold_thr4_sf_valid_bf <= ((~set_thr4_sf_valid_bf) & (~reset_thr4_sf_valid_bf))
    next_thr4_sf_valid_bf <= (set_thr4_sf_valid_bf | (hold_thr4_sf_valid_bf & thr4_sf_valid_f))
    set_thr5_sf_valid_bf <= (thr5_sf_is_valid_bf | (agc_thr5_reset_sf_c & sf_valid_c))
    reset_thr5_sf_valid_bf <= (((ftp_fetch_thr_q_f[5] & (~invalidation_req_f)) | (agc_by_pass_sel_f[5] & agc_by_pass_valid_f)) | tlu_flush_ifu_f[5])
    hold_thr5_sf_valid_bf <= ((~set_thr5_sf_valid_bf) & (~reset_thr5_sf_valid_bf))
    next_thr5_sf_valid_bf <= (set_thr5_sf_valid_bf | (hold_thr5_sf_valid_bf & thr5_sf_valid_f))
    set_thr6_sf_valid_bf <= (thr6_sf_is_valid_bf | (agc_thr6_reset_sf_c & sf_valid_c))
    reset_thr6_sf_valid_bf <= (((ftp_fetch_thr_q_f[6] & (~invalidation_req_f)) | (agc_by_pass_sel_f[6] & agc_by_pass_valid_f)) | tlu_flush_ifu_f[6])
    hold_thr6_sf_valid_bf <= ((~set_thr6_sf_valid_bf) & (~reset_thr6_sf_valid_bf))
    next_thr6_sf_valid_bf <= (set_thr6_sf_valid_bf | (hold_thr6_sf_valid_bf & thr6_sf_valid_f))
    set_thr7_sf_valid_bf <= (thr7_sf_is_valid_bf | (agc_thr7_reset_sf_c & sf_valid_c))
    reset_thr7_sf_valid_bf <= (((ftp_fetch_thr_q_f[7] & (~invalidation_req_f)) | (agc_by_pass_sel_f[7] & agc_by_pass_valid_f)) | tlu_flush_ifu_f[7])
    hold_thr7_sf_valid_bf <= ((~set_thr7_sf_valid_bf) & (~reset_thr7_sf_valid_bf))
    next_thr7_sf_valid_bf <= (set_thr7_sf_valid_bf | (hold_thr7_sf_valid_bf & thr7_sf_valid_f))
    _instr_sf_valid_f_1 = (((ftp_fetch_thr_q_f[0] & thr0_sf_valid_f) | (ftp_fetch_thr_q_f[1] & thr1_sf_valid_f)) | (ftp_fetch_thr_q_f[2] & thr2_sf_valid_f))
    _instr_sf_valid_f_2 = ((_instr_sf_valid_f_1 | (ftp_fetch_thr_q_f[3] & thr3_sf_valid_f)) | (ftp_fetch_thr_q_f[4] & thr4_sf_valid_f))
    _instr_sf_valid_f_3 = ((_instr_sf_valid_f_2 | (ftp_fetch_thr_q_f[5] & thr5_sf_valid_f)) | (ftp_fetch_thr_q_f[6] & thr6_sf_valid_f))
    instr_sf_valid_f <= (_instr_sf_valid_f_3 | (ftp_fetch_thr_q_f[7] & thr7_sf_valid_f))
    _sf_valid_by_pass_bf_4 = (((thr0_sf_valid_f & agc_by_pass_sel_bf[0]) | (thr1_sf_valid_f & agc_by_pass_sel_bf[1])) | (thr2_sf_valid_f & agc_by_pass_sel_bf[2]))
    _sf_valid_by_pass_bf_5 = ((_sf_valid_by_pass_bf_4 | (thr3_sf_valid_f & agc_by_pass_sel_bf[3])) | (thr4_sf_valid_f & agc_by_pass_sel_bf[4]))
    _sf_valid_by_pass_bf_6 = ((_sf_valid_by_pass_bf_5 | (thr5_sf_valid_f & agc_by_pass_sel_bf[5])) | (thr6_sf_valid_f & agc_by_pass_sel_bf[6]))
    sf_valid_by_pass_bf <= (_sf_valid_by_pass_bf_6 | (thr7_sf_valid_f & agc_by_pass_sel_bf[7]))
    ftu_instr_sf_valid_c <= instr_sf_valid_c
    set_thr0_unc_valid_bf <= thr0_unc_is_valid
    reset_thr0_unc_valid_bf <= ((ftp_fetch_thr_q_f[0] | (agc_by_pass_sel_f[0] & agc_by_pass_valid_f)) | tlu_flush_ifu_f[0])
    hold_thr0_unc_valid_bf <= ((~set_thr0_unc_valid_bf) & (~reset_thr0_unc_valid_bf))
    next_thr0_unc_valid_bf <= (set_thr0_unc_valid_bf | (hold_thr0_unc_valid_bf & thr0_unc_valid_f))
    set_thr1_unc_valid_bf <= thr1_unc_is_valid
    reset_thr1_unc_valid_bf <= ((ftp_fetch_thr_q_f[1] | (agc_by_pass_sel_f[1] & agc_by_pass_valid_f)) | tlu_flush_ifu_f[1])
    hold_thr1_unc_valid_bf <= ((~set_thr1_unc_valid_bf) & (~reset_thr1_unc_valid_bf))
    next_thr1_unc_valid_bf <= (set_thr1_unc_valid_bf | (hold_thr1_unc_valid_bf & thr1_unc_valid_f))
    set_thr2_unc_valid_bf <= thr2_unc_is_valid
    reset_thr2_unc_valid_bf <= ((ftp_fetch_thr_q_f[2] | (agc_by_pass_sel_f[2] & agc_by_pass_valid_f)) | tlu_flush_ifu_f[2])
    hold_thr2_unc_valid_bf <= ((~set_thr2_unc_valid_bf) & (~reset_thr2_unc_valid_bf))
    next_thr2_unc_valid_bf <= (set_thr2_unc_valid_bf | (hold_thr2_unc_valid_bf & thr2_unc_valid_f))
    set_thr3_unc_valid_bf <= thr3_unc_is_valid
    reset_thr3_unc_valid_bf <= ((ftp_fetch_thr_q_f[3] | (agc_by_pass_sel_f[3] & agc_by_pass_valid_f)) | tlu_flush_ifu_f[3])
    hold_thr3_unc_valid_bf <= ((~set_thr3_unc_valid_bf) & (~reset_thr3_unc_valid_bf))
    next_thr3_unc_valid_bf <= (set_thr3_unc_valid_bf | (hold_thr3_unc_valid_bf & thr3_unc_valid_f))
    set_thr4_unc_valid_bf <= thr4_unc_is_valid
    reset_thr4_unc_valid_bf <= ((ftp_fetch_thr_q_f[4] | (agc_by_pass_sel_f[4] & agc_by_pass_valid_f)) | tlu_flush_ifu_f[4])
    hold_thr4_unc_valid_bf <= ((~set_thr4_unc_valid_bf) & (~reset_thr4_unc_valid_bf))
    next_thr4_unc_valid_bf <= (set_thr4_unc_valid_bf | (hold_thr4_unc_valid_bf & thr4_unc_valid_f))
    set_thr5_unc_valid_bf <= thr5_unc_is_valid
    reset_thr5_unc_valid_bf <= ((ftp_fetch_thr_q_f[5] | (agc_by_pass_sel_f[5] & agc_by_pass_valid_f)) | tlu_flush_ifu_f[5])
    hold_thr5_unc_valid_bf <= ((~set_thr5_unc_valid_bf) & (~reset_thr5_unc_valid_bf))
    next_thr5_unc_valid_bf <= (set_thr5_unc_valid_bf | (hold_thr5_unc_valid_bf & thr5_unc_valid_f))
    set_thr6_unc_valid_bf <= thr6_unc_is_valid
    reset_thr6_unc_valid_bf <= ((ftp_fetch_thr_q_f[6] | (agc_by_pass_sel_f[6] & agc_by_pass_valid_f)) | tlu_flush_ifu_f[6])
    hold_thr6_unc_valid_bf <= ((~set_thr6_unc_valid_bf) & (~reset_thr6_unc_valid_bf))
    next_thr6_unc_valid_bf <= (set_thr6_unc_valid_bf | (hold_thr6_unc_valid_bf & thr6_unc_valid_f))
    set_thr7_unc_valid_bf <= thr7_unc_is_valid
    reset_thr7_unc_valid_bf <= ((ftp_fetch_thr_q_f[7] | (agc_by_pass_sel_f[7] & agc_by_pass_valid_f)) | tlu_flush_ifu_f[7])
    hold_thr7_unc_valid_bf <= ((~set_thr7_unc_valid_bf) & (~reset_thr7_unc_valid_bf))
    next_thr7_unc_valid_bf <= (set_thr7_unc_valid_bf | (hold_thr7_unc_valid_bf & thr7_unc_valid_f))
    thr0_by_pass_pc_incr_bit5 <= (((agd_thr0_pc_4_2_f[2] & agd_thr0_pc_4_2_f[1]) & agd_thr0_pc_4_2_f[0]) | ((~thr0_unc_valid_f) & agd_thr0_pc_4_2_f[2]))
    thr1_by_pass_pc_incr_bit5 <= (((agd_thr1_pc_4_2_f[2] & agd_thr1_pc_4_2_f[1]) & agd_thr1_pc_4_2_f[0]) | ((~thr1_unc_valid_f) & agd_thr1_pc_4_2_f[2]))
    thr2_by_pass_pc_incr_bit5 <= (((agd_thr2_pc_4_2_f[2] & agd_thr2_pc_4_2_f[1]) & agd_thr2_pc_4_2_f[0]) | ((~thr2_unc_valid_f) & agd_thr2_pc_4_2_f[2]))
    thr3_by_pass_pc_incr_bit5 <= (((agd_thr3_pc_4_2_f[2] & agd_thr3_pc_4_2_f[1]) & agd_thr3_pc_4_2_f[0]) | ((~thr3_unc_valid_f) & agd_thr3_pc_4_2_f[2]))
    thr4_by_pass_pc_incr_bit5 <= (((agd_thr4_pc_4_2_f[2] & agd_thr4_pc_4_2_f[1]) & agd_thr4_pc_4_2_f[0]) | ((~thr4_unc_valid_f) & agd_thr4_pc_4_2_f[2]))
    thr5_by_pass_pc_incr_bit5 <= (((agd_thr5_pc_4_2_f[2] & agd_thr5_pc_4_2_f[1]) & agd_thr5_pc_4_2_f[0]) | ((~thr5_unc_valid_f) & agd_thr5_pc_4_2_f[2]))
    thr6_by_pass_pc_incr_bit5 <= (((agd_thr6_pc_4_2_f[2] & agd_thr6_pc_4_2_f[1]) & agd_thr6_pc_4_2_f[0]) | ((~thr6_unc_valid_f) & agd_thr6_pc_4_2_f[2]))
    thr7_by_pass_pc_incr_bit5 <= (((agd_thr7_pc_4_2_f[2] & agd_thr7_pc_4_2_f[1]) & agd_thr7_pc_4_2_f[0]) | ((~thr7_unc_valid_f) & agd_thr7_pc_4_2_f[2]))
    last_fetch_was_thr0_bf <= (ftp_fetch_thr_q_f[0] & (~agc_by_pass_valid_f))
    last_fetch_was_thr1_bf <= (ftp_fetch_thr_q_f[1] & (~agc_by_pass_valid_f))
    last_fetch_was_thr2_bf <= (ftp_fetch_thr_q_f[2] & (~agc_by_pass_valid_f))
    last_fetch_was_thr3_bf <= (ftp_fetch_thr_q_f[3] & (~agc_by_pass_valid_f))
    last_fetch_was_thr4_bf <= (ftp_fetch_thr_q_f[4] & (~agc_by_pass_valid_f))
    last_fetch_was_thr5_bf <= (ftp_fetch_thr_q_f[5] & (~agc_by_pass_valid_f))
    last_fetch_was_thr6_bf <= (ftp_fetch_thr_q_f[6] & (~agc_by_pass_valid_f))
    last_fetch_was_thr7_bf <= (ftp_fetch_thr_q_f[7] & (~agc_by_pass_valid_f))
    _agc_kill_fetch_cv_f_7 = (((ftu_thr0_redirect_int_bf | agc_thr0_micro_flush_unq_c) | tlu_flush_ifu_f[0]) | load_flush_f[0])
    _agc_kill_fetch_cv_f_8 = ((((_agc_kill_fetch_cv_f_7 | tlu_flush_ifu_f_d[0]) | tlu_flush_ifu_f_dd[0]) | thr0_sf_kill) | thr0_sf_kill_d)
    _agc_kill_fetch_cv_f_9 = (((_agc_kill_fetch_cv_f_8 | thr0_br_misp_no_match_f) | thr0_kill_after_invalidation) | thr0_kill_after_invalidation_d)
    _agc_kill_fetch_cv_f_10 = (((ftu_thr1_redirect_int_bf | agc_thr1_micro_flush_unq_c) | tlu_flush_ifu_f[1]) | load_flush_f[1])
    _agc_kill_fetch_cv_f_11 = ((((_agc_kill_fetch_cv_f_10 | tlu_flush_ifu_f_d[1]) | tlu_flush_ifu_f_dd[1]) | thr1_sf_kill) | thr1_sf_kill_d)
    _agc_kill_fetch_cv_f_12 = (((_agc_kill_fetch_cv_f_11 | thr1_br_misp_no_match_f) | thr1_kill_after_invalidation) | thr1_kill_after_invalidation_d)
    _agc_kill_fetch_cv_f_13 = (((_agc_kill_fetch_cv_f_9 | thr0_exception_valid_kill_c2) & ftp_curr_fetch_thr_f[0]) | ((_agc_kill_fetch_cv_f_12 | thr1_exception_valid_kill_c2) & ftp_curr_fetch_thr_f[1]))
    _agc_kill_fetch_cv_f_14 = (((ftu_thr2_redirect_int_bf | agc_thr2_micro_flush_unq_c) | tlu_flush_ifu_f[2]) | load_flush_f[2])
    _agc_kill_fetch_cv_f_15 = ((((_agc_kill_fetch_cv_f_14 | tlu_flush_ifu_f_d[2]) | tlu_flush_ifu_f_dd[2]) | thr2_sf_kill) | thr2_sf_kill_d)
    _agc_kill_fetch_cv_f_16 = (((_agc_kill_fetch_cv_f_15 | thr2_br_misp_no_match_f) | thr2_kill_after_invalidation) | thr2_kill_after_invalidation_d)
    _agc_kill_fetch_cv_f_17 = (_agc_kill_fetch_cv_f_13 | ((_agc_kill_fetch_cv_f_16 | thr2_exception_valid_kill_c2) & ftp_curr_fetch_thr_f[2]))
    _agc_kill_fetch_cv_f_18 = (((ftu_thr3_redirect_int_bf | agc_thr3_micro_flush_unq_c) | tlu_flush_ifu_f[3]) | load_flush_f[3])
    _agc_kill_fetch_cv_f_19 = ((((_agc_kill_fetch_cv_f_18 | tlu_flush_ifu_f_d[3]) | tlu_flush_ifu_f_dd[3]) | thr3_sf_kill) | thr3_sf_kill_d)
    _agc_kill_fetch_cv_f_20 = (((_agc_kill_fetch_cv_f_19 | thr3_br_misp_no_match_f) | thr3_kill_after_invalidation) | thr3_kill_after_invalidation_d)
    _agc_kill_fetch_cv_f_21 = (_agc_kill_fetch_cv_f_17 | ((_agc_kill_fetch_cv_f_20 | thr3_exception_valid_kill_c2) & ftp_curr_fetch_thr_f[3]))
    _agc_kill_fetch_cv_f_22 = (((ftu_thr4_redirect_int_bf | agc_thr4_micro_flush_unq_c) | tlu_flush_ifu_f[4]) | load_flush_f[4])
    _agc_kill_fetch_cv_f_23 = ((((_agc_kill_fetch_cv_f_22 | tlu_flush_ifu_f_d[4]) | tlu_flush_ifu_f_dd[4]) | thr4_sf_kill) | thr4_sf_kill_d)
    _agc_kill_fetch_cv_f_24 = (((_agc_kill_fetch_cv_f_23 | thr4_br_misp_no_match_f) | thr4_kill_after_invalidation) | thr4_kill_after_invalidation_d)
    _agc_kill_fetch_cv_f_25 = (_agc_kill_fetch_cv_f_21 | ((_agc_kill_fetch_cv_f_24 | thr4_exception_valid_kill_c2) & ftp_curr_fetch_thr_f[4]))
    _agc_kill_fetch_cv_f_26 = (((ftu_thr5_redirect_int_bf | agc_thr5_micro_flush_unq_c) | tlu_flush_ifu_f[5]) | load_flush_f[5])
    _agc_kill_fetch_cv_f_27 = ((((_agc_kill_fetch_cv_f_26 | tlu_flush_ifu_f_d[5]) | tlu_flush_ifu_f_dd[5]) | thr5_sf_kill) | thr5_sf_kill_d)
    _agc_kill_fetch_cv_f_28 = (((_agc_kill_fetch_cv_f_27 | thr5_br_misp_no_match_f) | thr5_kill_after_invalidation) | thr5_kill_after_invalidation_d)
    _agc_kill_fetch_cv_f_29 = (_agc_kill_fetch_cv_f_25 | ((_agc_kill_fetch_cv_f_28 | thr5_exception_valid_kill_c2) & ftp_curr_fetch_thr_f[5]))
    _agc_kill_fetch_cv_f_30 = (((ftu_thr6_redirect_int_bf | agc_thr6_micro_flush_unq_c) | tlu_flush_ifu_f[6]) | load_flush_f[6])
    _agc_kill_fetch_cv_f_31 = ((((_agc_kill_fetch_cv_f_30 | tlu_flush_ifu_f_d[6]) | tlu_flush_ifu_f_dd[6]) | thr6_sf_kill) | thr6_sf_kill_d)
    _agc_kill_fetch_cv_f_32 = (((_agc_kill_fetch_cv_f_31 | thr6_br_misp_no_match_f) | thr6_kill_after_invalidation) | thr6_kill_after_invalidation_d)
    _agc_kill_fetch_cv_f_33 = (_agc_kill_fetch_cv_f_29 | ((_agc_kill_fetch_cv_f_32 | thr6_exception_valid_kill_c2) & ftp_curr_fetch_thr_f[6]))
    _agc_kill_fetch_cv_f_34 = (((ftu_thr7_redirect_int_bf | agc_thr7_micro_flush_unq_c) | tlu_flush_ifu_f[7]) | load_flush_f[7])
    _agc_kill_fetch_cv_f_35 = ((((_agc_kill_fetch_cv_f_34 | tlu_flush_ifu_f_d[7]) | tlu_flush_ifu_f_dd[7]) | thr7_sf_kill) | thr7_sf_kill_d)
    _agc_kill_fetch_cv_f_36 = (((_agc_kill_fetch_cv_f_35 | thr7_br_misp_no_match_f) | thr7_kill_after_invalidation) | thr7_kill_after_invalidation_d)
    agc_kill_fetch_cv_f <= (_agc_kill_fetch_cv_f_33 | ((_agc_kill_fetch_cv_f_36 | thr7_exception_valid_kill_c2) & ftp_curr_fetch_thr_f[7]))
    _next_br_misp_match_37 = ((((br_taken_ff[0] & (~tid0_m[1])) & (~tid0_m[0])) & thr0_matches_curr_c) | (((br_taken_ff[0] & (~tid0_m[1])) & tid0_m[0]) & thr1_matches_curr_c))
    _next_br_misp_match_38 = (_next_br_misp_match_37 | (((br_taken_ff[0] & tid0_m[1]) & (~tid0_m[0])) & thr2_matches_curr_c))
    _next_br_misp_match_39 = ((_next_br_misp_match_38 | (((br_taken_ff[0] & tid0_m[1]) & tid0_m[0]) & thr3_matches_curr_c)) | (((br_taken_ff[1] & (~tid1_m[1])) & (~tid1_m[0])) & thr4_matches_curr_c))
    _next_br_misp_match_40 = (_next_br_misp_match_39 | (((br_taken_ff[1] & (~tid1_m[1])) & tid1_m[0]) & thr5_matches_curr_c))
    _next_br_misp_match_41 = (_next_br_misp_match_40 | (((br_taken_ff[1] & tid1_m[1]) & (~tid1_m[0])) & thr6_matches_curr_c))
    next_br_misp_match <= (_next_br_misp_match_41 | (((br_taken_ff[1] & tid1_m[1]) & tid1_m[0]) & thr7_matches_curr_c))
    next_br_misp_match_int <= (_next_br_misp_match_41 | (((br_taken_ff[1] & tid1_m[1]) & tid1_m[0]) & thr7_matches_curr_c))
    exception_valid_kill_in <= (exception_valid_c & (curr_fetch_thr_c == ftp_curr_fetch_thr_f))
    agc_kill_fetch_cv_c <= ((kill_fetch_cv_c_unq | next_br_misp_match) | exception_valid_kill_c)
    agc_kill_fetch_cv_int1_c <= ((kill_fetch_cv_c_unq2 | next_br_misp_match_int) | exception_valid_kill_int_c)
    agc_kill_fetch_cv_int2_c <= ((kill_fetch_cv_c_unq2 | next_br_misp_match_int) | exception_valid_kill_int_c)
    thr0_exception_valid_kill_in <= ((exception_valid_c & curr_fetch_thr_c[0]) & (~ftu_ibu_redirect_bf_0_0))
    thr1_exception_valid_kill_in <= ((exception_valid_c & curr_fetch_thr_c[1]) & (~ftu_ibu_redirect_bf_1_1))
    thr2_exception_valid_kill_in <= ((exception_valid_c & curr_fetch_thr_c[2]) & (~ftu_ibu_redirect_bf_2_2))
    thr3_exception_valid_kill_in <= ((exception_valid_c & curr_fetch_thr_c[3]) & (~ftu_ibu_redirect_bf_3_3))
    thr4_exception_valid_kill_in <= ((exception_valid_c & curr_fetch_thr_c[4]) & (~ftu_ibu_redirect_bf_4_4))
    thr5_exception_valid_kill_in <= ((exception_valid_c & curr_fetch_thr_c[5]) & (~ftu_ibu_redirect_bf_5_5))
    thr6_exception_valid_kill_in <= ((exception_valid_c & curr_fetch_thr_c[6]) & (~ftu_ibu_redirect_bf_6_6))
    thr7_exception_valid_kill_in <= ((exception_valid_c & curr_fetch_thr_c[7]) & (~ftu_ibu_redirect_bf_7_7))
    thr0_exception_valid_kill_c2_in <= ((exception_valid_c & curr_fetch_thr_c[0]) & (~ftu_thr0_redirect_bf))
    thr1_exception_valid_kill_c2_in <= ((exception_valid_c & curr_fetch_thr_c[1]) & (~ftu_thr1_redirect_bf))
    thr2_exception_valid_kill_c2_in <= ((exception_valid_c & curr_fetch_thr_c[2]) & (~ftu_thr2_redirect_bf))
    thr3_exception_valid_kill_c2_in <= ((exception_valid_c & curr_fetch_thr_c[3]) & (~ftu_thr3_redirect_bf))
    thr4_exception_valid_kill_c2_in <= ((exception_valid_c & curr_fetch_thr_c[4]) & (~ftu_thr4_redirect_bf))
    thr5_exception_valid_kill_c2_in <= ((exception_valid_c & curr_fetch_thr_c[5]) & (~ftu_thr5_redirect_bf))
    thr6_exception_valid_kill_c2_in <= ((exception_valid_c & curr_fetch_thr_c[6]) & (~ftu_thr6_redirect_bf))
    thr7_exception_valid_kill_c2_in <= ((exception_valid_c & curr_fetch_thr_c[7]) & (~ftu_thr7_redirect_bf))
    ftu_thr0_redirect_int_bf <= (thr0_trap_pcaddr_is_valid_bf | thr0_lsu_sync_bf)
    ftu_thr1_redirect_int_bf <= (thr1_trap_pcaddr_is_valid_bf | thr1_lsu_sync_bf)
    ftu_thr2_redirect_int_bf <= (thr2_trap_pcaddr_is_valid_bf | thr2_lsu_sync_bf)
    ftu_thr3_redirect_int_bf <= (thr3_trap_pcaddr_is_valid_bf | thr3_lsu_sync_bf)
    ftu_thr4_redirect_int_bf <= (thr4_trap_pcaddr_is_valid_bf | thr4_lsu_sync_bf)
    ftu_thr5_redirect_int_bf <= (thr5_trap_pcaddr_is_valid_bf | thr5_lsu_sync_bf)
    ftu_thr6_redirect_int_bf <= (thr6_trap_pcaddr_is_valid_bf | thr6_lsu_sync_bf)
    ftu_thr7_redirect_int_bf <= (thr7_trap_pcaddr_is_valid_bf | thr7_lsu_sync_bf)
    agc_thr0_tlu_redirect_bf <= thr0_trap_pcaddr_is_valid_bf
    agc_thr1_tlu_redirect_bf <= thr1_trap_pcaddr_is_valid_bf
    agc_thr2_tlu_redirect_bf <= thr2_trap_pcaddr_is_valid_bf
    agc_thr3_tlu_redirect_bf <= thr3_trap_pcaddr_is_valid_bf
    agc_thr4_tlu_redirect_bf <= thr4_trap_pcaddr_is_valid_bf
    agc_thr5_tlu_redirect_bf <= thr5_trap_pcaddr_is_valid_bf
    agc_thr6_tlu_redirect_bf <= thr6_trap_pcaddr_is_valid_bf
    agc_thr7_tlu_redirect_bf <= thr7_trap_pcaddr_is_valid_bf
    ftu_thr0_redirect_bf <= ((ftu_thr0_redirect_part_bf | tlu_flush_ifu_f[0]) | thr0_br_misp_f)
    ftu_thr1_redirect_bf <= ((ftu_thr1_redirect_part_bf | tlu_flush_ifu_f[1]) | thr1_br_misp_f)
    ftu_thr2_redirect_bf <= ((ftu_thr2_redirect_part_bf | tlu_flush_ifu_f[2]) | thr2_br_misp_f)
    ftu_thr3_redirect_bf <= ((ftu_thr3_redirect_part_bf | tlu_flush_ifu_f[3]) | thr3_br_misp_f)
    ftu_thr4_redirect_bf <= ((ftu_thr4_redirect_part_bf | tlu_flush_ifu_f[4]) | thr4_br_misp_f)
    ftu_thr5_redirect_bf <= ((ftu_thr5_redirect_part_bf | tlu_flush_ifu_f[5]) | thr5_br_misp_f)
    ftu_thr6_redirect_bf <= ((ftu_thr6_redirect_part_bf | tlu_flush_ifu_f[6]) | thr6_br_misp_f)
    ftu_thr7_redirect_bf <= ((ftu_thr7_redirect_part_bf | tlu_flush_ifu_f[7]) | thr7_br_misp_f)
    thr0_br_misp_no_match_f <= (thr0_br_misp_f & (~((thr0_matches_curr_f & ftp_fetch_v_f) & single_thread_active)))
    thr1_br_misp_no_match_f <= (thr1_br_misp_f & (~((thr1_matches_curr_f & ftp_fetch_v_f) & single_thread_active)))
    thr2_br_misp_no_match_f <= (thr2_br_misp_f & (~((thr2_matches_curr_f & ftp_fetch_v_f) & single_thread_active)))
    thr3_br_misp_no_match_f <= (thr3_br_misp_f & (~((thr3_matches_curr_f & ftp_fetch_v_f) & single_thread_active)))
    thr4_br_misp_no_match_f <= (thr4_br_misp_f & (~((thr4_matches_curr_f & ftp_fetch_v_f) & single_thread_active)))
    thr5_br_misp_no_match_f <= (thr5_br_misp_f & (~((thr5_matches_curr_f & ftp_fetch_v_f) & single_thread_active)))
    thr6_br_misp_no_match_f <= (thr6_br_misp_f & (~((thr6_matches_curr_f & ftp_fetch_v_f) & single_thread_active)))
    thr7_br_misp_no_match_f <= (thr7_br_misp_f & (~((thr7_matches_curr_f & ftp_fetch_v_f) & single_thread_active)))
    prev_by_pass_at_cycle_1 <= (agc_cycle_2_by_pass_ok_f | agc_cycle_3_by_pass_ok_c)
    prev_by_pass_at_cycle_2 <= agc_cycle_3_by_pass_ok_f
    agc_fetch_v_int_c <= (agc_fetch_v_c_unq & (~agc_kill_fetch_cv_int1_c))
    agc_fetch_v_c <= agc_fetch_v_c_unq
    agc_cycle_2_by_pass_ok_bf <= (((agc_fetch_v_c | prev_by_pass_at_cycle_1) & (~(ftp_fetch_v_f | prev_by_pass_at_cycle_2))) & agc_by_pass_valid_bf)
    agc_cycle_3_by_pass_ok_bf <= (((agc_fetch_v_c | prev_by_pass_at_cycle_1) & (ftp_fetch_v_f | prev_by_pass_at_cycle_2)) & agc_by_pass_valid_bf)
    _byp_valid_in_42 = (((thr0_kill_by_pass_bbf | thr1_kill_by_pass_bbf) | thr2_kill_by_pass_bbf) | thr3_kill_by_pass_bbf)
    _byp_valid_in_43 = ((((_byp_valid_in_42 | thr4_kill_by_pass_bbf) | thr5_kill_by_pass_bbf) | thr6_kill_by_pass_bbf) | thr7_kill_by_pass_bbf)
    byp_valid_in <= (cmu_any_data_ready & (~_byp_valid_in_43))
    thr0_kill_by_pass_bbf <= (cmu_thr0_data_ready & (tsm_thr0_ignore_by_pass | ftu_thr0_redirect_bf))
    thr1_kill_by_pass_bbf <= (cmu_thr1_data_ready & (tsm_thr1_ignore_by_pass | ftu_thr1_redirect_bf))
    thr2_kill_by_pass_bbf <= (cmu_thr2_data_ready & (tsm_thr2_ignore_by_pass | ftu_thr2_redirect_bf))
    thr3_kill_by_pass_bbf <= (cmu_thr3_data_ready & (tsm_thr3_ignore_by_pass | ftu_thr3_redirect_bf))
    thr4_kill_by_pass_bbf <= (cmu_thr4_data_ready & (tsm_thr4_ignore_by_pass | ftu_thr4_redirect_bf))
    thr5_kill_by_pass_bbf <= (cmu_thr5_data_ready & (tsm_thr5_ignore_by_pass | ftu_thr5_redirect_bf))
    thr6_kill_by_pass_bbf <= (cmu_thr6_data_ready & (tsm_thr6_ignore_by_pass | ftu_thr6_redirect_bf))
    thr7_kill_by_pass_bbf <= (cmu_thr7_data_ready & (tsm_thr7_ignore_by_pass | ftu_thr7_redirect_bf))
    _kill2_by_pass_bf_44 = ((agc_by_pass_sel_bf[0] & ftu_thr0_redirect_bf) | (agc_by_pass_sel_bf[1] & ftu_thr1_redirect_bf))
    _kill2_by_pass_bf_45 = ((_kill2_by_pass_bf_44 | (agc_by_pass_sel_bf[2] & ftu_thr2_redirect_bf)) | (agc_by_pass_sel_bf[3] & ftu_thr3_redirect_bf))
    _kill2_by_pass_bf_46 = ((_kill2_by_pass_bf_45 | (agc_by_pass_sel_bf[4] & ftu_thr4_redirect_bf)) | (agc_by_pass_sel_bf[5] & ftu_thr5_redirect_bf))
    kill2_by_pass_bf <= ((_kill2_by_pass_bf_46 | (agc_by_pass_sel_bf[6] & ftu_thr6_redirect_bf)) | (agc_by_pass_sel_bf[7] & ftu_thr7_redirect_bf))
    _bypass_thread_killed_47 = ((((thr7_kill_by_pass_bf | thr6_kill_by_pass_bf) | thr5_kill_by_pass_bf) | thr4_kill_by_pass_bf) | thr3_kill_by_pass_bf)
    _bypass_thread_killed_48 = (((_bypass_thread_killed_47 | thr2_kill_by_pass_bf) | thr1_kill_by_pass_bf) | thr0_kill_by_pass_bf)
    bypass_thread_killed <= (_bypass_thread_killed_48 | kill2_by_pass_bf)
    agc_by_pass_valid_bf <= (agc_byp_valid & (~bypass_thread_killed))
    next_by_pass_f_valid <= agc_by_pass_valid_bf
    agc_by_pass_valid_f <= (agc_by_pass_valid_unq_f & (~bypass_thread_redirected_p_f))
    _bypass_thread_redirected_p_f_49 = (((ftu_thr0_redirect_bf & agc_by_pass_sel_f[0]) | (ftu_thr1_redirect_bf & agc_by_pass_sel_f[1])) | (ftu_thr2_redirect_bf & agc_by_pass_sel_f[2]))
    _bypass_thread_redirected_p_f_50 = ((_bypass_thread_redirected_p_f_49 | (ftu_thr3_redirect_bf & agc_by_pass_sel_f[3])) | (ftu_thr4_redirect_bf & agc_by_pass_sel_f[4]))
    _bypass_thread_redirected_p_f_51 = ((_bypass_thread_redirected_p_f_50 | (ftu_thr5_redirect_bf & agc_by_pass_sel_f[5])) | (ftu_thr6_redirect_bf & agc_by_pass_sel_f[6]))
    bypass_thread_redirected_p_f <= (_bypass_thread_redirected_p_f_51 | (ftu_thr7_redirect_bf & agc_by_pass_sel_f[7]))
    _bypass_thread_redirected_f_52 = (((ftu_thr0_redirect_int_bf | ftu_thr0_redirect_bf) & agc_by_pass_sel_f[0]) | ((ftu_thr1_redirect_int_bf | ftu_thr1_redirect_bf) & agc_by_pass_sel_f[1]))
    _bypass_thread_redirected_f_53 = (_bypass_thread_redirected_f_52 | ((ftu_thr2_redirect_int_bf | ftu_thr2_redirect_bf) & agc_by_pass_sel_f[2]))
    _bypass_thread_redirected_f_54 = (_bypass_thread_redirected_f_53 | ((ftu_thr3_redirect_int_bf | ftu_thr3_redirect_bf) & agc_by_pass_sel_f[3]))
    _bypass_thread_redirected_f_55 = (_bypass_thread_redirected_f_54 | ((ftu_thr4_redirect_int_bf | ftu_thr4_redirect_bf) & agc_by_pass_sel_f[4]))
    _bypass_thread_redirected_f_56 = (_bypass_thread_redirected_f_55 | ((ftu_thr5_redirect_int_bf | ftu_thr5_redirect_bf) & agc_by_pass_sel_f[5]))
    _bypass_thread_redirected_f_57 = (_bypass_thread_redirected_f_56 | ((ftu_thr6_redirect_int_bf | ftu_thr6_redirect_bf) & agc_by_pass_sel_f[6]))
    bypass_thread_redirected_f <= (_bypass_thread_redirected_f_57 | ((ftu_thr7_redirect_int_bf | ftu_thr7_redirect_bf) & agc_by_pass_sel_f[7]))
    agc_sel_by_pass_cycle_2_f <= (agc_cycle_2_by_pass_ok_f & agc_by_pass_valid_unq_f)
    agc_sel_by_pass_cycle_3_c <= (agc_cycle_3_by_pass_ok_c & agc_by_pass_valid_c)
    next_by_pass_c_valid <= (agc_by_pass_valid_f & (~bypass_thread_redirected_f))
    agc_sel_by_pass_cycle_2_int_f <= (agc_cycle_2_by_pass_ok_f & agc_by_pass_valid_unq_f)
    agc_sel_by_pass_cycle_3_int_c <= (agc_cycle_3_by_pass_ok_c & agc_by_pass_valid_c)
    bus_3_is_first_in <= ((ifu_agd_pc_f[1] & ifu_agd_pc_f[0]) & ftp_fetch_v_f)
    bus_2_is_first_in <= ((ifu_agd_pc_f[1] & (~ifu_agd_pc_f[0])) & ftp_fetch_v_f)
    bus_1_is_first_in <= (((~ifu_agd_pc_f[1]) & ifu_agd_pc_f[0]) & ftp_fetch_v_f)
    bus_0_is_first_in <= (((~ifu_agd_pc_f[1]) & (~ifu_agd_pc_f[0])) | (~ftp_fetch_v_f))
    _sf_valid_c_58 = (((((~exception_valid_int_c) & (~agc_fetch_v_c)) & agc_byp_valid) & (~bypass_thread_killed)) & (~prev_by_pass_at_cycle_1))
    _sf_valid_c_59 = ((_sf_valid_c_58 & sf_valid_by_pass_bf) | (((~exception_valid_int_c) & agc_sel_by_pass_cycle_2_int_f) & sf_valid_by_pass_f))
    _sf_valid_c_60 = (_sf_valid_c_59 | (((~exception_valid_int_c) & agc_sel_by_pass_cycle_3_int_c) & sf_valid_by_pass_c))
    sf_valid_c <= ((_sf_valid_c_60 | (agc_fetch_v_int_c & instr_sf_valid_c)) | (exception_valid_int_c & instr_sf_valid_c))
    _thr0_sf_kill_61 = ((_sf_valid_c_58 & thr0_byp_bf_kill_sf) | (((~exception_valid_int_c) & agc_sel_by_pass_cycle_2_int_f) & thr0_byp_f_kill_sf))
    _thr0_sf_kill_62 = (_thr0_sf_kill_61 | (((~exception_valid_int_c) & agc_sel_by_pass_cycle_3_int_c) & thr0_byp_c_kill_sf))
    thr0_sf_kill <= ((_thr0_sf_kill_62 | (agc_fetch_v_int_c & thr0_instr_kill_sf)) | (exception_valid_int_c & thr0_instr_kill_sf))
    _thr1_sf_kill_63 = ((_sf_valid_c_58 & thr1_byp_bf_kill_sf) | (((~exception_valid_int_c) & agc_sel_by_pass_cycle_2_int_f) & thr1_byp_f_kill_sf))
    _thr1_sf_kill_64 = (_thr1_sf_kill_63 | (((~exception_valid_int_c) & agc_sel_by_pass_cycle_3_int_c) & thr1_byp_c_kill_sf))
    thr1_sf_kill <= ((_thr1_sf_kill_64 | (agc_fetch_v_int_c & thr1_instr_kill_sf)) | (exception_valid_int_c & thr1_instr_kill_sf))
    _thr2_sf_kill_65 = ((_sf_valid_c_58 & thr2_byp_bf_kill_sf) | (((~exception_valid_int_c) & agc_sel_by_pass_cycle_2_int_f) & thr2_byp_f_kill_sf))
    _thr2_sf_kill_66 = (_thr2_sf_kill_65 | (((~exception_valid_int_c) & agc_sel_by_pass_cycle_3_int_c) & thr2_byp_c_kill_sf))
    thr2_sf_kill <= ((_thr2_sf_kill_66 | (agc_fetch_v_int_c & thr2_instr_kill_sf)) | (exception_valid_int_c & thr2_instr_kill_sf))
    _thr3_sf_kill_67 = ((_sf_valid_c_58 & thr3_byp_bf_kill_sf) | (((~exception_valid_int_c) & agc_sel_by_pass_cycle_2_int_f) & thr3_byp_f_kill_sf))
    _thr3_sf_kill_68 = (_thr3_sf_kill_67 | (((~exception_valid_int_c) & agc_sel_by_pass_cycle_3_int_c) & thr3_byp_c_kill_sf))
    thr3_sf_kill <= ((_thr3_sf_kill_68 | (agc_fetch_v_int_c & thr3_instr_kill_sf)) | (exception_valid_int_c & thr3_instr_kill_sf))
    _thr4_sf_kill_69 = ((_sf_valid_c_58 & thr4_byp_bf_kill_sf) | (((~exception_valid_int_c) & agc_sel_by_pass_cycle_2_int_f) & thr4_byp_f_kill_sf))
    _thr4_sf_kill_70 = (_thr4_sf_kill_69 | (((~exception_valid_int_c) & agc_sel_by_pass_cycle_3_int_c) & thr4_byp_c_kill_sf))
    thr4_sf_kill <= ((_thr4_sf_kill_70 | (agc_fetch_v_int_c & thr4_instr_kill_sf)) | (exception_valid_int_c & thr4_instr_kill_sf))
    _thr5_sf_kill_71 = ((_sf_valid_c_58 & thr5_byp_bf_kill_sf) | (((~exception_valid_int_c) & agc_sel_by_pass_cycle_2_int_f) & thr5_byp_f_kill_sf))
    _thr5_sf_kill_72 = (_thr5_sf_kill_71 | (((~exception_valid_int_c) & agc_sel_by_pass_cycle_3_int_c) & thr5_byp_c_kill_sf))
    thr5_sf_kill <= ((_thr5_sf_kill_72 | (agc_fetch_v_int_c & thr5_instr_kill_sf)) | (exception_valid_int_c & thr5_instr_kill_sf))
    _thr6_sf_kill_73 = ((_sf_valid_c_58 & thr6_byp_bf_kill_sf) | (((~exception_valid_int_c) & agc_sel_by_pass_cycle_2_int_f) & thr6_byp_f_kill_sf))
    _thr6_sf_kill_74 = (_thr6_sf_kill_73 | (((~exception_valid_int_c) & agc_sel_by_pass_cycle_3_int_c) & thr6_byp_c_kill_sf))
    thr6_sf_kill <= ((_thr6_sf_kill_74 | (agc_fetch_v_int_c & thr6_instr_kill_sf)) | (exception_valid_int_c & thr6_instr_kill_sf))
    _thr7_sf_kill_75 = ((_sf_valid_c_58 & thr7_byp_bf_kill_sf) | (((~exception_valid_int_c) & agc_sel_by_pass_cycle_2_int_f) & thr7_byp_f_kill_sf))
    _thr7_sf_kill_76 = (_thr7_sf_kill_75 | (((~exception_valid_int_c) & agc_sel_by_pass_cycle_3_int_c) & thr7_byp_c_kill_sf))
    thr7_sf_kill <= ((_thr7_sf_kill_76 | (agc_fetch_v_int_c & thr7_instr_kill_sf)) | (exception_valid_int_c & thr7_instr_kill_sf))
    thr0_instr_kill_sf <= ((instr_sf_valid_c & curr_fetch_thr_c[0]) & any_instr_v_q_c)
    thr0_byp_bf_kill_sf <= ((sf_valid_by_pass_bf & by_pass_thread_bf[0]) & by_pass_valid_instr_bf_0_0)
    thr0_byp_f_kill_sf <= ((sf_valid_by_pass_f & by_pass_thread_f[0]) & by_pass_valid_instr_f[0])
    thr0_byp_c_kill_sf <= ((sf_valid_by_pass_c & by_pass_thread_c[0]) & by_pass_valid_instr_c[0])
    thr1_instr_kill_sf <= ((instr_sf_valid_c & curr_fetch_thr_c[1]) & any_instr_v_q_c)
    thr1_byp_bf_kill_sf <= ((sf_valid_by_pass_bf & by_pass_thread_bf[1]) & by_pass_valid_instr_bf_0_0)
    thr1_byp_f_kill_sf <= ((sf_valid_by_pass_f & by_pass_thread_f[1]) & by_pass_valid_instr_f[0])
    thr1_byp_c_kill_sf <= ((sf_valid_by_pass_c & by_pass_thread_c[1]) & by_pass_valid_instr_c[0])
    thr2_instr_kill_sf <= ((instr_sf_valid_c & curr_fetch_thr_c[2]) & any_instr_v_q_c)
    thr2_byp_bf_kill_sf <= ((sf_valid_by_pass_bf & by_pass_thread_bf[2]) & by_pass_valid_instr_bf_0_0)
    thr2_byp_f_kill_sf <= ((sf_valid_by_pass_f & by_pass_thread_f[2]) & by_pass_valid_instr_f[0])
    thr2_byp_c_kill_sf <= ((sf_valid_by_pass_c & by_pass_thread_c[2]) & by_pass_valid_instr_c[0])
    thr3_instr_kill_sf <= ((instr_sf_valid_c & curr_fetch_thr_c[3]) & any_instr_v_q_c)
    thr3_byp_bf_kill_sf <= ((sf_valid_by_pass_bf & by_pass_thread_bf[3]) & by_pass_valid_instr_bf_0_0)
    thr3_byp_f_kill_sf <= ((sf_valid_by_pass_f & by_pass_thread_f[3]) & by_pass_valid_instr_f[0])
    thr3_byp_c_kill_sf <= ((sf_valid_by_pass_c & by_pass_thread_c[3]) & by_pass_valid_instr_c[0])
    thr4_instr_kill_sf <= ((instr_sf_valid_c & curr_fetch_thr_c[4]) & any_instr_v_q_c)
    thr4_byp_bf_kill_sf <= ((sf_valid_by_pass_bf & by_pass_thread_bf[4]) & by_pass_valid_instr_bf_0_0)
    thr4_byp_f_kill_sf <= ((sf_valid_by_pass_f & by_pass_thread_f[4]) & by_pass_valid_instr_f[0])
    thr4_byp_c_kill_sf <= ((sf_valid_by_pass_c & by_pass_thread_c[4]) & by_pass_valid_instr_c[0])
    thr5_instr_kill_sf <= ((instr_sf_valid_c & curr_fetch_thr_c[5]) & any_instr_v_q_c)
    thr5_byp_bf_kill_sf <= ((sf_valid_by_pass_bf & by_pass_thread_bf[5]) & by_pass_valid_instr_bf_0_0)
    thr5_byp_f_kill_sf <= ((sf_valid_by_pass_f & by_pass_thread_f[5]) & by_pass_valid_instr_f[0])
    thr5_byp_c_kill_sf <= ((sf_valid_by_pass_c & by_pass_thread_c[5]) & by_pass_valid_instr_c[0])
    thr6_instr_kill_sf <= ((instr_sf_valid_c & curr_fetch_thr_c[6]) & any_instr_v_q_c)
    thr6_byp_bf_kill_sf <= ((sf_valid_by_pass_bf & by_pass_thread_bf[6]) & by_pass_valid_instr_bf_0_0)
    thr6_byp_f_kill_sf <= ((sf_valid_by_pass_f & by_pass_thread_f[6]) & by_pass_valid_instr_f[0])
    thr6_byp_c_kill_sf <= ((sf_valid_by_pass_c & by_pass_thread_c[6]) & by_pass_valid_instr_c[0])
    thr7_instr_kill_sf <= ((instr_sf_valid_c & curr_fetch_thr_c[7]) & any_instr_v_q_c)
    thr7_byp_bf_kill_sf <= ((sf_valid_by_pass_bf & by_pass_thread_bf[7]) & by_pass_valid_instr_bf_0_0)
    thr7_byp_f_kill_sf <= ((sf_valid_by_pass_f & by_pass_thread_f[7]) & by_pass_valid_instr_f[0])
    thr7_byp_c_kill_sf <= ((sf_valid_by_pass_c & by_pass_thread_c[7]) & by_pass_valid_instr_c[0])
    _agc_fill_wrway_bf_77 = (((agc_data_ready_bf & (~mbi_run_bf)).replicate(3) & agc_cmu_fill_wrway_bf) | (mbi_run_bf.replicate(3) & mbi_bist_way_bf))
    agc_fill_wrway_bf <= (_agc_fill_wrway_bf_77 | (((~agc_data_ready_bf) & (~mbi_run_bf)).replicate(3) & asi_way_bf))
    va_hole_excp_extra <= ((~ifu_agd_pc_f[45]) & reduce_and(ifu_agd_pc_f[44..3]))
    next_va_hole_excp <= ((agd_va_hole_excp_f | va_hole_excp_extra) & (~agc_itb_bypass_f))
    inv_ack <= reduce_or(cmu_inval_ack)
    _inv_or_phys_addr_bit_5_bf_78 = ((agc_inv_line_bf & inv_addr_bit_5_bf) | (((~agc_inv_line_bf) & ftp_fill_req_q_bf) & phys_addr_bit_5_bf))
    inv_or_phys_addr_bit_5_bf <= (_inv_or_phys_addr_bit_5_bf_78 | ((((~agc_inv_line_bf) & ftp_asi_tg_wr_req_hold) & asi_addr_bf[3]) & (~ftp_fill_req_q_bf)))
    _inv_or_wrway_bf_79 = (((agc_inv_line_bf & (~ftp_fill_req_q_bf)).replicate(8) & inv_way_bf) | (((~agc_inv_line_bf) & ftp_fill_req_q_bf).replicate(8) & wrway_bf))
    _inv_or_wrway_bf_80 = ((((~agc_inv_line_bf) & (~ftp_fill_req_q_bf)) & ftp_asi_tg_wr_req_hold).replicate(8) & asi_way_dec_bf)
    inv_or_wrway_bf <= (_inv_or_wrway_bf_79 | _inv_or_wrway_bf_80)
    way1_inv <= mux(agc_evic_line_bf, inv_way1_bf, lit(0, width: 8))
    _agc_icv_wren_bf_81 = ((inv_or_phys_addr_bit_5_bf & (~mbi_run_bf)).replicate(32) & cat(inv_or_wrway_bf, lit(0, width: 8), inv_or_wrway_bf, lit(0, width: 8)))
    _agc_icv_wren_bf_82 = (((~inv_or_phys_addr_bit_5_bf) & (~mbi_run_bf)).replicate(32) & cat(way1_inv, inv_or_wrway_bf, way1_inv, inv_or_wrway_bf))
    agc_icv_wren_bf <= ((_agc_icv_wren_bf_81 | _agc_icv_wren_bf_82) | (mbi_run_bf.replicate(32) & lit(0xffffffff, width: 32)))
    next_inv_line <= (cmu_icache_invalidate | inv_ack)
    _agc_icv_wrdata_bf_83 = cat(
      icv_wrdata_0_0.replicate(8), icv_wrdata_0_0.replicate(8), icv_wrdata_1_1.replicate(8),
      icv_wrdata_1_1.replicate(8)
    )
    agc_icv_wrdata_bf <= mux(mbi_run_bf, cat(mbi_wdata_bf, mbi_wdata_bf, mbi_wdata_bf, mbi_wdata_bf), _agc_icv_wrdata_bf_83)
    agc_icv_wr_req_bf <= (((~mbi_run_bf) & ((ftp_fill_req_q_bf | agc_inv_line_bf) | ftp_asi_tg_wr_req_hold)) | (mbi_run_bf & mbi_icv_write_en_bf))
    next_data_ready_bbf <= (cmu_any_data_ready & (~cmu_any_un_cacheable))
    _precise_en_bp_in_84 = (((ceter_pscce_ff[0] & cmu_thr0_data_ready) | (ceter_pscce_ff[1] & cmu_thr1_data_ready)) | (ceter_pscce_ff[2] & cmu_thr2_data_ready))
    _precise_en_bp_in_85 = ((_precise_en_bp_in_84 | (ceter_pscce_ff[3] & cmu_thr3_data_ready)) | (ceter_pscce_ff[4] & cmu_thr4_data_ready))
    _precise_en_bp_in_86 = ((_precise_en_bp_in_85 | (ceter_pscce_ff[5] & cmu_thr5_data_ready)) | (ceter_pscce_ff[6] & cmu_thr6_data_ready))
    precise_en_bp_in <= (_precise_en_bp_in_86 | (ceter_pscce_ff[7] & cmu_thr7_data_ready))
    l2_err_corr_in <= (((~cmu_l2_err[1]) & cmu_l2_err[0]) & cerer_icl2c_ff)
    l2_err_ucorr_in <= (((cmu_l2_err[1] & (~cmu_l2_err[0])) & precise_en_bp_in) & cerer_icl2u_ff)
    l2_err_ndata_in <= (((cmu_l2_err[1] & cmu_l2_err[0]) & precise_en_bp_in) & cerer_icl2nd_ff)
    l2_miss_in <= (((cmu_l2miss & (~l2_err_corr_in)) & (~l2_err_ucorr_in)) & (~l2_err_ndata_in))
    l1_miss_in <= ((((~cmu_l2miss) & (~l2_err_corr_in)) & (~l2_err_ucorr_in)) & (~l2_err_ndata_in))
    l2_ucorr_err_byp_1 <= (agc_bypass_selects_0_0 & l2_err_ucorr_1_ff)
    l2_ucorr_err_byp_2 <= (agc_bypass_selects_1_1 & l2_err_ucorr_2_ff)
    l2_ucorr_err_byp_3 <= (agc_bypass_selects_2_2 & l2_err_ucorr_3_ff)
    l2_ucorr_err <= ((l2_ucorr_err_byp_1 | l2_ucorr_err_byp_2) | l2_ucorr_err_byp_3)
    l2_corr_err_byp_1 <= (agc_bypass_selects_0_0 & l2_err_corr_1_ff)
    l2_corr_err_byp_2 <= (agc_bypass_selects_1_1 & l2_err_corr_2_ff)
    l2_corr_err_byp_3 <= (agc_bypass_selects_2_2 & l2_err_corr_3_ff)
    l2_corr_err <= ((l2_corr_err_byp_1 | l2_corr_err_byp_2) | l2_corr_err_byp_3)
    l2_ndata_err_byp_1 <= (agc_bypass_selects_0_0 & l2_err_ndata_1_ff)
    l2_ndata_err_byp_2 <= (agc_bypass_selects_1_1 & l2_err_ndata_2_ff)
    l2_ndata_err_byp_3 <= (agc_bypass_selects_2_2 & l2_err_ndata_3_ff)
    l2_ndata_err <= ((l2_ndata_err_byp_1 | l2_ndata_err_byp_2) | l2_ndata_err_byp_3)
    l2_cache_miss_byp_1 <= (agc_bypass_selects_0_0 & l2_cache_1_miss)
    l2_cache_miss_byp_2 <= (agc_bypass_selects_1_1 & l2_cache_2_miss)
    l2_cache_miss_byp_3 <= (agc_bypass_selects_2_2 & l2_cache_3_miss)
    l2_cache_miss <= ((l2_cache_miss_byp_1 | l2_cache_miss_byp_2) | l2_cache_miss_byp_3)
    l1_cache_miss <= (((agc_bypass_selects_0_0 & l1_cache_1_miss) | (agc_bypass_selects_1_1 & l1_cache_2_miss)) | (agc_bypass_selects_2_2 & l1_cache_3_miss))
    itb_cmiss_c <= ((~itb_chit_c) | agc_ic_disable_thr_c)
    itb_itb_miss_c <= (~itb_cam_hit_c)
    _agc_itb_cmiss_c_q_87 = ((((itb_cmiss_c & agc_fetch_v_c) & (~itb_itb_miss_c)) & (~ic_valid_err_no_priority)) & (~va_hole_excp_c))
    _agc_itb_cmiss_c_q_88 = (((_agc_itb_cmiss_c_q_87 & (~itb_itb_acc_viol_c)) & (~invalidation_req_c)) & (~(itb_tag_perr & cerer_ittp_ff)))
    _agc_itb_cmiss_c_q_89 = ((_agc_itb_cmiss_c_q_88 & (~((itb_tte_data_parity & agc_fetch_v_c_unq) & cerer_itdp_ff))) & (~(agc_tag_perror_c & cerer_ictp_ff)))
    agc_itb_cmiss_c_q <= ((_agc_itb_cmiss_c_q_89 & (~(tlb_nfo & itb_cam_hit_c))) & (~itb_mhit_en_c))
    _agc_qualify_cmiss_90 = ((((~itb_itb_miss_c) & (~ic_valid_err_no_priority)) & (~va_hole_excp_c)) & (~itb_itb_acc_viol_c))
    _agc_qualify_cmiss_91 = (((_agc_qualify_cmiss_90 & (~invalidation_req_c)) & (~(itb_tag_perr & cerer_ittp_ff))) & (~((itb_tte_data_parity & agc_fetch_v_c_unq) & cerer_itdp_ff)))
    _agc_qualify_cmiss_92 = ((_agc_qualify_cmiss_91 & (~(agc_tag_perror_c & cerer_ictp_ff))) & (~(tlb_nfo & itb_cam_hit_c)))
    agc_qualify_cmiss <= (_agc_qualify_cmiss_92 & (~itb_mhit_en_c))
    agc_thr0_micro_flush_unq_c <= (((itb_cmiss_c | invalidation_req_c) & curr_fetch_thr_c[0]) & agc_fetch_v_int_c)
    agc_thr1_micro_flush_unq_c <= (((itb_cmiss_c | invalidation_req_c) & curr_fetch_thr_c[1]) & agc_fetch_v_int_c)
    agc_thr2_micro_flush_unq_c <= (((itb_cmiss_c | invalidation_req_c) & curr_fetch_thr_c[2]) & agc_fetch_v_int_c)
    agc_thr3_micro_flush_unq_c <= (((itb_cmiss_c | invalidation_req_c) & curr_fetch_thr_c[3]) & agc_fetch_v_int_c)
    agc_thr4_micro_flush_unq_c <= (((itb_cmiss_c | invalidation_req_c) & curr_fetch_thr_c[4]) & agc_fetch_v_int_c)
    agc_thr5_micro_flush_unq_c <= (((itb_cmiss_c | invalidation_req_c) & curr_fetch_thr_c[5]) & agc_fetch_v_int_c)
    agc_thr6_micro_flush_unq_c <= (((itb_cmiss_c | invalidation_req_c) & curr_fetch_thr_c[6]) & agc_fetch_v_int_c)
    agc_thr7_micro_flush_unq_c <= (((itb_cmiss_c | invalidation_req_c) & curr_fetch_thr_c[7]) & agc_fetch_v_int_c)
    thr0_replay_pc <= (((itb_cmiss_c | invalidation_req_c) & curr_fetch_thr_c[0]) & agc_fetch_v_int_c)
    thr1_replay_pc <= (((itb_cmiss_c | invalidation_req_c) & curr_fetch_thr_c[1]) & agc_fetch_v_int_c)
    thr2_replay_pc <= (((itb_cmiss_c | invalidation_req_c) & curr_fetch_thr_c[2]) & agc_fetch_v_int_c)
    thr3_replay_pc <= (((itb_cmiss_c | invalidation_req_c) & curr_fetch_thr_c[3]) & agc_fetch_v_int_c)
    thr4_replay_pc <= (((itb_cmiss_c | invalidation_req_c) & curr_fetch_thr_c[4]) & agc_fetch_v_int_c)
    thr5_replay_pc <= (((itb_cmiss_c | invalidation_req_c) & curr_fetch_thr_c[5]) & agc_fetch_v_int_c)
    thr6_replay_pc <= (((itb_cmiss_c | invalidation_req_c) & curr_fetch_thr_c[6]) & agc_fetch_v_int_c)
    thr7_replay_pc <= (((itb_cmiss_c | invalidation_req_c) & curr_fetch_thr_c[7]) & agc_fetch_v_int_c)
    agc_thr0_reset_sf_c <= agc_thr0_micro_flush_unq_c
    agc_thr1_reset_sf_c <= agc_thr1_micro_flush_unq_c
    agc_thr2_reset_sf_c <= agc_thr2_micro_flush_unq_c
    agc_thr3_reset_sf_c <= agc_thr3_micro_flush_unq_c
    agc_thr4_reset_sf_c <= agc_thr4_micro_flush_unq_c
    agc_thr5_reset_sf_c <= agc_thr5_micro_flush_unq_c
    agc_thr6_reset_sf_c <= agc_thr6_micro_flush_unq_c
    agc_thr7_reset_sf_c <= agc_thr7_micro_flush_unq_c
    agc_thr0_cmiss_stm_c <= ((agc_itb_cmiss_c_q & curr_fetch_thr_c[0]) & (~redirect_ibu_int_bf_0_0))
    agc_thr1_cmiss_stm_c <= ((agc_itb_cmiss_c_q & curr_fetch_thr_c[1]) & (~redirect_ibu_int_bf_1_1))
    agc_thr2_cmiss_stm_c <= ((agc_itb_cmiss_c_q & curr_fetch_thr_c[2]) & (~redirect_ibu_int_bf_2_2))
    agc_thr3_cmiss_stm_c <= ((agc_itb_cmiss_c_q & curr_fetch_thr_c[3]) & (~redirect_ibu_int_bf_3_3))
    agc_thr4_cmiss_stm_c <= ((agc_itb_cmiss_c_q & curr_fetch_thr_c[4]) & (~redirect_ibu_int_bf_4_4))
    agc_thr5_cmiss_stm_c <= ((agc_itb_cmiss_c_q & curr_fetch_thr_c[5]) & (~redirect_ibu_int_bf_5_5))
    agc_thr6_cmiss_stm_c <= ((agc_itb_cmiss_c_q & curr_fetch_thr_c[6]) & (~redirect_ibu_int_bf_6_6))
    agc_thr7_cmiss_stm_c <= ((agc_itb_cmiss_c_q & curr_fetch_thr_c[7]) & (~redirect_ibu_int_bf_7_7))
    thr0_unc_is_valid <= (agc_thr0_cmiss_stm_c & agc_thrx_un_cacheable)
    thr1_unc_is_valid <= (agc_thr1_cmiss_stm_c & agc_thrx_un_cacheable)
    thr2_unc_is_valid <= (agc_thr2_cmiss_stm_c & agc_thrx_un_cacheable)
    thr3_unc_is_valid <= (agc_thr3_cmiss_stm_c & agc_thrx_un_cacheable)
    thr4_unc_is_valid <= (agc_thr4_cmiss_stm_c & agc_thrx_un_cacheable)
    thr5_unc_is_valid <= (agc_thr5_cmiss_stm_c & agc_thrx_un_cacheable)
    thr6_unc_is_valid <= (agc_thr6_cmiss_stm_c & agc_thrx_un_cacheable)
    thr7_unc_is_valid <= (agc_thr7_cmiss_stm_c & agc_thrx_un_cacheable)
    _bus_0_valid_f_93 = (((((~ifu_agd_pc_f[2]) & (~ifu_agd_pc_f[1])) & ifu_agd_pc_f[0]) & (~instr_sf_valid_f)) & (~invalidation_req_f))
    _bus_0_valid_f_94 = (((((~ifu_agd_pc_f[2]) & ifu_agd_pc_f[1]) & (~instr_sf_valid_f)) & (~invalidation_req_f)) | _bus_0_valid_f_93)
    bus_0_valid_f <= (_bus_0_valid_f_94 | (((~ifu_agd_pc_f[1]) & (~ifu_agd_pc_f[0])) & (~invalidation_req_f)))
    _bus_1_valid_f_95 = ((((~ifu_agd_pc_f[1]) & ifu_agd_pc_f[0]) & (~invalidation_req_f)) | ((((~ifu_agd_pc_f[1]) & (~ifu_agd_pc_f[0])) & (~instr_sf_valid_f)) & (~invalidation_req_f)))
    bus_1_valid_f <= (_bus_1_valid_f_95 | ((((~ifu_agd_pc_f[2]) & ifu_agd_pc_f[1]) & (~instr_sf_valid_f)) & (~invalidation_req_f)))
    _bus_2_valid_f_96 = (((ifu_agd_pc_f[1] & (~ifu_agd_pc_f[0])) & (~invalidation_req_f)) | ((((~ifu_agd_pc_f[1]) & ifu_agd_pc_f[0]) & (~instr_sf_valid_f)) & (~invalidation_req_f)))
    _bus_2_valid_f_97 = (_bus_2_valid_f_96 | ((((~ifu_agd_pc_f[1]) & (~ifu_agd_pc_f[0])) & (~instr_sf_valid_f)) & (~invalidation_req_f)))
    bus_2_valid_f <= (_bus_2_valid_f_97 | ((((~ifu_agd_pc_f[2]) & ifu_agd_pc_f[0]) & (~instr_sf_valid_f)) & (~invalidation_req_f)))
    _bus_3_valid_f_98 = (((ifu_agd_pc_f[1] & ifu_agd_pc_f[0]) & (~invalidation_req_f)) | (((ifu_agd_pc_f[1] & (~ifu_agd_pc_f[0])) & (~instr_sf_valid_f)) & (~invalidation_req_f)))
    _bus_3_valid_f_99 = (_bus_3_valid_f_98 | ((((~ifu_agd_pc_f[1]) & ifu_agd_pc_f[0]) & (~instr_sf_valid_f)) & (~invalidation_req_f)))
    bus_3_valid_f <= (_bus_3_valid_f_99 | ((((~ifu_agd_pc_f[1]) & (~ifu_agd_pc_f[0])) & (~instr_sf_valid_f)) & (~invalidation_req_f)))
    next_any_instr_v_c <= (((bus_3_valid_f | bus_2_valid_f) | bus_1_valid_f) | bus_0_valid_f)
    any_instr_v_q_c <= ((any_instr_v_c & (~itb_cmiss_c)) & agc_fetch_v_c)
    agc_itb_itb_miss_c_q <= (((itb_itb_miss_c & agc_fetch_v_c_dup_unq) & (~va_hole_excp_c)) & (~invalidation_req_c))
    agc_itb_itb_miss_c_int_q <= (((itb_itb_miss_c & agc_fetch_v_int_c) & (~va_hole_excp_c)) & (~invalidation_req_c))
    _exception_valid_c_100 = (((itb_itb_acc_viol_no_priority | va_hole_exception_c) | nfo_tlb_exception_no_priority) | tag_perror_no_priority)
    _exception_valid_c_101 = (((_exception_valid_c_100 | itb_mhit_no_priority) | tte_tag_parity_no_priority) | ic_valid_err_no_priority)
    _exception_valid_c_102 = (((_exception_valid_c_101 | tag_multiple_hit_no_priority) | tte_data_parity_no_priority) & agc_fetch_v_c_dup_unq)
    exception_valid_c <= (agc_itb_itb_miss_c_q | _exception_valid_c_102)
    ftu_exception_valid_c <= (agc_itb_itb_miss_c_q | _exception_valid_c_102)
    exception_valid_int_c <= ((agc_itb_itb_miss_c_int_q | itb_itb_acc_viol_int_c) | va_hole_exception_int_c)
    instr_3_v_q_c <= ((bus_3_valid_c & (~itb_cmiss_c)) & agc_fetch_v_c)
    instr_2_v_q_c <= ((bus_2_valid_c & (~itb_cmiss_c)) & agc_fetch_v_c)
    instr_1_v_q_c <= ((bus_1_valid_c & (~itb_cmiss_c)) & agc_fetch_v_c)
    instr_0_v_q_c <= ((bus_0_valid_c & (~itb_cmiss_c)) & agc_fetch_v_c)
    _next_priv_state_103 = ((ftp_curr_fetch_thr_f[0] & (hpstate_hpriv_ff[0] | pstate_priv_ff[0])) | (ftp_curr_fetch_thr_f[1] & (hpstate_hpriv_ff[1] | pstate_priv_ff[1])))
    _next_priv_state_104 = ((_next_priv_state_103 | (ftp_curr_fetch_thr_f[2] & (hpstate_hpriv_ff[2] | pstate_priv_ff[2]))) | (ftp_curr_fetch_thr_f[3] & (hpstate_hpriv_ff[3] | pstate_priv_ff[3])))
    _next_priv_state_105 = ((_next_priv_state_104 | (ftp_curr_fetch_thr_f[4] & (hpstate_hpriv_ff[4] | pstate_priv_ff[4]))) | (ftp_curr_fetch_thr_f[5] & (hpstate_hpriv_ff[5] | pstate_priv_ff[5])))
    _next_priv_state_106 = ((_next_priv_state_105 | (ftp_curr_fetch_thr_f[6] & (hpstate_hpriv_ff[6] | pstate_priv_ff[6]))) | (ftp_curr_fetch_thr_f[7] & (hpstate_hpriv_ff[7] | pstate_priv_ff[7])))
    next_priv_state <= (ftp_fetch_v_f & _next_priv_state_106)
    prty_ctxt <= mux(tlb_context0_hit, prty_ctxt0_c, prty_ctxt1_c)
    _tag_parity_gen_107 = (((tlb_pgsize[2] & prty_256m_c) | (((~tlb_pgsize[2]) & tlb_pgsize[1]) & prty_4m_c)) | ((((~tlb_pgsize[2]) & (~tlb_pgsize[1])) & tlb_pgsize[0]) & prty_64k_c))
    _tag_parity_gen_108 = (_tag_parity_gen_107 | ((((~tlb_pgsize[2]) & (~tlb_pgsize[1])) & (~tlb_pgsize[0])) & prty_8k_c))
    tag_parity_gen <= (_tag_parity_gen_108 ^ (prty_ctxt & (~agc_itc_real_c)))
    agc_itb_tag_perr_c <= ((itlb_cam_vld_c & (tag_parity_gen ^ itb_tte_tag_parity)) & agc_fetch_v_c_unq)
    itb_tag_perr <= ((itlb_cam_vld_c & (tag_parity_gen ^ itb_tte_tag_parity)) & agc_fetch_v_c_unq)
    itb_mhit_en_c <= ((((itb_itb_mhit_c & cerer_ittm_ff) & (~va_hole_exception_c)) & agc_fetch_v_c_dup_unq) & (~invalidation_req_c))
    _tte_tag_parity_en_c_109 = ((((itb_tag_perr & cerer_ittp_ff) & (~itb_itb_miss_c)) & (~itb_mhit_en_c)) & (~va_hole_exception_c))
    tte_tag_parity_en_c <= ((_tte_tag_parity_en_c_109 & agc_fetch_v_c_dup_unq) & (~invalidation_req_c))
    _tte_data_parity_en_c_110 = ((((itb_tte_data_parity & cerer_itdp_ff) & (~tte_tag_parity_en_c)) & (~itb_mhit_en_c)) & agc_fetch_v_c_unq)
    tte_data_parity_en_c <= (((_tte_data_parity_en_c_110 & itb_cam_hit_c) & (~va_hole_exception_c)) & (~invalidation_req_c))
    _itb_itb_acc_viol_c_111 = ((((itb_tte_p_c & agc_fetch_v_c_dup_unq) & (~agc_priv_state_c)) & (~itb_itb_miss_c)) & (~invalidation_req_c))
    itb_itb_acc_viol_c <= (((_itb_itb_acc_viol_c_111 & (~va_hole_excp_c)) & (~itb_mhit_en_c)) & (~tte_tag_parity_en_c))
    _itb_itb_acc_viol_int_c_112 = ((((itb_tte_p_c & agc_fetch_v_int_c) & (~agc_priv_state_c)) & (~itb_itb_miss_c)) & (~invalidation_req_c))
    itb_itb_acc_viol_int_c <= (((_itb_itb_acc_viol_int_c_112 & (~va_hole_excp_c)) & (~itb_mhit_en_c)) & (~tte_tag_parity_en_c))
    _nfo_tlb_exception_113 = ((((tlb_nfo & itb_cam_hit_c) & agc_fetch_v_c_dup_unq) & (~invalidation_req_c)) & (~va_hole_excp_c))
    nfo_tlb_exception <= (((_nfo_tlb_exception_113 & (~(itb_tte_p_c & (~agc_priv_state_c)))) & (~itb_mhit_en_c)) & (~tte_tag_parity_en_c))
    _ic_valid_err_c_en_114 = ((((ic_valid_err_c & cerer_icvp_ff) & (~invalidation_req_c)) & agc_fetch_v_c_unq) & (~va_hole_exception_c))
    _ic_valid_err_c_en_115 = (((_ic_valid_err_c_en_114 & (~itb_mhit_en_c)) & (~tte_tag_parity_en_c)) & (~itb_itb_acc_viol_c))
    ic_valid_err_c_en <= ((_ic_valid_err_c_en_115 & (~nfo_tlb_exception)) & itb_cam_hit_c)
    _tag_perror_en_c_116 = ((((agc_tag_perror_c & cerer_ictp_ff) & (~invalidation_req_c)) & agc_fetch_v_c_unq) & (~va_hole_exception_c))
    _tag_perror_en_c_117 = ((((_tag_perror_en_c_116 & (~ic_valid_err_c_en)) & (~itb_mhit_en_c)) & (~tte_tag_parity_en_c)) & (~itb_itb_acc_viol_c))
    tag_perror_en_c <= ((_tag_perror_en_c_117 & (~nfo_tlb_exception)) & itb_cam_hit_c)
    _tag_multiple_hit_en_118 = ((((ic_tag_multiple_hit & cerer_ictm_ff) & (~invalidation_req_c)) & agc_fetch_v_c_unq) & (~ic_valid_err_c_en))
    _tag_multiple_hit_en_119 = (((_tag_multiple_hit_en_118 & (~va_hole_exception_c)) & (~tag_perror_en_c)) & agc_ic_enable_thr_c)
    _tag_multiple_hit_en_120 = (((_tag_multiple_hit_en_119 & (~itb_mhit_en_c)) & (~tte_tag_parity_en_c)) & (~itb_itb_acc_viol_c))
    tag_multiple_hit_en <= ((_tag_multiple_hit_en_120 & (~nfo_tlb_exception)) & itb_cam_hit_c)
    l2_ucorr_err_en <= (l2_ucorr_err & cerer_icl2u_ff)
    l2_corr_err_en <= (l2_corr_err & cerer_icl2c_ff)
    l2_ndata_err_en <= (l2_ndata_err & cerer_icl2nd_ff)
    ftu_ic_no_err_c <= ((l2_ucorr_err_en | l2_ndata_err_en) | agc_fetch_v_c_dup_unq)
    l2_cache_miss_no_error <= (((l2_cache_miss & (~l2_ucorr_err_en)) & (~l2_corr_err_en)) & (~l2_ndata_err_en))
    l2_uncorr_err_en_no_l2_miss <= ((l2_ucorr_err & cerer_icl2u_ff) & (~l2_cache_miss))
    l2_cache_miss_n_corr <= (l2_cache_miss & l2_corr_err_en)
    l2_cache_miss_n_uncorr <= (l2_cache_miss & l2_ucorr_err_en)
    l2_cache_miss_n_ndata <= (l2_cache_miss & l2_ndata_err_en)
    way_sel_all_but_0 <= reduce_or(itb_icd_waysel_c[7..1])
    way_sel_all_but_1 <= (reduce_or(itb_icd_waysel_c[7..2]) | itb_icd_waysel_c[0])
    way_sel_all_but_2 <= (reduce_or(itb_icd_waysel_c[7..3]) | reduce_or(itb_icd_waysel_c[1..0]))
    way_sel_all_but_3 <= (reduce_or(itb_icd_waysel_c[7..4]) | reduce_or(itb_icd_waysel_c[2..0]))
    way_sel_all_but_4 <= (reduce_or(itb_icd_waysel_c[7..5]) | reduce_or(itb_icd_waysel_c[3..0]))
    way_sel_all_but_5 <= (reduce_or(itb_icd_waysel_c[7..6]) | reduce_or(itb_icd_waysel_c[4..0]))
    way_sel_all_but_6 <= (itb_icd_waysel_c[7] | reduce_or(itb_icd_waysel_c[5..0]))
    way_sel_all_but_7 <= reduce_or(itb_icd_waysel_c[6..0])
    _ic_tag_multiple_hit_121 = (((itb_icd_waysel_c[0] & way_sel_all_but_0) | (itb_icd_waysel_c[1] & way_sel_all_but_1)) | (itb_icd_waysel_c[2] & way_sel_all_but_2))
    _ic_tag_multiple_hit_122 = ((_ic_tag_multiple_hit_121 | (itb_icd_waysel_c[3] & way_sel_all_but_3)) | (itb_icd_waysel_c[4] & way_sel_all_but_4))
    _ic_tag_multiple_hit_123 = ((_ic_tag_multiple_hit_122 | (itb_icd_waysel_c[5] & way_sel_all_but_5)) | (itb_icd_waysel_c[6] & way_sel_all_but_6))
    ic_tag_multiple_hit <= (_ic_tag_multiple_hit_123 | (itb_icd_waysel_c[7] & way_sel_all_but_7))
    va_hole_exception_c <= ((va_hole_excp_c & agc_fetch_v_c_dup_unq) & (~invalidation_req_c))
    va_hole_exception_int_c <= ((va_hole_excp_c & agc_fetch_v_int_c) & (~invalidation_req_c))
    agc_thr0_itb_miss_c <= ((agc_itb_itb_miss_c_q & curr_fetch_thr_c[0]) & (~redirect_ibu_int_bf_0_0))
    agc_thr1_itb_miss_c <= ((agc_itb_itb_miss_c_q & curr_fetch_thr_c[1]) & (~redirect_ibu_int_bf_1_1))
    agc_thr2_itb_miss_c <= ((agc_itb_itb_miss_c_q & curr_fetch_thr_c[2]) & (~redirect_ibu_int_bf_2_2))
    agc_thr3_itb_miss_c <= ((agc_itb_itb_miss_c_q & curr_fetch_thr_c[3]) & (~redirect_ibu_int_bf_3_3))
    agc_thr4_itb_miss_c <= ((agc_itb_itb_miss_c_q & curr_fetch_thr_c[4]) & (~redirect_ibu_int_bf_4_4))
    agc_thr5_itb_miss_c <= ((agc_itb_itb_miss_c_q & curr_fetch_thr_c[5]) & (~redirect_ibu_int_bf_5_5))
    agc_thr6_itb_miss_c <= ((agc_itb_itb_miss_c_q & curr_fetch_thr_c[6]) & (~redirect_ibu_int_bf_6_6))
    agc_thr7_itb_miss_c <= ((agc_itb_itb_miss_c_q & curr_fetch_thr_c[7]) & (~redirect_ibu_int_bf_7_7))
    agc_itc_real_c_q <= ((agc_itc_real_c & agc_fetch_v_c) & agc_itb_itb_miss_c_q)
    va_hole_exception_c_r <= (va_hole_exception_c & agc_itc_real_c)
    agc_thrx_un_cacheable <= ftu_paddr_unq_39
    next_ic_enable_thr_c <= reduce_or((agc_icache_enable & ftp_curr_fetch_thr_f))
    next_ic_enable_thr_c_l <= (~next_ic_enable_thr_c)
    ic_valid_err_unq <= (itlb_valid_dupl_c != itlb_valid_c)
    ic_valid_err_c <= (ic_valid_err_unq & (~agc_ic_disable_thr_c))
    err_tag_w0_parity_c <= reduce_xor(w0_8b_parity_c)
    err_tag_w1_parity_c <= reduce_xor(w1_8b_parity_c)
    err_tag_w2_parity_c <= reduce_xor(w2_8b_parity_c)
    err_tag_w3_parity_c <= reduce_xor(w3_8b_parity_c)
    err_tag_w4_parity_c <= reduce_xor(w4_8b_parity_c)
    err_tag_w5_parity_c <= reduce_xor(w5_8b_parity_c)
    err_tag_w6_parity_c <= reduce_xor(w6_8b_parity_c)
    err_tag_w7_parity_c <= reduce_xor(w7_8b_parity_c)
    ftu_thr0_inv_req_c <= (((invalidation_req_c & curr_fetch_thr_c[0]) & (~tsm_thr0_no_new_miss)) & agc_fetch_v_int_c)
    ftu_thr1_inv_req_c <= (((invalidation_req_c & curr_fetch_thr_c[1]) & (~tsm_thr1_no_new_miss)) & agc_fetch_v_int_c)
    ftu_thr2_inv_req_c <= (((invalidation_req_c & curr_fetch_thr_c[2]) & (~tsm_thr2_no_new_miss)) & agc_fetch_v_int_c)
    ftu_thr3_inv_req_c <= (((invalidation_req_c & curr_fetch_thr_c[3]) & (~tsm_thr3_no_new_miss)) & agc_fetch_v_int_c)
    ftu_thr4_inv_req_c <= (((invalidation_req_c & curr_fetch_thr_c[4]) & (~tsm_thr4_no_new_miss)) & agc_fetch_v_int_c)
    ftu_thr5_inv_req_c <= (((invalidation_req_c & curr_fetch_thr_c[5]) & (~tsm_thr5_no_new_miss)) & agc_fetch_v_int_c)
    ftu_thr6_inv_req_c <= (((invalidation_req_c & curr_fetch_thr_c[6]) & (~tsm_thr6_no_new_miss)) & agc_fetch_v_int_c)
    ftu_thr7_inv_req_c <= (((invalidation_req_c & curr_fetch_thr_c[7]) & (~tsm_thr7_no_new_miss)) & agc_fetch_v_int_c)
    agc_tag_perror_c <= reduce_or(agc_tag_pe_c)
    itb_mhit_no_priority <= ((itb_itb_mhit_c & cerer_ittm_ff) & (~invalidation_req_c))
    tte_tag_parity_no_priority <= ((((itb_tag_perr & cerer_ittp_ff) & itb_cam_hit_c) & (~itb_itb_mhit_c)) & (~invalidation_req_c))
    tte_data_parity_no_priority <= ((((itb_tte_data_parity & cerer_itdp_ff) & itb_cam_hit_c) & (~itb_itb_mhit_c)) & (~invalidation_req_c))
    itb_itb_acc_viol_no_priority <= ((((itb_tte_p_c & (~agc_priv_state_c)) & (~itb_itb_miss_c)) & (~invalidation_req_c)) & (~itb_itb_mhit_c))
    nfo_tlb_exception_no_priority <= (((tlb_nfo & itb_cam_hit_c) & (~invalidation_req_c)) & (~itb_itb_mhit_c))
    ic_valid_err_no_priority <= ((((ic_valid_err_c & cerer_icvp_ff) & (~invalidation_req_c)) & (~itb_itb_mhit_c)) & itb_cam_hit_c)
    tag_perror_no_priority <= (((agc_tag_perror_c & cerer_ictp_ff) & (~invalidation_req_c)) & itb_cam_hit_c)
    tag_multiple_hit_no_priority <= ((((ic_tag_multiple_hit & cerer_ictm_ff) & (~invalidation_req_c)) & agc_ic_enable_thr_c) & itb_cam_hit_c)
    _err_excp_set_124 = (((itb_mhit_no_priority | va_hole_exception_c) | nfo_tlb_exception_no_priority) | tag_perror_no_priority)
    _err_excp_set_125 = (((_err_excp_set_124 | itb_itb_acc_viol_no_priority) | tte_tag_parity_no_priority) | ic_valid_err_no_priority)
    err_excp_set <= ((_err_excp_set_125 | tag_multiple_hit_no_priority) | tte_data_parity_no_priority)
    agc_thr0_err_detect_c <= ((err_excp_set & curr_fetch_thr_c[0]) & agc_fetch_v_int_c)
    agc_thr1_err_detect_c <= ((err_excp_set & curr_fetch_thr_c[1]) & agc_fetch_v_int_c)
    agc_thr2_err_detect_c <= ((err_excp_set & curr_fetch_thr_c[2]) & agc_fetch_v_int_c)
    agc_thr3_err_detect_c <= ((err_excp_set & curr_fetch_thr_c[3]) & agc_fetch_v_int_c)
    agc_thr4_err_detect_c <= ((err_excp_set & curr_fetch_thr_c[4]) & agc_fetch_v_int_c)
    agc_thr5_err_detect_c <= ((err_excp_set & curr_fetch_thr_c[5]) & agc_fetch_v_int_c)
    agc_thr6_err_detect_c <= ((err_excp_set & curr_fetch_thr_c[6]) & agc_fetch_v_int_c)
    agc_thr7_err_detect_c <= ((err_excp_set & curr_fetch_thr_c[7]) & agc_fetch_v_int_c)
    asi_mbist_addr_bf <= mux(mbi_run_bf, mbi_bist_word_en_bf, asi_addr_bf[2..0])
    agc_word_en_bf <= mux((ftp_asi_mbist_access_bf & (~mbi_run_bf)), word_en_asi, lit(255, width: 8))
    thr0_valid_exception_p <= thr0_exception_valid_kill_c
    thr1_valid_exception_p <= thr1_exception_valid_kill_c
    thr2_valid_exception_p <= thr2_exception_valid_kill_c
    thr3_valid_exception_p <= thr3_exception_valid_kill_c
    thr4_valid_exception_p <= thr4_exception_valid_kill_c
    thr5_valid_exception_p <= thr5_exception_valid_kill_c
    thr6_valid_exception_p <= thr6_exception_valid_kill_c
    thr7_valid_exception_p <= thr7_exception_valid_kill_c
    thr0_way_write_en <= thr0_valid_exception_p
    thr1_way_write_en <= thr1_valid_exception_p
    thr2_way_write_en <= thr2_valid_exception_p
    thr3_way_write_en <= thr3_valid_exception_p
    thr4_way_write_en <= thr4_valid_exception_p
    thr5_way_write_en <= thr5_valid_exception_p
    thr6_way_write_en <= thr6_valid_exception_p
    thr7_way_write_en <= thr7_valid_exception_p
    _error_way_muxed_p_126 = ((ic_valid_err_p_en.replicate(3) & valid_err_way_p) | (tag_perror_en_p.replicate(3) & perr_way_p))
    error_way_muxed_p <= (_error_way_muxed_p_126 | (tag_multiple_hit_en_p.replicate(3) & fetch_way_p))
    thr0_excp_way_in <= mux(thr0_way_write_en, error_way_muxed_p, ftu_thr0_excp_way)
    thr1_excp_way_in <= mux(thr1_way_write_en, error_way_muxed_p, ftu_thr1_excp_way)
    thr2_excp_way_in <= mux(thr2_way_write_en, error_way_muxed_p, ftu_thr2_excp_way)
    thr3_excp_way_in <= mux(thr3_way_write_en, error_way_muxed_p, ftu_thr3_excp_way)
    thr4_excp_way_in <= mux(thr4_way_write_en, error_way_muxed_p, ftu_thr4_excp_way)
    thr5_excp_way_in <= mux(thr5_way_write_en, error_way_muxed_p, ftu_thr5_excp_way)
    thr6_excp_way_in <= mux(thr6_way_write_en, error_way_muxed_p, ftu_thr6_excp_way)
    thr7_excp_way_in <= mux(thr7_way_write_en, error_way_muxed_p, ftu_thr7_excp_way)
    _excp_way_valid_in_127 = ((((thr7_way_write_en | thr6_way_write_en) | thr5_way_write_en) | thr4_way_write_en) | thr3_way_write_en)
    excp_way_valid_in <= (((_excp_way_valid_in_127 | thr2_way_write_en) | thr1_way_write_en) | thr0_way_write_en)
    next_itlb_busy <= itc_demap_next
    ith_det_req_bbf <= (asi_ith_det_req | (ith_det_req_ff & (itlb_busy_bf | itlb_busy_f)))
    next_enabled_thread <= spc_core_running_status
    _next_single_thread_active_128 = ((enabled_threads_dup[1] & (~reduce_or(enabled_threads_dup[7..2]))) & (~enabled_threads_dup[0]))
    _next_single_thread_active_129 = ((enabled_threads_dup[0] & (~reduce_or(enabled_threads_dup[7..1]))) | _next_single_thread_active_128)
    _next_single_thread_active_130 = ((enabled_threads_dup[2] & (~reduce_or(enabled_threads_dup[7..3]))) & (~reduce_or(enabled_threads_dup[1..0])))
    _next_single_thread_active_131 = ((enabled_threads_dup[3] & (~reduce_or(enabled_threads_dup[7..4]))) & (~reduce_or(enabled_threads_dup[2..0])))
    _next_single_thread_active_132 = ((_next_single_thread_active_129 | _next_single_thread_active_130) | _next_single_thread_active_131)
    _next_single_thread_active_133 = ((enabled_threads_dup[4] & (~reduce_or(enabled_threads_dup[7..5]))) & (~reduce_or(enabled_threads_dup[3..0])))
    _next_single_thread_active_134 = ((enabled_threads_dup[5] & (~reduce_or(enabled_threads_dup[7..6]))) & (~reduce_or(enabled_threads_dup[4..0])))
    _next_single_thread_active_135 = ((_next_single_thread_active_132 | _next_single_thread_active_133) | _next_single_thread_active_134)
    _next_single_thread_active_136 = ((enabled_threads_dup[6] & (~enabled_threads_dup[7])) & (~reduce_or(enabled_threads_dup[5..0])))
    next_single_thread_active <= ((_next_single_thread_active_135 | _next_single_thread_active_136) | (enabled_threads_dup[7] & (~reduce_or(enabled_threads_dup[6..0]))))
    _invalidation_req_f_137 = ((ftp_fetch_thr_q_f[0] & invalidation_req_ff[0]) | (ftp_fetch_thr_q_f[1] & invalidation_req_ff[1]))
    _invalidation_req_f_138 = ((_invalidation_req_f_137 | (ftp_fetch_thr_q_f[2] & invalidation_req_ff[2])) | (ftp_fetch_thr_q_f[3] & invalidation_req_ff[3]))
    _invalidation_req_f_139 = ((_invalidation_req_f_138 | (ftp_fetch_thr_q_f[4] & invalidation_req_ff[4])) | (ftp_fetch_thr_q_f[5] & invalidation_req_ff[5]))
    invalidation_req_f <= ((_invalidation_req_f_139 | (ftp_fetch_thr_q_f[6] & invalidation_req_ff[6])) | (ftp_fetch_thr_q_f[7] & invalidation_req_ff[7]))
    agc_any_invalidation_req_f <= invalidation_req_f
    thr0_kill_after_invalidation <= (invalidation_req_c & curr_fetch_thr_c[0])
    thr1_kill_after_invalidation <= (invalidation_req_c & curr_fetch_thr_c[1])
    thr2_kill_after_invalidation <= (invalidation_req_c & curr_fetch_thr_c[2])
    thr3_kill_after_invalidation <= (invalidation_req_c & curr_fetch_thr_c[3])
    thr4_kill_after_invalidation <= (invalidation_req_c & curr_fetch_thr_c[4])
    thr5_kill_after_invalidation <= (invalidation_req_c & curr_fetch_thr_c[5])
    thr6_kill_after_invalidation <= (invalidation_req_c & curr_fetch_thr_c[6])
    thr7_kill_after_invalidation <= (invalidation_req_c & curr_fetch_thr_c[7])
    cms_itb_cmiss_c_q <= ((((itb_cmiss_c & agc_fetch_v_c_unq) & (~itb_itb_miss_c)) & (~agc_kill_fetch_cv_int2_c)) & agc_qualify_cmiss)
    _ftu_agc_thr0_cmiss_c_140 = (((cms_itb_cmiss_c_q & cms_curr_fetch_thr_c[0]) & (~tsm_thr0_no_new_miss)) & (~cms_tlu_flush_f[0]))
    ftu_agc_thr0_cmiss_c <= (_ftu_agc_thr0_cmiss_c_140 & (~agc_thr0_br_misp_f))
    _ftu_agc_thr1_cmiss_c_141 = (((cms_itb_cmiss_c_q & cms_curr_fetch_thr_c[1]) & (~tsm_thr1_no_new_miss)) & (~cms_tlu_flush_f[1]))
    ftu_agc_thr1_cmiss_c <= (_ftu_agc_thr1_cmiss_c_141 & (~agc_thr1_br_misp_f))
    _ftu_agc_thr2_cmiss_c_142 = (((cms_itb_cmiss_c_q & cms_curr_fetch_thr_c[2]) & (~tsm_thr2_no_new_miss)) & (~cms_tlu_flush_f[2]))
    ftu_agc_thr2_cmiss_c <= (_ftu_agc_thr2_cmiss_c_142 & (~agc_thr2_br_misp_f))
    _ftu_agc_thr3_cmiss_c_143 = (((cms_itb_cmiss_c_q & cms_curr_fetch_thr_c[3]) & (~tsm_thr3_no_new_miss)) & (~cms_tlu_flush_f[3]))
    ftu_agc_thr3_cmiss_c <= (_ftu_agc_thr3_cmiss_c_143 & (~agc_thr3_br_misp_f))
    _ftu_agc_thr4_cmiss_c_144 = (((cms_itb_cmiss_c_q & cms_curr_fetch_thr_c[4]) & (~tsm_thr4_no_new_miss)) & (~cms_tlu_flush_f[4]))
    ftu_agc_thr4_cmiss_c <= (_ftu_agc_thr4_cmiss_c_144 & (~agc_thr4_br_misp_f))
    _ftu_agc_thr5_cmiss_c_145 = (((cms_itb_cmiss_c_q & cms_curr_fetch_thr_c[5]) & (~tsm_thr5_no_new_miss)) & (~cms_tlu_flush_f[5]))
    ftu_agc_thr5_cmiss_c <= (_ftu_agc_thr5_cmiss_c_145 & (~agc_thr5_br_misp_f))
    _ftu_agc_thr6_cmiss_c_146 = (((cms_itb_cmiss_c_q & cms_curr_fetch_thr_c[6]) & (~tsm_thr6_no_new_miss)) & (~cms_tlu_flush_f[6]))
    ftu_agc_thr6_cmiss_c <= (_ftu_agc_thr6_cmiss_c_146 & (~agc_thr6_br_misp_f))
    _ftu_agc_thr7_cmiss_c_147 = (((cms_itb_cmiss_c_q & cms_curr_fetch_thr_c[7]) & (~tsm_thr7_no_new_miss)) & (~cms_tlu_flush_f[7]))
    ftu_agc_thr7_cmiss_c <= (_ftu_agc_thr7_cmiss_c_147 & (~agc_thr7_br_misp_f))
    se <= tcu_scan_en
    tlu_ceter_pscce_reg_scanin <= scan_in
    br_misp_data_reg_scanin <= tlu_ceter_pscce_reg_scanout
    br_misp_data_dup_reg_scanin <= br_misp_data_reg_scanout
    tid_dec_w_reg_scanin <= br_misp_data_dup_reg_scanout
    curr_fetch_thr_c_reg_scanin <= tid_dec_w_reg_scanout
    cms_curr_fetch_thr_c_reg_scanin <= curr_fetch_thr_c_reg_scanout
    sf_valid_reg_scanin <= cms_curr_fetch_thr_c_reg_scanout
    sf_valid_dup_reg_scanin <= sf_valid_reg_scanout
    sf_valid_by_pass_f_reg_scanin <= sf_valid_dup_reg_scanout
    sf_valid_by_pass_c_reg_scanin <= sf_valid_by_pass_f_reg_scanout
    sf_v_c_scanin <= sf_valid_by_pass_c_reg_scanout
    unc_valid_reg_scanin <= sf_v_c_scanout
    thr0_pc_f_inc_reg_scanin <= unc_valid_reg_scanout
    thr1_pc_f_inc_reg_scanin <= thr0_pc_f_inc_reg_scanout
    thr2_pc_f_inc_reg_scanin <= thr1_pc_f_inc_reg_scanout
    thr3_pc_f_inc_reg_scanin <= thr2_pc_f_inc_reg_scanout
    thr4_pc_f_inc_reg_scanin <= thr3_pc_f_inc_reg_scanout
    thr5_pc_f_inc_reg_scanin <= thr4_pc_f_inc_reg_scanout
    thr6_pc_f_inc_reg_scanin <= thr5_pc_f_inc_reg_scanout
    thr7_pc_f_inc_reg_scanin <= thr6_pc_f_inc_reg_scanout
    tlu_flush_ifu_reg_scanin <= thr7_pc_f_inc_reg_scanout
    tlu_flush_ifu_d_reg_scanin <= tlu_flush_ifu_reg_scanout
    cms_tlu_flush_ifu_reg_scanin <= tlu_flush_ifu_d_reg_scanout
    load_flush_reg_scanin <= cms_tlu_flush_ifu_reg_scanout
    kill_fetch_vc_reg_scanin <= load_flush_reg_scanout
    kill_fetch_vc_2_reg_scanin <= kill_fetch_vc_reg_scanout
    exception_valid_kill_reg_scanin <= kill_fetch_vc_2_reg_scanout
    exception_valid_kill1_reg_scanin <= exception_valid_kill_reg_scanout
    thrx_exception_valid_kill_reg_scanin <= exception_valid_kill1_reg_scanout
    thrx_redirect_reg_scanin <= thrx_exception_valid_kill_reg_scanout
    thrx_ibu_redirect_reg_scanin <= thrx_redirect_reg_scanout
    other_flushes_reg_scanin <= thrx_ibu_redirect_reg_scanout
    cmu_fill_byp_thread_reg_scanin <= other_flushes_reg_scanout
    by_pass_thread_bf_reg_scanin <= cmu_fill_byp_thread_reg_scanout
    by_pass_sel_f_reg_scanin <= by_pass_thread_bf_reg_scanout
    by_pass_sel_c_reg_scanin <= by_pass_sel_f_reg_scanout
    by_pass_thread_f_reg_scanin <= by_pass_sel_c_reg_scanout
    fetchalid_cnq_reg_scanin <= by_pass_thread_f_reg_scanout
    fetch_v_dup_c_reg_scanin <= fetchalid_cnq_reg_scanout
    cycle_2_by_pass_f_reg_scanin <= fetch_v_dup_c_reg_scanout
    cycle_3_by_pass_f_reg_scanin <= cycle_2_by_pass_f_reg_scanout
    cycle_3_by_pass_c_reg_scanin <= cycle_3_by_pass_f_reg_scanout
    cmu_any_data_ready_reg_scanin <= cycle_3_by_pass_c_reg_scanout
    tsm_thrx_kill_by_pass_reg_scanin <= cmu_any_data_ready_reg_scanout
    by_pass_v_f_reg_scanin <= tsm_thrx_kill_by_pass_reg_scanout
    by_pass_v_c_reg_scanin <= by_pass_v_f_reg_scanout
    by_pass_instr_v_f_reg_scanin <= by_pass_v_c_reg_scanout
    by_pass_instr_v_c_reg_scanin <= by_pass_instr_v_f_reg_scanout
    bus_first_reg_scanin <= by_pass_instr_v_c_reg_scanout
    thrx_sf_kill_reg_scanin <= bus_first_reg_scanout
    mbist_data_in_reg_scanin <= thrx_sf_kill_reg_scanout
    cmu_fill_wrway_reg_scanin <= mbist_data_in_reg_scanout
    asi_mbist_way_f_reg_scanin <= cmu_fill_wrway_reg_scanout
    vl_data_reg_scanin <= asi_mbist_way_f_reg_scanout
    itlb_valid_reg_scanin <= vl_data_reg_scanout
    itlb_valid_dupl_reg_scanin <= itlb_valid_reg_scanout
    va_hole_excp_c_reg_scanin <= itlb_valid_dupl_reg_scanout
    addr_bit_5_bf_reg_scanin <= va_hole_excp_c_reg_scanout
    inv_bit_5_bf_reg_scanin <= addr_bit_5_bf_reg_scanout
    wrway_bf_reg_scanin <= inv_bit_5_bf_reg_scanout
    inv_way_bf_reg_scanin <= wrway_bf_reg_scanout
    inv_way1_bf_reg_scanin <= inv_way_bf_reg_scanout
    inv_line_bf_reg_scanin <= inv_way1_bf_reg_scanout
    evic_line_bf_reg_scanin <= inv_line_bf_reg_scanout
    data_ready_bf_reg_scanin <= evic_line_bf_reg_scanout
    l2_cache_miss_in_reg_scanin <= data_ready_bf_reg_scanout
    l2_cache_miss_1_reg_scanin <= l2_cache_miss_in_reg_scanout
    l2_cache_miss_2_reg_scanin <= l2_cache_miss_1_reg_scanout
    ic_instr_v_reg_scanin <= l2_cache_miss_2_reg_scanout
    any_instr_v_c_reg_scanin <= ic_instr_v_reg_scanout
    hpstate_reg_scanin <= any_instr_v_c_reg_scanout
    priv_state_c_reg_scanin <= hpstate_reg_scanout
    tlb_parity_reg_scanin <= priv_state_c_reg_scanout
    itlb_cam_vld_c_reg_scanin <= tlb_parity_reg_scanout
    cerer_en_reg_scanin <= itlb_cam_vld_c_reg_scanout
    itc_real_f_reg_scanin <= cerer_en_reg_scanout
    itc_real_c_reg_scanin <= itc_real_f_reg_scanout
    cntx_sel_reg_scanin <= itc_real_c_reg_scanout
    lsu_no_icm_reg_scanin <= cntx_sel_reg_scanout
    ic_enable_reg_scanin <= lsu_no_icm_reg_scanout
    thr_c_ic_enable_reg_scanin <= ic_enable_reg_scanout
    thr_c_ic_disable_reg_scanin <= thr_c_ic_enable_reg_scanout
    dff_8b_prty_7_scanin <= thr_c_ic_disable_reg_scanout
    dff_8b_prty_5_scanin <= dff_8b_prty_7_scanout
    dff_8b_prty_3_scanin <= dff_8b_prty_5_scanout
    dff_8b_prty_1_scanin <= dff_8b_prty_3_scanout
    asi_sel_word_reg_scanin <= dff_8b_prty_1_scanout
    fetch_way_p_reg_scanin <= asi_sel_word_reg_scanout
    valid_err_way_p_reg_scanin <= fetch_way_p_reg_scanout
    tag_pe_way_scanin <= valid_err_way_p_reg_scanout
    tag_perror_en_reg_scanin <= tag_pe_way_scanout
    way_thr0_keep_reg_scanin <= tag_perror_en_reg_scanout
    way_thr1_keep_reg_scanin <= way_thr0_keep_reg_scanout
    way_thr2_keep_reg_scanin <= way_thr1_keep_reg_scanout
    way_thr3_keep_reg_scanin <= way_thr2_keep_reg_scanout
    way_thr4_keep_reg_scanin <= way_thr3_keep_reg_scanout
    way_thr5_keep_reg_scanin <= way_thr4_keep_reg_scanout
    way_thr6_keep_reg_scanin <= way_thr5_keep_reg_scanout
    way_thr7_keep_reg_scanin <= way_thr6_keep_reg_scanout
    excp_way_d_reg_scanin <= way_thr7_keep_reg_scanout
    excp_tid_d_reg_scanin <= excp_way_d_reg_scanout
    itlb_busy_reg_scanin <= excp_tid_d_reg_scanout
    itlb_busy_f_reg_scanin <= itlb_busy_reg_scanout
    ith_det_req_ff_reg_scanin <= itlb_busy_f_reg_scanout
    enabled_thr_reg_dup_scanin <= ith_det_req_ff_reg_scanout
    single_thread_active_reg_scanin <= enabled_thr_reg_dup_scanout
    invalidation_req_reg_scanin <= single_thread_active_reg_scanout
    invalidation_req_dup_reg_scanin <= invalidation_req_reg_scanout
    invalidation_req_c_reg_scanin <= invalidation_req_dup_reg_scanout
    thrx_inv_kill_reg_scanin <= invalidation_req_c_reg_scanout
    spares_scanin <= thrx_inv_kill_reg_scanout
    mbist_output_scanin <= spares_scanout
    scan_out <= mbist_output_scanout
    clkgen_l1en <= lit(1, width: 1)
    scancollar_out_clkgen_l1en <= lit(1, width: 1)
    ceter_pscce_ff <= tlu_ceter_pscce_reg_dout
    br_misp_data_reg_din <= cat(ftp_tid1_e, ftp_tid0_e, dec_br_taken_e, dec_valid_e)
    agc_valid_m <= br_misp_data_reg_dout[1..0]
    agc_br_taken_m <= br_misp_data_reg_dout[3..2]
    tid0_m <= br_misp_data_reg_dout[5..4]
    tid1_m <= br_misp_data_reg_dout[7..6]
    br_misp_data_dup_reg_din <= cat(ftp_tid1_e, ftp_tid0_e, tid1_dup_m, tid0_dup_m, dec_br_taken_e, dec_valid_e)
    agc_valid_dup_m <= br_misp_data_dup_reg_dout[1..0]
    agc_br_taken_dup_m <= br_misp_data_dup_reg_dout[3..2]
    tid0_dup_b <= br_misp_data_dup_reg_dout[5..4]
    tid1_dup_b <= br_misp_data_dup_reg_dout[7..6]
    tid0_dup_m <= br_misp_data_dup_reg_dout[9..8]
    tid1_dup_m <= br_misp_data_dup_reg_dout[11..10]
    tid_dec_w <= tid_dec_w_reg_dout
    curr_fetch_thr_c <= curr_fetch_thr_c_reg_dout
    cms_curr_fetch_thr_c <= cms_curr_fetch_thr_c_reg_dout
    sf_valid_reg_din <= cat(
      next_thr7_sf_valid_bf, next_thr6_sf_valid_bf, next_thr5_sf_valid_bf, next_thr4_sf_valid_bf,
      next_thr3_sf_valid_bf, next_thr2_sf_valid_bf, next_thr1_sf_valid_bf, next_thr0_sf_valid_bf
    )
    thr0_sf_valid_f <= sf_valid_reg_dout[0]
    thr1_sf_valid_f <= sf_valid_reg_dout[1]
    thr2_sf_valid_f <= sf_valid_reg_dout[2]
    thr3_sf_valid_f <= sf_valid_reg_dout[3]
    thr4_sf_valid_f <= sf_valid_reg_dout[4]
    thr5_sf_valid_f <= sf_valid_reg_dout[5]
    thr6_sf_valid_f <= sf_valid_reg_dout[6]
    thr7_sf_valid_f <= sf_valid_reg_dout[7]
    sf_valid_dup_reg_din <= cat(
      next_thr7_sf_valid_bf, next_thr6_sf_valid_bf, next_thr5_sf_valid_bf, next_thr4_sf_valid_bf,
      next_thr3_sf_valid_bf, next_thr2_sf_valid_bf, next_thr1_sf_valid_bf, next_thr0_sf_valid_bf
    )
    agc_thr0_sf_valid_f <= sf_valid_dup_reg_dout[0]
    agc_thr1_sf_valid_f <= sf_valid_dup_reg_dout[1]
    agc_thr2_sf_valid_f <= sf_valid_dup_reg_dout[2]
    agc_thr3_sf_valid_f <= sf_valid_dup_reg_dout[3]
    agc_thr4_sf_valid_f <= sf_valid_dup_reg_dout[4]
    agc_thr5_sf_valid_f <= sf_valid_dup_reg_dout[5]
    agc_thr6_sf_valid_f <= sf_valid_dup_reg_dout[6]
    agc_thr7_sf_valid_f <= sf_valid_dup_reg_dout[7]
    unc_valid_reg_din <= cat(
      next_thr7_unc_valid_bf, next_thr6_unc_valid_bf, next_thr5_unc_valid_bf, next_thr4_unc_valid_bf,
      next_thr3_unc_valid_bf, next_thr2_unc_valid_bf, next_thr1_unc_valid_bf, next_thr0_unc_valid_bf
    )
    thr0_unc_valid_f <= unc_valid_reg_dout[0]
    thr1_unc_valid_f <= unc_valid_reg_dout[1]
    thr2_unc_valid_f <= unc_valid_reg_dout[2]
    thr3_unc_valid_f <= unc_valid_reg_dout[3]
    thr4_unc_valid_f <= unc_valid_reg_dout[4]
    thr5_unc_valid_f <= unc_valid_reg_dout[5]
    thr6_unc_valid_f <= unc_valid_reg_dout[6]
    thr7_unc_valid_f <= unc_valid_reg_dout[7]
    thr0_pc_f_inc_reg_din <= cat(thr0_by_pass_inc_pc_bf, thr0_by_pass_pc_incr_bit5)
    agc_thr0_byp_incr_bit5 <= thr0_pc_f_inc_reg_dout[0]
    agc_thr0_byp_pc_update_bf <= thr0_pc_f_inc_reg_dout[3..1]
    thr1_pc_f_inc_reg_din <= cat(thr1_by_pass_inc_pc_bf, thr1_by_pass_pc_incr_bit5)
    agc_thr1_byp_incr_bit5 <= thr1_pc_f_inc_reg_dout[0]
    agc_thr1_byp_pc_update_bf <= thr1_pc_f_inc_reg_dout[3..1]
    thr2_pc_f_inc_reg_din <= cat(thr2_by_pass_inc_pc_bf, thr2_by_pass_pc_incr_bit5)
    agc_thr2_byp_incr_bit5 <= thr2_pc_f_inc_reg_dout[0]
    agc_thr2_byp_pc_update_bf <= thr2_pc_f_inc_reg_dout[3..1]
    thr3_pc_f_inc_reg_din <= cat(thr3_by_pass_inc_pc_bf, thr3_by_pass_pc_incr_bit5)
    agc_thr3_byp_incr_bit5 <= thr3_pc_f_inc_reg_dout[0]
    agc_thr3_byp_pc_update_bf <= thr3_pc_f_inc_reg_dout[3..1]
    thr4_pc_f_inc_reg_din <= cat(thr4_by_pass_inc_pc_bf, thr4_by_pass_pc_incr_bit5)
    agc_thr4_byp_incr_bit5 <= thr4_pc_f_inc_reg_dout[0]
    agc_thr4_byp_pc_update_bf <= thr4_pc_f_inc_reg_dout[3..1]
    thr5_pc_f_inc_reg_din <= cat(thr5_by_pass_inc_pc_bf, thr5_by_pass_pc_incr_bit5)
    agc_thr5_byp_incr_bit5 <= thr5_pc_f_inc_reg_dout[0]
    agc_thr5_byp_pc_update_bf <= thr5_pc_f_inc_reg_dout[3..1]
    thr6_pc_f_inc_reg_din <= cat(thr6_by_pass_inc_pc_bf, thr6_by_pass_pc_incr_bit5)
    agc_thr6_byp_incr_bit5 <= thr6_pc_f_inc_reg_dout[0]
    agc_thr6_byp_pc_update_bf <= thr6_pc_f_inc_reg_dout[3..1]
    thr7_pc_f_inc_reg_din <= cat(thr7_by_pass_inc_pc_bf, thr7_by_pass_pc_incr_bit5)
    agc_thr7_byp_incr_bit5 <= thr7_pc_f_inc_reg_dout[0]
    agc_thr7_byp_pc_update_bf <= thr7_pc_f_inc_reg_dout[3..1]
    tlu_flush_ifu_f <= tlu_flush_ifu_reg_dout
    tlu_flush_ifu_d_reg_din <= cat(tlu_flush_ifu_f, tlu_flush_ifu_f_d)
    tlu_flush_ifu_f_dd <= tlu_flush_ifu_d_reg_dout[7..0]
    tlu_flush_ifu_f_d <= tlu_flush_ifu_d_reg_dout[15..8]
    cms_tlu_flush_f <= cms_tlu_flush_ifu_reg_dout
    load_flush_f <= load_flush_reg_dout
    thrx_exception_valid_kill_reg_din <= cat(
      thr7_exception_valid_kill_in, thr6_exception_valid_kill_in, thr5_exception_valid_kill_in,
      thr4_exception_valid_kill_in, thr3_exception_valid_kill_in, thr2_exception_valid_kill_in,
      thr1_exception_valid_kill_in, thr0_exception_valid_kill_in, thr7_exception_valid_kill_c2_in,
      thr6_exception_valid_kill_c2_in, thr5_exception_valid_kill_c2_in,
      thr4_exception_valid_kill_c2_in, thr3_exception_valid_kill_c2_in,
      thr2_exception_valid_kill_c2_in, thr1_exception_valid_kill_c2_in,
      thr0_exception_valid_kill_c2_in
    )
    thr0_exception_valid_kill_c2 <= thrx_exception_valid_kill_reg_dout[0]
    thr1_exception_valid_kill_c2 <= thrx_exception_valid_kill_reg_dout[1]
    thr2_exception_valid_kill_c2 <= thrx_exception_valid_kill_reg_dout[2]
    thr3_exception_valid_kill_c2 <= thrx_exception_valid_kill_reg_dout[3]
    thr4_exception_valid_kill_c2 <= thrx_exception_valid_kill_reg_dout[4]
    thr5_exception_valid_kill_c2 <= thrx_exception_valid_kill_reg_dout[5]
    thr6_exception_valid_kill_c2 <= thrx_exception_valid_kill_reg_dout[6]
    thr7_exception_valid_kill_c2 <= thrx_exception_valid_kill_reg_dout[7]
    thr0_exception_valid_kill_c <= thrx_exception_valid_kill_reg_dout[8]
    thr1_exception_valid_kill_c <= thrx_exception_valid_kill_reg_dout[9]
    thr2_exception_valid_kill_c <= thrx_exception_valid_kill_reg_dout[10]
    thr3_exception_valid_kill_c <= thrx_exception_valid_kill_reg_dout[11]
    thr4_exception_valid_kill_c <= thrx_exception_valid_kill_reg_dout[12]
    thr5_exception_valid_kill_c <= thrx_exception_valid_kill_reg_dout[13]
    thr6_exception_valid_kill_c <= thrx_exception_valid_kill_reg_dout[14]
    thr7_exception_valid_kill_c <= thrx_exception_valid_kill_reg_dout[15]
    thrx_redirect_reg_din <= cat(
      ftu_thr7_redirect_int_bf, ftu_thr6_redirect_int_bf, ftu_thr5_redirect_int_bf,
      ftu_thr4_redirect_int_bf, ftu_thr3_redirect_int_bf, ftu_thr2_redirect_int_bf,
      ftu_thr1_redirect_int_bf, ftu_thr0_redirect_int_bf
    )
    ftu_thr0_redirect_part_bf <= thrx_redirect_reg_dout[0]
    ftu_thr1_redirect_part_bf <= thrx_redirect_reg_dout[1]
    ftu_thr2_redirect_part_bf <= thrx_redirect_reg_dout[2]
    ftu_thr3_redirect_part_bf <= thrx_redirect_reg_dout[3]
    ftu_thr4_redirect_part_bf <= thrx_redirect_reg_dout[4]
    ftu_thr5_redirect_part_bf <= thrx_redirect_reg_dout[5]
    ftu_thr6_redirect_part_bf <= thrx_redirect_reg_dout[6]
    ftu_thr7_redirect_part_bf <= thrx_redirect_reg_dout[7]
    thrx_ibu_redirect_reg_din <= cat(
      ftu_thr7_redirect_int_bf, ftu_thr6_redirect_int_bf, ftu_thr5_redirect_int_bf,
      ftu_thr4_redirect_int_bf, ftu_thr3_redirect_int_bf, ftu_thr2_redirect_int_bf,
      ftu_thr1_redirect_int_bf, ftu_thr0_redirect_int_bf
    )
    to_ibu_redirect_part_bf <= thrx_ibu_redirect_reg_dout
    other_flushes_del <= other_flushes_reg_dout
    agc_by_pass_sel_bf <= cmu_fill_byp_thread_reg_dout
    by_pass_thread_bf <= by_pass_thread_bf_reg_dout
    agc_by_pass_sel_f <= by_pass_sel_f_reg_dout
    by_pass_thread_c <= by_pass_sel_c_reg_dout
    by_pass_thread_f <= by_pass_thread_f_reg_dout
    tsm_thrx_kill_by_pass_reg_din <= cat(
      thr7_kill_by_pass_bbf, thr6_kill_by_pass_bbf, thr5_kill_by_pass_bbf, thr4_kill_by_pass_bbf,
      thr3_kill_by_pass_bbf, thr2_kill_by_pass_bbf, thr1_kill_by_pass_bbf, thr0_kill_by_pass_bbf
    )
    thr0_kill_by_pass_bf <= tsm_thrx_kill_by_pass_reg_dout[0]
    thr1_kill_by_pass_bf <= tsm_thrx_kill_by_pass_reg_dout[1]
    thr2_kill_by_pass_bf <= tsm_thrx_kill_by_pass_reg_dout[2]
    thr3_kill_by_pass_bf <= tsm_thrx_kill_by_pass_reg_dout[3]
    thr4_kill_by_pass_bf <= tsm_thrx_kill_by_pass_reg_dout[4]
    thr5_kill_by_pass_bf <= tsm_thrx_kill_by_pass_reg_dout[5]
    thr6_kill_by_pass_bf <= tsm_thrx_kill_by_pass_reg_dout[6]
    thr7_kill_by_pass_bf <= tsm_thrx_kill_by_pass_reg_dout[7]
    by_pass_valid_instr_f <= by_pass_instr_v_f_reg_dout
    by_pass_valid_instr_c <= by_pass_instr_v_c_reg_dout
    bus_first_reg_din <= cat(bus_3_is_first_in, bus_2_is_first_in, bus_1_is_first_in, bus_0_is_first_in)
    ftu_bus_0_is_first <= bus_first_reg_dout[0]
    ftu_bus_1_is_first <= bus_first_reg_dout[1]
    ftu_bus_2_is_first <= bus_first_reg_dout[2]
    ftu_bus_3_is_first <= bus_first_reg_dout[3]
    thrx_sf_kill_reg_din <= cat(
      thr7_sf_kill, thr6_sf_kill, thr5_sf_kill, thr4_sf_kill, thr3_sf_kill, thr2_sf_kill,
      thr1_sf_kill, thr0_sf_kill
    )
    thr0_sf_kill_d <= thrx_sf_kill_reg_dout[0]
    thr1_sf_kill_d <= thrx_sf_kill_reg_dout[1]
    thr2_sf_kill_d <= thrx_sf_kill_reg_dout[2]
    thr3_sf_kill_d <= thrx_sf_kill_reg_dout[3]
    thr4_sf_kill_d <= thrx_sf_kill_reg_dout[4]
    thr5_sf_kill_d <= thrx_sf_kill_reg_dout[5]
    thr6_sf_kill_d <= thrx_sf_kill_reg_dout[6]
    thr7_sf_kill_d <= thrx_sf_kill_reg_dout[7]
    mbist_data_in_reg_din <= cat(mbi_addr, mbi_cmpsel, mbi_run, mbi_icv_write_en, mbi_wdata)
    mbi_wdata_bf <= mbist_data_in_reg_dout[7..0]
    mbi_icv_write_en_bf <= mbist_data_in_reg_dout[8]
    mbi_run_bf <= mbist_data_in_reg_dout[9]
    mbi_bist_word_en_bf <= mbist_data_in_reg_dout[12..10]
    mbi_bist_way_bf <= mbist_data_in_reg_dout[15..13]
    agc_cmu_fill_wrway_bf <= cmu_fill_wrway_reg_dout
    agc_asi_mbist_way_f <= asi_mbist_way_f_reg_dout
    agc_vl_data_c <= vl_data_reg_dout
    itlb_valid_c <= itlb_valid_reg_dout
    itlb_valid_dupl_c <= itlb_valid_dupl_reg_dout
    wrway_bf <= wrway_bf_reg_dout
    inv_way_bf <= inv_way_bf_reg_dout
    inv_way1_bf <= inv_way1_bf_reg_dout
    l2_cache_miss_in_reg_din <= cat(l1_miss_in, l2_miss_in, l2_err_corr_in, l2_err_ucorr_in, l2_err_ndata_in)
    l2_err_ndata_1_ff <= l2_cache_miss_in_reg_dout[0]
    l2_err_ucorr_1_ff <= l2_cache_miss_in_reg_dout[1]
    l2_err_corr_1_ff <= l2_cache_miss_in_reg_dout[2]
    l2_cache_1_miss <= l2_cache_miss_in_reg_dout[3]
    l1_cache_1_miss <= l2_cache_miss_in_reg_dout[4]
    l2_cache_miss_1_reg_din <= cat(l1_cache_1_miss, l2_cache_1_miss, l2_err_corr_1_ff, l2_err_ucorr_1_ff, l2_err_ndata_1_ff)
    l2_err_ndata_2_ff <= l2_cache_miss_1_reg_dout[0]
    l2_err_ucorr_2_ff <= l2_cache_miss_1_reg_dout[1]
    l2_err_corr_2_ff <= l2_cache_miss_1_reg_dout[2]
    l2_cache_2_miss <= l2_cache_miss_1_reg_dout[3]
    l1_cache_2_miss <= l2_cache_miss_1_reg_dout[4]
    l2_cache_miss_2_reg_din <= cat(l1_cache_2_miss, l2_cache_2_miss, l2_err_corr_2_ff, l2_err_ucorr_2_ff, l2_err_ndata_2_ff)
    l2_err_ndata_3_ff <= l2_cache_miss_2_reg_dout[0]
    l2_err_ucorr_3_ff <= l2_cache_miss_2_reg_dout[1]
    l2_err_corr_3_ff <= l2_cache_miss_2_reg_dout[2]
    l2_cache_3_miss <= l2_cache_miss_2_reg_dout[3]
    l1_cache_3_miss <= l2_cache_miss_2_reg_dout[4]
    ic_instr_v_reg_din <= cat(bus_3_valid_f, bus_2_valid_f, bus_1_valid_f, bus_0_valid_f)
    bus_0_valid_c <= ic_instr_v_reg_dout[0]
    bus_1_valid_c <= ic_instr_v_reg_dout[1]
    bus_2_valid_c <= ic_instr_v_reg_dout[2]
    bus_3_valid_c <= ic_instr_v_reg_dout[3]
    hpstate_reg_din <= cat(tlu_ifu_hpstate_hpriv, tlu_ifu_pstate_priv)
    pstate_priv_ff <= hpstate_reg_dout[7..0]
    hpstate_hpriv_ff <= hpstate_reg_dout[15..8]
    tlb_parity_reg_din <= cat(itd_prty_256m, itd_prty_4m, itd_prty_64k, itd_prty_8k, itd_prty_ctxt0, itd_prty_ctxt1)
    prty_ctxt1_c <= tlb_parity_reg_dout[0]
    prty_ctxt0_c <= tlb_parity_reg_dout[1]
    prty_8k_c <= tlb_parity_reg_dout[2]
    prty_64k_c <= tlb_parity_reg_dout[3]
    prty_4m_c <= tlb_parity_reg_dout[4]
    prty_256m_c <= tlb_parity_reg_dout[5]
    cerer_en_reg_din <= cat(
      tlu_cerer_ittp, tlu_cerer_itdp, tlu_cerer_ittm, tlu_cerer_icl2c, tlu_cerer_icl2u,
      tlu_cerer_icl2nd, tlu_cerer_icvp, tlu_cerer_ictp, tlu_cerer_ictm
    )
    cerer_ictm_ff <= cerer_en_reg_dout[0]
    cerer_ictp_ff <= cerer_en_reg_dout[1]
    cerer_icvp_ff <= cerer_en_reg_dout[2]
    cerer_icl2nd_ff <= cerer_en_reg_dout[3]
    cerer_icl2u_ff <= cerer_en_reg_dout[4]
    cerer_icl2c_ff <= cerer_en_reg_dout[5]
    cerer_ittm_ff <= cerer_en_reg_dout[6]
    cerer_itdp_ff <= cerer_en_reg_dout[7]
    cerer_ittp_ff <= cerer_en_reg_dout[8]
    itc_real_f_reg_din <= cat(itc_real_bf, itc_bypass_bf)
    agc_itb_bypass_f <= itc_real_f_reg_dout[0]
    agc_itc_real_f <= itc_real_f_reg_dout[1]
    cntx_sel_reg_din <= cat(
      agc_thr0_cntx_0_sel_0_0, agc_thr0_cntx_1_sel_0_0, agc_thr1_cntx_0_sel_0_0,
      agc_thr1_cntx_1_sel_0_0, agc_thr2_cntx_0_sel_0_0, agc_thr2_cntx_1_sel_0_0,
      agc_thr3_cntx_0_sel_0_0, agc_thr3_cntx_1_sel_0_0, agc_thr4_cntx_0_sel_0_0,
      agc_thr4_cntx_1_sel_0_0, agc_thr5_cntx_0_sel_0_0, agc_thr5_cntx_1_sel_0_0,
      agc_thr6_cntx_0_sel_0_0, agc_thr6_cntx_1_sel_0_0, agc_thr7_cntx_0_sel_0_0,
      agc_thr7_cntx_1_sel_0_0
    )
    agc_thr7_cntx_1_sel_ff <= cntx_sel_reg_dout[0]
    agc_thr7_cntx_0_sel_ff <= cntx_sel_reg_dout[1]
    agc_thr6_cntx_1_sel_ff <= cntx_sel_reg_dout[2]
    agc_thr6_cntx_0_sel_ff <= cntx_sel_reg_dout[3]
    agc_thr5_cntx_1_sel_ff <= cntx_sel_reg_dout[4]
    agc_thr5_cntx_0_sel_ff <= cntx_sel_reg_dout[5]
    agc_thr4_cntx_1_sel_ff <= cntx_sel_reg_dout[6]
    agc_thr4_cntx_0_sel_ff <= cntx_sel_reg_dout[7]
    agc_thr3_cntx_1_sel_ff <= cntx_sel_reg_dout[8]
    agc_thr3_cntx_0_sel_ff <= cntx_sel_reg_dout[9]
    agc_thr2_cntx_1_sel_ff <= cntx_sel_reg_dout[10]
    agc_thr2_cntx_0_sel_ff <= cntx_sel_reg_dout[11]
    agc_thr1_cntx_1_sel_ff <= cntx_sel_reg_dout[12]
    agc_thr1_cntx_0_sel_ff <= cntx_sel_reg_dout[13]
    agc_thr0_cntx_1_sel_ff <= cntx_sel_reg_dout[14]
    agc_thr0_cntx_0_sel_ff <= cntx_sel_reg_dout[15]
    agc_thr0_lsu_no_ic_miss <= lsu_no_icm_reg_dout[0]
    agc_thr1_lsu_no_ic_miss <= lsu_no_icm_reg_dout[1]
    agc_thr2_lsu_no_ic_miss <= lsu_no_icm_reg_dout[2]
    agc_thr3_lsu_no_ic_miss <= lsu_no_icm_reg_dout[3]
    agc_thr4_lsu_no_ic_miss <= lsu_no_icm_reg_dout[4]
    agc_thr5_lsu_no_ic_miss <= lsu_no_icm_reg_dout[5]
    agc_thr6_lsu_no_ic_miss <= lsu_no_icm_reg_dout[6]
    agc_thr7_lsu_no_ic_miss <= lsu_no_icm_reg_dout[7]
    agc_icache_enable <= ic_enable_reg_dout
    dff_8b_prty_7_din <= cat(err_w7_8b_parity_f, err_w6_8b_parity_f)
    w6_8b_parity_c <= dff_8b_prty_7_dout[3..0]
    w7_8b_parity_c <= dff_8b_prty_7_dout[7..4]
    dff_8b_prty_5_din <= cat(err_w5_8b_parity_f, err_w4_8b_parity_f)
    w4_8b_parity_c <= dff_8b_prty_5_dout[3..0]
    w5_8b_parity_c <= dff_8b_prty_5_dout[7..4]
    dff_8b_prty_3_din <= cat(err_w3_8b_parity_f, err_w2_8b_parity_f)
    w2_8b_parity_c <= dff_8b_prty_3_dout[3..0]
    w3_8b_parity_c <= dff_8b_prty_3_dout[7..4]
    dff_8b_prty_1_din <= cat(err_w1_8b_parity_f, err_w0_8b_parity_f)
    w0_8b_parity_c <= dff_8b_prty_1_dout[3..0]
    w1_8b_parity_c <= dff_8b_prty_1_dout[7..4]
    asi_sel_word_reg_din <= cat(asi_mbist_addr_bf[1..0], asi_mbist_addr_f)
    asi_mbist_addr_c <= asi_sel_word_reg_dout[1..0]
    asi_mbist_addr_f <= asi_sel_word_reg_dout[3..2]
    fetch_way_p <= fetch_way_p_reg_dout
    valid_err_way_p <= valid_err_way_p_reg_dout
    perr_way_p <= tag_pe_way_dout
    tag_perror_en_reg_din <= cat(tag_perror_en_c, ic_valid_err_c_en, tag_multiple_hit_en)
    tag_multiple_hit_en_p <= tag_perror_en_reg_dout[0]
    ic_valid_err_p_en <= tag_perror_en_reg_dout[1]
    tag_perror_en_p <= tag_perror_en_reg_dout[2]
    ftu_thr0_excp_way <= way_thr0_keep_reg_dout
    ftu_thr1_excp_way <= way_thr1_keep_reg_dout
    ftu_thr2_excp_way <= way_thr2_keep_reg_dout
    ftu_thr3_excp_way <= way_thr3_keep_reg_dout
    ftu_thr4_excp_way <= way_thr4_keep_reg_dout
    ftu_thr5_excp_way <= way_thr5_keep_reg_dout
    ftu_thr6_excp_way <= way_thr6_keep_reg_dout
    ftu_thr7_excp_way <= way_thr7_keep_reg_dout
    excp_way_d_reg_din <= cat(error_way_muxed_p, excp_way_valid_in)
    ftu_excp_way_valid_d <= excp_way_d_reg_dout[0]
    ftu_excp_way_d <= excp_way_d_reg_dout[3..1]
    ftu_excp_tid_d <= excp_tid_d_reg_dout
    enabled_threads_dup <= enabled_thr_reg_dup_dout
    invalidation_req_ff <= invalidation_req_reg_dout
    agc_invalidation_req_ff <= invalidation_req_dup_reg_dout
    thrx_inv_kill_reg_din <= cat(
      thr7_kill_after_invalidation, thr6_kill_after_invalidation, thr5_kill_after_invalidation,
      thr4_kill_after_invalidation, thr3_kill_after_invalidation, thr2_kill_after_invalidation,
      thr1_kill_after_invalidation, thr0_kill_after_invalidation
    )
    thr0_kill_after_invalidation_d <= thrx_inv_kill_reg_dout[0]
    thr1_kill_after_invalidation_d <= thrx_inv_kill_reg_dout[1]
    thr2_kill_after_invalidation_d <= thrx_inv_kill_reg_dout[2]
    thr3_kill_after_invalidation_d <= thrx_inv_kill_reg_dout[3]
    thr4_kill_after_invalidation_d <= thrx_inv_kill_reg_dout[4]
    thr5_kill_after_invalidation_d <= thrx_inv_kill_reg_dout[5]
    thr6_kill_after_invalidation_d <= thrx_inv_kill_reg_dout[6]
    thr7_kill_after_invalidation_d <= thrx_inv_kill_reg_dout[7]
    mbist_output_din <= cat(
      itb_cam_hit_c, tlb_context0_hit, itb_itb_mhit_c, itb_cam_hit_c_1, tlb_context0_hit_1,
      itb_itb_mhit_c_1
    )
    ftu_mbi_tlb_cam_mhit <= mbist_output_dout[0]
    ftu_mbi_tlb_ctxt0_hit <= mbist_output_dout[1]
    ftu_mbi_tlb_cam_hit <= mbist_output_dout[2]
    itb_itb_mhit_c_1 <= mbist_output_dout[3]
    tlb_context0_hit_1 <= mbist_output_dout[4]
    itb_cam_hit_c_1 <= mbist_output_dout[5]
    agc_thr0_pcf_sel_bf_0_0 <= ((thr0_replay_pc | thr0_trap_pcaddr_is_valid_bf) | thr0_lsu_sync_bf)
    agc_thr0_pcf_sel_bf_1_1 <= ((~thr0_first_level_sel_bf) & last_fetch_was_thr0_bf)
    agc_thr0_pcf_sel_bf_2_2 <= (((~thr0_first_level_sel_bf) & (~last_fetch_was_thr0_bf)) & (agc_by_pass_valid_bf & agc_by_pass_sel_bf[0]))
    agc_thr0_pcf_sel_bf_3_3 <= (((~thr0_first_level_sel_bf) & (~last_fetch_was_thr0_bf)) & (~(agc_by_pass_valid_bf & agc_by_pass_sel_bf[0])))
    agc_thr0_pcf_sel_bf <= cat(
      agc_thr0_pcf_sel_bf_3_3, agc_thr0_pcf_sel_bf_2_2, agc_thr0_pcf_sel_bf_1_1,
      agc_thr0_pcf_sel_bf_0_0
    )
    agc_thr0_pcf_sel_last_bf_0_0 <= (((thr0_br_misp_f & (~(thr0_matches_curr_f & ftp_fetch_v_f))) & (~thr0_lsu_sync_bf)) & (~thr0_trap_pcaddr_is_valid_bf))
    agc_thr0_pcf_sel_last_bf_1_1 <= (~agc_thr0_pcf_sel_last_bf_0_0)
    agc_thr0_pcf_sel_last_bf <= cat(agc_thr0_pcf_sel_last_bf_1_1, agc_thr0_pcf_sel_last_bf_0_0)
    agc_thr1_pcf_sel_bf_0_0 <= ((thr1_replay_pc | thr1_trap_pcaddr_is_valid_bf) | thr1_lsu_sync_bf)
    agc_thr1_pcf_sel_bf_1_1 <= ((~thr1_first_level_sel_bf) & last_fetch_was_thr1_bf)
    agc_thr1_pcf_sel_bf_2_2 <= (((~thr1_first_level_sel_bf) & (~last_fetch_was_thr1_bf)) & (agc_by_pass_valid_bf & agc_by_pass_sel_bf[1]))
    agc_thr1_pcf_sel_bf_3_3 <= (((~thr1_first_level_sel_bf) & (~last_fetch_was_thr1_bf)) & (~(agc_by_pass_valid_bf & agc_by_pass_sel_bf[1])))
    agc_thr1_pcf_sel_bf <= cat(
      agc_thr1_pcf_sel_bf_3_3, agc_thr1_pcf_sel_bf_2_2, agc_thr1_pcf_sel_bf_1_1,
      agc_thr1_pcf_sel_bf_0_0
    )
    agc_thr1_pcf_sel_last_bf_0_0 <= (((thr1_br_misp_f & (~(thr1_matches_curr_f & ftp_fetch_v_f))) & (~thr1_lsu_sync_bf)) & (~thr1_trap_pcaddr_is_valid_bf))
    agc_thr1_pcf_sel_last_bf_1_1 <= (~agc_thr1_pcf_sel_last_bf_0_0)
    agc_thr1_pcf_sel_last_bf <= cat(agc_thr1_pcf_sel_last_bf_1_1, agc_thr1_pcf_sel_last_bf_0_0)
    agc_thr2_pcf_sel_bf_0_0 <= ((thr2_replay_pc | thr2_trap_pcaddr_is_valid_bf) | thr2_lsu_sync_bf)
    agc_thr2_pcf_sel_bf_1_1 <= ((~thr2_first_level_sel_bf) & last_fetch_was_thr2_bf)
    agc_thr2_pcf_sel_bf_2_2 <= (((~thr2_first_level_sel_bf) & (~last_fetch_was_thr2_bf)) & (agc_by_pass_valid_bf & agc_by_pass_sel_bf[2]))
    agc_thr2_pcf_sel_bf_3_3 <= (((~thr2_first_level_sel_bf) & (~last_fetch_was_thr2_bf)) & (~(agc_by_pass_valid_bf & agc_by_pass_sel_bf[2])))
    agc_thr2_pcf_sel_bf <= cat(
      agc_thr2_pcf_sel_bf_3_3, agc_thr2_pcf_sel_bf_2_2, agc_thr2_pcf_sel_bf_1_1,
      agc_thr2_pcf_sel_bf_0_0
    )
    agc_thr2_pcf_sel_last_bf_0_0 <= (((thr2_br_misp_f & (~(thr2_matches_curr_f & ftp_fetch_v_f))) & (~thr2_lsu_sync_bf)) & (~thr2_trap_pcaddr_is_valid_bf))
    agc_thr2_pcf_sel_last_bf_1_1 <= (~agc_thr2_pcf_sel_last_bf_0_0)
    agc_thr2_pcf_sel_last_bf <= cat(agc_thr2_pcf_sel_last_bf_1_1, agc_thr2_pcf_sel_last_bf_0_0)
    agc_thr3_pcf_sel_bf_0_0 <= ((thr3_replay_pc | thr3_trap_pcaddr_is_valid_bf) | thr3_lsu_sync_bf)
    agc_thr3_pcf_sel_bf_1_1 <= ((~thr3_first_level_sel_bf) & last_fetch_was_thr3_bf)
    agc_thr3_pcf_sel_bf_2_2 <= (((~thr3_first_level_sel_bf) & (~last_fetch_was_thr3_bf)) & (agc_by_pass_valid_bf & agc_by_pass_sel_bf[3]))
    agc_thr3_pcf_sel_bf_3_3 <= (((~thr3_first_level_sel_bf) & (~last_fetch_was_thr3_bf)) & (~(agc_by_pass_valid_bf & agc_by_pass_sel_bf[3])))
    agc_thr3_pcf_sel_bf <= cat(
      agc_thr3_pcf_sel_bf_3_3, agc_thr3_pcf_sel_bf_2_2, agc_thr3_pcf_sel_bf_1_1,
      agc_thr3_pcf_sel_bf_0_0
    )
    agc_thr3_pcf_sel_last_bf_0_0 <= (((thr3_br_misp_f & (~(thr3_matches_curr_f & ftp_fetch_v_f))) & (~thr3_lsu_sync_bf)) & (~thr3_trap_pcaddr_is_valid_bf))
    agc_thr3_pcf_sel_last_bf_1_1 <= (~agc_thr3_pcf_sel_last_bf_0_0)
    agc_thr3_pcf_sel_last_bf <= cat(agc_thr3_pcf_sel_last_bf_1_1, agc_thr3_pcf_sel_last_bf_0_0)
    agc_thr4_pcf_sel_bf_0_0 <= ((thr4_replay_pc | thr4_trap_pcaddr_is_valid_bf) | thr4_lsu_sync_bf)
    agc_thr4_pcf_sel_bf_1_1 <= ((~thr4_first_level_sel_bf) & last_fetch_was_thr4_bf)
    agc_thr4_pcf_sel_bf_2_2 <= (((~thr4_first_level_sel_bf) & (~last_fetch_was_thr4_bf)) & (agc_by_pass_valid_bf & agc_by_pass_sel_bf[4]))
    agc_thr4_pcf_sel_bf_3_3 <= (((~thr4_first_level_sel_bf) & (~last_fetch_was_thr4_bf)) & (~(agc_by_pass_valid_bf & agc_by_pass_sel_bf[4])))
    agc_thr4_pcf_sel_bf <= cat(
      agc_thr4_pcf_sel_bf_3_3, agc_thr4_pcf_sel_bf_2_2, agc_thr4_pcf_sel_bf_1_1,
      agc_thr4_pcf_sel_bf_0_0
    )
    agc_thr4_pcf_sel_last_bf_0_0 <= (((thr4_br_misp_f & (~(thr4_matches_curr_f & ftp_fetch_v_f))) & (~thr4_lsu_sync_bf)) & (~thr4_trap_pcaddr_is_valid_bf))
    agc_thr4_pcf_sel_last_bf_1_1 <= (~agc_thr4_pcf_sel_last_bf_0_0)
    agc_thr4_pcf_sel_last_bf <= cat(agc_thr4_pcf_sel_last_bf_1_1, agc_thr4_pcf_sel_last_bf_0_0)
    agc_thr5_pcf_sel_bf_0_0 <= ((thr5_replay_pc | thr5_trap_pcaddr_is_valid_bf) | thr5_lsu_sync_bf)
    agc_thr5_pcf_sel_bf_1_1 <= ((~thr5_first_level_sel_bf) & last_fetch_was_thr5_bf)
    agc_thr5_pcf_sel_bf_2_2 <= (((~thr5_first_level_sel_bf) & (~last_fetch_was_thr5_bf)) & (agc_by_pass_valid_bf & agc_by_pass_sel_bf[5]))
    agc_thr5_pcf_sel_bf_3_3 <= (((~thr5_first_level_sel_bf) & (~last_fetch_was_thr5_bf)) & (~(agc_by_pass_valid_bf & agc_by_pass_sel_bf[5])))
    agc_thr5_pcf_sel_bf <= cat(
      agc_thr5_pcf_sel_bf_3_3, agc_thr5_pcf_sel_bf_2_2, agc_thr5_pcf_sel_bf_1_1,
      agc_thr5_pcf_sel_bf_0_0
    )
    agc_thr5_pcf_sel_last_bf_0_0 <= (((thr5_br_misp_f & (~(thr5_matches_curr_f & ftp_fetch_v_f))) & (~thr5_lsu_sync_bf)) & (~thr5_trap_pcaddr_is_valid_bf))
    agc_thr5_pcf_sel_last_bf_1_1 <= (~agc_thr5_pcf_sel_last_bf_0_0)
    agc_thr5_pcf_sel_last_bf <= cat(agc_thr5_pcf_sel_last_bf_1_1, agc_thr5_pcf_sel_last_bf_0_0)
    agc_thr6_pcf_sel_bf_0_0 <= ((thr6_replay_pc | thr6_trap_pcaddr_is_valid_bf) | thr6_lsu_sync_bf)
    agc_thr6_pcf_sel_bf_1_1 <= ((~thr6_first_level_sel_bf) & last_fetch_was_thr6_bf)
    agc_thr6_pcf_sel_bf_2_2 <= (((~thr6_first_level_sel_bf) & (~last_fetch_was_thr6_bf)) & (agc_by_pass_valid_bf & agc_by_pass_sel_bf[6]))
    agc_thr6_pcf_sel_bf_3_3 <= (((~thr6_first_level_sel_bf) & (~last_fetch_was_thr6_bf)) & (~(agc_by_pass_valid_bf & agc_by_pass_sel_bf[6])))
    agc_thr6_pcf_sel_bf <= cat(
      agc_thr6_pcf_sel_bf_3_3, agc_thr6_pcf_sel_bf_2_2, agc_thr6_pcf_sel_bf_1_1,
      agc_thr6_pcf_sel_bf_0_0
    )
    agc_thr6_pcf_sel_last_bf_0_0 <= (((thr6_br_misp_f & (~(thr6_matches_curr_f & ftp_fetch_v_f))) & (~thr6_lsu_sync_bf)) & (~thr6_trap_pcaddr_is_valid_bf))
    agc_thr6_pcf_sel_last_bf_1_1 <= (~agc_thr6_pcf_sel_last_bf_0_0)
    agc_thr6_pcf_sel_last_bf <= cat(agc_thr6_pcf_sel_last_bf_1_1, agc_thr6_pcf_sel_last_bf_0_0)
    agc_thr7_pcf_sel_bf_0_0 <= ((thr7_replay_pc | thr7_trap_pcaddr_is_valid_bf) | thr7_lsu_sync_bf)
    agc_thr7_pcf_sel_bf_1_1 <= ((~thr7_first_level_sel_bf) & last_fetch_was_thr7_bf)
    agc_thr7_pcf_sel_bf_2_2 <= (((~thr7_first_level_sel_bf) & (~last_fetch_was_thr7_bf)) & (agc_by_pass_valid_bf & agc_by_pass_sel_bf[7]))
    agc_thr7_pcf_sel_bf_3_3 <= (((~thr7_first_level_sel_bf) & (~last_fetch_was_thr7_bf)) & (~(agc_by_pass_valid_bf & agc_by_pass_sel_bf[7])))
    agc_thr7_pcf_sel_bf <= cat(
      agc_thr7_pcf_sel_bf_3_3, agc_thr7_pcf_sel_bf_2_2, agc_thr7_pcf_sel_bf_1_1,
      agc_thr7_pcf_sel_bf_0_0
    )
    agc_thr7_pcf_sel_last_bf_0_0 <= (((thr7_br_misp_f & (~(thr7_matches_curr_f & ftp_fetch_v_f))) & (~thr7_lsu_sync_bf)) & (~thr7_trap_pcaddr_is_valid_bf))
    agc_thr7_pcf_sel_last_bf_1_1 <= (~agc_thr7_pcf_sel_last_bf_0_0)
    agc_thr7_pcf_sel_last_bf <= cat(agc_thr7_pcf_sel_last_bf_1_1, agc_thr7_pcf_sel_last_bf_0_0)
    trap_thread_g0_0_0 <= ((~tlu_trap_0_tid[1]) & (~tlu_trap_0_tid[0]))
    trap_thread_g0_1_1 <= ((~tlu_trap_0_tid[1]) & tlu_trap_0_tid[0])
    trap_thread_g0_2_2 <= (tlu_trap_0_tid[1] & (~tlu_trap_0_tid[0]))
    trap_thread_g0_3_3 <= (tlu_trap_0_tid[1] & tlu_trap_0_tid[0])
    trap_thread_g0 <= cat(trap_thread_g0_3_3, trap_thread_g0_2_2, trap_thread_g0_1_1, trap_thread_g0_0_0)
    trap_thread_g1_0_0 <= ((~tlu_trap_1_tid[1]) & (~tlu_trap_1_tid[0]))
    trap_thread_g1_1_1 <= ((~tlu_trap_1_tid[1]) & tlu_trap_1_tid[0])
    trap_thread_g1_2_2 <= (tlu_trap_1_tid[1] & (~tlu_trap_1_tid[0]))
    trap_thread_g1_3_3 <= (tlu_trap_1_tid[1] & tlu_trap_1_tid[0])
    trap_thread_g1 <= cat(trap_thread_g1_3_3, trap_thread_g1_2_2, trap_thread_g1_1_1, trap_thread_g1_0_0)
    load_flush_w_0_0 <= (dec_load_flush_w[0] & tid_dec_w[0])
    load_flush_w_1_1 <= (dec_load_flush_w[0] & tid_dec_w[1])
    load_flush_w_2_2 <= (dec_load_flush_w[0] & tid_dec_w[2])
    load_flush_w_3_3 <= (dec_load_flush_w[0] & tid_dec_w[3])
    load_flush_w_4_4 <= (dec_load_flush_w[1] & tid_dec_w[4])
    load_flush_w_5_5 <= (dec_load_flush_w[1] & tid_dec_w[5])
    load_flush_w_6_6 <= (dec_load_flush_w[1] & tid_dec_w[6])
    load_flush_w_7_7 <= (dec_load_flush_w[1] & tid_dec_w[7])
    load_flush_w <= cat(
      load_flush_w_7_7, load_flush_w_6_6, load_flush_w_5_5, load_flush_w_4_4, load_flush_w_3_3,
      load_flush_w_2_2, load_flush_w_1_1, load_flush_w_0_0
    )
    next_tid_dec_b_0_0 <= ((~tid0_dup_b[1]) & (~tid0_dup_b[0]))
    next_tid_dec_b_1_1 <= ((~tid0_dup_b[1]) & tid0_dup_b[0])
    next_tid_dec_b_2_2 <= (tid0_dup_b[1] & (~tid0_dup_b[0]))
    next_tid_dec_b_3_3 <= (tid0_dup_b[1] & tid0_dup_b[0])
    next_tid_dec_b_4_4 <= ((~tid1_dup_b[1]) & (~tid1_dup_b[0]))
    next_tid_dec_b_5_5 <= ((~tid1_dup_b[1]) & tid1_dup_b[0])
    next_tid_dec_b_6_6 <= (tid1_dup_b[1] & (~tid1_dup_b[0]))
    next_tid_dec_b_7_7 <= (tid1_dup_b[1] & tid1_dup_b[0])
    next_tid_dec_b <= cat(
      next_tid_dec_b_7_7, next_tid_dec_b_6_6, next_tid_dec_b_5_5, next_tid_dec_b_4_4,
      next_tid_dec_b_3_3, next_tid_dec_b_2_2, next_tid_dec_b_1_1, next_tid_dec_b_0_0
    )
    thr0_by_pass_inc_pc_bf_0_0 <= ((((~thr0_unc_valid_f) & (~agd_thr0_pc_4_2_f[2])) & agd_thr0_pc_4_2_f[0]) | (thr0_unc_valid_f & (~agd_thr0_pc_4_2_f[0])))
    _thr0_by_pass_inc_pc_bf_1_1_148 = (((thr0_unc_valid_f & (~agd_thr0_pc_4_2_f[1])) & agd_thr0_pc_4_2_f[0]) | (((~thr0_unc_valid_f) & (~agd_thr0_pc_4_2_f[2])) & agd_thr0_pc_4_2_f[1]))
    thr0_by_pass_inc_pc_bf_1_1 <= (_thr0_by_pass_inc_pc_bf_1_1_148 | ((thr0_unc_valid_f & agd_thr0_pc_4_2_f[1]) & (~agd_thr0_pc_4_2_f[0])))
    _thr0_by_pass_inc_pc_bf_2_2_149 = (((thr0_unc_valid_f & agd_thr0_pc_4_2_f[2]) & (~agd_thr0_pc_4_2_f[0])) | ((thr0_unc_valid_f & agd_thr0_pc_4_2_f[2]) & (~agd_thr0_pc_4_2_f[1])))
    thr0_by_pass_inc_pc_bf_2_2 <= ((_thr0_by_pass_inc_pc_bf_2_2_149 | ((~thr0_unc_valid_f) & (~agd_thr0_pc_4_2_f[2]))) | (((~agd_thr0_pc_4_2_f[2]) & agd_thr0_pc_4_2_f[1]) & agd_thr0_pc_4_2_f[0]))
    thr0_by_pass_inc_pc_bf <= cat(thr0_by_pass_inc_pc_bf_2_2, thr0_by_pass_inc_pc_bf_1_1, thr0_by_pass_inc_pc_bf_0_0)
    thr1_by_pass_inc_pc_bf_0_0 <= ((((~thr1_unc_valid_f) & (~agd_thr1_pc_4_2_f[2])) & agd_thr1_pc_4_2_f[0]) | (thr1_unc_valid_f & (~agd_thr1_pc_4_2_f[0])))
    _thr1_by_pass_inc_pc_bf_1_1_150 = (((thr1_unc_valid_f & (~agd_thr1_pc_4_2_f[1])) & agd_thr1_pc_4_2_f[0]) | (((~thr1_unc_valid_f) & (~agd_thr1_pc_4_2_f[2])) & agd_thr1_pc_4_2_f[1]))
    thr1_by_pass_inc_pc_bf_1_1 <= (_thr1_by_pass_inc_pc_bf_1_1_150 | ((thr1_unc_valid_f & agd_thr1_pc_4_2_f[1]) & (~agd_thr1_pc_4_2_f[0])))
    _thr1_by_pass_inc_pc_bf_2_2_151 = (((thr1_unc_valid_f & agd_thr1_pc_4_2_f[2]) & (~agd_thr1_pc_4_2_f[0])) | ((thr1_unc_valid_f & agd_thr1_pc_4_2_f[2]) & (~agd_thr1_pc_4_2_f[1])))
    thr1_by_pass_inc_pc_bf_2_2 <= ((_thr1_by_pass_inc_pc_bf_2_2_151 | ((~thr1_unc_valid_f) & (~agd_thr1_pc_4_2_f[2]))) | (((~agd_thr1_pc_4_2_f[2]) & agd_thr1_pc_4_2_f[1]) & agd_thr1_pc_4_2_f[0]))
    thr1_by_pass_inc_pc_bf <= cat(thr1_by_pass_inc_pc_bf_2_2, thr1_by_pass_inc_pc_bf_1_1, thr1_by_pass_inc_pc_bf_0_0)
    thr2_by_pass_inc_pc_bf_0_0 <= ((((~thr2_unc_valid_f) & (~agd_thr2_pc_4_2_f[2])) & agd_thr2_pc_4_2_f[0]) | (thr2_unc_valid_f & (~agd_thr2_pc_4_2_f[0])))
    _thr2_by_pass_inc_pc_bf_1_1_152 = (((thr2_unc_valid_f & (~agd_thr2_pc_4_2_f[1])) & agd_thr2_pc_4_2_f[0]) | (((~thr2_unc_valid_f) & (~agd_thr2_pc_4_2_f[2])) & agd_thr2_pc_4_2_f[1]))
    thr2_by_pass_inc_pc_bf_1_1 <= (_thr2_by_pass_inc_pc_bf_1_1_152 | ((thr2_unc_valid_f & agd_thr2_pc_4_2_f[1]) & (~agd_thr2_pc_4_2_f[0])))
    _thr2_by_pass_inc_pc_bf_2_2_153 = (((thr2_unc_valid_f & agd_thr2_pc_4_2_f[2]) & (~agd_thr2_pc_4_2_f[0])) | ((thr2_unc_valid_f & agd_thr2_pc_4_2_f[2]) & (~agd_thr2_pc_4_2_f[1])))
    thr2_by_pass_inc_pc_bf_2_2 <= ((_thr2_by_pass_inc_pc_bf_2_2_153 | ((~thr2_unc_valid_f) & (~agd_thr2_pc_4_2_f[2]))) | (((~agd_thr2_pc_4_2_f[2]) & agd_thr2_pc_4_2_f[1]) & agd_thr2_pc_4_2_f[0]))
    thr2_by_pass_inc_pc_bf <= cat(thr2_by_pass_inc_pc_bf_2_2, thr2_by_pass_inc_pc_bf_1_1, thr2_by_pass_inc_pc_bf_0_0)
    thr3_by_pass_inc_pc_bf_0_0 <= ((((~thr3_unc_valid_f) & (~agd_thr3_pc_4_2_f[2])) & agd_thr3_pc_4_2_f[0]) | (thr3_unc_valid_f & (~agd_thr3_pc_4_2_f[0])))
    _thr3_by_pass_inc_pc_bf_1_1_154 = (((thr3_unc_valid_f & (~agd_thr3_pc_4_2_f[1])) & agd_thr3_pc_4_2_f[0]) | (((~thr3_unc_valid_f) & (~agd_thr3_pc_4_2_f[2])) & agd_thr3_pc_4_2_f[1]))
    thr3_by_pass_inc_pc_bf_1_1 <= (_thr3_by_pass_inc_pc_bf_1_1_154 | ((thr3_unc_valid_f & agd_thr3_pc_4_2_f[1]) & (~agd_thr3_pc_4_2_f[0])))
    _thr3_by_pass_inc_pc_bf_2_2_155 = (((thr3_unc_valid_f & agd_thr3_pc_4_2_f[2]) & (~agd_thr3_pc_4_2_f[0])) | ((thr3_unc_valid_f & agd_thr3_pc_4_2_f[2]) & (~agd_thr3_pc_4_2_f[1])))
    thr3_by_pass_inc_pc_bf_2_2 <= ((_thr3_by_pass_inc_pc_bf_2_2_155 | ((~thr3_unc_valid_f) & (~agd_thr3_pc_4_2_f[2]))) | (((~agd_thr3_pc_4_2_f[2]) & agd_thr3_pc_4_2_f[1]) & agd_thr3_pc_4_2_f[0]))
    thr3_by_pass_inc_pc_bf <= cat(thr3_by_pass_inc_pc_bf_2_2, thr3_by_pass_inc_pc_bf_1_1, thr3_by_pass_inc_pc_bf_0_0)
    thr4_by_pass_inc_pc_bf_0_0 <= ((((~thr4_unc_valid_f) & (~agd_thr4_pc_4_2_f[2])) & agd_thr4_pc_4_2_f[0]) | (thr4_unc_valid_f & (~agd_thr4_pc_4_2_f[0])))
    _thr4_by_pass_inc_pc_bf_1_1_156 = (((thr4_unc_valid_f & (~agd_thr4_pc_4_2_f[1])) & agd_thr4_pc_4_2_f[0]) | (((~thr4_unc_valid_f) & (~agd_thr4_pc_4_2_f[2])) & agd_thr4_pc_4_2_f[1]))
    thr4_by_pass_inc_pc_bf_1_1 <= (_thr4_by_pass_inc_pc_bf_1_1_156 | ((thr4_unc_valid_f & agd_thr4_pc_4_2_f[1]) & (~agd_thr4_pc_4_2_f[0])))
    _thr4_by_pass_inc_pc_bf_2_2_157 = (((thr4_unc_valid_f & agd_thr4_pc_4_2_f[2]) & (~agd_thr4_pc_4_2_f[0])) | ((thr4_unc_valid_f & agd_thr4_pc_4_2_f[2]) & (~agd_thr4_pc_4_2_f[1])))
    thr4_by_pass_inc_pc_bf_2_2 <= ((_thr4_by_pass_inc_pc_bf_2_2_157 | ((~thr4_unc_valid_f) & (~agd_thr4_pc_4_2_f[2]))) | (((~agd_thr4_pc_4_2_f[2]) & agd_thr4_pc_4_2_f[1]) & agd_thr4_pc_4_2_f[0]))
    thr4_by_pass_inc_pc_bf <= cat(thr4_by_pass_inc_pc_bf_2_2, thr4_by_pass_inc_pc_bf_1_1, thr4_by_pass_inc_pc_bf_0_0)
    thr5_by_pass_inc_pc_bf_0_0 <= ((((~thr5_unc_valid_f) & (~agd_thr5_pc_4_2_f[2])) & agd_thr5_pc_4_2_f[0]) | (thr5_unc_valid_f & (~agd_thr5_pc_4_2_f[0])))
    _thr5_by_pass_inc_pc_bf_1_1_158 = (((thr5_unc_valid_f & (~agd_thr5_pc_4_2_f[1])) & agd_thr5_pc_4_2_f[0]) | (((~thr5_unc_valid_f) & (~agd_thr5_pc_4_2_f[2])) & agd_thr5_pc_4_2_f[1]))
    thr5_by_pass_inc_pc_bf_1_1 <= (_thr5_by_pass_inc_pc_bf_1_1_158 | ((thr5_unc_valid_f & agd_thr5_pc_4_2_f[1]) & (~agd_thr5_pc_4_2_f[0])))
    _thr5_by_pass_inc_pc_bf_2_2_159 = (((thr5_unc_valid_f & agd_thr5_pc_4_2_f[2]) & (~agd_thr5_pc_4_2_f[0])) | ((thr5_unc_valid_f & agd_thr5_pc_4_2_f[2]) & (~agd_thr5_pc_4_2_f[1])))
    thr5_by_pass_inc_pc_bf_2_2 <= ((_thr5_by_pass_inc_pc_bf_2_2_159 | ((~thr5_unc_valid_f) & (~agd_thr5_pc_4_2_f[2]))) | (((~agd_thr5_pc_4_2_f[2]) & agd_thr5_pc_4_2_f[1]) & agd_thr5_pc_4_2_f[0]))
    thr5_by_pass_inc_pc_bf <= cat(thr5_by_pass_inc_pc_bf_2_2, thr5_by_pass_inc_pc_bf_1_1, thr5_by_pass_inc_pc_bf_0_0)
    thr6_by_pass_inc_pc_bf_0_0 <= ((((~thr6_unc_valid_f) & (~agd_thr6_pc_4_2_f[2])) & agd_thr6_pc_4_2_f[0]) | (thr6_unc_valid_f & (~agd_thr6_pc_4_2_f[0])))
    _thr6_by_pass_inc_pc_bf_1_1_160 = (((thr6_unc_valid_f & (~agd_thr6_pc_4_2_f[1])) & agd_thr6_pc_4_2_f[0]) | (((~thr6_unc_valid_f) & (~agd_thr6_pc_4_2_f[2])) & agd_thr6_pc_4_2_f[1]))
    thr6_by_pass_inc_pc_bf_1_1 <= (_thr6_by_pass_inc_pc_bf_1_1_160 | ((thr6_unc_valid_f & agd_thr6_pc_4_2_f[1]) & (~agd_thr6_pc_4_2_f[0])))
    _thr6_by_pass_inc_pc_bf_2_2_161 = (((thr6_unc_valid_f & agd_thr6_pc_4_2_f[2]) & (~agd_thr6_pc_4_2_f[0])) | ((thr6_unc_valid_f & agd_thr6_pc_4_2_f[2]) & (~agd_thr6_pc_4_2_f[1])))
    thr6_by_pass_inc_pc_bf_2_2 <= ((_thr6_by_pass_inc_pc_bf_2_2_161 | ((~thr6_unc_valid_f) & (~agd_thr6_pc_4_2_f[2]))) | (((~agd_thr6_pc_4_2_f[2]) & agd_thr6_pc_4_2_f[1]) & agd_thr6_pc_4_2_f[0]))
    thr6_by_pass_inc_pc_bf <= cat(thr6_by_pass_inc_pc_bf_2_2, thr6_by_pass_inc_pc_bf_1_1, thr6_by_pass_inc_pc_bf_0_0)
    thr7_by_pass_inc_pc_bf_0_0 <= ((((~thr7_unc_valid_f) & (~agd_thr7_pc_4_2_f[2])) & agd_thr7_pc_4_2_f[0]) | (thr7_unc_valid_f & (~agd_thr7_pc_4_2_f[0])))
    _thr7_by_pass_inc_pc_bf_1_1_162 = (((thr7_unc_valid_f & (~agd_thr7_pc_4_2_f[1])) & agd_thr7_pc_4_2_f[0]) | (((~thr7_unc_valid_f) & (~agd_thr7_pc_4_2_f[2])) & agd_thr7_pc_4_2_f[1]))
    thr7_by_pass_inc_pc_bf_1_1 <= (_thr7_by_pass_inc_pc_bf_1_1_162 | ((thr7_unc_valid_f & agd_thr7_pc_4_2_f[1]) & (~agd_thr7_pc_4_2_f[0])))
    _thr7_by_pass_inc_pc_bf_2_2_163 = (((thr7_unc_valid_f & agd_thr7_pc_4_2_f[2]) & (~agd_thr7_pc_4_2_f[0])) | ((thr7_unc_valid_f & agd_thr7_pc_4_2_f[2]) & (~agd_thr7_pc_4_2_f[1])))
    thr7_by_pass_inc_pc_bf_2_2 <= ((_thr7_by_pass_inc_pc_bf_2_2_163 | ((~thr7_unc_valid_f) & (~agd_thr7_pc_4_2_f[2]))) | (((~agd_thr7_pc_4_2_f[2]) & agd_thr7_pc_4_2_f[1]) & agd_thr7_pc_4_2_f[0]))
    thr7_by_pass_inc_pc_bf <= cat(thr7_by_pass_inc_pc_bf_2_2, thr7_by_pass_inc_pc_bf_1_1, thr7_by_pass_inc_pc_bf_0_0)
    _other_flushes_in_0_0_164 = ((((agc_thr0_micro_flush_unq_c | load_flush_f[0]) | thr0_sf_kill) | thr0_sf_kill_d) | tlu_flush_ifu_f[0])
    _other_flushes_in_0_0_165 = (((_other_flushes_in_0_0_164 | tlu_flush_ifu_f_d[0]) | tlu_flush_ifu_f_dd[0]) | thr0_br_misp_no_match_f)
    other_flushes_in_0_0 <= (((_other_flushes_in_0_0_165 | thr0_kill_after_invalidation) | thr0_kill_after_invalidation_d) | thr0_exception_valid_kill_c)
    _other_flushes_in_1_1_166 = ((((agc_thr1_micro_flush_unq_c | load_flush_f[1]) | thr1_sf_kill) | thr1_sf_kill_d) | tlu_flush_ifu_f[1])
    _other_flushes_in_1_1_167 = (((_other_flushes_in_1_1_166 | tlu_flush_ifu_f_d[1]) | tlu_flush_ifu_f_dd[1]) | thr1_br_misp_no_match_f)
    other_flushes_in_1_1 <= (((_other_flushes_in_1_1_167 | thr1_kill_after_invalidation) | thr1_kill_after_invalidation_d) | thr1_exception_valid_kill_c)
    _other_flushes_in_2_2_168 = ((((agc_thr2_micro_flush_unq_c | load_flush_f[2]) | thr2_sf_kill) | thr2_sf_kill_d) | tlu_flush_ifu_f[2])
    _other_flushes_in_2_2_169 = (((_other_flushes_in_2_2_168 | tlu_flush_ifu_f_d[2]) | tlu_flush_ifu_f_dd[2]) | thr2_br_misp_no_match_f)
    other_flushes_in_2_2 <= (((_other_flushes_in_2_2_169 | thr2_kill_after_invalidation) | thr2_kill_after_invalidation_d) | thr2_exception_valid_kill_c)
    _other_flushes_in_3_3_170 = ((((agc_thr3_micro_flush_unq_c | load_flush_f[3]) | thr3_sf_kill) | thr3_sf_kill_d) | tlu_flush_ifu_f[3])
    _other_flushes_in_3_3_171 = (((_other_flushes_in_3_3_170 | tlu_flush_ifu_f_d[3]) | tlu_flush_ifu_f_dd[3]) | thr3_br_misp_no_match_f)
    other_flushes_in_3_3 <= (((_other_flushes_in_3_3_171 | thr3_kill_after_invalidation) | thr3_kill_after_invalidation_d) | thr3_exception_valid_kill_c)
    _other_flushes_in_4_4_172 = ((((agc_thr4_micro_flush_unq_c | load_flush_f[4]) | thr4_sf_kill) | thr4_sf_kill_d) | tlu_flush_ifu_f[4])
    _other_flushes_in_4_4_173 = (((_other_flushes_in_4_4_172 | tlu_flush_ifu_f_d[4]) | tlu_flush_ifu_f_dd[4]) | thr4_br_misp_no_match_f)
    other_flushes_in_4_4 <= (((_other_flushes_in_4_4_173 | thr4_kill_after_invalidation) | thr4_kill_after_invalidation_d) | thr4_exception_valid_kill_c)
    _other_flushes_in_5_5_174 = ((((agc_thr5_micro_flush_unq_c | load_flush_f[5]) | thr5_sf_kill) | thr5_sf_kill_d) | tlu_flush_ifu_f[5])
    _other_flushes_in_5_5_175 = (((_other_flushes_in_5_5_174 | tlu_flush_ifu_f_d[5]) | tlu_flush_ifu_f_dd[5]) | thr5_br_misp_no_match_f)
    other_flushes_in_5_5 <= (((_other_flushes_in_5_5_175 | thr5_kill_after_invalidation) | thr5_kill_after_invalidation_d) | thr5_exception_valid_kill_c)
    _other_flushes_in_6_6_176 = ((((agc_thr6_micro_flush_unq_c | load_flush_f[6]) | thr6_sf_kill) | thr6_sf_kill_d) | tlu_flush_ifu_f[6])
    _other_flushes_in_6_6_177 = (((_other_flushes_in_6_6_176 | tlu_flush_ifu_f_d[6]) | tlu_flush_ifu_f_dd[6]) | thr6_br_misp_no_match_f)
    other_flushes_in_6_6 <= (((_other_flushes_in_6_6_177 | thr6_kill_after_invalidation) | thr6_kill_after_invalidation_d) | thr6_exception_valid_kill_c)
    _other_flushes_in_7_7_178 = ((((agc_thr7_micro_flush_unq_c | load_flush_f[7]) | thr7_sf_kill) | thr7_sf_kill_d) | tlu_flush_ifu_f[7])
    _other_flushes_in_7_7_179 = (((_other_flushes_in_7_7_178 | tlu_flush_ifu_f_d[7]) | tlu_flush_ifu_f_dd[7]) | thr7_br_misp_no_match_f)
    other_flushes_in_7_7 <= (((_other_flushes_in_7_7_179 | thr7_kill_after_invalidation) | thr7_kill_after_invalidation_d) | thr7_exception_valid_kill_c)
    other_flushes_in <= cat(
      other_flushes_in_7_7, other_flushes_in_6_6, other_flushes_in_5_5, other_flushes_in_4_4,
      other_flushes_in_3_3, other_flushes_in_2_2, other_flushes_in_1_1, other_flushes_in_0_0
    )
    ftu_ibu_redirect_bf_0_0 <= ((((to_ibu_redirect_part_bf[0] | tlu_flush_ifu_f[0]) | other_flushes_del[0]) | thr0_br_misp_f) | thr0_exception_valid_kill_c)
    ftu_ibu_redirect_bf_1_1 <= ((((to_ibu_redirect_part_bf[1] | tlu_flush_ifu_f[1]) | other_flushes_del[1]) | thr1_br_misp_f) | thr1_exception_valid_kill_c)
    ftu_ibu_redirect_bf_2_2 <= ((((to_ibu_redirect_part_bf[2] | tlu_flush_ifu_f[2]) | other_flushes_del[2]) | thr2_br_misp_f) | thr2_exception_valid_kill_c)
    ftu_ibu_redirect_bf_3_3 <= ((((to_ibu_redirect_part_bf[3] | tlu_flush_ifu_f[3]) | other_flushes_del[3]) | thr3_br_misp_f) | thr3_exception_valid_kill_c)
    ftu_ibu_redirect_bf_4_4 <= ((((to_ibu_redirect_part_bf[4] | tlu_flush_ifu_f[4]) | other_flushes_del[4]) | thr4_br_misp_f) | thr4_exception_valid_kill_c)
    ftu_ibu_redirect_bf_5_5 <= ((((to_ibu_redirect_part_bf[5] | tlu_flush_ifu_f[5]) | other_flushes_del[5]) | thr5_br_misp_f) | thr5_exception_valid_kill_c)
    ftu_ibu_redirect_bf_6_6 <= ((((to_ibu_redirect_part_bf[6] | tlu_flush_ifu_f[6]) | other_flushes_del[6]) | thr6_br_misp_f) | thr6_exception_valid_kill_c)
    ftu_ibu_redirect_bf_7_7 <= ((((to_ibu_redirect_part_bf[7] | tlu_flush_ifu_f[7]) | other_flushes_del[7]) | thr7_br_misp_f) | thr7_exception_valid_kill_c)
    ftu_ibu_redirect_bf <= cat(
      ftu_ibu_redirect_bf_7_7, ftu_ibu_redirect_bf_6_6, ftu_ibu_redirect_bf_5_5,
      ftu_ibu_redirect_bf_4_4, ftu_ibu_redirect_bf_3_3, ftu_ibu_redirect_bf_2_2,
      ftu_ibu_redirect_bf_1_1, ftu_ibu_redirect_bf_0_0
    )
    redirect_ibu_int_bf_0_0 <= ((((to_ibu_redirect_part_bf[0] | tlu_flush_ifu_f[0]) | other_flushes_del[0]) | thr0_br_misp_f) | thr0_exception_valid_kill_c)
    redirect_ibu_int_bf_1_1 <= ((((to_ibu_redirect_part_bf[1] | tlu_flush_ifu_f[1]) | other_flushes_del[1]) | thr1_br_misp_f) | thr1_exception_valid_kill_c)
    redirect_ibu_int_bf_2_2 <= ((((to_ibu_redirect_part_bf[2] | tlu_flush_ifu_f[2]) | other_flushes_del[2]) | thr2_br_misp_f) | thr2_exception_valid_kill_c)
    redirect_ibu_int_bf_3_3 <= ((((to_ibu_redirect_part_bf[3] | tlu_flush_ifu_f[3]) | other_flushes_del[3]) | thr3_br_misp_f) | thr3_exception_valid_kill_c)
    redirect_ibu_int_bf_4_4 <= ((((to_ibu_redirect_part_bf[4] | tlu_flush_ifu_f[4]) | other_flushes_del[4]) | thr4_br_misp_f) | thr4_exception_valid_kill_c)
    redirect_ibu_int_bf_5_5 <= ((((to_ibu_redirect_part_bf[5] | tlu_flush_ifu_f[5]) | other_flushes_del[5]) | thr5_br_misp_f) | thr5_exception_valid_kill_c)
    redirect_ibu_int_bf_6_6 <= ((((to_ibu_redirect_part_bf[6] | tlu_flush_ifu_f[6]) | other_flushes_del[6]) | thr6_br_misp_f) | thr6_exception_valid_kill_c)
    redirect_ibu_int_bf_7_7 <= ((((to_ibu_redirect_part_bf[7] | tlu_flush_ifu_f[7]) | other_flushes_del[7]) | thr7_br_misp_f) | thr7_exception_valid_kill_c)
    redirect_ibu_int_bf <= cat(
      redirect_ibu_int_bf_7_7, redirect_ibu_int_bf_6_6, redirect_ibu_int_bf_5_5,
      redirect_ibu_int_bf_4_4, redirect_ibu_int_bf_3_3, redirect_ibu_int_bf_2_2,
      redirect_ibu_int_bf_1_1, redirect_ibu_int_bf_0_0
    )
    next_by_pass_sel_bbf <= cat(
      cmu_thr7_data_ready, cmu_thr6_data_ready, cmu_thr5_data_ready, cmu_thr4_data_ready,
      cmu_thr3_data_ready, cmu_thr2_data_ready, cmu_thr1_data_ready, cmu_thr0_data_ready
    )
    agc_by_pass_update_lru_bf_0_0 <= ((agc_by_pass_sel_bf[0] & agc_byp_valid) & (~thr0_kill_by_pass_bf))
    agc_by_pass_update_lru_bf_1_1 <= ((agc_by_pass_sel_bf[1] & agc_byp_valid) & (~thr1_kill_by_pass_bf))
    agc_by_pass_update_lru_bf_2_2 <= ((agc_by_pass_sel_bf[2] & agc_byp_valid) & (~thr2_kill_by_pass_bf))
    agc_by_pass_update_lru_bf_3_3 <= ((agc_by_pass_sel_bf[3] & agc_byp_valid) & (~thr3_kill_by_pass_bf))
    agc_by_pass_update_lru_bf_4_4 <= ((agc_by_pass_sel_bf[4] & agc_byp_valid) & (~thr4_kill_by_pass_bf))
    agc_by_pass_update_lru_bf_5_5 <= ((agc_by_pass_sel_bf[5] & agc_byp_valid) & (~thr5_kill_by_pass_bf))
    agc_by_pass_update_lru_bf_6_6 <= ((agc_by_pass_sel_bf[6] & agc_byp_valid) & (~thr6_kill_by_pass_bf))
    agc_by_pass_update_lru_bf_7_7 <= ((agc_by_pass_sel_bf[7] & agc_byp_valid) & (~thr7_kill_by_pass_bf))
    agc_by_pass_update_lru_bf <= cat(
      agc_by_pass_update_lru_bf_7_7, agc_by_pass_update_lru_bf_6_6, agc_by_pass_update_lru_bf_5_5,
      agc_by_pass_update_lru_bf_4_4, agc_by_pass_update_lru_bf_3_3, agc_by_pass_update_lru_bf_2_2,
      agc_by_pass_update_lru_bf_1_1, agc_by_pass_update_lru_bf_0_0
    )
    agc_pc_sel_for_c_1_1 <= (((~agc_fetch_v_c) & (~agc_sel_by_pass_cycle_2_int_f)) & (~agc_sel_by_pass_cycle_3_int_c))
    agc_pc_sel_for_c <= cat(
      agc_sel_by_pass_cycle_3_int_c, agc_sel_by_pass_cycle_2_int_f, agc_pc_sel_for_c_1_1,
      agc_fetch_v_c
    )
    agc_instr_bp_sel_c_1_1 <= ((~agc_fetch_v_c_dup_unq) & agc_sel_by_pass_cycle_2_f)
    agc_instr_bp_sel_c_2_2 <= ((~agc_fetch_v_c_dup_unq) & agc_sel_by_pass_cycle_3_c)
    agc_instr_bp_sel_c <= cat(agc_instr_bp_sel_c_2_2, agc_instr_bp_sel_c_1_1, agc_fetch_v_c_dup_unq)
    agc_bypass_selects_0_0 <= (((~agc_fetch_v_c_dup_unq) & agc_byp_valid) & (~prev_by_pass_at_cycle_1))
    agc_bypass_selects_1_1 <= ((~agc_fetch_v_c_dup_unq) & agc_sel_by_pass_cycle_2_f)
    agc_bypass_selects_2_2 <= ((~agc_fetch_v_c_dup_unq) & agc_sel_by_pass_cycle_3_c)
    agc_bypass_selects <= cat(agc_bypass_selects_2_2, agc_bypass_selects_1_1, agc_bypass_selects_0_0)
    by_pass_valid_instr_bf_0_0 <= cmu_instr_v[0]
    by_pass_valid_instr_bf_1_1 <= (cmu_instr_v[1] & (~sf_valid_by_pass_bf))
    by_pass_valid_instr_bf_2_2 <= (cmu_instr_v[2] & (~sf_valid_by_pass_bf))
    by_pass_valid_instr_bf_3_3 <= (cmu_instr_v[3] & (~sf_valid_by_pass_bf))
    by_pass_valid_instr_bf <= cat(
      by_pass_valid_instr_bf_3_3, by_pass_valid_instr_bf_2_2, by_pass_valid_instr_bf_1_1,
      by_pass_valid_instr_bf_0_0
    )
    _ftu_instr_valid_c_0_0_180 = ((((~agc_fetch_v_c) & agc_byp_valid) & (~prev_by_pass_at_cycle_1)) & by_pass_valid_instr_bf_0_0)
    _ftu_instr_valid_c_0_0_181 = ((_ftu_instr_valid_c_0_0_180 | (agc_sel_by_pass_cycle_2_f & by_pass_valid_instr_f[0])) | (agc_sel_by_pass_cycle_3_c & by_pass_valid_instr_c[0]))
    ftu_instr_valid_c_0_0 <= (_ftu_instr_valid_c_0_0_181 | (agc_fetch_v_c & instr_0_v_q_c))
    _ftu_instr_valid_c_1_1_182 = ((((~agc_fetch_v_c) & agc_byp_valid) & (~prev_by_pass_at_cycle_1)) & by_pass_valid_instr_bf_1_1)
    _ftu_instr_valid_c_1_1_183 = ((_ftu_instr_valid_c_1_1_182 | (agc_sel_by_pass_cycle_2_f & by_pass_valid_instr_f[1])) | (agc_sel_by_pass_cycle_3_c & by_pass_valid_instr_c[1]))
    ftu_instr_valid_c_1_1 <= (_ftu_instr_valid_c_1_1_183 | (agc_fetch_v_c & instr_1_v_q_c))
    _ftu_instr_valid_c_2_2_184 = ((((~agc_fetch_v_c) & agc_byp_valid) & (~prev_by_pass_at_cycle_1)) & by_pass_valid_instr_bf_2_2)
    _ftu_instr_valid_c_2_2_185 = ((_ftu_instr_valid_c_2_2_184 | (agc_sel_by_pass_cycle_2_f & by_pass_valid_instr_f[2])) | (agc_sel_by_pass_cycle_3_c & by_pass_valid_instr_c[2]))
    ftu_instr_valid_c_2_2 <= (_ftu_instr_valid_c_2_2_185 | (agc_fetch_v_c & instr_2_v_q_c))
    _ftu_instr_valid_c_3_3_186 = ((((~agc_fetch_v_c) & agc_byp_valid) & (~prev_by_pass_at_cycle_1)) & by_pass_valid_instr_bf_3_3)
    _ftu_instr_valid_c_3_3_187 = ((_ftu_instr_valid_c_3_3_186 | (agc_sel_by_pass_cycle_2_f & by_pass_valid_instr_f[3])) | (agc_sel_by_pass_cycle_3_c & by_pass_valid_instr_c[3]))
    ftu_instr_valid_c_3_3 <= (_ftu_instr_valid_c_3_3_187 | (agc_fetch_v_c & instr_3_v_q_c))
    ftu_instr_valid_c <= cat(ftu_instr_valid_c_3_3, ftu_instr_valid_c_2_2, ftu_instr_valid_c_1_1, ftu_instr_valid_c_0_0)
    _ftu_fetch_thr_c_0_0_188 = (((((~agc_fetch_v_c) & agc_byp_valid) & (~prev_by_pass_at_cycle_1)) & by_pass_thread_bf[0]) | (agc_sel_by_pass_cycle_2_f & by_pass_thread_f[0]))
    ftu_fetch_thr_c_0_0 <= ((_ftu_fetch_thr_c_0_0_188 | (agc_sel_by_pass_cycle_3_c & by_pass_thread_c[0])) | (agc_fetch_v_c & curr_fetch_thr_c[0]))
    _ftu_fetch_thr_c_1_1_189 = (((((~agc_fetch_v_c) & agc_byp_valid) & (~prev_by_pass_at_cycle_1)) & by_pass_thread_bf[1]) | (agc_sel_by_pass_cycle_2_f & by_pass_thread_f[1]))
    ftu_fetch_thr_c_1_1 <= ((_ftu_fetch_thr_c_1_1_189 | (agc_sel_by_pass_cycle_3_c & by_pass_thread_c[1])) | (agc_fetch_v_c & curr_fetch_thr_c[1]))
    _ftu_fetch_thr_c_2_2_190 = (((((~agc_fetch_v_c) & agc_byp_valid) & (~prev_by_pass_at_cycle_1)) & by_pass_thread_bf[2]) | (agc_sel_by_pass_cycle_2_f & by_pass_thread_f[2]))
    ftu_fetch_thr_c_2_2 <= ((_ftu_fetch_thr_c_2_2_190 | (agc_sel_by_pass_cycle_3_c & by_pass_thread_c[2])) | (agc_fetch_v_c & curr_fetch_thr_c[2]))
    _ftu_fetch_thr_c_3_3_191 = (((((~agc_fetch_v_c) & agc_byp_valid) & (~prev_by_pass_at_cycle_1)) & by_pass_thread_bf[3]) | (agc_sel_by_pass_cycle_2_f & by_pass_thread_f[3]))
    ftu_fetch_thr_c_3_3 <= ((_ftu_fetch_thr_c_3_3_191 | (agc_sel_by_pass_cycle_3_c & by_pass_thread_c[3])) | (agc_fetch_v_c & curr_fetch_thr_c[3]))
    _ftu_fetch_thr_c_4_4_192 = (((((~agc_fetch_v_c) & agc_byp_valid) & (~prev_by_pass_at_cycle_1)) & by_pass_thread_bf[4]) | (agc_sel_by_pass_cycle_2_f & by_pass_thread_f[4]))
    ftu_fetch_thr_c_4_4 <= ((_ftu_fetch_thr_c_4_4_192 | (agc_sel_by_pass_cycle_3_c & by_pass_thread_c[4])) | (agc_fetch_v_c & curr_fetch_thr_c[4]))
    _ftu_fetch_thr_c_5_5_193 = (((((~agc_fetch_v_c) & agc_byp_valid) & (~prev_by_pass_at_cycle_1)) & by_pass_thread_bf[5]) | (agc_sel_by_pass_cycle_2_f & by_pass_thread_f[5]))
    ftu_fetch_thr_c_5_5 <= ((_ftu_fetch_thr_c_5_5_193 | (agc_sel_by_pass_cycle_3_c & by_pass_thread_c[5])) | (agc_fetch_v_c & curr_fetch_thr_c[5]))
    _ftu_fetch_thr_c_6_6_194 = (((((~agc_fetch_v_c) & agc_byp_valid) & (~prev_by_pass_at_cycle_1)) & by_pass_thread_bf[6]) | (agc_sel_by_pass_cycle_2_f & by_pass_thread_f[6]))
    ftu_fetch_thr_c_6_6 <= ((_ftu_fetch_thr_c_6_6_194 | (agc_sel_by_pass_cycle_3_c & by_pass_thread_c[6])) | (agc_fetch_v_c & curr_fetch_thr_c[6]))
    _ftu_fetch_thr_c_7_7_195 = (((((~agc_fetch_v_c) & agc_byp_valid) & (~prev_by_pass_at_cycle_1)) & by_pass_thread_bf[7]) | (agc_sel_by_pass_cycle_2_f & by_pass_thread_f[7]))
    ftu_fetch_thr_c_7_7 <= ((_ftu_fetch_thr_c_7_7_195 | (agc_sel_by_pass_cycle_3_c & by_pass_thread_c[7])) | (agc_fetch_v_c & curr_fetch_thr_c[7]))
    ftu_fetch_thr_c <= cat(
      ftu_fetch_thr_c_7_7, ftu_fetch_thr_c_6_6, ftu_fetch_thr_c_5_5, ftu_fetch_thr_c_4_4,
      ftu_fetch_thr_c_3_3, ftu_fetch_thr_c_2_2, ftu_fetch_thr_c_1_1, ftu_fetch_thr_c_0_0
    )
    agc_sel_tg_data_f_0_0 <= (((~agc_asi_mbist_way_f[2]) & (~agc_asi_mbist_way_f[1])) & (~agc_asi_mbist_way_f[0]))
    agc_sel_tg_data_f_1_1 <= (((~agc_asi_mbist_way_f[2]) & (~agc_asi_mbist_way_f[1])) & agc_asi_mbist_way_f[0])
    agc_sel_tg_data_f_2_2 <= (((~agc_asi_mbist_way_f[2]) & agc_asi_mbist_way_f[1]) & (~agc_asi_mbist_way_f[0]))
    agc_sel_tg_data_f_3_3 <= (((~agc_asi_mbist_way_f[2]) & agc_asi_mbist_way_f[1]) & agc_asi_mbist_way_f[0])
    agc_sel_tg_data_f_4_4 <= ((agc_asi_mbist_way_f[2] & (~agc_asi_mbist_way_f[1])) & (~agc_asi_mbist_way_f[0]))
    agc_sel_tg_data_f_5_5 <= ((agc_asi_mbist_way_f[2] & (~agc_asi_mbist_way_f[1])) & agc_asi_mbist_way_f[0])
    agc_sel_tg_data_f_6_6 <= ((agc_asi_mbist_way_f[2] & agc_asi_mbist_way_f[1]) & (~agc_asi_mbist_way_f[0]))
    agc_sel_tg_data_f_7_7 <= ((agc_asi_mbist_way_f[2] & agc_asi_mbist_way_f[1]) & agc_asi_mbist_way_f[0])
    agc_sel_tg_data_f <= cat(
      agc_sel_tg_data_f_7_7, agc_sel_tg_data_f_6_6, agc_sel_tg_data_f_5_5, agc_sel_tg_data_f_4_4,
      agc_sel_tg_data_f_3_3, agc_sel_tg_data_f_2_2, agc_sel_tg_data_f_1_1, agc_sel_tg_data_f_0_0
    )
    next_wrway_bbf_0_0 <= (((~cmu_fill_wrway[2]) & (~cmu_fill_wrway[1])) & (~cmu_fill_wrway[0]))
    next_wrway_bbf_1_1 <= (((~cmu_fill_wrway[2]) & (~cmu_fill_wrway[1])) & cmu_fill_wrway[0])
    next_wrway_bbf_2_2 <= (((~cmu_fill_wrway[2]) & cmu_fill_wrway[1]) & (~cmu_fill_wrway[0]))
    next_wrway_bbf_3_3 <= (((~cmu_fill_wrway[2]) & cmu_fill_wrway[1]) & cmu_fill_wrway[0])
    next_wrway_bbf_4_4 <= ((cmu_fill_wrway[2] & (~cmu_fill_wrway[1])) & (~cmu_fill_wrway[0]))
    next_wrway_bbf_5_5 <= ((cmu_fill_wrway[2] & (~cmu_fill_wrway[1])) & cmu_fill_wrway[0])
    next_wrway_bbf_6_6 <= ((cmu_fill_wrway[2] & cmu_fill_wrway[1]) & (~cmu_fill_wrway[0]))
    next_wrway_bbf_7_7 <= ((cmu_fill_wrway[2] & cmu_fill_wrway[1]) & cmu_fill_wrway[0])
    next_wrway_bbf <= cat(
      next_wrway_bbf_7_7, next_wrway_bbf_6_6, next_wrway_bbf_5_5, next_wrway_bbf_4_4,
      next_wrway_bbf_3_3, next_wrway_bbf_2_2, next_wrway_bbf_1_1, next_wrway_bbf_0_0
    )
    _vl_data_0_0_196 = ((agc_sel_tg_data_f_0_0 & agd_itlb_valid_dupl_f[0]) | (agc_sel_tg_data_f_1_1 & agd_itlb_valid_dupl_f[1]))
    _vl_data_0_0_197 = ((_vl_data_0_0_196 | (agc_sel_tg_data_f_2_2 & agd_itlb_valid_dupl_f[2])) | (agc_sel_tg_data_f_3_3 & agd_itlb_valid_dupl_f[3]))
    _vl_data_0_0_198 = ((_vl_data_0_0_197 | (agc_sel_tg_data_f_4_4 & agd_itlb_valid_dupl_f[4])) | (agc_sel_tg_data_f_5_5 & agd_itlb_valid_dupl_f[5]))
    vl_data_0_0 <= ((_vl_data_0_0_198 | (agc_sel_tg_data_f_6_6 & agd_itlb_valid_dupl_f[6])) | (agc_sel_tg_data_f_7_7 & agd_itlb_valid_dupl_f[7]))
    _vl_data_1_1_199 = (((agc_sel_tg_data_f_0_0 & agd_itlb_valid_f[0]) | (agc_sel_tg_data_f_1_1 & agd_itlb_valid_f[1])) | (agc_sel_tg_data_f_2_2 & agd_itlb_valid_f[2]))
    _vl_data_1_1_200 = ((_vl_data_1_1_199 | (agc_sel_tg_data_f_3_3 & agd_itlb_valid_f[3])) | (agc_sel_tg_data_f_4_4 & agd_itlb_valid_f[4]))
    _vl_data_1_1_201 = ((_vl_data_1_1_200 | (agc_sel_tg_data_f_5_5 & agd_itlb_valid_f[5])) | (agc_sel_tg_data_f_6_6 & agd_itlb_valid_f[6]))
    vl_data_1_1 <= (_vl_data_1_1_201 | (agc_sel_tg_data_f_7_7 & agd_itlb_valid_f[7]))
    vl_data <= cat(vl_data_1_1, vl_data_0_0)
    _next_inv_way_bbf_0_0_202 = (((~cmu_icache_invalidate_way[2]) & (~cmu_icache_invalidate_way[1])) & (~cmu_icache_invalidate_way[0]))
    next_inv_way_bbf_0_0 <= (_next_inv_way_bbf_0_0_202 | inv_ack)
    _next_inv_way_bbf_1_1_203 = (((~cmu_icache_invalidate_way[2]) & (~cmu_icache_invalidate_way[1])) & cmu_icache_invalidate_way[0])
    next_inv_way_bbf_1_1 <= (_next_inv_way_bbf_1_1_203 | inv_ack)
    _next_inv_way_bbf_2_2_204 = (((~cmu_icache_invalidate_way[2]) & cmu_icache_invalidate_way[1]) & (~cmu_icache_invalidate_way[0]))
    next_inv_way_bbf_2_2 <= (_next_inv_way_bbf_2_2_204 | inv_ack)
    _next_inv_way_bbf_3_3_205 = (((~cmu_icache_invalidate_way[2]) & cmu_icache_invalidate_way[1]) & cmu_icache_invalidate_way[0])
    next_inv_way_bbf_3_3 <= (_next_inv_way_bbf_3_3_205 | inv_ack)
    _next_inv_way_bbf_4_4_206 = ((cmu_icache_invalidate_way[2] & (~cmu_icache_invalidate_way[1])) & (~cmu_icache_invalidate_way[0]))
    next_inv_way_bbf_4_4 <= (_next_inv_way_bbf_4_4_206 | inv_ack)
    _next_inv_way_bbf_5_5_207 = ((cmu_icache_invalidate_way[2] & (~cmu_icache_invalidate_way[1])) & cmu_icache_invalidate_way[0])
    next_inv_way_bbf_5_5 <= (_next_inv_way_bbf_5_5_207 | inv_ack)
    _next_inv_way_bbf_6_6_208 = ((cmu_icache_invalidate_way[2] & cmu_icache_invalidate_way[1]) & (~cmu_icache_invalidate_way[0]))
    next_inv_way_bbf_6_6 <= (_next_inv_way_bbf_6_6_208 | inv_ack)
    next_inv_way_bbf_7_7 <= (((cmu_icache_invalidate_way[2] & cmu_icache_invalidate_way[1]) & cmu_icache_invalidate_way[0]) | inv_ack)
    next_inv_way_bbf <= cat(
      next_inv_way_bbf_7_7, next_inv_way_bbf_6_6, next_inv_way_bbf_5_5, next_inv_way_bbf_4_4,
      next_inv_way_bbf_3_3, next_inv_way_bbf_2_2, next_inv_way_bbf_1_1, next_inv_way_bbf_0_0
    )
    next_inv_way1_bbf_0_0 <= ((((~cmu_icache_inv_way1[2]) & (~cmu_icache_inv_way1[1])) & (~cmu_icache_inv_way1[0])) | inv_ack)
    next_inv_way1_bbf_1_1 <= ((((~cmu_icache_inv_way1[2]) & (~cmu_icache_inv_way1[1])) & cmu_icache_inv_way1[0]) | inv_ack)
    next_inv_way1_bbf_2_2 <= ((((~cmu_icache_inv_way1[2]) & cmu_icache_inv_way1[1]) & (~cmu_icache_inv_way1[0])) | inv_ack)
    next_inv_way1_bbf_3_3 <= ((((~cmu_icache_inv_way1[2]) & cmu_icache_inv_way1[1]) & cmu_icache_inv_way1[0]) | inv_ack)
    next_inv_way1_bbf_4_4 <= (((cmu_icache_inv_way1[2] & (~cmu_icache_inv_way1[1])) & (~cmu_icache_inv_way1[0])) | inv_ack)
    next_inv_way1_bbf_5_5 <= (((cmu_icache_inv_way1[2] & (~cmu_icache_inv_way1[1])) & cmu_icache_inv_way1[0]) | inv_ack)
    next_inv_way1_bbf_6_6 <= (((cmu_icache_inv_way1[2] & cmu_icache_inv_way1[1]) & (~cmu_icache_inv_way1[0])) | inv_ack)
    next_inv_way1_bbf_7_7 <= (((cmu_icache_inv_way1[2] & cmu_icache_inv_way1[1]) & cmu_icache_inv_way1[0]) | inv_ack)
    next_inv_way1_bbf <= cat(
      next_inv_way1_bbf_7_7, next_inv_way1_bbf_6_6, next_inv_way1_bbf_5_5, next_inv_way1_bbf_4_4,
      next_inv_way1_bbf_3_3, next_inv_way1_bbf_2_2, next_inv_way1_bbf_1_1, next_inv_way1_bbf_0_0
    )
    asi_way_dec_bf_0_0 <= (((~asi_way_bf[2]) & (~asi_way_bf[1])) & (~asi_way_bf[0]))
    asi_way_dec_bf_1_1 <= (((~asi_way_bf[2]) & (~asi_way_bf[1])) & asi_way_bf[0])
    asi_way_dec_bf_2_2 <= (((~asi_way_bf[2]) & asi_way_bf[1]) & (~asi_way_bf[0]))
    asi_way_dec_bf_3_3 <= (((~asi_way_bf[2]) & asi_way_bf[1]) & asi_way_bf[0])
    asi_way_dec_bf_4_4 <= ((asi_way_bf[2] & (~asi_way_bf[1])) & (~asi_way_bf[0]))
    asi_way_dec_bf_5_5 <= ((asi_way_bf[2] & (~asi_way_bf[1])) & asi_way_bf[0])
    asi_way_dec_bf_6_6 <= ((asi_way_bf[2] & asi_way_bf[1]) & (~asi_way_bf[0]))
    asi_way_dec_bf_7_7 <= ((asi_way_bf[2] & asi_way_bf[1]) & asi_way_bf[0])
    asi_way_dec_bf <= cat(
      asi_way_dec_bf_7_7, asi_way_dec_bf_6_6, asi_way_dec_bf_5_5, asi_way_dec_bf_4_4,
      asi_way_dec_bf_3_3, asi_way_dec_bf_2_2, asi_way_dec_bf_1_1, asi_way_dec_bf_0_0
    )
    icv_wrdata_0_0 <= (ftp_fill_req_q_bf | ((asi_vl_arr_data[0] & (~agc_inv_line_bf)) & ftp_asi_tg_wr_req_hold))
    icv_wrdata_1_1 <= (ftp_fill_req_q_bf | ((asi_vl_arr_data[1] & (~agc_inv_line_bf)) & ftp_asi_tg_wr_req_hold))
    icv_wrdata <= cat(icv_wrdata_1_1, icv_wrdata_0_0)
    _ftu_instr_exceptions_c_0_0_209 = ((((agc_itb_itb_miss_c_q & (~agc_itc_real_c_q)) | va_hole_exception_c) | l2_cache_miss_no_error) | tte_tag_parity_en_c)
    _ftu_instr_exceptions_c_0_0_210 = ((((_ftu_instr_exceptions_c_0_0_209 | itb_mhit_en_c) | tag_perror_en_c) | l2_ucorr_err_en) | nfo_tlb_exception)
    ftu_instr_exceptions_c_0_0 <= (_ftu_instr_exceptions_c_0_0_210 | tte_data_parity_en_c)
    _ftu_instr_exceptions_c_1_1_211 = ((((itb_itb_acc_viol_c | va_hole_exception_c) | l1_cache_miss) | tte_tag_parity_en_c) | ic_valid_err_c_en)
    ftu_instr_exceptions_c_1_1 <= ((((_ftu_instr_exceptions_c_1_1_211 | tag_perror_en_c) | l2_corr_err_en) | l2_ucorr_err_en) | tte_data_parity_en_c)
    _ftu_instr_exceptions_c_2_2_212 = ((((agc_itc_real_c_q | l2_cache_miss_no_error) | l1_cache_miss) | tte_tag_parity_en_c) | tag_multiple_hit_en)
    ftu_instr_exceptions_c_2_2 <= (((_ftu_instr_exceptions_c_2_2_212 | l2_corr_err_en) | l2_ucorr_err_en) | tte_data_parity_en_c)
    _ftu_instr_exceptions_c_3_3_213 = ((((tte_data_parity_en_c | itb_mhit_en_c) | ic_valid_err_c_en) | tag_perror_en_c) | tag_multiple_hit_en)
    _ftu_instr_exceptions_c_3_3_214 = (((_ftu_instr_exceptions_c_3_3_213 | l2_corr_err_en) | l2_uncorr_err_en_no_l2_miss) | tag_perror_en_c)
    ftu_instr_exceptions_c_3_3 <= (_ftu_instr_exceptions_c_3_3_214 | l2_cache_miss_n_ndata)
    _ftu_instr_exceptions_c_4_4_215 = ((((tte_data_parity_en_c | l2_ndata_err_en) | nfo_tlb_exception) | va_hole_exception_c_r) | l2_cache_miss_n_uncorr)
    ftu_instr_exceptions_c_4_4 <= (_ftu_instr_exceptions_c_4_4_215 | l2_cache_miss_n_corr)
    ftu_instr_exceptions_c <= cat(
      ftu_instr_exceptions_c_4_4, ftu_instr_exceptions_c_3_3, ftu_instr_exceptions_c_2_2,
      ftu_instr_exceptions_c_1_1, ftu_instr_exceptions_c_0_0
    )
    agc_sel_inv_index_0_0 <= (((~agc_inv_line_bf) & ftp_fill_req_q_bf) & (~mbi_run_bf))
    agc_sel_inv_index_1_1 <= ((agc_inv_line_bf & (~mbi_run_bf)) & (~ftp_fill_req_q_bf))
    agc_sel_inv_index_2_2 <= ((((~agc_inv_line_bf) & ftp_asi_tg_wr_req_hold) & (~mbi_run_bf)) & (~ftp_fill_req_q_bf))
    agc_sel_inv_index <= cat(mbi_run_bf, agc_sel_inv_index_2_2, agc_sel_inv_index_1_1, agc_sel_inv_index_0_0)
    agc_thr0_cntx_0_sel_0_0 <= (lsu_ifu_wr_p0ctxt & (lsu_ifu_tid_w == lit(0, width: 3)))
    agc_thr0_cntx_0_sel_1_1 <= (~agc_thr0_cntx_0_sel_0_0)
    agc_thr0_cntx_0_sel <= cat(agc_thr0_cntx_0_sel_1_1, agc_thr0_cntx_0_sel_0_0)
    agc_thr1_cntx_0_sel_0_0 <= (lsu_ifu_wr_p0ctxt & (lsu_ifu_tid_w == lit(1, width: 3)))
    agc_thr1_cntx_0_sel_1_1 <= (~agc_thr1_cntx_0_sel_0_0)
    agc_thr1_cntx_0_sel <= cat(agc_thr1_cntx_0_sel_1_1, agc_thr1_cntx_0_sel_0_0)
    agc_thr2_cntx_0_sel_0_0 <= (lsu_ifu_wr_p0ctxt & (lsu_ifu_tid_w == lit(2, width: 3)))
    agc_thr2_cntx_0_sel_1_1 <= (~agc_thr2_cntx_0_sel_0_0)
    agc_thr2_cntx_0_sel <= cat(agc_thr2_cntx_0_sel_1_1, agc_thr2_cntx_0_sel_0_0)
    agc_thr3_cntx_0_sel_0_0 <= (lsu_ifu_wr_p0ctxt & (lsu_ifu_tid_w == lit(3, width: 3)))
    agc_thr3_cntx_0_sel_1_1 <= (~agc_thr3_cntx_0_sel_0_0)
    agc_thr3_cntx_0_sel <= cat(agc_thr3_cntx_0_sel_1_1, agc_thr3_cntx_0_sel_0_0)
    agc_thr4_cntx_0_sel_0_0 <= (lsu_ifu_wr_p0ctxt & (lsu_ifu_tid_w == lit(4, width: 3)))
    agc_thr4_cntx_0_sel_1_1 <= (~agc_thr4_cntx_0_sel_0_0)
    agc_thr4_cntx_0_sel <= cat(agc_thr4_cntx_0_sel_1_1, agc_thr4_cntx_0_sel_0_0)
    agc_thr5_cntx_0_sel_0_0 <= (lsu_ifu_wr_p0ctxt & (lsu_ifu_tid_w == lit(5, width: 3)))
    agc_thr5_cntx_0_sel_1_1 <= (~agc_thr5_cntx_0_sel_0_0)
    agc_thr5_cntx_0_sel <= cat(agc_thr5_cntx_0_sel_1_1, agc_thr5_cntx_0_sel_0_0)
    agc_thr6_cntx_0_sel_0_0 <= (lsu_ifu_wr_p0ctxt & (lsu_ifu_tid_w == lit(6, width: 3)))
    agc_thr6_cntx_0_sel_1_1 <= (~agc_thr6_cntx_0_sel_0_0)
    agc_thr6_cntx_0_sel <= cat(agc_thr6_cntx_0_sel_1_1, agc_thr6_cntx_0_sel_0_0)
    agc_thr7_cntx_0_sel_0_0 <= (lsu_ifu_wr_p0ctxt & (lsu_ifu_tid_w == lit(7, width: 3)))
    agc_thr7_cntx_0_sel_1_1 <= (~agc_thr7_cntx_0_sel_0_0)
    agc_thr7_cntx_0_sel <= cat(agc_thr7_cntx_0_sel_1_1, agc_thr7_cntx_0_sel_0_0)
    agc_thr0_cntx_1_sel_0_0 <= (lsu_ifu_wr_p1ctxt & (lsu_ifu_tid_w == lit(0, width: 3)))
    agc_thr0_cntx_1_sel_1_1 <= (~agc_thr0_cntx_1_sel_0_0)
    agc_thr0_cntx_1_sel <= cat(agc_thr0_cntx_1_sel_1_1, agc_thr0_cntx_1_sel_0_0)
    agc_thr1_cntx_1_sel_0_0 <= (lsu_ifu_wr_p1ctxt & (lsu_ifu_tid_w == lit(1, width: 3)))
    agc_thr1_cntx_1_sel_1_1 <= (~agc_thr1_cntx_1_sel_0_0)
    agc_thr1_cntx_1_sel <= cat(agc_thr1_cntx_1_sel_1_1, agc_thr1_cntx_1_sel_0_0)
    agc_thr2_cntx_1_sel_0_0 <= (lsu_ifu_wr_p1ctxt & (lsu_ifu_tid_w == lit(2, width: 3)))
    agc_thr2_cntx_1_sel_1_1 <= (~agc_thr2_cntx_1_sel_0_0)
    agc_thr2_cntx_1_sel <= cat(agc_thr2_cntx_1_sel_1_1, agc_thr2_cntx_1_sel_0_0)
    agc_thr3_cntx_1_sel_0_0 <= (lsu_ifu_wr_p1ctxt & (lsu_ifu_tid_w == lit(3, width: 3)))
    agc_thr3_cntx_1_sel_1_1 <= (~agc_thr3_cntx_1_sel_0_0)
    agc_thr3_cntx_1_sel <= cat(agc_thr3_cntx_1_sel_1_1, agc_thr3_cntx_1_sel_0_0)
    agc_thr4_cntx_1_sel_0_0 <= (lsu_ifu_wr_p1ctxt & (lsu_ifu_tid_w == lit(4, width: 3)))
    agc_thr4_cntx_1_sel_1_1 <= (~agc_thr4_cntx_1_sel_0_0)
    agc_thr4_cntx_1_sel <= cat(agc_thr4_cntx_1_sel_1_1, agc_thr4_cntx_1_sel_0_0)
    agc_thr5_cntx_1_sel_0_0 <= (lsu_ifu_wr_p1ctxt & (lsu_ifu_tid_w == lit(5, width: 3)))
    agc_thr5_cntx_1_sel_1_1 <= (~agc_thr5_cntx_1_sel_0_0)
    agc_thr5_cntx_1_sel <= cat(agc_thr5_cntx_1_sel_1_1, agc_thr5_cntx_1_sel_0_0)
    agc_thr6_cntx_1_sel_0_0 <= (lsu_ifu_wr_p1ctxt & (lsu_ifu_tid_w == lit(6, width: 3)))
    agc_thr6_cntx_1_sel_1_1 <= (~agc_thr6_cntx_1_sel_0_0)
    agc_thr6_cntx_1_sel <= cat(agc_thr6_cntx_1_sel_1_1, agc_thr6_cntx_1_sel_0_0)
    agc_thr7_cntx_1_sel_0_0 <= (lsu_ifu_wr_p1ctxt & (lsu_ifu_tid_w == lit(7, width: 3)))
    agc_thr7_cntx_1_sel_1_1 <= (~agc_thr7_cntx_1_sel_0_0)
    agc_thr7_cntx_1_sel <= cat(agc_thr7_cntx_1_sel_1_1, agc_thr7_cntx_1_sel_0_0)
    agc_tag_pe_c_0_0 <= (((err_tag_w0_parity_c & agc_ic_enable_thr_c) & agc_fetch_v_c) & itlb_valid_c[0])
    agc_tag_pe_c_1_1 <= (((err_tag_w1_parity_c & agc_ic_enable_thr_c) & agc_fetch_v_c) & itlb_valid_c[1])
    agc_tag_pe_c_2_2 <= (((err_tag_w2_parity_c & agc_ic_enable_thr_c) & agc_fetch_v_c) & itlb_valid_c[2])
    agc_tag_pe_c_3_3 <= (((err_tag_w3_parity_c & agc_ic_enable_thr_c) & agc_fetch_v_c) & itlb_valid_c[3])
    agc_tag_pe_c_4_4 <= (((err_tag_w4_parity_c & agc_ic_enable_thr_c) & agc_fetch_v_c) & itlb_valid_c[4])
    agc_tag_pe_c_5_5 <= (((err_tag_w5_parity_c & agc_ic_enable_thr_c) & agc_fetch_v_c) & itlb_valid_c[5])
    agc_tag_pe_c_6_6 <= (((err_tag_w6_parity_c & agc_ic_enable_thr_c) & agc_fetch_v_c) & itlb_valid_c[6])
    agc_tag_pe_c_7_7 <= (((err_tag_w7_parity_c & agc_ic_enable_thr_c) & agc_fetch_v_c) & itlb_valid_c[7])
    agc_tag_pe_c <= cat(
      agc_tag_pe_c_7_7, agc_tag_pe_c_6_6, agc_tag_pe_c_5_5, agc_tag_pe_c_4_4, agc_tag_pe_c_3_3,
      agc_tag_pe_c_2_2, agc_tag_pe_c_1_1, agc_tag_pe_c_0_0
    )
    word_en_asi_0_0 <= (((~asi_addr_bf[2]) & (~asi_addr_bf[1])) & (~asi_addr_bf[0]))
    word_en_asi_1_1 <= (((~asi_addr_bf[2]) & (~asi_addr_bf[1])) & asi_addr_bf[0])
    word_en_asi_2_2 <= (((~asi_addr_bf[2]) & asi_addr_bf[1]) & (~asi_addr_bf[0]))
    word_en_asi_3_3 <= (((~asi_addr_bf[2]) & asi_addr_bf[1]) & asi_addr_bf[0])
    word_en_asi_4_4 <= ((asi_addr_bf[2] & (~asi_addr_bf[1])) & (~asi_addr_bf[0]))
    word_en_asi_5_5 <= ((asi_addr_bf[2] & (~asi_addr_bf[1])) & asi_addr_bf[0])
    word_en_asi_6_6 <= ((asi_addr_bf[2] & asi_addr_bf[1]) & (~asi_addr_bf[0]))
    word_en_asi_7_7 <= ((asi_addr_bf[2] & asi_addr_bf[1]) & asi_addr_bf[0])
    word_en_asi <= cat(
      word_en_asi_7_7, word_en_asi_6_6, word_en_asi_5_5, word_en_asi_4_4, word_en_asi_3_3,
      word_en_asi_2_2, word_en_asi_1_1, word_en_asi_0_0
    )
    agc_asi_sel_word_c_0_0 <= ((~asi_mbist_addr_c[1]) & (~asi_mbist_addr_c[0]))
    agc_asi_sel_word_c_1_1 <= ((~asi_mbist_addr_c[1]) & asi_mbist_addr_c[0])
    agc_asi_sel_word_c_2_2 <= (asi_mbist_addr_c[1] & (~asi_mbist_addr_c[0]))
    agc_asi_sel_word_c_3_3 <= (asi_mbist_addr_c[1] & asi_mbist_addr_c[0])
    agc_asi_sel_word_c <= cat(
      agc_asi_sel_word_c_3_3, agc_asi_sel_word_c_2_2, agc_asi_sel_word_c_1_1, agc_asi_sel_word_c_0_0
    )
    ftu_buffer_wr_en_f_0_0 <= ((ftp_fetch_thr_q_f[0] | agc_byp_valid) | agc_by_pass_valid_unq_f)
    ftu_buffer_wr_en_f_1_1 <= ((ftp_fetch_thr_q_f[1] | agc_byp_valid) | agc_by_pass_valid_unq_f)
    ftu_buffer_wr_en_f_2_2 <= ((ftp_fetch_thr_q_f[2] | agc_byp_valid) | agc_by_pass_valid_unq_f)
    ftu_buffer_wr_en_f_3_3 <= ((ftp_fetch_thr_q_f[3] | agc_byp_valid) | agc_by_pass_valid_unq_f)
    ftu_buffer_wr_en_f_4_4 <= ((ftp_fetch_thr_q_f[4] | agc_byp_valid) | agc_by_pass_valid_unq_f)
    ftu_buffer_wr_en_f_5_5 <= ((ftp_fetch_thr_q_f[5] | agc_byp_valid) | agc_by_pass_valid_unq_f)
    ftu_buffer_wr_en_f_6_6 <= ((ftp_fetch_thr_q_f[6] | agc_byp_valid) | agc_by_pass_valid_unq_f)
    ftu_buffer_wr_en_f_7_7 <= ((ftp_fetch_thr_q_f[7] | agc_byp_valid) | agc_by_pass_valid_unq_f)
    ftu_buffer_wr_en_f <= cat(
      ftu_buffer_wr_en_f_7_7, ftu_buffer_wr_en_f_6_6, ftu_buffer_wr_en_f_5_5, ftu_buffer_wr_en_f_4_4,
      ftu_buffer_wr_en_f_3_3, ftu_buffer_wr_en_f_2_2, ftu_buffer_wr_en_f_1_1, ftu_buffer_wr_en_f_0_0
    )
    _fetch_way_p_in_0_0_216 = (((itb_icd_waysel_c[7] & (~itb_icd_waysel_c[6])) & (~itb_icd_waysel_c[4])) & (~itb_icd_waysel_c[2]))
    _fetch_way_p_in_0_0_217 = (((itb_icd_waysel_c[5] & (~itb_icd_waysel_c[4])) & (~itb_icd_waysel_c[2])) & (~itb_icd_waysel_c[0]))
    _fetch_way_p_in_0_0_218 = (((_fetch_way_p_in_0_0_216 & (~itb_icd_waysel_c[0])) | _fetch_way_p_in_0_0_217) | ((itb_icd_waysel_c[3] & (~itb_icd_waysel_c[2])) & (~itb_icd_waysel_c[0])))
    fetch_way_p_in_0_0 <= (_fetch_way_p_in_0_0_218 | (itb_icd_waysel_c[1] & (~itb_icd_waysel_c[0])))
    _fetch_way_p_in_1_1_219 = (((itb_icd_waysel_c[7] & (~itb_icd_waysel_c[5])) & (~itb_icd_waysel_c[4])) & (~itb_icd_waysel_c[1]))
    _fetch_way_p_in_1_1_220 = (((itb_icd_waysel_c[6] & (~itb_icd_waysel_c[5])) & (~itb_icd_waysel_c[4])) & (~itb_icd_waysel_c[1]))
    _fetch_way_p_in_1_1_221 = ((_fetch_way_p_in_1_1_219 & (~itb_icd_waysel_c[0])) | (_fetch_way_p_in_1_1_220 & (~itb_icd_waysel_c[0])))
    _fetch_way_p_in_1_1_222 = (_fetch_way_p_in_1_1_221 | ((itb_icd_waysel_c[3] & (~itb_icd_waysel_c[1])) & (~itb_icd_waysel_c[0])))
    fetch_way_p_in_1_1 <= (_fetch_way_p_in_1_1_222 | ((itb_icd_waysel_c[2] & (~itb_icd_waysel_c[1])) & (~itb_icd_waysel_c[0])))
    _fetch_way_p_in_2_2_223 = (((itb_icd_waysel_c[7] & (~itb_icd_waysel_c[3])) & (~itb_icd_waysel_c[2])) & (~itb_icd_waysel_c[1]))
    _fetch_way_p_in_2_2_224 = (((itb_icd_waysel_c[6] & (~itb_icd_waysel_c[3])) & (~itb_icd_waysel_c[2])) & (~itb_icd_waysel_c[1]))
    _fetch_way_p_in_2_2_225 = ((_fetch_way_p_in_2_2_223 & (~itb_icd_waysel_c[0])) | (_fetch_way_p_in_2_2_224 & (~itb_icd_waysel_c[0])))
    _fetch_way_p_in_2_2_226 = (((itb_icd_waysel_c[5] & (~itb_icd_waysel_c[3])) & (~itb_icd_waysel_c[2])) & (~itb_icd_waysel_c[1]))
    _fetch_way_p_in_2_2_227 = (((itb_icd_waysel_c[4] & (~itb_icd_waysel_c[3])) & (~itb_icd_waysel_c[2])) & (~itb_icd_waysel_c[1]))
    fetch_way_p_in_2_2 <= ((_fetch_way_p_in_2_2_225 | (_fetch_way_p_in_2_2_226 & (~itb_icd_waysel_c[0]))) | (_fetch_way_p_in_2_2_227 & (~itb_icd_waysel_c[0])))
    fetch_way_p_in <= cat(fetch_way_p_in_2_2, fetch_way_p_in_1_1, fetch_way_p_in_0_0)
    valid_err_way_0_0 <= (itlb_valid_c[0] ^ itlb_valid_dupl_c[0])
    valid_err_way_1_1 <= (itlb_valid_c[1] ^ itlb_valid_dupl_c[1])
    valid_err_way_2_2 <= (itlb_valid_c[2] ^ itlb_valid_dupl_c[2])
    valid_err_way_3_3 <= (itlb_valid_c[3] ^ itlb_valid_dupl_c[3])
    valid_err_way_4_4 <= (itlb_valid_c[4] ^ itlb_valid_dupl_c[4])
    valid_err_way_5_5 <= (itlb_valid_c[5] ^ itlb_valid_dupl_c[5])
    valid_err_way_6_6 <= (itlb_valid_c[6] ^ itlb_valid_dupl_c[6])
    valid_err_way_7_7 <= (itlb_valid_c[7] ^ itlb_valid_dupl_c[7])
    valid_err_way <= cat(
      valid_err_way_7_7, valid_err_way_6_6, valid_err_way_5_5, valid_err_way_4_4, valid_err_way_3_3,
      valid_err_way_2_2, valid_err_way_1_1, valid_err_way_0_0
    )
    _valid_err_way_p_in_0_0_228 = ((((valid_err_way_7_7 & (~valid_err_way_6_6)) & (~valid_err_way_4_4)) & (~valid_err_way_2_2)) & (~valid_err_way_0_0))
    _valid_err_way_p_in_0_0_229 = (_valid_err_way_p_in_0_0_228 | (((valid_err_way_5_5 & (~valid_err_way_4_4)) & (~valid_err_way_2_2)) & (~valid_err_way_0_0)))
    _valid_err_way_p_in_0_0_230 = (_valid_err_way_p_in_0_0_229 | ((valid_err_way_3_3 & (~valid_err_way_2_2)) & (~valid_err_way_0_0)))
    valid_err_way_p_in_0_0 <= (_valid_err_way_p_in_0_0_230 | (valid_err_way_1_1 & (~valid_err_way_0_0)))
    _valid_err_way_p_in_1_1_231 = ((((valid_err_way_7_7 & (~valid_err_way_5_5)) & (~valid_err_way_4_4)) & (~valid_err_way_1_1)) & (~valid_err_way_0_0))
    _valid_err_way_p_in_1_1_232 = ((((valid_err_way_6_6 & (~valid_err_way_5_5)) & (~valid_err_way_4_4)) & (~valid_err_way_1_1)) & (~valid_err_way_0_0))
    _valid_err_way_p_in_1_1_233 = ((_valid_err_way_p_in_1_1_231 | _valid_err_way_p_in_1_1_232) | ((valid_err_way_3_3 & (~valid_err_way_1_1)) & (~valid_err_way_0_0)))
    valid_err_way_p_in_1_1 <= (_valid_err_way_p_in_1_1_233 | ((valid_err_way_2_2 & (~valid_err_way_1_1)) & (~valid_err_way_0_0)))
    _valid_err_way_p_in_2_2_234 = ((((valid_err_way_7_7 & (~valid_err_way_3_3)) & (~valid_err_way_2_2)) & (~valid_err_way_1_1)) & (~valid_err_way_0_0))
    _valid_err_way_p_in_2_2_235 = ((((valid_err_way_6_6 & (~valid_err_way_3_3)) & (~valid_err_way_2_2)) & (~valid_err_way_1_1)) & (~valid_err_way_0_0))
    _valid_err_way_p_in_2_2_236 = ((((valid_err_way_5_5 & (~valid_err_way_3_3)) & (~valid_err_way_2_2)) & (~valid_err_way_1_1)) & (~valid_err_way_0_0))
    _valid_err_way_p_in_2_2_237 = ((((valid_err_way_4_4 & (~valid_err_way_3_3)) & (~valid_err_way_2_2)) & (~valid_err_way_1_1)) & (~valid_err_way_0_0))
    valid_err_way_p_in_2_2 <= (((_valid_err_way_p_in_2_2_234 | _valid_err_way_p_in_2_2_235) | _valid_err_way_p_in_2_2_236) | _valid_err_way_p_in_2_2_237)
    valid_err_way_p_in <= cat(valid_err_way_p_in_2_2, valid_err_way_p_in_1_1, valid_err_way_p_in_0_0)
    _perr_way_p_in_0_0_238 = ((((agc_tag_pe_c_7_7 & (~agc_tag_pe_c_6_6)) & (~agc_tag_pe_c_4_4)) & (~agc_tag_pe_c_2_2)) & (~agc_tag_pe_c_0_0))
    _perr_way_p_in_0_0_239 = (_perr_way_p_in_0_0_238 | (((agc_tag_pe_c_5_5 & (~agc_tag_pe_c_4_4)) & (~agc_tag_pe_c_2_2)) & (~agc_tag_pe_c_0_0)))
    perr_way_p_in_0_0 <= ((_perr_way_p_in_0_0_239 | ((agc_tag_pe_c_3_3 & (~agc_tag_pe_c_2_2)) & (~agc_tag_pe_c_0_0))) | (agc_tag_pe_c_1_1 & (~agc_tag_pe_c_0_0)))
    _perr_way_p_in_1_1_240 = ((((agc_tag_pe_c_7_7 & (~agc_tag_pe_c_5_5)) & (~agc_tag_pe_c_4_4)) & (~agc_tag_pe_c_1_1)) & (~agc_tag_pe_c_0_0))
    _perr_way_p_in_1_1_241 = ((((agc_tag_pe_c_6_6 & (~agc_tag_pe_c_5_5)) & (~agc_tag_pe_c_4_4)) & (~agc_tag_pe_c_1_1)) & (~agc_tag_pe_c_0_0))
    _perr_way_p_in_1_1_242 = ((_perr_way_p_in_1_1_240 | _perr_way_p_in_1_1_241) | ((agc_tag_pe_c_3_3 & (~agc_tag_pe_c_1_1)) & (~agc_tag_pe_c_0_0)))
    perr_way_p_in_1_1 <= (_perr_way_p_in_1_1_242 | ((agc_tag_pe_c_2_2 & (~agc_tag_pe_c_1_1)) & (~agc_tag_pe_c_0_0)))
    _perr_way_p_in_2_2_243 = ((((agc_tag_pe_c_7_7 & (~agc_tag_pe_c_3_3)) & (~agc_tag_pe_c_2_2)) & (~agc_tag_pe_c_1_1)) & (~agc_tag_pe_c_0_0))
    _perr_way_p_in_2_2_244 = ((((agc_tag_pe_c_6_6 & (~agc_tag_pe_c_3_3)) & (~agc_tag_pe_c_2_2)) & (~agc_tag_pe_c_1_1)) & (~agc_tag_pe_c_0_0))
    _perr_way_p_in_2_2_245 = ((((agc_tag_pe_c_5_5 & (~agc_tag_pe_c_3_3)) & (~agc_tag_pe_c_2_2)) & (~agc_tag_pe_c_1_1)) & (~agc_tag_pe_c_0_0))
    _perr_way_p_in_2_2_246 = ((((agc_tag_pe_c_4_4 & (~agc_tag_pe_c_3_3)) & (~agc_tag_pe_c_2_2)) & (~agc_tag_pe_c_1_1)) & (~agc_tag_pe_c_0_0))
    perr_way_p_in_2_2 <= (((_perr_way_p_in_2_2_243 | _perr_way_p_in_2_2_244) | _perr_way_p_in_2_2_245) | _perr_way_p_in_2_2_246)
    perr_way_p_in <= cat(perr_way_p_in_2_2, perr_way_p_in_1_1, perr_way_p_in_0_0)
    excp_tid_d_in_0_0 <= (((thr1_way_write_en | thr3_way_write_en) | thr5_way_write_en) | thr7_way_write_en)
    excp_tid_d_in_1_1 <= (((thr2_way_write_en | thr3_way_write_en) | thr6_way_write_en) | thr7_way_write_en)
    excp_tid_d_in_2_2 <= (((thr4_way_write_en | thr5_way_write_en) | thr6_way_write_en) | thr7_way_write_en)
    excp_tid_d_in <= cat(excp_tid_d_in_2_2, excp_tid_d_in_1_1, excp_tid_d_in_0_0)
    reset_invalidation_req_0_0 <= (((agc_fetch_v_int_c & curr_fetch_thr_c[0]) & (~tsm_thr0_no_new_miss)) | tlu_flush_ifu_f[0])
    reset_invalidation_req_1_1 <= (((agc_fetch_v_int_c & curr_fetch_thr_c[1]) & (~tsm_thr1_no_new_miss)) | tlu_flush_ifu_f[1])
    reset_invalidation_req_2_2 <= (((agc_fetch_v_int_c & curr_fetch_thr_c[2]) & (~tsm_thr2_no_new_miss)) | tlu_flush_ifu_f[2])
    reset_invalidation_req_3_3 <= (((agc_fetch_v_int_c & curr_fetch_thr_c[3]) & (~tsm_thr3_no_new_miss)) | tlu_flush_ifu_f[3])
    reset_invalidation_req_4_4 <= (((agc_fetch_v_int_c & curr_fetch_thr_c[4]) & (~tsm_thr4_no_new_miss)) | tlu_flush_ifu_f[4])
    reset_invalidation_req_5_5 <= (((agc_fetch_v_int_c & curr_fetch_thr_c[5]) & (~tsm_thr5_no_new_miss)) | tlu_flush_ifu_f[5])
    reset_invalidation_req_6_6 <= (((agc_fetch_v_int_c & curr_fetch_thr_c[6]) & (~tsm_thr6_no_new_miss)) | tlu_flush_ifu_f[6])
    reset_invalidation_req_7_7 <= (((agc_fetch_v_int_c & curr_fetch_thr_c[7]) & (~tsm_thr7_no_new_miss)) | tlu_flush_ifu_f[7])
    reset_invalidation_req <= cat(
      reset_invalidation_req_7_7, reset_invalidation_req_6_6, reset_invalidation_req_5_5,
      reset_invalidation_req_4_4, reset_invalidation_req_3_3, reset_invalidation_req_2_2,
      reset_invalidation_req_1_1, reset_invalidation_req_0_0
    )
    new_invalidation_req_0_0 <= (tlu_ifu_invalidate[0] & trap_thread_g0_0_0)
    new_invalidation_req_1_1 <= (tlu_ifu_invalidate[0] & trap_thread_g0_1_1)
    new_invalidation_req_2_2 <= (tlu_ifu_invalidate[0] & trap_thread_g0_2_2)
    new_invalidation_req_3_3 <= (tlu_ifu_invalidate[0] & trap_thread_g0_3_3)
    new_invalidation_req_4_4 <= (tlu_ifu_invalidate[1] & trap_thread_g1_0_0)
    new_invalidation_req_5_5 <= (tlu_ifu_invalidate[1] & trap_thread_g1_1_1)
    new_invalidation_req_6_6 <= (tlu_ifu_invalidate[1] & trap_thread_g1_2_2)
    new_invalidation_req_7_7 <= (tlu_ifu_invalidate[1] & trap_thread_g1_3_3)
    new_invalidation_req <= cat(
      new_invalidation_req_7_7, new_invalidation_req_6_6, new_invalidation_req_5_5,
      new_invalidation_req_4_4, new_invalidation_req_3_3, new_invalidation_req_2_2,
      new_invalidation_req_1_1, new_invalidation_req_0_0
    )
    set_invalidation_req_0_0 <= (new_invalidation_req_0_0 | ((invalidation_req_c & curr_fetch_thr_c[0]) & tsm_thr0_no_new_miss))
    set_invalidation_req_1_1 <= (new_invalidation_req_1_1 | ((invalidation_req_c & curr_fetch_thr_c[1]) & tsm_thr1_no_new_miss))
    set_invalidation_req_2_2 <= (new_invalidation_req_2_2 | ((invalidation_req_c & curr_fetch_thr_c[2]) & tsm_thr2_no_new_miss))
    set_invalidation_req_3_3 <= (new_invalidation_req_3_3 | ((invalidation_req_c & curr_fetch_thr_c[3]) & tsm_thr3_no_new_miss))
    set_invalidation_req_4_4 <= (new_invalidation_req_4_4 | ((invalidation_req_c & curr_fetch_thr_c[4]) & tsm_thr4_no_new_miss))
    set_invalidation_req_5_5 <= (new_invalidation_req_5_5 | ((invalidation_req_c & curr_fetch_thr_c[5]) & tsm_thr5_no_new_miss))
    set_invalidation_req_6_6 <= (new_invalidation_req_6_6 | ((invalidation_req_c & curr_fetch_thr_c[6]) & tsm_thr6_no_new_miss))
    set_invalidation_req_7_7 <= (new_invalidation_req_7_7 | ((invalidation_req_c & curr_fetch_thr_c[7]) & tsm_thr7_no_new_miss))
    set_invalidation_req <= cat(
      set_invalidation_req_7_7, set_invalidation_req_6_6, set_invalidation_req_5_5,
      set_invalidation_req_4_4, set_invalidation_req_3_3, set_invalidation_req_2_2,
      set_invalidation_req_1_1, set_invalidation_req_0_0
    )
    next_invalidation_req_0_0 <= (set_invalidation_req_0_0 | (invalidation_req_ff[0] & (~reset_invalidation_req_0_0)))
    next_invalidation_req_1_1 <= (set_invalidation_req_1_1 | (invalidation_req_ff[1] & (~reset_invalidation_req_1_1)))
    next_invalidation_req_2_2 <= (set_invalidation_req_2_2 | (invalidation_req_ff[2] & (~reset_invalidation_req_2_2)))
    next_invalidation_req_3_3 <= (set_invalidation_req_3_3 | (invalidation_req_ff[3] & (~reset_invalidation_req_3_3)))
    next_invalidation_req_4_4 <= (set_invalidation_req_4_4 | (invalidation_req_ff[4] & (~reset_invalidation_req_4_4)))
    next_invalidation_req_5_5 <= (set_invalidation_req_5_5 | (invalidation_req_ff[5] & (~reset_invalidation_req_5_5)))
    next_invalidation_req_6_6 <= (set_invalidation_req_6_6 | (invalidation_req_ff[6] & (~reset_invalidation_req_6_6)))
    next_invalidation_req_7_7 <= (set_invalidation_req_7_7 | (invalidation_req_ff[7] & (~reset_invalidation_req_7_7)))
    next_invalidation_req <= cat(
      next_invalidation_req_7_7, next_invalidation_req_6_6, next_invalidation_req_5_5,
      next_invalidation_req_4_4, next_invalidation_req_3_3, next_invalidation_req_2_2,
      next_invalidation_req_1_1, next_invalidation_req_0_0
    )
    _ifu_ibuffer_write_c_0_0_247 = (((ftu_instr_valid_c_0_0 | ftu_instr_valid_c_1_1) | ftu_instr_valid_c_2_2) | ftu_instr_valid_c_3_3)
    ifu_ibuffer_write_c_0_0 <= ((ftu_fetch_thr_c_0_0 & (_ifu_ibuffer_write_c_0_0_247 | ftu_exception_valid_c)) & (~ftu_ibu_redirect_bf_0_0))
    ifu_ibuffer_write_c_1_1 <= ((ftu_fetch_thr_c_1_1 & (_ifu_ibuffer_write_c_0_0_247 | ftu_exception_valid_c)) & (~ftu_ibu_redirect_bf_1_1))
    ifu_ibuffer_write_c_2_2 <= ((ftu_fetch_thr_c_2_2 & (_ifu_ibuffer_write_c_0_0_247 | ftu_exception_valid_c)) & (~ftu_ibu_redirect_bf_2_2))
    ifu_ibuffer_write_c_3_3 <= ((ftu_fetch_thr_c_3_3 & (_ifu_ibuffer_write_c_0_0_247 | ftu_exception_valid_c)) & (~ftu_ibu_redirect_bf_3_3))
    ifu_ibuffer_write_c_4_4 <= ((ftu_fetch_thr_c_4_4 & (_ifu_ibuffer_write_c_0_0_247 | ftu_exception_valid_c)) & (~ftu_ibu_redirect_bf_4_4))
    ifu_ibuffer_write_c_5_5 <= ((ftu_fetch_thr_c_5_5 & (_ifu_ibuffer_write_c_0_0_247 | ftu_exception_valid_c)) & (~ftu_ibu_redirect_bf_5_5))
    ifu_ibuffer_write_c_6_6 <= ((ftu_fetch_thr_c_6_6 & (_ifu_ibuffer_write_c_0_0_247 | ftu_exception_valid_c)) & (~ftu_ibu_redirect_bf_6_6))
    ifu_ibuffer_write_c_7_7 <= ((ftu_fetch_thr_c_7_7 & (_ifu_ibuffer_write_c_0_0_247 | ftu_exception_valid_c)) & (~ftu_ibu_redirect_bf_7_7))
    ifu_ibuffer_write_c <= cat(
      ifu_ibuffer_write_c_7_7, ifu_ibuffer_write_c_6_6, ifu_ibuffer_write_c_5_5,
      ifu_ibuffer_write_c_4_4, ifu_ibuffer_write_c_3_3, ifu_ibuffer_write_c_2_2,
      ifu_ibuffer_write_c_1_1, ifu_ibuffer_write_c_0_0
    )
  end
end
