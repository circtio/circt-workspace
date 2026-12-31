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
# //*****************************************************************************
# //*
# //*  TITLE: c_fu_pc
# //*
# //*  DESC:  Top level interface for a combined fu and pcq RLM
# //*
# //*****************************************************************************
#
# //wtf: move pcq to top-level? keep this as c_fu to do the float_type generate

# dev/verilog/work/c_fu_pc.v:47 (fixed configuration)
class CFuPc < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "c_fu_pc"
  end

  input :clk
  input :rst
  input :fu_debug_bus_in, width: 32
  output :fu_debug_bus_out, width: 32
  input :fu_coretrace_ctrls_in, width: 4
  output :fu_coretrace_ctrls_out, width: 4
  input :fu_event_bus_in, width: 4
  output :fu_event_bus_out, width: 4
  input :pc_debug_bus_in, width: 32
  output :pc_debug_bus_out, width: 32
  input :pc_coretrace_ctrls_in, width: 4
  output :pc_coretrace_ctrls_out, width: 4
  input :fu_gptr_scan_in
  input :fu_time_scan_in
  input :fu_repr_scan_in
  input :fu_bcfg_scan_in
  input :fu_ccfg_scan_in
  input :fu_dcfg_scan_in
  input :fu_func_scan_in, width: 4
  input :fu_abst_scan_in
  output :fu_gptr_scan_out
  output :fu_time_scan_out
  output :fu_repr_scan_out
  output :fu_bcfg_scan_out
  output :fu_ccfg_scan_out
  output :fu_dcfg_scan_out
  output :fu_func_scan_out, width: 4
  output :fu_abst_scan_out
  input :pc_gptr_scan_in
  input :pc_ccfg_scan_in
  input :pc_bcfg_scan_in
  input :pc_dcfg_scan_in
  input :pc_func_scan_in, width: 2
  output :pc_gptr_scan_out
  output :pc_ccfg_scan_out
  output :pc_bcfg_scan_out
  output :pc_dcfg_scan_out
  output :pc_func_scan_out, width: 2
  input :cp_flush
  input :fu_slowspr_addr_in, width: 10
  input :fu_slowspr_data_in, width: 64
  input :fu_slowspr_done_in
  input :fu_slowspr_etid_in, width: 2
  input :fu_slowspr_rw_in
  input :fu_slowspr_val_in
  output :fu_slowspr_addr_out, width: 10
  output :fu_slowspr_data_out, width: 64
  output :fu_slowspr_done_out
  output :fu_slowspr_etid_out, width: 2
  output :fu_slowspr_rw_out
  output :fu_slowspr_val_out
  input :pc_slowspr_addr_in, width: 10
  input :pc_slowspr_data_in, width: 64
  input :pc_slowspr_done_in
  input :pc_slowspr_etid_in, width: 2
  input :pc_slowspr_rw_in
  input :pc_slowspr_val_in
  output :pc_slowspr_addr_out, width: 10
  output :pc_slowspr_data_out, width: 64
  output :pc_slowspr_done_out
  output :pc_slowspr_etid_out, width: 2
  output :pc_slowspr_rw_out
  output :pc_slowspr_val_out
  input :cp_t0_next_itag, width: 7
  input :cp_t1_next_itag, width: 7
  input :cp_axu_i0_t1_v
  input :cp_axu_i0_t0_t1_t, width: 3
  input :cp_axu_i0_t0_t1_p, width: 6
  input :cp_axu_i0_t1_t1_t, width: 3
  input :cp_axu_i0_t1_t1_p, width: 6
  input :cp_axu_i1_t1_v
  input :cp_axu_i1_t0_t1_t, width: 3
  input :cp_axu_i1_t0_t1_p, width: 6
  input :cp_axu_i1_t1_t1_t, width: 3
  input :cp_axu_i1_t1_t1_p, width: 6
  input :iu_xx_t0_zap_itag, width: 7
  input :iu_xx_t1_zap_itag, width: 7
  output :axu0_iu_async_fex
  output :axu0_iu_perf_events, width: 4
  output :axu0_iu_exception, width: 4
  output :axu0_iu_exception_val
  output :axu0_iu_execute_vld
  output :axu0_iu_flush2ucode
  output :axu0_iu_flush2ucode_type
  output :axu0_iu_itag, width: 7
  output :axu0_iu_n_flush
  output :axu0_iu_n_np1_flush
  output :axu0_iu_np1_flush
  output :axu1_iu_perf_events, width: 4
  output :axu1_iu_exception, width: 4
  output :axu1_iu_exception_val
  output :axu1_iu_execute_vld
  output :axu1_iu_flush2ucode
  output :axu1_iu_flush2ucode_type
  output :axu1_iu_itag, width: 7
  output :axu1_iu_n_flush
  output :axu1_iu_np1_flush
  input :lq_fu_ex4_eff_addr, width: 5
  input :lq_fu_ex5_load_le
  input :lq_fu_ex5_load_data, width: 64
  input :lq_fu_ex5_load_tag, width: 9
  input :lq_fu_ex5_load_val
  input :lq_fu_ex5_abort
  input :lq_gpr_rel_we
  input :lq_gpr_rel_le
  input :lq_gpr_rel_wa, width: 9
  input :lq_gpr_rel_wd, width: 64
  input :lq_rv_itag0, width: 7
  input :lq_rv_itag0_vld
  input :lq_rv_itag0_spec
  input :lq_rv_itag1_restart
  output :fu_lq_ex2_store_data_val
  output :fu_lq_ex2_store_itag, width: 7
  output :fu_lq_ex3_store_data, width: 64
  output :fu_lq_ex3_sto_parity_err
  output :fu_lq_ex3_abort
  input :rv_axu0_vld
  input :rv_axu0_ex0_instr, width: 32
  input :rv_axu0_ex0_itag, width: 7
  input :rv_axu0_ex0_ucode, width: 3
  input :rv_axu0_ex0_t1_v
  input :rv_axu0_ex0_t1_p, width: 6
  input :rv_axu0_ex0_t2_p, width: 6
  input :rv_axu0_ex0_t3_p, width: 6
  input :rv_axu0_s1_v
  input :rv_axu0_s1_p, width: 6
  input :rv_axu0_s1_t, width: 3
  input :rv_axu0_s2_v
  input :rv_axu0_s2_p, width: 6
  input :rv_axu0_s2_t, width: 3
  input :rv_axu0_s3_v
  input :rv_axu0_s3_p, width: 6
  input :rv_axu0_s3_t, width: 3
  output :axu0_rv_ex2_s1_abort
  output :axu0_rv_ex2_s2_abort
  output :axu0_rv_ex2_s3_abort
  output :axu0_rv_itag, width: 7
  output :axu0_rv_itag_vld
  output :axu0_rv_itag_abort
  output :axu0_rv_ord_complete
  output :axu0_rv_hold_all
  output :axu1_rv_itag, width: 7
  output :axu1_rv_itag_vld
  output :axu1_rv_itag_abort
  output :axu1_rv_hold_all
  input :pc_fu_abist_di_0, width: 4
  input :pc_fu_abist_di_1, width: 4
  input :pc_fu_abist_ena_dc
  input :pc_fu_abist_grf_renb_0
  input :pc_fu_abist_grf_renb_1
  input :pc_fu_abist_grf_wenb_0
  input :pc_fu_abist_grf_wenb_1
  input :pc_fu_abist_raddr_0, width: 10
  input :pc_fu_abist_raddr_1, width: 10
  input :pc_fu_abist_raw_dc_b
  input :pc_fu_abist_waddr_0, width: 10
  input :pc_fu_abist_waddr_1, width: 10
  input :pc_fu_abist_wl144_comp_ena
  input :xu_fu_msr_fe0
  input :xu_fu_msr_fe1
  input :xu_fu_msr_fp
  input :xu_fu_msr_gs
  input :xu_fu_msr_pr
  output :axu0_cr_w4e
  output :axu0_cr_w4a, width: 5
  output :axu0_cr_w4d, width: 4
  input :an_ac_scom_sat_id, width: 4
  input :an_ac_scom_dch
  input :an_ac_scom_cch
  output :ac_an_scom_dch
  output :ac_an_scom_cch
  output :ac_an_special_attn
  output :ac_an_checkstop, width: 3
  output :ac_an_local_checkstop, width: 3
  output :ac_an_recov_err, width: 3
  output :ac_an_trace_error
  output :ac_an_livelock_active
  input :an_ac_checkstop
  input :iu_pc_err_attention_instr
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
  output :pc_iu_inj_icache_parity
  output :pc_iu_inj_icachedir_parity
  output :pc_iu_inj_icachedir_multihit
  output :pc_iu_inj_cpArray_parity
  output :pc_lq_inj_dcache_parity
  output :pc_lq_inj_dcachedir_ldp_parity
  output :pc_lq_inj_dcachedir_stp_parity
  output :pc_lq_inj_dcachedir_ldp_multihit
  output :pc_lq_inj_dcachedir_stp_multihit
  output :pc_lq_inj_prefetcher_parity
  output :pc_lq_inj_regfile_parity
  output :pc_lq_inj_relq_parity
  output :pc_fx0_inj_regfile_parity
  output :pc_fx1_inj_regfile_parity
  output :pc_xu_inj_sprg_ecc
  output :pc_xu_inj_llbust_attempt
  output :pc_xu_inj_llbust_failed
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
  output :pc_iu_ram_issue
  input :iu_pc_ram_done
  input :iu_pc_ram_interrupt
  input :iu_pc_ram_unsupported
  output :pc_xu_ram_active
  input :xu_pc_ram_data_val
  input :xu_pc_ram_data, width: 64
  output :pc_lq_ram_active
  input :lq_pc_ram_data_val
  input :lq_pc_ram_data, width: 64
  output :pc_xu_msrovride_enab
  output :pc_xu_msrovride_pr
  output :pc_xu_msrovride_gs
  output :pc_xu_msrovride_de
  output :pc_iu_ram_force_cmplt
  output :pc_iu_ram_flush_thread
  input :an_ac_debug_stop
  input :xu_pc_running
  input :iu_pc_stop_dbg_event
  input :xu_pc_stop_dnh_instr
  input :iu_pc_step_done
  output :pc_iu_stop
  output :pc_iu_step
  output :pc_xu_extirpts_dis_on_stop
  output :pc_xu_timebase_dis_on_stop
  output :pc_xu_decrem_dis_on_stop
  output :pc_iu_dbg_action, width: 3
  output :pc_iu_spr_dbcr0_edm
  output :pc_xu_spr_dbcr0_edm
  output :pc_iu_trace_bus_enable
  output :pc_rv_trace_bus_enable
  output :pc_mm_trace_bus_enable
  output :pc_xu_trace_bus_enable
  output :pc_lq_trace_bus_enable
  output :pc_iu_debug_mux1_ctrls, width: 11
  output :pc_iu_debug_mux2_ctrls, width: 11
  output :pc_rv_debug_mux_ctrls, width: 11
  output :pc_mm_debug_mux_ctrls, width: 11
  output :pc_xu_debug_mux_ctrls, width: 11
  output :pc_lq_debug_mux1_ctrls, width: 11
  output :pc_lq_debug_mux2_ctrls, width: 11
  output :pc_rv_event_mux_ctrls, width: 40
  output :pc_iu_event_bus_enable
  output :pc_rv_event_bus_enable
  output :pc_mm_event_bus_enable
  output :pc_xu_event_bus_enable
  output :pc_lq_event_bus_enable
  output :pc_iu_event_count_mode, width: 3
  output :pc_rv_event_count_mode, width: 3
  output :pc_mm_event_count_mode, width: 3
  output :pc_xu_event_count_mode, width: 3
  output :pc_lq_event_count_mode, width: 3
  output :pc_iu_instr_trace_mode
  output :pc_iu_instr_trace_tid
  output :pc_lq_instr_trace_mode
  output :pc_lq_instr_trace_tid
  output :pc_xu_instr_trace_mode
  output :pc_xu_instr_trace_tid
  input :xu_pc_perfmon_alert
  output :pc_xu_spr_cesr1_pmae
  output :pc_lq_event_bus_seldbghi
  output :pc_lq_event_bus_seldbglo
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

  wire :pc_fu_ram_active
  wire :fu_pc_ram_data, width: 64
  wire :fu_pc_ram_data_val
  wire :pc_fu_trace_bus_enable
  wire :pc_fu_debug_mux_ctrls, width: 11
  wire :pc_fu_instr_trace_mode
  wire :pc_fu_instr_trace_tid, width: 2
  wire :pc_fu_event_bus_enable
  wire :pc_fu_event_count_mode, width: 3
  wire :pc_fu_inj_regfile_parity
  wire :fu_pc_err_regfile_parity
  wire :fu_pc_err_regfile_ue
  wire :pc_fu_ccflush_dc
  wire :pc_fu_gptr_sl_thold_3
  wire :pc_fu_time_sl_thold_3
  wire :pc_fu_repr_sl_thold_3
  wire :pc_fu_cfg_sl_thold_3
  wire :pc_fu_cfg_slp_sl_thold_3
  wire :pc_fu_func_nsl_thold_3
  wire :pc_fu_func_sl_thold_3, width: 2
  wire :pc_fu_func_slp_nsl_thold_3
  wire :pc_fu_func_slp_sl_thold_3, width: 2
  wire :pc_fu_abst_sl_thold_3
  wire :pc_fu_abst_slp_sl_thold_3
  wire :pc_fu_ary_nsl_thold_3
  wire :pc_fu_ary_slp_nsl_thold_3
  wire :pc_fu_sg_3, width: 2
  wire :pc_fu_fce_3

  instance :pc0, Pcq
  port :clk => [:pc0, :clk]
  port :rst => [:pc0, :rst]
  port :an_ac_scom_sat_id => [:pc0, :an_ac_scom_sat_id]
  port :an_ac_scom_dch => [:pc0, :an_ac_scom_dch]
  port :an_ac_scom_cch => [:pc0, :an_ac_scom_cch]
  port [:pc0, :ac_an_scom_dch] => :ac_an_scom_dch
  port [:pc0, :ac_an_scom_cch] => :ac_an_scom_cch
  port :pc_slowspr_val_in => [:pc0, :slowspr_val_in]
  port :pc_slowspr_rw_in => [:pc0, :slowspr_rw_in]
  port :pc_slowspr_etid_in => [:pc0, :slowspr_etid_in]
  port :pc_slowspr_addr_in => [:pc0, :slowspr_addr_in]
  port :pc_slowspr_data_in => [:pc0, :slowspr_data_in]
  port :pc_slowspr_done_in => [:pc0, :slowspr_done_in]
  port :cp_flush => [:pc0, :cp_flush]
  port [:pc0, :slowspr_val_out] => :pc_slowspr_val_out
  port [:pc0, :slowspr_rw_out] => :pc_slowspr_rw_out
  port [:pc0, :slowspr_etid_out] => :pc_slowspr_etid_out
  port [:pc0, :slowspr_addr_out] => :pc_slowspr_addr_out
  port [:pc0, :slowspr_data_out] => :pc_slowspr_data_out
  port [:pc0, :slowspr_done_out] => :pc_slowspr_done_out
  port [:pc0, :ac_an_special_attn] => :ac_an_special_attn
  port [:pc0, :ac_an_checkstop] => :ac_an_checkstop
  port [:pc0, :ac_an_local_checkstop] => :ac_an_local_checkstop
  port [:pc0, :ac_an_recov_err] => :ac_an_recov_err
  port [:pc0, :ac_an_trace_error] => :ac_an_trace_error
  port [:pc0, :ac_an_livelock_active] => :ac_an_livelock_active
  port :an_ac_checkstop => [:pc0, :an_ac_checkstop]
  port :fu_pc_err_regfile_parity => [:pc0, :fu_pc_err_regfile_parity]
  port :fu_pc_err_regfile_ue => [:pc0, :fu_pc_err_regfile_ue]
  port :iu_pc_err_icache_parity => [:pc0, :iu_pc_err_icache_parity]
  port :iu_pc_err_icachedir_parity => [:pc0, :iu_pc_err_icachedir_parity]
  port :iu_pc_err_icachedir_multihit => [:pc0, :iu_pc_err_icachedir_multihit]
  port :iu_pc_err_ierat_parity => [:pc0, :iu_pc_err_ierat_parity]
  port :iu_pc_err_ierat_multihit => [:pc0, :iu_pc_err_ierat_multihit]
  port :iu_pc_err_btb_parity => [:pc0, :iu_pc_err_btb_parity]
  port :iu_pc_err_cpArray_parity => [:pc0, :iu_pc_err_cpArray_parity]
  port :iu_pc_err_ucode_illegal => [:pc0, :iu_pc_err_ucode_illegal]
  port :iu_pc_err_mchk_disabled => [:pc0, :iu_pc_err_mchk_disabled]
  port :iu_pc_err_debug_event => [:pc0, :iu_pc_err_debug_event]
  port :lq_pc_err_dcache_parity => [:pc0, :lq_pc_err_dcache_parity]
  port :lq_pc_err_dcachedir_ldp_parity => [:pc0, :lq_pc_err_dcachedir_ldp_parity]
  port :lq_pc_err_dcachedir_stp_parity => [:pc0, :lq_pc_err_dcachedir_stp_parity]
  port :lq_pc_err_dcachedir_ldp_multihit => [:pc0, :lq_pc_err_dcachedir_ldp_multihit]
  port :lq_pc_err_dcachedir_stp_multihit => [:pc0, :lq_pc_err_dcachedir_stp_multihit]
  port :lq_pc_err_derat_parity => [:pc0, :lq_pc_err_derat_parity]
  port :lq_pc_err_derat_multihit => [:pc0, :lq_pc_err_derat_multihit]
  port :lq_pc_err_l2intrf_ecc => [:pc0, :lq_pc_err_l2intrf_ecc]
  port :lq_pc_err_l2intrf_ue => [:pc0, :lq_pc_err_l2intrf_ue]
  port :lq_pc_err_invld_reld => [:pc0, :lq_pc_err_invld_reld]
  port :lq_pc_err_l2credit_overrun => [:pc0, :lq_pc_err_l2credit_overrun]
  port :lq_pc_err_regfile_parity => [:pc0, :lq_pc_err_regfile_parity]
  port :lq_pc_err_regfile_ue => [:pc0, :lq_pc_err_regfile_ue]
  port :lq_pc_err_prefetcher_parity => [:pc0, :lq_pc_err_prefetcher_parity]
  port :lq_pc_err_relq_parity => [:pc0, :lq_pc_err_relq_parity]
  port :mm_pc_err_tlb_parity => [:pc0, :mm_pc_err_tlb_parity]
  port :mm_pc_err_tlb_multihit => [:pc0, :mm_pc_err_tlb_multihit]
  port :mm_pc_err_tlb_lru_parity => [:pc0, :mm_pc_err_tlb_lru_parity]
  port :mm_pc_err_local_snoop_reject => [:pc0, :mm_pc_err_local_snoop_reject]
  port :xu_pc_err_sprg_ecc => [:pc0, :xu_pc_err_sprg_ecc]
  port :xu_pc_err_sprg_ue => [:pc0, :xu_pc_err_sprg_ue]
  port :xu_pc_err_regfile_parity => [:pc0, :xu_pc_err_regfile_parity]
  port :xu_pc_err_regfile_ue => [:pc0, :xu_pc_err_regfile_ue]
  port :xu_pc_err_llbust_attempt => [:pc0, :xu_pc_err_llbust_attempt]
  port :xu_pc_err_llbust_failed => [:pc0, :xu_pc_err_llbust_failed]
  port :xu_pc_err_wdt_reset => [:pc0, :xu_pc_err_wdt_reset]
  port :iu_pc_err_attention_instr => [:pc0, :iu_pc_err_attention_instr]
  port [:pc0, :pc_iu_inj_icache_parity] => :pc_iu_inj_icache_parity
  port [:pc0, :pc_iu_inj_icachedir_parity] => :pc_iu_inj_icachedir_parity
  port [:pc0, :pc_iu_inj_icachedir_multihit] => :pc_iu_inj_icachedir_multihit
  port [:pc0, :pc_lq_inj_dcache_parity] => :pc_lq_inj_dcache_parity
  port [:pc0, :pc_lq_inj_dcachedir_ldp_parity] => :pc_lq_inj_dcachedir_ldp_parity
  port [:pc0, :pc_lq_inj_dcachedir_stp_parity] => :pc_lq_inj_dcachedir_stp_parity
  port [:pc0, :pc_lq_inj_dcachedir_ldp_multihit] => :pc_lq_inj_dcachedir_ldp_multihit
  port [:pc0, :pc_lq_inj_dcachedir_stp_multihit] => :pc_lq_inj_dcachedir_stp_multihit
  port [:pc0, :pc_lq_inj_prefetcher_parity] => :pc_lq_inj_prefetcher_parity
  port [:pc0, :pc_lq_inj_relq_parity] => :pc_lq_inj_relq_parity
  port [:pc0, :pc_xu_inj_sprg_ecc] => :pc_xu_inj_sprg_ecc
  port [:pc0, :pc_fx0_inj_regfile_parity] => :pc_fx0_inj_regfile_parity
  port [:pc0, :pc_fx1_inj_regfile_parity] => :pc_fx1_inj_regfile_parity
  port [:pc0, :pc_lq_inj_regfile_parity] => :pc_lq_inj_regfile_parity
  port [:pc0, :pc_fu_inj_regfile_parity] => :pc_fu_inj_regfile_parity
  port [:pc0, :pc_xu_inj_llbust_attempt] => :pc_xu_inj_llbust_attempt
  port [:pc0, :pc_xu_inj_llbust_failed] => :pc_xu_inj_llbust_failed
  port [:pc0, :pc_iu_inj_cpArray_parity] => :pc_iu_inj_cpArray_parity
  port :iu_pc_quiesce => [:pc0, :iu_pc_quiesce]
  port :iu_pc_icache_quiesce => [:pc0, :iu_pc_icache_quiesce]
  port :lq_pc_ldq_quiesce => [:pc0, :lq_pc_ldq_quiesce]
  port :lq_pc_stq_quiesce => [:pc0, :lq_pc_stq_quiesce]
  port :lq_pc_pfetch_quiesce => [:pc0, :lq_pc_pfetch_quiesce]
  port :mm_pc_tlb_req_quiesce => [:pc0, :mm_pc_tlb_req_quiesce]
  port :mm_pc_tlb_ctl_quiesce => [:pc0, :mm_pc_tlb_ctl_quiesce]
  port :mm_pc_htw_quiesce => [:pc0, :mm_pc_htw_quiesce]
  port :mm_pc_inval_quiesce => [:pc0, :mm_pc_inval_quiesce]
  port :iu_pc_fx0_credit_ok => [:pc0, :iu_pc_fx0_credit_ok]
  port :iu_pc_fx1_credit_ok => [:pc0, :iu_pc_fx1_credit_ok]
  port :iu_pc_axu0_credit_ok => [:pc0, :iu_pc_axu0_credit_ok]
  port :iu_pc_axu1_credit_ok => [:pc0, :iu_pc_axu1_credit_ok]
  port :iu_pc_lq_credit_ok => [:pc0, :iu_pc_lq_credit_ok]
  port :iu_pc_sq_credit_ok => [:pc0, :iu_pc_sq_credit_ok]
  port [:pc0, :pc_iu_ram_instr] => :pc_iu_ram_instr
  port [:pc0, :pc_iu_ram_instr_ext] => :pc_iu_ram_instr_ext
  port [:pc0, :pc_iu_ram_active] => :pc_iu_ram_active
  port [:pc0, :pc_iu_ram_execute] => :pc_iu_ram_issue
  port :iu_pc_ram_done => [:pc0, :iu_pc_ram_done]
  port :iu_pc_ram_interrupt => [:pc0, :iu_pc_ram_interrupt]
  port :iu_pc_ram_unsupported => [:pc0, :iu_pc_ram_unsupported]
  port [:pc0, :pc_xu_ram_active] => :pc_xu_ram_active
  port :xu_pc_ram_data_val => [:pc0, :xu_pc_ram_data_val]
  port :xu_pc_ram_data => [:pc0, :xu_pc_ram_data]
  port [:pc0, :pc_fu_ram_active] => :pc_fu_ram_active
  port :fu_pc_ram_data_val => [:pc0, :fu_pc_ram_data_val]
  port :fu_pc_ram_data => [:pc0, :fu_pc_ram_data]
  port [:pc0, :pc_lq_ram_active] => :pc_lq_ram_active
  port :lq_pc_ram_data_val => [:pc0, :lq_pc_ram_data_val]
  port :lq_pc_ram_data => [:pc0, :lq_pc_ram_data]
  port [:pc0, :pc_xu_msrovride_enab] => :pc_xu_msrovride_enab
  port [:pc0, :pc_xu_msrovride_pr] => :pc_xu_msrovride_pr
  port [:pc0, :pc_xu_msrovride_gs] => :pc_xu_msrovride_gs
  port [:pc0, :pc_xu_msrovride_de] => :pc_xu_msrovride_de
  port [:pc0, :pc_iu_ram_force_cmplt] => :pc_iu_ram_force_cmplt
  port [:pc0, :pc_iu_ram_flush_thread] => :pc_iu_ram_flush_thread
  port :xu_pc_running => [:pc0, :xu_pc_running]
  port :iu_pc_stop_dbg_event => [:pc0, :iu_pc_stop_dbg_event]
  port :xu_pc_stop_dnh_instr => [:pc0, :xu_pc_stop_dnh_instr]
  port :iu_pc_step_done => [:pc0, :iu_pc_step_done]
  port [:pc0, :pc_iu_stop] => :pc_iu_stop
  port [:pc0, :pc_iu_step] => :pc_iu_step
  port [:pc0, :pc_xu_extirpts_dis_on_stop] => :pc_xu_extirpts_dis_on_stop
  port [:pc0, :pc_xu_timebase_dis_on_stop] => :pc_xu_timebase_dis_on_stop
  port [:pc0, :pc_xu_decrem_dis_on_stop] => :pc_xu_decrem_dis_on_stop
  port :an_ac_debug_stop => [:pc0, :an_ac_debug_stop]
  port [:pc0, :pc_iu_dbg_action] => :pc_iu_dbg_action
  port [:pc0, :pc_iu_spr_dbcr0_edm] => :pc_iu_spr_dbcr0_edm
  port [:pc0, :pc_xu_spr_dbcr0_edm] => :pc_xu_spr_dbcr0_edm
  port [:pc0, :debug_bus_out] => :pc_debug_bus_out
  port :pc_debug_bus_in => [:pc0, :debug_bus_in]
  port :pc_coretrace_ctrls_in => [:pc0, :coretrace_ctrls_in]
  port [:pc0, :coretrace_ctrls_out] => :pc_coretrace_ctrls_out
  port [:pc0, :pc_iu_trace_bus_enable] => :pc_iu_trace_bus_enable
  port [:pc0, :pc_fu_trace_bus_enable] => :pc_fu_trace_bus_enable
  port [:pc0, :pc_rv_trace_bus_enable] => :pc_rv_trace_bus_enable
  port [:pc0, :pc_mm_trace_bus_enable] => :pc_mm_trace_bus_enable
  port [:pc0, :pc_xu_trace_bus_enable] => :pc_xu_trace_bus_enable
  port [:pc0, :pc_lq_trace_bus_enable] => :pc_lq_trace_bus_enable
  port [:pc0, :pc_iu_debug_mux1_ctrls] => :pc_iu_debug_mux1_ctrls
  port [:pc0, :pc_iu_debug_mux2_ctrls] => :pc_iu_debug_mux2_ctrls
  port [:pc0, :pc_fu_debug_mux_ctrls] => :pc_fu_debug_mux_ctrls
  port [:pc0, :pc_rv_debug_mux_ctrls] => :pc_rv_debug_mux_ctrls
  port [:pc0, :pc_mm_debug_mux_ctrls] => :pc_mm_debug_mux_ctrls
  port [:pc0, :pc_xu_debug_mux_ctrls] => :pc_xu_debug_mux_ctrls
  port [:pc0, :pc_lq_debug_mux1_ctrls] => :pc_lq_debug_mux1_ctrls
  port [:pc0, :pc_lq_debug_mux2_ctrls] => :pc_lq_debug_mux2_ctrls
  port [:pc0, :pc_rv_event_mux_ctrls] => :pc_rv_event_mux_ctrls
  port [:pc0, :pc_iu_event_bus_enable] => :pc_iu_event_bus_enable
  port [:pc0, :pc_fu_event_bus_enable] => :pc_fu_event_bus_enable
  port [:pc0, :pc_rv_event_bus_enable] => :pc_rv_event_bus_enable
  port [:pc0, :pc_mm_event_bus_enable] => :pc_mm_event_bus_enable
  port [:pc0, :pc_xu_event_bus_enable] => :pc_xu_event_bus_enable
  port [:pc0, :pc_lq_event_bus_enable] => :pc_lq_event_bus_enable
  port [:pc0, :pc_iu_event_count_mode] => :pc_iu_event_count_mode
  port [:pc0, :pc_fu_event_count_mode] => :pc_fu_event_count_mode
  port [:pc0, :pc_rv_event_count_mode] => :pc_rv_event_count_mode
  port [:pc0, :pc_mm_event_count_mode] => :pc_mm_event_count_mode
  port [:pc0, :pc_xu_event_count_mode] => :pc_xu_event_count_mode
  port [:pc0, :pc_lq_event_count_mode] => :pc_lq_event_count_mode
  port [:pc0, :pc_lq_event_bus_seldbghi] => :pc_lq_event_bus_seldbghi
  port [:pc0, :pc_lq_event_bus_seldbglo] => :pc_lq_event_bus_seldbglo
  port [:pc0, :pc_iu_instr_trace_mode] => :pc_iu_instr_trace_mode
  port [:pc0, :pc_iu_instr_trace_tid] => :pc_iu_instr_trace_tid
  port [:pc0, :pc_lq_instr_trace_mode] => :pc_lq_instr_trace_mode
  port [:pc0, :pc_lq_instr_trace_tid] => :pc_lq_instr_trace_tid
  port [:pc0, :pc_xu_instr_trace_mode] => :pc_xu_instr_trace_mode
  port [:pc0, :pc_xu_instr_trace_tid] => :pc_xu_instr_trace_tid
  port :xu_pc_perfmon_alert => [:pc0, :xu_pc_perfmon_alert]
  port [:pc0, :pc_xu_spr_cesr1_pmae] => :pc_xu_spr_cesr1_pmae
  port [:pc0, :pc_lq_init_reset] => :pc_lq_init_reset
  port [:pc0, :pc_iu_init_reset] => :pc_iu_init_reset
  port [:pc0, :ac_an_pm_thread_running] => :ac_an_pm_thread_running
  port :an_ac_pm_thread_stop => [:pc0, :an_ac_pm_thread_stop]
  port :an_ac_pm_fetch_halt => [:pc0, :an_ac_pm_fetch_halt]
  port [:pc0, :pc_iu_pm_fetch_halt] => :pc_iu_pm_fetch_halt
  port [:pc0, :ac_an_power_managed] => :ac_an_power_managed
  port [:pc0, :ac_an_rvwinkle_mode] => :ac_an_rvwinkle_mode
  port [:pc0, :pc_xu_pm_hold_thread] => :pc_xu_pm_hold_thread
  port :xu_pc_spr_ccr0_pme => [:pc0, :xu_pc_spr_ccr0_pme]
  port :xu_pc_spr_ccr0_we => [:pc0, :xu_pc_spr_ccr0_we]
  port :an_ac_gsd_test_enable_dc => [:pc0, :an_ac_gsd_test_enable_dc]
  port :an_ac_gsd_test_acmode_dc => [:pc0, :an_ac_gsd_test_acmode_dc]
  port :an_ac_ccflush_dc => [:pc0, :an_ac_ccflush_dc]
  port :an_ac_ccenable_dc => [:pc0, :an_ac_ccenable_dc]
  port :an_ac_lbist_en_dc => [:pc0, :an_ac_lbist_en_dc]
  port :an_ac_lbist_ip_dc => [:pc0, :an_ac_lbist_ip_dc]
  port :an_ac_lbist_ac_mode_dc => [:pc0, :an_ac_lbist_ac_mode_dc]
  port :an_ac_scan_diag_dc => [:pc0, :an_ac_scan_diag_dc]
  port :an_ac_scan_dis_dc_b => [:pc0, :an_ac_scan_dis_dc_b]
  port :an_ac_rtim_sl_thold_7 => [:pc0, :an_ac_rtim_sl_thold_7]
  port :an_ac_func_sl_thold_7 => [:pc0, :an_ac_func_sl_thold_7]
  port :an_ac_func_nsl_thold_7 => [:pc0, :an_ac_func_nsl_thold_7]
  port :an_ac_ary_nsl_thold_7 => [:pc0, :an_ac_ary_nsl_thold_7]
  port :an_ac_sg_7 => [:pc0, :an_ac_sg_7]
  port :an_ac_fce_7 => [:pc0, :an_ac_fce_7]
  port :an_ac_scan_type_dc => [:pc0, :an_ac_scan_type_dc]
  port [:pc0, :pc_rp_ccflush_out_dc] => :pc_rp_ccflush_out_dc
  port [:pc0, :pc_rp_gptr_sl_thold_4] => :pc_rp_gptr_sl_thold_4
  port [:pc0, :pc_rp_time_sl_thold_4] => :pc_rp_time_sl_thold_4
  port [:pc0, :pc_rp_repr_sl_thold_4] => :pc_rp_repr_sl_thold_4
  port [:pc0, :pc_rp_abst_sl_thold_4] => :pc_rp_abst_sl_thold_4
  port [:pc0, :pc_rp_abst_slp_sl_thold_4] => :pc_rp_abst_slp_sl_thold_4
  port [:pc0, :pc_rp_regf_sl_thold_4] => :pc_rp_regf_sl_thold_4
  port [:pc0, :pc_rp_regf_slp_sl_thold_4] => :pc_rp_regf_slp_sl_thold_4
  port [:pc0, :pc_rp_func_sl_thold_4] => :pc_rp_func_sl_thold_4
  port [:pc0, :pc_rp_func_slp_sl_thold_4] => :pc_rp_func_slp_sl_thold_4
  port [:pc0, :pc_rp_cfg_sl_thold_4] => :pc_rp_cfg_sl_thold_4
  port [:pc0, :pc_rp_cfg_slp_sl_thold_4] => :pc_rp_cfg_slp_sl_thold_4
  port [:pc0, :pc_rp_func_nsl_thold_4] => :pc_rp_func_nsl_thold_4
  port [:pc0, :pc_rp_func_slp_nsl_thold_4] => :pc_rp_func_slp_nsl_thold_4
  port [:pc0, :pc_rp_ary_nsl_thold_4] => :pc_rp_ary_nsl_thold_4
  port [:pc0, :pc_rp_ary_slp_nsl_thold_4] => :pc_rp_ary_slp_nsl_thold_4
  port [:pc0, :pc_rp_rtim_sl_thold_4] => :pc_rp_rtim_sl_thold_4
  port [:pc0, :pc_rp_sg_4] => :pc_rp_sg_4
  port [:pc0, :pc_rp_fce_4] => :pc_rp_fce_4
  port [:pc0, :pc_fu_ccflush_dc] => :pc_fu_ccflush_dc
  port [:pc0, :pc_fu_gptr_sl_thold_3] => :pc_fu_gptr_sl_thold_3
  port [:pc0, :pc_fu_time_sl_thold_3] => :pc_fu_time_sl_thold_3
  port [:pc0, :pc_fu_repr_sl_thold_3] => :pc_fu_repr_sl_thold_3
  port [:pc0, :pc_fu_abst_sl_thold_3] => :pc_fu_abst_sl_thold_3
  port [:pc0, :pc_fu_abst_slp_sl_thold_3] => :pc_fu_abst_slp_sl_thold_3
  port [:pc0, :pc_fu_func_sl_thold_3] => :pc_fu_func_sl_thold_3
  port [:pc0, :pc_fu_func_slp_sl_thold_3] => :pc_fu_func_slp_sl_thold_3
  port [:pc0, :pc_fu_cfg_sl_thold_3] => :pc_fu_cfg_sl_thold_3
  port [:pc0, :pc_fu_cfg_slp_sl_thold_3] => :pc_fu_cfg_slp_sl_thold_3
  port [:pc0, :pc_fu_func_nsl_thold_3] => :pc_fu_func_nsl_thold_3
  port [:pc0, :pc_fu_func_slp_nsl_thold_3] => :pc_fu_func_slp_nsl_thold_3
  port [:pc0, :pc_fu_ary_nsl_thold_3] => :pc_fu_ary_nsl_thold_3
  port [:pc0, :pc_fu_ary_slp_nsl_thold_3] => :pc_fu_ary_slp_nsl_thold_3
  port [:pc0, :pc_fu_sg_3] => :pc_fu_sg_3
  port [:pc0, :pc_fu_fce_3] => :pc_fu_fce_3
  port :pc_gptr_scan_in => [:pc0, :gptr_scan_in]
  port :pc_ccfg_scan_in => [:pc0, :ccfg_scan_in]
  port :pc_bcfg_scan_in => [:pc0, :bcfg_scan_in]
  port :pc_dcfg_scan_in => [:pc0, :dcfg_scan_in]
  port :pc_func_scan_in => [:pc0, :func_scan_in]
  port [:pc0, :gptr_scan_out] => :pc_gptr_scan_out
  port [:pc0, :ccfg_scan_out] => :pc_ccfg_scan_out
  port [:pc0, :bcfg_scan_out] => :pc_bcfg_scan_out
  port [:pc0, :dcfg_scan_out] => :pc_dcfg_scan_out
  port [:pc0, :func_scan_out] => :pc_func_scan_out

  instance :dp_a_fuq, Fu
  port :fu_abst_scan_in => [:dp_a_fuq, :abst_scan_in]
  port :an_ac_lbist_en_dc => [:dp_a_fuq, :an_ac_lbist_en_dc]
  port :fu_bcfg_scan_in => [:dp_a_fuq, :bcfg_scan_in]
  port :fu_ccfg_scan_in => [:dp_a_fuq, :ccfg_scan_in]
  port :cp_axu_i0_t1_v => [:dp_a_fuq, :cp_axu_i0_t1_v]
  port :cp_axu_i0_t0_t1_t => [:dp_a_fuq, :cp_axu_i0_t0_t1_t]
  port :cp_axu_i0_t1_t1_t => [:dp_a_fuq, :cp_axu_i0_t1_t1_t]
  port :cp_axu_i0_t0_t1_p => [:dp_a_fuq, :cp_axu_i0_t0_t1_p]
  port :cp_axu_i0_t1_t1_p => [:dp_a_fuq, :cp_axu_i0_t1_t1_p]
  port :cp_axu_i1_t1_v => [:dp_a_fuq, :cp_axu_i1_t1_v]
  port :cp_axu_i1_t0_t1_t => [:dp_a_fuq, :cp_axu_i1_t0_t1_t]
  port :cp_axu_i1_t1_t1_t => [:dp_a_fuq, :cp_axu_i1_t1_t1_t]
  port :cp_axu_i1_t0_t1_p => [:dp_a_fuq, :cp_axu_i1_t0_t1_p]
  port :cp_axu_i1_t1_t1_p => [:dp_a_fuq, :cp_axu_i1_t1_t1_p]
  port :cp_flush => [:dp_a_fuq, :cp_flush]
  port :cp_t0_next_itag => [:dp_a_fuq, :cp_t0_next_itag]
  port :cp_t1_next_itag => [:dp_a_fuq, :cp_t1_next_itag]
  port :fu_dcfg_scan_in => [:dp_a_fuq, :dcfg_scan_in]
  port :fu_func_scan_in => [:dp_a_fuq, :func_scan_in]
  port :fu_gptr_scan_in => [:dp_a_fuq, :gptr_scan_in]
  port :iu_xx_t0_zap_itag => [:dp_a_fuq, :iu_xx_t0_zap_itag]
  port :iu_xx_t1_zap_itag => [:dp_a_fuq, :iu_xx_t1_zap_itag]
  port :fu_debug_bus_in => [:dp_a_fuq, :debug_bus_in]
  port :fu_coretrace_ctrls_in => [:dp_a_fuq, :coretrace_ctrls_in]
  port [:dp_a_fuq, :debug_bus_out] => :fu_debug_bus_out
  port [:dp_a_fuq, :coretrace_ctrls_out] => :fu_coretrace_ctrls_out
  port :fu_event_bus_in => [:dp_a_fuq, :event_bus_in]
  port [:dp_a_fuq, :event_bus_out] => :fu_event_bus_out
  port :lq_fu_ex4_eff_addr => [:dp_a_fuq, :lq_fu_ex4_eff_addr]
  port :lq_fu_ex5_load_data => [:dp_a_fuq, :lq_fu_ex5_load_data]
  port :lq_fu_ex5_load_le => [:dp_a_fuq, :lq_fu_ex5_load_le]
  port :lq_fu_ex5_load_tag => [:dp_a_fuq, :lq_fu_ex5_load_tag]
  port :lq_fu_ex5_load_val => [:dp_a_fuq, :lq_fu_ex5_load_val]
  port :lq_fu_ex5_abort => [:dp_a_fuq, :lq_fu_ex5_abort]
  port [:dp_a_fuq, :fu_lq_ex3_abort] => :fu_lq_ex3_abort
  port [:dp_a_fuq, :axu0_rv_ex2_s1_abort] => :axu0_rv_ex2_s1_abort
  port [:dp_a_fuq, :axu0_rv_ex2_s2_abort] => :axu0_rv_ex2_s2_abort
  port [:dp_a_fuq, :axu0_rv_ex2_s3_abort] => :axu0_rv_ex2_s3_abort
  port :lq_gpr_rel_we => [:dp_a_fuq, :lq_gpr_rel_we]
  port :lq_gpr_rel_le => [:dp_a_fuq, :lq_gpr_rel_le]
  port :lq_gpr_rel_wa => [:dp_a_fuq, :lq_gpr_rel_wa]
  port :lq_gpr_rel_wd => [:dp_a_fuq, :lq_gpr_rel_wd]
  port :lq_rv_itag0 => [:dp_a_fuq, :lq_rv_itag0]
  port :lq_rv_itag0_spec => [:dp_a_fuq, :lq_rv_itag0_spec]
  port :lq_rv_itag0_vld => [:dp_a_fuq, :lq_rv_itag0_vld]
  port :lq_rv_itag1_restart => [:dp_a_fuq, :lq_rv_itag1_restart]
  port :clk => [:dp_a_fuq, :clk]
  port :rst => [:dp_a_fuq, :rst]
  port :pc_fu_abist_di_0 => [:dp_a_fuq, :pc_fu_abist_di_0]
  port :pc_fu_abist_di_1 => [:dp_a_fuq, :pc_fu_abist_di_1]
  port :pc_fu_abist_ena_dc => [:dp_a_fuq, :pc_fu_abist_ena_dc]
  port :pc_fu_abist_grf_renb_0 => [:dp_a_fuq, :pc_fu_abist_grf_renb_0]
  port :pc_fu_abist_grf_renb_1 => [:dp_a_fuq, :pc_fu_abist_grf_renb_1]
  port :pc_fu_abist_grf_wenb_0 => [:dp_a_fuq, :pc_fu_abist_grf_wenb_0]
  port :pc_fu_abist_grf_wenb_1 => [:dp_a_fuq, :pc_fu_abist_grf_wenb_1]
  port :pc_fu_abist_raddr_0 => [:dp_a_fuq, :pc_fu_abist_raddr_0]
  port :pc_fu_abist_raddr_1 => [:dp_a_fuq, :pc_fu_abist_raddr_1]
  port :pc_fu_abist_raw_dc_b => [:dp_a_fuq, :pc_fu_abist_raw_dc_b]
  port :pc_fu_abist_waddr_0 => [:dp_a_fuq, :pc_fu_abist_waddr_0]
  port :pc_fu_abist_waddr_1 => [:dp_a_fuq, :pc_fu_abist_waddr_1]
  port :pc_fu_abist_wl144_comp_ena => [:dp_a_fuq, :pc_fu_abist_wl144_comp_ena]
  port :pc_fu_abst_sl_thold_3 => [:dp_a_fuq, :pc_fu_abst_sl_thold_3]
  port :pc_fu_abst_slp_sl_thold_3 => [:dp_a_fuq, :pc_fu_abst_slp_sl_thold_3]
  port :pc_fu_ary_nsl_thold_3 => [:dp_a_fuq, :pc_fu_ary_nsl_thold_3]
  port :pc_fu_ary_slp_nsl_thold_3 => [:dp_a_fuq, :pc_fu_ary_slp_nsl_thold_3]
  port :pc_fu_ccflush_dc => [:dp_a_fuq, :pc_fu_ccflush_dc]
  port :pc_fu_cfg_sl_thold_3 => [:dp_a_fuq, :pc_fu_cfg_sl_thold_3]
  port :pc_fu_cfg_slp_sl_thold_3 => [:dp_a_fuq, :pc_fu_cfg_slp_sl_thold_3]
  port :pc_fu_debug_mux_ctrls => [:dp_a_fuq, :pc_fu_debug_mux_ctrls]
  port :pc_fu_event_count_mode => [:dp_a_fuq, :pc_fu_event_count_mode]
  port :pc_fu_fce_3 => [:dp_a_fuq, :pc_fu_fce_3]
  port :pc_fu_func_nsl_thold_3 => [:dp_a_fuq, :pc_fu_func_nsl_thold_3]
  port :pc_fu_func_sl_thold_3 => [:dp_a_fuq, :pc_fu_func_sl_thold_3]
  port :pc_fu_func_slp_nsl_thold_3 => [:dp_a_fuq, :pc_fu_func_slp_nsl_thold_3]
  port :pc_fu_func_slp_sl_thold_3 => [:dp_a_fuq, :pc_fu_func_slp_sl_thold_3]
  port :pc_fu_gptr_sl_thold_3 => [:dp_a_fuq, :pc_fu_gptr_sl_thold_3]
  port :pc_fu_inj_regfile_parity => [:dp_a_fuq, :pc_fu_inj_regfile_parity]
  port :pc_fu_ram_active => [:dp_a_fuq, :pc_fu_ram_active]
  port :pc_fu_repr_sl_thold_3 => [:dp_a_fuq, :pc_fu_repr_sl_thold_3]
  port :pc_fu_sg_3 => [:dp_a_fuq, :pc_fu_sg_3]
  port :pc_fu_time_sl_thold_3 => [:dp_a_fuq, :pc_fu_time_sl_thold_3]
  port :pc_fu_trace_bus_enable => [:dp_a_fuq, :pc_fu_trace_bus_enable]
  port :pc_fu_event_bus_enable => [:dp_a_fuq, :pc_fu_event_bus_enable]
  port :pc_fu_instr_trace_mode => [:dp_a_fuq, :pc_fu_instr_trace_mode]
  port :pc_fu_instr_trace_tid => [:dp_a_fuq, :pc_fu_instr_trace_tid]
  port :fu_repr_scan_in => [:dp_a_fuq, :repr_scan_in]
  port :rv_axu0_ex0_instr => [:dp_a_fuq, :rv_axu0_ex0_instr]
  port :rv_axu0_ex0_itag => [:dp_a_fuq, :rv_axu0_ex0_itag]
  port :rv_axu0_s1_p => [:dp_a_fuq, :rv_axu0_s1_p]
  port :rv_axu0_s1_t => [:dp_a_fuq, :rv_axu0_s1_t]
  port :rv_axu0_s1_v => [:dp_a_fuq, :rv_axu0_s1_v]
  port :rv_axu0_s2_p => [:dp_a_fuq, :rv_axu0_s2_p]
  port :rv_axu0_s2_t => [:dp_a_fuq, :rv_axu0_s2_t]
  port :rv_axu0_s2_v => [:dp_a_fuq, :rv_axu0_s2_v]
  port :rv_axu0_s3_p => [:dp_a_fuq, :rv_axu0_s3_p]
  port :rv_axu0_s3_t => [:dp_a_fuq, :rv_axu0_s3_t]
  port :rv_axu0_s3_v => [:dp_a_fuq, :rv_axu0_s3_v]
  port :rv_axu0_ex0_t1_p => [:dp_a_fuq, :rv_axu0_ex0_t1_p]
  port :rv_axu0_ex0_t1_v => [:dp_a_fuq, :rv_axu0_ex0_t1_v]
  port :rv_axu0_ex0_t2_p => [:dp_a_fuq, :rv_axu0_ex0_t2_p]
  port :rv_axu0_ex0_t3_p => [:dp_a_fuq, :rv_axu0_ex0_t3_p]
  port :rv_axu0_ex0_ucode => [:dp_a_fuq, :rv_axu0_ex0_ucode]
  port :rv_axu0_vld => [:dp_a_fuq, :rv_axu0_vld]
  port :fu_slowspr_addr_in => [:dp_a_fuq, :slowspr_addr_in]
  port :fu_slowspr_data_in => [:dp_a_fuq, :slowspr_data_in]
  port :fu_slowspr_done_in => [:dp_a_fuq, :slowspr_done_in]
  port :fu_slowspr_etid_in => [:dp_a_fuq, :slowspr_etid_in]
  port :fu_slowspr_rw_in => [:dp_a_fuq, :slowspr_rw_in]
  port :fu_slowspr_val_in => [:dp_a_fuq, :slowspr_val_in]
  port :an_ac_scan_diag_dc => [:dp_a_fuq, :tc_ac_scan_diag_dc]
  port :an_ac_scan_dis_dc_b => [:dp_a_fuq, :tc_ac_scan_dis_dc_b]
  port :fu_time_scan_in => [:dp_a_fuq, :time_scan_in]
  port :xu_fu_msr_fe0 => [:dp_a_fuq, :xu_fu_msr_fe0]
  port :xu_fu_msr_fe1 => [:dp_a_fuq, :xu_fu_msr_fe1]
  port :xu_fu_msr_fp => [:dp_a_fuq, :xu_fu_msr_fp]
  port :xu_fu_msr_gs => [:dp_a_fuq, :xu_fu_msr_gs]
  port :xu_fu_msr_pr => [:dp_a_fuq, :xu_fu_msr_pr]
  port [:dp_a_fuq, :abst_scan_out] => :fu_abst_scan_out
  port [:dp_a_fuq, :axu0_cr_w4a] => :axu0_cr_w4a
  port [:dp_a_fuq, :axu0_cr_w4d] => :axu0_cr_w4d
  port [:dp_a_fuq, :axu0_cr_w4e] => :axu0_cr_w4e
  port [:dp_a_fuq, :axu0_iu_async_fex] => :axu0_iu_async_fex
  port [:dp_a_fuq, :axu0_iu_exception] => :axu0_iu_exception
  port [:dp_a_fuq, :axu0_iu_exception_val] => :axu0_iu_exception_val
  port [:dp_a_fuq, :axu0_iu_execute_vld] => :axu0_iu_execute_vld
  port [:dp_a_fuq, :axu0_iu_flush2ucode] => :axu0_iu_flush2ucode
  port [:dp_a_fuq, :axu0_iu_flush2ucode_type] => :axu0_iu_flush2ucode_type
  port [:dp_a_fuq, :axu0_iu_itag] => :axu0_iu_itag
  port [:dp_a_fuq, :axu0_iu_n_flush] => :axu0_iu_n_flush
  port [:dp_a_fuq, :axu0_iu_n_np1_flush] => :axu0_iu_n_np1_flush
  port [:dp_a_fuq, :axu0_iu_np1_flush] => :axu0_iu_np1_flush
  port [:dp_a_fuq, :axu0_iu_perf_events] => :axu0_iu_perf_events
  port [:dp_a_fuq, :axu0_rv_itag] => :axu0_rv_itag
  port [:dp_a_fuq, :axu0_rv_itag_vld] => :axu0_rv_itag_vld
  port [:dp_a_fuq, :axu0_rv_itag_abort] => :axu0_rv_itag_abort
  port [:dp_a_fuq, :axu0_rv_ord_complete] => :axu0_rv_ord_complete
  port [:dp_a_fuq, :axu0_rv_hold_all] => :axu0_rv_hold_all
  port [:dp_a_fuq, :axu1_iu_exception] => :axu1_iu_exception
  port [:dp_a_fuq, :axu1_iu_exception_val] => :axu1_iu_exception_val
  port [:dp_a_fuq, :axu1_iu_execute_vld] => :axu1_iu_execute_vld
  port [:dp_a_fuq, :axu1_iu_flush2ucode] => :axu1_iu_flush2ucode
  port [:dp_a_fuq, :axu1_iu_flush2ucode_type] => :axu1_iu_flush2ucode_type
  port [:dp_a_fuq, :axu1_iu_itag] => :axu1_iu_itag
  port [:dp_a_fuq, :axu1_iu_n_flush] => :axu1_iu_n_flush
  port [:dp_a_fuq, :axu1_iu_np1_flush] => :axu1_iu_np1_flush
  port [:dp_a_fuq, :axu1_rv_itag] => :axu1_rv_itag
  port [:dp_a_fuq, :axu1_rv_itag_vld] => :axu1_rv_itag_vld
  port [:dp_a_fuq, :axu1_rv_itag_abort] => :axu1_rv_itag_abort
  port [:dp_a_fuq, :axu1_iu_perf_events] => :axu1_iu_perf_events
  port [:dp_a_fuq, :axu1_rv_hold_all] => :axu1_rv_hold_all
  port [:dp_a_fuq, :bcfg_scan_out] => :fu_bcfg_scan_out
  port [:dp_a_fuq, :ccfg_scan_out] => :fu_ccfg_scan_out
  port [:dp_a_fuq, :dcfg_scan_out] => :fu_dcfg_scan_out
  port [:dp_a_fuq, :fu_lq_ex2_store_data_val] => :fu_lq_ex2_store_data_val
  port [:dp_a_fuq, :fu_lq_ex2_store_itag] => :fu_lq_ex2_store_itag
  port [:dp_a_fuq, :fu_lq_ex3_store_data] => :fu_lq_ex3_store_data
  port [:dp_a_fuq, :fu_lq_ex3_sto_parity_err] => :fu_lq_ex3_sto_parity_err
  port [:dp_a_fuq, :fu_pc_err_regfile_parity] => :fu_pc_err_regfile_parity
  port [:dp_a_fuq, :fu_pc_err_regfile_ue] => :fu_pc_err_regfile_ue
  port [:dp_a_fuq, :fu_pc_ram_data] => :fu_pc_ram_data
  port [:dp_a_fuq, :fu_pc_ram_data_val] => :fu_pc_ram_data_val
  port [:dp_a_fuq, :func_scan_out] => :fu_func_scan_out
  port [:dp_a_fuq, :gptr_scan_out] => :fu_gptr_scan_out
  port [:dp_a_fuq, :repr_scan_out] => :fu_repr_scan_out
  port [:dp_a_fuq, :slowspr_addr_out] => :fu_slowspr_addr_out
  port [:dp_a_fuq, :slowspr_data_out] => :fu_slowspr_data_out
  port [:dp_a_fuq, :slowspr_done_out] => :fu_slowspr_done_out
  port [:dp_a_fuq, :slowspr_etid_out] => :fu_slowspr_etid_out
  port [:dp_a_fuq, :slowspr_rw_out] => :fu_slowspr_rw_out
  port [:dp_a_fuq, :slowspr_val_out] => :fu_slowspr_val_out
  port [:dp_a_fuq, :time_scan_out] => :fu_time_scan_out

  behavior do
    pc_fu_instr_trace_mode <= lit(0, width: 1)
    pc_fu_instr_trace_tid <= lit(0, width: 2)
  end
end
