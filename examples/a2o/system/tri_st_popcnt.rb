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
# //*****************************************************************************
# //  Description:  XU Population Count
# //
# //*****************************************************************************

# dev/verilog/trilib/tri_st_popcnt.v:38 (fixed configuration)
class TriStPopcnt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_st_popcnt"
  end

  input :clk
  input :rst
  input :vdd
  input :gnd
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :d_mode_dc
  input :func_sl_force
  input :func_sl_thold_0_b
  input :sg_0
  input :scan_in
  output :scan_out
  input :ex1_act
  input :ex1_instr, width: 2
  input :ex2_popcnt_rs1, width: 64
  output :ex4_popcnt_rt, width: 64

  wire :exx_act_q, width: 2
  wire :exx_act_d, width: 2
  wire :ex2_instr_q, width: 2
  wire :ex3_popcnt_sel_q, width: 3
  wire :ex2_popcnt_sel, width: 3
  wire :ex3_b3_q, width: 8
  wire :ex2_b3, width: 8
  wire :ex3_b2_q, width: 8
  wire :ex2_b2, width: 8
  wire :ex3_b1_q, width: 8
  wire :ex2_b1, width: 8
  wire :ex3_b0_q, width: 8
  wire :ex2_b0, width: 8
  wire :ex4_b3_q, width: 8
  wire :ex4_b2_q, width: 8
  wire :ex4_b1_q, width: 8
  wire :ex4_b0_q, width: 8
  wire :ex4_word0_q, width: 6
  wire :ex3_word0, width: 6
  wire :ex4_word1_q, width: 6
  wire :ex3_word1, width: 6
  wire :ex4_popcnt_sel_q, width: 3
  wire :siv, width: 86
  wire :sov, width: 86
  wire :ex4_popcnt_byte, width: 64
  wire :ex4_popcnt_word, width: 64
  wire :ex4_popcnt_dword, width: 64
  wire :exx_act, width: 3
  wire :byte_gen_0_bytes_b0, width: 8
  wire :byte_gen_0_bytes_y, width: 4
  wire :byte_gen_1_bytes_b0, width: 8
  wire :byte_gen_1_bytes_y, width: 4
  wire :byte_gen_2_bytes_b0, width: 8
  wire :byte_gen_2_bytes_y, width: 4
  wire :byte_gen_3_bytes_b0, width: 8
  wire :byte_gen_3_bytes_y, width: 4
  wire :byte_gen_4_bytes_b0, width: 8
  wire :byte_gen_4_bytes_y, width: 4
  wire :byte_gen_5_bytes_b0, width: 8
  wire :byte_gen_5_bytes_y, width: 4
  wire :byte_gen_6_bytes_b0, width: 8
  wire :byte_gen_6_bytes_y, width: 4
  wire :byte_gen_7_bytes_b0, width: 8
  wire :byte_gen_7_bytes_y, width: 4
  wire :word0_b0, width: 4
  wire :word0_b1, width: 4
  wire :word0_b2, width: 4
  wire :word0_b3, width: 4
  wire :word1_b0, width: 4
  wire :word1_b1, width: 4
  wire :word1_b2, width: 4
  wire :word1_b3, width: 4
  wire :exx_act_latch_act
  wire :exx_act_latch_scin, width: 2
  wire :exx_act_latch_scout, width: 2
  wire :ex2_instr_latch_act
  wire :ex2_instr_latch_scin, width: 2
  wire :ex2_instr_latch_scout, width: 2
  wire :ex3_popcnt_sel_latch_act
  wire :ex3_popcnt_sel_latch_scin, width: 3
  wire :ex3_popcnt_sel_latch_scout, width: 3
  wire :ex3_b3_latch_act
  wire :ex3_b3_latch_scin, width: 8
  wire :ex3_b3_latch_scout, width: 8
  wire :ex3_b2_latch_act
  wire :ex3_b2_latch_scin, width: 8
  wire :ex3_b2_latch_scout, width: 8
  wire :ex3_b1_latch_act
  wire :ex3_b1_latch_scin, width: 8
  wire :ex3_b1_latch_scout, width: 8
  wire :ex3_b0_latch_act
  wire :ex3_b0_latch_scin, width: 8
  wire :ex3_b0_latch_scout, width: 8
  wire :ex4_b3_latch_act
  wire :ex4_b3_latch_scin, width: 8
  wire :ex4_b3_latch_scout, width: 8
  wire :ex4_b2_latch_act
  wire :ex4_b2_latch_scin, width: 8
  wire :ex4_b2_latch_scout, width: 8
  wire :ex4_b1_latch_act
  wire :ex4_b1_latch_scin, width: 8
  wire :ex4_b1_latch_scout, width: 8
  wire :ex4_b0_latch_act
  wire :ex4_b0_latch_scin, width: 8
  wire :ex4_b0_latch_scout, width: 8
  wire :ex4_word0_latch_act
  wire :ex4_word0_latch_scin, width: 6
  wire :ex4_word0_latch_scout, width: 6
  wire :ex4_word1_latch_act
  wire :ex4_word1_latch_scin, width: 6
  wire :ex4_word1_latch_scout, width: 6
  wire :ex4_popcnt_sel_latch_act
  wire :ex4_popcnt_sel_latch_scin, width: 3
  wire :ex4_popcnt_sel_latch_scout, width: 3
  wire :ex4_popcnt_byte_0_0
  wire :ex4_popcnt_byte_1_1
  wire :ex4_popcnt_byte_2_2
  wire :ex4_popcnt_byte_3_3
  wire :ex4_popcnt_byte_8_8
  wire :ex4_popcnt_byte_9_9
  wire :ex4_popcnt_byte_10_10
  wire :ex4_popcnt_byte_11_11
  wire :ex4_popcnt_byte_16_16
  wire :ex4_popcnt_byte_17_17
  wire :ex4_popcnt_byte_18_18
  wire :ex4_popcnt_byte_19_19
  wire :ex4_popcnt_byte_24_24
  wire :ex4_popcnt_byte_25_25
  wire :ex4_popcnt_byte_26_26
  wire :ex4_popcnt_byte_27_27
  wire :ex4_popcnt_byte_32_32
  wire :ex4_popcnt_byte_33_33
  wire :ex4_popcnt_byte_34_34
  wire :ex4_popcnt_byte_35_35
  wire :ex4_popcnt_byte_40_40
  wire :ex4_popcnt_byte_41_41
  wire :ex4_popcnt_byte_42_42
  wire :ex4_popcnt_byte_43_43
  wire :ex4_popcnt_byte_48_48
  wire :ex4_popcnt_byte_49_49
  wire :ex4_popcnt_byte_50_50
  wire :ex4_popcnt_byte_51_51
  wire :ex4_popcnt_byte_56_56
  wire :ex4_popcnt_byte_57_57
  wire :ex4_popcnt_byte_58_58
  wire :ex4_popcnt_byte_59_59
  wire :ex4_popcnt_dword_6_0, width: 7
  wire :ex2_popcnt_sel_0_0
  wire :ex2_popcnt_sel_1_1
  wire :ex2_popcnt_sel_2_2
  wire :ex2_b0_0_0
  wire :ex2_b0_1_1
  wire :ex2_b0_2_2
  wire :ex2_b0_3_3
  wire :ex2_b0_4_4
  wire :ex2_b0_5_5
  wire :ex2_b0_6_6
  wire :ex2_b0_7_7
  wire :ex2_b1_0_0
  wire :ex2_b1_1_1
  wire :ex2_b1_2_2
  wire :ex2_b1_3_3
  wire :ex2_b1_4_4
  wire :ex2_b1_5_5
  wire :ex2_b1_6_6
  wire :ex2_b1_7_7
  wire :ex2_b2_0_0
  wire :ex2_b2_1_1
  wire :ex2_b2_2_2
  wire :ex2_b2_3_3
  wire :ex2_b2_4_4
  wire :ex2_b2_5_5
  wire :ex2_b2_6_6
  wire :ex2_b2_7_7
  wire :ex2_b3_0_0
  wire :ex2_b3_1_1
  wire :ex2_b3_2_2
  wire :ex2_b3_3_3
  wire :ex2_b3_4_4
  wire :ex2_b3_5_5
  wire :ex2_b3_6_6
  wire :ex2_b3_7_7

  instance :byte_gen_0_bytes, TriStPopcntByte
  port :byte_gen_0_bytes_b0 => [:byte_gen_0_bytes, :b0]
  port [:byte_gen_0_bytes, :y] => :byte_gen_0_bytes_y
  port :vdd => [:byte_gen_0_bytes, :vdd]
  port :gnd => [:byte_gen_0_bytes, :gnd]

  instance :byte_gen_1_bytes, TriStPopcntByte
  port :byte_gen_1_bytes_b0 => [:byte_gen_1_bytes, :b0]
  port [:byte_gen_1_bytes, :y] => :byte_gen_1_bytes_y
  port :vdd => [:byte_gen_1_bytes, :vdd]
  port :gnd => [:byte_gen_1_bytes, :gnd]

  instance :byte_gen_2_bytes, TriStPopcntByte
  port :byte_gen_2_bytes_b0 => [:byte_gen_2_bytes, :b0]
  port [:byte_gen_2_bytes, :y] => :byte_gen_2_bytes_y
  port :vdd => [:byte_gen_2_bytes, :vdd]
  port :gnd => [:byte_gen_2_bytes, :gnd]

  instance :byte_gen_3_bytes, TriStPopcntByte
  port :byte_gen_3_bytes_b0 => [:byte_gen_3_bytes, :b0]
  port [:byte_gen_3_bytes, :y] => :byte_gen_3_bytes_y
  port :vdd => [:byte_gen_3_bytes, :vdd]
  port :gnd => [:byte_gen_3_bytes, :gnd]

  instance :byte_gen_4_bytes, TriStPopcntByte
  port :byte_gen_4_bytes_b0 => [:byte_gen_4_bytes, :b0]
  port [:byte_gen_4_bytes, :y] => :byte_gen_4_bytes_y
  port :vdd => [:byte_gen_4_bytes, :vdd]
  port :gnd => [:byte_gen_4_bytes, :gnd]

  instance :byte_gen_5_bytes, TriStPopcntByte
  port :byte_gen_5_bytes_b0 => [:byte_gen_5_bytes, :b0]
  port [:byte_gen_5_bytes, :y] => :byte_gen_5_bytes_y
  port :vdd => [:byte_gen_5_bytes, :vdd]
  port :gnd => [:byte_gen_5_bytes, :gnd]

  instance :byte_gen_6_bytes, TriStPopcntByte
  port :byte_gen_6_bytes_b0 => [:byte_gen_6_bytes, :b0]
  port [:byte_gen_6_bytes, :y] => :byte_gen_6_bytes_y
  port :vdd => [:byte_gen_6_bytes, :vdd]
  port :gnd => [:byte_gen_6_bytes, :gnd]

  instance :byte_gen_7_bytes, TriStPopcntByte
  port :byte_gen_7_bytes_b0 => [:byte_gen_7_bytes, :b0]
  port [:byte_gen_7_bytes, :y] => :byte_gen_7_bytes_y
  port :vdd => [:byte_gen_7_bytes, :vdd]
  port :gnd => [:byte_gen_7_bytes, :gnd]

  instance :word0, TriStPopcntWord
  port :word0_b0 => [:word0, :b0]
  port :word0_b1 => [:word0, :b1]
  port :word0_b2 => [:word0, :b2]
  port :word0_b3 => [:word0, :b3]
  port [:word0, :y] => :ex3_word0
  port :vdd => [:word0, :vdd]
  port :gnd => [:word0, :gnd]

  instance :word1, TriStPopcntWord
  port :word1_b0 => [:word1, :b0]
  port :word1_b1 => [:word1, :b1]
  port :word1_b2 => [:word1, :b2]
  port :word1_b3 => [:word1, :b3]
  port [:word1, :y] => :ex3_word1
  port :vdd => [:word1, :vdd]
  port :gnd => [:word1, :gnd]

  instance :exx_act_latch, TriRlmregP13
  port :vdd => [:exx_act_latch, :vd]
  port :gnd => [:exx_act_latch, :gd]
  port :clk => [:exx_act_latch, :clk]
  port :rst => [:exx_act_latch, :rst]
  port :exx_act_latch_act => [:exx_act_latch, :act]
  port :func_sl_force => [:exx_act_latch, :force_t]
  port :func_sl_thold_0_b => [:exx_act_latch, :thold_b]
  port :d_mode_dc => [:exx_act_latch, :d_mode]
  port :sg_0 => [:exx_act_latch, :sg]
  port :delay_lclkr_dc => [:exx_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:exx_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:exx_act_latch, :mpw2_b]
  port :exx_act_latch_scin => [:exx_act_latch, :scin]
  port :exx_act_d => [:exx_act_latch, :din]
  port [:exx_act_latch, :scout] => :exx_act_latch_scout
  port [:exx_act_latch, :dout] => :exx_act_q

  instance :ex2_instr_latch, TriRlmregP13
  port :vdd => [:ex2_instr_latch, :vd]
  port :gnd => [:ex2_instr_latch, :gd]
  port :clk => [:ex2_instr_latch, :clk]
  port :rst => [:ex2_instr_latch, :rst]
  port :ex2_instr_latch_act => [:ex2_instr_latch, :act]
  port :func_sl_force => [:ex2_instr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_instr_latch, :thold_b]
  port :d_mode_dc => [:ex2_instr_latch, :d_mode]
  port :sg_0 => [:ex2_instr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_instr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_instr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_instr_latch, :mpw2_b]
  port :ex2_instr_latch_scin => [:ex2_instr_latch, :scin]
  port :ex1_instr => [:ex2_instr_latch, :din]
  port [:ex2_instr_latch, :scout] => :ex2_instr_latch_scout
  port [:ex2_instr_latch, :dout] => :ex2_instr_q

  instance :ex3_popcnt_sel_latch, TriRlmregP22
  port :vdd => [:ex3_popcnt_sel_latch, :vd]
  port :gnd => [:ex3_popcnt_sel_latch, :gd]
  port :clk => [:ex3_popcnt_sel_latch, :clk]
  port :rst => [:ex3_popcnt_sel_latch, :rst]
  port :ex3_popcnt_sel_latch_act => [:ex3_popcnt_sel_latch, :act]
  port :func_sl_force => [:ex3_popcnt_sel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_popcnt_sel_latch, :thold_b]
  port :d_mode_dc => [:ex3_popcnt_sel_latch, :d_mode]
  port :sg_0 => [:ex3_popcnt_sel_latch, :sg]
  port :delay_lclkr_dc => [:ex3_popcnt_sel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_popcnt_sel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_popcnt_sel_latch, :mpw2_b]
  port :ex3_popcnt_sel_latch_scin => [:ex3_popcnt_sel_latch, :scin]
  port :ex2_popcnt_sel => [:ex3_popcnt_sel_latch, :din]
  port [:ex3_popcnt_sel_latch, :scout] => :ex3_popcnt_sel_latch_scout
  port [:ex3_popcnt_sel_latch, :dout] => :ex3_popcnt_sel_q

  instance :ex3_b3_latch, TriRlmregP16
  port :vdd => [:ex3_b3_latch, :vd]
  port :gnd => [:ex3_b3_latch, :gd]
  port :clk => [:ex3_b3_latch, :clk]
  port :rst => [:ex3_b3_latch, :rst]
  port :ex3_b3_latch_act => [:ex3_b3_latch, :act]
  port :func_sl_force => [:ex3_b3_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_b3_latch, :thold_b]
  port :d_mode_dc => [:ex3_b3_latch, :d_mode]
  port :sg_0 => [:ex3_b3_latch, :sg]
  port :delay_lclkr_dc => [:ex3_b3_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_b3_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_b3_latch, :mpw2_b]
  port :ex3_b3_latch_scin => [:ex3_b3_latch, :scin]
  port :ex2_b3 => [:ex3_b3_latch, :din]
  port [:ex3_b3_latch, :scout] => :ex3_b3_latch_scout
  port [:ex3_b3_latch, :dout] => :ex3_b3_q

  instance :ex3_b2_latch, TriRlmregP16
  port :vdd => [:ex3_b2_latch, :vd]
  port :gnd => [:ex3_b2_latch, :gd]
  port :clk => [:ex3_b2_latch, :clk]
  port :rst => [:ex3_b2_latch, :rst]
  port :ex3_b2_latch_act => [:ex3_b2_latch, :act]
  port :func_sl_force => [:ex3_b2_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_b2_latch, :thold_b]
  port :d_mode_dc => [:ex3_b2_latch, :d_mode]
  port :sg_0 => [:ex3_b2_latch, :sg]
  port :delay_lclkr_dc => [:ex3_b2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_b2_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_b2_latch, :mpw2_b]
  port :ex3_b2_latch_scin => [:ex3_b2_latch, :scin]
  port :ex2_b2 => [:ex3_b2_latch, :din]
  port [:ex3_b2_latch, :scout] => :ex3_b2_latch_scout
  port [:ex3_b2_latch, :dout] => :ex3_b2_q

  instance :ex3_b1_latch, TriRlmregP16
  port :vdd => [:ex3_b1_latch, :vd]
  port :gnd => [:ex3_b1_latch, :gd]
  port :clk => [:ex3_b1_latch, :clk]
  port :rst => [:ex3_b1_latch, :rst]
  port :ex3_b1_latch_act => [:ex3_b1_latch, :act]
  port :func_sl_force => [:ex3_b1_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_b1_latch, :thold_b]
  port :d_mode_dc => [:ex3_b1_latch, :d_mode]
  port :sg_0 => [:ex3_b1_latch, :sg]
  port :delay_lclkr_dc => [:ex3_b1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_b1_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_b1_latch, :mpw2_b]
  port :ex3_b1_latch_scin => [:ex3_b1_latch, :scin]
  port :ex2_b1 => [:ex3_b1_latch, :din]
  port [:ex3_b1_latch, :scout] => :ex3_b1_latch_scout
  port [:ex3_b1_latch, :dout] => :ex3_b1_q

  instance :ex3_b0_latch, TriRlmregP16
  port :vdd => [:ex3_b0_latch, :vd]
  port :gnd => [:ex3_b0_latch, :gd]
  port :clk => [:ex3_b0_latch, :clk]
  port :rst => [:ex3_b0_latch, :rst]
  port :ex3_b0_latch_act => [:ex3_b0_latch, :act]
  port :func_sl_force => [:ex3_b0_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_b0_latch, :thold_b]
  port :d_mode_dc => [:ex3_b0_latch, :d_mode]
  port :sg_0 => [:ex3_b0_latch, :sg]
  port :delay_lclkr_dc => [:ex3_b0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_b0_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_b0_latch, :mpw2_b]
  port :ex3_b0_latch_scin => [:ex3_b0_latch, :scin]
  port :ex2_b0 => [:ex3_b0_latch, :din]
  port [:ex3_b0_latch, :scout] => :ex3_b0_latch_scout
  port [:ex3_b0_latch, :dout] => :ex3_b0_q

  instance :ex4_b3_latch, TriRlmregP16
  port :vdd => [:ex4_b3_latch, :vd]
  port :gnd => [:ex4_b3_latch, :gd]
  port :clk => [:ex4_b3_latch, :clk]
  port :rst => [:ex4_b3_latch, :rst]
  port :ex4_b3_latch_act => [:ex4_b3_latch, :act]
  port :func_sl_force => [:ex4_b3_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_b3_latch, :thold_b]
  port :d_mode_dc => [:ex4_b3_latch, :d_mode]
  port :sg_0 => [:ex4_b3_latch, :sg]
  port :delay_lclkr_dc => [:ex4_b3_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_b3_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_b3_latch, :mpw2_b]
  port :ex4_b3_latch_scin => [:ex4_b3_latch, :scin]
  port :ex3_b3_q => [:ex4_b3_latch, :din]
  port [:ex4_b3_latch, :scout] => :ex4_b3_latch_scout
  port [:ex4_b3_latch, :dout] => :ex4_b3_q

  instance :ex4_b2_latch, TriRlmregP16
  port :vdd => [:ex4_b2_latch, :vd]
  port :gnd => [:ex4_b2_latch, :gd]
  port :clk => [:ex4_b2_latch, :clk]
  port :rst => [:ex4_b2_latch, :rst]
  port :ex4_b2_latch_act => [:ex4_b2_latch, :act]
  port :func_sl_force => [:ex4_b2_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_b2_latch, :thold_b]
  port :d_mode_dc => [:ex4_b2_latch, :d_mode]
  port :sg_0 => [:ex4_b2_latch, :sg]
  port :delay_lclkr_dc => [:ex4_b2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_b2_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_b2_latch, :mpw2_b]
  port :ex4_b2_latch_scin => [:ex4_b2_latch, :scin]
  port :ex3_b2_q => [:ex4_b2_latch, :din]
  port [:ex4_b2_latch, :scout] => :ex4_b2_latch_scout
  port [:ex4_b2_latch, :dout] => :ex4_b2_q

  instance :ex4_b1_latch, TriRlmregP16
  port :vdd => [:ex4_b1_latch, :vd]
  port :gnd => [:ex4_b1_latch, :gd]
  port :clk => [:ex4_b1_latch, :clk]
  port :rst => [:ex4_b1_latch, :rst]
  port :ex4_b1_latch_act => [:ex4_b1_latch, :act]
  port :func_sl_force => [:ex4_b1_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_b1_latch, :thold_b]
  port :d_mode_dc => [:ex4_b1_latch, :d_mode]
  port :sg_0 => [:ex4_b1_latch, :sg]
  port :delay_lclkr_dc => [:ex4_b1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_b1_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_b1_latch, :mpw2_b]
  port :ex4_b1_latch_scin => [:ex4_b1_latch, :scin]
  port :ex3_b1_q => [:ex4_b1_latch, :din]
  port [:ex4_b1_latch, :scout] => :ex4_b1_latch_scout
  port [:ex4_b1_latch, :dout] => :ex4_b1_q

  instance :ex4_b0_latch, TriRlmregP16
  port :vdd => [:ex4_b0_latch, :vd]
  port :gnd => [:ex4_b0_latch, :gd]
  port :clk => [:ex4_b0_latch, :clk]
  port :rst => [:ex4_b0_latch, :rst]
  port :ex4_b0_latch_act => [:ex4_b0_latch, :act]
  port :func_sl_force => [:ex4_b0_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_b0_latch, :thold_b]
  port :d_mode_dc => [:ex4_b0_latch, :d_mode]
  port :sg_0 => [:ex4_b0_latch, :sg]
  port :delay_lclkr_dc => [:ex4_b0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_b0_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_b0_latch, :mpw2_b]
  port :ex4_b0_latch_scin => [:ex4_b0_latch, :scin]
  port :ex3_b0_q => [:ex4_b0_latch, :din]
  port [:ex4_b0_latch, :scout] => :ex4_b0_latch_scout
  port [:ex4_b0_latch, :dout] => :ex4_b0_q

  instance :ex4_word0_latch, TriRlmregP3
  port :vdd => [:ex4_word0_latch, :vd]
  port :gnd => [:ex4_word0_latch, :gd]
  port :clk => [:ex4_word0_latch, :clk]
  port :rst => [:ex4_word0_latch, :rst]
  port :ex4_word0_latch_act => [:ex4_word0_latch, :act]
  port :func_sl_force => [:ex4_word0_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_word0_latch, :thold_b]
  port :d_mode_dc => [:ex4_word0_latch, :d_mode]
  port :sg_0 => [:ex4_word0_latch, :sg]
  port :delay_lclkr_dc => [:ex4_word0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_word0_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_word0_latch, :mpw2_b]
  port :ex4_word0_latch_scin => [:ex4_word0_latch, :scin]
  port :ex3_word0 => [:ex4_word0_latch, :din]
  port [:ex4_word0_latch, :scout] => :ex4_word0_latch_scout
  port [:ex4_word0_latch, :dout] => :ex4_word0_q

  instance :ex4_word1_latch, TriRlmregP3
  port :vdd => [:ex4_word1_latch, :vd]
  port :gnd => [:ex4_word1_latch, :gd]
  port :clk => [:ex4_word1_latch, :clk]
  port :rst => [:ex4_word1_latch, :rst]
  port :ex4_word1_latch_act => [:ex4_word1_latch, :act]
  port :func_sl_force => [:ex4_word1_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_word1_latch, :thold_b]
  port :d_mode_dc => [:ex4_word1_latch, :d_mode]
  port :sg_0 => [:ex4_word1_latch, :sg]
  port :delay_lclkr_dc => [:ex4_word1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_word1_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_word1_latch, :mpw2_b]
  port :ex4_word1_latch_scin => [:ex4_word1_latch, :scin]
  port :ex3_word1 => [:ex4_word1_latch, :din]
  port [:ex4_word1_latch, :scout] => :ex4_word1_latch_scout
  port [:ex4_word1_latch, :dout] => :ex4_word1_q

  instance :ex4_popcnt_sel_latch, TriRlmregP22
  port :vdd => [:ex4_popcnt_sel_latch, :vd]
  port :gnd => [:ex4_popcnt_sel_latch, :gd]
  port :clk => [:ex4_popcnt_sel_latch, :clk]
  port :rst => [:ex4_popcnt_sel_latch, :rst]
  port :ex4_popcnt_sel_latch_act => [:ex4_popcnt_sel_latch, :act]
  port :func_sl_force => [:ex4_popcnt_sel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_popcnt_sel_latch, :thold_b]
  port :d_mode_dc => [:ex4_popcnt_sel_latch, :d_mode]
  port :sg_0 => [:ex4_popcnt_sel_latch, :sg]
  port :delay_lclkr_dc => [:ex4_popcnt_sel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_popcnt_sel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_popcnt_sel_latch, :mpw2_b]
  port :ex4_popcnt_sel_latch_scin => [:ex4_popcnt_sel_latch, :scin]
  port :ex3_popcnt_sel_q => [:ex4_popcnt_sel_latch, :din]
  port [:ex4_popcnt_sel_latch, :scout] => :ex4_popcnt_sel_latch_scout
  port [:ex4_popcnt_sel_latch, :dout] => :ex4_popcnt_sel_q

  behavior do
    exx_act_d <= cat(ex1_act, exx_act_q[1])
    exx_act <= cat(ex1_act, exx_act_q)
    _ex4_popcnt_rt_1 = ((ex4_popcnt_byte & ex4_popcnt_sel_q[2].replicate(64)) | (ex4_popcnt_word & ex4_popcnt_sel_q[1].replicate(64)))
    ex4_popcnt_rt <= (_ex4_popcnt_rt_1 | (ex4_popcnt_dword & ex4_popcnt_sel_q[0].replicate(64)))
    _siv_2 = cat(
      exx_act_latch_scout[0], ex2_instr_latch_scout, ex3_popcnt_sel_latch_scout, ex3_b3_latch_scout,
      ex3_b2_latch_scout, ex3_b1_latch_scout, ex3_b0_latch_scout, ex4_b3_latch_scout,
      ex4_b2_latch_scout, ex4_b1_latch_scout, ex4_b0_latch_scout, ex4_word0_latch_scout,
      ex4_word1_latch_scout, ex4_popcnt_sel_latch_scout
    )
    siv <= cat(_siv_2, scan_in)
    scan_out <= exx_act_latch_scout[1]
    byte_gen_0_bytes_b0 <= ex2_popcnt_rs1[63..56]
    byte_gen_1_bytes_b0 <= ex2_popcnt_rs1[55..48]
    byte_gen_2_bytes_b0 <= ex2_popcnt_rs1[47..40]
    byte_gen_3_bytes_b0 <= ex2_popcnt_rs1[39..32]
    byte_gen_4_bytes_b0 <= ex2_popcnt_rs1[31..24]
    byte_gen_5_bytes_b0 <= ex2_popcnt_rs1[23..16]
    byte_gen_6_bytes_b0 <= ex2_popcnt_rs1[15..8]
    byte_gen_7_bytes_b0 <= ex2_popcnt_rs1[7..0]
    word0_b0 <= ex3_b0_q[7..4]
    word0_b1 <= ex3_b1_q[7..4]
    word0_b2 <= ex3_b2_q[7..4]
    word0_b3 <= ex3_b3_q[7..4]
    word1_b0 <= ex3_b0_q[3..0]
    word1_b1 <= ex3_b1_q[3..0]
    word1_b2 <= ex3_b2_q[3..0]
    word1_b3 <= ex3_b3_q[3..0]
    exx_act_latch_act <= lit(1, width: 1)
    exx_act_latch_scin <= cat(exx_act_latch_scout[0], ex2_instr_latch_scout[1])
    ex2_instr_latch_act <= ex1_act
    ex2_instr_latch_scin <= cat(ex2_instr_latch_scout[0], ex3_popcnt_sel_latch_scout[2])
    ex3_popcnt_sel_latch_act <= exx_act_q[1]
    ex3_popcnt_sel_latch_scin <= cat(ex3_popcnt_sel_latch_scout[1..0], ex3_b3_latch_scout[7])
    ex3_b3_latch_act <= exx_act_q[1]
    ex3_b3_latch_scin <= cat(ex3_b3_latch_scout[6..0], ex3_b2_latch_scout[7])
    ex3_b2_latch_act <= exx_act_q[1]
    ex3_b2_latch_scin <= cat(ex3_b2_latch_scout[6..0], ex3_b1_latch_scout[7])
    ex3_b1_latch_act <= exx_act_q[1]
    ex3_b1_latch_scin <= cat(ex3_b1_latch_scout[6..0], ex3_b0_latch_scout[7])
    ex3_b0_latch_act <= exx_act_q[1]
    ex3_b0_latch_scin <= cat(ex3_b0_latch_scout[6..0], ex4_b3_latch_scout[7])
    ex4_b3_latch_act <= exx_act_q[0]
    ex4_b3_latch_scin <= cat(ex4_b3_latch_scout[6..0], ex4_b2_latch_scout[7])
    ex4_b2_latch_act <= exx_act_q[0]
    ex4_b2_latch_scin <= cat(ex4_b2_latch_scout[6..0], ex4_b1_latch_scout[7])
    ex4_b1_latch_act <= exx_act_q[0]
    ex4_b1_latch_scin <= cat(ex4_b1_latch_scout[6..0], ex4_b0_latch_scout[7])
    ex4_b0_latch_act <= exx_act_q[0]
    ex4_b0_latch_scin <= cat(ex4_b0_latch_scout[6..0], ex4_word0_latch_scout[5])
    ex4_word0_latch_act <= exx_act_q[0]
    ex4_word0_latch_scin <= cat(ex4_word0_latch_scout[4..0], ex4_word1_latch_scout[5])
    ex4_word1_latch_act <= exx_act_q[0]
    ex4_word1_latch_scin <= cat(ex4_word1_latch_scout[4..0], ex4_popcnt_sel_latch_scout[2])
    ex4_popcnt_sel_latch_act <= exx_act_q[0]
    ex4_popcnt_sel_latch_scin <= cat(ex4_popcnt_sel_latch_scout[1..0], scan_in)
    ex4_popcnt_byte_0_0 <= ex4_b0_q[0]
    ex4_popcnt_byte_1_1 <= ex4_b1_q[0]
    ex4_popcnt_byte_2_2 <= ex4_b2_q[0]
    ex4_popcnt_byte_3_3 <= ex4_b3_q[0]
    ex4_popcnt_byte_8_8 <= ex4_b0_q[1]
    ex4_popcnt_byte_9_9 <= ex4_b1_q[1]
    ex4_popcnt_byte_10_10 <= ex4_b2_q[1]
    ex4_popcnt_byte_11_11 <= ex4_b3_q[1]
    ex4_popcnt_byte_16_16 <= ex4_b0_q[2]
    ex4_popcnt_byte_17_17 <= ex4_b1_q[2]
    ex4_popcnt_byte_18_18 <= ex4_b2_q[2]
    ex4_popcnt_byte_19_19 <= ex4_b3_q[2]
    ex4_popcnt_byte_24_24 <= ex4_b0_q[3]
    ex4_popcnt_byte_25_25 <= ex4_b1_q[3]
    ex4_popcnt_byte_26_26 <= ex4_b2_q[3]
    ex4_popcnt_byte_27_27 <= ex4_b3_q[3]
    ex4_popcnt_byte_32_32 <= ex4_b0_q[4]
    ex4_popcnt_byte_33_33 <= ex4_b1_q[4]
    ex4_popcnt_byte_34_34 <= ex4_b2_q[4]
    ex4_popcnt_byte_35_35 <= ex4_b3_q[4]
    ex4_popcnt_byte_40_40 <= ex4_b0_q[5]
    ex4_popcnt_byte_41_41 <= ex4_b1_q[5]
    ex4_popcnt_byte_42_42 <= ex4_b2_q[5]
    ex4_popcnt_byte_43_43 <= ex4_b3_q[5]
    ex4_popcnt_byte_48_48 <= ex4_b0_q[6]
    ex4_popcnt_byte_49_49 <= ex4_b1_q[6]
    ex4_popcnt_byte_50_50 <= ex4_b2_q[6]
    ex4_popcnt_byte_51_51 <= ex4_b3_q[6]
    ex4_popcnt_byte_56_56 <= ex4_b0_q[7]
    ex4_popcnt_byte_57_57 <= ex4_b1_q[7]
    ex4_popcnt_byte_58_58 <= ex4_b2_q[7]
    ex4_popcnt_byte_59_59 <= ex4_b3_q[7]
    ex4_popcnt_byte <= cat(
      lit(0, width: 4), ex4_popcnt_byte_59_59, ex4_popcnt_byte_58_58, ex4_popcnt_byte_57_57,
      ex4_popcnt_byte_56_56, lit(0, width: 4), ex4_popcnt_byte_51_51, ex4_popcnt_byte_50_50,
      ex4_popcnt_byte_49_49, ex4_popcnt_byte_48_48, lit(0, width: 4), ex4_popcnt_byte_43_43,
      ex4_popcnt_byte_42_42, ex4_popcnt_byte_41_41, ex4_popcnt_byte_40_40, lit(0, width: 4),
      ex4_popcnt_byte_35_35, ex4_popcnt_byte_34_34, ex4_popcnt_byte_33_33, ex4_popcnt_byte_32_32,
      lit(0, width: 4), ex4_popcnt_byte_27_27, ex4_popcnt_byte_26_26, ex4_popcnt_byte_25_25,
      ex4_popcnt_byte_24_24, lit(0, width: 4), ex4_popcnt_byte_19_19, ex4_popcnt_byte_18_18,
      ex4_popcnt_byte_17_17, ex4_popcnt_byte_16_16, lit(0, width: 4), ex4_popcnt_byte_11_11,
      ex4_popcnt_byte_10_10, ex4_popcnt_byte_9_9, ex4_popcnt_byte_8_8, lit(0, width: 4),
      ex4_popcnt_byte_3_3, ex4_popcnt_byte_2_2, ex4_popcnt_byte_1_1, ex4_popcnt_byte_0_0
    )
    ex4_popcnt_word <= cat(lit(0, width: 26), ex4_word0_q, lit(0, width: 26), ex4_word1_q)
    ex4_popcnt_dword_6_0 <= (cat(lit(0, width: 1), ex4_word0_q) + cat(lit(0, width: 1), ex4_word1_q)).resize(7)
    ex4_popcnt_dword <= cat(lit(0, width: 57), ex4_popcnt_dword_6_0)
    ex2_popcnt_sel_0_0 <= (ex2_instr_q == lit(3, width: 2))
    ex2_popcnt_sel_1_1 <= (ex2_instr_q == lit(2, width: 2))
    ex2_popcnt_sel_2_2 <= (ex2_instr_q == lit(0, width: 2))
    ex2_popcnt_sel <= cat(ex2_popcnt_sel_2_2, ex2_popcnt_sel_1_1, ex2_popcnt_sel_0_0)
    ex2_b0_0_0 <= byte_gen_7_bytes_y[0]
    ex2_b0_1_1 <= byte_gen_6_bytes_y[0]
    ex2_b0_2_2 <= byte_gen_5_bytes_y[0]
    ex2_b0_3_3 <= byte_gen_4_bytes_y[0]
    ex2_b0_4_4 <= byte_gen_3_bytes_y[0]
    ex2_b0_5_5 <= byte_gen_2_bytes_y[0]
    ex2_b0_6_6 <= byte_gen_1_bytes_y[0]
    ex2_b0_7_7 <= byte_gen_0_bytes_y[0]
    ex2_b0 <= cat(
      ex2_b0_7_7, ex2_b0_6_6, ex2_b0_5_5, ex2_b0_4_4, ex2_b0_3_3, ex2_b0_2_2, ex2_b0_1_1, ex2_b0_0_0
    )
    ex2_b1_0_0 <= byte_gen_7_bytes_y[1]
    ex2_b1_1_1 <= byte_gen_6_bytes_y[1]
    ex2_b1_2_2 <= byte_gen_5_bytes_y[1]
    ex2_b1_3_3 <= byte_gen_4_bytes_y[1]
    ex2_b1_4_4 <= byte_gen_3_bytes_y[1]
    ex2_b1_5_5 <= byte_gen_2_bytes_y[1]
    ex2_b1_6_6 <= byte_gen_1_bytes_y[1]
    ex2_b1_7_7 <= byte_gen_0_bytes_y[1]
    ex2_b1 <= cat(
      ex2_b1_7_7, ex2_b1_6_6, ex2_b1_5_5, ex2_b1_4_4, ex2_b1_3_3, ex2_b1_2_2, ex2_b1_1_1, ex2_b1_0_0
    )
    ex2_b2_0_0 <= byte_gen_7_bytes_y[2]
    ex2_b2_1_1 <= byte_gen_6_bytes_y[2]
    ex2_b2_2_2 <= byte_gen_5_bytes_y[2]
    ex2_b2_3_3 <= byte_gen_4_bytes_y[2]
    ex2_b2_4_4 <= byte_gen_3_bytes_y[2]
    ex2_b2_5_5 <= byte_gen_2_bytes_y[2]
    ex2_b2_6_6 <= byte_gen_1_bytes_y[2]
    ex2_b2_7_7 <= byte_gen_0_bytes_y[2]
    ex2_b2 <= cat(
      ex2_b2_7_7, ex2_b2_6_6, ex2_b2_5_5, ex2_b2_4_4, ex2_b2_3_3, ex2_b2_2_2, ex2_b2_1_1, ex2_b2_0_0
    )
    ex2_b3_0_0 <= byte_gen_7_bytes_y[3]
    ex2_b3_1_1 <= byte_gen_6_bytes_y[3]
    ex2_b3_2_2 <= byte_gen_5_bytes_y[3]
    ex2_b3_3_3 <= byte_gen_4_bytes_y[3]
    ex2_b3_4_4 <= byte_gen_3_bytes_y[3]
    ex2_b3_5_5 <= byte_gen_2_bytes_y[3]
    ex2_b3_6_6 <= byte_gen_1_bytes_y[3]
    ex2_b3_7_7 <= byte_gen_0_bytes_y[3]
    ex2_b3 <= cat(
      ex2_b3_7_7, ex2_b3_6_6, ex2_b3_5_5, ex2_b3_4_4, ex2_b3_3_3, ex2_b3_2_2, ex2_b3_1_1, ex2_b3_0_0
    )
    sov <= cat(
      exx_act_latch_scout, ex2_instr_latch_scout, ex3_popcnt_sel_latch_scout, ex3_b3_latch_scout,
      ex3_b2_latch_scout, ex3_b1_latch_scout, ex3_b0_latch_scout, ex4_b3_latch_scout,
      ex4_b2_latch_scout, ex4_b1_latch_scout, ex4_b0_latch_scout, ex4_word0_latch_scout,
      ex4_word1_latch_scout, ex4_popcnt_sel_latch_scout
    )
  end
end
