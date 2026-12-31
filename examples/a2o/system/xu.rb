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
# //  Description:  Dual Execution Unit
# //
# //*****************************************************************************

# dev/verilog/work/xu.v:37 (fixed configuration)
class Xu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu"
  end

  input :clk
  input :rst
  input :pc_xu_ccflush_dc
  input :clkoff_dc_b
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :func_sl_force
  input :func_sl_thold_0_b
  input :func_slp_sl_thold_0_b
  input :sg_0
  input :fce_0
  input :scan_in
  output :scan_out
  output :xu_pc_ram_done
  output :xu_pc_ram_data, width: 64
  input :cp_flush
  input :iu_br_t0_flush_ifar, width: 42
  input :cp_next_itag_t0, width: 7
  output :br_iu_execute_vld
  output :br_iu_itag, width: 7
  output :br_iu_taken
  output :br_iu_bta, width: 62
  output :br_iu_gshare, width: 18
  output :br_iu_ls_ptr, width: 3
  output :br_iu_ls_data, width: 20
  output :br_iu_ls_update
  output :br_iu_redirect
  output :br_iu_perf_events, width: 4
  input :rv_xu0_vld
  input :rv_xu0_s1_v
  input :rv_xu0_s1_p, width: 6
  input :rv_xu0_s2_v
  input :rv_xu0_s2_p, width: 6
  input :rv_xu0_s3_v
  input :rv_xu0_s3_p, width: 6
  input :rv_xu0_ex0_ord
  input :rv_xu0_ex0_fusion, width: 20
  input :rv_xu0_ex0_instr, width: 32
  input :rv_xu0_ex0_ifar, width: 20
  input :rv_xu0_ex0_itag, width: 7
  input :rv_xu0_ex0_ucode, width: 3
  input :rv_xu0_ex0_bta_val
  input :rv_xu0_ex0_pred_bta, width: 20
  input :rv_xu0_ex0_pred
  input :rv_xu0_ex0_ls_ptr, width: 3
  input :rv_xu0_ex0_bh_update
  input :rv_xu0_ex0_gshare, width: 18
  input :rv_xu0_ex0_s1_v
  input :rv_xu0_ex0_s2_v
  input :rv_xu0_ex0_s2_t, width: 3
  input :rv_xu0_ex0_s3_v
  input :rv_xu0_ex0_s3_t, width: 3
  input :rv_xu0_ex0_t1_v
  input :rv_xu0_ex0_t1_p, width: 6
  input :rv_xu0_ex0_t1_t, width: 3
  input :rv_xu0_ex0_t2_v
  input :rv_xu0_ex0_t2_p, width: 6
  input :rv_xu0_ex0_t2_t, width: 3
  input :rv_xu0_ex0_t3_v
  input :rv_xu0_ex0_t3_p, width: 6
  input :rv_xu0_ex0_t3_t, width: 3
  input :rv_xu0_ex0_spec_flush
  input :rv_xu0_ex1_spec_flush
  input :rv_xu0_ex2_spec_flush
  input :rv_xu0_s1_fxu0_sel, width: 11
  input :rv_xu0_s2_fxu0_sel, width: 11
  input :rv_xu0_s3_fxu0_sel, width: 10
  input :rv_xu0_s1_fxu1_sel, width: 6
  input :rv_xu0_s2_fxu1_sel, width: 6
  input :rv_xu0_s3_fxu1_sel, width: 5
  input :rv_xu0_s1_lq_sel, width: 5
  input :rv_xu0_s2_lq_sel, width: 5
  input :rv_xu0_s3_lq_sel, width: 5
  input :rv_xu0_s1_rel_sel, width: 2
  input :rv_xu0_s2_rel_sel, width: 2
  output :xu0_rv_ord_complete
  output :xu0_rv_ord_itag, width: 7
  output :xu0_rv_hold_all
  input :lq_xu_ex5_act
  input :lq_xu_ex5_abort
  input :lq_xu_ex5_rt, width: 64
  input :lq_xu_ex5_data, width: 64
  input :iu_xu_ex5_data, width: 64
  input :lq_xu_ex5_cr, width: 4
  output :xu_iu_ord_ready
  output :xu_iu_act
  output :xu_iu_val
  output :xu_iu_is_eratre
  output :xu_iu_is_eratwe
  output :xu_iu_is_eratsx
  output :xu_iu_is_eratilx
  output :xu_iu_is_erativax
  output :xu_iu_ws, width: 2
  output :xu_iu_t, width: 3
  output :xu_iu_rs_is, width: 9
  output :xu_iu_ra_entry, width: 4
  output :xu_iu_rb, width: 52
  output :xu_iu_rs_data, width: 64
  input :iu_xu_ord_read_done
  input :iu_xu_ord_write_done
  input :iu_xu_ord_n_flush_req
  input :iu_xu_ord_par_err
  output :xu_lq_ord_ready
  output :xu_lq_act
  output :xu_lq_val
  output :xu_lq_hold_req
  output :xu_lq_is_eratre
  output :xu_lq_is_eratwe
  output :xu_lq_is_eratsx
  output :xu_lq_is_eratilx
  output :xu_lq_ws, width: 2
  output :xu_lq_t, width: 3
  output :xu_lq_rs_is, width: 9
  output :xu_lq_ra_entry, width: 5
  output :xu_lq_rb, width: 52
  output :xu_lq_rs_data, width: 64
  input :lq_xu_ord_read_done
  input :lq_xu_ord_write_done
  input :lq_xu_ord_n_flush_req
  input :lq_xu_ord_par_err
  output :xu_mm_ord_ready
  output :xu_mm_act
  output :xu_mm_val
  output :xu_mm_itag, width: 7
  output :xu_mm_is_tlbre
  output :xu_mm_is_tlbwe
  output :xu_mm_is_tlbsx
  output :xu_mm_is_tlbsxr
  output :xu_mm_is_tlbsrx
  output :xu_mm_is_tlbivax
  output :xu_mm_is_tlbilx
  output :xu_mm_ra_entry, width: 12
  output :xu_mm_rb, width: 64
  input :mm_xu_itag, width: 7
  input :mm_xu_ord_n_flush_req
  input :mm_xu_ord_read_done
  input :mm_xu_ord_write_done
  input :mm_xu_tlb_miss
  input :mm_xu_lrat_miss
  input :mm_xu_tlb_inelig
  input :mm_xu_pt_fault
  input :mm_xu_hv_priv
  input :mm_xu_illeg_instr
  input :mm_xu_tlb_multihit
  input :mm_xu_tlb_par_err
  input :mm_xu_lru_par_err
  input :mm_xu_local_snoop_reject
  input :mm_xu_mmucr0_tlbsel_t0, width: 2
  input :mm_xu_tlbwe_binv
  input :mm_xu_cr0_eq
  input :mm_xu_cr0_eq_valid
  output :xu0_lq_ex3_act
  output :xu0_lq_ex3_abort
  output :xu0_lq_ex3_rt, width: 64
  output :xu0_lq_ex4_rt, width: 64
  output :xu0_lq_ex6_act
  output :xu0_lq_ex6_rt, width: 64
  output :xu0_iu_execute_vld
  output :xu0_iu_itag, width: 7
  output :xu0_iu_mtiar
  output :xu0_iu_exception_val
  output :xu0_iu_exception, width: 5
  output :xu0_iu_n_flush
  output :xu0_iu_np1_flush
  output :xu0_iu_flush2ucode
  output :xu0_iu_perf_events, width: 4
  output :xu0_iu_bta, width: 62
  output :xu_iu_pri_val
  output :xu_iu_pri, width: 3
  output :xu_iu_ucode_xer_val
  output :xu_iu_ucode_xer, width: 7
  output :xu1_rv_ex2_s1_abort
  output :xu1_rv_ex2_s2_abort
  output :xu1_rv_ex2_s3_abort
  input :xu_slowspr_val_in
  input :xu_slowspr_rw_in
  input :xu_slowspr_data_in, width: 64
  input :xu_slowspr_done_in
  input :rv_xu1_vld
  input :rv_xu1_s1_v
  input :rv_xu1_s1_p, width: 6
  input :rv_xu1_s2_v
  input :rv_xu1_s2_p, width: 6
  input :rv_xu1_s3_v
  input :rv_xu1_s3_p, width: 6
  input :rv_xu1_ex0_instr, width: 32
  input :rv_xu1_ex0_itag, width: 7
  input :rv_xu1_ex0_isstore
  input :rv_xu1_ex0_ucode
  input :rv_xu1_ex0_t1_v
  input :rv_xu1_ex0_t1_p, width: 6
  input :rv_xu1_ex0_t2_v
  input :rv_xu1_ex0_t2_p, width: 6
  input :rv_xu1_ex0_t3_v
  input :rv_xu1_ex0_t3_p, width: 6
  input :rv_xu1_ex0_s1_v
  input :rv_xu1_ex0_s3_t, width: 3
  input :rv_xu1_ex0_spec_flush
  input :rv_xu1_ex1_spec_flush
  input :rv_xu1_ex2_spec_flush
  input :rv_xu1_s1_fxu0_sel, width: 11
  input :rv_xu1_s2_fxu0_sel, width: 11
  input :rv_xu1_s3_fxu0_sel, width: 10
  input :rv_xu1_s1_fxu1_sel, width: 6
  input :rv_xu1_s2_fxu1_sel, width: 6
  input :rv_xu1_s3_fxu1_sel, width: 5
  input :rv_xu1_s1_lq_sel, width: 5
  input :rv_xu1_s2_lq_sel, width: 5
  input :rv_xu1_s3_lq_sel, width: 5
  input :rv_xu1_s1_rel_sel, width: 2
  input :rv_xu1_s2_rel_sel, width: 2
  output :xu1_lq_ex2_stq_val
  output :xu1_lq_ex2_stq_itag, width: 7
  output :xu1_lq_ex2_stq_size, width: 4
  output :xu1_lq_ex3_illeg_lswx
  output :xu1_lq_ex3_strg_noop
  output :xu1_lq_ex2_stq_dvc1_cmp, width: 8
  output :xu1_lq_ex2_stq_dvc2_cmp, width: 8
  output :xu1_iu_execute_vld
  output :xu1_iu_itag, width: 7
  output :xu0_rv_ex2_s1_abort
  output :xu0_rv_ex2_s2_abort
  output :xu0_rv_ex2_s3_abort
  output :xu1_lq_ex3_act
  output :xu1_lq_ex3_abort
  output :xu1_lq_ex3_rt, width: 64
  output :xu0_gpr_ex6_we
  output :xu0_gpr_ex6_wa, width: 6
  output :xu0_gpr_ex6_wd, width: 72
  output :xu1_gpr_ex3_we
  output :xu1_gpr_ex3_wa, width: 6
  output :xu1_gpr_ex3_wd, width: 72
  input :lq_xu_gpr_ex5_we
  input :lq_xu_gpr_ex5_wa, width: 9
  input :lq_xu_gpr_rel_we
  input :lq_xu_gpr_rel_wa, width: 9
  input :lq_xu_gpr_rel_wd, width: 72
  input :lq_xu_cr_ex5_we
  input :lq_xu_cr_ex5_wa, width: 5
  input :lq_xu_cr_l2_we
  input :lq_xu_cr_l2_wa, width: 5
  input :lq_xu_cr_l2_wd, width: 4
  input :axu_xu_cr_w0e
  input :axu_xu_cr_w0a, width: 5
  input :axu_xu_cr_w0d, width: 4
  input :iu_rf_xer_p_t0, width: 4
  output :xer_lq_cp_rd
  input :lq_xu_axu_ex4_addr, width: 5
  input :lq_xu_axu_ex5_we
  input :lq_xu_axu_ex5_le
  output :xu_axu_lq_ex4_addr, width: 5
  output :xu_axu_lq_ex5_we
  output :xu_axu_lq_ex5_le
  output :xu_axu_lq_ex5_wa, width: 9
  output :xu_axu_lq_ex5_wd, width: 64
  output :xu_axu_lq_ex5_abort
  input :lq_xu_axu_rel_we
  input :lq_xu_axu_rel_le
  output :xu_axu_lq_rel_we
  output :xu_axu_lq_rel_le
  output :xu_axu_lq_rel_wa, width: 9
  output :xu_axu_lq_rel_wd, width: 72
  input :axu_xu_lq_ex_stq_val
  input :axu_xu_lq_ex_stq_itag, width: 7
  input :axu_xu_lq_exp1_stq_data, width: 64
  output :xu_lq_axu_ex_stq_val
  output :xu_lq_axu_ex_stq_itag, width: 7
  output :xu_lq_axu_exp1_stq_data, width: 64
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
  output :xu_iu_fp_precise
  input :pc_xu_pm_hold_thread
  input :iu_xu_stop
  output :xu_pc_running
  output :xu_iu_run_thread
  output :xu_iu_single_instr_mode
  output :xu_iu_raise_iss_pri
  output :xu_iu_np1_async_flush
  input :iu_xu_async_complete
  input :iu_xu_credits_returned
  output :xu_pc_spr_ccr0_we
  output :xu_pc_stop_dnh_instr
  input :iu_xu_quiesce
  input :iu_xu_icache_quiesce
  input :lq_xu_quiesce
  input :mm_xu_quiesce
  input :bx_xu_quiesce
  input :pc_xu_extirpts_dis_on_stop
  input :pc_xu_timebase_dis_on_stop
  input :pc_xu_decrem_dis_on_stop
  input :pc_xu_ram_active
  output :xu_iu_msrovride_enab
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
  input :pc_xu_event_count_mode, width: 3
  input :pc_xu_event_bus_enable
  input :xu_event_bus_in, width: 4
  output :xu_event_bus_out, width: 4
  input :pc_xu_debug_mux_ctrls, width: 11
  input :xu_debug_bus_in, width: 32
  output :xu_debug_bus_out, width: 32
  input :xu_coretrace_ctrls_in, width: 4
  output :xu_coretrace_ctrls_out, width: 4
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
  output :xu_lsu_spr_xucr0_clfc
  output :xu_pc_spr_ccr0_pme, width: 2
  output :spr_ccr2_en_dcr
  output :spr_ccr2_en_trace
  output :spr_ccr2_ifratsc, width: 9
  output :spr_ccr2_ifrat
  output :spr_ccr2_dfratsc, width: 9
  output :spr_ccr2_dfrat
  output :spr_ccr2_ucode_dis
  output :spr_ccr2_ap, width: 4
  output :spr_ccr2_en_ditc
  output :spr_ccr2_en_icswx
  output :spr_ccr2_notlb
  output :spr_ccr2_en_pc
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
  output :spr_xucr4_mmu_mchk
  output :spr_xucr4_mddmh
  input :an_ac_scan_dis_dc_b
  input :an_ac_scan_diag_dc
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

  wire :vdd
  wire :gnd
  wire :xu_pc_ram_done_q
  wire :xu_pc_ram_done_d
  wire :xu_pc_ram_data_q, width: 64
  wire :xu_pc_ram_data_d, width: 64
  wire :lq_xu_gpr_ex6_we_q
  wire :lq_xu_gpr_ex6_we_d
  wire :lq_xu_gpr_ex6_wa_q, width: 6
  wire :lq_xu_gpr_ex6_wa_d, width: 6
  wire :lq_xu_gpr_ex6_wd_q, width: 64
  wire :lq_xu_gpr_ex6_wd_d, width: 64
  wire :siv, width: 153
  wire :sov, width: 153
  wire :gpr_xu0_ex1_r1d, width: 64
  wire :gpr_xu0_ex1_r2d, width: 64
  wire :xer_xu0_ex1_r2d, width: 10
  wire :xer_xu0_ex1_r3d, width: 10
  wire :cr_xu0_ex1_r1d, width: 4
  wire :cr_xu0_ex1_r2d, width: 4
  wire :cr_xu0_ex1_r3d, width: 4
  wire :lr_xu0_ex1_r1d, width: 64
  wire :lr_xu0_ex1_r2d, width: 64
  wire :ctr_xu0_ex1_r2d, width: 64
  wire :xu0_xu1_ex3_act
  wire :xu1_xu0_ex3_act
  wire :xu1_xu0_ex2_rt, width: 64
  wire :xu1_xu0_ex3_rt, width: 64
  wire :xu1_xu0_ex4_rt, width: 64
  wire :xu1_xu0_ex5_rt, width: 64
  wire :xu0_xu1_ex2_rt, width: 64
  wire :xu0_xu1_ex3_rt, width: 64
  wire :xu0_xu1_ex4_rt, width: 64
  wire :xu0_xu1_ex5_rt, width: 64
  wire :xu0_xu1_ex6_rt, width: 64
  wire :xu0_xu1_ex7_rt, width: 64
  wire :xu0_xu1_ex8_rt, width: 64
  wire :xu0_xu1_ex6_lq_rt, width: 64
  wire :xu0_xu1_ex7_lq_rt, width: 64
  wire :xu0_xu1_ex8_lq_rt, width: 64
  wire :spr_xu_ex4_rd_data, width: 64
  wire :xu_spr_ex2_rs1, width: 64
  wire :xu1_xu0_ex3_cr, width: 4
  wire :xu1_xu0_ex3_xer, width: 10
  wire :xu0_xu1_ex3_cr, width: 4
  wire :xu0_xu1_ex4_cr, width: 4
  wire :xu0_xu1_ex6_cr, width: 4
  wire :xu0_xu1_ex3_xer, width: 10
  wire :xu0_xu1_ex4_xer, width: 10
  wire :xu0_xu1_ex6_xer, width: 10
  wire :xu0_gpr_ex6_we_int
  wire :xu0_gpr_ex6_wa_int, width: 6
  wire :xu0_gpr_ex6_wd_int, width: 74
  wire :xu0_xer_ex6_we
  wire :xu0_xer_ex6_wa, width: 4
  wire :xu0_xer_ex6_w0d, width: 10
  wire :xu0_cr_ex6_we
  wire :xu0_cr_ex6_wa, width: 5
  wire :xu0_cr_ex6_w0d, width: 4
  wire :xu0_ctr_ex4_we
  wire :xu0_ctr_ex4_wa, width: 3
  wire :xu0_ctr_ex4_w0d, width: 64
  wire :xu0_lr_ex4_we
  wire :xu0_lr_ex4_wa, width: 3
  wire :xu0_lr_ex4_w0d, width: 64
  wire :spr_xu_ord_read_done
  wire :spr_xu_ord_write_done
  wire :spr_dec_ex4_spr_hypv
  wire :spr_dec_ex4_spr_illeg
  wire :spr_dec_ex4_spr_priv
  wire :spr_dec_ex4_np1_flush
  wire :spr_msr_cm_int
  wire :spr_msr_gs_int
  wire :spr_msr_pr_int
  wire :spr_epcr_dgtmi_int
  wire :spr_ccr2_notlb_int
  wire :gpr_xu1_ex1_r1d, width: 64
  wire :gpr_xu1_ex1_r2d, width: 64
  wire :xer_xu1_ex1_r3d, width: 10
  wire :cr_xu1_ex1_r3d, width: 4
  wire :xu1_gpr_ex3_we_int
  wire :xu1_gpr_ex3_wa_int, width: 6
  wire :xu1_gpr_ex3_wd_int, width: 74
  wire :xu1_xer_ex3_we
  wire :xu1_xer_ex3_wa, width: 4
  wire :xu1_xer_ex3_w0d, width: 10
  wire :xu1_cr_ex3_we
  wire :xu1_cr_ex3_wa, width: 5
  wire :xu1_cr_ex3_w0d, width: 4
  wire :spr_ccr2_en_attn
  wire :spr_ccr4_en_dnh
  wire :spr_ccr2_en_pc_int
  wire :func_sl_thold_0
  wire :func_slp_sl_thold_0
  wire :spr_debug_mux_ctrls, width: 11
  wire :spr_debug_data_in, width: 32
  wire :spr_debug_data_out, width: 32
  wire :spr_trigger_data_in, width: 12
  wire :spr_trigger_data_out, width: 12
  wire :xu_spr_ord_ready
  wire :xu_spr_ord_flush
  wire :xu0_pc_ram_done
  wire :xu1_pc_ram_done
  wire :xu0_pc_ram_data, width: 64
  wire :xu1_pc_ram_data, width: 64
  wire :rv_xu0_s1_p_int, width: 6
  wire :rv_xu0_s2_p_int, width: 6
  wire :rv_xu0_s3_p_int, width: 6
  wire :rv_xu1_s1_p_int, width: 6
  wire :rv_xu1_s2_p_int, width: 6
  wire :rv_xu1_s3_p_int, width: 6
  wire :lq_xu_gpr_ex6_par, width: 8
  wire :lq_xu_gpr_ex6_wd_int, width: 74
  wire :lq_xu_cr_ex5_wd, width: 4
  wire :lq_xu_gpr_rel_wa_int, width: 6
  wire :lq_xu_gpr_rel_wd_int, width: 74
  wire :xer_lq_cp_r0d, width: 10
  wire :xer_lq_cp_r1d, width: 10
  wire :iu_rf_xer_t0_p_int, width: 4
  wire :iu_rf_xer_t1_p_int, width: 4
  wire :rv_xu0_s3_gpr_v
  wire :spr_dvc1_t0, width: 64
  wire :spr_dvc2_t0, width: 64
  wire :xu1_xu0_ex2_abort
  wire :xu0_xu1_ex2_abort
  wire :xu0_xu1_ex6_abort
  wire :div_spr_running
  wire :mul_spr_running
  wire :spr_xesr1, width: 32
  wire :spr_xesr2, width: 32
  wire :perf_event_en
  wire :xu0_debug_bus_in, width: 32
  wire :xu0_debug_bus_out, width: 32
  wire :xu0_coretrace_ctrls_in, width: 4
  wire :xu0_coretrace_ctrls_out, width: 4
  wire :xu1_debug_bus_in, width: 32
  wire :xu1_debug_bus_out, width: 32
  wire :xu1_coretrace_ctrls_in, width: 4
  wire :xu1_coretrace_ctrls_out, width: 4
  wire :tiup
  wire :xu0_scan_in
  wire :xu0_scan_out
  wire :xu0_lq_xu_rel_rt, width: 64
  wire :xu1_scan_in
  wire :xu1_scan_out
  wire :xu1_lq_xu_rel_rt, width: 64
  wire :cr_scan_in
  wire :cr_scan_out
  wire :cr_r0a, width: 5
  wire :cr_r1a, width: 5
  wire :cr_r2a, width: 5
  wire :cr_r3a, width: 5
  wire :cr_r4e_e
  wire :cr_r4e
  wire :cr_r4a, width: 5
  wire :xer_scan_in
  wire :xer_scan_out
  wire :xer_r0a, width: 4
  wire :xer_r1a, width: 4
  wire :xer_r2a, width: 4
  wire :xer_w2e_e
  wire :xer_w2e
  wire :xer_w2a, width: 4
  wire :xer_w2d, width: 10
  wire :xer_w3e_e
  wire :xer_w3e
  wire :xer_w3a, width: 4
  wire :xer_w3d, width: 10
  wire :xer_w4e_e
  wire :xer_w4e
  wire :xer_w4a, width: 4
  wire :xer_w4d, width: 10
  wire :lr_scan_in
  wire :lr_scan_out
  wire :lr_r0a, width: 3
  wire :lr_r1a, width: 3
  wire :lr_r2e_e
  wire :lr_r2e
  wire :lr_r2a, width: 3
  wire :lr_r3e_e
  wire :lr_r3e
  wire :lr_r3a, width: 3
  wire :lr_r4e_e
  wire :lr_r4e
  wire :lr_r4a, width: 3
  wire :lr_w1e_e
  wire :lr_w1e
  wire :lr_w1a, width: 3
  wire :lr_w1d, width: 64
  wire :lr_w2e_e
  wire :lr_w2e
  wire :lr_w2a, width: 3
  wire :lr_w2d, width: 64
  wire :lr_w3e_e
  wire :lr_w3e
  wire :lr_w3a, width: 3
  wire :lr_w3d, width: 64
  wire :lr_w4e_e
  wire :lr_w4e
  wire :lr_w4a, width: 3
  wire :lr_w4d, width: 64
  wire :ctr_scan_in
  wire :ctr_scan_out
  wire :ctr_r0a, width: 3
  wire :ctr_r1e_e
  wire :ctr_r1e
  wire :ctr_r1a, width: 3
  wire :ctr_r2e_e
  wire :ctr_r2e
  wire :ctr_r2a, width: 3
  wire :ctr_r3e_e
  wire :ctr_r3e
  wire :ctr_r3a, width: 3
  wire :ctr_r4e_e
  wire :ctr_r4e
  wire :ctr_r4a, width: 3
  wire :ctr_w1e_e
  wire :ctr_w1e
  wire :ctr_w1a, width: 3
  wire :ctr_w1d, width: 64
  wire :ctr_w2e_e
  wire :ctr_w2e
  wire :ctr_w2a, width: 3
  wire :ctr_w2d, width: 64
  wire :ctr_w3e_e
  wire :ctr_w3e
  wire :ctr_w3a, width: 3
  wire :ctr_w3d, width: 64
  wire :ctr_w4e_e
  wire :ctr_w4e
  wire :ctr_w4a, width: 3
  wire :ctr_w4d, width: 64
  wire :gpr_scan_in
  wire :gpr_scan_out
  wire :spr_func_scan_in, width: 3
  wire :spr_func_scan_out, width: 3
  wire :spr_bcfg_scan_in
  wire :spr_bcfg_scan_out
  wire :spr_ccfg_scan_in
  wire :spr_ccfg_scan_out
  wire :spr_dcfg_scan_in
  wire :spr_dcfg_scan_out
  wire :spr_time_scan_in
  wire :spr_time_scan_out
  wire :spr_abst_scan_in
  wire :spr_abst_scan_out
  wire :spr_repr_scan_in
  wire :spr_repr_scan_out
  wire :spr_gptr_scan_in
  wire :spr_gptr_scan_out
  wire :xu_pc_ram_done_latch_act
  wire :xu_pc_ram_done_latch_scin
  wire :xu_pc_ram_done_latch_scout
  wire :xu_pc_ram_data_latch_scin, width: 64
  wire :xu_pc_ram_data_latch_scout, width: 64
  wire :lq_xu_gpr_ex6_we_latch_act
  wire :lq_xu_gpr_ex6_we_latch_scin
  wire :lq_xu_gpr_ex6_we_latch_scout
  wire :lq_xu_gpr_ex6_wa_latch_scin, width: 6
  wire :lq_xu_gpr_ex6_wa_latch_scout, width: 6
  wire :lq_xu_gpr_ex6_wd_latch_scin, width: 64
  wire :lq_xu_gpr_ex6_wd_latch_scout, width: 64
  wire :lq_xu_gpr_ex6_par_0_0
  wire :lq_xu_gpr_ex6_par_1_1
  wire :lq_xu_gpr_ex6_par_2_2
  wire :lq_xu_gpr_ex6_par_3_3
  wire :lq_xu_gpr_ex6_par_4_4
  wire :lq_xu_gpr_ex6_par_5_5
  wire :lq_xu_gpr_ex6_par_6_6
  wire :lq_xu_gpr_ex6_par_7_7
  wire :lq_xu_gpr_rel_wd_int_9_2, width: 8
  wire :lq_xu_gpr_rel_wd_int_73_10, width: 64

  instance :xu0, Xu0
  port :clk => [:xu0, :clk]
  port :rst => [:xu0, :rst]
  port :vdd => [:xu0, :vdd]
  port :gnd => [:xu0, :gnd]
  port :pc_xu_ccflush_dc => [:xu0, :pc_xu_ccflush_dc]
  port :d_mode_dc => [:xu0, :d_mode_dc]
  port :delay_lclkr_dc => [:xu0, :delay_lclkr_dc]
  port :mpw1_dc_b => [:xu0, :mpw1_dc_b]
  port :mpw2_dc_b => [:xu0, :mpw2_dc_b]
  port :func_sl_force => [:xu0, :func_sl_force]
  port :func_sl_thold_0_b => [:xu0, :func_sl_thold_0_b]
  port :sg_0 => [:xu0, :sg_0]
  port :xu0_scan_in => [:xu0, :scan_in]
  port [:xu0, :scan_out] => :xu0_scan_out
  port [:xu0, :xu0_pc_ram_done] => :xu0_pc_ram_done
  port :cp_flush => [:xu0, :cp_flush]
  port :iu_br_t0_flush_ifar => [:xu0, :iu_br_t0_flush_ifar]
  port :cp_next_itag_t0 => [:xu0, :cp_next_itag_t0]
  port [:xu0, :br_iu_execute_vld] => :br_iu_execute_vld
  port [:xu0, :br_iu_itag] => :br_iu_itag
  port [:xu0, :br_iu_taken] => :br_iu_taken
  port [:xu0, :br_iu_bta] => :br_iu_bta
  port [:xu0, :br_iu_gshare] => :br_iu_gshare
  port [:xu0, :br_iu_ls_ptr] => :br_iu_ls_ptr
  port [:xu0, :br_iu_ls_data] => :br_iu_ls_data
  port [:xu0, :br_iu_ls_update] => :br_iu_ls_update
  port [:xu0, :br_iu_redirect] => :br_iu_redirect
  port [:xu0, :br_iu_perf_events] => :br_iu_perf_events
  port :rv_xu0_vld => [:xu0, :rv_xu0_vld]
  port :rv_xu0_ex0_ord => [:xu0, :rv_xu0_ex0_ord]
  port :rv_xu0_ex0_fusion => [:xu0, :rv_xu0_ex0_fusion]
  port :rv_xu0_ex0_instr => [:xu0, :rv_xu0_ex0_instr]
  port :rv_xu0_ex0_ifar => [:xu0, :rv_xu0_ex0_ifar]
  port :rv_xu0_ex0_itag => [:xu0, :rv_xu0_ex0_itag]
  port :rv_xu0_ex0_ucode => [:xu0, :rv_xu0_ex0_ucode]
  port :rv_xu0_ex0_bta_val => [:xu0, :rv_xu0_ex0_bta_val]
  port :rv_xu0_ex0_pred_bta => [:xu0, :rv_xu0_ex0_pred_bta]
  port :rv_xu0_ex0_pred => [:xu0, :rv_xu0_ex0_pred]
  port :rv_xu0_ex0_ls_ptr => [:xu0, :rv_xu0_ex0_ls_ptr]
  port :rv_xu0_ex0_bh_update => [:xu0, :rv_xu0_ex0_bh_update]
  port :rv_xu0_ex0_gshare => [:xu0, :rv_xu0_ex0_gshare]
  port :rv_xu0_ex0_s1_v => [:xu0, :rv_xu0_ex0_s1_v]
  port :rv_xu0_ex0_s2_v => [:xu0, :rv_xu0_ex0_s2_v]
  port :rv_xu0_ex0_s2_t => [:xu0, :rv_xu0_ex0_s2_t]
  port :rv_xu0_ex0_s3_v => [:xu0, :rv_xu0_ex0_s3_v]
  port :rv_xu0_ex0_s3_t => [:xu0, :rv_xu0_ex0_s3_t]
  port :rv_xu0_ex0_t1_v => [:xu0, :rv_xu0_ex0_t1_v]
  port :rv_xu0_ex0_t1_p => [:xu0, :rv_xu0_ex0_t1_p]
  port :rv_xu0_ex0_t1_t => [:xu0, :rv_xu0_ex0_t1_t]
  port :rv_xu0_ex0_t2_v => [:xu0, :rv_xu0_ex0_t2_v]
  port :rv_xu0_ex0_t2_p => [:xu0, :rv_xu0_ex0_t2_p]
  port :rv_xu0_ex0_t2_t => [:xu0, :rv_xu0_ex0_t2_t]
  port :rv_xu0_ex0_t3_v => [:xu0, :rv_xu0_ex0_t3_v]
  port :rv_xu0_ex0_t3_p => [:xu0, :rv_xu0_ex0_t3_p]
  port :rv_xu0_ex0_t3_t => [:xu0, :rv_xu0_ex0_t3_t]
  port :rv_xu0_ex0_spec_flush => [:xu0, :rv_xu0_ex0_spec_flush]
  port :rv_xu0_ex1_spec_flush => [:xu0, :rv_xu0_ex1_spec_flush]
  port :rv_xu0_ex2_spec_flush => [:xu0, :rv_xu0_ex2_spec_flush]
  port :rv_xu0_s1_fxu0_sel => [:xu0, :rv_xu0_s1_fxu0_sel]
  port :rv_xu0_s2_fxu0_sel => [:xu0, :rv_xu0_s2_fxu0_sel]
  port :rv_xu0_s3_fxu0_sel => [:xu0, :rv_xu0_s3_fxu0_sel]
  port :rv_xu0_s1_fxu1_sel => [:xu0, :rv_xu0_s1_fxu1_sel]
  port :rv_xu0_s2_fxu1_sel => [:xu0, :rv_xu0_s2_fxu1_sel]
  port :rv_xu0_s3_fxu1_sel => [:xu0, :rv_xu0_s3_fxu1_sel]
  port :rv_xu0_s1_lq_sel => [:xu0, :rv_xu0_s1_lq_sel]
  port :rv_xu0_s2_lq_sel => [:xu0, :rv_xu0_s2_lq_sel]
  port :rv_xu0_s3_lq_sel => [:xu0, :rv_xu0_s3_lq_sel]
  port :rv_xu0_s1_rel_sel => [:xu0, :rv_xu0_s1_rel_sel]
  port :rv_xu0_s2_rel_sel => [:xu0, :rv_xu0_s2_rel_sel]
  port [:xu0, :xu0_rv_ord_complete] => :xu0_rv_ord_complete
  port [:xu0, :xu0_rv_ord_itag] => :xu0_rv_ord_itag
  port [:xu0, :xu0_rv_hold_all] => :xu0_rv_hold_all
  port :gpr_xu0_ex1_r1d => [:xu0, :gpr_xu0_ex1_r1d]
  port :gpr_xu0_ex1_r2d => [:xu0, :gpr_xu0_ex1_r2d]
  port :xer_xu0_ex1_r2d => [:xu0, :xer_xu0_ex1_r2d]
  port :xer_xu0_ex1_r3d => [:xu0, :xer_xu0_ex1_r3d]
  port :cr_xu0_ex1_r1d => [:xu0, :cr_xu0_ex1_r1d]
  port :cr_xu0_ex1_r2d => [:xu0, :cr_xu0_ex1_r2d]
  port :cr_xu0_ex1_r3d => [:xu0, :cr_xu0_ex1_r3d]
  port :lr_xu0_ex1_r1d => [:xu0, :lr_xu0_ex1_r1d]
  port :lr_xu0_ex1_r2d => [:xu0, :lr_xu0_ex1_r2d]
  port :ctr_xu0_ex1_r2d => [:xu0, :ctr_xu0_ex1_r2d]
  port [:xu0, :xu0_xu1_ex3_act] => :xu0_xu1_ex3_act
  port :xu1_xu0_ex3_act => [:xu0, :xu1_xu0_ex3_act]
  port :lq_xu_ex5_act => [:xu0, :lq_xu_ex5_act]
  port :xu1_xu0_ex2_abort => [:xu0, :xu1_xu0_ex2_abort]
  port :xu1_xu0_ex2_rt => [:xu0, :xu1_xu0_ex2_rt]
  port :xu1_xu0_ex3_rt => [:xu0, :xu1_xu0_ex3_rt]
  port :xu1_xu0_ex4_rt => [:xu0, :xu1_xu0_ex4_rt]
  port :xu1_xu0_ex5_rt => [:xu0, :xu1_xu0_ex5_rt]
  port :lq_xu_ex5_abort => [:xu0, :lq_xu_ex5_abort]
  port :lq_xu_ex5_rt => [:xu0, :lq_xu_ex5_rt]
  port :lq_xu_gpr_rel_we => [:xu0, :lq_xu_rel_act]
  port :xu0_lq_xu_rel_rt => [:xu0, :lq_xu_rel_rt]
  port :lq_xu_ex5_data => [:xu0, :lq_xu_ex5_data]
  port :iu_xu_ex5_data => [:xu0, :iu_xu_ex5_data]
  port :spr_xu_ex4_rd_data => [:xu0, :spr_xu_ex4_rd_data]
  port [:xu0, :xu_spr_ex2_rs1] => :xu_spr_ex2_rs1
  port :lq_xu_ex5_cr => [:xu0, :lq_xu_ex5_cr]
  port :xu1_xu0_ex3_cr => [:xu0, :xu1_xu0_ex3_cr]
  port :xu1_xu0_ex3_xer => [:xu0, :xu1_xu0_ex3_xer]
  port [:xu0, :xu_iu_ord_ready] => :xu_iu_ord_ready
  port [:xu0, :xu_iu_act] => :xu_iu_act
  port [:xu0, :xu_iu_val] => :xu_iu_val
  port [:xu0, :xu_iu_is_eratre] => :xu_iu_is_eratre
  port [:xu0, :xu_iu_is_eratwe] => :xu_iu_is_eratwe
  port [:xu0, :xu_iu_is_eratsx] => :xu_iu_is_eratsx
  port [:xu0, :xu_iu_is_eratilx] => :xu_iu_is_eratilx
  port [:xu0, :xu_iu_is_erativax] => :xu_iu_is_erativax
  port [:xu0, :xu_iu_ws] => :xu_iu_ws
  port [:xu0, :xu_iu_t] => :xu_iu_t
  port [:xu0, :xu_iu_rs_is] => :xu_iu_rs_is
  port [:xu0, :xu_iu_ra_entry] => :xu_iu_ra_entry
  port [:xu0, :xu_iu_rb] => :xu_iu_rb
  port [:xu0, :xu_iu_rs_data] => :xu_iu_rs_data
  port :iu_xu_ord_read_done => [:xu0, :iu_xu_ord_read_done]
  port :iu_xu_ord_write_done => [:xu0, :iu_xu_ord_write_done]
  port :iu_xu_ord_n_flush_req => [:xu0, :iu_xu_ord_n_flush_req]
  port :iu_xu_ord_par_err => [:xu0, :iu_xu_ord_par_err]
  port [:xu0, :xu_lq_ord_ready] => :xu_lq_ord_ready
  port [:xu0, :xu_lq_act] => :xu_lq_act
  port [:xu0, :xu_lq_val] => :xu_lq_val
  port [:xu0, :xu_lq_hold_req] => :xu_lq_hold_req
  port [:xu0, :xu_lq_is_eratre] => :xu_lq_is_eratre
  port [:xu0, :xu_lq_is_eratwe] => :xu_lq_is_eratwe
  port [:xu0, :xu_lq_is_eratsx] => :xu_lq_is_eratsx
  port [:xu0, :xu_lq_is_eratilx] => :xu_lq_is_eratilx
  port [:xu0, :xu_lq_ws] => :xu_lq_ws
  port [:xu0, :xu_lq_t] => :xu_lq_t
  port [:xu0, :xu_lq_rs_is] => :xu_lq_rs_is
  port [:xu0, :xu_lq_ra_entry] => :xu_lq_ra_entry
  port [:xu0, :xu_lq_rb] => :xu_lq_rb
  port [:xu0, :xu_lq_rs_data] => :xu_lq_rs_data
  port :lq_xu_ord_read_done => [:xu0, :lq_xu_ord_read_done]
  port :lq_xu_ord_write_done => [:xu0, :lq_xu_ord_write_done]
  port :lq_xu_ord_n_flush_req => [:xu0, :lq_xu_ord_n_flush_req]
  port :lq_xu_ord_par_err => [:xu0, :lq_xu_ord_par_err]
  port [:xu0, :xu_mm_ord_ready] => :xu_mm_ord_ready
  port [:xu0, :xu_mm_act] => :xu_mm_act
  port [:xu0, :xu_mm_val] => :xu_mm_val
  port [:xu0, :xu_mm_itag] => :xu_mm_itag
  port [:xu0, :xu_mm_is_tlbre] => :xu_mm_is_tlbre
  port [:xu0, :xu_mm_is_tlbwe] => :xu_mm_is_tlbwe
  port [:xu0, :xu_mm_is_tlbsx] => :xu_mm_is_tlbsx
  port [:xu0, :xu_mm_is_tlbsxr] => :xu_mm_is_tlbsxr
  port [:xu0, :xu_mm_is_tlbsrx] => :xu_mm_is_tlbsrx
  port [:xu0, :xu_mm_is_tlbivax] => :xu_mm_is_tlbivax
  port [:xu0, :xu_mm_is_tlbilx] => :xu_mm_is_tlbilx
  port [:xu0, :xu_mm_ra_entry] => :xu_mm_ra_entry
  port [:xu0, :xu_mm_rb] => :xu_mm_rb
  port :mm_xu_itag => [:xu0, :mm_xu_itag]
  port :mm_xu_ord_n_flush_req => [:xu0, :mm_xu_ord_n_flush_req]
  port :mm_xu_ord_read_done => [:xu0, :mm_xu_ord_read_done]
  port :mm_xu_ord_write_done => [:xu0, :mm_xu_ord_write_done]
  port :mm_xu_tlb_miss => [:xu0, :mm_xu_tlb_miss]
  port :mm_xu_lrat_miss => [:xu0, :mm_xu_lrat_miss]
  port :mm_xu_tlb_inelig => [:xu0, :mm_xu_tlb_inelig]
  port :mm_xu_pt_fault => [:xu0, :mm_xu_pt_fault]
  port :mm_xu_hv_priv => [:xu0, :mm_xu_hv_priv]
  port :mm_xu_illeg_instr => [:xu0, :mm_xu_illeg_instr]
  port :mm_xu_tlb_multihit => [:xu0, :mm_xu_tlb_multihit]
  port :mm_xu_tlb_par_err => [:xu0, :mm_xu_tlb_par_err]
  port :mm_xu_lru_par_err => [:xu0, :mm_xu_lru_par_err]
  port :mm_xu_local_snoop_reject => [:xu0, :mm_xu_local_snoop_reject]
  port :mm_xu_mmucr0_tlbsel_t0 => [:xu0, :mm_xu_mmucr0_tlbsel_t0]
  port :mm_xu_tlbwe_binv => [:xu0, :mm_xu_tlbwe_binv]
  port :mm_xu_cr0_eq => [:xu0, :mm_xu_cr0_eq]
  port :mm_xu_cr0_eq_valid => [:xu0, :mm_xu_cr0_eq_valid]
  port [:xu0, :xu_spr_ord_ready] => :xu_spr_ord_ready
  port [:xu0, :xu_spr_ord_flush] => :xu_spr_ord_flush
  port [:xu0, :xu0_xu1_ex2_abort] => :xu0_xu1_ex2_abort
  port [:xu0, :xu0_xu1_ex6_abort] => :xu0_xu1_ex6_abort
  port [:xu0, :xu0_lq_ex3_abort] => :xu0_lq_ex3_abort
  port [:xu0, :xu0_xu1_ex2_rt] => :xu0_xu1_ex2_rt
  port [:xu0, :xu0_xu1_ex3_rt] => :xu0_xu1_ex3_rt
  port [:xu0, :xu0_xu1_ex4_rt] => :xu0_xu1_ex4_rt
  port [:xu0, :xu0_xu1_ex5_rt] => :xu0_xu1_ex5_rt
  port [:xu0, :xu0_xu1_ex6_rt] => :xu0_xu1_ex6_rt
  port [:xu0, :xu0_xu1_ex7_rt] => :xu0_xu1_ex7_rt
  port [:xu0, :xu0_xu1_ex8_rt] => :xu0_xu1_ex8_rt
  port [:xu0, :xu0_xu1_ex6_lq_rt] => :xu0_xu1_ex6_lq_rt
  port [:xu0, :xu0_xu1_ex7_lq_rt] => :xu0_xu1_ex7_lq_rt
  port [:xu0, :xu0_xu1_ex8_lq_rt] => :xu0_xu1_ex8_lq_rt
  port [:xu0, :xu0_lq_ex3_rt] => :xu0_lq_ex3_rt
  port [:xu0, :xu0_lq_ex4_rt] => :xu0_lq_ex4_rt
  port [:xu0, :xu0_lq_ex6_act] => :xu0_lq_ex6_act
  port [:xu0, :xu0_lq_ex6_rt] => :xu0_lq_ex6_rt
  port [:xu0, :xu0_pc_ram_data] => :xu0_pc_ram_data
  port [:xu0, :xu0_xu1_ex3_cr] => :xu0_xu1_ex3_cr
  port [:xu0, :xu0_xu1_ex4_cr] => :xu0_xu1_ex4_cr
  port [:xu0, :xu0_xu1_ex6_cr] => :xu0_xu1_ex6_cr
  port [:xu0, :xu0_xu1_ex3_xer] => :xu0_xu1_ex3_xer
  port [:xu0, :xu0_xu1_ex4_xer] => :xu0_xu1_ex4_xer
  port [:xu0, :xu0_xu1_ex6_xer] => :xu0_xu1_ex6_xer
  port [:xu0, :xu0_rv_ex2_s1_abort] => :xu0_rv_ex2_s1_abort
  port [:xu0, :xu0_rv_ex2_s2_abort] => :xu0_rv_ex2_s2_abort
  port [:xu0, :xu0_rv_ex2_s3_abort] => :xu0_rv_ex2_s3_abort
  port [:xu0, :xu0_gpr_ex6_we] => :xu0_gpr_ex6_we_int
  port [:xu0, :xu0_gpr_ex6_wa] => :xu0_gpr_ex6_wa_int
  port [:xu0, :xu0_gpr_ex6_wd] => :xu0_gpr_ex6_wd_int
  port [:xu0, :xu0_xer_ex6_we] => :xu0_xer_ex6_we
  port [:xu0, :xu0_xer_ex6_wa] => :xu0_xer_ex6_wa
  port [:xu0, :xu0_xer_ex6_w0d] => :xu0_xer_ex6_w0d
  port [:xu0, :xu0_cr_ex6_we] => :xu0_cr_ex6_we
  port [:xu0, :xu0_cr_ex6_wa] => :xu0_cr_ex6_wa
  port [:xu0, :xu0_cr_ex6_w0d] => :xu0_cr_ex6_w0d
  port [:xu0, :xu0_ctr_ex4_we] => :xu0_ctr_ex4_we
  port [:xu0, :xu0_ctr_ex4_wa] => :xu0_ctr_ex4_wa
  port [:xu0, :xu0_ctr_ex4_w0d] => :xu0_ctr_ex4_w0d
  port [:xu0, :xu0_lr_ex4_we] => :xu0_lr_ex4_we
  port [:xu0, :xu0_lr_ex4_wa] => :xu0_lr_ex4_wa
  port [:xu0, :xu0_lr_ex4_w0d] => :xu0_lr_ex4_w0d
  port [:xu0, :xu0_iu_execute_vld] => :xu0_iu_execute_vld
  port [:xu0, :xu0_iu_itag] => :xu0_iu_itag
  port [:xu0, :xu0_iu_mtiar] => :xu0_iu_mtiar
  port [:xu0, :xu0_iu_exception_val] => :xu0_iu_exception_val
  port [:xu0, :xu0_iu_exception] => :xu0_iu_exception
  port [:xu0, :xu0_iu_n_flush] => :xu0_iu_n_flush
  port [:xu0, :xu0_iu_np1_flush] => :xu0_iu_np1_flush
  port [:xu0, :xu0_iu_flush2ucode] => :xu0_iu_flush2ucode
  port [:xu0, :xu0_iu_perf_events] => :xu0_iu_perf_events
  port [:xu0, :xu0_iu_bta] => :xu0_iu_bta
  port [:xu0, :xu_iu_np1_async_flush] => :xu_iu_np1_async_flush
  port :iu_xu_async_complete => [:xu0, :iu_xu_async_complete]
  port :iu_xu_credits_returned => [:xu0, :iu_xu_credits_returned]
  port [:xu0, :xu_iu_pri_val] => :xu_iu_pri_val
  port [:xu0, :xu_iu_pri] => :xu_iu_pri
  port :spr_xu_ord_read_done => [:xu0, :spr_xu_ord_read_done]
  port :spr_xu_ord_write_done => [:xu0, :spr_xu_ord_write_done]
  port :spr_dec_ex4_spr_hypv => [:xu0, :spr_dec_ex4_spr_hypv]
  port :spr_dec_ex4_spr_illeg => [:xu0, :spr_dec_ex4_spr_illeg]
  port :spr_dec_ex4_spr_priv => [:xu0, :spr_dec_ex4_spr_priv]
  port :spr_dec_ex4_np1_flush => [:xu0, :spr_dec_ex4_np1_flush]
  port [:xu0, :div_spr_running] => :div_spr_running
  port [:xu0, :mul_spr_running] => :mul_spr_running
  port :xu_slowspr_val_in => [:xu0, :xu_slowspr_val_in]
  port :xu_slowspr_rw_in => [:xu0, :xu_slowspr_rw_in]
  port :xu_slowspr_data_in => [:xu0, :xu_slowspr_data_in]
  port :xu_slowspr_done_in => [:xu0, :xu_slowspr_done_in]
  port :spr_msr_cm_int => [:xu0, :spr_msr_cm]
  port :spr_msr_gs_int => [:xu0, :spr_msr_gs]
  port :spr_msr_pr_int => [:xu0, :spr_msr_pr]
  port :spr_epcr_dgtmi_int => [:xu0, :spr_epcr_dgtmi]
  port :spr_ccr2_notlb_int => [:xu0, :spr_ccr2_notlb]
  port :spr_ccr2_en_attn => [:xu0, :spr_ccr2_en_attn]
  port :spr_ccr4_en_dnh => [:xu0, :spr_ccr4_en_dnh]
  port :spr_ccr2_en_pc_int => [:xu0, :spr_ccr2_en_pc]
  port :spr_xesr1 => [:xu0, :spr_xesr1]
  port :spr_xesr2 => [:xu0, :spr_xesr2]
  port :perf_event_en => [:xu0, :perf_event_en]
  port :pc_xu_debug_mux_ctrls => [:xu0, :pc_xu_debug_mux_ctrls]
  port :xu0_debug_bus_in => [:xu0, :xu0_debug_bus_in]
  port [:xu0, :xu0_debug_bus_out] => :xu0_debug_bus_out
  port :xu0_coretrace_ctrls_in => [:xu0, :xu0_coretrace_ctrls_in]
  port [:xu0, :xu0_coretrace_ctrls_out] => :xu0_coretrace_ctrls_out
  port :pc_xu_ram_active => [:xu0, :pc_xu_ram_active]

  instance :xu1, Xu1
  port :vdd => [:xu1, :vdd]
  port :gnd => [:xu1, :gnd]
  port :clk => [:xu1, :clk]
  port :rst => [:xu1, :rst]
  port :d_mode_dc => [:xu1, :d_mode_dc]
  port :delay_lclkr_dc => [:xu1, :delay_lclkr_dc]
  port :mpw1_dc_b => [:xu1, :mpw1_dc_b]
  port :mpw2_dc_b => [:xu1, :mpw2_dc_b]
  port :func_sl_force => [:xu1, :func_sl_force]
  port :func_sl_thold_0_b => [:xu1, :func_sl_thold_0_b]
  port :sg_0 => [:xu1, :sg_0]
  port :xu1_scan_in => [:xu1, :scan_in]
  port [:xu1, :scan_out] => :xu1_scan_out
  port [:xu1, :xu1_pc_ram_done] => :xu1_pc_ram_done
  port [:xu1, :xu1_pc_ram_data] => :xu1_pc_ram_data
  port :xu0_xu1_ex3_act => [:xu1, :xu0_xu1_ex3_act]
  port :lq_xu_ex5_act => [:xu1, :lq_xu_ex5_act]
  port :spr_msr_cm_int => [:xu1, :spr_msr_cm]
  port :cp_flush => [:xu1, :cp_flush]
  port :rv_xu1_vld => [:xu1, :rv_xu1_vld]
  port :rv_xu1_s1_v => [:xu1, :rv_xu1_s1_v]
  port :rv_xu1_s2_v => [:xu1, :rv_xu1_s2_v]
  port :rv_xu1_s3_v => [:xu1, :rv_xu1_s3_v]
  port :rv_xu1_ex0_instr => [:xu1, :rv_xu1_ex0_instr]
  port :rv_xu1_ex0_itag => [:xu1, :rv_xu1_ex0_itag]
  port :rv_xu1_ex0_isstore => [:xu1, :rv_xu1_ex0_isstore]
  port :rv_xu1_ex0_ucode => [:xu1, :rv_xu1_ex0_ucode]
  port :rv_xu1_ex0_t1_v => [:xu1, :rv_xu1_ex0_t1_v]
  port :rv_xu1_ex0_t1_p => [:xu1, :rv_xu1_ex0_t1_p]
  port :rv_xu1_ex0_t2_v => [:xu1, :rv_xu1_ex0_t2_v]
  port :rv_xu1_ex0_t2_p => [:xu1, :rv_xu1_ex0_t2_p]
  port :rv_xu1_ex0_t3_v => [:xu1, :rv_xu1_ex0_t3_v]
  port :rv_xu1_ex0_t3_p => [:xu1, :rv_xu1_ex0_t3_p]
  port :rv_xu1_ex0_s1_v => [:xu1, :rv_xu1_ex0_s1_v]
  port :rv_xu1_ex0_s3_t => [:xu1, :rv_xu1_ex0_s3_t]
  port :rv_xu1_ex0_spec_flush => [:xu1, :rv_xu1_ex0_spec_flush]
  port :rv_xu1_ex1_spec_flush => [:xu1, :rv_xu1_ex1_spec_flush]
  port :rv_xu1_ex2_spec_flush => [:xu1, :rv_xu1_ex2_spec_flush]
  port :rv_xu1_s1_fxu0_sel => [:xu1, :rv_xu1_s1_fxu0_sel]
  port :rv_xu1_s2_fxu0_sel => [:xu1, :rv_xu1_s2_fxu0_sel]
  port :rv_xu1_s3_fxu0_sel => [:xu1, :rv_xu1_s3_fxu0_sel]
  port :rv_xu1_s1_fxu1_sel => [:xu1, :rv_xu1_s1_fxu1_sel]
  port :rv_xu1_s2_fxu1_sel => [:xu1, :rv_xu1_s2_fxu1_sel]
  port :rv_xu1_s3_fxu1_sel => [:xu1, :rv_xu1_s3_fxu1_sel]
  port :rv_xu1_s1_lq_sel => [:xu1, :rv_xu1_s1_lq_sel]
  port :rv_xu1_s2_lq_sel => [:xu1, :rv_xu1_s2_lq_sel]
  port :rv_xu1_s3_lq_sel => [:xu1, :rv_xu1_s3_lq_sel]
  port :rv_xu1_s1_rel_sel => [:xu1, :rv_xu1_s1_rel_sel]
  port :rv_xu1_s2_rel_sel => [:xu1, :rv_xu1_s2_rel_sel]
  port [:xu1, :xu1_lq_ex2_stq_val] => :xu1_lq_ex2_stq_val
  port [:xu1, :xu1_lq_ex2_stq_itag] => :xu1_lq_ex2_stq_itag
  port [:xu1, :xu1_lq_ex2_stq_size] => :xu1_lq_ex2_stq_size
  port [:xu1, :xu1_lq_ex3_illeg_lswx] => :xu1_lq_ex3_illeg_lswx
  port [:xu1, :xu1_lq_ex3_strg_noop] => :xu1_lq_ex3_strg_noop
  port [:xu1, :xu1_lq_ex2_stq_dvc1_cmp] => :xu1_lq_ex2_stq_dvc1_cmp
  port [:xu1, :xu1_lq_ex2_stq_dvc2_cmp] => :xu1_lq_ex2_stq_dvc2_cmp
  port [:xu1, :xu1_iu_execute_vld] => :xu1_iu_execute_vld
  port [:xu1, :xu1_iu_itag] => :xu1_iu_itag
  port [:xu1, :xu_iu_ucode_xer_val] => :xu_iu_ucode_xer_val
  port [:xu1, :xu_iu_ucode_xer] => :xu_iu_ucode_xer
  port [:xu1, :xu1_rv_ex2_s1_abort] => :xu1_rv_ex2_s1_abort
  port [:xu1, :xu1_rv_ex2_s2_abort] => :xu1_rv_ex2_s2_abort
  port [:xu1, :xu1_rv_ex2_s3_abort] => :xu1_rv_ex2_s3_abort
  port :gpr_xu1_ex1_r1d => [:xu1, :gpr_xu1_ex1_r1d]
  port :gpr_xu1_ex1_r2d => [:xu1, :gpr_xu1_ex1_r2d]
  port :xer_xu1_ex1_r3d => [:xu1, :xer_xu1_ex1_r3d]
  port :cr_xu1_ex1_r3d => [:xu1, :cr_xu1_ex1_r3d]
  port :xu0_xu1_ex2_abort => [:xu1, :xu0_xu1_ex2_abort]
  port :xu0_xu1_ex6_abort => [:xu1, :xu0_xu1_ex6_abort]
  port :lq_xu_ex5_abort => [:xu1, :lq_xu_ex5_abort]
  port :xu0_xu1_ex2_rt => [:xu1, :xu0_xu1_ex2_rt]
  port :xu0_xu1_ex3_rt => [:xu1, :xu0_xu1_ex3_rt]
  port :xu0_xu1_ex4_rt => [:xu1, :xu0_xu1_ex4_rt]
  port :xu0_xu1_ex5_rt => [:xu1, :xu0_xu1_ex5_rt]
  port :xu0_xu1_ex6_rt => [:xu1, :xu0_xu1_ex6_rt]
  port :xu0_xu1_ex7_rt => [:xu1, :xu0_xu1_ex7_rt]
  port :xu0_xu1_ex8_rt => [:xu1, :xu0_xu1_ex8_rt]
  port :xu0_xu1_ex6_lq_rt => [:xu1, :xu0_xu1_ex6_lq_rt]
  port :xu0_xu1_ex7_lq_rt => [:xu1, :xu0_xu1_ex7_lq_rt]
  port :xu0_xu1_ex8_lq_rt => [:xu1, :xu0_xu1_ex8_lq_rt]
  port :lq_xu_ex5_rt => [:xu1, :lq_xu_ex5_rt]
  port :xu1_lq_xu_rel_rt => [:xu1, :lq_xu_rel_rt]
  port :lq_xu_gpr_rel_we => [:xu1, :lq_xu_rel_act]
  port :lq_xu_ex5_cr => [:xu1, :lq_xu_ex5_cr]
  port :xu0_xu1_ex3_cr => [:xu1, :xu0_xu1_ex3_cr]
  port :xu0_xu1_ex4_cr => [:xu1, :xu0_xu1_ex4_cr]
  port :xu0_xu1_ex6_cr => [:xu1, :xu0_xu1_ex6_cr]
  port :xu0_xu1_ex3_xer => [:xu1, :xu0_xu1_ex3_xer]
  port :xu0_xu1_ex4_xer => [:xu1, :xu0_xu1_ex4_xer]
  port :xu0_xu1_ex6_xer => [:xu1, :xu0_xu1_ex6_xer]
  port [:xu1, :xu1_xu0_ex3_act] => :xu1_xu0_ex3_act
  port [:xu1, :xu1_xu0_ex2_abort] => :xu1_xu0_ex2_abort
  port [:xu1, :xu1_lq_ex3_abort] => :xu1_lq_ex3_abort
  port [:xu1, :xu1_xu0_ex2_rt] => :xu1_xu0_ex2_rt
  port [:xu1, :xu1_xu0_ex3_rt] => :xu1_xu0_ex3_rt
  port [:xu1, :xu1_xu0_ex4_rt] => :xu1_xu0_ex4_rt
  port [:xu1, :xu1_xu0_ex5_rt] => :xu1_xu0_ex5_rt
  port [:xu1, :xu1_lq_ex3_rt] => :xu1_lq_ex3_rt
  port [:xu1, :xu1_xu0_ex3_cr] => :xu1_xu0_ex3_cr
  port [:xu1, :xu1_xu0_ex3_xer] => :xu1_xu0_ex3_xer
  port [:xu1, :xu1_gpr_ex3_we] => :xu1_gpr_ex3_we_int
  port [:xu1, :xu1_gpr_ex3_wa] => :xu1_gpr_ex3_wa_int
  port [:xu1, :xu1_gpr_ex3_wd] => :xu1_gpr_ex3_wd_int
  port [:xu1, :xu1_xer_ex3_we] => :xu1_xer_ex3_we
  port [:xu1, :xu1_xer_ex3_wa] => :xu1_xer_ex3_wa
  port [:xu1, :xu1_xer_ex3_w0d] => :xu1_xer_ex3_w0d
  port [:xu1, :xu1_cr_ex3_we] => :xu1_cr_ex3_we
  port [:xu1, :xu1_cr_ex3_wa] => :xu1_cr_ex3_wa
  port [:xu1, :xu1_cr_ex3_w0d] => :xu1_cr_ex3_w0d
  port :pc_xu_ram_active => [:xu1, :pc_xu_ram_active]
  port :spr_dvc1_t0 => [:xu1, :spr_dvc1_t0]
  port :spr_dvc2_t0 => [:xu1, :spr_dvc2_t0]
  port :pc_xu_debug_mux_ctrls => [:xu1, :pc_xu_debug_mux_ctrls]
  port :xu1_debug_bus_in => [:xu1, :xu1_debug_bus_in]
  port [:xu1, :xu1_debug_bus_out] => :xu1_debug_bus_out
  port :xu1_coretrace_ctrls_in => [:xu1, :xu1_coretrace_ctrls_in]
  port [:xu1, :xu1_coretrace_ctrls_out] => :xu1_coretrace_ctrls_out

  instance :cr, XuRf
  port :vdd => [:cr, :vdd]
  port :gnd => [:cr, :gnd]
  port :clk => [:cr, :clk]
  port :rst => [:cr, :rst]
  port :d_mode_dc => [:cr, :d_mode_dc]
  port :delay_lclkr_dc => [:cr, :delay_lclkr_dc]
  port :mpw1_dc_b => [:cr, :mpw1_dc_b]
  port :mpw2_dc_b => [:cr, :mpw2_dc_b]
  port :func_sl_force => [:cr, :func_sl_force]
  port :func_sl_thold_0_b => [:cr, :func_sl_thold_0_b]
  port :func_sl_force => [:cr, :func_nsl_force]
  port :func_sl_thold_0_b => [:cr, :func_nsl_thold_0_b]
  port :sg_0 => [:cr, :sg_0]
  port :cr_scan_in => [:cr, :scan_in]
  port [:cr, :scan_out] => :cr_scan_out
  port :rv_xu0_s1_v => [:cr, :r0e_e]
  port :rv_xu0_s1_v => [:cr, :r0e]
  port :cr_r0a => [:cr, :r0a]
  port [:cr, :r0d] => :cr_xu0_ex1_r1d
  port :rv_xu0_s2_v => [:cr, :r1e_e]
  port :rv_xu0_s2_v => [:cr, :r1e]
  port :cr_r1a => [:cr, :r1a]
  port [:cr, :r1d] => :cr_xu0_ex1_r2d
  port :rv_xu0_s3_v => [:cr, :r2e_e]
  port :rv_xu0_s3_v => [:cr, :r2e]
  port :cr_r2a => [:cr, :r2a]
  port [:cr, :r2d] => :cr_xu0_ex1_r3d
  port :rv_xu1_s3_v => [:cr, :r3e_e]
  port :rv_xu1_s3_v => [:cr, :r3e]
  port :cr_r3a => [:cr, :r3a]
  port [:cr, :r3d] => :cr_xu1_ex1_r3d
  port :cr_r4e_e => [:cr, :r4e_e]
  port :cr_r4e => [:cr, :r4e]
  port :cr_r4a => [:cr, :r4a]
  port :xu0_cr_ex6_we => [:cr, :w0e_e]
  port :xu0_cr_ex6_we => [:cr, :w0e]
  port :xu0_cr_ex6_wa => [:cr, :w0a]
  port :xu0_cr_ex6_w0d => [:cr, :w0d]
  port :xu1_cr_ex3_we => [:cr, :w1e_e]
  port :xu1_cr_ex3_we => [:cr, :w1e]
  port :xu1_cr_ex3_wa => [:cr, :w1a]
  port :xu1_cr_ex3_w0d => [:cr, :w1d]
  port :lq_xu_cr_ex5_we => [:cr, :w2e_e]
  port :lq_xu_cr_ex5_we => [:cr, :w2e]
  port :lq_xu_cr_ex5_wa => [:cr, :w2a]
  port :lq_xu_cr_ex5_wd => [:cr, :w2d]
  port :lq_xu_cr_l2_we => [:cr, :w3e_e]
  port :lq_xu_cr_l2_we => [:cr, :w3e]
  port :lq_xu_cr_l2_wa => [:cr, :w3a]
  port :lq_xu_cr_l2_wd => [:cr, :w3d]
  port :axu_xu_cr_w0e => [:cr, :w4e_e]
  port :axu_xu_cr_w0e => [:cr, :w4e]
  port :axu_xu_cr_w0a => [:cr, :w4a]
  port :axu_xu_cr_w0d => [:cr, :w4d]

  instance :xer, XuRf0
  port :vdd => [:xer, :vdd]
  port :gnd => [:xer, :gnd]
  port :clk => [:xer, :clk]
  port :rst => [:xer, :rst]
  port :d_mode_dc => [:xer, :d_mode_dc]
  port :delay_lclkr_dc => [:xer, :delay_lclkr_dc]
  port :mpw1_dc_b => [:xer, :mpw1_dc_b]
  port :mpw2_dc_b => [:xer, :mpw2_dc_b]
  port :func_sl_force => [:xer, :func_sl_force]
  port :func_sl_thold_0_b => [:xer, :func_sl_thold_0_b]
  port :func_sl_force => [:xer, :func_nsl_force]
  port :func_sl_thold_0_b => [:xer, :func_nsl_thold_0_b]
  port :sg_0 => [:xer, :sg_0]
  port :xer_scan_in => [:xer, :scan_in]
  port [:xer, :scan_out] => :xer_scan_out
  port :rv_xu0_s2_v => [:xer, :r0e_e]
  port :rv_xu0_s2_v => [:xer, :r0e]
  port :xer_r0a => [:xer, :r0a]
  port [:xer, :r0d] => :xer_xu0_ex1_r2d
  port :rv_xu0_s3_v => [:xer, :r1e_e]
  port :rv_xu0_s3_v => [:xer, :r1e]
  port :xer_r1a => [:xer, :r1a]
  port [:xer, :r1d] => :xer_xu0_ex1_r3d
  port :rv_xu1_s3_v => [:xer, :r2e_e]
  port :rv_xu1_s3_v => [:xer, :r2e]
  port :xer_r2a => [:xer, :r2a]
  port [:xer, :r2d] => :xer_xu1_ex1_r3d
  port :tiup => [:xer, :r3e_e]
  port :tiup => [:xer, :r3e]
  port :iu_rf_xer_t0_p_int => [:xer, :r3a]
  port [:xer, :r3d] => :xer_lq_cp_r0d
  port :tiup => [:xer, :r4e_e]
  port :tiup => [:xer, :r4e]
  port :iu_rf_xer_t1_p_int => [:xer, :r4a]
  port [:xer, :r4d] => :xer_lq_cp_r1d
  port :xu0_xer_ex6_we => [:xer, :w0e_e]
  port :xu0_xer_ex6_we => [:xer, :w0e]
  port :xu0_xer_ex6_wa => [:xer, :w0a]
  port :xu0_xer_ex6_w0d => [:xer, :w0d]
  port :xu1_xer_ex3_we => [:xer, :w1e_e]
  port :xu1_xer_ex3_we => [:xer, :w1e]
  port :xu1_xer_ex3_wa => [:xer, :w1a]
  port :xu1_xer_ex3_w0d => [:xer, :w1d]
  port :xer_w2e_e => [:xer, :w2e_e]
  port :xer_w2e => [:xer, :w2e]
  port :xer_w2a => [:xer, :w2a]
  port :xer_w2d => [:xer, :w2d]
  port :xer_w3e_e => [:xer, :w3e_e]
  port :xer_w3e => [:xer, :w3e]
  port :xer_w3a => [:xer, :w3a]
  port :xer_w3d => [:xer, :w3d]
  port :xer_w4e_e => [:xer, :w4e_e]
  port :xer_w4e => [:xer, :w4e]
  port :xer_w4a => [:xer, :w4a]
  port :xer_w4d => [:xer, :w4d]

  instance :lr, XuRf1
  port :vdd => [:lr, :vdd]
  port :gnd => [:lr, :gnd]
  port :clk => [:lr, :clk]
  port :rst => [:lr, :rst]
  port :d_mode_dc => [:lr, :d_mode_dc]
  port :delay_lclkr_dc => [:lr, :delay_lclkr_dc]
  port :mpw1_dc_b => [:lr, :mpw1_dc_b]
  port :mpw2_dc_b => [:lr, :mpw2_dc_b]
  port :func_sl_force => [:lr, :func_sl_force]
  port :func_sl_thold_0_b => [:lr, :func_sl_thold_0_b]
  port :func_sl_force => [:lr, :func_nsl_force]
  port :func_sl_thold_0_b => [:lr, :func_nsl_thold_0_b]
  port :sg_0 => [:lr, :sg_0]
  port :lr_scan_in => [:lr, :scan_in]
  port [:lr, :scan_out] => :lr_scan_out
  port :rv_xu0_s1_v => [:lr, :r0e_e]
  port :rv_xu0_s1_v => [:lr, :r0e]
  port :lr_r0a => [:lr, :r0a]
  port [:lr, :r0d] => :lr_xu0_ex1_r1d
  port :rv_xu0_s2_v => [:lr, :r1e_e]
  port :rv_xu0_s2_v => [:lr, :r1e]
  port :lr_r1a => [:lr, :r1a]
  port [:lr, :r1d] => :lr_xu0_ex1_r2d
  port :lr_r2e_e => [:lr, :r2e_e]
  port :lr_r2e => [:lr, :r2e]
  port :lr_r2a => [:lr, :r2a]
  port :lr_r3e_e => [:lr, :r3e_e]
  port :lr_r3e => [:lr, :r3e]
  port :lr_r3a => [:lr, :r3a]
  port :lr_r4e_e => [:lr, :r4e_e]
  port :lr_r4e => [:lr, :r4e]
  port :lr_r4a => [:lr, :r4a]
  port :xu0_lr_ex4_we => [:lr, :w0e_e]
  port :xu0_lr_ex4_we => [:lr, :w0e]
  port :xu0_lr_ex4_wa => [:lr, :w0a]
  port :xu0_lr_ex4_w0d => [:lr, :w0d]
  port :lr_w1e_e => [:lr, :w1e_e]
  port :lr_w1e => [:lr, :w1e]
  port :lr_w1a => [:lr, :w1a]
  port :lr_w1d => [:lr, :w1d]
  port :lr_w2e_e => [:lr, :w2e_e]
  port :lr_w2e => [:lr, :w2e]
  port :lr_w2a => [:lr, :w2a]
  port :lr_w2d => [:lr, :w2d]
  port :lr_w3e_e => [:lr, :w3e_e]
  port :lr_w3e => [:lr, :w3e]
  port :lr_w3a => [:lr, :w3a]
  port :lr_w3d => [:lr, :w3d]
  port :lr_w4e_e => [:lr, :w4e_e]
  port :lr_w4e => [:lr, :w4e]
  port :lr_w4a => [:lr, :w4a]
  port :lr_w4d => [:lr, :w4d]

  instance :ctr, XuRf2
  port :vdd => [:ctr, :vdd]
  port :gnd => [:ctr, :gnd]
  port :clk => [:ctr, :clk]
  port :rst => [:ctr, :rst]
  port :d_mode_dc => [:ctr, :d_mode_dc]
  port :delay_lclkr_dc => [:ctr, :delay_lclkr_dc]
  port :mpw1_dc_b => [:ctr, :mpw1_dc_b]
  port :mpw2_dc_b => [:ctr, :mpw2_dc_b]
  port :func_sl_force => [:ctr, :func_sl_force]
  port :func_sl_thold_0_b => [:ctr, :func_sl_thold_0_b]
  port :func_sl_force => [:ctr, :func_nsl_force]
  port :func_sl_thold_0_b => [:ctr, :func_nsl_thold_0_b]
  port :sg_0 => [:ctr, :sg_0]
  port :ctr_scan_in => [:ctr, :scan_in]
  port [:ctr, :scan_out] => :ctr_scan_out
  port :rv_xu0_s2_v => [:ctr, :r0e_e]
  port :rv_xu0_s2_v => [:ctr, :r0e]
  port :ctr_r0a => [:ctr, :r0a]
  port [:ctr, :r0d] => :ctr_xu0_ex1_r2d
  port :ctr_r1e_e => [:ctr, :r1e_e]
  port :ctr_r1e => [:ctr, :r1e]
  port :ctr_r1a => [:ctr, :r1a]
  port :ctr_r2e_e => [:ctr, :r2e_e]
  port :ctr_r2e => [:ctr, :r2e]
  port :ctr_r2a => [:ctr, :r2a]
  port :ctr_r3e_e => [:ctr, :r3e_e]
  port :ctr_r3e => [:ctr, :r3e]
  port :ctr_r3a => [:ctr, :r3a]
  port :ctr_r4e_e => [:ctr, :r4e_e]
  port :ctr_r4e => [:ctr, :r4e]
  port :ctr_r4a => [:ctr, :r4a]
  port :xu0_ctr_ex4_we => [:ctr, :w0e_e]
  port :xu0_ctr_ex4_we => [:ctr, :w0e]
  port :xu0_ctr_ex4_wa => [:ctr, :w0a]
  port :xu0_ctr_ex4_w0d => [:ctr, :w0d]
  port :ctr_w1e_e => [:ctr, :w1e_e]
  port :ctr_w1e => [:ctr, :w1e]
  port :ctr_w1a => [:ctr, :w1a]
  port :ctr_w1d => [:ctr, :w1d]
  port :ctr_w2e_e => [:ctr, :w2e_e]
  port :ctr_w2e => [:ctr, :w2e]
  port :ctr_w2a => [:ctr, :w2a]
  port :ctr_w2d => [:ctr, :w2d]
  port :ctr_w3e_e => [:ctr, :w3e_e]
  port :ctr_w3e => [:ctr, :w3e]
  port :ctr_w3a => [:ctr, :w3a]
  port :ctr_w3d => [:ctr, :w3d]
  port :ctr_w4e_e => [:ctr, :w4e_e]
  port :ctr_w4e => [:ctr, :w4e]
  port :ctr_w4a => [:ctr, :w4a]
  port :ctr_w4d => [:ctr, :w4d]

  instance :gpr, XuGpr
  port :vdd => [:gpr, :vdd]
  port :gnd => [:gpr, :gnd]
  port :clk => [:gpr, :clk]
  port :rst => [:gpr, :rst]
  port :pc_xu_ccflush_dc => [:gpr, :pc_xu_ccflush_dc]
  port :d_mode_dc => [:gpr, :d_mode_dc]
  port :delay_lclkr_dc => [:gpr, :delay_lclkr_dc]
  port :mpw1_dc_b => [:gpr, :mpw1_dc_b]
  port :mpw2_dc_b => [:gpr, :mpw2_dc_b]
  port :func_sl_force => [:gpr, :func_sl_force]
  port :func_sl_thold_0_b => [:gpr, :func_sl_thold_0_b]
  port :sg_0 => [:gpr, :sg_0]
  port :gpr_scan_in => [:gpr, :scan_in]
  port [:gpr, :scan_out] => :gpr_scan_out
  port :rv_xu0_s1_v => [:gpr, :r0e]
  port :rv_xu0_s1_p_int => [:gpr, :r0a]
  port [:gpr, :r0d] => :gpr_xu0_ex1_r1d
  port :rv_xu0_s2_v => [:gpr, :r1e]
  port :rv_xu0_s2_p_int => [:gpr, :r1a]
  port [:gpr, :r1d] => :gpr_xu0_ex1_r2d
  port :rv_xu1_s1_v => [:gpr, :r2e]
  port :rv_xu1_s1_p_int => [:gpr, :r2a]
  port [:gpr, :r2d] => :gpr_xu1_ex1_r1d
  port :rv_xu1_s2_v => [:gpr, :r3e]
  port :rv_xu1_s2_p_int => [:gpr, :r3a]
  port [:gpr, :r3d] => :gpr_xu1_ex1_r2d
  port :rv_xu0_s3_gpr_v => [:gpr, :r4e]
  port :rv_xu0_ex0_s3_t => [:gpr, :r4t_q]
  port :rv_xu0_s3_p_int => [:gpr, :r4a]
  port :xu0_gpr_ex6_we_int => [:gpr, :w0e]
  port :xu0_gpr_ex6_wa_int => [:gpr, :w0a]
  port :xu0_gpr_ex6_wd_int => [:gpr, :w0d]
  port :xu1_gpr_ex3_we_int => [:gpr, :w1e]
  port :xu1_gpr_ex3_wa_int => [:gpr, :w1a]
  port :xu1_gpr_ex3_wd_int => [:gpr, :w1d]
  port :lq_xu_gpr_ex6_we_q => [:gpr, :w2e]
  port :lq_xu_gpr_ex6_wa_q => [:gpr, :w2a]
  port :lq_xu_gpr_ex6_wd_int => [:gpr, :w2d]
  port :lq_xu_gpr_rel_we => [:gpr, :w3e]
  port :lq_xu_gpr_rel_wa_int => [:gpr, :w3a]
  port :lq_xu_gpr_rel_wd_int => [:gpr, :w3d]

  instance :spr, XuSpr
  port :clk => [:spr, :clk]
  port :rst => [:spr, :rst]
  port :an_ac_coreid => [:spr, :an_ac_coreid]
  port :an_ac_chipid_dc => [:spr, :an_ac_chipid_dc]
  port :spr_pvr_version_dc => [:spr, :spr_pvr_version_dc]
  port :spr_pvr_revision_dc => [:spr, :spr_pvr_revision_dc]
  port :spr_pvr_revision_minor_dc => [:spr, :spr_pvr_revision_minor_dc]
  port :an_ac_ext_interrupt => [:spr, :an_ac_ext_interrupt]
  port :an_ac_crit_interrupt => [:spr, :an_ac_crit_interrupt]
  port :an_ac_perf_interrupt => [:spr, :an_ac_perf_interrupt]
  port :an_ac_reservation_vld => [:spr, :an_ac_reservation_vld]
  port :an_ac_tb_update_pulse => [:spr, :an_ac_tb_update_pulse]
  port :an_ac_tb_update_enable => [:spr, :an_ac_tb_update_enable]
  port :an_ac_sleep_en => [:spr, :an_ac_sleep_en]
  port :an_ac_hang_pulse => [:spr, :an_ac_hang_pulse]
  port [:spr, :ac_tc_machine_check] => :ac_tc_machine_check
  port :an_ac_external_mchk => [:spr, :an_ac_external_mchk]
  port :pc_xu_instr_trace_mode => [:spr, :pc_xu_instr_trace_mode]
  port :pc_xu_instr_trace_tid => [:spr, :pc_xu_instr_trace_tid]
  port :an_ac_scan_dis_dc_b => [:spr, :an_ac_scan_dis_dc_b]
  port :an_ac_scan_diag_dc => [:spr, :an_ac_scan_diag_dc]
  port :pc_xu_ccflush_dc => [:spr, :pc_xu_ccflush_dc]
  port :clkoff_dc_b => [:spr, :clkoff_dc_b]
  port :d_mode_dc => [:spr, :d_mode_dc]
  port :delay_lclkr_dc => [:spr, :delay_lclkr_dc]
  port :mpw1_dc_b => [:spr, :mpw1_dc_b]
  port :mpw2_dc_b => [:spr, :mpw2_dc_b]
  port :func_sl_thold_0 => [:spr, :func_sl_thold_2]
  port :func_slp_sl_thold_0 => [:spr, :func_slp_sl_thold_2]
  port :func_sl_thold_0 => [:spr, :func_nsl_thold_2]
  port :func_slp_sl_thold_0 => [:spr, :func_slp_nsl_thold_2]
  port :func_sl_thold_0 => [:spr, :cfg_sl_thold_2]
  port :func_slp_sl_thold_0 => [:spr, :cfg_slp_sl_thold_2]
  port :func_sl_thold_0 => [:spr, :ary_nsl_thold_2]
  port :func_sl_thold_0 => [:spr, :time_sl_thold_2]
  port :func_sl_thold_0 => [:spr, :abst_sl_thold_2]
  port :func_sl_thold_0 => [:spr, :repr_sl_thold_2]
  port :func_sl_thold_0 => [:spr, :gptr_sl_thold_2]
  port :func_sl_thold_0 => [:spr, :bolt_sl_thold_2]
  port :sg_0 => [:spr, :sg_2]
  port :fce_0 => [:spr, :fce_2]
  port :spr_func_scan_in => [:spr, :func_scan_in]
  port [:spr, :func_scan_out] => :spr_func_scan_out
  port :spr_bcfg_scan_in => [:spr, :bcfg_scan_in]
  port [:spr, :bcfg_scan_out] => :spr_bcfg_scan_out
  port :spr_ccfg_scan_in => [:spr, :ccfg_scan_in]
  port [:spr, :ccfg_scan_out] => :spr_ccfg_scan_out
  port :spr_dcfg_scan_in => [:spr, :dcfg_scan_in]
  port [:spr, :dcfg_scan_out] => :spr_dcfg_scan_out
  port :spr_time_scan_in => [:spr, :time_scan_in]
  port [:spr, :time_scan_out] => :spr_time_scan_out
  port :spr_abst_scan_in => [:spr, :abst_scan_in]
  port [:spr, :abst_scan_out] => :spr_abst_scan_out
  port :spr_repr_scan_in => [:spr, :repr_scan_in]
  port [:spr, :repr_scan_out] => :spr_repr_scan_out
  port :spr_gptr_scan_in => [:spr, :gptr_scan_in]
  port [:spr, :gptr_scan_out] => :spr_gptr_scan_out
  port :rv_xu0_vld => [:spr, :rv_xu_vld]
  port :rv_xu0_ex0_ord => [:spr, :rv_xu_ex0_ord]
  port :rv_xu0_ex0_instr => [:spr, :rv_xu_ex0_instr]
  port :rv_xu0_ex0_ifar => [:spr, :rv_xu_ex0_ifar]
  port [:spr, :spr_xu_ord_read_done] => :spr_xu_ord_read_done
  port [:spr, :spr_xu_ord_write_done] => :spr_xu_ord_write_done
  port :xu_spr_ord_ready => [:spr, :xu_spr_ord_ready]
  port :xu_spr_ord_flush => [:spr, :xu_spr_ord_flush]
  port :cp_flush => [:spr, :cp_flush]
  port [:spr, :spr_xu_ex4_rd_data] => :spr_xu_ex4_rd_data
  port :xu_spr_ex2_rs1 => [:spr, :xu_spr_ex2_rs1]
  port :iu_xu_rfi => [:spr, :iu_xu_rfi]
  port :iu_xu_rfgi => [:spr, :iu_xu_rfgi]
  port :iu_xu_rfci => [:spr, :iu_xu_rfci]
  port :iu_xu_rfmci => [:spr, :iu_xu_rfmci]
  port :iu_xu_act => [:spr, :iu_xu_act]
  port :iu_xu_int => [:spr, :iu_xu_int]
  port :iu_xu_gint => [:spr, :iu_xu_gint]
  port :iu_xu_cint => [:spr, :iu_xu_cint]
  port :iu_xu_mcint => [:spr, :iu_xu_mcint]
  port :iu_xu_dear_update => [:spr, :iu_xu_dear_update]
  port :iu_xu_dbsr_update => [:spr, :iu_xu_dbsr_update]
  port :iu_xu_esr_update => [:spr, :iu_xu_esr_update]
  port :iu_xu_force_gsrr => [:spr, :iu_xu_force_gsrr]
  port :iu_xu_dbsr_ude => [:spr, :iu_xu_dbsr_ude]
  port :iu_xu_dbsr_ide => [:spr, :iu_xu_dbsr_ide]
  port [:spr, :xu_iu_dbsr_ide] => :xu_iu_dbsr_ide
  port :iu_xu_nia_t0 => [:spr, :iu_xu_nia_t0]
  port :iu_xu_esr_t0 => [:spr, :iu_xu_esr_t0]
  port :iu_xu_mcsr_t0 => [:spr, :iu_xu_mcsr_t0]
  port :iu_xu_dbsr_t0 => [:spr, :iu_xu_dbsr_t0]
  port :iu_xu_dear_t0 => [:spr, :iu_xu_dear_t0]
  port [:spr, :xu_iu_rest_ifar_t0] => :xu_iu_rest_ifar_t0
  port [:spr, :xu_iu_external_mchk] => :xu_iu_external_mchk
  port [:spr, :xu_iu_ext_interrupt] => :xu_iu_ext_interrupt
  port [:spr, :xu_iu_dec_interrupt] => :xu_iu_dec_interrupt
  port [:spr, :xu_iu_udec_interrupt] => :xu_iu_udec_interrupt
  port [:spr, :xu_iu_perf_interrupt] => :xu_iu_perf_interrupt
  port [:spr, :xu_iu_fit_interrupt] => :xu_iu_fit_interrupt
  port [:spr, :xu_iu_crit_interrupt] => :xu_iu_crit_interrupt
  port [:spr, :xu_iu_wdog_interrupt] => :xu_iu_wdog_interrupt
  port [:spr, :xu_iu_gwdog_interrupt] => :xu_iu_gwdog_interrupt
  port [:spr, :xu_iu_gfit_interrupt] => :xu_iu_gfit_interrupt
  port [:spr, :xu_iu_gdec_interrupt] => :xu_iu_gdec_interrupt
  port [:spr, :xu_iu_dbell_interrupt] => :xu_iu_dbell_interrupt
  port [:spr, :xu_iu_cdbell_interrupt] => :xu_iu_cdbell_interrupt
  port [:spr, :xu_iu_gdbell_interrupt] => :xu_iu_gdbell_interrupt
  port [:spr, :xu_iu_gcdbell_interrupt] => :xu_iu_gcdbell_interrupt
  port [:spr, :xu_iu_gmcdbell_interrupt] => :xu_iu_gmcdbell_interrupt
  port :iu_xu_dbell_taken => [:spr, :iu_xu_dbell_taken]
  port :iu_xu_cdbell_taken => [:spr, :iu_xu_cdbell_taken]
  port :iu_xu_gdbell_taken => [:spr, :iu_xu_gdbell_taken]
  port :iu_xu_gcdbell_taken => [:spr, :iu_xu_gcdbell_taken]
  port :iu_xu_gmcdbell_taken => [:spr, :iu_xu_gmcdbell_taken]
  port :lq_xu_dbell_val => [:spr, :lq_xu_dbell_val]
  port :lq_xu_dbell_type => [:spr, :lq_xu_dbell_type]
  port :lq_xu_dbell_brdcast => [:spr, :lq_xu_dbell_brdcast]
  port :lq_xu_dbell_lpid_match => [:spr, :lq_xu_dbell_lpid_match]
  port :lq_xu_dbell_pirtag => [:spr, :lq_xu_dbell_pirtag]
  port [:spr, :xu_slowspr_val_out] => :xu_slowspr_val_out
  port [:spr, :xu_slowspr_rw_out] => :xu_slowspr_rw_out
  port [:spr, :xu_slowspr_etid_out] => :xu_slowspr_etid_out
  port [:spr, :xu_slowspr_addr_out] => :xu_slowspr_addr_out
  port [:spr, :xu_slowspr_data_out] => :xu_slowspr_data_out
  port [:spr, :xu_iu_fp_precise] => :xu_iu_fp_precise
  port [:spr, :spr_dec_ex4_spr_hypv] => :spr_dec_ex4_spr_hypv
  port [:spr, :spr_dec_ex4_spr_illeg] => :spr_dec_ex4_spr_illeg
  port [:spr, :spr_dec_ex4_spr_priv] => :spr_dec_ex4_spr_priv
  port [:spr, :spr_dec_ex4_np1_flush] => :spr_dec_ex4_np1_flush
  port :pc_xu_pm_hold_thread => [:spr, :pc_xu_pm_hold_thread]
  port :iu_xu_stop => [:spr, :iu_xu_stop]
  port [:spr, :xu_pc_running] => :xu_pc_running
  port [:spr, :xu_iu_run_thread] => :xu_iu_run_thread
  port [:spr, :xu_iu_single_instr_mode] => :xu_iu_single_instr_mode
  port [:spr, :xu_iu_raise_iss_pri] => :xu_iu_raise_iss_pri
  port [:spr, :xu_pc_spr_ccr0_we] => :xu_pc_spr_ccr0_we
  port [:spr, :xu_pc_spr_ccr0_pme] => :xu_pc_spr_ccr0_pme
  port [:spr, :xu_pc_stop_dnh_instr] => :xu_pc_stop_dnh_instr
  port :iu_xu_quiesce => [:spr, :iu_xu_quiesce]
  port :iu_xu_icache_quiesce => [:spr, :iu_xu_icache_quiesce]
  port :lq_xu_quiesce => [:spr, :lq_xu_quiesce]
  port :mm_xu_quiesce => [:spr, :mm_xu_quiesce]
  port :bx_xu_quiesce => [:spr, :bx_xu_quiesce]
  port :pc_xu_extirpts_dis_on_stop => [:spr, :pc_xu_extirpts_dis_on_stop]
  port :pc_xu_timebase_dis_on_stop => [:spr, :pc_xu_timebase_dis_on_stop]
  port :pc_xu_decrem_dis_on_stop => [:spr, :pc_xu_decrem_dis_on_stop]
  port :pc_xu_event_count_mode => [:spr, :pc_xu_event_count_mode]
  port :pc_xu_event_bus_enable => [:spr, :pc_xu_event_bus_enable]
  port :xu_event_bus_in => [:spr, :xu_event_bus_in]
  port [:spr, :xu_event_bus_out] => :xu_event_bus_out
  port :div_spr_running => [:spr, :div_spr_running]
  port :mul_spr_running => [:spr, :mul_spr_running]
  port :pc_xu_ram_active => [:spr, :pc_xu_ram_active]
  port :pc_xu_msrovride_enab => [:spr, :pc_xu_msrovride_enab]
  port :pc_xu_msrovride_pr => [:spr, :pc_xu_msrovride_pr]
  port :pc_xu_msrovride_gs => [:spr, :pc_xu_msrovride_gs]
  port :pc_xu_msrovride_de => [:spr, :pc_xu_msrovride_de]
  port :pc_xu_spr_cesr1_pmae => [:spr, :pc_xu_spr_cesr1_pmae]
  port [:spr, :xu_pc_perfmon_alert] => :xu_pc_perfmon_alert
  port :iu_xu_instr_cpl => [:spr, :iu_xu_instr_cpl]
  port [:spr, :xu_pc_err_llbust_attempt] => :xu_pc_err_llbust_attempt
  port [:spr, :xu_pc_err_llbust_failed] => :xu_pc_err_llbust_failed
  port :pc_xu_reset_wd_complete => [:spr, :pc_xu_reset_wd_complete]
  port :pc_xu_reset_1_complete => [:spr, :pc_xu_reset_1_complete]
  port :pc_xu_reset_2_complete => [:spr, :pc_xu_reset_2_complete]
  port :pc_xu_reset_3_complete => [:spr, :pc_xu_reset_3_complete]
  port [:spr, :ac_tc_reset_1_request] => :ac_tc_reset_1_request
  port [:spr, :ac_tc_reset_2_request] => :ac_tc_reset_2_request
  port [:spr, :ac_tc_reset_3_request] => :ac_tc_reset_3_request
  port [:spr, :ac_tc_reset_wd_request] => :ac_tc_reset_wd_request
  port :pc_xu_inj_llbust_attempt => [:spr, :pc_xu_inj_llbust_attempt]
  port :pc_xu_inj_llbust_failed => [:spr, :pc_xu_inj_llbust_failed]
  port :pc_xu_inj_wdt_reset => [:spr, :pc_xu_inj_wdt_reset]
  port [:spr, :xu_pc_err_wdt_reset] => :xu_pc_err_wdt_reset
  port :pc_xu_inj_sprg_ecc => [:spr, :pc_xu_inj_sprg_ecc]
  port [:spr, :xu_pc_err_sprg_ecc] => :xu_pc_err_sprg_ecc
  port [:spr, :xu_pc_err_sprg_ue] => :xu_pc_err_sprg_ue
  port [:spr, :xu_iu_msrovride_enab] => :xu_iu_msrovride_enab
  port :spr_dbcr0_edm => [:spr, :spr_dbcr0_edm]
  port [:spr, :spr_xucr0_clkg_ctl] => :spr_xucr0_clkg_ctl
  port [:spr, :xu_iu_iac1_en] => :xu_iu_iac1_en
  port [:spr, :xu_iu_iac2_en] => :xu_iu_iac2_en
  port [:spr, :xu_iu_iac3_en] => :xu_iu_iac3_en
  port [:spr, :xu_iu_iac4_en] => :xu_iu_iac4_en
  port :lq_xu_spr_xucr0_cslc_xuop => [:spr, :lq_xu_spr_xucr0_cslc_xuop]
  port :lq_xu_spr_xucr0_cslc_binv => [:spr, :lq_xu_spr_xucr0_cslc_binv]
  port :lq_xu_spr_xucr0_clo => [:spr, :lq_xu_spr_xucr0_clo]
  port :lq_xu_spr_xucr0_cul => [:spr, :lq_xu_spr_xucr0_cul]
  port [:spr, :spr_epcr_extgs] => :spr_epcr_extgs
  port [:spr, :spr_epcr_icm] => :spr_epcr_icm
  port [:spr, :spr_epcr_gicm] => :spr_epcr_gicm
  port [:spr, :spr_msr_de] => :spr_msr_de
  port [:spr, :spr_msr_pr] => :spr_msr_pr_int
  port [:spr, :spr_msr_is] => :spr_msr_is
  port [:spr, :spr_msr_cm] => :spr_msr_cm_int
  port [:spr, :spr_msr_gs] => :spr_msr_gs_int
  port [:spr, :spr_msr_ee] => :spr_msr_ee
  port [:spr, :spr_msr_ce] => :spr_msr_ce
  port [:spr, :spr_msr_me] => :spr_msr_me
  port [:spr, :spr_msr_fe0] => :spr_msr_fe0
  port [:spr, :spr_msr_fe1] => :spr_msr_fe1
  port [:spr, :spr_ccr2_en_pc] => :spr_ccr2_en_pc_int
  port [:spr, :spr_ccr4_en_dnh] => :spr_ccr4_en_dnh
  port [:spr, :xu_lsu_spr_xucr0_clfc] => :xu_lsu_spr_xucr0_clfc
  port [:spr, :spr_dvc1_t0] => :spr_dvc1_t0
  port [:spr, :spr_dvc2_t0] => :spr_dvc2_t0
  port [:spr, :spr_xesr1] => :spr_xesr1
  port [:spr, :spr_xesr2] => :spr_xesr2
  port [:spr, :perf_event_en] => :perf_event_en
  port [:spr, :spr_ccr2_en_dcr] => :spr_ccr2_en_dcr
  port [:spr, :spr_ccr2_en_trace] => :spr_ccr2_en_trace
  port [:spr, :spr_ccr2_ifratsc] => :spr_ccr2_ifratsc
  port [:spr, :spr_ccr2_ifrat] => :spr_ccr2_ifrat
  port [:spr, :spr_ccr2_dfratsc] => :spr_ccr2_dfratsc
  port [:spr, :spr_ccr2_dfrat] => :spr_ccr2_dfrat
  port [:spr, :spr_ccr2_ucode_dis] => :spr_ccr2_ucode_dis
  port [:spr, :spr_ccr2_ap] => :spr_ccr2_ap
  port [:spr, :spr_ccr2_en_attn] => :spr_ccr2_en_attn
  port [:spr, :spr_ccr2_en_ditc] => :spr_ccr2_en_ditc
  port [:spr, :spr_ccr2_en_icswx] => :spr_ccr2_en_icswx
  port [:spr, :spr_ccr2_notlb] => :spr_ccr2_notlb_int
  port [:spr, :spr_xucr0_trace_um] => :spr_xucr0_trace_um
  port [:spr, :xu_lsu_spr_xucr0_mbar_ack] => :xu_lsu_spr_xucr0_mbar_ack
  port [:spr, :xu_lsu_spr_xucr0_tlbsync] => :xu_lsu_spr_xucr0_tlbsync
  port [:spr, :spr_xucr0_cls] => :spr_xucr0_cls
  port [:spr, :xu_lsu_spr_xucr0_aflsta] => :xu_lsu_spr_xucr0_aflsta
  port [:spr, :spr_xucr0_mddp] => :spr_xucr0_mddp
  port [:spr, :xu_lsu_spr_xucr0_cred] => :xu_lsu_spr_xucr0_cred
  port [:spr, :xu_lsu_spr_xucr0_rel] => :xu_lsu_spr_xucr0_rel
  port [:spr, :spr_xucr0_mdcp] => :spr_xucr0_mdcp
  port [:spr, :xu_lsu_spr_xucr0_flsta] => :xu_lsu_spr_xucr0_flsta
  port [:spr, :xu_lsu_spr_xucr0_l2siw] => :xu_lsu_spr_xucr0_l2siw
  port [:spr, :xu_lsu_spr_xucr0_flh2l2] => :xu_lsu_spr_xucr0_flh2l2
  port [:spr, :xu_lsu_spr_xucr0_dcdis] => :xu_lsu_spr_xucr0_dcdis
  port [:spr, :xu_lsu_spr_xucr0_wlk] => :xu_lsu_spr_xucr0_wlk
  port [:spr, :spr_xucr4_mmu_mchk] => :spr_xucr4_mmu_mchk
  port [:spr, :spr_xucr4_mddmh] => :spr_xucr4_mddmh
  port [:spr, :spr_dbcr0_idm] => :spr_dbcr0_idm
  port [:spr, :spr_dbcr0_icmp] => :spr_dbcr0_icmp
  port [:spr, :spr_dbcr0_brt] => :spr_dbcr0_brt
  port [:spr, :spr_dbcr0_irpt] => :spr_dbcr0_irpt
  port [:spr, :spr_dbcr0_trap] => :spr_dbcr0_trap
  port [:spr, :spr_dbcr0_dac1] => :spr_dbcr0_dac1
  port [:spr, :spr_dbcr0_dac2] => :spr_dbcr0_dac2
  port [:spr, :spr_dbcr0_ret] => :spr_dbcr0_ret
  port [:spr, :spr_dbcr0_dac3] => :spr_dbcr0_dac3
  port [:spr, :spr_dbcr0_dac4] => :spr_dbcr0_dac4
  port [:spr, :spr_dbcr1_iac12m] => :spr_dbcr1_iac12m
  port [:spr, :spr_dbcr1_iac34m] => :spr_dbcr1_iac34m
  port [:spr, :spr_epcr_dtlbgs] => :spr_epcr_dtlbgs
  port [:spr, :spr_epcr_itlbgs] => :spr_epcr_itlbgs
  port [:spr, :spr_epcr_dsigs] => :spr_epcr_dsigs
  port [:spr, :spr_epcr_isigs] => :spr_epcr_isigs
  port [:spr, :spr_epcr_duvd] => :spr_epcr_duvd
  port [:spr, :spr_epcr_dgtmi] => :spr_epcr_dgtmi_int
  port [:spr, :xu_mm_spr_epcr_dmiuh] => :xu_mm_spr_epcr_dmiuh
  port [:spr, :spr_msr_ucle] => :spr_msr_ucle
  port [:spr, :spr_msr_spv] => :spr_msr_spv
  port [:spr, :spr_msr_fp] => :spr_msr_fp
  port [:spr, :spr_msr_ds] => :spr_msr_ds
  port [:spr, :spr_msrp_uclep] => :spr_msrp_uclep
  port :bo_enable_2 => [:spr, :bo_enable_2]
  port :pc_xu_bo_reset => [:spr, :pc_xu_bo_reset]
  port :pc_xu_bo_unload => [:spr, :pc_xu_bo_unload]
  port :pc_xu_bo_repair => [:spr, :pc_xu_bo_repair]
  port :pc_xu_bo_shdata => [:spr, :pc_xu_bo_shdata]
  port :pc_xu_bo_select => [:spr, :pc_xu_bo_select]
  port [:spr, :xu_pc_bo_fail] => :xu_pc_bo_fail
  port [:spr, :xu_pc_bo_diagout] => :xu_pc_bo_diagout
  port :an_ac_lbist_ary_wrt_thru_dc => [:spr, :an_ac_lbist_ary_wrt_thru_dc]
  port :pc_xu_abist_ena_dc => [:spr, :pc_xu_abist_ena_dc]
  port :pc_xu_abist_g8t_wenb => [:spr, :pc_xu_abist_g8t_wenb]
  port :pc_xu_abist_waddr_0 => [:spr, :pc_xu_abist_waddr_0]
  port :pc_xu_abist_di_0 => [:spr, :pc_xu_abist_di_0]
  port :pc_xu_abist_g8t1p_renb_0 => [:spr, :pc_xu_abist_g8t1p_renb_0]
  port :pc_xu_abist_raddr_0 => [:spr, :pc_xu_abist_raddr_0]
  port :pc_xu_abist_wl32_comp_ena => [:spr, :pc_xu_abist_wl32_comp_ena]
  port :pc_xu_abist_raw_dc_b => [:spr, :pc_xu_abist_raw_dc_b]
  port :pc_xu_abist_g8t_dcomp => [:spr, :pc_xu_abist_g8t_dcomp]
  port :pc_xu_abist_g8t_bw_1 => [:spr, :pc_xu_abist_g8t_bw_1]
  port :pc_xu_abist_g8t_bw_0 => [:spr, :pc_xu_abist_g8t_bw_0]
  port :pc_xu_trace_bus_enable => [:spr, :pc_xu_trace_bus_enable]
  port :spr_debug_mux_ctrls => [:spr, :spr_debug_mux_ctrls]
  port :spr_debug_data_in => [:spr, :spr_debug_data_in]
  port [:spr, :spr_debug_data_out] => :spr_debug_data_out
  port :vdd => [:spr, :vcs]
  port :vdd => [:spr, :vdd]
  port :gnd => [:spr, :gnd]

  instance :xu_pc_ram_done_latch, TriRlmlatchP
  port :vdd => [:xu_pc_ram_done_latch, :vd]
  port :gnd => [:xu_pc_ram_done_latch, :gd]
  port :clk => [:xu_pc_ram_done_latch, :clk]
  port :rst => [:xu_pc_ram_done_latch, :rst]
  port :xu_pc_ram_done_latch_act => [:xu_pc_ram_done_latch, :act]
  port :func_sl_force => [:xu_pc_ram_done_latch, :force_t]
  port :func_sl_thold_0_b => [:xu_pc_ram_done_latch, :thold_b]
  port :d_mode_dc => [:xu_pc_ram_done_latch, :d_mode]
  port :sg_0 => [:xu_pc_ram_done_latch, :sg]
  port :delay_lclkr_dc => [:xu_pc_ram_done_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xu_pc_ram_done_latch, :mpw1_b]
  port :mpw2_dc_b => [:xu_pc_ram_done_latch, :mpw2_b]
  port :xu_pc_ram_done_latch_scin => [:xu_pc_ram_done_latch, :scin]
  port :xu_pc_ram_done_d => [:xu_pc_ram_done_latch, :din]
  port [:xu_pc_ram_done_latch, :scout] => :xu_pc_ram_done_latch_scout
  port [:xu_pc_ram_done_latch, :dout] => :xu_pc_ram_done_q

  instance :xu_pc_ram_data_latch, TriRlmregP
  port :vdd => [:xu_pc_ram_data_latch, :vd]
  port :gnd => [:xu_pc_ram_data_latch, :gd]
  port :clk => [:xu_pc_ram_data_latch, :clk]
  port :rst => [:xu_pc_ram_data_latch, :rst]
  port :xu_pc_ram_done_d => [:xu_pc_ram_data_latch, :act]
  port :func_sl_force => [:xu_pc_ram_data_latch, :force_t]
  port :func_sl_thold_0_b => [:xu_pc_ram_data_latch, :thold_b]
  port :d_mode_dc => [:xu_pc_ram_data_latch, :d_mode]
  port :sg_0 => [:xu_pc_ram_data_latch, :sg]
  port :delay_lclkr_dc => [:xu_pc_ram_data_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xu_pc_ram_data_latch, :mpw1_b]
  port :mpw2_dc_b => [:xu_pc_ram_data_latch, :mpw2_b]
  port :xu_pc_ram_data_latch_scin => [:xu_pc_ram_data_latch, :scin]
  port :xu_pc_ram_data_d => [:xu_pc_ram_data_latch, :din]
  port [:xu_pc_ram_data_latch, :scout] => :xu_pc_ram_data_latch_scout
  port [:xu_pc_ram_data_latch, :dout] => :xu_pc_ram_data_q

  instance :lq_xu_gpr_ex6_we_latch, TriRlmlatchP
  port :vdd => [:lq_xu_gpr_ex6_we_latch, :vd]
  port :gnd => [:lq_xu_gpr_ex6_we_latch, :gd]
  port :clk => [:lq_xu_gpr_ex6_we_latch, :clk]
  port :rst => [:lq_xu_gpr_ex6_we_latch, :rst]
  port :lq_xu_gpr_ex6_we_latch_act => [:lq_xu_gpr_ex6_we_latch, :act]
  port :func_sl_force => [:lq_xu_gpr_ex6_we_latch, :force_t]
  port :func_sl_thold_0_b => [:lq_xu_gpr_ex6_we_latch, :thold_b]
  port :d_mode_dc => [:lq_xu_gpr_ex6_we_latch, :d_mode]
  port :sg_0 => [:lq_xu_gpr_ex6_we_latch, :sg]
  port :delay_lclkr_dc => [:lq_xu_gpr_ex6_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:lq_xu_gpr_ex6_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:lq_xu_gpr_ex6_we_latch, :mpw2_b]
  port :lq_xu_gpr_ex6_we_latch_scin => [:lq_xu_gpr_ex6_we_latch, :scin]
  port :lq_xu_gpr_ex6_we_d => [:lq_xu_gpr_ex6_we_latch, :din]
  port [:lq_xu_gpr_ex6_we_latch, :scout] => :lq_xu_gpr_ex6_we_latch_scout
  port [:lq_xu_gpr_ex6_we_latch, :dout] => :lq_xu_gpr_ex6_we_q

  instance :lq_xu_gpr_ex6_wa_latch, TriRlmregP3
  port :vdd => [:lq_xu_gpr_ex6_wa_latch, :vd]
  port :gnd => [:lq_xu_gpr_ex6_wa_latch, :gd]
  port :clk => [:lq_xu_gpr_ex6_wa_latch, :clk]
  port :rst => [:lq_xu_gpr_ex6_wa_latch, :rst]
  port :lq_xu_ex5_act => [:lq_xu_gpr_ex6_wa_latch, :act]
  port :func_sl_force => [:lq_xu_gpr_ex6_wa_latch, :force_t]
  port :func_sl_thold_0_b => [:lq_xu_gpr_ex6_wa_latch, :thold_b]
  port :d_mode_dc => [:lq_xu_gpr_ex6_wa_latch, :d_mode]
  port :sg_0 => [:lq_xu_gpr_ex6_wa_latch, :sg]
  port :delay_lclkr_dc => [:lq_xu_gpr_ex6_wa_latch, :delay_lclkr]
  port :mpw1_dc_b => [:lq_xu_gpr_ex6_wa_latch, :mpw1_b]
  port :mpw2_dc_b => [:lq_xu_gpr_ex6_wa_latch, :mpw2_b]
  port :lq_xu_gpr_ex6_wa_latch_scin => [:lq_xu_gpr_ex6_wa_latch, :scin]
  port :lq_xu_gpr_ex6_wa_d => [:lq_xu_gpr_ex6_wa_latch, :din]
  port [:lq_xu_gpr_ex6_wa_latch, :scout] => :lq_xu_gpr_ex6_wa_latch_scout
  port [:lq_xu_gpr_ex6_wa_latch, :dout] => :lq_xu_gpr_ex6_wa_q

  instance :lq_xu_gpr_ex6_wd_latch, TriRlmregP
  port :vdd => [:lq_xu_gpr_ex6_wd_latch, :vd]
  port :gnd => [:lq_xu_gpr_ex6_wd_latch, :gd]
  port :clk => [:lq_xu_gpr_ex6_wd_latch, :clk]
  port :rst => [:lq_xu_gpr_ex6_wd_latch, :rst]
  port :lq_xu_ex5_act => [:lq_xu_gpr_ex6_wd_latch, :act]
  port :func_sl_force => [:lq_xu_gpr_ex6_wd_latch, :force_t]
  port :func_sl_thold_0_b => [:lq_xu_gpr_ex6_wd_latch, :thold_b]
  port :d_mode_dc => [:lq_xu_gpr_ex6_wd_latch, :d_mode]
  port :sg_0 => [:lq_xu_gpr_ex6_wd_latch, :sg]
  port :delay_lclkr_dc => [:lq_xu_gpr_ex6_wd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:lq_xu_gpr_ex6_wd_latch, :mpw1_b]
  port :mpw2_dc_b => [:lq_xu_gpr_ex6_wd_latch, :mpw2_b]
  port :lq_xu_gpr_ex6_wd_latch_scin => [:lq_xu_gpr_ex6_wd_latch, :scin]
  port :lq_xu_gpr_ex6_wd_d => [:lq_xu_gpr_ex6_wd_latch, :din]
  port [:lq_xu_gpr_ex6_wd_latch, :scout] => :lq_xu_gpr_ex6_wd_latch_scout
  port [:lq_xu_gpr_ex6_wd_latch, :dout] => :lq_xu_gpr_ex6_wd_q

  behavior do
    func_slp_sl_thold_0 <= (~func_slp_sl_thold_0_b)
    func_sl_thold_0 <= (~func_sl_thold_0_b)
    spr_debug_mux_ctrls <= lit(0, width: 11)
    spr_debug_data_in <= lit(0, width: 32)
    tiup <= lit(1, width: 1)
    iu_rf_xer_t0_p_int <= iu_rf_xer_p_t0
    iu_rf_xer_t1_p_int <= lit(0, width: 4)
    xer_lq_cp_rd <= xer_lq_cp_r0d[9]
    spr_msr_cm <= spr_msr_cm_int
    spr_msr_gs <= spr_msr_gs_int
    spr_msr_pr <= spr_msr_pr_int
    spr_epcr_dgtmi <= spr_epcr_dgtmi_int
    spr_ccr2_notlb <= spr_ccr2_notlb_int
    spr_ccr2_en_pc <= spr_ccr2_en_pc_int
    xu0_gpr_ex6_we <= xu0_gpr_ex6_we_int
    xu0_gpr_ex6_wa <= xu0_gpr_ex6_wa_int
    xu0_gpr_ex6_wd <= xu0_gpr_ex6_wd_int[73..2]
    xu1_gpr_ex3_we <= xu1_gpr_ex3_we_int
    xu1_gpr_ex3_wa <= xu1_gpr_ex3_wa_int
    xu1_gpr_ex3_wd <= xu1_gpr_ex3_wd_int[73..2]
    lq_xu_gpr_ex6_we_d <= lq_xu_gpr_ex5_we
    lq_xu_gpr_ex6_wa_d <= lq_xu_gpr_ex5_wa[5..0]
    lq_xu_gpr_ex6_wd_d <= lq_xu_ex5_rt
    lq_xu_gpr_ex6_wd_int <= cat(lq_xu_gpr_ex6_wd_q, lq_xu_gpr_ex6_par, lit(2, width: 2))
    lq_xu_gpr_rel_wa_int <= lq_xu_gpr_rel_wa[5..0]
    lq_xu_cr_ex5_wd <= lq_xu_ex5_cr
    xu_pc_ram_done_d <= (xu0_pc_ram_done | xu1_pc_ram_done)
    xu_pc_ram_data_d <= mux((xu0_pc_ram_done == lit(1, width: 1)), xu0_pc_ram_data, xu1_pc_ram_data)
    xu_pc_ram_done <= xu_pc_ram_done_q
    xu_pc_ram_data <= xu_pc_ram_data_q
    xu0_lq_ex3_act <= xu0_xu1_ex3_act
    xu1_lq_ex3_act <= xu1_xu0_ex3_act
    rv_xu0_s1_p_int <= rv_xu0_s1_p
    rv_xu0_s2_p_int <= rv_xu0_s2_p
    rv_xu0_s3_p_int <= rv_xu0_s3_p
    rv_xu1_s1_p_int <= rv_xu1_s1_p
    rv_xu1_s2_p_int <= rv_xu1_s2_p
    rv_xu1_s3_p_int <= rv_xu1_s3_p
    rv_xu0_s3_gpr_v <= (reduce_or(rv_xu0_vld) & rv_xu0_s3_v)
    xu_axu_lq_ex4_addr <= lq_xu_axu_ex4_addr
    xu_axu_lq_ex5_we <= lq_xu_axu_ex5_we
    xu_axu_lq_ex5_le <= lq_xu_axu_ex5_le
    xu_axu_lq_ex5_wa <= lq_xu_gpr_ex5_wa
    xu_axu_lq_ex5_wd <= lq_xu_ex5_rt
    xu_axu_lq_ex5_abort <= lq_xu_ex5_abort
    xu_axu_lq_rel_we <= lq_xu_axu_rel_we
    xu_axu_lq_rel_le <= lq_xu_axu_rel_le
    xu_axu_lq_rel_wa <= lq_xu_gpr_rel_wa
    xu_axu_lq_rel_wd <= lq_xu_gpr_rel_wd
    xu_lq_axu_ex_stq_val <= axu_xu_lq_ex_stq_val
    xu_lq_axu_ex_stq_itag <= axu_xu_lq_ex_stq_itag
    xu_lq_axu_exp1_stq_data <= axu_xu_lq_exp1_stq_data
    xu0_debug_bus_in <= xu_debug_bus_in
    xu0_coretrace_ctrls_in <= xu_coretrace_ctrls_in
    xu1_debug_bus_in <= xu0_debug_bus_out
    xu1_coretrace_ctrls_in <= xu0_coretrace_ctrls_out
    xu_debug_bus_out <= xu1_debug_bus_out
    xu_coretrace_ctrls_out <= xu1_coretrace_ctrls_out
    _siv_1 = cat(
      xu1_scan_out, cr_scan_out, xer_scan_out, lr_scan_out, ctr_scan_out, gpr_scan_out,
      spr_func_scan_out, spr_bcfg_scan_out, spr_ccfg_scan_out, spr_dcfg_scan_out, spr_time_scan_out,
      spr_abst_scan_out, spr_repr_scan_out, spr_gptr_scan_out, xu_pc_ram_done_latch_scout,
      xu_pc_ram_data_latch_scout, lq_xu_gpr_ex6_we_latch_scout, lq_xu_gpr_ex6_wa_latch_scout,
      lq_xu_gpr_ex6_wd_latch_scout
    )
    siv <= cat(_siv_1, scan_in)
    scan_out <= xu0_scan_out
    xu0_scan_in <= xu1_scan_out
    xu0_lq_xu_rel_rt <= lq_xu_gpr_rel_wd_int_73_10
    xu1_scan_in <= cr_scan_out
    xu1_lq_xu_rel_rt <= lq_xu_gpr_rel_wd_int_73_10
    cr_scan_in <= xer_scan_out
    cr_r0a <= rv_xu0_s1_p_int[4..0]
    cr_r1a <= rv_xu0_s2_p_int[4..0]
    cr_r2a <= rv_xu0_s3_p_int[4..0]
    cr_r3a <= rv_xu1_s3_p_int[4..0]
    cr_r4e_e <= lit(0, width: 1)
    cr_r4e <= lit(0, width: 1)
    cr_r4a <= lit(0, width: 5)
    xer_scan_in <= lr_scan_out
    xer_r0a <= rv_xu0_s2_p_int[3..0]
    xer_r1a <= rv_xu0_s3_p_int[3..0]
    xer_r2a <= rv_xu1_s3_p_int[3..0]
    xer_w2e_e <= lit(0, width: 1)
    xer_w2e <= lit(0, width: 1)
    xer_w2a <= lit(0, width: 4)
    xer_w2d <= lit(0, width: 10)
    xer_w3e_e <= lit(0, width: 1)
    xer_w3e <= lit(0, width: 1)
    xer_w3a <= lit(0, width: 4)
    xer_w3d <= lit(0, width: 10)
    xer_w4e_e <= lit(0, width: 1)
    xer_w4e <= lit(0, width: 1)
    xer_w4a <= lit(0, width: 4)
    xer_w4d <= lit(0, width: 10)
    lr_scan_in <= ctr_scan_out
    lr_r0a <= rv_xu0_s1_p_int[2..0]
    lr_r1a <= rv_xu0_s2_p_int[2..0]
    lr_r2e_e <= lit(0, width: 1)
    lr_r2e <= lit(0, width: 1)
    lr_r2a <= lit(0, width: 3)
    lr_r3e_e <= lit(0, width: 1)
    lr_r3e <= lit(0, width: 1)
    lr_r3a <= lit(0, width: 3)
    lr_r4e_e <= lit(0, width: 1)
    lr_r4e <= lit(0, width: 1)
    lr_r4a <= lit(0, width: 3)
    lr_w1e_e <= lit(0, width: 1)
    lr_w1e <= lit(0, width: 1)
    lr_w1a <= lit(0, width: 3)
    lr_w1d <= lit(0, width: 64)
    lr_w2e_e <= lit(0, width: 1)
    lr_w2e <= lit(0, width: 1)
    lr_w2a <= lit(0, width: 3)
    lr_w2d <= lit(0, width: 64)
    lr_w3e_e <= lit(0, width: 1)
    lr_w3e <= lit(0, width: 1)
    lr_w3a <= lit(0, width: 3)
    lr_w3d <= lit(0, width: 64)
    lr_w4e_e <= lit(0, width: 1)
    lr_w4e <= lit(0, width: 1)
    lr_w4a <= lit(0, width: 3)
    lr_w4d <= lit(0, width: 64)
    ctr_scan_in <= gpr_scan_out
    ctr_r0a <= rv_xu0_s2_p_int[2..0]
    ctr_r1e_e <= lit(0, width: 1)
    ctr_r1e <= lit(0, width: 1)
    ctr_r1a <= lit(0, width: 3)
    ctr_r2e_e <= lit(0, width: 1)
    ctr_r2e <= lit(0, width: 1)
    ctr_r2a <= lit(0, width: 3)
    ctr_r3e_e <= lit(0, width: 1)
    ctr_r3e <= lit(0, width: 1)
    ctr_r3a <= lit(0, width: 3)
    ctr_r4e_e <= lit(0, width: 1)
    ctr_r4e <= lit(0, width: 1)
    ctr_r4a <= lit(0, width: 3)
    ctr_w1e_e <= lit(0, width: 1)
    ctr_w1e <= lit(0, width: 1)
    ctr_w1a <= lit(0, width: 3)
    ctr_w1d <= lit(0, width: 64)
    ctr_w2e_e <= lit(0, width: 1)
    ctr_w2e <= lit(0, width: 1)
    ctr_w2a <= lit(0, width: 3)
    ctr_w2d <= lit(0, width: 64)
    ctr_w3e_e <= lit(0, width: 1)
    ctr_w3e <= lit(0, width: 1)
    ctr_w3a <= lit(0, width: 3)
    ctr_w3d <= lit(0, width: 64)
    ctr_w4e_e <= lit(0, width: 1)
    ctr_w4e <= lit(0, width: 1)
    ctr_w4a <= lit(0, width: 3)
    ctr_w4d <= lit(0, width: 64)
    gpr_scan_in <= spr_func_scan_out[2]
    spr_func_scan_in <= cat(spr_func_scan_out[1..0], spr_bcfg_scan_out)
    spr_bcfg_scan_in <= spr_ccfg_scan_out
    spr_ccfg_scan_in <= spr_dcfg_scan_out
    spr_dcfg_scan_in <= spr_time_scan_out
    spr_time_scan_in <= spr_abst_scan_out
    spr_abst_scan_in <= spr_repr_scan_out
    spr_repr_scan_in <= spr_gptr_scan_out
    spr_gptr_scan_in <= xu_pc_ram_done_latch_scout
    xu_pc_ram_done_latch_act <= lit(1, width: 1)
    xu_pc_ram_done_latch_scin <= xu_pc_ram_data_latch_scout[63]
    xu_pc_ram_data_latch_scin <= cat(xu_pc_ram_data_latch_scout[62..0], lq_xu_gpr_ex6_we_latch_scout)
    lq_xu_gpr_ex6_we_latch_act <= lit(1, width: 1)
    lq_xu_gpr_ex6_we_latch_scin <= lq_xu_gpr_ex6_wa_latch_scout[5]
    lq_xu_gpr_ex6_wa_latch_scin <= cat(lq_xu_gpr_ex6_wa_latch_scout[4..0], lq_xu_gpr_ex6_wd_latch_scout[63])
    lq_xu_gpr_ex6_wd_latch_scin <= cat(lq_xu_gpr_ex6_wd_latch_scout[62..0], scan_in)
    lq_xu_gpr_ex6_par_0_0 <= reduce_xor(lq_xu_gpr_ex6_wd_q[7..0])
    lq_xu_gpr_ex6_par_1_1 <= reduce_xor(lq_xu_gpr_ex6_wd_q[15..8])
    lq_xu_gpr_ex6_par_2_2 <= reduce_xor(lq_xu_gpr_ex6_wd_q[23..16])
    lq_xu_gpr_ex6_par_3_3 <= reduce_xor(lq_xu_gpr_ex6_wd_q[31..24])
    lq_xu_gpr_ex6_par_4_4 <= reduce_xor(lq_xu_gpr_ex6_wd_q[39..32])
    lq_xu_gpr_ex6_par_5_5 <= reduce_xor(lq_xu_gpr_ex6_wd_q[47..40])
    lq_xu_gpr_ex6_par_6_6 <= reduce_xor(lq_xu_gpr_ex6_wd_q[55..48])
    lq_xu_gpr_ex6_par_7_7 <= reduce_xor(lq_xu_gpr_ex6_wd_q[63..56])
    lq_xu_gpr_ex6_par <= cat(
      lq_xu_gpr_ex6_par_7_7, lq_xu_gpr_ex6_par_6_6, lq_xu_gpr_ex6_par_5_5, lq_xu_gpr_ex6_par_4_4,
      lq_xu_gpr_ex6_par_3_3, lq_xu_gpr_ex6_par_2_2, lq_xu_gpr_ex6_par_1_1, lq_xu_gpr_ex6_par_0_0
    )
    lq_xu_gpr_rel_wd_int_9_2 <= lq_xu_gpr_rel_wd[71..64]
    lq_xu_gpr_rel_wd_int_73_10 <= lq_xu_gpr_rel_wd[71..8]
    lq_xu_gpr_rel_wd_int <= cat(lq_xu_gpr_rel_wd_int_73_10, lq_xu_gpr_rel_wd_int_9_2, lit(3, width: 2))
    sov <= cat(
      xu0_scan_out, xu1_scan_out, cr_scan_out, xer_scan_out, lr_scan_out, ctr_scan_out, gpr_scan_out,
      spr_func_scan_out, spr_bcfg_scan_out, spr_ccfg_scan_out, spr_dcfg_scan_out, spr_time_scan_out,
      spr_abst_scan_out, spr_repr_scan_out, spr_gptr_scan_out, xu_pc_ram_done_latch_scout,
      xu_pc_ram_data_latch_scout, lq_xu_gpr_ex6_we_latch_scout, lq_xu_gpr_ex6_wa_latch_scout,
      lq_xu_gpr_ex6_wd_latch_scout
    )
    gnd <= lit(0, width: 1)
    vdd <= lit(0, width: 1)
  end
end
