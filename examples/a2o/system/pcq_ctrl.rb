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
# //  Description: Pervasive Core Thread Controls
# //
# //*****************************************************************************

# dev/verilog/work/pcq_ctrl.v:38 (fixed configuration)
class PcqCtrl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcq_ctrl"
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
  output :pc_lq_init_reset
  output :pc_iu_init_reset
  output :ct_rg_hold_during_init
  output :ct_rg_power_managed
  output :ac_an_power_managed
  output :ac_an_rvwinkle_mode
  output :pc_xu_pm_hold_thread
  output :ct_ck_pm_ccflush_disable
  output :ct_ck_pm_raise_tholds
  input :rg_ct_dis_pwr_savings
  input :xu_pc_spr_ccr0_pme, width: 2
  input :xu_pc_spr_ccr0_we
  output :dbg_ctrls, width: 15

  wire :tiup
  wire :func_siv, width: 35
  wire :func_sov, width: 35
  wire :pc_pc_func_slp_sl_thold_0_b
  wire :force_funcslp
  wire :initcntr_enabled
  wire :spr_ccr0_pme_q, width: 2
  wire :spr_ccr0_we_q
  wire :pm_sleep_enable
  wire :pm_rvw_enable
  wire :thread_stopped
  wire :pmstate_q_anded
  wire :holdcntr_d, width: 3
  wire :holdcntr_q, width: 3
  wire :initcntr_d, width: 9
  wire :initcntr_q, width: 9
  wire :init_active_d
  wire :init_active_q
  wire :initerat_d
  wire :initerat_q
  wire :pmstate_enab
  wire :pmstate_d
  wire :pmstate_q
  wire :pmstate_all_d
  wire :pmstate_all_q
  wire :pmclkctrl_dly_d, width: 8
  wire :pmclkctrl_dly_q, width: 8
  wire :power_managed_d
  wire :power_managed_q
  wire :rvwinkled_d
  wire :rvwinkled_q
  wire :pm_ccflush_disable_int
  wire :pm_raise_tholds_int
  wire :spare_ctrl_wrapped_q, width: 6
  wire :initactive_d_mode
  wire :initactive_scin
  wire :initactive_scout
  wire :holdcntr_d_mode
  wire :holdcntr_scin, width: 3
  wire :holdcntr_scout, width: 3
  wire :initcntr_d_mode
  wire :initcntr_scin, width: 9
  wire :initcntr_scout, width: 9
  wire :initerat_d_mode
  wire :initerat_scin
  wire :initerat_scout
  wire :pmctrls_t0_d_mode
  wire :pmctrls_t0_scin, width: 15
  wire :pmctrls_t0_din, width: 15
  wire :pmctrls_t0_scout, width: 15
  wire :pmctrls_t0_dout, width: 15
  wire :sparectrl_d_mode
  wire :sparectrl_scin, width: 6
  wire :sparectrl_scout, width: 6

  instance :initactive, TriRlmlatchP136
  port :vdd => [:initactive, :vd]
  port :gnd => [:initactive, :gd]
  port :clk => [:initactive, :clk]
  port :rst => [:initactive, :rst]
  port :tiup => [:initactive, :act]
  port :force_funcslp => [:initactive, :force_t]
  port :pc_pc_func_slp_sl_thold_0_b => [:initactive, :thold_b]
  port :initactive_d_mode => [:initactive, :d_mode]
  port :pc_pc_sg_0 => [:initactive, :sg]
  port :lcb_delay_lclkr_dc => [:initactive, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:initactive, :mpw1_b]
  port :lcb_mpw2_dc_b => [:initactive, :mpw2_b]
  port :initactive_scin => [:initactive, :scin]
  port :init_active_d => [:initactive, :din]
  port [:initactive, :scout] => :initactive_scout
  port [:initactive, :dout] => :init_active_q

  instance :holdcntr, TriRlmregP22
  port :vdd => [:holdcntr, :vd]
  port :gnd => [:holdcntr, :gd]
  port :clk => [:holdcntr, :clk]
  port :rst => [:holdcntr, :rst]
  port :initcntr_enabled => [:holdcntr, :act]
  port :force_funcslp => [:holdcntr, :force_t]
  port :pc_pc_func_slp_sl_thold_0_b => [:holdcntr, :thold_b]
  port :holdcntr_d_mode => [:holdcntr, :d_mode]
  port :pc_pc_sg_0 => [:holdcntr, :sg]
  port :lcb_delay_lclkr_dc => [:holdcntr, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:holdcntr, :mpw1_b]
  port :lcb_mpw2_dc_b => [:holdcntr, :mpw2_b]
  port :holdcntr_scin => [:holdcntr, :scin]
  port :holdcntr_d => [:holdcntr, :din]
  port [:holdcntr, :scout] => :holdcntr_scout
  port [:holdcntr, :dout] => :holdcntr_q

  instance :initcntr, TriRlmregP257
  port :vdd => [:initcntr, :vd]
  port :gnd => [:initcntr, :gd]
  port :clk => [:initcntr, :clk]
  port :rst => [:initcntr, :rst]
  port :initcntr_enabled => [:initcntr, :act]
  port :force_funcslp => [:initcntr, :force_t]
  port :pc_pc_func_slp_sl_thold_0_b => [:initcntr, :thold_b]
  port :initcntr_d_mode => [:initcntr, :d_mode]
  port :pc_pc_sg_0 => [:initcntr, :sg]
  port :lcb_delay_lclkr_dc => [:initcntr, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:initcntr, :mpw1_b]
  port :lcb_mpw2_dc_b => [:initcntr, :mpw2_b]
  port :initcntr_scin => [:initcntr, :scin]
  port :initcntr_d => [:initcntr, :din]
  port [:initcntr, :scout] => :initcntr_scout
  port [:initcntr, :dout] => :initcntr_q

  instance :initerat, TriRlmlatchP
  port :vdd => [:initerat, :vd]
  port :gnd => [:initerat, :gd]
  port :clk => [:initerat, :clk]
  port :rst => [:initerat, :rst]
  port :initcntr_enabled => [:initerat, :act]
  port :force_funcslp => [:initerat, :force_t]
  port :pc_pc_func_slp_sl_thold_0_b => [:initerat, :thold_b]
  port :initerat_d_mode => [:initerat, :d_mode]
  port :pc_pc_sg_0 => [:initerat, :sg]
  port :lcb_delay_lclkr_dc => [:initerat, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:initerat, :mpw1_b]
  port :lcb_mpw2_dc_b => [:initerat, :mpw2_b]
  port :initerat_scin => [:initerat, :scin]
  port :initerat_d => [:initerat, :din]
  port [:initerat, :scout] => :initerat_scout
  port [:initerat, :dout] => :initerat_q

  instance :pmctrls_t0, TriRlmregP159
  port :vdd => [:pmctrls_t0, :vd]
  port :gnd => [:pmctrls_t0, :gd]
  port :clk => [:pmctrls_t0, :clk]
  port :rst => [:pmctrls_t0, :rst]
  port :tiup => [:pmctrls_t0, :act]
  port :force_funcslp => [:pmctrls_t0, :force_t]
  port :pc_pc_func_slp_sl_thold_0_b => [:pmctrls_t0, :thold_b]
  port :pmctrls_t0_d_mode => [:pmctrls_t0, :d_mode]
  port :pc_pc_sg_0 => [:pmctrls_t0, :sg]
  port :lcb_delay_lclkr_dc => [:pmctrls_t0, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:pmctrls_t0, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pmctrls_t0, :mpw2_b]
  port :pmctrls_t0_scin => [:pmctrls_t0, :scin]
  port :pmctrls_t0_din => [:pmctrls_t0, :din]
  port [:pmctrls_t0, :scout] => :pmctrls_t0_scout
  port [:pmctrls_t0, :dout] => :pmctrls_t0_dout

  instance :sparectrl, TriRlmregP3
  port :vdd => [:sparectrl, :vd]
  port :gnd => [:sparectrl, :gd]
  port :clk => [:sparectrl, :clk]
  port :rst => [:sparectrl, :rst]
  port :tiup => [:sparectrl, :act]
  port :force_funcslp => [:sparectrl, :force_t]
  port :pc_pc_func_slp_sl_thold_0_b => [:sparectrl, :thold_b]
  port :sparectrl_d_mode => [:sparectrl, :d_mode]
  port :pc_pc_sg_0 => [:sparectrl, :sg]
  port :lcb_delay_lclkr_dc => [:sparectrl, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:sparectrl, :mpw1_b]
  port :lcb_mpw2_dc_b => [:sparectrl, :mpw2_b]
  port :sparectrl_scin => [:sparectrl, :scin]
  port :spare_ctrl_wrapped_q => [:sparectrl, :din]
  port [:sparectrl, :scout] => :sparectrl_scout
  port [:sparectrl, :dout] => :spare_ctrl_wrapped_q

  instance :lcbor_funcslp, TriLcbor
  port :lcb_clkoff_dc_b => [:lcbor_funcslp, :clkoff_b]
  port :pc_pc_func_slp_sl_thold_0 => [:lcbor_funcslp, :thold]
  port :pc_pc_sg_0 => [:lcbor_funcslp, :sg]
  port :lcb_act_dis_dc => [:lcbor_funcslp, :act_dis]
  port [:lcbor_funcslp, :force_t] => :force_funcslp
  port [:lcbor_funcslp, :thold_b] => :pc_pc_func_slp_sl_thold_0_b

  behavior do
    tiup <= lit(1, width: 1)
    _holdcntr_d_1 = mux((holdcntr_q.resize(32) == lit(7, width: 32)), lit(7, width: 32), (holdcntr_q.resize(32) + lit(1, width: 32)).resize(32))
    holdcntr_d <= mux((init_active_q == lit(0, width: 1)), lit(0, width: 32), _holdcntr_d_1).resize(3)
    initcntr_enabled <= (init_active_q | reduce_or(holdcntr_q))
    _initcntr_d_2 = mux((initcntr_q.resize(32) == lit(0, width: 32)), lit(0, width: 32), (initcntr_q.resize(32) - lit(1, width: 32)))
    initcntr_d <= mux((holdcntr_q.resize(32) != lit(7, width: 32)), initcntr_q.resize(32), _initcntr_d_2).resize(9)
    initerat_d <= mux((holdcntr_q.resize(32) < lit(6, width: 32)), lit(0, width: 1), reduce_or(initcntr_q))
    init_active_d <= mux((initcntr_q.resize(32) == lit(0, width: 32)), lit(0, width: 1), init_active_q)
    pm_sleep_enable <= ((~spr_ccr0_pme_q[1]) & spr_ccr0_pme_q[0])
    pm_rvw_enable <= (spr_ccr0_pme_q[1] & (~spr_ccr0_pme_q[0]))
    thread_stopped <= spr_ccr0_we_q
    pmstate_enab <= ((pm_sleep_enable | pm_rvw_enable) & (~initcntr_enabled))
    pmstate_d <= (pmstate_enab.replicate(1) & thread_stopped)
    pmstate_q_anded <= reduce_and(pmstate_q)
    pmstate_all_d <= (((~pmclkctrl_dly_q[0]) & (pmstate_q_anded | pmstate_all_q)) | (pmstate_q_anded & pmstate_all_q))
    power_managed_d <= (pmstate_all_d | pmclkctrl_dly_q[1])
    rvwinkled_d <= ((pmstate_all_d | pmclkctrl_dly_q[1]) & pm_rvw_enable)
    pmclkctrl_dly_d <= cat(pmstate_all_q, pmclkctrl_dly_q[7..1])
    ct_rg_hold_during_init <= init_active_q
    pc_iu_init_reset <= initerat_q
    pc_lq_init_reset <= initerat_q
    ct_rg_power_managed <= pmstate_q
    ac_an_rvwinkle_mode <= rvwinkled_q
    ac_an_power_managed <= power_managed_q
    pc_xu_pm_hold_thread <= power_managed_q
    pm_ccflush_disable_int <= (pmstate_all_q | pmclkctrl_dly_q[0])
    ct_ck_pm_ccflush_disable <= (pm_ccflush_disable_int & (~rg_ct_dis_pwr_savings))
    pm_raise_tholds_int <= (pmstate_all_q & pmclkctrl_dly_q[0])
    ct_ck_pm_raise_tholds <= (pm_raise_tholds_int & (~rg_ct_dis_pwr_savings))
    dbg_ctrls <= cat(
      pmstate_q_anded, pmstate_all_q, power_managed_q, rvwinkled_q, pmclkctrl_dly_q,
      rg_ct_dis_pwr_savings, pm_ccflush_disable_int, pm_raise_tholds_int
    )
    _func_siv_3 = cat(
      initactive_scout, holdcntr_scout, initcntr_scout, initerat_scout, pmctrls_t0_scout,
      sparectrl_scout[5..1]
    )
    func_siv <= cat(func_scan_in, _func_siv_3)
    func_scan_out <= (sparectrl_scout[0] & scan_dis_dc_b)
    initactive_d_mode <= lit(0, width: 1)
    initactive_scin <= func_scan_in
    holdcntr_d_mode <= lit(0, width: 1)
    holdcntr_scin <= cat(initactive_scout, holdcntr_scout[2..1])
    initcntr_d_mode <= lit(0, width: 1)
    initcntr_scin <= cat(holdcntr_scout[0], initcntr_scout[8..1])
    initerat_d_mode <= lit(0, width: 1)
    initerat_scin <= initcntr_scout[0]
    pmctrls_t0_d_mode <= lit(0, width: 1)
    pmctrls_t0_scin <= cat(initerat_scout, pmctrls_t0_scout[14..1])
    pmctrls_t0_din <= cat(
      pmclkctrl_dly_d, xu_pc_spr_ccr0_pme, xu_pc_spr_ccr0_we, pmstate_d, pmstate_all_d, rvwinkled_d,
      power_managed_d
    )
    power_managed_q <= pmctrls_t0_dout[0]
    rvwinkled_q <= pmctrls_t0_dout[1]
    pmstate_all_q <= pmctrls_t0_dout[2]
    pmstate_q <= pmctrls_t0_dout[3]
    spr_ccr0_we_q <= pmctrls_t0_dout[4]
    spr_ccr0_pme_q <= pmctrls_t0_dout[6..5]
    pmclkctrl_dly_q <= pmctrls_t0_dout[14..7]
    sparectrl_d_mode <= lit(0, width: 1)
    sparectrl_scin <= cat(pmctrls_t0_scout[0], sparectrl_scout[5..1])
    func_sov <= cat(
      initactive_scout, holdcntr_scout, initcntr_scout, initerat_scout, pmctrls_t0_scout,
      sparectrl_scout
    )
  end
end
