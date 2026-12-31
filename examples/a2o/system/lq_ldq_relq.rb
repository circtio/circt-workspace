# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2020
# // Licensed under the Apache License, Version 2.0 (the "License"), as modified by
# // the terms below; you may not use the files in this repository except in
# // compliance with the License as modified.
# // You may obtain a copy of the License at http://www.apache.org/licenses/LICENSE-2.0
# //
# // Modified Terms:
# //
# //    1) For the purpose of the patent license granted to you in Section 3 of the
# //    License, the "Work" hereby includes implementations of the work of authorship
# //    in physical form.
# //
# //    2) Notwithstanding any terms to the contrary in the License, any licenses
# //    necessary for implementation of the Work that are available from OpenPOWER
# //    via the Power ISA End User License Agreement (EULA) are explicitly excluded
# //    hereunder, and may be obtained from OpenPOWER under the terms and conditions
# //    of the EULA.
# //
# // Unless required by applicable law or agreed to in writing, the reference design
# // distributed under the License is distributed on an "AS IS" BASIS, WITHOUT
# // WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. See the License
# // for the specific language governing permissions and limitations under the License.
# //
# // Additional rights, including the ability to physically implement a softcore that
# // is compliant with the required sections of the Power ISA Specification, are
# // available at no cost under the terms of the OpenPOWER Power ISA EULA, which can be
# // obtained (along with the Power ISA) here: https://openpowerfoundation.org.
#
#
# //
# //  Description:  Reload Data Arbiter Control
# //
# //*****************************************************************************

