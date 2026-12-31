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
# //  Description: Pervasive Core Registers + Error Reporting
# //
# //*****************************************************************************

# dev/verilog/work/pcq_regs.v:38 (fixed configuration)
class PcqRegs < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcq_regs"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :scan_dis_dc_b
  input :lcb_clkoff_dc_b
  input :lcb_d_mode_dc
  input :lcb_mpw1_dc_b
  input :lcb_mpw2_dc_b
  input :lcb_delay_lclkr_dc
  input :lcb_act_dis_dc
  input :lcb_func_slp_sl_thold_0
  input :lcb_cfg_sl_thold_0
  input :lcb_cfg_slp_sl_thold_0
  input :lcb_sg_0
  input :ccfg_scan_in
  input :bcfg_scan_in
  input :dcfg_scan_in
  input :func_scan_in
  output :ccfg_scan_out
  output :bcfg_scan_out
  output :dcfg_scan_out
  output :func_scan_out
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
  output :rg_ck_fast_xstop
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
  output :rg_rg_load_sramd
  output :rg_rg_sramd_din, width: 64
  output :ac_an_pm_thread_running
  output :pc_iu_stop
  output :pc_iu_step
  output :pc_iu_dbg_action, width: 3
  output :pc_iu_spr_dbcr0_edm
  output :pc_xu_spr_dbcr0_edm
  input :xu_pc_running
  input :iu_pc_stop_dbg_event
  input :xu_pc_stop_dnh_instr
  input :iu_pc_step_done
  input :an_ac_pm_thread_stop
  input :an_ac_pm_fetch_halt
  output :pc_iu_pm_fetch_halt
  input :ct_rg_power_managed
  input :ct_rg_hold_during_init
  input :an_ac_debug_stop
  output :pc_xu_extirpts_dis_on_stop
  output :pc_xu_timebase_dis_on_stop
  output :pc_xu_decrem_dis_on_stop
  output :rg_ct_dis_pwr_savings
  input :sp_rg_trace_bus_enable
  output :rg_db_trace_bus_enable
  output :pc_iu_trace_bus_enable
  output :pc_fu_trace_bus_enable
  output :pc_rv_trace_bus_enable
  output :pc_mm_trace_bus_enable
  output :pc_xu_trace_bus_enable
  output :pc_lq_trace_bus_enable
  output :rg_db_debug_mux_ctrls, width: 11
  output :pc_iu_debug_mux1_ctrls, width: 11
  output :pc_iu_debug_mux2_ctrls, width: 11
  output :pc_fu_debug_mux_ctrls, width: 11
  output :pc_rv_debug_mux_ctrls, width: 11
  output :pc_mm_debug_mux_ctrls, width: 11
  output :pc_xu_debug_mux_ctrls, width: 11
  output :pc_lq_debug_mux1_ctrls, width: 11
  output :pc_lq_debug_mux2_ctrls, width: 11
  output :dbg_scom, width: 12
  output :dbg_thrctls, width: 25
  output :dbg_ram, width: 16
  output :dbg_fir0_err, width: 28
  output :dbg_fir1_err, width: 20
  output :dbg_fir2_err, width: 20
  output :dbg_fir_misc, width: 15

  wire :cfg_slat_lclk
  wire :tidn
  wire :tiup
  wire :tidn_32, width: 32
  wire :bcfg_siv, width: 55
  wire :bcfg_sov, width: 55
  wire :dcfg_siv, width: 123
  wire :dcfg_sov, width: 123
  wire :func_siv, width: 630
  wire :func_sov, width: 630
  wire :lcb_func_slp_sl_thold_0_b
  wire :lcb_cfg_slp_sl_thold_0_b
  wire :force_cfgslp
  wire :force_funcslp
  wire :cfgslp_d1clk
  wire :cfgslp_d2clk
  wire :cfgslp_lclk
  wire :cfg_slat_force
  wire :cfg_slat_d2clk
  wire :cfg_slat_thold_b
  wire :scom_cch_q
  wire :scom_dch_q
  wire :scom_act
  wire :scom_local_act
  wire :scom_wr_act
  wire :sc_r_nw
  wire :sc_ack
  wire :sc_rdata, width: 64
  wire :sc_wdata, width: 64
  wire :sc_ack_info, width: 2
  wire :sc_wparity_out
  wire :sc_wparity
  wire :scom_fsm_err
  wire :scom_ack_err
  wire :scaddr_predecode, width: 6
  wire :scaddr_dec_d, width: 64
  wire :scaddr_v, width: 64
  wire :andmask_ones, width: 64
  wire :sc_req_d
  wire :sc_req_q
  wire :sc_wr_d
  wire :sc_wr_q
  wire :scaddr_v_d, width: 64
  wire :scaddr_v_q, width: 64
  wire :scaddr_nvld_d
  wire :scaddr_nvld_q
  wire :sc_wr_nvld_d
  wire :sc_wr_nvld_q
  wire :sc_rd_nvld_d
  wire :sc_rd_nvld_q
  wire :ramc_instr_in, width: 4
  wire :ramc_mode_in
  wire :ramc_thread_in
  wire :ramc_execute_in
  wire :ramc_msr_ovrid_in, width: 4
  wire :ramc_force_cmplt_in
  wire :ramc_force_flush_in, width: 2
  wire :ramc_spare_in, width: 4
  wire :ramc_status_in, width: 5
  wire :or_ramc_load
  wire :and_ramc_ones
  wire :and_ramc_load
  wire :or_ramc, width: 64
  wire :and_ramc, width: 64
  wire :rami_d, width: 32
  wire :rami_q, width: 32
  wire :rami_out, width: 64
  wire :ramc_d, width: 23
  wire :ramc_q, width: 23
  wire :ramc_out, width: 64
  wire :ramic_out, width: 64
  wire :ramd_d, width: 64
  wire :ramd_q, width: 64
  wire :ramdh_out, width: 64
  wire :ramdl_out, width: 64
  wire :rg_rg_ram_mode
  wire :ramd_load_zeros
  wire :xu_ramd_load_data_d, width: 65
  wire :xu_ramd_load_data_q, width: 65
  wire :xu_ramd_load_data, width: 64
  wire :fu_ramd_load_data_d, width: 64
  wire :fu_ramd_load_data_q, width: 64
  wire :lq_ramd_load_data_d, width: 65
  wire :lq_ramd_load_data_q, width: 65
  wire :lq_ramd_load_data, width: 64
  wire :xu_ram_data_val_q
  wire :fu_ram_data_val_q
  wire :lq_ram_data_val_q
  wire :ram_mode_d
  wire :ram_mode_q
  wire :ram_active_out
  wire :ram_active_d, width: 2
  wire :ram_active_q, width: 2
  wire :ram_execute_d
  wire :ram_execute_q
  wire :ram_unsupported_q
  wire :ram_interrupt_q
  wire :ram_done_q
  wire :ram_msrovren_d
  wire :ram_msrovren_q
  wire :ram_msrovrpr_d
  wire :ram_msrovrpr_q
  wire :ram_msrovrgs_d
  wire :ram_msrovrgs_q
  wire :ram_msrovrde_d
  wire :ram_msrovrde_q
  wire :ram_force_d
  wire :ram_force_q
  wire :ram_flush_d, width: 2
  wire :ram_flush_q, width: 2
  wire :load_sramd_d
  wire :load_sramd_q
  wire :ramCmpltCntr_in, width: 2
  wire :ramCmpltCntr_q, width: 2
  wire :rammed_thrd_running
  wire :rammed_thrd_running_chk
  wire :two_ram_executes_chk
  wire :ram_mode_ends_wo_done_chk
  wire :rammed_instr_overrun
  wire :ramc_error_status
  wire :or_thrctl_load
  wire :and_thrctl_ones
  wire :and_thrctl_load
  wire :or_thrctl, width: 64
  wire :and_thrctl, width: 64
  wire :thrctl_out, width: 64
  wire :thrctl1_d, width: 12
  wire :thrctl1_q, width: 12
  wire :thrctl2_d, width: 8
  wire :thrctl2_q, width: 8
  wire :thrctl_stop_in
  wire :thrctl_step_in
  wire :thrctl_run_in
  wire :thrctl_debug_stop_in
  wire :thrctl_stop_summary_in, width: 4
  wire :thrctl_spare1_in, width: 2
  wire :thrctl_step_ovrun_in
  wire :thrctl_ramc_err_in
  wire :thrctl_misc_dbg_in, width: 3
  wire :thrctl_spare2_in, width: 5
  wire :tx_stop_d
  wire :tx_stop_q
  wire :extirpts_dis_d
  wire :extirpts_dis_q
  wire :timebase_dis_d
  wire :timebase_dis_q
  wire :decrem_dis_d
  wire :decrem_dis_q
  wire :ext_debug_stop_q
  wire :external_debug_stop
  wire :stop_dbg_event_q
  wire :stop_dbg_dnh_q
  wire :stop_for_debug
  wire :pm_thread_stop_q
  wire :pm_fetch_halt_q
  wire :step_done_q
  wire :tx_step_d
  wire :tx_step_q
  wire :tx_step_req_d
  wire :tx_step_req_q
  wire :tx_step_val_d
  wire :tx_step_val_q
  wire :tx_step_overrun
  wire :instr_step_overrun
  wire :or_pccr0_load
  wire :and_pccr0_ones
  wire :and_pccr0_load
  wire :or_pccr0, width: 64
  wire :and_pccr0, width: 64
  wire :pccr0_out, width: 64
  wire :pccr0_par_err
  wire :pccr0_par_in, width: 19
  wire :pccr0_d, width: 15
  wire :pccr0_q, width: 15
  wire :pccr0_par_d
  wire :pccr0_par_q
  wire :debug_mode_d
  wire :debug_mode_q
  wire :debug_mode_act
  wire :trace_bus_enable_d
  wire :trace_bus_enable_q
  wire :ram_enab_d
  wire :ram_enab_q
  wire :ram_enab_act
  wire :ram_ctrl_act
  wire :ram_data_act
  wire :errinj_enab_d
  wire :errinj_enab_q
  wire :errinj_enab_act
  wire :errinj_enab_scom_act
  wire :rg_rg_xstop_report_ovride
  wire :rg_rg_fast_xstop_enable
  wire :rg_rg_dis_overrun_chks
  wire :rg_rg_maxRecErrCntrValue
  wire :rg_rg_gateRecErrCntr
  wire :recErrCntr_pargen
  wire :incr_recErrCntr, width: 4
  wire :recErrCntr_in, width: 4
  wire :recErrCntr_q, width: 4
  wire :pccr0_pervModes_in, width: 8
  wire :pccr0_spare_in, width: 4
  wire :pccr0_dbgActSel_in, width: 3
  wire :pccr0_dba_active_d
  wire :pccr0_dba_active_q
  wire :or_spattn_load
  wire :and_spattn_ones
  wire :and_spattn_load
  wire :or_spattn, width: 64
  wire :and_spattn, width: 64
  wire :spattn_out, width: 64
  wire :spattn_par_err
  wire :spattn_par_d
  wire :spattn_par_q
  wire :spattn_data_d
  wire :spattn_data_q
  wire :spattn_mask_d
  wire :spattn_mask_q
  wire :spattn_out_masked
  wire :spattn_unused, width: 15
  wire :spattn_attn_instr_in
  wire :err_attention_instr_q
  wire :ardsr_data_in, width: 22
  wire :ardsr_out, width: 64
  wire :ardsr_d, width: 22
  wire :ardsr_q, width: 22
  wire :idsr_data_in, width: 22
  wire :idsr_out, width: 64
  wire :idsr_d, width: 22
  wire :idsr_q, width: 22
  wire :mpdsr_data_in, width: 22
  wire :mpdsr_out, width: 64
  wire :mpdsr_d, width: 22
  wire :mpdsr_q, width: 22
  wire :xdsr_data_in, width: 11
  wire :xdsr_out, width: 64
  wire :xdsr_d, width: 11
  wire :xdsr_q, width: 11
  wire :ldsr_data_in, width: 22
  wire :ldsr_out, width: 64
  wire :ldsr_d, width: 22
  wire :ldsr_q, width: 22
  wire :errinj_out, width: 64
  wire :errinj_errtype_in, width: 23
  wire :errinj_d, width: 23
  wire :errinj_q, width: 23
  wire :rg_rg_ram_mode_xstop
  wire :rg_rg_xstop_err
  wire :rg_rg_any_fir_xstop
  wire :scom_reg_par_checks, width: 2
  wire :scaddr_fir
  wire :fir_func_si
  wire :fir_func_so
  wire :fir_mode_si
  wire :fir_mode_so
  wire :fir_data_out, width: 64
  wire :rg_rg_errinj_shutoff, width: 23
  wire :sc_parity_error_inj
  wire :inj_icache_parity_d
  wire :inj_icache_parity_q
  wire :inj_icachedir_parity_d
  wire :inj_icachedir_parity_q
  wire :inj_icachedir_multihit_d
  wire :inj_icachedir_multihit_q
  wire :inj_dcache_parity_d
  wire :inj_dcache_parity_q
  wire :inj_dcachedir_ldp_parity_d
  wire :inj_dcachedir_ldp_parity_q
  wire :inj_dcachedir_stp_parity_d
  wire :inj_dcachedir_stp_parity_q
  wire :inj_dcachedir_ldp_multihit_d
  wire :inj_dcachedir_ldp_multihit_q
  wire :inj_dcachedir_stp_multihit_d
  wire :inj_dcachedir_stp_multihit_q
  wire :inj_prefetcher_parity_d
  wire :inj_prefetcher_parity_q
  wire :inj_relq_parity_d
  wire :inj_relq_parity_q
  wire :inj_sprg_ecc_d
  wire :inj_sprg_ecc_q
  wire :inj_fx0regfile_parity_d
  wire :inj_fx0regfile_parity_q
  wire :inj_fx1regfile_parity_d
  wire :inj_fx1regfile_parity_q
  wire :inj_lqregfile_parity_d
  wire :inj_lqregfile_parity_q
  wire :inj_furegfile_parity_d
  wire :inj_furegfile_parity_q
  wire :inj_llbust_attempt_d
  wire :inj_llbust_attempt_q
  wire :inj_llbust_failed_d
  wire :inj_llbust_failed_q
  wire :inj_cpArray_parity_d
  wire :inj_cpArray_parity_q
  wire :errDbg_t0_d, width: 15
  wire :errDbg_t0_q, width: 15
  wire :errDbg_t1_d, width: 2
  wire :errDbg_t1_q, width: 2
  wire :errDbg_out, width: 32
  wire :dbg_ram_active_q, width: 2
  wire :dbg_spattn_data_q, width: 2
  wire :dbg_stop_dbg_event_q, width: 2
  wire :dbg_stop_dbg_dnh_q, width: 2
  wire :dbg_power_managed_q, width: 2
  wire :dbg_pm_thread_stop_q, width: 2
  wire :dbg_tx_stop_q, width: 2
  wire :dbg_thread_running_q, width: 2
  wire :dbg_tx_step_q, width: 2
  wire :dbg_tx_step_done_q, width: 2
  wire :dbg_tx_step_req_q, width: 2
  wire :ram_thread
  wire :unused_signals
  wire :scomsat_func_scan_in, width: 177
  wire :scomsat_func_scan_out, width: 177
  wire :scomsat_dcfg_scan_in, width: 2
  wire :scomsat_dcfg_scan_out, width: 2
  wire :axrv_dbgsel_reg_d_mode
  wire :axrv_dbgsel_reg_scin, width: 22
  wire :axrv_dbgsel_reg_scout, width: 22
  wire :iu_dbgsel_reg_d_mode
  wire :iu_dbgsel_reg_scin, width: 22
  wire :iu_dbgsel_reg_scout, width: 22
  wire :mmpc_dbgsel_reg_d_mode
  wire :mmpc_dbgsel_reg_scin, width: 22
  wire :mmpc_dbgsel_reg_scout, width: 22
  wire :xu_dbgsel_reg_d_mode
  wire :xu_dbgsel_reg_scin, width: 11
  wire :xu_dbgsel_reg_scout, width: 11
  wire :lq_dbgsel_reg_d_mode
  wire :lq_dbgsel_reg_scin, width: 22
  wire :lq_dbgsel_reg_scout, width: 22
  wire :pccr0_reg_d_mode
  wire :pccr0_reg_scin, width: 15
  wire :pccr0_reg_scout, width: 15
  wire :rec_err_cntr_d_mode
  wire :rec_err_cntr_scin, width: 4
  wire :rec_err_cntr_scout, width: 4
  wire :pccr0_par_d_mode
  wire :pccr0_par_scin
  wire :pccr0_par_scout
  wire :dcfg_stage1_d_mode
  wire :dcfg_stage1_scin, width: 4
  wire :dcfg_stage1_din, width: 4
  wire :dcfg_stage1_scout, width: 4
  wire :dcfg_stage1_dout, width: 4
  wire :thrctl1_reg_d_mode
  wire :thrctl1_reg_scin, width: 12
  wire :thrctl1_reg_scout, width: 12
  wire :thrctl2_reg_d_mode
  wire :thrctl2_reg_scin, width: 8
  wire :thrctl2_reg_scout, width: 8
  wire :spattn_data_reg_d_mode
  wire :spattn_data_reg_scin
  wire :spattn_data_reg_scout
  wire :spattn_mask_reg_d_mode
  wire :spattn_mask_reg_scin
  wire :spattn_mask_reg_scout
  wire :spattn_par_d_mode
  wire :spattn_par_scin
  wire :spattn_par_scout
  wire :bcfg_stage1_t0_d_mode
  wire :bcfg_stage1_t0_scin, width: 8
  wire :bcfg_stage1_t0_din, width: 8
  wire :bcfg_stage1_t0_scout, width: 8
  wire :bcfg_stage1_t0_dout, width: 8
  wire :bcfg_stage2_t0_d_mode
  wire :bcfg_stage2_t0_scin, width: 7
  wire :bcfg_stage2_t0_din, width: 7
  wire :bcfg_stage2_t0_scout, width: 7
  wire :bcfg_stage2_t0_dout, width: 7
  wire :errdbg_t0_d_mode
  wire :errdbg_t0_scin, width: 15
  wire :errdbg_t0_scout, width: 15
  wire :rami_reg_d_mode
  wire :rami_reg_scin, width: 32
  wire :rami_reg_scout, width: 32
  wire :ramc_reg_d_mode
  wire :ramc_reg_scin, width: 23
  wire :ramc_reg_scout, width: 23
  wire :ramd_reg_d_mode
  wire :ramd_reg_scin, width: 64
  wire :ramd_reg_scout, width: 64
  wire :fu_ram_din_d_mode
  wire :fu_ram_din_scin, width: 64
  wire :fu_ram_din_scout, width: 64
  wire :xu_ram_din_d_mode
  wire :xu_ram_din_scin, width: 65
  wire :xu_ram_din_scout, width: 65
  wire :lq_ram_din_d_mode
  wire :lq_ram_din_scin, width: 65
  wire :lq_ram_din_scout, width: 65
  wire :errinj_reg_d_mode
  wire :errinj_reg_scin, width: 23
  wire :errinj_reg_scout, width: 23
  wire :sc_misc_d_mode
  wire :sc_misc_scin, width: 8
  wire :sc_misc_din, width: 8
  wire :sc_misc_scout, width: 8
  wire :sc_misc_dout, width: 8
  wire :scaddr_dec_d_mode
  wire :scaddr_dec_scin, width: 64
  wire :scaddr_dec_scout, width: 64
  wire :func_stage1_d_mode
  wire :func_stage1_scin, width: 2
  wire :func_stage1_din, width: 2
  wire :func_stage1_scout, width: 2
  wire :func_stage1_dout, width: 2
  wire :inj_stage1_t0_d_mode
  wire :inj_stage1_t0_scin, width: 18
  wire :inj_stage1_t0_din, width: 18
  wire :inj_stage1_t0_scout, width: 18
  wire :inj_stage1_t0_dout, width: 18
  wire :func_stage3_d_mode
  wire :func_stage3_scin, width: 17
  wire :func_stage3_din, width: 17
  wire :func_stage3_scout, width: 17
  wire :func_stage3_dout, width: 17
  wire :ramc_status_in_0_0
  wire :ramc_status_in_1_1
  wire :ramc_status_in_2_2
  wire :ramc_status_in_3_3
  wire :ramc_status_in_4_4
  wire :ram_active_d_0_0
  wire :ram_active_d_1_1
  wire :ramd_d_31_0, width: 32
  wire :ramd_d_63_32, width: 32
  wire :thrctl_stop_summary_in_2_0, width: 3
  wire :thrctl_stop_summary_in_3_3
  wire :ardsr_data_in_10_0, width: 11
  wire :ardsr_data_in_21_11, width: 11
  wire :idsr_data_in_10_0, width: 11
  wire :idsr_data_in_21_11, width: 11
  wire :mpdsr_data_in_10_0, width: 11
  wire :mpdsr_data_in_21_11, width: 11
  wire :ldsr_data_in_10_0, width: 11
  wire :ldsr_data_in_21_11, width: 11
  wire :func_sov_201_194, width: 8

  instance :scomsat, TriSerialScom2
  port :clk => [:scomsat, :clk]
  port :rst => [:scomsat, :rst]
  port :vdd => [:scomsat, :vdd]
  port :gnd => [:scomsat, :gnd]
  port :lcb_func_slp_sl_thold_0 => [:scomsat, :scom_func_thold]
  port :lcb_sg_0 => [:scomsat, :sg]
  port :lcb_act_dis_dc => [:scomsat, :act_dis_dc]
  port :lcb_clkoff_dc_b => [:scomsat, :clkoff_dc_b]
  port :lcb_mpw1_dc_b => [:scomsat, :mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:scomsat, :mpw2_dc_b]
  port :lcb_d_mode_dc => [:scomsat, :d_mode_dc]
  port :lcb_delay_lclkr_dc => [:scomsat, :delay_lclkr_dc]
  port :scomsat_func_scan_in => [:scomsat, :func_scan_in]
  port [:scomsat, :func_scan_out] => :scomsat_func_scan_out
  port :cfg_slat_d2clk => [:scomsat, :dcfg_scan_dclk]
  port :cfg_slat_lclk => [:scomsat, :dcfg_scan_lclk]
  port :cfgslp_d1clk => [:scomsat, :dcfg_d1clk]
  port :cfgslp_d2clk => [:scomsat, :dcfg_d2clk]
  port :cfgslp_lclk => [:scomsat, :dcfg_lclk]
  port :scomsat_dcfg_scan_in => [:scomsat, :dcfg_scan_in]
  port [:scomsat, :dcfg_scan_out] => :scomsat_dcfg_scan_out
  port [:scomsat, :scom_local_act] => :scom_local_act
  port :an_ac_scom_sat_id => [:scomsat, :sat_id]
  port :scom_dch_q => [:scomsat, :scom_dch_in]
  port :scom_cch_q => [:scomsat, :scom_cch_in]
  port [:scomsat, :scom_dch_out] => :ac_an_scom_dch
  port [:scomsat, :scom_cch_out] => :ac_an_scom_cch
  port [:scomsat, :sc_req] => :sc_req_d
  port :sc_ack => [:scomsat, :sc_ack]
  port :sc_ack_info => [:scomsat, :sc_ack_info]
  port [:scomsat, :sc_r_nw] => :sc_r_nw
  port [:scomsat, :sc_addr] => :scaddr_predecode
  port :sc_rdata => [:scomsat, :sc_rdata]
  port [:scomsat, :sc_wdata] => :sc_wdata
  port [:scomsat, :sc_wparity] => :sc_wparity_out
  port [:scomsat, :scom_err] => :scom_fsm_err
  port :tidn => [:scomsat, :fsm_reset]

  instance :scaddr, TriScomAddrDecode
  port :scaddr_predecode => [:scaddr, :sc_addr]
  port [:scaddr, :scaddr_dec] => :scaddr_dec_d
  port :sc_req_d => [:scaddr, :sc_req]
  port :sc_r_nw => [:scaddr, :sc_r_nw]
  port [:scaddr, :scaddr_nvld] => :scaddr_nvld_d
  port [:scaddr, :sc_wr_nvld] => :sc_wr_nvld_d
  port [:scaddr, :sc_rd_nvld] => :sc_rd_nvld_d
  port :vdd => [:scaddr, :vd]
  port :gnd => [:scaddr, :gd]

  instance :fir_regs, PcqRegsFir
  port :vdd => [:fir_regs, :vdd]
  port :gnd => [:fir_regs, :gnd]
  port :clk => [:fir_regs, :clk]
  port :rst => [:fir_regs, :rst]
  port :lcb_clkoff_dc_b => [:fir_regs, :lcb_clkoff_dc_b]
  port :lcb_mpw1_dc_b => [:fir_regs, :lcb_mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:fir_regs, :lcb_mpw2_dc_b]
  port :lcb_delay_lclkr_dc => [:fir_regs, :lcb_delay_lclkr_dc]
  port :lcb_act_dis_dc => [:fir_regs, :lcb_act_dis_dc]
  port :lcb_sg_0 => [:fir_regs, :lcb_sg_0]
  port :lcb_func_slp_sl_thold_0 => [:fir_regs, :lcb_func_slp_sl_thold_0]
  port :lcb_cfg_slp_sl_thold_0 => [:fir_regs, :lcb_cfg_slp_sl_thold_0]
  port :cfgslp_d1clk => [:fir_regs, :cfgslp_d1clk]
  port :cfgslp_d2clk => [:fir_regs, :cfgslp_d2clk]
  port :cfgslp_lclk => [:fir_regs, :cfgslp_lclk]
  port :cfg_slat_d2clk => [:fir_regs, :cfg_slat_d2clk]
  port :cfg_slat_lclk => [:fir_regs, :cfg_slat_lclk]
  port :fir_mode_si => [:fir_regs, :bcfg_scan_in]
  port [:fir_regs, :bcfg_scan_out] => :fir_mode_so
  port :fir_func_si => [:fir_regs, :func_scan_in]
  port [:fir_regs, :func_scan_out] => :fir_func_so
  port :scom_wr_act => [:fir_regs, :sc_active]
  port :sc_wr_q => [:fir_regs, :sc_wr_q]
  port :scaddr_v => [:fir_regs, :sc_addr_v]
  port :sc_wdata => [:fir_regs, :sc_wdata]
  port [:fir_regs, :sc_rdata] => :fir_data_out
  port [:fir_regs, :ac_an_checkstop] => :ac_an_checkstop
  port [:fir_regs, :ac_an_local_checkstop] => :ac_an_local_checkstop
  port [:fir_regs, :ac_an_recov_err] => :ac_an_recov_err
  port [:fir_regs, :ac_an_trace_error] => :ac_an_trace_error
  port [:fir_regs, :rg_rg_any_fir_xstop] => :rg_rg_any_fir_xstop
  port [:fir_regs, :ac_an_livelock_active] => :ac_an_livelock_active
  port :an_ac_checkstop => [:fir_regs, :an_ac_checkstop]
  port :iu_pc_err_icache_parity => [:fir_regs, :iu_pc_err_icache_parity]
  port :iu_pc_err_icachedir_parity => [:fir_regs, :iu_pc_err_icachedir_parity]
  port :iu_pc_err_icachedir_multihit => [:fir_regs, :iu_pc_err_icachedir_multihit]
  port :lq_pc_err_dcache_parity => [:fir_regs, :lq_pc_err_dcache_parity]
  port :lq_pc_err_dcachedir_ldp_parity => [:fir_regs, :lq_pc_err_dcachedir_ldp_parity]
  port :lq_pc_err_dcachedir_stp_parity => [:fir_regs, :lq_pc_err_dcachedir_stp_parity]
  port :lq_pc_err_dcachedir_ldp_multihit => [:fir_regs, :lq_pc_err_dcachedir_ldp_multihit]
  port :lq_pc_err_dcachedir_stp_multihit => [:fir_regs, :lq_pc_err_dcachedir_stp_multihit]
  port :iu_pc_err_ierat_parity => [:fir_regs, :iu_pc_err_ierat_parity]
  port :iu_pc_err_ierat_multihit => [:fir_regs, :iu_pc_err_ierat_multihit]
  port :iu_pc_err_btb_parity => [:fir_regs, :iu_pc_err_btb_parity]
  port :lq_pc_err_derat_parity => [:fir_regs, :lq_pc_err_derat_parity]
  port :lq_pc_err_derat_multihit => [:fir_regs, :lq_pc_err_derat_multihit]
  port :mm_pc_err_tlb_parity => [:fir_regs, :mm_pc_err_tlb_parity]
  port :mm_pc_err_tlb_multihit => [:fir_regs, :mm_pc_err_tlb_multihit]
  port :mm_pc_err_tlb_lru_parity => [:fir_regs, :mm_pc_err_tlb_lru_parity]
  port :mm_pc_err_local_snoop_reject => [:fir_regs, :mm_pc_err_local_snoop_reject]
  port :lq_pc_err_l2intrf_ecc => [:fir_regs, :lq_pc_err_l2intrf_ecc]
  port :lq_pc_err_l2intrf_ue => [:fir_regs, :lq_pc_err_l2intrf_ue]
  port :lq_pc_err_invld_reld => [:fir_regs, :lq_pc_err_invld_reld]
  port :lq_pc_err_l2credit_overrun => [:fir_regs, :lq_pc_err_l2credit_overrun]
  port :scom_reg_par_checks => [:fir_regs, :scom_reg_par_checks]
  port :scom_fsm_err => [:fir_regs, :scom_sat_fsm_error]
  port :scom_ack_err => [:fir_regs, :scom_ack_error]
  port :lq_pc_err_prefetcher_parity => [:fir_regs, :lq_pc_err_prefetcher_parity]
  port :lq_pc_err_relq_parity => [:fir_regs, :lq_pc_err_relq_parity]
  port :xu_pc_err_sprg_ecc => [:fir_regs, :xu_pc_err_sprg_ecc]
  port :xu_pc_err_sprg_ue => [:fir_regs, :xu_pc_err_sprg_ue]
  port :xu_pc_err_regfile_parity => [:fir_regs, :xu_pc_err_regfile_parity]
  port :xu_pc_err_regfile_ue => [:fir_regs, :xu_pc_err_regfile_ue]
  port :lq_pc_err_regfile_parity => [:fir_regs, :lq_pc_err_regfile_parity]
  port :lq_pc_err_regfile_ue => [:fir_regs, :lq_pc_err_regfile_ue]
  port :fu_pc_err_regfile_parity => [:fir_regs, :fu_pc_err_regfile_parity]
  port :fu_pc_err_regfile_ue => [:fir_regs, :fu_pc_err_regfile_ue]
  port :iu_pc_err_cpArray_parity => [:fir_regs, :iu_pc_err_cpArray_parity]
  port :iu_pc_err_ucode_illegal => [:fir_regs, :iu_pc_err_ucode_illegal]
  port :iu_pc_err_mchk_disabled => [:fir_regs, :iu_pc_err_mchk_disabled]
  port :xu_pc_err_llbust_attempt => [:fir_regs, :xu_pc_err_llbust_attempt]
  port :xu_pc_err_llbust_failed => [:fir_regs, :xu_pc_err_llbust_failed]
  port :xu_pc_err_wdt_reset => [:fir_regs, :xu_pc_err_wdt_reset]
  port :iu_pc_err_debug_event => [:fir_regs, :iu_pc_err_debug_event]
  port :rg_rg_ram_mode => [:fir_regs, :rg_rg_ram_mode]
  port [:fir_regs, :rg_rg_ram_mode_xstop] => :rg_rg_ram_mode_xstop
  port :rg_rg_xstop_report_ovride => [:fir_regs, :rg_rg_xstop_report_ovride]
  port [:fir_regs, :rg_rg_xstop_err] => :rg_rg_xstop_err
  port :sc_parity_error_inj => [:fir_regs, :sc_parity_error_inject]
  port [:fir_regs, :rg_rg_errinj_shutoff] => :rg_rg_errinj_shutoff
  port :rg_rg_maxRecErrCntrValue => [:fir_regs, :rg_rg_maxRecErrCntrValue]
  port [:fir_regs, :rg_rg_gateRecErrCntr] => :rg_rg_gateRecErrCntr
  port :errDbg_out => [:fir_regs, :errDbg_out]
  port [:fir_regs, :dbg_fir0_err] => :dbg_fir0_err
  port [:fir_regs, :dbg_fir1_err] => :dbg_fir1_err
  port [:fir_regs, :dbg_fir2_err] => :dbg_fir2_err
  port [:fir_regs, :dbg_fir_misc] => :dbg_fir_misc

  instance :axrv_dbgsel_reg, TriRlmregP94
  port :vdd => [:axrv_dbgsel_reg, :vd]
  port :gnd => [:axrv_dbgsel_reg, :gd]
  port :clk => [:axrv_dbgsel_reg, :clk]
  port :rst => [:axrv_dbgsel_reg, :rst]
  port :scom_wr_act => [:axrv_dbgsel_reg, :act]
  port :force_cfgslp => [:axrv_dbgsel_reg, :force_t]
  port :lcb_cfg_slp_sl_thold_0_b => [:axrv_dbgsel_reg, :thold_b]
  port :axrv_dbgsel_reg_d_mode => [:axrv_dbgsel_reg, :d_mode]
  port :lcb_sg_0 => [:axrv_dbgsel_reg, :sg]
  port :lcb_delay_lclkr_dc => [:axrv_dbgsel_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:axrv_dbgsel_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:axrv_dbgsel_reg, :mpw2_b]
  port :axrv_dbgsel_reg_scin => [:axrv_dbgsel_reg, :scin]
  port :ardsr_d => [:axrv_dbgsel_reg, :din]
  port [:axrv_dbgsel_reg, :scout] => :axrv_dbgsel_reg_scout
  port [:axrv_dbgsel_reg, :dout] => :ardsr_q

  instance :iu_dbgsel_reg, TriRlmregP94
  port :vdd => [:iu_dbgsel_reg, :vd]
  port :gnd => [:iu_dbgsel_reg, :gd]
  port :clk => [:iu_dbgsel_reg, :clk]
  port :rst => [:iu_dbgsel_reg, :rst]
  port :scom_wr_act => [:iu_dbgsel_reg, :act]
  port :force_cfgslp => [:iu_dbgsel_reg, :force_t]
  port :lcb_cfg_slp_sl_thold_0_b => [:iu_dbgsel_reg, :thold_b]
  port :iu_dbgsel_reg_d_mode => [:iu_dbgsel_reg, :d_mode]
  port :lcb_sg_0 => [:iu_dbgsel_reg, :sg]
  port :lcb_delay_lclkr_dc => [:iu_dbgsel_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:iu_dbgsel_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:iu_dbgsel_reg, :mpw2_b]
  port :iu_dbgsel_reg_scin => [:iu_dbgsel_reg, :scin]
  port :idsr_d => [:iu_dbgsel_reg, :din]
  port [:iu_dbgsel_reg, :scout] => :iu_dbgsel_reg_scout
  port [:iu_dbgsel_reg, :dout] => :idsr_q

  instance :mmpc_dbgsel_reg, TriRlmregP94
  port :vdd => [:mmpc_dbgsel_reg, :vd]
  port :gnd => [:mmpc_dbgsel_reg, :gd]
  port :clk => [:mmpc_dbgsel_reg, :clk]
  port :rst => [:mmpc_dbgsel_reg, :rst]
  port :scom_wr_act => [:mmpc_dbgsel_reg, :act]
  port :force_cfgslp => [:mmpc_dbgsel_reg, :force_t]
  port :lcb_cfg_slp_sl_thold_0_b => [:mmpc_dbgsel_reg, :thold_b]
  port :mmpc_dbgsel_reg_d_mode => [:mmpc_dbgsel_reg, :d_mode]
  port :lcb_sg_0 => [:mmpc_dbgsel_reg, :sg]
  port :lcb_delay_lclkr_dc => [:mmpc_dbgsel_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:mmpc_dbgsel_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mmpc_dbgsel_reg, :mpw2_b]
  port :mmpc_dbgsel_reg_scin => [:mmpc_dbgsel_reg, :scin]
  port :mpdsr_d => [:mmpc_dbgsel_reg, :din]
  port [:mmpc_dbgsel_reg, :scout] => :mmpc_dbgsel_reg_scout
  port [:mmpc_dbgsel_reg, :dout] => :mpdsr_q

  instance :xu_dbgsel_reg, TriRlmregP25
  port :vdd => [:xu_dbgsel_reg, :vd]
  port :gnd => [:xu_dbgsel_reg, :gd]
  port :clk => [:xu_dbgsel_reg, :clk]
  port :rst => [:xu_dbgsel_reg, :rst]
  port :scom_wr_act => [:xu_dbgsel_reg, :act]
  port :force_cfgslp => [:xu_dbgsel_reg, :force_t]
  port :lcb_cfg_slp_sl_thold_0_b => [:xu_dbgsel_reg, :thold_b]
  port :xu_dbgsel_reg_d_mode => [:xu_dbgsel_reg, :d_mode]
  port :lcb_sg_0 => [:xu_dbgsel_reg, :sg]
  port :lcb_delay_lclkr_dc => [:xu_dbgsel_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:xu_dbgsel_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_dbgsel_reg, :mpw2_b]
  port :xu_dbgsel_reg_scin => [:xu_dbgsel_reg, :scin]
  port :xdsr_d => [:xu_dbgsel_reg, :din]
  port [:xu_dbgsel_reg, :scout] => :xu_dbgsel_reg_scout
  port [:xu_dbgsel_reg, :dout] => :xdsr_q

  instance :lq_dbgsel_reg, TriRlmregP94
  port :vdd => [:lq_dbgsel_reg, :vd]
  port :gnd => [:lq_dbgsel_reg, :gd]
  port :clk => [:lq_dbgsel_reg, :clk]
  port :rst => [:lq_dbgsel_reg, :rst]
  port :scom_wr_act => [:lq_dbgsel_reg, :act]
  port :force_cfgslp => [:lq_dbgsel_reg, :force_t]
  port :lcb_cfg_slp_sl_thold_0_b => [:lq_dbgsel_reg, :thold_b]
  port :lq_dbgsel_reg_d_mode => [:lq_dbgsel_reg, :d_mode]
  port :lcb_sg_0 => [:lq_dbgsel_reg, :sg]
  port :lcb_delay_lclkr_dc => [:lq_dbgsel_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:lq_dbgsel_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lq_dbgsel_reg, :mpw2_b]
  port :lq_dbgsel_reg_scin => [:lq_dbgsel_reg, :scin]
  port :ldsr_d => [:lq_dbgsel_reg, :din]
  port [:lq_dbgsel_reg, :scout] => :lq_dbgsel_reg_scout
  port [:lq_dbgsel_reg, :dout] => :ldsr_q

  instance :pccr0_reg, TriRlmregP159
  port :vdd => [:pccr0_reg, :vd]
  port :gnd => [:pccr0_reg, :gd]
  port :clk => [:pccr0_reg, :clk]
  port :rst => [:pccr0_reg, :rst]
  port :scom_wr_act => [:pccr0_reg, :act]
  port :force_cfgslp => [:pccr0_reg, :force_t]
  port :lcb_cfg_slp_sl_thold_0_b => [:pccr0_reg, :thold_b]
  port :pccr0_reg_d_mode => [:pccr0_reg, :d_mode]
  port :lcb_sg_0 => [:pccr0_reg, :sg]
  port :lcb_delay_lclkr_dc => [:pccr0_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:pccr0_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pccr0_reg, :mpw2_b]
  port :pccr0_reg_scin => [:pccr0_reg, :scin]
  port :pccr0_d => [:pccr0_reg, :din]
  port [:pccr0_reg, :scout] => :pccr0_reg_scout
  port [:pccr0_reg, :dout] => :pccr0_q

  instance :rec_err_cntr, TriRlmregP14
  port :vdd => [:rec_err_cntr, :vd]
  port :gnd => [:rec_err_cntr, :gd]
  port :clk => [:rec_err_cntr, :clk]
  port :rst => [:rec_err_cntr, :rst]
  port :tiup => [:rec_err_cntr, :act]
  port :force_cfgslp => [:rec_err_cntr, :force_t]
  port :lcb_cfg_slp_sl_thold_0_b => [:rec_err_cntr, :thold_b]
  port :rec_err_cntr_d_mode => [:rec_err_cntr, :d_mode]
  port :lcb_sg_0 => [:rec_err_cntr, :sg]
  port :lcb_delay_lclkr_dc => [:rec_err_cntr, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:rec_err_cntr, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rec_err_cntr, :mpw2_b]
  port :rec_err_cntr_scin => [:rec_err_cntr, :scin]
  port :recErrCntr_in => [:rec_err_cntr, :din]
  port [:rec_err_cntr, :scout] => :rec_err_cntr_scout
  port [:rec_err_cntr, :dout] => :recErrCntr_q

  instance :pccr0_par, TriRlmregP29
  port :vdd => [:pccr0_par, :vd]
  port :gnd => [:pccr0_par, :gd]
  port :clk => [:pccr0_par, :clk]
  port :rst => [:pccr0_par, :rst]
  port :tiup => [:pccr0_par, :act]
  port :force_cfgslp => [:pccr0_par, :force_t]
  port :lcb_cfg_slp_sl_thold_0_b => [:pccr0_par, :thold_b]
  port :pccr0_par_d_mode => [:pccr0_par, :d_mode]
  port :lcb_sg_0 => [:pccr0_par, :sg]
  port :lcb_delay_lclkr_dc => [:pccr0_par, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:pccr0_par, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pccr0_par, :mpw2_b]
  port :pccr0_par_scin => [:pccr0_par, :scin]
  port :pccr0_par_d => [:pccr0_par, :din]
  port [:pccr0_par, :scout] => :pccr0_par_scout
  port [:pccr0_par, :dout] => :pccr0_par_q

  instance :dcfg_stage1, TriRlmregP14
  port :vdd => [:dcfg_stage1, :vd]
  port :gnd => [:dcfg_stage1, :gd]
  port :clk => [:dcfg_stage1, :clk]
  port :rst => [:dcfg_stage1, :rst]
  port :tiup => [:dcfg_stage1, :act]
  port :force_cfgslp => [:dcfg_stage1, :force_t]
  port :lcb_cfg_slp_sl_thold_0_b => [:dcfg_stage1, :thold_b]
  port :dcfg_stage1_d_mode => [:dcfg_stage1, :d_mode]
  port :lcb_sg_0 => [:dcfg_stage1, :sg]
  port :lcb_delay_lclkr_dc => [:dcfg_stage1, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:dcfg_stage1, :mpw1_b]
  port :lcb_mpw2_dc_b => [:dcfg_stage1, :mpw2_b]
  port :dcfg_stage1_scin => [:dcfg_stage1, :scin]
  port :dcfg_stage1_din => [:dcfg_stage1, :din]
  port [:dcfg_stage1, :scout] => :dcfg_stage1_scout
  port [:dcfg_stage1, :dout] => :dcfg_stage1_dout

  instance :thrctl1_reg, TriRlmregP32
  port :vdd => [:thrctl1_reg, :vd]
  port :gnd => [:thrctl1_reg, :gd]
  port :clk => [:thrctl1_reg, :clk]
  port :rst => [:thrctl1_reg, :rst]
  port :tiup => [:thrctl1_reg, :act]
  port :force_cfgslp => [:thrctl1_reg, :force_t]
  port :lcb_cfg_slp_sl_thold_0_b => [:thrctl1_reg, :thold_b]
  port :thrctl1_reg_d_mode => [:thrctl1_reg, :d_mode]
  port :lcb_sg_0 => [:thrctl1_reg, :sg]
  port :lcb_delay_lclkr_dc => [:thrctl1_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:thrctl1_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:thrctl1_reg, :mpw2_b]
  port :thrctl1_reg_scin => [:thrctl1_reg, :scin]
  port :thrctl1_d => [:thrctl1_reg, :din]
  port [:thrctl1_reg, :scout] => :thrctl1_reg_scout
  port [:thrctl1_reg, :dout] => :thrctl1_q

  instance :thrctl2_reg, TriRlmregP16
  port :vdd => [:thrctl2_reg, :vd]
  port :gnd => [:thrctl2_reg, :gd]
  port :clk => [:thrctl2_reg, :clk]
  port :rst => [:thrctl2_reg, :rst]
  port :scom_wr_act => [:thrctl2_reg, :act]
  port :force_cfgslp => [:thrctl2_reg, :force_t]
  port :lcb_cfg_slp_sl_thold_0_b => [:thrctl2_reg, :thold_b]
  port :thrctl2_reg_d_mode => [:thrctl2_reg, :d_mode]
  port :lcb_sg_0 => [:thrctl2_reg, :sg]
  port :lcb_delay_lclkr_dc => [:thrctl2_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:thrctl2_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:thrctl2_reg, :mpw2_b]
  port :thrctl2_reg_scin => [:thrctl2_reg, :scin]
  port :thrctl2_d => [:thrctl2_reg, :din]
  port [:thrctl2_reg, :scout] => :thrctl2_reg_scout
  port [:thrctl2_reg, :dout] => :thrctl2_q

  instance :spattn_data_reg, TriRlmregP29
  port :vdd => [:spattn_data_reg, :vd]
  port :gnd => [:spattn_data_reg, :gd]
  port :clk => [:spattn_data_reg, :clk]
  port :rst => [:spattn_data_reg, :rst]
  port :tiup => [:spattn_data_reg, :act]
  port :force_cfgslp => [:spattn_data_reg, :force_t]
  port :lcb_cfg_slp_sl_thold_0_b => [:spattn_data_reg, :thold_b]
  port :spattn_data_reg_d_mode => [:spattn_data_reg, :d_mode]
  port :lcb_sg_0 => [:spattn_data_reg, :sg]
  port :lcb_delay_lclkr_dc => [:spattn_data_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:spattn_data_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spattn_data_reg, :mpw2_b]
  port :spattn_data_reg_scin => [:spattn_data_reg, :scin]
  port :spattn_data_d => [:spattn_data_reg, :din]
  port [:spattn_data_reg, :scout] => :spattn_data_reg_scout
  port [:spattn_data_reg, :dout] => :spattn_data_q

  instance :spattn_mask_reg, TriRlmregP133
  port :vdd => [:spattn_mask_reg, :vd]
  port :gnd => [:spattn_mask_reg, :gd]
  port :clk => [:spattn_mask_reg, :clk]
  port :rst => [:spattn_mask_reg, :rst]
  port :scom_wr_act => [:spattn_mask_reg, :act]
  port :force_cfgslp => [:spattn_mask_reg, :force_t]
  port :lcb_cfg_slp_sl_thold_0_b => [:spattn_mask_reg, :thold_b]
  port :spattn_mask_reg_d_mode => [:spattn_mask_reg, :d_mode]
  port :lcb_sg_0 => [:spattn_mask_reg, :sg]
  port :lcb_delay_lclkr_dc => [:spattn_mask_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:spattn_mask_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spattn_mask_reg, :mpw2_b]
  port :spattn_mask_reg_scin => [:spattn_mask_reg, :scin]
  port :spattn_mask_d => [:spattn_mask_reg, :din]
  port [:spattn_mask_reg, :scout] => :spattn_mask_reg_scout
  port [:spattn_mask_reg, :dout] => :spattn_mask_q

  instance :spattn_par, TriRlmregP133
  port :vdd => [:spattn_par, :vd]
  port :gnd => [:spattn_par, :gd]
  port :clk => [:spattn_par, :clk]
  port :rst => [:spattn_par, :rst]
  port :scom_wr_act => [:spattn_par, :act]
  port :force_cfgslp => [:spattn_par, :force_t]
  port :lcb_cfg_slp_sl_thold_0_b => [:spattn_par, :thold_b]
  port :spattn_par_d_mode => [:spattn_par, :d_mode]
  port :lcb_sg_0 => [:spattn_par, :sg]
  port :lcb_delay_lclkr_dc => [:spattn_par, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:spattn_par, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spattn_par, :mpw2_b]
  port :spattn_par_scin => [:spattn_par, :scin]
  port :spattn_par_d => [:spattn_par, :din]
  port [:spattn_par, :scout] => :spattn_par_scout
  port [:spattn_par, :dout] => :spattn_par_q

  instance :bcfg_stage1_t0, TriRlmregP234
  port :vdd => [:bcfg_stage1_t0, :vd]
  port :gnd => [:bcfg_stage1_t0, :gd]
  port :clk => [:bcfg_stage1_t0, :clk]
  port :rst => [:bcfg_stage1_t0, :rst]
  port :tiup => [:bcfg_stage1_t0, :act]
  port :force_cfgslp => [:bcfg_stage1_t0, :force_t]
  port :lcb_cfg_slp_sl_thold_0_b => [:bcfg_stage1_t0, :thold_b]
  port :bcfg_stage1_t0_d_mode => [:bcfg_stage1_t0, :d_mode]
  port :lcb_sg_0 => [:bcfg_stage1_t0, :sg]
  port :lcb_delay_lclkr_dc => [:bcfg_stage1_t0, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:bcfg_stage1_t0, :mpw1_b]
  port :lcb_mpw2_dc_b => [:bcfg_stage1_t0, :mpw2_b]
  port :bcfg_stage1_t0_scin => [:bcfg_stage1_t0, :scin]
  port :bcfg_stage1_t0_din => [:bcfg_stage1_t0, :din]
  port [:bcfg_stage1_t0, :scout] => :bcfg_stage1_t0_scout
  port [:bcfg_stage1_t0, :dout] => :bcfg_stage1_t0_dout

  instance :bcfg_stage2_t0, TriSerRlmregP253
  port :vdd => [:bcfg_stage2_t0, :vd]
  port :gnd => [:bcfg_stage2_t0, :gd]
  port :clk => [:bcfg_stage2_t0, :clk]
  port :rst => [:bcfg_stage2_t0, :rst]
  port :debug_mode_act => [:bcfg_stage2_t0, :act]
  port :force_cfgslp => [:bcfg_stage2_t0, :force_t]
  port :lcb_cfg_slp_sl_thold_0_b => [:bcfg_stage2_t0, :thold_b]
  port :bcfg_stage2_t0_d_mode => [:bcfg_stage2_t0, :d_mode]
  port :lcb_sg_0 => [:bcfg_stage2_t0, :sg]
  port :lcb_delay_lclkr_dc => [:bcfg_stage2_t0, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:bcfg_stage2_t0, :mpw1_b]
  port :lcb_mpw2_dc_b => [:bcfg_stage2_t0, :mpw2_b]
  port :bcfg_stage2_t0_scin => [:bcfg_stage2_t0, :scin]
  port :bcfg_stage2_t0_din => [:bcfg_stage2_t0, :din]
  port [:bcfg_stage2_t0, :scout] => :bcfg_stage2_t0_scout
  port [:bcfg_stage2_t0, :dout] => :bcfg_stage2_t0_dout

  instance :errdbg_t0, TriRlmregP159
  port :vdd => [:errdbg_t0, :vd]
  port :gnd => [:errdbg_t0, :gd]
  port :clk => [:errdbg_t0, :clk]
  port :rst => [:errdbg_t0, :rst]
  port :scom_act => [:errdbg_t0, :act]
  port :force_cfgslp => [:errdbg_t0, :force_t]
  port :lcb_cfg_slp_sl_thold_0_b => [:errdbg_t0, :thold_b]
  port :errdbg_t0_d_mode => [:errdbg_t0, :d_mode]
  port :lcb_sg_0 => [:errdbg_t0, :sg]
  port :lcb_delay_lclkr_dc => [:errdbg_t0, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:errdbg_t0, :mpw1_b]
  port :lcb_mpw2_dc_b => [:errdbg_t0, :mpw2_b]
  port :errdbg_t0_scin => [:errdbg_t0, :scin]
  port :errDbg_t0_d => [:errdbg_t0, :din]
  port [:errdbg_t0, :scout] => :errdbg_t0_scout
  port [:errdbg_t0, :dout] => :errDbg_t0_q

  instance :ccfg_repwr, TriSlatScan254
  port :vdd => [:ccfg_repwr, :vd]
  port :gnd => [:ccfg_repwr, :gd]
  port :cfg_slat_d2clk => [:ccfg_repwr, :dclk]
  port :cfg_slat_lclk => [:ccfg_repwr, :lclk]
  port :ccfg_scan_in => [:ccfg_repwr, :scan_in]
  port [:ccfg_repwr, :scan_out] => :ccfg_scan_out

  instance :rami_reg, TriRlmregP26
  port :vdd => [:rami_reg, :vd]
  port :gnd => [:rami_reg, :gd]
  port :clk => [:rami_reg, :clk]
  port :rst => [:rami_reg, :rst]
  port :scom_wr_act => [:rami_reg, :act]
  port :force_funcslp => [:rami_reg, :force_t]
  port :lcb_func_slp_sl_thold_0_b => [:rami_reg, :thold_b]
  port :rami_reg_d_mode => [:rami_reg, :d_mode]
  port :lcb_sg_0 => [:rami_reg, :sg]
  port :lcb_delay_lclkr_dc => [:rami_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:rami_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rami_reg, :mpw2_b]
  port :rami_reg_scin => [:rami_reg, :scin]
  port :rami_d => [:rami_reg, :din]
  port [:rami_reg, :scout] => :rami_reg_scout
  port [:rami_reg, :dout] => :rami_q

  instance :ramc_reg, TriRlmregP10
  port :vdd => [:ramc_reg, :vd]
  port :gnd => [:ramc_reg, :gd]
  port :clk => [:ramc_reg, :clk]
  port :rst => [:ramc_reg, :rst]
  port :ram_ctrl_act => [:ramc_reg, :act]
  port :force_funcslp => [:ramc_reg, :force_t]
  port :lcb_func_slp_sl_thold_0_b => [:ramc_reg, :thold_b]
  port :ramc_reg_d_mode => [:ramc_reg, :d_mode]
  port :lcb_sg_0 => [:ramc_reg, :sg]
  port :lcb_delay_lclkr_dc => [:ramc_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:ramc_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ramc_reg, :mpw2_b]
  port :ramc_reg_scin => [:ramc_reg, :scin]
  port :ramc_d => [:ramc_reg, :din]
  port [:ramc_reg, :scout] => :ramc_reg_scout
  port [:ramc_reg, :dout] => :ramc_q

  instance :ramd_reg, TriRlmregP
  port :vdd => [:ramd_reg, :vd]
  port :gnd => [:ramd_reg, :gd]
  port :clk => [:ramd_reg, :clk]
  port :rst => [:ramd_reg, :rst]
  port :ram_data_act => [:ramd_reg, :act]
  port :force_funcslp => [:ramd_reg, :force_t]
  port :lcb_func_slp_sl_thold_0_b => [:ramd_reg, :thold_b]
  port :ramd_reg_d_mode => [:ramd_reg, :d_mode]
  port :lcb_sg_0 => [:ramd_reg, :sg]
  port :lcb_delay_lclkr_dc => [:ramd_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:ramd_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ramd_reg, :mpw2_b]
  port :ramd_reg_scin => [:ramd_reg, :scin]
  port :ramd_d => [:ramd_reg, :din]
  port [:ramd_reg, :scout] => :ramd_reg_scout
  port [:ramd_reg, :dout] => :ramd_q

  instance :fu_ram_din, TriRlmregP
  port :vdd => [:fu_ram_din, :vd]
  port :gnd => [:fu_ram_din, :gd]
  port :clk => [:fu_ram_din, :clk]
  port :rst => [:fu_ram_din, :rst]
  port :fu_pc_ram_data_val => [:fu_ram_din, :act]
  port :force_funcslp => [:fu_ram_din, :force_t]
  port :lcb_func_slp_sl_thold_0_b => [:fu_ram_din, :thold_b]
  port :fu_ram_din_d_mode => [:fu_ram_din, :d_mode]
  port :lcb_sg_0 => [:fu_ram_din, :sg]
  port :lcb_delay_lclkr_dc => [:fu_ram_din, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:fu_ram_din, :mpw1_b]
  port :lcb_mpw2_dc_b => [:fu_ram_din, :mpw2_b]
  port :fu_ram_din_scin => [:fu_ram_din, :scin]
  port :fu_ramd_load_data_d => [:fu_ram_din, :din]
  port [:fu_ram_din, :scout] => :fu_ram_din_scout
  port [:fu_ram_din, :dout] => :fu_ramd_load_data_q

  instance :xu_ram_din, TriRlmregP255
  port :vdd => [:xu_ram_din, :vd]
  port :gnd => [:xu_ram_din, :gd]
  port :clk => [:xu_ram_din, :clk]
  port :rst => [:xu_ram_din, :rst]
  port :xu_pc_ram_data_val => [:xu_ram_din, :act]
  port :force_funcslp => [:xu_ram_din, :force_t]
  port :lcb_func_slp_sl_thold_0_b => [:xu_ram_din, :thold_b]
  port :xu_ram_din_d_mode => [:xu_ram_din, :d_mode]
  port :lcb_sg_0 => [:xu_ram_din, :sg]
  port :lcb_delay_lclkr_dc => [:xu_ram_din, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:xu_ram_din, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_ram_din, :mpw2_b]
  port :xu_ram_din_scin => [:xu_ram_din, :scin]
  port :xu_ramd_load_data_d => [:xu_ram_din, :din]
  port [:xu_ram_din, :scout] => :xu_ram_din_scout
  port [:xu_ram_din, :dout] => :xu_ramd_load_data_q

  instance :lq_ram_din, TriRlmregP255
  port :vdd => [:lq_ram_din, :vd]
  port :gnd => [:lq_ram_din, :gd]
  port :clk => [:lq_ram_din, :clk]
  port :rst => [:lq_ram_din, :rst]
  port :lq_pc_ram_data_val => [:lq_ram_din, :act]
  port :force_funcslp => [:lq_ram_din, :force_t]
  port :lcb_func_slp_sl_thold_0_b => [:lq_ram_din, :thold_b]
  port :lq_ram_din_d_mode => [:lq_ram_din, :d_mode]
  port :lcb_sg_0 => [:lq_ram_din, :sg]
  port :lcb_delay_lclkr_dc => [:lq_ram_din, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:lq_ram_din, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lq_ram_din, :mpw2_b]
  port :lq_ram_din_scin => [:lq_ram_din, :scin]
  port :lq_ramd_load_data_d => [:lq_ram_din, :din]
  port [:lq_ram_din, :scout] => :lq_ram_din_scout
  port [:lq_ram_din, :dout] => :lq_ramd_load_data_q

  instance :errinj_reg, TriRlmregP10
  port :vdd => [:errinj_reg, :vd]
  port :gnd => [:errinj_reg, :gd]
  port :clk => [:errinj_reg, :clk]
  port :rst => [:errinj_reg, :rst]
  port :errinj_enab_scom_act => [:errinj_reg, :act]
  port :force_funcslp => [:errinj_reg, :force_t]
  port :lcb_func_slp_sl_thold_0_b => [:errinj_reg, :thold_b]
  port :errinj_reg_d_mode => [:errinj_reg, :d_mode]
  port :lcb_sg_0 => [:errinj_reg, :sg]
  port :lcb_delay_lclkr_dc => [:errinj_reg, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:errinj_reg, :mpw1_b]
  port :lcb_mpw2_dc_b => [:errinj_reg, :mpw2_b]
  port :errinj_reg_scin => [:errinj_reg, :scin]
  port :errinj_d => [:errinj_reg, :din]
  port [:errinj_reg, :scout] => :errinj_reg_scout
  port [:errinj_reg, :dout] => :errinj_q

  instance :sc_misc, TriSerRlmregP256
  port :vdd => [:sc_misc, :vd]
  port :gnd => [:sc_misc, :gd]
  port :clk => [:sc_misc, :clk]
  port :rst => [:sc_misc, :rst]
  port :scom_act => [:sc_misc, :act]
  port :force_funcslp => [:sc_misc, :force_t]
  port :lcb_func_slp_sl_thold_0_b => [:sc_misc, :thold_b]
  port :sc_misc_d_mode => [:sc_misc, :d_mode]
  port :lcb_sg_0 => [:sc_misc, :sg]
  port :lcb_delay_lclkr_dc => [:sc_misc, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:sc_misc, :mpw1_b]
  port :lcb_mpw2_dc_b => [:sc_misc, :mpw2_b]
  port :sc_misc_scin => [:sc_misc, :scin]
  port :sc_misc_din => [:sc_misc, :din]
  port [:sc_misc, :scout] => :sc_misc_scout
  port [:sc_misc, :dout] => :sc_misc_dout

  instance :scaddr_dec, TriRlmregP
  port :vdd => [:scaddr_dec, :vd]
  port :gnd => [:scaddr_dec, :gd]
  port :clk => [:scaddr_dec, :clk]
  port :rst => [:scaddr_dec, :rst]
  port :scom_act => [:scaddr_dec, :act]
  port :force_funcslp => [:scaddr_dec, :force_t]
  port :lcb_func_slp_sl_thold_0_b => [:scaddr_dec, :thold_b]
  port :scaddr_dec_d_mode => [:scaddr_dec, :d_mode]
  port :lcb_sg_0 => [:scaddr_dec, :sg]
  port :lcb_delay_lclkr_dc => [:scaddr_dec, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:scaddr_dec, :mpw1_b]
  port :lcb_mpw2_dc_b => [:scaddr_dec, :mpw2_b]
  port :scaddr_dec_scin => [:scaddr_dec, :scin]
  port :scaddr_v_d => [:scaddr_dec, :din]
  port [:scaddr_dec, :scout] => :scaddr_dec_scout
  port [:scaddr_dec, :dout] => :scaddr_v_q

  instance :func_stage1, TriRlmregP13
  port :vdd => [:func_stage1, :vd]
  port :gnd => [:func_stage1, :gd]
  port :clk => [:func_stage1, :clk]
  port :rst => [:func_stage1, :rst]
  port :tiup => [:func_stage1, :act]
  port :force_funcslp => [:func_stage1, :force_t]
  port :lcb_func_slp_sl_thold_0_b => [:func_stage1, :thold_b]
  port :func_stage1_d_mode => [:func_stage1, :d_mode]
  port :lcb_sg_0 => [:func_stage1, :sg]
  port :lcb_delay_lclkr_dc => [:func_stage1, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:func_stage1, :mpw1_b]
  port :lcb_mpw2_dc_b => [:func_stage1, :mpw2_b]
  port :func_stage1_scin => [:func_stage1, :scin]
  port :func_stage1_din => [:func_stage1, :din]
  port [:func_stage1, :scout] => :func_stage1_scout
  port [:func_stage1, :dout] => :func_stage1_dout

  instance :inj_stage1_t0, TriSerRlmregP182
  port :vdd => [:inj_stage1_t0, :vd]
  port :gnd => [:inj_stage1_t0, :gd]
  port :clk => [:inj_stage1_t0, :clk]
  port :rst => [:inj_stage1_t0, :rst]
  port :errinj_enab_act => [:inj_stage1_t0, :act]
  port :force_funcslp => [:inj_stage1_t0, :force_t]
  port :lcb_func_slp_sl_thold_0_b => [:inj_stage1_t0, :thold_b]
  port :inj_stage1_t0_d_mode => [:inj_stage1_t0, :d_mode]
  port :lcb_sg_0 => [:inj_stage1_t0, :sg]
  port :lcb_delay_lclkr_dc => [:inj_stage1_t0, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:inj_stage1_t0, :mpw1_b]
  port :lcb_mpw2_dc_b => [:inj_stage1_t0, :mpw2_b]
  port :inj_stage1_t0_scin => [:inj_stage1_t0, :scin]
  port :inj_stage1_t0_din => [:inj_stage1_t0, :din]
  port [:inj_stage1_t0, :scout] => :inj_stage1_t0_scout
  port [:inj_stage1_t0, :dout] => :inj_stage1_t0_dout

  instance :func_stage3, TriSerRlmregP188
  port :vdd => [:func_stage3, :vd]
  port :gnd => [:func_stage3, :gd]
  port :clk => [:func_stage3, :clk]
  port :rst => [:func_stage3, :rst]
  port :ram_enab_act => [:func_stage3, :act]
  port :force_funcslp => [:func_stage3, :force_t]
  port :lcb_func_slp_sl_thold_0_b => [:func_stage3, :thold_b]
  port :func_stage3_d_mode => [:func_stage3, :d_mode]
  port :lcb_sg_0 => [:func_stage3, :sg]
  port :lcb_delay_lclkr_dc => [:func_stage3, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:func_stage3, :mpw1_b]
  port :lcb_mpw2_dc_b => [:func_stage3, :mpw2_b]
  port :func_stage3_scin => [:func_stage3, :scin]
  port :func_stage3_din => [:func_stage3, :din]
  port [:func_stage3, :scout] => :func_stage3_scout
  port [:func_stage3, :dout] => :func_stage3_dout

  instance :lcbor_cfgslp, TriLcbor
  port :lcb_clkoff_dc_b => [:lcbor_cfgslp, :clkoff_b]
  port :lcb_cfg_slp_sl_thold_0 => [:lcbor_cfgslp, :thold]
  port :lcb_sg_0 => [:lcbor_cfgslp, :sg]
  port :lcb_act_dis_dc => [:lcbor_cfgslp, :act_dis]
  port [:lcbor_cfgslp, :force_t] => :force_cfgslp
  port [:lcbor_cfgslp, :thold_b] => :lcb_cfg_slp_sl_thold_0_b

  instance :lcbn_cfgslp, TriLcbnd
  port :vdd => [:lcbn_cfgslp, :vd]
  port :gnd => [:lcbn_cfgslp, :gd]
  port :tiup => [:lcbn_cfgslp, :act]
  port :lcb_delay_lclkr_dc => [:lcbn_cfgslp, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:lcbn_cfgslp, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lcbn_cfgslp, :mpw2_b]
  port :clk => [:lcbn_cfgslp, :clk]
  port :rst => [:lcbn_cfgslp, :rst]
  port :force_cfgslp => [:lcbn_cfgslp, :force_t]
  port :lcb_sg_0 => [:lcbn_cfgslp, :sg]
  port :lcb_cfg_slp_sl_thold_0_b => [:lcbn_cfgslp, :thold_b]
  port [:lcbn_cfgslp, :d1clk] => :cfgslp_d1clk
  port [:lcbn_cfgslp, :d2clk] => :cfgslp_d2clk
  port [:lcbn_cfgslp, :lclk] => :cfgslp_lclk

  instance :lcbor_funcslp, TriLcbor
  port :lcb_clkoff_dc_b => [:lcbor_funcslp, :clkoff_b]
  port :lcb_func_slp_sl_thold_0 => [:lcbor_funcslp, :thold]
  port :lcb_sg_0 => [:lcbor_funcslp, :sg]
  port :lcb_act_dis_dc => [:lcbor_funcslp, :act_dis]
  port [:lcbor_funcslp, :force_t] => :force_funcslp
  port [:lcbor_funcslp, :thold_b] => :lcb_func_slp_sl_thold_0_b

  behavior do
    _unused_signals_1 = cat(
      or_ramc[63..32], or_ramc[27..20], or_ramc[18], or_ramc[7..5], and_ramc[63..32],
      and_ramc[27..20], and_ramc[18], and_ramc[16], and_ramc[10..9], and_ramc[7..5],
      xu_ramd_load_data_q[64], lq_ramd_load_data_q[64], or_thrctl[63..32], or_thrctl[29..28],
      or_thrctl[25..19], or_thrctl[15], and_thrctl[63..32], and_thrctl[29..28], and_thrctl[25..19],
      and_thrctl[15], or_pccr0[63..32], or_pccr0[19..11], or_pccr0[7], or_pccr0[3..0],
      and_pccr0[63..32], and_pccr0[19..11], and_pccr0[7], and_pccr0[3..0], or_spattn[63..32],
      or_spattn[29..16], or_spattn[13..0], and_spattn[63..32], and_spattn[29..16], and_spattn[13..0],
      sc_wparity
    )
    unused_signals <= reduce_or(_unused_signals_1)
    tidn <= lit(0, width: 1)
    tidn_32 <= lit(0, width: 32)
    tiup <= lit(1, width: 1)
    scom_act <= ((sc_req_d | sc_req_q) | scom_local_act)
    scom_wr_act <= (scom_act & sc_wr_q)
    sc_wr_d <= (~sc_r_nw)
    scaddr_v_d <= (sc_req_d.replicate(64) & scaddr_dec_d)
    scaddr_v <= scaddr_v_q
    sc_ack <= ((sc_req_d & (~sc_r_nw)) | (sc_req_q & sc_r_nw))
    sc_ack_info <= (((~sc_r_nw).replicate(2) & cat((sc_wr_nvld_d | sc_rd_nvld_d), scaddr_nvld_d)) | (sc_r_nw.replicate(2) & cat((sc_wr_nvld_q | sc_rd_nvld_q), scaddr_nvld_q)))
    scom_ack_err <= reduce_or(sc_ack_info)
    sc_wparity <= (sc_wparity_out ^ sc_parity_error_inj)
    andmask_ones <= lit(0xffffffffffffffff, width: 64)
    rami_d <= mux(((scaddr_v[23] & sc_wr_q) == lit(1, width: 1)), sc_wdata[63..32], mux(((scaddr_v[22] & sc_wr_q) == lit(1, width: 1)), sc_wdata[31..0], rami_q))
    rami_out <= cat(tidn_32, rami_q)
    _ramic_out_2 = cat(
      ramc_q[22..19], lit(0, width: 8), ramc_q[18], lit(0, width: 1), ramc_q[17..16], ramc_q[15..12],
      ramc_q[11..9], ramc_q[8..5], ramc_q[4..0]
    )
    ramic_out <= cat(rami_q, _ramic_out_2)
    or_ramc_load <= (((scaddr_v[23] | scaddr_v[21]) | scaddr_v[19]) & sc_wr_q)
    and_ramc_ones <= (~(((scaddr_v[23] | scaddr_v[21]) | scaddr_v[20]) & sc_wr_q))
    and_ramc_load <= (scaddr_v[20] & sc_wr_q)
    or_ramc <= (or_ramc_load.replicate(64) & sc_wdata)
    and_ramc <= ((and_ramc_load.replicate(64) & sc_wdata) | (and_ramc_ones.replicate(64) & andmask_ones))
    ramc_instr_in <= (or_ramc[31..28] | (ramc_q[22..19] & and_ramc[31..28]))
    ramc_mode_in <= (or_ramc[19] | (ramc_q[18] & and_ramc[19]))
    ramc_thread_in <= (or_ramc[17] | (ramc_q[17] & and_ramc[17]))
    ramc_execute_in <= or_ramc[16]
    ramc_msr_ovrid_in <= (or_ramc[15..12] | (ramc_q[15..12] & and_ramc[15..12]))
    ramc_force_cmplt_in <= (or_ramc[11] | (ramc_q[11] & and_ramc[11]))
    ramc_force_flush_in <= or_ramc[10..9]
    ramc_spare_in <= (or_ramc[8..5] | (ramc_q[8..5] & and_ramc[8..5]))
    ramc_d <= cat(
      ramc_instr_in, ramc_mode_in, ramc_thread_in, ramc_execute_in, ramc_msr_ovrid_in,
      ramc_force_cmplt_in, ramc_force_flush_in, ramc_spare_in, ramc_status_in
    )
    ramc_out <= cat(
      tidn_32, ramc_q[22..19], lit(0, width: 8), ramc_q[18], lit(0, width: 1), ramc_q[17..16],
      ramc_q[15..12], ramc_q[11..9], ramc_q[8..5], ramc_q[4..0]
    )
    ram_mode_d <= (ram_enab_d & ramc_q[18])
    ram_thread <= ramc_q[17]
    ram_execute_d <= ((ram_mode_d & ramc_q[16]) & (~rammed_instr_overrun))
    rammed_thrd_running <= ((~ram_thread) & thrctl1_q[9])
    ram_active_out <= ram_active_q[1]
    _ramcmpltcntr_in_3 = mux((ram_execute_q == lit(1, width: 1)), (ramCmpltCntr_q + lit(1, width: 2)).resize(2), mux((ram_done_q == lit(1, width: 1)), (ramCmpltCntr_q - lit(1, width: 2)), ramCmpltCntr_q))
    ramCmpltCntr_in <= mux((ram_mode_d == lit(0, width: 1)), lit(0, width: 2), _ramcmpltcntr_in_3)
    rammed_thrd_running_chk <= ((ram_mode_d & ramc_q[16]) & rammed_thrd_running)
    two_ram_executes_chk <= ((ramc_q[16] & (~ramCmpltCntr_q[1])) & ramCmpltCntr_q[0])
    ram_mode_ends_wo_done_chk <= (((~ram_mode_d) & ram_mode_q) & reduce_or(ramCmpltCntr_q))
    rammed_instr_overrun <= (((rammed_thrd_running_chk | two_ram_executes_chk) | ram_mode_ends_wo_done_chk) & (~rg_rg_dis_overrun_chks))
    ramc_error_status <= (((ram_unsupported_q | rammed_instr_overrun) | ram_interrupt_q) | rg_rg_ram_mode_xstop)
    fu_ramd_load_data_d <= fu_pc_ram_data
    ramd_load_zeros <= lit(0, width: 1)
    xu_ramd_load_data_d <= cat(ramd_load_zeros, xu_pc_ram_data)
    xu_ramd_load_data <= xu_ramd_load_data_q[63..0]
    lq_ramd_load_data_d <= cat(ramd_load_zeros, lq_pc_ram_data)
    lq_ramd_load_data <= lq_ramd_load_data_q[63..0]
    ramdh_out <= cat(tidn_32, ramd_q[63..32])
    ramdl_out <= cat(tidn_32, ramd_q[31..0])
    load_sramd_d <= (sc_wr_q & reduce_or(scaddr_v[18..16]))
    or_thrctl_load <= ((scaddr_v[15] | scaddr_v[13]) & sc_wr_q)
    and_thrctl_ones <= (~((scaddr_v[15] | scaddr_v[14]) & sc_wr_q))
    and_thrctl_load <= (scaddr_v[14] & sc_wr_q)
    or_thrctl <= (or_thrctl_load.replicate(64) & sc_wdata)
    and_thrctl <= ((and_thrctl_load.replicate(64) & sc_wdata) | (and_thrctl_ones.replicate(64) & andmask_ones))
    stop_for_debug <= (stop_dbg_event_q | stop_dbg_dnh_q)
    thrctl_stop_in <= ((((stop_for_debug | rg_rg_xstop_err) | err_attention_instr_q) | or_thrctl[31]) | (thrctl1_q[11] & and_thrctl[31]))
    thrctl_step_in <= (or_thrctl[27] | (((thrctl1_q[10] & and_thrctl[27]) & (~tx_step_overrun)) & (~step_done_q)))
    thrctl_run_in <= xu_pc_running
    thrctl_debug_stop_in <= external_debug_stop
    thrctl_misc_dbg_in <= (or_thrctl[11..9] | (thrctl2_q[7..5] & and_thrctl[11..9]))
    thrctl_spare2_in <= (or_thrctl[8..4] | (thrctl2_q[4..0] & and_thrctl[8..4]))
    thrctl_spare1_in <= (or_thrctl[3..2] | (thrctl1_q[3..2] & and_thrctl[3..2]))
    thrctl_step_ovrun_in <= ((instr_step_overrun | or_thrctl[1]) | (thrctl1_q[1] & and_thrctl[1]))
    thrctl_ramc_err_in <= ((ramc_error_status | or_thrctl[0]) | (thrctl1_q[0] & and_thrctl[0]))
    thrctl1_d <= cat(
      thrctl_stop_in, thrctl_step_in, thrctl_run_in, thrctl_debug_stop_in, thrctl_stop_summary_in,
      thrctl_spare1_in, thrctl_step_ovrun_in, thrctl_ramc_err_in
    )
    thrctl2_d <= cat(thrctl_misc_dbg_in, thrctl_spare2_in)
    thrctl_out <= cat(
      tidn_32, thrctl1_q[11], lit(0, width: 3), thrctl1_q[10], lit(0, width: 3), thrctl1_q[9],
      lit(0, width: 2), thrctl1_q[8], thrctl1_q[7..4], lit(0, width: 4), thrctl2_q, thrctl1_q[3..2],
      thrctl1_q[1..0]
    )
    tx_step_req_d <= (debug_mode_d.replicate(1) & thrctl1_q[10])
    tx_step_overrun <= (((tx_step_req_d & (~tx_step_req_q)) & thrctl1_q[9]) & (~rg_rg_dis_overrun_chks.replicate(1)))
    tx_step_val_d <= (((tx_step_req_d & (~tx_step_req_q)) & ((~thrctl1_q[9]) | rg_rg_dis_overrun_chks.replicate(1))) | (debug_mode_d.replicate(1) & (tx_step_val_q & (~step_done_q))))
    instr_step_overrun <= reduce_or(tx_step_overrun)
    or_pccr0_load <= ((scaddr_v[12] | scaddr_v[10]) & sc_wr_q)
    and_pccr0_ones <= (~((scaddr_v[12] | scaddr_v[11]) & sc_wr_q))
    and_pccr0_load <= (scaddr_v[11] & sc_wr_q)
    or_pccr0 <= (or_pccr0_load.replicate(64) & sc_wdata)
    and_pccr0 <= ((and_pccr0_load.replicate(64) & sc_wdata) | (and_pccr0_ones.replicate(64) & andmask_ones))
    pccr0_pervModes_in <= (or_pccr0[31..24] | (pccr0_q[14..7] & and_pccr0[31..24]))
    pccr0_spare_in <= (or_pccr0[23..20] | (pccr0_q[6..3] & and_pccr0[23..20]))
    incr_recErrCntr <= (recErrCntr_q + lit(1, width: 4)).resize(4)
    recErrCntr_pargen <= reduce_xor(cat(incr_recErrCntr, pccr0_q[14..3], cat(pccr0_q[2..0], lit(0, width: 4))))
    recErrCntr_in <= mux(((scaddr_v[12] & sc_wr_q) == lit(1, width: 1)), sc_wdata[15..12], mux((rg_rg_gateRecErrCntr == lit(1, width: 1)), incr_recErrCntr, recErrCntr_q))
    pccr0_dbgActSel_in <= (or_pccr0[10..8] | (pccr0_q[2..0] & and_pccr0[10..8]))
    pccr0_d <= cat(pccr0_pervModes_in, pccr0_spare_in, pccr0_dbgActSel_in)
    pccr0_out <= cat(
      tidn_32, pccr0_q[14..3], lit(0, width: 4), recErrCntr_q, lit(0, width: 1), pccr0_q[2..0],
      lit(0, width: 8)
    )
    pccr0_par_in <= cat(pccr0_d, recErrCntr_in)
    pccr0_par_d <= mux((sc_wr_q & (reduce_or(scaddr_v[12..10]) == lit(1, width: 1))), reduce_xor(pccr0_par_in), mux((rg_rg_gateRecErrCntr == lit(1, width: 1)), recErrCntr_pargen, pccr0_par_q))
    pccr0_par_err <= ((reduce_xor(pccr0_out) ^ pccr0_par_q) | ((sc_wr_q & reduce_or(scaddr_v[12..10])) & sc_parity_error_inj))
    or_spattn_load <= ((scaddr_v[9] | scaddr_v[7]) & sc_wr_q)
    and_spattn_ones <= (~((scaddr_v[9] | scaddr_v[8]) & sc_wr_q))
    and_spattn_load <= (scaddr_v[8] & sc_wr_q)
    or_spattn <= (or_spattn_load.replicate(64) & sc_wdata)
    and_spattn <= ((and_spattn_load.replicate(64) & sc_wdata) | (and_spattn_ones.replicate(64) & andmask_ones))
    spattn_unused <= lit(0, width: 15)
    spattn_attn_instr_in <= ((or_spattn[31] | err_attention_instr_q) | (spattn_data_q & and_spattn[31]))
    spattn_data_d <= spattn_attn_instr_in
    spattn_mask_d <= (or_spattn[15] | (spattn_mask_q & and_spattn[15]))
    spattn_out <= cat(tidn_32, spattn_data_q, spattn_unused, spattn_mask_q, spattn_unused)
    spattn_par_d <= mux(((sc_wr_q & reduce_or(scaddr_v[9..7])) == lit(1, width: 1)), reduce_xor(spattn_mask_d), spattn_par_q)
    spattn_par_err <= ((reduce_xor(spattn_mask_q) ^ spattn_par_q) | ((sc_wr_q & reduce_or(scaddr_v[9..7])) & sc_parity_error_inj))
    ardsr_d <= ardsr_data_in
    ardsr_out <= cat(tidn_32, ardsr_q[21..11], lit(0, width: 5), ardsr_q[10..0], lit(0, width: 5))
    idsr_d <= idsr_data_in
    idsr_out <= cat(tidn_32, idsr_q[21..11], lit(0, width: 5), idsr_q[10..0], lit(0, width: 5))
    mpdsr_d <= mpdsr_data_in
    mpdsr_out <= cat(tidn_32, mpdsr_q[21..11], lit(0, width: 5), mpdsr_q[10..0], lit(0, width: 5))
    xdsr_data_in <= mux(((scaddr_v[1] & sc_wr_q) == lit(1, width: 1)), sc_wdata[31..21], xdsr_q)
    xdsr_d <= xdsr_data_in
    xdsr_out <= cat(tidn_32, xdsr_q, lit(0, width: 1).replicate(21))
    ldsr_d <= ldsr_data_in
    ldsr_out <= cat(tidn_32, ldsr_q[21..11], lit(0, width: 5), ldsr_q[10..0], lit(0, width: 5))
    errinj_errtype_in <= mux(((scaddr_v[54] & sc_wr_q) == lit(1, width: 1)), sc_wdata[31..9], (errinj_q & (~rg_rg_errinj_shutoff)))
    errinj_d <= errinj_errtype_in
    errinj_out <= cat(tidn_32, errinj_q, lit(0, width: 9))
    _scaddr_fir_4 = (((((scaddr_v[63] | scaddr_v[60]) | scaddr_v[59]) | scaddr_v[57]) | scaddr_v[58]) | scaddr_v[44])
    _scaddr_fir_5 = (((((_scaddr_fir_4 | scaddr_v[53]) | scaddr_v[50]) | scaddr_v[49]) | scaddr_v[47]) | scaddr_v[43])
    scaddr_fir <= (((_scaddr_fir_5 | scaddr_v[40]) | scaddr_v[39]) | scaddr_v[37])
    _sc_rdata_6 = (((scaddr_v[23].replicate(64) & ramic_out) | (scaddr_v[22].replicate(64) & rami_out)) | (scaddr_v[21].replicate(64) & ramc_out))
    _sc_rdata_7 = ((_sc_rdata_6 | (scaddr_v[18].replicate(64) & ramd_q)) | (scaddr_v[17].replicate(64) & ramdh_out))
    _sc_rdata_8 = ((_sc_rdata_7 | (scaddr_v[16].replicate(64) & ramdl_out)) | (scaddr_v[15].replicate(64) & thrctl_out))
    _sc_rdata_9 = ((_sc_rdata_8 | (scaddr_v[12].replicate(64) & pccr0_out)) | (scaddr_v[9].replicate(64) & spattn_out))
    _sc_rdata_10 = ((_sc_rdata_9 | (scaddr_v[4].replicate(64) & ardsr_out)) | (scaddr_v[3].replicate(64) & idsr_out))
    _sc_rdata_11 = ((_sc_rdata_10 | (scaddr_v[2].replicate(64) & mpdsr_out)) | (scaddr_v[1].replicate(64) & xdsr_out))
    _sc_rdata_12 = ((_sc_rdata_11 | (scaddr_v[0].replicate(64) & ldsr_out)) | (scaddr_v[54].replicate(64) & errinj_out))
    sc_rdata <= (_sc_rdata_12 | (scaddr_fir.replicate(64) & fir_data_out))
    pc_iu_ram_instr <= rami_q
    pc_iu_ram_instr_ext <= ramc_q[22..19]
    pc_iu_ram_execute <= ram_execute_q
    pc_iu_ram_active <= ram_active_out
    pc_xu_ram_active <= ram_active_out
    pc_fu_ram_active <= ram_active_out
    pc_lq_ram_active <= ram_active_out
    rg_rg_ram_mode <= ram_mode_q
    ram_msrovren_d <= (ram_mode_d & ramc_q[15])
    pc_xu_msrovride_enab <= ram_msrovren_q
    ram_msrovrpr_d <= (ram_mode_d & ramc_q[14])
    pc_xu_msrovride_pr <= ram_msrovrpr_q
    ram_msrovrgs_d <= (ram_mode_d & ramc_q[13])
    pc_xu_msrovride_gs <= ram_msrovrgs_q
    ram_msrovrde_d <= (ram_mode_d & ramc_q[12])
    pc_xu_msrovride_de <= ram_msrovrde_q
    ram_force_d <= (ram_mode_d & ramc_q[11])
    pc_iu_ram_force_cmplt <= ram_force_q
    ram_flush_d <= (ram_enab_d.replicate(2) & ramc_q[10..9])
    pc_iu_ram_flush_thread <= ram_flush_q[1]
    rg_rg_load_sramd <= load_sramd_q
    rg_rg_sramd_din <= ramd_q
    external_debug_stop <= (pccr0_q[11] & ext_debug_stop_q).replicate(1)
    tx_stop_d <= ((ct_rg_hold_during_init.replicate(1) | pm_thread_stop_q) | ((thrctl1_q[11] | external_debug_stop) & (~tx_step_val_q)))
    pc_iu_stop <= tx_stop_q
    pc_iu_pm_fetch_halt <= pm_fetch_halt_q
    tx_step_d <= tx_step_val_q
    pc_iu_step <= tx_step_q
    ac_an_pm_thread_running <= thrctl1_q[9]
    extirpts_dis_d <= (debug_mode_d & thrctl2_q[7])
    pc_xu_extirpts_dis_on_stop <= extirpts_dis_q
    timebase_dis_d <= (debug_mode_d & thrctl2_q[6])
    pc_xu_timebase_dis_on_stop <= timebase_dis_q
    decrem_dis_d <= (debug_mode_d & thrctl2_q[5])
    pc_xu_decrem_dis_on_stop <= decrem_dis_q
    trace_bus_enable_d <= (pccr0_q[14] | sp_rg_trace_bus_enable)
    rg_db_trace_bus_enable <= trace_bus_enable_q
    pc_iu_trace_bus_enable <= trace_bus_enable_q
    pc_fu_trace_bus_enable <= trace_bus_enable_q
    pc_rv_trace_bus_enable <= trace_bus_enable_q
    pc_mm_trace_bus_enable <= trace_bus_enable_q
    pc_xu_trace_bus_enable <= trace_bus_enable_q
    pc_lq_trace_bus_enable <= trace_bus_enable_q
    debug_mode_d <= pccr0_q[14]
    debug_mode_act <= ((scom_wr_act | debug_mode_d) | debug_mode_q)
    ram_enab_d <= pccr0_q[13]
    ram_enab_act <= (ram_enab_d | ram_enab_q)
    ram_ctrl_act <= (scom_wr_act | reduce_or(ramc_status_in))
    ram_data_act <= (((scom_wr_act | xu_ram_data_val_q) | fu_ram_data_val_q) | lq_ram_data_val_q)
    errinj_enab_d <= pccr0_q[12]
    errinj_enab_act <= (errinj_enab_d | errinj_enab_q)
    errinj_enab_scom_act <= (errinj_enab_act | scom_wr_act)
    rg_rg_xstop_report_ovride <= pccr0_q[10]
    rg_rg_fast_xstop_enable <= (debug_mode_d & pccr0_q[9])
    rg_ct_dis_pwr_savings <= pccr0_q[8]
    rg_rg_dis_overrun_chks <= pccr0_q[7]
    rg_rg_maxRecErrCntrValue <= reduce_and(recErrCntr_q)
    pccr0_dba_active_d <= reduce_or(pccr0_q[2..0])
    pc_iu_dbg_action <= pccr0_q[2..0]
    pc_iu_spr_dbcr0_edm <= pccr0_dba_active_q
    pc_xu_spr_dbcr0_edm <= pccr0_dba_active_q
    spattn_out_masked <= (spattn_data_q & (~spattn_mask_q))
    ac_an_special_attn <= spattn_out_masked
    pc_iu_debug_mux1_ctrls <= idsr_q[21..11]
    pc_iu_debug_mux2_ctrls <= idsr_q[10..0]
    pc_fu_debug_mux_ctrls <= ardsr_q[21..11]
    pc_rv_debug_mux_ctrls <= ardsr_q[10..0]
    pc_mm_debug_mux_ctrls <= mpdsr_q[21..11]
    rg_db_debug_mux_ctrls <= mpdsr_q[10..0]
    pc_xu_debug_mux_ctrls <= xdsr_q
    pc_lq_debug_mux1_ctrls <= ldsr_q[21..11]
    pc_lq_debug_mux2_ctrls <= ldsr_q[10..0]
    inj_icache_parity_d <= (errinj_enab_d & errinj_q[22])
    inj_icachedir_parity_d <= (errinj_enab_d & errinj_q[21])
    inj_icachedir_multihit_d <= (errinj_enab_d & errinj_q[20])
    inj_dcache_parity_d <= (errinj_enab_d & errinj_q[19])
    inj_dcachedir_ldp_parity_d <= (errinj_enab_d & errinj_q[18])
    inj_dcachedir_stp_parity_d <= (errinj_enab_d & errinj_q[17])
    inj_dcachedir_ldp_multihit_d <= (errinj_enab_d & errinj_q[16])
    inj_dcachedir_stp_multihit_d <= (errinj_enab_d & errinj_q[15])
    inj_prefetcher_parity_d <= (errinj_enab_d & errinj_q[13])
    inj_relq_parity_d <= (errinj_enab_d & errinj_q[12])
    inj_sprg_ecc_d <= (errinj_enab_d & errinj_q[9])
    inj_fx0regfile_parity_d <= (errinj_enab_d & errinj_q[8])
    inj_fx1regfile_parity_d <= (errinj_enab_d & errinj_q[7])
    inj_lqregfile_parity_d <= (errinj_enab_d & errinj_q[6])
    inj_furegfile_parity_d <= (errinj_enab_d & errinj_q[5])
    inj_llbust_attempt_d <= (errinj_enab_d & errinj_q[4])
    inj_llbust_failed_d <= (errinj_enab_d & errinj_q[3])
    inj_cpArray_parity_d <= (errinj_enab_d & errinj_q[2])
    pc_iu_inj_icache_parity <= inj_icache_parity_q
    pc_iu_inj_icachedir_parity <= inj_icachedir_parity_q
    pc_iu_inj_icachedir_multihit <= inj_icachedir_multihit_q
    pc_lq_inj_dcache_parity <= inj_dcache_parity_q
    pc_lq_inj_dcachedir_ldp_parity <= inj_dcachedir_ldp_parity_q
    pc_lq_inj_dcachedir_stp_parity <= inj_dcachedir_stp_parity_q
    pc_lq_inj_dcachedir_ldp_multihit <= inj_dcachedir_ldp_multihit_q
    pc_lq_inj_dcachedir_stp_multihit <= inj_dcachedir_stp_multihit_q
    sc_parity_error_inj <= (errinj_enab_d & errinj_q[14])
    pc_lq_inj_prefetcher_parity <= inj_prefetcher_parity_q
    pc_lq_inj_relq_parity <= inj_relq_parity_q
    pc_xu_inj_sprg_ecc <= inj_sprg_ecc_q
    pc_fx0_inj_regfile_parity <= inj_fx0regfile_parity_q
    pc_fx1_inj_regfile_parity <= inj_fx1regfile_parity_q
    pc_lq_inj_regfile_parity <= inj_lqregfile_parity_q
    pc_fu_inj_regfile_parity <= inj_furegfile_parity_q
    pc_xu_inj_llbust_attempt <= inj_llbust_attempt_q
    pc_xu_inj_llbust_failed <= inj_llbust_failed_q
    pc_iu_inj_cpArray_parity <= inj_cpArray_parity_q
    errDbg_t0_d <= cat(
      iu_pc_quiesce, iu_pc_icache_quiesce, lq_pc_ldq_quiesce, lq_pc_stq_quiesce, lq_pc_pfetch_quiesce,
      mm_pc_tlb_req_quiesce, mm_pc_tlb_ctl_quiesce, mm_pc_htw_quiesce, mm_pc_inval_quiesce,
      iu_pc_fx0_credit_ok, iu_pc_fx1_credit_ok, iu_pc_axu0_credit_ok, iu_pc_axu1_credit_ok,
      iu_pc_lq_credit_ok, iu_pc_sq_credit_ok
    )
    errDbg_out <= cat(errDbg_t0_q, lit(0, width: 1).replicate(17))
    scom_reg_par_checks <= cat(pccr0_par_err, spattn_par_err)
    rg_ck_fast_xstop <= (rg_rg_fast_xstop_enable & rg_rg_any_fir_xstop)
    dbg_scom <= cat(scom_act, sc_req_q, sc_wr_q, scaddr_predecode, scaddr_nvld_q, sc_wr_nvld_q, sc_rd_nvld_q)
    dbg_thrctls <= cat(
      rg_rg_xstop_report_ovride, pccr0_q[8], rg_rg_dis_overrun_chks, rg_rg_maxRecErrCntrValue,
      ext_debug_stop_q, dbg_spattn_data_q, dbg_power_managed_q, dbg_pm_thread_stop_q,
      dbg_stop_dbg_event_q, dbg_stop_dbg_dnh_q, dbg_tx_stop_q, dbg_thread_running_q, dbg_tx_step_q,
      dbg_tx_step_done_q, dbg_tx_step_req_q
    )
    dbg_ram <= cat(
      ram_mode_q, dbg_ram_active_q, ram_execute_q, ram_msrovren_q, ram_msrovrpr_q, ram_msrovrgs_q,
      ram_msrovrde_q, ram_unsupported_q, rammed_instr_overrun, ram_interrupt_q, rg_rg_ram_mode_xstop,
      ram_done_q, xu_ram_data_val_q, fu_ram_data_val_q, lq_ram_data_val_q
    )
    dbg_ram_active_q <= cat(ram_active_q[1], lit(0, width: 1))
    dbg_spattn_data_q <= cat(err_attention_instr_q, lit(0, width: 1))
    dbg_power_managed_q <= cat(ct_rg_power_managed, lit(0, width: 1))
    dbg_pm_thread_stop_q <= cat(pm_thread_stop_q, lit(0, width: 1))
    dbg_stop_dbg_event_q <= cat(stop_dbg_event_q, lit(0, width: 1))
    dbg_stop_dbg_dnh_q <= cat(stop_dbg_dnh_q, lit(0, width: 1))
    dbg_tx_stop_q <= cat(tx_stop_q, lit(0, width: 1))
    dbg_thread_running_q <= cat(thrctl1_q[9], lit(0, width: 1))
    dbg_tx_step_q <= cat(tx_step_q, lit(0, width: 1))
    dbg_tx_step_done_q <= cat(step_done_q, lit(0, width: 1))
    dbg_tx_step_req_q <= cat(tx_step_req_q, lit(0, width: 1))
    cfg_slat_thold_b <= (~lcb_cfg_sl_thold_0)
    cfg_slat_force <= lcb_sg_0
    cfg_slat_lclk <= lit(0, width: 1)
    cfg_slat_d2clk <= lit(0, width: 1)
    _bcfg_siv_13 = cat(
      scomsat_dcfg_scan_out, thrctl1_reg_scout, thrctl2_reg_scout, spattn_data_reg_scout,
      spattn_mask_reg_scout, spattn_par_scout, bcfg_stage1_t0_scout, bcfg_stage2_t0_scout,
      errdbg_t0_scout[14..1]
    )
    bcfg_siv <= cat(bcfg_scan_in, _bcfg_siv_13)
    fir_mode_si <= errdbg_t0_scout[0]
    bcfg_scan_out <= (fir_mode_so & scan_dis_dc_b)
    _func_siv_14 = cat(
      rami_reg_scout, ramc_reg_scout, ramd_reg_scout, fu_ram_din_scout, xu_ram_din_scout,
      lq_ram_din_scout, errinj_reg_scout, sc_misc_scout, scaddr_dec_scout, func_stage1_scout,
      inj_stage1_t0_scout, func_sov_201_194, func_stage3_scout, scomsat_func_scan_out[176..1]
    )
    func_siv <= cat(func_scan_in, _func_siv_14)
    fir_func_si <= scomsat_func_scan_out[0]
    func_scan_out <= (fir_func_so & scan_dis_dc_b)
    _dcfg_siv_15 = cat(
      axrv_dbgsel_reg_scout, iu_dbgsel_reg_scout, mmpc_dbgsel_reg_scout, xu_dbgsel_reg_scout,
      lq_dbgsel_reg_scout, pccr0_reg_scout, rec_err_cntr_scout, pccr0_par_scout,
      dcfg_stage1_scout[3..1]
    )
    dcfg_siv <= cat(dcfg_scan_in, _dcfg_siv_15)
    dcfg_scan_out <= (dcfg_stage1_scout[0] & scan_dis_dc_b)
    scomsat_func_scan_in <= lit(0, width: 177)
    scomsat_dcfg_scan_in <= cat(bcfg_scan_in, scomsat_dcfg_scan_out[1])
    axrv_dbgsel_reg_d_mode <= lit(0, width: 1)
    axrv_dbgsel_reg_scin <= cat(dcfg_scan_in, axrv_dbgsel_reg_scout[21..1])
    iu_dbgsel_reg_d_mode <= lit(0, width: 1)
    iu_dbgsel_reg_scin <= cat(axrv_dbgsel_reg_scout[0], iu_dbgsel_reg_scout[21..1])
    mmpc_dbgsel_reg_d_mode <= lit(0, width: 1)
    mmpc_dbgsel_reg_scin <= cat(iu_dbgsel_reg_scout[0], mmpc_dbgsel_reg_scout[21..1])
    xu_dbgsel_reg_d_mode <= lit(0, width: 1)
    xu_dbgsel_reg_scin <= cat(mmpc_dbgsel_reg_scout[0], xu_dbgsel_reg_scout[10..1])
    lq_dbgsel_reg_d_mode <= lit(0, width: 1)
    lq_dbgsel_reg_scin <= cat(xu_dbgsel_reg_scout[0], lq_dbgsel_reg_scout[21..1])
    pccr0_reg_d_mode <= lit(0, width: 1)
    pccr0_reg_scin <= cat(lq_dbgsel_reg_scout[0], pccr0_reg_scout[14..1])
    rec_err_cntr_d_mode <= lit(0, width: 1)
    rec_err_cntr_scin <= cat(pccr0_reg_scout[0], rec_err_cntr_scout[3..1])
    pccr0_par_d_mode <= lit(0, width: 1)
    pccr0_par_scin <= rec_err_cntr_scout[0]
    dcfg_stage1_d_mode <= lit(0, width: 1)
    dcfg_stage1_scin <= cat(pccr0_par_scout, dcfg_stage1_scout[3..1])
    dcfg_stage1_din <= cat(debug_mode_d, ram_enab_d, errinj_enab_d, trace_bus_enable_d)
    trace_bus_enable_q <= dcfg_stage1_dout[0]
    errinj_enab_q <= dcfg_stage1_dout[1]
    ram_enab_q <= dcfg_stage1_dout[2]
    debug_mode_q <= dcfg_stage1_dout[3]
    thrctl1_reg_d_mode <= lit(0, width: 1)
    thrctl1_reg_scin <= cat(scomsat_dcfg_scan_out[0], thrctl1_reg_scout[11..1])
    thrctl2_reg_d_mode <= lit(0, width: 1)
    thrctl2_reg_scin <= cat(thrctl1_reg_scout[0], thrctl2_reg_scout[7..1])
    spattn_data_reg_d_mode <= lit(0, width: 1)
    spattn_data_reg_scin <= thrctl2_reg_scout[0]
    spattn_mask_reg_d_mode <= lit(0, width: 1)
    spattn_mask_reg_scin <= spattn_data_reg_scout
    spattn_par_d_mode <= lit(0, width: 1)
    spattn_par_scin <= spattn_mask_reg_scout
    bcfg_stage1_t0_d_mode <= lit(0, width: 1)
    bcfg_stage1_t0_scin <= cat(spattn_par_scout, bcfg_stage1_t0_scout[7..1])
    bcfg_stage1_t0_din <= cat(
      iu_pc_err_attention_instr, iu_pc_stop_dbg_event, xu_pc_stop_dnh_instr, iu_pc_step_done,
      an_ac_pm_fetch_halt, an_ac_pm_thread_stop, an_ac_debug_stop, tx_stop_d
    )
    tx_stop_q <= bcfg_stage1_t0_dout[0]
    ext_debug_stop_q <= bcfg_stage1_t0_dout[1]
    pm_thread_stop_q <= bcfg_stage1_t0_dout[2]
    pm_fetch_halt_q <= bcfg_stage1_t0_dout[3]
    step_done_q <= bcfg_stage1_t0_dout[4]
    stop_dbg_dnh_q <= bcfg_stage1_t0_dout[5]
    stop_dbg_event_q <= bcfg_stage1_t0_dout[6]
    err_attention_instr_q <= bcfg_stage1_t0_dout[7]
    bcfg_stage2_t0_d_mode <= lit(0, width: 1)
    bcfg_stage2_t0_scin <= cat(bcfg_stage1_t0_scout[0], bcfg_stage2_t0_scout[6..1])
    bcfg_stage2_t0_din <= cat(
      extirpts_dis_d, timebase_dis_d, decrem_dis_d, pccr0_dba_active_d, tx_step_d, tx_step_req_d,
      tx_step_val_d
    )
    tx_step_val_q <= bcfg_stage2_t0_dout[0]
    tx_step_req_q <= bcfg_stage2_t0_dout[1]
    tx_step_q <= bcfg_stage2_t0_dout[2]
    pccr0_dba_active_q <= bcfg_stage2_t0_dout[3]
    decrem_dis_q <= bcfg_stage2_t0_dout[4]
    timebase_dis_q <= bcfg_stage2_t0_dout[5]
    extirpts_dis_q <= bcfg_stage2_t0_dout[6]
    errdbg_t0_d_mode <= lit(0, width: 1)
    errdbg_t0_scin <= cat(bcfg_stage2_t0_scout[0], errdbg_t0_scout[14..1])
    rami_reg_d_mode <= lit(0, width: 1)
    rami_reg_scin <= cat(func_scan_in, rami_reg_scout[31..1])
    ramc_reg_d_mode <= lit(0, width: 1)
    ramc_reg_scin <= cat(rami_reg_scout[0], ramc_reg_scout[22..1])
    ramd_reg_d_mode <= lit(0, width: 1)
    ramd_reg_scin <= cat(ramc_reg_scout[0], ramd_reg_scout[63..1])
    fu_ram_din_d_mode <= lit(0, width: 1)
    fu_ram_din_scin <= cat(ramd_reg_scout[0], fu_ram_din_scout[63..1])
    xu_ram_din_d_mode <= lit(0, width: 1)
    xu_ram_din_scin <= cat(fu_ram_din_scout[0], xu_ram_din_scout[64..1])
    lq_ram_din_d_mode <= lit(0, width: 1)
    lq_ram_din_scin <= cat(xu_ram_din_scout[0], lq_ram_din_scout[64..1])
    errinj_reg_d_mode <= lit(0, width: 1)
    errinj_reg_scin <= cat(lq_ram_din_scout[0], errinj_reg_scout[22..1])
    sc_misc_d_mode <= lit(0, width: 1)
    sc_misc_scin <= cat(errinj_reg_scout[0], sc_misc_scout[7..1])
    sc_misc_din <= cat(sc_req_d, scaddr_nvld_d, sc_wr_nvld_d, sc_rd_nvld_d, sc_wr_d, ram_flush_d, load_sramd_d)
    load_sramd_q <= sc_misc_dout[0]
    ram_flush_q <= sc_misc_dout[2..1]
    sc_wr_q <= sc_misc_dout[3]
    sc_rd_nvld_q <= sc_misc_dout[4]
    sc_wr_nvld_q <= sc_misc_dout[5]
    scaddr_nvld_q <= sc_misc_dout[6]
    sc_req_q <= sc_misc_dout[7]
    scaddr_dec_d_mode <= lit(0, width: 1)
    scaddr_dec_scin <= cat(sc_misc_scout[0], scaddr_dec_scout[63..1])
    func_stage1_d_mode <= lit(0, width: 1)
    func_stage1_scin <= cat(scaddr_dec_scout[0], func_stage1_scout[1])
    func_stage1_din <= cat(an_ac_scom_cch, an_ac_scom_dch)
    scom_dch_q <= func_stage1_dout[0]
    scom_cch_q <= func_stage1_dout[1]
    inj_stage1_t0_d_mode <= lit(0, width: 1)
    inj_stage1_t0_scin <= cat(func_stage1_scout[0], inj_stage1_t0_scout[17..1])
    inj_stage1_t0_din <= cat(
      inj_icache_parity_d, inj_icachedir_parity_d, inj_icachedir_multihit_d, inj_dcache_parity_d,
      inj_dcachedir_ldp_parity_d, inj_dcachedir_stp_parity_d, inj_dcachedir_ldp_multihit_d,
      inj_dcachedir_stp_multihit_d, inj_prefetcher_parity_d, inj_relq_parity_d, inj_sprg_ecc_d,
      inj_fx0regfile_parity_d, inj_fx1regfile_parity_d, inj_lqregfile_parity_d,
      inj_furegfile_parity_d, inj_llbust_attempt_d, inj_llbust_failed_d, inj_cpArray_parity_d
    )
    inj_cpArray_parity_q <= inj_stage1_t0_dout[0]
    inj_llbust_failed_q <= inj_stage1_t0_dout[1]
    inj_llbust_attempt_q <= inj_stage1_t0_dout[2]
    inj_furegfile_parity_q <= inj_stage1_t0_dout[3]
    inj_lqregfile_parity_q <= inj_stage1_t0_dout[4]
    inj_fx1regfile_parity_q <= inj_stage1_t0_dout[5]
    inj_fx0regfile_parity_q <= inj_stage1_t0_dout[6]
    inj_sprg_ecc_q <= inj_stage1_t0_dout[7]
    inj_relq_parity_q <= inj_stage1_t0_dout[8]
    inj_prefetcher_parity_q <= inj_stage1_t0_dout[9]
    inj_dcachedir_stp_multihit_q <= inj_stage1_t0_dout[10]
    inj_dcachedir_ldp_multihit_q <= inj_stage1_t0_dout[11]
    inj_dcachedir_stp_parity_q <= inj_stage1_t0_dout[12]
    inj_dcachedir_ldp_parity_q <= inj_stage1_t0_dout[13]
    inj_dcache_parity_q <= inj_stage1_t0_dout[14]
    inj_icachedir_multihit_q <= inj_stage1_t0_dout[15]
    inj_icachedir_parity_q <= inj_stage1_t0_dout[16]
    inj_icache_parity_q <= inj_stage1_t0_dout[17]
    func_stage3_d_mode <= lit(0, width: 1)
    func_stage3_scin <= cat(func_sov_201_194[0], func_stage3_scout[16..1])
    func_stage3_din <= cat(
      ram_mode_d, ram_execute_d, ram_msrovren_d, ram_msrovrpr_d, ram_msrovrgs_d, ram_msrovrde_d,
      ram_force_d, xu_pc_ram_data_val, fu_pc_ram_data_val, lq_pc_ram_data_val, ram_active_d,
      iu_pc_ram_unsupported, iu_pc_ram_interrupt, iu_pc_ram_done, ramCmpltCntr_in
    )
    ramCmpltCntr_q <= func_stage3_dout[1..0]
    ram_done_q <= func_stage3_dout[2]
    ram_interrupt_q <= func_stage3_dout[3]
    ram_unsupported_q <= func_stage3_dout[4]
    ram_active_q <= func_stage3_dout[6..5]
    lq_ram_data_val_q <= func_stage3_dout[7]
    fu_ram_data_val_q <= func_stage3_dout[8]
    xu_ram_data_val_q <= func_stage3_dout[9]
    ram_force_q <= func_stage3_dout[10]
    ram_msrovrde_q <= func_stage3_dout[11]
    ram_msrovrgs_q <= func_stage3_dout[12]
    ram_msrovrpr_q <= func_stage3_dout[13]
    ram_msrovren_q <= func_stage3_dout[14]
    ram_execute_q <= func_stage3_dout[15]
    ram_mode_q <= func_stage3_dout[16]
    ramc_status_in_0_0 <= ((ram_done_q | or_ramc[0]) | ((ramc_q[0] & and_ramc[0]) & (~ramc_q[16])))
    ramc_status_in_1_1 <= ((rg_rg_ram_mode_xstop | or_ramc[1]) | (ramc_q[1] & and_ramc[1]))
    ramc_status_in_2_2 <= ((ram_interrupt_q | or_ramc[2]) | (ramc_q[2] & and_ramc[2]))
    ramc_status_in_3_3 <= ((rammed_instr_overrun | or_ramc[3]) | (ramc_q[3] & and_ramc[3]))
    ramc_status_in_4_4 <= ((ram_unsupported_q | or_ramc[4]) | (ramc_q[4] & and_ramc[4]))
    ramc_status_in <= cat(
      ramc_status_in_4_4, ramc_status_in_3_3, ramc_status_in_2_2, ramc_status_in_1_1,
      ramc_status_in_0_0
    )
    ram_active_d_0_0 <= ((ram_execute_d & ram_thread) | ((~ram_done_q) & ram_active_q[0]))
    ram_active_d_1_1 <= ((ram_execute_d & (~ram_thread)) | ((~ram_done_q) & ram_active_q[1]))
    ram_active_d <= cat(ram_active_d_1_1, ram_active_d_0_0)
    _ramd_d_31_0_16 = mux((xu_ram_data_val_q == lit(1, width: 1)), xu_ramd_load_data[31..0], mux((lq_ram_data_val_q == lit(1, width: 1)), lq_ramd_load_data[31..0], ramd_q[31..0]))
    _ramd_d_31_0_17 = mux(((scaddr_v[16] & sc_wr_q) == lit(1, width: 1)), sc_wdata[31..0], mux((fu_ram_data_val_q == lit(1, width: 1)), fu_ramd_load_data_q[31..0], _ramd_d_31_0_16))
    ramd_d_31_0 <= mux(((scaddr_v[18] & sc_wr_q) == lit(1, width: 1)), sc_wdata[31..0], _ramd_d_31_0_17)
    _ramd_d_63_32_18 = mux((xu_ram_data_val_q == lit(1, width: 1)), xu_ramd_load_data[63..32], mux((lq_ram_data_val_q == lit(1, width: 1)), lq_ramd_load_data[63..32], ramd_q[63..32]))
    _ramd_d_63_32_19 = mux(((scaddr_v[17] & sc_wr_q) == lit(1, width: 1)), sc_wdata[31..0], mux((fu_ram_data_val_q == lit(1, width: 1)), fu_ramd_load_data_q[63..32], _ramd_d_63_32_18))
    ramd_d_63_32 <= mux(((scaddr_v[18] & sc_wr_q) == lit(1, width: 1)), sc_wdata[63..32], _ramd_d_63_32_19)
    ramd_d <= cat(ramd_d_63_32, ramd_d_31_0)
    thrctl_stop_summary_in_2_0 <= ((cat(rg_rg_xstop_err, stop_for_debug, err_attention_instr_q) | or_thrctl[18..16]) | (thrctl1_q[6..4] & and_thrctl[18..16]))
    thrctl_stop_summary_in_3_3 <= ((ct_rg_power_managed | pm_fetch_halt_q) | pm_thread_stop_q)
    thrctl_stop_summary_in <= cat(thrctl_stop_summary_in_3_3, thrctl_stop_summary_in_2_0)
    ardsr_data_in_10_0 <= mux(((scaddr_v[4] & sc_wr_q) == lit(1, width: 1)), sc_wdata[15..5], ardsr_q[10..0])
    ardsr_data_in_21_11 <= mux(((scaddr_v[4] & sc_wr_q) == lit(1, width: 1)), sc_wdata[31..21], ardsr_q[21..11])
    ardsr_data_in <= cat(ardsr_data_in_21_11, ardsr_data_in_10_0)
    idsr_data_in_10_0 <= mux(((scaddr_v[3] & sc_wr_q) == lit(1, width: 1)), sc_wdata[15..5], idsr_q[10..0])
    idsr_data_in_21_11 <= mux(((scaddr_v[3] & sc_wr_q) == lit(1, width: 1)), sc_wdata[31..21], idsr_q[21..11])
    idsr_data_in <= cat(idsr_data_in_21_11, idsr_data_in_10_0)
    mpdsr_data_in_10_0 <= mux(((scaddr_v[2] & sc_wr_q) == lit(1, width: 1)), sc_wdata[15..5], mpdsr_q[10..0])
    mpdsr_data_in_21_11 <= mux(((scaddr_v[2] & sc_wr_q) == lit(1, width: 1)), sc_wdata[31..21], mpdsr_q[21..11])
    mpdsr_data_in <= cat(mpdsr_data_in_21_11, mpdsr_data_in_10_0)
    ldsr_data_in_10_0 <= mux(((scaddr_v[0] & sc_wr_q) == lit(1, width: 1)), sc_wdata[15..5], ldsr_q[10..0])
    ldsr_data_in_21_11 <= mux(((scaddr_v[0] & sc_wr_q) == lit(1, width: 1)), sc_wdata[31..21], ldsr_q[21..11])
    ldsr_data_in <= cat(ldsr_data_in_21_11, ldsr_data_in_10_0)
    func_sov_201_194 <= cat(inj_stage1_t0_scout[0], func_sov_201_194[7..1])
    func_sov <= cat(
      rami_reg_scout, ramc_reg_scout, ramd_reg_scout, fu_ram_din_scout, xu_ram_din_scout,
      lq_ram_din_scout, errinj_reg_scout, sc_misc_scout, scaddr_dec_scout, func_stage1_scout,
      inj_stage1_t0_scout, func_sov_201_194, func_stage3_scout, scomsat_func_scan_out
    )
    bcfg_sov <= cat(
      scomsat_dcfg_scan_out, thrctl1_reg_scout, thrctl2_reg_scout, spattn_data_reg_scout,
      spattn_mask_reg_scout, spattn_par_scout, bcfg_stage1_t0_scout, bcfg_stage2_t0_scout,
      errdbg_t0_scout
    )
    dcfg_sov <= cat(
      axrv_dbgsel_reg_scout, iu_dbgsel_reg_scout, mmpc_dbgsel_reg_scout, xu_dbgsel_reg_scout,
      lq_dbgsel_reg_scout, pccr0_reg_scout, rec_err_cntr_scout, pccr0_par_scout, dcfg_stage1_scout
    )
  end
end
