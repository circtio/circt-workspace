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
# //  Description:  XU ALU Compare
# //
# //*****************************************************************************

# dev/verilog/work/xu_alu_cmp.v:35 (fixed configuration)
class XuAluCmp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu_alu_cmp"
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
  input :ex2_act
  input :ex1_msb_64b_sel
  input :ex2_instr, width: 5
  input :ex2_sel_trap
  input :ex2_sel_cmpl
  input :ex2_sel_cmp
  input :ex2_rs1_00
  input :ex2_rs1_32
  input :ex2_rs2_00
  input :ex2_rs2_32
  input :ex3_alu_rt, width: 64
  input :ex3_add_ca
  output :ex3_alu_cr, width: 3
  output :ex3_trap_val

  wire :ex2_msb_64b_sel_q
  wire :ex3_msb_64b_sel_q
  wire :ex3_diff_sign_q
  wire :ex2_diff_sign
  wire :ex3_rs1_trm1_q
  wire :ex2_rs1_trm1
  wire :ex3_rs2_trm1_q
  wire :ex2_rs2_trm1
  wire :ex3_instr_q, width: 5
  wire :ex3_sel_trap_q
  wire :ex3_sel_cmpl_q
  wire :ex3_sel_cmp_q
  wire :siv, width: 13
  wire :sov, width: 13
  wire :ex3_cmp0_hi
  wire :ex3_cmp0_lo
  wire :ex3_cmp0_eq
  wire :ex2_rs1_msb
  wire :ex2_rs2_msb
  wire :ex3_rt_msb
  wire :ex3_rslt_gt_s
  wire :ex3_rslt_lt_s
  wire :ex3_rslt_gt_u
  wire :ex3_rslt_lt_u
  wire :ex3_cmp_eq
  wire :ex3_cmp_gt
  wire :ex3_cmp_lt
  wire :ex3_sign_cmp
  wire :ex2_msb_64b_sel_latch_act
  wire :ex2_msb_64b_sel_latch_scin
  wire :ex2_msb_64b_sel_latch_scout
  wire :ex3_msb_64b_sel_latch_scin
  wire :ex3_msb_64b_sel_latch_scout
  wire :ex3_diff_sign_latch_scin
  wire :ex3_diff_sign_latch_scout
  wire :ex3_rs1_trm1_latch_scin
  wire :ex3_rs1_trm1_latch_scout
  wire :ex3_rs2_trm1_latch_scin
  wire :ex3_rs2_trm1_latch_scout
  wire :ex3_instr_latch_scin, width: 5
  wire :ex3_instr_latch_scout, width: 5
  wire :ex3_sel_trap_latch_scin
  wire :ex3_sel_trap_latch_scout
  wire :ex3_sel_cmpl_latch_scin
  wire :ex3_sel_cmpl_latch_scout
  wire :ex3_sel_cmp_latch_scin
  wire :ex3_sel_cmp_latch_scout

  instance :or3232, TriStOr3232
  port :ex3_alu_rt => [:or3232, :d]
  port [:or3232, :or_hi_b] => :ex3_cmp0_hi
  port [:or3232, :or_lo_b] => :ex3_cmp0_lo

  instance :ex2_msb_64b_sel_latch, TriRlmlatchP
  port :vdd => [:ex2_msb_64b_sel_latch, :vd]
  port :gnd => [:ex2_msb_64b_sel_latch, :gd]
  port :clk => [:ex2_msb_64b_sel_latch, :clk]
  port :rst => [:ex2_msb_64b_sel_latch, :rst]
  port :ex2_msb_64b_sel_latch_act => [:ex2_msb_64b_sel_latch, :act]
  port :func_sl_force => [:ex2_msb_64b_sel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_msb_64b_sel_latch, :thold_b]
  port :d_mode_dc => [:ex2_msb_64b_sel_latch, :d_mode]
  port :sg_0 => [:ex2_msb_64b_sel_latch, :sg]
  port :delay_lclkr_dc => [:ex2_msb_64b_sel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_msb_64b_sel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_msb_64b_sel_latch, :mpw2_b]
  port :ex2_msb_64b_sel_latch_scin => [:ex2_msb_64b_sel_latch, :scin]
  port :ex1_msb_64b_sel => [:ex2_msb_64b_sel_latch, :din]
  port [:ex2_msb_64b_sel_latch, :scout] => :ex2_msb_64b_sel_latch_scout
  port [:ex2_msb_64b_sel_latch, :dout] => :ex2_msb_64b_sel_q

  instance :ex3_msb_64b_sel_latch, TriRlmlatchP
  port :vdd => [:ex3_msb_64b_sel_latch, :vd]
  port :gnd => [:ex3_msb_64b_sel_latch, :gd]
  port :clk => [:ex3_msb_64b_sel_latch, :clk]
  port :rst => [:ex3_msb_64b_sel_latch, :rst]
  port :ex2_act => [:ex3_msb_64b_sel_latch, :act]
  port :func_sl_force => [:ex3_msb_64b_sel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_msb_64b_sel_latch, :thold_b]
  port :d_mode_dc => [:ex3_msb_64b_sel_latch, :d_mode]
  port :sg_0 => [:ex3_msb_64b_sel_latch, :sg]
  port :delay_lclkr_dc => [:ex3_msb_64b_sel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_msb_64b_sel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_msb_64b_sel_latch, :mpw2_b]
  port :ex3_msb_64b_sel_latch_scin => [:ex3_msb_64b_sel_latch, :scin]
  port :ex2_msb_64b_sel_q => [:ex3_msb_64b_sel_latch, :din]
  port [:ex3_msb_64b_sel_latch, :scout] => :ex3_msb_64b_sel_latch_scout
  port [:ex3_msb_64b_sel_latch, :dout] => :ex3_msb_64b_sel_q

  instance :ex3_diff_sign_latch, TriRlmlatchP
  port :vdd => [:ex3_diff_sign_latch, :vd]
  port :gnd => [:ex3_diff_sign_latch, :gd]
  port :clk => [:ex3_diff_sign_latch, :clk]
  port :rst => [:ex3_diff_sign_latch, :rst]
  port :ex2_act => [:ex3_diff_sign_latch, :act]
  port :func_sl_force => [:ex3_diff_sign_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_diff_sign_latch, :thold_b]
  port :d_mode_dc => [:ex3_diff_sign_latch, :d_mode]
  port :sg_0 => [:ex3_diff_sign_latch, :sg]
  port :delay_lclkr_dc => [:ex3_diff_sign_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_diff_sign_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_diff_sign_latch, :mpw2_b]
  port :ex3_diff_sign_latch_scin => [:ex3_diff_sign_latch, :scin]
  port :ex2_diff_sign => [:ex3_diff_sign_latch, :din]
  port [:ex3_diff_sign_latch, :scout] => :ex3_diff_sign_latch_scout
  port [:ex3_diff_sign_latch, :dout] => :ex3_diff_sign_q

  instance :ex3_rs1_trm1_latch, TriRlmlatchP
  port :vdd => [:ex3_rs1_trm1_latch, :vd]
  port :gnd => [:ex3_rs1_trm1_latch, :gd]
  port :clk => [:ex3_rs1_trm1_latch, :clk]
  port :rst => [:ex3_rs1_trm1_latch, :rst]
  port :ex2_act => [:ex3_rs1_trm1_latch, :act]
  port :func_sl_force => [:ex3_rs1_trm1_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_rs1_trm1_latch, :thold_b]
  port :d_mode_dc => [:ex3_rs1_trm1_latch, :d_mode]
  port :sg_0 => [:ex3_rs1_trm1_latch, :sg]
  port :delay_lclkr_dc => [:ex3_rs1_trm1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_rs1_trm1_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_rs1_trm1_latch, :mpw2_b]
  port :ex3_rs1_trm1_latch_scin => [:ex3_rs1_trm1_latch, :scin]
  port :ex2_rs1_trm1 => [:ex3_rs1_trm1_latch, :din]
  port [:ex3_rs1_trm1_latch, :scout] => :ex3_rs1_trm1_latch_scout
  port [:ex3_rs1_trm1_latch, :dout] => :ex3_rs1_trm1_q

  instance :ex3_rs2_trm1_latch, TriRlmlatchP
  port :vdd => [:ex3_rs2_trm1_latch, :vd]
  port :gnd => [:ex3_rs2_trm1_latch, :gd]
  port :clk => [:ex3_rs2_trm1_latch, :clk]
  port :rst => [:ex3_rs2_trm1_latch, :rst]
  port :ex2_act => [:ex3_rs2_trm1_latch, :act]
  port :func_sl_force => [:ex3_rs2_trm1_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_rs2_trm1_latch, :thold_b]
  port :d_mode_dc => [:ex3_rs2_trm1_latch, :d_mode]
  port :sg_0 => [:ex3_rs2_trm1_latch, :sg]
  port :delay_lclkr_dc => [:ex3_rs2_trm1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_rs2_trm1_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_rs2_trm1_latch, :mpw2_b]
  port :ex3_rs2_trm1_latch_scin => [:ex3_rs2_trm1_latch, :scin]
  port :ex2_rs2_trm1 => [:ex3_rs2_trm1_latch, :din]
  port [:ex3_rs2_trm1_latch, :scout] => :ex3_rs2_trm1_latch_scout
  port [:ex3_rs2_trm1_latch, :dout] => :ex3_rs2_trm1_q

  instance :ex3_instr_latch, TriRlmregP19
  port :vdd => [:ex3_instr_latch, :vd]
  port :gnd => [:ex3_instr_latch, :gd]
  port :clk => [:ex3_instr_latch, :clk]
  port :rst => [:ex3_instr_latch, :rst]
  port :ex2_act => [:ex3_instr_latch, :act]
  port :func_sl_force => [:ex3_instr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_instr_latch, :thold_b]
  port :d_mode_dc => [:ex3_instr_latch, :d_mode]
  port :sg_0 => [:ex3_instr_latch, :sg]
  port :delay_lclkr_dc => [:ex3_instr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_instr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_instr_latch, :mpw2_b]
  port :ex3_instr_latch_scin => [:ex3_instr_latch, :scin]
  port :ex2_instr => [:ex3_instr_latch, :din]
  port [:ex3_instr_latch, :scout] => :ex3_instr_latch_scout
  port [:ex3_instr_latch, :dout] => :ex3_instr_q

  instance :ex3_sel_trap_latch, TriRlmlatchP
  port :vdd => [:ex3_sel_trap_latch, :vd]
  port :gnd => [:ex3_sel_trap_latch, :gd]
  port :clk => [:ex3_sel_trap_latch, :clk]
  port :rst => [:ex3_sel_trap_latch, :rst]
  port :ex2_act => [:ex3_sel_trap_latch, :act]
  port :func_sl_force => [:ex3_sel_trap_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_sel_trap_latch, :thold_b]
  port :d_mode_dc => [:ex3_sel_trap_latch, :d_mode]
  port :sg_0 => [:ex3_sel_trap_latch, :sg]
  port :delay_lclkr_dc => [:ex3_sel_trap_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_sel_trap_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_sel_trap_latch, :mpw2_b]
  port :ex3_sel_trap_latch_scin => [:ex3_sel_trap_latch, :scin]
  port :ex2_sel_trap => [:ex3_sel_trap_latch, :din]
  port [:ex3_sel_trap_latch, :scout] => :ex3_sel_trap_latch_scout
  port [:ex3_sel_trap_latch, :dout] => :ex3_sel_trap_q

  instance :ex3_sel_cmpl_latch, TriRlmlatchP
  port :vdd => [:ex3_sel_cmpl_latch, :vd]
  port :gnd => [:ex3_sel_cmpl_latch, :gd]
  port :clk => [:ex3_sel_cmpl_latch, :clk]
  port :rst => [:ex3_sel_cmpl_latch, :rst]
  port :ex2_act => [:ex3_sel_cmpl_latch, :act]
  port :func_sl_force => [:ex3_sel_cmpl_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_sel_cmpl_latch, :thold_b]
  port :d_mode_dc => [:ex3_sel_cmpl_latch, :d_mode]
  port :sg_0 => [:ex3_sel_cmpl_latch, :sg]
  port :delay_lclkr_dc => [:ex3_sel_cmpl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_sel_cmpl_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_sel_cmpl_latch, :mpw2_b]
  port :ex3_sel_cmpl_latch_scin => [:ex3_sel_cmpl_latch, :scin]
  port :ex2_sel_cmpl => [:ex3_sel_cmpl_latch, :din]
  port [:ex3_sel_cmpl_latch, :scout] => :ex3_sel_cmpl_latch_scout
  port [:ex3_sel_cmpl_latch, :dout] => :ex3_sel_cmpl_q

  instance :ex3_sel_cmp_latch, TriRlmlatchP
  port :vdd => [:ex3_sel_cmp_latch, :vd]
  port :gnd => [:ex3_sel_cmp_latch, :gd]
  port :clk => [:ex3_sel_cmp_latch, :clk]
  port :rst => [:ex3_sel_cmp_latch, :rst]
  port :ex2_act => [:ex3_sel_cmp_latch, :act]
  port :func_sl_force => [:ex3_sel_cmp_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_sel_cmp_latch, :thold_b]
  port :d_mode_dc => [:ex3_sel_cmp_latch, :d_mode]
  port :sg_0 => [:ex3_sel_cmp_latch, :sg]
  port :delay_lclkr_dc => [:ex3_sel_cmp_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_sel_cmp_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_sel_cmp_latch, :mpw2_b]
  port :ex3_sel_cmp_latch_scin => [:ex3_sel_cmp_latch, :scin]
  port :ex2_sel_cmp => [:ex3_sel_cmp_latch, :din]
  port [:ex3_sel_cmp_latch, :scout] => :ex3_sel_cmp_latch_scout
  port [:ex3_sel_cmp_latch, :dout] => :ex3_sel_cmp_q

  behavior do
    ex2_rs1_msb <= mux((ex2_msb_64b_sel_q == lit(1, width: 1)), ex2_rs1_00, ex2_rs1_32)
    ex2_rs2_msb <= mux((ex2_msb_64b_sel_q == lit(1, width: 1)), ex2_rs2_00, ex2_rs2_32)
    ex3_rt_msb <= mux((ex3_msb_64b_sel_q == lit(1, width: 1)), ex3_alu_rt[63], ex3_alu_rt[31])
    ex3_cmp0_eq <= mux((ex3_msb_64b_sel_q == lit(1, width: 1)), (ex3_cmp0_lo & ex3_cmp0_hi), ex3_cmp0_lo)
    ex2_diff_sign <= ((ex2_rs1_msb ^ ex2_rs2_msb) & ((ex2_sel_cmpl | ex2_sel_cmp) | ex2_sel_trap))
    ex3_sign_cmp <= mux((((ex3_sel_cmpl_q | ex3_sel_cmp_q) | ex3_sel_trap_q) == lit(1, width: 1)), ex3_add_ca, ex3_rt_msb)
    ex2_rs1_trm1 <= (ex2_rs1_msb & ex2_diff_sign)
    ex2_rs2_trm1 <= (ex2_rs2_msb & ex2_diff_sign)
    ex3_rslt_gt_s <= (ex3_rs2_trm1_q | ((~ex3_sign_cmp) & (~ex3_diff_sign_q)))
    ex3_rslt_lt_s <= (ex3_rs1_trm1_q | (ex3_sign_cmp & (~ex3_diff_sign_q)))
    ex3_rslt_gt_u <= (ex3_rs1_trm1_q | ((~ex3_sign_cmp) & (~ex3_diff_sign_q)))
    ex3_rslt_lt_u <= (ex3_rs2_trm1_q | (ex3_sign_cmp & (~ex3_diff_sign_q)))
    ex3_cmp_eq <= ex3_cmp0_eq
    ex3_cmp_gt <= ((((~ex3_sel_cmpl_q) & ex3_rslt_gt_s) | (ex3_sel_cmpl_q & ex3_rslt_gt_u)) & (~ex3_cmp0_eq))
    ex3_cmp_lt <= ((((~ex3_sel_cmpl_q) & ex3_rslt_lt_s) | (ex3_sel_cmpl_q & ex3_rslt_lt_u)) & (~ex3_cmp0_eq))
    ex3_alu_cr <= cat(ex3_cmp_lt, ex3_cmp_gt, ex3_cmp_eq)
    _ex3_trap_val_1 = (((ex3_instr_q[4] & (~ex3_cmp_eq)) & ex3_rslt_lt_s) | ((ex3_instr_q[3] & (~ex3_cmp_eq)) & ex3_rslt_gt_s))
    _ex3_trap_val_2 = ((_ex3_trap_val_1 | (ex3_instr_q[2] & ex3_cmp_eq)) | ((ex3_instr_q[1] & (~ex3_cmp_eq)) & ex3_rslt_lt_u))
    ex3_trap_val <= (ex3_sel_trap_q & (_ex3_trap_val_2 | ((ex3_instr_q[0] & (~ex3_cmp_eq)) & ex3_rslt_gt_u)))
    _siv_3 = cat(
      ex3_msb_64b_sel_latch_scout, ex3_diff_sign_latch_scout, ex3_rs1_trm1_latch_scout,
      ex3_rs2_trm1_latch_scout, ex3_instr_latch_scout, ex3_sel_trap_latch_scout,
      ex3_sel_cmpl_latch_scout, ex3_sel_cmp_latch_scout
    )
    siv <= cat(_siv_3, scan_in)
    scan_out <= ex2_msb_64b_sel_latch_scout
    ex2_msb_64b_sel_latch_act <= lit(1, width: 1)
    ex2_msb_64b_sel_latch_scin <= ex3_msb_64b_sel_latch_scout
    ex3_msb_64b_sel_latch_scin <= ex3_diff_sign_latch_scout
    ex3_diff_sign_latch_scin <= ex3_rs1_trm1_latch_scout
    ex3_rs1_trm1_latch_scin <= ex3_rs2_trm1_latch_scout
    ex3_rs2_trm1_latch_scin <= ex3_instr_latch_scout[4]
    ex3_instr_latch_scin <= cat(ex3_instr_latch_scout[3..0], ex3_sel_trap_latch_scout)
    ex3_sel_trap_latch_scin <= ex3_sel_cmpl_latch_scout
    ex3_sel_cmpl_latch_scin <= ex3_sel_cmp_latch_scout
    ex3_sel_cmp_latch_scin <= scan_in
    sov <= cat(
      ex2_msb_64b_sel_latch_scout, ex3_msb_64b_sel_latch_scout, ex3_diff_sign_latch_scout,
      ex3_rs1_trm1_latch_scout, ex3_rs2_trm1_latch_scout, ex3_instr_latch_scout,
      ex3_sel_trap_latch_scout, ex3_sel_cmpl_latch_scout, ex3_sel_cmp_latch_scout
    )
  end
end
