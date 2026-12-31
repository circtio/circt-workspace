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

# dev/verilog/work/iuq_ram.v:39 (fixed configuration)
class IuqRam < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_ram"
  end

  input :pc_iu_ram_instr, width: 32
  input :pc_iu_ram_instr_ext, width: 4
  input :pc_iu_ram_issue
  input :pc_iu_ram_active
  input :iu_pc_ram_done
  input :cp_flush
  input :ib_rm_rdy
  output :rm_ib_iu3_val
  output :rm_ib_iu3_instr, width: 36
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

  wire :tiup
  wire :ram_valid
  wire :ram_val_d
  wire :ram_val_q
  wire :ram_act_d
  wire :ram_act_q
  wire :ram_instr_d, width: 36
  wire :ram_instr_q, width: 36
  wire :ram_done_d
  wire :ram_done_q
  wire :cp_flush_d
  wire :cp_flush_q
  wire :pc_iu_func_sl_thold_1
  wire :pc_iu_func_sl_thold_0
  wire :pc_iu_func_sl_thold_0_b
  wire :pc_iu_sg_1
  wire :pc_iu_sg_0
  wire :force_t
  wire :siv, width: 40
  wire :sov, width: 40
  wire :cp_flush_reg_scin
  wire :cp_flush_reg_scout
  wire :ram_val_reg_scin
  wire :ram_val_reg_scout
  wire :ram_act_reg_scin
  wire :ram_act_reg_scout
  wire :ram_instr_reg_scin, width: 36
  wire :ram_instr_reg_scout, width: 36
  wire :ram_instr_reg_dout, width: 36
  wire :ram_done_reg_scin
  wire :ram_done_reg_scout
  wire :perv_2to1_reg_din, width: 2
  wire :perv_2to1_reg_q, width: 2
  wire :perv_1to0_reg_din, width: 2
  wire :perv_1to0_reg_q, width: 2

  instance :cp_flush_reg, TriRlmregP29
  port :vdd => [:cp_flush_reg, :vd]
  port :gnd => [:cp_flush_reg, :gd]
  port :clk => [:cp_flush_reg, :clk]
  port :rst => [:cp_flush_reg, :rst]
  port :tiup => [:cp_flush_reg, :act]
  port :force_t => [:cp_flush_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:cp_flush_reg, :thold_b]
  port :d_mode => [:cp_flush_reg, :d_mode]
  port :pc_iu_sg_0 => [:cp_flush_reg, :sg]
  port :delay_lclkr => [:cp_flush_reg, :delay_lclkr]
  port :mpw1_b => [:cp_flush_reg, :mpw1_b]
  port :mpw2_b => [:cp_flush_reg, :mpw2_b]
  port :cp_flush_reg_scin => [:cp_flush_reg, :scin]
  port :cp_flush_d => [:cp_flush_reg, :din]
  port [:cp_flush_reg, :scout] => :cp_flush_reg_scout
  port [:cp_flush_reg, :dout] => :cp_flush_q

  instance :ram_val_reg, TriRlmregP29
  port :vdd => [:ram_val_reg, :vd]
  port :gnd => [:ram_val_reg, :gd]
  port :clk => [:ram_val_reg, :clk]
  port :rst => [:ram_val_reg, :rst]
  port :tiup => [:ram_val_reg, :act]
  port :force_t => [:ram_val_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ram_val_reg, :thold_b]
  port :d_mode => [:ram_val_reg, :d_mode]
  port :pc_iu_sg_0 => [:ram_val_reg, :sg]
  port :delay_lclkr => [:ram_val_reg, :delay_lclkr]
  port :mpw1_b => [:ram_val_reg, :mpw1_b]
  port :mpw2_b => [:ram_val_reg, :mpw2_b]
  port :ram_val_reg_scin => [:ram_val_reg, :scin]
  port :ram_val_d => [:ram_val_reg, :din]
  port [:ram_val_reg, :scout] => :ram_val_reg_scout
  port [:ram_val_reg, :dout] => :ram_val_q

  instance :ram_act_reg, TriRlmregP29
  port :vdd => [:ram_act_reg, :vd]
  port :gnd => [:ram_act_reg, :gd]
  port :clk => [:ram_act_reg, :clk]
  port :rst => [:ram_act_reg, :rst]
  port :tiup => [:ram_act_reg, :act]
  port :force_t => [:ram_act_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ram_act_reg, :thold_b]
  port :d_mode => [:ram_act_reg, :d_mode]
  port :pc_iu_sg_0 => [:ram_act_reg, :sg]
  port :delay_lclkr => [:ram_act_reg, :delay_lclkr]
  port :mpw1_b => [:ram_act_reg, :mpw1_b]
  port :mpw2_b => [:ram_act_reg, :mpw2_b]
  port :ram_act_reg_scin => [:ram_act_reg, :scin]
  port :ram_act_d => [:ram_act_reg, :din]
  port [:ram_act_reg, :scout] => :ram_act_reg_scout
  port [:ram_act_reg, :dout] => :ram_act_q

  instance :ram_instr_reg, TriRlmregP48
  port :vdd => [:ram_instr_reg, :vd]
  port :gnd => [:ram_instr_reg, :gd]
  port :clk => [:ram_instr_reg, :clk]
  port :rst => [:ram_instr_reg, :rst]
  port :ram_valid => [:ram_instr_reg, :act]
  port :force_t => [:ram_instr_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ram_instr_reg, :thold_b]
  port :d_mode => [:ram_instr_reg, :d_mode]
  port :pc_iu_sg_0 => [:ram_instr_reg, :sg]
  port :delay_lclkr => [:ram_instr_reg, :delay_lclkr]
  port :mpw1_b => [:ram_instr_reg, :mpw1_b]
  port :mpw2_b => [:ram_instr_reg, :mpw2_b]
  port :ram_instr_reg_scin => [:ram_instr_reg, :scin]
  port :ram_instr_d => [:ram_instr_reg, :din]
  port [:ram_instr_reg, :scout] => :ram_instr_reg_scout
  port [:ram_instr_reg, :dout] => :ram_instr_reg_dout

  instance :ram_done_reg, TriRlmlatchP
  port :vdd => [:ram_done_reg, :vd]
  port :gnd => [:ram_done_reg, :gd]
  port :clk => [:ram_done_reg, :clk]
  port :rst => [:ram_done_reg, :rst]
  port :tiup => [:ram_done_reg, :act]
  port :force_t => [:ram_done_reg, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:ram_done_reg, :thold_b]
  port :d_mode => [:ram_done_reg, :d_mode]
  port :pc_iu_sg_0 => [:ram_done_reg, :sg]
  port :delay_lclkr => [:ram_done_reg, :delay_lclkr]
  port :mpw1_b => [:ram_done_reg, :mpw1_b]
  port :mpw2_b => [:ram_done_reg, :mpw2_b]
  port :ram_done_reg_scin => [:ram_done_reg, :scin]
  port :ram_done_d => [:ram_done_reg, :din]
  port [:ram_done_reg, :scout] => :ram_done_reg_scout
  port [:ram_done_reg, :dout] => :ram_done_q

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
    tiup <= lit(1, width: 1)
    cp_flush_d <= cp_flush
    ram_done_d <= iu_pc_ram_done
    ram_val_d <= (((pc_iu_ram_active & pc_iu_ram_issue) | (ram_val_q & (~ib_rm_rdy))) | (cp_flush_q & ram_act_d))
    ram_act_d <= mux((ram_done_q == lit(1, width: 1)), lit(0, width: 1), mux((ram_val_q == lit(1, width: 1)), lit(1, width: 1), ram_act_q))
    ram_valid <= pc_iu_ram_issue
    ram_instr_d <= cat(pc_iu_ram_instr, pc_iu_ram_instr_ext)
    rm_ib_iu3_val <= ram_val_q
    rm_ib_iu3_instr <= ram_instr_q
    siv <= cat(
      scan_in, cat(cp_flush_reg_scout, ram_val_reg_scout, ram_act_reg_scout, ram_instr_reg_scout)
    )
    scan_out <= ram_done_reg_scout
    cp_flush_reg_scin <= scan_in
    ram_val_reg_scin <= cp_flush_reg_scout
    ram_act_reg_scin <= ram_val_reg_scout
    ram_instr_reg_scin <= cat(ram_act_reg_scout, ram_instr_reg_scout[35..1])
    ram_instr_q <= ram_instr_reg_dout
    ram_done_reg_scin <= ram_instr_reg_scout[0]
    perv_2to1_reg_din <= cat(pc_iu_func_sl_thold_2, pc_iu_sg_2)
    pc_iu_sg_1 <= perv_2to1_reg_q[0]
    pc_iu_func_sl_thold_1 <= perv_2to1_reg_q[1]
    perv_1to0_reg_din <= cat(pc_iu_func_sl_thold_1, pc_iu_sg_1)
    pc_iu_sg_0 <= perv_1to0_reg_q[0]
    pc_iu_func_sl_thold_0 <= perv_1to0_reg_q[1]
    sov <= cat(
      cp_flush_reg_scout, ram_val_reg_scout, ram_act_reg_scout, ram_instr_reg_scout,
      ram_done_reg_scout
    )
  end
end
