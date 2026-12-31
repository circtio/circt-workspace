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
# //********************************************************************
# //*
# //* TITLE: IU Microcode
# //*
# //* NAME: iuq_uc.v
# //*
# //*********************************************************************

# dev/verilog/work/iuq_uc.v:42 (fixed configuration)
class IuqUc < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_uc"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :pc_iu_func_sl_thold_2
  input :pc_iu_sg_2
  input :tc_ac_ccflush_dc
  input :clkoff_b
  input :act_dis
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :scan_in
  output :scan_out
  output :iu_pc_err_ucode_illegal
  input :xu_iu_ucode_xer_val
  input :xu_iu_ucode_xer, width: 7
  input :iu_flush
  input :br_iu_redirect
  input :cp_flush_into_uc
  input :cp_uc_np1_flush
  input :cp_uc_flush_ifar, width: 19
  input :cp_uc_credit_free
  input :cp_flush
  output :uc_ic_hold
  output :uc_iu4_flush
  output :uc_iu4_flush_ifar, width: 20
  input :ic_bp_iu2_val, width: 4
  input :ic_bp_iu2_ifar, width: 20
  input :ic_bp_iu2_2ucode
  input :ic_bp_iu2_2ucode_type
  input :ic_bp_iu2_error
  input :ic_bp_iu2_flush
  input :ic_bp_iu3_flush
  input :ic_bp_iu3_ecc_err
  input :ic_bp_iu2_0_instr, width: 34
  input :ic_bp_iu2_1_instr, width: 34
  input :ic_bp_iu2_2_instr, width: 34
  input :ic_bp_iu2_3_instr, width: 34
  input :bp_ib_iu3_val, width: 4
  input :ib_uc_rdy
  output :uc_ib_iu3_invalid, width: 4
  output :uc_ib_iu3_flush_all
  output :uc_ib_val, width: 2
  output :uc_ib_done
  output :uc_ib_instr0, width: 32
  output :uc_ib_instr1, width: 32
  output :uc_ib_ifar0, width: 20
  output :uc_ib_ifar1, width: 20
  output :uc_ib_ext0, width: 4
  output :uc_ib_ext1, width: 4

  wire :get_address_pt, width: 78
  wire :force_ep
  wire :fxm_type
  wire :late_end
  wire :start_addr, width: 10
  wire :uc_legal
  wire :xer_type
  wire :iu3_val_d, width: 4
  wire :iu3_ifar_d, width: 20
  wire :iu3_2ucode_d
  wire :iu3_2ucode_type_d
  wire :iu3_0_instr_d, width: 34
  wire :iu3_1_instr_d, width: 34
  wire :iu3_2_instr_d, width: 34
  wire :iu3_3_instr_d, width: 34
  wire :iu3_val_l2, width: 4
  wire :iu3_ifar_l2, width: 20
  wire :iu3_2ucode_l2
  wire :iu3_2ucode_type_l2
  wire :iu3_0_instr_l2, width: 34
  wire :iu3_1_instr_l2, width: 34
  wire :iu3_2_instr_l2, width: 34
  wire :iu3_3_instr_l2, width: 34
  wire :iu_pc_err_ucode_illegal_d
  wire :iu_pc_err_ucode_illegal_l2
  wire :cp_flush_d
  wire :cp_flush_l2
  wire :br_iu_redirect_d
  wire :br_iu_redirect_l2
  wire :advance_buffers_d
  wire :advance_buffers_l2
  wire :romvalid_d
  wire :romvalid_l2
  wire :iu_flush_d
  wire :iu_flush_l2
  wire :br_hold_d
  wire :br_hold_l2
  wire :flush_into_uc_d
  wire :flush_into_uc_l2
  wire :np1_flush_d
  wire :np1_flush_l2
  wire :flush_ifar_d, width: 19
  wire :flush_ifar_l2, width: 19
  wire :iu4_valid_d, width: 2
  wire :iu4_ifar_d, width: 20
  wire :iu4_ext0_d, width: 4
  wire :iu4_ext1_d, width: 4
  wire :iu4_done_d
  wire :iu4_valid_l2, width: 2
  wire :iu4_ifar_l2, width: 20
  wire :iu4_instr0_l2, width: 32
  wire :iu4_instr1_l2, width: 32
  wire :iu4_ext0_l2, width: 4
  wire :iu4_ext1_l2, width: 4
  wire :iu4_done_l2
  wire :iu4_ov_valid_d, width: 2
  wire :iu4_ov_ifar_d, width: 20
  wire :iu4_ov_instr0_d, width: 32
  wire :iu4_ov_instr1_d, width: 32
  wire :iu4_ov_ext0_d, width: 4
  wire :iu4_ov_ext1_d, width: 4
  wire :iu4_ov_done_d
  wire :iu4_ov_valid_l2, width: 2
  wire :iu4_ov_ifar_l2, width: 20
  wire :iu4_ov_instr0_l2, width: 32
  wire :iu4_ov_instr1_l2, width: 32
  wire :iu4_ov_ext0_l2, width: 4
  wire :iu4_ov_ext1_l2, width: 4
  wire :iu4_ov_done_l2
  wire :uc_val
  wire :uc_end
  wire :cplbuffer_full
  wire :clear_ill_flush_2ucode
  wire :next_valid
  wire :next_instr, width: 32
  wire :iu2_flush
  wire :flush_next
  wire :flush_next_control
  wire :flush_current
  wire :uc_iu4_flush_int
  wire :uc_default_act
  wire :uc_stall
  wire :new_command
  wire :msr_64bit
  wire :early_end
  wire :new_cond
  wire :rom_ra, width: 9
  wire :ucode_ifar, width: 20
  wire :ucode_instr_even, width: 32
  wire :ucode_instr_odd, width: 32
  wire :ucode_ext_even, width: 4
  wire :ucode_ext_odd, width: 4
  wire :ucode_valid, width: 2
  wire :rom_act
  wire :rom_addr_even, width: 10
  wire :rom_addr_odd, width: 10
  wire :iu4_stall
  wire :data_valid
  wire :rom_data_even, width: 72
  wire :rom_data_odd, width: 72
  wire :rom_data_even_late_d, width: 32
  wire :rom_data_even_late_l2, width: 32
  wire :rom_data_odd_late_d, width: 32
  wire :rom_data_odd_late_l2, width: 32
  wire :ra_valid
  wire :iu4_stage_act
  wire :iu4_ov_stage_act
  wire :iu4_ifar_out, width: 20
  wire :pc_iu_func_sl_thold_1
  wire :pc_iu_func_sl_thold_0
  wire :pc_iu_func_sl_thold_0_b
  wire :pc_iu_sg_1
  wire :pc_iu_sg_0
  wire :force_t
  wire :xu_iu_flush
  wire :siv, width: 384
  wire :sov, width: 384
  wire :tidn
  wire :tiup
  wire :iuq_uc_buffer0_scan_in
  wire :iuq_uc_buffer0_scan_out
  wire :uc_control_scan_in
  wire :uc_control_scan_out
  wire :uc_control_start_addr, width: 9
  wire :uc_control_rom_data_even, width: 40
  wire :uc_control_rom_data_odd, width: 40
  wire :uc_rom_even_scan_in
  wire :uc_rom_even_scan_out
  wire :uc_rom_odd_scan_in
  wire :uc_rom_odd_scan_out
  wire :iu3_val_latch_scin, width: 4
  wire :iu3_val_latch_scout, width: 4
  wire :iu3_ifar_latch_act
  wire :iu3_ifar_latch_scin, width: 20
  wire :iu3_ifar_latch_scout, width: 20
  wire :iu3_2ucode_latch_scin
  wire :iu3_2ucode_latch_scout
  wire :iu3_2ucode_type_latch_scin
  wire :iu3_2ucode_type_latch_scout
  wire :iu3_instr_latch_act
  wire :iu3_instr_latch_scin, width: 136
  wire :iu3_instr_latch_din, width: 136
  wire :iu3_instr_latch_scout, width: 136
  wire :iu3_instr_latch_dout, width: 136
  wire :iu_pc_err_ucode_illegal_latch_scin
  wire :iu_pc_err_ucode_illegal_latch_scout
  wire :iu_flush_latch_scin
  wire :iu_flush_latch_scout
  wire :br_hold_latch_scin
  wire :br_hold_latch_scout
  wire :flush_into_uc_latch_scin
  wire :flush_into_uc_latch_scout
  wire :np1_flush_latch_scin
  wire :np1_flush_latch_scout
  wire :flush_ifar_latch_scin, width: 19
  wire :flush_ifar_latch_scout, width: 19
  wire :cp_flush_latch_scin
  wire :cp_flush_latch_scout
  wire :br_iu_redirect_latch_scin
  wire :br_iu_redirect_latch_scout
  wire :advance_buffers_latch_scin
  wire :advance_buffers_latch_scout
  wire :romvalid_latch_scin
  wire :romvalid_latch_scout
  wire :rom_data_even_late_latch_scin, width: 32
  wire :rom_data_even_late_latch_scout, width: 32
  wire :rom_data_odd_late_latch_scin, width: 32
  wire :rom_data_odd_late_latch_scout, width: 32
  wire :iu4_valid_latch_scin, width: 2
  wire :iu4_valid_latch_scout, width: 2
  wire :iu4_ifar_latch_scin, width: 20
  wire :iu4_ifar_latch_scout, width: 20
  wire :iu4_ext0_latch_scin, width: 4
  wire :iu4_ext0_latch_scout, width: 4
  wire :iu4_ext1_latch_scin, width: 4
  wire :iu4_ext1_latch_scout, width: 4
  wire :iu4_done_latch_scin
  wire :iu4_done_latch_scout
  wire :iu4_ov_valid_latch_scin, width: 2
  wire :iu4_ov_valid_latch_scout, width: 2
  wire :iu4_ov_ifar_latch_scin, width: 20
  wire :iu4_ov_ifar_latch_scout, width: 20
  wire :iu4_ov_instr0_latch_scin, width: 32
  wire :iu4_ov_instr0_latch_scout, width: 32
  wire :iu4_ov_instr1_latch_scin, width: 32
  wire :iu4_ov_instr1_latch_scout, width: 32
  wire :u4_ov_ext0_latch_scin, width: 4
  wire :u4_ov_ext0_latch_scout, width: 4
  wire :iu4_ov_ext1_latch_scin, width: 4
  wire :iu4_ov_ext1_latch_scout, width: 4
  wire :iu4_ov_done_latch_scin
  wire :iu4_ov_done_latch_scout
  wire :perv_2to1_reg_din, width: 2
  wire :perv_2to1_reg_q, width: 2
  wire :perv_1to0_reg_din, width: 2
  wire :perv_1to0_reg_q, width: 2
  wire :get_address_pt_0_0
  wire :get_address_pt_1_1
  wire :get_address_pt_2_2
  wire :get_address_pt_3_3
  wire :get_address_pt_4_4
  wire :get_address_pt_5_5
  wire :get_address_pt_6_6
  wire :get_address_pt_7_7
  wire :get_address_pt_8_8
  wire :get_address_pt_9_9
  wire :get_address_pt_10_10
  wire :get_address_pt_11_11
  wire :get_address_pt_12_12
  wire :get_address_pt_13_13
  wire :get_address_pt_14_14
  wire :get_address_pt_15_15
  wire :get_address_pt_16_16
  wire :get_address_pt_17_17
  wire :get_address_pt_18_18
  wire :get_address_pt_19_19
  wire :get_address_pt_20_20
  wire :get_address_pt_21_21
  wire :get_address_pt_22_22
  wire :get_address_pt_23_23
  wire :get_address_pt_24_24
  wire :get_address_pt_25_25
  wire :get_address_pt_26_26
  wire :get_address_pt_27_27
  wire :get_address_pt_28_28
  wire :get_address_pt_29_29
  wire :get_address_pt_30_30
  wire :get_address_pt_31_31
  wire :get_address_pt_32_32
  wire :get_address_pt_33_33
  wire :get_address_pt_34_34
  wire :get_address_pt_35_35
  wire :get_address_pt_36_36
  wire :get_address_pt_37_37
  wire :get_address_pt_38_38
  wire :get_address_pt_39_39
  wire :get_address_pt_40_40
  wire :get_address_pt_41_41
  wire :get_address_pt_42_42
  wire :get_address_pt_43_43
  wire :get_address_pt_44_44
  wire :get_address_pt_45_45
  wire :get_address_pt_46_46
  wire :get_address_pt_47_47
  wire :get_address_pt_48_48
  wire :get_address_pt_49_49
  wire :get_address_pt_50_50
  wire :get_address_pt_51_51
  wire :get_address_pt_52_52
  wire :get_address_pt_53_53
  wire :get_address_pt_54_54
  wire :get_address_pt_55_55
  wire :get_address_pt_56_56
  wire :get_address_pt_57_57
  wire :get_address_pt_58_58
  wire :get_address_pt_59_59
  wire :get_address_pt_60_60
  wire :get_address_pt_61_61
  wire :get_address_pt_62_62
  wire :get_address_pt_63_63
  wire :get_address_pt_64_64
  wire :get_address_pt_65_65
  wire :get_address_pt_66_66
  wire :get_address_pt_67_67
  wire :get_address_pt_68_68
  wire :get_address_pt_69_69
  wire :get_address_pt_70_70
  wire :get_address_pt_71_71
  wire :get_address_pt_72_72
  wire :get_address_pt_73_73
  wire :get_address_pt_74_74
  wire :get_address_pt_75_75
  wire :get_address_pt_76_76
  wire :get_address_pt_77_77
  wire :start_addr_3_3
  wire :start_addr_4_4
  wire :start_addr_5_5
  wire :start_addr_6_6
  wire :start_addr_7_7
  wire :start_addr_8_8
  wire :start_addr_9_9
  wire :iu4_valid_d_0_0
  wire :iu4_valid_d_1_1
  wire :iu4_ov_valid_d_0_0
  wire :iu4_ov_valid_d_1_1

  instance :iuq_uc_buffer0, IuqUcBuffer
  port :vdd => [:iuq_uc_buffer0, :vdd]
  port :gnd => [:iuq_uc_buffer0, :gnd]
  port :clk => [:iuq_uc_buffer0, :clk]
  port :rst => [:iuq_uc_buffer0, :rst]
  port :pc_iu_func_sl_thold_0_b => [:iuq_uc_buffer0, :pc_iu_func_sl_thold_0_b]
  port :pc_iu_sg_0 => [:iuq_uc_buffer0, :pc_iu_sg_0]
  port :force_t => [:iuq_uc_buffer0, :force_t]
  port :d_mode => [:iuq_uc_buffer0, :d_mode]
  port :delay_lclkr => [:iuq_uc_buffer0, :delay_lclkr]
  port :mpw1_b => [:iuq_uc_buffer0, :mpw1_b]
  port :mpw2_b => [:iuq_uc_buffer0, :mpw2_b]
  port :iuq_uc_buffer0_scan_in => [:iuq_uc_buffer0, :scan_in]
  port [:iuq_uc_buffer0, :scan_out] => :iuq_uc_buffer0_scan_out
  port :iu3_val_l2 => [:iuq_uc_buffer0, :iu3_val_l2]
  port :iu3_ifar_l2 => [:iuq_uc_buffer0, :iu3_ifar_l2]
  port :iu3_2ucode_l2 => [:iuq_uc_buffer0, :iu3_2ucode_l2]
  port :iu3_0_instr_l2 => [:iuq_uc_buffer0, :iu3_0_instr_l2]
  port :iu3_1_instr_l2 => [:iuq_uc_buffer0, :iu3_1_instr_l2]
  port :iu3_2_instr_l2 => [:iuq_uc_buffer0, :iu3_2_instr_l2]
  port :iu3_3_instr_l2 => [:iuq_uc_buffer0, :iu3_3_instr_l2]
  port :ic_bp_iu2_flush => [:iuq_uc_buffer0, :ic_bp_iu2_flush]
  port :ic_bp_iu3_flush => [:iuq_uc_buffer0, :ic_bp_iu3_flush]
  port :ic_bp_iu3_ecc_err => [:iuq_uc_buffer0, :ic_bp_iu3_ecc_err]
  port :bp_ib_iu3_val => [:iuq_uc_buffer0, :bp_ib_iu3_val]
  port [:iuq_uc_buffer0, :uc_ib_iu3_invalid] => :uc_ib_iu3_invalid
  port [:iuq_uc_buffer0, :uc_ib_iu3_flush_all] => :uc_ib_iu3_flush_all
  port [:iuq_uc_buffer0, :uc_ic_hold] => :uc_ic_hold
  port [:iuq_uc_buffer0, :uc_iu4_flush] => :uc_iu4_flush_int
  port [:iuq_uc_buffer0, :uc_iu4_flush_ifar] => :uc_iu4_flush_ifar
  port :xu_iu_flush => [:iuq_uc_buffer0, :xu_iu_flush]
  port :uc_val => [:iuq_uc_buffer0, :uc_val]
  port :advance_buffers_l2 => [:iuq_uc_buffer0, :advance_buffers]
  port :br_hold_l2 => [:iuq_uc_buffer0, :br_hold_l2]
  port :cplbuffer_full => [:iuq_uc_buffer0, :cplbuffer_full]
  port :clear_ill_flush_2ucode => [:iuq_uc_buffer0, :clear_ill_flush_2ucode]
  port [:iuq_uc_buffer0, :next_valid] => :next_valid
  port [:iuq_uc_buffer0, :next_instr] => :next_instr
  port [:iuq_uc_buffer0, :iu2_flush] => :iu2_flush
  port [:iuq_uc_buffer0, :flush_next] => :flush_next
  port [:iuq_uc_buffer0, :flush_current] => :flush_current

  instance :err_ucode_illegal, TriDirectErrRpt
  port :vdd => [:err_ucode_illegal, :vd]
  port :gnd => [:err_ucode_illegal, :gd]
  port :iu_pc_err_ucode_illegal_l2 => [:err_ucode_illegal, :err_in]
  port [:err_ucode_illegal, :err_out] => :iu_pc_err_ucode_illegal

  instance :uc_control, IuqUcControl
  port :vdd => [:uc_control, :vdd]
  port :gnd => [:uc_control, :gnd]
  port :clk => [:uc_control, :clk]
  port :rst => [:uc_control, :rst]
  port :pc_iu_func_sl_thold_0_b => [:uc_control, :pc_iu_func_sl_thold_0_b]
  port :pc_iu_sg_0 => [:uc_control, :pc_iu_sg_0]
  port :force_t => [:uc_control, :force_t]
  port :d_mode => [:uc_control, :d_mode]
  port :delay_lclkr => [:uc_control, :delay_lclkr]
  port :mpw1_b => [:uc_control, :mpw1_b]
  port :mpw2_b => [:uc_control, :mpw2_b]
  port :uc_control_scan_in => [:uc_control, :scan_in]
  port [:uc_control, :scan_out] => :uc_control_scan_out
  port :xu_iu_ucode_xer_val => [:uc_control, :xu_iu_ucode_xer_val]
  port :xu_iu_ucode_xer => [:uc_control, :xu_iu_ucode_xer]
  port :br_hold_l2 => [:uc_control, :br_hold]
  port :flush_next_control => [:uc_control, :flush_next]
  port :flush_current => [:uc_control, :flush]
  port :flush_into_uc_l2 => [:uc_control, :flush_into_uc]
  port :np1_flush_l2 => [:uc_control, :np1_flush]
  port :flush_ifar_l2 => [:uc_control, :flush_ifar]
  port :cp_uc_credit_free => [:uc_control, :cp_uc_credit_free]
  port :cp_flush_l2 => [:uc_control, :cp_flush]
  port :uc_default_act => [:uc_control, :uc_default_act]
  port :next_valid => [:uc_control, :next_valid]
  port :new_command => [:uc_control, :new_command]
  port :next_instr => [:uc_control, :new_instr]
  port :uc_control_start_addr => [:uc_control, :start_addr]
  port :xer_type => [:uc_control, :xer_type]
  port :early_end => [:uc_control, :early_end]
  port :force_ep => [:uc_control, :force_ep]
  port :fxm_type => [:uc_control, :fxm_type]
  port :new_cond => [:uc_control, :new_cond]
  port [:uc_control, :ra_valid] => :ra_valid
  port [:uc_control, :rom_ra] => :rom_ra
  port [:uc_control, :rom_act] => :rom_act
  port :data_valid => [:uc_control, :data_valid]
  port :uc_control_rom_data_even => [:uc_control, :rom_data_even]
  port :uc_control_rom_data_odd => [:uc_control, :rom_data_odd]
  port :rom_data_even_late_l2 => [:uc_control, :rom_data_even_late]
  port :rom_data_odd_late_l2 => [:uc_control, :rom_data_odd_late]
  port [:uc_control, :uc_val] => :uc_val
  port [:uc_control, :uc_end] => :uc_end
  port [:uc_control, :cplbuffer_full] => :cplbuffer_full
  port [:uc_control, :ucode_valid] => :ucode_valid
  port [:uc_control, :ucode_ifar_even] => :ucode_ifar
  port [:uc_control, :ucode_instr_even] => :ucode_instr_even
  port [:uc_control, :ucode_instr_odd] => :ucode_instr_odd
  port [:uc_control, :ucode_ext_even] => :ucode_ext_even
  port [:uc_control, :ucode_ext_odd] => :ucode_ext_odd

  instance :uc_rom_even, IuqUcRomEven
  port :vdd => [:uc_rom_even, :vdd]
  port :gnd => [:uc_rom_even, :gnd]
  port :clk => [:uc_rom_even, :clk]
  port :rst => [:uc_rom_even, :rst]
  port :pc_iu_func_sl_thold_0_b => [:uc_rom_even, :pc_iu_func_sl_thold_0_b]
  port :pc_iu_sg_0 => [:uc_rom_even, :pc_iu_sg_0]
  port :force_t => [:uc_rom_even, :force_t]
  port :d_mode => [:uc_rom_even, :d_mode]
  port :delay_lclkr => [:uc_rom_even, :delay_lclkr]
  port :mpw1_b => [:uc_rom_even, :mpw1_b]
  port :mpw2_b => [:uc_rom_even, :mpw2_b]
  port :uc_rom_even_scan_in => [:uc_rom_even, :scan_in]
  port [:uc_rom_even, :scan_out] => :uc_rom_even_scan_out
  port :rom_act => [:uc_rom_even, :rom_act]
  port :rom_addr_even => [:uc_rom_even, :rom_addr]
  port [:uc_rom_even, :rom_data] => :rom_data_even

  instance :uc_rom_odd, IuqUcRomOdd
  port :vdd => [:uc_rom_odd, :vdd]
  port :gnd => [:uc_rom_odd, :gnd]
  port :clk => [:uc_rom_odd, :clk]
  port :rst => [:uc_rom_odd, :rst]
  port :pc_iu_func_sl_thold_0_b => [:uc_rom_odd, :pc_iu_func_sl_thold_0_b]
  port :pc_iu_sg_0 => [:uc_rom_odd, :pc_iu_sg_0]
  port :force_t => [:uc_rom_odd, :force_t]
  port :d_mode => [:uc_rom_odd, :d_mode]
  port :delay_lclkr => [:uc_rom_odd, :delay_lclkr]
  port :mpw1_b => [:uc_rom_odd, :mpw1_b]
  port :mpw2_b => [:uc_rom_odd, :mpw2_b]
  port :uc_rom_odd_scan_in => [:uc_rom_odd, :scan_in]
  port [:uc_rom_odd, :scan_out] => :uc_rom_odd_scan_out
  port :rom_act => [:uc_rom_odd, :rom_act]
  port :rom_addr_odd => [:uc_rom_odd, :rom_addr]
  port [:uc_rom_odd, :rom_data] => :rom_data_odd

  instance :iu3_val_latch, TriRlmregP14
  port :vdd => [:iu3_val_latch, :vd]
  port :gnd => [:iu3_val_latch, :gd]
  port :clk => [:iu3_val_latch, :clk]
  port :rst => [:iu3_val_latch, :rst]
  port :tiup => [:iu3_val_latch, :act]
  port :force_t => [:iu3_val_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_val_latch, :thold_b]
  port :d_mode => [:iu3_val_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu3_val_latch, :sg]
  port :delay_lclkr => [:iu3_val_latch, :delay_lclkr]
  port :mpw1_b => [:iu3_val_latch, :mpw1_b]
  port :mpw2_b => [:iu3_val_latch, :mpw2_b]
  port :iu3_val_latch_scin => [:iu3_val_latch, :scin]
  port :iu3_val_d => [:iu3_val_latch, :din]
  port [:iu3_val_latch, :scout] => :iu3_val_latch_scout
  port [:iu3_val_latch, :dout] => :iu3_val_l2

  instance :iu3_ifar_latch, TriRlmregP121
  port :vdd => [:iu3_ifar_latch, :vd]
  port :gnd => [:iu3_ifar_latch, :gd]
  port :clk => [:iu3_ifar_latch, :clk]
  port :rst => [:iu3_ifar_latch, :rst]
  port :iu3_ifar_latch_act => [:iu3_ifar_latch, :act]
  port :force_t => [:iu3_ifar_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_ifar_latch, :thold_b]
  port :d_mode => [:iu3_ifar_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu3_ifar_latch, :sg]
  port :delay_lclkr => [:iu3_ifar_latch, :delay_lclkr]
  port :mpw1_b => [:iu3_ifar_latch, :mpw1_b]
  port :mpw2_b => [:iu3_ifar_latch, :mpw2_b]
  port :iu3_ifar_latch_scin => [:iu3_ifar_latch, :scin]
  port :iu3_ifar_d => [:iu3_ifar_latch, :din]
  port [:iu3_ifar_latch, :scout] => :iu3_ifar_latch_scout
  port [:iu3_ifar_latch, :dout] => :iu3_ifar_l2

  instance :iu3_2ucode_latch, TriRlmlatchP76
  port :vdd => [:iu3_2ucode_latch, :vd]
  port :gnd => [:iu3_2ucode_latch, :gd]
  port :clk => [:iu3_2ucode_latch, :clk]
  port :rst => [:iu3_2ucode_latch, :rst]
  port :tiup => [:iu3_2ucode_latch, :act]
  port :force_t => [:iu3_2ucode_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_2ucode_latch, :thold_b]
  port :d_mode => [:iu3_2ucode_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu3_2ucode_latch, :sg]
  port :delay_lclkr => [:iu3_2ucode_latch, :delay_lclkr]
  port :mpw1_b => [:iu3_2ucode_latch, :mpw1_b]
  port :mpw2_b => [:iu3_2ucode_latch, :mpw2_b]
  port :iu3_2ucode_latch_scin => [:iu3_2ucode_latch, :scin]
  port :iu3_2ucode_d => [:iu3_2ucode_latch, :din]
  port [:iu3_2ucode_latch, :scout] => :iu3_2ucode_latch_scout
  port [:iu3_2ucode_latch, :dout] => :iu3_2ucode_l2

  instance :iu3_2ucode_type_latch, TriRlmlatchP76
  port :vdd => [:iu3_2ucode_type_latch, :vd]
  port :gnd => [:iu3_2ucode_type_latch, :gd]
  port :clk => [:iu3_2ucode_type_latch, :clk]
  port :rst => [:iu3_2ucode_type_latch, :rst]
  port :tiup => [:iu3_2ucode_type_latch, :act]
  port :force_t => [:iu3_2ucode_type_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_2ucode_type_latch, :thold_b]
  port :d_mode => [:iu3_2ucode_type_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu3_2ucode_type_latch, :sg]
  port :delay_lclkr => [:iu3_2ucode_type_latch, :delay_lclkr]
  port :mpw1_b => [:iu3_2ucode_type_latch, :mpw1_b]
  port :mpw2_b => [:iu3_2ucode_type_latch, :mpw2_b]
  port :iu3_2ucode_type_latch_scin => [:iu3_2ucode_type_latch, :scin]
  port :iu3_2ucode_type_d => [:iu3_2ucode_type_latch, :din]
  port [:iu3_2ucode_type_latch, :scout] => :iu3_2ucode_type_latch_scout
  port [:iu3_2ucode_type_latch, :dout] => :iu3_2ucode_type_l2

  instance :iu3_instr_latch, TriRlmregP122
  port :vdd => [:iu3_instr_latch, :vd]
  port :gnd => [:iu3_instr_latch, :gd]
  port :clk => [:iu3_instr_latch, :clk]
  port :rst => [:iu3_instr_latch, :rst]
  port :iu3_instr_latch_act => [:iu3_instr_latch, :act]
  port :force_t => [:iu3_instr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu3_instr_latch, :thold_b]
  port :d_mode => [:iu3_instr_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu3_instr_latch, :sg]
  port :delay_lclkr => [:iu3_instr_latch, :delay_lclkr]
  port :mpw1_b => [:iu3_instr_latch, :mpw1_b]
  port :mpw2_b => [:iu3_instr_latch, :mpw2_b]
  port :iu3_instr_latch_scin => [:iu3_instr_latch, :scin]
  port :iu3_instr_latch_din => [:iu3_instr_latch, :din]
  port [:iu3_instr_latch, :scout] => :iu3_instr_latch_scout
  port [:iu3_instr_latch, :dout] => :iu3_instr_latch_dout

  instance :iu_pc_err_ucode_illegal_latch, TriRlmlatchP76
  port :vdd => [:iu_pc_err_ucode_illegal_latch, :vd]
  port :gnd => [:iu_pc_err_ucode_illegal_latch, :gd]
  port :clk => [:iu_pc_err_ucode_illegal_latch, :clk]
  port :rst => [:iu_pc_err_ucode_illegal_latch, :rst]
  port :tiup => [:iu_pc_err_ucode_illegal_latch, :act]
  port :force_t => [:iu_pc_err_ucode_illegal_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu_pc_err_ucode_illegal_latch, :thold_b]
  port :d_mode => [:iu_pc_err_ucode_illegal_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu_pc_err_ucode_illegal_latch, :sg]
  port :delay_lclkr => [:iu_pc_err_ucode_illegal_latch, :delay_lclkr]
  port :mpw1_b => [:iu_pc_err_ucode_illegal_latch, :mpw1_b]
  port :mpw2_b => [:iu_pc_err_ucode_illegal_latch, :mpw2_b]
  port :iu_pc_err_ucode_illegal_latch_scin => [:iu_pc_err_ucode_illegal_latch, :scin]
  port :iu_pc_err_ucode_illegal_d => [:iu_pc_err_ucode_illegal_latch, :din]
  port [:iu_pc_err_ucode_illegal_latch, :scout] => :iu_pc_err_ucode_illegal_latch_scout
  port [:iu_pc_err_ucode_illegal_latch, :dout] => :iu_pc_err_ucode_illegal_l2

  instance :iu_flush_latch, TriRlmlatchP76
  port :vdd => [:iu_flush_latch, :vd]
  port :gnd => [:iu_flush_latch, :gd]
  port :clk => [:iu_flush_latch, :clk]
  port :rst => [:iu_flush_latch, :rst]
  port :tiup => [:iu_flush_latch, :act]
  port :force_t => [:iu_flush_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu_flush_latch, :thold_b]
  port :d_mode => [:iu_flush_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu_flush_latch, :sg]
  port :delay_lclkr => [:iu_flush_latch, :delay_lclkr]
  port :mpw1_b => [:iu_flush_latch, :mpw1_b]
  port :mpw2_b => [:iu_flush_latch, :mpw2_b]
  port :iu_flush_latch_scin => [:iu_flush_latch, :scin]
  port :iu_flush_d => [:iu_flush_latch, :din]
  port [:iu_flush_latch, :scout] => :iu_flush_latch_scout
  port [:iu_flush_latch, :dout] => :iu_flush_l2

  instance :br_hold_latch, TriRlmlatchP
  port :vdd => [:br_hold_latch, :vd]
  port :gnd => [:br_hold_latch, :gd]
  port :clk => [:br_hold_latch, :clk]
  port :rst => [:br_hold_latch, :rst]
  port :tiup => [:br_hold_latch, :act]
  port :force_t => [:br_hold_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:br_hold_latch, :thold_b]
  port :d_mode => [:br_hold_latch, :d_mode]
  port :pc_iu_sg_0 => [:br_hold_latch, :sg]
  port :delay_lclkr => [:br_hold_latch, :delay_lclkr]
  port :mpw1_b => [:br_hold_latch, :mpw1_b]
  port :mpw2_b => [:br_hold_latch, :mpw2_b]
  port :br_hold_latch_scin => [:br_hold_latch, :scin]
  port :br_hold_d => [:br_hold_latch, :din]
  port [:br_hold_latch, :scout] => :br_hold_latch_scout
  port [:br_hold_latch, :dout] => :br_hold_l2

  instance :flush_into_uc_latch, TriRlmlatchP
  port :vdd => [:flush_into_uc_latch, :vd]
  port :gnd => [:flush_into_uc_latch, :gd]
  port :clk => [:flush_into_uc_latch, :clk]
  port :rst => [:flush_into_uc_latch, :rst]
  port :tiup => [:flush_into_uc_latch, :act]
  port :force_t => [:flush_into_uc_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:flush_into_uc_latch, :thold_b]
  port :d_mode => [:flush_into_uc_latch, :d_mode]
  port :pc_iu_sg_0 => [:flush_into_uc_latch, :sg]
  port :delay_lclkr => [:flush_into_uc_latch, :delay_lclkr]
  port :mpw1_b => [:flush_into_uc_latch, :mpw1_b]
  port :mpw2_b => [:flush_into_uc_latch, :mpw2_b]
  port :flush_into_uc_latch_scin => [:flush_into_uc_latch, :scin]
  port :flush_into_uc_d => [:flush_into_uc_latch, :din]
  port [:flush_into_uc_latch, :scout] => :flush_into_uc_latch_scout
  port [:flush_into_uc_latch, :dout] => :flush_into_uc_l2

  instance :np1_flush_latch, TriRlmlatchP
  port :vdd => [:np1_flush_latch, :vd]
  port :gnd => [:np1_flush_latch, :gd]
  port :clk => [:np1_flush_latch, :clk]
  port :rst => [:np1_flush_latch, :rst]
  port :cp_flush_into_uc => [:np1_flush_latch, :act]
  port :force_t => [:np1_flush_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:np1_flush_latch, :thold_b]
  port :d_mode => [:np1_flush_latch, :d_mode]
  port :pc_iu_sg_0 => [:np1_flush_latch, :sg]
  port :delay_lclkr => [:np1_flush_latch, :delay_lclkr]
  port :mpw1_b => [:np1_flush_latch, :mpw1_b]
  port :mpw2_b => [:np1_flush_latch, :mpw2_b]
  port :np1_flush_latch_scin => [:np1_flush_latch, :scin]
  port :np1_flush_d => [:np1_flush_latch, :din]
  port [:np1_flush_latch, :scout] => :np1_flush_latch_scout
  port [:np1_flush_latch, :dout] => :np1_flush_l2

  instance :flush_ifar_latch, TriRlmregP123
  port :vdd => [:flush_ifar_latch, :vd]
  port :gnd => [:flush_ifar_latch, :gd]
  port :clk => [:flush_ifar_latch, :clk]
  port :rst => [:flush_ifar_latch, :rst]
  port :cp_flush_into_uc => [:flush_ifar_latch, :act]
  port :force_t => [:flush_ifar_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:flush_ifar_latch, :thold_b]
  port :d_mode => [:flush_ifar_latch, :d_mode]
  port :pc_iu_sg_0 => [:flush_ifar_latch, :sg]
  port :delay_lclkr => [:flush_ifar_latch, :delay_lclkr]
  port :mpw1_b => [:flush_ifar_latch, :mpw1_b]
  port :mpw2_b => [:flush_ifar_latch, :mpw2_b]
  port :flush_ifar_latch_scin => [:flush_ifar_latch, :scin]
  port :flush_ifar_d => [:flush_ifar_latch, :din]
  port [:flush_ifar_latch, :scout] => :flush_ifar_latch_scout
  port [:flush_ifar_latch, :dout] => :flush_ifar_l2

  instance :cp_flush_latch, TriRlmlatchP
  port :vdd => [:cp_flush_latch, :vd]
  port :gnd => [:cp_flush_latch, :gd]
  port :clk => [:cp_flush_latch, :clk]
  port :rst => [:cp_flush_latch, :rst]
  port :tiup => [:cp_flush_latch, :act]
  port :force_t => [:cp_flush_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:cp_flush_latch, :thold_b]
  port :d_mode => [:cp_flush_latch, :d_mode]
  port :pc_iu_sg_0 => [:cp_flush_latch, :sg]
  port :delay_lclkr => [:cp_flush_latch, :delay_lclkr]
  port :mpw1_b => [:cp_flush_latch, :mpw1_b]
  port :mpw2_b => [:cp_flush_latch, :mpw2_b]
  port :cp_flush_latch_scin => [:cp_flush_latch, :scin]
  port :cp_flush_d => [:cp_flush_latch, :din]
  port [:cp_flush_latch, :scout] => :cp_flush_latch_scout
  port [:cp_flush_latch, :dout] => :cp_flush_l2

  instance :br_iu_redirect_latch, TriRlmlatchP
  port :vdd => [:br_iu_redirect_latch, :vd]
  port :gnd => [:br_iu_redirect_latch, :gd]
  port :clk => [:br_iu_redirect_latch, :clk]
  port :rst => [:br_iu_redirect_latch, :rst]
  port :tiup => [:br_iu_redirect_latch, :act]
  port :force_t => [:br_iu_redirect_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:br_iu_redirect_latch, :thold_b]
  port :d_mode => [:br_iu_redirect_latch, :d_mode]
  port :pc_iu_sg_0 => [:br_iu_redirect_latch, :sg]
  port :delay_lclkr => [:br_iu_redirect_latch, :delay_lclkr]
  port :mpw1_b => [:br_iu_redirect_latch, :mpw1_b]
  port :mpw2_b => [:br_iu_redirect_latch, :mpw2_b]
  port :br_iu_redirect_latch_scin => [:br_iu_redirect_latch, :scin]
  port :br_iu_redirect_d => [:br_iu_redirect_latch, :din]
  port [:br_iu_redirect_latch, :scout] => :br_iu_redirect_latch_scout
  port [:br_iu_redirect_latch, :dout] => :br_iu_redirect_l2

  instance :advance_buffers_latch, TriRlmlatchP
  port :vdd => [:advance_buffers_latch, :vd]
  port :gnd => [:advance_buffers_latch, :gd]
  port :clk => [:advance_buffers_latch, :clk]
  port :rst => [:advance_buffers_latch, :rst]
  port :tiup => [:advance_buffers_latch, :act]
  port :force_t => [:advance_buffers_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:advance_buffers_latch, :thold_b]
  port :d_mode => [:advance_buffers_latch, :d_mode]
  port :pc_iu_sg_0 => [:advance_buffers_latch, :sg]
  port :delay_lclkr => [:advance_buffers_latch, :delay_lclkr]
  port :mpw1_b => [:advance_buffers_latch, :mpw1_b]
  port :mpw2_b => [:advance_buffers_latch, :mpw2_b]
  port :advance_buffers_latch_scin => [:advance_buffers_latch, :scin]
  port :advance_buffers_d => [:advance_buffers_latch, :din]
  port [:advance_buffers_latch, :scout] => :advance_buffers_latch_scout
  port [:advance_buffers_latch, :dout] => :advance_buffers_l2

  instance :romvalid_latch, TriRlmlatchP
  port :vdd => [:romvalid_latch, :vd]
  port :gnd => [:romvalid_latch, :gd]
  port :clk => [:romvalid_latch, :clk]
  port :rst => [:romvalid_latch, :rst]
  port :uc_default_act => [:romvalid_latch, :act]
  port :force_t => [:romvalid_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:romvalid_latch, :thold_b]
  port :d_mode => [:romvalid_latch, :d_mode]
  port :pc_iu_sg_0 => [:romvalid_latch, :sg]
  port :delay_lclkr => [:romvalid_latch, :delay_lclkr]
  port :mpw1_b => [:romvalid_latch, :mpw1_b]
  port :mpw2_b => [:romvalid_latch, :mpw2_b]
  port :romvalid_latch_scin => [:romvalid_latch, :scin]
  port :romvalid_d => [:romvalid_latch, :din]
  port [:romvalid_latch, :scout] => :romvalid_latch_scout
  port [:romvalid_latch, :dout] => :romvalid_l2

  instance :rom_data_even_late_latch, TriRlmregP124
  port :vdd => [:rom_data_even_late_latch, :vd]
  port :gnd => [:rom_data_even_late_latch, :gd]
  port :clk => [:rom_data_even_late_latch, :clk]
  port :rst => [:rom_data_even_late_latch, :rst]
  port :iu4_stage_act => [:rom_data_even_late_latch, :act]
  port :force_t => [:rom_data_even_late_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:rom_data_even_late_latch, :thold_b]
  port :d_mode => [:rom_data_even_late_latch, :d_mode]
  port :pc_iu_sg_0 => [:rom_data_even_late_latch, :sg]
  port :delay_lclkr => [:rom_data_even_late_latch, :delay_lclkr]
  port :mpw1_b => [:rom_data_even_late_latch, :mpw1_b]
  port :mpw2_b => [:rom_data_even_late_latch, :mpw2_b]
  port :rom_data_even_late_latch_scin => [:rom_data_even_late_latch, :scin]
  port :rom_data_even_late_d => [:rom_data_even_late_latch, :din]
  port [:rom_data_even_late_latch, :scout] => :rom_data_even_late_latch_scout
  port [:rom_data_even_late_latch, :dout] => :rom_data_even_late_l2

  instance :rom_data_odd_late_latch, TriRlmregP124
  port :vdd => [:rom_data_odd_late_latch, :vd]
  port :gnd => [:rom_data_odd_late_latch, :gd]
  port :clk => [:rom_data_odd_late_latch, :clk]
  port :rst => [:rom_data_odd_late_latch, :rst]
  port :iu4_stage_act => [:rom_data_odd_late_latch, :act]
  port :force_t => [:rom_data_odd_late_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:rom_data_odd_late_latch, :thold_b]
  port :d_mode => [:rom_data_odd_late_latch, :d_mode]
  port :pc_iu_sg_0 => [:rom_data_odd_late_latch, :sg]
  port :delay_lclkr => [:rom_data_odd_late_latch, :delay_lclkr]
  port :mpw1_b => [:rom_data_odd_late_latch, :mpw1_b]
  port :mpw2_b => [:rom_data_odd_late_latch, :mpw2_b]
  port :rom_data_odd_late_latch_scin => [:rom_data_odd_late_latch, :scin]
  port :rom_data_odd_late_d => [:rom_data_odd_late_latch, :din]
  port [:rom_data_odd_late_latch, :scout] => :rom_data_odd_late_latch_scout
  port [:rom_data_odd_late_latch, :dout] => :rom_data_odd_late_l2

  instance :iu4_valid_latch, TriRlmregP13
  port :vdd => [:iu4_valid_latch, :vd]
  port :gnd => [:iu4_valid_latch, :gd]
  port :clk => [:iu4_valid_latch, :clk]
  port :rst => [:iu4_valid_latch, :rst]
  port :uc_default_act => [:iu4_valid_latch, :act]
  port :force_t => [:iu4_valid_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_valid_latch, :thold_b]
  port :d_mode => [:iu4_valid_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_valid_latch, :sg]
  port :delay_lclkr => [:iu4_valid_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_valid_latch, :mpw1_b]
  port :mpw2_b => [:iu4_valid_latch, :mpw2_b]
  port :iu4_valid_latch_scin => [:iu4_valid_latch, :scin]
  port :iu4_valid_d => [:iu4_valid_latch, :din]
  port [:iu4_valid_latch, :scout] => :iu4_valid_latch_scout
  port [:iu4_valid_latch, :dout] => :iu4_valid_l2

  instance :iu4_ifar_latch, TriRlmregP121
  port :vdd => [:iu4_ifar_latch, :vd]
  port :gnd => [:iu4_ifar_latch, :gd]
  port :clk => [:iu4_ifar_latch, :clk]
  port :rst => [:iu4_ifar_latch, :rst]
  port :iu4_stage_act => [:iu4_ifar_latch, :act]
  port :force_t => [:iu4_ifar_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_ifar_latch, :thold_b]
  port :d_mode => [:iu4_ifar_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_ifar_latch, :sg]
  port :delay_lclkr => [:iu4_ifar_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_ifar_latch, :mpw1_b]
  port :mpw2_b => [:iu4_ifar_latch, :mpw2_b]
  port :iu4_ifar_latch_scin => [:iu4_ifar_latch, :scin]
  port :iu4_ifar_d => [:iu4_ifar_latch, :din]
  port [:iu4_ifar_latch, :scout] => :iu4_ifar_latch_scout
  port [:iu4_ifar_latch, :dout] => :iu4_ifar_l2

  instance :iu4_ext0_latch, TriRlmregP125
  port :vdd => [:iu4_ext0_latch, :vd]
  port :gnd => [:iu4_ext0_latch, :gd]
  port :clk => [:iu4_ext0_latch, :clk]
  port :rst => [:iu4_ext0_latch, :rst]
  port :iu4_stage_act => [:iu4_ext0_latch, :act]
  port :force_t => [:iu4_ext0_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_ext0_latch, :thold_b]
  port :d_mode => [:iu4_ext0_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_ext0_latch, :sg]
  port :delay_lclkr => [:iu4_ext0_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_ext0_latch, :mpw1_b]
  port :mpw2_b => [:iu4_ext0_latch, :mpw2_b]
  port :iu4_ext0_latch_scin => [:iu4_ext0_latch, :scin]
  port :iu4_ext0_d => [:iu4_ext0_latch, :din]
  port [:iu4_ext0_latch, :scout] => :iu4_ext0_latch_scout
  port [:iu4_ext0_latch, :dout] => :iu4_ext0_l2

  instance :iu4_ext1_latch, TriRlmregP125
  port :vdd => [:iu4_ext1_latch, :vd]
  port :gnd => [:iu4_ext1_latch, :gd]
  port :clk => [:iu4_ext1_latch, :clk]
  port :rst => [:iu4_ext1_latch, :rst]
  port :iu4_stage_act => [:iu4_ext1_latch, :act]
  port :force_t => [:iu4_ext1_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_ext1_latch, :thold_b]
  port :d_mode => [:iu4_ext1_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_ext1_latch, :sg]
  port :delay_lclkr => [:iu4_ext1_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_ext1_latch, :mpw1_b]
  port :mpw2_b => [:iu4_ext1_latch, :mpw2_b]
  port :iu4_ext1_latch_scin => [:iu4_ext1_latch, :scin]
  port :iu4_ext1_d => [:iu4_ext1_latch, :din]
  port [:iu4_ext1_latch, :scout] => :iu4_ext1_latch_scout
  port [:iu4_ext1_latch, :dout] => :iu4_ext1_l2

  instance :iu4_done_latch, TriRlmlatchP76
  port :vdd => [:iu4_done_latch, :vd]
  port :gnd => [:iu4_done_latch, :gd]
  port :clk => [:iu4_done_latch, :clk]
  port :rst => [:iu4_done_latch, :rst]
  port :iu4_stage_act => [:iu4_done_latch, :act]
  port :force_t => [:iu4_done_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_done_latch, :thold_b]
  port :d_mode => [:iu4_done_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_done_latch, :sg]
  port :delay_lclkr => [:iu4_done_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_done_latch, :mpw1_b]
  port :mpw2_b => [:iu4_done_latch, :mpw2_b]
  port :iu4_done_latch_scin => [:iu4_done_latch, :scin]
  port :iu4_done_d => [:iu4_done_latch, :din]
  port [:iu4_done_latch, :scout] => :iu4_done_latch_scout
  port [:iu4_done_latch, :dout] => :iu4_done_l2

  instance :iu4_ov_valid_latch, TriRlmregP13
  port :vdd => [:iu4_ov_valid_latch, :vd]
  port :gnd => [:iu4_ov_valid_latch, :gd]
  port :clk => [:iu4_ov_valid_latch, :clk]
  port :rst => [:iu4_ov_valid_latch, :rst]
  port :uc_default_act => [:iu4_ov_valid_latch, :act]
  port :force_t => [:iu4_ov_valid_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_ov_valid_latch, :thold_b]
  port :d_mode => [:iu4_ov_valid_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_ov_valid_latch, :sg]
  port :delay_lclkr => [:iu4_ov_valid_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_ov_valid_latch, :mpw1_b]
  port :mpw2_b => [:iu4_ov_valid_latch, :mpw2_b]
  port :iu4_ov_valid_latch_scin => [:iu4_ov_valid_latch, :scin]
  port :iu4_ov_valid_d => [:iu4_ov_valid_latch, :din]
  port [:iu4_ov_valid_latch, :scout] => :iu4_ov_valid_latch_scout
  port [:iu4_ov_valid_latch, :dout] => :iu4_ov_valid_l2

  instance :iu4_ov_ifar_latch, TriRlmregP121
  port :vdd => [:iu4_ov_ifar_latch, :vd]
  port :gnd => [:iu4_ov_ifar_latch, :gd]
  port :clk => [:iu4_ov_ifar_latch, :clk]
  port :rst => [:iu4_ov_ifar_latch, :rst]
  port :iu4_ov_stage_act => [:iu4_ov_ifar_latch, :act]
  port :force_t => [:iu4_ov_ifar_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_ov_ifar_latch, :thold_b]
  port :d_mode => [:iu4_ov_ifar_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_ov_ifar_latch, :sg]
  port :delay_lclkr => [:iu4_ov_ifar_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_ov_ifar_latch, :mpw1_b]
  port :mpw2_b => [:iu4_ov_ifar_latch, :mpw2_b]
  port :iu4_ov_ifar_latch_scin => [:iu4_ov_ifar_latch, :scin]
  port :iu4_ov_ifar_d => [:iu4_ov_ifar_latch, :din]
  port [:iu4_ov_ifar_latch, :scout] => :iu4_ov_ifar_latch_scout
  port [:iu4_ov_ifar_latch, :dout] => :iu4_ov_ifar_l2

  instance :iu4_ov_instr0_latch, TriRlmregP124
  port :vdd => [:iu4_ov_instr0_latch, :vd]
  port :gnd => [:iu4_ov_instr0_latch, :gd]
  port :clk => [:iu4_ov_instr0_latch, :clk]
  port :rst => [:iu4_ov_instr0_latch, :rst]
  port :iu4_ov_stage_act => [:iu4_ov_instr0_latch, :act]
  port :force_t => [:iu4_ov_instr0_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_ov_instr0_latch, :thold_b]
  port :d_mode => [:iu4_ov_instr0_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_ov_instr0_latch, :sg]
  port :delay_lclkr => [:iu4_ov_instr0_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_ov_instr0_latch, :mpw1_b]
  port :mpw2_b => [:iu4_ov_instr0_latch, :mpw2_b]
  port :iu4_ov_instr0_latch_scin => [:iu4_ov_instr0_latch, :scin]
  port :iu4_ov_instr0_d => [:iu4_ov_instr0_latch, :din]
  port [:iu4_ov_instr0_latch, :scout] => :iu4_ov_instr0_latch_scout
  port [:iu4_ov_instr0_latch, :dout] => :iu4_ov_instr0_l2

  instance :iu4_ov_instr1_latch, TriRlmregP124
  port :vdd => [:iu4_ov_instr1_latch, :vd]
  port :gnd => [:iu4_ov_instr1_latch, :gd]
  port :clk => [:iu4_ov_instr1_latch, :clk]
  port :rst => [:iu4_ov_instr1_latch, :rst]
  port :iu4_ov_stage_act => [:iu4_ov_instr1_latch, :act]
  port :force_t => [:iu4_ov_instr1_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_ov_instr1_latch, :thold_b]
  port :d_mode => [:iu4_ov_instr1_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_ov_instr1_latch, :sg]
  port :delay_lclkr => [:iu4_ov_instr1_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_ov_instr1_latch, :mpw1_b]
  port :mpw2_b => [:iu4_ov_instr1_latch, :mpw2_b]
  port :iu4_ov_instr1_latch_scin => [:iu4_ov_instr1_latch, :scin]
  port :iu4_ov_instr1_d => [:iu4_ov_instr1_latch, :din]
  port [:iu4_ov_instr1_latch, :scout] => :iu4_ov_instr1_latch_scout
  port [:iu4_ov_instr1_latch, :dout] => :iu4_ov_instr1_l2

  instance :u4_ov_ext0_latch, TriRlmregP125
  port :vdd => [:u4_ov_ext0_latch, :vd]
  port :gnd => [:u4_ov_ext0_latch, :gd]
  port :clk => [:u4_ov_ext0_latch, :clk]
  port :rst => [:u4_ov_ext0_latch, :rst]
  port :iu4_ov_stage_act => [:u4_ov_ext0_latch, :act]
  port :force_t => [:u4_ov_ext0_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:u4_ov_ext0_latch, :thold_b]
  port :d_mode => [:u4_ov_ext0_latch, :d_mode]
  port :pc_iu_sg_0 => [:u4_ov_ext0_latch, :sg]
  port :delay_lclkr => [:u4_ov_ext0_latch, :delay_lclkr]
  port :mpw1_b => [:u4_ov_ext0_latch, :mpw1_b]
  port :mpw2_b => [:u4_ov_ext0_latch, :mpw2_b]
  port :u4_ov_ext0_latch_scin => [:u4_ov_ext0_latch, :scin]
  port :iu4_ov_ext0_d => [:u4_ov_ext0_latch, :din]
  port [:u4_ov_ext0_latch, :scout] => :u4_ov_ext0_latch_scout
  port [:u4_ov_ext0_latch, :dout] => :iu4_ov_ext0_l2

  instance :iu4_ov_ext1_latch, TriRlmregP125
  port :vdd => [:iu4_ov_ext1_latch, :vd]
  port :gnd => [:iu4_ov_ext1_latch, :gd]
  port :clk => [:iu4_ov_ext1_latch, :clk]
  port :rst => [:iu4_ov_ext1_latch, :rst]
  port :iu4_ov_stage_act => [:iu4_ov_ext1_latch, :act]
  port :force_t => [:iu4_ov_ext1_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_ov_ext1_latch, :thold_b]
  port :d_mode => [:iu4_ov_ext1_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_ov_ext1_latch, :sg]
  port :delay_lclkr => [:iu4_ov_ext1_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_ov_ext1_latch, :mpw1_b]
  port :mpw2_b => [:iu4_ov_ext1_latch, :mpw2_b]
  port :iu4_ov_ext1_latch_scin => [:iu4_ov_ext1_latch, :scin]
  port :iu4_ov_ext1_d => [:iu4_ov_ext1_latch, :din]
  port [:iu4_ov_ext1_latch, :scout] => :iu4_ov_ext1_latch_scout
  port [:iu4_ov_ext1_latch, :dout] => :iu4_ov_ext1_l2

  instance :iu4_ov_done_latch, TriRlmlatchP76
  port :vdd => [:iu4_ov_done_latch, :vd]
  port :gnd => [:iu4_ov_done_latch, :gd]
  port :clk => [:iu4_ov_done_latch, :clk]
  port :rst => [:iu4_ov_done_latch, :rst]
  port :iu4_ov_stage_act => [:iu4_ov_done_latch, :act]
  port :force_t => [:iu4_ov_done_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_ov_done_latch, :thold_b]
  port :d_mode => [:iu4_ov_done_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_ov_done_latch, :sg]
  port :delay_lclkr => [:iu4_ov_done_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_ov_done_latch, :mpw1_b]
  port :mpw2_b => [:iu4_ov_done_latch, :mpw2_b]
  port :iu4_ov_done_latch_scin => [:iu4_ov_done_latch, :scin]
  port :iu4_ov_done_d => [:iu4_ov_done_latch, :din]
  port [:iu4_ov_done_latch, :scout] => :iu4_ov_done_latch_scout
  port [:iu4_ov_done_latch, :dout] => :iu4_ov_done_l2

  instance :perv_2to1_reg, TriPlat33
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat33
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbor, TriLcbor
  port :clkoff_b => [:perv_lcbor, :clkoff_b]
  port :pc_iu_func_sl_thold_0 => [:perv_lcbor, :thold]
  port :pc_iu_sg_0 => [:perv_lcbor, :sg]
  port :act_dis => [:perv_lcbor, :act_dis]
  port [:perv_lcbor, :force_t] => :force_t
  port [:perv_lcbor, :thold_b] => :pc_iu_func_sl_thold_0_b

  behavior do
    tidn <= lit(0, width: 1)
    tiup <= lit(1, width: 1)
    iu3_val_d <= ((((~iu2_flush) & (~xu_iu_flush)) & (~ic_bp_iu2_error)).replicate(4) & ic_bp_iu2_val)
    iu3_ifar_d <= ic_bp_iu2_ifar
    iu3_2ucode_d <= (ic_bp_iu2_2ucode & ic_bp_iu2_val[3])
    iu3_2ucode_type_d <= (ic_bp_iu2_2ucode_type & ic_bp_iu2_val[3])
    iu3_0_instr_d <= ic_bp_iu2_0_instr
    iu3_1_instr_d <= ic_bp_iu2_1_instr
    iu3_2_instr_d <= ic_bp_iu2_2_instr
    iu3_3_instr_d <= ic_bp_iu2_3_instr
    uc_iu4_flush <= uc_iu4_flush_int
    uc_default_act <= ((((flush_into_uc_l2 | next_valid) | uc_val) | iu4_valid_l2[1]) | iu4_ov_valid_l2[1])
    uc_stall <= (((uc_val & (~uc_end)) | br_hold_l2) | cplbuffer_full)
    new_command <= (next_valid & (~uc_stall))
    advance_buffers_d <= (new_command & uc_val)
    msr_64bit <= tidn
    early_end <= (~late_end)
    new_cond <= (~iu3_2ucode_type_l2)
    xer_type <= get_address_pt_60_60
    _late_end_1 = ((((get_address_pt_77_77 | get_address_pt_75_75) | get_address_pt_71_71) | get_address_pt_69_69) | get_address_pt_65_65)
    _late_end_2 = ((((_late_end_1 | get_address_pt_62_62) | get_address_pt_60_60) | get_address_pt_59_59) | get_address_pt_58_58)
    _late_end_3 = ((((_late_end_2 | get_address_pt_57_57) | get_address_pt_56_56) | get_address_pt_52_52) | get_address_pt_49_49)
    _late_end_4 = ((((_late_end_3 | get_address_pt_46_46) | get_address_pt_44_44) | get_address_pt_41_41) | get_address_pt_40_40)
    _late_end_5 = ((((_late_end_4 | get_address_pt_38_38) | get_address_pt_36_36) | get_address_pt_35_35) | get_address_pt_30_30)
    _late_end_6 = ((((_late_end_5 | get_address_pt_29_29) | get_address_pt_28_28) | get_address_pt_27_27) | get_address_pt_25_25)
    _late_end_7 = ((((_late_end_6 | get_address_pt_23_23) | get_address_pt_21_21) | get_address_pt_15_15) | get_address_pt_14_14)
    _late_end_8 = ((((_late_end_7 | get_address_pt_12_12) | get_address_pt_9_9) | get_address_pt_7_7) | get_address_pt_6_6)
    late_end <= (((_late_end_8 | get_address_pt_5_5) | get_address_pt_4_4) | get_address_pt_3_3)
    force_ep <= ((get_address_pt_74_74 | get_address_pt_66_66) | get_address_pt_64_64)
    fxm_type <= get_address_pt_59_59
    _uc_legal_9 = ((((_late_end_1 | get_address_pt_62_62) | get_address_pt_61_61) | get_address_pt_59_59) | get_address_pt_58_58)
    _uc_legal_10 = ((((_uc_legal_9 | get_address_pt_57_57) | get_address_pt_52_52) | get_address_pt_49_49) | get_address_pt_46_46)
    _uc_legal_11 = ((((_uc_legal_10 | get_address_pt_44_44) | get_address_pt_43_43) | get_address_pt_41_41) | get_address_pt_40_40)
    _uc_legal_12 = ((((_uc_legal_11 | get_address_pt_39_39) | get_address_pt_38_38) | get_address_pt_37_37) | get_address_pt_36_36)
    _uc_legal_13 = ((((_uc_legal_12 | get_address_pt_35_35) | get_address_pt_34_34) | get_address_pt_33_33) | get_address_pt_31_31)
    _uc_legal_14 = ((((_uc_legal_13 | get_address_pt_30_30) | get_address_pt_29_29) | get_address_pt_28_28) | get_address_pt_27_27)
    _uc_legal_15 = ((((_uc_legal_14 | get_address_pt_23_23) | get_address_pt_21_21) | get_address_pt_17_17) | get_address_pt_13_13)
    _uc_legal_16 = ((((_uc_legal_15 | get_address_pt_12_12) | get_address_pt_8_8) | get_address_pt_7_7) | get_address_pt_6_6)
    uc_legal <= (((_uc_legal_16 | get_address_pt_3_3) | get_address_pt_1_1) | get_address_pt_0_0)
    clear_ill_flush_2ucode <= ((new_command & (~uc_legal)) & iu3_2ucode_l2)
    flush_next_control <= (flush_next | clear_ill_flush_2ucode)
    iu_pc_err_ucode_illegal_d <= (((new_command & (~uc_legal)) & (~iu3_2ucode_l2)) & (~flush_next))
    xu_iu_flush <= (iu_flush_l2 | br_iu_redirect_l2)
    iu_flush_d <= iu_flush
    cp_flush_d <= cp_flush
    br_iu_redirect_d <= (br_iu_redirect & (~(cp_flush_l2 | iu_flush_l2)))
    br_hold_d <= mux((cp_flush_l2 == lit(1, width: 1)), lit(0, width: 1), mux((br_iu_redirect_l2 == lit(1, width: 1)), lit(1, width: 1), br_hold_l2))
    flush_into_uc_d <= (iu_flush & cp_flush_into_uc)
    np1_flush_d <= cp_uc_np1_flush
    flush_ifar_d <= cp_uc_flush_ifar
    romvalid_d <= ra_valid
    rom_addr_even <= cat(rom_ra, lit(0, width: 1))
    rom_addr_odd <= cat(rom_ra, lit(1, width: 1))
    iu4_stall <= (iu4_valid_l2[1] & iu4_ov_valid_l2[1])
    data_valid <= (romvalid_l2 & (~iu4_stall))
    rom_data_even_late_d <= rom_data_even[71..40]
    rom_data_odd_late_d <= rom_data_odd[71..40]
    iu4_stage_act <= data_valid
    iu4_ifar_d <= ucode_ifar
    iu4_ext0_d <= ucode_ext_even
    iu4_ext1_d <= ucode_ext_odd
    iu4_instr0_l2 <= ucode_instr_even
    iu4_instr1_l2 <= ucode_instr_odd
    iu4_done_d <= uc_end
    iu4_ov_stage_act <= (iu4_valid_l2[1] & (~iu4_ov_valid_l2[1]))
    iu4_ov_ifar_d <= iu4_ifar_l2
    iu4_ov_ext0_d <= iu4_ext0_l2
    iu4_ov_ext1_d <= iu4_ext1_l2
    iu4_ov_instr0_d <= iu4_instr0_l2
    iu4_ov_instr1_d <= iu4_instr1_l2
    iu4_ov_done_d <= iu4_done_l2
    uc_ib_ifar0 <= iu4_ifar_out
    uc_ib_ifar1 <= cat(iu4_ifar_out[19..1], lit(1, width: 1))
    uc_ib_val <= mux((iu4_ov_valid_l2[1] == lit(1, width: 1)), iu4_ov_valid_l2, iu4_valid_l2)
    iu4_ifar_out <= mux((iu4_ov_valid_l2[1] == lit(1, width: 1)), iu4_ov_ifar_l2, iu4_ifar_l2)
    uc_ib_instr0 <= mux((iu4_ov_valid_l2[1] == lit(1, width: 1)), iu4_ov_instr0_l2, iu4_instr0_l2)
    uc_ib_instr1 <= mux((iu4_ov_valid_l2[1] == lit(1, width: 1)), iu4_ov_instr1_l2, iu4_instr1_l2)
    uc_ib_ext0 <= mux((iu4_ov_valid_l2[1] == lit(1, width: 1)), iu4_ov_ext0_l2, iu4_ext0_l2)
    uc_ib_ext1 <= mux((iu4_ov_valid_l2[1] == lit(1, width: 1)), iu4_ov_ext1_l2, iu4_ext1_l2)
    uc_ib_done <= mux((iu4_ov_valid_l2[1] == lit(1, width: 1)), iu4_ov_done_l2, iu4_done_l2)
    _siv_17 = cat(
      iu3_val_latch_scout[2..0], iu3_ifar_latch_scout, iu3_2ucode_latch_scout,
      iu3_2ucode_type_latch_scout, iu3_instr_latch_scout, iu_flush_latch_scout, br_hold_latch_scout,
      flush_into_uc_latch_scout, np1_flush_latch_scout, flush_ifar_latch_scout, cp_flush_latch_scout,
      br_iu_redirect_latch_scout, iu_pc_err_ucode_illegal_latch_scout, advance_buffers_latch_scout,
      romvalid_latch_scout, rom_data_even_late_latch_scout, rom_data_odd_late_latch_scout,
      iu4_valid_latch_scout, iu4_ifar_latch_scout, iu4_ext0_latch_scout, iu4_ext1_latch_scout,
      iu4_done_latch_scout, iu4_ov_valid_latch_scout, iu4_ov_ifar_latch_scout,
      iu4_ov_instr0_latch_scout, iu4_ov_instr1_latch_scout, u4_ov_ext0_latch_scout,
      iu4_ov_ext1_latch_scout, iu4_ov_done_latch_scout, uc_control_scan_out, uc_rom_even_scan_out,
      uc_rom_odd_scan_out, iuq_uc_buffer0_scan_out
    )
    siv <= cat(_siv_17, scan_in)
    scan_out <= iu3_val_latch_scout[3]
    iuq_uc_buffer0_scan_in <= scan_in
    uc_control_scan_in <= uc_rom_even_scan_out
    uc_control_start_addr <= cat(
      start_addr_9_9, start_addr_8_8, start_addr_7_7, start_addr_6_6, start_addr_5_5, start_addr_4_4,
      start_addr_3_3, lit(0, width: 1), lit(0, width: 1)
    )
    uc_control_rom_data_even <= rom_data_even[39..0]
    uc_control_rom_data_odd <= rom_data_odd[39..0]
    uc_rom_even_scan_in <= uc_rom_odd_scan_out
    uc_rom_odd_scan_in <= iuq_uc_buffer0_scan_out
    iu3_val_latch_scin <= cat(iu3_val_latch_scout[2..0], iu3_ifar_latch_scout[19])
    iu3_ifar_latch_act <= ic_bp_iu2_val[3]
    iu3_ifar_latch_scin <= cat(iu3_ifar_latch_scout[18..0], iu3_2ucode_latch_scout)
    iu3_2ucode_latch_scin <= iu3_2ucode_type_latch_scout
    iu3_2ucode_type_latch_scin <= iu3_instr_latch_scout[135]
    iu3_instr_latch_act <= ic_bp_iu2_val[3]
    iu3_instr_latch_scin <= cat(iu3_instr_latch_scout[134..0], iu_flush_latch_scout)
    iu3_instr_latch_din <= cat(iu3_0_instr_d, iu3_1_instr_d, iu3_2_instr_d, iu3_3_instr_d)
    iu3_3_instr_l2 <= iu3_instr_latch_dout[33..0]
    iu3_2_instr_l2 <= iu3_instr_latch_dout[67..34]
    iu3_1_instr_l2 <= iu3_instr_latch_dout[101..68]
    iu3_0_instr_l2 <= iu3_instr_latch_dout[135..102]
    iu_pc_err_ucode_illegal_latch_scin <= advance_buffers_latch_scout
    iu_flush_latch_scin <= br_hold_latch_scout
    br_hold_latch_scin <= flush_into_uc_latch_scout
    flush_into_uc_latch_scin <= np1_flush_latch_scout
    np1_flush_latch_scin <= flush_ifar_latch_scout[18]
    flush_ifar_latch_scin <= cat(flush_ifar_latch_scout[17..0], cp_flush_latch_scout)
    cp_flush_latch_scin <= br_iu_redirect_latch_scout
    br_iu_redirect_latch_scin <= iu_pc_err_ucode_illegal_latch_scout
    advance_buffers_latch_scin <= romvalid_latch_scout
    romvalid_latch_scin <= rom_data_even_late_latch_scout[31]
    rom_data_even_late_latch_scin <= cat(rom_data_even_late_latch_scout[30..0], rom_data_odd_late_latch_scout[31])
    rom_data_odd_late_latch_scin <= cat(rom_data_odd_late_latch_scout[30..0], iu4_valid_latch_scout[1])
    iu4_valid_latch_scin <= cat(iu4_valid_latch_scout[0], iu4_ifar_latch_scout[19])
    iu4_ifar_latch_scin <= cat(iu4_ifar_latch_scout[18..0], iu4_ext0_latch_scout[3])
    iu4_ext0_latch_scin <= cat(iu4_ext0_latch_scout[2..0], iu4_ext1_latch_scout[3])
    iu4_ext1_latch_scin <= cat(iu4_ext1_latch_scout[2..0], iu4_done_latch_scout)
    iu4_done_latch_scin <= iu4_ov_valid_latch_scout[1]
    iu4_ov_valid_latch_scin <= cat(iu4_ov_valid_latch_scout[0], iu4_ov_ifar_latch_scout[19])
    iu4_ov_ifar_latch_scin <= cat(iu4_ov_ifar_latch_scout[18..0], iu4_ov_instr0_latch_scout[31])
    iu4_ov_instr0_latch_scin <= cat(iu4_ov_instr0_latch_scout[30..0], iu4_ov_instr1_latch_scout[31])
    iu4_ov_instr1_latch_scin <= cat(iu4_ov_instr1_latch_scout[30..0], u4_ov_ext0_latch_scout[3])
    u4_ov_ext0_latch_scin <= cat(u4_ov_ext0_latch_scout[2..0], iu4_ov_ext1_latch_scout[3])
    iu4_ov_ext1_latch_scin <= cat(iu4_ov_ext1_latch_scout[2..0], iu4_ov_done_latch_scout)
    iu4_ov_done_latch_scin <= uc_control_scan_out
    perv_2to1_reg_din <= cat(pc_iu_func_sl_thold_2, pc_iu_sg_2)
    pc_iu_sg_1 <= perv_2to1_reg_q[0]
    pc_iu_func_sl_thold_1 <= perv_2to1_reg_q[1]
    perv_1to0_reg_din <= cat(pc_iu_func_sl_thold_1, pc_iu_sg_1)
    pc_iu_sg_0 <= perv_1to0_reg_q[0]
    pc_iu_func_sl_thold_0 <= perv_1to0_reg_q[1]
    get_address_pt_0_0 <= (cat(next_instr[31], next_instr[30], next_instr[29], next_instr[27]) == lit(13, width: 4))
    get_address_pt_1_1 <= (cat(next_instr[31], next_instr[30], next_instr[29]) == lit(5, width: 3))
    get_address_pt_2_2 <= (cat(next_instr[31], next_instr[30], next_instr[29]) == lit(6, width: 3))
    _get_address_pt_3_3_18 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[27], next_instr[26], next_instr[5],
      next_instr[3], next_instr[1]
    )
    get_address_pt_3_3 <= (_get_address_pt_3_3_18 == lit(254, width: 8))
    get_address_pt_4_4 <= (cat(next_instr[31], next_instr[30], next_instr[29], next_instr[26]) == lit(13, width: 4))
    get_address_pt_5_5 <= (cat(next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[26]) == lit(23, width: 5))
    _get_address_pt_6_6_19 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[27], next_instr[26], next_instr[5],
      next_instr[3], next_instr[2]
    )
    get_address_pt_6_6 <= (_get_address_pt_6_6_19 == lit(254, width: 8))
    _get_address_pt_7_7_20 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[27], next_instr[26], next_instr[5],
      next_instr[4], next_instr[3]
    )
    get_address_pt_7_7 <= (_get_address_pt_7_7_20 == lit(255, width: 8))
    get_address_pt_8_8 <= (cat(next_instr[31], next_instr[29], next_instr[27]) == lit(4, width: 3))
    get_address_pt_9_9 <= (cat(next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27]) == lit(23, width: 5))
    get_address_pt_10_10 <= (cat(next_instr[31], next_instr[30], next_instr[29], next_instr[28]) == lit(13, width: 4))
    get_address_pt_11_11 <= (cat(next_instr[31], next_instr[30], next_instr[29], next_instr[27]) == lit(11, width: 4))
    _get_address_pt_12_12_21 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[27], next_instr[26], next_instr[5],
      next_instr[4], next_instr[1]
    )
    get_address_pt_12_12 <= (_get_address_pt_12_12_21 == lit(254, width: 8))
    get_address_pt_13_13 <= (cat(next_instr[31], next_instr[30], next_instr[27], next_instr[26], next_instr[1]) == lit(28, width: 5))
    get_address_pt_14_14 <= (cat(next_instr[31], next_instr[29], next_instr[27], next_instr[26]) == lit(9, width: 4))
    get_address_pt_15_15 <= (cat(next_instr[31], next_instr[30], next_instr[28], next_instr[26]) == lit(9, width: 4))
    get_address_pt_16_16 <= (cat(next_instr[31], next_instr[30], next_instr[28], next_instr[27]) == lit(10, width: 4))
    _get_address_pt_17_17_22 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26]
    )
    get_address_pt_17_17 <= (_get_address_pt_17_17_22 == lit(35, width: 6))
    _get_address_pt_18_18_23 = cat(
      next_instr[31], next_instr[30], next_instr[28], next_instr[27], next_instr[26], next_instr[1]
    )
    get_address_pt_18_18 <= (_get_address_pt_18_18_23 == lit(60, width: 6))
    get_address_pt_19_19 <= (cat(next_instr[31], next_instr[29], next_instr[28], next_instr[26], iu3_2ucode_l2) == lit(18, width: 5))
    _get_address_pt_20_20_24 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[26], iu3_2ucode_l2
    )
    get_address_pt_20_20 <= (_get_address_pt_20_20_24 == lit(50, width: 6))
    _get_address_pt_21_21_25 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[27], next_instr[26], next_instr[5],
      next_instr[4], next_instr[3], next_instr[2], next_instr[1]
    )
    get_address_pt_21_21 <= (_get_address_pt_21_21_25 == lit(0x3f2, width: 10))
    _get_address_pt_22_22_26 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      iu3_2ucode_l2
    )
    get_address_pt_22_22 <= (_get_address_pt_22_22_26 == lit(86, width: 7))
    _get_address_pt_23_23_27 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[1], next_instr[0]
    )
    get_address_pt_23_23 <= (_get_address_pt_23_23_27 == lit(234, width: 8))
    get_address_pt_24_24 <= (_get_address_pt_22_22_26 == lit(82, width: 7))
    _get_address_pt_25_25_28 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[27], next_instr[26], next_instr[1],
      next_instr[0]
    )
    get_address_pt_25_25 <= (_get_address_pt_25_25_28 == lit(121, width: 7))
    get_address_pt_26_26 <= (_get_address_pt_22_22_26 == lit(102, width: 7))
    get_address_pt_27_27 <= (_get_address_pt_6_6_19 == lit(6, width: 8))
    get_address_pt_28_28 <= (_get_address_pt_7_7_20 == lit(7, width: 8))
    get_address_pt_29_29 <= (_get_address_pt_12_12_21 == lit(6, width: 8))
    get_address_pt_30_30 <= (_get_address_pt_3_3_18 == lit(1, width: 8))
    _get_address_pt_31_31_29 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[9], next_instr[5], next_instr[4], next_instr[3], next_instr[2],
      next_instr[1]
    )
    get_address_pt_31_31 <= (_get_address_pt_31_31_29 == lit(0xfd7, width: 13))
    _get_address_pt_32_32_30 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[1], next_instr[0], iu3_2ucode_l2
    )
    get_address_pt_32_32 <= (_get_address_pt_32_32_30 == lit(0x1d2, width: 9))
    _get_address_pt_33_33_31 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[7], next_instr[6], next_instr[5], next_instr[3], next_instr[2],
      next_instr[1]
    )
    get_address_pt_33_33 <= (_get_address_pt_33_33_31 == lit(0xf8f, width: 13))
    _get_address_pt_34_34_32 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[9], next_instr[7], next_instr[6], next_instr[5], next_instr[3],
      next_instr[2], next_instr[1]
    )
    get_address_pt_34_34 <= (_get_address_pt_34_34_32 == lit(0x1faf, width: 14))
    _get_address_pt_35_35_33 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[9], next_instr[7], next_instr[6], next_instr[5], next_instr[4], next_instr[3],
      next_instr[2], next_instr[1]
    )
    get_address_pt_35_35 <= (_get_address_pt_35_35_33 == lit(0x1f37, width: 14))
    _get_address_pt_36_36_34 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[9], next_instr[7], next_instr[6], next_instr[5], next_instr[4],
      next_instr[3], next_instr[2], next_instr[1]
    )
    get_address_pt_36_36 <= (_get_address_pt_36_36_34 == lit(0x3fd7, width: 15))
    get_address_pt_37_37 <= (_get_address_pt_34_34_32 == lit(0x1f0d, width: 14))
    get_address_pt_38_38 <= (_get_address_pt_36_36_34 == lit(0x3f55, width: 15))
    _get_address_pt_39_39_35 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[9], next_instr[7], next_instr[6], next_instr[5], next_instr[4],
      next_instr[3], next_instr[2]
    )
    get_address_pt_39_39 <= (_get_address_pt_39_39_35 == lit(0x1f8a, width: 14))
    _get_address_pt_40_40_36 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[27], next_instr[26], next_instr[10],
      next_instr[9], next_instr[7], next_instr[6], next_instr[4], next_instr[3], next_instr[2],
      next_instr[1]
    )
    get_address_pt_40_40 <= (_get_address_pt_40_40_36 == lit(0x1fee, width: 13))
    _get_address_pt_41_41_37 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[8], next_instr[7], next_instr[6], next_instr[5], next_instr[4],
      next_instr[3], next_instr[2], next_instr[1]
    )
    get_address_pt_41_41 <= (_get_address_pt_41_41_37 == lit(0x3eb7, width: 15))
    _get_address_pt_42_42_38 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[9], next_instr[8], next_instr[5], next_instr[4], next_instr[3],
      next_instr[2], next_instr[1]
    )
    get_address_pt_42_42 <= (_get_address_pt_42_42_38 == lit(0x1fb7, width: 14))
    _get_address_pt_43_43_39 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[7], next_instr[6], next_instr[5], next_instr[4], next_instr[3],
      next_instr[2], next_instr[1]
    )
    get_address_pt_43_43 <= (_get_address_pt_43_43_39 == lit(0x1f96, width: 14))
    get_address_pt_44_44 <= (_get_address_pt_36_36_34 == lit(0x3e35, width: 15))
    get_address_pt_45_45 <= (_get_address_pt_39_39_35 == lit(0x1f8b, width: 14))
    _get_address_pt_46_46_40 = cat(
      next_instr[31], next_instr[30], next_instr[28], next_instr[27], next_instr[26], next_instr[10],
      next_instr[9], next_instr[7], next_instr[5], next_instr[4], next_instr[3], next_instr[2],
      next_instr[1]
    )
    get_address_pt_46_46 <= (_get_address_pt_46_46_40 == lit(0x1f00, width: 13))
    _get_address_pt_47_47_41 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[9], next_instr[8], next_instr[6], next_instr[5], next_instr[4],
      next_instr[3], next_instr[1]
    )
    get_address_pt_47_47 <= (_get_address_pt_47_47_41 == lit(0x1fab, width: 14))
    _get_address_pt_48_48_42 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[9], next_instr[8], next_instr[7], next_instr[5], next_instr[4],
      next_instr[3], next_instr[1]
    )
    get_address_pt_48_48 <= (_get_address_pt_48_48_42 == lit(0x1f2b, width: 14))
    _get_address_pt_49_49_43 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[9], next_instr[8], next_instr[7], next_instr[6], next_instr[5],
      next_instr[4], next_instr[3], next_instr[2], next_instr[1]
    )
    get_address_pt_49_49 <= (_get_address_pt_49_49_43 == lit(0x7c13, width: 16))
    get_address_pt_50_50 <= (_get_address_pt_34_34_32 == lit(0x1f0f, width: 14))
    _get_address_pt_51_51_44 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[9], next_instr[8], next_instr[7], next_instr[6], next_instr[5],
      next_instr[3], next_instr[1]
    )
    get_address_pt_51_51 <= (_get_address_pt_51_51_44 == lit(0x1f27, width: 14))
    _get_address_pt_52_52_45 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[7], next_instr[6], next_instr[5], next_instr[4], next_instr[3],
      next_instr[2], next_instr[1], iu3_2ucode_l2
    )
    get_address_pt_52_52 <= (_get_address_pt_52_52_45 == lit(0x3e6f, width: 15))
    _get_address_pt_53_53_46 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[8], next_instr[7], next_instr[6], next_instr[5], next_instr[3],
      next_instr[2], next_instr[1]
    )
    get_address_pt_53_53 <= (_get_address_pt_53_53_46 == lit(0x1f4f, width: 14))
    _get_address_pt_54_54_47 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[9], next_instr[8], next_instr[7], next_instr[6], next_instr[5],
      next_instr[4], next_instr[3]
    )
    get_address_pt_54_54 <= (_get_address_pt_54_54_47 == lit(0x1fa5, width: 14))
    _get_address_pt_55_55_48 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[9], next_instr[7], next_instr[5], next_instr[4], next_instr[3], next_instr[2],
      next_instr[1], iu3_2ucode_l2
    )
    get_address_pt_55_55 <= (_get_address_pt_55_55_48 == lit(0x1f2f, width: 14))
    get_address_pt_56_56 <= (_get_address_pt_36_36_34 == lit(0x3f77, width: 15))
    get_address_pt_57_57 <= (_get_address_pt_49_49_43 == lit(0x7c77, width: 16))
    get_address_pt_58_58 <= (_get_address_pt_49_49_43 == lit(0x7f77, width: 16))
    get_address_pt_59_59 <= (_get_address_pt_49_49_43 == lit(0x7c90, width: 16))
    get_address_pt_60_60 <= (_get_address_pt_36_36_34 == lit(0x3f15, width: 15))
    _get_address_pt_61_61_49 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[9], next_instr[8], next_instr[7], next_instr[6], next_instr[5],
      next_instr[4], next_instr[3], next_instr[1]
    )
    get_address_pt_61_61 <= (_get_address_pt_61_61_49 == lit(0x3eab, width: 15))
    _get_address_pt_62_62_50 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[9], next_instr[8], next_instr[7], next_instr[6], next_instr[5],
      next_instr[4], next_instr[3], next_instr[1], iu3_2ucode_l2
    )
    get_address_pt_62_62 <= (_get_address_pt_62_62_50 == lit(0x7d76, width: 16))
    _get_address_pt_63_63_51 = cat(
      next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26], next_instr[10],
      next_instr[8], next_instr[7], next_instr[6], next_instr[5], next_instr[4], next_instr[3],
      next_instr[2], next_instr[1]
    )
    get_address_pt_63_63 <= (_get_address_pt_63_63_51 == lit(0x3f96, width: 14))
    _get_address_pt_64_64_52 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[9], next_instr[7], next_instr[6], next_instr[5], next_instr[4],
      next_instr[3], next_instr[1]
    )
    get_address_pt_64_64 <= (_get_address_pt_64_64_52 == lit(0x1f0f, width: 14))
    _get_address_pt_65_65_53 = cat(
      next_instr[31], next_instr[30], next_instr[28], next_instr[27], next_instr[26], next_instr[10],
      next_instr[9], next_instr[8], next_instr[7], next_instr[6], next_instr[5], next_instr[4],
      next_instr[3], next_instr[2], next_instr[1]
    )
    get_address_pt_65_65 <= (_get_address_pt_65_65_53 == lit(0x7ec7, width: 15))
    get_address_pt_66_66 <= (_get_address_pt_43_43_39 == lit(0x1f1f, width: 14))
    get_address_pt_67_67 <= (_get_address_pt_41_41_37 == lit(0x3fd7, width: 15))
    _get_address_pt_68_68_54 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[9], next_instr[8], next_instr[7], next_instr[6], next_instr[5],
      next_instr[3], next_instr[2], next_instr[1]
    )
    get_address_pt_68_68 <= (_get_address_pt_68_68_54 == lit(0x3f6f, width: 15))
    _get_address_pt_69_69_55 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[9], next_instr[8], next_instr[7], next_instr[6], next_instr[5],
      next_instr[4], next_instr[3], next_instr[2], next_instr[1], iu3_2ucode_l2
    )
    get_address_pt_69_69 <= (_get_address_pt_69_69_55 == lit(0xfa6e, width: 17))
    _get_address_pt_70_70_56 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[9], next_instr[8], next_instr[7], next_instr[5], next_instr[4],
      next_instr[3], next_instr[2], next_instr[1]
    )
    get_address_pt_70_70 <= (_get_address_pt_70_70_56 == lit(0x3eb5, width: 15))
    get_address_pt_71_71 <= (_get_address_pt_62_62_50 == lit(0x7d77, width: 16))
    _get_address_pt_72_72_57 = cat(
      next_instr[31], next_instr[30], next_instr[29], next_instr[28], next_instr[27], next_instr[26],
      next_instr[10], next_instr[9], next_instr[8], next_instr[6], next_instr[5], next_instr[4],
      next_instr[3], next_instr[2], next_instr[1], iu3_2ucode_l2
    )
    get_address_pt_72_72 <= (_get_address_pt_72_72_57 == lit(0x7e6e, width: 16))
    get_address_pt_73_73 <= (_get_address_pt_62_62_50 == lit(0x7c36, width: 16))
    get_address_pt_74_74 <= (_get_address_pt_36_36_34 == lit(0x3f5f, width: 15))
    get_address_pt_75_75 <= (_get_address_pt_49_49_43 == lit(0x7e00, width: 16))
    get_address_pt_76_76 <= (_get_address_pt_49_49_43 == lit(0xfc80, width: 16))
    get_address_pt_77_77 <= (_get_address_pt_49_49_43 == lit(0x134e, width: 16))
    get_address_pt <= cat(
      get_address_pt_77_77, get_address_pt_76_76, get_address_pt_75_75, get_address_pt_74_74,
      get_address_pt_73_73, get_address_pt_72_72, get_address_pt_71_71, get_address_pt_70_70,
      get_address_pt_69_69, get_address_pt_68_68, get_address_pt_67_67, get_address_pt_66_66,
      get_address_pt_65_65, get_address_pt_64_64, get_address_pt_63_63, get_address_pt_62_62,
      get_address_pt_61_61, get_address_pt_60_60, get_address_pt_59_59, get_address_pt_58_58,
      get_address_pt_57_57, get_address_pt_56_56, get_address_pt_55_55, get_address_pt_54_54,
      get_address_pt_53_53, get_address_pt_52_52, get_address_pt_51_51, get_address_pt_50_50,
      get_address_pt_49_49, get_address_pt_48_48, get_address_pt_47_47, get_address_pt_46_46,
      get_address_pt_45_45, get_address_pt_44_44, get_address_pt_43_43, get_address_pt_42_42,
      get_address_pt_41_41, get_address_pt_40_40, get_address_pt_39_39, get_address_pt_38_38,
      get_address_pt_37_37, get_address_pt_36_36, get_address_pt_35_35, get_address_pt_34_34,
      get_address_pt_33_33, get_address_pt_32_32, get_address_pt_31_31, get_address_pt_30_30,
      get_address_pt_29_29, get_address_pt_28_28, get_address_pt_27_27, get_address_pt_26_26,
      get_address_pt_25_25, get_address_pt_24_24, get_address_pt_23_23, get_address_pt_22_22,
      get_address_pt_21_21, get_address_pt_20_20, get_address_pt_19_19, get_address_pt_18_18,
      get_address_pt_17_17, get_address_pt_16_16, get_address_pt_15_15, get_address_pt_14_14,
      get_address_pt_13_13, get_address_pt_12_12, get_address_pt_11_11, get_address_pt_10_10,
      get_address_pt_9_9, get_address_pt_8_8, get_address_pt_7_7, get_address_pt_6_6,
      get_address_pt_5_5, get_address_pt_4_4, get_address_pt_3_3, get_address_pt_2_2,
      get_address_pt_1_1, get_address_pt_0_0
    )
    _start_addr_3_3_58 = ((((get_address_pt_76_76 | get_address_pt_73_73) | get_address_pt_72_72) | get_address_pt_69_69) | get_address_pt_62_62)
    start_addr_3_3 <= ((_start_addr_3_3_58 | get_address_pt_57_57) | get_address_pt_21_21)
    _start_addr_4_4_59 = ((((get_address_pt_77_77 | get_address_pt_71_71) | get_address_pt_70_70) | get_address_pt_69_69) | get_address_pt_61_61)
    _start_addr_4_4_60 = ((((_start_addr_4_4_59 | get_address_pt_59_59) | get_address_pt_58_58) | get_address_pt_56_56) | get_address_pt_55_55)
    _start_addr_4_4_61 = ((((_start_addr_4_4_60 | get_address_pt_52_52) | get_address_pt_49_49) | get_address_pt_45_45) | get_address_pt_44_44)
    _start_addr_4_4_62 = ((((_start_addr_4_4_61 | get_address_pt_43_43) | get_address_pt_42_42) | get_address_pt_41_41) | get_address_pt_39_39)
    _start_addr_4_4_63 = ((((_start_addr_4_4_62 | get_address_pt_38_38) | get_address_pt_37_37) | get_address_pt_36_36) | get_address_pt_34_34)
    start_addr_4_4 <= ((((_start_addr_4_4_63 | get_address_pt_33_33) | get_address_pt_32_32) | get_address_pt_26_26) | get_address_pt_24_24)
    _start_addr_5_5_64 = ((((get_address_pt_75_75 | get_address_pt_71_71) | get_address_pt_69_69) | get_address_pt_62_62) | get_address_pt_61_61)
    _start_addr_5_5_65 = ((((_start_addr_5_5_64 | get_address_pt_59_59) | get_address_pt_58_58) | get_address_pt_57_57) | get_address_pt_49_49)
    _start_addr_5_5_66 = ((((_start_addr_5_5_65 | get_address_pt_38_38) | get_address_pt_36_36) | get_address_pt_24_24) | get_address_pt_23_23)
    start_addr_5_5 <= ((_start_addr_5_5_66 | get_address_pt_17_17) | get_address_pt_11_11)
    _start_addr_6_6_67 = ((((get_address_pt_75_75 | get_address_pt_73_73) | get_address_pt_72_72) | get_address_pt_70_70) | get_address_pt_62_62)
    _start_addr_6_6_68 = ((((_start_addr_6_6_67 | get_address_pt_60_60) | get_address_pt_59_59) | get_address_pt_58_58) | get_address_pt_50_50)
    _start_addr_6_6_69 = ((((_start_addr_6_6_68 | get_address_pt_49_49) | get_address_pt_45_45) | get_address_pt_35_35) | get_address_pt_32_32)
    start_addr_6_6 <= ((((_start_addr_6_6_69 | get_address_pt_23_23) | get_address_pt_22_22) | get_address_pt_20_20) | get_address_pt_8_8)
    _start_addr_7_7_70 = ((((get_address_pt_73_73 | get_address_pt_72_72) | get_address_pt_69_69) | get_address_pt_62_62) | get_address_pt_59_59)
    _start_addr_7_7_71 = ((((_start_addr_7_7_70 | get_address_pt_57_57) | get_address_pt_56_56) | get_address_pt_44_44) | get_address_pt_39_39)
    _start_addr_7_7_72 = ((((_start_addr_7_7_71 | get_address_pt_38_38) | get_address_pt_37_37) | get_address_pt_34_34) | get_address_pt_24_24)
    _start_addr_7_7_73 = ((((_start_addr_7_7_72 | get_address_pt_22_22) | get_address_pt_19_19) | get_address_pt_17_17) | get_address_pt_13_13)
    start_addr_7_7 <= ((_start_addr_7_7_73 | get_address_pt_9_9) | get_address_pt_0_0)
    _start_addr_8_8_74 = ((((get_address_pt_77_77 | get_address_pt_75_75) | get_address_pt_72_72) | get_address_pt_68_68) | get_address_pt_67_67)
    _start_addr_8_8_75 = ((((_start_addr_8_8_74 | get_address_pt_65_65) | get_address_pt_63_63) | get_address_pt_59_59) | get_address_pt_54_54)
    _start_addr_8_8_76 = ((((_start_addr_8_8_75 | get_address_pt_53_53) | get_address_pt_51_51) | get_address_pt_49_49) | get_address_pt_48_48)
    _start_addr_8_8_77 = ((((_start_addr_8_8_76 | get_address_pt_47_47) | get_address_pt_46_46) | get_address_pt_42_42) | get_address_pt_41_41)
    _start_addr_8_8_78 = ((((_start_addr_8_8_77 | get_address_pt_40_40) | get_address_pt_30_30) | get_address_pt_29_29) | get_address_pt_28_28)
    _start_addr_8_8_79 = ((((_start_addr_8_8_78 | get_address_pt_27_27) | get_address_pt_21_21) | get_address_pt_20_20) | get_address_pt_18_18)
    _start_addr_8_8_80 = ((((_start_addr_8_8_79 | get_address_pt_16_16) | get_address_pt_12_12) | get_address_pt_10_10) | get_address_pt_7_7)
    start_addr_8_8 <= (((_start_addr_8_8_80 | get_address_pt_6_6) | get_address_pt_5_5) | get_address_pt_3_3)
    _start_addr_9_9_81 = ((((get_address_pt_77_77 | get_address_pt_73_73) | get_address_pt_69_69) | get_address_pt_65_65) | get_address_pt_62_62)
    _start_addr_9_9_82 = ((((_start_addr_9_9_81 | get_address_pt_58_58) | get_address_pt_57_57) | get_address_pt_46_46) | get_address_pt_40_40)
    _start_addr_9_9_83 = ((((_start_addr_9_9_82 | get_address_pt_36_36) | get_address_pt_34_34) | get_address_pt_32_32) | get_address_pt_31_31)
    _start_addr_9_9_84 = ((((_start_addr_9_9_83 | get_address_pt_30_30) | get_address_pt_29_29) | get_address_pt_28_28) | get_address_pt_27_27)
    _start_addr_9_9_85 = ((((_start_addr_9_9_84 | get_address_pt_24_24) | get_address_pt_22_22) | get_address_pt_21_21) | get_address_pt_19_19)
    _start_addr_9_9_86 = ((((_start_addr_9_9_85 | get_address_pt_17_17) | get_address_pt_12_12) | get_address_pt_7_7) | get_address_pt_6_6)
    start_addr_9_9 <= ((_start_addr_9_9_86 | get_address_pt_3_3) | get_address_pt_2_2)
    start_addr <= cat(
      start_addr_9_9, start_addr_8_8, start_addr_7_7, start_addr_6_6, start_addr_5_5, start_addr_4_4,
      start_addr_3_3, lit(0, width: 1), lit(0, width: 1), lit(0, width: 1)
    )
    iu4_valid_d_0_0 <= (((ucode_valid[0] & (~iu4_stall)) | (iu4_valid_l2[0] & iu4_stall)) & (~(iu_flush_l2 | br_iu_redirect_l2)))
    iu4_valid_d_1_1 <= (((ucode_valid[1] & (~iu4_stall)) | (iu4_valid_l2[1] & iu4_stall)) & (~(iu_flush_l2 | br_iu_redirect_l2)))
    iu4_valid_d <= cat(iu4_valid_d_1_1, iu4_valid_d_0_0)
    iu4_ov_valid_d_0_0 <= (((iu4_ov_valid_l2[0] | (iu4_valid_l2[0] & (~iu4_ov_valid_l2[1]))) & (~ib_uc_rdy)) & (~(iu_flush_l2 | br_iu_redirect_l2)))
    iu4_ov_valid_d_1_1 <= (((iu4_ov_valid_l2[1] | (iu4_valid_l2[1] & (~iu4_ov_valid_l2[1]))) & (~ib_uc_rdy)) & (~(iu_flush_l2 | br_iu_redirect_l2)))
    iu4_ov_valid_d <= cat(iu4_ov_valid_d_1_1, iu4_ov_valid_d_0_0)
    sov <= cat(
      iu3_val_latch_scout, iu3_ifar_latch_scout, iu3_2ucode_latch_scout, iu3_2ucode_type_latch_scout,
      iu3_instr_latch_scout, iu_flush_latch_scout, br_hold_latch_scout, flush_into_uc_latch_scout,
      np1_flush_latch_scout, flush_ifar_latch_scout, cp_flush_latch_scout, br_iu_redirect_latch_scout,
      iu_pc_err_ucode_illegal_latch_scout, advance_buffers_latch_scout, romvalid_latch_scout,
      rom_data_even_late_latch_scout, rom_data_odd_late_latch_scout, iu4_valid_latch_scout,
      iu4_ifar_latch_scout, iu4_ext0_latch_scout, iu4_ext1_latch_scout, iu4_done_latch_scout,
      iu4_ov_valid_latch_scout, iu4_ov_ifar_latch_scout, iu4_ov_instr0_latch_scout,
      iu4_ov_instr1_latch_scout, u4_ov_ext0_latch_scout, iu4_ov_ext1_latch_scout,
      iu4_ov_done_latch_scout, uc_control_scan_out, uc_rom_even_scan_out, uc_rom_odd_scan_out,
      iuq_uc_buffer0_scan_out
    )
  end
end
