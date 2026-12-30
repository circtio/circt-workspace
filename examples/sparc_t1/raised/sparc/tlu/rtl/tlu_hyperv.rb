# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: tlu_hyperv.v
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

# design/sys/iop/sparc/tlu/rtl/tlu_hyperv.v:38 (fixed configuration)
class TluHyperv < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_hyperv"
  end

  output :tlu_htickcmp_rw_e
  output :tlu_gl_rw_m
  output :tlu_hpstate_din_sel0, width: 2
  output :tlu_hpstate_din_sel1, width: 2
  output :tlu_hpstate_din_sel2, width: 2
  output :tlu_hpstate_din_sel3, width: 2
  output :tlu_update_hpstate_l_w2, width: 4
  output :tlu_htickcmp_intdis
  output :tlu_gl_lvl0, width: 2
  output :tlu_gl_lvl1, width: 2
  output :tlu_gl_lvl2, width: 2
  output :tlu_gl_lvl3, width: 2
  output :tlu_htstate_rw_d
  output :tlu_wr_hintp_g, width: 4
  output :tlu_htstate_rw_g
  output :tlu_set_hintp_sel_g, width: 4
  output :tlu_htba_en_l, width: 4
  output :tlu_scpd_wr_addr_g, width: 5
  output :tlu_scpd_wr_vld_g
  output :tlu_scpd_rd_vld_m
  output :tlu_scpd_rd_addr_m, width: 5
  output :tlu_hscpd_dacc_excpt_m
  output :tlu_hyperv_rdpr_sel, width: 5
  output :tlu_exu_agp_swap
  output :tlu_exu_agp, width: 2
  output :tlu_cpu_mondo_cmp, width: 4
  output :tlu_dev_mondo_cmp, width: 4
  output :tlu_resum_err_cmp, width: 4
  output :tlu_asi_queue_rd_vld_g
  input :tlu_asi_queue_data_g, width: 8
  output :tlu_ld_data_vld_g
  output :tlu_va_ill_g
  output :tlu_asi_queue_rdata_g, width: 8
  output :tlu_qtail_dacc_excpt_m
  output :tlu_asi_write_g
  output :so
  output :inc_ind_asi_wr_indr, width: 4
  output :inc_ind_asi_wr_inrr, width: 4
  output :inc_ind_asi_rd_invr, width: 4
  output :tlu_local_thrid_g, width: 4
  input :ifu_tlu_thrid_d, width: 2
  input :ifu_tlu_sraddr_d, width: 7
  input :tlu_wsr_data_w_global, width: 4
  input :tlu_tickcmp_sel, width: 4
  input :tlu_thrd_traps_w2, width: 4
  input :tlu_wsr_inst_nq_g
  input :tlu_dnrtry0_inst_g
  input :tlu_dnrtry1_inst_g
  input :tlu_dnrtry2_inst_g
  input :tlu_dnrtry3_inst_g
  input :tlu_dnrtry_global_g, width: 2
  input :tlu_tick_ctl_din
  input :tlu_pstate_priv, width: 4
  input :tlu_select_tba_w2
  input :tlu_hpstate_priv, width: 4
  input :tlu_hpstate_enb, width: 4
  input :tlu_asi_state_e, width: 8
  input :ifu_lsu_alt_space_e
  input :ifu_lsu_ld_inst_e
  input :ifu_lsu_st_inst_e
  input :lsu_tlu_early_flush_w
  input :tlu_por_rstint_g, width: 4
  input :tlu_agp_tid_w2, width: 2
  input :tlu_local_flush_w
  input :ifu_tlu_flush_fd_w
  input :tlu_inst_vld_m
  output :tlu_lsu_int_ldxa_vld_w2
  input :tlu_asi_data_nf_vld_w2
  input :lsu_tlu_ldst_va_m, width: 10
  input :arst_l
  input :grst_l
  input :rst_tri_en
  input :si
  input :se
  input :rclk

  wire :thrid_e, width: 2
  wire :thrid_m, width: 2
  wire :thrid_g, width: 2
  wire :thread_sel_id_e, width: 4
  wire :thread_sel_id_m, width: 4
  wire :thread_sel_id_g, width: 4
  wire :thread_sel_id_w2, width: 4
  wire :local_flush_all_w
  wire :local_flush_all_w2
  wire :por_rstint0_g
  wire :por_rstint1_g
  wire :por_rstint2_g
  wire :por_rstint3_g
  wire :gl_lvl0, width: 2
  wire :gl_lvl1, width: 2
  wire :gl_lvl2, width: 2
  wire :gl_lvl3, width: 2
  wire :gl_lvl0_new, width: 2
  wire :gl_lvl1_new, width: 2
  wire :gl_lvl2_new, width: 2
  wire :gl_lvl3_new, width: 2
  wire :gl_lvl0_update_g, width: 2
  wire :gl_lvl1_update_g, width: 2
  wire :gl_lvl2_update_g, width: 2
  wire :gl_lvl3_update_g, width: 2
  wire :gl_lvl0_update_w2, width: 2
  wire :gl_lvl1_update_w2, width: 2
  wire :gl_lvl2_update_w2, width: 2
  wire :gl_lvl3_update_w2, width: 2
  wire :wsr_gl_lvl0_data, width: 2
  wire :wsr_gl_lvl1_data, width: 2
  wire :wsr_gl_lvl2_data, width: 2
  wire :wsr_gl_lvl3_data, width: 2
  wire :dnrtry_gl_lvl0_data, width: 2
  wire :dnrtry_gl_lvl1_data, width: 2
  wire :dnrtry_gl_lvl2_data, width: 2
  wire :dnrtry_gl_lvl3_data, width: 2
  wire :gl_incr_sel_w2, width: 4
  wire :gl_update_sel_g, width: 4
  wire :gl_update_sel_w2, width: 4
  wire :gl_priv_max_sel_w2, width: 4
  wire :gl_lvl0_at_maxgl
  wire :gl_lvl1_at_maxgl
  wire :gl_lvl2_at_maxgl
  wire :gl_lvl3_at_maxgl
  wire :gl_lvl0_at_maxstl
  wire :gl_lvl1_at_maxstl
  wire :gl_lvl2_at_maxstl
  wire :gl_lvl3_at_maxstl
  wire :gl0_en
  wire :gl1_en
  wire :gl2_en
  wire :gl3_en
  wire :dnrtry_inst_w2, width: 4
  wire :maxstl_gl_dnrtry_sel, width: 4
  wire :maxstl_gl_wr_sel, width: 4
  wire :maxgl_gl_wr_sel, width: 4
  wire :agp_thrid_w2, width: 4
  wire :wsr_inst_g
  wire :wsr_inst_w2
  wire :agp_swap_w2
  wire :agp_swap_w3
  wire :agp_new_w2, width: 2
  wire :agp_new_w3, width: 2
  wire :htba_rw_d
  wire :hpstate_rw_d
  wire :htstate_rw_d
  wire :hintp_rw_d
  wire :htickcmp_rw_d
  wire :gl_rw_d
  wire :htba_rw_e
  wire :hpstate_rw_e
  wire :htstate_rw_e
  wire :hintp_rw_e
  wire :htickcmp_rw_e
  wire :gl_rw_e
  wire :htba_rw_m
  wire :hpstate_rw_m
  wire :htstate_rw_m
  wire :hintp_rw_m
  wire :htickcmp_rw_m
  wire :gl_rw_m
  wire :htba_rw_g
  wire :hpstate_rw_g
  wire :htstate_rw_g
  wire :hintp_rw_g
  wire :htickcmp_rw_g
  wire :gl_rw_g
  wire :htickcmp_intdis_en, width: 4
  wire :hpstate_rw_w2
  wire :tlu_hyper_lite, width: 4
  wire :update_hpstate_g, width: 4
  wire :update_hpstate_w2, width: 4
  wire :htick_intdis0
  wire :htick_intdis1
  wire :htick_intdis2
  wire :htick_intdis3
  wire :sraddr, width: 5
  wire :cpu_mondo0_head, width: 8
  wire :cpu_mondo0_tail, width: 8
  wire :dev_mondo0_head, width: 8
  wire :dev_mondo0_tail, width: 8
  wire :resum_err0_head, width: 8
  wire :resum_err0_tail, width: 8
  wire :nresum_err0_head, width: 8
  wire :nresum_err0_tail, width: 8
  wire :cpu_mondo1_head, width: 8
  wire :cpu_mondo1_tail, width: 8
  wire :dev_mondo1_head, width: 8
  wire :dev_mondo1_tail, width: 8
  wire :resum_err1_head, width: 8
  wire :resum_err1_tail, width: 8
  wire :nresum_err1_head, width: 8
  wire :nresum_err1_tail, width: 8
  wire :cpu_mondo2_head, width: 8
  wire :cpu_mondo2_tail, width: 8
  wire :dev_mondo2_head, width: 8
  wire :dev_mondo2_tail, width: 8
  wire :resum_err2_head, width: 8
  wire :resum_err2_tail, width: 8
  wire :nresum_err2_head, width: 8
  wire :nresum_err2_tail, width: 8
  wire :cpu_mondo3_head, width: 8
  wire :cpu_mondo3_tail, width: 8
  wire :dev_mondo3_head, width: 8
  wire :dev_mondo3_tail, width: 8
  wire :resum_err3_head, width: 8
  wire :resum_err3_tail, width: 8
  wire :nresum_err3_head, width: 8
  wire :nresum_err3_tail, width: 8
  wire :cpu_mondo_hd_rdata, width: 8
  wire :cpu_mondo_ta_rdata, width: 8
  wire :dev_mondo_hd_rdata, width: 8
  wire :dev_mondo_ta_rdata, width: 8
  wire :resum_err_hd_rdata, width: 8
  wire :resum_err_ta_rdata, width: 8
  wire :nresum_err_hd_rdata, width: 8
  wire :nresum_err_ta_rdata, width: 8
  wire :asi_queue_rdata1_g, width: 8
  wire :asi_queue_rdata2_g, width: 8
  wire :asi_qrdata_mx_sel2
  wire :cpu_mondo_head_rw_m
  wire :cpu_mondo_tail_rw_m
  wire :dev_mondo_head_rw_m
  wire :dev_mondo_tail_rw_m
  wire :resum_err_head_rw_m
  wire :resum_err_tail_rw_m
  wire :nresum_err_head_rw_m
  wire :nresum_err_tail_rw_m
  wire :cpu_mondo_head_rw_g
  wire :cpu_mondo_tail_rw_g
  wire :dev_mondo_head_rw_g
  wire :dev_mondo_tail_rw_g
  wire :resum_err_head_rw_g
  wire :resum_err_tail_rw_g
  wire :nresum_err_head_rw_g
  wire :nresum_err_tail_rw_g
  wire :cpu_mondo_head_rd_g, width: 4
  wire :cpu_mondo_hd_rd_g
  wire :cpu_mondo_tail_rd_g, width: 4
  wire :cpu_mondo_ta_rd_g
  wire :dev_mondo_head_rd_g, width: 4
  wire :dev_mondo_hd_rd_g
  wire :dev_mondo_tail_rd_g, width: 4
  wire :dev_mondo_ta_rd_g
  wire :resum_err_head_rd_g, width: 4
  wire :resum_err_hd_rd_g
  wire :resum_err_tail_rd_g, width: 4
  wire :resum_err_ta_rd_g
  wire :nresum_err_head_rd_g, width: 4
  wire :nresum_err_hd_rd_g
  wire :nresum_err_tail_rd_g, width: 4
  wire :nresum_err_ta_rd_g
  wire :asi_qrdata_mx1_sel, width: 4
  wire :asi_qrdata_mx2_sel, width: 4
  wire :cpu_mondo_head_wr_g, width: 4
  wire :cpu_mondo_tail_wr_g, width: 4
  wire :dev_mondo_head_wr_g, width: 4
  wire :dev_mondo_tail_wr_g, width: 4
  wire :resum_err_head_wr_g, width: 4
  wire :resum_err_tail_wr_g, width: 4
  wire :nresum_err_head_wr_g, width: 4
  wire :nresum_err_tail_wr_g, width: 4
  wire :tlu_ldst_va_m, width: 10
  wire :asi_queue_write_e
  wire :asi_queue_read_e
  wire :asi_queue_write_pq_m
  wire :asi_queue_read_pq_m
  wire :asi_queue_write_m
  wire :asi_queue_read_m
  wire :asi_queue_write_uf_g
  wire :asi_queue_write_g
  wire :asi_queue_read_g
  wire :asi_queue_rw_e
  wire :asi_queue_rw_m
  wire :asi_queue_rw_g
  wire :asi_inrr_rw_e
  wire :asi_inrr_rw_m
  wire :asi_inrr_rw_g
  wire :asi_indr_rw_e
  wire :asi_indr_rw_m
  wire :asi_indr_rw_g
  wire :asi_invr_rw_e
  wire :asi_invr_rw_m
  wire :asi_invr_rw_g
  wire :asi_scpd_rw_e
  wire :asi_scpd_rw_m
  wire :asi_hscpd_rw_e
  wire :asi_hscpd_rw_m
  wire :asi_scpd_rw_vld_m
  wire :asi_scpd_rw_vld_g
  wire :que_legal_va_m
  wire :que_ill_va_m
  wire :que_ill_va_g
  wire :scpd_ill_va_m
  wire :scpd_ill_va_g
  wire :va_not_baligned_m
  wire :qtail_write_m
  wire :hscpd_data_acc_excpt_m
  wire :hscpd_data_acc_excpt_pq_m
  wire :hscpd_priv_asi_acc_m
  wire :hscpd_va_rw_m
  wire :scpd_addr_va_m, width: 3
  wire :scpd_addr_va_g, width: 3
  wire :asi_ld_addr_vld_m
  wire :asi_ld_addr_vld_g
  wire :asr_hyperp
  wire :asr_priv
  wire :local_rst_l
  wire :local_rst
  wire :clk
  wire :gl_lvl0_or_rst, width: 2
  wire :gl_lvl0_or_rst_or_new, width: 2
  wire :gl_lvl1_or_rst, width: 2
  wire :gl_lvl1_or_rst_or_new, width: 2
  wire :gl_lvl2_or_rst, width: 2
  wire :gl_lvl2_or_rst_or_new, width: 2
  wire :gl_lvl3_or_rst, width: 2
  wire :gl_lvl3_or_rst_or_new, width: 2
  wire :dffrl_local_rst_l_si
  wire :dff_thread_sel_id_m_q, width: 4
  wire :dff_thread_sel_id_m_si, width: 4
  wire :dff_thread_id_sel_g_q, width: 4
  wire :dff_thread_id_sel_g_si, width: 4
  wire :dff_thread_id_sel_w2_q, width: 4
  wire :dff_thread_id_sel_w2_si, width: 4
  wire :dff_thrid_e_q, width: 2
  wire :dff_thrid_e_si, width: 2
  wire :dff_thrid_m_q, width: 2
  wire :dff_thrid_m_si, width: 2
  wire :dff_thrid_g_q, width: 2
  wire :dff_thrid_g_si, width: 2
  wire :dffr_local_flush_all_w2_si
  wire :dff_htba_rw_d_e_si
  wire :dff_hpstate_rw_d_e_si
  wire :dff_htstate_rw_d_e_si
  wire :dff_hintp_rw_e_si
  wire :dff_htickcmp_rw_d_e_si
  wire :dff_gl_rw_d_e_si
  wire :dff_htba_rw_m_m_si
  wire :dff_hpstate_rw_m_m_si
  wire :dff_htstate_rw_m_m_si
  wire :dff_hintp_rw_m_m_si
  wire :dff_htickcmp_rw_m_m_si
  wire :dff_gl_rw_m_m_si
  wire :dff_gl_rw_m_g_si
  wire :dff_hpstate_rw_m_g_si
  wire :dff_htickcmp_rw_m_g_si
  wire :dff_htba_rw_m_g_si
  wire :dff_hintp_rw_g_si
  wire :dff_htstate_rw_m_g_si
  wire :dff_hpstate_rw_m_w2_si
  wire :dffr_gl_update_sel_w2_q, width: 4
  wire :dffr_gl_update_sel_w2_si, width: 4
  wire :dffr_dnrtry_inst_w2_din, width: 4
  wire :dffr_dnrtry_inst_w2_q, width: 4
  wire :dffr_dnrtry_inst_w2_si, width: 4
  wire :dffr_wsr_inst_w2_si
  wire :dffe_gl_lvl0_update_w2_en
  wire :dffe_gl_lvl0_update_w2_q, width: 2
  wire :dffe_gl_lvl0_update_w2_si, width: 2
  wire :dffe_gl0_q, width: 2
  wire :dffe_gl0_si, width: 2
  wire :dffe_gl_lvl1_update_w2_en
  wire :dffe_gl_lvl1_update_w2_q, width: 2
  wire :dffe_gl_lvl1_update_w2_si, width: 2
  wire :dffe_gl1_q, width: 2
  wire :dffe_gl1_si, width: 2
  wire :dffe_gl_lvl2_update_w2_en
  wire :dffe_gl_lvl2_update_w2_q, width: 2
  wire :dffe_gl_lvl2_update_w2_si, width: 2
  wire :dffe_gl2_q, width: 2
  wire :dffe_gl2_si, width: 2
  wire :dffe_gl_lvl3_update_w2_en
  wire :dffe_gl_lvl3_update_w2_q, width: 2
  wire :dffe_gl_lvl3_update_w2_si, width: 2
  wire :dffe_gl3_q, width: 2
  wire :dffe_gl3_si, width: 2
  wire :dffr_agp_swap_w3_si
  wire :dff_agp_new_w3_q, width: 2
  wire :dff_agp_new_w3_si, width: 2
  wire :dffr_update_hpstate_w2_q, width: 4
  wire :dffr_update_hpstate_w2_si, width: 4
  wire :dffe_hintdis0_en
  wire :dffe_hintdis0_si
  wire :dffe_hintdis1_en
  wire :dffe_hintdis1_si
  wire :dffe_hintdis2_en
  wire :dffe_hintdis2_si
  wire :dffe_hintdis3_en
  wire :dffe_hintdis3_si
  wire :dffr_asi_ctl_m_din, width: 2
  wire :dffr_asi_ctl_m_q, width: 2
  wire :dffr_asi_ctl_m_si, width: 2
  wire :dffr_asi_ctl_g_din, width: 2
  wire :dffr_asi_ctl_g_q, width: 2
  wire :dffr_asi_ctl_g_si, width: 2
  wire :dffr_asi_queue_rw_m_si
  wire :dffr_asi_queue_rw_g_si
  wire :dffr_que_ill_va_g_si
  wire :dffr_asi_inrr_rw_m_si
  wire :dffr_asi_inrr_rw_g_si
  wire :dffr_asi_indr_rw_m_si
  wire :dffr_asi_indr_rw_g_si
  wire :dffr_asi_invr_rw_m_si
  wire :dffr_asi_invr_rw_g_si
  wire :dff_cpu_mondo_head_rw_g_si
  wire :dff_dev_mondo_head_rw_g_si
  wire :dff_resum_err_head_rw_g_si
  wire :dff_nresum_err_head_rw_g_si
  wire :dff_cpu_mondo_tail_rw_g_si
  wire :dff_dev_mondo_tail_rw_g_si
  wire :dff_resum_err_tail_rw_g_si
  wire :dff_nresum_err_tail_rw_g_si
  wire :dffe_cpu_mondo0_head_en
  wire :dffe_cpu_mondo0_head_q, width: 8
  wire :dffe_cpu_mondo0_head_si, width: 8
  wire :dffe_cpu_mondo0_tail_en
  wire :dffe_cpu_mondo0_tail_q, width: 8
  wire :dffe_cpu_mondo0_tail_si, width: 8
  wire :dffe_dev_mondo0_head_en
  wire :dffe_dev_mondo0_head_q, width: 8
  wire :dffe_dev_mondo0_head_si, width: 8
  wire :dffe_dev_mondo0_tail_en
  wire :dffe_dev_mondo0_tail_q, width: 8
  wire :dffe_dev_mondo0_tail_si, width: 8
  wire :dffe_resum_err0_head_en
  wire :dffe_resum_err0_head_q, width: 8
  wire :dffe_resum_err0_head_si, width: 8
  wire :dffe_resum_err0_tail_en
  wire :dffe_resum_err0_tail_q, width: 8
  wire :dffe_resum_err0_tail_si, width: 8
  wire :dffe_nresum_err0_head_en
  wire :dffe_nresum_err0_head_q, width: 8
  wire :dffe_nresum_err0_head_si, width: 8
  wire :dffe_nresum_err0_tail_en
  wire :dffe_nresum_err0_tail_q, width: 8
  wire :dffe_nresum_err0_tail_si, width: 8
  wire :dffe_cpu_mondo1_head_en
  wire :dffe_cpu_mondo1_head_q, width: 8
  wire :dffe_cpu_mondo1_head_si, width: 8
  wire :dffe_cpu_mondo1_tail_en
  wire :dffe_cpu_mondo1_tail_q, width: 8
  wire :dffe_cpu_mondo1_tail_si, width: 8
  wire :dffe_dev_mondo1_head_en
  wire :dffe_dev_mondo1_head_q, width: 8
  wire :dffe_dev_mondo1_head_si, width: 8
  wire :dffe_dev_mondo1_tail_en
  wire :dffe_dev_mondo1_tail_q, width: 8
  wire :dffe_dev_mondo1_tail_si, width: 8
  wire :dffe_resum_err1_head_en
  wire :dffe_resum_err1_head_q, width: 8
  wire :dffe_resum_err1_head_si, width: 8
  wire :dffe_resum_err1_tail_en
  wire :dffe_resum_err1_tail_q, width: 8
  wire :dffe_resum_err1_tail_si, width: 8
  wire :dffe_nresum_err1_head_en
  wire :dffe_nresum_err1_head_q, width: 8
  wire :dffe_nresum_err1_head_si, width: 8
  wire :dffe_nresum_err1_tail_en
  wire :dffe_nresum_err1_tail_q, width: 8
  wire :dffe_nresum_err1_tail_si, width: 8
  wire :dffe_cpu_mondo2_head_en
  wire :dffe_cpu_mondo2_head_q, width: 8
  wire :dffe_cpu_mondo2_head_si, width: 8
  wire :dffe_cpu_mondo2_tail_en
  wire :dffe_cpu_mondo2_tail_q, width: 8
  wire :dffe_cpu_mondo2_tail_si, width: 8
  wire :dffe_dev_mondo2_head_en
  wire :dffe_dev_mondo2_head_q, width: 8
  wire :dffe_dev_mondo2_head_si, width: 8
  wire :dffe_dev_mondo2_tail_en
  wire :dffe_dev_mondo2_tail_q, width: 8
  wire :dffe_dev_mondo2_tail_si, width: 8
  wire :dffe_resum_err2_head_en
  wire :dffe_resum_err2_head_q, width: 8
  wire :dffe_resum_err2_head_si, width: 8
  wire :dffe_resum_err2_tail_en
  wire :dffe_resum_err2_tail_q, width: 8
  wire :dffe_resum_err2_tail_si, width: 8
  wire :dffe_nresum_err2_head_en
  wire :dffe_nresum_err2_head_q, width: 8
  wire :dffe_nresum_err2_head_si, width: 8
  wire :dffe_nresum_err2_tail_en
  wire :dffe_nresum_err2_tail_q, width: 8
  wire :dffe_nresum_err2_tail_si, width: 8
  wire :dffe_cpu_mondo3_head_en
  wire :dffe_cpu_mondo3_head_q, width: 8
  wire :dffe_cpu_mondo3_head_si, width: 8
  wire :dffe_cpu_mondo3_tail_en
  wire :dffe_cpu_mondo3_tail_q, width: 8
  wire :dffe_cpu_mondo3_tail_si, width: 8
  wire :dffe_dev_mondo3_head_en
  wire :dffe_dev_mondo3_head_q, width: 8
  wire :dffe_dev_mondo3_head_si, width: 8
  wire :dffe_dev_mondo3_tail_en
  wire :dffe_dev_mondo3_tail_q, width: 8
  wire :dffe_dev_mondo3_tail_si, width: 8
  wire :dffe_resum_err3_head_en
  wire :dffe_resum_err3_head_q, width: 8
  wire :dffe_resum_err3_head_si, width: 8
  wire :dffe_resum_err3_tail_en
  wire :dffe_resum_err3_tail_q, width: 8
  wire :dffe_resum_err3_tail_si, width: 8
  wire :dffe_nresum_err3_head_en
  wire :dffe_nresum_err3_head_q, width: 8
  wire :dffe_nresum_err3_head_si, width: 8
  wire :dffe_nresum_err3_tail_en
  wire :dffe_nresum_err3_tail_q, width: 8
  wire :dffe_nresum_err3_tail_si, width: 8
  wire :mx_cpu_mondo_head_dout, width: 8
  wire :mx_cpu_mondo_head_sel0
  wire :mx_cpu_mondo_head_sel1
  wire :mx_cpu_mondo_head_sel2
  wire :mx_cpu_mondo_head_sel3
  wire :mx_cpu_mondo_tail_dout, width: 8
  wire :mx_cpu_mondo_tail_sel0
  wire :mx_cpu_mondo_tail_sel1
  wire :mx_cpu_mondo_tail_sel2
  wire :mx_cpu_mondo_tail_sel3
  wire :mx_dev_mondo_head_dout, width: 8
  wire :mx_dev_mondo_head_sel0
  wire :mx_dev_mondo_head_sel1
  wire :mx_dev_mondo_head_sel2
  wire :mx_dev_mondo_head_sel3
  wire :mx_dev_mondo_tail_dout, width: 8
  wire :mx_dev_mondo_tail_sel0
  wire :mx_dev_mondo_tail_sel1
  wire :mx_dev_mondo_tail_sel2
  wire :mx_dev_mondo_tail_sel3
  wire :mx_resum_err_head_dout, width: 8
  wire :mx_resum_err_head_sel0
  wire :mx_resum_err_head_sel1
  wire :mx_resum_err_head_sel2
  wire :mx_resum_err_head_sel3
  wire :mx_resum_err_tail_dout, width: 8
  wire :mx_resum_err_tail_sel0
  wire :mx_resum_err_tail_sel1
  wire :mx_resum_err_tail_sel2
  wire :mx_resum_err_tail_sel3
  wire :mx_nresum_err_head_dout, width: 8
  wire :mx_nresum_err_head_sel0
  wire :mx_nresum_err_head_sel1
  wire :mx_nresum_err_head_sel2
  wire :mx_nresum_err_head_sel3
  wire :mx_nresum_err_tail_dout, width: 8
  wire :mx_nresum_err_tail_sel0
  wire :mx_nresum_err_tail_sel1
  wire :mx_nresum_err_tail_sel2
  wire :mx_nresum_err_tail_sel3
  wire :mx1_asi_queue_rdata_dout, width: 8
  wire :mx1_asi_queue_rdata_sel0
  wire :mx1_asi_queue_rdata_sel1
  wire :mx1_asi_queue_rdata_sel2
  wire :mx1_asi_queue_rdata_sel3
  wire :mx2_asi_queue_rdata_dout, width: 8
  wire :mx2_asi_queue_rdata_sel0
  wire :mx2_asi_queue_rdata_sel1
  wire :mx2_asi_queue_rdata_sel2
  wire :mx2_asi_queue_rdata_sel3
  wire :mx_tlu_asi_queue_rdata_dout, width: 8
  wire :mx_tlu_asi_queue_rdata_sel1
  wire :dffr_asi_scpd_rw_ctls_din, width: 2
  wire :dffr_asi_scpd_rw_ctls_q, width: 2
  wire :dffr_asi_scpd_rw_ctls_si, width: 2
  wire :dff_scpd_addr_va_g_q, width: 3
  wire :dff_scpd_addr_va_g_si, width: 3
  wire :dffr_scpd_ill_va_g_si
  wire :dffr_asi_scpd_rw_vld_g_si
  wire :dffr_asi_ld_addr_vld_g_si
  wire :tlu_hyper_lite_0_0
  wire :tlu_hyper_lite_1_1
  wire :tlu_hyper_lite_2_2
  wire :tlu_hyper_lite_3_3
  wire :thread_sel_id_e_0_0
  wire :thread_sel_id_e_1_1
  wire :thread_sel_id_e_2_2
  wire :thread_sel_id_e_3_3
  wire :tlu_local_thrid_g_0_0
  wire :tlu_local_thrid_g_1_1
  wire :tlu_local_thrid_g_2_2
  wire :tlu_local_thrid_g_3_3
  wire :maxstl_gl_wr_sel_0_0
  wire :maxstl_gl_wr_sel_1_1
  wire :maxstl_gl_wr_sel_2_2
  wire :maxstl_gl_wr_sel_3_3
  wire :maxstl_gl_dnrtry_sel_0_0
  wire :maxstl_gl_dnrtry_sel_1_1
  wire :maxstl_gl_dnrtry_sel_2_2
  wire :maxstl_gl_dnrtry_sel_3_3
  wire :maxgl_gl_wr_sel_0_0
  wire :maxgl_gl_wr_sel_1_1
  wire :maxgl_gl_wr_sel_2_2
  wire :maxgl_gl_wr_sel_3_3
  wire :gl_incr_sel_w2_0_0
  wire :gl_incr_sel_w2_1_1
  wire :gl_incr_sel_w2_2_2
  wire :gl_incr_sel_w2_3_3
  wire :gl_update_sel_g_0_0
  wire :gl_update_sel_g_1_1
  wire :gl_update_sel_g_2_2
  wire :gl_update_sel_g_3_3
  wire :gl_priv_max_sel_w2_0_0
  wire :gl_priv_max_sel_w2_1_1
  wire :gl_priv_max_sel_w2_2_2
  wire :gl_priv_max_sel_w2_3_3
  wire :agp_thrid_w2_0_0
  wire :agp_thrid_w2_1_1
  wire :agp_thrid_w2_2_2
  wire :agp_thrid_w2_3_3
  wire :tlu_hpstate_din_sel0_0_0
  wire :tlu_hpstate_din_sel0_1_1
  wire :update_hpstate_g_0_0
  wire :update_hpstate_g_1_1
  wire :update_hpstate_g_2_2
  wire :update_hpstate_g_3_3
  wire :tlu_update_hpstate_l_w2_0_0
  wire :tlu_update_hpstate_l_w2_1_1
  wire :tlu_update_hpstate_l_w2_2_2
  wire :tlu_update_hpstate_l_w2_3_3
  wire :tlu_hpstate_din_sel1_0_0
  wire :tlu_hpstate_din_sel1_1_1
  wire :tlu_hpstate_din_sel2_0_0
  wire :tlu_hpstate_din_sel2_1_1
  wire :tlu_hpstate_din_sel3_0_0
  wire :tlu_hpstate_din_sel3_1_1
  wire :htickcmp_intdis_en_0_0
  wire :htickcmp_intdis_en_1_1
  wire :htickcmp_intdis_en_2_2
  wire :htickcmp_intdis_en_3_3
  wire :tlu_set_hintp_sel_g_0_0
  wire :tlu_set_hintp_sel_g_1_1
  wire :tlu_set_hintp_sel_g_2_2
  wire :tlu_set_hintp_sel_g_3_3
  wire :tlu_wr_hintp_g_0_0
  wire :tlu_wr_hintp_g_1_1
  wire :tlu_wr_hintp_g_2_2
  wire :tlu_wr_hintp_g_3_3
  wire :tlu_htba_en_l_0_0
  wire :tlu_htba_en_l_1_1
  wire :tlu_htba_en_l_2_2
  wire :tlu_htba_en_l_3_3
  wire :inc_ind_asi_wr_inrr_0_0
  wire :inc_ind_asi_wr_inrr_1_1
  wire :inc_ind_asi_wr_inrr_2_2
  wire :inc_ind_asi_wr_inrr_3_3
  wire :inc_ind_asi_wr_indr_0_0
  wire :inc_ind_asi_wr_indr_1_1
  wire :inc_ind_asi_wr_indr_2_2
  wire :inc_ind_asi_wr_indr_3_3
  wire :inc_ind_asi_rd_invr_0_0
  wire :inc_ind_asi_rd_invr_1_1
  wire :inc_ind_asi_rd_invr_2_2
  wire :inc_ind_asi_rd_invr_3_3
  wire :cpu_mondo_head_rd_g_0_0
  wire :cpu_mondo_head_rd_g_1_1
  wire :cpu_mondo_head_rd_g_2_2
  wire :cpu_mondo_head_rd_g_3_3
  wire :cpu_mondo_head_wr_g_0_0
  wire :cpu_mondo_head_wr_g_1_1
  wire :cpu_mondo_head_wr_g_2_2
  wire :cpu_mondo_head_wr_g_3_3
  wire :cpu_mondo_tail_rd_g_0_0
  wire :cpu_mondo_tail_rd_g_1_1
  wire :cpu_mondo_tail_rd_g_2_2
  wire :cpu_mondo_tail_rd_g_3_3
  wire :cpu_mondo_tail_wr_g_0_0
  wire :cpu_mondo_tail_wr_g_1_1
  wire :cpu_mondo_tail_wr_g_2_2
  wire :cpu_mondo_tail_wr_g_3_3
  wire :dev_mondo_head_rd_g_0_0
  wire :dev_mondo_head_rd_g_1_1
  wire :dev_mondo_head_rd_g_2_2
  wire :dev_mondo_head_rd_g_3_3
  wire :dev_mondo_head_wr_g_0_0
  wire :dev_mondo_head_wr_g_1_1
  wire :dev_mondo_head_wr_g_2_2
  wire :dev_mondo_head_wr_g_3_3
  wire :dev_mondo_tail_rd_g_0_0
  wire :dev_mondo_tail_rd_g_1_1
  wire :dev_mondo_tail_rd_g_2_2
  wire :dev_mondo_tail_rd_g_3_3
  wire :dev_mondo_tail_wr_g_0_0
  wire :dev_mondo_tail_wr_g_1_1
  wire :dev_mondo_tail_wr_g_2_2
  wire :dev_mondo_tail_wr_g_3_3
  wire :resum_err_head_rd_g_0_0
  wire :resum_err_head_rd_g_1_1
  wire :resum_err_head_rd_g_2_2
  wire :resum_err_head_rd_g_3_3
  wire :resum_err_head_wr_g_0_0
  wire :resum_err_head_wr_g_1_1
  wire :resum_err_head_wr_g_2_2
  wire :resum_err_head_wr_g_3_3
  wire :resum_err_tail_rd_g_0_0
  wire :resum_err_tail_rd_g_1_1
  wire :resum_err_tail_rd_g_2_2
  wire :resum_err_tail_rd_g_3_3
  wire :resum_err_tail_wr_g_0_0
  wire :resum_err_tail_wr_g_1_1
  wire :resum_err_tail_wr_g_2_2
  wire :resum_err_tail_wr_g_3_3
  wire :nresum_err_head_rd_g_0_0
  wire :nresum_err_head_rd_g_1_1
  wire :nresum_err_head_rd_g_2_2
  wire :nresum_err_head_rd_g_3_3
  wire :nresum_err_head_wr_g_0_0
  wire :nresum_err_head_wr_g_1_1
  wire :nresum_err_head_wr_g_2_2
  wire :nresum_err_head_wr_g_3_3
  wire :nresum_err_tail_rd_g_0_0
  wire :nresum_err_tail_rd_g_1_1
  wire :nresum_err_tail_rd_g_2_2
  wire :nresum_err_tail_rd_g_3_3
  wire :nresum_err_tail_wr_g_0_0
  wire :nresum_err_tail_wr_g_1_1
  wire :nresum_err_tail_wr_g_2_2
  wire :nresum_err_tail_wr_g_3_3
  wire :asi_qrdata_mx1_sel_0_0
  wire :asi_qrdata_mx2_sel_0_0
  wire :tlu_cpu_mondo_cmp_0_0
  wire :tlu_cpu_mondo_cmp_1_1
  wire :tlu_cpu_mondo_cmp_2_2
  wire :tlu_cpu_mondo_cmp_3_3
  wire :tlu_dev_mondo_cmp_0_0
  wire :tlu_dev_mondo_cmp_1_1
  wire :tlu_dev_mondo_cmp_2_2
  wire :tlu_dev_mondo_cmp_3_3
  wire :tlu_resum_err_cmp_0_0
  wire :tlu_resum_err_cmp_1_1
  wire :tlu_resum_err_cmp_2_2
  wire :tlu_resum_err_cmp_3_3

  instance :dffrl_local_rst_l, DffrlAsync, SIZE: 1
  port :grst_l => [:dffrl_local_rst_l, :din]
  port :clk => [:dffrl_local_rst_l, :clk]
  port :arst_l => [:dffrl_local_rst_l, :rst_l]
  port [:dffrl_local_rst_l, :q] => :local_rst_l
  port :se => [:dffrl_local_rst_l, :se]
  port :dffrl_local_rst_l_si => [:dffrl_local_rst_l, :si]

  instance :dff_thread_sel_id_m, DffS73, SIZE: 4
  port :thread_sel_id_e => [:dff_thread_sel_id_m, :din]
  port :clk => [:dff_thread_sel_id_m, :clk]
  port [:dff_thread_sel_id_m, :q] => :dff_thread_sel_id_m_q
  port :se => [:dff_thread_sel_id_m, :se]
  port :dff_thread_sel_id_m_si => [:dff_thread_sel_id_m, :si]

  instance :dff_thread_id_sel_g, DffS73, SIZE: 4
  port :thread_sel_id_m => [:dff_thread_id_sel_g, :din]
  port :clk => [:dff_thread_id_sel_g, :clk]
  port [:dff_thread_id_sel_g, :q] => :dff_thread_id_sel_g_q
  port :se => [:dff_thread_id_sel_g, :se]
  port :dff_thread_id_sel_g_si => [:dff_thread_id_sel_g, :si]

  instance :dff_thread_id_sel_w2, DffS73, SIZE: 4
  port :thread_sel_id_g => [:dff_thread_id_sel_w2, :din]
  port :clk => [:dff_thread_id_sel_w2, :clk]
  port [:dff_thread_id_sel_w2, :q] => :dff_thread_id_sel_w2_q
  port :se => [:dff_thread_id_sel_w2, :se]
  port :dff_thread_id_sel_w2_si => [:dff_thread_id_sel_w2, :si]

  instance :dff_thrid_e, DffS76, SIZE: 2
  port :ifu_tlu_thrid_d => [:dff_thrid_e, :din]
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

  instance :dffr_local_flush_all_w2, DffrS246, SIZE: 1
  port :local_flush_all_w => [:dffr_local_flush_all_w2, :din]
  port :clk => [:dffr_local_flush_all_w2, :clk]
  port :local_rst => [:dffr_local_flush_all_w2, :rst]
  port [:dffr_local_flush_all_w2, :q] => :local_flush_all_w2
  port :se => [:dffr_local_flush_all_w2, :se]
  port :dffr_local_flush_all_w2_si => [:dffr_local_flush_all_w2, :si]

  instance :dff_htba_rw_d_e, DffS0, SIZE: 1
  port :htba_rw_d => [:dff_htba_rw_d_e, :din]
  port :clk => [:dff_htba_rw_d_e, :clk]
  port [:dff_htba_rw_d_e, :q] => :htba_rw_e
  port :se => [:dff_htba_rw_d_e, :se]
  port :dff_htba_rw_d_e_si => [:dff_htba_rw_d_e, :si]

  instance :dff_hpstate_rw_d_e, DffS0, SIZE: 1
  port :hpstate_rw_d => [:dff_hpstate_rw_d_e, :din]
  port :clk => [:dff_hpstate_rw_d_e, :clk]
  port [:dff_hpstate_rw_d_e, :q] => :hpstate_rw_e
  port :se => [:dff_hpstate_rw_d_e, :se]
  port :dff_hpstate_rw_d_e_si => [:dff_hpstate_rw_d_e, :si]

  instance :dff_htstate_rw_d_e, DffS0, SIZE: 1
  port :htstate_rw_d => [:dff_htstate_rw_d_e, :din]
  port :clk => [:dff_htstate_rw_d_e, :clk]
  port [:dff_htstate_rw_d_e, :q] => :htstate_rw_e
  port :se => [:dff_htstate_rw_d_e, :se]
  port :dff_htstate_rw_d_e_si => [:dff_htstate_rw_d_e, :si]

  instance :dff_hintp_rw_e, DffS0, SIZE: 1
  port :hintp_rw_d => [:dff_hintp_rw_e, :din]
  port :clk => [:dff_hintp_rw_e, :clk]
  port [:dff_hintp_rw_e, :q] => :hintp_rw_e
  port :se => [:dff_hintp_rw_e, :se]
  port :dff_hintp_rw_e_si => [:dff_hintp_rw_e, :si]

  instance :dff_htickcmp_rw_d_e, DffS0, SIZE: 1
  port :htickcmp_rw_d => [:dff_htickcmp_rw_d_e, :din]
  port :clk => [:dff_htickcmp_rw_d_e, :clk]
  port [:dff_htickcmp_rw_d_e, :q] => :htickcmp_rw_e
  port :se => [:dff_htickcmp_rw_d_e, :se]
  port :dff_htickcmp_rw_d_e_si => [:dff_htickcmp_rw_d_e, :si]

  instance :dff_gl_rw_d_e, DffS0, SIZE: 1
  port :gl_rw_d => [:dff_gl_rw_d_e, :din]
  port :clk => [:dff_gl_rw_d_e, :clk]
  port [:dff_gl_rw_d_e, :q] => :gl_rw_e
  port :se => [:dff_gl_rw_d_e, :se]
  port :dff_gl_rw_d_e_si => [:dff_gl_rw_d_e, :si]

  instance :dff_htba_rw_m_m, DffS0, SIZE: 1
  port :htba_rw_e => [:dff_htba_rw_m_m, :din]
  port :clk => [:dff_htba_rw_m_m, :clk]
  port [:dff_htba_rw_m_m, :q] => :htba_rw_m
  port :se => [:dff_htba_rw_m_m, :se]
  port :dff_htba_rw_m_m_si => [:dff_htba_rw_m_m, :si]

  instance :dff_hpstate_rw_m_m, DffS0, SIZE: 1
  port :hpstate_rw_e => [:dff_hpstate_rw_m_m, :din]
  port :clk => [:dff_hpstate_rw_m_m, :clk]
  port [:dff_hpstate_rw_m_m, :q] => :hpstate_rw_m
  port :se => [:dff_hpstate_rw_m_m, :se]
  port :dff_hpstate_rw_m_m_si => [:dff_hpstate_rw_m_m, :si]

  instance :dff_htstate_rw_m_m, DffS0, SIZE: 1
  port :htstate_rw_e => [:dff_htstate_rw_m_m, :din]
  port :clk => [:dff_htstate_rw_m_m, :clk]
  port [:dff_htstate_rw_m_m, :q] => :htstate_rw_m
  port :se => [:dff_htstate_rw_m_m, :se]
  port :dff_htstate_rw_m_m_si => [:dff_htstate_rw_m_m, :si]

  instance :dff_hintp_rw_m_m, DffS0, SIZE: 1
  port :hintp_rw_e => [:dff_hintp_rw_m_m, :din]
  port :clk => [:dff_hintp_rw_m_m, :clk]
  port [:dff_hintp_rw_m_m, :q] => :hintp_rw_m
  port :se => [:dff_hintp_rw_m_m, :se]
  port :dff_hintp_rw_m_m_si => [:dff_hintp_rw_m_m, :si]

  instance :dff_htickcmp_rw_m_m, DffS0, SIZE: 1
  port :htickcmp_rw_e => [:dff_htickcmp_rw_m_m, :din]
  port :clk => [:dff_htickcmp_rw_m_m, :clk]
  port [:dff_htickcmp_rw_m_m, :q] => :htickcmp_rw_m
  port :se => [:dff_htickcmp_rw_m_m, :se]
  port :dff_htickcmp_rw_m_m_si => [:dff_htickcmp_rw_m_m, :si]

  instance :dff_gl_rw_m_m, DffS0, SIZE: 1
  port :gl_rw_e => [:dff_gl_rw_m_m, :din]
  port :clk => [:dff_gl_rw_m_m, :clk]
  port [:dff_gl_rw_m_m, :q] => :gl_rw_m
  port :se => [:dff_gl_rw_m_m, :se]
  port :dff_gl_rw_m_m_si => [:dff_gl_rw_m_m, :si]

  instance :dff_gl_rw_m_g, DffS0, SIZE: 1
  port :gl_rw_m => [:dff_gl_rw_m_g, :din]
  port :clk => [:dff_gl_rw_m_g, :clk]
  port [:dff_gl_rw_m_g, :q] => :gl_rw_g
  port :se => [:dff_gl_rw_m_g, :se]
  port :dff_gl_rw_m_g_si => [:dff_gl_rw_m_g, :si]

  instance :dff_hpstate_rw_m_g, DffS0, SIZE: 1
  port :hpstate_rw_m => [:dff_hpstate_rw_m_g, :din]
  port :clk => [:dff_hpstate_rw_m_g, :clk]
  port [:dff_hpstate_rw_m_g, :q] => :hpstate_rw_g
  port :se => [:dff_hpstate_rw_m_g, :se]
  port :dff_hpstate_rw_m_g_si => [:dff_hpstate_rw_m_g, :si]

  instance :dff_htickcmp_rw_m_g, DffS0, SIZE: 1
  port :htickcmp_rw_m => [:dff_htickcmp_rw_m_g, :din]
  port :clk => [:dff_htickcmp_rw_m_g, :clk]
  port [:dff_htickcmp_rw_m_g, :q] => :htickcmp_rw_g
  port :se => [:dff_htickcmp_rw_m_g, :se]
  port :dff_htickcmp_rw_m_g_si => [:dff_htickcmp_rw_m_g, :si]

  instance :dff_htba_rw_m_g, DffS0, SIZE: 1
  port :htba_rw_m => [:dff_htba_rw_m_g, :din]
  port :clk => [:dff_htba_rw_m_g, :clk]
  port [:dff_htba_rw_m_g, :q] => :htba_rw_g
  port :se => [:dff_htba_rw_m_g, :se]
  port :dff_htba_rw_m_g_si => [:dff_htba_rw_m_g, :si]

  instance :dff_hintp_rw_g, DffS0, SIZE: 1
  port :hintp_rw_m => [:dff_hintp_rw_g, :din]
  port :clk => [:dff_hintp_rw_g, :clk]
  port [:dff_hintp_rw_g, :q] => :hintp_rw_g
  port :se => [:dff_hintp_rw_g, :se]
  port :dff_hintp_rw_g_si => [:dff_hintp_rw_g, :si]

  instance :dff_htstate_rw_m_g, DffS0, SIZE: 1
  port :htstate_rw_m => [:dff_htstate_rw_m_g, :din]
  port :clk => [:dff_htstate_rw_m_g, :clk]
  port [:dff_htstate_rw_m_g, :q] => :htstate_rw_g
  port :se => [:dff_htstate_rw_m_g, :se]
  port :dff_htstate_rw_m_g_si => [:dff_htstate_rw_m_g, :si]

  instance :dff_hpstate_rw_m_w2, DffS0, SIZE: 1
  port :hpstate_rw_g => [:dff_hpstate_rw_m_w2, :din]
  port :clk => [:dff_hpstate_rw_m_w2, :clk]
  port [:dff_hpstate_rw_m_w2, :q] => :hpstate_rw_w2
  port :se => [:dff_hpstate_rw_m_w2, :se]
  port :dff_hpstate_rw_m_w2_si => [:dff_hpstate_rw_m_w2, :si]

  instance :dffr_gl_update_sel_w2, DffrS247, SIZE: 4
  port :gl_update_sel_g => [:dffr_gl_update_sel_w2, :din]
  port :clk => [:dffr_gl_update_sel_w2, :clk]
  port :local_rst => [:dffr_gl_update_sel_w2, :rst]
  port [:dffr_gl_update_sel_w2, :q] => :dffr_gl_update_sel_w2_q
  port :se => [:dffr_gl_update_sel_w2, :se]
  port :dffr_gl_update_sel_w2_si => [:dffr_gl_update_sel_w2, :si]

  instance :dffr_dnrtry_inst_w2, DffrS247, SIZE: 4
  port :dffr_dnrtry_inst_w2_din => [:dffr_dnrtry_inst_w2, :din]
  port :clk => [:dffr_dnrtry_inst_w2, :clk]
  port :local_rst => [:dffr_dnrtry_inst_w2, :rst]
  port [:dffr_dnrtry_inst_w2, :q] => :dffr_dnrtry_inst_w2_q
  port :se => [:dffr_dnrtry_inst_w2, :se]
  port :dffr_dnrtry_inst_w2_si => [:dffr_dnrtry_inst_w2, :si]

  instance :dffr_wsr_inst_w2, DffrS246, SIZE: 1
  port :wsr_inst_g => [:dffr_wsr_inst_w2, :din]
  port :clk => [:dffr_wsr_inst_w2, :clk]
  port :local_rst => [:dffr_wsr_inst_w2, :rst]
  port [:dffr_wsr_inst_w2, :q] => :wsr_inst_w2
  port :se => [:dffr_wsr_inst_w2, :se]
  port :dffr_wsr_inst_w2_si => [:dffr_wsr_inst_w2, :si]

  instance :dffe_gl_lvl0_update_w2, DffeS166, SIZE: 2
  port :gl_lvl0_update_g => [:dffe_gl_lvl0_update_w2, :din]
  port :dffe_gl_lvl0_update_w2_en => [:dffe_gl_lvl0_update_w2, :en]
  port :clk => [:dffe_gl_lvl0_update_w2, :clk]
  port [:dffe_gl_lvl0_update_w2, :q] => :dffe_gl_lvl0_update_w2_q
  port :se => [:dffe_gl_lvl0_update_w2, :se]
  port :dffe_gl_lvl0_update_w2_si => [:dffe_gl_lvl0_update_w2, :si]

  instance :dffe_gl0, DffS76, SIZE: 2
  port :gl_lvl0_or_rst_or_new => [:dffe_gl0, :din]
  port :clk => [:dffe_gl0, :clk]
  port [:dffe_gl0, :q] => :dffe_gl0_q
  port :se => [:dffe_gl0, :se]
  port :dffe_gl0_si => [:dffe_gl0, :si]

  instance :dffe_gl_lvl1_update_w2, DffeS166, SIZE: 2
  port :gl_lvl1_update_g => [:dffe_gl_lvl1_update_w2, :din]
  port :dffe_gl_lvl1_update_w2_en => [:dffe_gl_lvl1_update_w2, :en]
  port :clk => [:dffe_gl_lvl1_update_w2, :clk]
  port [:dffe_gl_lvl1_update_w2, :q] => :dffe_gl_lvl1_update_w2_q
  port :se => [:dffe_gl_lvl1_update_w2, :se]
  port :dffe_gl_lvl1_update_w2_si => [:dffe_gl_lvl1_update_w2, :si]

  instance :dffe_gl1, DffS76, SIZE: 2
  port :gl_lvl1_or_rst_or_new => [:dffe_gl1, :din]
  port :clk => [:dffe_gl1, :clk]
  port [:dffe_gl1, :q] => :dffe_gl1_q
  port :se => [:dffe_gl1, :se]
  port :dffe_gl1_si => [:dffe_gl1, :si]

  instance :dffe_gl_lvl2_update_w2, DffeS166, SIZE: 2
  port :gl_lvl2_update_g => [:dffe_gl_lvl2_update_w2, :din]
  port :dffe_gl_lvl2_update_w2_en => [:dffe_gl_lvl2_update_w2, :en]
  port :clk => [:dffe_gl_lvl2_update_w2, :clk]
  port [:dffe_gl_lvl2_update_w2, :q] => :dffe_gl_lvl2_update_w2_q
  port :se => [:dffe_gl_lvl2_update_w2, :se]
  port :dffe_gl_lvl2_update_w2_si => [:dffe_gl_lvl2_update_w2, :si]

  instance :dffe_gl2, DffS76, SIZE: 2
  port :gl_lvl2_or_rst_or_new => [:dffe_gl2, :din]
  port :clk => [:dffe_gl2, :clk]
  port [:dffe_gl2, :q] => :dffe_gl2_q
  port :se => [:dffe_gl2, :se]
  port :dffe_gl2_si => [:dffe_gl2, :si]

  instance :dffe_gl_lvl3_update_w2, DffeS166, SIZE: 2
  port :gl_lvl3_update_g => [:dffe_gl_lvl3_update_w2, :din]
  port :dffe_gl_lvl3_update_w2_en => [:dffe_gl_lvl3_update_w2, :en]
  port :clk => [:dffe_gl_lvl3_update_w2, :clk]
  port [:dffe_gl_lvl3_update_w2, :q] => :dffe_gl_lvl3_update_w2_q
  port :se => [:dffe_gl_lvl3_update_w2, :se]
  port :dffe_gl_lvl3_update_w2_si => [:dffe_gl_lvl3_update_w2, :si]

  instance :dffe_gl3, DffS76, SIZE: 2
  port :gl_lvl3_or_rst_or_new => [:dffe_gl3, :din]
  port :clk => [:dffe_gl3, :clk]
  port [:dffe_gl3, :q] => :dffe_gl3_q
  port :se => [:dffe_gl3, :se]
  port :dffe_gl3_si => [:dffe_gl3, :si]

  instance :dffr_agp_swap_w3, DffrS246, SIZE: 1
  port :agp_swap_w2 => [:dffr_agp_swap_w3, :din]
  port :clk => [:dffr_agp_swap_w3, :clk]
  port :local_rst => [:dffr_agp_swap_w3, :rst]
  port [:dffr_agp_swap_w3, :q] => :agp_swap_w3
  port :se => [:dffr_agp_swap_w3, :se]
  port :dffr_agp_swap_w3_si => [:dffr_agp_swap_w3, :si]

  instance :dff_agp_new_w3, DffS76, SIZE: 2
  port :agp_new_w2 => [:dff_agp_new_w3, :din]
  port :clk => [:dff_agp_new_w3, :clk]
  port [:dff_agp_new_w3, :q] => :dff_agp_new_w3_q
  port :se => [:dff_agp_new_w3, :se]
  port :dff_agp_new_w3_si => [:dff_agp_new_w3, :si]

  instance :dffr_update_hpstate_w2, DffrS247, SIZE: 4
  port :update_hpstate_g => [:dffr_update_hpstate_w2, :din]
  port :clk => [:dffr_update_hpstate_w2, :clk]
  port :local_rst => [:dffr_update_hpstate_w2, :rst]
  port [:dffr_update_hpstate_w2, :q] => :dffr_update_hpstate_w2_q
  port :se => [:dffr_update_hpstate_w2, :se]
  port :dffr_update_hpstate_w2_si => [:dffr_update_hpstate_w2, :si]

  instance :dffe_hintdis0, DffeS113, SIZE: 1
  port :tlu_tick_ctl_din => [:dffe_hintdis0, :din]
  port :dffe_hintdis0_en => [:dffe_hintdis0, :en]
  port :clk => [:dffe_hintdis0, :clk]
  port [:dffe_hintdis0, :q] => :htick_intdis0
  port :se => [:dffe_hintdis0, :se]
  port :dffe_hintdis0_si => [:dffe_hintdis0, :si]

  instance :dffe_hintdis1, DffeS113, SIZE: 1
  port :tlu_tick_ctl_din => [:dffe_hintdis1, :din]
  port :dffe_hintdis1_en => [:dffe_hintdis1, :en]
  port :clk => [:dffe_hintdis1, :clk]
  port [:dffe_hintdis1, :q] => :htick_intdis1
  port :se => [:dffe_hintdis1, :se]
  port :dffe_hintdis1_si => [:dffe_hintdis1, :si]

  instance :dffe_hintdis2, DffeS113, SIZE: 1
  port :tlu_tick_ctl_din => [:dffe_hintdis2, :din]
  port :dffe_hintdis2_en => [:dffe_hintdis2, :en]
  port :clk => [:dffe_hintdis2, :clk]
  port [:dffe_hintdis2, :q] => :htick_intdis2
  port :se => [:dffe_hintdis2, :se]
  port :dffe_hintdis2_si => [:dffe_hintdis2, :si]

  instance :dffe_hintdis3, DffeS113, SIZE: 1
  port :tlu_tick_ctl_din => [:dffe_hintdis3, :din]
  port :dffe_hintdis3_en => [:dffe_hintdis3, :en]
  port :clk => [:dffe_hintdis3, :clk]
  port [:dffe_hintdis3, :q] => :htick_intdis3
  port :se => [:dffe_hintdis3, :se]
  port :dffe_hintdis3_si => [:dffe_hintdis3, :si]

  instance :dffr_asi_ctl_m, DffrS353, SIZE: 2
  port :dffr_asi_ctl_m_din => [:dffr_asi_ctl_m, :din]
  port :clk => [:dffr_asi_ctl_m, :clk]
  port :local_rst => [:dffr_asi_ctl_m, :rst]
  port [:dffr_asi_ctl_m, :q] => :dffr_asi_ctl_m_q
  port :se => [:dffr_asi_ctl_m, :se]
  port :dffr_asi_ctl_m_si => [:dffr_asi_ctl_m, :si]

  instance :dffr_asi_ctl_g, DffrS353, SIZE: 2
  port :dffr_asi_ctl_g_din => [:dffr_asi_ctl_g, :din]
  port :clk => [:dffr_asi_ctl_g, :clk]
  port :local_rst => [:dffr_asi_ctl_g, :rst]
  port [:dffr_asi_ctl_g, :q] => :dffr_asi_ctl_g_q
  port :se => [:dffr_asi_ctl_g, :se]
  port :dffr_asi_ctl_g_si => [:dffr_asi_ctl_g, :si]

  instance :dffr_asi_queue_rw_m, DffrS246, SIZE: 1
  port :asi_queue_rw_e => [:dffr_asi_queue_rw_m, :din]
  port :clk => [:dffr_asi_queue_rw_m, :clk]
  port :local_rst => [:dffr_asi_queue_rw_m, :rst]
  port [:dffr_asi_queue_rw_m, :q] => :asi_queue_rw_m
  port :se => [:dffr_asi_queue_rw_m, :se]
  port :dffr_asi_queue_rw_m_si => [:dffr_asi_queue_rw_m, :si]

  instance :dffr_asi_queue_rw_g, DffrS246, SIZE: 1
  port :asi_queue_rw_m => [:dffr_asi_queue_rw_g, :din]
  port :clk => [:dffr_asi_queue_rw_g, :clk]
  port :local_rst => [:dffr_asi_queue_rw_g, :rst]
  port [:dffr_asi_queue_rw_g, :q] => :asi_queue_rw_g
  port :se => [:dffr_asi_queue_rw_g, :se]
  port :dffr_asi_queue_rw_g_si => [:dffr_asi_queue_rw_g, :si]

  instance :dffr_que_ill_va_g, DffrS246, SIZE: 1
  port :que_ill_va_m => [:dffr_que_ill_va_g, :din]
  port :clk => [:dffr_que_ill_va_g, :clk]
  port :local_rst => [:dffr_que_ill_va_g, :rst]
  port [:dffr_que_ill_va_g, :q] => :que_ill_va_g
  port :se => [:dffr_que_ill_va_g, :se]
  port :dffr_que_ill_va_g_si => [:dffr_que_ill_va_g, :si]

  instance :dffr_asi_inrr_rw_m, DffrS246, SIZE: 1
  port :asi_inrr_rw_e => [:dffr_asi_inrr_rw_m, :din]
  port :clk => [:dffr_asi_inrr_rw_m, :clk]
  port :local_rst => [:dffr_asi_inrr_rw_m, :rst]
  port [:dffr_asi_inrr_rw_m, :q] => :asi_inrr_rw_m
  port :se => [:dffr_asi_inrr_rw_m, :se]
  port :dffr_asi_inrr_rw_m_si => [:dffr_asi_inrr_rw_m, :si]

  instance :dffr_asi_inrr_rw_g, DffrS246, SIZE: 1
  port :asi_inrr_rw_m => [:dffr_asi_inrr_rw_g, :din]
  port :clk => [:dffr_asi_inrr_rw_g, :clk]
  port :local_rst => [:dffr_asi_inrr_rw_g, :rst]
  port [:dffr_asi_inrr_rw_g, :q] => :asi_inrr_rw_g
  port :se => [:dffr_asi_inrr_rw_g, :se]
  port :dffr_asi_inrr_rw_g_si => [:dffr_asi_inrr_rw_g, :si]

  instance :dffr_asi_indr_rw_m, DffrS246, SIZE: 1
  port :asi_indr_rw_e => [:dffr_asi_indr_rw_m, :din]
  port :clk => [:dffr_asi_indr_rw_m, :clk]
  port :local_rst => [:dffr_asi_indr_rw_m, :rst]
  port [:dffr_asi_indr_rw_m, :q] => :asi_indr_rw_m
  port :se => [:dffr_asi_indr_rw_m, :se]
  port :dffr_asi_indr_rw_m_si => [:dffr_asi_indr_rw_m, :si]

  instance :dffr_asi_indr_rw_g, DffrS246, SIZE: 1
  port :asi_indr_rw_m => [:dffr_asi_indr_rw_g, :din]
  port :clk => [:dffr_asi_indr_rw_g, :clk]
  port :local_rst => [:dffr_asi_indr_rw_g, :rst]
  port [:dffr_asi_indr_rw_g, :q] => :asi_indr_rw_g
  port :se => [:dffr_asi_indr_rw_g, :se]
  port :dffr_asi_indr_rw_g_si => [:dffr_asi_indr_rw_g, :si]

  instance :dffr_asi_invr_rw_m, DffrS246, SIZE: 1
  port :asi_invr_rw_e => [:dffr_asi_invr_rw_m, :din]
  port :clk => [:dffr_asi_invr_rw_m, :clk]
  port :local_rst => [:dffr_asi_invr_rw_m, :rst]
  port [:dffr_asi_invr_rw_m, :q] => :asi_invr_rw_m
  port :se => [:dffr_asi_invr_rw_m, :se]
  port :dffr_asi_invr_rw_m_si => [:dffr_asi_invr_rw_m, :si]

  instance :dffr_asi_invr_rw_g, DffrS246, SIZE: 1
  port :asi_invr_rw_m => [:dffr_asi_invr_rw_g, :din]
  port :clk => [:dffr_asi_invr_rw_g, :clk]
  port :local_rst => [:dffr_asi_invr_rw_g, :rst]
  port [:dffr_asi_invr_rw_g, :q] => :asi_invr_rw_g
  port :se => [:dffr_asi_invr_rw_g, :se]
  port :dffr_asi_invr_rw_g_si => [:dffr_asi_invr_rw_g, :si]

  instance :dff_cpu_mondo_head_rw_g, DffS0, SIZE: 1
  port :cpu_mondo_head_rw_m => [:dff_cpu_mondo_head_rw_g, :din]
  port :clk => [:dff_cpu_mondo_head_rw_g, :clk]
  port [:dff_cpu_mondo_head_rw_g, :q] => :cpu_mondo_head_rw_g
  port :se => [:dff_cpu_mondo_head_rw_g, :se]
  port :dff_cpu_mondo_head_rw_g_si => [:dff_cpu_mondo_head_rw_g, :si]

  instance :dff_dev_mondo_head_rw_g, DffS0, SIZE: 1
  port :dev_mondo_head_rw_m => [:dff_dev_mondo_head_rw_g, :din]
  port :clk => [:dff_dev_mondo_head_rw_g, :clk]
  port [:dff_dev_mondo_head_rw_g, :q] => :dev_mondo_head_rw_g
  port :se => [:dff_dev_mondo_head_rw_g, :se]
  port :dff_dev_mondo_head_rw_g_si => [:dff_dev_mondo_head_rw_g, :si]

  instance :dff_resum_err_head_rw_g, DffS0, SIZE: 1
  port :resum_err_head_rw_m => [:dff_resum_err_head_rw_g, :din]
  port :clk => [:dff_resum_err_head_rw_g, :clk]
  port [:dff_resum_err_head_rw_g, :q] => :resum_err_head_rw_g
  port :se => [:dff_resum_err_head_rw_g, :se]
  port :dff_resum_err_head_rw_g_si => [:dff_resum_err_head_rw_g, :si]

  instance :dff_nresum_err_head_rw_g, DffS0, SIZE: 1
  port :nresum_err_head_rw_m => [:dff_nresum_err_head_rw_g, :din]
  port :clk => [:dff_nresum_err_head_rw_g, :clk]
  port [:dff_nresum_err_head_rw_g, :q] => :nresum_err_head_rw_g
  port :se => [:dff_nresum_err_head_rw_g, :se]
  port :dff_nresum_err_head_rw_g_si => [:dff_nresum_err_head_rw_g, :si]

  instance :dff_cpu_mondo_tail_rw_g, DffS0, SIZE: 1
  port :cpu_mondo_tail_rw_m => [:dff_cpu_mondo_tail_rw_g, :din]
  port :clk => [:dff_cpu_mondo_tail_rw_g, :clk]
  port [:dff_cpu_mondo_tail_rw_g, :q] => :cpu_mondo_tail_rw_g
  port :se => [:dff_cpu_mondo_tail_rw_g, :se]
  port :dff_cpu_mondo_tail_rw_g_si => [:dff_cpu_mondo_tail_rw_g, :si]

  instance :dff_dev_mondo_tail_rw_g, DffS0, SIZE: 1
  port :dev_mondo_tail_rw_m => [:dff_dev_mondo_tail_rw_g, :din]
  port :clk => [:dff_dev_mondo_tail_rw_g, :clk]
  port [:dff_dev_mondo_tail_rw_g, :q] => :dev_mondo_tail_rw_g
  port :se => [:dff_dev_mondo_tail_rw_g, :se]
  port :dff_dev_mondo_tail_rw_g_si => [:dff_dev_mondo_tail_rw_g, :si]

  instance :dff_resum_err_tail_rw_g, DffS0, SIZE: 1
  port :resum_err_tail_rw_m => [:dff_resum_err_tail_rw_g, :din]
  port :clk => [:dff_resum_err_tail_rw_g, :clk]
  port [:dff_resum_err_tail_rw_g, :q] => :resum_err_tail_rw_g
  port :se => [:dff_resum_err_tail_rw_g, :se]
  port :dff_resum_err_tail_rw_g_si => [:dff_resum_err_tail_rw_g, :si]

  instance :dff_nresum_err_tail_rw_g, DffS0, SIZE: 1
  port :nresum_err_tail_rw_m => [:dff_nresum_err_tail_rw_g, :din]
  port :clk => [:dff_nresum_err_tail_rw_g, :clk]
  port [:dff_nresum_err_tail_rw_g, :q] => :nresum_err_tail_rw_g
  port :se => [:dff_nresum_err_tail_rw_g, :se]
  port :dff_nresum_err_tail_rw_g_si => [:dff_nresum_err_tail_rw_g, :si]

  instance :dffe_cpu_mondo0_head, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_cpu_mondo0_head, :din]
  port :dffe_cpu_mondo0_head_en => [:dffe_cpu_mondo0_head, :en]
  port :clk => [:dffe_cpu_mondo0_head, :clk]
  port [:dffe_cpu_mondo0_head, :q] => :dffe_cpu_mondo0_head_q
  port :se => [:dffe_cpu_mondo0_head, :se]
  port :dffe_cpu_mondo0_head_si => [:dffe_cpu_mondo0_head, :si]

  instance :dffe_cpu_mondo0_tail, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_cpu_mondo0_tail, :din]
  port :dffe_cpu_mondo0_tail_en => [:dffe_cpu_mondo0_tail, :en]
  port :clk => [:dffe_cpu_mondo0_tail, :clk]
  port [:dffe_cpu_mondo0_tail, :q] => :dffe_cpu_mondo0_tail_q
  port :se => [:dffe_cpu_mondo0_tail, :se]
  port :dffe_cpu_mondo0_tail_si => [:dffe_cpu_mondo0_tail, :si]

  instance :dffe_dev_mondo0_head, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_dev_mondo0_head, :din]
  port :dffe_dev_mondo0_head_en => [:dffe_dev_mondo0_head, :en]
  port :clk => [:dffe_dev_mondo0_head, :clk]
  port [:dffe_dev_mondo0_head, :q] => :dffe_dev_mondo0_head_q
  port :se => [:dffe_dev_mondo0_head, :se]
  port :dffe_dev_mondo0_head_si => [:dffe_dev_mondo0_head, :si]

  instance :dffe_dev_mondo0_tail, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_dev_mondo0_tail, :din]
  port :dffe_dev_mondo0_tail_en => [:dffe_dev_mondo0_tail, :en]
  port :clk => [:dffe_dev_mondo0_tail, :clk]
  port [:dffe_dev_mondo0_tail, :q] => :dffe_dev_mondo0_tail_q
  port :se => [:dffe_dev_mondo0_tail, :se]
  port :dffe_dev_mondo0_tail_si => [:dffe_dev_mondo0_tail, :si]

  instance :dffe_resum_err0_head, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_resum_err0_head, :din]
  port :dffe_resum_err0_head_en => [:dffe_resum_err0_head, :en]
  port :clk => [:dffe_resum_err0_head, :clk]
  port [:dffe_resum_err0_head, :q] => :dffe_resum_err0_head_q
  port :se => [:dffe_resum_err0_head, :se]
  port :dffe_resum_err0_head_si => [:dffe_resum_err0_head, :si]

  instance :dffe_resum_err0_tail, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_resum_err0_tail, :din]
  port :dffe_resum_err0_tail_en => [:dffe_resum_err0_tail, :en]
  port :clk => [:dffe_resum_err0_tail, :clk]
  port [:dffe_resum_err0_tail, :q] => :dffe_resum_err0_tail_q
  port :se => [:dffe_resum_err0_tail, :se]
  port :dffe_resum_err0_tail_si => [:dffe_resum_err0_tail, :si]

  instance :dffe_nresum_err0_head, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_nresum_err0_head, :din]
  port :dffe_nresum_err0_head_en => [:dffe_nresum_err0_head, :en]
  port :clk => [:dffe_nresum_err0_head, :clk]
  port [:dffe_nresum_err0_head, :q] => :dffe_nresum_err0_head_q
  port :se => [:dffe_nresum_err0_head, :se]
  port :dffe_nresum_err0_head_si => [:dffe_nresum_err0_head, :si]

  instance :dffe_nresum_err0_tail, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_nresum_err0_tail, :din]
  port :dffe_nresum_err0_tail_en => [:dffe_nresum_err0_tail, :en]
  port :clk => [:dffe_nresum_err0_tail, :clk]
  port [:dffe_nresum_err0_tail, :q] => :dffe_nresum_err0_tail_q
  port :se => [:dffe_nresum_err0_tail, :se]
  port :dffe_nresum_err0_tail_si => [:dffe_nresum_err0_tail, :si]

  instance :dffe_cpu_mondo1_head, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_cpu_mondo1_head, :din]
  port :dffe_cpu_mondo1_head_en => [:dffe_cpu_mondo1_head, :en]
  port :clk => [:dffe_cpu_mondo1_head, :clk]
  port [:dffe_cpu_mondo1_head, :q] => :dffe_cpu_mondo1_head_q
  port :se => [:dffe_cpu_mondo1_head, :se]
  port :dffe_cpu_mondo1_head_si => [:dffe_cpu_mondo1_head, :si]

  instance :dffe_cpu_mondo1_tail, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_cpu_mondo1_tail, :din]
  port :dffe_cpu_mondo1_tail_en => [:dffe_cpu_mondo1_tail, :en]
  port :clk => [:dffe_cpu_mondo1_tail, :clk]
  port [:dffe_cpu_mondo1_tail, :q] => :dffe_cpu_mondo1_tail_q
  port :se => [:dffe_cpu_mondo1_tail, :se]
  port :dffe_cpu_mondo1_tail_si => [:dffe_cpu_mondo1_tail, :si]

  instance :dffe_dev_mondo1_head, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_dev_mondo1_head, :din]
  port :dffe_dev_mondo1_head_en => [:dffe_dev_mondo1_head, :en]
  port :clk => [:dffe_dev_mondo1_head, :clk]
  port [:dffe_dev_mondo1_head, :q] => :dffe_dev_mondo1_head_q
  port :se => [:dffe_dev_mondo1_head, :se]
  port :dffe_dev_mondo1_head_si => [:dffe_dev_mondo1_head, :si]

  instance :dffe_dev_mondo1_tail, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_dev_mondo1_tail, :din]
  port :dffe_dev_mondo1_tail_en => [:dffe_dev_mondo1_tail, :en]
  port :clk => [:dffe_dev_mondo1_tail, :clk]
  port [:dffe_dev_mondo1_tail, :q] => :dffe_dev_mondo1_tail_q
  port :se => [:dffe_dev_mondo1_tail, :se]
  port :dffe_dev_mondo1_tail_si => [:dffe_dev_mondo1_tail, :si]

  instance :dffe_resum_err1_head, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_resum_err1_head, :din]
  port :dffe_resum_err1_head_en => [:dffe_resum_err1_head, :en]
  port :clk => [:dffe_resum_err1_head, :clk]
  port [:dffe_resum_err1_head, :q] => :dffe_resum_err1_head_q
  port :se => [:dffe_resum_err1_head, :se]
  port :dffe_resum_err1_head_si => [:dffe_resum_err1_head, :si]

  instance :dffe_resum_err1_tail, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_resum_err1_tail, :din]
  port :dffe_resum_err1_tail_en => [:dffe_resum_err1_tail, :en]
  port :clk => [:dffe_resum_err1_tail, :clk]
  port [:dffe_resum_err1_tail, :q] => :dffe_resum_err1_tail_q
  port :se => [:dffe_resum_err1_tail, :se]
  port :dffe_resum_err1_tail_si => [:dffe_resum_err1_tail, :si]

  instance :dffe_nresum_err1_head, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_nresum_err1_head, :din]
  port :dffe_nresum_err1_head_en => [:dffe_nresum_err1_head, :en]
  port :clk => [:dffe_nresum_err1_head, :clk]
  port [:dffe_nresum_err1_head, :q] => :dffe_nresum_err1_head_q
  port :se => [:dffe_nresum_err1_head, :se]
  port :dffe_nresum_err1_head_si => [:dffe_nresum_err1_head, :si]

  instance :dffe_nresum_err1_tail, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_nresum_err1_tail, :din]
  port :dffe_nresum_err1_tail_en => [:dffe_nresum_err1_tail, :en]
  port :clk => [:dffe_nresum_err1_tail, :clk]
  port [:dffe_nresum_err1_tail, :q] => :dffe_nresum_err1_tail_q
  port :se => [:dffe_nresum_err1_tail, :se]
  port :dffe_nresum_err1_tail_si => [:dffe_nresum_err1_tail, :si]

  instance :dffe_cpu_mondo2_head, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_cpu_mondo2_head, :din]
  port :dffe_cpu_mondo2_head_en => [:dffe_cpu_mondo2_head, :en]
  port :clk => [:dffe_cpu_mondo2_head, :clk]
  port [:dffe_cpu_mondo2_head, :q] => :dffe_cpu_mondo2_head_q
  port :se => [:dffe_cpu_mondo2_head, :se]
  port :dffe_cpu_mondo2_head_si => [:dffe_cpu_mondo2_head, :si]

  instance :dffe_cpu_mondo2_tail, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_cpu_mondo2_tail, :din]
  port :dffe_cpu_mondo2_tail_en => [:dffe_cpu_mondo2_tail, :en]
  port :clk => [:dffe_cpu_mondo2_tail, :clk]
  port [:dffe_cpu_mondo2_tail, :q] => :dffe_cpu_mondo2_tail_q
  port :se => [:dffe_cpu_mondo2_tail, :se]
  port :dffe_cpu_mondo2_tail_si => [:dffe_cpu_mondo2_tail, :si]

  instance :dffe_dev_mondo2_head, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_dev_mondo2_head, :din]
  port :dffe_dev_mondo2_head_en => [:dffe_dev_mondo2_head, :en]
  port :clk => [:dffe_dev_mondo2_head, :clk]
  port [:dffe_dev_mondo2_head, :q] => :dffe_dev_mondo2_head_q
  port :se => [:dffe_dev_mondo2_head, :se]
  port :dffe_dev_mondo2_head_si => [:dffe_dev_mondo2_head, :si]

  instance :dffe_dev_mondo2_tail, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_dev_mondo2_tail, :din]
  port :dffe_dev_mondo2_tail_en => [:dffe_dev_mondo2_tail, :en]
  port :clk => [:dffe_dev_mondo2_tail, :clk]
  port [:dffe_dev_mondo2_tail, :q] => :dffe_dev_mondo2_tail_q
  port :se => [:dffe_dev_mondo2_tail, :se]
  port :dffe_dev_mondo2_tail_si => [:dffe_dev_mondo2_tail, :si]

  instance :dffe_resum_err2_head, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_resum_err2_head, :din]
  port :dffe_resum_err2_head_en => [:dffe_resum_err2_head, :en]
  port :clk => [:dffe_resum_err2_head, :clk]
  port [:dffe_resum_err2_head, :q] => :dffe_resum_err2_head_q
  port :se => [:dffe_resum_err2_head, :se]
  port :dffe_resum_err2_head_si => [:dffe_resum_err2_head, :si]

  instance :dffe_resum_err2_tail, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_resum_err2_tail, :din]
  port :dffe_resum_err2_tail_en => [:dffe_resum_err2_tail, :en]
  port :clk => [:dffe_resum_err2_tail, :clk]
  port [:dffe_resum_err2_tail, :q] => :dffe_resum_err2_tail_q
  port :se => [:dffe_resum_err2_tail, :se]
  port :dffe_resum_err2_tail_si => [:dffe_resum_err2_tail, :si]

  instance :dffe_nresum_err2_head, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_nresum_err2_head, :din]
  port :dffe_nresum_err2_head_en => [:dffe_nresum_err2_head, :en]
  port :clk => [:dffe_nresum_err2_head, :clk]
  port [:dffe_nresum_err2_head, :q] => :dffe_nresum_err2_head_q
  port :se => [:dffe_nresum_err2_head, :se]
  port :dffe_nresum_err2_head_si => [:dffe_nresum_err2_head, :si]

  instance :dffe_nresum_err2_tail, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_nresum_err2_tail, :din]
  port :dffe_nresum_err2_tail_en => [:dffe_nresum_err2_tail, :en]
  port :clk => [:dffe_nresum_err2_tail, :clk]
  port [:dffe_nresum_err2_tail, :q] => :dffe_nresum_err2_tail_q
  port :se => [:dffe_nresum_err2_tail, :se]
  port :dffe_nresum_err2_tail_si => [:dffe_nresum_err2_tail, :si]

  instance :dffe_cpu_mondo3_head, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_cpu_mondo3_head, :din]
  port :dffe_cpu_mondo3_head_en => [:dffe_cpu_mondo3_head, :en]
  port :clk => [:dffe_cpu_mondo3_head, :clk]
  port [:dffe_cpu_mondo3_head, :q] => :dffe_cpu_mondo3_head_q
  port :se => [:dffe_cpu_mondo3_head, :se]
  port :dffe_cpu_mondo3_head_si => [:dffe_cpu_mondo3_head, :si]

  instance :dffe_cpu_mondo3_tail, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_cpu_mondo3_tail, :din]
  port :dffe_cpu_mondo3_tail_en => [:dffe_cpu_mondo3_tail, :en]
  port :clk => [:dffe_cpu_mondo3_tail, :clk]
  port [:dffe_cpu_mondo3_tail, :q] => :dffe_cpu_mondo3_tail_q
  port :se => [:dffe_cpu_mondo3_tail, :se]
  port :dffe_cpu_mondo3_tail_si => [:dffe_cpu_mondo3_tail, :si]

  instance :dffe_dev_mondo3_head, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_dev_mondo3_head, :din]
  port :dffe_dev_mondo3_head_en => [:dffe_dev_mondo3_head, :en]
  port :clk => [:dffe_dev_mondo3_head, :clk]
  port [:dffe_dev_mondo3_head, :q] => :dffe_dev_mondo3_head_q
  port :se => [:dffe_dev_mondo3_head, :se]
  port :dffe_dev_mondo3_head_si => [:dffe_dev_mondo3_head, :si]

  instance :dffe_dev_mondo3_tail, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_dev_mondo3_tail, :din]
  port :dffe_dev_mondo3_tail_en => [:dffe_dev_mondo3_tail, :en]
  port :clk => [:dffe_dev_mondo3_tail, :clk]
  port [:dffe_dev_mondo3_tail, :q] => :dffe_dev_mondo3_tail_q
  port :se => [:dffe_dev_mondo3_tail, :se]
  port :dffe_dev_mondo3_tail_si => [:dffe_dev_mondo3_tail, :si]

  instance :dffe_resum_err3_head, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_resum_err3_head, :din]
  port :dffe_resum_err3_head_en => [:dffe_resum_err3_head, :en]
  port :clk => [:dffe_resum_err3_head, :clk]
  port [:dffe_resum_err3_head, :q] => :dffe_resum_err3_head_q
  port :se => [:dffe_resum_err3_head, :se]
  port :dffe_resum_err3_head_si => [:dffe_resum_err3_head, :si]

  instance :dffe_resum_err3_tail, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_resum_err3_tail, :din]
  port :dffe_resum_err3_tail_en => [:dffe_resum_err3_tail, :en]
  port :clk => [:dffe_resum_err3_tail, :clk]
  port [:dffe_resum_err3_tail, :q] => :dffe_resum_err3_tail_q
  port :se => [:dffe_resum_err3_tail, :se]
  port :dffe_resum_err3_tail_si => [:dffe_resum_err3_tail, :si]

  instance :dffe_nresum_err3_head, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_nresum_err3_head, :din]
  port :dffe_nresum_err3_head_en => [:dffe_nresum_err3_head, :en]
  port :clk => [:dffe_nresum_err3_head, :clk]
  port [:dffe_nresum_err3_head, :q] => :dffe_nresum_err3_head_q
  port :se => [:dffe_nresum_err3_head, :se]
  port :dffe_nresum_err3_head_si => [:dffe_nresum_err3_head, :si]

  instance :dffe_nresum_err3_tail, DffeS134, SIZE: 8
  port :tlu_asi_queue_data_g => [:dffe_nresum_err3_tail, :din]
  port :dffe_nresum_err3_tail_en => [:dffe_nresum_err3_tail, :en]
  port :clk => [:dffe_nresum_err3_tail, :clk]
  port [:dffe_nresum_err3_tail, :q] => :dffe_nresum_err3_tail_q
  port :se => [:dffe_nresum_err3_tail, :se]
  port :dffe_nresum_err3_tail_si => [:dffe_nresum_err3_tail, :si]

  instance :mx_cpu_mondo_head, Mux4ds139, SIZE: 8
  port [:mx_cpu_mondo_head, :dout] => :mx_cpu_mondo_head_dout
  port :cpu_mondo0_head => [:mx_cpu_mondo_head, :in0]
  port :cpu_mondo1_head => [:mx_cpu_mondo_head, :in1]
  port :cpu_mondo2_head => [:mx_cpu_mondo_head, :in2]
  port :cpu_mondo3_head => [:mx_cpu_mondo_head, :in3]
  port :mx_cpu_mondo_head_sel0 => [:mx_cpu_mondo_head, :sel0]
  port :mx_cpu_mondo_head_sel1 => [:mx_cpu_mondo_head, :sel1]
  port :mx_cpu_mondo_head_sel2 => [:mx_cpu_mondo_head, :sel2]
  port :mx_cpu_mondo_head_sel3 => [:mx_cpu_mondo_head, :sel3]

  instance :mx_cpu_mondo_tail, Mux4ds139, SIZE: 8
  port [:mx_cpu_mondo_tail, :dout] => :mx_cpu_mondo_tail_dout
  port :cpu_mondo0_tail => [:mx_cpu_mondo_tail, :in0]
  port :cpu_mondo1_tail => [:mx_cpu_mondo_tail, :in1]
  port :cpu_mondo2_tail => [:mx_cpu_mondo_tail, :in2]
  port :cpu_mondo3_tail => [:mx_cpu_mondo_tail, :in3]
  port :mx_cpu_mondo_tail_sel0 => [:mx_cpu_mondo_tail, :sel0]
  port :mx_cpu_mondo_tail_sel1 => [:mx_cpu_mondo_tail, :sel1]
  port :mx_cpu_mondo_tail_sel2 => [:mx_cpu_mondo_tail, :sel2]
  port :mx_cpu_mondo_tail_sel3 => [:mx_cpu_mondo_tail, :sel3]

  instance :mx_dev_mondo_head, Mux4ds139, SIZE: 8
  port [:mx_dev_mondo_head, :dout] => :mx_dev_mondo_head_dout
  port :dev_mondo0_head => [:mx_dev_mondo_head, :in0]
  port :dev_mondo1_head => [:mx_dev_mondo_head, :in1]
  port :dev_mondo2_head => [:mx_dev_mondo_head, :in2]
  port :dev_mondo3_head => [:mx_dev_mondo_head, :in3]
  port :mx_dev_mondo_head_sel0 => [:mx_dev_mondo_head, :sel0]
  port :mx_dev_mondo_head_sel1 => [:mx_dev_mondo_head, :sel1]
  port :mx_dev_mondo_head_sel2 => [:mx_dev_mondo_head, :sel2]
  port :mx_dev_mondo_head_sel3 => [:mx_dev_mondo_head, :sel3]

  instance :mx_dev_mondo_tail, Mux4ds139, SIZE: 8
  port [:mx_dev_mondo_tail, :dout] => :mx_dev_mondo_tail_dout
  port :dev_mondo0_tail => [:mx_dev_mondo_tail, :in0]
  port :dev_mondo1_tail => [:mx_dev_mondo_tail, :in1]
  port :dev_mondo2_tail => [:mx_dev_mondo_tail, :in2]
  port :dev_mondo3_tail => [:mx_dev_mondo_tail, :in3]
  port :mx_dev_mondo_tail_sel0 => [:mx_dev_mondo_tail, :sel0]
  port :mx_dev_mondo_tail_sel1 => [:mx_dev_mondo_tail, :sel1]
  port :mx_dev_mondo_tail_sel2 => [:mx_dev_mondo_tail, :sel2]
  port :mx_dev_mondo_tail_sel3 => [:mx_dev_mondo_tail, :sel3]

  instance :mx_resum_err_head, Mux4ds139, SIZE: 8
  port [:mx_resum_err_head, :dout] => :mx_resum_err_head_dout
  port :resum_err0_head => [:mx_resum_err_head, :in0]
  port :resum_err1_head => [:mx_resum_err_head, :in1]
  port :resum_err2_head => [:mx_resum_err_head, :in2]
  port :resum_err3_head => [:mx_resum_err_head, :in3]
  port :mx_resum_err_head_sel0 => [:mx_resum_err_head, :sel0]
  port :mx_resum_err_head_sel1 => [:mx_resum_err_head, :sel1]
  port :mx_resum_err_head_sel2 => [:mx_resum_err_head, :sel2]
  port :mx_resum_err_head_sel3 => [:mx_resum_err_head, :sel3]

  instance :mx_resum_err_tail, Mux4ds139, SIZE: 8
  port [:mx_resum_err_tail, :dout] => :mx_resum_err_tail_dout
  port :resum_err0_tail => [:mx_resum_err_tail, :in0]
  port :resum_err1_tail => [:mx_resum_err_tail, :in1]
  port :resum_err2_tail => [:mx_resum_err_tail, :in2]
  port :resum_err3_tail => [:mx_resum_err_tail, :in3]
  port :mx_resum_err_tail_sel0 => [:mx_resum_err_tail, :sel0]
  port :mx_resum_err_tail_sel1 => [:mx_resum_err_tail, :sel1]
  port :mx_resum_err_tail_sel2 => [:mx_resum_err_tail, :sel2]
  port :mx_resum_err_tail_sel3 => [:mx_resum_err_tail, :sel3]

  instance :mx_nresum_err_head, Mux4ds139, SIZE: 8
  port [:mx_nresum_err_head, :dout] => :mx_nresum_err_head_dout
  port :nresum_err0_head => [:mx_nresum_err_head, :in0]
  port :nresum_err1_head => [:mx_nresum_err_head, :in1]
  port :nresum_err2_head => [:mx_nresum_err_head, :in2]
  port :nresum_err3_head => [:mx_nresum_err_head, :in3]
  port :mx_nresum_err_head_sel0 => [:mx_nresum_err_head, :sel0]
  port :mx_nresum_err_head_sel1 => [:mx_nresum_err_head, :sel1]
  port :mx_nresum_err_head_sel2 => [:mx_nresum_err_head, :sel2]
  port :mx_nresum_err_head_sel3 => [:mx_nresum_err_head, :sel3]

  instance :mx_nresum_err_tail, Mux4ds139, SIZE: 8
  port [:mx_nresum_err_tail, :dout] => :mx_nresum_err_tail_dout
  port :nresum_err0_tail => [:mx_nresum_err_tail, :in0]
  port :nresum_err1_tail => [:mx_nresum_err_tail, :in1]
  port :nresum_err2_tail => [:mx_nresum_err_tail, :in2]
  port :nresum_err3_tail => [:mx_nresum_err_tail, :in3]
  port :mx_nresum_err_tail_sel0 => [:mx_nresum_err_tail, :sel0]
  port :mx_nresum_err_tail_sel1 => [:mx_nresum_err_tail, :sel1]
  port :mx_nresum_err_tail_sel2 => [:mx_nresum_err_tail, :sel2]
  port :mx_nresum_err_tail_sel3 => [:mx_nresum_err_tail, :sel3]

  instance :mx1_asi_queue_rdata, Mux4ds139, SIZE: 8
  port [:mx1_asi_queue_rdata, :dout] => :mx1_asi_queue_rdata_dout
  port :cpu_mondo_hd_rdata => [:mx1_asi_queue_rdata, :in0]
  port :cpu_mondo_ta_rdata => [:mx1_asi_queue_rdata, :in1]
  port :dev_mondo_hd_rdata => [:mx1_asi_queue_rdata, :in2]
  port :dev_mondo_ta_rdata => [:mx1_asi_queue_rdata, :in3]
  port :mx1_asi_queue_rdata_sel0 => [:mx1_asi_queue_rdata, :sel0]
  port :mx1_asi_queue_rdata_sel1 => [:mx1_asi_queue_rdata, :sel1]
  port :mx1_asi_queue_rdata_sel2 => [:mx1_asi_queue_rdata, :sel2]
  port :mx1_asi_queue_rdata_sel3 => [:mx1_asi_queue_rdata, :sel3]

  instance :mx2_asi_queue_rdata, Mux4ds139, SIZE: 8
  port [:mx2_asi_queue_rdata, :dout] => :mx2_asi_queue_rdata_dout
  port :resum_err_hd_rdata => [:mx2_asi_queue_rdata, :in0]
  port :resum_err_ta_rdata => [:mx2_asi_queue_rdata, :in1]
  port :nresum_err_hd_rdata => [:mx2_asi_queue_rdata, :in2]
  port :nresum_err_ta_rdata => [:mx2_asi_queue_rdata, :in3]
  port :mx2_asi_queue_rdata_sel0 => [:mx2_asi_queue_rdata, :sel0]
  port :mx2_asi_queue_rdata_sel1 => [:mx2_asi_queue_rdata, :sel1]
  port :mx2_asi_queue_rdata_sel2 => [:mx2_asi_queue_rdata, :sel2]
  port :mx2_asi_queue_rdata_sel3 => [:mx2_asi_queue_rdata, :sel3]

  instance :mx_tlu_asi_queue_rdata, Mux2ds121, SIZE: 8
  port [:mx_tlu_asi_queue_rdata, :dout] => :mx_tlu_asi_queue_rdata_dout
  port :asi_queue_rdata2_g => [:mx_tlu_asi_queue_rdata, :in0]
  port :asi_queue_rdata1_g => [:mx_tlu_asi_queue_rdata, :in1]
  port :asi_qrdata_mx_sel2 => [:mx_tlu_asi_queue_rdata, :sel0]
  port :mx_tlu_asi_queue_rdata_sel1 => [:mx_tlu_asi_queue_rdata, :sel1]

  instance :dffr_asi_scpd_rw_ctls, DffrS353, SIZE: 2
  port :dffr_asi_scpd_rw_ctls_din => [:dffr_asi_scpd_rw_ctls, :din]
  port :clk => [:dffr_asi_scpd_rw_ctls, :clk]
  port :local_rst => [:dffr_asi_scpd_rw_ctls, :rst]
  port [:dffr_asi_scpd_rw_ctls, :q] => :dffr_asi_scpd_rw_ctls_q
  port :se => [:dffr_asi_scpd_rw_ctls, :se]
  port :dffr_asi_scpd_rw_ctls_si => [:dffr_asi_scpd_rw_ctls, :si]

  instance :dff_scpd_addr_va_g, DffS67, SIZE: 3
  port :scpd_addr_va_m => [:dff_scpd_addr_va_g, :din]
  port :clk => [:dff_scpd_addr_va_g, :clk]
  port [:dff_scpd_addr_va_g, :q] => :dff_scpd_addr_va_g_q
  port :se => [:dff_scpd_addr_va_g, :se]
  port :dff_scpd_addr_va_g_si => [:dff_scpd_addr_va_g, :si]

  instance :dffr_scpd_ill_va_g, DffrS246, SIZE: 1
  port :scpd_ill_va_m => [:dffr_scpd_ill_va_g, :din]
  port :clk => [:dffr_scpd_ill_va_g, :clk]
  port :local_rst => [:dffr_scpd_ill_va_g, :rst]
  port [:dffr_scpd_ill_va_g, :q] => :scpd_ill_va_g
  port :se => [:dffr_scpd_ill_va_g, :se]
  port :dffr_scpd_ill_va_g_si => [:dffr_scpd_ill_va_g, :si]

  instance :dffr_asi_scpd_rw_vld_g, DffrS246, SIZE: 1
  port :asi_scpd_rw_vld_m => [:dffr_asi_scpd_rw_vld_g, :din]
  port :clk => [:dffr_asi_scpd_rw_vld_g, :clk]
  port :local_rst => [:dffr_asi_scpd_rw_vld_g, :rst]
  port [:dffr_asi_scpd_rw_vld_g, :q] => :asi_scpd_rw_vld_g
  port :se => [:dffr_asi_scpd_rw_vld_g, :se]
  port :dffr_asi_scpd_rw_vld_g_si => [:dffr_asi_scpd_rw_vld_g, :si]

  instance :dffr_asi_ld_addr_vld_g, DffrS246, SIZE: 1
  port :asi_ld_addr_vld_m => [:dffr_asi_ld_addr_vld_g, :din]
  port :clk => [:dffr_asi_ld_addr_vld_g, :clk]
  port :local_rst => [:dffr_asi_ld_addr_vld_g, :rst]
  port [:dffr_asi_ld_addr_vld_g, :q] => :asi_ld_addr_vld_g
  port :se => [:dffr_asi_ld_addr_vld_g, :se]
  port :dffr_asi_ld_addr_vld_g_si => [:dffr_asi_ld_addr_vld_g, :si]

  behavior do
    local_rst <= (~local_rst_l)
    clk <= rclk
    por_rstint0_g <= tlu_por_rstint_g[0]
    por_rstint1_g <= tlu_por_rstint_g[1]
    por_rstint2_g <= tlu_por_rstint_g[2]
    por_rstint3_g <= tlu_por_rstint_g[3]
    local_flush_all_w <= ((tlu_local_flush_w | lsu_tlu_early_flush_w) | ifu_tlu_flush_fd_w)
    tlu_lsu_int_ldxa_vld_w2 <= (tlu_asi_data_nf_vld_w2 & (~local_flush_all_w2))
    asr_hyperp <= ifu_tlu_sraddr_d[6]
    asr_priv <= ifu_tlu_sraddr_d[5]
    sraddr <= ifu_tlu_sraddr_d[4..0]
    htickcmp_rw_d <= (((((sraddr[4] & sraddr[3]) & sraddr[2]) & sraddr[1]) & sraddr[0]) & asr_hyperp)
    hpstate_rw_d <= ((((((~sraddr[4]) & (~sraddr[3])) & (~sraddr[2])) & (~sraddr[1])) & (~sraddr[0])) & asr_hyperp)
    htstate_rw_d <= ((((((~sraddr[4]) & (~sraddr[3])) & (~sraddr[2])) & (~sraddr[1])) & sraddr[0]) & asr_hyperp)
    tlu_htstate_rw_d <= htstate_rw_d
    hintp_rw_d <= ((((((~sraddr[4]) & (~sraddr[3])) & (~sraddr[2])) & sraddr[1]) & sraddr[0]) & asr_hyperp)
    htba_rw_d <= ((((((~sraddr[4]) & (~sraddr[3])) & sraddr[2]) & (~sraddr[1])) & sraddr[0]) & asr_hyperp)
    gl_rw_d <= (((((sraddr[4] & (~sraddr[3])) & (~sraddr[2])) & (~sraddr[1])) & (~sraddr[0])) & asr_priv)
    tlu_htickcmp_rw_e <= htickcmp_rw_e
    tlu_htstate_rw_g <= htstate_rw_g
    tlu_gl_rw_m <= gl_rw_m
    wsr_inst_g <= (tlu_wsr_inst_nq_g & (~ifu_tlu_flush_fd_w))
    gl_lvl0_at_maxgl <= (gl_lvl0 == lit(3, width: 2))
    gl_lvl0_at_maxstl <= (gl_lvl0 == lit(2, width: 2))
    dnrtry_gl_lvl0_data <= mux(maxstl_gl_dnrtry_sel_0_0, lit(2, width: 2), tlu_dnrtry_global_g)
    dnrtry_gl_lvl1_data <= mux(maxstl_gl_dnrtry_sel_1_1, lit(2, width: 2), tlu_dnrtry_global_g)
    dnrtry_gl_lvl2_data <= mux(maxstl_gl_dnrtry_sel_2_2, lit(2, width: 2), tlu_dnrtry_global_g)
    dnrtry_gl_lvl3_data <= mux(maxstl_gl_dnrtry_sel_3_3, lit(2, width: 2), tlu_dnrtry_global_g)
    wsr_gl_lvl0_data <= mux(maxstl_gl_wr_sel_0_0, lit(2, width: 2), mux(maxgl_gl_wr_sel_0_0, lit(3, width: 2), tlu_wsr_data_w_global[1..0]))
    gl_lvl0_update_g <= mux(((gl_rw_g & wsr_inst_g) & thread_sel_id_g[0]), wsr_gl_lvl0_data, mux((local_rst | por_rstint0_g), lit(3, width: 2), dnrtry_gl_lvl0_data))
    gl0_en <= ((gl_incr_sel_w2_0_0 | gl_update_sel_w2[0]) | gl_priv_max_sel_w2_0_0)
    _gl_lvl0_new_1 = mux(((~gl_update_sel_w2[0]) & gl_priv_max_sel_w2_0_0), lit(2, width: 2), (gl_lvl0 + lit(1, width: 2)).resize(2))
    gl_lvl0_new <= mux(gl_update_sel_w2[0], gl_lvl0_update_w2, _gl_lvl0_new_1)
    gl_lvl0_or_rst <= (gl_lvl0 & (~local_rst).replicate(2))
    gl_lvl0_or_rst_or_new <= mux((gl0_en & (~local_rst)), gl_lvl0_new, gl_lvl0_or_rst)
    tlu_gl_lvl0 <= gl_lvl0
    gl_lvl1_at_maxgl <= (gl_lvl1 == lit(3, width: 2))
    gl_lvl1_at_maxstl <= (gl_lvl1 == lit(2, width: 2))
    wsr_gl_lvl1_data <= mux(maxstl_gl_wr_sel_1_1, lit(2, width: 2), mux(maxgl_gl_wr_sel_1_1, lit(3, width: 2), tlu_wsr_data_w_global[1..0]))
    gl_lvl1_update_g <= mux(((gl_rw_g & wsr_inst_g) & thread_sel_id_g[1]), wsr_gl_lvl1_data, mux((local_rst | por_rstint1_g), lit(3, width: 2), dnrtry_gl_lvl1_data))
    gl1_en <= ((gl_incr_sel_w2_1_1 | gl_update_sel_w2[1]) | gl_priv_max_sel_w2_1_1)
    _gl_lvl1_new_2 = mux(((~gl_update_sel_w2[1]) & gl_priv_max_sel_w2_1_1), lit(2, width: 2), (gl_lvl1 + lit(1, width: 2)).resize(2))
    gl_lvl1_new <= mux(gl_update_sel_w2[1], gl_lvl1_update_w2, _gl_lvl1_new_2)
    gl_lvl1_or_rst <= (gl_lvl1 & (~local_rst).replicate(2))
    gl_lvl1_or_rst_or_new <= mux((gl1_en & (~local_rst)), gl_lvl1_new, gl_lvl1_or_rst)
    tlu_gl_lvl1 <= gl_lvl1
    gl_lvl2_at_maxgl <= (gl_lvl2 == lit(3, width: 2))
    gl_lvl2_at_maxstl <= (gl_lvl2 == lit(2, width: 2))
    wsr_gl_lvl2_data <= mux(maxstl_gl_wr_sel_2_2, lit(2, width: 2), mux(maxgl_gl_wr_sel_2_2, lit(3, width: 2), tlu_wsr_data_w_global[1..0]))
    gl_lvl2_update_g <= mux(((gl_rw_g & wsr_inst_g) & thread_sel_id_g[2]), wsr_gl_lvl2_data, mux((local_rst | por_rstint2_g), lit(3, width: 2), dnrtry_gl_lvl2_data))
    gl2_en <= ((gl_incr_sel_w2_2_2 | gl_update_sel_w2[2]) | gl_priv_max_sel_w2_2_2)
    _gl_lvl2_new_3 = mux(((~gl_update_sel_w2[2]) & gl_priv_max_sel_w2_2_2), lit(2, width: 2), (gl_lvl2 + lit(1, width: 2)).resize(2))
    gl_lvl2_new <= mux(gl_update_sel_w2[2], gl_lvl2_update_w2, _gl_lvl2_new_3)
    gl_lvl2_or_rst <= (gl_lvl2 & (~local_rst).replicate(2))
    gl_lvl2_or_rst_or_new <= mux((gl2_en & (~local_rst)), gl_lvl2_new, gl_lvl2_or_rst)
    tlu_gl_lvl2 <= gl_lvl2
    gl_lvl3_at_maxgl <= (gl_lvl3 == lit(3, width: 2))
    gl_lvl3_at_maxstl <= (gl_lvl3 == lit(2, width: 2))
    wsr_gl_lvl3_data <= mux(maxstl_gl_wr_sel_3_3, lit(2, width: 2), mux(maxgl_gl_wr_sel_3_3, lit(3, width: 2), tlu_wsr_data_w_global[1..0]))
    gl_lvl3_update_g <= mux(((gl_rw_g & wsr_inst_g) & thread_sel_id_g[3]), wsr_gl_lvl3_data, mux((local_rst | por_rstint3_g), lit(3, width: 2), dnrtry_gl_lvl3_data))
    gl3_en <= ((gl_incr_sel_w2_3_3 | gl_update_sel_w2[3]) | gl_priv_max_sel_w2_3_3)
    _gl_lvl3_new_4 = mux(((~gl_update_sel_w2[3]) & gl_priv_max_sel_w2_3_3), lit(2, width: 2), (gl_lvl3 + lit(1, width: 2)).resize(2))
    gl_lvl3_new <= mux(gl_update_sel_w2[3], gl_lvl3_update_w2, _gl_lvl3_new_4)
    gl_lvl3_or_rst <= (gl_lvl3 & (~local_rst).replicate(2))
    gl_lvl3_or_rst_or_new <= mux((gl3_en & (~local_rst)), gl_lvl3_new, gl_lvl3_or_rst)
    tlu_gl_lvl3 <= gl_lvl3
    _agp_swap_w2_5 = mux(agp_thrid_w2_2_2, reduce_or((gl_lvl2_new ^ gl_lvl2)), mux(agp_thrid_w2_3_3, reduce_or((gl_lvl3_new ^ gl_lvl3)), lit(0, width: 1)))
    agp_swap_w2 <= mux(agp_thrid_w2_0_0, reduce_or((gl_lvl0_new ^ gl_lvl0)), mux(agp_thrid_w2_1_1, reduce_or((gl_lvl1_new ^ gl_lvl1)), _agp_swap_w2_5))
    agp_new_w2 <= mux(agp_thrid_w2_1_1, gl_lvl1_new, mux(agp_thrid_w2_2_2, gl_lvl2_new, mux(agp_thrid_w2_3_3, gl_lvl3_new, gl_lvl0_new)))
    tlu_exu_agp_swap <= agp_swap_w3
    tlu_exu_agp <= agp_new_w3
    _tlu_htickcmp_intdis_6 = (((thread_sel_id_e_0_0 & htick_intdis0) | (thread_sel_id_e_1_1 & htick_intdis1)) | (thread_sel_id_e_2_2 & htick_intdis2))
    tlu_htickcmp_intdis <= (_tlu_htickcmp_intdis_6 | (thread_sel_id_e_3_3 & htick_intdis3))
    asi_queue_write_e <= (ifu_lsu_alt_space_e & ifu_lsu_st_inst_e)
    asi_queue_read_e <= (ifu_lsu_alt_space_e & ifu_lsu_ld_inst_e)
    asi_queue_write_m <= (tlu_inst_vld_m & asi_queue_write_pq_m)
    asi_queue_read_m <= (tlu_inst_vld_m & asi_queue_read_pq_m)
    asi_queue_write_g <= ((~local_flush_all_w) & asi_queue_write_uf_g)
    tlu_asi_write_g <= asi_queue_write_g
    asi_queue_rw_e <= mux(ifu_lsu_alt_space_e, (tlu_asi_state_e == lit(37, width: 8)), lit(0, width: 1))
    tlu_ldst_va_m <= lsu_tlu_ldst_va_m
    _que_legal_va_m_7 = ((((cpu_mondo_head_rw_m | cpu_mondo_tail_rw_m) | dev_mondo_head_rw_m) | dev_mondo_tail_rw_m) | resum_err_head_rw_m)
    que_legal_va_m <= (((_que_legal_va_m_7 | resum_err_tail_rw_m) | nresum_err_head_rw_m) | nresum_err_tail_rw_m)
    que_ill_va_m <= mux(asi_queue_rw_m, (~que_legal_va_m), lit(0, width: 1))
    asi_inrr_rw_e <= mux(ifu_lsu_alt_space_e, (tlu_asi_state_e == lit(114, width: 8)), lit(0, width: 1))
    asi_indr_rw_e <= mux(ifu_lsu_alt_space_e, (tlu_asi_state_e == lit(115, width: 8)), lit(0, width: 1))
    asi_invr_rw_e <= mux(ifu_lsu_alt_space_e, (tlu_asi_state_e == lit(116, width: 8)), lit(0, width: 1))
    cpu_mondo_head_rw_m <= (tlu_ldst_va_m == lit(0x3c0, width: 10))
    cpu_mondo_tail_rw_m <= (tlu_ldst_va_m == lit(0x3c8, width: 10))
    dev_mondo_head_rw_m <= (tlu_ldst_va_m == lit(0x3d0, width: 10))
    dev_mondo_tail_rw_m <= (tlu_ldst_va_m == lit(0x3d8, width: 10))
    resum_err_head_rw_m <= (tlu_ldst_va_m == lit(0x3e0, width: 10))
    resum_err_tail_rw_m <= (tlu_ldst_va_m == lit(0x3e8, width: 10))
    nresum_err_head_rw_m <= (tlu_ldst_va_m == lit(0x3f0, width: 10))
    nresum_err_tail_rw_m <= (tlu_ldst_va_m == lit(0x3f8, width: 10))
    cpu_mondo_hd_rd_g <= ((asi_queue_read_g & cpu_mondo_head_rw_g) & asi_queue_rw_g)
    cpu_mondo_ta_rd_g <= ((asi_queue_read_g & cpu_mondo_tail_rw_g) & asi_queue_rw_g)
    dev_mondo_hd_rd_g <= ((asi_queue_read_g & dev_mondo_head_rw_g) & asi_queue_rw_g)
    dev_mondo_ta_rd_g <= ((asi_queue_read_g & dev_mondo_tail_rw_g) & asi_queue_rw_g)
    resum_err_hd_rd_g <= ((asi_queue_read_g & resum_err_head_rw_g) & asi_queue_rw_g)
    resum_err_ta_rd_g <= ((asi_queue_read_g & resum_err_tail_rw_g) & asi_queue_rw_g)
    nresum_err_hd_rd_g <= ((asi_queue_read_g & nresum_err_head_rw_g) & asi_queue_rw_g)
    nresum_err_ta_rd_g <= ((asi_queue_read_g & nresum_err_tail_rw_g) & asi_queue_rw_g)
    asi_qrdata_mx_sel2 <= (((resum_err_hd_rd_g | resum_err_ta_rd_g) | nresum_err_hd_rd_g) | nresum_err_ta_rd_g)
    tlu_asi_queue_rd_vld_g <= ((((asi_qrdata_mx_sel2 | cpu_mondo_hd_rd_g) | cpu_mondo_ta_rd_g) | dev_mondo_hd_rd_g) | dev_mondo_ta_rd_g)
    tlu_ld_data_vld_g <= asi_ld_addr_vld_g
    asi_scpd_rw_e <= (ifu_lsu_alt_space_e & (tlu_asi_state_e == lit(32, width: 8)))
    asi_hscpd_rw_e <= (ifu_lsu_alt_space_e & (tlu_asi_state_e == lit(79, width: 8)))
    scpd_addr_va_m <= tlu_ldst_va_m[5..3]
    tlu_scpd_rd_addr_m <= cat(thrid_m, scpd_addr_va_m)
    tlu_scpd_wr_addr_g <= cat(thrid_g, scpd_addr_va_g)
    va_not_baligned_m <= reduce_or(tlu_ldst_va_m[2..0])
    scpd_ill_va_m <= ((asi_scpd_rw_m | asi_hscpd_rw_m) & va_not_baligned_m)
    asi_scpd_rw_vld_m <= ((asi_scpd_rw_m | asi_hscpd_rw_m) & (~(hscpd_data_acc_excpt_m | va_not_baligned_m)))
    tlu_scpd_wr_vld_g <= (asi_queue_write_g & asi_scpd_rw_vld_g)
    tlu_scpd_rd_vld_m <= (asi_queue_read_pq_m & asi_scpd_rw_vld_m)
    hscpd_va_rw_m <= ((scpd_addr_va_m == lit(4, width: 3)) | (scpd_addr_va_m == lit(5, width: 3)))
    hscpd_priv_asi_acc_m <= (hscpd_va_rw_m & asi_scpd_rw_m)
    hscpd_data_acc_excpt_pq_m <= (hscpd_priv_asi_acc_m & (asi_queue_write_pq_m | asi_queue_read_pq_m))
    tlu_hscpd_dacc_excpt_m <= hscpd_data_acc_excpt_pq_m
    _hscpd_data_acc_excpt_m_8 = (((thread_sel_id_m[0] & (~tlu_hyper_lite_0_0)) | (thread_sel_id_m[1] & (~tlu_hyper_lite_1_1))) | (thread_sel_id_m[2] & (~tlu_hyper_lite_2_2)))
    hscpd_data_acc_excpt_m <= (hscpd_data_acc_excpt_pq_m & (_hscpd_data_acc_excpt_m_8 | (thread_sel_id_m[3] & (~tlu_hyper_lite_3_3))))
    tlu_va_ill_g <= ((que_ill_va_g | scpd_ill_va_g) & asi_queue_read_g)
    asi_ld_addr_vld_m <= (asi_queue_read_m & (asi_queue_rw_m | ((asi_hscpd_rw_m | asi_scpd_rw_m) & (~hscpd_data_acc_excpt_m))))
    _qtail_write_m_9 = ((((nresum_err_tail_rw_m | resum_err_tail_rw_m) | cpu_mondo_tail_rw_m) | dev_mondo_tail_rw_m) & asi_queue_write_pq_m)
    qtail_write_m <= (_qtail_write_m_9 & asi_queue_rw_m)
    tlu_qtail_dacc_excpt_m <= qtail_write_m
    dffrl_local_rst_l_si <= lit(0, width: 1)
    thread_sel_id_m <= dff_thread_sel_id_m_q
    dff_thread_sel_id_m_si <= lit(0, width: 4)
    thread_sel_id_g <= dff_thread_id_sel_g_q
    dff_thread_id_sel_g_si <= lit(0, width: 4)
    thread_sel_id_w2 <= dff_thread_id_sel_w2_q
    dff_thread_id_sel_w2_si <= lit(0, width: 4)
    thrid_e <= dff_thrid_e_q
    dff_thrid_e_si <= lit(0, width: 2)
    thrid_m <= dff_thrid_m_q
    dff_thrid_m_si <= lit(0, width: 2)
    thrid_g <= dff_thrid_g_q
    dff_thrid_g_si <= lit(0, width: 2)
    dffr_local_flush_all_w2_si <= lit(0, width: 1)
    dff_htba_rw_d_e_si <= lit(0, width: 1)
    dff_hpstate_rw_d_e_si <= lit(0, width: 1)
    dff_htstate_rw_d_e_si <= lit(0, width: 1)
    dff_hintp_rw_e_si <= lit(0, width: 1)
    dff_htickcmp_rw_d_e_si <= lit(0, width: 1)
    dff_gl_rw_d_e_si <= lit(0, width: 1)
    dff_htba_rw_m_m_si <= lit(0, width: 1)
    dff_hpstate_rw_m_m_si <= lit(0, width: 1)
    dff_htstate_rw_m_m_si <= lit(0, width: 1)
    dff_hintp_rw_m_m_si <= lit(0, width: 1)
    dff_htickcmp_rw_m_m_si <= lit(0, width: 1)
    dff_gl_rw_m_m_si <= lit(0, width: 1)
    dff_gl_rw_m_g_si <= lit(0, width: 1)
    dff_hpstate_rw_m_g_si <= lit(0, width: 1)
    dff_htickcmp_rw_m_g_si <= lit(0, width: 1)
    dff_htba_rw_m_g_si <= lit(0, width: 1)
    dff_hintp_rw_g_si <= lit(0, width: 1)
    dff_htstate_rw_m_g_si <= lit(0, width: 1)
    dff_hpstate_rw_m_w2_si <= lit(0, width: 1)
    gl_update_sel_w2 <= dffr_gl_update_sel_w2_q
    dffr_gl_update_sel_w2_si <= lit(0, width: 4)
    dffr_dnrtry_inst_w2_din <= cat(tlu_dnrtry3_inst_g, tlu_dnrtry2_inst_g, tlu_dnrtry1_inst_g, tlu_dnrtry0_inst_g)
    dnrtry_inst_w2 <= dffr_dnrtry_inst_w2_q
    dffr_dnrtry_inst_w2_si <= lit(0, width: 4)
    dffr_wsr_inst_w2_si <= lit(0, width: 1)
    dffe_gl_lvl0_update_w2_en <= gl_update_sel_g_0_0
    gl_lvl0_update_w2 <= dffe_gl_lvl0_update_w2_q
    dffe_gl_lvl0_update_w2_si <= lit(0, width: 2)
    gl_lvl0 <= dffe_gl0_q
    dffe_gl0_si <= lit(0, width: 2)
    dffe_gl_lvl1_update_w2_en <= gl_update_sel_g_1_1
    gl_lvl1_update_w2 <= dffe_gl_lvl1_update_w2_q
    dffe_gl_lvl1_update_w2_si <= lit(0, width: 2)
    gl_lvl1 <= dffe_gl1_q
    dffe_gl1_si <= lit(0, width: 2)
    dffe_gl_lvl2_update_w2_en <= gl_update_sel_g_2_2
    gl_lvl2_update_w2 <= dffe_gl_lvl2_update_w2_q
    dffe_gl_lvl2_update_w2_si <= lit(0, width: 2)
    gl_lvl2 <= dffe_gl2_q
    dffe_gl2_si <= lit(0, width: 2)
    dffe_gl_lvl3_update_w2_en <= gl_update_sel_g_3_3
    gl_lvl3_update_w2 <= dffe_gl_lvl3_update_w2_q
    dffe_gl_lvl3_update_w2_si <= lit(0, width: 2)
    gl_lvl3 <= dffe_gl3_q
    dffe_gl3_si <= lit(0, width: 2)
    dffr_agp_swap_w3_si <= lit(0, width: 1)
    agp_new_w3 <= dff_agp_new_w3_q
    dff_agp_new_w3_si <= lit(0, width: 2)
    update_hpstate_w2 <= dffr_update_hpstate_w2_q
    dffr_update_hpstate_w2_si <= lit(0, width: 4)
    dffe_hintdis0_en <= htickcmp_intdis_en_0_0
    dffe_hintdis0_si <= lit(0, width: 1)
    dffe_hintdis1_en <= htickcmp_intdis_en_1_1
    dffe_hintdis1_si <= lit(0, width: 1)
    dffe_hintdis2_en <= htickcmp_intdis_en_2_2
    dffe_hintdis2_si <= lit(0, width: 1)
    dffe_hintdis3_en <= htickcmp_intdis_en_3_3
    dffe_hintdis3_si <= lit(0, width: 1)
    dffr_asi_ctl_m_din <= cat(asi_queue_write_e, asi_queue_read_e)
    asi_queue_read_pq_m <= dffr_asi_ctl_m_q[0]
    asi_queue_write_pq_m <= dffr_asi_ctl_m_q[1]
    dffr_asi_ctl_m_si <= lit(0, width: 2)
    dffr_asi_ctl_g_din <= cat(asi_queue_write_m, asi_queue_read_m)
    asi_queue_read_g <= dffr_asi_ctl_g_q[0]
    asi_queue_write_uf_g <= dffr_asi_ctl_g_q[1]
    dffr_asi_ctl_g_si <= lit(0, width: 2)
    dffr_asi_queue_rw_m_si <= lit(0, width: 1)
    dffr_asi_queue_rw_g_si <= lit(0, width: 1)
    dffr_que_ill_va_g_si <= lit(0, width: 1)
    dffr_asi_inrr_rw_m_si <= lit(0, width: 1)
    dffr_asi_inrr_rw_g_si <= lit(0, width: 1)
    dffr_asi_indr_rw_m_si <= lit(0, width: 1)
    dffr_asi_indr_rw_g_si <= lit(0, width: 1)
    dffr_asi_invr_rw_m_si <= lit(0, width: 1)
    dffr_asi_invr_rw_g_si <= lit(0, width: 1)
    dff_cpu_mondo_head_rw_g_si <= lit(0, width: 1)
    dff_dev_mondo_head_rw_g_si <= lit(0, width: 1)
    dff_resum_err_head_rw_g_si <= lit(0, width: 1)
    dff_nresum_err_head_rw_g_si <= lit(0, width: 1)
    dff_cpu_mondo_tail_rw_g_si <= lit(0, width: 1)
    dff_dev_mondo_tail_rw_g_si <= lit(0, width: 1)
    dff_resum_err_tail_rw_g_si <= lit(0, width: 1)
    dff_nresum_err_tail_rw_g_si <= lit(0, width: 1)
    dffe_cpu_mondo0_head_en <= cpu_mondo_head_wr_g_0_0
    cpu_mondo0_head <= dffe_cpu_mondo0_head_q
    dffe_cpu_mondo0_head_si <= lit(0, width: 8)
    dffe_cpu_mondo0_tail_en <= cpu_mondo_tail_wr_g_0_0
    cpu_mondo0_tail <= dffe_cpu_mondo0_tail_q
    dffe_cpu_mondo0_tail_si <= lit(0, width: 8)
    dffe_dev_mondo0_head_en <= dev_mondo_head_wr_g_0_0
    dev_mondo0_head <= dffe_dev_mondo0_head_q
    dffe_dev_mondo0_head_si <= lit(0, width: 8)
    dffe_dev_mondo0_tail_en <= dev_mondo_tail_wr_g_0_0
    dev_mondo0_tail <= dffe_dev_mondo0_tail_q
    dffe_dev_mondo0_tail_si <= lit(0, width: 8)
    dffe_resum_err0_head_en <= resum_err_head_wr_g_0_0
    resum_err0_head <= dffe_resum_err0_head_q
    dffe_resum_err0_head_si <= lit(0, width: 8)
    dffe_resum_err0_tail_en <= resum_err_tail_wr_g_0_0
    resum_err0_tail <= dffe_resum_err0_tail_q
    dffe_resum_err0_tail_si <= lit(0, width: 8)
    dffe_nresum_err0_head_en <= nresum_err_head_wr_g_0_0
    nresum_err0_head <= dffe_nresum_err0_head_q
    dffe_nresum_err0_head_si <= lit(0, width: 8)
    dffe_nresum_err0_tail_en <= nresum_err_tail_wr_g_0_0
    nresum_err0_tail <= dffe_nresum_err0_tail_q
    dffe_nresum_err0_tail_si <= lit(0, width: 8)
    dffe_cpu_mondo1_head_en <= cpu_mondo_head_wr_g_1_1
    cpu_mondo1_head <= dffe_cpu_mondo1_head_q
    dffe_cpu_mondo1_head_si <= lit(0, width: 8)
    dffe_cpu_mondo1_tail_en <= cpu_mondo_tail_wr_g_1_1
    cpu_mondo1_tail <= dffe_cpu_mondo1_tail_q
    dffe_cpu_mondo1_tail_si <= lit(0, width: 8)
    dffe_dev_mondo1_head_en <= dev_mondo_head_wr_g_1_1
    dev_mondo1_head <= dffe_dev_mondo1_head_q
    dffe_dev_mondo1_head_si <= lit(0, width: 8)
    dffe_dev_mondo1_tail_en <= dev_mondo_tail_wr_g_1_1
    dev_mondo1_tail <= dffe_dev_mondo1_tail_q
    dffe_dev_mondo1_tail_si <= lit(0, width: 8)
    dffe_resum_err1_head_en <= resum_err_head_wr_g_1_1
    resum_err1_head <= dffe_resum_err1_head_q
    dffe_resum_err1_head_si <= lit(0, width: 8)
    dffe_resum_err1_tail_en <= resum_err_tail_wr_g_1_1
    resum_err1_tail <= dffe_resum_err1_tail_q
    dffe_resum_err1_tail_si <= lit(0, width: 8)
    dffe_nresum_err1_head_en <= nresum_err_head_wr_g_1_1
    nresum_err1_head <= dffe_nresum_err1_head_q
    dffe_nresum_err1_head_si <= lit(0, width: 8)
    dffe_nresum_err1_tail_en <= nresum_err_tail_wr_g_1_1
    nresum_err1_tail <= dffe_nresum_err1_tail_q
    dffe_nresum_err1_tail_si <= lit(0, width: 8)
    dffe_cpu_mondo2_head_en <= cpu_mondo_head_wr_g_2_2
    cpu_mondo2_head <= dffe_cpu_mondo2_head_q
    dffe_cpu_mondo2_head_si <= lit(0, width: 8)
    dffe_cpu_mondo2_tail_en <= cpu_mondo_tail_wr_g_2_2
    cpu_mondo2_tail <= dffe_cpu_mondo2_tail_q
    dffe_cpu_mondo2_tail_si <= lit(0, width: 8)
    dffe_dev_mondo2_head_en <= dev_mondo_head_wr_g_2_2
    dev_mondo2_head <= dffe_dev_mondo2_head_q
    dffe_dev_mondo2_head_si <= lit(0, width: 8)
    dffe_dev_mondo2_tail_en <= dev_mondo_tail_wr_g_2_2
    dev_mondo2_tail <= dffe_dev_mondo2_tail_q
    dffe_dev_mondo2_tail_si <= lit(0, width: 8)
    dffe_resum_err2_head_en <= resum_err_head_wr_g_2_2
    resum_err2_head <= dffe_resum_err2_head_q
    dffe_resum_err2_head_si <= lit(0, width: 8)
    dffe_resum_err2_tail_en <= resum_err_tail_wr_g_2_2
    resum_err2_tail <= dffe_resum_err2_tail_q
    dffe_resum_err2_tail_si <= lit(0, width: 8)
    dffe_nresum_err2_head_en <= nresum_err_head_wr_g_2_2
    nresum_err2_head <= dffe_nresum_err2_head_q
    dffe_nresum_err2_head_si <= lit(0, width: 8)
    dffe_nresum_err2_tail_en <= nresum_err_tail_wr_g_2_2
    nresum_err2_tail <= dffe_nresum_err2_tail_q
    dffe_nresum_err2_tail_si <= lit(0, width: 8)
    dffe_cpu_mondo3_head_en <= cpu_mondo_head_wr_g_3_3
    cpu_mondo3_head <= dffe_cpu_mondo3_head_q
    dffe_cpu_mondo3_head_si <= lit(0, width: 8)
    dffe_cpu_mondo3_tail_en <= cpu_mondo_tail_wr_g_3_3
    cpu_mondo3_tail <= dffe_cpu_mondo3_tail_q
    dffe_cpu_mondo3_tail_si <= lit(0, width: 8)
    dffe_dev_mondo3_head_en <= dev_mondo_head_wr_g_3_3
    dev_mondo3_head <= dffe_dev_mondo3_head_q
    dffe_dev_mondo3_head_si <= lit(0, width: 8)
    dffe_dev_mondo3_tail_en <= dev_mondo_tail_wr_g_3_3
    dev_mondo3_tail <= dffe_dev_mondo3_tail_q
    dffe_dev_mondo3_tail_si <= lit(0, width: 8)
    dffe_resum_err3_head_en <= resum_err_head_wr_g_3_3
    resum_err3_head <= dffe_resum_err3_head_q
    dffe_resum_err3_head_si <= lit(0, width: 8)
    dffe_resum_err3_tail_en <= resum_err_tail_wr_g_3_3
    resum_err3_tail <= dffe_resum_err3_tail_q
    dffe_resum_err3_tail_si <= lit(0, width: 8)
    dffe_nresum_err3_head_en <= nresum_err_head_wr_g_3_3
    nresum_err3_head <= dffe_nresum_err3_head_q
    dffe_nresum_err3_head_si <= lit(0, width: 8)
    dffe_nresum_err3_tail_en <= nresum_err_tail_wr_g_3_3
    nresum_err3_tail <= dffe_nresum_err3_tail_q
    dffe_nresum_err3_tail_si <= lit(0, width: 8)
    cpu_mondo_hd_rdata <= mx_cpu_mondo_head_dout
    mx_cpu_mondo_head_sel0 <= cpu_mondo_head_rd_g_0_0
    mx_cpu_mondo_head_sel1 <= cpu_mondo_head_rd_g_1_1
    mx_cpu_mondo_head_sel2 <= cpu_mondo_head_rd_g_2_2
    mx_cpu_mondo_head_sel3 <= cpu_mondo_head_rd_g_3_3
    cpu_mondo_ta_rdata <= mx_cpu_mondo_tail_dout
    mx_cpu_mondo_tail_sel0 <= cpu_mondo_tail_rd_g_0_0
    mx_cpu_mondo_tail_sel1 <= cpu_mondo_tail_rd_g_1_1
    mx_cpu_mondo_tail_sel2 <= cpu_mondo_tail_rd_g_2_2
    mx_cpu_mondo_tail_sel3 <= cpu_mondo_tail_rd_g_3_3
    dev_mondo_hd_rdata <= mx_dev_mondo_head_dout
    mx_dev_mondo_head_sel0 <= dev_mondo_head_rd_g_0_0
    mx_dev_mondo_head_sel1 <= dev_mondo_head_rd_g_1_1
    mx_dev_mondo_head_sel2 <= dev_mondo_head_rd_g_2_2
    mx_dev_mondo_head_sel3 <= dev_mondo_head_rd_g_3_3
    dev_mondo_ta_rdata <= mx_dev_mondo_tail_dout
    mx_dev_mondo_tail_sel0 <= dev_mondo_tail_rd_g_0_0
    mx_dev_mondo_tail_sel1 <= dev_mondo_tail_rd_g_1_1
    mx_dev_mondo_tail_sel2 <= dev_mondo_tail_rd_g_2_2
    mx_dev_mondo_tail_sel3 <= dev_mondo_tail_rd_g_3_3
    resum_err_hd_rdata <= mx_resum_err_head_dout
    mx_resum_err_head_sel0 <= resum_err_head_rd_g_0_0
    mx_resum_err_head_sel1 <= resum_err_head_rd_g_1_1
    mx_resum_err_head_sel2 <= resum_err_head_rd_g_2_2
    mx_resum_err_head_sel3 <= resum_err_head_rd_g_3_3
    resum_err_ta_rdata <= mx_resum_err_tail_dout
    mx_resum_err_tail_sel0 <= resum_err_tail_rd_g_0_0
    mx_resum_err_tail_sel1 <= resum_err_tail_rd_g_1_1
    mx_resum_err_tail_sel2 <= resum_err_tail_rd_g_2_2
    mx_resum_err_tail_sel3 <= resum_err_tail_rd_g_3_3
    nresum_err_hd_rdata <= mx_nresum_err_head_dout
    mx_nresum_err_head_sel0 <= nresum_err_head_rd_g_0_0
    mx_nresum_err_head_sel1 <= nresum_err_head_rd_g_1_1
    mx_nresum_err_head_sel2 <= nresum_err_head_rd_g_2_2
    mx_nresum_err_head_sel3 <= nresum_err_head_rd_g_3_3
    nresum_err_ta_rdata <= mx_nresum_err_tail_dout
    mx_nresum_err_tail_sel0 <= nresum_err_tail_rd_g_0_0
    mx_nresum_err_tail_sel1 <= nresum_err_tail_rd_g_1_1
    mx_nresum_err_tail_sel2 <= nresum_err_tail_rd_g_2_2
    mx_nresum_err_tail_sel3 <= nresum_err_tail_rd_g_3_3
    asi_queue_rdata1_g <= mx1_asi_queue_rdata_dout
    mx1_asi_queue_rdata_sel0 <= asi_qrdata_mx1_sel_0_0
    mx1_asi_queue_rdata_sel1 <= cpu_mondo_ta_rd_g
    mx1_asi_queue_rdata_sel2 <= dev_mondo_hd_rd_g
    mx1_asi_queue_rdata_sel3 <= dev_mondo_ta_rd_g
    asi_queue_rdata2_g <= mx2_asi_queue_rdata_dout
    mx2_asi_queue_rdata_sel0 <= asi_qrdata_mx2_sel_0_0
    mx2_asi_queue_rdata_sel1 <= resum_err_ta_rd_g
    mx2_asi_queue_rdata_sel2 <= nresum_err_hd_rd_g
    mx2_asi_queue_rdata_sel3 <= nresum_err_ta_rd_g
    tlu_asi_queue_rdata_g <= mx_tlu_asi_queue_rdata_dout
    mx_tlu_asi_queue_rdata_sel1 <= (~asi_qrdata_mx_sel2)
    dffr_asi_scpd_rw_ctls_din <= cat(asi_hscpd_rw_e, asi_scpd_rw_e)
    asi_scpd_rw_m <= dffr_asi_scpd_rw_ctls_q[0]
    asi_hscpd_rw_m <= dffr_asi_scpd_rw_ctls_q[1]
    dffr_asi_scpd_rw_ctls_si <= lit(0, width: 2)
    scpd_addr_va_g <= dff_scpd_addr_va_g_q
    dff_scpd_addr_va_g_si <= lit(0, width: 3)
    dffr_scpd_ill_va_g_si <= lit(0, width: 1)
    dffr_asi_scpd_rw_vld_g_si <= lit(0, width: 1)
    dffr_asi_ld_addr_vld_g_si <= lit(0, width: 1)
    tlu_hyper_lite_0_0 <= (tlu_hpstate_priv[0] | ((~tlu_hpstate_enb[0]) & tlu_pstate_priv[0]))
    tlu_hyper_lite_1_1 <= (tlu_hpstate_priv[1] | ((~tlu_hpstate_enb[1]) & tlu_pstate_priv[1]))
    tlu_hyper_lite_2_2 <= (tlu_hpstate_priv[2] | ((~tlu_hpstate_enb[2]) & tlu_pstate_priv[2]))
    tlu_hyper_lite_3_3 <= (tlu_hpstate_priv[3] | ((~tlu_hpstate_enb[3]) & tlu_pstate_priv[3]))
    tlu_hyper_lite <= cat(tlu_hyper_lite_3_3, tlu_hyper_lite_2_2, tlu_hyper_lite_1_1, tlu_hyper_lite_0_0)
    thread_sel_id_e_0_0 <= ((~thrid_e[1]) & (~thrid_e[0]))
    thread_sel_id_e_1_1 <= ((~thrid_e[1]) & thrid_e[0])
    thread_sel_id_e_2_2 <= (thrid_e[1] & (~thrid_e[0]))
    thread_sel_id_e_3_3 <= (thrid_e[1] & thrid_e[0])
    thread_sel_id_e <= cat(thread_sel_id_e_3_3, thread_sel_id_e_2_2, thread_sel_id_e_1_1, thread_sel_id_e_0_0)
    tlu_local_thrid_g_0_0 <= (~reduce_or(thrid_g))
    tlu_local_thrid_g_1_1 <= ((~thrid_g[1]) & thrid_g[0])
    tlu_local_thrid_g_2_2 <= (thrid_g[1] & (~thrid_g[0]))
    tlu_local_thrid_g_3_3 <= reduce_and(thrid_g)
    tlu_local_thrid_g <= cat(tlu_local_thrid_g_3_3, tlu_local_thrid_g_2_2, tlu_local_thrid_g_1_1, tlu_local_thrid_g_0_0)
    tlu_hyperv_rdpr_sel <= cat(htba_rw_e, htstate_rw_e, hpstate_rw_e, hintp_rw_e, gl_rw_e)
    maxstl_gl_wr_sel_0_0 <= ((~tlu_hyper_lite_0_0) & (tlu_wsr_data_w_global > lit(2, width: 4)))
    maxstl_gl_wr_sel_1_1 <= ((~tlu_hyper_lite_1_1) & (tlu_wsr_data_w_global > lit(2, width: 4)))
    maxstl_gl_wr_sel_2_2 <= ((~tlu_hyper_lite_2_2) & (tlu_wsr_data_w_global > lit(2, width: 4)))
    maxstl_gl_wr_sel_3_3 <= ((~tlu_hyper_lite_3_3) & (tlu_wsr_data_w_global > lit(2, width: 4)))
    maxstl_gl_wr_sel <= cat(maxstl_gl_wr_sel_3_3, maxstl_gl_wr_sel_2_2, maxstl_gl_wr_sel_1_1, maxstl_gl_wr_sel_0_0)
    maxstl_gl_dnrtry_sel_0_0 <= ((~tlu_hyper_lite_0_0) & reduce_and(tlu_dnrtry_global_g))
    maxstl_gl_dnrtry_sel_1_1 <= ((~tlu_hyper_lite_1_1) & reduce_and(tlu_dnrtry_global_g))
    maxstl_gl_dnrtry_sel_2_2 <= ((~tlu_hyper_lite_2_2) & reduce_and(tlu_dnrtry_global_g))
    maxstl_gl_dnrtry_sel_3_3 <= ((~tlu_hyper_lite_3_3) & reduce_and(tlu_dnrtry_global_g))
    maxstl_gl_dnrtry_sel <= cat(
      maxstl_gl_dnrtry_sel_3_3, maxstl_gl_dnrtry_sel_2_2, maxstl_gl_dnrtry_sel_1_1,
      maxstl_gl_dnrtry_sel_0_0
    )
    maxgl_gl_wr_sel_0_0 <= (tlu_hyper_lite_0_0 & (tlu_wsr_data_w_global > lit(3, width: 4)))
    maxgl_gl_wr_sel_1_1 <= (tlu_hyper_lite_1_1 & (tlu_wsr_data_w_global > lit(3, width: 4)))
    maxgl_gl_wr_sel_2_2 <= (tlu_hyper_lite_2_2 & (tlu_wsr_data_w_global > lit(3, width: 4)))
    maxgl_gl_wr_sel_3_3 <= (tlu_hyper_lite_3_3 & (tlu_wsr_data_w_global > lit(3, width: 4)))
    maxgl_gl_wr_sel <= cat(maxgl_gl_wr_sel_3_3, maxgl_gl_wr_sel_2_2, maxgl_gl_wr_sel_1_1, maxgl_gl_wr_sel_0_0)
    gl_incr_sel_w2_0_0 <= (tlu_thrd_traps_w2[0] & (~(gl_lvl0_at_maxgl | (gl_lvl0_at_maxstl & tlu_select_tba_w2))))
    gl_incr_sel_w2_1_1 <= (tlu_thrd_traps_w2[1] & (~(gl_lvl1_at_maxgl | (gl_lvl1_at_maxstl & tlu_select_tba_w2))))
    gl_incr_sel_w2_2_2 <= (tlu_thrd_traps_w2[2] & (~(gl_lvl2_at_maxgl | (gl_lvl2_at_maxstl & tlu_select_tba_w2))))
    gl_incr_sel_w2_3_3 <= (tlu_thrd_traps_w2[3] & (~(gl_lvl3_at_maxgl | (gl_lvl3_at_maxstl & tlu_select_tba_w2))))
    gl_incr_sel_w2 <= cat(gl_incr_sel_w2_3_3, gl_incr_sel_w2_2_2, gl_incr_sel_w2_1_1, gl_incr_sel_w2_0_0)
    gl_update_sel_g_0_0 <= (((((gl_rw_g & wsr_inst_g) & thread_sel_id_g[0]) | local_rst) | por_rstint0_g) | tlu_dnrtry0_inst_g)
    gl_update_sel_g_1_1 <= (((((gl_rw_g & wsr_inst_g) & thread_sel_id_g[1]) | local_rst) | por_rstint1_g) | tlu_dnrtry1_inst_g)
    gl_update_sel_g_2_2 <= (((((gl_rw_g & wsr_inst_g) & thread_sel_id_g[2]) | local_rst) | por_rstint2_g) | tlu_dnrtry2_inst_g)
    gl_update_sel_g_3_3 <= (((((gl_rw_g & wsr_inst_g) & thread_sel_id_g[3]) | local_rst) | por_rstint3_g) | tlu_dnrtry3_inst_g)
    gl_update_sel_g <= cat(gl_update_sel_g_3_3, gl_update_sel_g_2_2, gl_update_sel_g_1_1, gl_update_sel_g_0_0)
    gl_priv_max_sel_w2_0_0 <= ((gl_lvl0_at_maxgl & tlu_select_tba_w2) & tlu_thrd_traps_w2[0])
    gl_priv_max_sel_w2_1_1 <= ((gl_lvl1_at_maxgl & tlu_select_tba_w2) & tlu_thrd_traps_w2[1])
    gl_priv_max_sel_w2_2_2 <= ((gl_lvl2_at_maxgl & tlu_select_tba_w2) & tlu_thrd_traps_w2[2])
    gl_priv_max_sel_w2_3_3 <= ((gl_lvl3_at_maxgl & tlu_select_tba_w2) & tlu_thrd_traps_w2[3])
    gl_priv_max_sel_w2 <= cat(
      gl_priv_max_sel_w2_3_3, gl_priv_max_sel_w2_2_2, gl_priv_max_sel_w2_1_1, gl_priv_max_sel_w2_0_0
    )
    agp_thrid_w2_0_0 <= (((~tlu_agp_tid_w2[0]) & (~tlu_agp_tid_w2[1])) & gl0_en)
    agp_thrid_w2_1_1 <= ((tlu_agp_tid_w2[0] & (~tlu_agp_tid_w2[1])) & gl1_en)
    agp_thrid_w2_2_2 <= (((~tlu_agp_tid_w2[0]) & tlu_agp_tid_w2[1]) & gl2_en)
    agp_thrid_w2_3_3 <= ((tlu_agp_tid_w2[0] & tlu_agp_tid_w2[1]) & gl3_en)
    agp_thrid_w2 <= cat(agp_thrid_w2_3_3, agp_thrid_w2_2_2, agp_thrid_w2_1_1, agp_thrid_w2_0_0)
    tlu_hpstate_din_sel0_0_0 <= (dnrtry_inst_w2[0] & (~rst_tri_en))
    tlu_hpstate_din_sel0_1_1 <= ((((hpstate_rw_w2 & wsr_inst_w2) & (~rst_tri_en)) & (~tlu_hpstate_din_sel0_0_0)) & thread_sel_id_w2[0])
    tlu_hpstate_din_sel0 <= cat(tlu_hpstate_din_sel0_1_1, tlu_hpstate_din_sel0_0_0)
    update_hpstate_g_0_0 <= (tlu_dnrtry0_inst_g | ((hpstate_rw_g & wsr_inst_g) & thread_sel_id_g[0]))
    update_hpstate_g_1_1 <= (tlu_dnrtry1_inst_g | ((hpstate_rw_g & wsr_inst_g) & thread_sel_id_g[1]))
    update_hpstate_g_2_2 <= (tlu_dnrtry2_inst_g | ((hpstate_rw_g & wsr_inst_g) & thread_sel_id_g[2]))
    update_hpstate_g_3_3 <= (tlu_dnrtry3_inst_g | ((hpstate_rw_g & wsr_inst_g) & thread_sel_id_g[3]))
    update_hpstate_g <= cat(update_hpstate_g_3_3, update_hpstate_g_2_2, update_hpstate_g_1_1, update_hpstate_g_0_0)
    tlu_update_hpstate_l_w2_0_0 <= (~((update_hpstate_w2[0] | local_rst) | tlu_thrd_traps_w2[0]))
    tlu_update_hpstate_l_w2_1_1 <= (~((update_hpstate_w2[1] | local_rst) | tlu_thrd_traps_w2[1]))
    tlu_update_hpstate_l_w2_2_2 <= (~((update_hpstate_w2[2] | local_rst) | tlu_thrd_traps_w2[2]))
    tlu_update_hpstate_l_w2_3_3 <= (~((update_hpstate_w2[3] | local_rst) | tlu_thrd_traps_w2[3]))
    tlu_update_hpstate_l_w2 <= cat(
      tlu_update_hpstate_l_w2_3_3, tlu_update_hpstate_l_w2_2_2, tlu_update_hpstate_l_w2_1_1,
      tlu_update_hpstate_l_w2_0_0
    )
    tlu_hpstate_din_sel1_0_0 <= (dnrtry_inst_w2[1] & (~rst_tri_en))
    tlu_hpstate_din_sel1_1_1 <= ((((hpstate_rw_w2 & wsr_inst_w2) & (~rst_tri_en)) & (~tlu_hpstate_din_sel1_0_0)) & thread_sel_id_w2[1])
    tlu_hpstate_din_sel1 <= cat(tlu_hpstate_din_sel1_1_1, tlu_hpstate_din_sel1_0_0)
    tlu_hpstate_din_sel2_0_0 <= (dnrtry_inst_w2[2] & (~rst_tri_en))
    tlu_hpstate_din_sel2_1_1 <= ((((hpstate_rw_w2 & wsr_inst_w2) & (~rst_tri_en)) & (~tlu_hpstate_din_sel2_0_0)) & thread_sel_id_w2[2])
    tlu_hpstate_din_sel2 <= cat(tlu_hpstate_din_sel2_1_1, tlu_hpstate_din_sel2_0_0)
    tlu_hpstate_din_sel3_0_0 <= (dnrtry_inst_w2[3] & (~rst_tri_en))
    tlu_hpstate_din_sel3_1_1 <= ((((hpstate_rw_w2 & wsr_inst_w2) & (~tlu_hpstate_din_sel3_0_0)) & (~rst_tri_en)) & thread_sel_id_w2[3])
    tlu_hpstate_din_sel3 <= cat(tlu_hpstate_din_sel3_1_1, tlu_hpstate_din_sel3_0_0)
    htickcmp_intdis_en_0_0 <= ((((htickcmp_rw_g & wsr_inst_g) & thread_sel_id_g[0]) | local_rst) | por_rstint0_g)
    htickcmp_intdis_en_1_1 <= ((((htickcmp_rw_g & wsr_inst_g) & thread_sel_id_g[1]) | local_rst) | por_rstint1_g)
    htickcmp_intdis_en_2_2 <= ((((htickcmp_rw_g & wsr_inst_g) & thread_sel_id_g[2]) | local_rst) | por_rstint2_g)
    htickcmp_intdis_en_3_3 <= ((((htickcmp_rw_g & wsr_inst_g) & thread_sel_id_g[3]) | local_rst) | por_rstint3_g)
    htickcmp_intdis_en <= cat(
      htickcmp_intdis_en_3_3, htickcmp_intdis_en_2_2, htickcmp_intdis_en_1_1, htickcmp_intdis_en_0_0
    )
    tlu_set_hintp_sel_g_0_0 <= ((~htick_intdis0) & tlu_tickcmp_sel[0])
    tlu_set_hintp_sel_g_1_1 <= ((~htick_intdis1) & tlu_tickcmp_sel[1])
    tlu_set_hintp_sel_g_2_2 <= ((~htick_intdis2) & tlu_tickcmp_sel[2])
    tlu_set_hintp_sel_g_3_3 <= ((~htick_intdis3) & tlu_tickcmp_sel[3])
    tlu_set_hintp_sel_g <= cat(
      tlu_set_hintp_sel_g_3_3, tlu_set_hintp_sel_g_2_2, tlu_set_hintp_sel_g_1_1,
      tlu_set_hintp_sel_g_0_0
    )
    tlu_wr_hintp_g_0_0 <= (((hintp_rw_g & wsr_inst_g) & thread_sel_id_g[0]) | local_rst)
    tlu_wr_hintp_g_1_1 <= (((hintp_rw_g & wsr_inst_g) & thread_sel_id_g[1]) | local_rst)
    tlu_wr_hintp_g_2_2 <= (((hintp_rw_g & wsr_inst_g) & thread_sel_id_g[2]) | local_rst)
    tlu_wr_hintp_g_3_3 <= (((hintp_rw_g & wsr_inst_g) & thread_sel_id_g[3]) | local_rst)
    tlu_wr_hintp_g <= cat(tlu_wr_hintp_g_3_3, tlu_wr_hintp_g_2_2, tlu_wr_hintp_g_1_1, tlu_wr_hintp_g_0_0)
    tlu_htba_en_l_0_0 <= (~((htba_rw_g & wsr_inst_g) & thread_sel_id_g[0]))
    tlu_htba_en_l_1_1 <= (~((htba_rw_g & wsr_inst_g) & thread_sel_id_g[1]))
    tlu_htba_en_l_2_2 <= (~((htba_rw_g & wsr_inst_g) & thread_sel_id_g[2]))
    tlu_htba_en_l_3_3 <= (~((htba_rw_g & wsr_inst_g) & thread_sel_id_g[3]))
    tlu_htba_en_l <= cat(tlu_htba_en_l_3_3, tlu_htba_en_l_2_2, tlu_htba_en_l_1_1, tlu_htba_en_l_0_0)
    inc_ind_asi_wr_inrr_0_0 <= (((asi_inrr_rw_g & asi_queue_write_uf_g) & (~local_flush_all_w)) & thread_sel_id_g[0])
    inc_ind_asi_wr_inrr_1_1 <= (((asi_inrr_rw_g & asi_queue_write_uf_g) & (~local_flush_all_w)) & thread_sel_id_g[1])
    inc_ind_asi_wr_inrr_2_2 <= (((asi_inrr_rw_g & asi_queue_write_uf_g) & (~local_flush_all_w)) & thread_sel_id_g[2])
    inc_ind_asi_wr_inrr_3_3 <= (((asi_inrr_rw_g & asi_queue_write_uf_g) & (~local_flush_all_w)) & thread_sel_id_g[3])
    inc_ind_asi_wr_inrr <= cat(
      inc_ind_asi_wr_inrr_3_3, inc_ind_asi_wr_inrr_2_2, inc_ind_asi_wr_inrr_1_1,
      inc_ind_asi_wr_inrr_0_0
    )
    inc_ind_asi_wr_indr_0_0 <= (((asi_indr_rw_g & (~local_flush_all_w)) & asi_queue_write_uf_g) & thread_sel_id_g[0])
    inc_ind_asi_wr_indr_1_1 <= (((asi_indr_rw_g & (~local_flush_all_w)) & asi_queue_write_uf_g) & thread_sel_id_g[1])
    inc_ind_asi_wr_indr_2_2 <= (((asi_indr_rw_g & (~local_flush_all_w)) & asi_queue_write_uf_g) & thread_sel_id_g[2])
    inc_ind_asi_wr_indr_3_3 <= (((asi_indr_rw_g & (~local_flush_all_w)) & asi_queue_write_uf_g) & thread_sel_id_g[3])
    inc_ind_asi_wr_indr <= cat(
      inc_ind_asi_wr_indr_3_3, inc_ind_asi_wr_indr_2_2, inc_ind_asi_wr_indr_1_1,
      inc_ind_asi_wr_indr_0_0
    )
    inc_ind_asi_rd_invr_0_0 <= (((asi_invr_rw_g & asi_queue_read_g) & (~local_flush_all_w)) & thread_sel_id_g[0])
    inc_ind_asi_rd_invr_1_1 <= (((asi_invr_rw_g & asi_queue_read_g) & (~local_flush_all_w)) & thread_sel_id_g[1])
    inc_ind_asi_rd_invr_2_2 <= (((asi_invr_rw_g & asi_queue_read_g) & (~local_flush_all_w)) & thread_sel_id_g[2])
    inc_ind_asi_rd_invr_3_3 <= (((asi_invr_rw_g & asi_queue_read_g) & (~local_flush_all_w)) & thread_sel_id_g[3])
    inc_ind_asi_rd_invr <= cat(
      inc_ind_asi_rd_invr_3_3, inc_ind_asi_rd_invr_2_2, inc_ind_asi_rd_invr_1_1,
      inc_ind_asi_rd_invr_0_0
    )
    cpu_mondo_head_rd_g_0_0 <= (~reduce_or(cat(cpu_mondo_head_rd_g_3_3, cpu_mondo_head_rd_g_2_2, cpu_mondo_head_rd_g_1_1)))
    cpu_mondo_head_rd_g_1_1 <= (((asi_queue_read_g & cpu_mondo_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[1])
    cpu_mondo_head_rd_g_2_2 <= (((asi_queue_read_g & cpu_mondo_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[2])
    cpu_mondo_head_rd_g_3_3 <= (((asi_queue_read_g & cpu_mondo_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[3])
    cpu_mondo_head_rd_g <= cat(
      cpu_mondo_head_rd_g_3_3, cpu_mondo_head_rd_g_2_2, cpu_mondo_head_rd_g_1_1,
      cpu_mondo_head_rd_g_0_0
    )
    cpu_mondo_head_wr_g_0_0 <= (((((~local_flush_all_w) & asi_queue_write_uf_g) & cpu_mondo_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[0])
    cpu_mondo_head_wr_g_1_1 <= (((((~local_flush_all_w) & asi_queue_write_uf_g) & cpu_mondo_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[1])
    cpu_mondo_head_wr_g_2_2 <= (((((~local_flush_all_w) & asi_queue_write_uf_g) & cpu_mondo_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[2])
    cpu_mondo_head_wr_g_3_3 <= (((((~local_flush_all_w) & asi_queue_write_uf_g) & cpu_mondo_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[3])
    cpu_mondo_head_wr_g <= cat(
      cpu_mondo_head_wr_g_3_3, cpu_mondo_head_wr_g_2_2, cpu_mondo_head_wr_g_1_1,
      cpu_mondo_head_wr_g_0_0
    )
    cpu_mondo_tail_rd_g_0_0 <= (~reduce_or(cat(cpu_mondo_tail_rd_g_3_3, cpu_mondo_tail_rd_g_2_2, cpu_mondo_tail_rd_g_1_1)))
    cpu_mondo_tail_rd_g_1_1 <= (((asi_queue_read_g & cpu_mondo_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[1])
    cpu_mondo_tail_rd_g_2_2 <= (((asi_queue_read_g & cpu_mondo_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[2])
    cpu_mondo_tail_rd_g_3_3 <= (((asi_queue_read_g & cpu_mondo_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[3])
    cpu_mondo_tail_rd_g <= cat(
      cpu_mondo_tail_rd_g_3_3, cpu_mondo_tail_rd_g_2_2, cpu_mondo_tail_rd_g_1_1,
      cpu_mondo_tail_rd_g_0_0
    )
    cpu_mondo_tail_wr_g_0_0 <= (((((~local_flush_all_w) & asi_queue_write_uf_g) & cpu_mondo_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[0])
    cpu_mondo_tail_wr_g_1_1 <= (((((~local_flush_all_w) & asi_queue_write_uf_g) & cpu_mondo_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[1])
    cpu_mondo_tail_wr_g_2_2 <= (((((~local_flush_all_w) & asi_queue_write_uf_g) & cpu_mondo_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[2])
    cpu_mondo_tail_wr_g_3_3 <= (((((~local_flush_all_w) & asi_queue_write_uf_g) & cpu_mondo_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[3])
    cpu_mondo_tail_wr_g <= cat(
      cpu_mondo_tail_wr_g_3_3, cpu_mondo_tail_wr_g_2_2, cpu_mondo_tail_wr_g_1_1,
      cpu_mondo_tail_wr_g_0_0
    )
    dev_mondo_head_rd_g_0_0 <= (~reduce_or(cat(dev_mondo_head_rd_g_3_3, dev_mondo_head_rd_g_2_2, dev_mondo_head_rd_g_1_1)))
    dev_mondo_head_rd_g_1_1 <= (((asi_queue_read_g & dev_mondo_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[1])
    dev_mondo_head_rd_g_2_2 <= (((asi_queue_read_g & dev_mondo_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[2])
    dev_mondo_head_rd_g_3_3 <= (((asi_queue_read_g & dev_mondo_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[3])
    dev_mondo_head_rd_g <= cat(
      dev_mondo_head_rd_g_3_3, dev_mondo_head_rd_g_2_2, dev_mondo_head_rd_g_1_1,
      dev_mondo_head_rd_g_0_0
    )
    dev_mondo_head_wr_g_0_0 <= (((((~local_flush_all_w) & asi_queue_write_uf_g) & dev_mondo_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[0])
    dev_mondo_head_wr_g_1_1 <= (((((~local_flush_all_w) & asi_queue_write_uf_g) & dev_mondo_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[1])
    dev_mondo_head_wr_g_2_2 <= (((((~local_flush_all_w) & asi_queue_write_uf_g) & dev_mondo_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[2])
    dev_mondo_head_wr_g_3_3 <= (((((~local_flush_all_w) & asi_queue_write_uf_g) & dev_mondo_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[3])
    dev_mondo_head_wr_g <= cat(
      dev_mondo_head_wr_g_3_3, dev_mondo_head_wr_g_2_2, dev_mondo_head_wr_g_1_1,
      dev_mondo_head_wr_g_0_0
    )
    dev_mondo_tail_rd_g_0_0 <= (~reduce_or(cat(dev_mondo_tail_rd_g_3_3, dev_mondo_tail_rd_g_2_2, dev_mondo_tail_rd_g_1_1)))
    dev_mondo_tail_rd_g_1_1 <= (((asi_queue_read_g & dev_mondo_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[1])
    dev_mondo_tail_rd_g_2_2 <= (((asi_queue_read_g & dev_mondo_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[2])
    dev_mondo_tail_rd_g_3_3 <= (((asi_queue_read_g & dev_mondo_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[3])
    dev_mondo_tail_rd_g <= cat(
      dev_mondo_tail_rd_g_3_3, dev_mondo_tail_rd_g_2_2, dev_mondo_tail_rd_g_1_1,
      dev_mondo_tail_rd_g_0_0
    )
    dev_mondo_tail_wr_g_0_0 <= (((((~local_flush_all_w) & asi_queue_write_uf_g) & dev_mondo_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[0])
    dev_mondo_tail_wr_g_1_1 <= (((((~local_flush_all_w) & asi_queue_write_uf_g) & dev_mondo_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[1])
    dev_mondo_tail_wr_g_2_2 <= (((((~local_flush_all_w) & asi_queue_write_uf_g) & dev_mondo_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[2])
    dev_mondo_tail_wr_g_3_3 <= (((((~local_flush_all_w) & asi_queue_write_uf_g) & dev_mondo_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[3])
    dev_mondo_tail_wr_g <= cat(
      dev_mondo_tail_wr_g_3_3, dev_mondo_tail_wr_g_2_2, dev_mondo_tail_wr_g_1_1,
      dev_mondo_tail_wr_g_0_0
    )
    resum_err_head_rd_g_0_0 <= (~reduce_or(cat(resum_err_head_rd_g_3_3, resum_err_head_rd_g_2_2, resum_err_head_rd_g_1_1)))
    resum_err_head_rd_g_1_1 <= (((asi_queue_read_g & resum_err_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[1])
    resum_err_head_rd_g_2_2 <= (((asi_queue_read_g & resum_err_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[2])
    resum_err_head_rd_g_3_3 <= (((asi_queue_read_g & resum_err_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[3])
    resum_err_head_rd_g <= cat(
      resum_err_head_rd_g_3_3, resum_err_head_rd_g_2_2, resum_err_head_rd_g_1_1,
      resum_err_head_rd_g_0_0
    )
    resum_err_head_wr_g_0_0 <= (((asi_queue_write_g & resum_err_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[0])
    resum_err_head_wr_g_1_1 <= (((asi_queue_write_g & resum_err_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[1])
    resum_err_head_wr_g_2_2 <= (((asi_queue_write_g & resum_err_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[2])
    resum_err_head_wr_g_3_3 <= (((asi_queue_write_g & resum_err_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[3])
    resum_err_head_wr_g <= cat(
      resum_err_head_wr_g_3_3, resum_err_head_wr_g_2_2, resum_err_head_wr_g_1_1,
      resum_err_head_wr_g_0_0
    )
    resum_err_tail_rd_g_0_0 <= (~reduce_or(cat(resum_err_tail_rd_g_3_3, resum_err_tail_rd_g_2_2, resum_err_tail_rd_g_1_1)))
    resum_err_tail_rd_g_1_1 <= (((asi_queue_read_g & resum_err_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[1])
    resum_err_tail_rd_g_2_2 <= (((asi_queue_read_g & resum_err_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[2])
    resum_err_tail_rd_g_3_3 <= (((asi_queue_read_g & resum_err_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[3])
    resum_err_tail_rd_g <= cat(
      resum_err_tail_rd_g_3_3, resum_err_tail_rd_g_2_2, resum_err_tail_rd_g_1_1,
      resum_err_tail_rd_g_0_0
    )
    resum_err_tail_wr_g_0_0 <= (((asi_queue_write_g & resum_err_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[0])
    resum_err_tail_wr_g_1_1 <= (((asi_queue_write_g & resum_err_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[1])
    resum_err_tail_wr_g_2_2 <= (((asi_queue_write_g & resum_err_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[2])
    resum_err_tail_wr_g_3_3 <= (((asi_queue_write_g & resum_err_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[3])
    resum_err_tail_wr_g <= cat(
      resum_err_tail_wr_g_3_3, resum_err_tail_wr_g_2_2, resum_err_tail_wr_g_1_1,
      resum_err_tail_wr_g_0_0
    )
    nresum_err_head_rd_g_0_0 <= (~reduce_or(cat(nresum_err_head_rd_g_3_3, nresum_err_head_rd_g_2_2, nresum_err_head_rd_g_1_1)))
    nresum_err_head_rd_g_1_1 <= (((asi_queue_read_g & nresum_err_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[1])
    nresum_err_head_rd_g_2_2 <= (((asi_queue_read_g & nresum_err_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[2])
    nresum_err_head_rd_g_3_3 <= (((asi_queue_read_g & nresum_err_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[3])
    nresum_err_head_rd_g <= cat(
      nresum_err_head_rd_g_3_3, nresum_err_head_rd_g_2_2, nresum_err_head_rd_g_1_1,
      nresum_err_head_rd_g_0_0
    )
    nresum_err_head_wr_g_0_0 <= (((asi_queue_write_g & nresum_err_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[0])
    nresum_err_head_wr_g_1_1 <= (((asi_queue_write_g & nresum_err_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[1])
    nresum_err_head_wr_g_2_2 <= (((asi_queue_write_g & nresum_err_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[2])
    nresum_err_head_wr_g_3_3 <= (((asi_queue_write_g & nresum_err_head_rw_g) & asi_queue_rw_g) & thread_sel_id_g[3])
    nresum_err_head_wr_g <= cat(
      nresum_err_head_wr_g_3_3, nresum_err_head_wr_g_2_2, nresum_err_head_wr_g_1_1,
      nresum_err_head_wr_g_0_0
    )
    nresum_err_tail_rd_g_0_0 <= (~reduce_or(cat(nresum_err_tail_rd_g_3_3, nresum_err_tail_rd_g_2_2, nresum_err_tail_rd_g_1_1)))
    nresum_err_tail_rd_g_1_1 <= (((asi_queue_read_g & nresum_err_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[1])
    nresum_err_tail_rd_g_2_2 <= (((asi_queue_read_g & nresum_err_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[2])
    nresum_err_tail_rd_g_3_3 <= (((asi_queue_read_g & nresum_err_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[3])
    nresum_err_tail_rd_g <= cat(
      nresum_err_tail_rd_g_3_3, nresum_err_tail_rd_g_2_2, nresum_err_tail_rd_g_1_1,
      nresum_err_tail_rd_g_0_0
    )
    nresum_err_tail_wr_g_0_0 <= (((asi_queue_write_g & nresum_err_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[0])
    nresum_err_tail_wr_g_1_1 <= (((asi_queue_write_g & nresum_err_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[1])
    nresum_err_tail_wr_g_2_2 <= (((asi_queue_write_g & nresum_err_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[2])
    nresum_err_tail_wr_g_3_3 <= (((asi_queue_write_g & nresum_err_tail_rw_g) & asi_queue_rw_g) & thread_sel_id_g[3])
    nresum_err_tail_wr_g <= cat(
      nresum_err_tail_wr_g_3_3, nresum_err_tail_wr_g_2_2, nresum_err_tail_wr_g_1_1,
      nresum_err_tail_wr_g_0_0
    )
    asi_qrdata_mx1_sel_0_0 <= (cpu_mondo_hd_rd_g | (~reduce_or(cat(dev_mondo_ta_rd_g, dev_mondo_hd_rd_g, cpu_mondo_ta_rd_g))))
    asi_qrdata_mx1_sel <= cat(dev_mondo_ta_rd_g, dev_mondo_hd_rd_g, cpu_mondo_ta_rd_g, asi_qrdata_mx1_sel_0_0)
    asi_qrdata_mx2_sel_0_0 <= (resum_err_hd_rd_g | (~reduce_or(cat(nresum_err_ta_rd_g, nresum_err_hd_rd_g, resum_err_ta_rd_g))))
    asi_qrdata_mx2_sel <= cat(nresum_err_ta_rd_g, nresum_err_hd_rd_g, resum_err_ta_rd_g, asi_qrdata_mx2_sel_0_0)
    tlu_cpu_mondo_cmp_0_0 <= reduce_or((cpu_mondo0_head ^ cpu_mondo0_tail))
    tlu_cpu_mondo_cmp_1_1 <= reduce_or((cpu_mondo1_head ^ cpu_mondo1_tail))
    tlu_cpu_mondo_cmp_2_2 <= reduce_or((cpu_mondo2_head ^ cpu_mondo2_tail))
    tlu_cpu_mondo_cmp_3_3 <= reduce_or((cpu_mondo3_head ^ cpu_mondo3_tail))
    tlu_cpu_mondo_cmp <= cat(tlu_cpu_mondo_cmp_3_3, tlu_cpu_mondo_cmp_2_2, tlu_cpu_mondo_cmp_1_1, tlu_cpu_mondo_cmp_0_0)
    tlu_dev_mondo_cmp_0_0 <= reduce_or((dev_mondo0_head ^ dev_mondo0_tail))
    tlu_dev_mondo_cmp_1_1 <= reduce_or((dev_mondo1_head ^ dev_mondo1_tail))
    tlu_dev_mondo_cmp_2_2 <= reduce_or((dev_mondo2_head ^ dev_mondo2_tail))
    tlu_dev_mondo_cmp_3_3 <= reduce_or((dev_mondo3_head ^ dev_mondo3_tail))
    tlu_dev_mondo_cmp <= cat(tlu_dev_mondo_cmp_3_3, tlu_dev_mondo_cmp_2_2, tlu_dev_mondo_cmp_1_1, tlu_dev_mondo_cmp_0_0)
    tlu_resum_err_cmp_0_0 <= reduce_or((resum_err0_head ^ resum_err0_tail))
    tlu_resum_err_cmp_1_1 <= reduce_or((resum_err1_head ^ resum_err1_tail))
    tlu_resum_err_cmp_2_2 <= reduce_or((resum_err2_head ^ resum_err2_tail))
    tlu_resum_err_cmp_3_3 <= reduce_or((resum_err3_head ^ resum_err3_tail))
    tlu_resum_err_cmp <= cat(tlu_resum_err_cmp_3_3, tlu_resum_err_cmp_2_2, tlu_resum_err_cmp_1_1, tlu_resum_err_cmp_0_0)
    so <= lit(0, width: 1)
  end
end
