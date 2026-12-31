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
# //  Description:  XU_FX ALU Top
# //
# //*****************************************************************************

# dev/verilog/work/xu_alu.v:35 (fixed configuration)
class XuAlu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu_alu"
  end

  input :clk
  input :rst
  input :vdd
  input :gnd
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :func_sl_force
  input :func_sl_thold_0_b
  input :sg_0
  input :scan_in
  output :scan_out
  input :dec_alu_ex1_act
  input :dec_alu_ex1_instr, width: 32
  input :dec_alu_ex1_sel_isel
  input :dec_alu_ex1_add_rs1_inv, width: 8
  input :dec_alu_ex2_add_ci_sel, width: 2
  input :dec_alu_ex1_sel_trap
  input :dec_alu_ex1_sel_cmpl
  input :dec_alu_ex1_sel_cmp
  input :dec_alu_ex1_msb_64b_sel
  input :dec_alu_ex1_xer_ov_en
  input :dec_alu_ex1_xer_ca_en
  input :byp_alu_ex2_rs1, width: 64
  input :byp_alu_ex2_rs2, width: 64
  input :byp_alu_ex2_cr_bit
  input :byp_alu_ex2_xer, width: 10
  output :alu_byp_ex2_add_rt, width: 64
  output :alu_byp_ex3_rt, width: 64
  output :alu_byp_ex3_cr, width: 4
  output :alu_byp_ex3_xer, width: 10
  output :alu_dec_ex3_trap_val

  wire :ex2_act_q
  wire :ex2_sel_isel_q
  wire :ex2_msb_64b_sel_q
  wire :ex2_sel_trap_q
  wire :ex2_sel_cmpl_q
  wire :ex2_sel_cmp_q
  wire :ex2_instr_6to10_q, width: 5
  wire :ex2_xer_ov_en_q
  wire :ex2_xer_ca_en_q
  wire :ex3_add_ca_q
  wire :ex2_add_ca
  wire :ex3_add_ovf_q
  wire :ex2_add_ovf
  wire :ex3_sel_rot_log_q
  wire :ex2_sel_rot_log
  wire :ex3_xer_q, width: 10
  wire :ex3_xer_ov_en_q
  wire :ex3_xer_ca_en_q
  wire :siv, width: 31
  wire :sov, width: 31
  wire :ex2_add_rs1, width: 64
  wire :ex2_add_rs2, width: 64
  wire :ex2_rot_rs0_b, width: 64
  wire :ex2_rot_rs1_b, width: 64
  wire :ex2_add_rt, width: 64
  wire :ex3_alu_rt, width: 64
  wire :ex3_rot_ca
  wire :ex3_alu_ca
  wire :ex2_add_ci
  wire :ex2_isel_fcn, width: 4
  wire :ex2_isel_type, width: 4
  wire :ex3_alu_so
  wire :add_scan_in
  wire :add_scan_out
  wire :rot_scan_in
  wire :rot_scan_out
  wire :cmp_scan_in
  wire :cmp_scan_out
  wire :cmp_ex2_rs1_00
  wire :cmp_ex2_rs1_32
  wire :cmp_ex2_rs2_00
  wire :cmp_ex2_rs2_32
  wire :cmp_ex3_alu_cr, width: 3
  wire :ex2_act_latch_act
  wire :ex2_act_latch_scin
  wire :ex2_act_latch_scout
  wire :ex2_sel_isel_latch_scin
  wire :ex2_sel_isel_latch_scout
  wire :ex2_msb_64b_sel_latch_scin
  wire :ex2_msb_64b_sel_latch_scout
  wire :ex2_sel_trap_latch_scin
  wire :ex2_sel_trap_latch_scout
  wire :ex2_sel_cmpl_latch_scin
  wire :ex2_sel_cmpl_latch_scout
  wire :ex2_sel_cmp_latch_scin
  wire :ex2_sel_cmp_latch_scout
  wire :ex2_instr_6to10_latch_scin, width: 5
  wire :ex2_instr_6to10_latch_din, width: 5
  wire :ex2_instr_6to10_latch_scout, width: 5
  wire :ex2_xer_ov_en_latch_scin
  wire :ex2_xer_ov_en_latch_scout
  wire :ex2_xer_ca_en_latch_scin
  wire :ex2_xer_ca_en_latch_scout
  wire :ex3_add_ca_latch_scin
  wire :ex3_add_ca_latch_scout
  wire :ex3_add_ovf_latch_scin
  wire :ex3_add_ovf_latch_scout
  wire :ex3_sel_rot_log_latch_scin
  wire :ex3_sel_rot_log_latch_scout
  wire :ex3_xer_latch_scin, width: 10
  wire :ex3_xer_latch_scout, width: 10
  wire :ex3_xer_ov_en_latch_scin
  wire :ex3_xer_ov_en_latch_scout
  wire :ex3_xer_ca_en_latch_scin
  wire :ex3_xer_ca_en_latch_scout
  wire :alu_byp_ex3_xer_6_0, width: 7
  wire :alu_byp_ex3_xer_7_7
  wire :alu_byp_ex3_xer_8_8

  instance :add, XuAluAdd
  port :vdd => [:add, :vdd]
  port :gnd => [:add, :gnd]
  port :clk => [:add, :clk]
  port :rst => [:add, :rst]
  port :delay_lclkr_dc => [:add, :delay_lclkr_dc]
  port :mpw1_dc_b => [:add, :mpw1_dc_b]
  port :mpw2_dc_b => [:add, :mpw2_dc_b]
  port :func_sl_force => [:add, :func_sl_force]
  port :func_sl_thold_0_b => [:add, :func_sl_thold_0_b]
  port :sg_0 => [:add, :sg_0]
  port :add_scan_in => [:add, :scan_in]
  port [:add, :scan_out] => :add_scan_out
  port :dec_alu_ex1_act => [:add, :ex1_act]
  port :ex2_msb_64b_sel_q => [:add, :ex2_msb_64b_sel]
  port :dec_alu_ex1_add_rs1_inv => [:add, :dec_alu_ex1_add_rs1_inv]
  port :ex2_add_ci => [:add, :dec_alu_ex2_add_ci]
  port :ex2_add_rs1 => [:add, :ex2_rs1]
  port :ex2_add_rs2 => [:add, :ex2_rs2]
  port [:add, :ex2_add_rt] => :ex2_add_rt
  port [:add, :ex2_add_ovf] => :ex2_add_ovf
  port [:add, :ex2_add_ca] => :ex2_add_ca

  instance :rot, TriStRot
  port :clk => [:rot, :clk]
  port :rst => [:rot, :rst]
  port :vdd => [:rot, :vdd]
  port :gnd => [:rot, :gnd]
  port :d_mode_dc => [:rot, :d_mode_dc]
  port :delay_lclkr_dc => [:rot, :delay_lclkr_dc]
  port :mpw1_dc_b => [:rot, :mpw1_dc_b]
  port :mpw2_dc_b => [:rot, :mpw2_dc_b]
  port :func_sl_force => [:rot, :func_sl_force]
  port :func_sl_thold_0_b => [:rot, :func_sl_thold_0_b]
  port :sg_0 => [:rot, :sg_0]
  port :rot_scan_in => [:rot, :scan_in]
  port [:rot, :scan_out] => :rot_scan_out
  port :dec_alu_ex1_act => [:rot, :ex1_act]
  port :dec_alu_ex1_instr => [:rot, :ex1_instr]
  port :ex2_isel_fcn => [:rot, :ex2_isel_fcn]
  port [:rot, :ex2_sel_rot_log] => :ex2_sel_rot_log
  port :ex2_rot_rs0_b => [:rot, :ex2_rs0_b]
  port :ex2_rot_rs1_b => [:rot, :ex2_rs1_b]
  port :ex2_add_rt => [:rot, :ex2_alu_rt]
  port [:rot, :ex3_rt] => :ex3_alu_rt
  port [:rot, :ex3_xer_ca] => :ex3_rot_ca

  instance :cmp, XuAluCmp
  port :clk => [:cmp, :clk]
  port :rst => [:cmp, :rst]
  port :vdd => [:cmp, :vdd]
  port :gnd => [:cmp, :gnd]
  port :d_mode_dc => [:cmp, :d_mode_dc]
  port :delay_lclkr_dc => [:cmp, :delay_lclkr_dc]
  port :mpw1_dc_b => [:cmp, :mpw1_dc_b]
  port :mpw2_dc_b => [:cmp, :mpw2_dc_b]
  port :func_sl_force => [:cmp, :func_sl_force]
  port :func_sl_thold_0_b => [:cmp, :func_sl_thold_0_b]
  port :sg_0 => [:cmp, :sg_0]
  port :cmp_scan_in => [:cmp, :scan_in]
  port [:cmp, :scan_out] => :cmp_scan_out
  port :ex2_act_q => [:cmp, :ex2_act]
  port :dec_alu_ex1_msb_64b_sel => [:cmp, :ex1_msb_64b_sel]
  port :ex2_instr_6to10_q => [:cmp, :ex2_instr]
  port :ex2_sel_trap_q => [:cmp, :ex2_sel_trap]
  port :ex2_sel_cmpl_q => [:cmp, :ex2_sel_cmpl]
  port :ex2_sel_cmp_q => [:cmp, :ex2_sel_cmp]
  port :cmp_ex2_rs1_00 => [:cmp, :ex2_rs1_00]
  port :cmp_ex2_rs1_32 => [:cmp, :ex2_rs1_32]
  port :cmp_ex2_rs2_00 => [:cmp, :ex2_rs2_00]
  port :cmp_ex2_rs2_32 => [:cmp, :ex2_rs2_32]
  port :ex3_alu_rt => [:cmp, :ex3_alu_rt]
  port :ex3_add_ca_q => [:cmp, :ex3_add_ca]
  port [:cmp, :ex3_alu_cr] => :cmp_ex3_alu_cr
  port [:cmp, :ex3_trap_val] => :alu_dec_ex3_trap_val

  instance :ex2_act_latch, TriRlmlatchP
  port :vdd => [:ex2_act_latch, :vd]
  port :gnd => [:ex2_act_latch, :gd]
  port :clk => [:ex2_act_latch, :clk]
  port :rst => [:ex2_act_latch, :rst]
  port :ex2_act_latch_act => [:ex2_act_latch, :act]
  port :func_sl_force => [:ex2_act_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_act_latch, :thold_b]
  port :d_mode_dc => [:ex2_act_latch, :d_mode]
  port :sg_0 => [:ex2_act_latch, :sg]
  port :delay_lclkr_dc => [:ex2_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_act_latch, :mpw2_b]
  port :ex2_act_latch_scin => [:ex2_act_latch, :scin]
  port :dec_alu_ex1_act => [:ex2_act_latch, :din]
  port [:ex2_act_latch, :scout] => :ex2_act_latch_scout
  port [:ex2_act_latch, :dout] => :ex2_act_q

  instance :ex2_sel_isel_latch, TriRlmlatchP
  port :vdd => [:ex2_sel_isel_latch, :vd]
  port :gnd => [:ex2_sel_isel_latch, :gd]
  port :clk => [:ex2_sel_isel_latch, :clk]
  port :rst => [:ex2_sel_isel_latch, :rst]
  port :dec_alu_ex1_act => [:ex2_sel_isel_latch, :act]
  port :func_sl_force => [:ex2_sel_isel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_sel_isel_latch, :thold_b]
  port :d_mode_dc => [:ex2_sel_isel_latch, :d_mode]
  port :sg_0 => [:ex2_sel_isel_latch, :sg]
  port :delay_lclkr_dc => [:ex2_sel_isel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_sel_isel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_sel_isel_latch, :mpw2_b]
  port :ex2_sel_isel_latch_scin => [:ex2_sel_isel_latch, :scin]
  port :dec_alu_ex1_sel_isel => [:ex2_sel_isel_latch, :din]
  port [:ex2_sel_isel_latch, :scout] => :ex2_sel_isel_latch_scout
  port [:ex2_sel_isel_latch, :dout] => :ex2_sel_isel_q

  instance :ex2_msb_64b_sel_latch, TriRlmlatchP
  port :vdd => [:ex2_msb_64b_sel_latch, :vd]
  port :gnd => [:ex2_msb_64b_sel_latch, :gd]
  port :clk => [:ex2_msb_64b_sel_latch, :clk]
  port :rst => [:ex2_msb_64b_sel_latch, :rst]
  port :dec_alu_ex1_act => [:ex2_msb_64b_sel_latch, :act]
  port :func_sl_force => [:ex2_msb_64b_sel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_msb_64b_sel_latch, :thold_b]
  port :d_mode_dc => [:ex2_msb_64b_sel_latch, :d_mode]
  port :sg_0 => [:ex2_msb_64b_sel_latch, :sg]
  port :delay_lclkr_dc => [:ex2_msb_64b_sel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_msb_64b_sel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_msb_64b_sel_latch, :mpw2_b]
  port :ex2_msb_64b_sel_latch_scin => [:ex2_msb_64b_sel_latch, :scin]
  port :dec_alu_ex1_msb_64b_sel => [:ex2_msb_64b_sel_latch, :din]
  port [:ex2_msb_64b_sel_latch, :scout] => :ex2_msb_64b_sel_latch_scout
  port [:ex2_msb_64b_sel_latch, :dout] => :ex2_msb_64b_sel_q

  instance :ex2_sel_trap_latch, TriRlmlatchP
  port :vdd => [:ex2_sel_trap_latch, :vd]
  port :gnd => [:ex2_sel_trap_latch, :gd]
  port :clk => [:ex2_sel_trap_latch, :clk]
  port :rst => [:ex2_sel_trap_latch, :rst]
  port :dec_alu_ex1_act => [:ex2_sel_trap_latch, :act]
  port :func_sl_force => [:ex2_sel_trap_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_sel_trap_latch, :thold_b]
  port :d_mode_dc => [:ex2_sel_trap_latch, :d_mode]
  port :sg_0 => [:ex2_sel_trap_latch, :sg]
  port :delay_lclkr_dc => [:ex2_sel_trap_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_sel_trap_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_sel_trap_latch, :mpw2_b]
  port :ex2_sel_trap_latch_scin => [:ex2_sel_trap_latch, :scin]
  port :dec_alu_ex1_sel_trap => [:ex2_sel_trap_latch, :din]
  port [:ex2_sel_trap_latch, :scout] => :ex2_sel_trap_latch_scout
  port [:ex2_sel_trap_latch, :dout] => :ex2_sel_trap_q

  instance :ex2_sel_cmpl_latch, TriRlmlatchP
  port :vdd => [:ex2_sel_cmpl_latch, :vd]
  port :gnd => [:ex2_sel_cmpl_latch, :gd]
  port :clk => [:ex2_sel_cmpl_latch, :clk]
  port :rst => [:ex2_sel_cmpl_latch, :rst]
  port :dec_alu_ex1_act => [:ex2_sel_cmpl_latch, :act]
  port :func_sl_force => [:ex2_sel_cmpl_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_sel_cmpl_latch, :thold_b]
  port :d_mode_dc => [:ex2_sel_cmpl_latch, :d_mode]
  port :sg_0 => [:ex2_sel_cmpl_latch, :sg]
  port :delay_lclkr_dc => [:ex2_sel_cmpl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_sel_cmpl_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_sel_cmpl_latch, :mpw2_b]
  port :ex2_sel_cmpl_latch_scin => [:ex2_sel_cmpl_latch, :scin]
  port :dec_alu_ex1_sel_cmpl => [:ex2_sel_cmpl_latch, :din]
  port [:ex2_sel_cmpl_latch, :scout] => :ex2_sel_cmpl_latch_scout
  port [:ex2_sel_cmpl_latch, :dout] => :ex2_sel_cmpl_q

  instance :ex2_sel_cmp_latch, TriRlmlatchP
  port :vdd => [:ex2_sel_cmp_latch, :vd]
  port :gnd => [:ex2_sel_cmp_latch, :gd]
  port :clk => [:ex2_sel_cmp_latch, :clk]
  port :rst => [:ex2_sel_cmp_latch, :rst]
  port :dec_alu_ex1_act => [:ex2_sel_cmp_latch, :act]
  port :func_sl_force => [:ex2_sel_cmp_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_sel_cmp_latch, :thold_b]
  port :d_mode_dc => [:ex2_sel_cmp_latch, :d_mode]
  port :sg_0 => [:ex2_sel_cmp_latch, :sg]
  port :delay_lclkr_dc => [:ex2_sel_cmp_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_sel_cmp_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_sel_cmp_latch, :mpw2_b]
  port :ex2_sel_cmp_latch_scin => [:ex2_sel_cmp_latch, :scin]
  port :dec_alu_ex1_sel_cmp => [:ex2_sel_cmp_latch, :din]
  port [:ex2_sel_cmp_latch, :scout] => :ex2_sel_cmp_latch_scout
  port [:ex2_sel_cmp_latch, :dout] => :ex2_sel_cmp_q

  instance :ex2_instr_6to10_latch, TriRlmregP19
  port :vdd => [:ex2_instr_6to10_latch, :vd]
  port :gnd => [:ex2_instr_6to10_latch, :gd]
  port :clk => [:ex2_instr_6to10_latch, :clk]
  port :rst => [:ex2_instr_6to10_latch, :rst]
  port :dec_alu_ex1_act => [:ex2_instr_6to10_latch, :act]
  port :func_sl_force => [:ex2_instr_6to10_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_instr_6to10_latch, :thold_b]
  port :d_mode_dc => [:ex2_instr_6to10_latch, :d_mode]
  port :sg_0 => [:ex2_instr_6to10_latch, :sg]
  port :delay_lclkr_dc => [:ex2_instr_6to10_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_instr_6to10_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_instr_6to10_latch, :mpw2_b]
  port :ex2_instr_6to10_latch_scin => [:ex2_instr_6to10_latch, :scin]
  port :ex2_instr_6to10_latch_din => [:ex2_instr_6to10_latch, :din]
  port [:ex2_instr_6to10_latch, :scout] => :ex2_instr_6to10_latch_scout
  port [:ex2_instr_6to10_latch, :dout] => :ex2_instr_6to10_q

  instance :ex2_xer_ov_en_latch, TriRlmlatchP
  port :vdd => [:ex2_xer_ov_en_latch, :vd]
  port :gnd => [:ex2_xer_ov_en_latch, :gd]
  port :clk => [:ex2_xer_ov_en_latch, :clk]
  port :rst => [:ex2_xer_ov_en_latch, :rst]
  port :dec_alu_ex1_act => [:ex2_xer_ov_en_latch, :act]
  port :func_sl_force => [:ex2_xer_ov_en_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_xer_ov_en_latch, :thold_b]
  port :d_mode_dc => [:ex2_xer_ov_en_latch, :d_mode]
  port :sg_0 => [:ex2_xer_ov_en_latch, :sg]
  port :delay_lclkr_dc => [:ex2_xer_ov_en_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_xer_ov_en_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_xer_ov_en_latch, :mpw2_b]
  port :ex2_xer_ov_en_latch_scin => [:ex2_xer_ov_en_latch, :scin]
  port :dec_alu_ex1_xer_ov_en => [:ex2_xer_ov_en_latch, :din]
  port [:ex2_xer_ov_en_latch, :scout] => :ex2_xer_ov_en_latch_scout
  port [:ex2_xer_ov_en_latch, :dout] => :ex2_xer_ov_en_q

  instance :ex2_xer_ca_en_latch, TriRlmlatchP
  port :vdd => [:ex2_xer_ca_en_latch, :vd]
  port :gnd => [:ex2_xer_ca_en_latch, :gd]
  port :clk => [:ex2_xer_ca_en_latch, :clk]
  port :rst => [:ex2_xer_ca_en_latch, :rst]
  port :dec_alu_ex1_act => [:ex2_xer_ca_en_latch, :act]
  port :func_sl_force => [:ex2_xer_ca_en_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_xer_ca_en_latch, :thold_b]
  port :d_mode_dc => [:ex2_xer_ca_en_latch, :d_mode]
  port :sg_0 => [:ex2_xer_ca_en_latch, :sg]
  port :delay_lclkr_dc => [:ex2_xer_ca_en_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_xer_ca_en_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_xer_ca_en_latch, :mpw2_b]
  port :ex2_xer_ca_en_latch_scin => [:ex2_xer_ca_en_latch, :scin]
  port :dec_alu_ex1_xer_ca_en => [:ex2_xer_ca_en_latch, :din]
  port [:ex2_xer_ca_en_latch, :scout] => :ex2_xer_ca_en_latch_scout
  port [:ex2_xer_ca_en_latch, :dout] => :ex2_xer_ca_en_q

  instance :ex3_add_ca_latch, TriRlmlatchP
  port :vdd => [:ex3_add_ca_latch, :vd]
  port :gnd => [:ex3_add_ca_latch, :gd]
  port :clk => [:ex3_add_ca_latch, :clk]
  port :rst => [:ex3_add_ca_latch, :rst]
  port :ex2_act_q => [:ex3_add_ca_latch, :act]
  port :func_sl_force => [:ex3_add_ca_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_add_ca_latch, :thold_b]
  port :d_mode_dc => [:ex3_add_ca_latch, :d_mode]
  port :sg_0 => [:ex3_add_ca_latch, :sg]
  port :delay_lclkr_dc => [:ex3_add_ca_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_add_ca_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_add_ca_latch, :mpw2_b]
  port :ex3_add_ca_latch_scin => [:ex3_add_ca_latch, :scin]
  port :ex2_add_ca => [:ex3_add_ca_latch, :din]
  port [:ex3_add_ca_latch, :scout] => :ex3_add_ca_latch_scout
  port [:ex3_add_ca_latch, :dout] => :ex3_add_ca_q

  instance :ex3_add_ovf_latch, TriRlmlatchP
  port :vdd => [:ex3_add_ovf_latch, :vd]
  port :gnd => [:ex3_add_ovf_latch, :gd]
  port :clk => [:ex3_add_ovf_latch, :clk]
  port :rst => [:ex3_add_ovf_latch, :rst]
  port :ex2_act_q => [:ex3_add_ovf_latch, :act]
  port :func_sl_force => [:ex3_add_ovf_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_add_ovf_latch, :thold_b]
  port :d_mode_dc => [:ex3_add_ovf_latch, :d_mode]
  port :sg_0 => [:ex3_add_ovf_latch, :sg]
  port :delay_lclkr_dc => [:ex3_add_ovf_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_add_ovf_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_add_ovf_latch, :mpw2_b]
  port :ex3_add_ovf_latch_scin => [:ex3_add_ovf_latch, :scin]
  port :ex2_add_ovf => [:ex3_add_ovf_latch, :din]
  port [:ex3_add_ovf_latch, :scout] => :ex3_add_ovf_latch_scout
  port [:ex3_add_ovf_latch, :dout] => :ex3_add_ovf_q

  instance :ex3_sel_rot_log_latch, TriRlmlatchP
  port :vdd => [:ex3_sel_rot_log_latch, :vd]
  port :gnd => [:ex3_sel_rot_log_latch, :gd]
  port :clk => [:ex3_sel_rot_log_latch, :clk]
  port :rst => [:ex3_sel_rot_log_latch, :rst]
  port :ex2_act_q => [:ex3_sel_rot_log_latch, :act]
  port :func_sl_force => [:ex3_sel_rot_log_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_sel_rot_log_latch, :thold_b]
  port :d_mode_dc => [:ex3_sel_rot_log_latch, :d_mode]
  port :sg_0 => [:ex3_sel_rot_log_latch, :sg]
  port :delay_lclkr_dc => [:ex3_sel_rot_log_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_sel_rot_log_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_sel_rot_log_latch, :mpw2_b]
  port :ex3_sel_rot_log_latch_scin => [:ex3_sel_rot_log_latch, :scin]
  port :ex2_sel_rot_log => [:ex3_sel_rot_log_latch, :din]
  port [:ex3_sel_rot_log_latch, :scout] => :ex3_sel_rot_log_latch_scout
  port [:ex3_sel_rot_log_latch, :dout] => :ex3_sel_rot_log_q

  instance :ex3_xer_latch, TriRlmregP15
  port :vdd => [:ex3_xer_latch, :vd]
  port :gnd => [:ex3_xer_latch, :gd]
  port :clk => [:ex3_xer_latch, :clk]
  port :rst => [:ex3_xer_latch, :rst]
  port :ex2_act_q => [:ex3_xer_latch, :act]
  port :func_sl_force => [:ex3_xer_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_xer_latch, :thold_b]
  port :d_mode_dc => [:ex3_xer_latch, :d_mode]
  port :sg_0 => [:ex3_xer_latch, :sg]
  port :delay_lclkr_dc => [:ex3_xer_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_xer_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_xer_latch, :mpw2_b]
  port :ex3_xer_latch_scin => [:ex3_xer_latch, :scin]
  port :byp_alu_ex2_xer => [:ex3_xer_latch, :din]
  port [:ex3_xer_latch, :scout] => :ex3_xer_latch_scout
  port [:ex3_xer_latch, :dout] => :ex3_xer_q

  instance :ex3_xer_ov_en_latch, TriRlmlatchP
  port :vdd => [:ex3_xer_ov_en_latch, :vd]
  port :gnd => [:ex3_xer_ov_en_latch, :gd]
  port :clk => [:ex3_xer_ov_en_latch, :clk]
  port :rst => [:ex3_xer_ov_en_latch, :rst]
  port :ex2_act_q => [:ex3_xer_ov_en_latch, :act]
  port :func_sl_force => [:ex3_xer_ov_en_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_xer_ov_en_latch, :thold_b]
  port :d_mode_dc => [:ex3_xer_ov_en_latch, :d_mode]
  port :sg_0 => [:ex3_xer_ov_en_latch, :sg]
  port :delay_lclkr_dc => [:ex3_xer_ov_en_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_xer_ov_en_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_xer_ov_en_latch, :mpw2_b]
  port :ex3_xer_ov_en_latch_scin => [:ex3_xer_ov_en_latch, :scin]
  port :ex2_xer_ov_en_q => [:ex3_xer_ov_en_latch, :din]
  port [:ex3_xer_ov_en_latch, :scout] => :ex3_xer_ov_en_latch_scout
  port [:ex3_xer_ov_en_latch, :dout] => :ex3_xer_ov_en_q

  instance :ex3_xer_ca_en_latch, TriRlmlatchP
  port :vdd => [:ex3_xer_ca_en_latch, :vd]
  port :gnd => [:ex3_xer_ca_en_latch, :gd]
  port :clk => [:ex3_xer_ca_en_latch, :clk]
  port :rst => [:ex3_xer_ca_en_latch, :rst]
  port :ex2_act_q => [:ex3_xer_ca_en_latch, :act]
  port :func_sl_force => [:ex3_xer_ca_en_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_xer_ca_en_latch, :thold_b]
  port :d_mode_dc => [:ex3_xer_ca_en_latch, :d_mode]
  port :sg_0 => [:ex3_xer_ca_en_latch, :sg]
  port :delay_lclkr_dc => [:ex3_xer_ca_en_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_xer_ca_en_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_xer_ca_en_latch, :mpw2_b]
  port :ex3_xer_ca_en_latch_scin => [:ex3_xer_ca_en_latch, :scin]
  port :ex2_xer_ca_en_q => [:ex3_xer_ca_en_latch, :din]
  port [:ex3_xer_ca_en_latch, :scout] => :ex3_xer_ca_en_latch_scout
  port [:ex3_xer_ca_en_latch, :dout] => :ex3_xer_ca_en_q

  behavior do
    ex2_add_rs1 <= byp_alu_ex2_rs1
    ex2_add_rs2 <= byp_alu_ex2_rs2
    ex2_rot_rs0_b <= (~byp_alu_ex2_rs1)
    ex2_rot_rs1_b <= (~byp_alu_ex2_rs2)
    alu_byp_ex3_rt <= ex3_alu_rt
    ex3_alu_ca <= mux((ex3_sel_rot_log_q == lit(1, width: 1)), ex3_rot_ca, ex3_add_ca_q)
    ex3_alu_so <= mux((ex3_xer_ov_en_q == lit(1, width: 1)), (ex3_add_ovf_q | ex3_xer_q[9]), ex3_xer_q[9])
    alu_byp_ex2_add_rt <= ex2_add_rt
    ex2_add_ci <= mux((dec_alu_ex2_add_ci_sel == lit(2, width: 2)), byp_alu_ex2_xer[7], (dec_alu_ex2_add_ci_sel == lit(1, width: 2)))
    ex2_isel_type <= cat(lit(0, width: 1), (~byp_alu_ex2_cr_bit), byp_alu_ex2_cr_bit, lit(1, width: 1))
    ex2_isel_fcn <= mux((ex2_sel_isel_q == lit(1, width: 1)), ex2_isel_type, lit(0, width: 4))
    _siv_1 = cat(
      rot_scan_out, cmp_scan_out, ex2_act_latch_scout, ex2_sel_isel_latch_scout,
      ex2_msb_64b_sel_latch_scout, ex2_sel_trap_latch_scout, ex2_sel_cmpl_latch_scout,
      ex2_sel_cmp_latch_scout, ex2_instr_6to10_latch_scout, ex2_xer_ov_en_latch_scout,
      ex2_xer_ca_en_latch_scout, ex3_add_ca_latch_scout, ex3_add_ovf_latch_scout,
      ex3_sel_rot_log_latch_scout, ex3_xer_latch_scout, ex3_xer_ov_en_latch_scout,
      ex3_xer_ca_en_latch_scout
    )
    siv <= cat(_siv_1, scan_in)
    scan_out <= add_scan_out
    add_scan_in <= rot_scan_out
    rot_scan_in <= cmp_scan_out
    cmp_scan_in <= ex2_act_latch_scout
    cmp_ex2_rs1_00 <= ex2_add_rs1[63]
    cmp_ex2_rs1_32 <= ex2_add_rs1[31]
    cmp_ex2_rs2_00 <= ex2_add_rs2[63]
    cmp_ex2_rs2_32 <= ex2_add_rs2[31]
    ex2_act_latch_act <= lit(1, width: 1)
    ex2_act_latch_scin <= ex2_sel_isel_latch_scout
    ex2_sel_isel_latch_scin <= ex2_msb_64b_sel_latch_scout
    ex2_msb_64b_sel_latch_scin <= ex2_sel_trap_latch_scout
    ex2_sel_trap_latch_scin <= ex2_sel_cmpl_latch_scout
    ex2_sel_cmpl_latch_scin <= ex2_sel_cmp_latch_scout
    ex2_sel_cmp_latch_scin <= ex2_instr_6to10_latch_scout[4]
    ex2_instr_6to10_latch_scin <= cat(ex2_instr_6to10_latch_scout[3..0], ex2_xer_ov_en_latch_scout)
    ex2_instr_6to10_latch_din <= dec_alu_ex1_instr[25..21]
    ex2_xer_ov_en_latch_scin <= ex2_xer_ca_en_latch_scout
    ex2_xer_ca_en_latch_scin <= ex3_add_ca_latch_scout
    ex3_add_ca_latch_scin <= ex3_add_ovf_latch_scout
    ex3_add_ovf_latch_scin <= ex3_sel_rot_log_latch_scout
    ex3_sel_rot_log_latch_scin <= ex3_xer_latch_scout[9]
    ex3_xer_latch_scin <= cat(ex3_xer_latch_scout[8..0], ex3_xer_ov_en_latch_scout)
    ex3_xer_ov_en_latch_scin <= ex3_xer_ca_en_latch_scout
    ex3_xer_ca_en_latch_scin <= scan_in
    alu_byp_ex3_cr <= cat(cmp_ex3_alu_cr, ex3_alu_so)
    alu_byp_ex3_xer_6_0 <= ex3_xer_q[6..0]
    alu_byp_ex3_xer_7_7 <= mux((ex3_xer_ca_en_q == lit(1, width: 1)), ex3_alu_ca, ex3_xer_q[7])
    alu_byp_ex3_xer_8_8 <= mux((ex3_xer_ov_en_q == lit(1, width: 1)), ex3_add_ovf_q, ex3_xer_q[8])
    alu_byp_ex3_xer <= cat(ex3_alu_so, alu_byp_ex3_xer_8_8, alu_byp_ex3_xer_7_7, alu_byp_ex3_xer_6_0)
    sov <= cat(
      add_scan_out, rot_scan_out, cmp_scan_out, ex2_act_latch_scout, ex2_sel_isel_latch_scout,
      ex2_msb_64b_sel_latch_scout, ex2_sel_trap_latch_scout, ex2_sel_cmpl_latch_scout,
      ex2_sel_cmp_latch_scout, ex2_instr_6to10_latch_scout, ex2_xer_ov_en_latch_scout,
      ex2_xer_ca_en_latch_scout, ex3_add_ca_latch_scout, ex3_add_ovf_latch_scout,
      ex3_sel_rot_log_latch_scout, ex3_xer_latch_scout, ex3_xer_ov_en_latch_scout,
      ex3_xer_ca_en_latch_scout
    )
  end
end
