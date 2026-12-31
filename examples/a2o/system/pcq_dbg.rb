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
# //  Description: Pervasive Core Debug/Event Bus Controls
# //
# //*****************************************************************************

# dev/verilog/work/pcq_dbg.v:38 (fixed configuration)
class PcqDbg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcq_dbg"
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
  input :pc_pc_func_slp_sl_thold_0
  input :pc_pc_sg_0
  input :func_scan_in
  output :func_scan_out
  output :debug_bus_out, width: 32
  input :debug_bus_in, width: 32
  input :rg_db_trace_bus_enable
  input :rg_db_debug_mux_ctrls, width: 11
  input :coretrace_ctrls_in, width: 4
  output :coretrace_ctrls_out, width: 4
  input :rg_db_dbg_scom, width: 12
  input :rg_db_dbg_thrctls, width: 25
  input :rg_db_dbg_ram, width: 16
  input :rg_db_dbg_fir0_err, width: 28
  input :rg_db_dbg_fir1_err, width: 20
  input :rg_db_dbg_fir2_err, width: 20
  input :rg_db_dbg_fir_misc, width: 15
  input :ct_db_dbg_ctrls, width: 15
  input :rg_db_dbg_spr, width: 8

  wire :func_siv, width: 47
  wire :func_sov, width: 47
  wire :pc_pc_func_slp_sl_thold_0_b
  wire :force_func
  wire :debug_group_0, width: 32
  wire :debug_group_1, width: 32
  wire :debug_group_2, width: 32
  wire :debug_group_3, width: 32
  wire :debug_group_4, width: 32
  wire :debug_group_5, width: 32
  wire :debug_group_6, width: 32
  wire :debug_group_7, width: 32
  wire :fir0_errors_q, width: 32
  wire :fir1_errors_q, width: 32
  wire :fir2_errors_q, width: 32
  wire :fir_xstop_err_q, width: 3
  wire :fir_lxstop_err_q, width: 3
  wire :fir_recov_err_q, width: 3
  wire :fir0_recov_err_pulse_q
  wire :fir1_recov_err_pulse_q
  wire :fir2_recov_err_pulse_q
  wire :fir_block_ram_mode_q
  wire :fir_xstop_per_thread_d, width: 2
  wire :fir_xstop_per_thread_q, width: 2
  wire :scmisc_sc_act_d
  wire :scmisc_sc_act_q
  wire :scmisc_sc_req_q
  wire :scmisc_sc_wr_q
  wire :scmisc_scaddr_predecode_d, width: 6
  wire :scmisc_scaddr_predecode_q, width: 6
  wire :scmisc_scaddr_nvld_q
  wire :scmisc_sc_wr_nvld_q
  wire :scmisc_sc_rd_nvld_q
  wire :ram_mode_q
  wire :ram_active_q, width: 2
  wire :ram_execute_q
  wire :ram_msrovren_q
  wire :ram_msrovrpr_q
  wire :ram_msrovrgs_q
  wire :ram_msrovrde_q
  wire :ram_unsupported_q
  wire :ram_instr_overrun_d
  wire :ram_instr_overrun_q
  wire :ram_interrupt_q
  wire :ram_mode_xstop_d
  wire :ram_mode_xstop_q
  wire :ram_done_q
  wire :ram_xu_ram_data_val_q
  wire :ram_fu_ram_data_val_q
  wire :ram_lq_ram_data_val_q
  wire :regs_xstop_report_ovrid
  wire :regs_dis_pwr_savings
  wire :regs_dis_overrun_chks
  wire :regs_maxRecErrCntrValue
  wire :regs_ext_debug_stop_q
  wire :regs_spattn_data_q, width: 2
  wire :regs_power_managed_q, width: 2
  wire :regs_pm_thread_stop_q, width: 2
  wire :regs_stop_dbg_event_q, width: 2
  wire :regs_stop_dbg_dnh_q, width: 2
  wire :regs_tx_stop_q, width: 2
  wire :regs_thread_running_q, width: 2
  wire :regs_tx_step_q, width: 2
  wire :regs_tx_step_done_q, width: 2
  wire :regs_tx_step_req_q, width: 2
  wire :ctrls_pmstate_q_anded
  wire :ctrls_pmstate_all_q
  wire :ctrls_power_managed_q
  wire :ctrls_pm_rvwinkled_q
  wire :ctrls_pmclkctrl_dly_q, width: 8
  wire :ctrls_dis_pwr_sav_q
  wire :ctrls_ccflush_dis_q
  wire :ctrls_raise_tholds_q
  wire :spr_cesr1_wren
  wire :spr_sramd_wren
  wire :spr_perfmon_alert_q, width: 2
  wire :spr_cesr1_is0_l2, width: 2
  wire :spr_cesr1_is1_l2, width: 2
  wire :trace_data_out_d, width: 32
  wire :trace_data_out_q, width: 32
  wire :coretrace_ctrls_out_d, width: 4
  wire :coretrace_ctrls_out_q, width: 4
  wire :ramctrl_d_mode
  wire :ramctrl_scin, width: 2
  wire :ramctrl_din, width: 2
  wire :ramctrl_scout, width: 2
  wire :ramctrl_dout, width: 2
  wire :scmisc_d_mode
  wire :scmisc_scin, width: 7
  wire :scmisc_din, width: 7
  wire :scmisc_scout, width: 7
  wire :scmisc_dout, width: 7
  wire :firmisc_d_mode
  wire :firmisc_scin, width: 2
  wire :firmisc_scout, width: 2
  wire :traceout_d_mode
  wire :traceout_scin, width: 32
  wire :traceout_scout, width: 32
  wire :coretrace_d_mode
  wire :coretrace_scin, width: 4
  wire :coretrace_scout, width: 4

  instance :debug_mux, TriDebugMux8
  port :rg_db_debug_mux_ctrls => [:debug_mux, :select_bits]
  port :debug_group_0 => [:debug_mux, :dbg_group0]
  port :debug_group_1 => [:debug_mux, :dbg_group1]
  port :debug_group_2 => [:debug_mux, :dbg_group2]
  port :debug_group_3 => [:debug_mux, :dbg_group3]
  port :debug_group_4 => [:debug_mux, :dbg_group4]
  port :debug_group_5 => [:debug_mux, :dbg_group5]
  port :debug_group_6 => [:debug_mux, :dbg_group6]
  port :debug_group_7 => [:debug_mux, :dbg_group7]
  port :debug_bus_in => [:debug_mux, :trace_data_in]
  port [:debug_mux, :trace_data_out] => :trace_data_out_d
  port :coretrace_ctrls_in => [:debug_mux, :coretrace_ctrls_in]
  port [:debug_mux, :coretrace_ctrls_out] => :coretrace_ctrls_out_d

  instance :ramctrl, TriRlmregP13
  port :vdd => [:ramctrl, :vd]
  port :gnd => [:ramctrl, :gd]
  port :clk => [:ramctrl, :clk]
  port :rst => [:ramctrl, :rst]
  port :rg_db_trace_bus_enable => [:ramctrl, :act]
  port :force_func => [:ramctrl, :force_t]
  port :pc_pc_func_slp_sl_thold_0_b => [:ramctrl, :thold_b]
  port :ramctrl_d_mode => [:ramctrl, :d_mode]
  port :pc_pc_sg_0 => [:ramctrl, :sg]
  port :lcb_delay_lclkr_dc => [:ramctrl, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:ramctrl, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ramctrl, :mpw2_b]
  port :ramctrl_scin => [:ramctrl, :scin]
  port :ramctrl_din => [:ramctrl, :din]
  port [:ramctrl, :scout] => :ramctrl_scout
  port [:ramctrl, :dout] => :ramctrl_dout

  instance :scmisc, TriRlmregP31
  port :vdd => [:scmisc, :vd]
  port :gnd => [:scmisc, :gd]
  port :clk => [:scmisc, :clk]
  port :rst => [:scmisc, :rst]
  port :rg_db_trace_bus_enable => [:scmisc, :act]
  port :force_func => [:scmisc, :force_t]
  port :pc_pc_func_slp_sl_thold_0_b => [:scmisc, :thold_b]
  port :scmisc_d_mode => [:scmisc, :d_mode]
  port :pc_pc_sg_0 => [:scmisc, :sg]
  port :lcb_delay_lclkr_dc => [:scmisc, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:scmisc, :mpw1_b]
  port :lcb_mpw2_dc_b => [:scmisc, :mpw2_b]
  port :scmisc_scin => [:scmisc, :scin]
  port :scmisc_din => [:scmisc, :din]
  port [:scmisc, :scout] => :scmisc_scout
  port [:scmisc, :dout] => :scmisc_dout

  instance :firmisc, TriRlmregP13
  port :vdd => [:firmisc, :vd]
  port :gnd => [:firmisc, :gd]
  port :clk => [:firmisc, :clk]
  port :rst => [:firmisc, :rst]
  port :rg_db_trace_bus_enable => [:firmisc, :act]
  port :force_func => [:firmisc, :force_t]
  port :pc_pc_func_slp_sl_thold_0_b => [:firmisc, :thold_b]
  port :firmisc_d_mode => [:firmisc, :d_mode]
  port :pc_pc_sg_0 => [:firmisc, :sg]
  port :lcb_delay_lclkr_dc => [:firmisc, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:firmisc, :mpw1_b]
  port :lcb_mpw2_dc_b => [:firmisc, :mpw2_b]
  port :firmisc_scin => [:firmisc, :scin]
  port :fir_xstop_per_thread_d => [:firmisc, :din]
  port [:firmisc, :scout] => :firmisc_scout
  port [:firmisc, :dout] => :fir_xstop_per_thread_q

  instance :traceout, TriRlmregP26
  port :vdd => [:traceout, :vd]
  port :gnd => [:traceout, :gd]
  port :clk => [:traceout, :clk]
  port :rst => [:traceout, :rst]
  port :rg_db_trace_bus_enable => [:traceout, :act]
  port :force_func => [:traceout, :force_t]
  port :pc_pc_func_slp_sl_thold_0_b => [:traceout, :thold_b]
  port :traceout_d_mode => [:traceout, :d_mode]
  port :pc_pc_sg_0 => [:traceout, :sg]
  port :lcb_delay_lclkr_dc => [:traceout, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:traceout, :mpw1_b]
  port :lcb_mpw2_dc_b => [:traceout, :mpw2_b]
  port :traceout_scin => [:traceout, :scin]
  port :trace_data_out_d => [:traceout, :din]
  port [:traceout, :scout] => :traceout_scout
  port [:traceout, :dout] => :trace_data_out_q

  instance :coretrace, TriRlmregP14
  port :vdd => [:coretrace, :vd]
  port :gnd => [:coretrace, :gd]
  port :clk => [:coretrace, :clk]
  port :rst => [:coretrace, :rst]
  port :rg_db_trace_bus_enable => [:coretrace, :act]
  port :force_func => [:coretrace, :force_t]
  port :pc_pc_func_slp_sl_thold_0_b => [:coretrace, :thold_b]
  port :coretrace_d_mode => [:coretrace, :d_mode]
  port :pc_pc_sg_0 => [:coretrace, :sg]
  port :lcb_delay_lclkr_dc => [:coretrace, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:coretrace, :mpw1_b]
  port :lcb_mpw2_dc_b => [:coretrace, :mpw2_b]
  port :coretrace_scin => [:coretrace, :scin]
  port :coretrace_ctrls_out_d => [:coretrace, :din]
  port [:coretrace, :scout] => :coretrace_scout
  port [:coretrace, :dout] => :coretrace_ctrls_out_q

  instance :lcbor_func0, TriLcbor
  port :lcb_clkoff_dc_b => [:lcbor_func0, :clkoff_b]
  port :pc_pc_func_slp_sl_thold_0 => [:lcbor_func0, :thold]
  port :pc_pc_sg_0 => [:lcbor_func0, :sg]
  port :lcb_act_dis_dc => [:lcbor_func0, :act_dis]
  port [:lcbor_func0, :force_t] => :force_func
  port [:lcbor_func0, :thold_b] => :pc_pc_func_slp_sl_thold_0_b

  behavior do
    fir0_errors_q <= cat(rg_db_dbg_fir0_err, lit(0, width: 1).replicate(4))
    fir1_errors_q <= cat(rg_db_dbg_fir1_err, lit(0, width: 1).replicate(12))
    fir2_errors_q <= cat(rg_db_dbg_fir2_err, lit(0, width: 1).replicate(12))
    fir_xstop_err_q <= rg_db_dbg_fir_misc[14..12]
    fir_lxstop_err_q <= rg_db_dbg_fir_misc[11..9]
    fir_recov_err_q <= rg_db_dbg_fir_misc[8..6]
    fir0_recov_err_pulse_q <= rg_db_dbg_fir_misc[5]
    fir1_recov_err_pulse_q <= rg_db_dbg_fir_misc[4]
    fir2_recov_err_pulse_q <= rg_db_dbg_fir_misc[3]
    fir_block_ram_mode_q <= rg_db_dbg_fir_misc[2]
    fir_xstop_per_thread_d <= rg_db_dbg_fir_misc[1..0]
    scmisc_sc_act_d <= rg_db_dbg_scom[11]
    scmisc_sc_req_q <= rg_db_dbg_scom[10]
    scmisc_sc_wr_q <= rg_db_dbg_scom[9]
    scmisc_scaddr_predecode_d <= rg_db_dbg_scom[8..3]
    scmisc_scaddr_nvld_q <= rg_db_dbg_scom[2]
    scmisc_sc_wr_nvld_q <= rg_db_dbg_scom[1]
    scmisc_sc_rd_nvld_q <= rg_db_dbg_scom[0]
    ram_mode_q <= rg_db_dbg_ram[15]
    ram_active_q <= rg_db_dbg_ram[14..13]
    ram_execute_q <= rg_db_dbg_ram[12]
    ram_msrovren_q <= rg_db_dbg_ram[11]
    ram_msrovrpr_q <= rg_db_dbg_ram[10]
    ram_msrovrgs_q <= rg_db_dbg_ram[9]
    ram_msrovrde_q <= rg_db_dbg_ram[8]
    ram_unsupported_q <= rg_db_dbg_ram[7]
    ram_instr_overrun_d <= rg_db_dbg_ram[6]
    ram_interrupt_q <= rg_db_dbg_ram[5]
    ram_mode_xstop_d <= rg_db_dbg_ram[4]
    ram_done_q <= rg_db_dbg_ram[3]
    ram_xu_ram_data_val_q <= rg_db_dbg_ram[2]
    ram_fu_ram_data_val_q <= rg_db_dbg_ram[1]
    ram_lq_ram_data_val_q <= rg_db_dbg_ram[0]
    regs_xstop_report_ovrid <= rg_db_dbg_thrctls[24]
    regs_dis_pwr_savings <= rg_db_dbg_thrctls[23]
    regs_dis_overrun_chks <= rg_db_dbg_thrctls[22]
    regs_maxRecErrCntrValue <= rg_db_dbg_thrctls[21]
    regs_ext_debug_stop_q <= rg_db_dbg_thrctls[20]
    regs_spattn_data_q <= rg_db_dbg_thrctls[19..18]
    regs_power_managed_q <= rg_db_dbg_thrctls[17..16]
    regs_pm_thread_stop_q <= rg_db_dbg_thrctls[15..14]
    regs_stop_dbg_event_q <= rg_db_dbg_thrctls[13..12]
    regs_stop_dbg_dnh_q <= rg_db_dbg_thrctls[11..10]
    regs_tx_stop_q <= rg_db_dbg_thrctls[9..8]
    regs_thread_running_q <= rg_db_dbg_thrctls[7..6]
    regs_tx_step_q <= rg_db_dbg_thrctls[5..4]
    regs_tx_step_done_q <= rg_db_dbg_thrctls[3..2]
    regs_tx_step_req_q <= rg_db_dbg_thrctls[1..0]
    ctrls_pmstate_q_anded <= ct_db_dbg_ctrls[14]
    ctrls_pmstate_all_q <= ct_db_dbg_ctrls[13]
    ctrls_power_managed_q <= ct_db_dbg_ctrls[12]
    ctrls_pm_rvwinkled_q <= ct_db_dbg_ctrls[11]
    ctrls_pmclkctrl_dly_q <= ct_db_dbg_ctrls[10..3]
    ctrls_dis_pwr_sav_q <= ct_db_dbg_ctrls[2]
    ctrls_ccflush_dis_q <= ct_db_dbg_ctrls[1]
    ctrls_raise_tholds_q <= ct_db_dbg_ctrls[0]
    spr_cesr1_wren <= rg_db_dbg_spr[7]
    spr_sramd_wren <= rg_db_dbg_spr[6]
    spr_perfmon_alert_q <= rg_db_dbg_spr[5..4]
    spr_cesr1_is0_l2 <= rg_db_dbg_spr[3..2]
    spr_cesr1_is1_l2 <= rg_db_dbg_spr[1..0]
    debug_group_0 <= fir0_errors_q
    debug_group_1 <= fir1_errors_q
    debug_group_2 <= fir2_errors_q
    debug_group_3 <= cat(
      fir_recov_err_q, fir_xstop_err_q, fir_lxstop_err_q, fir_xstop_per_thread_q,
      fir_block_ram_mode_q, fir0_recov_err_pulse_q, fir1_recov_err_pulse_q, fir2_recov_err_pulse_q,
      scmisc_sc_act_q, scmisc_sc_req_q, scmisc_sc_wr_q, scmisc_scaddr_nvld_q, scmisc_sc_wr_nvld_q,
      scmisc_sc_rd_nvld_q, scmisc_scaddr_predecode_q, lit(0, width: 5)
    )
    debug_group_4 <= cat(
      regs_maxRecErrCntrValue, regs_xstop_report_ovrid, regs_spattn_data_q, regs_ext_debug_stop_q,
      regs_stop_dbg_event_q, regs_stop_dbg_dnh_q, regs_pm_thread_stop_q, regs_thread_running_q,
      regs_power_managed_q, regs_dis_pwr_savings, regs_tx_stop_q, regs_tx_step_q, regs_tx_step_done_q,
      regs_tx_step_req_q, spr_perfmon_alert_q, spr_cesr1_is0_l2, spr_cesr1_is1_l2, spr_sramd_wren,
      spr_cesr1_wren
    )
    debug_group_5 <= cat(
      ctrls_pmstate_q_anded, ctrls_pmstate_all_q, ctrls_power_managed_q, ctrls_pm_rvwinkled_q,
      ctrls_pmclkctrl_dly_q, ctrls_dis_pwr_sav_q, ctrls_ccflush_dis_q, ctrls_raise_tholds_q,
      regs_dis_overrun_chks, ram_mode_q, ram_active_q, ram_execute_q, ram_done_q,
      ram_xu_ram_data_val_q, ram_fu_ram_data_val_q, ram_lq_ram_data_val_q, ram_msrovren_q,
      ram_msrovrpr_q, ram_msrovrgs_q, ram_msrovrde_q, ram_unsupported_q, ram_instr_overrun_q,
      ram_interrupt_q, ram_mode_xstop_q
    )
    debug_group_6 <= lit(0, width: 32)
    debug_group_7 <= lit(0, width: 32)
    debug_bus_out <= trace_data_out_q
    coretrace_ctrls_out <= coretrace_ctrls_out_q
    func_siv <= cat(
      func_scan_in,
      cat(ramctrl_scout, scmisc_scout, firmisc_scout, traceout_scout, coretrace_scout[3..1])
    )
    func_scan_out <= (coretrace_scout[0] & scan_dis_dc_b)
    ramctrl_d_mode <= lit(0, width: 1)
    ramctrl_scin <= cat(func_scan_in, ramctrl_scout[1])
    ramctrl_din <= cat(ram_instr_overrun_d, ram_mode_xstop_d)
    ram_mode_xstop_q <= ramctrl_dout[0]
    ram_instr_overrun_q <= ramctrl_dout[1]
    scmisc_d_mode <= lit(0, width: 1)
    scmisc_scin <= cat(ramctrl_scout[0], scmisc_scout[6..1])
    scmisc_din <= cat(scmisc_sc_act_d, scmisc_scaddr_predecode_d)
    scmisc_scaddr_predecode_q <= scmisc_dout[5..0]
    scmisc_sc_act_q <= scmisc_dout[6]
    firmisc_d_mode <= lit(0, width: 1)
    firmisc_scin <= cat(scmisc_scout[0], firmisc_scout[1])
    traceout_d_mode <= lit(0, width: 1)
    traceout_scin <= cat(firmisc_scout[0], traceout_scout[31..1])
    coretrace_d_mode <= lit(0, width: 1)
    coretrace_scin <= cat(traceout_scout[0], coretrace_scout[3..1])
    func_sov <= cat(ramctrl_scout, scmisc_scout, firmisc_scout, traceout_scout, coretrace_scout)
  end
end
