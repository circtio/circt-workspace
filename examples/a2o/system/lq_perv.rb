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
# //  Description:  XU Pervasive
# //
# //*****************************************************************************

# dev/verilog/work/lq_perv.v:37 (fixed configuration)
class LqPerv < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_perv"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :pc_lq_trace_bus_enable
  input :pc_lq_debug_mux1_ctrls, width: 11
  input :pc_lq_debug_mux2_ctrls, width: 11
  input :pc_lq_instr_trace_mode
  input :pc_lq_instr_trace_tid
  input :debug_bus_in, width: 32
  input :coretrace_ctrls_in, width: 4
  input :lq_debug_bus0, width: 32
  output :debug_bus_out, width: 32
  output :coretrace_ctrls_out, width: 4
  input :pc_lq_event_bus_enable
  input :pc_lq_event_count_mode, width: 3
  input :ctl_perv_spr_lesr1, width: 24
  input :ctl_perv_spr_lesr2, width: 24
  input :ctl_perv_ex6_perf_events, width: 19
  input :ctl_perv_stq4_perf_events, width: 7
  input :ctl_perv_dir_perf_events, width: 5
  input :lsq_perv_ex7_events
  input :lsq_perv_ldq_events, width: 6
  input :lsq_perv_stq_events, width: 6
  input :lsq_perv_odq_events, width: 5
  input :xu_lq_spr_msr_pr
  input :xu_lq_spr_msr_gs
  input :event_bus_in, width: 4
  output :event_bus_out, width: 4
  input :pc_lq_sg_3
  input :pc_lq_func_sl_thold_3
  input :pc_lq_func_slp_sl_thold_3
  input :pc_lq_func_nsl_thold_3
  input :pc_lq_func_slp_nsl_thold_3
  input :pc_lq_gptr_sl_thold_3
  input :pc_lq_abst_sl_thold_3
  input :pc_lq_abst_slp_sl_thold_3
  input :pc_lq_time_sl_thold_3
  input :pc_lq_repr_sl_thold_3
  input :pc_lq_bolt_sl_thold_3
  input :pc_lq_cfg_slp_sl_thold_3
  input :pc_lq_regf_slp_sl_thold_3
  input :pc_lq_cfg_sl_thold_3
  input :pc_lq_ary_nsl_thold_3
  input :pc_lq_ary_slp_nsl_thold_3
  input :pc_lq_fce_3
  input :pc_lq_ccflush_dc
  input :pc_lq_bo_enable_3
  input :an_ac_scan_diag_dc
  output :bo_enable_2
  output :sg_2
  output :fce_2
  output :func_sl_thold_2
  output :func_slp_sl_thold_2
  output :func_nsl_thold_2
  output :func_slp_nsl_thold_2
  output :abst_sl_thold_2
  output :abst_slp_sl_thold_2
  output :time_sl_thold_2
  output :repr_sl_thold_2
  output :bolt_sl_thold_2
  output :cfg_slp_sl_thold_2
  output :regf_slp_sl_thold_2
  output :ary_nsl_thold_2
  output :ary_slp_nsl_thold_2
  output :cfg_sl_thold_2
  output :clkoff_dc_b
  output :d_mode_dc
  output :delay_lclkr_dc, width: 10
  output :mpw1_dc_b, width: 10
  output :mpw2_dc_b
  output :g6t_clkoff_dc_b
  output :g6t_d_mode_dc
  output :g6t_delay_lclkr_dc, width: 5
  output :g6t_mpw1_dc_b, width: 5
  output :g6t_mpw2_dc_b
  output :g8t_clkoff_dc_b
  output :g8t_d_mode_dc
  output :g8t_delay_lclkr_dc, width: 5
  output :g8t_mpw1_dc_b, width: 5
  output :g8t_mpw2_dc_b
  output :cam_clkoff_dc_b
  output :cam_d_mode_dc
  output :cam_delay_lclkr_dc, width: 5
  output :cam_act_dis_dc
  output :cam_mpw1_dc_b, width: 5
  output :cam_mpw2_dc_b
  input :gptr_scan_in
  output :gptr_scan_out
  input :func_scan_in
  output :func_scan_out

  wire :gptr_siv, width: 5
  wire :gptr_sov, width: 5
  wire :perv_sg_2
  wire :gptr_sl_thold_2
  wire :gptr_sl_thold_1
  wire :sg_1
  wire :gptr_sl_thold_0
  wire :sg_0
  wire :g6t_clkoff_dc_b_int
  wire :g6t_d_mode_dc_int
  wire :g6t_delay_lclkr_dc_int, width: 5
  wire :g6t_act_dis_dc_int
  wire :g6t_mpw1_dc_b_int, width: 5
  wire :g6t_mpw2_dc_b_int
  wire :g8t_clkoff_dc_b_int
  wire :g8t_d_mode_dc_int
  wire :g8t_delay_lclkr_dc_int, width: 5
  wire :g8t_act_dis_dc_int
  wire :g8t_mpw1_dc_b_int, width: 5
  wire :g8t_mpw2_dc_b_int
  wire :cam_clkoff_dc_b_int
  wire :cam_d_mode_dc_int
  wire :cam_delay_lclkr_dc_int, width: 5
  wire :cam_act_dis_ac_int
  wire :cam_mpw1_dc_b_int, width: 5
  wire :cam_mpw2_dc_b_int
  wire :func_slp_sl_thold_2_int
  wire :func_slp_sl_thold_1
  wire :func_slp_sl_thold_0
  wire :func_slp_sl_thold_0_b
  wire :func_slp_sl_force
  wire :clkoff_dc_b_int, width: 2
  wire :d_mode_dc_int, width: 2
  wire :act_dis_dc_int, width: 2
  wire :delay_lclkr_dc_int, width: 10
  wire :mpw1_dc_b_int, width: 10
  wire :mpw2_dc_b_int, width: 2
  wire :pc_lq_trace_bus_enable_q
  wire :pc_lq_debug_mux1_ctrls_q, width: 11
  wire :pc_lq_debug_mux2_ctrls_q, width: 11
  wire :pc_lq_instr_trace_mode_q
  wire :pc_lq_instr_trace_tid_q
  wire :pc_lq_event_bus_enable_q
  wire :pc_lq_event_count_mode_q, width: 3
  wire :lq_dbg_data_mux1, width: 1024
  wire :lq_dbg_data_mux2, width: 1024
  wire :lq_mux1_debug_data_in, width: 32
  wire :lq_mux1_coretrace_in, width: 4
  wire :lq_mux1_debug_data_out_d, width: 32
  wire :lq_mux1_debug_data_out_q, width: 32
  wire :lq_mux1_coretrace_out_d, width: 4
  wire :lq_mux1_coretrace_out_q, width: 4
  wire :lq_mux2_debug_data_in, width: 32
  wire :lq_mux2_coretrace_in, width: 4
  wire :lq_mux2_debug_data_out_d, width: 32
  wire :lq_mux2_debug_data_out_q, width: 32
  wire :lq_mux2_coretrace_out_d, width: 4
  wire :lq_mux2_coretrace_out_q, width: 4
  wire :spr_msr_gs_d
  wire :spr_msr_gs_q
  wire :spr_msr_pr_d
  wire :spr_msr_pr_q
  wire :perf_event_mux_ctrl, width: 48
  wire :perf_event_en_d
  wire :perf_event_en_q
  wire :perf_event_data_d, width: 4
  wire :perf_event_data_q, width: 4
  wire :ex6_perf_events, width: 18
  wire :stq4_perf_events, width: 6
  wire :odq_perf_events, width: 4
  wire :dir_perf_events, width: 5
  wire :stq_perf_events, width: 6
  wire :ldq_perf_events, width: 6
  wire :lq_perf_events, width: 63
  wire :lq_events_en, width: 63
  wire :tiup
  wire :tidn
  wire :siv, width: 108
  wire :sov, width: 108
  wire :unused
  wire :dbgMux1_dbg_group0, width: 32
  wire :dbgMux1_dbg_group1, width: 32
  wire :dbgMux1_dbg_group2, width: 32
  wire :dbgMux1_dbg_group3, width: 32
  wire :dbgMux1_dbg_group4, width: 32
  wire :dbgMux1_dbg_group5, width: 32
  wire :dbgMux1_dbg_group6, width: 32
  wire :dbgMux1_dbg_group7, width: 32
  wire :dbgMux1_dbg_group8, width: 32
  wire :dbgMux1_dbg_group9, width: 32
  wire :dbgMux1_dbg_group10, width: 32
  wire :dbgMux1_dbg_group11, width: 32
  wire :dbgMux1_dbg_group12, width: 32
  wire :dbgMux1_dbg_group13, width: 32
  wire :dbgMux1_dbg_group14, width: 32
  wire :dbgMux1_dbg_group15, width: 32
  wire :dbgMux1_dbg_group16, width: 32
  wire :dbgMux1_dbg_group17, width: 32
  wire :dbgMux1_dbg_group18, width: 32
  wire :dbgMux1_dbg_group19, width: 32
  wire :dbgMux1_dbg_group20, width: 32
  wire :dbgMux1_dbg_group21, width: 32
  wire :dbgMux1_dbg_group22, width: 32
  wire :dbgMux1_dbg_group23, width: 32
  wire :dbgMux1_dbg_group24, width: 32
  wire :dbgMux1_dbg_group25, width: 32
  wire :dbgMux1_dbg_group26, width: 32
  wire :dbgMux1_dbg_group27, width: 32
  wire :dbgMux1_dbg_group28, width: 32
  wire :dbgMux1_dbg_group29, width: 32
  wire :dbgMux1_dbg_group30, width: 32
  wire :dbgMux1_dbg_group31, width: 32
  wire :dbgmux2_dbg_group0, width: 32
  wire :dbgmux2_dbg_group1, width: 32
  wire :dbgmux2_dbg_group2, width: 32
  wire :dbgmux2_dbg_group3, width: 32
  wire :dbgmux2_dbg_group4, width: 32
  wire :dbgmux2_dbg_group5, width: 32
  wire :dbgmux2_dbg_group6, width: 32
  wire :dbgmux2_dbg_group7, width: 32
  wire :dbgmux2_dbg_group8, width: 32
  wire :dbgmux2_dbg_group9, width: 32
  wire :dbgmux2_dbg_group10, width: 32
  wire :dbgmux2_dbg_group11, width: 32
  wire :dbgmux2_dbg_group12, width: 32
  wire :dbgmux2_dbg_group13, width: 32
  wire :dbgmux2_dbg_group14, width: 32
  wire :dbgmux2_dbg_group15, width: 32
  wire :dbgmux2_dbg_group16, width: 32
  wire :dbgmux2_dbg_group17, width: 32
  wire :dbgmux2_dbg_group18, width: 32
  wire :dbgmux2_dbg_group19, width: 32
  wire :dbgmux2_dbg_group20, width: 32
  wire :dbgmux2_dbg_group21, width: 32
  wire :dbgmux2_dbg_group22, width: 32
  wire :dbgmux2_dbg_group23, width: 32
  wire :dbgmux2_dbg_group24, width: 32
  wire :dbgmux2_dbg_group25, width: 32
  wire :dbgmux2_dbg_group26, width: 32
  wire :dbgmux2_dbg_group27, width: 32
  wire :dbgmux2_dbg_group28, width: 32
  wire :dbgmux2_dbg_group29, width: 32
  wire :dbgmux2_dbg_group30, width: 32
  wire :dbgmux2_dbg_group31, width: 32
  wire :TidPerf_TidPerf_0_perfMux_select_bits, width: 24
  wire :TidPerf_TidPerf_0_perfMux_event_bus_out, width: 4
  wire :perv_3to2_reg_din, width: 18
  wire :perv_3to2_reg_q, width: 18
  wire :perv_2to1_reg_din, width: 3
  wire :perv_2to1_reg_q, width: 3
  wire :perv_1to0_reg_din, width: 3
  wire :perv_1to0_reg_q, width: 3
  wire :perv_lcbor_func_slp_sl_clkoff_b
  wire :perv_lcbctrl_0_scan_in
  wire :perv_lcbctrl_0_clkoff_dc_b
  wire :perv_lcbctrl_0_delay_lclkr_dc, width: 5
  wire :perv_lcbctrl_0_act_dis_dc
  wire :perv_lcbctrl_0_d_mode_dc
  wire :perv_lcbctrl_0_mpw1_dc_b, width: 5
  wire :perv_lcbctrl_0_mpw2_dc_b
  wire :perv_lcbctrl_0_scan_out
  wire :perv_lcbctrl_1_scan_in
  wire :perv_lcbctrl_1_clkoff_dc_b
  wire :perv_lcbctrl_1_delay_lclkr_dc, width: 5
  wire :perv_lcbctrl_1_act_dis_dc
  wire :perv_lcbctrl_1_d_mode_dc
  wire :perv_lcbctrl_1_mpw1_dc_b, width: 5
  wire :perv_lcbctrl_1_mpw2_dc_b
  wire :perv_lcbctrl_1_scan_out
  wire :perv_lcbctrl_g6t_0_scan_in
  wire :perv_lcbctrl_g6t_0_delay_lclkr_dc, width: 5
  wire :perv_lcbctrl_g6t_0_mpw1_dc_b, width: 5
  wire :perv_lcbctrl_g6t_0_scan_out
  wire :perv_lcbctrl_g8t_0_scan_in
  wire :perv_lcbctrl_g8t_0_delay_lclkr_dc, width: 5
  wire :perv_lcbctrl_g8t_0_mpw1_dc_b, width: 5
  wire :perv_lcbctrl_g8t_0_scan_out
  wire :perv_lcbctrl_cam_0_scan_in
  wire :perv_lcbctrl_cam_0_delay_lclkr_dc, width: 5
  wire :perv_lcbctrl_cam_0_mpw1_dc_b, width: 5
  wire :perv_lcbctrl_cam_0_scan_out
  wire :pc_lq_trace_bus_enable_reg_d_mode
  wire :pc_lq_trace_bus_enable_reg_delay_lclkr
  wire :pc_lq_trace_bus_enable_reg_mpw1_b
  wire :pc_lq_trace_bus_enable_reg_mpw2_b
  wire :pc_lq_trace_bus_enable_reg_scin
  wire :pc_lq_trace_bus_enable_reg_scout
  wire :pc_lq_debug_mux1_ctrls_reg_d_mode
  wire :pc_lq_debug_mux1_ctrls_reg_delay_lclkr
  wire :pc_lq_debug_mux1_ctrls_reg_mpw1_b
  wire :pc_lq_debug_mux1_ctrls_reg_mpw2_b
  wire :pc_lq_debug_mux1_ctrls_reg_scin, width: 11
  wire :pc_lq_debug_mux1_ctrls_reg_scout, width: 11
  wire :pc_lq_debug_mux2_ctrls_reg_d_mode
  wire :pc_lq_debug_mux2_ctrls_reg_delay_lclkr
  wire :pc_lq_debug_mux2_ctrls_reg_mpw1_b
  wire :pc_lq_debug_mux2_ctrls_reg_mpw2_b
  wire :pc_lq_debug_mux2_ctrls_reg_scin, width: 11
  wire :pc_lq_debug_mux2_ctrls_reg_scout, width: 11
  wire :pc_lq_instr_trace_mode_reg_d_mode
  wire :pc_lq_instr_trace_mode_reg_delay_lclkr
  wire :pc_lq_instr_trace_mode_reg_mpw1_b
  wire :pc_lq_instr_trace_mode_reg_mpw2_b
  wire :pc_lq_instr_trace_mode_reg_scin
  wire :pc_lq_instr_trace_mode_reg_scout
  wire :pc_lq_instr_trace_tid_reg_d_mode
  wire :pc_lq_instr_trace_tid_reg_delay_lclkr
  wire :pc_lq_instr_trace_tid_reg_mpw1_b
  wire :pc_lq_instr_trace_tid_reg_mpw2_b
  wire :pc_lq_instr_trace_tid_reg_scin
  wire :pc_lq_instr_trace_tid_reg_scout
  wire :lq_mux1_debug_data_out_reg_d_mode
  wire :lq_mux1_debug_data_out_reg_delay_lclkr
  wire :lq_mux1_debug_data_out_reg_mpw1_b
  wire :lq_mux1_debug_data_out_reg_mpw2_b
  wire :lq_mux1_debug_data_out_reg_scin, width: 32
  wire :lq_mux1_debug_data_out_reg_scout, width: 32
  wire :lq_mux1_coretrace_out_reg_d_mode
  wire :lq_mux1_coretrace_out_reg_delay_lclkr
  wire :lq_mux1_coretrace_out_reg_mpw1_b
  wire :lq_mux1_coretrace_out_reg_mpw2_b
  wire :lq_mux1_coretrace_out_reg_scin, width: 4
  wire :lq_mux1_coretrace_out_reg_scout, width: 4
  wire :lq_mux2_debug_data_out_reg_d_mode
  wire :lq_mux2_debug_data_out_reg_delay_lclkr
  wire :lq_mux2_debug_data_out_reg_mpw1_b
  wire :lq_mux2_debug_data_out_reg_mpw2_b
  wire :lq_mux2_debug_data_out_reg_scin, width: 32
  wire :lq_mux2_debug_data_out_reg_scout, width: 32
  wire :lq_mux2_coretrace_out_reg_d_mode
  wire :lq_mux2_coretrace_out_reg_delay_lclkr
  wire :lq_mux2_coretrace_out_reg_mpw1_b
  wire :lq_mux2_coretrace_out_reg_mpw2_b
  wire :lq_mux2_coretrace_out_reg_scin, width: 4
  wire :lq_mux2_coretrace_out_reg_scout, width: 4
  wire :spr_msr_gs_reg_d_mode
  wire :spr_msr_gs_reg_delay_lclkr
  wire :spr_msr_gs_reg_mpw1_b
  wire :spr_msr_gs_reg_mpw2_b
  wire :spr_msr_gs_reg_scin
  wire :spr_msr_gs_reg_scout
  wire :spr_msr_pr_reg_d_mode
  wire :spr_msr_pr_reg_delay_lclkr
  wire :spr_msr_pr_reg_mpw1_b
  wire :spr_msr_pr_reg_mpw2_b
  wire :spr_msr_pr_reg_scin
  wire :spr_msr_pr_reg_scout
  wire :pc_lq_event_bus_enable_reg_d_mode
  wire :pc_lq_event_bus_enable_reg_delay_lclkr
  wire :pc_lq_event_bus_enable_reg_mpw1_b
  wire :pc_lq_event_bus_enable_reg_mpw2_b
  wire :pc_lq_event_bus_enable_reg_scin
  wire :pc_lq_event_bus_enable_reg_scout
  wire :perf_event_en_reg_d_mode
  wire :perf_event_en_reg_delay_lclkr
  wire :perf_event_en_reg_mpw1_b
  wire :perf_event_en_reg_mpw2_b
  wire :perf_event_en_reg_scin
  wire :perf_event_en_reg_scout
  wire :perf_event_data_reg_d_mode
  wire :perf_event_data_reg_delay_lclkr
  wire :perf_event_data_reg_mpw1_b
  wire :perf_event_data_reg_mpw2_b
  wire :perf_event_data_reg_scin, width: 4
  wire :perf_event_data_reg_scout, width: 4
  wire :pc_lq_event_count_mode_reg_d_mode
  wire :pc_lq_event_count_mode_reg_delay_lclkr
  wire :pc_lq_event_count_mode_reg_mpw1_b
  wire :pc_lq_event_count_mode_reg_mpw2_b
  wire :pc_lq_event_count_mode_reg_scin, width: 3
  wire :pc_lq_event_count_mode_reg_scout, width: 3
  wire :lq_perf_events_15_8, width: 8
  wire :lq_perf_events_23_16, width: 8
  wire :lq_perf_events_31_24, width: 8
  wire :lq_perf_events_39_32, width: 8
  wire :lq_perf_events_47_40, width: 8
  wire :lq_perf_events_55_48, width: 8
  wire :lq_perf_events_62_56, width: 7

  instance :dbgMux1, TriDebugMux32
  port :pc_lq_debug_mux1_ctrls_q => [:dbgMux1, :select_bits]
  port :dbgMux1_dbg_group0 => [:dbgMux1, :dbg_group0]
  port :dbgMux1_dbg_group1 => [:dbgMux1, :dbg_group1]
  port :dbgMux1_dbg_group2 => [:dbgMux1, :dbg_group2]
  port :dbgMux1_dbg_group3 => [:dbgMux1, :dbg_group3]
  port :dbgMux1_dbg_group4 => [:dbgMux1, :dbg_group4]
  port :dbgMux1_dbg_group5 => [:dbgMux1, :dbg_group5]
  port :dbgMux1_dbg_group6 => [:dbgMux1, :dbg_group6]
  port :dbgMux1_dbg_group7 => [:dbgMux1, :dbg_group7]
  port :dbgMux1_dbg_group8 => [:dbgMux1, :dbg_group8]
  port :dbgMux1_dbg_group9 => [:dbgMux1, :dbg_group9]
  port :dbgMux1_dbg_group10 => [:dbgMux1, :dbg_group10]
  port :dbgMux1_dbg_group11 => [:dbgMux1, :dbg_group11]
  port :dbgMux1_dbg_group12 => [:dbgMux1, :dbg_group12]
  port :dbgMux1_dbg_group13 => [:dbgMux1, :dbg_group13]
  port :dbgMux1_dbg_group14 => [:dbgMux1, :dbg_group14]
  port :dbgMux1_dbg_group15 => [:dbgMux1, :dbg_group15]
  port :dbgMux1_dbg_group16 => [:dbgMux1, :dbg_group16]
  port :dbgMux1_dbg_group17 => [:dbgMux1, :dbg_group17]
  port :dbgMux1_dbg_group18 => [:dbgMux1, :dbg_group18]
  port :dbgMux1_dbg_group19 => [:dbgMux1, :dbg_group19]
  port :dbgMux1_dbg_group20 => [:dbgMux1, :dbg_group20]
  port :dbgMux1_dbg_group21 => [:dbgMux1, :dbg_group21]
  port :dbgMux1_dbg_group22 => [:dbgMux1, :dbg_group22]
  port :dbgMux1_dbg_group23 => [:dbgMux1, :dbg_group23]
  port :dbgMux1_dbg_group24 => [:dbgMux1, :dbg_group24]
  port :dbgMux1_dbg_group25 => [:dbgMux1, :dbg_group25]
  port :dbgMux1_dbg_group26 => [:dbgMux1, :dbg_group26]
  port :dbgMux1_dbg_group27 => [:dbgMux1, :dbg_group27]
  port :dbgMux1_dbg_group28 => [:dbgMux1, :dbg_group28]
  port :dbgMux1_dbg_group29 => [:dbgMux1, :dbg_group29]
  port :dbgMux1_dbg_group30 => [:dbgMux1, :dbg_group30]
  port :dbgMux1_dbg_group31 => [:dbgMux1, :dbg_group31]
  port :lq_mux1_debug_data_in => [:dbgMux1, :trace_data_in]
  port [:dbgMux1, :trace_data_out] => :lq_mux1_debug_data_out_d
  port :lq_mux1_coretrace_in => [:dbgMux1, :coretrace_ctrls_in]
  port [:dbgMux1, :coretrace_ctrls_out] => :lq_mux1_coretrace_out_d

  instance :dbgmux2, TriDebugMux32
  port :pc_lq_debug_mux2_ctrls_q => [:dbgmux2, :select_bits]
  port :dbgmux2_dbg_group0 => [:dbgmux2, :dbg_group0]
  port :dbgmux2_dbg_group1 => [:dbgmux2, :dbg_group1]
  port :dbgmux2_dbg_group2 => [:dbgmux2, :dbg_group2]
  port :dbgmux2_dbg_group3 => [:dbgmux2, :dbg_group3]
  port :dbgmux2_dbg_group4 => [:dbgmux2, :dbg_group4]
  port :dbgmux2_dbg_group5 => [:dbgmux2, :dbg_group5]
  port :dbgmux2_dbg_group6 => [:dbgmux2, :dbg_group6]
  port :dbgmux2_dbg_group7 => [:dbgmux2, :dbg_group7]
  port :dbgmux2_dbg_group8 => [:dbgmux2, :dbg_group8]
  port :dbgmux2_dbg_group9 => [:dbgmux2, :dbg_group9]
  port :dbgmux2_dbg_group10 => [:dbgmux2, :dbg_group10]
  port :dbgmux2_dbg_group11 => [:dbgmux2, :dbg_group11]
  port :dbgmux2_dbg_group12 => [:dbgmux2, :dbg_group12]
  port :dbgmux2_dbg_group13 => [:dbgmux2, :dbg_group13]
  port :dbgmux2_dbg_group14 => [:dbgmux2, :dbg_group14]
  port :dbgmux2_dbg_group15 => [:dbgmux2, :dbg_group15]
  port :dbgmux2_dbg_group16 => [:dbgmux2, :dbg_group16]
  port :dbgmux2_dbg_group17 => [:dbgmux2, :dbg_group17]
  port :dbgmux2_dbg_group18 => [:dbgmux2, :dbg_group18]
  port :dbgmux2_dbg_group19 => [:dbgmux2, :dbg_group19]
  port :dbgmux2_dbg_group20 => [:dbgmux2, :dbg_group20]
  port :dbgmux2_dbg_group21 => [:dbgmux2, :dbg_group21]
  port :dbgmux2_dbg_group22 => [:dbgmux2, :dbg_group22]
  port :dbgmux2_dbg_group23 => [:dbgmux2, :dbg_group23]
  port :dbgmux2_dbg_group24 => [:dbgmux2, :dbg_group24]
  port :dbgmux2_dbg_group25 => [:dbgmux2, :dbg_group25]
  port :dbgmux2_dbg_group26 => [:dbgmux2, :dbg_group26]
  port :dbgmux2_dbg_group27 => [:dbgmux2, :dbg_group27]
  port :dbgmux2_dbg_group28 => [:dbgmux2, :dbg_group28]
  port :dbgmux2_dbg_group29 => [:dbgmux2, :dbg_group29]
  port :dbgmux2_dbg_group30 => [:dbgmux2, :dbg_group30]
  port :dbgmux2_dbg_group31 => [:dbgmux2, :dbg_group31]
  port :lq_mux2_debug_data_in => [:dbgmux2, :trace_data_in]
  port [:dbgmux2, :trace_data_out] => :lq_mux2_debug_data_out_d
  port :lq_mux2_coretrace_in => [:dbgmux2, :coretrace_ctrls_in]
  port [:dbgmux2, :coretrace_ctrls_out] => :lq_mux2_coretrace_out_d

  instance :TidPerf_TidPerf_0_perfMux, TriEventMux1t52
  port :vdd => [:TidPerf_TidPerf_0_perfMux, :vd]
  port :gnd => [:TidPerf_TidPerf_0_perfMux, :gd]
  port :TidPerf_TidPerf_0_perfMux_select_bits => [:TidPerf_TidPerf_0_perfMux, :select_bits]
  port :lq_events_en => [:TidPerf_TidPerf_0_perfMux, :unit_events_in]
  port :event_bus_in => [:TidPerf_TidPerf_0_perfMux, :event_bus_in]
  port [:TidPerf_TidPerf_0_perfMux, :event_bus_out] => :TidPerf_TidPerf_0_perfMux_event_bus_out

  instance :perv_3to2_reg, TriPlat53
  port :vdd => [:perv_3to2_reg, :vd]
  port :gnd => [:perv_3to2_reg, :gd]
  port :clk => [:perv_3to2_reg, :clk]
  port :rst => [:perv_3to2_reg, :rst]
  port :pc_lq_ccflush_dc => [:perv_3to2_reg, :flush]
  port :perv_3to2_reg_din => [:perv_3to2_reg, :din]
  port [:perv_3to2_reg, :q] => :perv_3to2_reg_q

  instance :perv_2to1_reg, TriPlat12
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :pc_lq_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat12
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :pc_lq_ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbor_func_slp_sl, TriLcbor
  port :perv_lcbor_func_slp_sl_clkoff_b => [:perv_lcbor_func_slp_sl, :clkoff_b]
  port :func_slp_sl_thold_0 => [:perv_lcbor_func_slp_sl, :thold]
  port :sg_0 => [:perv_lcbor_func_slp_sl, :sg]
  port :tidn => [:perv_lcbor_func_slp_sl, :act_dis]
  port [:perv_lcbor_func_slp_sl, :force_t] => :func_slp_sl_force
  port [:perv_lcbor_func_slp_sl, :thold_b] => :func_slp_sl_thold_0_b

  instance :perv_lcbctrl_0, TriLcbcntlMac
  port :vdd => [:perv_lcbctrl_0, :vdd]
  port :gnd => [:perv_lcbctrl_0, :gnd]
  port :sg_0 => [:perv_lcbctrl_0, :sg]
  port :clk => [:perv_lcbctrl_0, :clk]
  port :rst => [:perv_lcbctrl_0, :rst]
  port :perv_lcbctrl_0_scan_in => [:perv_lcbctrl_0, :scan_in]
  port :an_ac_scan_diag_dc => [:perv_lcbctrl_0, :scan_diag_dc]
  port :gptr_sl_thold_0 => [:perv_lcbctrl_0, :thold]
  port [:perv_lcbctrl_0, :clkoff_dc_b] => :perv_lcbctrl_0_clkoff_dc_b
  port [:perv_lcbctrl_0, :delay_lclkr_dc] => :perv_lcbctrl_0_delay_lclkr_dc
  port [:perv_lcbctrl_0, :act_dis_dc] => :perv_lcbctrl_0_act_dis_dc
  port [:perv_lcbctrl_0, :d_mode_dc] => :perv_lcbctrl_0_d_mode_dc
  port [:perv_lcbctrl_0, :mpw1_dc_b] => :perv_lcbctrl_0_mpw1_dc_b
  port [:perv_lcbctrl_0, :mpw2_dc_b] => :perv_lcbctrl_0_mpw2_dc_b
  port [:perv_lcbctrl_0, :scan_out] => :perv_lcbctrl_0_scan_out

  instance :perv_lcbctrl_1, TriLcbcntlMac
  port :vdd => [:perv_lcbctrl_1, :vdd]
  port :gnd => [:perv_lcbctrl_1, :gnd]
  port :sg_0 => [:perv_lcbctrl_1, :sg]
  port :clk => [:perv_lcbctrl_1, :clk]
  port :rst => [:perv_lcbctrl_1, :rst]
  port :perv_lcbctrl_1_scan_in => [:perv_lcbctrl_1, :scan_in]
  port :an_ac_scan_diag_dc => [:perv_lcbctrl_1, :scan_diag_dc]
  port :gptr_sl_thold_0 => [:perv_lcbctrl_1, :thold]
  port [:perv_lcbctrl_1, :clkoff_dc_b] => :perv_lcbctrl_1_clkoff_dc_b
  port [:perv_lcbctrl_1, :delay_lclkr_dc] => :perv_lcbctrl_1_delay_lclkr_dc
  port [:perv_lcbctrl_1, :act_dis_dc] => :perv_lcbctrl_1_act_dis_dc
  port [:perv_lcbctrl_1, :d_mode_dc] => :perv_lcbctrl_1_d_mode_dc
  port [:perv_lcbctrl_1, :mpw1_dc_b] => :perv_lcbctrl_1_mpw1_dc_b
  port [:perv_lcbctrl_1, :mpw2_dc_b] => :perv_lcbctrl_1_mpw2_dc_b
  port [:perv_lcbctrl_1, :scan_out] => :perv_lcbctrl_1_scan_out

  instance :perv_lcbctrl_g6t_0, TriLcbcntlArrayMac
  port :vdd => [:perv_lcbctrl_g6t_0, :vdd]
  port :gnd => [:perv_lcbctrl_g6t_0, :gnd]
  port :sg_0 => [:perv_lcbctrl_g6t_0, :sg]
  port :clk => [:perv_lcbctrl_g6t_0, :clk]
  port :rst => [:perv_lcbctrl_g6t_0, :rst]
  port :perv_lcbctrl_g6t_0_scan_in => [:perv_lcbctrl_g6t_0, :scan_in]
  port :an_ac_scan_diag_dc => [:perv_lcbctrl_g6t_0, :scan_diag_dc]
  port :gptr_sl_thold_0 => [:perv_lcbctrl_g6t_0, :thold]
  port [:perv_lcbctrl_g6t_0, :clkoff_dc_b] => :g6t_clkoff_dc_b_int
  port [:perv_lcbctrl_g6t_0, :delay_lclkr_dc] => :perv_lcbctrl_g6t_0_delay_lclkr_dc
  port [:perv_lcbctrl_g6t_0, :act_dis_dc] => :g6t_act_dis_dc_int
  port [:perv_lcbctrl_g6t_0, :d_mode_dc] => :g6t_d_mode_dc_int
  port [:perv_lcbctrl_g6t_0, :mpw1_dc_b] => :perv_lcbctrl_g6t_0_mpw1_dc_b
  port [:perv_lcbctrl_g6t_0, :mpw2_dc_b] => :g6t_mpw2_dc_b_int
  port [:perv_lcbctrl_g6t_0, :scan_out] => :perv_lcbctrl_g6t_0_scan_out

  instance :perv_lcbctrl_g8t_0, TriLcbcntlArrayMac
  port :vdd => [:perv_lcbctrl_g8t_0, :vdd]
  port :gnd => [:perv_lcbctrl_g8t_0, :gnd]
  port :sg_0 => [:perv_lcbctrl_g8t_0, :sg]
  port :clk => [:perv_lcbctrl_g8t_0, :clk]
  port :rst => [:perv_lcbctrl_g8t_0, :rst]
  port :perv_lcbctrl_g8t_0_scan_in => [:perv_lcbctrl_g8t_0, :scan_in]
  port :an_ac_scan_diag_dc => [:perv_lcbctrl_g8t_0, :scan_diag_dc]
  port :gptr_sl_thold_0 => [:perv_lcbctrl_g8t_0, :thold]
  port [:perv_lcbctrl_g8t_0, :clkoff_dc_b] => :g8t_clkoff_dc_b_int
  port [:perv_lcbctrl_g8t_0, :delay_lclkr_dc] => :perv_lcbctrl_g8t_0_delay_lclkr_dc
  port [:perv_lcbctrl_g8t_0, :act_dis_dc] => :g8t_act_dis_dc_int
  port [:perv_lcbctrl_g8t_0, :d_mode_dc] => :g8t_d_mode_dc_int
  port [:perv_lcbctrl_g8t_0, :mpw1_dc_b] => :perv_lcbctrl_g8t_0_mpw1_dc_b
  port [:perv_lcbctrl_g8t_0, :mpw2_dc_b] => :g8t_mpw2_dc_b_int
  port [:perv_lcbctrl_g8t_0, :scan_out] => :perv_lcbctrl_g8t_0_scan_out

  instance :perv_lcbctrl_cam_0, TriLcbcntlArrayMac
  port :vdd => [:perv_lcbctrl_cam_0, :vdd]
  port :gnd => [:perv_lcbctrl_cam_0, :gnd]
  port :sg_0 => [:perv_lcbctrl_cam_0, :sg]
  port :clk => [:perv_lcbctrl_cam_0, :clk]
  port :rst => [:perv_lcbctrl_cam_0, :rst]
  port :perv_lcbctrl_cam_0_scan_in => [:perv_lcbctrl_cam_0, :scan_in]
  port :an_ac_scan_diag_dc => [:perv_lcbctrl_cam_0, :scan_diag_dc]
  port :gptr_sl_thold_0 => [:perv_lcbctrl_cam_0, :thold]
  port [:perv_lcbctrl_cam_0, :clkoff_dc_b] => :cam_clkoff_dc_b_int
  port [:perv_lcbctrl_cam_0, :delay_lclkr_dc] => :perv_lcbctrl_cam_0_delay_lclkr_dc
  port [:perv_lcbctrl_cam_0, :act_dis_dc] => :cam_act_dis_ac_int
  port [:perv_lcbctrl_cam_0, :d_mode_dc] => :cam_d_mode_dc_int
  port [:perv_lcbctrl_cam_0, :mpw1_dc_b] => :perv_lcbctrl_cam_0_mpw1_dc_b
  port [:perv_lcbctrl_cam_0, :mpw2_dc_b] => :cam_mpw2_dc_b_int
  port [:perv_lcbctrl_cam_0, :scan_out] => :perv_lcbctrl_cam_0_scan_out

  instance :pc_lq_trace_bus_enable_reg, TriRlmlatchP
  port :vdd => [:pc_lq_trace_bus_enable_reg, :vd]
  port :gnd => [:pc_lq_trace_bus_enable_reg, :gd]
  port :clk => [:pc_lq_trace_bus_enable_reg, :clk]
  port :rst => [:pc_lq_trace_bus_enable_reg, :rst]
  port :tiup => [:pc_lq_trace_bus_enable_reg, :act]
  port :func_slp_sl_force => [:pc_lq_trace_bus_enable_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:pc_lq_trace_bus_enable_reg, :thold_b]
  port :pc_lq_trace_bus_enable_reg_d_mode => [:pc_lq_trace_bus_enable_reg, :d_mode]
  port :sg_0 => [:pc_lq_trace_bus_enable_reg, :sg]
  port :pc_lq_trace_bus_enable_reg_delay_lclkr => [:pc_lq_trace_bus_enable_reg, :delay_lclkr]
  port :pc_lq_trace_bus_enable_reg_mpw1_b => [:pc_lq_trace_bus_enable_reg, :mpw1_b]
  port :pc_lq_trace_bus_enable_reg_mpw2_b => [:pc_lq_trace_bus_enable_reg, :mpw2_b]
  port :pc_lq_trace_bus_enable_reg_scin => [:pc_lq_trace_bus_enable_reg, :scin]
  port :pc_lq_trace_bus_enable => [:pc_lq_trace_bus_enable_reg, :din]
  port [:pc_lq_trace_bus_enable_reg, :scout] => :pc_lq_trace_bus_enable_reg_scout
  port [:pc_lq_trace_bus_enable_reg, :dout] => :pc_lq_trace_bus_enable_q

  instance :pc_lq_debug_mux1_ctrls_reg, TriRlmregP25
  port :vdd => [:pc_lq_debug_mux1_ctrls_reg, :vd]
  port :gnd => [:pc_lq_debug_mux1_ctrls_reg, :gd]
  port :clk => [:pc_lq_debug_mux1_ctrls_reg, :clk]
  port :rst => [:pc_lq_debug_mux1_ctrls_reg, :rst]
  port :pc_lq_trace_bus_enable_q => [:pc_lq_debug_mux1_ctrls_reg, :act]
  port :func_slp_sl_force => [:pc_lq_debug_mux1_ctrls_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:pc_lq_debug_mux1_ctrls_reg, :thold_b]
  port :pc_lq_debug_mux1_ctrls_reg_d_mode => [:pc_lq_debug_mux1_ctrls_reg, :d_mode]
  port :sg_0 => [:pc_lq_debug_mux1_ctrls_reg, :sg]
  port :pc_lq_debug_mux1_ctrls_reg_delay_lclkr => [:pc_lq_debug_mux1_ctrls_reg, :delay_lclkr]
  port :pc_lq_debug_mux1_ctrls_reg_mpw1_b => [:pc_lq_debug_mux1_ctrls_reg, :mpw1_b]
  port :pc_lq_debug_mux1_ctrls_reg_mpw2_b => [:pc_lq_debug_mux1_ctrls_reg, :mpw2_b]
  port :pc_lq_debug_mux1_ctrls_reg_scin => [:pc_lq_debug_mux1_ctrls_reg, :scin]
  port :pc_lq_debug_mux1_ctrls => [:pc_lq_debug_mux1_ctrls_reg, :din]
  port [:pc_lq_debug_mux1_ctrls_reg, :scout] => :pc_lq_debug_mux1_ctrls_reg_scout
  port [:pc_lq_debug_mux1_ctrls_reg, :dout] => :pc_lq_debug_mux1_ctrls_q

  instance :pc_lq_debug_mux2_ctrls_reg, TriRlmregP25
  port :vdd => [:pc_lq_debug_mux2_ctrls_reg, :vd]
  port :gnd => [:pc_lq_debug_mux2_ctrls_reg, :gd]
  port :clk => [:pc_lq_debug_mux2_ctrls_reg, :clk]
  port :rst => [:pc_lq_debug_mux2_ctrls_reg, :rst]
  port :pc_lq_trace_bus_enable_q => [:pc_lq_debug_mux2_ctrls_reg, :act]
  port :func_slp_sl_force => [:pc_lq_debug_mux2_ctrls_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:pc_lq_debug_mux2_ctrls_reg, :thold_b]
  port :pc_lq_debug_mux2_ctrls_reg_d_mode => [:pc_lq_debug_mux2_ctrls_reg, :d_mode]
  port :sg_0 => [:pc_lq_debug_mux2_ctrls_reg, :sg]
  port :pc_lq_debug_mux2_ctrls_reg_delay_lclkr => [:pc_lq_debug_mux2_ctrls_reg, :delay_lclkr]
  port :pc_lq_debug_mux2_ctrls_reg_mpw1_b => [:pc_lq_debug_mux2_ctrls_reg, :mpw1_b]
  port :pc_lq_debug_mux2_ctrls_reg_mpw2_b => [:pc_lq_debug_mux2_ctrls_reg, :mpw2_b]
  port :pc_lq_debug_mux2_ctrls_reg_scin => [:pc_lq_debug_mux2_ctrls_reg, :scin]
  port :pc_lq_debug_mux2_ctrls => [:pc_lq_debug_mux2_ctrls_reg, :din]
  port [:pc_lq_debug_mux2_ctrls_reg, :scout] => :pc_lq_debug_mux2_ctrls_reg_scout
  port [:pc_lq_debug_mux2_ctrls_reg, :dout] => :pc_lq_debug_mux2_ctrls_q

  instance :pc_lq_instr_trace_mode_reg, TriRlmlatchP
  port :vdd => [:pc_lq_instr_trace_mode_reg, :vd]
  port :gnd => [:pc_lq_instr_trace_mode_reg, :gd]
  port :clk => [:pc_lq_instr_trace_mode_reg, :clk]
  port :rst => [:pc_lq_instr_trace_mode_reg, :rst]
  port :tiup => [:pc_lq_instr_trace_mode_reg, :act]
  port :func_slp_sl_force => [:pc_lq_instr_trace_mode_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:pc_lq_instr_trace_mode_reg, :thold_b]
  port :pc_lq_instr_trace_mode_reg_d_mode => [:pc_lq_instr_trace_mode_reg, :d_mode]
  port :sg_0 => [:pc_lq_instr_trace_mode_reg, :sg]
  port :pc_lq_instr_trace_mode_reg_delay_lclkr => [:pc_lq_instr_trace_mode_reg, :delay_lclkr]
  port :pc_lq_instr_trace_mode_reg_mpw1_b => [:pc_lq_instr_trace_mode_reg, :mpw1_b]
  port :pc_lq_instr_trace_mode_reg_mpw2_b => [:pc_lq_instr_trace_mode_reg, :mpw2_b]
  port :pc_lq_instr_trace_mode_reg_scin => [:pc_lq_instr_trace_mode_reg, :scin]
  port :pc_lq_instr_trace_mode => [:pc_lq_instr_trace_mode_reg, :din]
  port [:pc_lq_instr_trace_mode_reg, :scout] => :pc_lq_instr_trace_mode_reg_scout
  port [:pc_lq_instr_trace_mode_reg, :dout] => :pc_lq_instr_trace_mode_q

  instance :pc_lq_instr_trace_tid_reg, TriRlmregP29
  port :vdd => [:pc_lq_instr_trace_tid_reg, :vd]
  port :gnd => [:pc_lq_instr_trace_tid_reg, :gd]
  port :clk => [:pc_lq_instr_trace_tid_reg, :clk]
  port :rst => [:pc_lq_instr_trace_tid_reg, :rst]
  port :pc_lq_trace_bus_enable_q => [:pc_lq_instr_trace_tid_reg, :act]
  port :func_slp_sl_force => [:pc_lq_instr_trace_tid_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:pc_lq_instr_trace_tid_reg, :thold_b]
  port :pc_lq_instr_trace_tid_reg_d_mode => [:pc_lq_instr_trace_tid_reg, :d_mode]
  port :sg_0 => [:pc_lq_instr_trace_tid_reg, :sg]
  port :pc_lq_instr_trace_tid_reg_delay_lclkr => [:pc_lq_instr_trace_tid_reg, :delay_lclkr]
  port :pc_lq_instr_trace_tid_reg_mpw1_b => [:pc_lq_instr_trace_tid_reg, :mpw1_b]
  port :pc_lq_instr_trace_tid_reg_mpw2_b => [:pc_lq_instr_trace_tid_reg, :mpw2_b]
  port :pc_lq_instr_trace_tid_reg_scin => [:pc_lq_instr_trace_tid_reg, :scin]
  port :pc_lq_instr_trace_tid => [:pc_lq_instr_trace_tid_reg, :din]
  port [:pc_lq_instr_trace_tid_reg, :scout] => :pc_lq_instr_trace_tid_reg_scout
  port [:pc_lq_instr_trace_tid_reg, :dout] => :pc_lq_instr_trace_tid_q

  instance :lq_mux1_debug_data_out_reg, TriRlmregP26
  port :vdd => [:lq_mux1_debug_data_out_reg, :vd]
  port :gnd => [:lq_mux1_debug_data_out_reg, :gd]
  port :clk => [:lq_mux1_debug_data_out_reg, :clk]
  port :rst => [:lq_mux1_debug_data_out_reg, :rst]
  port :pc_lq_trace_bus_enable_q => [:lq_mux1_debug_data_out_reg, :act]
  port :func_slp_sl_force => [:lq_mux1_debug_data_out_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:lq_mux1_debug_data_out_reg, :thold_b]
  port :lq_mux1_debug_data_out_reg_d_mode => [:lq_mux1_debug_data_out_reg, :d_mode]
  port :sg_0 => [:lq_mux1_debug_data_out_reg, :sg]
  port :lq_mux1_debug_data_out_reg_delay_lclkr => [:lq_mux1_debug_data_out_reg, :delay_lclkr]
  port :lq_mux1_debug_data_out_reg_mpw1_b => [:lq_mux1_debug_data_out_reg, :mpw1_b]
  port :lq_mux1_debug_data_out_reg_mpw2_b => [:lq_mux1_debug_data_out_reg, :mpw2_b]
  port :lq_mux1_debug_data_out_reg_scin => [:lq_mux1_debug_data_out_reg, :scin]
  port :lq_mux1_debug_data_out_d => [:lq_mux1_debug_data_out_reg, :din]
  port [:lq_mux1_debug_data_out_reg, :scout] => :lq_mux1_debug_data_out_reg_scout
  port [:lq_mux1_debug_data_out_reg, :dout] => :lq_mux1_debug_data_out_q

  instance :lq_mux1_coretrace_out_reg, TriRlmregP14
  port :vdd => [:lq_mux1_coretrace_out_reg, :vd]
  port :gnd => [:lq_mux1_coretrace_out_reg, :gd]
  port :clk => [:lq_mux1_coretrace_out_reg, :clk]
  port :rst => [:lq_mux1_coretrace_out_reg, :rst]
  port :pc_lq_trace_bus_enable_q => [:lq_mux1_coretrace_out_reg, :act]
  port :func_slp_sl_force => [:lq_mux1_coretrace_out_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:lq_mux1_coretrace_out_reg, :thold_b]
  port :lq_mux1_coretrace_out_reg_d_mode => [:lq_mux1_coretrace_out_reg, :d_mode]
  port :sg_0 => [:lq_mux1_coretrace_out_reg, :sg]
  port :lq_mux1_coretrace_out_reg_delay_lclkr => [:lq_mux1_coretrace_out_reg, :delay_lclkr]
  port :lq_mux1_coretrace_out_reg_mpw1_b => [:lq_mux1_coretrace_out_reg, :mpw1_b]
  port :lq_mux1_coretrace_out_reg_mpw2_b => [:lq_mux1_coretrace_out_reg, :mpw2_b]
  port :lq_mux1_coretrace_out_reg_scin => [:lq_mux1_coretrace_out_reg, :scin]
  port :lq_mux1_coretrace_out_d => [:lq_mux1_coretrace_out_reg, :din]
  port [:lq_mux1_coretrace_out_reg, :scout] => :lq_mux1_coretrace_out_reg_scout
  port [:lq_mux1_coretrace_out_reg, :dout] => :lq_mux1_coretrace_out_q

  instance :lq_mux2_debug_data_out_reg, TriRlmregP26
  port :vdd => [:lq_mux2_debug_data_out_reg, :vd]
  port :gnd => [:lq_mux2_debug_data_out_reg, :gd]
  port :clk => [:lq_mux2_debug_data_out_reg, :clk]
  port :rst => [:lq_mux2_debug_data_out_reg, :rst]
  port :pc_lq_trace_bus_enable_q => [:lq_mux2_debug_data_out_reg, :act]
  port :func_slp_sl_force => [:lq_mux2_debug_data_out_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:lq_mux2_debug_data_out_reg, :thold_b]
  port :lq_mux2_debug_data_out_reg_d_mode => [:lq_mux2_debug_data_out_reg, :d_mode]
  port :sg_0 => [:lq_mux2_debug_data_out_reg, :sg]
  port :lq_mux2_debug_data_out_reg_delay_lclkr => [:lq_mux2_debug_data_out_reg, :delay_lclkr]
  port :lq_mux2_debug_data_out_reg_mpw1_b => [:lq_mux2_debug_data_out_reg, :mpw1_b]
  port :lq_mux2_debug_data_out_reg_mpw2_b => [:lq_mux2_debug_data_out_reg, :mpw2_b]
  port :lq_mux2_debug_data_out_reg_scin => [:lq_mux2_debug_data_out_reg, :scin]
  port :lq_mux2_debug_data_out_d => [:lq_mux2_debug_data_out_reg, :din]
  port [:lq_mux2_debug_data_out_reg, :scout] => :lq_mux2_debug_data_out_reg_scout
  port [:lq_mux2_debug_data_out_reg, :dout] => :lq_mux2_debug_data_out_q

  instance :lq_mux2_coretrace_out_reg, TriRlmregP14
  port :vdd => [:lq_mux2_coretrace_out_reg, :vd]
  port :gnd => [:lq_mux2_coretrace_out_reg, :gd]
  port :clk => [:lq_mux2_coretrace_out_reg, :clk]
  port :rst => [:lq_mux2_coretrace_out_reg, :rst]
  port :pc_lq_trace_bus_enable_q => [:lq_mux2_coretrace_out_reg, :act]
  port :func_slp_sl_force => [:lq_mux2_coretrace_out_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:lq_mux2_coretrace_out_reg, :thold_b]
  port :lq_mux2_coretrace_out_reg_d_mode => [:lq_mux2_coretrace_out_reg, :d_mode]
  port :sg_0 => [:lq_mux2_coretrace_out_reg, :sg]
  port :lq_mux2_coretrace_out_reg_delay_lclkr => [:lq_mux2_coretrace_out_reg, :delay_lclkr]
  port :lq_mux2_coretrace_out_reg_mpw1_b => [:lq_mux2_coretrace_out_reg, :mpw1_b]
  port :lq_mux2_coretrace_out_reg_mpw2_b => [:lq_mux2_coretrace_out_reg, :mpw2_b]
  port :lq_mux2_coretrace_out_reg_scin => [:lq_mux2_coretrace_out_reg, :scin]
  port :lq_mux2_coretrace_out_d => [:lq_mux2_coretrace_out_reg, :din]
  port [:lq_mux2_coretrace_out_reg, :scout] => :lq_mux2_coretrace_out_reg_scout
  port [:lq_mux2_coretrace_out_reg, :dout] => :lq_mux2_coretrace_out_q

  instance :spr_msr_gs_reg, TriRlmregP29
  port :vdd => [:spr_msr_gs_reg, :vd]
  port :gnd => [:spr_msr_gs_reg, :gd]
  port :clk => [:spr_msr_gs_reg, :clk]
  port :rst => [:spr_msr_gs_reg, :rst]
  port :tiup => [:spr_msr_gs_reg, :act]
  port :func_slp_sl_force => [:spr_msr_gs_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:spr_msr_gs_reg, :thold_b]
  port :spr_msr_gs_reg_d_mode => [:spr_msr_gs_reg, :d_mode]
  port :sg_0 => [:spr_msr_gs_reg, :sg]
  port :spr_msr_gs_reg_delay_lclkr => [:spr_msr_gs_reg, :delay_lclkr]
  port :spr_msr_gs_reg_mpw1_b => [:spr_msr_gs_reg, :mpw1_b]
  port :spr_msr_gs_reg_mpw2_b => [:spr_msr_gs_reg, :mpw2_b]
  port :spr_msr_gs_reg_scin => [:spr_msr_gs_reg, :scin]
  port :spr_msr_gs_d => [:spr_msr_gs_reg, :din]
  port [:spr_msr_gs_reg, :scout] => :spr_msr_gs_reg_scout
  port [:spr_msr_gs_reg, :dout] => :spr_msr_gs_q

  instance :spr_msr_pr_reg, TriRlmregP29
  port :vdd => [:spr_msr_pr_reg, :vd]
  port :gnd => [:spr_msr_pr_reg, :gd]
  port :clk => [:spr_msr_pr_reg, :clk]
  port :rst => [:spr_msr_pr_reg, :rst]
  port :tiup => [:spr_msr_pr_reg, :act]
  port :func_slp_sl_force => [:spr_msr_pr_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:spr_msr_pr_reg, :thold_b]
  port :spr_msr_pr_reg_d_mode => [:spr_msr_pr_reg, :d_mode]
  port :sg_0 => [:spr_msr_pr_reg, :sg]
  port :spr_msr_pr_reg_delay_lclkr => [:spr_msr_pr_reg, :delay_lclkr]
  port :spr_msr_pr_reg_mpw1_b => [:spr_msr_pr_reg, :mpw1_b]
  port :spr_msr_pr_reg_mpw2_b => [:spr_msr_pr_reg, :mpw2_b]
  port :spr_msr_pr_reg_scin => [:spr_msr_pr_reg, :scin]
  port :spr_msr_pr_d => [:spr_msr_pr_reg, :din]
  port [:spr_msr_pr_reg, :scout] => :spr_msr_pr_reg_scout
  port [:spr_msr_pr_reg, :dout] => :spr_msr_pr_q

  instance :pc_lq_event_bus_enable_reg, TriRlmlatchP
  port :vdd => [:pc_lq_event_bus_enable_reg, :vd]
  port :gnd => [:pc_lq_event_bus_enable_reg, :gd]
  port :clk => [:pc_lq_event_bus_enable_reg, :clk]
  port :rst => [:pc_lq_event_bus_enable_reg, :rst]
  port :tiup => [:pc_lq_event_bus_enable_reg, :act]
  port :func_slp_sl_force => [:pc_lq_event_bus_enable_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:pc_lq_event_bus_enable_reg, :thold_b]
  port :pc_lq_event_bus_enable_reg_d_mode => [:pc_lq_event_bus_enable_reg, :d_mode]
  port :sg_0 => [:pc_lq_event_bus_enable_reg, :sg]
  port :pc_lq_event_bus_enable_reg_delay_lclkr => [:pc_lq_event_bus_enable_reg, :delay_lclkr]
  port :pc_lq_event_bus_enable_reg_mpw1_b => [:pc_lq_event_bus_enable_reg, :mpw1_b]
  port :pc_lq_event_bus_enable_reg_mpw2_b => [:pc_lq_event_bus_enable_reg, :mpw2_b]
  port :pc_lq_event_bus_enable_reg_scin => [:pc_lq_event_bus_enable_reg, :scin]
  port :pc_lq_event_bus_enable => [:pc_lq_event_bus_enable_reg, :din]
  port [:pc_lq_event_bus_enable_reg, :scout] => :pc_lq_event_bus_enable_reg_scout
  port [:pc_lq_event_bus_enable_reg, :dout] => :pc_lq_event_bus_enable_q

  instance :perf_event_en_reg, TriRlmregP29
  port :vdd => [:perf_event_en_reg, :vd]
  port :gnd => [:perf_event_en_reg, :gd]
  port :clk => [:perf_event_en_reg, :clk]
  port :rst => [:perf_event_en_reg, :rst]
  port :pc_lq_event_bus_enable_q => [:perf_event_en_reg, :act]
  port :func_slp_sl_force => [:perf_event_en_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:perf_event_en_reg, :thold_b]
  port :perf_event_en_reg_d_mode => [:perf_event_en_reg, :d_mode]
  port :sg_0 => [:perf_event_en_reg, :sg]
  port :perf_event_en_reg_delay_lclkr => [:perf_event_en_reg, :delay_lclkr]
  port :perf_event_en_reg_mpw1_b => [:perf_event_en_reg, :mpw1_b]
  port :perf_event_en_reg_mpw2_b => [:perf_event_en_reg, :mpw2_b]
  port :perf_event_en_reg_scin => [:perf_event_en_reg, :scin]
  port :perf_event_en_d => [:perf_event_en_reg, :din]
  port [:perf_event_en_reg, :scout] => :perf_event_en_reg_scout
  port [:perf_event_en_reg, :dout] => :perf_event_en_q

  instance :perf_event_data_reg, TriRlmregP14
  port :vdd => [:perf_event_data_reg, :vd]
  port :gnd => [:perf_event_data_reg, :gd]
  port :clk => [:perf_event_data_reg, :clk]
  port :rst => [:perf_event_data_reg, :rst]
  port :pc_lq_event_bus_enable_q => [:perf_event_data_reg, :act]
  port :func_slp_sl_force => [:perf_event_data_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:perf_event_data_reg, :thold_b]
  port :perf_event_data_reg_d_mode => [:perf_event_data_reg, :d_mode]
  port :sg_0 => [:perf_event_data_reg, :sg]
  port :perf_event_data_reg_delay_lclkr => [:perf_event_data_reg, :delay_lclkr]
  port :perf_event_data_reg_mpw1_b => [:perf_event_data_reg, :mpw1_b]
  port :perf_event_data_reg_mpw2_b => [:perf_event_data_reg, :mpw2_b]
  port :perf_event_data_reg_scin => [:perf_event_data_reg, :scin]
  port :perf_event_data_d => [:perf_event_data_reg, :din]
  port [:perf_event_data_reg, :scout] => :perf_event_data_reg_scout
  port [:perf_event_data_reg, :dout] => :perf_event_data_q

  instance :pc_lq_event_count_mode_reg, TriRlmregP22
  port :vdd => [:pc_lq_event_count_mode_reg, :vd]
  port :gnd => [:pc_lq_event_count_mode_reg, :gd]
  port :clk => [:pc_lq_event_count_mode_reg, :clk]
  port :rst => [:pc_lq_event_count_mode_reg, :rst]
  port :pc_lq_event_bus_enable_q => [:pc_lq_event_count_mode_reg, :act]
  port :func_slp_sl_force => [:pc_lq_event_count_mode_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:pc_lq_event_count_mode_reg, :thold_b]
  port :pc_lq_event_count_mode_reg_d_mode => [:pc_lq_event_count_mode_reg, :d_mode]
  port :sg_0 => [:pc_lq_event_count_mode_reg, :sg]
  port :pc_lq_event_count_mode_reg_delay_lclkr => [:pc_lq_event_count_mode_reg, :delay_lclkr]
  port :pc_lq_event_count_mode_reg_mpw1_b => [:pc_lq_event_count_mode_reg, :mpw1_b]
  port :pc_lq_event_count_mode_reg_mpw2_b => [:pc_lq_event_count_mode_reg, :mpw2_b]
  port :pc_lq_event_count_mode_reg_scin => [:pc_lq_event_count_mode_reg, :scin]
  port :pc_lq_event_count_mode => [:pc_lq_event_count_mode_reg, :din]
  port [:pc_lq_event_count_mode_reg, :scout] => :pc_lq_event_count_mode_reg_scout
  port [:pc_lq_event_count_mode_reg, :dout] => :pc_lq_event_count_mode_q

  behavior do
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    _unused_1 = (((reduce_or(perf_event_mux_ctrl) | perv_lcbctrl_1_clkoff_dc_b) | perv_lcbctrl_1_d_mode_dc) | perv_lcbctrl_1_act_dis_dc)
    unused <= ((((_unused_1 | perv_lcbctrl_1_mpw2_dc_b) | g6t_act_dis_dc_int) | g8t_act_dis_dc_int) | cam_act_dis_ac_int)
    lq_mux1_debug_data_in <= debug_bus_in
    lq_mux1_coretrace_in <= coretrace_ctrls_in
    lq_mux2_debug_data_in <= lq_mux1_debug_data_out_q
    lq_mux2_coretrace_in <= lq_mux1_coretrace_out_q
    debug_bus_out <= lq_mux2_debug_data_out_q
    coretrace_ctrls_out <= lq_mux2_coretrace_out_q
    spr_msr_gs_d <= xu_lq_spr_msr_gs
    spr_msr_pr_d <= xu_lq_spr_msr_pr
    _perf_event_en_d_2 = ((spr_msr_pr_q & pc_lq_event_count_mode_q[2].replicate(1)) | (((~spr_msr_pr_q) & spr_msr_gs_q) & pc_lq_event_count_mode_q[1].replicate(1)))
    perf_event_en_d <= (_perf_event_en_d_2 | (((~spr_msr_pr_q) & (~spr_msr_gs_q)) & pc_lq_event_count_mode_q[0].replicate(1)))
    perf_event_mux_ctrl <= cat(ctl_perv_spr_lesr1, ctl_perv_spr_lesr2)
    ex6_perf_events <= (ctl_perv_ex6_perf_events[18..1] & ctl_perv_ex6_perf_events[0].replicate(18))
    stq4_perf_events <= (ctl_perv_stq4_perf_events[6..1] & ctl_perv_stq4_perf_events[0].replicate(6))
    odq_perf_events <= (lsq_perv_odq_events[4..1] & lsq_perv_odq_events[0].replicate(4))
    dir_perf_events <= cat(
      ctl_perv_dir_perf_events[4..3], ctl_perv_dir_perf_events[2], ctl_perv_dir_perf_events[1],
      ctl_perv_dir_perf_events[0]
    )
    stq_perf_events <= cat(
      lsq_perv_stq_events[5..3], lsq_perv_stq_events[2], lsq_perv_stq_events[1],
      lsq_perv_stq_events[0]
    )
    ldq_perf_events <= cat(lsq_perv_ldq_events[5..2], lsq_perv_ldq_events[1], lsq_perv_ldq_events[0])
    lq_events_en <= (lq_perf_events & perf_event_en_q.replicate(63))
    event_bus_out <= perf_event_data_q
    sg_2 <= perv_sg_2
    g6t_clkoff_dc_b <= g6t_clkoff_dc_b_int
    g6t_d_mode_dc <= g6t_d_mode_dc_int
    g6t_delay_lclkr_dc <= g6t_delay_lclkr_dc_int
    g6t_mpw1_dc_b <= g6t_mpw1_dc_b_int
    g6t_mpw2_dc_b <= g6t_mpw2_dc_b_int
    g8t_clkoff_dc_b <= g8t_clkoff_dc_b_int
    g8t_d_mode_dc <= g8t_d_mode_dc_int
    g8t_delay_lclkr_dc <= g8t_delay_lclkr_dc_int
    g8t_mpw1_dc_b <= g8t_mpw1_dc_b_int
    g8t_mpw2_dc_b <= g8t_mpw2_dc_b_int
    cam_clkoff_dc_b <= cam_clkoff_dc_b_int
    cam_delay_lclkr_dc <= cam_delay_lclkr_dc_int
    cam_act_dis_dc <= lit(0, width: 1)
    cam_d_mode_dc <= cam_d_mode_dc_int
    cam_mpw1_dc_b <= cam_mpw1_dc_b_int
    cam_mpw2_dc_b <= cam_mpw2_dc_b_int
    func_slp_sl_thold_2 <= func_slp_sl_thold_2_int
    clkoff_dc_b <= perv_lcbctrl_0_clkoff_dc_b
    d_mode_dc <= perv_lcbctrl_0_d_mode_dc
    delay_lclkr_dc <= delay_lclkr_dc_int
    mpw1_dc_b <= mpw1_dc_b_int
    mpw2_dc_b <= perv_lcbctrl_0_mpw2_dc_b
    _gptr_siv_3 = cat(
      perv_lcbctrl_g8t_0_scan_out, perv_lcbctrl_cam_0_scan_out, perv_lcbctrl_0_scan_out,
      perv_lcbctrl_1_scan_out
    )
    gptr_siv <= cat(_gptr_siv_3, gptr_scan_in)
    gptr_scan_out <= perv_lcbctrl_g6t_0_scan_out
    _siv_4 = cat(
      pc_lq_debug_mux1_ctrls_reg_scout, pc_lq_debug_mux2_ctrls_reg_scout,
      pc_lq_instr_trace_mode_reg_scout, pc_lq_instr_trace_tid_reg_scout,
      lq_mux1_debug_data_out_reg_scout, lq_mux1_coretrace_out_reg_scout,
      lq_mux2_debug_data_out_reg_scout, lq_mux2_coretrace_out_reg_scout, spr_msr_gs_reg_scout,
      spr_msr_pr_reg_scout, pc_lq_event_bus_enable_reg_scout, perf_event_en_reg_scout,
      perf_event_data_reg_scout, pc_lq_event_count_mode_reg_scout
    )
    siv <= cat(_siv_4, func_scan_in)
    func_scan_out <= pc_lq_trace_bus_enable_reg_scout
    dbgMux1_dbg_group0 <= lq_debug_bus0
    dbgMux1_dbg_group1 <= lq_debug_bus0
    dbgMux1_dbg_group2 <= lq_debug_bus0
    dbgMux1_dbg_group3 <= lq_debug_bus0
    dbgMux1_dbg_group4 <= lq_debug_bus0
    dbgMux1_dbg_group5 <= lq_debug_bus0
    dbgMux1_dbg_group6 <= lq_debug_bus0
    dbgMux1_dbg_group7 <= lq_debug_bus0
    dbgMux1_dbg_group8 <= lq_debug_bus0
    dbgMux1_dbg_group9 <= lq_debug_bus0
    dbgMux1_dbg_group10 <= lq_debug_bus0
    dbgMux1_dbg_group11 <= lq_debug_bus0
    dbgMux1_dbg_group12 <= lq_debug_bus0
    dbgMux1_dbg_group13 <= lq_debug_bus0
    dbgMux1_dbg_group14 <= lq_debug_bus0
    dbgMux1_dbg_group15 <= lq_debug_bus0
    dbgMux1_dbg_group16 <= lq_debug_bus0
    dbgMux1_dbg_group17 <= lq_debug_bus0
    dbgMux1_dbg_group18 <= lq_debug_bus0
    dbgMux1_dbg_group19 <= lq_debug_bus0
    dbgMux1_dbg_group20 <= lq_debug_bus0
    dbgMux1_dbg_group21 <= lq_debug_bus0
    dbgMux1_dbg_group22 <= lq_debug_bus0
    dbgMux1_dbg_group23 <= lq_debug_bus0
    dbgMux1_dbg_group24 <= lq_debug_bus0
    dbgMux1_dbg_group25 <= lq_debug_bus0
    dbgMux1_dbg_group26 <= lq_debug_bus0
    dbgMux1_dbg_group27 <= lq_debug_bus0
    dbgMux1_dbg_group28 <= lq_debug_bus0
    dbgMux1_dbg_group29 <= lq_debug_bus0
    dbgMux1_dbg_group30 <= lq_debug_bus0
    dbgMux1_dbg_group31 <= lq_debug_bus0
    dbgmux2_dbg_group0 <= lq_debug_bus0
    dbgmux2_dbg_group1 <= lq_debug_bus0
    dbgmux2_dbg_group2 <= lq_debug_bus0
    dbgmux2_dbg_group3 <= lq_debug_bus0
    dbgmux2_dbg_group4 <= lq_debug_bus0
    dbgmux2_dbg_group5 <= lq_debug_bus0
    dbgmux2_dbg_group6 <= lq_debug_bus0
    dbgmux2_dbg_group7 <= lq_debug_bus0
    dbgmux2_dbg_group8 <= lq_debug_bus0
    dbgmux2_dbg_group9 <= lq_debug_bus0
    dbgmux2_dbg_group10 <= lq_debug_bus0
    dbgmux2_dbg_group11 <= lq_debug_bus0
    dbgmux2_dbg_group12 <= lq_debug_bus0
    dbgmux2_dbg_group13 <= lq_debug_bus0
    dbgmux2_dbg_group14 <= lq_debug_bus0
    dbgmux2_dbg_group15 <= lq_debug_bus0
    dbgmux2_dbg_group16 <= lq_debug_bus0
    dbgmux2_dbg_group17 <= lq_debug_bus0
    dbgmux2_dbg_group18 <= lq_debug_bus0
    dbgmux2_dbg_group19 <= lq_debug_bus0
    dbgmux2_dbg_group20 <= lq_debug_bus0
    dbgmux2_dbg_group21 <= lq_debug_bus0
    dbgmux2_dbg_group22 <= lq_debug_bus0
    dbgmux2_dbg_group23 <= lq_debug_bus0
    dbgmux2_dbg_group24 <= lq_debug_bus0
    dbgmux2_dbg_group25 <= lq_debug_bus0
    dbgmux2_dbg_group26 <= lq_debug_bus0
    dbgmux2_dbg_group27 <= lq_debug_bus0
    dbgmux2_dbg_group28 <= lq_debug_bus0
    dbgmux2_dbg_group29 <= lq_debug_bus0
    dbgmux2_dbg_group30 <= lq_debug_bus0
    dbgmux2_dbg_group31 <= lq_debug_bus0
    self.TidPerf_TidPerf_0_perfMux_select_bits <= perf_event_mux_ctrl[47..24]
    perf_event_data_d <= self.TidPerf_TidPerf_0_perfMux_event_bus_out
    perv_3to2_reg_din <= cat(
      pc_lq_func_sl_thold_3, pc_lq_func_slp_sl_thold_3, pc_lq_gptr_sl_thold_3, pc_lq_sg_3,
      pc_lq_fce_3, pc_lq_func_nsl_thold_3, pc_lq_func_slp_nsl_thold_3, pc_lq_abst_sl_thold_3,
      pc_lq_abst_slp_sl_thold_3, pc_lq_time_sl_thold_3, pc_lq_ary_nsl_thold_3,
      pc_lq_ary_slp_nsl_thold_3, pc_lq_cfg_sl_thold_3, pc_lq_repr_sl_thold_3, pc_lq_bolt_sl_thold_3,
      pc_lq_cfg_slp_sl_thold_3, pc_lq_regf_slp_sl_thold_3, pc_lq_bo_enable_3
    )
    bo_enable_2 <= perv_3to2_reg_q[0]
    regf_slp_sl_thold_2 <= perv_3to2_reg_q[1]
    cfg_slp_sl_thold_2 <= perv_3to2_reg_q[2]
    bolt_sl_thold_2 <= perv_3to2_reg_q[3]
    repr_sl_thold_2 <= perv_3to2_reg_q[4]
    cfg_sl_thold_2 <= perv_3to2_reg_q[5]
    ary_slp_nsl_thold_2 <= perv_3to2_reg_q[6]
    ary_nsl_thold_2 <= perv_3to2_reg_q[7]
    time_sl_thold_2 <= perv_3to2_reg_q[8]
    abst_slp_sl_thold_2 <= perv_3to2_reg_q[9]
    abst_sl_thold_2 <= perv_3to2_reg_q[10]
    func_slp_nsl_thold_2 <= perv_3to2_reg_q[11]
    func_nsl_thold_2 <= perv_3to2_reg_q[12]
    fce_2 <= perv_3to2_reg_q[13]
    perv_sg_2 <= perv_3to2_reg_q[14]
    gptr_sl_thold_2 <= perv_3to2_reg_q[15]
    func_slp_sl_thold_2_int <= perv_3to2_reg_q[16]
    func_sl_thold_2 <= perv_3to2_reg_q[17]
    perv_2to1_reg_din <= cat(gptr_sl_thold_2, func_slp_sl_thold_2_int, perv_sg_2)
    sg_1 <= perv_2to1_reg_q[0]
    func_slp_sl_thold_1 <= perv_2to1_reg_q[1]
    gptr_sl_thold_1 <= perv_2to1_reg_q[2]
    perv_1to0_reg_din <= cat(gptr_sl_thold_1, func_slp_sl_thold_1, sg_1)
    sg_0 <= perv_1to0_reg_q[0]
    func_slp_sl_thold_0 <= perv_1to0_reg_q[1]
    gptr_sl_thold_0 <= perv_1to0_reg_q[2]
    perv_lcbor_func_slp_sl_clkoff_b <= perv_lcbctrl_0_clkoff_dc_b
    perv_lcbctrl_0_scan_in <= perv_lcbctrl_1_scan_out
    perv_lcbctrl_1_scan_in <= gptr_scan_in
    perv_lcbctrl_g6t_0_scan_in <= perv_lcbctrl_g8t_0_scan_out
    g6t_delay_lclkr_dc_int <= perv_lcbctrl_g6t_0_delay_lclkr_dc
    g6t_mpw1_dc_b_int <= perv_lcbctrl_g6t_0_mpw1_dc_b
    perv_lcbctrl_g8t_0_scan_in <= perv_lcbctrl_cam_0_scan_out
    g8t_delay_lclkr_dc_int <= perv_lcbctrl_g8t_0_delay_lclkr_dc
    g8t_mpw1_dc_b_int <= perv_lcbctrl_g8t_0_mpw1_dc_b
    perv_lcbctrl_cam_0_scan_in <= perv_lcbctrl_0_scan_out
    cam_delay_lclkr_dc_int <= perv_lcbctrl_cam_0_delay_lclkr_dc
    cam_mpw1_dc_b_int <= perv_lcbctrl_cam_0_mpw1_dc_b
    pc_lq_trace_bus_enable_reg_d_mode <= perv_lcbctrl_0_d_mode_dc
    pc_lq_trace_bus_enable_reg_delay_lclkr <= perv_lcbctrl_0_delay_lclkr_dc[4]
    pc_lq_trace_bus_enable_reg_mpw1_b <= perv_lcbctrl_0_mpw1_dc_b[4]
    pc_lq_trace_bus_enable_reg_mpw2_b <= perv_lcbctrl_0_mpw2_dc_b
    pc_lq_trace_bus_enable_reg_scin <= pc_lq_debug_mux1_ctrls_reg_scout[10]
    pc_lq_debug_mux1_ctrls_reg_d_mode <= perv_lcbctrl_0_d_mode_dc
    pc_lq_debug_mux1_ctrls_reg_delay_lclkr <= perv_lcbctrl_0_delay_lclkr_dc[4]
    pc_lq_debug_mux1_ctrls_reg_mpw1_b <= perv_lcbctrl_0_mpw1_dc_b[4]
    pc_lq_debug_mux1_ctrls_reg_mpw2_b <= perv_lcbctrl_0_mpw2_dc_b
    pc_lq_debug_mux1_ctrls_reg_scin <= cat(pc_lq_debug_mux1_ctrls_reg_scout[9..0], pc_lq_debug_mux2_ctrls_reg_scout[10])
    pc_lq_debug_mux2_ctrls_reg_d_mode <= perv_lcbctrl_0_d_mode_dc
    pc_lq_debug_mux2_ctrls_reg_delay_lclkr <= perv_lcbctrl_0_delay_lclkr_dc[4]
    pc_lq_debug_mux2_ctrls_reg_mpw1_b <= perv_lcbctrl_0_mpw1_dc_b[4]
    pc_lq_debug_mux2_ctrls_reg_mpw2_b <= perv_lcbctrl_0_mpw2_dc_b
    pc_lq_debug_mux2_ctrls_reg_scin <= cat(pc_lq_debug_mux2_ctrls_reg_scout[9..0], pc_lq_instr_trace_mode_reg_scout)
    pc_lq_instr_trace_mode_reg_d_mode <= perv_lcbctrl_0_d_mode_dc
    pc_lq_instr_trace_mode_reg_delay_lclkr <= perv_lcbctrl_0_delay_lclkr_dc[4]
    pc_lq_instr_trace_mode_reg_mpw1_b <= perv_lcbctrl_0_mpw1_dc_b[4]
    pc_lq_instr_trace_mode_reg_mpw2_b <= perv_lcbctrl_0_mpw2_dc_b
    pc_lq_instr_trace_mode_reg_scin <= pc_lq_instr_trace_tid_reg_scout
    pc_lq_instr_trace_tid_reg_d_mode <= perv_lcbctrl_0_d_mode_dc
    pc_lq_instr_trace_tid_reg_delay_lclkr <= perv_lcbctrl_0_delay_lclkr_dc[4]
    pc_lq_instr_trace_tid_reg_mpw1_b <= perv_lcbctrl_0_mpw1_dc_b[4]
    pc_lq_instr_trace_tid_reg_mpw2_b <= perv_lcbctrl_0_mpw2_dc_b
    pc_lq_instr_trace_tid_reg_scin <= lq_mux1_debug_data_out_reg_scout[31]
    lq_mux1_debug_data_out_reg_d_mode <= perv_lcbctrl_0_d_mode_dc
    lq_mux1_debug_data_out_reg_delay_lclkr <= perv_lcbctrl_0_delay_lclkr_dc[4]
    lq_mux1_debug_data_out_reg_mpw1_b <= perv_lcbctrl_0_mpw1_dc_b[4]
    lq_mux1_debug_data_out_reg_mpw2_b <= perv_lcbctrl_0_mpw2_dc_b
    lq_mux1_debug_data_out_reg_scin <= cat(lq_mux1_debug_data_out_reg_scout[30..0], lq_mux1_coretrace_out_reg_scout[3])
    lq_mux1_coretrace_out_reg_d_mode <= perv_lcbctrl_0_d_mode_dc
    lq_mux1_coretrace_out_reg_delay_lclkr <= perv_lcbctrl_0_delay_lclkr_dc[4]
    lq_mux1_coretrace_out_reg_mpw1_b <= perv_lcbctrl_0_mpw1_dc_b[4]
    lq_mux1_coretrace_out_reg_mpw2_b <= perv_lcbctrl_0_mpw2_dc_b
    lq_mux1_coretrace_out_reg_scin <= cat(lq_mux1_coretrace_out_reg_scout[2..0], lq_mux2_debug_data_out_reg_scout[31])
    lq_mux2_debug_data_out_reg_d_mode <= perv_lcbctrl_0_d_mode_dc
    lq_mux2_debug_data_out_reg_delay_lclkr <= perv_lcbctrl_0_delay_lclkr_dc[4]
    lq_mux2_debug_data_out_reg_mpw1_b <= perv_lcbctrl_0_mpw1_dc_b[4]
    lq_mux2_debug_data_out_reg_mpw2_b <= perv_lcbctrl_0_mpw2_dc_b
    lq_mux2_debug_data_out_reg_scin <= cat(lq_mux2_debug_data_out_reg_scout[30..0], lq_mux2_coretrace_out_reg_scout[3])
    lq_mux2_coretrace_out_reg_d_mode <= perv_lcbctrl_0_d_mode_dc
    lq_mux2_coretrace_out_reg_delay_lclkr <= perv_lcbctrl_0_delay_lclkr_dc[4]
    lq_mux2_coretrace_out_reg_mpw1_b <= perv_lcbctrl_0_mpw1_dc_b[4]
    lq_mux2_coretrace_out_reg_mpw2_b <= perv_lcbctrl_0_mpw2_dc_b
    lq_mux2_coretrace_out_reg_scin <= cat(lq_mux2_coretrace_out_reg_scout[2..0], spr_msr_gs_reg_scout)
    spr_msr_gs_reg_d_mode <= perv_lcbctrl_0_d_mode_dc
    spr_msr_gs_reg_delay_lclkr <= perv_lcbctrl_0_delay_lclkr_dc[4]
    spr_msr_gs_reg_mpw1_b <= perv_lcbctrl_0_mpw1_dc_b[4]
    spr_msr_gs_reg_mpw2_b <= perv_lcbctrl_0_mpw2_dc_b
    spr_msr_gs_reg_scin <= spr_msr_pr_reg_scout
    spr_msr_pr_reg_d_mode <= perv_lcbctrl_0_d_mode_dc
    spr_msr_pr_reg_delay_lclkr <= perv_lcbctrl_0_delay_lclkr_dc[4]
    spr_msr_pr_reg_mpw1_b <= perv_lcbctrl_0_mpw1_dc_b[4]
    spr_msr_pr_reg_mpw2_b <= perv_lcbctrl_0_mpw2_dc_b
    spr_msr_pr_reg_scin <= pc_lq_event_bus_enable_reg_scout
    pc_lq_event_bus_enable_reg_d_mode <= perv_lcbctrl_0_d_mode_dc
    pc_lq_event_bus_enable_reg_delay_lclkr <= perv_lcbctrl_0_delay_lclkr_dc[4]
    pc_lq_event_bus_enable_reg_mpw1_b <= perv_lcbctrl_0_mpw1_dc_b[4]
    pc_lq_event_bus_enable_reg_mpw2_b <= perv_lcbctrl_0_mpw2_dc_b
    pc_lq_event_bus_enable_reg_scin <= perf_event_en_reg_scout
    perf_event_en_reg_d_mode <= perv_lcbctrl_0_d_mode_dc
    perf_event_en_reg_delay_lclkr <= perv_lcbctrl_0_delay_lclkr_dc[4]
    perf_event_en_reg_mpw1_b <= perv_lcbctrl_0_mpw1_dc_b[4]
    perf_event_en_reg_mpw2_b <= perv_lcbctrl_0_mpw2_dc_b
    perf_event_en_reg_scin <= perf_event_data_reg_scout[3]
    perf_event_data_reg_d_mode <= perv_lcbctrl_0_d_mode_dc
    perf_event_data_reg_delay_lclkr <= perv_lcbctrl_0_delay_lclkr_dc[4]
    perf_event_data_reg_mpw1_b <= perv_lcbctrl_0_mpw1_dc_b[4]
    perf_event_data_reg_mpw2_b <= perv_lcbctrl_0_mpw2_dc_b
    perf_event_data_reg_scin <= cat(perf_event_data_reg_scout[2..0], pc_lq_event_count_mode_reg_scout[2])
    pc_lq_event_count_mode_reg_d_mode <= perv_lcbctrl_0_d_mode_dc
    pc_lq_event_count_mode_reg_delay_lclkr <= perv_lcbctrl_0_delay_lclkr_dc[4]
    pc_lq_event_count_mode_reg_mpw1_b <= perv_lcbctrl_0_mpw1_dc_b[4]
    pc_lq_event_count_mode_reg_mpw2_b <= perv_lcbctrl_0_mpw2_dc_b
    pc_lq_event_count_mode_reg_scin <= cat(pc_lq_event_count_mode_reg_scout[1..0], func_scan_in)
    lq_dbg_data_mux1 <= cat(
      lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0,
      lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0,
      lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0,
      lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0,
      lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0,
      lq_debug_bus0, lq_debug_bus0
    )
    lq_dbg_data_mux2 <= cat(
      lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0,
      lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0,
      lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0,
      lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0,
      lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0, lq_debug_bus0,
      lq_debug_bus0, lq_debug_bus0
    )
    lq_perf_events_15_8 <= cat(odq_perf_events[2..0], ldq_perf_events[2], lit(0, width: 1).replicate(4))
    lq_perf_events_23_16 <= cat(
      ldq_perf_events[4..3], stq_perf_events[5..3], ex6_perf_events[0], ldq_perf_events[0],
      odq_perf_events[3]
    )
    lq_perf_events_31_24 <= cat(
      stq_perf_events[2], stq4_perf_events[2], stq_perf_events[1..0], stq4_perf_events[1..0],
      ldq_perf_events[1], ldq_perf_events[5]
    )
    lq_perf_events_39_32 <= cat(dir_perf_events, stq4_perf_events[5..3])
    lq_perf_events_47_40 <= ex6_perf_events[8..1]
    lq_perf_events_55_48 <= cat(ex6_perf_events[15..10], lsq_perv_ex7_events, ex6_perf_events[9])
    lq_perf_events_62_56 <= cat(lit(0, width: 5), ex6_perf_events[17..16])
    lq_perf_events <= cat(
      lq_perf_events_62_56, lq_perf_events_55_48, lq_perf_events_47_40, lq_perf_events_39_32,
      lq_perf_events_31_24, lq_perf_events_23_16, lq_perf_events_15_8, lit(0, width: 8)
    )
    clkoff_dc_b_int <= cat(perv_lcbctrl_0_clkoff_dc_b, perv_lcbctrl_1_clkoff_dc_b)
    delay_lclkr_dc_int <= cat(perv_lcbctrl_0_delay_lclkr_dc, perv_lcbctrl_1_delay_lclkr_dc)
    act_dis_dc_int <= cat(perv_lcbctrl_0_act_dis_dc, perv_lcbctrl_1_act_dis_dc)
    d_mode_dc_int <= cat(perv_lcbctrl_0_d_mode_dc, perv_lcbctrl_1_d_mode_dc)
    mpw1_dc_b_int <= cat(perv_lcbctrl_0_mpw1_dc_b, perv_lcbctrl_1_mpw1_dc_b)
    mpw2_dc_b_int <= cat(perv_lcbctrl_0_mpw2_dc_b, perv_lcbctrl_1_mpw2_dc_b)
    gptr_sov <= cat(
      perv_lcbctrl_g6t_0_scan_out, perv_lcbctrl_g8t_0_scan_out, perv_lcbctrl_cam_0_scan_out,
      perv_lcbctrl_0_scan_out, perv_lcbctrl_1_scan_out
    )
    sov <= cat(
      pc_lq_trace_bus_enable_reg_scout, pc_lq_debug_mux1_ctrls_reg_scout,
      pc_lq_debug_mux2_ctrls_reg_scout, pc_lq_instr_trace_mode_reg_scout,
      pc_lq_instr_trace_tid_reg_scout, lq_mux1_debug_data_out_reg_scout,
      lq_mux1_coretrace_out_reg_scout, lq_mux2_debug_data_out_reg_scout,
      lq_mux2_coretrace_out_reg_scout, spr_msr_gs_reg_scout, spr_msr_pr_reg_scout,
      pc_lq_event_bus_enable_reg_scout, perf_event_en_reg_scout, perf_event_data_reg_scout,
      pc_lq_event_count_mode_reg_scout
    )
  end
end
