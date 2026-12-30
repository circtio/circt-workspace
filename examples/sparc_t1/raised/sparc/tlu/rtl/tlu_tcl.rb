# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: tlu_tcl.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/sparc/tlu/rtl/tlu_tcl.v:32 (fixed configuration)
class TluTcl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_tcl"
  end

  output :tlu_ifu_trappc_vld_w1
  output :tlu_ifu_trapnpc_vld_w1
  output :tlu_ifu_trap_tid_w1, width: 2
  output :tlu_trap_hpstate_enb
  output :tsa_wr_tpl, width: 3
  output :tsa_rd_tid, width: 2
  output :tsa_rd_tpl, width: 3
  output :tsa_rd_en
  output :tsa_wr_tid, width: 2
  output :tsa_wr_vld, width: 2
  output :tsa_rd_vld_e
  output :tlu_lsu_tl_zero, width: 4
  output :tlu_restore_pc_sel_w1
  output :tlu_early_flush_pipe_w
  output :tlu_early_flush_pipe2_w
  output :tlu_exu_early_flush_pipe_w
  output :tlu_agp_tid_w2, width: 2
  output :tsa_tstate_en
  output :tsa_ttype_en
  output :tlu_tl_gt_0_w2
  output :tlu_exu_agp_tid, width: 2
  output :tlu_true_pc_sel_w, width: 3
  output :tlu_tick_en_l
  output :tlu_tickcmp_en_l, width: 4
  output :tlu_stickcmp_en_l, width: 4
  output :tlu_local_flush_w
  output :tlu_tba_en_l, width: 4
  output :tlu_thrd_wsel_w2, width: 4
  output :tlu_thread_wsel_g, width: 4
  output :tlu_final_ttype_w2, width: 9
  output :tlu_thread_inst_vld_g, width: 4
  output :tlu_update_pc_l_w, width: 4
  output :tlu_htickcmp_en_l, width: 4
  output :tsa_pc_en
  output :tsa_npc_en
  input :tlu_hyperv_rdpr_sel, width: 5
  output :tlu_wsr_inst_nq_g
  output :tlu_exu_priv_trap_m
  output :tlu_ibrkpt_trap_w2
  output :tlu_full_flush_pipe_w2
  output :tlu_pstate_din_sel0, width: 2
  output :tlu_pstate_din_sel1, width: 2
  output :tlu_pstate_din_sel2, width: 2
  output :tlu_pstate_din_sel3, width: 2
  output :tlu_update_pstate_l_w2, width: 4
  output :tlu_trp_lvl, width: 3
  output :tlu_pil, width: 4
  output :tlu_wr_tsa_inst_w2
  output :tlu_trap_cwp_en, width: 4
  output :tlu_exu_cwp_retry_m
  output :tlu_exu_cwpccr_update_m
  output :tlu_lsu_priv_trap_m
  output :tlu_lsu_asi_update_m
  output :tlu_lsu_tid_m, width: 2
  output :tlu_pc_mxsel_w2, width: 3
  output :tlu_select_tba_w2
  output :tdp_select_tba_w2
  output :tlu_set_sftint_l_g
  output :tlu_clr_sftint_l_g
  output :tlu_wr_sftint_l_g
  output :tlu_sftint_mx_sel, width: 4
  output :tlu_itag_acc_sel_g
  output :tlu_sftint_en_l_g, width: 4
  output :tlu_sftint_penc_sel, width: 4
  output :tlu_sftint_vld, width: 4
  output :tlu_int_tid_m, width: 2
  output :tlu_tickcmp_sel, width: 4
  output :tlu_incr_tick, width: 2
  output :immu_sfsr_trp_wr, width: 4
  output :tlu_select_redmode
  output :tlu_isfsr_din_g, width: 24
  output :tlu_tick_npt
  output :tlu_thrd_rsel_e, width: 4
  output :tlu_inst_vld_nq_m
  output :tlu_pic_cnt_en_m
  output :tlu_rdpr_mx1_sel, width: 3
  output :tlu_rdpr_mx2_sel, width: 3
  output :tlu_rdpr_mx3_sel, width: 2
  output :tlu_rdpr_mx4_sel, width: 2
  output :tlu_rdpr_mx5_sel, width: 3
  output :tlu_rdpr_mx6_sel, width: 3
  output :tlu_rdpr_mx7_sel, width: 4
  output :tlu_lsu_pstate_am, width: 4
  output :tlu_lsu_redmode_rst_d1, width: 4
  output :lsu_tlu_rsr_data_mod_e, width: 8
  output :tlu_addr_msk_g
  output :tlu_dnrtry0_inst_g
  output :tlu_dnrtry1_inst_g
  output :tlu_dnrtry2_inst_g
  output :tlu_dnrtry3_inst_g
  output :tlu_thrd_traps_w2, width: 4
  output :tlu_tick_ctl_din
  output :tsa_htstate_en
  output :tlu_por_rstint_g, width: 4
  output :tlu_hintp_vld, width: 4
  output :tlu_rerr_vld, width: 4
  output :tlu_final_offset_w1, width: 9
  output :so
  output :tlu_sscan_tcl_data, width: 3
  output :tlu_rst
  input :ifu_tlu_sraddr_d, width: 7
  input :ifu_tlu_rsr_inst_d
  input :lsu_tlu_early_flush_w
  input :ifu_tlu_pc_oor_e
  input :tlu_wsr_data_b63_w
  input :tlu_wsr_data_w, width: 4
  input :lsu_tlu_ttype_m2, width: 9
  input :ifu_tlu_flush_fd_w
  input :lsu_tlu_ttype_vld_m2
  input :ifu_tlu_done_inst_d
  input :ifu_tlu_retry_inst_d
  input :ifu_tlu_ttype_m, width: 9
  input :ifu_tlu_ttype_vld_m
  input :exu_tlu_ttype_m, width: 9
  input :exu_tlu_ttype_vld_m
  input :exu_tlu_spill
  input :exu_tlu_spill_other
  input :exu_tlu_spill_wtype, width: 3
  input :exu_tlu_va_oor_m
  input :exu_tlu_spill_tid, width: 2
  input :ifu_tlu_sir_inst_m
  input :ifu_tlu_inst_vld_m
  input :ifu_tlu_thrid_d, width: 2
  input :tlu_tckctr_in, width: 2
  input :ifu_tlu_immu_miss_m
  input :exu_tlu_va_oor_jl_ret_m
  input :ifu_tlu_trap_m
  input :lsu_tlu_wsr_inst_e
  input :exu_tlu_cwp_cmplt
  input :exu_tlu_cwp_retry
  input :exu_tlu_cwp_cmplt_tid, width: 2
  input :exu_tlu_ue_trap_m
  input :ifu_tlu_rstint_m
  input :ifu_tlu_hwint_m
  input :ifu_tlu_swint_m
  input :pich_wrap_flg, width: 4
  input :tlu_pic_wrap_e
  input :pich_onebelow_flg, width: 4
  input :pich_twobelow_flg, width: 4
  input :pib_picl_wrap, width: 4
  output :pib_pich_wrap, width: 4
  output :tlu_tcc_inst_w
  input :int_tlu_rstid_m, width: 6
  input :tlu_int_pstate_ie, width: 4
  input :tlu_int_redmode, width: 4
  output :ifu_npc_w, width: 49
  input :tlu_pcr_ut, width: 4
  input :tlu_sftint_id, width: 4
  input :lsu_tlu_async_ttype_vld_g
  input :lsu_tlu_defr_trp_taken_g
  input :tlu_pcr_st, width: 4
  input :lsu_tlu_misalign_addr_ldst_atm_m
  input :exu_tlu_misalign_addr_jmpl_rtn_m
  input :lsu_tlu_async_tid_g, width: 2
  input :lsu_tlu_priv_action_g
  input :lsu_tlu_async_ttype_g, width: 7
  input :lsu_tlu_wtchpt_trp_g
  input :ifu_tlu_priv_violtn_m
  input :ifu_lsu_memref_d
  input :tlu_pstate_priv, width: 4
  input :tlu_isfsr_flt_vld, width: 4
  input :tlu_pstate_am, width: 4
  input :ffu_tlu_trap_ieee754
  input :ffu_tlu_trap_other
  input :ffu_tlu_trap_ue
  input :ffu_ifu_tid_w2, width: 2
  input :ffu_tlu_ill_inst_m
  input :ifu_tlu_npc_m, width: 49
  input :lsu_tlu_rsr_data_e, width: 8
  input :lsu_tlu_squash_va_oor_m
  input :spu_tlu_rsrv_illgl_m
  input :tlu_hpstate_priv, width: 4
  input :tlu_htstate_rw_d
  input :tlu_htstate_rw_g
  input :tlu_cwp_no_change_m
  input :tlu_hscpd_dacc_excpt_m
  input :tlu_htickcmp_rw_e
  input :tlu_gl_rw_m
  input :tlu_hpstate_enb, width: 4
  input :tlu_cpu_mondo_cmp, width: 4
  input :tlu_dev_mondo_cmp, width: 4
  input :tlu_resum_err_cmp, width: 4
  input :tlu_hintp, width: 4
  input :tlu_hpstate_tlz, width: 4
  input :tlu_qtail_dacc_excpt_m
  input :pib_priv_act_trap_m, width: 4
  input :rclk
  input :arst_l
  input :grst_l
  input :si
  input :se
  input :rst_tri_en
  input :ctu_sscan_tid, width: 4

  wire :local_rst
  wire :local_rst_l
  wire :tlu_rst_l
  wire :tlu_exu_tid_m, width: 2
  wire :pstate_rmode, width: 4
  wire :local_select_tba_w2
  wire :select_tba_element_w2, width: 2
  wire :local_early_flush_pipe_w
  wire :local_early_flush_pipe2_w
  wire :local_early_flush_pipe3_w
  wire :local_early_flush_pipe4_w
  wire :lsu_ttype_vld_w
  wire :lsu_ttype_vld_w2
  wire :tlu_flush_all_w
  wire :tlu_ifu_flush_pipe_w
  wire :tlu_flush_pipe_w
  wire :tlu_flush_all_w2
  wire :tlu_self_boot_rst_g
  wire :tlu_self_boot_rst_w2
  wire :dnrtry_inst_g
  wire :dnrtry0_inst_g
  wire :dnrtry1_inst_g
  wire :dnrtry2_inst_g
  wire :dnrtry3_inst_g
  wire :dnrtry_inst_w2, width: 4
  wire :thrd0_traps
  wire :thrd1_traps
  wire :thrd2_traps
  wire :thrd3_traps
  wire :trp_lvl0, width: 3
  wire :trp_lvl0_new, width: 3
  wire :trp_lvl1, width: 3
  wire :trp_lvl1_new, width: 3
  wire :trp_lvl2, width: 3
  wire :trp_lvl2_new, width: 3
  wire :trp_lvl3, width: 3
  wire :trp_lvl3_new, width: 3
  wire :tl0_en
  wire :tl0_gt_0
  wire :tl1_en
  wire :tl1_gt_0
  wire :tl2_en
  wire :tl2_gt_0
  wire :tl3_en
  wire :tl3_gt_0
  wire :agp_tid_g, width: 2
  wire :agp_tid_w2, width: 2
  wire :agp_tid_w3, width: 2
  wire :pich_wrap_flg_m
  wire :tlu_pich_wrap_flg_m
  wire :tlu_picl_wrap_flg_m
  wire :pic_cnt_en, width: 4
  wire :pic_cnt_en_e
  wire :pic_cnt_en_m
  wire :pic_cnt_en_w
  wire :pic_cnt_en_w2
  wire :tlz_thread_set, width: 4
  wire :tlz_thread_data, width: 4
  wire :tlz_thread, width: 4
  wire :tlz_trap_m, width: 4
  wire :tlz_exu_trap_m, width: 4
  wire :tlz_trap_nq_g, width: 4
  wire :tlz_trap_g, width: 4
  wire :ifu_thrd_flush_w, width: 4
  wire :tlu_none_priv, width: 4
  wire :cpu_mondo_trap_g
  wire :dev_mondo_trap_g
  wire :cpu_mondo_trap_w2
  wire :dev_mondo_trap_w2
  wire :tlu_cpu_mondo_trap, width: 4
  wire :tlu_dev_mondo_trap, width: 4
  wire :tlu_resum_err_trap, width: 4
  wire :tlu_hyper_lite, width: 4
  wire :local_rdpr_mx6_sel, width: 4
  wire :local_rdpr_mx5_sel, width: 4
  wire :local_rdpr_mx4_sel, width: 3
  wire :local_rdpr_mx3_sel, width: 3
  wire :local_rdpr_mx2_sel, width: 4
  wire :local_rdpr_mx1_sel, width: 4
  wire :tlu_none_priv_m
  wire :ibrkpt_trap_m
  wire :ibrkpt_trap_g
  wire :ibrkpt_trap_w2
  wire :va_oor_jl_ret_g
  wire :done_inst_m_tmp
  wire :retry_inst_m_tmp
  wire :done_inst_w2
  wire :retry_inst_w2
  wire :true_pc_sel_m, width: 3
  wire :true_pc_sel_w, width: 3
  wire :done_inst_e
  wire :retry_inst_e
  wire :done_inst_m
  wire :retry_inst_m
  wire :exu_done_inst_m
  wire :exu_retry_inst_m
  wire :done_inst_g
  wire :retry_inst_g
  wire :thrid_d, width: 2
  wire :thrid_e, width: 2
  wire :thrid_m, width: 2
  wire :thrid_g, width: 2
  wire :thrid_w2, width: 2
  wire :thread0_wtrp_w2
  wire :thread1_wtrp_w2
  wire :thread2_wtrp_w2
  wire :thread3_wtrp_w2
  wire :thread0_wsel_g
  wire :thread1_wsel_g
  wire :thread2_wsel_g
  wire :thread3_wsel_g
  wire :thread0_wsel_w2
  wire :thread1_wsel_w2
  wire :thread2_wsel_w2
  wire :thread3_wsel_w2
  wire :thread0_rsel_dec_g
  wire :thread1_rsel_dec_g
  wire :thread2_rsel_dec_g
  wire :thread3_rsel_dec_g
  wire :thread0_rsel_d
  wire :thread1_rsel_d
  wire :thread2_rsel_d
  wire :thread3_rsel_d
  wire :thread0_rsel_m
  wire :thread1_rsel_m
  wire :thread2_rsel_m
  wire :thread3_rsel_m
  wire :thread0_stg_m
  wire :thread1_stg_m
  wire :thread2_stg_m
  wire :thread3_stg_m
  wire :thread0_stg_m_buf
  wire :thread1_stg_m_buf
  wire :thread2_stg_m_buf
  wire :thread3_stg_m_buf
  wire :thread0_rsel_g
  wire :thread1_rsel_g
  wire :thread2_rsel_g
  wire :thread3_rsel_g
  wire :thread0_rsel_e
  wire :thread1_rsel_e
  wire :thread2_rsel_e
  wire :thread3_rsel_e
  wire :inst_vld_w2
  wire :inst_vld_g
  wire :inst_vld_m
  wire :inst_vld_nf_g
  wire :thread_inst_vld_g, width: 4
  wire :thread_inst_vld_w2, width: 4
  wire :exu_ttype_vld_g
  wire :ifu_ttype_vld_g
  wire :exu_ue_trap_g
  wire :exu_ttype_g, width: 9
  wire :ifu_ttype_tmp_g, width: 9
  wire :ifu_ttype_g, width: 9
  wire :exu_spill_ttype, width: 9
  wire :spu_ill_inst_m
  wire :spu_ill_inst_uf_g
  wire :spu_ill_inst_g
  wire :pib_priv_act_trap_g
  wire :pib_priv_act_trap_uf_g
  wire :pib_priv_act_early_trap_m
  wire :ffu_ill_inst_uf_g
  wire :ffu_ill_inst_g
  wire :ffu_higher_pri_g
  wire :exu_higher_pri_g
  wire :lsu_defr_trap_g
  wire :lsu_defr_trap_w2
  wire :local_lsu_async_ttype_vld_w
  wire :lsu_defr_trp_taken_w2, width: 4
  wire :htrap_ill_inst_m
  wire :htrap_ill_inst_uf_g
  wire :htrap_ill_inst_g
  wire :sraddr, width: 7
  wire :sraddr2, width: 7
  wire :asr_hyperp
  wire :asr_priv
  wire :tpc_rw_d
  wire :tnpc_rw_d
  wire :tstate_rw_d
  wire :ttype_rw_d
  wire :tick_rw_d
  wire :tickcmp_rw_d
  wire :tick_npriv_r_d
  wire :pcr_rsr_d
  wire :pic_rsr_d
  wire :pcr_rsr_e
  wire :pic_rsr_e
  wire :tlu_gl_rw_g
  wire :maxtl_wr_sel
  wire :maxstl_wr_sel, width: 4
  wire :wsr_trp_lvl0_data_w, width: 3
  wire :wsr_trp_lvl1_data_w, width: 3
  wire :wsr_trp_lvl2_data_w, width: 3
  wire :wsr_trp_lvl3_data_w, width: 3
  wire :wsr_trp_lvl0_data_w2, width: 3
  wire :wsr_trp_lvl1_data_w2, width: 3
  wire :wsr_trp_lvl2_data_w2, width: 3
  wire :wsr_trp_lvl3_data_w2, width: 3
  wire :stick_rw_d
  wire :stickcmp_rw_d
  wire :stickcmp_rw_e
  wire :stickcmp_rw_m
  wire :stickcmp_rw_g
  wire :tba_rw_d
  wire :pstate_rw_d
  wire :pil_rw_d
  wire :tl_rw_d
  wire :tsa_wr_tid_sel_g
  wire :tsa_wr_tid_sel_tim_g
  wire :tsa_wr_tid_sel_w2
  wire :immu_miss_g
  wire :trap_taken_g
  wire :trap_taken_w2
  wire :trap_tid_g, width: 2
  wire :pend_trap_tid_g, width: 2
  wire :pend_trap_tid_w2, width: 2
  wire :final_ttype_w2, width: 9
  wire :tba_ttype_w1, width: 9
  wire :final_offset_w1, width: 9
  wire :tsa_rd_vld
  wire :sscan_tid_sel, width: 4
  wire :tcl_sscan_test_data, width: 3
  wire :tba_ttype_sel_w2
  wire :final_ttype_sel_g, width: 4
  wire :final_ttype_sel_w2, width: 4
  wire :final_offset_en_g, width: 2
  wire :final_offset_en_w1, width: 2
  wire :final_offset_sel_w1, width: 3
  wire :restore_pc_sel_g
  wire :restore_pc_sel_w1
  wire :priority_trap_sel0
  wire :priority_trap_sel1
  wire :priority_trap_sel2
  wire :sync_trap_taken_g
  wire :sync_trap_taken_w2
  wire :sync_trap_taken_m
  wire :ifu_ttype_early_vld_m
  wire :fp_trap_thrd0
  wire :fp_trap_thrd1
  wire :fp_trap_thrd2
  wire :fp_trap_thrd3
  wire :ffu_async_ttype, width: 9
  wire :spill_thrd0
  wire :spill_thrd1
  wire :spill_thrd2
  wire :spill_thrd3
  wire :trap_cwp_enb, width: 4
  wire :lsu_async_vld_en_g, width: 4
  wire :lsu_async_vld_en_w2, width: 4
  wire :dmmu_async_thrd0
  wire :dmmu_async_thrd1
  wire :dmmu_async_thrd2
  wire :dmmu_async_thrd3
  wire :dmmu_async_ttype, width: 9
  wire :pend_to_thrd0_en
  wire :pend_to_thrd1_en
  wire :pend_to_thrd2_en
  wire :pend_to_thrd3_en
  wire :pend_to_thrd0_reset
  wire :pend_to_thrd1_reset
  wire :pend_to_thrd2_reset
  wire :pend_to_thrd3_reset
  wire :tlu_pich_cnt_hld
  wire :pich_cnt_hld_rst_g, width: 4
  wire :pich_cnt_hld_rst_w2, width: 4
  wire :pend_pich_cnt_hld, width: 4
  wire :pend_pich_cnt_hld_q, width: 4
  wire :pend_pich_cnt_hld_noqual, width: 4
  wire :pend_pich_cnt_hld_early, width: 4
  wire :pend_pich_cnt_adj, width: 4
  wire :cwp_en_thrd_reset, width: 4
  wire :pend_ttype0, width: 9
  wire :pend_ttype1, width: 9
  wire :pend_ttype2, width: 9
  wire :pend_ttype3, width: 9
  wire :pending_trap0
  wire :pending_trap1
  wire :pending_trap2
  wire :pending_trap3
  wire :pending_ttype0, width: 9
  wire :pending_ttype1, width: 9
  wire :pending_ttype2, width: 9
  wire :pending_ttype3, width: 9
  wire :pending_ttype, width: 9
  wire :pending_ttype_w2, width: 9
  wire :agp_tid_sel
  wire :update_pstate_w2, width: 4
  wire :thrd0_traps_w2
  wire :thrd1_traps_w2
  wire :thrd2_traps_w2
  wire :thrd3_traps_w2
  wire :ifu_ttype_vld_tmp_g
  wire :ifu_ttype_vld_m
  wire :cwp_cmplt0
  wire :cwp_cmplt1
  wire :cwp_cmplt2
  wire :cwp_cmplt3
  wire :cwp_cmplt_w2
  wire :cwp_cmplt_g
  wire :cwp_cmplt_rtry_w2
  wire :cwp_cmplt_rtry_g
  wire :cwp_fastcmplt_w2
  wire :cwp_cmplt0_pending
  wire :cwp_cmplt1_pending
  wire :cwp_cmplt2_pending
  wire :cwp_cmplt3_pending
  wire :cwp_retry0
  wire :cwp_retry1
  wire :cwp_retry2
  wire :cwp_retry3
  wire :pending_thrd0_event_taken
  wire :pending_thrd1_event_taken
  wire :pending_thrd2_event_taken
  wire :pending_thrd3_event_taken
  wire :cwp_fastcmplt_m
  wire :cwp_fastcmplt_uq_g
  wire :cwp_fastcmplt_g
  wire :pending_dntry0_taken
  wire :pending_dntry1_taken
  wire :pending_dntry2_taken
  wire :pending_dntry3_taken
  wire :rstint_g
  wire :hwint_g
  wire :swint_g
  wire :early_ttype_sel, width: 3
  wire :rst_ttype_sel, width: 2
  wire :rst_hwint_sel_w2
  wire :rst_hwdr_ttype_sel_w2
  wire :onehot_pending_ttype_sel
  wire :early_priv_traps_g
  wire :exu_hyper_traps_g
  wire :exu_pib_priv_act_trap_m
  wire :pib_wrap_m, width: 4
  wire :pib_pich_wrap_m, width: 4
  wire :pib_wrap_trap_nq_g
  wire :pib_wrap_trap_g
  wire :pib_wrap_trap_m
  wire :pib_trap_en, width: 4
  wire :picl_wrap_pend, width: 4
  wire :ifu_rstint_m
  wire :ifu_hwint_m
  wire :ifu_swint_m
  wire :sftint_penc_update
  wire :sftint_user_update_g
  wire :sftint_user_update_w2
  wire :penc_sel_user_update
  wire :rstid_g, width: 6
  wire :trp_lvl0_incr_w2
  wire :trp_lvl1_incr_w2
  wire :trp_lvl2_incr_w2
  wire :trp_lvl3_incr_w2
  wire :rstint_taken
  wire :hwint_taken
  wire :swint_taken
  wire :sirint_taken
  wire :sftint_penc_thrd, width: 3
  wire :por_rstint_g
  wire :xir_rstint_g
  wire :por_rstint0_g
  wire :por_rstint1_g
  wire :por_rstint2_g
  wire :por_rstint3_g
  wire :por_rstint_w2
  wire :por_rstint0_w2
  wire :por_rstint1_w2
  wire :por_rstint2_w2
  wire :por_rstint3_w2
  wire :trp_lvl0_at_maxtl
  wire :trp_lvl1_at_maxtl
  wire :trp_lvl2_at_maxtl
  wire :trp_lvl3_at_maxtl
  wire :internal_wdr
  wire :internal_wdr_trap, width: 4
  wire :pil_cmp_en, width: 4
  wire :sftint_only_vld, width: 4
  wire :tlu_int_sftint_pend, width: 4
  wire :sftint_pend_wait, width: 4
  wire :sftint_wait_rst, width: 4
  wire :true_pil0, width: 4
  wire :true_pil1, width: 4
  wire :true_pil2, width: 4
  wire :true_pil3, width: 4
  wire :pil0_en
  wire :pil1_en
  wire :pil2_en
  wire :pil3_en
  wire :set_sftint_d
  wire :clr_sftint_d
  wire :sftint_rg_rw_d
  wire :final_swint_id_w2, width: 7
  wire :wrap_tlz_ttype, width: 7
  wire :sftint0_id, width: 4
  wire :sftint1_id, width: 4
  wire :sftint2_id, width: 4
  wire :sftint3_id, width: 4
  wire :sftint_id_w2, width: 4
  wire :done_inst_g_tmp
  wire :retry_inst_g_tmp
  wire :immu_va_oor_brnchetc_m
  wire :pstate_am
  wire :memref_e
  wire :memref_m
  wire :isfsr_ftype_sel, width: 3
  wire :isfsr_ftype_m, width: 7
  wire :isfsr_ftype_g, width: 7
  wire :isfsr_flt_vld_m
  wire :isfsr_flt_vld_g
  wire :isfsr_trp_wr_m
  wire :isfsr_trp_wr_g
  wire :itag_acc_sel_g
  wire :dmmu_va_oor_m
  wire :dmmu_va_oor_g
  wire :isfsr_ctxt_g, width: 2
  wire :tick_en, width: 4
  wire :local_sync_trap_m
  wire :local_sync_trap_g
  wire :dside_sync_trap_g
  wire :early_dside_trap_g
  wire :true_hscpd_dacc_excpt_m
  wire :true_qtail_dacc_excpt_m
  wire :local_sync_ttype_g, width: 9
  wire :local_higher_ttype_flg
  wire :early_sync_ttype_g, width: 9
  wire :early_sync_ttype_w2, width: 9
  wire :adj_lsu_ttype_w2, width: 9
  wire :lsu_tlu_ttype_w2, width: 9
  wire :rst_hwint_ttype_g, width: 7
  wire :rst_hwint_ttype_w2, width: 7
  wire :rst_ttype_w2, width: 7
  wire :rst_hwdr_ttype_w2, width: 7
  wire :early_ttype_g, width: 9
  wire :trp_lvl0_at_maxtlless1
  wire :trp_lvl1_at_maxtlless1
  wire :trp_lvl2_at_maxtlless1
  wire :trp_lvl3_at_maxtlless1
  wire :trp_lvl_at_maxtlless1
  wire :tpl_maxless1, width: 4
  wire :redmode_insertion
  wire :redmode_insertion_w2
  wire :tlu_lsu_redmode_rst, width: 4
  wire :trap_to_redmode
  wire :pending_thrd_event_taken
  wire :thrd_rsel_g, width: 3
  wire :thrd_rsel_w2, width: 3
  wire :va_oor_inst_acc_excp_g
  wire :va_oor_data_acc_excp_g
  wire :va_oor_data_acc_excp_w2
  wire :sir_inst_g
  wire :pending_trap_sel, width: 4
  wire :reset_sel_g
  wire :reset_sel_w2
  wire :reset_id_g, width: 3
  wire :tick_npt0
  wire :tick_npt1
  wire :tick_npt2
  wire :tick_npt3
  wire :tick_ctl_din
  wire :tick_npt_priv_act_g
  wire :tick_npt_priv_act_m
  wire :exu_tick_npt_priv_act_m
  wire :true_trap_tid_g, width: 2
  wire :early_trap_tid_g, width: 2
  wire :true_trap_tid_w2, width: 2
  wire :trp_lvl_zero
  wire :misalign_addr_jmpl_rtn_g
  wire :misalign_addr_ldst_atm_g
  wire :tt_init_en
  wire :tt_init_rst, width: 4
  wire :tt_unwritten, width: 4
  wire :ttype_written
  wire :ttype_unwritten_sel
  wire :reset_d1
  wire :thread_tl_zero
  wire :isfsr_asi_g, width: 8
  wire :thread_tl_zero_m
  wire :thread_tl_zero_g
  wire :tlu_trap_to_hyper_g
  wire :tlu_trap_to_hyper_w2
  wire :hyper_wdr_early_trap_g
  wire :hyper_wdr_early_trap_w2
  wire :hyper_wdr_trap_w2
  wire :tlu_priv_traps_w2
  wire :tlu_early_priv_element_g, width: 3
  wire :tlu_early_priv_element_w2, width: 3
  wire :trp_lvl_gte_maxstl, width: 4
  wire :trp_lvl_at_maxstl, width: 4
  wire :tpc_rw_e
  wire :tpc_rw_m
  wire :tpc_rw_g
  wire :tpc_rw_w2
  wire :tnpc_rw_e
  wire :tnpc_rw_m
  wire :tnpc_rw_g
  wire :tnpc_rw_w2
  wire :tstate_rw_e
  wire :tstate_rw_m
  wire :tstate_rw_g
  wire :tstate_rw_w2
  wire :ttype_rw_e
  wire :ttype_rw_m
  wire :ttype_rw_g
  wire :ttype_rw_w2
  wire :htstate_rw_w2
  wire :tick_rw_e
  wire :tick_rw_m
  wire :tick_rw_g
  wire :tick_npriv_r_e
  wire :tick_npriv_r_m
  wire :tick_npriv_r_g
  wire :tickcmp_rw_e
  wire :tickcmp_rw_m
  wire :tickcmp_rw_g
  wire :tba_rw_e
  wire :tba_rw_m
  wire :tba_rw_g
  wire :pstate_rw_e
  wire :pstate_rw_m
  wire :pstate_rw_g
  wire :pstate_rw_w2
  wire :pil_rw_e
  wire :pil_rw_m
  wire :pil_rw_g
  wire :tl_rw_e
  wire :tl_rw_m
  wire :tl_rw_g
  wire :tl_rw_w2
  wire :htickcmp_rw_m
  wire :htickcmp_rw_g
  wire :wsr_inst_e
  wire :wsr_inst_m
  wire :wsr_inst_g_unflushed
  wire :set_sftint_e
  wire :clr_sftint_e
  wire :sftint_rg_rw_e
  wire :set_sftint_m
  wire :clr_sftint_m
  wire :sftint_rg_rw_m
  wire :set_sftint_g
  wire :clr_sftint_g
  wire :sftint_rg_rw_g
  wire :wsr_inst_g
  wire :wsr_inst_w2
  wire :inst_ifu_flush_w
  wire :inst_ifu_flush2_w
  wire :clk
  wire :tlu_pstate_priv_buf, width: 4
  wire :intrpt_taken
  wire :trap_on_dnrtry_m
  wire :pib_priv_act_trap_thrd_qual_m, width: 4
  wire :pib_priv_act_trap_thrd_hpstatepriv_qual_m, width: 4
  wire :pib_priv_act_trap_thrd_hpstatepriv_pstatepriv_m, width: 4
  wire :pib_pich_wrap_q, width: 4
  wire :pic_trap_en_e
  wire :pic_trap_en_m
  wire :tlu_pic_cnt_en_m_prequal
  wire :tckctr, width: 2
  wire :tckctr_in, width: 2
  wire :sftintctr, width: 2
  wire :sftintctr_incr, width: 2
  wire :sas_final_ttype_g, width: 9
  wire :sas_adj_lsu_ttype_m2, width: 9
  wire :sas_hwint_swint_ttype, width: 7
  wire :sas_rst_ttype_g, width: 7
  wire :dffrl_local_rst_l_si
  wire :dff_stgg_va_oor_jl_ret_g_si
  wire :dffr_va_oor_data_acc_excp_w2_si
  wire :dff_stgg_sir_g_si
  wire :dff_tlu_lsu_redmode_rst_d1_q, width: 4
  wire :dff_tlu_lsu_redmode_rst_d1_si, width: 4
  wire :dff_redmode_insertion_w2_si
  wire :dffr_ibrkpt_trap_g_si
  wire :dffr_ibrkpt_trap_w2_si
  wire :dffr_restore_pc_sel_w1_si
  wire :dff_thrd_rsel_w2_q, width: 3
  wire :dff_thrd_rsel_w2_si, width: 3
  wire :dff_stgdntry_m_din, width: 2
  wire :dff_stgdntry_m_q, width: 2
  wire :dff_stgdntry_m_si, width: 2
  wire :dffr_cwp_fastcmplt_uq_g_si
  wire :dff_true_pc_sel_w_q, width: 3
  wire :dff_true_pc_sel_w_si, width: 3
  wire :dff_ifu_npc_w_q, width: 49
  wire :dff_ifu_npc_w_si, width: 49
  wire :dff_stgdntry_g_din, width: 2
  wire :dff_stgdntry_g_q, width: 2
  wire :dff_stgdntry_g_si, width: 2
  wire :dffr_dnrtry_inst_w2_din, width: 4
  wire :dffr_dnrtry_inst_w2_q, width: 4
  wire :dffr_dnrtry_inst_w2_si, width: 4
  wire :dff_stgdntry_e_din, width: 2
  wire :dff_stgdntry_e_q, width: 2
  wire :dff_stgdntry_e_si, width: 2
  wire :dff_thrid_e_q, width: 2
  wire :dff_thrid_e_si, width: 2
  wire :dff_thrid_m_q, width: 2
  wire :dff_thrid_m_si, width: 2
  wire :dff_thrid_g_q, width: 2
  wire :dff_thrid_g_si, width: 2
  wire :dff_thread_stg_m_din, width: 4
  wire :dff_thread_stg_m_q, width: 4
  wire :dff_thread_stg_m_si, width: 4
  wire :dff_thread_rsel_g_din, width: 4
  wire :dff_thread_rsel_g_q, width: 4
  wire :dff_thread_rsel_g_si, width: 4
  wire :dff_thread_wsel_g_din, width: 4
  wire :dff_thread_wsel_g_q, width: 4
  wire :dff_thread_wsel_g_si, width: 4
  wire :dff_stgdntry_w2_din, width: 2
  wire :dff_stgdntry_w2_q, width: 2
  wire :dff_stgdntry_w2_si, width: 2
  wire :dff_stgivld_g_si
  wire :dff_stgivld_w2_si
  wire :dff_stgfcmplt_w2_si
  wire :dff_true_trap_tid_w2_q, width: 2
  wire :dff_true_trap_tid_w2_si, width: 2
  wire :dffr_local_sync_trap_g_si
  wire :dff_stgint_g_din, width: 9
  wire :dff_stgint_g_q, width: 9
  wire :dff_stgint_g_si, width: 9
  wire :dff_por_rstint_w2_si
  wire :dffr_tlu_cpu_mondo_trap_q, width: 4
  wire :dffr_tlu_cpu_mondo_trap_si, width: 4
  wire :dffr_tlu_dev_mondo_trap_q, width: 4
  wire :dffr_tlu_dev_mondo_trap_si, width: 4
  wire :dffr_tlu_resum_err_trap_q, width: 4
  wire :dffr_tlu_resum_err_trap_si, width: 4
  wire :dffr_cpu_mondo_trap_w2_si
  wire :dffr_dev_mondo_trap_w2_si
  wire :dff_stgeftt_g_din, width: 20
  wire :dff_stgeftt_g_q, width: 20
  wire :dff_stgeftt_g_si, width: 20
  wire :dffr_htrap_ill_inst_uf_g_si
  wire :dffr_spu_ill_inst_uf_g_si
  wire :dffr_picl_wrap_pend_0_din
  wire :dffr_picl_wrap_pend_0_rst
  wire :dffr_picl_wrap_pend_0_q
  wire :dffr_picl_wrap_pend_0_si
  wire :dffr_picl_wrap_pend_1_din
  wire :dffr_picl_wrap_pend_1_rst
  wire :dffr_picl_wrap_pend_1_q
  wire :dffr_picl_wrap_pend_1_si
  wire :dffr_picl_wrap_pend_2_din
  wire :dffr_picl_wrap_pend_2_rst
  wire :dffr_picl_wrap_pend_2_q
  wire :dffr_picl_wrap_pend_2_si
  wire :dffr_picl_wrap_pend_3_din
  wire :dffr_picl_wrap_pend_3_rst
  wire :dffr_picl_wrap_pend_3_q
  wire :dffr_picl_wrap_pend_3_si
  wire :dffr_pib_pich_wrap_q, width: 4
  wire :dffr_pib_pich_wrap_si, width: 4
  wire :dffr_pich_wrap_flg_m_si
  wire :dffr_tlu_pic_cnt_en_m_si
  wire :dffr_pic_trap_en_m_si
  wire :dffr_pic_cnt_en_w_si
  wire :dffr_pic_cnt_en_w2_si
  wire :dffr_tlu_tcc_inst_w_din
  wire :dffr_tlu_tcc_inst_w_si
  wire :dffr_pib_wrap_trap_nq_g_si
  wire :dffr_ffu_ill_inst_uf_g_si
  wire :dffr_lsu_defr_trap_w2_si
  wire :dffr_pib_priv_act_trap_g_si
  wire :mx_local_sync_ttype_dout, width: 9
  wire :mx_local_sync_ttype_in0, width: 9
  wire :mx_local_sync_ttype_in1, width: 9
  wire :mx_local_sync_ttype_sel1
  wire :dffr_exu_ue_trap_g_si
  wire :mx_early_sync_ttype_dout, width: 9
  wire :dff_early_sync_ttype_w2_q, width: 9
  wire :dff_early_sync_ttype_w2_si, width: 9
  wire :dff_sync_trap_taken_w2_si
  wire :dff_cwp_en_thrd_reset_din, width: 4
  wire :dff_cwp_en_thrd_reset_q, width: 4
  wire :dff_cwp_en_thrd_reset_si, width: 4
  wire :dffre_trap_cwp0_enb_rst
  wire :dffre_trap_cwp0_enb_en
  wire :dffre_trap_cwp0_enb_q
  wire :dffre_trap_cwp0_enb_si
  wire :dffre_trap_cwp1_enb_rst
  wire :dffre_trap_cwp1_enb_en
  wire :dffre_trap_cwp1_enb_q
  wire :dffre_trap_cwp1_enb_si
  wire :dffre_trap_cwp2_enb_rst
  wire :dffre_trap_cwp2_enb_en
  wire :dffre_trap_cwp2_enb_q
  wire :dffre_trap_cwp2_enb_si
  wire :dffre_trap_cwp3_enb_rst
  wire :dffre_trap_cwp3_enb_en
  wire :dffre_trap_cwp3_enb_q
  wire :dffre_trap_cwp3_enb_si
  wire :dffre_lsu_async_vld_en_w2_0_din
  wire :dffre_lsu_async_vld_en_w2_0_en
  wire :dffre_lsu_async_vld_en_w2_0_q
  wire :dffre_lsu_async_vld_en_w2_0_si
  wire :dffre_lsu_async_vld_en_w2_1_din
  wire :dffre_lsu_async_vld_en_w2_1_en
  wire :dffre_lsu_async_vld_en_w2_1_q
  wire :dffre_lsu_async_vld_en_w2_1_si
  wire :dffre_lsu_async_vld_en_w2_2_din
  wire :dffre_lsu_async_vld_en_w2_2_en
  wire :dffre_lsu_async_vld_en_w2_2_q
  wire :dffre_lsu_async_vld_en_w2_2_si
  wire :dffre_lsu_async_vld_en_w2_3_din
  wire :dffre_lsu_async_vld_en_w2_3_en
  wire :dffre_lsu_async_vld_en_w2_3_q
  wire :dffre_lsu_async_vld_en_w2_3_si
  wire :ptrap_rrobin_pick_one_hot, width: 4
  wire :ptrap_rrobin_events, width: 4
  wire :dffre_pendthrd0_din, width: 12
  wire :dffre_pendthrd0_q, width: 12
  wire :dffre_pendthrd0_si, width: 12
  wire :dffre_pendthrd1_din, width: 12
  wire :dffre_pendthrd1_q, width: 12
  wire :dffre_pendthrd1_si, width: 12
  wire :dffre_pendthrd2_din, width: 12
  wire :dffre_pendthrd2_q, width: 12
  wire :dffre_pendthrd2_si, width: 12
  wire :dffre_pendthrd3_din, width: 12
  wire :dffre_pendthrd3_q, width: 12
  wire :dffre_pendthrd3_si, width: 12
  wire :dff_pich_cnt_hld_rst_g_q, width: 4
  wire :dff_pich_cnt_hld_rst_g_si, width: 4
  wire :dffre_pend_pich_cnt_adj_0_din
  wire :dffre_pend_pich_cnt_adj_0_rst
  wire :dffre_pend_pich_cnt_adj_0_en
  wire :dffre_pend_pich_cnt_adj_0_q
  wire :dffre_pend_pich_cnt_adj_0_si
  wire :dffre_pend_pich_cnt_adj_1_din
  wire :dffre_pend_pich_cnt_adj_1_rst
  wire :dffre_pend_pich_cnt_adj_1_en
  wire :dffre_pend_pich_cnt_adj_1_q
  wire :dffre_pend_pich_cnt_adj_1_si
  wire :dffre_pend_pich_cnt_adj_2_din
  wire :dffre_pend_pich_cnt_adj_2_rst
  wire :dffre_pend_pich_cnt_adj_2_en
  wire :dffre_pend_pich_cnt_adj_2_q
  wire :dffre_pend_pich_cnt_adj_2_si
  wire :dffre_pend_pich_cnt_adj_3_din
  wire :dffre_pend_pich_cnt_adj_3_rst
  wire :dffre_pend_pich_cnt_adj_3_en
  wire :dffre_pend_pich_cnt_adj_3_q
  wire :dffre_pend_pich_cnt_adj_3_si
  wire :dff_trap_taken_w2_si
  wire :dff_pend_trap_tid_w2_q, width: 2
  wire :dff_pend_trap_tid_w2_si, width: 2
  wire :dffr_reset_sel_w2_si
  wire :mx_tba_ttype_w2_dout, width: 9
  wire :mx_tba_ttype_w2_in0, width: 9
  wire :mx_tba_ttype_w2_sel1
  wire :dffr_final_ttype_sel_w2_q, width: 4
  wire :dffr_final_ttype_sel_w2_si, width: 4
  wire :dff_lsu_tlu_ttype_w2_q, width: 9
  wire :dff_lsu_tlu_ttype_w2_si, width: 9
  wire :mx_adj_lsu_ttype_w2_dout, width: 9
  wire :mx_adj_lsu_ttype_w2_in0, width: 9
  wire :mx_adj_lsu_ttype_w2_in1, width: 9
  wire :mx_adj_lsu_ttype_w2_sel1
  wire :mx_adj_lsu_ttype_w2_sel2
  wire :mx_final_ttype_w2_dout, width: 9
  wire :mx_final_ttype_w2_in0, width: 9
  wire :mx_final_ttype_w2_sel0
  wire :mx_final_ttype_w2_sel1
  wire :mx_final_ttype_w2_sel2
  wire :mx_final_ttype_w2_sel3
  wire :mx_pending_ttype_dout, width: 9
  wire :mx_pending_ttype_sel0
  wire :mx_pending_ttype_sel1
  wire :mx_pending_ttype_sel2
  wire :dff_pending_ttype_w2_q, width: 9
  wire :dff_pending_ttype_w2_si, width: 9
  wire :dff_rst_hwint_ttype_w2_q, width: 7
  wire :dff_rst_hwint_ttype_w2_si, width: 7
  wire :dffr_rst_hwint_sel_w2_din
  wire :dffr_rst_hwint_sel_w2_si
  wire :mx_wrap_tlz_ttype_dout, width: 7
  wire :mx_wrap_tlz_ttype_in0, width: 7
  wire :mx_wrap_tlz_ttype_in1, width: 7
  wire :mx_wrap_tlz_ttype_sel0
  wire :mx_wrap_tlz_ttype_sel1
  wire :mx_rst_hwdr_ttype_w2_dout, width: 7
  wire :mx_rst_hwdr_ttype_w2_in0, width: 7
  wire :mx_rst_hwdr_ttype_w2_sel1
  wire :dffr_final_offset_en_w1_q, width: 2
  wire :dffr_final_offset_en_w1_si, width: 2
  wire :mx_final_offset_w1_dout, width: 9
  wire :mx_final_offset_w1_in0, width: 9
  wire :mx_final_offset_w1_in1, width: 9
  wire :mx_final_offset_w1_sel0
  wire :mx_final_offset_w1_sel1
  wire :mx_final_offset_w1_sel2
  wire :dffr_hyper_wdr_early_trap_w2_si
  wire :dffr_tlu_tlu_trap_to_hyper_w2_si
  wire :dffr_tlu_early_priv_element_w2_q, width: 3
  wire :dffr_tlu_early_priv_element_w2_si, width: 3
  wire :dffr_tlu_self_boot_rst_w2_si
  wire :dffr_tsa_wr_tid_sel_w2_si
  wire :dff_tsa_rd_vld_e_si
  wire :dff_thread_wsel_w2_din, width: 4
  wire :dff_thread_wsel_w2_q, width: 4
  wire :dff_thread_wsel_w2_si, width: 4
  wire :tsawthrd_dout, width: 3
  wire :tsarthrd_dout, width: 3
  wire :dff_rst_d1_si
  wire :dffre_tt_init0_rst
  wire :dffre_tt_init0_q
  wire :dffre_tt_init0_si
  wire :dffre_tt_init1_rst
  wire :dffre_tt_init1_q
  wire :dffre_tt_init1_si
  wire :dffre_tt_init2_rst
  wire :dffre_tt_init2_q
  wire :dffre_tt_init2_si
  wire :dffre_tt_init3_rst
  wire :dffre_tt_init3_q
  wire :dffre_tt_init3_si
  wire :dff_tpc_rw_e_si
  wire :dff_tnpc_rw_e_si
  wire :dff_tstate_rw_e_si
  wire :dff_ttype_rw_e_si
  wire :dff_tick_rw_e_si
  wire :dff_tick_npriv_r_e_si
  wire :dff_tickcmp_rw_e_si
  wire :dff_tba_rw_e_si
  wire :dff_pstate_rw_e_si
  wire :dff_tl_rw_d_e_si
  wire :dff_pil_rw_d_e_si
  wire :dff_set_sftint_e_si
  wire :dff_clr_sftint_e_si
  wire :dff_sftint_rg_rw_e_si
  wire :dff_pcr_rsr_e_si
  wire :dff_pic_rsr_e_si
  wire :dff_stickcmp_rw_e_si
  wire :dff_tpc_rw_m_si
  wire :dff_tnpc_rw_m_si
  wire :dff_tstate_rw_m_si
  wire :dff_ttype_rw_m_si
  wire :dff_tick_rw_m_si
  wire :dff_tick_npriv_r_m_si
  wire :dff_tickcmp_rw_m_si
  wire :dff_htickcmp_rw_m_m_si
  wire :dff_tba_rw_m_si
  wire :dff_pstate_rw_m_si
  wire :dff_tl_rw_m_si
  wire :dff_pil_rw_m_si
  wire :dff_set_sftint_m_si
  wire :dff_clr_sftint_m_si
  wire :dff_sftint_rg_rw_m_si
  wire :dff_wsr_inst_m_si
  wire :dff_stickcmp_rw_m_si
  wire :dff_tpc_rw_g_si
  wire :dff_tnpc_rw_g_si
  wire :dff_tstate_rw_g_si
  wire :dff_ttype_rw_g_si
  wire :dff_tick_rw_g_si
  wire :dff_tick_npriv_r_g_si
  wire :dff_tickcmp_rw_g_si
  wire :dff_htickcmp_rw_m_g_si
  wire :dff_tba_rw_g_si
  wire :dff_pstate_rw_g_si
  wire :dff_pstate_rw_w2_si
  wire :dff_tl_rw_g_si
  wire :dff_tl_rw_w2_si
  wire :dff_pil_rw_g_si
  wire :dff_tpc_rw_w2_si
  wire :dff_tnpc_rw_w2_si
  wire :dff_tstate_rw_w2_si
  wire :dff_ttype_rw_w2_si
  wire :dff_htstate_rw_w2_si
  wire :dff_set_sftint_g_si
  wire :dff_clr_sftint_g_si
  wire :dff_sftint_rg_rw_g_si
  wire :dff_wsr_inst_g_si
  wire :dff_wsr_inst_w2_si
  wire :dff_tlu_gl_rw_g_si
  wire :dff_stickcmp_rw_g_si
  wire :dffr_tckctr_cnt_rst
  wire :dffr_tckctr_cnt_q, width: 2
  wire :dffr_tckctr_cnt_si, width: 2
  wire :dffe_npt0_en
  wire :dffe_npt0_si
  wire :dffe_npt1_en
  wire :dffe_npt1_si
  wire :dffe_npt2_en
  wire :dffe_npt2_si
  wire :dffe_npt3_en
  wire :dffe_npt3_si
  wire :dffr_sftint_cnt_q, width: 2
  wire :dffr_sftint_cnt_si, width: 2
  wire :dffr_sftint_user_update_w2_si
  wire :dffr_sftint_pend_wait_0_din
  wire :dffr_sftint_pend_wait_0_rst
  wire :dffr_sftint_pend_wait_0_q
  wire :dffr_sftint_pend_wait_0_si
  wire :dffr_sftint_pend_wait_1_din
  wire :dffr_sftint_pend_wait_1_rst
  wire :dffr_sftint_pend_wait_1_q
  wire :dffr_sftint_pend_wait_1_si
  wire :dffr_sftint_pend_wait_2_din
  wire :dffr_sftint_pend_wait_2_rst
  wire :dffr_sftint_pend_wait_2_q
  wire :dffr_sftint_pend_wait_2_si
  wire :dffr_sftint_pend_wait_3_din
  wire :dffr_sftint_pend_wait_3_rst
  wire :dffr_sftint_pend_wait_3_q
  wire :dffr_sftint_pend_wait_3_si
  wire :dffe_sftint_id0_en
  wire :dffe_sftint_id0_q, width: 4
  wire :dffe_sftint_id0_si, width: 4
  wire :dffe_sftint_id1_en
  wire :dffe_sftint_id1_q, width: 4
  wire :dffe_sftint_id1_si, width: 4
  wire :dffe_sftint_id2_en
  wire :dffe_sftint_id2_q, width: 4
  wire :dffe_sftint_id2_si, width: 4
  wire :dffe_sftint_id3_en
  wire :dffe_sftint_id3_q, width: 4
  wire :dffe_sftint_id3_si, width: 4
  wire :dffe_pil0_q, width: 4
  wire :dffe_pil0_si, width: 4
  wire :dffe_pil1_q, width: 4
  wire :dffe_pil1_si, width: 4
  wire :dffe_pil2_q, width: 4
  wire :dffe_pil2_si, width: 4
  wire :dffe_pil3_q, width: 4
  wire :dffe_pil3_si, width: 4
  wire :dff_stgim_g_si
  wire :dff_stgw2_0_si
  wire :dff_wsr_trp_lvl0_data_w2_q, width: 3
  wire :dff_wsr_trp_lvl0_data_w2_si, width: 3
  wire :dffe_tl0_q, width: 3
  wire :dffe_tl0_si, width: 3
  wire :dff_stgw2_1_si
  wire :dff_wsr_trp_lvl1_data_w2_q, width: 3
  wire :dff_wsr_trp_lvl1_data_w2_si, width: 3
  wire :dffe_tl1_q, width: 3
  wire :dffe_tl1_si, width: 3
  wire :dff_stgw2_2_si
  wire :dff_wsr_trp_lvl2_data_w2_q, width: 3
  wire :dff_wsr_trp_lvl2_data_w2_si, width: 3
  wire :dffe_tl2_q, width: 3
  wire :dffe_tl2_si, width: 3
  wire :dff_stgw2_3_si
  wire :dff_wsr_trp_lvl3_data_w2_q, width: 3
  wire :dff_wsr_trp_lvl3_data_w2_si, width: 3
  wire :dffe_tl3_q, width: 3
  wire :dffe_tl3_si, width: 3
  wire :dff_tlz_thread_data_q, width: 4
  wire :dff_tlz_thread_data_si, width: 4
  wire :dffr_tlz_thread_0_din
  wire :dffr_tlz_thread_0_rst
  wire :dffr_tlz_thread_0_en
  wire :dffr_tlz_thread_0_q
  wire :dffr_tlz_thread_0_si
  wire :dffr_tlz_thread_1_din
  wire :dffr_tlz_thread_1_rst
  wire :dffr_tlz_thread_1_en
  wire :dffr_tlz_thread_1_q
  wire :dffr_tlz_thread_1_si
  wire :dffr_tlz_thread_2_din
  wire :dffr_tlz_thread_2_rst
  wire :dffr_tlz_thread_2_en
  wire :dffr_tlz_thread_2_q
  wire :dffr_tlz_thread_2_si
  wire :dffr_tlz_thread_3_din
  wire :dffr_tlz_thread_3_rst
  wire :dffr_tlz_thread_3_en
  wire :dffr_tlz_thread_3_q
  wire :dffr_tlz_thread_3_si
  wire :dffr_tlz_trap_g_q, width: 4
  wire :dffr_tlz_trap_g_si, width: 4
  wire :dffr_tlu_flush_all_w2_si
  wire :dffr_lsu_ttype_vld_w2_si
  wire :dffr_local_early_flush_pipe_w_si
  wire :dffr_local_early_flush_pipe2_w_si
  wire :dffr_local_early_flush_pipe3_w_si
  wire :dffr_local_early_flush_pipe4_w_si
  wire :dffr_immu_va_oor_brnchetc_m_si
  wire :dff_memref_e_si
  wire :dff_memref_m_si
  wire :dff_am_stgg_si
  wire :dff_isfsrw_stgg_si
  wire :dff_itag_acc_sel_g_din
  wire :dff_itag_acc_sel_g_si
  wire :dff_isfsr_stgg_din, width: 8
  wire :dff_isfsr_stgg_q, width: 8
  wire :dff_isfsr_stgg_si, width: 8
  wire :dff_thread_tl_zero_m_si
  wire :dff_thread_tl_zero_g_si
  wire :dff_dsfsr_stgg_din, width: 3
  wire :dff_dsfsr_stgg_q, width: 3
  wire :dff_dsfsr_stgg_si, width: 3
  wire :dff_tlu_agp_tid_w2_q, width: 2
  wire :dff_tlu_agp_tid_w2_si, width: 2
  wire :dff_agp_tid_w3_q, width: 2
  wire :dff_agp_tid_w3_si, width: 2
  wire :dff_ccmplt_stgw2_din, width: 2
  wire :dff_ccmplt_stgw2_q, width: 2
  wire :dff_ccmplt_stgw2_si, width: 2
  wire :mx_sscan_test_data_dout, width: 3
  wire :mx_sscan_test_data_sel0
  wire :mx_sscan_test_data_sel1
  wire :mx_sscan_test_data_sel2
  wire :mx_sscan_test_data_sel3
  wire :mx_sas_final_ttype_g_dout, width: 9
  wire :mx_sas_final_ttype_g_in0, width: 9
  wire :mx_sas_final_ttype_g_sel0
  wire :mx_sas_final_ttype_g_sel1
  wire :mx_sas_final_ttype_g_sel2
  wire :mx_sas_final_ttype_g_sel3
  wire :mx_sas_adj_lsu_ttype_m2_dout, width: 9
  wire :mx_sas_adj_lsu_ttype_m2_in0, width: 9
  wire :mx_sas_adj_lsu_ttype_m2_in1, width: 9
  wire :mx_sas_adj_lsu_ttype_m2_sel1
  wire :mx_sas_adj_lsu_ttype_m2_sel2
  wire :tlu_thread_inst_vld_g_0_0
  wire :tlu_thread_inst_vld_g_1_1
  wire :tlu_thread_inst_vld_g_2_2
  wire :tlu_thread_inst_vld_g_3_3
  wire :thread_inst_vld_w2_0_0
  wire :thread_inst_vld_w2_1_1
  wire :thread_inst_vld_w2_2_2
  wire :thread_inst_vld_w2_3_3
  wire :thread_inst_vld_g_0_0
  wire :thread_inst_vld_g_1_1
  wire :thread_inst_vld_g_2_2
  wire :thread_inst_vld_g_3_3
  wire :tlu_tba_en_l_0_0
  wire :tlu_tba_en_l_1_1
  wire :tlu_tba_en_l_2_2
  wire :tlu_tba_en_l_3_3
  wire :tick_en_0_0
  wire :tick_en_1_1
  wire :tick_en_2_2
  wire :tick_en_3_3
  wire :tlu_tickcmp_en_l_0_0
  wire :tlu_tickcmp_en_l_1_1
  wire :tlu_tickcmp_en_l_2_2
  wire :tlu_tickcmp_en_l_3_3
  wire :tlu_stickcmp_en_l_0_0
  wire :tlu_stickcmp_en_l_1_1
  wire :tlu_stickcmp_en_l_2_2
  wire :tlu_stickcmp_en_l_3_3
  wire :tlu_htickcmp_en_l_0_0
  wire :tlu_htickcmp_en_l_1_1
  wire :tlu_htickcmp_en_l_2_2
  wire :tlu_htickcmp_en_l_3_3
  wire :tpl_maxless1_0_0
  wire :tpl_maxless1_1_1
  wire :tpl_maxless1_2_2
  wire :tpl_maxless1_3_3
  wire :tlu_lsu_redmode_rst_0_0
  wire :tlu_lsu_redmode_rst_1_1
  wire :tlu_lsu_redmode_rst_2_2
  wire :tlu_lsu_redmode_rst_3_3
  wire :tlu_pstate_din_sel0_0_0
  wire :tlu_pstate_din_sel0_1_1
  wire :tlu_pstate_din_sel1_0_0
  wire :tlu_pstate_din_sel1_1_1
  wire :tlu_pstate_din_sel2_0_0
  wire :tlu_pstate_din_sel2_1_1
  wire :tlu_pstate_din_sel3_0_0
  wire :tlu_pstate_din_sel3_1_1
  wire :update_pstate_w2_0_0
  wire :update_pstate_w2_1_1
  wire :update_pstate_w2_2_2
  wire :update_pstate_w2_3_3
  wire :tlu_update_pc_l_w_0_0
  wire :tlu_update_pc_l_w_1_1
  wire :tlu_update_pc_l_w_2_2
  wire :tlu_update_pc_l_w_3_3
  wire :thrd_rsel_g_0_0
  wire :thrd_rsel_g_1_1
  wire :thrd_rsel_g_2_2
  wire :tlu_update_pstate_l_w2_0_0
  wire :tlu_update_pstate_l_w2_1_1
  wire :tlu_update_pstate_l_w2_2_2
  wire :tlu_update_pstate_l_w2_3_3
  wire :local_rdpr_mx1_sel_0_0
  wire :tlu_rdpr_mx1_sel_0_0
  wire :tlu_rdpr_mx1_sel_1_1
  wire :tlu_rdpr_mx1_sel_2_2
  wire :local_rdpr_mx2_sel_0_0
  wire :local_rdpr_mx2_sel_1_1
  wire :tlu_rdpr_mx2_sel_0_0
  wire :tlu_rdpr_mx2_sel_1_1
  wire :tlu_rdpr_mx2_sel_2_2
  wire :local_rdpr_mx3_sel_2_2
  wire :tlu_rdpr_mx3_sel_0_0
  wire :tlu_rdpr_mx3_sel_1_1
  wire :tlu_rdpr_mx4_sel_0_0
  wire :tlu_rdpr_mx4_sel_1_1
  wire :local_rdpr_mx5_sel_1_1
  wire :local_rdpr_mx5_sel_2_2
  wire :local_rdpr_mx5_sel_3_3
  wire :tlu_rdpr_mx5_sel_0_0
  wire :tlu_rdpr_mx5_sel_1_1
  wire :tlu_rdpr_mx5_sel_2_2
  wire :tlu_rdpr_mx6_sel_0_0
  wire :tlu_rdpr_mx6_sel_1_1
  wire :tlu_rdpr_mx6_sel_2_2
  wire :local_rdpr_mx6_sel_1_1
  wire :local_rdpr_mx6_sel_2_2
  wire :local_rdpr_mx6_sel_3_3
  wire :tlu_rdpr_mx7_sel_0_0
  wire :tlu_rdpr_mx7_sel_1_1
  wire :tlu_rdpr_mx7_sel_2_2
  wire :tlu_rdpr_mx7_sel_3_3
  wire :true_pc_sel_m_0_0
  wire :true_pc_sel_m_1_1
  wire :true_pc_sel_m_2_2
  wire :ifu_thrd_flush_w_0_0
  wire :ifu_thrd_flush_w_1_1
  wire :ifu_thrd_flush_w_2_2
  wire :ifu_thrd_flush_w_3_3
  wire :internal_wdr_trap_0_0
  wire :internal_wdr_trap_1_1
  wire :internal_wdr_trap_2_2
  wire :internal_wdr_trap_3_3
  wire :tlu_none_priv_0_0
  wire :tlu_none_priv_1_1
  wire :tlu_none_priv_2_2
  wire :tlu_none_priv_3_3
  wire :tlu_hyper_lite_0_0
  wire :tlu_hyper_lite_1_1
  wire :tlu_hyper_lite_2_2
  wire :tlu_hyper_lite_3_3
  wire :pib_priv_act_trap_thrd_qual_m_0_0
  wire :pib_priv_act_trap_thrd_qual_m_1_1
  wire :pib_priv_act_trap_thrd_qual_m_2_2
  wire :pib_priv_act_trap_thrd_qual_m_3_3
  wire :pib_priv_act_trap_thrd_hpstatepriv_qual_m_0_0
  wire :pib_priv_act_trap_thrd_hpstatepriv_qual_m_1_1
  wire :pib_priv_act_trap_thrd_hpstatepriv_qual_m_2_2
  wire :pib_priv_act_trap_thrd_hpstatepriv_qual_m_3_3
  wire :pib_priv_act_trap_thrd_hpstatepriv_pstatepriv_m_0_0
  wire :pib_priv_act_trap_thrd_hpstatepriv_pstatepriv_m_1_1
  wire :pib_priv_act_trap_thrd_hpstatepriv_pstatepriv_m_2_2
  wire :pib_priv_act_trap_thrd_hpstatepriv_pstatepriv_m_3_3
  wire :pib_trap_en_0_0
  wire :pib_trap_en_1_1
  wire :pib_trap_en_2_2
  wire :pib_trap_en_3_3
  wire :pib_wrap_m_0_0
  wire :pib_wrap_m_1_1
  wire :pib_wrap_m_2_2
  wire :pib_wrap_m_3_3
  wire :pib_pich_wrap_m_0_0
  wire :pib_pich_wrap_m_1_1
  wire :pib_pich_wrap_m_2_2
  wire :pib_pich_wrap_m_3_3
  wire :pic_cnt_en_0_0
  wire :pic_cnt_en_1_1
  wire :pic_cnt_en_2_2
  wire :pic_cnt_en_3_3
  wire :lsu_defr_trp_taken_w2_0_0
  wire :lsu_defr_trp_taken_w2_1_1
  wire :lsu_defr_trp_taken_w2_2_2
  wire :lsu_defr_trp_taken_w2_3_3
  wire :lsu_async_vld_en_g_0_0
  wire :lsu_async_vld_en_g_1_1
  wire :lsu_async_vld_en_g_2_2
  wire :lsu_async_vld_en_g_3_3
  wire :pend_pich_cnt_adj_0_0
  wire :pend_pich_cnt_adj_1_1
  wire :pend_pich_cnt_adj_2_2
  wire :pend_pich_cnt_adj_3_3
  wire :final_ttype_sel_g_0_0
  wire :final_ttype_sel_g_1_1
  wire :final_ttype_sel_g_2_2
  wire :final_ttype_sel_g_3_3
  wire :rst_ttype_sel_1_1
  wire :early_ttype_sel_0_0
  wire :early_ttype_sel_2_2
  wire :final_offset_en_g_0_0
  wire :final_offset_en_g_1_1
  wire :final_offset_sel_w1_0_0
  wire :final_offset_sel_w1_1_1
  wire :final_offset_sel_w1_2_2
  wire :tlu_pc_mxsel_w2_0_0
  wire :tlu_pc_mxsel_w2_1_1
  wire :tlu_pc_mxsel_w2_2_2
  wire :select_tba_element_w2_0_0
  wire :select_tba_element_w2_1_1
  wire :tlu_early_priv_element_g_0_0
  wire :tlu_early_priv_element_g_1_1
  wire :tlu_early_priv_element_g_2_2
  wire :thrid_w2_0_0
  wire :thrid_w2_1_1
  wire :tsa_wr_vld_0_0
  wire :tsa_wr_vld_1_1
  wire :tt_init_rst_0_0
  wire :tt_init_rst_1_1
  wire :tt_init_rst_2_2
  wire :tt_init_rst_3_3
  wire :tlu_tickcmp_sel_0_0
  wire :tlu_tickcmp_sel_1_1
  wire :tlu_tickcmp_sel_2_2
  wire :tlu_tickcmp_sel_3_3
  wire :sftint_penc_thrd_0_0
  wire :sftint_penc_thrd_1_1
  wire :sftint_penc_thrd_2_2
  wire :tlu_sftint_penc_sel_0_0
  wire :tlu_sftint_penc_sel_1_1
  wire :tlu_sftint_penc_sel_2_2
  wire :tlu_sftint_penc_sel_3_3
  wire :sftint_wait_rst_0_0
  wire :sftint_wait_rst_1_1
  wire :sftint_wait_rst_2_2
  wire :sftint_wait_rst_3_3
  wire :tlu_sftint_en_l_g_0_0
  wire :tlu_sftint_en_l_g_1_1
  wire :tlu_sftint_en_l_g_2_2
  wire :tlu_sftint_en_l_g_3_3
  wire :tlu_sftint_mx_sel_0_0
  wire :tlu_sftint_mx_sel_1_1
  wire :tlu_sftint_mx_sel_2_2
  wire :tlu_sftint_mx_sel_3_3
  wire :tlu_int_sftint_pend_0_0
  wire :tlu_int_sftint_pend_1_1
  wire :tlu_int_sftint_pend_2_2
  wire :tlu_int_sftint_pend_3_3
  wire :sftint_only_vld_0_0
  wire :sftint_only_vld_1_1
  wire :sftint_only_vld_2_2
  wire :sftint_only_vld_3_3
  wire :tlu_sftint_vld_0_0
  wire :tlu_sftint_vld_1_1
  wire :tlu_sftint_vld_2_2
  wire :tlu_sftint_vld_3_3
  wire :tlu_hintp_vld_0_0
  wire :tlu_hintp_vld_1_1
  wire :tlu_hintp_vld_2_2
  wire :tlu_hintp_vld_3_3
  wire :tlu_rerr_vld_0_0
  wire :tlu_rerr_vld_1_1
  wire :tlu_rerr_vld_2_2
  wire :tlu_rerr_vld_3_3
  wire :pil_cmp_en_0_0
  wire :pil_cmp_en_1_1
  wire :pil_cmp_en_2_2
  wire :pil_cmp_en_3_3
  wire :maxstl_wr_sel_0_0
  wire :maxstl_wr_sel_1_1
  wire :maxstl_wr_sel_2_2
  wire :maxstl_wr_sel_3_3
  wire :trp_lvl_at_maxstl_0_0
  wire :trp_lvl_at_maxstl_1_1
  wire :trp_lvl_at_maxstl_2_2
  wire :trp_lvl_at_maxstl_3_3
  wire :trp_lvl_gte_maxstl_0_0
  wire :trp_lvl_gte_maxstl_1_1
  wire :trp_lvl_gte_maxstl_2_2
  wire :trp_lvl_gte_maxstl_3_3
  wire :tlu_lsu_tl_zero_0_0
  wire :tlu_lsu_tl_zero_1_1
  wire :tlu_lsu_tl_zero_2_2
  wire :tlu_lsu_tl_zero_3_3
  wire :tlz_thread_set_0_0
  wire :tlz_thread_set_1_1
  wire :tlz_thread_set_2_2
  wire :tlz_thread_set_3_3
  wire :tlz_trap_m_0_0
  wire :tlz_trap_m_1_1
  wire :tlz_trap_m_2_2
  wire :tlz_trap_m_3_3
  wire :tlz_exu_trap_m_0_0
  wire :tlz_exu_trap_m_1_1
  wire :tlz_exu_trap_m_2_2
  wire :tlz_exu_trap_m_3_3
  wire :tlz_trap_g_0_0
  wire :tlz_trap_g_1_1
  wire :tlz_trap_g_2_2
  wire :tlz_trap_g_3_3
  wire :isfsr_ftype_sel_1_1
  wire :isfsr_ftype_sel_2_2
  wire :immu_sfsr_trp_wr_0_0
  wire :immu_sfsr_trp_wr_1_1
  wire :immu_sfsr_trp_wr_2_2
  wire :immu_sfsr_trp_wr_3_3
  wire :isfsr_ftype_m_0_0
  wire :isfsr_ftype_m_5_5
  wire :isfsr_ftype_m_6_6

  instance :dffrl_local_rst_l, DffrlAsync, SIZE: 1
  port :grst_l => [:dffrl_local_rst_l, :din]
  port :clk => [:dffrl_local_rst_l, :clk]
  port :arst_l => [:dffrl_local_rst_l, :rst_l]
  port [:dffrl_local_rst_l, :q] => :local_rst_l
  port :se => [:dffrl_local_rst_l, :se]
  port :dffrl_local_rst_l_si => [:dffrl_local_rst_l, :si]

  instance :dff_stgg_va_oor_jl_ret_g, DffS0, SIZE: 1
  port :exu_tlu_va_oor_jl_ret_m => [:dff_stgg_va_oor_jl_ret_g, :din]
  port :clk => [:dff_stgg_va_oor_jl_ret_g, :clk]
  port [:dff_stgg_va_oor_jl_ret_g, :q] => :va_oor_jl_ret_g
  port :se => [:dff_stgg_va_oor_jl_ret_g, :se]
  port :dff_stgg_va_oor_jl_ret_g_si => [:dff_stgg_va_oor_jl_ret_g, :si]

  instance :dffr_va_oor_data_acc_excp_w2, DffrS246, SIZE: 1
  port :va_oor_data_acc_excp_g => [:dffr_va_oor_data_acc_excp_w2, :din]
  port :clk => [:dffr_va_oor_data_acc_excp_w2, :clk]
  port :local_rst => [:dffr_va_oor_data_acc_excp_w2, :rst]
  port [:dffr_va_oor_data_acc_excp_w2, :q] => :va_oor_data_acc_excp_w2
  port :se => [:dffr_va_oor_data_acc_excp_w2, :se]
  port :dffr_va_oor_data_acc_excp_w2_si => [:dffr_va_oor_data_acc_excp_w2, :si]

  instance :dff_stgg_sir_g, DffS0, SIZE: 1
  port :ifu_tlu_sir_inst_m => [:dff_stgg_sir_g, :din]
  port :clk => [:dff_stgg_sir_g, :clk]
  port [:dff_stgg_sir_g, :q] => :sir_inst_g
  port :se => [:dff_stgg_sir_g, :se]
  port :dff_stgg_sir_g_si => [:dff_stgg_sir_g, :si]

  instance :dff_tlu_lsu_redmode_rst_d1, DffS73, SIZE: 4
  port :tlu_lsu_redmode_rst => [:dff_tlu_lsu_redmode_rst_d1, :din]
  port :clk => [:dff_tlu_lsu_redmode_rst_d1, :clk]
  port [:dff_tlu_lsu_redmode_rst_d1, :q] => :dff_tlu_lsu_redmode_rst_d1_q
  port :se => [:dff_tlu_lsu_redmode_rst_d1, :se]
  port :dff_tlu_lsu_redmode_rst_d1_si => [:dff_tlu_lsu_redmode_rst_d1, :si]

  instance :dff_redmode_insertion_w2, DffS0, SIZE: 1
  port :redmode_insertion => [:dff_redmode_insertion_w2, :din]
  port :clk => [:dff_redmode_insertion_w2, :clk]
  port [:dff_redmode_insertion_w2, :q] => :redmode_insertion_w2
  port :se => [:dff_redmode_insertion_w2, :se]
  port :dff_redmode_insertion_w2_si => [:dff_redmode_insertion_w2, :si]

  instance :dffr_ibrkpt_trap_g, DffrS246, SIZE: 1
  port :ibrkpt_trap_m => [:dffr_ibrkpt_trap_g, :din]
  port :clk => [:dffr_ibrkpt_trap_g, :clk]
  port :local_rst => [:dffr_ibrkpt_trap_g, :rst]
  port [:dffr_ibrkpt_trap_g, :q] => :ibrkpt_trap_g
  port :se => [:dffr_ibrkpt_trap_g, :se]
  port :dffr_ibrkpt_trap_g_si => [:dffr_ibrkpt_trap_g, :si]

  instance :dffr_ibrkpt_trap_w2, DffrS246, SIZE: 1
  port :ibrkpt_trap_g => [:dffr_ibrkpt_trap_w2, :din]
  port :clk => [:dffr_ibrkpt_trap_w2, :clk]
  port :local_rst => [:dffr_ibrkpt_trap_w2, :rst]
  port [:dffr_ibrkpt_trap_w2, :q] => :ibrkpt_trap_w2
  port :se => [:dffr_ibrkpt_trap_w2, :se]
  port :dffr_ibrkpt_trap_w2_si => [:dffr_ibrkpt_trap_w2, :si]

  instance :dffr_restore_pc_sel_w1, DffrS246, SIZE: 1
  port :restore_pc_sel_g => [:dffr_restore_pc_sel_w1, :din]
  port :clk => [:dffr_restore_pc_sel_w1, :clk]
  port :local_rst => [:dffr_restore_pc_sel_w1, :rst]
  port [:dffr_restore_pc_sel_w1, :q] => :restore_pc_sel_w1
  port :se => [:dffr_restore_pc_sel_w1, :se]
  port :dffr_restore_pc_sel_w1_si => [:dffr_restore_pc_sel_w1, :si]

  instance :dff_thrd_rsel_w2, DffS67, SIZE: 3
  port :thrd_rsel_g => [:dff_thrd_rsel_w2, :din]
  port :clk => [:dff_thrd_rsel_w2, :clk]
  port [:dff_thrd_rsel_w2, :q] => :dff_thrd_rsel_w2_q
  port :se => [:dff_thrd_rsel_w2, :se]
  port :dff_thrd_rsel_w2_si => [:dff_thrd_rsel_w2, :si]

  instance :dff_stgdntry_m, DffS76, SIZE: 2
  port :dff_stgdntry_m_din => [:dff_stgdntry_m, :din]
  port :clk => [:dff_stgdntry_m, :clk]
  port [:dff_stgdntry_m, :q] => :dff_stgdntry_m_q
  port :se => [:dff_stgdntry_m, :se]
  port :dff_stgdntry_m_si => [:dff_stgdntry_m, :si]

  instance :dffr_cwp_fastcmplt_uq_g, DffrS246, SIZE: 1
  port :cwp_fastcmplt_m => [:dffr_cwp_fastcmplt_uq_g, :din]
  port :clk => [:dffr_cwp_fastcmplt_uq_g, :clk]
  port :local_rst => [:dffr_cwp_fastcmplt_uq_g, :rst]
  port [:dffr_cwp_fastcmplt_uq_g, :q] => :cwp_fastcmplt_uq_g
  port :se => [:dffr_cwp_fastcmplt_uq_g, :se]
  port :dffr_cwp_fastcmplt_uq_g_si => [:dffr_cwp_fastcmplt_uq_g, :si]

  instance :dff_true_pc_sel_w, DffrS268, SIZE: 3
  port :true_pc_sel_m => [:dff_true_pc_sel_w, :din]
  port :clk => [:dff_true_pc_sel_w, :clk]
  port :local_rst => [:dff_true_pc_sel_w, :rst]
  port [:dff_true_pc_sel_w, :q] => :dff_true_pc_sel_w_q
  port :se => [:dff_true_pc_sel_w, :se]
  port :dff_true_pc_sel_w_si => [:dff_true_pc_sel_w, :si]

  instance :dff_ifu_npc_w, DffS254, SIZE: 49
  port :ifu_tlu_npc_m => [:dff_ifu_npc_w, :din]
  port :clk => [:dff_ifu_npc_w, :clk]
  port [:dff_ifu_npc_w, :q] => :dff_ifu_npc_w_q
  port :se => [:dff_ifu_npc_w, :se]
  port :dff_ifu_npc_w_si => [:dff_ifu_npc_w, :si]

  instance :dff_stgdntry_g, DffS76, SIZE: 2
  port :dff_stgdntry_g_din => [:dff_stgdntry_g, :din]
  port :clk => [:dff_stgdntry_g, :clk]
  port [:dff_stgdntry_g, :q] => :dff_stgdntry_g_q
  port :se => [:dff_stgdntry_g, :se]
  port :dff_stgdntry_g_si => [:dff_stgdntry_g, :si]

  instance :dffr_dnrtry_inst_w2, DffrS247, SIZE: 4
  port :dffr_dnrtry_inst_w2_din => [:dffr_dnrtry_inst_w2, :din]
  port :clk => [:dffr_dnrtry_inst_w2, :clk]
  port :local_rst => [:dffr_dnrtry_inst_w2, :rst]
  port [:dffr_dnrtry_inst_w2, :q] => :dffr_dnrtry_inst_w2_q
  port :se => [:dffr_dnrtry_inst_w2, :se]
  port :dffr_dnrtry_inst_w2_si => [:dffr_dnrtry_inst_w2, :si]

  instance :dff_stgdntry_e, DffS76, SIZE: 2
  port :dff_stgdntry_e_din => [:dff_stgdntry_e, :din]
  port :clk => [:dff_stgdntry_e, :clk]
  port [:dff_stgdntry_e, :q] => :dff_stgdntry_e_q
  port :se => [:dff_stgdntry_e, :se]
  port :dff_stgdntry_e_si => [:dff_stgdntry_e, :si]

  instance :dff_thrid_e, DffS76, SIZE: 2
  port :thrid_d => [:dff_thrid_e, :din]
  port :clk => [:dff_thrid_e, :clk]
  port [:dff_thrid_e, :q] => :dff_thrid_e_q
  port :se => [:dff_thrid_e, :se]
  port :dff_thrid_e_si => [:dff_thrid_e, :si]

  instance :dff_thrid_m, DffS76, SIZE: 2
  port :thrid_e => [:dff_thrid_m, :din]
  port :clk => [:dff_thrid_m, :clk]
  port [:dff_thrid_m, :q] => :dff_thrid_m_q
  port :se => [:dff_thrid_m, :se]
  port :dff_thrid_m_si => [:dff_thrid_m, :si]

  instance :dff_thrid_g, DffS76, SIZE: 2
  port :thrid_m => [:dff_thrid_g, :din]
  port :clk => [:dff_thrid_g, :clk]
  port [:dff_thrid_g, :q] => :dff_thrid_g_q
  port :se => [:dff_thrid_g, :se]
  port :dff_thrid_g_si => [:dff_thrid_g, :si]

  instance :dff_thread_stg_m, DffS73, SIZE: 4
  port :dff_thread_stg_m_din => [:dff_thread_stg_m, :din]
  port :clk => [:dff_thread_stg_m, :clk]
  port [:dff_thread_stg_m, :q] => :dff_thread_stg_m_q
  port :se => [:dff_thread_stg_m, :se]
  port :dff_thread_stg_m_si => [:dff_thread_stg_m, :si]

  instance :dff_thread_rsel_g, DffS73, SIZE: 4
  port :dff_thread_rsel_g_din => [:dff_thread_rsel_g, :din]
  port :clk => [:dff_thread_rsel_g, :clk]
  port [:dff_thread_rsel_g, :q] => :dff_thread_rsel_g_q
  port :se => [:dff_thread_rsel_g, :se]
  port :dff_thread_rsel_g_si => [:dff_thread_rsel_g, :si]

  instance :dff_thread_wsel_g, DffS73, SIZE: 4
  port :dff_thread_wsel_g_din => [:dff_thread_wsel_g, :din]
  port :clk => [:dff_thread_wsel_g, :clk]
  port [:dff_thread_wsel_g, :q] => :dff_thread_wsel_g_q
  port :se => [:dff_thread_wsel_g, :se]
  port :dff_thread_wsel_g_si => [:dff_thread_wsel_g, :si]

  instance :dff_stgdntry_w2, DffS76, SIZE: 2
  port :dff_stgdntry_w2_din => [:dff_stgdntry_w2, :din]
  port :clk => [:dff_stgdntry_w2, :clk]
  port [:dff_stgdntry_w2, :q] => :dff_stgdntry_w2_q
  port :se => [:dff_stgdntry_w2, :se]
  port :dff_stgdntry_w2_si => [:dff_stgdntry_w2, :si]

  instance :dff_stgivld_g, DffS0, SIZE: 1
  port :inst_vld_m => [:dff_stgivld_g, :din]
  port :clk => [:dff_stgivld_g, :clk]
  port [:dff_stgivld_g, :q] => :inst_vld_nf_g
  port :se => [:dff_stgivld_g, :se]
  port :dff_stgivld_g_si => [:dff_stgivld_g, :si]

  instance :dff_stgivld_w2, DffS0, SIZE: 1
  port :inst_vld_g => [:dff_stgivld_w2, :din]
  port :clk => [:dff_stgivld_w2, :clk]
  port [:dff_stgivld_w2, :q] => :inst_vld_w2
  port :se => [:dff_stgivld_w2, :se]
  port :dff_stgivld_w2_si => [:dff_stgivld_w2, :si]

  instance :dff_stgfcmplt_w2, DffS0, SIZE: 1
  port :cwp_fastcmplt_g => [:dff_stgfcmplt_w2, :din]
  port :clk => [:dff_stgfcmplt_w2, :clk]
  port [:dff_stgfcmplt_w2, :q] => :cwp_fastcmplt_w2
  port :se => [:dff_stgfcmplt_w2, :se]
  port :dff_stgfcmplt_w2_si => [:dff_stgfcmplt_w2, :si]

  instance :dff_true_trap_tid_w2, DffS76, SIZE: 2
  port :true_trap_tid_g => [:dff_true_trap_tid_w2, :din]
  port :clk => [:dff_true_trap_tid_w2, :clk]
  port [:dff_true_trap_tid_w2, :q] => :dff_true_trap_tid_w2_q
  port :se => [:dff_true_trap_tid_w2, :se]
  port :dff_true_trap_tid_w2_si => [:dff_true_trap_tid_w2, :si]

  instance :dffr_local_sync_trap_g, DffrS246, SIZE: 1
  port :local_sync_trap_m => [:dffr_local_sync_trap_g, :din]
  port :clk => [:dffr_local_sync_trap_g, :clk]
  port :local_rst => [:dffr_local_sync_trap_g, :rst]
  port [:dffr_local_sync_trap_g, :q] => :local_sync_trap_g
  port :se => [:dffr_local_sync_trap_g, :se]
  port :dffr_local_sync_trap_g_si => [:dffr_local_sync_trap_g, :si]

  instance :dff_stgint_g, DffS82, SIZE: 9
  port :dff_stgint_g_din => [:dff_stgint_g, :din]
  port :clk => [:dff_stgint_g, :clk]
  port [:dff_stgint_g, :q] => :dff_stgint_g_q
  port :se => [:dff_stgint_g, :se]
  port :dff_stgint_g_si => [:dff_stgint_g, :si]

  instance :dff_por_rstint_w2, DffS0, SIZE: 1
  port :por_rstint_g => [:dff_por_rstint_w2, :din]
  port :clk => [:dff_por_rstint_w2, :clk]
  port [:dff_por_rstint_w2, :q] => :por_rstint_w2
  port :se => [:dff_por_rstint_w2, :se]
  port :dff_por_rstint_w2_si => [:dff_por_rstint_w2, :si]

  instance :dffr_tlu_cpu_mondo_trap, DffrS247, SIZE: 4
  port :tlu_cpu_mondo_cmp => [:dffr_tlu_cpu_mondo_trap, :din]
  port :clk => [:dffr_tlu_cpu_mondo_trap, :clk]
  port :local_rst => [:dffr_tlu_cpu_mondo_trap, :rst]
  port [:dffr_tlu_cpu_mondo_trap, :q] => :dffr_tlu_cpu_mondo_trap_q
  port :se => [:dffr_tlu_cpu_mondo_trap, :se]
  port :dffr_tlu_cpu_mondo_trap_si => [:dffr_tlu_cpu_mondo_trap, :si]

  instance :dffr_tlu_dev_mondo_trap, DffrS247, SIZE: 4
  port :tlu_dev_mondo_cmp => [:dffr_tlu_dev_mondo_trap, :din]
  port :clk => [:dffr_tlu_dev_mondo_trap, :clk]
  port :local_rst => [:dffr_tlu_dev_mondo_trap, :rst]
  port [:dffr_tlu_dev_mondo_trap, :q] => :dffr_tlu_dev_mondo_trap_q
  port :se => [:dffr_tlu_dev_mondo_trap, :se]
  port :dffr_tlu_dev_mondo_trap_si => [:dffr_tlu_dev_mondo_trap, :si]

  instance :dffr_tlu_resum_err_trap, DffrS247, SIZE: 4
  port :tlu_resum_err_cmp => [:dffr_tlu_resum_err_trap, :din]
  port :clk => [:dffr_tlu_resum_err_trap, :clk]
  port :local_rst => [:dffr_tlu_resum_err_trap, :rst]
  port [:dffr_tlu_resum_err_trap, :q] => :dffr_tlu_resum_err_trap_q
  port :se => [:dffr_tlu_resum_err_trap, :se]
  port :dffr_tlu_resum_err_trap_si => [:dffr_tlu_resum_err_trap, :si]

  instance :dffr_cpu_mondo_trap_w2, DffrS246, SIZE: 1
  port :cpu_mondo_trap_g => [:dffr_cpu_mondo_trap_w2, :din]
  port :clk => [:dffr_cpu_mondo_trap_w2, :clk]
  port :local_rst => [:dffr_cpu_mondo_trap_w2, :rst]
  port [:dffr_cpu_mondo_trap_w2, :q] => :cpu_mondo_trap_w2
  port :se => [:dffr_cpu_mondo_trap_w2, :se]
  port :dffr_cpu_mondo_trap_w2_si => [:dffr_cpu_mondo_trap_w2, :si]

  instance :dffr_dev_mondo_trap_w2, DffrS246, SIZE: 1
  port :dev_mondo_trap_g => [:dffr_dev_mondo_trap_w2, :din]
  port :clk => [:dffr_dev_mondo_trap_w2, :clk]
  port :local_rst => [:dffr_dev_mondo_trap_w2, :rst]
  port [:dffr_dev_mondo_trap_w2, :q] => :dev_mondo_trap_w2
  port :se => [:dffr_dev_mondo_trap_w2, :se]
  port :dffr_dev_mondo_trap_w2_si => [:dffr_dev_mondo_trap_w2, :si]

  instance :dff_stgeftt_g, DffS, SIZE: 20
  port :dff_stgeftt_g_din => [:dff_stgeftt_g, :din]
  port :clk => [:dff_stgeftt_g, :clk]
  port [:dff_stgeftt_g, :q] => :dff_stgeftt_g_q
  port :se => [:dff_stgeftt_g, :se]
  port :dff_stgeftt_g_si => [:dff_stgeftt_g, :si]

  instance :dffr_htrap_ill_inst_uf_g, DffrS246, SIZE: 1
  port :htrap_ill_inst_m => [:dffr_htrap_ill_inst_uf_g, :din]
  port :clk => [:dffr_htrap_ill_inst_uf_g, :clk]
  port :local_rst => [:dffr_htrap_ill_inst_uf_g, :rst]
  port [:dffr_htrap_ill_inst_uf_g, :q] => :htrap_ill_inst_uf_g
  port :se => [:dffr_htrap_ill_inst_uf_g, :se]
  port :dffr_htrap_ill_inst_uf_g_si => [:dffr_htrap_ill_inst_uf_g, :si]

  instance :dffr_spu_ill_inst_uf_g, DffrS246, SIZE: 1
  port :spu_ill_inst_m => [:dffr_spu_ill_inst_uf_g, :din]
  port :clk => [:dffr_spu_ill_inst_uf_g, :clk]
  port :local_rst => [:dffr_spu_ill_inst_uf_g, :rst]
  port [:dffr_spu_ill_inst_uf_g, :q] => :spu_ill_inst_uf_g
  port :se => [:dffr_spu_ill_inst_uf_g, :se]
  port :dffr_spu_ill_inst_uf_g_si => [:dffr_spu_ill_inst_uf_g, :si]

  instance :dffr_picl_wrap_pend_0, DffrS246, SIZE: 1
  port :dffr_picl_wrap_pend_0_din => [:dffr_picl_wrap_pend_0, :din]
  port :clk => [:dffr_picl_wrap_pend_0, :clk]
  port :dffr_picl_wrap_pend_0_rst => [:dffr_picl_wrap_pend_0, :rst]
  port [:dffr_picl_wrap_pend_0, :q] => :dffr_picl_wrap_pend_0_q
  port :se => [:dffr_picl_wrap_pend_0, :se]
  port :dffr_picl_wrap_pend_0_si => [:dffr_picl_wrap_pend_0, :si]

  instance :dffr_picl_wrap_pend_1, DffrS246, SIZE: 1
  port :dffr_picl_wrap_pend_1_din => [:dffr_picl_wrap_pend_1, :din]
  port :clk => [:dffr_picl_wrap_pend_1, :clk]
  port :dffr_picl_wrap_pend_1_rst => [:dffr_picl_wrap_pend_1, :rst]
  port [:dffr_picl_wrap_pend_1, :q] => :dffr_picl_wrap_pend_1_q
  port :se => [:dffr_picl_wrap_pend_1, :se]
  port :dffr_picl_wrap_pend_1_si => [:dffr_picl_wrap_pend_1, :si]

  instance :dffr_picl_wrap_pend_2, DffrS246, SIZE: 1
  port :dffr_picl_wrap_pend_2_din => [:dffr_picl_wrap_pend_2, :din]
  port :clk => [:dffr_picl_wrap_pend_2, :clk]
  port :dffr_picl_wrap_pend_2_rst => [:dffr_picl_wrap_pend_2, :rst]
  port [:dffr_picl_wrap_pend_2, :q] => :dffr_picl_wrap_pend_2_q
  port :se => [:dffr_picl_wrap_pend_2, :se]
  port :dffr_picl_wrap_pend_2_si => [:dffr_picl_wrap_pend_2, :si]

  instance :dffr_picl_wrap_pend_3, DffrS246, SIZE: 1
  port :dffr_picl_wrap_pend_3_din => [:dffr_picl_wrap_pend_3, :din]
  port :clk => [:dffr_picl_wrap_pend_3, :clk]
  port :dffr_picl_wrap_pend_3_rst => [:dffr_picl_wrap_pend_3, :rst]
  port [:dffr_picl_wrap_pend_3, :q] => :dffr_picl_wrap_pend_3_q
  port :se => [:dffr_picl_wrap_pend_3, :se]
  port :dffr_picl_wrap_pend_3_si => [:dffr_picl_wrap_pend_3, :si]

  instance :dffr_pib_pich_wrap, DffrS247, SIZE: 4
  port :pib_pich_wrap_m => [:dffr_pib_pich_wrap, :din]
  port :clk => [:dffr_pib_pich_wrap, :clk]
  port :local_rst => [:dffr_pib_pich_wrap, :rst]
  port [:dffr_pib_pich_wrap, :q] => :dffr_pib_pich_wrap_q
  port :se => [:dffr_pib_pich_wrap, :se]
  port :dffr_pib_pich_wrap_si => [:dffr_pib_pich_wrap, :si]

  instance :dffr_pich_wrap_flg_m, DffrS246, SIZE: 1
  port :tlu_pic_wrap_e => [:dffr_pich_wrap_flg_m, :din]
  port :clk => [:dffr_pich_wrap_flg_m, :clk]
  port :local_rst => [:dffr_pich_wrap_flg_m, :rst]
  port [:dffr_pich_wrap_flg_m, :q] => :pich_wrap_flg_m
  port :se => [:dffr_pich_wrap_flg_m, :se]
  port :dffr_pich_wrap_flg_m_si => [:dffr_pich_wrap_flg_m, :si]

  instance :dffr_tlu_pic_cnt_en_m, DffrS246, SIZE: 1
  port :pic_cnt_en_e => [:dffr_tlu_pic_cnt_en_m, :din]
  port :clk => [:dffr_tlu_pic_cnt_en_m, :clk]
  port :local_rst => [:dffr_tlu_pic_cnt_en_m, :rst]
  port [:dffr_tlu_pic_cnt_en_m, :q] => :pic_cnt_en_m
  port :se => [:dffr_tlu_pic_cnt_en_m, :se]
  port :dffr_tlu_pic_cnt_en_m_si => [:dffr_tlu_pic_cnt_en_m, :si]

  instance :dffr_pic_trap_en_m, DffrS246, SIZE: 1
  port :pic_trap_en_e => [:dffr_pic_trap_en_m, :din]
  port :clk => [:dffr_pic_trap_en_m, :clk]
  port :local_rst => [:dffr_pic_trap_en_m, :rst]
  port [:dffr_pic_trap_en_m, :q] => :pic_trap_en_m
  port :se => [:dffr_pic_trap_en_m, :se]
  port :dffr_pic_trap_en_m_si => [:dffr_pic_trap_en_m, :si]

  instance :dffr_pic_cnt_en_w, DffrS246, SIZE: 1
  port :pic_cnt_en_m => [:dffr_pic_cnt_en_w, :din]
  port :clk => [:dffr_pic_cnt_en_w, :clk]
  port :local_rst => [:dffr_pic_cnt_en_w, :rst]
  port [:dffr_pic_cnt_en_w, :q] => :pic_cnt_en_w
  port :se => [:dffr_pic_cnt_en_w, :se]
  port :dffr_pic_cnt_en_w_si => [:dffr_pic_cnt_en_w, :si]

  instance :dffr_pic_cnt_en_w2, DffrS246, SIZE: 1
  port :pic_cnt_en_w => [:dffr_pic_cnt_en_w2, :din]
  port :clk => [:dffr_pic_cnt_en_w2, :clk]
  port :local_rst => [:dffr_pic_cnt_en_w2, :rst]
  port [:dffr_pic_cnt_en_w2, :q] => :pic_cnt_en_w2
  port :se => [:dffr_pic_cnt_en_w2, :se]
  port :dffr_pic_cnt_en_w2_si => [:dffr_pic_cnt_en_w2, :si]

  instance :dffr_tlu_tcc_inst_w, DffrS246, SIZE: 1
  port :dffr_tlu_tcc_inst_w_din => [:dffr_tlu_tcc_inst_w, :din]
  port :clk => [:dffr_tlu_tcc_inst_w, :clk]
  port :local_rst => [:dffr_tlu_tcc_inst_w, :rst]
  port [:dffr_tlu_tcc_inst_w, :q] => :tlu_tcc_inst_w
  port :se => [:dffr_tlu_tcc_inst_w, :se]
  port :dffr_tlu_tcc_inst_w_si => [:dffr_tlu_tcc_inst_w, :si]

  instance :dffr_pib_wrap_trap_nq_g, DffrS246, SIZE: 1
  port :pib_wrap_trap_m => [:dffr_pib_wrap_trap_nq_g, :din]
  port :clk => [:dffr_pib_wrap_trap_nq_g, :clk]
  port :local_rst => [:dffr_pib_wrap_trap_nq_g, :rst]
  port [:dffr_pib_wrap_trap_nq_g, :q] => :pib_wrap_trap_nq_g
  port :se => [:dffr_pib_wrap_trap_nq_g, :se]
  port :dffr_pib_wrap_trap_nq_g_si => [:dffr_pib_wrap_trap_nq_g, :si]

  instance :dffr_ffu_ill_inst_uf_g, DffrS246, SIZE: 1
  port :ffu_tlu_ill_inst_m => [:dffr_ffu_ill_inst_uf_g, :din]
  port :clk => [:dffr_ffu_ill_inst_uf_g, :clk]
  port :local_rst => [:dffr_ffu_ill_inst_uf_g, :rst]
  port [:dffr_ffu_ill_inst_uf_g, :q] => :ffu_ill_inst_uf_g
  port :se => [:dffr_ffu_ill_inst_uf_g, :se]
  port :dffr_ffu_ill_inst_uf_g_si => [:dffr_ffu_ill_inst_uf_g, :si]

  instance :dffr_lsu_defr_trap_w2, DffrS246, SIZE: 1
  port :lsu_defr_trap_g => [:dffr_lsu_defr_trap_w2, :din]
  port :clk => [:dffr_lsu_defr_trap_w2, :clk]
  port :local_rst => [:dffr_lsu_defr_trap_w2, :rst]
  port [:dffr_lsu_defr_trap_w2, :q] => :lsu_defr_trap_w2
  port :se => [:dffr_lsu_defr_trap_w2, :se]
  port :dffr_lsu_defr_trap_w2_si => [:dffr_lsu_defr_trap_w2, :si]

  instance :dffr_pib_priv_act_trap_g, DffrS246, SIZE: 1
  port :pib_priv_act_early_trap_m => [:dffr_pib_priv_act_trap_g, :din]
  port :clk => [:dffr_pib_priv_act_trap_g, :clk]
  port :local_rst => [:dffr_pib_priv_act_trap_g, :rst]
  port [:dffr_pib_priv_act_trap_g, :q] => :pib_priv_act_trap_uf_g
  port :se => [:dffr_pib_priv_act_trap_g, :se]
  port :dffr_pib_priv_act_trap_g_si => [:dffr_pib_priv_act_trap_g, :si]

  instance :mx_local_sync_ttype, Mux2ds352, SIZE: 9
  port [:mx_local_sync_ttype, :dout] => :mx_local_sync_ttype_dout
  port :mx_local_sync_ttype_in0 => [:mx_local_sync_ttype, :in0]
  port :mx_local_sync_ttype_in1 => [:mx_local_sync_ttype, :in1]
  port :va_oor_inst_acc_excp_g => [:mx_local_sync_ttype, :sel0]
  port :mx_local_sync_ttype_sel1 => [:mx_local_sync_ttype, :sel1]

  instance :dffr_exu_ue_trap_g, DffrS246, SIZE: 1
  port :exu_tlu_ue_trap_m => [:dffr_exu_ue_trap_g, :din]
  port :clk => [:dffr_exu_ue_trap_g, :clk]
  port :local_rst => [:dffr_exu_ue_trap_g, :rst]
  port [:dffr_exu_ue_trap_g, :q] => :exu_ue_trap_g
  port :se => [:dffr_exu_ue_trap_g, :se]
  port :dffr_exu_ue_trap_g_si => [:dffr_exu_ue_trap_g, :si]

  instance :mx_early_sync_ttype, Mux3ds341, SIZE: 9
  port [:mx_early_sync_ttype, :dout] => :mx_early_sync_ttype_dout
  port :ifu_ttype_g => [:mx_early_sync_ttype, :in0]
  port :exu_ttype_g => [:mx_early_sync_ttype, :in1]
  port :local_sync_ttype_g => [:mx_early_sync_ttype, :in2]
  port :priority_trap_sel0 => [:mx_early_sync_ttype, :sel0]
  port :priority_trap_sel1 => [:mx_early_sync_ttype, :sel1]
  port :priority_trap_sel2 => [:mx_early_sync_ttype, :sel2]

  instance :dff_early_sync_ttype_w2, DffS82, SIZE: 9
  port :early_sync_ttype_g => [:dff_early_sync_ttype_w2, :din]
  port :clk => [:dff_early_sync_ttype_w2, :clk]
  port [:dff_early_sync_ttype_w2, :q] => :dff_early_sync_ttype_w2_q
  port :se => [:dff_early_sync_ttype_w2, :se]
  port :dff_early_sync_ttype_w2_si => [:dff_early_sync_ttype_w2, :si]

  instance :dff_sync_trap_taken_w2, DffS0, SIZE: 1
  port :sync_trap_taken_g => [:dff_sync_trap_taken_w2, :din]
  port :clk => [:dff_sync_trap_taken_w2, :clk]
  port [:dff_sync_trap_taken_w2, :q] => :sync_trap_taken_w2
  port :se => [:dff_sync_trap_taken_w2, :se]
  port :dff_sync_trap_taken_w2_si => [:dff_sync_trap_taken_w2, :si]

  instance :dff_cwp_en_thrd_reset, DffS73, SIZE: 4
  port :dff_cwp_en_thrd_reset_din => [:dff_cwp_en_thrd_reset, :din]
  port :clk => [:dff_cwp_en_thrd_reset, :clk]
  port [:dff_cwp_en_thrd_reset, :q] => :dff_cwp_en_thrd_reset_q
  port :se => [:dff_cwp_en_thrd_reset, :se]
  port :dff_cwp_en_thrd_reset_si => [:dff_cwp_en_thrd_reset, :si]

  instance :dffre_trap_cwp0_enb, DffreS107, SIZE: 1
  port :spill_thrd0 => [:dffre_trap_cwp0_enb, :din]
  port :dffre_trap_cwp0_enb_rst => [:dffre_trap_cwp0_enb, :rst]
  port :dffre_trap_cwp0_enb_en => [:dffre_trap_cwp0_enb, :en]
  port :clk => [:dffre_trap_cwp0_enb, :clk]
  port [:dffre_trap_cwp0_enb, :q] => :dffre_trap_cwp0_enb_q
  port :se => [:dffre_trap_cwp0_enb, :se]
  port :dffre_trap_cwp0_enb_si => [:dffre_trap_cwp0_enb, :si]

  instance :dffre_trap_cwp1_enb, DffreS107, SIZE: 1
  port :spill_thrd1 => [:dffre_trap_cwp1_enb, :din]
  port :dffre_trap_cwp1_enb_rst => [:dffre_trap_cwp1_enb, :rst]
  port :dffre_trap_cwp1_enb_en => [:dffre_trap_cwp1_enb, :en]
  port :clk => [:dffre_trap_cwp1_enb, :clk]
  port [:dffre_trap_cwp1_enb, :q] => :dffre_trap_cwp1_enb_q
  port :se => [:dffre_trap_cwp1_enb, :se]
  port :dffre_trap_cwp1_enb_si => [:dffre_trap_cwp1_enb, :si]

  instance :dffre_trap_cwp2_enb, DffreS107, SIZE: 1
  port :spill_thrd2 => [:dffre_trap_cwp2_enb, :din]
  port :dffre_trap_cwp2_enb_rst => [:dffre_trap_cwp2_enb, :rst]
  port :dffre_trap_cwp2_enb_en => [:dffre_trap_cwp2_enb, :en]
  port :clk => [:dffre_trap_cwp2_enb, :clk]
  port [:dffre_trap_cwp2_enb, :q] => :dffre_trap_cwp2_enb_q
  port :se => [:dffre_trap_cwp2_enb, :se]
  port :dffre_trap_cwp2_enb_si => [:dffre_trap_cwp2_enb, :si]

  instance :dffre_trap_cwp3_enb, DffreS107, SIZE: 1
  port :spill_thrd3 => [:dffre_trap_cwp3_enb, :din]
  port :dffre_trap_cwp3_enb_rst => [:dffre_trap_cwp3_enb, :rst]
  port :dffre_trap_cwp3_enb_en => [:dffre_trap_cwp3_enb, :en]
  port :clk => [:dffre_trap_cwp3_enb, :clk]
  port [:dffre_trap_cwp3_enb, :q] => :dffre_trap_cwp3_enb_q
  port :se => [:dffre_trap_cwp3_enb, :se]
  port :dffre_trap_cwp3_enb_si => [:dffre_trap_cwp3_enb, :si]

  instance :dffre_lsu_async_vld_en_w2_0, DffreS107, SIZE: 1
  port :dffre_lsu_async_vld_en_w2_0_din => [:dffre_lsu_async_vld_en_w2_0, :din]
  port :pend_to_thrd0_reset => [:dffre_lsu_async_vld_en_w2_0, :rst]
  port :dffre_lsu_async_vld_en_w2_0_en => [:dffre_lsu_async_vld_en_w2_0, :en]
  port :clk => [:dffre_lsu_async_vld_en_w2_0, :clk]
  port [:dffre_lsu_async_vld_en_w2_0, :q] => :dffre_lsu_async_vld_en_w2_0_q
  port :se => [:dffre_lsu_async_vld_en_w2_0, :se]
  port :dffre_lsu_async_vld_en_w2_0_si => [:dffre_lsu_async_vld_en_w2_0, :si]

  instance :dffre_lsu_async_vld_en_w2_1, DffreS107, SIZE: 1
  port :dffre_lsu_async_vld_en_w2_1_din => [:dffre_lsu_async_vld_en_w2_1, :din]
  port :pend_to_thrd1_reset => [:dffre_lsu_async_vld_en_w2_1, :rst]
  port :dffre_lsu_async_vld_en_w2_1_en => [:dffre_lsu_async_vld_en_w2_1, :en]
  port :clk => [:dffre_lsu_async_vld_en_w2_1, :clk]
  port [:dffre_lsu_async_vld_en_w2_1, :q] => :dffre_lsu_async_vld_en_w2_1_q
  port :se => [:dffre_lsu_async_vld_en_w2_1, :se]
  port :dffre_lsu_async_vld_en_w2_1_si => [:dffre_lsu_async_vld_en_w2_1, :si]

  instance :dffre_lsu_async_vld_en_w2_2, DffreS107, SIZE: 1
  port :dffre_lsu_async_vld_en_w2_2_din => [:dffre_lsu_async_vld_en_w2_2, :din]
  port :pend_to_thrd2_reset => [:dffre_lsu_async_vld_en_w2_2, :rst]
  port :dffre_lsu_async_vld_en_w2_2_en => [:dffre_lsu_async_vld_en_w2_2, :en]
  port :clk => [:dffre_lsu_async_vld_en_w2_2, :clk]
  port [:dffre_lsu_async_vld_en_w2_2, :q] => :dffre_lsu_async_vld_en_w2_2_q
  port :se => [:dffre_lsu_async_vld_en_w2_2, :se]
  port :dffre_lsu_async_vld_en_w2_2_si => [:dffre_lsu_async_vld_en_w2_2, :si]

  instance :dffre_lsu_async_vld_en_w2_3, DffreS107, SIZE: 1
  port :dffre_lsu_async_vld_en_w2_3_din => [:dffre_lsu_async_vld_en_w2_3, :din]
  port :pend_to_thrd3_reset => [:dffre_lsu_async_vld_en_w2_3, :rst]
  port :dffre_lsu_async_vld_en_w2_3_en => [:dffre_lsu_async_vld_en_w2_3, :en]
  port :clk => [:dffre_lsu_async_vld_en_w2_3, :clk]
  port [:dffre_lsu_async_vld_en_w2_3, :q] => :dffre_lsu_async_vld_en_w2_3_q
  port :se => [:dffre_lsu_async_vld_en_w2_3, :se]
  port :dffre_lsu_async_vld_en_w2_3_si => [:dffre_lsu_async_vld_en_w2_3, :si]

  instance :ptrap_rrobin, TluRrobinPicker
  port [:ptrap_rrobin, :pick_one_hot] => :ptrap_rrobin_pick_one_hot
  port :ptrap_rrobin_events => [:ptrap_rrobin, :events]
  port :tlu_rst_l => [:ptrap_rrobin, :tlu_rst_l]
  port :clk => [:ptrap_rrobin, :clk]

  instance :dffre_pendthrd0, DffreS152, SIZE: 12
  port :dffre_pendthrd0_din => [:dffre_pendthrd0, :din]
  port :pend_to_thrd0_reset => [:dffre_pendthrd0, :rst]
  port :pend_to_thrd0_en => [:dffre_pendthrd0, :en]
  port :clk => [:dffre_pendthrd0, :clk]
  port [:dffre_pendthrd0, :q] => :dffre_pendthrd0_q
  port :se => [:dffre_pendthrd0, :se]
  port :dffre_pendthrd0_si => [:dffre_pendthrd0, :si]

  instance :dffre_pendthrd1, DffreS152, SIZE: 12
  port :dffre_pendthrd1_din => [:dffre_pendthrd1, :din]
  port :pend_to_thrd1_reset => [:dffre_pendthrd1, :rst]
  port :pend_to_thrd1_en => [:dffre_pendthrd1, :en]
  port :clk => [:dffre_pendthrd1, :clk]
  port [:dffre_pendthrd1, :q] => :dffre_pendthrd1_q
  port :se => [:dffre_pendthrd1, :se]
  port :dffre_pendthrd1_si => [:dffre_pendthrd1, :si]

  instance :dffre_pendthrd2, DffreS152, SIZE: 12
  port :dffre_pendthrd2_din => [:dffre_pendthrd2, :din]
  port :pend_to_thrd2_reset => [:dffre_pendthrd2, :rst]
  port :pend_to_thrd2_en => [:dffre_pendthrd2, :en]
  port :clk => [:dffre_pendthrd2, :clk]
  port [:dffre_pendthrd2, :q] => :dffre_pendthrd2_q
  port :se => [:dffre_pendthrd2, :se]
  port :dffre_pendthrd2_si => [:dffre_pendthrd2, :si]

  instance :dffre_pendthrd3, DffreS152, SIZE: 12
  port :dffre_pendthrd3_din => [:dffre_pendthrd3, :din]
  port :pend_to_thrd3_reset => [:dffre_pendthrd3, :rst]
  port :pend_to_thrd3_en => [:dffre_pendthrd3, :en]
  port :clk => [:dffre_pendthrd3, :clk]
  port [:dffre_pendthrd3, :q] => :dffre_pendthrd3_q
  port :se => [:dffre_pendthrd3, :se]
  port :dffre_pendthrd3_si => [:dffre_pendthrd3, :si]

  instance :dff_pich_cnt_hld_rst_g, DffS73, SIZE: 4
  port :pich_cnt_hld_rst_g => [:dff_pich_cnt_hld_rst_g, :din]
  port :clk => [:dff_pich_cnt_hld_rst_g, :clk]
  port [:dff_pich_cnt_hld_rst_g, :q] => :dff_pich_cnt_hld_rst_g_q
  port :se => [:dff_pich_cnt_hld_rst_g, :se]
  port :dff_pich_cnt_hld_rst_g_si => [:dff_pich_cnt_hld_rst_g, :si]

  instance :dffre_pend_pich_cnt_adj_0, DffreS107, SIZE: 1
  port :dffre_pend_pich_cnt_adj_0_din => [:dffre_pend_pich_cnt_adj_0, :din]
  port :dffre_pend_pich_cnt_adj_0_rst => [:dffre_pend_pich_cnt_adj_0, :rst]
  port :dffre_pend_pich_cnt_adj_0_en => [:dffre_pend_pich_cnt_adj_0, :en]
  port :clk => [:dffre_pend_pich_cnt_adj_0, :clk]
  port [:dffre_pend_pich_cnt_adj_0, :q] => :dffre_pend_pich_cnt_adj_0_q
  port :se => [:dffre_pend_pich_cnt_adj_0, :se]
  port :dffre_pend_pich_cnt_adj_0_si => [:dffre_pend_pich_cnt_adj_0, :si]

  instance :dffre_pend_pich_cnt_adj_1, DffreS107, SIZE: 1
  port :dffre_pend_pich_cnt_adj_1_din => [:dffre_pend_pich_cnt_adj_1, :din]
  port :dffre_pend_pich_cnt_adj_1_rst => [:dffre_pend_pich_cnt_adj_1, :rst]
  port :dffre_pend_pich_cnt_adj_1_en => [:dffre_pend_pich_cnt_adj_1, :en]
  port :clk => [:dffre_pend_pich_cnt_adj_1, :clk]
  port [:dffre_pend_pich_cnt_adj_1, :q] => :dffre_pend_pich_cnt_adj_1_q
  port :se => [:dffre_pend_pich_cnt_adj_1, :se]
  port :dffre_pend_pich_cnt_adj_1_si => [:dffre_pend_pich_cnt_adj_1, :si]

  instance :dffre_pend_pich_cnt_adj_2, DffreS107, SIZE: 1
  port :dffre_pend_pich_cnt_adj_2_din => [:dffre_pend_pich_cnt_adj_2, :din]
  port :dffre_pend_pich_cnt_adj_2_rst => [:dffre_pend_pich_cnt_adj_2, :rst]
  port :dffre_pend_pich_cnt_adj_2_en => [:dffre_pend_pich_cnt_adj_2, :en]
  port :clk => [:dffre_pend_pich_cnt_adj_2, :clk]
  port [:dffre_pend_pich_cnt_adj_2, :q] => :dffre_pend_pich_cnt_adj_2_q
  port :se => [:dffre_pend_pich_cnt_adj_2, :se]
  port :dffre_pend_pich_cnt_adj_2_si => [:dffre_pend_pich_cnt_adj_2, :si]

  instance :dffre_pend_pich_cnt_adj_3, DffreS107, SIZE: 1
  port :dffre_pend_pich_cnt_adj_3_din => [:dffre_pend_pich_cnt_adj_3, :din]
  port :dffre_pend_pich_cnt_adj_3_rst => [:dffre_pend_pich_cnt_adj_3, :rst]
  port :dffre_pend_pich_cnt_adj_3_en => [:dffre_pend_pich_cnt_adj_3, :en]
  port :clk => [:dffre_pend_pich_cnt_adj_3, :clk]
  port [:dffre_pend_pich_cnt_adj_3, :q] => :dffre_pend_pich_cnt_adj_3_q
  port :se => [:dffre_pend_pich_cnt_adj_3, :se]
  port :dffre_pend_pich_cnt_adj_3_si => [:dffre_pend_pich_cnt_adj_3, :si]

  instance :dff_trap_taken_w2, DffS0, SIZE: 1
  port :trap_taken_g => [:dff_trap_taken_w2, :din]
  port :clk => [:dff_trap_taken_w2, :clk]
  port [:dff_trap_taken_w2, :q] => :trap_taken_w2
  port :se => [:dff_trap_taken_w2, :se]
  port :dff_trap_taken_w2_si => [:dff_trap_taken_w2, :si]

  instance :dff_pend_trap_tid_w2, DffS76, SIZE: 2
  port :pend_trap_tid_g => [:dff_pend_trap_tid_w2, :din]
  port :clk => [:dff_pend_trap_tid_w2, :clk]
  port [:dff_pend_trap_tid_w2, :q] => :dff_pend_trap_tid_w2_q
  port :se => [:dff_pend_trap_tid_w2, :se]
  port :dff_pend_trap_tid_w2_si => [:dff_pend_trap_tid_w2, :si]

  instance :dffr_reset_sel_w2, DffrS246, SIZE: 1
  port :reset_sel_g => [:dffr_reset_sel_w2, :din]
  port :clk => [:dffr_reset_sel_w2, :clk]
  port :local_rst => [:dffr_reset_sel_w2, :rst]
  port [:dffr_reset_sel_w2, :q] => :reset_sel_w2
  port :se => [:dffr_reset_sel_w2, :se]
  port :dffr_reset_sel_w2_si => [:dffr_reset_sel_w2, :si]

  instance :mx_tba_ttype_w2, Mux2ds352, SIZE: 9
  port [:mx_tba_ttype_w2, :dout] => :mx_tba_ttype_w2_dout
  port :mx_tba_ttype_w2_in0 => [:mx_tba_ttype_w2, :in0]
  port :final_ttype_w2 => [:mx_tba_ttype_w2, :in1]
  port :tba_ttype_sel_w2 => [:mx_tba_ttype_w2, :sel0]
  port :mx_tba_ttype_w2_sel1 => [:mx_tba_ttype_w2, :sel1]

  instance :dffr_final_ttype_sel_w2, DffrS247, SIZE: 4
  port :final_ttype_sel_g => [:dffr_final_ttype_sel_w2, :din]
  port :clk => [:dffr_final_ttype_sel_w2, :clk]
  port :local_rst => [:dffr_final_ttype_sel_w2, :rst]
  port [:dffr_final_ttype_sel_w2, :q] => :dffr_final_ttype_sel_w2_q
  port :se => [:dffr_final_ttype_sel_w2, :se]
  port :dffr_final_ttype_sel_w2_si => [:dffr_final_ttype_sel_w2, :si]

  instance :dff_lsu_tlu_ttype_w2, DffS82, SIZE: 9
  port :lsu_tlu_ttype_m2 => [:dff_lsu_tlu_ttype_w2, :din]
  port :clk => [:dff_lsu_tlu_ttype_w2, :clk]
  port [:dff_lsu_tlu_ttype_w2, :q] => :dff_lsu_tlu_ttype_w2_q
  port :se => [:dff_lsu_tlu_ttype_w2, :se]
  port :dff_lsu_tlu_ttype_w2_si => [:dff_lsu_tlu_ttype_w2, :si]

  instance :mx_adj_lsu_ttype_w2, Mux3ds341, SIZE: 9
  port [:mx_adj_lsu_ttype_w2, :dout] => :mx_adj_lsu_ttype_w2_dout
  port :mx_adj_lsu_ttype_w2_in0 => [:mx_adj_lsu_ttype_w2, :in0]
  port :mx_adj_lsu_ttype_w2_in1 => [:mx_adj_lsu_ttype_w2, :in1]
  port :lsu_tlu_ttype_w2 => [:mx_adj_lsu_ttype_w2, :in2]
  port :lsu_defr_trap_w2 => [:mx_adj_lsu_ttype_w2, :sel0]
  port :mx_adj_lsu_ttype_w2_sel1 => [:mx_adj_lsu_ttype_w2, :sel1]
  port :mx_adj_lsu_ttype_w2_sel2 => [:mx_adj_lsu_ttype_w2, :sel2]

  instance :mx_final_ttype_w2, Mux4ds349, SIZE: 9
  port [:mx_final_ttype_w2, :dout] => :mx_final_ttype_w2_dout
  port :mx_final_ttype_w2_in0 => [:mx_final_ttype_w2, :in0]
  port :early_sync_ttype_w2 => [:mx_final_ttype_w2, :in1]
  port :adj_lsu_ttype_w2 => [:mx_final_ttype_w2, :in2]
  port :pending_ttype_w2 => [:mx_final_ttype_w2, :in3]
  port :mx_final_ttype_w2_sel0 => [:mx_final_ttype_w2, :sel0]
  port :mx_final_ttype_w2_sel1 => [:mx_final_ttype_w2, :sel1]
  port :mx_final_ttype_w2_sel2 => [:mx_final_ttype_w2, :sel2]
  port :mx_final_ttype_w2_sel3 => [:mx_final_ttype_w2, :sel3]

  instance :mx_pending_ttype, Mux4ds349, SIZE: 9
  port [:mx_pending_ttype, :dout] => :mx_pending_ttype_dout
  port :pending_ttype0 => [:mx_pending_ttype, :in0]
  port :pending_ttype1 => [:mx_pending_ttype, :in1]
  port :pending_ttype2 => [:mx_pending_ttype, :in2]
  port :pending_ttype3 => [:mx_pending_ttype, :in3]
  port :mx_pending_ttype_sel0 => [:mx_pending_ttype, :sel0]
  port :mx_pending_ttype_sel1 => [:mx_pending_ttype, :sel1]
  port :mx_pending_ttype_sel2 => [:mx_pending_ttype, :sel2]
  port :onehot_pending_ttype_sel => [:mx_pending_ttype, :sel3]

  instance :dff_pending_ttype_w2, DffS82, SIZE: 9
  port :pending_ttype => [:dff_pending_ttype_w2, :din]
  port :clk => [:dff_pending_ttype_w2, :clk]
  port [:dff_pending_ttype_w2, :q] => :dff_pending_ttype_w2_q
  port :se => [:dff_pending_ttype_w2, :se]
  port :dff_pending_ttype_w2_si => [:dff_pending_ttype_w2, :si]

  instance :dff_rst_hwint_ttype_w2, DffS120, SIZE: 7
  port :rst_hwint_ttype_g => [:dff_rst_hwint_ttype_w2, :din]
  port :clk => [:dff_rst_hwint_ttype_w2, :clk]
  port [:dff_rst_hwint_ttype_w2, :q] => :dff_rst_hwint_ttype_w2_q
  port :se => [:dff_rst_hwint_ttype_w2, :se]
  port :dff_rst_hwint_ttype_w2_si => [:dff_rst_hwint_ttype_w2, :si]

  instance :dffr_rst_hwint_sel_w2, DffrS246, SIZE: 1
  port :dffr_rst_hwint_sel_w2_din => [:dffr_rst_hwint_sel_w2, :din]
  port :clk => [:dffr_rst_hwint_sel_w2, :clk]
  port :local_rst => [:dffr_rst_hwint_sel_w2, :rst]
  port [:dffr_rst_hwint_sel_w2, :q] => :rst_hwint_sel_w2
  port :se => [:dffr_rst_hwint_sel_w2, :se]
  port :dffr_rst_hwint_sel_w2_si => [:dffr_rst_hwint_sel_w2, :si]

  instance :mx_wrap_tlz_ttype, Mux2ds119, SIZE: 7
  port [:mx_wrap_tlz_ttype, :dout] => :mx_wrap_tlz_ttype_dout
  port :mx_wrap_tlz_ttype_in0 => [:mx_wrap_tlz_ttype, :in0]
  port :mx_wrap_tlz_ttype_in1 => [:mx_wrap_tlz_ttype, :in1]
  port :mx_wrap_tlz_ttype_sel0 => [:mx_wrap_tlz_ttype, :sel0]
  port :mx_wrap_tlz_ttype_sel1 => [:mx_wrap_tlz_ttype, :sel1]

  instance :mx_rst_hwdr_ttype_w2, Mux2ds119, SIZE: 7
  port [:mx_rst_hwdr_ttype_w2, :dout] => :mx_rst_hwdr_ttype_w2_dout
  port :mx_rst_hwdr_ttype_w2_in0 => [:mx_rst_hwdr_ttype_w2, :in0]
  port :rst_ttype_w2 => [:mx_rst_hwdr_ttype_w2, :in1]
  port :rst_hwdr_ttype_sel_w2 => [:mx_rst_hwdr_ttype_w2, :sel0]
  port :mx_rst_hwdr_ttype_w2_sel1 => [:mx_rst_hwdr_ttype_w2, :sel1]

  instance :dffr_final_offset_en_w1, DffrS353, SIZE: 2
  port :final_offset_en_g => [:dffr_final_offset_en_w1, :din]
  port :clk => [:dffr_final_offset_en_w1, :clk]
  port :local_rst => [:dffr_final_offset_en_w1, :rst]
  port [:dffr_final_offset_en_w1, :q] => :dffr_final_offset_en_w1_q
  port :se => [:dffr_final_offset_en_w1, :se]
  port :dffr_final_offset_en_w1_si => [:dffr_final_offset_en_w1, :si]

  instance :mx_final_offset_w1, Mux3ds341, SIZE: 9
  port [:mx_final_offset_w1, :dout] => :mx_final_offset_w1_dout
  port :mx_final_offset_w1_in0 => [:mx_final_offset_w1, :in0]
  port :mx_final_offset_w1_in1 => [:mx_final_offset_w1, :in1]
  port :tba_ttype_w1 => [:mx_final_offset_w1, :in2]
  port :mx_final_offset_w1_sel0 => [:mx_final_offset_w1, :sel0]
  port :mx_final_offset_w1_sel1 => [:mx_final_offset_w1, :sel1]
  port :mx_final_offset_w1_sel2 => [:mx_final_offset_w1, :sel2]

  instance :dffr_hyper_wdr_early_trap_w2, DffrS246, SIZE: 1
  port :hyper_wdr_early_trap_g => [:dffr_hyper_wdr_early_trap_w2, :din]
  port :clk => [:dffr_hyper_wdr_early_trap_w2, :clk]
  port :local_rst => [:dffr_hyper_wdr_early_trap_w2, :rst]
  port [:dffr_hyper_wdr_early_trap_w2, :q] => :hyper_wdr_early_trap_w2
  port :se => [:dffr_hyper_wdr_early_trap_w2, :se]
  port :dffr_hyper_wdr_early_trap_w2_si => [:dffr_hyper_wdr_early_trap_w2, :si]

  instance :dffr_tlu_tlu_trap_to_hyper_w2, DffrS246, SIZE: 1
  port :tlu_trap_to_hyper_g => [:dffr_tlu_tlu_trap_to_hyper_w2, :din]
  port :clk => [:dffr_tlu_tlu_trap_to_hyper_w2, :clk]
  port :local_rst => [:dffr_tlu_tlu_trap_to_hyper_w2, :rst]
  port [:dffr_tlu_tlu_trap_to_hyper_w2, :q] => :tlu_trap_to_hyper_w2
  port :se => [:dffr_tlu_tlu_trap_to_hyper_w2, :se]
  port :dffr_tlu_tlu_trap_to_hyper_w2_si => [:dffr_tlu_tlu_trap_to_hyper_w2, :si]

  instance :dffr_tlu_early_priv_element_w2, DffrS268, SIZE: 3
  port :tlu_early_priv_element_g => [:dffr_tlu_early_priv_element_w2, :din]
  port :clk => [:dffr_tlu_early_priv_element_w2, :clk]
  port :local_rst => [:dffr_tlu_early_priv_element_w2, :rst]
  port [:dffr_tlu_early_priv_element_w2, :q] => :dffr_tlu_early_priv_element_w2_q
  port :se => [:dffr_tlu_early_priv_element_w2, :se]
  port :dffr_tlu_early_priv_element_w2_si => [:dffr_tlu_early_priv_element_w2, :si]

  instance :dffr_tlu_self_boot_rst_w2, DffrS246, SIZE: 1
  port :tlu_self_boot_rst_g => [:dffr_tlu_self_boot_rst_w2, :din]
  port :clk => [:dffr_tlu_self_boot_rst_w2, :clk]
  port :local_rst => [:dffr_tlu_self_boot_rst_w2, :rst]
  port [:dffr_tlu_self_boot_rst_w2, :q] => :tlu_self_boot_rst_w2
  port :se => [:dffr_tlu_self_boot_rst_w2, :se]
  port :dffr_tlu_self_boot_rst_w2_si => [:dffr_tlu_self_boot_rst_w2, :si]

  instance :dffr_tsa_wr_tid_sel_w2, DffrS246, SIZE: 1
  port :tsa_wr_tid_sel_tim_g => [:dffr_tsa_wr_tid_sel_w2, :din]
  port :clk => [:dffr_tsa_wr_tid_sel_w2, :clk]
  port :local_rst => [:dffr_tsa_wr_tid_sel_w2, :rst]
  port [:dffr_tsa_wr_tid_sel_w2, :q] => :tsa_wr_tid_sel_w2
  port :se => [:dffr_tsa_wr_tid_sel_w2, :se]
  port :dffr_tsa_wr_tid_sel_w2_si => [:dffr_tsa_wr_tid_sel_w2, :si]

  instance :dff_tsa_rd_vld_e, DffS0, SIZE: 1
  port :tsa_rd_vld => [:dff_tsa_rd_vld_e, :din]
  port :clk => [:dff_tsa_rd_vld_e, :clk]
  port [:dff_tsa_rd_vld_e, :q] => :tsa_rd_vld_e
  port :se => [:dff_tsa_rd_vld_e, :se]
  port :dff_tsa_rd_vld_e_si => [:dff_tsa_rd_vld_e, :si]

  instance :dff_thread_wsel_w2, DffS73, SIZE: 4
  port :dff_thread_wsel_w2_din => [:dff_thread_wsel_w2, :din]
  port :clk => [:dff_thread_wsel_w2, :clk]
  port [:dff_thread_wsel_w2, :q] => :dff_thread_wsel_w2_q
  port :se => [:dff_thread_wsel_w2, :se]
  port :dff_thread_wsel_w2_si => [:dff_thread_wsel_w2, :si]

  instance :tsawthrd, Mux4ds115, SIZE: 3
  port [:tsawthrd, :dout] => :tsawthrd_dout
  port :trp_lvl0_new => [:tsawthrd, :in0]
  port :trp_lvl1_new => [:tsawthrd, :in1]
  port :trp_lvl2_new => [:tsawthrd, :in2]
  port :trp_lvl3_new => [:tsawthrd, :in3]
  port :thread0_wtrp_w2 => [:tsawthrd, :sel0]
  port :thread1_wtrp_w2 => [:tsawthrd, :sel1]
  port :thread2_wtrp_w2 => [:tsawthrd, :sel2]
  port :thread3_wtrp_w2 => [:tsawthrd, :sel3]

  instance :tsarthrd, Mux4ds115, SIZE: 3
  port [:tsarthrd, :dout] => :tsarthrd_dout
  port :trp_lvl0 => [:tsarthrd, :in0]
  port :trp_lvl1 => [:tsarthrd, :in1]
  port :trp_lvl2 => [:tsarthrd, :in2]
  port :trp_lvl3 => [:tsarthrd, :in3]
  port :thread0_rsel_d => [:tsarthrd, :sel0]
  port :thread1_rsel_d => [:tsarthrd, :sel1]
  port :thread2_rsel_d => [:tsarthrd, :sel2]
  port :thread3_rsel_d => [:tsarthrd, :sel3]

  instance :dff_rst_d1, DffS0, SIZE: 1
  port :local_rst => [:dff_rst_d1, :din]
  port :clk => [:dff_rst_d1, :clk]
  port [:dff_rst_d1, :q] => :reset_d1
  port :se => [:dff_rst_d1, :se]
  port :dff_rst_d1_si => [:dff_rst_d1, :si]

  instance :dffre_tt_init0, DffreS107, SIZE: 1
  port :tt_init_en => [:dffre_tt_init0, :din]
  port :dffre_tt_init0_rst => [:dffre_tt_init0, :rst]
  port :tt_init_en => [:dffre_tt_init0, :en]
  port :clk => [:dffre_tt_init0, :clk]
  port [:dffre_tt_init0, :q] => :dffre_tt_init0_q
  port :se => [:dffre_tt_init0, :se]
  port :dffre_tt_init0_si => [:dffre_tt_init0, :si]

  instance :dffre_tt_init1, DffreS107, SIZE: 1
  port :tt_init_en => [:dffre_tt_init1, :din]
  port :dffre_tt_init1_rst => [:dffre_tt_init1, :rst]
  port :tt_init_en => [:dffre_tt_init1, :en]
  port :clk => [:dffre_tt_init1, :clk]
  port [:dffre_tt_init1, :q] => :dffre_tt_init1_q
  port :se => [:dffre_tt_init1, :se]
  port :dffre_tt_init1_si => [:dffre_tt_init1, :si]

  instance :dffre_tt_init2, DffreS107, SIZE: 1
  port :tt_init_en => [:dffre_tt_init2, :din]
  port :dffre_tt_init2_rst => [:dffre_tt_init2, :rst]
  port :tt_init_en => [:dffre_tt_init2, :en]
  port :clk => [:dffre_tt_init2, :clk]
  port [:dffre_tt_init2, :q] => :dffre_tt_init2_q
  port :se => [:dffre_tt_init2, :se]
  port :dffre_tt_init2_si => [:dffre_tt_init2, :si]

  instance :dffre_tt_init3, DffreS107, SIZE: 1
  port :tt_init_en => [:dffre_tt_init3, :din]
  port :dffre_tt_init3_rst => [:dffre_tt_init3, :rst]
  port :tt_init_en => [:dffre_tt_init3, :en]
  port :clk => [:dffre_tt_init3, :clk]
  port [:dffre_tt_init3, :q] => :dffre_tt_init3_q
  port :se => [:dffre_tt_init3, :se]
  port :dffre_tt_init3_si => [:dffre_tt_init3, :si]

  instance :dff_tpc_rw_e, DffS0, SIZE: 1
  port :tpc_rw_d => [:dff_tpc_rw_e, :din]
  port :clk => [:dff_tpc_rw_e, :clk]
  port [:dff_tpc_rw_e, :q] => :tpc_rw_e
  port :se => [:dff_tpc_rw_e, :se]
  port :dff_tpc_rw_e_si => [:dff_tpc_rw_e, :si]

  instance :dff_tnpc_rw_e, DffS0, SIZE: 1
  port :tnpc_rw_d => [:dff_tnpc_rw_e, :din]
  port :clk => [:dff_tnpc_rw_e, :clk]
  port [:dff_tnpc_rw_e, :q] => :tnpc_rw_e
  port :se => [:dff_tnpc_rw_e, :se]
  port :dff_tnpc_rw_e_si => [:dff_tnpc_rw_e, :si]

  instance :dff_tstate_rw_e, DffS0, SIZE: 1
  port :tstate_rw_d => [:dff_tstate_rw_e, :din]
  port :clk => [:dff_tstate_rw_e, :clk]
  port [:dff_tstate_rw_e, :q] => :tstate_rw_e
  port :se => [:dff_tstate_rw_e, :se]
  port :dff_tstate_rw_e_si => [:dff_tstate_rw_e, :si]

  instance :dff_ttype_rw_e, DffS0, SIZE: 1
  port :ttype_rw_d => [:dff_ttype_rw_e, :din]
  port :clk => [:dff_ttype_rw_e, :clk]
  port [:dff_ttype_rw_e, :q] => :ttype_rw_e
  port :se => [:dff_ttype_rw_e, :se]
  port :dff_ttype_rw_e_si => [:dff_ttype_rw_e, :si]

  instance :dff_tick_rw_e, DffS0, SIZE: 1
  port :tick_rw_d => [:dff_tick_rw_e, :din]
  port :clk => [:dff_tick_rw_e, :clk]
  port [:dff_tick_rw_e, :q] => :tick_rw_e
  port :se => [:dff_tick_rw_e, :se]
  port :dff_tick_rw_e_si => [:dff_tick_rw_e, :si]

  instance :dff_tick_npriv_r_e, DffS0, SIZE: 1
  port :tick_npriv_r_d => [:dff_tick_npriv_r_e, :din]
  port :clk => [:dff_tick_npriv_r_e, :clk]
  port [:dff_tick_npriv_r_e, :q] => :tick_npriv_r_e
  port :se => [:dff_tick_npriv_r_e, :se]
  port :dff_tick_npriv_r_e_si => [:dff_tick_npriv_r_e, :si]

  instance :dff_tickcmp_rw_e, DffS0, SIZE: 1
  port :tickcmp_rw_d => [:dff_tickcmp_rw_e, :din]
  port :clk => [:dff_tickcmp_rw_e, :clk]
  port [:dff_tickcmp_rw_e, :q] => :tickcmp_rw_e
  port :se => [:dff_tickcmp_rw_e, :se]
  port :dff_tickcmp_rw_e_si => [:dff_tickcmp_rw_e, :si]

  instance :dff_tba_rw_e, DffS0, SIZE: 1
  port :tba_rw_d => [:dff_tba_rw_e, :din]
  port :clk => [:dff_tba_rw_e, :clk]
  port [:dff_tba_rw_e, :q] => :tba_rw_e
  port :se => [:dff_tba_rw_e, :se]
  port :dff_tba_rw_e_si => [:dff_tba_rw_e, :si]

  instance :dff_pstate_rw_e, DffS0, SIZE: 1
  port :pstate_rw_d => [:dff_pstate_rw_e, :din]
  port :clk => [:dff_pstate_rw_e, :clk]
  port [:dff_pstate_rw_e, :q] => :pstate_rw_e
  port :se => [:dff_pstate_rw_e, :se]
  port :dff_pstate_rw_e_si => [:dff_pstate_rw_e, :si]

  instance :dff_tl_rw_d_e, DffS0, SIZE: 1
  port :tl_rw_d => [:dff_tl_rw_d_e, :din]
  port :clk => [:dff_tl_rw_d_e, :clk]
  port [:dff_tl_rw_d_e, :q] => :tl_rw_e
  port :se => [:dff_tl_rw_d_e, :se]
  port :dff_tl_rw_d_e_si => [:dff_tl_rw_d_e, :si]

  instance :dff_pil_rw_d_e, DffS0, SIZE: 1
  port :pil_rw_d => [:dff_pil_rw_d_e, :din]
  port :clk => [:dff_pil_rw_d_e, :clk]
  port [:dff_pil_rw_d_e, :q] => :pil_rw_e
  port :se => [:dff_pil_rw_d_e, :se]
  port :dff_pil_rw_d_e_si => [:dff_pil_rw_d_e, :si]

  instance :dff_set_sftint_e, DffS0, SIZE: 1
  port :set_sftint_d => [:dff_set_sftint_e, :din]
  port :clk => [:dff_set_sftint_e, :clk]
  port [:dff_set_sftint_e, :q] => :set_sftint_e
  port :se => [:dff_set_sftint_e, :se]
  port :dff_set_sftint_e_si => [:dff_set_sftint_e, :si]

  instance :dff_clr_sftint_e, DffS0, SIZE: 1
  port :clr_sftint_d => [:dff_clr_sftint_e, :din]
  port :clk => [:dff_clr_sftint_e, :clk]
  port [:dff_clr_sftint_e, :q] => :clr_sftint_e
  port :se => [:dff_clr_sftint_e, :se]
  port :dff_clr_sftint_e_si => [:dff_clr_sftint_e, :si]

  instance :dff_sftint_rg_rw_e, DffS0, SIZE: 1
  port :sftint_rg_rw_d => [:dff_sftint_rg_rw_e, :din]
  port :clk => [:dff_sftint_rg_rw_e, :clk]
  port [:dff_sftint_rg_rw_e, :q] => :sftint_rg_rw_e
  port :se => [:dff_sftint_rg_rw_e, :se]
  port :dff_sftint_rg_rw_e_si => [:dff_sftint_rg_rw_e, :si]

  instance :dff_pcr_rsr_e, DffS0, SIZE: 1
  port :pcr_rsr_d => [:dff_pcr_rsr_e, :din]
  port :clk => [:dff_pcr_rsr_e, :clk]
  port [:dff_pcr_rsr_e, :q] => :pcr_rsr_e
  port :se => [:dff_pcr_rsr_e, :se]
  port :dff_pcr_rsr_e_si => [:dff_pcr_rsr_e, :si]

  instance :dff_pic_rsr_e, DffS0, SIZE: 1
  port :pic_rsr_d => [:dff_pic_rsr_e, :din]
  port :clk => [:dff_pic_rsr_e, :clk]
  port [:dff_pic_rsr_e, :q] => :pic_rsr_e
  port :se => [:dff_pic_rsr_e, :se]
  port :dff_pic_rsr_e_si => [:dff_pic_rsr_e, :si]

  instance :dff_stickcmp_rw_e, DffS0, SIZE: 1
  port :stickcmp_rw_d => [:dff_stickcmp_rw_e, :din]
  port :clk => [:dff_stickcmp_rw_e, :clk]
  port [:dff_stickcmp_rw_e, :q] => :stickcmp_rw_e
  port :se => [:dff_stickcmp_rw_e, :se]
  port :dff_stickcmp_rw_e_si => [:dff_stickcmp_rw_e, :si]

  instance :dff_tpc_rw_m, DffS0, SIZE: 1
  port :tpc_rw_e => [:dff_tpc_rw_m, :din]
  port :clk => [:dff_tpc_rw_m, :clk]
  port [:dff_tpc_rw_m, :q] => :tpc_rw_m
  port :se => [:dff_tpc_rw_m, :se]
  port :dff_tpc_rw_m_si => [:dff_tpc_rw_m, :si]

  instance :dff_tnpc_rw_m, DffS0, SIZE: 1
  port :tnpc_rw_e => [:dff_tnpc_rw_m, :din]
  port :clk => [:dff_tnpc_rw_m, :clk]
  port [:dff_tnpc_rw_m, :q] => :tnpc_rw_m
  port :se => [:dff_tnpc_rw_m, :se]
  port :dff_tnpc_rw_m_si => [:dff_tnpc_rw_m, :si]

  instance :dff_tstate_rw_m, DffS0, SIZE: 1
  port :tstate_rw_e => [:dff_tstate_rw_m, :din]
  port :clk => [:dff_tstate_rw_m, :clk]
  port [:dff_tstate_rw_m, :q] => :tstate_rw_m
  port :se => [:dff_tstate_rw_m, :se]
  port :dff_tstate_rw_m_si => [:dff_tstate_rw_m, :si]

  instance :dff_ttype_rw_m, DffS0, SIZE: 1
  port :ttype_rw_e => [:dff_ttype_rw_m, :din]
  port :clk => [:dff_ttype_rw_m, :clk]
  port [:dff_ttype_rw_m, :q] => :ttype_rw_m
  port :se => [:dff_ttype_rw_m, :se]
  port :dff_ttype_rw_m_si => [:dff_ttype_rw_m, :si]

  instance :dff_tick_rw_m, DffS0, SIZE: 1
  port :tick_rw_e => [:dff_tick_rw_m, :din]
  port :clk => [:dff_tick_rw_m, :clk]
  port [:dff_tick_rw_m, :q] => :tick_rw_m
  port :se => [:dff_tick_rw_m, :se]
  port :dff_tick_rw_m_si => [:dff_tick_rw_m, :si]

  instance :dff_tick_npriv_r_m, DffS0, SIZE: 1
  port :tick_npriv_r_e => [:dff_tick_npriv_r_m, :din]
  port :clk => [:dff_tick_npriv_r_m, :clk]
  port [:dff_tick_npriv_r_m, :q] => :tick_npriv_r_m
  port :se => [:dff_tick_npriv_r_m, :se]
  port :dff_tick_npriv_r_m_si => [:dff_tick_npriv_r_m, :si]

  instance :dff_tickcmp_rw_m, DffS0, SIZE: 1
  port :tickcmp_rw_e => [:dff_tickcmp_rw_m, :din]
  port :clk => [:dff_tickcmp_rw_m, :clk]
  port [:dff_tickcmp_rw_m, :q] => :tickcmp_rw_m
  port :se => [:dff_tickcmp_rw_m, :se]
  port :dff_tickcmp_rw_m_si => [:dff_tickcmp_rw_m, :si]

  instance :dff_htickcmp_rw_m_m, DffS0, SIZE: 1
  port :tlu_htickcmp_rw_e => [:dff_htickcmp_rw_m_m, :din]
  port :clk => [:dff_htickcmp_rw_m_m, :clk]
  port [:dff_htickcmp_rw_m_m, :q] => :htickcmp_rw_m
  port :se => [:dff_htickcmp_rw_m_m, :se]
  port :dff_htickcmp_rw_m_m_si => [:dff_htickcmp_rw_m_m, :si]

  instance :dff_tba_rw_m, DffS0, SIZE: 1
  port :tba_rw_e => [:dff_tba_rw_m, :din]
  port :clk => [:dff_tba_rw_m, :clk]
  port [:dff_tba_rw_m, :q] => :tba_rw_m
  port :se => [:dff_tba_rw_m, :se]
  port :dff_tba_rw_m_si => [:dff_tba_rw_m, :si]

  instance :dff_pstate_rw_m, DffS0, SIZE: 1
  port :pstate_rw_e => [:dff_pstate_rw_m, :din]
  port :clk => [:dff_pstate_rw_m, :clk]
  port [:dff_pstate_rw_m, :q] => :pstate_rw_m
  port :se => [:dff_pstate_rw_m, :se]
  port :dff_pstate_rw_m_si => [:dff_pstate_rw_m, :si]

  instance :dff_tl_rw_m, DffS0, SIZE: 1
  port :tl_rw_e => [:dff_tl_rw_m, :din]
  port :clk => [:dff_tl_rw_m, :clk]
  port [:dff_tl_rw_m, :q] => :tl_rw_m
  port :se => [:dff_tl_rw_m, :se]
  port :dff_tl_rw_m_si => [:dff_tl_rw_m, :si]

  instance :dff_pil_rw_m, DffS0, SIZE: 1
  port :pil_rw_e => [:dff_pil_rw_m, :din]
  port :clk => [:dff_pil_rw_m, :clk]
  port [:dff_pil_rw_m, :q] => :pil_rw_m
  port :se => [:dff_pil_rw_m, :se]
  port :dff_pil_rw_m_si => [:dff_pil_rw_m, :si]

  instance :dff_set_sftint_m, DffS0, SIZE: 1
  port :set_sftint_e => [:dff_set_sftint_m, :din]
  port :clk => [:dff_set_sftint_m, :clk]
  port [:dff_set_sftint_m, :q] => :set_sftint_m
  port :se => [:dff_set_sftint_m, :se]
  port :dff_set_sftint_m_si => [:dff_set_sftint_m, :si]

  instance :dff_clr_sftint_m, DffS0, SIZE: 1
  port :clr_sftint_e => [:dff_clr_sftint_m, :din]
  port :clk => [:dff_clr_sftint_m, :clk]
  port [:dff_clr_sftint_m, :q] => :clr_sftint_m
  port :se => [:dff_clr_sftint_m, :se]
  port :dff_clr_sftint_m_si => [:dff_clr_sftint_m, :si]

  instance :dff_sftint_rg_rw_m, DffS0, SIZE: 1
  port :sftint_rg_rw_e => [:dff_sftint_rg_rw_m, :din]
  port :clk => [:dff_sftint_rg_rw_m, :clk]
  port [:dff_sftint_rg_rw_m, :q] => :sftint_rg_rw_m
  port :se => [:dff_sftint_rg_rw_m, :se]
  port :dff_sftint_rg_rw_m_si => [:dff_sftint_rg_rw_m, :si]

  instance :dff_wsr_inst_m, DffS0, SIZE: 1
  port :wsr_inst_e => [:dff_wsr_inst_m, :din]
  port :clk => [:dff_wsr_inst_m, :clk]
  port [:dff_wsr_inst_m, :q] => :wsr_inst_m
  port :se => [:dff_wsr_inst_m, :se]
  port :dff_wsr_inst_m_si => [:dff_wsr_inst_m, :si]

  instance :dff_stickcmp_rw_m, DffS0, SIZE: 1
  port :stickcmp_rw_e => [:dff_stickcmp_rw_m, :din]
  port :clk => [:dff_stickcmp_rw_m, :clk]
  port [:dff_stickcmp_rw_m, :q] => :stickcmp_rw_m
  port :se => [:dff_stickcmp_rw_m, :se]
  port :dff_stickcmp_rw_m_si => [:dff_stickcmp_rw_m, :si]

  instance :dff_tpc_rw_g, DffS0, SIZE: 1
  port :tpc_rw_m => [:dff_tpc_rw_g, :din]
  port :clk => [:dff_tpc_rw_g, :clk]
  port [:dff_tpc_rw_g, :q] => :tpc_rw_g
  port :se => [:dff_tpc_rw_g, :se]
  port :dff_tpc_rw_g_si => [:dff_tpc_rw_g, :si]

  instance :dff_tnpc_rw_g, DffS0, SIZE: 1
  port :tnpc_rw_m => [:dff_tnpc_rw_g, :din]
  port :clk => [:dff_tnpc_rw_g, :clk]
  port [:dff_tnpc_rw_g, :q] => :tnpc_rw_g
  port :se => [:dff_tnpc_rw_g, :se]
  port :dff_tnpc_rw_g_si => [:dff_tnpc_rw_g, :si]

  instance :dff_tstate_rw_g, DffS0, SIZE: 1
  port :tstate_rw_m => [:dff_tstate_rw_g, :din]
  port :clk => [:dff_tstate_rw_g, :clk]
  port [:dff_tstate_rw_g, :q] => :tstate_rw_g
  port :se => [:dff_tstate_rw_g, :se]
  port :dff_tstate_rw_g_si => [:dff_tstate_rw_g, :si]

  instance :dff_ttype_rw_g, DffS0, SIZE: 1
  port :ttype_rw_m => [:dff_ttype_rw_g, :din]
  port :clk => [:dff_ttype_rw_g, :clk]
  port [:dff_ttype_rw_g, :q] => :ttype_rw_g
  port :se => [:dff_ttype_rw_g, :se]
  port :dff_ttype_rw_g_si => [:dff_ttype_rw_g, :si]

  instance :dff_tick_rw_g, DffS0, SIZE: 1
  port :tick_rw_m => [:dff_tick_rw_g, :din]
  port :clk => [:dff_tick_rw_g, :clk]
  port [:dff_tick_rw_g, :q] => :tick_rw_g
  port :se => [:dff_tick_rw_g, :se]
  port :dff_tick_rw_g_si => [:dff_tick_rw_g, :si]

  instance :dff_tick_npriv_r_g, DffS0, SIZE: 1
  port :tick_npriv_r_m => [:dff_tick_npriv_r_g, :din]
  port :clk => [:dff_tick_npriv_r_g, :clk]
  port [:dff_tick_npriv_r_g, :q] => :tick_npriv_r_g
  port :se => [:dff_tick_npriv_r_g, :se]
  port :dff_tick_npriv_r_g_si => [:dff_tick_npriv_r_g, :si]

  instance :dff_tickcmp_rw_g, DffS0, SIZE: 1
  port :tickcmp_rw_m => [:dff_tickcmp_rw_g, :din]
  port :clk => [:dff_tickcmp_rw_g, :clk]
  port [:dff_tickcmp_rw_g, :q] => :tickcmp_rw_g
  port :se => [:dff_tickcmp_rw_g, :se]
  port :dff_tickcmp_rw_g_si => [:dff_tickcmp_rw_g, :si]

  instance :dff_htickcmp_rw_m_g, DffS0, SIZE: 1
  port :htickcmp_rw_m => [:dff_htickcmp_rw_m_g, :din]
  port :clk => [:dff_htickcmp_rw_m_g, :clk]
  port [:dff_htickcmp_rw_m_g, :q] => :htickcmp_rw_g
  port :se => [:dff_htickcmp_rw_m_g, :se]
  port :dff_htickcmp_rw_m_g_si => [:dff_htickcmp_rw_m_g, :si]

  instance :dff_tba_rw_g, DffS0, SIZE: 1
  port :tba_rw_m => [:dff_tba_rw_g, :din]
  port :clk => [:dff_tba_rw_g, :clk]
  port [:dff_tba_rw_g, :q] => :tba_rw_g
  port :se => [:dff_tba_rw_g, :se]
  port :dff_tba_rw_g_si => [:dff_tba_rw_g, :si]

  instance :dff_pstate_rw_g, DffS0, SIZE: 1
  port :pstate_rw_m => [:dff_pstate_rw_g, :din]
  port :clk => [:dff_pstate_rw_g, :clk]
  port [:dff_pstate_rw_g, :q] => :pstate_rw_g
  port :se => [:dff_pstate_rw_g, :se]
  port :dff_pstate_rw_g_si => [:dff_pstate_rw_g, :si]

  instance :dff_pstate_rw_w2, DffS0, SIZE: 1
  port :pstate_rw_g => [:dff_pstate_rw_w2, :din]
  port :clk => [:dff_pstate_rw_w2, :clk]
  port [:dff_pstate_rw_w2, :q] => :pstate_rw_w2
  port :se => [:dff_pstate_rw_w2, :se]
  port :dff_pstate_rw_w2_si => [:dff_pstate_rw_w2, :si]

  instance :dff_tl_rw_g, DffS0, SIZE: 1
  port :tl_rw_m => [:dff_tl_rw_g, :din]
  port :clk => [:dff_tl_rw_g, :clk]
  port [:dff_tl_rw_g, :q] => :tl_rw_g
  port :se => [:dff_tl_rw_g, :se]
  port :dff_tl_rw_g_si => [:dff_tl_rw_g, :si]

  instance :dff_tl_rw_w2, DffS0, SIZE: 1
  port :tl_rw_g => [:dff_tl_rw_w2, :din]
  port :clk => [:dff_tl_rw_w2, :clk]
  port [:dff_tl_rw_w2, :q] => :tl_rw_w2
  port :se => [:dff_tl_rw_w2, :se]
  port :dff_tl_rw_w2_si => [:dff_tl_rw_w2, :si]

  instance :dff_pil_rw_g, DffS0, SIZE: 1
  port :pil_rw_m => [:dff_pil_rw_g, :din]
  port :clk => [:dff_pil_rw_g, :clk]
  port [:dff_pil_rw_g, :q] => :pil_rw_g
  port :se => [:dff_pil_rw_g, :se]
  port :dff_pil_rw_g_si => [:dff_pil_rw_g, :si]

  instance :dff_tpc_rw_w2, DffS0, SIZE: 1
  port :tpc_rw_g => [:dff_tpc_rw_w2, :din]
  port :clk => [:dff_tpc_rw_w2, :clk]
  port [:dff_tpc_rw_w2, :q] => :tpc_rw_w2
  port :se => [:dff_tpc_rw_w2, :se]
  port :dff_tpc_rw_w2_si => [:dff_tpc_rw_w2, :si]

  instance :dff_tnpc_rw_w2, DffS0, SIZE: 1
  port :tnpc_rw_g => [:dff_tnpc_rw_w2, :din]
  port :clk => [:dff_tnpc_rw_w2, :clk]
  port [:dff_tnpc_rw_w2, :q] => :tnpc_rw_w2
  port :se => [:dff_tnpc_rw_w2, :se]
  port :dff_tnpc_rw_w2_si => [:dff_tnpc_rw_w2, :si]

  instance :dff_tstate_rw_w2, DffS0, SIZE: 1
  port :tstate_rw_g => [:dff_tstate_rw_w2, :din]
  port :clk => [:dff_tstate_rw_w2, :clk]
  port [:dff_tstate_rw_w2, :q] => :tstate_rw_w2
  port :se => [:dff_tstate_rw_w2, :se]
  port :dff_tstate_rw_w2_si => [:dff_tstate_rw_w2, :si]

  instance :dff_ttype_rw_w2, DffS0, SIZE: 1
  port :ttype_rw_g => [:dff_ttype_rw_w2, :din]
  port :clk => [:dff_ttype_rw_w2, :clk]
  port [:dff_ttype_rw_w2, :q] => :ttype_rw_w2
  port :se => [:dff_ttype_rw_w2, :se]
  port :dff_ttype_rw_w2_si => [:dff_ttype_rw_w2, :si]

  instance :dff_htstate_rw_w2, DffS0, SIZE: 1
  port :tlu_htstate_rw_g => [:dff_htstate_rw_w2, :din]
  port :clk => [:dff_htstate_rw_w2, :clk]
  port [:dff_htstate_rw_w2, :q] => :htstate_rw_w2
  port :se => [:dff_htstate_rw_w2, :se]
  port :dff_htstate_rw_w2_si => [:dff_htstate_rw_w2, :si]

  instance :dff_set_sftint_g, DffS0, SIZE: 1
  port :set_sftint_m => [:dff_set_sftint_g, :din]
  port :clk => [:dff_set_sftint_g, :clk]
  port [:dff_set_sftint_g, :q] => :set_sftint_g
  port :se => [:dff_set_sftint_g, :se]
  port :dff_set_sftint_g_si => [:dff_set_sftint_g, :si]

  instance :dff_clr_sftint_g, DffS0, SIZE: 1
  port :clr_sftint_m => [:dff_clr_sftint_g, :din]
  port :clk => [:dff_clr_sftint_g, :clk]
  port [:dff_clr_sftint_g, :q] => :clr_sftint_g
  port :se => [:dff_clr_sftint_g, :se]
  port :dff_clr_sftint_g_si => [:dff_clr_sftint_g, :si]

  instance :dff_sftint_rg_rw_g, DffS0, SIZE: 1
  port :sftint_rg_rw_m => [:dff_sftint_rg_rw_g, :din]
  port :clk => [:dff_sftint_rg_rw_g, :clk]
  port [:dff_sftint_rg_rw_g, :q] => :sftint_rg_rw_g
  port :se => [:dff_sftint_rg_rw_g, :se]
  port :dff_sftint_rg_rw_g_si => [:dff_sftint_rg_rw_g, :si]

  instance :dff_wsr_inst_g, DffS0, SIZE: 1
  port :wsr_inst_m => [:dff_wsr_inst_g, :din]
  port :clk => [:dff_wsr_inst_g, :clk]
  port [:dff_wsr_inst_g, :q] => :wsr_inst_g_unflushed
  port :se => [:dff_wsr_inst_g, :se]
  port :dff_wsr_inst_g_si => [:dff_wsr_inst_g, :si]

  instance :dff_wsr_inst_w2, DffS0, SIZE: 1
  port :wsr_inst_g => [:dff_wsr_inst_w2, :din]
  port :clk => [:dff_wsr_inst_w2, :clk]
  port [:dff_wsr_inst_w2, :q] => :wsr_inst_w2
  port :se => [:dff_wsr_inst_w2, :se]
  port :dff_wsr_inst_w2_si => [:dff_wsr_inst_w2, :si]

  instance :dff_tlu_gl_rw_g, DffS0, SIZE: 1
  port :tlu_gl_rw_m => [:dff_tlu_gl_rw_g, :din]
  port :clk => [:dff_tlu_gl_rw_g, :clk]
  port [:dff_tlu_gl_rw_g, :q] => :tlu_gl_rw_g
  port :se => [:dff_tlu_gl_rw_g, :se]
  port :dff_tlu_gl_rw_g_si => [:dff_tlu_gl_rw_g, :si]

  instance :dff_stickcmp_rw_g, DffS0, SIZE: 1
  port :stickcmp_rw_m => [:dff_stickcmp_rw_g, :din]
  port :clk => [:dff_stickcmp_rw_g, :clk]
  port [:dff_stickcmp_rw_g, :q] => :stickcmp_rw_g
  port :se => [:dff_stickcmp_rw_g, :se]
  port :dff_stickcmp_rw_g_si => [:dff_stickcmp_rw_g, :si]

  instance :dffr_tckctr_cnt, DffrS353, SIZE: 2
  port :tckctr_in => [:dffr_tckctr_cnt, :din]
  port :clk => [:dffr_tckctr_cnt, :clk]
  port :dffr_tckctr_cnt_rst => [:dffr_tckctr_cnt, :rst]
  port [:dffr_tckctr_cnt, :q] => :dffr_tckctr_cnt_q
  port :se => [:dffr_tckctr_cnt, :se]
  port :dffr_tckctr_cnt_si => [:dffr_tckctr_cnt, :si]

  instance :dffe_npt0, DffeS113, SIZE: 1
  port :tick_ctl_din => [:dffe_npt0, :din]
  port :dffe_npt0_en => [:dffe_npt0, :en]
  port :clk => [:dffe_npt0, :clk]
  port [:dffe_npt0, :q] => :tick_npt0
  port :se => [:dffe_npt0, :se]
  port :dffe_npt0_si => [:dffe_npt0, :si]

  instance :dffe_npt1, DffeS113, SIZE: 1
  port :tick_ctl_din => [:dffe_npt1, :din]
  port :dffe_npt1_en => [:dffe_npt1, :en]
  port :clk => [:dffe_npt1, :clk]
  port [:dffe_npt1, :q] => :tick_npt1
  port :se => [:dffe_npt1, :se]
  port :dffe_npt1_si => [:dffe_npt1, :si]

  instance :dffe_npt2, DffeS113, SIZE: 1
  port :tick_ctl_din => [:dffe_npt2, :din]
  port :dffe_npt2_en => [:dffe_npt2, :en]
  port :clk => [:dffe_npt2, :clk]
  port [:dffe_npt2, :q] => :tick_npt2
  port :se => [:dffe_npt2, :se]
  port :dffe_npt2_si => [:dffe_npt2, :si]

  instance :dffe_npt3, DffeS113, SIZE: 1
  port :tick_ctl_din => [:dffe_npt3, :din]
  port :dffe_npt3_en => [:dffe_npt3, :en]
  port :clk => [:dffe_npt3, :clk]
  port [:dffe_npt3, :q] => :tick_npt3
  port :se => [:dffe_npt3, :se]
  port :dffe_npt3_si => [:dffe_npt3, :si]

  instance :dffr_sftint_cnt, DffrS353, SIZE: 2
  port :sftintctr_incr => [:dffr_sftint_cnt, :din]
  port :clk => [:dffr_sftint_cnt, :clk]
  port :local_rst => [:dffr_sftint_cnt, :rst]
  port [:dffr_sftint_cnt, :q] => :dffr_sftint_cnt_q
  port :se => [:dffr_sftint_cnt, :se]
  port :dffr_sftint_cnt_si => [:dffr_sftint_cnt, :si]

  instance :dffr_sftint_user_update_w2, DffrS246, SIZE: 1
  port :sftint_user_update_g => [:dffr_sftint_user_update_w2, :din]
  port :clk => [:dffr_sftint_user_update_w2, :clk]
  port :local_rst => [:dffr_sftint_user_update_w2, :rst]
  port [:dffr_sftint_user_update_w2, :q] => :sftint_user_update_w2
  port :se => [:dffr_sftint_user_update_w2, :se]
  port :dffr_sftint_user_update_w2_si => [:dffr_sftint_user_update_w2, :si]

  instance :dffr_sftint_pend_wait_0, DffrS246, SIZE: 1
  port :dffr_sftint_pend_wait_0_din => [:dffr_sftint_pend_wait_0, :din]
  port :clk => [:dffr_sftint_pend_wait_0, :clk]
  port :dffr_sftint_pend_wait_0_rst => [:dffr_sftint_pend_wait_0, :rst]
  port [:dffr_sftint_pend_wait_0, :q] => :dffr_sftint_pend_wait_0_q
  port :se => [:dffr_sftint_pend_wait_0, :se]
  port :dffr_sftint_pend_wait_0_si => [:dffr_sftint_pend_wait_0, :si]

  instance :dffr_sftint_pend_wait_1, DffrS246, SIZE: 1
  port :dffr_sftint_pend_wait_1_din => [:dffr_sftint_pend_wait_1, :din]
  port :clk => [:dffr_sftint_pend_wait_1, :clk]
  port :dffr_sftint_pend_wait_1_rst => [:dffr_sftint_pend_wait_1, :rst]
  port [:dffr_sftint_pend_wait_1, :q] => :dffr_sftint_pend_wait_1_q
  port :se => [:dffr_sftint_pend_wait_1, :se]
  port :dffr_sftint_pend_wait_1_si => [:dffr_sftint_pend_wait_1, :si]

  instance :dffr_sftint_pend_wait_2, DffrS246, SIZE: 1
  port :dffr_sftint_pend_wait_2_din => [:dffr_sftint_pend_wait_2, :din]
  port :clk => [:dffr_sftint_pend_wait_2, :clk]
  port :dffr_sftint_pend_wait_2_rst => [:dffr_sftint_pend_wait_2, :rst]
  port [:dffr_sftint_pend_wait_2, :q] => :dffr_sftint_pend_wait_2_q
  port :se => [:dffr_sftint_pend_wait_2, :se]
  port :dffr_sftint_pend_wait_2_si => [:dffr_sftint_pend_wait_2, :si]

  instance :dffr_sftint_pend_wait_3, DffrS246, SIZE: 1
  port :dffr_sftint_pend_wait_3_din => [:dffr_sftint_pend_wait_3, :din]
  port :clk => [:dffr_sftint_pend_wait_3, :clk]
  port :dffr_sftint_pend_wait_3_rst => [:dffr_sftint_pend_wait_3, :rst]
  port [:dffr_sftint_pend_wait_3, :q] => :dffr_sftint_pend_wait_3_q
  port :se => [:dffr_sftint_pend_wait_3, :se]
  port :dffr_sftint_pend_wait_3_si => [:dffr_sftint_pend_wait_3, :si]

  instance :dffe_sftint_id0, DffeS, SIZE: 4
  port :tlu_sftint_id => [:dffe_sftint_id0, :din]
  port :dffe_sftint_id0_en => [:dffe_sftint_id0, :en]
  port :clk => [:dffe_sftint_id0, :clk]
  port [:dffe_sftint_id0, :q] => :dffe_sftint_id0_q
  port :se => [:dffe_sftint_id0, :se]
  port :dffe_sftint_id0_si => [:dffe_sftint_id0, :si]

  instance :dffe_sftint_id1, DffeS, SIZE: 4
  port :tlu_sftint_id => [:dffe_sftint_id1, :din]
  port :dffe_sftint_id1_en => [:dffe_sftint_id1, :en]
  port :clk => [:dffe_sftint_id1, :clk]
  port [:dffe_sftint_id1, :q] => :dffe_sftint_id1_q
  port :se => [:dffe_sftint_id1, :se]
  port :dffe_sftint_id1_si => [:dffe_sftint_id1, :si]

  instance :dffe_sftint_id2, DffeS, SIZE: 4
  port :tlu_sftint_id => [:dffe_sftint_id2, :din]
  port :dffe_sftint_id2_en => [:dffe_sftint_id2, :en]
  port :clk => [:dffe_sftint_id2, :clk]
  port [:dffe_sftint_id2, :q] => :dffe_sftint_id2_q
  port :se => [:dffe_sftint_id2, :se]
  port :dffe_sftint_id2_si => [:dffe_sftint_id2, :si]

  instance :dffe_sftint_id3, DffeS, SIZE: 4
  port :tlu_sftint_id => [:dffe_sftint_id3, :din]
  port :dffe_sftint_id3_en => [:dffe_sftint_id3, :en]
  port :clk => [:dffe_sftint_id3, :clk]
  port [:dffe_sftint_id3, :q] => :dffe_sftint_id3_q
  port :se => [:dffe_sftint_id3, :se]
  port :dffe_sftint_id3_si => [:dffe_sftint_id3, :si]

  instance :dffe_pil0, DffeS, SIZE: 4
  port :tlu_wsr_data_w => [:dffe_pil0, :din]
  port :pil0_en => [:dffe_pil0, :en]
  port :clk => [:dffe_pil0, :clk]
  port [:dffe_pil0, :q] => :dffe_pil0_q
  port :se => [:dffe_pil0, :se]
  port :dffe_pil0_si => [:dffe_pil0, :si]

  instance :dffe_pil1, DffeS, SIZE: 4
  port :tlu_wsr_data_w => [:dffe_pil1, :din]
  port :pil1_en => [:dffe_pil1, :en]
  port :clk => [:dffe_pil1, :clk]
  port [:dffe_pil1, :q] => :dffe_pil1_q
  port :se => [:dffe_pil1, :se]
  port :dffe_pil1_si => [:dffe_pil1, :si]

  instance :dffe_pil2, DffeS, SIZE: 4
  port :tlu_wsr_data_w => [:dffe_pil2, :din]
  port :pil2_en => [:dffe_pil2, :en]
  port :clk => [:dffe_pil2, :clk]
  port [:dffe_pil2, :q] => :dffe_pil2_q
  port :se => [:dffe_pil2, :se]
  port :dffe_pil2_si => [:dffe_pil2, :si]

  instance :dffe_pil3, DffeS, SIZE: 4
  port :tlu_wsr_data_w => [:dffe_pil3, :din]
  port :pil3_en => [:dffe_pil3, :en]
  port :clk => [:dffe_pil3, :clk]
  port [:dffe_pil3, :q] => :dffe_pil3_q
  port :se => [:dffe_pil3, :se]
  port :dffe_pil3_si => [:dffe_pil3, :si]

  instance :dff_stgim_g, DffS0, SIZE: 1
  port :ifu_tlu_immu_miss_m => [:dff_stgim_g, :din]
  port :clk => [:dff_stgim_g, :clk]
  port [:dff_stgim_g, :q] => :immu_miss_g
  port :se => [:dff_stgim_g, :se]
  port :dff_stgim_g_si => [:dff_stgim_g, :si]

  instance :dff_stgw2_0, DffS0, SIZE: 1
  port :thrd0_traps => [:dff_stgw2_0, :din]
  port :clk => [:dff_stgw2_0, :clk]
  port [:dff_stgw2_0, :q] => :thrd0_traps_w2
  port :se => [:dff_stgw2_0, :se]
  port :dff_stgw2_0_si => [:dff_stgw2_0, :si]

  instance :dff_wsr_trp_lvl0_data_w2, DffS67, SIZE: 3
  port :wsr_trp_lvl0_data_w => [:dff_wsr_trp_lvl0_data_w2, :din]
  port :clk => [:dff_wsr_trp_lvl0_data_w2, :clk]
  port [:dff_wsr_trp_lvl0_data_w2, :q] => :dff_wsr_trp_lvl0_data_w2_q
  port :se => [:dff_wsr_trp_lvl0_data_w2, :se]
  port :dff_wsr_trp_lvl0_data_w2_si => [:dff_wsr_trp_lvl0_data_w2, :si]

  instance :dffe_tl0, DffeS114, SIZE: 3
  port :trp_lvl0_new => [:dffe_tl0, :din]
  port :tl0_en => [:dffe_tl0, :en]
  port :clk => [:dffe_tl0, :clk]
  port [:dffe_tl0, :q] => :dffe_tl0_q
  port :se => [:dffe_tl0, :se]
  port :dffe_tl0_si => [:dffe_tl0, :si]

  instance :dff_stgw2_1, DffS0, SIZE: 1
  port :thrd1_traps => [:dff_stgw2_1, :din]
  port :clk => [:dff_stgw2_1, :clk]
  port [:dff_stgw2_1, :q] => :thrd1_traps_w2
  port :se => [:dff_stgw2_1, :se]
  port :dff_stgw2_1_si => [:dff_stgw2_1, :si]

  instance :dff_wsr_trp_lvl1_data_w2, DffS67, SIZE: 3
  port :wsr_trp_lvl1_data_w => [:dff_wsr_trp_lvl1_data_w2, :din]
  port :clk => [:dff_wsr_trp_lvl1_data_w2, :clk]
  port [:dff_wsr_trp_lvl1_data_w2, :q] => :dff_wsr_trp_lvl1_data_w2_q
  port :se => [:dff_wsr_trp_lvl1_data_w2, :se]
  port :dff_wsr_trp_lvl1_data_w2_si => [:dff_wsr_trp_lvl1_data_w2, :si]

  instance :dffe_tl1, DffeS114, SIZE: 3
  port :trp_lvl1_new => [:dffe_tl1, :din]
  port :tl1_en => [:dffe_tl1, :en]
  port :clk => [:dffe_tl1, :clk]
  port [:dffe_tl1, :q] => :dffe_tl1_q
  port :se => [:dffe_tl1, :se]
  port :dffe_tl1_si => [:dffe_tl1, :si]

  instance :dff_stgw2_2, DffS0, SIZE: 1
  port :thrd2_traps => [:dff_stgw2_2, :din]
  port :clk => [:dff_stgw2_2, :clk]
  port [:dff_stgw2_2, :q] => :thrd2_traps_w2
  port :se => [:dff_stgw2_2, :se]
  port :dff_stgw2_2_si => [:dff_stgw2_2, :si]

  instance :dff_wsr_trp_lvl2_data_w2, DffS67, SIZE: 3
  port :wsr_trp_lvl2_data_w => [:dff_wsr_trp_lvl2_data_w2, :din]
  port :clk => [:dff_wsr_trp_lvl2_data_w2, :clk]
  port [:dff_wsr_trp_lvl2_data_w2, :q] => :dff_wsr_trp_lvl2_data_w2_q
  port :se => [:dff_wsr_trp_lvl2_data_w2, :se]
  port :dff_wsr_trp_lvl2_data_w2_si => [:dff_wsr_trp_lvl2_data_w2, :si]

  instance :dffe_tl2, DffeS114, SIZE: 3
  port :trp_lvl2_new => [:dffe_tl2, :din]
  port :tl2_en => [:dffe_tl2, :en]
  port :clk => [:dffe_tl2, :clk]
  port [:dffe_tl2, :q] => :dffe_tl2_q
  port :se => [:dffe_tl2, :se]
  port :dffe_tl2_si => [:dffe_tl2, :si]

  instance :dff_stgw2_3, DffS0, SIZE: 1
  port :thrd3_traps => [:dff_stgw2_3, :din]
  port :clk => [:dff_stgw2_3, :clk]
  port [:dff_stgw2_3, :q] => :thrd3_traps_w2
  port :se => [:dff_stgw2_3, :se]
  port :dff_stgw2_3_si => [:dff_stgw2_3, :si]

  instance :dff_wsr_trp_lvl3_data_w2, DffS67, SIZE: 3
  port :wsr_trp_lvl3_data_w => [:dff_wsr_trp_lvl3_data_w2, :din]
  port :clk => [:dff_wsr_trp_lvl3_data_w2, :clk]
  port [:dff_wsr_trp_lvl3_data_w2, :q] => :dff_wsr_trp_lvl3_data_w2_q
  port :se => [:dff_wsr_trp_lvl3_data_w2, :se]
  port :dff_wsr_trp_lvl3_data_w2_si => [:dff_wsr_trp_lvl3_data_w2, :si]

  instance :dffe_tl3, DffeS114, SIZE: 3
  port :trp_lvl3_new => [:dffe_tl3, :din]
  port :tl3_en => [:dffe_tl3, :en]
  port :clk => [:dffe_tl3, :clk]
  port [:dffe_tl3, :q] => :dffe_tl3_q
  port :se => [:dffe_tl3, :se]
  port :dffe_tl3_si => [:dffe_tl3, :si]

  instance :dff_tlz_thread_data, DffS73, SIZE: 4
  port :tlz_thread_set => [:dff_tlz_thread_data, :din]
  port :clk => [:dff_tlz_thread_data, :clk]
  port [:dff_tlz_thread_data, :q] => :dff_tlz_thread_data_q
  port :se => [:dff_tlz_thread_data, :se]
  port :dff_tlz_thread_data_si => [:dff_tlz_thread_data, :si]

  instance :dffr_tlz_thread_0, DffreS107, SIZE: 1
  port :dffr_tlz_thread_0_din => [:dffr_tlz_thread_0, :din]
  port :dffr_tlz_thread_0_rst => [:dffr_tlz_thread_0, :rst]
  port :dffr_tlz_thread_0_en => [:dffr_tlz_thread_0, :en]
  port :clk => [:dffr_tlz_thread_0, :clk]
  port [:dffr_tlz_thread_0, :q] => :dffr_tlz_thread_0_q
  port :se => [:dffr_tlz_thread_0, :se]
  port :dffr_tlz_thread_0_si => [:dffr_tlz_thread_0, :si]

  instance :dffr_tlz_thread_1, DffreS107, SIZE: 1
  port :dffr_tlz_thread_1_din => [:dffr_tlz_thread_1, :din]
  port :dffr_tlz_thread_1_rst => [:dffr_tlz_thread_1, :rst]
  port :dffr_tlz_thread_1_en => [:dffr_tlz_thread_1, :en]
  port :clk => [:dffr_tlz_thread_1, :clk]
  port [:dffr_tlz_thread_1, :q] => :dffr_tlz_thread_1_q
  port :se => [:dffr_tlz_thread_1, :se]
  port :dffr_tlz_thread_1_si => [:dffr_tlz_thread_1, :si]

  instance :dffr_tlz_thread_2, DffreS107, SIZE: 1
  port :dffr_tlz_thread_2_din => [:dffr_tlz_thread_2, :din]
  port :dffr_tlz_thread_2_rst => [:dffr_tlz_thread_2, :rst]
  port :dffr_tlz_thread_2_en => [:dffr_tlz_thread_2, :en]
  port :clk => [:dffr_tlz_thread_2, :clk]
  port [:dffr_tlz_thread_2, :q] => :dffr_tlz_thread_2_q
  port :se => [:dffr_tlz_thread_2, :se]
  port :dffr_tlz_thread_2_si => [:dffr_tlz_thread_2, :si]

  instance :dffr_tlz_thread_3, DffreS107, SIZE: 1
  port :dffr_tlz_thread_3_din => [:dffr_tlz_thread_3, :din]
  port :dffr_tlz_thread_3_rst => [:dffr_tlz_thread_3, :rst]
  port :dffr_tlz_thread_3_en => [:dffr_tlz_thread_3, :en]
  port :clk => [:dffr_tlz_thread_3, :clk]
  port [:dffr_tlz_thread_3, :q] => :dffr_tlz_thread_3_q
  port :se => [:dffr_tlz_thread_3, :se]
  port :dffr_tlz_thread_3_si => [:dffr_tlz_thread_3, :si]

  instance :dffr_tlz_trap_g, DffrS247, SIZE: 4
  port :tlz_trap_m => [:dffr_tlz_trap_g, :din]
  port :clk => [:dffr_tlz_trap_g, :clk]
  port :local_rst => [:dffr_tlz_trap_g, :rst]
  port [:dffr_tlz_trap_g, :q] => :dffr_tlz_trap_g_q
  port :se => [:dffr_tlz_trap_g, :se]
  port :dffr_tlz_trap_g_si => [:dffr_tlz_trap_g, :si]

  instance :dffr_tlu_flush_all_w2, DffrS246, SIZE: 1
  port :tlu_flush_all_w => [:dffr_tlu_flush_all_w2, :din]
  port :clk => [:dffr_tlu_flush_all_w2, :clk]
  port :local_rst => [:dffr_tlu_flush_all_w2, :rst]
  port [:dffr_tlu_flush_all_w2, :q] => :tlu_flush_all_w2
  port :se => [:dffr_tlu_flush_all_w2, :se]
  port :dffr_tlu_flush_all_w2_si => [:dffr_tlu_flush_all_w2, :si]

  instance :dffr_lsu_ttype_vld_w2, DffrS246, SIZE: 1
  port :lsu_ttype_vld_w => [:dffr_lsu_ttype_vld_w2, :din]
  port :clk => [:dffr_lsu_ttype_vld_w2, :clk]
  port :local_rst => [:dffr_lsu_ttype_vld_w2, :rst]
  port [:dffr_lsu_ttype_vld_w2, :q] => :lsu_ttype_vld_w2
  port :se => [:dffr_lsu_ttype_vld_w2, :se]
  port :dffr_lsu_ttype_vld_w2_si => [:dffr_lsu_ttype_vld_w2, :si]

  instance :dffr_local_early_flush_pipe_w, DffrS246, SIZE: 1
  port :sync_trap_taken_m => [:dffr_local_early_flush_pipe_w, :din]
  port :clk => [:dffr_local_early_flush_pipe_w, :clk]
  port :local_rst => [:dffr_local_early_flush_pipe_w, :rst]
  port [:dffr_local_early_flush_pipe_w, :q] => :local_early_flush_pipe_w
  port :se => [:dffr_local_early_flush_pipe_w, :se]
  port :dffr_local_early_flush_pipe_w_si => [:dffr_local_early_flush_pipe_w, :si]

  instance :dffr_local_early_flush_pipe2_w, DffrS246, SIZE: 1
  port :sync_trap_taken_m => [:dffr_local_early_flush_pipe2_w, :din]
  port :clk => [:dffr_local_early_flush_pipe2_w, :clk]
  port :local_rst => [:dffr_local_early_flush_pipe2_w, :rst]
  port [:dffr_local_early_flush_pipe2_w, :q] => :local_early_flush_pipe2_w
  port :se => [:dffr_local_early_flush_pipe2_w, :se]
  port :dffr_local_early_flush_pipe2_w_si => [:dffr_local_early_flush_pipe2_w, :si]

  instance :dffr_local_early_flush_pipe3_w, DffrS246, SIZE: 1
  port :sync_trap_taken_m => [:dffr_local_early_flush_pipe3_w, :din]
  port :clk => [:dffr_local_early_flush_pipe3_w, :clk]
  port :local_rst => [:dffr_local_early_flush_pipe3_w, :rst]
  port [:dffr_local_early_flush_pipe3_w, :q] => :local_early_flush_pipe3_w
  port :se => [:dffr_local_early_flush_pipe3_w, :se]
  port :dffr_local_early_flush_pipe3_w_si => [:dffr_local_early_flush_pipe3_w, :si]

  instance :dffr_local_early_flush_pipe4_w, DffrS246, SIZE: 1
  port :sync_trap_taken_m => [:dffr_local_early_flush_pipe4_w, :din]
  port :clk => [:dffr_local_early_flush_pipe4_w, :clk]
  port :local_rst => [:dffr_local_early_flush_pipe4_w, :rst]
  port [:dffr_local_early_flush_pipe4_w, :q] => :local_early_flush_pipe4_w
  port :se => [:dffr_local_early_flush_pipe4_w, :se]
  port :dffr_local_early_flush_pipe4_w_si => [:dffr_local_early_flush_pipe4_w, :si]

  instance :dffr_immu_va_oor_brnchetc_m, DffrS246, SIZE: 1
  port :ifu_tlu_pc_oor_e => [:dffr_immu_va_oor_brnchetc_m, :din]
  port :clk => [:dffr_immu_va_oor_brnchetc_m, :clk]
  port :local_rst => [:dffr_immu_va_oor_brnchetc_m, :rst]
  port [:dffr_immu_va_oor_brnchetc_m, :q] => :immu_va_oor_brnchetc_m
  port :se => [:dffr_immu_va_oor_brnchetc_m, :se]
  port :dffr_immu_va_oor_brnchetc_m_si => [:dffr_immu_va_oor_brnchetc_m, :si]

  instance :dff_memref_e, DffS0, SIZE: 1
  port :ifu_lsu_memref_d => [:dff_memref_e, :din]
  port :clk => [:dff_memref_e, :clk]
  port [:dff_memref_e, :q] => :memref_e
  port :se => [:dff_memref_e, :se]
  port :dff_memref_e_si => [:dff_memref_e, :si]

  instance :dff_memref_m, DffS0, SIZE: 1
  port :memref_e => [:dff_memref_m, :din]
  port :clk => [:dff_memref_m, :clk]
  port [:dff_memref_m, :q] => :memref_m
  port :se => [:dff_memref_m, :se]
  port :dff_memref_m_si => [:dff_memref_m, :si]

  instance :dff_am_stgg, DffS0, SIZE: 1
  port :pstate_am => [:dff_am_stgg, :din]
  port :clk => [:dff_am_stgg, :clk]
  port [:dff_am_stgg, :q] => :tlu_addr_msk_g
  port :se => [:dff_am_stgg, :se]
  port :dff_am_stgg_si => [:dff_am_stgg, :si]

  instance :dff_isfsrw_stgg, DffS0, SIZE: 1
  port :isfsr_trp_wr_m => [:dff_isfsrw_stgg, :din]
  port :clk => [:dff_isfsrw_stgg, :clk]
  port [:dff_isfsrw_stgg, :q] => :isfsr_trp_wr_g
  port :se => [:dff_isfsrw_stgg, :se]
  port :dff_isfsrw_stgg_si => [:dff_isfsrw_stgg, :si]

  instance :dff_itag_acc_sel_g, DffS0, SIZE: 1
  port :dff_itag_acc_sel_g_din => [:dff_itag_acc_sel_g, :din]
  port :clk => [:dff_itag_acc_sel_g, :clk]
  port [:dff_itag_acc_sel_g, :q] => :itag_acc_sel_g
  port :se => [:dff_itag_acc_sel_g, :se]
  port :dff_itag_acc_sel_g_si => [:dff_itag_acc_sel_g, :si]

  instance :dff_isfsr_stgg, DffS99, SIZE: 8
  port :dff_isfsr_stgg_din => [:dff_isfsr_stgg, :din]
  port :clk => [:dff_isfsr_stgg, :clk]
  port [:dff_isfsr_stgg, :q] => :dff_isfsr_stgg_q
  port :se => [:dff_isfsr_stgg, :se]
  port :dff_isfsr_stgg_si => [:dff_isfsr_stgg, :si]

  instance :dff_thread_tl_zero_m, DffS0, SIZE: 1
  port :thread_tl_zero => [:dff_thread_tl_zero_m, :din]
  port :clk => [:dff_thread_tl_zero_m, :clk]
  port [:dff_thread_tl_zero_m, :q] => :thread_tl_zero_m
  port :se => [:dff_thread_tl_zero_m, :se]
  port :dff_thread_tl_zero_m_si => [:dff_thread_tl_zero_m, :si]

  instance :dff_thread_tl_zero_g, DffS0, SIZE: 1
  port :thread_tl_zero_m => [:dff_thread_tl_zero_g, :din]
  port :clk => [:dff_thread_tl_zero_g, :clk]
  port [:dff_thread_tl_zero_g, :q] => :thread_tl_zero_g
  port :se => [:dff_thread_tl_zero_g, :se]
  port :dff_thread_tl_zero_g_si => [:dff_thread_tl_zero_g, :si]

  instance :dff_dsfsr_stgg, DffS67, SIZE: 3
  port :dff_dsfsr_stgg_din => [:dff_dsfsr_stgg, :din]
  port :clk => [:dff_dsfsr_stgg, :clk]
  port [:dff_dsfsr_stgg, :q] => :dff_dsfsr_stgg_q
  port :se => [:dff_dsfsr_stgg, :se]
  port :dff_dsfsr_stgg_si => [:dff_dsfsr_stgg, :si]

  instance :dff_tlu_agp_tid_w2, DffS76, SIZE: 2
  port :agp_tid_g => [:dff_tlu_agp_tid_w2, :din]
  port :clk => [:dff_tlu_agp_tid_w2, :clk]
  port [:dff_tlu_agp_tid_w2, :q] => :dff_tlu_agp_tid_w2_q
  port :se => [:dff_tlu_agp_tid_w2, :se]
  port :dff_tlu_agp_tid_w2_si => [:dff_tlu_agp_tid_w2, :si]

  instance :dff_agp_tid_w3, DffS76, SIZE: 2
  port :agp_tid_w2 => [:dff_agp_tid_w3, :din]
  port :clk => [:dff_agp_tid_w3, :clk]
  port [:dff_agp_tid_w3, :q] => :dff_agp_tid_w3_q
  port :se => [:dff_agp_tid_w3, :se]
  port :dff_agp_tid_w3_si => [:dff_agp_tid_w3, :si]

  instance :dff_ccmplt_stgw2, DffS76, SIZE: 2
  port :dff_ccmplt_stgw2_din => [:dff_ccmplt_stgw2, :din]
  port :clk => [:dff_ccmplt_stgw2, :clk]
  port [:dff_ccmplt_stgw2, :q] => :dff_ccmplt_stgw2_q
  port :se => [:dff_ccmplt_stgw2, :se]
  port :dff_ccmplt_stgw2_si => [:dff_ccmplt_stgw2, :si]

  instance :mx_sscan_test_data, Mux4ds115, SIZE: 3
  port [:mx_sscan_test_data, :dout] => :mx_sscan_test_data_dout
  port :trp_lvl0 => [:mx_sscan_test_data, :in0]
  port :trp_lvl1 => [:mx_sscan_test_data, :in1]
  port :trp_lvl2 => [:mx_sscan_test_data, :in2]
  port :trp_lvl3 => [:mx_sscan_test_data, :in3]
  port :mx_sscan_test_data_sel0 => [:mx_sscan_test_data, :sel0]
  port :mx_sscan_test_data_sel1 => [:mx_sscan_test_data, :sel1]
  port :mx_sscan_test_data_sel2 => [:mx_sscan_test_data, :sel2]
  port :mx_sscan_test_data_sel3 => [:mx_sscan_test_data, :sel3]

  instance :mx_sas_final_ttype_g, Mux4ds349, SIZE: 9
  port [:mx_sas_final_ttype_g, :dout] => :mx_sas_final_ttype_g_dout
  port :mx_sas_final_ttype_g_in0 => [:mx_sas_final_ttype_g, :in0]
  port :early_sync_ttype_g => [:mx_sas_final_ttype_g, :in1]
  port :sas_adj_lsu_ttype_m2 => [:mx_sas_final_ttype_g, :in2]
  port :pending_ttype => [:mx_sas_final_ttype_g, :in3]
  port :mx_sas_final_ttype_g_sel0 => [:mx_sas_final_ttype_g, :sel0]
  port :mx_sas_final_ttype_g_sel1 => [:mx_sas_final_ttype_g, :sel1]
  port :mx_sas_final_ttype_g_sel2 => [:mx_sas_final_ttype_g, :sel2]
  port :mx_sas_final_ttype_g_sel3 => [:mx_sas_final_ttype_g, :sel3]

  instance :mx_sas_adj_lsu_ttype_m2, Mux3ds341, SIZE: 9
  port [:mx_sas_adj_lsu_ttype_m2, :dout] => :mx_sas_adj_lsu_ttype_m2_dout
  port :mx_sas_adj_lsu_ttype_m2_in0 => [:mx_sas_adj_lsu_ttype_m2, :in0]
  port :mx_sas_adj_lsu_ttype_m2_in1 => [:mx_sas_adj_lsu_ttype_m2, :in1]
  port :lsu_tlu_ttype_m2 => [:mx_sas_adj_lsu_ttype_m2, :in2]
  port :lsu_defr_trap_g => [:mx_sas_adj_lsu_ttype_m2, :sel0]
  port :mx_sas_adj_lsu_ttype_m2_sel1 => [:mx_sas_adj_lsu_ttype_m2, :sel1]
  port :mx_sas_adj_lsu_ttype_m2_sel2 => [:mx_sas_adj_lsu_ttype_m2, :sel2]

  behavior do
    tlu_pstate_priv_buf <= tlu_pstate_priv
    tlu_rst <= (~tlu_rst_l)
    local_rst <= (~tlu_rst_l)
    tlu_rst_l <= local_rst_l
    clk <= rclk
    _tlu_trp_lvl_1 = mux(thread1_rsel_e, trp_lvl1, mux(thread2_rsel_e, trp_lvl2, mux(thread3_rsel_e, trp_lvl3, lit(0, width: 3))))
    tlu_trp_lvl <= mux(thread0_rsel_e, trp_lvl0, _tlu_trp_lvl_1)
    _tlu_pil_2 = mux(thread1_rsel_e, true_pil1, mux(thread2_rsel_e, true_pil2, mux(thread3_rsel_e, true_pil3, lit(0, width: 4))))
    tlu_pil <= mux(thread0_rsel_e, true_pil0, _tlu_pil_2)
    tlu_tick_en_l <= (~(tick_rw_g & wsr_inst_g))
    va_oor_inst_acc_excp_g <= ((va_oor_jl_ret_g & inst_vld_g) & (~(((exu_ttype_vld_g | ifu_ttype_vld_g) | lsu_tlu_priv_action_g) | local_sync_trap_g)))
    _va_oor_data_acc_excp_g_3 = ((((exu_ttype_vld_g | ifu_ttype_vld_g) | lsu_tlu_priv_action_g) | misalign_addr_ldst_atm_g) | lsu_tlu_wtchpt_trp_g)
    va_oor_data_acc_excp_g <= ((dmmu_va_oor_g & inst_vld_g) & (~_va_oor_data_acc_excp_g_3))
    pstate_rmode <= tlu_int_redmode
    intrpt_taken <= ((rstint_taken | hwint_taken) | sirint_taken)
    trp_lvl_at_maxtlless1 <= (((tpl_maxless1_0_0 | tpl_maxless1_1_1) | tpl_maxless1_2_2) | tpl_maxless1_3_3)
    trap_to_redmode <= (trp_lvl_at_maxtlless1 & (~(rstint_taken | sirint_taken)))
    redmode_insertion <= ((((local_rst | rstint_taken) | trap_to_redmode) | internal_wdr) | sirint_taken)
    tlu_select_redmode <= redmode_insertion_w2
    ibrkpt_trap_m <= ((ifu_tlu_ttype_m == lit(118, width: 9)) & ifu_tlu_ttype_vld_m)
    tlu_ibrkpt_trap_w2 <= ibrkpt_trap_w2
    restore_pc_sel_g <= ((dnrtry_inst_g & cwp_fastcmplt_g) | cwp_cmplt_g)
    tlu_restore_pc_sel_w1 <= restore_pc_sel_w1
    tlu_thrd_wsel_w2 <= cat(thread3_wtrp_w2, thread2_wtrp_w2, thread1_wtrp_w2, thread0_wtrp_w2)
    pending_thrd_event_taken <= (((pending_thrd0_event_taken | pending_thrd1_event_taken) | pending_thrd2_event_taken) | pending_thrd3_event_taken)
    tlu_tl_gt_0_w2 <= mux(thrd_rsel_w2[0], tl0_gt_0, mux(thrd_rsel_w2[1], tl1_gt_0, mux(thrd_rsel_w2[2], tl2_gt_0, tl3_gt_0)))
    tlu_wr_tsa_inst_w2 <= ((wsr_inst_w2 & ((((tstate_rw_w2 | tpc_rw_w2) | tnpc_rw_w2) | ttype_rw_w2) | htstate_rw_w2)) & (~sync_trap_taken_w2))
    _ttype_written_4 = (((thread0_rsel_e & (~dffre_tt_init0_q)) | (thread1_rsel_e & (~dffre_tt_init1_q))) | (thread2_rsel_e & (~dffre_tt_init2_q)))
    ttype_written <= (_ttype_written_4 | (thread3_rsel_e & (~dffre_tt_init3_q)))
    ttype_unwritten_sel <= (ttype_rw_e & (~ttype_written))
    trap_on_dnrtry_m <= ifu_ttype_vld_m
    done_inst_m <= (done_inst_m_tmp & (~(((thrid_g == tlu_exu_tid_m) & tlu_ifu_flush_pipe_w) | trap_on_dnrtry_m)))
    retry_inst_m <= (retry_inst_m_tmp & (~(((thrid_g == tlu_exu_tid_m) & tlu_ifu_flush_pipe_w) | trap_on_dnrtry_m)))
    cwp_fastcmplt_m <= (tlu_exu_cwpccr_update_m & tlu_cwp_no_change_m)
    tlu_exu_cwpccr_update_m <= (exu_done_inst_m | exu_retry_inst_m)
    exu_done_inst_m <= done_inst_m_tmp
    exu_retry_inst_m <= retry_inst_m_tmp
    tlu_exu_cwp_retry_m <= exu_retry_inst_m
    tlu_true_pc_sel_w <= true_pc_sel_w
    done_inst_g <= (done_inst_g_tmp & inst_vld_g)
    retry_inst_g <= (retry_inst_g_tmp & inst_vld_g)
    dnrtry0_inst_g <= (((done_inst_g | retry_inst_g) & (~(inst_ifu_flush2_w | local_early_flush_pipe_w))) & thread0_rsel_g)
    dnrtry1_inst_g <= (((done_inst_g | retry_inst_g) & (~(inst_ifu_flush2_w | local_early_flush_pipe_w))) & thread1_rsel_g)
    dnrtry2_inst_g <= (((done_inst_g | retry_inst_g) & (~(inst_ifu_flush2_w | local_early_flush_pipe_w))) & thread2_rsel_g)
    dnrtry3_inst_g <= (((done_inst_g | retry_inst_g) & (~(inst_ifu_flush2_w | local_early_flush_pipe_w))) & thread3_rsel_g)
    tlu_dnrtry0_inst_g <= dnrtry0_inst_g
    tlu_dnrtry1_inst_g <= dnrtry1_inst_g
    tlu_dnrtry2_inst_g <= dnrtry2_inst_g
    tlu_dnrtry3_inst_g <= dnrtry3_inst_g
    dnrtry_inst_g <= ((done_inst_g | retry_inst_g) & (~(inst_ifu_flush_w | local_early_flush_pipe_w)))
    thrid_d <= ifu_tlu_thrid_d
    thread0_rsel_d <= ((~thrid_d[1]) & (~thrid_d[0]))
    thread1_rsel_d <= ((~thrid_d[1]) & thrid_d[0])
    thread2_rsel_d <= (thrid_d[1] & (~thrid_d[0]))
    thread3_rsel_d <= (thrid_d[1] & thrid_d[0])
    thread0_rsel_e <= (~reduce_or(thrid_e))
    thread1_rsel_e <= ((~thrid_e[1]) & thrid_e[0])
    thread2_rsel_e <= (thrid_e[1] & (~thrid_e[0]))
    thread3_rsel_e <= reduce_and(thrid_e)
    thread0_stg_m_buf <= thread0_stg_m
    thread1_stg_m_buf <= thread1_stg_m
    thread2_stg_m_buf <= thread2_stg_m
    thread3_stg_m_buf <= thread3_stg_m
    thread0_rsel_m <= (~reduce_or(thrid_m))
    thread1_rsel_m <= ((~thrid_m[1]) & thrid_m[0])
    thread2_rsel_m <= (thrid_m[1] & (~thrid_m[0]))
    thread3_rsel_m <= reduce_and(thrid_m)
    thread0_rsel_dec_g <= (~reduce_or(thrid_g))
    thread1_rsel_dec_g <= ((~thrid_g[1]) & thrid_g[0])
    thread2_rsel_dec_g <= (thrid_g[1] & (~thrid_g[0]))
    thread3_rsel_dec_g <= reduce_and(thrid_g)
    inst_vld_m <= (ifu_tlu_inst_vld_m & (~((thrid_g == tlu_exu_tid_m) & (tlu_flush_pipe_w | inst_ifu_flush_w))))
    tlu_inst_vld_nq_m <= (ifu_tlu_inst_vld_m & (~((thrid_g == tlu_exu_tid_m) & tlu_flush_all_w)))
    inst_ifu_flush_w <= ifu_tlu_flush_fd_w
    inst_ifu_flush2_w <= ifu_tlu_flush_fd_w
    inst_vld_g <= (inst_vld_nf_g & (~(inst_ifu_flush_w | lsu_tlu_defr_trp_taken_g)))
    cwp_fastcmplt_g <= (cwp_fastcmplt_uq_g & inst_vld_g)
    _tlu_ifu_trappc_vld_w1_5 = (((((retry_inst_w2 | done_inst_w2) & inst_vld_w2) & cwp_fastcmplt_w2) | thrd0_traps_w2) | thrd1_traps_w2)
    tlu_ifu_trappc_vld_w1 <= (((_tlu_ifu_trappc_vld_w1_5 | thrd2_traps_w2) | thrd3_traps_w2) | cwp_cmplt_w2)
    _tlu_ifu_trapnpc_vld_w1_6 = (((((retry_inst_w2 & inst_vld_w2) & cwp_fastcmplt_w2) | thrd0_traps_w2) | thrd1_traps_w2) | thrd2_traps_w2)
    tlu_ifu_trapnpc_vld_w1 <= ((_tlu_ifu_trapnpc_vld_w1_6 | thrd3_traps_w2) | cwp_cmplt_rtry_w2)
    _early_trap_tid_g_7 = ((((hwint_g | pib_wrap_trap_g) | local_early_flush_pipe_w) & (~ifu_tlu_flush_fd_w)) | (dnrtry_inst_g & cwp_fastcmplt_g))
    early_trap_tid_g <= mux((_early_trap_tid_g_7 | rstint_g), thrid_g, pend_trap_tid_g)
    true_trap_tid_g <= mux((dside_sync_trap_g | lsu_defr_trap_g), thrid_g, early_trap_tid_g)
    tlu_ifu_trap_tid_w1 <= true_trap_tid_w2
    _tlu_trap_hpstate_enb_8 = mux(((~true_trap_tid_w2[1]) & true_trap_tid_w2[0]), tlu_hpstate_enb[1], mux((true_trap_tid_w2[1] & (~true_trap_tid_w2[0])), tlu_hpstate_enb[2], tlu_hpstate_enb[3]))
    tlu_trap_hpstate_enb <= mux((~reduce_or(true_trap_tid_w2)), tlu_hpstate_enb[0], _tlu_trap_hpstate_enb_8)
    local_sync_trap_m <= ((true_hscpd_dacc_excpt_m | true_qtail_dacc_excpt_m) & inst_vld_m)
    tlu_lsu_priv_trap_m <= (true_hscpd_dacc_excpt_m | true_qtail_dacc_excpt_m)
    _true_hscpd_dacc_excpt_m_9 = (((thread0_stg_m_buf & (~tlu_hyper_lite_0_0)) | (thread1_stg_m_buf & (~tlu_hyper_lite_1_1))) | (thread2_stg_m_buf & (~tlu_hyper_lite_2_2)))
    true_hscpd_dacc_excpt_m <= (tlu_hscpd_dacc_excpt_m & (_true_hscpd_dacc_excpt_m_9 | (thread3_stg_m_buf & (~tlu_hyper_lite_3_3))))
    _true_qtail_dacc_excpt_m_10 = ((((thread0_stg_m_buf & tlu_hpstate_enb[0]) & (~tlu_hpstate_priv[0])) & tlu_pstate_priv_buf[0]) | (((thread1_stg_m_buf & tlu_hpstate_enb[1]) & (~tlu_hpstate_priv[1])) & tlu_pstate_priv_buf[1]))
    _true_qtail_dacc_excpt_m_11 = (_true_qtail_dacc_excpt_m_10 | (((thread2_stg_m_buf & tlu_hpstate_enb[2]) & (~tlu_hpstate_priv[2])) & tlu_pstate_priv_buf[2]))
    _true_qtail_dacc_excpt_m_12 = (_true_qtail_dacc_excpt_m_11 | (((thread3_stg_m_buf & tlu_hpstate_enb[3]) & (~tlu_hpstate_priv[3])) & tlu_pstate_priv_buf[3]))
    true_qtail_dacc_excpt_m <= (_true_qtail_dacc_excpt_m_12 & tlu_qtail_dacc_excpt_m)
    ifu_rstint_m <= ((ifu_tlu_rstint_m & (~((thrid_g == tlu_exu_tid_m) & tlu_flush_all_w))) & inst_vld_m)
    ifu_hwint_m <= ((ifu_tlu_hwint_m & (~((thrid_g == tlu_exu_tid_m) & tlu_flush_all_w))) & inst_vld_m)
    ifu_swint_m <= ((ifu_tlu_swint_m & (~((thrid_g == tlu_exu_tid_m) & tlu_flush_all_w))) & inst_vld_m)
    por_rstint_g <= ((rstid_g == lit(1, width: 6)) & rstint_g)
    por_rstint0_g <= (por_rstint_g & thread0_rsel_g)
    por_rstint1_g <= (por_rstint_g & thread1_rsel_g)
    por_rstint2_g <= (por_rstint_g & thread2_rsel_g)
    por_rstint3_g <= (por_rstint_g & thread3_rsel_g)
    xir_rstint_g <= ((rstid_g == lit(3, width: 6)) & rstint_g)
    por_rstint0_w2 <= (por_rstint_w2 & thread0_wsel_w2)
    por_rstint1_w2 <= (por_rstint_w2 & thread1_wsel_w2)
    por_rstint2_w2 <= (por_rstint_w2 & thread2_wsel_w2)
    por_rstint3_w2 <= (por_rstint_w2 & thread3_wsel_w2)
    rstint_taken <= (rstint_g & inst_vld_g)
    hwint_taken <= (hwint_g & inst_vld_g)
    sirint_taken <= ((sir_inst_g & inst_vld_g) & (~((pib_wrap_trap_nq_g | lsu_tlu_defr_trp_taken_g) | reduce_or(tlz_trap_g))))
    swint_taken <= (swint_g & inst_vld_g)
    _cpu_mondo_trap_g_13 = mux(thread1_wsel_g, tlu_cpu_mondo_trap[1], mux(thread2_wsel_g, tlu_cpu_mondo_trap[2], tlu_cpu_mondo_trap[3]))
    cpu_mondo_trap_g <= mux(thread0_wsel_g, tlu_cpu_mondo_trap[0], _cpu_mondo_trap_g_13)
    _dev_mondo_trap_g_14 = mux(thread1_wsel_g, tlu_dev_mondo_trap[1], mux(thread2_wsel_g, tlu_dev_mondo_trap[2], tlu_dev_mondo_trap[3]))
    dev_mondo_trap_g <= mux(thread0_wsel_g, tlu_dev_mondo_trap[0], _dev_mondo_trap_g_14)
    sftint_id_w2 <= mux(thread0_wsel_w2, sftint0_id, mux(thread1_wsel_w2, sftint1_id, mux(thread2_wsel_w2, sftint2_id, sftint3_id)))
    final_swint_id_w2 <= mux(cpu_mondo_trap_w2, lit(124, width: 7), mux(dev_mondo_trap_w2, lit(125, width: 7), cat(lit(4, width: 3), sftint_id_w2)))
    internal_wdr <= (((internal_wdr_trap_0_0 | internal_wdr_trap_1_1) | internal_wdr_trap_2_2) | internal_wdr_trap_3_3)
    _tlu_self_boot_rst_g_15 = ((rstint_g | internal_wdr) | (sir_inst_g & (~((lsu_defr_trap_g | pib_wrap_trap_g) | reduce_or(tlz_trap_g)))))
    tlu_self_boot_rst_g <= (_tlu_self_boot_rst_g_15 | trap_to_redmode)
    ifu_ttype_vld_m <= (ifu_tlu_ttype_vld_m & (~((thrid_g == tlu_exu_tid_m) & tlu_flush_pipe_w)))
    _tlu_none_priv_m_16 = (((tlu_none_priv_0_0 & tlu_hpstate_enb[0]) & thread0_rsel_m) | ((tlu_none_priv_1_1 & tlu_hpstate_enb[1]) & thread1_rsel_m))
    tlu_none_priv_m <= ((_tlu_none_priv_m_16 | ((tlu_none_priv_2_2 & tlu_hpstate_enb[2]) & thread2_rsel_m)) | ((tlu_none_priv_3_3 & tlu_hpstate_enb[3]) & thread3_rsel_m))
    htrap_ill_inst_m <= (((exu_tlu_ttype_vld_m & exu_tlu_ttype_m[8]) & exu_tlu_ttype_m[7]) & tlu_none_priv_m)
    htrap_ill_inst_g <= (htrap_ill_inst_uf_g & (~inst_ifu_flush_w))
    spu_ill_inst_m <= (spu_tlu_rsrv_illgl_m & inst_vld_m)
    spu_ill_inst_g <= (spu_ill_inst_uf_g & (~(inst_ifu_flush_w | lsu_tlu_early_flush_w)))
    ffu_higher_pri_g <= (ffu_ill_inst_g & (ifu_ttype_vld_tmp_g & (ifu_ttype_tmp_g == lit(32, width: 9))))
    _ifu_ttype_g_17 = (((spu_ill_inst_g | ffu_ill_inst_g) | htrap_ill_inst_g) & (~(ifu_ttype_vld_tmp_g & (ifu_ttype_tmp_g < lit(18, width: 9)))))
    _ifu_ttype_g_18 = mux((tick_npt_priv_act_g | (pib_priv_act_trap_g & (~ifu_ttype_vld_tmp_g))), lit(55, width: 9), ifu_ttype_tmp_g)
    ifu_ttype_g <= mux(((_ifu_ttype_g_17 & (~immu_miss_g)) | ffu_higher_pri_g), lit(16, width: 9), _ifu_ttype_g_18)
    _pib_priv_act_early_trap_m_19 = (((pib_priv_act_trap_m[0] & inst_vld_m) & thread0_rsel_m) & (~(tlu_pstate_priv_buf[0] | tlu_hpstate_priv[0])))
    _pib_priv_act_early_trap_m_20 = (((pib_priv_act_trap_m[1] & inst_vld_m) & thread1_rsel_m) & (~(tlu_pstate_priv_buf[1] | tlu_hpstate_priv[1])))
    _pib_priv_act_early_trap_m_21 = (((pib_priv_act_trap_m[2] & inst_vld_m) & thread2_rsel_m) & (~(tlu_pstate_priv_buf[2] | tlu_hpstate_priv[2])))
    _pib_priv_act_early_trap_m_22 = ((_pib_priv_act_early_trap_m_19 | _pib_priv_act_early_trap_m_20) | _pib_priv_act_early_trap_m_21)
    _pib_priv_act_early_trap_m_23 = (((pib_priv_act_trap_m[3] & inst_vld_m) & thread3_rsel_m) & (~(tlu_pstate_priv_buf[3] | tlu_hpstate_priv[3])))
    pib_priv_act_early_trap_m <= (_pib_priv_act_early_trap_m_22 | _pib_priv_act_early_trap_m_23)
    exu_pib_priv_act_trap_m <= reduce_or(pib_priv_act_trap_thrd_hpstatepriv_pstatepriv_m)
    _tlu_picl_wrap_flg_m_24 = (((dffr_picl_wrap_pend_0_q & thread0_stg_m_buf) | (dffr_picl_wrap_pend_1_q & thread1_stg_m_buf)) | (dffr_picl_wrap_pend_2_q & thread2_stg_m_buf))
    tlu_picl_wrap_flg_m <= (_tlu_picl_wrap_flg_m_24 | (dffr_picl_wrap_pend_3_q & thread3_stg_m_buf))
    pib_pich_wrap <= (pib_pich_wrap_q.resize(16) & (~pend_pich_cnt_hld).replicate(4)).resize(4)
    tlu_pich_wrap_flg_m <= (pich_wrap_flg_m & tlu_pic_cnt_en_m)
    pic_cnt_en_e <= mux(thread0_rsel_e, pic_cnt_en_0_0, mux(thread1_rsel_e, pic_cnt_en_1_1, mux(thread2_rsel_e, pic_cnt_en_2_2, pic_cnt_en_3_3)))
    _tlu_pich_cnt_hld_25 = (((thread0_stg_m & pend_pich_cnt_hld_early[0]) | (thread1_stg_m & pend_pich_cnt_hld_early[1])) | (thread2_stg_m & pend_pich_cnt_hld_early[2]))
    tlu_pich_cnt_hld <= (_tlu_pich_cnt_hld_25 | (thread3_stg_m & pend_pich_cnt_hld_early[3]))
    pic_trap_en_e <= mux(thread0_rsel_e, pib_trap_en_0_0, mux(thread1_rsel_e, pib_trap_en_1_1, mux(thread2_rsel_e, pib_trap_en_2_2, pib_trap_en_3_3)))
    tlu_pic_cnt_en_m_prequal <= (pic_cnt_en_m & pic_trap_en_m)
    tlu_pic_cnt_en_m <= (tlu_pic_cnt_en_m_prequal & (~tlu_pich_cnt_hld))
    pib_wrap_trap_m <= reduce_or(pib_wrap_m)
    pib_wrap_trap_g <= (pib_wrap_trap_nq_g & (~lsu_tlu_defr_trp_taken_g))
    _tlu_exu_priv_trap_m_26 = (((exu_pib_priv_act_trap_m | exu_tick_npt_priv_act_m) | reduce_or(tlz_exu_trap_m)) | tlu_pich_wrap_flg_m)
    tlu_exu_priv_trap_m <= (_tlu_exu_priv_trap_m_26 | tlu_picl_wrap_flg_m)
    ffu_ill_inst_g <= (ffu_ill_inst_uf_g & (~inst_ifu_flush_w))
    lsu_defr_trap_g <= (lsu_tlu_defr_trp_taken_g & (~ifu_tlu_flush_fd_w))
    local_lsu_async_ttype_vld_w <= lsu_tlu_async_ttype_vld_g
    pib_priv_act_trap_g <= (pib_priv_act_trap_uf_g & (~inst_ifu_flush_w))
    _ifu_ttype_vld_g_27 = ((((ifu_ttype_vld_tmp_g | spu_ill_inst_g) | immu_miss_g) | tick_npt_priv_act_g) | ffu_ill_inst_g)
    ifu_ttype_vld_g <= ((_ifu_ttype_vld_g_27 | pib_priv_act_trap_g) | htrap_ill_inst_g)
    _ifu_ttype_early_vld_m_28 = ((((ifu_ttype_vld_m | pib_priv_act_early_trap_m) | spu_ill_inst_m) | tick_npt_priv_act_m) | ffu_tlu_ill_inst_m)
    ifu_ttype_early_vld_m <= (_ifu_ttype_early_vld_m_28 | htrap_ill_inst_m)
    early_dside_trap_g <= (((local_sync_trap_g & (~inst_ifu_flush2_w)) | va_oor_inst_acc_excp_g) | va_oor_data_acc_excp_g)
    dside_sync_trap_g <= (lsu_ttype_vld_w | early_dside_trap_g)
    local_higher_ttype_flg <= (local_sync_ttype_g > exu_ttype_g)
    exu_higher_pri_g <= ((exu_ue_trap_g & exu_ttype_vld_g) & (~immu_miss_g))
    priority_trap_sel0 <= (ifu_ttype_vld_g & (~((reduce_or(tlz_trap_g) | lsu_defr_trap_g) | exu_higher_pri_g)))
    _priority_trap_sel1_29 = ((exu_ttype_vld_g & (~early_dside_trap_g)) | ((exu_ttype_vld_g & early_dside_trap_g) & (~local_higher_ttype_flg)))
    priority_trap_sel1 <= (((~(reduce_or(tlz_trap_g) | lsu_defr_trap_g)) & (~(ifu_ttype_vld_g & (~exu_higher_pri_g)))) & _priority_trap_sel1_29)
    priority_trap_sel2 <= (~(priority_trap_sel0 | priority_trap_sel1))
    _sync_trap_taken_g_30 = ((((ifu_ttype_vld_g | exu_ttype_vld_g) | lsu_tlu_ttype_vld_m2) | early_dside_trap_g) | reduce_or(tlz_trap_g))
    sync_trap_taken_g <= (((((_sync_trap_taken_g_30 | pib_wrap_trap_g) & inst_vld_g) | intrpt_taken) | swint_taken) | lsu_defr_trap_g)
    _sync_trap_taken_m_31 = (((exu_tlu_va_oor_jl_ret_m | exu_tlu_ttype_vld_m) | ifu_ttype_early_vld_m) | reduce_or(tlz_trap_m))
    _sync_trap_taken_m_32 = ((((_sync_trap_taken_m_31 | true_hscpd_dacc_excpt_m) | true_qtail_dacc_excpt_m) | dmmu_va_oor_m) | exu_tlu_va_oor_jl_ret_m)
    sync_trap_taken_m <= (((((_sync_trap_taken_m_32 | pib_wrap_trap_m) | ifu_swint_m) | ifu_hwint_m) | ifu_rstint_m) & inst_vld_m)
    fp_trap_thrd0 <= ((~ffu_ifu_tid_w2[1]) & (~ffu_ifu_tid_w2[0]))
    fp_trap_thrd1 <= ((~ffu_ifu_tid_w2[1]) & ffu_ifu_tid_w2[0])
    fp_trap_thrd2 <= (ffu_ifu_tid_w2[1] & (~ffu_ifu_tid_w2[0]))
    fp_trap_thrd3 <= (ffu_ifu_tid_w2[1] & ffu_ifu_tid_w2[0])
    spill_thrd0 <= ((~exu_tlu_spill_tid[1]) & (~exu_tlu_spill_tid[0]))
    spill_thrd1 <= ((~exu_tlu_spill_tid[1]) & exu_tlu_spill_tid[0])
    spill_thrd2 <= (exu_tlu_spill_tid[1] & (~exu_tlu_spill_tid[0]))
    spill_thrd3 <= (exu_tlu_spill_tid[1] & exu_tlu_spill_tid[0])
    tlu_trap_cwp_en <= (~trap_cwp_enb)
    dmmu_async_thrd0 <= ((~lsu_tlu_async_tid_g[1]) & (~lsu_tlu_async_tid_g[0]))
    dmmu_async_thrd1 <= ((~lsu_tlu_async_tid_g[1]) & lsu_tlu_async_tid_g[0])
    dmmu_async_thrd2 <= (lsu_tlu_async_tid_g[1] & (~lsu_tlu_async_tid_g[0]))
    dmmu_async_thrd3 <= (lsu_tlu_async_tid_g[1] & lsu_tlu_async_tid_g[0])
    dmmu_async_ttype <= cat(lit(0, width: 2), lsu_tlu_async_ttype_g)
    exu_spill_ttype <= cat(lit(2, width: 3), exu_tlu_spill_other, exu_tlu_spill_wtype, lit(0, width: 2))
    ffu_async_ttype <= mux(ffu_tlu_trap_ue, lit(41, width: 9), cat(lit(8, width: 7), ffu_tlu_trap_other, ffu_tlu_trap_ieee754))
    _pend_ttype0_33 = mux((((ffu_tlu_trap_other | ffu_tlu_trap_ieee754) | ffu_tlu_trap_ue) & fp_trap_thrd0), ffu_async_ttype, dmmu_async_ttype)
    pend_ttype0 <= mux((exu_tlu_spill & spill_thrd0), exu_spill_ttype, _pend_ttype0_33)
    _pend_to_thrd0_en_34 = ((exu_tlu_spill & spill_thrd0) | (((ffu_tlu_trap_ieee754 | ffu_tlu_trap_other) | ffu_tlu_trap_ue) & fp_trap_thrd0))
    pend_to_thrd0_en <= ((_pend_to_thrd0_en_34 | (lsu_async_vld_en_g_0_0 & (~dffre_lsu_async_vld_en_w2_0_q))) | cwp_cmplt0)
    pend_to_thrd0_reset <= (local_rst | pending_thrd0_event_taken)
    _pending_thrd0_event_taken_35 = ((((sync_trap_taken_g | dnrtry_inst_g) | tsa_wr_tid_sel_g) | ifu_thrd_flush_w_0_0) | (tlu_gl_rw_g & wsr_inst_g))
    pending_thrd0_event_taken <= (pending_trap_sel[0] & (~_pending_thrd0_event_taken_35))
    _pend_to_thrd1_en_36 = ((exu_tlu_spill & spill_thrd1) | (((ffu_tlu_trap_ieee754 | ffu_tlu_trap_other) | ffu_tlu_trap_ue) & fp_trap_thrd1))
    pend_to_thrd1_en <= ((_pend_to_thrd1_en_36 | (lsu_async_vld_en_g_1_1 & (~dffre_lsu_async_vld_en_w2_1_q))) | cwp_cmplt1)
    pend_to_thrd1_reset <= (local_rst | pending_thrd1_event_taken)
    _pending_thrd1_event_taken_37 = ((((sync_trap_taken_g | dnrtry_inst_g) | tsa_wr_tid_sel_g) | ifu_thrd_flush_w_1_1) | (tlu_gl_rw_g & wsr_inst_g))
    pending_thrd1_event_taken <= (pending_trap_sel[1] & (~_pending_thrd1_event_taken_37))
    _pend_ttype1_38 = mux((((ffu_tlu_trap_other | ffu_tlu_trap_ieee754) | ffu_tlu_trap_ue) & fp_trap_thrd1), ffu_async_ttype, dmmu_async_ttype)
    pend_ttype1 <= mux((exu_tlu_spill & spill_thrd1), exu_spill_ttype, _pend_ttype1_38)
    _pend_to_thrd2_en_39 = ((exu_tlu_spill & spill_thrd2) | (((ffu_tlu_trap_ieee754 | ffu_tlu_trap_other) | ffu_tlu_trap_ue) & fp_trap_thrd2))
    pend_to_thrd2_en <= ((_pend_to_thrd2_en_39 | (lsu_async_vld_en_g_2_2 & (~dffre_lsu_async_vld_en_w2_2_q))) | cwp_cmplt2)
    pend_to_thrd2_reset <= (local_rst | pending_thrd2_event_taken)
    _pending_thrd2_event_taken_40 = ((((sync_trap_taken_g | dnrtry_inst_g) | tsa_wr_tid_sel_g) | ifu_thrd_flush_w_2_2) | (tlu_gl_rw_g & wsr_inst_g))
    pending_thrd2_event_taken <= (pending_trap_sel[2] & (~_pending_thrd2_event_taken_40))
    _pend_ttype2_41 = mux((((ffu_tlu_trap_other | ffu_tlu_trap_ieee754) | ffu_tlu_trap_ue) & fp_trap_thrd2), ffu_async_ttype, dmmu_async_ttype)
    pend_ttype2 <= mux((exu_tlu_spill & spill_thrd2), exu_spill_ttype, _pend_ttype2_41)
    _pend_to_thrd3_en_42 = ((exu_tlu_spill & spill_thrd3) | (((ffu_tlu_trap_ieee754 | ffu_tlu_trap_other) | ffu_tlu_trap_ue) & fp_trap_thrd3))
    pend_to_thrd3_en <= ((_pend_to_thrd3_en_42 | (lsu_async_vld_en_g_3_3 & (~dffre_lsu_async_vld_en_w2_3_q))) | cwp_cmplt3)
    pend_to_thrd3_reset <= (local_rst | pending_thrd3_event_taken)
    _pending_thrd3_event_taken_43 = ((((sync_trap_taken_g | dnrtry_inst_g) | tsa_wr_tid_sel_g) | ifu_thrd_flush_w_3_3) | (tlu_gl_rw_g & wsr_inst_g))
    pending_thrd3_event_taken <= (pending_trap_sel[3] & (~_pending_thrd3_event_taken_43))
    _pend_ttype3_44 = mux((((ffu_tlu_trap_other | ffu_tlu_trap_ieee754) | ffu_tlu_trap_ue) & fp_trap_thrd3), ffu_async_ttype, dmmu_async_ttype)
    pend_ttype3 <= mux((exu_tlu_spill & spill_thrd3), exu_spill_ttype, _pend_ttype3_44)
    pich_cnt_hld_rst_g <= ((thread_inst_vld_g & pic_cnt_en_w.replicate(4)) & (~(lsu_ttype_vld_w | tlu_flush_all_w)).replicate(4))
    pend_pich_cnt_hld_early <= (pend_pich_cnt_hld_q & (~pich_cnt_hld_rst_w2))
    pend_pich_cnt_hld <= pend_pich_cnt_hld_early
    pend_pich_cnt_hld_noqual <= pend_pich_cnt_hld_q
    trap_taken_g <= (((thrd0_traps | thrd1_traps) | thrd2_traps) | thrd3_traps)
    _trap_tid_g_45 = mux(pending_trap_sel[1], lit(1, width: 2), mux(pending_trap_sel[2], lit(2, width: 2), lit(3, width: 2)))
    trap_tid_g <= mux((sync_trap_taken_g | (dnrtry_inst_g & cwp_fastcmplt_g)), thrid_g, mux(pending_trap_sel[0], lit(0, width: 2), _trap_tid_g_45))
    pend_trap_tid_g <= mux(pending_trap_sel[0], lit(0, width: 2), _trap_tid_g_45)
    reset_sel_g <= ((rstint_g | (sir_inst_g & (~((lsu_defr_trap_g | pib_wrap_trap_g) | reduce_or(tlz_trap_g))))) | rst_tri_en)
    reset_id_g <= mux(local_rst, lit(1, width: 3), mux(rstint_g, rstid_g[2..0], mux(sir_inst_g, lit(4, width: 3), lit(0, width: 3))))
    tba_ttype_sel_w2 <= (final_ttype_sel_w2[0] | (hyper_wdr_trap_w2 & (~lsu_defr_trap_w2)))
    tlu_final_ttype_w2 <= final_ttype_w2
    onehot_pending_ttype_sel <= (~reduce_or(pending_trap_sel[2..0]))
    rst_hwint_ttype_g <= mux(reset_sel_g, cat(lit(0, width: 4), reset_id_g), mux(rst_ttype_sel_1_1, wrap_tlz_ttype, lit(96, width: 7)))
    rst_ttype_w2 <= mux(rst_hwint_sel_w2, rst_hwint_ttype_w2, final_swint_id_w2)
    rst_hwdr_ttype_sel_w2 <= (hyper_wdr_trap_w2 & (~reset_sel_w2))
    early_ttype_g <= mux(early_ttype_sel_2_2, pending_ttype, mux(early_ttype_sel_0_0, cat(lit(0, width: 2), rst_hwint_ttype_g), early_sync_ttype_g))
    tlu_final_offset_w1 <= final_offset_w1
    hyper_wdr_early_trap_g <= case_expr(true_trap_tid_g, {
      0 => ((tlu_hpstate_enb[0] & (~tlu_hpstate_priv[0])) & trp_lvl_at_maxstl_0_0),
      1 => ((tlu_hpstate_enb[1] & (~tlu_hpstate_priv[1])) & trp_lvl_at_maxstl_1_1),
      2 => ((tlu_hpstate_enb[2] & (~tlu_hpstate_priv[2])) & trp_lvl_at_maxstl_2_2)
    }, default: ((tlu_hpstate_enb[3] & (~tlu_hpstate_priv[3])) & trp_lvl_at_maxstl_3_3), width: 1)
    hyper_wdr_trap_w2 <= (hyper_wdr_early_trap_w2 & (tlu_priv_traps_w2 & (~lsu_defr_trap_w2)))
    _tlu_trap_to_hyper_g_46 = ((((~tlu_hpstate_enb[0]) | tlu_hpstate_priv[0]) | trp_lvl_gte_maxstl_0_0) | (tlz_trap_g_0_0 & inst_vld_g))
    _tlu_trap_to_hyper_g_47 = ((((~tlu_hpstate_enb[1]) | tlu_hpstate_priv[1]) | trp_lvl_gte_maxstl_1_1) | (tlz_trap_g_1_1 & inst_vld_g))
    _tlu_trap_to_hyper_g_48 = ((((~tlu_hpstate_enb[2]) | tlu_hpstate_priv[2]) | trp_lvl_gte_maxstl_2_2) | (tlz_trap_g_2_2 & inst_vld_g))
    _tlu_trap_to_hyper_g_49 = ((((~tlu_hpstate_enb[3]) | tlu_hpstate_priv[3]) | trp_lvl_gte_maxstl_3_3) | (tlz_trap_g_3_3 & inst_vld_g))
    tlu_trap_to_hyper_g <= case_expr(true_trap_tid_g, {
      0 => _tlu_trap_to_hyper_g_46,
      1 => _tlu_trap_to_hyper_g_47,
      2 => _tlu_trap_to_hyper_g_48
    }, default: _tlu_trap_to_hyper_g_49, width: 1)
    local_select_tba_w2 <= ((~tlu_trap_to_hyper_w2) & (tlu_priv_traps_w2 & (~lsu_defr_trap_w2)))
    tdp_select_tba_w2 <= local_select_tba_w2
    tlu_select_tba_w2 <= (select_tba_element_w2_1_1 | (select_tba_element_w2_0_0 & (~lsu_ttype_vld_w2)))
    _early_priv_traps_g_50 = (((early_ttype_g[8..4] == lit(1, width: 5)) & reduce_or(early_ttype_g[3..0])) | ((early_ttype_g[8..4] == lit(4, width: 5)) & reduce_or(early_ttype_g[3..0])))
    _early_priv_traps_g_51 = (_early_priv_traps_g_50 | ((early_ttype_g[8..4] == lit(2, width: 5)) & (~(early_ttype_g[3] & early_ttype_g[0]))))
    _early_priv_traps_g_52 = (_early_priv_traps_g_51 | ((early_ttype_g[8..2] == lit(24, width: 7)) & (early_ttype_g[1] ^ early_ttype_g[0])))
    _early_priv_traps_g_53 = (_early_priv_traps_g_52 | ((early_ttype_g[8..4] == lit(7, width: 5)) & (early_ttype_g[3..2] == lit(3, width: 2))))
    _early_priv_traps_g_54 = ((_early_priv_traps_g_53 | (early_ttype_g[8] & (~early_ttype_g[7]))) | (early_ttype_g[7] & (~early_ttype_g[8])))
    early_priv_traps_g <= ((_early_priv_traps_g_54 | ((pib_wrap_trap_g & (~reduce_or(tlz_trap_g))) & inst_vld_g)) | ((swint_g & (~reduce_or(tlz_trap_g))) & inst_vld_g))
    exu_hyper_traps_g <= (exu_ttype_vld_g & ((early_ttype_g == lit(41, width: 9)) | (early_ttype_g == lit(52, width: 9))))
    tlu_priv_traps_w2 <= (((tlu_early_priv_element_w2[0] & (~lsu_ttype_vld_w2)) | tlu_early_priv_element_w2[1]) | tlu_early_priv_element_w2[2])
    tsa_wr_tid_sel_g <= ((wsr_inst_g_unflushed & inst_vld_g) & ((((tstate_rw_g | tpc_rw_g) | tnpc_rw_g) | ttype_rw_g) | tlu_htstate_rw_g))
    _tsa_wr_tid_sel_tim_g_55 = ((wsr_inst_g & ((((tstate_rw_g | tpc_rw_g) | tnpc_rw_g) | ttype_rw_g) | tlu_htstate_rw_g)) | ((retry_inst_g | done_inst_g) & cwp_fastcmplt_g))
    tsa_wr_tid_sel_tim_g <= ((_tsa_wr_tid_sel_tim_g_55 & inst_vld_g) | sync_trap_taken_g)
    tsa_wr_tid <= mux((tsa_wr_tid_sel_w2 & lsu_defr_trap_w2), true_trap_tid_w2, mux((tsa_wr_tid_sel_w2 & (~lsu_defr_trap_w2)), thrid_w2, pend_trap_tid_w2))
    tsa_pc_en <= (tpc_rw_w2 | trap_taken_w2)
    tsa_npc_en <= (tnpc_rw_w2 | trap_taken_w2)
    tsa_tstate_en <= (tstate_rw_w2 | trap_taken_w2)
    tsa_ttype_en <= ((ttype_rw_w2 | trap_taken_w2) | local_rst)
    tsa_htstate_en <= (htstate_rw_w2 | trap_taken_w2)
    _tsa_rd_vld_56 = (((((tpc_rw_d | tnpc_rw_d) | tstate_rw_d) | ttype_rw_d) | tlu_htstate_rw_d) & ifu_tlu_rsr_inst_d)
    tsa_rd_vld <= ((ifu_tlu_done_inst_d | ifu_tlu_retry_inst_d) | _tsa_rd_vld_56)
    tsa_rd_en <= ((ifu_tlu_done_inst_d | ifu_tlu_retry_inst_d) | ((~reduce_or(sraddr2[4..2])) & ifu_tlu_rsr_inst_d))
    thread0_wtrp_w2 <= ((~tsa_wr_tid[1]) & (~tsa_wr_tid[0]))
    thread1_wtrp_w2 <= ((~tsa_wr_tid[1]) & tsa_wr_tid[0])
    thread2_wtrp_w2 <= (tsa_wr_tid[1] & (~tsa_wr_tid[0]))
    thread3_wtrp_w2 <= (tsa_wr_tid[1] & tsa_wr_tid[0])
    tsa_rd_tid <= thrid_d
    tt_init_en <= (reset_d1 & tlu_rst_l)
    lsu_tlu_rsr_data_mod_e <= mux(ttype_unwritten_sel, lit(1, width: 8), lsu_tlu_rsr_data_e)
    sraddr <= ifu_tlu_sraddr_d
    sraddr2 <= sraddr
    asr_hyperp <= sraddr2[6]
    asr_priv <= sraddr2[5]
    stickcmp_rw_d <= (((((sraddr2[4] & sraddr2[3]) & (~sraddr2[2])) & (~sraddr2[1])) & sraddr2[0]) & (~asr_priv))
    stick_rw_d <= ((((sraddr2[4] & sraddr2[3]) & (~sraddr2[2])) & (~sraddr2[1])) & (~sraddr2[0]))
    tpc_rw_d <= ((((((~sraddr[4]) & (~sraddr[3])) & (~sraddr[2])) & (~sraddr[1])) & (~sraddr[0])) & asr_priv)
    tnpc_rw_d <= ((((((~sraddr[4]) & (~sraddr[3])) & (~sraddr[2])) & (~sraddr[1])) & sraddr[0]) & asr_priv)
    tstate_rw_d <= ((((((~sraddr[4]) & (~sraddr[3])) & (~sraddr[2])) & sraddr[1]) & (~sraddr[0])) & asr_priv)
    ttype_rw_d <= ((((((~sraddr[4]) & (~sraddr[3])) & (~sraddr[2])) & sraddr[1]) & sraddr[0]) & asr_priv)
    _tick_rw_d_57 = ((((((~sraddr2[4]) & (~sraddr2[3])) & sraddr2[2]) & (~sraddr2[1])) & (~sraddr2[0])) | stick_rw_d)
    tick_rw_d <= (_tick_rw_d_57 & (~asr_hyperp))
    tick_npriv_r_d <= ((_tick_rw_d_57 & (~asr_priv)) & ifu_tlu_rsr_inst_d)
    tickcmp_rw_d <= (((((sraddr2[4] & (~sraddr2[3])) & sraddr2[2]) & sraddr2[1]) & sraddr2[0]) & (~asr_priv))
    tba_rw_d <= ((((((~sraddr[4]) & (~sraddr[3])) & sraddr[2]) & (~sraddr[1])) & sraddr[0]) & asr_priv)
    pstate_rw_d <= ((((((~sraddr[4]) & (~sraddr[3])) & sraddr[2]) & sraddr[1]) & (~sraddr[0])) & asr_priv)
    tl_rw_d <= ((((((~sraddr[4]) & (~sraddr[3])) & sraddr[2]) & sraddr[1]) & sraddr[0]) & asr_priv)
    pil_rw_d <= ((((((~sraddr2[4]) & sraddr2[3]) & (~sraddr2[2])) & (~sraddr2[1])) & (~sraddr2[0])) & asr_priv)
    set_sftint_d <= (((((sraddr2[4] & (~sraddr2[3])) & sraddr2[2]) & (~sraddr2[1])) & (~sraddr2[0])) & (~(asr_priv | asr_hyperp)))
    clr_sftint_d <= (((((sraddr2[4] & (~sraddr2[3])) & sraddr2[2]) & (~sraddr2[1])) & sraddr2[0]) & (~(asr_priv | asr_hyperp)))
    sftint_rg_rw_d <= (((((sraddr2[4] & (~sraddr2[3])) & sraddr2[2]) & sraddr2[1]) & (~sraddr2[0])) & (~(asr_priv | asr_hyperp)))
    pcr_rsr_d <= (sraddr == lit(16, width: 7))
    pic_rsr_d <= ((sraddr == lit(49, width: 7)) | (sraddr == lit(17, width: 7)))
    wsr_inst_e <= lsu_tlu_wsr_inst_e
    wsr_inst_g <= ((wsr_inst_g_unflushed & (~local_early_flush_pipe_w)) & inst_vld_g)
    tlu_wsr_inst_nq_g <= ((wsr_inst_g_unflushed & (~local_early_flush_pipe_w)) & inst_vld_nf_g)
    tckctr_in <= tlu_tckctr_in
    tlu_incr_tick <= tckctr
    tick_ctl_din <= ((tlu_wsr_data_b63_w | local_rst) | por_rstint_g)
    tlu_tick_ctl_din <= tick_ctl_din
    tlu_tick_npt <= ((((thread0_rsel_e & tick_npt0) | (thread1_rsel_e & tick_npt1)) | (thread2_rsel_e & tick_npt2)) | (thread3_rsel_e & tick_npt3))
    _tick_npt_priv_act_g_58 = (((tick_npt0 & thread0_rsel_g) & tlu_none_priv_0_0) | ((tick_npt1 & thread1_rsel_g) & tlu_none_priv_1_1))
    _tick_npt_priv_act_g_59 = ((_tick_npt_priv_act_g_58 | ((tick_npt2 & thread2_rsel_g) & tlu_none_priv_2_2)) | ((tick_npt3 & thread3_rsel_g) & tlu_none_priv_3_3))
    tick_npt_priv_act_g <= ((tick_npriv_r_g & (~ifu_ttype_vld_tmp_g)) & _tick_npt_priv_act_g_59)
    _tick_npt_priv_act_m_60 = (((tick_npt0 & thread0_rsel_m) & tlu_none_priv_0_0) | ((tick_npt1 & thread1_rsel_m) & tlu_none_priv_1_1))
    _tick_npt_priv_act_m_61 = ((_tick_npt_priv_act_m_60 | ((tick_npt2 & thread2_rsel_m) & tlu_none_priv_2_2)) | ((tick_npt3 & thread3_rsel_m) & tlu_none_priv_3_3))
    tick_npt_priv_act_m <= ((tick_npriv_r_m & (~ifu_ttype_vld_m)) & _tick_npt_priv_act_m_61)
    _exu_tick_npt_priv_act_m_62 = (((tick_npt0 & thread0_stg_m_buf) & tlu_none_priv_0_0) | ((tick_npt1 & thread1_stg_m_buf) & tlu_none_priv_1_1))
    _exu_tick_npt_priv_act_m_63 = ((_exu_tick_npt_priv_act_m_62 | ((tick_npt2 & thread2_stg_m_buf) & tlu_none_priv_2_2)) | ((tick_npt3 & thread3_stg_m_buf) & tlu_none_priv_3_3))
    exu_tick_npt_priv_act_m <= (tick_npriv_r_m & _exu_tick_npt_priv_act_m_63)
    sftintctr_incr <= (sftintctr + lit(1, width: 2)).resize(2)
    sftint_user_update_g <= (clr_sftint_g | sftint_rg_rw_g)
    penc_sel_user_update <= (sftint_user_update_w2 & (~swint_g))
    sftint_penc_update <= (sftint_user_update_w2 | swint_g)
    tlu_set_sftint_l_g <= ((~set_sftint_g) | rst_tri_en)
    tlu_clr_sftint_l_g <= ((~clr_sftint_g) | rst_tri_en)
    tlu_wr_sftint_l_g <= ((~sftint_rg_rw_g) | rst_tri_en)
    pil0_en <= ((pil_rw_g & wsr_inst_g) & thread0_wsel_g)
    pil1_en <= ((pil_rw_g & wsr_inst_g) & thread1_wsel_g)
    pil2_en <= ((pil_rw_g & wsr_inst_g) & thread2_wsel_g)
    pil3_en <= ((pil_rw_g & wsr_inst_g) & thread3_wsel_g)
    maxtl_wr_sel <= (tlu_wsr_data_w[2..0] == lit(7, width: 3))
    _thrd0_traps_64 = ((((dnrtry_inst_g | tsa_wr_tid_sel_g) | ifu_thrd_flush_w_0_0) | cwp_cmplt0_pending) | sync_trap_taken_g)
    thrd0_traps <= ((sync_trap_taken_g & thread0_rsel_g) | (pending_trap_sel[0] & (~(_thrd0_traps_64 | (tlu_gl_rw_g & wsr_inst_g)))))
    trp_lvl0_at_maxtl <= (trp_lvl0 == lit(6, width: 3))
    trp_lvl0_at_maxtlless1 <= (trp_lvl0 == lit(5, width: 3))
    wsr_trp_lvl0_data_w <= mux(maxstl_wr_sel_0_0, lit(2, width: 3), mux(maxtl_wr_sel, lit(6, width: 3), tlu_wsr_data_w[2..0]))
    trp_lvl0_incr_w2 <= (thrd0_traps_w2 & (~trp_lvl0_at_maxtl))
    _trp_lvl0_new_65 = mux(dnrtry_inst_w2[0], (trp_lvl0 - lit(1, width: 3)), (trp_lvl0 + cat(lit(0, width: 2), trp_lvl0_incr_w2)).resize(3))
    trp_lvl0_new <= mux(((tl_rw_w2 & wsr_inst_w2) & thread0_wsel_w2), wsr_trp_lvl0_data_w2, mux((local_rst | por_rstint0_w2), lit(6, width: 3), _trp_lvl0_new_65))
    _tl0_en_66 = (((((tl_rw_w2 & wsr_inst_w2) & thread0_wsel_w2) | trp_lvl0_incr_w2) | local_rst) | por_rstint0_w2)
    tl0_en <= (_tl0_en_66 | dnrtry_inst_w2[0])
    tl0_gt_0 <= ((trp_lvl0[2] | trp_lvl0[1]) | trp_lvl0[0])
    _thrd1_traps_67 = ((((dnrtry_inst_g | tsa_wr_tid_sel_g) | ifu_thrd_flush_w_1_1) | cwp_cmplt1_pending) | sync_trap_taken_g)
    thrd1_traps <= ((sync_trap_taken_g & thread1_rsel_g) | (pending_trap_sel[1] & (~(_thrd1_traps_67 | (tlu_gl_rw_g & wsr_inst_g)))))
    trp_lvl1_at_maxtl <= (trp_lvl1 == lit(6, width: 3))
    trp_lvl1_at_maxtlless1 <= (trp_lvl1 == lit(5, width: 3))
    wsr_trp_lvl1_data_w <= mux(maxstl_wr_sel_1_1, lit(2, width: 3), mux(maxtl_wr_sel, lit(6, width: 3), tlu_wsr_data_w[2..0]))
    trp_lvl1_incr_w2 <= (thrd1_traps_w2 & (~trp_lvl1_at_maxtl))
    _trp_lvl1_new_68 = mux(dnrtry_inst_w2[1], (trp_lvl1 - lit(1, width: 3)), (trp_lvl1 + cat(lit(0, width: 2), trp_lvl1_incr_w2)).resize(3))
    trp_lvl1_new <= mux(((tl_rw_w2 & wsr_inst_w2) & thread1_wsel_w2), wsr_trp_lvl1_data_w2, mux((local_rst | por_rstint1_w2), lit(6, width: 3), _trp_lvl1_new_68))
    _tl1_en_69 = (((((tl_rw_w2 & wsr_inst_w2) & thread1_wsel_w2) | trp_lvl1_incr_w2) | local_rst) | por_rstint1_w2)
    tl1_en <= (_tl1_en_69 | dnrtry_inst_w2[1])
    tl1_gt_0 <= ((trp_lvl1[2] | trp_lvl1[1]) | trp_lvl1[0])
    _thrd2_traps_70 = ((((dnrtry_inst_g | tsa_wr_tid_sel_g) | ifu_thrd_flush_w_2_2) | cwp_cmplt2_pending) | sync_trap_taken_g)
    thrd2_traps <= ((sync_trap_taken_g & thread2_rsel_g) | (pending_trap_sel[2] & (~(_thrd2_traps_70 | (tlu_gl_rw_g & wsr_inst_g)))))
    trp_lvl2_at_maxtl <= (trp_lvl2 == lit(6, width: 3))
    trp_lvl2_at_maxtlless1 <= (trp_lvl2 == lit(5, width: 3))
    wsr_trp_lvl2_data_w <= mux(maxstl_wr_sel_2_2, lit(2, width: 3), mux(maxtl_wr_sel, lit(6, width: 3), tlu_wsr_data_w[2..0]))
    trp_lvl2_incr_w2 <= (thrd2_traps_w2 & (~trp_lvl2_at_maxtl))
    _trp_lvl2_new_71 = mux(dnrtry_inst_w2[2], (trp_lvl2 - lit(1, width: 3)), (trp_lvl2 + cat(lit(0, width: 2), trp_lvl2_incr_w2)).resize(3))
    trp_lvl2_new <= mux(((tl_rw_w2 & wsr_inst_w2) & thread2_wsel_w2), wsr_trp_lvl2_data_w2, mux((local_rst | por_rstint2_w2), lit(6, width: 3), _trp_lvl2_new_71))
    _tl2_en_72 = (((((tl_rw_w2 & wsr_inst_w2) & thread2_wsel_w2) | trp_lvl2_incr_w2) | local_rst) | por_rstint2_w2)
    tl2_en <= (_tl2_en_72 | dnrtry_inst_w2[2])
    tl2_gt_0 <= ((trp_lvl2[2] | trp_lvl2[1]) | trp_lvl2[0])
    _thrd3_traps_73 = ((((dnrtry_inst_g | tsa_wr_tid_sel_g) | ifu_thrd_flush_w_3_3) | cwp_cmplt3_pending) | sync_trap_taken_g)
    thrd3_traps <= ((sync_trap_taken_g & thread3_rsel_g) | (pending_trap_sel[3] & (~(_thrd3_traps_73 | (tlu_gl_rw_g & wsr_inst_g)))))
    trp_lvl3_at_maxtl <= (trp_lvl3 == lit(6, width: 3))
    trp_lvl3_at_maxtlless1 <= (trp_lvl3 == lit(5, width: 3))
    wsr_trp_lvl3_data_w <= mux(maxstl_wr_sel_3_3, lit(2, width: 3), mux(maxtl_wr_sel, lit(6, width: 3), tlu_wsr_data_w[2..0]))
    trp_lvl3_incr_w2 <= (thrd3_traps_w2 & (~trp_lvl3_at_maxtl))
    _trp_lvl3_new_74 = mux(dnrtry_inst_w2[3], (trp_lvl3 - lit(1, width: 3)), (trp_lvl3 + cat(lit(0, width: 2), trp_lvl3_incr_w2)).resize(3))
    trp_lvl3_new <= mux(((tl_rw_w2 & wsr_inst_w2) & thread3_wsel_w2), wsr_trp_lvl3_data_w2, mux((local_rst | por_rstint3_w2), lit(6, width: 3), _trp_lvl3_new_74))
    _tl3_en_75 = (((((tl_rw_w2 & wsr_inst_w2) & thread3_wsel_w2) | trp_lvl3_incr_w2) | local_rst) | por_rstint3_w2)
    tl3_en <= (_tl3_en_75 | dnrtry_inst_w2[3])
    tl3_gt_0 <= ((trp_lvl3[2] | trp_lvl3[1]) | trp_lvl3[0])
    tlu_ifu_flush_pipe_w <= ((((early_dside_trap_g & inst_vld_g) | lsu_tlu_defr_trp_taken_g) | local_early_flush_pipe_w) | lsu_ttype_vld_w)
    tlu_flush_all_w <= ((inst_ifu_flush_w | local_early_flush_pipe_w) | (lsu_tlu_early_flush_w & inst_vld_nf_g))
    lsu_ttype_vld_w <= (lsu_tlu_ttype_vld_m2 & inst_vld_g)
    tlu_flush_pipe_w <= tlu_ifu_flush_pipe_w
    tlu_full_flush_pipe_w2 <= (lsu_ttype_vld_w2 | tlu_flush_all_w2)
    tlu_local_flush_w <= local_early_flush_pipe_w
    tlu_early_flush_pipe2_w <= local_early_flush_pipe2_w
    tlu_exu_early_flush_pipe_w <= local_early_flush_pipe3_w
    tlu_early_flush_pipe_w <= local_early_flush_pipe4_w
    _thread_tl_zero_76 = mux(thread1_rsel_e, tlu_lsu_tl_zero_1_1, mux(thread2_rsel_e, tlu_lsu_tl_zero_2_2, tlu_lsu_tl_zero_3_3))
    thread_tl_zero <= mux(thread0_rsel_e, tlu_lsu_tl_zero_0_0, _thread_tl_zero_76)
    _isfsr_flt_vld_m_77 = (((thread0_rsel_m & tlu_isfsr_flt_vld[0]) | (thread1_rsel_m & tlu_isfsr_flt_vld[1])) | (thread2_rsel_m & tlu_isfsr_flt_vld[2]))
    isfsr_flt_vld_m <= (_isfsr_flt_vld_m_77 | (thread3_rsel_m & tlu_isfsr_flt_vld[3]))
    tlu_lsu_pstate_am <= tlu_pstate_am
    _pstate_am_78 = (((thread0_rsel_m & tlu_pstate_am[0]) | (thread1_rsel_m & tlu_pstate_am[1])) | (thread2_rsel_m & tlu_pstate_am[2]))
    pstate_am <= (_pstate_am_78 | (thread3_rsel_m & tlu_pstate_am[3]))
    _trp_lvl_zero_79 = (((thread0_rsel_g & tlu_lsu_tl_zero_0_0) | (thread1_rsel_g & tlu_lsu_tl_zero_1_1)) | (thread2_rsel_g & tlu_lsu_tl_zero_2_2))
    trp_lvl_zero <= (_trp_lvl_zero_79 | (thread3_rsel_g & tlu_lsu_tl_zero_3_3))
    isfsr_trp_wr_m <= reduce_or(isfsr_ftype_sel)
    tlu_itag_acc_sel_g <= itag_acc_sel_g
    isfsr_ctxt_g <= mux(trp_lvl_zero, lit(0, width: 2), lit(2, width: 2))
    isfsr_asi_g <= mux(thread_tl_zero_g, lit(128, width: 8), lit(4, width: 8))
    tlu_isfsr_din_g <= cat(
      isfsr_asi_g, lit(0, width: 2), isfsr_ftype_g, lit(0, width: 1), isfsr_ctxt_g, lit(0, width: 2),
      isfsr_flt_vld_g, lit(1, width: 1)
    )
    dmmu_va_oor_m <= (((exu_tlu_va_oor_m & (~pstate_am)) & memref_m) & (~lsu_tlu_squash_va_oor_m))
    agp_tid_sel <= (dnrtry_inst_g | (tlu_gl_rw_g & wsr_inst_g))
    agp_tid_g <= mux(agp_tid_sel, thrid_g, trap_tid_g)
    tlu_agp_tid_w2 <= agp_tid_w2
    tlu_exu_agp_tid <= agp_tid_w3
    tlu_exu_tid_m <= thrid_m
    tlu_int_tid_m <= tlu_exu_tid_m
    tlu_lsu_tid_m <= tlu_exu_tid_m
    tlu_lsu_asi_update_m <= tlu_exu_cwpccr_update_m
    cwp_cmplt0 <= (((~exu_tlu_cwp_cmplt_tid[1]) & (~exu_tlu_cwp_cmplt_tid[0])) & exu_tlu_cwp_cmplt)
    cwp_cmplt1 <= (((~exu_tlu_cwp_cmplt_tid[1]) & exu_tlu_cwp_cmplt_tid[0]) & exu_tlu_cwp_cmplt)
    cwp_cmplt2 <= ((exu_tlu_cwp_cmplt_tid[1] & (~exu_tlu_cwp_cmplt_tid[0])) & exu_tlu_cwp_cmplt)
    cwp_cmplt3 <= ((exu_tlu_cwp_cmplt_tid[1] & exu_tlu_cwp_cmplt_tid[0]) & exu_tlu_cwp_cmplt)
    pending_dntry0_taken <= (cwp_cmplt0_pending & pending_thrd0_event_taken)
    pending_dntry1_taken <= (cwp_cmplt1_pending & pending_thrd1_event_taken)
    pending_dntry2_taken <= (cwp_cmplt2_pending & pending_thrd2_event_taken)
    pending_dntry3_taken <= (cwp_cmplt3_pending & pending_thrd3_event_taken)
    cwp_cmplt_g <= (((pending_dntry0_taken | pending_dntry1_taken) | pending_dntry2_taken) | pending_dntry3_taken)
    _cwp_cmplt_rtry_g_80 = (((cwp_cmplt0_pending & pending_thrd0_event_taken) & cwp_retry0) | ((cwp_cmplt1_pending & pending_thrd1_event_taken) & cwp_retry1))
    cwp_cmplt_rtry_g <= ((_cwp_cmplt_rtry_g_80 | ((cwp_cmplt2_pending & pending_thrd2_event_taken) & cwp_retry2)) | ((cwp_cmplt3_pending & pending_thrd3_event_taken) & cwp_retry3))
    sscan_tid_sel <= ctu_sscan_tid
    tlu_sscan_tcl_data <= tcl_sscan_test_data
    _sas_hwint_swint_ttype_81 = mux(cpu_mondo_trap_g, lit(124, width: 7), mux(dev_mondo_trap_g, lit(125, width: 7), cat(lit(4, width: 3), tlu_sftint_id)))
    sas_hwint_swint_ttype <= mux(hwint_g, lit(96, width: 7), _sas_hwint_swint_ttype_81)
    sas_rst_ttype_g <= mux(reset_sel_g, cat(lit(0, width: 4), reset_id_g), mux(rst_ttype_sel_1_1, wrap_tlz_ttype, sas_hwint_swint_ttype))
    dffrl_local_rst_l_si <= lit(0, width: 1)
    dff_stgg_va_oor_jl_ret_g_si <= lit(0, width: 1)
    dffr_va_oor_data_acc_excp_w2_si <= lit(0, width: 1)
    dff_stgg_sir_g_si <= lit(0, width: 1)
    tlu_lsu_redmode_rst_d1 <= dff_tlu_lsu_redmode_rst_d1_q
    dff_tlu_lsu_redmode_rst_d1_si <= lit(0, width: 4)
    dff_redmode_insertion_w2_si <= lit(0, width: 1)
    dffr_ibrkpt_trap_g_si <= lit(0, width: 1)
    dffr_ibrkpt_trap_w2_si <= lit(0, width: 1)
    dffr_restore_pc_sel_w1_si <= lit(0, width: 1)
    thrd_rsel_w2 <= dff_thrd_rsel_w2_q
    dff_thrd_rsel_w2_si <= lit(0, width: 3)
    dff_stgdntry_m_din <= cat(done_inst_e, retry_inst_e)
    retry_inst_m_tmp <= dff_stgdntry_m_q[0]
    done_inst_m_tmp <= dff_stgdntry_m_q[1]
    dff_stgdntry_m_si <= lit(0, width: 2)
    dffr_cwp_fastcmplt_uq_g_si <= lit(0, width: 1)
    true_pc_sel_w <= dff_true_pc_sel_w_q
    dff_true_pc_sel_w_si <= lit(0, width: 3)
    ifu_npc_w <= dff_ifu_npc_w_q
    dff_ifu_npc_w_si <= lit(0, width: 49)
    dff_stgdntry_g_din <= cat(done_inst_m, retry_inst_m)
    retry_inst_g_tmp <= dff_stgdntry_g_q[0]
    done_inst_g_tmp <= dff_stgdntry_g_q[1]
    dff_stgdntry_g_si <= lit(0, width: 2)
    dffr_dnrtry_inst_w2_din <= cat(dnrtry3_inst_g, dnrtry2_inst_g, dnrtry1_inst_g, dnrtry0_inst_g)
    dnrtry_inst_w2 <= dffr_dnrtry_inst_w2_q
    dffr_dnrtry_inst_w2_si <= lit(0, width: 4)
    dff_stgdntry_e_din <= cat(ifu_tlu_done_inst_d, ifu_tlu_retry_inst_d)
    retry_inst_e <= dff_stgdntry_e_q[0]
    done_inst_e <= dff_stgdntry_e_q[1]
    dff_stgdntry_e_si <= lit(0, width: 2)
    thrid_e <= dff_thrid_e_q
    dff_thrid_e_si <= lit(0, width: 2)
    thrid_m <= dff_thrid_m_q
    dff_thrid_m_si <= lit(0, width: 2)
    thrid_g <= dff_thrid_g_q
    dff_thrid_g_si <= lit(0, width: 2)
    dff_thread_stg_m_din <= cat(thread3_rsel_e, thread2_rsel_e, thread1_rsel_e, thread0_rsel_e)
    thread0_stg_m <= dff_thread_stg_m_q[0]
    thread1_stg_m <= dff_thread_stg_m_q[1]
    thread2_stg_m <= dff_thread_stg_m_q[2]
    thread3_stg_m <= dff_thread_stg_m_q[3]
    dff_thread_stg_m_si <= lit(0, width: 4)
    dff_thread_rsel_g_din <= cat(thread3_rsel_m, thread2_rsel_m, thread1_rsel_m, thread0_rsel_m)
    thread0_rsel_g <= dff_thread_rsel_g_q[0]
    thread1_rsel_g <= dff_thread_rsel_g_q[1]
    thread2_rsel_g <= dff_thread_rsel_g_q[2]
    thread3_rsel_g <= dff_thread_rsel_g_q[3]
    dff_thread_rsel_g_si <= lit(0, width: 4)
    dff_thread_wsel_g_din <= cat(thread3_rsel_m, thread2_rsel_m, thread1_rsel_m, thread0_rsel_m)
    thread0_wsel_g <= dff_thread_wsel_g_q[0]
    thread1_wsel_g <= dff_thread_wsel_g_q[1]
    thread2_wsel_g <= dff_thread_wsel_g_q[2]
    thread3_wsel_g <= dff_thread_wsel_g_q[3]
    dff_thread_wsel_g_si <= lit(0, width: 4)
    dff_stgdntry_w2_din <= cat(done_inst_g, retry_inst_g)
    retry_inst_w2 <= dff_stgdntry_w2_q[0]
    done_inst_w2 <= dff_stgdntry_w2_q[1]
    dff_stgdntry_w2_si <= lit(0, width: 2)
    dff_stgivld_g_si <= lit(0, width: 1)
    dff_stgivld_w2_si <= lit(0, width: 1)
    dff_stgfcmplt_w2_si <= lit(0, width: 1)
    true_trap_tid_w2 <= dff_true_trap_tid_w2_q
    dff_true_trap_tid_w2_si <= lit(0, width: 2)
    dffr_local_sync_trap_g_si <= lit(0, width: 1)
    dff_stgint_g_din <= cat(ifu_rstint_m, ifu_hwint_m, ifu_swint_m, int_tlu_rstid_m)
    rstid_g <= dff_stgint_g_q[5..0]
    swint_g <= dff_stgint_g_q[6]
    hwint_g <= dff_stgint_g_q[7]
    rstint_g <= dff_stgint_g_q[8]
    dff_stgint_g_si <= lit(0, width: 9)
    dff_por_rstint_w2_si <= lit(0, width: 1)
    tlu_cpu_mondo_trap <= dffr_tlu_cpu_mondo_trap_q
    dffr_tlu_cpu_mondo_trap_si <= lit(0, width: 4)
    tlu_dev_mondo_trap <= dffr_tlu_dev_mondo_trap_q
    dffr_tlu_dev_mondo_trap_si <= lit(0, width: 4)
    tlu_resum_err_trap <= dffr_tlu_resum_err_trap_q
    dffr_tlu_resum_err_trap_si <= lit(0, width: 4)
    dffr_cpu_mondo_trap_w2_si <= lit(0, width: 1)
    dffr_dev_mondo_trap_w2_si <= lit(0, width: 1)
    dff_stgeftt_g_din <= cat(exu_tlu_ttype_m, exu_tlu_ttype_vld_m, ifu_tlu_ttype_m, ifu_ttype_vld_m)
    ifu_ttype_vld_tmp_g <= dff_stgeftt_g_q[0]
    ifu_ttype_tmp_g <= dff_stgeftt_g_q[9..1]
    exu_ttype_vld_g <= dff_stgeftt_g_q[10]
    exu_ttype_g <= dff_stgeftt_g_q[19..11]
    dff_stgeftt_g_si <= lit(0, width: 20)
    dffr_htrap_ill_inst_uf_g_si <= lit(0, width: 1)
    dffr_spu_ill_inst_uf_g_si <= lit(0, width: 1)
    dffr_picl_wrap_pend_0_din <= pib_picl_wrap[0]
    dffr_picl_wrap_pend_0_rst <= (local_rst | ((thread_inst_vld_w2_0_0 & (~pib_picl_wrap[0])) & (~tlu_full_flush_pipe_w2)))
    dffr_picl_wrap_pend_0_si <= lit(0, width: 1)
    dffr_picl_wrap_pend_1_din <= pib_picl_wrap[1]
    dffr_picl_wrap_pend_1_rst <= (local_rst | ((thread_inst_vld_w2_1_1 & (~pib_picl_wrap[1])) & (~tlu_full_flush_pipe_w2)))
    dffr_picl_wrap_pend_1_si <= lit(0, width: 1)
    dffr_picl_wrap_pend_2_din <= pib_picl_wrap[2]
    dffr_picl_wrap_pend_2_rst <= (local_rst | ((thread_inst_vld_w2_2_2 & (~pib_picl_wrap[2])) & (~tlu_full_flush_pipe_w2)))
    dffr_picl_wrap_pend_2_si <= lit(0, width: 1)
    dffr_picl_wrap_pend_3_din <= pib_picl_wrap[3]
    dffr_picl_wrap_pend_3_rst <= (local_rst | ((thread_inst_vld_w2_3_3 & (~pib_picl_wrap[3])) & (~tlu_full_flush_pipe_w2)))
    dffr_picl_wrap_pend_3_si <= lit(0, width: 1)
    pib_pich_wrap_q <= dffr_pib_pich_wrap_q
    dffr_pib_pich_wrap_si <= lit(0, width: 4)
    dffr_pich_wrap_flg_m_si <= lit(0, width: 1)
    dffr_tlu_pic_cnt_en_m_si <= lit(0, width: 1)
    dffr_pic_trap_en_m_si <= lit(0, width: 1)
    dffr_pic_cnt_en_w_si <= lit(0, width: 1)
    dffr_pic_cnt_en_w2_si <= lit(0, width: 1)
    dffr_tlu_tcc_inst_w_din <= exu_tlu_ttype_m[8]
    dffr_tlu_tcc_inst_w_si <= lit(0, width: 1)
    dffr_pib_wrap_trap_nq_g_si <= lit(0, width: 1)
    dffr_ffu_ill_inst_uf_g_si <= lit(0, width: 1)
    dffr_lsu_defr_trap_w2_si <= lit(0, width: 1)
    dffr_pib_priv_act_trap_g_si <= lit(0, width: 1)
    local_sync_ttype_g <= mx_local_sync_ttype_dout
    mx_local_sync_ttype_in0 <= lit(8, width: 9)
    mx_local_sync_ttype_in1 <= lit(48, width: 9)
    mx_local_sync_ttype_sel1 <= (~va_oor_inst_acc_excp_g)
    dffr_exu_ue_trap_g_si <= lit(0, width: 1)
    early_sync_ttype_g <= mx_early_sync_ttype_dout
    early_sync_ttype_w2 <= dff_early_sync_ttype_w2_q
    dff_early_sync_ttype_w2_si <= lit(0, width: 9)
    dff_sync_trap_taken_w2_si <= lit(0, width: 1)
    dff_cwp_en_thrd_reset_din <= cat(pend_to_thrd3_reset, pend_to_thrd2_reset, pend_to_thrd1_reset, pend_to_thrd0_reset)
    cwp_en_thrd_reset <= dff_cwp_en_thrd_reset_q
    dff_cwp_en_thrd_reset_si <= lit(0, width: 4)
    dffre_trap_cwp0_enb_rst <= cwp_en_thrd_reset[0]
    dffre_trap_cwp0_enb_en <= (exu_tlu_spill & spill_thrd0)
    dffre_trap_cwp0_enb_si <= lit(0, width: 1)
    dffre_trap_cwp1_enb_rst <= cwp_en_thrd_reset[1]
    dffre_trap_cwp1_enb_en <= (exu_tlu_spill & spill_thrd1)
    dffre_trap_cwp1_enb_si <= lit(0, width: 1)
    dffre_trap_cwp2_enb_rst <= cwp_en_thrd_reset[2]
    dffre_trap_cwp2_enb_en <= (exu_tlu_spill & spill_thrd2)
    dffre_trap_cwp2_enb_si <= lit(0, width: 1)
    dffre_trap_cwp3_enb_rst <= cwp_en_thrd_reset[3]
    dffre_trap_cwp3_enb_en <= (exu_tlu_spill & spill_thrd3)
    dffre_trap_cwp3_enb_si <= lit(0, width: 1)
    dffre_lsu_async_vld_en_w2_0_din <= lsu_async_vld_en_g_0_0
    dffre_lsu_async_vld_en_w2_0_en <= lsu_async_vld_en_g_0_0
    dffre_lsu_async_vld_en_w2_0_si <= lit(0, width: 1)
    dffre_lsu_async_vld_en_w2_1_din <= lsu_async_vld_en_g_1_1
    dffre_lsu_async_vld_en_w2_1_en <= lsu_async_vld_en_g_1_1
    dffre_lsu_async_vld_en_w2_1_si <= lit(0, width: 1)
    dffre_lsu_async_vld_en_w2_2_din <= lsu_async_vld_en_g_2_2
    dffre_lsu_async_vld_en_w2_2_en <= lsu_async_vld_en_g_2_2
    dffre_lsu_async_vld_en_w2_2_si <= lit(0, width: 1)
    dffre_lsu_async_vld_en_w2_3_din <= lsu_async_vld_en_g_3_3
    dffre_lsu_async_vld_en_w2_3_en <= lsu_async_vld_en_g_3_3
    dffre_lsu_async_vld_en_w2_3_si <= lit(0, width: 1)
    pending_trap_sel <= ptrap_rrobin_pick_one_hot
    ptrap_rrobin_events <= cat(pending_trap3, pending_trap2, pending_trap1, pending_trap0)
    dffre_pendthrd0_din <= cat(pend_to_thrd0_en, pend_ttype0, cwp_cmplt0, exu_tlu_cwp_retry)
    cwp_retry0 <= dffre_pendthrd0_q[0]
    cwp_cmplt0_pending <= dffre_pendthrd0_q[1]
    pending_ttype0 <= dffre_pendthrd0_q[10..2]
    pending_trap0 <= dffre_pendthrd0_q[11]
    dffre_pendthrd0_si <= lit(0, width: 12)
    dffre_pendthrd1_din <= cat(pend_to_thrd1_en, pend_ttype1, cwp_cmplt1, exu_tlu_cwp_retry)
    cwp_retry1 <= dffre_pendthrd1_q[0]
    cwp_cmplt1_pending <= dffre_pendthrd1_q[1]
    pending_ttype1 <= dffre_pendthrd1_q[10..2]
    pending_trap1 <= dffre_pendthrd1_q[11]
    dffre_pendthrd1_si <= lit(0, width: 12)
    dffre_pendthrd2_din <= cat(pend_to_thrd2_en, pend_ttype2, cwp_cmplt2, exu_tlu_cwp_retry)
    cwp_retry2 <= dffre_pendthrd2_q[0]
    cwp_cmplt2_pending <= dffre_pendthrd2_q[1]
    pending_ttype2 <= dffre_pendthrd2_q[10..2]
    pending_trap2 <= dffre_pendthrd2_q[11]
    dffre_pendthrd2_si <= lit(0, width: 12)
    dffre_pendthrd3_din <= cat(pend_to_thrd3_en, pend_ttype3, cwp_cmplt3, exu_tlu_cwp_retry)
    cwp_retry3 <= dffre_pendthrd3_q[0]
    cwp_cmplt3_pending <= dffre_pendthrd3_q[1]
    pending_ttype3 <= dffre_pendthrd3_q[10..2]
    pending_trap3 <= dffre_pendthrd3_q[11]
    dffre_pendthrd3_si <= lit(0, width: 12)
    pich_cnt_hld_rst_w2 <= dff_pich_cnt_hld_rst_g_q
    dff_pich_cnt_hld_rst_g_si <= lit(0, width: 4)
    dffre_pend_pich_cnt_adj_0_din <= pend_pich_cnt_adj_0_0
    dffre_pend_pich_cnt_adj_0_rst <= (local_rst | pich_cnt_hld_rst_w2[0])
    dffre_pend_pich_cnt_adj_0_en <= pend_pich_cnt_adj_0_0
    dffre_pend_pich_cnt_adj_0_si <= lit(0, width: 1)
    dffre_pend_pich_cnt_adj_1_din <= pend_pich_cnt_adj_1_1
    dffre_pend_pich_cnt_adj_1_rst <= (local_rst | pich_cnt_hld_rst_w2[1])
    dffre_pend_pich_cnt_adj_1_en <= pend_pich_cnt_adj_1_1
    dffre_pend_pich_cnt_adj_1_si <= lit(0, width: 1)
    dffre_pend_pich_cnt_adj_2_din <= pend_pich_cnt_adj_2_2
    dffre_pend_pich_cnt_adj_2_rst <= (local_rst | pich_cnt_hld_rst_w2[2])
    dffre_pend_pich_cnt_adj_2_en <= pend_pich_cnt_adj_2_2
    dffre_pend_pich_cnt_adj_2_si <= lit(0, width: 1)
    dffre_pend_pich_cnt_adj_3_din <= pend_pich_cnt_adj_3_3
    dffre_pend_pich_cnt_adj_3_rst <= (local_rst | pich_cnt_hld_rst_w2[3])
    dffre_pend_pich_cnt_adj_3_en <= pend_pich_cnt_adj_3_3
    dffre_pend_pich_cnt_adj_3_si <= lit(0, width: 1)
    dff_trap_taken_w2_si <= lit(0, width: 1)
    pend_trap_tid_w2 <= dff_pend_trap_tid_w2_q
    dff_pend_trap_tid_w2_si <= lit(0, width: 2)
    dffr_reset_sel_w2_si <= lit(0, width: 1)
    tba_ttype_w1 <= mx_tba_ttype_w2_dout
    mx_tba_ttype_w2_in0 <= cat(lit(0, width: 2), rst_hwdr_ttype_w2)
    mx_tba_ttype_w2_sel1 <= (~tba_ttype_sel_w2)
    final_ttype_sel_w2 <= dffr_final_ttype_sel_w2_q
    dffr_final_ttype_sel_w2_si <= lit(0, width: 4)
    lsu_tlu_ttype_w2 <= dff_lsu_tlu_ttype_w2_q
    dff_lsu_tlu_ttype_w2_si <= lit(0, width: 9)
    adj_lsu_ttype_w2 <= mx_adj_lsu_ttype_w2_dout
    mx_adj_lsu_ttype_w2_in0 <= lit(50, width: 9)
    mx_adj_lsu_ttype_w2_in1 <= lit(48, width: 9)
    mx_adj_lsu_ttype_w2_sel1 <= (va_oor_data_acc_excp_w2 & (~lsu_defr_trap_w2))
    mx_adj_lsu_ttype_w2_sel2 <= (~(va_oor_data_acc_excp_w2 | lsu_defr_trap_w2))
    final_ttype_w2 <= mx_final_ttype_w2_dout
    mx_final_ttype_w2_in0 <= cat(lit(0, width: 2), rst_ttype_w2)
    mx_final_ttype_w2_sel0 <= final_ttype_sel_w2[0]
    mx_final_ttype_w2_sel1 <= final_ttype_sel_w2[1]
    mx_final_ttype_w2_sel2 <= final_ttype_sel_w2[2]
    mx_final_ttype_w2_sel3 <= final_ttype_sel_w2[3]
    pending_ttype <= mx_pending_ttype_dout
    mx_pending_ttype_sel0 <= pending_trap_sel[0]
    mx_pending_ttype_sel1 <= pending_trap_sel[1]
    mx_pending_ttype_sel2 <= pending_trap_sel[2]
    pending_ttype_w2 <= dff_pending_ttype_w2_q
    dff_pending_ttype_w2_si <= lit(0, width: 9)
    rst_hwint_ttype_w2 <= dff_rst_hwint_ttype_w2_q
    dff_rst_hwint_ttype_w2_si <= lit(0, width: 7)
    dffr_rst_hwint_sel_w2_din <= (reduce_or(rst_ttype_sel) | hwint_g)
    dffr_rst_hwint_sel_w2_si <= lit(0, width: 1)
    wrap_tlz_ttype <= mx_wrap_tlz_ttype_dout
    mx_wrap_tlz_ttype_in0 <= lit(95, width: 7)
    mx_wrap_tlz_ttype_in1 <= lit(79, width: 7)
    mx_wrap_tlz_ttype_sel0 <= reduce_or(tlz_trap_g)
    mx_wrap_tlz_ttype_sel1 <= (~reduce_or(tlz_trap_g))
    rst_hwdr_ttype_w2 <= mx_rst_hwdr_ttype_w2_dout
    mx_rst_hwdr_ttype_w2_in0 <= lit(2, width: 7)
    mx_rst_hwdr_ttype_w2_sel1 <= (~rst_hwdr_ttype_sel_w2)
    final_offset_en_w1 <= dffr_final_offset_en_w1_q
    dffr_final_offset_en_w1_si <= lit(0, width: 2)
    final_offset_w1 <= mx_final_offset_w1_dout
    mx_final_offset_w1_in0 <= lit(5, width: 9)
    mx_final_offset_w1_in1 <= lit(2, width: 9)
    mx_final_offset_w1_sel0 <= final_offset_sel_w1_0_0
    mx_final_offset_w1_sel1 <= final_offset_sel_w1_1_1
    mx_final_offset_w1_sel2 <= final_offset_sel_w1_2_2
    dffr_hyper_wdr_early_trap_w2_si <= lit(0, width: 1)
    dffr_tlu_tlu_trap_to_hyper_w2_si <= lit(0, width: 1)
    tlu_early_priv_element_w2 <= dffr_tlu_early_priv_element_w2_q
    dffr_tlu_early_priv_element_w2_si <= lit(0, width: 3)
    dffr_tlu_self_boot_rst_w2_si <= lit(0, width: 1)
    dffr_tsa_wr_tid_sel_w2_si <= lit(0, width: 1)
    dff_tsa_rd_vld_e_si <= lit(0, width: 1)
    dff_thread_wsel_w2_din <= cat(thread3_wsel_g, thread2_wsel_g, thread1_wsel_g, thread0_wsel_g)
    thread0_wsel_w2 <= dff_thread_wsel_w2_q[0]
    thread1_wsel_w2 <= dff_thread_wsel_w2_q[1]
    thread2_wsel_w2 <= dff_thread_wsel_w2_q[2]
    thread3_wsel_w2 <= dff_thread_wsel_w2_q[3]
    dff_thread_wsel_w2_si <= lit(0, width: 4)
    tsa_wr_tpl <= tsawthrd_dout
    tsa_rd_tpl <= tsarthrd_dout
    dff_rst_d1_si <= lit(0, width: 1)
    dffre_tt_init0_rst <= tt_init_rst_0_0
    dffre_tt_init0_si <= lit(0, width: 1)
    dffre_tt_init1_rst <= tt_init_rst_1_1
    dffre_tt_init1_si <= lit(0, width: 1)
    dffre_tt_init2_rst <= tt_init_rst_2_2
    dffre_tt_init2_si <= lit(0, width: 1)
    dffre_tt_init3_rst <= tt_init_rst_3_3
    dffre_tt_init3_si <= lit(0, width: 1)
    dff_tpc_rw_e_si <= lit(0, width: 1)
    dff_tnpc_rw_e_si <= lit(0, width: 1)
    dff_tstate_rw_e_si <= lit(0, width: 1)
    dff_ttype_rw_e_si <= lit(0, width: 1)
    dff_tick_rw_e_si <= lit(0, width: 1)
    dff_tick_npriv_r_e_si <= lit(0, width: 1)
    dff_tickcmp_rw_e_si <= lit(0, width: 1)
    dff_tba_rw_e_si <= lit(0, width: 1)
    dff_pstate_rw_e_si <= lit(0, width: 1)
    dff_tl_rw_d_e_si <= lit(0, width: 1)
    dff_pil_rw_d_e_si <= lit(0, width: 1)
    dff_set_sftint_e_si <= lit(0, width: 1)
    dff_clr_sftint_e_si <= lit(0, width: 1)
    dff_sftint_rg_rw_e_si <= lit(0, width: 1)
    dff_pcr_rsr_e_si <= lit(0, width: 1)
    dff_pic_rsr_e_si <= lit(0, width: 1)
    dff_stickcmp_rw_e_si <= lit(0, width: 1)
    dff_tpc_rw_m_si <= lit(0, width: 1)
    dff_tnpc_rw_m_si <= lit(0, width: 1)
    dff_tstate_rw_m_si <= lit(0, width: 1)
    dff_ttype_rw_m_si <= lit(0, width: 1)
    dff_tick_rw_m_si <= lit(0, width: 1)
    dff_tick_npriv_r_m_si <= lit(0, width: 1)
    dff_tickcmp_rw_m_si <= lit(0, width: 1)
    dff_htickcmp_rw_m_m_si <= lit(0, width: 1)
    dff_tba_rw_m_si <= lit(0, width: 1)
    dff_pstate_rw_m_si <= lit(0, width: 1)
    dff_tl_rw_m_si <= lit(0, width: 1)
    dff_pil_rw_m_si <= lit(0, width: 1)
    dff_set_sftint_m_si <= lit(0, width: 1)
    dff_clr_sftint_m_si <= lit(0, width: 1)
    dff_sftint_rg_rw_m_si <= lit(0, width: 1)
    dff_wsr_inst_m_si <= lit(0, width: 1)
    dff_stickcmp_rw_m_si <= lit(0, width: 1)
    dff_tpc_rw_g_si <= lit(0, width: 1)
    dff_tnpc_rw_g_si <= lit(0, width: 1)
    dff_tstate_rw_g_si <= lit(0, width: 1)
    dff_ttype_rw_g_si <= lit(0, width: 1)
    dff_tick_rw_g_si <= lit(0, width: 1)
    dff_tick_npriv_r_g_si <= lit(0, width: 1)
    dff_tickcmp_rw_g_si <= lit(0, width: 1)
    dff_htickcmp_rw_m_g_si <= lit(0, width: 1)
    dff_tba_rw_g_si <= lit(0, width: 1)
    dff_pstate_rw_g_si <= lit(0, width: 1)
    dff_pstate_rw_w2_si <= lit(0, width: 1)
    dff_tl_rw_g_si <= lit(0, width: 1)
    dff_tl_rw_w2_si <= lit(0, width: 1)
    dff_pil_rw_g_si <= lit(0, width: 1)
    dff_tpc_rw_w2_si <= lit(0, width: 1)
    dff_tnpc_rw_w2_si <= lit(0, width: 1)
    dff_tstate_rw_w2_si <= lit(0, width: 1)
    dff_ttype_rw_w2_si <= lit(0, width: 1)
    dff_htstate_rw_w2_si <= lit(0, width: 1)
    dff_set_sftint_g_si <= lit(0, width: 1)
    dff_clr_sftint_g_si <= lit(0, width: 1)
    dff_sftint_rg_rw_g_si <= lit(0, width: 1)
    dff_wsr_inst_g_si <= lit(0, width: 1)
    dff_wsr_inst_w2_si <= lit(0, width: 1)
    dff_tlu_gl_rw_g_si <= lit(0, width: 1)
    dff_stickcmp_rw_g_si <= lit(0, width: 1)
    dffr_tckctr_cnt_rst <= (local_rst | (~tlu_tick_en_l))
    tckctr <= dffr_tckctr_cnt_q
    dffr_tckctr_cnt_si <= lit(0, width: 2)
    dffe_npt0_en <= tick_en_0_0
    dffe_npt0_si <= lit(0, width: 1)
    dffe_npt1_en <= tick_en_1_1
    dffe_npt1_si <= lit(0, width: 1)
    dffe_npt2_en <= tick_en_2_2
    dffe_npt2_si <= lit(0, width: 1)
    dffe_npt3_en <= tick_en_3_3
    dffe_npt3_si <= lit(0, width: 1)
    sftintctr <= dffr_sftint_cnt_q
    dffr_sftint_cnt_si <= lit(0, width: 2)
    dffr_sftint_user_update_w2_si <= lit(0, width: 1)
    dffr_sftint_pend_wait_0_din <= (sftint_user_update_g & thread0_rsel_dec_g)
    dffr_sftint_pend_wait_0_rst <= (local_rst | sftint_wait_rst_0_0)
    dffr_sftint_pend_wait_0_si <= lit(0, width: 1)
    dffr_sftint_pend_wait_1_din <= (sftint_user_update_g & thread1_rsel_dec_g)
    dffr_sftint_pend_wait_1_rst <= (local_rst | sftint_wait_rst_1_1)
    dffr_sftint_pend_wait_1_si <= lit(0, width: 1)
    dffr_sftint_pend_wait_2_din <= (sftint_user_update_g & thread2_rsel_dec_g)
    dffr_sftint_pend_wait_2_rst <= (local_rst | sftint_wait_rst_2_2)
    dffr_sftint_pend_wait_2_si <= lit(0, width: 1)
    dffr_sftint_pend_wait_3_din <= (sftint_user_update_g & thread3_rsel_dec_g)
    dffr_sftint_pend_wait_3_rst <= (local_rst | sftint_wait_rst_3_3)
    dffr_sftint_pend_wait_3_si <= lit(0, width: 1)
    dffe_sftint_id0_en <= tlu_sftint_penc_sel_0_0
    sftint0_id <= dffe_sftint_id0_q
    dffe_sftint_id0_si <= lit(0, width: 4)
    dffe_sftint_id1_en <= tlu_sftint_penc_sel_1_1
    sftint1_id <= dffe_sftint_id1_q
    dffe_sftint_id1_si <= lit(0, width: 4)
    dffe_sftint_id2_en <= tlu_sftint_penc_sel_2_2
    sftint2_id <= dffe_sftint_id2_q
    dffe_sftint_id2_si <= lit(0, width: 4)
    dffe_sftint_id3_en <= tlu_sftint_penc_sel_3_3
    sftint3_id <= dffe_sftint_id3_q
    dffe_sftint_id3_si <= lit(0, width: 4)
    true_pil0 <= dffe_pil0_q
    dffe_pil0_si <= lit(0, width: 4)
    true_pil1 <= dffe_pil1_q
    dffe_pil1_si <= lit(0, width: 4)
    true_pil2 <= dffe_pil2_q
    dffe_pil2_si <= lit(0, width: 4)
    true_pil3 <= dffe_pil3_q
    dffe_pil3_si <= lit(0, width: 4)
    dff_stgim_g_si <= lit(0, width: 1)
    dff_stgw2_0_si <= lit(0, width: 1)
    wsr_trp_lvl0_data_w2 <= dff_wsr_trp_lvl0_data_w2_q
    dff_wsr_trp_lvl0_data_w2_si <= lit(0, width: 3)
    trp_lvl0 <= dffe_tl0_q
    dffe_tl0_si <= lit(0, width: 3)
    dff_stgw2_1_si <= lit(0, width: 1)
    wsr_trp_lvl1_data_w2 <= dff_wsr_trp_lvl1_data_w2_q
    dff_wsr_trp_lvl1_data_w2_si <= lit(0, width: 3)
    trp_lvl1 <= dffe_tl1_q
    dffe_tl1_si <= lit(0, width: 3)
    dff_stgw2_2_si <= lit(0, width: 1)
    wsr_trp_lvl2_data_w2 <= dff_wsr_trp_lvl2_data_w2_q
    dff_wsr_trp_lvl2_data_w2_si <= lit(0, width: 3)
    trp_lvl2 <= dffe_tl2_q
    dffe_tl2_si <= lit(0, width: 3)
    dff_stgw2_3_si <= lit(0, width: 1)
    wsr_trp_lvl3_data_w2 <= dff_wsr_trp_lvl3_data_w2_q
    dff_wsr_trp_lvl3_data_w2_si <= lit(0, width: 3)
    trp_lvl3 <= dffe_tl3_q
    dffe_tl3_si <= lit(0, width: 3)
    tlz_thread_data <= dff_tlz_thread_data_q
    dff_tlz_thread_data_si <= lit(0, width: 4)
    dffr_tlz_thread_0_din <= tlz_thread_data[0]
    dffr_tlz_thread_0_rst <= ((local_rst | tlz_trap_g_0_0) | thread_inst_vld_g_0_0)
    dffr_tlz_thread_0_en <= (tlz_thread_data[0] & tlu_hpstate_tlz[0])
    dffr_tlz_thread_0_si <= lit(0, width: 1)
    dffr_tlz_thread_1_din <= tlz_thread_data[1]
    dffr_tlz_thread_1_rst <= ((local_rst | tlz_trap_g_1_1) | thread_inst_vld_g_1_1)
    dffr_tlz_thread_1_en <= (tlz_thread_data[1] & tlu_hpstate_tlz[1])
    dffr_tlz_thread_1_si <= lit(0, width: 1)
    dffr_tlz_thread_2_din <= tlz_thread_data[2]
    dffr_tlz_thread_2_rst <= ((local_rst | tlz_trap_g_2_2) | thread_inst_vld_g_2_2)
    dffr_tlz_thread_2_en <= (tlz_thread_data[2] & tlu_hpstate_tlz[2])
    dffr_tlz_thread_2_si <= lit(0, width: 1)
    dffr_tlz_thread_3_din <= tlz_thread_data[3]
    dffr_tlz_thread_3_rst <= ((local_rst | tlz_trap_g_3_3) | thread_inst_vld_g_3_3)
    dffr_tlz_thread_3_en <= (tlz_thread_data[3] & tlu_hpstate_tlz[3])
    dffr_tlz_thread_3_si <= lit(0, width: 1)
    tlz_trap_nq_g <= dffr_tlz_trap_g_q
    dffr_tlz_trap_g_si <= lit(0, width: 4)
    dffr_tlu_flush_all_w2_si <= lit(0, width: 1)
    dffr_lsu_ttype_vld_w2_si <= lit(0, width: 1)
    dffr_local_early_flush_pipe_w_si <= lit(0, width: 1)
    dffr_local_early_flush_pipe2_w_si <= lit(0, width: 1)
    dffr_local_early_flush_pipe3_w_si <= lit(0, width: 1)
    dffr_local_early_flush_pipe4_w_si <= lit(0, width: 1)
    dffr_immu_va_oor_brnchetc_m_si <= lit(0, width: 1)
    dff_memref_e_si <= lit(0, width: 1)
    dff_memref_m_si <= lit(0, width: 1)
    dff_am_stgg_si <= lit(0, width: 1)
    dff_isfsrw_stgg_si <= lit(0, width: 1)
    dff_itag_acc_sel_g_din <= (isfsr_trp_wr_m | ifu_tlu_immu_miss_m)
    dff_itag_acc_sel_g_si <= lit(0, width: 1)
    dff_isfsr_stgg_din <= cat(isfsr_ftype_m, isfsr_flt_vld_m)
    isfsr_flt_vld_g <= dff_isfsr_stgg_q[0]
    isfsr_ftype_g <= dff_isfsr_stgg_q[7..1]
    dff_isfsr_stgg_si <= lit(0, width: 8)
    dff_thread_tl_zero_m_si <= lit(0, width: 1)
    dff_thread_tl_zero_g_si <= lit(0, width: 1)
    dff_dsfsr_stgg_din <= cat(dmmu_va_oor_m, exu_tlu_misalign_addr_jmpl_rtn_m, lsu_tlu_misalign_addr_ldst_atm_m)
    misalign_addr_ldst_atm_g <= dff_dsfsr_stgg_q[0]
    misalign_addr_jmpl_rtn_g <= dff_dsfsr_stgg_q[1]
    dmmu_va_oor_g <= dff_dsfsr_stgg_q[2]
    dff_dsfsr_stgg_si <= lit(0, width: 3)
    agp_tid_w2 <= dff_tlu_agp_tid_w2_q
    dff_tlu_agp_tid_w2_si <= lit(0, width: 2)
    agp_tid_w3 <= dff_agp_tid_w3_q
    dff_agp_tid_w3_si <= lit(0, width: 2)
    dff_ccmplt_stgw2_din <= cat(cwp_cmplt_g, cwp_cmplt_rtry_g)
    cwp_cmplt_rtry_w2 <= dff_ccmplt_stgw2_q[0]
    cwp_cmplt_w2 <= dff_ccmplt_stgw2_q[1]
    dff_ccmplt_stgw2_si <= lit(0, width: 2)
    tcl_sscan_test_data <= mx_sscan_test_data_dout
    mx_sscan_test_data_sel0 <= sscan_tid_sel[0]
    mx_sscan_test_data_sel1 <= sscan_tid_sel[1]
    mx_sscan_test_data_sel2 <= sscan_tid_sel[2]
    mx_sscan_test_data_sel3 <= sscan_tid_sel[3]
    sas_final_ttype_g <= mx_sas_final_ttype_g_dout
    mx_sas_final_ttype_g_in0 <= cat(lit(0, width: 2), sas_rst_ttype_g)
    mx_sas_final_ttype_g_sel0 <= final_ttype_sel_g_0_0
    mx_sas_final_ttype_g_sel1 <= final_ttype_sel_g_1_1
    mx_sas_final_ttype_g_sel2 <= final_ttype_sel_g_2_2
    mx_sas_final_ttype_g_sel3 <= final_ttype_sel_g_3_3
    sas_adj_lsu_ttype_m2 <= mx_sas_adj_lsu_ttype_m2_dout
    mx_sas_adj_lsu_ttype_m2_in0 <= lit(50, width: 9)
    mx_sas_adj_lsu_ttype_m2_in1 <= lit(48, width: 9)
    mx_sas_adj_lsu_ttype_m2_sel1 <= (va_oor_data_acc_excp_g & (~lsu_defr_trap_g))
    mx_sas_adj_lsu_ttype_m2_sel2 <= (~(va_oor_data_acc_excp_g | lsu_defr_trap_g))
    tlu_thread_inst_vld_g_0_0 <= ((inst_vld_g & thread0_rsel_g) & (~pend_pich_cnt_hld[0]))
    tlu_thread_inst_vld_g_1_1 <= ((inst_vld_g & thread1_rsel_g) & (~pend_pich_cnt_hld[1]))
    tlu_thread_inst_vld_g_2_2 <= ((inst_vld_g & thread2_rsel_g) & (~pend_pich_cnt_hld[2]))
    tlu_thread_inst_vld_g_3_3 <= ((inst_vld_g & thread3_rsel_g) & (~pend_pich_cnt_hld[3]))
    tlu_thread_inst_vld_g <= cat(
      tlu_thread_inst_vld_g_3_3, tlu_thread_inst_vld_g_2_2, tlu_thread_inst_vld_g_1_1,
      tlu_thread_inst_vld_g_0_0
    )
    thread_inst_vld_w2_0_0 <= (inst_vld_w2 & thread0_wsel_w2)
    thread_inst_vld_w2_1_1 <= (inst_vld_w2 & thread1_wsel_w2)
    thread_inst_vld_w2_2_2 <= (inst_vld_w2 & thread2_wsel_w2)
    thread_inst_vld_w2_3_3 <= (inst_vld_w2 & thread3_wsel_w2)
    thread_inst_vld_w2 <= cat(
      thread_inst_vld_w2_3_3, thread_inst_vld_w2_2_2, thread_inst_vld_w2_1_1, thread_inst_vld_w2_0_0
    )
    thread_inst_vld_g_0_0 <= (inst_vld_g & thread0_rsel_g)
    thread_inst_vld_g_1_1 <= (inst_vld_g & thread1_rsel_g)
    thread_inst_vld_g_2_2 <= (inst_vld_g & thread2_rsel_g)
    thread_inst_vld_g_3_3 <= (inst_vld_g & thread3_rsel_g)
    thread_inst_vld_g <= cat(thread_inst_vld_g_3_3, thread_inst_vld_g_2_2, thread_inst_vld_g_1_1, thread_inst_vld_g_0_0)
    tlu_tba_en_l_0_0 <= (~((tba_rw_g & wsr_inst_g) & thread0_wsel_g))
    tlu_tba_en_l_1_1 <= (~((tba_rw_g & wsr_inst_g) & thread1_wsel_g))
    tlu_tba_en_l_2_2 <= (~((tba_rw_g & wsr_inst_g) & thread2_wsel_g))
    tlu_tba_en_l_3_3 <= (~((tba_rw_g & wsr_inst_g) & thread3_wsel_g))
    tlu_tba_en_l <= cat(tlu_tba_en_l_3_3, tlu_tba_en_l_2_2, tlu_tba_en_l_1_1, tlu_tba_en_l_0_0)
    tick_en_0_0 <= ((((tick_rw_g & wsr_inst_g) & thread0_wsel_g) | local_rst) | por_rstint0_g)
    tick_en_1_1 <= ((((tick_rw_g & wsr_inst_g) & thread1_wsel_g) | local_rst) | por_rstint1_g)
    tick_en_2_2 <= ((((tick_rw_g & wsr_inst_g) & thread2_wsel_g) | local_rst) | por_rstint2_g)
    tick_en_3_3 <= ((((tick_rw_g & wsr_inst_g) & thread3_wsel_g) | local_rst) | por_rstint3_g)
    tick_en <= cat(tick_en_3_3, tick_en_2_2, tick_en_1_1, tick_en_0_0)
    tlu_tickcmp_en_l_0_0 <= (~((tickcmp_rw_g & wsr_inst_g) & thread0_wsel_g))
    tlu_tickcmp_en_l_1_1 <= (~((tickcmp_rw_g & wsr_inst_g) & thread1_wsel_g))
    tlu_tickcmp_en_l_2_2 <= (~((tickcmp_rw_g & wsr_inst_g) & thread2_wsel_g))
    tlu_tickcmp_en_l_3_3 <= (~((tickcmp_rw_g & wsr_inst_g) & thread3_wsel_g))
    tlu_tickcmp_en_l <= cat(tlu_tickcmp_en_l_3_3, tlu_tickcmp_en_l_2_2, tlu_tickcmp_en_l_1_1, tlu_tickcmp_en_l_0_0)
    tlu_stickcmp_en_l_0_0 <= (~((stickcmp_rw_g & wsr_inst_g) & thread0_wsel_g))
    tlu_stickcmp_en_l_1_1 <= (~((stickcmp_rw_g & wsr_inst_g) & thread1_wsel_g))
    tlu_stickcmp_en_l_2_2 <= (~((stickcmp_rw_g & wsr_inst_g) & thread2_wsel_g))
    tlu_stickcmp_en_l_3_3 <= (~((stickcmp_rw_g & wsr_inst_g) & thread3_wsel_g))
    tlu_stickcmp_en_l <= cat(tlu_stickcmp_en_l_3_3, tlu_stickcmp_en_l_2_2, tlu_stickcmp_en_l_1_1, tlu_stickcmp_en_l_0_0)
    tlu_htickcmp_en_l_0_0 <= (~((htickcmp_rw_g & wsr_inst_g) & thread0_wsel_g))
    tlu_htickcmp_en_l_1_1 <= (~((htickcmp_rw_g & wsr_inst_g) & thread1_wsel_g))
    tlu_htickcmp_en_l_2_2 <= (~((htickcmp_rw_g & wsr_inst_g) & thread2_wsel_g))
    tlu_htickcmp_en_l_3_3 <= (~((htickcmp_rw_g & wsr_inst_g) & thread3_wsel_g))
    tlu_htickcmp_en_l <= cat(tlu_htickcmp_en_l_3_3, tlu_htickcmp_en_l_2_2, tlu_htickcmp_en_l_1_1, tlu_htickcmp_en_l_0_0)
    tpl_maxless1_0_0 <= ((trp_lvl0_at_maxtlless1 | pstate_rmode[0]) & thrd0_traps)
    tpl_maxless1_1_1 <= ((trp_lvl1_at_maxtlless1 | pstate_rmode[1]) & thrd1_traps)
    tpl_maxless1_2_2 <= ((trp_lvl2_at_maxtlless1 | pstate_rmode[2]) & thrd2_traps)
    tpl_maxless1_3_3 <= ((trp_lvl3_at_maxtlless1 | pstate_rmode[3]) & thrd3_traps)
    tpl_maxless1 <= cat(tpl_maxless1_3_3, tpl_maxless1_2_2, tpl_maxless1_1_1, tpl_maxless1_0_0)
    tlu_lsu_redmode_rst_0_0 <= (((((rstint_taken | sirint_taken) & thread0_rsel_g) | tpl_maxless1_0_0) | internal_wdr_trap_0_0) | local_rst)
    tlu_lsu_redmode_rst_1_1 <= (((((rstint_taken | sirint_taken) & thread1_rsel_g) | tpl_maxless1_1_1) | internal_wdr_trap_1_1) | local_rst)
    tlu_lsu_redmode_rst_2_2 <= (((((rstint_taken | sirint_taken) & thread2_rsel_g) | tpl_maxless1_2_2) | internal_wdr_trap_2_2) | local_rst)
    tlu_lsu_redmode_rst_3_3 <= (((((rstint_taken | sirint_taken) & thread3_rsel_g) | tpl_maxless1_3_3) | internal_wdr_trap_3_3) | local_rst)
    tlu_lsu_redmode_rst <= cat(
      tlu_lsu_redmode_rst_3_3, tlu_lsu_redmode_rst_2_2, tlu_lsu_redmode_rst_1_1,
      tlu_lsu_redmode_rst_0_0
    )
    tlu_pstate_din_sel0_0_0 <= (dnrtry_inst_w2[0] & (~rst_tri_en))
    tlu_pstate_din_sel0_1_1 <= ((((pstate_rw_w2 & wsr_inst_w2) & (~rst_tri_en)) & (~tlu_pstate_din_sel0_0_0)) & thread0_wsel_w2)
    tlu_pstate_din_sel0 <= cat(tlu_pstate_din_sel0_1_1, tlu_pstate_din_sel0_0_0)
    tlu_pstate_din_sel1_0_0 <= (dnrtry_inst_w2[1] & (~rst_tri_en))
    tlu_pstate_din_sel1_1_1 <= ((((pstate_rw_w2 & wsr_inst_w2) & (~rst_tri_en)) & (~tlu_pstate_din_sel1_0_0)) & thread1_wsel_w2)
    tlu_pstate_din_sel1 <= cat(tlu_pstate_din_sel1_1_1, tlu_pstate_din_sel1_0_0)
    tlu_pstate_din_sel2_0_0 <= (dnrtry_inst_w2[2] & (~rst_tri_en))
    tlu_pstate_din_sel2_1_1 <= ((((pstate_rw_w2 & wsr_inst_w2) & (~rst_tri_en)) & (~tlu_pstate_din_sel2_0_0)) & thread2_wsel_w2)
    tlu_pstate_din_sel2 <= cat(tlu_pstate_din_sel2_1_1, tlu_pstate_din_sel2_0_0)
    tlu_pstate_din_sel3_0_0 <= (dnrtry_inst_w2[3] & (~rst_tri_en))
    tlu_pstate_din_sel3_1_1 <= ((((pstate_rw_w2 & wsr_inst_w2) & (~rst_tri_en)) & (~tlu_pstate_din_sel3_0_0)) & thread3_wsel_w2)
    tlu_pstate_din_sel3 <= cat(tlu_pstate_din_sel3_1_1, tlu_pstate_din_sel3_0_0)
    update_pstate_w2_0_0 <= ((thrd0_traps_w2 | dnrtry_inst_w2[0]) | ((pstate_rw_w2 & wsr_inst_w2) & thread0_wsel_w2))
    update_pstate_w2_1_1 <= ((thrd1_traps_w2 | dnrtry_inst_w2[1]) | ((pstate_rw_w2 & wsr_inst_w2) & thread1_wsel_w2))
    update_pstate_w2_2_2 <= ((thrd2_traps_w2 | dnrtry_inst_w2[2]) | ((pstate_rw_w2 & wsr_inst_w2) & thread2_wsel_w2))
    update_pstate_w2_3_3 <= ((thrd3_traps_w2 | dnrtry_inst_w2[3]) | ((pstate_rw_w2 & wsr_inst_w2) & thread3_wsel_w2))
    update_pstate_w2 <= cat(update_pstate_w2_3_3, update_pstate_w2_2_2, update_pstate_w2_1_1, update_pstate_w2_0_0)
    tlu_update_pc_l_w_0_0 <= (~(inst_vld_g & thread0_rsel_g))
    tlu_update_pc_l_w_1_1 <= (~(inst_vld_g & thread1_rsel_g))
    tlu_update_pc_l_w_2_2 <= (~(inst_vld_g & thread2_rsel_g))
    tlu_update_pc_l_w_3_3 <= (~(inst_vld_g & thread3_rsel_g))
    tlu_update_pc_l_w <= cat(tlu_update_pc_l_w_3_3, tlu_update_pc_l_w_2_2, tlu_update_pc_l_w_1_1, tlu_update_pc_l_w_0_0)
    thrd_rsel_g_0_0 <= ((thread0_rsel_g & (~pending_thrd_event_taken)) | pending_thrd0_event_taken)
    thrd_rsel_g_1_1 <= ((thread1_rsel_g & (~pending_thrd_event_taken)) | pending_thrd1_event_taken)
    thrd_rsel_g_2_2 <= ((thread2_rsel_g & (~pending_thrd_event_taken)) | pending_thrd2_event_taken)
    thrd_rsel_g <= cat(thrd_rsel_g_2_2, thrd_rsel_g_1_1, thrd_rsel_g_0_0)
    tlu_update_pstate_l_w2_0_0 <= (~(update_pstate_w2_0_0 | local_rst))
    tlu_update_pstate_l_w2_1_1 <= (~(update_pstate_w2_1_1 | local_rst))
    tlu_update_pstate_l_w2_2_2 <= (~(update_pstate_w2_2_2 | local_rst))
    tlu_update_pstate_l_w2_3_3 <= (~(update_pstate_w2_3_3 | local_rst))
    tlu_update_pstate_l_w2 <= cat(
      tlu_update_pstate_l_w2_3_3, tlu_update_pstate_l_w2_2_2, tlu_update_pstate_l_w2_1_1,
      tlu_update_pstate_l_w2_0_0
    )
    local_rdpr_mx1_sel_0_0 <= (tick_rw_e | tick_npriv_r_e)
    local_rdpr_mx1_sel <= cat(tlu_htickcmp_rw_e, stickcmp_rw_e, tickcmp_rw_e, local_rdpr_mx1_sel_0_0)
    tlu_rdpr_mx1_sel_0_0 <= (tickcmp_rw_e & (~rst_tri_en))
    tlu_rdpr_mx1_sel_1_1 <= (stickcmp_rw_e & (~rst_tri_en))
    tlu_rdpr_mx1_sel_2_2 <= (tlu_htickcmp_rw_e & (~rst_tri_en))
    tlu_rdpr_mx1_sel <= cat(tlu_rdpr_mx1_sel_2_2, tlu_rdpr_mx1_sel_1_1, tlu_rdpr_mx1_sel_0_0)
    local_rdpr_mx2_sel_0_0 <= tlu_hyperv_rdpr_sel[0]
    local_rdpr_mx2_sel_1_1 <= tlu_hyperv_rdpr_sel[1]
    local_rdpr_mx2_sel <= cat(pil_rw_e, tl_rw_e, local_rdpr_mx2_sel_1_1, local_rdpr_mx2_sel_0_0)
    tlu_rdpr_mx2_sel_0_0 <= (local_rdpr_mx2_sel_1_1 & (~rst_tri_en))
    tlu_rdpr_mx2_sel_1_1 <= (tl_rw_e & (~rst_tri_en))
    tlu_rdpr_mx2_sel_2_2 <= (pil_rw_e & (~rst_tri_en))
    tlu_rdpr_mx2_sel <= cat(tlu_rdpr_mx2_sel_2_2, tlu_rdpr_mx2_sel_1_1, tlu_rdpr_mx2_sel_0_0)
    local_rdpr_mx3_sel_2_2 <= tlu_hyperv_rdpr_sel[2]
    local_rdpr_mx3_sel <= cat(local_rdpr_mx3_sel_2_2, pstate_rw_e, sftint_rg_rw_e)
    tlu_rdpr_mx3_sel_0_0 <= (pstate_rw_e & (~rst_tri_en))
    tlu_rdpr_mx3_sel_1_1 <= (local_rdpr_mx3_sel_2_2 & (~rst_tri_en))
    tlu_rdpr_mx3_sel <= cat(tlu_rdpr_mx3_sel_1_1, tlu_rdpr_mx3_sel_0_0)
    local_rdpr_mx4_sel <= cat(tstate_rw_e, tnpc_rw_e, tpc_rw_e)
    tlu_rdpr_mx4_sel_0_0 <= (tnpc_rw_e & (~rst_tri_en))
    tlu_rdpr_mx4_sel_1_1 <= (tstate_rw_e & (~rst_tri_en))
    tlu_rdpr_mx4_sel <= cat(tlu_rdpr_mx4_sel_1_1, tlu_rdpr_mx4_sel_0_0)
    local_rdpr_mx5_sel_1_1 <= (tlu_hyperv_rdpr_sel[4] & (~rst_tri_en))
    local_rdpr_mx5_sel_2_2 <= (reduce_or(local_rdpr_mx1_sel) & (~rst_tri_en))
    local_rdpr_mx5_sel_3_3 <= ((pcr_rsr_e | pic_rsr_e) & (~rst_tri_en))
    local_rdpr_mx5_sel <= cat(local_rdpr_mx5_sel_3_3, local_rdpr_mx5_sel_2_2, local_rdpr_mx5_sel_1_1, tba_rw_e)
    tlu_rdpr_mx5_sel_0_0 <= local_rdpr_mx5_sel_1_1
    tlu_rdpr_mx5_sel_1_1 <= local_rdpr_mx5_sel_2_2
    tlu_rdpr_mx5_sel_2_2 <= local_rdpr_mx5_sel_3_3
    tlu_rdpr_mx5_sel <= cat(tlu_rdpr_mx5_sel_2_2, tlu_rdpr_mx5_sel_1_1, tlu_rdpr_mx5_sel_0_0)
    tlu_rdpr_mx6_sel_0_0 <= local_rdpr_mx6_sel_1_1
    tlu_rdpr_mx6_sel_1_1 <= local_rdpr_mx6_sel_2_2
    tlu_rdpr_mx6_sel_2_2 <= local_rdpr_mx6_sel_3_3
    tlu_rdpr_mx6_sel <= cat(tlu_rdpr_mx6_sel_2_2, tlu_rdpr_mx6_sel_1_1, tlu_rdpr_mx6_sel_0_0)
    local_rdpr_mx6_sel_1_1 <= (tlu_hyperv_rdpr_sel[3] & (~rst_tri_en))
    local_rdpr_mx6_sel_2_2 <= (reduce_or(local_rdpr_mx2_sel) & (~rst_tri_en))
    local_rdpr_mx6_sel_3_3 <= (reduce_or(local_rdpr_mx3_sel) & (~rst_tri_en))
    local_rdpr_mx6_sel <= cat(local_rdpr_mx6_sel_3_3, local_rdpr_mx6_sel_2_2, local_rdpr_mx6_sel_1_1, ttype_rw_e)
    tlu_rdpr_mx7_sel_0_0 <= (reduce_or(local_rdpr_mx4_sel) & (~rst_tri_en))
    tlu_rdpr_mx7_sel_1_1 <= (reduce_or(local_rdpr_mx5_sel) & (~rst_tri_en))
    tlu_rdpr_mx7_sel_2_2 <= (reduce_or(local_rdpr_mx6_sel) & (~rst_tri_en))
    tlu_rdpr_mx7_sel_3_3 <= (~reduce_or(cat(tlu_rdpr_mx7_sel_2_2, tlu_rdpr_mx7_sel_1_1, tlu_rdpr_mx7_sel_0_0)))
    tlu_rdpr_mx7_sel <= cat(tlu_rdpr_mx7_sel_3_3, tlu_rdpr_mx7_sel_2_2, tlu_rdpr_mx7_sel_1_1, tlu_rdpr_mx7_sel_0_0)
    true_pc_sel_m_0_0 <= (((retry_inst_m_tmp & (~ifu_tlu_trap_m)) & ifu_tlu_inst_vld_m) & (~(pib_wrap_trap_m | reduce_or(tlz_trap_m))))
    true_pc_sel_m_1_1 <= (((done_inst_m_tmp & (~ifu_tlu_trap_m)) & ifu_tlu_inst_vld_m) & (~(pib_wrap_trap_m | reduce_or(tlz_trap_m))))
    true_pc_sel_m_2_2 <= (~reduce_or(cat(true_pc_sel_m_1_1, true_pc_sel_m_0_0)))
    true_pc_sel_m <= cat(true_pc_sel_m_2_2, true_pc_sel_m_1_1, true_pc_sel_m_0_0)
    tlu_thrd_rsel_e <= cat(thread3_rsel_e, thread2_rsel_e, thread1_rsel_e, thread0_rsel_e)
    ifu_thrd_flush_w_0_0 <= (inst_ifu_flush2_w & thread0_rsel_dec_g)
    ifu_thrd_flush_w_1_1 <= (inst_ifu_flush2_w & thread1_rsel_dec_g)
    ifu_thrd_flush_w_2_2 <= (inst_ifu_flush2_w & thread2_rsel_dec_g)
    ifu_thrd_flush_w_3_3 <= (inst_ifu_flush2_w & thread3_rsel_dec_g)
    ifu_thrd_flush_w <= cat(ifu_thrd_flush_w_3_3, ifu_thrd_flush_w_2_2, ifu_thrd_flush_w_1_1, ifu_thrd_flush_w_0_0)
    tlu_por_rstint_g <= cat(por_rstint3_g, por_rstint2_g, por_rstint1_g, por_rstint0_g)
    internal_wdr_trap_0_0 <= ((thrd0_traps & trp_lvl0_at_maxtl) & (~((por_rstint_g | xir_rstint_g) & thread0_rsel_g)))
    internal_wdr_trap_1_1 <= ((thrd1_traps & trp_lvl1_at_maxtl) & (~((por_rstint_g | xir_rstint_g) & thread1_rsel_g)))
    internal_wdr_trap_2_2 <= ((thrd2_traps & trp_lvl2_at_maxtl) & (~((por_rstint_g | xir_rstint_g) & thread2_rsel_g)))
    internal_wdr_trap_3_3 <= ((thrd3_traps & trp_lvl3_at_maxtl) & (~((por_rstint_g | xir_rstint_g) & thread3_rsel_g)))
    internal_wdr_trap <= cat(internal_wdr_trap_3_3, internal_wdr_trap_2_2, internal_wdr_trap_1_1, internal_wdr_trap_0_0)
    tlu_none_priv_0_0 <= (~(tlu_hpstate_priv[0] | tlu_pstate_priv_buf[0]))
    tlu_none_priv_1_1 <= (~(tlu_hpstate_priv[1] | tlu_pstate_priv_buf[1]))
    tlu_none_priv_2_2 <= (~(tlu_hpstate_priv[2] | tlu_pstate_priv_buf[2]))
    tlu_none_priv_3_3 <= (~(tlu_hpstate_priv[3] | tlu_pstate_priv_buf[3]))
    tlu_none_priv <= cat(tlu_none_priv_3_3, tlu_none_priv_2_2, tlu_none_priv_1_1, tlu_none_priv_0_0)
    tlu_hyper_lite_0_0 <= (tlu_hpstate_priv[0] | ((~tlu_hpstate_enb[0]) & tlu_pstate_priv_buf[0]))
    tlu_hyper_lite_1_1 <= (tlu_hpstate_priv[1] | ((~tlu_hpstate_enb[1]) & tlu_pstate_priv_buf[1]))
    tlu_hyper_lite_2_2 <= (tlu_hpstate_priv[2] | ((~tlu_hpstate_enb[2]) & tlu_pstate_priv_buf[2]))
    tlu_hyper_lite_3_3 <= (tlu_hpstate_priv[3] | ((~tlu_hpstate_enb[3]) & tlu_pstate_priv_buf[3]))
    tlu_hyper_lite <= cat(tlu_hyper_lite_3_3, tlu_hyper_lite_2_2, tlu_hyper_lite_1_1, tlu_hyper_lite_0_0)
    pib_priv_act_trap_thrd_qual_m_0_0 <= (pib_priv_act_trap_m[0] & thread0_rsel_m)
    pib_priv_act_trap_thrd_qual_m_1_1 <= (pib_priv_act_trap_m[1] & thread1_rsel_m)
    pib_priv_act_trap_thrd_qual_m_2_2 <= (pib_priv_act_trap_m[2] & thread2_rsel_m)
    pib_priv_act_trap_thrd_qual_m_3_3 <= (pib_priv_act_trap_m[3] & thread3_rsel_m)
    pib_priv_act_trap_thrd_qual_m <= cat(
      pib_priv_act_trap_thrd_qual_m_3_3, pib_priv_act_trap_thrd_qual_m_2_2,
      pib_priv_act_trap_thrd_qual_m_1_1, pib_priv_act_trap_thrd_qual_m_0_0
    )
    pib_priv_act_trap_thrd_hpstatepriv_qual_m_0_0 <= (pib_priv_act_trap_thrd_qual_m_0_0 & (~tlu_hpstate_priv[0]))
    pib_priv_act_trap_thrd_hpstatepriv_qual_m_1_1 <= (pib_priv_act_trap_thrd_qual_m_1_1 & (~tlu_hpstate_priv[1]))
    pib_priv_act_trap_thrd_hpstatepriv_qual_m_2_2 <= (pib_priv_act_trap_thrd_qual_m_2_2 & (~tlu_hpstate_priv[2]))
    pib_priv_act_trap_thrd_hpstatepriv_qual_m_3_3 <= (pib_priv_act_trap_thrd_qual_m_3_3 & (~tlu_hpstate_priv[3]))
    pib_priv_act_trap_thrd_hpstatepriv_qual_m <= cat(
      pib_priv_act_trap_thrd_hpstatepriv_qual_m_3_3, pib_priv_act_trap_thrd_hpstatepriv_qual_m_2_2,
      pib_priv_act_trap_thrd_hpstatepriv_qual_m_1_1, pib_priv_act_trap_thrd_hpstatepriv_qual_m_0_0
    )
    pib_priv_act_trap_thrd_hpstatepriv_pstatepriv_m_0_0 <= (pib_priv_act_trap_thrd_hpstatepriv_qual_m_0_0 & (~tlu_pstate_priv[0]))
    pib_priv_act_trap_thrd_hpstatepriv_pstatepriv_m_1_1 <= (pib_priv_act_trap_thrd_hpstatepriv_qual_m_1_1 & (~tlu_pstate_priv[1]))
    pib_priv_act_trap_thrd_hpstatepriv_pstatepriv_m_2_2 <= (pib_priv_act_trap_thrd_hpstatepriv_qual_m_2_2 & (~tlu_pstate_priv[2]))
    pib_priv_act_trap_thrd_hpstatepriv_pstatepriv_m_3_3 <= (pib_priv_act_trap_thrd_hpstatepriv_qual_m_3_3 & (~tlu_pstate_priv[3]))
    pib_priv_act_trap_thrd_hpstatepriv_pstatepriv_m <= cat(
      pib_priv_act_trap_thrd_hpstatepriv_pstatepriv_m_3_3,
      pib_priv_act_trap_thrd_hpstatepriv_pstatepriv_m_2_2,
      pib_priv_act_trap_thrd_hpstatepriv_pstatepriv_m_1_1,
      pib_priv_act_trap_thrd_hpstatepriv_pstatepriv_m_0_0
    )
    pib_trap_en_0_0 <= (tlu_int_pstate_ie[0] & (true_pil0 < lit(15, width: 4)))
    pib_trap_en_1_1 <= (tlu_int_pstate_ie[1] & (true_pil1 < lit(15, width: 4)))
    pib_trap_en_2_2 <= (tlu_int_pstate_ie[2] & (true_pil2 < lit(15, width: 4)))
    pib_trap_en_3_3 <= (tlu_int_pstate_ie[3] & (true_pil3 < lit(15, width: 4)))
    pib_trap_en <= cat(pib_trap_en_3_3, pib_trap_en_2_2, pib_trap_en_1_1, pib_trap_en_0_0)
    _pib_wrap_m_0_0_82 = ((dffr_picl_wrap_pend_0_q & thread0_rsel_m) | ((pich_wrap_flg[0] & inst_vld_m) & thread0_rsel_m))
    _pib_wrap_m_0_0_83 = ((pich_onebelow_flg[0] & (inst_vld_m & thread0_rsel_m)) & ((inst_vld_g & thread0_rsel_g) | (inst_vld_w2 & thread0_wsel_w2)))
    _pib_wrap_m_0_0_84 = (((pich_twobelow_flg[0] & (inst_vld_m & thread0_rsel_m)) & (inst_vld_g & thread0_rsel_g)) & (inst_vld_w2 & thread0_wsel_w2))
    _pib_wrap_m_0_0_85 = ((((_pib_wrap_m_0_0_82 | _pib_wrap_m_0_0_83) | _pib_wrap_m_0_0_84) & pib_trap_en_0_0) & (~(tlu_flush_pipe_w & thread0_rsel_g)))
    pib_wrap_m_0_0 <= (_pib_wrap_m_0_0_85 & (~pend_pich_cnt_hld_noqual[0]))
    _pib_wrap_m_1_1_86 = ((dffr_picl_wrap_pend_1_q & thread1_rsel_m) | ((pich_wrap_flg[1] & inst_vld_m) & thread1_rsel_m))
    _pib_wrap_m_1_1_87 = ((pich_onebelow_flg[1] & (inst_vld_m & thread1_rsel_m)) & ((inst_vld_g & thread1_rsel_g) | (inst_vld_w2 & thread1_wsel_w2)))
    _pib_wrap_m_1_1_88 = (((pich_twobelow_flg[1] & (inst_vld_m & thread1_rsel_m)) & (inst_vld_g & thread1_rsel_g)) & (inst_vld_w2 & thread1_wsel_w2))
    _pib_wrap_m_1_1_89 = ((((_pib_wrap_m_1_1_86 | _pib_wrap_m_1_1_87) | _pib_wrap_m_1_1_88) & pib_trap_en_1_1) & (~(tlu_flush_pipe_w & thread1_rsel_g)))
    pib_wrap_m_1_1 <= (_pib_wrap_m_1_1_89 & (~pend_pich_cnt_hld_noqual[1]))
    _pib_wrap_m_2_2_90 = ((dffr_picl_wrap_pend_2_q & thread2_rsel_m) | ((pich_wrap_flg[2] & inst_vld_m) & thread2_rsel_m))
    _pib_wrap_m_2_2_91 = ((pich_onebelow_flg[2] & (inst_vld_m & thread2_rsel_m)) & ((inst_vld_g & thread2_rsel_g) | (inst_vld_w2 & thread2_wsel_w2)))
    _pib_wrap_m_2_2_92 = (((pich_twobelow_flg[2] & (inst_vld_m & thread2_rsel_m)) & (inst_vld_g & thread2_rsel_g)) & (inst_vld_w2 & thread2_wsel_w2))
    _pib_wrap_m_2_2_93 = ((((_pib_wrap_m_2_2_90 | _pib_wrap_m_2_2_91) | _pib_wrap_m_2_2_92) & pib_trap_en_2_2) & (~(tlu_flush_pipe_w & thread2_rsel_g)))
    pib_wrap_m_2_2 <= (_pib_wrap_m_2_2_93 & (~pend_pich_cnt_hld_noqual[2]))
    _pib_wrap_m_3_3_94 = ((dffr_picl_wrap_pend_3_q & thread3_rsel_m) | ((pich_wrap_flg[3] & inst_vld_m) & thread3_rsel_m))
    _pib_wrap_m_3_3_95 = ((pich_onebelow_flg[3] & (inst_vld_m & thread3_rsel_m)) & ((inst_vld_g & thread3_rsel_g) | (inst_vld_w2 & thread3_wsel_w2)))
    _pib_wrap_m_3_3_96 = (((pich_twobelow_flg[3] & (inst_vld_m & thread3_rsel_m)) & (inst_vld_g & thread3_rsel_g)) & (inst_vld_w2 & thread3_wsel_w2))
    _pib_wrap_m_3_3_97 = ((((_pib_wrap_m_3_3_94 | _pib_wrap_m_3_3_95) | _pib_wrap_m_3_3_96) & pib_trap_en_3_3) & (~(tlu_flush_pipe_w & thread3_rsel_g)))
    pib_wrap_m_3_3 <= (_pib_wrap_m_3_3_97 & (~pend_pich_cnt_hld_noqual[3]))
    pib_wrap_m <= cat(pib_wrap_m_3_3, pib_wrap_m_2_2, pib_wrap_m_1_1, pib_wrap_m_0_0)
    pib_pich_wrap_m_0_0 <= (((_pib_wrap_m_0_0_82 | _pib_wrap_m_0_0_83) | _pib_wrap_m_0_0_84) & (~(tlu_flush_pipe_w & thread0_rsel_g)))
    pib_pich_wrap_m_1_1 <= (((_pib_wrap_m_1_1_86 | _pib_wrap_m_1_1_87) | _pib_wrap_m_1_1_88) & (~(tlu_flush_pipe_w & thread1_rsel_g)))
    pib_pich_wrap_m_2_2 <= (((_pib_wrap_m_2_2_90 | _pib_wrap_m_2_2_91) | _pib_wrap_m_2_2_92) & (~(tlu_flush_pipe_w & thread2_rsel_g)))
    pib_pich_wrap_m_3_3 <= (((_pib_wrap_m_3_3_94 | _pib_wrap_m_3_3_95) | _pib_wrap_m_3_3_96) & (~(tlu_flush_pipe_w & thread3_rsel_g)))
    pib_pich_wrap_m <= cat(pib_pich_wrap_m_3_3, pib_pich_wrap_m_2_2, pib_pich_wrap_m_1_1, pib_pich_wrap_m_0_0)
    _pic_cnt_en_0_0_98 = ((((~tlu_hpstate_priv[0]) & (~tlu_pstate_priv_buf[0])) & tlu_pcr_ut[0]) | (((~tlu_hpstate_enb[0]) & tlu_hpstate_priv[0]) & tlu_pcr_st[0]))
    pic_cnt_en_0_0 <= (_pic_cnt_en_0_0_98 | (((tlu_hpstate_enb[0] & tlu_pstate_priv_buf[0]) & (~tlu_hpstate_priv[0])) & tlu_pcr_st[0]))
    _pic_cnt_en_1_1_99 = ((((~tlu_hpstate_priv[1]) & (~tlu_pstate_priv_buf[1])) & tlu_pcr_ut[1]) | (((~tlu_hpstate_enb[1]) & tlu_hpstate_priv[1]) & tlu_pcr_st[1]))
    pic_cnt_en_1_1 <= (_pic_cnt_en_1_1_99 | (((tlu_hpstate_enb[1] & tlu_pstate_priv_buf[1]) & (~tlu_hpstate_priv[1])) & tlu_pcr_st[1]))
    _pic_cnt_en_2_2_100 = ((((~tlu_hpstate_priv[2]) & (~tlu_pstate_priv_buf[2])) & tlu_pcr_ut[2]) | (((~tlu_hpstate_enb[2]) & tlu_hpstate_priv[2]) & tlu_pcr_st[2]))
    pic_cnt_en_2_2 <= (_pic_cnt_en_2_2_100 | (((tlu_hpstate_enb[2] & tlu_pstate_priv_buf[2]) & (~tlu_hpstate_priv[2])) & tlu_pcr_st[2]))
    _pic_cnt_en_3_3_101 = ((((~tlu_hpstate_priv[3]) & (~tlu_pstate_priv_buf[3])) & tlu_pcr_ut[3]) | (((~tlu_hpstate_enb[3]) & tlu_hpstate_priv[3]) & tlu_pcr_st[3]))
    pic_cnt_en_3_3 <= (_pic_cnt_en_3_3_101 | (((tlu_hpstate_enb[3] & tlu_pstate_priv_buf[3]) & (~tlu_hpstate_priv[3])) & tlu_pcr_st[3]))
    pic_cnt_en <= cat(pic_cnt_en_3_3, pic_cnt_en_2_2, pic_cnt_en_1_1, pic_cnt_en_0_0)
    lsu_defr_trp_taken_w2_0_0 <= (lsu_defr_trap_w2 & thread0_wsel_w2)
    lsu_defr_trp_taken_w2_1_1 <= (lsu_defr_trap_w2 & thread1_wsel_w2)
    lsu_defr_trp_taken_w2_2_2 <= (lsu_defr_trap_w2 & thread2_wsel_w2)
    lsu_defr_trp_taken_w2_3_3 <= (lsu_defr_trap_w2 & thread3_wsel_w2)
    lsu_defr_trp_taken_w2 <= cat(
      lsu_defr_trp_taken_w2_3_3, lsu_defr_trp_taken_w2_2_2, lsu_defr_trp_taken_w2_1_1,
      lsu_defr_trp_taken_w2_0_0
    )
    lsu_async_vld_en_g_0_0 <= ((local_lsu_async_ttype_vld_w & dmmu_async_thrd0) & (~lsu_defr_trp_taken_w2_0_0))
    lsu_async_vld_en_g_1_1 <= ((local_lsu_async_ttype_vld_w & dmmu_async_thrd1) & (~lsu_defr_trp_taken_w2_1_1))
    lsu_async_vld_en_g_2_2 <= ((local_lsu_async_ttype_vld_w & dmmu_async_thrd2) & (~lsu_defr_trp_taken_w2_2_2))
    lsu_async_vld_en_g_3_3 <= ((local_lsu_async_ttype_vld_w & dmmu_async_thrd3) & (~lsu_defr_trp_taken_w2_3_3))
    lsu_async_vld_en_g <= cat(
      lsu_async_vld_en_g_3_3, lsu_async_vld_en_g_2_2, lsu_async_vld_en_g_1_1, lsu_async_vld_en_g_0_0
    )
    pend_pich_cnt_adj_0_0 <= ((_pend_to_thrd0_en_34 | (lsu_async_vld_en_g_0_0 & (~dffre_lsu_async_vld_en_w2_0_q))) & pic_cnt_en_0_0)
    pend_pich_cnt_adj_1_1 <= ((_pend_to_thrd1_en_36 | (lsu_async_vld_en_g_1_1 & (~dffre_lsu_async_vld_en_w2_1_q))) & pic_cnt_en_1_1)
    pend_pich_cnt_adj_2_2 <= ((_pend_to_thrd2_en_39 | (lsu_async_vld_en_g_2_2 & (~dffre_lsu_async_vld_en_w2_2_q))) & pic_cnt_en_2_2)
    pend_pich_cnt_adj_3_3 <= ((_pend_to_thrd3_en_42 | (lsu_async_vld_en_g_3_3 & (~dffre_lsu_async_vld_en_w2_3_q))) & pic_cnt_en_3_3)
    pend_pich_cnt_adj <= cat(pend_pich_cnt_adj_3_3, pend_pich_cnt_adj_2_2, pend_pich_cnt_adj_1_1, pend_pich_cnt_adj_0_0)
    _final_ttype_sel_g_0_0_102 = ((((((hwint_g | swint_g) | sir_inst_g) | reduce_or(tlz_trap_g)) | pib_wrap_trap_g) & inst_vld_g) & (~lsu_defr_trap_g))
    final_ttype_sel_g_0_0 <= ((rstint_g | rst_tri_en) | _final_ttype_sel_g_0_0_102)
    _final_ttype_sel_g_1_1_103 = (((ifu_ttype_vld_g | exu_ttype_vld_g) | va_oor_inst_acc_excp_g) | (local_sync_trap_g & (~(lsu_tlu_priv_action_g | misalign_addr_ldst_atm_g))))
    _final_ttype_sel_g_1_1_104 = (_final_ttype_sel_g_1_1_103 & (~(((((rstint_g | sir_inst_g) | hwint_g) | swint_g) | rst_tri_en) | reduce_or(tlz_trap_g))))
    final_ttype_sel_g_1_1 <= (((_final_ttype_sel_g_1_1_104 & inst_vld_g) & (~lsu_defr_trap_g)) & (~pib_wrap_trap_g))
    _final_ttype_sel_g_2_2_105 = (((lsu_tlu_ttype_vld_m2 & inst_vld_g) | va_oor_data_acc_excp_g) & (~reduce_or(cat(final_ttype_sel_g_1_1, final_ttype_sel_g_0_0))))
    final_ttype_sel_g_2_2 <= (_final_ttype_sel_g_2_2_105 | (lsu_defr_trap_g & (~(rst_tri_en | rstint_g))))
    final_ttype_sel_g_3_3 <= (~reduce_or(cat(final_ttype_sel_g_2_2, final_ttype_sel_g_1_1, final_ttype_sel_g_0_0)))
    final_ttype_sel_g <= cat(final_ttype_sel_g_3_3, final_ttype_sel_g_2_2, final_ttype_sel_g_1_1, final_ttype_sel_g_0_0)
    rst_ttype_sel_1_1 <= (reduce_or(tlz_trap_g) | pib_wrap_trap_g)
    rst_ttype_sel <= cat(rst_ttype_sel_1_1, reset_sel_g)
    early_ttype_sel_0_0 <= ((reset_sel_g | hwint_g) | reduce_or(tlz_trap_g))
    early_ttype_sel_2_2 <= (((~inst_vld_nf_g) | inst_ifu_flush_w) | (~reduce_or(cat(local_early_flush_pipe_w, early_ttype_sel_0_0))))
    early_ttype_sel <= cat(early_ttype_sel_2_2, local_early_flush_pipe_w, early_ttype_sel_0_0)
    final_offset_en_g_0_0 <= (trap_to_redmode & (~(sir_inst_g | internal_wdr)))
    final_offset_en_g_1_1 <= (internal_wdr & (~final_offset_en_g_0_0))
    final_offset_en_g <= cat(final_offset_en_g_1_1, final_offset_en_g_0_0)
    final_offset_sel_w1_0_0 <= (final_offset_en_w1[0] & (~rst_tri_en))
    final_offset_sel_w1_1_1 <= (final_offset_en_w1[1] & (~rst_tri_en))
    final_offset_sel_w1_2_2 <= (~reduce_or(cat(final_offset_sel_w1_1_1, final_offset_sel_w1_0_0)))
    final_offset_sel_w1 <= cat(final_offset_sel_w1_2_2, final_offset_sel_w1_1_1, final_offset_sel_w1_0_0)
    tlu_pc_mxsel_w2_0_0 <= (tlu_self_boot_rst_w2 | rst_tri_en)
    tlu_pc_mxsel_w2_1_1 <= (local_select_tba_w2 & (~(rst_tri_en | tlu_self_boot_rst_w2)))
    tlu_pc_mxsel_w2_2_2 <= (~reduce_or(cat(tlu_pc_mxsel_w2_1_1, tlu_pc_mxsel_w2_0_0)))
    tlu_pc_mxsel_w2 <= cat(tlu_pc_mxsel_w2_2_2, tlu_pc_mxsel_w2_1_1, tlu_pc_mxsel_w2_0_0)
    select_tba_element_w2_0_0 <= ((~(tlu_trap_to_hyper_w2 | lsu_defr_trap_w2)) & tlu_early_priv_element_w2[0])
    select_tba_element_w2_1_1 <= (((~tlu_trap_to_hyper_w2) & reduce_or(tlu_early_priv_element_w2[2..1])) & (~lsu_defr_trap_w2))
    select_tba_element_w2 <= cat(select_tba_element_w2_1_1, select_tba_element_w2_0_0)
    tlu_early_priv_element_g_0_0 <= (early_priv_traps_g & early_ttype_sel_2_2)
    tlu_early_priv_element_g_1_1 <= (early_priv_traps_g & (~early_ttype_sel_2_2))
    _tlu_early_priv_element_g_2_2_106 = ((((misalign_addr_jmpl_rtn_g | misalign_addr_ldst_atm_g) | ifu_ttype_vld_g) | exu_hyper_traps_g) | lsu_tlu_priv_action_g)
    tlu_early_priv_element_g_2_2 <= (lsu_tlu_wtchpt_trp_g & (~_tlu_early_priv_element_g_2_2_106))
    tlu_early_priv_element_g <= cat(tlu_early_priv_element_g_2_2, tlu_early_priv_element_g_1_1, tlu_early_priv_element_g_0_0)
    thrid_w2_0_0 <= (thread1_wsel_w2 | thread3_wsel_w2)
    thrid_w2_1_1 <= (thread2_wsel_w2 | thread3_wsel_w2)
    thrid_w2 <= cat(thrid_w2_1_1, thrid_w2_0_0)
    tsa_wr_vld_0_0 <= ((trap_taken_w2 | local_rst) | ((tpc_rw_w2 | tstate_rw_w2) & wsr_inst_w2))
    tsa_wr_vld_1_1 <= ((trap_taken_w2 | local_rst) | (((tnpc_rw_w2 | ttype_rw_w2) | htstate_rw_w2) & wsr_inst_w2))
    tsa_wr_vld <= cat(tsa_wr_vld_1_1, tsa_wr_vld_0_0)
    tlu_thread_wsel_g <= cat(thread3_rsel_dec_g, thread2_rsel_dec_g, thread1_rsel_dec_g, thread0_rsel_dec_g)
    tt_init_rst_0_0 <= (local_rst | ((tsa_ttype_en & reduce_or(tsa_wr_vld)) & thread0_wtrp_w2))
    tt_init_rst_1_1 <= (local_rst | ((tsa_ttype_en & reduce_or(tsa_wr_vld)) & thread1_wtrp_w2))
    tt_init_rst_2_2 <= (local_rst | ((tsa_ttype_en & reduce_or(tsa_wr_vld)) & thread2_wtrp_w2))
    tt_init_rst_3_3 <= (local_rst | ((tsa_ttype_en & reduce_or(tsa_wr_vld)) & thread3_wtrp_w2))
    tt_init_rst <= cat(tt_init_rst_3_3, tt_init_rst_2_2, tt_init_rst_1_1, tt_init_rst_0_0)
    tlu_tickcmp_sel_0_0 <= ((~tckctr[1]) & (~tckctr[0]))
    tlu_tickcmp_sel_1_1 <= ((~tckctr[1]) & tckctr[0])
    tlu_tickcmp_sel_2_2 <= (tckctr[1] & (~tckctr[0]))
    tlu_tickcmp_sel_3_3 <= (tckctr[1] & tckctr[0])
    tlu_tickcmp_sel <= cat(tlu_tickcmp_sel_3_3, tlu_tickcmp_sel_2_2, tlu_tickcmp_sel_1_1, tlu_tickcmp_sel_0_0)
    sftint_penc_thrd_0_0 <= ((swint_g & thread0_rsel_g) | (penc_sel_user_update & thread0_wsel_w2))
    sftint_penc_thrd_1_1 <= ((swint_g & thread1_rsel_g) | (penc_sel_user_update & thread1_wsel_w2))
    sftint_penc_thrd_2_2 <= ((swint_g & thread2_rsel_g) | (penc_sel_user_update & thread2_wsel_w2))
    sftint_penc_thrd <= cat(sftint_penc_thrd_2_2, sftint_penc_thrd_1_1, sftint_penc_thrd_0_0)
    tlu_sftint_penc_sel_0_0 <= (((((~sftintctr[1]) & (~sftintctr[0])) & (~sftint_penc_update)) | sftint_penc_thrd_0_0) & (~rst_tri_en))
    tlu_sftint_penc_sel_1_1 <= (((((~sftintctr[1]) & sftintctr[0]) & (~sftint_penc_update)) | sftint_penc_thrd_1_1) & (~rst_tri_en))
    tlu_sftint_penc_sel_2_2 <= ((((sftintctr[1] & (~sftintctr[0])) & (~sftint_penc_update)) | sftint_penc_thrd_2_2) & (~rst_tri_en))
    tlu_sftint_penc_sel_3_3 <= (~reduce_or(cat(tlu_sftint_penc_sel_2_2, tlu_sftint_penc_sel_1_1, tlu_sftint_penc_sel_0_0)))
    tlu_sftint_penc_sel <= cat(
      tlu_sftint_penc_sel_3_3, tlu_sftint_penc_sel_2_2, tlu_sftint_penc_sel_1_1,
      tlu_sftint_penc_sel_0_0
    )
    sftint_wait_rst_0_0 <= (dffr_sftint_pend_wait_0_q & tlu_sftint_penc_sel_0_0)
    sftint_wait_rst_1_1 <= (dffr_sftint_pend_wait_1_q & tlu_sftint_penc_sel_1_1)
    sftint_wait_rst_2_2 <= (dffr_sftint_pend_wait_2_q & tlu_sftint_penc_sel_2_2)
    sftint_wait_rst_3_3 <= (dffr_sftint_pend_wait_3_q & tlu_sftint_penc_sel_3_3)
    sftint_wait_rst <= cat(sftint_wait_rst_3_3, sftint_wait_rst_2_2, sftint_wait_rst_1_1, sftint_wait_rst_0_0)
    tlu_sftint_en_l_g_0_0 <= ((~((((set_sftint_g | clr_sftint_g) | sftint_rg_rw_g) & wsr_inst_g) & thread0_rsel_dec_g)) & tlu_rst_l)
    tlu_sftint_en_l_g_1_1 <= ((~((((set_sftint_g | clr_sftint_g) | sftint_rg_rw_g) & wsr_inst_g) & thread1_rsel_dec_g)) & tlu_rst_l)
    tlu_sftint_en_l_g_2_2 <= ((~((((set_sftint_g | clr_sftint_g) | sftint_rg_rw_g) & wsr_inst_g) & thread2_rsel_dec_g)) & tlu_rst_l)
    tlu_sftint_en_l_g_3_3 <= ((~((((set_sftint_g | clr_sftint_g) | sftint_rg_rw_g) & wsr_inst_g) & thread3_rsel_dec_g)) & tlu_rst_l)
    tlu_sftint_en_l_g <= cat(tlu_sftint_en_l_g_3_3, tlu_sftint_en_l_g_2_2, tlu_sftint_en_l_g_1_1, tlu_sftint_en_l_g_0_0)
    tlu_sftint_mx_sel_0_0 <= (~reduce_or(cat(tlu_sftint_mx_sel_3_3, tlu_sftint_mx_sel_2_2, tlu_sftint_mx_sel_1_1)))
    tlu_sftint_mx_sel_1_1 <= ((((set_sftint_g | clr_sftint_g) | sftint_rg_rw_g) & thread1_rsel_dec_g) & (~rst_tri_en))
    tlu_sftint_mx_sel_2_2 <= ((((set_sftint_g | clr_sftint_g) | sftint_rg_rw_g) & thread2_rsel_dec_g) & (~rst_tri_en))
    tlu_sftint_mx_sel_3_3 <= ((((set_sftint_g | clr_sftint_g) | sftint_rg_rw_g) & thread3_rsel_dec_g) & (~rst_tri_en))
    tlu_sftint_mx_sel <= cat(tlu_sftint_mx_sel_3_3, tlu_sftint_mx_sel_2_2, tlu_sftint_mx_sel_1_1, tlu_sftint_mx_sel_0_0)
    tlu_int_sftint_pend_0_0 <= (reduce_or(sftint0_id) & (~dffr_sftint_pend_wait_0_q))
    tlu_int_sftint_pend_1_1 <= (reduce_or(sftint1_id) & (~dffr_sftint_pend_wait_1_q))
    tlu_int_sftint_pend_2_2 <= (reduce_or(sftint2_id) & (~dffr_sftint_pend_wait_2_q))
    tlu_int_sftint_pend_3_3 <= (reduce_or(sftint3_id) & (~dffr_sftint_pend_wait_3_q))
    tlu_int_sftint_pend <= cat(
      tlu_int_sftint_pend_3_3, tlu_int_sftint_pend_2_2, tlu_int_sftint_pend_1_1,
      tlu_int_sftint_pend_0_0
    )
    sftint_only_vld_0_0 <= mux(tlu_int_sftint_pend_0_0, (sftint0_id > true_pil0), lit(0, width: 1))
    sftint_only_vld_1_1 <= mux(tlu_int_sftint_pend_1_1, (sftint1_id > true_pil1), lit(0, width: 1))
    sftint_only_vld_2_2 <= mux(tlu_int_sftint_pend_2_2, (sftint2_id > true_pil2), lit(0, width: 1))
    sftint_only_vld_3_3 <= mux(tlu_int_sftint_pend_3_3, (sftint3_id > true_pil3), lit(0, width: 1))
    sftint_only_vld <= cat(sftint_only_vld_3_3, sftint_only_vld_2_2, sftint_only_vld_1_1, sftint_only_vld_0_0)
    tlu_sftint_vld_0_0 <= ((tlu_cpu_mondo_trap[0] | tlu_dev_mondo_trap[0]) | sftint_only_vld_0_0)
    tlu_sftint_vld_1_1 <= ((tlu_cpu_mondo_trap[1] | tlu_dev_mondo_trap[1]) | sftint_only_vld_1_1)
    tlu_sftint_vld_2_2 <= ((tlu_cpu_mondo_trap[2] | tlu_dev_mondo_trap[2]) | sftint_only_vld_2_2)
    tlu_sftint_vld_3_3 <= ((tlu_cpu_mondo_trap[3] | tlu_dev_mondo_trap[3]) | sftint_only_vld_3_3)
    tlu_sftint_vld <= cat(tlu_sftint_vld_3_3, tlu_sftint_vld_2_2, tlu_sftint_vld_1_1, tlu_sftint_vld_0_0)
    tlu_hintp_vld_0_0 <= tlu_hintp[0]
    tlu_hintp_vld_1_1 <= tlu_hintp[1]
    tlu_hintp_vld_2_2 <= tlu_hintp[2]
    tlu_hintp_vld_3_3 <= tlu_hintp[3]
    tlu_hintp_vld <= cat(tlu_hintp_vld_3_3, tlu_hintp_vld_2_2, tlu_hintp_vld_1_1, tlu_hintp_vld_0_0)
    tlu_rerr_vld_0_0 <= tlu_resum_err_trap[0]
    tlu_rerr_vld_1_1 <= tlu_resum_err_trap[1]
    tlu_rerr_vld_2_2 <= tlu_resum_err_trap[2]
    tlu_rerr_vld_3_3 <= tlu_resum_err_trap[3]
    tlu_rerr_vld <= cat(tlu_rerr_vld_3_3, tlu_rerr_vld_2_2, tlu_rerr_vld_1_1, tlu_rerr_vld_0_0)
    pil_cmp_en_0_0 <= (~(tlu_hpstate_priv[0] & tlu_hpstate_enb[0]))
    pil_cmp_en_1_1 <= (~(tlu_hpstate_priv[1] & tlu_hpstate_enb[1]))
    pil_cmp_en_2_2 <= (~(tlu_hpstate_priv[2] & tlu_hpstate_enb[2]))
    pil_cmp_en_3_3 <= (~(tlu_hpstate_priv[3] & tlu_hpstate_enb[3]))
    pil_cmp_en <= cat(pil_cmp_en_3_3, pil_cmp_en_2_2, pil_cmp_en_1_1, pil_cmp_en_0_0)
    maxstl_wr_sel_0_0 <= ((~tlu_hyper_lite_0_0) & (tlu_wsr_data_w[2..0] > lit(2, width: 3)))
    maxstl_wr_sel_1_1 <= ((~tlu_hyper_lite_1_1) & (tlu_wsr_data_w[2..0] > lit(2, width: 3)))
    maxstl_wr_sel_2_2 <= ((~tlu_hyper_lite_2_2) & (tlu_wsr_data_w[2..0] > lit(2, width: 3)))
    maxstl_wr_sel_3_3 <= ((~tlu_hyper_lite_3_3) & (tlu_wsr_data_w[2..0] > lit(2, width: 3)))
    maxstl_wr_sel <= cat(maxstl_wr_sel_3_3, maxstl_wr_sel_2_2, maxstl_wr_sel_1_1, maxstl_wr_sel_0_0)
    tlu_thrd_traps_w2 <= cat(thrd3_traps_w2, thrd2_traps_w2, thrd1_traps_w2, thrd0_traps_w2)
    trp_lvl_at_maxstl_0_0 <= (trp_lvl0 == lit(2, width: 3))
    trp_lvl_at_maxstl_1_1 <= (trp_lvl1 == lit(2, width: 3))
    trp_lvl_at_maxstl_2_2 <= (trp_lvl2 == lit(2, width: 3))
    trp_lvl_at_maxstl_3_3 <= (trp_lvl3 == lit(2, width: 3))
    trp_lvl_at_maxstl <= cat(trp_lvl_at_maxstl_3_3, trp_lvl_at_maxstl_2_2, trp_lvl_at_maxstl_1_1, trp_lvl_at_maxstl_0_0)
    trp_lvl_gte_maxstl_0_0 <= ((trp_lvl0 > lit(2, width: 3)) | trp_lvl_at_maxstl_0_0)
    trp_lvl_gte_maxstl_1_1 <= ((trp_lvl1 > lit(2, width: 3)) | trp_lvl_at_maxstl_1_1)
    trp_lvl_gte_maxstl_2_2 <= ((trp_lvl2 > lit(2, width: 3)) | trp_lvl_at_maxstl_2_2)
    trp_lvl_gte_maxstl_3_3 <= ((trp_lvl3 > lit(2, width: 3)) | trp_lvl_at_maxstl_3_3)
    trp_lvl_gte_maxstl <= cat(
      trp_lvl_gte_maxstl_3_3, trp_lvl_gte_maxstl_2_2, trp_lvl_gte_maxstl_1_1, trp_lvl_gte_maxstl_0_0
    )
    tlu_lsu_tl_zero_0_0 <= (((~trp_lvl0[2]) & (~trp_lvl0[1])) & (~trp_lvl0[0]))
    tlu_lsu_tl_zero_1_1 <= (((~trp_lvl1[2]) & (~trp_lvl1[1])) & (~trp_lvl1[0]))
    tlu_lsu_tl_zero_2_2 <= (((~trp_lvl2[2]) & (~trp_lvl2[1])) & (~trp_lvl2[0]))
    tlu_lsu_tl_zero_3_3 <= (((~trp_lvl3[2]) & (~trp_lvl3[1])) & (~trp_lvl3[0]))
    tlu_lsu_tl_zero <= cat(tlu_lsu_tl_zero_3_3, tlu_lsu_tl_zero_2_2, tlu_lsu_tl_zero_1_1, tlu_lsu_tl_zero_0_0)
    tlz_thread_set_0_0 <= ((~(tlu_lsu_tl_zero_0_0 | reduce_or(trp_lvl0_new))) & tl0_en)
    tlz_thread_set_1_1 <= ((~(tlu_lsu_tl_zero_1_1 | reduce_or(trp_lvl1_new))) & tl1_en)
    tlz_thread_set_2_2 <= ((~(tlu_lsu_tl_zero_2_2 | reduce_or(trp_lvl2_new))) & tl2_en)
    tlz_thread_set_3_3 <= ((~(tlu_lsu_tl_zero_3_3 | reduce_or(trp_lvl3_new))) & tl3_en)
    tlz_thread_set <= cat(tlz_thread_set_3_3, tlz_thread_set_2_2, tlz_thread_set_1_1, tlz_thread_set_0_0)
    _tlz_trap_m_0_0_107 = (((((~ifu_rstint_m) & inst_vld_m) & tlu_lsu_tl_zero_0_0) & thread0_rsel_m) & dffr_tlz_thread_0_q)
    tlz_trap_m_0_0 <= ((_tlz_trap_m_0_0_107 & (~tlu_hpstate_priv[0])) & tlu_hpstate_tlz[0])
    _tlz_trap_m_1_1_108 = (((((~ifu_rstint_m) & inst_vld_m) & tlu_lsu_tl_zero_1_1) & thread1_rsel_m) & dffr_tlz_thread_1_q)
    tlz_trap_m_1_1 <= ((_tlz_trap_m_1_1_108 & (~tlu_hpstate_priv[1])) & tlu_hpstate_tlz[1])
    _tlz_trap_m_2_2_109 = (((((~ifu_rstint_m) & inst_vld_m) & tlu_lsu_tl_zero_2_2) & thread2_rsel_m) & dffr_tlz_thread_2_q)
    tlz_trap_m_2_2 <= ((_tlz_trap_m_2_2_109 & (~tlu_hpstate_priv[2])) & tlu_hpstate_tlz[2])
    _tlz_trap_m_3_3_110 = (((((~ifu_rstint_m) & inst_vld_m) & tlu_lsu_tl_zero_3_3) & thread3_rsel_m) & dffr_tlz_thread_3_q)
    tlz_trap_m_3_3 <= ((_tlz_trap_m_3_3_110 & (~tlu_hpstate_priv[3])) & tlu_hpstate_tlz[3])
    tlz_trap_m <= cat(tlz_trap_m_3_3, tlz_trap_m_2_2, tlz_trap_m_1_1, tlz_trap_m_0_0)
    tlz_exu_trap_m_0_0 <= ((((tlu_lsu_tl_zero_0_0 & thread0_rsel_m) & dffr_tlz_thread_0_q) & (~tlu_hpstate_priv[0])) & tlu_hpstate_tlz[0])
    tlz_exu_trap_m_1_1 <= ((((tlu_lsu_tl_zero_1_1 & thread1_rsel_m) & dffr_tlz_thread_1_q) & (~tlu_hpstate_priv[1])) & tlu_hpstate_tlz[1])
    tlz_exu_trap_m_2_2 <= ((((tlu_lsu_tl_zero_2_2 & thread2_rsel_m) & dffr_tlz_thread_2_q) & (~tlu_hpstate_priv[2])) & tlu_hpstate_tlz[2])
    tlz_exu_trap_m_3_3 <= ((((tlu_lsu_tl_zero_3_3 & thread3_rsel_m) & dffr_tlz_thread_3_q) & (~tlu_hpstate_priv[3])) & tlu_hpstate_tlz[3])
    tlz_exu_trap_m <= cat(tlz_exu_trap_m_3_3, tlz_exu_trap_m_2_2, tlz_exu_trap_m_1_1, tlz_exu_trap_m_0_0)
    tlz_trap_g_0_0 <= (tlz_trap_nq_g[0] & (~inst_ifu_flush2_w))
    tlz_trap_g_1_1 <= (tlz_trap_nq_g[1] & (~inst_ifu_flush2_w))
    tlz_trap_g_2_2 <= (tlz_trap_nq_g[2] & (~inst_ifu_flush2_w))
    tlz_trap_g_3_3 <= (tlz_trap_nq_g[3] & (~inst_ifu_flush2_w))
    tlz_trap_g <= cat(tlz_trap_g_3_3, tlz_trap_g_2_2, tlz_trap_g_1_1, tlz_trap_g_0_0)
    isfsr_ftype_sel_1_1 <= ((~ifu_tlu_priv_violtn_m) & immu_va_oor_brnchetc_m)
    _isfsr_ftype_sel_2_2_111 = (((~ifu_tlu_priv_violtn_m) & exu_tlu_va_oor_jl_ret_m) & (~(exu_tlu_ttype_vld_m | ifu_tlu_ttype_vld_m)))
    isfsr_ftype_sel_2_2 <= (_isfsr_ftype_sel_2_2_111 & (~pstate_am))
    isfsr_ftype_sel <= cat(isfsr_ftype_sel_2_2, isfsr_ftype_sel_1_1, ifu_tlu_priv_violtn_m)
    immu_sfsr_trp_wr_0_0 <= ((isfsr_trp_wr_g & inst_vld_nf_g) & thread0_rsel_g)
    immu_sfsr_trp_wr_1_1 <= ((isfsr_trp_wr_g & inst_vld_nf_g) & thread1_rsel_g)
    immu_sfsr_trp_wr_2_2 <= ((isfsr_trp_wr_g & inst_vld_nf_g) & thread2_rsel_g)
    immu_sfsr_trp_wr_3_3 <= ((isfsr_trp_wr_g & inst_vld_nf_g) & thread3_rsel_g)
    immu_sfsr_trp_wr <= cat(immu_sfsr_trp_wr_3_3, immu_sfsr_trp_wr_2_2, immu_sfsr_trp_wr_1_1, immu_sfsr_trp_wr_0_0)
    isfsr_ftype_m_0_0 <= ifu_tlu_priv_violtn_m
    isfsr_ftype_m_5_5 <= isfsr_ftype_sel_1_1
    isfsr_ftype_m_6_6 <= isfsr_ftype_sel_2_2
    isfsr_ftype_m <= cat(isfsr_ftype_m_6_6, isfsr_ftype_m_5_5, lit(0, width: 4), isfsr_ftype_m_0_0)
    picl_wrap_pend <= cat(
      dffr_picl_wrap_pend_3_q, dffr_picl_wrap_pend_2_q, dffr_picl_wrap_pend_1_q,
      dffr_picl_wrap_pend_0_q
    )
    trap_cwp_enb <= cat(dffre_trap_cwp3_enb_q, dffre_trap_cwp2_enb_q, dffre_trap_cwp1_enb_q, dffre_trap_cwp0_enb_q)
    lsu_async_vld_en_w2 <= cat(
      dffre_lsu_async_vld_en_w2_3_q, dffre_lsu_async_vld_en_w2_2_q, dffre_lsu_async_vld_en_w2_1_q,
      dffre_lsu_async_vld_en_w2_0_q
    )
    pend_pich_cnt_hld_q <= cat(
      dffre_pend_pich_cnt_adj_3_q, dffre_pend_pich_cnt_adj_2_q, dffre_pend_pich_cnt_adj_1_q,
      dffre_pend_pich_cnt_adj_0_q
    )
    tt_unwritten <= cat(dffre_tt_init3_q, dffre_tt_init2_q, dffre_tt_init1_q, dffre_tt_init0_q)
    sftint_pend_wait <= cat(
      dffr_sftint_pend_wait_3_q, dffr_sftint_pend_wait_2_q, dffr_sftint_pend_wait_1_q,
      dffr_sftint_pend_wait_0_q
    )
    tlz_thread <= cat(dffr_tlz_thread_3_q, dffr_tlz_thread_2_q, dffr_tlz_thread_1_q, dffr_tlz_thread_0_q)
    so <= lit(0, width: 1)
  end
end
