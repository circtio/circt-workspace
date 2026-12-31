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
# //
# //  Description: Pervasive Core SPRs and slowSPR Interface
# //
# //*****************************************************************************

# dev/verilog/work/pcq_spr.v:38 (fixed configuration)
class PcqSpr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcq_spr"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :scan_dis_dc_b
  input :lcb_clkoff_dc_b
  input :lcb_mpw1_dc_b
  input :lcb_mpw2_dc_b
  input :lcb_delay_lclkr_dc
  input :lcb_act_dis_dc
  input :pc_pc_func_sl_thold_0
  input :pc_pc_sg_0
  input :func_scan_in
  output :func_scan_out
  input :slowspr_val_in
  input :slowspr_rw_in
  input :slowspr_etid_in, width: 2
  input :slowspr_addr_in, width: 10
  input :slowspr_data_in, width: 64
  input :slowspr_done_in
  input :cp_flush
  output :slowspr_val_out
  output :slowspr_rw_out
  output :slowspr_etid_out, width: 2
  output :slowspr_addr_out, width: 10
  output :slowspr_data_out, width: 64
  output :slowspr_done_out
  output :pc_rv_event_mux_ctrls, width: 40
  output :pc_iu_event_bus_enable
  output :pc_fu_event_bus_enable
  output :pc_rv_event_bus_enable
  output :pc_mm_event_bus_enable
  output :pc_xu_event_bus_enable
  output :pc_lq_event_bus_enable
  output :pc_iu_event_count_mode, width: 3
  output :pc_fu_event_count_mode, width: 3
  output :pc_rv_event_count_mode, width: 3
  output :pc_mm_event_count_mode, width: 3
  output :pc_xu_event_count_mode, width: 3
  output :pc_lq_event_count_mode, width: 3
  output :sp_rg_trace_bus_enable
  output :pc_iu_instr_trace_mode
  output :pc_iu_instr_trace_tid
  output :pc_lq_instr_trace_mode
  output :pc_lq_instr_trace_tid
  output :pc_xu_instr_trace_mode
  output :pc_xu_instr_trace_tid
  output :pc_lq_event_bus_seldbghi
  output :pc_lq_event_bus_seldbglo
  input :xu_pc_perfmon_alert
  output :pc_xu_spr_cesr1_pmae
  input :rg_rg_load_sramd
  input :rg_rg_sramd_din, width: 64
  output :dbg_spr, width: 8

  wire :cp_flush_l2
  wire :slowspr_val_d
  wire :slowspr_val_l2
  wire :slowspr_rw_d
  wire :slowspr_rw_l2
  wire :slowspr_etid_d, width: 2
  wire :slowspr_etid_l2, width: 2
  wire :slowspr_addr_d, width: 10
  wire :slowspr_addr_l2, width: 10
  wire :slowspr_data_d, width: 64
  wire :slowspr_data_l2, width: 64
  wire :slowspr_done_d
  wire :slowspr_done_l2
  wire :pc_done_int
  wire :pc_data_int, width: 64
  wire :pc_reg_data, width: 32
  wire :cesr1_sel
  wire :cesr1_wren
  wire :cesr1_rden
  wire :cesr1_d, width: 12
  wire :cesr1_l2, width: 12
  wire :cesr1_out, width: 32
  wire :cesr1_is_wren, width: 2
  wire :cesr1_is0_d, width: 2
  wire :cesr1_is0_l2, width: 2
  wire :cesr1_is1_d, width: 2
  wire :cesr1_is1_l2, width: 2
  wire :perfmon_alert_din, width: 2
  wire :perfmon_alert_q, width: 2
  wire :update_is_ctrls, width: 2
  wire :resr1_sel
  wire :resr1_wren
  wire :resr1_rden
  wire :resr1_d, width: 20
  wire :resr1_l2, width: 20
  wire :resr1_out, width: 32
  wire :resr2_sel
  wire :resr2_wren
  wire :resr2_rden
  wire :resr2_d, width: 20
  wire :resr2_l2, width: 20
  wire :resr2_out, width: 32
  wire :sramd_sel
  wire :sramd_wren
  wire :sramd_rden
  wire :sramd_d, width: 64
  wire :sramd_l2, width: 64
  wire :sramd_out, width: 64
  wire :slowspr_tid, width: 4
  wire :tiup
  wire :pc_pc_func_sl_thold_0_b
  wire :force_func
  wire :func_siv, width: 202
  wire :func_sov, width: 202
  wire :unused_signals
  wire :cp_flush_reg_d_mode
  wire :cp_flush_reg_scin
  wire :cp_flush_reg_scout
  wire :slowspr_val_reg_d_mode
  wire :slowspr_val_reg_scin
  wire :slowspr_val_reg_scout
  wire :slowspr_rw_reg_d_mode
  wire :slowspr_rw_reg_scin
  wire :slowspr_rw_reg_scout
  wire :slowspr_etid_reg_d_mode
  wire :slowspr_etid_reg_scin, width: 2
  wire :slowspr_etid_reg_scout, width: 2
  wire :slowspr_addr_reg_d_mode
  wire :slowspr_addr_reg_scin, width: 10
  wire :slowspr_addr_reg_scout, width: 10
  wire :slowspr_data_reg_d_mode
  wire :slowspr_data_reg_scin, width: 64
  wire :slowspr_data_reg_scout, width: 64
  wire :slowspr_done_reg_d_mode
  wire :slowspr_done_reg_scin
  wire :slowspr_done_reg_scout
  wire :cesr1_reg_d_mode
  wire :cesr1_reg_scin, width: 12
  wire :cesr1_reg_scout, width: 12
  wire :cesr1_is0_reg_act
  wire :cesr1_is0_reg_d_mode
  wire :cesr1_is0_reg_scin, width: 2
  wire :cesr1_is0_reg_scout, width: 2
  wire :cesr1_is1_reg_act
  wire :cesr1_is1_reg_d_mode
  wire :cesr1_is1_reg_scin, width: 2
  wire :cesr1_is1_reg_scout, width: 2
  wire :resr1_reg_d_mode
  wire :resr1_reg_scin, width: 20
  wire :resr1_reg_scout, width: 20
  wire :resr2_reg_d_mode
  wire :resr2_reg_scin, width: 20
  wire :resr2_reg_scout, width: 20
  wire :sramd_reg_d_mode
  wire :sramd_reg_scin, width: 64
  wire :sramd_reg_scout, width: 64
  wire :misc_reg_d_mode
  wire :misc_reg_scin, width: 2
  wire :misc_reg_scout, width: 2
  wire :cesr1_is0_d_0_0
  wire :cesr1_is0_d_1_1
  wire :cesr1_is1_d_0_0
  wire :cesr1_is1_d_1_1
  wire :pc_data_int_63_32, width: 32

  instance :cp_flush_reg, TriRlmregP29
  port :vdd => [:cp_flush_reg, :vd]
  port :gnd => [:cp_flush_reg, :gd]
  port :clk => [:cp_flush_reg, :clk]
  port :rst => [:cp_flush_reg, :rst]
  port :tiup => [:cp_flush_reg, :act]
  port :force_func => [:cp_flush_reg, :force_t]
  port :pc_pc_func_sl_thold_0_b => [:cp_flush_reg, :thold_b]
  port :cp_flush_reg_d_mode => [:cp_flush_reg, :d_mode]
  port :pc_pc_sg_0 => [:cp_flush_reg, :sg]
  port :lcb_delay_lclkr_dc => [:cp_flush_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:cp_flush_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:cp_flush_reg, :mpw2_b]
  port :cp_flush_reg_scin => [:cp_flush_reg, :scin]
  port :cp_flush => [:cp_flush_reg, :din]
  port [:cp_flush_reg, :scout] => :cp_flush_reg_scout
  port [:cp_flush_reg, :dout] => :cp_flush_l2

  instance :slowspr_val_reg, TriRlmlatchP
  port :vdd => [:slowspr_val_reg, :vd]
  port :gnd => [:slowspr_val_reg, :gd]
  port :clk => [:slowspr_val_reg, :clk]
  port :rst => [:slowspr_val_reg, :rst]
  port :tiup => [:slowspr_val_reg, :act]
  port :force_func => [:slowspr_val_reg, :force_t]
  port :pc_pc_func_sl_thold_0_b => [:slowspr_val_reg, :thold_b]
  port :slowspr_val_reg_d_mode => [:slowspr_val_reg, :d_mode]
  port :pc_pc_sg_0 => [:slowspr_val_reg, :sg]
  port :lcb_delay_lclkr_dc => [:slowspr_val_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:slowspr_val_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:slowspr_val_reg, :mpw2_b]
  port :slowspr_val_reg_scin => [:slowspr_val_reg, :scin]
  port :slowspr_val_d => [:slowspr_val_reg, :din]
  port [:slowspr_val_reg, :scout] => :slowspr_val_reg_scout
  port [:slowspr_val_reg, :dout] => :slowspr_val_l2

  instance :slowspr_rw_reg, TriRlmlatchP
  port :vdd => [:slowspr_rw_reg, :vd]
  port :gnd => [:slowspr_rw_reg, :gd]
  port :clk => [:slowspr_rw_reg, :clk]
  port :rst => [:slowspr_rw_reg, :rst]
  port :slowspr_val_d => [:slowspr_rw_reg, :act]
  port :force_func => [:slowspr_rw_reg, :force_t]
  port :pc_pc_func_sl_thold_0_b => [:slowspr_rw_reg, :thold_b]
  port :slowspr_rw_reg_d_mode => [:slowspr_rw_reg, :d_mode]
  port :pc_pc_sg_0 => [:slowspr_rw_reg, :sg]
  port :lcb_delay_lclkr_dc => [:slowspr_rw_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:slowspr_rw_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:slowspr_rw_reg, :mpw2_b]
  port :slowspr_rw_reg_scin => [:slowspr_rw_reg, :scin]
  port :slowspr_rw_d => [:slowspr_rw_reg, :din]
  port [:slowspr_rw_reg, :scout] => :slowspr_rw_reg_scout
  port [:slowspr_rw_reg, :dout] => :slowspr_rw_l2

  instance :slowspr_etid_reg, TriRlmregP13
  port :vdd => [:slowspr_etid_reg, :vd]
  port :gnd => [:slowspr_etid_reg, :gd]
  port :clk => [:slowspr_etid_reg, :clk]
  port :rst => [:slowspr_etid_reg, :rst]
  port :slowspr_val_d => [:slowspr_etid_reg, :act]
  port :force_func => [:slowspr_etid_reg, :force_t]
  port :pc_pc_func_sl_thold_0_b => [:slowspr_etid_reg, :thold_b]
  port :slowspr_etid_reg_d_mode => [:slowspr_etid_reg, :d_mode]
  port :pc_pc_sg_0 => [:slowspr_etid_reg, :sg]
  port :lcb_delay_lclkr_dc => [:slowspr_etid_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:slowspr_etid_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:slowspr_etid_reg, :mpw2_b]
  port :slowspr_etid_reg_scin => [:slowspr_etid_reg, :scin]
  port :slowspr_etid_d => [:slowspr_etid_reg, :din]
  port [:slowspr_etid_reg, :scout] => :slowspr_etid_reg_scout
  port [:slowspr_etid_reg, :dout] => :slowspr_etid_l2

  instance :slowspr_addr_reg, TriRlmregP15
  port :vdd => [:slowspr_addr_reg, :vd]
  port :gnd => [:slowspr_addr_reg, :gd]
  port :clk => [:slowspr_addr_reg, :clk]
  port :rst => [:slowspr_addr_reg, :rst]
  port :slowspr_val_d => [:slowspr_addr_reg, :act]
  port :force_func => [:slowspr_addr_reg, :force_t]
  port :pc_pc_func_sl_thold_0_b => [:slowspr_addr_reg, :thold_b]
  port :slowspr_addr_reg_d_mode => [:slowspr_addr_reg, :d_mode]
  port :pc_pc_sg_0 => [:slowspr_addr_reg, :sg]
  port :lcb_delay_lclkr_dc => [:slowspr_addr_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:slowspr_addr_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:slowspr_addr_reg, :mpw2_b]
  port :slowspr_addr_reg_scin => [:slowspr_addr_reg, :scin]
  port :slowspr_addr_d => [:slowspr_addr_reg, :din]
  port [:slowspr_addr_reg, :scout] => :slowspr_addr_reg_scout
  port [:slowspr_addr_reg, :dout] => :slowspr_addr_l2

  instance :slowspr_data_reg, TriRlmregP
  port :vdd => [:slowspr_data_reg, :vd]
  port :gnd => [:slowspr_data_reg, :gd]
  port :clk => [:slowspr_data_reg, :clk]
  port :rst => [:slowspr_data_reg, :rst]
  port :slowspr_val_d => [:slowspr_data_reg, :act]
  port :force_func => [:slowspr_data_reg, :force_t]
  port :pc_pc_func_sl_thold_0_b => [:slowspr_data_reg, :thold_b]
  port :slowspr_data_reg_d_mode => [:slowspr_data_reg, :d_mode]
  port :pc_pc_sg_0 => [:slowspr_data_reg, :sg]
  port :lcb_delay_lclkr_dc => [:slowspr_data_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:slowspr_data_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:slowspr_data_reg, :mpw2_b]
  port :slowspr_data_reg_scin => [:slowspr_data_reg, :scin]
  port :slowspr_data_d => [:slowspr_data_reg, :din]
  port [:slowspr_data_reg, :scout] => :slowspr_data_reg_scout
  port [:slowspr_data_reg, :dout] => :slowspr_data_l2

  instance :slowspr_done_reg, TriRlmlatchP
  port :vdd => [:slowspr_done_reg, :vd]
  port :gnd => [:slowspr_done_reg, :gd]
  port :clk => [:slowspr_done_reg, :clk]
  port :rst => [:slowspr_done_reg, :rst]
  port :tiup => [:slowspr_done_reg, :act]
  port :force_func => [:slowspr_done_reg, :force_t]
  port :pc_pc_func_sl_thold_0_b => [:slowspr_done_reg, :thold_b]
  port :slowspr_done_reg_d_mode => [:slowspr_done_reg, :d_mode]
  port :pc_pc_sg_0 => [:slowspr_done_reg, :sg]
  port :lcb_delay_lclkr_dc => [:slowspr_done_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:slowspr_done_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:slowspr_done_reg, :mpw2_b]
  port :slowspr_done_reg_scin => [:slowspr_done_reg, :scin]
  port :slowspr_done_d => [:slowspr_done_reg, :din]
  port [:slowspr_done_reg, :scout] => :slowspr_done_reg_scout
  port [:slowspr_done_reg, :dout] => :slowspr_done_l2

  instance :cesr1_reg, TriSerRlmregP189
  port :vdd => [:cesr1_reg, :vd]
  port :gnd => [:cesr1_reg, :gd]
  port :clk => [:cesr1_reg, :clk]
  port :rst => [:cesr1_reg, :rst]
  port :cesr1_wren => [:cesr1_reg, :act]
  port :force_func => [:cesr1_reg, :force_t]
  port :pc_pc_func_sl_thold_0_b => [:cesr1_reg, :thold_b]
  port :cesr1_reg_d_mode => [:cesr1_reg, :d_mode]
  port :pc_pc_sg_0 => [:cesr1_reg, :sg]
  port :lcb_delay_lclkr_dc => [:cesr1_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:cesr1_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:cesr1_reg, :mpw2_b]
  port :cesr1_reg_scin => [:cesr1_reg, :scin]
  port :cesr1_d => [:cesr1_reg, :din]
  port [:cesr1_reg, :scout] => :cesr1_reg_scout
  port [:cesr1_reg, :dout] => :cesr1_l2

  instance :cesr1_is0_reg, TriSerRlmregP161
  port :vdd => [:cesr1_is0_reg, :vd]
  port :gnd => [:cesr1_is0_reg, :gd]
  port :clk => [:cesr1_is0_reg, :clk]
  port :rst => [:cesr1_is0_reg, :rst]
  port :cesr1_is0_reg_act => [:cesr1_is0_reg, :act]
  port :force_func => [:cesr1_is0_reg, :force_t]
  port :pc_pc_func_sl_thold_0_b => [:cesr1_is0_reg, :thold_b]
  port :cesr1_is0_reg_d_mode => [:cesr1_is0_reg, :d_mode]
  port :pc_pc_sg_0 => [:cesr1_is0_reg, :sg]
  port :lcb_delay_lclkr_dc => [:cesr1_is0_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:cesr1_is0_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:cesr1_is0_reg, :mpw2_b]
  port :cesr1_is0_reg_scin => [:cesr1_is0_reg, :scin]
  port :cesr1_is0_d => [:cesr1_is0_reg, :din]
  port [:cesr1_is0_reg, :scout] => :cesr1_is0_reg_scout
  port [:cesr1_is0_reg, :dout] => :cesr1_is0_l2

  instance :cesr1_is1_reg, TriSerRlmregP161
  port :vdd => [:cesr1_is1_reg, :vd]
  port :gnd => [:cesr1_is1_reg, :gd]
  port :clk => [:cesr1_is1_reg, :clk]
  port :rst => [:cesr1_is1_reg, :rst]
  port :cesr1_is1_reg_act => [:cesr1_is1_reg, :act]
  port :force_func => [:cesr1_is1_reg, :force_t]
  port :pc_pc_func_sl_thold_0_b => [:cesr1_is1_reg, :thold_b]
  port :cesr1_is1_reg_d_mode => [:cesr1_is1_reg, :d_mode]
  port :pc_pc_sg_0 => [:cesr1_is1_reg, :sg]
  port :lcb_delay_lclkr_dc => [:cesr1_is1_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:cesr1_is1_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:cesr1_is1_reg, :mpw2_b]
  port :cesr1_is1_reg_scin => [:cesr1_is1_reg, :scin]
  port :cesr1_is1_d => [:cesr1_is1_reg, :din]
  port [:cesr1_is1_reg, :scout] => :cesr1_is1_reg_scout
  port [:cesr1_is1_reg, :dout] => :cesr1_is1_l2

  instance :resr1_reg, TriSerRlmregP183
  port :vdd => [:resr1_reg, :vd]
  port :gnd => [:resr1_reg, :gd]
  port :clk => [:resr1_reg, :clk]
  port :rst => [:resr1_reg, :rst]
  port :resr1_wren => [:resr1_reg, :act]
  port :force_func => [:resr1_reg, :force_t]
  port :pc_pc_func_sl_thold_0_b => [:resr1_reg, :thold_b]
  port :resr1_reg_d_mode => [:resr1_reg, :d_mode]
  port :pc_pc_sg_0 => [:resr1_reg, :sg]
  port :lcb_delay_lclkr_dc => [:resr1_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:resr1_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:resr1_reg, :mpw2_b]
  port :resr1_reg_scin => [:resr1_reg, :scin]
  port :resr1_d => [:resr1_reg, :din]
  port [:resr1_reg, :scout] => :resr1_reg_scout
  port [:resr1_reg, :dout] => :resr1_l2

  instance :resr2_reg, TriSerRlmregP183
  port :vdd => [:resr2_reg, :vd]
  port :gnd => [:resr2_reg, :gd]
  port :clk => [:resr2_reg, :clk]
  port :rst => [:resr2_reg, :rst]
  port :resr2_wren => [:resr2_reg, :act]
  port :force_func => [:resr2_reg, :force_t]
  port :pc_pc_func_sl_thold_0_b => [:resr2_reg, :thold_b]
  port :resr2_reg_d_mode => [:resr2_reg, :d_mode]
  port :pc_pc_sg_0 => [:resr2_reg, :sg]
  port :lcb_delay_lclkr_dc => [:resr2_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:resr2_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:resr2_reg, :mpw2_b]
  port :resr2_reg_scin => [:resr2_reg, :scin]
  port :resr2_d => [:resr2_reg, :din]
  port [:resr2_reg, :scout] => :resr2_reg_scout
  port [:resr2_reg, :dout] => :resr2_l2

  instance :sramd_reg, TriSerRlmregP184
  port :vdd => [:sramd_reg, :vd]
  port :gnd => [:sramd_reg, :gd]
  port :clk => [:sramd_reg, :clk]
  port :rst => [:sramd_reg, :rst]
  port :sramd_wren => [:sramd_reg, :act]
  port :force_func => [:sramd_reg, :force_t]
  port :pc_pc_func_sl_thold_0_b => [:sramd_reg, :thold_b]
  port :sramd_reg_d_mode => [:sramd_reg, :d_mode]
  port :pc_pc_sg_0 => [:sramd_reg, :sg]
  port :lcb_delay_lclkr_dc => [:sramd_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:sramd_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:sramd_reg, :mpw2_b]
  port :sramd_reg_scin => [:sramd_reg, :scin]
  port :sramd_d => [:sramd_reg, :din]
  port [:sramd_reg, :scout] => :sramd_reg_scout
  port [:sramd_reg, :dout] => :sramd_l2

  instance :misc_reg, TriRlmregP13
  port :vdd => [:misc_reg, :vd]
  port :gnd => [:misc_reg, :gd]
  port :clk => [:misc_reg, :clk]
  port :rst => [:misc_reg, :rst]
  port :tiup => [:misc_reg, :act]
  port :force_func => [:misc_reg, :force_t]
  port :pc_pc_func_sl_thold_0_b => [:misc_reg, :thold_b]
  port :misc_reg_d_mode => [:misc_reg, :d_mode]
  port :pc_pc_sg_0 => [:misc_reg, :sg]
  port :lcb_delay_lclkr_dc => [:misc_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:misc_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:misc_reg, :mpw2_b]
  port :misc_reg_scin => [:misc_reg, :scin]
  port :perfmon_alert_din => [:misc_reg, :din]
  port [:misc_reg, :scout] => :misc_reg_scout
  port [:misc_reg, :dout] => :perfmon_alert_q

  instance :lcbor_funcslp, TriLcbor
  port :lcb_clkoff_dc_b => [:lcbor_funcslp, :clkoff_b]
  port :pc_pc_func_sl_thold_0 => [:lcbor_funcslp, :thold]
  port :pc_pc_sg_0 => [:lcbor_funcslp, :sg]
  port :lcb_act_dis_dc => [:lcbor_funcslp, :act_dis]
  port [:lcbor_funcslp, :force_t] => :force_func
  port [:lcbor_funcslp, :thold_b] => :pc_pc_func_sl_thold_0_b

  behavior do
    unused_signals <= reduce_or(slowspr_tid[1..0])
    tiup <= lit(1, width: 1)
    slowspr_val_d <= (slowspr_val_in & (~reduce_or((slowspr_tid[3] & cp_flush_l2))))
    slowspr_rw_d <= slowspr_rw_in
    slowspr_etid_d <= slowspr_etid_in
    slowspr_addr_d <= slowspr_addr_in
    slowspr_data_d <= slowspr_data_in
    slowspr_done_d <= slowspr_done_in
    slowspr_tid <= case_expr(slowspr_etid_in, {
      0 => lit(8, width: 4),
      1 => lit(4, width: 4),
      2 => lit(2, width: 4),
      3 => lit(1, width: 4)
    }, default: lit(0, width: 4), width: 4)
    slowspr_val_out <= slowspr_val_l2
    slowspr_rw_out <= slowspr_rw_l2
    slowspr_etid_out <= slowspr_etid_l2
    slowspr_addr_out <= slowspr_addr_l2
    slowspr_data_out <= (slowspr_data_l2 | pc_data_int)
    slowspr_done_out <= (slowspr_done_l2 | pc_done_int)
    pc_rv_event_mux_ctrls <= cat(resr1_out[31..12], resr2_out[31..12])
    pc_iu_event_bus_enable <= cesr1_out[31]
    pc_fu_event_bus_enable <= cesr1_out[31]
    pc_rv_event_bus_enable <= cesr1_out[31]
    pc_mm_event_bus_enable <= cesr1_out[31]
    pc_xu_event_bus_enable <= cesr1_out[31]
    pc_lq_event_bus_enable <= cesr1_out[31]
    pc_iu_event_count_mode <= cesr1_out[30..28]
    pc_fu_event_count_mode <= cesr1_out[30..28]
    pc_rv_event_count_mode <= cesr1_out[30..28]
    pc_mm_event_count_mode <= cesr1_out[30..28]
    pc_xu_event_count_mode <= cesr1_out[30..28]
    pc_lq_event_count_mode <= cesr1_out[30..28]
    sp_rg_trace_bus_enable <= cesr1_out[27]
    pc_lq_event_bus_seldbghi <= cesr1_out[25]
    pc_lq_event_bus_seldbglo <= cesr1_out[24]
    pc_iu_instr_trace_mode <= cesr1_out[23]
    pc_iu_instr_trace_tid <= cesr1_out[22]
    pc_lq_instr_trace_mode <= cesr1_out[23]
    pc_lq_instr_trace_tid <= cesr1_out[22]
    pc_xu_instr_trace_mode <= cesr1_out[23]
    pc_xu_instr_trace_tid <= cesr1_out[22]
    pc_xu_spr_cesr1_pmae <= cesr1_is0_l2[1]
    perfmon_alert_din <= cat(xu_pc_perfmon_alert, lit(0, width: 1))
    cesr1_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x390, width: 10)))
    resr1_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x39a, width: 10)))
    resr2_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x39b, width: 10)))
    sramd_sel <= (slowspr_val_l2 & (slowspr_addr_l2 == lit(0x37e, width: 10)))
    pc_done_int <= (((cesr1_sel | resr1_sel) | resr2_sel) | sramd_sel)
    cesr1_wren <= (cesr1_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    resr1_wren <= (resr1_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    resr2_wren <= (resr2_sel & (slowspr_rw_l2 == lit(0, width: 1)))
    sramd_wren <= rg_rg_load_sramd
    cesr1_d <= (lit(0xfbc, width: 12) & slowspr_data_l2[31..20])
    resr1_d <= (lit(0xfffff, width: 20) & slowspr_data_l2[31..12])
    resr2_d <= (lit(0xfffff, width: 20) & slowspr_data_l2[31..12])
    sramd_d <= rg_rg_sramd_din
    update_is_ctrls <= cat((perfmon_alert_q[1] & cesr1_is0_l2[1]), (perfmon_alert_q[0] & cesr1_is1_l2[1]))
    cesr1_is_wren <= cat(
      (cesr1_wren | (perfmon_alert_q[1] & cesr1_is0_l2[1])),
      (cesr1_wren | (perfmon_alert_q[0] & cesr1_is1_l2[1]))
    )
    cesr1_rden <= (cesr1_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    resr1_rden <= (resr1_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    resr2_rden <= (resr2_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    sramd_rden <= (sramd_sel & (slowspr_rw_l2 == lit(1, width: 1)))
    cesr1_out <= cat(cesr1_l2, cesr1_is0_l2, cesr1_is1_l2, lit(0, width: 1).replicate(16))
    resr1_out <= cat(resr1_l2, lit(0, width: 1).replicate(12))
    resr2_out <= cat(resr2_l2, lit(0, width: 1).replicate(12))
    sramd_out <= sramd_l2
    _pc_reg_data_1 = mux((resr2_rden == lit(1, width: 1)), resr2_out, mux((sramd_rden == lit(1, width: 1)), sramd_out[31..0], lit(0, width: 32)))
    pc_reg_data <= mux((cesr1_rden == lit(1, width: 1)), cesr1_out, mux((resr1_rden == lit(1, width: 1)), resr1_out, _pc_reg_data_1))
    dbg_spr <= cat(cesr1_wren, sramd_wren, perfmon_alert_q, cesr1_is0_l2, cesr1_is1_l2)
    _func_siv_2 = cat(
      cp_flush_reg_scout, slowspr_val_reg_scout, slowspr_rw_reg_scout, slowspr_etid_reg_scout,
      slowspr_addr_reg_scout, slowspr_data_reg_scout, slowspr_done_reg_scout, cesr1_reg_scout,
      cesr1_is0_reg_scout, cesr1_is1_reg_scout, resr1_reg_scout, resr2_reg_scout, sramd_reg_scout,
      misc_reg_scout[1]
    )
    func_siv <= cat(func_scan_in, _func_siv_2)
    func_scan_out <= (misc_reg_scout[0] & scan_dis_dc_b)
    cp_flush_reg_d_mode <= lit(0, width: 1)
    cp_flush_reg_scin <= func_scan_in
    slowspr_val_reg_d_mode <= lit(0, width: 1)
    slowspr_val_reg_scin <= cp_flush_reg_scout
    slowspr_rw_reg_d_mode <= lit(0, width: 1)
    slowspr_rw_reg_scin <= slowspr_val_reg_scout
    slowspr_etid_reg_d_mode <= lit(0, width: 1)
    slowspr_etid_reg_scin <= cat(slowspr_rw_reg_scout, slowspr_etid_reg_scout[1])
    slowspr_addr_reg_d_mode <= lit(0, width: 1)
    slowspr_addr_reg_scin <= cat(slowspr_etid_reg_scout[0], slowspr_addr_reg_scout[9..1])
    slowspr_data_reg_d_mode <= lit(0, width: 1)
    slowspr_data_reg_scin <= cat(slowspr_addr_reg_scout[0], slowspr_data_reg_scout[63..1])
    slowspr_done_reg_d_mode <= lit(0, width: 1)
    slowspr_done_reg_scin <= slowspr_data_reg_scout[0]
    cesr1_reg_d_mode <= lit(0, width: 1)
    cesr1_reg_scin <= cat(slowspr_done_reg_scout, cesr1_reg_scout[11..1])
    cesr1_is0_reg_act <= (cesr1_wren | (perfmon_alert_q[1] & cesr1_is0_l2[1]))
    cesr1_is0_reg_d_mode <= lit(0, width: 1)
    cesr1_is0_reg_scin <= cat(cesr1_reg_scout[0], cesr1_is0_reg_scout[1])
    cesr1_is1_reg_act <= (cesr1_wren | (perfmon_alert_q[0] & cesr1_is1_l2[1]))
    cesr1_is1_reg_d_mode <= lit(0, width: 1)
    cesr1_is1_reg_scin <= cat(cesr1_is0_reg_scout[0], cesr1_is1_reg_scout[1])
    resr1_reg_d_mode <= lit(0, width: 1)
    resr1_reg_scin <= cat(cesr1_is1_reg_scout[0], resr1_reg_scout[19..1])
    resr2_reg_d_mode <= lit(0, width: 1)
    resr2_reg_scin <= cat(resr1_reg_scout[0], resr2_reg_scout[19..1])
    sramd_reg_d_mode <= lit(0, width: 1)
    sramd_reg_scin <= cat(resr2_reg_scout[0], sramd_reg_scout[63..1])
    misc_reg_d_mode <= lit(0, width: 1)
    misc_reg_scin <= cat(sramd_reg_scout[0], misc_reg_scout[1])
    cesr1_is0_d_0_0 <= ((slowspr_data_l2[18] & (~(perfmon_alert_q[1] & cesr1_is0_l2[1]))) | (perfmon_alert_q[1] & cesr1_is0_l2[1]))
    cesr1_is0_d_1_1 <= (slowspr_data_l2[19] & (~(perfmon_alert_q[1] & cesr1_is0_l2[1])))
    cesr1_is0_d <= cat(cesr1_is0_d_1_1, cesr1_is0_d_0_0)
    cesr1_is1_d_0_0 <= ((slowspr_data_l2[16] & (~(perfmon_alert_q[0] & cesr1_is1_l2[1]))) | (perfmon_alert_q[0] & cesr1_is1_l2[1]))
    cesr1_is1_d_1_1 <= (slowspr_data_l2[17] & (~(perfmon_alert_q[0] & cesr1_is1_l2[1])))
    cesr1_is1_d <= cat(cesr1_is1_d_1_1, cesr1_is1_d_0_0)
    pc_data_int_63_32 <= mux((sramd_rden == lit(1, width: 1)), sramd_out[63..32], lit(0, width: 32))
    pc_data_int <= cat(pc_data_int_63_32, pc_reg_data)
    func_sov <= cat(
      cp_flush_reg_scout, slowspr_val_reg_scout, slowspr_rw_reg_scout, slowspr_etid_reg_scout,
      slowspr_addr_reg_scout, slowspr_data_reg_scout, slowspr_done_reg_scout, cesr1_reg_scout,
      cesr1_is0_reg_scout, cesr1_is1_reg_scout, resr1_reg_scout, resr2_reg_scout, sramd_reg_scout,
      misc_reg_scout
    )
  end
end
