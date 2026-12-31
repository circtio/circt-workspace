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
# // *********************************************************************
# //
# // This is the ENTITY for rv_perv
# //
# // *********************************************************************

# dev/verilog/work/rv_perv.v:37 (fixed configuration)
class RvPerv < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "rv_perv"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :rp_rv_ccflush_dc
  input :rp_rv_func_sl_thold_3
  input :rp_rv_gptr_sl_thold_3
  input :rp_rv_sg_3
  input :rp_rv_fce_3
  input :an_ac_scan_diag_dc
  input :an_ac_scan_dis_dc_b
  input :d_mode
  output :func_sl_thold_1
  output :fce_1
  output :sg_1
  output :clkoff_dc_b
  output :act_dis
  output :delay_lclkr_dc, width: 10
  output :mpw1_dc_b, width: 10
  output :mpw2_dc_b
  input :gptr_scan_in
  output :gptr_scan_out
  input :scan_in
  output :scan_out
  input :fx0_rvs_perf_bus, width: 8
  input :fx0_rvs_dbg_bus, width: 32
  input :fx1_rvs_perf_bus, width: 8
  input :fx1_rvs_dbg_bus, width: 32
  input :lq_rvs_perf_bus, width: 8
  input :lq_rvs_dbg_bus, width: 32
  input :axu0_rvs_perf_bus, width: 8
  input :axu0_rvs_dbg_bus, width: 32
  input :spr_msr_gs
  input :spr_msr_pr
  input :pc_rv_trace_bus_enable
  input :pc_rv_debug_mux_ctrls, width: 11
  input :pc_rv_event_bus_enable
  input :pc_rv_event_count_mode, width: 3
  input :pc_rv_event_mux_ctrls, width: 40
  input :rv_event_bus_in, width: 4
  output :rv_event_bus_out, width: 4
  output :debug_bus_out, width: 32
  input :debug_bus_in, width: 32
  input :coretrace_ctrls_in, width: 4
  output :coretrace_ctrls_out, width: 4

  wire :func_sl_thold_2
  wire :gptr_sl_thold_2
  wire :sg_2
  wire :fce_2
  wire :gptr_sl_thold_1
  wire :func_sl_thold_1_int
  wire :sg_1_int
  wire :gptr_sl_thold_0
  wire :func_sl_thold_0
  wire :force_t
  wire :sg_0
  wire :gptr_sio
  wire :prv_delay_lclkr_dc, width: 10
  wire :prv_mpw1_dc_b, width: 10
  wire :prv_mpw2_dc_b
  wire :prv_act_dis
  wire :prv_clkoff_dc_b
  wire :trc_act
  wire :evt_act
  wire :delay_lclkr
  wire :mpw1_b
  wire :mpw2_b
  wire :debug_bus_mux, width: 32
  wire :coretrace_ctrls_mux, width: 4
  wire :debug_mux_ctrls, width: 11
  wire :event_mux_ctrls, width: 40
  wire :event_count_mode, width: 3
  wire :spr_msr_gs_q
  wire :spr_msr_pr_q
  wire :event_en
  wire :event_bus_in, width: 32
  wire :event_bus_d, width: 4
  wire :event_bus_q, width: 4
  wire :dbg_group0, width: 32
  wire :dbg_group1, width: 32
  wire :dbg_group2, width: 32
  wire :dbg_group3, width: 32
  wire :act0_dis_dc
  wire :d0_mode_dc
  wire :clkoff1_dc_b
  wire :act1_dis_dc
  wire :d1_mode_dc
  wire :nc_mpw2_dc_b
  wire :unused
  wire :func_sl_thold_0_b
  wire :siv, width: 96
  wire :sov, width: 96
  wire :perv_3to2_reg_din, width: 4
  wire :perv_3to2_reg_q, width: 4
  wire :perv_2to1_reg_din, width: 4
  wire :perv_2to1_reg_q, width: 4
  wire :perv_1to0_reg_din, width: 3
  wire :perv_1to0_reg_q, width: 3
  wire :perv_lcbctrl0_delay_lclkr_dc, width: 5
  wire :perv_lcbctrl0_mpw1_dc_b, width: 5
  wire :perv_lcbctrl1_delay_lclkr_dc, width: 5
  wire :perv_lcbctrl1_mpw1_dc_b, width: 5
  wire :event_mux0_select_bits, width: 20
  wire :event_mux0_unit_events_in, width: 31
  wire :event_mux0_event_bus_out, width: 4
  wire :debug_bus_reg_scin, width: 32
  wire :debug_bus_reg_scout, width: 32
  wire :debug_mux_reg_scin, width: 11
  wire :debug_mux_reg_scout, width: 11
  wire :event_bus_reg_scin, width: 4
  wire :event_bus_reg_scout, width: 4
  wire :event_count_reg_scin, width: 3
  wire :event_count_reg_scout, width: 3
  wire :spr_msr_gs_reg_scin
  wire :spr_msr_gs_reg_scout
  wire :spr_msr_pr_reg_scin
  wire :spr_msr_pr_reg_scout
  wire :event_mux_ctrls_reg_scin, width: 40
  wire :event_mux_ctrls_reg_scout, width: 40
  wire :core_trace_ctrls_reg_scin, width: 4
  wire :core_trace_ctrls_reg_scout, width: 4
  wire :event_bus_in_7_0, width: 8
  wire :event_bus_in_15_8, width: 8
  wire :event_bus_in_23_16, width: 8
  wire :event_bus_in_31_24, width: 8

  instance :perv_3to2_reg, TriPlat39
  port :vdd => [:perv_3to2_reg, :vd]
  port :gnd => [:perv_3to2_reg, :gd]
  port :clk => [:perv_3to2_reg, :clk]
  port :rst => [:perv_3to2_reg, :rst]
  port :rp_rv_ccflush_dc => [:perv_3to2_reg, :flush]
  port :perv_3to2_reg_din => [:perv_3to2_reg, :din]
  port [:perv_3to2_reg, :q] => :perv_3to2_reg_q

  instance :perv_2to1_reg, TriPlat39
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :rp_rv_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat12
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :rp_rv_ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbor, TriLcbor
  port :prv_clkoff_dc_b => [:perv_lcbor, :clkoff_b]
  port :func_sl_thold_0 => [:perv_lcbor, :thold]
  port :sg_0 => [:perv_lcbor, :sg]
  port :prv_act_dis => [:perv_lcbor, :act_dis]
  port [:perv_lcbor, :force_t] => :force_t
  port [:perv_lcbor, :thold_b] => :func_sl_thold_0_b

  instance :perv_lcbctrl0, TriLcbcntlMac
  port :vdd => [:perv_lcbctrl0, :vdd]
  port :gnd => [:perv_lcbctrl0, :gnd]
  port :sg_0 => [:perv_lcbctrl0, :sg]
  port :clk => [:perv_lcbctrl0, :clk]
  port :rst => [:perv_lcbctrl0, :rst]
  port :gptr_scan_in => [:perv_lcbctrl0, :scan_in]
  port :an_ac_scan_diag_dc => [:perv_lcbctrl0, :scan_diag_dc]
  port :gptr_sl_thold_0 => [:perv_lcbctrl0, :thold]
  port [:perv_lcbctrl0, :clkoff_dc_b] => :prv_clkoff_dc_b
  port [:perv_lcbctrl0, :delay_lclkr_dc] => :perv_lcbctrl0_delay_lclkr_dc
  port [:perv_lcbctrl0, :act_dis_dc] => :act0_dis_dc
  port [:perv_lcbctrl0, :d_mode_dc] => :d0_mode_dc
  port [:perv_lcbctrl0, :mpw1_dc_b] => :perv_lcbctrl0_mpw1_dc_b
  port [:perv_lcbctrl0, :mpw2_dc_b] => :prv_mpw2_dc_b
  port [:perv_lcbctrl0, :scan_out] => :gptr_sio

  instance :perv_lcbctrl1, TriLcbcntlMac
  port :vdd => [:perv_lcbctrl1, :vdd]
  port :gnd => [:perv_lcbctrl1, :gnd]
  port :sg_0 => [:perv_lcbctrl1, :sg]
  port :clk => [:perv_lcbctrl1, :clk]
  port :rst => [:perv_lcbctrl1, :rst]
  port :gptr_sio => [:perv_lcbctrl1, :scan_in]
  port :an_ac_scan_diag_dc => [:perv_lcbctrl1, :scan_diag_dc]
  port :gptr_sl_thold_0 => [:perv_lcbctrl1, :thold]
  port [:perv_lcbctrl1, :clkoff_dc_b] => :clkoff1_dc_b
  port [:perv_lcbctrl1, :delay_lclkr_dc] => :perv_lcbctrl1_delay_lclkr_dc
  port [:perv_lcbctrl1, :act_dis_dc] => :act1_dis_dc
  port [:perv_lcbctrl1, :d_mode_dc] => :d1_mode_dc
  port [:perv_lcbctrl1, :mpw1_dc_b] => :perv_lcbctrl1_mpw1_dc_b
  port [:perv_lcbctrl1, :mpw2_dc_b] => :nc_mpw2_dc_b
  port [:perv_lcbctrl1, :scan_out] => :gptr_scan_out

  instance :event_mux0, TriEventMux1t
  port :vdd => [:event_mux0, :vd]
  port :gnd => [:event_mux0, :gd]
  port :event_mux0_select_bits => [:event_mux0, :select_bits]
  port :event_mux0_unit_events_in => [:event_mux0, :unit_events_in]
  port :rv_event_bus_in => [:event_mux0, :event_bus_in]
  port [:event_mux0, :event_bus_out] => :event_mux0_event_bus_out

  instance :dbg_mux, TriDebugMux4
  port :debug_mux_ctrls => [:dbg_mux, :select_bits]
  port :dbg_group0 => [:dbg_mux, :dbg_group0]
  port :dbg_group1 => [:dbg_mux, :dbg_group1]
  port :dbg_group2 => [:dbg_mux, :dbg_group2]
  port :dbg_group3 => [:dbg_mux, :dbg_group3]
  port :debug_bus_in => [:dbg_mux, :trace_data_in]
  port [:dbg_mux, :trace_data_out] => :debug_bus_mux
  port :coretrace_ctrls_in => [:dbg_mux, :coretrace_ctrls_in]
  port [:dbg_mux, :coretrace_ctrls_out] => :coretrace_ctrls_mux

  instance :debug_bus_reg, TriRlmregP26
  port :vdd => [:debug_bus_reg, :vd]
  port :gnd => [:debug_bus_reg, :gd]
  port :clk => [:debug_bus_reg, :clk]
  port :rst => [:debug_bus_reg, :rst]
  port :trc_act => [:debug_bus_reg, :act]
  port :force_t => [:debug_bus_reg, :force_t]
  port :func_sl_thold_0_b => [:debug_bus_reg, :thold_b]
  port :d_mode => [:debug_bus_reg, :d_mode]
  port :sg_0 => [:debug_bus_reg, :sg]
  port :delay_lclkr => [:debug_bus_reg, :delay_lclkr]
  port :mpw1_b => [:debug_bus_reg, :mpw1_b]
  port :mpw2_b => [:debug_bus_reg, :mpw2_b]
  port :debug_bus_reg_scin => [:debug_bus_reg, :scin]
  port :debug_bus_mux => [:debug_bus_reg, :din]
  port [:debug_bus_reg, :scout] => :debug_bus_reg_scout
  port [:debug_bus_reg, :dout] => :debug_bus_out

  instance :debug_mux_reg, TriRlmregP25
  port :vdd => [:debug_mux_reg, :vd]
  port :gnd => [:debug_mux_reg, :gd]
  port :clk => [:debug_mux_reg, :clk]
  port :rst => [:debug_mux_reg, :rst]
  port :trc_act => [:debug_mux_reg, :act]
  port :force_t => [:debug_mux_reg, :force_t]
  port :func_sl_thold_0_b => [:debug_mux_reg, :thold_b]
  port :d_mode => [:debug_mux_reg, :d_mode]
  port :sg_0 => [:debug_mux_reg, :sg]
  port :delay_lclkr => [:debug_mux_reg, :delay_lclkr]
  port :mpw1_b => [:debug_mux_reg, :mpw1_b]
  port :mpw2_b => [:debug_mux_reg, :mpw2_b]
  port :debug_mux_reg_scin => [:debug_mux_reg, :scin]
  port :pc_rv_debug_mux_ctrls => [:debug_mux_reg, :din]
  port [:debug_mux_reg, :scout] => :debug_mux_reg_scout
  port [:debug_mux_reg, :dout] => :debug_mux_ctrls

  instance :event_bus_reg, TriRlmregP14
  port :vdd => [:event_bus_reg, :vd]
  port :gnd => [:event_bus_reg, :gd]
  port :clk => [:event_bus_reg, :clk]
  port :rst => [:event_bus_reg, :rst]
  port :evt_act => [:event_bus_reg, :act]
  port :force_t => [:event_bus_reg, :force_t]
  port :func_sl_thold_0_b => [:event_bus_reg, :thold_b]
  port :d_mode => [:event_bus_reg, :d_mode]
  port :sg_0 => [:event_bus_reg, :sg]
  port :delay_lclkr => [:event_bus_reg, :delay_lclkr]
  port :mpw1_b => [:event_bus_reg, :mpw1_b]
  port :mpw2_b => [:event_bus_reg, :mpw2_b]
  port :event_bus_reg_scin => [:event_bus_reg, :scin]
  port :event_bus_d => [:event_bus_reg, :din]
  port [:event_bus_reg, :scout] => :event_bus_reg_scout
  port [:event_bus_reg, :dout] => :event_bus_q

  instance :event_count_reg, TriRlmregP22
  port :vdd => [:event_count_reg, :vd]
  port :gnd => [:event_count_reg, :gd]
  port :clk => [:event_count_reg, :clk]
  port :rst => [:event_count_reg, :rst]
  port :evt_act => [:event_count_reg, :act]
  port :force_t => [:event_count_reg, :force_t]
  port :func_sl_thold_0_b => [:event_count_reg, :thold_b]
  port :d_mode => [:event_count_reg, :d_mode]
  port :sg_0 => [:event_count_reg, :sg]
  port :delay_lclkr => [:event_count_reg, :delay_lclkr]
  port :mpw1_b => [:event_count_reg, :mpw1_b]
  port :mpw2_b => [:event_count_reg, :mpw2_b]
  port :event_count_reg_scin => [:event_count_reg, :scin]
  port :pc_rv_event_count_mode => [:event_count_reg, :din]
  port [:event_count_reg, :scout] => :event_count_reg_scout
  port [:event_count_reg, :dout] => :event_count_mode

  instance :spr_msr_gs_reg, TriRlmregP29
  port :vdd => [:spr_msr_gs_reg, :vd]
  port :gnd => [:spr_msr_gs_reg, :gd]
  port :clk => [:spr_msr_gs_reg, :clk]
  port :rst => [:spr_msr_gs_reg, :rst]
  port :evt_act => [:spr_msr_gs_reg, :act]
  port :force_t => [:spr_msr_gs_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_msr_gs_reg, :thold_b]
  port :d_mode => [:spr_msr_gs_reg, :d_mode]
  port :sg_0 => [:spr_msr_gs_reg, :sg]
  port :delay_lclkr => [:spr_msr_gs_reg, :delay_lclkr]
  port :mpw1_b => [:spr_msr_gs_reg, :mpw1_b]
  port :mpw2_b => [:spr_msr_gs_reg, :mpw2_b]
  port :spr_msr_gs_reg_scin => [:spr_msr_gs_reg, :scin]
  port :spr_msr_gs => [:spr_msr_gs_reg, :din]
  port [:spr_msr_gs_reg, :scout] => :spr_msr_gs_reg_scout
  port [:spr_msr_gs_reg, :dout] => :spr_msr_gs_q

  instance :spr_msr_pr_reg, TriRlmregP29
  port :vdd => [:spr_msr_pr_reg, :vd]
  port :gnd => [:spr_msr_pr_reg, :gd]
  port :clk => [:spr_msr_pr_reg, :clk]
  port :rst => [:spr_msr_pr_reg, :rst]
  port :evt_act => [:spr_msr_pr_reg, :act]
  port :force_t => [:spr_msr_pr_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_msr_pr_reg, :thold_b]
  port :d_mode => [:spr_msr_pr_reg, :d_mode]
  port :sg_0 => [:spr_msr_pr_reg, :sg]
  port :delay_lclkr => [:spr_msr_pr_reg, :delay_lclkr]
  port :mpw1_b => [:spr_msr_pr_reg, :mpw1_b]
  port :mpw2_b => [:spr_msr_pr_reg, :mpw2_b]
  port :spr_msr_pr_reg_scin => [:spr_msr_pr_reg, :scin]
  port :spr_msr_pr => [:spr_msr_pr_reg, :din]
  port [:spr_msr_pr_reg, :scout] => :spr_msr_pr_reg_scout
  port [:spr_msr_pr_reg, :dout] => :spr_msr_pr_q

  instance :event_mux_ctrls_reg, TriRlmregP40
  port :vdd => [:event_mux_ctrls_reg, :vd]
  port :gnd => [:event_mux_ctrls_reg, :gd]
  port :clk => [:event_mux_ctrls_reg, :clk]
  port :rst => [:event_mux_ctrls_reg, :rst]
  port :evt_act => [:event_mux_ctrls_reg, :act]
  port :force_t => [:event_mux_ctrls_reg, :force_t]
  port :func_sl_thold_0_b => [:event_mux_ctrls_reg, :thold_b]
  port :d_mode => [:event_mux_ctrls_reg, :d_mode]
  port :sg_0 => [:event_mux_ctrls_reg, :sg]
  port :delay_lclkr => [:event_mux_ctrls_reg, :delay_lclkr]
  port :mpw1_b => [:event_mux_ctrls_reg, :mpw1_b]
  port :mpw2_b => [:event_mux_ctrls_reg, :mpw2_b]
  port :event_mux_ctrls_reg_scin => [:event_mux_ctrls_reg, :scin]
  port :pc_rv_event_mux_ctrls => [:event_mux_ctrls_reg, :din]
  port [:event_mux_ctrls_reg, :scout] => :event_mux_ctrls_reg_scout
  port [:event_mux_ctrls_reg, :dout] => :event_mux_ctrls

  instance :core_trace_ctrls_reg, TriRlmregP14
  port :vdd => [:core_trace_ctrls_reg, :vd]
  port :gnd => [:core_trace_ctrls_reg, :gd]
  port :clk => [:core_trace_ctrls_reg, :clk]
  port :rst => [:core_trace_ctrls_reg, :rst]
  port :trc_act => [:core_trace_ctrls_reg, :act]
  port :force_t => [:core_trace_ctrls_reg, :force_t]
  port :func_sl_thold_0_b => [:core_trace_ctrls_reg, :thold_b]
  port :d_mode => [:core_trace_ctrls_reg, :d_mode]
  port :sg_0 => [:core_trace_ctrls_reg, :sg]
  port :delay_lclkr => [:core_trace_ctrls_reg, :delay_lclkr]
  port :mpw1_b => [:core_trace_ctrls_reg, :mpw1_b]
  port :mpw2_b => [:core_trace_ctrls_reg, :mpw2_b]
  port :core_trace_ctrls_reg_scin => [:core_trace_ctrls_reg, :scin]
  port :coretrace_ctrls_mux => [:core_trace_ctrls_reg, :din]
  port [:core_trace_ctrls_reg, :scout] => :core_trace_ctrls_reg_scout
  port [:core_trace_ctrls_reg, :dout] => :coretrace_ctrls_out

  behavior do
    unused <= an_ac_scan_dis_dc_b
    func_sl_thold_1 <= func_sl_thold_1_int
    sg_1 <= sg_1_int
    delay_lclkr_dc <= prv_delay_lclkr_dc
    mpw1_dc_b <= prv_mpw1_dc_b
    mpw2_dc_b <= prv_mpw2_dc_b
    prv_act_dis <= lit(0, width: 1)
    act_dis <= prv_act_dis
    clkoff_dc_b <= prv_clkoff_dc_b
    _event_en_1 = ((spr_msr_pr_q & event_count_mode[2].replicate(1)) | (((~spr_msr_pr_q) & spr_msr_gs_q) & event_count_mode[1].replicate(1)))
    event_en <= (_event_en_1 | (((~spr_msr_pr_q) & (~spr_msr_gs_q)) & event_count_mode[0].replicate(1)))
    rv_event_bus_out <= event_bus_q
    dbg_group0 <= fx0_rvs_dbg_bus
    dbg_group1 <= fx1_rvs_dbg_bus
    dbg_group2 <= lq_rvs_dbg_bus
    dbg_group3 <= axu0_rvs_dbg_bus
    trc_act <= pc_rv_trace_bus_enable
    evt_act <= pc_rv_event_bus_enable
    delay_lclkr <= perv_lcbctrl0_delay_lclkr_dc[4]
    mpw1_b <= perv_lcbctrl0_mpw1_dc_b[4]
    mpw2_b <= prv_mpw2_dc_b
    _siv_2 = cat(
      debug_bus_reg_scout[30..0], debug_mux_reg_scout, event_bus_reg_scout, event_count_reg_scout,
      spr_msr_gs_reg_scout, spr_msr_pr_reg_scout, event_mux_ctrls_reg_scout,
      core_trace_ctrls_reg_scout
    )
    siv <= cat(_siv_2, scan_in)
    scan_out <= debug_bus_reg_scout[31]
    perv_3to2_reg_din <= cat(rp_rv_func_sl_thold_3, rp_rv_gptr_sl_thold_3, rp_rv_sg_3, rp_rv_fce_3)
    fce_2 <= perv_3to2_reg_q[0]
    sg_2 <= perv_3to2_reg_q[1]
    gptr_sl_thold_2 <= perv_3to2_reg_q[2]
    func_sl_thold_2 <= perv_3to2_reg_q[3]
    perv_2to1_reg_din <= cat(func_sl_thold_2, gptr_sl_thold_2, sg_2, fce_2)
    fce_1 <= perv_2to1_reg_q[0]
    sg_1_int <= perv_2to1_reg_q[1]
    gptr_sl_thold_1 <= perv_2to1_reg_q[2]
    func_sl_thold_1_int <= perv_2to1_reg_q[3]
    perv_1to0_reg_din <= cat(gptr_sl_thold_1, func_sl_thold_1_int, sg_1_int)
    sg_0 <= perv_1to0_reg_q[0]
    func_sl_thold_0 <= perv_1to0_reg_q[1]
    gptr_sl_thold_0 <= perv_1to0_reg_q[2]
    event_mux0_select_bits <= event_mux_ctrls[39..20]
    event_mux0_unit_events_in <= cat(
      (fx0_rvs_perf_bus[6..0] & event_en.replicate(7)), event_bus_in_23_16, event_bus_in_15_8,
      event_bus_in_7_0
    )
    event_bus_d <= event_mux0_event_bus_out
    debug_bus_reg_scin <= cat(debug_bus_reg_scout[30..0], debug_mux_reg_scout[10])
    debug_mux_reg_scin <= cat(debug_mux_reg_scout[9..0], event_bus_reg_scout[3])
    event_bus_reg_scin <= cat(event_bus_reg_scout[2..0], event_count_reg_scout[2])
    event_count_reg_scin <= cat(event_count_reg_scout[1..0], spr_msr_gs_reg_scout)
    spr_msr_gs_reg_scin <= spr_msr_pr_reg_scout
    spr_msr_pr_reg_scin <= event_mux_ctrls_reg_scout[39]
    event_mux_ctrls_reg_scin <= cat(event_mux_ctrls_reg_scout[38..0], core_trace_ctrls_reg_scout[3])
    core_trace_ctrls_reg_scin <= cat(core_trace_ctrls_reg_scout[2..0], scan_in)
    event_bus_in_7_0 <= (axu0_rvs_perf_bus & event_en.replicate(8))
    event_bus_in_15_8 <= (lq_rvs_perf_bus & event_en.replicate(8))
    event_bus_in_23_16 <= (fx1_rvs_perf_bus & event_en.replicate(8))
    event_bus_in_31_24 <= (fx0_rvs_perf_bus & event_en.replicate(8))
    event_bus_in <= cat(event_bus_in_31_24, event_bus_in_23_16, event_bus_in_15_8, event_bus_in_7_0)
    prv_delay_lclkr_dc <= cat(perv_lcbctrl0_delay_lclkr_dc, perv_lcbctrl1_delay_lclkr_dc)
    prv_mpw1_dc_b <= cat(perv_lcbctrl0_mpw1_dc_b, perv_lcbctrl1_mpw1_dc_b)
    sov <= cat(
      debug_bus_reg_scout, debug_mux_reg_scout, event_bus_reg_scout, event_count_reg_scout,
      spr_msr_gs_reg_scout, spr_msr_pr_reg_scout, event_mux_ctrls_reg_scout,
      core_trace_ctrls_reg_scout
    )
  end
end
