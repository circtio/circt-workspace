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
# //  Description:  XU SPR - per thread register slice
# //
# //*****************************************************************************

# dev/verilog/work/xu_spr_tspr.v:35 (fixed configuration)
class XuSprTspr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu_spr_tspr"
  end

  MSRP_UCLEP = 62
  MSR_GS = 51
  MSR_UCLE = 52
  MSRP_DEP = 63
  MSR_DE = 60
  MSR_CM = 50
  MSR_SPV = 53
  MSR_FE0 = 59
  MSR_FE1 = 61
  MSR_DS = 63
  MSR_CE = 54
  MSR_EE = 55
  MSR_PR = 56
  MSR_FP = 57
  MSR_ME = 58
  DWR = 0
  DX = 0
  DEX2 = 0
  DEX3 = 0

  input :clk
  input :rst
  input :an_ac_ext_interrupt
  input :an_ac_crit_interrupt
  input :an_ac_perf_interrupt
  input :an_ac_hang_pulse
  output :ac_tc_machine_check
  input :an_ac_external_mchk
  input :instr_trace_mode
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :ccfg_sl_force
  input :ccfg_sl_thold_0_b
  input :dcfg_sl_force
  input :dcfg_sl_thold_0_b
  input :func_sl_force
  input :func_sl_thold_0_b
  input :func_slp_sl_force
  input :func_slp_sl_thold_0_b
  input :func_nsl_force
  input :func_nsl_thold_0_b
  input :sg_0
  input :scan_in
  output :scan_out
  input :ccfg_scan_in
  output :ccfg_scan_out
  input :dcfg_scan_in
  output :dcfg_scan_out
  input :cspr_tspr_rf1_act
  input :cspr_tspr_ex1_instr, width: 32
  input :cspr_tspr_ex2_tid
  output :tspr_cspr_ex3_tspr_rt, width: 64
  input :ex2_spr_wd, width: 64
  input :ex3_spr_we
  input :cspr_tspr_dec_dbg_dis
  output :tspr_cspr_illeg_mtspr_b
  output :tspr_cspr_illeg_mfspr_b
  output :tspr_cspr_hypv_mtspr
  output :tspr_cspr_hypv_mfspr
  input :iu_xu_rfi
  input :iu_xu_rfgi
  input :iu_xu_rfci
  input :iu_xu_rfmci
  input :iu_xu_act
  input :iu_xu_int
  input :iu_xu_gint
  input :iu_xu_cint
  input :iu_xu_mcint
  input :iu_xu_nia, width: 62
  input :iu_xu_esr, width: 17
  input :iu_xu_mcsr, width: 15
  input :iu_xu_dbsr, width: 19
  input :iu_xu_dear, width: 64
  input :iu_xu_dear_update
  input :iu_xu_dbsr_update
  input :iu_xu_esr_update
  input :iu_xu_force_gsrr
  input :iu_xu_dbsr_ude
  input :iu_xu_dbsr_ide
  output :xu_iu_dbsr_ide
  output :int_rest_act
  output :int_rest_ifar, width: 62
  input :ex2_ifar, width: 20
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
  input :cspr_tspr_sleep_mask
  input :cspr_tspr_crit_mask
  input :cspr_tspr_wdog_mask
  input :cspr_tspr_dec_mask
  input :cspr_tspr_udec_mask
  input :cspr_tspr_perf_mask
  input :cspr_tspr_fit_mask
  input :cspr_tspr_ext_mask
  output :tspr_cspr_pm_wake_up
  output :tspr_cspr_async_int, width: 3
  output :tspr_cspr_ex2_np1_flush
  input :cspr_tspr_dbell_pirtag, width: 14
  output :tspr_cspr_gpir_match
  input :cspr_tspr_timebase_taps, width: 10
  input :timer_update
  output :xu_iu_iac1_en
  output :xu_iu_iac2_en
  output :xu_iu_iac3_en
  output :xu_iu_iac4_en
  output :tspr_cspr_freeze_timers
  output :xu_iu_single_instr_mode
  output :xu_iu_raise_iss_pri
  output :xu_pc_stop_dnh_instr
  input :iu_xu_instr_cpl
  input :cspr_tspr_llen
  input :cspr_tspr_llpri
  output :tspr_cspr_lldet
  output :tspr_cspr_llpulse
  output :xu_pc_err_llbust_attempt
  output :xu_pc_err_llbust_failed
  input :pc_xu_inj_llbust_attempt
  input :pc_xu_inj_llbust_failed
  input :pc_xu_inj_wdt_reset
  input :reset_wd_complete
  input :reset_1_complete
  input :reset_2_complete
  input :reset_3_complete
  output :reset_1_request
  output :reset_2_request
  output :reset_3_request
  output :reset_wd_request
  output :xu_pc_err_wdt_reset
  input :cspr_tspr_ram_active
  input :cspr_tspr_msrovride_en
  input :pc_xu_msrovride_pr
  input :pc_xu_msrovride_gs
  input :pc_xu_msrovride_de
  input :pc_xu_spr_cesr1_pmae
  output :xu_pc_perfmon_alert
  input :spr_dbcr0_edm
  output :tspr_epcr_icm
  output :tspr_epcr_gicm
  output :tspr_msr_de
  output :tspr_msr_cm
  output :tspr_msr_pr
  output :tspr_msr_is
  output :tspr_msr_gs
  output :tspr_msr_ee
  output :tspr_msr_ce
  output :tspr_msr_me
  output :tspr_msr_fe0
  output :tspr_msr_fe1
  output :tspr_fp_precise
  output :tspr_epcr_extgs
  input :cspr_xucr0_clkg_ctl
  input :cspr_ccr4_en_dnh
  output :spr_dvc1, width: 64
  output :spr_dvc2, width: 64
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
  output :tspr_debug, width: 12
  input :vdd
  input :gnd

  wire :ccr3_d, width: 2
  wire :ccr3_q, width: 2
  wire :csrr0_d, width: 62
  wire :csrr0_q, width: 62
  wire :csrr1_d, width: 14
  wire :csrr1_q, width: 14
  wire :dbcr0_d, width: 21
  wire :dbcr0_q, width: 21
  wire :dbcr1_d, width: 18
  wire :dbcr1_q, width: 18
  wire :dbsr_d, width: 20
  wire :dbsr_q, width: 20
  wire :dear_d, width: 64
  wire :dear_q, width: 64
  wire :dec_d, width: 32
  wire :dec_q, width: 32
  wire :decar_d, width: 32
  wire :decar_q, width: 32
  wire :dnhdr_d, width: 15
  wire :dnhdr_q, width: 15
  wire :epcr_d, width: 10
  wire :epcr_q, width: 10
  wire :esr_d, width: 17
  wire :esr_q, width: 17
  wire :gdear_d, width: 64
  wire :gdear_q, width: 64
  wire :gdec_d, width: 32
  wire :gdec_q, width: 32
  wire :gdecar_d, width: 32
  wire :gdecar_q, width: 32
  wire :gesr_d, width: 17
  wire :gesr_q, width: 17
  wire :gpir_d, width: 32
  wire :gpir_q, width: 32
  wire :gsrr0_d, width: 62
  wire :gsrr0_q, width: 62
  wire :gsrr1_d, width: 14
  wire :gsrr1_q, width: 14
  wire :gtcr_d, width: 10
  wire :gtcr_q, width: 10
  wire :gtsr_d, width: 4
  wire :gtsr_q, width: 4
  wire :mcsr_d, width: 15
  wire :mcsr_q, width: 15
  wire :mcsrr0_d, width: 62
  wire :mcsrr0_q, width: 62
  wire :mcsrr1_d, width: 14
  wire :mcsrr1_q, width: 14
  wire :msr_d, width: 14
  wire :msr_q, width: 14
  wire :msrp_d, width: 2
  wire :msrp_q, width: 2
  wire :siar_d, width: 64
  wire :siar_q, width: 64
  wire :srr0_d, width: 62
  wire :srr0_q, width: 62
  wire :srr1_d, width: 14
  wire :srr1_q, width: 14
  wire :tcr_d, width: 12
  wire :tcr_q, width: 12
  wire :tsr_d, width: 5
  wire :tsr_q, width: 5
  wire :udec_d, width: 32
  wire :udec_q, width: 32
  wire :xucr1_d, width: 5
  wire :xucr1_q, width: 5
  wire :dvc1_d, width: 64
  wire :dvc1_q, width: 64
  wire :dvc2_d, width: 64
  wire :dvc2_q, width: 64
  wire :iu_xu_act_q
  wire :exx_act_q, width: 2
  wire :exx_act_d, width: 2
  wire :ex2_is_mfmsr_q
  wire :ex1_is_mfmsr
  wire :ex2_wrtee_q
  wire :ex1_is_wrtee
  wire :ex2_wrteei_q
  wire :ex1_is_wrteei
  wire :ex2_dnh_q
  wire :ex1_is_dnh
  wire :ex2_is_mtmsr_q
  wire :ex1_is_mtmsr
  wire :ex2_is_mtspr_q
  wire :ex1_is_mtspr
  wire :ex2_instr_q, width: 15
  wire :ex2_instr_d, width: 15
  wire :ex3_is_mtspr_q
  wire :ex3_instr_q, width: 15
  wire :ex3_wrtee_q
  wire :ex3_wrteei_q
  wire :ex3_dnh_q
  wire :ex3_is_mtmsr_q
  wire :iu_rfi_q
  wire :iu_rfgi_q
  wire :iu_rfci_q
  wire :iu_rfmci_q
  wire :iu_int_q
  wire :iu_gint_q
  wire :iu_cint_q
  wire :iu_mcint_q
  wire :iu_dear_q, width: 64
  wire :iu_nia_q, width: 62
  wire :iu_esr_q, width: 17
  wire :iu_mcsr_q, width: 15
  wire :iu_dbsr_q, width: 19
  wire :iu_dear_update_q
  wire :iu_dbsr_update_q
  wire :iu_esr_update_q
  wire :iu_force_gsrr_q
  wire :iu_dbsr_ude_q
  wire :iu_dbsr_ide_q
  wire :ex3_spr_wd_q, width: 64
  wire :ex3_tid_rpwr_q, width: 8
  wire :ex3_tid_rpwr_d, width: 8
  wire :ex3_tspr_rt_q, width: 64
  wire :ex3_tspr_rt_d, width: 64
  wire :fit_tb_tap_q
  wire :fit_tb_tap_d
  wire :wdog_tb_tap_q
  wire :wdog_tb_tap_d
  wire :gfit_tb_tap_q
  wire :gfit_tb_tap_d
  wire :gwdog_tb_tap_q
  wire :gwdog_tb_tap_d
  wire :hang_pulse_q, width: 4
  wire :hang_pulse_d, width: 4
  wire :lltap_q
  wire :lltap_d
  wire :llcnt_q, width: 2
  wire :llcnt_d, width: 2
  wire :msrovride_pr_q
  wire :msrovride_gs_q
  wire :msrovride_de_q
  wire :an_ac_ext_interrupt_q
  wire :an_ac_crit_interrupt_q
  wire :an_ac_perf_interrupt_q
  wire :an_ac_perf_interrupt2_q
  wire :mux_msr_gs_q, width: 3
  wire :mux_msr_gs_d, width: 3
  wire :mux_msr_pr_q
  wire :mux_msr_pr_d
  wire :err_llbust_attempt_q
  wire :err_llbust_attempt_d
  wire :err_llbust_failed_q
  wire :err_llbust_failed_d
  wire :inj_llbust_attempt_q
  wire :inj_llbust_failed_q
  wire :an_ac_external_mchk_q
  wire :mchk_interrupt_q
  wire :mchk_interrupt
  wire :crit_interrupt_q
  wire :crit_interrupt
  wire :wdog_interrupt_q
  wire :wdog_interrupt
  wire :dec_interrupt_q
  wire :dec_interrupt
  wire :udec_interrupt_q
  wire :udec_interrupt
  wire :perf_interrupt_q
  wire :perf_interrupt
  wire :fit_interrupt_q
  wire :fit_interrupt
  wire :ext_interrupt_q
  wire :ext_interrupt
  wire :gwdog_interrupt_q
  wire :gwdog_interrupt
  wire :gdec_interrupt_q
  wire :gdec_interrupt
  wire :gfit_interrupt_q
  wire :gfit_interrupt
  wire :single_instr_mode_q
  wire :single_instr_mode_d
  wire :single_instr_mode_2_q
  wire :machine_check_q
  wire :machine_check_d
  wire :raise_iss_pri_q
  wire :raise_iss_pri_d
  wire :raise_iss_pri_2_q
  wire :pc_xu_inj_wdt_reset_q
  wire :err_wdt_reset_q
  wire :err_wdt_reset_d
  wire :ram_active_q
  wire :timebase_taps_q, width: 10
  wire :dbsr_mrr_q, width: 2
  wire :dbsr_mrr_d, width: 2
  wire :tsr_wrs_q, width: 2
  wire :tsr_wrs_d, width: 2
  wire :iac1_en_q
  wire :iac1_en_d
  wire :iac2_en_q
  wire :iac2_en_d
  wire :iac3_en_q
  wire :iac3_en_d
  wire :iac4_en_q
  wire :iac4_en_d
  wire :ex3_dnh_val_q
  wire :an_ac_perf_interrupt_edge_q
  wire :spare_0_q, width: 16
  wire :spare_0_d, width: 16
  wire :siv, width: 1399
  wire :sov, width: 1399
  wire :siv_ccfg, width: 21
  wire :sov_ccfg, width: 21
  wire :siv_dcfg, width: 36
  wire :sov_dcfg, width: 36
  wire :tidn, width: 64
  wire :spare_0_lclk
  wire :spare_0_d1clk
  wire :spare_0_d2clk
  wire :ex1_opcode_is_31
  wire :ex1_opcode_is_19
  wire :ex2_instr, width: 10
  wire :ex2_is_mfmsr
  wire :ex1_is_mfspr
  wire :ex3_is_mtspr
  wire :ex3_instr, width: 10
  wire :ex3_is_mtmsr
  wire :iu_any_int
  wire :iu_any_hint
  wire :ex3_msr_di2, width: 14
  wire :ex3_msr_mask, width: 14
  wire :ex3_msr_mux, width: 14
  wire :ex3_msr_in, width: 14
  wire :ex3_csrr1_d, width: 14
  wire :ex3_mcsrr1_d, width: 14
  wire :ex3_gsrr1_d, width: 14
  wire :ex3_srr1_d, width: 14
  wire :iu_rfgi_msr, width: 14
  wire :ex3_dec_zero
  wire :ex3_dec_upper_zero
  wire :ex3_gdec_zero
  wire :ex3_gdec_upper_zero
  wire :ex3_udec_zero
  wire :ex3_udec_upper_zero
  wire :ex3_set_tsr_udis
  wire :ex3_set_tsr_dis
  wire :ex3_set_tsr_fis
  wire :ex3_set_tsr_wis
  wire :ex3_set_tsr_enw
  wire :ex3_set_tsr, width: 5
  wire :ex3_set_gtsr_dis
  wire :ex3_set_gtsr_fis
  wire :ex3_set_gtsr_wis
  wire :ex3_set_gtsr_enw
  wire :ex3_set_gtsr, width: 4
  wire :ex3_spr_wd, width: 64
  wire :wdog_pulse
  wire :gwdog_pulse
  wire :lltbtap
  wire :llpulse
  wire :llreset
  wire :llstate, width: 2
  wire :set_dbsr_ide
  wire :set_dbsr, width: 20
  wire :gdec_running
  wire :dec_running
  wire :udec_running
  wire :dbcr0_freeze_timers
  wire :dbsr_event
  wire :mux_msr_gs
  wire :mux_msr_pr
  wire :hang_pulse
  wire :dear_di, width: 64
  wire :ex2_srr0_re2
  wire :ex2_gsrr0_re2
  wire :ex2_csrr0_re2
  wire :ex2_mcsrr0_re2
  wire :iac_us_en, width: 4
  wire :iac_er_en, width: 4
  wire :udec_en
  wire :ex3_wrteei
  wire :ex3_wrtee
  wire :reset_complete, width: 2
  wire :wdog_reset_1
  wire :wdog_reset_2
  wire :wdog_reset_3
  wire :tb_tap_edge, width: 10
  wire :exx_act, width: 2
  wire :exx_act_data, width: 2
  wire :iu_int_act
  wire :dbsr_mrr_act
  wire :tsr_wrs_act
  wire :reset_complete_act
  wire :ex3_gint_nia_sel
  wire :ex2_iar, width: 62
  wire :ex2_iar_p4, width: 62
  wire :siar_di, width: 64
  wire :dbsr_di, width: 20
  wire :mux_msr_de
  wire :iu_nia_act
  wire :ex3_dnh
  wire :gtsr_di, width: 4
  wire :an_ac_perf_interrupt_edge
  wire :dvc1_act
  wire :dvc2_act
  wire :unused_do_bits
  wire :spr_ccr3_en_eepri
  wire :spr_ccr3_si
  wire :spr_csrr1_cm
  wire :spr_dbcr0_rst, width: 2
  wire :spr_dbcr0_iac1
  wire :spr_dbcr0_iac2
  wire :spr_dbcr0_iac3
  wire :spr_dbcr0_iac4
  wire :spr_dbcr0_ft
  wire :spr_dbcr1_iac1us, width: 2
  wire :spr_dbcr1_iac1er, width: 2
  wire :spr_dbcr1_iac2us, width: 2
  wire :spr_dbcr1_iac2er, width: 2
  wire :spr_dbcr1_iac3us, width: 2
  wire :spr_dbcr1_iac3er, width: 2
  wire :spr_dbcr1_iac4us, width: 2
  wire :spr_dbcr1_iac4er, width: 2
  wire :spr_dbsr_ide
  wire :spr_epcr_extgs
  wire :spr_epcr_icm
  wire :spr_epcr_gicm
  wire :spr_gsrr1_cm
  wire :spr_gtcr_wp, width: 2
  wire :spr_gtcr_wrc, width: 2
  wire :spr_gtcr_wie
  wire :spr_gtcr_die
  wire :spr_gtcr_fp, width: 2
  wire :spr_gtcr_fie
  wire :spr_gtcr_are
  wire :spr_gtsr_enw
  wire :spr_gtsr_wis
  wire :spr_gtsr_dis
  wire :spr_gtsr_fis
  wire :spr_mcsrr1_cm
  wire :spr_msr_cm
  wire :spr_msr_gs
  wire :spr_msr_ce
  wire :spr_msr_ee
  wire :spr_msr_pr
  wire :spr_msr_me
  wire :spr_msr_fe0
  wire :spr_msr_de
  wire :spr_msr_fe1
  wire :spr_msr_is
  wire :spr_srr1_cm
  wire :spr_tcr_wp, width: 2
  wire :spr_tcr_wrc, width: 2
  wire :spr_tcr_wie
  wire :spr_tcr_die
  wire :spr_tcr_fp, width: 2
  wire :spr_tcr_fie
  wire :spr_tcr_are
  wire :spr_tcr_udie
  wire :spr_tcr_ud
  wire :spr_tsr_enw
  wire :spr_tsr_wis
  wire :spr_tsr_dis
  wire :spr_tsr_fis
  wire :spr_tsr_udis
  wire :spr_xucr1_ll_tb_sel, width: 3
  wire :spr_xucr1_ll_sel
  wire :spr_xucr1_ll_en
  wire :ex3_ccr3_di, width: 2
  wire :ex3_csrr0_di, width: 62
  wire :ex3_csrr1_di, width: 14
  wire :ex3_dbcr0_di, width: 21
  wire :ex3_dbcr1_di, width: 18
  wire :ex3_dbsr_di, width: 20
  wire :ex3_dear_di, width: 64
  wire :ex3_dec_di, width: 32
  wire :ex3_decar_di, width: 32
  wire :ex3_dnhdr_di, width: 15
  wire :ex3_epcr_di, width: 10
  wire :ex3_esr_di, width: 17
  wire :ex3_gdear_di, width: 64
  wire :ex3_gdec_di, width: 32
  wire :ex3_gdecar_di, width: 32
  wire :ex3_gesr_di, width: 17
  wire :ex3_gpir_di, width: 32
  wire :ex3_gsrr0_di, width: 62
  wire :ex3_gsrr1_di, width: 14
  wire :ex3_gtcr_di, width: 10
  wire :ex3_gtsr_di, width: 4
  wire :ex3_mcsr_di, width: 15
  wire :ex3_mcsrr0_di, width: 62
  wire :ex3_mcsrr1_di, width: 14
  wire :ex3_msr_di, width: 14
  wire :ex3_msrp_di, width: 2
  wire :ex3_siar_di, width: 64
  wire :ex3_srr0_di, width: 62
  wire :ex3_srr1_di, width: 14
  wire :ex3_tcr_di, width: 12
  wire :ex3_tsr_di, width: 5
  wire :ex3_udec_di, width: 32
  wire :ex3_xucr1_di, width: 5
  wire :ex2_ccr3_rdec
  wire :ex2_csrr0_rdec
  wire :ex2_csrr1_rdec
  wire :ex2_dbcr0_rdec
  wire :ex2_dbcr1_rdec
  wire :ex2_dbsr_rdec
  wire :ex2_dear_rdec
  wire :ex2_dec_rdec
  wire :ex2_decar_rdec
  wire :ex2_dnhdr_rdec
  wire :ex2_epcr_rdec
  wire :ex2_esr_rdec
  wire :ex2_gdear_rdec
  wire :ex2_gdec_rdec
  wire :ex2_gdecar_rdec
  wire :ex2_gesr_rdec
  wire :ex2_gpir_rdec
  wire :ex2_gsrr0_rdec
  wire :ex2_gsrr1_rdec
  wire :ex2_gtcr_rdec
  wire :ex2_gtsr_rdec
  wire :ex2_iar_rdec
  wire :ex2_mcsr_rdec
  wire :ex2_mcsrr0_rdec
  wire :ex2_mcsrr1_rdec
  wire :ex2_msrp_rdec
  wire :ex2_siar_rdec
  wire :ex2_srr0_rdec
  wire :ex2_srr1_rdec
  wire :ex2_tcr_rdec
  wire :ex2_tsr_rdec
  wire :ex2_udec_rdec
  wire :ex2_xucr1_rdec
  wire :ex2_ccr3_re
  wire :ex2_csrr0_re
  wire :ex2_csrr1_re
  wire :ex2_dbcr0_re
  wire :ex2_dbcr1_re
  wire :ex2_dbsr_re
  wire :ex2_dear_re
  wire :ex2_dec_re
  wire :ex2_decar_re
  wire :ex2_dnhdr_re
  wire :ex2_epcr_re
  wire :ex2_esr_re
  wire :ex2_gdear_re
  wire :ex2_gdec_re
  wire :ex2_gdecar_re
  wire :ex2_gesr_re
  wire :ex2_gpir_re
  wire :ex2_gsrr0_re
  wire :ex2_gsrr1_re
  wire :ex2_gtcr_re
  wire :ex2_gtsr_re
  wire :ex2_iar_re
  wire :ex2_mcsr_re
  wire :ex2_mcsrr0_re
  wire :ex2_mcsrr1_re
  wire :ex2_msrp_re
  wire :ex2_siar_re
  wire :ex2_srr0_re
  wire :ex2_srr1_re
  wire :ex2_tcr_re
  wire :ex2_tsr_re
  wire :ex2_udec_re
  wire :ex2_xucr1_re
  wire :ex2_pir_rdec
  wire :ex2_ccr3_we
  wire :ex2_csrr0_we
  wire :ex2_csrr1_we
  wire :ex2_dbcr0_we
  wire :ex2_dbcr1_we
  wire :ex2_dbsr_we
  wire :ex2_dbsrwr_we
  wire :ex2_dear_we
  wire :ex2_dec_we
  wire :ex2_decar_we
  wire :ex2_dnhdr_we
  wire :ex2_epcr_we
  wire :ex2_esr_we
  wire :ex2_gdear_we
  wire :ex2_gdec_we
  wire :ex2_gdecar_we
  wire :ex2_gesr_we
  wire :ex2_gpir_we
  wire :ex2_gsrr0_we
  wire :ex2_gsrr1_we
  wire :ex2_gtcr_we
  wire :ex2_gtsr_we
  wire :ex2_gtsrwr_we
  wire :ex2_iar_we
  wire :ex2_mcsr_we
  wire :ex2_mcsrr0_we
  wire :ex2_mcsrr1_we
  wire :ex2_msrp_we
  wire :ex2_siar_we
  wire :ex2_srr0_we
  wire :ex2_srr1_we
  wire :ex2_tcr_we
  wire :ex2_tsr_we
  wire :ex2_udec_we
  wire :ex2_xucr1_we
  wire :ex2_ccr3_wdec
  wire :ex2_csrr0_wdec
  wire :ex2_csrr1_wdec
  wire :ex2_dbcr0_wdec
  wire :ex2_dbcr1_wdec
  wire :ex2_dbsr_wdec
  wire :ex2_dbsrwr_wdec
  wire :ex2_dear_wdec
  wire :ex2_dec_wdec
  wire :ex2_decar_wdec
  wire :ex2_dnhdr_wdec
  wire :ex2_epcr_wdec
  wire :ex2_esr_wdec
  wire :ex2_gdear_wdec
  wire :ex2_gdec_wdec
  wire :ex2_gdecar_wdec
  wire :ex2_gesr_wdec
  wire :ex2_gpir_wdec
  wire :ex2_gsrr0_wdec
  wire :ex2_gsrr1_wdec
  wire :ex2_gtcr_wdec
  wire :ex2_gtsr_wdec
  wire :ex2_gtsrwr_wdec
  wire :ex2_iar_wdec
  wire :ex2_mcsr_wdec
  wire :ex2_mcsrr0_wdec
  wire :ex2_mcsrr1_wdec
  wire :ex2_msrp_wdec
  wire :ex2_siar_wdec
  wire :ex2_srr0_wdec
  wire :ex2_srr1_wdec
  wire :ex2_tcr_wdec
  wire :ex2_tsr_wdec
  wire :ex2_udec_wdec
  wire :ex2_xucr1_wdec
  wire :ex3_ccr3_we
  wire :ex3_csrr0_we
  wire :ex3_csrr1_we
  wire :ex3_dbcr0_we
  wire :ex3_dbcr1_we
  wire :ex3_dbsr_we
  wire :ex3_dbsrwr_we
  wire :ex3_dear_we
  wire :ex3_dec_we
  wire :ex3_decar_we
  wire :ex3_dnhdr_we
  wire :ex3_epcr_we
  wire :ex3_esr_we
  wire :ex3_gdear_we
  wire :ex3_gdec_we
  wire :ex3_gdecar_we
  wire :ex3_gesr_we
  wire :ex3_gpir_we
  wire :ex3_gsrr0_we
  wire :ex3_gsrr1_we
  wire :ex3_gtcr_we
  wire :ex3_gtsr_we
  wire :ex3_gtsrwr_we
  wire :ex3_iar_we
  wire :ex3_mcsr_we
  wire :ex3_mcsrr0_we
  wire :ex3_mcsrr1_we
  wire :ex3_msr_we
  wire :ex3_msrp_we
  wire :ex3_siar_we
  wire :ex3_srr0_we
  wire :ex3_srr1_we
  wire :ex3_tcr_we
  wire :ex3_tsr_we
  wire :ex3_udec_we
  wire :ex3_xucr1_we
  wire :ex3_ccr3_wdec
  wire :ex3_csrr0_wdec
  wire :ex3_csrr1_wdec
  wire :ex3_dbcr0_wdec
  wire :ex3_dbcr1_wdec
  wire :ex3_dbsr_wdec
  wire :ex3_dbsrwr_wdec
  wire :ex3_dear_wdec
  wire :ex3_dec_wdec
  wire :ex3_decar_wdec
  wire :ex3_dnhdr_wdec
  wire :ex3_epcr_wdec
  wire :ex3_esr_wdec
  wire :ex3_gdear_wdec
  wire :ex3_gdec_wdec
  wire :ex3_gdecar_wdec
  wire :ex3_gesr_wdec
  wire :ex3_gpir_wdec
  wire :ex3_gsrr0_wdec
  wire :ex3_gsrr1_wdec
  wire :ex3_gtcr_wdec
  wire :ex3_gtsr_wdec
  wire :ex3_gtsrwr_wdec
  wire :ex3_iar_wdec
  wire :ex3_mcsr_wdec
  wire :ex3_mcsrr0_wdec
  wire :ex3_mcsrr1_wdec
  wire :ex3_msr_wdec
  wire :ex3_msrp_wdec
  wire :ex3_siar_wdec
  wire :ex3_srr0_wdec
  wire :ex3_srr1_wdec
  wire :ex3_tcr_wdec
  wire :ex3_tsr_wdec
  wire :ex3_udec_wdec
  wire :ex3_xucr1_wdec
  wire :ccr3_act
  wire :csrr0_act
  wire :csrr1_act
  wire :dbcr0_act
  wire :dbcr1_act
  wire :dbsr_act
  wire :dear_act
  wire :dec_act
  wire :decar_act
  wire :dnhdr_act
  wire :epcr_act
  wire :esr_act
  wire :gdear_act
  wire :gdec_act
  wire :gdecar_act
  wire :gesr_act
  wire :gpir_act
  wire :gsrr0_act
  wire :gsrr1_act
  wire :gtcr_act
  wire :gtsr_act
  wire :iar_act
  wire :mcsr_act
  wire :mcsrr0_act
  wire :mcsrr1_act
  wire :msr_act
  wire :msrp_act
  wire :siar_act
  wire :srr0_act
  wire :srr1_act
  wire :tcr_act
  wire :tsr_act
  wire :udec_act
  wire :xucr1_act
  wire :ccr3_do, width: 65
  wire :csrr0_do, width: 65
  wire :csrr1_do, width: 65
  wire :dbcr0_do, width: 65
  wire :dbcr1_do, width: 65
  wire :dbsr_do, width: 65
  wire :dear_do, width: 65
  wire :dec_do, width: 65
  wire :decar_do, width: 65
  wire :dnhdr_do, width: 65
  wire :epcr_do, width: 65
  wire :esr_do, width: 65
  wire :gdear_do, width: 65
  wire :gdec_do, width: 65
  wire :gdecar_do, width: 65
  wire :gesr_do, width: 65
  wire :gpir_do, width: 65
  wire :gsrr0_do, width: 65
  wire :gsrr1_do, width: 65
  wire :gtcr_do, width: 65
  wire :gtsr_do, width: 65
  wire :iar_do, width: 65
  wire :mcsr_do, width: 65
  wire :mcsrr0_do, width: 65
  wire :mcsrr1_do, width: 65
  wire :msr_do, width: 65
  wire :msrp_do, width: 65
  wire :siar_do, width: 65
  wire :srr0_do, width: 65
  wire :srr1_do, width: 65
  wire :tcr_do, width: 65
  wire :tsr_do, width: 65
  wire :udec_do, width: 65
  wire :xucr1_do, width: 65
  wire :unused
  wire :xu_spr_tspr_llbust_err_rpt_err_in, width: 2
  wire :xu_spr_tspr_llbust_err_rpt_err_out, width: 2
  wire :ccr3_latch_scin, width: 2
  wire :ccr3_latch_scout, width: 2
  wire :csrr0_latch_gen_csrr0_latch_scin, width: 62
  wire :csrr0_latch_gen_csrr0_latch_scout, width: 62
  wire :csrr1_latch_gen_csrr1_latch_scin, width: 14
  wire :csrr1_latch_gen_csrr1_latch_scout, width: 14
  wire :dbcr0_latch_scin, width: 21
  wire :dbcr0_latch_scout, width: 21
  wire :dbcr1_latch_scin, width: 18
  wire :dbcr1_latch_scout, width: 18
  wire :dbsr_latch_scin, width: 20
  wire :dbsr_latch_scout, width: 20
  wire :dear_latch_scin, width: 64
  wire :dear_latch_scout, width: 64
  wire :dec_latch_scin, width: 32
  wire :dec_latch_scout, width: 32
  wire :decar_latch_gen_decar_latch_scin, width: 32
  wire :decar_latch_gen_decar_latch_scout, width: 32
  wire :dnhdr_latch_scin, width: 15
  wire :dnhdr_latch_scout, width: 15
  wire :epcr_latch_gen_epcr_latch_scin, width: 10
  wire :epcr_latch_gen_epcr_latch_scout, width: 10
  wire :esr_latch_scin, width: 17
  wire :esr_latch_scout, width: 17
  wire :gdear_latch_gen_gdear_latch_scin, width: 64
  wire :gdear_latch_gen_gdear_latch_scout, width: 64
  wire :gdec_latch_gen_gdec_latch_scin, width: 32
  wire :gdec_latch_gen_gdec_latch_scout, width: 32
  wire :gdecar_latch_gen_gdecar_latch_scin, width: 32
  wire :gdecar_latch_gen_gdecar_latch_scout, width: 32
  wire :gesr_latch_gen_gesr_latch_scin, width: 17
  wire :gesr_latch_gen_gesr_latch_scout, width: 17
  wire :gpir_latch_gen_gpir_latch_scin, width: 32
  wire :gpir_latch_gen_gpir_latch_scout, width: 32
  wire :gsrr0_latch_gen_gsrr0_latch_scin, width: 62
  wire :gsrr0_latch_gen_gsrr0_latch_scout, width: 62
  wire :gsrr1_latch_gen_gsrr1_latch_scin, width: 14
  wire :gsrr1_latch_gen_gsrr1_latch_scout, width: 14
  wire :gtcr_latch_gen_gtcr_latch_scin, width: 10
  wire :gtcr_latch_gen_gtcr_latch_scout, width: 10
  wire :gtsr_latch_gen_gtsr_latch_scin, width: 4
  wire :gtsr_latch_gen_gtsr_latch_scout, width: 4
  wire :mcsr_latch_gen_mcsr_latch_scin, width: 15
  wire :mcsr_latch_gen_mcsr_latch_scout, width: 15
  wire :mcsrr0_latch_gen_mcsrr0_latch_scin, width: 62
  wire :mcsrr0_latch_gen_mcsrr0_latch_scout, width: 62
  wire :mcsrr1_latch_gen_mcsrr1_latch_scin, width: 14
  wire :mcsrr1_latch_gen_mcsrr1_latch_scout, width: 14
  wire :msr_latch_scin, width: 14
  wire :msr_latch_scout, width: 14
  wire :msrp_latch_gen_msrp_latch_scin, width: 2
  wire :msrp_latch_gen_msrp_latch_scout, width: 2
  wire :siar_latch_scin, width: 64
  wire :siar_latch_scout, width: 64
  wire :srr0_latch_scin, width: 62
  wire :srr0_latch_scout, width: 62
  wire :srr1_latch_scin, width: 14
  wire :srr1_latch_scout, width: 14
  wire :tcr_latch_gen_tcr_latch_scin, width: 12
  wire :tcr_latch_gen_tcr_latch_scout, width: 12
  wire :tsr_latch_gen_tsr_latch_scin, width: 5
  wire :tsr_latch_gen_tsr_latch_scout, width: 5
  wire :udec_latch_gen_udec_latch_scin, width: 32
  wire :udec_latch_gen_udec_latch_scout, width: 32
  wire :xucr1_latch_scin, width: 5
  wire :xucr1_latch_scout, width: 5
  wire :dvc1_latch_gen_dvc1_latch_scin, width: 64
  wire :dvc1_latch_gen_dvc1_latch_scout, width: 64
  wire :dvc2_latch_gen_dvc2_latch_scin, width: 64
  wire :dvc2_latch_gen_dvc2_latch_scout, width: 64
  wire :iu_xu_act_latch_act
  wire :iu_xu_act_latch_scin
  wire :iu_xu_act_latch_scout
  wire :exx_act_latch_act
  wire :exx_act_latch_scin, width: 2
  wire :exx_act_latch_scout, width: 2
  wire :ex2_is_mfmsr_latch_act
  wire :ex2_is_mfmsr_latch_scin
  wire :ex2_is_mfmsr_latch_scout
  wire :ex2_wrtee_latch_act
  wire :ex2_wrtee_latch_scin
  wire :ex2_wrtee_latch_scout
  wire :ex2_wrteei_latch_act
  wire :ex2_wrteei_latch_scin
  wire :ex2_wrteei_latch_scout
  wire :ex2_dnh_latch_act
  wire :ex2_dnh_latch_scin
  wire :ex2_dnh_latch_scout
  wire :ex2_is_mtmsr_latch_act
  wire :ex2_is_mtmsr_latch_scin
  wire :ex2_is_mtmsr_latch_scout
  wire :ex2_is_mtspr_latch_act
  wire :ex2_is_mtspr_latch_scin
  wire :ex2_is_mtspr_latch_scout
  wire :ex2_instr_latch_act
  wire :ex2_instr_latch_scin, width: 15
  wire :ex2_instr_latch_scout, width: 15
  wire :ex3_is_mtspr_latch_act
  wire :ex3_is_mtspr_latch_scin
  wire :ex3_is_mtspr_latch_scout
  wire :ex3_instr_latch_act
  wire :ex3_instr_latch_scin, width: 15
  wire :ex3_instr_latch_scout, width: 15
  wire :ex3_wrtee_latch_act
  wire :ex3_wrtee_latch_scin
  wire :ex3_wrtee_latch_scout
  wire :ex3_wrteei_latch_act
  wire :ex3_wrteei_latch_scin
  wire :ex3_wrteei_latch_scout
  wire :ex3_dnh_latch_act
  wire :ex3_dnh_latch_scin
  wire :ex3_dnh_latch_scout
  wire :ex3_is_mtmsr_latch_act
  wire :ex3_is_mtmsr_latch_scin
  wire :ex3_is_mtmsr_latch_scout
  wire :iu_rfi_latch_act
  wire :iu_rfi_latch_scin
  wire :iu_rfi_latch_scout
  wire :iu_rfgi_latch_act
  wire :iu_rfgi_latch_scin
  wire :iu_rfgi_latch_scout
  wire :iu_rfci_latch_act
  wire :iu_rfci_latch_scin
  wire :iu_rfci_latch_scout
  wire :iu_rfmci_latch_act
  wire :iu_rfmci_latch_scin
  wire :iu_rfmci_latch_scout
  wire :iu_int_latch_scin
  wire :iu_int_latch_scout
  wire :iu_gint_latch_scin
  wire :iu_gint_latch_scout
  wire :iu_cint_latch_scin
  wire :iu_cint_latch_scout
  wire :iu_mcint_latch_scin
  wire :iu_mcint_latch_scout
  wire :iu_dear_latch_scin, width: 64
  wire :iu_dear_latch_scout, width: 64
  wire :iu_nia_latch_scin, width: 62
  wire :iu_nia_latch_scout, width: 62
  wire :iu_esr_latch_scin, width: 17
  wire :iu_esr_latch_scout, width: 17
  wire :iu_mcsr_latch_scin, width: 15
  wire :iu_mcsr_latch_scout, width: 15
  wire :iu_dbsr_latch_scin, width: 19
  wire :iu_dbsr_latch_scout, width: 19
  wire :iu_dear_update_latch_scin
  wire :iu_dear_update_latch_scout
  wire :iu_dbsr_update_latch_scin
  wire :iu_dbsr_update_latch_scout
  wire :iu_esr_update_latch_scin
  wire :iu_esr_update_latch_scout
  wire :iu_force_gsrr_latch_scin
  wire :iu_force_gsrr_latch_scout
  wire :iu_dbsr_ude_latch_act
  wire :iu_dbsr_ude_latch_scin
  wire :iu_dbsr_ude_latch_scout
  wire :iu_dbsr_ide_latch_act
  wire :iu_dbsr_ide_latch_scin
  wire :iu_dbsr_ide_latch_scout
  wire :ex3_spr_wd_latch_act
  wire :ex3_spr_wd_latch_scin, width: 64
  wire :ex3_spr_wd_latch_scout, width: 64
  wire :ex3_tid_rpwr_latch_act
  wire :ex3_tid_rpwr_latch_scin, width: 8
  wire :ex3_tid_rpwr_latch_scout, width: 8
  wire :ex3_tspr_rt_latch_act
  wire :ex3_tspr_rt_latch_scin, width: 64
  wire :ex3_tspr_rt_latch_scout, width: 64
  wire :fit_tb_tap_latch_act
  wire :fit_tb_tap_latch_scin
  wire :fit_tb_tap_latch_scout
  wire :wdog_tb_tap_latch_act
  wire :wdog_tb_tap_latch_scin
  wire :wdog_tb_tap_latch_scout
  wire :gfit_tb_tap_latch_act
  wire :gfit_tb_tap_latch_scin
  wire :gfit_tb_tap_latch_scout
  wire :gwdog_tb_tap_latch_act
  wire :gwdog_tb_tap_latch_scin
  wire :gwdog_tb_tap_latch_scout
  wire :hang_pulse_latch_act
  wire :hang_pulse_latch_scin, width: 4
  wire :hang_pulse_latch_scout, width: 4
  wire :lltap_latch_act
  wire :lltap_latch_scin
  wire :lltap_latch_scout
  wire :llcnt_latch_act
  wire :llcnt_latch_scin, width: 2
  wire :llcnt_latch_scout, width: 2
  wire :msrovride_pr_latch_act
  wire :msrovride_pr_latch_scin
  wire :msrovride_pr_latch_scout
  wire :msrovride_gs_latch_act
  wire :msrovride_gs_latch_scin
  wire :msrovride_gs_latch_scout
  wire :msrovride_de_latch_act
  wire :msrovride_de_latch_scin
  wire :msrovride_de_latch_scout
  wire :an_ac_ext_interrupt_latch_act
  wire :an_ac_ext_interrupt_latch_scin
  wire :an_ac_ext_interrupt_latch_scout
  wire :an_ac_crit_interrupt_latch_act
  wire :an_ac_crit_interrupt_latch_scin
  wire :an_ac_crit_interrupt_latch_scout
  wire :an_ac_perf_interrupt_latch_act
  wire :an_ac_perf_interrupt_latch_scin
  wire :an_ac_perf_interrupt_latch_scout
  wire :an_ac_perf_interrupt2_latch_act
  wire :an_ac_perf_interrupt2_latch_scin
  wire :an_ac_perf_interrupt2_latch_scout
  wire :mux_msr_gs_latch_act
  wire :mux_msr_gs_latch_scin, width: 3
  wire :mux_msr_gs_latch_scout, width: 3
  wire :mux_msr_pr_latch_act
  wire :mux_msr_pr_latch_scin
  wire :mux_msr_pr_latch_scout
  wire :err_llbust_attempt_latch_act
  wire :err_llbust_attempt_latch_scin
  wire :err_llbust_attempt_latch_scout
  wire :err_llbust_failed_latch_act
  wire :err_llbust_failed_latch_scin
  wire :err_llbust_failed_latch_scout
  wire :inj_llbust_attempt_latch_act
  wire :inj_llbust_attempt_latch_scin
  wire :inj_llbust_attempt_latch_scout
  wire :inj_llbust_failed_latch_act
  wire :inj_llbust_failed_latch_scin
  wire :inj_llbust_failed_latch_scout
  wire :an_ac_external_mchk_latch_act
  wire :an_ac_external_mchk_latch_scin
  wire :an_ac_external_mchk_latch_scout
  wire :mchk_interrupt_latch_act
  wire :mchk_interrupt_latch_scin
  wire :mchk_interrupt_latch_scout
  wire :crit_interrupt_latch_act
  wire :crit_interrupt_latch_scin
  wire :crit_interrupt_latch_scout
  wire :wdog_interrupt_latch_act
  wire :wdog_interrupt_latch_scin
  wire :wdog_interrupt_latch_scout
  wire :dec_interrupt_latch_act
  wire :dec_interrupt_latch_scin
  wire :dec_interrupt_latch_scout
  wire :udec_interrupt_latch_act
  wire :udec_interrupt_latch_scin
  wire :udec_interrupt_latch_scout
  wire :perf_interrupt_latch_act
  wire :perf_interrupt_latch_scin
  wire :perf_interrupt_latch_scout
  wire :fit_interrupt_latch_act
  wire :fit_interrupt_latch_scin
  wire :fit_interrupt_latch_scout
  wire :ext_interrupt_latch_act
  wire :ext_interrupt_latch_scin
  wire :ext_interrupt_latch_scout
  wire :gwdog_interrupt_latch_act
  wire :gwdog_interrupt_latch_scin
  wire :gwdog_interrupt_latch_scout
  wire :gdec_interrupt_latch_act
  wire :gdec_interrupt_latch_scin
  wire :gdec_interrupt_latch_scout
  wire :gfit_interrupt_latch_act
  wire :gfit_interrupt_latch_scin
  wire :gfit_interrupt_latch_scout
  wire :single_instr_mode_latch_act
  wire :single_instr_mode_latch_scin
  wire :single_instr_mode_latch_scout
  wire :single_instr_mode_2_latch_act
  wire :single_instr_mode_2_latch_scin
  wire :single_instr_mode_2_latch_scout
  wire :machine_check_latch_act
  wire :machine_check_latch_scin
  wire :machine_check_latch_scout
  wire :raise_iss_pri_latch_act
  wire :raise_iss_pri_latch_scin
  wire :raise_iss_pri_latch_scout
  wire :raise_iss_pri_2_latch_act
  wire :raise_iss_pri_2_latch_scin
  wire :raise_iss_pri_2_latch_scout
  wire :pc_xu_inj_wdt_reset_latch_act
  wire :pc_xu_inj_wdt_reset_latch_scin
  wire :pc_xu_inj_wdt_reset_latch_scout
  wire :err_wdt_reset_latch_act
  wire :err_wdt_reset_latch_scin
  wire :err_wdt_reset_latch_scout
  wire :ram_active_latch_act
  wire :ram_active_latch_scin
  wire :ram_active_latch_scout
  wire :timebase_taps_latch_act
  wire :timebase_taps_latch_scin, width: 10
  wire :timebase_taps_latch_scout, width: 10
  wire :dbsr_mrr_latch_scin, width: 2
  wire :dbsr_mrr_latch_scout, width: 2
  wire :tsr_wrs_latch_scin, width: 2
  wire :tsr_wrs_latch_scout, width: 2
  wire :iac1_en_latch_act
  wire :iac1_en_latch_scin
  wire :iac1_en_latch_scout
  wire :iac2_en_latch_act
  wire :iac2_en_latch_scin
  wire :iac2_en_latch_scout
  wire :iac3_en_latch_act
  wire :iac3_en_latch_scin
  wire :iac3_en_latch_scout
  wire :iac4_en_latch_act
  wire :iac4_en_latch_scin
  wire :iac4_en_latch_scout
  wire :ex3_dnh_val_latch_act
  wire :ex3_dnh_val_latch_scin
  wire :ex3_dnh_val_latch_scout
  wire :an_ac_perf_interrupt_edge_latch_act
  wire :an_ac_perf_interrupt_edge_latch_scin
  wire :an_ac_perf_interrupt_edge_latch_scout
  wire :spare_0_lcb_act
  wire :spare_0_latch_scanin, width: 16
  wire :spare_0_latch_scanout, width: 16
  wire :exx_act_0_0
  wire :exx_act_1_1
  wire :exx_act_data_0_0
  wire :exx_act_data_1_1
  wire :ex3_msr_di2_2_0, width: 3
  wire :ex3_msr_di2_3_3
  wire :ex3_msr_di2_10_4, width: 7
  wire :ex3_msr_di2_11_11
  wire :ex3_msr_di2_12_12
  wire :ex3_msr_di2_13_13
  wire :ex3_msr_mask_2_0, width: 3
  wire :ex3_msr_mask_3_3
  wire :ex3_msr_mask_7_6, width: 2
  wire :ex3_msr_mask_9_9
  wire :ex3_msr_mask_11_11
  wire :ex3_msr_in_7_0, width: 8
  wire :ex3_msr_in_8_8
  wire :ex3_msr_in_12_9, width: 4
  wire :ex3_msr_in_13_13
  wire :iu_rfgi_msr_2_0, width: 3
  wire :iu_rfgi_msr_3_3
  wire :iu_rfgi_msr_10_4, width: 7
  wire :iu_rfgi_msr_11_11
  wire :iu_rfgi_msr_12_12
  wire :iu_rfgi_msr_13_13
  wire :llstate_0_0
  wire :llstate_1_1
  wire :iac_us_en_0_0
  wire :iac_us_en_1_1
  wire :iac_us_en_2_2
  wire :iac_us_en_3_3
  wire :iac_er_en_0_0
  wire :iac_er_en_1_1
  wire :iac_er_en_2_2
  wire :iac_er_en_3_3
  wire :int_rest_ifar_29_0, width: 30
  wire :int_rest_ifar_61_30, width: 32
  wire :tspr_cspr_ex3_tspr_rt_0_0
  wire :tspr_cspr_ex3_tspr_rt_1_1
  wire :tspr_cspr_ex3_tspr_rt_2_2
  wire :tspr_cspr_ex3_tspr_rt_3_3
  wire :tspr_cspr_ex3_tspr_rt_4_4
  wire :tspr_cspr_ex3_tspr_rt_5_5
  wire :tspr_cspr_ex3_tspr_rt_6_6
  wire :tspr_cspr_ex3_tspr_rt_7_7
  wire :tspr_cspr_ex3_tspr_rt_8_8
  wire :tspr_cspr_ex3_tspr_rt_9_9
  wire :tspr_cspr_ex3_tspr_rt_10_10
  wire :tspr_cspr_ex3_tspr_rt_11_11
  wire :tspr_cspr_ex3_tspr_rt_12_12
  wire :tspr_cspr_ex3_tspr_rt_13_13
  wire :tspr_cspr_ex3_tspr_rt_14_14
  wire :tspr_cspr_ex3_tspr_rt_15_15
  wire :tspr_cspr_ex3_tspr_rt_16_16
  wire :tspr_cspr_ex3_tspr_rt_17_17
  wire :tspr_cspr_ex3_tspr_rt_18_18
  wire :tspr_cspr_ex3_tspr_rt_19_19
  wire :tspr_cspr_ex3_tspr_rt_20_20
  wire :tspr_cspr_ex3_tspr_rt_21_21
  wire :tspr_cspr_ex3_tspr_rt_22_22
  wire :tspr_cspr_ex3_tspr_rt_23_23
  wire :tspr_cspr_ex3_tspr_rt_24_24
  wire :tspr_cspr_ex3_tspr_rt_25_25
  wire :tspr_cspr_ex3_tspr_rt_26_26
  wire :tspr_cspr_ex3_tspr_rt_27_27
  wire :tspr_cspr_ex3_tspr_rt_28_28
  wire :tspr_cspr_ex3_tspr_rt_29_29
  wire :tspr_cspr_ex3_tspr_rt_30_30
  wire :tspr_cspr_ex3_tspr_rt_31_31
  wire :tspr_cspr_ex3_tspr_rt_32_32
  wire :tspr_cspr_ex3_tspr_rt_33_33
  wire :tspr_cspr_ex3_tspr_rt_34_34
  wire :tspr_cspr_ex3_tspr_rt_35_35
  wire :tspr_cspr_ex3_tspr_rt_36_36
  wire :tspr_cspr_ex3_tspr_rt_37_37
  wire :tspr_cspr_ex3_tspr_rt_38_38
  wire :tspr_cspr_ex3_tspr_rt_39_39
  wire :tspr_cspr_ex3_tspr_rt_40_40
  wire :tspr_cspr_ex3_tspr_rt_41_41
  wire :tspr_cspr_ex3_tspr_rt_42_42
  wire :tspr_cspr_ex3_tspr_rt_43_43
  wire :tspr_cspr_ex3_tspr_rt_44_44
  wire :tspr_cspr_ex3_tspr_rt_45_45
  wire :tspr_cspr_ex3_tspr_rt_46_46
  wire :tspr_cspr_ex3_tspr_rt_47_47
  wire :tspr_cspr_ex3_tspr_rt_48_48
  wire :tspr_cspr_ex3_tspr_rt_49_49
  wire :tspr_cspr_ex3_tspr_rt_50_50
  wire :tspr_cspr_ex3_tspr_rt_51_51
  wire :tspr_cspr_ex3_tspr_rt_52_52
  wire :tspr_cspr_ex3_tspr_rt_53_53
  wire :tspr_cspr_ex3_tspr_rt_54_54
  wire :tspr_cspr_ex3_tspr_rt_55_55
  wire :tspr_cspr_ex3_tspr_rt_56_56
  wire :tspr_cspr_ex3_tspr_rt_57_57
  wire :tspr_cspr_ex3_tspr_rt_58_58
  wire :tspr_cspr_ex3_tspr_rt_59_59
  wire :tspr_cspr_ex3_tspr_rt_60_60
  wire :tspr_cspr_ex3_tspr_rt_61_61
  wire :tspr_cspr_ex3_tspr_rt_62_62
  wire :tspr_cspr_ex3_tspr_rt_63_63

  instance :xu_spr_tspr_llbust_err_rpt, TriDirectErrRpt178
  port :vdd => [:xu_spr_tspr_llbust_err_rpt, :vd]
  port :gnd => [:xu_spr_tspr_llbust_err_rpt, :gd]
  port :xu_spr_tspr_llbust_err_rpt_err_in => [:xu_spr_tspr_llbust_err_rpt, :err_in]
  port [:xu_spr_tspr_llbust_err_rpt, :err_out] => :xu_spr_tspr_llbust_err_rpt_err_out

  instance :xu_spr_tspr_wdt_err_rpt, TriDirectErrRpt
  port :vdd => [:xu_spr_tspr_wdt_err_rpt, :vd]
  port :gnd => [:xu_spr_tspr_wdt_err_rpt, :gd]
  port :err_wdt_reset_q => [:xu_spr_tspr_wdt_err_rpt, :err_in]
  port [:xu_spr_tspr_wdt_err_rpt, :err_out] => :xu_pc_err_wdt_reset

  instance :ccr3_latch, TriSerRlmregP161
  port :vdd => [:ccr3_latch, :vd]
  port :gnd => [:ccr3_latch, :gd]
  port :clk => [:ccr3_latch, :clk]
  port :rst => [:ccr3_latch, :rst]
  port :ccr3_act => [:ccr3_latch, :act]
  port :ccfg_sl_force => [:ccr3_latch, :force_t]
  port :ccfg_sl_thold_0_b => [:ccr3_latch, :thold_b]
  port :d_mode_dc => [:ccr3_latch, :d_mode]
  port :sg_0 => [:ccr3_latch, :sg]
  port :delay_lclkr_dc => [:ccr3_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ccr3_latch, :mpw1_b]
  port :mpw2_dc_b => [:ccr3_latch, :mpw2_b]
  port :ccr3_latch_scin => [:ccr3_latch, :scin]
  port :ccr3_d => [:ccr3_latch, :din]
  port [:ccr3_latch, :scout] => :ccr3_latch_scout
  port [:ccr3_latch, :dout] => :ccr3_q

  instance :csrr0_latch_gen_csrr0_latch, TriSerRlmregP179
  port :vdd => [:csrr0_latch_gen_csrr0_latch, :vd]
  port :gnd => [:csrr0_latch_gen_csrr0_latch, :gd]
  port :clk => [:csrr0_latch_gen_csrr0_latch, :clk]
  port :rst => [:csrr0_latch_gen_csrr0_latch, :rst]
  port :csrr0_act => [:csrr0_latch_gen_csrr0_latch, :act]
  port :func_sl_force => [:csrr0_latch_gen_csrr0_latch, :force_t]
  port :func_sl_thold_0_b => [:csrr0_latch_gen_csrr0_latch, :thold_b]
  port :d_mode_dc => [:csrr0_latch_gen_csrr0_latch, :d_mode]
  port :sg_0 => [:csrr0_latch_gen_csrr0_latch, :sg]
  port :delay_lclkr_dc => [:csrr0_latch_gen_csrr0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:csrr0_latch_gen_csrr0_latch, :mpw1_b]
  port :mpw2_dc_b => [:csrr0_latch_gen_csrr0_latch, :mpw2_b]
  port :csrr0_latch_gen_csrr0_latch_scin => [:csrr0_latch_gen_csrr0_latch, :scin]
  port :csrr0_d => [:csrr0_latch_gen_csrr0_latch, :din]
  port [:csrr0_latch_gen_csrr0_latch, :scout] => :csrr0_latch_gen_csrr0_latch_scout
  port [:csrr0_latch_gen_csrr0_latch, :dout] => :csrr0_q

  instance :csrr1_latch_gen_csrr1_latch, TriSerRlmregP180
  port :vdd => [:csrr1_latch_gen_csrr1_latch, :vd]
  port :gnd => [:csrr1_latch_gen_csrr1_latch, :gd]
  port :clk => [:csrr1_latch_gen_csrr1_latch, :clk]
  port :rst => [:csrr1_latch_gen_csrr1_latch, :rst]
  port :csrr1_act => [:csrr1_latch_gen_csrr1_latch, :act]
  port :func_sl_force => [:csrr1_latch_gen_csrr1_latch, :force_t]
  port :func_sl_thold_0_b => [:csrr1_latch_gen_csrr1_latch, :thold_b]
  port :d_mode_dc => [:csrr1_latch_gen_csrr1_latch, :d_mode]
  port :sg_0 => [:csrr1_latch_gen_csrr1_latch, :sg]
  port :delay_lclkr_dc => [:csrr1_latch_gen_csrr1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:csrr1_latch_gen_csrr1_latch, :mpw1_b]
  port :mpw2_dc_b => [:csrr1_latch_gen_csrr1_latch, :mpw2_b]
  port :csrr1_latch_gen_csrr1_latch_scin => [:csrr1_latch_gen_csrr1_latch, :scin]
  port :csrr1_d => [:csrr1_latch_gen_csrr1_latch, :din]
  port [:csrr1_latch_gen_csrr1_latch, :scout] => :csrr1_latch_gen_csrr1_latch_scout
  port [:csrr1_latch_gen_csrr1_latch, :dout] => :csrr1_q

  instance :dbcr0_latch, TriSerRlmregP181
  port :vdd => [:dbcr0_latch, :vd]
  port :gnd => [:dbcr0_latch, :gd]
  port :clk => [:dbcr0_latch, :clk]
  port :rst => [:dbcr0_latch, :rst]
  port :dbcr0_act => [:dbcr0_latch, :act]
  port :dcfg_sl_force => [:dbcr0_latch, :force_t]
  port :dcfg_sl_thold_0_b => [:dbcr0_latch, :thold_b]
  port :d_mode_dc => [:dbcr0_latch, :d_mode]
  port :sg_0 => [:dbcr0_latch, :sg]
  port :delay_lclkr_dc => [:dbcr0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dbcr0_latch, :mpw1_b]
  port :mpw2_dc_b => [:dbcr0_latch, :mpw2_b]
  port :dbcr0_latch_scin => [:dbcr0_latch, :scin]
  port :dbcr0_d => [:dbcr0_latch, :din]
  port [:dbcr0_latch, :scout] => :dbcr0_latch_scout
  port [:dbcr0_latch, :dout] => :dbcr0_q

  instance :dbcr1_latch, TriSerRlmregP182
  port :vdd => [:dbcr1_latch, :vd]
  port :gnd => [:dbcr1_latch, :gd]
  port :clk => [:dbcr1_latch, :clk]
  port :rst => [:dbcr1_latch, :rst]
  port :dbcr1_act => [:dbcr1_latch, :act]
  port :func_sl_force => [:dbcr1_latch, :force_t]
  port :func_sl_thold_0_b => [:dbcr1_latch, :thold_b]
  port :d_mode_dc => [:dbcr1_latch, :d_mode]
  port :sg_0 => [:dbcr1_latch, :sg]
  port :delay_lclkr_dc => [:dbcr1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dbcr1_latch, :mpw1_b]
  port :mpw2_dc_b => [:dbcr1_latch, :mpw2_b]
  port :dbcr1_latch_scin => [:dbcr1_latch, :scin]
  port :dbcr1_d => [:dbcr1_latch, :din]
  port [:dbcr1_latch, :scout] => :dbcr1_latch_scout
  port [:dbcr1_latch, :dout] => :dbcr1_q

  instance :dbsr_latch, TriSerRlmregP183
  port :vdd => [:dbsr_latch, :vd]
  port :gnd => [:dbsr_latch, :gd]
  port :clk => [:dbsr_latch, :clk]
  port :rst => [:dbsr_latch, :rst]
  port :dbsr_act => [:dbsr_latch, :act]
  port :func_sl_force => [:dbsr_latch, :force_t]
  port :func_sl_thold_0_b => [:dbsr_latch, :thold_b]
  port :d_mode_dc => [:dbsr_latch, :d_mode]
  port :sg_0 => [:dbsr_latch, :sg]
  port :delay_lclkr_dc => [:dbsr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dbsr_latch, :mpw1_b]
  port :mpw2_dc_b => [:dbsr_latch, :mpw2_b]
  port :dbsr_latch_scin => [:dbsr_latch, :scin]
  port :dbsr_d => [:dbsr_latch, :din]
  port [:dbsr_latch, :scout] => :dbsr_latch_scout
  port [:dbsr_latch, :dout] => :dbsr_q

  instance :dear_latch, TriSerRlmregP184
  port :vdd => [:dear_latch, :vd]
  port :gnd => [:dear_latch, :gd]
  port :clk => [:dear_latch, :clk]
  port :rst => [:dear_latch, :rst]
  port :dear_act => [:dear_latch, :act]
  port :func_sl_force => [:dear_latch, :force_t]
  port :func_sl_thold_0_b => [:dear_latch, :thold_b]
  port :d_mode_dc => [:dear_latch, :d_mode]
  port :sg_0 => [:dear_latch, :sg]
  port :delay_lclkr_dc => [:dear_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dear_latch, :mpw1_b]
  port :mpw2_dc_b => [:dear_latch, :mpw2_b]
  port :dear_latch_scin => [:dear_latch, :scin]
  port :dear_d => [:dear_latch, :din]
  port [:dear_latch, :scout] => :dear_latch_scout
  port [:dear_latch, :dout] => :dear_q

  instance :dec_latch, TriSerRlmregP185
  port :vdd => [:dec_latch, :vd]
  port :gnd => [:dec_latch, :gd]
  port :clk => [:dec_latch, :clk]
  port :rst => [:dec_latch, :rst]
  port :dec_act => [:dec_latch, :act]
  port :func_slp_sl_force => [:dec_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:dec_latch, :thold_b]
  port :d_mode_dc => [:dec_latch, :d_mode]
  port :sg_0 => [:dec_latch, :sg]
  port :delay_lclkr_dc => [:dec_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dec_latch, :mpw1_b]
  port :mpw2_dc_b => [:dec_latch, :mpw2_b]
  port :dec_latch_scin => [:dec_latch, :scin]
  port :dec_d => [:dec_latch, :din]
  port [:dec_latch, :scout] => :dec_latch_scout
  port [:dec_latch, :dout] => :dec_q

  instance :decar_latch_gen_decar_latch, TriSerRlmregP185
  port :vdd => [:decar_latch_gen_decar_latch, :vd]
  port :gnd => [:decar_latch_gen_decar_latch, :gd]
  port :clk => [:decar_latch_gen_decar_latch, :clk]
  port :rst => [:decar_latch_gen_decar_latch, :rst]
  port :decar_act => [:decar_latch_gen_decar_latch, :act]
  port :func_sl_force => [:decar_latch_gen_decar_latch, :force_t]
  port :func_sl_thold_0_b => [:decar_latch_gen_decar_latch, :thold_b]
  port :d_mode_dc => [:decar_latch_gen_decar_latch, :d_mode]
  port :sg_0 => [:decar_latch_gen_decar_latch, :sg]
  port :delay_lclkr_dc => [:decar_latch_gen_decar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:decar_latch_gen_decar_latch, :mpw1_b]
  port :mpw2_dc_b => [:decar_latch_gen_decar_latch, :mpw2_b]
  port :decar_latch_gen_decar_latch_scin => [:decar_latch_gen_decar_latch, :scin]
  port :decar_d => [:decar_latch_gen_decar_latch, :din]
  port [:decar_latch_gen_decar_latch, :scout] => :decar_latch_gen_decar_latch_scout
  port [:decar_latch_gen_decar_latch, :dout] => :decar_q

  instance :dnhdr_latch, TriSerRlmregP186
  port :vdd => [:dnhdr_latch, :vd]
  port :gnd => [:dnhdr_latch, :gd]
  port :clk => [:dnhdr_latch, :clk]
  port :rst => [:dnhdr_latch, :rst]
  port :dnhdr_act => [:dnhdr_latch, :act]
  port :dcfg_sl_force => [:dnhdr_latch, :force_t]
  port :dcfg_sl_thold_0_b => [:dnhdr_latch, :thold_b]
  port :d_mode_dc => [:dnhdr_latch, :d_mode]
  port :sg_0 => [:dnhdr_latch, :sg]
  port :delay_lclkr_dc => [:dnhdr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dnhdr_latch, :mpw1_b]
  port :mpw2_dc_b => [:dnhdr_latch, :mpw2_b]
  port :dnhdr_latch_scin => [:dnhdr_latch, :scin]
  port :dnhdr_d => [:dnhdr_latch, :din]
  port [:dnhdr_latch, :scout] => :dnhdr_latch_scout
  port [:dnhdr_latch, :dout] => :dnhdr_q

  instance :epcr_latch_gen_epcr_latch, TriSerRlmregP187
  port :vdd => [:epcr_latch_gen_epcr_latch, :vd]
  port :gnd => [:epcr_latch_gen_epcr_latch, :gd]
  port :clk => [:epcr_latch_gen_epcr_latch, :clk]
  port :rst => [:epcr_latch_gen_epcr_latch, :rst]
  port :epcr_act => [:epcr_latch_gen_epcr_latch, :act]
  port :func_sl_force => [:epcr_latch_gen_epcr_latch, :force_t]
  port :func_sl_thold_0_b => [:epcr_latch_gen_epcr_latch, :thold_b]
  port :d_mode_dc => [:epcr_latch_gen_epcr_latch, :d_mode]
  port :sg_0 => [:epcr_latch_gen_epcr_latch, :sg]
  port :delay_lclkr_dc => [:epcr_latch_gen_epcr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:epcr_latch_gen_epcr_latch, :mpw1_b]
  port :mpw2_dc_b => [:epcr_latch_gen_epcr_latch, :mpw2_b]
  port :epcr_latch_gen_epcr_latch_scin => [:epcr_latch_gen_epcr_latch, :scin]
  port :epcr_d => [:epcr_latch_gen_epcr_latch, :din]
  port [:epcr_latch_gen_epcr_latch, :scout] => :epcr_latch_gen_epcr_latch_scout
  port [:epcr_latch_gen_epcr_latch, :dout] => :epcr_q

  instance :esr_latch, TriSerRlmregP188
  port :vdd => [:esr_latch, :vd]
  port :gnd => [:esr_latch, :gd]
  port :clk => [:esr_latch, :clk]
  port :rst => [:esr_latch, :rst]
  port :esr_act => [:esr_latch, :act]
  port :func_sl_force => [:esr_latch, :force_t]
  port :func_sl_thold_0_b => [:esr_latch, :thold_b]
  port :d_mode_dc => [:esr_latch, :d_mode]
  port :sg_0 => [:esr_latch, :sg]
  port :delay_lclkr_dc => [:esr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:esr_latch, :mpw1_b]
  port :mpw2_dc_b => [:esr_latch, :mpw2_b]
  port :esr_latch_scin => [:esr_latch, :scin]
  port :esr_d => [:esr_latch, :din]
  port [:esr_latch, :scout] => :esr_latch_scout
  port [:esr_latch, :dout] => :esr_q

  instance :gdear_latch_gen_gdear_latch, TriSerRlmregP184
  port :vdd => [:gdear_latch_gen_gdear_latch, :vd]
  port :gnd => [:gdear_latch_gen_gdear_latch, :gd]
  port :clk => [:gdear_latch_gen_gdear_latch, :clk]
  port :rst => [:gdear_latch_gen_gdear_latch, :rst]
  port :gdear_act => [:gdear_latch_gen_gdear_latch, :act]
  port :func_sl_force => [:gdear_latch_gen_gdear_latch, :force_t]
  port :func_sl_thold_0_b => [:gdear_latch_gen_gdear_latch, :thold_b]
  port :d_mode_dc => [:gdear_latch_gen_gdear_latch, :d_mode]
  port :sg_0 => [:gdear_latch_gen_gdear_latch, :sg]
  port :delay_lclkr_dc => [:gdear_latch_gen_gdear_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gdear_latch_gen_gdear_latch, :mpw1_b]
  port :mpw2_dc_b => [:gdear_latch_gen_gdear_latch, :mpw2_b]
  port :gdear_latch_gen_gdear_latch_scin => [:gdear_latch_gen_gdear_latch, :scin]
  port :gdear_d => [:gdear_latch_gen_gdear_latch, :din]
  port [:gdear_latch_gen_gdear_latch, :scout] => :gdear_latch_gen_gdear_latch_scout
  port [:gdear_latch_gen_gdear_latch, :dout] => :gdear_q

  instance :gdec_latch_gen_gdec_latch, TriSerRlmregP185
  port :vdd => [:gdec_latch_gen_gdec_latch, :vd]
  port :gnd => [:gdec_latch_gen_gdec_latch, :gd]
  port :clk => [:gdec_latch_gen_gdec_latch, :clk]
  port :rst => [:gdec_latch_gen_gdec_latch, :rst]
  port :gdec_act => [:gdec_latch_gen_gdec_latch, :act]
  port :func_slp_sl_force => [:gdec_latch_gen_gdec_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:gdec_latch_gen_gdec_latch, :thold_b]
  port :d_mode_dc => [:gdec_latch_gen_gdec_latch, :d_mode]
  port :sg_0 => [:gdec_latch_gen_gdec_latch, :sg]
  port :delay_lclkr_dc => [:gdec_latch_gen_gdec_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gdec_latch_gen_gdec_latch, :mpw1_b]
  port :mpw2_dc_b => [:gdec_latch_gen_gdec_latch, :mpw2_b]
  port :gdec_latch_gen_gdec_latch_scin => [:gdec_latch_gen_gdec_latch, :scin]
  port :gdec_d => [:gdec_latch_gen_gdec_latch, :din]
  port [:gdec_latch_gen_gdec_latch, :scout] => :gdec_latch_gen_gdec_latch_scout
  port [:gdec_latch_gen_gdec_latch, :dout] => :gdec_q

  instance :gdecar_latch_gen_gdecar_latch, TriSerRlmregP185
  port :vdd => [:gdecar_latch_gen_gdecar_latch, :vd]
  port :gnd => [:gdecar_latch_gen_gdecar_latch, :gd]
  port :clk => [:gdecar_latch_gen_gdecar_latch, :clk]
  port :rst => [:gdecar_latch_gen_gdecar_latch, :rst]
  port :gdecar_act => [:gdecar_latch_gen_gdecar_latch, :act]
  port :func_sl_force => [:gdecar_latch_gen_gdecar_latch, :force_t]
  port :func_sl_thold_0_b => [:gdecar_latch_gen_gdecar_latch, :thold_b]
  port :d_mode_dc => [:gdecar_latch_gen_gdecar_latch, :d_mode]
  port :sg_0 => [:gdecar_latch_gen_gdecar_latch, :sg]
  port :delay_lclkr_dc => [:gdecar_latch_gen_gdecar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gdecar_latch_gen_gdecar_latch, :mpw1_b]
  port :mpw2_dc_b => [:gdecar_latch_gen_gdecar_latch, :mpw2_b]
  port :gdecar_latch_gen_gdecar_latch_scin => [:gdecar_latch_gen_gdecar_latch, :scin]
  port :gdecar_d => [:gdecar_latch_gen_gdecar_latch, :din]
  port [:gdecar_latch_gen_gdecar_latch, :scout] => :gdecar_latch_gen_gdecar_latch_scout
  port [:gdecar_latch_gen_gdecar_latch, :dout] => :gdecar_q

  instance :gesr_latch_gen_gesr_latch, TriSerRlmregP188
  port :vdd => [:gesr_latch_gen_gesr_latch, :vd]
  port :gnd => [:gesr_latch_gen_gesr_latch, :gd]
  port :clk => [:gesr_latch_gen_gesr_latch, :clk]
  port :rst => [:gesr_latch_gen_gesr_latch, :rst]
  port :gesr_act => [:gesr_latch_gen_gesr_latch, :act]
  port :func_sl_force => [:gesr_latch_gen_gesr_latch, :force_t]
  port :func_sl_thold_0_b => [:gesr_latch_gen_gesr_latch, :thold_b]
  port :d_mode_dc => [:gesr_latch_gen_gesr_latch, :d_mode]
  port :sg_0 => [:gesr_latch_gen_gesr_latch, :sg]
  port :delay_lclkr_dc => [:gesr_latch_gen_gesr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gesr_latch_gen_gesr_latch, :mpw1_b]
  port :mpw2_dc_b => [:gesr_latch_gen_gesr_latch, :mpw2_b]
  port :gesr_latch_gen_gesr_latch_scin => [:gesr_latch_gen_gesr_latch, :scin]
  port :gesr_d => [:gesr_latch_gen_gesr_latch, :din]
  port [:gesr_latch_gen_gesr_latch, :scout] => :gesr_latch_gen_gesr_latch_scout
  port [:gesr_latch_gen_gesr_latch, :dout] => :gesr_q

  instance :gpir_latch_gen_gpir_latch, TriSerRlmregP115
  port :vdd => [:gpir_latch_gen_gpir_latch, :vd]
  port :gnd => [:gpir_latch_gen_gpir_latch, :gd]
  port :clk => [:gpir_latch_gen_gpir_latch, :clk]
  port :rst => [:gpir_latch_gen_gpir_latch, :rst]
  port :gpir_act => [:gpir_latch_gen_gpir_latch, :act]
  port :func_sl_force => [:gpir_latch_gen_gpir_latch, :force_t]
  port :func_sl_thold_0_b => [:gpir_latch_gen_gpir_latch, :thold_b]
  port :d_mode_dc => [:gpir_latch_gen_gpir_latch, :d_mode]
  port :sg_0 => [:gpir_latch_gen_gpir_latch, :sg]
  port :delay_lclkr_dc => [:gpir_latch_gen_gpir_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gpir_latch_gen_gpir_latch, :mpw1_b]
  port :mpw2_dc_b => [:gpir_latch_gen_gpir_latch, :mpw2_b]
  port :gpir_latch_gen_gpir_latch_scin => [:gpir_latch_gen_gpir_latch, :scin]
  port :gpir_d => [:gpir_latch_gen_gpir_latch, :din]
  port [:gpir_latch_gen_gpir_latch, :scout] => :gpir_latch_gen_gpir_latch_scout
  port [:gpir_latch_gen_gpir_latch, :dout] => :gpir_q

  instance :gsrr0_latch_gen_gsrr0_latch, TriSerRlmregP179
  port :vdd => [:gsrr0_latch_gen_gsrr0_latch, :vd]
  port :gnd => [:gsrr0_latch_gen_gsrr0_latch, :gd]
  port :clk => [:gsrr0_latch_gen_gsrr0_latch, :clk]
  port :rst => [:gsrr0_latch_gen_gsrr0_latch, :rst]
  port :gsrr0_act => [:gsrr0_latch_gen_gsrr0_latch, :act]
  port :func_sl_force => [:gsrr0_latch_gen_gsrr0_latch, :force_t]
  port :func_sl_thold_0_b => [:gsrr0_latch_gen_gsrr0_latch, :thold_b]
  port :d_mode_dc => [:gsrr0_latch_gen_gsrr0_latch, :d_mode]
  port :sg_0 => [:gsrr0_latch_gen_gsrr0_latch, :sg]
  port :delay_lclkr_dc => [:gsrr0_latch_gen_gsrr0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gsrr0_latch_gen_gsrr0_latch, :mpw1_b]
  port :mpw2_dc_b => [:gsrr0_latch_gen_gsrr0_latch, :mpw2_b]
  port :gsrr0_latch_gen_gsrr0_latch_scin => [:gsrr0_latch_gen_gsrr0_latch, :scin]
  port :gsrr0_d => [:gsrr0_latch_gen_gsrr0_latch, :din]
  port [:gsrr0_latch_gen_gsrr0_latch, :scout] => :gsrr0_latch_gen_gsrr0_latch_scout
  port [:gsrr0_latch_gen_gsrr0_latch, :dout] => :gsrr0_q

  instance :gsrr1_latch_gen_gsrr1_latch, TriSerRlmregP180
  port :vdd => [:gsrr1_latch_gen_gsrr1_latch, :vd]
  port :gnd => [:gsrr1_latch_gen_gsrr1_latch, :gd]
  port :clk => [:gsrr1_latch_gen_gsrr1_latch, :clk]
  port :rst => [:gsrr1_latch_gen_gsrr1_latch, :rst]
  port :gsrr1_act => [:gsrr1_latch_gen_gsrr1_latch, :act]
  port :func_sl_force => [:gsrr1_latch_gen_gsrr1_latch, :force_t]
  port :func_sl_thold_0_b => [:gsrr1_latch_gen_gsrr1_latch, :thold_b]
  port :d_mode_dc => [:gsrr1_latch_gen_gsrr1_latch, :d_mode]
  port :sg_0 => [:gsrr1_latch_gen_gsrr1_latch, :sg]
  port :delay_lclkr_dc => [:gsrr1_latch_gen_gsrr1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gsrr1_latch_gen_gsrr1_latch, :mpw1_b]
  port :mpw2_dc_b => [:gsrr1_latch_gen_gsrr1_latch, :mpw2_b]
  port :gsrr1_latch_gen_gsrr1_latch_scin => [:gsrr1_latch_gen_gsrr1_latch, :scin]
  port :gsrr1_d => [:gsrr1_latch_gen_gsrr1_latch, :din]
  port [:gsrr1_latch_gen_gsrr1_latch, :scout] => :gsrr1_latch_gen_gsrr1_latch_scout
  port [:gsrr1_latch_gen_gsrr1_latch, :dout] => :gsrr1_q

  instance :gtcr_latch_gen_gtcr_latch, TriSerRlmregP187
  port :vdd => [:gtcr_latch_gen_gtcr_latch, :vd]
  port :gnd => [:gtcr_latch_gen_gtcr_latch, :gd]
  port :clk => [:gtcr_latch_gen_gtcr_latch, :clk]
  port :rst => [:gtcr_latch_gen_gtcr_latch, :rst]
  port :gtcr_act => [:gtcr_latch_gen_gtcr_latch, :act]
  port :func_sl_force => [:gtcr_latch_gen_gtcr_latch, :force_t]
  port :func_sl_thold_0_b => [:gtcr_latch_gen_gtcr_latch, :thold_b]
  port :d_mode_dc => [:gtcr_latch_gen_gtcr_latch, :d_mode]
  port :sg_0 => [:gtcr_latch_gen_gtcr_latch, :sg]
  port :delay_lclkr_dc => [:gtcr_latch_gen_gtcr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gtcr_latch_gen_gtcr_latch, :mpw1_b]
  port :mpw2_dc_b => [:gtcr_latch_gen_gtcr_latch, :mpw2_b]
  port :gtcr_latch_gen_gtcr_latch_scin => [:gtcr_latch_gen_gtcr_latch, :scin]
  port :gtcr_d => [:gtcr_latch_gen_gtcr_latch, :din]
  port [:gtcr_latch_gen_gtcr_latch, :scout] => :gtcr_latch_gen_gtcr_latch_scout
  port [:gtcr_latch_gen_gtcr_latch, :dout] => :gtcr_q

  instance :gtsr_latch_gen_gtsr_latch, TriSerRlmregP166
  port :vdd => [:gtsr_latch_gen_gtsr_latch, :vd]
  port :gnd => [:gtsr_latch_gen_gtsr_latch, :gd]
  port :clk => [:gtsr_latch_gen_gtsr_latch, :clk]
  port :rst => [:gtsr_latch_gen_gtsr_latch, :rst]
  port :gtsr_act => [:gtsr_latch_gen_gtsr_latch, :act]
  port :func_slp_sl_force => [:gtsr_latch_gen_gtsr_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:gtsr_latch_gen_gtsr_latch, :thold_b]
  port :d_mode_dc => [:gtsr_latch_gen_gtsr_latch, :d_mode]
  port :sg_0 => [:gtsr_latch_gen_gtsr_latch, :sg]
  port :delay_lclkr_dc => [:gtsr_latch_gen_gtsr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gtsr_latch_gen_gtsr_latch, :mpw1_b]
  port :mpw2_dc_b => [:gtsr_latch_gen_gtsr_latch, :mpw2_b]
  port :gtsr_latch_gen_gtsr_latch_scin => [:gtsr_latch_gen_gtsr_latch, :scin]
  port :gtsr_d => [:gtsr_latch_gen_gtsr_latch, :din]
  port [:gtsr_latch_gen_gtsr_latch, :scout] => :gtsr_latch_gen_gtsr_latch_scout
  port [:gtsr_latch_gen_gtsr_latch, :dout] => :gtsr_q

  instance :mcsr_latch_gen_mcsr_latch, TriSerRlmregP186
  port :vdd => [:mcsr_latch_gen_mcsr_latch, :vd]
  port :gnd => [:mcsr_latch_gen_mcsr_latch, :gd]
  port :clk => [:mcsr_latch_gen_mcsr_latch, :clk]
  port :rst => [:mcsr_latch_gen_mcsr_latch, :rst]
  port :mcsr_act => [:mcsr_latch_gen_mcsr_latch, :act]
  port :func_sl_force => [:mcsr_latch_gen_mcsr_latch, :force_t]
  port :func_sl_thold_0_b => [:mcsr_latch_gen_mcsr_latch, :thold_b]
  port :d_mode_dc => [:mcsr_latch_gen_mcsr_latch, :d_mode]
  port :sg_0 => [:mcsr_latch_gen_mcsr_latch, :sg]
  port :delay_lclkr_dc => [:mcsr_latch_gen_mcsr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:mcsr_latch_gen_mcsr_latch, :mpw1_b]
  port :mpw2_dc_b => [:mcsr_latch_gen_mcsr_latch, :mpw2_b]
  port :mcsr_latch_gen_mcsr_latch_scin => [:mcsr_latch_gen_mcsr_latch, :scin]
  port :mcsr_d => [:mcsr_latch_gen_mcsr_latch, :din]
  port [:mcsr_latch_gen_mcsr_latch, :scout] => :mcsr_latch_gen_mcsr_latch_scout
  port [:mcsr_latch_gen_mcsr_latch, :dout] => :mcsr_q

  instance :mcsrr0_latch_gen_mcsrr0_latch, TriSerRlmregP179
  port :vdd => [:mcsrr0_latch_gen_mcsrr0_latch, :vd]
  port :gnd => [:mcsrr0_latch_gen_mcsrr0_latch, :gd]
  port :clk => [:mcsrr0_latch_gen_mcsrr0_latch, :clk]
  port :rst => [:mcsrr0_latch_gen_mcsrr0_latch, :rst]
  port :mcsrr0_act => [:mcsrr0_latch_gen_mcsrr0_latch, :act]
  port :func_sl_force => [:mcsrr0_latch_gen_mcsrr0_latch, :force_t]
  port :func_sl_thold_0_b => [:mcsrr0_latch_gen_mcsrr0_latch, :thold_b]
  port :d_mode_dc => [:mcsrr0_latch_gen_mcsrr0_latch, :d_mode]
  port :sg_0 => [:mcsrr0_latch_gen_mcsrr0_latch, :sg]
  port :delay_lclkr_dc => [:mcsrr0_latch_gen_mcsrr0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:mcsrr0_latch_gen_mcsrr0_latch, :mpw1_b]
  port :mpw2_dc_b => [:mcsrr0_latch_gen_mcsrr0_latch, :mpw2_b]
  port :mcsrr0_latch_gen_mcsrr0_latch_scin => [:mcsrr0_latch_gen_mcsrr0_latch, :scin]
  port :mcsrr0_d => [:mcsrr0_latch_gen_mcsrr0_latch, :din]
  port [:mcsrr0_latch_gen_mcsrr0_latch, :scout] => :mcsrr0_latch_gen_mcsrr0_latch_scout
  port [:mcsrr0_latch_gen_mcsrr0_latch, :dout] => :mcsrr0_q

  instance :mcsrr1_latch_gen_mcsrr1_latch, TriSerRlmregP180
  port :vdd => [:mcsrr1_latch_gen_mcsrr1_latch, :vd]
  port :gnd => [:mcsrr1_latch_gen_mcsrr1_latch, :gd]
  port :clk => [:mcsrr1_latch_gen_mcsrr1_latch, :clk]
  port :rst => [:mcsrr1_latch_gen_mcsrr1_latch, :rst]
  port :mcsrr1_act => [:mcsrr1_latch_gen_mcsrr1_latch, :act]
  port :func_sl_force => [:mcsrr1_latch_gen_mcsrr1_latch, :force_t]
  port :func_sl_thold_0_b => [:mcsrr1_latch_gen_mcsrr1_latch, :thold_b]
  port :d_mode_dc => [:mcsrr1_latch_gen_mcsrr1_latch, :d_mode]
  port :sg_0 => [:mcsrr1_latch_gen_mcsrr1_latch, :sg]
  port :delay_lclkr_dc => [:mcsrr1_latch_gen_mcsrr1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:mcsrr1_latch_gen_mcsrr1_latch, :mpw1_b]
  port :mpw2_dc_b => [:mcsrr1_latch_gen_mcsrr1_latch, :mpw2_b]
  port :mcsrr1_latch_gen_mcsrr1_latch_scin => [:mcsrr1_latch_gen_mcsrr1_latch, :scin]
  port :mcsrr1_d => [:mcsrr1_latch_gen_mcsrr1_latch, :din]
  port [:mcsrr1_latch_gen_mcsrr1_latch, :scout] => :mcsrr1_latch_gen_mcsrr1_latch_scout
  port [:mcsrr1_latch_gen_mcsrr1_latch, :dout] => :mcsrr1_q

  instance :msr_latch, TriSerRlmregP180
  port :vdd => [:msr_latch, :vd]
  port :gnd => [:msr_latch, :gd]
  port :clk => [:msr_latch, :clk]
  port :rst => [:msr_latch, :rst]
  port :msr_act => [:msr_latch, :act]
  port :ccfg_sl_force => [:msr_latch, :force_t]
  port :ccfg_sl_thold_0_b => [:msr_latch, :thold_b]
  port :d_mode_dc => [:msr_latch, :d_mode]
  port :sg_0 => [:msr_latch, :sg]
  port :delay_lclkr_dc => [:msr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:msr_latch, :mpw1_b]
  port :mpw2_dc_b => [:msr_latch, :mpw2_b]
  port :msr_latch_scin => [:msr_latch, :scin]
  port :msr_d => [:msr_latch, :din]
  port [:msr_latch, :scout] => :msr_latch_scout
  port [:msr_latch, :dout] => :msr_q

  instance :msrp_latch_gen_msrp_latch, TriSerRlmregP161
  port :vdd => [:msrp_latch_gen_msrp_latch, :vd]
  port :gnd => [:msrp_latch_gen_msrp_latch, :gd]
  port :clk => [:msrp_latch_gen_msrp_latch, :clk]
  port :rst => [:msrp_latch_gen_msrp_latch, :rst]
  port :msrp_act => [:msrp_latch_gen_msrp_latch, :act]
  port :func_sl_force => [:msrp_latch_gen_msrp_latch, :force_t]
  port :func_sl_thold_0_b => [:msrp_latch_gen_msrp_latch, :thold_b]
  port :d_mode_dc => [:msrp_latch_gen_msrp_latch, :d_mode]
  port :sg_0 => [:msrp_latch_gen_msrp_latch, :sg]
  port :delay_lclkr_dc => [:msrp_latch_gen_msrp_latch, :delay_lclkr]
  port :mpw1_dc_b => [:msrp_latch_gen_msrp_latch, :mpw1_b]
  port :mpw2_dc_b => [:msrp_latch_gen_msrp_latch, :mpw2_b]
  port :msrp_latch_gen_msrp_latch_scin => [:msrp_latch_gen_msrp_latch, :scin]
  port :msrp_d => [:msrp_latch_gen_msrp_latch, :din]
  port [:msrp_latch_gen_msrp_latch, :scout] => :msrp_latch_gen_msrp_latch_scout
  port [:msrp_latch_gen_msrp_latch, :dout] => :msrp_q

  instance :siar_latch, TriSerRlmregP184
  port :vdd => [:siar_latch, :vd]
  port :gnd => [:siar_latch, :gd]
  port :clk => [:siar_latch, :clk]
  port :rst => [:siar_latch, :rst]
  port :siar_act => [:siar_latch, :act]
  port :func_sl_force => [:siar_latch, :force_t]
  port :func_sl_thold_0_b => [:siar_latch, :thold_b]
  port :d_mode_dc => [:siar_latch, :d_mode]
  port :sg_0 => [:siar_latch, :sg]
  port :delay_lclkr_dc => [:siar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:siar_latch, :mpw1_b]
  port :mpw2_dc_b => [:siar_latch, :mpw2_b]
  port :siar_latch_scin => [:siar_latch, :scin]
  port :siar_d => [:siar_latch, :din]
  port [:siar_latch, :scout] => :siar_latch_scout
  port [:siar_latch, :dout] => :siar_q

  instance :srr0_latch, TriSerRlmregP179
  port :vdd => [:srr0_latch, :vd]
  port :gnd => [:srr0_latch, :gd]
  port :clk => [:srr0_latch, :clk]
  port :rst => [:srr0_latch, :rst]
  port :srr0_act => [:srr0_latch, :act]
  port :func_sl_force => [:srr0_latch, :force_t]
  port :func_sl_thold_0_b => [:srr0_latch, :thold_b]
  port :d_mode_dc => [:srr0_latch, :d_mode]
  port :sg_0 => [:srr0_latch, :sg]
  port :delay_lclkr_dc => [:srr0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:srr0_latch, :mpw1_b]
  port :mpw2_dc_b => [:srr0_latch, :mpw2_b]
  port :srr0_latch_scin => [:srr0_latch, :scin]
  port :srr0_d => [:srr0_latch, :din]
  port [:srr0_latch, :scout] => :srr0_latch_scout
  port [:srr0_latch, :dout] => :srr0_q

  instance :srr1_latch, TriSerRlmregP180
  port :vdd => [:srr1_latch, :vd]
  port :gnd => [:srr1_latch, :gd]
  port :clk => [:srr1_latch, :clk]
  port :rst => [:srr1_latch, :rst]
  port :srr1_act => [:srr1_latch, :act]
  port :func_sl_force => [:srr1_latch, :force_t]
  port :func_sl_thold_0_b => [:srr1_latch, :thold_b]
  port :d_mode_dc => [:srr1_latch, :d_mode]
  port :sg_0 => [:srr1_latch, :sg]
  port :delay_lclkr_dc => [:srr1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:srr1_latch, :mpw1_b]
  port :mpw2_dc_b => [:srr1_latch, :mpw2_b]
  port :srr1_latch_scin => [:srr1_latch, :scin]
  port :srr1_d => [:srr1_latch, :din]
  port [:srr1_latch, :scout] => :srr1_latch_scout
  port [:srr1_latch, :dout] => :srr1_q

  instance :tcr_latch_gen_tcr_latch, TriSerRlmregP189
  port :vdd => [:tcr_latch_gen_tcr_latch, :vd]
  port :gnd => [:tcr_latch_gen_tcr_latch, :gd]
  port :clk => [:tcr_latch_gen_tcr_latch, :clk]
  port :rst => [:tcr_latch_gen_tcr_latch, :rst]
  port :tcr_act => [:tcr_latch_gen_tcr_latch, :act]
  port :func_sl_force => [:tcr_latch_gen_tcr_latch, :force_t]
  port :func_sl_thold_0_b => [:tcr_latch_gen_tcr_latch, :thold_b]
  port :d_mode_dc => [:tcr_latch_gen_tcr_latch, :d_mode]
  port :sg_0 => [:tcr_latch_gen_tcr_latch, :sg]
  port :delay_lclkr_dc => [:tcr_latch_gen_tcr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:tcr_latch_gen_tcr_latch, :mpw1_b]
  port :mpw2_dc_b => [:tcr_latch_gen_tcr_latch, :mpw2_b]
  port :tcr_latch_gen_tcr_latch_scin => [:tcr_latch_gen_tcr_latch, :scin]
  port :tcr_d => [:tcr_latch_gen_tcr_latch, :din]
  port [:tcr_latch_gen_tcr_latch, :scout] => :tcr_latch_gen_tcr_latch_scout
  port [:tcr_latch_gen_tcr_latch, :dout] => :tcr_q

  instance :tsr_latch_gen_tsr_latch, TriSerRlmregP190
  port :vdd => [:tsr_latch_gen_tsr_latch, :vd]
  port :gnd => [:tsr_latch_gen_tsr_latch, :gd]
  port :clk => [:tsr_latch_gen_tsr_latch, :clk]
  port :rst => [:tsr_latch_gen_tsr_latch, :rst]
  port :tsr_act => [:tsr_latch_gen_tsr_latch, :act]
  port :func_slp_sl_force => [:tsr_latch_gen_tsr_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:tsr_latch_gen_tsr_latch, :thold_b]
  port :d_mode_dc => [:tsr_latch_gen_tsr_latch, :d_mode]
  port :sg_0 => [:tsr_latch_gen_tsr_latch, :sg]
  port :delay_lclkr_dc => [:tsr_latch_gen_tsr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:tsr_latch_gen_tsr_latch, :mpw1_b]
  port :mpw2_dc_b => [:tsr_latch_gen_tsr_latch, :mpw2_b]
  port :tsr_latch_gen_tsr_latch_scin => [:tsr_latch_gen_tsr_latch, :scin]
  port :tsr_d => [:tsr_latch_gen_tsr_latch, :din]
  port [:tsr_latch_gen_tsr_latch, :scout] => :tsr_latch_gen_tsr_latch_scout
  port [:tsr_latch_gen_tsr_latch, :dout] => :tsr_q

  instance :udec_latch_gen_udec_latch, TriSerRlmregP185
  port :vdd => [:udec_latch_gen_udec_latch, :vd]
  port :gnd => [:udec_latch_gen_udec_latch, :gd]
  port :clk => [:udec_latch_gen_udec_latch, :clk]
  port :rst => [:udec_latch_gen_udec_latch, :rst]
  port :udec_act => [:udec_latch_gen_udec_latch, :act]
  port :func_slp_sl_force => [:udec_latch_gen_udec_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:udec_latch_gen_udec_latch, :thold_b]
  port :d_mode_dc => [:udec_latch_gen_udec_latch, :d_mode]
  port :sg_0 => [:udec_latch_gen_udec_latch, :sg]
  port :delay_lclkr_dc => [:udec_latch_gen_udec_latch, :delay_lclkr]
  port :mpw1_dc_b => [:udec_latch_gen_udec_latch, :mpw1_b]
  port :mpw2_dc_b => [:udec_latch_gen_udec_latch, :mpw2_b]
  port :udec_latch_gen_udec_latch_scin => [:udec_latch_gen_udec_latch, :scin]
  port :udec_d => [:udec_latch_gen_udec_latch, :din]
  port [:udec_latch_gen_udec_latch, :scout] => :udec_latch_gen_udec_latch_scout
  port [:udec_latch_gen_udec_latch, :dout] => :udec_q

  instance :xucr1_latch, TriSerRlmregP190
  port :vdd => [:xucr1_latch, :vd]
  port :gnd => [:xucr1_latch, :gd]
  port :clk => [:xucr1_latch, :clk]
  port :rst => [:xucr1_latch, :rst]
  port :xucr1_act => [:xucr1_latch, :act]
  port :ccfg_sl_force => [:xucr1_latch, :force_t]
  port :ccfg_sl_thold_0_b => [:xucr1_latch, :thold_b]
  port :d_mode_dc => [:xucr1_latch, :d_mode]
  port :sg_0 => [:xucr1_latch, :sg]
  port :delay_lclkr_dc => [:xucr1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xucr1_latch, :mpw1_b]
  port :mpw2_dc_b => [:xucr1_latch, :mpw2_b]
  port :xucr1_latch_scin => [:xucr1_latch, :scin]
  port :xucr1_d => [:xucr1_latch, :din]
  port [:xucr1_latch, :scout] => :xucr1_latch_scout
  port [:xucr1_latch, :dout] => :xucr1_q

  instance :dvc1_latch_gen_dvc1_latch, TriSerRlmregP184
  port :vdd => [:dvc1_latch_gen_dvc1_latch, :vd]
  port :gnd => [:dvc1_latch_gen_dvc1_latch, :gd]
  port :clk => [:dvc1_latch_gen_dvc1_latch, :clk]
  port :rst => [:dvc1_latch_gen_dvc1_latch, :rst]
  port :dvc1_act => [:dvc1_latch_gen_dvc1_latch, :act]
  port :func_sl_force => [:dvc1_latch_gen_dvc1_latch, :force_t]
  port :func_sl_thold_0_b => [:dvc1_latch_gen_dvc1_latch, :thold_b]
  port :d_mode_dc => [:dvc1_latch_gen_dvc1_latch, :d_mode]
  port :sg_0 => [:dvc1_latch_gen_dvc1_latch, :sg]
  port :delay_lclkr_dc => [:dvc1_latch_gen_dvc1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dvc1_latch_gen_dvc1_latch, :mpw1_b]
  port :mpw2_dc_b => [:dvc1_latch_gen_dvc1_latch, :mpw2_b]
  port :dvc1_latch_gen_dvc1_latch_scin => [:dvc1_latch_gen_dvc1_latch, :scin]
  port :dvc1_d => [:dvc1_latch_gen_dvc1_latch, :din]
  port [:dvc1_latch_gen_dvc1_latch, :scout] => :dvc1_latch_gen_dvc1_latch_scout
  port [:dvc1_latch_gen_dvc1_latch, :dout] => :dvc1_q

  instance :dvc2_latch_gen_dvc2_latch, TriSerRlmregP184
  port :vdd => [:dvc2_latch_gen_dvc2_latch, :vd]
  port :gnd => [:dvc2_latch_gen_dvc2_latch, :gd]
  port :clk => [:dvc2_latch_gen_dvc2_latch, :clk]
  port :rst => [:dvc2_latch_gen_dvc2_latch, :rst]
  port :dvc2_act => [:dvc2_latch_gen_dvc2_latch, :act]
  port :func_sl_force => [:dvc2_latch_gen_dvc2_latch, :force_t]
  port :func_sl_thold_0_b => [:dvc2_latch_gen_dvc2_latch, :thold_b]
  port :d_mode_dc => [:dvc2_latch_gen_dvc2_latch, :d_mode]
  port :sg_0 => [:dvc2_latch_gen_dvc2_latch, :sg]
  port :delay_lclkr_dc => [:dvc2_latch_gen_dvc2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dvc2_latch_gen_dvc2_latch, :mpw1_b]
  port :mpw2_dc_b => [:dvc2_latch_gen_dvc2_latch, :mpw2_b]
  port :dvc2_latch_gen_dvc2_latch_scin => [:dvc2_latch_gen_dvc2_latch, :scin]
  port :dvc2_d => [:dvc2_latch_gen_dvc2_latch, :din]
  port [:dvc2_latch_gen_dvc2_latch, :scout] => :dvc2_latch_gen_dvc2_latch_scout
  port [:dvc2_latch_gen_dvc2_latch, :dout] => :dvc2_q

  instance :iu_xu_act_latch, TriRlmlatchP
  port :vdd => [:iu_xu_act_latch, :vd]
  port :gnd => [:iu_xu_act_latch, :gd]
  port :clk => [:iu_xu_act_latch, :clk]
  port :rst => [:iu_xu_act_latch, :rst]
  port :iu_xu_act_latch_act => [:iu_xu_act_latch, :act]
  port :func_sl_force => [:iu_xu_act_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_xu_act_latch, :thold_b]
  port :d_mode_dc => [:iu_xu_act_latch, :d_mode]
  port :sg_0 => [:iu_xu_act_latch, :sg]
  port :delay_lclkr_dc => [:iu_xu_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_xu_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_xu_act_latch, :mpw2_b]
  port :iu_xu_act_latch_scin => [:iu_xu_act_latch, :scin]
  port :iu_xu_act => [:iu_xu_act_latch, :din]
  port [:iu_xu_act_latch, :scout] => :iu_xu_act_latch_scout
  port [:iu_xu_act_latch, :dout] => :iu_xu_act_q

  instance :exx_act_latch, TriRlmregP191
  port :vdd => [:exx_act_latch, :vd]
  port :gnd => [:exx_act_latch, :gd]
  port :clk => [:exx_act_latch, :clk]
  port :rst => [:exx_act_latch, :rst]
  port :exx_act_latch_act => [:exx_act_latch, :act]
  port :func_sl_force => [:exx_act_latch, :force_t]
  port :func_sl_thold_0_b => [:exx_act_latch, :thold_b]
  port :d_mode_dc => [:exx_act_latch, :d_mode]
  port :sg_0 => [:exx_act_latch, :sg]
  port :delay_lclkr_dc => [:exx_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:exx_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:exx_act_latch, :mpw2_b]
  port :exx_act_latch_scin => [:exx_act_latch, :scin]
  port :exx_act_d => [:exx_act_latch, :din]
  port [:exx_act_latch, :scout] => :exx_act_latch_scout
  port [:exx_act_latch, :dout] => :exx_act_q

  instance :ex2_is_mfmsr_latch, TriRegk23
  port :vdd => [:ex2_is_mfmsr_latch, :vd]
  port :gnd => [:ex2_is_mfmsr_latch, :gd]
  port :clk => [:ex2_is_mfmsr_latch, :clk]
  port :rst => [:ex2_is_mfmsr_latch, :rst]
  port :ex2_is_mfmsr_latch_act => [:ex2_is_mfmsr_latch, :act]
  port :func_nsl_force => [:ex2_is_mfmsr_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_is_mfmsr_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_mfmsr_latch, :d_mode]
  port :sg_0 => [:ex2_is_mfmsr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_mfmsr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_mfmsr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_mfmsr_latch, :mpw2_b]
  port :ex2_is_mfmsr_latch_scin => [:ex2_is_mfmsr_latch, :scin]
  port :ex1_is_mfmsr => [:ex2_is_mfmsr_latch, :din]
  port [:ex2_is_mfmsr_latch, :scout] => :ex2_is_mfmsr_latch_scout
  port [:ex2_is_mfmsr_latch, :dout] => :ex2_is_mfmsr_q

  instance :ex2_wrtee_latch, TriRegk23
  port :vdd => [:ex2_wrtee_latch, :vd]
  port :gnd => [:ex2_wrtee_latch, :gd]
  port :clk => [:ex2_wrtee_latch, :clk]
  port :rst => [:ex2_wrtee_latch, :rst]
  port :ex2_wrtee_latch_act => [:ex2_wrtee_latch, :act]
  port :func_nsl_force => [:ex2_wrtee_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_wrtee_latch, :thold_b]
  port :d_mode_dc => [:ex2_wrtee_latch, :d_mode]
  port :sg_0 => [:ex2_wrtee_latch, :sg]
  port :delay_lclkr_dc => [:ex2_wrtee_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_wrtee_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_wrtee_latch, :mpw2_b]
  port :ex2_wrtee_latch_scin => [:ex2_wrtee_latch, :scin]
  port :ex1_is_wrtee => [:ex2_wrtee_latch, :din]
  port [:ex2_wrtee_latch, :scout] => :ex2_wrtee_latch_scout
  port [:ex2_wrtee_latch, :dout] => :ex2_wrtee_q

  instance :ex2_wrteei_latch, TriRegk23
  port :vdd => [:ex2_wrteei_latch, :vd]
  port :gnd => [:ex2_wrteei_latch, :gd]
  port :clk => [:ex2_wrteei_latch, :clk]
  port :rst => [:ex2_wrteei_latch, :rst]
  port :ex2_wrteei_latch_act => [:ex2_wrteei_latch, :act]
  port :func_nsl_force => [:ex2_wrteei_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_wrteei_latch, :thold_b]
  port :d_mode_dc => [:ex2_wrteei_latch, :d_mode]
  port :sg_0 => [:ex2_wrteei_latch, :sg]
  port :delay_lclkr_dc => [:ex2_wrteei_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_wrteei_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_wrteei_latch, :mpw2_b]
  port :ex2_wrteei_latch_scin => [:ex2_wrteei_latch, :scin]
  port :ex1_is_wrteei => [:ex2_wrteei_latch, :din]
  port [:ex2_wrteei_latch, :scout] => :ex2_wrteei_latch_scout
  port [:ex2_wrteei_latch, :dout] => :ex2_wrteei_q

  instance :ex2_dnh_latch, TriRegk23
  port :vdd => [:ex2_dnh_latch, :vd]
  port :gnd => [:ex2_dnh_latch, :gd]
  port :clk => [:ex2_dnh_latch, :clk]
  port :rst => [:ex2_dnh_latch, :rst]
  port :ex2_dnh_latch_act => [:ex2_dnh_latch, :act]
  port :func_nsl_force => [:ex2_dnh_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_dnh_latch, :thold_b]
  port :d_mode_dc => [:ex2_dnh_latch, :d_mode]
  port :sg_0 => [:ex2_dnh_latch, :sg]
  port :delay_lclkr_dc => [:ex2_dnh_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_dnh_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_dnh_latch, :mpw2_b]
  port :ex2_dnh_latch_scin => [:ex2_dnh_latch, :scin]
  port :ex1_is_dnh => [:ex2_dnh_latch, :din]
  port [:ex2_dnh_latch, :scout] => :ex2_dnh_latch_scout
  port [:ex2_dnh_latch, :dout] => :ex2_dnh_q

  instance :ex2_is_mtmsr_latch, TriRegk23
  port :vdd => [:ex2_is_mtmsr_latch, :vd]
  port :gnd => [:ex2_is_mtmsr_latch, :gd]
  port :clk => [:ex2_is_mtmsr_latch, :clk]
  port :rst => [:ex2_is_mtmsr_latch, :rst]
  port :ex2_is_mtmsr_latch_act => [:ex2_is_mtmsr_latch, :act]
  port :func_nsl_force => [:ex2_is_mtmsr_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_is_mtmsr_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_mtmsr_latch, :d_mode]
  port :sg_0 => [:ex2_is_mtmsr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_mtmsr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_mtmsr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_mtmsr_latch, :mpw2_b]
  port :ex2_is_mtmsr_latch_scin => [:ex2_is_mtmsr_latch, :scin]
  port :ex1_is_mtmsr => [:ex2_is_mtmsr_latch, :din]
  port [:ex2_is_mtmsr_latch, :scout] => :ex2_is_mtmsr_latch_scout
  port [:ex2_is_mtmsr_latch, :dout] => :ex2_is_mtmsr_q

  instance :ex2_is_mtspr_latch, TriRegk23
  port :vdd => [:ex2_is_mtspr_latch, :vd]
  port :gnd => [:ex2_is_mtspr_latch, :gd]
  port :clk => [:ex2_is_mtspr_latch, :clk]
  port :rst => [:ex2_is_mtspr_latch, :rst]
  port :ex2_is_mtspr_latch_act => [:ex2_is_mtspr_latch, :act]
  port :func_nsl_force => [:ex2_is_mtspr_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_is_mtspr_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_mtspr_latch, :d_mode]
  port :sg_0 => [:ex2_is_mtspr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_mtspr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_mtspr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_mtspr_latch, :mpw2_b]
  port :ex2_is_mtspr_latch_scin => [:ex2_is_mtspr_latch, :scin]
  port :ex1_is_mtspr => [:ex2_is_mtspr_latch, :din]
  port [:ex2_is_mtspr_latch, :scout] => :ex2_is_mtspr_latch_scout
  port [:ex2_is_mtspr_latch, :dout] => :ex2_is_mtspr_q

  instance :ex2_instr_latch, TriRegk192
  port :vdd => [:ex2_instr_latch, :vd]
  port :gnd => [:ex2_instr_latch, :gd]
  port :clk => [:ex2_instr_latch, :clk]
  port :rst => [:ex2_instr_latch, :rst]
  port :ex2_instr_latch_act => [:ex2_instr_latch, :act]
  port :func_nsl_force => [:ex2_instr_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_instr_latch, :thold_b]
  port :d_mode_dc => [:ex2_instr_latch, :d_mode]
  port :sg_0 => [:ex2_instr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_instr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_instr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_instr_latch, :mpw2_b]
  port :ex2_instr_latch_scin => [:ex2_instr_latch, :scin]
  port :ex2_instr_d => [:ex2_instr_latch, :din]
  port [:ex2_instr_latch, :scout] => :ex2_instr_latch_scout
  port [:ex2_instr_latch, :dout] => :ex2_instr_q

  instance :ex3_is_mtspr_latch, TriRlmlatchP
  port :vdd => [:ex3_is_mtspr_latch, :vd]
  port :gnd => [:ex3_is_mtspr_latch, :gd]
  port :clk => [:ex3_is_mtspr_latch, :clk]
  port :rst => [:ex3_is_mtspr_latch, :rst]
  port :ex3_is_mtspr_latch_act => [:ex3_is_mtspr_latch, :act]
  port :func_sl_force => [:ex3_is_mtspr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_mtspr_latch, :thold_b]
  port :d_mode_dc => [:ex3_is_mtspr_latch, :d_mode]
  port :sg_0 => [:ex3_is_mtspr_latch, :sg]
  port :delay_lclkr_dc => [:ex3_is_mtspr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_is_mtspr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_is_mtspr_latch, :mpw2_b]
  port :ex3_is_mtspr_latch_scin => [:ex3_is_mtspr_latch, :scin]
  port :ex2_is_mtspr_q => [:ex3_is_mtspr_latch, :din]
  port [:ex3_is_mtspr_latch, :scout] => :ex3_is_mtspr_latch_scout
  port [:ex3_is_mtspr_latch, :dout] => :ex3_is_mtspr_q

  instance :ex3_instr_latch, TriRlmregP193
  port :vdd => [:ex3_instr_latch, :vd]
  port :gnd => [:ex3_instr_latch, :gd]
  port :clk => [:ex3_instr_latch, :clk]
  port :rst => [:ex3_instr_latch, :rst]
  port :ex3_instr_latch_act => [:ex3_instr_latch, :act]
  port :func_sl_force => [:ex3_instr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_instr_latch, :thold_b]
  port :d_mode_dc => [:ex3_instr_latch, :d_mode]
  port :sg_0 => [:ex3_instr_latch, :sg]
  port :delay_lclkr_dc => [:ex3_instr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_instr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_instr_latch, :mpw2_b]
  port :ex3_instr_latch_scin => [:ex3_instr_latch, :scin]
  port :ex2_instr_q => [:ex3_instr_latch, :din]
  port [:ex3_instr_latch, :scout] => :ex3_instr_latch_scout
  port [:ex3_instr_latch, :dout] => :ex3_instr_q

  instance :ex3_wrtee_latch, TriRlmlatchP
  port :vdd => [:ex3_wrtee_latch, :vd]
  port :gnd => [:ex3_wrtee_latch, :gd]
  port :clk => [:ex3_wrtee_latch, :clk]
  port :rst => [:ex3_wrtee_latch, :rst]
  port :ex3_wrtee_latch_act => [:ex3_wrtee_latch, :act]
  port :func_sl_force => [:ex3_wrtee_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_wrtee_latch, :thold_b]
  port :d_mode_dc => [:ex3_wrtee_latch, :d_mode]
  port :sg_0 => [:ex3_wrtee_latch, :sg]
  port :delay_lclkr_dc => [:ex3_wrtee_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_wrtee_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_wrtee_latch, :mpw2_b]
  port :ex3_wrtee_latch_scin => [:ex3_wrtee_latch, :scin]
  port :ex2_wrtee_q => [:ex3_wrtee_latch, :din]
  port [:ex3_wrtee_latch, :scout] => :ex3_wrtee_latch_scout
  port [:ex3_wrtee_latch, :dout] => :ex3_wrtee_q

  instance :ex3_wrteei_latch, TriRlmlatchP
  port :vdd => [:ex3_wrteei_latch, :vd]
  port :gnd => [:ex3_wrteei_latch, :gd]
  port :clk => [:ex3_wrteei_latch, :clk]
  port :rst => [:ex3_wrteei_latch, :rst]
  port :ex3_wrteei_latch_act => [:ex3_wrteei_latch, :act]
  port :func_sl_force => [:ex3_wrteei_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_wrteei_latch, :thold_b]
  port :d_mode_dc => [:ex3_wrteei_latch, :d_mode]
  port :sg_0 => [:ex3_wrteei_latch, :sg]
  port :delay_lclkr_dc => [:ex3_wrteei_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_wrteei_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_wrteei_latch, :mpw2_b]
  port :ex3_wrteei_latch_scin => [:ex3_wrteei_latch, :scin]
  port :ex2_wrteei_q => [:ex3_wrteei_latch, :din]
  port [:ex3_wrteei_latch, :scout] => :ex3_wrteei_latch_scout
  port [:ex3_wrteei_latch, :dout] => :ex3_wrteei_q

  instance :ex3_dnh_latch, TriRlmlatchP
  port :vdd => [:ex3_dnh_latch, :vd]
  port :gnd => [:ex3_dnh_latch, :gd]
  port :clk => [:ex3_dnh_latch, :clk]
  port :rst => [:ex3_dnh_latch, :rst]
  port :ex3_dnh_latch_act => [:ex3_dnh_latch, :act]
  port :func_sl_force => [:ex3_dnh_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_dnh_latch, :thold_b]
  port :d_mode_dc => [:ex3_dnh_latch, :d_mode]
  port :sg_0 => [:ex3_dnh_latch, :sg]
  port :delay_lclkr_dc => [:ex3_dnh_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_dnh_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_dnh_latch, :mpw2_b]
  port :ex3_dnh_latch_scin => [:ex3_dnh_latch, :scin]
  port :ex2_dnh_q => [:ex3_dnh_latch, :din]
  port [:ex3_dnh_latch, :scout] => :ex3_dnh_latch_scout
  port [:ex3_dnh_latch, :dout] => :ex3_dnh_q

  instance :ex3_is_mtmsr_latch, TriRlmlatchP
  port :vdd => [:ex3_is_mtmsr_latch, :vd]
  port :gnd => [:ex3_is_mtmsr_latch, :gd]
  port :clk => [:ex3_is_mtmsr_latch, :clk]
  port :rst => [:ex3_is_mtmsr_latch, :rst]
  port :ex3_is_mtmsr_latch_act => [:ex3_is_mtmsr_latch, :act]
  port :func_sl_force => [:ex3_is_mtmsr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_mtmsr_latch, :thold_b]
  port :d_mode_dc => [:ex3_is_mtmsr_latch, :d_mode]
  port :sg_0 => [:ex3_is_mtmsr_latch, :sg]
  port :delay_lclkr_dc => [:ex3_is_mtmsr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_is_mtmsr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_is_mtmsr_latch, :mpw2_b]
  port :ex3_is_mtmsr_latch_scin => [:ex3_is_mtmsr_latch, :scin]
  port :ex2_is_mtmsr_q => [:ex3_is_mtmsr_latch, :din]
  port [:ex3_is_mtmsr_latch, :scout] => :ex3_is_mtmsr_latch_scout
  port [:ex3_is_mtmsr_latch, :dout] => :ex3_is_mtmsr_q

  instance :iu_rfi_latch, TriRlmlatchP
  port :vdd => [:iu_rfi_latch, :vd]
  port :gnd => [:iu_rfi_latch, :gd]
  port :clk => [:iu_rfi_latch, :clk]
  port :rst => [:iu_rfi_latch, :rst]
  port :iu_rfi_latch_act => [:iu_rfi_latch, :act]
  port :func_sl_force => [:iu_rfi_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_rfi_latch, :thold_b]
  port :d_mode_dc => [:iu_rfi_latch, :d_mode]
  port :sg_0 => [:iu_rfi_latch, :sg]
  port :delay_lclkr_dc => [:iu_rfi_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_rfi_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_rfi_latch, :mpw2_b]
  port :iu_rfi_latch_scin => [:iu_rfi_latch, :scin]
  port :iu_xu_rfi => [:iu_rfi_latch, :din]
  port [:iu_rfi_latch, :scout] => :iu_rfi_latch_scout
  port [:iu_rfi_latch, :dout] => :iu_rfi_q

  instance :iu_rfgi_latch, TriRlmlatchP
  port :vdd => [:iu_rfgi_latch, :vd]
  port :gnd => [:iu_rfgi_latch, :gd]
  port :clk => [:iu_rfgi_latch, :clk]
  port :rst => [:iu_rfgi_latch, :rst]
  port :iu_rfgi_latch_act => [:iu_rfgi_latch, :act]
  port :func_sl_force => [:iu_rfgi_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_rfgi_latch, :thold_b]
  port :d_mode_dc => [:iu_rfgi_latch, :d_mode]
  port :sg_0 => [:iu_rfgi_latch, :sg]
  port :delay_lclkr_dc => [:iu_rfgi_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_rfgi_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_rfgi_latch, :mpw2_b]
  port :iu_rfgi_latch_scin => [:iu_rfgi_latch, :scin]
  port :iu_xu_rfgi => [:iu_rfgi_latch, :din]
  port [:iu_rfgi_latch, :scout] => :iu_rfgi_latch_scout
  port [:iu_rfgi_latch, :dout] => :iu_rfgi_q

  instance :iu_rfci_latch, TriRlmlatchP
  port :vdd => [:iu_rfci_latch, :vd]
  port :gnd => [:iu_rfci_latch, :gd]
  port :clk => [:iu_rfci_latch, :clk]
  port :rst => [:iu_rfci_latch, :rst]
  port :iu_rfci_latch_act => [:iu_rfci_latch, :act]
  port :func_sl_force => [:iu_rfci_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_rfci_latch, :thold_b]
  port :d_mode_dc => [:iu_rfci_latch, :d_mode]
  port :sg_0 => [:iu_rfci_latch, :sg]
  port :delay_lclkr_dc => [:iu_rfci_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_rfci_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_rfci_latch, :mpw2_b]
  port :iu_rfci_latch_scin => [:iu_rfci_latch, :scin]
  port :iu_xu_rfci => [:iu_rfci_latch, :din]
  port [:iu_rfci_latch, :scout] => :iu_rfci_latch_scout
  port [:iu_rfci_latch, :dout] => :iu_rfci_q

  instance :iu_rfmci_latch, TriRlmlatchP
  port :vdd => [:iu_rfmci_latch, :vd]
  port :gnd => [:iu_rfmci_latch, :gd]
  port :clk => [:iu_rfmci_latch, :clk]
  port :rst => [:iu_rfmci_latch, :rst]
  port :iu_rfmci_latch_act => [:iu_rfmci_latch, :act]
  port :func_sl_force => [:iu_rfmci_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_rfmci_latch, :thold_b]
  port :d_mode_dc => [:iu_rfmci_latch, :d_mode]
  port :sg_0 => [:iu_rfmci_latch, :sg]
  port :delay_lclkr_dc => [:iu_rfmci_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_rfmci_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_rfmci_latch, :mpw2_b]
  port :iu_rfmci_latch_scin => [:iu_rfmci_latch, :scin]
  port :iu_xu_rfmci => [:iu_rfmci_latch, :din]
  port [:iu_rfmci_latch, :scout] => :iu_rfmci_latch_scout
  port [:iu_rfmci_latch, :dout] => :iu_rfmci_q

  instance :iu_int_latch, TriRlmlatchP
  port :vdd => [:iu_int_latch, :vd]
  port :gnd => [:iu_int_latch, :gd]
  port :clk => [:iu_int_latch, :clk]
  port :rst => [:iu_int_latch, :rst]
  port :iu_int_act => [:iu_int_latch, :act]
  port :func_sl_force => [:iu_int_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_int_latch, :thold_b]
  port :d_mode_dc => [:iu_int_latch, :d_mode]
  port :sg_0 => [:iu_int_latch, :sg]
  port :delay_lclkr_dc => [:iu_int_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_int_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_int_latch, :mpw2_b]
  port :iu_int_latch_scin => [:iu_int_latch, :scin]
  port :iu_xu_int => [:iu_int_latch, :din]
  port [:iu_int_latch, :scout] => :iu_int_latch_scout
  port [:iu_int_latch, :dout] => :iu_int_q

  instance :iu_gint_latch, TriRlmlatchP
  port :vdd => [:iu_gint_latch, :vd]
  port :gnd => [:iu_gint_latch, :gd]
  port :clk => [:iu_gint_latch, :clk]
  port :rst => [:iu_gint_latch, :rst]
  port :iu_int_act => [:iu_gint_latch, :act]
  port :func_sl_force => [:iu_gint_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_gint_latch, :thold_b]
  port :d_mode_dc => [:iu_gint_latch, :d_mode]
  port :sg_0 => [:iu_gint_latch, :sg]
  port :delay_lclkr_dc => [:iu_gint_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_gint_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_gint_latch, :mpw2_b]
  port :iu_gint_latch_scin => [:iu_gint_latch, :scin]
  port :iu_xu_gint => [:iu_gint_latch, :din]
  port [:iu_gint_latch, :scout] => :iu_gint_latch_scout
  port [:iu_gint_latch, :dout] => :iu_gint_q

  instance :iu_cint_latch, TriRlmlatchP
  port :vdd => [:iu_cint_latch, :vd]
  port :gnd => [:iu_cint_latch, :gd]
  port :clk => [:iu_cint_latch, :clk]
  port :rst => [:iu_cint_latch, :rst]
  port :iu_int_act => [:iu_cint_latch, :act]
  port :func_sl_force => [:iu_cint_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_cint_latch, :thold_b]
  port :d_mode_dc => [:iu_cint_latch, :d_mode]
  port :sg_0 => [:iu_cint_latch, :sg]
  port :delay_lclkr_dc => [:iu_cint_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_cint_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_cint_latch, :mpw2_b]
  port :iu_cint_latch_scin => [:iu_cint_latch, :scin]
  port :iu_xu_cint => [:iu_cint_latch, :din]
  port [:iu_cint_latch, :scout] => :iu_cint_latch_scout
  port [:iu_cint_latch, :dout] => :iu_cint_q

  instance :iu_mcint_latch, TriRlmlatchP
  port :vdd => [:iu_mcint_latch, :vd]
  port :gnd => [:iu_mcint_latch, :gd]
  port :clk => [:iu_mcint_latch, :clk]
  port :rst => [:iu_mcint_latch, :rst]
  port :iu_int_act => [:iu_mcint_latch, :act]
  port :func_sl_force => [:iu_mcint_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_mcint_latch, :thold_b]
  port :d_mode_dc => [:iu_mcint_latch, :d_mode]
  port :sg_0 => [:iu_mcint_latch, :sg]
  port :delay_lclkr_dc => [:iu_mcint_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_mcint_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_mcint_latch, :mpw2_b]
  port :iu_mcint_latch_scin => [:iu_mcint_latch, :scin]
  port :iu_xu_mcint => [:iu_mcint_latch, :din]
  port [:iu_mcint_latch, :scout] => :iu_mcint_latch_scout
  port [:iu_mcint_latch, :dout] => :iu_mcint_q

  instance :iu_dear_latch, TriRlmregP
  port :vdd => [:iu_dear_latch, :vd]
  port :gnd => [:iu_dear_latch, :gd]
  port :clk => [:iu_dear_latch, :clk]
  port :rst => [:iu_dear_latch, :rst]
  port :iu_xu_dear_update => [:iu_dear_latch, :act]
  port :func_sl_force => [:iu_dear_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_dear_latch, :thold_b]
  port :d_mode_dc => [:iu_dear_latch, :d_mode]
  port :sg_0 => [:iu_dear_latch, :sg]
  port :delay_lclkr_dc => [:iu_dear_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_dear_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_dear_latch, :mpw2_b]
  port :iu_dear_latch_scin => [:iu_dear_latch, :scin]
  port :iu_xu_dear => [:iu_dear_latch, :din]
  port [:iu_dear_latch, :scout] => :iu_dear_latch_scout
  port [:iu_dear_latch, :dout] => :iu_dear_q

  instance :iu_nia_latch, TriRlmregP24
  port :vdd => [:iu_nia_latch, :vd]
  port :gnd => [:iu_nia_latch, :gd]
  port :clk => [:iu_nia_latch, :clk]
  port :rst => [:iu_nia_latch, :rst]
  port :iu_nia_act => [:iu_nia_latch, :act]
  port :func_sl_force => [:iu_nia_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_nia_latch, :thold_b]
  port :d_mode_dc => [:iu_nia_latch, :d_mode]
  port :sg_0 => [:iu_nia_latch, :sg]
  port :delay_lclkr_dc => [:iu_nia_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_nia_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_nia_latch, :mpw2_b]
  port :iu_nia_latch_scin => [:iu_nia_latch, :scin]
  port :iu_xu_nia => [:iu_nia_latch, :din]
  port [:iu_nia_latch, :scout] => :iu_nia_latch_scout
  port [:iu_nia_latch, :dout] => :iu_nia_q

  instance :iu_esr_latch, TriRlmregP194
  port :vdd => [:iu_esr_latch, :vd]
  port :gnd => [:iu_esr_latch, :gd]
  port :clk => [:iu_esr_latch, :clk]
  port :rst => [:iu_esr_latch, :rst]
  port :iu_xu_esr_update => [:iu_esr_latch, :act]
  port :func_sl_force => [:iu_esr_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_esr_latch, :thold_b]
  port :d_mode_dc => [:iu_esr_latch, :d_mode]
  port :sg_0 => [:iu_esr_latch, :sg]
  port :delay_lclkr_dc => [:iu_esr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_esr_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_esr_latch, :mpw2_b]
  port :iu_esr_latch_scin => [:iu_esr_latch, :scin]
  port :iu_xu_esr => [:iu_esr_latch, :din]
  port [:iu_esr_latch, :scout] => :iu_esr_latch_scout
  port [:iu_esr_latch, :dout] => :iu_esr_q

  instance :iu_mcsr_latch, TriRlmregP159
  port :vdd => [:iu_mcsr_latch, :vd]
  port :gnd => [:iu_mcsr_latch, :gd]
  port :clk => [:iu_mcsr_latch, :clk]
  port :rst => [:iu_mcsr_latch, :rst]
  port :iu_int_act => [:iu_mcsr_latch, :act]
  port :func_sl_force => [:iu_mcsr_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_mcsr_latch, :thold_b]
  port :d_mode_dc => [:iu_mcsr_latch, :d_mode]
  port :sg_0 => [:iu_mcsr_latch, :sg]
  port :delay_lclkr_dc => [:iu_mcsr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_mcsr_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_mcsr_latch, :mpw2_b]
  port :iu_mcsr_latch_scin => [:iu_mcsr_latch, :scin]
  port :iu_xu_mcsr => [:iu_mcsr_latch, :din]
  port [:iu_mcsr_latch, :scout] => :iu_mcsr_latch_scout
  port [:iu_mcsr_latch, :dout] => :iu_mcsr_q

  instance :iu_dbsr_latch, TriRlmregP195
  port :vdd => [:iu_dbsr_latch, :vd]
  port :gnd => [:iu_dbsr_latch, :gd]
  port :clk => [:iu_dbsr_latch, :clk]
  port :rst => [:iu_dbsr_latch, :rst]
  port :iu_xu_dbsr_update => [:iu_dbsr_latch, :act]
  port :func_sl_force => [:iu_dbsr_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_dbsr_latch, :thold_b]
  port :d_mode_dc => [:iu_dbsr_latch, :d_mode]
  port :sg_0 => [:iu_dbsr_latch, :sg]
  port :delay_lclkr_dc => [:iu_dbsr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_dbsr_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_dbsr_latch, :mpw2_b]
  port :iu_dbsr_latch_scin => [:iu_dbsr_latch, :scin]
  port :iu_xu_dbsr => [:iu_dbsr_latch, :din]
  port [:iu_dbsr_latch, :scout] => :iu_dbsr_latch_scout
  port [:iu_dbsr_latch, :dout] => :iu_dbsr_q

  instance :iu_dear_update_latch, TriRlmlatchP
  port :vdd => [:iu_dear_update_latch, :vd]
  port :gnd => [:iu_dear_update_latch, :gd]
  port :clk => [:iu_dear_update_latch, :clk]
  port :rst => [:iu_dear_update_latch, :rst]
  port :iu_int_act => [:iu_dear_update_latch, :act]
  port :func_sl_force => [:iu_dear_update_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_dear_update_latch, :thold_b]
  port :d_mode_dc => [:iu_dear_update_latch, :d_mode]
  port :sg_0 => [:iu_dear_update_latch, :sg]
  port :delay_lclkr_dc => [:iu_dear_update_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_dear_update_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_dear_update_latch, :mpw2_b]
  port :iu_dear_update_latch_scin => [:iu_dear_update_latch, :scin]
  port :iu_xu_dear_update => [:iu_dear_update_latch, :din]
  port [:iu_dear_update_latch, :scout] => :iu_dear_update_latch_scout
  port [:iu_dear_update_latch, :dout] => :iu_dear_update_q

  instance :iu_dbsr_update_latch, TriRlmlatchP
  port :vdd => [:iu_dbsr_update_latch, :vd]
  port :gnd => [:iu_dbsr_update_latch, :gd]
  port :clk => [:iu_dbsr_update_latch, :clk]
  port :rst => [:iu_dbsr_update_latch, :rst]
  port :iu_int_act => [:iu_dbsr_update_latch, :act]
  port :func_sl_force => [:iu_dbsr_update_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_dbsr_update_latch, :thold_b]
  port :d_mode_dc => [:iu_dbsr_update_latch, :d_mode]
  port :sg_0 => [:iu_dbsr_update_latch, :sg]
  port :delay_lclkr_dc => [:iu_dbsr_update_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_dbsr_update_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_dbsr_update_latch, :mpw2_b]
  port :iu_dbsr_update_latch_scin => [:iu_dbsr_update_latch, :scin]
  port :iu_xu_dbsr_update => [:iu_dbsr_update_latch, :din]
  port [:iu_dbsr_update_latch, :scout] => :iu_dbsr_update_latch_scout
  port [:iu_dbsr_update_latch, :dout] => :iu_dbsr_update_q

  instance :iu_esr_update_latch, TriRlmlatchP
  port :vdd => [:iu_esr_update_latch, :vd]
  port :gnd => [:iu_esr_update_latch, :gd]
  port :clk => [:iu_esr_update_latch, :clk]
  port :rst => [:iu_esr_update_latch, :rst]
  port :iu_int_act => [:iu_esr_update_latch, :act]
  port :func_sl_force => [:iu_esr_update_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_esr_update_latch, :thold_b]
  port :d_mode_dc => [:iu_esr_update_latch, :d_mode]
  port :sg_0 => [:iu_esr_update_latch, :sg]
  port :delay_lclkr_dc => [:iu_esr_update_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_esr_update_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_esr_update_latch, :mpw2_b]
  port :iu_esr_update_latch_scin => [:iu_esr_update_latch, :scin]
  port :iu_xu_esr_update => [:iu_esr_update_latch, :din]
  port [:iu_esr_update_latch, :scout] => :iu_esr_update_latch_scout
  port [:iu_esr_update_latch, :dout] => :iu_esr_update_q

  instance :iu_force_gsrr_latch, TriRlmlatchP
  port :vdd => [:iu_force_gsrr_latch, :vd]
  port :gnd => [:iu_force_gsrr_latch, :gd]
  port :clk => [:iu_force_gsrr_latch, :clk]
  port :rst => [:iu_force_gsrr_latch, :rst]
  port :iu_int_act => [:iu_force_gsrr_latch, :act]
  port :func_sl_force => [:iu_force_gsrr_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_force_gsrr_latch, :thold_b]
  port :d_mode_dc => [:iu_force_gsrr_latch, :d_mode]
  port :sg_0 => [:iu_force_gsrr_latch, :sg]
  port :delay_lclkr_dc => [:iu_force_gsrr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_force_gsrr_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_force_gsrr_latch, :mpw2_b]
  port :iu_force_gsrr_latch_scin => [:iu_force_gsrr_latch, :scin]
  port :iu_xu_force_gsrr => [:iu_force_gsrr_latch, :din]
  port [:iu_force_gsrr_latch, :scout] => :iu_force_gsrr_latch_scout
  port [:iu_force_gsrr_latch, :dout] => :iu_force_gsrr_q

  instance :iu_dbsr_ude_latch, TriRlmlatchP
  port :vdd => [:iu_dbsr_ude_latch, :vd]
  port :gnd => [:iu_dbsr_ude_latch, :gd]
  port :clk => [:iu_dbsr_ude_latch, :clk]
  port :rst => [:iu_dbsr_ude_latch, :rst]
  port :iu_dbsr_ude_latch_act => [:iu_dbsr_ude_latch, :act]
  port :func_sl_force => [:iu_dbsr_ude_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_dbsr_ude_latch, :thold_b]
  port :d_mode_dc => [:iu_dbsr_ude_latch, :d_mode]
  port :sg_0 => [:iu_dbsr_ude_latch, :sg]
  port :delay_lclkr_dc => [:iu_dbsr_ude_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_dbsr_ude_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_dbsr_ude_latch, :mpw2_b]
  port :iu_dbsr_ude_latch_scin => [:iu_dbsr_ude_latch, :scin]
  port :iu_xu_dbsr_ude => [:iu_dbsr_ude_latch, :din]
  port [:iu_dbsr_ude_latch, :scout] => :iu_dbsr_ude_latch_scout
  port [:iu_dbsr_ude_latch, :dout] => :iu_dbsr_ude_q

  instance :iu_dbsr_ide_latch, TriRlmlatchP
  port :vdd => [:iu_dbsr_ide_latch, :vd]
  port :gnd => [:iu_dbsr_ide_latch, :gd]
  port :clk => [:iu_dbsr_ide_latch, :clk]
  port :rst => [:iu_dbsr_ide_latch, :rst]
  port :iu_dbsr_ide_latch_act => [:iu_dbsr_ide_latch, :act]
  port :func_sl_force => [:iu_dbsr_ide_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_dbsr_ide_latch, :thold_b]
  port :d_mode_dc => [:iu_dbsr_ide_latch, :d_mode]
  port :sg_0 => [:iu_dbsr_ide_latch, :sg]
  port :delay_lclkr_dc => [:iu_dbsr_ide_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_dbsr_ide_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_dbsr_ide_latch, :mpw2_b]
  port :iu_dbsr_ide_latch_scin => [:iu_dbsr_ide_latch, :scin]
  port :iu_xu_dbsr_ide => [:iu_dbsr_ide_latch, :din]
  port [:iu_dbsr_ide_latch, :scout] => :iu_dbsr_ide_latch_scout
  port [:iu_dbsr_ide_latch, :dout] => :iu_dbsr_ide_q

  instance :ex3_spr_wd_latch, TriRlmregP
  port :vdd => [:ex3_spr_wd_latch, :vd]
  port :gnd => [:ex3_spr_wd_latch, :gd]
  port :clk => [:ex3_spr_wd_latch, :clk]
  port :rst => [:ex3_spr_wd_latch, :rst]
  port :ex3_spr_wd_latch_act => [:ex3_spr_wd_latch, :act]
  port :func_sl_force => [:ex3_spr_wd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_spr_wd_latch, :thold_b]
  port :d_mode_dc => [:ex3_spr_wd_latch, :d_mode]
  port :sg_0 => [:ex3_spr_wd_latch, :sg]
  port :delay_lclkr_dc => [:ex3_spr_wd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_spr_wd_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_spr_wd_latch, :mpw2_b]
  port :ex3_spr_wd_latch_scin => [:ex3_spr_wd_latch, :scin]
  port :ex2_spr_wd => [:ex3_spr_wd_latch, :din]
  port [:ex3_spr_wd_latch, :scout] => :ex3_spr_wd_latch_scout
  port [:ex3_spr_wd_latch, :dout] => :ex3_spr_wd_q

  instance :ex3_tid_rpwr_latch, TriRlmregP16
  port :vdd => [:ex3_tid_rpwr_latch, :vd]
  port :gnd => [:ex3_tid_rpwr_latch, :gd]
  port :clk => [:ex3_tid_rpwr_latch, :clk]
  port :rst => [:ex3_tid_rpwr_latch, :rst]
  port :ex3_tid_rpwr_latch_act => [:ex3_tid_rpwr_latch, :act]
  port :func_sl_force => [:ex3_tid_rpwr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_tid_rpwr_latch, :thold_b]
  port :d_mode_dc => [:ex3_tid_rpwr_latch, :d_mode]
  port :sg_0 => [:ex3_tid_rpwr_latch, :sg]
  port :delay_lclkr_dc => [:ex3_tid_rpwr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_tid_rpwr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_tid_rpwr_latch, :mpw2_b]
  port :ex3_tid_rpwr_latch_scin => [:ex3_tid_rpwr_latch, :scin]
  port :ex3_tid_rpwr_d => [:ex3_tid_rpwr_latch, :din]
  port [:ex3_tid_rpwr_latch, :scout] => :ex3_tid_rpwr_latch_scout
  port [:ex3_tid_rpwr_latch, :dout] => :ex3_tid_rpwr_q

  instance :ex3_tspr_rt_latch, TriRlmregP
  port :vdd => [:ex3_tspr_rt_latch, :vd]
  port :gnd => [:ex3_tspr_rt_latch, :gd]
  port :clk => [:ex3_tspr_rt_latch, :clk]
  port :rst => [:ex3_tspr_rt_latch, :rst]
  port :ex3_tspr_rt_latch_act => [:ex3_tspr_rt_latch, :act]
  port :func_sl_force => [:ex3_tspr_rt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_tspr_rt_latch, :thold_b]
  port :d_mode_dc => [:ex3_tspr_rt_latch, :d_mode]
  port :sg_0 => [:ex3_tspr_rt_latch, :sg]
  port :delay_lclkr_dc => [:ex3_tspr_rt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_tspr_rt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_tspr_rt_latch, :mpw2_b]
  port :ex3_tspr_rt_latch_scin => [:ex3_tspr_rt_latch, :scin]
  port :ex3_tspr_rt_d => [:ex3_tspr_rt_latch, :din]
  port [:ex3_tspr_rt_latch, :scout] => :ex3_tspr_rt_latch_scout
  port [:ex3_tspr_rt_latch, :dout] => :ex3_tspr_rt_q

  instance :fit_tb_tap_latch, TriRlmlatchP
  port :vdd => [:fit_tb_tap_latch, :vd]
  port :gnd => [:fit_tb_tap_latch, :gd]
  port :clk => [:fit_tb_tap_latch, :clk]
  port :rst => [:fit_tb_tap_latch, :rst]
  port :fit_tb_tap_latch_act => [:fit_tb_tap_latch, :act]
  port :func_slp_sl_force => [:fit_tb_tap_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:fit_tb_tap_latch, :thold_b]
  port :d_mode_dc => [:fit_tb_tap_latch, :d_mode]
  port :sg_0 => [:fit_tb_tap_latch, :sg]
  port :delay_lclkr_dc => [:fit_tb_tap_latch, :delay_lclkr]
  port :mpw1_dc_b => [:fit_tb_tap_latch, :mpw1_b]
  port :mpw2_dc_b => [:fit_tb_tap_latch, :mpw2_b]
  port :fit_tb_tap_latch_scin => [:fit_tb_tap_latch, :scin]
  port :fit_tb_tap_d => [:fit_tb_tap_latch, :din]
  port [:fit_tb_tap_latch, :scout] => :fit_tb_tap_latch_scout
  port [:fit_tb_tap_latch, :dout] => :fit_tb_tap_q

  instance :wdog_tb_tap_latch, TriRlmlatchP
  port :vdd => [:wdog_tb_tap_latch, :vd]
  port :gnd => [:wdog_tb_tap_latch, :gd]
  port :clk => [:wdog_tb_tap_latch, :clk]
  port :rst => [:wdog_tb_tap_latch, :rst]
  port :wdog_tb_tap_latch_act => [:wdog_tb_tap_latch, :act]
  port :func_slp_sl_force => [:wdog_tb_tap_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:wdog_tb_tap_latch, :thold_b]
  port :d_mode_dc => [:wdog_tb_tap_latch, :d_mode]
  port :sg_0 => [:wdog_tb_tap_latch, :sg]
  port :delay_lclkr_dc => [:wdog_tb_tap_latch, :delay_lclkr]
  port :mpw1_dc_b => [:wdog_tb_tap_latch, :mpw1_b]
  port :mpw2_dc_b => [:wdog_tb_tap_latch, :mpw2_b]
  port :wdog_tb_tap_latch_scin => [:wdog_tb_tap_latch, :scin]
  port :wdog_tb_tap_d => [:wdog_tb_tap_latch, :din]
  port [:wdog_tb_tap_latch, :scout] => :wdog_tb_tap_latch_scout
  port [:wdog_tb_tap_latch, :dout] => :wdog_tb_tap_q

  instance :gfit_tb_tap_latch, TriRlmlatchP
  port :vdd => [:gfit_tb_tap_latch, :vd]
  port :gnd => [:gfit_tb_tap_latch, :gd]
  port :clk => [:gfit_tb_tap_latch, :clk]
  port :rst => [:gfit_tb_tap_latch, :rst]
  port :gfit_tb_tap_latch_act => [:gfit_tb_tap_latch, :act]
  port :func_slp_sl_force => [:gfit_tb_tap_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:gfit_tb_tap_latch, :thold_b]
  port :d_mode_dc => [:gfit_tb_tap_latch, :d_mode]
  port :sg_0 => [:gfit_tb_tap_latch, :sg]
  port :delay_lclkr_dc => [:gfit_tb_tap_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gfit_tb_tap_latch, :mpw1_b]
  port :mpw2_dc_b => [:gfit_tb_tap_latch, :mpw2_b]
  port :gfit_tb_tap_latch_scin => [:gfit_tb_tap_latch, :scin]
  port :gfit_tb_tap_d => [:gfit_tb_tap_latch, :din]
  port [:gfit_tb_tap_latch, :scout] => :gfit_tb_tap_latch_scout
  port [:gfit_tb_tap_latch, :dout] => :gfit_tb_tap_q

  instance :gwdog_tb_tap_latch, TriRlmlatchP
  port :vdd => [:gwdog_tb_tap_latch, :vd]
  port :gnd => [:gwdog_tb_tap_latch, :gd]
  port :clk => [:gwdog_tb_tap_latch, :clk]
  port :rst => [:gwdog_tb_tap_latch, :rst]
  port :gwdog_tb_tap_latch_act => [:gwdog_tb_tap_latch, :act]
  port :func_slp_sl_force => [:gwdog_tb_tap_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:gwdog_tb_tap_latch, :thold_b]
  port :d_mode_dc => [:gwdog_tb_tap_latch, :d_mode]
  port :sg_0 => [:gwdog_tb_tap_latch, :sg]
  port :delay_lclkr_dc => [:gwdog_tb_tap_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gwdog_tb_tap_latch, :mpw1_b]
  port :mpw2_dc_b => [:gwdog_tb_tap_latch, :mpw2_b]
  port :gwdog_tb_tap_latch_scin => [:gwdog_tb_tap_latch, :scin]
  port :gwdog_tb_tap_d => [:gwdog_tb_tap_latch, :din]
  port [:gwdog_tb_tap_latch, :scout] => :gwdog_tb_tap_latch_scout
  port [:gwdog_tb_tap_latch, :dout] => :gwdog_tb_tap_q

  instance :hang_pulse_latch, TriRlmregP14
  port :vdd => [:hang_pulse_latch, :vd]
  port :gnd => [:hang_pulse_latch, :gd]
  port :clk => [:hang_pulse_latch, :clk]
  port :rst => [:hang_pulse_latch, :rst]
  port :hang_pulse_latch_act => [:hang_pulse_latch, :act]
  port :func_slp_sl_force => [:hang_pulse_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:hang_pulse_latch, :thold_b]
  port :d_mode_dc => [:hang_pulse_latch, :d_mode]
  port :sg_0 => [:hang_pulse_latch, :sg]
  port :delay_lclkr_dc => [:hang_pulse_latch, :delay_lclkr]
  port :mpw1_dc_b => [:hang_pulse_latch, :mpw1_b]
  port :mpw2_dc_b => [:hang_pulse_latch, :mpw2_b]
  port :hang_pulse_latch_scin => [:hang_pulse_latch, :scin]
  port :hang_pulse_d => [:hang_pulse_latch, :din]
  port [:hang_pulse_latch, :scout] => :hang_pulse_latch_scout
  port [:hang_pulse_latch, :dout] => :hang_pulse_q

  instance :lltap_latch, TriRlmlatchP
  port :vdd => [:lltap_latch, :vd]
  port :gnd => [:lltap_latch, :gd]
  port :clk => [:lltap_latch, :clk]
  port :rst => [:lltap_latch, :rst]
  port :lltap_latch_act => [:lltap_latch, :act]
  port :func_slp_sl_force => [:lltap_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:lltap_latch, :thold_b]
  port :d_mode_dc => [:lltap_latch, :d_mode]
  port :sg_0 => [:lltap_latch, :sg]
  port :delay_lclkr_dc => [:lltap_latch, :delay_lclkr]
  port :mpw1_dc_b => [:lltap_latch, :mpw1_b]
  port :mpw2_dc_b => [:lltap_latch, :mpw2_b]
  port :lltap_latch_scin => [:lltap_latch, :scin]
  port :lltap_d => [:lltap_latch, :din]
  port [:lltap_latch, :scout] => :lltap_latch_scout
  port [:lltap_latch, :dout] => :lltap_q

  instance :llcnt_latch, TriRlmregP13
  port :vdd => [:llcnt_latch, :vd]
  port :gnd => [:llcnt_latch, :gd]
  port :clk => [:llcnt_latch, :clk]
  port :rst => [:llcnt_latch, :rst]
  port :llcnt_latch_act => [:llcnt_latch, :act]
  port :func_slp_sl_force => [:llcnt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:llcnt_latch, :thold_b]
  port :d_mode_dc => [:llcnt_latch, :d_mode]
  port :sg_0 => [:llcnt_latch, :sg]
  port :delay_lclkr_dc => [:llcnt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:llcnt_latch, :mpw1_b]
  port :mpw2_dc_b => [:llcnt_latch, :mpw2_b]
  port :llcnt_latch_scin => [:llcnt_latch, :scin]
  port :llcnt_d => [:llcnt_latch, :din]
  port [:llcnt_latch, :scout] => :llcnt_latch_scout
  port [:llcnt_latch, :dout] => :llcnt_q

  instance :msrovride_pr_latch, TriRlmlatchP
  port :vdd => [:msrovride_pr_latch, :vd]
  port :gnd => [:msrovride_pr_latch, :gd]
  port :clk => [:msrovride_pr_latch, :clk]
  port :rst => [:msrovride_pr_latch, :rst]
  port :msrovride_pr_latch_act => [:msrovride_pr_latch, :act]
  port :func_slp_sl_force => [:msrovride_pr_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:msrovride_pr_latch, :thold_b]
  port :d_mode_dc => [:msrovride_pr_latch, :d_mode]
  port :sg_0 => [:msrovride_pr_latch, :sg]
  port :delay_lclkr_dc => [:msrovride_pr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:msrovride_pr_latch, :mpw1_b]
  port :mpw2_dc_b => [:msrovride_pr_latch, :mpw2_b]
  port :msrovride_pr_latch_scin => [:msrovride_pr_latch, :scin]
  port :pc_xu_msrovride_pr => [:msrovride_pr_latch, :din]
  port [:msrovride_pr_latch, :scout] => :msrovride_pr_latch_scout
  port [:msrovride_pr_latch, :dout] => :msrovride_pr_q

  instance :msrovride_gs_latch, TriRlmlatchP
  port :vdd => [:msrovride_gs_latch, :vd]
  port :gnd => [:msrovride_gs_latch, :gd]
  port :clk => [:msrovride_gs_latch, :clk]
  port :rst => [:msrovride_gs_latch, :rst]
  port :msrovride_gs_latch_act => [:msrovride_gs_latch, :act]
  port :func_slp_sl_force => [:msrovride_gs_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:msrovride_gs_latch, :thold_b]
  port :d_mode_dc => [:msrovride_gs_latch, :d_mode]
  port :sg_0 => [:msrovride_gs_latch, :sg]
  port :delay_lclkr_dc => [:msrovride_gs_latch, :delay_lclkr]
  port :mpw1_dc_b => [:msrovride_gs_latch, :mpw1_b]
  port :mpw2_dc_b => [:msrovride_gs_latch, :mpw2_b]
  port :msrovride_gs_latch_scin => [:msrovride_gs_latch, :scin]
  port :pc_xu_msrovride_gs => [:msrovride_gs_latch, :din]
  port [:msrovride_gs_latch, :scout] => :msrovride_gs_latch_scout
  port [:msrovride_gs_latch, :dout] => :msrovride_gs_q

  instance :msrovride_de_latch, TriRlmlatchP
  port :vdd => [:msrovride_de_latch, :vd]
  port :gnd => [:msrovride_de_latch, :gd]
  port :clk => [:msrovride_de_latch, :clk]
  port :rst => [:msrovride_de_latch, :rst]
  port :msrovride_de_latch_act => [:msrovride_de_latch, :act]
  port :func_slp_sl_force => [:msrovride_de_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:msrovride_de_latch, :thold_b]
  port :d_mode_dc => [:msrovride_de_latch, :d_mode]
  port :sg_0 => [:msrovride_de_latch, :sg]
  port :delay_lclkr_dc => [:msrovride_de_latch, :delay_lclkr]
  port :mpw1_dc_b => [:msrovride_de_latch, :mpw1_b]
  port :mpw2_dc_b => [:msrovride_de_latch, :mpw2_b]
  port :msrovride_de_latch_scin => [:msrovride_de_latch, :scin]
  port :pc_xu_msrovride_de => [:msrovride_de_latch, :din]
  port [:msrovride_de_latch, :scout] => :msrovride_de_latch_scout
  port [:msrovride_de_latch, :dout] => :msrovride_de_q

  instance :an_ac_ext_interrupt_latch, TriRlmlatchP
  port :vdd => [:an_ac_ext_interrupt_latch, :vd]
  port :gnd => [:an_ac_ext_interrupt_latch, :gd]
  port :clk => [:an_ac_ext_interrupt_latch, :clk]
  port :rst => [:an_ac_ext_interrupt_latch, :rst]
  port :an_ac_ext_interrupt_latch_act => [:an_ac_ext_interrupt_latch, :act]
  port :func_slp_sl_force => [:an_ac_ext_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:an_ac_ext_interrupt_latch, :thold_b]
  port :d_mode_dc => [:an_ac_ext_interrupt_latch, :d_mode]
  port :sg_0 => [:an_ac_ext_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:an_ac_ext_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_ext_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_ext_interrupt_latch, :mpw2_b]
  port :an_ac_ext_interrupt_latch_scin => [:an_ac_ext_interrupt_latch, :scin]
  port :an_ac_ext_interrupt => [:an_ac_ext_interrupt_latch, :din]
  port [:an_ac_ext_interrupt_latch, :scout] => :an_ac_ext_interrupt_latch_scout
  port [:an_ac_ext_interrupt_latch, :dout] => :an_ac_ext_interrupt_q

  instance :an_ac_crit_interrupt_latch, TriRlmlatchP
  port :vdd => [:an_ac_crit_interrupt_latch, :vd]
  port :gnd => [:an_ac_crit_interrupt_latch, :gd]
  port :clk => [:an_ac_crit_interrupt_latch, :clk]
  port :rst => [:an_ac_crit_interrupt_latch, :rst]
  port :an_ac_crit_interrupt_latch_act => [:an_ac_crit_interrupt_latch, :act]
  port :func_slp_sl_force => [:an_ac_crit_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:an_ac_crit_interrupt_latch, :thold_b]
  port :d_mode_dc => [:an_ac_crit_interrupt_latch, :d_mode]
  port :sg_0 => [:an_ac_crit_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:an_ac_crit_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_crit_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_crit_interrupt_latch, :mpw2_b]
  port :an_ac_crit_interrupt_latch_scin => [:an_ac_crit_interrupt_latch, :scin]
  port :an_ac_crit_interrupt => [:an_ac_crit_interrupt_latch, :din]
  port [:an_ac_crit_interrupt_latch, :scout] => :an_ac_crit_interrupt_latch_scout
  port [:an_ac_crit_interrupt_latch, :dout] => :an_ac_crit_interrupt_q

  instance :an_ac_perf_interrupt_latch, TriRlmlatchP
  port :vdd => [:an_ac_perf_interrupt_latch, :vd]
  port :gnd => [:an_ac_perf_interrupt_latch, :gd]
  port :clk => [:an_ac_perf_interrupt_latch, :clk]
  port :rst => [:an_ac_perf_interrupt_latch, :rst]
  port :an_ac_perf_interrupt_latch_act => [:an_ac_perf_interrupt_latch, :act]
  port :func_slp_sl_force => [:an_ac_perf_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:an_ac_perf_interrupt_latch, :thold_b]
  port :d_mode_dc => [:an_ac_perf_interrupt_latch, :d_mode]
  port :sg_0 => [:an_ac_perf_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:an_ac_perf_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_perf_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_perf_interrupt_latch, :mpw2_b]
  port :an_ac_perf_interrupt_latch_scin => [:an_ac_perf_interrupt_latch, :scin]
  port :an_ac_perf_interrupt => [:an_ac_perf_interrupt_latch, :din]
  port [:an_ac_perf_interrupt_latch, :scout] => :an_ac_perf_interrupt_latch_scout
  port [:an_ac_perf_interrupt_latch, :dout] => :an_ac_perf_interrupt_q

  instance :an_ac_perf_interrupt2_latch, TriRlmlatchP
  port :vdd => [:an_ac_perf_interrupt2_latch, :vd]
  port :gnd => [:an_ac_perf_interrupt2_latch, :gd]
  port :clk => [:an_ac_perf_interrupt2_latch, :clk]
  port :rst => [:an_ac_perf_interrupt2_latch, :rst]
  port :an_ac_perf_interrupt2_latch_act => [:an_ac_perf_interrupt2_latch, :act]
  port :func_slp_sl_force => [:an_ac_perf_interrupt2_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:an_ac_perf_interrupt2_latch, :thold_b]
  port :d_mode_dc => [:an_ac_perf_interrupt2_latch, :d_mode]
  port :sg_0 => [:an_ac_perf_interrupt2_latch, :sg]
  port :delay_lclkr_dc => [:an_ac_perf_interrupt2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_perf_interrupt2_latch, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_perf_interrupt2_latch, :mpw2_b]
  port :an_ac_perf_interrupt2_latch_scin => [:an_ac_perf_interrupt2_latch, :scin]
  port :an_ac_perf_interrupt_q => [:an_ac_perf_interrupt2_latch, :din]
  port [:an_ac_perf_interrupt2_latch, :scout] => :an_ac_perf_interrupt2_latch_scout
  port [:an_ac_perf_interrupt2_latch, :dout] => :an_ac_perf_interrupt2_q

  instance :mux_msr_gs_latch, TriRlmregP22
  port :vdd => [:mux_msr_gs_latch, :vd]
  port :gnd => [:mux_msr_gs_latch, :gd]
  port :clk => [:mux_msr_gs_latch, :clk]
  port :rst => [:mux_msr_gs_latch, :rst]
  port :mux_msr_gs_latch_act => [:mux_msr_gs_latch, :act]
  port :func_slp_sl_force => [:mux_msr_gs_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:mux_msr_gs_latch, :thold_b]
  port :d_mode_dc => [:mux_msr_gs_latch, :d_mode]
  port :sg_0 => [:mux_msr_gs_latch, :sg]
  port :delay_lclkr_dc => [:mux_msr_gs_latch, :delay_lclkr]
  port :mpw1_dc_b => [:mux_msr_gs_latch, :mpw1_b]
  port :mpw2_dc_b => [:mux_msr_gs_latch, :mpw2_b]
  port :mux_msr_gs_latch_scin => [:mux_msr_gs_latch, :scin]
  port :mux_msr_gs_d => [:mux_msr_gs_latch, :din]
  port [:mux_msr_gs_latch, :scout] => :mux_msr_gs_latch_scout
  port [:mux_msr_gs_latch, :dout] => :mux_msr_gs_q

  instance :mux_msr_pr_latch, TriRlmlatchP
  port :vdd => [:mux_msr_pr_latch, :vd]
  port :gnd => [:mux_msr_pr_latch, :gd]
  port :clk => [:mux_msr_pr_latch, :clk]
  port :rst => [:mux_msr_pr_latch, :rst]
  port :mux_msr_pr_latch_act => [:mux_msr_pr_latch, :act]
  port :func_slp_sl_force => [:mux_msr_pr_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:mux_msr_pr_latch, :thold_b]
  port :d_mode_dc => [:mux_msr_pr_latch, :d_mode]
  port :sg_0 => [:mux_msr_pr_latch, :sg]
  port :delay_lclkr_dc => [:mux_msr_pr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:mux_msr_pr_latch, :mpw1_b]
  port :mpw2_dc_b => [:mux_msr_pr_latch, :mpw2_b]
  port :mux_msr_pr_latch_scin => [:mux_msr_pr_latch, :scin]
  port :mux_msr_pr_d => [:mux_msr_pr_latch, :din]
  port [:mux_msr_pr_latch, :scout] => :mux_msr_pr_latch_scout
  port [:mux_msr_pr_latch, :dout] => :mux_msr_pr_q

  instance :err_llbust_attempt_latch, TriRlmlatchP
  port :vdd => [:err_llbust_attempt_latch, :vd]
  port :gnd => [:err_llbust_attempt_latch, :gd]
  port :clk => [:err_llbust_attempt_latch, :clk]
  port :rst => [:err_llbust_attempt_latch, :rst]
  port :err_llbust_attempt_latch_act => [:err_llbust_attempt_latch, :act]
  port :func_slp_sl_force => [:err_llbust_attempt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:err_llbust_attempt_latch, :thold_b]
  port :d_mode_dc => [:err_llbust_attempt_latch, :d_mode]
  port :sg_0 => [:err_llbust_attempt_latch, :sg]
  port :delay_lclkr_dc => [:err_llbust_attempt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:err_llbust_attempt_latch, :mpw1_b]
  port :mpw2_dc_b => [:err_llbust_attempt_latch, :mpw2_b]
  port :err_llbust_attempt_latch_scin => [:err_llbust_attempt_latch, :scin]
  port :err_llbust_attempt_d => [:err_llbust_attempt_latch, :din]
  port [:err_llbust_attempt_latch, :scout] => :err_llbust_attempt_latch_scout
  port [:err_llbust_attempt_latch, :dout] => :err_llbust_attempt_q

  instance :err_llbust_failed_latch, TriRlmlatchP
  port :vdd => [:err_llbust_failed_latch, :vd]
  port :gnd => [:err_llbust_failed_latch, :gd]
  port :clk => [:err_llbust_failed_latch, :clk]
  port :rst => [:err_llbust_failed_latch, :rst]
  port :err_llbust_failed_latch_act => [:err_llbust_failed_latch, :act]
  port :func_slp_sl_force => [:err_llbust_failed_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:err_llbust_failed_latch, :thold_b]
  port :d_mode_dc => [:err_llbust_failed_latch, :d_mode]
  port :sg_0 => [:err_llbust_failed_latch, :sg]
  port :delay_lclkr_dc => [:err_llbust_failed_latch, :delay_lclkr]
  port :mpw1_dc_b => [:err_llbust_failed_latch, :mpw1_b]
  port :mpw2_dc_b => [:err_llbust_failed_latch, :mpw2_b]
  port :err_llbust_failed_latch_scin => [:err_llbust_failed_latch, :scin]
  port :err_llbust_failed_d => [:err_llbust_failed_latch, :din]
  port [:err_llbust_failed_latch, :scout] => :err_llbust_failed_latch_scout
  port [:err_llbust_failed_latch, :dout] => :err_llbust_failed_q

  instance :inj_llbust_attempt_latch, TriRlmlatchP
  port :vdd => [:inj_llbust_attempt_latch, :vd]
  port :gnd => [:inj_llbust_attempt_latch, :gd]
  port :clk => [:inj_llbust_attempt_latch, :clk]
  port :rst => [:inj_llbust_attempt_latch, :rst]
  port :inj_llbust_attempt_latch_act => [:inj_llbust_attempt_latch, :act]
  port :func_sl_force => [:inj_llbust_attempt_latch, :force_t]
  port :func_sl_thold_0_b => [:inj_llbust_attempt_latch, :thold_b]
  port :d_mode_dc => [:inj_llbust_attempt_latch, :d_mode]
  port :sg_0 => [:inj_llbust_attempt_latch, :sg]
  port :delay_lclkr_dc => [:inj_llbust_attempt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:inj_llbust_attempt_latch, :mpw1_b]
  port :mpw2_dc_b => [:inj_llbust_attempt_latch, :mpw2_b]
  port :inj_llbust_attempt_latch_scin => [:inj_llbust_attempt_latch, :scin]
  port :pc_xu_inj_llbust_attempt => [:inj_llbust_attempt_latch, :din]
  port [:inj_llbust_attempt_latch, :scout] => :inj_llbust_attempt_latch_scout
  port [:inj_llbust_attempt_latch, :dout] => :inj_llbust_attempt_q

  instance :inj_llbust_failed_latch, TriRlmlatchP
  port :vdd => [:inj_llbust_failed_latch, :vd]
  port :gnd => [:inj_llbust_failed_latch, :gd]
  port :clk => [:inj_llbust_failed_latch, :clk]
  port :rst => [:inj_llbust_failed_latch, :rst]
  port :inj_llbust_failed_latch_act => [:inj_llbust_failed_latch, :act]
  port :func_sl_force => [:inj_llbust_failed_latch, :force_t]
  port :func_sl_thold_0_b => [:inj_llbust_failed_latch, :thold_b]
  port :d_mode_dc => [:inj_llbust_failed_latch, :d_mode]
  port :sg_0 => [:inj_llbust_failed_latch, :sg]
  port :delay_lclkr_dc => [:inj_llbust_failed_latch, :delay_lclkr]
  port :mpw1_dc_b => [:inj_llbust_failed_latch, :mpw1_b]
  port :mpw2_dc_b => [:inj_llbust_failed_latch, :mpw2_b]
  port :inj_llbust_failed_latch_scin => [:inj_llbust_failed_latch, :scin]
  port :pc_xu_inj_llbust_failed => [:inj_llbust_failed_latch, :din]
  port [:inj_llbust_failed_latch, :scout] => :inj_llbust_failed_latch_scout
  port [:inj_llbust_failed_latch, :dout] => :inj_llbust_failed_q

  instance :an_ac_external_mchk_latch, TriRlmlatchP
  port :vdd => [:an_ac_external_mchk_latch, :vd]
  port :gnd => [:an_ac_external_mchk_latch, :gd]
  port :clk => [:an_ac_external_mchk_latch, :clk]
  port :rst => [:an_ac_external_mchk_latch, :rst]
  port :an_ac_external_mchk_latch_act => [:an_ac_external_mchk_latch, :act]
  port :func_slp_sl_force => [:an_ac_external_mchk_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:an_ac_external_mchk_latch, :thold_b]
  port :d_mode_dc => [:an_ac_external_mchk_latch, :d_mode]
  port :sg_0 => [:an_ac_external_mchk_latch, :sg]
  port :delay_lclkr_dc => [:an_ac_external_mchk_latch, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_external_mchk_latch, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_external_mchk_latch, :mpw2_b]
  port :an_ac_external_mchk_latch_scin => [:an_ac_external_mchk_latch, :scin]
  port :an_ac_external_mchk => [:an_ac_external_mchk_latch, :din]
  port [:an_ac_external_mchk_latch, :scout] => :an_ac_external_mchk_latch_scout
  port [:an_ac_external_mchk_latch, :dout] => :an_ac_external_mchk_q

  instance :mchk_interrupt_latch, TriRlmlatchP
  port :vdd => [:mchk_interrupt_latch, :vd]
  port :gnd => [:mchk_interrupt_latch, :gd]
  port :clk => [:mchk_interrupt_latch, :clk]
  port :rst => [:mchk_interrupt_latch, :rst]
  port :mchk_interrupt_latch_act => [:mchk_interrupt_latch, :act]
  port :func_slp_sl_force => [:mchk_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:mchk_interrupt_latch, :thold_b]
  port :d_mode_dc => [:mchk_interrupt_latch, :d_mode]
  port :sg_0 => [:mchk_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:mchk_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:mchk_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:mchk_interrupt_latch, :mpw2_b]
  port :mchk_interrupt_latch_scin => [:mchk_interrupt_latch, :scin]
  port :mchk_interrupt => [:mchk_interrupt_latch, :din]
  port [:mchk_interrupt_latch, :scout] => :mchk_interrupt_latch_scout
  port [:mchk_interrupt_latch, :dout] => :mchk_interrupt_q

  instance :crit_interrupt_latch, TriRlmlatchP
  port :vdd => [:crit_interrupt_latch, :vd]
  port :gnd => [:crit_interrupt_latch, :gd]
  port :clk => [:crit_interrupt_latch, :clk]
  port :rst => [:crit_interrupt_latch, :rst]
  port :crit_interrupt_latch_act => [:crit_interrupt_latch, :act]
  port :func_slp_sl_force => [:crit_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:crit_interrupt_latch, :thold_b]
  port :d_mode_dc => [:crit_interrupt_latch, :d_mode]
  port :sg_0 => [:crit_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:crit_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:crit_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:crit_interrupt_latch, :mpw2_b]
  port :crit_interrupt_latch_scin => [:crit_interrupt_latch, :scin]
  port :crit_interrupt => [:crit_interrupt_latch, :din]
  port [:crit_interrupt_latch, :scout] => :crit_interrupt_latch_scout
  port [:crit_interrupt_latch, :dout] => :crit_interrupt_q

  instance :wdog_interrupt_latch, TriRlmlatchP
  port :vdd => [:wdog_interrupt_latch, :vd]
  port :gnd => [:wdog_interrupt_latch, :gd]
  port :clk => [:wdog_interrupt_latch, :clk]
  port :rst => [:wdog_interrupt_latch, :rst]
  port :wdog_interrupt_latch_act => [:wdog_interrupt_latch, :act]
  port :func_slp_sl_force => [:wdog_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:wdog_interrupt_latch, :thold_b]
  port :d_mode_dc => [:wdog_interrupt_latch, :d_mode]
  port :sg_0 => [:wdog_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:wdog_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:wdog_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:wdog_interrupt_latch, :mpw2_b]
  port :wdog_interrupt_latch_scin => [:wdog_interrupt_latch, :scin]
  port :wdog_interrupt => [:wdog_interrupt_latch, :din]
  port [:wdog_interrupt_latch, :scout] => :wdog_interrupt_latch_scout
  port [:wdog_interrupt_latch, :dout] => :wdog_interrupt_q

  instance :dec_interrupt_latch, TriRlmlatchP
  port :vdd => [:dec_interrupt_latch, :vd]
  port :gnd => [:dec_interrupt_latch, :gd]
  port :clk => [:dec_interrupt_latch, :clk]
  port :rst => [:dec_interrupt_latch, :rst]
  port :dec_interrupt_latch_act => [:dec_interrupt_latch, :act]
  port :func_slp_sl_force => [:dec_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:dec_interrupt_latch, :thold_b]
  port :d_mode_dc => [:dec_interrupt_latch, :d_mode]
  port :sg_0 => [:dec_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:dec_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dec_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:dec_interrupt_latch, :mpw2_b]
  port :dec_interrupt_latch_scin => [:dec_interrupt_latch, :scin]
  port :dec_interrupt => [:dec_interrupt_latch, :din]
  port [:dec_interrupt_latch, :scout] => :dec_interrupt_latch_scout
  port [:dec_interrupt_latch, :dout] => :dec_interrupt_q

  instance :udec_interrupt_latch, TriRlmlatchP
  port :vdd => [:udec_interrupt_latch, :vd]
  port :gnd => [:udec_interrupt_latch, :gd]
  port :clk => [:udec_interrupt_latch, :clk]
  port :rst => [:udec_interrupt_latch, :rst]
  port :udec_interrupt_latch_act => [:udec_interrupt_latch, :act]
  port :func_slp_sl_force => [:udec_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:udec_interrupt_latch, :thold_b]
  port :d_mode_dc => [:udec_interrupt_latch, :d_mode]
  port :sg_0 => [:udec_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:udec_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:udec_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:udec_interrupt_latch, :mpw2_b]
  port :udec_interrupt_latch_scin => [:udec_interrupt_latch, :scin]
  port :udec_interrupt => [:udec_interrupt_latch, :din]
  port [:udec_interrupt_latch, :scout] => :udec_interrupt_latch_scout
  port [:udec_interrupt_latch, :dout] => :udec_interrupt_q

  instance :perf_interrupt_latch, TriRlmlatchP
  port :vdd => [:perf_interrupt_latch, :vd]
  port :gnd => [:perf_interrupt_latch, :gd]
  port :clk => [:perf_interrupt_latch, :clk]
  port :rst => [:perf_interrupt_latch, :rst]
  port :perf_interrupt_latch_act => [:perf_interrupt_latch, :act]
  port :func_slp_sl_force => [:perf_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:perf_interrupt_latch, :thold_b]
  port :d_mode_dc => [:perf_interrupt_latch, :d_mode]
  port :sg_0 => [:perf_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:perf_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:perf_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:perf_interrupt_latch, :mpw2_b]
  port :perf_interrupt_latch_scin => [:perf_interrupt_latch, :scin]
  port :perf_interrupt => [:perf_interrupt_latch, :din]
  port [:perf_interrupt_latch, :scout] => :perf_interrupt_latch_scout
  port [:perf_interrupt_latch, :dout] => :perf_interrupt_q

  instance :fit_interrupt_latch, TriRlmlatchP
  port :vdd => [:fit_interrupt_latch, :vd]
  port :gnd => [:fit_interrupt_latch, :gd]
  port :clk => [:fit_interrupt_latch, :clk]
  port :rst => [:fit_interrupt_latch, :rst]
  port :fit_interrupt_latch_act => [:fit_interrupt_latch, :act]
  port :func_slp_sl_force => [:fit_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:fit_interrupt_latch, :thold_b]
  port :d_mode_dc => [:fit_interrupt_latch, :d_mode]
  port :sg_0 => [:fit_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:fit_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:fit_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:fit_interrupt_latch, :mpw2_b]
  port :fit_interrupt_latch_scin => [:fit_interrupt_latch, :scin]
  port :fit_interrupt => [:fit_interrupt_latch, :din]
  port [:fit_interrupt_latch, :scout] => :fit_interrupt_latch_scout
  port [:fit_interrupt_latch, :dout] => :fit_interrupt_q

  instance :ext_interrupt_latch, TriRlmlatchP
  port :vdd => [:ext_interrupt_latch, :vd]
  port :gnd => [:ext_interrupt_latch, :gd]
  port :clk => [:ext_interrupt_latch, :clk]
  port :rst => [:ext_interrupt_latch, :rst]
  port :ext_interrupt_latch_act => [:ext_interrupt_latch, :act]
  port :func_slp_sl_force => [:ext_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:ext_interrupt_latch, :thold_b]
  port :d_mode_dc => [:ext_interrupt_latch, :d_mode]
  port :sg_0 => [:ext_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:ext_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ext_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ext_interrupt_latch, :mpw2_b]
  port :ext_interrupt_latch_scin => [:ext_interrupt_latch, :scin]
  port :ext_interrupt => [:ext_interrupt_latch, :din]
  port [:ext_interrupt_latch, :scout] => :ext_interrupt_latch_scout
  port [:ext_interrupt_latch, :dout] => :ext_interrupt_q

  instance :gwdog_interrupt_latch, TriRlmlatchP
  port :vdd => [:gwdog_interrupt_latch, :vd]
  port :gnd => [:gwdog_interrupt_latch, :gd]
  port :clk => [:gwdog_interrupt_latch, :clk]
  port :rst => [:gwdog_interrupt_latch, :rst]
  port :gwdog_interrupt_latch_act => [:gwdog_interrupt_latch, :act]
  port :func_slp_sl_force => [:gwdog_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:gwdog_interrupt_latch, :thold_b]
  port :d_mode_dc => [:gwdog_interrupt_latch, :d_mode]
  port :sg_0 => [:gwdog_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:gwdog_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gwdog_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:gwdog_interrupt_latch, :mpw2_b]
  port :gwdog_interrupt_latch_scin => [:gwdog_interrupt_latch, :scin]
  port :gwdog_interrupt => [:gwdog_interrupt_latch, :din]
  port [:gwdog_interrupt_latch, :scout] => :gwdog_interrupt_latch_scout
  port [:gwdog_interrupt_latch, :dout] => :gwdog_interrupt_q

  instance :gdec_interrupt_latch, TriRlmlatchP
  port :vdd => [:gdec_interrupt_latch, :vd]
  port :gnd => [:gdec_interrupt_latch, :gd]
  port :clk => [:gdec_interrupt_latch, :clk]
  port :rst => [:gdec_interrupt_latch, :rst]
  port :gdec_interrupt_latch_act => [:gdec_interrupt_latch, :act]
  port :func_slp_sl_force => [:gdec_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:gdec_interrupt_latch, :thold_b]
  port :d_mode_dc => [:gdec_interrupt_latch, :d_mode]
  port :sg_0 => [:gdec_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:gdec_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gdec_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:gdec_interrupt_latch, :mpw2_b]
  port :gdec_interrupt_latch_scin => [:gdec_interrupt_latch, :scin]
  port :gdec_interrupt => [:gdec_interrupt_latch, :din]
  port [:gdec_interrupt_latch, :scout] => :gdec_interrupt_latch_scout
  port [:gdec_interrupt_latch, :dout] => :gdec_interrupt_q

  instance :gfit_interrupt_latch, TriRlmlatchP
  port :vdd => [:gfit_interrupt_latch, :vd]
  port :gnd => [:gfit_interrupt_latch, :gd]
  port :clk => [:gfit_interrupt_latch, :clk]
  port :rst => [:gfit_interrupt_latch, :rst]
  port :gfit_interrupt_latch_act => [:gfit_interrupt_latch, :act]
  port :func_slp_sl_force => [:gfit_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:gfit_interrupt_latch, :thold_b]
  port :d_mode_dc => [:gfit_interrupt_latch, :d_mode]
  port :sg_0 => [:gfit_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:gfit_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gfit_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:gfit_interrupt_latch, :mpw2_b]
  port :gfit_interrupt_latch_scin => [:gfit_interrupt_latch, :scin]
  port :gfit_interrupt => [:gfit_interrupt_latch, :din]
  port [:gfit_interrupt_latch, :scout] => :gfit_interrupt_latch_scout
  port [:gfit_interrupt_latch, :dout] => :gfit_interrupt_q

  instance :single_instr_mode_latch, TriRlmlatchP
  port :vdd => [:single_instr_mode_latch, :vd]
  port :gnd => [:single_instr_mode_latch, :gd]
  port :clk => [:single_instr_mode_latch, :clk]
  port :rst => [:single_instr_mode_latch, :rst]
  port :single_instr_mode_latch_act => [:single_instr_mode_latch, :act]
  port :func_sl_force => [:single_instr_mode_latch, :force_t]
  port :func_sl_thold_0_b => [:single_instr_mode_latch, :thold_b]
  port :d_mode_dc => [:single_instr_mode_latch, :d_mode]
  port :sg_0 => [:single_instr_mode_latch, :sg]
  port :delay_lclkr_dc => [:single_instr_mode_latch, :delay_lclkr]
  port :mpw1_dc_b => [:single_instr_mode_latch, :mpw1_b]
  port :mpw2_dc_b => [:single_instr_mode_latch, :mpw2_b]
  port :single_instr_mode_latch_scin => [:single_instr_mode_latch, :scin]
  port :single_instr_mode_d => [:single_instr_mode_latch, :din]
  port [:single_instr_mode_latch, :scout] => :single_instr_mode_latch_scout
  port [:single_instr_mode_latch, :dout] => :single_instr_mode_q

  instance :single_instr_mode_2_latch, TriRlmlatchP
  port :vdd => [:single_instr_mode_2_latch, :vd]
  port :gnd => [:single_instr_mode_2_latch, :gd]
  port :clk => [:single_instr_mode_2_latch, :clk]
  port :rst => [:single_instr_mode_2_latch, :rst]
  port :single_instr_mode_2_latch_act => [:single_instr_mode_2_latch, :act]
  port :func_sl_force => [:single_instr_mode_2_latch, :force_t]
  port :func_sl_thold_0_b => [:single_instr_mode_2_latch, :thold_b]
  port :d_mode_dc => [:single_instr_mode_2_latch, :d_mode]
  port :sg_0 => [:single_instr_mode_2_latch, :sg]
  port :delay_lclkr_dc => [:single_instr_mode_2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:single_instr_mode_2_latch, :mpw1_b]
  port :mpw2_dc_b => [:single_instr_mode_2_latch, :mpw2_b]
  port :single_instr_mode_2_latch_scin => [:single_instr_mode_2_latch, :scin]
  port :single_instr_mode_q => [:single_instr_mode_2_latch, :din]
  port [:single_instr_mode_2_latch, :scout] => :single_instr_mode_2_latch_scout
  port [:single_instr_mode_2_latch, :dout] => :single_instr_mode_2_q

  instance :machine_check_latch, TriRlmlatchP
  port :vdd => [:machine_check_latch, :vd]
  port :gnd => [:machine_check_latch, :gd]
  port :clk => [:machine_check_latch, :clk]
  port :rst => [:machine_check_latch, :rst]
  port :machine_check_latch_act => [:machine_check_latch, :act]
  port :func_slp_sl_force => [:machine_check_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:machine_check_latch, :thold_b]
  port :d_mode_dc => [:machine_check_latch, :d_mode]
  port :sg_0 => [:machine_check_latch, :sg]
  port :delay_lclkr_dc => [:machine_check_latch, :delay_lclkr]
  port :mpw1_dc_b => [:machine_check_latch, :mpw1_b]
  port :mpw2_dc_b => [:machine_check_latch, :mpw2_b]
  port :machine_check_latch_scin => [:machine_check_latch, :scin]
  port :machine_check_d => [:machine_check_latch, :din]
  port [:machine_check_latch, :scout] => :machine_check_latch_scout
  port [:machine_check_latch, :dout] => :machine_check_q

  instance :raise_iss_pri_latch, TriRlmlatchP
  port :vdd => [:raise_iss_pri_latch, :vd]
  port :gnd => [:raise_iss_pri_latch, :gd]
  port :clk => [:raise_iss_pri_latch, :clk]
  port :rst => [:raise_iss_pri_latch, :rst]
  port :raise_iss_pri_latch_act => [:raise_iss_pri_latch, :act]
  port :func_slp_sl_force => [:raise_iss_pri_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:raise_iss_pri_latch, :thold_b]
  port :d_mode_dc => [:raise_iss_pri_latch, :d_mode]
  port :sg_0 => [:raise_iss_pri_latch, :sg]
  port :delay_lclkr_dc => [:raise_iss_pri_latch, :delay_lclkr]
  port :mpw1_dc_b => [:raise_iss_pri_latch, :mpw1_b]
  port :mpw2_dc_b => [:raise_iss_pri_latch, :mpw2_b]
  port :raise_iss_pri_latch_scin => [:raise_iss_pri_latch, :scin]
  port :raise_iss_pri_d => [:raise_iss_pri_latch, :din]
  port [:raise_iss_pri_latch, :scout] => :raise_iss_pri_latch_scout
  port [:raise_iss_pri_latch, :dout] => :raise_iss_pri_q

  instance :raise_iss_pri_2_latch, TriRlmlatchP
  port :vdd => [:raise_iss_pri_2_latch, :vd]
  port :gnd => [:raise_iss_pri_2_latch, :gd]
  port :clk => [:raise_iss_pri_2_latch, :clk]
  port :rst => [:raise_iss_pri_2_latch, :rst]
  port :raise_iss_pri_2_latch_act => [:raise_iss_pri_2_latch, :act]
  port :func_slp_sl_force => [:raise_iss_pri_2_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:raise_iss_pri_2_latch, :thold_b]
  port :d_mode_dc => [:raise_iss_pri_2_latch, :d_mode]
  port :sg_0 => [:raise_iss_pri_2_latch, :sg]
  port :delay_lclkr_dc => [:raise_iss_pri_2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:raise_iss_pri_2_latch, :mpw1_b]
  port :mpw2_dc_b => [:raise_iss_pri_2_latch, :mpw2_b]
  port :raise_iss_pri_2_latch_scin => [:raise_iss_pri_2_latch, :scin]
  port :raise_iss_pri_q => [:raise_iss_pri_2_latch, :din]
  port [:raise_iss_pri_2_latch, :scout] => :raise_iss_pri_2_latch_scout
  port [:raise_iss_pri_2_latch, :dout] => :raise_iss_pri_2_q

  instance :pc_xu_inj_wdt_reset_latch, TriRlmlatchP
  port :vdd => [:pc_xu_inj_wdt_reset_latch, :vd]
  port :gnd => [:pc_xu_inj_wdt_reset_latch, :gd]
  port :clk => [:pc_xu_inj_wdt_reset_latch, :clk]
  port :rst => [:pc_xu_inj_wdt_reset_latch, :rst]
  port :pc_xu_inj_wdt_reset_latch_act => [:pc_xu_inj_wdt_reset_latch, :act]
  port :func_slp_sl_force => [:pc_xu_inj_wdt_reset_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:pc_xu_inj_wdt_reset_latch, :thold_b]
  port :d_mode_dc => [:pc_xu_inj_wdt_reset_latch, :d_mode]
  port :sg_0 => [:pc_xu_inj_wdt_reset_latch, :sg]
  port :delay_lclkr_dc => [:pc_xu_inj_wdt_reset_latch, :delay_lclkr]
  port :mpw1_dc_b => [:pc_xu_inj_wdt_reset_latch, :mpw1_b]
  port :mpw2_dc_b => [:pc_xu_inj_wdt_reset_latch, :mpw2_b]
  port :pc_xu_inj_wdt_reset_latch_scin => [:pc_xu_inj_wdt_reset_latch, :scin]
  port :pc_xu_inj_wdt_reset => [:pc_xu_inj_wdt_reset_latch, :din]
  port [:pc_xu_inj_wdt_reset_latch, :scout] => :pc_xu_inj_wdt_reset_latch_scout
  port [:pc_xu_inj_wdt_reset_latch, :dout] => :pc_xu_inj_wdt_reset_q

  instance :err_wdt_reset_latch, TriRlmlatchP
  port :vdd => [:err_wdt_reset_latch, :vd]
  port :gnd => [:err_wdt_reset_latch, :gd]
  port :clk => [:err_wdt_reset_latch, :clk]
  port :rst => [:err_wdt_reset_latch, :rst]
  port :err_wdt_reset_latch_act => [:err_wdt_reset_latch, :act]
  port :func_slp_sl_force => [:err_wdt_reset_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:err_wdt_reset_latch, :thold_b]
  port :d_mode_dc => [:err_wdt_reset_latch, :d_mode]
  port :sg_0 => [:err_wdt_reset_latch, :sg]
  port :delay_lclkr_dc => [:err_wdt_reset_latch, :delay_lclkr]
  port :mpw1_dc_b => [:err_wdt_reset_latch, :mpw1_b]
  port :mpw2_dc_b => [:err_wdt_reset_latch, :mpw2_b]
  port :err_wdt_reset_latch_scin => [:err_wdt_reset_latch, :scin]
  port :err_wdt_reset_d => [:err_wdt_reset_latch, :din]
  port [:err_wdt_reset_latch, :scout] => :err_wdt_reset_latch_scout
  port [:err_wdt_reset_latch, :dout] => :err_wdt_reset_q

  instance :ram_active_latch, TriRlmlatchP
  port :vdd => [:ram_active_latch, :vd]
  port :gnd => [:ram_active_latch, :gd]
  port :clk => [:ram_active_latch, :clk]
  port :rst => [:ram_active_latch, :rst]
  port :ram_active_latch_act => [:ram_active_latch, :act]
  port :func_sl_force => [:ram_active_latch, :force_t]
  port :func_sl_thold_0_b => [:ram_active_latch, :thold_b]
  port :d_mode_dc => [:ram_active_latch, :d_mode]
  port :sg_0 => [:ram_active_latch, :sg]
  port :delay_lclkr_dc => [:ram_active_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ram_active_latch, :mpw1_b]
  port :mpw2_dc_b => [:ram_active_latch, :mpw2_b]
  port :ram_active_latch_scin => [:ram_active_latch, :scin]
  port :cspr_tspr_ram_active => [:ram_active_latch, :din]
  port [:ram_active_latch, :scout] => :ram_active_latch_scout
  port [:ram_active_latch, :dout] => :ram_active_q

  instance :timebase_taps_latch, TriRlmregP15
  port :vdd => [:timebase_taps_latch, :vd]
  port :gnd => [:timebase_taps_latch, :gd]
  port :clk => [:timebase_taps_latch, :clk]
  port :rst => [:timebase_taps_latch, :rst]
  port :timebase_taps_latch_act => [:timebase_taps_latch, :act]
  port :func_slp_sl_force => [:timebase_taps_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:timebase_taps_latch, :thold_b]
  port :d_mode_dc => [:timebase_taps_latch, :d_mode]
  port :sg_0 => [:timebase_taps_latch, :sg]
  port :delay_lclkr_dc => [:timebase_taps_latch, :delay_lclkr]
  port :mpw1_dc_b => [:timebase_taps_latch, :mpw1_b]
  port :mpw2_dc_b => [:timebase_taps_latch, :mpw2_b]
  port :timebase_taps_latch_scin => [:timebase_taps_latch, :scin]
  port :cspr_tspr_timebase_taps => [:timebase_taps_latch, :din]
  port [:timebase_taps_latch, :scout] => :timebase_taps_latch_scout
  port [:timebase_taps_latch, :dout] => :timebase_taps_q

  instance :dbsr_mrr_latch, TriRlmregP13
  port :vdd => [:dbsr_mrr_latch, :vd]
  port :gnd => [:dbsr_mrr_latch, :gd]
  port :clk => [:dbsr_mrr_latch, :clk]
  port :rst => [:dbsr_mrr_latch, :rst]
  port :dbsr_mrr_act => [:dbsr_mrr_latch, :act]
  port :func_sl_force => [:dbsr_mrr_latch, :force_t]
  port :func_sl_thold_0_b => [:dbsr_mrr_latch, :thold_b]
  port :d_mode_dc => [:dbsr_mrr_latch, :d_mode]
  port :sg_0 => [:dbsr_mrr_latch, :sg]
  port :delay_lclkr_dc => [:dbsr_mrr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dbsr_mrr_latch, :mpw1_b]
  port :mpw2_dc_b => [:dbsr_mrr_latch, :mpw2_b]
  port :dbsr_mrr_latch_scin => [:dbsr_mrr_latch, :scin]
  port :dbsr_mrr_d => [:dbsr_mrr_latch, :din]
  port [:dbsr_mrr_latch, :scout] => :dbsr_mrr_latch_scout
  port [:dbsr_mrr_latch, :dout] => :dbsr_mrr_q

  instance :tsr_wrs_latch, TriRlmregP13
  port :vdd => [:tsr_wrs_latch, :vd]
  port :gnd => [:tsr_wrs_latch, :gd]
  port :clk => [:tsr_wrs_latch, :clk]
  port :rst => [:tsr_wrs_latch, :rst]
  port :tsr_wrs_act => [:tsr_wrs_latch, :act]
  port :func_sl_force => [:tsr_wrs_latch, :force_t]
  port :func_sl_thold_0_b => [:tsr_wrs_latch, :thold_b]
  port :d_mode_dc => [:tsr_wrs_latch, :d_mode]
  port :sg_0 => [:tsr_wrs_latch, :sg]
  port :delay_lclkr_dc => [:tsr_wrs_latch, :delay_lclkr]
  port :mpw1_dc_b => [:tsr_wrs_latch, :mpw1_b]
  port :mpw2_dc_b => [:tsr_wrs_latch, :mpw2_b]
  port :tsr_wrs_latch_scin => [:tsr_wrs_latch, :scin]
  port :tsr_wrs_d => [:tsr_wrs_latch, :din]
  port [:tsr_wrs_latch, :scout] => :tsr_wrs_latch_scout
  port [:tsr_wrs_latch, :dout] => :tsr_wrs_q

  instance :iac1_en_latch, TriRlmlatchP
  port :vdd => [:iac1_en_latch, :vd]
  port :gnd => [:iac1_en_latch, :gd]
  port :clk => [:iac1_en_latch, :clk]
  port :rst => [:iac1_en_latch, :rst]
  port :iac1_en_latch_act => [:iac1_en_latch, :act]
  port :func_sl_force => [:iac1_en_latch, :force_t]
  port :func_sl_thold_0_b => [:iac1_en_latch, :thold_b]
  port :d_mode_dc => [:iac1_en_latch, :d_mode]
  port :sg_0 => [:iac1_en_latch, :sg]
  port :delay_lclkr_dc => [:iac1_en_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iac1_en_latch, :mpw1_b]
  port :mpw2_dc_b => [:iac1_en_latch, :mpw2_b]
  port :iac1_en_latch_scin => [:iac1_en_latch, :scin]
  port :iac1_en_d => [:iac1_en_latch, :din]
  port [:iac1_en_latch, :scout] => :iac1_en_latch_scout
  port [:iac1_en_latch, :dout] => :iac1_en_q

  instance :iac2_en_latch, TriRlmlatchP
  port :vdd => [:iac2_en_latch, :vd]
  port :gnd => [:iac2_en_latch, :gd]
  port :clk => [:iac2_en_latch, :clk]
  port :rst => [:iac2_en_latch, :rst]
  port :iac2_en_latch_act => [:iac2_en_latch, :act]
  port :func_sl_force => [:iac2_en_latch, :force_t]
  port :func_sl_thold_0_b => [:iac2_en_latch, :thold_b]
  port :d_mode_dc => [:iac2_en_latch, :d_mode]
  port :sg_0 => [:iac2_en_latch, :sg]
  port :delay_lclkr_dc => [:iac2_en_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iac2_en_latch, :mpw1_b]
  port :mpw2_dc_b => [:iac2_en_latch, :mpw2_b]
  port :iac2_en_latch_scin => [:iac2_en_latch, :scin]
  port :iac2_en_d => [:iac2_en_latch, :din]
  port [:iac2_en_latch, :scout] => :iac2_en_latch_scout
  port [:iac2_en_latch, :dout] => :iac2_en_q

  instance :iac3_en_latch, TriRlmlatchP
  port :vdd => [:iac3_en_latch, :vd]
  port :gnd => [:iac3_en_latch, :gd]
  port :clk => [:iac3_en_latch, :clk]
  port :rst => [:iac3_en_latch, :rst]
  port :iac3_en_latch_act => [:iac3_en_latch, :act]
  port :func_sl_force => [:iac3_en_latch, :force_t]
  port :func_sl_thold_0_b => [:iac3_en_latch, :thold_b]
  port :d_mode_dc => [:iac3_en_latch, :d_mode]
  port :sg_0 => [:iac3_en_latch, :sg]
  port :delay_lclkr_dc => [:iac3_en_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iac3_en_latch, :mpw1_b]
  port :mpw2_dc_b => [:iac3_en_latch, :mpw2_b]
  port :iac3_en_latch_scin => [:iac3_en_latch, :scin]
  port :iac3_en_d => [:iac3_en_latch, :din]
  port [:iac3_en_latch, :scout] => :iac3_en_latch_scout
  port [:iac3_en_latch, :dout] => :iac3_en_q

  instance :iac4_en_latch, TriRlmlatchP
  port :vdd => [:iac4_en_latch, :vd]
  port :gnd => [:iac4_en_latch, :gd]
  port :clk => [:iac4_en_latch, :clk]
  port :rst => [:iac4_en_latch, :rst]
  port :iac4_en_latch_act => [:iac4_en_latch, :act]
  port :func_sl_force => [:iac4_en_latch, :force_t]
  port :func_sl_thold_0_b => [:iac4_en_latch, :thold_b]
  port :d_mode_dc => [:iac4_en_latch, :d_mode]
  port :sg_0 => [:iac4_en_latch, :sg]
  port :delay_lclkr_dc => [:iac4_en_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iac4_en_latch, :mpw1_b]
  port :mpw2_dc_b => [:iac4_en_latch, :mpw2_b]
  port :iac4_en_latch_scin => [:iac4_en_latch, :scin]
  port :iac4_en_d => [:iac4_en_latch, :din]
  port [:iac4_en_latch, :scout] => :iac4_en_latch_scout
  port [:iac4_en_latch, :dout] => :iac4_en_q

  instance :ex3_dnh_val_latch, TriRlmlatchP
  port :vdd => [:ex3_dnh_val_latch, :vd]
  port :gnd => [:ex3_dnh_val_latch, :gd]
  port :clk => [:ex3_dnh_val_latch, :clk]
  port :rst => [:ex3_dnh_val_latch, :rst]
  port :ex3_dnh_val_latch_act => [:ex3_dnh_val_latch, :act]
  port :func_sl_force => [:ex3_dnh_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_dnh_val_latch, :thold_b]
  port :d_mode_dc => [:ex3_dnh_val_latch, :d_mode]
  port :sg_0 => [:ex3_dnh_val_latch, :sg]
  port :delay_lclkr_dc => [:ex3_dnh_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_dnh_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_dnh_val_latch, :mpw2_b]
  port :ex3_dnh_val_latch_scin => [:ex3_dnh_val_latch, :scin]
  port :ex3_dnh => [:ex3_dnh_val_latch, :din]
  port [:ex3_dnh_val_latch, :scout] => :ex3_dnh_val_latch_scout
  port [:ex3_dnh_val_latch, :dout] => :ex3_dnh_val_q

  instance :an_ac_perf_interrupt_edge_latch, TriRlmlatchP
  port :vdd => [:an_ac_perf_interrupt_edge_latch, :vd]
  port :gnd => [:an_ac_perf_interrupt_edge_latch, :gd]
  port :clk => [:an_ac_perf_interrupt_edge_latch, :clk]
  port :rst => [:an_ac_perf_interrupt_edge_latch, :rst]
  port :an_ac_perf_interrupt_edge_latch_act => [:an_ac_perf_interrupt_edge_latch, :act]
  port :func_sl_force => [:an_ac_perf_interrupt_edge_latch, :force_t]
  port :func_sl_thold_0_b => [:an_ac_perf_interrupt_edge_latch, :thold_b]
  port :d_mode_dc => [:an_ac_perf_interrupt_edge_latch, :d_mode]
  port :sg_0 => [:an_ac_perf_interrupt_edge_latch, :sg]
  port :delay_lclkr_dc => [:an_ac_perf_interrupt_edge_latch, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_perf_interrupt_edge_latch, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_perf_interrupt_edge_latch, :mpw2_b]
  port :an_ac_perf_interrupt_edge_latch_scin => [:an_ac_perf_interrupt_edge_latch, :scin]
  port :an_ac_perf_interrupt_edge => [:an_ac_perf_interrupt_edge_latch, :din]
  port [:an_ac_perf_interrupt_edge_latch, :scout] => :an_ac_perf_interrupt_edge_latch_scout
  port [:an_ac_perf_interrupt_edge_latch, :dout] => :an_ac_perf_interrupt_edge_q

  instance :spare_0_lcb, TriLcbnd
  port :vdd => [:spare_0_lcb, :vd]
  port :gnd => [:spare_0_lcb, :gd]
  port :spare_0_lcb_act => [:spare_0_lcb, :act]
  port :delay_lclkr_dc => [:spare_0_lcb, :delay_lclkr]
  port :mpw1_dc_b => [:spare_0_lcb, :mpw1_b]
  port :mpw2_dc_b => [:spare_0_lcb, :mpw2_b]
  port :clk => [:spare_0_lcb, :clk]
  port :rst => [:spare_0_lcb, :rst]
  port :func_sl_force => [:spare_0_lcb, :force_t]
  port :sg_0 => [:spare_0_lcb, :sg]
  port :func_sl_thold_0_b => [:spare_0_lcb, :thold_b]
  port [:spare_0_lcb, :d1clk] => :spare_0_d1clk
  port [:spare_0_lcb, :d2clk] => :spare_0_d2clk
  port [:spare_0_lcb, :lclk] => :spare_0_lclk

  instance :spare_0_latch, TriInvNlats
  port :vdd => [:spare_0_latch, :vd]
  port :gnd => [:spare_0_latch, :gd]
  port :clk => [:spare_0_latch, :clk]
  port :rst => [:spare_0_latch, :rst]
  port :spare_0_d1clk => [:spare_0_latch, :d1clk]
  port :spare_0_d2clk => [:spare_0_latch, :d2clk]
  port :spare_0_latch_scanin => [:spare_0_latch, :scanin]
  port [:spare_0_latch, :scanout] => :spare_0_latch_scanout
  port :spare_0_d => [:spare_0_latch, :d]
  port [:spare_0_latch, :qb] => :spare_0_q

  behavior do
    tidn <= lit(0, width: 64)
    exx_act_d <= cat(cspr_tspr_rf1_act, exx_act_1_1)
    iu_int_act <= ((iu_xu_act | iu_xu_act_q) | cspr_xucr0_clkg_ctl)
    ex1_opcode_is_19 <= (cspr_tspr_ex1_instr[31..26] == lit(19, width: 6))
    ex1_opcode_is_31 <= (cspr_tspr_ex1_instr[31..26] == lit(31, width: 6))
    ex1_is_mfspr <= (ex1_opcode_is_31 & (cspr_tspr_ex1_instr[10..1] == lit(0x153, width: 10)))
    ex1_is_mtspr <= (ex1_opcode_is_31 & (cspr_tspr_ex1_instr[10..1] == lit(0x1d3, width: 10)))
    ex1_is_mfmsr <= (ex1_opcode_is_31 & (cspr_tspr_ex1_instr[10..1] == lit(83, width: 10)))
    ex1_is_mtmsr <= (ex1_opcode_is_31 & (cspr_tspr_ex1_instr[10..1] == lit(146, width: 10)))
    ex1_is_wrtee <= (ex1_opcode_is_31 & (cspr_tspr_ex1_instr[10..1] == lit(131, width: 10)))
    ex1_is_wrteei <= (ex1_opcode_is_31 & (cspr_tspr_ex1_instr[10..1] == lit(163, width: 10)))
    ex1_is_dnh <= (ex1_opcode_is_19 & (cspr_tspr_ex1_instr[10..1] == lit(198, width: 10)))
    ex2_instr_d <= mux(((((ex1_is_mfspr | ex1_is_mtspr) | ex1_is_wrteei) | ex1_is_dnh) == lit(1, width: 1)), cspr_tspr_ex1_instr[25..11], lit(0, width: 15))
    ex2_instr <= ex2_instr_q[9..0]
    ex2_is_mfmsr <= ex2_is_mfmsr_q
    ex3_is_mtspr <= ex3_is_mtspr_q
    ex3_instr <= ex3_instr_q[9..0]
    ex3_is_mtmsr <= ex3_is_mtmsr_q
    ex3_spr_wd <= ex3_spr_wd_q
    iu_any_int <= (((iu_int_q | iu_cint_q) | iu_mcint_q) | iu_gint_q)
    iu_any_hint <= ((iu_int_q | iu_cint_q) | iu_mcint_q)
    ex3_wrteei <= (ex3_spr_we & ex3_wrteei_q)
    ex3_wrtee <= (ex3_spr_we & ex3_wrtee_q)
    ex3_dnh <= ((ex3_spr_we & ex3_dnh_q) & cspr_ccr4_en_dnh)
    xu_pc_stop_dnh_instr <= ex3_dnh_val_q
    ex3_tid_rpwr_d <= cspr_tspr_ex2_tid.replicate(8)
    tb_tap_edge <= (cspr_tspr_timebase_taps & (~timebase_taps_q))
    iu_nia_act <= ((iu_int_act | ex1_is_mfspr) | an_ac_perf_interrupt_edge)
    ex2_iar_p4 <= (cat(iu_nia_q[61..20], ex2_ifar) + lit(1, width: 62)).resize(62)
    ex2_iar <= mux((ram_active_q == lit(1, width: 1)), iu_nia_q, cat((ex2_iar_p4[61..30] & spr_msr_cm.replicate(32)), ex2_iar_p4[29..0]))
    ccr3_act <= ex3_ccr3_we
    ccr3_d <= ex3_ccr3_di
    csrr0_act <= (ex3_csrr0_we | iu_cint_q)
    csrr0_d <= mux((iu_cint_q == lit(1, width: 1)), iu_nia_q, ex3_csrr0_di)
    csrr1_act <= (ex3_csrr1_we | iu_cint_q)
    ex3_csrr1_d <= ex3_csrr1_di
    csrr1_d <= mux((iu_cint_q == lit(1, width: 1)), msr_q, ex3_csrr1_d)
    dbcr0_act <= ex3_dbcr0_we
    dbcr0_d <= ex3_dbcr0_di
    dbcr1_act <= ex3_dbcr1_we
    dbcr1_d <= ex3_dbcr1_di
    reset_complete_act <= reduce_or(reset_complete)
    dbsr_mrr_act <= ((reset_complete_act | ex3_dbsr_we) | ex3_dbsrwr_we)
    _dbsr_mrr_d_1 = mux((ex3_dbsrwr_we == lit(1, width: 1)), ex3_spr_wd[29..28], (dbsr_mrr_q & (~ex3_spr_wd[29..28])))
    dbsr_mrr_d <= mux((reset_complete_act == lit(1, width: 1)), reset_complete, _dbsr_mrr_d_1)
    dbsr_act <= (((ex3_dbsr_we | ex3_dbsrwr_we) | iu_dbsr_update_q) | iu_dbsr_ude_q)
    set_dbsr_ide <= (((iu_dbsr_q[18] | reduce_or(iu_dbsr_q[15..0])) & (~msr_q[3])) | iu_dbsr_ide_q)
    set_dbsr <= cat(set_dbsr_ide, (iu_dbsr_q[18] | iu_dbsr_ude_q), iu_dbsr_q[17..0])
    dbsr_d <= (dbsr_di | (set_dbsr & (iu_dbsr_update_q | iu_dbsr_ude_q).replicate(20)))
    dbsr_di <= mux((ex3_dbsrwr_we == lit(1, width: 1)), ex3_dbsr_di, mux((ex3_dbsr_we == lit(1, width: 1)), (dbsr_q & (~ex3_dbsr_di)), dbsr_q))
    dear_act <= (ex3_dear_we | (iu_dear_update_q & (~iu_gint_q)))
    dear_di <= mux((iu_dear_update_q == lit(1, width: 1)), iu_dear_q, ex3_dear_di)
    dear_d <= dear_di
    dvc1_act <= lit(0, width: 1)
    dvc1_d <= ex3_spr_wd
    dvc2_act <= lit(0, width: 1)
    dvc2_d <= ex3_spr_wd
    gdear_act <= (ex3_gdear_we | (iu_dear_update_q & iu_gint_q))
    gdear_d <= dear_di
    dec_running <= (((timer_update & (~((~spr_tcr_are) & ex3_dec_zero))) & (~cspr_tspr_dec_dbg_dis)) & (~dbcr0_freeze_timers))
    dec_act <= (ex3_dec_we | dec_running)
    _dec_d_2 = mux(((ex3_set_tsr_dis & spr_tcr_are) == lit(1, width: 1)), decar_q, (dec_q - lit(1, width: 32)))
    dec_d <= mux((ex3_dec_we == lit(1, width: 1)), ex3_dec_di, _dec_d_2)
    gdec_running <= (((timer_update & (~((~spr_gtcr_are) & ex3_gdec_zero))) & (~cspr_tspr_dec_dbg_dis)) & (~dbcr0_freeze_timers))
    gdec_act <= (ex3_gdec_we | gdec_running)
    _gdec_d_3 = mux(((ex3_set_gtsr_dis & spr_gtcr_are) == lit(1, width: 1)), gdecar_q, (gdec_q - lit(1, width: 32)))
    gdec_d <= mux((ex3_gdec_we == lit(1, width: 1)), ex3_gdec_di, _gdec_d_3)
    udec_running <= (((timer_update & (~ex3_udec_zero)) & (~cspr_tspr_dec_dbg_dis)) & (~dbcr0_freeze_timers))
    udec_act <= (ex3_udec_we | udec_running)
    udec_d <= mux((ex3_udec_we == lit(1, width: 1)), ex3_udec_di, (udec_q - lit(1, width: 32)))
    decar_act <= ex3_decar_we
    decar_d <= ex3_decar_di
    gdecar_act <= ex3_gdecar_we
    gdecar_d <= ex3_gdecar_di
    dnhdr_act <= (ex3_dnhdr_we | ex3_dnh)
    dnhdr_d <= mux((ex3_dnh_q == lit(1, width: 1)), ex3_instr_q, ex3_dnhdr_di)
    epcr_act <= ex3_epcr_we
    epcr_d <= ex3_epcr_di
    esr_act <= (ex3_esr_we | (iu_esr_update_q & iu_int_q))
    esr_d <= mux((iu_esr_update_q == lit(1, width: 1)), iu_esr_q, mux((ex3_esr_we == lit(1, width: 1)), ex3_esr_di, esr_q))
    gesr_act <= (ex3_gesr_we | (iu_esr_update_q & iu_gint_q))
    gesr_d <= mux((iu_esr_update_q == lit(1, width: 1)), iu_esr_q, mux((ex3_gesr_we == lit(1, width: 1)), ex3_gesr_di, gesr_q))
    gpir_act <= ex3_gpir_we
    gpir_d <= ex3_gpir_di
    iar_act <= ex3_iar_we
    mcsr_act <= (ex3_mcsr_we | iu_mcint_q)
    mcsr_d <= mux((iu_mcint_q == lit(1, width: 1)), iu_mcsr_q, mux((ex3_mcsr_we == lit(1, width: 1)), ex3_mcsr_di, mcsr_q))
    mcsrr0_act <= (ex3_mcsrr0_we | iu_mcint_q)
    mcsrr0_d <= mux((iu_mcint_q == lit(1, width: 1)), iu_nia_q, ex3_mcsrr0_di)
    mcsrr1_act <= (ex3_mcsrr1_we | iu_mcint_q)
    ex3_mcsrr1_d <= ex3_mcsrr1_di
    mcsrr1_d <= mux((iu_mcint_q == lit(1, width: 1)), msr_q, ex3_mcsrr1_d)
    _msr_act_4 = (((((((ex3_wrteei | ex3_wrtee) | iu_any_hint) | iu_gint_q) | iu_rfi_q) | iu_rfgi_q) | iu_rfci_q) | iu_rfmci_q)
    msr_act <= (_msr_act_4 | ex3_msr_we)
    ex3_msr_mux <= case_expr(cat(iu_rfi_q, iu_rfgi_q, iu_rfci_q, iu_rfmci_q, ex3_msr_we), {
      16 => srr1_q,
      8 => iu_rfgi_msr,
      4 => csrr1_q,
      2 => mcsrr1_q,
      1 => ex3_msr_di2
    }, default: msr_q, width: 14)
    msr_d <= (ex3_msr_in & (~ex3_msr_mask))
    msrp_act <= ex3_msrp_we
    msrp_d <= ex3_msrp_di
    an_ac_perf_interrupt_edge <= (an_ac_perf_interrupt_q & (~an_ac_perf_interrupt2_q))
    xu_pc_perfmon_alert <= an_ac_perf_interrupt_edge_q
    siar_act <= (ex3_siar_we | (an_ac_perf_interrupt_edge_q & pc_xu_spr_cesr1_pmae))
    siar_di <= cat(iu_nia_q, spr_msr_gs, spr_msr_pr)
    siar_d <= mux((an_ac_perf_interrupt_edge_q == lit(1, width: 1)), siar_di, ex3_siar_di)
    srr0_act <= (ex3_srr0_we | (iu_int_q & (~iu_force_gsrr_q)))
    srr1_act <= (ex3_srr1_we | (iu_int_q & (~iu_force_gsrr_q)))
    srr0_d <= mux((iu_int_q == lit(1, width: 1)), iu_nia_q, ex3_srr0_di)
    ex3_srr1_d <= ex3_srr1_di
    srr1_d <= mux((iu_int_q == lit(1, width: 1)), msr_q, ex3_srr1_d)
    ex3_gint_nia_sel <= (iu_gint_q | (iu_int_q & iu_force_gsrr_q))
    gsrr0_act <= (ex3_gsrr0_we | ex3_gint_nia_sel)
    gsrr1_act <= (ex3_gsrr1_we | ex3_gint_nia_sel)
    gsrr0_d <= mux((ex3_gint_nia_sel == lit(1, width: 1)), iu_nia_q, ex3_gsrr0_di)
    ex3_gsrr1_d <= ex3_gsrr1_di
    gsrr1_d <= mux((ex3_gint_nia_sel == lit(1, width: 1)), msr_q, ex3_gsrr1_d)
    tcr_act <= ex3_tcr_we
    tcr_d <= ex3_tcr_di
    gtcr_act <= ex3_gtcr_we
    gtcr_d <= ex3_gtcr_di
    tsr_wrs_act <= ((reset_wd_complete & reset_complete_act) | ex3_tsr_we)
    tsr_wrs_d <= mux(((reset_wd_complete & reset_complete_act) == lit(1, width: 1)), reset_complete, (tsr_wrs_q & (~ex3_spr_wd[29..28])))
    tsr_act <= lit(1, width: 1)
    tsr_d <= (ex3_set_tsr | (tsr_q & (~(ex3_tsr_di & ex3_tsr_we.replicate(5)))))
    gtsr_act <= lit(1, width: 1)
    gtsr_di <= (gtsr_q & (~(ex3_gtsr_di & ex3_gtsr_we.replicate(4))))
    gtsr_d <= (ex3_set_gtsr | mux((ex3_gtsrwr_we == lit(1, width: 1)), ex3_gtsr_di, gtsr_di))
    xucr1_act <= ex3_xucr1_we
    xucr1_d <= ex3_xucr1_di
    lltbtap <= case_expr(spr_xucr1_ll_tb_sel, {
      0 => tb_tap_edge[1],
      1 => tb_tap_edge[4],
      2 => tb_tap_edge[5],
      3 => tb_tap_edge[6],
      4 => tb_tap_edge[2],
      5 => tb_tap_edge[7],
      6 => tb_tap_edge[3]
    }, default: tb_tap_edge[8], width: 1)
    hang_pulse_d <= cat(an_ac_hang_pulse, hang_pulse_q[3..1])
    hang_pulse <= (hang_pulse_q[1] & (~hang_pulse_q[0]))
    lltap_d <= mux((spr_xucr1_ll_sel == lit(1, width: 1)), hang_pulse, lltbtap)
    llpulse <= ((((~llcnt_q[1]) & cspr_tspr_llen) & spr_xucr1_ll_en) & lltap_q)
    llreset <= ((iu_xu_instr_cpl & (~((inj_llbust_attempt_q & (~llcnt_q[1])) | inj_llbust_failed_q))) | (~cspr_tspr_llen))
    llcnt_d <= case_expr(cat(llpulse, llreset), {
      1 => lit(0, width: 2),
      3 => lit(0, width: 2),
      2 => (llcnt_q + lit(1, width: 2)).resize(2)
    }, default: llcnt_q, width: 2)
    tspr_cspr_lldet <= (llcnt_q[1] & spr_xucr1_ll_en)
    tspr_cspr_llpulse <= llpulse
    raise_iss_pri_d <= (((~spr_msr_ee) & spr_ccr3_en_eepri) | ((llcnt_q[1] & cspr_tspr_llpri) & spr_xucr1_ll_en))
    xu_iu_raise_iss_pri <= raise_iss_pri_2_q
    err_llbust_attempt_d <= (llstate_1_1 & (~llstate_0_0))
    err_llbust_failed_d <= ((((llstate_1_1 & cspr_tspr_llen) & spr_xucr1_ll_en) & lltap_q) & cspr_tspr_llpri)
    ex3_dec_upper_zero <= (~reduce_or(dec_q[31..1]))
    ex3_set_tsr_dis <= ((dec_running & ex3_dec_upper_zero) & dec_q[0])
    ex3_dec_zero <= (ex3_dec_upper_zero & (~dec_q[0]))
    ex3_gdec_upper_zero <= (~reduce_or(gdec_q[31..1]))
    ex3_set_gtsr_dis <= ((gdec_running & ex3_gdec_upper_zero) & gdec_q[0])
    ex3_gdec_zero <= (ex3_gdec_upper_zero & (~gdec_q[0]))
    ex3_udec_upper_zero <= (~reduce_or(udec_q[31..1]))
    ex3_set_tsr_udis <= ((udec_running & ex3_udec_upper_zero) & udec_q[0])
    ex3_udec_zero <= (ex3_udec_upper_zero & (~udec_q[0]))
    fit_tb_tap_d <= case_expr(spr_tcr_fp, {
      0 => tb_tap_edge[4],
      1 => tb_tap_edge[5],
      2 => tb_tap_edge[6]
    }, default: tb_tap_edge[7], width: 1)
    ex3_set_tsr_fis <= fit_tb_tap_q
    gfit_tb_tap_d <= case_expr(spr_gtcr_fp, {
      0 => tb_tap_edge[4],
      1 => tb_tap_edge[5],
      2 => tb_tap_edge[6]
    }, default: tb_tap_edge[7], width: 1)
    ex3_set_gtsr_fis <= gfit_tb_tap_q
    wdog_tb_tap_d <= case_expr(spr_tcr_wp, {
      0 => tb_tap_edge[6],
      1 => tb_tap_edge[7],
      2 => tb_tap_edge[0]
    }, default: tb_tap_edge[9], width: 1)
    wdog_pulse <= (wdog_tb_tap_q | pc_xu_inj_wdt_reset_q)
    gwdog_tb_tap_d <= case_expr(spr_gtcr_wp, {
      0 => tb_tap_edge[6],
      1 => tb_tap_edge[7],
      2 => tb_tap_edge[0]
    }, default: tb_tap_edge[9], width: 1)
    gwdog_pulse <= (gwdog_tb_tap_q | pc_xu_inj_wdt_reset_q)
    ex3_set_tsr_enw <= (wdog_pulse & (~spr_tsr_enw))
    ex3_set_tsr_wis <= ((wdog_pulse & spr_tsr_enw) & (~spr_tsr_wis))
    ex3_set_tsr <= cat(ex3_set_tsr_enw, ex3_set_tsr_wis, ex3_set_tsr_dis, ex3_set_tsr_fis, ex3_set_tsr_udis)
    ex3_set_gtsr_enw <= (gwdog_pulse & (~spr_gtsr_enw))
    ex3_set_gtsr_wis <= ((gwdog_pulse & spr_gtsr_enw) & (~spr_gtsr_wis))
    ex3_set_gtsr <= cat(ex3_set_gtsr_enw, ex3_set_gtsr_wis, ex3_set_gtsr_dis, ex3_set_gtsr_fis)
    _reset_complete_5 = mux((reset_2_complete == lit(1, width: 1)), lit(2, width: 2), mux((reset_1_complete == lit(1, width: 1)), lit(1, width: 2), lit(0, width: 2)))
    reset_complete <= mux((reset_3_complete == lit(1, width: 1)), lit(3, width: 2), _reset_complete_5)
    wdog_reset_1 <= ((spr_tsr_enw & spr_tsr_wis) & (spr_tcr_wrc == lit(1, width: 2)))
    wdog_reset_2 <= ((spr_tsr_enw & spr_tsr_wis) & (spr_tcr_wrc == lit(2, width: 2)))
    wdog_reset_3 <= ((spr_tsr_enw & spr_tsr_wis) & (spr_tcr_wrc == lit(3, width: 2)))
    reset_wd_request <= ((spr_tsr_enw & spr_tsr_wis) & (~(spr_tcr_wrc == lit(0, width: 2))))
    reset_1_request <= (wdog_reset_1 | (spr_dbcr0_rst == lit(1, width: 2)))
    reset_2_request <= (wdog_reset_2 | (spr_dbcr0_rst == lit(2, width: 2)))
    reset_3_request <= (wdog_reset_3 | (spr_dbcr0_rst == lit(3, width: 2)))
    err_wdt_reset_d <= ((spr_tsr_enw & spr_tsr_wis) & reduce_or(spr_tcr_wrc))
    dbcr0_freeze_timers <= (spr_dbcr0_ft & (spr_dbsr_ide | dbsr_event))
    tspr_cspr_freeze_timers <= dbcr0_freeze_timers
    iac1_en_d <= ((spr_dbcr0_iac1 & iac_us_en_3_3) & iac_er_en_3_3)
    iac2_en_d <= ((spr_dbcr0_iac2 & iac_us_en_2_2) & iac_er_en_2_2)
    iac3_en_d <= ((spr_dbcr0_iac3 & iac_us_en_1_1) & iac_er_en_1_1)
    iac4_en_d <= ((spr_dbcr0_iac4 & iac_us_en_0_0) & iac_er_en_0_0)
    xu_iu_iac1_en <= iac1_en_q
    xu_iu_iac2_en <= iac2_en_q
    xu_iu_iac3_en <= iac3_en_q
    xu_iu_iac4_en <= iac4_en_q
    xu_iu_crit_interrupt <= (cspr_tspr_sleep_mask & crit_interrupt_q)
    xu_iu_gwdog_interrupt <= (cspr_tspr_sleep_mask & gwdog_interrupt_q)
    xu_iu_wdog_interrupt <= (cspr_tspr_sleep_mask & wdog_interrupt_q)
    xu_iu_gdec_interrupt <= (cspr_tspr_sleep_mask & gdec_interrupt_q)
    xu_iu_dec_interrupt <= (cspr_tspr_sleep_mask & dec_interrupt_q)
    xu_iu_udec_interrupt <= (cspr_tspr_sleep_mask & udec_interrupt_q)
    xu_iu_perf_interrupt <= (cspr_tspr_sleep_mask & perf_interrupt_q)
    xu_iu_fit_interrupt <= (cspr_tspr_sleep_mask & fit_interrupt_q)
    xu_iu_gfit_interrupt <= (cspr_tspr_sleep_mask & gfit_interrupt_q)
    xu_iu_ext_interrupt <= (cspr_tspr_sleep_mask & ext_interrupt_q)
    xu_iu_external_mchk <= (cspr_tspr_sleep_mask & mchk_interrupt_q)
    mchk_interrupt <= ((cspr_tspr_crit_mask & an_ac_external_mchk_q) & (spr_msr_gs | spr_msr_me))
    crit_interrupt <= ((cspr_tspr_crit_mask & an_ac_crit_interrupt_q) & (spr_msr_gs | spr_msr_ce))
    wdog_interrupt <= (((cspr_tspr_wdog_mask & spr_tsr_wis) & (spr_msr_gs | spr_msr_ce)) & spr_tcr_wie)
    dec_interrupt <= (((cspr_tspr_dec_mask & spr_tsr_dis) & (spr_msr_gs | spr_msr_ee)) & spr_tcr_die)
    udec_interrupt <= (((cspr_tspr_udec_mask & spr_tsr_udis) & (spr_msr_gs | spr_msr_ee)) & spr_tcr_udie)
    perf_interrupt <= ((cspr_tspr_perf_mask & an_ac_perf_interrupt_q) & (spr_msr_gs | spr_msr_ee))
    fit_interrupt <= (((cspr_tspr_fit_mask & spr_tsr_fis) & (spr_msr_gs | spr_msr_ee)) & spr_tcr_fie)
    _ext_interrupt_6 = (((spr_epcr_extgs & spr_msr_gs) & spr_msr_ee) | ((~spr_epcr_extgs) & (spr_msr_gs | spr_msr_ee)))
    ext_interrupt <= ((cspr_tspr_ext_mask & an_ac_ext_interrupt_q) & _ext_interrupt_6)
    gwdog_interrupt <= (((cspr_tspr_wdog_mask & spr_gtsr_wis) & (spr_msr_gs & spr_msr_ce)) & spr_gtcr_wie)
    gdec_interrupt <= (((cspr_tspr_dec_mask & spr_gtsr_dis) & (spr_msr_gs & spr_msr_ee)) & spr_gtcr_die)
    gfit_interrupt <= (((cspr_tspr_fit_mask & spr_gtsr_fis) & (spr_msr_gs & spr_msr_ee)) & spr_gtcr_fie)
    _tspr_cspr_pm_wake_up_7 = ((((mchk_interrupt_q | crit_interrupt_q) | wdog_interrupt_q) | dec_interrupt_q) | udec_interrupt_q)
    _tspr_cspr_pm_wake_up_8 = ((((_tspr_cspr_pm_wake_up_7 | perf_interrupt_q) | fit_interrupt_q) | ext_interrupt_q) | gwdog_interrupt_q)
    tspr_cspr_pm_wake_up <= ((_tspr_cspr_pm_wake_up_8 | gdec_interrupt_q) | gfit_interrupt_q)
    tspr_cspr_async_int <= cat(an_ac_ext_interrupt_q, an_ac_crit_interrupt_q, an_ac_perf_interrupt_q)
    tspr_cspr_gpir_match <= (cspr_tspr_dbell_pirtag == gpir_q[13..0])
    mux_msr_pr <= mux((cspr_tspr_msrovride_en == lit(1, width: 1)), msrovride_pr_q, spr_msr_pr)
    mux_msr_gs <= mux((cspr_tspr_msrovride_en == lit(1, width: 1)), msrovride_gs_q, spr_msr_gs)
    mux_msr_de <= mux((cspr_tspr_msrovride_en == lit(1, width: 1)), msrovride_de_q, spr_msr_de)
    mux_msr_gs_d <= mux_msr_gs.replicate(3)
    mux_msr_pr_d <= mux_msr_pr.replicate(1)
    udec_en <= (ram_active_q | spr_tcr_ud)
    int_rest_act <= (((iu_rfi_q | iu_rfgi_q) | iu_rfci_q) | iu_rfmci_q)
    tspr_epcr_icm <= spr_epcr_icm
    tspr_epcr_gicm <= spr_epcr_gicm
    tspr_msr_de <= mux_msr_de
    tspr_msr_cm <= spr_msr_cm
    tspr_msr_is <= spr_msr_is
    tspr_msr_gs <= mux_msr_gs_q[0]
    tspr_msr_pr <= mux_msr_pr_q
    tspr_msr_ee <= spr_msr_ee
    tspr_msr_ce <= spr_msr_ce
    tspr_msr_me <= spr_msr_me
    tspr_msr_fe0 <= spr_msr_fe0
    tspr_msr_fe1 <= spr_msr_fe1
    tspr_fp_precise <= (spr_msr_fe0 | spr_msr_fe1)
    tspr_epcr_extgs <= spr_epcr_extgs
    dbsr_event <= reduce_or(dbsr_q[18..0])
    xu_iu_dbsr_ide <= ((((spr_dbsr_ide & dbsr_event) & spr_msr_de) & dbcr0_q[20]) & (~((epcr_q[4] & (~spr_msr_gs)) & (~spr_msr_pr))))
    single_instr_mode_d <= (((spr_ccr3_si | spr_msr_fe0) | spr_msr_fe1) | instr_trace_mode)
    xu_iu_single_instr_mode <= single_instr_mode_2_q
    machine_check_d <= reduce_or(mcsr_q)
    ac_tc_machine_check <= machine_check_q
    tspr_cspr_ex2_np1_flush <= (ex2_is_mtspr_q & (ex2_dbcr0_wdec | ex2_epcr_wdec))
    tspr_debug <= lit(0, width: 12)
    ex2_srr0_re2 <= iu_rfi_q
    ex2_gsrr0_re2 <= iu_rfgi_q
    ex2_csrr0_re2 <= iu_rfci_q
    ex2_mcsrr0_re2 <= iu_rfmci_q
    _ex3_tspr_rt_d_9 = ((cat(tidn[63..32], tidn[31..2], ccr3_q[1], ccr3_q[0]) & ex2_ccr3_re.replicate(64)) | (cat(csrr0_q, tidn[1..0]) & (ex2_csrr0_re | ex2_csrr0_re2).replicate(64)))
    _ex3_tspr_rt_d_10 = cat(
      tidn[63..32], csrr1_q[13], tidn[30..29], csrr1_q[12], tidn[27], csrr1_q[11], csrr1_q[10],
      tidn[24..18], csrr1_q[9], tidn[16], csrr1_q[8], csrr1_q[7], csrr1_q[6], csrr1_q[5], csrr1_q[4],
      tidn[10], csrr1_q[3], csrr1_q[2], tidn[7..6], csrr1_q[1], csrr1_q[0], tidn[3..0]
    )
    _ex3_tspr_rt_d_11 = cat(
      tidn[63..32], spr_dbcr0_edm, dbcr0_q[20], dbcr0_q[19..18], dbcr0_q[17], dbcr0_q[16],
      dbcr0_q[15], dbcr0_q[14], dbcr0_q[13], dbcr0_q[12], dbcr0_q[11], dbcr0_q[10], dbcr0_q[9..8],
      dbcr0_q[7..6], dbcr0_q[5], tidn[14..5], dbcr0_q[4..3], dbcr0_q[2..1], dbcr0_q[0]
    )
    _ex3_tspr_rt_d_12 = ((_ex3_tspr_rt_d_9 | (_ex3_tspr_rt_d_10 & ex2_csrr1_re.replicate(64))) | (_ex3_tspr_rt_d_11 & ex2_dbcr0_re.replicate(64)))
    _ex3_tspr_rt_d_13 = cat(
      tidn[63..32], dbcr1_q[17..16], dbcr1_q[15..14], dbcr1_q[13..12], dbcr1_q[11..10], tidn[23],
      dbcr1_q[9], tidn[21..16], dbcr1_q[8..7], dbcr1_q[6..5], dbcr1_q[4..3], dbcr1_q[2..1], tidn[7],
      dbcr1_q[0], tidn[5..0]
    )
    _ex3_tspr_rt_d_14 = cat(
      tidn[63..32], dbsr_q[19], dbsr_q[18], dbsr_mrr_q, dbsr_q[17], dbsr_q[16], dbsr_q[15],
      dbsr_q[14], dbsr_q[13], dbsr_q[12], dbsr_q[11], dbsr_q[10], dbsr_q[9], dbsr_q[8], dbsr_q[7],
      dbsr_q[6], dbsr_q[5], tidn[14..5], dbsr_q[4], dbsr_q[3], dbsr_q[2], dbsr_q[1], dbsr_q[0]
    )
    _ex3_tspr_rt_d_15 = ((_ex3_tspr_rt_d_12 | (_ex3_tspr_rt_d_13 & ex2_dbcr1_re.replicate(64))) | (_ex3_tspr_rt_d_14 & ex2_dbsr_re.replicate(64)))
    _ex3_tspr_rt_d_16 = ((_ex3_tspr_rt_d_15 | (dear_q & ex2_dear_re.replicate(64))) | (cat(tidn[63..32], dec_q) & ex2_dec_re.replicate(64)))
    _ex3_tspr_rt_d_17 = (cat(tidn[63..32], tidn[31..16], dnhdr_q[14..10], tidn[10], dnhdr_q[9..0]) & ex2_dnhdr_re.replicate(64))
    _ex3_tspr_rt_d_18 = ((_ex3_tspr_rt_d_16 | (cat(tidn[63..32], decar_q) & ex2_decar_re.replicate(64))) | _ex3_tspr_rt_d_17)
    _ex3_tspr_rt_d_19 = cat(
      tidn[63..32], epcr_q[9], epcr_q[8], epcr_q[7], epcr_q[6], epcr_q[5], epcr_q[4], epcr_q[3],
      epcr_q[2], epcr_q[1], epcr_q[0], tidn[21..0]
    )
    _ex3_tspr_rt_d_20 = cat(
      tidn[63..32], tidn[31..28], esr_q[16], esr_q[15], esr_q[14], esr_q[13], esr_q[12], tidn[22],
      esr_q[11], esr_q[10], esr_q[9], esr_q[8], esr_q[7], esr_q[6], tidn[15], esr_q[5], tidn[13..11],
      esr_q[4], esr_q[3], esr_q[2], esr_q[1], esr_q[0], tidn[5..0]
    )
    _ex3_tspr_rt_d_21 = ((_ex3_tspr_rt_d_18 | (_ex3_tspr_rt_d_19 & ex2_epcr_re.replicate(64))) | (_ex3_tspr_rt_d_20 & ex2_esr_re.replicate(64)))
    _ex3_tspr_rt_d_22 = ((_ex3_tspr_rt_d_21 | (gdear_q & ex2_gdear_re.replicate(64))) | (cat(tidn[63..32], gdec_q) & ex2_gdec_re.replicate(64)))
    _ex3_tspr_rt_d_23 = cat(
      tidn[63..32], tidn[31..28], gesr_q[16], gesr_q[15], gesr_q[14], gesr_q[13], gesr_q[12],
      tidn[22], gesr_q[11], gesr_q[10], gesr_q[9], gesr_q[8], gesr_q[7], gesr_q[6], tidn[15],
      gesr_q[5], tidn[13..11], gesr_q[4], gesr_q[3], gesr_q[2], gesr_q[1], gesr_q[0], tidn[5..0]
    )
    _ex3_tspr_rt_d_24 = ((_ex3_tspr_rt_d_22 | (cat(tidn[63..32], gdecar_q) & ex2_gdecar_re.replicate(64))) | (_ex3_tspr_rt_d_23 & ex2_gesr_re.replicate(64)))
    _ex3_tspr_rt_d_25 = (_ex3_tspr_rt_d_24 | (cat(tidn[63..32], gpir_q[31..14], gpir_q[13..0]) & ex2_gpir_re.replicate(64)))
    _ex3_tspr_rt_d_26 = cat(
      tidn[63..32], gsrr1_q[13], tidn[30..29], gsrr1_q[12], tidn[27], gsrr1_q[11], gsrr1_q[10],
      tidn[24..18], gsrr1_q[9], tidn[16], gsrr1_q[8], gsrr1_q[7], gsrr1_q[6], gsrr1_q[5], gsrr1_q[4],
      tidn[10], gsrr1_q[3], gsrr1_q[2], tidn[7..6], gsrr1_q[1], gsrr1_q[0], tidn[3..0]
    )
    _ex3_tspr_rt_d_27 = ((_ex3_tspr_rt_d_25 | (cat(gsrr0_q, tidn[1..0]) & (ex2_gsrr0_re | ex2_gsrr0_re2).replicate(64))) | (_ex3_tspr_rt_d_26 & ex2_gsrr1_re.replicate(64)))
    _ex3_tspr_rt_d_28 = cat(
      tidn[63..32], gtcr_q[9..8], gtcr_q[7..6], gtcr_q[5], gtcr_q[4], gtcr_q[3..2], gtcr_q[1],
      gtcr_q[0], tidn[21..0]
    )
    _ex3_tspr_rt_d_29 = (cat(tidn[63..32], gtsr_q[3], gtsr_q[2], tsr_wrs_q, gtsr_q[1], gtsr_q[0], tidn[25..0]) & ex2_gtsr_re.replicate(64))
    _ex3_tspr_rt_d_30 = (((_ex3_tspr_rt_d_27 | (_ex3_tspr_rt_d_28 & ex2_gtcr_re.replicate(64))) | _ex3_tspr_rt_d_29) | (cat(ex2_iar, tidn[1..0]) & ex2_iar_re.replicate(64)))
    _ex3_tspr_rt_d_31 = cat(
      tidn[63..32], tidn[31..16], mcsr_q[14], mcsr_q[13], mcsr_q[12], mcsr_q[11], mcsr_q[10],
      mcsr_q[9], mcsr_q[8], mcsr_q[7], mcsr_q[6], mcsr_q[5], mcsr_q[4], mcsr_q[3], mcsr_q[2],
      mcsr_q[1], mcsr_q[0], tidn[0]
    )
    _ex3_tspr_rt_d_32 = ((_ex3_tspr_rt_d_30 | (_ex3_tspr_rt_d_31 & ex2_mcsr_re.replicate(64))) | (cat(mcsrr0_q, tidn[1..0]) & (ex2_mcsrr0_re | ex2_mcsrr0_re2).replicate(64)))
    _ex3_tspr_rt_d_33 = cat(
      tidn[63..32], mcsrr1_q[13], tidn[30..29], mcsrr1_q[12], tidn[27], mcsrr1_q[11], mcsrr1_q[10],
      tidn[24..18], mcsrr1_q[9], tidn[16], mcsrr1_q[8], mcsrr1_q[7], mcsrr1_q[6], mcsrr1_q[5],
      mcsrr1_q[4], tidn[10], mcsrr1_q[3], mcsrr1_q[2], tidn[7..6], mcsrr1_q[1], mcsrr1_q[0],
      tidn[3..0]
    )
    _ex3_tspr_rt_d_34 = cat(
      tidn[63..32], msr_q[13], tidn[30..29], msr_q[12], tidn[27], msr_q[11], msr_q[10], tidn[24..18],
      msr_q[9], tidn[16], msr_q[8], msr_q[7], msr_q[6], msr_q[5], msr_q[4], tidn[10], msr_q[3],
      msr_q[2], tidn[7..6], msr_q[1], msr_q[0], tidn[3..0]
    )
    _ex3_tspr_rt_d_35 = ((_ex3_tspr_rt_d_32 | (_ex3_tspr_rt_d_33 & ex2_mcsrr1_re.replicate(64))) | (_ex3_tspr_rt_d_34 & ex2_is_mfmsr.replicate(64)))
    _ex3_tspr_rt_d_36 = (cat(tidn[63..32], tidn[31..27], msrp_q[1], tidn[25..10], msrp_q[0], tidn[8..0]) & ex2_msrp_re.replicate(64))
    _ex3_tspr_rt_d_37 = ((_ex3_tspr_rt_d_35 | _ex3_tspr_rt_d_36) | (cat(siar_q[63..2], siar_q[1], siar_q[0]) & ex2_siar_re.replicate(64)))
    _ex3_tspr_rt_d_38 = cat(
      tidn[63..32], srr1_q[13], tidn[30..29], srr1_q[12], tidn[27], srr1_q[11], srr1_q[10],
      tidn[24..18], srr1_q[9], tidn[16], srr1_q[8], srr1_q[7], srr1_q[6], srr1_q[5], srr1_q[4],
      tidn[10], srr1_q[3], srr1_q[2], tidn[7..6], srr1_q[1], srr1_q[0], tidn[3..0]
    )
    _ex3_tspr_rt_d_39 = ((_ex3_tspr_rt_d_37 | (cat(srr0_q, tidn[1..0]) & (ex2_srr0_re | ex2_srr0_re2).replicate(64))) | (_ex3_tspr_rt_d_38 & ex2_srr1_re.replicate(64)))
    _ex3_tspr_rt_d_40 = cat(
      tidn[63..32], tcr_q[11..10], tcr_q[9..8], tcr_q[7], tcr_q[6], tcr_q[5..4], tcr_q[3], tcr_q[2],
      tcr_q[1], tidn[20..13], tcr_q[0], tidn[11..0]
    )
    _ex3_tspr_rt_d_41 = (cat(tidn[63..32], tsr_q[4], tsr_q[3], tsr_wrs_q, tsr_q[2], tsr_q[1], tsr_q[0], tidn[24..0]) & ex2_tsr_re.replicate(64))
    _ex3_tspr_rt_d_42 = (((_ex3_tspr_rt_d_39 | (_ex3_tspr_rt_d_40 & ex2_tcr_re.replicate(64))) | _ex3_tspr_rt_d_41) | (cat(tidn[63..32], udec_q) & ex2_udec_re.replicate(64)))
    _ex3_tspr_rt_d_43 = (cat(tidn[63..32], tidn[31..7], xucr1_q[4..2], llstate, xucr1_q[1], xucr1_q[0]) & ex2_xucr1_re.replicate(64))
    ex3_tspr_rt_d <= (_ex3_tspr_rt_d_42 | _ex3_tspr_rt_d_43)
    ex2_pir_rdec <= (ex2_instr == lit(0x3c8, width: 10))
    ex2_ccr3_rdec <= (ex2_instr == lit(0x2bf, width: 10))
    ex2_csrr0_rdec <= (ex2_instr == lit(0x341, width: 10))
    ex2_csrr1_rdec <= (ex2_instr == lit(0x361, width: 10))
    ex2_dbcr0_rdec <= (ex2_instr == lit(0x289, width: 10))
    ex2_dbcr1_rdec <= (ex2_instr == lit(0x2a9, width: 10))
    ex2_dbsr_rdec <= (ex2_instr == lit(0x209, width: 10))
    ex2_dear_rdec <= (ex2_instr == lit(0x3a1, width: 10))
    ex2_dec_rdec <= (ex2_instr == lit(0x2c0, width: 10))
    ex2_decar_rdec <= (ex2_instr == lit(0x2c1, width: 10))
    ex2_dnhdr_rdec <= (ex2_instr == lit(0x2fa, width: 10))
    ex2_epcr_rdec <= (ex2_instr == lit(0x269, width: 10))
    ex2_esr_rdec <= (ex2_instr == lit(0x3c1, width: 10))
    ex2_gdear_rdec <= (ex2_instr == lit(0x3ab, width: 10))
    ex2_gdec_rdec <= (ex2_instr == lit(0x2cb, width: 10))
    ex2_gdecar_rdec <= (ex2_instr == lit(0x2a1, width: 10))
    ex2_gesr_rdec <= (ex2_instr == lit(0x3eb, width: 10))
    ex2_gpir_rdec <= (ex2_instr == lit(0x3cb, width: 10))
    ex2_gsrr0_rdec <= (ex2_instr == lit(0x34b, width: 10))
    ex2_gsrr1_rdec <= (ex2_instr == lit(0x36b, width: 10))
    ex2_gtcr_rdec <= (ex2_instr == lit(0x2eb, width: 10))
    ex2_gtsr_rdec <= (ex2_instr == lit(0x30b, width: 10))
    ex2_iar_rdec <= (ex2_instr == lit(0x25b, width: 10))
    ex2_mcsr_rdec <= (ex2_instr == lit(0x391, width: 10))
    ex2_mcsrr0_rdec <= (ex2_instr == lit(0x351, width: 10))
    ex2_mcsrr1_rdec <= (ex2_instr == lit(0x371, width: 10))
    ex2_msrp_rdec <= (ex2_instr == lit(0x2e9, width: 10))
    ex2_siar_rdec <= (ex2_instr == lit(0x398, width: 10))
    ex2_srr0_rdec <= (ex2_instr == lit(0x340, width: 10))
    ex2_srr1_rdec <= (ex2_instr == lit(0x360, width: 10))
    ex2_tcr_rdec <= (ex2_instr == lit(0x28a, width: 10))
    ex2_tsr_rdec <= (ex2_instr == lit(0x20a, width: 10))
    ex2_udec_rdec <= (udec_en & (ex2_instr == lit(209, width: 10)))
    ex2_xucr1_rdec <= (ex2_instr == lit(0x27a, width: 10))
    ex2_ccr3_re <= ex2_ccr3_rdec
    ex2_csrr0_re <= ex2_csrr0_rdec
    ex2_csrr1_re <= ex2_csrr1_rdec
    ex2_dbcr0_re <= ex2_dbcr0_rdec
    ex2_dbcr1_re <= ex2_dbcr1_rdec
    ex2_dbsr_re <= ex2_dbsr_rdec
    ex2_dear_re <= (ex2_dear_rdec & (~mux_msr_gs_q[2]))
    ex2_dec_re <= (ex2_dec_rdec & (~mux_msr_gs_q[2]))
    ex2_decar_re <= (ex2_decar_rdec & (~mux_msr_gs_q[2]))
    ex2_dnhdr_re <= ex2_dnhdr_rdec
    ex2_epcr_re <= ex2_epcr_rdec
    ex2_esr_re <= (ex2_esr_rdec & (~mux_msr_gs_q[2]))
    ex2_gdear_re <= (ex2_gdear_rdec | (ex2_dear_rdec & mux_msr_gs_q[2]))
    ex2_gdec_re <= (ex2_gdec_rdec | (ex2_dec_rdec & mux_msr_gs_q[2]))
    ex2_gdecar_re <= (ex2_gdecar_rdec | (ex2_decar_rdec & mux_msr_gs_q[2]))
    ex2_gesr_re <= (ex2_gesr_rdec | (ex2_esr_rdec & mux_msr_gs_q[2]))
    ex2_gpir_re <= (ex2_gpir_rdec | (ex2_pir_rdec & mux_msr_gs_q[2]))
    ex2_gsrr0_re <= (ex2_gsrr0_rdec | (ex2_srr0_rdec & mux_msr_gs_q[2]))
    ex2_gsrr1_re <= (ex2_gsrr1_rdec | (ex2_srr1_rdec & mux_msr_gs_q[2]))
    ex2_gtcr_re <= (ex2_gtcr_rdec | (ex2_tcr_rdec & mux_msr_gs_q[2]))
    ex2_gtsr_re <= (ex2_gtsr_rdec | (ex2_tsr_rdec & mux_msr_gs_q[2]))
    ex2_iar_re <= ex2_iar_rdec
    ex2_mcsr_re <= ex2_mcsr_rdec
    ex2_mcsrr0_re <= ex2_mcsrr0_rdec
    ex2_mcsrr1_re <= ex2_mcsrr1_rdec
    ex2_msrp_re <= ex2_msrp_rdec
    ex2_siar_re <= ex2_siar_rdec
    ex2_srr0_re <= (ex2_srr0_rdec & (~mux_msr_gs_q[2]))
    ex2_srr1_re <= (ex2_srr1_rdec & (~mux_msr_gs_q[2]))
    ex2_tcr_re <= (ex2_tcr_rdec & (~mux_msr_gs_q[2]))
    ex2_tsr_re <= (ex2_tsr_rdec & (~mux_msr_gs_q[2]))
    ex2_udec_re <= ex2_udec_rdec
    ex2_xucr1_re <= ex2_xucr1_rdec
    ex2_ccr3_wdec <= ex2_ccr3_rdec
    ex2_csrr0_wdec <= ex2_csrr0_rdec
    ex2_csrr1_wdec <= ex2_csrr1_rdec
    ex2_dbcr0_wdec <= ex2_dbcr0_rdec
    ex2_dbcr1_wdec <= ex2_dbcr1_rdec
    ex2_dbsr_wdec <= ex2_dbsr_rdec
    ex2_dbsrwr_wdec <= (ex2_instr == lit(0x249, width: 10))
    ex2_dear_wdec <= ex2_dear_rdec
    ex2_dec_wdec <= ex2_dec_rdec
    ex2_decar_wdec <= ex2_decar_rdec
    ex2_dnhdr_wdec <= ex2_dnhdr_rdec
    ex2_epcr_wdec <= ex2_epcr_rdec
    ex2_esr_wdec <= ex2_esr_rdec
    ex2_gdear_wdec <= ex2_gdear_rdec
    ex2_gdec_wdec <= ex2_gdec_rdec
    ex2_gdecar_wdec <= ex2_gdecar_rdec
    ex2_gesr_wdec <= ex2_gesr_rdec
    ex2_gpir_wdec <= (ex2_instr == lit(0x3cb, width: 10))
    ex2_gsrr0_wdec <= ex2_gsrr0_rdec
    ex2_gsrr1_wdec <= ex2_gsrr1_rdec
    ex2_gtcr_wdec <= ex2_gtcr_rdec
    ex2_gtsr_wdec <= ex2_gtsr_rdec
    ex2_gtsrwr_wdec <= (ex2_instr == lit(0x381, width: 10))
    ex2_iar_wdec <= ex2_iar_rdec
    ex2_mcsr_wdec <= ex2_mcsr_rdec
    ex2_mcsrr0_wdec <= ex2_mcsrr0_rdec
    ex2_mcsrr1_wdec <= ex2_mcsrr1_rdec
    ex2_msrp_wdec <= ex2_msrp_rdec
    ex2_siar_wdec <= ex2_siar_rdec
    ex2_srr0_wdec <= ex2_srr0_rdec
    ex2_srr1_wdec <= ex2_srr1_rdec
    ex2_tcr_wdec <= ex2_tcr_rdec
    ex2_tsr_wdec <= ex2_tsr_rdec
    ex2_udec_wdec <= (udec_en & ex2_udec_rdec)
    ex2_xucr1_wdec <= ex2_xucr1_rdec
    ex2_ccr3_we <= ex2_ccr3_wdec
    ex2_csrr0_we <= ex2_csrr0_wdec
    ex2_csrr1_we <= ex2_csrr1_wdec
    ex2_dbcr0_we <= ex2_dbcr0_wdec
    ex2_dbcr1_we <= ex2_dbcr1_wdec
    ex2_dbsr_we <= ex2_dbsr_wdec
    ex2_dbsrwr_we <= ex2_dbsrwr_wdec
    ex2_dear_we <= (ex2_dear_wdec & (~mux_msr_gs_q[1]))
    ex2_dec_we <= (ex2_dec_wdec & (~mux_msr_gs_q[1]))
    ex2_decar_we <= (ex2_decar_wdec & (~mux_msr_gs_q[1]))
    ex2_dnhdr_we <= ex2_dnhdr_wdec
    ex2_epcr_we <= ex2_epcr_wdec
    ex2_esr_we <= (ex2_esr_wdec & (~mux_msr_gs_q[1]))
    ex2_gdear_we <= (ex2_gdear_wdec | (ex2_dear_wdec & mux_msr_gs_q[1]))
    ex2_gdec_we <= (ex2_gdec_wdec | (ex2_dec_wdec & mux_msr_gs_q[1]))
    ex2_gdecar_we <= (ex2_gdecar_wdec | (ex2_decar_wdec & mux_msr_gs_q[1]))
    ex2_gesr_we <= (ex2_gesr_wdec | (ex2_esr_wdec & mux_msr_gs_q[1]))
    ex2_gpir_we <= ex2_gpir_wdec
    ex2_gsrr0_we <= (ex2_gsrr0_wdec | (ex2_srr0_wdec & mux_msr_gs_q[1]))
    ex2_gsrr1_we <= (ex2_gsrr1_wdec | (ex2_srr1_wdec & mux_msr_gs_q[1]))
    ex2_gtcr_we <= (ex2_gtcr_wdec | (ex2_tcr_wdec & mux_msr_gs_q[1]))
    ex2_gtsr_we <= (ex2_gtsr_wdec | (ex2_tsr_wdec & mux_msr_gs_q[1]))
    ex2_gtsrwr_we <= ex2_gtsrwr_wdec
    ex2_iar_we <= ex2_iar_wdec
    ex2_mcsr_we <= ex2_mcsr_wdec
    ex2_mcsrr0_we <= ex2_mcsrr0_wdec
    ex2_mcsrr1_we <= ex2_mcsrr1_wdec
    ex2_msrp_we <= ex2_msrp_wdec
    ex2_siar_we <= ex2_siar_wdec
    ex2_srr0_we <= (ex2_srr0_wdec & (~mux_msr_gs_q[1]))
    ex2_srr1_we <= (ex2_srr1_wdec & (~mux_msr_gs_q[1]))
    ex2_tcr_we <= (ex2_tcr_wdec & (~mux_msr_gs_q[1]))
    ex2_tsr_we <= (ex2_tsr_wdec & (~mux_msr_gs_q[1]))
    ex2_udec_we <= ex2_udec_wdec
    ex2_xucr1_we <= ex2_xucr1_wdec
    ex3_ccr3_wdec <= (ex3_instr == lit(0x2bf, width: 10))
    ex3_csrr0_wdec <= (ex3_instr == lit(0x341, width: 10))
    ex3_csrr1_wdec <= (ex3_instr == lit(0x361, width: 10))
    ex3_dbcr0_wdec <= (ex3_instr == lit(0x289, width: 10))
    ex3_dbcr1_wdec <= (ex3_instr == lit(0x2a9, width: 10))
    ex3_dbsr_wdec <= (ex3_instr == lit(0x209, width: 10))
    ex3_dbsrwr_wdec <= (ex3_instr == lit(0x249, width: 10))
    ex3_dear_wdec <= (ex3_instr == lit(0x3a1, width: 10))
    ex3_dec_wdec <= (ex3_instr == lit(0x2c0, width: 10))
    ex3_decar_wdec <= (ex3_instr == lit(0x2c1, width: 10))
    ex3_dnhdr_wdec <= (ex3_instr == lit(0x2fa, width: 10))
    ex3_epcr_wdec <= (ex3_instr == lit(0x269, width: 10))
    ex3_esr_wdec <= (ex3_instr == lit(0x3c1, width: 10))
    ex3_gdear_wdec <= (ex3_instr == lit(0x3ab, width: 10))
    ex3_gdec_wdec <= (ex3_instr == lit(0x2cb, width: 10))
    ex3_gdecar_wdec <= (ex3_instr == lit(0x2a1, width: 10))
    ex3_gesr_wdec <= (ex3_instr == lit(0x3eb, width: 10))
    ex3_gpir_wdec <= (ex3_instr == lit(0x3cb, width: 10))
    ex3_gsrr0_wdec <= (ex3_instr == lit(0x34b, width: 10))
    ex3_gsrr1_wdec <= (ex3_instr == lit(0x36b, width: 10))
    ex3_gtcr_wdec <= (ex3_instr == lit(0x2eb, width: 10))
    ex3_gtsr_wdec <= (ex3_instr == lit(0x30b, width: 10))
    ex3_gtsrwr_wdec <= (ex3_instr == lit(0x381, width: 10))
    ex3_iar_wdec <= (ex3_instr == lit(0x25b, width: 10))
    ex3_mcsr_wdec <= (ex3_instr == lit(0x391, width: 10))
    ex3_mcsrr0_wdec <= (ex3_instr == lit(0x351, width: 10))
    ex3_mcsrr1_wdec <= (ex3_instr == lit(0x371, width: 10))
    ex3_msr_wdec <= ex3_is_mtmsr
    ex3_msrp_wdec <= (ex3_instr == lit(0x2e9, width: 10))
    ex3_siar_wdec <= (ex3_instr == lit(0x398, width: 10))
    ex3_srr0_wdec <= (ex3_instr == lit(0x340, width: 10))
    ex3_srr1_wdec <= (ex3_instr == lit(0x360, width: 10))
    ex3_tcr_wdec <= (ex3_instr == lit(0x28a, width: 10))
    ex3_tsr_wdec <= (ex3_instr == lit(0x20a, width: 10))
    ex3_udec_wdec <= (udec_en & (ex3_instr == lit(209, width: 10)))
    ex3_xucr1_wdec <= (ex3_instr == lit(0x27a, width: 10))
    ex3_ccr3_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_ccr3_wdec)
    ex3_csrr0_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_csrr0_wdec)
    ex3_csrr1_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_csrr1_wdec)
    ex3_dbcr0_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_dbcr0_wdec)
    ex3_dbcr1_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_dbcr1_wdec)
    ex3_dbsr_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_dbsr_wdec)
    ex3_dbsrwr_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_dbsrwr_wdec)
    ex3_dear_we <= (((ex3_spr_we & ex3_is_mtspr) & ex3_dear_wdec) & (~mux_msr_gs_q[1]))
    ex3_dec_we <= (((ex3_spr_we & ex3_is_mtspr) & ex3_dec_wdec) & (~mux_msr_gs_q[1]))
    ex3_decar_we <= (((ex3_spr_we & ex3_is_mtspr) & ex3_decar_wdec) & (~mux_msr_gs_q[1]))
    ex3_dnhdr_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_dnhdr_wdec)
    ex3_epcr_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_epcr_wdec)
    ex3_esr_we <= (((ex3_spr_we & ex3_is_mtspr) & ex3_esr_wdec) & (~mux_msr_gs_q[1]))
    ex3_gdear_we <= ((ex3_spr_we & ex3_is_mtspr) & (ex3_gdear_wdec | (ex3_dear_wdec & mux_msr_gs_q[1])))
    ex3_gdec_we <= ((ex3_spr_we & ex3_is_mtspr) & (ex3_gdec_wdec | (ex3_dec_wdec & mux_msr_gs_q[1])))
    ex3_gdecar_we <= ((ex3_spr_we & ex3_is_mtspr) & (ex3_gdecar_wdec | (ex3_decar_wdec & mux_msr_gs_q[1])))
    ex3_gesr_we <= ((ex3_spr_we & ex3_is_mtspr) & (ex3_gesr_wdec | (ex3_esr_wdec & mux_msr_gs_q[1])))
    ex3_gpir_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_gpir_wdec)
    ex3_gsrr0_we <= ((ex3_spr_we & ex3_is_mtspr) & (ex3_gsrr0_wdec | (ex3_srr0_wdec & mux_msr_gs_q[1])))
    ex3_gsrr1_we <= ((ex3_spr_we & ex3_is_mtspr) & (ex3_gsrr1_wdec | (ex3_srr1_wdec & mux_msr_gs_q[1])))
    ex3_gtcr_we <= ((ex3_spr_we & ex3_is_mtspr) & (ex3_gtcr_wdec | (ex3_tcr_wdec & mux_msr_gs_q[1])))
    ex3_gtsr_we <= ((ex3_spr_we & ex3_is_mtspr) & (ex3_gtsr_wdec | (ex3_tsr_wdec & mux_msr_gs_q[1])))
    ex3_gtsrwr_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_gtsrwr_wdec)
    ex3_iar_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_iar_wdec)
    ex3_mcsr_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_mcsr_wdec)
    ex3_mcsrr0_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_mcsrr0_wdec)
    ex3_mcsrr1_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_mcsrr1_wdec)
    ex3_msr_we <= (ex3_spr_we & ex3_msr_wdec)
    ex3_msrp_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_msrp_wdec)
    ex3_siar_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_siar_wdec)
    ex3_srr0_we <= (((ex3_spr_we & ex3_is_mtspr) & ex3_srr0_wdec) & (~mux_msr_gs_q[1]))
    ex3_srr1_we <= (((ex3_spr_we & ex3_is_mtspr) & ex3_srr1_wdec) & (~mux_msr_gs_q[1]))
    ex3_tcr_we <= (((ex3_spr_we & ex3_is_mtspr) & ex3_tcr_wdec) & (~mux_msr_gs_q[1]))
    ex3_tsr_we <= (((ex3_spr_we & ex3_is_mtspr) & ex3_tsr_wdec) & (~mux_msr_gs_q[1]))
    ex3_udec_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_udec_wdec)
    ex3_xucr1_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_xucr1_wdec)
    _tspr_cspr_illeg_mtspr_b_44 = (((((ex2_ccr3_wdec | ex2_csrr0_wdec) | ex2_csrr1_wdec) | ex2_dbcr0_wdec) | ex2_dbcr1_wdec) | ex2_dbsr_wdec)
    _tspr_cspr_illeg_mtspr_b_45 = ((((_tspr_cspr_illeg_mtspr_b_44 | ex2_dbsrwr_wdec) | ex2_dear_wdec) | ex2_dec_wdec) | ex2_decar_wdec)
    _tspr_cspr_illeg_mtspr_b_46 = ((((_tspr_cspr_illeg_mtspr_b_45 | ex2_dnhdr_wdec) | ex2_epcr_wdec) | ex2_esr_wdec) | ex2_gdear_wdec)
    _tspr_cspr_illeg_mtspr_b_47 = ((((_tspr_cspr_illeg_mtspr_b_46 | ex2_gdec_wdec) | ex2_gdecar_wdec) | ex2_gesr_wdec) | ex2_gpir_wdec)
    _tspr_cspr_illeg_mtspr_b_48 = ((((_tspr_cspr_illeg_mtspr_b_47 | ex2_gsrr0_wdec) | ex2_gsrr1_wdec) | ex2_gtcr_wdec) | ex2_gtsr_wdec)
    _tspr_cspr_illeg_mtspr_b_49 = ((((_tspr_cspr_illeg_mtspr_b_48 | ex2_gtsrwr_wdec) | ex2_iar_wdec) | ex2_mcsr_wdec) | ex2_mcsrr0_wdec)
    _tspr_cspr_illeg_mtspr_b_50 = ((((_tspr_cspr_illeg_mtspr_b_49 | ex2_mcsrr1_wdec) | ex2_msrp_wdec) | ex2_siar_wdec) | ex2_srr0_wdec)
    _tspr_cspr_illeg_mtspr_b_51 = ((((_tspr_cspr_illeg_mtspr_b_50 | ex2_srr1_wdec) | ex2_tcr_wdec) | ex2_tsr_wdec) | ex2_udec_wdec)
    tspr_cspr_illeg_mtspr_b <= (_tspr_cspr_illeg_mtspr_b_51 | ex2_xucr1_wdec)
    _tspr_cspr_illeg_mfspr_b_52 = (((((ex2_ccr3_rdec | ex2_csrr0_rdec) | ex2_csrr1_rdec) | ex2_dbcr0_rdec) | ex2_dbcr1_rdec) | ex2_dbsr_rdec)
    _tspr_cspr_illeg_mfspr_b_53 = ((((_tspr_cspr_illeg_mfspr_b_52 | ex2_dear_rdec) | ex2_dec_rdec) | ex2_decar_rdec) | ex2_dnhdr_rdec)
    _tspr_cspr_illeg_mfspr_b_54 = ((((_tspr_cspr_illeg_mfspr_b_53 | ex2_epcr_rdec) | ex2_esr_rdec) | ex2_gdear_rdec) | ex2_gdec_rdec)
    _tspr_cspr_illeg_mfspr_b_55 = ((((_tspr_cspr_illeg_mfspr_b_54 | ex2_gdecar_rdec) | ex2_gesr_rdec) | ex2_gpir_rdec) | ex2_gsrr0_rdec)
    _tspr_cspr_illeg_mfspr_b_56 = ((((_tspr_cspr_illeg_mfspr_b_55 | ex2_gsrr1_rdec) | ex2_gtcr_rdec) | ex2_gtsr_rdec) | ex2_iar_rdec)
    _tspr_cspr_illeg_mfspr_b_57 = ((((_tspr_cspr_illeg_mfspr_b_56 | ex2_mcsr_rdec) | ex2_mcsrr0_rdec) | ex2_mcsrr1_rdec) | ex2_msrp_rdec)
    _tspr_cspr_illeg_mfspr_b_58 = ((((_tspr_cspr_illeg_mfspr_b_57 | ex2_siar_rdec) | ex2_srr0_rdec) | ex2_srr1_rdec) | ex2_tcr_rdec)
    tspr_cspr_illeg_mfspr_b <= (((_tspr_cspr_illeg_mfspr_b_58 | ex2_tsr_rdec) | ex2_udec_rdec) | ex2_xucr1_rdec)
    _tspr_cspr_hypv_mtspr_59 = ((((((ex2_ccr3_we | ex2_csrr0_we) | ex2_csrr1_we) | ex2_dbcr0_we) | ex2_dbcr1_we) | ex2_dbsr_we) | ex2_dbsrwr_we)
    _tspr_cspr_hypv_mtspr_60 = (((((_tspr_cspr_hypv_mtspr_59 | ex2_dnhdr_we) | ex2_epcr_we) | ex2_gpir_we) | ex2_gtsrwr_we) | ex2_iar_we)
    tspr_cspr_hypv_mtspr <= (((((_tspr_cspr_hypv_mtspr_60 | ex2_mcsr_we) | ex2_mcsrr0_we) | ex2_mcsrr1_we) | ex2_msrp_we) | ex2_xucr1_we)
    _tspr_cspr_hypv_mfspr_61 = ((((((ex2_ccr3_re | ex2_csrr0_re) | ex2_csrr1_re) | ex2_dbcr0_re) | ex2_dbcr1_re) | ex2_dbsr_re) | ex2_dnhdr_re)
    _tspr_cspr_hypv_mfspr_62 = (((((_tspr_cspr_hypv_mfspr_61 | ex2_epcr_re) | ex2_iar_re) | ex2_mcsr_re) | ex2_mcsrr0_re) | ex2_mcsrr1_re)
    tspr_cspr_hypv_mfspr <= ((_tspr_cspr_hypv_mfspr_62 | ex2_msrp_re) | ex2_xucr1_re)
    spr_ccr3_en_eepri <= ccr3_q[1]
    spr_ccr3_si <= ccr3_q[0]
    spr_csrr1_cm <= csrr1_q[13]
    spr_dbcr0_idm <= dbcr0_q[20]
    spr_dbcr0_rst <= dbcr0_q[19..18]
    spr_dbcr0_icmp <= dbcr0_q[17]
    spr_dbcr0_brt <= dbcr0_q[16]
    spr_dbcr0_irpt <= dbcr0_q[15]
    spr_dbcr0_trap <= dbcr0_q[14]
    spr_dbcr0_iac1 <= dbcr0_q[13]
    spr_dbcr0_iac2 <= dbcr0_q[12]
    spr_dbcr0_iac3 <= dbcr0_q[11]
    spr_dbcr0_iac4 <= dbcr0_q[10]
    spr_dbcr0_dac1 <= dbcr0_q[9..8]
    spr_dbcr0_dac2 <= dbcr0_q[7..6]
    spr_dbcr0_ret <= dbcr0_q[5]
    spr_dbcr0_dac3 <= dbcr0_q[4..3]
    spr_dbcr0_dac4 <= dbcr0_q[2..1]
    spr_dbcr0_ft <= dbcr0_q[0]
    spr_dbcr1_iac1us <= dbcr1_q[17..16]
    spr_dbcr1_iac1er <= dbcr1_q[15..14]
    spr_dbcr1_iac2us <= dbcr1_q[13..12]
    spr_dbcr1_iac2er <= dbcr1_q[11..10]
    spr_dbcr1_iac12m <= dbcr1_q[9]
    spr_dbcr1_iac3us <= dbcr1_q[8..7]
    spr_dbcr1_iac3er <= dbcr1_q[6..5]
    spr_dbcr1_iac4us <= dbcr1_q[4..3]
    spr_dbcr1_iac4er <= dbcr1_q[2..1]
    spr_dbcr1_iac34m <= dbcr1_q[0]
    spr_dbsr_ide <= dbsr_q[19]
    spr_epcr_extgs <= epcr_q[9]
    spr_epcr_dtlbgs <= epcr_q[8]
    spr_epcr_itlbgs <= epcr_q[7]
    spr_epcr_dsigs <= epcr_q[6]
    spr_epcr_isigs <= epcr_q[5]
    spr_epcr_duvd <= epcr_q[4]
    spr_epcr_icm <= epcr_q[3]
    spr_epcr_gicm <= epcr_q[2]
    spr_epcr_dgtmi <= epcr_q[1]
    xu_mm_spr_epcr_dmiuh <= epcr_q[0]
    spr_gsrr1_cm <= gsrr1_q[13]
    spr_gtcr_wp <= gtcr_q[9..8]
    spr_gtcr_wrc <= gtcr_q[7..6]
    spr_gtcr_wie <= gtcr_q[5]
    spr_gtcr_die <= gtcr_q[4]
    spr_gtcr_fp <= gtcr_q[3..2]
    spr_gtcr_fie <= gtcr_q[1]
    spr_gtcr_are <= gtcr_q[0]
    spr_gtsr_enw <= gtsr_q[3]
    spr_gtsr_wis <= gtsr_q[2]
    spr_gtsr_dis <= gtsr_q[1]
    spr_gtsr_fis <= gtsr_q[0]
    spr_mcsrr1_cm <= mcsrr1_q[13]
    spr_msr_cm <= msr_q[13]
    spr_msr_gs <= msr_q[12]
    spr_msr_ucle <= msr_q[11]
    spr_msr_spv <= msr_q[10]
    spr_msr_ce <= msr_q[9]
    spr_msr_ee <= msr_q[8]
    spr_msr_pr <= msr_q[7]
    spr_msr_fp <= msr_q[6]
    spr_msr_me <= msr_q[5]
    spr_msr_fe0 <= msr_q[4]
    spr_msr_de <= msr_q[3]
    spr_msr_fe1 <= msr_q[2]
    spr_msr_is <= msr_q[1]
    spr_msr_ds <= msr_q[0]
    spr_msrp_uclep <= msrp_q[1]
    spr_srr1_cm <= srr1_q[13]
    spr_tcr_wp <= tcr_q[11..10]
    spr_tcr_wrc <= tcr_q[9..8]
    spr_tcr_wie <= tcr_q[7]
    spr_tcr_die <= tcr_q[6]
    spr_tcr_fp <= tcr_q[5..4]
    spr_tcr_fie <= tcr_q[3]
    spr_tcr_are <= tcr_q[2]
    spr_tcr_udie <= tcr_q[1]
    spr_tcr_ud <= tcr_q[0]
    spr_tsr_enw <= tsr_q[4]
    spr_tsr_wis <= tsr_q[3]
    spr_tsr_dis <= tsr_q[2]
    spr_tsr_fis <= tsr_q[1]
    spr_tsr_udis <= tsr_q[0]
    spr_xucr1_ll_tb_sel <= xucr1_q[4..2]
    spr_xucr1_ll_sel <= xucr1_q[1]
    spr_xucr1_ll_en <= xucr1_q[0]
    ex3_ccr3_di <= cat(ex3_spr_wd[1], ex3_spr_wd[0])
    ccr3_do <= cat(tidn[63], tidn[63..32], tidn[31..2], ccr3_q[1], ccr3_q[0])
    ex3_csrr0_di <= ex3_spr_wd[63..2]
    csrr0_do <= cat(tidn[63], csrr0_q, tidn[1..0])
    ex3_csrr1_di <= cat(
      ex3_spr_wd[31], ex3_spr_wd[28], ex3_spr_wd[26], ex3_spr_wd[25], ex3_spr_wd[17], ex3_spr_wd[15],
      ex3_spr_wd[14], ex3_spr_wd[13], ex3_spr_wd[12], ex3_spr_wd[11], ex3_spr_wd[9], ex3_spr_wd[8],
      ex3_spr_wd[5], ex3_spr_wd[4]
    )
    csrr1_do <= cat(
      tidn[63], tidn[63..32], csrr1_q[13], tidn[30..29], csrr1_q[12], tidn[27], csrr1_q[11],
      csrr1_q[10], tidn[24..18], csrr1_q[9], tidn[16], csrr1_q[8], csrr1_q[7], csrr1_q[6], csrr1_q[5],
      csrr1_q[4], tidn[10], csrr1_q[3], csrr1_q[2], tidn[7..6], csrr1_q[1], csrr1_q[0], tidn[3..0]
    )
    ex3_dbcr0_di <= cat(
      ex3_spr_wd[30], ex3_spr_wd[29..28], ex3_spr_wd[27], ex3_spr_wd[26], ex3_spr_wd[25],
      ex3_spr_wd[24], ex3_spr_wd[23], ex3_spr_wd[22], ex3_spr_wd[21], ex3_spr_wd[20],
      ex3_spr_wd[19..18], ex3_spr_wd[17..16], ex3_spr_wd[15], ex3_spr_wd[4..3], ex3_spr_wd[2..1],
      ex3_spr_wd[0]
    )
    dbcr0_do <= cat(
      tidn[63], tidn[63..32], spr_dbcr0_edm, dbcr0_q[20], dbcr0_q[19..18], dbcr0_q[17], dbcr0_q[16],
      dbcr0_q[15], dbcr0_q[14], dbcr0_q[13], dbcr0_q[12], dbcr0_q[11], dbcr0_q[10], dbcr0_q[9..8],
      dbcr0_q[7..6], dbcr0_q[5], tidn[14..5], dbcr0_q[4..3], dbcr0_q[2..1], dbcr0_q[0]
    )
    ex3_dbcr1_di <= cat(
      ex3_spr_wd[31..30], ex3_spr_wd[29..28], ex3_spr_wd[27..26], ex3_spr_wd[25..24], ex3_spr_wd[22],
      ex3_spr_wd[15..14], ex3_spr_wd[13..12], ex3_spr_wd[11..10], ex3_spr_wd[9..8], ex3_spr_wd[6]
    )
    dbcr1_do <= cat(
      tidn[63], tidn[63..32], dbcr1_q[17..16], dbcr1_q[15..14], dbcr1_q[13..12], dbcr1_q[11..10],
      tidn[23], dbcr1_q[9], tidn[21..16], dbcr1_q[8..7], dbcr1_q[6..5], dbcr1_q[4..3], dbcr1_q[2..1],
      tidn[7], dbcr1_q[0], tidn[5..0]
    )
    ex3_dbsr_di <= cat(
      ex3_spr_wd[31], ex3_spr_wd[30], ex3_spr_wd[27], ex3_spr_wd[26], ex3_spr_wd[25], ex3_spr_wd[24],
      ex3_spr_wd[23], ex3_spr_wd[22], ex3_spr_wd[21], ex3_spr_wd[20], ex3_spr_wd[19], ex3_spr_wd[18],
      ex3_spr_wd[17], ex3_spr_wd[16], ex3_spr_wd[15], ex3_spr_wd[4], ex3_spr_wd[3], ex3_spr_wd[2],
      ex3_spr_wd[1], ex3_spr_wd[0]
    )
    dbsr_do <= cat(
      tidn[63], tidn[63..32], dbsr_q[19], dbsr_q[18], dbsr_mrr_q, dbsr_q[17], dbsr_q[16], dbsr_q[15],
      dbsr_q[14], dbsr_q[13], dbsr_q[12], dbsr_q[11], dbsr_q[10], dbsr_q[9], dbsr_q[8], dbsr_q[7],
      dbsr_q[6], dbsr_q[5], tidn[14..5], dbsr_q[4], dbsr_q[3], dbsr_q[2], dbsr_q[1], dbsr_q[0]
    )
    ex3_dear_di <= ex3_spr_wd
    dear_do <= cat(tidn[63], dear_q)
    ex3_dec_di <= ex3_spr_wd[31..0]
    dec_do <= cat(tidn[63], tidn[63..32], dec_q)
    ex3_decar_di <= ex3_spr_wd[31..0]
    decar_do <= cat(tidn[63], tidn[63..32], decar_q)
    ex3_dnhdr_di <= cat(ex3_spr_wd[15..11], ex3_spr_wd[9..0])
    dnhdr_do <= cat(tidn[63], tidn[63..32], tidn[31..16], dnhdr_q[14..10], tidn[10], dnhdr_q[9..0])
    ex3_epcr_di <= cat(
      ex3_spr_wd[31], ex3_spr_wd[30], ex3_spr_wd[29], ex3_spr_wd[28], ex3_spr_wd[27], ex3_spr_wd[26],
      ex3_spr_wd[25], ex3_spr_wd[24], ex3_spr_wd[23], ex3_spr_wd[22]
    )
    epcr_do <= cat(
      tidn[63], tidn[63..32], epcr_q[9], epcr_q[8], epcr_q[7], epcr_q[6], epcr_q[5], epcr_q[4],
      epcr_q[3], epcr_q[2], epcr_q[1], epcr_q[0], tidn[21..0]
    )
    ex3_esr_di <= cat(
      ex3_spr_wd[27], ex3_spr_wd[26], ex3_spr_wd[25], ex3_spr_wd[24], ex3_spr_wd[23], ex3_spr_wd[21],
      ex3_spr_wd[20], ex3_spr_wd[19], ex3_spr_wd[18], ex3_spr_wd[17], ex3_spr_wd[16], ex3_spr_wd[14],
      ex3_spr_wd[10], ex3_spr_wd[9], ex3_spr_wd[8], ex3_spr_wd[7], ex3_spr_wd[6]
    )
    esr_do <= cat(
      tidn[63], tidn[63..32], tidn[31..28], esr_q[16], esr_q[15], esr_q[14], esr_q[13], esr_q[12],
      tidn[22], esr_q[11], esr_q[10], esr_q[9], esr_q[8], esr_q[7], esr_q[6], tidn[15], esr_q[5],
      tidn[13..11], esr_q[4], esr_q[3], esr_q[2], esr_q[1], esr_q[0], tidn[5..0]
    )
    ex3_gdear_di <= ex3_spr_wd
    gdear_do <= cat(tidn[63], gdear_q)
    ex3_gdec_di <= ex3_spr_wd[31..0]
    gdec_do <= cat(tidn[63], tidn[63..32], gdec_q)
    ex3_gdecar_di <= ex3_spr_wd[31..0]
    gdecar_do <= cat(tidn[63], tidn[63..32], gdecar_q)
    ex3_gesr_di <= cat(
      ex3_spr_wd[27], ex3_spr_wd[26], ex3_spr_wd[25], ex3_spr_wd[24], ex3_spr_wd[23], ex3_spr_wd[21],
      ex3_spr_wd[20], ex3_spr_wd[19], ex3_spr_wd[18], ex3_spr_wd[17], ex3_spr_wd[16], ex3_spr_wd[14],
      ex3_spr_wd[10], ex3_spr_wd[9], ex3_spr_wd[8], ex3_spr_wd[7], ex3_spr_wd[6]
    )
    gesr_do <= cat(
      tidn[63], tidn[63..32], tidn[31..28], gesr_q[16], gesr_q[15], gesr_q[14], gesr_q[13],
      gesr_q[12], tidn[22], gesr_q[11], gesr_q[10], gesr_q[9], gesr_q[8], gesr_q[7], gesr_q[6],
      tidn[15], gesr_q[5], tidn[13..11], gesr_q[4], gesr_q[3], gesr_q[2], gesr_q[1], gesr_q[0],
      tidn[5..0]
    )
    ex3_gpir_di <= cat(ex3_spr_wd[31..14], ex3_spr_wd[13..0])
    gpir_do <= cat(tidn[63], tidn[63..32], gpir_q[31..14], gpir_q[13..0])
    ex3_gsrr0_di <= ex3_spr_wd[63..2]
    gsrr0_do <= cat(tidn[63], gsrr0_q, tidn[1..0])
    ex3_gsrr1_di <= cat(
      ex3_spr_wd[31], ex3_spr_wd[28], ex3_spr_wd[26], ex3_spr_wd[25], ex3_spr_wd[17], ex3_spr_wd[15],
      ex3_spr_wd[14], ex3_spr_wd[13], ex3_spr_wd[12], ex3_spr_wd[11], ex3_spr_wd[9], ex3_spr_wd[8],
      ex3_spr_wd[5], ex3_spr_wd[4]
    )
    gsrr1_do <= cat(
      tidn[63], tidn[63..32], gsrr1_q[13], tidn[30..29], gsrr1_q[12], tidn[27], gsrr1_q[11],
      gsrr1_q[10], tidn[24..18], gsrr1_q[9], tidn[16], gsrr1_q[8], gsrr1_q[7], gsrr1_q[6], gsrr1_q[5],
      gsrr1_q[4], tidn[10], gsrr1_q[3], gsrr1_q[2], tidn[7..6], gsrr1_q[1], gsrr1_q[0], tidn[3..0]
    )
    ex3_gtcr_di <= cat(
      ex3_spr_wd[31..30], ex3_spr_wd[29..28], ex3_spr_wd[27], ex3_spr_wd[26], ex3_spr_wd[25..24],
      ex3_spr_wd[23], ex3_spr_wd[22]
    )
    gtcr_do <= cat(
      tidn[63], tidn[63..32], gtcr_q[9..8], gtcr_q[7..6], gtcr_q[5], gtcr_q[4], gtcr_q[3..2],
      gtcr_q[1], gtcr_q[0], tidn[21..0]
    )
    ex3_gtsr_di <= cat(ex3_spr_wd[31], ex3_spr_wd[30], ex3_spr_wd[27], ex3_spr_wd[26])
    gtsr_do <= cat(tidn[63], tidn[63..32], gtsr_q[3], gtsr_q[2], tsr_wrs_q, gtsr_q[1], gtsr_q[0], tidn[25..0])
    iar_do <= cat(tidn[63], ex2_iar, tidn[1..0])
    ex3_mcsr_di <= cat(
      ex3_spr_wd[15], ex3_spr_wd[14], ex3_spr_wd[13], ex3_spr_wd[12], ex3_spr_wd[11], ex3_spr_wd[10],
      ex3_spr_wd[9], ex3_spr_wd[8], ex3_spr_wd[7], ex3_spr_wd[6], ex3_spr_wd[5], ex3_spr_wd[4],
      ex3_spr_wd[3], ex3_spr_wd[2], ex3_spr_wd[1]
    )
    mcsr_do <= cat(
      tidn[63], tidn[63..32], tidn[31..16], mcsr_q[14], mcsr_q[13], mcsr_q[12], mcsr_q[11],
      mcsr_q[10], mcsr_q[9], mcsr_q[8], mcsr_q[7], mcsr_q[6], mcsr_q[5], mcsr_q[4], mcsr_q[3],
      mcsr_q[2], mcsr_q[1], mcsr_q[0], tidn[0]
    )
    ex3_mcsrr0_di <= ex3_spr_wd[63..2]
    mcsrr0_do <= cat(tidn[63], mcsrr0_q, tidn[1..0])
    ex3_mcsrr1_di <= cat(
      ex3_spr_wd[31], ex3_spr_wd[28], ex3_spr_wd[26], ex3_spr_wd[25], ex3_spr_wd[17], ex3_spr_wd[15],
      ex3_spr_wd[14], ex3_spr_wd[13], ex3_spr_wd[12], ex3_spr_wd[11], ex3_spr_wd[9], ex3_spr_wd[8],
      ex3_spr_wd[5], ex3_spr_wd[4]
    )
    mcsrr1_do <= cat(
      tidn[63], tidn[63..32], mcsrr1_q[13], tidn[30..29], mcsrr1_q[12], tidn[27], mcsrr1_q[11],
      mcsrr1_q[10], tidn[24..18], mcsrr1_q[9], tidn[16], mcsrr1_q[8], mcsrr1_q[7], mcsrr1_q[6],
      mcsrr1_q[5], mcsrr1_q[4], tidn[10], mcsrr1_q[3], mcsrr1_q[2], tidn[7..6], mcsrr1_q[1],
      mcsrr1_q[0], tidn[3..0]
    )
    ex3_msr_di <= cat(
      ex3_spr_wd[31], ex3_spr_wd[28], ex3_spr_wd[26], ex3_spr_wd[25], ex3_spr_wd[17], ex3_spr_wd[15],
      ex3_spr_wd[14], ex3_spr_wd[13], ex3_spr_wd[12], ex3_spr_wd[11], ex3_spr_wd[9], ex3_spr_wd[8],
      ex3_spr_wd[5], ex3_spr_wd[4]
    )
    msr_do <= cat(
      tidn[63], tidn[63..32], msr_q[13], tidn[30..29], msr_q[12], tidn[27], msr_q[11], msr_q[10],
      tidn[24..18], msr_q[9], tidn[16], msr_q[8], msr_q[7], msr_q[6], msr_q[5], msr_q[4], tidn[10],
      msr_q[3], msr_q[2], tidn[7..6], msr_q[1], msr_q[0], tidn[3..0]
    )
    ex3_msrp_di <= cat(ex3_spr_wd[26], ex3_spr_wd[9])
    msrp_do <= cat(tidn[63], tidn[63..32], tidn[31..27], msrp_q[1], tidn[25..10], msrp_q[0], tidn[8..0])
    ex3_siar_di <= cat(ex3_spr_wd[63..2], ex3_spr_wd[1], ex3_spr_wd[0])
    siar_do <= cat(tidn[63], siar_q[63..2], siar_q[1], siar_q[0])
    ex3_srr0_di <= ex3_spr_wd[63..2]
    srr0_do <= cat(tidn[63], srr0_q, tidn[1..0])
    ex3_srr1_di <= cat(
      ex3_spr_wd[31], ex3_spr_wd[28], ex3_spr_wd[26], ex3_spr_wd[25], ex3_spr_wd[17], ex3_spr_wd[15],
      ex3_spr_wd[14], ex3_spr_wd[13], ex3_spr_wd[12], ex3_spr_wd[11], ex3_spr_wd[9], ex3_spr_wd[8],
      ex3_spr_wd[5], ex3_spr_wd[4]
    )
    srr1_do <= cat(
      tidn[63], tidn[63..32], srr1_q[13], tidn[30..29], srr1_q[12], tidn[27], srr1_q[11], srr1_q[10],
      tidn[24..18], srr1_q[9], tidn[16], srr1_q[8], srr1_q[7], srr1_q[6], srr1_q[5], srr1_q[4],
      tidn[10], srr1_q[3], srr1_q[2], tidn[7..6], srr1_q[1], srr1_q[0], tidn[3..0]
    )
    ex3_tcr_di <= cat(
      ex3_spr_wd[31..30], ex3_spr_wd[29..28], ex3_spr_wd[27], ex3_spr_wd[26], ex3_spr_wd[25..24],
      ex3_spr_wd[23], ex3_spr_wd[22], ex3_spr_wd[21], ex3_spr_wd[12]
    )
    tcr_do <= cat(
      tidn[63], tidn[63..32], tcr_q[11..10], tcr_q[9..8], tcr_q[7], tcr_q[6], tcr_q[5..4], tcr_q[3],
      tcr_q[2], tcr_q[1], tidn[20..13], tcr_q[0], tidn[11..0]
    )
    ex3_tsr_di <= cat(ex3_spr_wd[31], ex3_spr_wd[30], ex3_spr_wd[27], ex3_spr_wd[26], ex3_spr_wd[25])
    tsr_do <= cat(
      tidn[63], tidn[63..32], tsr_q[4], tsr_q[3], tsr_wrs_q, tsr_q[2], tsr_q[1], tsr_q[0],
      tidn[24..0]
    )
    ex3_udec_di <= ex3_spr_wd[31..0]
    udec_do <= cat(tidn[63], tidn[63..32], udec_q)
    ex3_xucr1_di <= cat(ex3_spr_wd[6..4], ex3_spr_wd[1], ex3_spr_wd[0])
    xucr1_do <= cat(tidn[63], tidn[63..32], tidn[31..7], xucr1_q[4..2], llstate, xucr1_q[1], xucr1_q[0])
    _unused_do_bits_63 = cat(
      tidn[63], tidn[63], tidn[63], tidn[63], tidn[63], tidn[63], tidn[63], tidn[63], tidn[63],
      tidn[63], tidn[63], tidn[63], tidn[63], tidn[63], tidn[63], tidn[63], tidn[63], tidn[63],
      tidn[63], tidn[63], tidn[63], tidn[63], tidn[63], tidn[63], tidn[63], tidn[63], tidn[63],
      tidn[63], tidn[63], tidn[63], tidn[63], tidn[63], tidn[63], tidn[63]
    )
    unused_do_bits <= reduce_or(_unused_do_bits_63)
    _unused_64 = cat(
      ex2_siar_we, ex2_dear_we, ex2_dec_we, ex2_gdec_we, ex2_gdecar_we, ex2_gtsr_we, ex2_gtsrwr_we,
      ex2_gtcr_we, ex2_esr_we, ex2_gdear_we, ex2_gesr_we, ex2_gsrr0_we, ex2_gsrr1_we, ex2_srr0_we,
      ex2_srr1_we, ex2_udec_we, cspr_tspr_ex1_instr[25..21], cspr_tspr_ex1_instr[0], ex3_gdear_di,
      exx_act_data_1_1, iar_act
    )
    unused <= reduce_or(_unused_64)
    spr_dvc1 <= dvc1_q
    spr_dvc2 <= dvc2_q
    spare_0_d <= (~spare_0_q)
    _siv_65 = cat(
      csrr0_latch_gen_csrr0_latch_scout[60..0], csrr1_latch_gen_csrr1_latch_scout, dbcr1_latch_scout,
      dbsr_latch_scout, dear_latch_scout, dec_latch_scout, decar_latch_gen_decar_latch_scout,
      epcr_latch_gen_epcr_latch_scout, esr_latch_scout, gdear_latch_gen_gdear_latch_scout,
      gdec_latch_gen_gdec_latch_scout, gdecar_latch_gen_gdecar_latch_scout,
      gesr_latch_gen_gesr_latch_scout, gpir_latch_gen_gpir_latch_scout,
      gsrr0_latch_gen_gsrr0_latch_scout, gsrr1_latch_gen_gsrr1_latch_scout,
      gtcr_latch_gen_gtcr_latch_scout, gtsr_latch_gen_gtsr_latch_scout,
      mcsr_latch_gen_mcsr_latch_scout, mcsrr0_latch_gen_mcsrr0_latch_scout,
      mcsrr1_latch_gen_mcsrr1_latch_scout, msrp_latch_gen_msrp_latch_scout, siar_latch_scout,
      srr0_latch_scout, srr1_latch_scout, tcr_latch_gen_tcr_latch_scout,
      tsr_latch_gen_tsr_latch_scout, udec_latch_gen_udec_latch_scout, dvc1_latch_gen_dvc1_latch_scout,
      dvc2_latch_gen_dvc2_latch_scout, iu_xu_act_latch_scout, exx_act_latch_scout,
      ex2_is_mfmsr_latch_scout, ex2_wrtee_latch_scout, ex2_wrteei_latch_scout, ex2_dnh_latch_scout,
      ex2_is_mtmsr_latch_scout, ex2_is_mtspr_latch_scout, ex2_instr_latch_scout,
      ex3_is_mtspr_latch_scout, ex3_instr_latch_scout, ex3_wrtee_latch_scout, ex3_wrteei_latch_scout,
      ex3_dnh_latch_scout, ex3_is_mtmsr_latch_scout, iu_rfi_latch_scout, iu_rfgi_latch_scout,
      iu_rfci_latch_scout, iu_rfmci_latch_scout, iu_int_latch_scout, iu_gint_latch_scout,
      iu_cint_latch_scout, iu_mcint_latch_scout, iu_dear_latch_scout, iu_nia_latch_scout,
      iu_esr_latch_scout, iu_mcsr_latch_scout, iu_dbsr_latch_scout, iu_dear_update_latch_scout,
      iu_dbsr_update_latch_scout, iu_esr_update_latch_scout, iu_force_gsrr_latch_scout,
      iu_dbsr_ude_latch_scout, iu_dbsr_ide_latch_scout, ex3_spr_wd_latch_scout,
      ex3_tid_rpwr_latch_scout, ex3_tspr_rt_latch_scout, fit_tb_tap_latch_scout,
      wdog_tb_tap_latch_scout, gfit_tb_tap_latch_scout, gwdog_tb_tap_latch_scout,
      hang_pulse_latch_scout, lltap_latch_scout, llcnt_latch_scout, msrovride_pr_latch_scout,
      msrovride_gs_latch_scout, msrovride_de_latch_scout, an_ac_ext_interrupt_latch_scout,
      an_ac_crit_interrupt_latch_scout, an_ac_perf_interrupt_latch_scout,
      an_ac_perf_interrupt2_latch_scout, mux_msr_gs_latch_scout, mux_msr_pr_latch_scout,
      err_llbust_attempt_latch_scout, err_llbust_failed_latch_scout, inj_llbust_attempt_latch_scout,
      inj_llbust_failed_latch_scout, an_ac_external_mchk_latch_scout, mchk_interrupt_latch_scout,
      crit_interrupt_latch_scout, wdog_interrupt_latch_scout, dec_interrupt_latch_scout,
      udec_interrupt_latch_scout, perf_interrupt_latch_scout, fit_interrupt_latch_scout,
      ext_interrupt_latch_scout, gwdog_interrupt_latch_scout, gdec_interrupt_latch_scout,
      gfit_interrupt_latch_scout, single_instr_mode_latch_scout, single_instr_mode_2_latch_scout,
      machine_check_latch_scout, raise_iss_pri_latch_scout, raise_iss_pri_2_latch_scout,
      pc_xu_inj_wdt_reset_latch_scout, err_wdt_reset_latch_scout, ram_active_latch_scout,
      timebase_taps_latch_scout, dbsr_mrr_latch_scout, tsr_wrs_latch_scout, iac1_en_latch_scout,
      iac2_en_latch_scout, iac3_en_latch_scout, iac4_en_latch_scout, ex3_dnh_val_latch_scout,
      an_ac_perf_interrupt_edge_latch_scout, spare_0_latch_scanout
    )
    siv <= cat(_siv_65, scan_in)
    scan_out <= csrr0_latch_gen_csrr0_latch_scout[61]
    siv_ccfg <= cat(cat(ccr3_latch_scout[0], msr_latch_scout, xucr1_latch_scout), ccfg_scan_in)
    ccfg_scan_out <= ccr3_latch_scout[1]
    siv_dcfg <= cat(cat(dbcr0_latch_scout[19..0], dnhdr_latch_scout), dcfg_scan_in)
    dcfg_scan_out <= dbcr0_latch_scout[20]
    xu_spr_tspr_llbust_err_rpt_err_in <= cat(err_llbust_attempt_q, err_llbust_failed_q)
    xu_pc_err_llbust_failed <= xu_spr_tspr_llbust_err_rpt_err_out[0]
    xu_pc_err_llbust_attempt <= xu_spr_tspr_llbust_err_rpt_err_out[1]
    ccr3_latch_scin <= cat(ccr3_latch_scout[0], msr_latch_scout[13])
    csrr0_latch_gen_csrr0_latch_scin <= cat(csrr0_latch_gen_csrr0_latch_scout[60..0], csrr1_latch_gen_csrr1_latch_scout[13])
    csrr1_latch_gen_csrr1_latch_scin <= cat(csrr1_latch_gen_csrr1_latch_scout[12..0], dbcr1_latch_scout[17])
    dbcr0_latch_scin <= cat(dbcr0_latch_scout[19..0], dnhdr_latch_scout[14])
    dbcr1_latch_scin <= cat(dbcr1_latch_scout[16..0], dbsr_latch_scout[19])
    dbsr_latch_scin <= cat(dbsr_latch_scout[18..0], dear_latch_scout[63])
    dear_latch_scin <= cat(dear_latch_scout[62..0], dec_latch_scout[31])
    dec_latch_scin <= cat(dec_latch_scout[30..0], decar_latch_gen_decar_latch_scout[31])
    decar_latch_gen_decar_latch_scin <= cat(decar_latch_gen_decar_latch_scout[30..0], epcr_latch_gen_epcr_latch_scout[9])
    dnhdr_latch_scin <= cat(dnhdr_latch_scout[13..0], dcfg_scan_in)
    epcr_latch_gen_epcr_latch_scin <= cat(epcr_latch_gen_epcr_latch_scout[8..0], esr_latch_scout[16])
    esr_latch_scin <= cat(esr_latch_scout[15..0], gdear_latch_gen_gdear_latch_scout[63])
    gdear_latch_gen_gdear_latch_scin <= cat(gdear_latch_gen_gdear_latch_scout[62..0], gdec_latch_gen_gdec_latch_scout[31])
    gdec_latch_gen_gdec_latch_scin <= cat(gdec_latch_gen_gdec_latch_scout[30..0], gdecar_latch_gen_gdecar_latch_scout[31])
    gdecar_latch_gen_gdecar_latch_scin <= cat(gdecar_latch_gen_gdecar_latch_scout[30..0], gesr_latch_gen_gesr_latch_scout[16])
    gesr_latch_gen_gesr_latch_scin <= cat(gesr_latch_gen_gesr_latch_scout[15..0], gpir_latch_gen_gpir_latch_scout[31])
    gpir_latch_gen_gpir_latch_scin <= cat(gpir_latch_gen_gpir_latch_scout[30..0], gsrr0_latch_gen_gsrr0_latch_scout[61])
    gsrr0_latch_gen_gsrr0_latch_scin <= cat(gsrr0_latch_gen_gsrr0_latch_scout[60..0], gsrr1_latch_gen_gsrr1_latch_scout[13])
    gsrr1_latch_gen_gsrr1_latch_scin <= cat(gsrr1_latch_gen_gsrr1_latch_scout[12..0], gtcr_latch_gen_gtcr_latch_scout[9])
    gtcr_latch_gen_gtcr_latch_scin <= cat(gtcr_latch_gen_gtcr_latch_scout[8..0], gtsr_latch_gen_gtsr_latch_scout[3])
    gtsr_latch_gen_gtsr_latch_scin <= cat(gtsr_latch_gen_gtsr_latch_scout[2..0], mcsr_latch_gen_mcsr_latch_scout[14])
    mcsr_latch_gen_mcsr_latch_scin <= cat(mcsr_latch_gen_mcsr_latch_scout[13..0], mcsrr0_latch_gen_mcsrr0_latch_scout[61])
    mcsrr0_latch_gen_mcsrr0_latch_scin <= cat(mcsrr0_latch_gen_mcsrr0_latch_scout[60..0], mcsrr1_latch_gen_mcsrr1_latch_scout[13])
    mcsrr1_latch_gen_mcsrr1_latch_scin <= cat(mcsrr1_latch_gen_mcsrr1_latch_scout[12..0], msrp_latch_gen_msrp_latch_scout[1])
    msr_latch_scin <= cat(msr_latch_scout[12..0], xucr1_latch_scout[4])
    msrp_latch_gen_msrp_latch_scin <= cat(msrp_latch_gen_msrp_latch_scout[0], siar_latch_scout[63])
    siar_latch_scin <= cat(siar_latch_scout[62..0], srr0_latch_scout[61])
    srr0_latch_scin <= cat(srr0_latch_scout[60..0], srr1_latch_scout[13])
    srr1_latch_scin <= cat(srr1_latch_scout[12..0], tcr_latch_gen_tcr_latch_scout[11])
    tcr_latch_gen_tcr_latch_scin <= cat(tcr_latch_gen_tcr_latch_scout[10..0], tsr_latch_gen_tsr_latch_scout[4])
    tsr_latch_gen_tsr_latch_scin <= cat(tsr_latch_gen_tsr_latch_scout[3..0], udec_latch_gen_udec_latch_scout[31])
    udec_latch_gen_udec_latch_scin <= cat(udec_latch_gen_udec_latch_scout[30..0], dvc1_latch_gen_dvc1_latch_scout[63])
    xucr1_latch_scin <= cat(xucr1_latch_scout[3..0], ccfg_scan_in)
    dvc1_latch_gen_dvc1_latch_scin <= cat(dvc1_latch_gen_dvc1_latch_scout[62..0], dvc2_latch_gen_dvc2_latch_scout[63])
    dvc2_latch_gen_dvc2_latch_scin <= cat(dvc2_latch_gen_dvc2_latch_scout[62..0], iu_xu_act_latch_scout)
    iu_xu_act_latch_act <= lit(1, width: 1)
    iu_xu_act_latch_scin <= exx_act_latch_scout[1]
    exx_act_latch_act <= lit(1, width: 1)
    exx_act_latch_scin <= cat(exx_act_latch_scout[0], ex2_is_mfmsr_latch_scout)
    ex2_is_mfmsr_latch_act <= exx_act_1_1
    ex2_is_mfmsr_latch_scin <= ex2_wrtee_latch_scout
    ex2_wrtee_latch_act <= exx_act_1_1
    ex2_wrtee_latch_scin <= ex2_wrteei_latch_scout
    ex2_wrteei_latch_act <= exx_act_1_1
    ex2_wrteei_latch_scin <= ex2_dnh_latch_scout
    ex2_dnh_latch_act <= exx_act_1_1
    ex2_dnh_latch_scin <= ex2_is_mtmsr_latch_scout
    ex2_is_mtmsr_latch_act <= exx_act_1_1
    ex2_is_mtmsr_latch_scin <= ex2_is_mtspr_latch_scout
    ex2_is_mtspr_latch_act <= exx_act_1_1
    ex2_is_mtspr_latch_scin <= ex2_instr_latch_scout[14]
    ex2_instr_latch_act <= exx_act_1_1
    ex2_instr_latch_scin <= cat(ex2_instr_latch_scout[13..0], ex3_is_mtspr_latch_scout)
    ex3_is_mtspr_latch_act <= exx_act_0_0
    ex3_is_mtspr_latch_scin <= ex3_instr_latch_scout[14]
    ex3_instr_latch_act <= exx_act_0_0
    ex3_instr_latch_scin <= cat(ex3_instr_latch_scout[13..0], ex3_wrtee_latch_scout)
    ex3_wrtee_latch_act <= exx_act_0_0
    ex3_wrtee_latch_scin <= ex3_wrteei_latch_scout
    ex3_wrteei_latch_act <= exx_act_0_0
    ex3_wrteei_latch_scin <= ex3_dnh_latch_scout
    ex3_dnh_latch_act <= exx_act_0_0
    ex3_dnh_latch_scin <= ex3_is_mtmsr_latch_scout
    ex3_is_mtmsr_latch_act <= exx_act_0_0
    ex3_is_mtmsr_latch_scin <= iu_rfi_latch_scout
    iu_rfi_latch_act <= lit(1, width: 1)
    iu_rfi_latch_scin <= iu_rfgi_latch_scout
    iu_rfgi_latch_act <= lit(1, width: 1)
    iu_rfgi_latch_scin <= iu_rfci_latch_scout
    iu_rfci_latch_act <= lit(1, width: 1)
    iu_rfci_latch_scin <= iu_rfmci_latch_scout
    iu_rfmci_latch_act <= lit(1, width: 1)
    iu_rfmci_latch_scin <= iu_int_latch_scout
    iu_int_latch_scin <= iu_gint_latch_scout
    iu_gint_latch_scin <= iu_cint_latch_scout
    iu_cint_latch_scin <= iu_mcint_latch_scout
    iu_mcint_latch_scin <= iu_dear_latch_scout[63]
    iu_dear_latch_scin <= cat(iu_dear_latch_scout[62..0], iu_nia_latch_scout[61])
    iu_nia_latch_scin <= cat(iu_nia_latch_scout[60..0], iu_esr_latch_scout[16])
    iu_esr_latch_scin <= cat(iu_esr_latch_scout[15..0], iu_mcsr_latch_scout[14])
    iu_mcsr_latch_scin <= cat(iu_mcsr_latch_scout[13..0], iu_dbsr_latch_scout[18])
    iu_dbsr_latch_scin <= cat(iu_dbsr_latch_scout[17..0], iu_dear_update_latch_scout)
    iu_dear_update_latch_scin <= iu_dbsr_update_latch_scout
    iu_dbsr_update_latch_scin <= iu_esr_update_latch_scout
    iu_esr_update_latch_scin <= iu_force_gsrr_latch_scout
    iu_force_gsrr_latch_scin <= iu_dbsr_ude_latch_scout
    iu_dbsr_ude_latch_act <= lit(1, width: 1)
    iu_dbsr_ude_latch_scin <= iu_dbsr_ide_latch_scout
    iu_dbsr_ide_latch_act <= lit(1, width: 1)
    iu_dbsr_ide_latch_scin <= ex3_spr_wd_latch_scout[63]
    ex3_spr_wd_latch_act <= exx_act_data_0_0
    ex3_spr_wd_latch_scin <= cat(ex3_spr_wd_latch_scout[62..0], ex3_tid_rpwr_latch_scout[7])
    ex3_tid_rpwr_latch_act <= lit(1, width: 1)
    ex3_tid_rpwr_latch_scin <= cat(ex3_tid_rpwr_latch_scout[6..0], ex3_tspr_rt_latch_scout[63])
    ex3_tspr_rt_latch_act <= exx_act_data_0_0
    ex3_tspr_rt_latch_scin <= cat(ex3_tspr_rt_latch_scout[62..0], fit_tb_tap_latch_scout)
    fit_tb_tap_latch_act <= lit(1, width: 1)
    fit_tb_tap_latch_scin <= wdog_tb_tap_latch_scout
    wdog_tb_tap_latch_act <= lit(1, width: 1)
    wdog_tb_tap_latch_scin <= gfit_tb_tap_latch_scout
    gfit_tb_tap_latch_act <= lit(1, width: 1)
    gfit_tb_tap_latch_scin <= gwdog_tb_tap_latch_scout
    gwdog_tb_tap_latch_act <= lit(1, width: 1)
    gwdog_tb_tap_latch_scin <= hang_pulse_latch_scout[3]
    hang_pulse_latch_act <= lit(1, width: 1)
    hang_pulse_latch_scin <= cat(hang_pulse_latch_scout[2..0], lltap_latch_scout)
    lltap_latch_act <= lit(1, width: 1)
    lltap_latch_scin <= llcnt_latch_scout[1]
    llcnt_latch_act <= lit(1, width: 1)
    llcnt_latch_scin <= cat(llcnt_latch_scout[0], msrovride_pr_latch_scout)
    msrovride_pr_latch_act <= lit(1, width: 1)
    msrovride_pr_latch_scin <= msrovride_gs_latch_scout
    msrovride_gs_latch_act <= lit(1, width: 1)
    msrovride_gs_latch_scin <= msrovride_de_latch_scout
    msrovride_de_latch_act <= lit(1, width: 1)
    msrovride_de_latch_scin <= an_ac_ext_interrupt_latch_scout
    an_ac_ext_interrupt_latch_act <= lit(1, width: 1)
    an_ac_ext_interrupt_latch_scin <= an_ac_crit_interrupt_latch_scout
    an_ac_crit_interrupt_latch_act <= lit(1, width: 1)
    an_ac_crit_interrupt_latch_scin <= an_ac_perf_interrupt_latch_scout
    an_ac_perf_interrupt_latch_act <= lit(1, width: 1)
    an_ac_perf_interrupt_latch_scin <= an_ac_perf_interrupt2_latch_scout
    an_ac_perf_interrupt2_latch_act <= lit(1, width: 1)
    an_ac_perf_interrupt2_latch_scin <= mux_msr_gs_latch_scout[2]
    mux_msr_gs_latch_act <= lit(1, width: 1)
    mux_msr_gs_latch_scin <= cat(mux_msr_gs_latch_scout[1..0], mux_msr_pr_latch_scout)
    mux_msr_pr_latch_act <= lit(1, width: 1)
    mux_msr_pr_latch_scin <= err_llbust_attempt_latch_scout
    err_llbust_attempt_latch_act <= lit(1, width: 1)
    err_llbust_attempt_latch_scin <= err_llbust_failed_latch_scout
    err_llbust_failed_latch_act <= lit(1, width: 1)
    err_llbust_failed_latch_scin <= inj_llbust_attempt_latch_scout
    inj_llbust_attempt_latch_act <= lit(1, width: 1)
    inj_llbust_attempt_latch_scin <= inj_llbust_failed_latch_scout
    inj_llbust_failed_latch_act <= lit(1, width: 1)
    inj_llbust_failed_latch_scin <= an_ac_external_mchk_latch_scout
    an_ac_external_mchk_latch_act <= lit(1, width: 1)
    an_ac_external_mchk_latch_scin <= mchk_interrupt_latch_scout
    mchk_interrupt_latch_act <= lit(1, width: 1)
    mchk_interrupt_latch_scin <= crit_interrupt_latch_scout
    crit_interrupt_latch_act <= lit(1, width: 1)
    crit_interrupt_latch_scin <= wdog_interrupt_latch_scout
    wdog_interrupt_latch_act <= lit(1, width: 1)
    wdog_interrupt_latch_scin <= dec_interrupt_latch_scout
    dec_interrupt_latch_act <= lit(1, width: 1)
    dec_interrupt_latch_scin <= udec_interrupt_latch_scout
    udec_interrupt_latch_act <= lit(1, width: 1)
    udec_interrupt_latch_scin <= perf_interrupt_latch_scout
    perf_interrupt_latch_act <= lit(1, width: 1)
    perf_interrupt_latch_scin <= fit_interrupt_latch_scout
    fit_interrupt_latch_act <= lit(1, width: 1)
    fit_interrupt_latch_scin <= ext_interrupt_latch_scout
    ext_interrupt_latch_act <= lit(1, width: 1)
    ext_interrupt_latch_scin <= gwdog_interrupt_latch_scout
    gwdog_interrupt_latch_act <= lit(1, width: 1)
    gwdog_interrupt_latch_scin <= gdec_interrupt_latch_scout
    gdec_interrupt_latch_act <= lit(1, width: 1)
    gdec_interrupt_latch_scin <= gfit_interrupt_latch_scout
    gfit_interrupt_latch_act <= lit(1, width: 1)
    gfit_interrupt_latch_scin <= single_instr_mode_latch_scout
    single_instr_mode_latch_act <= lit(1, width: 1)
    single_instr_mode_latch_scin <= single_instr_mode_2_latch_scout
    single_instr_mode_2_latch_act <= lit(1, width: 1)
    single_instr_mode_2_latch_scin <= machine_check_latch_scout
    machine_check_latch_act <= lit(1, width: 1)
    machine_check_latch_scin <= raise_iss_pri_latch_scout
    raise_iss_pri_latch_act <= lit(1, width: 1)
    raise_iss_pri_latch_scin <= raise_iss_pri_2_latch_scout
    raise_iss_pri_2_latch_act <= lit(1, width: 1)
    raise_iss_pri_2_latch_scin <= pc_xu_inj_wdt_reset_latch_scout
    pc_xu_inj_wdt_reset_latch_act <= lit(1, width: 1)
    pc_xu_inj_wdt_reset_latch_scin <= err_wdt_reset_latch_scout
    err_wdt_reset_latch_act <= lit(1, width: 1)
    err_wdt_reset_latch_scin <= ram_active_latch_scout
    ram_active_latch_act <= lit(1, width: 1)
    ram_active_latch_scin <= timebase_taps_latch_scout[9]
    timebase_taps_latch_act <= lit(1, width: 1)
    timebase_taps_latch_scin <= cat(timebase_taps_latch_scout[8..0], dbsr_mrr_latch_scout[1])
    dbsr_mrr_latch_scin <= cat(dbsr_mrr_latch_scout[0], tsr_wrs_latch_scout[1])
    tsr_wrs_latch_scin <= cat(tsr_wrs_latch_scout[0], iac1_en_latch_scout)
    iac1_en_latch_act <= lit(1, width: 1)
    iac1_en_latch_scin <= iac2_en_latch_scout
    iac2_en_latch_act <= lit(1, width: 1)
    iac2_en_latch_scin <= iac3_en_latch_scout
    iac3_en_latch_act <= lit(1, width: 1)
    iac3_en_latch_scin <= iac4_en_latch_scout
    iac4_en_latch_act <= lit(1, width: 1)
    iac4_en_latch_scin <= ex3_dnh_val_latch_scout
    ex3_dnh_val_latch_act <= lit(1, width: 1)
    ex3_dnh_val_latch_scin <= an_ac_perf_interrupt_edge_latch_scout
    an_ac_perf_interrupt_edge_latch_act <= lit(1, width: 1)
    an_ac_perf_interrupt_edge_latch_scin <= spare_0_latch_scanout[15]
    spare_0_lcb_act <= lit(1, width: 1)
    spare_0_latch_scanin <= cat(spare_0_latch_scanout[14..0], scan_in)
    exx_act_0_0 <= exx_act_q[0]
    exx_act_1_1 <= exx_act_q[1]
    exx_act <= cat(exx_act_1_1, exx_act_0_0)
    exx_act_data_0_0 <= exx_act_0_0
    exx_act_data_1_1 <= exx_act_1_1
    exx_act_data <= cat(exx_act_data_1_1, exx_act_data_0_0)
    ex3_msr_di2_2_0 <= cat(ex3_spr_wd[8], ex3_spr_wd[5], ex3_spr_wd[4])
    ex3_msr_di2_3_3 <= mux(((msrp_q[0] & msr_q[12]) == lit(1, width: 1)), msr_q[3], ex3_spr_wd[9])
    ex3_msr_di2_10_4 <= cat(
      ex3_spr_wd[25], ex3_spr_wd[17], ex3_spr_wd[15], ex3_spr_wd[14], ex3_spr_wd[13], ex3_spr_wd[12],
      ex3_spr_wd[11]
    )
    ex3_msr_di2_11_11 <= mux(((msrp_q[1] & msr_q[12]) == lit(1, width: 1)), msr_q[11], ex3_spr_wd[26])
    ex3_msr_di2_12_12 <= (ex3_spr_wd[28] | msr_q[12])
    ex3_msr_di2_13_13 <= ex3_spr_wd[31]
    ex3_msr_di2 <= cat(
      ex3_msr_di2_13_13, ex3_msr_di2_12_12, ex3_msr_di2_11_11, ex3_msr_di2_10_4, ex3_msr_di2_3_3,
      ex3_msr_di2_2_0
    )
    ex3_msr_mask_2_0 <= iu_any_int.replicate(3)
    ex3_msr_mask_3_3 <= (iu_mcint_q | iu_cint_q)
    ex3_msr_mask_7_6 <= iu_any_int.replicate(2)
    ex3_msr_mask_9_9 <= (iu_mcint_q | iu_cint_q)
    ex3_msr_mask_11_11 <= (iu_any_hint | (iu_gint_q & (~msrp_q[1])))
    ex3_msr_mask <= cat(
      lit(0, width: 1), iu_any_hint, ex3_msr_mask_11_11, iu_any_int, ex3_msr_mask_9_9, iu_any_int,
      ex3_msr_mask_7_6, iu_mcint_q, iu_any_int, ex3_msr_mask_3_3, ex3_msr_mask_2_0
    )
    ex3_msr_in_7_0 <= ex3_msr_mux[7..0]
    ex3_msr_in_8_8 <= case_expr(cat(ex3_wrteei, ex3_wrtee), {
      2 => ex3_instr_q[4],
      1 => ex3_spr_wd[15]
    }, default: ex3_msr_mux[8], width: 1)
    ex3_msr_in_12_9 <= ex3_msr_mux[12..9]
    ex3_msr_in_13_13 <= case_expr(cat(iu_any_hint, iu_gint_q), {
      2 => spr_epcr_icm,
      1 => spr_epcr_gicm
    }, default: ex3_msr_mux[13], width: 1)
    ex3_msr_in <= cat(ex3_msr_in_13_13, ex3_msr_in_12_9, ex3_msr_in_8_8, ex3_msr_in_7_0)
    iu_rfgi_msr_2_0 <= gsrr1_q[2..0]
    iu_rfgi_msr_3_3 <= mux(((msrp_q[0] & msr_q[12]) == lit(1, width: 1)), msr_q[3], gsrr1_q[3])
    iu_rfgi_msr_10_4 <= gsrr1_q[10..4]
    iu_rfgi_msr_11_11 <= mux(((msrp_q[1] & msr_q[12]) == lit(1, width: 1)), msr_q[11], gsrr1_q[11])
    iu_rfgi_msr_12_12 <= mux((msr_q[12] == lit(1, width: 1)), msr_q[12], gsrr1_q[12])
    iu_rfgi_msr_13_13 <= gsrr1_q[13]
    iu_rfgi_msr <= cat(
      iu_rfgi_msr_13_13, iu_rfgi_msr_12_12, iu_rfgi_msr_11_11, iu_rfgi_msr_10_4, iu_rfgi_msr_3_3,
      iu_rfgi_msr_2_0
    )
    llstate_0_0 <= (llcnt_q[0] | (llcnt_q[1] & (~cspr_tspr_llpri)))
    llstate_1_1 <= llcnt_q[1]
    llstate <= cat(llstate_1_1, llstate_0_0)
    iac_us_en_0_0 <= (((~spr_dbcr1_iac4us[1]) & (~spr_dbcr1_iac4us[0])) | (spr_dbcr1_iac4us[1] & (~(spr_dbcr1_iac4us[0] ^ spr_msr_pr))))
    iac_us_en_1_1 <= (((~spr_dbcr1_iac3us[1]) & (~spr_dbcr1_iac3us[0])) | (spr_dbcr1_iac3us[1] & (~(spr_dbcr1_iac3us[0] ^ spr_msr_pr))))
    iac_us_en_2_2 <= (((~spr_dbcr1_iac2us[1]) & (~spr_dbcr1_iac2us[0])) | (spr_dbcr1_iac2us[1] & (~(spr_dbcr1_iac2us[0] ^ spr_msr_pr))))
    iac_us_en_3_3 <= (((~spr_dbcr1_iac1us[1]) & (~spr_dbcr1_iac1us[0])) | (spr_dbcr1_iac1us[1] & (~(spr_dbcr1_iac1us[0] ^ spr_msr_pr))))
    iac_us_en <= cat(iac_us_en_3_3, iac_us_en_2_2, iac_us_en_1_1, iac_us_en_0_0)
    iac_er_en_0_0 <= (((~spr_dbcr1_iac4er[1]) & (~spr_dbcr1_iac4er[0])) | (spr_dbcr1_iac4er[1] & (~(spr_dbcr1_iac4er[0] ^ spr_msr_is))))
    iac_er_en_1_1 <= (((~spr_dbcr1_iac3er[1]) & (~spr_dbcr1_iac3er[0])) | (spr_dbcr1_iac3er[1] & (~(spr_dbcr1_iac3er[0] ^ spr_msr_is))))
    iac_er_en_2_2 <= (((~spr_dbcr1_iac2er[1]) & (~spr_dbcr1_iac2er[0])) | (spr_dbcr1_iac2er[1] & (~(spr_dbcr1_iac2er[0] ^ spr_msr_is))))
    iac_er_en_3_3 <= (((~spr_dbcr1_iac1er[1]) & (~spr_dbcr1_iac1er[0])) | (spr_dbcr1_iac1er[1] & (~(spr_dbcr1_iac1er[0] ^ spr_msr_is))))
    iac_er_en <= cat(iac_er_en_3_3, iac_er_en_2_2, iac_er_en_1_1, iac_er_en_0_0)
    _int_rest_ifar_29_0_66 = (((srr0_q[29..0] & iu_rfi_q.replicate(30)) | (gsrr0_q[29..0] & iu_rfgi_q.replicate(30))) | (csrr0_q[29..0] & iu_rfci_q.replicate(30)))
    int_rest_ifar_29_0 <= (_int_rest_ifar_29_0_66 | (mcsrr0_q[29..0] & iu_rfmci_q.replicate(30)))
    _int_rest_ifar_61_30_67 = ((srr0_q[61..30] & (iu_rfi_q & spr_srr1_cm).replicate(32)) | (gsrr0_q[61..30] & (iu_rfgi_q & spr_gsrr1_cm).replicate(32)))
    int_rest_ifar_61_30 <= ((_int_rest_ifar_61_30_67 | (csrr0_q[61..30] & (iu_rfci_q & spr_csrr1_cm).replicate(32))) | (mcsrr0_q[61..30] & (iu_rfmci_q & spr_mcsrr1_cm).replicate(32)))
    int_rest_ifar <= cat(int_rest_ifar_61_30, int_rest_ifar_29_0)
    tspr_cspr_ex3_tspr_rt_0_0 <= (ex3_tspr_rt_q[0] & ex3_tid_rpwr_q[0])
    tspr_cspr_ex3_tspr_rt_1_1 <= (ex3_tspr_rt_q[1] & ex3_tid_rpwr_q[1])
    tspr_cspr_ex3_tspr_rt_2_2 <= (ex3_tspr_rt_q[2] & ex3_tid_rpwr_q[2])
    tspr_cspr_ex3_tspr_rt_3_3 <= (ex3_tspr_rt_q[3] & ex3_tid_rpwr_q[3])
    tspr_cspr_ex3_tspr_rt_4_4 <= (ex3_tspr_rt_q[4] & ex3_tid_rpwr_q[4])
    tspr_cspr_ex3_tspr_rt_5_5 <= (ex3_tspr_rt_q[5] & ex3_tid_rpwr_q[5])
    tspr_cspr_ex3_tspr_rt_6_6 <= (ex3_tspr_rt_q[6] & ex3_tid_rpwr_q[6])
    tspr_cspr_ex3_tspr_rt_7_7 <= (ex3_tspr_rt_q[7] & ex3_tid_rpwr_q[7])
    tspr_cspr_ex3_tspr_rt_8_8 <= (ex3_tspr_rt_q[8] & ex3_tid_rpwr_q[0])
    tspr_cspr_ex3_tspr_rt_9_9 <= (ex3_tspr_rt_q[9] & ex3_tid_rpwr_q[1])
    tspr_cspr_ex3_tspr_rt_10_10 <= (ex3_tspr_rt_q[10] & ex3_tid_rpwr_q[2])
    tspr_cspr_ex3_tspr_rt_11_11 <= (ex3_tspr_rt_q[11] & ex3_tid_rpwr_q[3])
    tspr_cspr_ex3_tspr_rt_12_12 <= (ex3_tspr_rt_q[12] & ex3_tid_rpwr_q[4])
    tspr_cspr_ex3_tspr_rt_13_13 <= (ex3_tspr_rt_q[13] & ex3_tid_rpwr_q[5])
    tspr_cspr_ex3_tspr_rt_14_14 <= (ex3_tspr_rt_q[14] & ex3_tid_rpwr_q[6])
    tspr_cspr_ex3_tspr_rt_15_15 <= (ex3_tspr_rt_q[15] & ex3_tid_rpwr_q[7])
    tspr_cspr_ex3_tspr_rt_16_16 <= (ex3_tspr_rt_q[16] & ex3_tid_rpwr_q[0])
    tspr_cspr_ex3_tspr_rt_17_17 <= (ex3_tspr_rt_q[17] & ex3_tid_rpwr_q[1])
    tspr_cspr_ex3_tspr_rt_18_18 <= (ex3_tspr_rt_q[18] & ex3_tid_rpwr_q[2])
    tspr_cspr_ex3_tspr_rt_19_19 <= (ex3_tspr_rt_q[19] & ex3_tid_rpwr_q[3])
    tspr_cspr_ex3_tspr_rt_20_20 <= (ex3_tspr_rt_q[20] & ex3_tid_rpwr_q[4])
    tspr_cspr_ex3_tspr_rt_21_21 <= (ex3_tspr_rt_q[21] & ex3_tid_rpwr_q[5])
    tspr_cspr_ex3_tspr_rt_22_22 <= (ex3_tspr_rt_q[22] & ex3_tid_rpwr_q[6])
    tspr_cspr_ex3_tspr_rt_23_23 <= (ex3_tspr_rt_q[23] & ex3_tid_rpwr_q[7])
    tspr_cspr_ex3_tspr_rt_24_24 <= (ex3_tspr_rt_q[24] & ex3_tid_rpwr_q[0])
    tspr_cspr_ex3_tspr_rt_25_25 <= (ex3_tspr_rt_q[25] & ex3_tid_rpwr_q[1])
    tspr_cspr_ex3_tspr_rt_26_26 <= (ex3_tspr_rt_q[26] & ex3_tid_rpwr_q[2])
    tspr_cspr_ex3_tspr_rt_27_27 <= (ex3_tspr_rt_q[27] & ex3_tid_rpwr_q[3])
    tspr_cspr_ex3_tspr_rt_28_28 <= (ex3_tspr_rt_q[28] & ex3_tid_rpwr_q[4])
    tspr_cspr_ex3_tspr_rt_29_29 <= (ex3_tspr_rt_q[29] & ex3_tid_rpwr_q[5])
    tspr_cspr_ex3_tspr_rt_30_30 <= (ex3_tspr_rt_q[30] & ex3_tid_rpwr_q[6])
    tspr_cspr_ex3_tspr_rt_31_31 <= (ex3_tspr_rt_q[31] & ex3_tid_rpwr_q[7])
    tspr_cspr_ex3_tspr_rt_32_32 <= (ex3_tspr_rt_q[32] & ex3_tid_rpwr_q[0])
    tspr_cspr_ex3_tspr_rt_33_33 <= (ex3_tspr_rt_q[33] & ex3_tid_rpwr_q[1])
    tspr_cspr_ex3_tspr_rt_34_34 <= (ex3_tspr_rt_q[34] & ex3_tid_rpwr_q[2])
    tspr_cspr_ex3_tspr_rt_35_35 <= (ex3_tspr_rt_q[35] & ex3_tid_rpwr_q[3])
    tspr_cspr_ex3_tspr_rt_36_36 <= (ex3_tspr_rt_q[36] & ex3_tid_rpwr_q[4])
    tspr_cspr_ex3_tspr_rt_37_37 <= (ex3_tspr_rt_q[37] & ex3_tid_rpwr_q[5])
    tspr_cspr_ex3_tspr_rt_38_38 <= (ex3_tspr_rt_q[38] & ex3_tid_rpwr_q[6])
    tspr_cspr_ex3_tspr_rt_39_39 <= (ex3_tspr_rt_q[39] & ex3_tid_rpwr_q[7])
    tspr_cspr_ex3_tspr_rt_40_40 <= (ex3_tspr_rt_q[40] & ex3_tid_rpwr_q[0])
    tspr_cspr_ex3_tspr_rt_41_41 <= (ex3_tspr_rt_q[41] & ex3_tid_rpwr_q[1])
    tspr_cspr_ex3_tspr_rt_42_42 <= (ex3_tspr_rt_q[42] & ex3_tid_rpwr_q[2])
    tspr_cspr_ex3_tspr_rt_43_43 <= (ex3_tspr_rt_q[43] & ex3_tid_rpwr_q[3])
    tspr_cspr_ex3_tspr_rt_44_44 <= (ex3_tspr_rt_q[44] & ex3_tid_rpwr_q[4])
    tspr_cspr_ex3_tspr_rt_45_45 <= (ex3_tspr_rt_q[45] & ex3_tid_rpwr_q[5])
    tspr_cspr_ex3_tspr_rt_46_46 <= (ex3_tspr_rt_q[46] & ex3_tid_rpwr_q[6])
    tspr_cspr_ex3_tspr_rt_47_47 <= (ex3_tspr_rt_q[47] & ex3_tid_rpwr_q[7])
    tspr_cspr_ex3_tspr_rt_48_48 <= (ex3_tspr_rt_q[48] & ex3_tid_rpwr_q[0])
    tspr_cspr_ex3_tspr_rt_49_49 <= (ex3_tspr_rt_q[49] & ex3_tid_rpwr_q[1])
    tspr_cspr_ex3_tspr_rt_50_50 <= (ex3_tspr_rt_q[50] & ex3_tid_rpwr_q[2])
    tspr_cspr_ex3_tspr_rt_51_51 <= (ex3_tspr_rt_q[51] & ex3_tid_rpwr_q[3])
    tspr_cspr_ex3_tspr_rt_52_52 <= (ex3_tspr_rt_q[52] & ex3_tid_rpwr_q[4])
    tspr_cspr_ex3_tspr_rt_53_53 <= (ex3_tspr_rt_q[53] & ex3_tid_rpwr_q[5])
    tspr_cspr_ex3_tspr_rt_54_54 <= (ex3_tspr_rt_q[54] & ex3_tid_rpwr_q[6])
    tspr_cspr_ex3_tspr_rt_55_55 <= (ex3_tspr_rt_q[55] & ex3_tid_rpwr_q[7])
    tspr_cspr_ex3_tspr_rt_56_56 <= (ex3_tspr_rt_q[56] & ex3_tid_rpwr_q[0])
    tspr_cspr_ex3_tspr_rt_57_57 <= (ex3_tspr_rt_q[57] & ex3_tid_rpwr_q[1])
    tspr_cspr_ex3_tspr_rt_58_58 <= (ex3_tspr_rt_q[58] & ex3_tid_rpwr_q[2])
    tspr_cspr_ex3_tspr_rt_59_59 <= (ex3_tspr_rt_q[59] & ex3_tid_rpwr_q[3])
    tspr_cspr_ex3_tspr_rt_60_60 <= (ex3_tspr_rt_q[60] & ex3_tid_rpwr_q[4])
    tspr_cspr_ex3_tspr_rt_61_61 <= (ex3_tspr_rt_q[61] & ex3_tid_rpwr_q[5])
    tspr_cspr_ex3_tspr_rt_62_62 <= (ex3_tspr_rt_q[62] & ex3_tid_rpwr_q[6])
    tspr_cspr_ex3_tspr_rt_63_63 <= (ex3_tspr_rt_q[63] & ex3_tid_rpwr_q[7])
    tspr_cspr_ex3_tspr_rt <= cat(
      tspr_cspr_ex3_tspr_rt_63_63, tspr_cspr_ex3_tspr_rt_62_62, tspr_cspr_ex3_tspr_rt_61_61,
      tspr_cspr_ex3_tspr_rt_60_60, tspr_cspr_ex3_tspr_rt_59_59, tspr_cspr_ex3_tspr_rt_58_58,
      tspr_cspr_ex3_tspr_rt_57_57, tspr_cspr_ex3_tspr_rt_56_56, tspr_cspr_ex3_tspr_rt_55_55,
      tspr_cspr_ex3_tspr_rt_54_54, tspr_cspr_ex3_tspr_rt_53_53, tspr_cspr_ex3_tspr_rt_52_52,
      tspr_cspr_ex3_tspr_rt_51_51, tspr_cspr_ex3_tspr_rt_50_50, tspr_cspr_ex3_tspr_rt_49_49,
      tspr_cspr_ex3_tspr_rt_48_48, tspr_cspr_ex3_tspr_rt_47_47, tspr_cspr_ex3_tspr_rt_46_46,
      tspr_cspr_ex3_tspr_rt_45_45, tspr_cspr_ex3_tspr_rt_44_44, tspr_cspr_ex3_tspr_rt_43_43,
      tspr_cspr_ex3_tspr_rt_42_42, tspr_cspr_ex3_tspr_rt_41_41, tspr_cspr_ex3_tspr_rt_40_40,
      tspr_cspr_ex3_tspr_rt_39_39, tspr_cspr_ex3_tspr_rt_38_38, tspr_cspr_ex3_tspr_rt_37_37,
      tspr_cspr_ex3_tspr_rt_36_36, tspr_cspr_ex3_tspr_rt_35_35, tspr_cspr_ex3_tspr_rt_34_34,
      tspr_cspr_ex3_tspr_rt_33_33, tspr_cspr_ex3_tspr_rt_32_32, tspr_cspr_ex3_tspr_rt_31_31,
      tspr_cspr_ex3_tspr_rt_30_30, tspr_cspr_ex3_tspr_rt_29_29, tspr_cspr_ex3_tspr_rt_28_28,
      tspr_cspr_ex3_tspr_rt_27_27, tspr_cspr_ex3_tspr_rt_26_26, tspr_cspr_ex3_tspr_rt_25_25,
      tspr_cspr_ex3_tspr_rt_24_24, tspr_cspr_ex3_tspr_rt_23_23, tspr_cspr_ex3_tspr_rt_22_22,
      tspr_cspr_ex3_tspr_rt_21_21, tspr_cspr_ex3_tspr_rt_20_20, tspr_cspr_ex3_tspr_rt_19_19,
      tspr_cspr_ex3_tspr_rt_18_18, tspr_cspr_ex3_tspr_rt_17_17, tspr_cspr_ex3_tspr_rt_16_16,
      tspr_cspr_ex3_tspr_rt_15_15, tspr_cspr_ex3_tspr_rt_14_14, tspr_cspr_ex3_tspr_rt_13_13,
      tspr_cspr_ex3_tspr_rt_12_12, tspr_cspr_ex3_tspr_rt_11_11, tspr_cspr_ex3_tspr_rt_10_10,
      tspr_cspr_ex3_tspr_rt_9_9, tspr_cspr_ex3_tspr_rt_8_8, tspr_cspr_ex3_tspr_rt_7_7,
      tspr_cspr_ex3_tspr_rt_6_6, tspr_cspr_ex3_tspr_rt_5_5, tspr_cspr_ex3_tspr_rt_4_4,
      tspr_cspr_ex3_tspr_rt_3_3, tspr_cspr_ex3_tspr_rt_2_2, tspr_cspr_ex3_tspr_rt_1_1,
      tspr_cspr_ex3_tspr_rt_0_0
    )
    sov_ccfg <= cat(ccr3_latch_scout, msr_latch_scout, xucr1_latch_scout)
    sov <= cat(
      csrr0_latch_gen_csrr0_latch_scout, csrr1_latch_gen_csrr1_latch_scout, dbcr1_latch_scout,
      dbsr_latch_scout, dear_latch_scout, dec_latch_scout, decar_latch_gen_decar_latch_scout,
      epcr_latch_gen_epcr_latch_scout, esr_latch_scout, gdear_latch_gen_gdear_latch_scout,
      gdec_latch_gen_gdec_latch_scout, gdecar_latch_gen_gdecar_latch_scout,
      gesr_latch_gen_gesr_latch_scout, gpir_latch_gen_gpir_latch_scout,
      gsrr0_latch_gen_gsrr0_latch_scout, gsrr1_latch_gen_gsrr1_latch_scout,
      gtcr_latch_gen_gtcr_latch_scout, gtsr_latch_gen_gtsr_latch_scout,
      mcsr_latch_gen_mcsr_latch_scout, mcsrr0_latch_gen_mcsrr0_latch_scout,
      mcsrr1_latch_gen_mcsrr1_latch_scout, msrp_latch_gen_msrp_latch_scout, siar_latch_scout,
      srr0_latch_scout, srr1_latch_scout, tcr_latch_gen_tcr_latch_scout,
      tsr_latch_gen_tsr_latch_scout, udec_latch_gen_udec_latch_scout, dvc1_latch_gen_dvc1_latch_scout,
      dvc2_latch_gen_dvc2_latch_scout, iu_xu_act_latch_scout, exx_act_latch_scout,
      ex2_is_mfmsr_latch_scout, ex2_wrtee_latch_scout, ex2_wrteei_latch_scout, ex2_dnh_latch_scout,
      ex2_is_mtmsr_latch_scout, ex2_is_mtspr_latch_scout, ex2_instr_latch_scout,
      ex3_is_mtspr_latch_scout, ex3_instr_latch_scout, ex3_wrtee_latch_scout, ex3_wrteei_latch_scout,
      ex3_dnh_latch_scout, ex3_is_mtmsr_latch_scout, iu_rfi_latch_scout, iu_rfgi_latch_scout,
      iu_rfci_latch_scout, iu_rfmci_latch_scout, iu_int_latch_scout, iu_gint_latch_scout,
      iu_cint_latch_scout, iu_mcint_latch_scout, iu_dear_latch_scout, iu_nia_latch_scout,
      iu_esr_latch_scout, iu_mcsr_latch_scout, iu_dbsr_latch_scout, iu_dear_update_latch_scout,
      iu_dbsr_update_latch_scout, iu_esr_update_latch_scout, iu_force_gsrr_latch_scout,
      iu_dbsr_ude_latch_scout, iu_dbsr_ide_latch_scout, ex3_spr_wd_latch_scout,
      ex3_tid_rpwr_latch_scout, ex3_tspr_rt_latch_scout, fit_tb_tap_latch_scout,
      wdog_tb_tap_latch_scout, gfit_tb_tap_latch_scout, gwdog_tb_tap_latch_scout,
      hang_pulse_latch_scout, lltap_latch_scout, llcnt_latch_scout, msrovride_pr_latch_scout,
      msrovride_gs_latch_scout, msrovride_de_latch_scout, an_ac_ext_interrupt_latch_scout,
      an_ac_crit_interrupt_latch_scout, an_ac_perf_interrupt_latch_scout,
      an_ac_perf_interrupt2_latch_scout, mux_msr_gs_latch_scout, mux_msr_pr_latch_scout,
      err_llbust_attempt_latch_scout, err_llbust_failed_latch_scout, inj_llbust_attempt_latch_scout,
      inj_llbust_failed_latch_scout, an_ac_external_mchk_latch_scout, mchk_interrupt_latch_scout,
      crit_interrupt_latch_scout, wdog_interrupt_latch_scout, dec_interrupt_latch_scout,
      udec_interrupt_latch_scout, perf_interrupt_latch_scout, fit_interrupt_latch_scout,
      ext_interrupt_latch_scout, gwdog_interrupt_latch_scout, gdec_interrupt_latch_scout,
      gfit_interrupt_latch_scout, single_instr_mode_latch_scout, single_instr_mode_2_latch_scout,
      machine_check_latch_scout, raise_iss_pri_latch_scout, raise_iss_pri_2_latch_scout,
      pc_xu_inj_wdt_reset_latch_scout, err_wdt_reset_latch_scout, ram_active_latch_scout,
      timebase_taps_latch_scout, dbsr_mrr_latch_scout, tsr_wrs_latch_scout, iac1_en_latch_scout,
      iac2_en_latch_scout, iac3_en_latch_scout, iac4_en_latch_scout, ex3_dnh_val_latch_scout,
      an_ac_perf_interrupt_edge_latch_scout, spare_0_latch_scanout
    )
    sov_dcfg <= cat(dbcr0_latch_scout, dnhdr_latch_scout)
  end
end
