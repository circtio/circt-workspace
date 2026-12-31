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
# //* TITLE: Microcode Control
# //*
# //* NAME: iuq_uc_control.v
# //*
# //*********************************************************************

# dev/verilog/work/iuq_uc_control.v:41 (fixed configuration)
class IuqUcControl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_uc_control"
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
  input :xu_iu_ucode_xer_val
  input :xu_iu_ucode_xer, width: 7
  input :br_hold
  input :flush_next
  input :flush
  input :flush_into_uc
  input :np1_flush
  input :flush_ifar, width: 19
  input :cp_uc_credit_free
  input :cp_flush
  input :uc_default_act
  input :next_valid
  input :new_command
  input :new_instr, width: 32
  input :start_addr, width: 9
  input :xer_type
  input :early_end
  input :force_ep
  input :fxm_type
  input :new_cond
  output :ra_valid
  output :rom_ra, width: 9
  output :rom_act
  input :data_valid
  input :rom_data_even, width: 40
  input :rom_data_odd, width: 40
  input :rom_data_even_late, width: 32
  input :rom_data_odd_late, width: 32
  output :uc_val
  output :uc_end
  output :cplbuffer_full
  output :ucode_valid, width: 2
  output :ucode_ifar_even, width: 20
  output :ucode_instr_even, width: 32
  output :ucode_instr_odd, width: 32
  output :ucode_ext_even, width: 4
  output :ucode_ext_odd, width: 4

  wire :xu_iu_ucode_xer_d, width: 7
  wire :xu_iu_ucode_xer_val_d
  wire :wait_for_xer_d
  wire :xer_val_occurred_d
  wire :valid_d
  wire :instr_d, width: 32
  wire :early_end_d
  wire :cond_d
  wire :rom_addr_d, width: 9
  wire :flush_to_odd_d
  wire :inLoop_d
  wire :count_d, width: 5
  wire :skip_zero_d
  wire :skip_to_np1_d
  wire :xu_iu_ucode_xer_l2, width: 7
  wire :xu_iu_ucode_xer_val_l2
  wire :wait_for_xer_l2
  wire :xer_val_occurred_l2
  wire :valid_l2
  wire :instr_l2, width: 32
  wire :early_end_l2
  wire :cond_l2
  wire :rom_addr_l2, width: 9
  wire :flush_to_odd_l2
  wire :inLoop_l2
  wire :count_l2, width: 5
  wire :skip_zero_l2
  wire :skip_to_np1_l2
  wire :force_ep_d
  wire :force_ep_l2
  wire :fxm_type_d
  wire :fxm_type_l2
  wire :shift_fxm
  wire :template_code_even, width: 32
  wire :uc_end_even
  wire :uc_end_early_even
  wire :loop_begin_even
  wire :loop_end_even
  wire :count_src_even, width: 3
  wire :ext_even, width: 4
  wire :sel0_5_even
  wire :sel6_10_even, width: 2
  wire :sel11_15_even, width: 2
  wire :sel16_20_even, width: 2
  wire :sel21_25_even, width: 2
  wire :sel26_30_even
  wire :sel31_even
  wire :cr_bf2fxm_even
  wire :skip_cond_even
  wire :skip_zero_even
  wire :skip_nop_even
  wire :loop_addr_even, width: 10
  wire :loop_init_even, width: 3
  wire :ep_instr_even
  wire :ucode_end_even
  wire :fxm, width: 8
  wire :nop, width: 32
  wire :nop_ext, width: 4
  wire :use_nop_even
  wire :uc_instruction_even, width: 32
  wire :sel0_5_even_late
  wire :sel6_10_even_late, width: 2
  wire :sel11_15_even_late, width: 2
  wire :sel16_20_even_late, width: 2
  wire :sel21_25_even_late, width: 2
  wire :sel26_30_even_late
  wire :sel31_even_late
  wire :use_nop_even_late
  wire :sel_even_late_d, width: 12
  wire :sel_even_late_l2, width: 12
  wire :ep_force_even_late_d
  wire :ep_force_even_late_l2
  wire :instr_even_late_d, width: 32
  wire :instr_even_late_l2, width: 32
  wire :template_code_odd, width: 32
  wire :uc_end_odd
  wire :uc_end_early_odd
  wire :loop_begin_odd
  wire :loop_end_odd
  wire :count_src_odd, width: 3
  wire :ext_odd, width: 4
  wire :sel0_5_odd
  wire :sel6_10_odd, width: 2
  wire :sel11_15_odd, width: 2
  wire :sel16_20_odd, width: 2
  wire :sel21_25_odd, width: 2
  wire :sel26_30_odd
  wire :sel31_odd
  wire :cr_bf2fxm_odd
  wire :skip_cond_odd
  wire :skip_zero_odd
  wire :skip_nop_odd
  wire :loop_addr_odd, width: 10
  wire :loop_init_odd, width: 3
  wire :ep_instr_odd
  wire :ucode_end_odd
  wire :uc_instruction_odd, width: 32
  wire :sel0_5_odd_late
  wire :sel6_10_odd_late, width: 2
  wire :sel11_15_odd_late, width: 2
  wire :sel16_20_odd_late, width: 2
  wire :sel21_25_odd_late, width: 2
  wire :sel26_30_odd_late
  wire :sel31_odd_late
  wire :sel_odd_late_d, width: 11
  wire :sel_odd_late_l2, width: 11
  wire :ep_force_odd_late_d
  wire :ep_force_odd_late_l2
  wire :instr_odd_late_d, width: 32
  wire :instr_odd_late_l2, width: 32
  wire :loop_begin
  wire :loop_end
  wire :count_src, width: 3
  wire :skip_zero
  wire :loop_addr, width: 9
  wire :loop_init, width: 3
  wire :ucode_end
  wire :last_loop
  wire :last_loop_fast
  wire :loopback
  wire :inc_RT
  wire :xer_act
  wire :NB_dec, width: 5
  wire :NB_comp, width: 2
  wire :XER_dec_z, width: 7
  wire :XER_low, width: 3
  wire :XER_comp, width: 2
  wire :count_init, width: 5
  wire :skip_even
  wire :skip_odd
  wire :buff_instr_in, width: 32
  wire :cplbuffer_xer_act
  wire :cplbuffer_full_int
  wire :oldest_instr, width: 32
  wire :oldest_xer, width: 7
  wire :uc_control_act
  wire :tiup
  wire :siv, width: 154
  wire :sov, width: 154
  wire :buff_scan_in
  wire :buff_scan_out
  wire :unused, width: 17
  wire :xu_iu_ucode_xer_latch_scin, width: 7
  wire :xu_iu_ucode_xer_latch_scout, width: 7
  wire :xu_iu_ucode_xer_val_latch_scin
  wire :xu_iu_ucode_xer_val_latch_scout
  wire :wait_for_xer_latch_scin
  wire :wait_for_xer_latch_scout
  wire :xer_val_occurred_latch_scin
  wire :xer_val_occurred_latch_scout
  wire :valid_latch_scin
  wire :valid_latch_scout
  wire :instr_latch_scin, width: 32
  wire :instr_latch_scout, width: 32
  wire :instr_even_late_latch_scin, width: 32
  wire :instr_even_late_latch_scout, width: 32
  wire :instr_odd_late_latch_scin, width: 32
  wire :instr_odd_late_latch_scout, width: 32
  wire :sel_even_late_latch_scin, width: 12
  wire :sel_even_late_latch_scout, width: 12
  wire :sel_odd_late_latch_scin, width: 11
  wire :sel_odd_late_latch_scout, width: 11
  wire :early_end_latch_scin
  wire :early_end_latch_scout
  wire :cond_latch_scin
  wire :cond_latch_scout
  wire :rom_addr_latch_scin, width: 9
  wire :rom_addr_latch_scout, width: 9
  wire :flush_to_odd_latch_scin
  wire :flush_to_odd_latch_scout
  wire :count_latch_scin, width: 5
  wire :count_latch_scout, width: 5
  wire :inloop_latch_scin
  wire :inloop_latch_scout
  wire :skip_zero_latch_scin
  wire :skip_zero_latch_scout
  wire :skip_to_np1_latch_scin
  wire :skip_to_np1_latch_scout
  wire :force_ep_latch_scin
  wire :force_ep_latch_scout
  wire :fxm_type_latch_scin
  wire :fxm_type_latch_scout
  wire :ep_force_even_late_latch_scin
  wire :ep_force_even_late_latch_scout
  wire :ep_force_odd_late_latch_scin
  wire :ep_force_odd_late_latch_scout
  wire :instr_d_11_0, width: 12
  wire :instr_d_19_12, width: 8
  wire :instr_d_20_20
  wire :instr_d_25_21, width: 5
  wire :instr_d_31_26, width: 6
  wire :ext_even_0_0
  wire :ext_even_1_1
  wire :ext_even_2_2
  wire :ext_even_3_3
  wire :template_code_even_3_0, width: 4
  wire :template_code_even_4_4
  wire :template_code_even_31_5, width: 27
  wire :instr_even_late_d_10_0, width: 11
  wire :instr_even_late_d_20_11, width: 10
  wire :instr_even_late_d_31_21, width: 11
  wire :uc_instruction_even_0_0
  wire :uc_instruction_even_5_1, width: 5
  wire :uc_instruction_even_10_6, width: 5
  wire :uc_instruction_even_15_11, width: 5
  wire :uc_instruction_even_20_16, width: 5
  wire :uc_instruction_even_25_21, width: 5
  wire :uc_instruction_even_31_26, width: 6
  wire :ucode_valid_0_0
  wire :ucode_valid_1_1
  wire :unused_0_0
  wire :ext_odd_0_0
  wire :ext_odd_1_1
  wire :ext_odd_2_2
  wire :ext_odd_3_3
  wire :template_code_odd_3_0, width: 4
  wire :template_code_odd_4_4
  wire :template_code_odd_31_5, width: 27
  wire :instr_odd_late_d_10_0, width: 11
  wire :instr_odd_late_d_20_11, width: 10
  wire :instr_odd_late_d_31_21, width: 11
  wire :uc_instruction_odd_0_0
  wire :uc_instruction_odd_5_1, width: 5
  wire :uc_instruction_odd_10_6, width: 5
  wire :uc_instruction_odd_15_11, width: 5
  wire :uc_instruction_odd_20_16, width: 5
  wire :uc_instruction_odd_25_21, width: 5
  wire :uc_instruction_odd_31_26, width: 6
  wire :NB_comp_0_0
  wire :NB_comp_1_1
  wire :XER_comp_0_0
  wire :XER_comp_1_1

  instance :iuq_uc_cplbuffer0, IuqUcCplbuffer
  port :vdd => [:iuq_uc_cplbuffer0, :vdd]
  port :gnd => [:iuq_uc_cplbuffer0, :gnd]
  port :clk => [:iuq_uc_cplbuffer0, :clk]
  port :rst => [:iuq_uc_cplbuffer0, :rst]
  port :pc_iu_func_sl_thold_0_b => [:iuq_uc_cplbuffer0, :pc_iu_func_sl_thold_0_b]
  port :pc_iu_sg_0 => [:iuq_uc_cplbuffer0, :pc_iu_sg_0]
  port :force_t => [:iuq_uc_cplbuffer0, :force_t]
  port :d_mode => [:iuq_uc_cplbuffer0, :d_mode]
  port :delay_lclkr => [:iuq_uc_cplbuffer0, :delay_lclkr]
  port :mpw1_b => [:iuq_uc_cplbuffer0, :mpw1_b]
  port :mpw2_b => [:iuq_uc_cplbuffer0, :mpw2_b]
  port :buff_scan_in => [:iuq_uc_cplbuffer0, :scan_in]
  port [:iuq_uc_cplbuffer0, :scan_out] => :buff_scan_out
  port :cp_uc_credit_free => [:iuq_uc_cplbuffer0, :cp_uc_credit_free]
  port :cp_flush => [:iuq_uc_cplbuffer0, :flush]
  port :flush_into_uc => [:iuq_uc_cplbuffer0, :flush_into_uc]
  port :new_command => [:iuq_uc_cplbuffer0, :new_command]
  port :flush_next => [:iuq_uc_cplbuffer0, :flush_next]
  port :valid_l2 => [:iuq_uc_cplbuffer0, :valid_l2]
  port :flush => [:iuq_uc_cplbuffer0, :flush_current]
  port :buff_instr_in => [:iuq_uc_cplbuffer0, :buff_instr_in]
  port :cplbuffer_xer_act => [:iuq_uc_cplbuffer0, :cplbuffer_xer_act]
  port :wait_for_xer_l2 => [:iuq_uc_cplbuffer0, :wait_for_xer_l2]
  port :xu_iu_ucode_xer_l2 => [:iuq_uc_cplbuffer0, :xu_iu_ucode_xer_l2]
  port [:iuq_uc_cplbuffer0, :cplbuffer_full] => :cplbuffer_full_int
  port [:iuq_uc_cplbuffer0, :oldest_instr] => :oldest_instr
  port [:iuq_uc_cplbuffer0, :oldest_xer] => :oldest_xer

  instance :xu_iu_ucode_xer_latch, TriRlmregP276
  port :vdd => [:xu_iu_ucode_xer_latch, :vd]
  port :gnd => [:xu_iu_ucode_xer_latch, :gd]
  port :clk => [:xu_iu_ucode_xer_latch, :clk]
  port :rst => [:xu_iu_ucode_xer_latch, :rst]
  port :xer_act => [:xu_iu_ucode_xer_latch, :act]
  port :force_t => [:xu_iu_ucode_xer_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xu_iu_ucode_xer_latch, :thold_b]
  port :d_mode => [:xu_iu_ucode_xer_latch, :d_mode]
  port :pc_iu_sg_0 => [:xu_iu_ucode_xer_latch, :sg]
  port :delay_lclkr => [:xu_iu_ucode_xer_latch, :delay_lclkr]
  port :mpw1_b => [:xu_iu_ucode_xer_latch, :mpw1_b]
  port :mpw2_b => [:xu_iu_ucode_xer_latch, :mpw2_b]
  port :xu_iu_ucode_xer_latch_scin => [:xu_iu_ucode_xer_latch, :scin]
  port :xu_iu_ucode_xer_d => [:xu_iu_ucode_xer_latch, :din]
  port [:xu_iu_ucode_xer_latch, :scout] => :xu_iu_ucode_xer_latch_scout
  port [:xu_iu_ucode_xer_latch, :dout] => :xu_iu_ucode_xer_l2

  instance :xu_iu_ucode_xer_val_latch, TriRlmlatchP76
  port :vdd => [:xu_iu_ucode_xer_val_latch, :vd]
  port :gnd => [:xu_iu_ucode_xer_val_latch, :gd]
  port :clk => [:xu_iu_ucode_xer_val_latch, :clk]
  port :rst => [:xu_iu_ucode_xer_val_latch, :rst]
  port :uc_default_act => [:xu_iu_ucode_xer_val_latch, :act]
  port :force_t => [:xu_iu_ucode_xer_val_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xu_iu_ucode_xer_val_latch, :thold_b]
  port :d_mode => [:xu_iu_ucode_xer_val_latch, :d_mode]
  port :pc_iu_sg_0 => [:xu_iu_ucode_xer_val_latch, :sg]
  port :delay_lclkr => [:xu_iu_ucode_xer_val_latch, :delay_lclkr]
  port :mpw1_b => [:xu_iu_ucode_xer_val_latch, :mpw1_b]
  port :mpw2_b => [:xu_iu_ucode_xer_val_latch, :mpw2_b]
  port :xu_iu_ucode_xer_val_latch_scin => [:xu_iu_ucode_xer_val_latch, :scin]
  port :xu_iu_ucode_xer_val_d => [:xu_iu_ucode_xer_val_latch, :din]
  port [:xu_iu_ucode_xer_val_latch, :scout] => :xu_iu_ucode_xer_val_latch_scout
  port [:xu_iu_ucode_xer_val_latch, :dout] => :xu_iu_ucode_xer_val_l2

  instance :wait_for_xer_latch, TriRlmlatchP76
  port :vdd => [:wait_for_xer_latch, :vd]
  port :gnd => [:wait_for_xer_latch, :gd]
  port :clk => [:wait_for_xer_latch, :clk]
  port :rst => [:wait_for_xer_latch, :rst]
  port :uc_default_act => [:wait_for_xer_latch, :act]
  port :force_t => [:wait_for_xer_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:wait_for_xer_latch, :thold_b]
  port :d_mode => [:wait_for_xer_latch, :d_mode]
  port :pc_iu_sg_0 => [:wait_for_xer_latch, :sg]
  port :delay_lclkr => [:wait_for_xer_latch, :delay_lclkr]
  port :mpw1_b => [:wait_for_xer_latch, :mpw1_b]
  port :mpw2_b => [:wait_for_xer_latch, :mpw2_b]
  port :wait_for_xer_latch_scin => [:wait_for_xer_latch, :scin]
  port :wait_for_xer_d => [:wait_for_xer_latch, :din]
  port [:wait_for_xer_latch, :scout] => :wait_for_xer_latch_scout
  port [:wait_for_xer_latch, :dout] => :wait_for_xer_l2

  instance :xer_val_occurred_latch, TriRlmlatchP76
  port :vdd => [:xer_val_occurred_latch, :vd]
  port :gnd => [:xer_val_occurred_latch, :gd]
  port :clk => [:xer_val_occurred_latch, :clk]
  port :rst => [:xer_val_occurred_latch, :rst]
  port :tiup => [:xer_val_occurred_latch, :act]
  port :force_t => [:xer_val_occurred_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xer_val_occurred_latch, :thold_b]
  port :d_mode => [:xer_val_occurred_latch, :d_mode]
  port :pc_iu_sg_0 => [:xer_val_occurred_latch, :sg]
  port :delay_lclkr => [:xer_val_occurred_latch, :delay_lclkr]
  port :mpw1_b => [:xer_val_occurred_latch, :mpw1_b]
  port :mpw2_b => [:xer_val_occurred_latch, :mpw2_b]
  port :xer_val_occurred_latch_scin => [:xer_val_occurred_latch, :scin]
  port :xer_val_occurred_d => [:xer_val_occurred_latch, :din]
  port [:xer_val_occurred_latch, :scout] => :xer_val_occurred_latch_scout
  port [:xer_val_occurred_latch, :dout] => :xer_val_occurred_l2

  instance :valid_latch, TriRlmlatchP
  port :vdd => [:valid_latch, :vd]
  port :gnd => [:valid_latch, :gd]
  port :clk => [:valid_latch, :clk]
  port :rst => [:valid_latch, :rst]
  port :uc_default_act => [:valid_latch, :act]
  port :force_t => [:valid_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:valid_latch, :thold_b]
  port :d_mode => [:valid_latch, :d_mode]
  port :pc_iu_sg_0 => [:valid_latch, :sg]
  port :delay_lclkr => [:valid_latch, :delay_lclkr]
  port :mpw1_b => [:valid_latch, :mpw1_b]
  port :mpw2_b => [:valid_latch, :mpw2_b]
  port :valid_latch_scin => [:valid_latch, :scin]
  port :valid_d => [:valid_latch, :din]
  port [:valid_latch, :scout] => :valid_latch_scout
  port [:valid_latch, :dout] => :valid_l2

  instance :instr_latch, TriRlmregP124
  port :vdd => [:instr_latch, :vd]
  port :gnd => [:instr_latch, :gd]
  port :clk => [:instr_latch, :clk]
  port :rst => [:instr_latch, :rst]
  port :uc_control_act => [:instr_latch, :act]
  port :force_t => [:instr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:instr_latch, :thold_b]
  port :d_mode => [:instr_latch, :d_mode]
  port :pc_iu_sg_0 => [:instr_latch, :sg]
  port :delay_lclkr => [:instr_latch, :delay_lclkr]
  port :mpw1_b => [:instr_latch, :mpw1_b]
  port :mpw2_b => [:instr_latch, :mpw2_b]
  port :instr_latch_scin => [:instr_latch, :scin]
  port :instr_d => [:instr_latch, :din]
  port [:instr_latch, :scout] => :instr_latch_scout
  port [:instr_latch, :dout] => :instr_l2

  instance :instr_even_late_latch, TriRlmregP124
  port :vdd => [:instr_even_late_latch, :vd]
  port :gnd => [:instr_even_late_latch, :gd]
  port :clk => [:instr_even_late_latch, :clk]
  port :rst => [:instr_even_late_latch, :rst]
  port :data_valid => [:instr_even_late_latch, :act]
  port :force_t => [:instr_even_late_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:instr_even_late_latch, :thold_b]
  port :d_mode => [:instr_even_late_latch, :d_mode]
  port :pc_iu_sg_0 => [:instr_even_late_latch, :sg]
  port :delay_lclkr => [:instr_even_late_latch, :delay_lclkr]
  port :mpw1_b => [:instr_even_late_latch, :mpw1_b]
  port :mpw2_b => [:instr_even_late_latch, :mpw2_b]
  port :instr_even_late_latch_scin => [:instr_even_late_latch, :scin]
  port :instr_even_late_d => [:instr_even_late_latch, :din]
  port [:instr_even_late_latch, :scout] => :instr_even_late_latch_scout
  port [:instr_even_late_latch, :dout] => :instr_even_late_l2

  instance :instr_odd_late_latch, TriRlmregP124
  port :vdd => [:instr_odd_late_latch, :vd]
  port :gnd => [:instr_odd_late_latch, :gd]
  port :clk => [:instr_odd_late_latch, :clk]
  port :rst => [:instr_odd_late_latch, :rst]
  port :data_valid => [:instr_odd_late_latch, :act]
  port :force_t => [:instr_odd_late_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:instr_odd_late_latch, :thold_b]
  port :d_mode => [:instr_odd_late_latch, :d_mode]
  port :pc_iu_sg_0 => [:instr_odd_late_latch, :sg]
  port :delay_lclkr => [:instr_odd_late_latch, :delay_lclkr]
  port :mpw1_b => [:instr_odd_late_latch, :mpw1_b]
  port :mpw2_b => [:instr_odd_late_latch, :mpw2_b]
  port :instr_odd_late_latch_scin => [:instr_odd_late_latch, :scin]
  port :instr_odd_late_d => [:instr_odd_late_latch, :din]
  port [:instr_odd_late_latch, :scout] => :instr_odd_late_latch_scout
  port [:instr_odd_late_latch, :dout] => :instr_odd_late_l2

  instance :sel_even_late_latch, TriRlmregP283
  port :vdd => [:sel_even_late_latch, :vd]
  port :gnd => [:sel_even_late_latch, :gd]
  port :clk => [:sel_even_late_latch, :clk]
  port :rst => [:sel_even_late_latch, :rst]
  port :data_valid => [:sel_even_late_latch, :act]
  port :force_t => [:sel_even_late_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:sel_even_late_latch, :thold_b]
  port :d_mode => [:sel_even_late_latch, :d_mode]
  port :pc_iu_sg_0 => [:sel_even_late_latch, :sg]
  port :delay_lclkr => [:sel_even_late_latch, :delay_lclkr]
  port :mpw1_b => [:sel_even_late_latch, :mpw1_b]
  port :mpw2_b => [:sel_even_late_latch, :mpw2_b]
  port :sel_even_late_latch_scin => [:sel_even_late_latch, :scin]
  port :sel_even_late_d => [:sel_even_late_latch, :din]
  port [:sel_even_late_latch, :scout] => :sel_even_late_latch_scout
  port [:sel_even_late_latch, :dout] => :sel_even_late_l2

  instance :sel_odd_late_latch, TriRlmregP77
  port :vdd => [:sel_odd_late_latch, :vd]
  port :gnd => [:sel_odd_late_latch, :gd]
  port :clk => [:sel_odd_late_latch, :clk]
  port :rst => [:sel_odd_late_latch, :rst]
  port :data_valid => [:sel_odd_late_latch, :act]
  port :force_t => [:sel_odd_late_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:sel_odd_late_latch, :thold_b]
  port :d_mode => [:sel_odd_late_latch, :d_mode]
  port :pc_iu_sg_0 => [:sel_odd_late_latch, :sg]
  port :delay_lclkr => [:sel_odd_late_latch, :delay_lclkr]
  port :mpw1_b => [:sel_odd_late_latch, :mpw1_b]
  port :mpw2_b => [:sel_odd_late_latch, :mpw2_b]
  port :sel_odd_late_latch_scin => [:sel_odd_late_latch, :scin]
  port :sel_odd_late_d => [:sel_odd_late_latch, :din]
  port [:sel_odd_late_latch, :scout] => :sel_odd_late_latch_scout
  port [:sel_odd_late_latch, :dout] => :sel_odd_late_l2

  instance :early_end_latch, TriRlmlatchP
  port :vdd => [:early_end_latch, :vd]
  port :gnd => [:early_end_latch, :gd]
  port :clk => [:early_end_latch, :clk]
  port :rst => [:early_end_latch, :rst]
  port :uc_control_act => [:early_end_latch, :act]
  port :force_t => [:early_end_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:early_end_latch, :thold_b]
  port :d_mode => [:early_end_latch, :d_mode]
  port :pc_iu_sg_0 => [:early_end_latch, :sg]
  port :delay_lclkr => [:early_end_latch, :delay_lclkr]
  port :mpw1_b => [:early_end_latch, :mpw1_b]
  port :mpw2_b => [:early_end_latch, :mpw2_b]
  port :early_end_latch_scin => [:early_end_latch, :scin]
  port :early_end_d => [:early_end_latch, :din]
  port [:early_end_latch, :scout] => :early_end_latch_scout
  port [:early_end_latch, :dout] => :early_end_l2

  instance :cond_latch, TriRlmlatchP
  port :vdd => [:cond_latch, :vd]
  port :gnd => [:cond_latch, :gd]
  port :clk => [:cond_latch, :clk]
  port :rst => [:cond_latch, :rst]
  port :uc_control_act => [:cond_latch, :act]
  port :force_t => [:cond_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:cond_latch, :thold_b]
  port :d_mode => [:cond_latch, :d_mode]
  port :pc_iu_sg_0 => [:cond_latch, :sg]
  port :delay_lclkr => [:cond_latch, :delay_lclkr]
  port :mpw1_b => [:cond_latch, :mpw1_b]
  port :mpw2_b => [:cond_latch, :mpw2_b]
  port :cond_latch_scin => [:cond_latch, :scin]
  port :cond_d => [:cond_latch, :din]
  port [:cond_latch, :scout] => :cond_latch_scout
  port [:cond_latch, :dout] => :cond_l2

  instance :rom_addr_latch, TriRlmregP284
  port :vdd => [:rom_addr_latch, :vd]
  port :gnd => [:rom_addr_latch, :gd]
  port :clk => [:rom_addr_latch, :clk]
  port :rst => [:rom_addr_latch, :rst]
  port :uc_control_act => [:rom_addr_latch, :act]
  port :force_t => [:rom_addr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:rom_addr_latch, :thold_b]
  port :d_mode => [:rom_addr_latch, :d_mode]
  port :pc_iu_sg_0 => [:rom_addr_latch, :sg]
  port :delay_lclkr => [:rom_addr_latch, :delay_lclkr]
  port :mpw1_b => [:rom_addr_latch, :mpw1_b]
  port :mpw2_b => [:rom_addr_latch, :mpw2_b]
  port :rom_addr_latch_scin => [:rom_addr_latch, :scin]
  port :rom_addr_d => [:rom_addr_latch, :din]
  port [:rom_addr_latch, :scout] => :rom_addr_latch_scout
  port [:rom_addr_latch, :dout] => :rom_addr_l2

  instance :flush_to_odd_latch, TriRlmlatchP
  port :vdd => [:flush_to_odd_latch, :vd]
  port :gnd => [:flush_to_odd_latch, :gd]
  port :clk => [:flush_to_odd_latch, :clk]
  port :rst => [:flush_to_odd_latch, :rst]
  port :uc_control_act => [:flush_to_odd_latch, :act]
  port :force_t => [:flush_to_odd_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:flush_to_odd_latch, :thold_b]
  port :d_mode => [:flush_to_odd_latch, :d_mode]
  port :pc_iu_sg_0 => [:flush_to_odd_latch, :sg]
  port :delay_lclkr => [:flush_to_odd_latch, :delay_lclkr]
  port :mpw1_b => [:flush_to_odd_latch, :mpw1_b]
  port :mpw2_b => [:flush_to_odd_latch, :mpw2_b]
  port :flush_to_odd_latch_scin => [:flush_to_odd_latch, :scin]
  port :flush_to_odd_d => [:flush_to_odd_latch, :din]
  port [:flush_to_odd_latch, :scout] => :flush_to_odd_latch_scout
  port [:flush_to_odd_latch, :dout] => :flush_to_odd_l2

  instance :count_latch, TriRlmregP285
  port :vdd => [:count_latch, :vd]
  port :gnd => [:count_latch, :gd]
  port :clk => [:count_latch, :clk]
  port :rst => [:count_latch, :rst]
  port :uc_control_act => [:count_latch, :act]
  port :force_t => [:count_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:count_latch, :thold_b]
  port :d_mode => [:count_latch, :d_mode]
  port :pc_iu_sg_0 => [:count_latch, :sg]
  port :delay_lclkr => [:count_latch, :delay_lclkr]
  port :mpw1_b => [:count_latch, :mpw1_b]
  port :mpw2_b => [:count_latch, :mpw2_b]
  port :count_latch_scin => [:count_latch, :scin]
  port :count_d => [:count_latch, :din]
  port [:count_latch, :scout] => :count_latch_scout
  port [:count_latch, :dout] => :count_l2

  instance :inloop_latch, TriRlmlatchP
  port :vdd => [:inloop_latch, :vd]
  port :gnd => [:inloop_latch, :gd]
  port :clk => [:inloop_latch, :clk]
  port :rst => [:inloop_latch, :rst]
  port :uc_control_act => [:inloop_latch, :act]
  port :force_t => [:inloop_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:inloop_latch, :thold_b]
  port :d_mode => [:inloop_latch, :d_mode]
  port :pc_iu_sg_0 => [:inloop_latch, :sg]
  port :delay_lclkr => [:inloop_latch, :delay_lclkr]
  port :mpw1_b => [:inloop_latch, :mpw1_b]
  port :mpw2_b => [:inloop_latch, :mpw2_b]
  port :inloop_latch_scin => [:inloop_latch, :scin]
  port :inLoop_d => [:inloop_latch, :din]
  port [:inloop_latch, :scout] => :inloop_latch_scout
  port [:inloop_latch, :dout] => :inLoop_l2

  instance :skip_zero_latch, TriRlmlatchP
  port :vdd => [:skip_zero_latch, :vd]
  port :gnd => [:skip_zero_latch, :gd]
  port :clk => [:skip_zero_latch, :clk]
  port :rst => [:skip_zero_latch, :rst]
  port :uc_control_act => [:skip_zero_latch, :act]
  port :force_t => [:skip_zero_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:skip_zero_latch, :thold_b]
  port :d_mode => [:skip_zero_latch, :d_mode]
  port :pc_iu_sg_0 => [:skip_zero_latch, :sg]
  port :delay_lclkr => [:skip_zero_latch, :delay_lclkr]
  port :mpw1_b => [:skip_zero_latch, :mpw1_b]
  port :mpw2_b => [:skip_zero_latch, :mpw2_b]
  port :skip_zero_latch_scin => [:skip_zero_latch, :scin]
  port :skip_zero_d => [:skip_zero_latch, :din]
  port [:skip_zero_latch, :scout] => :skip_zero_latch_scout
  port [:skip_zero_latch, :dout] => :skip_zero_l2

  instance :skip_to_np1_latch, TriRlmlatchP
  port :vdd => [:skip_to_np1_latch, :vd]
  port :gnd => [:skip_to_np1_latch, :gd]
  port :clk => [:skip_to_np1_latch, :clk]
  port :rst => [:skip_to_np1_latch, :rst]
  port :uc_control_act => [:skip_to_np1_latch, :act]
  port :force_t => [:skip_to_np1_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:skip_to_np1_latch, :thold_b]
  port :d_mode => [:skip_to_np1_latch, :d_mode]
  port :pc_iu_sg_0 => [:skip_to_np1_latch, :sg]
  port :delay_lclkr => [:skip_to_np1_latch, :delay_lclkr]
  port :mpw1_b => [:skip_to_np1_latch, :mpw1_b]
  port :mpw2_b => [:skip_to_np1_latch, :mpw2_b]
  port :skip_to_np1_latch_scin => [:skip_to_np1_latch, :scin]
  port :skip_to_np1_d => [:skip_to_np1_latch, :din]
  port [:skip_to_np1_latch, :scout] => :skip_to_np1_latch_scout
  port [:skip_to_np1_latch, :dout] => :skip_to_np1_l2

  instance :force_ep_latch, TriRlmlatchP
  port :vdd => [:force_ep_latch, :vd]
  port :gnd => [:force_ep_latch, :gd]
  port :clk => [:force_ep_latch, :clk]
  port :rst => [:force_ep_latch, :rst]
  port :uc_control_act => [:force_ep_latch, :act]
  port :force_t => [:force_ep_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:force_ep_latch, :thold_b]
  port :d_mode => [:force_ep_latch, :d_mode]
  port :pc_iu_sg_0 => [:force_ep_latch, :sg]
  port :delay_lclkr => [:force_ep_latch, :delay_lclkr]
  port :mpw1_b => [:force_ep_latch, :mpw1_b]
  port :mpw2_b => [:force_ep_latch, :mpw2_b]
  port :force_ep_latch_scin => [:force_ep_latch, :scin]
  port :force_ep_d => [:force_ep_latch, :din]
  port [:force_ep_latch, :scout] => :force_ep_latch_scout
  port [:force_ep_latch, :dout] => :force_ep_l2

  instance :fxm_type_latch, TriRlmlatchP
  port :vdd => [:fxm_type_latch, :vd]
  port :gnd => [:fxm_type_latch, :gd]
  port :clk => [:fxm_type_latch, :clk]
  port :rst => [:fxm_type_latch, :rst]
  port :uc_control_act => [:fxm_type_latch, :act]
  port :force_t => [:fxm_type_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:fxm_type_latch, :thold_b]
  port :d_mode => [:fxm_type_latch, :d_mode]
  port :pc_iu_sg_0 => [:fxm_type_latch, :sg]
  port :delay_lclkr => [:fxm_type_latch, :delay_lclkr]
  port :mpw1_b => [:fxm_type_latch, :mpw1_b]
  port :mpw2_b => [:fxm_type_latch, :mpw2_b]
  port :fxm_type_latch_scin => [:fxm_type_latch, :scin]
  port :fxm_type_d => [:fxm_type_latch, :din]
  port [:fxm_type_latch, :scout] => :fxm_type_latch_scout
  port [:fxm_type_latch, :dout] => :fxm_type_l2

  instance :ep_force_even_late_latch, TriRlmlatchP
  port :vdd => [:ep_force_even_late_latch, :vd]
  port :gnd => [:ep_force_even_late_latch, :gd]
  port :clk => [:ep_force_even_late_latch, :clk]
  port :rst => [:ep_force_even_late_latch, :rst]
  port :data_valid => [:ep_force_even_late_latch, :act]
  port :force_t => [:ep_force_even_late_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ep_force_even_late_latch, :thold_b]
  port :d_mode => [:ep_force_even_late_latch, :d_mode]
  port :pc_iu_sg_0 => [:ep_force_even_late_latch, :sg]
  port :delay_lclkr => [:ep_force_even_late_latch, :delay_lclkr]
  port :mpw1_b => [:ep_force_even_late_latch, :mpw1_b]
  port :mpw2_b => [:ep_force_even_late_latch, :mpw2_b]
  port :ep_force_even_late_latch_scin => [:ep_force_even_late_latch, :scin]
  port :ep_force_even_late_d => [:ep_force_even_late_latch, :din]
  port [:ep_force_even_late_latch, :scout] => :ep_force_even_late_latch_scout
  port [:ep_force_even_late_latch, :dout] => :ep_force_even_late_l2

  instance :ep_force_odd_late_latch, TriRlmlatchP
  port :vdd => [:ep_force_odd_late_latch, :vd]
  port :gnd => [:ep_force_odd_late_latch, :gd]
  port :clk => [:ep_force_odd_late_latch, :clk]
  port :rst => [:ep_force_odd_late_latch, :rst]
  port :data_valid => [:ep_force_odd_late_latch, :act]
  port :force_t => [:ep_force_odd_late_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ep_force_odd_late_latch, :thold_b]
  port :d_mode => [:ep_force_odd_late_latch, :d_mode]
  port :pc_iu_sg_0 => [:ep_force_odd_late_latch, :sg]
  port :delay_lclkr => [:ep_force_odd_late_latch, :delay_lclkr]
  port :mpw1_b => [:ep_force_odd_late_latch, :mpw1_b]
  port :mpw2_b => [:ep_force_odd_late_latch, :mpw2_b]
  port :ep_force_odd_late_latch_scin => [:ep_force_odd_late_latch, :scin]
  port :ep_force_odd_late_d => [:ep_force_odd_late_latch, :din]
  port [:ep_force_odd_late_latch, :scout] => :ep_force_odd_late_latch_scout
  port [:ep_force_odd_late_latch, :dout] => :ep_force_odd_late_l2

  behavior do
    tiup <= lit(1, width: 1)
    uc_control_act <= ((flush_into_uc | next_valid) | data_valid)
    rom_act <= uc_control_act
    valid_d <= (((new_command & (~flush_next)) | ((valid_l2 & (~(ucode_end & data_valid))) & (~flush))) | flush_into_uc)
    uc_val <= valid_l2
    _wait_for_xer_d_1 = mux(((xu_iu_ucode_xer_val_l2 | xer_val_occurred_l2) == lit(1, width: 1)), lit(0, width: 1), wait_for_xer_l2)
    _wait_for_xer_d_2 = mux((new_command == lit(1, width: 1)), (xer_type & (~(xu_iu_ucode_xer_val_l2 | xer_val_occurred_l2))), _wait_for_xer_d_1)
    wait_for_xer_d <= mux((flush == lit(1, width: 1)), lit(0, width: 1), _wait_for_xer_d_2)
    _xer_val_occurred_d_3 = ((((xu_iu_ucode_xer_val_l2 | xer_val_occurred_l2) & (~wait_for_xer_l2)) & (~new_command)) & (~flush))
    xer_val_occurred_d <= (_xer_val_occurred_d_3 & (~br_hold))
    early_end_d <= mux((flush_into_uc == lit(1, width: 1)), oldest_instr[25], mux((new_command == lit(1, width: 1)), early_end, early_end_l2))
    cond_d <= mux((flush_into_uc == lit(1, width: 1)), oldest_instr[24], mux((new_command == lit(1, width: 1)), new_cond, cond_l2))
    force_ep_d <= mux((flush_into_uc == lit(1, width: 1)), oldest_instr[23], mux((new_command == lit(1, width: 1)), force_ep, force_ep_l2))
    fxm_type_d <= mux((flush_into_uc == lit(1, width: 1)), lit(0, width: 1), mux((new_command == lit(1, width: 1)), fxm_type, fxm_type_l2))
    shift_fxm <= (fxm_type_l2 & data_valid)
    _rom_addr_d_4 = mux((loopback == lit(1, width: 1)), loop_addr, mux((data_valid == lit(1, width: 1)), (rom_addr_l2 + lit(1, width: 9)).resize(9), rom_addr_l2))
    rom_addr_d <= mux((flush_into_uc == lit(1, width: 1)), cat(oldest_instr[22..21], flush_ifar[7..1]), mux((new_command == lit(1, width: 1)), start_addr, _rom_addr_d_4))
    rom_ra <= rom_addr_d
    ra_valid <= (((valid_d & (~wait_for_xer_d)) & (~br_hold)) & (~cplbuffer_full_int))
    _flush_to_odd_d_5 = mux((new_command == lit(1, width: 1)), lit(0, width: 1), mux((data_valid == lit(1, width: 1)), lit(0, width: 1), flush_to_odd_l2))
    flush_to_odd_d <= mux((flush_into_uc == lit(1, width: 1)), flush_ifar[0], _flush_to_odd_d_5)
    uc_end_even <= rom_data_even[39]
    uc_end_early_even <= rom_data_even[38]
    loop_begin_even <= rom_data_even[37]
    loop_end_even <= (rom_data_even[36] & (inLoop_l2 | loop_begin_even))
    count_src_even <= rom_data_even[35..33]
    sel0_5_even <= rom_data_even[28]
    sel6_10_even <= rom_data_even[27..26]
    sel11_15_even <= rom_data_even[25..24]
    sel16_20_even <= rom_data_even[23..22]
    sel21_25_even <= rom_data_even[21..20]
    sel26_30_even <= rom_data_even[19]
    sel31_even <= rom_data_even[18]
    cr_bf2fxm_even <= rom_data_even[17]
    skip_cond_even <= rom_data_even[16]
    skip_zero_even <= rom_data_even[15]
    skip_nop_even <= rom_data_even[14]
    loop_addr_even <= rom_data_even[13..4]
    loop_init_even <= rom_data_even[3..1]
    ep_instr_even <= rom_data_even[0]
    sel0_5_even_late <= sel_even_late_l2[11]
    sel6_10_even_late <= sel_even_late_l2[10..9]
    sel11_15_even_late <= sel_even_late_l2[8..7]
    sel16_20_even_late <= sel_even_late_l2[6..5]
    sel21_25_even_late <= sel_even_late_l2[4..3]
    sel26_30_even_late <= sel_even_late_l2[2]
    sel31_even_late <= sel_even_late_l2[1]
    use_nop_even_late <= sel_even_late_l2[0]
    ep_force_even_late_d <= (ep_instr_even & force_ep_l2)
    ucode_end_even <= ((uc_end_even | (uc_end_early_even & early_end_l2)) & (~(loop_end_even & (~last_loop_fast))))
    fxm <= case_expr(instr_l2[25..23], {
      0 => lit(128, width: 8),
      1 => lit(64, width: 8),
      2 => lit(32, width: 8),
      3 => lit(16, width: 8),
      4 => lit(8, width: 8),
      5 => lit(4, width: 8),
      6 => lit(2, width: 8)
    }, default: lit(1, width: 8), width: 8)
    nop <= lit(0x60000000, width: 32)
    nop_ext <= lit(0, width: 4)
    use_nop_even <= skip_even
    ucode_instr_even <= mux((use_nop_even_late == lit(1, width: 1)), nop, uc_instruction_even)
    ucode_ext_even <= mux((use_nop_even == lit(1, width: 1)), nop_ext, ext_even)
    ucode_ifar_even <= cat(rom_addr_l2[7], count_l2, inLoop_l2, instr_l2[25..21], rom_addr_l2[6..0], lit(0, width: 1))
    uc_end_odd <= rom_data_odd[39]
    uc_end_early_odd <= rom_data_odd[38]
    loop_begin_odd <= rom_data_odd[37]
    loop_end_odd <= (rom_data_odd[36] & (inLoop_l2 | loop_begin_even))
    count_src_odd <= rom_data_odd[35..33]
    sel0_5_odd <= rom_data_odd[28]
    sel6_10_odd <= rom_data_odd[27..26]
    sel11_15_odd <= rom_data_odd[25..24]
    sel16_20_odd <= rom_data_odd[23..22]
    sel21_25_odd <= rom_data_odd[21..20]
    sel26_30_odd <= rom_data_odd[19]
    sel31_odd <= rom_data_odd[18]
    cr_bf2fxm_odd <= rom_data_odd[17]
    skip_cond_odd <= rom_data_odd[16]
    skip_zero_odd <= rom_data_odd[15]
    skip_nop_odd <= rom_data_odd[14]
    loop_addr_odd <= rom_data_odd[13..4]
    loop_init_odd <= rom_data_odd[3..1]
    ep_instr_odd <= rom_data_odd[0]
    sel0_5_odd_late <= sel_odd_late_l2[10]
    sel6_10_odd_late <= sel_odd_late_l2[9..8]
    sel11_15_odd_late <= sel_odd_late_l2[7..6]
    sel16_20_odd_late <= sel_odd_late_l2[5..4]
    sel21_25_odd_late <= sel_odd_late_l2[3..2]
    sel26_30_odd_late <= sel_odd_late_l2[1]
    sel31_odd_late <= sel_odd_late_l2[0]
    ep_force_odd_late_d <= (ep_instr_odd & force_ep_l2)
    ucode_end_odd <= ((uc_end_odd | (uc_end_early_odd & early_end_l2)) & (~((loop_end_odd | loop_end_even) & (~last_loop_fast))))
    ucode_instr_odd <= uc_instruction_odd
    ucode_ext_odd <= ext_odd
    loop_begin <= loop_begin_even
    loop_end <= (loop_end_odd | loop_end_even)
    count_src <= mux((inLoop_l2 == lit(1, width: 1)), count_src_odd, count_src_even)
    skip_zero <= skip_zero_even
    loop_addr <= loop_addr_odd[9..1]
    loop_init <= loop_init_even
    ucode_end <= (ucode_end_even | ucode_end_odd)
    uc_end <= (ucode_end & data_valid)
    _inloop_d_6 = ((((data_valid & loop_begin) | inLoop_l2) & (~((data_valid & loop_end) & last_loop))) & valid_l2)
    inLoop_d <= mux((flush_into_uc == lit(1, width: 1)), flush_ifar[13], mux((new_command == lit(1, width: 1)), lit(0, width: 1), _inloop_d_6))
    _last_loop_7 = (((count_l2 == lit(0, width: 5)) & inLoop_l2) | (loop_begin & (count_init == lit(0, width: 5))))
    _last_loop_8 = ((_last_loop_7 | ((skip_zero & loop_begin) & (count_init == lit(1, width: 5)))) | (skip_zero_l2 & (count_l2 == lit(1, width: 5))))
    last_loop <= ((_last_loop_8 | ((skip_cond_odd & loop_end_odd) & cond_l2)) | ((skip_cond_even & loop_end_even) & cond_l2))
    _last_loop_fast_9 = (((count_l2 == lit(0, width: 5)) & inLoop_l2) | (skip_zero_l2 & (count_l2 == lit(1, width: 5))))
    last_loop_fast <= ((_last_loop_fast_9 | ((skip_cond_odd & loop_end_odd) & cond_l2)) | ((skip_cond_even & loop_end_even) & cond_l2))
    loopback <= ((data_valid & loop_end) & (~last_loop))
    _inc_rt_10 = ((data_valid & loop_end) & (~((skip_zero_l2 & (count_l2 == lit(0, width: 5))) & (~loop_begin))))
    _inc_rt_11 = ((_inc_rt_10 & (~((skip_zero & loop_begin) & (count_init == lit(0, width: 5))))) & count_src[2])
    inc_RT <= (_inc_rt_11 & (~(count_src == lit(7, width: 3))))
    self.NB_dec <= (instr_l2[15..11] - lit(1, width: 5))
    xer_act <= (flush_into_uc | xu_iu_ucode_xer_val)
    xu_iu_ucode_xer_d <= mux((flush_into_uc == lit(1, width: 1)), oldest_xer, xu_iu_ucode_xer)
    xu_iu_ucode_xer_val_d <= ((xu_iu_ucode_xer_val & (~flush)) & (~br_hold))
    self.XER_dec_z <= mux((xu_iu_ucode_xer_l2 == lit(0, width: 7)), lit(0, width: 7), (xu_iu_ucode_xer_l2 - lit(1, width: 7)))
    self.XER_low <= mux((self.XER_dec_z[1..0] == lit(3, width: 2)), lit(4, width: 3), cat(lit(0, width: 1), xu_iu_ucode_xer_l2[1..0]))
    count_init <= case_expr(count_src, {
      0 => cat(lit(0, width: 3), self.NB_dec[1..0]),
      1 => cat(lit(0, width: 3), self.NB_comp),
      2 => cat(lit(0, width: 2), self.XER_low),
      3 => cat(lit(0, width: 3), self.XER_comp),
      4 => (~instr_l2[25..21]),
      5 => cat(lit(0, width: 2), self.NB_dec[4..2]),
      6 => self.XER_dec_z[6..2]
    }, default: cat(lit(0, width: 2), loop_init), width: 5)
    _count_d_12 = mux((((data_valid & loop_begin) & (~inLoop_l2)) == lit(1, width: 1)), count_init, mux(((data_valid & loop_end) == lit(1, width: 1)), (count_l2 - lit(1, width: 5)), count_l2))
    _count_d_13 = mux(((((data_valid & loop_begin) & (~inLoop_l2)) & loop_end) == lit(1, width: 1)), (count_init - lit(1, width: 5)), _count_d_12)
    count_d <= mux((flush_into_uc == lit(1, width: 1)), flush_ifar[18..14], _count_d_13)
    skip_zero_d <= mux((((((data_valid & loop_end) & last_loop) | new_command) | flush_into_uc) == lit(1, width: 1)), lit(0, width: 1), mux(((data_valid & loop_begin) == lit(1, width: 1)), skip_zero, skip_zero_l2))
    skip_to_np1_d <= mux((flush == lit(1, width: 1)), (flush_into_uc & np1_flush), mux((data_valid == lit(1, width: 1)), lit(0, width: 1), skip_to_np1_l2))
    _skip_even_14 = (((((skip_zero & loop_begin) | skip_zero_l2) & (count_l2 == lit(0, width: 5))) & inLoop_l2) | (((skip_zero & loop_begin) & (count_init == lit(0, width: 5))) & (~inLoop_l2)))
    _skip_even_15 = ((_skip_even_14 | (skip_cond_even & cond_l2)) | (fxm_type_l2 & (instr_l2[19] == lit(0, width: 1))))
    skip_even <= ((_skip_even_15 | flush_to_odd_l2) | skip_to_np1_l2)
    _skip_odd_16 = ((_skip_even_14 | (skip_cond_odd & cond_l2)) | (fxm_type_l2 & (instr_l2[18] == lit(0, width: 1))))
    skip_odd <= ((_skip_odd_16 | skip_nop_odd) | (flush_to_odd_l2 & skip_to_np1_l2))
    buff_instr_in <= cat(instr_l2[31..26], early_end_l2, cond_l2, force_ep_l2, rom_addr_l2[8..7], instr_l2[20..0])
    _cplbuffer_xer_act_17 = ((((~wait_for_xer_l2) & new_command) & xer_type) & (xer_val_occurred_l2 | xu_iu_ucode_xer_val_l2))
    cplbuffer_xer_act <= ((wait_for_xer_l2 & xu_iu_ucode_xer_val_l2) | _cplbuffer_xer_act_17)
    cplbuffer_full <= cplbuffer_full_int
    _siv_18 = cat(
      xu_iu_ucode_xer_latch_scout[5..0], xu_iu_ucode_xer_val_latch_scout, wait_for_xer_latch_scout,
      xer_val_occurred_latch_scout, valid_latch_scout, instr_latch_scout, instr_even_late_latch_scout,
      instr_odd_late_latch_scout, sel_even_late_latch_scout, sel_odd_late_latch_scout,
      early_end_latch_scout, cond_latch_scout, rom_addr_latch_scout, flush_to_odd_latch_scout,
      inloop_latch_scout, count_latch_scout, skip_zero_latch_scout, skip_to_np1_latch_scout,
      force_ep_latch_scout, fxm_type_latch_scout, ep_force_even_late_latch_scout,
      ep_force_odd_late_latch_scout
    )
    siv <= cat(_siv_18, scan_in)
    buff_scan_in <= xu_iu_ucode_xer_latch_scout[6]
    scan_out <= buff_scan_out
    xu_iu_ucode_xer_latch_scin <= cat(xu_iu_ucode_xer_latch_scout[5..0], xu_iu_ucode_xer_val_latch_scout)
    xu_iu_ucode_xer_val_latch_scin <= wait_for_xer_latch_scout
    wait_for_xer_latch_scin <= xer_val_occurred_latch_scout
    xer_val_occurred_latch_scin <= valid_latch_scout
    valid_latch_scin <= instr_latch_scout[31]
    instr_latch_scin <= cat(instr_latch_scout[30..0], instr_even_late_latch_scout[31])
    instr_even_late_latch_scin <= cat(instr_even_late_latch_scout[30..0], instr_odd_late_latch_scout[31])
    instr_odd_late_latch_scin <= cat(instr_odd_late_latch_scout[30..0], sel_even_late_latch_scout[11])
    sel_even_late_latch_scin <= cat(sel_even_late_latch_scout[10..0], sel_odd_late_latch_scout[10])
    sel_odd_late_latch_scin <= cat(sel_odd_late_latch_scout[9..0], early_end_latch_scout)
    early_end_latch_scin <= cond_latch_scout
    cond_latch_scin <= rom_addr_latch_scout[8]
    rom_addr_latch_scin <= cat(rom_addr_latch_scout[7..0], flush_to_odd_latch_scout)
    flush_to_odd_latch_scin <= inloop_latch_scout
    count_latch_scin <= cat(count_latch_scout[3..0], skip_zero_latch_scout)
    inloop_latch_scin <= count_latch_scout[4]
    skip_zero_latch_scin <= skip_to_np1_latch_scout
    skip_to_np1_latch_scin <= force_ep_latch_scout
    force_ep_latch_scin <= fxm_type_latch_scout
    fxm_type_latch_scin <= ep_force_even_late_latch_scout
    ep_force_even_late_latch_scin <= ep_force_odd_late_latch_scout
    ep_force_odd_late_latch_scin <= scan_in
    instr_d_11_0 <= mux((flush_into_uc == lit(1, width: 1)), oldest_instr[11..0], mux((new_command == lit(1, width: 1)), new_instr[11..0], instr_l2[11..0]))
    _instr_d_19_12_19 = mux((new_command == lit(1, width: 1)), new_instr[19..12], mux((shift_fxm == lit(1, width: 1)), cat(instr_l2[17..12], instr_l2[19..18]), instr_l2[19..12]))
    instr_d_19_12 <= mux((flush_into_uc == lit(1, width: 1)), oldest_instr[19..12], _instr_d_19_12_19)
    instr_d_20_20 <= mux((flush_into_uc == lit(1, width: 1)), oldest_instr[20], mux((new_command == lit(1, width: 1)), new_instr[20], instr_l2[20]))
    _instr_d_25_21_20 = mux((inc_RT == lit(1, width: 1)), (instr_l2[25..21] + lit(1, width: 5)).resize(5), instr_l2[25..21])
    instr_d_25_21 <= mux((flush_into_uc == lit(1, width: 1)), flush_ifar[12..8], mux((new_command == lit(1, width: 1)), new_instr[25..21], _instr_d_25_21_20))
    instr_d_31_26 <= mux((flush_into_uc == lit(1, width: 1)), oldest_instr[31..26], mux((new_command == lit(1, width: 1)), new_instr[31..26], instr_l2[31..26]))
    instr_d <= cat(instr_d_31_26, instr_d_25_21, instr_d_20_20, instr_d_19_12, instr_d_11_0)
    ext_even_0_0 <= rom_data_even[29]
    ext_even_1_1 <= rom_data_even[30]
    ext_even_2_2 <= rom_data_even[31]
    ext_even_3_3 <= rom_data_even[32]
    ext_even <= cat(ext_even_3_3, ext_even_2_2, ext_even_1_1, ext_even_0_0)
    template_code_even_3_0 <= rom_data_even_late[3..0]
    template_code_even_4_4 <= (rom_data_even_late[4] | ep_force_even_late_l2)
    template_code_even_31_5 <= rom_data_even_late[31..5]
    template_code_even <= cat(template_code_even_31_5, template_code_even_4_4, template_code_even_3_0)
    sel_even_late_d <= cat(
      sel0_5_even, sel6_10_even, sel11_15_even, sel16_20_even, sel21_25_even, sel26_30_even,
      sel31_even, use_nop_even
    )
    instr_even_late_d_10_0 <= instr_l2[10..0]
    instr_even_late_d_20_11 <= mux((cr_bf2fxm_even == lit(0, width: 1)), instr_l2[20..11], cat(lit(1, width: 1), fxm, lit(0, width: 1)))
    instr_even_late_d_31_21 <= instr_l2[31..21]
    instr_even_late_d <= cat(instr_even_late_d_31_21, instr_even_late_d_20_11, instr_even_late_d_10_0)
    uc_instruction_even_0_0 <= mux((sel31_even_late == lit(0, width: 1)), rom_data_even_late[0], instr_even_late_l2[0])
    uc_instruction_even_5_1 <= mux((sel26_30_even_late == lit(0, width: 1)), cat(rom_data_even_late[5], template_code_even_4_4, rom_data_even_late[3..1]), instr_even_late_l2[5..1])
    uc_instruction_even_10_6 <= case_expr(sel21_25_even_late, {
      0 => rom_data_even_late[10..6],
      1 => instr_even_late_l2[10..6]
    }, default: instr_even_late_l2[15..11], width: 5)
    uc_instruction_even_15_11 <= case_expr(sel16_20_even_late, {
      0 => rom_data_even_late[15..11],
      1 => instr_even_late_l2[15..11],
      2 => instr_even_late_l2[25..21]
    }, default: instr_even_late_l2[20..16], width: 5)
    uc_instruction_even_20_16 <= case_expr(sel11_15_even_late, {
      0 => rom_data_even_late[20..16],
      1 => instr_even_late_l2[20..16],
      2 => instr_even_late_l2[15..11]
    }, default: instr_even_late_l2[25..21], width: 5)
    uc_instruction_even_25_21 <= case_expr(sel6_10_even_late, {
      0 => rom_data_even_late[25..21],
      1 => instr_even_late_l2[25..21],
      2 => instr_even_late_l2[20..16]
    }, default: instr_even_late_l2[15..11], width: 5)
    uc_instruction_even_31_26 <= mux((sel0_5_even_late == lit(0, width: 1)), rom_data_even_late[31..26], instr_even_late_l2[31..26])
    uc_instruction_even <= cat(
      uc_instruction_even_31_26, uc_instruction_even_25_21, uc_instruction_even_20_16,
      uc_instruction_even_15_11, uc_instruction_even_10_6, uc_instruction_even_5_1,
      uc_instruction_even_0_0
    )
    ucode_valid_0_0 <= ((((data_valid & (~flush)) & (~skip_odd)) & (~ucode_end_even)) & (~(loop_end_even & (~last_loop))))
    ucode_valid_1_1 <= ((data_valid & (~flush)) & (~((skip_even & skip_odd) & (~ucode_end))))
    ucode_valid <= cat(ucode_valid_1_1, ucode_valid_0_0)
    unused_0_0 <= loop_addr_odd[0]
    unused <= cat(skip_nop_even, loop_addr_even, loop_begin_odd, skip_zero_odd, loop_init_odd, unused_0_0)
    ext_odd_0_0 <= rom_data_odd[29]
    ext_odd_1_1 <= rom_data_odd[30]
    ext_odd_2_2 <= rom_data_odd[31]
    ext_odd_3_3 <= rom_data_odd[32]
    ext_odd <= cat(ext_odd_3_3, ext_odd_2_2, ext_odd_1_1, ext_odd_0_0)
    template_code_odd_3_0 <= rom_data_odd_late[3..0]
    template_code_odd_4_4 <= (rom_data_odd_late[4] | ep_force_odd_late_l2)
    template_code_odd_31_5 <= rom_data_odd_late[31..5]
    template_code_odd <= cat(template_code_odd_31_5, template_code_odd_4_4, template_code_odd_3_0)
    sel_odd_late_d <= cat(sel0_5_odd, sel6_10_odd, sel11_15_odd, sel16_20_odd, sel21_25_odd, sel26_30_odd, sel31_odd)
    instr_odd_late_d_10_0 <= instr_l2[10..0]
    instr_odd_late_d_20_11 <= mux((cr_bf2fxm_odd == lit(0, width: 1)), instr_l2[20..11], cat(lit(1, width: 1), fxm, lit(0, width: 1)))
    instr_odd_late_d_31_21 <= instr_l2[31..21]
    instr_odd_late_d <= cat(instr_odd_late_d_31_21, instr_odd_late_d_20_11, instr_odd_late_d_10_0)
    uc_instruction_odd_0_0 <= mux((sel31_odd_late == lit(0, width: 1)), rom_data_odd_late[0], instr_odd_late_l2[0])
    uc_instruction_odd_5_1 <= mux((sel26_30_odd_late == lit(0, width: 1)), cat(rom_data_odd_late[5], template_code_odd_4_4, rom_data_odd_late[3..1]), instr_odd_late_l2[5..1])
    uc_instruction_odd_10_6 <= case_expr(sel21_25_odd_late, {
      0 => rom_data_odd_late[10..6],
      1 => instr_odd_late_l2[10..6]
    }, default: instr_odd_late_l2[15..11], width: 5)
    uc_instruction_odd_15_11 <= case_expr(sel16_20_odd_late, {
      0 => rom_data_odd_late[15..11],
      1 => instr_odd_late_l2[15..11],
      2 => instr_odd_late_l2[25..21]
    }, default: instr_odd_late_l2[20..16], width: 5)
    uc_instruction_odd_20_16 <= case_expr(sel11_15_odd_late, {
      0 => rom_data_odd_late[20..16],
      1 => instr_odd_late_l2[20..16],
      2 => instr_odd_late_l2[15..11]
    }, default: instr_odd_late_l2[25..21], width: 5)
    uc_instruction_odd_25_21 <= case_expr(sel6_10_odd_late, {
      0 => rom_data_odd_late[25..21],
      1 => instr_odd_late_l2[25..21],
      2 => instr_odd_late_l2[20..16]
    }, default: instr_odd_late_l2[15..11], width: 5)
    uc_instruction_odd_31_26 <= mux((sel0_5_odd_late == lit(0, width: 1)), rom_data_odd_late[31..26], instr_odd_late_l2[31..26])
    uc_instruction_odd <= cat(
      uc_instruction_odd_31_26, uc_instruction_odd_25_21, uc_instruction_odd_20_16,
      uc_instruction_odd_15_11, uc_instruction_odd_10_6, uc_instruction_odd_5_1,
      uc_instruction_odd_0_0
    )
    self.NB_comp_0_0 <= instr_l2[11]
    self.NB_comp_1_1 <= (instr_l2[12] ^ instr_l2[11])
    self.NB_comp <= cat(self.NB_comp_1_1, self.NB_comp_0_0)
    self.XER_comp_0_0 <= xu_iu_ucode_xer_l2[0]
    self.XER_comp_1_1 <= (xu_iu_ucode_xer_l2[1] ^ xu_iu_ucode_xer_l2[0])
    self.XER_comp <= cat(self.XER_comp_1_1, self.XER_comp_0_0)
    sov <= cat(
      xu_iu_ucode_xer_latch_scout, xu_iu_ucode_xer_val_latch_scout, wait_for_xer_latch_scout,
      xer_val_occurred_latch_scout, valid_latch_scout, instr_latch_scout, instr_even_late_latch_scout,
      instr_odd_late_latch_scout, sel_even_late_latch_scout, sel_odd_late_latch_scout,
      early_end_latch_scout, cond_latch_scout, rom_addr_latch_scout, flush_to_odd_latch_scout,
      inloop_latch_scout, count_latch_scout, skip_zero_latch_scout, skip_to_np1_latch_scout,
      force_ep_latch_scout, fxm_type_latch_scout, ep_force_even_late_latch_scout,
      ep_force_odd_late_latch_scout
    )
  end
end
