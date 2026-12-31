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
# //* TITLE: Instruction Unit Debug
# //*
# //* NAME: iuq_dbg.v
# //*
# //*********************************************************************

# dev/verilog/work/iuq_dbg.v:41 (fixed configuration)
class IuqDbg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_dbg"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :thold_2
  input :pc_iu_sg_2
  input :clkoff_b
  input :act_dis
  input :tc_ac_ccflush_dc
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :func_scan_in
  output :func_scan_out
  input :unit_dbg_data0, width: 32
  input :unit_dbg_data1, width: 32
  input :unit_dbg_data2, width: 32
  input :unit_dbg_data3, width: 32
  input :unit_dbg_data4, width: 32
  input :unit_dbg_data5, width: 32
  input :unit_dbg_data6, width: 32
  input :unit_dbg_data7, width: 32
  input :unit_dbg_data8, width: 32
  input :unit_dbg_data9, width: 32
  input :unit_dbg_data10, width: 32
  input :unit_dbg_data11, width: 32
  input :unit_dbg_data12, width: 32
  input :unit_dbg_data13, width: 32
  input :unit_dbg_data14, width: 32
  input :unit_dbg_data15, width: 32
  input :pc_iu_trace_bus_enable
  input :pc_iu_debug_mux_ctrls, width: 11
  input :debug_bus_in, width: 32
  output :debug_bus_out, width: 32
  input :coretrace_ctrls_in, width: 4
  output :coretrace_ctrls_out, width: 4

  wire :trace_bus_enable_d
  wire :trace_bus_enable_q
  wire :debug_mux_ctrls_d, width: 11
  wire :debug_mux_ctrls_q, width: 11
  wire :trace_data_out_d, width: 32
  wire :trace_data_out_q, width: 32
  wire :coretrace_ctrls_out_d, width: 4
  wire :coretrace_ctrls_out_q, width: 4
  wire :siv, width: 48
  wire :sov, width: 48
  wire :thold_1
  wire :thold_0
  wire :thold_0_b
  wire :pc_iu_sg_1
  wire :pc_iu_sg_0
  wire :force_t
  wire :tiup
  wire :trace_bus_enable_latch_scin
  wire :trace_bus_enable_latch_scout
  wire :debug_mux_ctrls_latch_scin, width: 11
  wire :debug_mux_ctrls_latch_scout, width: 11
  wire :trace_data_out_latch_scin, width: 32
  wire :trace_data_out_latch_scout, width: 32
  wire :coretrace_ctrls_out_latch_scin, width: 4
  wire :coretrace_ctrls_out_latch_scout, width: 4
  wire :perv_2to1_reg_din, width: 2
  wire :perv_2to1_reg_q, width: 2
  wire :perv_1to0_reg_din, width: 2
  wire :perv_1to0_reg_q, width: 2

  instance :dbg_mux0, TriDebugMux16
  port :debug_mux_ctrls_q => [:dbg_mux0, :select_bits]
  port :unit_dbg_data0 => [:dbg_mux0, :dbg_group0]
  port :unit_dbg_data1 => [:dbg_mux0, :dbg_group1]
  port :unit_dbg_data2 => [:dbg_mux0, :dbg_group2]
  port :unit_dbg_data3 => [:dbg_mux0, :dbg_group3]
  port :unit_dbg_data4 => [:dbg_mux0, :dbg_group4]
  port :unit_dbg_data5 => [:dbg_mux0, :dbg_group5]
  port :unit_dbg_data6 => [:dbg_mux0, :dbg_group6]
  port :unit_dbg_data7 => [:dbg_mux0, :dbg_group7]
  port :unit_dbg_data8 => [:dbg_mux0, :dbg_group8]
  port :unit_dbg_data9 => [:dbg_mux0, :dbg_group9]
  port :unit_dbg_data10 => [:dbg_mux0, :dbg_group10]
  port :unit_dbg_data11 => [:dbg_mux0, :dbg_group11]
  port :unit_dbg_data12 => [:dbg_mux0, :dbg_group12]
  port :unit_dbg_data13 => [:dbg_mux0, :dbg_group13]
  port :unit_dbg_data14 => [:dbg_mux0, :dbg_group14]
  port :unit_dbg_data15 => [:dbg_mux0, :dbg_group15]
  port :debug_bus_in => [:dbg_mux0, :trace_data_in]
  port [:dbg_mux0, :trace_data_out] => :trace_data_out_d
  port :coretrace_ctrls_in => [:dbg_mux0, :coretrace_ctrls_in]
  port [:dbg_mux0, :coretrace_ctrls_out] => :coretrace_ctrls_out_d

  instance :trace_bus_enable_latch, TriRlmlatchP
  port :vdd => [:trace_bus_enable_latch, :vd]
  port :gnd => [:trace_bus_enable_latch, :gd]
  port :clk => [:trace_bus_enable_latch, :clk]
  port :rst => [:trace_bus_enable_latch, :rst]
  port :tiup => [:trace_bus_enable_latch, :act]
  port :force_t => [:trace_bus_enable_latch, :force_t]
  port :thold_0_b => [:trace_bus_enable_latch, :thold_b]
  port :d_mode => [:trace_bus_enable_latch, :d_mode]
  port :pc_iu_sg_0 => [:trace_bus_enable_latch, :sg]
  port :delay_lclkr => [:trace_bus_enable_latch, :delay_lclkr]
  port :mpw1_b => [:trace_bus_enable_latch, :mpw1_b]
  port :mpw2_b => [:trace_bus_enable_latch, :mpw2_b]
  port :trace_bus_enable_latch_scin => [:trace_bus_enable_latch, :scin]
  port :trace_bus_enable_d => [:trace_bus_enable_latch, :din]
  port [:trace_bus_enable_latch, :scout] => :trace_bus_enable_latch_scout
  port [:trace_bus_enable_latch, :dout] => :trace_bus_enable_q

  instance :debug_mux_ctrls_latch, TriRlmregP25
  port :vdd => [:debug_mux_ctrls_latch, :vd]
  port :gnd => [:debug_mux_ctrls_latch, :gd]
  port :clk => [:debug_mux_ctrls_latch, :clk]
  port :rst => [:debug_mux_ctrls_latch, :rst]
  port :trace_bus_enable_q => [:debug_mux_ctrls_latch, :act]
  port :force_t => [:debug_mux_ctrls_latch, :force_t]
  port :thold_0_b => [:debug_mux_ctrls_latch, :thold_b]
  port :d_mode => [:debug_mux_ctrls_latch, :d_mode]
  port :pc_iu_sg_0 => [:debug_mux_ctrls_latch, :sg]
  port :delay_lclkr => [:debug_mux_ctrls_latch, :delay_lclkr]
  port :mpw1_b => [:debug_mux_ctrls_latch, :mpw1_b]
  port :mpw2_b => [:debug_mux_ctrls_latch, :mpw2_b]
  port :debug_mux_ctrls_latch_scin => [:debug_mux_ctrls_latch, :scin]
  port :debug_mux_ctrls_d => [:debug_mux_ctrls_latch, :din]
  port [:debug_mux_ctrls_latch, :scout] => :debug_mux_ctrls_latch_scout
  port [:debug_mux_ctrls_latch, :dout] => :debug_mux_ctrls_q

  instance :trace_data_out_latch, TriRlmregP26
  port :vdd => [:trace_data_out_latch, :vd]
  port :gnd => [:trace_data_out_latch, :gd]
  port :clk => [:trace_data_out_latch, :clk]
  port :rst => [:trace_data_out_latch, :rst]
  port :trace_bus_enable_q => [:trace_data_out_latch, :act]
  port :force_t => [:trace_data_out_latch, :force_t]
  port :thold_0_b => [:trace_data_out_latch, :thold_b]
  port :d_mode => [:trace_data_out_latch, :d_mode]
  port :pc_iu_sg_0 => [:trace_data_out_latch, :sg]
  port :delay_lclkr => [:trace_data_out_latch, :delay_lclkr]
  port :mpw1_b => [:trace_data_out_latch, :mpw1_b]
  port :mpw2_b => [:trace_data_out_latch, :mpw2_b]
  port :trace_data_out_latch_scin => [:trace_data_out_latch, :scin]
  port :trace_data_out_d => [:trace_data_out_latch, :din]
  port [:trace_data_out_latch, :scout] => :trace_data_out_latch_scout
  port [:trace_data_out_latch, :dout] => :trace_data_out_q

  instance :coretrace_ctrls_out_latch, TriRlmregP14
  port :vdd => [:coretrace_ctrls_out_latch, :vd]
  port :gnd => [:coretrace_ctrls_out_latch, :gd]
  port :clk => [:coretrace_ctrls_out_latch, :clk]
  port :rst => [:coretrace_ctrls_out_latch, :rst]
  port :trace_bus_enable_q => [:coretrace_ctrls_out_latch, :act]
  port :force_t => [:coretrace_ctrls_out_latch, :force_t]
  port :thold_0_b => [:coretrace_ctrls_out_latch, :thold_b]
  port :d_mode => [:coretrace_ctrls_out_latch, :d_mode]
  port :pc_iu_sg_0 => [:coretrace_ctrls_out_latch, :sg]
  port :delay_lclkr => [:coretrace_ctrls_out_latch, :delay_lclkr]
  port :mpw1_b => [:coretrace_ctrls_out_latch, :mpw1_b]
  port :mpw2_b => [:coretrace_ctrls_out_latch, :mpw2_b]
  port :coretrace_ctrls_out_latch_scin => [:coretrace_ctrls_out_latch, :scin]
  port :coretrace_ctrls_out_d => [:coretrace_ctrls_out_latch, :din]
  port [:coretrace_ctrls_out_latch, :scout] => :coretrace_ctrls_out_latch_scout
  port [:coretrace_ctrls_out_latch, :dout] => :coretrace_ctrls_out_q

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
  port :thold_0 => [:perv_lcbor, :thold]
  port :pc_iu_sg_0 => [:perv_lcbor, :sg]
  port :act_dis => [:perv_lcbor, :act_dis]
  port [:perv_lcbor, :force_t] => :force_t
  port [:perv_lcbor, :thold_b] => :thold_0_b

  behavior do
    tiup <= lit(1, width: 1)
    debug_bus_out <= trace_data_out_q
    coretrace_ctrls_out <= coretrace_ctrls_out_q
    trace_bus_enable_d <= pc_iu_trace_bus_enable
    debug_mux_ctrls_d <= pc_iu_debug_mux_ctrls
    siv <= cat(
      cat(debug_mux_ctrls_latch_scout, trace_data_out_latch_scout, coretrace_ctrls_out_latch_scout),
      func_scan_in
    )
    func_scan_out <= trace_bus_enable_latch_scout
    trace_bus_enable_latch_scin <= debug_mux_ctrls_latch_scout[10]
    debug_mux_ctrls_latch_scin <= cat(debug_mux_ctrls_latch_scout[9..0], trace_data_out_latch_scout[31])
    trace_data_out_latch_scin <= cat(trace_data_out_latch_scout[30..0], coretrace_ctrls_out_latch_scout[3])
    coretrace_ctrls_out_latch_scin <= cat(coretrace_ctrls_out_latch_scout[2..0], func_scan_in)
    perv_2to1_reg_din <= cat(thold_2, pc_iu_sg_2)
    pc_iu_sg_1 <= perv_2to1_reg_q[0]
    thold_1 <= perv_2to1_reg_q[1]
    perv_1to0_reg_din <= cat(thold_1, pc_iu_sg_1)
    pc_iu_sg_0 <= perv_1to0_reg_q[0]
    thold_0 <= perv_1to0_reg_q[1]
    sov <= cat(
      trace_bus_enable_latch_scout, debug_mux_ctrls_latch_scout, trace_data_out_latch_scout,
      coretrace_ctrls_out_latch_scout
    )
  end
end
