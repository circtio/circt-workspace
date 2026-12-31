# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2022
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
# //  Description:  XU LSU Store Data Rotator Wrapper
# //
# //*****************************************************************************
#
# // ##########################################################################################
# // VHDL Contents
# // 1) Load Queue
# // 2) Store Queue
# // 3) Load/Store Queue Control
# // ##########################################################################################

# dev/verilog/work/lq_arb.v:44 (fixed configuration)
class LqArb < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_arb"
  end

  input :imq_arb_iuq_ld_req_avail
  input :imq_arb_iuq_tid, width: 2
  input :imq_arb_iuq_usr_def, width: 4
  input :imq_arb_iuq_wimge, width: 5
  input :imq_arb_iuq_p_addr, width: 42
  input :imq_arb_iuq_ttype, width: 6
  input :imq_arb_iuq_opSize, width: 3
  input :imq_arb_iuq_cTag, width: 5
  input :imq_arb_mmq_ld_req_avail
  input :imq_arb_mmq_st_req_avail
  input :imq_arb_mmq_tid, width: 2
  input :imq_arb_mmq_usr_def, width: 4
  input :imq_arb_mmq_wimge, width: 5
  input :imq_arb_mmq_p_addr, width: 42
  input :imq_arb_mmq_ttype, width: 6
  input :imq_arb_mmq_opSize, width: 3
  input :imq_arb_mmq_cTag, width: 5
  input :imq_arb_mmq_st_data, width: 16
  input :ldq_arb_ld_req_pwrToken
  input :ldq_arb_ld_req_avail
  input :ldq_arb_tid, width: 2
  input :ldq_arb_usr_def, width: 4
  input :ldq_arb_wimge, width: 5
  input :ldq_arb_p_addr, width: 42
  input :ldq_arb_ttype, width: 6
  input :ldq_arb_opSize, width: 3
  input :ldq_arb_cTag, width: 5
  input :stq_arb_stq1_stg_act
  input :stq_arb_st_req_avail
  input :stq_arb_stq3_cmmt_val
  input :stq_arb_stq3_cmmt_reject
  input :stq_arb_stq3_req_val
  input :stq_arb_stq3_tid, width: 2
  input :stq_arb_stq3_usrDef, width: 4
  input :stq_arb_stq3_wimge, width: 5
  input :stq_arb_stq3_p_addr, width: 42
  input :stq_arb_stq3_ttype, width: 6
  input :stq_arb_stq3_opSize, width: 3
  input :stq_arb_stq3_byteEn, width: 16
  input :stq_arb_stq3_cTag, width: 5
  input :dat_lsq_stq4_128data, width: 128
  input :ldq_arb_rel1_stg_act
  input :ldq_arb_rel1_data_sel
  input :ldq_arb_rel1_data, width: 128
  input :ldq_arb_rel1_blk_store
  input :ldq_arb_rel1_axu_val
  input :ldq_arb_rel1_op_size, width: 3
  input :ldq_arb_rel1_addr, width: 42
  input :ldq_arb_rel1_ci
  input :ldq_arb_rel1_byte_swap
  input :ldq_arb_rel1_thrd_id
  input :ldq_arb_rel2_rdat_sel
  input :stq_arb_stq1_axu_val
  input :stq_arb_stq1_epid_val
  input :stq_arb_stq1_opSize, width: 3
  input :stq_arb_stq1_p_addr, width: 42
  input :stq_arb_stq1_wimge_i
  input :stq_arb_stq1_store_data, width: 64
  input :stq_arb_stq1_byte_swap
  input :stq_arb_stq1_thrd_id
  input :stq_arb_release_itag_vld
  input :stq_arb_release_itag, width: 7
  input :stq_arb_release_tid
  input :l2_lsq_req_ld_pop
  input :l2_lsq_req_st_pop
  input :l2_lsq_req_st_gather
  input :ctl_lsq_stq3_icswx_data, width: 27
  input :ldq_arb_rel2_rd_data, width: 144
  output :arb_ldq_rel2_wrt_data, width: 144
  output :arb_stq_cred_avail
  output :arb_ldq_ldq_unit_sel
  output :arb_imq_iuq_unit_sel
  output :arb_imq_mmq_unit_sel
  output :lsq_ctl_stq1_axu_val
  output :lsq_ctl_stq1_epid_val
  output :lsq_dat_stq1_le_mode
  output :lsq_dat_stq1_op_size, width: 3
  output :lsq_dat_stq1_addr, width: 12
  output :lsq_dat_stq2_store_data, width: 144
  output :lsq_ctl_stq1_addr, width: 36
  output :lsq_ctl_stq1_ci
  output :lsq_ctl_stq1_thrd_id
  output :lsq_ctl_stq_release_itag_vld
  output :lsq_ctl_stq_release_itag, width: 7
  output :lsq_ctl_stq_release_tid
  output :lsq_l2_pwrToken
  output :lsq_l2_valid
  output :lsq_l2_tid, width: 2
  output :lsq_l2_p_addr, width: 42
  output :lsq_l2_wimge, width: 5
  output :lsq_l2_usrDef, width: 4
  output :lsq_l2_byteEn, width: 16
  output :lsq_l2_ttype, width: 6
  output :lsq_l2_opSize, width: 3
  output :lsq_l2_coreTag, width: 5
  output :lsq_l2_dataToken
  output :lsq_l2_st_data, width: 128
  input :ctl_lsq_spr_lsucr0_b2b
  input :xu_lq_spr_xucr0_cred
  input :xu_lq_spr_xucr0_cls
  output :lq_pc_err_l2credit_overrun
  input :vdd
  input :gnd
  input :clk
  input :rst
  input :sg_0
  input :func_sl_thold_0_b
  input :func_sl_force
  input :func_slp_sl_thold_0_b
  input :func_slp_sl_force
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :scan_in
  output :scan_out

  wire :lsq_dat_stq1_op_size_int, width: 3
  wire :ldq_dat_stq1_addr_int, width: 12
  wire :ldq_stq1_thrd_id
  wire :ldq_stq_stq1_addr, width: 42
  wire :ldq_stq_stq1_le_mode
  wire :req_l2_val_d
  wire :req_l2_val_q
  wire :req_l2_ld_sent_d
  wire :req_l2_ld_sent_q
  wire :req_sel_usrDef_d, width: 4
  wire :req_sel_usrDef_q, width: 4
  wire :req_sel_byteEn_d, width: 16
  wire :req_sel_byteEn_q, width: 16
  wire :req_sel_wimge_d, width: 5
  wire :req_sel_wimge_q, width: 5
  wire :req_sel_p_addr_d, width: 42
  wire :req_sel_p_addr_q, width: 42
  wire :req_sel_ttype_d, width: 6
  wire :req_sel_ttype_q, width: 6
  wire :req_sel_tid_d, width: 2
  wire :req_sel_tid_q, width: 2
  wire :req_sel_opSize_d, width: 3
  wire :req_sel_opSize_q, width: 3
  wire :req_sel_cTag_d, width: 5
  wire :req_sel_cTag_q, width: 5
  wire :unit_req_sel_usrDef, width: 4
  wire :unit_req_sel_wimge, width: 5
  wire :unit_req_sel_p_addr, width: 42
  wire :unit_req_sel_ttype, width: 6
  wire :unit_req_sel_tid, width: 2
  wire :unit_req_sel_opSize, width: 3
  wire :unit_req_sel_cTag, width: 5
  wire :unit_req_val, width: 4
  wire :unit_last_sel_d, width: 4
  wire :unit_last_sel_q, width: 4
  wire :queue_unit_sel, width: 4
  wire :req_l2_sent
  wire :req_l2_ld_pwrToken
  wire :req_l2_ld_val
  wire :req_l2_st_val
  wire :req_l2_act
  wire :ld_type_credAvail
  wire :st_type_credAvail
  wire :st_req_noCreds
  wire :st_req_2inpipe
  wire :st_req_1inpipe
  wire :st_req_0Creds
  wire :st2_req_val
  wire :st3_req_val
  wire :mmq1_req_val
  wire :mmq2_req_val_d
  wire :mmq2_req_val_q
  wire :mmq3_req_val_d
  wire :mmq3_req_val_q
  wire :stq4_data_override_d
  wire :stq4_data_override_q
  wire :stq2_req_val_d
  wire :stq2_req_val_q
  wire :stq3_icswx_val
  wire :req_l2_st_p_addr, width: 42
  wire :req_l2_st_wimge, width: 5
  wire :req_l2_st_usrDef, width: 4
  wire :req_l2_st_ttype, width: 6
  wire :req_l2_st_tid, width: 2
  wire :req_l2_st_opSize, width: 3
  wire :ld_st_noCred_flp_d
  wire :ld_st_noCred_flp_q
  wire :stq3_store_type_cmmt
  wire :stq3_store_type_rej
  wire :st_rej_hold_cred_d
  wire :st_rej_hold_cred_q
  wire :ld_noCred_hold_d
  wire :ld_noCred_hold_q
  wire :ld_noCred_release
  wire :ld_pop_rcvd_d
  wire :ld_pop_rcvd_q
  wire :ld_cred_blk_rst
  wire :ld_cred_blk_run
  wire :ld_cred_blk_zero
  wire :ld_cred_blk_decr, width: 4
  wire :ld_cred_blk_init, width: 4
  wire :ld_cred_blk_cnt_d, width: 4
  wire :ld_cred_blk_cnt_q, width: 4
  wire :load_req_sent
  wire :load_cred_incr, width: 5
  wire :load_cred_decr, width: 5
  wire :load_cred_sel, width: 2
  wire :load_cred_cnt_d, width: 5
  wire :load_cred_cnt_q, width: 5
  wire :ld_cred_err_d
  wire :ld_cred_err_q
  wire :ld_req_0Creds
  wire :ld_req_noCreds
  wire :store_req_sent
  wire :store_cred_incr, width: 6
  wire :store_cred_incr2, width: 6
  wire :store_cred_decr, width: 6
  wire :store_cred_sel, width: 3
  wire :store_cred_cnt_d, width: 6
  wire :store_cred_cnt_q, width: 6
  wire :st_cred_err_d
  wire :st_cred_err_q
  wire :stq4_req_st_data_d, width: 27
  wire :stq4_req_st_data_q, width: 27
  wire :req_l2_st_data, width: 128
  wire :stq2_store_data, width: 144
  wire :stq2_store_data_d, width: 128
  wire :stq2_store_data_q, width: 128
  wire :stq2_store_parity, width: 16
  wire :rel2_wrt_data, width: 144
  wire :spr_lsucr0_b2b_d
  wire :spr_lsucr0_b2b_q
  wire :spr_xucr0_cred_d
  wire :spr_xucr0_cred_q
  wire :spr_xucr0_cls_d
  wire :spr_xucr0_cls_q
  wire :st_b2b_st_dis
  wire :ld_b2b_ld_dis
  wire :stq1_stg_act
  wire :lsq_l2credit_overrun
  wire :ld_cred_max, width: 5
  wire :st_cred_max, width: 6
  wire :tiup
  wire :siv, width: 272
  wire :sov, width: 272
  wire :req_l2_val_reg_scin
  wire :req_l2_val_reg_scout
  wire :req_l2_ld_sent_reg_scin
  wire :req_l2_ld_sent_reg_scout
  wire :req_sel_usrDef_reg_scin, width: 4
  wire :req_sel_usrDef_reg_scout, width: 4
  wire :req_sel_byteEn_reg_scin, width: 16
  wire :req_sel_byteEn_reg_scout, width: 16
  wire :req_sel_wimge_reg_scin, width: 5
  wire :req_sel_wimge_reg_scout, width: 5
  wire :req_sel_p_addr_reg_scin, width: 42
  wire :req_sel_p_addr_reg_scout, width: 42
  wire :req_sel_ttype_reg_scin, width: 6
  wire :req_sel_ttype_reg_scout, width: 6
  wire :req_sel_tid_reg_scin, width: 2
  wire :req_sel_tid_reg_scout, width: 2
  wire :req_sel_opSize_reg_scin, width: 3
  wire :req_sel_opSize_reg_scout, width: 3
  wire :req_sel_cTag_reg_scin, width: 5
  wire :req_sel_cTag_reg_scout, width: 5
  wire :unit_last_sel_reg_scin, width: 4
  wire :unit_last_sel_reg_scout, width: 4
  wire :load_cred_cnt_reg_scin, width: 5
  wire :load_cred_cnt_reg_scout, width: 5
  wire :ld_cred_err_reg_scin
  wire :ld_cred_err_reg_scout
  wire :ld_st_noCred_flp_reg_scin
  wire :ld_st_noCred_flp_reg_scout
  wire :st_rej_hold_cred_reg_scin
  wire :st_rej_hold_cred_reg_scout
  wire :ld_noCred_hold_reg_scin
  wire :ld_noCred_hold_reg_scout
  wire :ld_pop_rcvd_reg_scin
  wire :ld_pop_rcvd_reg_scout
  wire :ld_cred_blk_cnt_reg_scin, width: 4
  wire :ld_cred_blk_cnt_reg_scout, width: 4
  wire :store_cred_cnt_reg_scin, width: 6
  wire :store_cred_cnt_reg_scout, width: 6
  wire :st_cred_err_reg_scin
  wire :st_cred_err_reg_scout
  wire :spr_lsucr0_b2b_reg_scin
  wire :spr_lsucr0_b2b_reg_scout
  wire :spr_xucr0_cred_reg_scin
  wire :spr_xucr0_cred_reg_scout
  wire :spr_xucr0_cls_reg_scin
  wire :spr_xucr0_cls_reg_scout
  wire :stq2_req_val_reg_scin
  wire :stq2_req_val_reg_scout
  wire :mmq2_req_val_reg_scin
  wire :mmq2_req_val_reg_scout
  wire :mmq3_req_val_reg_scin
  wire :mmq3_req_val_reg_scout
  wire :stq4_data_override_reg_scin
  wire :stq4_data_override_reg_scout
  wire :stq4_req_st_data_reg_scin, width: 27
  wire :stq4_req_st_data_reg_scout, width: 27
  wire :stq2_store_data_reg_scin, width: 128
  wire :stq2_store_data_reg_scout, width: 128
  wire :stq2_store_data_d_63_0, width: 64
  wire :stq2_store_data_d_127_64, width: 64
  wire :stq2_store_parity_0_0
  wire :stq2_store_parity_1_1
  wire :stq2_store_parity_2_2
  wire :stq2_store_parity_3_3
  wire :stq2_store_parity_4_4
  wire :stq2_store_parity_5_5
  wire :stq2_store_parity_6_6
  wire :stq2_store_parity_7_7
  wire :stq2_store_parity_8_8
  wire :stq2_store_parity_9_9
  wire :stq2_store_parity_10_10
  wire :stq2_store_parity_11_11
  wire :stq2_store_parity_12_12
  wire :stq2_store_parity_13_13
  wire :stq2_store_parity_14_14
  wire :stq2_store_parity_15_15
  wire :unit_req_val_1_1
  wire :unit_req_val_2_2
  wire :unit_req_val_3_3
  wire :queue_unit_sel_0_0
  wire :queue_unit_sel_1_1
  wire :queue_unit_sel_2_2
  wire :queue_unit_sel_3_3
  wire :stq4_req_st_data_d_7_0, width: 8
  wire :stq4_req_st_data_d_23_8, width: 16
  wire :stq4_req_st_data_d_26_24, width: 3
  wire :req_l2_st_data_71_0, width: 72
  wire :req_l2_st_data_95_72, width: 24
  wire :req_l2_st_data_117_96, width: 22
  wire :req_l2_st_data_124_118, width: 7
  wire :req_l2_st_data_127_125, width: 3

  instance :err_rpt, TriDirectErrRpt
  port :vdd => [:err_rpt, :vd]
  port :gnd => [:err_rpt, :gd]
  port :lsq_l2credit_overrun => [:err_rpt, :err_in]
  port [:err_rpt, :err_out] => :lq_pc_err_l2credit_overrun

  instance :req_l2_val_reg, TriRlmlatchP
  port :vdd => [:req_l2_val_reg, :vd]
  port :gnd => [:req_l2_val_reg, :gd]
  port :clk => [:req_l2_val_reg, :clk]
  port :rst => [:req_l2_val_reg, :rst]
  port :tiup => [:req_l2_val_reg, :act]
  port :func_slp_sl_force => [:req_l2_val_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:req_l2_val_reg, :thold_b]
  port :d_mode_dc => [:req_l2_val_reg, :d_mode]
  port :sg_0 => [:req_l2_val_reg, :sg]
  port :delay_lclkr_dc => [:req_l2_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:req_l2_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:req_l2_val_reg, :mpw2_b]
  port :req_l2_val_reg_scin => [:req_l2_val_reg, :scin]
  port :req_l2_val_d => [:req_l2_val_reg, :din]
  port [:req_l2_val_reg, :scout] => :req_l2_val_reg_scout
  port [:req_l2_val_reg, :dout] => :req_l2_val_q

  instance :req_l2_ld_sent_reg, TriRlmlatchP
  port :vdd => [:req_l2_ld_sent_reg, :vd]
  port :gnd => [:req_l2_ld_sent_reg, :gd]
  port :clk => [:req_l2_ld_sent_reg, :clk]
  port :rst => [:req_l2_ld_sent_reg, :rst]
  port :tiup => [:req_l2_ld_sent_reg, :act]
  port :func_slp_sl_force => [:req_l2_ld_sent_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:req_l2_ld_sent_reg, :thold_b]
  port :d_mode_dc => [:req_l2_ld_sent_reg, :d_mode]
  port :sg_0 => [:req_l2_ld_sent_reg, :sg]
  port :delay_lclkr_dc => [:req_l2_ld_sent_reg, :delay_lclkr]
  port :mpw1_dc_b => [:req_l2_ld_sent_reg, :mpw1_b]
  port :mpw2_dc_b => [:req_l2_ld_sent_reg, :mpw2_b]
  port :req_l2_ld_sent_reg_scin => [:req_l2_ld_sent_reg, :scin]
  port :req_l2_ld_sent_d => [:req_l2_ld_sent_reg, :din]
  port [:req_l2_ld_sent_reg, :scout] => :req_l2_ld_sent_reg_scout
  port [:req_l2_ld_sent_reg, :dout] => :req_l2_ld_sent_q

  instance :req_sel_usrDef_reg, TriRlmregP14
  port :vdd => [:req_sel_usrDef_reg, :vd]
  port :gnd => [:req_sel_usrDef_reg, :gd]
  port :clk => [:req_sel_usrDef_reg, :clk]
  port :rst => [:req_sel_usrDef_reg, :rst]
  port :req_l2_act => [:req_sel_usrDef_reg, :act]
  port :func_slp_sl_force => [:req_sel_usrDef_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:req_sel_usrDef_reg, :thold_b]
  port :d_mode_dc => [:req_sel_usrDef_reg, :d_mode]
  port :sg_0 => [:req_sel_usrDef_reg, :sg]
  port :delay_lclkr_dc => [:req_sel_usrDef_reg, :delay_lclkr]
  port :mpw1_dc_b => [:req_sel_usrDef_reg, :mpw1_b]
  port :mpw2_dc_b => [:req_sel_usrDef_reg, :mpw2_b]
  port :req_sel_usrDef_reg_scin => [:req_sel_usrDef_reg, :scin]
  port :req_sel_usrDef_d => [:req_sel_usrDef_reg, :din]
  port [:req_sel_usrDef_reg, :scout] => :req_sel_usrDef_reg_scout
  port [:req_sel_usrDef_reg, :dout] => :req_sel_usrDef_q

  instance :req_sel_byteEn_reg, TriRlmregP47
  port :vdd => [:req_sel_byteEn_reg, :vd]
  port :gnd => [:req_sel_byteEn_reg, :gd]
  port :clk => [:req_sel_byteEn_reg, :clk]
  port :rst => [:req_sel_byteEn_reg, :rst]
  port :req_l2_act => [:req_sel_byteEn_reg, :act]
  port :func_slp_sl_force => [:req_sel_byteEn_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:req_sel_byteEn_reg, :thold_b]
  port :d_mode_dc => [:req_sel_byteEn_reg, :d_mode]
  port :sg_0 => [:req_sel_byteEn_reg, :sg]
  port :delay_lclkr_dc => [:req_sel_byteEn_reg, :delay_lclkr]
  port :mpw1_dc_b => [:req_sel_byteEn_reg, :mpw1_b]
  port :mpw2_dc_b => [:req_sel_byteEn_reg, :mpw2_b]
  port :req_sel_byteEn_reg_scin => [:req_sel_byteEn_reg, :scin]
  port :req_sel_byteEn_d => [:req_sel_byteEn_reg, :din]
  port [:req_sel_byteEn_reg, :scout] => :req_sel_byteEn_reg_scout
  port [:req_sel_byteEn_reg, :dout] => :req_sel_byteEn_q

  instance :req_sel_wimge_reg, TriRlmregP19
  port :vdd => [:req_sel_wimge_reg, :vd]
  port :gnd => [:req_sel_wimge_reg, :gd]
  port :clk => [:req_sel_wimge_reg, :clk]
  port :rst => [:req_sel_wimge_reg, :rst]
  port :req_l2_act => [:req_sel_wimge_reg, :act]
  port :func_slp_sl_force => [:req_sel_wimge_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:req_sel_wimge_reg, :thold_b]
  port :d_mode_dc => [:req_sel_wimge_reg, :d_mode]
  port :sg_0 => [:req_sel_wimge_reg, :sg]
  port :delay_lclkr_dc => [:req_sel_wimge_reg, :delay_lclkr]
  port :mpw1_dc_b => [:req_sel_wimge_reg, :mpw1_b]
  port :mpw2_dc_b => [:req_sel_wimge_reg, :mpw2_b]
  port :req_sel_wimge_reg_scin => [:req_sel_wimge_reg, :scin]
  port :req_sel_wimge_d => [:req_sel_wimge_reg, :din]
  port [:req_sel_wimge_reg, :scout] => :req_sel_wimge_reg_scout
  port [:req_sel_wimge_reg, :dout] => :req_sel_wimge_q

  instance :req_sel_p_addr_reg, TriRlmregP50
  port :vdd => [:req_sel_p_addr_reg, :vd]
  port :gnd => [:req_sel_p_addr_reg, :gd]
  port :clk => [:req_sel_p_addr_reg, :clk]
  port :rst => [:req_sel_p_addr_reg, :rst]
  port :req_l2_act => [:req_sel_p_addr_reg, :act]
  port :func_slp_sl_force => [:req_sel_p_addr_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:req_sel_p_addr_reg, :thold_b]
  port :d_mode_dc => [:req_sel_p_addr_reg, :d_mode]
  port :sg_0 => [:req_sel_p_addr_reg, :sg]
  port :delay_lclkr_dc => [:req_sel_p_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:req_sel_p_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:req_sel_p_addr_reg, :mpw2_b]
  port :req_sel_p_addr_reg_scin => [:req_sel_p_addr_reg, :scin]
  port :req_sel_p_addr_d => [:req_sel_p_addr_reg, :din]
  port [:req_sel_p_addr_reg, :scout] => :req_sel_p_addr_reg_scout
  port [:req_sel_p_addr_reg, :dout] => :req_sel_p_addr_q

  instance :req_sel_ttype_reg, TriRlmregP3
  port :vdd => [:req_sel_ttype_reg, :vd]
  port :gnd => [:req_sel_ttype_reg, :gd]
  port :clk => [:req_sel_ttype_reg, :clk]
  port :rst => [:req_sel_ttype_reg, :rst]
  port :req_l2_act => [:req_sel_ttype_reg, :act]
  port :func_slp_sl_force => [:req_sel_ttype_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:req_sel_ttype_reg, :thold_b]
  port :d_mode_dc => [:req_sel_ttype_reg, :d_mode]
  port :sg_0 => [:req_sel_ttype_reg, :sg]
  port :delay_lclkr_dc => [:req_sel_ttype_reg, :delay_lclkr]
  port :mpw1_dc_b => [:req_sel_ttype_reg, :mpw1_b]
  port :mpw2_dc_b => [:req_sel_ttype_reg, :mpw2_b]
  port :req_sel_ttype_reg_scin => [:req_sel_ttype_reg, :scin]
  port :req_sel_ttype_d => [:req_sel_ttype_reg, :din]
  port [:req_sel_ttype_reg, :scout] => :req_sel_ttype_reg_scout
  port [:req_sel_ttype_reg, :dout] => :req_sel_ttype_q

  instance :req_sel_tid_reg, TriRlmregP13
  port :vdd => [:req_sel_tid_reg, :vd]
  port :gnd => [:req_sel_tid_reg, :gd]
  port :clk => [:req_sel_tid_reg, :clk]
  port :rst => [:req_sel_tid_reg, :rst]
  port :req_l2_act => [:req_sel_tid_reg, :act]
  port :func_slp_sl_force => [:req_sel_tid_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:req_sel_tid_reg, :thold_b]
  port :d_mode_dc => [:req_sel_tid_reg, :d_mode]
  port :sg_0 => [:req_sel_tid_reg, :sg]
  port :delay_lclkr_dc => [:req_sel_tid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:req_sel_tid_reg, :mpw1_b]
  port :mpw2_dc_b => [:req_sel_tid_reg, :mpw2_b]
  port :req_sel_tid_reg_scin => [:req_sel_tid_reg, :scin]
  port :req_sel_tid_d => [:req_sel_tid_reg, :din]
  port [:req_sel_tid_reg, :scout] => :req_sel_tid_reg_scout
  port [:req_sel_tid_reg, :dout] => :req_sel_tid_q

  instance :req_sel_opSize_reg, TriRlmregP22
  port :vdd => [:req_sel_opSize_reg, :vd]
  port :gnd => [:req_sel_opSize_reg, :gd]
  port :clk => [:req_sel_opSize_reg, :clk]
  port :rst => [:req_sel_opSize_reg, :rst]
  port :req_l2_act => [:req_sel_opSize_reg, :act]
  port :func_slp_sl_force => [:req_sel_opSize_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:req_sel_opSize_reg, :thold_b]
  port :d_mode_dc => [:req_sel_opSize_reg, :d_mode]
  port :sg_0 => [:req_sel_opSize_reg, :sg]
  port :delay_lclkr_dc => [:req_sel_opSize_reg, :delay_lclkr]
  port :mpw1_dc_b => [:req_sel_opSize_reg, :mpw1_b]
  port :mpw2_dc_b => [:req_sel_opSize_reg, :mpw2_b]
  port :req_sel_opSize_reg_scin => [:req_sel_opSize_reg, :scin]
  port :req_sel_opSize_d => [:req_sel_opSize_reg, :din]
  port [:req_sel_opSize_reg, :scout] => :req_sel_opSize_reg_scout
  port [:req_sel_opSize_reg, :dout] => :req_sel_opSize_q

  instance :req_sel_cTag_reg, TriRlmregP19
  port :vdd => [:req_sel_cTag_reg, :vd]
  port :gnd => [:req_sel_cTag_reg, :gd]
  port :clk => [:req_sel_cTag_reg, :clk]
  port :rst => [:req_sel_cTag_reg, :rst]
  port :req_l2_act => [:req_sel_cTag_reg, :act]
  port :func_slp_sl_force => [:req_sel_cTag_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:req_sel_cTag_reg, :thold_b]
  port :d_mode_dc => [:req_sel_cTag_reg, :d_mode]
  port :sg_0 => [:req_sel_cTag_reg, :sg]
  port :delay_lclkr_dc => [:req_sel_cTag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:req_sel_cTag_reg, :mpw1_b]
  port :mpw2_dc_b => [:req_sel_cTag_reg, :mpw2_b]
  port :req_sel_cTag_reg_scin => [:req_sel_cTag_reg, :scin]
  port :req_sel_cTag_d => [:req_sel_cTag_reg, :din]
  port [:req_sel_cTag_reg, :scout] => :req_sel_cTag_reg_scout
  port [:req_sel_cTag_reg, :dout] => :req_sel_cTag_q

  instance :unit_last_sel_reg, TriRlmregP68
  port :vdd => [:unit_last_sel_reg, :vd]
  port :gnd => [:unit_last_sel_reg, :gd]
  port :clk => [:unit_last_sel_reg, :clk]
  port :rst => [:unit_last_sel_reg, :rst]
  port :tiup => [:unit_last_sel_reg, :act]
  port :func_slp_sl_force => [:unit_last_sel_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:unit_last_sel_reg, :thold_b]
  port :d_mode_dc => [:unit_last_sel_reg, :d_mode]
  port :sg_0 => [:unit_last_sel_reg, :sg]
  port :delay_lclkr_dc => [:unit_last_sel_reg, :delay_lclkr]
  port :mpw1_dc_b => [:unit_last_sel_reg, :mpw1_b]
  port :mpw2_dc_b => [:unit_last_sel_reg, :mpw2_b]
  port :unit_last_sel_reg_scin => [:unit_last_sel_reg, :scin]
  port :unit_last_sel_d => [:unit_last_sel_reg, :din]
  port [:unit_last_sel_reg, :scout] => :unit_last_sel_reg_scout
  port [:unit_last_sel_reg, :dout] => :unit_last_sel_q

  instance :load_cred_cnt_reg, TriRlmregP235
  port :vdd => [:load_cred_cnt_reg, :vd]
  port :gnd => [:load_cred_cnt_reg, :gd]
  port :clk => [:load_cred_cnt_reg, :clk]
  port :rst => [:load_cred_cnt_reg, :rst]
  port :tiup => [:load_cred_cnt_reg, :act]
  port :func_slp_sl_force => [:load_cred_cnt_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:load_cred_cnt_reg, :thold_b]
  port :d_mode_dc => [:load_cred_cnt_reg, :d_mode]
  port :sg_0 => [:load_cred_cnt_reg, :sg]
  port :delay_lclkr_dc => [:load_cred_cnt_reg, :delay_lclkr]
  port :mpw1_dc_b => [:load_cred_cnt_reg, :mpw1_b]
  port :mpw2_dc_b => [:load_cred_cnt_reg, :mpw2_b]
  port :load_cred_cnt_reg_scin => [:load_cred_cnt_reg, :scin]
  port :load_cred_cnt_d => [:load_cred_cnt_reg, :din]
  port [:load_cred_cnt_reg, :scout] => :load_cred_cnt_reg_scout
  port [:load_cred_cnt_reg, :dout] => :load_cred_cnt_q

  instance :ld_cred_err_reg, TriRlmlatchP
  port :vdd => [:ld_cred_err_reg, :vd]
  port :gnd => [:ld_cred_err_reg, :gd]
  port :clk => [:ld_cred_err_reg, :clk]
  port :rst => [:ld_cred_err_reg, :rst]
  port :tiup => [:ld_cred_err_reg, :act]
  port :func_slp_sl_force => [:ld_cred_err_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:ld_cred_err_reg, :thold_b]
  port :d_mode_dc => [:ld_cred_err_reg, :d_mode]
  port :sg_0 => [:ld_cred_err_reg, :sg]
  port :delay_lclkr_dc => [:ld_cred_err_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ld_cred_err_reg, :mpw1_b]
  port :mpw2_dc_b => [:ld_cred_err_reg, :mpw2_b]
  port :ld_cred_err_reg_scin => [:ld_cred_err_reg, :scin]
  port :ld_cred_err_d => [:ld_cred_err_reg, :din]
  port [:ld_cred_err_reg, :scout] => :ld_cred_err_reg_scout
  port [:ld_cred_err_reg, :dout] => :ld_cred_err_q

  instance :ld_st_noCred_flp_reg, TriRlmlatchP
  port :vdd => [:ld_st_noCred_flp_reg, :vd]
  port :gnd => [:ld_st_noCred_flp_reg, :gd]
  port :clk => [:ld_st_noCred_flp_reg, :clk]
  port :rst => [:ld_st_noCred_flp_reg, :rst]
  port :tiup => [:ld_st_noCred_flp_reg, :act]
  port :func_slp_sl_force => [:ld_st_noCred_flp_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:ld_st_noCred_flp_reg, :thold_b]
  port :d_mode_dc => [:ld_st_noCred_flp_reg, :d_mode]
  port :sg_0 => [:ld_st_noCred_flp_reg, :sg]
  port :delay_lclkr_dc => [:ld_st_noCred_flp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ld_st_noCred_flp_reg, :mpw1_b]
  port :mpw2_dc_b => [:ld_st_noCred_flp_reg, :mpw2_b]
  port :ld_st_noCred_flp_reg_scin => [:ld_st_noCred_flp_reg, :scin]
  port :ld_st_noCred_flp_d => [:ld_st_noCred_flp_reg, :din]
  port [:ld_st_noCred_flp_reg, :scout] => :ld_st_noCred_flp_reg_scout
  port [:ld_st_noCred_flp_reg, :dout] => :ld_st_noCred_flp_q

  instance :st_rej_hold_cred_reg, TriRlmlatchP
  port :vdd => [:st_rej_hold_cred_reg, :vd]
  port :gnd => [:st_rej_hold_cred_reg, :gd]
  port :clk => [:st_rej_hold_cred_reg, :clk]
  port :rst => [:st_rej_hold_cred_reg, :rst]
  port :tiup => [:st_rej_hold_cred_reg, :act]
  port :func_slp_sl_force => [:st_rej_hold_cred_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:st_rej_hold_cred_reg, :thold_b]
  port :d_mode_dc => [:st_rej_hold_cred_reg, :d_mode]
  port :sg_0 => [:st_rej_hold_cred_reg, :sg]
  port :delay_lclkr_dc => [:st_rej_hold_cred_reg, :delay_lclkr]
  port :mpw1_dc_b => [:st_rej_hold_cred_reg, :mpw1_b]
  port :mpw2_dc_b => [:st_rej_hold_cred_reg, :mpw2_b]
  port :st_rej_hold_cred_reg_scin => [:st_rej_hold_cred_reg, :scin]
  port :st_rej_hold_cred_d => [:st_rej_hold_cred_reg, :din]
  port [:st_rej_hold_cred_reg, :scout] => :st_rej_hold_cred_reg_scout
  port [:st_rej_hold_cred_reg, :dout] => :st_rej_hold_cred_q

  instance :ld_noCred_hold_reg, TriRlmlatchP
  port :vdd => [:ld_noCred_hold_reg, :vd]
  port :gnd => [:ld_noCred_hold_reg, :gd]
  port :clk => [:ld_noCred_hold_reg, :clk]
  port :rst => [:ld_noCred_hold_reg, :rst]
  port :tiup => [:ld_noCred_hold_reg, :act]
  port :func_slp_sl_force => [:ld_noCred_hold_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:ld_noCred_hold_reg, :thold_b]
  port :d_mode_dc => [:ld_noCred_hold_reg, :d_mode]
  port :sg_0 => [:ld_noCred_hold_reg, :sg]
  port :delay_lclkr_dc => [:ld_noCred_hold_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ld_noCred_hold_reg, :mpw1_b]
  port :mpw2_dc_b => [:ld_noCred_hold_reg, :mpw2_b]
  port :ld_noCred_hold_reg_scin => [:ld_noCred_hold_reg, :scin]
  port :ld_noCred_hold_d => [:ld_noCred_hold_reg, :din]
  port [:ld_noCred_hold_reg, :scout] => :ld_noCred_hold_reg_scout
  port [:ld_noCred_hold_reg, :dout] => :ld_noCred_hold_q

  instance :ld_pop_rcvd_reg, TriRlmlatchP
  port :vdd => [:ld_pop_rcvd_reg, :vd]
  port :gnd => [:ld_pop_rcvd_reg, :gd]
  port :clk => [:ld_pop_rcvd_reg, :clk]
  port :rst => [:ld_pop_rcvd_reg, :rst]
  port :tiup => [:ld_pop_rcvd_reg, :act]
  port :func_slp_sl_force => [:ld_pop_rcvd_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:ld_pop_rcvd_reg, :thold_b]
  port :d_mode_dc => [:ld_pop_rcvd_reg, :d_mode]
  port :sg_0 => [:ld_pop_rcvd_reg, :sg]
  port :delay_lclkr_dc => [:ld_pop_rcvd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ld_pop_rcvd_reg, :mpw1_b]
  port :mpw2_dc_b => [:ld_pop_rcvd_reg, :mpw2_b]
  port :ld_pop_rcvd_reg_scin => [:ld_pop_rcvd_reg, :scin]
  port :ld_pop_rcvd_d => [:ld_pop_rcvd_reg, :din]
  port [:ld_pop_rcvd_reg, :scout] => :ld_pop_rcvd_reg_scout
  port [:ld_pop_rcvd_reg, :dout] => :ld_pop_rcvd_q

  instance :ld_cred_blk_cnt_reg, TriRlmregP14
  port :vdd => [:ld_cred_blk_cnt_reg, :vd]
  port :gnd => [:ld_cred_blk_cnt_reg, :gd]
  port :clk => [:ld_cred_blk_cnt_reg, :clk]
  port :rst => [:ld_cred_blk_cnt_reg, :rst]
  port :tiup => [:ld_cred_blk_cnt_reg, :act]
  port :func_slp_sl_force => [:ld_cred_blk_cnt_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:ld_cred_blk_cnt_reg, :thold_b]
  port :d_mode_dc => [:ld_cred_blk_cnt_reg, :d_mode]
  port :sg_0 => [:ld_cred_blk_cnt_reg, :sg]
  port :delay_lclkr_dc => [:ld_cred_blk_cnt_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ld_cred_blk_cnt_reg, :mpw1_b]
  port :mpw2_dc_b => [:ld_cred_blk_cnt_reg, :mpw2_b]
  port :ld_cred_blk_cnt_reg_scin => [:ld_cred_blk_cnt_reg, :scin]
  port :ld_cred_blk_cnt_d => [:ld_cred_blk_cnt_reg, :din]
  port [:ld_cred_blk_cnt_reg, :scout] => :ld_cred_blk_cnt_reg_scout
  port [:ld_cred_blk_cnt_reg, :dout] => :ld_cred_blk_cnt_q

  instance :store_cred_cnt_reg, TriRlmregP250
  port :vdd => [:store_cred_cnt_reg, :vd]
  port :gnd => [:store_cred_cnt_reg, :gd]
  port :clk => [:store_cred_cnt_reg, :clk]
  port :rst => [:store_cred_cnt_reg, :rst]
  port :tiup => [:store_cred_cnt_reg, :act]
  port :func_slp_sl_force => [:store_cred_cnt_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:store_cred_cnt_reg, :thold_b]
  port :d_mode_dc => [:store_cred_cnt_reg, :d_mode]
  port :sg_0 => [:store_cred_cnt_reg, :sg]
  port :delay_lclkr_dc => [:store_cred_cnt_reg, :delay_lclkr]
  port :mpw1_dc_b => [:store_cred_cnt_reg, :mpw1_b]
  port :mpw2_dc_b => [:store_cred_cnt_reg, :mpw2_b]
  port :store_cred_cnt_reg_scin => [:store_cred_cnt_reg, :scin]
  port :store_cred_cnt_d => [:store_cred_cnt_reg, :din]
  port [:store_cred_cnt_reg, :scout] => :store_cred_cnt_reg_scout
  port [:store_cred_cnt_reg, :dout] => :store_cred_cnt_q

  instance :st_cred_err_reg, TriRlmlatchP
  port :vdd => [:st_cred_err_reg, :vd]
  port :gnd => [:st_cred_err_reg, :gd]
  port :clk => [:st_cred_err_reg, :clk]
  port :rst => [:st_cred_err_reg, :rst]
  port :tiup => [:st_cred_err_reg, :act]
  port :func_slp_sl_force => [:st_cred_err_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:st_cred_err_reg, :thold_b]
  port :d_mode_dc => [:st_cred_err_reg, :d_mode]
  port :sg_0 => [:st_cred_err_reg, :sg]
  port :delay_lclkr_dc => [:st_cred_err_reg, :delay_lclkr]
  port :mpw1_dc_b => [:st_cred_err_reg, :mpw1_b]
  port :mpw2_dc_b => [:st_cred_err_reg, :mpw2_b]
  port :st_cred_err_reg_scin => [:st_cred_err_reg, :scin]
  port :st_cred_err_d => [:st_cred_err_reg, :din]
  port [:st_cred_err_reg, :scout] => :st_cred_err_reg_scout
  port [:st_cred_err_reg, :dout] => :st_cred_err_q

  instance :spr_lsucr0_b2b_reg, TriRlmlatchP
  port :vdd => [:spr_lsucr0_b2b_reg, :vd]
  port :gnd => [:spr_lsucr0_b2b_reg, :gd]
  port :clk => [:spr_lsucr0_b2b_reg, :clk]
  port :rst => [:spr_lsucr0_b2b_reg, :rst]
  port :tiup => [:spr_lsucr0_b2b_reg, :act]
  port :func_slp_sl_force => [:spr_lsucr0_b2b_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:spr_lsucr0_b2b_reg, :thold_b]
  port :d_mode_dc => [:spr_lsucr0_b2b_reg, :d_mode]
  port :sg_0 => [:spr_lsucr0_b2b_reg, :sg]
  port :delay_lclkr_dc => [:spr_lsucr0_b2b_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_lsucr0_b2b_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_lsucr0_b2b_reg, :mpw2_b]
  port :spr_lsucr0_b2b_reg_scin => [:spr_lsucr0_b2b_reg, :scin]
  port :spr_lsucr0_b2b_d => [:spr_lsucr0_b2b_reg, :din]
  port [:spr_lsucr0_b2b_reg, :scout] => :spr_lsucr0_b2b_reg_scout
  port [:spr_lsucr0_b2b_reg, :dout] => :spr_lsucr0_b2b_q

  instance :spr_xucr0_cred_reg, TriRlmlatchP
  port :vdd => [:spr_xucr0_cred_reg, :vd]
  port :gnd => [:spr_xucr0_cred_reg, :gd]
  port :clk => [:spr_xucr0_cred_reg, :clk]
  port :rst => [:spr_xucr0_cred_reg, :rst]
  port :tiup => [:spr_xucr0_cred_reg, :act]
  port :func_slp_sl_force => [:spr_xucr0_cred_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:spr_xucr0_cred_reg, :thold_b]
  port :d_mode_dc => [:spr_xucr0_cred_reg, :d_mode]
  port :sg_0 => [:spr_xucr0_cred_reg, :sg]
  port :delay_lclkr_dc => [:spr_xucr0_cred_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xucr0_cred_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_xucr0_cred_reg, :mpw2_b]
  port :spr_xucr0_cred_reg_scin => [:spr_xucr0_cred_reg, :scin]
  port :spr_xucr0_cred_d => [:spr_xucr0_cred_reg, :din]
  port [:spr_xucr0_cred_reg, :scout] => :spr_xucr0_cred_reg_scout
  port [:spr_xucr0_cred_reg, :dout] => :spr_xucr0_cred_q

  instance :spr_xucr0_cls_reg, TriRlmlatchP
  port :vdd => [:spr_xucr0_cls_reg, :vd]
  port :gnd => [:spr_xucr0_cls_reg, :gd]
  port :clk => [:spr_xucr0_cls_reg, :clk]
  port :rst => [:spr_xucr0_cls_reg, :rst]
  port :tiup => [:spr_xucr0_cls_reg, :act]
  port :func_slp_sl_force => [:spr_xucr0_cls_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:spr_xucr0_cls_reg, :thold_b]
  port :d_mode_dc => [:spr_xucr0_cls_reg, :d_mode]
  port :sg_0 => [:spr_xucr0_cls_reg, :sg]
  port :delay_lclkr_dc => [:spr_xucr0_cls_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xucr0_cls_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_xucr0_cls_reg, :mpw2_b]
  port :spr_xucr0_cls_reg_scin => [:spr_xucr0_cls_reg, :scin]
  port :spr_xucr0_cls_d => [:spr_xucr0_cls_reg, :din]
  port [:spr_xucr0_cls_reg, :scout] => :spr_xucr0_cls_reg_scout
  port [:spr_xucr0_cls_reg, :dout] => :spr_xucr0_cls_q

  instance :stq2_req_val_reg, TriRlmlatchP
  port :vdd => [:stq2_req_val_reg, :vd]
  port :gnd => [:stq2_req_val_reg, :gd]
  port :clk => [:stq2_req_val_reg, :clk]
  port :rst => [:stq2_req_val_reg, :rst]
  port :tiup => [:stq2_req_val_reg, :act]
  port :func_sl_force => [:stq2_req_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_req_val_reg, :thold_b]
  port :d_mode_dc => [:stq2_req_val_reg, :d_mode]
  port :sg_0 => [:stq2_req_val_reg, :sg]
  port :delay_lclkr_dc => [:stq2_req_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_req_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_req_val_reg, :mpw2_b]
  port :stq2_req_val_reg_scin => [:stq2_req_val_reg, :scin]
  port :stq2_req_val_d => [:stq2_req_val_reg, :din]
  port [:stq2_req_val_reg, :scout] => :stq2_req_val_reg_scout
  port [:stq2_req_val_reg, :dout] => :stq2_req_val_q

  instance :mmq2_req_val_reg, TriRlmlatchP
  port :vdd => [:mmq2_req_val_reg, :vd]
  port :gnd => [:mmq2_req_val_reg, :gd]
  port :clk => [:mmq2_req_val_reg, :clk]
  port :rst => [:mmq2_req_val_reg, :rst]
  port :tiup => [:mmq2_req_val_reg, :act]
  port :func_slp_sl_force => [:mmq2_req_val_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq2_req_val_reg, :thold_b]
  port :d_mode_dc => [:mmq2_req_val_reg, :d_mode]
  port :sg_0 => [:mmq2_req_val_reg, :sg]
  port :delay_lclkr_dc => [:mmq2_req_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq2_req_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq2_req_val_reg, :mpw2_b]
  port :mmq2_req_val_reg_scin => [:mmq2_req_val_reg, :scin]
  port :mmq2_req_val_d => [:mmq2_req_val_reg, :din]
  port [:mmq2_req_val_reg, :scout] => :mmq2_req_val_reg_scout
  port [:mmq2_req_val_reg, :dout] => :mmq2_req_val_q

  instance :mmq3_req_val_reg, TriRlmlatchP
  port :vdd => [:mmq3_req_val_reg, :vd]
  port :gnd => [:mmq3_req_val_reg, :gd]
  port :clk => [:mmq3_req_val_reg, :clk]
  port :rst => [:mmq3_req_val_reg, :rst]
  port :tiup => [:mmq3_req_val_reg, :act]
  port :func_slp_sl_force => [:mmq3_req_val_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mmq3_req_val_reg, :thold_b]
  port :d_mode_dc => [:mmq3_req_val_reg, :d_mode]
  port :sg_0 => [:mmq3_req_val_reg, :sg]
  port :delay_lclkr_dc => [:mmq3_req_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mmq3_req_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:mmq3_req_val_reg, :mpw2_b]
  port :mmq3_req_val_reg_scin => [:mmq3_req_val_reg, :scin]
  port :mmq3_req_val_d => [:mmq3_req_val_reg, :din]
  port [:mmq3_req_val_reg, :scout] => :mmq3_req_val_reg_scout
  port [:mmq3_req_val_reg, :dout] => :mmq3_req_val_q

  instance :stq4_data_override_reg, TriRlmlatchP
  port :vdd => [:stq4_data_override_reg, :vd]
  port :gnd => [:stq4_data_override_reg, :gd]
  port :clk => [:stq4_data_override_reg, :clk]
  port :rst => [:stq4_data_override_reg, :rst]
  port :tiup => [:stq4_data_override_reg, :act]
  port :func_slp_sl_force => [:stq4_data_override_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:stq4_data_override_reg, :thold_b]
  port :d_mode_dc => [:stq4_data_override_reg, :d_mode]
  port :sg_0 => [:stq4_data_override_reg, :sg]
  port :delay_lclkr_dc => [:stq4_data_override_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_data_override_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_data_override_reg, :mpw2_b]
  port :stq4_data_override_reg_scin => [:stq4_data_override_reg, :scin]
  port :stq4_data_override_d => [:stq4_data_override_reg, :din]
  port [:stq4_data_override_reg, :scout] => :stq4_data_override_reg_scout
  port [:stq4_data_override_reg, :dout] => :stq4_data_override_q

  instance :stq4_req_st_data_reg, TriRlmregP251
  port :vdd => [:stq4_req_st_data_reg, :vd]
  port :gnd => [:stq4_req_st_data_reg, :gd]
  port :clk => [:stq4_req_st_data_reg, :clk]
  port :rst => [:stq4_req_st_data_reg, :rst]
  port :req_l2_act => [:stq4_req_st_data_reg, :act]
  port :func_slp_sl_force => [:stq4_req_st_data_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:stq4_req_st_data_reg, :thold_b]
  port :d_mode_dc => [:stq4_req_st_data_reg, :d_mode]
  port :sg_0 => [:stq4_req_st_data_reg, :sg]
  port :delay_lclkr_dc => [:stq4_req_st_data_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_req_st_data_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_req_st_data_reg, :mpw2_b]
  port :stq4_req_st_data_reg_scin => [:stq4_req_st_data_reg, :scin]
  port :stq4_req_st_data_d => [:stq4_req_st_data_reg, :din]
  port [:stq4_req_st_data_reg, :scout] => :stq4_req_st_data_reg_scout
  port [:stq4_req_st_data_reg, :dout] => :stq4_req_st_data_q

  instance :stq2_store_data_reg, TriRlmregP49
  port :vdd => [:stq2_store_data_reg, :vd]
  port :gnd => [:stq2_store_data_reg, :gd]
  port :clk => [:stq2_store_data_reg, :clk]
  port :rst => [:stq2_store_data_reg, :rst]
  port :stq1_stg_act => [:stq2_store_data_reg, :act]
  port :func_sl_force => [:stq2_store_data_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_store_data_reg, :thold_b]
  port :d_mode_dc => [:stq2_store_data_reg, :d_mode]
  port :sg_0 => [:stq2_store_data_reg, :sg]
  port :delay_lclkr_dc => [:stq2_store_data_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_store_data_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_store_data_reg, :mpw2_b]
  port :stq2_store_data_reg_scin => [:stq2_store_data_reg, :scin]
  port :stq2_store_data_d => [:stq2_store_data_reg, :din]
  port [:stq2_store_data_reg, :scout] => :stq2_store_data_reg_scout
  port [:stq2_store_data_reg, :dout] => :stq2_store_data_q

  behavior do
    tiup <= lit(1, width: 1)
    spr_lsucr0_b2b_d <= ctl_lsq_spr_lsucr0_b2b
    spr_xucr0_cred_d <= xu_lq_spr_xucr0_cred
    spr_xucr0_cls_d <= xu_lq_spr_xucr0_cls
    lsq_ctl_stq1_axu_val <= mux((ldq_arb_rel1_blk_store == lit(1, width: 1)), ldq_arb_rel1_axu_val, stq_arb_stq1_axu_val)
    lsq_ctl_stq1_epid_val <= (stq_arb_stq1_epid_val & (~ldq_arb_rel1_blk_store))
    lsq_dat_stq1_op_size_int <= mux((ldq_arb_rel1_blk_store == lit(1, width: 1)), ldq_arb_rel1_op_size, stq_arb_stq1_opSize)
    ldq_stq_stq1_addr <= mux((ldq_arb_rel1_blk_store == lit(1, width: 1)), ldq_arb_rel1_addr, stq_arb_stq1_p_addr)
    lsq_ctl_stq1_ci <= mux((ldq_arb_rel1_blk_store == lit(1, width: 1)), ldq_arb_rel1_ci, stq_arb_stq1_wimge_i)
    ldq_stq_stq1_le_mode <= mux((ldq_arb_rel1_blk_store == lit(1, width: 1)), ldq_arb_rel1_byte_swap, stq_arb_stq1_byte_swap)
    ldq_stq1_thrd_id <= mux((ldq_arb_rel1_blk_store == lit(1, width: 1)), ldq_arb_rel1_thrd_id, stq_arb_stq1_thrd_id)
    ldq_dat_stq1_addr_int <= ldq_stq_stq1_addr[11..0]
    lsq_dat_stq1_op_size <= lsq_dat_stq1_op_size_int
    lsq_dat_stq1_addr <= ldq_dat_stq1_addr_int
    lsq_ctl_stq1_thrd_id <= ldq_stq1_thrd_id
    lsq_ctl_stq1_addr <= ldq_stq_stq1_addr[41..6]
    lsq_dat_stq1_le_mode <= ldq_stq_stq1_le_mode
    stq1_stg_act <= (ldq_arb_rel1_stg_act | stq_arb_stq1_stg_act)
    lsq_ctl_stq_release_itag_vld <= stq_arb_release_itag_vld
    lsq_ctl_stq_release_itag <= stq_arb_release_itag
    lsq_ctl_stq_release_tid <= stq_arb_release_tid
    rel2_wrt_data <= cat(stq2_store_data_q, stq2_store_parity)
    stq2_store_data <= mux((ldq_arb_rel2_rdat_sel == lit(1, width: 1)), ldq_arb_rel2_rd_data, rel2_wrt_data)
    lsq_dat_stq2_store_data <= stq2_store_data
    arb_ldq_rel2_wrt_data <= rel2_wrt_data
    ld_st_noCred_flp_d <= (spr_xucr0_cred_q & ((~ld_st_noCred_flp_q) | ld_noCred_hold_q))
    stq3_store_type_cmmt <= (stq_arb_stq3_cmmt_val | mmq3_req_val_q)
    stq3_store_type_rej <= (stq_arb_stq3_cmmt_reject & (~mmq3_req_val_q))
    st_rej_hold_cred_d <= (spr_xucr0_cred_q & (stq3_store_type_rej | (st_rej_hold_cred_q & (~stq_arb_stq3_cmmt_val))))
    ld_noCred_hold_d <= (spr_xucr0_cred_q & (load_req_sent | (ld_noCred_hold_q & (~ld_noCred_release))))
    ld_noCred_release <= ((ld_pop_rcvd_q & (~reduce_or(ld_cred_blk_cnt_q))) & (~st_rej_hold_cred_q))
    ld_pop_rcvd_d <= (l2_lsq_req_ld_pop | (ld_pop_rcvd_q & (~load_req_sent)))
    ld_cred_blk_rst <= (spr_xucr0_cred_q & l2_lsq_req_ld_pop)
    ld_cred_blk_run <= reduce_or(ld_cred_blk_cnt_q)
    ld_cred_blk_zero <= (stq3_store_type_cmmt | stq3_store_type_rej)
    ld_cred_blk_decr <= (ld_cred_blk_cnt_q - lit(1, width: 4))
    ld_cred_blk_init <= cat(lit(1, width: 1), spr_xucr0_cls_q, lit(0, width: 2))
    _ld_cred_blk_cnt_d_1 = mux(ld_cred_blk_zero, lit(0, width: 4), mux(ld_cred_blk_run, ld_cred_blk_decr, ld_cred_blk_cnt_q))
    ld_cred_blk_cnt_d <= mux(ld_cred_blk_rst, ld_cred_blk_init, _ld_cred_blk_cnt_d_1)
    load_req_sent <= reduce_or(unit_req_val)
    load_cred_incr <= (load_cred_cnt_q + lit(1, width: 5)).resize(5)
    load_cred_decr <= (load_cred_cnt_q - lit(1, width: 5))
    load_cred_sel <= cat(l2_lsq_req_ld_pop, load_req_sent)
    load_cred_cnt_d <= case_expr(load_cred_sel, {
      2 => load_cred_incr,
      1 => load_cred_decr
    }, default: load_cred_cnt_q, width: 5)
    ld_req_0Creds <= (load_cred_cnt_q == lit(0, width: 5))
    ld_req_noCreds <= (ld_req_0Creds | (spr_xucr0_cred_q & (((st_req_0Creds | st_req_1inpipe) | st_req_2inpipe) | ld_st_noCred_flp_q)))
    ld_type_credAvail <= (~(ld_req_noCreds | ld_b2b_ld_dis))
    ld_cred_max <= lit(1, width: 5)
    ld_cred_err_d <= (load_cred_cnt_q > ld_cred_max)
    ld_b2b_ld_dis <= (req_l2_ld_sent_q & (~spr_lsucr0_b2b_q))
    store_req_sent <= (stq_arb_stq3_req_val | mmq3_req_val_q)
    store_cred_incr <= (store_cred_cnt_q + lit(1, width: 6)).resize(6)
    store_cred_incr2 <= (store_cred_cnt_q + lit(2, width: 6)).resize(6)
    store_cred_decr <= (store_cred_cnt_q - lit(1, width: 6))
    store_cred_sel <= cat(l2_lsq_req_st_pop, l2_lsq_req_st_gather, store_req_sent)
    store_cred_cnt_d <= case_expr(store_cred_sel, {
      1 => store_cred_decr,
      6 => store_cred_incr2,
      0 => store_cred_cnt_q,
      3 => store_cred_cnt_q,
      5 => store_cred_cnt_q
    }, default: store_cred_incr, width: 6)
    st_cred_max <= lit(1, width: 6)
    st_cred_err_d <= (store_cred_cnt_q > st_cred_max)
    st_req_2inpipe <= (((store_cred_cnt_q == lit(2, width: 6)) & st2_req_val) & st3_req_val)
    st_req_1inpipe <= ((store_cred_cnt_q == lit(1, width: 6)) & (st2_req_val ^ st3_req_val))
    st_req_0Creds <= (store_cred_cnt_q == lit(0, width: 6))
    st_req_noCreds <= (((st_req_0Creds | st_req_1inpipe) | st_req_2inpipe) | (spr_xucr0_cred_q & (ld_req_0Creds | (~ld_st_noCred_flp_q))))
    st_type_credAvail <= (~(st_req_noCreds | st_b2b_st_dis))
    st2_req_val <= (mmq2_req_val_q | stq2_req_val_q)
    st3_req_val <= (mmq3_req_val_q | stq_arb_stq3_req_val)
    stq2_req_val_d <= (stq_arb_st_req_avail & (~mmq1_req_val))
    stq3_icswx_val <= (stq_arb_stq3_ttype[5..1] == lit(19, width: 5))
    st_b2b_st_dis <= (st2_req_val & (~spr_lsucr0_b2b_q))
    unit_last_sel_d <= mux((req_l2_sent == lit(1, width: 1)), queue_unit_sel, unit_last_sel_q)
    _unit_req_sel_usrdef_2 = ((ldq_arb_usr_def & queue_unit_sel_3_3.replicate(4)) | (imq_arb_iuq_usr_def & queue_unit_sel_2_2.replicate(4)))
    unit_req_sel_usrDef <= (_unit_req_sel_usrdef_2 | (imq_arb_mmq_usr_def & queue_unit_sel_1_1.replicate(4)))
    _unit_req_sel_wimge_3 = ((ldq_arb_wimge & queue_unit_sel_3_3.replicate(5)) | (imq_arb_iuq_wimge & queue_unit_sel_2_2.replicate(5)))
    unit_req_sel_wimge <= (_unit_req_sel_wimge_3 | (imq_arb_mmq_wimge & queue_unit_sel_1_1.replicate(5)))
    _unit_req_sel_p_addr_4 = ((ldq_arb_p_addr & queue_unit_sel_3_3.replicate(42)) | (imq_arb_iuq_p_addr & queue_unit_sel_2_2.replicate(42)))
    unit_req_sel_p_addr <= (_unit_req_sel_p_addr_4 | (imq_arb_mmq_p_addr & queue_unit_sel_1_1.replicate(42)))
    _unit_req_sel_ttype_5 = ((ldq_arb_ttype & queue_unit_sel_3_3.replicate(6)) | (imq_arb_iuq_ttype & queue_unit_sel_2_2.replicate(6)))
    unit_req_sel_ttype <= (_unit_req_sel_ttype_5 | (imq_arb_mmq_ttype & queue_unit_sel_1_1.replicate(6)))
    _unit_req_sel_tid_6 = ((ldq_arb_tid & queue_unit_sel_3_3.replicate(2)) | (imq_arb_iuq_tid & queue_unit_sel_2_2.replicate(2)))
    unit_req_sel_tid <= (_unit_req_sel_tid_6 | (imq_arb_mmq_tid & queue_unit_sel_1_1.replicate(2)))
    _unit_req_sel_opsize_7 = ((ldq_arb_opSize & queue_unit_sel_3_3.replicate(3)) | (imq_arb_iuq_opSize & queue_unit_sel_2_2.replicate(3)))
    unit_req_sel_opSize <= (_unit_req_sel_opsize_7 | (imq_arb_mmq_opSize & queue_unit_sel_1_1.replicate(3)))
    _unit_req_sel_ctag_8 = ((ldq_arb_cTag & queue_unit_sel_3_3.replicate(5)) | (imq_arb_iuq_cTag & queue_unit_sel_2_2.replicate(5)))
    unit_req_sel_cTag <= (_unit_req_sel_ctag_8 | (imq_arb_mmq_cTag & queue_unit_sel_1_1.replicate(5)))
    req_l2_sent <= reduce_or(queue_unit_sel)
    req_l2_ld_pwrToken <= (((ldq_arb_ld_req_pwrToken | imq_arb_iuq_ld_req_avail) | imq_arb_mmq_ld_req_avail) & ld_type_credAvail)
    req_l2_ld_val <= (((ldq_arb_ld_req_avail | imq_arb_iuq_ld_req_avail) | imq_arb_mmq_ld_req_avail) & ld_type_credAvail)
    req_l2_ld_sent_d <= req_l2_ld_val
    req_l2_st_val <= (stq_arb_stq3_req_val | mmq3_req_val_q)
    req_l2_val_d <= ((req_l2_ld_val | stq_arb_stq3_req_val) | mmq3_req_val_q)
    _req_l2_act_9 = (((ldq_arb_ld_req_pwrToken | imq_arb_iuq_ld_req_avail) | imq_arb_mmq_ld_req_avail) | stq_arb_stq3_req_val)
    req_l2_act <= (_req_l2_act_9 | mmq3_req_val_q)
    mmq1_req_val <= ((imq_arb_mmq_st_req_avail & st_type_credAvail) & (~(mmq2_req_val_q | mmq3_req_val_q)))
    mmq2_req_val_d <= mmq1_req_val
    mmq3_req_val_d <= mmq2_req_val_q
    stq4_data_override_d <= (mmq3_req_val_q | stq3_icswx_val)
    req_l2_st_p_addr <= mux((mmq3_req_val_q == lit(0, width: 1)), stq_arb_stq3_p_addr, imq_arb_mmq_p_addr)
    req_l2_st_wimge <= mux((mmq3_req_val_q == lit(0, width: 1)), stq_arb_stq3_wimge, imq_arb_mmq_wimge)
    req_l2_st_usrDef <= mux((mmq3_req_val_q == lit(0, width: 1)), stq_arb_stq3_usrDef, imq_arb_mmq_usr_def)
    req_sel_byteEn_d <= (stq_arb_stq3_byteEn & (~mmq3_req_val_q).replicate(16))
    req_l2_st_ttype <= mux((mmq3_req_val_q == lit(0, width: 1)), stq_arb_stq3_ttype, imq_arb_mmq_ttype)
    req_l2_st_tid <= mux((mmq3_req_val_q == lit(0, width: 1)), stq_arb_stq3_tid, imq_arb_mmq_tid)
    req_l2_st_opSize <= (stq_arb_stq3_opSize & (~mmq3_req_val_q).replicate(3))
    req_sel_p_addr_d <= mux((req_l2_st_val == lit(1, width: 1)), req_l2_st_p_addr, unit_req_sel_p_addr)
    req_sel_wimge_d <= mux((req_l2_st_val == lit(1, width: 1)), req_l2_st_wimge, unit_req_sel_wimge)
    req_sel_usrDef_d <= mux((req_l2_st_val == lit(1, width: 1)), req_l2_st_usrDef, unit_req_sel_usrDef)
    req_sel_ttype_d <= mux((req_l2_st_val == lit(1, width: 1)), req_l2_st_ttype, unit_req_sel_ttype)
    req_sel_tid_d <= mux((req_l2_st_val == lit(1, width: 1)), req_l2_st_tid, unit_req_sel_tid)
    req_sel_opSize_d <= mux((req_l2_st_val == lit(1, width: 1)), req_l2_st_opSize, unit_req_sel_opSize)
    req_sel_cTag_d <= mux((req_l2_st_val == lit(1, width: 1)), stq_arb_stq3_cTag, unit_req_sel_cTag)
    lsq_l2credit_overrun <= (ld_cred_err_q | st_cred_err_q)
    arb_stq_cred_avail <= (st_type_credAvail & (~imq_arb_mmq_st_req_avail))
    arb_ldq_ldq_unit_sel <= queue_unit_sel_3_3
    arb_imq_iuq_unit_sel <= queue_unit_sel_2_2
    arb_imq_mmq_unit_sel <= (queue_unit_sel_1_1 | mmq3_req_val_q)
    lsq_l2_pwrToken <= ((req_l2_ld_pwrToken | stq_arb_stq3_req_val) | mmq3_req_val_q)
    lsq_l2_valid <= req_l2_val_q
    lsq_l2_tid <= req_sel_tid_q
    lsq_l2_p_addr <= req_sel_p_addr_q
    lsq_l2_wimge <= req_sel_wimge_q
    lsq_l2_usrDef <= req_sel_usrDef_q
    lsq_l2_byteEn <= req_sel_byteEn_q
    lsq_l2_ttype <= req_sel_ttype_q
    lsq_l2_opSize <= req_sel_opSize_q
    lsq_l2_coreTag <= req_sel_cTag_q
    lsq_l2_dataToken <= (stq_arb_stq3_req_val | mmq3_req_val_q)
    lsq_l2_st_data <= req_l2_st_data
    _siv_10 = cat(
      req_l2_ld_sent_reg_scout, req_sel_usrDef_reg_scout, req_sel_byteEn_reg_scout,
      req_sel_wimge_reg_scout, req_sel_p_addr_reg_scout, req_sel_ttype_reg_scout,
      req_sel_tid_reg_scout, req_sel_opSize_reg_scout, req_sel_cTag_reg_scout,
      unit_last_sel_reg_scout, load_cred_cnt_reg_scout, ld_cred_err_reg_scout,
      ld_st_noCred_flp_reg_scout, st_rej_hold_cred_reg_scout, ld_noCred_hold_reg_scout,
      ld_pop_rcvd_reg_scout, ld_cred_blk_cnt_reg_scout, store_cred_cnt_reg_scout,
      st_cred_err_reg_scout, spr_lsucr0_b2b_reg_scout, spr_xucr0_cred_reg_scout,
      spr_xucr0_cls_reg_scout, stq2_req_val_reg_scout, mmq2_req_val_reg_scout, mmq3_req_val_reg_scout,
      stq4_data_override_reg_scout, stq4_req_st_data_reg_scout, stq2_store_data_reg_scout
    )
    siv <= cat(_siv_10, scan_in)
    scan_out <= req_l2_val_reg_scout
    req_l2_val_reg_scin <= req_l2_ld_sent_reg_scout
    req_l2_ld_sent_reg_scin <= req_sel_usrDef_reg_scout[3]
    req_sel_usrDef_reg_scin <= cat(req_sel_usrDef_reg_scout[2..0], req_sel_byteEn_reg_scout[15])
    req_sel_byteEn_reg_scin <= cat(req_sel_byteEn_reg_scout[14..0], req_sel_wimge_reg_scout[4])
    req_sel_wimge_reg_scin <= cat(req_sel_wimge_reg_scout[3..0], req_sel_p_addr_reg_scout[41])
    req_sel_p_addr_reg_scin <= cat(req_sel_p_addr_reg_scout[40..0], req_sel_ttype_reg_scout[5])
    req_sel_ttype_reg_scin <= cat(req_sel_ttype_reg_scout[4..0], req_sel_tid_reg_scout[1])
    req_sel_tid_reg_scin <= cat(req_sel_tid_reg_scout[0], req_sel_opSize_reg_scout[2])
    req_sel_opSize_reg_scin <= cat(req_sel_opSize_reg_scout[1..0], req_sel_cTag_reg_scout[4])
    req_sel_cTag_reg_scin <= cat(req_sel_cTag_reg_scout[3..0], unit_last_sel_reg_scout[3])
    unit_last_sel_reg_scin <= cat(unit_last_sel_reg_scout[2..0], load_cred_cnt_reg_scout[4])
    load_cred_cnt_reg_scin <= cat(load_cred_cnt_reg_scout[3..0], ld_cred_err_reg_scout)
    ld_cred_err_reg_scin <= ld_st_noCred_flp_reg_scout
    ld_st_noCred_flp_reg_scin <= st_rej_hold_cred_reg_scout
    st_rej_hold_cred_reg_scin <= ld_noCred_hold_reg_scout
    ld_noCred_hold_reg_scin <= ld_pop_rcvd_reg_scout
    ld_pop_rcvd_reg_scin <= ld_cred_blk_cnt_reg_scout[3]
    ld_cred_blk_cnt_reg_scin <= cat(ld_cred_blk_cnt_reg_scout[2..0], store_cred_cnt_reg_scout[5])
    store_cred_cnt_reg_scin <= cat(store_cred_cnt_reg_scout[4..0], st_cred_err_reg_scout)
    st_cred_err_reg_scin <= spr_lsucr0_b2b_reg_scout
    spr_lsucr0_b2b_reg_scin <= spr_xucr0_cred_reg_scout
    spr_xucr0_cred_reg_scin <= spr_xucr0_cls_reg_scout
    spr_xucr0_cls_reg_scin <= stq2_req_val_reg_scout
    stq2_req_val_reg_scin <= mmq2_req_val_reg_scout
    mmq2_req_val_reg_scin <= mmq3_req_val_reg_scout
    mmq3_req_val_reg_scin <= stq4_data_override_reg_scout
    stq4_data_override_reg_scin <= stq4_req_st_data_reg_scout[26]
    stq4_req_st_data_reg_scin <= cat(stq4_req_st_data_reg_scout[25..0], stq2_store_data_reg_scout[127])
    stq2_store_data_reg_scin <= cat(stq2_store_data_reg_scout[126..0], scan_in)
    stq2_store_data_d_63_0 <= mux((ldq_arb_rel1_data_sel == lit(1, width: 1)), ldq_arb_rel1_data[63..0], stq_arb_stq1_store_data)
    stq2_store_data_d_127_64 <= ldq_arb_rel1_data[127..64]
    stq2_store_data_d <= cat(stq2_store_data_d_127_64, stq2_store_data_d_63_0)
    stq2_store_parity_0_0 <= reduce_xor(stq2_store_data_q[7..0])
    stq2_store_parity_1_1 <= reduce_xor(stq2_store_data_q[15..8])
    stq2_store_parity_2_2 <= reduce_xor(stq2_store_data_q[23..16])
    stq2_store_parity_3_3 <= reduce_xor(stq2_store_data_q[31..24])
    stq2_store_parity_4_4 <= reduce_xor(stq2_store_data_q[39..32])
    stq2_store_parity_5_5 <= reduce_xor(stq2_store_data_q[47..40])
    stq2_store_parity_6_6 <= reduce_xor(stq2_store_data_q[55..48])
    stq2_store_parity_7_7 <= reduce_xor(stq2_store_data_q[63..56])
    stq2_store_parity_8_8 <= reduce_xor(stq2_store_data_q[71..64])
    stq2_store_parity_9_9 <= reduce_xor(stq2_store_data_q[79..72])
    stq2_store_parity_10_10 <= reduce_xor(stq2_store_data_q[87..80])
    stq2_store_parity_11_11 <= reduce_xor(stq2_store_data_q[95..88])
    stq2_store_parity_12_12 <= reduce_xor(stq2_store_data_q[103..96])
    stq2_store_parity_13_13 <= reduce_xor(stq2_store_data_q[111..104])
    stq2_store_parity_14_14 <= reduce_xor(stq2_store_data_q[119..112])
    stq2_store_parity_15_15 <= reduce_xor(stq2_store_data_q[127..120])
    stq2_store_parity <= cat(
      stq2_store_parity_15_15, stq2_store_parity_14_14, stq2_store_parity_13_13,
      stq2_store_parity_12_12, stq2_store_parity_11_11, stq2_store_parity_10_10,
      stq2_store_parity_9_9, stq2_store_parity_8_8, stq2_store_parity_7_7, stq2_store_parity_6_6,
      stq2_store_parity_5_5, stq2_store_parity_4_4, stq2_store_parity_3_3, stq2_store_parity_2_2,
      stq2_store_parity_1_1, stq2_store_parity_0_0
    )
    unit_req_val_1_1 <= ((imq_arb_mmq_ld_req_avail & ld_type_credAvail) & (~req_l2_st_val))
    unit_req_val_2_2 <= ((imq_arb_iuq_ld_req_avail & ld_type_credAvail) & (~req_l2_st_val))
    unit_req_val_3_3 <= ((ldq_arb_ld_req_avail & ld_type_credAvail) & (~req_l2_st_val))
    unit_req_val <= cat(unit_req_val_3_3, unit_req_val_2_2, unit_req_val_1_1, lit(0, width: 1))
    _queue_unit_sel_0_0_11 = ((unit_last_sel_q[3] & (~reduce_or(cat(unit_req_val_2_2, unit_req_val_1_1)))) & lit(0, width: 1))
    _queue_unit_sel_0_0_12 = ((_queue_unit_sel_0_0_11 | ((unit_last_sel_q[2] & (~unit_req_val_1_1)) & lit(0, width: 1))) | (unit_last_sel_q[1] & lit(0, width: 1)))
    _queue_unit_sel_0_0_13 = ((unit_last_sel_q[0] & (~reduce_or(cat(unit_req_val_3_3, unit_req_val_2_2, unit_req_val_1_1)))) & lit(0, width: 1))
    queue_unit_sel_0_0 <= (_queue_unit_sel_0_0_12 | _queue_unit_sel_0_0_13)
    _queue_unit_sel_1_1_14 = (((unit_last_sel_q[3] & (~unit_req_val_2_2)) & unit_req_val_1_1) | (unit_last_sel_q[2] & unit_req_val_1_1))
    _queue_unit_sel_1_1_15 = (unit_last_sel_q[1] & (~reduce_or(cat(cat(unit_req_val_3_3, unit_req_val_2_2), lit(0, width: 1)))))
    _queue_unit_sel_1_1_16 = ((unit_last_sel_q[0] & (~reduce_or(cat(unit_req_val_3_3, unit_req_val_2_2)))) & unit_req_val_1_1)
    queue_unit_sel_1_1 <= ((_queue_unit_sel_1_1_14 | (_queue_unit_sel_1_1_15 & unit_req_val_1_1)) | _queue_unit_sel_1_1_16)
    _queue_unit_sel_2_2_17 = (unit_last_sel_q[2] & (~reduce_or(cat(unit_req_val_3_3, cat(unit_req_val_1_1, lit(0, width: 1))))))
    _queue_unit_sel_2_2_18 = ((unit_last_sel_q[1] & (~reduce_or(cat(unit_req_val_3_3, lit(0, width: 1))))) & unit_req_val_2_2)
    _queue_unit_sel_2_2_19 = (((unit_last_sel_q[3] & unit_req_val_2_2) | (_queue_unit_sel_2_2_17 & unit_req_val_2_2)) | _queue_unit_sel_2_2_18)
    queue_unit_sel_2_2 <= (_queue_unit_sel_2_2_19 | ((unit_last_sel_q[0] & (~unit_req_val_3_3)) & unit_req_val_2_2))
    _queue_unit_sel_3_3_20 = ((unit_last_sel_q[3] & (~reduce_or(cat(unit_req_val_2_2, unit_req_val_1_1, lit(0, width: 1))))) & unit_req_val_3_3)
    _queue_unit_sel_3_3_21 = ((unit_last_sel_q[2] & (~reduce_or(cat(unit_req_val_1_1, lit(0, width: 1))))) & unit_req_val_3_3)
    _queue_unit_sel_3_3_22 = ((_queue_unit_sel_3_3_20 | _queue_unit_sel_3_3_21) | ((unit_last_sel_q[1] & (~lit(0, width: 1))) & unit_req_val_3_3))
    queue_unit_sel_3_3 <= (_queue_unit_sel_3_3_22 | (unit_last_sel_q[0] & unit_req_val_3_3))
    queue_unit_sel <= cat(queue_unit_sel_3_3, queue_unit_sel_2_2, queue_unit_sel_1_1, queue_unit_sel_0_0)
    stq4_req_st_data_d_7_0 <= ctl_lsq_stq3_icswx_data[7..0]
    stq4_req_st_data_d_23_8 <= mux((mmq3_req_val_q == lit(1, width: 1)), imq_arb_mmq_st_data, ctl_lsq_stq3_icswx_data[23..8])
    stq4_req_st_data_d_26_24 <= ctl_lsq_stq3_icswx_data[26..24]
    stq4_req_st_data_d <= cat(stq4_req_st_data_d_26_24, stq4_req_st_data_d_23_8, stq4_req_st_data_d_7_0)
    req_l2_st_data_71_0 <= dat_lsq_stq4_128data[71..0]
    req_l2_st_data_95_72 <= mux((stq4_data_override_q == lit(0, width: 1)), dat_lsq_stq4_128data[95..72], stq4_req_st_data_q[23..0])
    req_l2_st_data_117_96 <= dat_lsq_stq4_128data[117..96]
    req_l2_st_data_124_118 <= (dat_lsq_stq4_128data[124..118] & (~stq4_data_override_q).replicate(7))
    req_l2_st_data_127_125 <= mux((stq4_data_override_q == lit(0, width: 1)), dat_lsq_stq4_128data[127..125], stq4_req_st_data_q[26..24])
    req_l2_st_data <= cat(
      req_l2_st_data_127_125, req_l2_st_data_124_118, req_l2_st_data_117_96, req_l2_st_data_95_72,
      req_l2_st_data_71_0
    )
    sov <= cat(
      req_l2_val_reg_scout, req_l2_ld_sent_reg_scout, req_sel_usrDef_reg_scout,
      req_sel_byteEn_reg_scout, req_sel_wimge_reg_scout, req_sel_p_addr_reg_scout,
      req_sel_ttype_reg_scout, req_sel_tid_reg_scout, req_sel_opSize_reg_scout,
      req_sel_cTag_reg_scout, unit_last_sel_reg_scout, load_cred_cnt_reg_scout, ld_cred_err_reg_scout,
      ld_st_noCred_flp_reg_scout, st_rej_hold_cred_reg_scout, ld_noCred_hold_reg_scout,
      ld_pop_rcvd_reg_scout, ld_cred_blk_cnt_reg_scout, store_cred_cnt_reg_scout,
      st_cred_err_reg_scout, spr_lsucr0_b2b_reg_scout, spr_xucr0_cred_reg_scout,
      spr_xucr0_cls_reg_scout, stq2_req_val_reg_scout, mmq2_req_val_reg_scout, mmq3_req_val_reg_scout,
      stq4_data_override_reg_scout, stq4_req_st_data_reg_scout, stq2_store_data_reg_scout
    )
  end
end
