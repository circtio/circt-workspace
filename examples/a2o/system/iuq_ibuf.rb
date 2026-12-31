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
# //* TITLE: Instruction Buffer
# //*
# //* NAME: iuq_ibuf.v
# //*
# //*********************************************************************

# dev/verilog/work/iuq_ibuf.v:41 (fixed configuration)
class IuqIbuf < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_ibuf"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :pc_iu_sg_2
  input :pc_iu_func_sl_thold_2
  input :clkoff_b
  input :act_dis
  input :tc_ac_ccflush_dc
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :scan_in
  output :scan_out
  output :ib_rm_rdy
  input :rm_ib_iu3_val
  input :rm_ib_iu3_instr, width: 36
  input :uc_ib_iu3_invalid, width: 4
  input :cp_iu_iu3_flush
  input :cp_flush_into_uc
  input :br_iu_redirect
  input :id_ib_iu4_stall
  input :uc_ib_iu3_flush_all
  output :ib_ic_need_fetch, width: 4
  input :bp_ib_iu3_ifar, width: 20
  input :bp_ib_iu3_val, width: 4
  input :bp_ib_iu3_0_instr, width: 70
  input :bp_ib_iu3_1_instr, width: 70
  input :bp_ib_iu3_2_instr, width: 70
  input :bp_ib_iu3_3_instr, width: 70
  input :bp_ib_iu3_bta, width: 20
  output :ib_uc_rdy
  input :uc_ib_val, width: 2
  input :uc_ib_done
  input :uc_ib_instr0, width: 32
  input :uc_ib_instr1, width: 32
  input :uc_ib_ifar0, width: 20
  input :uc_ib_ifar1, width: 20
  input :uc_ib_ext0, width: 4
  input :uc_ib_ext1, width: 4
  output :ib_id_iu4_0_valid
  output :ib_id_iu4_0_ifar, width: 20
  output :ib_id_iu4_0_bta, width: 20
  output :ib_id_iu4_0_instr, width: 70
  output :ib_id_iu4_0_ucode, width: 3
  output :ib_id_iu4_0_ucode_ext, width: 4
  output :ib_id_iu4_0_isram
  output :ib_id_iu4_0_fuse_val
  output :ib_id_iu4_0_fuse_data, width: 32
  output :ib_id_iu4_1_valid
  output :ib_id_iu4_1_ifar, width: 20
  output :ib_id_iu4_1_bta, width: 20
  output :ib_id_iu4_1_instr, width: 70
  output :ib_id_iu4_1_ucode, width: 3
  output :ib_id_iu4_1_ucode_ext, width: 4
  output :ib_id_iu4_1_isram
  output :ib_id_iu4_1_fuse_val
  output :ib_id_iu4_1_fuse_data, width: 32

  wire :cp_flush_d
  wire :cp_flush_q
  wire :br_iu_redirect_d
  wire :br_iu_redirect_q
  wire :iu3_val, width: 4
  wire :iu4_stall
  wire :buffer_data_din, width: 1760
  wire :buffer_data_d, width: 1760
  wire :buffer_data_q, width: 1760
  wire :buffer_valid_act
  wire :buffer_valid_din, width: 16
  wire :buffer_valid_d, width: 16
  wire :buffer_valid_q, width: 16
  wire :buffer_head_act
  wire :buffer_head_din, width: 16
  wire :buffer_head_d, width: 16
  wire :buffer_head_q, width: 16
  wire :buffer_tail_act
  wire :buffer_tail_din, width: 16
  wire :buffer_tail_d, width: 16
  wire :buffer_tail_q, width: 16
  wire :buffer_array_d, width: 1760
  wire :buffer_array_q, width: 1760
  wire :stall_buffer_data0_d, width: 110
  wire :stall_buffer_data0_q, width: 110
  wire :stall_buffer_data1_d, width: 110
  wire :stall_buffer_data1_q, width: 110
  wire :stall_d, width: 2
  wire :stall_q, width: 2
  wire :stall_buffer_act, width: 2
  wire :buffer_valid_flush
  wire :buffer_advance, width: 3
  wire :buffer_bypass, width: 3
  wire :ifar_1_ext, width: 2
  wire :ifar_2_ext, width: 2
  wire :ifar_3_ext, width: 2
  wire :valid_in, width: 4
  wire :data0_in, width: 110
  wire :data1_in, width: 110
  wire :data2_in, width: 110
  wire :data3_in, width: 110
  wire :fast_data0, width: 110
  wire :fast_data1, width: 110
  wire :valid_int, width: 2
  wire :valid_out, width: 2
  wire :data0_out, width: 110
  wire :data1_out, width: 110
  wire :buffer0_ibuff_data, width: 110
  wire :buffer1_ibuff_data, width: 110
  wire :buffer0_data, width: 110
  wire :buffer1_data, width: 110
  wire :buffer0_data_muxed, width: 1760
  wire :buffer1_data_muxed, width: 1760
  wire :iu4_0_valid_din
  wire :iu4_0_valid_d
  wire :iu4_0_valid_q
  wire :iu4_0_instr_din, width: 70
  wire :iu4_0_instr_d, width: 70
  wire :iu4_0_instr_q, width: 70
  wire :iu4_0_ifar_din, width: 20
  wire :iu4_0_ifar_d, width: 20
  wire :iu4_0_ifar_q, width: 20
  wire :iu4_0_bta_din, width: 20
  wire :iu4_0_bta_d, width: 20
  wire :iu4_0_bta_q, width: 20
  wire :iu4_0_ucode_din, width: 3
  wire :iu4_0_ucode_d, width: 3
  wire :iu4_0_ucode_q, width: 3
  wire :iu4_0_ucode_ext_din, width: 4
  wire :iu4_0_ucode_ext_d, width: 4
  wire :iu4_0_ucode_ext_q, width: 4
  wire :iu4_0_isram_din
  wire :iu4_0_isram_d
  wire :iu4_0_isram_q
  wire :iu4_0_fuse_val_din
  wire :iu4_0_fuse_val_d
  wire :iu4_0_fuse_val_q
  wire :iu4_0_fuse_data_din, width: 32
  wire :iu4_0_fuse_data_d, width: 32
  wire :iu4_0_fuse_data_q, width: 32
  wire :iu4_1_valid_din
  wire :iu4_1_valid_d
  wire :iu4_1_valid_q
  wire :iu4_1_instr_din, width: 70
  wire :iu4_1_instr_d, width: 70
  wire :iu4_1_instr_q, width: 70
  wire :iu4_1_ifar_din, width: 20
  wire :iu4_1_ifar_d, width: 20
  wire :iu4_1_ifar_q, width: 20
  wire :iu4_1_bta_din, width: 20
  wire :iu4_1_bta_d, width: 20
  wire :iu4_1_bta_q, width: 20
  wire :iu4_1_ucode_din, width: 3
  wire :iu4_1_ucode_d, width: 3
  wire :iu4_1_ucode_q, width: 3
  wire :iu4_1_ucode_ext_din, width: 4
  wire :iu4_1_ucode_ext_d, width: 4
  wire :iu4_1_ucode_ext_q, width: 4
  wire :iu4_1_isram_din
  wire :iu4_1_isram_d
  wire :iu4_1_isram_q
  wire :iu4_1_fuse_val_din
  wire :iu4_1_fuse_val_d
  wire :iu4_1_fuse_val_q
  wire :iu4_1_fuse_data_din, width: 32
  wire :iu4_1_fuse_data_d, width: 32
  wire :iu4_1_fuse_data_q, width: 32
  wire :uc_select_d
  wire :uc_select_q
  wire :iu4_uc_mode_din, width: 2
  wire :iu4_uc_mode_d, width: 2
  wire :iu4_uc_mode_q, width: 2
  wire :ucode_out, width: 2
  wire :uc_hole, width: 2
  wire :uc_stall
  wire :uc_select
  wire :uc_swap
  wire :cp_flush_into_uc_delay_d, width: 2
  wire :cp_flush_into_uc_delay_q, width: 2
  wire :error_hole, width: 2
  wire :error0_out, width: 3
  wire :error1_out, width: 3
  wire :fuse_en, width: 2
  wire :pc_iu_func_sl_thold_1
  wire :pc_iu_func_sl_thold_0
  wire :pc_iu_func_sl_thold_0_b
  wire :pc_iu_sg_1
  wire :pc_iu_sg_0
  wire :force_t
  wire :tiup
  wire :siv, width: 2341
  wire :sov, width: 2341
  wire :ibuf_0_q, width: 110
  wire :ibuf_1_q, width: 110
  wire :ibuf_2_q, width: 110
  wire :ibuf_3_q, width: 110
  wire :ibuf_4_q, width: 110
  wire :ibuf_5_q, width: 110
  wire :ibuf_6_q, width: 110
  wire :ibuf_7_q, width: 110
  wire :ibuf_8_q, width: 110
  wire :ibuf_9_q, width: 110
  wire :ibuf_10_q, width: 110
  wire :ibuf_11_q, width: 110
  wire :ibuf_12_q, width: 110
  wire :ibuf_13_q, width: 110
  wire :ibuf_14_q, width: 110
  wire :ibuf_15_q, width: 110
  wire :uc_select_latch_scin
  wire :uc_select_latch_scout
  wire :buffer_valid_latch_scin, width: 16
  wire :buffer_valid_latch_scout, width: 16
  wire :buffer_valid_latch_dout, width: 16
  wire :buffer_head_latch_scin, width: 16
  wire :buffer_head_latch_scout, width: 16
  wire :buffer_head_latch_dout, width: 16
  wire :buffer_tail_latch_scin, width: 16
  wire :buffer_tail_latch_scout, width: 16
  wire :buffer_tail_latch_dout, width: 16
  wire :buffer_array_latch_act
  wire :buffer_array_latch_scin, width: 1760
  wire :buffer_array_latch_scout, width: 1760
  wire :stall_buffer_data0_latch_act
  wire :stall_buffer_data0_latch_scin, width: 110
  wire :stall_buffer_data0_latch_scout, width: 110
  wire :stall_buffer_data1_latch_act
  wire :stall_buffer_data1_latch_scin, width: 110
  wire :stall_buffer_data1_latch_scout, width: 110
  wire :stall_latch_scin, width: 2
  wire :stall_latch_scout, width: 2
  wire :iu4_uc_mode_latch_scin, width: 2
  wire :iu4_uc_mode_latch_scout, width: 2
  wire :iu4_0_valid_latch_scin
  wire :iu4_0_valid_latch_scout
  wire :iu4_0_instr_latch_scin, width: 70
  wire :iu4_0_instr_latch_scout, width: 70
  wire :iu4_0_ifar_latch_scin, width: 20
  wire :iu4_0_ifar_latch_scout, width: 20
  wire :iu4_0_bta_latch_scin, width: 20
  wire :iu4_0_bta_latch_scout, width: 20
  wire :iu4_0_ucode_latch_scin, width: 3
  wire :iu4_0_ucode_latch_scout, width: 3
  wire :iu4_0_ucode_ext_latch_scin, width: 4
  wire :iu4_0_ucode_ext_latch_scout, width: 4
  wire :iu4_0_isram_latch_scin
  wire :iu4_0_isram_latch_scout
  wire :iu4_0_fuse_val_latch_scin
  wire :iu4_0_fuse_val_latch_scout
  wire :iu4_0_fuse_data_latch_scin, width: 32
  wire :iu4_0_fuse_data_latch_scout, width: 32
  wire :iu4_1_valid_latch_scin
  wire :iu4_1_valid_latch_scout
  wire :iu4_1_instr_latch_scin, width: 70
  wire :iu4_1_instr_latch_scout, width: 70
  wire :iu4_1_ifar_latch_scin, width: 20
  wire :iu4_1_ifar_latch_scout, width: 20
  wire :iu4_1_bta_latch_scin, width: 20
  wire :iu4_1_bta_latch_scout, width: 20
  wire :iu4_1_ucode_latch_scin, width: 3
  wire :iu4_1_ucode_latch_scout, width: 3
  wire :iu4_1_ucode_ext_latch_scin, width: 4
  wire :iu4_1_ucode_ext_latch_scout, width: 4
  wire :iu4_1_isram_latch_scin
  wire :iu4_1_isram_latch_scout
  wire :iu4_1_fuse_val_latch_scin
  wire :iu4_1_fuse_val_latch_scout
  wire :iu4_1_fuse_data_latch_scin, width: 32
  wire :iu4_1_fuse_data_latch_scout, width: 32
  wire :cp_flush_latch_scin
  wire :cp_flush_latch_scout
  wire :br_iu_redirect_latch_scin
  wire :br_iu_redirect_latch_scout
  wire :cp_flush_into_uc_latch_scin, width: 2
  wire :cp_flush_into_uc_latch_scout, width: 2
  wire :perv_2to1_reg_din, width: 2
  wire :perv_2to1_reg_q, width: 2
  wire :perv_1to0_reg_din, width: 2
  wire :perv_1to0_reg_q, width: 2
  wire :buffer_advance_0_0
  wire :buffer_advance_1_1
  wire :buffer_advance_2_2
  wire :buffer_bypass_0_0
  wire :buffer_bypass_1_1
  wire :buffer_bypass_2_2
  wire :buffer_data_din_109_0, width: 110
  wire :buffer_data_din_219_110, width: 110
  wire :buffer_data_din_329_220, width: 110
  wire :buffer_data_din_439_330, width: 110
  wire :buffer_data_din_549_440, width: 110
  wire :buffer_data_din_659_550, width: 110
  wire :buffer_data_din_769_660, width: 110
  wire :buffer_data_din_879_770, width: 110
  wire :buffer_data_din_989_880, width: 110
  wire :buffer_data_din_1099_990, width: 110
  wire :buffer_data_din_1209_1100, width: 110
  wire :buffer_data_din_1319_1210, width: 110
  wire :buffer_data_din_1429_1320, width: 110
  wire :buffer_data_din_1539_1430, width: 110
  wire :buffer_data_din_1649_1540, width: 110
  wire :buffer_data_din_1759_1650, width: 110
  wire :buffer_data_d_109_0, width: 110
  wire :buffer_data_d_219_110, width: 110
  wire :buffer_data_d_329_220, width: 110
  wire :buffer_data_d_439_330, width: 110
  wire :buffer_data_d_549_440, width: 110
  wire :buffer_data_d_659_550, width: 110
  wire :buffer_data_d_769_660, width: 110
  wire :buffer_data_d_879_770, width: 110
  wire :buffer_data_d_989_880, width: 110
  wire :buffer_data_d_1099_990, width: 110
  wire :buffer_data_d_1209_1100, width: 110
  wire :buffer_data_d_1319_1210, width: 110
  wire :buffer_data_d_1429_1320, width: 110
  wire :buffer_data_d_1539_1430, width: 110
  wire :buffer_data_d_1649_1540, width: 110
  wire :buffer_data_d_1759_1650, width: 110
  wire :buffer_array_d_109_0, width: 110
  wire :buffer_array_d_219_110, width: 110
  wire :buffer_array_d_329_220, width: 110
  wire :buffer_array_d_439_330, width: 110
  wire :buffer_array_d_549_440, width: 110
  wire :buffer_array_d_659_550, width: 110
  wire :buffer_array_d_769_660, width: 110
  wire :buffer_array_d_879_770, width: 110
  wire :buffer_array_d_989_880, width: 110
  wire :buffer_array_d_1099_990, width: 110
  wire :buffer_array_d_1209_1100, width: 110
  wire :buffer_array_d_1319_1210, width: 110
  wire :buffer_array_d_1429_1320, width: 110
  wire :buffer_array_d_1539_1430, width: 110
  wire :buffer_array_d_1649_1540, width: 110
  wire :buffer_array_d_1759_1650, width: 110
  wire :buffer_data_q_109_0, width: 110
  wire :buffer_data_q_219_110, width: 110
  wire :buffer_data_q_329_220, width: 110
  wire :buffer_data_q_439_330, width: 110
  wire :buffer_data_q_549_440, width: 110
  wire :buffer_data_q_659_550, width: 110
  wire :buffer_data_q_769_660, width: 110
  wire :buffer_data_q_879_770, width: 110
  wire :buffer_data_q_989_880, width: 110
  wire :buffer_data_q_1099_990, width: 110
  wire :buffer_data_q_1209_1100, width: 110
  wire :buffer_data_q_1319_1210, width: 110
  wire :buffer_data_q_1429_1320, width: 110
  wire :buffer_data_q_1539_1430, width: 110
  wire :buffer_data_q_1649_1540, width: 110
  wire :buffer_data_q_1759_1650, width: 110
  wire :buffer0_data_muxed_109_0, width: 110
  wire :buffer0_data_muxed_219_110, width: 110
  wire :buffer0_data_muxed_329_220, width: 110
  wire :buffer0_data_muxed_439_330, width: 110
  wire :buffer0_data_muxed_549_440, width: 110
  wire :buffer0_data_muxed_659_550, width: 110
  wire :buffer0_data_muxed_769_660, width: 110
  wire :buffer0_data_muxed_879_770, width: 110
  wire :buffer0_data_muxed_989_880, width: 110
  wire :buffer0_data_muxed_1099_990, width: 110
  wire :buffer0_data_muxed_1209_1100, width: 110
  wire :buffer0_data_muxed_1319_1210, width: 110
  wire :buffer0_data_muxed_1429_1320, width: 110
  wire :buffer0_data_muxed_1539_1430, width: 110
  wire :buffer0_data_muxed_1649_1540, width: 110
  wire :buffer0_data_muxed_1759_1650, width: 110
  wire :buffer1_data_muxed_109_0, width: 110
  wire :buffer1_data_muxed_219_110, width: 110
  wire :buffer1_data_muxed_329_220, width: 110
  wire :buffer1_data_muxed_439_330, width: 110
  wire :buffer1_data_muxed_549_440, width: 110
  wire :buffer1_data_muxed_659_550, width: 110
  wire :buffer1_data_muxed_769_660, width: 110
  wire :buffer1_data_muxed_879_770, width: 110
  wire :buffer1_data_muxed_989_880, width: 110
  wire :buffer1_data_muxed_1099_990, width: 110
  wire :buffer1_data_muxed_1209_1100, width: 110
  wire :buffer1_data_muxed_1319_1210, width: 110
  wire :buffer1_data_muxed_1429_1320, width: 110
  wire :buffer1_data_muxed_1539_1430, width: 110
  wire :buffer1_data_muxed_1649_1540, width: 110
  wire :buffer1_data_muxed_1759_1650, width: 110
  wire :ib_ic_need_fetch_0_0
  wire :ib_ic_need_fetch_1_1
  wire :ib_ic_need_fetch_2_2
  wire :ib_ic_need_fetch_3_3
  wire :valid_int_0_0
  wire :valid_int_1_1
  wire :valid_out_0_0
  wire :valid_out_1_1
  wire :stall_d_0_0
  wire :stall_d_1_1
  wire :stall_buffer_act_0_0
  wire :stall_buffer_act_1_1
  wire :fuse_en_0_0
  wire :fuse_en_1_1
  wire :ucode_out_0_0
  wire :ucode_out_1_1
  wire :iu4_uc_mode_din_0_0
  wire :iu4_uc_mode_din_1_1
  wire :uc_hole_0_0
  wire :error_hole_0_0
  wire :iu4_0_ucode_din_0_0
  wire :iu4_0_ucode_din_1_1
  wire :iu4_1_ucode_din_0_0
  wire :iu4_1_ucode_din_1_1

  instance :uc_select_latch, TriRlmlatchP
  port :vdd => [:uc_select_latch, :vd]
  port :gnd => [:uc_select_latch, :gd]
  port :clk => [:uc_select_latch, :clk]
  port :rst => [:uc_select_latch, :rst]
  port :tiup => [:uc_select_latch, :act]
  port :force_t => [:uc_select_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:uc_select_latch, :thold_b]
  port :d_mode => [:uc_select_latch, :d_mode]
  port :pc_iu_sg_0 => [:uc_select_latch, :sg]
  port :delay_lclkr => [:uc_select_latch, :delay_lclkr]
  port :mpw1_b => [:uc_select_latch, :mpw1_b]
  port :mpw2_b => [:uc_select_latch, :mpw2_b]
  port :uc_select_latch_scin => [:uc_select_latch, :scin]
  port :uc_select_d => [:uc_select_latch, :din]
  port [:uc_select_latch, :scout] => :uc_select_latch_scout
  port [:uc_select_latch, :dout] => :uc_select_q

  instance :buffer_valid_latch, TriRlmregP47
  port :vdd => [:buffer_valid_latch, :vd]
  port :gnd => [:buffer_valid_latch, :gd]
  port :clk => [:buffer_valid_latch, :clk]
  port :rst => [:buffer_valid_latch, :rst]
  port :buffer_valid_act => [:buffer_valid_latch, :act]
  port :force_t => [:buffer_valid_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:buffer_valid_latch, :thold_b]
  port :d_mode => [:buffer_valid_latch, :d_mode]
  port :pc_iu_sg_0 => [:buffer_valid_latch, :sg]
  port :delay_lclkr => [:buffer_valid_latch, :delay_lclkr]
  port :mpw1_b => [:buffer_valid_latch, :mpw1_b]
  port :mpw2_b => [:buffer_valid_latch, :mpw2_b]
  port :buffer_valid_latch_scin => [:buffer_valid_latch, :scin]
  port :buffer_valid_d => [:buffer_valid_latch, :din]
  port [:buffer_valid_latch, :scout] => :buffer_valid_latch_scout
  port [:buffer_valid_latch, :dout] => :buffer_valid_latch_dout

  instance :buffer_head_latch, TriRlmregP286
  port :vdd => [:buffer_head_latch, :vd]
  port :gnd => [:buffer_head_latch, :gd]
  port :clk => [:buffer_head_latch, :clk]
  port :rst => [:buffer_head_latch, :rst]
  port :buffer_head_act => [:buffer_head_latch, :act]
  port :force_t => [:buffer_head_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:buffer_head_latch, :thold_b]
  port :d_mode => [:buffer_head_latch, :d_mode]
  port :pc_iu_sg_0 => [:buffer_head_latch, :sg]
  port :delay_lclkr => [:buffer_head_latch, :delay_lclkr]
  port :mpw1_b => [:buffer_head_latch, :mpw1_b]
  port :mpw2_b => [:buffer_head_latch, :mpw2_b]
  port :buffer_head_latch_scin => [:buffer_head_latch, :scin]
  port :buffer_head_d => [:buffer_head_latch, :din]
  port [:buffer_head_latch, :scout] => :buffer_head_latch_scout
  port [:buffer_head_latch, :dout] => :buffer_head_latch_dout

  instance :buffer_tail_latch, TriRlmregP286
  port :vdd => [:buffer_tail_latch, :vd]
  port :gnd => [:buffer_tail_latch, :gd]
  port :clk => [:buffer_tail_latch, :clk]
  port :rst => [:buffer_tail_latch, :rst]
  port :buffer_tail_act => [:buffer_tail_latch, :act]
  port :force_t => [:buffer_tail_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:buffer_tail_latch, :thold_b]
  port :d_mode => [:buffer_tail_latch, :d_mode]
  port :pc_iu_sg_0 => [:buffer_tail_latch, :sg]
  port :delay_lclkr => [:buffer_tail_latch, :delay_lclkr]
  port :mpw1_b => [:buffer_tail_latch, :mpw1_b]
  port :mpw2_b => [:buffer_tail_latch, :mpw2_b]
  port :buffer_tail_latch_scin => [:buffer_tail_latch, :scin]
  port :buffer_tail_d => [:buffer_tail_latch, :din]
  port [:buffer_tail_latch, :scout] => :buffer_tail_latch_scout
  port [:buffer_tail_latch, :dout] => :buffer_tail_latch_dout

  instance :buffer_array_latch, TriRlmregP287
  port :vdd => [:buffer_array_latch, :vd]
  port :gnd => [:buffer_array_latch, :gd]
  port :clk => [:buffer_array_latch, :clk]
  port :rst => [:buffer_array_latch, :rst]
  port :buffer_array_latch_act => [:buffer_array_latch, :act]
  port :force_t => [:buffer_array_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:buffer_array_latch, :thold_b]
  port :d_mode => [:buffer_array_latch, :d_mode]
  port :pc_iu_sg_0 => [:buffer_array_latch, :sg]
  port :delay_lclkr => [:buffer_array_latch, :delay_lclkr]
  port :mpw1_b => [:buffer_array_latch, :mpw1_b]
  port :mpw2_b => [:buffer_array_latch, :mpw2_b]
  port :buffer_array_latch_scin => [:buffer_array_latch, :scin]
  port :buffer_array_d => [:buffer_array_latch, :din]
  port [:buffer_array_latch, :scout] => :buffer_array_latch_scout
  port [:buffer_array_latch, :dout] => :buffer_array_q

  instance :stall_buffer_data0_latch, TriRlmregP288
  port :vdd => [:stall_buffer_data0_latch, :vd]
  port :gnd => [:stall_buffer_data0_latch, :gd]
  port :clk => [:stall_buffer_data0_latch, :clk]
  port :rst => [:stall_buffer_data0_latch, :rst]
  port :stall_buffer_data0_latch_act => [:stall_buffer_data0_latch, :act]
  port :force_t => [:stall_buffer_data0_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_buffer_data0_latch, :thold_b]
  port :d_mode => [:stall_buffer_data0_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_buffer_data0_latch, :sg]
  port :delay_lclkr => [:stall_buffer_data0_latch, :delay_lclkr]
  port :mpw1_b => [:stall_buffer_data0_latch, :mpw1_b]
  port :mpw2_b => [:stall_buffer_data0_latch, :mpw2_b]
  port :stall_buffer_data0_latch_scin => [:stall_buffer_data0_latch, :scin]
  port :stall_buffer_data0_d => [:stall_buffer_data0_latch, :din]
  port [:stall_buffer_data0_latch, :scout] => :stall_buffer_data0_latch_scout
  port [:stall_buffer_data0_latch, :dout] => :stall_buffer_data0_q

  instance :stall_buffer_data1_latch, TriRlmregP288
  port :vdd => [:stall_buffer_data1_latch, :vd]
  port :gnd => [:stall_buffer_data1_latch, :gd]
  port :clk => [:stall_buffer_data1_latch, :clk]
  port :rst => [:stall_buffer_data1_latch, :rst]
  port :stall_buffer_data1_latch_act => [:stall_buffer_data1_latch, :act]
  port :force_t => [:stall_buffer_data1_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_buffer_data1_latch, :thold_b]
  port :d_mode => [:stall_buffer_data1_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_buffer_data1_latch, :sg]
  port :delay_lclkr => [:stall_buffer_data1_latch, :delay_lclkr]
  port :mpw1_b => [:stall_buffer_data1_latch, :mpw1_b]
  port :mpw2_b => [:stall_buffer_data1_latch, :mpw2_b]
  port :stall_buffer_data1_latch_scin => [:stall_buffer_data1_latch, :scin]
  port :stall_buffer_data1_d => [:stall_buffer_data1_latch, :din]
  port [:stall_buffer_data1_latch, :scout] => :stall_buffer_data1_latch_scout
  port [:stall_buffer_data1_latch, :dout] => :stall_buffer_data1_q

  instance :stall_latch, TriRlmregP13
  port :vdd => [:stall_latch, :vd]
  port :gnd => [:stall_latch, :gd]
  port :clk => [:stall_latch, :clk]
  port :rst => [:stall_latch, :rst]
  port :tiup => [:stall_latch, :act]
  port :force_t => [:stall_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:stall_latch, :thold_b]
  port :d_mode => [:stall_latch, :d_mode]
  port :pc_iu_sg_0 => [:stall_latch, :sg]
  port :delay_lclkr => [:stall_latch, :delay_lclkr]
  port :mpw1_b => [:stall_latch, :mpw1_b]
  port :mpw2_b => [:stall_latch, :mpw2_b]
  port :stall_latch_scin => [:stall_latch, :scin]
  port :stall_d => [:stall_latch, :din]
  port [:stall_latch, :scout] => :stall_latch_scout
  port [:stall_latch, :dout] => :stall_q

  instance :iu4_uc_mode_latch, TriRlmregP13
  port :vdd => [:iu4_uc_mode_latch, :vd]
  port :gnd => [:iu4_uc_mode_latch, :gd]
  port :clk => [:iu4_uc_mode_latch, :clk]
  port :rst => [:iu4_uc_mode_latch, :rst]
  port :tiup => [:iu4_uc_mode_latch, :act]
  port :force_t => [:iu4_uc_mode_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_uc_mode_latch, :thold_b]
  port :d_mode => [:iu4_uc_mode_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_uc_mode_latch, :sg]
  port :delay_lclkr => [:iu4_uc_mode_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_uc_mode_latch, :mpw1_b]
  port :mpw2_b => [:iu4_uc_mode_latch, :mpw2_b]
  port :iu4_uc_mode_latch_scin => [:iu4_uc_mode_latch, :scin]
  port :iu4_uc_mode_d => [:iu4_uc_mode_latch, :din]
  port [:iu4_uc_mode_latch, :scout] => :iu4_uc_mode_latch_scout
  port [:iu4_uc_mode_latch, :dout] => :iu4_uc_mode_q

  instance :iu4_0_valid_latch, TriRlmlatchP
  port :vdd => [:iu4_0_valid_latch, :vd]
  port :gnd => [:iu4_0_valid_latch, :gd]
  port :clk => [:iu4_0_valid_latch, :clk]
  port :rst => [:iu4_0_valid_latch, :rst]
  port :tiup => [:iu4_0_valid_latch, :act]
  port :force_t => [:iu4_0_valid_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_0_valid_latch, :thold_b]
  port :d_mode => [:iu4_0_valid_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_0_valid_latch, :sg]
  port :delay_lclkr => [:iu4_0_valid_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_0_valid_latch, :mpw1_b]
  port :mpw2_b => [:iu4_0_valid_latch, :mpw2_b]
  port :iu4_0_valid_latch_scin => [:iu4_0_valid_latch, :scin]
  port :iu4_0_valid_d => [:iu4_0_valid_latch, :din]
  port [:iu4_0_valid_latch, :scout] => :iu4_0_valid_latch_scout
  port [:iu4_0_valid_latch, :dout] => :iu4_0_valid_q

  instance :iu4_0_instr_latch, TriRlmregP233
  port :vdd => [:iu4_0_instr_latch, :vd]
  port :gnd => [:iu4_0_instr_latch, :gd]
  port :clk => [:iu4_0_instr_latch, :clk]
  port :rst => [:iu4_0_instr_latch, :rst]
  port :iu4_0_valid_din => [:iu4_0_instr_latch, :act]
  port :force_t => [:iu4_0_instr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_0_instr_latch, :thold_b]
  port :d_mode => [:iu4_0_instr_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_0_instr_latch, :sg]
  port :delay_lclkr => [:iu4_0_instr_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_0_instr_latch, :mpw1_b]
  port :mpw2_b => [:iu4_0_instr_latch, :mpw2_b]
  port :iu4_0_instr_latch_scin => [:iu4_0_instr_latch, :scin]
  port :iu4_0_instr_d => [:iu4_0_instr_latch, :din]
  port [:iu4_0_instr_latch, :scout] => :iu4_0_instr_latch_scout
  port [:iu4_0_instr_latch, :dout] => :iu4_0_instr_q

  instance :iu4_0_ifar_latch, TriRlmregP30
  port :vdd => [:iu4_0_ifar_latch, :vd]
  port :gnd => [:iu4_0_ifar_latch, :gd]
  port :clk => [:iu4_0_ifar_latch, :clk]
  port :rst => [:iu4_0_ifar_latch, :rst]
  port :iu4_0_valid_din => [:iu4_0_ifar_latch, :act]
  port :force_t => [:iu4_0_ifar_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_0_ifar_latch, :thold_b]
  port :d_mode => [:iu4_0_ifar_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_0_ifar_latch, :sg]
  port :delay_lclkr => [:iu4_0_ifar_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_0_ifar_latch, :mpw1_b]
  port :mpw2_b => [:iu4_0_ifar_latch, :mpw2_b]
  port :iu4_0_ifar_latch_scin => [:iu4_0_ifar_latch, :scin]
  port :iu4_0_ifar_d => [:iu4_0_ifar_latch, :din]
  port [:iu4_0_ifar_latch, :scout] => :iu4_0_ifar_latch_scout
  port [:iu4_0_ifar_latch, :dout] => :iu4_0_ifar_q

  instance :iu4_0_bta_latch, TriRlmregP30
  port :vdd => [:iu4_0_bta_latch, :vd]
  port :gnd => [:iu4_0_bta_latch, :gd]
  port :clk => [:iu4_0_bta_latch, :clk]
  port :rst => [:iu4_0_bta_latch, :rst]
  port :iu4_0_valid_din => [:iu4_0_bta_latch, :act]
  port :force_t => [:iu4_0_bta_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_0_bta_latch, :thold_b]
  port :d_mode => [:iu4_0_bta_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_0_bta_latch, :sg]
  port :delay_lclkr => [:iu4_0_bta_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_0_bta_latch, :mpw1_b]
  port :mpw2_b => [:iu4_0_bta_latch, :mpw2_b]
  port :iu4_0_bta_latch_scin => [:iu4_0_bta_latch, :scin]
  port :iu4_0_bta_d => [:iu4_0_bta_latch, :din]
  port [:iu4_0_bta_latch, :scout] => :iu4_0_bta_latch_scout
  port [:iu4_0_bta_latch, :dout] => :iu4_0_bta_q

  instance :iu4_0_ucode_latch, TriRlmregP22
  port :vdd => [:iu4_0_ucode_latch, :vd]
  port :gnd => [:iu4_0_ucode_latch, :gd]
  port :clk => [:iu4_0_ucode_latch, :clk]
  port :rst => [:iu4_0_ucode_latch, :rst]
  port :iu4_0_valid_din => [:iu4_0_ucode_latch, :act]
  port :force_t => [:iu4_0_ucode_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_0_ucode_latch, :thold_b]
  port :d_mode => [:iu4_0_ucode_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_0_ucode_latch, :sg]
  port :delay_lclkr => [:iu4_0_ucode_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_0_ucode_latch, :mpw1_b]
  port :mpw2_b => [:iu4_0_ucode_latch, :mpw2_b]
  port :iu4_0_ucode_latch_scin => [:iu4_0_ucode_latch, :scin]
  port :iu4_0_ucode_d => [:iu4_0_ucode_latch, :din]
  port [:iu4_0_ucode_latch, :scout] => :iu4_0_ucode_latch_scout
  port [:iu4_0_ucode_latch, :dout] => :iu4_0_ucode_q

  instance :iu4_0_ucode_ext_latch, TriRlmregP14
  port :vdd => [:iu4_0_ucode_ext_latch, :vd]
  port :gnd => [:iu4_0_ucode_ext_latch, :gd]
  port :clk => [:iu4_0_ucode_ext_latch, :clk]
  port :rst => [:iu4_0_ucode_ext_latch, :rst]
  port :iu4_0_valid_din => [:iu4_0_ucode_ext_latch, :act]
  port :force_t => [:iu4_0_ucode_ext_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_0_ucode_ext_latch, :thold_b]
  port :d_mode => [:iu4_0_ucode_ext_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_0_ucode_ext_latch, :sg]
  port :delay_lclkr => [:iu4_0_ucode_ext_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_0_ucode_ext_latch, :mpw1_b]
  port :mpw2_b => [:iu4_0_ucode_ext_latch, :mpw2_b]
  port :iu4_0_ucode_ext_latch_scin => [:iu4_0_ucode_ext_latch, :scin]
  port :iu4_0_ucode_ext_d => [:iu4_0_ucode_ext_latch, :din]
  port [:iu4_0_ucode_ext_latch, :scout] => :iu4_0_ucode_ext_latch_scout
  port [:iu4_0_ucode_ext_latch, :dout] => :iu4_0_ucode_ext_q

  instance :iu4_0_isram_latch, TriRlmlatchP
  port :vdd => [:iu4_0_isram_latch, :vd]
  port :gnd => [:iu4_0_isram_latch, :gd]
  port :clk => [:iu4_0_isram_latch, :clk]
  port :rst => [:iu4_0_isram_latch, :rst]
  port :iu4_0_valid_din => [:iu4_0_isram_latch, :act]
  port :force_t => [:iu4_0_isram_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_0_isram_latch, :thold_b]
  port :d_mode => [:iu4_0_isram_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_0_isram_latch, :sg]
  port :delay_lclkr => [:iu4_0_isram_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_0_isram_latch, :mpw1_b]
  port :mpw2_b => [:iu4_0_isram_latch, :mpw2_b]
  port :iu4_0_isram_latch_scin => [:iu4_0_isram_latch, :scin]
  port :iu4_0_isram_d => [:iu4_0_isram_latch, :din]
  port [:iu4_0_isram_latch, :scout] => :iu4_0_isram_latch_scout
  port [:iu4_0_isram_latch, :dout] => :iu4_0_isram_q

  instance :iu4_0_fuse_val_latch, TriRlmlatchP
  port :vdd => [:iu4_0_fuse_val_latch, :vd]
  port :gnd => [:iu4_0_fuse_val_latch, :gd]
  port :clk => [:iu4_0_fuse_val_latch, :clk]
  port :rst => [:iu4_0_fuse_val_latch, :rst]
  port :tiup => [:iu4_0_fuse_val_latch, :act]
  port :force_t => [:iu4_0_fuse_val_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_0_fuse_val_latch, :thold_b]
  port :d_mode => [:iu4_0_fuse_val_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_0_fuse_val_latch, :sg]
  port :delay_lclkr => [:iu4_0_fuse_val_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_0_fuse_val_latch, :mpw1_b]
  port :mpw2_b => [:iu4_0_fuse_val_latch, :mpw2_b]
  port :iu4_0_fuse_val_latch_scin => [:iu4_0_fuse_val_latch, :scin]
  port :iu4_0_fuse_val_d => [:iu4_0_fuse_val_latch, :din]
  port [:iu4_0_fuse_val_latch, :scout] => :iu4_0_fuse_val_latch_scout
  port [:iu4_0_fuse_val_latch, :dout] => :iu4_0_fuse_val_q

  instance :iu4_0_fuse_data_latch, TriRlmregP26
  port :vdd => [:iu4_0_fuse_data_latch, :vd]
  port :gnd => [:iu4_0_fuse_data_latch, :gd]
  port :clk => [:iu4_0_fuse_data_latch, :clk]
  port :rst => [:iu4_0_fuse_data_latch, :rst]
  port :iu4_0_fuse_val_din => [:iu4_0_fuse_data_latch, :act]
  port :force_t => [:iu4_0_fuse_data_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_0_fuse_data_latch, :thold_b]
  port :d_mode => [:iu4_0_fuse_data_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_0_fuse_data_latch, :sg]
  port :delay_lclkr => [:iu4_0_fuse_data_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_0_fuse_data_latch, :mpw1_b]
  port :mpw2_b => [:iu4_0_fuse_data_latch, :mpw2_b]
  port :iu4_0_fuse_data_latch_scin => [:iu4_0_fuse_data_latch, :scin]
  port :iu4_0_fuse_data_d => [:iu4_0_fuse_data_latch, :din]
  port [:iu4_0_fuse_data_latch, :scout] => :iu4_0_fuse_data_latch_scout
  port [:iu4_0_fuse_data_latch, :dout] => :iu4_0_fuse_data_q

  instance :iu4_1_valid_latch, TriRlmlatchP
  port :vdd => [:iu4_1_valid_latch, :vd]
  port :gnd => [:iu4_1_valid_latch, :gd]
  port :clk => [:iu4_1_valid_latch, :clk]
  port :rst => [:iu4_1_valid_latch, :rst]
  port :tiup => [:iu4_1_valid_latch, :act]
  port :force_t => [:iu4_1_valid_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_1_valid_latch, :thold_b]
  port :d_mode => [:iu4_1_valid_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_1_valid_latch, :sg]
  port :delay_lclkr => [:iu4_1_valid_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_1_valid_latch, :mpw1_b]
  port :mpw2_b => [:iu4_1_valid_latch, :mpw2_b]
  port :iu4_1_valid_latch_scin => [:iu4_1_valid_latch, :scin]
  port :iu4_1_valid_d => [:iu4_1_valid_latch, :din]
  port [:iu4_1_valid_latch, :scout] => :iu4_1_valid_latch_scout
  port [:iu4_1_valid_latch, :dout] => :iu4_1_valid_q

  instance :iu4_1_instr_latch, TriRlmregP233
  port :vdd => [:iu4_1_instr_latch, :vd]
  port :gnd => [:iu4_1_instr_latch, :gd]
  port :clk => [:iu4_1_instr_latch, :clk]
  port :rst => [:iu4_1_instr_latch, :rst]
  port :iu4_1_valid_din => [:iu4_1_instr_latch, :act]
  port :force_t => [:iu4_1_instr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_1_instr_latch, :thold_b]
  port :d_mode => [:iu4_1_instr_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_1_instr_latch, :sg]
  port :delay_lclkr => [:iu4_1_instr_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_1_instr_latch, :mpw1_b]
  port :mpw2_b => [:iu4_1_instr_latch, :mpw2_b]
  port :iu4_1_instr_latch_scin => [:iu4_1_instr_latch, :scin]
  port :iu4_1_instr_d => [:iu4_1_instr_latch, :din]
  port [:iu4_1_instr_latch, :scout] => :iu4_1_instr_latch_scout
  port [:iu4_1_instr_latch, :dout] => :iu4_1_instr_q

  instance :iu4_1_ifar_latch, TriRlmregP30
  port :vdd => [:iu4_1_ifar_latch, :vd]
  port :gnd => [:iu4_1_ifar_latch, :gd]
  port :clk => [:iu4_1_ifar_latch, :clk]
  port :rst => [:iu4_1_ifar_latch, :rst]
  port :iu4_1_valid_din => [:iu4_1_ifar_latch, :act]
  port :force_t => [:iu4_1_ifar_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_1_ifar_latch, :thold_b]
  port :d_mode => [:iu4_1_ifar_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_1_ifar_latch, :sg]
  port :delay_lclkr => [:iu4_1_ifar_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_1_ifar_latch, :mpw1_b]
  port :mpw2_b => [:iu4_1_ifar_latch, :mpw2_b]
  port :iu4_1_ifar_latch_scin => [:iu4_1_ifar_latch, :scin]
  port :iu4_1_ifar_d => [:iu4_1_ifar_latch, :din]
  port [:iu4_1_ifar_latch, :scout] => :iu4_1_ifar_latch_scout
  port [:iu4_1_ifar_latch, :dout] => :iu4_1_ifar_q

  instance :iu4_1_bta_latch, TriRlmregP30
  port :vdd => [:iu4_1_bta_latch, :vd]
  port :gnd => [:iu4_1_bta_latch, :gd]
  port :clk => [:iu4_1_bta_latch, :clk]
  port :rst => [:iu4_1_bta_latch, :rst]
  port :iu4_1_valid_din => [:iu4_1_bta_latch, :act]
  port :force_t => [:iu4_1_bta_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_1_bta_latch, :thold_b]
  port :d_mode => [:iu4_1_bta_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_1_bta_latch, :sg]
  port :delay_lclkr => [:iu4_1_bta_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_1_bta_latch, :mpw1_b]
  port :mpw2_b => [:iu4_1_bta_latch, :mpw2_b]
  port :iu4_1_bta_latch_scin => [:iu4_1_bta_latch, :scin]
  port :iu4_1_bta_d => [:iu4_1_bta_latch, :din]
  port [:iu4_1_bta_latch, :scout] => :iu4_1_bta_latch_scout
  port [:iu4_1_bta_latch, :dout] => :iu4_1_bta_q

  instance :iu4_1_ucode_latch, TriRlmregP22
  port :vdd => [:iu4_1_ucode_latch, :vd]
  port :gnd => [:iu4_1_ucode_latch, :gd]
  port :clk => [:iu4_1_ucode_latch, :clk]
  port :rst => [:iu4_1_ucode_latch, :rst]
  port :iu4_1_valid_din => [:iu4_1_ucode_latch, :act]
  port :force_t => [:iu4_1_ucode_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_1_ucode_latch, :thold_b]
  port :d_mode => [:iu4_1_ucode_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_1_ucode_latch, :sg]
  port :delay_lclkr => [:iu4_1_ucode_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_1_ucode_latch, :mpw1_b]
  port :mpw2_b => [:iu4_1_ucode_latch, :mpw2_b]
  port :iu4_1_ucode_latch_scin => [:iu4_1_ucode_latch, :scin]
  port :iu4_1_ucode_d => [:iu4_1_ucode_latch, :din]
  port [:iu4_1_ucode_latch, :scout] => :iu4_1_ucode_latch_scout
  port [:iu4_1_ucode_latch, :dout] => :iu4_1_ucode_q

  instance :iu4_1_ucode_ext_latch, TriRlmregP14
  port :vdd => [:iu4_1_ucode_ext_latch, :vd]
  port :gnd => [:iu4_1_ucode_ext_latch, :gd]
  port :clk => [:iu4_1_ucode_ext_latch, :clk]
  port :rst => [:iu4_1_ucode_ext_latch, :rst]
  port :iu4_1_valid_din => [:iu4_1_ucode_ext_latch, :act]
  port :force_t => [:iu4_1_ucode_ext_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_1_ucode_ext_latch, :thold_b]
  port :d_mode => [:iu4_1_ucode_ext_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_1_ucode_ext_latch, :sg]
  port :delay_lclkr => [:iu4_1_ucode_ext_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_1_ucode_ext_latch, :mpw1_b]
  port :mpw2_b => [:iu4_1_ucode_ext_latch, :mpw2_b]
  port :iu4_1_ucode_ext_latch_scin => [:iu4_1_ucode_ext_latch, :scin]
  port :iu4_1_ucode_ext_d => [:iu4_1_ucode_ext_latch, :din]
  port [:iu4_1_ucode_ext_latch, :scout] => :iu4_1_ucode_ext_latch_scout
  port [:iu4_1_ucode_ext_latch, :dout] => :iu4_1_ucode_ext_q

  instance :iu4_1_isram_latch, TriRlmlatchP
  port :vdd => [:iu4_1_isram_latch, :vd]
  port :gnd => [:iu4_1_isram_latch, :gd]
  port :clk => [:iu4_1_isram_latch, :clk]
  port :rst => [:iu4_1_isram_latch, :rst]
  port :iu4_1_valid_din => [:iu4_1_isram_latch, :act]
  port :force_t => [:iu4_1_isram_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_1_isram_latch, :thold_b]
  port :d_mode => [:iu4_1_isram_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_1_isram_latch, :sg]
  port :delay_lclkr => [:iu4_1_isram_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_1_isram_latch, :mpw1_b]
  port :mpw2_b => [:iu4_1_isram_latch, :mpw2_b]
  port :iu4_1_isram_latch_scin => [:iu4_1_isram_latch, :scin]
  port :iu4_1_isram_d => [:iu4_1_isram_latch, :din]
  port [:iu4_1_isram_latch, :scout] => :iu4_1_isram_latch_scout
  port [:iu4_1_isram_latch, :dout] => :iu4_1_isram_q

  instance :iu4_1_fuse_val_latch, TriRlmlatchP
  port :vdd => [:iu4_1_fuse_val_latch, :vd]
  port :gnd => [:iu4_1_fuse_val_latch, :gd]
  port :clk => [:iu4_1_fuse_val_latch, :clk]
  port :rst => [:iu4_1_fuse_val_latch, :rst]
  port :tiup => [:iu4_1_fuse_val_latch, :act]
  port :force_t => [:iu4_1_fuse_val_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_1_fuse_val_latch, :thold_b]
  port :d_mode => [:iu4_1_fuse_val_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_1_fuse_val_latch, :sg]
  port :delay_lclkr => [:iu4_1_fuse_val_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_1_fuse_val_latch, :mpw1_b]
  port :mpw2_b => [:iu4_1_fuse_val_latch, :mpw2_b]
  port :iu4_1_fuse_val_latch_scin => [:iu4_1_fuse_val_latch, :scin]
  port :iu4_1_fuse_val_d => [:iu4_1_fuse_val_latch, :din]
  port [:iu4_1_fuse_val_latch, :scout] => :iu4_1_fuse_val_latch_scout
  port [:iu4_1_fuse_val_latch, :dout] => :iu4_1_fuse_val_q

  instance :iu4_1_fuse_data_latch, TriRlmregP26
  port :vdd => [:iu4_1_fuse_data_latch, :vd]
  port :gnd => [:iu4_1_fuse_data_latch, :gd]
  port :clk => [:iu4_1_fuse_data_latch, :clk]
  port :rst => [:iu4_1_fuse_data_latch, :rst]
  port :iu4_1_fuse_val_din => [:iu4_1_fuse_data_latch, :act]
  port :force_t => [:iu4_1_fuse_data_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu4_1_fuse_data_latch, :thold_b]
  port :d_mode => [:iu4_1_fuse_data_latch, :d_mode]
  port :pc_iu_sg_0 => [:iu4_1_fuse_data_latch, :sg]
  port :delay_lclkr => [:iu4_1_fuse_data_latch, :delay_lclkr]
  port :mpw1_b => [:iu4_1_fuse_data_latch, :mpw1_b]
  port :mpw2_b => [:iu4_1_fuse_data_latch, :mpw2_b]
  port :iu4_1_fuse_data_latch_scin => [:iu4_1_fuse_data_latch, :scin]
  port :iu4_1_fuse_data_d => [:iu4_1_fuse_data_latch, :din]
  port [:iu4_1_fuse_data_latch, :scout] => :iu4_1_fuse_data_latch_scout
  port [:iu4_1_fuse_data_latch, :dout] => :iu4_1_fuse_data_q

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
  port [:cp_flush_latch, :dout] => :cp_flush_q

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
  port [:br_iu_redirect_latch, :dout] => :br_iu_redirect_q

  instance :cp_flush_into_uc_latch, TriRlmregP13
  port :vdd => [:cp_flush_into_uc_latch, :vd]
  port :gnd => [:cp_flush_into_uc_latch, :gd]
  port :clk => [:cp_flush_into_uc_latch, :clk]
  port :rst => [:cp_flush_into_uc_latch, :rst]
  port :tiup => [:cp_flush_into_uc_latch, :act]
  port :force_t => [:cp_flush_into_uc_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:cp_flush_into_uc_latch, :thold_b]
  port :d_mode => [:cp_flush_into_uc_latch, :d_mode]
  port :pc_iu_sg_0 => [:cp_flush_into_uc_latch, :sg]
  port :delay_lclkr => [:cp_flush_into_uc_latch, :delay_lclkr]
  port :mpw1_b => [:cp_flush_into_uc_latch, :mpw1_b]
  port :mpw2_b => [:cp_flush_into_uc_latch, :mpw2_b]
  port :cp_flush_into_uc_latch_scin => [:cp_flush_into_uc_latch, :scin]
  port :cp_flush_into_uc_delay_d => [:cp_flush_into_uc_latch, :din]
  port [:cp_flush_into_uc_latch, :scout] => :cp_flush_into_uc_latch_scout
  port [:cp_flush_into_uc_latch, :dout] => :cp_flush_into_uc_delay_q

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
    ibuf_0_q <= buffer_data_q_1759_1650
    ibuf_1_q <= buffer_data_q_1649_1540
    ibuf_2_q <= buffer_data_q_1539_1430
    ibuf_3_q <= buffer_data_q_1429_1320
    ibuf_4_q <= buffer_data_q_1319_1210
    ibuf_5_q <= buffer_data_q_1209_1100
    ibuf_6_q <= buffer_data_q_1099_990
    ibuf_7_q <= buffer_data_q_989_880
    ibuf_8_q <= buffer_data_q_879_770
    ibuf_9_q <= buffer_data_q_769_660
    ibuf_10_q <= buffer_data_q_659_550
    ibuf_11_q <= buffer_data_q_549_440
    ibuf_12_q <= buffer_data_q_439_330
    ibuf_13_q <= buffer_data_q_329_220
    ibuf_14_q <= buffer_data_q_219_110
    ibuf_15_q <= buffer_data_q_109_0
    tiup <= lit(1, width: 1)
    cp_flush_d <= (cp_iu_iu3_flush | uc_ib_iu3_flush_all)
    br_iu_redirect_d <= (br_iu_redirect & (~cp_flush_q))
    cp_flush_into_uc_delay_d <= cat(cp_flush_into_uc, (cp_flush_into_uc_delay_q[1] & (~cp_iu_iu3_flush)))
    iu3_val <= (bp_ib_iu3_val & (~uc_ib_iu3_invalid))
    ifar_1_ext <= case_expr(bp_ib_iu3_ifar[1..0], {
      2 => lit(3, width: 2),
      1 => lit(2, width: 2)
    }, default: lit(1, width: 2), width: 2)
    ifar_2_ext <= cat(lit(1, width: 1), bp_ib_iu3_ifar[0])
    ifar_3_ext <= lit(3, width: 2)
    buffer_valid_flush <= (cp_flush_q | br_iu_redirect_q)
    buffer_head_d <= mux((buffer_valid_flush == lit(1, width: 1)), lit(0x8000, width: 16), buffer_head_din)
    buffer_tail_d <= mux((buffer_valid_flush == lit(1, width: 1)), lit(0x8000, width: 16), buffer_tail_din)
    buffer_valid_d <= mux((~buffer_valid_flush), buffer_valid_din.resize(32), lit(0, width: 32)).resize(16)
    data0_in <= cat(bp_ib_iu3_0_instr, bp_ib_iu3_bta, bp_ib_iu3_ifar)
    data1_in <= cat(bp_ib_iu3_1_instr, bp_ib_iu3_bta, bp_ib_iu3_ifar[19..2], ifar_1_ext)
    data2_in <= cat(bp_ib_iu3_2_instr, bp_ib_iu3_bta, bp_ib_iu3_ifar[19..2], ifar_2_ext)
    data3_in <= cat(bp_ib_iu3_3_instr, bp_ib_iu3_bta, bp_ib_iu3_ifar[19..2], ifar_3_ext)
    fast_data0 <= cat(bp_ib_iu3_0_instr, bp_ib_iu3_bta, bp_ib_iu3_ifar)
    fast_data1 <= cat(bp_ib_iu3_1_instr, bp_ib_iu3_bta, bp_ib_iu3_ifar[19..2], ifar_1_ext)
    valid_in <= iu3_val
    buffer_valid_act <= ((buffer_valid_flush | valid_in[3]) | (buffer_valid_q[15] & (buffer_advance_1_1 | buffer_advance_0_0)))
    _buffer_valid_din_1 = mux(((buffer_advance_1_1 == lit(1, width: 1)) & (valid_in[3] == lit(0, width: 1))), cat(buffer_valid_q[14..0], lit(0, width: 1)), cat(buffer_valid_q[13..0], lit(0, width: 2)))
    _buffer_valid_din_2 = mux(((buffer_advance_2_2 == lit(1, width: 1)) & (valid_in[3] == lit(0, width: 1))), buffer_valid_q, _buffer_valid_din_1)
    _buffer_valid_din_3 = mux(((buffer_advance_0_0 == lit(1, width: 1)) & (valid_in[3] == lit(1, width: 1))), cat(buffer_valid_q[14..0], lit(0, width: 1)), _buffer_valid_din_2)
    _buffer_valid_din_4 = mux(((buffer_advance_1_1 == lit(1, width: 1)) & (valid_in[3] == lit(1, width: 1))), buffer_valid_q, _buffer_valid_din_3)
    _buffer_valid_din_5 = mux(((buffer_advance_2_2 == lit(1, width: 1)) & (valid_in[3] == lit(1, width: 1))), cat(lit(1, width: 1), buffer_valid_q[15..1]), _buffer_valid_din_4)
    _buffer_valid_din_6 = mux(((buffer_advance_0_0 == lit(1, width: 1)) & (valid_in[2] == lit(1, width: 1))), buffer_valid_q, _buffer_valid_din_5)
    _buffer_valid_din_7 = mux(((buffer_advance_1_1 == lit(1, width: 1)) & (valid_in[2] == lit(1, width: 1))), cat(lit(1, width: 1), buffer_valid_q[15..1]), _buffer_valid_din_6)
    _buffer_valid_din_8 = mux(((buffer_advance_2_2 == lit(1, width: 1)) & (valid_in[2] == lit(1, width: 1))), cat(lit(3, width: 2), buffer_valid_q[15..2]), _buffer_valid_din_7)
    _buffer_valid_din_9 = mux(((buffer_advance_0_0 == lit(1, width: 1)) & (valid_in[1] == lit(1, width: 1))), cat(lit(1, width: 1), buffer_valid_q[15..1]), _buffer_valid_din_8)
    _buffer_valid_din_10 = mux(((buffer_advance_1_1 == lit(1, width: 1)) & (valid_in[1] == lit(1, width: 1))), cat(lit(3, width: 2), buffer_valid_q[15..2]), _buffer_valid_din_9)
    _buffer_valid_din_11 = mux(((buffer_advance_2_2 == lit(1, width: 1)) & (valid_in[1] == lit(1, width: 1))), cat(lit(7, width: 3), buffer_valid_q[15..3]), _buffer_valid_din_10)
    _buffer_valid_din_12 = mux(((buffer_advance_0_0 == lit(1, width: 1)) & (valid_in[0] == lit(1, width: 1))), cat(lit(3, width: 2), buffer_valid_q[15..2]), _buffer_valid_din_11)
    _buffer_valid_din_13 = mux(((buffer_advance_1_1 == lit(1, width: 1)) & (valid_in[0] == lit(1, width: 1))), cat(lit(7, width: 3), buffer_valid_q[15..3]), _buffer_valid_din_12)
    buffer_valid_din <= mux(((buffer_advance_2_2 == lit(1, width: 1)) & (valid_in[0] == lit(1, width: 1))), cat(lit(15, width: 4), buffer_valid_q[15..4]), _buffer_valid_din_13)
    buffer_head_act <= (buffer_valid_flush | valid_in[3])
    _buffer_head_din_14 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (valid_in[3] == lit(1, width: 1))), cat(buffer_head_q[0], buffer_head_q[15..1]), buffer_head_q)
    _buffer_head_din_15 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (valid_in[2] == lit(1, width: 1))), cat(buffer_head_q[1..0], buffer_head_q[15..2]), _buffer_head_din_14)
    _buffer_head_din_16 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (valid_in[1] == lit(1, width: 1))), cat(buffer_head_q[2..0], buffer_head_q[15..3]), _buffer_head_din_15)
    _buffer_head_din_17 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (valid_in[0] == lit(1, width: 1))), cat(buffer_head_q[3..0], buffer_head_q[15..4]), _buffer_head_din_16)
    _buffer_head_din_18 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (valid_in[2] == lit(1, width: 1))), cat(buffer_head_q[0], buffer_head_q[15..1]), _buffer_head_din_17)
    _buffer_head_din_19 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (valid_in[1] == lit(1, width: 1))), cat(buffer_head_q[1..0], buffer_head_q[15..2]), _buffer_head_din_18)
    _buffer_head_din_20 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (valid_in[0] == lit(1, width: 1))), cat(buffer_head_q[2..0], buffer_head_q[15..3]), _buffer_head_din_19)
    _buffer_head_din_21 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (valid_in[1] == lit(1, width: 1))), cat(buffer_head_q[0], buffer_head_q[15..1]), _buffer_head_din_20)
    buffer_head_din <= mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (valid_in[0] == lit(1, width: 1))), cat(buffer_head_q[1..0], buffer_head_q[15..2]), _buffer_head_din_21)
    buffer_tail_act <= (buffer_valid_flush | (buffer_valid_q[15] & (buffer_advance_1_1 | buffer_advance_0_0)))
    _buffer_tail_din_22 = mux(((buffer_advance_1_1 == lit(1, width: 1)) & (buffer_valid_q[15] == lit(1, width: 1))), cat(buffer_tail_q[0], buffer_tail_q[15..1]), buffer_tail_q)
    _buffer_tail_din_23 = mux(((buffer_advance_0_0 == lit(1, width: 1)) & (buffer_valid_q[15] == lit(1, width: 1))), cat(buffer_tail_q[0], buffer_tail_q[15..1]), _buffer_tail_din_22)
    buffer_tail_din <= mux(((buffer_advance_0_0 == lit(1, width: 1)) & (buffer_valid_q[14] == lit(1, width: 1))), cat(buffer_tail_q[1..0], buffer_tail_q[15..2]), _buffer_tail_din_23)
    buffer0_ibuff_data <= buffer0_data_muxed_109_0
    buffer1_ibuff_data <= buffer1_data_muxed_109_0
    buffer0_data <= buffer0_ibuff_data
    buffer1_data <= buffer1_ibuff_data
    iu4_stall <= (iu4_0_valid_q & id_ib_iu4_stall)
    stall_buffer_data0_d <= mux((uc_swap == lit(1, width: 1)), data1_out, mux((buffer_valid_q[15] == lit(1, width: 1)), buffer0_data, fast_data0))
    _stall_buffer_data1_d_24 = mux(((buffer_valid_q[15] == lit(0, width: 1)) & (stall_q[1] == lit(0, width: 1))), fast_data1, fast_data0)
    _stall_buffer_data1_d_25 = mux(((buffer_valid_q[15] == lit(1, width: 1)) & (stall_q[1] == lit(1, width: 1))), buffer0_data, _stall_buffer_data1_d_24)
    stall_buffer_data1_d <= mux(((buffer_valid_q[14] == lit(1, width: 1)) & (stall_q[1] == lit(0, width: 1))), buffer1_data, _stall_buffer_data1_d_25)
    data0_out <= mux((stall_q[1] == lit(1, width: 1)), stall_buffer_data0_q, stall_buffer_data0_d)
    data1_out <= mux((stall_q[0] == lit(1, width: 1)), stall_buffer_data1_q, stall_buffer_data1_d)
    _iu4_0_fuse_val_din_26 = mux(((iu4_0_fuse_val_q == lit(1, width: 1)) & (iu4_0_valid_q == lit(1, width: 1))), lit(0, width: 1), iu4_0_fuse_val_q)
    _iu4_0_fuse_val_din_27 = mux(((fuse_en_0_0 == lit(1, width: 1)) & (iu4_1_valid_q == lit(1, width: 1))), lit(1, width: 1), _iu4_0_fuse_val_din_26)
    iu4_0_fuse_val_din <= mux((uc_select == lit(1, width: 1)), lit(0, width: 1), _iu4_0_fuse_val_din_27)
    iu4_0_fuse_data_din <= mux(((fuse_en_0_0 == lit(1, width: 1)) & (iu4_1_valid_q == lit(1, width: 1))), iu4_1_instr_q[69..38], iu4_0_fuse_data_q)
    iu4_1_fuse_val_din <= ((fuse_en_1_1 & valid_out_1_1) & (~uc_select))
    iu4_1_fuse_data_din <= data0_out[109..78]
    uc_stall <= ((iu4_uc_mode_d[1] | iu4_uc_mode_q[1]) | iu4_uc_mode_q[0])
    uc_select <= reduce_or(iu4_uc_mode_q)
    uc_swap <= ((iu4_0_ucode_q[1] & uc_select_d) & (~uc_select_q))
    uc_select_d <= uc_select
    ib_uc_rdy <= (uc_select & (~iu4_stall))
    ib_rm_rdy <= (~iu4_stall)
    error0_out <= data0_out[56..54]
    error1_out <= data1_out[56..54]
    iu4_0_valid_din <= mux((uc_select == lit(1, width: 1)), uc_ib_val[1], (valid_out_1_1 | rm_ib_iu3_val))
    _iu4_0_instr_din_28 = mux((rm_ib_iu3_val == lit(1, width: 1)), cat(rm_ib_iu3_instr[35..4], lit(0, width: 1).replicate(38)), data0_out[109..40])
    iu4_0_instr_din <= mux((uc_select == lit(1, width: 1)), cat(uc_ib_instr0, lit(0, width: 1).replicate(38)), _iu4_0_instr_din_28)
    iu4_0_bta_din <= data0_out[39..20]
    iu4_0_ifar_din <= mux((uc_select == lit(1, width: 1)), uc_ib_ifar0, data0_out[19..0])
    _iu4_0_ucode_ext_din_29 = (mux(uc_select, uc_ib_ext0.resize(32), lit(0, width: 32)) | mux(rm_ib_iu3_val, rm_ib_iu3_instr[3..0].resize(32), lit(0, width: 32)))
    iu4_0_ucode_ext_din <= _iu4_0_ucode_ext_din_29.resize(4)
    iu4_0_isram_din <= rm_ib_iu3_val
    iu4_1_valid_din <= mux((uc_select == lit(1, width: 1)), uc_ib_val[0], valid_out_0_0)
    iu4_1_instr_din <= mux((uc_select == lit(1, width: 1)), cat(uc_ib_instr1, lit(0, width: 1).replicate(38)), data1_out[109..40])
    iu4_1_bta_din <= data1_out[39..20]
    iu4_1_ifar_din <= mux((uc_select == lit(1, width: 1)), uc_ib_ifar1, data1_out[19..0])
    iu4_1_ucode_ext_din <= mux(uc_select, uc_ib_ext1.resize(32), lit(0, width: 32)).resize(4)
    iu4_1_isram_din <= lit(0, width: 1)
    iu4_uc_mode_d <= mux((buffer_valid_flush == lit(1, width: 1)), lit(0, width: 2), mux((iu4_stall == lit(1, width: 1)), iu4_uc_mode_q, iu4_uc_mode_din))
    iu4_0_valid_d <= mux((buffer_valid_flush == lit(1, width: 1)), lit(0, width: 1), mux((iu4_stall == lit(1, width: 1)), iu4_0_valid_q, iu4_0_valid_din))
    iu4_0_instr_d <= mux((iu4_stall == lit(1, width: 1)), iu4_0_instr_q, iu4_0_instr_din)
    iu4_0_bta_d <= mux((iu4_stall == lit(1, width: 1)), iu4_0_bta_q, iu4_0_bta_din)
    iu4_0_ifar_d <= mux((iu4_stall == lit(1, width: 1)), iu4_0_ifar_q, iu4_0_ifar_din)
    iu4_0_ucode_d <= mux((iu4_stall == lit(1, width: 1)), iu4_0_ucode_q, iu4_0_ucode_din)
    iu4_0_ucode_ext_d <= mux((iu4_stall == lit(1, width: 1)), iu4_0_ucode_ext_q, iu4_0_ucode_ext_din)
    iu4_0_isram_d <= mux((iu4_stall == lit(1, width: 1)), iu4_0_isram_q, iu4_0_isram_din)
    iu4_0_fuse_val_d <= mux((buffer_valid_flush == lit(1, width: 1)), lit(0, width: 1), mux((iu4_stall == lit(1, width: 1)), iu4_0_fuse_val_q, iu4_0_fuse_val_din))
    iu4_0_fuse_data_d <= mux((iu4_stall == lit(1, width: 1)), iu4_0_fuse_data_q, iu4_0_fuse_data_din)
    iu4_1_valid_d <= mux((buffer_valid_flush == lit(1, width: 1)), lit(0, width: 1), mux((iu4_stall == lit(1, width: 1)), iu4_1_valid_q, iu4_1_valid_din))
    iu4_1_instr_d <= mux((iu4_stall == lit(1, width: 1)), iu4_1_instr_q, iu4_1_instr_din)
    iu4_1_bta_d <= mux((iu4_stall == lit(1, width: 1)), iu4_1_bta_q, iu4_1_bta_din)
    iu4_1_ifar_d <= mux((iu4_stall == lit(1, width: 1)), iu4_1_ifar_q, iu4_1_ifar_din)
    iu4_1_ucode_d <= mux((iu4_stall == lit(1, width: 1)), iu4_1_ucode_q, iu4_1_ucode_din)
    iu4_1_ucode_ext_d <= mux((iu4_stall == lit(1, width: 1)), iu4_1_ucode_ext_q, iu4_1_ucode_ext_din)
    iu4_1_isram_d <= mux((iu4_stall == lit(1, width: 1)), iu4_1_isram_q, iu4_1_isram_din)
    iu4_1_fuse_val_d <= mux((buffer_valid_flush == lit(1, width: 1)), lit(0, width: 1), mux((iu4_stall == lit(1, width: 1)), iu4_1_fuse_val_q, iu4_1_fuse_val_din))
    iu4_1_fuse_data_d <= mux((iu4_stall == lit(1, width: 1)), iu4_1_fuse_data_q, iu4_1_fuse_data_din)
    ib_id_iu4_0_valid <= iu4_0_valid_q
    ib_id_iu4_0_instr <= iu4_0_instr_q
    ib_id_iu4_0_ucode <= iu4_0_ucode_q
    ib_id_iu4_0_ucode_ext <= iu4_0_ucode_ext_q
    ib_id_iu4_0_bta <= iu4_0_bta_q
    ib_id_iu4_0_ifar <= iu4_0_ifar_q
    ib_id_iu4_0_isram <= iu4_0_isram_q
    ib_id_iu4_0_fuse_val <= iu4_0_fuse_val_q
    ib_id_iu4_0_fuse_data <= iu4_0_fuse_data_q
    ib_id_iu4_1_valid <= iu4_1_valid_q
    ib_id_iu4_1_instr <= iu4_1_instr_q
    ib_id_iu4_1_ucode <= iu4_1_ucode_q
    ib_id_iu4_1_ucode_ext <= iu4_1_ucode_ext_q
    ib_id_iu4_1_bta <= iu4_1_bta_q
    ib_id_iu4_1_ifar <= iu4_1_ifar_q
    ib_id_iu4_1_isram <= iu4_1_isram_q
    ib_id_iu4_1_fuse_val <= iu4_1_fuse_val_q
    ib_id_iu4_1_fuse_data <= iu4_1_fuse_data_q
    _siv_30 = cat(
      buffer_valid_latch_scout, buffer_head_latch_scout, buffer_tail_latch_scout,
      buffer_array_latch_scout, stall_latch_scout, stall_buffer_data0_latch_scout,
      stall_buffer_data1_latch_scout, iu4_uc_mode_latch_scout, iu4_0_valid_latch_scout,
      iu4_0_instr_latch_scout, iu4_0_ifar_latch_scout, iu4_0_bta_latch_scout, iu4_0_ucode_latch_scout,
      iu4_0_ucode_ext_latch_scout, iu4_0_isram_latch_scout, iu4_0_fuse_val_latch_scout,
      iu4_0_fuse_data_latch_scout, iu4_1_valid_latch_scout, iu4_1_instr_latch_scout,
      iu4_1_ifar_latch_scout, iu4_1_bta_latch_scout, iu4_1_ucode_latch_scout,
      iu4_1_ucode_ext_latch_scout, iu4_1_isram_latch_scout, iu4_1_fuse_val_latch_scout,
      iu4_1_fuse_data_latch_scout, cp_flush_latch_scout, br_iu_redirect_latch_scout,
      cp_flush_into_uc_latch_scout
    )
    siv <= cat(_siv_30, scan_in)
    scan_out <= uc_select_latch_scout
    uc_select_latch_scin <= buffer_valid_latch_scout[15]
    buffer_valid_latch_scin <= cat(buffer_valid_latch_scout[14..0], buffer_head_latch_scout[15])
    buffer_valid_q <= buffer_valid_latch_dout
    buffer_head_latch_scin <= cat(buffer_head_latch_scout[14..0], buffer_tail_latch_scout[15])
    buffer_head_q <= buffer_head_latch_dout
    buffer_tail_latch_scin <= cat(buffer_tail_latch_scout[14..0], buffer_array_latch_scout[1759])
    buffer_tail_q <= buffer_tail_latch_dout
    buffer_array_latch_act <= iu3_val[3]
    buffer_array_latch_scin <= cat(buffer_array_latch_scout[1758..0], stall_latch_scout[1])
    stall_buffer_data0_latch_act <= stall_buffer_act_1_1
    stall_buffer_data0_latch_scin <= cat(stall_buffer_data0_latch_scout[108..0], stall_buffer_data1_latch_scout[109])
    stall_buffer_data1_latch_act <= stall_buffer_act_0_0
    stall_buffer_data1_latch_scin <= cat(stall_buffer_data1_latch_scout[108..0], iu4_uc_mode_latch_scout[1])
    stall_latch_scin <= cat(stall_latch_scout[0], stall_buffer_data0_latch_scout[109])
    iu4_uc_mode_latch_scin <= cat(iu4_uc_mode_latch_scout[0], iu4_0_valid_latch_scout)
    iu4_0_valid_latch_scin <= iu4_0_instr_latch_scout[69]
    iu4_0_instr_latch_scin <= cat(iu4_0_instr_latch_scout[68..0], iu4_0_ifar_latch_scout[19])
    iu4_0_ifar_latch_scin <= cat(iu4_0_ifar_latch_scout[18..0], iu4_0_bta_latch_scout[19])
    iu4_0_bta_latch_scin <= cat(iu4_0_bta_latch_scout[18..0], iu4_0_ucode_latch_scout[2])
    iu4_0_ucode_latch_scin <= cat(iu4_0_ucode_latch_scout[1..0], iu4_0_ucode_ext_latch_scout[3])
    iu4_0_ucode_ext_latch_scin <= cat(iu4_0_ucode_ext_latch_scout[2..0], iu4_0_isram_latch_scout)
    iu4_0_isram_latch_scin <= iu4_0_fuse_val_latch_scout
    iu4_0_fuse_val_latch_scin <= iu4_0_fuse_data_latch_scout[31]
    iu4_0_fuse_data_latch_scin <= cat(iu4_0_fuse_data_latch_scout[30..0], iu4_1_valid_latch_scout)
    iu4_1_valid_latch_scin <= iu4_1_instr_latch_scout[69]
    iu4_1_instr_latch_scin <= cat(iu4_1_instr_latch_scout[68..0], iu4_1_ifar_latch_scout[19])
    iu4_1_ifar_latch_scin <= cat(iu4_1_ifar_latch_scout[18..0], iu4_1_bta_latch_scout[19])
    iu4_1_bta_latch_scin <= cat(iu4_1_bta_latch_scout[18..0], iu4_1_ucode_latch_scout[2])
    iu4_1_ucode_latch_scin <= cat(iu4_1_ucode_latch_scout[1..0], iu4_1_ucode_ext_latch_scout[3])
    iu4_1_ucode_ext_latch_scin <= cat(iu4_1_ucode_ext_latch_scout[2..0], iu4_1_isram_latch_scout)
    iu4_1_isram_latch_scin <= iu4_1_fuse_val_latch_scout
    iu4_1_fuse_val_latch_scin <= iu4_1_fuse_data_latch_scout[31]
    iu4_1_fuse_data_latch_scin <= cat(iu4_1_fuse_data_latch_scout[30..0], cp_flush_latch_scout)
    cp_flush_latch_scin <= br_iu_redirect_latch_scout
    br_iu_redirect_latch_scin <= cp_flush_into_uc_latch_scout[1]
    cp_flush_into_uc_latch_scin <= cat(cp_flush_into_uc_latch_scout[0], scan_in)
    perv_2to1_reg_din <= cat(pc_iu_func_sl_thold_2, pc_iu_sg_2)
    pc_iu_sg_1 <= perv_2to1_reg_q[0]
    pc_iu_func_sl_thold_1 <= perv_2to1_reg_q[1]
    perv_1to0_reg_din <= cat(pc_iu_func_sl_thold_1, pc_iu_sg_1)
    pc_iu_sg_0 <= perv_1to0_reg_q[0]
    pc_iu_func_sl_thold_0 <= perv_1to0_reg_q[1]
    buffer_advance_0_0 <= ((~stall_q[1]) & (~stall_q[0]))
    buffer_advance_1_1 <= (stall_q[1] & (~stall_q[0]))
    buffer_advance_2_2 <= stall_q[0]
    buffer_advance <= cat(buffer_advance_2_2, buffer_advance_1_1, buffer_advance_0_0)
    buffer_bypass_0_0 <= ((buffer_advance_0_0 == lit(1, width: 1)) & (buffer_valid_q[15] == lit(0, width: 1)))
    _buffer_bypass_1_1_31 = (((buffer_advance_0_0 == lit(1, width: 1)) & (buffer_valid_q[15] == lit(1, width: 1))) & (buffer_valid_q[14] == lit(0, width: 1)))
    buffer_bypass_1_1 <= (_buffer_bypass_1_1_31 | ((buffer_advance_1_1 == lit(1, width: 1)) & (buffer_valid_q[15] == lit(0, width: 1))))
    _buffer_bypass_2_2_32 = (((buffer_advance_0_0 == lit(1, width: 1)) & (buffer_valid_q[14] == lit(1, width: 1))) | ((buffer_advance_1_1 == lit(1, width: 1)) & (buffer_valid_q[15] == lit(1, width: 1))))
    buffer_bypass_2_2 <= (_buffer_bypass_2_2_32 | (buffer_advance_2_2 == lit(1, width: 1)))
    buffer_bypass <= cat(buffer_bypass_2_2, buffer_bypass_1_1, buffer_bypass_0_0)
    _buffer_data_din_109_0_33 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[1] == lit(1, width: 1))), data3_in, buffer_data_q_109_0)
    _buffer_data_din_109_0_34 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[0] == lit(1, width: 1))), data2_in, _buffer_data_din_109_0_33)
    _buffer_data_din_109_0_35 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[2] == lit(1, width: 1))), data3_in, _buffer_data_din_109_0_34)
    _buffer_data_din_109_0_36 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[1] == lit(1, width: 1))), data2_in, _buffer_data_din_109_0_35)
    _buffer_data_din_109_0_37 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[0] == lit(1, width: 1))), data1_in, _buffer_data_din_109_0_36)
    _buffer_data_din_109_0_38 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[3] == lit(1, width: 1))), data3_in, _buffer_data_din_109_0_37)
    _buffer_data_din_109_0_39 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[2] == lit(1, width: 1))), data2_in, _buffer_data_din_109_0_38)
    _buffer_data_din_109_0_40 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[1] == lit(1, width: 1))), data1_in, _buffer_data_din_109_0_39)
    buffer_data_din_109_0 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[0] == lit(1, width: 1))), data0_in, _buffer_data_din_109_0_40)
    _buffer_data_din_219_110_41 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[2] == lit(1, width: 1))), data3_in, buffer_data_q_219_110)
    _buffer_data_din_219_110_42 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[1] == lit(1, width: 1))), data2_in, _buffer_data_din_219_110_41)
    _buffer_data_din_219_110_43 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[3] == lit(1, width: 1))), data3_in, _buffer_data_din_219_110_42)
    _buffer_data_din_219_110_44 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[2] == lit(1, width: 1))), data2_in, _buffer_data_din_219_110_43)
    _buffer_data_din_219_110_45 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[1] == lit(1, width: 1))), data1_in, _buffer_data_din_219_110_44)
    _buffer_data_din_219_110_46 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[4] == lit(1, width: 1))), data3_in, _buffer_data_din_219_110_45)
    _buffer_data_din_219_110_47 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[3] == lit(1, width: 1))), data2_in, _buffer_data_din_219_110_46)
    _buffer_data_din_219_110_48 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[2] == lit(1, width: 1))), data1_in, _buffer_data_din_219_110_47)
    buffer_data_din_219_110 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[1] == lit(1, width: 1))), data0_in, _buffer_data_din_219_110_48)
    _buffer_data_din_329_220_49 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[3] == lit(1, width: 1))), data3_in, buffer_data_q_329_220)
    _buffer_data_din_329_220_50 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[2] == lit(1, width: 1))), data2_in, _buffer_data_din_329_220_49)
    _buffer_data_din_329_220_51 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[4] == lit(1, width: 1))), data3_in, _buffer_data_din_329_220_50)
    _buffer_data_din_329_220_52 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[3] == lit(1, width: 1))), data2_in, _buffer_data_din_329_220_51)
    _buffer_data_din_329_220_53 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[2] == lit(1, width: 1))), data1_in, _buffer_data_din_329_220_52)
    _buffer_data_din_329_220_54 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[5] == lit(1, width: 1))), data3_in, _buffer_data_din_329_220_53)
    _buffer_data_din_329_220_55 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[4] == lit(1, width: 1))), data2_in, _buffer_data_din_329_220_54)
    _buffer_data_din_329_220_56 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[3] == lit(1, width: 1))), data1_in, _buffer_data_din_329_220_55)
    buffer_data_din_329_220 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[2] == lit(1, width: 1))), data0_in, _buffer_data_din_329_220_56)
    _buffer_data_din_439_330_57 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[4] == lit(1, width: 1))), data3_in, buffer_data_q_439_330)
    _buffer_data_din_439_330_58 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[3] == lit(1, width: 1))), data2_in, _buffer_data_din_439_330_57)
    _buffer_data_din_439_330_59 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[5] == lit(1, width: 1))), data3_in, _buffer_data_din_439_330_58)
    _buffer_data_din_439_330_60 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[4] == lit(1, width: 1))), data2_in, _buffer_data_din_439_330_59)
    _buffer_data_din_439_330_61 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[3] == lit(1, width: 1))), data1_in, _buffer_data_din_439_330_60)
    _buffer_data_din_439_330_62 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[6] == lit(1, width: 1))), data3_in, _buffer_data_din_439_330_61)
    _buffer_data_din_439_330_63 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[5] == lit(1, width: 1))), data2_in, _buffer_data_din_439_330_62)
    _buffer_data_din_439_330_64 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[4] == lit(1, width: 1))), data1_in, _buffer_data_din_439_330_63)
    buffer_data_din_439_330 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[3] == lit(1, width: 1))), data0_in, _buffer_data_din_439_330_64)
    _buffer_data_din_549_440_65 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[5] == lit(1, width: 1))), data3_in, buffer_data_q_549_440)
    _buffer_data_din_549_440_66 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[4] == lit(1, width: 1))), data2_in, _buffer_data_din_549_440_65)
    _buffer_data_din_549_440_67 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[6] == lit(1, width: 1))), data3_in, _buffer_data_din_549_440_66)
    _buffer_data_din_549_440_68 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[5] == lit(1, width: 1))), data2_in, _buffer_data_din_549_440_67)
    _buffer_data_din_549_440_69 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[4] == lit(1, width: 1))), data1_in, _buffer_data_din_549_440_68)
    _buffer_data_din_549_440_70 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[7] == lit(1, width: 1))), data3_in, _buffer_data_din_549_440_69)
    _buffer_data_din_549_440_71 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[6] == lit(1, width: 1))), data2_in, _buffer_data_din_549_440_70)
    _buffer_data_din_549_440_72 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[5] == lit(1, width: 1))), data1_in, _buffer_data_din_549_440_71)
    buffer_data_din_549_440 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[4] == lit(1, width: 1))), data0_in, _buffer_data_din_549_440_72)
    _buffer_data_din_659_550_73 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[6] == lit(1, width: 1))), data3_in, buffer_data_q_659_550)
    _buffer_data_din_659_550_74 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[5] == lit(1, width: 1))), data2_in, _buffer_data_din_659_550_73)
    _buffer_data_din_659_550_75 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[7] == lit(1, width: 1))), data3_in, _buffer_data_din_659_550_74)
    _buffer_data_din_659_550_76 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[6] == lit(1, width: 1))), data2_in, _buffer_data_din_659_550_75)
    _buffer_data_din_659_550_77 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[5] == lit(1, width: 1))), data1_in, _buffer_data_din_659_550_76)
    _buffer_data_din_659_550_78 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[8] == lit(1, width: 1))), data3_in, _buffer_data_din_659_550_77)
    _buffer_data_din_659_550_79 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[7] == lit(1, width: 1))), data2_in, _buffer_data_din_659_550_78)
    _buffer_data_din_659_550_80 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[6] == lit(1, width: 1))), data1_in, _buffer_data_din_659_550_79)
    buffer_data_din_659_550 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[5] == lit(1, width: 1))), data0_in, _buffer_data_din_659_550_80)
    _buffer_data_din_769_660_81 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[7] == lit(1, width: 1))), data3_in, buffer_data_q_769_660)
    _buffer_data_din_769_660_82 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[6] == lit(1, width: 1))), data2_in, _buffer_data_din_769_660_81)
    _buffer_data_din_769_660_83 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[8] == lit(1, width: 1))), data3_in, _buffer_data_din_769_660_82)
    _buffer_data_din_769_660_84 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[7] == lit(1, width: 1))), data2_in, _buffer_data_din_769_660_83)
    _buffer_data_din_769_660_85 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[6] == lit(1, width: 1))), data1_in, _buffer_data_din_769_660_84)
    _buffer_data_din_769_660_86 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[9] == lit(1, width: 1))), data3_in, _buffer_data_din_769_660_85)
    _buffer_data_din_769_660_87 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[8] == lit(1, width: 1))), data2_in, _buffer_data_din_769_660_86)
    _buffer_data_din_769_660_88 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[7] == lit(1, width: 1))), data1_in, _buffer_data_din_769_660_87)
    buffer_data_din_769_660 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[6] == lit(1, width: 1))), data0_in, _buffer_data_din_769_660_88)
    _buffer_data_din_879_770_89 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[8] == lit(1, width: 1))), data3_in, buffer_data_q_879_770)
    _buffer_data_din_879_770_90 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[7] == lit(1, width: 1))), data2_in, _buffer_data_din_879_770_89)
    _buffer_data_din_879_770_91 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[9] == lit(1, width: 1))), data3_in, _buffer_data_din_879_770_90)
    _buffer_data_din_879_770_92 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[8] == lit(1, width: 1))), data2_in, _buffer_data_din_879_770_91)
    _buffer_data_din_879_770_93 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[7] == lit(1, width: 1))), data1_in, _buffer_data_din_879_770_92)
    _buffer_data_din_879_770_94 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[10] == lit(1, width: 1))), data3_in, _buffer_data_din_879_770_93)
    _buffer_data_din_879_770_95 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[9] == lit(1, width: 1))), data2_in, _buffer_data_din_879_770_94)
    _buffer_data_din_879_770_96 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[8] == lit(1, width: 1))), data1_in, _buffer_data_din_879_770_95)
    buffer_data_din_879_770 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[7] == lit(1, width: 1))), data0_in, _buffer_data_din_879_770_96)
    _buffer_data_din_989_880_97 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[9] == lit(1, width: 1))), data3_in, buffer_data_q_989_880)
    _buffer_data_din_989_880_98 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[8] == lit(1, width: 1))), data2_in, _buffer_data_din_989_880_97)
    _buffer_data_din_989_880_99 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[10] == lit(1, width: 1))), data3_in, _buffer_data_din_989_880_98)
    _buffer_data_din_989_880_100 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[9] == lit(1, width: 1))), data2_in, _buffer_data_din_989_880_99)
    _buffer_data_din_989_880_101 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[8] == lit(1, width: 1))), data1_in, _buffer_data_din_989_880_100)
    _buffer_data_din_989_880_102 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[11] == lit(1, width: 1))), data3_in, _buffer_data_din_989_880_101)
    _buffer_data_din_989_880_103 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[10] == lit(1, width: 1))), data2_in, _buffer_data_din_989_880_102)
    _buffer_data_din_989_880_104 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[9] == lit(1, width: 1))), data1_in, _buffer_data_din_989_880_103)
    buffer_data_din_989_880 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[8] == lit(1, width: 1))), data0_in, _buffer_data_din_989_880_104)
    _buffer_data_din_1099_990_105 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[10] == lit(1, width: 1))), data3_in, buffer_data_q_1099_990)
    _buffer_data_din_1099_990_106 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[9] == lit(1, width: 1))), data2_in, _buffer_data_din_1099_990_105)
    _buffer_data_din_1099_990_107 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[11] == lit(1, width: 1))), data3_in, _buffer_data_din_1099_990_106)
    _buffer_data_din_1099_990_108 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[10] == lit(1, width: 1))), data2_in, _buffer_data_din_1099_990_107)
    _buffer_data_din_1099_990_109 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[9] == lit(1, width: 1))), data1_in, _buffer_data_din_1099_990_108)
    _buffer_data_din_1099_990_110 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[12] == lit(1, width: 1))), data3_in, _buffer_data_din_1099_990_109)
    _buffer_data_din_1099_990_111 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[11] == lit(1, width: 1))), data2_in, _buffer_data_din_1099_990_110)
    _buffer_data_din_1099_990_112 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[10] == lit(1, width: 1))), data1_in, _buffer_data_din_1099_990_111)
    buffer_data_din_1099_990 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[9] == lit(1, width: 1))), data0_in, _buffer_data_din_1099_990_112)
    _buffer_data_din_1209_1100_113 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[11] == lit(1, width: 1))), data3_in, buffer_data_q_1209_1100)
    _buffer_data_din_1209_1100_114 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[10] == lit(1, width: 1))), data2_in, _buffer_data_din_1209_1100_113)
    _buffer_data_din_1209_1100_115 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[12] == lit(1, width: 1))), data3_in, _buffer_data_din_1209_1100_114)
    _buffer_data_din_1209_1100_116 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[11] == lit(1, width: 1))), data2_in, _buffer_data_din_1209_1100_115)
    _buffer_data_din_1209_1100_117 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[10] == lit(1, width: 1))), data1_in, _buffer_data_din_1209_1100_116)
    _buffer_data_din_1209_1100_118 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[13] == lit(1, width: 1))), data3_in, _buffer_data_din_1209_1100_117)
    _buffer_data_din_1209_1100_119 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[12] == lit(1, width: 1))), data2_in, _buffer_data_din_1209_1100_118)
    _buffer_data_din_1209_1100_120 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[11] == lit(1, width: 1))), data1_in, _buffer_data_din_1209_1100_119)
    buffer_data_din_1209_1100 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[10] == lit(1, width: 1))), data0_in, _buffer_data_din_1209_1100_120)
    _buffer_data_din_1319_1210_121 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[12] == lit(1, width: 1))), data3_in, buffer_data_q_1319_1210)
    _buffer_data_din_1319_1210_122 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[11] == lit(1, width: 1))), data2_in, _buffer_data_din_1319_1210_121)
    _buffer_data_din_1319_1210_123 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[13] == lit(1, width: 1))), data3_in, _buffer_data_din_1319_1210_122)
    _buffer_data_din_1319_1210_124 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[12] == lit(1, width: 1))), data2_in, _buffer_data_din_1319_1210_123)
    _buffer_data_din_1319_1210_125 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[11] == lit(1, width: 1))), data1_in, _buffer_data_din_1319_1210_124)
    _buffer_data_din_1319_1210_126 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[14] == lit(1, width: 1))), data3_in, _buffer_data_din_1319_1210_125)
    _buffer_data_din_1319_1210_127 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[13] == lit(1, width: 1))), data2_in, _buffer_data_din_1319_1210_126)
    _buffer_data_din_1319_1210_128 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[12] == lit(1, width: 1))), data1_in, _buffer_data_din_1319_1210_127)
    buffer_data_din_1319_1210 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[11] == lit(1, width: 1))), data0_in, _buffer_data_din_1319_1210_128)
    _buffer_data_din_1429_1320_129 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[13] == lit(1, width: 1))), data3_in, buffer_data_q_1429_1320)
    _buffer_data_din_1429_1320_130 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[12] == lit(1, width: 1))), data2_in, _buffer_data_din_1429_1320_129)
    _buffer_data_din_1429_1320_131 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[14] == lit(1, width: 1))), data3_in, _buffer_data_din_1429_1320_130)
    _buffer_data_din_1429_1320_132 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[13] == lit(1, width: 1))), data2_in, _buffer_data_din_1429_1320_131)
    _buffer_data_din_1429_1320_133 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[12] == lit(1, width: 1))), data1_in, _buffer_data_din_1429_1320_132)
    _buffer_data_din_1429_1320_134 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[15] == lit(1, width: 1))), data3_in, _buffer_data_din_1429_1320_133)
    _buffer_data_din_1429_1320_135 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[14] == lit(1, width: 1))), data2_in, _buffer_data_din_1429_1320_134)
    _buffer_data_din_1429_1320_136 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[13] == lit(1, width: 1))), data1_in, _buffer_data_din_1429_1320_135)
    buffer_data_din_1429_1320 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[12] == lit(1, width: 1))), data0_in, _buffer_data_din_1429_1320_136)
    _buffer_data_din_1539_1430_137 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[14] == lit(1, width: 1))), data3_in, buffer_data_q_1539_1430)
    _buffer_data_din_1539_1430_138 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[13] == lit(1, width: 1))), data2_in, _buffer_data_din_1539_1430_137)
    _buffer_data_din_1539_1430_139 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[15] == lit(1, width: 1))), data3_in, _buffer_data_din_1539_1430_138)
    _buffer_data_din_1539_1430_140 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[14] == lit(1, width: 1))), data2_in, _buffer_data_din_1539_1430_139)
    _buffer_data_din_1539_1430_141 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[13] == lit(1, width: 1))), data1_in, _buffer_data_din_1539_1430_140)
    _buffer_data_din_1539_1430_142 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[0] == lit(1, width: 1))), data3_in, _buffer_data_din_1539_1430_141)
    _buffer_data_din_1539_1430_143 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[15] == lit(1, width: 1))), data2_in, _buffer_data_din_1539_1430_142)
    _buffer_data_din_1539_1430_144 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[14] == lit(1, width: 1))), data1_in, _buffer_data_din_1539_1430_143)
    buffer_data_din_1539_1430 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[13] == lit(1, width: 1))), data0_in, _buffer_data_din_1539_1430_144)
    _buffer_data_din_1649_1540_145 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[15] == lit(1, width: 1))), data3_in, buffer_data_q_1649_1540)
    _buffer_data_din_1649_1540_146 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[14] == lit(1, width: 1))), data2_in, _buffer_data_din_1649_1540_145)
    _buffer_data_din_1649_1540_147 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[0] == lit(1, width: 1))), data3_in, _buffer_data_din_1649_1540_146)
    _buffer_data_din_1649_1540_148 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[15] == lit(1, width: 1))), data2_in, _buffer_data_din_1649_1540_147)
    _buffer_data_din_1649_1540_149 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[14] == lit(1, width: 1))), data1_in, _buffer_data_din_1649_1540_148)
    _buffer_data_din_1649_1540_150 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[1] == lit(1, width: 1))), data3_in, _buffer_data_din_1649_1540_149)
    _buffer_data_din_1649_1540_151 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[0] == lit(1, width: 1))), data2_in, _buffer_data_din_1649_1540_150)
    _buffer_data_din_1649_1540_152 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[15] == lit(1, width: 1))), data1_in, _buffer_data_din_1649_1540_151)
    buffer_data_din_1649_1540 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[14] == lit(1, width: 1))), data0_in, _buffer_data_din_1649_1540_152)
    _buffer_data_din_1759_1650_153 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[0] == lit(1, width: 1))), data3_in, buffer_data_q_1759_1650)
    _buffer_data_din_1759_1650_154 = mux(((buffer_bypass_0_0 == lit(1, width: 1)) & (buffer_head_q[15] == lit(1, width: 1))), data2_in, _buffer_data_din_1759_1650_153)
    _buffer_data_din_1759_1650_155 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[1] == lit(1, width: 1))), data3_in, _buffer_data_din_1759_1650_154)
    _buffer_data_din_1759_1650_156 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[0] == lit(1, width: 1))), data2_in, _buffer_data_din_1759_1650_155)
    _buffer_data_din_1759_1650_157 = mux(((buffer_bypass_1_1 == lit(1, width: 1)) & (buffer_head_q[15] == lit(1, width: 1))), data1_in, _buffer_data_din_1759_1650_156)
    _buffer_data_din_1759_1650_158 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[2] == lit(1, width: 1))), data3_in, _buffer_data_din_1759_1650_157)
    _buffer_data_din_1759_1650_159 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[1] == lit(1, width: 1))), data2_in, _buffer_data_din_1759_1650_158)
    _buffer_data_din_1759_1650_160 = mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[0] == lit(1, width: 1))), data1_in, _buffer_data_din_1759_1650_159)
    buffer_data_din_1759_1650 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[15] == lit(1, width: 1))), data0_in, _buffer_data_din_1759_1650_160)
    buffer_data_din <= cat(
      buffer_data_din_1759_1650, buffer_data_din_1649_1540, buffer_data_din_1539_1430,
      buffer_data_din_1429_1320, buffer_data_din_1319_1210, buffer_data_din_1209_1100,
      buffer_data_din_1099_990, buffer_data_din_989_880, buffer_data_din_879_770,
      buffer_data_din_769_660, buffer_data_din_659_550, buffer_data_din_549_440,
      buffer_data_din_439_330, buffer_data_din_329_220, buffer_data_din_219_110,
      buffer_data_din_109_0
    )
    buffer_data_d_109_0 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[0] == lit(1, width: 1))), data0_in, _buffer_data_din_109_0_40)
    buffer_data_d_219_110 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[1] == lit(1, width: 1))), data0_in, _buffer_data_din_219_110_48)
    buffer_data_d_329_220 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[2] == lit(1, width: 1))), data0_in, _buffer_data_din_329_220_56)
    buffer_data_d_439_330 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[3] == lit(1, width: 1))), data0_in, _buffer_data_din_439_330_64)
    buffer_data_d_549_440 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[4] == lit(1, width: 1))), data0_in, _buffer_data_din_549_440_72)
    buffer_data_d_659_550 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[5] == lit(1, width: 1))), data0_in, _buffer_data_din_659_550_80)
    buffer_data_d_769_660 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[6] == lit(1, width: 1))), data0_in, _buffer_data_din_769_660_88)
    buffer_data_d_879_770 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[7] == lit(1, width: 1))), data0_in, _buffer_data_din_879_770_96)
    buffer_data_d_989_880 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[8] == lit(1, width: 1))), data0_in, _buffer_data_din_989_880_104)
    buffer_data_d_1099_990 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[9] == lit(1, width: 1))), data0_in, _buffer_data_din_1099_990_112)
    buffer_data_d_1209_1100 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[10] == lit(1, width: 1))), data0_in, _buffer_data_din_1209_1100_120)
    buffer_data_d_1319_1210 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[11] == lit(1, width: 1))), data0_in, _buffer_data_din_1319_1210_128)
    buffer_data_d_1429_1320 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[12] == lit(1, width: 1))), data0_in, _buffer_data_din_1429_1320_136)
    buffer_data_d_1539_1430 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[13] == lit(1, width: 1))), data0_in, _buffer_data_din_1539_1430_144)
    buffer_data_d_1649_1540 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[14] == lit(1, width: 1))), data0_in, _buffer_data_din_1649_1540_152)
    buffer_data_d_1759_1650 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[15] == lit(1, width: 1))), data0_in, _buffer_data_din_1759_1650_160)
    buffer_data_d <= cat(
      buffer_data_d_1759_1650, buffer_data_d_1649_1540, buffer_data_d_1539_1430,
      buffer_data_d_1429_1320, buffer_data_d_1319_1210, buffer_data_d_1209_1100,
      buffer_data_d_1099_990, buffer_data_d_989_880, buffer_data_d_879_770, buffer_data_d_769_660,
      buffer_data_d_659_550, buffer_data_d_549_440, buffer_data_d_439_330, buffer_data_d_329_220,
      buffer_data_d_219_110, buffer_data_d_109_0
    )
    buffer_array_d_109_0 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[0] == lit(1, width: 1))), data0_in, _buffer_data_din_109_0_40)
    buffer_array_d_219_110 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[1] == lit(1, width: 1))), data0_in, _buffer_data_din_219_110_48)
    buffer_array_d_329_220 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[2] == lit(1, width: 1))), data0_in, _buffer_data_din_329_220_56)
    buffer_array_d_439_330 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[3] == lit(1, width: 1))), data0_in, _buffer_data_din_439_330_64)
    buffer_array_d_549_440 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[4] == lit(1, width: 1))), data0_in, _buffer_data_din_549_440_72)
    buffer_array_d_659_550 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[5] == lit(1, width: 1))), data0_in, _buffer_data_din_659_550_80)
    buffer_array_d_769_660 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[6] == lit(1, width: 1))), data0_in, _buffer_data_din_769_660_88)
    buffer_array_d_879_770 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[7] == lit(1, width: 1))), data0_in, _buffer_data_din_879_770_96)
    buffer_array_d_989_880 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[8] == lit(1, width: 1))), data0_in, _buffer_data_din_989_880_104)
    buffer_array_d_1099_990 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[9] == lit(1, width: 1))), data0_in, _buffer_data_din_1099_990_112)
    buffer_array_d_1209_1100 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[10] == lit(1, width: 1))), data0_in, _buffer_data_din_1209_1100_120)
    buffer_array_d_1319_1210 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[11] == lit(1, width: 1))), data0_in, _buffer_data_din_1319_1210_128)
    buffer_array_d_1429_1320 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[12] == lit(1, width: 1))), data0_in, _buffer_data_din_1429_1320_136)
    buffer_array_d_1539_1430 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[13] == lit(1, width: 1))), data0_in, _buffer_data_din_1539_1430_144)
    buffer_array_d_1649_1540 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[14] == lit(1, width: 1))), data0_in, _buffer_data_din_1649_1540_152)
    buffer_array_d_1759_1650 <= mux(((buffer_bypass_2_2 == lit(1, width: 1)) & (buffer_head_q[15] == lit(1, width: 1))), data0_in, _buffer_data_din_1759_1650_160)
    buffer_array_d <= cat(
      buffer_array_d_1759_1650, buffer_array_d_1649_1540, buffer_array_d_1539_1430,
      buffer_array_d_1429_1320, buffer_array_d_1319_1210, buffer_array_d_1209_1100,
      buffer_array_d_1099_990, buffer_array_d_989_880, buffer_array_d_879_770, buffer_array_d_769_660,
      buffer_array_d_659_550, buffer_array_d_549_440, buffer_array_d_439_330, buffer_array_d_329_220,
      buffer_array_d_219_110, buffer_array_d_109_0
    )
    buffer_data_q_109_0 <= buffer_array_q[109..0]
    buffer_data_q_219_110 <= buffer_array_q[219..110]
    buffer_data_q_329_220 <= buffer_array_q[329..220]
    buffer_data_q_439_330 <= buffer_array_q[439..330]
    buffer_data_q_549_440 <= buffer_array_q[549..440]
    buffer_data_q_659_550 <= buffer_array_q[659..550]
    buffer_data_q_769_660 <= buffer_array_q[769..660]
    buffer_data_q_879_770 <= buffer_array_q[879..770]
    buffer_data_q_989_880 <= buffer_array_q[989..880]
    buffer_data_q_1099_990 <= buffer_array_q[1099..990]
    buffer_data_q_1209_1100 <= buffer_array_q[1209..1100]
    buffer_data_q_1319_1210 <= buffer_array_q[1319..1210]
    buffer_data_q_1429_1320 <= buffer_array_q[1429..1320]
    buffer_data_q_1539_1430 <= buffer_array_q[1539..1430]
    buffer_data_q_1649_1540 <= buffer_array_q[1649..1540]
    buffer_data_q_1759_1650 <= buffer_array_q[1759..1650]
    buffer_data_q <= cat(
      buffer_data_q_1759_1650, buffer_data_q_1649_1540, buffer_data_q_1539_1430,
      buffer_data_q_1429_1320, buffer_data_q_1319_1210, buffer_data_q_1209_1100,
      buffer_data_q_1099_990, buffer_data_q_989_880, buffer_data_q_879_770, buffer_data_q_769_660,
      buffer_data_q_659_550, buffer_data_q_549_440, buffer_data_q_439_330, buffer_data_q_329_220,
      buffer_data_q_219_110, buffer_data_q_109_0
    )
    buffer0_data_muxed_109_0 <= (mux(buffer_tail_q[0], buffer_data_q_109_0, lit(0, width: 110)) | buffer0_data_muxed_219_110)
    buffer0_data_muxed_219_110 <= (mux(buffer_tail_q[1], buffer_data_q_219_110, lit(0, width: 110)) | buffer0_data_muxed_329_220)
    buffer0_data_muxed_329_220 <= (mux(buffer_tail_q[2], buffer_data_q_329_220, lit(0, width: 110)) | buffer0_data_muxed_439_330)
    buffer0_data_muxed_439_330 <= (mux(buffer_tail_q[3], buffer_data_q_439_330, lit(0, width: 110)) | buffer0_data_muxed_549_440)
    buffer0_data_muxed_549_440 <= (mux(buffer_tail_q[4], buffer_data_q_549_440, lit(0, width: 110)) | buffer0_data_muxed_659_550)
    buffer0_data_muxed_659_550 <= (mux(buffer_tail_q[5], buffer_data_q_659_550, lit(0, width: 110)) | buffer0_data_muxed_769_660)
    buffer0_data_muxed_769_660 <= (mux(buffer_tail_q[6], buffer_data_q_769_660, lit(0, width: 110)) | buffer0_data_muxed_879_770)
    buffer0_data_muxed_879_770 <= (mux(buffer_tail_q[7], buffer_data_q_879_770, lit(0, width: 110)) | buffer0_data_muxed_989_880)
    buffer0_data_muxed_989_880 <= (mux(buffer_tail_q[8], buffer_data_q_989_880, lit(0, width: 110)) | buffer0_data_muxed_1099_990)
    buffer0_data_muxed_1099_990 <= (mux(buffer_tail_q[9], buffer_data_q_1099_990, lit(0, width: 110)) | buffer0_data_muxed_1209_1100)
    buffer0_data_muxed_1209_1100 <= (mux(buffer_tail_q[10], buffer_data_q_1209_1100, lit(0, width: 110)) | buffer0_data_muxed_1319_1210)
    buffer0_data_muxed_1319_1210 <= (mux(buffer_tail_q[11], buffer_data_q_1319_1210, lit(0, width: 110)) | buffer0_data_muxed_1429_1320)
    buffer0_data_muxed_1429_1320 <= (mux(buffer_tail_q[12], buffer_data_q_1429_1320, lit(0, width: 110)) | buffer0_data_muxed_1539_1430)
    buffer0_data_muxed_1539_1430 <= (mux(buffer_tail_q[13], buffer_data_q_1539_1430, lit(0, width: 110)) | buffer0_data_muxed_1649_1540)
    buffer0_data_muxed_1649_1540 <= (mux(buffer_tail_q[14], buffer_data_q_1649_1540, lit(0, width: 110)) | buffer0_data_muxed_1759_1650)
    buffer0_data_muxed_1759_1650 <= mux(buffer_tail_q[15], buffer_data_q_1759_1650, lit(0, width: 110))
    buffer0_data_muxed <= cat(
      buffer0_data_muxed_1759_1650, buffer0_data_muxed_1649_1540, buffer0_data_muxed_1539_1430,
      buffer0_data_muxed_1429_1320, buffer0_data_muxed_1319_1210, buffer0_data_muxed_1209_1100,
      buffer0_data_muxed_1099_990, buffer0_data_muxed_989_880, buffer0_data_muxed_879_770,
      buffer0_data_muxed_769_660, buffer0_data_muxed_659_550, buffer0_data_muxed_549_440,
      buffer0_data_muxed_439_330, buffer0_data_muxed_329_220, buffer0_data_muxed_219_110,
      buffer0_data_muxed_109_0
    )
    buffer1_data_muxed_109_0 <= (mux(buffer_tail_q[1], buffer_data_q_109_0, lit(0, width: 110)) | buffer1_data_muxed_219_110)
    buffer1_data_muxed_219_110 <= (mux(buffer_tail_q[2], buffer_data_q_219_110, lit(0, width: 110)) | buffer1_data_muxed_329_220)
    buffer1_data_muxed_329_220 <= (mux(buffer_tail_q[3], buffer_data_q_329_220, lit(0, width: 110)) | buffer1_data_muxed_439_330)
    buffer1_data_muxed_439_330 <= (mux(buffer_tail_q[4], buffer_data_q_439_330, lit(0, width: 110)) | buffer1_data_muxed_549_440)
    buffer1_data_muxed_549_440 <= (mux(buffer_tail_q[5], buffer_data_q_549_440, lit(0, width: 110)) | buffer1_data_muxed_659_550)
    buffer1_data_muxed_659_550 <= (mux(buffer_tail_q[6], buffer_data_q_659_550, lit(0, width: 110)) | buffer1_data_muxed_769_660)
    buffer1_data_muxed_769_660 <= (mux(buffer_tail_q[7], buffer_data_q_769_660, lit(0, width: 110)) | buffer1_data_muxed_879_770)
    buffer1_data_muxed_879_770 <= (mux(buffer_tail_q[8], buffer_data_q_879_770, lit(0, width: 110)) | buffer1_data_muxed_989_880)
    buffer1_data_muxed_989_880 <= (mux(buffer_tail_q[9], buffer_data_q_989_880, lit(0, width: 110)) | buffer1_data_muxed_1099_990)
    buffer1_data_muxed_1099_990 <= (mux(buffer_tail_q[10], buffer_data_q_1099_990, lit(0, width: 110)) | buffer1_data_muxed_1209_1100)
    buffer1_data_muxed_1209_1100 <= (mux(buffer_tail_q[11], buffer_data_q_1209_1100, lit(0, width: 110)) | buffer1_data_muxed_1319_1210)
    buffer1_data_muxed_1319_1210 <= (mux(buffer_tail_q[12], buffer_data_q_1319_1210, lit(0, width: 110)) | buffer1_data_muxed_1429_1320)
    buffer1_data_muxed_1429_1320 <= (mux(buffer_tail_q[13], buffer_data_q_1429_1320, lit(0, width: 110)) | buffer1_data_muxed_1539_1430)
    buffer1_data_muxed_1539_1430 <= (mux(buffer_tail_q[14], buffer_data_q_1539_1430, lit(0, width: 110)) | buffer1_data_muxed_1649_1540)
    buffer1_data_muxed_1649_1540 <= (mux(buffer_tail_q[15], buffer_data_q_1649_1540, lit(0, width: 110)) | buffer1_data_muxed_1759_1650)
    buffer1_data_muxed_1759_1650 <= mux(buffer_tail_q[0], buffer_data_q_1759_1650, lit(0, width: 110))
    buffer1_data_muxed <= cat(
      buffer1_data_muxed_1759_1650, buffer1_data_muxed_1649_1540, buffer1_data_muxed_1539_1430,
      buffer1_data_muxed_1429_1320, buffer1_data_muxed_1319_1210, buffer1_data_muxed_1209_1100,
      buffer1_data_muxed_1099_990, buffer1_data_muxed_989_880, buffer1_data_muxed_879_770,
      buffer1_data_muxed_769_660, buffer1_data_muxed_659_550, buffer1_data_muxed_549_440,
      buffer1_data_muxed_439_330, buffer1_data_muxed_329_220, buffer1_data_muxed_219_110,
      buffer1_data_muxed_109_0
    )
    ib_ic_need_fetch_0_0 <= (~buffer_valid_q[3])
    ib_ic_need_fetch_1_1 <= (~buffer_valid_q[7])
    ib_ic_need_fetch_2_2 <= (~buffer_valid_q[11])
    ib_ic_need_fetch_3_3 <= (~buffer_valid_q[15])
    ib_ic_need_fetch <= cat(ib_ic_need_fetch_3_3, ib_ic_need_fetch_2_2, ib_ic_need_fetch_1_1, ib_ic_need_fetch_0_0)
    valid_int_0_0 <= mux((stall_q[1] == lit(0, width: 1)), ((((buffer_valid_q[15] & iu3_val[3]) | buffer_valid_q[14]) | iu3_val[2]) | stall_q[0]), ((buffer_valid_q[15] | iu3_val[3]) | stall_q[0]))
    valid_int_1_1 <= ((buffer_valid_q[15] | iu3_val[3]) | stall_q[1])
    valid_int <= cat(valid_int_1_1, valid_int_0_0)
    valid_out_0_0 <= ((valid_int_0_0 & (~uc_hole_0_0)) & (~error_hole_0_0))
    valid_out_1_1 <= valid_int_1_1
    valid_out <= cat(valid_out_1_1, valid_out_0_0)
    stall_d_0_0 <= mux((uc_swap == lit(0, width: 1)), ((valid_int_0_0 & (iu4_stall | uc_stall)) & (~buffer_valid_flush)), lit(0, width: 1))
    _stall_d_1_1_161 = mux((stall_q[0] == lit(0, width: 1)), ((valid_int_0_0 & (iu4_stall | uc_stall)) & (~buffer_valid_flush)), (~buffer_valid_flush))
    stall_d_1_1 <= mux((uc_swap == lit(0, width: 1)), ((valid_int_1_1 & (iu4_stall | uc_stall)) & (~buffer_valid_flush)), _stall_d_1_1_161)
    stall_d <= cat(stall_d_1_1, stall_d_0_0)
    stall_buffer_act_0_0 <= (~stall_q[0])
    stall_buffer_act_1_1 <= ((~stall_q[1]) | uc_swap)
    stall_buffer_act <= cat(stall_buffer_act_1_1, stall_buffer_act_0_0)
    fuse_en_0_0 <= iu4_1_instr_q[12]
    fuse_en_1_1 <= data0_out[52]
    fuse_en <= cat(fuse_en_1_1, fuse_en_0_0)
    ucode_out_0_0 <= data1_out[53]
    ucode_out_1_1 <= data0_out[53]
    ucode_out <= cat(ucode_out_1_1, ucode_out_0_0)
    _iu4_uc_mode_din_0_0_162 = (((reduce_or(uc_ib_val) == lit(1, width: 1)) & (uc_ib_done == lit(1, width: 1))) & (uc_select == lit(1, width: 1)))
    _iu4_uc_mode_din_0_0_163 = (((valid_out_0_0 == lit(1, width: 1)) & (ucode_out_0_0 == lit(1, width: 1))) & (uc_select == lit(0, width: 1)))
    _iu4_uc_mode_din_0_0_164 = mux(_iu4_uc_mode_din_0_0_162, lit(0, width: 1), mux(_iu4_uc_mode_din_0_0_163, lit(1, width: 1), iu4_uc_mode_q[0]))
    iu4_uc_mode_din_0_0 <= mux((cp_flush_into_uc_delay_q[0] == lit(1, width: 1)), lit(0, width: 1), _iu4_uc_mode_din_0_0_164)
    _iu4_uc_mode_din_1_1_165 = (((valid_out_1_1 == lit(1, width: 1)) & (ucode_out_1_1 == lit(1, width: 1))) & (uc_select == lit(0, width: 1)))
    _iu4_uc_mode_din_1_1_166 = mux(_iu4_uc_mode_din_0_0_162, lit(0, width: 1), mux(_iu4_uc_mode_din_1_1_165, lit(1, width: 1), iu4_uc_mode_q[1]))
    iu4_uc_mode_din_1_1 <= mux((cp_flush_into_uc_delay_q[0] == lit(1, width: 1)), lit(1, width: 1), _iu4_uc_mode_din_1_1_166)
    iu4_uc_mode_din <= cat(iu4_uc_mode_din_1_1, iu4_uc_mode_din_0_0)
    uc_hole_0_0 <= (valid_out_1_1 & ucode_out_1_1)
    uc_hole <= cat(lit(0, width: 1), uc_hole_0_0)
    error_hole_0_0 <= (valid_out_1_1 & (error0_out == lit(7, width: 3)))
    error_hole <= cat(lit(0, width: 1), error_hole_0_0)
    iu4_0_ucode_din_0_0 <= (((uc_select & uc_ib_done) & uc_ib_val[1]) & (~uc_ib_val[0]))
    iu4_0_ucode_din_1_1 <= (((~uc_select) & valid_out_1_1) & ucode_out_1_1)
    iu4_0_ucode_din <= cat(uc_select, iu4_0_ucode_din_1_1, iu4_0_ucode_din_0_0)
    iu4_1_ucode_din_0_0 <= ((uc_select & uc_ib_done) & uc_ib_val[0])
    iu4_1_ucode_din_1_1 <= (((~uc_select) & valid_out_0_0) & ucode_out_0_0)
    iu4_1_ucode_din <= cat(uc_select, iu4_1_ucode_din_1_1, iu4_1_ucode_din_0_0)
    sov <= cat(
      uc_select_latch_scout, buffer_valid_latch_scout, buffer_head_latch_scout,
      buffer_tail_latch_scout, buffer_array_latch_scout, stall_latch_scout,
      stall_buffer_data0_latch_scout, stall_buffer_data1_latch_scout, iu4_uc_mode_latch_scout,
      iu4_0_valid_latch_scout, iu4_0_instr_latch_scout, iu4_0_ifar_latch_scout, iu4_0_bta_latch_scout,
      iu4_0_ucode_latch_scout, iu4_0_ucode_ext_latch_scout, iu4_0_isram_latch_scout,
      iu4_0_fuse_val_latch_scout, iu4_0_fuse_data_latch_scout, iu4_1_valid_latch_scout,
      iu4_1_instr_latch_scout, iu4_1_ifar_latch_scout, iu4_1_bta_latch_scout, iu4_1_ucode_latch_scout,
      iu4_1_ucode_ext_latch_scout, iu4_1_isram_latch_scout, iu4_1_fuse_val_latch_scout,
      iu4_1_fuse_data_latch_scout, cp_flush_latch_scout, br_iu_redirect_latch_scout,
      cp_flush_into_uc_latch_scout
    )
  end
end
