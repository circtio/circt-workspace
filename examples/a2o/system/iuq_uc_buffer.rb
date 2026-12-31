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
# //* TITLE: IU Microcode Buffers
# //*
# //* NAME: iuq_uc_buffer.v
# //*
# //*********************************************************************

# dev/verilog/work/iuq_uc_buffer.v:42 (fixed configuration)
class IuqUcBuffer < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_uc_buffer"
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
  input :iu3_val_l2, width: 4
  input :iu3_ifar_l2, width: 20
  input :iu3_2ucode_l2
  input :iu3_0_instr_l2, width: 34
  input :iu3_1_instr_l2, width: 34
  input :iu3_2_instr_l2, width: 34
  input :iu3_3_instr_l2, width: 34
  input :ic_bp_iu2_flush
  input :ic_bp_iu3_flush
  input :ic_bp_iu3_ecc_err
  input :bp_ib_iu3_val, width: 4
  output :uc_ib_iu3_invalid, width: 4
  output :uc_ib_iu3_flush_all
  output :uc_ic_hold
  output :uc_iu4_flush
  output :uc_iu4_flush_ifar, width: 20
  input :xu_iu_flush
  input :uc_val
  input :advance_buffers
  input :br_hold_l2
  input :cplbuffer_full
  input :clear_ill_flush_2ucode
  output :next_valid
  output :next_instr, width: 32
  output :iu2_flush
  output :flush_next
  output :flush_current

  wire :uc_ic_hold_d
  wire :uc_iu4_flush_d
  wire :uc_iu4_flush_ifar_d, width: 20
  wire :buffer_valid_d, width: 4
  wire :buffer1_d, width: 32
  wire :buffer2_d, width: 32
  wire :buffer3_d, width: 32
  wire :buffer4_d, width: 32
  wire :uc_ic_hold_l2
  wire :uc_iu4_flush_l2
  wire :uc_iu4_flush_ifar_l2, width: 20
  wire :buffer_valid_l2, width: 4
  wire :buffer1_l2, width: 32
  wire :buffer2_l2, width: 32
  wire :buffer3_l2, width: 32
  wire :buffer4_l2, width: 32
  wire :new_ucode_in, width: 4
  wire :uc_buffer_act
  wire :uc_stall
  wire :ucode_and_bp_in, width: 4
  wire :valid_in, width: 4
  wire :early_val_in, width: 4
  wire :instr0_in, width: 32
  wire :instr1_in, width: 32
  wire :instr2_in, width: 32
  wire :instr3_in, width: 32
  wire :ic_ifar0, width: 2
  wire :ic_ifar1, width: 2
  wire :ic_ifar2, width: 2
  wire :ic_ifar3, width: 2
  wire :ifar0_in, width: 2
  wire :ifar1_in, width: 2
  wire :ifar2_in, width: 2
  wire :ifar3_in, width: 2
  wire :iu3_flush
  wire :early_need_flush_instr_in, width: 4
  wire :need_flush_instr_in, width: 4
  wire :overflow_flush_ifar, width: 2
  wire :imask0_in, width: 4
  wire :imask1_in, width: 4
  wire :imask2_in, width: 4
  wire :imask3_in, width: 4
  wire :uc_iu3_flush_imask, width: 4
  wire :bp_flush_next
  wire :siv, width: 154
  wire :sov, width: 154
  wire :uc_ic_hold_latch_scin
  wire :uc_ic_hold_latch_scout
  wire :uc_iu4_flush_latch_scin
  wire :uc_iu4_flush_latch_scout
  wire :uc_iu4_flush_ifar_latch_scin, width: 20
  wire :uc_iu4_flush_ifar_latch_scout, width: 20
  wire :buffer_valid_latch_scin, width: 4
  wire :buffer_valid_latch_scout, width: 4
  wire :buffer1_latch_scin, width: 32
  wire :buffer1_latch_scout, width: 32
  wire :buffer2_latch_scin, width: 32
  wire :buffer2_latch_scout, width: 32
  wire :buffer3_latch_scin, width: 32
  wire :buffer3_latch_scout, width: 32
  wire :buffer4_latch_scin, width: 32
  wire :buffer4_latch_scout, width: 32
  wire :new_ucode_in_0_0
  wire :new_ucode_in_1_1
  wire :new_ucode_in_2_2
  wire :new_ucode_in_3_3
  wire :valid_in_0_0
  wire :valid_in_1_1
  wire :valid_in_2_2
  wire :valid_in_3_3
  wire :early_val_in_0_0
  wire :early_val_in_1_1
  wire :early_val_in_2_2
  wire :early_val_in_3_3
  wire :uc_iu4_flush_ifar_d_1_0, width: 2
  wire :uc_iu4_flush_ifar_d_19_2, width: 18
  wire :buffer_valid_d_0_0
  wire :buffer_valid_d_1_1
  wire :buffer_valid_d_2_2
  wire :buffer_valid_d_3_3

  instance :uc_ic_hold_latch, TriRlmlatchP
  port :vdd => [:uc_ic_hold_latch, :vd]
  port :gnd => [:uc_ic_hold_latch, :gd]
  port :clk => [:uc_ic_hold_latch, :clk]
  port :rst => [:uc_ic_hold_latch, :rst]
  port :uc_buffer_act => [:uc_ic_hold_latch, :act]
  port :force_t => [:uc_ic_hold_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:uc_ic_hold_latch, :thold_b]
  port :d_mode => [:uc_ic_hold_latch, :d_mode]
  port :pc_iu_sg_0 => [:uc_ic_hold_latch, :sg]
  port :delay_lclkr => [:uc_ic_hold_latch, :delay_lclkr]
  port :mpw1_b => [:uc_ic_hold_latch, :mpw1_b]
  port :mpw2_b => [:uc_ic_hold_latch, :mpw2_b]
  port :uc_ic_hold_latch_scin => [:uc_ic_hold_latch, :scin]
  port :uc_ic_hold_d => [:uc_ic_hold_latch, :din]
  port [:uc_ic_hold_latch, :scout] => :uc_ic_hold_latch_scout
  port [:uc_ic_hold_latch, :dout] => :uc_ic_hold_l2

  instance :uc_iu4_flush_latch, TriRlmlatchP
  port :vdd => [:uc_iu4_flush_latch, :vd]
  port :gnd => [:uc_iu4_flush_latch, :gd]
  port :clk => [:uc_iu4_flush_latch, :clk]
  port :rst => [:uc_iu4_flush_latch, :rst]
  port :uc_buffer_act => [:uc_iu4_flush_latch, :act]
  port :force_t => [:uc_iu4_flush_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:uc_iu4_flush_latch, :thold_b]
  port :d_mode => [:uc_iu4_flush_latch, :d_mode]
  port :pc_iu_sg_0 => [:uc_iu4_flush_latch, :sg]
  port :delay_lclkr => [:uc_iu4_flush_latch, :delay_lclkr]
  port :mpw1_b => [:uc_iu4_flush_latch, :mpw1_b]
  port :mpw2_b => [:uc_iu4_flush_latch, :mpw2_b]
  port :uc_iu4_flush_latch_scin => [:uc_iu4_flush_latch, :scin]
  port :uc_iu4_flush_d => [:uc_iu4_flush_latch, :din]
  port [:uc_iu4_flush_latch, :scout] => :uc_iu4_flush_latch_scout
  port [:uc_iu4_flush_latch, :dout] => :uc_iu4_flush_l2

  instance :uc_iu4_flush_ifar_latch, TriRlmregP121
  port :vdd => [:uc_iu4_flush_ifar_latch, :vd]
  port :gnd => [:uc_iu4_flush_ifar_latch, :gd]
  port :clk => [:uc_iu4_flush_ifar_latch, :clk]
  port :rst => [:uc_iu4_flush_ifar_latch, :rst]
  port :uc_iu4_flush_d => [:uc_iu4_flush_ifar_latch, :act]
  port :force_t => [:uc_iu4_flush_ifar_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:uc_iu4_flush_ifar_latch, :thold_b]
  port :d_mode => [:uc_iu4_flush_ifar_latch, :d_mode]
  port :pc_iu_sg_0 => [:uc_iu4_flush_ifar_latch, :sg]
  port :delay_lclkr => [:uc_iu4_flush_ifar_latch, :delay_lclkr]
  port :mpw1_b => [:uc_iu4_flush_ifar_latch, :mpw1_b]
  port :mpw2_b => [:uc_iu4_flush_ifar_latch, :mpw2_b]
  port :uc_iu4_flush_ifar_latch_scin => [:uc_iu4_flush_ifar_latch, :scin]
  port :uc_iu4_flush_ifar_d => [:uc_iu4_flush_ifar_latch, :din]
  port [:uc_iu4_flush_ifar_latch, :scout] => :uc_iu4_flush_ifar_latch_scout
  port [:uc_iu4_flush_ifar_latch, :dout] => :uc_iu4_flush_ifar_l2

  instance :buffer_valid_latch, TriRlmregP14
  port :vdd => [:buffer_valid_latch, :vd]
  port :gnd => [:buffer_valid_latch, :gd]
  port :clk => [:buffer_valid_latch, :clk]
  port :rst => [:buffer_valid_latch, :rst]
  port :uc_buffer_act => [:buffer_valid_latch, :act]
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
  port [:buffer_valid_latch, :dout] => :buffer_valid_l2

  instance :buffer1_latch, TriRlmregP124
  port :vdd => [:buffer1_latch, :vd]
  port :gnd => [:buffer1_latch, :gd]
  port :clk => [:buffer1_latch, :clk]
  port :rst => [:buffer1_latch, :rst]
  port :uc_buffer_act => [:buffer1_latch, :act]
  port :force_t => [:buffer1_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:buffer1_latch, :thold_b]
  port :d_mode => [:buffer1_latch, :d_mode]
  port :pc_iu_sg_0 => [:buffer1_latch, :sg]
  port :delay_lclkr => [:buffer1_latch, :delay_lclkr]
  port :mpw1_b => [:buffer1_latch, :mpw1_b]
  port :mpw2_b => [:buffer1_latch, :mpw2_b]
  port :buffer1_latch_scin => [:buffer1_latch, :scin]
  port :buffer1_d => [:buffer1_latch, :din]
  port [:buffer1_latch, :scout] => :buffer1_latch_scout
  port [:buffer1_latch, :dout] => :buffer1_l2

  instance :buffer2_latch, TriRlmregP124
  port :vdd => [:buffer2_latch, :vd]
  port :gnd => [:buffer2_latch, :gd]
  port :clk => [:buffer2_latch, :clk]
  port :rst => [:buffer2_latch, :rst]
  port :uc_buffer_act => [:buffer2_latch, :act]
  port :force_t => [:buffer2_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:buffer2_latch, :thold_b]
  port :d_mode => [:buffer2_latch, :d_mode]
  port :pc_iu_sg_0 => [:buffer2_latch, :sg]
  port :delay_lclkr => [:buffer2_latch, :delay_lclkr]
  port :mpw1_b => [:buffer2_latch, :mpw1_b]
  port :mpw2_b => [:buffer2_latch, :mpw2_b]
  port :buffer2_latch_scin => [:buffer2_latch, :scin]
  port :buffer2_d => [:buffer2_latch, :din]
  port [:buffer2_latch, :scout] => :buffer2_latch_scout
  port [:buffer2_latch, :dout] => :buffer2_l2

  instance :buffer3_latch, TriRlmregP124
  port :vdd => [:buffer3_latch, :vd]
  port :gnd => [:buffer3_latch, :gd]
  port :clk => [:buffer3_latch, :clk]
  port :rst => [:buffer3_latch, :rst]
  port :uc_buffer_act => [:buffer3_latch, :act]
  port :force_t => [:buffer3_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:buffer3_latch, :thold_b]
  port :d_mode => [:buffer3_latch, :d_mode]
  port :pc_iu_sg_0 => [:buffer3_latch, :sg]
  port :delay_lclkr => [:buffer3_latch, :delay_lclkr]
  port :mpw1_b => [:buffer3_latch, :mpw1_b]
  port :mpw2_b => [:buffer3_latch, :mpw2_b]
  port :buffer3_latch_scin => [:buffer3_latch, :scin]
  port :buffer3_d => [:buffer3_latch, :din]
  port [:buffer3_latch, :scout] => :buffer3_latch_scout
  port [:buffer3_latch, :dout] => :buffer3_l2

  instance :buffer4_latch, TriRlmregP124
  port :vdd => [:buffer4_latch, :vd]
  port :gnd => [:buffer4_latch, :gd]
  port :clk => [:buffer4_latch, :clk]
  port :rst => [:buffer4_latch, :rst]
  port :uc_buffer_act => [:buffer4_latch, :act]
  port :force_t => [:buffer4_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:buffer4_latch, :thold_b]
  port :d_mode => [:buffer4_latch, :d_mode]
  port :pc_iu_sg_0 => [:buffer4_latch, :sg]
  port :delay_lclkr => [:buffer4_latch, :delay_lclkr]
  port :mpw1_b => [:buffer4_latch, :mpw1_b]
  port :mpw2_b => [:buffer4_latch, :mpw2_b]
  port :buffer4_latch_scin => [:buffer4_latch, :scin]
  port :buffer4_d => [:buffer4_latch, :din]
  port [:buffer4_latch, :scout] => :buffer4_latch_scout
  port [:buffer4_latch, :dout] => :buffer4_l2

  behavior do
    uc_buffer_act <= (((uc_val | buffer_valid_l2[3]) | reduce_or(new_ucode_in)) | uc_iu4_flush_l2)
    uc_stall <= (((uc_val | br_hold_l2) | cplbuffer_full) & (~advance_buffers))
    ucode_and_bp_in <= (new_ucode_in & bp_ib_iu3_val)
    _instr0_in_1 = mux((new_ucode_in_2_2 == lit(1, width: 1)), iu3_1_instr_l2[33..2], mux((new_ucode_in_1_1 == lit(1, width: 1)), iu3_2_instr_l2[33..2], iu3_3_instr_l2[33..2]))
    instr0_in <= mux((new_ucode_in_3_3 == lit(1, width: 1)), iu3_0_instr_l2[33..2], _instr0_in_1)
    _instr1_in_2 = ((cat(new_ucode_in_3_3, new_ucode_in_2_2, new_ucode_in_1_1) == lit(3, width: 3)) | (cat(new_ucode_in_3_3, new_ucode_in_2_2, new_ucode_in_1_1) == lit(5, width: 3)))
    instr1_in <= mux((cat(new_ucode_in_3_3, new_ucode_in_2_2) == lit(3, width: 2)), iu3_1_instr_l2[33..2], mux(_instr1_in_2, iu3_2_instr_l2[33..2], iu3_3_instr_l2[33..2]))
    instr2_in <= mux((cat(new_ucode_in_3_3, new_ucode_in_2_2, new_ucode_in_1_1) == lit(7, width: 3)), iu3_2_instr_l2[33..2], iu3_3_instr_l2[33..2])
    instr3_in <= iu3_3_instr_l2[33..2]
    ic_ifar0 <= iu3_ifar_l2[1..0]
    ic_ifar1 <= case_expr(iu3_ifar_l2[1..0], {
      0 => lit(1, width: 2),
      1 => lit(2, width: 2)
    }, default: lit(3, width: 2), width: 2)
    ic_ifar2 <= cat((~iu3_ifar_l2[1]), iu3_ifar_l2[0])
    ic_ifar3 <= lit(3, width: 2)
    _ifar0_in_3 = mux((new_ucode_in_2_2 == lit(1, width: 1)), ic_ifar1, mux((new_ucode_in_1_1 == lit(1, width: 1)), ic_ifar2, ic_ifar3))
    ifar0_in <= mux((new_ucode_in_3_3 == lit(1, width: 1)), ic_ifar0, _ifar0_in_3)
    ifar1_in <= mux((cat(new_ucode_in_3_3, new_ucode_in_2_2) == lit(3, width: 2)), ic_ifar1, mux(_instr1_in_2, ic_ifar2, ic_ifar3))
    ifar2_in <= mux((cat(new_ucode_in_3_3, new_ucode_in_2_2, new_ucode_in_1_1) == lit(7, width: 3)), ic_ifar2, ic_ifar3)
    ifar3_in <= ic_ifar3
    iu3_flush <= ((ic_bp_iu3_flush | uc_iu4_flush_l2) | ic_bp_iu3_ecc_err)
    iu2_flush <= (((ic_bp_iu3_flush | uc_iu4_flush_l2) | reduce_or(need_flush_instr_in)) | ic_bp_iu2_flush)
    _early_need_flush_instr_in_4 = ((early_val_in_2_2 & ((buffer_valid_l2[1] & uc_stall) | (buffer_valid_l2[0] & (~uc_stall)))) == lit(1, width: 1))
    _early_need_flush_instr_in_5 = ((early_val_in_1_1 & ((buffer_valid_l2[2] & uc_stall) | (buffer_valid_l2[1] & (~uc_stall)))) == lit(1, width: 1))
    _early_need_flush_instr_in_6 = ((early_val_in_0_0 & ((buffer_valid_l2[3] & uc_stall) | (buffer_valid_l2[2] & (~uc_stall)))) == lit(1, width: 1))
    _early_need_flush_instr_in_7 = mux(_early_need_flush_instr_in_5, lit(2, width: 4), mux(_early_need_flush_instr_in_6, lit(1, width: 4), lit(0, width: 4)))
    early_need_flush_instr_in <= mux((((early_val_in_3_3 & buffer_valid_l2[0]) & uc_stall) == lit(1, width: 1)), lit(8, width: 4), mux(_early_need_flush_instr_in_4, lit(4, width: 4), _early_need_flush_instr_in_7))
    need_flush_instr_in <= (early_need_flush_instr_in & valid_in)
    _overflow_flush_ifar_8 = ((ifar0_in & need_flush_instr_in[3].replicate(2)) | (ifar1_in & need_flush_instr_in[2].replicate(2)))
    overflow_flush_ifar <= ((_overflow_flush_ifar_8 | (ifar2_in & need_flush_instr_in[1].replicate(2))) | (ifar3_in & need_flush_instr_in[0].replicate(2)))
    _imask0_in_9 = mux((new_ucode_in_2_2 == lit(1, width: 1)), lit(7, width: 4), mux((new_ucode_in_1_1 == lit(1, width: 1)), lit(3, width: 4), lit(1, width: 4)))
    imask0_in <= mux((new_ucode_in_3_3 == lit(1, width: 1)), lit(15, width: 4), _imask0_in_9)
    imask1_in <= mux((cat(new_ucode_in_3_3, new_ucode_in_2_2) == lit(3, width: 2)), lit(7, width: 4), mux(_instr1_in_2, lit(3, width: 4), lit(1, width: 4)))
    imask2_in <= mux((cat(new_ucode_in_3_3, new_ucode_in_2_2, new_ucode_in_1_1) == lit(7, width: 3)), lit(3, width: 4), lit(1, width: 4))
    imask3_in <= lit(1, width: 4)
    _uc_iu3_flush_imask_10 = ((imask0_in & early_need_flush_instr_in[3].replicate(4)) | (imask1_in & early_need_flush_instr_in[2].replicate(4)))
    uc_iu3_flush_imask <= ((_uc_iu3_flush_imask_10 | (imask2_in & early_need_flush_instr_in[1].replicate(4))) | (imask3_in & early_need_flush_instr_in[0].replicate(4)))
    uc_ib_iu3_invalid <= (uc_iu3_flush_imask | uc_iu4_flush_l2.replicate(4))
    uc_iu4_flush_d <= (((reduce_or(need_flush_instr_in) | clear_ill_flush_2ucode) & (~iu3_flush)) & (~xu_iu_flush))
    uc_ib_iu3_flush_all <= (clear_ill_flush_2ucode & (~iu3_flush))
    uc_iu4_flush <= uc_iu4_flush_l2
    uc_iu4_flush_ifar <= uc_iu4_flush_ifar_l2
    uc_ic_hold_d <= mux((buffer_valid_d_0_0 == lit(0, width: 1)), lit(0, width: 1), mux((uc_iu4_flush_l2 == lit(1, width: 1)), lit(1, width: 1), uc_ic_hold_l2))
    uc_ic_hold <= uc_ic_hold_l2
    _next_instr_11 = mux(((buffer_valid_l2[3] == lit(1, width: 1)) & (advance_buffers == lit(0, width: 1))), buffer1_l2, instr0_in)
    next_instr <= mux(((buffer_valid_l2[2] == lit(1, width: 1)) & (advance_buffers == lit(1, width: 1))), buffer2_l2, _next_instr_11)
    _buffer1_d_12 = mux(((uc_stall == lit(0, width: 1)) & (buffer_valid_l2[3] == lit(0, width: 1))), instr1_in, instr0_in)
    _buffer1_d_13 = mux(((uc_stall == lit(0, width: 1)) & (buffer_valid_l2[2] == lit(1, width: 1))), buffer2_l2, _buffer1_d_12)
    buffer1_d <= mux(((uc_stall == lit(1, width: 1)) & (buffer_valid_l2[3] == lit(1, width: 1))), buffer1_l2, _buffer1_d_13)
    _buffer2_d_14 = mux(((uc_stall == lit(0, width: 1)) & (buffer_valid_l2[2] == lit(0, width: 1))), instr1_in, instr0_in)
    _buffer2_d_15 = mux(((uc_stall == lit(1, width: 1)) & (buffer_valid_l2[3] == lit(0, width: 1))), instr1_in, _buffer2_d_14)
    _buffer2_d_16 = mux(((uc_stall == lit(0, width: 1)) & (buffer_valid_l2[3] == lit(0, width: 1))), instr2_in, _buffer2_d_15)
    _buffer2_d_17 = mux(((uc_stall == lit(0, width: 1)) & (buffer_valid_l2[1] == lit(1, width: 1))), buffer3_l2, _buffer2_d_16)
    buffer2_d <= mux(((uc_stall == lit(1, width: 1)) & (buffer_valid_l2[2] == lit(1, width: 1))), buffer2_l2, _buffer2_d_17)
    _buffer3_d_18 = mux(((uc_stall == lit(0, width: 1)) & (buffer_valid_l2[1] == lit(0, width: 1))), instr1_in, instr0_in)
    _buffer3_d_19 = mux(((uc_stall == lit(1, width: 1)) & (buffer_valid_l2[2] == lit(0, width: 1))), instr1_in, _buffer3_d_18)
    _buffer3_d_20 = mux(((uc_stall == lit(0, width: 1)) & (buffer_valid_l2[2] == lit(0, width: 1))), instr2_in, _buffer3_d_19)
    _buffer3_d_21 = mux(((uc_stall == lit(1, width: 1)) & (buffer_valid_l2[3] == lit(0, width: 1))), instr2_in, _buffer3_d_20)
    _buffer3_d_22 = mux(((uc_stall == lit(0, width: 1)) & (buffer_valid_l2[3] == lit(0, width: 1))), instr3_in, _buffer3_d_21)
    _buffer3_d_23 = mux(((uc_stall == lit(0, width: 1)) & (buffer_valid_l2[0] == lit(1, width: 1))), buffer4_l2, _buffer3_d_22)
    buffer3_d <= mux(((uc_stall == lit(1, width: 1)) & (buffer_valid_l2[1] == lit(1, width: 1))), buffer3_l2, _buffer3_d_23)
    _buffer4_d_24 = mux(((uc_stall == lit(0, width: 1)) & (buffer_valid_l2[0] == lit(0, width: 1))), instr1_in, instr0_in)
    _buffer4_d_25 = mux(((uc_stall == lit(1, width: 1)) & (buffer_valid_l2[1] == lit(0, width: 1))), instr1_in, _buffer4_d_24)
    _buffer4_d_26 = mux(((uc_stall == lit(0, width: 1)) & (buffer_valid_l2[1] == lit(0, width: 1))), instr2_in, _buffer4_d_25)
    _buffer4_d_27 = mux(((uc_stall == lit(1, width: 1)) & (buffer_valid_l2[2] == lit(0, width: 1))), instr2_in, _buffer4_d_26)
    _buffer4_d_28 = mux(((uc_stall == lit(0, width: 1)) & (buffer_valid_l2[2] == lit(0, width: 1))), instr3_in, _buffer4_d_27)
    _buffer4_d_29 = mux(((uc_stall == lit(1, width: 1)) & (buffer_valid_l2[3] == lit(0, width: 1))), instr3_in, _buffer4_d_28)
    buffer4_d <= mux(((uc_stall == lit(1, width: 1)) & (buffer_valid_l2[0] == lit(1, width: 1))), buffer4_l2, _buffer4_d_29)
    bp_flush_next <= (reduce_or(new_ucode_in) & (~valid_in_3_3))
    flush_current <= xu_iu_flush
    _flush_next_30 = ((~((buffer_valid_l2[2] & advance_buffers) | (buffer_valid_l2[3] & (~advance_buffers)))) & (iu3_flush | bp_flush_next))
    flush_next <= (_flush_next_30 | xu_iu_flush)
    next_valid <= (((buffer_valid_l2[2] & advance_buffers) | (buffer_valid_l2[3] & (~advance_buffers))) | reduce_or(new_ucode_in))
    _siv_31 = cat(
      uc_iu4_flush_latch_scout, uc_iu4_flush_ifar_latch_scout, buffer_valid_latch_scout,
      buffer1_latch_scout, buffer2_latch_scout, buffer3_latch_scout, buffer4_latch_scout
    )
    siv <= cat(_siv_31, scan_in)
    scan_out <= uc_ic_hold_latch_scout
    uc_ic_hold_latch_scin <= uc_iu4_flush_latch_scout
    uc_iu4_flush_latch_scin <= uc_iu4_flush_ifar_latch_scout[19]
    uc_iu4_flush_ifar_latch_scin <= cat(uc_iu4_flush_ifar_latch_scout[18..0], buffer_valid_latch_scout[3])
    buffer_valid_latch_scin <= cat(buffer_valid_latch_scout[2..0], buffer1_latch_scout[31])
    buffer1_latch_scin <= cat(buffer1_latch_scout[30..0], buffer2_latch_scout[31])
    buffer2_latch_scin <= cat(buffer2_latch_scout[30..0], buffer3_latch_scout[31])
    buffer3_latch_scin <= cat(buffer3_latch_scout[30..0], buffer4_latch_scout[31])
    buffer4_latch_scin <= cat(buffer4_latch_scout[30..0], scan_in)
    new_ucode_in_0_0 <= (iu3_val_l2[0] & (iu3_3_instr_l2[1..0] == lit(1, width: 2)))
    new_ucode_in_1_1 <= (iu3_val_l2[1] & (iu3_2_instr_l2[1..0] == lit(1, width: 2)))
    new_ucode_in_2_2 <= (iu3_val_l2[2] & (iu3_1_instr_l2[1..0] == lit(1, width: 2)))
    new_ucode_in_3_3 <= (iu3_val_l2[3] & ((iu3_0_instr_l2[1..0] == lit(1, width: 2)) | iu3_2ucode_l2))
    new_ucode_in <= cat(new_ucode_in_3_3, new_ucode_in_2_2, new_ucode_in_1_1, new_ucode_in_0_0)
    valid_in_0_0 <= (ucode_and_bp_in == lit(15, width: 4))
    _valid_in_1_1_32 = ((ucode_and_bp_in[3..1] == lit(7, width: 3)) | (cat(ucode_and_bp_in[3..2], ucode_and_bp_in[0]) == lit(7, width: 3)))
    valid_in_1_1 <= ((_valid_in_1_1_32 | (cat(ucode_and_bp_in[3], ucode_and_bp_in[1..0]) == lit(7, width: 3))) | (ucode_and_bp_in[2..0] == lit(7, width: 3)))
    _valid_in_2_2_33 = ((ucode_and_bp_in[3..1] == lit(0, width: 3)) | (cat(ucode_and_bp_in[3..2], ucode_and_bp_in[0]) == lit(0, width: 3)))
    _valid_in_2_2_34 = ((_valid_in_2_2_33 | (cat(ucode_and_bp_in[3], ucode_and_bp_in[1..0]) == lit(0, width: 3))) | (ucode_and_bp_in[2..0] == lit(0, width: 3)))
    valid_in_2_2 <= (~_valid_in_2_2_34)
    valid_in_3_3 <= reduce_or(ucode_and_bp_in)
    valid_in <= cat(valid_in_3_3, valid_in_2_2, valid_in_1_1, valid_in_0_0)
    early_val_in_0_0 <= (new_ucode_in == lit(15, width: 4))
    _early_val_in_1_1_35 = ((cat(new_ucode_in_3_3, new_ucode_in_2_2, new_ucode_in_1_1) == lit(7, width: 3)) | (cat(cat(new_ucode_in_3_3, new_ucode_in_2_2), new_ucode_in_0_0) == lit(7, width: 3)))
    _early_val_in_1_1_36 = (_early_val_in_1_1_35 | (cat(new_ucode_in_3_3, cat(new_ucode_in_1_1, new_ucode_in_0_0)) == lit(7, width: 3)))
    early_val_in_1_1 <= (_early_val_in_1_1_36 | (cat(new_ucode_in_2_2, new_ucode_in_1_1, new_ucode_in_0_0) == lit(7, width: 3)))
    _early_val_in_2_2_37 = ((cat(new_ucode_in_3_3, new_ucode_in_2_2, new_ucode_in_1_1) == lit(0, width: 3)) | (cat(cat(new_ucode_in_3_3, new_ucode_in_2_2), new_ucode_in_0_0) == lit(0, width: 3)))
    _early_val_in_2_2_38 = (_early_val_in_2_2_37 | (cat(new_ucode_in_3_3, cat(new_ucode_in_1_1, new_ucode_in_0_0)) == lit(0, width: 3)))
    _early_val_in_2_2_39 = (_early_val_in_2_2_38 | (cat(new_ucode_in_2_2, new_ucode_in_1_1, new_ucode_in_0_0) == lit(0, width: 3)))
    early_val_in_2_2 <= (~_early_val_in_2_2_39)
    early_val_in_3_3 <= reduce_or(new_ucode_in)
    early_val_in <= cat(early_val_in_3_3, early_val_in_2_2, early_val_in_1_1, early_val_in_0_0)
    uc_iu4_flush_ifar_d_1_0 <= mux(clear_ill_flush_2ucode, ifar0_in, overflow_flush_ifar)
    uc_iu4_flush_ifar_d_19_2 <= iu3_ifar_l2[19..2]
    uc_iu4_flush_ifar_d <= cat(uc_iu4_flush_ifar_d_19_2, uc_iu4_flush_ifar_d_1_0)
    _buffer_valid_d_0_0_40 = (((valid_in_0_0 & buffer_valid_l2[3]) | (valid_in_1_1 & buffer_valid_l2[2])) | (valid_in_2_2 & buffer_valid_l2[1]))
    _buffer_valid_d_0_0_41 = (((valid_in_0_0 | (valid_in_1_1 & buffer_valid_l2[3])) | (valid_in_2_2 & buffer_valid_l2[2])) | (valid_in_3_3 & buffer_valid_l2[1]))
    _buffer_valid_d_0_0_42 = ((_buffer_valid_d_0_0_40 | (valid_in_3_3 & buffer_valid_l2[0])) | (uc_stall & _buffer_valid_d_0_0_41))
    buffer_valid_d_0_0 <= (((buffer_valid_l2[0] & uc_stall) | (_buffer_valid_d_0_0_42 & (~iu3_flush))) & (~xu_iu_flush))
    _buffer_valid_d_1_1_43 = (uc_stall & ((valid_in_1_1 | (valid_in_2_2 & buffer_valid_l2[3])) | (valid_in_3_3 & buffer_valid_l2[2])))
    _buffer_valid_d_1_1_44 = (((buffer_valid_l2[1] & uc_stall) | buffer_valid_l2[0]) | ((_buffer_valid_d_0_0_41 | _buffer_valid_d_1_1_43) & (~iu3_flush)))
    buffer_valid_d_1_1 <= (_buffer_valid_d_1_1_44 & (~xu_iu_flush))
    _buffer_valid_d_2_2_45 = (((valid_in_1_1 | (valid_in_2_2 & buffer_valid_l2[3])) | (valid_in_3_3 & buffer_valid_l2[2])) | (uc_stall & (valid_in_2_2 | (valid_in_3_3 & buffer_valid_l2[3]))))
    _buffer_valid_d_2_2_46 = (((buffer_valid_l2[2] & uc_stall) | buffer_valid_l2[1]) | (_buffer_valid_d_2_2_45 & (~iu3_flush)))
    buffer_valid_d_2_2 <= (_buffer_valid_d_2_2_46 & (~xu_iu_flush))
    _buffer_valid_d_3_3_47 = (((valid_in_2_2 | (valid_in_3_3 & buffer_valid_l2[3])) | (uc_stall & valid_in_3_3)) & (~iu3_flush))
    buffer_valid_d_3_3 <= ((((buffer_valid_l2[3] & uc_stall) | buffer_valid_l2[2]) | _buffer_valid_d_3_3_47) & (~xu_iu_flush))
    buffer_valid_d <= cat(buffer_valid_d_3_3, buffer_valid_d_2_2, buffer_valid_d_1_1, buffer_valid_d_0_0)
    sov <= cat(
      uc_ic_hold_latch_scout, uc_iu4_flush_latch_scout, uc_iu4_flush_ifar_latch_scout,
      buffer_valid_latch_scout, buffer1_latch_scout, buffer2_latch_scout, buffer3_latch_scout,
      buffer4_latch_scout
    )
  end
end
