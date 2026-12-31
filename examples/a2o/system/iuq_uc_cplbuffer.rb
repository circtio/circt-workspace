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
# //* TITLE: Microcode Completion Buffer
# //*
# //* NAME: iuq_uc_cplbuffer.v
# //*
# //*********************************************************************

# dev/verilog/work/iuq_uc_cplbuffer.v:42 (fixed configuration)
class IuqUcCplbuffer < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_uc_cplbuffer"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :pc_iu_func_sl_thold_0_b
  input :pc_iu_sg_0
  input :force_t
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :scan_in
  output :scan_out
  input :cp_uc_credit_free
  input :flush
  input :flush_into_uc
  input :new_command
  input :flush_next
  input :valid_l2
  input :flush_current
  input :buff_instr_in, width: 32
  input :cplbuffer_xer_act
  input :wait_for_xer_l2
  input :xu_iu_ucode_xer_l2, width: 7
  output :cplbuffer_full
  output :oldest_instr, width: 32
  output :oldest_xer, width: 7

  wire :buffer_count_d, width: 4
  wire :buffer_count_l2, width: 4
  wire :buffer_d, width: 256
  wire :buffer_l2, width: 256
  wire :xer_d, width: 56
  wire :xer_l2, width: 56
  wire :read_ptr_d, width: 3
  wire :read_ptr_l2, width: 3
  wire :write_ptr_d, width: 3
  wire :write_ptr_l2, width: 3
  wire :new_command_d
  wire :new_command_l2
  wire :xer_write_ptr, width: 3
  wire :buffer_act, width: 2
  wire :ptr_act
  wire :cplbuffer_full_int
  wire :tiup
  wire :siv, width: 323
  wire :sov, width: 323
  wire :gen_buff_buff_loop_0_index, width: 3
  wire :gen_buff_buff_loop_1_index, width: 3
  wire :gen_buff_buff_loop_2_index, width: 3
  wire :gen_buff_buff_loop_3_index, width: 3
  wire :gen_buff_buff_loop_4_index, width: 3
  wire :gen_buff_buff_loop_5_index, width: 3
  wire :gen_buff_buff_loop_6_index, width: 3
  wire :gen_buff_buff_loop_7_index, width: 3
  wire :buffer_count_latch_scin, width: 4
  wire :buffer_count_latch_scout, width: 4
  wire :genblk2_gen_b_0_buffer_latch_act
  wire :genblk2_gen_b_0_buffer_latch_scin, width: 32
  wire :genblk2_gen_b_0_buffer_latch_din, width: 32
  wire :genblk2_gen_b_0_buffer_latch_scout, width: 32
  wire :genblk2_gen_b_0_buffer_latch_dout, width: 32
  wire :genblk2_gen_b_0_xer_latch_scin, width: 7
  wire :genblk2_gen_b_0_xer_latch_din, width: 7
  wire :genblk2_gen_b_0_xer_latch_scout, width: 7
  wire :genblk2_gen_b_0_xer_latch_dout, width: 7
  wire :genblk2_gen_b_1_buffer_latch_act
  wire :genblk2_gen_b_1_buffer_latch_scin, width: 32
  wire :genblk2_gen_b_1_buffer_latch_din, width: 32
  wire :genblk2_gen_b_1_buffer_latch_scout, width: 32
  wire :genblk2_gen_b_1_buffer_latch_dout, width: 32
  wire :genblk2_gen_b_1_xer_latch_scin, width: 7
  wire :genblk2_gen_b_1_xer_latch_din, width: 7
  wire :genblk2_gen_b_1_xer_latch_scout, width: 7
  wire :genblk2_gen_b_1_xer_latch_dout, width: 7
  wire :genblk2_gen_b_2_buffer_latch_act
  wire :genblk2_gen_b_2_buffer_latch_scin, width: 32
  wire :genblk2_gen_b_2_buffer_latch_din, width: 32
  wire :genblk2_gen_b_2_buffer_latch_scout, width: 32
  wire :genblk2_gen_b_2_buffer_latch_dout, width: 32
  wire :genblk2_gen_b_2_xer_latch_scin, width: 7
  wire :genblk2_gen_b_2_xer_latch_din, width: 7
  wire :genblk2_gen_b_2_xer_latch_scout, width: 7
  wire :genblk2_gen_b_2_xer_latch_dout, width: 7
  wire :genblk2_gen_b_3_buffer_latch_act
  wire :genblk2_gen_b_3_buffer_latch_scin, width: 32
  wire :genblk2_gen_b_3_buffer_latch_din, width: 32
  wire :genblk2_gen_b_3_buffer_latch_scout, width: 32
  wire :genblk2_gen_b_3_buffer_latch_dout, width: 32
  wire :genblk2_gen_b_3_xer_latch_scin, width: 7
  wire :genblk2_gen_b_3_xer_latch_din, width: 7
  wire :genblk2_gen_b_3_xer_latch_scout, width: 7
  wire :genblk2_gen_b_3_xer_latch_dout, width: 7
  wire :genblk2_gen_b_4_buffer_latch_act
  wire :genblk2_gen_b_4_buffer_latch_scin, width: 32
  wire :genblk2_gen_b_4_buffer_latch_din, width: 32
  wire :genblk2_gen_b_4_buffer_latch_scout, width: 32
  wire :genblk2_gen_b_4_buffer_latch_dout, width: 32
  wire :genblk2_gen_b_4_xer_latch_scin, width: 7
  wire :genblk2_gen_b_4_xer_latch_din, width: 7
  wire :genblk2_gen_b_4_xer_latch_scout, width: 7
  wire :genblk2_gen_b_4_xer_latch_dout, width: 7
  wire :genblk2_gen_b_5_buffer_latch_act
  wire :genblk2_gen_b_5_buffer_latch_scin, width: 32
  wire :genblk2_gen_b_5_buffer_latch_din, width: 32
  wire :genblk2_gen_b_5_buffer_latch_scout, width: 32
  wire :genblk2_gen_b_5_buffer_latch_dout, width: 32
  wire :genblk2_gen_b_5_xer_latch_scin, width: 7
  wire :genblk2_gen_b_5_xer_latch_din, width: 7
  wire :genblk2_gen_b_5_xer_latch_scout, width: 7
  wire :genblk2_gen_b_5_xer_latch_dout, width: 7
  wire :genblk2_gen_b_6_buffer_latch_act
  wire :genblk2_gen_b_6_buffer_latch_scin, width: 32
  wire :genblk2_gen_b_6_buffer_latch_din, width: 32
  wire :genblk2_gen_b_6_buffer_latch_scout, width: 32
  wire :genblk2_gen_b_6_buffer_latch_dout, width: 32
  wire :genblk2_gen_b_6_xer_latch_scin, width: 7
  wire :genblk2_gen_b_6_xer_latch_din, width: 7
  wire :genblk2_gen_b_6_xer_latch_scout, width: 7
  wire :genblk2_gen_b_6_xer_latch_dout, width: 7
  wire :genblk2_gen_b_7_buffer_latch_act
  wire :genblk2_gen_b_7_buffer_latch_scin, width: 32
  wire :genblk2_gen_b_7_buffer_latch_din, width: 32
  wire :genblk2_gen_b_7_buffer_latch_scout, width: 32
  wire :genblk2_gen_b_7_buffer_latch_dout, width: 32
  wire :genblk2_gen_b_7_xer_latch_scin, width: 7
  wire :genblk2_gen_b_7_xer_latch_din, width: 7
  wire :genblk2_gen_b_7_xer_latch_scout, width: 7
  wire :genblk2_gen_b_7_xer_latch_dout, width: 7
  wire :read_ptr_latch_scin, width: 3
  wire :read_ptr_latch_scout, width: 3
  wire :write_ptr_latch_scin, width: 3
  wire :write_ptr_latch_scout, width: 3
  wire :new_command_latch_scin
  wire :new_command_latch_scout
  wire :buffer_d_31_0, width: 32
  wire :buffer_d_63_32, width: 32
  wire :buffer_d_95_64, width: 32
  wire :buffer_d_127_96, width: 32
  wire :buffer_d_159_128, width: 32
  wire :buffer_d_191_160, width: 32
  wire :buffer_d_223_192, width: 32
  wire :buffer_d_255_224, width: 32
  wire :xer_d_6_0, width: 7
  wire :xer_d_13_7, width: 7
  wire :xer_d_20_14, width: 7
  wire :xer_d_27_21, width: 7
  wire :xer_d_34_28, width: 7
  wire :xer_d_41_35, width: 7
  wire :xer_d_48_42, width: 7
  wire :xer_d_55_49, width: 7
  wire :buffer_act_0_0
  wire :buffer_act_1_1

  instance :buffer_count_latch, TriRlmregP14
  port :vdd => [:buffer_count_latch, :vd]
  port :gnd => [:buffer_count_latch, :gd]
  port :clk => [:buffer_count_latch, :clk]
  port :rst => [:buffer_count_latch, :rst]
  port :ptr_act => [:buffer_count_latch, :act]
  port :force_t => [:buffer_count_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:buffer_count_latch, :thold_b]
  port :d_mode => [:buffer_count_latch, :d_mode]
  port :pc_iu_sg_0 => [:buffer_count_latch, :sg]
  port :delay_lclkr => [:buffer_count_latch, :delay_lclkr]
  port :mpw1_b => [:buffer_count_latch, :mpw1_b]
  port :mpw2_b => [:buffer_count_latch, :mpw2_b]
  port :buffer_count_latch_scin => [:buffer_count_latch, :scin]
  port :buffer_count_d => [:buffer_count_latch, :din]
  port [:buffer_count_latch, :scout] => :buffer_count_latch_scout
  port [:buffer_count_latch, :dout] => :buffer_count_l2

  instance :genblk2_gen_b_0_buffer_latch, TriRlmregP26
  port :vdd => [:genblk2_gen_b_0_buffer_latch, :vd]
  port :gnd => [:genblk2_gen_b_0_buffer_latch, :gd]
  port :clk => [:genblk2_gen_b_0_buffer_latch, :clk]
  port :rst => [:genblk2_gen_b_0_buffer_latch, :rst]
  port :genblk2_gen_b_0_buffer_latch_act => [:genblk2_gen_b_0_buffer_latch, :act]
  port :force_t => [:genblk2_gen_b_0_buffer_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:genblk2_gen_b_0_buffer_latch, :thold_b]
  port :d_mode => [:genblk2_gen_b_0_buffer_latch, :d_mode]
  port :pc_iu_sg_0 => [:genblk2_gen_b_0_buffer_latch, :sg]
  port :delay_lclkr => [:genblk2_gen_b_0_buffer_latch, :delay_lclkr]
  port :mpw1_b => [:genblk2_gen_b_0_buffer_latch, :mpw1_b]
  port :mpw2_b => [:genblk2_gen_b_0_buffer_latch, :mpw2_b]
  port :genblk2_gen_b_0_buffer_latch_scin => [:genblk2_gen_b_0_buffer_latch, :scin]
  port :genblk2_gen_b_0_buffer_latch_din => [:genblk2_gen_b_0_buffer_latch, :din]
  port [:genblk2_gen_b_0_buffer_latch, :scout] => :genblk2_gen_b_0_buffer_latch_scout
  port [:genblk2_gen_b_0_buffer_latch, :dout] => :genblk2_gen_b_0_buffer_latch_dout

  instance :genblk2_gen_b_0_xer_latch, TriRlmregP31
  port :vdd => [:genblk2_gen_b_0_xer_latch, :vd]
  port :gnd => [:genblk2_gen_b_0_xer_latch, :gd]
  port :clk => [:genblk2_gen_b_0_xer_latch, :clk]
  port :rst => [:genblk2_gen_b_0_xer_latch, :rst]
  port :cplbuffer_xer_act => [:genblk2_gen_b_0_xer_latch, :act]
  port :force_t => [:genblk2_gen_b_0_xer_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:genblk2_gen_b_0_xer_latch, :thold_b]
  port :d_mode => [:genblk2_gen_b_0_xer_latch, :d_mode]
  port :pc_iu_sg_0 => [:genblk2_gen_b_0_xer_latch, :sg]
  port :delay_lclkr => [:genblk2_gen_b_0_xer_latch, :delay_lclkr]
  port :mpw1_b => [:genblk2_gen_b_0_xer_latch, :mpw1_b]
  port :mpw2_b => [:genblk2_gen_b_0_xer_latch, :mpw2_b]
  port :genblk2_gen_b_0_xer_latch_scin => [:genblk2_gen_b_0_xer_latch, :scin]
  port :genblk2_gen_b_0_xer_latch_din => [:genblk2_gen_b_0_xer_latch, :din]
  port [:genblk2_gen_b_0_xer_latch, :scout] => :genblk2_gen_b_0_xer_latch_scout
  port [:genblk2_gen_b_0_xer_latch, :dout] => :genblk2_gen_b_0_xer_latch_dout

  instance :genblk2_gen_b_1_buffer_latch, TriRlmregP26
  port :vdd => [:genblk2_gen_b_1_buffer_latch, :vd]
  port :gnd => [:genblk2_gen_b_1_buffer_latch, :gd]
  port :clk => [:genblk2_gen_b_1_buffer_latch, :clk]
  port :rst => [:genblk2_gen_b_1_buffer_latch, :rst]
  port :genblk2_gen_b_1_buffer_latch_act => [:genblk2_gen_b_1_buffer_latch, :act]
  port :force_t => [:genblk2_gen_b_1_buffer_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:genblk2_gen_b_1_buffer_latch, :thold_b]
  port :d_mode => [:genblk2_gen_b_1_buffer_latch, :d_mode]
  port :pc_iu_sg_0 => [:genblk2_gen_b_1_buffer_latch, :sg]
  port :delay_lclkr => [:genblk2_gen_b_1_buffer_latch, :delay_lclkr]
  port :mpw1_b => [:genblk2_gen_b_1_buffer_latch, :mpw1_b]
  port :mpw2_b => [:genblk2_gen_b_1_buffer_latch, :mpw2_b]
  port :genblk2_gen_b_1_buffer_latch_scin => [:genblk2_gen_b_1_buffer_latch, :scin]
  port :genblk2_gen_b_1_buffer_latch_din => [:genblk2_gen_b_1_buffer_latch, :din]
  port [:genblk2_gen_b_1_buffer_latch, :scout] => :genblk2_gen_b_1_buffer_latch_scout
  port [:genblk2_gen_b_1_buffer_latch, :dout] => :genblk2_gen_b_1_buffer_latch_dout

  instance :genblk2_gen_b_1_xer_latch, TriRlmregP31
  port :vdd => [:genblk2_gen_b_1_xer_latch, :vd]
  port :gnd => [:genblk2_gen_b_1_xer_latch, :gd]
  port :clk => [:genblk2_gen_b_1_xer_latch, :clk]
  port :rst => [:genblk2_gen_b_1_xer_latch, :rst]
  port :cplbuffer_xer_act => [:genblk2_gen_b_1_xer_latch, :act]
  port :force_t => [:genblk2_gen_b_1_xer_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:genblk2_gen_b_1_xer_latch, :thold_b]
  port :d_mode => [:genblk2_gen_b_1_xer_latch, :d_mode]
  port :pc_iu_sg_0 => [:genblk2_gen_b_1_xer_latch, :sg]
  port :delay_lclkr => [:genblk2_gen_b_1_xer_latch, :delay_lclkr]
  port :mpw1_b => [:genblk2_gen_b_1_xer_latch, :mpw1_b]
  port :mpw2_b => [:genblk2_gen_b_1_xer_latch, :mpw2_b]
  port :genblk2_gen_b_1_xer_latch_scin => [:genblk2_gen_b_1_xer_latch, :scin]
  port :genblk2_gen_b_1_xer_latch_din => [:genblk2_gen_b_1_xer_latch, :din]
  port [:genblk2_gen_b_1_xer_latch, :scout] => :genblk2_gen_b_1_xer_latch_scout
  port [:genblk2_gen_b_1_xer_latch, :dout] => :genblk2_gen_b_1_xer_latch_dout

  instance :genblk2_gen_b_2_buffer_latch, TriRlmregP26
  port :vdd => [:genblk2_gen_b_2_buffer_latch, :vd]
  port :gnd => [:genblk2_gen_b_2_buffer_latch, :gd]
  port :clk => [:genblk2_gen_b_2_buffer_latch, :clk]
  port :rst => [:genblk2_gen_b_2_buffer_latch, :rst]
  port :genblk2_gen_b_2_buffer_latch_act => [:genblk2_gen_b_2_buffer_latch, :act]
  port :force_t => [:genblk2_gen_b_2_buffer_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:genblk2_gen_b_2_buffer_latch, :thold_b]
  port :d_mode => [:genblk2_gen_b_2_buffer_latch, :d_mode]
  port :pc_iu_sg_0 => [:genblk2_gen_b_2_buffer_latch, :sg]
  port :delay_lclkr => [:genblk2_gen_b_2_buffer_latch, :delay_lclkr]
  port :mpw1_b => [:genblk2_gen_b_2_buffer_latch, :mpw1_b]
  port :mpw2_b => [:genblk2_gen_b_2_buffer_latch, :mpw2_b]
  port :genblk2_gen_b_2_buffer_latch_scin => [:genblk2_gen_b_2_buffer_latch, :scin]
  port :genblk2_gen_b_2_buffer_latch_din => [:genblk2_gen_b_2_buffer_latch, :din]
  port [:genblk2_gen_b_2_buffer_latch, :scout] => :genblk2_gen_b_2_buffer_latch_scout
  port [:genblk2_gen_b_2_buffer_latch, :dout] => :genblk2_gen_b_2_buffer_latch_dout

  instance :genblk2_gen_b_2_xer_latch, TriRlmregP31
  port :vdd => [:genblk2_gen_b_2_xer_latch, :vd]
  port :gnd => [:genblk2_gen_b_2_xer_latch, :gd]
  port :clk => [:genblk2_gen_b_2_xer_latch, :clk]
  port :rst => [:genblk2_gen_b_2_xer_latch, :rst]
  port :cplbuffer_xer_act => [:genblk2_gen_b_2_xer_latch, :act]
  port :force_t => [:genblk2_gen_b_2_xer_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:genblk2_gen_b_2_xer_latch, :thold_b]
  port :d_mode => [:genblk2_gen_b_2_xer_latch, :d_mode]
  port :pc_iu_sg_0 => [:genblk2_gen_b_2_xer_latch, :sg]
  port :delay_lclkr => [:genblk2_gen_b_2_xer_latch, :delay_lclkr]
  port :mpw1_b => [:genblk2_gen_b_2_xer_latch, :mpw1_b]
  port :mpw2_b => [:genblk2_gen_b_2_xer_latch, :mpw2_b]
  port :genblk2_gen_b_2_xer_latch_scin => [:genblk2_gen_b_2_xer_latch, :scin]
  port :genblk2_gen_b_2_xer_latch_din => [:genblk2_gen_b_2_xer_latch, :din]
  port [:genblk2_gen_b_2_xer_latch, :scout] => :genblk2_gen_b_2_xer_latch_scout
  port [:genblk2_gen_b_2_xer_latch, :dout] => :genblk2_gen_b_2_xer_latch_dout

  instance :genblk2_gen_b_3_buffer_latch, TriRlmregP26
  port :vdd => [:genblk2_gen_b_3_buffer_latch, :vd]
  port :gnd => [:genblk2_gen_b_3_buffer_latch, :gd]
  port :clk => [:genblk2_gen_b_3_buffer_latch, :clk]
  port :rst => [:genblk2_gen_b_3_buffer_latch, :rst]
  port :genblk2_gen_b_3_buffer_latch_act => [:genblk2_gen_b_3_buffer_latch, :act]
  port :force_t => [:genblk2_gen_b_3_buffer_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:genblk2_gen_b_3_buffer_latch, :thold_b]
  port :d_mode => [:genblk2_gen_b_3_buffer_latch, :d_mode]
  port :pc_iu_sg_0 => [:genblk2_gen_b_3_buffer_latch, :sg]
  port :delay_lclkr => [:genblk2_gen_b_3_buffer_latch, :delay_lclkr]
  port :mpw1_b => [:genblk2_gen_b_3_buffer_latch, :mpw1_b]
  port :mpw2_b => [:genblk2_gen_b_3_buffer_latch, :mpw2_b]
  port :genblk2_gen_b_3_buffer_latch_scin => [:genblk2_gen_b_3_buffer_latch, :scin]
  port :genblk2_gen_b_3_buffer_latch_din => [:genblk2_gen_b_3_buffer_latch, :din]
  port [:genblk2_gen_b_3_buffer_latch, :scout] => :genblk2_gen_b_3_buffer_latch_scout
  port [:genblk2_gen_b_3_buffer_latch, :dout] => :genblk2_gen_b_3_buffer_latch_dout

  instance :genblk2_gen_b_3_xer_latch, TriRlmregP31
  port :vdd => [:genblk2_gen_b_3_xer_latch, :vd]
  port :gnd => [:genblk2_gen_b_3_xer_latch, :gd]
  port :clk => [:genblk2_gen_b_3_xer_latch, :clk]
  port :rst => [:genblk2_gen_b_3_xer_latch, :rst]
  port :cplbuffer_xer_act => [:genblk2_gen_b_3_xer_latch, :act]
  port :force_t => [:genblk2_gen_b_3_xer_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:genblk2_gen_b_3_xer_latch, :thold_b]
  port :d_mode => [:genblk2_gen_b_3_xer_latch, :d_mode]
  port :pc_iu_sg_0 => [:genblk2_gen_b_3_xer_latch, :sg]
  port :delay_lclkr => [:genblk2_gen_b_3_xer_latch, :delay_lclkr]
  port :mpw1_b => [:genblk2_gen_b_3_xer_latch, :mpw1_b]
  port :mpw2_b => [:genblk2_gen_b_3_xer_latch, :mpw2_b]
  port :genblk2_gen_b_3_xer_latch_scin => [:genblk2_gen_b_3_xer_latch, :scin]
  port :genblk2_gen_b_3_xer_latch_din => [:genblk2_gen_b_3_xer_latch, :din]
  port [:genblk2_gen_b_3_xer_latch, :scout] => :genblk2_gen_b_3_xer_latch_scout
  port [:genblk2_gen_b_3_xer_latch, :dout] => :genblk2_gen_b_3_xer_latch_dout

  instance :genblk2_gen_b_4_buffer_latch, TriRlmregP26
  port :vdd => [:genblk2_gen_b_4_buffer_latch, :vd]
  port :gnd => [:genblk2_gen_b_4_buffer_latch, :gd]
  port :clk => [:genblk2_gen_b_4_buffer_latch, :clk]
  port :rst => [:genblk2_gen_b_4_buffer_latch, :rst]
  port :genblk2_gen_b_4_buffer_latch_act => [:genblk2_gen_b_4_buffer_latch, :act]
  port :force_t => [:genblk2_gen_b_4_buffer_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:genblk2_gen_b_4_buffer_latch, :thold_b]
  port :d_mode => [:genblk2_gen_b_4_buffer_latch, :d_mode]
  port :pc_iu_sg_0 => [:genblk2_gen_b_4_buffer_latch, :sg]
  port :delay_lclkr => [:genblk2_gen_b_4_buffer_latch, :delay_lclkr]
  port :mpw1_b => [:genblk2_gen_b_4_buffer_latch, :mpw1_b]
  port :mpw2_b => [:genblk2_gen_b_4_buffer_latch, :mpw2_b]
  port :genblk2_gen_b_4_buffer_latch_scin => [:genblk2_gen_b_4_buffer_latch, :scin]
  port :genblk2_gen_b_4_buffer_latch_din => [:genblk2_gen_b_4_buffer_latch, :din]
  port [:genblk2_gen_b_4_buffer_latch, :scout] => :genblk2_gen_b_4_buffer_latch_scout
  port [:genblk2_gen_b_4_buffer_latch, :dout] => :genblk2_gen_b_4_buffer_latch_dout

  instance :genblk2_gen_b_4_xer_latch, TriRlmregP31
  port :vdd => [:genblk2_gen_b_4_xer_latch, :vd]
  port :gnd => [:genblk2_gen_b_4_xer_latch, :gd]
  port :clk => [:genblk2_gen_b_4_xer_latch, :clk]
  port :rst => [:genblk2_gen_b_4_xer_latch, :rst]
  port :cplbuffer_xer_act => [:genblk2_gen_b_4_xer_latch, :act]
  port :force_t => [:genblk2_gen_b_4_xer_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:genblk2_gen_b_4_xer_latch, :thold_b]
  port :d_mode => [:genblk2_gen_b_4_xer_latch, :d_mode]
  port :pc_iu_sg_0 => [:genblk2_gen_b_4_xer_latch, :sg]
  port :delay_lclkr => [:genblk2_gen_b_4_xer_latch, :delay_lclkr]
  port :mpw1_b => [:genblk2_gen_b_4_xer_latch, :mpw1_b]
  port :mpw2_b => [:genblk2_gen_b_4_xer_latch, :mpw2_b]
  port :genblk2_gen_b_4_xer_latch_scin => [:genblk2_gen_b_4_xer_latch, :scin]
  port :genblk2_gen_b_4_xer_latch_din => [:genblk2_gen_b_4_xer_latch, :din]
  port [:genblk2_gen_b_4_xer_latch, :scout] => :genblk2_gen_b_4_xer_latch_scout
  port [:genblk2_gen_b_4_xer_latch, :dout] => :genblk2_gen_b_4_xer_latch_dout

  instance :genblk2_gen_b_5_buffer_latch, TriRlmregP26
  port :vdd => [:genblk2_gen_b_5_buffer_latch, :vd]
  port :gnd => [:genblk2_gen_b_5_buffer_latch, :gd]
  port :clk => [:genblk2_gen_b_5_buffer_latch, :clk]
  port :rst => [:genblk2_gen_b_5_buffer_latch, :rst]
  port :genblk2_gen_b_5_buffer_latch_act => [:genblk2_gen_b_5_buffer_latch, :act]
  port :force_t => [:genblk2_gen_b_5_buffer_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:genblk2_gen_b_5_buffer_latch, :thold_b]
  port :d_mode => [:genblk2_gen_b_5_buffer_latch, :d_mode]
  port :pc_iu_sg_0 => [:genblk2_gen_b_5_buffer_latch, :sg]
  port :delay_lclkr => [:genblk2_gen_b_5_buffer_latch, :delay_lclkr]
  port :mpw1_b => [:genblk2_gen_b_5_buffer_latch, :mpw1_b]
  port :mpw2_b => [:genblk2_gen_b_5_buffer_latch, :mpw2_b]
  port :genblk2_gen_b_5_buffer_latch_scin => [:genblk2_gen_b_5_buffer_latch, :scin]
  port :genblk2_gen_b_5_buffer_latch_din => [:genblk2_gen_b_5_buffer_latch, :din]
  port [:genblk2_gen_b_5_buffer_latch, :scout] => :genblk2_gen_b_5_buffer_latch_scout
  port [:genblk2_gen_b_5_buffer_latch, :dout] => :genblk2_gen_b_5_buffer_latch_dout

  instance :genblk2_gen_b_5_xer_latch, TriRlmregP31
  port :vdd => [:genblk2_gen_b_5_xer_latch, :vd]
  port :gnd => [:genblk2_gen_b_5_xer_latch, :gd]
  port :clk => [:genblk2_gen_b_5_xer_latch, :clk]
  port :rst => [:genblk2_gen_b_5_xer_latch, :rst]
  port :cplbuffer_xer_act => [:genblk2_gen_b_5_xer_latch, :act]
  port :force_t => [:genblk2_gen_b_5_xer_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:genblk2_gen_b_5_xer_latch, :thold_b]
  port :d_mode => [:genblk2_gen_b_5_xer_latch, :d_mode]
  port :pc_iu_sg_0 => [:genblk2_gen_b_5_xer_latch, :sg]
  port :delay_lclkr => [:genblk2_gen_b_5_xer_latch, :delay_lclkr]
  port :mpw1_b => [:genblk2_gen_b_5_xer_latch, :mpw1_b]
  port :mpw2_b => [:genblk2_gen_b_5_xer_latch, :mpw2_b]
  port :genblk2_gen_b_5_xer_latch_scin => [:genblk2_gen_b_5_xer_latch, :scin]
  port :genblk2_gen_b_5_xer_latch_din => [:genblk2_gen_b_5_xer_latch, :din]
  port [:genblk2_gen_b_5_xer_latch, :scout] => :genblk2_gen_b_5_xer_latch_scout
  port [:genblk2_gen_b_5_xer_latch, :dout] => :genblk2_gen_b_5_xer_latch_dout

  instance :genblk2_gen_b_6_buffer_latch, TriRlmregP26
  port :vdd => [:genblk2_gen_b_6_buffer_latch, :vd]
  port :gnd => [:genblk2_gen_b_6_buffer_latch, :gd]
  port :clk => [:genblk2_gen_b_6_buffer_latch, :clk]
  port :rst => [:genblk2_gen_b_6_buffer_latch, :rst]
  port :genblk2_gen_b_6_buffer_latch_act => [:genblk2_gen_b_6_buffer_latch, :act]
  port :force_t => [:genblk2_gen_b_6_buffer_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:genblk2_gen_b_6_buffer_latch, :thold_b]
  port :d_mode => [:genblk2_gen_b_6_buffer_latch, :d_mode]
  port :pc_iu_sg_0 => [:genblk2_gen_b_6_buffer_latch, :sg]
  port :delay_lclkr => [:genblk2_gen_b_6_buffer_latch, :delay_lclkr]
  port :mpw1_b => [:genblk2_gen_b_6_buffer_latch, :mpw1_b]
  port :mpw2_b => [:genblk2_gen_b_6_buffer_latch, :mpw2_b]
  port :genblk2_gen_b_6_buffer_latch_scin => [:genblk2_gen_b_6_buffer_latch, :scin]
  port :genblk2_gen_b_6_buffer_latch_din => [:genblk2_gen_b_6_buffer_latch, :din]
  port [:genblk2_gen_b_6_buffer_latch, :scout] => :genblk2_gen_b_6_buffer_latch_scout
  port [:genblk2_gen_b_6_buffer_latch, :dout] => :genblk2_gen_b_6_buffer_latch_dout

  instance :genblk2_gen_b_6_xer_latch, TriRlmregP31
  port :vdd => [:genblk2_gen_b_6_xer_latch, :vd]
  port :gnd => [:genblk2_gen_b_6_xer_latch, :gd]
  port :clk => [:genblk2_gen_b_6_xer_latch, :clk]
  port :rst => [:genblk2_gen_b_6_xer_latch, :rst]
  port :cplbuffer_xer_act => [:genblk2_gen_b_6_xer_latch, :act]
  port :force_t => [:genblk2_gen_b_6_xer_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:genblk2_gen_b_6_xer_latch, :thold_b]
  port :d_mode => [:genblk2_gen_b_6_xer_latch, :d_mode]
  port :pc_iu_sg_0 => [:genblk2_gen_b_6_xer_latch, :sg]
  port :delay_lclkr => [:genblk2_gen_b_6_xer_latch, :delay_lclkr]
  port :mpw1_b => [:genblk2_gen_b_6_xer_latch, :mpw1_b]
  port :mpw2_b => [:genblk2_gen_b_6_xer_latch, :mpw2_b]
  port :genblk2_gen_b_6_xer_latch_scin => [:genblk2_gen_b_6_xer_latch, :scin]
  port :genblk2_gen_b_6_xer_latch_din => [:genblk2_gen_b_6_xer_latch, :din]
  port [:genblk2_gen_b_6_xer_latch, :scout] => :genblk2_gen_b_6_xer_latch_scout
  port [:genblk2_gen_b_6_xer_latch, :dout] => :genblk2_gen_b_6_xer_latch_dout

  instance :genblk2_gen_b_7_buffer_latch, TriRlmregP26
  port :vdd => [:genblk2_gen_b_7_buffer_latch, :vd]
  port :gnd => [:genblk2_gen_b_7_buffer_latch, :gd]
  port :clk => [:genblk2_gen_b_7_buffer_latch, :clk]
  port :rst => [:genblk2_gen_b_7_buffer_latch, :rst]
  port :genblk2_gen_b_7_buffer_latch_act => [:genblk2_gen_b_7_buffer_latch, :act]
  port :force_t => [:genblk2_gen_b_7_buffer_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:genblk2_gen_b_7_buffer_latch, :thold_b]
  port :d_mode => [:genblk2_gen_b_7_buffer_latch, :d_mode]
  port :pc_iu_sg_0 => [:genblk2_gen_b_7_buffer_latch, :sg]
  port :delay_lclkr => [:genblk2_gen_b_7_buffer_latch, :delay_lclkr]
  port :mpw1_b => [:genblk2_gen_b_7_buffer_latch, :mpw1_b]
  port :mpw2_b => [:genblk2_gen_b_7_buffer_latch, :mpw2_b]
  port :genblk2_gen_b_7_buffer_latch_scin => [:genblk2_gen_b_7_buffer_latch, :scin]
  port :genblk2_gen_b_7_buffer_latch_din => [:genblk2_gen_b_7_buffer_latch, :din]
  port [:genblk2_gen_b_7_buffer_latch, :scout] => :genblk2_gen_b_7_buffer_latch_scout
  port [:genblk2_gen_b_7_buffer_latch, :dout] => :genblk2_gen_b_7_buffer_latch_dout

  instance :genblk2_gen_b_7_xer_latch, TriRlmregP31
  port :vdd => [:genblk2_gen_b_7_xer_latch, :vd]
  port :gnd => [:genblk2_gen_b_7_xer_latch, :gd]
  port :clk => [:genblk2_gen_b_7_xer_latch, :clk]
  port :rst => [:genblk2_gen_b_7_xer_latch, :rst]
  port :cplbuffer_xer_act => [:genblk2_gen_b_7_xer_latch, :act]
  port :force_t => [:genblk2_gen_b_7_xer_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:genblk2_gen_b_7_xer_latch, :thold_b]
  port :d_mode => [:genblk2_gen_b_7_xer_latch, :d_mode]
  port :pc_iu_sg_0 => [:genblk2_gen_b_7_xer_latch, :sg]
  port :delay_lclkr => [:genblk2_gen_b_7_xer_latch, :delay_lclkr]
  port :mpw1_b => [:genblk2_gen_b_7_xer_latch, :mpw1_b]
  port :mpw2_b => [:genblk2_gen_b_7_xer_latch, :mpw2_b]
  port :genblk2_gen_b_7_xer_latch_scin => [:genblk2_gen_b_7_xer_latch, :scin]
  port :genblk2_gen_b_7_xer_latch_din => [:genblk2_gen_b_7_xer_latch, :din]
  port [:genblk2_gen_b_7_xer_latch, :scout] => :genblk2_gen_b_7_xer_latch_scout
  port [:genblk2_gen_b_7_xer_latch, :dout] => :genblk2_gen_b_7_xer_latch_dout

  instance :read_ptr_latch, TriRlmregP22
  port :vdd => [:read_ptr_latch, :vd]
  port :gnd => [:read_ptr_latch, :gd]
  port :clk => [:read_ptr_latch, :clk]
  port :rst => [:read_ptr_latch, :rst]
  port :ptr_act => [:read_ptr_latch, :act]
  port :force_t => [:read_ptr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:read_ptr_latch, :thold_b]
  port :d_mode => [:read_ptr_latch, :d_mode]
  port :pc_iu_sg_0 => [:read_ptr_latch, :sg]
  port :delay_lclkr => [:read_ptr_latch, :delay_lclkr]
  port :mpw1_b => [:read_ptr_latch, :mpw1_b]
  port :mpw2_b => [:read_ptr_latch, :mpw2_b]
  port :read_ptr_latch_scin => [:read_ptr_latch, :scin]
  port :read_ptr_d => [:read_ptr_latch, :din]
  port [:read_ptr_latch, :scout] => :read_ptr_latch_scout
  port [:read_ptr_latch, :dout] => :read_ptr_l2

  instance :write_ptr_latch, TriRlmregP22
  port :vdd => [:write_ptr_latch, :vd]
  port :gnd => [:write_ptr_latch, :gd]
  port :clk => [:write_ptr_latch, :clk]
  port :rst => [:write_ptr_latch, :rst]
  port :ptr_act => [:write_ptr_latch, :act]
  port :force_t => [:write_ptr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:write_ptr_latch, :thold_b]
  port :d_mode => [:write_ptr_latch, :d_mode]
  port :pc_iu_sg_0 => [:write_ptr_latch, :sg]
  port :delay_lclkr => [:write_ptr_latch, :delay_lclkr]
  port :mpw1_b => [:write_ptr_latch, :mpw1_b]
  port :mpw2_b => [:write_ptr_latch, :mpw2_b]
  port :write_ptr_latch_scin => [:write_ptr_latch, :scin]
  port :write_ptr_d => [:write_ptr_latch, :din]
  port [:write_ptr_latch, :scout] => :write_ptr_latch_scout
  port [:write_ptr_latch, :dout] => :write_ptr_l2

  instance :new_command_latch, TriRlmlatchP
  port :vdd => [:new_command_latch, :vd]
  port :gnd => [:new_command_latch, :gd]
  port :clk => [:new_command_latch, :clk]
  port :rst => [:new_command_latch, :rst]
  port :tiup => [:new_command_latch, :act]
  port :force_t => [:new_command_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:new_command_latch, :thold_b]
  port :d_mode => [:new_command_latch, :d_mode]
  port :pc_iu_sg_0 => [:new_command_latch, :sg]
  port :delay_lclkr => [:new_command_latch, :delay_lclkr]
  port :mpw1_b => [:new_command_latch, :mpw1_b]
  port :mpw2_b => [:new_command_latch, :mpw2_b]
  port :new_command_latch_scin => [:new_command_latch, :scin]
  port :new_command_d => [:new_command_latch, :din]
  port [:new_command_latch, :scout] => :new_command_latch_scout
  port [:new_command_latch, :dout] => :new_command_l2

  behavior do
    tiup <= lit(1, width: 1)
    new_command_d <= (new_command & (~flush_next))
    _buffer_count_d_1 = (((new_command_l2 == lit(0, width: 1)) & ((flush_current & valid_l2) == lit(1, width: 1))) & (cp_uc_credit_free == lit(1, width: 1)))
    _buffer_count_d_2 = (((new_command_l2 == lit(0, width: 1)) & ((flush_current & valid_l2) == lit(1, width: 1))) & (cp_uc_credit_free == lit(0, width: 1)))
    _buffer_count_d_3 = (((new_command_l2 == lit(0, width: 1)) & ((flush_current & valid_l2) == lit(0, width: 1))) & (cp_uc_credit_free == lit(1, width: 1)))
    _buffer_count_d_4 = (((new_command_l2 == lit(1, width: 1)) & ((flush_current & valid_l2) == lit(1, width: 1))) & (cp_uc_credit_free == lit(1, width: 1)))
    _buffer_count_d_5 = (((new_command_l2 == lit(1, width: 1)) & ((flush_current & valid_l2) == lit(0, width: 1))) & (cp_uc_credit_free == lit(0, width: 1)))
    _buffer_count_d_6 = mux(_buffer_count_d_4, (buffer_count_l2 - lit(1, width: 4)), mux(_buffer_count_d_5, (buffer_count_l2 + lit(1, width: 4)).resize(4), buffer_count_l2))
    _buffer_count_d_7 = mux(_buffer_count_d_2, (buffer_count_l2 - lit(1, width: 4)), mux(_buffer_count_d_3, (buffer_count_l2 - lit(1, width: 4)), _buffer_count_d_6))
    _buffer_count_d_8 = mux((flush == lit(1, width: 1)), lit(0, width: 4), mux(_buffer_count_d_1, (buffer_count_l2 - lit(2, width: 4)), _buffer_count_d_7))
    buffer_count_d <= mux((flush_into_uc == lit(1, width: 1)), lit(1, width: 4), _buffer_count_d_8)
    read_ptr_d <= mux((cp_uc_credit_free == lit(1, width: 1)), (read_ptr_l2 + lit(1, width: 3)).resize(3), read_ptr_l2)
    _write_ptr_d_9 = mux(((new_command_l2 == lit(0, width: 1)) & ((flush_current & valid_l2) == lit(1, width: 1))), (write_ptr_l2 - lit(1, width: 3)), write_ptr_l2)
    _write_ptr_d_10 = mux(((new_command_l2 == lit(1, width: 1)) & ((flush_current & valid_l2) == lit(0, width: 1))), (write_ptr_l2 + lit(1, width: 3)).resize(3), _write_ptr_d_9)
    write_ptr_d <= mux((flush_into_uc == lit(1, width: 1)), (read_ptr_l2 + lit(1, width: 3)).resize(3), mux((flush == lit(1, width: 1)), read_ptr_l2, _write_ptr_d_10))
    gen_buff_buff_loop_0_index <= lit(0, width: 3)
    gen_buff_buff_loop_1_index <= lit(1, width: 3)
    gen_buff_buff_loop_2_index <= lit(2, width: 3)
    gen_buff_buff_loop_3_index <= lit(3, width: 3)
    gen_buff_buff_loop_4_index <= lit(4, width: 3)
    gen_buff_buff_loop_5_index <= lit(5, width: 3)
    gen_buff_buff_loop_6_index <= lit(6, width: 3)
    gen_buff_buff_loop_7_index <= lit(7, width: 3)
    oldest_instr <= case_expr(read_ptr_l2, {
      7 => genblk2_gen_b_7_buffer_latch_dout,
      6 => genblk2_gen_b_6_buffer_latch_dout,
      5 => genblk2_gen_b_5_buffer_latch_dout,
      4 => genblk2_gen_b_4_buffer_latch_dout,
      3 => genblk2_gen_b_3_buffer_latch_dout,
      2 => genblk2_gen_b_2_buffer_latch_dout,
      1 => genblk2_gen_b_1_buffer_latch_dout,
      0 => genblk2_gen_b_0_buffer_latch_dout
    }, default: lit(0, width: 32), width: 32)
    oldest_xer <= case_expr(read_ptr_l2, {
      7 => genblk2_gen_b_7_xer_latch_dout,
      6 => genblk2_gen_b_6_xer_latch_dout,
      5 => genblk2_gen_b_5_xer_latch_dout,
      4 => genblk2_gen_b_4_xer_latch_dout,
      3 => genblk2_gen_b_3_xer_latch_dout,
      2 => genblk2_gen_b_2_xer_latch_dout,
      1 => genblk2_gen_b_1_xer_latch_dout,
      0 => genblk2_gen_b_0_xer_latch_dout
    }, default: lit(0, width: 7), width: 7)
    xer_write_ptr <= mux((wait_for_xer_l2 == lit(1, width: 1)), (write_ptr_l2 - lit(1, width: 3)), write_ptr_l2)
    cplbuffer_full_int <= (buffer_count_l2[2..1] == lit(3, width: 2))
    cplbuffer_full <= cplbuffer_full_int
    ptr_act <= ((((flush_into_uc | flush) | new_command_l2) | cp_uc_credit_free) | flush_current)
    _siv_11 = cat(
      buffer_count_latch_scout[2..0], genblk2_gen_b_0_buffer_latch_scout,
      genblk2_gen_b_1_buffer_latch_scout, genblk2_gen_b_2_buffer_latch_scout,
      genblk2_gen_b_3_buffer_latch_scout, genblk2_gen_b_4_buffer_latch_scout,
      genblk2_gen_b_5_buffer_latch_scout, genblk2_gen_b_6_buffer_latch_scout,
      genblk2_gen_b_7_buffer_latch_scout, genblk2_gen_b_0_xer_latch_scout,
      genblk2_gen_b_1_xer_latch_scout, genblk2_gen_b_2_xer_latch_scout,
      genblk2_gen_b_3_xer_latch_scout, genblk2_gen_b_4_xer_latch_scout,
      genblk2_gen_b_5_xer_latch_scout, genblk2_gen_b_6_xer_latch_scout,
      genblk2_gen_b_7_xer_latch_scout, read_ptr_latch_scout, write_ptr_latch_scout,
      new_command_latch_scout
    )
    siv <= cat(_siv_11, scan_in)
    scan_out <= buffer_count_latch_scout[3]
    buffer_count_latch_scin <= cat(buffer_count_latch_scout[2..0], genblk2_gen_b_0_buffer_latch_scout[31])
    genblk2_gen_b_0_buffer_latch_act <= buffer_act_1_1
    genblk2_gen_b_0_buffer_latch_scin <= cat(genblk2_gen_b_0_buffer_latch_scout[30..0], genblk2_gen_b_1_buffer_latch_scout[31])
    genblk2_gen_b_0_buffer_latch_din <= buffer_d_255_224
    genblk2_gen_b_0_xer_latch_scin <= cat(genblk2_gen_b_0_xer_latch_scout[5..0], genblk2_gen_b_1_xer_latch_scout[6])
    genblk2_gen_b_0_xer_latch_din <= xer_d_55_49
    genblk2_gen_b_1_buffer_latch_act <= buffer_act_1_1
    genblk2_gen_b_1_buffer_latch_scin <= cat(genblk2_gen_b_1_buffer_latch_scout[30..0], genblk2_gen_b_2_buffer_latch_scout[31])
    genblk2_gen_b_1_buffer_latch_din <= buffer_d_223_192
    genblk2_gen_b_1_xer_latch_scin <= cat(genblk2_gen_b_1_xer_latch_scout[5..0], genblk2_gen_b_2_xer_latch_scout[6])
    genblk2_gen_b_1_xer_latch_din <= xer_d_48_42
    genblk2_gen_b_2_buffer_latch_act <= buffer_act_1_1
    genblk2_gen_b_2_buffer_latch_scin <= cat(genblk2_gen_b_2_buffer_latch_scout[30..0], genblk2_gen_b_3_buffer_latch_scout[31])
    genblk2_gen_b_2_buffer_latch_din <= buffer_d_191_160
    genblk2_gen_b_2_xer_latch_scin <= cat(genblk2_gen_b_2_xer_latch_scout[5..0], genblk2_gen_b_3_xer_latch_scout[6])
    genblk2_gen_b_2_xer_latch_din <= xer_d_41_35
    genblk2_gen_b_3_buffer_latch_act <= buffer_act_1_1
    genblk2_gen_b_3_buffer_latch_scin <= cat(genblk2_gen_b_3_buffer_latch_scout[30..0], genblk2_gen_b_4_buffer_latch_scout[31])
    genblk2_gen_b_3_buffer_latch_din <= buffer_d_159_128
    genblk2_gen_b_3_xer_latch_scin <= cat(genblk2_gen_b_3_xer_latch_scout[5..0], genblk2_gen_b_4_xer_latch_scout[6])
    genblk2_gen_b_3_xer_latch_din <= xer_d_34_28
    genblk2_gen_b_4_buffer_latch_act <= buffer_act_0_0
    genblk2_gen_b_4_buffer_latch_scin <= cat(genblk2_gen_b_4_buffer_latch_scout[30..0], genblk2_gen_b_5_buffer_latch_scout[31])
    genblk2_gen_b_4_buffer_latch_din <= buffer_d_127_96
    genblk2_gen_b_4_xer_latch_scin <= cat(genblk2_gen_b_4_xer_latch_scout[5..0], genblk2_gen_b_5_xer_latch_scout[6])
    genblk2_gen_b_4_xer_latch_din <= xer_d_27_21
    genblk2_gen_b_5_buffer_latch_act <= buffer_act_0_0
    genblk2_gen_b_5_buffer_latch_scin <= cat(genblk2_gen_b_5_buffer_latch_scout[30..0], genblk2_gen_b_6_buffer_latch_scout[31])
    genblk2_gen_b_5_buffer_latch_din <= buffer_d_95_64
    genblk2_gen_b_5_xer_latch_scin <= cat(genblk2_gen_b_5_xer_latch_scout[5..0], genblk2_gen_b_6_xer_latch_scout[6])
    genblk2_gen_b_5_xer_latch_din <= xer_d_20_14
    genblk2_gen_b_6_buffer_latch_act <= buffer_act_0_0
    genblk2_gen_b_6_buffer_latch_scin <= cat(genblk2_gen_b_6_buffer_latch_scout[30..0], genblk2_gen_b_7_buffer_latch_scout[31])
    genblk2_gen_b_6_buffer_latch_din <= buffer_d_63_32
    genblk2_gen_b_6_xer_latch_scin <= cat(genblk2_gen_b_6_xer_latch_scout[5..0], genblk2_gen_b_7_xer_latch_scout[6])
    genblk2_gen_b_6_xer_latch_din <= xer_d_13_7
    genblk2_gen_b_7_buffer_latch_act <= buffer_act_0_0
    genblk2_gen_b_7_buffer_latch_scin <= cat(genblk2_gen_b_7_buffer_latch_scout[30..0], genblk2_gen_b_0_xer_latch_scout[6])
    genblk2_gen_b_7_buffer_latch_din <= buffer_d_31_0
    genblk2_gen_b_7_xer_latch_scin <= cat(genblk2_gen_b_7_xer_latch_scout[5..0], read_ptr_latch_scout[2])
    genblk2_gen_b_7_xer_latch_din <= xer_d_6_0
    read_ptr_latch_scin <= cat(read_ptr_latch_scout[1..0], write_ptr_latch_scout[2])
    write_ptr_latch_scin <= cat(write_ptr_latch_scout[1..0], new_command_latch_scout)
    new_command_latch_scin <= scan_in
    buffer_d_31_0 <= mux((write_ptr_l2 == gen_buff_buff_loop_7_index), buff_instr_in, genblk2_gen_b_7_buffer_latch_dout)
    buffer_d_63_32 <= mux((write_ptr_l2 == gen_buff_buff_loop_6_index), buff_instr_in, genblk2_gen_b_6_buffer_latch_dout)
    buffer_d_95_64 <= mux((write_ptr_l2 == gen_buff_buff_loop_5_index), buff_instr_in, genblk2_gen_b_5_buffer_latch_dout)
    buffer_d_127_96 <= mux((write_ptr_l2 == gen_buff_buff_loop_4_index), buff_instr_in, genblk2_gen_b_4_buffer_latch_dout)
    buffer_d_159_128 <= mux((write_ptr_l2 == gen_buff_buff_loop_3_index), buff_instr_in, genblk2_gen_b_3_buffer_latch_dout)
    buffer_d_191_160 <= mux((write_ptr_l2 == gen_buff_buff_loop_2_index), buff_instr_in, genblk2_gen_b_2_buffer_latch_dout)
    buffer_d_223_192 <= mux((write_ptr_l2 == gen_buff_buff_loop_1_index), buff_instr_in, genblk2_gen_b_1_buffer_latch_dout)
    buffer_d_255_224 <= mux((write_ptr_l2 == gen_buff_buff_loop_0_index), buff_instr_in, genblk2_gen_b_0_buffer_latch_dout)
    buffer_d <= cat(
      buffer_d_255_224, buffer_d_223_192, buffer_d_191_160, buffer_d_159_128, buffer_d_127_96,
      buffer_d_95_64, buffer_d_63_32, buffer_d_31_0
    )
    xer_d_6_0 <= mux((xer_write_ptr == gen_buff_buff_loop_7_index), xu_iu_ucode_xer_l2, genblk2_gen_b_7_xer_latch_dout)
    xer_d_13_7 <= mux((xer_write_ptr == gen_buff_buff_loop_6_index), xu_iu_ucode_xer_l2, genblk2_gen_b_6_xer_latch_dout)
    xer_d_20_14 <= mux((xer_write_ptr == gen_buff_buff_loop_5_index), xu_iu_ucode_xer_l2, genblk2_gen_b_5_xer_latch_dout)
    xer_d_27_21 <= mux((xer_write_ptr == gen_buff_buff_loop_4_index), xu_iu_ucode_xer_l2, genblk2_gen_b_4_xer_latch_dout)
    xer_d_34_28 <= mux((xer_write_ptr == gen_buff_buff_loop_3_index), xu_iu_ucode_xer_l2, genblk2_gen_b_3_xer_latch_dout)
    xer_d_41_35 <= mux((xer_write_ptr == gen_buff_buff_loop_2_index), xu_iu_ucode_xer_l2, genblk2_gen_b_2_xer_latch_dout)
    xer_d_48_42 <= mux((xer_write_ptr == gen_buff_buff_loop_1_index), xu_iu_ucode_xer_l2, genblk2_gen_b_1_xer_latch_dout)
    xer_d_55_49 <= mux((xer_write_ptr == gen_buff_buff_loop_0_index), xu_iu_ucode_xer_l2, genblk2_gen_b_0_xer_latch_dout)
    xer_d <= cat(
      xer_d_55_49, xer_d_48_42, xer_d_41_35, xer_d_34_28, xer_d_27_21, xer_d_20_14, xer_d_13_7,
      xer_d_6_0
    )
    buffer_act_0_0 <= (new_command_l2 & write_ptr_l2[2])
    buffer_act_1_1 <= (new_command_l2 & (~write_ptr_l2[2]))
    buffer_act <= cat(buffer_act_1_1, buffer_act_0_0)
    sov <= cat(
      buffer_count_latch_scout, genblk2_gen_b_0_buffer_latch_scout,
      genblk2_gen_b_1_buffer_latch_scout, genblk2_gen_b_2_buffer_latch_scout,
      genblk2_gen_b_3_buffer_latch_scout, genblk2_gen_b_4_buffer_latch_scout,
      genblk2_gen_b_5_buffer_latch_scout, genblk2_gen_b_6_buffer_latch_scout,
      genblk2_gen_b_7_buffer_latch_scout, genblk2_gen_b_0_xer_latch_scout,
      genblk2_gen_b_1_xer_latch_scout, genblk2_gen_b_2_xer_latch_scout,
      genblk2_gen_b_3_xer_latch_scout, genblk2_gen_b_4_xer_latch_scout,
      genblk2_gen_b_5_xer_latch_scout, genblk2_gen_b_6_xer_latch_scout,
      genblk2_gen_b_7_xer_latch_scout, read_ptr_latch_scout, write_ptr_latch_scout,
      new_command_latch_scout
    )
    buffer_l2 <= cat(
      genblk2_gen_b_0_buffer_latch_dout, genblk2_gen_b_1_buffer_latch_dout,
      genblk2_gen_b_2_buffer_latch_dout, genblk2_gen_b_3_buffer_latch_dout,
      genblk2_gen_b_4_buffer_latch_dout, genblk2_gen_b_5_buffer_latch_dout,
      genblk2_gen_b_6_buffer_latch_dout, genblk2_gen_b_7_buffer_latch_dout
    )
    xer_l2 <= cat(
      genblk2_gen_b_0_xer_latch_dout, genblk2_gen_b_1_xer_latch_dout, genblk2_gen_b_2_xer_latch_dout,
      genblk2_gen_b_3_xer_latch_dout, genblk2_gen_b_4_xer_latch_dout, genblk2_gen_b_5_xer_latch_dout,
      genblk2_gen_b_6_xer_latch_dout, genblk2_gen_b_7_xer_latch_dout
    )
  end
end
