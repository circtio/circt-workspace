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
# //  Description:  XU SPR - Wrapper
# //
# //*****************************************************************************

# dev/verilog/work/xu_spr.v:35 (fixed configuration)
class XuSpr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu_spr"
  end

  input :clk
  input :rst
  input :an_ac_coreid, width: 8
  input :an_ac_chipid_dc, width: 4
  input :spr_pvr_version_dc, width: 8
  input :spr_pvr_revision_dc, width: 4
  input :spr_pvr_revision_minor_dc, width: 4
  input :an_ac_ext_interrupt
  input :an_ac_crit_interrupt
  input :an_ac_perf_interrupt
  input :an_ac_reservation_vld
  input :an_ac_tb_update_pulse
  input :an_ac_tb_update_enable
  input :an_ac_sleep_en
  input :an_ac_hang_pulse
  output :ac_tc_machine_check
  input :an_ac_external_mchk
  input :pc_xu_instr_trace_mode
  input :pc_xu_instr_trace_tid, width: 2
  input :an_ac_scan_dis_dc_b
  input :an_ac_scan_diag_dc
  input :pc_xu_ccflush_dc
  input :clkoff_dc_b
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :func_sl_thold_2
  input :func_slp_sl_thold_2
  input :func_nsl_thold_2
  input :func_slp_nsl_thold_2
  input :cfg_sl_thold_2
  input :cfg_slp_sl_thold_2
  input :ary_nsl_thold_2
  input :time_sl_thold_2
  input :abst_sl_thold_2
  input :repr_sl_thold_2
  input :gptr_sl_thold_2
  input :bolt_sl_thold_2
  input :sg_2
  input :fce_2
  input :func_scan_in, width: 3
  output :func_scan_out, width: 3
  input :bcfg_scan_in
  output :bcfg_scan_out
  input :ccfg_scan_in
  output :ccfg_scan_out
  input :dcfg_scan_in
  output :dcfg_scan_out
  input :time_scan_in
  output :time_scan_out
  input :abst_scan_in
  output :abst_scan_out
  input :repr_scan_in
  output :repr_scan_out
  input :gptr_scan_in
  output :gptr_scan_out
  input :rv_xu_vld
  input :rv_xu_ex0_ord
  input :rv_xu_ex0_instr, width: 32
  input :rv_xu_ex0_ifar, width: 20
  output :spr_xu_ord_read_done
  output :spr_xu_ord_write_done
  input :xu_spr_ord_ready
  input :xu_spr_ord_flush
  input :cp_flush
  output :spr_xu_ex4_rd_data, width: 64
  input :xu_spr_ex2_rs1, width: 64
  input :iu_xu_rfi
  input :iu_xu_rfgi
  input :iu_xu_rfci
  input :iu_xu_rfmci
  input :iu_xu_act
  input :iu_xu_int
  input :iu_xu_gint
  input :iu_xu_cint
  input :iu_xu_mcint
  input :iu_xu_dear_update
  input :iu_xu_dbsr_update
  input :iu_xu_esr_update
  input :iu_xu_force_gsrr
  input :iu_xu_dbsr_ude
  input :iu_xu_dbsr_ide
  output :xu_iu_dbsr_ide
  input :iu_xu_nia_t0, width: 62
  input :iu_xu_esr_t0, width: 17
  input :iu_xu_mcsr_t0, width: 15
  input :iu_xu_dbsr_t0, width: 19
  input :iu_xu_dear_t0, width: 64
  output :xu_iu_rest_ifar_t0, width: 62
  output :xu_iu_external_mchk
  output :xu_iu_ext_interrupt
  output :xu_iu_dec_interrupt
  output :xu_iu_udec_interrupt
  output :xu_iu_perf_interrupt
  output :xu_iu_fit_interrupt
  output :xu_iu_crit_interrupt
  output :xu_iu_wdog_interrupt
  output :xu_iu_gwdog_interrupt
  output :xu_iu_gfit_interrupt
  output :xu_iu_gdec_interrupt
  output :xu_iu_dbell_interrupt
  output :xu_iu_cdbell_interrupt
  output :xu_iu_gdbell_interrupt
  output :xu_iu_gcdbell_interrupt
  output :xu_iu_gmcdbell_interrupt
  input :iu_xu_dbell_taken
  input :iu_xu_cdbell_taken
  input :iu_xu_gdbell_taken
  input :iu_xu_gcdbell_taken
  input :iu_xu_gmcdbell_taken
  input :lq_xu_dbell_val
  input :lq_xu_dbell_type, width: 5
  input :lq_xu_dbell_brdcast
  input :lq_xu_dbell_lpid_match
  input :lq_xu_dbell_pirtag, width: 14
  output :xu_slowspr_val_out
  output :xu_slowspr_rw_out
  output :xu_slowspr_etid_out, width: 2
  output :xu_slowspr_addr_out, width: 10
  output :xu_slowspr_data_out, width: 64
  output :ac_an_dcr_act
  output :ac_an_dcr_val
  output :ac_an_dcr_read
  output :ac_an_dcr_user
  output :ac_an_dcr_etid, width: 2
  output :ac_an_dcr_addr, width: 10
  output :ac_an_dcr_data, width: 64
  output :xu_iu_fp_precise
  output :spr_dec_ex4_spr_hypv
  output :spr_dec_ex4_spr_illeg
  output :spr_dec_ex4_spr_priv
  output :spr_dec_ex4_np1_flush
  input :pc_xu_pm_hold_thread
  input :iu_xu_stop
  output :xu_pc_running
  output :xu_iu_run_thread
  output :xu_iu_single_instr_mode
  output :xu_iu_raise_iss_pri
  output :xu_pc_spr_ccr0_we
  output :xu_pc_spr_ccr0_pme, width: 2
  output :xu_pc_stop_dnh_instr
  input :iu_xu_quiesce
  input :iu_xu_icache_quiesce
  input :lq_xu_quiesce
  input :mm_xu_quiesce
  input :bx_xu_quiesce
  input :pc_xu_extirpts_dis_on_stop
  input :pc_xu_timebase_dis_on_stop
  input :pc_xu_decrem_dis_on_stop
  input :pc_xu_event_count_mode, width: 3
  input :pc_xu_event_bus_enable
  input :xu_event_bus_in, width: 4
  output :xu_event_bus_out, width: 4
  input :div_spr_running
  input :mul_spr_running
  input :pc_xu_ram_active
  input :pc_xu_msrovride_enab
  input :pc_xu_msrovride_pr
  input :pc_xu_msrovride_gs
  input :pc_xu_msrovride_de
  input :pc_xu_spr_cesr1_pmae
  output :xu_pc_perfmon_alert
  input :iu_xu_instr_cpl
  output :xu_pc_err_llbust_attempt
  output :xu_pc_err_llbust_failed
  input :pc_xu_reset_wd_complete
  input :pc_xu_reset_1_complete
  input :pc_xu_reset_2_complete
  input :pc_xu_reset_3_complete
  output :ac_tc_reset_1_request
  output :ac_tc_reset_2_request
  output :ac_tc_reset_3_request
  output :ac_tc_reset_wd_request
  input :pc_xu_inj_llbust_attempt
  input :pc_xu_inj_llbust_failed
  input :pc_xu_inj_wdt_reset
  output :xu_pc_err_wdt_reset
  input :pc_xu_inj_sprg_ecc
  output :xu_pc_err_sprg_ecc
  output :xu_pc_err_sprg_ue
  output :xu_iu_msrovride_enab
  input :spr_dbcr0_edm
  output :spr_xucr0_clkg_ctl, width: 4
  output :xu_iu_iac1_en
  output :xu_iu_iac2_en
  output :xu_iu_iac3_en
  output :xu_iu_iac4_en
  input :lq_xu_spr_xucr0_cslc_xuop
  input :lq_xu_spr_xucr0_cslc_binv
  input :lq_xu_spr_xucr0_clo
  input :lq_xu_spr_xucr0_cul
  output :spr_epcr_extgs
  output :spr_epcr_icm
  output :spr_epcr_gicm
  output :spr_msr_de
  output :spr_msr_pr
  output :spr_msr_is
  output :spr_msr_cm
  output :spr_msr_gs
  output :spr_msr_ee
  output :spr_msr_ce
  output :spr_msr_me
  output :spr_msr_fe0
  output :spr_msr_fe1
  output :spr_ccr2_en_pc
  output :spr_ccr4_en_dnh
  output :xu_lsu_spr_xucr0_clfc
  output :spr_dvc1_t0, width: 64
  output :spr_dvc2_t0, width: 64
  output :spr_xesr1, width: 32
  output :spr_xesr2, width: 32
  output :perf_event_en
  output :spr_ccr2_en_dcr
  output :spr_ccr2_en_trace
  output :spr_ccr2_ifratsc, width: 9
  output :spr_ccr2_ifrat
  output :spr_ccr2_dfratsc, width: 9
  output :spr_ccr2_dfrat
  output :spr_ccr2_ucode_dis
  output :spr_ccr2_ap, width: 4
  output :spr_ccr2_en_attn
  output :spr_ccr2_en_ditc
  output :spr_ccr2_en_icswx
  output :spr_ccr2_notlb
  output :spr_xucr0_trace_um, width: 4
  output :xu_lsu_spr_xucr0_mbar_ack
  output :xu_lsu_spr_xucr0_tlbsync
  output :spr_xucr0_cls
  output :xu_lsu_spr_xucr0_aflsta
  output :spr_xucr0_mddp
  output :xu_lsu_spr_xucr0_cred
  output :xu_lsu_spr_xucr0_rel
  output :spr_xucr0_mdcp
  output :xu_lsu_spr_xucr0_flsta
  output :xu_lsu_spr_xucr0_l2siw
  output :xu_lsu_spr_xucr0_flh2l2
  output :xu_lsu_spr_xucr0_dcdis
  output :xu_lsu_spr_xucr0_wlk
  output :spr_xucr4_mmu_mchk
  output :spr_xucr4_mddmh
  output :spr_dbcr0_idm
  output :spr_dbcr0_icmp
  output :spr_dbcr0_brt
  output :spr_dbcr0_irpt
  output :spr_dbcr0_trap
  output :spr_dbcr0_dac1, width: 2
  output :spr_dbcr0_dac2, width: 2
  output :spr_dbcr0_ret
  output :spr_dbcr0_dac3, width: 2
  output :spr_dbcr0_dac4, width: 2
  output :spr_dbcr1_iac12m
  output :spr_dbcr1_iac34m
  output :spr_epcr_dtlbgs
  output :spr_epcr_itlbgs
  output :spr_epcr_dsigs
  output :spr_epcr_isigs
  output :spr_epcr_duvd
  output :spr_epcr_dgtmi
  output :xu_mm_spr_epcr_dmiuh
  output :spr_msr_ucle
  output :spr_msr_spv
  output :spr_msr_fp
  output :spr_msr_ds
  output :spr_msrp_uclep
  input :bo_enable_2
  input :pc_xu_bo_reset
  input :pc_xu_bo_unload
  input :pc_xu_bo_repair
  input :pc_xu_bo_shdata
  input :pc_xu_bo_select
  output :xu_pc_bo_fail
  output :xu_pc_bo_diagout
  input :an_ac_lbist_ary_wrt_thru_dc
  input :pc_xu_abist_ena_dc
  input :pc_xu_abist_g8t_wenb
  input :pc_xu_abist_waddr_0, width: 6
  input :pc_xu_abist_di_0, width: 4
  input :pc_xu_abist_g8t1p_renb_0
  input :pc_xu_abist_raddr_0, width: 6
  input :pc_xu_abist_wl32_comp_ena
  input :pc_xu_abist_raw_dc_b
  input :pc_xu_abist_g8t_dcomp, width: 4
  input :pc_xu_abist_g8t_bw_1
  input :pc_xu_abist_g8t_bw_0
  input :pc_xu_trace_bus_enable
  input :spr_debug_mux_ctrls, width: 11
  input :spr_debug_data_in, width: 32
  output :spr_debug_data_out, width: 32
  input :vcs
  input :vdd
  input :gnd

  wire :reset_1_request_q
  wire :reset_1_request_d
  wire :reset_2_request_q
  wire :reset_2_request_d
  wire :reset_3_request_q
  wire :reset_3_request_d
  wire :reset_wd_request_q
  wire :reset_wd_request_d
  wire :int_rest_ifar_q_0, width: 62
  wire :int_rest_ifar_d_0, width: 62
  wire :trace_bus_enable_q
  wire :debug_mux_ctrls_q, width: 11
  wire :debug_data_out_q, width: 32
  wire :debug_data_out_d, width: 32
  wire :siv, width: 111
  wire :sov, width: 111
  wire :abist_g8t_wenb_q
  wire :abist_waddr_0_q, width: 6
  wire :abist_di_0_q, width: 4
  wire :abist_g8t1p_renb_0_q
  wire :abist_raddr_0_q, width: 6
  wire :abist_wl32_comp_ena_q
  wire :abist_g8t_dcomp_q, width: 4
  wire :abist_g8t_bw_1_q
  wire :abist_g8t_bw_0_q
  wire :siv_abst, width: 28
  wire :sov_abst, width: 28
  wire :siv_bcfg, width: 3
  wire :sov_bcfg, width: 3
  wire :siv_ccfg, width: 4
  wire :sov_ccfg, width: 4
  wire :siv_dcfg, width: 4
  wire :sov_dcfg, width: 4
  wire :siv_time, width: 3
  wire :sov_time, width: 3
  wire :siv_gptr, width: 3
  wire :sov_gptr, width: 3
  wire :siv_repr, width: 3
  wire :sov_repr, width: 3
  wire :func_scan_rpwr_in, width: 3
  wire :func_scan_rpwr_out, width: 3
  wire :func_scan_gate_out, width: 3
  wire :g8t_clkoff_dc_b
  wire :g8t_d_mode_dc
  wire :g8t_mpw1_dc_b, width: 5
  wire :g8t_mpw2_dc_b
  wire :g8t_delay_lclkr_dc, width: 5
  wire :func_slp_nsl_thold_1
  wire :func_nsl_thold_1
  wire :func_slp_sl_thold_1
  wire :func_sl_thold_1
  wire :time_sl_thold_1
  wire :abst_sl_thold_1
  wire :repr_sl_thold_1
  wire :gptr_sl_thold_1
  wire :bolt_sl_thold_1
  wire :ary_nsl_thold_1
  wire :cfg_sl_thold_1
  wire :cfg_slp_sl_thold_1
  wire :fce_1
  wire :sg_1
  wire :func_slp_nsl_thold_0
  wire :func_nsl_thold_0, width: 2
  wire :func_slp_sl_thold_0, width: 2
  wire :func_sl_thold_0, width: 2
  wire :cfg_sl_thold_0, width: 2
  wire :cfg_slp_sl_thold_0
  wire :fce_0, width: 2
  wire :sg_0, width: 2
  wire :cfg_slp_sl_force
  wire :cfg_slp_sl_thold_0_b
  wire :bcfg_slp_sl_force
  wire :bcfg_slp_sl_thold_0_b
  wire :ccfg_slp_sl_force
  wire :ccfg_slp_sl_thold_0_b
  wire :cfg_sl_force, width: 2
  wire :cfg_sl_thold_0_b, width: 2
  wire :bcfg_sl_force
  wire :bcfg_sl_thold_0_b
  wire :ccfg_sl_force, width: 2
  wire :ccfg_sl_thold_0_b, width: 2
  wire :dcfg_sl_force, width: 2
  wire :dcfg_sl_thold_0_b, width: 2
  wire :func_sl_force, width: 2
  wire :func_sl_thold_0_b, width: 2
  wire :func_slp_sl_force, width: 2
  wire :func_slp_sl_thold_0_b, width: 2
  wire :func_nsl_force, width: 2
  wire :func_nsl_thold_0_b, width: 2
  wire :func_slp_nsl_force
  wire :func_slp_nsl_thold_0_b
  wire :repr_sl_thold_0
  wire :gptr_sl_thold_0
  wire :bolt_sl_thold_0
  wire :time_sl_thold_0
  wire :abst_sl_force
  wire :abst_sl_thold_0
  wire :abst_sl_thold_0_b
  wire :ary_nsl_thold_0
  wire :so_force
  wire :abst_so_thold_0_b
  wire :bcfg_so_thold_0_b
  wire :ccfg_so_thold_0_b
  wire :dcfg_so_thold_0_b
  wire :time_so_thold_0_b
  wire :repr_so_thold_0_b
  wire :gptr_so_thold_0_b
  wire :func_so_thold_0_b
  wire :cspr_tspr_ex1_instr, width: 32
  wire :cspr_tspr_ex2_tid
  wire :cspr_tspr_timebase_taps, width: 10
  wire :tspr_cspr_ex3_tspr_rt, width: 64
  wire :tspr_cspr_illeg_mtspr_b
  wire :tspr_cspr_illeg_mfspr_b
  wire :tspr_cspr_hypv_mtspr
  wire :tspr_cspr_hypv_mfspr
  wire :tspr_cspr_freeze_timers
  wire :cspr_aspr_ex3_we
  wire :cspr_aspr_ex3_waddr, width: 6
  wire :cspr_aspr_ex1_re
  wire :cspr_aspr_ex1_raddr, width: 6
  wire :aspr_cspr_ex2_rdata, width: 72
  wire :cspr_tspr_msrovride_en
  wire :cspr_tspr_ram_active
  wire :tspr_epcr_extgs
  wire :tspr_msr_pr
  wire :tspr_msr_is
  wire :tspr_epcr_icm
  wire :tspr_epcr_gicm
  wire :tspr_msr_cm
  wire :tspr_msr_de
  wire :tspr_msr_gs
  wire :tspr_msr_ee
  wire :tspr_msr_ce
  wire :tspr_msr_me
  wire :tspr_msr_fe0
  wire :tspr_msr_fe1
  wire :cspr_ccr2_en_pc
  wire :tspr_fp_precise
  wire :cspr_tspr_llen
  wire :cspr_tspr_llpri
  wire :tspr_cspr_lldet
  wire :tspr_cspr_llpulse
  wire :cspr_tspr_dec_dbg_dis
  wire :reset_1_request
  wire :reset_2_request
  wire :reset_3_request
  wire :reset_wd_request
  wire :cspr_tspr_crit_mask
  wire :cspr_tspr_sleep_mask
  wire :cspr_tspr_ext_mask
  wire :cspr_tspr_dec_mask
  wire :cspr_tspr_fit_mask
  wire :cspr_tspr_wdog_mask
  wire :cspr_tspr_udec_mask
  wire :cspr_tspr_perf_mask
  wire :tspr_cspr_pm_wake_up
  wire :tspr_cspr_async_int, width: 3
  wire :reset_wd_complete
  wire :reset_1_complete
  wire :reset_2_complete
  wire :reset_3_complete
  wire :timer_update
  wire :cspr_tspr_dbell_pirtag, width: 14
  wire :cspr_ccr4_en_dnh
  wire :tspr_cspr_gpir_match
  wire :ex2_spr_wd, width: 64
  wire :ex3_spr_wd, width: 72
  wire :cspr_tspr_ex3_spr_we
  wire :cspr_tspr_rf1_act
  wire :cspr_xucr0_clkg_ctl, width: 5
  wire :int_rest_act
  wire :instr_trace_mode
  wire :tspr_cspr_ex2_np1_flush
  wire :ex2_ifar, width: 20
  wire :flush
  wire :tspr_debug, width: 12
  wire :cspr_debug0, width: 40
  wire :cspr_debug1, width: 64
  wire :dbg_group0, width: 32
  wire :dbg_group1, width: 32
  wire :dbg_group2, width: 32
  wire :dbg_group3, width: 32
  wire :trg_group0, width: 12
  wire :trg_group1, width: 12
  wire :trg_group2, width: 12
  wire :trg_group3, width: 12
  wire :iu_xu_nia, width: 62
  wire :iu_xu_esr, width: 17
  wire :iu_xu_mcsr, width: 15
  wire :iu_xu_dbsr, width: 19
  wire :iu_xu_dear, width: 64
  wire :spr_dvc1, width: 64
  wire :spr_dvc2, width: 64
  wire :act_dis
  wire :xu_spr_cspr_ccfg_sl_force
  wire :xu_spr_cspr_ccfg_sl_thold_0_b
  wire :xu_spr_cspr_dcfg_sl_force
  wire :xu_spr_cspr_dcfg_sl_thold_0_b
  wire :xu_spr_cspr_func_sl_force
  wire :xu_spr_cspr_func_sl_thold_0_b
  wire :xu_spr_cspr_func_slp_sl_force
  wire :xu_spr_cspr_func_slp_sl_thold_0_b
  wire :xu_spr_cspr_func_nsl_force
  wire :xu_spr_cspr_func_nsl_thold_0_b
  wire :xu_spr_cspr_sg_0
  wire :xu_spr_cspr_scan_in, width: 2
  wire :xu_spr_cspr_scan_out, width: 2
  wire :xu_spr_cspr_bcfg_scan_in
  wire :xu_spr_cspr_bcfg_scan_out
  wire :xu_spr_cspr_ccfg_scan_in
  wire :xu_spr_cspr_ccfg_scan_out
  wire :xu_spr_cspr_dcfg_scan_in
  wire :xu_spr_cspr_dcfg_scan_out
  wire :threads_thread_0_xu_spr_tspr_ac_tc_machine_check
  wire :threads_thread_0_xu_spr_tspr_ccfg_sl_force
  wire :threads_thread_0_xu_spr_tspr_ccfg_sl_thold_0_b
  wire :threads_thread_0_xu_spr_tspr_dcfg_sl_force
  wire :threads_thread_0_xu_spr_tspr_dcfg_sl_thold_0_b
  wire :threads_thread_0_xu_spr_tspr_func_sl_force
  wire :threads_thread_0_xu_spr_tspr_func_sl_thold_0_b
  wire :threads_thread_0_xu_spr_tspr_func_slp_sl_force
  wire :threads_thread_0_xu_spr_tspr_func_slp_sl_thold_0_b
  wire :threads_thread_0_xu_spr_tspr_func_nsl_force
  wire :threads_thread_0_xu_spr_tspr_func_nsl_thold_0_b
  wire :threads_thread_0_xu_spr_tspr_sg_0
  wire :threads_thread_0_xu_spr_tspr_scan_in
  wire :threads_thread_0_xu_spr_tspr_scan_out
  wire :threads_thread_0_xu_spr_tspr_ccfg_scan_in
  wire :threads_thread_0_xu_spr_tspr_ccfg_scan_out
  wire :threads_thread_0_xu_spr_tspr_dcfg_scan_in
  wire :threads_thread_0_xu_spr_tspr_dcfg_scan_out
  wire :threads_thread_0_xu_spr_tspr_tspr_cspr_ex3_tspr_rt, width: 64
  wire :threads_thread_0_xu_spr_tspr_tspr_cspr_illeg_mtspr_b
  wire :threads_thread_0_xu_spr_tspr_tspr_cspr_illeg_mfspr_b
  wire :threads_thread_0_xu_spr_tspr_tspr_cspr_hypv_mtspr
  wire :threads_thread_0_xu_spr_tspr_tspr_cspr_hypv_mfspr
  wire :threads_thread_0_xu_spr_tspr_xu_iu_dbsr_ide
  wire :threads_thread_0_xu_spr_tspr_int_rest_act
  wire :threads_thread_0_xu_spr_tspr_int_rest_ifar, width: 62
  wire :threads_thread_0_xu_spr_tspr_xu_iu_external_mchk
  wire :threads_thread_0_xu_spr_tspr_xu_iu_ext_interrupt
  wire :threads_thread_0_xu_spr_tspr_xu_iu_dec_interrupt
  wire :threads_thread_0_xu_spr_tspr_xu_iu_udec_interrupt
  wire :threads_thread_0_xu_spr_tspr_xu_iu_perf_interrupt
  wire :threads_thread_0_xu_spr_tspr_xu_iu_fit_interrupt
  wire :threads_thread_0_xu_spr_tspr_xu_iu_crit_interrupt
  wire :threads_thread_0_xu_spr_tspr_xu_iu_wdog_interrupt
  wire :threads_thread_0_xu_spr_tspr_xu_iu_gwdog_interrupt
  wire :threads_thread_0_xu_spr_tspr_xu_iu_gfit_interrupt
  wire :threads_thread_0_xu_spr_tspr_xu_iu_gdec_interrupt
  wire :threads_thread_0_xu_spr_tspr_tspr_cspr_pm_wake_up
  wire :threads_thread_0_xu_spr_tspr_tspr_cspr_async_int, width: 3
  wire :threads_thread_0_xu_spr_tspr_tspr_cspr_ex2_np1_flush
  wire :threads_thread_0_xu_spr_tspr_tspr_cspr_gpir_match
  wire :threads_thread_0_xu_spr_tspr_xu_iu_iac1_en
  wire :threads_thread_0_xu_spr_tspr_xu_iu_iac2_en
  wire :threads_thread_0_xu_spr_tspr_xu_iu_iac3_en
  wire :threads_thread_0_xu_spr_tspr_xu_iu_iac4_en
  wire :threads_thread_0_xu_spr_tspr_tspr_cspr_freeze_timers
  wire :threads_thread_0_xu_spr_tspr_xu_iu_single_instr_mode
  wire :threads_thread_0_xu_spr_tspr_xu_iu_raise_iss_pri
  wire :threads_thread_0_xu_spr_tspr_xu_pc_stop_dnh_instr
  wire :threads_thread_0_xu_spr_tspr_tspr_cspr_lldet
  wire :threads_thread_0_xu_spr_tspr_tspr_cspr_llpulse
  wire :threads_thread_0_xu_spr_tspr_xu_pc_err_llbust_attempt
  wire :threads_thread_0_xu_spr_tspr_xu_pc_err_llbust_failed
  wire :threads_thread_0_xu_spr_tspr_reset_1_request
  wire :threads_thread_0_xu_spr_tspr_reset_2_request
  wire :threads_thread_0_xu_spr_tspr_reset_3_request
  wire :threads_thread_0_xu_spr_tspr_reset_wd_request
  wire :threads_thread_0_xu_spr_tspr_xu_pc_err_wdt_reset
  wire :threads_thread_0_xu_spr_tspr_xu_pc_perfmon_alert
  wire :threads_thread_0_xu_spr_tspr_tspr_epcr_icm
  wire :threads_thread_0_xu_spr_tspr_tspr_epcr_gicm
  wire :threads_thread_0_xu_spr_tspr_tspr_msr_de
  wire :threads_thread_0_xu_spr_tspr_tspr_msr_cm
  wire :threads_thread_0_xu_spr_tspr_tspr_msr_pr
  wire :threads_thread_0_xu_spr_tspr_tspr_msr_is
  wire :threads_thread_0_xu_spr_tspr_tspr_msr_gs
  wire :threads_thread_0_xu_spr_tspr_tspr_msr_ee
  wire :threads_thread_0_xu_spr_tspr_tspr_msr_ce
  wire :threads_thread_0_xu_spr_tspr_tspr_msr_me
  wire :threads_thread_0_xu_spr_tspr_tspr_msr_fe0
  wire :threads_thread_0_xu_spr_tspr_tspr_msr_fe1
  wire :threads_thread_0_xu_spr_tspr_tspr_fp_precise
  wire :threads_thread_0_xu_spr_tspr_tspr_epcr_extgs
  wire :threads_thread_0_xu_spr_tspr_cspr_xucr0_clkg_ctl
  wire :threads_thread_0_xu_spr_tspr_spr_dvc1, width: 64
  wire :threads_thread_0_xu_spr_tspr_spr_dvc2, width: 64
  wire :threads_thread_0_xu_spr_tspr_spr_dbcr0_idm
  wire :threads_thread_0_xu_spr_tspr_spr_dbcr0_icmp
  wire :threads_thread_0_xu_spr_tspr_spr_dbcr0_brt
  wire :threads_thread_0_xu_spr_tspr_spr_dbcr0_irpt
  wire :threads_thread_0_xu_spr_tspr_spr_dbcr0_trap
  wire :threads_thread_0_xu_spr_tspr_spr_dbcr0_dac1, width: 2
  wire :threads_thread_0_xu_spr_tspr_spr_dbcr0_dac2, width: 2
  wire :threads_thread_0_xu_spr_tspr_spr_dbcr0_ret
  wire :threads_thread_0_xu_spr_tspr_spr_dbcr0_dac3, width: 2
  wire :threads_thread_0_xu_spr_tspr_spr_dbcr0_dac4, width: 2
  wire :threads_thread_0_xu_spr_tspr_spr_dbcr1_iac12m
  wire :threads_thread_0_xu_spr_tspr_spr_dbcr1_iac34m
  wire :threads_thread_0_xu_spr_tspr_spr_epcr_dtlbgs
  wire :threads_thread_0_xu_spr_tspr_spr_epcr_itlbgs
  wire :threads_thread_0_xu_spr_tspr_spr_epcr_dsigs
  wire :threads_thread_0_xu_spr_tspr_spr_epcr_isigs
  wire :threads_thread_0_xu_spr_tspr_spr_epcr_duvd
  wire :threads_thread_0_xu_spr_tspr_spr_epcr_dgtmi
  wire :threads_thread_0_xu_spr_tspr_xu_mm_spr_epcr_dmiuh
  wire :threads_thread_0_xu_spr_tspr_spr_msr_ucle
  wire :threads_thread_0_xu_spr_tspr_spr_msr_spv
  wire :threads_thread_0_xu_spr_tspr_spr_msr_fp
  wire :threads_thread_0_xu_spr_tspr_spr_msr_ds
  wire :threads_thread_0_xu_spr_tspr_spr_msrp_uclep
  wire :threads_thread_0_xu_spr_tspr_tspr_debug, width: 12
  wire :xu_spr_aspr_sg_0
  wire :xu_spr_aspr_abst_scan_in
  wire :xu_spr_aspr_abst_scan_out
  wire :xu_spr_aspr_time_scan_in
  wire :xu_spr_aspr_time_scan_out
  wire :xu_spr_aspr_repr_scan_in
  wire :xu_spr_aspr_repr_scan_out
  wire :xu_debug_mux_coretrace_ctrls_in, width: 4
  wire :reset_1_request_latch_act
  wire :reset_1_request_latch_force_t
  wire :reset_1_request_latch_thold_b
  wire :reset_1_request_latch_sg
  wire :reset_1_request_latch_scin
  wire :reset_1_request_latch_scout
  wire :reset_2_request_latch_act
  wire :reset_2_request_latch_force_t
  wire :reset_2_request_latch_thold_b
  wire :reset_2_request_latch_sg
  wire :reset_2_request_latch_scin
  wire :reset_2_request_latch_scout
  wire :reset_3_request_latch_act
  wire :reset_3_request_latch_force_t
  wire :reset_3_request_latch_thold_b
  wire :reset_3_request_latch_sg
  wire :reset_3_request_latch_scin
  wire :reset_3_request_latch_scout
  wire :reset_wd_request_latch_act
  wire :reset_wd_request_latch_force_t
  wire :reset_wd_request_latch_thold_b
  wire :reset_wd_request_latch_sg
  wire :reset_wd_request_latch_scin
  wire :reset_wd_request_latch_scout
  wire :int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_force_t
  wire :int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_thold_b
  wire :int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_sg
  wire :int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_scin, width: 62
  wire :int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_scout, width: 62
  wire :int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_dout, width: 62
  wire :trace_bus_enable_latch_act
  wire :trace_bus_enable_latch_force_t
  wire :trace_bus_enable_latch_thold_b
  wire :trace_bus_enable_latch_sg
  wire :trace_bus_enable_latch_scin
  wire :trace_bus_enable_latch_scout
  wire :debug_mux_ctrls_latch_force_t
  wire :debug_mux_ctrls_latch_thold_b
  wire :debug_mux_ctrls_latch_sg
  wire :debug_mux_ctrls_latch_scin, width: 11
  wire :debug_mux_ctrls_latch_scout, width: 11
  wire :debug_data_out_latch_force_t
  wire :debug_data_out_latch_thold_b
  wire :debug_data_out_latch_sg
  wire :debug_data_out_latch_scin, width: 32
  wire :debug_data_out_latch_scout, width: 32
  wire :abist_g8t_wenb_latch_sg
  wire :abist_g8t_wenb_latch_scin
  wire :abist_g8t_wenb_latch_scout
  wire :abist_waddr_0_latch_sg
  wire :abist_waddr_0_latch_scin, width: 6
  wire :abist_waddr_0_latch_scout, width: 6
  wire :abist_di_0_latch_sg
  wire :abist_di_0_latch_scin, width: 4
  wire :abist_di_0_latch_scout, width: 4
  wire :abist_g8t1p_renb_0_latch_sg
  wire :abist_g8t1p_renb_0_latch_scin
  wire :abist_g8t1p_renb_0_latch_scout
  wire :abist_raddr_0_latch_sg
  wire :abist_raddr_0_latch_scin, width: 6
  wire :abist_raddr_0_latch_scout, width: 6
  wire :abist_wl32_comp_ena_latch_sg
  wire :abist_wl32_comp_ena_latch_scin
  wire :abist_wl32_comp_ena_latch_scout
  wire :abist_g8t_dcomp_latch_sg
  wire :abist_g8t_dcomp_latch_scin, width: 4
  wire :abist_g8t_dcomp_latch_scout, width: 4
  wire :abist_g8t_bw_1_latch_sg
  wire :abist_g8t_bw_1_latch_scin
  wire :abist_g8t_bw_1_latch_scout
  wire :abist_g8t_bw_0_latch_sg
  wire :abist_g8t_bw_0_latch_scin
  wire :abist_g8t_bw_0_latch_scout
  wire :abst_scan_in_latch_scin
  wire :abst_scan_in_latch_scout
  wire :abst_scan_out_latch_scin
  wire :abst_scan_out_latch_scout
  wire :bcfg_scan_in_latch_scin
  wire :bcfg_scan_in_latch_scout
  wire :bcfg_scan_out_latch_scin
  wire :bcfg_scan_out_latch_scout
  wire :ccfg_scan_in_latch_scin
  wire :ccfg_scan_in_latch_scout
  wire :ccfg_scan_out_latch_scin
  wire :ccfg_scan_out_latch_scout
  wire :dcfg_scan_in_latch_scin
  wire :dcfg_scan_in_latch_scout
  wire :dcfg_scan_out_latch_scin
  wire :dcfg_scan_out_latch_scout
  wire :time_scan_in_latch_scin
  wire :time_scan_in_latch_scout
  wire :time_scan_out_latch_scin
  wire :time_scan_out_latch_scout
  wire :repr_scan_in_latch_scin
  wire :repr_scan_in_latch_scout
  wire :repr_scan_out_latch_scin
  wire :repr_scan_out_latch_scout
  wire :gptr_scan_in_latch_delay_lclkr
  wire :gptr_scan_in_latch_scin
  wire :gptr_scan_in_latch_scout
  wire :gptr_scan_out_latch_delay_lclkr
  wire :gptr_scan_out_latch_scin
  wire :gptr_scan_out_latch_scout
  wire :lcbctrl_g8t_sg
  wire :lcbctrl_g8t_scan_in
  wire :lcbctrl_g8t_delay_lclkr_dc, width: 5
  wire :lcbctrl_g8t_mpw1_dc_b, width: 5
  wire :lcbctrl_g8t_scan_out
  wire :perv_1to0_reg_gen_thread_0_perv_1to0_reg_0_q
  wire :perv_1to0_reg_gen_thread_0_perv_1to0_reg_1_q
  wire :perv_1to0_reg_gen_thread_0_perv_1to0_reg_2_q
  wire :perv_1to0_reg_gen_thread_0_perv_1to0_reg_3_q
  wire :perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
  wire :perv_1to0_reg_gen_thread_0_perv_1to0_reg_5_q
  wire :perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl_thold
  wire :perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl_sg
  wire :perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl_force_t
  wire :perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl_thold_b
  wire :perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl_thold
  wire :perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl_sg
  wire :perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl_force_t
  wire :perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl_thold_b
  wire :perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_thold
  wire :perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_sg
  wire :perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_force_t
  wire :perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_thold_b
  wire :perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_thold
  wire :perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_sg
  wire :perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_force_t
  wire :perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_thold_b
  wire :perv_1to0_reg_gen_thread_1_perv_1to0_reg_0_q
  wire :perv_1to0_reg_gen_thread_1_perv_1to0_reg_1_q
  wire :perv_1to0_reg_gen_thread_1_perv_1to0_reg_2_q
  wire :perv_1to0_reg_gen_thread_1_perv_1to0_reg_3_q
  wire :perv_1to0_reg_gen_thread_1_perv_1to0_reg_4_q
  wire :perv_1to0_reg_gen_thread_1_perv_1to0_reg_5_q
  wire :perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl_thold
  wire :perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl_sg
  wire :perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl_force_t
  wire :perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl_thold_b
  wire :perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl_thold
  wire :perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl_sg
  wire :perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl_force_t
  wire :perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl_thold_b
  wire :perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl_thold
  wire :perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl_sg
  wire :perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl_force_t
  wire :perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl_thold_b
  wire :perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl_thold
  wire :perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl_sg
  wire :perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl_force_t
  wire :perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl_thold_b
  wire :perv_lcbor_cfg_slp_sl_sg
  wire :perv_lcbor_func_slp_nsl_sg
  wire :perv_lcbor_abst_sl_sg
  wire :func_scan_rpwr_out_0_0
  wire :func_scan_rpwr_out_1_1
  wire :sov_0_0

  instance :xu_spr_cspr, XuSprCspr
  port :clk => [:xu_spr_cspr, :clk]
  port :rst => [:xu_spr_cspr, :rst]
  port :an_ac_reservation_vld => [:xu_spr_cspr, :an_ac_reservation_vld]
  port :an_ac_tb_update_enable => [:xu_spr_cspr, :an_ac_tb_update_enable]
  port :an_ac_tb_update_pulse => [:xu_spr_cspr, :an_ac_tb_update_pulse]
  port :an_ac_sleep_en => [:xu_spr_cspr, :an_ac_sleep_en]
  port :an_ac_coreid => [:xu_spr_cspr, :an_ac_coreid]
  port :an_ac_chipid_dc => [:xu_spr_cspr, :an_ac_chipid_dc]
  port :spr_pvr_version_dc => [:xu_spr_cspr, :spr_pvr_version_dc]
  port :spr_pvr_revision_dc => [:xu_spr_cspr, :spr_pvr_revision_dc]
  port :spr_pvr_revision_minor_dc => [:xu_spr_cspr, :spr_pvr_revision_minor_dc]
  port :pc_xu_instr_trace_mode => [:xu_spr_cspr, :pc_xu_instr_trace_mode]
  port :pc_xu_instr_trace_tid => [:xu_spr_cspr, :pc_xu_instr_trace_tid]
  port [:xu_spr_cspr, :instr_trace_mode] => :instr_trace_mode
  port :d_mode_dc => [:xu_spr_cspr, :d_mode_dc]
  port :delay_lclkr_dc => [:xu_spr_cspr, :delay_lclkr_dc]
  port :mpw1_dc_b => [:xu_spr_cspr, :mpw1_dc_b]
  port :mpw2_dc_b => [:xu_spr_cspr, :mpw2_dc_b]
  port :bcfg_sl_force => [:xu_spr_cspr, :bcfg_sl_force]
  port :bcfg_sl_thold_0_b => [:xu_spr_cspr, :bcfg_sl_thold_0_b]
  port :bcfg_slp_sl_force => [:xu_spr_cspr, :bcfg_slp_sl_force]
  port :bcfg_slp_sl_thold_0_b => [:xu_spr_cspr, :bcfg_slp_sl_thold_0_b]
  port :xu_spr_cspr_ccfg_sl_force => [:xu_spr_cspr, :ccfg_sl_force]
  port :xu_spr_cspr_ccfg_sl_thold_0_b => [:xu_spr_cspr, :ccfg_sl_thold_0_b]
  port :ccfg_slp_sl_force => [:xu_spr_cspr, :ccfg_slp_sl_force]
  port :ccfg_slp_sl_thold_0_b => [:xu_spr_cspr, :ccfg_slp_sl_thold_0_b]
  port :xu_spr_cspr_dcfg_sl_force => [:xu_spr_cspr, :dcfg_sl_force]
  port :xu_spr_cspr_dcfg_sl_thold_0_b => [:xu_spr_cspr, :dcfg_sl_thold_0_b]
  port :xu_spr_cspr_func_sl_force => [:xu_spr_cspr, :func_sl_force]
  port :xu_spr_cspr_func_sl_thold_0_b => [:xu_spr_cspr, :func_sl_thold_0_b]
  port :xu_spr_cspr_func_slp_sl_force => [:xu_spr_cspr, :func_slp_sl_force]
  port :xu_spr_cspr_func_slp_sl_thold_0_b => [:xu_spr_cspr, :func_slp_sl_thold_0_b]
  port :xu_spr_cspr_func_nsl_force => [:xu_spr_cspr, :func_nsl_force]
  port :xu_spr_cspr_func_nsl_thold_0_b => [:xu_spr_cspr, :func_nsl_thold_0_b]
  port :xu_spr_cspr_sg_0 => [:xu_spr_cspr, :sg_0]
  port :xu_spr_cspr_scan_in => [:xu_spr_cspr, :scan_in]
  port [:xu_spr_cspr, :scan_out] => :xu_spr_cspr_scan_out
  port :xu_spr_cspr_bcfg_scan_in => [:xu_spr_cspr, :bcfg_scan_in]
  port [:xu_spr_cspr, :bcfg_scan_out] => :xu_spr_cspr_bcfg_scan_out
  port :xu_spr_cspr_ccfg_scan_in => [:xu_spr_cspr, :ccfg_scan_in]
  port [:xu_spr_cspr, :ccfg_scan_out] => :xu_spr_cspr_ccfg_scan_out
  port :xu_spr_cspr_dcfg_scan_in => [:xu_spr_cspr, :dcfg_scan_in]
  port [:xu_spr_cspr, :dcfg_scan_out] => :xu_spr_cspr_dcfg_scan_out
  port [:xu_spr_cspr, :cspr_tspr_rf1_act] => :cspr_tspr_rf1_act
  port :rv_xu_vld => [:xu_spr_cspr, :rv_xu_vld]
  port :rv_xu_ex0_ord => [:xu_spr_cspr, :rv_xu_ex0_ord]
  port :rv_xu_ex0_instr => [:xu_spr_cspr, :rv_xu_ex0_instr]
  port :rv_xu_ex0_ifar => [:xu_spr_cspr, :rv_xu_ex0_ifar]
  port [:xu_spr_cspr, :ex2_ifar] => :ex2_ifar
  port [:xu_spr_cspr, :spr_xu_ord_read_done] => :spr_xu_ord_read_done
  port [:xu_spr_cspr, :spr_xu_ord_write_done] => :spr_xu_ord_write_done
  port :xu_spr_ord_ready => [:xu_spr_cspr, :xu_spr_ord_ready]
  port :flush => [:xu_spr_cspr, :flush]
  port :tspr_cspr_ex3_tspr_rt => [:xu_spr_cspr, :tspr_cspr_ex3_tspr_rt]
  port [:xu_spr_cspr, :spr_xu_ex4_rd_data] => :spr_xu_ex4_rd_data
  port :xu_spr_ex2_rs1 => [:xu_spr_cspr, :xu_spr_ex2_rs1]
  port [:xu_spr_cspr, :cspr_tspr_ex3_spr_we] => :cspr_tspr_ex3_spr_we
  port [:xu_spr_cspr, :ex3_spr_wd_out] => :ex3_spr_wd
  port [:xu_spr_cspr, :cspr_tspr_ex2_tid] => :cspr_tspr_ex2_tid
  port [:xu_spr_cspr, :cspr_tspr_ex1_instr] => :cspr_tspr_ex1_instr
  port [:xu_spr_cspr, :cspr_tspr_dec_dbg_dis] => :cspr_tspr_dec_dbg_dis
  port :tspr_cspr_illeg_mtspr_b => [:xu_spr_cspr, :tspr_cspr_illeg_mtspr_b]
  port :tspr_cspr_illeg_mfspr_b => [:xu_spr_cspr, :tspr_cspr_illeg_mfspr_b]
  port :tspr_cspr_hypv_mtspr => [:xu_spr_cspr, :tspr_cspr_hypv_mtspr]
  port :tspr_cspr_hypv_mfspr => [:xu_spr_cspr, :tspr_cspr_hypv_mfspr]
  port [:xu_spr_cspr, :cspr_aspr_ex3_we] => :cspr_aspr_ex3_we
  port [:xu_spr_cspr, :cspr_aspr_ex3_waddr] => :cspr_aspr_ex3_waddr
  port [:xu_spr_cspr, :cspr_aspr_ex1_re] => :cspr_aspr_ex1_re
  port [:xu_spr_cspr, :cspr_aspr_ex1_raddr] => :cspr_aspr_ex1_raddr
  port :aspr_cspr_ex2_rdata => [:xu_spr_cspr, :aspr_cspr_ex2_rdata]
  port [:xu_spr_cspr, :xu_slowspr_val_out] => :xu_slowspr_val_out
  port [:xu_spr_cspr, :xu_slowspr_rw_out] => :xu_slowspr_rw_out
  port [:xu_spr_cspr, :xu_slowspr_etid_out] => :xu_slowspr_etid_out
  port [:xu_spr_cspr, :xu_slowspr_addr_out] => :xu_slowspr_addr_out
  port [:xu_spr_cspr, :xu_slowspr_data_out] => :xu_slowspr_data_out
  port [:xu_spr_cspr, :ac_an_dcr_act] => :ac_an_dcr_act
  port [:xu_spr_cspr, :ac_an_dcr_val] => :ac_an_dcr_val
  port [:xu_spr_cspr, :ac_an_dcr_read] => :ac_an_dcr_read
  port [:xu_spr_cspr, :ac_an_dcr_user] => :ac_an_dcr_user
  port [:xu_spr_cspr, :ac_an_dcr_etid] => :ac_an_dcr_etid
  port [:xu_spr_cspr, :ac_an_dcr_addr] => :ac_an_dcr_addr
  port [:xu_spr_cspr, :ac_an_dcr_data] => :ac_an_dcr_data
  port [:xu_spr_cspr, :spr_dec_ex4_spr_hypv] => :spr_dec_ex4_spr_hypv
  port [:xu_spr_cspr, :spr_dec_ex4_spr_illeg] => :spr_dec_ex4_spr_illeg
  port [:xu_spr_cspr, :spr_dec_ex4_spr_priv] => :spr_dec_ex4_spr_priv
  port [:xu_spr_cspr, :spr_dec_ex4_np1_flush] => :spr_dec_ex4_np1_flush
  port [:xu_spr_cspr, :cspr_tspr_timebase_taps] => :cspr_tspr_timebase_taps
  port [:xu_spr_cspr, :timer_update] => :timer_update
  port :pc_xu_pm_hold_thread => [:xu_spr_cspr, :pc_xu_pm_hold_thread]
  port :iu_xu_stop => [:xu_spr_cspr, :iu_xu_stop]
  port [:xu_spr_cspr, :xu_iu_run_thread] => :xu_iu_run_thread
  port [:xu_spr_cspr, :xu_pc_spr_ccr0_we] => :xu_pc_spr_ccr0_we
  port [:xu_spr_cspr, :xu_pc_spr_ccr0_pme] => :xu_pc_spr_ccr0_pme
  port :iu_xu_quiesce => [:xu_spr_cspr, :iu_xu_quiesce]
  port :iu_xu_icache_quiesce => [:xu_spr_cspr, :iu_xu_icache_quiesce]
  port :lq_xu_quiesce => [:xu_spr_cspr, :lq_xu_quiesce]
  port :mm_xu_quiesce => [:xu_spr_cspr, :mm_xu_quiesce]
  port :bx_xu_quiesce => [:xu_spr_cspr, :bx_xu_quiesce]
  port [:xu_spr_cspr, :xu_pc_running] => :xu_pc_running
  port :pc_xu_extirpts_dis_on_stop => [:xu_spr_cspr, :pc_xu_extirpts_dis_on_stop]
  port :pc_xu_timebase_dis_on_stop => [:xu_spr_cspr, :pc_xu_timebase_dis_on_stop]
  port :pc_xu_decrem_dis_on_stop => [:xu_spr_cspr, :pc_xu_decrem_dis_on_stop]
  port :pc_xu_event_count_mode => [:xu_spr_cspr, :pc_xu_event_count_mode]
  port :pc_xu_event_bus_enable => [:xu_spr_cspr, :pc_xu_event_bus_enable]
  port :xu_event_bus_in => [:xu_spr_cspr, :xu_event_bus_in]
  port [:xu_spr_cspr, :xu_event_bus_out] => :xu_event_bus_out
  port :div_spr_running => [:xu_spr_cspr, :div_spr_running]
  port :mul_spr_running => [:xu_spr_cspr, :mul_spr_running]
  port :pc_xu_ram_active => [:xu_spr_cspr, :pc_xu_ram_active]
  port :pc_xu_msrovride_enab => [:xu_spr_cspr, :pc_xu_msrovride_enab]
  port [:xu_spr_cspr, :cspr_tspr_msrovride_en] => :cspr_tspr_msrovride_en
  port [:xu_spr_cspr, :cspr_tspr_ram_active] => :cspr_tspr_ram_active
  port [:xu_spr_cspr, :cspr_tspr_llen] => :cspr_tspr_llen
  port [:xu_spr_cspr, :cspr_tspr_llpri] => :cspr_tspr_llpri
  port :tspr_cspr_lldet => [:xu_spr_cspr, :tspr_cspr_lldet]
  port :tspr_cspr_llpulse => [:xu_spr_cspr, :tspr_cspr_llpulse]
  port :pc_xu_reset_wd_complete => [:xu_spr_cspr, :pc_xu_reset_wd_complete]
  port :pc_xu_reset_3_complete => [:xu_spr_cspr, :pc_xu_reset_3_complete]
  port :pc_xu_reset_2_complete => [:xu_spr_cspr, :pc_xu_reset_2_complete]
  port :pc_xu_reset_1_complete => [:xu_spr_cspr, :pc_xu_reset_1_complete]
  port [:xu_spr_cspr, :reset_wd_complete] => :reset_wd_complete
  port [:xu_spr_cspr, :reset_3_complete] => :reset_3_complete
  port [:xu_spr_cspr, :reset_2_complete] => :reset_2_complete
  port [:xu_spr_cspr, :reset_1_complete] => :reset_1_complete
  port [:xu_spr_cspr, :cspr_tspr_crit_mask] => :cspr_tspr_crit_mask
  port [:xu_spr_cspr, :cspr_tspr_ext_mask] => :cspr_tspr_ext_mask
  port [:xu_spr_cspr, :cspr_tspr_dec_mask] => :cspr_tspr_dec_mask
  port [:xu_spr_cspr, :cspr_tspr_fit_mask] => :cspr_tspr_fit_mask
  port [:xu_spr_cspr, :cspr_tspr_wdog_mask] => :cspr_tspr_wdog_mask
  port [:xu_spr_cspr, :cspr_tspr_udec_mask] => :cspr_tspr_udec_mask
  port [:xu_spr_cspr, :cspr_tspr_perf_mask] => :cspr_tspr_perf_mask
  port [:xu_spr_cspr, :cspr_tspr_sleep_mask] => :cspr_tspr_sleep_mask
  port :tspr_cspr_pm_wake_up => [:xu_spr_cspr, :tspr_cspr_pm_wake_up]
  port [:xu_spr_cspr, :xu_iu_dbell_interrupt] => :xu_iu_dbell_interrupt
  port [:xu_spr_cspr, :xu_iu_cdbell_interrupt] => :xu_iu_cdbell_interrupt
  port [:xu_spr_cspr, :xu_iu_gdbell_interrupt] => :xu_iu_gdbell_interrupt
  port [:xu_spr_cspr, :xu_iu_gcdbell_interrupt] => :xu_iu_gcdbell_interrupt
  port [:xu_spr_cspr, :xu_iu_gmcdbell_interrupt] => :xu_iu_gmcdbell_interrupt
  port :iu_xu_dbell_taken => [:xu_spr_cspr, :iu_xu_dbell_taken]
  port :iu_xu_cdbell_taken => [:xu_spr_cspr, :iu_xu_cdbell_taken]
  port :iu_xu_gdbell_taken => [:xu_spr_cspr, :iu_xu_gdbell_taken]
  port :iu_xu_gcdbell_taken => [:xu_spr_cspr, :iu_xu_gcdbell_taken]
  port :iu_xu_gmcdbell_taken => [:xu_spr_cspr, :iu_xu_gmcdbell_taken]
  port :lq_xu_dbell_val => [:xu_spr_cspr, :lq_xu_dbell_val]
  port :lq_xu_dbell_type => [:xu_spr_cspr, :lq_xu_dbell_type]
  port :lq_xu_dbell_brdcast => [:xu_spr_cspr, :lq_xu_dbell_brdcast]
  port :lq_xu_dbell_lpid_match => [:xu_spr_cspr, :lq_xu_dbell_lpid_match]
  port :lq_xu_dbell_pirtag => [:xu_spr_cspr, :lq_xu_dbell_pirtag]
  port [:xu_spr_cspr, :cspr_tspr_dbell_pirtag] => :cspr_tspr_dbell_pirtag
  port :tspr_cspr_gpir_match => [:xu_spr_cspr, :tspr_cspr_gpir_match]
  port [:xu_spr_cspr, :xu_pc_err_sprg_ecc] => :xu_pc_err_sprg_ecc
  port [:xu_spr_cspr, :xu_pc_err_sprg_ue] => :xu_pc_err_sprg_ue
  port :pc_xu_inj_sprg_ecc => [:xu_spr_cspr, :pc_xu_inj_sprg_ecc]
  port :tspr_cspr_freeze_timers => [:xu_spr_cspr, :tspr_cspr_freeze_timers]
  port :tspr_cspr_async_int => [:xu_spr_cspr, :tspr_cspr_async_int]
  port :tspr_cspr_ex2_np1_flush => [:xu_spr_cspr, :tspr_cspr_ex2_np1_flush]
  port [:xu_spr_cspr, :xu_iu_msrovride_enab] => :xu_iu_msrovride_enab
  port :lq_xu_spr_xucr0_cslc_xuop => [:xu_spr_cspr, :lq_xu_spr_xucr0_cslc_xuop]
  port :lq_xu_spr_xucr0_cslc_binv => [:xu_spr_cspr, :lq_xu_spr_xucr0_cslc_binv]
  port :lq_xu_spr_xucr0_clo => [:xu_spr_cspr, :lq_xu_spr_xucr0_clo]
  port :lq_xu_spr_xucr0_cul => [:xu_spr_cspr, :lq_xu_spr_xucr0_cul]
  port [:xu_spr_cspr, :cspr_ccr2_en_pc] => :cspr_ccr2_en_pc
  port [:xu_spr_cspr, :cspr_ccr4_en_dnh] => :cspr_ccr4_en_dnh
  port :tspr_msr_ee => [:xu_spr_cspr, :tspr_msr_ee]
  port :tspr_msr_ce => [:xu_spr_cspr, :tspr_msr_ce]
  port :tspr_msr_me => [:xu_spr_cspr, :tspr_msr_me]
  port :tspr_msr_gs => [:xu_spr_cspr, :tspr_msr_gs]
  port :tspr_msr_pr => [:xu_spr_cspr, :tspr_msr_pr]
  port [:xu_spr_cspr, :cspr_xucr0_clkg_ctl] => :cspr_xucr0_clkg_ctl
  port [:xu_spr_cspr, :xu_lsu_spr_xucr0_clfc] => :xu_lsu_spr_xucr0_clfc
  port [:xu_spr_cspr, :spr_xesr1] => :spr_xesr1
  port [:xu_spr_cspr, :spr_xesr2] => :spr_xesr2
  port [:xu_spr_cspr, :perf_event_en] => :perf_event_en
  port [:xu_spr_cspr, :spr_ccr2_en_dcr] => :spr_ccr2_en_dcr
  port [:xu_spr_cspr, :spr_ccr2_en_trace] => :spr_ccr2_en_trace
  port [:xu_spr_cspr, :spr_ccr2_ifratsc] => :spr_ccr2_ifratsc
  port [:xu_spr_cspr, :spr_ccr2_ifrat] => :spr_ccr2_ifrat
  port [:xu_spr_cspr, :spr_ccr2_dfratsc] => :spr_ccr2_dfratsc
  port [:xu_spr_cspr, :spr_ccr2_dfrat] => :spr_ccr2_dfrat
  port [:xu_spr_cspr, :spr_ccr2_ucode_dis] => :spr_ccr2_ucode_dis
  port [:xu_spr_cspr, :spr_ccr2_ap] => :spr_ccr2_ap
  port [:xu_spr_cspr, :spr_ccr2_en_attn] => :spr_ccr2_en_attn
  port [:xu_spr_cspr, :spr_ccr2_en_ditc] => :spr_ccr2_en_ditc
  port [:xu_spr_cspr, :spr_ccr2_en_icswx] => :spr_ccr2_en_icswx
  port [:xu_spr_cspr, :spr_ccr2_notlb] => :spr_ccr2_notlb
  port [:xu_spr_cspr, :spr_xucr0_trace_um] => :spr_xucr0_trace_um
  port [:xu_spr_cspr, :xu_lsu_spr_xucr0_mbar_ack] => :xu_lsu_spr_xucr0_mbar_ack
  port [:xu_spr_cspr, :xu_lsu_spr_xucr0_tlbsync] => :xu_lsu_spr_xucr0_tlbsync
  port [:xu_spr_cspr, :spr_xucr0_cls] => :spr_xucr0_cls
  port [:xu_spr_cspr, :xu_lsu_spr_xucr0_aflsta] => :xu_lsu_spr_xucr0_aflsta
  port [:xu_spr_cspr, :spr_xucr0_mddp] => :spr_xucr0_mddp
  port [:xu_spr_cspr, :xu_lsu_spr_xucr0_cred] => :xu_lsu_spr_xucr0_cred
  port [:xu_spr_cspr, :xu_lsu_spr_xucr0_rel] => :xu_lsu_spr_xucr0_rel
  port [:xu_spr_cspr, :spr_xucr0_mdcp] => :spr_xucr0_mdcp
  port [:xu_spr_cspr, :xu_lsu_spr_xucr0_flsta] => :xu_lsu_spr_xucr0_flsta
  port [:xu_spr_cspr, :xu_lsu_spr_xucr0_l2siw] => :xu_lsu_spr_xucr0_l2siw
  port [:xu_spr_cspr, :xu_lsu_spr_xucr0_flh2l2] => :xu_lsu_spr_xucr0_flh2l2
  port [:xu_spr_cspr, :xu_lsu_spr_xucr0_dcdis] => :xu_lsu_spr_xucr0_dcdis
  port [:xu_spr_cspr, :xu_lsu_spr_xucr0_wlk] => :xu_lsu_spr_xucr0_wlk
  port [:xu_spr_cspr, :spr_xucr4_mmu_mchk] => :spr_xucr4_mmu_mchk
  port [:xu_spr_cspr, :spr_xucr4_mddmh] => :spr_xucr4_mddmh
  port [:xu_spr_cspr, :cspr_debug0] => :cspr_debug0
  port [:xu_spr_cspr, :cspr_debug1] => :cspr_debug1
  port :vdd => [:xu_spr_cspr, :vdd]
  port :gnd => [:xu_spr_cspr, :gnd]

  instance :threads_thread_0_xu_spr_tspr, XuSprTspr
  port :clk => [:threads_thread_0_xu_spr_tspr, :clk]
  port :rst => [:threads_thread_0_xu_spr_tspr, :rst]
  port :an_ac_ext_interrupt => [:threads_thread_0_xu_spr_tspr, :an_ac_ext_interrupt]
  port :an_ac_crit_interrupt => [:threads_thread_0_xu_spr_tspr, :an_ac_crit_interrupt]
  port :an_ac_perf_interrupt => [:threads_thread_0_xu_spr_tspr, :an_ac_perf_interrupt]
  port :an_ac_hang_pulse => [:threads_thread_0_xu_spr_tspr, :an_ac_hang_pulse]
  port [:threads_thread_0_xu_spr_tspr, :ac_tc_machine_check] => :threads_thread_0_xu_spr_tspr_ac_tc_machine_check
  port :an_ac_external_mchk => [:threads_thread_0_xu_spr_tspr, :an_ac_external_mchk]
  port :instr_trace_mode => [:threads_thread_0_xu_spr_tspr, :instr_trace_mode]
  port :d_mode_dc => [:threads_thread_0_xu_spr_tspr, :d_mode_dc]
  port :delay_lclkr_dc => [:threads_thread_0_xu_spr_tspr, :delay_lclkr_dc]
  port :mpw1_dc_b => [:threads_thread_0_xu_spr_tspr, :mpw1_dc_b]
  port :mpw2_dc_b => [:threads_thread_0_xu_spr_tspr, :mpw2_dc_b]
  port :threads_thread_0_xu_spr_tspr_ccfg_sl_force => [:threads_thread_0_xu_spr_tspr, :ccfg_sl_force]
  port :threads_thread_0_xu_spr_tspr_ccfg_sl_thold_0_b => [:threads_thread_0_xu_spr_tspr, :ccfg_sl_thold_0_b]
  port :threads_thread_0_xu_spr_tspr_dcfg_sl_force => [:threads_thread_0_xu_spr_tspr, :dcfg_sl_force]
  port :threads_thread_0_xu_spr_tspr_dcfg_sl_thold_0_b => [:threads_thread_0_xu_spr_tspr, :dcfg_sl_thold_0_b]
  port :threads_thread_0_xu_spr_tspr_func_sl_force => [:threads_thread_0_xu_spr_tspr, :func_sl_force]
  port :threads_thread_0_xu_spr_tspr_func_sl_thold_0_b => [:threads_thread_0_xu_spr_tspr, :func_sl_thold_0_b]
  port :threads_thread_0_xu_spr_tspr_func_slp_sl_force => [:threads_thread_0_xu_spr_tspr, :func_slp_sl_force]
  port :threads_thread_0_xu_spr_tspr_func_slp_sl_thold_0_b => [:threads_thread_0_xu_spr_tspr, :func_slp_sl_thold_0_b]
  port :threads_thread_0_xu_spr_tspr_func_nsl_force => [:threads_thread_0_xu_spr_tspr, :func_nsl_force]
  port :threads_thread_0_xu_spr_tspr_func_nsl_thold_0_b => [:threads_thread_0_xu_spr_tspr, :func_nsl_thold_0_b]
  port :threads_thread_0_xu_spr_tspr_sg_0 => [:threads_thread_0_xu_spr_tspr, :sg_0]
  port :threads_thread_0_xu_spr_tspr_scan_in => [:threads_thread_0_xu_spr_tspr, :scan_in]
  port [:threads_thread_0_xu_spr_tspr, :scan_out] => :threads_thread_0_xu_spr_tspr_scan_out
  port :threads_thread_0_xu_spr_tspr_ccfg_scan_in => [:threads_thread_0_xu_spr_tspr, :ccfg_scan_in]
  port [:threads_thread_0_xu_spr_tspr, :ccfg_scan_out] => :threads_thread_0_xu_spr_tspr_ccfg_scan_out
  port :threads_thread_0_xu_spr_tspr_dcfg_scan_in => [:threads_thread_0_xu_spr_tspr, :dcfg_scan_in]
  port [:threads_thread_0_xu_spr_tspr, :dcfg_scan_out] => :threads_thread_0_xu_spr_tspr_dcfg_scan_out
  port :cspr_tspr_rf1_act => [:threads_thread_0_xu_spr_tspr, :cspr_tspr_rf1_act]
  port :cspr_tspr_ex1_instr => [:threads_thread_0_xu_spr_tspr, :cspr_tspr_ex1_instr]
  port :cspr_tspr_ex2_tid => [:threads_thread_0_xu_spr_tspr, :cspr_tspr_ex2_tid]
  port [:threads_thread_0_xu_spr_tspr, :tspr_cspr_ex3_tspr_rt] => :threads_thread_0_xu_spr_tspr_tspr_cspr_ex3_tspr_rt
  port :ex2_spr_wd => [:threads_thread_0_xu_spr_tspr, :ex2_spr_wd]
  port :cspr_tspr_ex3_spr_we => [:threads_thread_0_xu_spr_tspr, :ex3_spr_we]
  port :cspr_tspr_dec_dbg_dis => [:threads_thread_0_xu_spr_tspr, :cspr_tspr_dec_dbg_dis]
  port [:threads_thread_0_xu_spr_tspr, :tspr_cspr_illeg_mtspr_b] => :threads_thread_0_xu_spr_tspr_tspr_cspr_illeg_mtspr_b
  port [:threads_thread_0_xu_spr_tspr, :tspr_cspr_illeg_mfspr_b] => :threads_thread_0_xu_spr_tspr_tspr_cspr_illeg_mfspr_b
  port [:threads_thread_0_xu_spr_tspr, :tspr_cspr_hypv_mtspr] => :threads_thread_0_xu_spr_tspr_tspr_cspr_hypv_mtspr
  port [:threads_thread_0_xu_spr_tspr, :tspr_cspr_hypv_mfspr] => :threads_thread_0_xu_spr_tspr_tspr_cspr_hypv_mfspr
  port :iu_xu_rfi => [:threads_thread_0_xu_spr_tspr, :iu_xu_rfi]
  port :iu_xu_rfgi => [:threads_thread_0_xu_spr_tspr, :iu_xu_rfgi]
  port :iu_xu_rfci => [:threads_thread_0_xu_spr_tspr, :iu_xu_rfci]
  port :iu_xu_rfmci => [:threads_thread_0_xu_spr_tspr, :iu_xu_rfmci]
  port :iu_xu_act => [:threads_thread_0_xu_spr_tspr, :iu_xu_act]
  port :iu_xu_int => [:threads_thread_0_xu_spr_tspr, :iu_xu_int]
  port :iu_xu_gint => [:threads_thread_0_xu_spr_tspr, :iu_xu_gint]
  port :iu_xu_cint => [:threads_thread_0_xu_spr_tspr, :iu_xu_cint]
  port :iu_xu_mcint => [:threads_thread_0_xu_spr_tspr, :iu_xu_mcint]
  port :iu_xu_nia => [:threads_thread_0_xu_spr_tspr, :iu_xu_nia]
  port :iu_xu_esr => [:threads_thread_0_xu_spr_tspr, :iu_xu_esr]
  port :iu_xu_mcsr => [:threads_thread_0_xu_spr_tspr, :iu_xu_mcsr]
  port :iu_xu_dbsr => [:threads_thread_0_xu_spr_tspr, :iu_xu_dbsr]
  port :iu_xu_dear => [:threads_thread_0_xu_spr_tspr, :iu_xu_dear]
  port :iu_xu_dear_update => [:threads_thread_0_xu_spr_tspr, :iu_xu_dear_update]
  port :iu_xu_dbsr_update => [:threads_thread_0_xu_spr_tspr, :iu_xu_dbsr_update]
  port :iu_xu_esr_update => [:threads_thread_0_xu_spr_tspr, :iu_xu_esr_update]
  port :iu_xu_force_gsrr => [:threads_thread_0_xu_spr_tspr, :iu_xu_force_gsrr]
  port :iu_xu_dbsr_ude => [:threads_thread_0_xu_spr_tspr, :iu_xu_dbsr_ude]
  port :iu_xu_dbsr_ide => [:threads_thread_0_xu_spr_tspr, :iu_xu_dbsr_ide]
  port [:threads_thread_0_xu_spr_tspr, :xu_iu_dbsr_ide] => :threads_thread_0_xu_spr_tspr_xu_iu_dbsr_ide
  port [:threads_thread_0_xu_spr_tspr, :int_rest_act] => :threads_thread_0_xu_spr_tspr_int_rest_act
  port [:threads_thread_0_xu_spr_tspr, :int_rest_ifar] => :threads_thread_0_xu_spr_tspr_int_rest_ifar
  port :ex2_ifar => [:threads_thread_0_xu_spr_tspr, :ex2_ifar]
  port [:threads_thread_0_xu_spr_tspr, :xu_iu_external_mchk] => :threads_thread_0_xu_spr_tspr_xu_iu_external_mchk
  port [:threads_thread_0_xu_spr_tspr, :xu_iu_ext_interrupt] => :threads_thread_0_xu_spr_tspr_xu_iu_ext_interrupt
  port [:threads_thread_0_xu_spr_tspr, :xu_iu_dec_interrupt] => :threads_thread_0_xu_spr_tspr_xu_iu_dec_interrupt
  port [:threads_thread_0_xu_spr_tspr, :xu_iu_udec_interrupt] => :threads_thread_0_xu_spr_tspr_xu_iu_udec_interrupt
  port [:threads_thread_0_xu_spr_tspr, :xu_iu_perf_interrupt] => :threads_thread_0_xu_spr_tspr_xu_iu_perf_interrupt
  port [:threads_thread_0_xu_spr_tspr, :xu_iu_fit_interrupt] => :threads_thread_0_xu_spr_tspr_xu_iu_fit_interrupt
  port [:threads_thread_0_xu_spr_tspr, :xu_iu_crit_interrupt] => :threads_thread_0_xu_spr_tspr_xu_iu_crit_interrupt
  port [:threads_thread_0_xu_spr_tspr, :xu_iu_wdog_interrupt] => :threads_thread_0_xu_spr_tspr_xu_iu_wdog_interrupt
  port [:threads_thread_0_xu_spr_tspr, :xu_iu_gwdog_interrupt] => :threads_thread_0_xu_spr_tspr_xu_iu_gwdog_interrupt
  port [:threads_thread_0_xu_spr_tspr, :xu_iu_gfit_interrupt] => :threads_thread_0_xu_spr_tspr_xu_iu_gfit_interrupt
  port [:threads_thread_0_xu_spr_tspr, :xu_iu_gdec_interrupt] => :threads_thread_0_xu_spr_tspr_xu_iu_gdec_interrupt
  port :cspr_tspr_sleep_mask => [:threads_thread_0_xu_spr_tspr, :cspr_tspr_sleep_mask]
  port :cspr_tspr_crit_mask => [:threads_thread_0_xu_spr_tspr, :cspr_tspr_crit_mask]
  port :cspr_tspr_wdog_mask => [:threads_thread_0_xu_spr_tspr, :cspr_tspr_wdog_mask]
  port :cspr_tspr_dec_mask => [:threads_thread_0_xu_spr_tspr, :cspr_tspr_dec_mask]
  port :cspr_tspr_udec_mask => [:threads_thread_0_xu_spr_tspr, :cspr_tspr_udec_mask]
  port :cspr_tspr_perf_mask => [:threads_thread_0_xu_spr_tspr, :cspr_tspr_perf_mask]
  port :cspr_tspr_fit_mask => [:threads_thread_0_xu_spr_tspr, :cspr_tspr_fit_mask]
  port :cspr_tspr_ext_mask => [:threads_thread_0_xu_spr_tspr, :cspr_tspr_ext_mask]
  port [:threads_thread_0_xu_spr_tspr, :tspr_cspr_pm_wake_up] => :threads_thread_0_xu_spr_tspr_tspr_cspr_pm_wake_up
  port [:threads_thread_0_xu_spr_tspr, :tspr_cspr_async_int] => :threads_thread_0_xu_spr_tspr_tspr_cspr_async_int
  port [:threads_thread_0_xu_spr_tspr, :tspr_cspr_ex2_np1_flush] => :threads_thread_0_xu_spr_tspr_tspr_cspr_ex2_np1_flush
  port :cspr_tspr_dbell_pirtag => [:threads_thread_0_xu_spr_tspr, :cspr_tspr_dbell_pirtag]
  port [:threads_thread_0_xu_spr_tspr, :tspr_cspr_gpir_match] => :threads_thread_0_xu_spr_tspr_tspr_cspr_gpir_match
  port :cspr_tspr_timebase_taps => [:threads_thread_0_xu_spr_tspr, :cspr_tspr_timebase_taps]
  port :timer_update => [:threads_thread_0_xu_spr_tspr, :timer_update]
  port [:threads_thread_0_xu_spr_tspr, :xu_iu_iac1_en] => :threads_thread_0_xu_spr_tspr_xu_iu_iac1_en
  port [:threads_thread_0_xu_spr_tspr, :xu_iu_iac2_en] => :threads_thread_0_xu_spr_tspr_xu_iu_iac2_en
  port [:threads_thread_0_xu_spr_tspr, :xu_iu_iac3_en] => :threads_thread_0_xu_spr_tspr_xu_iu_iac3_en
  port [:threads_thread_0_xu_spr_tspr, :xu_iu_iac4_en] => :threads_thread_0_xu_spr_tspr_xu_iu_iac4_en
  port [:threads_thread_0_xu_spr_tspr, :tspr_cspr_freeze_timers] => :threads_thread_0_xu_spr_tspr_tspr_cspr_freeze_timers
  port [:threads_thread_0_xu_spr_tspr, :xu_iu_single_instr_mode] => :threads_thread_0_xu_spr_tspr_xu_iu_single_instr_mode
  port [:threads_thread_0_xu_spr_tspr, :xu_iu_raise_iss_pri] => :threads_thread_0_xu_spr_tspr_xu_iu_raise_iss_pri
  port [:threads_thread_0_xu_spr_tspr, :xu_pc_stop_dnh_instr] => :threads_thread_0_xu_spr_tspr_xu_pc_stop_dnh_instr
  port :iu_xu_instr_cpl => [:threads_thread_0_xu_spr_tspr, :iu_xu_instr_cpl]
  port :cspr_tspr_llen => [:threads_thread_0_xu_spr_tspr, :cspr_tspr_llen]
  port :cspr_tspr_llpri => [:threads_thread_0_xu_spr_tspr, :cspr_tspr_llpri]
  port [:threads_thread_0_xu_spr_tspr, :tspr_cspr_lldet] => :threads_thread_0_xu_spr_tspr_tspr_cspr_lldet
  port [:threads_thread_0_xu_spr_tspr, :tspr_cspr_llpulse] => :threads_thread_0_xu_spr_tspr_tspr_cspr_llpulse
  port [:threads_thread_0_xu_spr_tspr, :xu_pc_err_llbust_attempt] => :threads_thread_0_xu_spr_tspr_xu_pc_err_llbust_attempt
  port [:threads_thread_0_xu_spr_tspr, :xu_pc_err_llbust_failed] => :threads_thread_0_xu_spr_tspr_xu_pc_err_llbust_failed
  port :pc_xu_inj_llbust_attempt => [:threads_thread_0_xu_spr_tspr, :pc_xu_inj_llbust_attempt]
  port :pc_xu_inj_llbust_failed => [:threads_thread_0_xu_spr_tspr, :pc_xu_inj_llbust_failed]
  port :pc_xu_inj_wdt_reset => [:threads_thread_0_xu_spr_tspr, :pc_xu_inj_wdt_reset]
  port :reset_wd_complete => [:threads_thread_0_xu_spr_tspr, :reset_wd_complete]
  port :reset_1_complete => [:threads_thread_0_xu_spr_tspr, :reset_1_complete]
  port :reset_2_complete => [:threads_thread_0_xu_spr_tspr, :reset_2_complete]
  port :reset_3_complete => [:threads_thread_0_xu_spr_tspr, :reset_3_complete]
  port [:threads_thread_0_xu_spr_tspr, :reset_1_request] => :threads_thread_0_xu_spr_tspr_reset_1_request
  port [:threads_thread_0_xu_spr_tspr, :reset_2_request] => :threads_thread_0_xu_spr_tspr_reset_2_request
  port [:threads_thread_0_xu_spr_tspr, :reset_3_request] => :threads_thread_0_xu_spr_tspr_reset_3_request
  port [:threads_thread_0_xu_spr_tspr, :reset_wd_request] => :threads_thread_0_xu_spr_tspr_reset_wd_request
  port [:threads_thread_0_xu_spr_tspr, :xu_pc_err_wdt_reset] => :threads_thread_0_xu_spr_tspr_xu_pc_err_wdt_reset
  port :cspr_tspr_ram_active => [:threads_thread_0_xu_spr_tspr, :cspr_tspr_ram_active]
  port :cspr_tspr_msrovride_en => [:threads_thread_0_xu_spr_tspr, :cspr_tspr_msrovride_en]
  port :pc_xu_msrovride_pr => [:threads_thread_0_xu_spr_tspr, :pc_xu_msrovride_pr]
  port :pc_xu_msrovride_gs => [:threads_thread_0_xu_spr_tspr, :pc_xu_msrovride_gs]
  port :pc_xu_msrovride_de => [:threads_thread_0_xu_spr_tspr, :pc_xu_msrovride_de]
  port :pc_xu_spr_cesr1_pmae => [:threads_thread_0_xu_spr_tspr, :pc_xu_spr_cesr1_pmae]
  port [:threads_thread_0_xu_spr_tspr, :xu_pc_perfmon_alert] => :threads_thread_0_xu_spr_tspr_xu_pc_perfmon_alert
  port :spr_dbcr0_edm => [:threads_thread_0_xu_spr_tspr, :spr_dbcr0_edm]
  port [:threads_thread_0_xu_spr_tspr, :tspr_epcr_icm] => :threads_thread_0_xu_spr_tspr_tspr_epcr_icm
  port [:threads_thread_0_xu_spr_tspr, :tspr_epcr_gicm] => :threads_thread_0_xu_spr_tspr_tspr_epcr_gicm
  port [:threads_thread_0_xu_spr_tspr, :tspr_msr_de] => :threads_thread_0_xu_spr_tspr_tspr_msr_de
  port [:threads_thread_0_xu_spr_tspr, :tspr_msr_cm] => :threads_thread_0_xu_spr_tspr_tspr_msr_cm
  port [:threads_thread_0_xu_spr_tspr, :tspr_msr_pr] => :threads_thread_0_xu_spr_tspr_tspr_msr_pr
  port [:threads_thread_0_xu_spr_tspr, :tspr_msr_is] => :threads_thread_0_xu_spr_tspr_tspr_msr_is
  port [:threads_thread_0_xu_spr_tspr, :tspr_msr_gs] => :threads_thread_0_xu_spr_tspr_tspr_msr_gs
  port [:threads_thread_0_xu_spr_tspr, :tspr_msr_ee] => :threads_thread_0_xu_spr_tspr_tspr_msr_ee
  port [:threads_thread_0_xu_spr_tspr, :tspr_msr_ce] => :threads_thread_0_xu_spr_tspr_tspr_msr_ce
  port [:threads_thread_0_xu_spr_tspr, :tspr_msr_me] => :threads_thread_0_xu_spr_tspr_tspr_msr_me
  port [:threads_thread_0_xu_spr_tspr, :tspr_msr_fe0] => :threads_thread_0_xu_spr_tspr_tspr_msr_fe0
  port [:threads_thread_0_xu_spr_tspr, :tspr_msr_fe1] => :threads_thread_0_xu_spr_tspr_tspr_msr_fe1
  port [:threads_thread_0_xu_spr_tspr, :tspr_fp_precise] => :threads_thread_0_xu_spr_tspr_tspr_fp_precise
  port [:threads_thread_0_xu_spr_tspr, :tspr_epcr_extgs] => :threads_thread_0_xu_spr_tspr_tspr_epcr_extgs
  port :threads_thread_0_xu_spr_tspr_cspr_xucr0_clkg_ctl => [:threads_thread_0_xu_spr_tspr, :cspr_xucr0_clkg_ctl]
  port :cspr_ccr4_en_dnh => [:threads_thread_0_xu_spr_tspr, :cspr_ccr4_en_dnh]
  port [:threads_thread_0_xu_spr_tspr, :spr_dvc1] => :threads_thread_0_xu_spr_tspr_spr_dvc1
  port [:threads_thread_0_xu_spr_tspr, :spr_dvc2] => :threads_thread_0_xu_spr_tspr_spr_dvc2
  port [:threads_thread_0_xu_spr_tspr, :spr_dbcr0_idm] => :threads_thread_0_xu_spr_tspr_spr_dbcr0_idm
  port [:threads_thread_0_xu_spr_tspr, :spr_dbcr0_icmp] => :threads_thread_0_xu_spr_tspr_spr_dbcr0_icmp
  port [:threads_thread_0_xu_spr_tspr, :spr_dbcr0_brt] => :threads_thread_0_xu_spr_tspr_spr_dbcr0_brt
  port [:threads_thread_0_xu_spr_tspr, :spr_dbcr0_irpt] => :threads_thread_0_xu_spr_tspr_spr_dbcr0_irpt
  port [:threads_thread_0_xu_spr_tspr, :spr_dbcr0_trap] => :threads_thread_0_xu_spr_tspr_spr_dbcr0_trap
  port [:threads_thread_0_xu_spr_tspr, :spr_dbcr0_dac1] => :threads_thread_0_xu_spr_tspr_spr_dbcr0_dac1
  port [:threads_thread_0_xu_spr_tspr, :spr_dbcr0_dac2] => :threads_thread_0_xu_spr_tspr_spr_dbcr0_dac2
  port [:threads_thread_0_xu_spr_tspr, :spr_dbcr0_ret] => :threads_thread_0_xu_spr_tspr_spr_dbcr0_ret
  port [:threads_thread_0_xu_spr_tspr, :spr_dbcr0_dac3] => :threads_thread_0_xu_spr_tspr_spr_dbcr0_dac3
  port [:threads_thread_0_xu_spr_tspr, :spr_dbcr0_dac4] => :threads_thread_0_xu_spr_tspr_spr_dbcr0_dac4
  port [:threads_thread_0_xu_spr_tspr, :spr_dbcr1_iac12m] => :threads_thread_0_xu_spr_tspr_spr_dbcr1_iac12m
  port [:threads_thread_0_xu_spr_tspr, :spr_dbcr1_iac34m] => :threads_thread_0_xu_spr_tspr_spr_dbcr1_iac34m
  port [:threads_thread_0_xu_spr_tspr, :spr_epcr_dtlbgs] => :threads_thread_0_xu_spr_tspr_spr_epcr_dtlbgs
  port [:threads_thread_0_xu_spr_tspr, :spr_epcr_itlbgs] => :threads_thread_0_xu_spr_tspr_spr_epcr_itlbgs
  port [:threads_thread_0_xu_spr_tspr, :spr_epcr_dsigs] => :threads_thread_0_xu_spr_tspr_spr_epcr_dsigs
  port [:threads_thread_0_xu_spr_tspr, :spr_epcr_isigs] => :threads_thread_0_xu_spr_tspr_spr_epcr_isigs
  port [:threads_thread_0_xu_spr_tspr, :spr_epcr_duvd] => :threads_thread_0_xu_spr_tspr_spr_epcr_duvd
  port [:threads_thread_0_xu_spr_tspr, :spr_epcr_dgtmi] => :threads_thread_0_xu_spr_tspr_spr_epcr_dgtmi
  port [:threads_thread_0_xu_spr_tspr, :xu_mm_spr_epcr_dmiuh] => :threads_thread_0_xu_spr_tspr_xu_mm_spr_epcr_dmiuh
  port [:threads_thread_0_xu_spr_tspr, :spr_msr_ucle] => :threads_thread_0_xu_spr_tspr_spr_msr_ucle
  port [:threads_thread_0_xu_spr_tspr, :spr_msr_spv] => :threads_thread_0_xu_spr_tspr_spr_msr_spv
  port [:threads_thread_0_xu_spr_tspr, :spr_msr_fp] => :threads_thread_0_xu_spr_tspr_spr_msr_fp
  port [:threads_thread_0_xu_spr_tspr, :spr_msr_ds] => :threads_thread_0_xu_spr_tspr_spr_msr_ds
  port [:threads_thread_0_xu_spr_tspr, :spr_msrp_uclep] => :threads_thread_0_xu_spr_tspr_spr_msrp_uclep
  port [:threads_thread_0_xu_spr_tspr, :tspr_debug] => :threads_thread_0_xu_spr_tspr_tspr_debug
  port :vdd => [:threads_thread_0_xu_spr_tspr, :vdd]
  port :gnd => [:threads_thread_0_xu_spr_tspr, :gnd]

  instance :xu_spr_aspr, Tri64x721r1w
  port :vdd => [:xu_spr_aspr, :vdd]
  port :vcs => [:xu_spr_aspr, :vcs]
  port :gnd => [:xu_spr_aspr, :gnd]
  port :clk => [:xu_spr_aspr, :clk]
  port :rst => [:xu_spr_aspr, :rst]
  port :xu_spr_aspr_sg_0 => [:xu_spr_aspr, :sg_0]
  port :abst_sl_thold_0 => [:xu_spr_aspr, :abst_sl_thold_0]
  port :ary_nsl_thold_0 => [:xu_spr_aspr, :ary_nsl_thold_0]
  port :time_sl_thold_0 => [:xu_spr_aspr, :time_sl_thold_0]
  port :repr_sl_thold_0 => [:xu_spr_aspr, :repr_sl_thold_0]
  port :cspr_aspr_ex1_re => [:xu_spr_aspr, :rd0_act]
  port :cspr_aspr_ex1_raddr => [:xu_spr_aspr, :rd0_adr]
  port [:xu_spr_aspr, :do0] => :aspr_cspr_ex2_rdata
  port :cspr_aspr_ex3_we => [:xu_spr_aspr, :wr_act]
  port :cspr_aspr_ex3_waddr => [:xu_spr_aspr, :wr_adr]
  port :ex3_spr_wd => [:xu_spr_aspr, :di]
  port :xu_spr_aspr_abst_scan_in => [:xu_spr_aspr, :abst_scan_in]
  port [:xu_spr_aspr, :abst_scan_out] => :xu_spr_aspr_abst_scan_out
  port :xu_spr_aspr_time_scan_in => [:xu_spr_aspr, :time_scan_in]
  port [:xu_spr_aspr, :time_scan_out] => :xu_spr_aspr_time_scan_out
  port :xu_spr_aspr_repr_scan_in => [:xu_spr_aspr, :repr_scan_in]
  port [:xu_spr_aspr, :repr_scan_out] => :xu_spr_aspr_repr_scan_out
  port :an_ac_scan_dis_dc_b => [:xu_spr_aspr, :scan_dis_dc_b]
  port :an_ac_scan_diag_dc => [:xu_spr_aspr, :scan_diag_dc]
  port :pc_xu_ccflush_dc => [:xu_spr_aspr, :ccflush_dc]
  port :g8t_clkoff_dc_b => [:xu_spr_aspr, :clkoff_dc_b]
  port :g8t_d_mode_dc => [:xu_spr_aspr, :d_mode_dc]
  port :g8t_mpw1_dc_b => [:xu_spr_aspr, :mpw1_dc_b]
  port :g8t_mpw2_dc_b => [:xu_spr_aspr, :mpw2_dc_b]
  port :g8t_delay_lclkr_dc => [:xu_spr_aspr, :delay_lclkr_dc]
  port :bolt_sl_thold_0 => [:xu_spr_aspr, :lcb_bolt_sl_thold_0]
  port :bo_enable_2 => [:xu_spr_aspr, :pc_bo_enable_2]
  port :pc_xu_bo_reset => [:xu_spr_aspr, :pc_bo_reset]
  port :pc_xu_bo_unload => [:xu_spr_aspr, :pc_bo_unload]
  port :pc_xu_bo_repair => [:xu_spr_aspr, :pc_bo_repair]
  port :pc_xu_bo_shdata => [:xu_spr_aspr, :pc_bo_shdata]
  port :pc_xu_bo_select => [:xu_spr_aspr, :pc_bo_select]
  port [:xu_spr_aspr, :bo_pc_failout] => :xu_pc_bo_fail
  port [:xu_spr_aspr, :bo_pc_diagloop] => :xu_pc_bo_diagout
  port :mpw1_dc_b => [:xu_spr_aspr, :tri_lcb_mpw1_dc_b]
  port :mpw2_dc_b => [:xu_spr_aspr, :tri_lcb_mpw2_dc_b]
  port :delay_lclkr_dc => [:xu_spr_aspr, :tri_lcb_delay_lclkr_dc]
  port :clkoff_dc_b => [:xu_spr_aspr, :tri_lcb_clkoff_dc_b]
  port :act_dis => [:xu_spr_aspr, :tri_lcb_act_dis_dc]
  port :abist_di_0_q => [:xu_spr_aspr, :abist_di]
  port :abist_g8t_bw_1_q => [:xu_spr_aspr, :abist_bw_odd]
  port :abist_g8t_bw_0_q => [:xu_spr_aspr, :abist_bw_even]
  port :abist_waddr_0_q => [:xu_spr_aspr, :abist_wr_adr]
  port :abist_g8t_wenb_q => [:xu_spr_aspr, :wr_abst_act]
  port :abist_raddr_0_q => [:xu_spr_aspr, :abist_rd0_adr]
  port :abist_g8t1p_renb_0_q => [:xu_spr_aspr, :rd0_abst_act]
  port :an_ac_lbist_ary_wrt_thru_dc => [:xu_spr_aspr, :tc_lbist_ary_wrt_thru_dc]
  port :pc_xu_abist_ena_dc => [:xu_spr_aspr, :abist_ena_1]
  port :abist_wl32_comp_ena_q => [:xu_spr_aspr, :abist_g8t_rd0_comp_ena]
  port :pc_xu_abist_raw_dc_b => [:xu_spr_aspr, :abist_raw_dc_b]
  port :abist_g8t_dcomp_q => [:xu_spr_aspr, :obs0_abist_cmp]

  instance :xu_debug_mux, TriDebugMux4
  port :debug_mux_ctrls_q => [:xu_debug_mux, :select_bits]
  port :dbg_group0 => [:xu_debug_mux, :dbg_group0]
  port :dbg_group1 => [:xu_debug_mux, :dbg_group1]
  port :dbg_group2 => [:xu_debug_mux, :dbg_group2]
  port :dbg_group3 => [:xu_debug_mux, :dbg_group3]
  port :spr_debug_data_in => [:xu_debug_mux, :trace_data_in]
  port [:xu_debug_mux, :trace_data_out] => :debug_data_out_d
  port :xu_debug_mux_coretrace_ctrls_in => [:xu_debug_mux, :coretrace_ctrls_in]

  instance :reset_1_request_latch, TriRegk23
  port :vdd => [:reset_1_request_latch, :vd]
  port :gnd => [:reset_1_request_latch, :gd]
  port :clk => [:reset_1_request_latch, :clk]
  port :rst => [:reset_1_request_latch, :rst]
  port :reset_1_request_latch_act => [:reset_1_request_latch, :act]
  port :reset_1_request_latch_force_t => [:reset_1_request_latch, :force_t]
  port :reset_1_request_latch_thold_b => [:reset_1_request_latch, :thold_b]
  port :d_mode_dc => [:reset_1_request_latch, :d_mode]
  port :reset_1_request_latch_sg => [:reset_1_request_latch, :sg]
  port :delay_lclkr_dc => [:reset_1_request_latch, :delay_lclkr]
  port :mpw1_dc_b => [:reset_1_request_latch, :mpw1_b]
  port :mpw2_dc_b => [:reset_1_request_latch, :mpw2_b]
  port :reset_1_request_latch_scin => [:reset_1_request_latch, :scin]
  port :reset_1_request_d => [:reset_1_request_latch, :din]
  port [:reset_1_request_latch, :scout] => :reset_1_request_latch_scout
  port [:reset_1_request_latch, :dout] => :reset_1_request_q

  instance :reset_2_request_latch, TriRegk23
  port :vdd => [:reset_2_request_latch, :vd]
  port :gnd => [:reset_2_request_latch, :gd]
  port :clk => [:reset_2_request_latch, :clk]
  port :rst => [:reset_2_request_latch, :rst]
  port :reset_2_request_latch_act => [:reset_2_request_latch, :act]
  port :reset_2_request_latch_force_t => [:reset_2_request_latch, :force_t]
  port :reset_2_request_latch_thold_b => [:reset_2_request_latch, :thold_b]
  port :d_mode_dc => [:reset_2_request_latch, :d_mode]
  port :reset_2_request_latch_sg => [:reset_2_request_latch, :sg]
  port :delay_lclkr_dc => [:reset_2_request_latch, :delay_lclkr]
  port :mpw1_dc_b => [:reset_2_request_latch, :mpw1_b]
  port :mpw2_dc_b => [:reset_2_request_latch, :mpw2_b]
  port :reset_2_request_latch_scin => [:reset_2_request_latch, :scin]
  port :reset_2_request_d => [:reset_2_request_latch, :din]
  port [:reset_2_request_latch, :scout] => :reset_2_request_latch_scout
  port [:reset_2_request_latch, :dout] => :reset_2_request_q

  instance :reset_3_request_latch, TriRegk23
  port :vdd => [:reset_3_request_latch, :vd]
  port :gnd => [:reset_3_request_latch, :gd]
  port :clk => [:reset_3_request_latch, :clk]
  port :rst => [:reset_3_request_latch, :rst]
  port :reset_3_request_latch_act => [:reset_3_request_latch, :act]
  port :reset_3_request_latch_force_t => [:reset_3_request_latch, :force_t]
  port :reset_3_request_latch_thold_b => [:reset_3_request_latch, :thold_b]
  port :d_mode_dc => [:reset_3_request_latch, :d_mode]
  port :reset_3_request_latch_sg => [:reset_3_request_latch, :sg]
  port :delay_lclkr_dc => [:reset_3_request_latch, :delay_lclkr]
  port :mpw1_dc_b => [:reset_3_request_latch, :mpw1_b]
  port :mpw2_dc_b => [:reset_3_request_latch, :mpw2_b]
  port :reset_3_request_latch_scin => [:reset_3_request_latch, :scin]
  port :reset_3_request_d => [:reset_3_request_latch, :din]
  port [:reset_3_request_latch, :scout] => :reset_3_request_latch_scout
  port [:reset_3_request_latch, :dout] => :reset_3_request_q

  instance :reset_wd_request_latch, TriRegk23
  port :vdd => [:reset_wd_request_latch, :vd]
  port :gnd => [:reset_wd_request_latch, :gd]
  port :clk => [:reset_wd_request_latch, :clk]
  port :rst => [:reset_wd_request_latch, :rst]
  port :reset_wd_request_latch_act => [:reset_wd_request_latch, :act]
  port :reset_wd_request_latch_force_t => [:reset_wd_request_latch, :force_t]
  port :reset_wd_request_latch_thold_b => [:reset_wd_request_latch, :thold_b]
  port :d_mode_dc => [:reset_wd_request_latch, :d_mode]
  port :reset_wd_request_latch_sg => [:reset_wd_request_latch, :sg]
  port :delay_lclkr_dc => [:reset_wd_request_latch, :delay_lclkr]
  port :mpw1_dc_b => [:reset_wd_request_latch, :mpw1_b]
  port :mpw2_dc_b => [:reset_wd_request_latch, :mpw2_b]
  port :reset_wd_request_latch_scin => [:reset_wd_request_latch, :scin]
  port :reset_wd_request_d => [:reset_wd_request_latch, :din]
  port [:reset_wd_request_latch, :scout] => :reset_wd_request_latch_scout
  port [:reset_wd_request_latch, :dout] => :reset_wd_request_q

  instance :int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch, TriRlmregP24
  port :vdd => [:int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch, :vd]
  port :gnd => [:int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch, :gd]
  port :clk => [:int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch, :clk]
  port :rst => [:int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch, :rst]
  port :int_rest_act => [:int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch, :act]
  port :int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_force_t => [:int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch, :force_t]
  port :int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_thold_b => [:int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch, :thold_b]
  port :d_mode_dc => [:int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch, :d_mode]
  port :int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_sg => [:int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch, :sg]
  port :delay_lclkr_dc => [:int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch, :mpw2_b]
  port :int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_scin => [:int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch, :scin]
  port :int_rest_ifar_d_0 => [:int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch, :din]
  port [:int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch, :scout] => :int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_scout
  port [:int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch, :dout] => :int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_dout

  instance :trace_bus_enable_latch, TriRlmlatchP
  port :vdd => [:trace_bus_enable_latch, :vd]
  port :gnd => [:trace_bus_enable_latch, :gd]
  port :clk => [:trace_bus_enable_latch, :clk]
  port :rst => [:trace_bus_enable_latch, :rst]
  port :trace_bus_enable_latch_act => [:trace_bus_enable_latch, :act]
  port :trace_bus_enable_latch_force_t => [:trace_bus_enable_latch, :force_t]
  port :trace_bus_enable_latch_thold_b => [:trace_bus_enable_latch, :thold_b]
  port :d_mode_dc => [:trace_bus_enable_latch, :d_mode]
  port :trace_bus_enable_latch_sg => [:trace_bus_enable_latch, :sg]
  port :delay_lclkr_dc => [:trace_bus_enable_latch, :delay_lclkr]
  port :mpw1_dc_b => [:trace_bus_enable_latch, :mpw1_b]
  port :mpw2_dc_b => [:trace_bus_enable_latch, :mpw2_b]
  port :trace_bus_enable_latch_scin => [:trace_bus_enable_latch, :scin]
  port :pc_xu_trace_bus_enable => [:trace_bus_enable_latch, :din]
  port [:trace_bus_enable_latch, :scout] => :trace_bus_enable_latch_scout
  port [:trace_bus_enable_latch, :dout] => :trace_bus_enable_q

  instance :debug_mux_ctrls_latch, TriRlmregP25
  port :vdd => [:debug_mux_ctrls_latch, :vd]
  port :gnd => [:debug_mux_ctrls_latch, :gd]
  port :clk => [:debug_mux_ctrls_latch, :clk]
  port :rst => [:debug_mux_ctrls_latch, :rst]
  port :trace_bus_enable_q => [:debug_mux_ctrls_latch, :act]
  port :debug_mux_ctrls_latch_force_t => [:debug_mux_ctrls_latch, :force_t]
  port :debug_mux_ctrls_latch_thold_b => [:debug_mux_ctrls_latch, :thold_b]
  port :d_mode_dc => [:debug_mux_ctrls_latch, :d_mode]
  port :debug_mux_ctrls_latch_sg => [:debug_mux_ctrls_latch, :sg]
  port :delay_lclkr_dc => [:debug_mux_ctrls_latch, :delay_lclkr]
  port :mpw1_dc_b => [:debug_mux_ctrls_latch, :mpw1_b]
  port :mpw2_dc_b => [:debug_mux_ctrls_latch, :mpw2_b]
  port :debug_mux_ctrls_latch_scin => [:debug_mux_ctrls_latch, :scin]
  port :spr_debug_mux_ctrls => [:debug_mux_ctrls_latch, :din]
  port [:debug_mux_ctrls_latch, :scout] => :debug_mux_ctrls_latch_scout
  port [:debug_mux_ctrls_latch, :dout] => :debug_mux_ctrls_q

  instance :debug_data_out_latch, TriRlmregP26
  port :vdd => [:debug_data_out_latch, :vd]
  port :gnd => [:debug_data_out_latch, :gd]
  port :clk => [:debug_data_out_latch, :clk]
  port :rst => [:debug_data_out_latch, :rst]
  port :trace_bus_enable_q => [:debug_data_out_latch, :act]
  port :debug_data_out_latch_force_t => [:debug_data_out_latch, :force_t]
  port :debug_data_out_latch_thold_b => [:debug_data_out_latch, :thold_b]
  port :d_mode_dc => [:debug_data_out_latch, :d_mode]
  port :debug_data_out_latch_sg => [:debug_data_out_latch, :sg]
  port :delay_lclkr_dc => [:debug_data_out_latch, :delay_lclkr]
  port :mpw1_dc_b => [:debug_data_out_latch, :mpw1_b]
  port :mpw2_dc_b => [:debug_data_out_latch, :mpw2_b]
  port :debug_data_out_latch_scin => [:debug_data_out_latch, :scin]
  port :debug_data_out_d => [:debug_data_out_latch, :din]
  port [:debug_data_out_latch, :scout] => :debug_data_out_latch_scout
  port [:debug_data_out_latch, :dout] => :debug_data_out_q

  instance :abist_g8t_wenb_latch, TriRlmlatchP
  port :vdd => [:abist_g8t_wenb_latch, :vd]
  port :gnd => [:abist_g8t_wenb_latch, :gd]
  port :clk => [:abist_g8t_wenb_latch, :clk]
  port :rst => [:abist_g8t_wenb_latch, :rst]
  port :pc_xu_abist_ena_dc => [:abist_g8t_wenb_latch, :act]
  port :abst_sl_force => [:abist_g8t_wenb_latch, :force_t]
  port :abst_sl_thold_0_b => [:abist_g8t_wenb_latch, :thold_b]
  port :d_mode_dc => [:abist_g8t_wenb_latch, :d_mode]
  port :abist_g8t_wenb_latch_sg => [:abist_g8t_wenb_latch, :sg]
  port :delay_lclkr_dc => [:abist_g8t_wenb_latch, :delay_lclkr]
  port :mpw1_dc_b => [:abist_g8t_wenb_latch, :mpw1_b]
  port :mpw2_dc_b => [:abist_g8t_wenb_latch, :mpw2_b]
  port :abist_g8t_wenb_latch_scin => [:abist_g8t_wenb_latch, :scin]
  port :pc_xu_abist_g8t_wenb => [:abist_g8t_wenb_latch, :din]
  port [:abist_g8t_wenb_latch, :scout] => :abist_g8t_wenb_latch_scout
  port [:abist_g8t_wenb_latch, :dout] => :abist_g8t_wenb_q

  instance :abist_waddr_0_latch, TriRlmregP3
  port :vdd => [:abist_waddr_0_latch, :vd]
  port :gnd => [:abist_waddr_0_latch, :gd]
  port :clk => [:abist_waddr_0_latch, :clk]
  port :rst => [:abist_waddr_0_latch, :rst]
  port :pc_xu_abist_ena_dc => [:abist_waddr_0_latch, :act]
  port :abst_sl_force => [:abist_waddr_0_latch, :force_t]
  port :abst_sl_thold_0_b => [:abist_waddr_0_latch, :thold_b]
  port :d_mode_dc => [:abist_waddr_0_latch, :d_mode]
  port :abist_waddr_0_latch_sg => [:abist_waddr_0_latch, :sg]
  port :delay_lclkr_dc => [:abist_waddr_0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:abist_waddr_0_latch, :mpw1_b]
  port :mpw2_dc_b => [:abist_waddr_0_latch, :mpw2_b]
  port :abist_waddr_0_latch_scin => [:abist_waddr_0_latch, :scin]
  port :pc_xu_abist_waddr_0 => [:abist_waddr_0_latch, :din]
  port [:abist_waddr_0_latch, :scout] => :abist_waddr_0_latch_scout
  port [:abist_waddr_0_latch, :dout] => :abist_waddr_0_q

  instance :abist_di_0_latch, TriRlmregP14
  port :vdd => [:abist_di_0_latch, :vd]
  port :gnd => [:abist_di_0_latch, :gd]
  port :clk => [:abist_di_0_latch, :clk]
  port :rst => [:abist_di_0_latch, :rst]
  port :pc_xu_abist_ena_dc => [:abist_di_0_latch, :act]
  port :abst_sl_force => [:abist_di_0_latch, :force_t]
  port :abst_sl_thold_0_b => [:abist_di_0_latch, :thold_b]
  port :d_mode_dc => [:abist_di_0_latch, :d_mode]
  port :abist_di_0_latch_sg => [:abist_di_0_latch, :sg]
  port :delay_lclkr_dc => [:abist_di_0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:abist_di_0_latch, :mpw1_b]
  port :mpw2_dc_b => [:abist_di_0_latch, :mpw2_b]
  port :abist_di_0_latch_scin => [:abist_di_0_latch, :scin]
  port :pc_xu_abist_di_0 => [:abist_di_0_latch, :din]
  port [:abist_di_0_latch, :scout] => :abist_di_0_latch_scout
  port [:abist_di_0_latch, :dout] => :abist_di_0_q

  instance :abist_g8t1p_renb_0_latch, TriRlmlatchP
  port :vdd => [:abist_g8t1p_renb_0_latch, :vd]
  port :gnd => [:abist_g8t1p_renb_0_latch, :gd]
  port :clk => [:abist_g8t1p_renb_0_latch, :clk]
  port :rst => [:abist_g8t1p_renb_0_latch, :rst]
  port :pc_xu_abist_ena_dc => [:abist_g8t1p_renb_0_latch, :act]
  port :abst_sl_force => [:abist_g8t1p_renb_0_latch, :force_t]
  port :abst_sl_thold_0_b => [:abist_g8t1p_renb_0_latch, :thold_b]
  port :d_mode_dc => [:abist_g8t1p_renb_0_latch, :d_mode]
  port :abist_g8t1p_renb_0_latch_sg => [:abist_g8t1p_renb_0_latch, :sg]
  port :delay_lclkr_dc => [:abist_g8t1p_renb_0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:abist_g8t1p_renb_0_latch, :mpw1_b]
  port :mpw2_dc_b => [:abist_g8t1p_renb_0_latch, :mpw2_b]
  port :abist_g8t1p_renb_0_latch_scin => [:abist_g8t1p_renb_0_latch, :scin]
  port :pc_xu_abist_g8t1p_renb_0 => [:abist_g8t1p_renb_0_latch, :din]
  port [:abist_g8t1p_renb_0_latch, :scout] => :abist_g8t1p_renb_0_latch_scout
  port [:abist_g8t1p_renb_0_latch, :dout] => :abist_g8t1p_renb_0_q

  instance :abist_raddr_0_latch, TriRlmregP3
  port :vdd => [:abist_raddr_0_latch, :vd]
  port :gnd => [:abist_raddr_0_latch, :gd]
  port :clk => [:abist_raddr_0_latch, :clk]
  port :rst => [:abist_raddr_0_latch, :rst]
  port :pc_xu_abist_ena_dc => [:abist_raddr_0_latch, :act]
  port :abst_sl_force => [:abist_raddr_0_latch, :force_t]
  port :abst_sl_thold_0_b => [:abist_raddr_0_latch, :thold_b]
  port :d_mode_dc => [:abist_raddr_0_latch, :d_mode]
  port :abist_raddr_0_latch_sg => [:abist_raddr_0_latch, :sg]
  port :delay_lclkr_dc => [:abist_raddr_0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:abist_raddr_0_latch, :mpw1_b]
  port :mpw2_dc_b => [:abist_raddr_0_latch, :mpw2_b]
  port :abist_raddr_0_latch_scin => [:abist_raddr_0_latch, :scin]
  port :pc_xu_abist_raddr_0 => [:abist_raddr_0_latch, :din]
  port [:abist_raddr_0_latch, :scout] => :abist_raddr_0_latch_scout
  port [:abist_raddr_0_latch, :dout] => :abist_raddr_0_q

  instance :abist_wl32_comp_ena_latch, TriRlmlatchP
  port :vdd => [:abist_wl32_comp_ena_latch, :vd]
  port :gnd => [:abist_wl32_comp_ena_latch, :gd]
  port :clk => [:abist_wl32_comp_ena_latch, :clk]
  port :rst => [:abist_wl32_comp_ena_latch, :rst]
  port :pc_xu_abist_ena_dc => [:abist_wl32_comp_ena_latch, :act]
  port :abst_sl_force => [:abist_wl32_comp_ena_latch, :force_t]
  port :abst_sl_thold_0_b => [:abist_wl32_comp_ena_latch, :thold_b]
  port :d_mode_dc => [:abist_wl32_comp_ena_latch, :d_mode]
  port :abist_wl32_comp_ena_latch_sg => [:abist_wl32_comp_ena_latch, :sg]
  port :delay_lclkr_dc => [:abist_wl32_comp_ena_latch, :delay_lclkr]
  port :mpw1_dc_b => [:abist_wl32_comp_ena_latch, :mpw1_b]
  port :mpw2_dc_b => [:abist_wl32_comp_ena_latch, :mpw2_b]
  port :abist_wl32_comp_ena_latch_scin => [:abist_wl32_comp_ena_latch, :scin]
  port :pc_xu_abist_wl32_comp_ena => [:abist_wl32_comp_ena_latch, :din]
  port [:abist_wl32_comp_ena_latch, :scout] => :abist_wl32_comp_ena_latch_scout
  port [:abist_wl32_comp_ena_latch, :dout] => :abist_wl32_comp_ena_q

  instance :abist_g8t_dcomp_latch, TriRlmregP14
  port :vdd => [:abist_g8t_dcomp_latch, :vd]
  port :gnd => [:abist_g8t_dcomp_latch, :gd]
  port :clk => [:abist_g8t_dcomp_latch, :clk]
  port :rst => [:abist_g8t_dcomp_latch, :rst]
  port :pc_xu_abist_ena_dc => [:abist_g8t_dcomp_latch, :act]
  port :abst_sl_force => [:abist_g8t_dcomp_latch, :force_t]
  port :abst_sl_thold_0_b => [:abist_g8t_dcomp_latch, :thold_b]
  port :d_mode_dc => [:abist_g8t_dcomp_latch, :d_mode]
  port :abist_g8t_dcomp_latch_sg => [:abist_g8t_dcomp_latch, :sg]
  port :delay_lclkr_dc => [:abist_g8t_dcomp_latch, :delay_lclkr]
  port :mpw1_dc_b => [:abist_g8t_dcomp_latch, :mpw1_b]
  port :mpw2_dc_b => [:abist_g8t_dcomp_latch, :mpw2_b]
  port :abist_g8t_dcomp_latch_scin => [:abist_g8t_dcomp_latch, :scin]
  port :pc_xu_abist_g8t_dcomp => [:abist_g8t_dcomp_latch, :din]
  port [:abist_g8t_dcomp_latch, :scout] => :abist_g8t_dcomp_latch_scout
  port [:abist_g8t_dcomp_latch, :dout] => :abist_g8t_dcomp_q

  instance :abist_g8t_bw_1_latch, TriRlmlatchP
  port :vdd => [:abist_g8t_bw_1_latch, :vd]
  port :gnd => [:abist_g8t_bw_1_latch, :gd]
  port :clk => [:abist_g8t_bw_1_latch, :clk]
  port :rst => [:abist_g8t_bw_1_latch, :rst]
  port :pc_xu_abist_ena_dc => [:abist_g8t_bw_1_latch, :act]
  port :abst_sl_force => [:abist_g8t_bw_1_latch, :force_t]
  port :abst_sl_thold_0_b => [:abist_g8t_bw_1_latch, :thold_b]
  port :d_mode_dc => [:abist_g8t_bw_1_latch, :d_mode]
  port :abist_g8t_bw_1_latch_sg => [:abist_g8t_bw_1_latch, :sg]
  port :delay_lclkr_dc => [:abist_g8t_bw_1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:abist_g8t_bw_1_latch, :mpw1_b]
  port :mpw2_dc_b => [:abist_g8t_bw_1_latch, :mpw2_b]
  port :abist_g8t_bw_1_latch_scin => [:abist_g8t_bw_1_latch, :scin]
  port :pc_xu_abist_g8t_bw_1 => [:abist_g8t_bw_1_latch, :din]
  port [:abist_g8t_bw_1_latch, :scout] => :abist_g8t_bw_1_latch_scout
  port [:abist_g8t_bw_1_latch, :dout] => :abist_g8t_bw_1_q

  instance :abist_g8t_bw_0_latch, TriRlmlatchP
  port :vdd => [:abist_g8t_bw_0_latch, :vd]
  port :gnd => [:abist_g8t_bw_0_latch, :gd]
  port :clk => [:abist_g8t_bw_0_latch, :clk]
  port :rst => [:abist_g8t_bw_0_latch, :rst]
  port :pc_xu_abist_ena_dc => [:abist_g8t_bw_0_latch, :act]
  port :abst_sl_force => [:abist_g8t_bw_0_latch, :force_t]
  port :abst_sl_thold_0_b => [:abist_g8t_bw_0_latch, :thold_b]
  port :d_mode_dc => [:abist_g8t_bw_0_latch, :d_mode]
  port :abist_g8t_bw_0_latch_sg => [:abist_g8t_bw_0_latch, :sg]
  port :delay_lclkr_dc => [:abist_g8t_bw_0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:abist_g8t_bw_0_latch, :mpw1_b]
  port :mpw2_dc_b => [:abist_g8t_bw_0_latch, :mpw2_b]
  port :abist_g8t_bw_0_latch_scin => [:abist_g8t_bw_0_latch, :scin]
  port :pc_xu_abist_g8t_bw_0 => [:abist_g8t_bw_0_latch, :din]
  port [:abist_g8t_bw_0_latch, :scout] => :abist_g8t_bw_0_latch_scout
  port [:abist_g8t_bw_0_latch, :dout] => :abist_g8t_bw_0_q

  instance :abst_scan_in_latch, TriRegs
  port :vdd => [:abst_scan_in_latch, :vd]
  port :gnd => [:abst_scan_in_latch, :gd]
  port :clk => [:abst_scan_in_latch, :clk]
  port :rst => [:abst_scan_in_latch, :rst]
  port :so_force => [:abst_scan_in_latch, :force_t]
  port :abst_so_thold_0_b => [:abst_scan_in_latch, :thold_b]
  port :delay_lclkr_dc => [:abst_scan_in_latch, :delay_lclkr]
  port :abst_scan_in_latch_scin => [:abst_scan_in_latch, :scin]
  port [:abst_scan_in_latch, :scout] => :abst_scan_in_latch_scout

  instance :abst_scan_out_latch, TriRegs
  port :vdd => [:abst_scan_out_latch, :vd]
  port :gnd => [:abst_scan_out_latch, :gd]
  port :clk => [:abst_scan_out_latch, :clk]
  port :rst => [:abst_scan_out_latch, :rst]
  port :so_force => [:abst_scan_out_latch, :force_t]
  port :abst_so_thold_0_b => [:abst_scan_out_latch, :thold_b]
  port :delay_lclkr_dc => [:abst_scan_out_latch, :delay_lclkr]
  port :abst_scan_out_latch_scin => [:abst_scan_out_latch, :scin]
  port [:abst_scan_out_latch, :scout] => :abst_scan_out_latch_scout

  instance :bcfg_scan_in_latch, TriRegs
  port :vdd => [:bcfg_scan_in_latch, :vd]
  port :gnd => [:bcfg_scan_in_latch, :gd]
  port :clk => [:bcfg_scan_in_latch, :clk]
  port :rst => [:bcfg_scan_in_latch, :rst]
  port :so_force => [:bcfg_scan_in_latch, :force_t]
  port :bcfg_so_thold_0_b => [:bcfg_scan_in_latch, :thold_b]
  port :delay_lclkr_dc => [:bcfg_scan_in_latch, :delay_lclkr]
  port :bcfg_scan_in_latch_scin => [:bcfg_scan_in_latch, :scin]
  port [:bcfg_scan_in_latch, :scout] => :bcfg_scan_in_latch_scout

  instance :bcfg_scan_out_latch, TriRegs
  port :vdd => [:bcfg_scan_out_latch, :vd]
  port :gnd => [:bcfg_scan_out_latch, :gd]
  port :clk => [:bcfg_scan_out_latch, :clk]
  port :rst => [:bcfg_scan_out_latch, :rst]
  port :so_force => [:bcfg_scan_out_latch, :force_t]
  port :bcfg_so_thold_0_b => [:bcfg_scan_out_latch, :thold_b]
  port :delay_lclkr_dc => [:bcfg_scan_out_latch, :delay_lclkr]
  port :bcfg_scan_out_latch_scin => [:bcfg_scan_out_latch, :scin]
  port [:bcfg_scan_out_latch, :scout] => :bcfg_scan_out_latch_scout

  instance :ccfg_scan_in_latch, TriRegs
  port :vdd => [:ccfg_scan_in_latch, :vd]
  port :gnd => [:ccfg_scan_in_latch, :gd]
  port :clk => [:ccfg_scan_in_latch, :clk]
  port :rst => [:ccfg_scan_in_latch, :rst]
  port :so_force => [:ccfg_scan_in_latch, :force_t]
  port :ccfg_so_thold_0_b => [:ccfg_scan_in_latch, :thold_b]
  port :delay_lclkr_dc => [:ccfg_scan_in_latch, :delay_lclkr]
  port :ccfg_scan_in_latch_scin => [:ccfg_scan_in_latch, :scin]
  port [:ccfg_scan_in_latch, :scout] => :ccfg_scan_in_latch_scout

  instance :ccfg_scan_out_latch, TriRegs
  port :vdd => [:ccfg_scan_out_latch, :vd]
  port :gnd => [:ccfg_scan_out_latch, :gd]
  port :clk => [:ccfg_scan_out_latch, :clk]
  port :rst => [:ccfg_scan_out_latch, :rst]
  port :so_force => [:ccfg_scan_out_latch, :force_t]
  port :ccfg_so_thold_0_b => [:ccfg_scan_out_latch, :thold_b]
  port :delay_lclkr_dc => [:ccfg_scan_out_latch, :delay_lclkr]
  port :ccfg_scan_out_latch_scin => [:ccfg_scan_out_latch, :scin]
  port [:ccfg_scan_out_latch, :scout] => :ccfg_scan_out_latch_scout

  instance :dcfg_scan_in_latch, TriRegs
  port :vdd => [:dcfg_scan_in_latch, :vd]
  port :gnd => [:dcfg_scan_in_latch, :gd]
  port :clk => [:dcfg_scan_in_latch, :clk]
  port :rst => [:dcfg_scan_in_latch, :rst]
  port :so_force => [:dcfg_scan_in_latch, :force_t]
  port :dcfg_so_thold_0_b => [:dcfg_scan_in_latch, :thold_b]
  port :delay_lclkr_dc => [:dcfg_scan_in_latch, :delay_lclkr]
  port :dcfg_scan_in_latch_scin => [:dcfg_scan_in_latch, :scin]
  port [:dcfg_scan_in_latch, :scout] => :dcfg_scan_in_latch_scout

  instance :dcfg_scan_out_latch, TriRegs
  port :vdd => [:dcfg_scan_out_latch, :vd]
  port :gnd => [:dcfg_scan_out_latch, :gd]
  port :clk => [:dcfg_scan_out_latch, :clk]
  port :rst => [:dcfg_scan_out_latch, :rst]
  port :so_force => [:dcfg_scan_out_latch, :force_t]
  port :dcfg_so_thold_0_b => [:dcfg_scan_out_latch, :thold_b]
  port :delay_lclkr_dc => [:dcfg_scan_out_latch, :delay_lclkr]
  port :dcfg_scan_out_latch_scin => [:dcfg_scan_out_latch, :scin]
  port [:dcfg_scan_out_latch, :scout] => :dcfg_scan_out_latch_scout

  instance :time_scan_in_latch, TriRegs
  port :vdd => [:time_scan_in_latch, :vd]
  port :gnd => [:time_scan_in_latch, :gd]
  port :clk => [:time_scan_in_latch, :clk]
  port :rst => [:time_scan_in_latch, :rst]
  port :so_force => [:time_scan_in_latch, :force_t]
  port :time_so_thold_0_b => [:time_scan_in_latch, :thold_b]
  port :delay_lclkr_dc => [:time_scan_in_latch, :delay_lclkr]
  port :time_scan_in_latch_scin => [:time_scan_in_latch, :scin]
  port [:time_scan_in_latch, :scout] => :time_scan_in_latch_scout

  instance :time_scan_out_latch, TriRegs
  port :vdd => [:time_scan_out_latch, :vd]
  port :gnd => [:time_scan_out_latch, :gd]
  port :clk => [:time_scan_out_latch, :clk]
  port :rst => [:time_scan_out_latch, :rst]
  port :so_force => [:time_scan_out_latch, :force_t]
  port :time_so_thold_0_b => [:time_scan_out_latch, :thold_b]
  port :delay_lclkr_dc => [:time_scan_out_latch, :delay_lclkr]
  port :time_scan_out_latch_scin => [:time_scan_out_latch, :scin]
  port [:time_scan_out_latch, :scout] => :time_scan_out_latch_scout

  instance :repr_scan_in_latch, TriRegs
  port :vdd => [:repr_scan_in_latch, :vd]
  port :gnd => [:repr_scan_in_latch, :gd]
  port :clk => [:repr_scan_in_latch, :clk]
  port :rst => [:repr_scan_in_latch, :rst]
  port :so_force => [:repr_scan_in_latch, :force_t]
  port :repr_so_thold_0_b => [:repr_scan_in_latch, :thold_b]
  port :delay_lclkr_dc => [:repr_scan_in_latch, :delay_lclkr]
  port :repr_scan_in_latch_scin => [:repr_scan_in_latch, :scin]
  port [:repr_scan_in_latch, :scout] => :repr_scan_in_latch_scout

  instance :repr_scan_out_latch, TriRegs
  port :vdd => [:repr_scan_out_latch, :vd]
  port :gnd => [:repr_scan_out_latch, :gd]
  port :clk => [:repr_scan_out_latch, :clk]
  port :rst => [:repr_scan_out_latch, :rst]
  port :so_force => [:repr_scan_out_latch, :force_t]
  port :repr_so_thold_0_b => [:repr_scan_out_latch, :thold_b]
  port :delay_lclkr_dc => [:repr_scan_out_latch, :delay_lclkr]
  port :repr_scan_out_latch_scin => [:repr_scan_out_latch, :scin]
  port [:repr_scan_out_latch, :scout] => :repr_scan_out_latch_scout

  instance :gptr_scan_in_latch, TriRegs
  port :vdd => [:gptr_scan_in_latch, :vd]
  port :gnd => [:gptr_scan_in_latch, :gd]
  port :clk => [:gptr_scan_in_latch, :clk]
  port :rst => [:gptr_scan_in_latch, :rst]
  port :so_force => [:gptr_scan_in_latch, :force_t]
  port :gptr_so_thold_0_b => [:gptr_scan_in_latch, :thold_b]
  port :gptr_scan_in_latch_delay_lclkr => [:gptr_scan_in_latch, :delay_lclkr]
  port :gptr_scan_in_latch_scin => [:gptr_scan_in_latch, :scin]
  port [:gptr_scan_in_latch, :scout] => :gptr_scan_in_latch_scout

  instance :gptr_scan_out_latch, TriRegs
  port :vdd => [:gptr_scan_out_latch, :vd]
  port :gnd => [:gptr_scan_out_latch, :gd]
  port :clk => [:gptr_scan_out_latch, :clk]
  port :rst => [:gptr_scan_out_latch, :rst]
  port :so_force => [:gptr_scan_out_latch, :force_t]
  port :gptr_so_thold_0_b => [:gptr_scan_out_latch, :thold_b]
  port :gptr_scan_out_latch_delay_lclkr => [:gptr_scan_out_latch, :delay_lclkr]
  port :gptr_scan_out_latch_scin => [:gptr_scan_out_latch, :scin]
  port [:gptr_scan_out_latch, :scout] => :gptr_scan_out_latch_scout

  instance :func_scan_in_latch, TriRegs27
  port :vdd => [:func_scan_in_latch, :vd]
  port :gnd => [:func_scan_in_latch, :gd]
  port :clk => [:func_scan_in_latch, :clk]
  port :rst => [:func_scan_in_latch, :rst]
  port :so_force => [:func_scan_in_latch, :force_t]
  port :func_so_thold_0_b => [:func_scan_in_latch, :thold_b]
  port :delay_lclkr_dc => [:func_scan_in_latch, :delay_lclkr]
  port :func_scan_in => [:func_scan_in_latch, :scin]
  port [:func_scan_in_latch, :scout] => :func_scan_rpwr_in

  instance :func_scan_out_latch, TriRegs27
  port :vdd => [:func_scan_out_latch, :vd]
  port :gnd => [:func_scan_out_latch, :gd]
  port :clk => [:func_scan_out_latch, :clk]
  port :rst => [:func_scan_out_latch, :rst]
  port :so_force => [:func_scan_out_latch, :force_t]
  port :func_so_thold_0_b => [:func_scan_out_latch, :thold_b]
  port :delay_lclkr_dc => [:func_scan_out_latch, :delay_lclkr]
  port :func_scan_rpwr_out => [:func_scan_out_latch, :scin]
  port [:func_scan_out_latch, :scout] => :func_scan_gate_out

  instance :lcbctrl_g8t, TriLcbcntlArrayMac
  port :vdd => [:lcbctrl_g8t, :vdd]
  port :gnd => [:lcbctrl_g8t, :gnd]
  port :lcbctrl_g8t_sg => [:lcbctrl_g8t, :sg]
  port :clk => [:lcbctrl_g8t, :clk]
  port :rst => [:lcbctrl_g8t, :rst]
  port :lcbctrl_g8t_scan_in => [:lcbctrl_g8t, :scan_in]
  port :an_ac_scan_diag_dc => [:lcbctrl_g8t, :scan_diag_dc]
  port :gptr_sl_thold_0 => [:lcbctrl_g8t, :thold]
  port [:lcbctrl_g8t, :clkoff_dc_b] => :g8t_clkoff_dc_b
  port [:lcbctrl_g8t, :delay_lclkr_dc] => :lcbctrl_g8t_delay_lclkr_dc
  port [:lcbctrl_g8t, :d_mode_dc] => :g8t_d_mode_dc
  port [:lcbctrl_g8t, :mpw1_dc_b] => :lcbctrl_g8t_mpw1_dc_b
  port [:lcbctrl_g8t, :mpw2_dc_b] => :g8t_mpw2_dc_b
  port [:lcbctrl_g8t, :scan_out] => :lcbctrl_g8t_scan_out

  instance :perv_2to1_reg_00, TriPlat28
  port :vdd => [:perv_2to1_reg_00, :vd]
  port :gnd => [:perv_2to1_reg_00, :gd]
  port :clk => [:perv_2to1_reg_00, :clk]
  port :rst => [:perv_2to1_reg_00, :rst]
  port :pc_xu_ccflush_dc => [:perv_2to1_reg_00, :flush]
  port :func_slp_sl_thold_2 => [:perv_2to1_reg_00, :din]
  port [:perv_2to1_reg_00, :q] => :func_slp_sl_thold_1

  instance :perv_2to1_reg_01, TriPlat28
  port :vdd => [:perv_2to1_reg_01, :vd]
  port :gnd => [:perv_2to1_reg_01, :gd]
  port :clk => [:perv_2to1_reg_01, :clk]
  port :rst => [:perv_2to1_reg_01, :rst]
  port :pc_xu_ccflush_dc => [:perv_2to1_reg_01, :flush]
  port :func_sl_thold_2 => [:perv_2to1_reg_01, :din]
  port [:perv_2to1_reg_01, :q] => :func_sl_thold_1

  instance :perv_2to1_reg_02, TriPlat28
  port :vdd => [:perv_2to1_reg_02, :vd]
  port :gnd => [:perv_2to1_reg_02, :gd]
  port :clk => [:perv_2to1_reg_02, :clk]
  port :rst => [:perv_2to1_reg_02, :rst]
  port :pc_xu_ccflush_dc => [:perv_2to1_reg_02, :flush]
  port :func_slp_nsl_thold_2 => [:perv_2to1_reg_02, :din]
  port [:perv_2to1_reg_02, :q] => :func_slp_nsl_thold_1

  instance :perv_2to1_reg_03, TriPlat28
  port :vdd => [:perv_2to1_reg_03, :vd]
  port :gnd => [:perv_2to1_reg_03, :gd]
  port :clk => [:perv_2to1_reg_03, :clk]
  port :rst => [:perv_2to1_reg_03, :rst]
  port :pc_xu_ccflush_dc => [:perv_2to1_reg_03, :flush]
  port :func_nsl_thold_2 => [:perv_2to1_reg_03, :din]
  port [:perv_2to1_reg_03, :q] => :func_nsl_thold_1

  instance :perv_2to1_reg_04, TriPlat28
  port :vdd => [:perv_2to1_reg_04, :vd]
  port :gnd => [:perv_2to1_reg_04, :gd]
  port :clk => [:perv_2to1_reg_04, :clk]
  port :rst => [:perv_2to1_reg_04, :rst]
  port :pc_xu_ccflush_dc => [:perv_2to1_reg_04, :flush]
  port :time_sl_thold_2 => [:perv_2to1_reg_04, :din]
  port [:perv_2to1_reg_04, :q] => :time_sl_thold_1

  instance :perv_2to1_reg_05, TriPlat28
  port :vdd => [:perv_2to1_reg_05, :vd]
  port :gnd => [:perv_2to1_reg_05, :gd]
  port :clk => [:perv_2to1_reg_05, :clk]
  port :rst => [:perv_2to1_reg_05, :rst]
  port :pc_xu_ccflush_dc => [:perv_2to1_reg_05, :flush]
  port :repr_sl_thold_2 => [:perv_2to1_reg_05, :din]
  port [:perv_2to1_reg_05, :q] => :repr_sl_thold_1

  instance :perv_2to1_reg_06, TriPlat28
  port :vdd => [:perv_2to1_reg_06, :vd]
  port :gnd => [:perv_2to1_reg_06, :gd]
  port :clk => [:perv_2to1_reg_06, :clk]
  port :rst => [:perv_2to1_reg_06, :rst]
  port :pc_xu_ccflush_dc => [:perv_2to1_reg_06, :flush]
  port :gptr_sl_thold_2 => [:perv_2to1_reg_06, :din]
  port [:perv_2to1_reg_06, :q] => :gptr_sl_thold_1

  instance :perv_2to1_reg_07, TriPlat28
  port :vdd => [:perv_2to1_reg_07, :vd]
  port :gnd => [:perv_2to1_reg_07, :gd]
  port :clk => [:perv_2to1_reg_07, :clk]
  port :rst => [:perv_2to1_reg_07, :rst]
  port :pc_xu_ccflush_dc => [:perv_2to1_reg_07, :flush]
  port :bolt_sl_thold_2 => [:perv_2to1_reg_07, :din]
  port [:perv_2to1_reg_07, :q] => :bolt_sl_thold_1

  instance :perv_2to1_reg_08, TriPlat28
  port :vdd => [:perv_2to1_reg_08, :vd]
  port :gnd => [:perv_2to1_reg_08, :gd]
  port :clk => [:perv_2to1_reg_08, :clk]
  port :rst => [:perv_2to1_reg_08, :rst]
  port :pc_xu_ccflush_dc => [:perv_2to1_reg_08, :flush]
  port :abst_sl_thold_2 => [:perv_2to1_reg_08, :din]
  port [:perv_2to1_reg_08, :q] => :abst_sl_thold_1

  instance :perv_2to1_reg_09, TriPlat28
  port :vdd => [:perv_2to1_reg_09, :vd]
  port :gnd => [:perv_2to1_reg_09, :gd]
  port :clk => [:perv_2to1_reg_09, :clk]
  port :rst => [:perv_2to1_reg_09, :rst]
  port :pc_xu_ccflush_dc => [:perv_2to1_reg_09, :flush]
  port :ary_nsl_thold_2 => [:perv_2to1_reg_09, :din]
  port [:perv_2to1_reg_09, :q] => :ary_nsl_thold_1

  instance :perv_2to1_reg_10, TriPlat28
  port :vdd => [:perv_2to1_reg_10, :vd]
  port :gnd => [:perv_2to1_reg_10, :gd]
  port :clk => [:perv_2to1_reg_10, :clk]
  port :rst => [:perv_2to1_reg_10, :rst]
  port :pc_xu_ccflush_dc => [:perv_2to1_reg_10, :flush]
  port :cfg_sl_thold_2 => [:perv_2to1_reg_10, :din]
  port [:perv_2to1_reg_10, :q] => :cfg_sl_thold_1

  instance :perv_2to1_reg_11, TriPlat28
  port :vdd => [:perv_2to1_reg_11, :vd]
  port :gnd => [:perv_2to1_reg_11, :gd]
  port :clk => [:perv_2to1_reg_11, :clk]
  port :rst => [:perv_2to1_reg_11, :rst]
  port :pc_xu_ccflush_dc => [:perv_2to1_reg_11, :flush]
  port :cfg_slp_sl_thold_2 => [:perv_2to1_reg_11, :din]
  port [:perv_2to1_reg_11, :q] => :cfg_slp_sl_thold_1

  instance :perv_2to1_reg_12, TriPlat28
  port :vdd => [:perv_2to1_reg_12, :vd]
  port :gnd => [:perv_2to1_reg_12, :gd]
  port :clk => [:perv_2to1_reg_12, :clk]
  port :rst => [:perv_2to1_reg_12, :rst]
  port :pc_xu_ccflush_dc => [:perv_2to1_reg_12, :flush]
  port :sg_2 => [:perv_2to1_reg_12, :din]
  port [:perv_2to1_reg_12, :q] => :sg_1

  instance :perv_2to1_reg_13, TriPlat28
  port :vdd => [:perv_2to1_reg_13, :vd]
  port :gnd => [:perv_2to1_reg_13, :gd]
  port :clk => [:perv_2to1_reg_13, :clk]
  port :rst => [:perv_2to1_reg_13, :rst]
  port :pc_xu_ccflush_dc => [:perv_2to1_reg_13, :flush]
  port :fce_2 => [:perv_2to1_reg_13, :din]
  port [:perv_2to1_reg_13, :q] => :fce_1

  instance :perv_1to0_reg_gen_thread_0_perv_1to0_reg_0, TriPlat28
  port :vdd => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_0, :vd]
  port :gnd => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_0, :gd]
  port :clk => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_0, :clk]
  port :rst => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_0, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_0, :flush]
  port :func_slp_sl_thold_1 => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_0, :din]
  port [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_0, :q] => :perv_1to0_reg_gen_thread_0_perv_1to0_reg_0_q

  instance :perv_1to0_reg_gen_thread_0_perv_1to0_reg_1, TriPlat28
  port :vdd => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_1, :vd]
  port :gnd => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_1, :gd]
  port :clk => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_1, :clk]
  port :rst => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_1, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_1, :flush]
  port :func_sl_thold_1 => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_1, :din]
  port [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_1, :q] => :perv_1to0_reg_gen_thread_0_perv_1to0_reg_1_q

  instance :perv_1to0_reg_gen_thread_0_perv_1to0_reg_2, TriPlat28
  port :vdd => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_2, :vd]
  port :gnd => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_2, :gd]
  port :clk => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_2, :clk]
  port :rst => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_2, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_2, :flush]
  port :func_nsl_thold_1 => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_2, :din]
  port [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_2, :q] => :perv_1to0_reg_gen_thread_0_perv_1to0_reg_2_q

  instance :perv_1to0_reg_gen_thread_0_perv_1to0_reg_3, TriPlat28
  port :vdd => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_3, :vd]
  port :gnd => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_3, :gd]
  port :clk => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_3, :clk]
  port :rst => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_3, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_3, :flush]
  port :cfg_sl_thold_1 => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_3, :din]
  port [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_3, :q] => :perv_1to0_reg_gen_thread_0_perv_1to0_reg_3_q

  instance :perv_1to0_reg_gen_thread_0_perv_1to0_reg_4, TriPlat28
  port :vdd => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_4, :vd]
  port :gnd => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_4, :gd]
  port :clk => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_4, :clk]
  port :rst => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_4, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_4, :flush]
  port :sg_1 => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_4, :din]
  port [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_4, :q] => :perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q

  instance :perv_1to0_reg_gen_thread_0_perv_1to0_reg_5, TriPlat28
  port :vdd => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_5, :vd]
  port :gnd => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_5, :gd]
  port :clk => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_5, :clk]
  port :rst => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_5, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_5, :flush]
  port :fce_1 => [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_5, :din]
  port [:perv_1to0_reg_gen_thread_0_perv_1to0_reg_5, :q] => :perv_1to0_reg_gen_thread_0_perv_1to0_reg_5_q

  instance :perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl, TriLcbor
  port :clkoff_dc_b => [:perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl, :clkoff_b]
  port :perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl_thold => [:perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl, :thold]
  port :perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl_sg => [:perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl, :sg]
  port :act_dis => [:perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl, :act_dis]
  port [:perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl, :force_t] => :perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl_force_t
  port [:perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl, :thold_b] => :perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl_thold_b

  instance :perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl, TriLcbor
  port :clkoff_dc_b => [:perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl, :clkoff_b]
  port :perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl_thold => [:perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl, :thold]
  port :perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl_sg => [:perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl, :sg]
  port :act_dis => [:perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl, :act_dis]
  port [:perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl, :force_t] => :perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl_force_t
  port [:perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl, :thold_b] => :perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl_thold_b

  instance :perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl, TriLcbor
  port :clkoff_dc_b => [:perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl, :clkoff_b]
  port :perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_thold => [:perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl, :thold]
  port :perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_sg => [:perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl, :sg]
  port :act_dis => [:perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl, :act_dis]
  port [:perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl, :force_t] => :perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_force_t
  port [:perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl, :thold_b] => :perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_thold_b

  instance :perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl, TriLcbor
  port :clkoff_dc_b => [:perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl, :clkoff_b]
  port :perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_thold => [:perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl, :thold]
  port :perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_sg => [:perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl, :sg]
  port :act_dis => [:perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl, :act_dis]
  port [:perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl, :force_t] => :perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_force_t
  port [:perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl, :thold_b] => :perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_thold_b

  instance :perv_1to0_reg_gen_thread_1_perv_1to0_reg_0, TriPlat28
  port :vdd => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_0, :vd]
  port :gnd => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_0, :gd]
  port :clk => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_0, :clk]
  port :rst => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_0, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_0, :flush]
  port :func_slp_sl_thold_1 => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_0, :din]
  port [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_0, :q] => :perv_1to0_reg_gen_thread_1_perv_1to0_reg_0_q

  instance :perv_1to0_reg_gen_thread_1_perv_1to0_reg_1, TriPlat28
  port :vdd => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_1, :vd]
  port :gnd => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_1, :gd]
  port :clk => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_1, :clk]
  port :rst => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_1, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_1, :flush]
  port :func_sl_thold_1 => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_1, :din]
  port [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_1, :q] => :perv_1to0_reg_gen_thread_1_perv_1to0_reg_1_q

  instance :perv_1to0_reg_gen_thread_1_perv_1to0_reg_2, TriPlat28
  port :vdd => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_2, :vd]
  port :gnd => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_2, :gd]
  port :clk => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_2, :clk]
  port :rst => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_2, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_2, :flush]
  port :func_nsl_thold_1 => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_2, :din]
  port [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_2, :q] => :perv_1to0_reg_gen_thread_1_perv_1to0_reg_2_q

  instance :perv_1to0_reg_gen_thread_1_perv_1to0_reg_3, TriPlat28
  port :vdd => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_3, :vd]
  port :gnd => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_3, :gd]
  port :clk => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_3, :clk]
  port :rst => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_3, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_3, :flush]
  port :cfg_sl_thold_1 => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_3, :din]
  port [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_3, :q] => :perv_1to0_reg_gen_thread_1_perv_1to0_reg_3_q

  instance :perv_1to0_reg_gen_thread_1_perv_1to0_reg_4, TriPlat28
  port :vdd => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_4, :vd]
  port :gnd => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_4, :gd]
  port :clk => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_4, :clk]
  port :rst => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_4, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_4, :flush]
  port :sg_1 => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_4, :din]
  port [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_4, :q] => :perv_1to0_reg_gen_thread_1_perv_1to0_reg_4_q

  instance :perv_1to0_reg_gen_thread_1_perv_1to0_reg_5, TriPlat28
  port :vdd => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_5, :vd]
  port :gnd => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_5, :gd]
  port :clk => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_5, :clk]
  port :rst => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_5, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_5, :flush]
  port :fce_1 => [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_5, :din]
  port [:perv_1to0_reg_gen_thread_1_perv_1to0_reg_5, :q] => :perv_1to0_reg_gen_thread_1_perv_1to0_reg_5_q

  instance :perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl, TriLcbor
  port :clkoff_dc_b => [:perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl, :clkoff_b]
  port :perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl_thold => [:perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl, :thold]
  port :perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl_sg => [:perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl, :sg]
  port :act_dis => [:perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl, :act_dis]
  port [:perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl, :force_t] => :perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl_force_t
  port [:perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl, :thold_b] => :perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl_thold_b

  instance :perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl, TriLcbor
  port :clkoff_dc_b => [:perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl, :clkoff_b]
  port :perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl_thold => [:perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl, :thold]
  port :perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl_sg => [:perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl, :sg]
  port :act_dis => [:perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl, :act_dis]
  port [:perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl, :force_t] => :perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl_force_t
  port [:perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl, :thold_b] => :perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl_thold_b

  instance :perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl, TriLcbor
  port :clkoff_dc_b => [:perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl, :clkoff_b]
  port :perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl_thold => [:perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl, :thold]
  port :perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl_sg => [:perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl, :sg]
  port :act_dis => [:perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl, :act_dis]
  port [:perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl, :force_t] => :perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl_force_t
  port [:perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl, :thold_b] => :perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl_thold_b

  instance :perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl, TriLcbor
  port :clkoff_dc_b => [:perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl, :clkoff_b]
  port :perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl_thold => [:perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl, :thold]
  port :perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl_sg => [:perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl, :sg]
  port :act_dis => [:perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl, :act_dis]
  port [:perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl, :force_t] => :perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl_force_t
  port [:perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl, :thold_b] => :perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl_thold_b

  instance :perv_lcbor_cfg_slp_sl, TriLcbor
  port :clkoff_dc_b => [:perv_lcbor_cfg_slp_sl, :clkoff_b]
  port :cfg_slp_sl_thold_0 => [:perv_lcbor_cfg_slp_sl, :thold]
  port :perv_lcbor_cfg_slp_sl_sg => [:perv_lcbor_cfg_slp_sl, :sg]
  port :act_dis => [:perv_lcbor_cfg_slp_sl, :act_dis]
  port [:perv_lcbor_cfg_slp_sl, :force_t] => :cfg_slp_sl_force
  port [:perv_lcbor_cfg_slp_sl, :thold_b] => :cfg_slp_sl_thold_0_b

  instance :perv_lcbor_func_slp_nsl, TriLcbor
  port :clkoff_dc_b => [:perv_lcbor_func_slp_nsl, :clkoff_b]
  port :func_slp_nsl_thold_0 => [:perv_lcbor_func_slp_nsl, :thold]
  port :perv_lcbor_func_slp_nsl_sg => [:perv_lcbor_func_slp_nsl, :sg]
  port :act_dis => [:perv_lcbor_func_slp_nsl, :act_dis]
  port [:perv_lcbor_func_slp_nsl, :force_t] => :func_slp_nsl_force
  port [:perv_lcbor_func_slp_nsl, :thold_b] => :func_slp_nsl_thold_0_b

  instance :perv_1to0_reg_0, TriPlat28
  port :vdd => [:perv_1to0_reg_0, :vd]
  port :gnd => [:perv_1to0_reg_0, :gd]
  port :clk => [:perv_1to0_reg_0, :clk]
  port :rst => [:perv_1to0_reg_0, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_0, :flush]
  port :abst_sl_thold_1 => [:perv_1to0_reg_0, :din]
  port [:perv_1to0_reg_0, :q] => :abst_sl_thold_0

  instance :perv_1to0_reg_1, TriPlat28
  port :vdd => [:perv_1to0_reg_1, :vd]
  port :gnd => [:perv_1to0_reg_1, :gd]
  port :clk => [:perv_1to0_reg_1, :clk]
  port :rst => [:perv_1to0_reg_1, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_1, :flush]
  port :ary_nsl_thold_1 => [:perv_1to0_reg_1, :din]
  port [:perv_1to0_reg_1, :q] => :ary_nsl_thold_0

  instance :perv_1to0_reg_2, TriPlat28
  port :vdd => [:perv_1to0_reg_2, :vd]
  port :gnd => [:perv_1to0_reg_2, :gd]
  port :clk => [:perv_1to0_reg_2, :clk]
  port :rst => [:perv_1to0_reg_2, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_2, :flush]
  port :time_sl_thold_1 => [:perv_1to0_reg_2, :din]
  port [:perv_1to0_reg_2, :q] => :time_sl_thold_0

  instance :perv_1to0_reg_3, TriPlat28
  port :vdd => [:perv_1to0_reg_3, :vd]
  port :gnd => [:perv_1to0_reg_3, :gd]
  port :clk => [:perv_1to0_reg_3, :clk]
  port :rst => [:perv_1to0_reg_3, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_3, :flush]
  port :repr_sl_thold_1 => [:perv_1to0_reg_3, :din]
  port [:perv_1to0_reg_3, :q] => :repr_sl_thold_0

  instance :perv_1to0_reg_4, TriPlat28
  port :vdd => [:perv_1to0_reg_4, :vd]
  port :gnd => [:perv_1to0_reg_4, :gd]
  port :clk => [:perv_1to0_reg_4, :clk]
  port :rst => [:perv_1to0_reg_4, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_4, :flush]
  port :gptr_sl_thold_1 => [:perv_1to0_reg_4, :din]
  port [:perv_1to0_reg_4, :q] => :gptr_sl_thold_0

  instance :perv_1to0_reg_5, TriPlat28
  port :vdd => [:perv_1to0_reg_5, :vd]
  port :gnd => [:perv_1to0_reg_5, :gd]
  port :clk => [:perv_1to0_reg_5, :clk]
  port :rst => [:perv_1to0_reg_5, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_5, :flush]
  port :bolt_sl_thold_1 => [:perv_1to0_reg_5, :din]
  port [:perv_1to0_reg_5, :q] => :bolt_sl_thold_0

  instance :perv_1to0_reg_6, TriPlat28
  port :vdd => [:perv_1to0_reg_6, :vd]
  port :gnd => [:perv_1to0_reg_6, :gd]
  port :clk => [:perv_1to0_reg_6, :clk]
  port :rst => [:perv_1to0_reg_6, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_6, :flush]
  port :func_slp_nsl_thold_1 => [:perv_1to0_reg_6, :din]
  port [:perv_1to0_reg_6, :q] => :func_slp_nsl_thold_0

  instance :perv_1to0_reg_7, TriPlat28
  port :vdd => [:perv_1to0_reg_7, :vd]
  port :gnd => [:perv_1to0_reg_7, :gd]
  port :clk => [:perv_1to0_reg_7, :clk]
  port :rst => [:perv_1to0_reg_7, :rst]
  port :pc_xu_ccflush_dc => [:perv_1to0_reg_7, :flush]
  port :cfg_slp_sl_thold_1 => [:perv_1to0_reg_7, :din]
  port [:perv_1to0_reg_7, :q] => :cfg_slp_sl_thold_0

  instance :perv_lcbor_abst_sl, TriLcbor
  port :clkoff_dc_b => [:perv_lcbor_abst_sl, :clkoff_b]
  port :abst_sl_thold_0 => [:perv_lcbor_abst_sl, :thold]
  port :perv_lcbor_abst_sl_sg => [:perv_lcbor_abst_sl, :sg]
  port :act_dis => [:perv_lcbor_abst_sl, :act_dis]
  port [:perv_lcbor_abst_sl, :force_t] => :abst_sl_force
  port [:perv_lcbor_abst_sl, :thold_b] => :abst_sl_thold_0_b

  behavior do
    act_dis <= lit(0, width: 1)
    iu_xu_nia <= iu_xu_nia_t0
    iu_xu_esr <= iu_xu_esr_t0
    iu_xu_mcsr <= iu_xu_mcsr_t0
    iu_xu_dbsr <= iu_xu_dbsr_t0
    iu_xu_dear <= iu_xu_dear_t0
    xu_iu_rest_ifar_t0 <= int_rest_ifar_q_0
    spr_dvc1_t0 <= spr_dvc1
    spr_dvc2_t0 <= spr_dvc2
    spr_epcr_extgs <= tspr_epcr_extgs
    spr_epcr_icm <= tspr_epcr_icm
    spr_epcr_gicm <= tspr_epcr_gicm
    spr_msr_de <= tspr_msr_de
    spr_msr_pr <= tspr_msr_pr
    spr_msr_is <= tspr_msr_is
    spr_msr_cm <= tspr_msr_cm
    spr_msr_gs <= tspr_msr_gs
    spr_msr_ee <= tspr_msr_ee
    spr_msr_ce <= tspr_msr_ce
    spr_msr_me <= tspr_msr_me
    spr_msr_fe0 <= tspr_msr_fe0
    spr_msr_fe1 <= tspr_msr_fe1
    xu_iu_fp_precise <= tspr_fp_precise
    reset_1_request_d <= reduce_or(reset_1_request)
    reset_2_request_d <= reduce_or(reset_2_request)
    reset_3_request_d <= reduce_or(reset_3_request)
    reset_wd_request_d <= reduce_or(reset_wd_request)
    ac_tc_reset_1_request <= reset_1_request_q
    ac_tc_reset_2_request <= reset_2_request_q
    ac_tc_reset_3_request <= reset_3_request_q
    ac_tc_reset_wd_request <= reset_wd_request_q
    spr_xucr0_clkg_ctl <= cspr_xucr0_clkg_ctl[4..1]
    ex2_spr_wd <= xu_spr_ex2_rs1
    spr_ccr2_en_pc <= cspr_ccr2_en_pc
    spr_ccr4_en_dnh <= cspr_ccr4_en_dnh
    flush <= (cp_flush | xu_spr_ord_flush.replicate(1))
    dbg_group0 <= lit(0, width: 32)
    dbg_group1 <= lit(0, width: 32)
    dbg_group2 <= lit(0, width: 32)
    dbg_group3 <= lit(0, width: 32)
    spr_debug_data_out <= debug_data_out_q
    ccfg_sl_force <= cfg_sl_force
    ccfg_sl_thold_0_b <= cfg_sl_thold_0_b
    dcfg_sl_force <= cfg_sl_force
    dcfg_sl_thold_0_b <= cfg_sl_thold_0_b
    bcfg_sl_force <= perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl_force_t
    bcfg_sl_thold_0_b <= perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl_thold_b
    bcfg_slp_sl_force <= cfg_slp_sl_force
    bcfg_slp_sl_thold_0_b <= cfg_slp_sl_thold_0_b
    ccfg_slp_sl_force <= cfg_slp_sl_force
    ccfg_slp_sl_thold_0_b <= cfg_slp_sl_thold_0_b
    so_force <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    abst_so_thold_0_b <= (~abst_sl_thold_0)
    bcfg_so_thold_0_b <= (~perv_1to0_reg_gen_thread_0_perv_1to0_reg_3_q)
    ccfg_so_thold_0_b <= (~perv_1to0_reg_gen_thread_0_perv_1to0_reg_3_q)
    dcfg_so_thold_0_b <= (~perv_1to0_reg_gen_thread_0_perv_1to0_reg_3_q)
    time_so_thold_0_b <= (~time_sl_thold_0)
    repr_so_thold_0_b <= (~repr_sl_thold_0)
    gptr_so_thold_0_b <= (~gptr_sl_thold_0)
    func_so_thold_0_b <= (~perv_1to0_reg_gen_thread_0_perv_1to0_reg_1_q)
    func_scan_out <= mux((an_ac_scan_dis_dc_b == lit(1, width: 1)), func_scan_gate_out, lit(0, width: 3))
    _siv_1 = cat(
      reset_2_request_latch_scout, reset_3_request_latch_scout, reset_wd_request_latch_scout,
      int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_scout, trace_bus_enable_latch_scout,
      debug_mux_ctrls_latch_scout, debug_data_out_latch_scout, sov_0_0
    )
    siv <= cat(_siv_1, func_scan_rpwr_in[0])
    _siv_abst_2 = cat(
      xu_spr_aspr_abst_scan_out, abist_g8t_wenb_latch_scout, abist_waddr_0_latch_scout,
      abist_di_0_latch_scout, abist_g8t1p_renb_0_latch_scout, abist_raddr_0_latch_scout,
      abist_wl32_comp_ena_latch_scout, abist_g8t_dcomp_latch_scout, abist_g8t_bw_1_latch_scout,
      abist_g8t_bw_0_latch_scout, abst_scan_out_latch_scout
    )
    siv_abst <= cat(_siv_abst_2, abst_scan_in)
    abst_scan_out <= (abst_scan_in_latch_scout & an_ac_scan_dis_dc_b)
    siv_bcfg <= cat(cat(xu_spr_cspr_bcfg_scan_out, bcfg_scan_out_latch_scout), bcfg_scan_in)
    bcfg_scan_out <= (bcfg_scan_in_latch_scout & an_ac_scan_dis_dc_b)
    _siv_ccfg_3 = cat(
      xu_spr_cspr_ccfg_scan_out, threads_thread_0_xu_spr_tspr_ccfg_scan_out,
      ccfg_scan_out_latch_scout
    )
    siv_ccfg <= cat(_siv_ccfg_3, ccfg_scan_in)
    ccfg_scan_out <= (ccfg_scan_in_latch_scout & an_ac_scan_dis_dc_b)
    _siv_dcfg_4 = cat(
      xu_spr_cspr_dcfg_scan_out, threads_thread_0_xu_spr_tspr_dcfg_scan_out,
      dcfg_scan_out_latch_scout
    )
    siv_dcfg <= cat(_siv_dcfg_4, dcfg_scan_in)
    dcfg_scan_out <= (dcfg_scan_in_latch_scout & an_ac_scan_dis_dc_b)
    siv_time <= cat(cat(xu_spr_aspr_time_scan_out, time_scan_out_latch_scout), time_scan_in)
    time_scan_out <= (time_scan_in_latch_scout & an_ac_scan_dis_dc_b)
    siv_repr <= cat(cat(xu_spr_aspr_repr_scan_out, repr_scan_out_latch_scout), repr_scan_in)
    repr_scan_out <= (repr_scan_in_latch_scout & an_ac_scan_dis_dc_b)
    siv_gptr <= cat(cat(lcbctrl_g8t_scan_out, gptr_scan_out_latch_scout), gptr_scan_in)
    gptr_scan_out <= (gptr_scan_in_latch_scout & an_ac_scan_dis_dc_b)
    xu_spr_cspr_ccfg_sl_force <= ccfg_sl_force[1]
    xu_spr_cspr_ccfg_sl_thold_0_b <= ccfg_sl_thold_0_b[1]
    xu_spr_cspr_dcfg_sl_force <= dcfg_sl_force[1]
    xu_spr_cspr_dcfg_sl_thold_0_b <= dcfg_sl_thold_0_b[1]
    xu_spr_cspr_func_sl_force <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl_force_t
    xu_spr_cspr_func_sl_thold_0_b <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl_thold_b
    xu_spr_cspr_func_slp_sl_force <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_force_t
    xu_spr_cspr_func_slp_sl_thold_0_b <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_thold_b
    xu_spr_cspr_func_nsl_force <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_force_t
    xu_spr_cspr_func_nsl_thold_0_b <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_thold_b
    xu_spr_cspr_sg_0 <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    xu_spr_cspr_scan_in <= cat(func_scan_rpwr_in[1], func_scan_rpwr_in[0])
    xu_spr_cspr_bcfg_scan_in <= bcfg_scan_out_latch_scout
    xu_spr_cspr_ccfg_scan_in <= threads_thread_0_xu_spr_tspr_ccfg_scan_out
    xu_spr_cspr_dcfg_scan_in <= threads_thread_0_xu_spr_tspr_dcfg_scan_out
    ac_tc_machine_check <= threads_thread_0_xu_spr_tspr_ac_tc_machine_check
    threads_thread_0_xu_spr_tspr_ccfg_sl_force <= ccfg_sl_force[0]
    threads_thread_0_xu_spr_tspr_ccfg_sl_thold_0_b <= ccfg_sl_thold_0_b[0]
    threads_thread_0_xu_spr_tspr_dcfg_sl_force <= dcfg_sl_force[0]
    threads_thread_0_xu_spr_tspr_dcfg_sl_thold_0_b <= dcfg_sl_thold_0_b[0]
    threads_thread_0_xu_spr_tspr_func_sl_force <= perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl_force_t
    threads_thread_0_xu_spr_tspr_func_sl_thold_0_b <= perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl_thold_b
    threads_thread_0_xu_spr_tspr_func_slp_sl_force <= perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl_force_t
    threads_thread_0_xu_spr_tspr_func_slp_sl_thold_0_b <= perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl_thold_b
    threads_thread_0_xu_spr_tspr_func_nsl_force <= perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl_force_t
    threads_thread_0_xu_spr_tspr_func_nsl_thold_0_b <= perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl_thold_b
    threads_thread_0_xu_spr_tspr_sg_0 <= perv_1to0_reg_gen_thread_1_perv_1to0_reg_4_q
    threads_thread_0_xu_spr_tspr_scan_in <= func_scan_rpwr_in[2]
    threads_thread_0_xu_spr_tspr_ccfg_scan_in <= ccfg_scan_out_latch_scout
    threads_thread_0_xu_spr_tspr_dcfg_scan_in <= dcfg_scan_out_latch_scout
    tspr_cspr_ex3_tspr_rt <= threads_thread_0_xu_spr_tspr_tspr_cspr_ex3_tspr_rt
    tspr_cspr_illeg_mtspr_b <= threads_thread_0_xu_spr_tspr_tspr_cspr_illeg_mtspr_b
    tspr_cspr_illeg_mfspr_b <= threads_thread_0_xu_spr_tspr_tspr_cspr_illeg_mfspr_b
    tspr_cspr_hypv_mtspr <= threads_thread_0_xu_spr_tspr_tspr_cspr_hypv_mtspr
    tspr_cspr_hypv_mfspr <= threads_thread_0_xu_spr_tspr_tspr_cspr_hypv_mfspr
    xu_iu_dbsr_ide <= threads_thread_0_xu_spr_tspr_xu_iu_dbsr_ide
    int_rest_act <= threads_thread_0_xu_spr_tspr_int_rest_act
    int_rest_ifar_d_0 <= threads_thread_0_xu_spr_tspr_int_rest_ifar
    xu_iu_external_mchk <= threads_thread_0_xu_spr_tspr_xu_iu_external_mchk
    xu_iu_ext_interrupt <= threads_thread_0_xu_spr_tspr_xu_iu_ext_interrupt
    xu_iu_dec_interrupt <= threads_thread_0_xu_spr_tspr_xu_iu_dec_interrupt
    xu_iu_udec_interrupt <= threads_thread_0_xu_spr_tspr_xu_iu_udec_interrupt
    xu_iu_perf_interrupt <= threads_thread_0_xu_spr_tspr_xu_iu_perf_interrupt
    xu_iu_fit_interrupt <= threads_thread_0_xu_spr_tspr_xu_iu_fit_interrupt
    xu_iu_crit_interrupt <= threads_thread_0_xu_spr_tspr_xu_iu_crit_interrupt
    xu_iu_wdog_interrupt <= threads_thread_0_xu_spr_tspr_xu_iu_wdog_interrupt
    xu_iu_gwdog_interrupt <= threads_thread_0_xu_spr_tspr_xu_iu_gwdog_interrupt
    xu_iu_gfit_interrupt <= threads_thread_0_xu_spr_tspr_xu_iu_gfit_interrupt
    xu_iu_gdec_interrupt <= threads_thread_0_xu_spr_tspr_xu_iu_gdec_interrupt
    tspr_cspr_pm_wake_up <= threads_thread_0_xu_spr_tspr_tspr_cspr_pm_wake_up
    tspr_cspr_async_int <= threads_thread_0_xu_spr_tspr_tspr_cspr_async_int
    tspr_cspr_ex2_np1_flush <= threads_thread_0_xu_spr_tspr_tspr_cspr_ex2_np1_flush
    tspr_cspr_gpir_match <= threads_thread_0_xu_spr_tspr_tspr_cspr_gpir_match
    xu_iu_iac1_en <= threads_thread_0_xu_spr_tspr_xu_iu_iac1_en
    xu_iu_iac2_en <= threads_thread_0_xu_spr_tspr_xu_iu_iac2_en
    xu_iu_iac3_en <= threads_thread_0_xu_spr_tspr_xu_iu_iac3_en
    xu_iu_iac4_en <= threads_thread_0_xu_spr_tspr_xu_iu_iac4_en
    tspr_cspr_freeze_timers <= threads_thread_0_xu_spr_tspr_tspr_cspr_freeze_timers
    xu_iu_single_instr_mode <= threads_thread_0_xu_spr_tspr_xu_iu_single_instr_mode
    xu_iu_raise_iss_pri <= threads_thread_0_xu_spr_tspr_xu_iu_raise_iss_pri
    xu_pc_stop_dnh_instr <= threads_thread_0_xu_spr_tspr_xu_pc_stop_dnh_instr
    tspr_cspr_lldet <= threads_thread_0_xu_spr_tspr_tspr_cspr_lldet
    tspr_cspr_llpulse <= threads_thread_0_xu_spr_tspr_tspr_cspr_llpulse
    xu_pc_err_llbust_attempt <= threads_thread_0_xu_spr_tspr_xu_pc_err_llbust_attempt
    xu_pc_err_llbust_failed <= threads_thread_0_xu_spr_tspr_xu_pc_err_llbust_failed
    reset_1_request <= threads_thread_0_xu_spr_tspr_reset_1_request
    reset_2_request <= threads_thread_0_xu_spr_tspr_reset_2_request
    reset_3_request <= threads_thread_0_xu_spr_tspr_reset_3_request
    reset_wd_request <= threads_thread_0_xu_spr_tspr_reset_wd_request
    xu_pc_err_wdt_reset <= threads_thread_0_xu_spr_tspr_xu_pc_err_wdt_reset
    xu_pc_perfmon_alert <= threads_thread_0_xu_spr_tspr_xu_pc_perfmon_alert
    tspr_epcr_icm <= threads_thread_0_xu_spr_tspr_tspr_epcr_icm
    tspr_epcr_gicm <= threads_thread_0_xu_spr_tspr_tspr_epcr_gicm
    tspr_msr_de <= threads_thread_0_xu_spr_tspr_tspr_msr_de
    tspr_msr_cm <= threads_thread_0_xu_spr_tspr_tspr_msr_cm
    tspr_msr_pr <= threads_thread_0_xu_spr_tspr_tspr_msr_pr
    tspr_msr_is <= threads_thread_0_xu_spr_tspr_tspr_msr_is
    tspr_msr_gs <= threads_thread_0_xu_spr_tspr_tspr_msr_gs
    tspr_msr_ee <= threads_thread_0_xu_spr_tspr_tspr_msr_ee
    tspr_msr_ce <= threads_thread_0_xu_spr_tspr_tspr_msr_ce
    tspr_msr_me <= threads_thread_0_xu_spr_tspr_tspr_msr_me
    tspr_msr_fe0 <= threads_thread_0_xu_spr_tspr_tspr_msr_fe0
    tspr_msr_fe1 <= threads_thread_0_xu_spr_tspr_tspr_msr_fe1
    tspr_fp_precise <= threads_thread_0_xu_spr_tspr_tspr_fp_precise
    tspr_epcr_extgs <= threads_thread_0_xu_spr_tspr_tspr_epcr_extgs
    threads_thread_0_xu_spr_tspr_cspr_xucr0_clkg_ctl <= cspr_xucr0_clkg_ctl[0]
    spr_dvc1 <= threads_thread_0_xu_spr_tspr_spr_dvc1
    spr_dvc2 <= threads_thread_0_xu_spr_tspr_spr_dvc2
    spr_dbcr0_idm <= threads_thread_0_xu_spr_tspr_spr_dbcr0_idm
    spr_dbcr0_icmp <= threads_thread_0_xu_spr_tspr_spr_dbcr0_icmp
    spr_dbcr0_brt <= threads_thread_0_xu_spr_tspr_spr_dbcr0_brt
    spr_dbcr0_irpt <= threads_thread_0_xu_spr_tspr_spr_dbcr0_irpt
    spr_dbcr0_trap <= threads_thread_0_xu_spr_tspr_spr_dbcr0_trap
    spr_dbcr0_dac1 <= threads_thread_0_xu_spr_tspr_spr_dbcr0_dac1
    spr_dbcr0_dac2 <= threads_thread_0_xu_spr_tspr_spr_dbcr0_dac2
    spr_dbcr0_ret <= threads_thread_0_xu_spr_tspr_spr_dbcr0_ret
    spr_dbcr0_dac3 <= threads_thread_0_xu_spr_tspr_spr_dbcr0_dac3
    spr_dbcr0_dac4 <= threads_thread_0_xu_spr_tspr_spr_dbcr0_dac4
    spr_dbcr1_iac12m <= threads_thread_0_xu_spr_tspr_spr_dbcr1_iac12m
    spr_dbcr1_iac34m <= threads_thread_0_xu_spr_tspr_spr_dbcr1_iac34m
    spr_epcr_dtlbgs <= threads_thread_0_xu_spr_tspr_spr_epcr_dtlbgs
    spr_epcr_itlbgs <= threads_thread_0_xu_spr_tspr_spr_epcr_itlbgs
    spr_epcr_dsigs <= threads_thread_0_xu_spr_tspr_spr_epcr_dsigs
    spr_epcr_isigs <= threads_thread_0_xu_spr_tspr_spr_epcr_isigs
    spr_epcr_duvd <= threads_thread_0_xu_spr_tspr_spr_epcr_duvd
    spr_epcr_dgtmi <= threads_thread_0_xu_spr_tspr_spr_epcr_dgtmi
    xu_mm_spr_epcr_dmiuh <= threads_thread_0_xu_spr_tspr_xu_mm_spr_epcr_dmiuh
    spr_msr_ucle <= threads_thread_0_xu_spr_tspr_spr_msr_ucle
    spr_msr_spv <= threads_thread_0_xu_spr_tspr_spr_msr_spv
    spr_msr_fp <= threads_thread_0_xu_spr_tspr_spr_msr_fp
    spr_msr_ds <= threads_thread_0_xu_spr_tspr_spr_msr_ds
    spr_msrp_uclep <= threads_thread_0_xu_spr_tspr_spr_msrp_uclep
    tspr_debug <= threads_thread_0_xu_spr_tspr_tspr_debug
    xu_spr_aspr_sg_0 <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    xu_spr_aspr_abst_scan_in <= abist_g8t_wenb_latch_scout
    xu_spr_aspr_time_scan_in <= time_scan_out_latch_scout
    xu_spr_aspr_repr_scan_in <= repr_scan_out_latch_scout
    xu_debug_mux_coretrace_ctrls_in <= lit(0, width: 4)
    reset_1_request_latch_act <= lit(1, width: 1)
    reset_1_request_latch_force_t <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_force_t
    reset_1_request_latch_thold_b <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_thold_b
    reset_1_request_latch_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    reset_1_request_latch_scin <= reset_2_request_latch_scout
    reset_2_request_latch_act <= lit(1, width: 1)
    reset_2_request_latch_force_t <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_force_t
    reset_2_request_latch_thold_b <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_thold_b
    reset_2_request_latch_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    reset_2_request_latch_scin <= reset_3_request_latch_scout
    reset_3_request_latch_act <= lit(1, width: 1)
    reset_3_request_latch_force_t <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_force_t
    reset_3_request_latch_thold_b <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_thold_b
    reset_3_request_latch_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    reset_3_request_latch_scin <= reset_wd_request_latch_scout
    reset_wd_request_latch_act <= lit(1, width: 1)
    reset_wd_request_latch_force_t <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_force_t
    reset_wd_request_latch_thold_b <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_thold_b
    reset_wd_request_latch_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    reset_wd_request_latch_scin <= int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_scout[61]
    int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_force_t <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl_force_t
    int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_thold_b <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl_thold_b
    int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_scin <= cat(
      int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_scout[60..0], trace_bus_enable_latch_scout
    )
    int_rest_ifar_q_0 <= int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_dout
    trace_bus_enable_latch_act <= lit(1, width: 1)
    trace_bus_enable_latch_force_t <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_force_t
    trace_bus_enable_latch_thold_b <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_thold_b
    trace_bus_enable_latch_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    trace_bus_enable_latch_scin <= debug_mux_ctrls_latch_scout[10]
    debug_mux_ctrls_latch_force_t <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_force_t
    debug_mux_ctrls_latch_thold_b <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_thold_b
    debug_mux_ctrls_latch_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    debug_mux_ctrls_latch_scin <= cat(debug_mux_ctrls_latch_scout[9..0], debug_data_out_latch_scout[31])
    debug_data_out_latch_force_t <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_force_t
    debug_data_out_latch_thold_b <= perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_thold_b
    debug_data_out_latch_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    debug_data_out_latch_scin <= cat(debug_data_out_latch_scout[30..0], sov_0_0)
    abist_g8t_wenb_latch_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    abist_g8t_wenb_latch_scin <= abist_waddr_0_latch_scout[5]
    abist_waddr_0_latch_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    abist_waddr_0_latch_scin <= cat(abist_waddr_0_latch_scout[4..0], abist_di_0_latch_scout[3])
    abist_di_0_latch_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    abist_di_0_latch_scin <= cat(abist_di_0_latch_scout[2..0], abist_g8t1p_renb_0_latch_scout)
    abist_g8t1p_renb_0_latch_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    abist_g8t1p_renb_0_latch_scin <= abist_raddr_0_latch_scout[5]
    abist_raddr_0_latch_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    abist_raddr_0_latch_scin <= cat(abist_raddr_0_latch_scout[4..0], abist_wl32_comp_ena_latch_scout)
    abist_wl32_comp_ena_latch_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    abist_wl32_comp_ena_latch_scin <= abist_g8t_dcomp_latch_scout[3]
    abist_g8t_dcomp_latch_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    abist_g8t_dcomp_latch_scin <= cat(abist_g8t_dcomp_latch_scout[2..0], abist_g8t_bw_1_latch_scout)
    abist_g8t_bw_1_latch_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    abist_g8t_bw_1_latch_scin <= abist_g8t_bw_0_latch_scout
    abist_g8t_bw_0_latch_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    abist_g8t_bw_0_latch_scin <= abst_scan_out_latch_scout
    abst_scan_in_latch_scin <= xu_spr_aspr_abst_scan_out
    abst_scan_out_latch_scin <= abst_scan_in
    bcfg_scan_in_latch_scin <= xu_spr_cspr_bcfg_scan_out
    bcfg_scan_out_latch_scin <= bcfg_scan_in
    ccfg_scan_in_latch_scin <= xu_spr_cspr_ccfg_scan_out
    ccfg_scan_out_latch_scin <= ccfg_scan_in
    dcfg_scan_in_latch_scin <= xu_spr_cspr_dcfg_scan_out
    dcfg_scan_out_latch_scin <= dcfg_scan_in
    time_scan_in_latch_scin <= xu_spr_aspr_time_scan_out
    time_scan_out_latch_scin <= time_scan_in
    repr_scan_in_latch_scin <= xu_spr_aspr_repr_scan_out
    repr_scan_out_latch_scin <= repr_scan_in
    gptr_scan_in_latch_delay_lclkr <= lit(1, width: 1)
    gptr_scan_in_latch_scin <= lcbctrl_g8t_scan_out
    gptr_scan_out_latch_delay_lclkr <= lit(1, width: 1)
    gptr_scan_out_latch_scin <= gptr_scan_in
    lcbctrl_g8t_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    lcbctrl_g8t_scan_in <= gptr_scan_out_latch_scout
    g8t_delay_lclkr_dc <= lcbctrl_g8t_delay_lclkr_dc
    g8t_mpw1_dc_b <= lcbctrl_g8t_mpw1_dc_b
    perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl_thold <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_3_q
    perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl_thold <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_1_q
    perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_thold <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_0_q
    perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_thold <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_2_q
    perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_5_q
    perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl_thold <= perv_1to0_reg_gen_thread_1_perv_1to0_reg_3_q
    perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl_sg <= perv_1to0_reg_gen_thread_1_perv_1to0_reg_4_q
    perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl_thold <= perv_1to0_reg_gen_thread_1_perv_1to0_reg_1_q
    perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl_sg <= perv_1to0_reg_gen_thread_1_perv_1to0_reg_4_q
    perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl_thold <= perv_1to0_reg_gen_thread_1_perv_1to0_reg_0_q
    perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl_sg <= perv_1to0_reg_gen_thread_1_perv_1to0_reg_4_q
    perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl_thold <= perv_1to0_reg_gen_thread_1_perv_1to0_reg_2_q
    perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl_sg <= perv_1to0_reg_gen_thread_1_perv_1to0_reg_5_q
    perv_lcbor_cfg_slp_sl_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    perv_lcbor_func_slp_nsl_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_5_q
    perv_lcbor_abst_sl_sg <= perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q
    func_scan_rpwr_out_0_0 <= reset_1_request_latch_scout
    func_scan_rpwr_out_1_1 <= xu_spr_cspr_scan_out[1]
    func_scan_rpwr_out <= cat(threads_thread_0_xu_spr_tspr_scan_out, func_scan_rpwr_out_1_1, func_scan_rpwr_out_0_0)
    sov_0_0 <= xu_spr_cspr_scan_out[0]
    sov <= cat(
      reset_1_request_latch_scout, reset_2_request_latch_scout, reset_3_request_latch_scout,
      reset_wd_request_latch_scout, int_rest_ifar_latch_gen_thread_0_int_rest_ifar_latch_scout,
      trace_bus_enable_latch_scout, debug_mux_ctrls_latch_scout, debug_data_out_latch_scout, sov_0_0
    )
    sov_bcfg <= cat(bcfg_scan_in_latch_scout, xu_spr_cspr_bcfg_scan_out, bcfg_scan_out_latch_scout)
    sov_ccfg <= cat(
      ccfg_scan_in_latch_scout, xu_spr_cspr_ccfg_scan_out, threads_thread_0_xu_spr_tspr_ccfg_scan_out,
      ccfg_scan_out_latch_scout
    )
    sov_dcfg <= cat(
      dcfg_scan_in_latch_scout, xu_spr_cspr_dcfg_scan_out, threads_thread_0_xu_spr_tspr_dcfg_scan_out,
      dcfg_scan_out_latch_scout
    )
    sov_abst <= cat(
      abst_scan_in_latch_scout, xu_spr_aspr_abst_scan_out, abist_g8t_wenb_latch_scout,
      abist_waddr_0_latch_scout, abist_di_0_latch_scout, abist_g8t1p_renb_0_latch_scout,
      abist_raddr_0_latch_scout, abist_wl32_comp_ena_latch_scout, abist_g8t_dcomp_latch_scout,
      abist_g8t_bw_1_latch_scout, abist_g8t_bw_0_latch_scout, abst_scan_out_latch_scout
    )
    sov_time <= cat(time_scan_in_latch_scout, xu_spr_aspr_time_scan_out, time_scan_out_latch_scout)
    sov_repr <= cat(repr_scan_in_latch_scout, xu_spr_aspr_repr_scan_out, repr_scan_out_latch_scout)
    sov_gptr <= cat(gptr_scan_in_latch_scout, lcbctrl_g8t_scan_out, gptr_scan_out_latch_scout)
    func_slp_sl_thold_0 <= cat(perv_1to0_reg_gen_thread_0_perv_1to0_reg_0_q, perv_1to0_reg_gen_thread_1_perv_1to0_reg_0_q)
    func_sl_thold_0 <= cat(perv_1to0_reg_gen_thread_0_perv_1to0_reg_1_q, perv_1to0_reg_gen_thread_1_perv_1to0_reg_1_q)
    func_nsl_thold_0 <= cat(perv_1to0_reg_gen_thread_0_perv_1to0_reg_2_q, perv_1to0_reg_gen_thread_1_perv_1to0_reg_2_q)
    cfg_sl_thold_0 <= cat(perv_1to0_reg_gen_thread_0_perv_1to0_reg_3_q, perv_1to0_reg_gen_thread_1_perv_1to0_reg_3_q)
    sg_0 <= cat(perv_1to0_reg_gen_thread_0_perv_1to0_reg_4_q, perv_1to0_reg_gen_thread_1_perv_1to0_reg_4_q)
    fce_0 <= cat(perv_1to0_reg_gen_thread_0_perv_1to0_reg_5_q, perv_1to0_reg_gen_thread_1_perv_1to0_reg_5_q)
    cfg_sl_force <= cat(
      perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl_force_t,
      perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl_force_t
    )
    cfg_sl_thold_0_b <= cat(
      perv_1to0_reg_gen_thread_0_perv_lcbor_cfg_sl_thold_b,
      perv_1to0_reg_gen_thread_1_perv_lcbor_cfg_sl_thold_b
    )
    func_sl_force <= cat(
      perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl_force_t,
      perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl_force_t
    )
    func_sl_thold_0_b <= cat(
      perv_1to0_reg_gen_thread_0_perv_lcbor_func_sl_thold_b,
      perv_1to0_reg_gen_thread_1_perv_lcbor_func_sl_thold_b
    )
    func_slp_sl_force <= cat(
      perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_force_t,
      perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl_force_t
    )
    func_slp_sl_thold_0_b <= cat(
      perv_1to0_reg_gen_thread_0_perv_lcbor_func_slp_sl_thold_b,
      perv_1to0_reg_gen_thread_1_perv_lcbor_func_slp_sl_thold_b
    )
    func_nsl_force <= cat(
      perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_force_t,
      perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl_force_t
    )
    func_nsl_thold_0_b <= cat(
      perv_1to0_reg_gen_thread_0_perv_lcbor_func_nsl_thold_b,
      perv_1to0_reg_gen_thread_1_perv_lcbor_func_nsl_thold_b
    )
  end
end
