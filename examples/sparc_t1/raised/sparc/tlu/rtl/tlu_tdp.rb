# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: tlu_tdp.v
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

# design/sys/iop/sparc/tlu/rtl/tlu_tdp.v:43 (fixed configuration)
class TluTdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_tdp"
  end

  input :fast_boot
  input :tlu_pib_rsr_data_e, width: 64
  output :tlu_restore_pc_w1, width: 49
  output :tlu_restore_npc_w1, width: 49
  output :tlu_partial_trap_pc_w1, width: 34
  output :tsa_wdata, width: 136
  output :tlu_int_pstate_ie, width: 4
  output :local_pstate_ie, width: 4
  output :tlu_ifu_pstate_pef, width: 4
  output :tlu_lsu_pstate_cle, width: 4
  output :tlu_lsu_pstate_priv, width: 4
  output :tlu_int_redmode, width: 4
  output :tlu_lsu_redmode, width: 4
  output :tlu_sscan_test_data, width: 51
  output :tlu_pstate_am, width: 4
  output :tlu_sftint_id, width: 4
  output :tlu_dnrtry_global_g, width: 2
  output :tlu_tick_incr_din, width: 62
  output :tlu_exu_rsr_data_m, width: 64
  output :tlu_hpstate_priv, width: 4
  output :local_hpstate_priv, width: 4
  output :local_hpstate_enb, width: 4
  output :local_pstate_priv, width: 4
  output :tlu_hpstate_enb, width: 4
  output :tlu_hintp, width: 4
  input :tlu_por_rstint_g, width: 4
  output :tcl_hpstate_priv, width: 4
  output :tcl_hpstate_enb, width: 4
  input :tlu_trap_hpstate_enb
  output :tlu_hpstate_tlz, width: 4
  output :tlu_asi_state_e, width: 8
  output :tlu_hpstate_ibe, width: 4
  output :so
  input :tsa_rdata, width: 134
  input :tlu_wsr_data_w, width: 64
  input :lsu_tlu_rsr_data_e, width: 8
  input :tlu_ibrkpt_trap_w2
  input :rclk
  input :tlu_rst
  input :tlu_thrd_wsel_w2, width: 4
  input :ifu_lsu_imm_asi_d, width: 8
  input :tlu_final_ttype_w2, width: 9
  input :tlu_pstate_din_sel0, width: 2
  input :tlu_pstate_din_sel1, width: 2
  input :tlu_pstate_din_sel2, width: 2
  input :tlu_pstate_din_sel3, width: 2
  input :ifu_lsu_imm_asi_vld_d
  input :lsu_asi_reg0, width: 8
  input :lsu_asi_reg1, width: 8
  input :lsu_asi_reg2, width: 8
  input :lsu_asi_reg3, width: 8
  input :exu_tlu_ccr0_w, width: 8
  input :exu_tlu_ccr1_w, width: 8
  input :exu_tlu_ccr2_w, width: 8
  input :exu_tlu_ccr3_w, width: 8
  input :exu_tlu_cwp0, width: 3
  input :exu_tlu_cwp1, width: 3
  input :exu_tlu_cwp2, width: 3
  input :exu_tlu_cwp3, width: 3
  input :tlu_trap_cwp_en, width: 4
  input :tlu_pc_new_w, width: 49
  input :tlu_npc_new_w, width: 49
  input :tlu_sftint_en_l_g, width: 4
  input :tlu_sftint_mx_sel, width: 4
  input :tlu_set_sftint_l_g
  input :tlu_wr_tsa_inst_w2
  input :tlu_clr_sftint_l_g
  input :tlu_wr_sftint_l_g
  input :tlu_sftint_penc_sel, width: 4
  input :tlu_tba_en_l, width: 4
  input :tlu_tick_en_l
  input :tlu_tickcmp_sel, width: 4
  input :tlu_tickcmp_en_l, width: 4
  input :tlu_update_pc_l_w, width: 4
  input :tlu_tl_gt_0_w2
  input :pib_pich_wrap, width: 4
  input :tlu_select_tba_w2
  input :tlu_select_redmode
  input :tlu_update_pstate_l_w2, width: 4
  input :tlu_pil, width: 4
  input :tlu_trp_lvl, width: 3
  input :tlu_tick_npt
  input :tlu_thrd_rsel_e, width: 4
  input :tlu_tick_incr_dout, width: 61
  input :tlu_rdpr_mx1_sel, width: 3
  input :tlu_rdpr_mx2_sel, width: 3
  input :tlu_rdpr_mx3_sel, width: 2
  input :tlu_rdpr_mx4_sel, width: 2
  input :tlu_hpstate_din_sel0, width: 2
  input :tlu_hpstate_din_sel1, width: 2
  input :tlu_pc_mxsel_w2, width: 3
  input :tlu_hpstate_din_sel2, width: 2
  input :tlu_hpstate_din_sel3, width: 2
  input :tlu_update_hpstate_l_w2, width: 4
  input :tlu_htba_en_l, width: 4
  input :tlu_rdpr_mx5_sel, width: 3
  input :tlu_rdpr_mx6_sel, width: 3
  input :pib_picl_wrap, width: 4
  input :tlu_rdpr_mx7_sel, width: 4
  input :tlu_htickcmp_intdis
  input :tlu_stickcmp_en_l, width: 4
  input :tlu_htickcmp_en_l, width: 4
  input :tlu_gl_lvl0, width: 2
  input :tlu_gl_lvl1, width: 2
  input :tlu_gl_lvl2, width: 2
  input :tlu_gl_lvl3, width: 2
  input :tlu_wr_hintp_g, width: 4
  input :tlu_set_hintp_sel_g, width: 4
  input :ctu_sscan_tid, width: 4
  input :si
  input :se

  wire :local_rst
  wire :se_l
  wire :tlu_rdpr_mx1_out, width: 64
  wire :tlu_rdpr_mx2_out, width: 4
  wire :tlu_rdpr_mx3_out, width: 17
  wire :tlu_rdpr_mx4_out, width: 48
  wire :rdpr_mx1_onehot_sel
  wire :rdpr_mx2_onehot_sel
  wire :rdpr_mx3_onehot_sel
  wire :rdpr_mx4_onehot_sel
  wire :rdpr_mx5_onehot_sel
  wire :rdpr_mx6_onehot_sel
  wire :true_tba0, width: 33
  wire :true_tba1, width: 33
  wire :true_tba2, width: 33
  wire :true_tba3, width: 33
  wire :true_tick, width: 61
  wire :true_pc0, width: 49
  wire :true_pc1, width: 49
  wire :true_pc2, width: 49
  wire :true_pc3, width: 49
  wire :sscan_data_test0, width: 51
  wire :sscan_data_test1, width: 51
  wire :sscan_data_test2, width: 51
  wire :sscan_data_test3, width: 51
  wire :tdp_sscan_test_data, width: 51
  wire :sscan_tid_sel, width: 4
  wire :true_npc0, width: 49
  wire :true_npc1, width: 49
  wire :true_npc2, width: 49
  wire :true_npc3, width: 49
  wire :trap_tsa_wdata, width: 136
  wire :trap0_tsa_wdata, width: 136
  wire :trap1_tsa_wdata, width: 136
  wire :trap2_tsa_wdata, width: 136
  wire :trap3_tsa_wdata, width: 136
  wire :wrpr_tsa_wdata, width: 136
  wire :tstate_rdata, width: 48
  wire :tstate_dummy_zero, width: 2
  wire :compose_tstate, width: 29
  wire :compose_htstate, width: 4
  wire :global_rdata, width: 2
  wire :wsr_data_w, width: 17
  wire :wsr_data_w2, width: 48
  wire :trap_pc0, width: 47
  wire :trap_pc1, width: 47
  wire :trap_pc2, width: 47
  wire :trap_pc3, width: 47
  wire :trap_npc0, width: 47
  wire :trap_npc1, width: 47
  wire :trap_npc2, width: 47
  wire :trap_npc3, width: 47
  wire :trap_ccr0, width: 8
  wire :trap_ccr1, width: 8
  wire :trap_ccr2, width: 8
  wire :trap_ccr3, width: 8
  wire :trap_asi0, width: 8
  wire :trap_asi1, width: 8
  wire :trap_asi2, width: 8
  wire :trap_asi3, width: 8
  wire :trap_cwp0, width: 3
  wire :trap_cwp1, width: 3
  wire :trap_cwp2, width: 3
  wire :trap_cwp3, width: 3
  wire :tlu_cwp0, width: 3
  wire :tlu_cwp1, width: 3
  wire :tlu_cwp2, width: 3
  wire :tlu_cwp3, width: 3
  wire :imm_asi_e, width: 8
  wire :asi_state_reg_e, width: 8
  wire :asi_state_final_e, width: 8
  wire :imm_asi_vld_e
  wire :sftint0, width: 17
  wire :sftint1, width: 17
  wire :sftint2, width: 17
  wire :sftint3, width: 17
  wire :sftint_set_din, width: 17
  wire :sftint_clr_din, width: 17
  wire :sftint_wr_din, width: 17
  wire :sftint_din, width: 17
  wire :sftint, width: 17
  wire :sftint_b0_din, width: 4
  wire :sftint_b0_en, width: 4
  wire :sftint_b15_din, width: 4
  wire :sftint_b15_en, width: 4
  wire :sftint_b16_din, width: 4
  wire :sftint_b16_en, width: 4
  wire :sftint_lvl14, width: 4
  wire :sftin_din_mxsel, width: 4
  wire :tcmp0_clk
  wire :tcmp1_clk
  wire :tcmp2_clk
  wire :tcmp3_clk
  wire :sftint_penc_din, width: 15
  wire :sftint0_clk
  wire :sftint1_clk
  wire :sftint2_clk
  wire :sftint3_clk
  wire :tba_data, width: 33
  wire :tba_rdata, width: 33
  wire :tlu_rstvaddr_base, width: 34
  wire :htba_data, width: 34
  wire :tba0_clk
  wire :tba1_clk
  wire :tba2_clk
  wire :tba3_clk
  wire :restore_pc_w2, width: 49
  wire :restore_npc_w2, width: 49
  wire :partial_trap_pc_w2, width: 34
  wire :pc0_clk
  wire :pc1_clk
  wire :pc2_clk
  wire :pc3_clk
  wire :true_tickcmp0, width: 64
  wire :true_tickcmp1, width: 64
  wire :true_tickcmp2, width: 64
  wire :true_tickcmp3, width: 64
  wire :tickcmp_rdata, width: 64
  wire :tickcmp_intdis_din, width: 4
  wire :tickcmp_intdis_en, width: 4
  wire :tickcmp_int, width: 4
  wire :tlu_set_hintp_g, width: 4
  wire :tlu_hintp_en_l_g, width: 4
  wire :tlu_htick_match
  wire :tick_match
  wire :tickcmp_data, width: 61
  wire :tick_din, width: 61
  wire :true_pstate0, width: 12
  wire :true_pstate1, width: 12
  wire :true_pstate2, width: 12
  wire :true_pstate3, width: 12
  wire :trap_pstate0, width: 8
  wire :trap_pstate1, width: 8
  wire :trap_pstate2, width: 8
  wire :trap_pstate3, width: 8
  wire :dnrtry_pstate_m, width: 6
  wire :dnrtry_pstate_g, width: 6
  wire :dnrtry_pstate_w2, width: 6
  wire :wsr_data_pstate_w2, width: 6
  wire :ntrap_pstate0, width: 6
  wire :ntrap_pstate1, width: 6
  wire :ntrap_pstate2, width: 6
  wire :ntrap_pstate3, width: 6
  wire :pstate_priv_set
  wire :hpstate_priv_set
  wire :pstate_priv_thrd_set, width: 4
  wire :pstate_priv_update_w2, width: 4
  wire :hpstate_dnrtry_priv_w2, width: 4
  wire :hpstate_enb_set, width: 4
  wire :hpstate_ibe_set, width: 4
  wire :hpstate_tlz_set, width: 4
  wire :hpstate_priv_update_w2, width: 4
  wire :tlu_select_tle, width: 4
  wire :tlu_select_cle, width: 4
  wire :tlu_pstate_tle, width: 4
  wire :restore_pstate0, width: 6
  wire :restore_pstate1, width: 6
  wire :restore_pstate2, width: 6
  wire :restore_pstate3, width: 6
  wire :restore_pstate0_w3, width: 6
  wire :restore_pstate1_w3, width: 6
  wire :restore_pstate2_w3, width: 6
  wire :restore_pstate3_w3, width: 6
  wire :tlu_pstate_nt_sel0
  wire :tlu_pstate_nt_sel1
  wire :tlu_pstate_nt_sel2
  wire :tlu_pstate_nt_sel3
  wire :tlu_pstate_wsr_sel0
  wire :tlu_pstate_wsr_sel1
  wire :tlu_pstate_wsr_sel2
  wire :tlu_pstate_wsr_sel3
  wire :hpstate_redmode
  wire :pstate0_clk
  wire :pstate1_clk
  wire :pstate2_clk
  wire :pstate3_clk
  wire :stcmp0_clk
  wire :stcmp1_clk
  wire :stcmp2_clk
  wire :stcmp3_clk
  wire :htcmp0_clk
  wire :htcmp1_clk
  wire :htcmp2_clk
  wire :htcmp3_clk
  wire :tlu_hpstate_hnt_sel0
  wire :tlu_hpstate_hnt_sel1
  wire :tlu_hpstate_hnt_sel2
  wire :tlu_hpstate_hnt_sel3
  wire :tlu_hpstate_wsr_sel0
  wire :tlu_hpstate_wsr_sel1
  wire :tlu_hpstate_wsr_sel2
  wire :tlu_hpstate_wsr_sel3
  wire :pc_bit15_sel
  wire :htba0_clk
  wire :htba1_clk
  wire :htba2_clk
  wire :htba3_clk
  wire :hpstate0_clk
  wire :hpstate1_clk
  wire :hpstate2_clk
  wire :hpstate3_clk
  wire :hintp0_clk
  wire :hintp1_clk
  wire :hintp2_clk
  wire :hintp3_clk
  wire :hintp_rdata
  wire :hintp_din, width: 4
  wire :stickcmp_rdata, width: 64
  wire :true_stickcmp0, width: 64
  wire :true_stickcmp1, width: 64
  wire :true_stickcmp2, width: 64
  wire :true_stickcmp3, width: 64
  wire :stickcmp_intdis_din, width: 4
  wire :stickcmp_intdis_en, width: 4
  wire :stickcmp_int, width: 4
  wire :stick_match
  wire :stickcmp_data, width: 61
  wire :htickcmp_rdata, width: 63
  wire :htickcmp_data, width: 61
  wire :true_htickcmp0, width: 63
  wire :true_htickcmp1, width: 63
  wire :true_htickcmp2, width: 63
  wire :true_htickcmp3, width: 63
  wire :true_hpstate0, width: 5
  wire :true_hpstate1, width: 5
  wire :true_hpstate2, width: 5
  wire :true_hpstate3, width: 5
  wire :true_hpstate, width: 5
  wire :tsa_dnrtry_hpstate_m, width: 4
  wire :tsa_dnrtry_hpstate_g, width: 4
  wire :tsa_dnrtry_hpstate_w2, width: 4
  wire :dnrtry_hpstate0_w2, width: 5
  wire :dnrtry_hpstate1_w2, width: 5
  wire :dnrtry_hpstate2_w2, width: 5
  wire :dnrtry_hpstate3_w2, width: 5
  wire :hntrap_hpstate0_w2, width: 5
  wire :hntrap_hpstate1_w2, width: 5
  wire :hntrap_hpstate2_w2, width: 5
  wire :hntrap_hpstate3_w2, width: 5
  wire :wsr_data_hpstate_w2, width: 5
  wire :restore_hpstate0, width: 5
  wire :restore_hpstate1, width: 5
  wire :restore_hpstate2, width: 5
  wire :restore_hpstate3, width: 5
  wire :true_htba0, width: 34
  wire :true_htba1, width: 34
  wire :true_htba2, width: 34
  wire :true_htba3, width: 34
  wire :dnrtry_global_m, width: 2
  wire :tlu_rdpr_mx5_out, width: 64
  wire :tlu_rdpr_mx6_out, width: 17
  wire :tlu_rdpr_mx7_out, width: 64
  wire :tlu_exu_rsr_data_e, width: 64
  wire :clk
  wire :sftint_rdata, width: 17
  wire :htba_rdata, width: 34
  wire :pstate_rdata, width: 12
  wire :hpstate_rdata, width: 12
  wire :htstate_rdata, width: 12
  wire :dff_tlu_cwp0_q, width: 3
  wire :dff_tlu_cwp0_si, width: 3
  wire :dff_tlu_cwp1_q, width: 3
  wire :dff_tlu_cwp1_si, width: 3
  wire :dff_tlu_cwp2_q, width: 3
  wire :dff_tlu_cwp2_si, width: 3
  wire :dff_tlu_cwp3_q, width: 3
  wire :dff_tlu_cwp3_si, width: 3
  wire :dffe_trap_cwp0_en
  wire :dffe_trap_cwp0_q, width: 3
  wire :dffe_trap_cwp0_si, width: 3
  wire :dffe_trap_cwp1_en
  wire :dffe_trap_cwp1_q, width: 3
  wire :dffe_trap_cwp1_si, width: 3
  wire :dffe_trap_cwp2_en
  wire :dffe_trap_cwp2_q, width: 3
  wire :dffe_trap_cwp2_si, width: 3
  wire :dffe_trap_cwp3_en
  wire :dffe_trap_cwp3_q, width: 3
  wire :dffe_trap_cwp3_si, width: 3
  wire :dff_imm_asi_e_q, width: 8
  wire :dff_imm_asi_e_si, width: 8
  wire :dffr_imm_asi_vld_e_si
  wire :mx_tlu_asi_state_e_dout, width: 8
  wire :mx_tlu_asi_state_e_sel0
  wire :mx_tlu_asi_state_e_sel1
  wire :mx_tlu_asi_state_e_sel2
  wire :mx_tlu_asi_state_e_sel3
  wire :mx_asi_state_final_e_dout, width: 8
  wire :mx_asi_state_final_e_sel1
  wire :tsawdsel_dout, width: 136
  wire :tsawdsel_sel0
  wire :tsawdsel_sel1
  wire :tsawdsel_sel2
  wire :tsawdsel_sel3
  wire :dff_wsr_data_w2_din, width: 48
  wire :dff_wsr_data_w2_q, width: 48
  wire :dff_wsr_data_w2_si, width: 48
  wire :tsawdata_sel_dout, width: 136
  wire :tsawdata_sel_sel0
  wire :mx_sftint_dout, width: 17
  wire :mx_sftint_sel0
  wire :mx_sftint_sel1
  wire :mx_sftint_sel2
  wire :mx_sftint_sel3
  wire :mx_sftint_din_dout, width: 17
  wire :mx_sftint_din_sel0
  wire :mx_sftint_din_sel1
  wire :mx_sftint_din_sel2
  wire :mx_sftint_din_sel3
  wire :clkbf_st0_enb_l
  wire :clkbf_st1_enb_l
  wire :clkbf_st2_enb_l
  wire :clkbf_st3_enb_l
  wire :dffr_sftint0_din, width: 14
  wire :dffr_sftint0_q, width: 14
  wire :dffr_sftint0_si, width: 14
  wire :dffre_sftint0_b0_din
  wire :dffre_sftint0_b0_en
  wire :dffre_sftint0_b0_q
  wire :dffre_sftint0_b0_si
  wire :dffre_sftint0_b15_din
  wire :dffre_sftint0_b15_en
  wire :dffre_sftint0_b15_q
  wire :dffre_sftint0_b15_si
  wire :dffre_sftint0_b16_din
  wire :dffre_sftint0_b16_en
  wire :dffre_sftint0_b16_q
  wire :dffre_sftint0_b16_si
  wire :sftint1ff_din, width: 14
  wire :sftint1ff_q, width: 14
  wire :sftint1ff_si, width: 14
  wire :dffre_sftint1_b0_din
  wire :dffre_sftint1_b0_en
  wire :dffre_sftint1_b0_q
  wire :dffre_sftint1_b0_si
  wire :dffre_sftint1_b15_din
  wire :dffre_sftint1_b15_en
  wire :dffre_sftint1_b15_q
  wire :dffre_sftint1_b15_si
  wire :dffre_sftint1_b16_din
  wire :dffre_sftint1_b16_en
  wire :dffre_sftint1_b16_q
  wire :dffre_sftint1_b16_si
  wire :sftint2ff_din, width: 14
  wire :sftint2ff_q, width: 14
  wire :sftint2ff_si, width: 14
  wire :dffre_sftint2_b0_din
  wire :dffre_sftint2_b0_en
  wire :dffre_sftint2_b0_q
  wire :dffre_sftint2_b0_si
  wire :dffre_sftint2_b15_din
  wire :dffre_sftint2_b15_en
  wire :dffre_sftint2_b15_q
  wire :dffre_sftint2_b15_si
  wire :dffre_sftint2_b16_din
  wire :dffre_sftint2_b16_en
  wire :dffre_sftint2_b16_q
  wire :dffre_sftint2_b16_si
  wire :sftint3ff_din, width: 14
  wire :sftint3ff_q, width: 14
  wire :sftint3ff_si, width: 14
  wire :dffre_sftint3_b0_din
  wire :dffre_sftint3_b0_en
  wire :dffre_sftint3_b0_q
  wire :dffre_sftint3_b0_si
  wire :dffre_sftint3_b15_din
  wire :dffre_sftint3_b15_en
  wire :dffre_sftint3_b15_q
  wire :dffre_sftint3_b15_si
  wire :dffre_sftint3_b16_din
  wire :dffre_sftint3_b16_en
  wire :dffre_sftint3_b16_q
  wire :dffre_sftint3_b16_si
  wire :mx_sftint_penc_din_dout, width: 15
  wire :mx_sftint_penc_din_in0, width: 15
  wire :mx_sftint_penc_din_in1, width: 15
  wire :mx_sftint_penc_din_in2, width: 15
  wire :mx_sftint_penc_din_in3, width: 15
  wire :mx_sftint_penc_din_sel0
  wire :mx_sftint_penc_din_sel1
  wire :mx_sftint_penc_din_sel2
  wire :mx_sftint_penc_din_sel3
  wire :prencoder16_dout, width: 4
  wire :sftint_mx_rsel_dout, width: 17
  wire :sftint_mx_rsel_sel0
  wire :sftint_mx_rsel_sel1
  wire :sftint_mx_rsel_sel2
  wire :sftint_mx_rsel_sel3
  wire :clkbf_tba0_enb_l
  wire :clkbf_tba1_enb_l
  wire :clkbf_tba2_enb_l
  wire :clkbf_tba3_enb_l
  wire :tba0_din, width: 33
  wire :tba0_q, width: 33
  wire :tba0_si, width: 33
  wire :tba1_din, width: 33
  wire :tba1_q, width: 33
  wire :tba1_si, width: 33
  wire :tba2_din, width: 33
  wire :tba2_q, width: 33
  wire :tba2_si, width: 33
  wire :tba3_din, width: 33
  wire :tba3_q, width: 33
  wire :tba3_si, width: 33
  wire :mux_tba_data_dout, width: 33
  wire :mux_tba_data_sel0
  wire :mux_tba_data_sel1
  wire :mux_tba_data_sel2
  wire :mux_tba_data_sel3
  wire :tba_mx_rsel_dout, width: 33
  wire :tba_mx_rsel_sel0
  wire :tba_mx_rsel_sel1
  wire :tba_mx_rsel_sel2
  wire :tba_mx_rsel_sel3
  wire :clkbf_htba0_enb_l
  wire :clkbf_htba1_enb_l
  wire :clkbf_htba2_enb_l
  wire :clkbf_htba3_enb_l
  wire :dff_true_htba0_din, width: 34
  wire :dff_true_htba0_q, width: 34
  wire :dff_true_htba0_si, width: 34
  wire :dff_true_htba1_din, width: 34
  wire :dff_true_htba1_q, width: 34
  wire :dff_true_htba1_si, width: 34
  wire :dff_true_htba2_din, width: 34
  wire :dff_true_htba2_q, width: 34
  wire :dff_true_htba2_si, width: 34
  wire :dff_true_htba3_din, width: 34
  wire :dff_true_htba3_q, width: 34
  wire :dff_true_htba3_si, width: 34
  wire :mux_htba_rdata_dout, width: 34
  wire :mux_htba_rdata_sel0
  wire :mux_htba_rdata_sel1
  wire :mux_htba_rdata_sel2
  wire :mux_htba_rdata_sel3
  wire :mux_htba_data_dout, width: 34
  wire :mux_htba_data_sel0
  wire :mux_htba_data_sel1
  wire :mux_htba_data_sel2
  wire :mux_htba_data_sel3
  wire :tick_sel_dout, width: 61
  wire :tick_sel_in0, width: 61
  wire :tick_sel_sel0
  wire :tick0123_q, width: 61
  wire :tick0123_si, width: 61
  wire :clkbf_tcmp0_enb_l
  wire :clkbf_tcmp1_enb_l
  wire :clkbf_tcmp2_enb_l
  wire :clkbf_tcmp3_enb_l
  wire :dffe_tickcmp_intdis0_din
  wire :dffe_tickcmp_intdis0_en
  wire :dffe_tickcmp_intdis0_q
  wire :dffe_tickcmp_intdis0_si
  wire :tickcmp0_din, width: 63
  wire :tickcmp0_q, width: 63
  wire :tickcmp0_si, width: 63
  wire :dffe_tickcmp_intdis1_din
  wire :dffe_tickcmp_intdis1_en
  wire :dffe_tickcmp_intdis1_q
  wire :dffe_tickcmp_intdis1_si
  wire :tickcmp1_din, width: 63
  wire :tickcmp1_q, width: 63
  wire :tickcmp1_si, width: 63
  wire :dffe_tickcmp_intdis2_din
  wire :dffe_tickcmp_intdis2_en
  wire :dffe_tickcmp_intdis2_q
  wire :dffe_tickcmp_intdis2_si
  wire :tickcmp2_din, width: 63
  wire :tickcmp2_q, width: 63
  wire :tickcmp2_si, width: 63
  wire :dffe_tickcmp_intdis3_din
  wire :dffe_tickcmp_intdis3_en
  wire :dffe_tickcmp_intdis3_q
  wire :dffe_tickcmp_intdis3_si
  wire :tickcmp3_din, width: 63
  wire :tickcmp3_q, width: 63
  wire :tickcmp3_si, width: 63
  wire :tcmp_mx_sel_dout, width: 61
  wire :tcmp_mx_sel_in0, width: 61
  wire :tcmp_mx_sel_in1, width: 61
  wire :tcmp_mx_sel_in2, width: 61
  wire :tcmp_mx_sel_in3, width: 61
  wire :tcmp_mx_sel_sel0
  wire :tcmp_mx_sel_sel1
  wire :tcmp_mx_sel_sel2
  wire :tcmp_mx_sel_sel3
  wire :tcmp_mx_rsel_dout, width: 64
  wire :tcmp_mx_rsel_sel0
  wire :tcmp_mx_rsel_sel1
  wire :tcmp_mx_rsel_sel2
  wire :tcmp_mx_rsel_sel3
  wire :clkbf_stcmp0_enb_l
  wire :clkbf_stcmp1_enb_l
  wire :clkbf_stcmp2_enb_l
  wire :clkbf_stcmp3_enb_l
  wire :dffe_stickcmp_intdis0_din
  wire :dffe_stickcmp_intdis0_en
  wire :dffe_stickcmp_intdis0_q
  wire :dffe_stickcmp_intdis0_si
  wire :stickcmp0_din, width: 63
  wire :stickcmp0_q, width: 63
  wire :stickcmp0_si, width: 63
  wire :dffe_stickcmp_intdis1_din
  wire :dffe_stickcmp_intdis1_en
  wire :dffe_stickcmp_intdis1_q
  wire :dffe_stickcmp_intdis1_si
  wire :stickcmp1_din, width: 63
  wire :stickcmp1_q, width: 63
  wire :stickcmp1_si, width: 63
  wire :dffe_stickcmp_intdis2_din
  wire :dffe_stickcmp_intdis2_en
  wire :dffe_stickcmp_intdis2_q
  wire :dffe_stickcmp_intdis2_si
  wire :stickcmp2_din, width: 63
  wire :stickcmp2_q, width: 63
  wire :stickcmp2_si, width: 63
  wire :dffe_stickcmp_intdis3_din
  wire :dffe_stickcmp_intdis3_en
  wire :dffe_stickcmp_intdis3_q
  wire :dffe_stickcmp_intdis3_si
  wire :stickcmp3_din, width: 63
  wire :stickcmp3_q, width: 63
  wire :stickcmp3_si, width: 63
  wire :mux_stickcmp_data_dout, width: 61
  wire :mux_stickcmp_data_in0, width: 61
  wire :mux_stickcmp_data_in1, width: 61
  wire :mux_stickcmp_data_in2, width: 61
  wire :mux_stickcmp_data_in3, width: 61
  wire :mux_stickcmp_data_sel0
  wire :mux_stickcmp_data_sel1
  wire :mux_stickcmp_data_sel2
  wire :mux_stickcmp_data_sel3
  wire :mux_stickcmp_rdata_dout, width: 64
  wire :mux_stickcmp_rdata_sel0
  wire :mux_stickcmp_rdata_sel1
  wire :mux_stickcmp_rdata_sel2
  wire :mux_stickcmp_rdata_sel3
  wire :clkbf_htcmp0_enb_l
  wire :clkbf_htcmp1_enb_l
  wire :clkbf_htcmp2_enb_l
  wire :clkbf_htcmp3_enb_l
  wire :htickcmp0_din, width: 63
  wire :htickcmp0_q, width: 63
  wire :htickcmp0_si, width: 63
  wire :htickcmp1_din, width: 63
  wire :htickcmp1_q, width: 63
  wire :htickcmp1_si, width: 63
  wire :htickcmp2_din, width: 63
  wire :htickcmp2_q, width: 63
  wire :htickcmp2_si, width: 63
  wire :htickcmp3_din, width: 63
  wire :htickcmp3_q, width: 63
  wire :htickcmp3_si, width: 63
  wire :mux_htickcmp_data_dout, width: 61
  wire :mux_htickcmp_data_in0, width: 61
  wire :mux_htickcmp_data_in1, width: 61
  wire :mux_htickcmp_data_in2, width: 61
  wire :mux_htickcmp_data_in3, width: 61
  wire :mux_htickcmp_data_sel0
  wire :mux_htickcmp_data_sel1
  wire :mux_htickcmp_data_sel2
  wire :mux_htickcmp_data_sel3
  wire :mux_htickcmp_rdata_dout, width: 63
  wire :mux_htickcmp_rdata_sel0
  wire :mux_htickcmp_rdata_sel1
  wire :mux_htickcmp_rdata_sel2
  wire :mux_htickcmp_rdata_sel3
  wire :clkbf_hintp0_enb_l
  wire :clkbf_hintp1_enb_l
  wire :clkbf_hintp2_enb_l
  wire :clkbf_hintp3_enb_l
  wire :mx_hintp_din_0_dout
  wire :mx_hintp_din_0_in0
  wire :mx_hintp_din_0_in1
  wire :mx_hintp_din_0_sel0
  wire :mx_hintp_din_0_sel1
  wire :dffr_hintp0_din
  wire :dffr_hintp0_q
  wire :dffr_hintp0_si
  wire :mx_hintp_din_1_dout
  wire :mx_hintp_din_1_in0
  wire :mx_hintp_din_1_in1
  wire :mx_hintp_din_1_sel0
  wire :mx_hintp_din_1_sel1
  wire :dffr_hintp1_din
  wire :dffr_hintp1_q
  wire :dffr_hintp1_si
  wire :mx_hintp_din_2_dout
  wire :mx_hintp_din_2_in0
  wire :mx_hintp_din_2_in1
  wire :mx_hintp_din_2_sel0
  wire :mx_hintp_din_2_sel1
  wire :dffr_hintp2_din
  wire :dffr_hintp2_q
  wire :dffr_hintp2_si
  wire :mx_hintp_din_3_dout
  wire :mx_hintp_din_3_in0
  wire :mx_hintp_din_3_in1
  wire :mx_hintp_din_3_sel0
  wire :mx_hintp_din_3_sel1
  wire :dffr_hintp3_din
  wire :dffr_hintp3_q
  wire :dffr_hintp3_si
  wire :dff_dnrtry_pstate_m_din, width: 6
  wire :dff_dnrtry_pstate_m_q, width: 6
  wire :dff_dnrtry_pstate_m_si, width: 6
  wire :dff_pstate_g_q, width: 6
  wire :dff_pstate_g_si, width: 6
  wire :dff_pstate_w2_q, width: 6
  wire :dff_pstate_w2_si, width: 6
  wire :dff_tsa_dnrtry_hpstate_m_din, width: 4
  wire :dff_tsa_dnrtry_hpstate_m_q, width: 4
  wire :dff_tsa_dnrtry_hpstate_m_si, width: 4
  wire :dff_tsa_dnrtry_hpstate_g_q, width: 4
  wire :dff_tsa_dnrtry_hpstate_g_si, width: 4
  wire :dff_tsa_dnrtry_hpstate_w2_q, width: 4
  wire :dff_tsa_dnrtry_hpstate_w2_si, width: 4
  wire :dff_dnrtry_global_m_din, width: 2
  wire :dff_dnrtry_global_m_q, width: 2
  wire :dff_dnrtry_global_m_si, width: 2
  wire :dff_global_g_q, width: 2
  wire :dff_global_g_si, width: 2
  wire :clkbf_pc0_enb_l
  wire :clkbf_pc1_enb_l
  wire :clkbf_pc2_enb_l
  wire :clkbf_pc3_enb_l
  wire :pc0_true_q, width: 49
  wire :pc0_true_si, width: 49
  wire :npc0_true_q, width: 49
  wire :npc0_true_si, width: 49
  wire :pc1_true_q, width: 49
  wire :pc1_true_si, width: 49
  wire :npc1_true_q, width: 49
  wire :npc1_true_si, width: 49
  wire :pc2_true_q, width: 49
  wire :pc2_true_si, width: 49
  wire :npc2_true_q, width: 49
  wire :npc2_true_si, width: 49
  wire :pc3_true_q, width: 49
  wire :pc3_true_si, width: 49
  wire :npc3_true_q, width: 49
  wire :npc3_true_si, width: 49
  wire :mux_pc_bit15_sel_in1
  wire :mux_pc_bit15_sel_sel0
  wire :nrmlpc_sel_w2_dout, width: 34
  wire :nrmlpc_sel_w2_in1, width: 34
  wire :nrmlpc_sel_w2_in2, width: 34
  wire :nrmlpc_sel_w2_sel0
  wire :nrmlpc_sel_w2_sel1
  wire :nrmlpc_sel_w2_sel2
  wire :trprsel_dout, width: 98
  wire :trprsel_in0, width: 98
  wire :trprsel_in1, width: 98
  wire :trprsel_in2, width: 98
  wire :trprsel_in3, width: 98
  wire :trprsel_sel0
  wire :trprsel_sel1
  wire :trprsel_sel2
  wire :trprsel_sel3
  wire :mx_sscan_test_data_dout, width: 51
  wire :mx_sscan_test_data_sel0
  wire :mx_sscan_test_data_sel1
  wire :mx_sscan_test_data_sel2
  wire :mx_sscan_test_data_sel3
  wire :clkbf_ps0_enb_l
  wire :clkbf_ps1_enb_l
  wire :clkbf_ps2_enb_l
  wire :clkbf_ps3_enb_l
  wire :clkbf_hps0_enb_l
  wire :clkbf_hps1_enb_l
  wire :clkbf_hps2_enb_l
  wire :clkbf_hps3_enb_l
  wire :mux_restore_pstate0_dout, width: 6
  wire :mux_restore_pstate0_sel0
  wire :dff_restore_pstate0_w3_din, width: 5
  wire :dff_restore_pstate0_w3_q, width: 5
  wire :dff_restore_pstate0_w3_si, width: 5
  wire :dffe_pstate0_priv_din
  wire :dffe_pstate0_priv_en
  wire :dffe_pstate0_priv_q
  wire :dffe_pstate0_priv_si
  wire :mx_hpstate_dnrtry_priv_w2_0_dout
  wire :mx_hpstate_dnrtry_priv_w2_0_in0
  wire :mx_hpstate_dnrtry_priv_w2_0_in1
  wire :mx_hpstate_dnrtry_priv_w2_0_sel0
  wire :mx_hpstate_dnrtry_priv_w2_0_sel1
  wire :mux_restore_hpstate0_dout, width: 5
  wire :mux_restore_hpstate0_sel0
  wire :dffr_true_hpst0_enb_ibe_din, width: 2
  wire :dffr_true_hpst0_enb_ibe_q, width: 2
  wire :dffr_true_hpst0_enb_ibe_si, width: 2
  wire :dff_true_hpstate0_din, width: 2
  wire :dff_true_hpstate0_q, width: 2
  wire :dff_true_hpstate0_si, width: 2
  wire :dffe_hpstate0_priv_din
  wire :dffe_hpstate0_priv_en
  wire :dffe_hpstate0_priv_q
  wire :dffe_hpstate0_priv_si
  wire :mux_restore_pstate1_dout, width: 6
  wire :mux_restore_pstate1_sel0
  wire :dff_restore_pstate1_w3_din, width: 5
  wire :dff_restore_pstate1_w3_q, width: 5
  wire :dff_restore_pstate1_w3_si, width: 5
  wire :dffe_pstate1_priv_din
  wire :dffe_pstate1_priv_en
  wire :dffe_pstate1_priv_q
  wire :dffe_pstate1_priv_si
  wire :mx_hpstate_dnrtry_priv_w2_1_dout
  wire :mx_hpstate_dnrtry_priv_w2_1_in0
  wire :mx_hpstate_dnrtry_priv_w2_1_in1
  wire :mx_hpstate_dnrtry_priv_w2_1_sel0
  wire :mx_hpstate_dnrtry_priv_w2_1_sel1
  wire :mux_restore_hpstate1_dout, width: 5
  wire :mux_restore_hpstate1_sel0
  wire :dffr_true_hpst1_enb_ibe_din, width: 2
  wire :dffr_true_hpst1_enb_ibe_q, width: 2
  wire :dffr_true_hpst1_enb_ibe_si, width: 2
  wire :dff_true_hpstate1_din, width: 2
  wire :dff_true_hpstate1_q, width: 2
  wire :dff_true_hpstate1_si, width: 2
  wire :dffe_hpstate1_priv_din
  wire :dffe_hpstate1_priv_en
  wire :dffe_hpstate1_priv_q
  wire :dffe_hpstate1_priv_si
  wire :mux_restore_pstate2_dout, width: 6
  wire :mux_restore_pstate2_sel0
  wire :dff_restore_pstate2_w3_din, width: 5
  wire :dff_restore_pstate2_w3_q, width: 5
  wire :dff_restore_pstate2_w3_si, width: 5
  wire :dffe_pstate2_priv_din
  wire :dffe_pstate2_priv_en
  wire :dffe_pstate2_priv_q
  wire :dffe_pstate2_priv_si
  wire :mx_hpstate_dnrtry_priv_w2_2_dout
  wire :mx_hpstate_dnrtry_priv_w2_2_in0
  wire :mx_hpstate_dnrtry_priv_w2_2_in1
  wire :mx_hpstate_dnrtry_priv_w2_2_sel0
  wire :mx_hpstate_dnrtry_priv_w2_2_sel1
  wire :mux_restore_hpstate2_dout, width: 5
  wire :mux_restore_hpstate2_sel0
  wire :dffr_true_hpst2_enb_ibe_din, width: 2
  wire :dffr_true_hpst2_enb_ibe_q, width: 2
  wire :dffr_true_hpst2_enb_ibe_si, width: 2
  wire :dff_true_hpstate2_din, width: 2
  wire :dff_true_hpstate2_q, width: 2
  wire :dff_true_hpstate2_si, width: 2
  wire :dffe_hpstate2_priv_din
  wire :dffe_hpstate2_priv_en
  wire :dffe_hpstate2_priv_q
  wire :dffe_hpstate2_priv_si
  wire :mux_restore_pstate3_dout, width: 6
  wire :mux_restore_pstate3_sel0
  wire :dff_restore_pstate3_w3_din, width: 5
  wire :dff_restore_pstate3_w3_q, width: 5
  wire :dff_restore_pstate3_w3_si, width: 5
  wire :dffe_pstate3_priv_din
  wire :dffe_pstate3_priv_en
  wire :dffe_pstate3_priv_q
  wire :dffe_pstate3_priv_si
  wire :mx_hpstate_dnrtry_priv_w2_3_dout
  wire :mx_hpstate_dnrtry_priv_w2_3_in0
  wire :mx_hpstate_dnrtry_priv_w2_3_in1
  wire :mx_hpstate_dnrtry_priv_w2_3_sel0
  wire :mx_hpstate_dnrtry_priv_w2_3_sel1
  wire :mux_restore_hpstate3_dout, width: 5
  wire :mux_restore_hpstate3_sel0
  wire :dffr_true_hpst3_enb_ibe_din, width: 2
  wire :dffr_true_hpst3_enb_ibe_q, width: 2
  wire :dffr_true_hpst3_enb_ibe_si, width: 2
  wire :dff_true_hpstate3_din, width: 2
  wire :dff_true_hpstate3_q, width: 2
  wire :dff_true_hpstate3_si, width: 2
  wire :dffe_hpstate3_priv_din
  wire :dffe_hpstate3_priv_en
  wire :dffe_hpstate3_priv_q
  wire :dffe_hpstate3_priv_si
  wire :pstate_mx_sel_dout, width: 12
  wire :pstate_mx_sel_sel0
  wire :pstate_mx_sel_sel1
  wire :pstate_mx_sel_sel2
  wire :pstate_mx_sel_sel3
  wire :hpstate_mx_sel_dout, width: 5
  wire :hpstate_mx_sel_sel0
  wire :hpstate_mx_sel_sel1
  wire :hpstate_mx_sel_sel2
  wire :hpstate_mx_sel_sel3
  wire :mux_global_rdata_dout, width: 2
  wire :mux_global_rdata_sel0
  wire :mux_global_rdata_sel1
  wire :mux_global_rdata_sel2
  wire :mux_global_rdata_sel3
  wire :mux_hintp_rdata_in0
  wire :mux_hintp_rdata_in1
  wire :mux_hintp_rdata_in2
  wire :mux_hintp_rdata_in3
  wire :mux_hintp_rdata_sel0
  wire :mux_hintp_rdata_sel1
  wire :mux_hintp_rdata_sel2
  wire :mux_hintp_rdata_sel3
  wire :rdpr_mx1_dout, width: 64
  wire :rdpr_mx1_in0, width: 64
  wire :rdpr_mx1_in3, width: 64
  wire :rdpr_mx1_sel1
  wire :rdpr_mx1_sel2
  wire :rdpr_mx1_sel3
  wire :rdpr_mx2_dout, width: 4
  wire :rdpr_mx2_in0, width: 4
  wire :rdpr_mx2_in1, width: 4
  wire :rdpr_mx2_in2, width: 4
  wire :rdpr_mx2_sel1
  wire :rdpr_mx2_sel2
  wire :rdpr_mx2_sel3
  wire :rdpr_mx3_dout, width: 17
  wire :rdpr_mx3_in1, width: 17
  wire :rdpr_mx3_in2, width: 17
  wire :rdpr_mx3_sel1
  wire :rdpr_mx3_sel2
  wire :rdpr_mx4_dout, width: 48
  wire :rdpr_mx4_in0, width: 48
  wire :rdpr_mx4_in1, width: 48
  wire :rdpr_mx4_sel1
  wire :rdpr_mx4_sel2
  wire :rdpr_mx5_dout, width: 64
  wire :rdpr_mx5_in0, width: 64
  wire :rdpr_mx5_in1, width: 64
  wire :rdpr_mx5_sel1
  wire :rdpr_mx5_sel2
  wire :rdpr_mx5_sel3
  wire :rdpr_mx6_dout, width: 17
  wire :rdpr_mx6_in0, width: 17
  wire :rdpr_mx6_in1, width: 17
  wire :rdpr_mx6_in2, width: 17
  wire :rdpr_mx6_sel1
  wire :rdpr_mx6_sel2
  wire :rdpr_mx6_sel3
  wire :rdpr_mx7_dout, width: 64
  wire :rdpr_mx7_in0, width: 64
  wire :rdpr_mx7_in2, width: 64
  wire :rdpr_mx7_in3, width: 64
  wire :rdpr_mx7_sel0
  wire :rdpr_mx7_sel1
  wire :rdpr_mx7_sel2
  wire :rdpr_mx7_sel3
  wire :dff_tlu_exu_rsr_data_m_q, width: 64
  wire :dff_tlu_exu_rsr_data_m_si, width: 64
  wire :trap0_tsa_wdata_135_132, width: 4
  wire :trap1_tsa_wdata_135_132, width: 4
  wire :trap2_tsa_wdata_135_132, width: 4
  wire :trap3_tsa_wdata_135_132, width: 4
  wire :wrpr_tsa_wdata_8_0, width: 9
  wire :wrpr_tsa_wdata_84_38, width: 47
  wire :wrpr_tsa_wdata_131_85, width: 47
  wire :sftin_din_mxsel_0_0
  wire :sftin_din_mxsel_1_1
  wire :sftin_din_mxsel_2_2
  wire :sftin_din_mxsel_3_3
  wire :sftint_b15_din_0_0
  wire :sftint_b15_din_1_1
  wire :sftint_b15_din_2_2
  wire :sftint_b15_din_3_3
  wire :sftint_b15_en_0_0
  wire :sftint_b15_en_1_1
  wire :sftint_b15_en_2_2
  wire :sftint_b15_en_3_3
  wire :sftint_b0_din_0_0
  wire :sftint_b0_din_1_1
  wire :sftint_b0_din_2_2
  wire :sftint_b0_din_3_3
  wire :sftint_b0_en_0_0
  wire :sftint_b0_en_1_1
  wire :sftint_b0_en_2_2
  wire :sftint_b0_en_3_3
  wire :sftint_b16_din_0_0
  wire :sftint_b16_din_1_1
  wire :sftint_b16_din_2_2
  wire :sftint_b16_din_3_3
  wire :sftint_b16_en_0_0
  wire :sftint_b16_en_1_1
  wire :sftint_b16_en_2_2
  wire :sftint_b16_en_3_3
  wire :sftint_lvl14_0_0
  wire :sftint_lvl14_1_1
  wire :sftint_lvl14_2_2
  wire :sftint_lvl14_3_3
  wire :tickcmp_intdis_din_0_0
  wire :tickcmp_intdis_din_1_1
  wire :tickcmp_intdis_din_2_2
  wire :tickcmp_intdis_din_3_3
  wire :tickcmp_intdis_en_0_0
  wire :tickcmp_intdis_en_1_1
  wire :tickcmp_intdis_en_2_2
  wire :tickcmp_intdis_en_3_3
  wire :tickcmp_int_0_0
  wire :tickcmp_int_1_1
  wire :tickcmp_int_2_2
  wire :tickcmp_int_3_3
  wire :stickcmp_intdis_din_0_0
  wire :stickcmp_intdis_din_1_1
  wire :stickcmp_intdis_din_2_2
  wire :stickcmp_intdis_din_3_3
  wire :stickcmp_intdis_en_0_0
  wire :stickcmp_intdis_en_1_1
  wire :stickcmp_intdis_en_2_2
  wire :stickcmp_intdis_en_3_3
  wire :stickcmp_int_0_0
  wire :stickcmp_int_1_1
  wire :stickcmp_int_2_2
  wire :stickcmp_int_3_3
  wire :tlu_hintp_en_l_g_0_0
  wire :tlu_hintp_en_l_g_1_1
  wire :tlu_hintp_en_l_g_2_2
  wire :tlu_hintp_en_l_g_3_3
  wire :tlu_set_hintp_g_0_0
  wire :tlu_set_hintp_g_1_1
  wire :tlu_set_hintp_g_2_2
  wire :tlu_set_hintp_g_3_3
  wire :pstate_priv_thrd_set_0_0
  wire :pstate_priv_thrd_set_1_1
  wire :pstate_priv_thrd_set_2_2
  wire :pstate_priv_thrd_set_3_3
  wire :pstate_priv_update_w2_0_0
  wire :pstate_priv_update_w2_1_1
  wire :pstate_priv_update_w2_2_2
  wire :pstate_priv_update_w2_3_3
  wire :hpstate_priv_update_w2_0_0
  wire :hpstate_priv_update_w2_1_1
  wire :hpstate_priv_update_w2_2_2
  wire :hpstate_priv_update_w2_3_3
  wire :hpstate_enb_set_0_0
  wire :hpstate_enb_set_1_1
  wire :hpstate_enb_set_2_2
  wire :hpstate_enb_set_3_3
  wire :hpstate_ibe_set_0_0
  wire :hpstate_ibe_set_1_1
  wire :hpstate_ibe_set_2_2
  wire :hpstate_ibe_set_3_3
  wire :hpstate_tlz_set_0_0
  wire :hpstate_tlz_set_1_1
  wire :hpstate_tlz_set_2_2
  wire :hpstate_tlz_set_3_3
  wire :tlu_select_tle_0_0
  wire :tlu_select_tle_1_1
  wire :tlu_select_tle_2_2
  wire :tlu_select_tle_3_3
  wire :tlu_select_cle_0_0
  wire :tlu_select_cle_1_1
  wire :tlu_select_cle_2_2
  wire :tlu_select_cle_3_3
  wire :tlu_ifu_pstate_pef_0_0
  wire :tlu_ifu_pstate_pef_1_1
  wire :tlu_ifu_pstate_pef_2_2
  wire :tlu_ifu_pstate_pef_3_3
  wire :tlu_lsu_pstate_cle_0_0
  wire :tlu_lsu_pstate_cle_1_1
  wire :tlu_lsu_pstate_cle_2_2
  wire :tlu_lsu_pstate_cle_3_3
  wire :tlu_lsu_pstate_priv_0_0
  wire :tlu_lsu_pstate_priv_1_1
  wire :tlu_lsu_pstate_priv_2_2
  wire :tlu_lsu_pstate_priv_3_3
  wire :tlu_int_pstate_ie_0_0
  wire :tlu_int_pstate_ie_1_1
  wire :tlu_int_pstate_ie_2_2
  wire :tlu_int_pstate_ie_3_3
  wire :local_pstate_ie_0_0
  wire :local_pstate_ie_1_1
  wire :local_pstate_ie_2_2
  wire :local_pstate_ie_3_3
  wire :tlu_pstate_tle_0_0
  wire :tlu_pstate_tle_1_1
  wire :tlu_pstate_tle_2_2
  wire :tlu_pstate_tle_3_3
  wire :local_pstate_priv_0_0
  wire :local_pstate_priv_1_1
  wire :local_pstate_priv_2_2
  wire :local_pstate_priv_3_3
  wire :tlu_pstate_am_0_0
  wire :tlu_pstate_am_1_1
  wire :tlu_pstate_am_2_2
  wire :tlu_pstate_am_3_3
  wire :tlu_int_redmode_0_0
  wire :tlu_int_redmode_1_1
  wire :tlu_int_redmode_2_2
  wire :tlu_int_redmode_3_3
  wire :tlu_lsu_redmode_0_0
  wire :tlu_lsu_redmode_1_1
  wire :tlu_lsu_redmode_2_2
  wire :tlu_lsu_redmode_3_3
  wire :tlu_hpstate_priv_0_0
  wire :tlu_hpstate_priv_1_1
  wire :tlu_hpstate_priv_2_2
  wire :tlu_hpstate_priv_3_3
  wire :local_hpstate_priv_0_0
  wire :local_hpstate_priv_1_1
  wire :local_hpstate_priv_2_2
  wire :local_hpstate_priv_3_3
  wire :tcl_hpstate_priv_0_0
  wire :tcl_hpstate_priv_1_1
  wire :tcl_hpstate_priv_2_2
  wire :tcl_hpstate_priv_3_3
  wire :tlu_hpstate_enb_0_0
  wire :tlu_hpstate_enb_1_1
  wire :tlu_hpstate_enb_2_2
  wire :tlu_hpstate_enb_3_3
  wire :local_hpstate_enb_0_0
  wire :local_hpstate_enb_1_1
  wire :local_hpstate_enb_2_2
  wire :local_hpstate_enb_3_3
  wire :tcl_hpstate_enb_0_0
  wire :tcl_hpstate_enb_1_1
  wire :tcl_hpstate_enb_2_2
  wire :tcl_hpstate_enb_3_3
  wire :tlu_hpstate_tlz_0_0
  wire :tlu_hpstate_tlz_1_1
  wire :tlu_hpstate_tlz_2_2
  wire :tlu_hpstate_tlz_3_3
  wire :tlu_hpstate_ibe_0_0
  wire :tlu_hpstate_ibe_1_1
  wire :tlu_hpstate_ibe_2_2
  wire :tlu_hpstate_ibe_3_3
  wire :hpstate_rdata_0_0
  wire :hpstate_rdata_2_2
  wire :hpstate_rdata_5_5
  wire :hpstate_rdata_10_10
  wire :hpstate_rdata_11_11
  wire :htstate_rdata_0_0
  wire :htstate_rdata_2_2
  wire :htstate_rdata_5_5
  wire :htstate_rdata_10_10
  wire :tstate_rdata_2_0, width: 3
  wire :tstate_rdata_12_9, width: 4
  wire :tstate_rdata_15_13, width: 3
  wire :tstate_rdata_17_16, width: 2
  wire :tstate_rdata_31_24, width: 8
  wire :tstate_rdata_39_32, width: 8
  wire :tstate_rdata_41_40, width: 2
  wire :restore_pstate0_w3_0_0
  wire :restore_pstate0_w3_5_2, width: 4
  wire :true_hpstate0_0_0
  wire :true_hpstate0_2_2
  wire :restore_pstate1_w3_0_0
  wire :restore_pstate1_w3_5_2, width: 4
  wire :true_hpstate1_0_0
  wire :true_hpstate1_2_2
  wire :restore_pstate2_w3_0_0
  wire :restore_pstate2_w3_5_2, width: 4
  wire :true_hpstate2_0_0
  wire :true_hpstate2_2_2
  wire :restore_pstate3_w3_0_0
  wire :restore_pstate3_w3_5_2, width: 4
  wire :true_hpstate3_0_0
  wire :true_hpstate3_2_2

  instance :dff_tlu_cwp0, DffS67, SIZE: 3
  port :exu_tlu_cwp0 => [:dff_tlu_cwp0, :din]
  port :clk => [:dff_tlu_cwp0, :clk]
  port [:dff_tlu_cwp0, :q] => :dff_tlu_cwp0_q
  port :se => [:dff_tlu_cwp0, :se]
  port :dff_tlu_cwp0_si => [:dff_tlu_cwp0, :si]

  instance :dff_tlu_cwp1, DffS67, SIZE: 3
  port :exu_tlu_cwp1 => [:dff_tlu_cwp1, :din]
  port :clk => [:dff_tlu_cwp1, :clk]
  port [:dff_tlu_cwp1, :q] => :dff_tlu_cwp1_q
  port :se => [:dff_tlu_cwp1, :se]
  port :dff_tlu_cwp1_si => [:dff_tlu_cwp1, :si]

  instance :dff_tlu_cwp2, DffS67, SIZE: 3
  port :exu_tlu_cwp2 => [:dff_tlu_cwp2, :din]
  port :clk => [:dff_tlu_cwp2, :clk]
  port [:dff_tlu_cwp2, :q] => :dff_tlu_cwp2_q
  port :se => [:dff_tlu_cwp2, :se]
  port :dff_tlu_cwp2_si => [:dff_tlu_cwp2, :si]

  instance :dff_tlu_cwp3, DffS67, SIZE: 3
  port :exu_tlu_cwp3 => [:dff_tlu_cwp3, :din]
  port :clk => [:dff_tlu_cwp3, :clk]
  port [:dff_tlu_cwp3, :q] => :dff_tlu_cwp3_q
  port :se => [:dff_tlu_cwp3, :se]
  port :dff_tlu_cwp3_si => [:dff_tlu_cwp3, :si]

  instance :dffe_trap_cwp0, DffeS114, SIZE: 3
  port :tlu_cwp0 => [:dffe_trap_cwp0, :din]
  port :dffe_trap_cwp0_en => [:dffe_trap_cwp0, :en]
  port :clk => [:dffe_trap_cwp0, :clk]
  port [:dffe_trap_cwp0, :q] => :dffe_trap_cwp0_q
  port :se => [:dffe_trap_cwp0, :se]
  port :dffe_trap_cwp0_si => [:dffe_trap_cwp0, :si]

  instance :dffe_trap_cwp1, DffeS114, SIZE: 3
  port :tlu_cwp1 => [:dffe_trap_cwp1, :din]
  port :dffe_trap_cwp1_en => [:dffe_trap_cwp1, :en]
  port :clk => [:dffe_trap_cwp1, :clk]
  port [:dffe_trap_cwp1, :q] => :dffe_trap_cwp1_q
  port :se => [:dffe_trap_cwp1, :se]
  port :dffe_trap_cwp1_si => [:dffe_trap_cwp1, :si]

  instance :dffe_trap_cwp2, DffeS114, SIZE: 3
  port :tlu_cwp2 => [:dffe_trap_cwp2, :din]
  port :dffe_trap_cwp2_en => [:dffe_trap_cwp2, :en]
  port :clk => [:dffe_trap_cwp2, :clk]
  port [:dffe_trap_cwp2, :q] => :dffe_trap_cwp2_q
  port :se => [:dffe_trap_cwp2, :se]
  port :dffe_trap_cwp2_si => [:dffe_trap_cwp2, :si]

  instance :dffe_trap_cwp3, DffeS114, SIZE: 3
  port :tlu_cwp3 => [:dffe_trap_cwp3, :din]
  port :dffe_trap_cwp3_en => [:dffe_trap_cwp3, :en]
  port :clk => [:dffe_trap_cwp3, :clk]
  port [:dffe_trap_cwp3, :q] => :dffe_trap_cwp3_q
  port :se => [:dffe_trap_cwp3, :se]
  port :dffe_trap_cwp3_si => [:dffe_trap_cwp3, :si]

  instance :dff_imm_asi_e, DffS99, SIZE: 8
  port :ifu_lsu_imm_asi_d => [:dff_imm_asi_e, :din]
  port :clk => [:dff_imm_asi_e, :clk]
  port [:dff_imm_asi_e, :q] => :dff_imm_asi_e_q
  port :se => [:dff_imm_asi_e, :se]
  port :dff_imm_asi_e_si => [:dff_imm_asi_e, :si]

  instance :dffr_imm_asi_vld_e, DffrS246, SIZE: 1
  port :ifu_lsu_imm_asi_vld_d => [:dffr_imm_asi_vld_e, :din]
  port :clk => [:dffr_imm_asi_vld_e, :clk]
  port :local_rst => [:dffr_imm_asi_vld_e, :rst]
  port [:dffr_imm_asi_vld_e, :q] => :imm_asi_vld_e
  port :se => [:dffr_imm_asi_vld_e, :se]
  port :dffr_imm_asi_vld_e_si => [:dffr_imm_asi_vld_e, :si]

  instance :mx_tlu_asi_state_e, Mux4ds139, SIZE: 8
  port [:mx_tlu_asi_state_e, :dout] => :mx_tlu_asi_state_e_dout
  port :lsu_asi_reg0 => [:mx_tlu_asi_state_e, :in0]
  port :lsu_asi_reg1 => [:mx_tlu_asi_state_e, :in1]
  port :lsu_asi_reg2 => [:mx_tlu_asi_state_e, :in2]
  port :lsu_asi_reg3 => [:mx_tlu_asi_state_e, :in3]
  port :mx_tlu_asi_state_e_sel0 => [:mx_tlu_asi_state_e, :sel0]
  port :mx_tlu_asi_state_e_sel1 => [:mx_tlu_asi_state_e, :sel1]
  port :mx_tlu_asi_state_e_sel2 => [:mx_tlu_asi_state_e, :sel2]
  port :mx_tlu_asi_state_e_sel3 => [:mx_tlu_asi_state_e, :sel3]

  instance :mx_asi_state_final_e, Mux2ds121, SIZE: 8
  port [:mx_asi_state_final_e, :dout] => :mx_asi_state_final_e_dout
  port :imm_asi_e => [:mx_asi_state_final_e, :in0]
  port :asi_state_reg_e => [:mx_asi_state_final_e, :in1]
  port :imm_asi_vld_e => [:mx_asi_state_final_e, :sel0]
  port :mx_asi_state_final_e_sel1 => [:mx_asi_state_final_e, :sel1]

  instance :tsawdsel, Mux4ds354, SIZE: 136
  port [:tsawdsel, :dout] => :tsawdsel_dout
  port :trap0_tsa_wdata => [:tsawdsel, :in0]
  port :trap1_tsa_wdata => [:tsawdsel, :in1]
  port :trap2_tsa_wdata => [:tsawdsel, :in2]
  port :trap3_tsa_wdata => [:tsawdsel, :in3]
  port :tsawdsel_sel0 => [:tsawdsel, :sel0]
  port :tsawdsel_sel1 => [:tsawdsel, :sel1]
  port :tsawdsel_sel2 => [:tsawdsel, :sel2]
  port :tsawdsel_sel3 => [:tsawdsel, :sel3]

  instance :dff_wsr_data_w2, DffS144, SIZE: 48
  port :dff_wsr_data_w2_din => [:dff_wsr_data_w2, :din]
  port :clk => [:dff_wsr_data_w2, :clk]
  port [:dff_wsr_data_w2, :q] => :dff_wsr_data_w2_q
  port :se => [:dff_wsr_data_w2, :se]
  port :dff_wsr_data_w2_si => [:dff_wsr_data_w2, :si]

  instance :tsawdata_sel, Mux2ds355, SIZE: 136
  port [:tsawdata_sel, :dout] => :tsawdata_sel_dout
  port :trap_tsa_wdata => [:tsawdata_sel, :in0]
  port :wrpr_tsa_wdata => [:tsawdata_sel, :in1]
  port :tsawdata_sel_sel0 => [:tsawdata_sel, :sel0]
  port :tlu_wr_tsa_inst_w2 => [:tsawdata_sel, :sel1]

  instance :mx_sftint, Mux4ds356, SIZE: 17
  port [:mx_sftint, :dout] => :mx_sftint_dout
  port :sftint0 => [:mx_sftint, :in0]
  port :sftint1 => [:mx_sftint, :in1]
  port :sftint2 => [:mx_sftint, :in2]
  port :sftint3 => [:mx_sftint, :in3]
  port :mx_sftint_sel0 => [:mx_sftint, :sel0]
  port :mx_sftint_sel1 => [:mx_sftint, :sel1]
  port :mx_sftint_sel2 => [:mx_sftint, :sel2]
  port :mx_sftint_sel3 => [:mx_sftint, :sel3]

  instance :mx_sftint_din, Mux4ds356, SIZE: 17
  port [:mx_sftint_din, :dout] => :mx_sftint_din_dout
  port :sftint_set_din => [:mx_sftint_din, :in0]
  port :sftint_clr_din => [:mx_sftint_din, :in1]
  port :sftint_wr_din => [:mx_sftint_din, :in2]
  port :sftint => [:mx_sftint_din, :in3]
  port :mx_sftint_din_sel0 => [:mx_sftint_din, :sel0]
  port :mx_sftint_din_sel1 => [:mx_sftint_din, :sel1]
  port :mx_sftint_din_sel2 => [:mx_sftint_din, :sel2]
  port :mx_sftint_din_sel3 => [:mx_sftint_din, :sel3]

  instance :clkbf_st0, ClkenBuf
  port [:clkbf_st0, :clk] => :sftint0_clk
  port :clk => [:clkbf_st0, :rclk]
  port :clkbf_st0_enb_l => [:clkbf_st0, :enb_l]
  port :se_l => [:clkbf_st0, :tmb_l]

  instance :clkbf_st1, ClkenBuf
  port [:clkbf_st1, :clk] => :sftint1_clk
  port :clk => [:clkbf_st1, :rclk]
  port :clkbf_st1_enb_l => [:clkbf_st1, :enb_l]
  port :se_l => [:clkbf_st1, :tmb_l]

  instance :clkbf_st2, ClkenBuf
  port [:clkbf_st2, :clk] => :sftint2_clk
  port :clk => [:clkbf_st2, :rclk]
  port :clkbf_st2_enb_l => [:clkbf_st2, :enb_l]
  port :se_l => [:clkbf_st2, :tmb_l]

  instance :clkbf_st3, ClkenBuf
  port [:clkbf_st3, :clk] => :sftint3_clk
  port :clk => [:clkbf_st3, :rclk]
  port :clkbf_st3_enb_l => [:clkbf_st3, :enb_l]
  port :se_l => [:clkbf_st3, :tmb_l]

  instance :dffr_sftint0, DffrS357, SIZE: 14
  port :dffr_sftint0_din => [:dffr_sftint0, :din]
  port :sftint0_clk => [:dffr_sftint0, :clk]
  port :local_rst => [:dffr_sftint0, :rst]
  port [:dffr_sftint0, :q] => :dffr_sftint0_q
  port :se => [:dffr_sftint0, :se]
  port :dffr_sftint0_si => [:dffr_sftint0, :si]

  instance :dffre_sftint0_b0, DffreS107, SIZE: 1
  port :dffre_sftint0_b0_din => [:dffre_sftint0_b0, :din]
  port :local_rst => [:dffre_sftint0_b0, :rst]
  port :dffre_sftint0_b0_en => [:dffre_sftint0_b0, :en]
  port :clk => [:dffre_sftint0_b0, :clk]
  port [:dffre_sftint0_b0, :q] => :dffre_sftint0_b0_q
  port :se => [:dffre_sftint0_b0, :se]
  port :dffre_sftint0_b0_si => [:dffre_sftint0_b0, :si]

  instance :dffre_sftint0_b15, DffreS107, SIZE: 1
  port :dffre_sftint0_b15_din => [:dffre_sftint0_b15, :din]
  port :local_rst => [:dffre_sftint0_b15, :rst]
  port :dffre_sftint0_b15_en => [:dffre_sftint0_b15, :en]
  port :clk => [:dffre_sftint0_b15, :clk]
  port [:dffre_sftint0_b15, :q] => :dffre_sftint0_b15_q
  port :se => [:dffre_sftint0_b15, :se]
  port :dffre_sftint0_b15_si => [:dffre_sftint0_b15, :si]

  instance :dffre_sftint0_b16, DffreS107, SIZE: 1
  port :dffre_sftint0_b16_din => [:dffre_sftint0_b16, :din]
  port :local_rst => [:dffre_sftint0_b16, :rst]
  port :dffre_sftint0_b16_en => [:dffre_sftint0_b16, :en]
  port :clk => [:dffre_sftint0_b16, :clk]
  port [:dffre_sftint0_b16, :q] => :dffre_sftint0_b16_q
  port :se => [:dffre_sftint0_b16, :se]
  port :dffre_sftint0_b16_si => [:dffre_sftint0_b16, :si]

  instance :sftint1ff, DffrS357, SIZE: 14
  port :sftint1ff_din => [:sftint1ff, :din]
  port :sftint1_clk => [:sftint1ff, :clk]
  port :local_rst => [:sftint1ff, :rst]
  port [:sftint1ff, :q] => :sftint1ff_q
  port :se => [:sftint1ff, :se]
  port :sftint1ff_si => [:sftint1ff, :si]

  instance :dffre_sftint1_b0, DffreS107, SIZE: 1
  port :dffre_sftint1_b0_din => [:dffre_sftint1_b0, :din]
  port :local_rst => [:dffre_sftint1_b0, :rst]
  port :dffre_sftint1_b0_en => [:dffre_sftint1_b0, :en]
  port :clk => [:dffre_sftint1_b0, :clk]
  port [:dffre_sftint1_b0, :q] => :dffre_sftint1_b0_q
  port :se => [:dffre_sftint1_b0, :se]
  port :dffre_sftint1_b0_si => [:dffre_sftint1_b0, :si]

  instance :dffre_sftint1_b15, DffreS107, SIZE: 1
  port :dffre_sftint1_b15_din => [:dffre_sftint1_b15, :din]
  port :local_rst => [:dffre_sftint1_b15, :rst]
  port :dffre_sftint1_b15_en => [:dffre_sftint1_b15, :en]
  port :clk => [:dffre_sftint1_b15, :clk]
  port [:dffre_sftint1_b15, :q] => :dffre_sftint1_b15_q
  port :se => [:dffre_sftint1_b15, :se]
  port :dffre_sftint1_b15_si => [:dffre_sftint1_b15, :si]

  instance :dffre_sftint1_b16, DffreS107, SIZE: 1
  port :dffre_sftint1_b16_din => [:dffre_sftint1_b16, :din]
  port :local_rst => [:dffre_sftint1_b16, :rst]
  port :dffre_sftint1_b16_en => [:dffre_sftint1_b16, :en]
  port :clk => [:dffre_sftint1_b16, :clk]
  port [:dffre_sftint1_b16, :q] => :dffre_sftint1_b16_q
  port :se => [:dffre_sftint1_b16, :se]
  port :dffre_sftint1_b16_si => [:dffre_sftint1_b16, :si]

  instance :sftint2ff, DffrS357, SIZE: 14
  port :sftint2ff_din => [:sftint2ff, :din]
  port :sftint2_clk => [:sftint2ff, :clk]
  port :local_rst => [:sftint2ff, :rst]
  port [:sftint2ff, :q] => :sftint2ff_q
  port :se => [:sftint2ff, :se]
  port :sftint2ff_si => [:sftint2ff, :si]

  instance :dffre_sftint2_b0, DffreS107, SIZE: 1
  port :dffre_sftint2_b0_din => [:dffre_sftint2_b0, :din]
  port :local_rst => [:dffre_sftint2_b0, :rst]
  port :dffre_sftint2_b0_en => [:dffre_sftint2_b0, :en]
  port :clk => [:dffre_sftint2_b0, :clk]
  port [:dffre_sftint2_b0, :q] => :dffre_sftint2_b0_q
  port :se => [:dffre_sftint2_b0, :se]
  port :dffre_sftint2_b0_si => [:dffre_sftint2_b0, :si]

  instance :dffre_sftint2_b15, DffreS107, SIZE: 1
  port :dffre_sftint2_b15_din => [:dffre_sftint2_b15, :din]
  port :local_rst => [:dffre_sftint2_b15, :rst]
  port :dffre_sftint2_b15_en => [:dffre_sftint2_b15, :en]
  port :clk => [:dffre_sftint2_b15, :clk]
  port [:dffre_sftint2_b15, :q] => :dffre_sftint2_b15_q
  port :se => [:dffre_sftint2_b15, :se]
  port :dffre_sftint2_b15_si => [:dffre_sftint2_b15, :si]

  instance :dffre_sftint2_b16, DffreS107, SIZE: 1
  port :dffre_sftint2_b16_din => [:dffre_sftint2_b16, :din]
  port :local_rst => [:dffre_sftint2_b16, :rst]
  port :dffre_sftint2_b16_en => [:dffre_sftint2_b16, :en]
  port :clk => [:dffre_sftint2_b16, :clk]
  port [:dffre_sftint2_b16, :q] => :dffre_sftint2_b16_q
  port :se => [:dffre_sftint2_b16, :se]
  port :dffre_sftint2_b16_si => [:dffre_sftint2_b16, :si]

  instance :sftint3ff, DffrS357, SIZE: 14
  port :sftint3ff_din => [:sftint3ff, :din]
  port :sftint3_clk => [:sftint3ff, :clk]
  port :local_rst => [:sftint3ff, :rst]
  port [:sftint3ff, :q] => :sftint3ff_q
  port :se => [:sftint3ff, :se]
  port :sftint3ff_si => [:sftint3ff, :si]

  instance :dffre_sftint3_b0, DffreS107, SIZE: 1
  port :dffre_sftint3_b0_din => [:dffre_sftint3_b0, :din]
  port :local_rst => [:dffre_sftint3_b0, :rst]
  port :dffre_sftint3_b0_en => [:dffre_sftint3_b0, :en]
  port :clk => [:dffre_sftint3_b0, :clk]
  port [:dffre_sftint3_b0, :q] => :dffre_sftint3_b0_q
  port :se => [:dffre_sftint3_b0, :se]
  port :dffre_sftint3_b0_si => [:dffre_sftint3_b0, :si]

  instance :dffre_sftint3_b15, DffreS107, SIZE: 1
  port :dffre_sftint3_b15_din => [:dffre_sftint3_b15, :din]
  port :local_rst => [:dffre_sftint3_b15, :rst]
  port :dffre_sftint3_b15_en => [:dffre_sftint3_b15, :en]
  port :clk => [:dffre_sftint3_b15, :clk]
  port [:dffre_sftint3_b15, :q] => :dffre_sftint3_b15_q
  port :se => [:dffre_sftint3_b15, :se]
  port :dffre_sftint3_b15_si => [:dffre_sftint3_b15, :si]

  instance :dffre_sftint3_b16, DffreS107, SIZE: 1
  port :dffre_sftint3_b16_din => [:dffre_sftint3_b16, :din]
  port :local_rst => [:dffre_sftint3_b16, :rst]
  port :dffre_sftint3_b16_en => [:dffre_sftint3_b16, :en]
  port :clk => [:dffre_sftint3_b16, :clk]
  port [:dffre_sftint3_b16, :q] => :dffre_sftint3_b16_q
  port :se => [:dffre_sftint3_b16, :se]
  port :dffre_sftint3_b16_si => [:dffre_sftint3_b16, :si]

  instance :mx_sftint_penc_din, Mux4ds358, SIZE: 15
  port [:mx_sftint_penc_din, :dout] => :mx_sftint_penc_din_dout
  port :mx_sftint_penc_din_in0 => [:mx_sftint_penc_din, :in0]
  port :mx_sftint_penc_din_in1 => [:mx_sftint_penc_din, :in1]
  port :mx_sftint_penc_din_in2 => [:mx_sftint_penc_din, :in2]
  port :mx_sftint_penc_din_in3 => [:mx_sftint_penc_din, :in3]
  port :mx_sftint_penc_din_sel0 => [:mx_sftint_penc_din, :sel0]
  port :mx_sftint_penc_din_sel1 => [:mx_sftint_penc_din, :sel1]
  port :mx_sftint_penc_din_sel2 => [:mx_sftint_penc_din, :sel2]
  port :mx_sftint_penc_din_sel3 => [:mx_sftint_penc_din, :sel3]

  instance :prencoder16, TluPrencoder16
  port :sftint_penc_din => [:prencoder16, :din]
  port [:prencoder16, :dout] => :prencoder16_dout

  instance :sftint_mx_rsel, Mux4ds356, SIZE: 17
  port [:sftint_mx_rsel, :dout] => :sftint_mx_rsel_dout
  port :sftint0 => [:sftint_mx_rsel, :in0]
  port :sftint1 => [:sftint_mx_rsel, :in1]
  port :sftint2 => [:sftint_mx_rsel, :in2]
  port :sftint3 => [:sftint_mx_rsel, :in3]
  port :sftint_mx_rsel_sel0 => [:sftint_mx_rsel, :sel0]
  port :sftint_mx_rsel_sel1 => [:sftint_mx_rsel, :sel1]
  port :sftint_mx_rsel_sel2 => [:sftint_mx_rsel, :sel2]
  port :sftint_mx_rsel_sel3 => [:sftint_mx_rsel, :sel3]

  instance :clkbf_tba0, ClkenBuf
  port [:clkbf_tba0, :clk] => :tba0_clk
  port :clk => [:clkbf_tba0, :rclk]
  port :clkbf_tba0_enb_l => [:clkbf_tba0, :enb_l]
  port :se_l => [:clkbf_tba0, :tmb_l]

  instance :clkbf_tba1, ClkenBuf
  port [:clkbf_tba1, :clk] => :tba1_clk
  port :clk => [:clkbf_tba1, :rclk]
  port :clkbf_tba1_enb_l => [:clkbf_tba1, :enb_l]
  port :se_l => [:clkbf_tba1, :tmb_l]

  instance :clkbf_tba2, ClkenBuf
  port [:clkbf_tba2, :clk] => :tba2_clk
  port :clk => [:clkbf_tba2, :rclk]
  port :clkbf_tba2_enb_l => [:clkbf_tba2, :enb_l]
  port :se_l => [:clkbf_tba2, :tmb_l]

  instance :clkbf_tba3, ClkenBuf
  port [:clkbf_tba3, :clk] => :tba3_clk
  port :clk => [:clkbf_tba3, :rclk]
  port :clkbf_tba3_enb_l => [:clkbf_tba3, :enb_l]
  port :se_l => [:clkbf_tba3, :tmb_l]

  instance :tba0, DffS167, SIZE: 33
  port :tba0_din => [:tba0, :din]
  port :tba0_clk => [:tba0, :clk]
  port [:tba0, :q] => :tba0_q
  port :se => [:tba0, :se]
  port :tba0_si => [:tba0, :si]

  instance :tba1, DffS167, SIZE: 33
  port :tba1_din => [:tba1, :din]
  port :tba1_clk => [:tba1, :clk]
  port [:tba1, :q] => :tba1_q
  port :se => [:tba1, :se]
  port :tba1_si => [:tba1, :si]

  instance :tba2, DffS167, SIZE: 33
  port :tba2_din => [:tba2, :din]
  port :tba2_clk => [:tba2, :clk]
  port [:tba2, :q] => :tba2_q
  port :se => [:tba2, :se]
  port :tba2_si => [:tba2, :si]

  instance :tba3, DffS167, SIZE: 33
  port :tba3_din => [:tba3, :din]
  port :tba3_clk => [:tba3, :clk]
  port [:tba3, :q] => :tba3_q
  port :se => [:tba3, :se]
  port :tba3_si => [:tba3, :si]

  instance :mux_tba_data, Mux4ds359, SIZE: 33
  port [:mux_tba_data, :dout] => :mux_tba_data_dout
  port :true_tba0 => [:mux_tba_data, :in0]
  port :true_tba1 => [:mux_tba_data, :in1]
  port :true_tba2 => [:mux_tba_data, :in2]
  port :true_tba3 => [:mux_tba_data, :in3]
  port :mux_tba_data_sel0 => [:mux_tba_data, :sel0]
  port :mux_tba_data_sel1 => [:mux_tba_data, :sel1]
  port :mux_tba_data_sel2 => [:mux_tba_data, :sel2]
  port :mux_tba_data_sel3 => [:mux_tba_data, :sel3]

  instance :tba_mx_rsel, Mux4ds359, SIZE: 33
  port [:tba_mx_rsel, :dout] => :tba_mx_rsel_dout
  port :true_tba0 => [:tba_mx_rsel, :in0]
  port :true_tba1 => [:tba_mx_rsel, :in1]
  port :true_tba2 => [:tba_mx_rsel, :in2]
  port :true_tba3 => [:tba_mx_rsel, :in3]
  port :tba_mx_rsel_sel0 => [:tba_mx_rsel, :sel0]
  port :tba_mx_rsel_sel1 => [:tba_mx_rsel, :sel1]
  port :tba_mx_rsel_sel2 => [:tba_mx_rsel, :sel2]
  port :tba_mx_rsel_sel3 => [:tba_mx_rsel, :sel3]

  instance :clkbf_htba0, ClkenBuf
  port [:clkbf_htba0, :clk] => :htba0_clk
  port :clk => [:clkbf_htba0, :rclk]
  port :clkbf_htba0_enb_l => [:clkbf_htba0, :enb_l]
  port :se_l => [:clkbf_htba0, :tmb_l]

  instance :clkbf_htba1, ClkenBuf
  port [:clkbf_htba1, :clk] => :htba1_clk
  port :clk => [:clkbf_htba1, :rclk]
  port :clkbf_htba1_enb_l => [:clkbf_htba1, :enb_l]
  port :se_l => [:clkbf_htba1, :tmb_l]

  instance :clkbf_htba2, ClkenBuf
  port [:clkbf_htba2, :clk] => :htba2_clk
  port :clk => [:clkbf_htba2, :rclk]
  port :clkbf_htba2_enb_l => [:clkbf_htba2, :enb_l]
  port :se_l => [:clkbf_htba2, :tmb_l]

  instance :clkbf_htba3, ClkenBuf
  port [:clkbf_htba3, :clk] => :htba3_clk
  port :clk => [:clkbf_htba3, :rclk]
  port :clkbf_htba3_enb_l => [:clkbf_htba3, :enb_l]
  port :se_l => [:clkbf_htba3, :tmb_l]

  instance :dff_true_htba0, DffS4, SIZE: 34
  port :dff_true_htba0_din => [:dff_true_htba0, :din]
  port :htba0_clk => [:dff_true_htba0, :clk]
  port [:dff_true_htba0, :q] => :dff_true_htba0_q
  port :se => [:dff_true_htba0, :se]
  port :dff_true_htba0_si => [:dff_true_htba0, :si]

  instance :dff_true_htba1, DffS4, SIZE: 34
  port :dff_true_htba1_din => [:dff_true_htba1, :din]
  port :htba1_clk => [:dff_true_htba1, :clk]
  port [:dff_true_htba1, :q] => :dff_true_htba1_q
  port :se => [:dff_true_htba1, :se]
  port :dff_true_htba1_si => [:dff_true_htba1, :si]

  instance :dff_true_htba2, DffS4, SIZE: 34
  port :dff_true_htba2_din => [:dff_true_htba2, :din]
  port :htba2_clk => [:dff_true_htba2, :clk]
  port [:dff_true_htba2, :q] => :dff_true_htba2_q
  port :se => [:dff_true_htba2, :se]
  port :dff_true_htba2_si => [:dff_true_htba2, :si]

  instance :dff_true_htba3, DffS4, SIZE: 34
  port :dff_true_htba3_din => [:dff_true_htba3, :din]
  port :htba3_clk => [:dff_true_htba3, :clk]
  port [:dff_true_htba3, :q] => :dff_true_htba3_q
  port :se => [:dff_true_htba3, :se]
  port :dff_true_htba3_si => [:dff_true_htba3, :si]

  instance :mux_htba_rdata, Mux4ds360, SIZE: 34
  port [:mux_htba_rdata, :dout] => :mux_htba_rdata_dout
  port :true_htba0 => [:mux_htba_rdata, :in0]
  port :true_htba1 => [:mux_htba_rdata, :in1]
  port :true_htba2 => [:mux_htba_rdata, :in2]
  port :true_htba3 => [:mux_htba_rdata, :in3]
  port :mux_htba_rdata_sel0 => [:mux_htba_rdata, :sel0]
  port :mux_htba_rdata_sel1 => [:mux_htba_rdata, :sel1]
  port :mux_htba_rdata_sel2 => [:mux_htba_rdata, :sel2]
  port :mux_htba_rdata_sel3 => [:mux_htba_rdata, :sel3]

  instance :mux_htba_data, Mux4ds360, SIZE: 34
  port [:mux_htba_data, :dout] => :mux_htba_data_dout
  port :true_htba0 => [:mux_htba_data, :in0]
  port :true_htba1 => [:mux_htba_data, :in1]
  port :true_htba2 => [:mux_htba_data, :in2]
  port :true_htba3 => [:mux_htba_data, :in3]
  port :mux_htba_data_sel0 => [:mux_htba_data, :sel0]
  port :mux_htba_data_sel1 => [:mux_htba_data, :sel1]
  port :mux_htba_data_sel2 => [:mux_htba_data, :sel2]
  port :mux_htba_data_sel3 => [:mux_htba_data, :sel3]

  instance :tick_sel, Mux2ds361, SIZE: 61
  port [:tick_sel, :dout] => :tick_sel_dout
  port :tick_sel_in0 => [:tick_sel, :in0]
  port :tlu_tick_incr_dout => [:tick_sel, :in1]
  port :tick_sel_sel0 => [:tick_sel, :sel0]
  port :tlu_tick_en_l => [:tick_sel, :sel1]

  instance :tick0123, DffS362, SIZE: 61
  port :tick_din => [:tick0123, :din]
  port :clk => [:tick0123, :clk]
  port [:tick0123, :q] => :tick0123_q
  port :se => [:tick0123, :se]
  port :tick0123_si => [:tick0123, :si]

  instance :clkbf_tcmp0, ClkenBuf
  port [:clkbf_tcmp0, :clk] => :tcmp0_clk
  port :clk => [:clkbf_tcmp0, :rclk]
  port :clkbf_tcmp0_enb_l => [:clkbf_tcmp0, :enb_l]
  port :se_l => [:clkbf_tcmp0, :tmb_l]

  instance :clkbf_tcmp1, ClkenBuf
  port [:clkbf_tcmp1, :clk] => :tcmp1_clk
  port :clk => [:clkbf_tcmp1, :rclk]
  port :clkbf_tcmp1_enb_l => [:clkbf_tcmp1, :enb_l]
  port :se_l => [:clkbf_tcmp1, :tmb_l]

  instance :clkbf_tcmp2, ClkenBuf
  port [:clkbf_tcmp2, :clk] => :tcmp2_clk
  port :clk => [:clkbf_tcmp2, :rclk]
  port :clkbf_tcmp2_enb_l => [:clkbf_tcmp2, :enb_l]
  port :se_l => [:clkbf_tcmp2, :tmb_l]

  instance :clkbf_tcmp3, ClkenBuf
  port [:clkbf_tcmp3, :clk] => :tcmp3_clk
  port :clk => [:clkbf_tcmp3, :rclk]
  port :clkbf_tcmp3_enb_l => [:clkbf_tcmp3, :enb_l]
  port :se_l => [:clkbf_tcmp3, :tmb_l]

  instance :dffe_tickcmp_intdis0, DffeS113, SIZE: 1
  port :dffe_tickcmp_intdis0_din => [:dffe_tickcmp_intdis0, :din]
  port :dffe_tickcmp_intdis0_en => [:dffe_tickcmp_intdis0, :en]
  port :clk => [:dffe_tickcmp_intdis0, :clk]
  port [:dffe_tickcmp_intdis0, :q] => :dffe_tickcmp_intdis0_q
  port :se => [:dffe_tickcmp_intdis0, :se]
  port :dffe_tickcmp_intdis0_si => [:dffe_tickcmp_intdis0, :si]

  instance :tickcmp0, DffS363, SIZE: 63
  port :tickcmp0_din => [:tickcmp0, :din]
  port :tcmp0_clk => [:tickcmp0, :clk]
  port [:tickcmp0, :q] => :tickcmp0_q
  port :se => [:tickcmp0, :se]
  port :tickcmp0_si => [:tickcmp0, :si]

  instance :dffe_tickcmp_intdis1, DffeS113, SIZE: 1
  port :dffe_tickcmp_intdis1_din => [:dffe_tickcmp_intdis1, :din]
  port :dffe_tickcmp_intdis1_en => [:dffe_tickcmp_intdis1, :en]
  port :clk => [:dffe_tickcmp_intdis1, :clk]
  port [:dffe_tickcmp_intdis1, :q] => :dffe_tickcmp_intdis1_q
  port :se => [:dffe_tickcmp_intdis1, :se]
  port :dffe_tickcmp_intdis1_si => [:dffe_tickcmp_intdis1, :si]

  instance :tickcmp1, DffS363, SIZE: 63
  port :tickcmp1_din => [:tickcmp1, :din]
  port :tcmp1_clk => [:tickcmp1, :clk]
  port [:tickcmp1, :q] => :tickcmp1_q
  port :se => [:tickcmp1, :se]
  port :tickcmp1_si => [:tickcmp1, :si]

  instance :dffe_tickcmp_intdis2, DffeS113, SIZE: 1
  port :dffe_tickcmp_intdis2_din => [:dffe_tickcmp_intdis2, :din]
  port :dffe_tickcmp_intdis2_en => [:dffe_tickcmp_intdis2, :en]
  port :clk => [:dffe_tickcmp_intdis2, :clk]
  port [:dffe_tickcmp_intdis2, :q] => :dffe_tickcmp_intdis2_q
  port :se => [:dffe_tickcmp_intdis2, :se]
  port :dffe_tickcmp_intdis2_si => [:dffe_tickcmp_intdis2, :si]

  instance :tickcmp2, DffS363, SIZE: 63
  port :tickcmp2_din => [:tickcmp2, :din]
  port :tcmp2_clk => [:tickcmp2, :clk]
  port [:tickcmp2, :q] => :tickcmp2_q
  port :se => [:tickcmp2, :se]
  port :tickcmp2_si => [:tickcmp2, :si]

  instance :dffe_tickcmp_intdis3, DffeS113, SIZE: 1
  port :dffe_tickcmp_intdis3_din => [:dffe_tickcmp_intdis3, :din]
  port :dffe_tickcmp_intdis3_en => [:dffe_tickcmp_intdis3, :en]
  port :clk => [:dffe_tickcmp_intdis3, :clk]
  port [:dffe_tickcmp_intdis3, :q] => :dffe_tickcmp_intdis3_q
  port :se => [:dffe_tickcmp_intdis3, :se]
  port :dffe_tickcmp_intdis3_si => [:dffe_tickcmp_intdis3, :si]

  instance :tickcmp3, DffS363, SIZE: 63
  port :tickcmp3_din => [:tickcmp3, :din]
  port :tcmp3_clk => [:tickcmp3, :clk]
  port [:tickcmp3, :q] => :tickcmp3_q
  port :se => [:tickcmp3, :se]
  port :tickcmp3_si => [:tickcmp3, :si]

  instance :tcmp_mx_sel, Mux4ds364, SIZE: 61
  port [:tcmp_mx_sel, :dout] => :tcmp_mx_sel_dout
  port :tcmp_mx_sel_in0 => [:tcmp_mx_sel, :in0]
  port :tcmp_mx_sel_in1 => [:tcmp_mx_sel, :in1]
  port :tcmp_mx_sel_in2 => [:tcmp_mx_sel, :in2]
  port :tcmp_mx_sel_in3 => [:tcmp_mx_sel, :in3]
  port :tcmp_mx_sel_sel0 => [:tcmp_mx_sel, :sel0]
  port :tcmp_mx_sel_sel1 => [:tcmp_mx_sel, :sel1]
  port :tcmp_mx_sel_sel2 => [:tcmp_mx_sel, :sel2]
  port :tcmp_mx_sel_sel3 => [:tcmp_mx_sel, :sel3]

  instance :tcmp_mx_rsel, Mux4ds160, SIZE: 64
  port [:tcmp_mx_rsel, :dout] => :tcmp_mx_rsel_dout
  port :true_tickcmp0 => [:tcmp_mx_rsel, :in0]
  port :true_tickcmp1 => [:tcmp_mx_rsel, :in1]
  port :true_tickcmp2 => [:tcmp_mx_rsel, :in2]
  port :true_tickcmp3 => [:tcmp_mx_rsel, :in3]
  port :tcmp_mx_rsel_sel0 => [:tcmp_mx_rsel, :sel0]
  port :tcmp_mx_rsel_sel1 => [:tcmp_mx_rsel, :sel1]
  port :tcmp_mx_rsel_sel2 => [:tcmp_mx_rsel, :sel2]
  port :tcmp_mx_rsel_sel3 => [:tcmp_mx_rsel, :sel3]

  instance :clkbf_stcmp0, ClkenBuf
  port [:clkbf_stcmp0, :clk] => :stcmp0_clk
  port :clk => [:clkbf_stcmp0, :rclk]
  port :clkbf_stcmp0_enb_l => [:clkbf_stcmp0, :enb_l]
  port :se_l => [:clkbf_stcmp0, :tmb_l]

  instance :clkbf_stcmp1, ClkenBuf
  port [:clkbf_stcmp1, :clk] => :stcmp1_clk
  port :clk => [:clkbf_stcmp1, :rclk]
  port :clkbf_stcmp1_enb_l => [:clkbf_stcmp1, :enb_l]
  port :se_l => [:clkbf_stcmp1, :tmb_l]

  instance :clkbf_stcmp2, ClkenBuf
  port [:clkbf_stcmp2, :clk] => :stcmp2_clk
  port :clk => [:clkbf_stcmp2, :rclk]
  port :clkbf_stcmp2_enb_l => [:clkbf_stcmp2, :enb_l]
  port :se_l => [:clkbf_stcmp2, :tmb_l]

  instance :clkbf_stcmp3, ClkenBuf
  port [:clkbf_stcmp3, :clk] => :stcmp3_clk
  port :clk => [:clkbf_stcmp3, :rclk]
  port :clkbf_stcmp3_enb_l => [:clkbf_stcmp3, :enb_l]
  port :se_l => [:clkbf_stcmp3, :tmb_l]

  instance :dffe_stickcmp_intdis0, DffeS113, SIZE: 1
  port :dffe_stickcmp_intdis0_din => [:dffe_stickcmp_intdis0, :din]
  port :dffe_stickcmp_intdis0_en => [:dffe_stickcmp_intdis0, :en]
  port :clk => [:dffe_stickcmp_intdis0, :clk]
  port [:dffe_stickcmp_intdis0, :q] => :dffe_stickcmp_intdis0_q
  port :se => [:dffe_stickcmp_intdis0, :se]
  port :dffe_stickcmp_intdis0_si => [:dffe_stickcmp_intdis0, :si]

  instance :stickcmp0, DffS363, SIZE: 63
  port :stickcmp0_din => [:stickcmp0, :din]
  port :stcmp0_clk => [:stickcmp0, :clk]
  port [:stickcmp0, :q] => :stickcmp0_q
  port :se => [:stickcmp0, :se]
  port :stickcmp0_si => [:stickcmp0, :si]

  instance :dffe_stickcmp_intdis1, DffeS113, SIZE: 1
  port :dffe_stickcmp_intdis1_din => [:dffe_stickcmp_intdis1, :din]
  port :dffe_stickcmp_intdis1_en => [:dffe_stickcmp_intdis1, :en]
  port :clk => [:dffe_stickcmp_intdis1, :clk]
  port [:dffe_stickcmp_intdis1, :q] => :dffe_stickcmp_intdis1_q
  port :se => [:dffe_stickcmp_intdis1, :se]
  port :dffe_stickcmp_intdis1_si => [:dffe_stickcmp_intdis1, :si]

  instance :stickcmp1, DffS363, SIZE: 63
  port :stickcmp1_din => [:stickcmp1, :din]
  port :stcmp1_clk => [:stickcmp1, :clk]
  port [:stickcmp1, :q] => :stickcmp1_q
  port :se => [:stickcmp1, :se]
  port :stickcmp1_si => [:stickcmp1, :si]

  instance :dffe_stickcmp_intdis2, DffeS113, SIZE: 1
  port :dffe_stickcmp_intdis2_din => [:dffe_stickcmp_intdis2, :din]
  port :dffe_stickcmp_intdis2_en => [:dffe_stickcmp_intdis2, :en]
  port :clk => [:dffe_stickcmp_intdis2, :clk]
  port [:dffe_stickcmp_intdis2, :q] => :dffe_stickcmp_intdis2_q
  port :se => [:dffe_stickcmp_intdis2, :se]
  port :dffe_stickcmp_intdis2_si => [:dffe_stickcmp_intdis2, :si]

  instance :stickcmp2, DffS363, SIZE: 63
  port :stickcmp2_din => [:stickcmp2, :din]
  port :stcmp2_clk => [:stickcmp2, :clk]
  port [:stickcmp2, :q] => :stickcmp2_q
  port :se => [:stickcmp2, :se]
  port :stickcmp2_si => [:stickcmp2, :si]

  instance :dffe_stickcmp_intdis3, DffeS113, SIZE: 1
  port :dffe_stickcmp_intdis3_din => [:dffe_stickcmp_intdis3, :din]
  port :dffe_stickcmp_intdis3_en => [:dffe_stickcmp_intdis3, :en]
  port :clk => [:dffe_stickcmp_intdis3, :clk]
  port [:dffe_stickcmp_intdis3, :q] => :dffe_stickcmp_intdis3_q
  port :se => [:dffe_stickcmp_intdis3, :se]
  port :dffe_stickcmp_intdis3_si => [:dffe_stickcmp_intdis3, :si]

  instance :stickcmp3, DffS363, SIZE: 63
  port :stickcmp3_din => [:stickcmp3, :din]
  port :stcmp3_clk => [:stickcmp3, :clk]
  port [:stickcmp3, :q] => :stickcmp3_q
  port :se => [:stickcmp3, :se]
  port :stickcmp3_si => [:stickcmp3, :si]

  instance :mux_stickcmp_data, Mux4ds364, SIZE: 61
  port [:mux_stickcmp_data, :dout] => :mux_stickcmp_data_dout
  port :mux_stickcmp_data_in0 => [:mux_stickcmp_data, :in0]
  port :mux_stickcmp_data_in1 => [:mux_stickcmp_data, :in1]
  port :mux_stickcmp_data_in2 => [:mux_stickcmp_data, :in2]
  port :mux_stickcmp_data_in3 => [:mux_stickcmp_data, :in3]
  port :mux_stickcmp_data_sel0 => [:mux_stickcmp_data, :sel0]
  port :mux_stickcmp_data_sel1 => [:mux_stickcmp_data, :sel1]
  port :mux_stickcmp_data_sel2 => [:mux_stickcmp_data, :sel2]
  port :mux_stickcmp_data_sel3 => [:mux_stickcmp_data, :sel3]

  instance :mux_stickcmp_rdata, Mux4ds160, SIZE: 64
  port [:mux_stickcmp_rdata, :dout] => :mux_stickcmp_rdata_dout
  port :true_stickcmp0 => [:mux_stickcmp_rdata, :in0]
  port :true_stickcmp1 => [:mux_stickcmp_rdata, :in1]
  port :true_stickcmp2 => [:mux_stickcmp_rdata, :in2]
  port :true_stickcmp3 => [:mux_stickcmp_rdata, :in3]
  port :mux_stickcmp_rdata_sel0 => [:mux_stickcmp_rdata, :sel0]
  port :mux_stickcmp_rdata_sel1 => [:mux_stickcmp_rdata, :sel1]
  port :mux_stickcmp_rdata_sel2 => [:mux_stickcmp_rdata, :sel2]
  port :mux_stickcmp_rdata_sel3 => [:mux_stickcmp_rdata, :sel3]

  instance :clkbf_htcmp0, ClkenBuf
  port [:clkbf_htcmp0, :clk] => :htcmp0_clk
  port :clk => [:clkbf_htcmp0, :rclk]
  port :clkbf_htcmp0_enb_l => [:clkbf_htcmp0, :enb_l]
  port :se_l => [:clkbf_htcmp0, :tmb_l]

  instance :clkbf_htcmp1, ClkenBuf
  port [:clkbf_htcmp1, :clk] => :htcmp1_clk
  port :clk => [:clkbf_htcmp1, :rclk]
  port :clkbf_htcmp1_enb_l => [:clkbf_htcmp1, :enb_l]
  port :se_l => [:clkbf_htcmp1, :tmb_l]

  instance :clkbf_htcmp2, ClkenBuf
  port [:clkbf_htcmp2, :clk] => :htcmp2_clk
  port :clk => [:clkbf_htcmp2, :rclk]
  port :clkbf_htcmp2_enb_l => [:clkbf_htcmp2, :enb_l]
  port :se_l => [:clkbf_htcmp2, :tmb_l]

  instance :clkbf_htcmp3, ClkenBuf
  port [:clkbf_htcmp3, :clk] => :htcmp3_clk
  port :clk => [:clkbf_htcmp3, :rclk]
  port :clkbf_htcmp3_enb_l => [:clkbf_htcmp3, :enb_l]
  port :se_l => [:clkbf_htcmp3, :tmb_l]

  instance :htickcmp0, DffS363, SIZE: 63
  port :htickcmp0_din => [:htickcmp0, :din]
  port :htcmp0_clk => [:htickcmp0, :clk]
  port [:htickcmp0, :q] => :htickcmp0_q
  port :se => [:htickcmp0, :se]
  port :htickcmp0_si => [:htickcmp0, :si]

  instance :htickcmp1, DffS363, SIZE: 63
  port :htickcmp1_din => [:htickcmp1, :din]
  port :htcmp1_clk => [:htickcmp1, :clk]
  port [:htickcmp1, :q] => :htickcmp1_q
  port :se => [:htickcmp1, :se]
  port :htickcmp1_si => [:htickcmp1, :si]

  instance :htickcmp2, DffS363, SIZE: 63
  port :htickcmp2_din => [:htickcmp2, :din]
  port :htcmp2_clk => [:htickcmp2, :clk]
  port [:htickcmp2, :q] => :htickcmp2_q
  port :se => [:htickcmp2, :se]
  port :htickcmp2_si => [:htickcmp2, :si]

  instance :htickcmp3, DffS363, SIZE: 63
  port :htickcmp3_din => [:htickcmp3, :din]
  port :htcmp3_clk => [:htickcmp3, :clk]
  port [:htickcmp3, :q] => :htickcmp3_q
  port :se => [:htickcmp3, :se]
  port :htickcmp3_si => [:htickcmp3, :si]

  instance :mux_htickcmp_data, Mux4ds364, SIZE: 61
  port [:mux_htickcmp_data, :dout] => :mux_htickcmp_data_dout
  port :mux_htickcmp_data_in0 => [:mux_htickcmp_data, :in0]
  port :mux_htickcmp_data_in1 => [:mux_htickcmp_data, :in1]
  port :mux_htickcmp_data_in2 => [:mux_htickcmp_data, :in2]
  port :mux_htickcmp_data_in3 => [:mux_htickcmp_data, :in3]
  port :mux_htickcmp_data_sel0 => [:mux_htickcmp_data, :sel0]
  port :mux_htickcmp_data_sel1 => [:mux_htickcmp_data, :sel1]
  port :mux_htickcmp_data_sel2 => [:mux_htickcmp_data, :sel2]
  port :mux_htickcmp_data_sel3 => [:mux_htickcmp_data, :sel3]

  instance :mux_htickcmp_rdata, Mux4ds365, SIZE: 63
  port [:mux_htickcmp_rdata, :dout] => :mux_htickcmp_rdata_dout
  port :true_htickcmp0 => [:mux_htickcmp_rdata, :in0]
  port :true_htickcmp1 => [:mux_htickcmp_rdata, :in1]
  port :true_htickcmp2 => [:mux_htickcmp_rdata, :in2]
  port :true_htickcmp3 => [:mux_htickcmp_rdata, :in3]
  port :mux_htickcmp_rdata_sel0 => [:mux_htickcmp_rdata, :sel0]
  port :mux_htickcmp_rdata_sel1 => [:mux_htickcmp_rdata, :sel1]
  port :mux_htickcmp_rdata_sel2 => [:mux_htickcmp_rdata, :sel2]
  port :mux_htickcmp_rdata_sel3 => [:mux_htickcmp_rdata, :sel3]

  instance :clkbf_hintp0, ClkenBuf
  port [:clkbf_hintp0, :clk] => :hintp0_clk
  port :clk => [:clkbf_hintp0, :rclk]
  port :clkbf_hintp0_enb_l => [:clkbf_hintp0, :enb_l]
  port :se_l => [:clkbf_hintp0, :tmb_l]

  instance :clkbf_hintp1, ClkenBuf
  port [:clkbf_hintp1, :clk] => :hintp1_clk
  port :clk => [:clkbf_hintp1, :rclk]
  port :clkbf_hintp1_enb_l => [:clkbf_hintp1, :enb_l]
  port :se_l => [:clkbf_hintp1, :tmb_l]

  instance :clkbf_hintp2, ClkenBuf
  port [:clkbf_hintp2, :clk] => :hintp2_clk
  port :clk => [:clkbf_hintp2, :rclk]
  port :clkbf_hintp2_enb_l => [:clkbf_hintp2, :enb_l]
  port :se_l => [:clkbf_hintp2, :tmb_l]

  instance :clkbf_hintp3, ClkenBuf
  port [:clkbf_hintp3, :clk] => :hintp3_clk
  port :clk => [:clkbf_hintp3, :rclk]
  port :clkbf_hintp3_enb_l => [:clkbf_hintp3, :enb_l]
  port :se_l => [:clkbf_hintp3, :tmb_l]

  instance :mx_hintp_din_0, Mux2ds77, SIZE: 1
  port [:mx_hintp_din_0, :dout] => :mx_hintp_din_0_dout
  port :mx_hintp_din_0_in0 => [:mx_hintp_din_0, :in0]
  port :mx_hintp_din_0_in1 => [:mx_hintp_din_0, :in1]
  port :mx_hintp_din_0_sel0 => [:mx_hintp_din_0, :sel0]
  port :mx_hintp_din_0_sel1 => [:mx_hintp_din_0, :sel1]

  instance :dffr_hintp0, DffrS246, SIZE: 1
  port :dffr_hintp0_din => [:dffr_hintp0, :din]
  port :hintp0_clk => [:dffr_hintp0, :clk]
  port :local_rst => [:dffr_hintp0, :rst]
  port [:dffr_hintp0, :q] => :dffr_hintp0_q
  port :se => [:dffr_hintp0, :se]
  port :dffr_hintp0_si => [:dffr_hintp0, :si]

  instance :mx_hintp_din_1, Mux2ds77, SIZE: 1
  port [:mx_hintp_din_1, :dout] => :mx_hintp_din_1_dout
  port :mx_hintp_din_1_in0 => [:mx_hintp_din_1, :in0]
  port :mx_hintp_din_1_in1 => [:mx_hintp_din_1, :in1]
  port :mx_hintp_din_1_sel0 => [:mx_hintp_din_1, :sel0]
  port :mx_hintp_din_1_sel1 => [:mx_hintp_din_1, :sel1]

  instance :dffr_hintp1, DffrS246, SIZE: 1
  port :dffr_hintp1_din => [:dffr_hintp1, :din]
  port :hintp1_clk => [:dffr_hintp1, :clk]
  port :local_rst => [:dffr_hintp1, :rst]
  port [:dffr_hintp1, :q] => :dffr_hintp1_q
  port :se => [:dffr_hintp1, :se]
  port :dffr_hintp1_si => [:dffr_hintp1, :si]

  instance :mx_hintp_din_2, Mux2ds77, SIZE: 1
  port [:mx_hintp_din_2, :dout] => :mx_hintp_din_2_dout
  port :mx_hintp_din_2_in0 => [:mx_hintp_din_2, :in0]
  port :mx_hintp_din_2_in1 => [:mx_hintp_din_2, :in1]
  port :mx_hintp_din_2_sel0 => [:mx_hintp_din_2, :sel0]
  port :mx_hintp_din_2_sel1 => [:mx_hintp_din_2, :sel1]

  instance :dffr_hintp2, DffrS246, SIZE: 1
  port :dffr_hintp2_din => [:dffr_hintp2, :din]
  port :hintp2_clk => [:dffr_hintp2, :clk]
  port :local_rst => [:dffr_hintp2, :rst]
  port [:dffr_hintp2, :q] => :dffr_hintp2_q
  port :se => [:dffr_hintp2, :se]
  port :dffr_hintp2_si => [:dffr_hintp2, :si]

  instance :mx_hintp_din_3, Mux2ds77, SIZE: 1
  port [:mx_hintp_din_3, :dout] => :mx_hintp_din_3_dout
  port :mx_hintp_din_3_in0 => [:mx_hintp_din_3, :in0]
  port :mx_hintp_din_3_in1 => [:mx_hintp_din_3, :in1]
  port :mx_hintp_din_3_sel0 => [:mx_hintp_din_3, :sel0]
  port :mx_hintp_din_3_sel1 => [:mx_hintp_din_3, :sel1]

  instance :dffr_hintp3, DffrS246, SIZE: 1
  port :dffr_hintp3_din => [:dffr_hintp3, :din]
  port :hintp3_clk => [:dffr_hintp3, :clk]
  port :local_rst => [:dffr_hintp3, :rst]
  port [:dffr_hintp3, :q] => :dffr_hintp3_q
  port :se => [:dffr_hintp3, :se]
  port :dffr_hintp3_si => [:dffr_hintp3, :si]

  instance :dff_dnrtry_pstate_m, DffS98, SIZE: 6
  port :dff_dnrtry_pstate_m_din => [:dff_dnrtry_pstate_m, :din]
  port :clk => [:dff_dnrtry_pstate_m, :clk]
  port [:dff_dnrtry_pstate_m, :q] => :dff_dnrtry_pstate_m_q
  port :se => [:dff_dnrtry_pstate_m, :se]
  port :dff_dnrtry_pstate_m_si => [:dff_dnrtry_pstate_m, :si]

  instance :dff_pstate_g, DffS98, SIZE: 6
  port :dnrtry_pstate_m => [:dff_pstate_g, :din]
  port :clk => [:dff_pstate_g, :clk]
  port [:dff_pstate_g, :q] => :dff_pstate_g_q
  port :se => [:dff_pstate_g, :se]
  port :dff_pstate_g_si => [:dff_pstate_g, :si]

  instance :dff_pstate_w2, DffS98, SIZE: 6
  port :dnrtry_pstate_g => [:dff_pstate_w2, :din]
  port :clk => [:dff_pstate_w2, :clk]
  port [:dff_pstate_w2, :q] => :dff_pstate_w2_q
  port :se => [:dff_pstate_w2, :se]
  port :dff_pstate_w2_si => [:dff_pstate_w2, :si]

  instance :dff_tsa_dnrtry_hpstate_m, DffS73, SIZE: 4
  port :dff_tsa_dnrtry_hpstate_m_din => [:dff_tsa_dnrtry_hpstate_m, :din]
  port :clk => [:dff_tsa_dnrtry_hpstate_m, :clk]
  port [:dff_tsa_dnrtry_hpstate_m, :q] => :dff_tsa_dnrtry_hpstate_m_q
  port :se => [:dff_tsa_dnrtry_hpstate_m, :se]
  port :dff_tsa_dnrtry_hpstate_m_si => [:dff_tsa_dnrtry_hpstate_m, :si]

  instance :dff_tsa_dnrtry_hpstate_g, DffS73, SIZE: 4
  port :tsa_dnrtry_hpstate_m => [:dff_tsa_dnrtry_hpstate_g, :din]
  port :clk => [:dff_tsa_dnrtry_hpstate_g, :clk]
  port [:dff_tsa_dnrtry_hpstate_g, :q] => :dff_tsa_dnrtry_hpstate_g_q
  port :se => [:dff_tsa_dnrtry_hpstate_g, :se]
  port :dff_tsa_dnrtry_hpstate_g_si => [:dff_tsa_dnrtry_hpstate_g, :si]

  instance :dff_tsa_dnrtry_hpstate_w2, DffS73, SIZE: 4
  port :tsa_dnrtry_hpstate_g => [:dff_tsa_dnrtry_hpstate_w2, :din]
  port :clk => [:dff_tsa_dnrtry_hpstate_w2, :clk]
  port [:dff_tsa_dnrtry_hpstate_w2, :q] => :dff_tsa_dnrtry_hpstate_w2_q
  port :se => [:dff_tsa_dnrtry_hpstate_w2, :se]
  port :dff_tsa_dnrtry_hpstate_w2_si => [:dff_tsa_dnrtry_hpstate_w2, :si]

  instance :dff_dnrtry_global_m, DffS76, SIZE: 2
  port :dff_dnrtry_global_m_din => [:dff_dnrtry_global_m, :din]
  port :clk => [:dff_dnrtry_global_m, :clk]
  port [:dff_dnrtry_global_m, :q] => :dff_dnrtry_global_m_q
  port :se => [:dff_dnrtry_global_m, :se]
  port :dff_dnrtry_global_m_si => [:dff_dnrtry_global_m, :si]

  instance :dff_global_g, DffS76, SIZE: 2
  port :dnrtry_global_m => [:dff_global_g, :din]
  port :clk => [:dff_global_g, :clk]
  port [:dff_global_g, :q] => :dff_global_g_q
  port :se => [:dff_global_g, :se]
  port :dff_global_g_si => [:dff_global_g, :si]

  instance :clkbf_pc0, ClkenBuf
  port [:clkbf_pc0, :clk] => :pc0_clk
  port :clk => [:clkbf_pc0, :rclk]
  port :clkbf_pc0_enb_l => [:clkbf_pc0, :enb_l]
  port :se_l => [:clkbf_pc0, :tmb_l]

  instance :clkbf_pc1, ClkenBuf
  port [:clkbf_pc1, :clk] => :pc1_clk
  port :clk => [:clkbf_pc1, :rclk]
  port :clkbf_pc1_enb_l => [:clkbf_pc1, :enb_l]
  port :se_l => [:clkbf_pc1, :tmb_l]

  instance :clkbf_pc2, ClkenBuf
  port [:clkbf_pc2, :clk] => :pc2_clk
  port :clk => [:clkbf_pc2, :rclk]
  port :clkbf_pc2_enb_l => [:clkbf_pc2, :enb_l]
  port :se_l => [:clkbf_pc2, :tmb_l]

  instance :clkbf_pc3, ClkenBuf
  port [:clkbf_pc3, :clk] => :pc3_clk
  port :clk => [:clkbf_pc3, :rclk]
  port :clkbf_pc3_enb_l => [:clkbf_pc3, :enb_l]
  port :se_l => [:clkbf_pc3, :tmb_l]

  instance :pc0_true, DffS254, SIZE: 49
  port :tlu_pc_new_w => [:pc0_true, :din]
  port :pc0_clk => [:pc0_true, :clk]
  port [:pc0_true, :q] => :pc0_true_q
  port :se => [:pc0_true, :se]
  port :pc0_true_si => [:pc0_true, :si]

  instance :npc0_true, DffS254, SIZE: 49
  port :tlu_npc_new_w => [:npc0_true, :din]
  port :pc0_clk => [:npc0_true, :clk]
  port [:npc0_true, :q] => :npc0_true_q
  port :se => [:npc0_true, :se]
  port :npc0_true_si => [:npc0_true, :si]

  instance :pc1_true, DffS254, SIZE: 49
  port :tlu_pc_new_w => [:pc1_true, :din]
  port :pc1_clk => [:pc1_true, :clk]
  port [:pc1_true, :q] => :pc1_true_q
  port :se => [:pc1_true, :se]
  port :pc1_true_si => [:pc1_true, :si]

  instance :npc1_true, DffS254, SIZE: 49
  port :tlu_npc_new_w => [:npc1_true, :din]
  port :pc1_clk => [:npc1_true, :clk]
  port [:npc1_true, :q] => :npc1_true_q
  port :se => [:npc1_true, :se]
  port :npc1_true_si => [:npc1_true, :si]

  instance :pc2_true, DffS254, SIZE: 49
  port :tlu_pc_new_w => [:pc2_true, :din]
  port :pc2_clk => [:pc2_true, :clk]
  port [:pc2_true, :q] => :pc2_true_q
  port :se => [:pc2_true, :se]
  port :pc2_true_si => [:pc2_true, :si]

  instance :npc2_true, DffS254, SIZE: 49
  port :tlu_npc_new_w => [:npc2_true, :din]
  port :pc2_clk => [:npc2_true, :clk]
  port [:npc2_true, :q] => :npc2_true_q
  port :se => [:npc2_true, :se]
  port :npc2_true_si => [:npc2_true, :si]

  instance :pc3_true, DffS254, SIZE: 49
  port :tlu_pc_new_w => [:pc3_true, :din]
  port :pc3_clk => [:pc3_true, :clk]
  port [:pc3_true, :q] => :pc3_true_q
  port :se => [:pc3_true, :se]
  port :pc3_true_si => [:pc3_true, :si]

  instance :npc3_true, DffS254, SIZE: 49
  port :tlu_npc_new_w => [:npc3_true, :din]
  port :pc3_clk => [:npc3_true, :clk]
  port [:npc3_true, :q] => :npc3_true_q
  port :se => [:npc3_true, :se]
  port :npc3_true_si => [:npc3_true, :si]

  instance :mux_pc_bit15_sel, Mux2ds77, SIZE: 1
  port [:mux_pc_bit15_sel, :dout] => :pc_bit15_sel
  port :tlu_tl_gt_0_w2 => [:mux_pc_bit15_sel, :in0]
  port :mux_pc_bit15_sel_in1 => [:mux_pc_bit15_sel, :in1]
  port :mux_pc_bit15_sel_sel0 => [:mux_pc_bit15_sel, :sel0]
  port :tlu_trap_hpstate_enb => [:mux_pc_bit15_sel, :sel1]

  instance :nrmlpc_sel_w2, Mux3ds366, SIZE: 34
  port [:nrmlpc_sel_w2, :dout] => :nrmlpc_sel_w2_dout
  port :tlu_rstvaddr_base => [:nrmlpc_sel_w2, :in0]
  port :nrmlpc_sel_w2_in1 => [:nrmlpc_sel_w2, :in1]
  port :nrmlpc_sel_w2_in2 => [:nrmlpc_sel_w2, :in2]
  port :nrmlpc_sel_w2_sel0 => [:nrmlpc_sel_w2, :sel0]
  port :nrmlpc_sel_w2_sel1 => [:nrmlpc_sel_w2, :sel1]
  port :nrmlpc_sel_w2_sel2 => [:nrmlpc_sel_w2, :sel2]

  instance :trprsel, Mux4ds367, SIZE: 98
  port [:trprsel, :dout] => :trprsel_dout
  port :trprsel_in0 => [:trprsel, :in0]
  port :trprsel_in1 => [:trprsel, :in1]
  port :trprsel_in2 => [:trprsel, :in2]
  port :trprsel_in3 => [:trprsel, :in3]
  port :trprsel_sel0 => [:trprsel, :sel0]
  port :trprsel_sel1 => [:trprsel, :sel1]
  port :trprsel_sel2 => [:trprsel, :sel2]
  port :trprsel_sel3 => [:trprsel, :sel3]

  instance :mx_sscan_test_data, Mux4ds368, SIZE: 51
  port [:mx_sscan_test_data, :dout] => :mx_sscan_test_data_dout
  port :sscan_data_test0 => [:mx_sscan_test_data, :in0]
  port :sscan_data_test1 => [:mx_sscan_test_data, :in1]
  port :sscan_data_test2 => [:mx_sscan_test_data, :in2]
  port :sscan_data_test3 => [:mx_sscan_test_data, :in3]
  port :mx_sscan_test_data_sel0 => [:mx_sscan_test_data, :sel0]
  port :mx_sscan_test_data_sel1 => [:mx_sscan_test_data, :sel1]
  port :mx_sscan_test_data_sel2 => [:mx_sscan_test_data, :sel2]
  port :mx_sscan_test_data_sel3 => [:mx_sscan_test_data, :sel3]

  instance :clkbf_ps0, ClkenBuf
  port [:clkbf_ps0, :clk] => :pstate0_clk
  port :clk => [:clkbf_ps0, :rclk]
  port :clkbf_ps0_enb_l => [:clkbf_ps0, :enb_l]
  port :se_l => [:clkbf_ps0, :tmb_l]

  instance :clkbf_ps1, ClkenBuf
  port [:clkbf_ps1, :clk] => :pstate1_clk
  port :clk => [:clkbf_ps1, :rclk]
  port :clkbf_ps1_enb_l => [:clkbf_ps1, :enb_l]
  port :se_l => [:clkbf_ps1, :tmb_l]

  instance :clkbf_ps2, ClkenBuf
  port [:clkbf_ps2, :clk] => :pstate2_clk
  port :clk => [:clkbf_ps2, :rclk]
  port :clkbf_ps2_enb_l => [:clkbf_ps2, :enb_l]
  port :se_l => [:clkbf_ps2, :tmb_l]

  instance :clkbf_ps3, ClkenBuf
  port [:clkbf_ps3, :clk] => :pstate3_clk
  port :clk => [:clkbf_ps3, :rclk]
  port :clkbf_ps3_enb_l => [:clkbf_ps3, :enb_l]
  port :se_l => [:clkbf_ps3, :tmb_l]

  instance :clkbf_hps0, ClkenBuf
  port [:clkbf_hps0, :clk] => :hpstate0_clk
  port :clk => [:clkbf_hps0, :rclk]
  port :clkbf_hps0_enb_l => [:clkbf_hps0, :enb_l]
  port :se_l => [:clkbf_hps0, :tmb_l]

  instance :clkbf_hps1, ClkenBuf
  port [:clkbf_hps1, :clk] => :hpstate1_clk
  port :clk => [:clkbf_hps1, :rclk]
  port :clkbf_hps1_enb_l => [:clkbf_hps1, :enb_l]
  port :se_l => [:clkbf_hps1, :tmb_l]

  instance :clkbf_hps2, ClkenBuf
  port [:clkbf_hps2, :clk] => :hpstate2_clk
  port :clk => [:clkbf_hps2, :rclk]
  port :clkbf_hps2_enb_l => [:clkbf_hps2, :enb_l]
  port :se_l => [:clkbf_hps2, :tmb_l]

  instance :clkbf_hps3, ClkenBuf
  port [:clkbf_hps3, :clk] => :hpstate3_clk
  port :clk => [:clkbf_hps3, :rclk]
  port :clkbf_hps3_enb_l => [:clkbf_hps3, :enb_l]
  port :se_l => [:clkbf_hps3, :tmb_l]

  instance :mux_restore_pstate0, Mux3ds369, SIZE: 6
  port [:mux_restore_pstate0, :dout] => :mux_restore_pstate0_dout
  port :dnrtry_pstate_w2 => [:mux_restore_pstate0, :in0]
  port :wsr_data_pstate_w2 => [:mux_restore_pstate0, :in1]
  port :ntrap_pstate0 => [:mux_restore_pstate0, :in2]
  port :mux_restore_pstate0_sel0 => [:mux_restore_pstate0, :sel0]
  port :tlu_pstate_wsr_sel0 => [:mux_restore_pstate0, :sel1]
  port :tlu_pstate_nt_sel0 => [:mux_restore_pstate0, :sel2]

  instance :dff_restore_pstate0_w3, DffS101, SIZE: 5
  port :dff_restore_pstate0_w3_din => [:dff_restore_pstate0_w3, :din]
  port :pstate0_clk => [:dff_restore_pstate0_w3, :clk]
  port [:dff_restore_pstate0_w3, :q] => :dff_restore_pstate0_w3_q
  port :se => [:dff_restore_pstate0_w3, :se]
  port :dff_restore_pstate0_w3_si => [:dff_restore_pstate0_w3, :si]

  instance :dffe_pstate0_priv, DffeS113, SIZE: 1
  port :dffe_pstate0_priv_din => [:dffe_pstate0_priv, :din]
  port :dffe_pstate0_priv_en => [:dffe_pstate0_priv, :en]
  port :clk => [:dffe_pstate0_priv, :clk]
  port [:dffe_pstate0_priv, :q] => :dffe_pstate0_priv_q
  port :se => [:dffe_pstate0_priv, :se]
  port :dffe_pstate0_priv_si => [:dffe_pstate0_priv, :si]

  instance :mx_hpstate_dnrtry_priv_w2_0, Mux2ds77, SIZE: 1
  port [:mx_hpstate_dnrtry_priv_w2_0, :dout] => :mx_hpstate_dnrtry_priv_w2_0_dout
  port :mx_hpstate_dnrtry_priv_w2_0_in0 => [:mx_hpstate_dnrtry_priv_w2_0, :in0]
  port :mx_hpstate_dnrtry_priv_w2_0_in1 => [:mx_hpstate_dnrtry_priv_w2_0, :in1]
  port :mx_hpstate_dnrtry_priv_w2_0_sel0 => [:mx_hpstate_dnrtry_priv_w2_0, :sel0]
  port :mx_hpstate_dnrtry_priv_w2_0_sel1 => [:mx_hpstate_dnrtry_priv_w2_0, :sel1]

  instance :mux_restore_hpstate0, Mux3ds137, SIZE: 5
  port [:mux_restore_hpstate0, :dout] => :mux_restore_hpstate0_dout
  port :dnrtry_hpstate0_w2 => [:mux_restore_hpstate0, :in0]
  port :wsr_data_hpstate_w2 => [:mux_restore_hpstate0, :in1]
  port :hntrap_hpstate0_w2 => [:mux_restore_hpstate0, :in2]
  port :mux_restore_hpstate0_sel0 => [:mux_restore_hpstate0, :sel0]
  port :tlu_hpstate_wsr_sel0 => [:mux_restore_hpstate0, :sel1]
  port :tlu_hpstate_hnt_sel0 => [:mux_restore_hpstate0, :sel2]

  instance :dffr_true_hpst0_enb_ibe, DffrS353, SIZE: 2
  port :dffr_true_hpst0_enb_ibe_din => [:dffr_true_hpst0_enb_ibe, :din]
  port :hpstate0_clk => [:dffr_true_hpst0_enb_ibe, :clk]
  port :local_rst => [:dffr_true_hpst0_enb_ibe, :rst]
  port [:dffr_true_hpst0_enb_ibe, :q] => :dffr_true_hpst0_enb_ibe_q
  port :se => [:dffr_true_hpst0_enb_ibe, :se]
  port :dffr_true_hpst0_enb_ibe_si => [:dffr_true_hpst0_enb_ibe, :si]

  instance :dff_true_hpstate0, DffS76, SIZE: 2
  port :dff_true_hpstate0_din => [:dff_true_hpstate0, :din]
  port :hpstate0_clk => [:dff_true_hpstate0, :clk]
  port [:dff_true_hpstate0, :q] => :dff_true_hpstate0_q
  port :se => [:dff_true_hpstate0, :se]
  port :dff_true_hpstate0_si => [:dff_true_hpstate0, :si]

  instance :dffe_hpstate0_priv, DffeS113, SIZE: 1
  port :dffe_hpstate0_priv_din => [:dffe_hpstate0_priv, :din]
  port :dffe_hpstate0_priv_en => [:dffe_hpstate0_priv, :en]
  port :clk => [:dffe_hpstate0_priv, :clk]
  port [:dffe_hpstate0_priv, :q] => :dffe_hpstate0_priv_q
  port :se => [:dffe_hpstate0_priv, :se]
  port :dffe_hpstate0_priv_si => [:dffe_hpstate0_priv, :si]

  instance :mux_restore_pstate1, Mux3ds369, SIZE: 6
  port [:mux_restore_pstate1, :dout] => :mux_restore_pstate1_dout
  port :dnrtry_pstate_w2 => [:mux_restore_pstate1, :in0]
  port :wsr_data_pstate_w2 => [:mux_restore_pstate1, :in1]
  port :ntrap_pstate1 => [:mux_restore_pstate1, :in2]
  port :mux_restore_pstate1_sel0 => [:mux_restore_pstate1, :sel0]
  port :tlu_pstate_wsr_sel1 => [:mux_restore_pstate1, :sel1]
  port :tlu_pstate_nt_sel1 => [:mux_restore_pstate1, :sel2]

  instance :dff_restore_pstate1_w3, DffS101, SIZE: 5
  port :dff_restore_pstate1_w3_din => [:dff_restore_pstate1_w3, :din]
  port :pstate1_clk => [:dff_restore_pstate1_w3, :clk]
  port [:dff_restore_pstate1_w3, :q] => :dff_restore_pstate1_w3_q
  port :se => [:dff_restore_pstate1_w3, :se]
  port :dff_restore_pstate1_w3_si => [:dff_restore_pstate1_w3, :si]

  instance :dffe_pstate1_priv, DffeS113, SIZE: 1
  port :dffe_pstate1_priv_din => [:dffe_pstate1_priv, :din]
  port :dffe_pstate1_priv_en => [:dffe_pstate1_priv, :en]
  port :clk => [:dffe_pstate1_priv, :clk]
  port [:dffe_pstate1_priv, :q] => :dffe_pstate1_priv_q
  port :se => [:dffe_pstate1_priv, :se]
  port :dffe_pstate1_priv_si => [:dffe_pstate1_priv, :si]

  instance :mx_hpstate_dnrtry_priv_w2_1, Mux2ds77, SIZE: 1
  port [:mx_hpstate_dnrtry_priv_w2_1, :dout] => :mx_hpstate_dnrtry_priv_w2_1_dout
  port :mx_hpstate_dnrtry_priv_w2_1_in0 => [:mx_hpstate_dnrtry_priv_w2_1, :in0]
  port :mx_hpstate_dnrtry_priv_w2_1_in1 => [:mx_hpstate_dnrtry_priv_w2_1, :in1]
  port :mx_hpstate_dnrtry_priv_w2_1_sel0 => [:mx_hpstate_dnrtry_priv_w2_1, :sel0]
  port :mx_hpstate_dnrtry_priv_w2_1_sel1 => [:mx_hpstate_dnrtry_priv_w2_1, :sel1]

  instance :mux_restore_hpstate1, Mux3ds137, SIZE: 5
  port [:mux_restore_hpstate1, :dout] => :mux_restore_hpstate1_dout
  port :dnrtry_hpstate1_w2 => [:mux_restore_hpstate1, :in0]
  port :wsr_data_hpstate_w2 => [:mux_restore_hpstate1, :in1]
  port :hntrap_hpstate1_w2 => [:mux_restore_hpstate1, :in2]
  port :mux_restore_hpstate1_sel0 => [:mux_restore_hpstate1, :sel0]
  port :tlu_hpstate_wsr_sel1 => [:mux_restore_hpstate1, :sel1]
  port :tlu_hpstate_hnt_sel1 => [:mux_restore_hpstate1, :sel2]

  instance :dffr_true_hpst1_enb_ibe, DffrS353, SIZE: 2
  port :dffr_true_hpst1_enb_ibe_din => [:dffr_true_hpst1_enb_ibe, :din]
  port :hpstate1_clk => [:dffr_true_hpst1_enb_ibe, :clk]
  port :local_rst => [:dffr_true_hpst1_enb_ibe, :rst]
  port [:dffr_true_hpst1_enb_ibe, :q] => :dffr_true_hpst1_enb_ibe_q
  port :se => [:dffr_true_hpst1_enb_ibe, :se]
  port :dffr_true_hpst1_enb_ibe_si => [:dffr_true_hpst1_enb_ibe, :si]

  instance :dff_true_hpstate1, DffS76, SIZE: 2
  port :dff_true_hpstate1_din => [:dff_true_hpstate1, :din]
  port :hpstate1_clk => [:dff_true_hpstate1, :clk]
  port [:dff_true_hpstate1, :q] => :dff_true_hpstate1_q
  port :se => [:dff_true_hpstate1, :se]
  port :dff_true_hpstate1_si => [:dff_true_hpstate1, :si]

  instance :dffe_hpstate1_priv, DffeS113, SIZE: 1
  port :dffe_hpstate1_priv_din => [:dffe_hpstate1_priv, :din]
  port :dffe_hpstate1_priv_en => [:dffe_hpstate1_priv, :en]
  port :clk => [:dffe_hpstate1_priv, :clk]
  port [:dffe_hpstate1_priv, :q] => :dffe_hpstate1_priv_q
  port :se => [:dffe_hpstate1_priv, :se]
  port :dffe_hpstate1_priv_si => [:dffe_hpstate1_priv, :si]

  instance :mux_restore_pstate2, Mux3ds369, SIZE: 6
  port [:mux_restore_pstate2, :dout] => :mux_restore_pstate2_dout
  port :dnrtry_pstate_w2 => [:mux_restore_pstate2, :in0]
  port :wsr_data_pstate_w2 => [:mux_restore_pstate2, :in1]
  port :ntrap_pstate2 => [:mux_restore_pstate2, :in2]
  port :mux_restore_pstate2_sel0 => [:mux_restore_pstate2, :sel0]
  port :tlu_pstate_wsr_sel2 => [:mux_restore_pstate2, :sel1]
  port :tlu_pstate_nt_sel2 => [:mux_restore_pstate2, :sel2]

  instance :dff_restore_pstate2_w3, DffS101, SIZE: 5
  port :dff_restore_pstate2_w3_din => [:dff_restore_pstate2_w3, :din]
  port :pstate2_clk => [:dff_restore_pstate2_w3, :clk]
  port [:dff_restore_pstate2_w3, :q] => :dff_restore_pstate2_w3_q
  port :se => [:dff_restore_pstate2_w3, :se]
  port :dff_restore_pstate2_w3_si => [:dff_restore_pstate2_w3, :si]

  instance :dffe_pstate2_priv, DffeS113, SIZE: 1
  port :dffe_pstate2_priv_din => [:dffe_pstate2_priv, :din]
  port :dffe_pstate2_priv_en => [:dffe_pstate2_priv, :en]
  port :clk => [:dffe_pstate2_priv, :clk]
  port [:dffe_pstate2_priv, :q] => :dffe_pstate2_priv_q
  port :se => [:dffe_pstate2_priv, :se]
  port :dffe_pstate2_priv_si => [:dffe_pstate2_priv, :si]

  instance :mx_hpstate_dnrtry_priv_w2_2, Mux2ds77, SIZE: 1
  port [:mx_hpstate_dnrtry_priv_w2_2, :dout] => :mx_hpstate_dnrtry_priv_w2_2_dout
  port :mx_hpstate_dnrtry_priv_w2_2_in0 => [:mx_hpstate_dnrtry_priv_w2_2, :in0]
  port :mx_hpstate_dnrtry_priv_w2_2_in1 => [:mx_hpstate_dnrtry_priv_w2_2, :in1]
  port :mx_hpstate_dnrtry_priv_w2_2_sel0 => [:mx_hpstate_dnrtry_priv_w2_2, :sel0]
  port :mx_hpstate_dnrtry_priv_w2_2_sel1 => [:mx_hpstate_dnrtry_priv_w2_2, :sel1]

  instance :mux_restore_hpstate2, Mux3ds137, SIZE: 5
  port [:mux_restore_hpstate2, :dout] => :mux_restore_hpstate2_dout
  port :dnrtry_hpstate2_w2 => [:mux_restore_hpstate2, :in0]
  port :wsr_data_hpstate_w2 => [:mux_restore_hpstate2, :in1]
  port :hntrap_hpstate2_w2 => [:mux_restore_hpstate2, :in2]
  port :mux_restore_hpstate2_sel0 => [:mux_restore_hpstate2, :sel0]
  port :tlu_hpstate_wsr_sel2 => [:mux_restore_hpstate2, :sel1]
  port :tlu_hpstate_hnt_sel2 => [:mux_restore_hpstate2, :sel2]

  instance :dffr_true_hpst2_enb_ibe, DffrS353, SIZE: 2
  port :dffr_true_hpst2_enb_ibe_din => [:dffr_true_hpst2_enb_ibe, :din]
  port :hpstate2_clk => [:dffr_true_hpst2_enb_ibe, :clk]
  port :local_rst => [:dffr_true_hpst2_enb_ibe, :rst]
  port [:dffr_true_hpst2_enb_ibe, :q] => :dffr_true_hpst2_enb_ibe_q
  port :se => [:dffr_true_hpst2_enb_ibe, :se]
  port :dffr_true_hpst2_enb_ibe_si => [:dffr_true_hpst2_enb_ibe, :si]

  instance :dff_true_hpstate2, DffS76, SIZE: 2
  port :dff_true_hpstate2_din => [:dff_true_hpstate2, :din]
  port :hpstate2_clk => [:dff_true_hpstate2, :clk]
  port [:dff_true_hpstate2, :q] => :dff_true_hpstate2_q
  port :se => [:dff_true_hpstate2, :se]
  port :dff_true_hpstate2_si => [:dff_true_hpstate2, :si]

  instance :dffe_hpstate2_priv, DffeS113, SIZE: 1
  port :dffe_hpstate2_priv_din => [:dffe_hpstate2_priv, :din]
  port :dffe_hpstate2_priv_en => [:dffe_hpstate2_priv, :en]
  port :clk => [:dffe_hpstate2_priv, :clk]
  port [:dffe_hpstate2_priv, :q] => :dffe_hpstate2_priv_q
  port :se => [:dffe_hpstate2_priv, :se]
  port :dffe_hpstate2_priv_si => [:dffe_hpstate2_priv, :si]

  instance :mux_restore_pstate3, Mux3ds369, SIZE: 6
  port [:mux_restore_pstate3, :dout] => :mux_restore_pstate3_dout
  port :dnrtry_pstate_w2 => [:mux_restore_pstate3, :in0]
  port :wsr_data_pstate_w2 => [:mux_restore_pstate3, :in1]
  port :ntrap_pstate3 => [:mux_restore_pstate3, :in2]
  port :mux_restore_pstate3_sel0 => [:mux_restore_pstate3, :sel0]
  port :tlu_pstate_wsr_sel3 => [:mux_restore_pstate3, :sel1]
  port :tlu_pstate_nt_sel3 => [:mux_restore_pstate3, :sel2]

  instance :dff_restore_pstate3_w3, DffS101, SIZE: 5
  port :dff_restore_pstate3_w3_din => [:dff_restore_pstate3_w3, :din]
  port :pstate3_clk => [:dff_restore_pstate3_w3, :clk]
  port [:dff_restore_pstate3_w3, :q] => :dff_restore_pstate3_w3_q
  port :se => [:dff_restore_pstate3_w3, :se]
  port :dff_restore_pstate3_w3_si => [:dff_restore_pstate3_w3, :si]

  instance :dffe_pstate3_priv, DffeS113, SIZE: 1
  port :dffe_pstate3_priv_din => [:dffe_pstate3_priv, :din]
  port :dffe_pstate3_priv_en => [:dffe_pstate3_priv, :en]
  port :clk => [:dffe_pstate3_priv, :clk]
  port [:dffe_pstate3_priv, :q] => :dffe_pstate3_priv_q
  port :se => [:dffe_pstate3_priv, :se]
  port :dffe_pstate3_priv_si => [:dffe_pstate3_priv, :si]

  instance :mx_hpstate_dnrtry_priv_w2_3, Mux2ds77, SIZE: 1
  port [:mx_hpstate_dnrtry_priv_w2_3, :dout] => :mx_hpstate_dnrtry_priv_w2_3_dout
  port :mx_hpstate_dnrtry_priv_w2_3_in0 => [:mx_hpstate_dnrtry_priv_w2_3, :in0]
  port :mx_hpstate_dnrtry_priv_w2_3_in1 => [:mx_hpstate_dnrtry_priv_w2_3, :in1]
  port :mx_hpstate_dnrtry_priv_w2_3_sel0 => [:mx_hpstate_dnrtry_priv_w2_3, :sel0]
  port :mx_hpstate_dnrtry_priv_w2_3_sel1 => [:mx_hpstate_dnrtry_priv_w2_3, :sel1]

  instance :mux_restore_hpstate3, Mux3ds137, SIZE: 5
  port [:mux_restore_hpstate3, :dout] => :mux_restore_hpstate3_dout
  port :dnrtry_hpstate3_w2 => [:mux_restore_hpstate3, :in0]
  port :wsr_data_hpstate_w2 => [:mux_restore_hpstate3, :in1]
  port :hntrap_hpstate3_w2 => [:mux_restore_hpstate3, :in2]
  port :mux_restore_hpstate3_sel0 => [:mux_restore_hpstate3, :sel0]
  port :tlu_hpstate_wsr_sel3 => [:mux_restore_hpstate3, :sel1]
  port :tlu_hpstate_hnt_sel3 => [:mux_restore_hpstate3, :sel2]

  instance :dffr_true_hpst3_enb_ibe, DffrS353, SIZE: 2
  port :dffr_true_hpst3_enb_ibe_din => [:dffr_true_hpst3_enb_ibe, :din]
  port :hpstate3_clk => [:dffr_true_hpst3_enb_ibe, :clk]
  port :local_rst => [:dffr_true_hpst3_enb_ibe, :rst]
  port [:dffr_true_hpst3_enb_ibe, :q] => :dffr_true_hpst3_enb_ibe_q
  port :se => [:dffr_true_hpst3_enb_ibe, :se]
  port :dffr_true_hpst3_enb_ibe_si => [:dffr_true_hpst3_enb_ibe, :si]

  instance :dff_true_hpstate3, DffS76, SIZE: 2
  port :dff_true_hpstate3_din => [:dff_true_hpstate3, :din]
  port :hpstate3_clk => [:dff_true_hpstate3, :clk]
  port [:dff_true_hpstate3, :q] => :dff_true_hpstate3_q
  port :se => [:dff_true_hpstate3, :se]
  port :dff_true_hpstate3_si => [:dff_true_hpstate3, :si]

  instance :dffe_hpstate3_priv, DffeS113, SIZE: 1
  port :dffe_hpstate3_priv_din => [:dffe_hpstate3_priv, :din]
  port :dffe_hpstate3_priv_en => [:dffe_hpstate3_priv, :en]
  port :clk => [:dffe_hpstate3_priv, :clk]
  port [:dffe_hpstate3_priv, :q] => :dffe_hpstate3_priv_q
  port :se => [:dffe_hpstate3_priv, :se]
  port :dffe_hpstate3_priv_si => [:dffe_hpstate3_priv, :si]

  instance :pstate_mx_sel, Mux4ds370, SIZE: 12
  port [:pstate_mx_sel, :dout] => :pstate_mx_sel_dout
  port :true_pstate0 => [:pstate_mx_sel, :in0]
  port :true_pstate1 => [:pstate_mx_sel, :in1]
  port :true_pstate2 => [:pstate_mx_sel, :in2]
  port :true_pstate3 => [:pstate_mx_sel, :in3]
  port :pstate_mx_sel_sel0 => [:pstate_mx_sel, :sel0]
  port :pstate_mx_sel_sel1 => [:pstate_mx_sel, :sel1]
  port :pstate_mx_sel_sel2 => [:pstate_mx_sel, :sel2]
  port :pstate_mx_sel_sel3 => [:pstate_mx_sel, :sel3]

  instance :hpstate_mx_sel, Mux4ds129, SIZE: 5
  port [:hpstate_mx_sel, :dout] => :hpstate_mx_sel_dout
  port :true_hpstate0 => [:hpstate_mx_sel, :in0]
  port :true_hpstate1 => [:hpstate_mx_sel, :in1]
  port :true_hpstate2 => [:hpstate_mx_sel, :in2]
  port :true_hpstate3 => [:hpstate_mx_sel, :in3]
  port :hpstate_mx_sel_sel0 => [:hpstate_mx_sel, :sel0]
  port :hpstate_mx_sel_sel1 => [:hpstate_mx_sel, :sel1]
  port :hpstate_mx_sel_sel2 => [:hpstate_mx_sel, :sel2]
  port :hpstate_mx_sel_sel3 => [:hpstate_mx_sel, :sel3]

  instance :mux_global_rdata, Mux4ds90, SIZE: 2
  port [:mux_global_rdata, :dout] => :mux_global_rdata_dout
  port :tlu_gl_lvl0 => [:mux_global_rdata, :in0]
  port :tlu_gl_lvl1 => [:mux_global_rdata, :in1]
  port :tlu_gl_lvl2 => [:mux_global_rdata, :in2]
  port :tlu_gl_lvl3 => [:mux_global_rdata, :in3]
  port :mux_global_rdata_sel0 => [:mux_global_rdata, :sel0]
  port :mux_global_rdata_sel1 => [:mux_global_rdata, :sel1]
  port :mux_global_rdata_sel2 => [:mux_global_rdata, :sel2]
  port :mux_global_rdata_sel3 => [:mux_global_rdata, :sel3]

  instance :mux_hintp_rdata, Mux4ds272, SIZE: 1
  port [:mux_hintp_rdata, :dout] => :hintp_rdata
  port :mux_hintp_rdata_in0 => [:mux_hintp_rdata, :in0]
  port :mux_hintp_rdata_in1 => [:mux_hintp_rdata, :in1]
  port :mux_hintp_rdata_in2 => [:mux_hintp_rdata, :in2]
  port :mux_hintp_rdata_in3 => [:mux_hintp_rdata, :in3]
  port :mux_hintp_rdata_sel0 => [:mux_hintp_rdata, :sel0]
  port :mux_hintp_rdata_sel1 => [:mux_hintp_rdata, :sel1]
  port :mux_hintp_rdata_sel2 => [:mux_hintp_rdata, :sel2]
  port :mux_hintp_rdata_sel3 => [:mux_hintp_rdata, :sel3]

  instance :rdpr_mx1, Mux4ds160, SIZE: 64
  port [:rdpr_mx1, :dout] => :rdpr_mx1_dout
  port :rdpr_mx1_in0 => [:rdpr_mx1, :in0]
  port :tickcmp_rdata => [:rdpr_mx1, :in1]
  port :stickcmp_rdata => [:rdpr_mx1, :in2]
  port :rdpr_mx1_in3 => [:rdpr_mx1, :in3]
  port :rdpr_mx1_onehot_sel => [:rdpr_mx1, :sel0]
  port :rdpr_mx1_sel1 => [:rdpr_mx1, :sel1]
  port :rdpr_mx1_sel2 => [:rdpr_mx1, :sel2]
  port :rdpr_mx1_sel3 => [:rdpr_mx1, :sel3]

  instance :rdpr_mx2, Mux4ds112, SIZE: 4
  port [:rdpr_mx2, :dout] => :rdpr_mx2_dout
  port :rdpr_mx2_in0 => [:rdpr_mx2, :in0]
  port :rdpr_mx2_in1 => [:rdpr_mx2, :in1]
  port :rdpr_mx2_in2 => [:rdpr_mx2, :in2]
  port :tlu_pil => [:rdpr_mx2, :in3]
  port :rdpr_mx2_onehot_sel => [:rdpr_mx2, :sel0]
  port :rdpr_mx2_sel1 => [:rdpr_mx2, :sel1]
  port :rdpr_mx2_sel2 => [:rdpr_mx2, :sel2]
  port :rdpr_mx2_sel3 => [:rdpr_mx2, :sel3]

  instance :rdpr_mx3, Mux3ds371, SIZE: 17
  port [:rdpr_mx3, :dout] => :rdpr_mx3_dout
  port :sftint_rdata => [:rdpr_mx3, :in0]
  port :rdpr_mx3_in1 => [:rdpr_mx3, :in1]
  port :rdpr_mx3_in2 => [:rdpr_mx3, :in2]
  port :rdpr_mx3_onehot_sel => [:rdpr_mx3, :sel0]
  port :rdpr_mx3_sel1 => [:rdpr_mx3, :sel1]
  port :rdpr_mx3_sel2 => [:rdpr_mx3, :sel2]

  instance :rdpr_mx4, Mux3ds303, SIZE: 48
  port [:rdpr_mx4, :dout] => :rdpr_mx4_dout
  port :rdpr_mx4_in0 => [:rdpr_mx4, :in0]
  port :rdpr_mx4_in1 => [:rdpr_mx4, :in1]
  port :tstate_rdata => [:rdpr_mx4, :in2]
  port :rdpr_mx4_onehot_sel => [:rdpr_mx4, :sel0]
  port :rdpr_mx4_sel1 => [:rdpr_mx4, :sel1]
  port :rdpr_mx4_sel2 => [:rdpr_mx4, :sel2]

  instance :rdpr_mx5, Mux4ds160, SIZE: 64
  port [:rdpr_mx5, :dout] => :rdpr_mx5_dout
  port :rdpr_mx5_in0 => [:rdpr_mx5, :in0]
  port :rdpr_mx5_in1 => [:rdpr_mx5, :in1]
  port :tlu_rdpr_mx1_out => [:rdpr_mx5, :in2]
  port :tlu_pib_rsr_data_e => [:rdpr_mx5, :in3]
  port :rdpr_mx5_onehot_sel => [:rdpr_mx5, :sel0]
  port :rdpr_mx5_sel1 => [:rdpr_mx5, :sel1]
  port :rdpr_mx5_sel2 => [:rdpr_mx5, :sel2]
  port :rdpr_mx5_sel3 => [:rdpr_mx5, :sel3]

  instance :rdpr_mx6, Mux4ds356, SIZE: 17
  port [:rdpr_mx6, :dout] => :rdpr_mx6_dout
  port :rdpr_mx6_in0 => [:rdpr_mx6, :in0]
  port :rdpr_mx6_in1 => [:rdpr_mx6, :in1]
  port :rdpr_mx6_in2 => [:rdpr_mx6, :in2]
  port :tlu_rdpr_mx3_out => [:rdpr_mx6, :in3]
  port :rdpr_mx6_onehot_sel => [:rdpr_mx6, :sel0]
  port :rdpr_mx6_sel1 => [:rdpr_mx6, :sel1]
  port :rdpr_mx6_sel2 => [:rdpr_mx6, :sel2]
  port :rdpr_mx6_sel3 => [:rdpr_mx6, :sel3]

  instance :rdpr_mx7, Mux4ds160, SIZE: 64
  port [:rdpr_mx7, :dout] => :rdpr_mx7_dout
  port :rdpr_mx7_in0 => [:rdpr_mx7, :in0]
  port :tlu_rdpr_mx5_out => [:rdpr_mx7, :in1]
  port :rdpr_mx7_in2 => [:rdpr_mx7, :in2]
  port :rdpr_mx7_in3 => [:rdpr_mx7, :in3]
  port :rdpr_mx7_sel0 => [:rdpr_mx7, :sel0]
  port :rdpr_mx7_sel1 => [:rdpr_mx7, :sel1]
  port :rdpr_mx7_sel2 => [:rdpr_mx7, :sel2]
  port :rdpr_mx7_sel3 => [:rdpr_mx7, :sel3]

  instance :dff_tlu_exu_rsr_data_m, DffS79, SIZE: 64
  port :tlu_exu_rsr_data_e => [:dff_tlu_exu_rsr_data_m, :din]
  port :clk => [:dff_tlu_exu_rsr_data_m, :clk]
  port [:dff_tlu_exu_rsr_data_m, :q] => :dff_tlu_exu_rsr_data_m_q
  port :se => [:dff_tlu_exu_rsr_data_m, :se]
  port :dff_tlu_exu_rsr_data_m_si => [:dff_tlu_exu_rsr_data_m, :si]

  behavior do
    local_rst <= tlu_rst
    se_l <= (~se)
    clk <= rclk
    trap_pc0 <= true_pc0[48..2]
    trap_pc1 <= true_pc1[48..2]
    trap_pc2 <= true_pc2[48..2]
    trap_pc3 <= true_pc3[48..2]
    trap_npc0 <= true_npc0[48..2]
    trap_npc1 <= true_npc1[48..2]
    trap_npc2 <= true_npc2[48..2]
    trap_npc3 <= true_npc3[48..2]
    trap_ccr0 <= exu_tlu_ccr0_w
    trap_ccr1 <= exu_tlu_ccr1_w
    trap_ccr2 <= exu_tlu_ccr2_w
    trap_ccr3 <= exu_tlu_ccr3_w
    trap_asi0 <= lsu_asi_reg0
    trap_asi1 <= lsu_asi_reg1
    trap_asi2 <= lsu_asi_reg2
    trap_asi3 <= lsu_asi_reg3
    tlu_asi_state_e <= asi_state_final_e
    trap_pstate0 <= cat(true_pstate0[9..8], lit(0, width: 2), true_pstate0[4..1])
    trap_pstate1 <= cat(true_pstate1[9..8], lit(0, width: 2), true_pstate1[4..1])
    trap_pstate2 <= cat(true_pstate2[9..8], lit(0, width: 2), true_pstate2[4..1])
    trap_pstate3 <= cat(true_pstate3[9..8], lit(0, width: 2), true_pstate3[4..1])
    wsr_data_w <= tlu_wsr_data_w[16..0]
    compose_tstate <= cat(
      wsr_data_w2[41..40], wsr_data_w2[39..32], wsr_data_w2[31..24], wsr_data_w2[17..16],
      lit(0, width: 2), wsr_data_w2[12..9], wsr_data_w2[2..0]
    )
    compose_htstate <= cat(wsr_data_w2[10], wsr_data_w2[5], wsr_data_w2[2], wsr_data_w2[0])
    sftint_set_din <= (wsr_data_w | sftint)
    sftint_clr_din <= ((~wsr_data_w) & sftint)
    sftint_wr_din <= wsr_data_w
    tlu_tick_incr_din <= cat(lit(0, width: 1), true_tick)
    tick_match <= (tickcmp_data == true_tick)
    stick_match <= (stickcmp_data == true_tick)
    tlu_htick_match <= (htickcmp_data == true_tick)
    tlu_rstvaddr_base <= mux(fast_boot, lit(16, width: 34), lit(0x3ffffc000, width: 34))
    tlu_partial_trap_pc_w1 <= partial_trap_pc_w2
    tlu_restore_pc_w1 <= restore_pc_w2
    tlu_restore_npc_w1 <= restore_npc_w2
    sscan_data_test0 <= cat(
      cat(true_hpstate0_2_2, dffe_hpstate0_priv_q, true_hpstate0_0_0), true_pstate0[2],
      true_pstate0[1], true_pc0[47..2]
    )
    sscan_data_test1 <= cat(
      cat(true_hpstate1_2_2, dffe_hpstate1_priv_q, true_hpstate1_0_0), true_pstate1[2],
      true_pstate1[1], true_pc1[47..2]
    )
    sscan_data_test2 <= cat(
      cat(true_hpstate2_2_2, dffe_hpstate2_priv_q, true_hpstate2_0_0), true_pstate2[2],
      true_pstate2[1], true_pc2[47..2]
    )
    sscan_data_test3 <= cat(
      cat(true_hpstate3_2_2, dffe_hpstate3_priv_q, true_hpstate3_0_0), true_pstate3[2],
      true_pstate3[1], true_pc3[47..2]
    )
    sscan_tid_sel <= ctu_sscan_tid
    tlu_sscan_test_data <= tdp_sscan_test_data
    pstate_priv_set <= ((tlu_select_tba_w2 | local_rst) | tlu_select_redmode)
    ntrap_pstate0 <= cat(
      tlu_select_cle_0_0, tlu_select_tle_0_0, lit(1, width: 1), lit(0, width: 1),
      pstate_priv_thrd_set_0_0, lit(0, width: 1)
    )
    ntrap_pstate1 <= cat(
      tlu_select_cle_1_1, tlu_select_tle_1_1, lit(1, width: 1), lit(0, width: 1),
      pstate_priv_thrd_set_1_1, lit(0, width: 1)
    )
    ntrap_pstate2 <= cat(
      tlu_select_cle_2_2, tlu_select_tle_2_2, lit(1, width: 1), lit(0, width: 1),
      pstate_priv_thrd_set_2_2, lit(0, width: 1)
    )
    ntrap_pstate3 <= cat(
      tlu_select_cle_3_3, tlu_select_tle_3_3, lit(1, width: 1), lit(0, width: 1),
      pstate_priv_thrd_set_3_3, lit(0, width: 1)
    )
    hpstate_redmode <= (local_rst | ((~local_rst) & tlu_select_redmode))
    wsr_data_hpstate_w2 <= cat(wsr_data_w2[10], wsr_data_w2[11], wsr_data_w2[5], wsr_data_w2[2], wsr_data_w2[0])
    wsr_data_pstate_w2 <= cat(wsr_data_w2[9..8], wsr_data_w2[4..1])
    tlu_pstate_nt_sel0 <= (~(tlu_pstate_din_sel0[0] | tlu_pstate_wsr_sel0))
    tlu_pstate_wsr_sel0 <= (tlu_pstate_din_sel0[1] | ((~(dffr_true_hpst0_enb_ibe_q[0] & wsr_data_w2[11])) & tlu_hpstate_din_sel0[1]))
    true_pstate0 <= cat(
      lit(0, width: 2), dff_restore_pstate0_w3_q[4..3], lit(0, width: 2), lit(0, width: 1),
      cat(dff_restore_pstate0_w3_q[2..1], dffe_pstate0_priv_q, restore_pstate0_w3_0_0),
      lit(0, width: 1)
    )
    dnrtry_hpstate0_w2 <= cat(
      tsa_dnrtry_hpstate_w2[3], dffr_true_hpst0_enb_ibe_q[0], tsa_dnrtry_hpstate_w2[2],
      mx_hpstate_dnrtry_priv_w2_0_dout, tsa_dnrtry_hpstate_w2[0]
    )
    hpstate_priv_set <= ((~tlu_select_tba_w2) | tlu_select_redmode)
    hntrap_hpstate0_w2 <= cat(
      hpstate_ibe_set_0_0, hpstate_enb_set_0_0, hpstate_redmode, hpstate_priv_set,
      hpstate_tlz_set_0_0
    )
    tlu_hpstate_hnt_sel0 <= (~(tlu_hpstate_din_sel0[0] | tlu_hpstate_wsr_sel0))
    tlu_hpstate_wsr_sel0 <= (tlu_hpstate_din_sel0[1] | ((~dffr_true_hpst0_enb_ibe_q[0]) & tlu_pstate_din_sel0[1]))
    tlu_pstate_nt_sel1 <= (~(tlu_pstate_din_sel1[0] | tlu_pstate_wsr_sel1))
    tlu_pstate_wsr_sel1 <= (tlu_pstate_din_sel1[1] | ((~(dffr_true_hpst1_enb_ibe_q[0] & wsr_data_w2[11])) & tlu_hpstate_din_sel1[1]))
    dnrtry_hpstate1_w2 <= cat(
      tsa_dnrtry_hpstate_w2[3], dffr_true_hpst1_enb_ibe_q[0], tsa_dnrtry_hpstate_w2[2],
      mx_hpstate_dnrtry_priv_w2_1_dout, tsa_dnrtry_hpstate_w2[0]
    )
    true_pstate1 <= cat(
      lit(0, width: 2), dff_restore_pstate1_w3_q[4..3], lit(0, width: 2), lit(0, width: 1),
      cat(dff_restore_pstate1_w3_q[2..1], dffe_pstate1_priv_q, restore_pstate1_w3_0_0),
      lit(0, width: 1)
    )
    hntrap_hpstate1_w2 <= cat(
      hpstate_ibe_set_1_1, hpstate_enb_set_1_1, hpstate_redmode, hpstate_priv_set,
      hpstate_tlz_set_1_1
    )
    tlu_hpstate_hnt_sel1 <= (~(tlu_hpstate_din_sel1[0] | tlu_hpstate_wsr_sel1))
    tlu_hpstate_wsr_sel1 <= (tlu_hpstate_din_sel1[1] | ((~dffr_true_hpst1_enb_ibe_q[0]) & tlu_pstate_din_sel1[1]))
    tlu_pstate_nt_sel2 <= (~(tlu_pstate_din_sel2[0] | tlu_pstate_wsr_sel2))
    tlu_pstate_wsr_sel2 <= (tlu_pstate_din_sel2[1] | ((~(dffr_true_hpst2_enb_ibe_q[0] & wsr_data_w2[11])) & tlu_hpstate_din_sel2[1]))
    true_pstate2 <= cat(
      lit(0, width: 2), dff_restore_pstate2_w3_q[4..3], lit(0, width: 2), lit(0, width: 1),
      cat(dff_restore_pstate2_w3_q[2..1], dffe_pstate2_priv_q, restore_pstate2_w3_0_0),
      lit(0, width: 1)
    )
    dnrtry_hpstate2_w2 <= cat(
      tsa_dnrtry_hpstate_w2[3], dffr_true_hpst2_enb_ibe_q[0], tsa_dnrtry_hpstate_w2[2],
      mx_hpstate_dnrtry_priv_w2_2_dout, tsa_dnrtry_hpstate_w2[0]
    )
    hntrap_hpstate2_w2 <= cat(
      hpstate_ibe_set_2_2, hpstate_enb_set_2_2, hpstate_redmode, hpstate_priv_set,
      hpstate_tlz_set_2_2
    )
    tlu_hpstate_hnt_sel2 <= (~(tlu_hpstate_din_sel2[0] | tlu_hpstate_wsr_sel2))
    tlu_hpstate_wsr_sel2 <= (tlu_hpstate_din_sel2[1] | ((~dffr_true_hpst2_enb_ibe_q[0]) & tlu_pstate_din_sel2[1]))
    tlu_pstate_nt_sel3 <= (~(tlu_pstate_din_sel3[0] | tlu_pstate_wsr_sel3))
    tlu_pstate_wsr_sel3 <= (tlu_pstate_din_sel3[1] | ((~(dffr_true_hpst3_enb_ibe_q[0] & wsr_data_w2[11])) & tlu_hpstate_din_sel3[1]))
    true_pstate3 <= cat(
      lit(0, width: 2), dff_restore_pstate3_w3_q[4..3], lit(0, width: 2), lit(0, width: 1),
      cat(dff_restore_pstate3_w3_q[2..1], dffe_pstate3_priv_q, restore_pstate3_w3_0_0),
      lit(0, width: 1)
    )
    dnrtry_hpstate3_w2 <= cat(
      tsa_dnrtry_hpstate_w2[3], dffr_true_hpst3_enb_ibe_q[0], tsa_dnrtry_hpstate_w2[2],
      mx_hpstate_dnrtry_priv_w2_3_dout, tsa_dnrtry_hpstate_w2[0]
    )
    hntrap_hpstate3_w2 <= cat(
      hpstate_ibe_set_3_3, hpstate_enb_set_3_3, hpstate_redmode, hpstate_priv_set,
      hpstate_tlz_set_3_3
    )
    tlu_hpstate_hnt_sel3 <= (~(tlu_hpstate_din_sel3[0] | tlu_hpstate_wsr_sel3))
    tlu_hpstate_wsr_sel3 <= (tlu_hpstate_din_sel3[1] | ((~dffr_true_hpst3_enb_ibe_q[0]) & tlu_pstate_din_sel3[1]))
    tstate_dummy_zero <= (tsa_rdata[17..16] & lit(0, width: 2))
    rdpr_mx1_onehot_sel <= (~reduce_or(tlu_rdpr_mx1_sel))
    rdpr_mx2_onehot_sel <= (~reduce_or(tlu_rdpr_mx2_sel))
    rdpr_mx3_onehot_sel <= (~reduce_or(tlu_rdpr_mx3_sel))
    rdpr_mx4_onehot_sel <= (~reduce_or(tlu_rdpr_mx4_sel))
    rdpr_mx5_onehot_sel <= (~reduce_or(tlu_rdpr_mx5_sel))
    rdpr_mx6_onehot_sel <= (~reduce_or(tlu_rdpr_mx6_sel))
    tlu_exu_rsr_data_e <= tlu_rdpr_mx7_out
    tlu_cwp0 <= dff_tlu_cwp0_q
    dff_tlu_cwp0_si <= lit(0, width: 3)
    tlu_cwp1 <= dff_tlu_cwp1_q
    dff_tlu_cwp1_si <= lit(0, width: 3)
    tlu_cwp2 <= dff_tlu_cwp2_q
    dff_tlu_cwp2_si <= lit(0, width: 3)
    tlu_cwp3 <= dff_tlu_cwp3_q
    dff_tlu_cwp3_si <= lit(0, width: 3)
    dffe_trap_cwp0_en <= tlu_trap_cwp_en[0]
    trap_cwp0 <= dffe_trap_cwp0_q
    dffe_trap_cwp0_si <= lit(0, width: 3)
    dffe_trap_cwp1_en <= tlu_trap_cwp_en[1]
    trap_cwp1 <= dffe_trap_cwp1_q
    dffe_trap_cwp1_si <= lit(0, width: 3)
    dffe_trap_cwp2_en <= tlu_trap_cwp_en[2]
    trap_cwp2 <= dffe_trap_cwp2_q
    dffe_trap_cwp2_si <= lit(0, width: 3)
    dffe_trap_cwp3_en <= tlu_trap_cwp_en[3]
    trap_cwp3 <= dffe_trap_cwp3_q
    dffe_trap_cwp3_si <= lit(0, width: 3)
    imm_asi_e <= dff_imm_asi_e_q
    dff_imm_asi_e_si <= lit(0, width: 8)
    dffr_imm_asi_vld_e_si <= lit(0, width: 1)
    asi_state_reg_e <= mx_tlu_asi_state_e_dout
    mx_tlu_asi_state_e_sel0 <= tlu_thrd_rsel_e[0]
    mx_tlu_asi_state_e_sel1 <= tlu_thrd_rsel_e[1]
    mx_tlu_asi_state_e_sel2 <= tlu_thrd_rsel_e[2]
    mx_tlu_asi_state_e_sel3 <= tlu_thrd_rsel_e[3]
    asi_state_final_e <= mx_asi_state_final_e_dout
    mx_asi_state_final_e_sel1 <= (~imm_asi_vld_e)
    trap_tsa_wdata <= tsawdsel_dout
    tsawdsel_sel0 <= tlu_thrd_wsel_w2[0]
    tsawdsel_sel1 <= tlu_thrd_wsel_w2[1]
    tsawdsel_sel2 <= tlu_thrd_wsel_w2[2]
    tsawdsel_sel3 <= tlu_thrd_wsel_w2[3]
    dff_wsr_data_w2_din <= tlu_wsr_data_w[47..0]
    wsr_data_w2 <= dff_wsr_data_w2_q
    dff_wsr_data_w2_si <= lit(0, width: 48)
    tsa_wdata <= tsawdata_sel_dout
    tsawdata_sel_sel0 <= (~tlu_wr_tsa_inst_w2)
    sftint <= mx_sftint_dout
    mx_sftint_sel0 <= tlu_sftint_mx_sel[0]
    mx_sftint_sel1 <= tlu_sftint_mx_sel[1]
    mx_sftint_sel2 <= tlu_sftint_mx_sel[2]
    mx_sftint_sel3 <= tlu_sftint_mx_sel[3]
    sftint_din <= mx_sftint_din_dout
    mx_sftint_din_sel0 <= sftin_din_mxsel_0_0
    mx_sftint_din_sel1 <= sftin_din_mxsel_1_1
    mx_sftint_din_sel2 <= sftin_din_mxsel_2_2
    mx_sftint_din_sel3 <= sftin_din_mxsel_3_3
    clkbf_st0_enb_l <= tlu_sftint_en_l_g[0]
    clkbf_st1_enb_l <= tlu_sftint_en_l_g[1]
    clkbf_st2_enb_l <= tlu_sftint_en_l_g[2]
    clkbf_st3_enb_l <= tlu_sftint_en_l_g[3]
    dffr_sftint0_din <= sftint_din[14..1]
    dffr_sftint0_si <= lit(0, width: 14)
    dffre_sftint0_b0_din <= sftint_b0_din_0_0
    dffre_sftint0_b0_en <= sftint_b0_en_0_0
    dffre_sftint0_b0_si <= lit(0, width: 1)
    dffre_sftint0_b15_din <= sftint_b15_din_0_0
    dffre_sftint0_b15_en <= sftint_b15_en_0_0
    dffre_sftint0_b15_si <= lit(0, width: 1)
    dffre_sftint0_b16_din <= sftint_b16_din_0_0
    dffre_sftint0_b16_en <= sftint_b16_en_0_0
    dffre_sftint0_b16_si <= lit(0, width: 1)
    sftint1ff_din <= sftint_din[14..1]
    sftint1ff_si <= lit(0, width: 14)
    dffre_sftint1_b0_din <= sftint_b0_din_1_1
    dffre_sftint1_b0_en <= sftint_b0_en_1_1
    dffre_sftint1_b0_si <= lit(0, width: 1)
    dffre_sftint1_b15_din <= sftint_b15_din_1_1
    dffre_sftint1_b15_en <= sftint_b15_en_1_1
    dffre_sftint1_b15_si <= lit(0, width: 1)
    dffre_sftint1_b16_din <= sftint_b16_din_1_1
    dffre_sftint1_b16_en <= sftint_b16_en_1_1
    dffre_sftint1_b16_si <= lit(0, width: 1)
    sftint2ff_din <= sftint_din[14..1]
    sftint2ff_si <= lit(0, width: 14)
    dffre_sftint2_b0_din <= sftint_b0_din_2_2
    dffre_sftint2_b0_en <= sftint_b0_en_2_2
    dffre_sftint2_b0_si <= lit(0, width: 1)
    dffre_sftint2_b15_din <= sftint_b15_din_2_2
    dffre_sftint2_b15_en <= sftint_b15_en_2_2
    dffre_sftint2_b15_si <= lit(0, width: 1)
    dffre_sftint2_b16_din <= sftint_b16_din_2_2
    dffre_sftint2_b16_en <= sftint_b16_en_2_2
    dffre_sftint2_b16_si <= lit(0, width: 1)
    sftint3ff_din <= sftint_din[14..1]
    sftint3ff_si <= lit(0, width: 14)
    dffre_sftint3_b0_din <= sftint_b0_din_3_3
    dffre_sftint3_b0_en <= sftint_b0_en_3_3
    dffre_sftint3_b0_si <= lit(0, width: 1)
    dffre_sftint3_b15_din <= sftint_b15_din_3_3
    dffre_sftint3_b15_en <= sftint_b15_en_3_3
    dffre_sftint3_b15_si <= lit(0, width: 1)
    dffre_sftint3_b16_din <= sftint_b16_din_3_3
    dffre_sftint3_b16_en <= sftint_b16_en_3_3
    dffre_sftint3_b16_si <= lit(0, width: 1)
    sftint_penc_din <= mx_sftint_penc_din_dout
    mx_sftint_penc_din_in0 <= cat(dffre_sftint0_b15_q, sftint_lvl14_0_0, dffr_sftint0_q[12..0])
    mx_sftint_penc_din_in1 <= cat(dffre_sftint1_b15_q, sftint_lvl14_1_1, sftint1ff_q[12..0])
    mx_sftint_penc_din_in2 <= cat(dffre_sftint2_b15_q, sftint_lvl14_2_2, sftint2ff_q[12..0])
    mx_sftint_penc_din_in3 <= cat(dffre_sftint3_b15_q, sftint_lvl14_3_3, sftint3ff_q[12..0])
    mx_sftint_penc_din_sel0 <= tlu_sftint_penc_sel[0]
    mx_sftint_penc_din_sel1 <= tlu_sftint_penc_sel[1]
    mx_sftint_penc_din_sel2 <= tlu_sftint_penc_sel[2]
    mx_sftint_penc_din_sel3 <= tlu_sftint_penc_sel[3]
    tlu_sftint_id <= prencoder16_dout
    sftint_rdata <= sftint_mx_rsel_dout
    sftint_mx_rsel_sel0 <= tlu_thrd_rsel_e[0]
    sftint_mx_rsel_sel1 <= tlu_thrd_rsel_e[1]
    sftint_mx_rsel_sel2 <= tlu_thrd_rsel_e[2]
    sftint_mx_rsel_sel3 <= tlu_thrd_rsel_e[3]
    clkbf_tba0_enb_l <= tlu_tba_en_l[0]
    clkbf_tba1_enb_l <= tlu_tba_en_l[1]
    clkbf_tba2_enb_l <= tlu_tba_en_l[2]
    clkbf_tba3_enb_l <= tlu_tba_en_l[3]
    tba0_din <= tlu_wsr_data_w[47..15]
    true_tba0 <= tba0_q
    tba0_si <= lit(0, width: 33)
    tba1_din <= tlu_wsr_data_w[47..15]
    true_tba1 <= tba1_q
    tba1_si <= lit(0, width: 33)
    tba2_din <= tlu_wsr_data_w[47..15]
    true_tba2 <= tba2_q
    tba2_si <= lit(0, width: 33)
    tba3_din <= tlu_wsr_data_w[47..15]
    true_tba3 <= tba3_q
    tba3_si <= lit(0, width: 33)
    tba_data <= mux_tba_data_dout
    mux_tba_data_sel0 <= tlu_thrd_wsel_w2[0]
    mux_tba_data_sel1 <= tlu_thrd_wsel_w2[1]
    mux_tba_data_sel2 <= tlu_thrd_wsel_w2[2]
    mux_tba_data_sel3 <= tlu_thrd_wsel_w2[3]
    tba_rdata <= tba_mx_rsel_dout
    tba_mx_rsel_sel0 <= tlu_thrd_rsel_e[0]
    tba_mx_rsel_sel1 <= tlu_thrd_rsel_e[1]
    tba_mx_rsel_sel2 <= tlu_thrd_rsel_e[2]
    tba_mx_rsel_sel3 <= tlu_thrd_rsel_e[3]
    clkbf_htba0_enb_l <= tlu_htba_en_l[0]
    clkbf_htba1_enb_l <= tlu_htba_en_l[1]
    clkbf_htba2_enb_l <= tlu_htba_en_l[2]
    clkbf_htba3_enb_l <= tlu_htba_en_l[3]
    dff_true_htba0_din <= tlu_wsr_data_w[47..14]
    true_htba0 <= dff_true_htba0_q
    dff_true_htba0_si <= lit(0, width: 34)
    dff_true_htba1_din <= tlu_wsr_data_w[47..14]
    true_htba1 <= dff_true_htba1_q
    dff_true_htba1_si <= lit(0, width: 34)
    dff_true_htba2_din <= tlu_wsr_data_w[47..14]
    true_htba2 <= dff_true_htba2_q
    dff_true_htba2_si <= lit(0, width: 34)
    dff_true_htba3_din <= tlu_wsr_data_w[47..14]
    true_htba3 <= dff_true_htba3_q
    dff_true_htba3_si <= lit(0, width: 34)
    htba_rdata <= mux_htba_rdata_dout
    mux_htba_rdata_sel0 <= tlu_thrd_rsel_e[0]
    mux_htba_rdata_sel1 <= tlu_thrd_rsel_e[1]
    mux_htba_rdata_sel2 <= tlu_thrd_rsel_e[2]
    mux_htba_rdata_sel3 <= tlu_thrd_rsel_e[3]
    htba_data <= mux_htba_data_dout
    mux_htba_data_sel0 <= tlu_thrd_wsel_w2[0]
    mux_htba_data_sel1 <= tlu_thrd_wsel_w2[1]
    mux_htba_data_sel2 <= tlu_thrd_wsel_w2[2]
    mux_htba_data_sel3 <= tlu_thrd_wsel_w2[3]
    tick_din <= tick_sel_dout
    tick_sel_in0 <= tlu_wsr_data_w[62..2]
    tick_sel_sel0 <= (~tlu_tick_en_l)
    true_tick <= tick0123_q
    tick0123_si <= lit(0, width: 61)
    clkbf_tcmp0_enb_l <= tlu_tickcmp_en_l[0]
    clkbf_tcmp1_enb_l <= tlu_tickcmp_en_l[1]
    clkbf_tcmp2_enb_l <= tlu_tickcmp_en_l[2]
    clkbf_tcmp3_enb_l <= tlu_tickcmp_en_l[3]
    dffe_tickcmp_intdis0_din <= tickcmp_intdis_din_0_0
    dffe_tickcmp_intdis0_en <= tickcmp_intdis_en_0_0
    dffe_tickcmp_intdis0_si <= lit(0, width: 1)
    tickcmp0_din <= tlu_wsr_data_w[62..0]
    tickcmp0_si <= lit(0, width: 63)
    dffe_tickcmp_intdis1_din <= tickcmp_intdis_din_1_1
    dffe_tickcmp_intdis1_en <= tickcmp_intdis_en_1_1
    dffe_tickcmp_intdis1_si <= lit(0, width: 1)
    tickcmp1_din <= tlu_wsr_data_w[62..0]
    tickcmp1_si <= lit(0, width: 63)
    dffe_tickcmp_intdis2_din <= tickcmp_intdis_din_2_2
    dffe_tickcmp_intdis2_en <= tickcmp_intdis_en_2_2
    dffe_tickcmp_intdis2_si <= lit(0, width: 1)
    tickcmp2_din <= tlu_wsr_data_w[62..0]
    tickcmp2_si <= lit(0, width: 63)
    dffe_tickcmp_intdis3_din <= tickcmp_intdis_din_3_3
    dffe_tickcmp_intdis3_en <= tickcmp_intdis_en_3_3
    dffe_tickcmp_intdis3_si <= lit(0, width: 1)
    tickcmp3_din <= tlu_wsr_data_w[62..0]
    tickcmp3_si <= lit(0, width: 63)
    tickcmp_data <= tcmp_mx_sel_dout
    tcmp_mx_sel_in0 <= tickcmp0_q[62..2]
    tcmp_mx_sel_in1 <= tickcmp1_q[62..2]
    tcmp_mx_sel_in2 <= tickcmp2_q[62..2]
    tcmp_mx_sel_in3 <= tickcmp3_q[62..2]
    tcmp_mx_sel_sel0 <= tlu_tickcmp_sel[0]
    tcmp_mx_sel_sel1 <= tlu_tickcmp_sel[1]
    tcmp_mx_sel_sel2 <= tlu_tickcmp_sel[2]
    tcmp_mx_sel_sel3 <= tlu_tickcmp_sel[3]
    tickcmp_rdata <= tcmp_mx_rsel_dout
    tcmp_mx_rsel_sel0 <= tlu_thrd_rsel_e[0]
    tcmp_mx_rsel_sel1 <= tlu_thrd_rsel_e[1]
    tcmp_mx_rsel_sel2 <= tlu_thrd_rsel_e[2]
    tcmp_mx_rsel_sel3 <= tlu_thrd_rsel_e[3]
    clkbf_stcmp0_enb_l <= tlu_stickcmp_en_l[0]
    clkbf_stcmp1_enb_l <= tlu_stickcmp_en_l[1]
    clkbf_stcmp2_enb_l <= tlu_stickcmp_en_l[2]
    clkbf_stcmp3_enb_l <= tlu_stickcmp_en_l[3]
    dffe_stickcmp_intdis0_din <= stickcmp_intdis_din_0_0
    dffe_stickcmp_intdis0_en <= stickcmp_intdis_en_0_0
    dffe_stickcmp_intdis0_si <= lit(0, width: 1)
    stickcmp0_din <= tlu_wsr_data_w[62..0]
    stickcmp0_si <= lit(0, width: 63)
    dffe_stickcmp_intdis1_din <= stickcmp_intdis_din_1_1
    dffe_stickcmp_intdis1_en <= stickcmp_intdis_en_1_1
    dffe_stickcmp_intdis1_si <= lit(0, width: 1)
    stickcmp1_din <= tlu_wsr_data_w[62..0]
    stickcmp1_si <= lit(0, width: 63)
    dffe_stickcmp_intdis2_din <= stickcmp_intdis_din_2_2
    dffe_stickcmp_intdis2_en <= stickcmp_intdis_en_2_2
    dffe_stickcmp_intdis2_si <= lit(0, width: 1)
    stickcmp2_din <= tlu_wsr_data_w[62..0]
    stickcmp2_si <= lit(0, width: 63)
    dffe_stickcmp_intdis3_din <= stickcmp_intdis_din_3_3
    dffe_stickcmp_intdis3_en <= stickcmp_intdis_en_3_3
    dffe_stickcmp_intdis3_si <= lit(0, width: 1)
    stickcmp3_din <= tlu_wsr_data_w[62..0]
    stickcmp3_si <= lit(0, width: 63)
    stickcmp_data <= mux_stickcmp_data_dout
    mux_stickcmp_data_in0 <= stickcmp0_q[62..2]
    mux_stickcmp_data_in1 <= stickcmp1_q[62..2]
    mux_stickcmp_data_in2 <= stickcmp2_q[62..2]
    mux_stickcmp_data_in3 <= stickcmp3_q[62..2]
    mux_stickcmp_data_sel0 <= tlu_tickcmp_sel[0]
    mux_stickcmp_data_sel1 <= tlu_tickcmp_sel[1]
    mux_stickcmp_data_sel2 <= tlu_tickcmp_sel[2]
    mux_stickcmp_data_sel3 <= tlu_tickcmp_sel[3]
    stickcmp_rdata <= mux_stickcmp_rdata_dout
    mux_stickcmp_rdata_sel0 <= tlu_thrd_rsel_e[0]
    mux_stickcmp_rdata_sel1 <= tlu_thrd_rsel_e[1]
    mux_stickcmp_rdata_sel2 <= tlu_thrd_rsel_e[2]
    mux_stickcmp_rdata_sel3 <= tlu_thrd_rsel_e[3]
    clkbf_htcmp0_enb_l <= tlu_htickcmp_en_l[0]
    clkbf_htcmp1_enb_l <= tlu_htickcmp_en_l[1]
    clkbf_htcmp2_enb_l <= tlu_htickcmp_en_l[2]
    clkbf_htcmp3_enb_l <= tlu_htickcmp_en_l[3]
    htickcmp0_din <= tlu_wsr_data_w[62..0]
    true_htickcmp0 <= htickcmp0_q
    htickcmp0_si <= lit(0, width: 63)
    htickcmp1_din <= tlu_wsr_data_w[62..0]
    true_htickcmp1 <= htickcmp1_q
    htickcmp1_si <= lit(0, width: 63)
    htickcmp2_din <= tlu_wsr_data_w[62..0]
    true_htickcmp2 <= htickcmp2_q
    htickcmp2_si <= lit(0, width: 63)
    htickcmp3_din <= tlu_wsr_data_w[62..0]
    true_htickcmp3 <= htickcmp3_q
    htickcmp3_si <= lit(0, width: 63)
    htickcmp_data <= mux_htickcmp_data_dout
    mux_htickcmp_data_in0 <= true_htickcmp0[62..2]
    mux_htickcmp_data_in1 <= true_htickcmp1[62..2]
    mux_htickcmp_data_in2 <= true_htickcmp2[62..2]
    mux_htickcmp_data_in3 <= true_htickcmp3[62..2]
    mux_htickcmp_data_sel0 <= tlu_tickcmp_sel[0]
    mux_htickcmp_data_sel1 <= tlu_tickcmp_sel[1]
    mux_htickcmp_data_sel2 <= tlu_tickcmp_sel[2]
    mux_htickcmp_data_sel3 <= tlu_tickcmp_sel[3]
    htickcmp_rdata <= mux_htickcmp_rdata_dout
    mux_htickcmp_rdata_sel0 <= tlu_thrd_rsel_e[0]
    mux_htickcmp_rdata_sel1 <= tlu_thrd_rsel_e[1]
    mux_htickcmp_rdata_sel2 <= tlu_thrd_rsel_e[2]
    mux_htickcmp_rdata_sel3 <= tlu_thrd_rsel_e[3]
    clkbf_hintp0_enb_l <= tlu_hintp_en_l_g_0_0
    clkbf_hintp1_enb_l <= tlu_hintp_en_l_g_1_1
    clkbf_hintp2_enb_l <= tlu_hintp_en_l_g_2_2
    clkbf_hintp3_enb_l <= tlu_hintp_en_l_g_3_3
    mx_hintp_din_0_in0 <= tlu_set_hintp_g_0_0
    mx_hintp_din_0_in1 <= wsr_data_w[0]
    mx_hintp_din_0_sel0 <= tlu_set_hintp_g_0_0
    mx_hintp_din_0_sel1 <= (~tlu_set_hintp_g_0_0)
    dffr_hintp0_din <= mx_hintp_din_0_dout
    dffr_hintp0_si <= lit(0, width: 1)
    mx_hintp_din_1_in0 <= tlu_set_hintp_g_1_1
    mx_hintp_din_1_in1 <= wsr_data_w[0]
    mx_hintp_din_1_sel0 <= tlu_set_hintp_g_1_1
    mx_hintp_din_1_sel1 <= (~tlu_set_hintp_g_1_1)
    dffr_hintp1_din <= mx_hintp_din_1_dout
    dffr_hintp1_si <= lit(0, width: 1)
    mx_hintp_din_2_in0 <= tlu_set_hintp_g_2_2
    mx_hintp_din_2_in1 <= wsr_data_w[0]
    mx_hintp_din_2_sel0 <= tlu_set_hintp_g_2_2
    mx_hintp_din_2_sel1 <= (~tlu_set_hintp_g_2_2)
    dffr_hintp2_din <= mx_hintp_din_2_dout
    dffr_hintp2_si <= lit(0, width: 1)
    mx_hintp_din_3_in0 <= tlu_set_hintp_g_3_3
    mx_hintp_din_3_in1 <= wsr_data_w[0]
    mx_hintp_din_3_sel0 <= tlu_set_hintp_g_3_3
    mx_hintp_din_3_sel1 <= (~tlu_set_hintp_g_3_3)
    dffr_hintp3_din <= mx_hintp_din_3_dout
    dffr_hintp3_si <= lit(0, width: 1)
    dff_dnrtry_pstate_m_din <= cat(tsa_rdata[19..18], tsa_rdata[15..12])
    dnrtry_pstate_m <= dff_dnrtry_pstate_m_q
    dff_dnrtry_pstate_m_si <= lit(0, width: 6)
    dnrtry_pstate_g <= dff_pstate_g_q
    dff_pstate_g_si <= lit(0, width: 6)
    dnrtry_pstate_w2 <= dff_pstate_w2_q
    dff_pstate_w2_si <= lit(0, width: 6)
    dff_tsa_dnrtry_hpstate_m_din <= tsa_rdata[133..130]
    tsa_dnrtry_hpstate_m <= dff_tsa_dnrtry_hpstate_m_q
    dff_tsa_dnrtry_hpstate_m_si <= lit(0, width: 4)
    tsa_dnrtry_hpstate_g <= dff_tsa_dnrtry_hpstate_g_q
    dff_tsa_dnrtry_hpstate_g_si <= lit(0, width: 4)
    tsa_dnrtry_hpstate_w2 <= dff_tsa_dnrtry_hpstate_w2_q
    dff_tsa_dnrtry_hpstate_w2_si <= lit(0, width: 4)
    dff_dnrtry_global_m_din <= tsa_rdata[37..36]
    dnrtry_global_m <= dff_dnrtry_global_m_q
    dff_dnrtry_global_m_si <= lit(0, width: 2)
    tlu_dnrtry_global_g <= dff_global_g_q
    dff_global_g_si <= lit(0, width: 2)
    clkbf_pc0_enb_l <= tlu_update_pc_l_w[0]
    clkbf_pc1_enb_l <= tlu_update_pc_l_w[1]
    clkbf_pc2_enb_l <= tlu_update_pc_l_w[2]
    clkbf_pc3_enb_l <= tlu_update_pc_l_w[3]
    true_pc0 <= pc0_true_q
    pc0_true_si <= lit(0, width: 49)
    true_npc0 <= npc0_true_q
    npc0_true_si <= lit(0, width: 49)
    true_pc1 <= pc1_true_q
    pc1_true_si <= lit(0, width: 49)
    true_npc1 <= npc1_true_q
    npc1_true_si <= lit(0, width: 49)
    true_pc2 <= pc2_true_q
    pc2_true_si <= lit(0, width: 49)
    true_npc2 <= npc2_true_q
    npc2_true_si <= lit(0, width: 49)
    true_pc3 <= pc3_true_q
    pc3_true_si <= lit(0, width: 49)
    true_npc3 <= npc3_true_q
    npc3_true_si <= lit(0, width: 49)
    mux_pc_bit15_sel_in1 <= htba_data[0]
    mux_pc_bit15_sel_sel0 <= (~tlu_trap_hpstate_enb)
    partial_trap_pc_w2 <= nrmlpc_sel_w2_dout
    nrmlpc_sel_w2_in1 <= cat(tba_data, tlu_tl_gt_0_w2)
    nrmlpc_sel_w2_in2 <= cat(htba_data[33..1], pc_bit15_sel)
    nrmlpc_sel_w2_sel0 <= tlu_pc_mxsel_w2[0]
    nrmlpc_sel_w2_sel1 <= tlu_pc_mxsel_w2[1]
    nrmlpc_sel_w2_sel2 <= tlu_pc_mxsel_w2[2]
    restore_npc_w2 <= trprsel_dout[48..0]
    restore_pc_w2 <= trprsel_dout[97..49]
    trprsel_in0 <= cat(true_pc0, true_npc0)
    trprsel_in1 <= cat(true_pc1, true_npc1)
    trprsel_in2 <= cat(true_pc2, true_npc2)
    trprsel_in3 <= cat(true_pc3, true_npc3)
    trprsel_sel0 <= tlu_thrd_wsel_w2[0]
    trprsel_sel1 <= tlu_thrd_wsel_w2[1]
    trprsel_sel2 <= tlu_thrd_wsel_w2[2]
    trprsel_sel3 <= tlu_thrd_wsel_w2[3]
    tdp_sscan_test_data <= mx_sscan_test_data_dout
    mx_sscan_test_data_sel0 <= sscan_tid_sel[0]
    mx_sscan_test_data_sel1 <= sscan_tid_sel[1]
    mx_sscan_test_data_sel2 <= sscan_tid_sel[2]
    mx_sscan_test_data_sel3 <= sscan_tid_sel[3]
    clkbf_ps0_enb_l <= tlu_update_pstate_l_w2[0]
    clkbf_ps1_enb_l <= tlu_update_pstate_l_w2[1]
    clkbf_ps2_enb_l <= tlu_update_pstate_l_w2[2]
    clkbf_ps3_enb_l <= tlu_update_pstate_l_w2[3]
    clkbf_hps0_enb_l <= tlu_update_hpstate_l_w2[0]
    clkbf_hps1_enb_l <= tlu_update_hpstate_l_w2[1]
    clkbf_hps2_enb_l <= tlu_update_hpstate_l_w2[2]
    clkbf_hps3_enb_l <= tlu_update_hpstate_l_w2[3]
    restore_pstate0 <= mux_restore_pstate0_dout
    mux_restore_pstate0_sel0 <= tlu_pstate_din_sel0[0]
    dff_restore_pstate0_w3_din <= cat(restore_pstate0[5..2], restore_pstate0[0])
    dff_restore_pstate0_w3_si <= lit(0, width: 5)
    dffe_pstate0_priv_din <= restore_pstate0[1]
    dffe_pstate0_priv_en <= pstate_priv_update_w2_0_0
    dffe_pstate0_priv_si <= lit(0, width: 1)
    mx_hpstate_dnrtry_priv_w2_0_in0 <= tsa_dnrtry_hpstate_w2[1]
    mx_hpstate_dnrtry_priv_w2_0_in1 <= dnrtry_pstate_w2[1]
    mx_hpstate_dnrtry_priv_w2_0_sel0 <= dffr_true_hpst0_enb_ibe_q[0]
    mx_hpstate_dnrtry_priv_w2_0_sel1 <= (~dffr_true_hpst0_enb_ibe_q[0])
    restore_hpstate0 <= mux_restore_hpstate0_dout
    mux_restore_hpstate0_sel0 <= tlu_hpstate_din_sel0[0]
    dffr_true_hpst0_enb_ibe_din <= restore_hpstate0[4..3]
    dffr_true_hpst0_enb_ibe_si <= lit(0, width: 2)
    dff_true_hpstate0_din <= cat(restore_hpstate0[2], restore_hpstate0[0])
    dff_true_hpstate0_si <= lit(0, width: 2)
    dffe_hpstate0_priv_din <= restore_hpstate0[1]
    dffe_hpstate0_priv_en <= hpstate_priv_update_w2_0_0
    dffe_hpstate0_priv_si <= lit(0, width: 1)
    restore_pstate1 <= mux_restore_pstate1_dout
    mux_restore_pstate1_sel0 <= tlu_pstate_din_sel1[0]
    dff_restore_pstate1_w3_din <= cat(restore_pstate1[5..2], restore_pstate1[0])
    dff_restore_pstate1_w3_si <= lit(0, width: 5)
    dffe_pstate1_priv_din <= restore_pstate1[1]
    dffe_pstate1_priv_en <= pstate_priv_update_w2_1_1
    dffe_pstate1_priv_si <= lit(0, width: 1)
    mx_hpstate_dnrtry_priv_w2_1_in0 <= tsa_dnrtry_hpstate_w2[1]
    mx_hpstate_dnrtry_priv_w2_1_in1 <= dnrtry_pstate_w2[1]
    mx_hpstate_dnrtry_priv_w2_1_sel0 <= dffr_true_hpst1_enb_ibe_q[0]
    mx_hpstate_dnrtry_priv_w2_1_sel1 <= (~dffr_true_hpst1_enb_ibe_q[0])
    restore_hpstate1 <= mux_restore_hpstate1_dout
    mux_restore_hpstate1_sel0 <= tlu_hpstate_din_sel1[0]
    dffr_true_hpst1_enb_ibe_din <= restore_hpstate1[4..3]
    dffr_true_hpst1_enb_ibe_si <= lit(0, width: 2)
    dff_true_hpstate1_din <= cat(restore_hpstate1[2], restore_hpstate1[0])
    dff_true_hpstate1_si <= lit(0, width: 2)
    dffe_hpstate1_priv_din <= restore_hpstate1[1]
    dffe_hpstate1_priv_en <= hpstate_priv_update_w2_1_1
    dffe_hpstate1_priv_si <= lit(0, width: 1)
    restore_pstate2 <= mux_restore_pstate2_dout
    mux_restore_pstate2_sel0 <= tlu_pstate_din_sel2[0]
    dff_restore_pstate2_w3_din <= cat(restore_pstate2[5..2], restore_pstate2[0])
    dff_restore_pstate2_w3_si <= lit(0, width: 5)
    dffe_pstate2_priv_din <= restore_pstate2[1]
    dffe_pstate2_priv_en <= pstate_priv_update_w2_2_2
    dffe_pstate2_priv_si <= lit(0, width: 1)
    mx_hpstate_dnrtry_priv_w2_2_in0 <= tsa_dnrtry_hpstate_w2[1]
    mx_hpstate_dnrtry_priv_w2_2_in1 <= dnrtry_pstate_w2[1]
    mx_hpstate_dnrtry_priv_w2_2_sel0 <= dffr_true_hpst2_enb_ibe_q[0]
    mx_hpstate_dnrtry_priv_w2_2_sel1 <= (~dffr_true_hpst2_enb_ibe_q[0])
    restore_hpstate2 <= mux_restore_hpstate2_dout
    mux_restore_hpstate2_sel0 <= tlu_hpstate_din_sel2[0]
    dffr_true_hpst2_enb_ibe_din <= restore_hpstate2[4..3]
    dffr_true_hpst2_enb_ibe_si <= lit(0, width: 2)
    dff_true_hpstate2_din <= cat(restore_hpstate2[2], restore_hpstate2[0])
    dff_true_hpstate2_si <= lit(0, width: 2)
    dffe_hpstate2_priv_din <= restore_hpstate2[1]
    dffe_hpstate2_priv_en <= hpstate_priv_update_w2_2_2
    dffe_hpstate2_priv_si <= lit(0, width: 1)
    restore_pstate3 <= mux_restore_pstate3_dout
    mux_restore_pstate3_sel0 <= tlu_pstate_din_sel3[0]
    dff_restore_pstate3_w3_din <= cat(restore_pstate3[5..2], restore_pstate3[0])
    dff_restore_pstate3_w3_si <= lit(0, width: 5)
    dffe_pstate3_priv_din <= restore_pstate3[1]
    dffe_pstate3_priv_en <= pstate_priv_update_w2_3_3
    dffe_pstate3_priv_si <= lit(0, width: 1)
    mx_hpstate_dnrtry_priv_w2_3_in0 <= tsa_dnrtry_hpstate_w2[1]
    mx_hpstate_dnrtry_priv_w2_3_in1 <= dnrtry_pstate_w2[1]
    mx_hpstate_dnrtry_priv_w2_3_sel0 <= dffr_true_hpst3_enb_ibe_q[0]
    mx_hpstate_dnrtry_priv_w2_3_sel1 <= (~dffr_true_hpst3_enb_ibe_q[0])
    restore_hpstate3 <= mux_restore_hpstate3_dout
    mux_restore_hpstate3_sel0 <= tlu_hpstate_din_sel3[0]
    dffr_true_hpst3_enb_ibe_din <= restore_hpstate3[4..3]
    dffr_true_hpst3_enb_ibe_si <= lit(0, width: 2)
    dff_true_hpstate3_din <= cat(restore_hpstate3[2], restore_hpstate3[0])
    dff_true_hpstate3_si <= lit(0, width: 2)
    dffe_hpstate3_priv_din <= restore_hpstate3[1]
    dffe_hpstate3_priv_en <= hpstate_priv_update_w2_3_3
    dffe_hpstate3_priv_si <= lit(0, width: 1)
    pstate_rdata <= pstate_mx_sel_dout
    pstate_mx_sel_sel0 <= tlu_thrd_rsel_e[0]
    pstate_mx_sel_sel1 <= tlu_thrd_rsel_e[1]
    pstate_mx_sel_sel2 <= tlu_thrd_rsel_e[2]
    pstate_mx_sel_sel3 <= tlu_thrd_rsel_e[3]
    true_hpstate <= hpstate_mx_sel_dout
    hpstate_mx_sel_sel0 <= tlu_thrd_rsel_e[0]
    hpstate_mx_sel_sel1 <= tlu_thrd_rsel_e[1]
    hpstate_mx_sel_sel2 <= tlu_thrd_rsel_e[2]
    hpstate_mx_sel_sel3 <= tlu_thrd_rsel_e[3]
    global_rdata <= mux_global_rdata_dout
    mux_global_rdata_sel0 <= tlu_thrd_rsel_e[0]
    mux_global_rdata_sel1 <= tlu_thrd_rsel_e[1]
    mux_global_rdata_sel2 <= tlu_thrd_rsel_e[2]
    mux_global_rdata_sel3 <= tlu_thrd_rsel_e[3]
    mux_hintp_rdata_in0 <= dffr_hintp0_q
    mux_hintp_rdata_in1 <= dffr_hintp1_q
    mux_hintp_rdata_in2 <= dffr_hintp2_q
    mux_hintp_rdata_in3 <= dffr_hintp3_q
    mux_hintp_rdata_sel0 <= tlu_thrd_rsel_e[0]
    mux_hintp_rdata_sel1 <= tlu_thrd_rsel_e[1]
    mux_hintp_rdata_sel2 <= tlu_thrd_rsel_e[2]
    mux_hintp_rdata_sel3 <= tlu_thrd_rsel_e[3]
    tlu_rdpr_mx1_out <= rdpr_mx1_dout
    rdpr_mx1_in0 <= cat(tlu_tick_npt, true_tick, lit(0, width: 2))
    rdpr_mx1_in3 <= cat(tlu_htickcmp_intdis, htickcmp_rdata)
    rdpr_mx1_sel1 <= tlu_rdpr_mx1_sel[0]
    rdpr_mx1_sel2 <= tlu_rdpr_mx1_sel[1]
    rdpr_mx1_sel3 <= tlu_rdpr_mx1_sel[2]
    tlu_rdpr_mx2_out <= rdpr_mx2_dout
    rdpr_mx2_in0 <= cat(lit(0, width: 2), global_rdata)
    rdpr_mx2_in1 <= cat(lit(0, width: 3), hintp_rdata)
    rdpr_mx2_in2 <= cat(lit(0, width: 1), tlu_trp_lvl)
    rdpr_mx2_sel1 <= tlu_rdpr_mx2_sel[0]
    rdpr_mx2_sel2 <= tlu_rdpr_mx2_sel[1]
    rdpr_mx2_sel3 <= tlu_rdpr_mx2_sel[2]
    tlu_rdpr_mx3_out <= rdpr_mx3_dout
    rdpr_mx3_in1 <= cat(lit(0, width: 5), pstate_rdata)
    rdpr_mx3_in2 <= cat(lit(0, width: 5), hpstate_rdata)
    rdpr_mx3_sel1 <= tlu_rdpr_mx3_sel[0]
    rdpr_mx3_sel2 <= tlu_rdpr_mx3_sel[1]
    tlu_rdpr_mx4_out <= rdpr_mx4_dout
    rdpr_mx4_in0 <= cat(tsa_rdata[129..84], lit(0, width: 2))
    rdpr_mx4_in1 <= cat(tsa_rdata[83..38], lit(0, width: 2))
    rdpr_mx4_sel1 <= tlu_rdpr_mx4_sel[0]
    rdpr_mx4_sel2 <= tlu_rdpr_mx4_sel[1]
    tlu_rdpr_mx5_out <= rdpr_mx5_dout
    rdpr_mx5_in0 <= cat(tba_rdata[32].replicate(16), tba_rdata, lit(0, width: 15))
    rdpr_mx5_in1 <= cat(htba_rdata[33].replicate(16), htba_rdata, lit(0, width: 14))
    rdpr_mx5_sel1 <= tlu_rdpr_mx5_sel[0]
    rdpr_mx5_sel2 <= tlu_rdpr_mx5_sel[1]
    rdpr_mx5_sel3 <= tlu_rdpr_mx5_sel[2]
    tlu_rdpr_mx6_out <= rdpr_mx6_dout
    rdpr_mx6_in0 <= cat(lit(0, width: 8), tsa_rdata[8..0])
    rdpr_mx6_in1 <= cat(lit(0, width: 5), htstate_rdata)
    rdpr_mx6_in2 <= cat(lit(0, width: 13), tlu_rdpr_mx2_out)
    rdpr_mx6_sel1 <= tlu_rdpr_mx6_sel[0]
    rdpr_mx6_sel2 <= tlu_rdpr_mx6_sel[1]
    rdpr_mx6_sel3 <= tlu_rdpr_mx6_sel[2]
    tlu_rdpr_mx7_out <= rdpr_mx7_dout
    rdpr_mx7_in0 <= cat(tlu_rdpr_mx4_out[47].replicate(16), tlu_rdpr_mx4_out)
    rdpr_mx7_in2 <= cat(lit(0, width: 47), tlu_rdpr_mx6_out)
    rdpr_mx7_in3 <= cat(lit(0, width: 56), lsu_tlu_rsr_data_e)
    rdpr_mx7_sel0 <= tlu_rdpr_mx7_sel[0]
    rdpr_mx7_sel1 <= tlu_rdpr_mx7_sel[1]
    rdpr_mx7_sel2 <= tlu_rdpr_mx7_sel[2]
    rdpr_mx7_sel3 <= tlu_rdpr_mx7_sel[3]
    tlu_exu_rsr_data_m <= dff_tlu_exu_rsr_data_m_q
    dff_tlu_exu_rsr_data_m_si <= lit(0, width: 64)
    trap0_tsa_wdata_135_132 <= cat(
      dffr_true_hpst0_enb_ibe_q[1], cat(true_hpstate0_2_2, dffe_hpstate0_priv_q, true_hpstate0_0_0)
    )
    trap0_tsa_wdata <= cat(
      trap0_tsa_wdata_135_132, trap_pc0, trap_npc0, tlu_gl_lvl0, trap_ccr0, trap_asi0, trap_pstate0,
      trap_cwp0, tlu_final_ttype_w2
    )
    trap1_tsa_wdata_135_132 <= cat(
      dffr_true_hpst1_enb_ibe_q[1], cat(true_hpstate1_2_2, dffe_hpstate1_priv_q, true_hpstate1_0_0)
    )
    trap1_tsa_wdata <= cat(
      trap1_tsa_wdata_135_132, trap_pc1, trap_npc1, tlu_gl_lvl1, trap_ccr1, trap_asi1, trap_pstate1,
      trap_cwp1, tlu_final_ttype_w2
    )
    trap2_tsa_wdata_135_132 <= cat(
      dffr_true_hpst2_enb_ibe_q[1], cat(true_hpstate2_2_2, dffe_hpstate2_priv_q, true_hpstate2_0_0)
    )
    trap2_tsa_wdata <= cat(
      trap2_tsa_wdata_135_132, trap_pc2, trap_npc2, tlu_gl_lvl2, trap_ccr2, trap_asi2, trap_pstate2,
      trap_cwp2, tlu_final_ttype_w2
    )
    trap3_tsa_wdata_135_132 <= cat(
      dffr_true_hpst3_enb_ibe_q[1], cat(true_hpstate3_2_2, dffe_hpstate3_priv_q, true_hpstate3_0_0)
    )
    trap3_tsa_wdata <= cat(
      trap3_tsa_wdata_135_132, trap_pc3, trap_npc3, tlu_gl_lvl3, trap_ccr3, trap_asi3, trap_pstate3,
      trap_cwp3, tlu_final_ttype_w2
    )
    wrpr_tsa_wdata_8_0 <= wsr_data_w2[8..0]
    wrpr_tsa_wdata_84_38 <= cat(lit(0, width: 1), wsr_data_w2[47..2])
    wrpr_tsa_wdata_131_85 <= cat(lit(0, width: 1), wsr_data_w2[47..2])
    wrpr_tsa_wdata <= cat(
      compose_htstate, wrpr_tsa_wdata_131_85, wrpr_tsa_wdata_84_38, compose_tstate,
      wrpr_tsa_wdata_8_0
    )
    sftin_din_mxsel_0_0 <= (~tlu_set_sftint_l_g)
    sftin_din_mxsel_1_1 <= (~tlu_clr_sftint_l_g)
    sftin_din_mxsel_2_2 <= (~tlu_wr_sftint_l_g)
    sftin_din_mxsel_3_3 <= ((tlu_set_sftint_l_g & tlu_clr_sftint_l_g) & tlu_wr_sftint_l_g)
    sftin_din_mxsel <= cat(sftin_din_mxsel_3_3, sftin_din_mxsel_2_2, sftin_din_mxsel_1_1, sftin_din_mxsel_0_0)
    sftint_b15_din_0_0 <= ((pib_picl_wrap[0] | pib_pich_wrap[0]) | sftint_din[15])
    sftint_b15_din_1_1 <= ((pib_picl_wrap[1] | pib_pich_wrap[1]) | sftint_din[15])
    sftint_b15_din_2_2 <= ((pib_picl_wrap[2] | pib_pich_wrap[2]) | sftint_din[15])
    sftint_b15_din_3_3 <= ((pib_picl_wrap[3] | pib_pich_wrap[3]) | sftint_din[15])
    sftint_b15_din <= cat(sftint_b15_din_3_3, sftint_b15_din_2_2, sftint_b15_din_1_1, sftint_b15_din_0_0)
    sftint_b15_en_0_0 <= ((pib_picl_wrap[0] | pib_pich_wrap[0]) | (~tlu_sftint_en_l_g[0]))
    sftint_b15_en_1_1 <= ((pib_picl_wrap[1] | pib_pich_wrap[1]) | (~tlu_sftint_en_l_g[1]))
    sftint_b15_en_2_2 <= ((pib_picl_wrap[2] | pib_pich_wrap[2]) | (~tlu_sftint_en_l_g[2]))
    sftint_b15_en_3_3 <= ((pib_picl_wrap[3] | pib_pich_wrap[3]) | (~tlu_sftint_en_l_g[3]))
    sftint_b15_en <= cat(sftint_b15_en_3_3, sftint_b15_en_2_2, sftint_b15_en_1_1, sftint_b15_en_0_0)
    sftint_b0_din_0_0 <= (tickcmp_int_0_0 | sftint_din[0])
    sftint_b0_din_1_1 <= (tickcmp_int_1_1 | sftint_din[0])
    sftint_b0_din_2_2 <= (tickcmp_int_2_2 | sftint_din[0])
    sftint_b0_din_3_3 <= (tickcmp_int_3_3 | sftint_din[0])
    sftint_b0_din <= cat(sftint_b0_din_3_3, sftint_b0_din_2_2, sftint_b0_din_1_1, sftint_b0_din_0_0)
    sftint_b0_en_0_0 <= (tickcmp_int_0_0 | (~tlu_sftint_en_l_g[0]))
    sftint_b0_en_1_1 <= (tickcmp_int_1_1 | (~tlu_sftint_en_l_g[1]))
    sftint_b0_en_2_2 <= (tickcmp_int_2_2 | (~tlu_sftint_en_l_g[2]))
    sftint_b0_en_3_3 <= (tickcmp_int_3_3 | (~tlu_sftint_en_l_g[3]))
    sftint_b0_en <= cat(sftint_b0_en_3_3, sftint_b0_en_2_2, sftint_b0_en_1_1, sftint_b0_en_0_0)
    sftint_b16_din_0_0 <= (stickcmp_int_0_0 | sftint_din[16])
    sftint_b16_din_1_1 <= (stickcmp_int_1_1 | sftint_din[16])
    sftint_b16_din_2_2 <= (stickcmp_int_2_2 | sftint_din[16])
    sftint_b16_din_3_3 <= (stickcmp_int_3_3 | sftint_din[16])
    sftint_b16_din <= cat(sftint_b16_din_3_3, sftint_b16_din_2_2, sftint_b16_din_1_1, sftint_b16_din_0_0)
    sftint_b16_en_0_0 <= (stickcmp_int_0_0 | (~tlu_sftint_en_l_g[0]))
    sftint_b16_en_1_1 <= (stickcmp_int_1_1 | (~tlu_sftint_en_l_g[1]))
    sftint_b16_en_2_2 <= (stickcmp_int_2_2 | (~tlu_sftint_en_l_g[2]))
    sftint_b16_en_3_3 <= (stickcmp_int_3_3 | (~tlu_sftint_en_l_g[3]))
    sftint_b16_en <= cat(sftint_b16_en_3_3, sftint_b16_en_2_2, sftint_b16_en_1_1, sftint_b16_en_0_0)
    sftint_lvl14_0_0 <= ((dffre_sftint0_b0_q | dffre_sftint0_b16_q) | dffr_sftint0_q[13])
    sftint_lvl14_1_1 <= ((dffre_sftint1_b0_q | dffre_sftint1_b16_q) | sftint1ff_q[13])
    sftint_lvl14_2_2 <= ((dffre_sftint2_b0_q | dffre_sftint2_b16_q) | sftint2ff_q[13])
    sftint_lvl14_3_3 <= ((dffre_sftint3_b0_q | dffre_sftint3_b16_q) | sftint3ff_q[13])
    sftint_lvl14 <= cat(sftint_lvl14_3_3, sftint_lvl14_2_2, sftint_lvl14_1_1, sftint_lvl14_0_0)
    tickcmp_intdis_din_0_0 <= ((tlu_wsr_data_w[63] | local_rst) | tlu_por_rstint_g[0])
    tickcmp_intdis_din_1_1 <= ((tlu_wsr_data_w[63] | local_rst) | tlu_por_rstint_g[1])
    tickcmp_intdis_din_2_2 <= ((tlu_wsr_data_w[63] | local_rst) | tlu_por_rstint_g[2])
    tickcmp_intdis_din_3_3 <= ((tlu_wsr_data_w[63] | local_rst) | tlu_por_rstint_g[3])
    tickcmp_intdis_din <= cat(
      tickcmp_intdis_din_3_3, tickcmp_intdis_din_2_2, tickcmp_intdis_din_1_1, tickcmp_intdis_din_0_0
    )
    tickcmp_intdis_en_0_0 <= (((~tlu_tickcmp_en_l[0]) | local_rst) | tlu_por_rstint_g[0])
    tickcmp_intdis_en_1_1 <= (((~tlu_tickcmp_en_l[1]) | local_rst) | tlu_por_rstint_g[1])
    tickcmp_intdis_en_2_2 <= (((~tlu_tickcmp_en_l[2]) | local_rst) | tlu_por_rstint_g[2])
    tickcmp_intdis_en_3_3 <= (((~tlu_tickcmp_en_l[3]) | local_rst) | tlu_por_rstint_g[3])
    tickcmp_intdis_en <= cat(tickcmp_intdis_en_3_3, tickcmp_intdis_en_2_2, tickcmp_intdis_en_1_1, tickcmp_intdis_en_0_0)
    tickcmp_int_0_0 <= ((tick_match & (~dffe_tickcmp_intdis0_q)) & tlu_tickcmp_sel[0])
    tickcmp_int_1_1 <= ((tick_match & (~dffe_tickcmp_intdis1_q)) & tlu_tickcmp_sel[1])
    tickcmp_int_2_2 <= ((tick_match & (~dffe_tickcmp_intdis2_q)) & tlu_tickcmp_sel[2])
    tickcmp_int_3_3 <= ((tick_match & (~dffe_tickcmp_intdis3_q)) & tlu_tickcmp_sel[3])
    tickcmp_int <= cat(tickcmp_int_3_3, tickcmp_int_2_2, tickcmp_int_1_1, tickcmp_int_0_0)
    stickcmp_intdis_din_0_0 <= tickcmp_intdis_din_0_0
    stickcmp_intdis_din_1_1 <= tickcmp_intdis_din_1_1
    stickcmp_intdis_din_2_2 <= tickcmp_intdis_din_2_2
    stickcmp_intdis_din_3_3 <= tickcmp_intdis_din_3_3
    stickcmp_intdis_din <= cat(
      stickcmp_intdis_din_3_3, stickcmp_intdis_din_2_2, stickcmp_intdis_din_1_1,
      stickcmp_intdis_din_0_0
    )
    stickcmp_intdis_en_0_0 <= (((~tlu_stickcmp_en_l[0]) | local_rst) | tlu_por_rstint_g[0])
    stickcmp_intdis_en_1_1 <= (((~tlu_stickcmp_en_l[1]) | local_rst) | tlu_por_rstint_g[1])
    stickcmp_intdis_en_2_2 <= (((~tlu_stickcmp_en_l[2]) | local_rst) | tlu_por_rstint_g[2])
    stickcmp_intdis_en_3_3 <= (((~tlu_stickcmp_en_l[3]) | local_rst) | tlu_por_rstint_g[3])
    stickcmp_intdis_en <= cat(
      stickcmp_intdis_en_3_3, stickcmp_intdis_en_2_2, stickcmp_intdis_en_1_1, stickcmp_intdis_en_0_0
    )
    stickcmp_int_0_0 <= ((stick_match & (~dffe_stickcmp_intdis0_q)) & tlu_tickcmp_sel[0])
    stickcmp_int_1_1 <= ((stick_match & (~dffe_stickcmp_intdis1_q)) & tlu_tickcmp_sel[1])
    stickcmp_int_2_2 <= ((stick_match & (~dffe_stickcmp_intdis2_q)) & tlu_tickcmp_sel[2])
    stickcmp_int_3_3 <= ((stick_match & (~dffe_stickcmp_intdis3_q)) & tlu_tickcmp_sel[3])
    stickcmp_int <= cat(stickcmp_int_3_3, stickcmp_int_2_2, stickcmp_int_1_1, stickcmp_int_0_0)
    tlu_hintp_en_l_g_0_0 <= (~(tlu_set_hintp_g_0_0 | tlu_wr_hintp_g[0]))
    tlu_hintp_en_l_g_1_1 <= (~(tlu_set_hintp_g_1_1 | tlu_wr_hintp_g[1]))
    tlu_hintp_en_l_g_2_2 <= (~(tlu_set_hintp_g_2_2 | tlu_wr_hintp_g[2]))
    tlu_hintp_en_l_g_3_3 <= (~(tlu_set_hintp_g_3_3 | tlu_wr_hintp_g[3]))
    tlu_hintp_en_l_g <= cat(tlu_hintp_en_l_g_3_3, tlu_hintp_en_l_g_2_2, tlu_hintp_en_l_g_1_1, tlu_hintp_en_l_g_0_0)
    tlu_set_hintp_g_0_0 <= (tlu_set_hintp_sel_g[0] & tlu_htick_match)
    tlu_set_hintp_g_1_1 <= (tlu_set_hintp_sel_g[1] & tlu_htick_match)
    tlu_set_hintp_g_2_2 <= (tlu_set_hintp_sel_g[2] & tlu_htick_match)
    tlu_set_hintp_g_3_3 <= (tlu_set_hintp_sel_g[3] & tlu_htick_match)
    tlu_set_hintp_g <= cat(tlu_set_hintp_g_3_3, tlu_set_hintp_g_2_2, tlu_set_hintp_g_1_1, tlu_set_hintp_g_0_0)
    pstate_priv_thrd_set_0_0 <= (pstate_priv_set | (~dffr_true_hpst0_enb_ibe_q[0]))
    pstate_priv_thrd_set_1_1 <= (pstate_priv_set | (~dffr_true_hpst1_enb_ibe_q[0]))
    pstate_priv_thrd_set_2_2 <= (pstate_priv_set | (~dffr_true_hpst2_enb_ibe_q[0]))
    pstate_priv_thrd_set_3_3 <= (pstate_priv_set | (~dffr_true_hpst3_enb_ibe_q[0]))
    pstate_priv_thrd_set <= cat(
      pstate_priv_thrd_set_3_3, pstate_priv_thrd_set_2_2, pstate_priv_thrd_set_1_1,
      pstate_priv_thrd_set_0_0
    )
    pstate_priv_update_w2_0_0 <= ((~(tlu_update_pstate_l_w2[0] & (dffr_true_hpst0_enb_ibe_q[0] | tlu_update_hpstate_l_w2[0]))) | ((~wsr_data_w2[11]) & tlu_hpstate_din_sel0[1]))
    pstate_priv_update_w2_1_1 <= ((~(tlu_update_pstate_l_w2[1] & (dffr_true_hpst1_enb_ibe_q[0] | tlu_update_hpstate_l_w2[1]))) | ((~wsr_data_w2[11]) & tlu_hpstate_din_sel1[1]))
    pstate_priv_update_w2_2_2 <= ((~(tlu_update_pstate_l_w2[2] & (dffr_true_hpst2_enb_ibe_q[0] | tlu_update_hpstate_l_w2[2]))) | ((~wsr_data_w2[11]) & tlu_hpstate_din_sel2[1]))
    pstate_priv_update_w2_3_3 <= ((~(tlu_update_pstate_l_w2[3] & (dffr_true_hpst3_enb_ibe_q[0] | tlu_update_hpstate_l_w2[3]))) | ((~wsr_data_w2[11]) & tlu_hpstate_din_sel3[1]))
    pstate_priv_update_w2 <= cat(
      pstate_priv_update_w2_3_3, pstate_priv_update_w2_2_2, pstate_priv_update_w2_1_1,
      pstate_priv_update_w2_0_0
    )
    hpstate_priv_update_w2_0_0 <= (~(tlu_update_hpstate_l_w2[0] & (dffr_true_hpst0_enb_ibe_q[0] | tlu_update_pstate_l_w2[0])))
    hpstate_priv_update_w2_1_1 <= (~(tlu_update_hpstate_l_w2[1] & (dffr_true_hpst1_enb_ibe_q[0] | tlu_update_pstate_l_w2[1])))
    hpstate_priv_update_w2_2_2 <= (~(tlu_update_hpstate_l_w2[2] & (dffr_true_hpst2_enb_ibe_q[0] | tlu_update_pstate_l_w2[2])))
    hpstate_priv_update_w2_3_3 <= (~(tlu_update_hpstate_l_w2[3] & (dffr_true_hpst3_enb_ibe_q[0] | tlu_update_pstate_l_w2[3])))
    hpstate_priv_update_w2 <= cat(
      hpstate_priv_update_w2_3_3, hpstate_priv_update_w2_2_2, hpstate_priv_update_w2_1_1,
      hpstate_priv_update_w2_0_0
    )
    hpstate_enb_set_0_0 <= (dffr_true_hpst0_enb_ibe_q[0] & (~(local_rst | tlu_select_redmode)))
    hpstate_enb_set_1_1 <= (dffr_true_hpst1_enb_ibe_q[0] & (~(local_rst | tlu_select_redmode)))
    hpstate_enb_set_2_2 <= (dffr_true_hpst2_enb_ibe_q[0] & (~(local_rst | tlu_select_redmode)))
    hpstate_enb_set_3_3 <= (dffr_true_hpst3_enb_ibe_q[0] & (~(local_rst | tlu_select_redmode)))
    hpstate_enb_set <= cat(hpstate_enb_set_3_3, hpstate_enb_set_2_2, hpstate_enb_set_1_1, hpstate_enb_set_0_0)
    hpstate_ibe_set_0_0 <= (dffr_true_hpst0_enb_ibe_q[1] & (~((local_rst | tlu_select_redmode) | tlu_ibrkpt_trap_w2)))
    hpstate_ibe_set_1_1 <= (dffr_true_hpst1_enb_ibe_q[1] & (~((local_rst | tlu_select_redmode) | tlu_ibrkpt_trap_w2)))
    hpstate_ibe_set_2_2 <= (dffr_true_hpst2_enb_ibe_q[1] & (~((local_rst | tlu_select_redmode) | tlu_ibrkpt_trap_w2)))
    hpstate_ibe_set_3_3 <= (dffr_true_hpst3_enb_ibe_q[1] & (~((local_rst | tlu_select_redmode) | tlu_ibrkpt_trap_w2)))
    hpstate_ibe_set <= cat(hpstate_ibe_set_3_3, hpstate_ibe_set_2_2, hpstate_ibe_set_1_1, hpstate_ibe_set_0_0)
    hpstate_tlz_set_0_0 <= (true_hpstate0_0_0 & (~(local_rst | tlu_select_redmode)))
    hpstate_tlz_set_1_1 <= (true_hpstate1_0_0 & (~(local_rst | tlu_select_redmode)))
    hpstate_tlz_set_2_2 <= (true_hpstate2_0_0 & (~(local_rst | tlu_select_redmode)))
    hpstate_tlz_set_3_3 <= (true_hpstate3_0_0 & (~(local_rst | tlu_select_redmode)))
    hpstate_tlz_set <= cat(hpstate_tlz_set_3_3, hpstate_tlz_set_2_2, hpstate_tlz_set_1_1, hpstate_tlz_set_0_0)
    tlu_select_tle_0_0 <= (tlu_pstate_tle_0_0 & (~tlu_select_redmode))
    tlu_select_tle_1_1 <= (tlu_pstate_tle_1_1 & (~tlu_select_redmode))
    tlu_select_tle_2_2 <= (tlu_pstate_tle_2_2 & (~tlu_select_redmode))
    tlu_select_tle_3_3 <= (tlu_pstate_tle_3_3 & (~tlu_select_redmode))
    tlu_select_tle <= cat(tlu_select_tle_3_3, tlu_select_tle_2_2, tlu_select_tle_1_1, tlu_select_tle_0_0)
    tlu_select_cle_0_0 <= (tlu_select_tle_0_0 & (tlu_select_tba_w2 | (~dffr_true_hpst0_enb_ibe_q[0])))
    tlu_select_cle_1_1 <= (tlu_select_tle_1_1 & (tlu_select_tba_w2 | (~dffr_true_hpst1_enb_ibe_q[0])))
    tlu_select_cle_2_2 <= (tlu_select_tle_2_2 & (tlu_select_tba_w2 | (~dffr_true_hpst2_enb_ibe_q[0])))
    tlu_select_cle_3_3 <= (tlu_select_tle_3_3 & (tlu_select_tba_w2 | (~dffr_true_hpst3_enb_ibe_q[0])))
    tlu_select_cle <= cat(tlu_select_cle_3_3, tlu_select_cle_2_2, tlu_select_cle_1_1, tlu_select_cle_0_0)
    tlu_ifu_pstate_pef_0_0 <= true_pstate0[4]
    tlu_ifu_pstate_pef_1_1 <= true_pstate1[4]
    tlu_ifu_pstate_pef_2_2 <= true_pstate2[4]
    tlu_ifu_pstate_pef_3_3 <= true_pstate3[4]
    tlu_ifu_pstate_pef <= cat(
      tlu_ifu_pstate_pef_3_3, tlu_ifu_pstate_pef_2_2, tlu_ifu_pstate_pef_1_1, tlu_ifu_pstate_pef_0_0
    )
    tlu_lsu_pstate_cle_0_0 <= true_pstate0[9]
    tlu_lsu_pstate_cle_1_1 <= true_pstate1[9]
    tlu_lsu_pstate_cle_2_2 <= true_pstate2[9]
    tlu_lsu_pstate_cle_3_3 <= true_pstate3[9]
    tlu_lsu_pstate_cle <= cat(
      tlu_lsu_pstate_cle_3_3, tlu_lsu_pstate_cle_2_2, tlu_lsu_pstate_cle_1_1, tlu_lsu_pstate_cle_0_0
    )
    tlu_lsu_pstate_priv_0_0 <= true_pstate0[2]
    tlu_lsu_pstate_priv_1_1 <= true_pstate1[2]
    tlu_lsu_pstate_priv_2_2 <= true_pstate2[2]
    tlu_lsu_pstate_priv_3_3 <= true_pstate3[2]
    tlu_lsu_pstate_priv <= cat(
      tlu_lsu_pstate_priv_3_3, tlu_lsu_pstate_priv_2_2, tlu_lsu_pstate_priv_1_1,
      tlu_lsu_pstate_priv_0_0
    )
    tlu_int_pstate_ie_0_0 <= true_pstate0[1]
    tlu_int_pstate_ie_1_1 <= true_pstate1[1]
    tlu_int_pstate_ie_2_2 <= true_pstate2[1]
    tlu_int_pstate_ie_3_3 <= true_pstate3[1]
    tlu_int_pstate_ie <= cat(tlu_int_pstate_ie_3_3, tlu_int_pstate_ie_2_2, tlu_int_pstate_ie_1_1, tlu_int_pstate_ie_0_0)
    local_pstate_ie_0_0 <= true_pstate0[1]
    local_pstate_ie_1_1 <= true_pstate1[1]
    local_pstate_ie_2_2 <= true_pstate2[1]
    local_pstate_ie_3_3 <= true_pstate3[1]
    local_pstate_ie <= cat(local_pstate_ie_3_3, local_pstate_ie_2_2, local_pstate_ie_1_1, local_pstate_ie_0_0)
    tlu_pstate_tle_0_0 <= true_pstate0[8]
    tlu_pstate_tle_1_1 <= true_pstate1[8]
    tlu_pstate_tle_2_2 <= true_pstate2[8]
    tlu_pstate_tle_3_3 <= true_pstate3[8]
    tlu_pstate_tle <= cat(tlu_pstate_tle_3_3, tlu_pstate_tle_2_2, tlu_pstate_tle_1_1, tlu_pstate_tle_0_0)
    local_pstate_priv_0_0 <= true_pstate0[2]
    local_pstate_priv_1_1 <= true_pstate1[2]
    local_pstate_priv_2_2 <= true_pstate2[2]
    local_pstate_priv_3_3 <= true_pstate3[2]
    local_pstate_priv <= cat(local_pstate_priv_3_3, local_pstate_priv_2_2, local_pstate_priv_1_1, local_pstate_priv_0_0)
    tlu_pstate_am_0_0 <= true_pstate0[3]
    tlu_pstate_am_1_1 <= true_pstate1[3]
    tlu_pstate_am_2_2 <= true_pstate2[3]
    tlu_pstate_am_3_3 <= true_pstate3[3]
    tlu_pstate_am <= cat(tlu_pstate_am_3_3, tlu_pstate_am_2_2, tlu_pstate_am_1_1, tlu_pstate_am_0_0)
    tlu_int_redmode_0_0 <= true_hpstate0_2_2
    tlu_int_redmode_1_1 <= true_hpstate1_2_2
    tlu_int_redmode_2_2 <= true_hpstate2_2_2
    tlu_int_redmode_3_3 <= true_hpstate3_2_2
    tlu_int_redmode <= cat(tlu_int_redmode_3_3, tlu_int_redmode_2_2, tlu_int_redmode_1_1, tlu_int_redmode_0_0)
    tlu_lsu_redmode_0_0 <= true_hpstate0_2_2
    tlu_lsu_redmode_1_1 <= true_hpstate1_2_2
    tlu_lsu_redmode_2_2 <= true_hpstate2_2_2
    tlu_lsu_redmode_3_3 <= true_hpstate3_2_2
    tlu_lsu_redmode <= cat(tlu_lsu_redmode_3_3, tlu_lsu_redmode_2_2, tlu_lsu_redmode_1_1, tlu_lsu_redmode_0_0)
    tlu_hpstate_priv_0_0 <= dffe_hpstate0_priv_q
    tlu_hpstate_priv_1_1 <= dffe_hpstate1_priv_q
    tlu_hpstate_priv_2_2 <= dffe_hpstate2_priv_q
    tlu_hpstate_priv_3_3 <= dffe_hpstate3_priv_q
    tlu_hpstate_priv <= cat(tlu_hpstate_priv_3_3, tlu_hpstate_priv_2_2, tlu_hpstate_priv_1_1, tlu_hpstate_priv_0_0)
    local_hpstate_priv_0_0 <= dffe_hpstate0_priv_q
    local_hpstate_priv_1_1 <= dffe_hpstate1_priv_q
    local_hpstate_priv_2_2 <= dffe_hpstate2_priv_q
    local_hpstate_priv_3_3 <= dffe_hpstate3_priv_q
    local_hpstate_priv <= cat(
      local_hpstate_priv_3_3, local_hpstate_priv_2_2, local_hpstate_priv_1_1, local_hpstate_priv_0_0
    )
    tcl_hpstate_priv_0_0 <= dffe_hpstate0_priv_q
    tcl_hpstate_priv_1_1 <= dffe_hpstate1_priv_q
    tcl_hpstate_priv_2_2 <= dffe_hpstate2_priv_q
    tcl_hpstate_priv_3_3 <= dffe_hpstate3_priv_q
    tcl_hpstate_priv <= cat(tcl_hpstate_priv_3_3, tcl_hpstate_priv_2_2, tcl_hpstate_priv_1_1, tcl_hpstate_priv_0_0)
    tlu_hpstate_enb_0_0 <= dffr_true_hpst0_enb_ibe_q[0]
    tlu_hpstate_enb_1_1 <= dffr_true_hpst1_enb_ibe_q[0]
    tlu_hpstate_enb_2_2 <= dffr_true_hpst2_enb_ibe_q[0]
    tlu_hpstate_enb_3_3 <= dffr_true_hpst3_enb_ibe_q[0]
    tlu_hpstate_enb <= cat(tlu_hpstate_enb_3_3, tlu_hpstate_enb_2_2, tlu_hpstate_enb_1_1, tlu_hpstate_enb_0_0)
    local_hpstate_enb_0_0 <= dffr_true_hpst0_enb_ibe_q[0]
    local_hpstate_enb_1_1 <= dffr_true_hpst1_enb_ibe_q[0]
    local_hpstate_enb_2_2 <= dffr_true_hpst2_enb_ibe_q[0]
    local_hpstate_enb_3_3 <= dffr_true_hpst3_enb_ibe_q[0]
    local_hpstate_enb <= cat(local_hpstate_enb_3_3, local_hpstate_enb_2_2, local_hpstate_enb_1_1, local_hpstate_enb_0_0)
    tcl_hpstate_enb_0_0 <= dffr_true_hpst0_enb_ibe_q[0]
    tcl_hpstate_enb_1_1 <= dffr_true_hpst1_enb_ibe_q[0]
    tcl_hpstate_enb_2_2 <= dffr_true_hpst2_enb_ibe_q[0]
    tcl_hpstate_enb_3_3 <= dffr_true_hpst3_enb_ibe_q[0]
    tcl_hpstate_enb <= cat(tcl_hpstate_enb_3_3, tcl_hpstate_enb_2_2, tcl_hpstate_enb_1_1, tcl_hpstate_enb_0_0)
    tlu_hpstate_tlz_0_0 <= true_hpstate0_0_0
    tlu_hpstate_tlz_1_1 <= true_hpstate1_0_0
    tlu_hpstate_tlz_2_2 <= true_hpstate2_0_0
    tlu_hpstate_tlz_3_3 <= true_hpstate3_0_0
    tlu_hpstate_tlz <= cat(tlu_hpstate_tlz_3_3, tlu_hpstate_tlz_2_2, tlu_hpstate_tlz_1_1, tlu_hpstate_tlz_0_0)
    tlu_hpstate_ibe_0_0 <= dffr_true_hpst0_enb_ibe_q[1]
    tlu_hpstate_ibe_1_1 <= dffr_true_hpst1_enb_ibe_q[1]
    tlu_hpstate_ibe_2_2 <= dffr_true_hpst2_enb_ibe_q[1]
    tlu_hpstate_ibe_3_3 <= dffr_true_hpst3_enb_ibe_q[1]
    tlu_hpstate_ibe <= cat(tlu_hpstate_ibe_3_3, tlu_hpstate_ibe_2_2, tlu_hpstate_ibe_1_1, tlu_hpstate_ibe_0_0)
    hpstate_rdata_0_0 <= true_hpstate[0]
    hpstate_rdata_2_2 <= true_hpstate[1]
    hpstate_rdata_5_5 <= true_hpstate[2]
    hpstate_rdata_10_10 <= true_hpstate[4]
    hpstate_rdata_11_11 <= true_hpstate[3]
    hpstate_rdata <= cat(
      hpstate_rdata_11_11, hpstate_rdata_10_10, lit(0, width: 4), hpstate_rdata_5_5, lit(0, width: 2),
      hpstate_rdata_2_2, lit(0, width: 1), hpstate_rdata_0_0
    )
    htstate_rdata_0_0 <= tsa_rdata[130]
    htstate_rdata_2_2 <= tsa_rdata[131]
    htstate_rdata_5_5 <= tsa_rdata[132]
    htstate_rdata_10_10 <= tsa_rdata[133]
    htstate_rdata <= cat(
      lit(0, width: 1), htstate_rdata_10_10, lit(0, width: 4), htstate_rdata_5_5, lit(0, width: 2),
      htstate_rdata_2_2, lit(0, width: 1), htstate_rdata_0_0
    )
    tstate_rdata_2_0 <= tsa_rdata[11..9]
    tstate_rdata_12_9 <= tsa_rdata[15..12]
    tstate_rdata_15_13 <= cat(lit(0, width: 1), tstate_dummy_zero)
    tstate_rdata_17_16 <= tsa_rdata[19..18]
    tstate_rdata_31_24 <= tsa_rdata[27..20]
    tstate_rdata_39_32 <= tsa_rdata[35..28]
    tstate_rdata_41_40 <= tsa_rdata[37..36]
    tstate_rdata <= cat(
      lit(0, width: 6), tstate_rdata_41_40, tstate_rdata_39_32, tstate_rdata_31_24, lit(0, width: 6),
      tstate_rdata_17_16, tstate_rdata_15_13, tstate_rdata_12_9, lit(0, width: 6), tstate_rdata_2_0
    )
    sftint0 <= cat(dffre_sftint0_b16_q, dffre_sftint0_b15_q, dffr_sftint0_q, dffre_sftint0_b0_q)
    sftint1 <= cat(dffre_sftint1_b16_q, dffre_sftint1_b15_q, sftint1ff_q, dffre_sftint1_b0_q)
    sftint2 <= cat(dffre_sftint2_b16_q, dffre_sftint2_b15_q, sftint2ff_q, dffre_sftint2_b0_q)
    sftint3 <= cat(dffre_sftint3_b16_q, dffre_sftint3_b15_q, sftint3ff_q, dffre_sftint3_b0_q)
    true_tickcmp0 <= cat(dffe_tickcmp_intdis0_q, tickcmp0_q)
    true_tickcmp1 <= cat(dffe_tickcmp_intdis1_q, tickcmp1_q)
    true_tickcmp2 <= cat(dffe_tickcmp_intdis2_q, tickcmp2_q)
    true_tickcmp3 <= cat(dffe_tickcmp_intdis3_q, tickcmp3_q)
    true_stickcmp0 <= cat(dffe_stickcmp_intdis0_q, stickcmp0_q)
    true_stickcmp1 <= cat(dffe_stickcmp_intdis1_q, stickcmp1_q)
    true_stickcmp2 <= cat(dffe_stickcmp_intdis2_q, stickcmp2_q)
    true_stickcmp3 <= cat(dffe_stickcmp_intdis3_q, stickcmp3_q)
    hintp_din <= cat(mx_hintp_din_3_dout, mx_hintp_din_2_dout, mx_hintp_din_1_dout, mx_hintp_din_0_dout)
    tlu_hintp <= cat(dffr_hintp3_q, dffr_hintp2_q, dffr_hintp1_q, dffr_hintp0_q)
    restore_pstate0_w3_0_0 <= dff_restore_pstate0_w3_q[0]
    restore_pstate0_w3_5_2 <= dff_restore_pstate0_w3_q[4..1]
    restore_pstate0_w3 <= cat(restore_pstate0_w3_5_2, dffe_pstate0_priv_q, restore_pstate0_w3_0_0)
    hpstate_dnrtry_priv_w2 <= cat(
      mx_hpstate_dnrtry_priv_w2_3_dout, mx_hpstate_dnrtry_priv_w2_2_dout,
      mx_hpstate_dnrtry_priv_w2_1_dout, mx_hpstate_dnrtry_priv_w2_0_dout
    )
    true_hpstate0_0_0 <= dff_true_hpstate0_q[0]
    true_hpstate0_2_2 <= dff_true_hpstate0_q[1]
    true_hpstate0 <= cat(dffr_true_hpst0_enb_ibe_q, true_hpstate0_2_2, dffe_hpstate0_priv_q, true_hpstate0_0_0)
    restore_pstate1_w3_0_0 <= dff_restore_pstate1_w3_q[0]
    restore_pstate1_w3_5_2 <= dff_restore_pstate1_w3_q[4..1]
    restore_pstate1_w3 <= cat(restore_pstate1_w3_5_2, dffe_pstate1_priv_q, restore_pstate1_w3_0_0)
    true_hpstate1_0_0 <= dff_true_hpstate1_q[0]
    true_hpstate1_2_2 <= dff_true_hpstate1_q[1]
    true_hpstate1 <= cat(dffr_true_hpst1_enb_ibe_q, true_hpstate1_2_2, dffe_hpstate1_priv_q, true_hpstate1_0_0)
    restore_pstate2_w3_0_0 <= dff_restore_pstate2_w3_q[0]
    restore_pstate2_w3_5_2 <= dff_restore_pstate2_w3_q[4..1]
    restore_pstate2_w3 <= cat(restore_pstate2_w3_5_2, dffe_pstate2_priv_q, restore_pstate2_w3_0_0)
    true_hpstate2_0_0 <= dff_true_hpstate2_q[0]
    true_hpstate2_2_2 <= dff_true_hpstate2_q[1]
    true_hpstate2 <= cat(dffr_true_hpst2_enb_ibe_q, true_hpstate2_2_2, dffe_hpstate2_priv_q, true_hpstate2_0_0)
    restore_pstate3_w3_0_0 <= dff_restore_pstate3_w3_q[0]
    restore_pstate3_w3_5_2 <= dff_restore_pstate3_w3_q[4..1]
    restore_pstate3_w3 <= cat(restore_pstate3_w3_5_2, dffe_pstate3_priv_q, restore_pstate3_w3_0_0)
    true_hpstate3_0_0 <= dff_true_hpstate3_q[0]
    true_hpstate3_2_2 <= dff_true_hpstate3_q[1]
    true_hpstate3 <= cat(dffr_true_hpst3_enb_ibe_q, true_hpstate3_2_2, dffe_hpstate3_priv_q, true_hpstate3_0_0)
    so <= lit(0, width: 1)
  end
end
