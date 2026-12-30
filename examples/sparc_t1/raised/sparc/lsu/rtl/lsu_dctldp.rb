# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_dctldp.v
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

# design/sys/iop/sparc/lsu/rtl/lsu_dctldp.v:29 (fixed configuration)
class LsuDctldp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_dctldp"
  end

  output :so
  output :asi_d, width: 8
  output :lsu_excpctl_asi_state_m, width: 8
  output :lsu_dctl_asi_state_m, width: 8
  output :lsu_spu_asi_state_e, width: 8
  output :lsu_tlu_rsr_data_e, width: 8
  output :lsu_asi_state, width: 8
  output :lsu_asi_reg0, width: 8
  output :lsu_asi_reg1, width: 8
  output :lsu_asi_reg2, width: 8
  output :lsu_asi_reg3, width: 8
  output :lsu_t0_pctxt_state, width: 13
  output :lsu_t1_pctxt_state, width: 13
  output :lsu_t2_pctxt_state, width: 13
  output :lsu_t3_pctxt_state, width: 13
  output :lsu_tlu_dside_ctxt_m, width: 13
  output :lsu_tlu_pctxt_m, width: 13
  output :tlb_ctxt, width: 13
  output :lsu_pid_state0, width: 3
  output :lsu_pid_state1, width: 3
  output :lsu_pid_state2, width: 3
  output :lsu_pid_state3, width: 3
  output :lsu_dtlb_cam_pid_e, width: 3
  output :bist_ctl_reg_in, width: 7
  output :lsu_ifu_direct_map_l1
  output :dc_direct_map
  output :lsu_iobrdge_rd_data, width: 44
  output :lsu_ictag_mrgn, width: 4
  output :lsu_dctag_mrgn, width: 4
  output :lsu_mamem_mrgn, width: 4
  output :lsu_dtlb_mrgn, width: 8
  output :lsu_itlb_mrgn, width: 8
  output :lsu_local_ldxa_data_g, width: 48
  output :lsu_ldst_va_m, width: 13
  output :lsu_ldst_va_m_buf, width: 48
  output :lsu_tlu_ldst_va_m, width: 10
  output :lsu_tlu_tlb_asi_state_m, width: 8
  output :lsu_ifu_asi_state, width: 8
  output :lsu_tlu_tlb_ldst_va_m, width: 11
  output :lsu_tlu_tlb_dmp_va_m, width: 35
  output :lsu_ifu_asi_addr, width: 18
  output :lsu_diagnstc_wr_addr_e, width: 11
  output :lsu_diagnstc_dc_prty_invrt_e, width: 8
  output :lsu_ifu_err_addr, width: 44
  output :va_wtchpt_msk_match_m
  output :lsu_ldst_va_g, width: 8
  output :lsu_dp_ctl_reg0, width: 6
  output :lsu_dp_ctl_reg1, width: 6
  output :lsu_dp_ctl_reg2, width: 6
  output :lsu_dp_ctl_reg3, width: 6
  output :lsu_diagnstc_wr_way_e, width: 2
  output :lsu_diag_va_prty_invrt
  input :rclk
  input :rst_l
  input :si
  input :se
  input :async_tlb_index, width: 6
  input :lsu_dtlb_dmp_vld_e
  input :tlu_lsu_asi_m, width: 8
  input :exu_tlu_wsr_data_m, width: 8
  input :tlu_lsu_asi_update_g
  input :asi_state_wr_thrd, width: 4
  input :ifu_lsu_imm_asi_d, width: 8
  input :thread0_d
  input :thread1_d
  input :thread2_d
  input :thread3_d
  input :ifu_lsu_imm_asi_vld_d
  input :lsu_err_addr_sel, width: 3
  input :pctxt_state_wr_thrd, width: 4
  input :sctxt_state_wr_thrd, width: 4
  input :st_rs3_data_g, width: 33
  input :thread0_ctxt
  input :thread1_ctxt
  input :thread2_ctxt
  input :thread3_ctxt
  input :thread_pctxt
  input :thread_sctxt
  input :thread_actxt
  input :thread_default
  input :tlu_dtlb_tte_tag_w2, width: 13
  input :tlu_dtlb_tte_tag_b58t56, width: 3
  input :thread0_g
  input :thread1_g
  input :thread2_g
  input :thread3_g
  input :pid_state_wr_en, width: 4
  input :thread0_e
  input :thread1_e
  input :thread2_e
  input :thread3_e
  input :thread0_m
  input :thread1_m
  input :thread2_m
  input :thread3_m
  input :lsu_iobrdge_wr_data, width: 28
  input :dfture_tap_wr_mx_sel
  input :lctl_rst, width: 4
  input :lsu_ctl_state_wr_en, width: 4
  input :lsuctl_ctlbits_wr_en, width: 4
  input :dfture_tap_rd_en, width: 4
  input :bist_tap_wr_en
  input :bist_ctl_reg_out, width: 11
  input :mrgn_tap_wr_en
  input :ldiagctl_wr_en
  input :misc_ctl_sel_din, width: 4
  input :lsu_asi_sel_fmx1, width: 3
  input :lsu_asi_sel_fmx2, width: 3
  input :exu_lsu_ldst_va_e, width: 48
  input :tlb_access_en0_g
  input :tlb_access_en1_g
  input :tlb_access_en2_g
  input :tlb_access_en3_g
  input :tlb_access_sel_thrd0
  input :tlb_access_sel_thrd1
  input :tlb_access_sel_thrd2
  input :tlb_access_sel_default
  input :mrgnctl_wr_en
  input :lsu_dcfill_addr_e, width: 7
  input :lsu_error_pa_m, width: 29
  input :stb_ldst_byte_msk, width: 8
  input :lsu_diagnstc_va_sel, width: 4
  input :rst_tri_en

  wire :pctxt_state, width: 13
  wire :sctxt_state, width: 13
  wire :pid_state, width: 3
  wire :lsu_ctl_reg0, width: 14
  wire :lsu_ctl_reg1, width: 14
  wire :lsu_ctl_reg2, width: 14
  wire :lsu_ctl_reg3, width: 14
  wire :lsu_ctl_reg, width: 14
  wire :clk
  wire :tlu_lsu_asi_g, width: 8
  wire :exu_tlu_wsr_data_w, width: 8
  wire :asi_wr_din, width: 8
  wire :asi_state0, width: 8
  wire :asi0_state_clk
  wire :asi_state1, width: 8
  wire :asi1_state_clk
  wire :asi_state2, width: 8
  wire :asi2_state_clk
  wire :asi_state3, width: 8
  wire :asi3_state_clk
  wire :asi_state, width: 8
  wire :asi_state_e, width: 8
  wire :asi_state_m, width: 8
  wire :pctxt_state0, width: 13
  wire :pctxt_state1, width: 13
  wire :pctxt_state2, width: 13
  wire :pctxt_state3, width: 13
  wire :sctxt_state0, width: 13
  wire :sctxt_state1, width: 13
  wire :sctxt_state2, width: 13
  wire :sctxt_state3, width: 13
  wire :pctxt0_state_clk
  wire :pctxt1_state_clk
  wire :pctxt2_state_clk
  wire :pctxt3_state_clk
  wire :sctxt0_state_clk
  wire :sctxt1_state_clk
  wire :sctxt2_state_clk
  wire :sctxt3_state_clk
  wire :current_pctxt_e, width: 13
  wire :current_sctxt_e, width: 13
  wire :current_pctxt_m, width: 13
  wire :current_ctxt_e, width: 13
  wire :current_ctxt_m, width: 13
  wire :tlb_actxt, width: 13
  wire :thread_sel, width: 4
  wire :itrap_pctxt_e, width: 13
  wire :pid_state0, width: 3
  wire :pid_state1, width: 3
  wire :pid_state2, width: 3
  wire :pid_state3, width: 3
  wire :pid_state_din, width: 3
  wire :pid_state0_clk
  wire :pid_state1_clk
  wire :pid_state2_clk
  wire :pid_state3_clk
  wire :cam_pid_e, width: 3
  wire :lsu_ctl_reg_din, width: 10
  wire :lsu_ctl_reg_vw_din
  wire :lsu_ctl_reg_vr_din
  wire :lsu_ctl_reg_vm_din, width: 8
  wire :lsuctl_ctlbits_wr_data, width: 4
  wire :lsu_ctl_reg0_din, width: 10
  wire :lsu_ctl_state0_clk
  wire :lsuctl_ctlbits0_wr_data_din, width: 4
  wire :lsuctl_ctlbits0_clk
  wire :lsu_ctl_reg1_din, width: 10
  wire :lsu_ctl_state1_clk
  wire :lsuctl_ctlbits1_wr_data_din, width: 4
  wire :lsuctl_ctlbits1_clk
  wire :lsu_ctl_reg2_din, width: 10
  wire :lsu_ctl_state2_clk
  wire :lsuctl_ctlbits2_wr_data_din, width: 4
  wire :lsuctl_ctlbits2_clk
  wire :lsu_ctl_reg3_din, width: 10
  wire :lsu_ctl_state3_clk
  wire :lsuctl_ctlbits3_wr_data_din, width: 4
  wire :lsuctl_ctlbits3_clk
  wire :dfture_tap_rd_data, width: 4
  wire :va_wtchpt_mask, width: 8
  wire :mrgnctl_data_in, width: 28
  wire :spc_mrgnctl_data_in, width: 28
  wire :mrgn_ctl_reg, width: 28
  wire :mrgnctl_clk
  wire :ldiagctl_data_in, width: 2
  wire :ldiag_ctl_reg, width: 2
  wire :ldiagctl_clk
  wire :misc_ctl_reg, width: 44
  wire :misc_ctl_sel_q, width: 4
  wire :misc_ctl_sel, width: 4
  wire :ldxa_data_fmx1, width: 13
  wire :final_ldxa_data_g, width: 48
  wire :ldst_va_m, width: 48
  wire :ldst_va_g, width: 48
  wire :asi_state_g, width: 8
  wire :tlb_asi_state0, width: 8
  wire :tlb_asi_state1, width: 8
  wire :tlb_asi_state2, width: 8
  wire :tlb_asi_state3, width: 8
  wire :lngltncy_dmp_va, width: 35
  wire :ldst_va0, width: 48
  wire :tlb_access0_clk
  wire :ldst_va1, width: 48
  wire :tlb_access1_clk
  wire :ldst_va2, width: 48
  wire :tlb_access2_clk
  wire :ldst_va3, width: 48
  wire :tlb_access3_clk
  wire :ldst_va_dout, width: 48
  wire :lngltncy_ldst_va, width: 18
  wire :diagnstc_va_sel, width: 4
  wire :diag_va, width: 21
  wire :dcfill_addr_m, width: 7
  wire :dcfill_addr_g, width: 7
  wire :error_pa_g, width: 29
  wire :err_addr_g, width: 44
  wire :asi_stgw_q, width: 8
  wire :asi_stgw_si, width: 8
  wire :ff_wsr_data_w_q, width: 8
  wire :ff_wsr_data_w_si, width: 8
  wire :asi0_state_clkbuf_enb_l
  wire :asi0_state_clkbuf_tmb_l
  wire :asi0_state_ff_q, width: 8
  wire :asi0_state_ff_si, width: 8
  wire :asi1_state_clkbuf_enb_l
  wire :asi1_state_clkbuf_tmb_l
  wire :asi1_state_ff_q, width: 8
  wire :asi1_state_ff_si, width: 8
  wire :asi2_state_clkbuf_enb_l
  wire :asi2_state_clkbuf_tmb_l
  wire :asi2_state_ff_q, width: 8
  wire :asi2_state_ff_si, width: 8
  wire :asi3_state_clkbuf_enb_l
  wire :asi3_state_clkbuf_tmb_l
  wire :asi3_state_ff_q, width: 8
  wire :asi3_state_ff_si, width: 8
  wire :lsu_asi_mux_d_dout, width: 8
  wire :asistate_stge_q, width: 8
  wire :asistate_stge_si, width: 8
  wire :rdasi_stge_q, width: 8
  wire :rdasi_stge_si, width: 8
  wire :asistate_stgm_q, width: 8
  wire :asistate_stgm_si, width: 8
  wire :asistate_stgg_q, width: 8
  wire :asistate_stgg_si, width: 8
  wire :pctxt0_state_clkbuf_enb_l
  wire :pctxt0_state_clkbuf_tmb_l
  wire :pctxt_state0_ff_din, width: 13
  wire :pctxt_state0_ff_q, width: 13
  wire :pctxt_state0_ff_si, width: 13
  wire :pctxt1_state_clkbuf_enb_l
  wire :pctxt1_state_clkbuf_tmb_l
  wire :pctxt_state1_ff_din, width: 13
  wire :pctxt_state1_ff_q, width: 13
  wire :pctxt_state1_ff_si, width: 13
  wire :pctxt2_state_clkbuf_enb_l
  wire :pctxt2_state_clkbuf_tmb_l
  wire :pctxt_state2_ff_din, width: 13
  wire :pctxt_state2_ff_q, width: 13
  wire :pctxt_state2_ff_si, width: 13
  wire :pctxt3_state_clkbuf_enb_l
  wire :pctxt3_state_clkbuf_tmb_l
  wire :pctxt_state3_ff_din, width: 13
  wire :pctxt_state3_ff_q, width: 13
  wire :pctxt_state3_ff_si, width: 13
  wire :sctxt0_state_clkbuf_enb_l
  wire :sctxt0_state_clkbuf_tmb_l
  wire :sctxt_state0_ff_din, width: 13
  wire :sctxt_state0_ff_q, width: 13
  wire :sctxt_state0_ff_si, width: 13
  wire :sctxt1_state_clkbuf_enb_l
  wire :sctxt1_state_clkbuf_tmb_l
  wire :sctxt_state1_ff_din, width: 13
  wire :sctxt_state1_ff_q, width: 13
  wire :sctxt_state1_ff_si, width: 13
  wire :sctxt2_state_clkbuf_enb_l
  wire :sctxt2_state_clkbuf_tmb_l
  wire :sctxt_state2_ff_din, width: 13
  wire :sctxt_state2_ff_q, width: 13
  wire :sctxt_state2_ff_si, width: 13
  wire :sctxt3_state_clkbuf_enb_l
  wire :sctxt3_state_clkbuf_tmb_l
  wire :sctxt_state3_ff_din, width: 13
  wire :sctxt_state3_ff_q, width: 13
  wire :sctxt_state3_ff_si, width: 13
  wire :current_pctxt_e_mux_dout, width: 13
  wire :current_sctxt_e_mux_dout, width: 13
  wire :tlb_ctxt_mux_dout, width: 13
  wire :tlb_ctxt_mux_in3, width: 13
  wire :tlb_ctxt_mux_sel0
  wire :tlb_ctxt_mux_sel1
  wire :tlb_ctxt_mux_sel2
  wire :tlb_ctxt_mux_sel3
  wire :itrap_pctxt_e_mux_dout, width: 13
  wire :cctxt_stgm_din, width: 26
  wire :cctxt_stgm_q, width: 26
  wire :cctxt_stgm_si, width: 26
  wire :pctxt_mx_dout, width: 13
  wire :sctxt_mx_dout, width: 13
  wire :pid_state0_clkbuf_enb_l
  wire :pid_state0_clkbuf_tmb_l
  wire :pid0_state_q, width: 3
  wire :pid0_state_si, width: 3
  wire :pid_state1_clkbuf_enb_l
  wire :pid_state1_clkbuf_tmb_l
  wire :pid1_state_q, width: 3
  wire :pid1_state_si, width: 3
  wire :pid_state2_clkbuf_enb_l
  wire :pid_state2_clkbuf_tmb_l
  wire :pid2_state_q, width: 3
  wire :pid2_state_si, width: 3
  wire :pid_state3_clkbuf_enb_l
  wire :pid_state3_clkbuf_tmb_l
  wire :pid3_state_q, width: 3
  wire :pid3_state_si, width: 3
  wire :cam_pid_mx_dout, width: 3
  wire :pid_mx_dout, width: 3
  wire :lsu_ctl_state0_clkbuf_enb_l
  wire :lsu_ctl_state0_clkbuf_tmb_l
  wire :lsu_ctl_reg0_ff2_q, width: 10
  wire :lsu_ctl_reg0_ff2_si, width: 10
  wire :lsuctl_ctlbits0_clkbuf_enb_l
  wire :lsuctl_ctlbits0_clkbuf_tmb_l
  wire :lsu_ctl_reg0_ff1_q, width: 4
  wire :lsu_ctl_reg0_ff1_si, width: 4
  wire :lsu_ctl_state1_clkbuf_enb_l
  wire :lsu_ctl_state1_clkbuf_tmb_l
  wire :lsu_ctl_reg1_ff2_q, width: 10
  wire :lsu_ctl_reg1_ff2_si, width: 10
  wire :lsuctl_ctlbits1_clkbuf_enb_l
  wire :lsuctl_ctlbits1_clkbuf_tmb_l
  wire :lsu_ctl_reg1_ff1_q, width: 4
  wire :lsu_ctl_reg1_ff1_si, width: 4
  wire :lsu_ctl_state2_clkbuf_enb_l
  wire :lsu_ctl_state2_clkbuf_tmb_l
  wire :lsu_ctl_reg2_ff2_q, width: 10
  wire :lsu_ctl_reg2_ff2_si, width: 10
  wire :lsuctl_ctlbits2_clkbuf_enb_l
  wire :lsuctl_ctlbits2_clkbuf_tmb_l
  wire :lsu_ctl_reg2_ff1_q, width: 4
  wire :lsu_ctl_reg2_ff1_si, width: 4
  wire :lsu_ctl_state3_clkbuf_enb_l
  wire :lsu_ctl_state3_clkbuf_tmb_l
  wire :lsu_ctl_reg3_ff2_q, width: 10
  wire :lsu_ctl_reg3_ff2_si, width: 10
  wire :lsuctl_ctlbits3_clkbuf_enb_l
  wire :lsuctl_ctlbits3_clkbuf_tmb_l
  wire :lsu_ctl_reg3_ff1_q, width: 4
  wire :lsu_ctl_reg3_ff1_si, width: 4
  wire :lctlrg_mx_dout, width: 14
  wire :dfture_tap_rd_data_mx_dout, width: 4
  wire :dfture_tap_rd_data_mx_in0, width: 4
  wire :dfture_tap_rd_data_mx_in1, width: 4
  wire :dfture_tap_rd_data_mx_in2, width: 4
  wire :dfture_tap_rd_data_mx_in3, width: 4
  wire :dfture_tap_rd_data_mx_sel0
  wire :dfture_tap_rd_data_mx_sel1
  wire :dfture_tap_rd_data_mx_sel2
  wire :dfture_tap_rd_data_mx_sel3
  wire :va_wtchpt_mask_mx_dout, width: 8
  wire :va_wtchpt_mask_mx_in0, width: 8
  wire :va_wtchpt_mask_mx_in1, width: 8
  wire :va_wtchpt_mask_mx_in2, width: 8
  wire :va_wtchpt_mask_mx_in3, width: 8
  wire :mrgnctl_clkbuf_enb_l
  wire :mrgnctl_clkbuf_tmb_l
  wire :mrgnctl_ff_q, width: 28
  wire :mrgnctl_ff_si, width: 28
  wire :ldiagctl_clkbuf_enb_l
  wire :ldiagctl_clkbuf_tmb_l
  wire :ldiagctl_ff_q, width: 2
  wire :ldiagctl_ff_si, width: 2
  wire :misc_ctl_sel_stgg_q, width: 4
  wire :misc_ctl_sel_stgg_si, width: 4
  wire :miscrg_mx_dout, width: 44
  wire :miscrg_mx_in0, width: 44
  wire :miscrg_mx_in1, width: 44
  wire :miscrg_mx_in2, width: 44
  wire :miscrg_mx_in3, width: 44
  wire :miscrg_mx_sel0
  wire :miscrg_mx_sel1
  wire :miscrg_mx_sel2
  wire :miscrg_mx_sel3
  wire :lsuasi_fmx1_dout, width: 13
  wire :lsuasi_fmx1_in2, width: 13
  wire :lsuasi_fmx1_sel0
  wire :lsuasi_fmx1_sel1
  wire :lsuasi_fmx1_sel2
  wire :lsuasi_fmx2_dout, width: 48
  wire :lsuasi_fmx2_in0, width: 48
  wire :lsuasi_fmx2_in1, width: 48
  wire :lsuasi_fmx2_in2, width: 48
  wire :lsuasi_fmx2_sel0
  wire :lsuasi_fmx2_sel1
  wire :lsuasi_fmx2_sel2
  wire :va_stgm_q, width: 48
  wire :va_stgm_si, width: 48
  wire :va_stgg_q, width: 48
  wire :va_stgg_si, width: 48
  wire :tlb_access0_clkbuf_enb_l
  wire :tlb_access0_clkbuf_tmb_l
  wire :asi_thrd0_din, width: 56
  wire :asi_thrd0_q, width: 56
  wire :asi_thrd0_si, width: 56
  wire :tlb_access1_clkbuf_enb_l
  wire :tlb_access1_clkbuf_tmb_l
  wire :asi_thrd1_din, width: 56
  wire :asi_thrd1_q, width: 56
  wire :asi_thrd1_si, width: 56
  wire :tlb_access2_clkbuf_enb_l
  wire :tlb_access2_clkbuf_tmb_l
  wire :asi_thrd2_din, width: 56
  wire :asi_thrd2_q, width: 56
  wire :asi_thrd2_si, width: 56
  wire :tlb_access3_clkbuf_enb_l
  wire :tlb_access3_clkbuf_tmb_l
  wire :asi_thrd3_din, width: 56
  wire :asi_thrd3_q, width: 56
  wire :asi_thrd3_si, width: 56
  wire :ldst_va_mx_dout, width: 56
  wire :ldst_va_mx_in0, width: 56
  wire :ldst_va_mx_in1, width: 56
  wire :ldst_va_mx_in2, width: 56
  wire :ldst_va_mx_in3, width: 56
  wire :diag_va_mx_dout, width: 21
  wire :diag_va_mx_in0, width: 21
  wire :diag_va_mx_in1, width: 21
  wire :diag_va_mx_in2, width: 21
  wire :diag_va_mx_in3, width: 21
  wire :diag_va_mx_sel0
  wire :diag_va_mx_sel1
  wire :diag_va_mx_sel2
  wire :diag_va_mx_sel3
  wire :filla_stgm_q, width: 7
  wire :filla_stgm_si, width: 7
  wire :filla_stgg_q, width: 7
  wire :filla_stgg_si, width: 7
  wire :epa_stgg_q, width: 29
  wire :epa_stgg_si, width: 29
  wire :erra_mx_dout, width: 44
  wire :erra_mx_in0, width: 44
  wire :erra_mx_in1, width: 44
  wire :erra_mx_in2, width: 44
  wire :erra_mx_sel0
  wire :erra_mx_sel1
  wire :erra_mx_sel2
  wire :errad_stgg_q, width: 44
  wire :errad_stgg_si, width: 44
  wire :thread_sel_0_0
  wire :thread_sel_1_1
  wire :thread_sel_2_2
  wire :thread_sel_3_3
  wire :misc_ctl_sel_0_0
  wire :misc_ctl_sel_1_1
  wire :misc_ctl_sel_2_2
  wire :misc_ctl_sel_3_3
  wire :diagnstc_va_sel_0_0
  wire :diagnstc_va_sel_1_1
  wire :diagnstc_va_sel_2_2
  wire :diagnstc_va_sel_3_3

  instance :asi_stgw, DffS99, SIZE: 8
  port :tlu_lsu_asi_m => [:asi_stgw, :din]
  port :clk => [:asi_stgw, :clk]
  port [:asi_stgw, :q] => :asi_stgw_q
  port :se => [:asi_stgw, :se]
  port :asi_stgw_si => [:asi_stgw, :si]

  instance :ff_wsr_data_w, DffS99, SIZE: 8
  port :exu_tlu_wsr_data_m => [:ff_wsr_data_w, :din]
  port :clk => [:ff_wsr_data_w, :clk]
  port [:ff_wsr_data_w, :q] => :ff_wsr_data_w_q
  port :se => [:ff_wsr_data_w, :se]
  port :ff_wsr_data_w_si => [:ff_wsr_data_w, :si]

  instance :asi0_state_clkbuf, ClkenBuf
  port [:asi0_state_clkbuf, :clk] => :asi0_state_clk
  port :clk => [:asi0_state_clkbuf, :rclk]
  port :asi0_state_clkbuf_enb_l => [:asi0_state_clkbuf, :enb_l]
  port :asi0_state_clkbuf_tmb_l => [:asi0_state_clkbuf, :tmb_l]

  instance :asi0_state_ff, DffS99, SIZE: 8
  port :asi_wr_din => [:asi0_state_ff, :din]
  port :asi0_state_clk => [:asi0_state_ff, :clk]
  port [:asi0_state_ff, :q] => :asi0_state_ff_q
  port :se => [:asi0_state_ff, :se]
  port :asi0_state_ff_si => [:asi0_state_ff, :si]

  instance :asi1_state_clkbuf, ClkenBuf
  port [:asi1_state_clkbuf, :clk] => :asi1_state_clk
  port :clk => [:asi1_state_clkbuf, :rclk]
  port :asi1_state_clkbuf_enb_l => [:asi1_state_clkbuf, :enb_l]
  port :asi1_state_clkbuf_tmb_l => [:asi1_state_clkbuf, :tmb_l]

  instance :asi1_state_ff, DffS99, SIZE: 8
  port :asi_wr_din => [:asi1_state_ff, :din]
  port :asi1_state_clk => [:asi1_state_ff, :clk]
  port [:asi1_state_ff, :q] => :asi1_state_ff_q
  port :se => [:asi1_state_ff, :se]
  port :asi1_state_ff_si => [:asi1_state_ff, :si]

  instance :asi2_state_clkbuf, ClkenBuf
  port [:asi2_state_clkbuf, :clk] => :asi2_state_clk
  port :clk => [:asi2_state_clkbuf, :rclk]
  port :asi2_state_clkbuf_enb_l => [:asi2_state_clkbuf, :enb_l]
  port :asi2_state_clkbuf_tmb_l => [:asi2_state_clkbuf, :tmb_l]

  instance :asi2_state_ff, DffS99, SIZE: 8
  port :asi_wr_din => [:asi2_state_ff, :din]
  port :asi2_state_clk => [:asi2_state_ff, :clk]
  port [:asi2_state_ff, :q] => :asi2_state_ff_q
  port :se => [:asi2_state_ff, :se]
  port :asi2_state_ff_si => [:asi2_state_ff, :si]

  instance :asi3_state_clkbuf, ClkenBuf
  port [:asi3_state_clkbuf, :clk] => :asi3_state_clk
  port :clk => [:asi3_state_clkbuf, :rclk]
  port :asi3_state_clkbuf_enb_l => [:asi3_state_clkbuf, :enb_l]
  port :asi3_state_clkbuf_tmb_l => [:asi3_state_clkbuf, :tmb_l]

  instance :asi3_state_ff, DffS99, SIZE: 8
  port :asi_wr_din => [:asi3_state_ff, :din]
  port :asi3_state_clk => [:asi3_state_ff, :clk]
  port [:asi3_state_ff, :q] => :asi3_state_ff_q
  port :se => [:asi3_state_ff, :se]
  port :asi3_state_ff_si => [:asi3_state_ff, :si]

  instance :lsu_asi_mux_d, Mux4ds139, SIZE: 8
  port [:lsu_asi_mux_d, :dout] => :lsu_asi_mux_d_dout
  port :asi_state0 => [:lsu_asi_mux_d, :in0]
  port :asi_state1 => [:lsu_asi_mux_d, :in1]
  port :asi_state2 => [:lsu_asi_mux_d, :in2]
  port :asi_state3 => [:lsu_asi_mux_d, :in3]
  port :thread0_d => [:lsu_asi_mux_d, :sel0]
  port :thread1_d => [:lsu_asi_mux_d, :sel1]
  port :thread2_d => [:lsu_asi_mux_d, :sel2]
  port :thread3_d => [:lsu_asi_mux_d, :sel3]

  instance :asistate_stge, DffS99, SIZE: 8
  port :asi_d => [:asistate_stge, :din]
  port :clk => [:asistate_stge, :clk]
  port [:asistate_stge, :q] => :asistate_stge_q
  port :se => [:asistate_stge, :se]
  port :asistate_stge_si => [:asistate_stge, :si]

  instance :rdasi_stge, DffS99, SIZE: 8
  port :asi_state => [:rdasi_stge, :din]
  port :clk => [:rdasi_stge, :clk]
  port [:rdasi_stge, :q] => :rdasi_stge_q
  port :se => [:rdasi_stge, :se]
  port :rdasi_stge_si => [:rdasi_stge, :si]

  instance :asistate_stgm, DffS99, SIZE: 8
  port :asi_state_e => [:asistate_stgm, :din]
  port :clk => [:asistate_stgm, :clk]
  port [:asistate_stgm, :q] => :asistate_stgm_q
  port :se => [:asistate_stgm, :se]
  port :asistate_stgm_si => [:asistate_stgm, :si]

  instance :asistate_stgg, DffS99, SIZE: 8
  port :asi_state_m => [:asistate_stgg, :din]
  port :clk => [:asistate_stgg, :clk]
  port [:asistate_stgg, :q] => :asistate_stgg_q
  port :se => [:asistate_stgg, :se]
  port :asistate_stgg_si => [:asistate_stgg, :si]

  instance :pctxt0_state_clkbuf, ClkenBuf
  port [:pctxt0_state_clkbuf, :clk] => :pctxt0_state_clk
  port :clk => [:pctxt0_state_clkbuf, :rclk]
  port :pctxt0_state_clkbuf_enb_l => [:pctxt0_state_clkbuf, :enb_l]
  port :pctxt0_state_clkbuf_tmb_l => [:pctxt0_state_clkbuf, :tmb_l]

  instance :pctxt_state0_ff, DffS7, SIZE: 13
  port :pctxt_state0_ff_din => [:pctxt_state0_ff, :din]
  port :pctxt0_state_clk => [:pctxt_state0_ff, :clk]
  port [:pctxt_state0_ff, :q] => :pctxt_state0_ff_q
  port :se => [:pctxt_state0_ff, :se]
  port :pctxt_state0_ff_si => [:pctxt_state0_ff, :si]

  instance :pctxt1_state_clkbuf, ClkenBuf
  port [:pctxt1_state_clkbuf, :clk] => :pctxt1_state_clk
  port :clk => [:pctxt1_state_clkbuf, :rclk]
  port :pctxt1_state_clkbuf_enb_l => [:pctxt1_state_clkbuf, :enb_l]
  port :pctxt1_state_clkbuf_tmb_l => [:pctxt1_state_clkbuf, :tmb_l]

  instance :pctxt_state1_ff, DffS7, SIZE: 13
  port :pctxt_state1_ff_din => [:pctxt_state1_ff, :din]
  port :pctxt1_state_clk => [:pctxt_state1_ff, :clk]
  port [:pctxt_state1_ff, :q] => :pctxt_state1_ff_q
  port :se => [:pctxt_state1_ff, :se]
  port :pctxt_state1_ff_si => [:pctxt_state1_ff, :si]

  instance :pctxt2_state_clkbuf, ClkenBuf
  port [:pctxt2_state_clkbuf, :clk] => :pctxt2_state_clk
  port :clk => [:pctxt2_state_clkbuf, :rclk]
  port :pctxt2_state_clkbuf_enb_l => [:pctxt2_state_clkbuf, :enb_l]
  port :pctxt2_state_clkbuf_tmb_l => [:pctxt2_state_clkbuf, :tmb_l]

  instance :pctxt_state2_ff, DffS7, SIZE: 13
  port :pctxt_state2_ff_din => [:pctxt_state2_ff, :din]
  port :pctxt2_state_clk => [:pctxt_state2_ff, :clk]
  port [:pctxt_state2_ff, :q] => :pctxt_state2_ff_q
  port :se => [:pctxt_state2_ff, :se]
  port :pctxt_state2_ff_si => [:pctxt_state2_ff, :si]

  instance :pctxt3_state_clkbuf, ClkenBuf
  port [:pctxt3_state_clkbuf, :clk] => :pctxt3_state_clk
  port :clk => [:pctxt3_state_clkbuf, :rclk]
  port :pctxt3_state_clkbuf_enb_l => [:pctxt3_state_clkbuf, :enb_l]
  port :pctxt3_state_clkbuf_tmb_l => [:pctxt3_state_clkbuf, :tmb_l]

  instance :pctxt_state3_ff, DffS7, SIZE: 13
  port :pctxt_state3_ff_din => [:pctxt_state3_ff, :din]
  port :pctxt3_state_clk => [:pctxt_state3_ff, :clk]
  port [:pctxt_state3_ff, :q] => :pctxt_state3_ff_q
  port :se => [:pctxt_state3_ff, :se]
  port :pctxt_state3_ff_si => [:pctxt_state3_ff, :si]

  instance :sctxt0_state_clkbuf, ClkenBuf
  port [:sctxt0_state_clkbuf, :clk] => :sctxt0_state_clk
  port :clk => [:sctxt0_state_clkbuf, :rclk]
  port :sctxt0_state_clkbuf_enb_l => [:sctxt0_state_clkbuf, :enb_l]
  port :sctxt0_state_clkbuf_tmb_l => [:sctxt0_state_clkbuf, :tmb_l]

  instance :sctxt_state0_ff, DffS7, SIZE: 13
  port :sctxt_state0_ff_din => [:sctxt_state0_ff, :din]
  port :sctxt0_state_clk => [:sctxt_state0_ff, :clk]
  port [:sctxt_state0_ff, :q] => :sctxt_state0_ff_q
  port :se => [:sctxt_state0_ff, :se]
  port :sctxt_state0_ff_si => [:sctxt_state0_ff, :si]

  instance :sctxt1_state_clkbuf, ClkenBuf
  port [:sctxt1_state_clkbuf, :clk] => :sctxt1_state_clk
  port :clk => [:sctxt1_state_clkbuf, :rclk]
  port :sctxt1_state_clkbuf_enb_l => [:sctxt1_state_clkbuf, :enb_l]
  port :sctxt1_state_clkbuf_tmb_l => [:sctxt1_state_clkbuf, :tmb_l]

  instance :sctxt_state1_ff, DffS7, SIZE: 13
  port :sctxt_state1_ff_din => [:sctxt_state1_ff, :din]
  port :sctxt1_state_clk => [:sctxt_state1_ff, :clk]
  port [:sctxt_state1_ff, :q] => :sctxt_state1_ff_q
  port :se => [:sctxt_state1_ff, :se]
  port :sctxt_state1_ff_si => [:sctxt_state1_ff, :si]

  instance :sctxt2_state_clkbuf, ClkenBuf
  port [:sctxt2_state_clkbuf, :clk] => :sctxt2_state_clk
  port :clk => [:sctxt2_state_clkbuf, :rclk]
  port :sctxt2_state_clkbuf_enb_l => [:sctxt2_state_clkbuf, :enb_l]
  port :sctxt2_state_clkbuf_tmb_l => [:sctxt2_state_clkbuf, :tmb_l]

  instance :sctxt_state2_ff, DffS7, SIZE: 13
  port :sctxt_state2_ff_din => [:sctxt_state2_ff, :din]
  port :sctxt2_state_clk => [:sctxt_state2_ff, :clk]
  port [:sctxt_state2_ff, :q] => :sctxt_state2_ff_q
  port :se => [:sctxt_state2_ff, :se]
  port :sctxt_state2_ff_si => [:sctxt_state2_ff, :si]

  instance :sctxt3_state_clkbuf, ClkenBuf
  port [:sctxt3_state_clkbuf, :clk] => :sctxt3_state_clk
  port :clk => [:sctxt3_state_clkbuf, :rclk]
  port :sctxt3_state_clkbuf_enb_l => [:sctxt3_state_clkbuf, :enb_l]
  port :sctxt3_state_clkbuf_tmb_l => [:sctxt3_state_clkbuf, :tmb_l]

  instance :sctxt_state3_ff, DffS7, SIZE: 13
  port :sctxt_state3_ff_din => [:sctxt_state3_ff, :din]
  port :sctxt3_state_clk => [:sctxt_state3_ff, :clk]
  port [:sctxt_state3_ff, :q] => :sctxt_state3_ff_q
  port :se => [:sctxt_state3_ff, :se]
  port :sctxt_state3_ff_si => [:sctxt_state3_ff, :si]

  instance :current_pctxt_e_mux, Mux4ds299, SIZE: 13
  port [:current_pctxt_e_mux, :dout] => :current_pctxt_e_mux_dout
  port :pctxt_state0 => [:current_pctxt_e_mux, :in0]
  port :pctxt_state1 => [:current_pctxt_e_mux, :in1]
  port :pctxt_state2 => [:current_pctxt_e_mux, :in2]
  port :pctxt_state3 => [:current_pctxt_e_mux, :in3]
  port :thread0_ctxt => [:current_pctxt_e_mux, :sel0]
  port :thread1_ctxt => [:current_pctxt_e_mux, :sel1]
  port :thread2_ctxt => [:current_pctxt_e_mux, :sel2]
  port :thread3_ctxt => [:current_pctxt_e_mux, :sel3]

  instance :current_sctxt_e_mux, Mux4ds299, SIZE: 13
  port [:current_sctxt_e_mux, :dout] => :current_sctxt_e_mux_dout
  port :sctxt_state0 => [:current_sctxt_e_mux, :in0]
  port :sctxt_state1 => [:current_sctxt_e_mux, :in1]
  port :sctxt_state2 => [:current_sctxt_e_mux, :in2]
  port :sctxt_state3 => [:current_sctxt_e_mux, :in3]
  port :thread0_ctxt => [:current_sctxt_e_mux, :sel0]
  port :thread1_ctxt => [:current_sctxt_e_mux, :sel1]
  port :thread2_ctxt => [:current_sctxt_e_mux, :sel2]
  port :thread3_ctxt => [:current_sctxt_e_mux, :sel3]

  instance :tlb_ctxt_mux, Mux4ds299, SIZE: 13
  port [:tlb_ctxt_mux, :dout] => :tlb_ctxt_mux_dout
  port :current_pctxt_e => [:tlb_ctxt_mux, :in0]
  port :current_sctxt_e => [:tlb_ctxt_mux, :in1]
  port :tlb_actxt => [:tlb_ctxt_mux, :in2]
  port :tlb_ctxt_mux_in3 => [:tlb_ctxt_mux, :in3]
  port :tlb_ctxt_mux_sel0 => [:tlb_ctxt_mux, :sel0]
  port :tlb_ctxt_mux_sel1 => [:tlb_ctxt_mux, :sel1]
  port :tlb_ctxt_mux_sel2 => [:tlb_ctxt_mux, :sel2]
  port :tlb_ctxt_mux_sel3 => [:tlb_ctxt_mux, :sel3]

  instance :itrap_pctxt_e_mux, Mux4ds299, SIZE: 13
  port [:itrap_pctxt_e_mux, :dout] => :itrap_pctxt_e_mux_dout
  port :pctxt_state0 => [:itrap_pctxt_e_mux, :in0]
  port :pctxt_state1 => [:itrap_pctxt_e_mux, :in1]
  port :pctxt_state2 => [:itrap_pctxt_e_mux, :in2]
  port :pctxt_state3 => [:itrap_pctxt_e_mux, :in3]
  port :thread0_e => [:itrap_pctxt_e_mux, :sel0]
  port :thread1_e => [:itrap_pctxt_e_mux, :sel1]
  port :thread2_e => [:itrap_pctxt_e_mux, :sel2]
  port :thread3_e => [:itrap_pctxt_e_mux, :sel3]

  instance :cctxt_stgm, DffS86, SIZE: 26
  port :cctxt_stgm_din => [:cctxt_stgm, :din]
  port :clk => [:cctxt_stgm, :clk]
  port [:cctxt_stgm, :q] => :cctxt_stgm_q
  port :se => [:cctxt_stgm, :se]
  port :cctxt_stgm_si => [:cctxt_stgm, :si]

  instance :pctxt_mx, Mux4ds299, SIZE: 13
  port [:pctxt_mx, :dout] => :pctxt_mx_dout
  port :pctxt_state0 => [:pctxt_mx, :in0]
  port :pctxt_state1 => [:pctxt_mx, :in1]
  port :pctxt_state2 => [:pctxt_mx, :in2]
  port :pctxt_state3 => [:pctxt_mx, :in3]
  port :thread0_g => [:pctxt_mx, :sel0]
  port :thread1_g => [:pctxt_mx, :sel1]
  port :thread2_g => [:pctxt_mx, :sel2]
  port :thread3_g => [:pctxt_mx, :sel3]

  instance :sctxt_mx, Mux4ds299, SIZE: 13
  port [:sctxt_mx, :dout] => :sctxt_mx_dout
  port :sctxt_state0 => [:sctxt_mx, :in0]
  port :sctxt_state1 => [:sctxt_mx, :in1]
  port :sctxt_state2 => [:sctxt_mx, :in2]
  port :sctxt_state3 => [:sctxt_mx, :in3]
  port :thread0_g => [:sctxt_mx, :sel0]
  port :thread1_g => [:sctxt_mx, :sel1]
  port :thread2_g => [:sctxt_mx, :sel2]
  port :thread3_g => [:sctxt_mx, :sel3]

  instance :pid_state0_clkbuf, ClkenBuf
  port [:pid_state0_clkbuf, :clk] => :pid_state0_clk
  port :clk => [:pid_state0_clkbuf, :rclk]
  port :pid_state0_clkbuf_enb_l => [:pid_state0_clkbuf, :enb_l]
  port :pid_state0_clkbuf_tmb_l => [:pid_state0_clkbuf, :tmb_l]

  instance :pid0_state, DffS67, SIZE: 3
  port :pid_state_din => [:pid0_state, :din]
  port :pid_state0_clk => [:pid0_state, :clk]
  port [:pid0_state, :q] => :pid0_state_q
  port :se => [:pid0_state, :se]
  port :pid0_state_si => [:pid0_state, :si]

  instance :pid_state1_clkbuf, ClkenBuf
  port [:pid_state1_clkbuf, :clk] => :pid_state1_clk
  port :clk => [:pid_state1_clkbuf, :rclk]
  port :pid_state1_clkbuf_enb_l => [:pid_state1_clkbuf, :enb_l]
  port :pid_state1_clkbuf_tmb_l => [:pid_state1_clkbuf, :tmb_l]

  instance :pid1_state, DffS67, SIZE: 3
  port :pid_state_din => [:pid1_state, :din]
  port :pid_state1_clk => [:pid1_state, :clk]
  port [:pid1_state, :q] => :pid1_state_q
  port :se => [:pid1_state, :se]
  port :pid1_state_si => [:pid1_state, :si]

  instance :pid_state2_clkbuf, ClkenBuf
  port [:pid_state2_clkbuf, :clk] => :pid_state2_clk
  port :clk => [:pid_state2_clkbuf, :rclk]
  port :pid_state2_clkbuf_enb_l => [:pid_state2_clkbuf, :enb_l]
  port :pid_state2_clkbuf_tmb_l => [:pid_state2_clkbuf, :tmb_l]

  instance :pid2_state, DffS67, SIZE: 3
  port :pid_state_din => [:pid2_state, :din]
  port :pid_state2_clk => [:pid2_state, :clk]
  port [:pid2_state, :q] => :pid2_state_q
  port :se => [:pid2_state, :se]
  port :pid2_state_si => [:pid2_state, :si]

  instance :pid_state3_clkbuf, ClkenBuf
  port [:pid_state3_clkbuf, :clk] => :pid_state3_clk
  port :clk => [:pid_state3_clkbuf, :rclk]
  port :pid_state3_clkbuf_enb_l => [:pid_state3_clkbuf, :enb_l]
  port :pid_state3_clkbuf_tmb_l => [:pid_state3_clkbuf, :tmb_l]

  instance :pid3_state, DffS67, SIZE: 3
  port :pid_state_din => [:pid3_state, :din]
  port :pid_state3_clk => [:pid3_state, :clk]
  port [:pid3_state, :q] => :pid3_state_q
  port :se => [:pid3_state, :se]
  port :pid3_state_si => [:pid3_state, :si]

  instance :cam_pid_mx, Mux4ds115, SIZE: 3
  port [:cam_pid_mx, :dout] => :cam_pid_mx_dout
  port :pid_state0 => [:cam_pid_mx, :in0]
  port :pid_state1 => [:cam_pid_mx, :in1]
  port :pid_state2 => [:cam_pid_mx, :in2]
  port :pid_state3 => [:cam_pid_mx, :in3]
  port :thread0_e => [:cam_pid_mx, :sel0]
  port :thread1_e => [:cam_pid_mx, :sel1]
  port :thread2_e => [:cam_pid_mx, :sel2]
  port :thread3_e => [:cam_pid_mx, :sel3]

  instance :pid_mx, Mux4ds115, SIZE: 3
  port [:pid_mx, :dout] => :pid_mx_dout
  port :pid_state0 => [:pid_mx, :in0]
  port :pid_state1 => [:pid_mx, :in1]
  port :pid_state2 => [:pid_mx, :in2]
  port :pid_state3 => [:pid_mx, :in3]
  port :thread0_g => [:pid_mx, :sel0]
  port :thread1_g => [:pid_mx, :sel1]
  port :thread2_g => [:pid_mx, :sel2]
  port :thread3_g => [:pid_mx, :sel3]

  instance :lsu_ctl_state0_clkbuf, ClkenBuf
  port [:lsu_ctl_state0_clkbuf, :clk] => :lsu_ctl_state0_clk
  port :clk => [:lsu_ctl_state0_clkbuf, :rclk]
  port :lsu_ctl_state0_clkbuf_enb_l => [:lsu_ctl_state0_clkbuf, :enb_l]
  port :lsu_ctl_state0_clkbuf_tmb_l => [:lsu_ctl_state0_clkbuf, :tmb_l]

  instance :lsu_ctl_reg0_ff2, DffS80, SIZE: 10
  port :lsu_ctl_reg0_din => [:lsu_ctl_reg0_ff2, :din]
  port :lsu_ctl_state0_clk => [:lsu_ctl_reg0_ff2, :clk]
  port [:lsu_ctl_reg0_ff2, :q] => :lsu_ctl_reg0_ff2_q
  port :se => [:lsu_ctl_reg0_ff2, :se]
  port :lsu_ctl_reg0_ff2_si => [:lsu_ctl_reg0_ff2, :si]

  instance :lsuctl_ctlbits0_clkbuf, ClkenBuf
  port [:lsuctl_ctlbits0_clkbuf, :clk] => :lsuctl_ctlbits0_clk
  port :clk => [:lsuctl_ctlbits0_clkbuf, :rclk]
  port :lsuctl_ctlbits0_clkbuf_enb_l => [:lsuctl_ctlbits0_clkbuf, :enb_l]
  port :lsuctl_ctlbits0_clkbuf_tmb_l => [:lsuctl_ctlbits0_clkbuf, :tmb_l]

  instance :lsu_ctl_reg0_ff1, DffS73, SIZE: 4
  port :lsuctl_ctlbits0_wr_data_din => [:lsu_ctl_reg0_ff1, :din]
  port :lsuctl_ctlbits0_clk => [:lsu_ctl_reg0_ff1, :clk]
  port [:lsu_ctl_reg0_ff1, :q] => :lsu_ctl_reg0_ff1_q
  port :se => [:lsu_ctl_reg0_ff1, :se]
  port :lsu_ctl_reg0_ff1_si => [:lsu_ctl_reg0_ff1, :si]

  instance :lsu_ctl_state1_clkbuf, ClkenBuf
  port [:lsu_ctl_state1_clkbuf, :clk] => :lsu_ctl_state1_clk
  port :clk => [:lsu_ctl_state1_clkbuf, :rclk]
  port :lsu_ctl_state1_clkbuf_enb_l => [:lsu_ctl_state1_clkbuf, :enb_l]
  port :lsu_ctl_state1_clkbuf_tmb_l => [:lsu_ctl_state1_clkbuf, :tmb_l]

  instance :lsu_ctl_reg1_ff2, DffS80, SIZE: 10
  port :lsu_ctl_reg1_din => [:lsu_ctl_reg1_ff2, :din]
  port :lsu_ctl_state1_clk => [:lsu_ctl_reg1_ff2, :clk]
  port [:lsu_ctl_reg1_ff2, :q] => :lsu_ctl_reg1_ff2_q
  port :se => [:lsu_ctl_reg1_ff2, :se]
  port :lsu_ctl_reg1_ff2_si => [:lsu_ctl_reg1_ff2, :si]

  instance :lsuctl_ctlbits1_clkbuf, ClkenBuf
  port [:lsuctl_ctlbits1_clkbuf, :clk] => :lsuctl_ctlbits1_clk
  port :clk => [:lsuctl_ctlbits1_clkbuf, :rclk]
  port :lsuctl_ctlbits1_clkbuf_enb_l => [:lsuctl_ctlbits1_clkbuf, :enb_l]
  port :lsuctl_ctlbits1_clkbuf_tmb_l => [:lsuctl_ctlbits1_clkbuf, :tmb_l]

  instance :lsu_ctl_reg1_ff1, DffS73, SIZE: 4
  port :lsuctl_ctlbits1_wr_data_din => [:lsu_ctl_reg1_ff1, :din]
  port :lsuctl_ctlbits1_clk => [:lsu_ctl_reg1_ff1, :clk]
  port [:lsu_ctl_reg1_ff1, :q] => :lsu_ctl_reg1_ff1_q
  port :se => [:lsu_ctl_reg1_ff1, :se]
  port :lsu_ctl_reg1_ff1_si => [:lsu_ctl_reg1_ff1, :si]

  instance :lsu_ctl_state2_clkbuf, ClkenBuf
  port [:lsu_ctl_state2_clkbuf, :clk] => :lsu_ctl_state2_clk
  port :clk => [:lsu_ctl_state2_clkbuf, :rclk]
  port :lsu_ctl_state2_clkbuf_enb_l => [:lsu_ctl_state2_clkbuf, :enb_l]
  port :lsu_ctl_state2_clkbuf_tmb_l => [:lsu_ctl_state2_clkbuf, :tmb_l]

  instance :lsu_ctl_reg2_ff2, DffS80, SIZE: 10
  port :lsu_ctl_reg2_din => [:lsu_ctl_reg2_ff2, :din]
  port :lsu_ctl_state2_clk => [:lsu_ctl_reg2_ff2, :clk]
  port [:lsu_ctl_reg2_ff2, :q] => :lsu_ctl_reg2_ff2_q
  port :se => [:lsu_ctl_reg2_ff2, :se]
  port :lsu_ctl_reg2_ff2_si => [:lsu_ctl_reg2_ff2, :si]

  instance :lsuctl_ctlbits2_clkbuf, ClkenBuf
  port [:lsuctl_ctlbits2_clkbuf, :clk] => :lsuctl_ctlbits2_clk
  port :clk => [:lsuctl_ctlbits2_clkbuf, :rclk]
  port :lsuctl_ctlbits2_clkbuf_enb_l => [:lsuctl_ctlbits2_clkbuf, :enb_l]
  port :lsuctl_ctlbits2_clkbuf_tmb_l => [:lsuctl_ctlbits2_clkbuf, :tmb_l]

  instance :lsu_ctl_reg2_ff1, DffS73, SIZE: 4
  port :lsuctl_ctlbits2_wr_data_din => [:lsu_ctl_reg2_ff1, :din]
  port :lsuctl_ctlbits2_clk => [:lsu_ctl_reg2_ff1, :clk]
  port [:lsu_ctl_reg2_ff1, :q] => :lsu_ctl_reg2_ff1_q
  port :se => [:lsu_ctl_reg2_ff1, :se]
  port :lsu_ctl_reg2_ff1_si => [:lsu_ctl_reg2_ff1, :si]

  instance :lsu_ctl_state3_clkbuf, ClkenBuf
  port [:lsu_ctl_state3_clkbuf, :clk] => :lsu_ctl_state3_clk
  port :clk => [:lsu_ctl_state3_clkbuf, :rclk]
  port :lsu_ctl_state3_clkbuf_enb_l => [:lsu_ctl_state3_clkbuf, :enb_l]
  port :lsu_ctl_state3_clkbuf_tmb_l => [:lsu_ctl_state3_clkbuf, :tmb_l]

  instance :lsu_ctl_reg3_ff2, DffS80, SIZE: 10
  port :lsu_ctl_reg3_din => [:lsu_ctl_reg3_ff2, :din]
  port :lsu_ctl_state3_clk => [:lsu_ctl_reg3_ff2, :clk]
  port [:lsu_ctl_reg3_ff2, :q] => :lsu_ctl_reg3_ff2_q
  port :se => [:lsu_ctl_reg3_ff2, :se]
  port :lsu_ctl_reg3_ff2_si => [:lsu_ctl_reg3_ff2, :si]

  instance :lsuctl_ctlbits3_clkbuf, ClkenBuf
  port [:lsuctl_ctlbits3_clkbuf, :clk] => :lsuctl_ctlbits3_clk
  port :clk => [:lsuctl_ctlbits3_clkbuf, :rclk]
  port :lsuctl_ctlbits3_clkbuf_enb_l => [:lsuctl_ctlbits3_clkbuf, :enb_l]
  port :lsuctl_ctlbits3_clkbuf_tmb_l => [:lsuctl_ctlbits3_clkbuf, :tmb_l]

  instance :lsu_ctl_reg3_ff1, DffS73, SIZE: 4
  port :lsuctl_ctlbits3_wr_data_din => [:lsu_ctl_reg3_ff1, :din]
  port :lsuctl_ctlbits3_clk => [:lsu_ctl_reg3_ff1, :clk]
  port [:lsu_ctl_reg3_ff1, :q] => :lsu_ctl_reg3_ff1_q
  port :se => [:lsu_ctl_reg3_ff1, :se]
  port :lsu_ctl_reg3_ff1_si => [:lsu_ctl_reg3_ff1, :si]

  instance :lctlrg_mx, Mux4ds300, SIZE: 14
  port [:lctlrg_mx, :dout] => :lctlrg_mx_dout
  port :lsu_ctl_reg0 => [:lctlrg_mx, :in0]
  port :lsu_ctl_reg1 => [:lctlrg_mx, :in1]
  port :lsu_ctl_reg2 => [:lctlrg_mx, :in2]
  port :lsu_ctl_reg3 => [:lctlrg_mx, :in3]
  port :thread0_g => [:lctlrg_mx, :sel0]
  port :thread1_g => [:lctlrg_mx, :sel1]
  port :thread2_g => [:lctlrg_mx, :sel2]
  port :thread3_g => [:lctlrg_mx, :sel3]

  instance :dfture_tap_rd_data_mx, Mux4ds112, SIZE: 4
  port [:dfture_tap_rd_data_mx, :dout] => :dfture_tap_rd_data_mx_dout
  port :dfture_tap_rd_data_mx_in0 => [:dfture_tap_rd_data_mx, :in0]
  port :dfture_tap_rd_data_mx_in1 => [:dfture_tap_rd_data_mx, :in1]
  port :dfture_tap_rd_data_mx_in2 => [:dfture_tap_rd_data_mx, :in2]
  port :dfture_tap_rd_data_mx_in3 => [:dfture_tap_rd_data_mx, :in3]
  port :dfture_tap_rd_data_mx_sel0 => [:dfture_tap_rd_data_mx, :sel0]
  port :dfture_tap_rd_data_mx_sel1 => [:dfture_tap_rd_data_mx, :sel1]
  port :dfture_tap_rd_data_mx_sel2 => [:dfture_tap_rd_data_mx, :sel2]
  port :dfture_tap_rd_data_mx_sel3 => [:dfture_tap_rd_data_mx, :sel3]

  instance :va_wtchpt_mask_mx, Mux4ds139, SIZE: 8
  port [:va_wtchpt_mask_mx, :dout] => :va_wtchpt_mask_mx_dout
  port :va_wtchpt_mask_mx_in0 => [:va_wtchpt_mask_mx, :in0]
  port :va_wtchpt_mask_mx_in1 => [:va_wtchpt_mask_mx, :in1]
  port :va_wtchpt_mask_mx_in2 => [:va_wtchpt_mask_mx, :in2]
  port :va_wtchpt_mask_mx_in3 => [:va_wtchpt_mask_mx, :in3]
  port :thread0_m => [:va_wtchpt_mask_mx, :sel0]
  port :thread1_m => [:va_wtchpt_mask_mx, :sel1]
  port :thread2_m => [:va_wtchpt_mask_mx, :sel2]
  port :thread3_m => [:va_wtchpt_mask_mx, :sel3]

  instance :mrgnctl_clkbuf, ClkenBuf
  port [:mrgnctl_clkbuf, :clk] => :mrgnctl_clk
  port :clk => [:mrgnctl_clkbuf, :rclk]
  port :mrgnctl_clkbuf_enb_l => [:mrgnctl_clkbuf, :enb_l]
  port :mrgnctl_clkbuf_tmb_l => [:mrgnctl_clkbuf, :tmb_l]

  instance :mrgnctl_ff, DffS89, SIZE: 28
  port :mrgnctl_data_in => [:mrgnctl_ff, :din]
  port :mrgnctl_clk => [:mrgnctl_ff, :clk]
  port [:mrgnctl_ff, :q] => :mrgnctl_ff_q
  port :se => [:mrgnctl_ff, :se]
  port :mrgnctl_ff_si => [:mrgnctl_ff, :si]

  instance :ldiagctl_clkbuf, ClkenBuf
  port [:ldiagctl_clkbuf, :clk] => :ldiagctl_clk
  port :clk => [:ldiagctl_clkbuf, :rclk]
  port :ldiagctl_clkbuf_enb_l => [:ldiagctl_clkbuf, :enb_l]
  port :ldiagctl_clkbuf_tmb_l => [:ldiagctl_clkbuf, :tmb_l]

  instance :ldiagctl_ff, DffS76, SIZE: 2
  port :ldiagctl_data_in => [:ldiagctl_ff, :din]
  port :ldiagctl_clk => [:ldiagctl_ff, :clk]
  port [:ldiagctl_ff, :q] => :ldiagctl_ff_q
  port :se => [:ldiagctl_ff, :se]
  port :ldiagctl_ff_si => [:ldiagctl_ff, :si]

  instance :misc_ctl_sel_stgg, DffS73, SIZE: 4
  port :misc_ctl_sel_din => [:misc_ctl_sel_stgg, :din]
  port :clk => [:misc_ctl_sel_stgg, :clk]
  port [:misc_ctl_sel_stgg, :q] => :misc_ctl_sel_stgg_q
  port :se => [:misc_ctl_sel_stgg, :se]
  port :misc_ctl_sel_stgg_si => [:misc_ctl_sel_stgg, :si]

  instance :miscrg_mx, Mux4ds301, SIZE: 44
  port [:miscrg_mx, :dout] => :miscrg_mx_dout
  port :miscrg_mx_in0 => [:miscrg_mx, :in0]
  port :miscrg_mx_in1 => [:miscrg_mx, :in1]
  port :miscrg_mx_in2 => [:miscrg_mx, :in2]
  port :miscrg_mx_in3 => [:miscrg_mx, :in3]
  port :miscrg_mx_sel0 => [:miscrg_mx, :sel0]
  port :miscrg_mx_sel1 => [:miscrg_mx, :sel1]
  port :miscrg_mx_sel2 => [:miscrg_mx, :sel2]
  port :miscrg_mx_sel3 => [:miscrg_mx, :sel3]

  instance :lsuasi_fmx1, Mux3ds302, SIZE: 13
  port [:lsuasi_fmx1, :dout] => :lsuasi_fmx1_dout
  port :pctxt_state => [:lsuasi_fmx1, :in0]
  port :sctxt_state => [:lsuasi_fmx1, :in1]
  port :lsuasi_fmx1_in2 => [:lsuasi_fmx1, :in2]
  port :lsuasi_fmx1_sel0 => [:lsuasi_fmx1, :sel0]
  port :lsuasi_fmx1_sel1 => [:lsuasi_fmx1, :sel1]
  port :lsuasi_fmx1_sel2 => [:lsuasi_fmx1, :sel2]

  instance :lsuasi_fmx2, Mux3ds303, SIZE: 48
  port [:lsuasi_fmx2, :dout] => :lsuasi_fmx2_dout
  port :lsuasi_fmx2_in0 => [:lsuasi_fmx2, :in0]
  port :lsuasi_fmx2_in1 => [:lsuasi_fmx2, :in1]
  port :lsuasi_fmx2_in2 => [:lsuasi_fmx2, :in2]
  port :lsuasi_fmx2_sel0 => [:lsuasi_fmx2, :sel0]
  port :lsuasi_fmx2_sel1 => [:lsuasi_fmx2, :sel1]
  port :lsuasi_fmx2_sel2 => [:lsuasi_fmx2, :sel2]

  instance :va_stgm, DffS144, SIZE: 48
  port :exu_lsu_ldst_va_e => [:va_stgm, :din]
  port :clk => [:va_stgm, :clk]
  port [:va_stgm, :q] => :va_stgm_q
  port :se => [:va_stgm, :se]
  port :va_stgm_si => [:va_stgm, :si]

  instance :va_stgg, DffS144, SIZE: 48
  port :ldst_va_m => [:va_stgg, :din]
  port :clk => [:va_stgg, :clk]
  port [:va_stgg, :q] => :va_stgg_q
  port :se => [:va_stgg, :se]
  port :va_stgg_si => [:va_stgg, :si]

  instance :tlb_access0_clkbuf, ClkenBuf
  port [:tlb_access0_clkbuf, :clk] => :tlb_access0_clk
  port :clk => [:tlb_access0_clkbuf, :rclk]
  port :tlb_access0_clkbuf_enb_l => [:tlb_access0_clkbuf, :enb_l]
  port :tlb_access0_clkbuf_tmb_l => [:tlb_access0_clkbuf, :tmb_l]

  instance :asi_thrd0, DffS304, SIZE: 56
  port :asi_thrd0_din => [:asi_thrd0, :din]
  port :tlb_access0_clk => [:asi_thrd0, :clk]
  port [:asi_thrd0, :q] => :asi_thrd0_q
  port :se => [:asi_thrd0, :se]
  port :asi_thrd0_si => [:asi_thrd0, :si]

  instance :tlb_access1_clkbuf, ClkenBuf
  port [:tlb_access1_clkbuf, :clk] => :tlb_access1_clk
  port :clk => [:tlb_access1_clkbuf, :rclk]
  port :tlb_access1_clkbuf_enb_l => [:tlb_access1_clkbuf, :enb_l]
  port :tlb_access1_clkbuf_tmb_l => [:tlb_access1_clkbuf, :tmb_l]

  instance :asi_thrd1, DffS304, SIZE: 56
  port :asi_thrd1_din => [:asi_thrd1, :din]
  port :tlb_access1_clk => [:asi_thrd1, :clk]
  port [:asi_thrd1, :q] => :asi_thrd1_q
  port :se => [:asi_thrd1, :se]
  port :asi_thrd1_si => [:asi_thrd1, :si]

  instance :tlb_access2_clkbuf, ClkenBuf
  port [:tlb_access2_clkbuf, :clk] => :tlb_access2_clk
  port :clk => [:tlb_access2_clkbuf, :rclk]
  port :tlb_access2_clkbuf_enb_l => [:tlb_access2_clkbuf, :enb_l]
  port :tlb_access2_clkbuf_tmb_l => [:tlb_access2_clkbuf, :tmb_l]

  instance :asi_thrd2, DffS304, SIZE: 56
  port :asi_thrd2_din => [:asi_thrd2, :din]
  port :tlb_access2_clk => [:asi_thrd2, :clk]
  port [:asi_thrd2, :q] => :asi_thrd2_q
  port :se => [:asi_thrd2, :se]
  port :asi_thrd2_si => [:asi_thrd2, :si]

  instance :tlb_access3_clkbuf, ClkenBuf
  port [:tlb_access3_clkbuf, :clk] => :tlb_access3_clk
  port :clk => [:tlb_access3_clkbuf, :rclk]
  port :tlb_access3_clkbuf_enb_l => [:tlb_access3_clkbuf, :enb_l]
  port :tlb_access3_clkbuf_tmb_l => [:tlb_access3_clkbuf, :tmb_l]

  instance :asi_thrd3, DffS304, SIZE: 56
  port :asi_thrd3_din => [:asi_thrd3, :din]
  port :tlb_access3_clk => [:asi_thrd3, :clk]
  port [:asi_thrd3, :q] => :asi_thrd3_q
  port :se => [:asi_thrd3, :se]
  port :asi_thrd3_si => [:asi_thrd3, :si]

  instance :ldst_va_mx, Mux4ds305, SIZE: 56
  port [:ldst_va_mx, :dout] => :ldst_va_mx_dout
  port :ldst_va_mx_in0 => [:ldst_va_mx, :in0]
  port :ldst_va_mx_in1 => [:ldst_va_mx, :in1]
  port :ldst_va_mx_in2 => [:ldst_va_mx, :in2]
  port :ldst_va_mx_in3 => [:ldst_va_mx, :in3]
  port :tlb_access_sel_thrd0 => [:ldst_va_mx, :sel0]
  port :tlb_access_sel_thrd1 => [:ldst_va_mx, :sel1]
  port :tlb_access_sel_thrd2 => [:ldst_va_mx, :sel2]
  port :tlb_access_sel_default => [:ldst_va_mx, :sel3]

  instance :diag_va_mx, Mux4ds306, SIZE: 21
  port [:diag_va_mx, :dout] => :diag_va_mx_dout
  port :diag_va_mx_in0 => [:diag_va_mx, :in0]
  port :diag_va_mx_in1 => [:diag_va_mx, :in1]
  port :diag_va_mx_in2 => [:diag_va_mx, :in2]
  port :diag_va_mx_in3 => [:diag_va_mx, :in3]
  port :diag_va_mx_sel0 => [:diag_va_mx, :sel0]
  port :diag_va_mx_sel1 => [:diag_va_mx, :sel1]
  port :diag_va_mx_sel2 => [:diag_va_mx, :sel2]
  port :diag_va_mx_sel3 => [:diag_va_mx, :sel3]

  instance :filla_stgm, DffS120, SIZE: 7
  port :lsu_dcfill_addr_e => [:filla_stgm, :din]
  port :clk => [:filla_stgm, :clk]
  port [:filla_stgm, :q] => :filla_stgm_q
  port :se => [:filla_stgm, :se]
  port :filla_stgm_si => [:filla_stgm, :si]

  instance :filla_stgg, DffS120, SIZE: 7
  port :dcfill_addr_m => [:filla_stgg, :din]
  port :clk => [:filla_stgg, :clk]
  port [:filla_stgg, :q] => :filla_stgg_q
  port :se => [:filla_stgg, :se]
  port :filla_stgg_si => [:filla_stgg, :si]

  instance :epa_stgg, DffS100, SIZE: 29
  port :lsu_error_pa_m => [:epa_stgg, :din]
  port :clk => [:epa_stgg, :clk]
  port [:epa_stgg, :q] => :epa_stgg_q
  port :se => [:epa_stgg, :se]
  port :epa_stgg_si => [:epa_stgg, :si]

  instance :erra_mx, Mux3ds307, SIZE: 44
  port [:erra_mx, :dout] => :erra_mx_dout
  port :erra_mx_in0 => [:erra_mx, :in0]
  port :erra_mx_in1 => [:erra_mx, :in1]
  port :erra_mx_in2 => [:erra_mx, :in2]
  port :erra_mx_sel0 => [:erra_mx, :sel0]
  port :erra_mx_sel1 => [:erra_mx, :sel1]
  port :erra_mx_sel2 => [:erra_mx, :sel2]

  instance :errad_stgg, DffS280, SIZE: 44
  port :err_addr_g => [:errad_stgg, :din]
  port :clk => [:errad_stgg, :clk]
  port [:errad_stgg, :q] => :errad_stgg_q
  port :se => [:errad_stgg, :se]
  port :errad_stgg_si => [:errad_stgg, :si]

  behavior do
    clk <= rclk
    asi_wr_din <= mux(tlu_lsu_asi_update_g, tlu_lsu_asi_g, exu_tlu_wsr_data_w)
    lsu_asi_reg0 <= asi_state0
    lsu_asi_reg1 <= asi_state1
    lsu_asi_reg2 <= asi_state2
    lsu_asi_reg3 <= asi_state3
    asi_d <= mux(ifu_lsu_imm_asi_vld_d, ifu_lsu_imm_asi_d, asi_state)
    lsu_spu_asi_state_e <= asi_state_e
    lsu_excpctl_asi_state_m <= asi_state_m
    lsu_dctl_asi_state_m <= asi_state_m
    lsu_t0_pctxt_state <= pctxt_state0
    lsu_t1_pctxt_state <= pctxt_state1
    lsu_t2_pctxt_state <= pctxt_state2
    lsu_t3_pctxt_state <= pctxt_state3
    tlb_actxt <= tlu_dtlb_tte_tag_w2
    current_ctxt_e <= tlb_ctxt
    lsu_tlu_dside_ctxt_m <= current_ctxt_m
    lsu_tlu_pctxt_m <= current_pctxt_m
    pid_state_din <= (rst_l.replicate(3) & st_rs3_data_g[2..0])
    lsu_pid_state0 <= pid_state0
    lsu_pid_state1 <= pid_state1
    lsu_pid_state2 <= pid_state2
    lsu_pid_state3 <= pid_state3
    lsu_dtlb_cam_pid_e <= mux(lsu_dtlb_dmp_vld_e, tlu_dtlb_tte_tag_b58t56, cam_pid_e)
    lsu_dp_ctl_reg0 <= cat(lsu_ctl_reg0_ff2_q[1..0], lsu_ctl_reg0_ff1_q)
    lsu_dp_ctl_reg1 <= cat(lsu_ctl_reg1_ff2_q[1..0], lsu_ctl_reg1_ff1_q)
    lsu_dp_ctl_reg2 <= cat(lsu_ctl_reg2_ff2_q[1..0], lsu_ctl_reg2_ff1_q)
    lsu_dp_ctl_reg3 <= cat(lsu_ctl_reg3_ff2_q[1..0], lsu_ctl_reg3_ff1_q)
    lsu_ctl_reg_vw_din <= st_rs3_data_g[21]
    lsu_ctl_reg_vr_din <= st_rs3_data_g[22]
    lsu_ctl_reg_vm_din <= st_rs3_data_g[32..25]
    lsu_ctl_reg_din <= cat(lsu_ctl_reg_vm_din, lsu_ctl_reg_vr_din, lsu_ctl_reg_vw_din)
    lsuctl_ctlbits_wr_data <= mux(dfture_tap_wr_mx_sel, lsu_iobrdge_wr_data[3..0], st_rs3_data_g[3..0])
    lsu_ctl_reg0_din <= ((~lctl_rst[0]).replicate(10) & lsu_ctl_reg_din)
    lsuctl_ctlbits0_wr_data_din <= ((~lctl_rst[0]).replicate(4) & lsuctl_ctlbits_wr_data)
    lsu_ctl_reg1_din <= ((~lctl_rst[1]).replicate(10) & lsu_ctl_reg_din)
    lsuctl_ctlbits1_wr_data_din <= ((~lctl_rst[1]).replicate(4) & lsuctl_ctlbits_wr_data)
    lsu_ctl_reg2_din <= ((~lctl_rst[2]).replicate(10) & lsu_ctl_reg_din)
    lsuctl_ctlbits2_wr_data_din <= ((~lctl_rst[2]).replicate(4) & lsuctl_ctlbits_wr_data)
    lsu_ctl_reg3_din <= ((~lctl_rst[3]).replicate(10) & lsu_ctl_reg_din)
    lsuctl_ctlbits3_wr_data_din <= ((~lctl_rst[3]).replicate(4) & lsuctl_ctlbits_wr_data)
    _va_wtchpt_msk_match_m_1 = (((stb_ldst_byte_msk[0] & va_wtchpt_mask[7]) | (stb_ldst_byte_msk[1] & va_wtchpt_mask[6])) | (stb_ldst_byte_msk[2] & va_wtchpt_mask[5]))
    _va_wtchpt_msk_match_m_2 = ((_va_wtchpt_msk_match_m_1 | (stb_ldst_byte_msk[3] & va_wtchpt_mask[4])) | (stb_ldst_byte_msk[4] & va_wtchpt_mask[3]))
    _va_wtchpt_msk_match_m_3 = ((_va_wtchpt_msk_match_m_2 | (stb_ldst_byte_msk[5] & va_wtchpt_mask[2])) | (stb_ldst_byte_msk[6] & va_wtchpt_mask[1]))
    va_wtchpt_msk_match_m <= (_va_wtchpt_msk_match_m_3 | (stb_ldst_byte_msk[7] & va_wtchpt_mask[0]))
    bist_ctl_reg_in <= mux(bist_tap_wr_en, lsu_iobrdge_wr_data[6..0], st_rs3_data_g[6..0])
    mrgnctl_data_in <= mux(mrgn_tap_wr_en, lsu_iobrdge_wr_data, spc_mrgnctl_data_in)
    spc_mrgnctl_data_in <= mux((~rst_l), lit(0x5b5b555, width: 28), st_rs3_data_g[27..0])
    lsu_itlb_mrgn <= mrgn_ctl_reg[27..20]
    lsu_dtlb_mrgn <= mrgn_ctl_reg[19..12]
    lsu_ictag_mrgn <= mrgn_ctl_reg[11..8]
    lsu_dctag_mrgn <= mrgn_ctl_reg[7..4]
    lsu_mamem_mrgn <= mrgn_ctl_reg[3..0]
    ldiagctl_data_in <= (rst_l.replicate(2) & st_rs3_data_g[1..0])
    lsu_ifu_direct_map_l1 <= ldiag_ctl_reg[0]
    dc_direct_map <= ldiag_ctl_reg[1]
    lsu_iobrdge_rd_data <= misc_ctl_reg
    lsu_local_ldxa_data_g <= final_ldxa_data_g
    lsu_ldst_va_m <= ldst_va_m[12..0]
    lsu_ldst_va_m_buf <= ldst_va_m
    lsu_tlu_ldst_va_m <= ldst_va_m[9..0]
    lsu_ldst_va_g <= ldst_va_g[7..0]
    asi_state_g <= lsu_asi_state
    lsu_ifu_asi_state <= lsu_tlu_tlb_asi_state_m
    lngltncy_ldst_va <= ldst_va_dout[17..0]
    lngltncy_dmp_va <= ldst_va_dout[47..13]
    lsu_tlu_tlb_ldst_va_m <= lngltncy_ldst_va[10..0]
    lsu_tlu_tlb_dmp_va_m <= lngltncy_dmp_va
    lsu_ifu_asi_addr <= lngltncy_ldst_va
    lsu_diagnstc_wr_addr_e <= diag_va[10..0]
    lsu_diagnstc_dc_prty_invrt_e <= diag_va[20..13]
    lsu_diagnstc_wr_way_e <= cat(diag_va[12], diag_va[11])
    lsu_diag_va_prty_invrt <= diag_va[13]
    tlu_lsu_asi_g <= asi_stgw_q
    asi_stgw_si <= lit(0, width: 8)
    exu_tlu_wsr_data_w <= ff_wsr_data_w_q
    ff_wsr_data_w_si <= lit(0, width: 8)
    asi0_state_clkbuf_enb_l <= (~asi_state_wr_thrd[0])
    asi0_state_clkbuf_tmb_l <= (~se)
    asi_state0 <= asi0_state_ff_q
    asi0_state_ff_si <= lit(0, width: 8)
    asi1_state_clkbuf_enb_l <= (~asi_state_wr_thrd[1])
    asi1_state_clkbuf_tmb_l <= (~se)
    asi_state1 <= asi1_state_ff_q
    asi1_state_ff_si <= lit(0, width: 8)
    asi2_state_clkbuf_enb_l <= (~asi_state_wr_thrd[2])
    asi2_state_clkbuf_tmb_l <= (~se)
    asi_state2 <= asi2_state_ff_q
    asi2_state_ff_si <= lit(0, width: 8)
    asi3_state_clkbuf_enb_l <= (~asi_state_wr_thrd[3])
    asi3_state_clkbuf_tmb_l <= (~se)
    asi_state3 <= asi3_state_ff_q
    asi3_state_ff_si <= lit(0, width: 8)
    asi_state <= lsu_asi_mux_d_dout
    asi_state_e <= asistate_stge_q
    asistate_stge_si <= lit(0, width: 8)
    lsu_tlu_rsr_data_e <= rdasi_stge_q
    rdasi_stge_si <= lit(0, width: 8)
    asi_state_m <= asistate_stgm_q
    asistate_stgm_si <= lit(0, width: 8)
    lsu_asi_state <= asistate_stgg_q
    asistate_stgg_si <= lit(0, width: 8)
    pctxt0_state_clkbuf_enb_l <= (~pctxt_state_wr_thrd[0])
    pctxt0_state_clkbuf_tmb_l <= (~se)
    pctxt_state0_ff_din <= st_rs3_data_g[12..0]
    pctxt_state0 <= pctxt_state0_ff_q
    pctxt_state0_ff_si <= lit(0, width: 13)
    pctxt1_state_clkbuf_enb_l <= (~pctxt_state_wr_thrd[1])
    pctxt1_state_clkbuf_tmb_l <= (~se)
    pctxt_state1_ff_din <= st_rs3_data_g[12..0]
    pctxt_state1 <= pctxt_state1_ff_q
    pctxt_state1_ff_si <= lit(0, width: 13)
    pctxt2_state_clkbuf_enb_l <= (~pctxt_state_wr_thrd[2])
    pctxt2_state_clkbuf_tmb_l <= (~se)
    pctxt_state2_ff_din <= st_rs3_data_g[12..0]
    pctxt_state2 <= pctxt_state2_ff_q
    pctxt_state2_ff_si <= lit(0, width: 13)
    pctxt3_state_clkbuf_enb_l <= (~pctxt_state_wr_thrd[3])
    pctxt3_state_clkbuf_tmb_l <= (~se)
    pctxt_state3_ff_din <= st_rs3_data_g[12..0]
    pctxt_state3 <= pctxt_state3_ff_q
    pctxt_state3_ff_si <= lit(0, width: 13)
    sctxt0_state_clkbuf_enb_l <= (~sctxt_state_wr_thrd[0])
    sctxt0_state_clkbuf_tmb_l <= (~se)
    sctxt_state0_ff_din <= st_rs3_data_g[12..0]
    sctxt_state0 <= sctxt_state0_ff_q
    sctxt_state0_ff_si <= lit(0, width: 13)
    sctxt1_state_clkbuf_enb_l <= (~sctxt_state_wr_thrd[1])
    sctxt1_state_clkbuf_tmb_l <= (~se)
    sctxt_state1_ff_din <= st_rs3_data_g[12..0]
    sctxt_state1 <= sctxt_state1_ff_q
    sctxt_state1_ff_si <= lit(0, width: 13)
    sctxt2_state_clkbuf_enb_l <= (~sctxt_state_wr_thrd[2])
    sctxt2_state_clkbuf_tmb_l <= (~se)
    sctxt_state2_ff_din <= st_rs3_data_g[12..0]
    sctxt_state2 <= sctxt_state2_ff_q
    sctxt_state2_ff_si <= lit(0, width: 13)
    sctxt3_state_clkbuf_enb_l <= (~sctxt_state_wr_thrd[3])
    sctxt3_state_clkbuf_tmb_l <= (~se)
    sctxt_state3_ff_din <= st_rs3_data_g[12..0]
    sctxt_state3 <= sctxt_state3_ff_q
    sctxt_state3_ff_si <= lit(0, width: 13)
    current_pctxt_e <= current_pctxt_e_mux_dout
    current_sctxt_e <= current_sctxt_e_mux_dout
    tlb_ctxt <= tlb_ctxt_mux_dout
    tlb_ctxt_mux_in3 <= lit(0, width: 13)
    tlb_ctxt_mux_sel0 <= thread_sel_0_0
    tlb_ctxt_mux_sel1 <= thread_sel_1_1
    tlb_ctxt_mux_sel2 <= thread_sel_2_2
    tlb_ctxt_mux_sel3 <= thread_sel_3_3
    itrap_pctxt_e <= itrap_pctxt_e_mux_dout
    cctxt_stgm_din <= cat(current_ctxt_e, itrap_pctxt_e)
    current_pctxt_m <= cctxt_stgm_q[12..0]
    current_ctxt_m <= cctxt_stgm_q[25..13]
    cctxt_stgm_si <= lit(0, width: 26)
    pctxt_state <= pctxt_mx_dout
    sctxt_state <= sctxt_mx_dout
    pid_state0_clkbuf_enb_l <= (~pid_state_wr_en[0])
    pid_state0_clkbuf_tmb_l <= (~se)
    pid_state0 <= pid0_state_q
    pid0_state_si <= lit(0, width: 3)
    pid_state1_clkbuf_enb_l <= (~pid_state_wr_en[1])
    pid_state1_clkbuf_tmb_l <= (~se)
    pid_state1 <= pid1_state_q
    pid1_state_si <= lit(0, width: 3)
    pid_state2_clkbuf_enb_l <= (~pid_state_wr_en[2])
    pid_state2_clkbuf_tmb_l <= (~se)
    pid_state2 <= pid2_state_q
    pid2_state_si <= lit(0, width: 3)
    pid_state3_clkbuf_enb_l <= (~pid_state_wr_en[3])
    pid_state3_clkbuf_tmb_l <= (~se)
    pid_state3 <= pid3_state_q
    pid3_state_si <= lit(0, width: 3)
    cam_pid_e <= cam_pid_mx_dout
    pid_state <= pid_mx_dout
    lsu_ctl_state0_clkbuf_enb_l <= (~lsu_ctl_state_wr_en[0])
    lsu_ctl_state0_clkbuf_tmb_l <= (~se)
    lsu_ctl_reg0_ff2_si <= lit(0, width: 10)
    lsuctl_ctlbits0_clkbuf_enb_l <= (~lsuctl_ctlbits_wr_en[0])
    lsuctl_ctlbits0_clkbuf_tmb_l <= (~se)
    lsu_ctl_reg0_ff1_si <= lit(0, width: 4)
    lsu_ctl_state1_clkbuf_enb_l <= (~lsu_ctl_state_wr_en[1])
    lsu_ctl_state1_clkbuf_tmb_l <= (~se)
    lsu_ctl_reg1_ff2_si <= lit(0, width: 10)
    lsuctl_ctlbits1_clkbuf_enb_l <= (~lsuctl_ctlbits_wr_en[1])
    lsuctl_ctlbits1_clkbuf_tmb_l <= (~se)
    lsu_ctl_reg1_ff1_si <= lit(0, width: 4)
    lsu_ctl_state2_clkbuf_enb_l <= (~lsu_ctl_state_wr_en[2])
    lsu_ctl_state2_clkbuf_tmb_l <= (~se)
    lsu_ctl_reg2_ff2_si <= lit(0, width: 10)
    lsuctl_ctlbits2_clkbuf_enb_l <= (~lsuctl_ctlbits_wr_en[2])
    lsuctl_ctlbits2_clkbuf_tmb_l <= (~se)
    lsu_ctl_reg2_ff1_si <= lit(0, width: 4)
    lsu_ctl_state3_clkbuf_enb_l <= (~lsu_ctl_state_wr_en[3])
    lsu_ctl_state3_clkbuf_tmb_l <= (~se)
    lsu_ctl_reg3_ff2_si <= lit(0, width: 10)
    lsuctl_ctlbits3_clkbuf_enb_l <= (~lsuctl_ctlbits_wr_en[3])
    lsuctl_ctlbits3_clkbuf_tmb_l <= (~se)
    lsu_ctl_reg3_ff1_si <= lit(0, width: 4)
    lsu_ctl_reg <= lctlrg_mx_dout
    dfture_tap_rd_data <= dfture_tap_rd_data_mx_dout
    dfture_tap_rd_data_mx_in0 <= lsu_ctl_reg0_ff1_q
    dfture_tap_rd_data_mx_in1 <= lsu_ctl_reg1_ff1_q
    dfture_tap_rd_data_mx_in2 <= lsu_ctl_reg2_ff1_q
    dfture_tap_rd_data_mx_in3 <= lsu_ctl_reg3_ff1_q
    dfture_tap_rd_data_mx_sel0 <= dfture_tap_rd_en[0]
    dfture_tap_rd_data_mx_sel1 <= dfture_tap_rd_en[1]
    dfture_tap_rd_data_mx_sel2 <= dfture_tap_rd_en[2]
    dfture_tap_rd_data_mx_sel3 <= dfture_tap_rd_en[3]
    va_wtchpt_mask <= va_wtchpt_mask_mx_dout
    va_wtchpt_mask_mx_in0 <= lsu_ctl_reg0_ff2_q[9..2]
    va_wtchpt_mask_mx_in1 <= lsu_ctl_reg1_ff2_q[9..2]
    va_wtchpt_mask_mx_in2 <= lsu_ctl_reg2_ff2_q[9..2]
    va_wtchpt_mask_mx_in3 <= lsu_ctl_reg3_ff2_q[9..2]
    mrgnctl_clkbuf_enb_l <= (~mrgnctl_wr_en)
    mrgnctl_clkbuf_tmb_l <= (~se)
    mrgn_ctl_reg <= mrgnctl_ff_q
    mrgnctl_ff_si <= lit(0, width: 28)
    ldiagctl_clkbuf_enb_l <= (~ldiagctl_wr_en)
    ldiagctl_clkbuf_tmb_l <= (~se)
    ldiag_ctl_reg <= ldiagctl_ff_q
    ldiagctl_ff_si <= lit(0, width: 2)
    misc_ctl_sel_q <= misc_ctl_sel_stgg_q
    misc_ctl_sel_stgg_si <= lit(0, width: 4)
    misc_ctl_reg <= miscrg_mx_dout
    miscrg_mx_in0 <= cat(lit(0, width: 33), bist_ctl_reg_out)
    miscrg_mx_in1 <= cat(lit(0, width: 16), mrgn_ctl_reg)
    miscrg_mx_in2 <= cat(lit(0, width: 42), ldiag_ctl_reg)
    miscrg_mx_in3 <= cat(lit(0, width: 40), dfture_tap_rd_data)
    miscrg_mx_sel0 <= misc_ctl_sel_0_0
    miscrg_mx_sel1 <= misc_ctl_sel_1_1
    miscrg_mx_sel2 <= misc_ctl_sel_2_2
    miscrg_mx_sel3 <= misc_ctl_sel_3_3
    ldxa_data_fmx1 <= lsuasi_fmx1_dout
    lsuasi_fmx1_in2 <= cat(lit(0, width: 10), pid_state)
    lsuasi_fmx1_sel0 <= lsu_asi_sel_fmx1[0]
    lsuasi_fmx1_sel1 <= lsu_asi_sel_fmx1[1]
    lsuasi_fmx1_sel2 <= lsu_asi_sel_fmx1[2]
    final_ldxa_data_g <= lsuasi_fmx2_dout
    lsuasi_fmx2_in0 <= cat(lit(0, width: 35), ldxa_data_fmx1)
    lsuasi_fmx2_in1 <= cat(
      lit(0, width: 15), lsu_ctl_reg[13..6], lit(0, width: 2), lsu_ctl_reg[5..4], lit(0, width: 17),
      lsu_ctl_reg[3..0]
    )
    lsuasi_fmx2_in2 <= cat(lit(0, width: 4), misc_ctl_reg)
    lsuasi_fmx2_sel0 <= lsu_asi_sel_fmx2[0]
    lsuasi_fmx2_sel1 <= lsu_asi_sel_fmx2[1]
    lsuasi_fmx2_sel2 <= lsu_asi_sel_fmx2[2]
    ldst_va_m <= va_stgm_q
    va_stgm_si <= lit(0, width: 48)
    ldst_va_g <= va_stgg_q
    va_stgg_si <= lit(0, width: 48)
    tlb_access0_clkbuf_enb_l <= (~tlb_access_en0_g)
    tlb_access0_clkbuf_tmb_l <= (~se)
    asi_thrd0_din <= cat(asi_state_g, ldst_va_g)
    ldst_va0 <= asi_thrd0_q[47..0]
    tlb_asi_state0 <= asi_thrd0_q[55..48]
    asi_thrd0_si <= lit(0, width: 56)
    tlb_access1_clkbuf_enb_l <= (~tlb_access_en1_g)
    tlb_access1_clkbuf_tmb_l <= (~se)
    asi_thrd1_din <= cat(asi_state_g, ldst_va_g)
    ldst_va1 <= asi_thrd1_q[47..0]
    tlb_asi_state1 <= asi_thrd1_q[55..48]
    asi_thrd1_si <= lit(0, width: 56)
    tlb_access2_clkbuf_enb_l <= (~tlb_access_en2_g)
    tlb_access2_clkbuf_tmb_l <= (~se)
    asi_thrd2_din <= cat(asi_state_g, ldst_va_g)
    ldst_va2 <= asi_thrd2_q[47..0]
    tlb_asi_state2 <= asi_thrd2_q[55..48]
    asi_thrd2_si <= lit(0, width: 56)
    tlb_access3_clkbuf_enb_l <= (~tlb_access_en3_g)
    tlb_access3_clkbuf_tmb_l <= (~se)
    asi_thrd3_din <= cat(asi_state_g, ldst_va_g)
    ldst_va3 <= asi_thrd3_q[47..0]
    tlb_asi_state3 <= asi_thrd3_q[55..48]
    asi_thrd3_si <= lit(0, width: 56)
    ldst_va_dout <= ldst_va_mx_dout[47..0]
    lsu_tlu_tlb_asi_state_m <= ldst_va_mx_dout[55..48]
    ldst_va_mx_in0 <= cat(tlb_asi_state0, ldst_va0)
    ldst_va_mx_in1 <= cat(tlb_asi_state1, ldst_va1)
    ldst_va_mx_in2 <= cat(tlb_asi_state2, ldst_va2)
    ldst_va_mx_in3 <= cat(tlb_asi_state3, ldst_va3)
    diag_va <= diag_va_mx_dout
    diag_va_mx_in0 <= ldst_va0[20..0]
    diag_va_mx_in1 <= ldst_va1[20..0]
    diag_va_mx_in2 <= ldst_va2[20..0]
    diag_va_mx_in3 <= ldst_va3[20..0]
    diag_va_mx_sel0 <= diagnstc_va_sel_0_0
    diag_va_mx_sel1 <= diagnstc_va_sel_1_1
    diag_va_mx_sel2 <= diagnstc_va_sel_2_2
    diag_va_mx_sel3 <= diagnstc_va_sel_3_3
    dcfill_addr_m <= filla_stgm_q
    filla_stgm_si <= lit(0, width: 7)
    dcfill_addr_g <= filla_stgg_q
    filla_stgg_si <= lit(0, width: 7)
    error_pa_g <= epa_stgg_q
    epa_stgg_si <= lit(0, width: 29)
    err_addr_g <= erra_mx_dout
    erra_mx_in0 <= ldst_va_g[47..4]
    erra_mx_in1 <= cat(lit(0, width: 38), async_tlb_index)
    erra_mx_in2 <= cat(lit(0, width: 8), error_pa_g, dcfill_addr_g)
    erra_mx_sel0 <= lsu_err_addr_sel[0]
    erra_mx_sel1 <= lsu_err_addr_sel[1]
    erra_mx_sel2 <= lsu_err_addr_sel[2]
    lsu_ifu_err_addr <= errad_stgg_q
    errad_stgg_si <= lit(0, width: 44)
    thread_sel_0_0 <= (thread_pctxt & (~rst_tri_en))
    thread_sel_1_1 <= (thread_sctxt & (~rst_tri_en))
    thread_sel_2_2 <= (thread_actxt & (~rst_tri_en))
    thread_sel_3_3 <= (thread_default | rst_tri_en)
    thread_sel <= cat(thread_sel_3_3, thread_sel_2_2, thread_sel_1_1, thread_sel_0_0)
    misc_ctl_sel_0_0 <= (misc_ctl_sel_q[0] & (~rst_tri_en))
    misc_ctl_sel_1_1 <= (misc_ctl_sel_q[1] & (~rst_tri_en))
    misc_ctl_sel_2_2 <= (misc_ctl_sel_q[2] | rst_tri_en)
    misc_ctl_sel_3_3 <= (misc_ctl_sel_q[3] & (~rst_tri_en))
    misc_ctl_sel <= cat(misc_ctl_sel_3_3, misc_ctl_sel_2_2, misc_ctl_sel_1_1, misc_ctl_sel_0_0)
    diagnstc_va_sel_0_0 <= (lsu_diagnstc_va_sel[0] & (~rst_tri_en))
    diagnstc_va_sel_1_1 <= (lsu_diagnstc_va_sel[1] & (~rst_tri_en))
    diagnstc_va_sel_2_2 <= (lsu_diagnstc_va_sel[2] & (~rst_tri_en))
    diagnstc_va_sel_3_3 <= (lsu_diagnstc_va_sel[3] | rst_tri_en)
    diagnstc_va_sel <= cat(diagnstc_va_sel_3_3, diagnstc_va_sel_2_2, diagnstc_va_sel_1_1, diagnstc_va_sel_0_0)
    lsu_ctl_reg0 <= cat(lsu_ctl_reg0_ff2_q, lsu_ctl_reg0_ff1_q)
    lsu_ctl_reg1 <= cat(lsu_ctl_reg1_ff2_q, lsu_ctl_reg1_ff1_q)
    lsu_ctl_reg2 <= cat(lsu_ctl_reg2_ff2_q, lsu_ctl_reg2_ff1_q)
    lsu_ctl_reg3 <= cat(lsu_ctl_reg3_ff2_q, lsu_ctl_reg3_ff1_q)
    so <= lit(0, width: 1)
  end
end
