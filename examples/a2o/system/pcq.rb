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
# //  Description: Pervasive Core Unit
# //
# //*****************************************************************************

# dev/verilog/work/pcq.v:38 (fixed configuration)
class Pcq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcq"
  end

  input :clk
  input :rst
  input :an_ac_scom_sat_id, width: 4
  input :an_ac_scom_dch
  input :an_ac_scom_cch
  output :ac_an_scom_dch
  output :ac_an_scom_cch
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
  output :ac_an_special_attn
  output :ac_an_checkstop, width: 3
  output :ac_an_local_checkstop, width: 3
  output :ac_an_recov_err, width: 3
  output :ac_an_trace_error
  output :ac_an_livelock_active
  input :an_ac_checkstop
  input :fu_pc_err_regfile_parity
  input :fu_pc_err_regfile_ue
  input :iu_pc_err_icache_parity
  input :iu_pc_err_icachedir_parity
  input :iu_pc_err_icachedir_multihit
  input :iu_pc_err_ierat_parity
  input :iu_pc_err_ierat_multihit
  input :iu_pc_err_btb_parity
  input :iu_pc_err_cpArray_parity
  input :iu_pc_err_ucode_illegal
  input :iu_pc_err_mchk_disabled
  input :iu_pc_err_debug_event
  input :lq_pc_err_dcache_parity
  input :lq_pc_err_dcachedir_ldp_parity
  input :lq_pc_err_dcachedir_stp_parity
  input :lq_pc_err_dcachedir_ldp_multihit
  input :lq_pc_err_dcachedir_stp_multihit
  input :lq_pc_err_derat_parity
  input :lq_pc_err_derat_multihit
  input :lq_pc_err_l2intrf_ecc
  input :lq_pc_err_l2intrf_ue
  input :lq_pc_err_invld_reld
  input :lq_pc_err_l2credit_overrun
  input :lq_pc_err_regfile_parity
  input :lq_pc_err_regfile_ue
  input :lq_pc_err_prefetcher_parity
  input :lq_pc_err_relq_parity
  input :mm_pc_err_tlb_parity
  input :mm_pc_err_tlb_multihit
  input :mm_pc_err_tlb_lru_parity
  input :mm_pc_err_local_snoop_reject
  input :xu_pc_err_sprg_ecc
  input :xu_pc_err_sprg_ue
  input :xu_pc_err_regfile_parity
  input :xu_pc_err_regfile_ue
  input :xu_pc_err_llbust_attempt
  input :xu_pc_err_llbust_failed
  input :xu_pc_err_wdt_reset
  input :iu_pc_err_attention_instr
  output :pc_iu_inj_icache_parity
  output :pc_iu_inj_icachedir_parity
  output :pc_iu_inj_icachedir_multihit
  output :pc_lq_inj_dcache_parity
  output :pc_lq_inj_dcachedir_ldp_parity
  output :pc_lq_inj_dcachedir_stp_parity
  output :pc_lq_inj_dcachedir_ldp_multihit
  output :pc_lq_inj_dcachedir_stp_multihit
  output :pc_lq_inj_prefetcher_parity
  output :pc_lq_inj_relq_parity
  output :pc_xu_inj_sprg_ecc
  output :pc_fx0_inj_regfile_parity
  output :pc_fx1_inj_regfile_parity
  output :pc_lq_inj_regfile_parity
  output :pc_fu_inj_regfile_parity
  output :pc_xu_inj_llbust_attempt
  output :pc_xu_inj_llbust_failed
  output :pc_iu_inj_cpArray_parity
  input :iu_pc_quiesce
  input :iu_pc_icache_quiesce
  input :lq_pc_ldq_quiesce
  input :lq_pc_stq_quiesce
  input :lq_pc_pfetch_quiesce
  input :mm_pc_tlb_req_quiesce
  input :mm_pc_tlb_ctl_quiesce
  input :mm_pc_htw_quiesce
  input :mm_pc_inval_quiesce
  input :iu_pc_fx0_credit_ok
  input :iu_pc_fx1_credit_ok
  input :iu_pc_axu0_credit_ok
  input :iu_pc_axu1_credit_ok
  input :iu_pc_lq_credit_ok
  input :iu_pc_sq_credit_ok
  output :pc_iu_ram_instr, width: 32
  output :pc_iu_ram_instr_ext, width: 4
  output :pc_iu_ram_active
  output :pc_iu_ram_execute
  input :iu_pc_ram_done
  input :iu_pc_ram_interrupt
  input :iu_pc_ram_unsupported
  output :pc_xu_ram_active
  input :xu_pc_ram_data_val
  input :xu_pc_ram_data, width: 64
  output :pc_fu_ram_active
  input :fu_pc_ram_data_val
  input :fu_pc_ram_data, width: 64
  output :pc_lq_ram_active
  input :lq_pc_ram_data_val
  input :lq_pc_ram_data, width: 64
  output :pc_xu_msrovride_enab
  output :pc_xu_msrovride_pr
  output :pc_xu_msrovride_gs
  output :pc_xu_msrovride_de
  output :pc_iu_ram_force_cmplt
  output :pc_iu_ram_flush_thread
  input :xu_pc_running
  input :iu_pc_stop_dbg_event
  input :xu_pc_stop_dnh_instr
  input :iu_pc_step_done
  output :pc_iu_stop
  output :pc_iu_step
  output :pc_xu_extirpts_dis_on_stop
  output :pc_xu_timebase_dis_on_stop
  output :pc_xu_decrem_dis_on_stop
  input :an_ac_debug_stop
  output :pc_iu_dbg_action, width: 3
  output :pc_iu_spr_dbcr0_edm
  output :pc_xu_spr_dbcr0_edm
  output :debug_bus_out, width: 32
  input :debug_bus_in, width: 32
  input :coretrace_ctrls_in, width: 4
  output :coretrace_ctrls_out, width: 4
  output :pc_iu_trace_bus_enable
  output :pc_fu_trace_bus_enable
  output :pc_rv_trace_bus_enable
  output :pc_mm_trace_bus_enable
  output :pc_xu_trace_bus_enable
  output :pc_lq_trace_bus_enable
  output :pc_iu_debug_mux1_ctrls, width: 11
  output :pc_iu_debug_mux2_ctrls, width: 11
  output :pc_fu_debug_mux_ctrls, width: 11
  output :pc_rv_debug_mux_ctrls, width: 11
  output :pc_mm_debug_mux_ctrls, width: 11
  output :pc_xu_debug_mux_ctrls, width: 11
  output :pc_lq_debug_mux1_ctrls, width: 11
  output :pc_lq_debug_mux2_ctrls, width: 11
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
  output :pc_lq_event_bus_seldbghi
  output :pc_lq_event_bus_seldbglo
  output :pc_iu_instr_trace_mode
  output :pc_iu_instr_trace_tid
  output :pc_lq_instr_trace_mode
  output :pc_lq_instr_trace_tid
  output :pc_xu_instr_trace_mode
  output :pc_xu_instr_trace_tid
  input :xu_pc_perfmon_alert
  output :pc_xu_spr_cesr1_pmae
  output :pc_lq_init_reset
  output :pc_iu_init_reset
  output :ac_an_pm_thread_running
  input :an_ac_pm_thread_stop
  input :an_ac_pm_fetch_halt
  output :pc_iu_pm_fetch_halt
  output :ac_an_power_managed
  output :ac_an_rvwinkle_mode
  output :pc_xu_pm_hold_thread
  input :xu_pc_spr_ccr0_pme, width: 2
  input :xu_pc_spr_ccr0_we
  input :an_ac_gsd_test_enable_dc
  input :an_ac_gsd_test_acmode_dc
  input :an_ac_ccflush_dc
  input :an_ac_ccenable_dc
  input :an_ac_lbist_en_dc
  input :an_ac_lbist_ip_dc
  input :an_ac_lbist_ac_mode_dc
  input :an_ac_scan_diag_dc
  input :an_ac_scan_dis_dc_b
  input :an_ac_rtim_sl_thold_7
  input :an_ac_func_sl_thold_7
  input :an_ac_func_nsl_thold_7
  input :an_ac_ary_nsl_thold_7
  input :an_ac_sg_7
  input :an_ac_fce_7
  input :an_ac_scan_type_dc, width: 9
  output :pc_rp_ccflush_out_dc
  output :pc_rp_gptr_sl_thold_4
  output :pc_rp_time_sl_thold_4
  output :pc_rp_repr_sl_thold_4
  output :pc_rp_abst_sl_thold_4
  output :pc_rp_abst_slp_sl_thold_4
  output :pc_rp_regf_sl_thold_4
  output :pc_rp_regf_slp_sl_thold_4
  output :pc_rp_func_sl_thold_4
  output :pc_rp_func_slp_sl_thold_4
  output :pc_rp_cfg_sl_thold_4
  output :pc_rp_cfg_slp_sl_thold_4
  output :pc_rp_func_nsl_thold_4
  output :pc_rp_func_slp_nsl_thold_4
  output :pc_rp_ary_nsl_thold_4
  output :pc_rp_ary_slp_nsl_thold_4
  output :pc_rp_rtim_sl_thold_4
  output :pc_rp_sg_4
  output :pc_rp_fce_4
  output :pc_fu_ccflush_dc
  output :pc_fu_gptr_sl_thold_3
  output :pc_fu_time_sl_thold_3
  output :pc_fu_repr_sl_thold_3
  output :pc_fu_abst_sl_thold_3
  output :pc_fu_abst_slp_sl_thold_3
  output :pc_fu_func_sl_thold_3, width: 2
  output :pc_fu_func_slp_sl_thold_3, width: 2
  output :pc_fu_cfg_sl_thold_3
  output :pc_fu_cfg_slp_sl_thold_3
  output :pc_fu_func_nsl_thold_3
  output :pc_fu_func_slp_nsl_thold_3
  output :pc_fu_ary_nsl_thold_3
  output :pc_fu_ary_slp_nsl_thold_3
  output :pc_fu_sg_3, width: 2
  output :pc_fu_fce_3
  input :gptr_scan_in
  input :ccfg_scan_in
  input :bcfg_scan_in
  input :dcfg_scan_in
  input :func_scan_in, width: 2
  output :gptr_scan_out
  output :ccfg_scan_out
  output :bcfg_scan_out
  output :dcfg_scan_out
  output :func_scan_out, width: 2

  wire :ct_db_func_scan_out
  wire :db_ss_func_scan_out
  wire :lcbctrl_gptr_scan_out
  wire :ct_rg_power_managed
  wire :ct_ck_pm_raise_tholds
  wire :ct_ck_pm_ccflush_disable
  wire :rg_ct_dis_pwr_savings
  wire :rg_ck_fast_xstop
  wire :ct_rg_hold_during_init
  wire :rg_rg_load_sramd
  wire :rg_rg_sramd_din, width: 64
  wire :d_mode_dc
  wire :clkoff_dc_b
  wire :act_dis_dc
  wire :delay_lclkr_dc, width: 5
  wire :mpw1_dc_b, width: 5
  wire :mpw2_dc_b
  wire :pc_pc_ccflush_dc
  wire :pc_pc_gptr_sl_thold_0
  wire :pc_pc_func_sl_thold_0
  wire :pc_pc_func_slp_sl_thold_0
  wire :pc_pc_cfg_sl_thold_0
  wire :pc_pc_cfg_slp_sl_thold_0
  wire :pc_pc_sg_0
  wire :sp_rg_trace_bus_enable
  wire :rg_db_trace_bus_enable
  wire :rg_db_debug_mux_ctrls, width: 11
  wire :rg_db_dbg_scom, width: 12
  wire :rg_db_dbg_thrctls, width: 25
  wire :rg_db_dbg_ram, width: 16
  wire :rg_db_dbg_fir0_err, width: 28
  wire :rg_db_dbg_fir1_err, width: 20
  wire :rg_db_dbg_fir2_err, width: 20
  wire :rg_db_dbg_fir_misc, width: 15
  wire :ct_db_dbg_ctrls, width: 15
  wire :rg_db_dbg_spr, width: 8
  wire :vdd
  wire :gnd
  wire :unused_signals
  wire :pcq_regs_lcb_mpw1_dc_b
  wire :pcq_regs_lcb_delay_lclkr_dc
  wire :pcq_regs_func_scan_in
  wire :pcq_regs_func_scan_out
  wire :pcq_ctrl_lcb_mpw1_dc_b
  wire :pcq_ctrl_lcb_delay_lclkr_dc
  wire :pcq_ctrl_func_scan_in
  wire :pcq_dbg_lcb_mpw1_dc_b
  wire :pcq_dbg_lcb_delay_lclkr_dc
  wire :pcq_spr_lcb_mpw1_dc_b
  wire :pcq_spr_lcb_delay_lclkr_dc
  wire :pcq_spr_func_scan_out
  wire :pcq_spr_slowspr_data_out, width: 64
  wire :lcbctrl_delay_lclkr_dc, width: 5
  wire :lcbctrl_mpw1_dc_b, width: 5

  instance :pcq_regs, PcqRegs
  port :vdd => [:pcq_regs, :vdd]
  port :gnd => [:pcq_regs, :gnd]
  port :clk => [:pcq_regs, :clk]
  port :rst => [:pcq_regs, :rst]
  port :an_ac_scan_dis_dc_b => [:pcq_regs, :scan_dis_dc_b]
  port :clkoff_dc_b => [:pcq_regs, :lcb_clkoff_dc_b]
  port :d_mode_dc => [:pcq_regs, :lcb_d_mode_dc]
  port :pcq_regs_lcb_mpw1_dc_b => [:pcq_regs, :lcb_mpw1_dc_b]
  port :mpw2_dc_b => [:pcq_regs, :lcb_mpw2_dc_b]
  port :pcq_regs_lcb_delay_lclkr_dc => [:pcq_regs, :lcb_delay_lclkr_dc]
  port :act_dis_dc => [:pcq_regs, :lcb_act_dis_dc]
  port :pc_pc_func_slp_sl_thold_0 => [:pcq_regs, :lcb_func_slp_sl_thold_0]
  port :pc_pc_cfg_sl_thold_0 => [:pcq_regs, :lcb_cfg_sl_thold_0]
  port :pc_pc_cfg_slp_sl_thold_0 => [:pcq_regs, :lcb_cfg_slp_sl_thold_0]
  port :pc_pc_sg_0 => [:pcq_regs, :lcb_sg_0]
  port :ccfg_scan_in => [:pcq_regs, :ccfg_scan_in]
  port :bcfg_scan_in => [:pcq_regs, :bcfg_scan_in]
  port :dcfg_scan_in => [:pcq_regs, :dcfg_scan_in]
  port :pcq_regs_func_scan_in => [:pcq_regs, :func_scan_in]
  port [:pcq_regs, :ccfg_scan_out] => :ccfg_scan_out
  port [:pcq_regs, :bcfg_scan_out] => :bcfg_scan_out
  port [:pcq_regs, :dcfg_scan_out] => :dcfg_scan_out
  port [:pcq_regs, :func_scan_out] => :pcq_regs_func_scan_out
  port :an_ac_scom_sat_id => [:pcq_regs, :an_ac_scom_sat_id]
  port :an_ac_scom_dch => [:pcq_regs, :an_ac_scom_dch]
  port :an_ac_scom_cch => [:pcq_regs, :an_ac_scom_cch]
  port [:pcq_regs, :ac_an_scom_dch] => :ac_an_scom_dch
  port [:pcq_regs, :ac_an_scom_cch] => :ac_an_scom_cch
  port [:pcq_regs, :ac_an_special_attn] => :ac_an_special_attn
  port [:pcq_regs, :ac_an_checkstop] => :ac_an_checkstop
  port [:pcq_regs, :ac_an_local_checkstop] => :ac_an_local_checkstop
  port [:pcq_regs, :ac_an_recov_err] => :ac_an_recov_err
  port [:pcq_regs, :ac_an_trace_error] => :ac_an_trace_error
  port [:pcq_regs, :rg_ck_fast_xstop] => :rg_ck_fast_xstop
  port [:pcq_regs, :ac_an_livelock_active] => :ac_an_livelock_active
  port :an_ac_checkstop => [:pcq_regs, :an_ac_checkstop]
  port :fu_pc_err_regfile_parity => [:pcq_regs, :fu_pc_err_regfile_parity]
  port :fu_pc_err_regfile_ue => [:pcq_regs, :fu_pc_err_regfile_ue]
  port :iu_pc_err_icache_parity => [:pcq_regs, :iu_pc_err_icache_parity]
  port :iu_pc_err_icachedir_parity => [:pcq_regs, :iu_pc_err_icachedir_parity]
  port :iu_pc_err_icachedir_multihit => [:pcq_regs, :iu_pc_err_icachedir_multihit]
  port :iu_pc_err_ierat_parity => [:pcq_regs, :iu_pc_err_ierat_parity]
  port :iu_pc_err_ierat_multihit => [:pcq_regs, :iu_pc_err_ierat_multihit]
  port :iu_pc_err_btb_parity => [:pcq_regs, :iu_pc_err_btb_parity]
  port :iu_pc_err_cpArray_parity => [:pcq_regs, :iu_pc_err_cpArray_parity]
  port :iu_pc_err_ucode_illegal => [:pcq_regs, :iu_pc_err_ucode_illegal]
  port :iu_pc_err_mchk_disabled => [:pcq_regs, :iu_pc_err_mchk_disabled]
  port :iu_pc_err_debug_event => [:pcq_regs, :iu_pc_err_debug_event]
  port :lq_pc_err_dcache_parity => [:pcq_regs, :lq_pc_err_dcache_parity]
  port :lq_pc_err_dcachedir_ldp_parity => [:pcq_regs, :lq_pc_err_dcachedir_ldp_parity]
  port :lq_pc_err_dcachedir_stp_parity => [:pcq_regs, :lq_pc_err_dcachedir_stp_parity]
  port :lq_pc_err_dcachedir_ldp_multihit => [:pcq_regs, :lq_pc_err_dcachedir_ldp_multihit]
  port :lq_pc_err_dcachedir_stp_multihit => [:pcq_regs, :lq_pc_err_dcachedir_stp_multihit]
  port :lq_pc_err_derat_parity => [:pcq_regs, :lq_pc_err_derat_parity]
  port :lq_pc_err_derat_multihit => [:pcq_regs, :lq_pc_err_derat_multihit]
  port :lq_pc_err_l2intrf_ecc => [:pcq_regs, :lq_pc_err_l2intrf_ecc]
  port :lq_pc_err_l2intrf_ue => [:pcq_regs, :lq_pc_err_l2intrf_ue]
  port :lq_pc_err_invld_reld => [:pcq_regs, :lq_pc_err_invld_reld]
  port :lq_pc_err_l2credit_overrun => [:pcq_regs, :lq_pc_err_l2credit_overrun]
  port :lq_pc_err_regfile_parity => [:pcq_regs, :lq_pc_err_regfile_parity]
  port :lq_pc_err_regfile_ue => [:pcq_regs, :lq_pc_err_regfile_ue]
  port :lq_pc_err_prefetcher_parity => [:pcq_regs, :lq_pc_err_prefetcher_parity]
  port :lq_pc_err_relq_parity => [:pcq_regs, :lq_pc_err_relq_parity]
  port :mm_pc_err_tlb_parity => [:pcq_regs, :mm_pc_err_tlb_parity]
  port :mm_pc_err_tlb_multihit => [:pcq_regs, :mm_pc_err_tlb_multihit]
  port :mm_pc_err_tlb_lru_parity => [:pcq_regs, :mm_pc_err_tlb_lru_parity]
  port :mm_pc_err_local_snoop_reject => [:pcq_regs, :mm_pc_err_local_snoop_reject]
  port :xu_pc_err_sprg_ecc => [:pcq_regs, :xu_pc_err_sprg_ecc]
  port :xu_pc_err_sprg_ue => [:pcq_regs, :xu_pc_err_sprg_ue]
  port :xu_pc_err_regfile_parity => [:pcq_regs, :xu_pc_err_regfile_parity]
  port :xu_pc_err_regfile_ue => [:pcq_regs, :xu_pc_err_regfile_ue]
  port :xu_pc_err_llbust_attempt => [:pcq_regs, :xu_pc_err_llbust_attempt]
  port :xu_pc_err_llbust_failed => [:pcq_regs, :xu_pc_err_llbust_failed]
  port :xu_pc_err_wdt_reset => [:pcq_regs, :xu_pc_err_wdt_reset]
  port :iu_pc_err_attention_instr => [:pcq_regs, :iu_pc_err_attention_instr]
  port [:pcq_regs, :pc_iu_inj_icache_parity] => :pc_iu_inj_icache_parity
  port [:pcq_regs, :pc_iu_inj_icachedir_parity] => :pc_iu_inj_icachedir_parity
  port [:pcq_regs, :pc_iu_inj_icachedir_multihit] => :pc_iu_inj_icachedir_multihit
  port [:pcq_regs, :pc_lq_inj_dcache_parity] => :pc_lq_inj_dcache_parity
  port [:pcq_regs, :pc_lq_inj_dcachedir_ldp_parity] => :pc_lq_inj_dcachedir_ldp_parity
  port [:pcq_regs, :pc_lq_inj_dcachedir_stp_parity] => :pc_lq_inj_dcachedir_stp_parity
  port [:pcq_regs, :pc_lq_inj_dcachedir_ldp_multihit] => :pc_lq_inj_dcachedir_ldp_multihit
  port [:pcq_regs, :pc_lq_inj_dcachedir_stp_multihit] => :pc_lq_inj_dcachedir_stp_multihit
  port [:pcq_regs, :pc_lq_inj_prefetcher_parity] => :pc_lq_inj_prefetcher_parity
  port [:pcq_regs, :pc_lq_inj_relq_parity] => :pc_lq_inj_relq_parity
  port [:pcq_regs, :pc_xu_inj_sprg_ecc] => :pc_xu_inj_sprg_ecc
  port [:pcq_regs, :pc_fx0_inj_regfile_parity] => :pc_fx0_inj_regfile_parity
  port [:pcq_regs, :pc_fx1_inj_regfile_parity] => :pc_fx1_inj_regfile_parity
  port [:pcq_regs, :pc_lq_inj_regfile_parity] => :pc_lq_inj_regfile_parity
  port [:pcq_regs, :pc_fu_inj_regfile_parity] => :pc_fu_inj_regfile_parity
  port [:pcq_regs, :pc_xu_inj_llbust_attempt] => :pc_xu_inj_llbust_attempt
  port [:pcq_regs, :pc_xu_inj_llbust_failed] => :pc_xu_inj_llbust_failed
  port [:pcq_regs, :pc_iu_inj_cpArray_parity] => :pc_iu_inj_cpArray_parity
  port :iu_pc_quiesce => [:pcq_regs, :iu_pc_quiesce]
  port :iu_pc_icache_quiesce => [:pcq_regs, :iu_pc_icache_quiesce]
  port :lq_pc_ldq_quiesce => [:pcq_regs, :lq_pc_ldq_quiesce]
  port :lq_pc_stq_quiesce => [:pcq_regs, :lq_pc_stq_quiesce]
  port :lq_pc_pfetch_quiesce => [:pcq_regs, :lq_pc_pfetch_quiesce]
  port :mm_pc_tlb_req_quiesce => [:pcq_regs, :mm_pc_tlb_req_quiesce]
  port :mm_pc_tlb_ctl_quiesce => [:pcq_regs, :mm_pc_tlb_ctl_quiesce]
  port :mm_pc_htw_quiesce => [:pcq_regs, :mm_pc_htw_quiesce]
  port :mm_pc_inval_quiesce => [:pcq_regs, :mm_pc_inval_quiesce]
  port :iu_pc_fx0_credit_ok => [:pcq_regs, :iu_pc_fx0_credit_ok]
  port :iu_pc_fx1_credit_ok => [:pcq_regs, :iu_pc_fx1_credit_ok]
  port :iu_pc_axu0_credit_ok => [:pcq_regs, :iu_pc_axu0_credit_ok]
  port :iu_pc_axu1_credit_ok => [:pcq_regs, :iu_pc_axu1_credit_ok]
  port :iu_pc_lq_credit_ok => [:pcq_regs, :iu_pc_lq_credit_ok]
  port :iu_pc_sq_credit_ok => [:pcq_regs, :iu_pc_sq_credit_ok]
  port [:pcq_regs, :pc_iu_ram_instr] => :pc_iu_ram_instr
  port [:pcq_regs, :pc_iu_ram_instr_ext] => :pc_iu_ram_instr_ext
  port [:pcq_regs, :pc_iu_ram_active] => :pc_iu_ram_active
  port [:pcq_regs, :pc_iu_ram_execute] => :pc_iu_ram_execute
  port :iu_pc_ram_done => [:pcq_regs, :iu_pc_ram_done]
  port :iu_pc_ram_interrupt => [:pcq_regs, :iu_pc_ram_interrupt]
  port :iu_pc_ram_unsupported => [:pcq_regs, :iu_pc_ram_unsupported]
  port [:pcq_regs, :pc_xu_ram_active] => :pc_xu_ram_active
  port :xu_pc_ram_data_val => [:pcq_regs, :xu_pc_ram_data_val]
  port :xu_pc_ram_data => [:pcq_regs, :xu_pc_ram_data]
  port [:pcq_regs, :pc_fu_ram_active] => :pc_fu_ram_active
  port :fu_pc_ram_data_val => [:pcq_regs, :fu_pc_ram_data_val]
  port :fu_pc_ram_data => [:pcq_regs, :fu_pc_ram_data]
  port [:pcq_regs, :pc_lq_ram_active] => :pc_lq_ram_active
  port :lq_pc_ram_data_val => [:pcq_regs, :lq_pc_ram_data_val]
  port :lq_pc_ram_data => [:pcq_regs, :lq_pc_ram_data]
  port [:pcq_regs, :pc_xu_msrovride_enab] => :pc_xu_msrovride_enab
  port [:pcq_regs, :pc_xu_msrovride_pr] => :pc_xu_msrovride_pr
  port [:pcq_regs, :pc_xu_msrovride_gs] => :pc_xu_msrovride_gs
  port [:pcq_regs, :pc_xu_msrovride_de] => :pc_xu_msrovride_de
  port [:pcq_regs, :pc_iu_ram_force_cmplt] => :pc_iu_ram_force_cmplt
  port [:pcq_regs, :pc_iu_ram_flush_thread] => :pc_iu_ram_flush_thread
  port [:pcq_regs, :rg_rg_load_sramd] => :rg_rg_load_sramd
  port [:pcq_regs, :rg_rg_sramd_din] => :rg_rg_sramd_din
  port [:pcq_regs, :ac_an_pm_thread_running] => :ac_an_pm_thread_running
  port [:pcq_regs, :pc_iu_stop] => :pc_iu_stop
  port [:pcq_regs, :pc_iu_step] => :pc_iu_step
  port [:pcq_regs, :pc_iu_dbg_action] => :pc_iu_dbg_action
  port [:pcq_regs, :pc_iu_spr_dbcr0_edm] => :pc_iu_spr_dbcr0_edm
  port [:pcq_regs, :pc_xu_spr_dbcr0_edm] => :pc_xu_spr_dbcr0_edm
  port :xu_pc_running => [:pcq_regs, :xu_pc_running]
  port :iu_pc_stop_dbg_event => [:pcq_regs, :iu_pc_stop_dbg_event]
  port :xu_pc_stop_dnh_instr => [:pcq_regs, :xu_pc_stop_dnh_instr]
  port :iu_pc_step_done => [:pcq_regs, :iu_pc_step_done]
  port :an_ac_pm_thread_stop => [:pcq_regs, :an_ac_pm_thread_stop]
  port :an_ac_pm_fetch_halt => [:pcq_regs, :an_ac_pm_fetch_halt]
  port [:pcq_regs, :pc_iu_pm_fetch_halt] => :pc_iu_pm_fetch_halt
  port :ct_rg_power_managed => [:pcq_regs, :ct_rg_power_managed]
  port :ct_rg_hold_during_init => [:pcq_regs, :ct_rg_hold_during_init]
  port :an_ac_debug_stop => [:pcq_regs, :an_ac_debug_stop]
  port [:pcq_regs, :pc_xu_extirpts_dis_on_stop] => :pc_xu_extirpts_dis_on_stop
  port [:pcq_regs, :pc_xu_timebase_dis_on_stop] => :pc_xu_timebase_dis_on_stop
  port [:pcq_regs, :pc_xu_decrem_dis_on_stop] => :pc_xu_decrem_dis_on_stop
  port [:pcq_regs, :rg_ct_dis_pwr_savings] => :rg_ct_dis_pwr_savings
  port :sp_rg_trace_bus_enable => [:pcq_regs, :sp_rg_trace_bus_enable]
  port [:pcq_regs, :rg_db_trace_bus_enable] => :rg_db_trace_bus_enable
  port [:pcq_regs, :pc_iu_trace_bus_enable] => :pc_iu_trace_bus_enable
  port [:pcq_regs, :pc_fu_trace_bus_enable] => :pc_fu_trace_bus_enable
  port [:pcq_regs, :pc_rv_trace_bus_enable] => :pc_rv_trace_bus_enable
  port [:pcq_regs, :pc_mm_trace_bus_enable] => :pc_mm_trace_bus_enable
  port [:pcq_regs, :pc_xu_trace_bus_enable] => :pc_xu_trace_bus_enable
  port [:pcq_regs, :pc_lq_trace_bus_enable] => :pc_lq_trace_bus_enable
  port [:pcq_regs, :rg_db_debug_mux_ctrls] => :rg_db_debug_mux_ctrls
  port [:pcq_regs, :pc_iu_debug_mux1_ctrls] => :pc_iu_debug_mux1_ctrls
  port [:pcq_regs, :pc_iu_debug_mux2_ctrls] => :pc_iu_debug_mux2_ctrls
  port [:pcq_regs, :pc_fu_debug_mux_ctrls] => :pc_fu_debug_mux_ctrls
  port [:pcq_regs, :pc_rv_debug_mux_ctrls] => :pc_rv_debug_mux_ctrls
  port [:pcq_regs, :pc_mm_debug_mux_ctrls] => :pc_mm_debug_mux_ctrls
  port [:pcq_regs, :pc_xu_debug_mux_ctrls] => :pc_xu_debug_mux_ctrls
  port [:pcq_regs, :pc_lq_debug_mux1_ctrls] => :pc_lq_debug_mux1_ctrls
  port [:pcq_regs, :pc_lq_debug_mux2_ctrls] => :pc_lq_debug_mux2_ctrls
  port [:pcq_regs, :dbg_scom] => :rg_db_dbg_scom
  port [:pcq_regs, :dbg_thrctls] => :rg_db_dbg_thrctls
  port [:pcq_regs, :dbg_ram] => :rg_db_dbg_ram
  port [:pcq_regs, :dbg_fir0_err] => :rg_db_dbg_fir0_err
  port [:pcq_regs, :dbg_fir1_err] => :rg_db_dbg_fir1_err
  port [:pcq_regs, :dbg_fir2_err] => :rg_db_dbg_fir2_err
  port [:pcq_regs, :dbg_fir_misc] => :rg_db_dbg_fir_misc

  instance :pcq_ctrl, PcqCtrl
  port :vdd => [:pcq_ctrl, :vdd]
  port :gnd => [:pcq_ctrl, :gnd]
  port :clk => [:pcq_ctrl, :clk]
  port :rst => [:pcq_ctrl, :rst]
  port :an_ac_scan_dis_dc_b => [:pcq_ctrl, :scan_dis_dc_b]
  port :clkoff_dc_b => [:pcq_ctrl, :lcb_clkoff_dc_b]
  port :pcq_ctrl_lcb_mpw1_dc_b => [:pcq_ctrl, :lcb_mpw1_dc_b]
  port :mpw2_dc_b => [:pcq_ctrl, :lcb_mpw2_dc_b]
  port :pcq_ctrl_lcb_delay_lclkr_dc => [:pcq_ctrl, :lcb_delay_lclkr_dc]
  port :act_dis_dc => [:pcq_ctrl, :lcb_act_dis_dc]
  port :pc_pc_func_slp_sl_thold_0 => [:pcq_ctrl, :pc_pc_func_slp_sl_thold_0]
  port :pc_pc_sg_0 => [:pcq_ctrl, :pc_pc_sg_0]
  port :pcq_ctrl_func_scan_in => [:pcq_ctrl, :func_scan_in]
  port [:pcq_ctrl, :func_scan_out] => :ct_db_func_scan_out
  port [:pcq_ctrl, :pc_lq_init_reset] => :pc_lq_init_reset
  port [:pcq_ctrl, :pc_iu_init_reset] => :pc_iu_init_reset
  port [:pcq_ctrl, :ct_rg_hold_during_init] => :ct_rg_hold_during_init
  port [:pcq_ctrl, :ct_rg_power_managed] => :ct_rg_power_managed
  port [:pcq_ctrl, :ac_an_power_managed] => :ac_an_power_managed
  port [:pcq_ctrl, :ac_an_rvwinkle_mode] => :ac_an_rvwinkle_mode
  port [:pcq_ctrl, :pc_xu_pm_hold_thread] => :pc_xu_pm_hold_thread
  port [:pcq_ctrl, :ct_ck_pm_ccflush_disable] => :ct_ck_pm_ccflush_disable
  port [:pcq_ctrl, :ct_ck_pm_raise_tholds] => :ct_ck_pm_raise_tholds
  port :rg_ct_dis_pwr_savings => [:pcq_ctrl, :rg_ct_dis_pwr_savings]
  port :xu_pc_spr_ccr0_pme => [:pcq_ctrl, :xu_pc_spr_ccr0_pme]
  port :xu_pc_spr_ccr0_we => [:pcq_ctrl, :xu_pc_spr_ccr0_we]
  port [:pcq_ctrl, :dbg_ctrls] => :ct_db_dbg_ctrls

  instance :pcq_dbg, PcqDbg
  port :vdd => [:pcq_dbg, :vdd]
  port :gnd => [:pcq_dbg, :gnd]
  port :clk => [:pcq_dbg, :clk]
  port :rst => [:pcq_dbg, :rst]
  port :an_ac_scan_dis_dc_b => [:pcq_dbg, :scan_dis_dc_b]
  port :clkoff_dc_b => [:pcq_dbg, :lcb_clkoff_dc_b]
  port :pcq_dbg_lcb_mpw1_dc_b => [:pcq_dbg, :lcb_mpw1_dc_b]
  port :mpw2_dc_b => [:pcq_dbg, :lcb_mpw2_dc_b]
  port :pcq_dbg_lcb_delay_lclkr_dc => [:pcq_dbg, :lcb_delay_lclkr_dc]
  port :act_dis_dc => [:pcq_dbg, :lcb_act_dis_dc]
  port :pc_pc_func_slp_sl_thold_0 => [:pcq_dbg, :pc_pc_func_slp_sl_thold_0]
  port :pc_pc_sg_0 => [:pcq_dbg, :pc_pc_sg_0]
  port :ct_db_func_scan_out => [:pcq_dbg, :func_scan_in]
  port [:pcq_dbg, :func_scan_out] => :db_ss_func_scan_out
  port [:pcq_dbg, :debug_bus_out] => :debug_bus_out
  port :debug_bus_in => [:pcq_dbg, :debug_bus_in]
  port :rg_db_trace_bus_enable => [:pcq_dbg, :rg_db_trace_bus_enable]
  port :rg_db_debug_mux_ctrls => [:pcq_dbg, :rg_db_debug_mux_ctrls]
  port :coretrace_ctrls_in => [:pcq_dbg, :coretrace_ctrls_in]
  port [:pcq_dbg, :coretrace_ctrls_out] => :coretrace_ctrls_out
  port :rg_db_dbg_scom => [:pcq_dbg, :rg_db_dbg_scom]
  port :rg_db_dbg_thrctls => [:pcq_dbg, :rg_db_dbg_thrctls]
  port :rg_db_dbg_ram => [:pcq_dbg, :rg_db_dbg_ram]
  port :rg_db_dbg_fir0_err => [:pcq_dbg, :rg_db_dbg_fir0_err]
  port :rg_db_dbg_fir1_err => [:pcq_dbg, :rg_db_dbg_fir1_err]
  port :rg_db_dbg_fir2_err => [:pcq_dbg, :rg_db_dbg_fir2_err]
  port :rg_db_dbg_fir_misc => [:pcq_dbg, :rg_db_dbg_fir_misc]
  port :ct_db_dbg_ctrls => [:pcq_dbg, :ct_db_dbg_ctrls]
  port :rg_db_dbg_spr => [:pcq_dbg, :rg_db_dbg_spr]

  instance :pcq_spr, PcqSpr
  port :vdd => [:pcq_spr, :vdd]
  port :gnd => [:pcq_spr, :gnd]
  port :clk => [:pcq_spr, :clk]
  port :rst => [:pcq_spr, :rst]
  port :an_ac_scan_dis_dc_b => [:pcq_spr, :scan_dis_dc_b]
  port :clkoff_dc_b => [:pcq_spr, :lcb_clkoff_dc_b]
  port :pcq_spr_lcb_mpw1_dc_b => [:pcq_spr, :lcb_mpw1_dc_b]
  port :mpw2_dc_b => [:pcq_spr, :lcb_mpw2_dc_b]
  port :pcq_spr_lcb_delay_lclkr_dc => [:pcq_spr, :lcb_delay_lclkr_dc]
  port :act_dis_dc => [:pcq_spr, :lcb_act_dis_dc]
  port :pc_pc_func_sl_thold_0 => [:pcq_spr, :pc_pc_func_sl_thold_0]
  port :pc_pc_sg_0 => [:pcq_spr, :pc_pc_sg_0]
  port :db_ss_func_scan_out => [:pcq_spr, :func_scan_in]
  port [:pcq_spr, :func_scan_out] => :pcq_spr_func_scan_out
  port :slowspr_val_in => [:pcq_spr, :slowspr_val_in]
  port :slowspr_rw_in => [:pcq_spr, :slowspr_rw_in]
  port :slowspr_etid_in => [:pcq_spr, :slowspr_etid_in]
  port :slowspr_addr_in => [:pcq_spr, :slowspr_addr_in]
  port :slowspr_data_in => [:pcq_spr, :slowspr_data_in]
  port :slowspr_done_in => [:pcq_spr, :slowspr_done_in]
  port :cp_flush => [:pcq_spr, :cp_flush]
  port [:pcq_spr, :slowspr_val_out] => :slowspr_val_out
  port [:pcq_spr, :slowspr_rw_out] => :slowspr_rw_out
  port [:pcq_spr, :slowspr_etid_out] => :slowspr_etid_out
  port [:pcq_spr, :slowspr_addr_out] => :slowspr_addr_out
  port [:pcq_spr, :slowspr_data_out] => :pcq_spr_slowspr_data_out
  port [:pcq_spr, :slowspr_done_out] => :slowspr_done_out
  port [:pcq_spr, :pc_rv_event_mux_ctrls] => :pc_rv_event_mux_ctrls
  port [:pcq_spr, :pc_iu_event_bus_enable] => :pc_iu_event_bus_enable
  port [:pcq_spr, :pc_fu_event_bus_enable] => :pc_fu_event_bus_enable
  port [:pcq_spr, :pc_rv_event_bus_enable] => :pc_rv_event_bus_enable
  port [:pcq_spr, :pc_mm_event_bus_enable] => :pc_mm_event_bus_enable
  port [:pcq_spr, :pc_xu_event_bus_enable] => :pc_xu_event_bus_enable
  port [:pcq_spr, :pc_lq_event_bus_enable] => :pc_lq_event_bus_enable
  port [:pcq_spr, :pc_iu_event_count_mode] => :pc_iu_event_count_mode
  port [:pcq_spr, :pc_fu_event_count_mode] => :pc_fu_event_count_mode
  port [:pcq_spr, :pc_rv_event_count_mode] => :pc_rv_event_count_mode
  port [:pcq_spr, :pc_mm_event_count_mode] => :pc_mm_event_count_mode
  port [:pcq_spr, :pc_xu_event_count_mode] => :pc_xu_event_count_mode
  port [:pcq_spr, :pc_lq_event_count_mode] => :pc_lq_event_count_mode
  port [:pcq_spr, :sp_rg_trace_bus_enable] => :sp_rg_trace_bus_enable
  port [:pcq_spr, :pc_iu_instr_trace_mode] => :pc_iu_instr_trace_mode
  port [:pcq_spr, :pc_iu_instr_trace_tid] => :pc_iu_instr_trace_tid
  port [:pcq_spr, :pc_lq_instr_trace_mode] => :pc_lq_instr_trace_mode
  port [:pcq_spr, :pc_lq_instr_trace_tid] => :pc_lq_instr_trace_tid
  port [:pcq_spr, :pc_xu_instr_trace_mode] => :pc_xu_instr_trace_mode
  port [:pcq_spr, :pc_xu_instr_trace_tid] => :pc_xu_instr_trace_tid
  port [:pcq_spr, :pc_lq_event_bus_seldbghi] => :pc_lq_event_bus_seldbghi
  port [:pcq_spr, :pc_lq_event_bus_seldbglo] => :pc_lq_event_bus_seldbglo
  port :xu_pc_perfmon_alert => [:pcq_spr, :xu_pc_perfmon_alert]
  port [:pcq_spr, :pc_xu_spr_cesr1_pmae] => :pc_xu_spr_cesr1_pmae
  port :rg_rg_load_sramd => [:pcq_spr, :rg_rg_load_sramd]
  port :rg_rg_sramd_din => [:pcq_spr, :rg_rg_sramd_din]
  port [:pcq_spr, :dbg_spr] => :rg_db_dbg_spr

  instance :pcq_clks, PcqClks
  port :vdd => [:pcq_clks, :vdd]
  port :gnd => [:pcq_clks, :gnd]
  port :clk => [:pcq_clks, :clk]
  port :rst => [:pcq_clks, :rst]
  port :an_ac_rtim_sl_thold_7 => [:pcq_clks, :rtim_sl_thold_7]
  port :an_ac_func_sl_thold_7 => [:pcq_clks, :func_sl_thold_7]
  port :an_ac_func_nsl_thold_7 => [:pcq_clks, :func_nsl_thold_7]
  port :an_ac_ary_nsl_thold_7 => [:pcq_clks, :ary_nsl_thold_7]
  port :an_ac_sg_7 => [:pcq_clks, :sg_7]
  port :an_ac_fce_7 => [:pcq_clks, :fce_7]
  port :an_ac_gsd_test_enable_dc => [:pcq_clks, :gsd_test_enable_dc]
  port :an_ac_gsd_test_acmode_dc => [:pcq_clks, :gsd_test_acmode_dc]
  port :an_ac_ccflush_dc => [:pcq_clks, :ccflush_dc]
  port :an_ac_ccenable_dc => [:pcq_clks, :ccenable_dc]
  port :an_ac_lbist_en_dc => [:pcq_clks, :lbist_en_dc]
  port :an_ac_lbist_ip_dc => [:pcq_clks, :lbist_ip_dc]
  port :rg_ck_fast_xstop => [:pcq_clks, :rg_ck_fast_xstop]
  port :ct_ck_pm_ccflush_disable => [:pcq_clks, :ct_ck_pm_ccflush_disable]
  port :ct_ck_pm_raise_tholds => [:pcq_clks, :ct_ck_pm_raise_tholds]
  port :an_ac_scan_type_dc => [:pcq_clks, :scan_type_dc]
  port [:pcq_clks, :pc_pc_ccflush_out_dc] => :pc_rp_ccflush_out_dc
  port [:pcq_clks, :pc_pc_gptr_sl_thold_4] => :pc_rp_gptr_sl_thold_4
  port [:pcq_clks, :pc_pc_time_sl_thold_4] => :pc_rp_time_sl_thold_4
  port [:pcq_clks, :pc_pc_repr_sl_thold_4] => :pc_rp_repr_sl_thold_4
  port [:pcq_clks, :pc_pc_abst_sl_thold_4] => :pc_rp_abst_sl_thold_4
  port [:pcq_clks, :pc_pc_abst_slp_sl_thold_4] => :pc_rp_abst_slp_sl_thold_4
  port [:pcq_clks, :pc_pc_regf_sl_thold_4] => :pc_rp_regf_sl_thold_4
  port [:pcq_clks, :pc_pc_regf_slp_sl_thold_4] => :pc_rp_regf_slp_sl_thold_4
  port [:pcq_clks, :pc_pc_func_sl_thold_4] => :pc_rp_func_sl_thold_4
  port [:pcq_clks, :pc_pc_func_slp_sl_thold_4] => :pc_rp_func_slp_sl_thold_4
  port [:pcq_clks, :pc_pc_cfg_sl_thold_4] => :pc_rp_cfg_sl_thold_4
  port [:pcq_clks, :pc_pc_cfg_slp_sl_thold_4] => :pc_rp_cfg_slp_sl_thold_4
  port [:pcq_clks, :pc_pc_func_nsl_thold_4] => :pc_rp_func_nsl_thold_4
  port [:pcq_clks, :pc_pc_func_slp_nsl_thold_4] => :pc_rp_func_slp_nsl_thold_4
  port [:pcq_clks, :pc_pc_ary_nsl_thold_4] => :pc_rp_ary_nsl_thold_4
  port [:pcq_clks, :pc_pc_ary_slp_nsl_thold_4] => :pc_rp_ary_slp_nsl_thold_4
  port [:pcq_clks, :pc_pc_rtim_sl_thold_4] => :pc_rp_rtim_sl_thold_4
  port [:pcq_clks, :pc_pc_sg_4] => :pc_rp_sg_4
  port [:pcq_clks, :pc_pc_fce_4] => :pc_rp_fce_4
  port [:pcq_clks, :pc_fu_ccflush_dc] => :pc_fu_ccflush_dc
  port [:pcq_clks, :pc_fu_gptr_sl_thold_3] => :pc_fu_gptr_sl_thold_3
  port [:pcq_clks, :pc_fu_time_sl_thold_3] => :pc_fu_time_sl_thold_3
  port [:pcq_clks, :pc_fu_repr_sl_thold_3] => :pc_fu_repr_sl_thold_3
  port [:pcq_clks, :pc_fu_abst_sl_thold_3] => :pc_fu_abst_sl_thold_3
  port [:pcq_clks, :pc_fu_abst_slp_sl_thold_3] => :pc_fu_abst_slp_sl_thold_3
  port [:pcq_clks, :pc_fu_func_sl_thold_3] => :pc_fu_func_sl_thold_3
  port [:pcq_clks, :pc_fu_func_slp_sl_thold_3] => :pc_fu_func_slp_sl_thold_3
  port [:pcq_clks, :pc_fu_cfg_sl_thold_3] => :pc_fu_cfg_sl_thold_3
  port [:pcq_clks, :pc_fu_cfg_slp_sl_thold_3] => :pc_fu_cfg_slp_sl_thold_3
  port [:pcq_clks, :pc_fu_func_nsl_thold_3] => :pc_fu_func_nsl_thold_3
  port [:pcq_clks, :pc_fu_func_slp_nsl_thold_3] => :pc_fu_func_slp_nsl_thold_3
  port [:pcq_clks, :pc_fu_ary_nsl_thold_3] => :pc_fu_ary_nsl_thold_3
  port [:pcq_clks, :pc_fu_ary_slp_nsl_thold_3] => :pc_fu_ary_slp_nsl_thold_3
  port [:pcq_clks, :pc_fu_sg_3] => :pc_fu_sg_3
  port [:pcq_clks, :pc_fu_fce_3] => :pc_fu_fce_3
  port [:pcq_clks, :pc_pc_ccflush_dc] => :pc_pc_ccflush_dc
  port [:pcq_clks, :pc_pc_gptr_sl_thold_0] => :pc_pc_gptr_sl_thold_0
  port [:pcq_clks, :pc_pc_func_sl_thold_0] => :pc_pc_func_sl_thold_0
  port [:pcq_clks, :pc_pc_func_slp_sl_thold_0] => :pc_pc_func_slp_sl_thold_0
  port [:pcq_clks, :pc_pc_cfg_sl_thold_0] => :pc_pc_cfg_sl_thold_0
  port [:pcq_clks, :pc_pc_cfg_slp_sl_thold_0] => :pc_pc_cfg_slp_sl_thold_0
  port [:pcq_clks, :pc_pc_sg_0] => :pc_pc_sg_0

  instance :lcbctrl, TriLcbcntlMac
  port :vdd => [:lcbctrl, :vdd]
  port :gnd => [:lcbctrl, :gnd]
  port :pc_pc_sg_0 => [:lcbctrl, :sg]
  port :clk => [:lcbctrl, :clk]
  port :rst => [:lcbctrl, :rst]
  port :gptr_scan_in => [:lcbctrl, :scan_in]
  port :an_ac_scan_diag_dc => [:lcbctrl, :scan_diag_dc]
  port :pc_pc_gptr_sl_thold_0 => [:lcbctrl, :thold]
  port [:lcbctrl, :clkoff_dc_b] => :clkoff_dc_b
  port [:lcbctrl, :delay_lclkr_dc] => :lcbctrl_delay_lclkr_dc
  port [:lcbctrl, :d_mode_dc] => :d_mode_dc
  port [:lcbctrl, :mpw1_dc_b] => :lcbctrl_mpw1_dc_b
  port [:lcbctrl, :mpw2_dc_b] => :mpw2_dc_b
  port [:lcbctrl, :scan_out] => :lcbctrl_gptr_scan_out

  behavior do
    unused_signals <= lit(0, width: 1)
    vdd <= lit(1, width: 1)
    gnd <= lit(0, width: 1)
    act_dis_dc <= lit(0, width: 1)
    pcq_regs_lcb_mpw1_dc_b <= mpw1_dc_b[4]
    pcq_regs_lcb_delay_lclkr_dc <= delay_lclkr_dc[4]
    pcq_regs_func_scan_in <= func_scan_in[1]
    pcq_ctrl_lcb_mpw1_dc_b <= mpw1_dc_b[3]
    pcq_ctrl_lcb_delay_lclkr_dc <= delay_lclkr_dc[3]
    pcq_ctrl_func_scan_in <= func_scan_in[0]
    pcq_dbg_lcb_mpw1_dc_b <= mpw1_dc_b[2]
    pcq_dbg_lcb_delay_lclkr_dc <= delay_lclkr_dc[2]
    pcq_spr_lcb_mpw1_dc_b <= mpw1_dc_b[4]
    pcq_spr_lcb_delay_lclkr_dc <= delay_lclkr_dc[4]
    slowspr_data_out <= pcq_spr_slowspr_data_out
    delay_lclkr_dc <= lcbctrl_delay_lclkr_dc
    mpw1_dc_b <= lcbctrl_mpw1_dc_b
    func_scan_out <= cat(pcq_regs_func_scan_out, pcq_spr_func_scan_out)
    gptr_scan_out <= lit(0, width: 1)
  end
end