# dev/verilog/work/lq_ldq_relq.v:38 (fixed configuration)
class LqLdqRelq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_ldq_relq"
  end

  input :ldq_rel0_stg_act
  input :ldq_rel1_stg_act
  input :ldqe_ctrl_act, width: 8
  input :ldq_rel0_arb_sent, width: 8
  input :ldq_rel0_beat_upd, width: 8
  input :ldq_rel0_arr_wren
  input :ldq_rel0_rdat_qw, width: 3
  input :ldq_rel1_cTag, width: 4
  input :ldq_rel1_dbeat_val, width: 8
  input :ldq_rel1_beats_home, width: 8
  input :ldq_rel2_entrySent, width: 8
  input :ldq_rel2_blk_req
  input :ldq_rel2_sentL1, width: 8
  input :ldq_rel2_sentL1_blk, width: 8
  input :ldqe_rel_eccdet, width: 8
  input :ldqe_rst_eccdet, width: 8
  input :ldq_rel0_rdat_sel
  input :arb_ldq_rel2_wrt_data, width: 144
  output :ldq_rel0_arb_val
  output :ldq_rel0_arb_qw, width: 3
  output :ldq_rel0_arb_cTag, width: 4
  output :ldq_rel0_arb_thresh
  output :ldq_rel2_rdat_perr
  output :ldq_rel3_rdat_par_err
  output :ldqe_rel_rdat_perr, width: 8
  output :ldq_arb_rel2_rdat_sel
  output :ldq_arb_rel2_rd_data, width: 144
  input :pc_lq_inj_relq_parity
  input :spr_lsucr0_lca_ovrd, width: 3
  input :bo_enable_2
  input :clkoff_dc_b
  input :g8t_clkoff_dc_b
  input :g8t_d_mode_dc
  input :g8t_delay_lclkr_dc, width: 5
  input :g8t_mpw1_dc_b, width: 5
  input :g8t_mpw2_dc_b
  input :pc_lq_ccflush_dc
  input :an_ac_scan_dis_dc_b
  input :an_ac_scan_diag_dc
  input :an_ac_lbist_ary_wrt_thru_dc
  input :pc_lq_abist_ena_dc
  input :pc_lq_abist_raw_dc_b
  input :pc_lq_abist_wl64_comp_ena
  input :pc_lq_abist_raddr_0, width: 6
  input :pc_lq_abist_g8t_wenb
  input :pc_lq_abist_g8t1p_renb_0
  input :pc_lq_abist_g8t_dcomp, width: 4
  input :pc_lq_abist_g8t_bw_1
  input :pc_lq_abist_g8t_bw_0
  input :pc_lq_abist_di_0, width: 4
  input :pc_lq_abist_waddr_0, width: 6
  input :pc_lq_bo_unload
  input :pc_lq_bo_repair
  input :pc_lq_bo_reset
  input :pc_lq_bo_shdata
  input :pc_lq_bo_select, width: 2
  output :lq_pc_bo_fail, width: 2
  output :lq_pc_bo_diagout, width: 2
  input :vcs
  input :vdd
  input :gnd
  input :clk
  input :rst
  input :sg_0
  input :func_sl_thold_0_b
  input :func_sl_force
  input :abst_sl_thold_0
  input :ary_nsl_thold_0
  input :time_sl_thold_0
  input :repr_sl_thold_0
  input :bolt_sl_thold_0
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :scan_in
  input :abst_scan_in
  input :time_scan_in
  input :repr_scan_in
  output :scan_out
  output :abst_scan_out
  output :time_scan_out
  output :repr_scan_out

  wire :ldqe_rel_datSet, width: 64
  wire :ldqe_rel_datClr, width: 64
  wire :ldqe_rel_datRet_d, width: 64
  wire :ldqe_rel_datRet_q, width: 64
  wire :ldq_rel1_beat_upd_d, width: 8
  wire :ldq_rel1_beat_upd_q, width: 8
  wire :ldq_rel2_beat_upd_d, width: 8
  wire :ldq_rel2_beat_upd_q, width: 8
  wire :ldqe_relAttempts_ctrl, width: 16
  wire :ldqe_relAttempts_decr, width: 24
  wire :ldqe_relAttempts_d, width: 24
  wire :ldqe_relAttempts_q, width: 24
  wire :ldqe_relAttempts_done, width: 8
  wire :ldqe_relThreshold_met, width: 8
  wire :ldq_rel0_arb_beats, width: 64
  wire :ldq_rel1_arb_beats, width: 64
  wire :ldq_rel2_arb_beats, width: 64
  wire :ldqe_relBeats_val, width: 8
  wire :ldqe_relBeats_avail, width: 64
  wire :ldqe_relBeats_nxt, width: 64
  wire :ldqe_relBeats, width: 24
  wire :ldq_rel1_arb_sent_d, width: 8
  wire :ldq_rel1_arb_sent_q, width: 8
  wire :ldq_rel0_arb_val_d
  wire :ldq_rel0_arb_val_q
  wire :ldq_rel_arb_entry, width: 8
  wire :ldq_rel0_arb_qw_d, width: 3
  wire :ldq_rel0_arb_qw_q, width: 3
  wire :ldq_rel0_arb_cTag_d, width: 4
  wire :ldq_rel0_arb_cTag_q, width: 4
  wire :ldq_rel0_arb_thresh_d
  wire :ldq_rel0_arb_thresh_q
  wire :rel_grpEntry_val, width: 8
  wire :rel_grpEntry_sel, width: 8
  wire :rel_grpEntry_sent, width: 2
  wire :rel_grpEntry_last_sel_d, width: 8
  wire :rel_grpEntry_last_sel_q, width: 8
  wire :rel_grpEntry_qw, width: 6
  wire :rel_grpEntry_thresh, width: 2
  wire :rel_group_val, width: 4
  wire :rel_group_sel, width: 4
  wire :rel_arb_sentL1
  wire :rel_group_last_sel_d, width: 4
  wire :rel_group_last_sel_q, width: 4
  wire :ldqe_rel_sel, width: 8
  wire :ldq_rel1_rdat_sel_d
  wire :ldq_rel1_rdat_sel_q
  wire :ldq_rel2_rdat_sel_d
  wire :ldq_rel2_rdat_sel_q
  wire :ldq_rel2_rdat_par_err
  wire :ldq_rel3_rdat_par_err_d
  wire :ldq_rel3_rdat_par_err_q
  wire :ldq_rel2_arb_sent, width: 8
  wire :ldqe_rel_rdat_perr_sel, width: 16
  wire :ldqe_rel_rdat_perr_d, width: 8
  wire :ldqe_rel_rdat_perr_q, width: 8
  wire :ldq_rel1_rdat_qw_d, width: 3
  wire :ldq_rel1_rdat_qw_q, width: 3
  wire :ldq_rel1_arr_wren_d
  wire :ldq_rel1_arr_wren_q
  wire :ldq_rel2_arr_wren_d
  wire :ldq_rel2_arr_wren_q
  wire :ldq_rel2_arr_wren
  wire :ldq_rel2_arr_waddr, width: 7
  wire :ldq_rel2_arr_waddr_d, width: 7
  wire :ldq_rel2_arr_waddr_q, width: 7
  wire :ldq_rel0_arr_rd_act
  wire :ldq_rel0_arr_raddr, width: 7
  wire :rdat_rel2_rd_data, width: 144
  wire :rel2_rd_data, width: 144
  wire :rel2_rdat_par_byte, width: 16
  wire :rel2_rdat_par_err
  wire :inj_relq_parity_d
  wire :inj_relq_parity_q
  wire :tiup
  wire :tidn
  wire :siv, width: 157
  wire :sov, width: 157
  wire :rdat_scan_in
  wire :rdat_scan_out
  wire :unused
  wire :ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_act
  wire :ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_scin, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_din, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_scout, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_act
  wire :ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_scin, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_din, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_scout, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_act
  wire :ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_scin, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_din, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_scout, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_act
  wire :ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_scin, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_din, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_scout, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_act
  wire :ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_scin, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_din, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_scout, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_act
  wire :ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_scin, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_din, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_scout, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_act
  wire :ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_scin, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_din, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_scout, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_act
  wire :ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_scin, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_din, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_scout, width: 8
  wire :ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout, width: 8
  wire :ldq_rel1_beat_upd_reg_scin, width: 8
  wire :ldq_rel1_beat_upd_reg_scout, width: 8
  wire :ldq_rel2_beat_upd_reg_scin, width: 8
  wire :ldq_rel2_beat_upd_reg_scout, width: 8
  wire :ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_act
  wire :ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_scin, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_din, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_scout, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_dout, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_act
  wire :ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_scin, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_din, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_scout, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_dout, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_act
  wire :ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_scin, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_din, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_scout, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_dout, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_act
  wire :ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_scin, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_din, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_scout, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_dout, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_act
  wire :ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_scin, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_din, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_scout, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_dout, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_act
  wire :ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_scin, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_din, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_scout, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_dout, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_act
  wire :ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_scin, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_din, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_scout, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_dout, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_act
  wire :ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_scin, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_din, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_scout, width: 3
  wire :ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_dout, width: 3
  wire :ldq_rel1_arb_sent_reg_scin, width: 8
  wire :ldq_rel1_arb_sent_reg_scout, width: 8
  wire :ldq_rel0_arb_val_reg_scin
  wire :ldq_rel0_arb_val_reg_scout
  wire :ldq_rel0_arb_qw_reg_scin, width: 3
  wire :ldq_rel0_arb_qw_reg_scout, width: 3
  wire :ldq_rel0_arb_thresh_reg_scin
  wire :ldq_rel0_arb_thresh_reg_scout
  wire :ldq_rel0_arb_cTag_reg_scin, width: 4
  wire :ldq_rel0_arb_cTag_reg_scout, width: 4
  wire :rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_scin, width: 4
  wire :rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_din, width: 4
  wire :rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_scout, width: 4
  wire :rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout, width: 4
  wire :rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_scin, width: 4
  wire :rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_din, width: 4
  wire :rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_scout, width: 4
  wire :rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout, width: 4
  wire :rel_group_last_sel_reg_scin, width: 4
  wire :rel_group_last_sel_reg_scout, width: 4
  wire :ldq_rel1_rdat_sel_reg_scin
  wire :ldq_rel1_rdat_sel_reg_scout
  wire :ldq_rel2_rdat_sel_reg_scin
  wire :ldq_rel2_rdat_sel_reg_scout
  wire :ldq_rel3_rdat_par_err_reg_scin
  wire :ldq_rel3_rdat_par_err_reg_scout
  wire :ldqe_rel_rdat_perr_reg_scin, width: 8
  wire :ldqe_rel_rdat_perr_reg_scout, width: 8
  wire :ldq_rel1_arr_wren_reg_scin
  wire :ldq_rel1_arr_wren_reg_scout
  wire :ldq_rel2_arr_wren_reg_scin
  wire :ldq_rel2_arr_wren_reg_scout
  wire :ldq_rel2_arr_waddr_reg_scin, width: 7
  wire :ldq_rel2_arr_waddr_reg_scout, width: 7
  wire :ldq_rel1_rdat_qw_reg_scin, width: 3
  wire :ldq_rel1_rdat_qw_reg_scout, width: 3
  wire :inj_relq_parity_reg_scin
  wire :inj_relq_parity_reg_scout
  wire :ldqe_rel_datSet_7_0, width: 8
  wire :ldqe_rel_datSet_15_8, width: 8
  wire :ldqe_rel_datSet_23_16, width: 8
  wire :ldqe_rel_datSet_31_24, width: 8
  wire :ldqe_rel_datSet_39_32, width: 8
  wire :ldqe_rel_datSet_47_40, width: 8
  wire :ldqe_rel_datSet_55_48, width: 8
  wire :ldqe_rel_datSet_63_56, width: 8
  wire :ldqe_rel_datClr_0_0
  wire :ldqe_rel_datClr_1_1
  wire :ldqe_rel_datClr_2_2
  wire :ldqe_rel_datClr_3_3
  wire :ldqe_rel_datClr_4_4
  wire :ldqe_rel_datClr_5_5
  wire :ldqe_rel_datClr_6_6
  wire :ldqe_rel_datClr_7_7
  wire :ldqe_rel_datClr_8_8
  wire :ldqe_rel_datClr_9_9
  wire :ldqe_rel_datClr_10_10
  wire :ldqe_rel_datClr_11_11
  wire :ldqe_rel_datClr_12_12
  wire :ldqe_rel_datClr_13_13
  wire :ldqe_rel_datClr_14_14
  wire :ldqe_rel_datClr_15_15
  wire :ldqe_rel_datClr_16_16
  wire :ldqe_rel_datClr_17_17
  wire :ldqe_rel_datClr_18_18
  wire :ldqe_rel_datClr_19_19
  wire :ldqe_rel_datClr_20_20
  wire :ldqe_rel_datClr_21_21
  wire :ldqe_rel_datClr_22_22
  wire :ldqe_rel_datClr_23_23
  wire :ldqe_rel_datClr_24_24
  wire :ldqe_rel_datClr_25_25
  wire :ldqe_rel_datClr_26_26
  wire :ldqe_rel_datClr_27_27
  wire :ldqe_rel_datClr_28_28
  wire :ldqe_rel_datClr_29_29
  wire :ldqe_rel_datClr_30_30
  wire :ldqe_rel_datClr_31_31
  wire :ldqe_rel_datClr_32_32
  wire :ldqe_rel_datClr_33_33
  wire :ldqe_rel_datClr_34_34
  wire :ldqe_rel_datClr_35_35
  wire :ldqe_rel_datClr_36_36
  wire :ldqe_rel_datClr_37_37
  wire :ldqe_rel_datClr_38_38
  wire :ldqe_rel_datClr_39_39
  wire :ldqe_rel_datClr_40_40
  wire :ldqe_rel_datClr_41_41
  wire :ldqe_rel_datClr_42_42
  wire :ldqe_rel_datClr_43_43
  wire :ldqe_rel_datClr_44_44
  wire :ldqe_rel_datClr_45_45
  wire :ldqe_rel_datClr_46_46
  wire :ldqe_rel_datClr_47_47
  wire :ldqe_rel_datClr_48_48
  wire :ldqe_rel_datClr_49_49
  wire :ldqe_rel_datClr_50_50
  wire :ldqe_rel_datClr_51_51
  wire :ldqe_rel_datClr_52_52
  wire :ldqe_rel_datClr_53_53
  wire :ldqe_rel_datClr_54_54
  wire :ldqe_rel_datClr_55_55
  wire :ldqe_rel_datClr_56_56
  wire :ldqe_rel_datClr_57_57
  wire :ldqe_rel_datClr_58_58
  wire :ldqe_rel_datClr_59_59
  wire :ldqe_rel_datClr_60_60
  wire :ldqe_rel_datClr_61_61
  wire :ldqe_rel_datClr_62_62
  wire :ldqe_rel_datClr_63_63
  wire :ldqe_rel_datRet_d_0_0
  wire :ldqe_rel_datRet_d_1_1
  wire :ldqe_rel_datRet_d_2_2
  wire :ldqe_rel_datRet_d_3_3
  wire :ldqe_rel_datRet_d_4_4
  wire :ldqe_rel_datRet_d_5_5
  wire :ldqe_rel_datRet_d_6_6
  wire :ldqe_rel_datRet_d_7_7
  wire :ldqe_rel_datRet_d_8_8
  wire :ldqe_rel_datRet_d_9_9
  wire :ldqe_rel_datRet_d_10_10
  wire :ldqe_rel_datRet_d_11_11
  wire :ldqe_rel_datRet_d_12_12
  wire :ldqe_rel_datRet_d_13_13
  wire :ldqe_rel_datRet_d_14_14
  wire :ldqe_rel_datRet_d_15_15
  wire :ldqe_rel_datRet_d_16_16
  wire :ldqe_rel_datRet_d_17_17
  wire :ldqe_rel_datRet_d_18_18
  wire :ldqe_rel_datRet_d_19_19
  wire :ldqe_rel_datRet_d_20_20
  wire :ldqe_rel_datRet_d_21_21
  wire :ldqe_rel_datRet_d_22_22
  wire :ldqe_rel_datRet_d_23_23
  wire :ldqe_rel_datRet_d_24_24
  wire :ldqe_rel_datRet_d_25_25
  wire :ldqe_rel_datRet_d_26_26
  wire :ldqe_rel_datRet_d_27_27
  wire :ldqe_rel_datRet_d_28_28
  wire :ldqe_rel_datRet_d_29_29
  wire :ldqe_rel_datRet_d_30_30
  wire :ldqe_rel_datRet_d_31_31
  wire :ldqe_rel_datRet_d_32_32
  wire :ldqe_rel_datRet_d_33_33
  wire :ldqe_rel_datRet_d_34_34
  wire :ldqe_rel_datRet_d_35_35
  wire :ldqe_rel_datRet_d_36_36
  wire :ldqe_rel_datRet_d_37_37
  wire :ldqe_rel_datRet_d_38_38
  wire :ldqe_rel_datRet_d_39_39
  wire :ldqe_rel_datRet_d_40_40
  wire :ldqe_rel_datRet_d_41_41
  wire :ldqe_rel_datRet_d_42_42
  wire :ldqe_rel_datRet_d_43_43
  wire :ldqe_rel_datRet_d_44_44
  wire :ldqe_rel_datRet_d_45_45
  wire :ldqe_rel_datRet_d_46_46
  wire :ldqe_rel_datRet_d_47_47
  wire :ldqe_rel_datRet_d_48_48
  wire :ldqe_rel_datRet_d_49_49
  wire :ldqe_rel_datRet_d_50_50
  wire :ldqe_rel_datRet_d_51_51
  wire :ldqe_rel_datRet_d_52_52
  wire :ldqe_rel_datRet_d_53_53
  wire :ldqe_rel_datRet_d_54_54
  wire :ldqe_rel_datRet_d_55_55
  wire :ldqe_rel_datRet_d_56_56
  wire :ldqe_rel_datRet_d_57_57
  wire :ldqe_rel_datRet_d_58_58
  wire :ldqe_rel_datRet_d_59_59
  wire :ldqe_rel_datRet_d_60_60
  wire :ldqe_rel_datRet_d_61_61
  wire :ldqe_rel_datRet_d_62_62
  wire :ldqe_rel_datRet_d_63_63
  wire :ldqe_relAttempts_ctrl_1_0, width: 2
  wire :ldqe_relAttempts_ctrl_3_2, width: 2
  wire :ldqe_relAttempts_ctrl_5_4, width: 2
  wire :ldqe_relAttempts_ctrl_7_6, width: 2
  wire :ldqe_relAttempts_ctrl_9_8, width: 2
  wire :ldqe_relAttempts_ctrl_11_10, width: 2
  wire :ldqe_relAttempts_ctrl_13_12, width: 2
  wire :ldqe_relAttempts_ctrl_15_14, width: 2
  wire :ldqe_relAttempts_decr_2_0, width: 3
  wire :ldqe_relAttempts_decr_5_3, width: 3
  wire :ldqe_relAttempts_decr_8_6, width: 3
  wire :ldqe_relAttempts_decr_11_9, width: 3
  wire :ldqe_relAttempts_decr_14_12, width: 3
  wire :ldqe_relAttempts_decr_17_15, width: 3
  wire :ldqe_relAttempts_decr_20_18, width: 3
  wire :ldqe_relAttempts_decr_23_21, width: 3
  wire :ldqe_relAttempts_d_2_0, width: 3
  wire :ldqe_relAttempts_d_5_3, width: 3
  wire :ldqe_relAttempts_d_8_6, width: 3
  wire :ldqe_relAttempts_d_11_9, width: 3
  wire :ldqe_relAttempts_d_14_12, width: 3
  wire :ldqe_relAttempts_d_17_15, width: 3
  wire :ldqe_relAttempts_d_20_18, width: 3
  wire :ldqe_relAttempts_d_23_21, width: 3
  wire :ldqe_relAttempts_done_0_0
  wire :ldqe_relAttempts_done_1_1
  wire :ldqe_relAttempts_done_2_2
  wire :ldqe_relAttempts_done_3_3
  wire :ldqe_relAttempts_done_4_4
  wire :ldqe_relAttempts_done_5_5
  wire :ldqe_relAttempts_done_6_6
  wire :ldqe_relAttempts_done_7_7
  wire :ldqe_relThreshold_met_0_0
  wire :ldqe_relThreshold_met_1_1
  wire :ldqe_relThreshold_met_2_2
  wire :ldqe_relThreshold_met_3_3
  wire :ldqe_relThreshold_met_4_4
  wire :ldqe_relThreshold_met_5_5
  wire :ldqe_relThreshold_met_6_6
  wire :ldqe_relThreshold_met_7_7
  wire :ldq_rel1_arb_sent_d_0_0
  wire :ldq_rel1_arb_sent_d_1_1
  wire :ldq_rel1_arb_sent_d_2_2
  wire :ldq_rel1_arb_sent_d_3_3
  wire :ldq_rel1_arb_sent_d_4_4
  wire :ldq_rel1_arb_sent_d_5_5
  wire :ldq_rel1_arb_sent_d_6_6
  wire :ldq_rel1_arb_sent_d_7_7
  wire :ldq_rel0_arb_beats_7_0, width: 8
  wire :ldq_rel0_arb_beats_15_8, width: 8
  wire :ldq_rel0_arb_beats_23_16, width: 8
  wire :ldq_rel0_arb_beats_31_24, width: 8
  wire :ldq_rel0_arb_beats_39_32, width: 8
  wire :ldq_rel0_arb_beats_47_40, width: 8
  wire :ldq_rel0_arb_beats_55_48, width: 8
  wire :ldq_rel0_arb_beats_63_56, width: 8
  wire :ldq_rel1_arb_beats_7_0, width: 8
  wire :ldq_rel1_arb_beats_15_8, width: 8
  wire :ldq_rel1_arb_beats_23_16, width: 8
  wire :ldq_rel1_arb_beats_31_24, width: 8
  wire :ldq_rel1_arb_beats_39_32, width: 8
  wire :ldq_rel1_arb_beats_47_40, width: 8
  wire :ldq_rel1_arb_beats_55_48, width: 8
  wire :ldq_rel1_arb_beats_63_56, width: 8
  wire :ldq_rel2_arb_beats_7_0, width: 8
  wire :ldq_rel2_arb_beats_15_8, width: 8
  wire :ldq_rel2_arb_beats_23_16, width: 8
  wire :ldq_rel2_arb_beats_31_24, width: 8
  wire :ldq_rel2_arb_beats_39_32, width: 8
  wire :ldq_rel2_arb_beats_47_40, width: 8
  wire :ldq_rel2_arb_beats_55_48, width: 8
  wire :ldq_rel2_arb_beats_63_56, width: 8
  wire :ldqe_relBeats_avail_7_0, width: 8
  wire :ldqe_relBeats_avail_15_8, width: 8
  wire :ldqe_relBeats_avail_23_16, width: 8
  wire :ldqe_relBeats_avail_31_24, width: 8
  wire :ldqe_relBeats_avail_39_32, width: 8
  wire :ldqe_relBeats_avail_47_40, width: 8
  wire :ldqe_relBeats_avail_55_48, width: 8
  wire :ldqe_relBeats_avail_63_56, width: 8
  wire :ldqe_relBeats_val_0_0
  wire :ldqe_relBeats_val_1_1
  wire :ldqe_relBeats_val_2_2
  wire :ldqe_relBeats_val_3_3
  wire :ldqe_relBeats_val_4_4
  wire :ldqe_relBeats_val_5_5
  wire :ldqe_relBeats_val_6_6
  wire :ldqe_relBeats_val_7_7
  wire :ldqe_relBeats_nxt_0_0
  wire :ldqe_relBeats_nxt_1_1
  wire :ldqe_relBeats_nxt_2_2
  wire :ldqe_relBeats_nxt_3_3
  wire :ldqe_relBeats_nxt_4_4
  wire :ldqe_relBeats_nxt_5_5
  wire :ldqe_relBeats_nxt_6_6
  wire :ldqe_relBeats_nxt_7_7
  wire :ldqe_relBeats_nxt_8_8
  wire :ldqe_relBeats_nxt_9_9
  wire :ldqe_relBeats_nxt_10_10
  wire :ldqe_relBeats_nxt_11_11
  wire :ldqe_relBeats_nxt_12_12
  wire :ldqe_relBeats_nxt_13_13
  wire :ldqe_relBeats_nxt_14_14
  wire :ldqe_relBeats_nxt_15_15
  wire :ldqe_relBeats_nxt_16_16
  wire :ldqe_relBeats_nxt_17_17
  wire :ldqe_relBeats_nxt_18_18
  wire :ldqe_relBeats_nxt_19_19
  wire :ldqe_relBeats_nxt_20_20
  wire :ldqe_relBeats_nxt_21_21
  wire :ldqe_relBeats_nxt_22_22
  wire :ldqe_relBeats_nxt_23_23
  wire :ldqe_relBeats_nxt_24_24
  wire :ldqe_relBeats_nxt_25_25
  wire :ldqe_relBeats_nxt_26_26
  wire :ldqe_relBeats_nxt_27_27
  wire :ldqe_relBeats_nxt_28_28
  wire :ldqe_relBeats_nxt_29_29
  wire :ldqe_relBeats_nxt_30_30
  wire :ldqe_relBeats_nxt_31_31
  wire :ldqe_relBeats_nxt_32_32
  wire :ldqe_relBeats_nxt_33_33
  wire :ldqe_relBeats_nxt_34_34
  wire :ldqe_relBeats_nxt_35_35
  wire :ldqe_relBeats_nxt_36_36
  wire :ldqe_relBeats_nxt_37_37
  wire :ldqe_relBeats_nxt_38_38
  wire :ldqe_relBeats_nxt_39_39
  wire :ldqe_relBeats_nxt_40_40
  wire :ldqe_relBeats_nxt_41_41
  wire :ldqe_relBeats_nxt_42_42
  wire :ldqe_relBeats_nxt_43_43
  wire :ldqe_relBeats_nxt_44_44
  wire :ldqe_relBeats_nxt_45_45
  wire :ldqe_relBeats_nxt_46_46
  wire :ldqe_relBeats_nxt_47_47
  wire :ldqe_relBeats_nxt_48_48
  wire :ldqe_relBeats_nxt_49_49
  wire :ldqe_relBeats_nxt_50_50
  wire :ldqe_relBeats_nxt_51_51
  wire :ldqe_relBeats_nxt_52_52
  wire :ldqe_relBeats_nxt_53_53
  wire :ldqe_relBeats_nxt_54_54
  wire :ldqe_relBeats_nxt_55_55
  wire :ldqe_relBeats_nxt_56_56
  wire :ldqe_relBeats_nxt_57_57
  wire :ldqe_relBeats_nxt_58_58
  wire :ldqe_relBeats_nxt_59_59
  wire :ldqe_relBeats_nxt_60_60
  wire :ldqe_relBeats_nxt_61_61
  wire :ldqe_relBeats_nxt_62_62
  wire :ldqe_relBeats_nxt_63_63
  wire :ldqe_relBeats_2_0, width: 3
  wire :ldqe_relBeats_5_3, width: 3
  wire :ldqe_relBeats_8_6, width: 3
  wire :ldqe_relBeats_11_9, width: 3
  wire :ldqe_relBeats_14_12, width: 3
  wire :ldqe_relBeats_17_15, width: 3
  wire :ldqe_relBeats_20_18, width: 3
  wire :ldqe_relBeats_23_21, width: 3
  wire :ldq_rel2_arb_sent_0_0
  wire :ldq_rel2_arb_sent_1_1
  wire :ldq_rel2_arb_sent_2_2
  wire :ldq_rel2_arb_sent_3_3
  wire :ldq_rel2_arb_sent_4_4
  wire :ldq_rel2_arb_sent_5_5
  wire :ldq_rel2_arb_sent_6_6
  wire :ldq_rel2_arb_sent_7_7
  wire :ldqe_rel_rdat_perr_sel_1_0, width: 2
  wire :ldqe_rel_rdat_perr_sel_3_2, width: 2
  wire :ldqe_rel_rdat_perr_sel_5_4, width: 2
  wire :ldqe_rel_rdat_perr_sel_7_6, width: 2
  wire :ldqe_rel_rdat_perr_sel_9_8, width: 2
  wire :ldqe_rel_rdat_perr_sel_11_10, width: 2
  wire :ldqe_rel_rdat_perr_sel_13_12, width: 2
  wire :ldqe_rel_rdat_perr_sel_15_14, width: 2
  wire :ldqe_rel_rdat_perr_d_0_0
  wire :ldqe_rel_rdat_perr_d_1_1
  wire :ldqe_rel_rdat_perr_d_2_2
  wire :ldqe_rel_rdat_perr_d_3_3
  wire :ldqe_rel_rdat_perr_d_4_4
  wire :ldqe_rel_rdat_perr_d_5_5
  wire :ldqe_rel_rdat_perr_d_6_6
  wire :ldqe_rel_rdat_perr_d_7_7
  wire :ldq_rel_arb_entry_0_0
  wire :ldq_rel_arb_entry_1_1
  wire :ldq_rel_arb_entry_2_2
  wire :ldq_rel_arb_entry_3_3
  wire :ldq_rel_arb_entry_4_4
  wire :ldq_rel_arb_entry_5_5
  wire :ldq_rel_arb_entry_6_6
  wire :ldq_rel_arb_entry_7_7
  wire :rel_grpEntry_val_3_0, width: 4
  wire :rel_grpEntry_val_7_4, width: 4
  wire :rel_grpEntry_sel_0_0
  wire :rel_grpEntry_sel_1_1
  wire :rel_grpEntry_sel_2_2
  wire :rel_grpEntry_sel_3_3
  wire :rel_grpEntry_sel_4_4
  wire :rel_grpEntry_sel_5_5
  wire :rel_grpEntry_sel_6_6
  wire :rel_grpEntry_sel_7_7
  wire :rel_grpEntry_sent_0_0
  wire :rel_grpEntry_sent_1_1
  wire :rel_grpEntry_last_sel_d_3_0, width: 4
  wire :rel_grpEntry_last_sel_d_7_4, width: 4
  wire :rel_grpEntry_qw_2_0, width: 3
  wire :rel_grpEntry_qw_5_3, width: 3
  wire :rel_grpEntry_thresh_0_0
  wire :rel_grpEntry_thresh_1_1
  wire :rel_group_val_2_2
  wire :rel_group_val_3_3
  wire :rel_group_sel_0_0
  wire :rel_group_sel_1_1
  wire :rel_group_sel_2_2
  wire :rel_group_sel_3_3
  wire :ldqe_rel_sel_0_0
  wire :ldqe_rel_sel_1_1
  wire :ldqe_rel_sel_2_2
  wire :ldqe_rel_sel_3_3
  wire :ldqe_rel_sel_4_4
  wire :ldqe_rel_sel_5_5
  wire :ldqe_rel_sel_6_6
  wire :ldqe_rel_sel_7_7
  wire :rel2_rdat_par_byte_0_0
  wire :rel2_rdat_par_byte_1_1
  wire :rel2_rdat_par_byte_2_2
  wire :rel2_rdat_par_byte_3_3
  wire :rel2_rdat_par_byte_4_4
  wire :rel2_rdat_par_byte_5_5
  wire :rel2_rdat_par_byte_6_6
  wire :rel2_rdat_par_byte_7_7
  wire :rel2_rdat_par_byte_8_8
  wire :rel2_rdat_par_byte_9_9
  wire :rel2_rdat_par_byte_10_10
  wire :rel2_rdat_par_byte_11_11
  wire :rel2_rdat_par_byte_12_12
  wire :rel2_rdat_par_byte_13_13
  wire :rel2_rdat_par_byte_14_14
  wire :rel2_rdat_par_byte_15_15

  instance :ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg, TriRlmregP16
  port :vdd => [:ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg, :vd]
  port :gnd => [:ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg, :gd]
  port :clk => [:ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg, :clk]
  port :rst => [:ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg, :rst]
  port :ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_act => [:ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg, :act]
  port :func_sl_force => [:ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg, :force_t]
  port :func_sl_thold_0_b => [:ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg, :thold_b]
  port :d_mode_dc => [:ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg, :d_mode]
  port :sg_0 => [:ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg, :sg]
  port :delay_lclkr_dc => [:ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg, :mpw2_b]
  port :ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_scin => [:ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg, :scin]
  port :ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_din => [:ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg, :din]
  port [:ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg, :scout] => :ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_scout
  port [:ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg, :dout] => :ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout

  instance :ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg, TriRlmregP16
  port :vdd => [:ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg, :vd]
  port :gnd => [:ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg, :gd]
  port :clk => [:ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg, :clk]
  port :rst => [:ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg, :rst]
  port :ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_act => [:ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg, :act]
  port :func_sl_force => [:ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg, :force_t]
  port :func_sl_thold_0_b => [:ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg, :thold_b]
  port :d_mode_dc => [:ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg, :d_mode]
  port :sg_0 => [:ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg, :sg]
  port :delay_lclkr_dc => [:ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg, :mpw2_b]
  port :ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_scin => [:ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg, :scin]
  port :ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_din => [:ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg, :din]
  port [:ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg, :scout] => :ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_scout
  port [:ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg, :dout] => :ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout

  instance :ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg, TriRlmregP16
  port :vdd => [:ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg, :vd]
  port :gnd => [:ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg, :gd]
  port :clk => [:ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg, :clk]
  port :rst => [:ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg, :rst]
  port :ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_act => [:ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg, :act]
  port :func_sl_force => [:ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg, :force_t]
  port :func_sl_thold_0_b => [:ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg, :thold_b]
  port :d_mode_dc => [:ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg, :d_mode]
  port :sg_0 => [:ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg, :sg]
  port :delay_lclkr_dc => [:ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg, :mpw2_b]
  port :ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_scin => [:ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg, :scin]
  port :ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_din => [:ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg, :din]
  port [:ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg, :scout] => :ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_scout
  port [:ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg, :dout] => :ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout

  instance :ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg, TriRlmregP16
  port :vdd => [:ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg, :vd]
  port :gnd => [:ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg, :gd]
  port :clk => [:ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg, :clk]
  port :rst => [:ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg, :rst]
  port :ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_act => [:ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg, :act]
  port :func_sl_force => [:ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg, :force_t]
  port :func_sl_thold_0_b => [:ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg, :thold_b]
  port :d_mode_dc => [:ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg, :d_mode]
  port :sg_0 => [:ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg, :sg]
  port :delay_lclkr_dc => [:ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg, :mpw2_b]
  port :ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_scin => [:ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg, :scin]
  port :ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_din => [:ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg, :din]
  port [:ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg, :scout] => :ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_scout
  port [:ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg, :dout] => :ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout

  instance :ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg, TriRlmregP16
  port :vdd => [:ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg, :vd]
  port :gnd => [:ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg, :gd]
  port :clk => [:ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg, :clk]
  port :rst => [:ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg, :rst]
  port :ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_act => [:ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg, :act]
  port :func_sl_force => [:ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg, :force_t]
  port :func_sl_thold_0_b => [:ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg, :thold_b]
  port :d_mode_dc => [:ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg, :d_mode]
  port :sg_0 => [:ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg, :sg]
  port :delay_lclkr_dc => [:ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg, :mpw2_b]
  port :ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_scin => [:ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg, :scin]
  port :ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_din => [:ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg, :din]
  port [:ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg, :scout] => :ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_scout
  port [:ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg, :dout] => :ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout

  instance :ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg, TriRlmregP16
  port :vdd => [:ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg, :vd]
  port :gnd => [:ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg, :gd]
  port :clk => [:ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg, :clk]
  port :rst => [:ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg, :rst]
  port :ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_act => [:ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg, :act]
  port :func_sl_force => [:ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg, :force_t]
  port :func_sl_thold_0_b => [:ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg, :thold_b]
  port :d_mode_dc => [:ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg, :d_mode]
  port :sg_0 => [:ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg, :sg]
  port :delay_lclkr_dc => [:ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg, :mpw2_b]
  port :ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_scin => [:ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg, :scin]
  port :ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_din => [:ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg, :din]
  port [:ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg, :scout] => :ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_scout
  port [:ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg, :dout] => :ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout

  instance :ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg, TriRlmregP16
  port :vdd => [:ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg, :vd]
  port :gnd => [:ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg, :gd]
  port :clk => [:ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg, :clk]
  port :rst => [:ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg, :rst]
  port :ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_act => [:ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg, :act]
  port :func_sl_force => [:ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg, :force_t]
  port :func_sl_thold_0_b => [:ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg, :thold_b]
  port :d_mode_dc => [:ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg, :d_mode]
  port :sg_0 => [:ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg, :sg]
  port :delay_lclkr_dc => [:ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg, :mpw2_b]
  port :ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_scin => [:ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg, :scin]
  port :ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_din => [:ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg, :din]
  port [:ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg, :scout] => :ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_scout
  port [:ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg, :dout] => :ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout

  instance :ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg, TriRlmregP16
  port :vdd => [:ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg, :vd]
  port :gnd => [:ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg, :gd]
  port :clk => [:ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg, :clk]
  port :rst => [:ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg, :rst]
  port :ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_act => [:ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg, :act]
  port :func_sl_force => [:ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg, :force_t]
  port :func_sl_thold_0_b => [:ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg, :thold_b]
  port :d_mode_dc => [:ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg, :d_mode]
  port :sg_0 => [:ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg, :sg]
  port :delay_lclkr_dc => [:ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg, :mpw2_b]
  port :ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_scin => [:ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg, :scin]
  port :ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_din => [:ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg, :din]
  port [:ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg, :scout] => :ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_scout
  port [:ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg, :dout] => :ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout

  instance :ldq_rel1_beat_upd_reg, TriRlmregP16
  port :vdd => [:ldq_rel1_beat_upd_reg, :vd]
  port :gnd => [:ldq_rel1_beat_upd_reg, :gd]
  port :clk => [:ldq_rel1_beat_upd_reg, :clk]
  port :rst => [:ldq_rel1_beat_upd_reg, :rst]
  port :tiup => [:ldq_rel1_beat_upd_reg, :act]
  port :func_sl_force => [:ldq_rel1_beat_upd_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_rel1_beat_upd_reg, :thold_b]
  port :d_mode_dc => [:ldq_rel1_beat_upd_reg, :d_mode]
  port :sg_0 => [:ldq_rel1_beat_upd_reg, :sg]
  port :delay_lclkr_dc => [:ldq_rel1_beat_upd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_rel1_beat_upd_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_rel1_beat_upd_reg, :mpw2_b]
  port :ldq_rel1_beat_upd_reg_scin => [:ldq_rel1_beat_upd_reg, :scin]
  port :ldq_rel1_beat_upd_d => [:ldq_rel1_beat_upd_reg, :din]
  port [:ldq_rel1_beat_upd_reg, :scout] => :ldq_rel1_beat_upd_reg_scout
  port [:ldq_rel1_beat_upd_reg, :dout] => :ldq_rel1_beat_upd_q

  instance :ldq_rel2_beat_upd_reg, TriRlmregP16
  port :vdd => [:ldq_rel2_beat_upd_reg, :vd]
  port :gnd => [:ldq_rel2_beat_upd_reg, :gd]
  port :clk => [:ldq_rel2_beat_upd_reg, :clk]
  port :rst => [:ldq_rel2_beat_upd_reg, :rst]
  port :tiup => [:ldq_rel2_beat_upd_reg, :act]
  port :func_sl_force => [:ldq_rel2_beat_upd_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_rel2_beat_upd_reg, :thold_b]
  port :d_mode_dc => [:ldq_rel2_beat_upd_reg, :d_mode]
  port :sg_0 => [:ldq_rel2_beat_upd_reg, :sg]
  port :delay_lclkr_dc => [:ldq_rel2_beat_upd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_rel2_beat_upd_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_rel2_beat_upd_reg, :mpw2_b]
  port :ldq_rel2_beat_upd_reg_scin => [:ldq_rel2_beat_upd_reg, :scin]
  port :ldq_rel2_beat_upd_d => [:ldq_rel2_beat_upd_reg, :din]
  port [:ldq_rel2_beat_upd_reg, :scout] => :ldq_rel2_beat_upd_reg_scout
  port [:ldq_rel2_beat_upd_reg, :dout] => :ldq_rel2_beat_upd_q

  instance :ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg, TriRlmregP75
  port :vdd => [:ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg, :vd]
  port :gnd => [:ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg, :gd]
  port :clk => [:ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg, :clk]
  port :rst => [:ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg, :rst]
  port :ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_act => [:ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg, :act]
  port :func_sl_force => [:ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg, :force_t]
  port :func_sl_thold_0_b => [:ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg, :thold_b]
  port :d_mode_dc => [:ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg, :d_mode]
  port :sg_0 => [:ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg, :sg]
  port :delay_lclkr_dc => [:ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg, :mpw2_b]
  port :ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_scin => [:ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg, :scin]
  port :ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_din => [:ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg, :din]
  port [:ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg, :scout] => :ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_scout
  port [:ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg, :dout] => :ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_dout

  instance :ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg, TriRlmregP75
  port :vdd => [:ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg, :vd]
  port :gnd => [:ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg, :gd]
  port :clk => [:ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg, :clk]
  port :rst => [:ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg, :rst]
  port :ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_act => [:ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg, :act]
  port :func_sl_force => [:ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg, :force_t]
  port :func_sl_thold_0_b => [:ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg, :thold_b]
  port :d_mode_dc => [:ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg, :d_mode]
  port :sg_0 => [:ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg, :sg]
  port :delay_lclkr_dc => [:ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg, :mpw2_b]
  port :ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_scin => [:ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg, :scin]
  port :ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_din => [:ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg, :din]
  port [:ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg, :scout] => :ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_scout
  port [:ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg, :dout] => :ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_dout

  instance :ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg, TriRlmregP75
  port :vdd => [:ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg, :vd]
  port :gnd => [:ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg, :gd]
  port :clk => [:ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg, :clk]
  port :rst => [:ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg, :rst]
  port :ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_act => [:ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg, :act]
  port :func_sl_force => [:ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg, :force_t]
  port :func_sl_thold_0_b => [:ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg, :thold_b]
  port :d_mode_dc => [:ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg, :d_mode]
  port :sg_0 => [:ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg, :sg]
  port :delay_lclkr_dc => [:ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg, :mpw2_b]
  port :ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_scin => [:ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg, :scin]
  port :ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_din => [:ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg, :din]
  port [:ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg, :scout] => :ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_scout
  port [:ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg, :dout] => :ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_dout

  instance :ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg, TriRlmregP75
  port :vdd => [:ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg, :vd]
  port :gnd => [:ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg, :gd]
  port :clk => [:ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg, :clk]
  port :rst => [:ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg, :rst]
  port :ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_act => [:ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg, :act]
  port :func_sl_force => [:ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg, :force_t]
  port :func_sl_thold_0_b => [:ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg, :thold_b]
  port :d_mode_dc => [:ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg, :d_mode]
  port :sg_0 => [:ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg, :sg]
  port :delay_lclkr_dc => [:ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg, :mpw2_b]
  port :ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_scin => [:ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg, :scin]
  port :ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_din => [:ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg, :din]
  port [:ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg, :scout] => :ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_scout
  port [:ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg, :dout] => :ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_dout

  instance :ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg, TriRlmregP75
  port :vdd => [:ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg, :vd]
  port :gnd => [:ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg, :gd]
  port :clk => [:ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg, :clk]
  port :rst => [:ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg, :rst]
  port :ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_act => [:ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg, :act]
  port :func_sl_force => [:ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg, :force_t]
  port :func_sl_thold_0_b => [:ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg, :thold_b]
  port :d_mode_dc => [:ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg, :d_mode]
  port :sg_0 => [:ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg, :sg]
  port :delay_lclkr_dc => [:ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg, :mpw2_b]
  port :ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_scin => [:ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg, :scin]
  port :ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_din => [:ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg, :din]
  port [:ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg, :scout] => :ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_scout
  port [:ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg, :dout] => :ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_dout

  instance :ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg, TriRlmregP75
  port :vdd => [:ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg, :vd]
  port :gnd => [:ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg, :gd]
  port :clk => [:ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg, :clk]
  port :rst => [:ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg, :rst]
  port :ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_act => [:ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg, :act]
  port :func_sl_force => [:ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg, :force_t]
  port :func_sl_thold_0_b => [:ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg, :thold_b]
  port :d_mode_dc => [:ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg, :d_mode]
  port :sg_0 => [:ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg, :sg]
  port :delay_lclkr_dc => [:ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg, :mpw2_b]
  port :ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_scin => [:ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg, :scin]
  port :ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_din => [:ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg, :din]
  port [:ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg, :scout] => :ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_scout
  port [:ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg, :dout] => :ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_dout

  instance :ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg, TriRlmregP75
  port :vdd => [:ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg, :vd]
  port :gnd => [:ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg, :gd]
  port :clk => [:ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg, :clk]
  port :rst => [:ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg, :rst]
  port :ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_act => [:ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg, :act]
  port :func_sl_force => [:ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg, :force_t]
  port :func_sl_thold_0_b => [:ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg, :thold_b]
  port :d_mode_dc => [:ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg, :d_mode]
  port :sg_0 => [:ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg, :sg]
  port :delay_lclkr_dc => [:ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg, :mpw2_b]
  port :ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_scin => [:ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg, :scin]
  port :ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_din => [:ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg, :din]
  port [:ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg, :scout] => :ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_scout
  port [:ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg, :dout] => :ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_dout

  instance :ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg, TriRlmregP75
  port :vdd => [:ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg, :vd]
  port :gnd => [:ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg, :gd]
  port :clk => [:ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg, :clk]
  port :rst => [:ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg, :rst]
  port :ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_act => [:ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg, :act]
  port :func_sl_force => [:ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg, :force_t]
  port :func_sl_thold_0_b => [:ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg, :thold_b]
  port :d_mode_dc => [:ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg, :d_mode]
  port :sg_0 => [:ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg, :sg]
  port :delay_lclkr_dc => [:ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg, :mpw2_b]
  port :ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_scin => [:ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg, :scin]
  port :ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_din => [:ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg, :din]
  port [:ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg, :scout] => :ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_scout
  port [:ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg, :dout] => :ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_dout

  instance :ldq_rel1_arb_sent_reg, TriRlmregP16
  port :vdd => [:ldq_rel1_arb_sent_reg, :vd]
  port :gnd => [:ldq_rel1_arb_sent_reg, :gd]
  port :clk => [:ldq_rel1_arb_sent_reg, :clk]
  port :rst => [:ldq_rel1_arb_sent_reg, :rst]
  port :tiup => [:ldq_rel1_arb_sent_reg, :act]
  port :func_sl_force => [:ldq_rel1_arb_sent_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_rel1_arb_sent_reg, :thold_b]
  port :d_mode_dc => [:ldq_rel1_arb_sent_reg, :d_mode]
  port :sg_0 => [:ldq_rel1_arb_sent_reg, :sg]
  port :delay_lclkr_dc => [:ldq_rel1_arb_sent_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_rel1_arb_sent_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_rel1_arb_sent_reg, :mpw2_b]
  port :ldq_rel1_arb_sent_reg_scin => [:ldq_rel1_arb_sent_reg, :scin]
  port :ldq_rel1_arb_sent_d => [:ldq_rel1_arb_sent_reg, :din]
  port [:ldq_rel1_arb_sent_reg, :scout] => :ldq_rel1_arb_sent_reg_scout
  port [:ldq_rel1_arb_sent_reg, :dout] => :ldq_rel1_arb_sent_q

  instance :ldq_rel0_arb_val_reg, TriRlmlatchP
  port :vdd => [:ldq_rel0_arb_val_reg, :vd]
  port :gnd => [:ldq_rel0_arb_val_reg, :gd]
  port :clk => [:ldq_rel0_arb_val_reg, :clk]
  port :rst => [:ldq_rel0_arb_val_reg, :rst]
  port :tiup => [:ldq_rel0_arb_val_reg, :act]
  port :func_sl_force => [:ldq_rel0_arb_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_rel0_arb_val_reg, :thold_b]
  port :d_mode_dc => [:ldq_rel0_arb_val_reg, :d_mode]
  port :sg_0 => [:ldq_rel0_arb_val_reg, :sg]
  port :delay_lclkr_dc => [:ldq_rel0_arb_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_rel0_arb_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_rel0_arb_val_reg, :mpw2_b]
  port :ldq_rel0_arb_val_reg_scin => [:ldq_rel0_arb_val_reg, :scin]
  port :ldq_rel0_arb_val_d => [:ldq_rel0_arb_val_reg, :din]
  port [:ldq_rel0_arb_val_reg, :scout] => :ldq_rel0_arb_val_reg_scout
  port [:ldq_rel0_arb_val_reg, :dout] => :ldq_rel0_arb_val_q

  instance :ldq_rel0_arb_qw_reg, TriRlmregP22
  port :vdd => [:ldq_rel0_arb_qw_reg, :vd]
  port :gnd => [:ldq_rel0_arb_qw_reg, :gd]
  port :clk => [:ldq_rel0_arb_qw_reg, :clk]
  port :rst => [:ldq_rel0_arb_qw_reg, :rst]
  port :tiup => [:ldq_rel0_arb_qw_reg, :act]
  port :func_sl_force => [:ldq_rel0_arb_qw_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_rel0_arb_qw_reg, :thold_b]
  port :d_mode_dc => [:ldq_rel0_arb_qw_reg, :d_mode]
  port :sg_0 => [:ldq_rel0_arb_qw_reg, :sg]
  port :delay_lclkr_dc => [:ldq_rel0_arb_qw_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_rel0_arb_qw_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_rel0_arb_qw_reg, :mpw2_b]
  port :ldq_rel0_arb_qw_reg_scin => [:ldq_rel0_arb_qw_reg, :scin]
  port :ldq_rel0_arb_qw_d => [:ldq_rel0_arb_qw_reg, :din]
  port [:ldq_rel0_arb_qw_reg, :scout] => :ldq_rel0_arb_qw_reg_scout
  port [:ldq_rel0_arb_qw_reg, :dout] => :ldq_rel0_arb_qw_q

  instance :ldq_rel0_arb_thresh_reg, TriRlmlatchP
  port :vdd => [:ldq_rel0_arb_thresh_reg, :vd]
  port :gnd => [:ldq_rel0_arb_thresh_reg, :gd]
  port :clk => [:ldq_rel0_arb_thresh_reg, :clk]
  port :rst => [:ldq_rel0_arb_thresh_reg, :rst]
  port :tiup => [:ldq_rel0_arb_thresh_reg, :act]
  port :func_sl_force => [:ldq_rel0_arb_thresh_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_rel0_arb_thresh_reg, :thold_b]
  port :d_mode_dc => [:ldq_rel0_arb_thresh_reg, :d_mode]
  port :sg_0 => [:ldq_rel0_arb_thresh_reg, :sg]
  port :delay_lclkr_dc => [:ldq_rel0_arb_thresh_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_rel0_arb_thresh_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_rel0_arb_thresh_reg, :mpw2_b]
  port :ldq_rel0_arb_thresh_reg_scin => [:ldq_rel0_arb_thresh_reg, :scin]
  port :ldq_rel0_arb_thresh_d => [:ldq_rel0_arb_thresh_reg, :din]
  port [:ldq_rel0_arb_thresh_reg, :scout] => :ldq_rel0_arb_thresh_reg_scout
  port [:ldq_rel0_arb_thresh_reg, :dout] => :ldq_rel0_arb_thresh_q

  instance :ldq_rel0_arb_cTag_reg, TriRlmregP14
  port :vdd => [:ldq_rel0_arb_cTag_reg, :vd]
  port :gnd => [:ldq_rel0_arb_cTag_reg, :gd]
  port :clk => [:ldq_rel0_arb_cTag_reg, :clk]
  port :rst => [:ldq_rel0_arb_cTag_reg, :rst]
  port :tiup => [:ldq_rel0_arb_cTag_reg, :act]
  port :func_sl_force => [:ldq_rel0_arb_cTag_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_rel0_arb_cTag_reg, :thold_b]
  port :d_mode_dc => [:ldq_rel0_arb_cTag_reg, :d_mode]
  port :sg_0 => [:ldq_rel0_arb_cTag_reg, :sg]
  port :delay_lclkr_dc => [:ldq_rel0_arb_cTag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_rel0_arb_cTag_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_rel0_arb_cTag_reg, :mpw2_b]
  port :ldq_rel0_arb_cTag_reg_scin => [:ldq_rel0_arb_cTag_reg, :scin]
  port :ldq_rel0_arb_cTag_d => [:ldq_rel0_arb_cTag_reg, :din]
  port [:ldq_rel0_arb_cTag_reg, :scout] => :ldq_rel0_arb_cTag_reg_scout
  port [:ldq_rel0_arb_cTag_reg, :dout] => :ldq_rel0_arb_cTag_q

  instance :rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg, TriRlmregP70
  port :vdd => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg, :vd]
  port :gnd => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg, :gd]
  port :clk => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg, :clk]
  port :rst => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg, :rst]
  port :tiup => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg, :act]
  port :func_sl_force => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg, :force_t]
  port :func_sl_thold_0_b => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg, :thold_b]
  port :d_mode_dc => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg, :d_mode]
  port :sg_0 => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg, :sg]
  port :delay_lclkr_dc => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg, :mpw2_b]
  port :rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_scin => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg, :scin]
  port :rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_din => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg, :din]
  port [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg, :scout] => :rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_scout
  port [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg, :dout] => :rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout

  instance :rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg, TriRlmregP70
  port :vdd => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg, :vd]
  port :gnd => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg, :gd]
  port :clk => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg, :clk]
  port :rst => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg, :rst]
  port :tiup => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg, :act]
  port :func_sl_force => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg, :force_t]
  port :func_sl_thold_0_b => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg, :thold_b]
  port :d_mode_dc => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg, :d_mode]
  port :sg_0 => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg, :sg]
  port :delay_lclkr_dc => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg, :mpw2_b]
  port :rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_scin => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg, :scin]
  port :rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_din => [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg, :din]
  port [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg, :scout] => :rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_scout
  port [:rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg, :dout] => :rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout

  instance :rel_group_last_sel_reg, TriRlmregP70
  port :vdd => [:rel_group_last_sel_reg, :vd]
  port :gnd => [:rel_group_last_sel_reg, :gd]
  port :clk => [:rel_group_last_sel_reg, :clk]
  port :rst => [:rel_group_last_sel_reg, :rst]
  port :tiup => [:rel_group_last_sel_reg, :act]
  port :func_sl_force => [:rel_group_last_sel_reg, :force_t]
  port :func_sl_thold_0_b => [:rel_group_last_sel_reg, :thold_b]
  port :d_mode_dc => [:rel_group_last_sel_reg, :d_mode]
  port :sg_0 => [:rel_group_last_sel_reg, :sg]
  port :delay_lclkr_dc => [:rel_group_last_sel_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel_group_last_sel_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel_group_last_sel_reg, :mpw2_b]
  port :rel_group_last_sel_reg_scin => [:rel_group_last_sel_reg, :scin]
  port :rel_group_last_sel_d => [:rel_group_last_sel_reg, :din]
  port [:rel_group_last_sel_reg, :scout] => :rel_group_last_sel_reg_scout
  port [:rel_group_last_sel_reg, :dout] => :rel_group_last_sel_q

  instance :ldq_rel1_rdat_sel_reg, TriRlmlatchP
  port :vdd => [:ldq_rel1_rdat_sel_reg, :vd]
  port :gnd => [:ldq_rel1_rdat_sel_reg, :gd]
  port :clk => [:ldq_rel1_rdat_sel_reg, :clk]
  port :rst => [:ldq_rel1_rdat_sel_reg, :rst]
  port :tiup => [:ldq_rel1_rdat_sel_reg, :act]
  port :func_sl_force => [:ldq_rel1_rdat_sel_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_rel1_rdat_sel_reg, :thold_b]
  port :d_mode_dc => [:ldq_rel1_rdat_sel_reg, :d_mode]
  port :sg_0 => [:ldq_rel1_rdat_sel_reg, :sg]
  port :delay_lclkr_dc => [:ldq_rel1_rdat_sel_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_rel1_rdat_sel_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_rel1_rdat_sel_reg, :mpw2_b]
  port :ldq_rel1_rdat_sel_reg_scin => [:ldq_rel1_rdat_sel_reg, :scin]
  port :ldq_rel1_rdat_sel_d => [:ldq_rel1_rdat_sel_reg, :din]
  port [:ldq_rel1_rdat_sel_reg, :scout] => :ldq_rel1_rdat_sel_reg_scout
  port [:ldq_rel1_rdat_sel_reg, :dout] => :ldq_rel1_rdat_sel_q

  instance :ldq_rel2_rdat_sel_reg, TriRlmlatchP
  port :vdd => [:ldq_rel2_rdat_sel_reg, :vd]
  port :gnd => [:ldq_rel2_rdat_sel_reg, :gd]
  port :clk => [:ldq_rel2_rdat_sel_reg, :clk]
  port :rst => [:ldq_rel2_rdat_sel_reg, :rst]
  port :tiup => [:ldq_rel2_rdat_sel_reg, :act]
  port :func_sl_force => [:ldq_rel2_rdat_sel_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_rel2_rdat_sel_reg, :thold_b]
  port :d_mode_dc => [:ldq_rel2_rdat_sel_reg, :d_mode]
  port :sg_0 => [:ldq_rel2_rdat_sel_reg, :sg]
  port :delay_lclkr_dc => [:ldq_rel2_rdat_sel_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_rel2_rdat_sel_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_rel2_rdat_sel_reg, :mpw2_b]
  port :ldq_rel2_rdat_sel_reg_scin => [:ldq_rel2_rdat_sel_reg, :scin]
  port :ldq_rel2_rdat_sel_d => [:ldq_rel2_rdat_sel_reg, :din]
  port [:ldq_rel2_rdat_sel_reg, :scout] => :ldq_rel2_rdat_sel_reg_scout
  port [:ldq_rel2_rdat_sel_reg, :dout] => :ldq_rel2_rdat_sel_q

  instance :ldq_rel3_rdat_par_err_reg, TriRlmlatchP
  port :vdd => [:ldq_rel3_rdat_par_err_reg, :vd]
  port :gnd => [:ldq_rel3_rdat_par_err_reg, :gd]
  port :clk => [:ldq_rel3_rdat_par_err_reg, :clk]
  port :rst => [:ldq_rel3_rdat_par_err_reg, :rst]
  port :tiup => [:ldq_rel3_rdat_par_err_reg, :act]
  port :func_sl_force => [:ldq_rel3_rdat_par_err_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_rel3_rdat_par_err_reg, :thold_b]
  port :d_mode_dc => [:ldq_rel3_rdat_par_err_reg, :d_mode]
  port :sg_0 => [:ldq_rel3_rdat_par_err_reg, :sg]
  port :delay_lclkr_dc => [:ldq_rel3_rdat_par_err_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_rel3_rdat_par_err_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_rel3_rdat_par_err_reg, :mpw2_b]
  port :ldq_rel3_rdat_par_err_reg_scin => [:ldq_rel3_rdat_par_err_reg, :scin]
  port :ldq_rel3_rdat_par_err_d => [:ldq_rel3_rdat_par_err_reg, :din]
  port [:ldq_rel3_rdat_par_err_reg, :scout] => :ldq_rel3_rdat_par_err_reg_scout
  port [:ldq_rel3_rdat_par_err_reg, :dout] => :ldq_rel3_rdat_par_err_q

  instance :ldqe_rel_rdat_perr_reg, TriRlmregP16
  port :vdd => [:ldqe_rel_rdat_perr_reg, :vd]
  port :gnd => [:ldqe_rel_rdat_perr_reg, :gd]
  port :clk => [:ldqe_rel_rdat_perr_reg, :clk]
  port :rst => [:ldqe_rel_rdat_perr_reg, :rst]
  port :tiup => [:ldqe_rel_rdat_perr_reg, :act]
  port :func_sl_force => [:ldqe_rel_rdat_perr_reg, :force_t]
  port :func_sl_thold_0_b => [:ldqe_rel_rdat_perr_reg, :thold_b]
  port :d_mode_dc => [:ldqe_rel_rdat_perr_reg, :d_mode]
  port :sg_0 => [:ldqe_rel_rdat_perr_reg, :sg]
  port :delay_lclkr_dc => [:ldqe_rel_rdat_perr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldqe_rel_rdat_perr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldqe_rel_rdat_perr_reg, :mpw2_b]
  port :ldqe_rel_rdat_perr_reg_scin => [:ldqe_rel_rdat_perr_reg, :scin]
  port :ldqe_rel_rdat_perr_d => [:ldqe_rel_rdat_perr_reg, :din]
  port [:ldqe_rel_rdat_perr_reg, :scout] => :ldqe_rel_rdat_perr_reg_scout
  port [:ldqe_rel_rdat_perr_reg, :dout] => :ldqe_rel_rdat_perr_q

  instance :ldq_rel1_arr_wren_reg, TriRlmlatchP
  port :vdd => [:ldq_rel1_arr_wren_reg, :vd]
  port :gnd => [:ldq_rel1_arr_wren_reg, :gd]
  port :clk => [:ldq_rel1_arr_wren_reg, :clk]
  port :rst => [:ldq_rel1_arr_wren_reg, :rst]
  port :tiup => [:ldq_rel1_arr_wren_reg, :act]
  port :func_sl_force => [:ldq_rel1_arr_wren_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_rel1_arr_wren_reg, :thold_b]
  port :d_mode_dc => [:ldq_rel1_arr_wren_reg, :d_mode]
  port :sg_0 => [:ldq_rel1_arr_wren_reg, :sg]
  port :delay_lclkr_dc => [:ldq_rel1_arr_wren_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_rel1_arr_wren_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_rel1_arr_wren_reg, :mpw2_b]
  port :ldq_rel1_arr_wren_reg_scin => [:ldq_rel1_arr_wren_reg, :scin]
  port :ldq_rel1_arr_wren_d => [:ldq_rel1_arr_wren_reg, :din]
  port [:ldq_rel1_arr_wren_reg, :scout] => :ldq_rel1_arr_wren_reg_scout
  port [:ldq_rel1_arr_wren_reg, :dout] => :ldq_rel1_arr_wren_q

  instance :ldq_rel2_arr_wren_reg, TriRlmlatchP
  port :vdd => [:ldq_rel2_arr_wren_reg, :vd]
  port :gnd => [:ldq_rel2_arr_wren_reg, :gd]
  port :clk => [:ldq_rel2_arr_wren_reg, :clk]
  port :rst => [:ldq_rel2_arr_wren_reg, :rst]
  port :tiup => [:ldq_rel2_arr_wren_reg, :act]
  port :func_sl_force => [:ldq_rel2_arr_wren_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_rel2_arr_wren_reg, :thold_b]
  port :d_mode_dc => [:ldq_rel2_arr_wren_reg, :d_mode]
  port :sg_0 => [:ldq_rel2_arr_wren_reg, :sg]
  port :delay_lclkr_dc => [:ldq_rel2_arr_wren_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_rel2_arr_wren_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_rel2_arr_wren_reg, :mpw2_b]
  port :ldq_rel2_arr_wren_reg_scin => [:ldq_rel2_arr_wren_reg, :scin]
  port :ldq_rel2_arr_wren_d => [:ldq_rel2_arr_wren_reg, :din]
  port [:ldq_rel2_arr_wren_reg, :scout] => :ldq_rel2_arr_wren_reg_scout
  port [:ldq_rel2_arr_wren_reg, :dout] => :ldq_rel2_arr_wren_q

  instance :ldq_rel2_arr_waddr_reg, TriRlmregP31
  port :vdd => [:ldq_rel2_arr_waddr_reg, :vd]
  port :gnd => [:ldq_rel2_arr_waddr_reg, :gd]
  port :clk => [:ldq_rel2_arr_waddr_reg, :clk]
  port :rst => [:ldq_rel2_arr_waddr_reg, :rst]
  port :ldq_rel1_stg_act => [:ldq_rel2_arr_waddr_reg, :act]
  port :func_sl_force => [:ldq_rel2_arr_waddr_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_rel2_arr_waddr_reg, :thold_b]
  port :d_mode_dc => [:ldq_rel2_arr_waddr_reg, :d_mode]
  port :sg_0 => [:ldq_rel2_arr_waddr_reg, :sg]
  port :delay_lclkr_dc => [:ldq_rel2_arr_waddr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_rel2_arr_waddr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_rel2_arr_waddr_reg, :mpw2_b]
  port :ldq_rel2_arr_waddr_reg_scin => [:ldq_rel2_arr_waddr_reg, :scin]
  port :ldq_rel2_arr_waddr_d => [:ldq_rel2_arr_waddr_reg, :din]
  port [:ldq_rel2_arr_waddr_reg, :scout] => :ldq_rel2_arr_waddr_reg_scout
  port [:ldq_rel2_arr_waddr_reg, :dout] => :ldq_rel2_arr_waddr_q

  instance :ldq_rel1_rdat_qw_reg, TriRlmregP22
  port :vdd => [:ldq_rel1_rdat_qw_reg, :vd]
  port :gnd => [:ldq_rel1_rdat_qw_reg, :gd]
  port :clk => [:ldq_rel1_rdat_qw_reg, :clk]
  port :rst => [:ldq_rel1_rdat_qw_reg, :rst]
  port :ldq_rel0_stg_act => [:ldq_rel1_rdat_qw_reg, :act]
  port :func_sl_force => [:ldq_rel1_rdat_qw_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_rel1_rdat_qw_reg, :thold_b]
  port :d_mode_dc => [:ldq_rel1_rdat_qw_reg, :d_mode]
  port :sg_0 => [:ldq_rel1_rdat_qw_reg, :sg]
  port :delay_lclkr_dc => [:ldq_rel1_rdat_qw_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_rel1_rdat_qw_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_rel1_rdat_qw_reg, :mpw2_b]
  port :ldq_rel1_rdat_qw_reg_scin => [:ldq_rel1_rdat_qw_reg, :scin]
  port :ldq_rel1_rdat_qw_d => [:ldq_rel1_rdat_qw_reg, :din]
  port [:ldq_rel1_rdat_qw_reg, :scout] => :ldq_rel1_rdat_qw_reg_scout
  port [:ldq_rel1_rdat_qw_reg, :dout] => :ldq_rel1_rdat_qw_q

  instance :inj_relq_parity_reg, TriRlmlatchP
  port :vdd => [:inj_relq_parity_reg, :vd]
  port :gnd => [:inj_relq_parity_reg, :gd]
  port :clk => [:inj_relq_parity_reg, :clk]
  port :rst => [:inj_relq_parity_reg, :rst]
  port :tiup => [:inj_relq_parity_reg, :act]
  port :func_sl_force => [:inj_relq_parity_reg, :force_t]
  port :func_sl_thold_0_b => [:inj_relq_parity_reg, :thold_b]
  port :d_mode_dc => [:inj_relq_parity_reg, :d_mode]
  port :sg_0 => [:inj_relq_parity_reg, :sg]
  port :delay_lclkr_dc => [:inj_relq_parity_reg, :delay_lclkr]
  port :mpw1_dc_b => [:inj_relq_parity_reg, :mpw1_b]
  port :mpw2_dc_b => [:inj_relq_parity_reg, :mpw2_b]
  port :inj_relq_parity_reg_scin => [:inj_relq_parity_reg, :scin]
  port :inj_relq_parity_d => [:inj_relq_parity_reg, :din]
  port [:inj_relq_parity_reg, :scout] => :inj_relq_parity_reg_scout
  port [:inj_relq_parity_reg, :dout] => :inj_relq_parity_q

  behavior do
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    unused <= ((tidn | ldq_rel2_arr_waddr[6]) | ldq_rel0_arr_raddr[6])
    ldq_rel1_beat_upd_d <= ldq_rel0_beat_upd
    ldq_rel2_beat_upd_d <= ldq_rel1_beat_upd_q
    ldq_rel0_arb_val_d <= reduce_or((ldqe_relBeats_val & (~ldqe_rel_eccdet)))
    ldq_rel1_rdat_sel_d <= ldq_rel0_rdat_sel
    ldq_rel2_rdat_sel_d <= ldq_rel1_rdat_sel_q
    rel_arb_sentL1 <= reduce_or(ldqe_rel_sel)
    rel_group_last_sel_d <= mux(rel_arb_sentL1, rel_group_sel, rel_group_last_sel_q)
    ldq_rel0_arb_qw_d <= ((rel_grpEntry_qw_2_0 & rel_group_sel_2_2.replicate(3)) | ((rel_grpEntry_qw_5_3 & rel_group_sel_3_3.replicate(3)) | lit(0, width: 3)))
    ldq_rel0_arb_thresh_d <= ((rel_grpEntry_thresh_0_0 & rel_group_sel_2_2) | (rel_grpEntry_thresh_1_1 & rel_group_sel_3_3))
    _ldq_rel0_arb_ctag_d_1 = ((lit(1, width: 4) & ldqe_rel_sel_6_6.replicate(4)) | ((lit(0, width: 4) & ldqe_rel_sel_7_7.replicate(4)) | lit(0, width: 4)))
    _ldq_rel0_arb_ctag_d_2 = ((lit(3, width: 4) & ldqe_rel_sel_4_4.replicate(4)) | ((lit(2, width: 4) & ldqe_rel_sel_5_5.replicate(4)) | _ldq_rel0_arb_ctag_d_1))
    _ldq_rel0_arb_ctag_d_3 = ((lit(5, width: 4) & ldqe_rel_sel_2_2.replicate(4)) | ((lit(4, width: 4) & ldqe_rel_sel_3_3.replicate(4)) | _ldq_rel0_arb_ctag_d_2))
    ldq_rel0_arb_cTag_d <= ((lit(7, width: 4) & ldqe_rel_sel_0_0.replicate(4)) | ((lit(6, width: 4) & ldqe_rel_sel_1_1.replicate(4)) | _ldq_rel0_arb_ctag_d_3))
    inj_relq_parity_d <= pc_lq_inj_relq_parity
    rdat_rel2_rd_data <= lit(0, width: 144)
    rel2_rd_data <= cat((rdat_rel2_rd_data[143] ^ inj_relq_parity_q), rdat_rel2_rd_data[142..0])
    rel2_rdat_par_err <= lit(0, width: 1)
    ldq_rel1_rdat_qw_d <= lit(0, width: 3)
    ldq_rel1_arr_wren_d <= lit(0, width: 1)
    ldq_rel2_arr_wren_d <= ldq_rel1_arr_wren_q
    ldq_rel2_arr_waddr_d <= lit(0, width: 7)
    ldq_rel0_arr_rd_act <= lit(0, width: 1)
    ldq_rel0_arr_raddr <= lit(0, width: 7)
    ldq_rel2_arr_wren <= lit(0, width: 1)
    ldq_rel2_arr_waddr <= ldq_rel2_arr_waddr_q
    ldq_rel2_rdat_par_err <= lit(0, width: 1)
    ldq_rel3_rdat_par_err_d <= ldq_rel2_rdat_par_err
    abst_scan_out <= abst_scan_in
    time_scan_out <= time_scan_in
    repr_scan_out <= repr_scan_in
    rdat_scan_out <= rdat_scan_in
    lq_pc_bo_fail <= lit(0, width: 2)
    lq_pc_bo_diagout <= lit(0, width: 2)
    ldq_rel0_arb_val <= ldq_rel0_arb_val_q
    ldq_rel0_arb_qw <= ldq_rel0_arb_qw_q
    ldq_rel0_arb_cTag <= ldq_rel0_arb_cTag_q
    ldq_rel0_arb_thresh <= ldq_rel0_arb_thresh_q
    ldq_rel2_rdat_perr <= (reduce_or((ldqe_rel_rdat_perr_q & ldq_rel2_entrySent)) | ldq_rel2_rdat_par_err)
    ldq_rel3_rdat_par_err <= ldq_rel3_rdat_par_err_q
    ldqe_rel_rdat_perr <= ldqe_rel_rdat_perr_q
    ldq_arb_rel2_rdat_sel <= ldq_rel2_rdat_sel_q
    ldq_arb_rel2_rd_data <= rel2_rd_data
    rdat_scan_in <= scan_in
    _siv_4 = cat(
      ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_scout[6..0],
      ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_scout,
      ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_scout,
      ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_scout,
      ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_scout,
      ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_scout,
      ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_scout,
      ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_scout, ldq_rel1_beat_upd_reg_scout,
      ldq_rel2_beat_upd_reg_scout, ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_scout,
      ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_scout,
      ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_scout,
      ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_scout,
      ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_scout,
      ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_scout,
      ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_scout,
      ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_scout, ldq_rel1_arb_sent_reg_scout,
      ldq_rel0_arb_val_reg_scout, ldq_rel0_arb_qw_reg_scout, ldq_rel0_arb_thresh_reg_scout,
      ldq_rel0_arb_cTag_reg_scout,
      rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_scout,
      rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_scout,
      rel_group_last_sel_reg_scout, ldq_rel1_rdat_sel_reg_scout, ldq_rel2_rdat_sel_reg_scout,
      ldq_rel3_rdat_par_err_reg_scout, ldqe_rel_rdat_perr_reg_scout, ldq_rel1_arr_wren_reg_scout,
      ldq_rel2_arr_wren_reg_scout, ldq_rel2_arr_waddr_reg_scout, ldq_rel1_rdat_qw_reg_scout,
      inj_relq_parity_reg_scout
    )
    siv <= cat(_siv_4, rdat_scan_out)
    scan_out <= ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_scout[7]
    ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_act <= ldqe_ctrl_act[7]
    ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_scin <= cat(
      ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_scout[6..0],
      ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_scout[7]
    )
    ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_din <= cat(
      ldqe_rel_datRet_d_63_63, ldqe_rel_datRet_d_62_62, ldqe_rel_datRet_d_61_61,
      ldqe_rel_datRet_d_60_60, ldqe_rel_datRet_d_59_59, ldqe_rel_datRet_d_58_58,
      ldqe_rel_datRet_d_57_57, ldqe_rel_datRet_d_56_56
    )
    ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_act <= ldqe_ctrl_act[6]
    ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_scin <= cat(
      ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_scout[6..0],
      ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_scout[7]
    )
    ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_din <= cat(
      ldqe_rel_datRet_d_55_55, ldqe_rel_datRet_d_54_54, ldqe_rel_datRet_d_53_53,
      ldqe_rel_datRet_d_52_52, ldqe_rel_datRet_d_51_51, ldqe_rel_datRet_d_50_50,
      ldqe_rel_datRet_d_49_49, ldqe_rel_datRet_d_48_48
    )
    ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_act <= ldqe_ctrl_act[5]
    ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_scin <= cat(
      ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_scout[6..0],
      ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_scout[7]
    )
    ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_din <= cat(
      ldqe_rel_datRet_d_47_47, ldqe_rel_datRet_d_46_46, ldqe_rel_datRet_d_45_45,
      ldqe_rel_datRet_d_44_44, ldqe_rel_datRet_d_43_43, ldqe_rel_datRet_d_42_42,
      ldqe_rel_datRet_d_41_41, ldqe_rel_datRet_d_40_40
    )
    ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_act <= ldqe_ctrl_act[4]
    ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_scin <= cat(
      ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_scout[6..0],
      ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_scout[7]
    )
    ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_din <= cat(
      ldqe_rel_datRet_d_39_39, ldqe_rel_datRet_d_38_38, ldqe_rel_datRet_d_37_37,
      ldqe_rel_datRet_d_36_36, ldqe_rel_datRet_d_35_35, ldqe_rel_datRet_d_34_34,
      ldqe_rel_datRet_d_33_33, ldqe_rel_datRet_d_32_32
    )
    ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_act <= ldqe_ctrl_act[3]
    ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_scin <= cat(
      ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_scout[6..0],
      ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_scout[7]
    )
    ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_din <= cat(
      ldqe_rel_datRet_d_31_31, ldqe_rel_datRet_d_30_30, ldqe_rel_datRet_d_29_29,
      ldqe_rel_datRet_d_28_28, ldqe_rel_datRet_d_27_27, ldqe_rel_datRet_d_26_26,
      ldqe_rel_datRet_d_25_25, ldqe_rel_datRet_d_24_24
    )
    ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_act <= ldqe_ctrl_act[2]
    ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_scin <= cat(
      ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_scout[6..0],
      ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_scout[7]
    )
    ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_din <= cat(
      ldqe_rel_datRet_d_23_23, ldqe_rel_datRet_d_22_22, ldqe_rel_datRet_d_21_21,
      ldqe_rel_datRet_d_20_20, ldqe_rel_datRet_d_19_19, ldqe_rel_datRet_d_18_18,
      ldqe_rel_datRet_d_17_17, ldqe_rel_datRet_d_16_16
    )
    ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_act <= ldqe_ctrl_act[1]
    ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_scin <= cat(
      ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_scout[6..0],
      ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_scout[7]
    )
    ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_din <= cat(
      ldqe_rel_datRet_d_15_15, ldqe_rel_datRet_d_14_14, ldqe_rel_datRet_d_13_13,
      ldqe_rel_datRet_d_12_12, ldqe_rel_datRet_d_11_11, ldqe_rel_datRet_d_10_10,
      ldqe_rel_datRet_d_9_9, ldqe_rel_datRet_d_8_8
    )
    ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_act <= ldqe_ctrl_act[0]
    ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_scin <= cat(
      ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_scout[6..0],
      ldq_rel1_beat_upd_reg_scout[7]
    )
    ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_din <= cat(
      ldqe_rel_datRet_d_7_7, ldqe_rel_datRet_d_6_6, ldqe_rel_datRet_d_5_5, ldqe_rel_datRet_d_4_4,
      ldqe_rel_datRet_d_3_3, ldqe_rel_datRet_d_2_2, ldqe_rel_datRet_d_1_1, ldqe_rel_datRet_d_0_0
    )
    ldq_rel1_beat_upd_reg_scin <= cat(ldq_rel1_beat_upd_reg_scout[6..0], ldq_rel2_beat_upd_reg_scout[7])
    ldq_rel2_beat_upd_reg_scin <= cat(
      ldq_rel2_beat_upd_reg_scout[6..0],
      ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_scout[2]
    )
    ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_act <= ldqe_ctrl_act[7]
    ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_scin <= cat(
      ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_scout[1..0],
      ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_scout[2]
    )
    ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_din <= ldqe_relAttempts_d_23_21
    ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_act <= ldqe_ctrl_act[6]
    ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_scin <= cat(
      ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_scout[1..0],
      ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_scout[2]
    )
    ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_din <= ldqe_relAttempts_d_20_18
    ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_act <= ldqe_ctrl_act[5]
    ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_scin <= cat(
      ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_scout[1..0],
      ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_scout[2]
    )
    ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_din <= ldqe_relAttempts_d_17_15
    ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_act <= ldqe_ctrl_act[4]
    ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_scin <= cat(
      ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_scout[1..0],
      ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_scout[2]
    )
    ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_din <= ldqe_relAttempts_d_14_12
    ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_act <= ldqe_ctrl_act[3]
    ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_scin <= cat(
      ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_scout[1..0],
      ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_scout[2]
    )
    ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_din <= ldqe_relAttempts_d_11_9
    ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_act <= ldqe_ctrl_act[2]
    ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_scin <= cat(
      ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_scout[1..0],
      ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_scout[2]
    )
    ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_din <= ldqe_relAttempts_d_8_6
    ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_act <= ldqe_ctrl_act[1]
    ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_scin <= cat(
      ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_scout[1..0],
      ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_scout[2]
    )
    ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_din <= ldqe_relAttempts_d_5_3
    ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_act <= ldqe_ctrl_act[0]
    ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_scin <= cat(
      ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_scout[1..0],
      ldq_rel1_arb_sent_reg_scout[7]
    )
    ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_din <= ldqe_relAttempts_d_2_0
    ldq_rel1_arb_sent_reg_scin <= cat(ldq_rel1_arb_sent_reg_scout[6..0], ldq_rel0_arb_val_reg_scout)
    ldq_rel0_arb_val_reg_scin <= ldq_rel0_arb_qw_reg_scout[2]
    ldq_rel0_arb_qw_reg_scin <= cat(ldq_rel0_arb_qw_reg_scout[1..0], ldq_rel0_arb_thresh_reg_scout)
    ldq_rel0_arb_thresh_reg_scin <= ldq_rel0_arb_cTag_reg_scout[3]
    ldq_rel0_arb_cTag_reg_scin <= cat(
      ldq_rel0_arb_cTag_reg_scout[2..0],
      rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_scout[3]
    )
    rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_scin <= cat(
      rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_scout[2..0],
      rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_scout[3]
    )
    rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_din <= rel_grpEntry_last_sel_d_7_4
    rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_scin <= cat(
      rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_scout[2..0],
      rel_group_last_sel_reg_scout[3]
    )
    rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_din <= rel_grpEntry_last_sel_d_3_0
    rel_group_last_sel_reg_scin <= cat(rel_group_last_sel_reg_scout[2..0], ldq_rel1_rdat_sel_reg_scout)
    ldq_rel1_rdat_sel_reg_scin <= ldq_rel2_rdat_sel_reg_scout
    ldq_rel2_rdat_sel_reg_scin <= ldq_rel3_rdat_par_err_reg_scout
    ldq_rel3_rdat_par_err_reg_scin <= ldqe_rel_rdat_perr_reg_scout[7]
    ldqe_rel_rdat_perr_reg_scin <= cat(ldqe_rel_rdat_perr_reg_scout[6..0], ldq_rel1_arr_wren_reg_scout)
    ldq_rel1_arr_wren_reg_scin <= ldq_rel2_arr_wren_reg_scout
    ldq_rel2_arr_wren_reg_scin <= ldq_rel2_arr_waddr_reg_scout[6]
    ldq_rel2_arr_waddr_reg_scin <= cat(ldq_rel2_arr_waddr_reg_scout[5..0], ldq_rel1_rdat_qw_reg_scout[2])
    ldq_rel1_rdat_qw_reg_scin <= cat(ldq_rel1_rdat_qw_reg_scout[1..0], inj_relq_parity_reg_scout)
    inj_relq_parity_reg_scin <= rdat_scan_out
    ldqe_rel_datSet_7_0 <= (ldq_rel1_beat_upd_q & ldq_rel1_dbeat_val[0].replicate(8))
    ldqe_rel_datSet_15_8 <= (ldq_rel1_beat_upd_q & ldq_rel1_dbeat_val[1].replicate(8))
    ldqe_rel_datSet_23_16 <= (ldq_rel1_beat_upd_q & ldq_rel1_dbeat_val[2].replicate(8))
    ldqe_rel_datSet_31_24 <= (ldq_rel1_beat_upd_q & ldq_rel1_dbeat_val[3].replicate(8))
    ldqe_rel_datSet_39_32 <= (ldq_rel1_beat_upd_q & ldq_rel1_dbeat_val[4].replicate(8))
    ldqe_rel_datSet_47_40 <= (ldq_rel1_beat_upd_q & ldq_rel1_dbeat_val[5].replicate(8))
    ldqe_rel_datSet_55_48 <= (ldq_rel1_beat_upd_q & ldq_rel1_dbeat_val[6].replicate(8))
    ldqe_rel_datSet_63_56 <= (ldq_rel1_beat_upd_q & ldq_rel1_dbeat_val[7].replicate(8))
    ldqe_rel_datSet <= cat(
      ldqe_rel_datSet_63_56, ldqe_rel_datSet_55_48, ldqe_rel_datSet_47_40, ldqe_rel_datSet_39_32,
      ldqe_rel_datSet_31_24, ldqe_rel_datSet_23_16, ldqe_rel_datSet_15_8, ldqe_rel_datSet_7_0
    )
    ldqe_rel_datClr_0_0 <= (((ldq_rel2_beat_upd_q[0] & ldq_rel2_entrySent[0]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[0])
    ldqe_rel_datClr_1_1 <= (((ldq_rel2_beat_upd_q[1] & ldq_rel2_entrySent[0]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[0])
    ldqe_rel_datClr_2_2 <= (((ldq_rel2_beat_upd_q[2] & ldq_rel2_entrySent[0]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[0])
    ldqe_rel_datClr_3_3 <= (((ldq_rel2_beat_upd_q[3] & ldq_rel2_entrySent[0]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[0])
    ldqe_rel_datClr_4_4 <= (((ldq_rel2_beat_upd_q[4] & ldq_rel2_entrySent[0]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[0])
    ldqe_rel_datClr_5_5 <= (((ldq_rel2_beat_upd_q[5] & ldq_rel2_entrySent[0]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[0])
    ldqe_rel_datClr_6_6 <= (((ldq_rel2_beat_upd_q[6] & ldq_rel2_entrySent[0]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[0])
    ldqe_rel_datClr_7_7 <= (((ldq_rel2_beat_upd_q[7] & ldq_rel2_entrySent[0]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[0])
    ldqe_rel_datClr_8_8 <= (((ldq_rel2_beat_upd_q[0] & ldq_rel2_entrySent[1]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[1])
    ldqe_rel_datClr_9_9 <= (((ldq_rel2_beat_upd_q[1] & ldq_rel2_entrySent[1]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[1])
    ldqe_rel_datClr_10_10 <= (((ldq_rel2_beat_upd_q[2] & ldq_rel2_entrySent[1]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[1])
    ldqe_rel_datClr_11_11 <= (((ldq_rel2_beat_upd_q[3] & ldq_rel2_entrySent[1]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[1])
    ldqe_rel_datClr_12_12 <= (((ldq_rel2_beat_upd_q[4] & ldq_rel2_entrySent[1]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[1])
    ldqe_rel_datClr_13_13 <= (((ldq_rel2_beat_upd_q[5] & ldq_rel2_entrySent[1]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[1])
    ldqe_rel_datClr_14_14 <= (((ldq_rel2_beat_upd_q[6] & ldq_rel2_entrySent[1]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[1])
    ldqe_rel_datClr_15_15 <= (((ldq_rel2_beat_upd_q[7] & ldq_rel2_entrySent[1]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[1])
    ldqe_rel_datClr_16_16 <= (((ldq_rel2_beat_upd_q[0] & ldq_rel2_entrySent[2]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[2])
    ldqe_rel_datClr_17_17 <= (((ldq_rel2_beat_upd_q[1] & ldq_rel2_entrySent[2]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[2])
    ldqe_rel_datClr_18_18 <= (((ldq_rel2_beat_upd_q[2] & ldq_rel2_entrySent[2]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[2])
    ldqe_rel_datClr_19_19 <= (((ldq_rel2_beat_upd_q[3] & ldq_rel2_entrySent[2]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[2])
    ldqe_rel_datClr_20_20 <= (((ldq_rel2_beat_upd_q[4] & ldq_rel2_entrySent[2]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[2])
    ldqe_rel_datClr_21_21 <= (((ldq_rel2_beat_upd_q[5] & ldq_rel2_entrySent[2]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[2])
    ldqe_rel_datClr_22_22 <= (((ldq_rel2_beat_upd_q[6] & ldq_rel2_entrySent[2]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[2])
    ldqe_rel_datClr_23_23 <= (((ldq_rel2_beat_upd_q[7] & ldq_rel2_entrySent[2]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[2])
    ldqe_rel_datClr_24_24 <= (((ldq_rel2_beat_upd_q[0] & ldq_rel2_entrySent[3]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[3])
    ldqe_rel_datClr_25_25 <= (((ldq_rel2_beat_upd_q[1] & ldq_rel2_entrySent[3]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[3])
    ldqe_rel_datClr_26_26 <= (((ldq_rel2_beat_upd_q[2] & ldq_rel2_entrySent[3]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[3])
    ldqe_rel_datClr_27_27 <= (((ldq_rel2_beat_upd_q[3] & ldq_rel2_entrySent[3]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[3])
    ldqe_rel_datClr_28_28 <= (((ldq_rel2_beat_upd_q[4] & ldq_rel2_entrySent[3]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[3])
    ldqe_rel_datClr_29_29 <= (((ldq_rel2_beat_upd_q[5] & ldq_rel2_entrySent[3]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[3])
    ldqe_rel_datClr_30_30 <= (((ldq_rel2_beat_upd_q[6] & ldq_rel2_entrySent[3]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[3])
    ldqe_rel_datClr_31_31 <= (((ldq_rel2_beat_upd_q[7] & ldq_rel2_entrySent[3]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[3])
    ldqe_rel_datClr_32_32 <= (((ldq_rel2_beat_upd_q[0] & ldq_rel2_entrySent[4]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[4])
    ldqe_rel_datClr_33_33 <= (((ldq_rel2_beat_upd_q[1] & ldq_rel2_entrySent[4]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[4])
    ldqe_rel_datClr_34_34 <= (((ldq_rel2_beat_upd_q[2] & ldq_rel2_entrySent[4]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[4])
    ldqe_rel_datClr_35_35 <= (((ldq_rel2_beat_upd_q[3] & ldq_rel2_entrySent[4]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[4])
    ldqe_rel_datClr_36_36 <= (((ldq_rel2_beat_upd_q[4] & ldq_rel2_entrySent[4]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[4])
    ldqe_rel_datClr_37_37 <= (((ldq_rel2_beat_upd_q[5] & ldq_rel2_entrySent[4]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[4])
    ldqe_rel_datClr_38_38 <= (((ldq_rel2_beat_upd_q[6] & ldq_rel2_entrySent[4]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[4])
    ldqe_rel_datClr_39_39 <= (((ldq_rel2_beat_upd_q[7] & ldq_rel2_entrySent[4]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[4])
    ldqe_rel_datClr_40_40 <= (((ldq_rel2_beat_upd_q[0] & ldq_rel2_entrySent[5]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[5])
    ldqe_rel_datClr_41_41 <= (((ldq_rel2_beat_upd_q[1] & ldq_rel2_entrySent[5]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[5])
    ldqe_rel_datClr_42_42 <= (((ldq_rel2_beat_upd_q[2] & ldq_rel2_entrySent[5]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[5])
    ldqe_rel_datClr_43_43 <= (((ldq_rel2_beat_upd_q[3] & ldq_rel2_entrySent[5]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[5])
    ldqe_rel_datClr_44_44 <= (((ldq_rel2_beat_upd_q[4] & ldq_rel2_entrySent[5]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[5])
    ldqe_rel_datClr_45_45 <= (((ldq_rel2_beat_upd_q[5] & ldq_rel2_entrySent[5]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[5])
    ldqe_rel_datClr_46_46 <= (((ldq_rel2_beat_upd_q[6] & ldq_rel2_entrySent[5]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[5])
    ldqe_rel_datClr_47_47 <= (((ldq_rel2_beat_upd_q[7] & ldq_rel2_entrySent[5]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[5])
    ldqe_rel_datClr_48_48 <= (((ldq_rel2_beat_upd_q[0] & ldq_rel2_entrySent[6]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[6])
    ldqe_rel_datClr_49_49 <= (((ldq_rel2_beat_upd_q[1] & ldq_rel2_entrySent[6]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[6])
    ldqe_rel_datClr_50_50 <= (((ldq_rel2_beat_upd_q[2] & ldq_rel2_entrySent[6]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[6])
    ldqe_rel_datClr_51_51 <= (((ldq_rel2_beat_upd_q[3] & ldq_rel2_entrySent[6]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[6])
    ldqe_rel_datClr_52_52 <= (((ldq_rel2_beat_upd_q[4] & ldq_rel2_entrySent[6]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[6])
    ldqe_rel_datClr_53_53 <= (((ldq_rel2_beat_upd_q[5] & ldq_rel2_entrySent[6]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[6])
    ldqe_rel_datClr_54_54 <= (((ldq_rel2_beat_upd_q[6] & ldq_rel2_entrySent[6]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[6])
    ldqe_rel_datClr_55_55 <= (((ldq_rel2_beat_upd_q[7] & ldq_rel2_entrySent[6]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[6])
    ldqe_rel_datClr_56_56 <= (((ldq_rel2_beat_upd_q[0] & ldq_rel2_entrySent[7]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[7])
    ldqe_rel_datClr_57_57 <= (((ldq_rel2_beat_upd_q[1] & ldq_rel2_entrySent[7]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[7])
    ldqe_rel_datClr_58_58 <= (((ldq_rel2_beat_upd_q[2] & ldq_rel2_entrySent[7]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[7])
    ldqe_rel_datClr_59_59 <= (((ldq_rel2_beat_upd_q[3] & ldq_rel2_entrySent[7]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[7])
    ldqe_rel_datClr_60_60 <= (((ldq_rel2_beat_upd_q[4] & ldq_rel2_entrySent[7]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[7])
    ldqe_rel_datClr_61_61 <= (((ldq_rel2_beat_upd_q[5] & ldq_rel2_entrySent[7]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[7])
    ldqe_rel_datClr_62_62 <= (((ldq_rel2_beat_upd_q[6] & ldq_rel2_entrySent[7]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[7])
    ldqe_rel_datClr_63_63 <= (((ldq_rel2_beat_upd_q[7] & ldq_rel2_entrySent[7]) & (~ldq_rel2_blk_req)) | ldqe_rel_eccdet[7])
    ldqe_rel_datClr <= cat(
      ldqe_rel_datClr_63_63, ldqe_rel_datClr_62_62, ldqe_rel_datClr_61_61, ldqe_rel_datClr_60_60,
      ldqe_rel_datClr_59_59, ldqe_rel_datClr_58_58, ldqe_rel_datClr_57_57, ldqe_rel_datClr_56_56,
      ldqe_rel_datClr_55_55, ldqe_rel_datClr_54_54, ldqe_rel_datClr_53_53, ldqe_rel_datClr_52_52,
      ldqe_rel_datClr_51_51, ldqe_rel_datClr_50_50, ldqe_rel_datClr_49_49, ldqe_rel_datClr_48_48,
      ldqe_rel_datClr_47_47, ldqe_rel_datClr_46_46, ldqe_rel_datClr_45_45, ldqe_rel_datClr_44_44,
      ldqe_rel_datClr_43_43, ldqe_rel_datClr_42_42, ldqe_rel_datClr_41_41, ldqe_rel_datClr_40_40,
      ldqe_rel_datClr_39_39, ldqe_rel_datClr_38_38, ldqe_rel_datClr_37_37, ldqe_rel_datClr_36_36,
      ldqe_rel_datClr_35_35, ldqe_rel_datClr_34_34, ldqe_rel_datClr_33_33, ldqe_rel_datClr_32_32,
      ldqe_rel_datClr_31_31, ldqe_rel_datClr_30_30, ldqe_rel_datClr_29_29, ldqe_rel_datClr_28_28,
      ldqe_rel_datClr_27_27, ldqe_rel_datClr_26_26, ldqe_rel_datClr_25_25, ldqe_rel_datClr_24_24,
      ldqe_rel_datClr_23_23, ldqe_rel_datClr_22_22, ldqe_rel_datClr_21_21, ldqe_rel_datClr_20_20,
      ldqe_rel_datClr_19_19, ldqe_rel_datClr_18_18, ldqe_rel_datClr_17_17, ldqe_rel_datClr_16_16,
      ldqe_rel_datClr_15_15, ldqe_rel_datClr_14_14, ldqe_rel_datClr_13_13, ldqe_rel_datClr_12_12,
      ldqe_rel_datClr_11_11, ldqe_rel_datClr_10_10, ldqe_rel_datClr_9_9, ldqe_rel_datClr_8_8,
      ldqe_rel_datClr_7_7, ldqe_rel_datClr_6_6, ldqe_rel_datClr_5_5, ldqe_rel_datClr_4_4,
      ldqe_rel_datClr_3_3, ldqe_rel_datClr_2_2, ldqe_rel_datClr_1_1, ldqe_rel_datClr_0_0
    )
    ldqe_rel_datRet_d_0_0 <= ((ldq_rel1_beat_upd_q[0] & ldq_rel1_dbeat_val[0]) | (ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[0] & (~ldqe_rel_datClr_0_0)))
    ldqe_rel_datRet_d_1_1 <= ((ldq_rel1_beat_upd_q[1] & ldq_rel1_dbeat_val[0]) | (ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[1] & (~ldqe_rel_datClr_1_1)))
    ldqe_rel_datRet_d_2_2 <= ((ldq_rel1_beat_upd_q[2] & ldq_rel1_dbeat_val[0]) | (ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[2] & (~ldqe_rel_datClr_2_2)))
    ldqe_rel_datRet_d_3_3 <= ((ldq_rel1_beat_upd_q[3] & ldq_rel1_dbeat_val[0]) | (ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[3] & (~ldqe_rel_datClr_3_3)))
    ldqe_rel_datRet_d_4_4 <= ((ldq_rel1_beat_upd_q[4] & ldq_rel1_dbeat_val[0]) | (ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[4] & (~ldqe_rel_datClr_4_4)))
    ldqe_rel_datRet_d_5_5 <= ((ldq_rel1_beat_upd_q[5] & ldq_rel1_dbeat_val[0]) | (ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[5] & (~ldqe_rel_datClr_5_5)))
    ldqe_rel_datRet_d_6_6 <= ((ldq_rel1_beat_upd_q[6] & ldq_rel1_dbeat_val[0]) | (ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[6] & (~ldqe_rel_datClr_6_6)))
    ldqe_rel_datRet_d_7_7 <= ((ldq_rel1_beat_upd_q[7] & ldq_rel1_dbeat_val[0]) | (ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[7] & (~ldqe_rel_datClr_7_7)))
    ldqe_rel_datRet_d_8_8 <= ((ldq_rel1_beat_upd_q[0] & ldq_rel1_dbeat_val[1]) | (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[0] & (~ldqe_rel_datClr_8_8)))
    ldqe_rel_datRet_d_9_9 <= ((ldq_rel1_beat_upd_q[1] & ldq_rel1_dbeat_val[1]) | (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[1] & (~ldqe_rel_datClr_9_9)))
    ldqe_rel_datRet_d_10_10 <= ((ldq_rel1_beat_upd_q[2] & ldq_rel1_dbeat_val[1]) | (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[2] & (~ldqe_rel_datClr_10_10)))
    ldqe_rel_datRet_d_11_11 <= ((ldq_rel1_beat_upd_q[3] & ldq_rel1_dbeat_val[1]) | (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[3] & (~ldqe_rel_datClr_11_11)))
    ldqe_rel_datRet_d_12_12 <= ((ldq_rel1_beat_upd_q[4] & ldq_rel1_dbeat_val[1]) | (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[4] & (~ldqe_rel_datClr_12_12)))
    ldqe_rel_datRet_d_13_13 <= ((ldq_rel1_beat_upd_q[5] & ldq_rel1_dbeat_val[1]) | (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[5] & (~ldqe_rel_datClr_13_13)))
    ldqe_rel_datRet_d_14_14 <= ((ldq_rel1_beat_upd_q[6] & ldq_rel1_dbeat_val[1]) | (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[6] & (~ldqe_rel_datClr_14_14)))
    ldqe_rel_datRet_d_15_15 <= ((ldq_rel1_beat_upd_q[7] & ldq_rel1_dbeat_val[1]) | (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[7] & (~ldqe_rel_datClr_15_15)))
    ldqe_rel_datRet_d_16_16 <= ((ldq_rel1_beat_upd_q[0] & ldq_rel1_dbeat_val[2]) | (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[0] & (~ldqe_rel_datClr_16_16)))
    ldqe_rel_datRet_d_17_17 <= ((ldq_rel1_beat_upd_q[1] & ldq_rel1_dbeat_val[2]) | (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[1] & (~ldqe_rel_datClr_17_17)))
    ldqe_rel_datRet_d_18_18 <= ((ldq_rel1_beat_upd_q[2] & ldq_rel1_dbeat_val[2]) | (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[2] & (~ldqe_rel_datClr_18_18)))
    ldqe_rel_datRet_d_19_19 <= ((ldq_rel1_beat_upd_q[3] & ldq_rel1_dbeat_val[2]) | (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[3] & (~ldqe_rel_datClr_19_19)))
    ldqe_rel_datRet_d_20_20 <= ((ldq_rel1_beat_upd_q[4] & ldq_rel1_dbeat_val[2]) | (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[4] & (~ldqe_rel_datClr_20_20)))
    ldqe_rel_datRet_d_21_21 <= ((ldq_rel1_beat_upd_q[5] & ldq_rel1_dbeat_val[2]) | (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[5] & (~ldqe_rel_datClr_21_21)))
    ldqe_rel_datRet_d_22_22 <= ((ldq_rel1_beat_upd_q[6] & ldq_rel1_dbeat_val[2]) | (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[6] & (~ldqe_rel_datClr_22_22)))
    ldqe_rel_datRet_d_23_23 <= ((ldq_rel1_beat_upd_q[7] & ldq_rel1_dbeat_val[2]) | (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[7] & (~ldqe_rel_datClr_23_23)))
    ldqe_rel_datRet_d_24_24 <= ((ldq_rel1_beat_upd_q[0] & ldq_rel1_dbeat_val[3]) | (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[0] & (~ldqe_rel_datClr_24_24)))
    ldqe_rel_datRet_d_25_25 <= ((ldq_rel1_beat_upd_q[1] & ldq_rel1_dbeat_val[3]) | (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[1] & (~ldqe_rel_datClr_25_25)))
    ldqe_rel_datRet_d_26_26 <= ((ldq_rel1_beat_upd_q[2] & ldq_rel1_dbeat_val[3]) | (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[2] & (~ldqe_rel_datClr_26_26)))
    ldqe_rel_datRet_d_27_27 <= ((ldq_rel1_beat_upd_q[3] & ldq_rel1_dbeat_val[3]) | (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[3] & (~ldqe_rel_datClr_27_27)))
    ldqe_rel_datRet_d_28_28 <= ((ldq_rel1_beat_upd_q[4] & ldq_rel1_dbeat_val[3]) | (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[4] & (~ldqe_rel_datClr_28_28)))
    ldqe_rel_datRet_d_29_29 <= ((ldq_rel1_beat_upd_q[5] & ldq_rel1_dbeat_val[3]) | (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[5] & (~ldqe_rel_datClr_29_29)))
    ldqe_rel_datRet_d_30_30 <= ((ldq_rel1_beat_upd_q[6] & ldq_rel1_dbeat_val[3]) | (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[6] & (~ldqe_rel_datClr_30_30)))
    ldqe_rel_datRet_d_31_31 <= ((ldq_rel1_beat_upd_q[7] & ldq_rel1_dbeat_val[3]) | (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[7] & (~ldqe_rel_datClr_31_31)))
    ldqe_rel_datRet_d_32_32 <= ((ldq_rel1_beat_upd_q[0] & ldq_rel1_dbeat_val[4]) | (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[0] & (~ldqe_rel_datClr_32_32)))
    ldqe_rel_datRet_d_33_33 <= ((ldq_rel1_beat_upd_q[1] & ldq_rel1_dbeat_val[4]) | (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[1] & (~ldqe_rel_datClr_33_33)))
    ldqe_rel_datRet_d_34_34 <= ((ldq_rel1_beat_upd_q[2] & ldq_rel1_dbeat_val[4]) | (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[2] & (~ldqe_rel_datClr_34_34)))
    ldqe_rel_datRet_d_35_35 <= ((ldq_rel1_beat_upd_q[3] & ldq_rel1_dbeat_val[4]) | (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[3] & (~ldqe_rel_datClr_35_35)))
    ldqe_rel_datRet_d_36_36 <= ((ldq_rel1_beat_upd_q[4] & ldq_rel1_dbeat_val[4]) | (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[4] & (~ldqe_rel_datClr_36_36)))
    ldqe_rel_datRet_d_37_37 <= ((ldq_rel1_beat_upd_q[5] & ldq_rel1_dbeat_val[4]) | (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[5] & (~ldqe_rel_datClr_37_37)))
    ldqe_rel_datRet_d_38_38 <= ((ldq_rel1_beat_upd_q[6] & ldq_rel1_dbeat_val[4]) | (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[6] & (~ldqe_rel_datClr_38_38)))
    ldqe_rel_datRet_d_39_39 <= ((ldq_rel1_beat_upd_q[7] & ldq_rel1_dbeat_val[4]) | (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[7] & (~ldqe_rel_datClr_39_39)))
    ldqe_rel_datRet_d_40_40 <= ((ldq_rel1_beat_upd_q[0] & ldq_rel1_dbeat_val[5]) | (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[0] & (~ldqe_rel_datClr_40_40)))
    ldqe_rel_datRet_d_41_41 <= ((ldq_rel1_beat_upd_q[1] & ldq_rel1_dbeat_val[5]) | (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[1] & (~ldqe_rel_datClr_41_41)))
    ldqe_rel_datRet_d_42_42 <= ((ldq_rel1_beat_upd_q[2] & ldq_rel1_dbeat_val[5]) | (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[2] & (~ldqe_rel_datClr_42_42)))
    ldqe_rel_datRet_d_43_43 <= ((ldq_rel1_beat_upd_q[3] & ldq_rel1_dbeat_val[5]) | (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[3] & (~ldqe_rel_datClr_43_43)))
    ldqe_rel_datRet_d_44_44 <= ((ldq_rel1_beat_upd_q[4] & ldq_rel1_dbeat_val[5]) | (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[4] & (~ldqe_rel_datClr_44_44)))
    ldqe_rel_datRet_d_45_45 <= ((ldq_rel1_beat_upd_q[5] & ldq_rel1_dbeat_val[5]) | (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[5] & (~ldqe_rel_datClr_45_45)))
    ldqe_rel_datRet_d_46_46 <= ((ldq_rel1_beat_upd_q[6] & ldq_rel1_dbeat_val[5]) | (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[6] & (~ldqe_rel_datClr_46_46)))
    ldqe_rel_datRet_d_47_47 <= ((ldq_rel1_beat_upd_q[7] & ldq_rel1_dbeat_val[5]) | (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[7] & (~ldqe_rel_datClr_47_47)))
    ldqe_rel_datRet_d_48_48 <= ((ldq_rel1_beat_upd_q[0] & ldq_rel1_dbeat_val[6]) | (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[0] & (~ldqe_rel_datClr_48_48)))
    ldqe_rel_datRet_d_49_49 <= ((ldq_rel1_beat_upd_q[1] & ldq_rel1_dbeat_val[6]) | (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[1] & (~ldqe_rel_datClr_49_49)))
    ldqe_rel_datRet_d_50_50 <= ((ldq_rel1_beat_upd_q[2] & ldq_rel1_dbeat_val[6]) | (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[2] & (~ldqe_rel_datClr_50_50)))
    ldqe_rel_datRet_d_51_51 <= ((ldq_rel1_beat_upd_q[3] & ldq_rel1_dbeat_val[6]) | (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[3] & (~ldqe_rel_datClr_51_51)))
    ldqe_rel_datRet_d_52_52 <= ((ldq_rel1_beat_upd_q[4] & ldq_rel1_dbeat_val[6]) | (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[4] & (~ldqe_rel_datClr_52_52)))
    ldqe_rel_datRet_d_53_53 <= ((ldq_rel1_beat_upd_q[5] & ldq_rel1_dbeat_val[6]) | (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[5] & (~ldqe_rel_datClr_53_53)))
    ldqe_rel_datRet_d_54_54 <= ((ldq_rel1_beat_upd_q[6] & ldq_rel1_dbeat_val[6]) | (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[6] & (~ldqe_rel_datClr_54_54)))
    ldqe_rel_datRet_d_55_55 <= ((ldq_rel1_beat_upd_q[7] & ldq_rel1_dbeat_val[6]) | (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[7] & (~ldqe_rel_datClr_55_55)))
    ldqe_rel_datRet_d_56_56 <= ((ldq_rel1_beat_upd_q[0] & ldq_rel1_dbeat_val[7]) | (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[0] & (~ldqe_rel_datClr_56_56)))
    ldqe_rel_datRet_d_57_57 <= ((ldq_rel1_beat_upd_q[1] & ldq_rel1_dbeat_val[7]) | (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[1] & (~ldqe_rel_datClr_57_57)))
    ldqe_rel_datRet_d_58_58 <= ((ldq_rel1_beat_upd_q[2] & ldq_rel1_dbeat_val[7]) | (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[2] & (~ldqe_rel_datClr_58_58)))
    ldqe_rel_datRet_d_59_59 <= ((ldq_rel1_beat_upd_q[3] & ldq_rel1_dbeat_val[7]) | (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[3] & (~ldqe_rel_datClr_59_59)))
    ldqe_rel_datRet_d_60_60 <= ((ldq_rel1_beat_upd_q[4] & ldq_rel1_dbeat_val[7]) | (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[4] & (~ldqe_rel_datClr_60_60)))
    ldqe_rel_datRet_d_61_61 <= ((ldq_rel1_beat_upd_q[5] & ldq_rel1_dbeat_val[7]) | (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[5] & (~ldqe_rel_datClr_61_61)))
    ldqe_rel_datRet_d_62_62 <= ((ldq_rel1_beat_upd_q[6] & ldq_rel1_dbeat_val[7]) | (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[6] & (~ldqe_rel_datClr_62_62)))
    ldqe_rel_datRet_d_63_63 <= ((ldq_rel1_beat_upd_q[7] & ldq_rel1_dbeat_val[7]) | (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[7] & (~ldqe_rel_datClr_63_63)))
    ldqe_rel_datRet_d <= cat(
      ldqe_rel_datRet_d_63_63, ldqe_rel_datRet_d_62_62, ldqe_rel_datRet_d_61_61,
      ldqe_rel_datRet_d_60_60, ldqe_rel_datRet_d_59_59, ldqe_rel_datRet_d_58_58,
      ldqe_rel_datRet_d_57_57, ldqe_rel_datRet_d_56_56, ldqe_rel_datRet_d_55_55,
      ldqe_rel_datRet_d_54_54, ldqe_rel_datRet_d_53_53, ldqe_rel_datRet_d_52_52,
      ldqe_rel_datRet_d_51_51, ldqe_rel_datRet_d_50_50, ldqe_rel_datRet_d_49_49,
      ldqe_rel_datRet_d_48_48, ldqe_rel_datRet_d_47_47, ldqe_rel_datRet_d_46_46,
      ldqe_rel_datRet_d_45_45, ldqe_rel_datRet_d_44_44, ldqe_rel_datRet_d_43_43,
      ldqe_rel_datRet_d_42_42, ldqe_rel_datRet_d_41_41, ldqe_rel_datRet_d_40_40,
      ldqe_rel_datRet_d_39_39, ldqe_rel_datRet_d_38_38, ldqe_rel_datRet_d_37_37,
      ldqe_rel_datRet_d_36_36, ldqe_rel_datRet_d_35_35, ldqe_rel_datRet_d_34_34,
      ldqe_rel_datRet_d_33_33, ldqe_rel_datRet_d_32_32, ldqe_rel_datRet_d_31_31,
      ldqe_rel_datRet_d_30_30, ldqe_rel_datRet_d_29_29, ldqe_rel_datRet_d_28_28,
      ldqe_rel_datRet_d_27_27, ldqe_rel_datRet_d_26_26, ldqe_rel_datRet_d_25_25,
      ldqe_rel_datRet_d_24_24, ldqe_rel_datRet_d_23_23, ldqe_rel_datRet_d_22_22,
      ldqe_rel_datRet_d_21_21, ldqe_rel_datRet_d_20_20, ldqe_rel_datRet_d_19_19,
      ldqe_rel_datRet_d_18_18, ldqe_rel_datRet_d_17_17, ldqe_rel_datRet_d_16_16,
      ldqe_rel_datRet_d_15_15, ldqe_rel_datRet_d_14_14, ldqe_rel_datRet_d_13_13,
      ldqe_rel_datRet_d_12_12, ldqe_rel_datRet_d_11_11, ldqe_rel_datRet_d_10_10,
      ldqe_rel_datRet_d_9_9, ldqe_rel_datRet_d_8_8, ldqe_rel_datRet_d_7_7, ldqe_rel_datRet_d_6_6,
      ldqe_rel_datRet_d_5_5, ldqe_rel_datRet_d_4_4, ldqe_rel_datRet_d_3_3, ldqe_rel_datRet_d_2_2,
      ldqe_rel_datRet_d_1_1, ldqe_rel_datRet_d_0_0
    )
    ldqe_relAttempts_ctrl_1_0 <= cat(ldq_rel2_sentL1[0], (ldq_rel2_sentL1_blk[0] & (~ldqe_relAttempts_done_0_0)))
    ldqe_relAttempts_ctrl_3_2 <= cat(ldq_rel2_sentL1[1], (ldq_rel2_sentL1_blk[1] & (~ldqe_relAttempts_done_1_1)))
    ldqe_relAttempts_ctrl_5_4 <= cat(ldq_rel2_sentL1[2], (ldq_rel2_sentL1_blk[2] & (~ldqe_relAttempts_done_2_2)))
    ldqe_relAttempts_ctrl_7_6 <= cat(ldq_rel2_sentL1[3], (ldq_rel2_sentL1_blk[3] & (~ldqe_relAttempts_done_3_3)))
    ldqe_relAttempts_ctrl_9_8 <= cat(ldq_rel2_sentL1[4], (ldq_rel2_sentL1_blk[4] & (~ldqe_relAttempts_done_4_4)))
    ldqe_relAttempts_ctrl_11_10 <= cat(ldq_rel2_sentL1[5], (ldq_rel2_sentL1_blk[5] & (~ldqe_relAttempts_done_5_5)))
    ldqe_relAttempts_ctrl_13_12 <= cat(ldq_rel2_sentL1[6], (ldq_rel2_sentL1_blk[6] & (~ldqe_relAttempts_done_6_6)))
    ldqe_relAttempts_ctrl_15_14 <= cat(ldq_rel2_sentL1[7], (ldq_rel2_sentL1_blk[7] & (~ldqe_relAttempts_done_7_7)))
    ldqe_relAttempts_ctrl <= cat(
      ldqe_relAttempts_ctrl_15_14, ldqe_relAttempts_ctrl_13_12, ldqe_relAttempts_ctrl_11_10,
      ldqe_relAttempts_ctrl_9_8, ldqe_relAttempts_ctrl_7_6, ldqe_relAttempts_ctrl_5_4,
      ldqe_relAttempts_ctrl_3_2, ldqe_relAttempts_ctrl_1_0
    )
    ldqe_relAttempts_decr_2_0 <= (ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_dout - lit(1, width: 3))
    ldqe_relAttempts_decr_5_3 <= (ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_dout - lit(1, width: 3))
    ldqe_relAttempts_decr_8_6 <= (ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_dout - lit(1, width: 3))
    ldqe_relAttempts_decr_11_9 <= (ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_dout - lit(1, width: 3))
    ldqe_relAttempts_decr_14_12 <= (ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_dout - lit(1, width: 3))
    ldqe_relAttempts_decr_17_15 <= (ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_dout - lit(1, width: 3))
    ldqe_relAttempts_decr_20_18 <= (ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_dout - lit(1, width: 3))
    ldqe_relAttempts_decr_23_21 <= (ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_dout - lit(1, width: 3))
    ldqe_relAttempts_decr <= cat(
      ldqe_relAttempts_decr_23_21, ldqe_relAttempts_decr_20_18, ldqe_relAttempts_decr_17_15,
      ldqe_relAttempts_decr_14_12, ldqe_relAttempts_decr_11_9, ldqe_relAttempts_decr_8_6,
      ldqe_relAttempts_decr_5_3, ldqe_relAttempts_decr_2_0
    )
    ldqe_relAttempts_d_2_0 <= case_expr(ldqe_relAttempts_ctrl_1_0, {
      0 => ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_dout,
      1 => ldqe_relAttempts_decr_2_0
    }, default: spr_lsucr0_lca_ovrd, width: 3)
    ldqe_relAttempts_d_5_3 <= case_expr(ldqe_relAttempts_ctrl_3_2, {
      0 => ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_dout,
      1 => ldqe_relAttempts_decr_5_3
    }, default: spr_lsucr0_lca_ovrd, width: 3)
    ldqe_relAttempts_d_8_6 <= case_expr(ldqe_relAttempts_ctrl_5_4, {
      0 => ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_dout,
      1 => ldqe_relAttempts_decr_8_6
    }, default: spr_lsucr0_lca_ovrd, width: 3)
    ldqe_relAttempts_d_11_9 <= case_expr(ldqe_relAttempts_ctrl_7_6, {
      0 => ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_dout,
      1 => ldqe_relAttempts_decr_11_9
    }, default: spr_lsucr0_lca_ovrd, width: 3)
    ldqe_relAttempts_d_14_12 <= case_expr(ldqe_relAttempts_ctrl_9_8, {
      0 => ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_dout,
      1 => ldqe_relAttempts_decr_14_12
    }, default: spr_lsucr0_lca_ovrd, width: 3)
    ldqe_relAttempts_d_17_15 <= case_expr(ldqe_relAttempts_ctrl_11_10, {
      0 => ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_dout,
      1 => ldqe_relAttempts_decr_17_15
    }, default: spr_lsucr0_lca_ovrd, width: 3)
    ldqe_relAttempts_d_20_18 <= case_expr(ldqe_relAttempts_ctrl_13_12, {
      0 => ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_dout,
      1 => ldqe_relAttempts_decr_20_18
    }, default: spr_lsucr0_lca_ovrd, width: 3)
    ldqe_relAttempts_d_23_21 <= case_expr(ldqe_relAttempts_ctrl_15_14, {
      0 => ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_dout,
      1 => ldqe_relAttempts_decr_23_21
    }, default: spr_lsucr0_lca_ovrd, width: 3)
    ldqe_relAttempts_d <= cat(
      ldqe_relAttempts_d_23_21, ldqe_relAttempts_d_20_18, ldqe_relAttempts_d_17_15,
      ldqe_relAttempts_d_14_12, ldqe_relAttempts_d_11_9, ldqe_relAttempts_d_8_6,
      ldqe_relAttempts_d_5_3, ldqe_relAttempts_d_2_0
    )
    ldqe_relAttempts_done_0_0 <= (~reduce_or(ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_dout))
    ldqe_relAttempts_done_1_1 <= (~reduce_or(ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_dout))
    ldqe_relAttempts_done_2_2 <= (~reduce_or(ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_dout))
    ldqe_relAttempts_done_3_3 <= (~reduce_or(ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_dout))
    ldqe_relAttempts_done_4_4 <= (~reduce_or(ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_dout))
    ldqe_relAttempts_done_5_5 <= (~reduce_or(ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_dout))
    ldqe_relAttempts_done_6_6 <= (~reduce_or(ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_dout))
    ldqe_relAttempts_done_7_7 <= (~reduce_or(ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_dout))
    ldqe_relAttempts_done <= cat(
      ldqe_relAttempts_done_7_7, ldqe_relAttempts_done_6_6, ldqe_relAttempts_done_5_5,
      ldqe_relAttempts_done_4_4, ldqe_relAttempts_done_3_3, ldqe_relAttempts_done_2_2,
      ldqe_relAttempts_done_1_1, ldqe_relAttempts_done_0_0
    )
    ldqe_relThreshold_met_0_0 <= ((ldqe_relAttempts_done_0_0 & ldqe_relBeats_val_0_0) & ldq_rel1_beats_home[0])
    ldqe_relThreshold_met_1_1 <= ((ldqe_relAttempts_done_1_1 & ldqe_relBeats_val_1_1) & ldq_rel1_beats_home[1])
    ldqe_relThreshold_met_2_2 <= ((ldqe_relAttempts_done_2_2 & ldqe_relBeats_val_2_2) & ldq_rel1_beats_home[2])
    ldqe_relThreshold_met_3_3 <= ((ldqe_relAttempts_done_3_3 & ldqe_relBeats_val_3_3) & ldq_rel1_beats_home[3])
    ldqe_relThreshold_met_4_4 <= ((ldqe_relAttempts_done_4_4 & ldqe_relBeats_val_4_4) & ldq_rel1_beats_home[4])
    ldqe_relThreshold_met_5_5 <= ((ldqe_relAttempts_done_5_5 & ldqe_relBeats_val_5_5) & ldq_rel1_beats_home[5])
    ldqe_relThreshold_met_6_6 <= ((ldqe_relAttempts_done_6_6 & ldqe_relBeats_val_6_6) & ldq_rel1_beats_home[6])
    ldqe_relThreshold_met_7_7 <= ((ldqe_relAttempts_done_7_7 & ldqe_relBeats_val_7_7) & ldq_rel1_beats_home[7])
    ldqe_relThreshold_met <= cat(
      ldqe_relThreshold_met_7_7, ldqe_relThreshold_met_6_6, ldqe_relThreshold_met_5_5,
      ldqe_relThreshold_met_4_4, ldqe_relThreshold_met_3_3, ldqe_relThreshold_met_2_2,
      ldqe_relThreshold_met_1_1, ldqe_relThreshold_met_0_0
    )
    ldq_rel1_arb_sent_d_0_0 <= ldq_rel0_arb_sent[0]
    ldq_rel1_arb_sent_d_1_1 <= ldq_rel0_arb_sent[1]
    ldq_rel1_arb_sent_d_2_2 <= ldq_rel0_arb_sent[2]
    ldq_rel1_arb_sent_d_3_3 <= ldq_rel0_arb_sent[3]
    ldq_rel1_arb_sent_d_4_4 <= ldq_rel0_arb_sent[4]
    ldq_rel1_arb_sent_d_5_5 <= ldq_rel0_arb_sent[5]
    ldq_rel1_arb_sent_d_6_6 <= ldq_rel0_arb_sent[6]
    ldq_rel1_arb_sent_d_7_7 <= ldq_rel0_arb_sent[7]
    ldq_rel1_arb_sent_d <= cat(
      ldq_rel1_arb_sent_d_7_7, ldq_rel1_arb_sent_d_6_6, ldq_rel1_arb_sent_d_5_5,
      ldq_rel1_arb_sent_d_4_4, ldq_rel1_arb_sent_d_3_3, ldq_rel1_arb_sent_d_2_2,
      ldq_rel1_arb_sent_d_1_1, ldq_rel1_arb_sent_d_0_0
    )
    ldq_rel0_arb_beats_7_0 <= (ldq_rel0_beat_upd & ldq_rel0_arb_sent[0].replicate(8))
    ldq_rel0_arb_beats_15_8 <= (ldq_rel0_beat_upd & ldq_rel0_arb_sent[1].replicate(8))
    ldq_rel0_arb_beats_23_16 <= (ldq_rel0_beat_upd & ldq_rel0_arb_sent[2].replicate(8))
    ldq_rel0_arb_beats_31_24 <= (ldq_rel0_beat_upd & ldq_rel0_arb_sent[3].replicate(8))
    ldq_rel0_arb_beats_39_32 <= (ldq_rel0_beat_upd & ldq_rel0_arb_sent[4].replicate(8))
    ldq_rel0_arb_beats_47_40 <= (ldq_rel0_beat_upd & ldq_rel0_arb_sent[5].replicate(8))
    ldq_rel0_arb_beats_55_48 <= (ldq_rel0_beat_upd & ldq_rel0_arb_sent[6].replicate(8))
    ldq_rel0_arb_beats_63_56 <= (ldq_rel0_beat_upd & ldq_rel0_arb_sent[7].replicate(8))
    ldq_rel0_arb_beats <= cat(
      ldq_rel0_arb_beats_63_56, ldq_rel0_arb_beats_55_48, ldq_rel0_arb_beats_47_40,
      ldq_rel0_arb_beats_39_32, ldq_rel0_arb_beats_31_24, ldq_rel0_arb_beats_23_16,
      ldq_rel0_arb_beats_15_8, ldq_rel0_arb_beats_7_0
    )
    ldq_rel1_arb_beats_7_0 <= (ldq_rel1_beat_upd_q & ldq_rel1_arb_sent_q[0].replicate(8))
    ldq_rel1_arb_beats_15_8 <= (ldq_rel1_beat_upd_q & ldq_rel1_arb_sent_q[1].replicate(8))
    ldq_rel1_arb_beats_23_16 <= (ldq_rel1_beat_upd_q & ldq_rel1_arb_sent_q[2].replicate(8))
    ldq_rel1_arb_beats_31_24 <= (ldq_rel1_beat_upd_q & ldq_rel1_arb_sent_q[3].replicate(8))
    ldq_rel1_arb_beats_39_32 <= (ldq_rel1_beat_upd_q & ldq_rel1_arb_sent_q[4].replicate(8))
    ldq_rel1_arb_beats_47_40 <= (ldq_rel1_beat_upd_q & ldq_rel1_arb_sent_q[5].replicate(8))
    ldq_rel1_arb_beats_55_48 <= (ldq_rel1_beat_upd_q & ldq_rel1_arb_sent_q[6].replicate(8))
    ldq_rel1_arb_beats_63_56 <= (ldq_rel1_beat_upd_q & ldq_rel1_arb_sent_q[7].replicate(8))
    ldq_rel1_arb_beats <= cat(
      ldq_rel1_arb_beats_63_56, ldq_rel1_arb_beats_55_48, ldq_rel1_arb_beats_47_40,
      ldq_rel1_arb_beats_39_32, ldq_rel1_arb_beats_31_24, ldq_rel1_arb_beats_23_16,
      ldq_rel1_arb_beats_15_8, ldq_rel1_arb_beats_7_0
    )
    ldq_rel2_arb_beats_7_0 <= (ldq_rel2_beat_upd_q & ldq_rel2_entrySent[0].replicate(8))
    ldq_rel2_arb_beats_15_8 <= (ldq_rel2_beat_upd_q & ldq_rel2_entrySent[1].replicate(8))
    ldq_rel2_arb_beats_23_16 <= (ldq_rel2_beat_upd_q & ldq_rel2_entrySent[2].replicate(8))
    ldq_rel2_arb_beats_31_24 <= (ldq_rel2_beat_upd_q & ldq_rel2_entrySent[3].replicate(8))
    ldq_rel2_arb_beats_39_32 <= (ldq_rel2_beat_upd_q & ldq_rel2_entrySent[4].replicate(8))
    ldq_rel2_arb_beats_47_40 <= (ldq_rel2_beat_upd_q & ldq_rel2_entrySent[5].replicate(8))
    ldq_rel2_arb_beats_55_48 <= (ldq_rel2_beat_upd_q & ldq_rel2_entrySent[6].replicate(8))
    ldq_rel2_arb_beats_63_56 <= (ldq_rel2_beat_upd_q & ldq_rel2_entrySent[7].replicate(8))
    ldq_rel2_arb_beats <= cat(
      ldq_rel2_arb_beats_63_56, ldq_rel2_arb_beats_55_48, ldq_rel2_arb_beats_47_40,
      ldq_rel2_arb_beats_39_32, ldq_rel2_arb_beats_31_24, ldq_rel2_arb_beats_23_16,
      ldq_rel2_arb_beats_15_8, ldq_rel2_arb_beats_7_0
    )
    ldqe_relBeats_avail_7_0 <= (ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout & (~((ldq_rel0_arb_beats_7_0 | ldq_rel1_arb_beats_7_0) | ldq_rel2_arb_beats_7_0)))
    ldqe_relBeats_avail_15_8 <= (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout & (~((ldq_rel0_arb_beats_15_8 | ldq_rel1_arb_beats_15_8) | ldq_rel2_arb_beats_15_8)))
    ldqe_relBeats_avail_23_16 <= (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout & (~((ldq_rel0_arb_beats_23_16 | ldq_rel1_arb_beats_23_16) | ldq_rel2_arb_beats_23_16)))
    ldqe_relBeats_avail_31_24 <= (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout & (~((ldq_rel0_arb_beats_31_24 | ldq_rel1_arb_beats_31_24) | ldq_rel2_arb_beats_31_24)))
    ldqe_relBeats_avail_39_32 <= (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout & (~((ldq_rel0_arb_beats_39_32 | ldq_rel1_arb_beats_39_32) | ldq_rel2_arb_beats_39_32)))
    ldqe_relBeats_avail_47_40 <= (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout & (~((ldq_rel0_arb_beats_47_40 | ldq_rel1_arb_beats_47_40) | ldq_rel2_arb_beats_47_40)))
    ldqe_relBeats_avail_55_48 <= (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout & (~((ldq_rel0_arb_beats_55_48 | ldq_rel1_arb_beats_55_48) | ldq_rel2_arb_beats_55_48)))
    ldqe_relBeats_avail_63_56 <= (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout & (~((ldq_rel0_arb_beats_63_56 | ldq_rel1_arb_beats_63_56) | ldq_rel2_arb_beats_63_56)))
    ldqe_relBeats_avail <= cat(
      ldqe_relBeats_avail_63_56, ldqe_relBeats_avail_55_48, ldqe_relBeats_avail_47_40,
      ldqe_relBeats_avail_39_32, ldqe_relBeats_avail_31_24, ldqe_relBeats_avail_23_16,
      ldqe_relBeats_avail_15_8, ldqe_relBeats_avail_7_0
    )
    ldqe_relBeats_val_0_0 <= reduce_or(ldqe_relBeats_avail_7_0)
    ldqe_relBeats_val_1_1 <= reduce_or(ldqe_relBeats_avail_15_8)
    ldqe_relBeats_val_2_2 <= reduce_or(ldqe_relBeats_avail_23_16)
    ldqe_relBeats_val_3_3 <= reduce_or(ldqe_relBeats_avail_31_24)
    ldqe_relBeats_val_4_4 <= reduce_or(ldqe_relBeats_avail_39_32)
    ldqe_relBeats_val_5_5 <= reduce_or(ldqe_relBeats_avail_47_40)
    ldqe_relBeats_val_6_6 <= reduce_or(ldqe_relBeats_avail_55_48)
    ldqe_relBeats_val_7_7 <= reduce_or(ldqe_relBeats_avail_63_56)
    ldqe_relBeats_val <= cat(
      ldqe_relBeats_val_7_7, ldqe_relBeats_val_6_6, ldqe_relBeats_val_5_5, ldqe_relBeats_val_4_4,
      ldqe_relBeats_val_3_3, ldqe_relBeats_val_2_2, ldqe_relBeats_val_1_1, ldqe_relBeats_val_0_0
    )
    _ldqe_relbeats_nxt_0_0_5 = (~((ldq_rel0_arb_beats_7_0[7..1] | ldq_rel1_arb_beats_7_0[7..1]) | ldq_rel2_arb_beats_7_0[7..1]))
    _ldqe_relbeats_nxt_0_0_6 = (~(ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[7..1] & _ldqe_relbeats_nxt_0_0_5))
    _ldqe_relbeats_nxt_0_0_7 = (ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[0] & (~((ldq_rel0_arb_beats_7_0[0] | ldq_rel1_arb_beats_7_0[0]) | ldq_rel2_arb_beats_7_0[0])))
    ldqe_relBeats_nxt_0_0 <= (reduce_and(_ldqe_relbeats_nxt_0_0_6) & _ldqe_relbeats_nxt_0_0_7)
    _ldqe_relbeats_nxt_1_1_8 = (~((ldq_rel0_arb_beats_7_0[7..2] | ldq_rel1_arb_beats_7_0[7..2]) | ldq_rel2_arb_beats_7_0[7..2]))
    _ldqe_relbeats_nxt_1_1_9 = (~(ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[7..2] & _ldqe_relbeats_nxt_1_1_8))
    _ldqe_relbeats_nxt_1_1_10 = (ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[1] & (~((ldq_rel0_arb_beats_7_0[1] | ldq_rel1_arb_beats_7_0[1]) | ldq_rel2_arb_beats_7_0[1])))
    ldqe_relBeats_nxt_1_1 <= (reduce_and(_ldqe_relbeats_nxt_1_1_9) & _ldqe_relbeats_nxt_1_1_10)
    _ldqe_relbeats_nxt_2_2_11 = (~((ldq_rel0_arb_beats_7_0[7..3] | ldq_rel1_arb_beats_7_0[7..3]) | ldq_rel2_arb_beats_7_0[7..3]))
    _ldqe_relbeats_nxt_2_2_12 = (~(ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[7..3] & _ldqe_relbeats_nxt_2_2_11))
    _ldqe_relbeats_nxt_2_2_13 = (ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[2] & (~((ldq_rel0_arb_beats_7_0[2] | ldq_rel1_arb_beats_7_0[2]) | ldq_rel2_arb_beats_7_0[2])))
    ldqe_relBeats_nxt_2_2 <= (reduce_and(_ldqe_relbeats_nxt_2_2_12) & _ldqe_relbeats_nxt_2_2_13)
    _ldqe_relbeats_nxt_3_3_14 = (~((ldq_rel0_arb_beats_7_0[7..4] | ldq_rel1_arb_beats_7_0[7..4]) | ldq_rel2_arb_beats_7_0[7..4]))
    _ldqe_relbeats_nxt_3_3_15 = (~(ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[7..4] & _ldqe_relbeats_nxt_3_3_14))
    _ldqe_relbeats_nxt_3_3_16 = (ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[3] & (~((ldq_rel0_arb_beats_7_0[3] | ldq_rel1_arb_beats_7_0[3]) | ldq_rel2_arb_beats_7_0[3])))
    ldqe_relBeats_nxt_3_3 <= (reduce_and(_ldqe_relbeats_nxt_3_3_15) & _ldqe_relbeats_nxt_3_3_16)
    _ldqe_relbeats_nxt_4_4_17 = (~((ldq_rel0_arb_beats_7_0[7..5] | ldq_rel1_arb_beats_7_0[7..5]) | ldq_rel2_arb_beats_7_0[7..5]))
    _ldqe_relbeats_nxt_4_4_18 = (~(ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[7..5] & _ldqe_relbeats_nxt_4_4_17))
    _ldqe_relbeats_nxt_4_4_19 = (ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[4] & (~((ldq_rel0_arb_beats_7_0[4] | ldq_rel1_arb_beats_7_0[4]) | ldq_rel2_arb_beats_7_0[4])))
    ldqe_relBeats_nxt_4_4 <= (reduce_and(_ldqe_relbeats_nxt_4_4_18) & _ldqe_relbeats_nxt_4_4_19)
    _ldqe_relbeats_nxt_5_5_20 = (~((ldq_rel0_arb_beats_7_0[7..6] | ldq_rel1_arb_beats_7_0[7..6]) | ldq_rel2_arb_beats_7_0[7..6]))
    _ldqe_relbeats_nxt_5_5_21 = (~(ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[7..6] & _ldqe_relbeats_nxt_5_5_20))
    _ldqe_relbeats_nxt_5_5_22 = (ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[5] & (~((ldq_rel0_arb_beats_7_0[5] | ldq_rel1_arb_beats_7_0[5]) | ldq_rel2_arb_beats_7_0[5])))
    ldqe_relBeats_nxt_5_5 <= (reduce_and(_ldqe_relbeats_nxt_5_5_21) & _ldqe_relbeats_nxt_5_5_22)
    _ldqe_relbeats_nxt_6_6_23 = (ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[7] & (~((ldq_rel0_arb_beats_7_0[7] | ldq_rel1_arb_beats_7_0[7]) | ldq_rel2_arb_beats_7_0[7])))
    _ldqe_relbeats_nxt_6_6_24 = (ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout[6] & (~((ldq_rel0_arb_beats_7_0[6] | ldq_rel1_arb_beats_7_0[6]) | ldq_rel2_arb_beats_7_0[6])))
    ldqe_relBeats_nxt_6_6 <= (reduce_and((~_ldqe_relbeats_nxt_6_6_23)) & _ldqe_relbeats_nxt_6_6_24)
    ldqe_relBeats_nxt_7_7 <= _ldqe_relbeats_nxt_6_6_23
    _ldqe_relbeats_nxt_8_8_25 = ((ldq_rel0_arb_beats_15_8[7..1] | ldq_rel1_arb_beats_15_8[7..1]) | ldq_rel2_arb_beats_15_8[7..1])
    _ldqe_relbeats_nxt_8_8_26 = (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[7..1] & (~_ldqe_relbeats_nxt_8_8_25))
    _ldqe_relbeats_nxt_8_8_27 = (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[0] & (~((ldq_rel0_arb_beats_15_8[0] | ldq_rel1_arb_beats_15_8[0]) | ldq_rel2_arb_beats_15_8[0])))
    ldqe_relBeats_nxt_8_8 <= (reduce_and((~_ldqe_relbeats_nxt_8_8_26)) & _ldqe_relbeats_nxt_8_8_27)
    _ldqe_relbeats_nxt_9_9_28 = ((ldq_rel0_arb_beats_15_8[7..2] | ldq_rel1_arb_beats_15_8[7..2]) | ldq_rel2_arb_beats_15_8[7..2])
    _ldqe_relbeats_nxt_9_9_29 = (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[7..2] & (~_ldqe_relbeats_nxt_9_9_28))
    _ldqe_relbeats_nxt_9_9_30 = (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[1] & (~((ldq_rel0_arb_beats_15_8[1] | ldq_rel1_arb_beats_15_8[1]) | ldq_rel2_arb_beats_15_8[1])))
    ldqe_relBeats_nxt_9_9 <= (reduce_and((~_ldqe_relbeats_nxt_9_9_29)) & _ldqe_relbeats_nxt_9_9_30)
    _ldqe_relbeats_nxt_10_10_31 = ((ldq_rel0_arb_beats_15_8[7..3] | ldq_rel1_arb_beats_15_8[7..3]) | ldq_rel2_arb_beats_15_8[7..3])
    _ldqe_relbeats_nxt_10_10_32 = (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[7..3] & (~_ldqe_relbeats_nxt_10_10_31))
    _ldqe_relbeats_nxt_10_10_33 = (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[2] & (~((ldq_rel0_arb_beats_15_8[2] | ldq_rel1_arb_beats_15_8[2]) | ldq_rel2_arb_beats_15_8[2])))
    ldqe_relBeats_nxt_10_10 <= (reduce_and((~_ldqe_relbeats_nxt_10_10_32)) & _ldqe_relbeats_nxt_10_10_33)
    _ldqe_relbeats_nxt_11_11_34 = ((ldq_rel0_arb_beats_15_8[7..4] | ldq_rel1_arb_beats_15_8[7..4]) | ldq_rel2_arb_beats_15_8[7..4])
    _ldqe_relbeats_nxt_11_11_35 = (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[7..4] & (~_ldqe_relbeats_nxt_11_11_34))
    _ldqe_relbeats_nxt_11_11_36 = (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[3] & (~((ldq_rel0_arb_beats_15_8[3] | ldq_rel1_arb_beats_15_8[3]) | ldq_rel2_arb_beats_15_8[3])))
    ldqe_relBeats_nxt_11_11 <= (reduce_and((~_ldqe_relbeats_nxt_11_11_35)) & _ldqe_relbeats_nxt_11_11_36)
    _ldqe_relbeats_nxt_12_12_37 = ((ldq_rel0_arb_beats_15_8[7..5] | ldq_rel1_arb_beats_15_8[7..5]) | ldq_rel2_arb_beats_15_8[7..5])
    _ldqe_relbeats_nxt_12_12_38 = (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[7..5] & (~_ldqe_relbeats_nxt_12_12_37))
    _ldqe_relbeats_nxt_12_12_39 = (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[4] & (~((ldq_rel0_arb_beats_15_8[4] | ldq_rel1_arb_beats_15_8[4]) | ldq_rel2_arb_beats_15_8[4])))
    ldqe_relBeats_nxt_12_12 <= (reduce_and((~_ldqe_relbeats_nxt_12_12_38)) & _ldqe_relbeats_nxt_12_12_39)
    _ldqe_relbeats_nxt_13_13_40 = ((ldq_rel0_arb_beats_15_8[7..6] | ldq_rel1_arb_beats_15_8[7..6]) | ldq_rel2_arb_beats_15_8[7..6])
    _ldqe_relbeats_nxt_13_13_41 = (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[7..6] & (~_ldqe_relbeats_nxt_13_13_40))
    _ldqe_relbeats_nxt_13_13_42 = (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[5] & (~((ldq_rel0_arb_beats_15_8[5] | ldq_rel1_arb_beats_15_8[5]) | ldq_rel2_arb_beats_15_8[5])))
    ldqe_relBeats_nxt_13_13 <= (reduce_and((~_ldqe_relbeats_nxt_13_13_41)) & _ldqe_relbeats_nxt_13_13_42)
    _ldqe_relbeats_nxt_14_14_43 = (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[7] & (~((ldq_rel0_arb_beats_15_8[7] | ldq_rel1_arb_beats_15_8[7]) | ldq_rel2_arb_beats_15_8[7])))
    _ldqe_relbeats_nxt_14_14_44 = (ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout[6] & (~((ldq_rel0_arb_beats_15_8[6] | ldq_rel1_arb_beats_15_8[6]) | ldq_rel2_arb_beats_15_8[6])))
    ldqe_relBeats_nxt_14_14 <= (reduce_and((~_ldqe_relbeats_nxt_14_14_43)) & _ldqe_relbeats_nxt_14_14_44)
    ldqe_relBeats_nxt_15_15 <= _ldqe_relbeats_nxt_14_14_43
    _ldqe_relbeats_nxt_16_16_45 = ((ldq_rel0_arb_beats_23_16[7..1] | ldq_rel1_arb_beats_23_16[7..1]) | ldq_rel2_arb_beats_23_16[7..1])
    _ldqe_relbeats_nxt_16_16_46 = (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[7..1] & (~_ldqe_relbeats_nxt_16_16_45))
    _ldqe_relbeats_nxt_16_16_47 = (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[0] & (~((ldq_rel0_arb_beats_23_16[0] | ldq_rel1_arb_beats_23_16[0]) | ldq_rel2_arb_beats_23_16[0])))
    ldqe_relBeats_nxt_16_16 <= (reduce_and((~_ldqe_relbeats_nxt_16_16_46)) & _ldqe_relbeats_nxt_16_16_47)
    _ldqe_relbeats_nxt_17_17_48 = ((ldq_rel0_arb_beats_23_16[7..2] | ldq_rel1_arb_beats_23_16[7..2]) | ldq_rel2_arb_beats_23_16[7..2])
    _ldqe_relbeats_nxt_17_17_49 = (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[7..2] & (~_ldqe_relbeats_nxt_17_17_48))
    _ldqe_relbeats_nxt_17_17_50 = (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[1] & (~((ldq_rel0_arb_beats_23_16[1] | ldq_rel1_arb_beats_23_16[1]) | ldq_rel2_arb_beats_23_16[1])))
    ldqe_relBeats_nxt_17_17 <= (reduce_and((~_ldqe_relbeats_nxt_17_17_49)) & _ldqe_relbeats_nxt_17_17_50)
    _ldqe_relbeats_nxt_18_18_51 = ((ldq_rel0_arb_beats_23_16[7..3] | ldq_rel1_arb_beats_23_16[7..3]) | ldq_rel2_arb_beats_23_16[7..3])
    _ldqe_relbeats_nxt_18_18_52 = (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[7..3] & (~_ldqe_relbeats_nxt_18_18_51))
    _ldqe_relbeats_nxt_18_18_53 = (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[2] & (~((ldq_rel0_arb_beats_23_16[2] | ldq_rel1_arb_beats_23_16[2]) | ldq_rel2_arb_beats_23_16[2])))
    ldqe_relBeats_nxt_18_18 <= (reduce_and((~_ldqe_relbeats_nxt_18_18_52)) & _ldqe_relbeats_nxt_18_18_53)
    _ldqe_relbeats_nxt_19_19_54 = ((ldq_rel0_arb_beats_23_16[7..4] | ldq_rel1_arb_beats_23_16[7..4]) | ldq_rel2_arb_beats_23_16[7..4])
    _ldqe_relbeats_nxt_19_19_55 = (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[7..4] & (~_ldqe_relbeats_nxt_19_19_54))
    _ldqe_relbeats_nxt_19_19_56 = (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[3] & (~((ldq_rel0_arb_beats_23_16[3] | ldq_rel1_arb_beats_23_16[3]) | ldq_rel2_arb_beats_23_16[3])))
    ldqe_relBeats_nxt_19_19 <= (reduce_and((~_ldqe_relbeats_nxt_19_19_55)) & _ldqe_relbeats_nxt_19_19_56)
    _ldqe_relbeats_nxt_20_20_57 = ((ldq_rel0_arb_beats_23_16[7..5] | ldq_rel1_arb_beats_23_16[7..5]) | ldq_rel2_arb_beats_23_16[7..5])
    _ldqe_relbeats_nxt_20_20_58 = (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[7..5] & (~_ldqe_relbeats_nxt_20_20_57))
    _ldqe_relbeats_nxt_20_20_59 = (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[4] & (~((ldq_rel0_arb_beats_23_16[4] | ldq_rel1_arb_beats_23_16[4]) | ldq_rel2_arb_beats_23_16[4])))
    ldqe_relBeats_nxt_20_20 <= (reduce_and((~_ldqe_relbeats_nxt_20_20_58)) & _ldqe_relbeats_nxt_20_20_59)
    _ldqe_relbeats_nxt_21_21_60 = ((ldq_rel0_arb_beats_23_16[7..6] | ldq_rel1_arb_beats_23_16[7..6]) | ldq_rel2_arb_beats_23_16[7..6])
    _ldqe_relbeats_nxt_21_21_61 = (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[7..6] & (~_ldqe_relbeats_nxt_21_21_60))
    _ldqe_relbeats_nxt_21_21_62 = (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[5] & (~((ldq_rel0_arb_beats_23_16[5] | ldq_rel1_arb_beats_23_16[5]) | ldq_rel2_arb_beats_23_16[5])))
    ldqe_relBeats_nxt_21_21 <= (reduce_and((~_ldqe_relbeats_nxt_21_21_61)) & _ldqe_relbeats_nxt_21_21_62)
    _ldqe_relbeats_nxt_22_22_63 = (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[7] & (~((ldq_rel0_arb_beats_23_16[7] | ldq_rel1_arb_beats_23_16[7]) | ldq_rel2_arb_beats_23_16[7])))
    _ldqe_relbeats_nxt_22_22_64 = (ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout[6] & (~((ldq_rel0_arb_beats_23_16[6] | ldq_rel1_arb_beats_23_16[6]) | ldq_rel2_arb_beats_23_16[6])))
    ldqe_relBeats_nxt_22_22 <= (reduce_and((~_ldqe_relbeats_nxt_22_22_63)) & _ldqe_relbeats_nxt_22_22_64)
    ldqe_relBeats_nxt_23_23 <= _ldqe_relbeats_nxt_22_22_63
    _ldqe_relbeats_nxt_24_24_65 = ((ldq_rel0_arb_beats_31_24[7..1] | ldq_rel1_arb_beats_31_24[7..1]) | ldq_rel2_arb_beats_31_24[7..1])
    _ldqe_relbeats_nxt_24_24_66 = (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[7..1] & (~_ldqe_relbeats_nxt_24_24_65))
    _ldqe_relbeats_nxt_24_24_67 = (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[0] & (~((ldq_rel0_arb_beats_31_24[0] | ldq_rel1_arb_beats_31_24[0]) | ldq_rel2_arb_beats_31_24[0])))
    ldqe_relBeats_nxt_24_24 <= (reduce_and((~_ldqe_relbeats_nxt_24_24_66)) & _ldqe_relbeats_nxt_24_24_67)
    _ldqe_relbeats_nxt_25_25_68 = ((ldq_rel0_arb_beats_31_24[7..2] | ldq_rel1_arb_beats_31_24[7..2]) | ldq_rel2_arb_beats_31_24[7..2])
    _ldqe_relbeats_nxt_25_25_69 = (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[7..2] & (~_ldqe_relbeats_nxt_25_25_68))
    _ldqe_relbeats_nxt_25_25_70 = (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[1] & (~((ldq_rel0_arb_beats_31_24[1] | ldq_rel1_arb_beats_31_24[1]) | ldq_rel2_arb_beats_31_24[1])))
    ldqe_relBeats_nxt_25_25 <= (reduce_and((~_ldqe_relbeats_nxt_25_25_69)) & _ldqe_relbeats_nxt_25_25_70)
    _ldqe_relbeats_nxt_26_26_71 = ((ldq_rel0_arb_beats_31_24[7..3] | ldq_rel1_arb_beats_31_24[7..3]) | ldq_rel2_arb_beats_31_24[7..3])
    _ldqe_relbeats_nxt_26_26_72 = (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[7..3] & (~_ldqe_relbeats_nxt_26_26_71))
    _ldqe_relbeats_nxt_26_26_73 = (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[2] & (~((ldq_rel0_arb_beats_31_24[2] | ldq_rel1_arb_beats_31_24[2]) | ldq_rel2_arb_beats_31_24[2])))
    ldqe_relBeats_nxt_26_26 <= (reduce_and((~_ldqe_relbeats_nxt_26_26_72)) & _ldqe_relbeats_nxt_26_26_73)
    _ldqe_relbeats_nxt_27_27_74 = ((ldq_rel0_arb_beats_31_24[7..4] | ldq_rel1_arb_beats_31_24[7..4]) | ldq_rel2_arb_beats_31_24[7..4])
    _ldqe_relbeats_nxt_27_27_75 = (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[7..4] & (~_ldqe_relbeats_nxt_27_27_74))
    _ldqe_relbeats_nxt_27_27_76 = (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[3] & (~((ldq_rel0_arb_beats_31_24[3] | ldq_rel1_arb_beats_31_24[3]) | ldq_rel2_arb_beats_31_24[3])))
    ldqe_relBeats_nxt_27_27 <= (reduce_and((~_ldqe_relbeats_nxt_27_27_75)) & _ldqe_relbeats_nxt_27_27_76)
    _ldqe_relbeats_nxt_28_28_77 = ((ldq_rel0_arb_beats_31_24[7..5] | ldq_rel1_arb_beats_31_24[7..5]) | ldq_rel2_arb_beats_31_24[7..5])
    _ldqe_relbeats_nxt_28_28_78 = (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[7..5] & (~_ldqe_relbeats_nxt_28_28_77))
    _ldqe_relbeats_nxt_28_28_79 = (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[4] & (~((ldq_rel0_arb_beats_31_24[4] | ldq_rel1_arb_beats_31_24[4]) | ldq_rel2_arb_beats_31_24[4])))
    ldqe_relBeats_nxt_28_28 <= (reduce_and((~_ldqe_relbeats_nxt_28_28_78)) & _ldqe_relbeats_nxt_28_28_79)
    _ldqe_relbeats_nxt_29_29_80 = ((ldq_rel0_arb_beats_31_24[7..6] | ldq_rel1_arb_beats_31_24[7..6]) | ldq_rel2_arb_beats_31_24[7..6])
    _ldqe_relbeats_nxt_29_29_81 = (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[7..6] & (~_ldqe_relbeats_nxt_29_29_80))
    _ldqe_relbeats_nxt_29_29_82 = (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[5] & (~((ldq_rel0_arb_beats_31_24[5] | ldq_rel1_arb_beats_31_24[5]) | ldq_rel2_arb_beats_31_24[5])))
    ldqe_relBeats_nxt_29_29 <= (reduce_and((~_ldqe_relbeats_nxt_29_29_81)) & _ldqe_relbeats_nxt_29_29_82)
    _ldqe_relbeats_nxt_30_30_83 = (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[7] & (~((ldq_rel0_arb_beats_31_24[7] | ldq_rel1_arb_beats_31_24[7]) | ldq_rel2_arb_beats_31_24[7])))
    _ldqe_relbeats_nxt_30_30_84 = (ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout[6] & (~((ldq_rel0_arb_beats_31_24[6] | ldq_rel1_arb_beats_31_24[6]) | ldq_rel2_arb_beats_31_24[6])))
    ldqe_relBeats_nxt_30_30 <= (reduce_and((~_ldqe_relbeats_nxt_30_30_83)) & _ldqe_relbeats_nxt_30_30_84)
    ldqe_relBeats_nxt_31_31 <= _ldqe_relbeats_nxt_30_30_83
    _ldqe_relbeats_nxt_32_32_85 = ((ldq_rel0_arb_beats_39_32[7..1] | ldq_rel1_arb_beats_39_32[7..1]) | ldq_rel2_arb_beats_39_32[7..1])
    _ldqe_relbeats_nxt_32_32_86 = (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[7..1] & (~_ldqe_relbeats_nxt_32_32_85))
    _ldqe_relbeats_nxt_32_32_87 = (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[0] & (~((ldq_rel0_arb_beats_39_32[0] | ldq_rel1_arb_beats_39_32[0]) | ldq_rel2_arb_beats_39_32[0])))
    ldqe_relBeats_nxt_32_32 <= (reduce_and((~_ldqe_relbeats_nxt_32_32_86)) & _ldqe_relbeats_nxt_32_32_87)
    _ldqe_relbeats_nxt_33_33_88 = ((ldq_rel0_arb_beats_39_32[7..2] | ldq_rel1_arb_beats_39_32[7..2]) | ldq_rel2_arb_beats_39_32[7..2])
    _ldqe_relbeats_nxt_33_33_89 = (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[7..2] & (~_ldqe_relbeats_nxt_33_33_88))
    _ldqe_relbeats_nxt_33_33_90 = (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[1] & (~((ldq_rel0_arb_beats_39_32[1] | ldq_rel1_arb_beats_39_32[1]) | ldq_rel2_arb_beats_39_32[1])))
    ldqe_relBeats_nxt_33_33 <= (reduce_and((~_ldqe_relbeats_nxt_33_33_89)) & _ldqe_relbeats_nxt_33_33_90)
    _ldqe_relbeats_nxt_34_34_91 = ((ldq_rel0_arb_beats_39_32[7..3] | ldq_rel1_arb_beats_39_32[7..3]) | ldq_rel2_arb_beats_39_32[7..3])
    _ldqe_relbeats_nxt_34_34_92 = (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[7..3] & (~_ldqe_relbeats_nxt_34_34_91))
    _ldqe_relbeats_nxt_34_34_93 = (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[2] & (~((ldq_rel0_arb_beats_39_32[2] | ldq_rel1_arb_beats_39_32[2]) | ldq_rel2_arb_beats_39_32[2])))
    ldqe_relBeats_nxt_34_34 <= (reduce_and((~_ldqe_relbeats_nxt_34_34_92)) & _ldqe_relbeats_nxt_34_34_93)
    _ldqe_relbeats_nxt_35_35_94 = ((ldq_rel0_arb_beats_39_32[7..4] | ldq_rel1_arb_beats_39_32[7..4]) | ldq_rel2_arb_beats_39_32[7..4])
    _ldqe_relbeats_nxt_35_35_95 = (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[7..4] & (~_ldqe_relbeats_nxt_35_35_94))
    _ldqe_relbeats_nxt_35_35_96 = (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[3] & (~((ldq_rel0_arb_beats_39_32[3] | ldq_rel1_arb_beats_39_32[3]) | ldq_rel2_arb_beats_39_32[3])))
    ldqe_relBeats_nxt_35_35 <= (reduce_and((~_ldqe_relbeats_nxt_35_35_95)) & _ldqe_relbeats_nxt_35_35_96)
    _ldqe_relbeats_nxt_36_36_97 = ((ldq_rel0_arb_beats_39_32[7..5] | ldq_rel1_arb_beats_39_32[7..5]) | ldq_rel2_arb_beats_39_32[7..5])
    _ldqe_relbeats_nxt_36_36_98 = (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[7..5] & (~_ldqe_relbeats_nxt_36_36_97))
    _ldqe_relbeats_nxt_36_36_99 = (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[4] & (~((ldq_rel0_arb_beats_39_32[4] | ldq_rel1_arb_beats_39_32[4]) | ldq_rel2_arb_beats_39_32[4])))
    ldqe_relBeats_nxt_36_36 <= (reduce_and((~_ldqe_relbeats_nxt_36_36_98)) & _ldqe_relbeats_nxt_36_36_99)
    _ldqe_relbeats_nxt_37_37_100 = ((ldq_rel0_arb_beats_39_32[7..6] | ldq_rel1_arb_beats_39_32[7..6]) | ldq_rel2_arb_beats_39_32[7..6])
    _ldqe_relbeats_nxt_37_37_101 = (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[7..6] & (~_ldqe_relbeats_nxt_37_37_100))
    _ldqe_relbeats_nxt_37_37_102 = (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[5] & (~((ldq_rel0_arb_beats_39_32[5] | ldq_rel1_arb_beats_39_32[5]) | ldq_rel2_arb_beats_39_32[5])))
    ldqe_relBeats_nxt_37_37 <= (reduce_and((~_ldqe_relbeats_nxt_37_37_101)) & _ldqe_relbeats_nxt_37_37_102)
    _ldqe_relbeats_nxt_38_38_103 = (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[7] & (~((ldq_rel0_arb_beats_39_32[7] | ldq_rel1_arb_beats_39_32[7]) | ldq_rel2_arb_beats_39_32[7])))
    _ldqe_relbeats_nxt_38_38_104 = (ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout[6] & (~((ldq_rel0_arb_beats_39_32[6] | ldq_rel1_arb_beats_39_32[6]) | ldq_rel2_arb_beats_39_32[6])))
    ldqe_relBeats_nxt_38_38 <= (reduce_and((~_ldqe_relbeats_nxt_38_38_103)) & _ldqe_relbeats_nxt_38_38_104)
    ldqe_relBeats_nxt_39_39 <= _ldqe_relbeats_nxt_38_38_103
    _ldqe_relbeats_nxt_40_40_105 = ((ldq_rel0_arb_beats_47_40[7..1] | ldq_rel1_arb_beats_47_40[7..1]) | ldq_rel2_arb_beats_47_40[7..1])
    _ldqe_relbeats_nxt_40_40_106 = (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[7..1] & (~_ldqe_relbeats_nxt_40_40_105))
    _ldqe_relbeats_nxt_40_40_107 = (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[0] & (~((ldq_rel0_arb_beats_47_40[0] | ldq_rel1_arb_beats_47_40[0]) | ldq_rel2_arb_beats_47_40[0])))
    ldqe_relBeats_nxt_40_40 <= (reduce_and((~_ldqe_relbeats_nxt_40_40_106)) & _ldqe_relbeats_nxt_40_40_107)
    _ldqe_relbeats_nxt_41_41_108 = ((ldq_rel0_arb_beats_47_40[7..2] | ldq_rel1_arb_beats_47_40[7..2]) | ldq_rel2_arb_beats_47_40[7..2])
    _ldqe_relbeats_nxt_41_41_109 = (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[7..2] & (~_ldqe_relbeats_nxt_41_41_108))
    _ldqe_relbeats_nxt_41_41_110 = (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[1] & (~((ldq_rel0_arb_beats_47_40[1] | ldq_rel1_arb_beats_47_40[1]) | ldq_rel2_arb_beats_47_40[1])))
    ldqe_relBeats_nxt_41_41 <= (reduce_and((~_ldqe_relbeats_nxt_41_41_109)) & _ldqe_relbeats_nxt_41_41_110)
    _ldqe_relbeats_nxt_42_42_111 = ((ldq_rel0_arb_beats_47_40[7..3] | ldq_rel1_arb_beats_47_40[7..3]) | ldq_rel2_arb_beats_47_40[7..3])
    _ldqe_relbeats_nxt_42_42_112 = (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[7..3] & (~_ldqe_relbeats_nxt_42_42_111))
    _ldqe_relbeats_nxt_42_42_113 = (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[2] & (~((ldq_rel0_arb_beats_47_40[2] | ldq_rel1_arb_beats_47_40[2]) | ldq_rel2_arb_beats_47_40[2])))
    ldqe_relBeats_nxt_42_42 <= (reduce_and((~_ldqe_relbeats_nxt_42_42_112)) & _ldqe_relbeats_nxt_42_42_113)
    _ldqe_relbeats_nxt_43_43_114 = ((ldq_rel0_arb_beats_47_40[7..4] | ldq_rel1_arb_beats_47_40[7..4]) | ldq_rel2_arb_beats_47_40[7..4])
    _ldqe_relbeats_nxt_43_43_115 = (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[7..4] & (~_ldqe_relbeats_nxt_43_43_114))
    _ldqe_relbeats_nxt_43_43_116 = (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[3] & (~((ldq_rel0_arb_beats_47_40[3] | ldq_rel1_arb_beats_47_40[3]) | ldq_rel2_arb_beats_47_40[3])))
    ldqe_relBeats_nxt_43_43 <= (reduce_and((~_ldqe_relbeats_nxt_43_43_115)) & _ldqe_relbeats_nxt_43_43_116)
    _ldqe_relbeats_nxt_44_44_117 = ((ldq_rel0_arb_beats_47_40[7..5] | ldq_rel1_arb_beats_47_40[7..5]) | ldq_rel2_arb_beats_47_40[7..5])
    _ldqe_relbeats_nxt_44_44_118 = (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[7..5] & (~_ldqe_relbeats_nxt_44_44_117))
    _ldqe_relbeats_nxt_44_44_119 = (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[4] & (~((ldq_rel0_arb_beats_47_40[4] | ldq_rel1_arb_beats_47_40[4]) | ldq_rel2_arb_beats_47_40[4])))
    ldqe_relBeats_nxt_44_44 <= (reduce_and((~_ldqe_relbeats_nxt_44_44_118)) & _ldqe_relbeats_nxt_44_44_119)
    _ldqe_relbeats_nxt_45_45_120 = ((ldq_rel0_arb_beats_47_40[7..6] | ldq_rel1_arb_beats_47_40[7..6]) | ldq_rel2_arb_beats_47_40[7..6])
    _ldqe_relbeats_nxt_45_45_121 = (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[7..6] & (~_ldqe_relbeats_nxt_45_45_120))
    _ldqe_relbeats_nxt_45_45_122 = (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[5] & (~((ldq_rel0_arb_beats_47_40[5] | ldq_rel1_arb_beats_47_40[5]) | ldq_rel2_arb_beats_47_40[5])))
    ldqe_relBeats_nxt_45_45 <= (reduce_and((~_ldqe_relbeats_nxt_45_45_121)) & _ldqe_relbeats_nxt_45_45_122)
    _ldqe_relbeats_nxt_46_46_123 = (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[7] & (~((ldq_rel0_arb_beats_47_40[7] | ldq_rel1_arb_beats_47_40[7]) | ldq_rel2_arb_beats_47_40[7])))
    _ldqe_relbeats_nxt_46_46_124 = (ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout[6] & (~((ldq_rel0_arb_beats_47_40[6] | ldq_rel1_arb_beats_47_40[6]) | ldq_rel2_arb_beats_47_40[6])))
    ldqe_relBeats_nxt_46_46 <= (reduce_and((~_ldqe_relbeats_nxt_46_46_123)) & _ldqe_relbeats_nxt_46_46_124)
    ldqe_relBeats_nxt_47_47 <= _ldqe_relbeats_nxt_46_46_123
    _ldqe_relbeats_nxt_48_48_125 = ((ldq_rel0_arb_beats_55_48[7..1] | ldq_rel1_arb_beats_55_48[7..1]) | ldq_rel2_arb_beats_55_48[7..1])
    _ldqe_relbeats_nxt_48_48_126 = (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[7..1] & (~_ldqe_relbeats_nxt_48_48_125))
    _ldqe_relbeats_nxt_48_48_127 = (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[0] & (~((ldq_rel0_arb_beats_55_48[0] | ldq_rel1_arb_beats_55_48[0]) | ldq_rel2_arb_beats_55_48[0])))
    ldqe_relBeats_nxt_48_48 <= (reduce_and((~_ldqe_relbeats_nxt_48_48_126)) & _ldqe_relbeats_nxt_48_48_127)
    _ldqe_relbeats_nxt_49_49_128 = ((ldq_rel0_arb_beats_55_48[7..2] | ldq_rel1_arb_beats_55_48[7..2]) | ldq_rel2_arb_beats_55_48[7..2])
    _ldqe_relbeats_nxt_49_49_129 = (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[7..2] & (~_ldqe_relbeats_nxt_49_49_128))
    _ldqe_relbeats_nxt_49_49_130 = (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[1] & (~((ldq_rel0_arb_beats_55_48[1] | ldq_rel1_arb_beats_55_48[1]) | ldq_rel2_arb_beats_55_48[1])))
    ldqe_relBeats_nxt_49_49 <= (reduce_and((~_ldqe_relbeats_nxt_49_49_129)) & _ldqe_relbeats_nxt_49_49_130)
    _ldqe_relbeats_nxt_50_50_131 = ((ldq_rel0_arb_beats_55_48[7..3] | ldq_rel1_arb_beats_55_48[7..3]) | ldq_rel2_arb_beats_55_48[7..3])
    _ldqe_relbeats_nxt_50_50_132 = (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[7..3] & (~_ldqe_relbeats_nxt_50_50_131))
    _ldqe_relbeats_nxt_50_50_133 = (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[2] & (~((ldq_rel0_arb_beats_55_48[2] | ldq_rel1_arb_beats_55_48[2]) | ldq_rel2_arb_beats_55_48[2])))
    ldqe_relBeats_nxt_50_50 <= (reduce_and((~_ldqe_relbeats_nxt_50_50_132)) & _ldqe_relbeats_nxt_50_50_133)
    _ldqe_relbeats_nxt_51_51_134 = ((ldq_rel0_arb_beats_55_48[7..4] | ldq_rel1_arb_beats_55_48[7..4]) | ldq_rel2_arb_beats_55_48[7..4])
    _ldqe_relbeats_nxt_51_51_135 = (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[7..4] & (~_ldqe_relbeats_nxt_51_51_134))
    _ldqe_relbeats_nxt_51_51_136 = (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[3] & (~((ldq_rel0_arb_beats_55_48[3] | ldq_rel1_arb_beats_55_48[3]) | ldq_rel2_arb_beats_55_48[3])))
    ldqe_relBeats_nxt_51_51 <= (reduce_and((~_ldqe_relbeats_nxt_51_51_135)) & _ldqe_relbeats_nxt_51_51_136)
    _ldqe_relbeats_nxt_52_52_137 = ((ldq_rel0_arb_beats_55_48[7..5] | ldq_rel1_arb_beats_55_48[7..5]) | ldq_rel2_arb_beats_55_48[7..5])
    _ldqe_relbeats_nxt_52_52_138 = (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[7..5] & (~_ldqe_relbeats_nxt_52_52_137))
    _ldqe_relbeats_nxt_52_52_139 = (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[4] & (~((ldq_rel0_arb_beats_55_48[4] | ldq_rel1_arb_beats_55_48[4]) | ldq_rel2_arb_beats_55_48[4])))
    ldqe_relBeats_nxt_52_52 <= (reduce_and((~_ldqe_relbeats_nxt_52_52_138)) & _ldqe_relbeats_nxt_52_52_139)
    _ldqe_relbeats_nxt_53_53_140 = ((ldq_rel0_arb_beats_55_48[7..6] | ldq_rel1_arb_beats_55_48[7..6]) | ldq_rel2_arb_beats_55_48[7..6])
    _ldqe_relbeats_nxt_53_53_141 = (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[7..6] & (~_ldqe_relbeats_nxt_53_53_140))
    _ldqe_relbeats_nxt_53_53_142 = (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[5] & (~((ldq_rel0_arb_beats_55_48[5] | ldq_rel1_arb_beats_55_48[5]) | ldq_rel2_arb_beats_55_48[5])))
    ldqe_relBeats_nxt_53_53 <= (reduce_and((~_ldqe_relbeats_nxt_53_53_141)) & _ldqe_relbeats_nxt_53_53_142)
    _ldqe_relbeats_nxt_54_54_143 = (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[7] & (~((ldq_rel0_arb_beats_55_48[7] | ldq_rel1_arb_beats_55_48[7]) | ldq_rel2_arb_beats_55_48[7])))
    _ldqe_relbeats_nxt_54_54_144 = (ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout[6] & (~((ldq_rel0_arb_beats_55_48[6] | ldq_rel1_arb_beats_55_48[6]) | ldq_rel2_arb_beats_55_48[6])))
    ldqe_relBeats_nxt_54_54 <= (reduce_and((~_ldqe_relbeats_nxt_54_54_143)) & _ldqe_relbeats_nxt_54_54_144)
    ldqe_relBeats_nxt_55_55 <= _ldqe_relbeats_nxt_54_54_143
    _ldqe_relbeats_nxt_56_56_145 = ((ldq_rel0_arb_beats_63_56[7..1] | ldq_rel1_arb_beats_63_56[7..1]) | ldq_rel2_arb_beats_63_56[7..1])
    _ldqe_relbeats_nxt_56_56_146 = (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[7..1] & (~_ldqe_relbeats_nxt_56_56_145))
    _ldqe_relbeats_nxt_56_56_147 = (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[0] & (~((ldq_rel0_arb_beats_63_56[0] | ldq_rel1_arb_beats_63_56[0]) | ldq_rel2_arb_beats_63_56[0])))
    ldqe_relBeats_nxt_56_56 <= (reduce_and((~_ldqe_relbeats_nxt_56_56_146)) & _ldqe_relbeats_nxt_56_56_147)
    _ldqe_relbeats_nxt_57_57_148 = ((ldq_rel0_arb_beats_63_56[7..2] | ldq_rel1_arb_beats_63_56[7..2]) | ldq_rel2_arb_beats_63_56[7..2])
    _ldqe_relbeats_nxt_57_57_149 = (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[7..2] & (~_ldqe_relbeats_nxt_57_57_148))
    _ldqe_relbeats_nxt_57_57_150 = (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[1] & (~((ldq_rel0_arb_beats_63_56[1] | ldq_rel1_arb_beats_63_56[1]) | ldq_rel2_arb_beats_63_56[1])))
    ldqe_relBeats_nxt_57_57 <= (reduce_and((~_ldqe_relbeats_nxt_57_57_149)) & _ldqe_relbeats_nxt_57_57_150)
    _ldqe_relbeats_nxt_58_58_151 = ((ldq_rel0_arb_beats_63_56[7..3] | ldq_rel1_arb_beats_63_56[7..3]) | ldq_rel2_arb_beats_63_56[7..3])
    _ldqe_relbeats_nxt_58_58_152 = (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[7..3] & (~_ldqe_relbeats_nxt_58_58_151))
    _ldqe_relbeats_nxt_58_58_153 = (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[2] & (~((ldq_rel0_arb_beats_63_56[2] | ldq_rel1_arb_beats_63_56[2]) | ldq_rel2_arb_beats_63_56[2])))
    ldqe_relBeats_nxt_58_58 <= (reduce_and((~_ldqe_relbeats_nxt_58_58_152)) & _ldqe_relbeats_nxt_58_58_153)
    _ldqe_relbeats_nxt_59_59_154 = ((ldq_rel0_arb_beats_63_56[7..4] | ldq_rel1_arb_beats_63_56[7..4]) | ldq_rel2_arb_beats_63_56[7..4])
    _ldqe_relbeats_nxt_59_59_155 = (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[7..4] & (~_ldqe_relbeats_nxt_59_59_154))
    _ldqe_relbeats_nxt_59_59_156 = (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[3] & (~((ldq_rel0_arb_beats_63_56[3] | ldq_rel1_arb_beats_63_56[3]) | ldq_rel2_arb_beats_63_56[3])))
    ldqe_relBeats_nxt_59_59 <= (reduce_and((~_ldqe_relbeats_nxt_59_59_155)) & _ldqe_relbeats_nxt_59_59_156)
    _ldqe_relbeats_nxt_60_60_157 = ((ldq_rel0_arb_beats_63_56[7..5] | ldq_rel1_arb_beats_63_56[7..5]) | ldq_rel2_arb_beats_63_56[7..5])
    _ldqe_relbeats_nxt_60_60_158 = (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[7..5] & (~_ldqe_relbeats_nxt_60_60_157))
    _ldqe_relbeats_nxt_60_60_159 = (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[4] & (~((ldq_rel0_arb_beats_63_56[4] | ldq_rel1_arb_beats_63_56[4]) | ldq_rel2_arb_beats_63_56[4])))
    ldqe_relBeats_nxt_60_60 <= (reduce_and((~_ldqe_relbeats_nxt_60_60_158)) & _ldqe_relbeats_nxt_60_60_159)
    _ldqe_relbeats_nxt_61_61_160 = ((ldq_rel0_arb_beats_63_56[7..6] | ldq_rel1_arb_beats_63_56[7..6]) | ldq_rel2_arb_beats_63_56[7..6])
    _ldqe_relbeats_nxt_61_61_161 = (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[7..6] & (~_ldqe_relbeats_nxt_61_61_160))
    _ldqe_relbeats_nxt_61_61_162 = (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[5] & (~((ldq_rel0_arb_beats_63_56[5] | ldq_rel1_arb_beats_63_56[5]) | ldq_rel2_arb_beats_63_56[5])))
    ldqe_relBeats_nxt_61_61 <= (reduce_and((~_ldqe_relbeats_nxt_61_61_161)) & _ldqe_relbeats_nxt_61_61_162)
    _ldqe_relbeats_nxt_62_62_163 = (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[7] & (~((ldq_rel0_arb_beats_63_56[7] | ldq_rel1_arb_beats_63_56[7]) | ldq_rel2_arb_beats_63_56[7])))
    _ldqe_relbeats_nxt_62_62_164 = (ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout[6] & (~((ldq_rel0_arb_beats_63_56[6] | ldq_rel1_arb_beats_63_56[6]) | ldq_rel2_arb_beats_63_56[6])))
    ldqe_relBeats_nxt_62_62 <= (reduce_and((~_ldqe_relbeats_nxt_62_62_163)) & _ldqe_relbeats_nxt_62_62_164)
    ldqe_relBeats_nxt_63_63 <= _ldqe_relbeats_nxt_62_62_163
    ldqe_relBeats_nxt <= cat(
      ldqe_relBeats_nxt_63_63, ldqe_relBeats_nxt_62_62, ldqe_relBeats_nxt_61_61,
      ldqe_relBeats_nxt_60_60, ldqe_relBeats_nxt_59_59, ldqe_relBeats_nxt_58_58,
      ldqe_relBeats_nxt_57_57, ldqe_relBeats_nxt_56_56, ldqe_relBeats_nxt_55_55,
      ldqe_relBeats_nxt_54_54, ldqe_relBeats_nxt_53_53, ldqe_relBeats_nxt_52_52,
      ldqe_relBeats_nxt_51_51, ldqe_relBeats_nxt_50_50, ldqe_relBeats_nxt_49_49,
      ldqe_relBeats_nxt_48_48, ldqe_relBeats_nxt_47_47, ldqe_relBeats_nxt_46_46,
      ldqe_relBeats_nxt_45_45, ldqe_relBeats_nxt_44_44, ldqe_relBeats_nxt_43_43,
      ldqe_relBeats_nxt_42_42, ldqe_relBeats_nxt_41_41, ldqe_relBeats_nxt_40_40,
      ldqe_relBeats_nxt_39_39, ldqe_relBeats_nxt_38_38, ldqe_relBeats_nxt_37_37,
      ldqe_relBeats_nxt_36_36, ldqe_relBeats_nxt_35_35, ldqe_relBeats_nxt_34_34,
      ldqe_relBeats_nxt_33_33, ldqe_relBeats_nxt_32_32, ldqe_relBeats_nxt_31_31,
      ldqe_relBeats_nxt_30_30, ldqe_relBeats_nxt_29_29, ldqe_relBeats_nxt_28_28,
      ldqe_relBeats_nxt_27_27, ldqe_relBeats_nxt_26_26, ldqe_relBeats_nxt_25_25,
      ldqe_relBeats_nxt_24_24, ldqe_relBeats_nxt_23_23, ldqe_relBeats_nxt_22_22,
      ldqe_relBeats_nxt_21_21, ldqe_relBeats_nxt_20_20, ldqe_relBeats_nxt_19_19,
      ldqe_relBeats_nxt_18_18, ldqe_relBeats_nxt_17_17, ldqe_relBeats_nxt_16_16,
      ldqe_relBeats_nxt_15_15, ldqe_relBeats_nxt_14_14, ldqe_relBeats_nxt_13_13,
      ldqe_relBeats_nxt_12_12, ldqe_relBeats_nxt_11_11, ldqe_relBeats_nxt_10_10,
      ldqe_relBeats_nxt_9_9, ldqe_relBeats_nxt_8_8, ldqe_relBeats_nxt_7_7, ldqe_relBeats_nxt_6_6,
      ldqe_relBeats_nxt_5_5, ldqe_relBeats_nxt_4_4, ldqe_relBeats_nxt_3_3, ldqe_relBeats_nxt_2_2,
      ldqe_relBeats_nxt_1_1, ldqe_relBeats_nxt_0_0
    )
    _ldqe_relbeats_2_0_165 = ((lit(1, width: 3) & ldqe_relBeats_nxt_6_6.replicate(3)) | ((lit(0, width: 3) & ldqe_relBeats_nxt_7_7.replicate(3)) | lit(0, width: 3)))
    _ldqe_relbeats_2_0_166 = ((lit(3, width: 3) & ldqe_relBeats_nxt_4_4.replicate(3)) | ((lit(2, width: 3) & ldqe_relBeats_nxt_5_5.replicate(3)) | _ldqe_relbeats_2_0_165))
    _ldqe_relbeats_2_0_167 = ((lit(5, width: 3) & ldqe_relBeats_nxt_2_2.replicate(3)) | ((lit(4, width: 3) & ldqe_relBeats_nxt_3_3.replicate(3)) | _ldqe_relbeats_2_0_166))
    ldqe_relBeats_2_0 <= ((lit(7, width: 3) & ldqe_relBeats_nxt_0_0.replicate(3)) | ((lit(6, width: 3) & ldqe_relBeats_nxt_1_1.replicate(3)) | _ldqe_relbeats_2_0_167))
    _ldqe_relbeats_5_3_168 = ((lit(1, width: 3) & ldqe_relBeats_nxt_14_14.replicate(3)) | ((lit(0, width: 3) & ldqe_relBeats_nxt_15_15.replicate(3)) | lit(0, width: 3)))
    _ldqe_relbeats_5_3_169 = ((lit(3, width: 3) & ldqe_relBeats_nxt_12_12.replicate(3)) | ((lit(2, width: 3) & ldqe_relBeats_nxt_13_13.replicate(3)) | _ldqe_relbeats_5_3_168))
    _ldqe_relbeats_5_3_170 = ((lit(5, width: 3) & ldqe_relBeats_nxt_10_10.replicate(3)) | ((lit(4, width: 3) & ldqe_relBeats_nxt_11_11.replicate(3)) | _ldqe_relbeats_5_3_169))
    ldqe_relBeats_5_3 <= ((lit(7, width: 3) & ldqe_relBeats_nxt_8_8.replicate(3)) | ((lit(6, width: 3) & ldqe_relBeats_nxt_9_9.replicate(3)) | _ldqe_relbeats_5_3_170))
    _ldqe_relbeats_8_6_171 = ((lit(1, width: 3) & ldqe_relBeats_nxt_22_22.replicate(3)) | ((lit(0, width: 3) & ldqe_relBeats_nxt_23_23.replicate(3)) | lit(0, width: 3)))
    _ldqe_relbeats_8_6_172 = ((lit(3, width: 3) & ldqe_relBeats_nxt_20_20.replicate(3)) | ((lit(2, width: 3) & ldqe_relBeats_nxt_21_21.replicate(3)) | _ldqe_relbeats_8_6_171))
    _ldqe_relbeats_8_6_173 = ((lit(5, width: 3) & ldqe_relBeats_nxt_18_18.replicate(3)) | ((lit(4, width: 3) & ldqe_relBeats_nxt_19_19.replicate(3)) | _ldqe_relbeats_8_6_172))
    ldqe_relBeats_8_6 <= ((lit(7, width: 3) & ldqe_relBeats_nxt_16_16.replicate(3)) | ((lit(6, width: 3) & ldqe_relBeats_nxt_17_17.replicate(3)) | _ldqe_relbeats_8_6_173))
    _ldqe_relbeats_11_9_174 = ((lit(1, width: 3) & ldqe_relBeats_nxt_30_30.replicate(3)) | ((lit(0, width: 3) & ldqe_relBeats_nxt_31_31.replicate(3)) | lit(0, width: 3)))
    _ldqe_relbeats_11_9_175 = ((lit(3, width: 3) & ldqe_relBeats_nxt_28_28.replicate(3)) | ((lit(2, width: 3) & ldqe_relBeats_nxt_29_29.replicate(3)) | _ldqe_relbeats_11_9_174))
    _ldqe_relbeats_11_9_176 = ((lit(5, width: 3) & ldqe_relBeats_nxt_26_26.replicate(3)) | ((lit(4, width: 3) & ldqe_relBeats_nxt_27_27.replicate(3)) | _ldqe_relbeats_11_9_175))
    ldqe_relBeats_11_9 <= ((lit(7, width: 3) & ldqe_relBeats_nxt_24_24.replicate(3)) | ((lit(6, width: 3) & ldqe_relBeats_nxt_25_25.replicate(3)) | _ldqe_relbeats_11_9_176))
    _ldqe_relbeats_14_12_177 = ((lit(1, width: 3) & ldqe_relBeats_nxt_38_38.replicate(3)) | ((lit(0, width: 3) & ldqe_relBeats_nxt_39_39.replicate(3)) | lit(0, width: 3)))
    _ldqe_relbeats_14_12_178 = ((lit(3, width: 3) & ldqe_relBeats_nxt_36_36.replicate(3)) | ((lit(2, width: 3) & ldqe_relBeats_nxt_37_37.replicate(3)) | _ldqe_relbeats_14_12_177))
    _ldqe_relbeats_14_12_179 = ((lit(5, width: 3) & ldqe_relBeats_nxt_34_34.replicate(3)) | ((lit(4, width: 3) & ldqe_relBeats_nxt_35_35.replicate(3)) | _ldqe_relbeats_14_12_178))
    ldqe_relBeats_14_12 <= ((lit(7, width: 3) & ldqe_relBeats_nxt_32_32.replicate(3)) | ((lit(6, width: 3) & ldqe_relBeats_nxt_33_33.replicate(3)) | _ldqe_relbeats_14_12_179))
    _ldqe_relbeats_17_15_180 = ((lit(1, width: 3) & ldqe_relBeats_nxt_46_46.replicate(3)) | ((lit(0, width: 3) & ldqe_relBeats_nxt_47_47.replicate(3)) | lit(0, width: 3)))
    _ldqe_relbeats_17_15_181 = ((lit(3, width: 3) & ldqe_relBeats_nxt_44_44.replicate(3)) | ((lit(2, width: 3) & ldqe_relBeats_nxt_45_45.replicate(3)) | _ldqe_relbeats_17_15_180))
    _ldqe_relbeats_17_15_182 = ((lit(5, width: 3) & ldqe_relBeats_nxt_42_42.replicate(3)) | ((lit(4, width: 3) & ldqe_relBeats_nxt_43_43.replicate(3)) | _ldqe_relbeats_17_15_181))
    ldqe_relBeats_17_15 <= ((lit(7, width: 3) & ldqe_relBeats_nxt_40_40.replicate(3)) | ((lit(6, width: 3) & ldqe_relBeats_nxt_41_41.replicate(3)) | _ldqe_relbeats_17_15_182))
    _ldqe_relbeats_20_18_183 = ((lit(1, width: 3) & ldqe_relBeats_nxt_54_54.replicate(3)) | ((lit(0, width: 3) & ldqe_relBeats_nxt_55_55.replicate(3)) | lit(0, width: 3)))
    _ldqe_relbeats_20_18_184 = ((lit(3, width: 3) & ldqe_relBeats_nxt_52_52.replicate(3)) | ((lit(2, width: 3) & ldqe_relBeats_nxt_53_53.replicate(3)) | _ldqe_relbeats_20_18_183))
    _ldqe_relbeats_20_18_185 = ((lit(5, width: 3) & ldqe_relBeats_nxt_50_50.replicate(3)) | ((lit(4, width: 3) & ldqe_relBeats_nxt_51_51.replicate(3)) | _ldqe_relbeats_20_18_184))
    ldqe_relBeats_20_18 <= ((lit(7, width: 3) & ldqe_relBeats_nxt_48_48.replicate(3)) | ((lit(6, width: 3) & ldqe_relBeats_nxt_49_49.replicate(3)) | _ldqe_relbeats_20_18_185))
    _ldqe_relbeats_23_21_186 = ((lit(1, width: 3) & ldqe_relBeats_nxt_62_62.replicate(3)) | ((lit(0, width: 3) & ldqe_relBeats_nxt_63_63.replicate(3)) | lit(0, width: 3)))
    _ldqe_relbeats_23_21_187 = ((lit(3, width: 3) & ldqe_relBeats_nxt_60_60.replicate(3)) | ((lit(2, width: 3) & ldqe_relBeats_nxt_61_61.replicate(3)) | _ldqe_relbeats_23_21_186))
    _ldqe_relbeats_23_21_188 = ((lit(5, width: 3) & ldqe_relBeats_nxt_58_58.replicate(3)) | ((lit(4, width: 3) & ldqe_relBeats_nxt_59_59.replicate(3)) | _ldqe_relbeats_23_21_187))
    ldqe_relBeats_23_21 <= ((lit(7, width: 3) & ldqe_relBeats_nxt_56_56.replicate(3)) | ((lit(6, width: 3) & ldqe_relBeats_nxt_57_57.replicate(3)) | _ldqe_relbeats_23_21_188))
    ldqe_relBeats <= cat(
      ldqe_relBeats_23_21, ldqe_relBeats_20_18, ldqe_relBeats_17_15, ldqe_relBeats_14_12,
      ldqe_relBeats_11_9, ldqe_relBeats_8_6, ldqe_relBeats_5_3, ldqe_relBeats_2_0
    )
    ldq_rel2_arb_sent_0_0 <= (ldq_rel2_entrySent[0] & ldq_rel2_rdat_sel_q)
    ldq_rel2_arb_sent_1_1 <= (ldq_rel2_entrySent[1] & ldq_rel2_rdat_sel_q)
    ldq_rel2_arb_sent_2_2 <= (ldq_rel2_entrySent[2] & ldq_rel2_rdat_sel_q)
    ldq_rel2_arb_sent_3_3 <= (ldq_rel2_entrySent[3] & ldq_rel2_rdat_sel_q)
    ldq_rel2_arb_sent_4_4 <= (ldq_rel2_entrySent[4] & ldq_rel2_rdat_sel_q)
    ldq_rel2_arb_sent_5_5 <= (ldq_rel2_entrySent[5] & ldq_rel2_rdat_sel_q)
    ldq_rel2_arb_sent_6_6 <= (ldq_rel2_entrySent[6] & ldq_rel2_rdat_sel_q)
    ldq_rel2_arb_sent_7_7 <= (ldq_rel2_entrySent[7] & ldq_rel2_rdat_sel_q)
    ldq_rel2_arb_sent <= cat(
      ldq_rel2_arb_sent_7_7, ldq_rel2_arb_sent_6_6, ldq_rel2_arb_sent_5_5, ldq_rel2_arb_sent_4_4,
      ldq_rel2_arb_sent_3_3, ldq_rel2_arb_sent_2_2, ldq_rel2_arb_sent_1_1, ldq_rel2_arb_sent_0_0
    )
    ldqe_rel_rdat_perr_sel_1_0 <= cat(ldq_rel2_arb_sent_0_0, ldqe_rst_eccdet[0])
    ldqe_rel_rdat_perr_sel_3_2 <= cat(ldq_rel2_arb_sent_1_1, ldqe_rst_eccdet[1])
    ldqe_rel_rdat_perr_sel_5_4 <= cat(ldq_rel2_arb_sent_2_2, ldqe_rst_eccdet[2])
    ldqe_rel_rdat_perr_sel_7_6 <= cat(ldq_rel2_arb_sent_3_3, ldqe_rst_eccdet[3])
    ldqe_rel_rdat_perr_sel_9_8 <= cat(ldq_rel2_arb_sent_4_4, ldqe_rst_eccdet[4])
    ldqe_rel_rdat_perr_sel_11_10 <= cat(ldq_rel2_arb_sent_5_5, ldqe_rst_eccdet[5])
    ldqe_rel_rdat_perr_sel_13_12 <= cat(ldq_rel2_arb_sent_6_6, ldqe_rst_eccdet[6])
    ldqe_rel_rdat_perr_sel_15_14 <= cat(ldq_rel2_arb_sent_7_7, ldqe_rst_eccdet[7])
    ldqe_rel_rdat_perr_sel <= cat(
      ldqe_rel_rdat_perr_sel_15_14, ldqe_rel_rdat_perr_sel_13_12, ldqe_rel_rdat_perr_sel_11_10,
      ldqe_rel_rdat_perr_sel_9_8, ldqe_rel_rdat_perr_sel_7_6, ldqe_rel_rdat_perr_sel_5_4,
      ldqe_rel_rdat_perr_sel_3_2, ldqe_rel_rdat_perr_sel_1_0
    )
    ldqe_rel_rdat_perr_d_0_0 <= case_expr(ldqe_rel_rdat_perr_sel_1_0, {
      2 => (ldqe_rel_rdat_perr_q[0] | ldq_rel2_rdat_par_err),
      0 => ldqe_rel_rdat_perr_q[0]
    }, default: lit(0, width: 1), width: 1)
    ldqe_rel_rdat_perr_d_1_1 <= case_expr(ldqe_rel_rdat_perr_sel_3_2, {
      2 => (ldqe_rel_rdat_perr_q[1] | ldq_rel2_rdat_par_err),
      0 => ldqe_rel_rdat_perr_q[1]
    }, default: lit(0, width: 1), width: 1)
    ldqe_rel_rdat_perr_d_2_2 <= case_expr(ldqe_rel_rdat_perr_sel_5_4, {
      2 => (ldqe_rel_rdat_perr_q[2] | ldq_rel2_rdat_par_err),
      0 => ldqe_rel_rdat_perr_q[2]
    }, default: lit(0, width: 1), width: 1)
    ldqe_rel_rdat_perr_d_3_3 <= case_expr(ldqe_rel_rdat_perr_sel_7_6, {
      2 => (ldqe_rel_rdat_perr_q[3] | ldq_rel2_rdat_par_err),
      0 => ldqe_rel_rdat_perr_q[3]
    }, default: lit(0, width: 1), width: 1)
    ldqe_rel_rdat_perr_d_4_4 <= case_expr(ldqe_rel_rdat_perr_sel_9_8, {
      2 => (ldqe_rel_rdat_perr_q[4] | ldq_rel2_rdat_par_err),
      0 => ldqe_rel_rdat_perr_q[4]
    }, default: lit(0, width: 1), width: 1)
    ldqe_rel_rdat_perr_d_5_5 <= case_expr(ldqe_rel_rdat_perr_sel_11_10, {
      2 => (ldqe_rel_rdat_perr_q[5] | ldq_rel2_rdat_par_err),
      0 => ldqe_rel_rdat_perr_q[5]
    }, default: lit(0, width: 1), width: 1)
    ldqe_rel_rdat_perr_d_6_6 <= case_expr(ldqe_rel_rdat_perr_sel_13_12, {
      2 => (ldqe_rel_rdat_perr_q[6] | ldq_rel2_rdat_par_err),
      0 => ldqe_rel_rdat_perr_q[6]
    }, default: lit(0, width: 1), width: 1)
    ldqe_rel_rdat_perr_d_7_7 <= case_expr(ldqe_rel_rdat_perr_sel_15_14, {
      2 => (ldqe_rel_rdat_perr_q[7] | ldq_rel2_rdat_par_err),
      0 => ldqe_rel_rdat_perr_q[7]
    }, default: lit(0, width: 1), width: 1)
    ldqe_rel_rdat_perr_d <= cat(
      ldqe_rel_rdat_perr_d_7_7, ldqe_rel_rdat_perr_d_6_6, ldqe_rel_rdat_perr_d_5_5,
      ldqe_rel_rdat_perr_d_4_4, ldqe_rel_rdat_perr_d_3_3, ldqe_rel_rdat_perr_d_2_2,
      ldqe_rel_rdat_perr_d_1_1, ldqe_rel_rdat_perr_d_0_0
    )
    ldq_rel_arb_entry_0_0 <= ldqe_relBeats_val_0_0
    ldq_rel_arb_entry_1_1 <= ldqe_relBeats_val_1_1
    ldq_rel_arb_entry_2_2 <= ldqe_relBeats_val_2_2
    ldq_rel_arb_entry_3_3 <= ldqe_relBeats_val_3_3
    ldq_rel_arb_entry_4_4 <= ldqe_relBeats_val_4_4
    ldq_rel_arb_entry_5_5 <= ldqe_relBeats_val_5_5
    ldq_rel_arb_entry_6_6 <= ldqe_relBeats_val_6_6
    ldq_rel_arb_entry_7_7 <= ldqe_relBeats_val_7_7
    ldq_rel_arb_entry <= cat(
      ldq_rel_arb_entry_7_7, ldq_rel_arb_entry_6_6, ldq_rel_arb_entry_5_5, ldq_rel_arb_entry_4_4,
      ldq_rel_arb_entry_3_3, ldq_rel_arb_entry_2_2, ldq_rel_arb_entry_1_1, ldq_rel_arb_entry_0_0
    )
    rel_grpEntry_val_3_0 <= cat(ldq_rel_arb_entry_3_3, ldq_rel_arb_entry_2_2, ldq_rel_arb_entry_1_1, ldq_rel_arb_entry_0_0)
    rel_grpEntry_val_7_4 <= cat(ldq_rel_arb_entry_7_7, ldq_rel_arb_entry_6_6, ldq_rel_arb_entry_5_5, ldq_rel_arb_entry_4_4)
    rel_grpEntry_val <= cat(rel_grpEntry_val_7_4, rel_grpEntry_val_3_0)
    _rel_grpentry_sel_0_0_189 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout[3] & (~reduce_or(cat(ldq_rel_arb_entry_2_2, ldq_rel_arb_entry_1_1))))
    _rel_grpentry_sel_0_0_190 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout[2] & (~ldq_rel_arb_entry_1_1))
    _rel_grpentry_sel_0_0_191 = ((_rel_grpentry_sel_0_0_189 & ldq_rel_arb_entry_0_0) | (_rel_grpentry_sel_0_0_190 & ldq_rel_arb_entry_0_0))
    _rel_grpentry_sel_0_0_192 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout[1] & ldq_rel_arb_entry_0_0)
    _rel_grpentry_sel_0_0_193 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout[0] & (~reduce_or(cat(ldq_rel_arb_entry_3_3, ldq_rel_arb_entry_2_2, ldq_rel_arb_entry_1_1))))
    rel_grpEntry_sel_0_0 <= ((_rel_grpentry_sel_0_0_191 | _rel_grpentry_sel_0_0_192) | (_rel_grpentry_sel_0_0_193 & ldq_rel_arb_entry_0_0))
    _rel_grpentry_sel_1_1_194 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout[3] & (~ldq_rel_arb_entry_2_2))
    _rel_grpentry_sel_1_1_195 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout[2] & ldq_rel_arb_entry_1_1)
    _rel_grpentry_sel_1_1_196 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout[1] & (~reduce_or(cat(cat(ldq_rel_arb_entry_3_3, ldq_rel_arb_entry_2_2), ldq_rel_arb_entry_0_0))))
    _rel_grpentry_sel_1_1_197 = (((_rel_grpentry_sel_1_1_194 & ldq_rel_arb_entry_1_1) | _rel_grpentry_sel_1_1_195) | (_rel_grpentry_sel_1_1_196 & ldq_rel_arb_entry_1_1))
    _rel_grpentry_sel_1_1_198 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout[0] & (~reduce_or(cat(ldq_rel_arb_entry_3_3, ldq_rel_arb_entry_2_2))))
    rel_grpEntry_sel_1_1 <= (_rel_grpentry_sel_1_1_197 | (_rel_grpentry_sel_1_1_198 & ldq_rel_arb_entry_1_1))
    _rel_grpentry_sel_2_2_199 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout[3] & ldq_rel_arb_entry_2_2)
    _rel_grpentry_sel_2_2_200 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout[2] & (~reduce_or(cat(ldq_rel_arb_entry_3_3, cat(ldq_rel_arb_entry_1_1, ldq_rel_arb_entry_0_0)))))
    _rel_grpentry_sel_2_2_201 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout[1] & (~reduce_or(cat(ldq_rel_arb_entry_3_3, ldq_rel_arb_entry_0_0))))
    _rel_grpentry_sel_2_2_202 = ((_rel_grpentry_sel_2_2_199 | (_rel_grpentry_sel_2_2_200 & ldq_rel_arb_entry_2_2)) | (_rel_grpentry_sel_2_2_201 & ldq_rel_arb_entry_2_2))
    _rel_grpentry_sel_2_2_203 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout[0] & (~ldq_rel_arb_entry_3_3))
    rel_grpEntry_sel_2_2 <= (_rel_grpentry_sel_2_2_202 | (_rel_grpentry_sel_2_2_203 & ldq_rel_arb_entry_2_2))
    _rel_grpentry_sel_3_3_204 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout[3] & (~reduce_or(cat(ldq_rel_arb_entry_2_2, ldq_rel_arb_entry_1_1, ldq_rel_arb_entry_0_0))))
    _rel_grpentry_sel_3_3_205 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout[2] & (~reduce_or(cat(ldq_rel_arb_entry_1_1, ldq_rel_arb_entry_0_0))))
    _rel_grpentry_sel_3_3_206 = ((_rel_grpentry_sel_3_3_204 & ldq_rel_arb_entry_3_3) | (_rel_grpentry_sel_3_3_205 & ldq_rel_arb_entry_3_3))
    _rel_grpentry_sel_3_3_207 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout[1] & (~ldq_rel_arb_entry_0_0))
    _rel_grpentry_sel_3_3_208 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout[0] & ldq_rel_arb_entry_3_3)
    rel_grpEntry_sel_3_3 <= ((_rel_grpentry_sel_3_3_206 | (_rel_grpentry_sel_3_3_207 & ldq_rel_arb_entry_3_3)) | _rel_grpentry_sel_3_3_208)
    _rel_grpentry_sel_4_4_209 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout[3] & (~reduce_or(cat(ldq_rel_arb_entry_6_6, ldq_rel_arb_entry_5_5))))
    _rel_grpentry_sel_4_4_210 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout[2] & (~ldq_rel_arb_entry_5_5))
    _rel_grpentry_sel_4_4_211 = ((_rel_grpentry_sel_4_4_209 & ldq_rel_arb_entry_4_4) | (_rel_grpentry_sel_4_4_210 & ldq_rel_arb_entry_4_4))
    _rel_grpentry_sel_4_4_212 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout[1] & ldq_rel_arb_entry_4_4)
    _rel_grpentry_sel_4_4_213 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout[0] & (~reduce_or(cat(ldq_rel_arb_entry_7_7, ldq_rel_arb_entry_6_6, ldq_rel_arb_entry_5_5))))
    rel_grpEntry_sel_4_4 <= ((_rel_grpentry_sel_4_4_211 | _rel_grpentry_sel_4_4_212) | (_rel_grpentry_sel_4_4_213 & ldq_rel_arb_entry_4_4))
    _rel_grpentry_sel_5_5_214 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout[3] & (~ldq_rel_arb_entry_6_6))
    _rel_grpentry_sel_5_5_215 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout[2] & ldq_rel_arb_entry_5_5)
    _rel_grpentry_sel_5_5_216 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout[1] & (~reduce_or(cat(cat(ldq_rel_arb_entry_7_7, ldq_rel_arb_entry_6_6), ldq_rel_arb_entry_4_4))))
    _rel_grpentry_sel_5_5_217 = (((_rel_grpentry_sel_5_5_214 & ldq_rel_arb_entry_5_5) | _rel_grpentry_sel_5_5_215) | (_rel_grpentry_sel_5_5_216 & ldq_rel_arb_entry_5_5))
    _rel_grpentry_sel_5_5_218 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout[0] & (~reduce_or(cat(ldq_rel_arb_entry_7_7, ldq_rel_arb_entry_6_6))))
    rel_grpEntry_sel_5_5 <= (_rel_grpentry_sel_5_5_217 | (_rel_grpentry_sel_5_5_218 & ldq_rel_arb_entry_5_5))
    _rel_grpentry_sel_6_6_219 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout[3] & ldq_rel_arb_entry_6_6)
    _rel_grpentry_sel_6_6_220 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout[2] & (~reduce_or(cat(ldq_rel_arb_entry_7_7, cat(ldq_rel_arb_entry_5_5, ldq_rel_arb_entry_4_4)))))
    _rel_grpentry_sel_6_6_221 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout[1] & (~reduce_or(cat(ldq_rel_arb_entry_7_7, ldq_rel_arb_entry_4_4))))
    _rel_grpentry_sel_6_6_222 = ((_rel_grpentry_sel_6_6_219 | (_rel_grpentry_sel_6_6_220 & ldq_rel_arb_entry_6_6)) | (_rel_grpentry_sel_6_6_221 & ldq_rel_arb_entry_6_6))
    _rel_grpentry_sel_6_6_223 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout[0] & (~ldq_rel_arb_entry_7_7))
    rel_grpEntry_sel_6_6 <= (_rel_grpentry_sel_6_6_222 | (_rel_grpentry_sel_6_6_223 & ldq_rel_arb_entry_6_6))
    _rel_grpentry_sel_7_7_224 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout[3] & (~reduce_or(cat(ldq_rel_arb_entry_6_6, ldq_rel_arb_entry_5_5, ldq_rel_arb_entry_4_4))))
    _rel_grpentry_sel_7_7_225 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout[2] & (~reduce_or(cat(ldq_rel_arb_entry_5_5, ldq_rel_arb_entry_4_4))))
    _rel_grpentry_sel_7_7_226 = ((_rel_grpentry_sel_7_7_224 & ldq_rel_arb_entry_7_7) | (_rel_grpentry_sel_7_7_225 & ldq_rel_arb_entry_7_7))
    _rel_grpentry_sel_7_7_227 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout[1] & (~ldq_rel_arb_entry_4_4))
    _rel_grpentry_sel_7_7_228 = (rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout[0] & ldq_rel_arb_entry_7_7)
    rel_grpEntry_sel_7_7 <= ((_rel_grpentry_sel_7_7_226 | (_rel_grpentry_sel_7_7_227 & ldq_rel_arb_entry_7_7)) | _rel_grpentry_sel_7_7_228)
    rel_grpEntry_sel <= cat(
      rel_grpEntry_sel_7_7, rel_grpEntry_sel_6_6, rel_grpEntry_sel_5_5, rel_grpEntry_sel_4_4,
      rel_grpEntry_sel_3_3, rel_grpEntry_sel_2_2, rel_grpEntry_sel_1_1, rel_grpEntry_sel_0_0
    )
    rel_grpEntry_sent_0_0 <= (rel_group_sel_2_2 & ldq_rel0_arb_val_d)
    rel_grpEntry_sent_1_1 <= (rel_group_sel_3_3 & ldq_rel0_arb_val_d)
    rel_grpEntry_sent <= cat(rel_grpEntry_sent_1_1, rel_grpEntry_sent_0_0)
    rel_grpEntry_last_sel_d_3_0 <= mux(rel_grpEntry_sent_0_0, cat(rel_grpEntry_sel_3_3, rel_grpEntry_sel_2_2, rel_grpEntry_sel_1_1, rel_grpEntry_sel_0_0), rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout)
    rel_grpEntry_last_sel_d_7_4 <= mux(rel_grpEntry_sent_1_1, cat(rel_grpEntry_sel_7_7, rel_grpEntry_sel_6_6, rel_grpEntry_sel_5_5, rel_grpEntry_sel_4_4), rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout)
    rel_grpEntry_last_sel_d <= cat(rel_grpEntry_last_sel_d_7_4, rel_grpEntry_last_sel_d_3_0)
    _rel_grpentry_qw_2_0_229 = ((ldqe_relBeats_8_6 & rel_grpEntry_sel_2_2.replicate(3)) | ((ldqe_relBeats_11_9 & rel_grpEntry_sel_3_3.replicate(3)) | lit(0, width: 3)))
    rel_grpEntry_qw_2_0 <= ((ldqe_relBeats_2_0 & rel_grpEntry_sel_0_0.replicate(3)) | ((ldqe_relBeats_5_3 & rel_grpEntry_sel_1_1.replicate(3)) | _rel_grpentry_qw_2_0_229))
    _rel_grpentry_qw_5_3_230 = ((ldqe_relBeats_20_18 & rel_grpEntry_sel_6_6.replicate(3)) | ((ldqe_relBeats_23_21 & rel_grpEntry_sel_7_7.replicate(3)) | lit(0, width: 3)))
    rel_grpEntry_qw_5_3 <= ((ldqe_relBeats_14_12 & rel_grpEntry_sel_4_4.replicate(3)) | ((ldqe_relBeats_17_15 & rel_grpEntry_sel_5_5.replicate(3)) | _rel_grpentry_qw_5_3_230))
    rel_grpEntry_qw <= cat(rel_grpEntry_qw_5_3, rel_grpEntry_qw_2_0)
    _rel_grpentry_thresh_0_0_231 = ((ldqe_relThreshold_met_2_2 & rel_grpEntry_sel_2_2) | (ldqe_relThreshold_met_3_3 & rel_grpEntry_sel_3_3))
    rel_grpEntry_thresh_0_0 <= ((ldqe_relThreshold_met_0_0 & rel_grpEntry_sel_0_0) | ((ldqe_relThreshold_met_1_1 & rel_grpEntry_sel_1_1) | _rel_grpentry_thresh_0_0_231))
    _rel_grpentry_thresh_1_1_232 = ((ldqe_relThreshold_met_6_6 & rel_grpEntry_sel_6_6) | (ldqe_relThreshold_met_7_7 & rel_grpEntry_sel_7_7))
    rel_grpEntry_thresh_1_1 <= ((ldqe_relThreshold_met_4_4 & rel_grpEntry_sel_4_4) | ((ldqe_relThreshold_met_5_5 & rel_grpEntry_sel_5_5) | _rel_grpentry_thresh_1_1_232))
    rel_grpEntry_thresh <= cat(rel_grpEntry_thresh_1_1, rel_grpEntry_thresh_0_0)
    rel_group_val_2_2 <= reduce_or(rel_grpEntry_val_3_0)
    rel_group_val_3_3 <= reduce_or(rel_grpEntry_val_7_4)
    rel_group_val <= cat(rel_group_val_3_3, rel_group_val_2_2, lit(0, width: 1), lit(0, width: 1))
    _rel_group_sel_0_0_233 = ((rel_group_last_sel_q[3] & (~reduce_or(cat(rel_group_val_2_2, lit(0, width: 1))))) & lit(0, width: 1))
    _rel_group_sel_0_0_234 = ((_rel_group_sel_0_0_233 | ((rel_group_last_sel_q[2] & (~lit(0, width: 1))) & lit(0, width: 1))) | (rel_group_last_sel_q[1] & lit(0, width: 1)))
    _rel_group_sel_0_0_235 = (rel_group_last_sel_q[0] & (~reduce_or(cat(rel_group_val_3_3, rel_group_val_2_2, lit(0, width: 1)))))
    rel_group_sel_0_0 <= (_rel_group_sel_0_0_234 | (_rel_group_sel_0_0_235 & lit(0, width: 1)))
    _rel_group_sel_1_1_236 = (((rel_group_last_sel_q[3] & (~rel_group_val_2_2)) & lit(0, width: 1)) | (rel_group_last_sel_q[2] & lit(0, width: 1)))
    _rel_group_sel_1_1_237 = (rel_group_last_sel_q[1] & (~reduce_or(cat(cat(rel_group_val_3_3, rel_group_val_2_2), lit(0, width: 1)))))
    _rel_group_sel_1_1_238 = ((rel_group_last_sel_q[0] & (~reduce_or(cat(rel_group_val_3_3, rel_group_val_2_2)))) & lit(0, width: 1))
    rel_group_sel_1_1 <= ((_rel_group_sel_1_1_236 | (_rel_group_sel_1_1_237 & lit(0, width: 1))) | _rel_group_sel_1_1_238)
    _rel_group_sel_2_2_239 = ((rel_group_last_sel_q[2] & (~reduce_or(cat(rel_group_val_3_3, lit(0, width: 2))))) & rel_group_val_2_2)
    _rel_group_sel_2_2_240 = ((rel_group_last_sel_q[1] & (~reduce_or(cat(rel_group_val_3_3, lit(0, width: 1))))) & rel_group_val_2_2)
    _rel_group_sel_2_2_241 = (((rel_group_last_sel_q[3] & rel_group_val_2_2) | _rel_group_sel_2_2_239) | _rel_group_sel_2_2_240)
    rel_group_sel_2_2 <= (_rel_group_sel_2_2_241 | ((rel_group_last_sel_q[0] & (~rel_group_val_3_3)) & rel_group_val_2_2))
    _rel_group_sel_3_3_242 = (rel_group_last_sel_q[3] & (~reduce_or(cat(rel_group_val_2_2, lit(0, width: 1), lit(0, width: 1)))))
    _rel_group_sel_3_3_243 = ((_rel_group_sel_3_3_242 & rel_group_val_3_3) | ((rel_group_last_sel_q[2] & (~reduce_or(lit(0, width: 2)))) & rel_group_val_3_3))
    _rel_group_sel_3_3_244 = (_rel_group_sel_3_3_243 | ((rel_group_last_sel_q[1] & (~lit(0, width: 1))) & rel_group_val_3_3))
    rel_group_sel_3_3 <= (_rel_group_sel_3_3_244 | (rel_group_last_sel_q[0] & rel_group_val_3_3))
    rel_group_sel <= cat(rel_group_sel_3_3, rel_group_sel_2_2, rel_group_sel_1_1, rel_group_sel_0_0)
    ldqe_rel_sel_0_0 <= ((rel_grpEntry_sel_0_0 & rel_group_sel_2_2) & ldq_rel0_arb_val_d)
    ldqe_rel_sel_1_1 <= ((rel_grpEntry_sel_1_1 & rel_group_sel_2_2) & ldq_rel0_arb_val_d)
    ldqe_rel_sel_2_2 <= ((rel_grpEntry_sel_2_2 & rel_group_sel_2_2) & ldq_rel0_arb_val_d)
    ldqe_rel_sel_3_3 <= ((rel_grpEntry_sel_3_3 & rel_group_sel_2_2) & ldq_rel0_arb_val_d)
    ldqe_rel_sel_4_4 <= ((rel_grpEntry_sel_4_4 & rel_group_sel_3_3) & ldq_rel0_arb_val_d)
    ldqe_rel_sel_5_5 <= ((rel_grpEntry_sel_5_5 & rel_group_sel_3_3) & ldq_rel0_arb_val_d)
    ldqe_rel_sel_6_6 <= ((rel_grpEntry_sel_6_6 & rel_group_sel_3_3) & ldq_rel0_arb_val_d)
    ldqe_rel_sel_7_7 <= ((rel_grpEntry_sel_7_7 & rel_group_sel_3_3) & ldq_rel0_arb_val_d)
    ldqe_rel_sel <= cat(
      ldqe_rel_sel_7_7, ldqe_rel_sel_6_6, ldqe_rel_sel_5_5, ldqe_rel_sel_4_4, ldqe_rel_sel_3_3,
      ldqe_rel_sel_2_2, ldqe_rel_sel_1_1, ldqe_rel_sel_0_0
    )
    rel2_rdat_par_byte_0_0 <= reduce_xor(cat(rel2_rd_data[23..16], rel2_rd_data[0]))
    rel2_rdat_par_byte_1_1 <= reduce_xor(cat(rel2_rd_data[31..24], rel2_rd_data[1]))
    rel2_rdat_par_byte_2_2 <= reduce_xor(cat(rel2_rd_data[39..32], rel2_rd_data[2]))
    rel2_rdat_par_byte_3_3 <= reduce_xor(cat(rel2_rd_data[47..40], rel2_rd_data[3]))
    rel2_rdat_par_byte_4_4 <= reduce_xor(cat(rel2_rd_data[55..48], rel2_rd_data[4]))
    rel2_rdat_par_byte_5_5 <= reduce_xor(cat(rel2_rd_data[63..56], rel2_rd_data[5]))
    rel2_rdat_par_byte_6_6 <= reduce_xor(cat(rel2_rd_data[71..64], rel2_rd_data[6]))
    rel2_rdat_par_byte_7_7 <= reduce_xor(cat(rel2_rd_data[79..72], rel2_rd_data[7]))
    rel2_rdat_par_byte_8_8 <= reduce_xor(cat(rel2_rd_data[87..80], rel2_rd_data[8]))
    rel2_rdat_par_byte_9_9 <= reduce_xor(cat(rel2_rd_data[95..88], rel2_rd_data[9]))
    rel2_rdat_par_byte_10_10 <= reduce_xor(cat(rel2_rd_data[103..96], rel2_rd_data[10]))
    rel2_rdat_par_byte_11_11 <= reduce_xor(cat(rel2_rd_data[111..104], rel2_rd_data[11]))
    rel2_rdat_par_byte_12_12 <= reduce_xor(cat(rel2_rd_data[119..112], rel2_rd_data[12]))
    rel2_rdat_par_byte_13_13 <= reduce_xor(cat(rel2_rd_data[127..120], rel2_rd_data[13]))
    rel2_rdat_par_byte_14_14 <= reduce_xor(cat(rel2_rd_data[135..128], rel2_rd_data[14]))
    rel2_rdat_par_byte_15_15 <= reduce_xor(cat(rel2_rd_data[143..136], rel2_rd_data[15]))
    rel2_rdat_par_byte <= cat(
      rel2_rdat_par_byte_15_15, rel2_rdat_par_byte_14_14, rel2_rdat_par_byte_13_13,
      rel2_rdat_par_byte_12_12, rel2_rdat_par_byte_11_11, rel2_rdat_par_byte_10_10,
      rel2_rdat_par_byte_9_9, rel2_rdat_par_byte_8_8, rel2_rdat_par_byte_7_7, rel2_rdat_par_byte_6_6,
      rel2_rdat_par_byte_5_5, rel2_rdat_par_byte_4_4, rel2_rdat_par_byte_3_3, rel2_rdat_par_byte_2_2,
      rel2_rdat_par_byte_1_1, rel2_rdat_par_byte_0_0
    )
    sov <= cat(
      ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_scout,
      ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_scout,
      ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_scout,
      ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_scout,
      ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_scout,
      ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_scout,
      ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_scout,
      ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_scout, ldq_rel1_beat_upd_reg_scout,
      ldq_rel2_beat_upd_reg_scout, ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_scout,
      ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_scout,
      ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_scout,
      ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_scout,
      ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_scout,
      ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_scout,
      ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_scout,
      ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_scout, ldq_rel1_arb_sent_reg_scout,
      ldq_rel0_arb_val_reg_scout, ldq_rel0_arb_qw_reg_scout, ldq_rel0_arb_thresh_reg_scout,
      ldq_rel0_arb_cTag_reg_scout,
      rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_scout,
      rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_scout,
      rel_group_last_sel_reg_scout, ldq_rel1_rdat_sel_reg_scout, ldq_rel2_rdat_sel_reg_scout,
      ldq_rel3_rdat_par_err_reg_scout, ldqe_rel_rdat_perr_reg_scout, ldq_rel1_arr_wren_reg_scout,
      ldq_rel2_arr_wren_reg_scout, ldq_rel2_arr_waddr_reg_scout, ldq_rel1_rdat_qw_reg_scout,
      inj_relq_parity_reg_scout
    )
    ldqe_rel_datRet_q <= cat(
      ldqe_rel_datRet_ldqe_rel_datRet_0_ldqe_rel_datRet_reg_dout,
      ldqe_rel_datRet_ldqe_rel_datRet_1_ldqe_rel_datRet_reg_dout,
      ldqe_rel_datRet_ldqe_rel_datRet_2_ldqe_rel_datRet_reg_dout,
      ldqe_rel_datRet_ldqe_rel_datRet_3_ldqe_rel_datRet_reg_dout,
      ldqe_rel_datRet_ldqe_rel_datRet_4_ldqe_rel_datRet_reg_dout,
      ldqe_rel_datRet_ldqe_rel_datRet_5_ldqe_rel_datRet_reg_dout,
      ldqe_rel_datRet_ldqe_rel_datRet_6_ldqe_rel_datRet_reg_dout,
      ldqe_rel_datRet_ldqe_rel_datRet_7_ldqe_rel_datRet_reg_dout
    )
    ldqe_relAttempts_q <= cat(
      ldqe_relAttempts_ldqe_relAttempts_0_ldqe_relAttempts_reg_dout,
      ldqe_relAttempts_ldqe_relAttempts_1_ldqe_relAttempts_reg_dout,
      ldqe_relAttempts_ldqe_relAttempts_2_ldqe_relAttempts_reg_dout,
      ldqe_relAttempts_ldqe_relAttempts_3_ldqe_relAttempts_reg_dout,
      ldqe_relAttempts_ldqe_relAttempts_4_ldqe_relAttempts_reg_dout,
      ldqe_relAttempts_ldqe_relAttempts_5_ldqe_relAttempts_reg_dout,
      ldqe_relAttempts_ldqe_relAttempts_6_ldqe_relAttempts_reg_dout,
      ldqe_relAttempts_ldqe_relAttempts_7_ldqe_relAttempts_reg_dout
    )
    rel_grpEntry_last_sel_q <= cat(
      rel_grpEntry_last_sel_rel_grpEntry_last_sel_0_rel_grpEntry_last_sel_reg_dout,
      rel_grpEntry_last_sel_rel_grpEntry_last_sel_1_rel_grpEntry_last_sel_reg_dout
    )
  end
end
