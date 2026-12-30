# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: tlu.v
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

# design/sys/iop/sparc/tlu/rtl/tlu.v:44 (fixed configuration)
class Tlu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu"
  end

  input :fast_boot
  input :short_si0
  input :short_si1
  output :short_so0
  output :short_so1
  input :si0
  input :si1
  output :so0
  output :so1
  output :tlu_sftint_vld, width: 4
  output :tlu_hintp_vld, width: 4
  output :tlu_rerr_vld, width: 4
  output :tlu_lsu_tl_zero, width: 4
  output :tlu_lsu_stxa_ack
  output :tlu_lsu_redmode_rst_d1, width: 4
  output :tlu_lsu_pstate_priv, width: 4
  output :tlu_lsu_pstate_cle, width: 4
  output :tlu_lsu_pstate_am, width: 4
  output :tlu_lsu_tid_m, width: 2
  output :tlu_lsu_pcxpkt, width: 26
  output :tlu_lsu_ldxa_tid_w2, width: 2
  output :tlu_lsu_stxa_ack_tid, width: 2
  output :tlu_lsu_redmode, width: 4
  output :tlu_lsu_asi_update_m
  output :tlu_lsu_asi_m, width: 8
  output :tlu_itlb_wr_vld_g
  output :tlu_itlb_tte_tag_w2, width: 59
  output :tlu_itlb_tte_data_w2, width: 43
  output :tlu_itlb_tag_rd_g
  output :tlu_itlb_rw_index_vld_g
  output :tlu_itlb_rw_index_g, width: 6
  output :tlu_itlb_dmp_actxt_g
  output :tlu_itlb_invalidate_all_g
  output :tlu_itlb_dmp_vld_g
  output :tlu_itlb_dmp_all_g
  output :tlu_itlb_dmp_nctxt_g
  output :tlu_ifu_trapnpc_w2, width: 49
  output :tlu_sscan_test_data, width: 63
  output :tlu_itlb_data_rd_g
  output :tlu_ifu_trappc_vld_w1
  output :tlu_ifu_trappc_w2, width: 49
  output :tlu_ifu_trapnpc_vld_w1
  output :tlu_ifu_trap_tid_w1, width: 2
  output :tlu_ifu_rstthr_i2, width: 4
  output :tlu_ifu_rstint_i2
  output :tlu_ifu_resumint_i2
  output :tlu_ifu_pstate_pef, width: 4
  output :tlu_ifu_pstate_ie, width: 4
  output :tlu_ifu_nukeint_i2
  output :tlu_ifu_hwint_i3, width: 4
  output :tlu_idtlb_dmp_thrid_g, width: 2
  output :tlu_idtlb_dmp_key_g, width: 41
  output :tlu_exu_cwpccr_update_m
  output :tlu_exu_cwp_retry_m
  output :tlu_exu_cwp_m, width: 3
  output :tlu_exu_ccr_m, width: 8
  output :tlu_exu_agp_swap
  output :tlu_exu_agp, width: 2
  output :tlu_dtlb_tte_tag_w2, width: 59
  output :tlu_dtlb_tte_data_w2, width: 43
  output :tlu_dtlb_tag_rd_g
  output :tlu_dtlb_rw_index_vld_g
  output :tlu_dtlb_rw_index_g, width: 6
  output :tlu_dtlb_invalidate_all_g
  output :tlu_dtlb_dmp_vld_g
  output :tlu_exu_rsr_data_m, width: 64
  output :tlu_dtlb_dmp_sctxt_g
  output :tlu_dtlb_dmp_pctxt_g
  output :tlu_dtlb_dmp_nctxt_g
  output :tlu_dtlb_dmp_all_g
  output :tlu_dtlb_dmp_actxt_g
  output :tlu_dtlb_data_rd_g
  output :tlu_lsu_int_ldxa_vld_w2
  output :tlu_lsu_ldxa_async_data_vld
  input :ifu_lsu_error_inj, width: 4
  output :tlu_exu_agp_tid, width: 2
  output :tlu_hpstate_priv, width: 4
  output :tlu_hpstate_ibe, width: 4
  output :tlu_hpstate_enb, width: 4
  output :tlu_early_flush_pipe_w
  output :tlu_exu_early_flush_pipe_w
  output :tlu_early_flush_pipe2_w
  output :tlu_lsu_int_ldxa_data_w2, width: 64
  output :tlu_lsu_int_ld_ill_va_w2
  output :tlu_exu_priv_trap_m
  output :tlu_exu_pic_onebelow_m
  output :tlu_exu_pic_twobelow_m
  output :lsu_exu_ldxa_m
  output :lsu_exu_ldxa_data_g, width: 64
  output :tlu_dsfsr_flt_vld, width: 4
  output :tlu_lsu_priv_trap_m
  input :se
  input :arst_l
  input :grst_l
  input :sehold
  input :mem_write_disable
  input :mux_drive_disable
  input :lsu_tlu_wtchpt_trp_g
  input :ifu_tlu_flush_fd3_w
  input :lsu_tlu_ttype_vld_m2
  input :ifu_tlu_flush_fd_w
  input :ifu_tlu_flush_fd2_w
  input :lsu_tlu_ttype_m2, width: 9
  input :lsu_tlu_tlb_st_inst_m
  input :lsu_tlu_tlb_ldst_va_m, width: 11
  input :lsu_tlu_tlb_ld_inst_m
  input :lsu_tlu_tlb_dmp_va_m, width: 35
  input :lsu_tlu_tlb_asi_state_m, width: 8
  input :lsu_tlu_tlb_access_tid_m, width: 2
  input :ifu_tlu_flush_m
  input :lsu_tlu_st_rs3_data_g, width: 64
  input :lsu_tlu_early_flush_w
  input :lsu_tlu_early_flush2_w
  input :lsu_tlu_priv_action_g
  input :lsu_tlu_pcxpkt_ack
  input :lsu_tlu_pctxt_m, width: 13
  input :lsu_tlu_async_ttype_vld_g
  input :lsu_tlu_misalign_addr_ldst_atm_m
  input :ctu_sscan_tid, width: 4
  input :lsu_tlu_intpkt, width: 18
  input :lsu_tlu_async_ttype_g, width: 7
  input :lsu_tlu_rs3_data_g, width: 64
  input :lsu_tlu_defr_trp_taken_g
  input :lsu_tlu_dtlb_done
  input :lsu_tlu_dside_ctxt_m, width: 13
  input :lsu_tlu_dmmu_miss_g
  input :lsu_tlu_daccess_prot_g
  input :lsu_tlu_daccess_excptn_g
  input :lsu_tlu_cpx_vld
  input :ifu_tlu_pc_oor_e
  input :lsu_tlu_cpx_req, width: 4
  input :ifu_tlu_inst_vld_m_bf1
  input :ifu_mmu_trap_m
  input :ifu_tlu_trap_m
  input :lsu_asi_state, width: 8
  input :lsu_asi_reg3, width: 8
  input :lsu_asi_reg2, width: 8
  input :lsu_tlu_async_tid_g, width: 2
  input :lsu_asi_reg1, width: 8
  input :lsu_asi_reg0, width: 8
  input :ifu_tlu_ttype_vld_m
  input :ifu_tlu_ttype_m, width: 9
  input :ifu_tlu_thrid_d, width: 2
  input :ifu_tlu_swint_m
  input :ifu_tlu_sir_inst_m
  input :ifu_tlu_l2imiss, width: 4
  input :ifu_tlu_rstint_m
  input :ifu_tlu_retry_inst_d
  input :ifu_tlu_priv_violtn_m
  input :ifu_tlu_pc_m, width: 49
  input :ifu_tlu_npc_m, width: 49
  input :ifu_tlu_immu_miss_m
  input :ifu_tlu_itlb_done
  input :ifu_tlu_inst_vld_m
  input :ifu_tlu_hwint_m
  input :ifu_lsu_imm_asi_d, width: 9
  input :ifu_lsu_imm_asi_vld_d
  input :ifu_tlu_done_inst_d
  input :ifu_lsu_st_inst_e
  input :ifu_lsu_memref_d
  input :ifu_lsu_ld_inst_e
  input :ffu_tlu_trap_ue
  input :ffu_tlu_trap_other
  input :ffu_tlu_trap_ieee754
  input :ffu_tlu_ill_inst_m
  input :ffu_ifu_tid_w2, width: 2
  input :exu_tlu_va_oor_jl_ret_m
  input :exu_tlu_ttype_vld_m
  input :exu_tlu_ttype_m, width: 9
  input :exu_tlu_va_oor_m
  input :exu_tlu_spill_tid, width: 2
  input :exu_tlu_spill
  input :exu_tlu_spill_other
  input :exu_tlu_spill_wtype, width: 3
  input :exu_tlu_misalign_addr_jmpl_rtn_m
  input :exu_tlu_cwp_retry
  input :exu_mmu_early_va_e, width: 8
  input :exu_tlu_cwp_cmplt_tid, width: 2
  input :exu_tlu_cwp_cmplt
  input :exu_tlu_cwp3, width: 3
  input :exu_tlu_cwp2, width: 3
  input :exu_tlu_cwp1, width: 3
  input :exu_tlu_cwp0, width: 3
  input :exu_tlu_ccr3_w, width: 8
  input :exu_tlu_ccr2_w, width: 8
  input :lsu_tlu_ldst_va_m, width: 10
  input :exu_tlu_ccr1_w, width: 8
  input :exu_tlu_ccr0_w, width: 8
  input :exu_lsu_ldst_va_e, width: 48
  input :const_cpuid, width: 4
  input :rclk
  input :ifu_tlu_sraddr_d, width: 7
  input :ifu_tlu_rsr_inst_d
  input :exu_tlu_wsr_data_m, width: 64
  input :lsu_tlu_rsr_data_e, width: 8
  input :ifu_tlu_sraddr_d_v2, width: 7
  input :ifu_lsu_alt_space_e
  input :lsu_tlu_squash_va_oor_m
  input :ifu_tlu_imiss_e
  input :lsu_tlu_dcache_miss_w2, width: 4
  input :lsu_tlu_l2_dmiss, width: 4
  input :lsu_tlu_stb_full_w2, width: 4
  input :ffu_tlu_fpu_tid, width: 2
  input :ffu_tlu_fpu_cmplt
  input :spu_tlu_rsrv_illgl_m
  input :lsu_pid_state0, width: 3
  input :lsu_pid_state1, width: 3
  input :lsu_pid_state2, width: 3
  input :lsu_pid_state3, width: 3
  input :lsu_tlu_nucleus_ctxt_m
  input :lsu_tlu_tte_pg_sz_g, width: 3
  input :exu_tlu_ue_trap_m
  output :lsu_ifu_inj_ack, width: 4
  input :ifu_tlu_alt_space_d
  input :ifu_lsu_thrid_s, width: 2
  input :lsu_dsfsr_din_g, width: 24
  input :lsu_dmmu_sfsr_trp_wr, width: 4
  input :lsu_mmu_flush_pipe_w
  input :exu_lsu_priority_trap_m
  input :lsu_tlu_wsr_inst_e
  input :lsu_mmu_defr_trp_taken_g

  wire :tlu_rst
  wire :tlu_pib_rsr_data_e, width: 64
  wire :int_rst_l
  wire :tlu_incr_tick, width: 2
  wire :tlu_tckctr_in, width: 2
  wire :tlu_incr64_dout, width: 62
  wire :tlu_tick_incr_din, width: 62
  wire :tlu_tick_ctl_din
  wire :tlu_restore_pc_w1, width: 49
  wire :tlu_restore_npc_w1, width: 49
  wire :tlu_pc_new_w, width: 49
  wire :tlu_npc_new_w, width: 49
  wire :tlu_partial_trap_pc_w1, width: 34
  wire :tlu_int_tid_m, width: 2
  wire :tlu_asi_write_g
  wire :tlu_tte_real_g
  wire :tlu_hpstate_tlz, width: 4
  wire :tlu_asi_state_e, width: 8
  wire :tsa0_dout, width: 80
  wire :tsa1_dout, width: 80
  wire :tlu_wsr_data_w, width: 64
  wire :dmmu_any_sfsr_wr
  wire :dmmu_sfar_wr_en_l, width: 4
  wire :dmmu_sfsr_wr_en_l, width: 4
  wire :immu_any_sfsr_wr
  wire :immu_sfsr_trp_wr, width: 4
  wire :immu_sfsr_wr_en_l, width: 4
  wire :int_tlu_rstid_m, width: 6
  wire :itlb_wr_vld_g
  wire :lsu_tlu_rsr_data_mod_e, width: 8
  wire :mra_byte_wen, width: 20
  wire :mra_rd_ptr, width: 4
  wire :mra_rd_vld
  wire :mra_rdata, width: 150
  wire :mra_wdata, width: 156
  wire :mra_wr_ptr, width: 4
  wire :mra_wr_vld
  wire :tag_access_wdata_sel, width: 3
  wire :tlb_access_rst_l
  wire :tlu_addr_msk_g
  wire :tlu_admp_key_sel
  wire :tlu_clr_sftint_l_g
  wire :tlu_dmp_key_vld_g, width: 5
  wire :tlu_true_pc_sel_w, width: 3
  wire :ifu_npc_w, width: 49
  wire :tlu_dtag_access_w2, width: 35
  wire :tlu_dtsb_size_w2, width: 4
  wire :tlu_dtsb_split_w2
  wire :tlu_agp_tid_w2, width: 2
  wire :tlu_final_offset_w1, width: 9
  wire :tlu_final_ttype_w2, width: 9
  wire :tlu_full_flush_pipe_w2
  wire :tlu_tcc_inst_w
  wire :tlu_local_flush_w
  wire :tlu_idtsb_8k_ptr, width: 48
  wire :tlu_asi_data_nf_vld_w2
  wire :tlu_inst_vld_nq_m
  wire :tlu_int_asi_load
  wire :tlu_int_asi_thrid, width: 2
  wire :tlu_int_asi_vld
  wire :tlu_int_pstate_ie, width: 4
  wire :tlu_int_redmode, width: 4
  wire :tlu_isfsr_din_g, width: 24
  wire :tlu_isfsr_flt_vld, width: 4
  wire :tlu_itsb_size_w2, width: 4
  wire :tlu_itsb_split_w2
  wire :tlu_ldxa_l1mx1_sel, width: 4
  wire :tlu_ldxa_l1mx2_sel, width: 4
  wire :tlu_ldxa_l2mx1_sel, width: 3
  wire :tlu_pil, width: 4
  wire :tlu_tlb_tag_invrt_parity
  wire :tlu_tlb_data_invrt_parity
  wire :tlu_sun4r_tte_g
  wire :tlu_pstate_am, width: 4
  wire :tlu_pstate_din_sel0, width: 2
  wire :tlu_pstate_din_sel1, width: 2
  wire :tlu_pstate_din_sel2, width: 2
  wire :tlu_pstate_din_sel3, width: 2
  wire :tlu_select_redmode
  wire :tlu_select_tba_w2
  wire :tdp_select_tba_w2
  wire :tlu_set_sftint_l_g
  wire :tlu_sftint_en_l_g, width: 4
  wire :tlu_sftint_mx_sel, width: 4
  wire :tlu_sftint_id, width: 4
  wire :tlu_sftint_penc_sel, width: 4
  wire :tlu_slxa_thrd_sel, width: 4
  wire :tlu_tag_access_ctxt_sel_m, width: 3
  wire :tlu_tba_en_l, width: 4
  wire :tlu_thrd_rsel_e, width: 4
  wire :tlu_thrd_wsel_w2, width: 4
  wire :tlu_thread_wsel_g, width: 4
  wire :tlu_thread_inst_vld_g, width: 4
  wire :tlu_tick_en_l
  wire :tlu_tick_npt
  wire :tlu_tickcmp_en_l, width: 4
  wire :tlu_tickcmp_sel, width: 4
  wire :tlu_tl_gt_0_w2
  wire :tlu_trp_lvl, width: 3
  wire :tlu_tte_tag_g, width: 3
  wire :tlu_tte_wr_pid_g, width: 3
  wire :tlu_update_pc_l_w, width: 4
  wire :tlu_trap_cwp_en, width: 4
  wire :tlu_cwp_no_change_m
  wire :tlu_update_pstate_l_w2, width: 4
  wire :tlu_wr_sftint_l_g
  wire :tlu_wsr_inst_nq_g
  wire :tlu_wr_tsa_inst_w2
  wire :tsa_npc_en
  wire :tsa_pc_en
  wire :tsa_rd_tid, width: 2
  wire :tsa_rd_tpl, width: 3
  wire :tsa_rd_vld_e
  wire :tsa_rd_en
  wire :tsa_tstate_en
  wire :tsa_htstate_en
  wire :tsa_ttype_en
  wire :tsa_wdata, width: 136
  wire :tsa_wr_tid, width: 2
  wire :tsa_wr_tpl, width: 3
  wire :tsa_wr_vld, width: 2
  wire :tlu_htstate_rw_d
  wire :tlu_htstate_rw_g
  wire :tlu_htickcmp_rw_e
  wire :tlu_asi_queue_rdata_g, width: 8
  wire :tlu_asi_queue_rd_vld_g
  wire :tlu_ld_data_vld_g
  wire :tlu_va_ill_g
  wire :pib_priv_act_trap_m, width: 4
  wire :tlu_ctxt_cfg_w2, width: 6
  wire :pib_picl_wrap, width: 4
  wire :pib_pich_wrap, width: 4
  wire :pich_wrap_flg, width: 4
  wire :pich_onebelow_flg, width: 4
  wire :pich_twobelow_flg, width: 4
  wire :tlu_pic_onebelow_e
  wire :tlu_pic_twobelow_e
  wire :tlu_pic_wrap_e
  wire :tlu_pcr_ut, width: 4
  wire :tlu_pcr_st, width: 4
  wire :tlu_pic_cnt_en_m
  wire :tlu_dnrtry_global_g, width: 2
  wire :tlu_trap_hpstate_enb
  wire :local_hpstate_priv, width: 4
  wire :tcl_hpstate_priv, width: 4
  wire :local_hpstate_enb, width: 4
  wire :tcl_hpstate_enb, width: 4
  wire :local_pstate_priv, width: 4
  wire :local_pstate_ie, width: 4
  wire :tlu_gl_lvl0, width: 2
  wire :tlu_gl_lvl1, width: 2
  wire :tlu_gl_lvl2, width: 2
  wire :tlu_gl_lvl3, width: 2
  wire :tlu_htba_en_l, width: 4
  wire :tlu_htickcmp_en_l, width: 4
  wire :tlu_set_hintp_sel_g, width: 4
  wire :tlu_stickcmp_en_l, width: 4
  wire :tlu_update_hpstate_l_w2, width: 4
  wire :tlu_wr_hintp_g, width: 4
  wire :tlu_cpu_mondo_cmp, width: 4
  wire :tlu_dev_mondo_cmp, width: 4
  wire :tlu_resum_err_cmp, width: 4
  wire :tlu_hintp, width: 4
  wire :tlu_hpstate_din_sel0, width: 2
  wire :tlu_hpstate_din_sel1, width: 2
  wire :tlu_hpstate_din_sel2, width: 2
  wire :tlu_hpstate_din_sel3, width: 2
  wire :tlu_hyperv_rdpr_sel, width: 5
  wire :tlu_rdpr_mx1_sel, width: 3
  wire :tlu_rdpr_mx2_sel, width: 3
  wire :tlu_rdpr_mx3_sel, width: 2
  wire :tlu_rdpr_mx4_sel, width: 2
  wire :tlu_rdpr_mx5_sel, width: 3
  wire :tlu_rdpr_mx6_sel, width: 3
  wire :tlu_rdpr_mx7_sel, width: 4
  wire :tlu_ibrkpt_trap_w2
  wire :tlu_pc_mxsel_w2, width: 3
  wire :tlu_htickcmp_intdis
  wire :tlu_gl_rw_m
  wire :tlu_por_rstint_g, width: 4
  wire :tlu_thrd_traps_w2, width: 4
  wire :tlu_dnrtry0_inst_g
  wire :tlu_dnrtry1_inst_g
  wire :tlu_dnrtry2_inst_g
  wire :tlu_dnrtry3_inst_g
  wire :tlu_scpd_rd_vld_m
  wire :tlu_scpd_wr_vld_g
  wire :tlu_hscpd_dacc_excpt_m
  wire :tlu_qtail_dacc_excpt_m
  wire :tlu_scpd_rd_addr_m, width: 5
  wire :tlu_scpd_wr_addr_g, width: 5
  wire :tlu_scpd_asi_rdata_g, width: 80
  wire :tlu_asi_rdata_mxsel_g, width: 4
  wire :inc_ind_asi_rd_invr, width: 4
  wire :tlu_local_thrid_g, width: 4
  wire :inc_ind_asi_wr_indr, width: 4
  wire :inc_ind_asi_wr_inrr, width: 4
  wire :inc_ind_indr_grant, width: 4
  wire :inc_ind_ld_int_i1, width: 4
  wire :inc_ind_rstthr_i1, width: 4
  wire :inc_ind_thr_m, width: 4
  wire :inc_indr_req_thrid, width: 2
  wire :inc_indr_req_valid
  wire :ind_inc_thrid_i1, width: 5
  wire :ind_inc_type_i1, width: 2
  wire :int_pending_i2_l, width: 4
  wire :tlu_tag_access_ctxt_g, width: 13
  wire :tlu_lng_ltncy_en_l
  wire :tlu_tsb_rd_ps0_sel
  wire :tlu_tsb_base_w2_d1, width: 35
  wire :scan1_1
  wire :scan1_2
  wire :scan1_3
  wire :scan0_1
  wire :short_scan0_1
  wire :short_scan0_2
  wire :short_scan0_3
  wire :short_scan0_4
  wire :short_scan0_5
  wire :short_scan0_6
  wire :dummy_mra_rdata, width: 10
  wire :tlu_restore_pc_sel_w1
  wire :tlu_itag_acc_sel_g
  wire :tlu_tlb_access_en_l_d1
  wire :intdp_int_pending_i2_l, width: 4
  wire :intdp_ind_inc_thrid_i1, width: 5
  wire :intdp_ind_inc_type_i1, width: 2
  wire :intdp_tlu_lsu_int_ldxa_data_w2, width: 64
  wire :intdp_int_tlu_rstid_m, width: 6
  wire :intdp_tlu_lsu_pcxpkt, width: 26
  wire :intdp_tlu_scpd_asi_rdata_g, width: 64
  wire :intdp_lsu_ind_intpkt_id, width: 6
  wire :intdp_lsu_ind_intpkt_type, width: 2
  wire :intdp_lsu_ind_intpkt_thr, width: 5
  wire :intctl_tlu_ifu_hwint_i3, width: 4
  wire :intctl_tlu_ifu_rstthr_i2, width: 4
  wire :intctl_tlu_ifu_pstate_ie, width: 4
  wire :intctl_inc_ind_ld_int_i1, width: 4
  wire :intctl_inc_ind_rstthr_i1, width: 4
  wire :intctl_inc_ind_indr_grant, width: 4
  wire :intctl_inc_ind_thr_m, width: 4
  wire :intctl_inc_indr_req_thrid, width: 2
  wire :intctl_tlu_asi_rdata_mxsel_g, width: 4
  wire :misctl_tlu_exu_cwp_m, width: 3
  wire :misctl_tlu_exu_ccr_m, width: 8
  wire :misctl_tlu_lsu_asi_m, width: 8
  wire :misctl_tlu_sscan_misctl_data, width: 9
  wire :misctl_tlu_ifu_trappc_w2, width: 49
  wire :misctl_tlu_ifu_trapnpc_w2, width: 49
  wire :misctl_tlu_pc_new_w, width: 49
  wire :misctl_tlu_npc_new_w, width: 49
  wire :misctl_tsa1_wr_vld
  wire :misctl_tsa0_rdata_cwp, width: 3
  wire :misctl_tsa0_rdata_pstate, width: 8
  wire :misctl_tsa0_rdata_asi, width: 8
  wire :misctl_tsa0_rdata_ccr, width: 8
  wire :misctl_tsa0_rdata_gl, width: 2
  wire :misctl_tsa0_rdata_pc, width: 47
  wire :misctl_tsa1_rdata_ttype, width: 9
  wire :misctl_tsa1_rdata_npc, width: 47
  wire :misctl_tsa1_rdata_htstate, width: 4
  wire :tcl_tlu_ifu_trap_tid_w1, width: 2
  wire :tcl_tsa_wr_tpl, width: 3
  wire :tcl_tsa_rd_tid, width: 2
  wire :tcl_tsa_rd_tpl, width: 3
  wire :tcl_tsa_wr_tid, width: 2
  wire :tcl_tsa_wr_vld, width: 2
  wire :tcl_tlu_lsu_tl_zero, width: 4
  wire :tcl_tlu_agp_tid_w2, width: 2
  wire :tcl_tlu_exu_agp_tid, width: 2
  wire :tcl_tlu_true_pc_sel_w, width: 3
  wire :tcl_tlu_tickcmp_en_l, width: 4
  wire :tcl_tlu_stickcmp_en_l, width: 4
  wire :tcl_tlu_tba_en_l, width: 4
  wire :tcl_tlu_thrd_wsel_w2, width: 4
  wire :tcl_tlu_thread_wsel_g, width: 4
  wire :tcl_tlu_final_ttype_w2, width: 9
  wire :tcl_tlu_thread_inst_vld_g, width: 4
  wire :tcl_tlu_update_pc_l_w, width: 4
  wire :tcl_tlu_htickcmp_en_l, width: 4
  wire :tcl_tlu_pstate_din_sel0, width: 2
  wire :tcl_tlu_pstate_din_sel1, width: 2
  wire :tcl_tlu_pstate_din_sel2, width: 2
  wire :tcl_tlu_pstate_din_sel3, width: 2
  wire :tcl_tlu_update_pstate_l_w2, width: 4
  wire :tcl_tlu_trp_lvl, width: 3
  wire :tcl_tlu_pil, width: 4
  wire :tcl_tlu_trap_cwp_en, width: 4
  wire :tcl_tlu_lsu_tid_m, width: 2
  wire :tcl_tlu_sftint_mx_sel, width: 4
  wire :tcl_tlu_sftint_en_l_g, width: 4
  wire :tcl_tlu_sftint_penc_sel, width: 4
  wire :tcl_tlu_sftint_vld, width: 4
  wire :tcl_tlu_int_tid_m, width: 2
  wire :tcl_tlu_tickcmp_sel, width: 4
  wire :tcl_tlu_incr_tick, width: 2
  wire :tcl_immu_sfsr_trp_wr, width: 4
  wire :tcl_tlu_isfsr_din_g, width: 24
  wire :tcl_tlu_thrd_rsel_e, width: 4
  wire :tcl_tlu_rdpr_mx1_sel, width: 3
  wire :tcl_tlu_rdpr_mx2_sel, width: 3
  wire :tcl_tlu_rdpr_mx3_sel, width: 2
  wire :tcl_tlu_rdpr_mx4_sel, width: 2
  wire :tcl_tlu_rdpr_mx5_sel, width: 3
  wire :tcl_tlu_rdpr_mx6_sel, width: 3
  wire :tcl_tlu_rdpr_mx7_sel, width: 4
  wire :tcl_tlu_lsu_pstate_am, width: 4
  wire :tcl_tlu_lsu_redmode_rst_d1, width: 4
  wire :tcl_lsu_tlu_rsr_data_mod_e, width: 8
  wire :tcl_tlu_thrd_traps_w2, width: 4
  wire :tcl_tlu_por_rstint_g, width: 4
  wire :tcl_tlu_hintp_vld, width: 4
  wire :tcl_tlu_rerr_vld, width: 4
  wire :tcl_tlu_final_offset_w1, width: 9
  wire :tcl_tlu_sscan_tcl_data, width: 3
  wire :tcl_tlu_wsr_data_b63_w
  wire :tcl_tlu_wsr_data_w, width: 4
  wire :tcl_pib_pich_wrap, width: 4
  wire :tcl_ifu_npc_w, width: 49
  wire :tdp_tlu_restore_pc_w1, width: 49
  wire :tdp_tlu_restore_npc_w1, width: 49
  wire :tdp_tlu_partial_trap_pc_w1, width: 34
  wire :tdp_tsa_wdata, width: 136
  wire :tdp_tlu_int_pstate_ie, width: 4
  wire :tdp_local_pstate_ie, width: 4
  wire :tdp_tlu_ifu_pstate_pef, width: 4
  wire :tdp_tlu_lsu_pstate_cle, width: 4
  wire :tdp_tlu_lsu_pstate_priv, width: 4
  wire :tdp_tlu_int_redmode, width: 4
  wire :tdp_tlu_lsu_redmode, width: 4
  wire :tdp_tlu_sscan_test_data, width: 51
  wire :tdp_tlu_pstate_am, width: 4
  wire :tdp_tlu_sftint_id, width: 4
  wire :tdp_tlu_dnrtry_global_g, width: 2
  wire :tdp_tlu_tick_incr_din, width: 62
  wire :tdp_tlu_exu_rsr_data_m, width: 64
  wire :tdp_tlu_hpstate_priv, width: 4
  wire :tdp_local_hpstate_priv, width: 4
  wire :tdp_local_hpstate_enb, width: 4
  wire :tdp_local_pstate_priv, width: 4
  wire :tdp_tlu_hpstate_enb, width: 4
  wire :tdp_tcl_hpstate_priv, width: 4
  wire :tdp_tcl_hpstate_enb, width: 4
  wire :tdp_tlu_hpstate_tlz, width: 4
  wire :tdp_tlu_asi_state_e, width: 8
  wire :tdp_tlu_hpstate_ibe, width: 4
  wire :tdp_tsa_rdata, width: 134
  wire :tdp_ifu_lsu_imm_asi_d, width: 8
  wire :tdp_tlu_tick_incr_dout, width: 61
  wire :tsa0_dout_2, width: 80
  wire :tsa0_rd_adr, width: 5
  wire :tsa0_wr_en
  wire :tsa0_nib_wr_en, width: 20
  wire :tsa0_wr_adr, width: 5
  wire :tsa0_din, width: 80
  wire :tsa1_dout_2, width: 80
  wire :tsa1_rd_adr, width: 5
  wire :tsa1_wr_en
  wire :tsa1_nib_wr_en, width: 20
  wire :tsa1_wr_adr, width: 5
  wire :tsa1_din, width: 80
  wire :tick_incr64_in, width: 64
  wire :tick_incr64_out, width: 64
  wire :mmu_ctl_dmmu_sfsr_wr_en_l, width: 4
  wire :mmu_ctl_dmmu_sfar_wr_en_l, width: 4
  wire :mmu_ctl_immu_sfsr_wr_en_l, width: 4
  wire :mmu_ctl_tlu_tte_tag_g, width: 3
  wire :mmu_ctl_tlu_dtlb_rw_index_g, width: 6
  wire :mmu_ctl_tlu_itlb_rw_index_g, width: 6
  wire :mmu_ctl_tlu_idtsb_8k_ptr, width: 48
  wire :mmu_ctl_tlu_slxa_thrd_sel, width: 4
  wire :mmu_ctl_tlu_lsu_ldxa_tid_w2, width: 2
  wire :mmu_ctl_tlu_idtlb_dmp_thrid_g, width: 2
  wire :mmu_ctl_tlu_dmp_key_vld_g, width: 5
  wire :mmu_ctl_tlu_int_asi_thrid, width: 2
  wire :mmu_ctl_tlu_lsu_stxa_ack_tid, width: 2
  wire :mmu_ctl_mra_wr_ptr, width: 4
  wire :mmu_ctl_mra_rd_ptr, width: 4
  wire :mmu_ctl_tag_access_wdata_sel, width: 3
  wire :mmu_ctl_mra_byte_wen, width: 20
  wire :mmu_ctl_tlu_tte_wr_pid_g, width: 3
  wire :mmu_ctl_tlu_ldxa_l1mx1_sel, width: 4
  wire :mmu_ctl_tlu_ldxa_l1mx2_sel, width: 4
  wire :mmu_ctl_tlu_ldxa_l2mx1_sel, width: 3
  wire :mmu_ctl_lsu_ifu_inj_ack, width: 4
  wire :mmu_ctl_tlu_tag_access_ctxt_sel_m, width: 3
  wire :mmu_ctl_spu_tlu_rsrv_illgl_m
  wire :mmu_ctl_lsu_tlu_st_rs3_data_g, width: 2
  wire :mmu_ctl_lsu_tlu_st_rs3_data_b48_g
  wire :mmu_ctl_lsu_tlu_st_rs3_data_b12t0_g, width: 13
  wire :mmu_dp_tlu_dtsb_size_w2, width: 4
  wire :mmu_dp_tlu_dtag_access_w2, width: 35
  wire :mmu_dp_tlu_itsb_size_w2, width: 4
  wire :mmu_dp_tlu_itlb_tte_tag_w2, width: 59
  wire :mmu_dp_tlu_itlb_tte_data_w2, width: 43
  wire :mmu_dp_tlu_dtlb_tte_tag_w2, width: 59
  wire :mmu_dp_tlu_dtlb_tte_data_w2, width: 43
  wire :mmu_dp_tlu_idtlb_dmp_key_g, width: 41
  wire :mmu_dp_tlu_dsfsr_flt_vld, width: 4
  wire :mmu_dp_tlu_isfsr_flt_vld, width: 4
  wire :mmu_dp_mra_wdata, width: 156
  wire :mmu_dp_tlu_ctxt_cfg_w2, width: 6
  wire :mmu_dp_tlu_tag_access_ctxt_g, width: 13
  wire :mmu_dp_lsu_exu_ldxa_data_g, width: 64
  wire :mmu_dp_tlu_tsb_base_w2_d1, width: 35
  wire :mmu_dp_lsu_tlu_st_rs3_data_b63t59_g, width: 5
  wire :mmu_dp_lsu_tlu_st_rs3_data_b47t0_g, width: 48
  wire :mmu_dp_ifu_tlu_pc_m, width: 35
  wire :tlu_hyperv_tlu_hpstate_din_sel0, width: 2
  wire :tlu_hyperv_tlu_hpstate_din_sel1, width: 2
  wire :tlu_hyperv_tlu_hpstate_din_sel2, width: 2
  wire :tlu_hyperv_tlu_hpstate_din_sel3, width: 2
  wire :tlu_hyperv_tlu_update_hpstate_l_w2, width: 4
  wire :tlu_hyperv_tlu_gl_lvl0, width: 2
  wire :tlu_hyperv_tlu_gl_lvl1, width: 2
  wire :tlu_hyperv_tlu_gl_lvl2, width: 2
  wire :tlu_hyperv_tlu_gl_lvl3, width: 2
  wire :tlu_hyperv_tlu_wr_hintp_g, width: 4
  wire :tlu_hyperv_tlu_set_hintp_sel_g, width: 4
  wire :tlu_hyperv_tlu_htba_en_l, width: 4
  wire :tlu_hyperv_tlu_scpd_wr_addr_g, width: 5
  wire :tlu_hyperv_tlu_scpd_rd_addr_m, width: 5
  wire :tlu_hyperv_tlu_hyperv_rdpr_sel, width: 5
  wire :tlu_hyperv_tlu_exu_agp, width: 2
  wire :tlu_hyperv_tlu_cpu_mondo_cmp, width: 4
  wire :tlu_hyperv_tlu_dev_mondo_cmp, width: 4
  wire :tlu_hyperv_tlu_resum_err_cmp, width: 4
  wire :tlu_hyperv_tlu_asi_queue_data_g, width: 8
  wire :tlu_hyperv_tlu_asi_queue_rdata_g, width: 8
  wire :tlu_hyperv_inc_ind_asi_wr_indr, width: 4
  wire :tlu_hyperv_inc_ind_asi_wr_inrr, width: 4
  wire :tlu_hyperv_inc_ind_asi_rd_invr, width: 4
  wire :tlu_hyperv_tlu_local_thrid_g, width: 4
  wire :tlu_hyperv_tlu_wsr_data_w_global, width: 4
  wire :mra_dout, width: 160
  wire :mra_din, width: 160
  wire :mra_word_wen, width: 4
  wire :tlu_pib_tlu_pib_rsr_data_e, width: 64
  wire :tlu_pib_pib_picl_wrap, width: 4
  wire :tlu_pib_pich_wrap_flg, width: 4
  wire :tlu_pib_pich_onebelow_flg, width: 4
  wire :tlu_pib_pich_twobelow_flg, width: 4
  wire :tlu_pib_pib_priv_act_trap_m, width: 4
  wire :tlu_pib_tlu_wsr_data_w, width: 64
  wire :tlu_pib_tlu_pcr_ut, width: 4
  wire :tlu_pib_tlu_pcr_st, width: 4
  wire :tlu_scpd_dout, width: 80
  wire :tlu_scpd_nib_wr_en, width: 20
  wire :tlu_scpd_din, width: 80

  instance :intdp, SparcTluIntdp
  port [:intdp, :int_pending_i2_l] => :intdp_int_pending_i2_l
  port [:intdp, :ind_inc_thrid_i1] => :intdp_ind_inc_thrid_i1
  port [:intdp, :ind_inc_type_i1] => :intdp_ind_inc_type_i1
  port [:intdp, :tlu_lsu_int_ldxa_data_w2] => :intdp_tlu_lsu_int_ldxa_data_w2
  port [:intdp, :int_tlu_rstid_m] => :intdp_int_tlu_rstid_m
  port [:intdp, :tlu_lsu_pcxpkt] => :intdp_tlu_lsu_pcxpkt
  port [:intdp, :so] => :scan1_1
  port :rclk => [:intdp, :rclk]
  port :se => [:intdp, :se]
  port :si1 => [:intdp, :si]
  port :int_rst_l => [:intdp, :tlu_rst_l]
  port :lsu_tlu_rs3_data_g => [:intdp, :lsu_tlu_st_rs3_data_g]
  port :inc_ind_ld_int_i1 => [:intdp, :inc_ind_ld_int_i1]
  port :inc_ind_rstthr_i1 => [:intdp, :inc_ind_rstthr_i1]
  port :tlu_local_thrid_g => [:intdp, :inc_ind_asi_thr]
  port :inc_ind_asi_wr_indr => [:intdp, :inc_ind_asi_wr_indr]
  port :inc_ind_indr_grant => [:intdp, :inc_ind_indr_grant]
  port :inc_ind_thr_m => [:intdp, :inc_ind_thr_m]
  port :inc_ind_asi_wr_inrr => [:intdp, :inc_ind_asi_wr_inrr]
  port :inc_ind_asi_rd_invr => [:intdp, :inc_ind_asi_rd_invr]
  port :inc_indr_req_valid => [:intdp, :inc_indr_req_valid]
  port :inc_indr_req_thrid => [:intdp, :inc_indr_req_thrid]
  port :tlu_asi_rdata_mxsel_g => [:intdp, :tlu_asi_rdata_mxsel_g]
  port :tlu_asi_queue_rdata_g => [:intdp, :tlu_asi_queue_rdata_g]
  port :intdp_tlu_scpd_asi_rdata_g => [:intdp, :tlu_scpd_asi_rdata_g]
  port :intdp_lsu_ind_intpkt_id => [:intdp, :lsu_ind_intpkt_id]
  port :intdp_lsu_ind_intpkt_type => [:intdp, :lsu_ind_intpkt_type]
  port :intdp_lsu_ind_intpkt_thr => [:intdp, :lsu_ind_intpkt_thr]

  instance :intctl, SparcTluIntctl
  port [:intctl, :so] => :scan0_1
  port [:intctl, :int_rst_l] => :int_rst_l
  port [:intctl, :tlu_ifu_hwint_i3] => :intctl_tlu_ifu_hwint_i3
  port [:intctl, :tlu_ifu_rstthr_i2] => :intctl_tlu_ifu_rstthr_i2
  port [:intctl, :tlu_ifu_rstint_i2] => :tlu_ifu_rstint_i2
  port [:intctl, :tlu_ifu_nukeint_i2] => :tlu_ifu_nukeint_i2
  port [:intctl, :tlu_ifu_resumint_i2] => :tlu_ifu_resumint_i2
  port [:intctl, :tlu_ifu_pstate_ie] => :intctl_tlu_ifu_pstate_ie
  port [:intctl, :inc_ind_ld_int_i1] => :intctl_inc_ind_ld_int_i1
  port [:intctl, :inc_indr_req_valid] => :inc_indr_req_valid
  port [:intctl, :inc_ind_rstthr_i1] => :intctl_inc_ind_rstthr_i1
  port [:intctl, :inc_ind_indr_grant] => :intctl_inc_ind_indr_grant
  port [:intctl, :inc_ind_thr_m] => :intctl_inc_ind_thr_m
  port [:intctl, :tlu_lsu_int_ld_ill_va_w2] => :tlu_lsu_int_ld_ill_va_w2
  port [:intctl, :inc_indr_req_thrid] => :intctl_inc_indr_req_thrid
  port [:intctl, :tlu_asi_data_nf_vld_w2] => :tlu_asi_data_nf_vld_w2
  port [:intctl, :tlu_asi_rdata_mxsel_g] => :intctl_tlu_asi_rdata_mxsel_g
  port :rclk => [:intctl, :rclk]
  port :se => [:intctl, :se]
  port :sehold => [:intctl, :sehold]
  port :si0 => [:intctl, :si]
  port :mux_drive_disable => [:intctl, :rst_tri_en]
  port :arst_l => [:intctl, :arst_l]
  port :grst_l => [:intctl, :grst_l]
  port :const_cpuid => [:intctl, :const_cpuid]
  port :lsu_tlu_cpx_vld => [:intctl, :lsu_tlu_cpx_vld]
  port :lsu_tlu_cpx_req => [:intctl, :lsu_tlu_cpx_req]
  port :lsu_tlu_pcxpkt_ack => [:intctl, :lsu_tlu_pcxpkt_ack]
  port :tlu_ld_data_vld_g => [:intctl, :tlu_ld_data_vld_g]
  port :ind_inc_thrid_i1 => [:intctl, :ind_inc_thrid_i1]
  port :ind_inc_type_i1 => [:intctl, :ind_inc_type_i1]
  port :tlu_int_asi_vld => [:intctl, :tlu_int_asi_vld]
  port :tlu_int_asi_load => [:intctl, :tlu_int_asi_load]
  port :tlu_asi_write_g => [:intctl, :tlu_int_asi_store]
  port :tlu_int_asi_thrid => [:intctl, :tlu_int_asi_thrid]
  port :lsu_asi_state => [:intctl, :tlu_int_asi_state]
  port :tlu_int_tid_m => [:intctl, :tlu_int_tid_m]
  port :tlu_int_pstate_ie => [:intctl, :tlu_int_pstate_ie]
  port :int_pending_i2_l => [:intctl, :int_pending_i2_l]
  port :tlu_asi_queue_rd_vld_g => [:intctl, :tlu_asi_queue_rd_vld_g]
  port :tlu_va_ill_g => [:intctl, :tlu_va_ill_g]

  instance :misctl, TluMisctl
  port [:misctl, :tlu_exu_cwp_m] => :misctl_tlu_exu_cwp_m
  port [:misctl, :tlu_exu_ccr_m] => :misctl_tlu_exu_ccr_m
  port [:misctl, :tlu_lsu_asi_m] => :misctl_tlu_lsu_asi_m
  port [:misctl, :tlu_cwp_no_change_m] => :tlu_cwp_no_change_m
  port [:misctl, :tlu_sscan_misctl_data] => :misctl_tlu_sscan_misctl_data
  port [:misctl, :tlu_ifu_trappc_w2] => :misctl_tlu_ifu_trappc_w2
  port [:misctl, :tlu_ifu_trapnpc_w2] => :misctl_tlu_ifu_trapnpc_w2
  port [:misctl, :tlu_pc_new_w] => :misctl_tlu_pc_new_w
  port [:misctl, :tlu_npc_new_w] => :misctl_tlu_npc_new_w
  port [:misctl, :so] => :short_so0
  port [:misctl, :tlu_exu_pic_onebelow_m] => :tlu_exu_pic_onebelow_m
  port [:misctl, :tlu_exu_pic_twobelow_m] => :tlu_exu_pic_twobelow_m
  port :ctu_sscan_tid => [:misctl, :ctu_sscan_tid]
  port :ifu_tlu_pc_m => [:misctl, :ifu_tlu_pc_m]
  port :exu_tlu_cwp0 => [:misctl, :exu_tlu_cwp0]
  port :exu_tlu_cwp1 => [:misctl, :exu_tlu_cwp1]
  port :exu_tlu_cwp2 => [:misctl, :exu_tlu_cwp2]
  port :exu_tlu_cwp3 => [:misctl, :exu_tlu_cwp3]
  port :tlu_final_ttype_w2 => [:misctl, :tlu_final_ttype_w2]
  port :tsa_wr_tid => [:misctl, :tsa_wr_tid]
  port :tlu_true_pc_sel_w => [:misctl, :tlu_true_pc_sel_w]
  port :misctl_tsa1_wr_vld => [:misctl, :tsa1_wr_vld]
  port :tsa_ttype_en => [:misctl, :tsa_ttype_en]
  port :tsa_rd_vld_e => [:misctl, :tsa_rd_vld_e]
  port :misctl_tsa0_rdata_cwp => [:misctl, :tsa0_rdata_cwp]
  port :misctl_tsa0_rdata_pstate => [:misctl, :tsa0_rdata_pstate]
  port :misctl_tsa0_rdata_asi => [:misctl, :tsa0_rdata_asi]
  port :misctl_tsa0_rdata_ccr => [:misctl, :tsa0_rdata_ccr]
  port :misctl_tsa0_rdata_gl => [:misctl, :tsa0_rdata_gl]
  port :misctl_tsa0_rdata_pc => [:misctl, :tsa0_rdata_pc]
  port :misctl_tsa1_rdata_ttype => [:misctl, :tsa1_rdata_ttype]
  port :misctl_tsa1_rdata_npc => [:misctl, :tsa1_rdata_npc]
  port :misctl_tsa1_rdata_htstate => [:misctl, :tsa1_rdata_htstate]
  port :tlu_thrd_rsel_e => [:misctl, :tlu_thrd_rsel_e]
  port :tlu_final_offset_w1 => [:misctl, :tlu_final_offset_w1]
  port :tlu_partial_trap_pc_w1 => [:misctl, :tlu_partial_trap_pc_w1]
  port :tlu_restore_pc_w1 => [:misctl, :tlu_restore_pc_w1]
  port :tlu_restore_npc_w1 => [:misctl, :tlu_restore_npc_w1]
  port :ifu_npc_w => [:misctl, :ifu_npc_w]
  port :tlu_restore_pc_sel_w1 => [:misctl, :tlu_restore_pc_sel_w1]
  port :tlu_pic_cnt_en_m => [:misctl, :tlu_pic_cnt_en_m]
  port :tlu_pic_onebelow_e => [:misctl, :tlu_pic_onebelow_e]
  port :tlu_pic_twobelow_e => [:misctl, :tlu_pic_twobelow_e]
  port :tlu_rst => [:misctl, :tlu_rst]
  port :short_scan0_6 => [:misctl, :si]
  port :se => [:misctl, :se]
  port :rclk => [:misctl, :rclk]

  instance :tcl, TluTcl
  port [:tcl, :tlu_ifu_trappc_vld_w1] => :tlu_ifu_trappc_vld_w1
  port [:tcl, :tlu_ifu_trapnpc_vld_w1] => :tlu_ifu_trapnpc_vld_w1
  port [:tcl, :tlu_ifu_trap_tid_w1] => :tcl_tlu_ifu_trap_tid_w1
  port [:tcl, :tlu_trap_hpstate_enb] => :tlu_trap_hpstate_enb
  port [:tcl, :tsa_wr_tpl] => :tcl_tsa_wr_tpl
  port [:tcl, :tsa_rd_tid] => :tcl_tsa_rd_tid
  port [:tcl, :tsa_rd_tpl] => :tcl_tsa_rd_tpl
  port [:tcl, :tsa_rd_en] => :tsa_rd_en
  port [:tcl, :tsa_wr_tid] => :tcl_tsa_wr_tid
  port [:tcl, :tsa_wr_vld] => :tcl_tsa_wr_vld
  port [:tcl, :tsa_rd_vld_e] => :tsa_rd_vld_e
  port [:tcl, :tlu_lsu_tl_zero] => :tcl_tlu_lsu_tl_zero
  port [:tcl, :tlu_restore_pc_sel_w1] => :tlu_restore_pc_sel_w1
  port [:tcl, :tlu_early_flush_pipe_w] => :tlu_early_flush_pipe_w
  port [:tcl, :tlu_early_flush_pipe2_w] => :tlu_early_flush_pipe2_w
  port [:tcl, :tlu_exu_early_flush_pipe_w] => :tlu_exu_early_flush_pipe_w
  port [:tcl, :tlu_agp_tid_w2] => :tcl_tlu_agp_tid_w2
  port [:tcl, :tsa_tstate_en] => :tsa_tstate_en
  port [:tcl, :tsa_ttype_en] => :tsa_ttype_en
  port [:tcl, :tlu_tl_gt_0_w2] => :tlu_tl_gt_0_w2
  port [:tcl, :tlu_exu_agp_tid] => :tcl_tlu_exu_agp_tid
  port [:tcl, :tlu_true_pc_sel_w] => :tcl_tlu_true_pc_sel_w
  port [:tcl, :tlu_tick_en_l] => :tlu_tick_en_l
  port [:tcl, :tlu_tickcmp_en_l] => :tcl_tlu_tickcmp_en_l
  port [:tcl, :tlu_stickcmp_en_l] => :tcl_tlu_stickcmp_en_l
  port [:tcl, :tlu_local_flush_w] => :tlu_local_flush_w
  port [:tcl, :tlu_tba_en_l] => :tcl_tlu_tba_en_l
  port [:tcl, :tlu_thrd_wsel_w2] => :tcl_tlu_thrd_wsel_w2
  port [:tcl, :tlu_thread_wsel_g] => :tcl_tlu_thread_wsel_g
  port [:tcl, :tlu_final_ttype_w2] => :tcl_tlu_final_ttype_w2
  port [:tcl, :tlu_thread_inst_vld_g] => :tcl_tlu_thread_inst_vld_g
  port [:tcl, :tlu_update_pc_l_w] => :tcl_tlu_update_pc_l_w
  port [:tcl, :tlu_htickcmp_en_l] => :tcl_tlu_htickcmp_en_l
  port [:tcl, :tsa_pc_en] => :tsa_pc_en
  port [:tcl, :tsa_npc_en] => :tsa_npc_en
  port :tlu_hyperv_rdpr_sel => [:tcl, :tlu_hyperv_rdpr_sel]
  port [:tcl, :tlu_wsr_inst_nq_g] => :tlu_wsr_inst_nq_g
  port [:tcl, :tlu_exu_priv_trap_m] => :tlu_exu_priv_trap_m
  port [:tcl, :tlu_ibrkpt_trap_w2] => :tlu_ibrkpt_trap_w2
  port [:tcl, :tlu_full_flush_pipe_w2] => :tlu_full_flush_pipe_w2
  port [:tcl, :tlu_pstate_din_sel0] => :tcl_tlu_pstate_din_sel0
  port [:tcl, :tlu_pstate_din_sel1] => :tcl_tlu_pstate_din_sel1
  port [:tcl, :tlu_pstate_din_sel2] => :tcl_tlu_pstate_din_sel2
  port [:tcl, :tlu_pstate_din_sel3] => :tcl_tlu_pstate_din_sel3
  port [:tcl, :tlu_update_pstate_l_w2] => :tcl_tlu_update_pstate_l_w2
  port [:tcl, :tlu_trp_lvl] => :tcl_tlu_trp_lvl
  port [:tcl, :tlu_pil] => :tcl_tlu_pil
  port [:tcl, :tlu_wr_tsa_inst_w2] => :tlu_wr_tsa_inst_w2
  port [:tcl, :tlu_trap_cwp_en] => :tcl_tlu_trap_cwp_en
  port [:tcl, :tlu_exu_cwp_retry_m] => :tlu_exu_cwp_retry_m
  port [:tcl, :tlu_exu_cwpccr_update_m] => :tlu_exu_cwpccr_update_m
  port [:tcl, :tlu_lsu_priv_trap_m] => :tlu_lsu_priv_trap_m
  port [:tcl, :tlu_lsu_asi_update_m] => :tlu_lsu_asi_update_m
  port [:tcl, :tlu_lsu_tid_m] => :tcl_tlu_lsu_tid_m
  port [:tcl, :tlu_pc_mxsel_w2] => :tlu_pc_mxsel_w2
  port [:tcl, :tlu_select_tba_w2] => :tlu_select_tba_w2
  port [:tcl, :tdp_select_tba_w2] => :tdp_select_tba_w2
  port [:tcl, :tlu_set_sftint_l_g] => :tlu_set_sftint_l_g
  port [:tcl, :tlu_clr_sftint_l_g] => :tlu_clr_sftint_l_g
  port [:tcl, :tlu_wr_sftint_l_g] => :tlu_wr_sftint_l_g
  port [:tcl, :tlu_sftint_mx_sel] => :tcl_tlu_sftint_mx_sel
  port [:tcl, :tlu_itag_acc_sel_g] => :tlu_itag_acc_sel_g
  port [:tcl, :tlu_sftint_en_l_g] => :tcl_tlu_sftint_en_l_g
  port [:tcl, :tlu_sftint_penc_sel] => :tcl_tlu_sftint_penc_sel
  port [:tcl, :tlu_sftint_vld] => :tcl_tlu_sftint_vld
  port [:tcl, :tlu_int_tid_m] => :tcl_tlu_int_tid_m
  port [:tcl, :tlu_tickcmp_sel] => :tcl_tlu_tickcmp_sel
  port [:tcl, :tlu_incr_tick] => :tcl_tlu_incr_tick
  port [:tcl, :immu_sfsr_trp_wr] => :tcl_immu_sfsr_trp_wr
  port [:tcl, :tlu_select_redmode] => :tlu_select_redmode
  port [:tcl, :tlu_isfsr_din_g] => :tcl_tlu_isfsr_din_g
  port [:tcl, :tlu_tick_npt] => :tlu_tick_npt
  port [:tcl, :tlu_thrd_rsel_e] => :tcl_tlu_thrd_rsel_e
  port [:tcl, :tlu_inst_vld_nq_m] => :tlu_inst_vld_nq_m
  port [:tcl, :tlu_pic_cnt_en_m] => :tlu_pic_cnt_en_m
  port [:tcl, :tlu_rdpr_mx1_sel] => :tcl_tlu_rdpr_mx1_sel
  port [:tcl, :tlu_rdpr_mx2_sel] => :tcl_tlu_rdpr_mx2_sel
  port [:tcl, :tlu_rdpr_mx3_sel] => :tcl_tlu_rdpr_mx3_sel
  port [:tcl, :tlu_rdpr_mx4_sel] => :tcl_tlu_rdpr_mx4_sel
  port [:tcl, :tlu_rdpr_mx5_sel] => :tcl_tlu_rdpr_mx5_sel
  port [:tcl, :tlu_rdpr_mx6_sel] => :tcl_tlu_rdpr_mx6_sel
  port [:tcl, :tlu_rdpr_mx7_sel] => :tcl_tlu_rdpr_mx7_sel
  port [:tcl, :tlu_lsu_pstate_am] => :tcl_tlu_lsu_pstate_am
  port [:tcl, :tlu_lsu_redmode_rst_d1] => :tcl_tlu_lsu_redmode_rst_d1
  port [:tcl, :lsu_tlu_rsr_data_mod_e] => :tcl_lsu_tlu_rsr_data_mod_e
  port [:tcl, :tlu_addr_msk_g] => :tlu_addr_msk_g
  port [:tcl, :tlu_dnrtry0_inst_g] => :tlu_dnrtry0_inst_g
  port [:tcl, :tlu_dnrtry1_inst_g] => :tlu_dnrtry1_inst_g
  port [:tcl, :tlu_dnrtry2_inst_g] => :tlu_dnrtry2_inst_g
  port [:tcl, :tlu_dnrtry3_inst_g] => :tlu_dnrtry3_inst_g
  port [:tcl, :tlu_thrd_traps_w2] => :tcl_tlu_thrd_traps_w2
  port [:tcl, :tlu_tick_ctl_din] => :tlu_tick_ctl_din
  port [:tcl, :tsa_htstate_en] => :tsa_htstate_en
  port [:tcl, :tlu_por_rstint_g] => :tcl_tlu_por_rstint_g
  port [:tcl, :tlu_hintp_vld] => :tcl_tlu_hintp_vld
  port [:tcl, :tlu_rerr_vld] => :tcl_tlu_rerr_vld
  port [:tcl, :tlu_final_offset_w1] => :tcl_tlu_final_offset_w1
  port [:tcl, :so] => :short_so1
  port [:tcl, :tlu_sscan_tcl_data] => :tcl_tlu_sscan_tcl_data
  port [:tcl, :tlu_rst] => :tlu_rst
  port :ifu_tlu_sraddr_d => [:tcl, :ifu_tlu_sraddr_d]
  port :ifu_tlu_rsr_inst_d => [:tcl, :ifu_tlu_rsr_inst_d]
  port :lsu_tlu_early_flush_w => [:tcl, :lsu_tlu_early_flush_w]
  port :ifu_tlu_pc_oor_e => [:tcl, :ifu_tlu_pc_oor_e]
  port :tcl_tlu_wsr_data_b63_w => [:tcl, :tlu_wsr_data_b63_w]
  port :tcl_tlu_wsr_data_w => [:tcl, :tlu_wsr_data_w]
  port :lsu_tlu_ttype_m2 => [:tcl, :lsu_tlu_ttype_m2]
  port :ifu_tlu_flush_fd2_w => [:tcl, :ifu_tlu_flush_fd_w]
  port :lsu_tlu_ttype_vld_m2 => [:tcl, :lsu_tlu_ttype_vld_m2]
  port :ifu_tlu_done_inst_d => [:tcl, :ifu_tlu_done_inst_d]
  port :ifu_tlu_retry_inst_d => [:tcl, :ifu_tlu_retry_inst_d]
  port :ifu_tlu_ttype_m => [:tcl, :ifu_tlu_ttype_m]
  port :ifu_tlu_ttype_vld_m => [:tcl, :ifu_tlu_ttype_vld_m]
  port :exu_tlu_ttype_m => [:tcl, :exu_tlu_ttype_m]
  port :exu_tlu_ttype_vld_m => [:tcl, :exu_tlu_ttype_vld_m]
  port :exu_tlu_spill => [:tcl, :exu_tlu_spill]
  port :exu_tlu_spill_other => [:tcl, :exu_tlu_spill_other]
  port :exu_tlu_spill_wtype => [:tcl, :exu_tlu_spill_wtype]
  port :exu_tlu_va_oor_m => [:tcl, :exu_tlu_va_oor_m]
  port :exu_tlu_spill_tid => [:tcl, :exu_tlu_spill_tid]
  port :ifu_tlu_sir_inst_m => [:tcl, :ifu_tlu_sir_inst_m]
  port :ifu_tlu_inst_vld_m => [:tcl, :ifu_tlu_inst_vld_m]
  port :ifu_tlu_thrid_d => [:tcl, :ifu_tlu_thrid_d]
  port :tlu_tckctr_in => [:tcl, :tlu_tckctr_in]
  port :ifu_tlu_immu_miss_m => [:tcl, :ifu_tlu_immu_miss_m]
  port :exu_tlu_va_oor_jl_ret_m => [:tcl, :exu_tlu_va_oor_jl_ret_m]
  port :ifu_tlu_trap_m => [:tcl, :ifu_tlu_trap_m]
  port :lsu_tlu_wsr_inst_e => [:tcl, :lsu_tlu_wsr_inst_e]
  port :exu_tlu_cwp_cmplt => [:tcl, :exu_tlu_cwp_cmplt]
  port :exu_tlu_cwp_retry => [:tcl, :exu_tlu_cwp_retry]
  port :exu_tlu_cwp_cmplt_tid => [:tcl, :exu_tlu_cwp_cmplt_tid]
  port :exu_tlu_ue_trap_m => [:tcl, :exu_tlu_ue_trap_m]
  port :ifu_tlu_rstint_m => [:tcl, :ifu_tlu_rstint_m]
  port :ifu_tlu_hwint_m => [:tcl, :ifu_tlu_hwint_m]
  port :ifu_tlu_swint_m => [:tcl, :ifu_tlu_swint_m]
  port :pich_wrap_flg => [:tcl, :pich_wrap_flg]
  port :tlu_pic_wrap_e => [:tcl, :tlu_pic_wrap_e]
  port :pich_onebelow_flg => [:tcl, :pich_onebelow_flg]
  port :pich_twobelow_flg => [:tcl, :pich_twobelow_flg]
  port :pib_picl_wrap => [:tcl, :pib_picl_wrap]
  port [:tcl, :pib_pich_wrap] => :tcl_pib_pich_wrap
  port [:tcl, :tlu_tcc_inst_w] => :tlu_tcc_inst_w
  port :int_tlu_rstid_m => [:tcl, :int_tlu_rstid_m]
  port :local_pstate_ie => [:tcl, :tlu_int_pstate_ie]
  port :tlu_int_redmode => [:tcl, :tlu_int_redmode]
  port [:tcl, :ifu_npc_w] => :tcl_ifu_npc_w
  port :tlu_pcr_ut => [:tcl, :tlu_pcr_ut]
  port :tlu_sftint_id => [:tcl, :tlu_sftint_id]
  port :lsu_tlu_async_ttype_vld_g => [:tcl, :lsu_tlu_async_ttype_vld_g]
  port :lsu_tlu_defr_trp_taken_g => [:tcl, :lsu_tlu_defr_trp_taken_g]
  port :tlu_pcr_st => [:tcl, :tlu_pcr_st]
  port :lsu_tlu_misalign_addr_ldst_atm_m => [:tcl, :lsu_tlu_misalign_addr_ldst_atm_m]
  port :exu_tlu_misalign_addr_jmpl_rtn_m => [:tcl, :exu_tlu_misalign_addr_jmpl_rtn_m]
  port :lsu_tlu_async_tid_g => [:tcl, :lsu_tlu_async_tid_g]
  port :lsu_tlu_priv_action_g => [:tcl, :lsu_tlu_priv_action_g]
  port :lsu_tlu_async_ttype_g => [:tcl, :lsu_tlu_async_ttype_g]
  port :lsu_tlu_wtchpt_trp_g => [:tcl, :lsu_tlu_wtchpt_trp_g]
  port :ifu_tlu_priv_violtn_m => [:tcl, :ifu_tlu_priv_violtn_m]
  port :ifu_lsu_memref_d => [:tcl, :ifu_lsu_memref_d]
  port :local_pstate_priv => [:tcl, :tlu_pstate_priv]
  port :tlu_isfsr_flt_vld => [:tcl, :tlu_isfsr_flt_vld]
  port :tlu_pstate_am => [:tcl, :tlu_pstate_am]
  port :ffu_tlu_trap_ieee754 => [:tcl, :ffu_tlu_trap_ieee754]
  port :ffu_tlu_trap_other => [:tcl, :ffu_tlu_trap_other]
  port :ffu_tlu_trap_ue => [:tcl, :ffu_tlu_trap_ue]
  port :ffu_ifu_tid_w2 => [:tcl, :ffu_ifu_tid_w2]
  port :ffu_tlu_ill_inst_m => [:tcl, :ffu_tlu_ill_inst_m]
  port :ifu_tlu_npc_m => [:tcl, :ifu_tlu_npc_m]
  port :lsu_tlu_rsr_data_e => [:tcl, :lsu_tlu_rsr_data_e]
  port :lsu_tlu_squash_va_oor_m => [:tcl, :lsu_tlu_squash_va_oor_m]
  port :spu_tlu_rsrv_illgl_m => [:tcl, :spu_tlu_rsrv_illgl_m]
  port :tcl_hpstate_priv => [:tcl, :tlu_hpstate_priv]
  port :tlu_htstate_rw_d => [:tcl, :tlu_htstate_rw_d]
  port :tlu_htstate_rw_g => [:tcl, :tlu_htstate_rw_g]
  port :tlu_cwp_no_change_m => [:tcl, :tlu_cwp_no_change_m]
  port :tlu_hscpd_dacc_excpt_m => [:tcl, :tlu_hscpd_dacc_excpt_m]
  port :tlu_htickcmp_rw_e => [:tcl, :tlu_htickcmp_rw_e]
  port :tlu_gl_rw_m => [:tcl, :tlu_gl_rw_m]
  port :tcl_hpstate_enb => [:tcl, :tlu_hpstate_enb]
  port :tlu_cpu_mondo_cmp => [:tcl, :tlu_cpu_mondo_cmp]
  port :tlu_dev_mondo_cmp => [:tcl, :tlu_dev_mondo_cmp]
  port :tlu_resum_err_cmp => [:tcl, :tlu_resum_err_cmp]
  port :tlu_hintp => [:tcl, :tlu_hintp]
  port :tlu_hpstate_tlz => [:tcl, :tlu_hpstate_tlz]
  port :tlu_qtail_dacc_excpt_m => [:tcl, :tlu_qtail_dacc_excpt_m]
  port :pib_priv_act_trap_m => [:tcl, :pib_priv_act_trap_m]
  port :rclk => [:tcl, :rclk]
  port :arst_l => [:tcl, :arst_l]
  port :grst_l => [:tcl, :grst_l]
  port :short_si1 => [:tcl, :si]
  port :se => [:tcl, :se]
  port :mux_drive_disable => [:tcl, :rst_tri_en]
  port :ctu_sscan_tid => [:tcl, :ctu_sscan_tid]

  instance :tdp, TluTdp
  port :fast_boot => [:tdp, :fast_boot]
  port :tlu_pib_rsr_data_e => [:tdp, :tlu_pib_rsr_data_e]
  port [:tdp, :tlu_restore_pc_w1] => :tdp_tlu_restore_pc_w1
  port [:tdp, :tlu_restore_npc_w1] => :tdp_tlu_restore_npc_w1
  port [:tdp, :tlu_partial_trap_pc_w1] => :tdp_tlu_partial_trap_pc_w1
  port [:tdp, :tsa_wdata] => :tdp_tsa_wdata
  port [:tdp, :tlu_int_pstate_ie] => :tdp_tlu_int_pstate_ie
  port [:tdp, :local_pstate_ie] => :tdp_local_pstate_ie
  port [:tdp, :tlu_ifu_pstate_pef] => :tdp_tlu_ifu_pstate_pef
  port [:tdp, :tlu_lsu_pstate_cle] => :tdp_tlu_lsu_pstate_cle
  port [:tdp, :tlu_lsu_pstate_priv] => :tdp_tlu_lsu_pstate_priv
  port [:tdp, :tlu_int_redmode] => :tdp_tlu_int_redmode
  port [:tdp, :tlu_lsu_redmode] => :tdp_tlu_lsu_redmode
  port [:tdp, :tlu_sscan_test_data] => :tdp_tlu_sscan_test_data
  port [:tdp, :tlu_pstate_am] => :tdp_tlu_pstate_am
  port [:tdp, :tlu_sftint_id] => :tdp_tlu_sftint_id
  port [:tdp, :tlu_dnrtry_global_g] => :tdp_tlu_dnrtry_global_g
  port [:tdp, :tlu_tick_incr_din] => :tdp_tlu_tick_incr_din
  port [:tdp, :tlu_exu_rsr_data_m] => :tdp_tlu_exu_rsr_data_m
  port [:tdp, :tlu_hpstate_priv] => :tdp_tlu_hpstate_priv
  port [:tdp, :local_hpstate_priv] => :tdp_local_hpstate_priv
  port [:tdp, :local_hpstate_enb] => :tdp_local_hpstate_enb
  port [:tdp, :local_pstate_priv] => :tdp_local_pstate_priv
  port [:tdp, :tlu_hpstate_enb] => :tdp_tlu_hpstate_enb
  port [:tdp, :tlu_hintp] => :tlu_hintp
  port :tlu_por_rstint_g => [:tdp, :tlu_por_rstint_g]
  port [:tdp, :tcl_hpstate_priv] => :tdp_tcl_hpstate_priv
  port [:tdp, :tcl_hpstate_enb] => :tdp_tcl_hpstate_enb
  port :tlu_trap_hpstate_enb => [:tdp, :tlu_trap_hpstate_enb]
  port [:tdp, :tlu_hpstate_tlz] => :tdp_tlu_hpstate_tlz
  port [:tdp, :tlu_asi_state_e] => :tdp_tlu_asi_state_e
  port [:tdp, :tlu_hpstate_ibe] => :tdp_tlu_hpstate_ibe
  port [:tdp, :so] => :scan1_2
  port :tdp_tsa_rdata => [:tdp, :tsa_rdata]
  port :tlu_wsr_data_w => [:tdp, :tlu_wsr_data_w]
  port :lsu_tlu_rsr_data_mod_e => [:tdp, :lsu_tlu_rsr_data_e]
  port :tlu_ibrkpt_trap_w2 => [:tdp, :tlu_ibrkpt_trap_w2]
  port :rclk => [:tdp, :rclk]
  port :tlu_rst => [:tdp, :tlu_rst]
  port :tlu_thrd_wsel_w2 => [:tdp, :tlu_thrd_wsel_w2]
  port :tdp_ifu_lsu_imm_asi_d => [:tdp, :ifu_lsu_imm_asi_d]
  port :tlu_final_ttype_w2 => [:tdp, :tlu_final_ttype_w2]
  port :tlu_pstate_din_sel0 => [:tdp, :tlu_pstate_din_sel0]
  port :tlu_pstate_din_sel1 => [:tdp, :tlu_pstate_din_sel1]
  port :tlu_pstate_din_sel2 => [:tdp, :tlu_pstate_din_sel2]
  port :tlu_pstate_din_sel3 => [:tdp, :tlu_pstate_din_sel3]
  port :ifu_lsu_imm_asi_vld_d => [:tdp, :ifu_lsu_imm_asi_vld_d]
  port :lsu_asi_reg0 => [:tdp, :lsu_asi_reg0]
  port :lsu_asi_reg1 => [:tdp, :lsu_asi_reg1]
  port :lsu_asi_reg2 => [:tdp, :lsu_asi_reg2]
  port :lsu_asi_reg3 => [:tdp, :lsu_asi_reg3]
  port :exu_tlu_ccr0_w => [:tdp, :exu_tlu_ccr0_w]
  port :exu_tlu_ccr1_w => [:tdp, :exu_tlu_ccr1_w]
  port :exu_tlu_ccr2_w => [:tdp, :exu_tlu_ccr2_w]
  port :exu_tlu_ccr3_w => [:tdp, :exu_tlu_ccr3_w]
  port :exu_tlu_cwp0 => [:tdp, :exu_tlu_cwp0]
  port :exu_tlu_cwp1 => [:tdp, :exu_tlu_cwp1]
  port :exu_tlu_cwp2 => [:tdp, :exu_tlu_cwp2]
  port :exu_tlu_cwp3 => [:tdp, :exu_tlu_cwp3]
  port :tlu_trap_cwp_en => [:tdp, :tlu_trap_cwp_en]
  port :tlu_pc_new_w => [:tdp, :tlu_pc_new_w]
  port :tlu_npc_new_w => [:tdp, :tlu_npc_new_w]
  port :tlu_sftint_en_l_g => [:tdp, :tlu_sftint_en_l_g]
  port :tlu_sftint_mx_sel => [:tdp, :tlu_sftint_mx_sel]
  port :tlu_set_sftint_l_g => [:tdp, :tlu_set_sftint_l_g]
  port :tlu_wr_tsa_inst_w2 => [:tdp, :tlu_wr_tsa_inst_w2]
  port :tlu_clr_sftint_l_g => [:tdp, :tlu_clr_sftint_l_g]
  port :tlu_wr_sftint_l_g => [:tdp, :tlu_wr_sftint_l_g]
  port :tlu_sftint_penc_sel => [:tdp, :tlu_sftint_penc_sel]
  port :tlu_tba_en_l => [:tdp, :tlu_tba_en_l]
  port :tlu_tick_en_l => [:tdp, :tlu_tick_en_l]
  port :tlu_tickcmp_sel => [:tdp, :tlu_tickcmp_sel]
  port :tlu_tickcmp_en_l => [:tdp, :tlu_tickcmp_en_l]
  port :tlu_update_pc_l_w => [:tdp, :tlu_update_pc_l_w]
  port :tlu_tl_gt_0_w2 => [:tdp, :tlu_tl_gt_0_w2]
  port :pib_pich_wrap => [:tdp, :pib_pich_wrap]
  port :tdp_select_tba_w2 => [:tdp, :tlu_select_tba_w2]
  port :tlu_select_redmode => [:tdp, :tlu_select_redmode]
  port :tlu_update_pstate_l_w2 => [:tdp, :tlu_update_pstate_l_w2]
  port :tlu_pil => [:tdp, :tlu_pil]
  port :tlu_trp_lvl => [:tdp, :tlu_trp_lvl]
  port :tlu_tick_npt => [:tdp, :tlu_tick_npt]
  port :tlu_thrd_rsel_e => [:tdp, :tlu_thrd_rsel_e]
  port :tdp_tlu_tick_incr_dout => [:tdp, :tlu_tick_incr_dout]
  port :tlu_rdpr_mx1_sel => [:tdp, :tlu_rdpr_mx1_sel]
  port :tlu_rdpr_mx2_sel => [:tdp, :tlu_rdpr_mx2_sel]
  port :tlu_rdpr_mx3_sel => [:tdp, :tlu_rdpr_mx3_sel]
  port :tlu_rdpr_mx4_sel => [:tdp, :tlu_rdpr_mx4_sel]
  port :tlu_hpstate_din_sel0 => [:tdp, :tlu_hpstate_din_sel0]
  port :tlu_hpstate_din_sel1 => [:tdp, :tlu_hpstate_din_sel1]
  port :tlu_pc_mxsel_w2 => [:tdp, :tlu_pc_mxsel_w2]
  port :tlu_hpstate_din_sel2 => [:tdp, :tlu_hpstate_din_sel2]
  port :tlu_hpstate_din_sel3 => [:tdp, :tlu_hpstate_din_sel3]
  port :tlu_update_hpstate_l_w2 => [:tdp, :tlu_update_hpstate_l_w2]
  port :tlu_htba_en_l => [:tdp, :tlu_htba_en_l]
  port :tlu_rdpr_mx5_sel => [:tdp, :tlu_rdpr_mx5_sel]
  port :tlu_rdpr_mx6_sel => [:tdp, :tlu_rdpr_mx6_sel]
  port :pib_picl_wrap => [:tdp, :pib_picl_wrap]
  port :tlu_rdpr_mx7_sel => [:tdp, :tlu_rdpr_mx7_sel]
  port :tlu_htickcmp_intdis => [:tdp, :tlu_htickcmp_intdis]
  port :tlu_stickcmp_en_l => [:tdp, :tlu_stickcmp_en_l]
  port :tlu_htickcmp_en_l => [:tdp, :tlu_htickcmp_en_l]
  port :tlu_gl_lvl0 => [:tdp, :tlu_gl_lvl0]
  port :tlu_gl_lvl1 => [:tdp, :tlu_gl_lvl1]
  port :tlu_gl_lvl2 => [:tdp, :tlu_gl_lvl2]
  port :tlu_gl_lvl3 => [:tdp, :tlu_gl_lvl3]
  port :tlu_wr_hintp_g => [:tdp, :tlu_wr_hintp_g]
  port :tlu_set_hintp_sel_g => [:tdp, :tlu_set_hintp_sel_g]
  port :ctu_sscan_tid => [:tdp, :ctu_sscan_tid]
  port :scan1_1 => [:tdp, :si]
  port :se => [:tdp, :se]

  instance :tsa0, BwRRf32x80
  port [:tsa0, :dout] => :tsa0_dout_2
  port [:tsa0, :so] => :short_scan0_1
  port :tsa_rd_en => [:tsa0, :rd_en]
  port :tsa0_rd_adr => [:tsa0, :rd_adr]
  port :tsa0_wr_en => [:tsa0, :wr_en]
  port :tsa0_nib_wr_en => [:tsa0, :nib_wr_en]
  port :tsa0_wr_adr => [:tsa0, :wr_adr]
  port :tsa0_din => [:tsa0, :din]
  port :short_si0 => [:tsa0, :si]
  port :se => [:tsa0, :se]
  port :sehold => [:tsa0, :sehold]
  port :rclk => [:tsa0, :rclk]
  port :mem_write_disable => [:tsa0, :rst_tri_en]
  port :arst_l => [:tsa0, :reset_l]

  instance :tsa1, BwRRf32x80
  port [:tsa1, :dout] => :tsa1_dout_2
  port [:tsa1, :so] => :short_scan0_2
  port :tsa_rd_en => [:tsa1, :rd_en]
  port :tsa1_rd_adr => [:tsa1, :rd_adr]
  port :tsa1_wr_en => [:tsa1, :wr_en]
  port :tsa1_nib_wr_en => [:tsa1, :nib_wr_en]
  port :tsa1_wr_adr => [:tsa1, :wr_adr]
  port :tsa1_din => [:tsa1, :din]
  port :short_scan0_1 => [:tsa1, :si]
  port :se => [:tsa1, :se]
  port :sehold => [:tsa1, :sehold]
  port :rclk => [:tsa1, :rclk]
  port :mem_write_disable => [:tsa1, :rst_tri_en]
  port :arst_l => [:tsa1, :reset_l]

  instance :tick_incr64, TluIncr64
  port :tick_incr64_in => [:tick_incr64, :_in]
  port [:tick_incr64, :out] => :tick_incr64_out

  instance :mmu_ctl, TluMmuCtl
  port [:mmu_ctl, :dmmu_any_sfsr_wr] => :dmmu_any_sfsr_wr
  port [:mmu_ctl, :dmmu_sfsr_wr_en_l] => :mmu_ctl_dmmu_sfsr_wr_en_l
  port [:mmu_ctl, :dmmu_sfar_wr_en_l] => :mmu_ctl_dmmu_sfar_wr_en_l
  port [:mmu_ctl, :immu_any_sfsr_wr] => :immu_any_sfsr_wr
  port [:mmu_ctl, :immu_sfsr_wr_en_l] => :mmu_ctl_immu_sfsr_wr_en_l
  port [:mmu_ctl, :tlu_tte_tag_g] => :mmu_ctl_tlu_tte_tag_g
  port [:mmu_ctl, :tlu_dtlb_rw_index_vld_g] => :tlu_dtlb_rw_index_vld_g
  port [:mmu_ctl, :tlu_dtlb_rw_index_g] => :mmu_ctl_tlu_dtlb_rw_index_g
  port [:mmu_ctl, :tlu_dtlb_data_rd_g] => :tlu_dtlb_data_rd_g
  port [:mmu_ctl, :tlu_dtlb_tag_rd_g] => :tlu_dtlb_tag_rd_g
  port [:mmu_ctl, :tlu_itlb_rw_index_vld_g] => :tlu_itlb_rw_index_vld_g
  port [:mmu_ctl, :tlu_itlb_wr_vld_g] => :tlu_itlb_wr_vld_g
  port [:mmu_ctl, :itlb_wr_vld_g] => :itlb_wr_vld_g
  port [:mmu_ctl, :tlu_itlb_rw_index_g] => :mmu_ctl_tlu_itlb_rw_index_g
  port [:mmu_ctl, :tlu_itlb_data_rd_g] => :tlu_itlb_data_rd_g
  port [:mmu_ctl, :tlu_itlb_tag_rd_g] => :tlu_itlb_tag_rd_g
  port [:mmu_ctl, :tlu_idtsb_8k_ptr] => :mmu_ctl_tlu_idtsb_8k_ptr
  port [:mmu_ctl, :tlu_dtlb_invalidate_all_g] => :tlu_dtlb_invalidate_all_g
  port [:mmu_ctl, :tlu_itlb_invalidate_all_g] => :tlu_itlb_invalidate_all_g
  port [:mmu_ctl, :tlu_slxa_thrd_sel] => :mmu_ctl_tlu_slxa_thrd_sel
  port [:mmu_ctl, :tlu_lsu_ldxa_tid_w2] => :mmu_ctl_tlu_lsu_ldxa_tid_w2
  port [:mmu_ctl, :tlu_itlb_dmp_vld_g] => :tlu_itlb_dmp_vld_g
  port [:mmu_ctl, :tlu_itlb_dmp_all_g] => :tlu_itlb_dmp_all_g
  port [:mmu_ctl, :tlu_itlb_dmp_actxt_g] => :tlu_itlb_dmp_actxt_g
  port [:mmu_ctl, :tlu_itlb_dmp_nctxt_g] => :tlu_itlb_dmp_nctxt_g
  port [:mmu_ctl, :tlu_dtlb_dmp_vld_g] => :tlu_dtlb_dmp_vld_g
  port [:mmu_ctl, :tlu_dtlb_dmp_all_g] => :tlu_dtlb_dmp_all_g
  port [:mmu_ctl, :tlu_dtlb_dmp_pctxt_g] => :tlu_dtlb_dmp_pctxt_g
  port [:mmu_ctl, :tlu_dtlb_dmp_sctxt_g] => :tlu_dtlb_dmp_sctxt_g
  port [:mmu_ctl, :tlu_dtlb_dmp_nctxt_g] => :tlu_dtlb_dmp_nctxt_g
  port [:mmu_ctl, :tlu_dtlb_dmp_actxt_g] => :tlu_dtlb_dmp_actxt_g
  port [:mmu_ctl, :tlu_idtlb_dmp_thrid_g] => :mmu_ctl_tlu_idtlb_dmp_thrid_g
  port [:mmu_ctl, :tlu_dmp_key_vld_g] => :mmu_ctl_tlu_dmp_key_vld_g
  port [:mmu_ctl, :tlu_int_asi_load] => :tlu_int_asi_load
  port [:mmu_ctl, :tlu_int_asi_thrid] => :mmu_ctl_tlu_int_asi_thrid
  port [:mmu_ctl, :tlu_int_asi_vld] => :tlu_int_asi_vld
  port [:mmu_ctl, :tlb_access_rst_l] => :tlb_access_rst_l
  port [:mmu_ctl, :tlu_lsu_stxa_ack] => :tlu_lsu_stxa_ack
  port [:mmu_ctl, :tlu_lsu_stxa_ack_tid] => :mmu_ctl_tlu_lsu_stxa_ack_tid
  port [:mmu_ctl, :mra_wr_ptr] => :mmu_ctl_mra_wr_ptr
  port [:mmu_ctl, :mra_rd_ptr] => :mmu_ctl_mra_rd_ptr
  port [:mmu_ctl, :mra_wr_vld] => :mra_wr_vld
  port [:mmu_ctl, :mra_rd_vld] => :mra_rd_vld
  port [:mmu_ctl, :tag_access_wdata_sel] => :mmu_ctl_tag_access_wdata_sel
  port [:mmu_ctl, :tlu_admp_key_sel] => :tlu_admp_key_sel
  port [:mmu_ctl, :mra_byte_wen] => :mmu_ctl_mra_byte_wen
  port [:mmu_ctl, :tlu_tte_wr_pid_g] => :mmu_ctl_tlu_tte_wr_pid_g
  port [:mmu_ctl, :tlu_lsu_ldxa_async_data_vld] => :tlu_lsu_ldxa_async_data_vld
  port [:mmu_ctl, :tlu_tte_real_g] => :tlu_tte_real_g
  port [:mmu_ctl, :tlu_ldxa_l1mx1_sel] => :mmu_ctl_tlu_ldxa_l1mx1_sel
  port [:mmu_ctl, :tlu_ldxa_l1mx2_sel] => :mmu_ctl_tlu_ldxa_l1mx2_sel
  port [:mmu_ctl, :tlu_ldxa_l2mx1_sel] => :mmu_ctl_tlu_ldxa_l2mx1_sel
  port [:mmu_ctl, :lsu_ifu_inj_ack] => :mmu_ctl_lsu_ifu_inj_ack
  port [:mmu_ctl, :tlu_tlb_tag_invrt_parity] => :tlu_tlb_tag_invrt_parity
  port [:mmu_ctl, :tlu_tlb_data_invrt_parity] => :tlu_tlb_data_invrt_parity
  port [:mmu_ctl, :tlu_sun4r_tte_g] => :tlu_sun4r_tte_g
  port [:mmu_ctl, :so] => :so0
  port [:mmu_ctl, :lsu_exu_ldxa_m] => :lsu_exu_ldxa_m
  port [:mmu_ctl, :tlu_lng_ltncy_en_l] => :tlu_lng_ltncy_en_l
  port [:mmu_ctl, :tlu_tag_access_ctxt_sel_m] => :mmu_ctl_tlu_tag_access_ctxt_sel_m
  port [:mmu_ctl, :tlu_tsb_rd_ps0_sel] => :tlu_tsb_rd_ps0_sel
  port [:mmu_ctl, :tlu_tlb_access_en_l_d1] => :tlu_tlb_access_en_l_d1
  port :ifu_lsu_ld_inst_e => [:mmu_ctl, :ifu_lsu_ld_inst_e]
  port :ifu_lsu_st_inst_e => [:mmu_ctl, :ifu_lsu_st_inst_e]
  port :mmu_ctl_spu_tlu_rsrv_illgl_m => [:mmu_ctl, :spu_tlu_rsrv_illgl_m]
  port :lsu_tlu_dmmu_miss_g => [:mmu_ctl, :lsu_tlu_dmmu_miss_g]
  port :tlu_dtsb_split_w2 => [:mmu_ctl, :tlu_dtsb_split_w2]
  port :tlu_dtsb_size_w2 => [:mmu_ctl, :tlu_dtsb_size_w2]
  port :tlu_dtag_access_w2 => [:mmu_ctl, :tlu_dtag_access_w2]
  port :tlu_itsb_split_w2 => [:mmu_ctl, :tlu_itsb_split_w2]
  port :tlu_itsb_size_w2 => [:mmu_ctl, :tlu_itsb_size_w2]
  port :tlu_ctxt_cfg_w2 => [:mmu_ctl, :tlu_ctxt_cfg_w2]
  port :mmu_ctl_lsu_tlu_st_rs3_data_g => [:mmu_ctl, :lsu_tlu_st_rs3_data_g]
  port :mmu_ctl_lsu_tlu_st_rs3_data_b48_g => [:mmu_ctl, :lsu_tlu_st_rs3_data_b48_g]
  port :mmu_ctl_lsu_tlu_st_rs3_data_b12t0_g => [:mmu_ctl, :lsu_tlu_st_rs3_data_b12t0_g]
  port :ifu_tlu_immu_miss_m => [:mmu_ctl, :ifu_tlu_immu_miss_m]
  port :ifu_lsu_thrid_s => [:mmu_ctl, :ifu_lsu_thrid_s]
  port :ifu_lsu_alt_space_e => [:mmu_ctl, :ifu_lsu_alt_space_e]
  port :lsu_tlu_dtlb_done => [:mmu_ctl, :lsu_tlu_dtlb_done]
  port :ifu_tlu_itlb_done => [:mmu_ctl, :ifu_tlu_itlb_done]
  port :lsu_tlu_tlb_asi_state_m => [:mmu_ctl, :lsu_tlu_tlb_asi_state_m]
  port :lsu_tlu_tlb_ldst_va_m => [:mmu_ctl, :lsu_tlu_tlb_ldst_va_m]
  port :lsu_tlu_tlb_ld_inst_m => [:mmu_ctl, :lsu_tlu_tlb_ld_inst_m]
  port :lsu_tlu_tlb_st_inst_m => [:mmu_ctl, :lsu_tlu_tlb_st_inst_m]
  port :lsu_tlu_tlb_access_tid_m => [:mmu_ctl, :lsu_tlu_tlb_access_tid_m]
  port :lsu_dmmu_sfsr_trp_wr => [:mmu_ctl, :dmmu_sfsr_trp_wr]
  port :immu_sfsr_trp_wr => [:mmu_ctl, :immu_sfsr_trp_wr]
  port :lsu_tlu_daccess_excptn_g => [:mmu_ctl, :lsu_tlu_daccess_excptn_g]
  port :lsu_tlu_daccess_prot_g => [:mmu_ctl, :lsu_tlu_daccess_prot_g]
  port :lsu_pid_state0 => [:mmu_ctl, :lsu_pid_state0]
  port :lsu_pid_state1 => [:mmu_ctl, :lsu_pid_state1]
  port :lsu_pid_state2 => [:mmu_ctl, :lsu_pid_state2]
  port :lsu_pid_state3 => [:mmu_ctl, :lsu_pid_state3]
  port :lsu_tlu_nucleus_ctxt_m => [:mmu_ctl, :lsu_tlu_nucleus_ctxt_m]
  port :lsu_tlu_tte_pg_sz_g => [:mmu_ctl, :lsu_tlu_tte_pg_sz_g]
  port :ifu_lsu_error_inj => [:mmu_ctl, :ifu_lsu_error_inj]
  port :ifu_tlu_alt_space_d => [:mmu_ctl, :ifu_tlu_alt_space_d]
  port :ifu_lsu_imm_asi_d => [:mmu_ctl, :ifu_lsu_imm_asi_d]
  port :ifu_lsu_memref_d => [:mmu_ctl, :ifu_lsu_memref_d]
  port :lsu_asi_reg0 => [:mmu_ctl, :lsu_asi_reg0]
  port :lsu_asi_reg1 => [:mmu_ctl, :lsu_asi_reg1]
  port :lsu_asi_reg2 => [:mmu_ctl, :lsu_asi_reg2]
  port :lsu_asi_reg3 => [:mmu_ctl, :lsu_asi_reg3]
  port :exu_mmu_early_va_e => [:mmu_ctl, :exu_mmu_early_va_e]
  port :rclk => [:mmu_ctl, :rclk]
  port :arst_l => [:mmu_ctl, :arst_l]
  port :grst_l => [:mmu_ctl, :grst_l]
  port :scan0_1 => [:mmu_ctl, :si]
  port :se => [:mmu_ctl, :se]
  port :ifu_tlu_flush_m => [:mmu_ctl, :ifu_tlu_flush_m]
  port :tlu_exu_early_flush_pipe_w => [:mmu_ctl, :tlu_mmu_early_flush_pipe_w]
  port :lsu_tlu_early_flush_w => [:mmu_ctl, :lsu_mmu_early_flush_w]
  port :tlu_tag_access_ctxt_g => [:mmu_ctl, :tlu_tag_access_ctxt_g]
  port :tlu_lsu_tl_zero => [:mmu_ctl, :tlu_lsu_tl_zero]
  port :exu_tlu_va_oor_jl_ret_m => [:mmu_ctl, :exu_tlu_va_oor_jl_ret_m]
  port :exu_tlu_va_oor_m => [:mmu_ctl, :exu_tlu_va_oor_m]
  port :tlu_lsu_pstate_am => [:mmu_ctl, :tlu_lsu_pstate_am]
  port :tlu_tsb_base_w2_d1 => [:mmu_ctl, :tlu_tsb_base_w2_d1]
  port :lsu_mmu_flush_pipe_w => [:mmu_ctl, :lsu_mmu_flush_pipe_w]
  port :ifu_tlu_inst_vld_m_bf1 => [:mmu_ctl, :ifu_tlu_inst_vld_m]
  port :ifu_mmu_trap_m => [:mmu_ctl, :ifu_mmu_trap_m]
  port :ffu_tlu_ill_inst_m => [:mmu_ctl, :ffu_tlu_ill_inst_m]
  port :exu_lsu_priority_trap_m => [:mmu_ctl, :exu_lsu_priority_trap_m]
  port :sehold => [:mmu_ctl, :sehold]
  port :mux_drive_disable => [:mmu_ctl, :rst_tri_en]
  port :tlu_itag_acc_sel_g => [:mmu_ctl, :tlu_itag_acc_sel_g]
  port :lsu_mmu_defr_trp_taken_g => [:mmu_ctl, :lsu_mmu_defr_trp_taken_g]
  port :ifu_tlu_priv_violtn_m => [:mmu_ctl, :ifu_tlu_priv_violtn_m]

  instance :mmu_dp, TluMmuDp
  port [:mmu_dp, :tlu_dtsb_split_w2] => :tlu_dtsb_split_w2
  port [:mmu_dp, :tlu_dtsb_size_w2] => :mmu_dp_tlu_dtsb_size_w2
  port [:mmu_dp, :tlu_dtag_access_w2] => :mmu_dp_tlu_dtag_access_w2
  port [:mmu_dp, :tlu_itsb_split_w2] => :tlu_itsb_split_w2
  port [:mmu_dp, :tlu_itsb_size_w2] => :mmu_dp_tlu_itsb_size_w2
  port [:mmu_dp, :tlu_itlb_tte_tag_w2] => :mmu_dp_tlu_itlb_tte_tag_w2
  port [:mmu_dp, :tlu_itlb_tte_data_w2] => :mmu_dp_tlu_itlb_tte_data_w2
  port [:mmu_dp, :tlu_dtlb_tte_tag_w2] => :mmu_dp_tlu_dtlb_tte_tag_w2
  port [:mmu_dp, :tlu_dtlb_tte_data_w2] => :mmu_dp_tlu_dtlb_tte_data_w2
  port [:mmu_dp, :tlu_idtlb_dmp_key_g] => :mmu_dp_tlu_idtlb_dmp_key_g
  port [:mmu_dp, :tlu_dsfsr_flt_vld] => :mmu_dp_tlu_dsfsr_flt_vld
  port [:mmu_dp, :tlu_isfsr_flt_vld] => :mmu_dp_tlu_isfsr_flt_vld
  port [:mmu_dp, :mra_wdata] => :mmu_dp_mra_wdata
  port [:mmu_dp, :tlu_ctxt_cfg_w2] => :mmu_dp_tlu_ctxt_cfg_w2
  port [:mmu_dp, :tlu_tag_access_ctxt_g] => :mmu_dp_tlu_tag_access_ctxt_g
  port [:mmu_dp, :lsu_exu_ldxa_data_g] => :mmu_dp_lsu_exu_ldxa_data_g
  port [:mmu_dp, :so] => :short_scan0_3
  port [:mmu_dp, :tlu_tsb_base_w2_d1] => :mmu_dp_tlu_tsb_base_w2_d1
  port :tlu_addr_msk_g => [:mmu_dp, :tlu_addr_msk_g]
  port :dmmu_any_sfsr_wr => [:mmu_dp, :dmmu_any_sfsr_wr]
  port :dmmu_sfsr_wr_en_l => [:mmu_dp, :dmmu_sfsr_wr_en_l]
  port :dmmu_sfar_wr_en_l => [:mmu_dp, :dmmu_sfar_wr_en_l]
  port :immu_any_sfsr_wr => [:mmu_dp, :immu_any_sfsr_wr]
  port :immu_sfsr_wr_en_l => [:mmu_dp, :immu_sfsr_wr_en_l]
  port :tlu_lng_ltncy_en_l => [:mmu_dp, :tlu_lng_ltncy_en_l]
  port :lsu_tlu_dside_ctxt_m => [:mmu_dp, :lsu_tlu_dside_ctxt_m]
  port :lsu_tlu_pctxt_m => [:mmu_dp, :lsu_tlu_pctxt_m]
  port :tlu_tag_access_ctxt_sel_m => [:mmu_dp, :tlu_tag_access_ctxt_sel_m]
  port :mmu_dp_lsu_tlu_st_rs3_data_b63t59_g => [:mmu_dp, :lsu_tlu_st_rs3_data_b63t59_g]
  port :mmu_dp_lsu_tlu_st_rs3_data_b47t0_g => [:mmu_dp, :lsu_tlu_st_rs3_data_b47t0_g]
  port :exu_lsu_ldst_va_e => [:mmu_dp, :exu_lsu_ldst_va_e]
  port :tlu_idtsb_8k_ptr => [:mmu_dp, :tlu_idtsb_8k_ptr]
  port :lsu_tlu_tlb_dmp_va_m => [:mmu_dp, :lsu_tlu_tlb_dmp_va_m]
  port :mmu_dp_ifu_tlu_pc_m => [:mmu_dp, :ifu_tlu_pc_m]
  port :tlu_slxa_thrd_sel => [:mmu_dp, :tlu_slxa_thrd_sel]
  port :tlu_tte_tag_g => [:mmu_dp, :tlu_tte_tag_g]
  port :tlu_dmp_key_vld_g => [:mmu_dp, :tlu_dmp_key_vld_g]
  port :tlb_access_rst_l => [:mmu_dp, :tlb_access_rst_l]
  port :tag_access_wdata_sel => [:mmu_dp, :tag_access_wdata_sel]
  port :mra_rdata => [:mmu_dp, :mra_rdata]
  port :tlu_admp_key_sel => [:mmu_dp, :tlu_admp_key_sel]
  port :tlu_isfsr_din_g => [:mmu_dp, :tlu_isfsr_din_g]
  port :lsu_dsfsr_din_g => [:mmu_dp, :tlu_dsfsr_din_g]
  port :tlu_tte_wr_pid_g => [:mmu_dp, :tlu_tte_wr_pid_g]
  port :tlu_tte_real_g => [:mmu_dp, :tlu_tte_real_g]
  port :tlu_ldxa_l1mx1_sel => [:mmu_dp, :tlu_ldxa_l1mx1_sel]
  port :tlu_ldxa_l1mx2_sel => [:mmu_dp, :tlu_ldxa_l1mx2_sel]
  port :tlu_ldxa_l2mx1_sel => [:mmu_dp, :tlu_ldxa_l2mx1_sel]
  port :rclk => [:mmu_dp, :rclk]
  port :grst_l => [:mmu_dp, :grst_l]
  port :arst_l => [:mmu_dp, :arst_l]
  port :tlu_tlb_tag_invrt_parity => [:mmu_dp, :tlu_tlb_tag_invrt_parity]
  port :tlu_tlb_data_invrt_parity => [:mmu_dp, :tlu_tlb_data_invrt_parity]
  port :tlu_sun4r_tte_g => [:mmu_dp, :tlu_sun4r_tte_g]
  port :tlu_tsb_rd_ps0_sel => [:mmu_dp, :tlu_tsb_rd_ps0_sel]
  port :short_scan0_2 => [:mmu_dp, :si]
  port :se => [:mmu_dp, :se]
  port :tlu_tlb_access_en_l_d1 => [:mmu_dp, :tlu_tlb_access_en_l_d1]

  instance :tlu_hyperv, TluHyperv
  port [:tlu_hyperv, :tlu_htickcmp_rw_e] => :tlu_htickcmp_rw_e
  port [:tlu_hyperv, :tlu_gl_rw_m] => :tlu_gl_rw_m
  port [:tlu_hyperv, :tlu_hpstate_din_sel0] => :tlu_hyperv_tlu_hpstate_din_sel0
  port [:tlu_hyperv, :tlu_hpstate_din_sel1] => :tlu_hyperv_tlu_hpstate_din_sel1
  port [:tlu_hyperv, :tlu_hpstate_din_sel2] => :tlu_hyperv_tlu_hpstate_din_sel2
  port [:tlu_hyperv, :tlu_hpstate_din_sel3] => :tlu_hyperv_tlu_hpstate_din_sel3
  port [:tlu_hyperv, :tlu_update_hpstate_l_w2] => :tlu_hyperv_tlu_update_hpstate_l_w2
  port [:tlu_hyperv, :tlu_htickcmp_intdis] => :tlu_htickcmp_intdis
  port [:tlu_hyperv, :tlu_gl_lvl0] => :tlu_hyperv_tlu_gl_lvl0
  port [:tlu_hyperv, :tlu_gl_lvl1] => :tlu_hyperv_tlu_gl_lvl1
  port [:tlu_hyperv, :tlu_gl_lvl2] => :tlu_hyperv_tlu_gl_lvl2
  port [:tlu_hyperv, :tlu_gl_lvl3] => :tlu_hyperv_tlu_gl_lvl3
  port [:tlu_hyperv, :tlu_htstate_rw_d] => :tlu_htstate_rw_d
  port [:tlu_hyperv, :tlu_wr_hintp_g] => :tlu_hyperv_tlu_wr_hintp_g
  port [:tlu_hyperv, :tlu_htstate_rw_g] => :tlu_htstate_rw_g
  port [:tlu_hyperv, :tlu_set_hintp_sel_g] => :tlu_hyperv_tlu_set_hintp_sel_g
  port [:tlu_hyperv, :tlu_htba_en_l] => :tlu_hyperv_tlu_htba_en_l
  port [:tlu_hyperv, :tlu_scpd_wr_addr_g] => :tlu_hyperv_tlu_scpd_wr_addr_g
  port [:tlu_hyperv, :tlu_scpd_wr_vld_g] => :tlu_scpd_wr_vld_g
  port [:tlu_hyperv, :tlu_scpd_rd_vld_m] => :tlu_scpd_rd_vld_m
  port [:tlu_hyperv, :tlu_scpd_rd_addr_m] => :tlu_hyperv_tlu_scpd_rd_addr_m
  port [:tlu_hyperv, :tlu_hscpd_dacc_excpt_m] => :tlu_hscpd_dacc_excpt_m
  port [:tlu_hyperv, :tlu_hyperv_rdpr_sel] => :tlu_hyperv_tlu_hyperv_rdpr_sel
  port [:tlu_hyperv, :tlu_exu_agp_swap] => :tlu_exu_agp_swap
  port [:tlu_hyperv, :tlu_exu_agp] => :tlu_hyperv_tlu_exu_agp
  port [:tlu_hyperv, :tlu_cpu_mondo_cmp] => :tlu_hyperv_tlu_cpu_mondo_cmp
  port [:tlu_hyperv, :tlu_dev_mondo_cmp] => :tlu_hyperv_tlu_dev_mondo_cmp
  port [:tlu_hyperv, :tlu_resum_err_cmp] => :tlu_hyperv_tlu_resum_err_cmp
  port [:tlu_hyperv, :tlu_asi_queue_rd_vld_g] => :tlu_asi_queue_rd_vld_g
  port :tlu_hyperv_tlu_asi_queue_data_g => [:tlu_hyperv, :tlu_asi_queue_data_g]
  port [:tlu_hyperv, :tlu_ld_data_vld_g] => :tlu_ld_data_vld_g
  port [:tlu_hyperv, :tlu_va_ill_g] => :tlu_va_ill_g
  port [:tlu_hyperv, :tlu_asi_queue_rdata_g] => :tlu_hyperv_tlu_asi_queue_rdata_g
  port [:tlu_hyperv, :tlu_qtail_dacc_excpt_m] => :tlu_qtail_dacc_excpt_m
  port [:tlu_hyperv, :tlu_asi_write_g] => :tlu_asi_write_g
  port [:tlu_hyperv, :so] => :scan1_3
  port [:tlu_hyperv, :inc_ind_asi_wr_indr] => :tlu_hyperv_inc_ind_asi_wr_indr
  port [:tlu_hyperv, :inc_ind_asi_wr_inrr] => :tlu_hyperv_inc_ind_asi_wr_inrr
  port [:tlu_hyperv, :inc_ind_asi_rd_invr] => :tlu_hyperv_inc_ind_asi_rd_invr
  port [:tlu_hyperv, :tlu_local_thrid_g] => :tlu_hyperv_tlu_local_thrid_g
  port :ifu_tlu_thrid_d => [:tlu_hyperv, :ifu_tlu_thrid_d]
  port :ifu_tlu_sraddr_d_v2 => [:tlu_hyperv, :ifu_tlu_sraddr_d]
  port :tlu_hyperv_tlu_wsr_data_w_global => [:tlu_hyperv, :tlu_wsr_data_w_global]
  port :tlu_tickcmp_sel => [:tlu_hyperv, :tlu_tickcmp_sel]
  port :tlu_thrd_traps_w2 => [:tlu_hyperv, :tlu_thrd_traps_w2]
  port :tlu_wsr_inst_nq_g => [:tlu_hyperv, :tlu_wsr_inst_nq_g]
  port :tlu_dnrtry0_inst_g => [:tlu_hyperv, :tlu_dnrtry0_inst_g]
  port :tlu_dnrtry1_inst_g => [:tlu_hyperv, :tlu_dnrtry1_inst_g]
  port :tlu_dnrtry2_inst_g => [:tlu_hyperv, :tlu_dnrtry2_inst_g]
  port :tlu_dnrtry3_inst_g => [:tlu_hyperv, :tlu_dnrtry3_inst_g]
  port :tlu_dnrtry_global_g => [:tlu_hyperv, :tlu_dnrtry_global_g]
  port :tlu_tick_ctl_din => [:tlu_hyperv, :tlu_tick_ctl_din]
  port :local_pstate_priv => [:tlu_hyperv, :tlu_pstate_priv]
  port :tlu_select_tba_w2 => [:tlu_hyperv, :tlu_select_tba_w2]
  port :local_hpstate_priv => [:tlu_hyperv, :tlu_hpstate_priv]
  port :local_hpstate_enb => [:tlu_hyperv, :tlu_hpstate_enb]
  port :tlu_asi_state_e => [:tlu_hyperv, :tlu_asi_state_e]
  port :ifu_lsu_alt_space_e => [:tlu_hyperv, :ifu_lsu_alt_space_e]
  port :ifu_lsu_ld_inst_e => [:tlu_hyperv, :ifu_lsu_ld_inst_e]
  port :ifu_lsu_st_inst_e => [:tlu_hyperv, :ifu_lsu_st_inst_e]
  port :lsu_tlu_early_flush2_w => [:tlu_hyperv, :lsu_tlu_early_flush_w]
  port :tlu_por_rstint_g => [:tlu_hyperv, :tlu_por_rstint_g]
  port :tlu_agp_tid_w2 => [:tlu_hyperv, :tlu_agp_tid_w2]
  port :tlu_local_flush_w => [:tlu_hyperv, :tlu_local_flush_w]
  port :ifu_tlu_flush_fd_w => [:tlu_hyperv, :ifu_tlu_flush_fd_w]
  port :tlu_inst_vld_nq_m => [:tlu_hyperv, :tlu_inst_vld_m]
  port [:tlu_hyperv, :tlu_lsu_int_ldxa_vld_w2] => :tlu_lsu_int_ldxa_vld_w2
  port :tlu_asi_data_nf_vld_w2 => [:tlu_hyperv, :tlu_asi_data_nf_vld_w2]
  port :lsu_tlu_ldst_va_m => [:tlu_hyperv, :lsu_tlu_ldst_va_m]
  port :arst_l => [:tlu_hyperv, :arst_l]
  port :grst_l => [:tlu_hyperv, :grst_l]
  port :mux_drive_disable => [:tlu_hyperv, :rst_tri_en]
  port :scan1_2 => [:tlu_hyperv, :si]
  port :se => [:tlu_hyperv, :se]
  port :rclk => [:tlu_hyperv, :rclk]

  instance :mra, BwRRf16x160
  port [:mra, :dout] => :mra_dout
  port [:mra, :so_w] => :short_scan0_5
  port [:mra, :so_r] => :short_scan0_4
  port :mra_din => [:mra, :din]
  port :mra_rd_ptr => [:mra, :rd_adr]
  port :mra_wr_ptr => [:mra, :wr_adr]
  port :mra_rd_vld => [:mra, :read_en]
  port :mra_wr_vld => [:mra, :wr_en]
  port :mem_write_disable => [:mra, :rst_tri_en]
  port :mra_word_wen => [:mra, :word_wen]
  port :mra_byte_wen => [:mra, :byte_wen]
  port :rclk => [:mra, :rd_clk]
  port :rclk => [:mra, :wr_clk]
  port :se => [:mra, :se]
  port :short_scan0_3 => [:mra, :si_r]
  port :short_scan0_4 => [:mra, :si_w]
  port :arst_l => [:mra, :reset_l]
  port :sehold => [:mra, :sehold]

  instance :tlu_pib, TluPib
  port :ifu_tlu_imiss_e => [:tlu_pib, :ifu_tlu_imiss_e]
  port :ifu_tlu_immu_miss_m => [:tlu_pib, :ifu_tlu_immu_miss_m]
  port :ifu_tlu_thrid_d => [:tlu_pib, :ifu_tlu_thrid_d]
  port :ifu_tlu_sraddr_d_v2 => [:tlu_pib, :ifu_tlu_sraddr_d]
  port :ifu_tlu_rsr_inst_d => [:tlu_pib, :ifu_tlu_rsr_inst_d]
  port :ifu_tlu_l2imiss => [:tlu_pib, :ifu_tlu_l2imiss]
  port :tlu_tcc_inst_w => [:tlu_pib, :tlu_tcc_inst_w]
  port :lsu_tlu_wsr_inst_e => [:tlu_pib, :lsu_tlu_wsr_inst_e]
  port :ffu_tlu_fpu_tid => [:tlu_pib, :ffu_tlu_fpu_tid]
  port :ffu_tlu_fpu_cmplt => [:tlu_pib, :ffu_tlu_fpu_cmplt]
  port :lsu_tlu_dmmu_miss_g => [:tlu_pib, :lsu_tlu_dmmu_miss_g]
  port :lsu_tlu_dcache_miss_w2 => [:tlu_pib, :lsu_tlu_dcache_miss_w2]
  port :lsu_tlu_l2_dmiss => [:tlu_pib, :lsu_tlu_l2_dmiss]
  port :lsu_tlu_stb_full_w2 => [:tlu_pib, :lsu_tlu_stb_full_w2]
  port :exu_tlu_wsr_data_m => [:tlu_pib, :exu_tlu_wsr_data_m]
  port :local_hpstate_priv => [:tlu_pib, :tlu_hpstate_priv]
  port :tlu_thread_inst_vld_g => [:tlu_pib, :tlu_thread_inst_vld_g]
  port :tlu_wsr_inst_nq_g => [:tlu_pib, :tlu_wsr_inst_nq_g]
  port :tlu_full_flush_pipe_w2 => [:tlu_pib, :tlu_full_flush_pipe_w2]
  port :local_pstate_priv => [:tlu_pib, :tlu_pstate_priv]
  port :tlu_thread_wsel_g => [:tlu_pib, :tlu_thread_wsel_g]
  port [:tlu_pib, :tlu_pib_rsr_data_e] => :tlu_pib_tlu_pib_rsr_data_e
  port :local_hpstate_enb => [:tlu_pib, :tlu_hpstate_enb]
  port :ifu_tlu_flush_fd3_w => [:tlu_pib, :ifu_tlu_flush_fd_w]
  port :rclk => [:tlu_pib, :rclk]
  port :arst_l => [:tlu_pib, :arst_l]
  port :grst_l => [:tlu_pib, :grst_l]
  port :scan1_3 => [:tlu_pib, :si]
  port :se => [:tlu_pib, :se]
  port [:tlu_pib, :pib_picl_wrap] => :tlu_pib_pib_picl_wrap
  port [:tlu_pib, :pich_wrap_flg] => :tlu_pib_pich_wrap_flg
  port [:tlu_pib, :pich_onebelow_flg] => :tlu_pib_pich_onebelow_flg
  port [:tlu_pib, :pich_twobelow_flg] => :tlu_pib_pich_twobelow_flg
  port [:tlu_pib, :tlu_pic_onebelow_e] => :tlu_pic_onebelow_e
  port [:tlu_pib, :tlu_pic_twobelow_e] => :tlu_pic_twobelow_e
  port [:tlu_pib, :pib_priv_act_trap_m] => :tlu_pib_pib_priv_act_trap_m
  port [:tlu_pib, :tlu_wsr_data_w] => :tlu_pib_tlu_wsr_data_w
  port [:tlu_pib, :tlu_pcr_ut] => :tlu_pib_tlu_pcr_ut
  port [:tlu_pib, :tlu_pcr_st] => :tlu_pib_tlu_pcr_st
  port [:tlu_pib, :tlu_pic_wrap_e] => :tlu_pic_wrap_e
  port [:tlu_pib, :so] => :so1

  instance :tlu_scpd, BwRRf32x80
  port [:tlu_scpd, :dout] => :tlu_scpd_dout
  port [:tlu_scpd, :so] => :short_scan0_6
  port :tlu_scpd_rd_vld_m => [:tlu_scpd, :rd_en]
  port :tlu_scpd_rd_addr_m => [:tlu_scpd, :rd_adr]
  port :tlu_scpd_wr_vld_g => [:tlu_scpd, :wr_en]
  port :tlu_scpd_nib_wr_en => [:tlu_scpd, :nib_wr_en]
  port :tlu_scpd_wr_addr_g => [:tlu_scpd, :wr_adr]
  port :tlu_scpd_din => [:tlu_scpd, :din]
  port :short_scan0_5 => [:tlu_scpd, :si]
  port :se => [:tlu_scpd, :se]
  port :sehold => [:tlu_scpd, :sehold]
  port :rclk => [:tlu_scpd, :rclk]
  port :mem_write_disable => [:tlu_scpd, :rst_tri_en]
  port :arst_l => [:tlu_scpd, :reset_l]

  behavior do
    int_pending_i2_l <= intdp_int_pending_i2_l
    ind_inc_thrid_i1 <= intdp_ind_inc_thrid_i1
    ind_inc_type_i1 <= intdp_ind_inc_type_i1
    tlu_lsu_int_ldxa_data_w2 <= intdp_tlu_lsu_int_ldxa_data_w2
    int_tlu_rstid_m <= intdp_int_tlu_rstid_m
    tlu_lsu_pcxpkt <= intdp_tlu_lsu_pcxpkt
    intdp_tlu_scpd_asi_rdata_g <= tlu_scpd_asi_rdata_g[63..0]
    intdp_lsu_ind_intpkt_id <= lsu_tlu_intpkt[5..0]
    intdp_lsu_ind_intpkt_type <= lsu_tlu_intpkt[17..16]
    intdp_lsu_ind_intpkt_thr <= lsu_tlu_intpkt[12..8]
    tlu_ifu_hwint_i3 <= intctl_tlu_ifu_hwint_i3
    tlu_ifu_rstthr_i2 <= intctl_tlu_ifu_rstthr_i2
    tlu_ifu_pstate_ie <= intctl_tlu_ifu_pstate_ie
    inc_ind_ld_int_i1 <= intctl_inc_ind_ld_int_i1
    inc_ind_rstthr_i1 <= intctl_inc_ind_rstthr_i1
    inc_ind_indr_grant <= intctl_inc_ind_indr_grant
    inc_ind_thr_m <= intctl_inc_ind_thr_m
    inc_indr_req_thrid <= intctl_inc_indr_req_thrid
    tlu_asi_rdata_mxsel_g <= intctl_tlu_asi_rdata_mxsel_g
    tlu_exu_cwp_m <= misctl_tlu_exu_cwp_m
    tlu_exu_ccr_m <= misctl_tlu_exu_ccr_m
    tlu_lsu_asi_m <= misctl_tlu_lsu_asi_m
    tlu_ifu_trappc_w2 <= misctl_tlu_ifu_trappc_w2
    tlu_ifu_trapnpc_w2 <= misctl_tlu_ifu_trapnpc_w2
    tlu_pc_new_w <= misctl_tlu_pc_new_w
    tlu_npc_new_w <= misctl_tlu_npc_new_w
    misctl_tsa1_wr_vld <= tsa_wr_vld[1]
    misctl_tsa0_rdata_cwp <= tsa0_dout[2..0]
    misctl_tsa0_rdata_pstate <= tsa0_dout[10..3]
    misctl_tsa0_rdata_asi <= tsa0_dout[18..11]
    misctl_tsa0_rdata_ccr <= tsa0_dout[26..19]
    misctl_tsa0_rdata_gl <= tsa0_dout[28..27]
    misctl_tsa0_rdata_pc <= tsa0_dout[78..32]
    misctl_tsa1_rdata_ttype <= tsa1_dout[8..0]
    misctl_tsa1_rdata_npc <= tsa1_dout[58..12]
    misctl_tsa1_rdata_htstate <= tsa1_dout[63..60]
    tlu_ifu_trap_tid_w1 <= tcl_tlu_ifu_trap_tid_w1
    tsa_wr_tpl <= tcl_tsa_wr_tpl
    tsa_rd_tid <= tcl_tsa_rd_tid
    tsa_rd_tpl <= tcl_tsa_rd_tpl
    tsa_wr_tid <= tcl_tsa_wr_tid
    tsa_wr_vld <= tcl_tsa_wr_vld
    tlu_lsu_tl_zero <= tcl_tlu_lsu_tl_zero
    tlu_agp_tid_w2 <= tcl_tlu_agp_tid_w2
    tlu_exu_agp_tid <= tcl_tlu_exu_agp_tid
    tlu_true_pc_sel_w <= tcl_tlu_true_pc_sel_w
    tlu_tickcmp_en_l <= tcl_tlu_tickcmp_en_l
    tlu_stickcmp_en_l <= tcl_tlu_stickcmp_en_l
    tlu_tba_en_l <= tcl_tlu_tba_en_l
    tlu_thrd_wsel_w2 <= tcl_tlu_thrd_wsel_w2
    tlu_thread_wsel_g <= tcl_tlu_thread_wsel_g
    tlu_final_ttype_w2 <= tcl_tlu_final_ttype_w2
    tlu_thread_inst_vld_g <= tcl_tlu_thread_inst_vld_g
    tlu_update_pc_l_w <= tcl_tlu_update_pc_l_w
    tlu_htickcmp_en_l <= tcl_tlu_htickcmp_en_l
    tlu_pstate_din_sel0 <= tcl_tlu_pstate_din_sel0
    tlu_pstate_din_sel1 <= tcl_tlu_pstate_din_sel1
    tlu_pstate_din_sel2 <= tcl_tlu_pstate_din_sel2
    tlu_pstate_din_sel3 <= tcl_tlu_pstate_din_sel3
    tlu_update_pstate_l_w2 <= tcl_tlu_update_pstate_l_w2
    tlu_trp_lvl <= tcl_tlu_trp_lvl
    tlu_pil <= tcl_tlu_pil
    tlu_trap_cwp_en <= tcl_tlu_trap_cwp_en
    tlu_lsu_tid_m <= tcl_tlu_lsu_tid_m
    tlu_sftint_mx_sel <= tcl_tlu_sftint_mx_sel
    tlu_sftint_en_l_g <= tcl_tlu_sftint_en_l_g
    tlu_sftint_penc_sel <= tcl_tlu_sftint_penc_sel
    tlu_sftint_vld <= tcl_tlu_sftint_vld
    tlu_int_tid_m <= tcl_tlu_int_tid_m
    tlu_tickcmp_sel <= tcl_tlu_tickcmp_sel
    tlu_incr_tick <= tcl_tlu_incr_tick
    immu_sfsr_trp_wr <= tcl_immu_sfsr_trp_wr
    tlu_isfsr_din_g <= tcl_tlu_isfsr_din_g
    tlu_thrd_rsel_e <= tcl_tlu_thrd_rsel_e
    tlu_rdpr_mx1_sel <= tcl_tlu_rdpr_mx1_sel
    tlu_rdpr_mx2_sel <= tcl_tlu_rdpr_mx2_sel
    tlu_rdpr_mx3_sel <= tcl_tlu_rdpr_mx3_sel
    tlu_rdpr_mx4_sel <= tcl_tlu_rdpr_mx4_sel
    tlu_rdpr_mx5_sel <= tcl_tlu_rdpr_mx5_sel
    tlu_rdpr_mx6_sel <= tcl_tlu_rdpr_mx6_sel
    tlu_rdpr_mx7_sel <= tcl_tlu_rdpr_mx7_sel
    tlu_lsu_pstate_am <= tcl_tlu_lsu_pstate_am
    tlu_lsu_redmode_rst_d1 <= tcl_tlu_lsu_redmode_rst_d1
    lsu_tlu_rsr_data_mod_e <= tcl_lsu_tlu_rsr_data_mod_e
    tlu_thrd_traps_w2 <= tcl_tlu_thrd_traps_w2
    tlu_por_rstint_g <= tcl_tlu_por_rstint_g
    tlu_hintp_vld <= tcl_tlu_hintp_vld
    tlu_rerr_vld <= tcl_tlu_rerr_vld
    tlu_final_offset_w1 <= tcl_tlu_final_offset_w1
    tcl_tlu_wsr_data_b63_w <= tlu_wsr_data_w[63]
    tcl_tlu_wsr_data_w <= tlu_wsr_data_w[3..0]
    pib_pich_wrap <= tcl_pib_pich_wrap
    ifu_npc_w <= tcl_ifu_npc_w
    tlu_restore_pc_w1 <= tdp_tlu_restore_pc_w1
    tlu_restore_npc_w1 <= tdp_tlu_restore_npc_w1
    tlu_partial_trap_pc_w1 <= tdp_tlu_partial_trap_pc_w1
    tsa_wdata <= tdp_tsa_wdata
    tlu_int_pstate_ie <= tdp_tlu_int_pstate_ie
    local_pstate_ie <= tdp_local_pstate_ie
    tlu_ifu_pstate_pef <= tdp_tlu_ifu_pstate_pef
    tlu_lsu_pstate_cle <= tdp_tlu_lsu_pstate_cle
    tlu_lsu_pstate_priv <= tdp_tlu_lsu_pstate_priv
    tlu_int_redmode <= tdp_tlu_int_redmode
    tlu_lsu_redmode <= tdp_tlu_lsu_redmode
    tlu_pstate_am <= tdp_tlu_pstate_am
    tlu_sftint_id <= tdp_tlu_sftint_id
    tlu_dnrtry_global_g <= tdp_tlu_dnrtry_global_g
    tlu_tick_incr_din <= tdp_tlu_tick_incr_din
    tlu_exu_rsr_data_m <= tdp_tlu_exu_rsr_data_m
    tlu_hpstate_priv <= tdp_tlu_hpstate_priv
    local_hpstate_priv <= tdp_local_hpstate_priv
    local_hpstate_enb <= tdp_local_hpstate_enb
    local_pstate_priv <= tdp_local_pstate_priv
    tlu_hpstate_enb <= tdp_tlu_hpstate_enb
    tcl_hpstate_priv <= tdp_tcl_hpstate_priv
    tcl_hpstate_enb <= tdp_tcl_hpstate_enb
    tlu_hpstate_tlz <= tdp_tlu_hpstate_tlz
    tlu_asi_state_e <= tdp_tlu_asi_state_e
    tlu_hpstate_ibe <= tdp_tlu_hpstate_ibe
    tdp_tsa_rdata <= cat(tsa1_dout[63..60], tsa0_dout[77..32], tsa1_dout[57..12], tsa0_dout[28..0], tsa1_dout[8..0])
    tdp_ifu_lsu_imm_asi_d <= ifu_lsu_imm_asi_d[7..0]
    tdp_tlu_tick_incr_dout <= tlu_incr64_dout[60..0]
    tsa0_dout <= tsa0_dout_2
    tsa0_rd_adr <= cat(tsa_rd_tid, tsa_rd_tpl)
    tsa0_wr_en <= tsa_wr_vld[0]
    tsa0_nib_wr_en <= cat(tsa_pc_en.replicate(12), tsa_tstate_en.replicate(8))
    tsa0_wr_adr <= cat(tsa_wr_tid, tsa_wr_tpl)
    tsa0_din <= cat(lit(0, width: 1), tsa_wdata[131..85], lit(0, width: 3), tsa_wdata[37..9])
    tsa1_dout <= tsa1_dout_2
    tsa1_rd_adr <= cat(tsa_rd_tid, tsa_rd_tpl)
    tsa1_wr_en <= tsa_wr_vld[1]
    tsa1_nib_wr_en <= cat(
      lit(0, width: 4), tsa_htstate_en.replicate(1), tsa_npc_en.replicate(12),
      tsa_ttype_en.replicate(3)
    )
    tsa1_wr_adr <= cat(tsa_wr_tid, tsa_wr_tpl)
    tsa1_din <= cat(
      lit(0, width: 16), tsa_wdata[135..132], lit(0, width: 1), tsa_wdata[84..38], lit(0, width: 3),
      tsa_wdata[8..0]
    )
    tick_incr64_in <= cat(tlu_tick_incr_din, tlu_incr_tick)
    tlu_tckctr_in <= tick_incr64_out[1..0]
    tlu_incr64_dout <= tick_incr64_out[63..2]
    dmmu_sfsr_wr_en_l <= mmu_ctl_dmmu_sfsr_wr_en_l
    dmmu_sfar_wr_en_l <= mmu_ctl_dmmu_sfar_wr_en_l
    immu_sfsr_wr_en_l <= mmu_ctl_immu_sfsr_wr_en_l
    tlu_tte_tag_g <= mmu_ctl_tlu_tte_tag_g
    tlu_dtlb_rw_index_g <= mmu_ctl_tlu_dtlb_rw_index_g
    tlu_itlb_rw_index_g <= mmu_ctl_tlu_itlb_rw_index_g
    tlu_idtsb_8k_ptr <= mmu_ctl_tlu_idtsb_8k_ptr
    tlu_slxa_thrd_sel <= mmu_ctl_tlu_slxa_thrd_sel
    tlu_lsu_ldxa_tid_w2 <= mmu_ctl_tlu_lsu_ldxa_tid_w2
    tlu_idtlb_dmp_thrid_g <= mmu_ctl_tlu_idtlb_dmp_thrid_g
    tlu_dmp_key_vld_g <= mmu_ctl_tlu_dmp_key_vld_g
    tlu_int_asi_thrid <= mmu_ctl_tlu_int_asi_thrid
    tlu_lsu_stxa_ack_tid <= mmu_ctl_tlu_lsu_stxa_ack_tid
    mra_wr_ptr <= mmu_ctl_mra_wr_ptr
    mra_rd_ptr <= mmu_ctl_mra_rd_ptr
    tag_access_wdata_sel <= mmu_ctl_tag_access_wdata_sel
    mra_byte_wen <= mmu_ctl_mra_byte_wen
    tlu_tte_wr_pid_g <= mmu_ctl_tlu_tte_wr_pid_g
    tlu_ldxa_l1mx1_sel <= mmu_ctl_tlu_ldxa_l1mx1_sel
    tlu_ldxa_l1mx2_sel <= mmu_ctl_tlu_ldxa_l1mx2_sel
    tlu_ldxa_l2mx1_sel <= mmu_ctl_tlu_ldxa_l2mx1_sel
    lsu_ifu_inj_ack <= mmu_ctl_lsu_ifu_inj_ack
    tlu_tag_access_ctxt_sel_m <= mmu_ctl_tlu_tag_access_ctxt_sel_m
    mmu_ctl_spu_tlu_rsrv_illgl_m <= lit(0, width: 1)
    mmu_ctl_lsu_tlu_st_rs3_data_g <= lsu_tlu_st_rs3_data_g[62..61]
    mmu_ctl_lsu_tlu_st_rs3_data_b48_g <= lsu_tlu_st_rs3_data_g[48]
    mmu_ctl_lsu_tlu_st_rs3_data_b12t0_g <= lsu_tlu_st_rs3_data_g[12..0]
    tlu_dtsb_size_w2 <= mmu_dp_tlu_dtsb_size_w2
    tlu_dtag_access_w2 <= mmu_dp_tlu_dtag_access_w2
    tlu_itsb_size_w2 <= mmu_dp_tlu_itsb_size_w2
    tlu_itlb_tte_tag_w2 <= mmu_dp_tlu_itlb_tte_tag_w2
    tlu_itlb_tte_data_w2 <= mmu_dp_tlu_itlb_tte_data_w2
    tlu_dtlb_tte_tag_w2 <= mmu_dp_tlu_dtlb_tte_tag_w2
    tlu_dtlb_tte_data_w2 <= mmu_dp_tlu_dtlb_tte_data_w2
    tlu_idtlb_dmp_key_g <= mmu_dp_tlu_idtlb_dmp_key_g
    tlu_dsfsr_flt_vld <= mmu_dp_tlu_dsfsr_flt_vld
    tlu_isfsr_flt_vld <= mmu_dp_tlu_isfsr_flt_vld
    mra_wdata <= mmu_dp_mra_wdata
    tlu_ctxt_cfg_w2 <= mmu_dp_tlu_ctxt_cfg_w2
    tlu_tag_access_ctxt_g <= mmu_dp_tlu_tag_access_ctxt_g
    lsu_exu_ldxa_data_g <= mmu_dp_lsu_exu_ldxa_data_g
    tlu_tsb_base_w2_d1 <= mmu_dp_tlu_tsb_base_w2_d1
    mmu_dp_lsu_tlu_st_rs3_data_b63t59_g <= lsu_tlu_st_rs3_data_g[63..59]
    mmu_dp_lsu_tlu_st_rs3_data_b47t0_g <= lsu_tlu_st_rs3_data_g[47..0]
    mmu_dp_ifu_tlu_pc_m <= ifu_tlu_pc_m[47..13]
    tlu_hpstate_din_sel0 <= tlu_hyperv_tlu_hpstate_din_sel0
    tlu_hpstate_din_sel1 <= tlu_hyperv_tlu_hpstate_din_sel1
    tlu_hpstate_din_sel2 <= tlu_hyperv_tlu_hpstate_din_sel2
    tlu_hpstate_din_sel3 <= tlu_hyperv_tlu_hpstate_din_sel3
    tlu_update_hpstate_l_w2 <= tlu_hyperv_tlu_update_hpstate_l_w2
    tlu_gl_lvl0 <= tlu_hyperv_tlu_gl_lvl0
    tlu_gl_lvl1 <= tlu_hyperv_tlu_gl_lvl1
    tlu_gl_lvl2 <= tlu_hyperv_tlu_gl_lvl2
    tlu_gl_lvl3 <= tlu_hyperv_tlu_gl_lvl3
    tlu_wr_hintp_g <= tlu_hyperv_tlu_wr_hintp_g
    tlu_set_hintp_sel_g <= tlu_hyperv_tlu_set_hintp_sel_g
    tlu_htba_en_l <= tlu_hyperv_tlu_htba_en_l
    tlu_scpd_wr_addr_g <= tlu_hyperv_tlu_scpd_wr_addr_g
    tlu_scpd_rd_addr_m <= tlu_hyperv_tlu_scpd_rd_addr_m
    tlu_hyperv_rdpr_sel <= tlu_hyperv_tlu_hyperv_rdpr_sel
    tlu_exu_agp <= tlu_hyperv_tlu_exu_agp
    tlu_cpu_mondo_cmp <= tlu_hyperv_tlu_cpu_mondo_cmp
    tlu_dev_mondo_cmp <= tlu_hyperv_tlu_dev_mondo_cmp
    tlu_resum_err_cmp <= tlu_hyperv_tlu_resum_err_cmp
    tlu_hyperv_tlu_asi_queue_data_g <= lsu_tlu_rs3_data_g[13..6]
    tlu_asi_queue_rdata_g <= tlu_hyperv_tlu_asi_queue_rdata_g
    inc_ind_asi_wr_indr <= tlu_hyperv_inc_ind_asi_wr_indr
    inc_ind_asi_wr_inrr <= tlu_hyperv_inc_ind_asi_wr_inrr
    inc_ind_asi_rd_invr <= tlu_hyperv_inc_ind_asi_rd_invr
    tlu_local_thrid_g <= tlu_hyperv_tlu_local_thrid_g
    tlu_hyperv_tlu_wsr_data_w_global <= tlu_wsr_data_w[3..0]
    dummy_mra_rdata <= mra_dout[9..0]
    mra_rdata <= mra_dout[159..10]
    mra_din <= cat(mra_wdata, lit(0, width: 4))
    mra_word_wen <= lit(15, width: 4)
    tlu_pib_rsr_data_e <= tlu_pib_tlu_pib_rsr_data_e
    pib_picl_wrap <= tlu_pib_pib_picl_wrap
    pich_wrap_flg <= tlu_pib_pich_wrap_flg
    pich_onebelow_flg <= tlu_pib_pich_onebelow_flg
    pich_twobelow_flg <= tlu_pib_pich_twobelow_flg
    pib_priv_act_trap_m <= tlu_pib_pib_priv_act_trap_m
    tlu_wsr_data_w <= tlu_pib_tlu_wsr_data_w
    tlu_pcr_ut <= tlu_pib_tlu_pcr_ut
    tlu_pcr_st <= tlu_pib_tlu_pcr_st
    tlu_scpd_asi_rdata_g <= tlu_scpd_dout
    tlu_scpd_nib_wr_en <= lit(0xfffff, width: 20)
    tlu_scpd_din <= cat(lit(0, width: 1).replicate(16), lsu_tlu_rs3_data_g)
    tlu_sscan_test_data <= cat(tcl_tlu_sscan_tcl_data, misctl_tlu_sscan_misctl_data, tdp_tlu_sscan_test_data)
  end
end
