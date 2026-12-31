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
# //  Description:  Completion Unit
# //
# //*****************************************************************************

# dev/verilog/work/iuq_cpl_top.v:37 (fixed configuration)
class IuqCplTop < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_cpl_top"
  end

  output :completion0, width: 28
  output :completion1, width: 28
  input :clk
  input :rst
  input :tc_ac_ccflush_dc
  input :clkoff_dc_b
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :pc_iu_func_sl_thold_2
  input :pc_iu_func_slp_sl_thold_2
  input :pc_iu_sg_2
  input :cp_scan_in, width: 2
  output :cp_scan_out, width: 2
  input :pc_iu_event_bus_enable
  input :pc_iu_event_count_mode, width: 3
  input :spr_cp_perf_event_mux_ctrls, width: 32
  input :event_bus_in, width: 4
  output :event_bus_out, width: 4
  input :rn_cp_iu6_t0_i0_vld
  input :rn_cp_iu6_t0_i0_itag, width: 6
  input :rn_cp_iu6_t0_i0_ucode, width: 3
  input :rn_cp_iu6_t0_i0_fuse_nop
  input :rn_cp_iu6_t0_i0_rte_lq
  input :rn_cp_iu6_t0_i0_rte_sq
  input :rn_cp_iu6_t0_i0_rte_fx0
  input :rn_cp_iu6_t0_i0_rte_fx1
  input :rn_cp_iu6_t0_i0_rte_axu0
  input :rn_cp_iu6_t0_i0_rte_axu1
  input :rn_cp_iu6_t0_i0_ifar, width: 20
  input :rn_cp_iu6_t0_i0_bta, width: 20
  input :rn_cp_iu6_t0_i0_isram
  input :rn_cp_iu6_t0_i0_instr, width: 32
  input :rn_cp_iu6_t0_i0_valop
  input :rn_cp_iu6_t0_i0_error, width: 3
  input :rn_cp_iu6_t0_i0_br_pred
  input :rn_cp_iu6_t0_i0_bh_update
  input :rn_cp_iu6_t0_i0_bh0_hist, width: 2
  input :rn_cp_iu6_t0_i0_bh1_hist, width: 2
  input :rn_cp_iu6_t0_i0_bh2_hist, width: 2
  input :rn_cp_iu6_t0_i0_gshare, width: 10
  input :rn_cp_iu6_t0_i0_ls_ptr, width: 3
  input :rn_cp_iu6_t0_i0_match
  input :rn_cp_iu6_t0_i0_type_fp
  input :rn_cp_iu6_t0_i0_type_ap
  input :rn_cp_iu6_t0_i0_type_spv
  input :rn_cp_iu6_t0_i0_type_st
  input :rn_cp_iu6_t0_i0_async_block
  input :rn_cp_iu6_t0_i0_np1_flush
  input :rn_cp_iu6_t0_i0_t1_v
  input :rn_cp_iu6_t0_i0_t1_t, width: 3
  input :rn_cp_iu6_t0_i0_t1_p, width: 6
  input :rn_cp_iu6_t0_i0_t1_a, width: 6
  input :rn_cp_iu6_t0_i0_t2_v
  input :rn_cp_iu6_t0_i0_t2_t, width: 3
  input :rn_cp_iu6_t0_i0_t2_p, width: 6
  input :rn_cp_iu6_t0_i0_t2_a, width: 6
  input :rn_cp_iu6_t0_i0_t3_v
  input :rn_cp_iu6_t0_i0_t3_t, width: 3
  input :rn_cp_iu6_t0_i0_t3_p, width: 6
  input :rn_cp_iu6_t0_i0_t3_a, width: 6
  input :rn_cp_iu6_t0_i0_btb_entry
  input :rn_cp_iu6_t0_i0_btb_hist, width: 2
  input :rn_cp_iu6_t0_i0_bta_val
  input :rn_cp_iu6_t0_i1_vld
  input :rn_cp_iu6_t0_i1_itag, width: 6
  input :rn_cp_iu6_t0_i1_ucode, width: 3
  input :rn_cp_iu6_t0_i1_fuse_nop
  input :rn_cp_iu6_t0_i1_rte_lq
  input :rn_cp_iu6_t0_i1_rte_sq
  input :rn_cp_iu6_t0_i1_rte_fx0
  input :rn_cp_iu6_t0_i1_rte_fx1
  input :rn_cp_iu6_t0_i1_rte_axu0
  input :rn_cp_iu6_t0_i1_rte_axu1
  input :rn_cp_iu6_t0_i1_ifar, width: 20
  input :rn_cp_iu6_t0_i1_bta, width: 20
  input :rn_cp_iu6_t0_i1_isram
  input :rn_cp_iu6_t0_i1_instr, width: 32
  input :rn_cp_iu6_t0_i1_valop
  input :rn_cp_iu6_t0_i1_error, width: 3
  input :rn_cp_iu6_t0_i1_br_pred
  input :rn_cp_iu6_t0_i1_bh_update
  input :rn_cp_iu6_t0_i1_bh0_hist, width: 2
  input :rn_cp_iu6_t0_i1_bh1_hist, width: 2
  input :rn_cp_iu6_t0_i1_bh2_hist, width: 2
  input :rn_cp_iu6_t0_i1_gshare, width: 10
  input :rn_cp_iu6_t0_i1_ls_ptr, width: 3
  input :rn_cp_iu6_t0_i1_match
  input :rn_cp_iu6_t0_i1_type_fp
  input :rn_cp_iu6_t0_i1_type_ap
  input :rn_cp_iu6_t0_i1_type_spv
  input :rn_cp_iu6_t0_i1_type_st
  input :rn_cp_iu6_t0_i1_async_block
  input :rn_cp_iu6_t0_i1_np1_flush
  input :rn_cp_iu6_t0_i1_t1_v
  input :rn_cp_iu6_t0_i1_t1_t, width: 3
  input :rn_cp_iu6_t0_i1_t1_p, width: 6
  input :rn_cp_iu6_t0_i1_t1_a, width: 6
  input :rn_cp_iu6_t0_i1_t2_v
  input :rn_cp_iu6_t0_i1_t2_t, width: 3
  input :rn_cp_iu6_t0_i1_t2_p, width: 6
  input :rn_cp_iu6_t0_i1_t2_a, width: 6
  input :rn_cp_iu6_t0_i1_t3_v
  input :rn_cp_iu6_t0_i1_t3_t, width: 3
  input :rn_cp_iu6_t0_i1_t3_p, width: 6
  input :rn_cp_iu6_t0_i1_t3_a, width: 6
  input :rn_cp_iu6_t0_i1_btb_entry
  input :rn_cp_iu6_t0_i1_btb_hist, width: 2
  input :rn_cp_iu6_t0_i1_bta_val
  output :cp_rn_empty
  output :cp_async_block
  output :cp_rn_t0_i0_v
  output :cp_rn_t0_i0_axu_exception_val
  output :cp_rn_t0_i0_axu_exception, width: 4
  output :cp_rn_t0_i0_t1_v
  output :cp_rn_t0_i0_t1_t, width: 3
  output :cp_rn_t0_i0_t1_p, width: 6
  output :cp_rn_t0_i0_t1_a, width: 6
  output :cp_rn_t0_i0_t2_v
  output :cp_rn_t0_i0_t2_t, width: 3
  output :cp_rn_t0_i0_t2_p, width: 6
  output :cp_rn_t0_i0_t2_a, width: 6
  output :cp_rn_t0_i0_t3_v
  output :cp_rn_t0_i0_t3_t, width: 3
  output :cp_rn_t0_i0_t3_p, width: 6
  output :cp_rn_t0_i0_t3_a, width: 6
  output :cp_rn_t0_i1_v
  output :cp_rn_t0_i1_axu_exception_val
  output :cp_rn_t0_i1_axu_exception, width: 4
  output :cp_rn_t0_i1_t1_v
  output :cp_rn_t0_i1_t1_t, width: 3
  output :cp_rn_t0_i1_t1_p, width: 6
  output :cp_rn_t0_i1_t1_a, width: 6
  output :cp_rn_t0_i1_t2_v
  output :cp_rn_t0_i1_t2_t, width: 3
  output :cp_rn_t0_i1_t2_p, width: 6
  output :cp_rn_t0_i1_t2_a, width: 6
  output :cp_rn_t0_i1_t3_v
  output :cp_rn_t0_i1_t3_t, width: 3
  output :cp_rn_t0_i1_t3_p, width: 6
  output :cp_rn_t0_i1_t3_a, width: 6
  output :cp_bp_t0_val
  output :cp_bp_t0_ifar, width: 20
  output :cp_bp_t0_bh0_hist, width: 2
  output :cp_bp_t0_bh1_hist, width: 2
  output :cp_bp_t0_bh2_hist, width: 2
  output :cp_bp_t0_br_pred
  output :cp_bp_t0_br_taken
  output :cp_bp_t0_bh_update
  output :cp_bp_t0_bcctr
  output :cp_bp_t0_bclr
  output :cp_bp_t0_getnia
  output :cp_bp_t0_group
  output :cp_bp_t0_lk
  output :cp_bp_t0_bh, width: 2
  output :cp_bp_t0_gshare, width: 10
  output :cp_bp_t0_ls_ptr, width: 3
  output :cp_bp_t0_ctr, width: 20
  output :cp_bp_t0_btb_entry
  output :cp_bp_t0_btb_hist, width: 2
  output :cp_dis_ivax
  input :lq0_iu_execute_vld
  input :lq0_iu_itag, width: 7
  input :lq0_iu_n_flush
  input :lq0_iu_np1_flush
  input :lq0_iu_dacr_type
  input :lq0_iu_dacrw, width: 4
  input :lq0_iu_instr, width: 32
  input :lq0_iu_eff_addr, width: 64
  input :lq0_iu_exception_val
  input :lq0_iu_exception, width: 6
  input :lq0_iu_flush2ucode
  input :lq0_iu_flush2ucode_type
  input :lq0_iu_recirc_val
  input :lq0_iu_dear_val
  input :lq1_iu_execute_vld
  input :lq1_iu_itag, width: 7
  input :lq1_iu_n_flush
  input :lq1_iu_np1_flush
  input :lq1_iu_exception_val
  input :lq1_iu_exception, width: 6
  input :lq1_iu_dacr_type
  input :lq1_iu_dacrw, width: 4
  input :lq1_iu_perf_events, width: 4
  output :iu_lq_i0_completed
  output :iu_lq_i1_completed
  output :iu_lq_t0_i0_completed_itag, width: 7
  output :iu_lq_t0_i1_completed_itag, width: 7
  output :iu_lq_recirc_val
  input :br_iu_execute_vld
  input :br_iu_itag, width: 7
  input :br_iu_redirect
  input :br_iu_bta, width: 62
  input :br_iu_taken
  input :br_iu_perf_events, width: 4
  input :xu_iu_execute_vld
  input :xu_iu_itag, width: 7
  input :xu_iu_n_flush
  input :xu_iu_np1_flush
  input :xu_iu_flush2ucode
  input :xu_iu_exception_val
  input :xu_iu_exception, width: 5
  input :xu_iu_mtiar
  input :xu_iu_bta, width: 62
  input :xu_iu_perf_events, width: 4
  input :xu1_iu_execute_vld
  input :xu1_iu_itag, width: 7
  input :axu0_iu_execute_vld
  input :axu0_iu_itag, width: 7
  input :axu0_iu_n_flush
  input :axu0_iu_np1_flush
  input :axu0_iu_n_np1_flush
  input :axu0_iu_flush2ucode
  input :axu0_iu_flush2ucode_type
  input :axu0_iu_exception_val
  input :axu0_iu_exception, width: 4
  input :axu0_iu_perf_events, width: 4
  input :axu1_iu_execute_vld
  input :axu1_iu_itag, width: 7
  input :axu1_iu_n_flush
  input :axu1_iu_np1_flush
  input :axu1_iu_flush2ucode
  input :axu1_iu_flush2ucode_type
  input :axu1_iu_exception_val
  input :axu1_iu_exception, width: 4
  input :axu1_iu_perf_events, width: 4
  input :an_ac_uncond_dbg_event
  input :xu_iu_external_mchk
  input :xu_iu_ext_interrupt
  input :xu_iu_dec_interrupt
  input :xu_iu_udec_interrupt
  input :xu_iu_perf_interrupt
  input :xu_iu_fit_interrupt
  input :xu_iu_crit_interrupt
  input :xu_iu_wdog_interrupt
  input :xu_iu_gwdog_interrupt
  input :xu_iu_gfit_interrupt
  input :xu_iu_gdec_interrupt
  input :xu_iu_dbell_interrupt
  input :xu_iu_cdbell_interrupt
  input :xu_iu_gdbell_interrupt
  input :xu_iu_gcdbell_interrupt
  input :xu_iu_gmcdbell_interrupt
  input :xu_iu_dbsr_ide
  input :xu_iu_t0_rest_ifar, width: 62
  input :axu0_iu_async_fex
  output :cp_is_isync
  output :cp_is_csync
  output :iu_flush
  output :cp_flush_into_uc
  output :cp_uc_t0_flush_ifar, width: 19
  output :cp_uc_np1_flush
  output :cp_flush
  output :cp_t0_next_itag, width: 7
  output :cp_t0_flush_itag, width: 7
  output :cp_t0_flush_ifar, width: 62
  output :cp_iu0_flush_2ucode
  output :cp_iu0_flush_2ucode_type
  output :cp_iu0_flush_nonspec
  input :pc_iu_init_reset
  output :cp_rn_uc_credit_free
  output :iu_xu_rfi
  output :iu_xu_rfgi
  output :iu_xu_rfci
  output :iu_xu_rfmci
  output :iu_xu_int
  output :iu_xu_gint
  output :iu_xu_cint
  output :iu_xu_mcint
  output :iu_xu_dear_update
  output :iu_spr_eheir_update
  output :iu_xu_t0_nia, width: 62
  output :iu_xu_t0_esr, width: 17
  output :iu_xu_t0_mcsr, width: 15
  output :iu_xu_t0_dbsr, width: 19
  output :iu_xu_t0_dear, width: 64
  output :iu_spr_t0_eheir, width: 32
  input :xu_iu_t0_dbcr0_dac1, width: 2
  input :xu_iu_t0_dbcr0_dac2, width: 2
  input :xu_iu_t0_dbcr0_dac3, width: 2
  input :xu_iu_t0_dbcr0_dac4, width: 2
  output :iu_xu_dbsr_update
  output :iu_xu_dbsr_ude
  output :iu_xu_dbsr_ide
  output :iu_xu_esr_update
  output :iu_xu_act
  output :iu_xu_dbell_taken
  output :iu_xu_cdbell_taken
  output :iu_xu_gdbell_taken
  output :iu_xu_gcdbell_taken
  output :iu_xu_gmcdbell_taken
  output :iu_xu_instr_cpl
  input :xu_iu_np1_async_flush
  output :iu_xu_async_complete
  input :dp_cp_hold_req
  output :iu_mm_hold_ack
  input :dp_cp_bus_snoop_hold_req
  output :iu_mm_bus_snoop_hold_ack
  input :xu_iu_msr_de
  input :xu_iu_msr_pr
  input :xu_iu_msr_cm
  input :xu_iu_msr_gs
  input :xu_iu_msr_me
  input :xu_iu_dbcr0_edm
  input :xu_iu_dbcr0_idm
  input :xu_iu_dbcr0_icmp
  input :xu_iu_dbcr0_brt
  input :xu_iu_dbcr0_irpt
  input :xu_iu_dbcr0_trap
  input :xu_iu_iac1_en
  input :xu_iu_iac2_en
  input :xu_iu_iac3_en
  input :xu_iu_iac4_en
  input :xu_iu_dbcr0_ret
  input :xu_iu_dbcr1_iac12m
  input :xu_iu_dbcr1_iac34m
  input :lq_iu_spr_dbcr3_ivc
  input :xu_iu_epcr_extgs
  input :xu_iu_epcr_dtlbgs
  input :xu_iu_epcr_itlbgs
  input :xu_iu_epcr_dsigs
  input :xu_iu_epcr_isigs
  input :xu_iu_epcr_duvd
  input :xu_iu_epcr_icm
  input :xu_iu_epcr_gicm
  input :xu_iu_spr_ccr2_en_dcr
  input :xu_iu_spr_ccr2_ucode_dis
  input :xu_iu_hid_mmu_mode
  input :xu_iu_xucr4_mmu_mchk
  output :iu_xu_quiesce
  output :iu_pc_quiesce
  input :mm_iu_ierat_rel_val
  input :mm_iu_ierat_pt_fault
  input :mm_iu_ierat_lrat_miss
  input :mm_iu_ierat_tlb_inelig
  input :mm_iu_tlb_multihit_err
  input :mm_iu_tlb_par_err
  input :mm_iu_lru_par_err
  input :mm_iu_tlb_miss
  input :mm_iu_reload_hit
  input :mm_iu_ierat_mmucr1, width: 2
  input :ic_cp_nonspec_hit
  output :cp_mm_except_taken_t0, width: 6
  input :xu_iu_single_instr_mode
  input :spr_single_issue
  input :spr_ivpr, width: 52
  input :spr_givpr, width: 52
  input :spr_iac1, width: 62
  input :spr_iac2, width: 62
  input :spr_iac3, width: 62
  input :spr_iac4, width: 62
  output :iu_rf_t0_xer_p, width: 4
  input :pc_iu_ram_active
  input :pc_iu_ram_flush_thread
  input :xu_iu_msrovride_enab
  output :iu_pc_ram_done
  output :iu_pc_ram_interrupt
  output :iu_pc_ram_unsupported
  input :pc_iu_stop
  input :pc_iu_step
  input :pc_iu_t0_dbg_action, width: 3
  output :iu_pc_step_done
  output :iu_pc_stop_dbg_event
  output :iu_pc_err_debug_event
  output :iu_pc_attention_instr
  output :iu_pc_err_mchk_disabled
  output :ac_an_debug_trigger
  output :iu_xu_stop
  input :pc_iu_trace_bus_enable
  input :pc_iu_debug_mux_ctrls, width: 11
  input :debug_bus_in, width: 32
  output :debug_bus_out, width: 32
  input :coretrace_ctrls_in, width: 4
  output :coretrace_ctrls_out, width: 4
  input :vdd
  input :gnd

  wire :cp_is_isync_int
  wire :cp_is_csync_int
  wire :iu_pc_ram_done_int
  wire :iu_pc_ram_interrupt_int
  wire :iu_pc_ram_unsupported_int
  wire :iu_pc_stop_dbg_event_int
  wire :unit_dbg_data0, width: 32
  wire :unit_dbg_data1, width: 32
  wire :unit_dbg_data2, width: 32
  wire :unit_dbg_data3, width: 32
  wire :unit_dbg_data4, width: 32
  wire :unit_dbg_data5, width: 32
  wire :unit_dbg_data6, width: 32
  wire :unit_dbg_data7, width: 32
  wire :unit_dbg_data8, width: 32
  wire :unit_dbg_data9, width: 32
  wire :unit_dbg_data10, width: 32
  wire :unit_dbg_data11, width: 32
  wire :unit_dbg_data12, width: 32
  wire :unit_dbg_data13, width: 32
  wire :unit_dbg_data14, width: 32
  wire :unit_dbg_data15, width: 32
  wire :clkoff_b
  wire :act_dis
  wire :d_mode
  wire :delay_lclkr
  wire :mpw1_b
  wire :mpw2_b
  wire :iuq_cpl0_scan_in
  wire :iuq_cpl0_scan_out
  wire :iuq_cpl0_spr_cp_perf_event_mux_ctrls, width: 16
  wire :iuq_cpl0_event_bus_out, width: 4
  wire :iuq_cpl0_cp_rn_empty
  wire :iuq_cpl0_cp_async_block
  wire :iuq_cpl0_cp_dis_ivax
  wire :iuq_cpl0_iu_lq_i0_completed
  wire :iuq_cpl0_iu_lq_i1_completed
  wire :iuq_cpl0_iu_lq_recirc_val
  wire :iuq_cpl0_cp_is_isync
  wire :iuq_cpl0_cp_is_csync
  wire :iuq_cpl0_iu_flush
  wire :iuq_cpl0_cp_flush_into_uc
  wire :iuq_cpl0_cp_uc_np1_flush
  wire :iuq_cpl0_cp_flush
  wire :iuq_cpl0_cp_iu0_flush_2ucode
  wire :iuq_cpl0_cp_iu0_flush_2ucode_type
  wire :iuq_cpl0_cp_iu0_flush_nonspec
  wire :iuq_cpl0_cp_rn_uc_credit_free
  wire :iuq_cpl0_iu_xu_rfi
  wire :iuq_cpl0_iu_xu_rfgi
  wire :iuq_cpl0_iu_xu_rfci
  wire :iuq_cpl0_iu_xu_rfmci
  wire :iuq_cpl0_iu_xu_int
  wire :iuq_cpl0_iu_xu_gint
  wire :iuq_cpl0_iu_xu_cint
  wire :iuq_cpl0_iu_xu_mcint
  wire :iuq_cpl0_iu_xu_dear_update
  wire :iuq_cpl0_iu_xu_dbsr_update
  wire :iuq_cpl0_iu_xu_dbsr_ude
  wire :iuq_cpl0_iu_xu_dbsr_ide
  wire :iuq_cpl0_iu_xu_esr_update
  wire :iuq_cpl0_iu_xu_act
  wire :iuq_cpl0_iu_xu_dbell_taken
  wire :iuq_cpl0_iu_xu_cdbell_taken
  wire :iuq_cpl0_iu_xu_gdbell_taken
  wire :iuq_cpl0_iu_xu_gcdbell_taken
  wire :iuq_cpl0_iu_xu_gmcdbell_taken
  wire :iuq_cpl0_iu_xu_instr_cpl
  wire :iuq_cpl0_iu_xu_async_complete
  wire :iuq_cpl0_iu_mm_hold_ack
  wire :iuq_cpl0_iu_mm_bus_snoop_hold_ack
  wire :iuq_cpl0_iu_spr_eheir_update
  wire :iuq_cpl0_iu_xu_quiesce
  wire :iuq_cpl0_iu_pc_quiesce
  wire :iuq_cpl0_iu_pc_ram_done
  wire :iuq_cpl0_iu_pc_ram_interrupt
  wire :iuq_cpl0_iu_pc_ram_unsupported
  wire :iuq_cpl0_iu_pc_step_done
  wire :iuq_cpl0_iu_pc_stop_dbg_event
  wire :iuq_cpl0_iu_pc_err_debug_event
  wire :iuq_cpl0_iu_pc_attention_instr
  wire :iuq_cpl0_iu_pc_err_mchk_disabled
  wire :iuq_cpl0_ac_an_debug_trigger
  wire :iuq_cpl0_iu_xu_stop
  wire :iuq_cpl_dbg_func_scan_in
  wire :iuq_cpl_dbg_func_scan_out

  instance :iuq_cpl0, IuqCpl
  port [:iuq_cpl0, :completion0] => :completion0
  port [:iuq_cpl0, :completion1] => :completion1
  port :clk => [:iuq_cpl0, :clk]
  port :rst => [:iuq_cpl0, :rst]
  port :tc_ac_ccflush_dc => [:iuq_cpl0, :tc_ac_ccflush_dc]
  port :clkoff_dc_b => [:iuq_cpl0, :clkoff_dc_b]
  port :d_mode_dc => [:iuq_cpl0, :d_mode_dc]
  port :delay_lclkr_dc => [:iuq_cpl0, :delay_lclkr_dc]
  port :mpw1_dc_b => [:iuq_cpl0, :mpw1_dc_b]
  port :mpw2_dc_b => [:iuq_cpl0, :mpw2_dc_b]
  port :pc_iu_func_sl_thold_2 => [:iuq_cpl0, :func_sl_thold_2]
  port :pc_iu_func_slp_sl_thold_2 => [:iuq_cpl0, :func_slp_sl_thold_2]
  port :pc_iu_sg_2 => [:iuq_cpl0, :sg_2]
  port :iuq_cpl0_scan_in => [:iuq_cpl0, :scan_in]
  port [:iuq_cpl0, :scan_out] => :iuq_cpl0_scan_out
  port :pc_iu_event_bus_enable => [:iuq_cpl0, :pc_iu_event_bus_enable]
  port :pc_iu_event_count_mode => [:iuq_cpl0, :pc_iu_event_count_mode]
  port :iuq_cpl0_spr_cp_perf_event_mux_ctrls => [:iuq_cpl0, :spr_cp_perf_event_mux_ctrls]
  port :event_bus_in => [:iuq_cpl0, :event_bus_in]
  port [:iuq_cpl0, :event_bus_out] => :iuq_cpl0_event_bus_out
  port :rn_cp_iu6_t0_i0_vld => [:iuq_cpl0, :rn_cp_iu6_i0_vld]
  port :rn_cp_iu6_t0_i0_itag => [:iuq_cpl0, :rn_cp_iu6_i0_itag]
  port :rn_cp_iu6_t0_i0_ucode => [:iuq_cpl0, :rn_cp_iu6_i0_ucode]
  port :rn_cp_iu6_t0_i0_fuse_nop => [:iuq_cpl0, :rn_cp_iu6_i0_fuse_nop]
  port :rn_cp_iu6_t0_i0_rte_lq => [:iuq_cpl0, :rn_cp_iu6_i0_rte_lq]
  port :rn_cp_iu6_t0_i0_rte_sq => [:iuq_cpl0, :rn_cp_iu6_i0_rte_sq]
  port :rn_cp_iu6_t0_i0_rte_fx0 => [:iuq_cpl0, :rn_cp_iu6_i0_rte_fx0]
  port :rn_cp_iu6_t0_i0_rte_fx1 => [:iuq_cpl0, :rn_cp_iu6_i0_rte_fx1]
  port :rn_cp_iu6_t0_i0_rte_axu0 => [:iuq_cpl0, :rn_cp_iu6_i0_rte_axu0]
  port :rn_cp_iu6_t0_i0_rte_axu1 => [:iuq_cpl0, :rn_cp_iu6_i0_rte_axu1]
  port :rn_cp_iu6_t0_i0_ifar => [:iuq_cpl0, :rn_cp_iu6_i0_ifar]
  port :rn_cp_iu6_t0_i0_bta => [:iuq_cpl0, :rn_cp_iu6_i0_bta]
  port :rn_cp_iu6_t0_i0_isram => [:iuq_cpl0, :rn_cp_iu6_i0_isram]
  port :rn_cp_iu6_t0_i0_instr => [:iuq_cpl0, :rn_cp_iu6_i0_instr]
  port :rn_cp_iu6_t0_i0_valop => [:iuq_cpl0, :rn_cp_iu6_i0_valop]
  port :rn_cp_iu6_t0_i0_error => [:iuq_cpl0, :rn_cp_iu6_i0_error]
  port :rn_cp_iu6_t0_i0_br_pred => [:iuq_cpl0, :rn_cp_iu6_i0_br_pred]
  port :rn_cp_iu6_t0_i0_bh_update => [:iuq_cpl0, :rn_cp_iu6_i0_bh_update]
  port :rn_cp_iu6_t0_i0_bh0_hist => [:iuq_cpl0, :rn_cp_iu6_i0_bh0_hist]
  port :rn_cp_iu6_t0_i0_bh1_hist => [:iuq_cpl0, :rn_cp_iu6_i0_bh1_hist]
  port :rn_cp_iu6_t0_i0_bh2_hist => [:iuq_cpl0, :rn_cp_iu6_i0_bh2_hist]
  port :rn_cp_iu6_t0_i0_gshare => [:iuq_cpl0, :rn_cp_iu6_i0_gshare]
  port :rn_cp_iu6_t0_i0_ls_ptr => [:iuq_cpl0, :rn_cp_iu6_i0_ls_ptr]
  port :rn_cp_iu6_t0_i0_match => [:iuq_cpl0, :rn_cp_iu6_i0_match]
  port :rn_cp_iu6_t0_i0_type_fp => [:iuq_cpl0, :rn_cp_iu6_i0_type_fp]
  port :rn_cp_iu6_t0_i0_type_ap => [:iuq_cpl0, :rn_cp_iu6_i0_type_ap]
  port :rn_cp_iu6_t0_i0_type_spv => [:iuq_cpl0, :rn_cp_iu6_i0_type_spv]
  port :rn_cp_iu6_t0_i0_type_st => [:iuq_cpl0, :rn_cp_iu6_i0_type_st]
  port :rn_cp_iu6_t0_i0_async_block => [:iuq_cpl0, :rn_cp_iu6_i0_async_block]
  port :rn_cp_iu6_t0_i0_np1_flush => [:iuq_cpl0, :rn_cp_iu6_i0_np1_flush]
  port :rn_cp_iu6_t0_i0_t1_v => [:iuq_cpl0, :rn_cp_iu6_i0_t1_v]
  port :rn_cp_iu6_t0_i0_t1_t => [:iuq_cpl0, :rn_cp_iu6_i0_t1_t]
  port :rn_cp_iu6_t0_i0_t1_p => [:iuq_cpl0, :rn_cp_iu6_i0_t1_p]
  port :rn_cp_iu6_t0_i0_t1_a => [:iuq_cpl0, :rn_cp_iu6_i0_t1_a]
  port :rn_cp_iu6_t0_i0_t2_v => [:iuq_cpl0, :rn_cp_iu6_i0_t2_v]
  port :rn_cp_iu6_t0_i0_t2_t => [:iuq_cpl0, :rn_cp_iu6_i0_t2_t]
  port :rn_cp_iu6_t0_i0_t2_p => [:iuq_cpl0, :rn_cp_iu6_i0_t2_p]
  port :rn_cp_iu6_t0_i0_t2_a => [:iuq_cpl0, :rn_cp_iu6_i0_t2_a]
  port :rn_cp_iu6_t0_i0_t3_v => [:iuq_cpl0, :rn_cp_iu6_i0_t3_v]
  port :rn_cp_iu6_t0_i0_t3_t => [:iuq_cpl0, :rn_cp_iu6_i0_t3_t]
  port :rn_cp_iu6_t0_i0_t3_p => [:iuq_cpl0, :rn_cp_iu6_i0_t3_p]
  port :rn_cp_iu6_t0_i0_t3_a => [:iuq_cpl0, :rn_cp_iu6_i0_t3_a]
  port :rn_cp_iu6_t0_i0_btb_entry => [:iuq_cpl0, :rn_cp_iu6_i0_btb_entry]
  port :rn_cp_iu6_t0_i0_btb_hist => [:iuq_cpl0, :rn_cp_iu6_i0_btb_hist]
  port :rn_cp_iu6_t0_i0_bta_val => [:iuq_cpl0, :rn_cp_iu6_i0_bta_val]
  port :rn_cp_iu6_t0_i1_vld => [:iuq_cpl0, :rn_cp_iu6_i1_vld]
  port :rn_cp_iu6_t0_i1_itag => [:iuq_cpl0, :rn_cp_iu6_i1_itag]
  port :rn_cp_iu6_t0_i1_ucode => [:iuq_cpl0, :rn_cp_iu6_i1_ucode]
  port :rn_cp_iu6_t0_i1_fuse_nop => [:iuq_cpl0, :rn_cp_iu6_i1_fuse_nop]
  port :rn_cp_iu6_t0_i1_rte_lq => [:iuq_cpl0, :rn_cp_iu6_i1_rte_lq]
  port :rn_cp_iu6_t0_i1_rte_sq => [:iuq_cpl0, :rn_cp_iu6_i1_rte_sq]
  port :rn_cp_iu6_t0_i1_rte_fx0 => [:iuq_cpl0, :rn_cp_iu6_i1_rte_fx0]
  port :rn_cp_iu6_t0_i1_rte_fx1 => [:iuq_cpl0, :rn_cp_iu6_i1_rte_fx1]
  port :rn_cp_iu6_t0_i1_rte_axu0 => [:iuq_cpl0, :rn_cp_iu6_i1_rte_axu0]
  port :rn_cp_iu6_t0_i1_rte_axu1 => [:iuq_cpl0, :rn_cp_iu6_i1_rte_axu1]
  port :rn_cp_iu6_t0_i1_ifar => [:iuq_cpl0, :rn_cp_iu6_i1_ifar]
  port :rn_cp_iu6_t0_i1_bta => [:iuq_cpl0, :rn_cp_iu6_i1_bta]
  port :rn_cp_iu6_t0_i1_isram => [:iuq_cpl0, :rn_cp_iu6_i1_isram]
  port :rn_cp_iu6_t0_i1_instr => [:iuq_cpl0, :rn_cp_iu6_i1_instr]
  port :rn_cp_iu6_t0_i1_valop => [:iuq_cpl0, :rn_cp_iu6_i1_valop]
  port :rn_cp_iu6_t0_i1_error => [:iuq_cpl0, :rn_cp_iu6_i1_error]
  port :rn_cp_iu6_t0_i1_br_pred => [:iuq_cpl0, :rn_cp_iu6_i1_br_pred]
  port :rn_cp_iu6_t0_i1_bh_update => [:iuq_cpl0, :rn_cp_iu6_i1_bh_update]
  port :rn_cp_iu6_t0_i1_bh0_hist => [:iuq_cpl0, :rn_cp_iu6_i1_bh0_hist]
  port :rn_cp_iu6_t0_i1_bh1_hist => [:iuq_cpl0, :rn_cp_iu6_i1_bh1_hist]
  port :rn_cp_iu6_t0_i1_bh2_hist => [:iuq_cpl0, :rn_cp_iu6_i1_bh2_hist]
  port :rn_cp_iu6_t0_i1_gshare => [:iuq_cpl0, :rn_cp_iu6_i1_gshare]
  port :rn_cp_iu6_t0_i1_ls_ptr => [:iuq_cpl0, :rn_cp_iu6_i1_ls_ptr]
  port :rn_cp_iu6_t0_i1_match => [:iuq_cpl0, :rn_cp_iu6_i1_match]
  port :rn_cp_iu6_t0_i1_type_fp => [:iuq_cpl0, :rn_cp_iu6_i1_type_fp]
  port :rn_cp_iu6_t0_i1_type_ap => [:iuq_cpl0, :rn_cp_iu6_i1_type_ap]
  port :rn_cp_iu6_t0_i1_type_spv => [:iuq_cpl0, :rn_cp_iu6_i1_type_spv]
  port :rn_cp_iu6_t0_i1_type_st => [:iuq_cpl0, :rn_cp_iu6_i1_type_st]
  port :rn_cp_iu6_t0_i1_async_block => [:iuq_cpl0, :rn_cp_iu6_i1_async_block]
  port :rn_cp_iu6_t0_i1_np1_flush => [:iuq_cpl0, :rn_cp_iu6_i1_np1_flush]
  port :rn_cp_iu6_t0_i1_t1_v => [:iuq_cpl0, :rn_cp_iu6_i1_t1_v]
  port :rn_cp_iu6_t0_i1_t1_t => [:iuq_cpl0, :rn_cp_iu6_i1_t1_t]
  port :rn_cp_iu6_t0_i1_t1_p => [:iuq_cpl0, :rn_cp_iu6_i1_t1_p]
  port :rn_cp_iu6_t0_i1_t1_a => [:iuq_cpl0, :rn_cp_iu6_i1_t1_a]
  port :rn_cp_iu6_t0_i1_t2_v => [:iuq_cpl0, :rn_cp_iu6_i1_t2_v]
  port :rn_cp_iu6_t0_i1_t2_t => [:iuq_cpl0, :rn_cp_iu6_i1_t2_t]
  port :rn_cp_iu6_t0_i1_t2_p => [:iuq_cpl0, :rn_cp_iu6_i1_t2_p]
  port :rn_cp_iu6_t0_i1_t2_a => [:iuq_cpl0, :rn_cp_iu6_i1_t2_a]
  port :rn_cp_iu6_t0_i1_t3_v => [:iuq_cpl0, :rn_cp_iu6_i1_t3_v]
  port :rn_cp_iu6_t0_i1_t3_t => [:iuq_cpl0, :rn_cp_iu6_i1_t3_t]
  port :rn_cp_iu6_t0_i1_t3_p => [:iuq_cpl0, :rn_cp_iu6_i1_t3_p]
  port :rn_cp_iu6_t0_i1_t3_a => [:iuq_cpl0, :rn_cp_iu6_i1_t3_a]
  port :rn_cp_iu6_t0_i1_btb_entry => [:iuq_cpl0, :rn_cp_iu6_i1_btb_entry]
  port :rn_cp_iu6_t0_i1_btb_hist => [:iuq_cpl0, :rn_cp_iu6_i1_btb_hist]
  port :rn_cp_iu6_t0_i1_bta_val => [:iuq_cpl0, :rn_cp_iu6_i1_bta_val]
  port [:iuq_cpl0, :cp_rn_empty] => :iuq_cpl0_cp_rn_empty
  port [:iuq_cpl0, :cp_async_block] => :iuq_cpl0_cp_async_block
  port [:iuq_cpl0, :cp_rn_i0_v] => :cp_rn_t0_i0_v
  port [:iuq_cpl0, :cp_rn_i0_axu_exception_val] => :cp_rn_t0_i0_axu_exception_val
  port [:iuq_cpl0, :cp_rn_i0_axu_exception] => :cp_rn_t0_i0_axu_exception
  port [:iuq_cpl0, :cp_rn_i0_t1_v] => :cp_rn_t0_i0_t1_v
  port [:iuq_cpl0, :cp_rn_i0_t1_t] => :cp_rn_t0_i0_t1_t
  port [:iuq_cpl0, :cp_rn_i0_t1_p] => :cp_rn_t0_i0_t1_p
  port [:iuq_cpl0, :cp_rn_i0_t1_a] => :cp_rn_t0_i0_t1_a
  port [:iuq_cpl0, :cp_rn_i0_t2_v] => :cp_rn_t0_i0_t2_v
  port [:iuq_cpl0, :cp_rn_i0_t2_t] => :cp_rn_t0_i0_t2_t
  port [:iuq_cpl0, :cp_rn_i0_t2_p] => :cp_rn_t0_i0_t2_p
  port [:iuq_cpl0, :cp_rn_i0_t2_a] => :cp_rn_t0_i0_t2_a
  port [:iuq_cpl0, :cp_rn_i0_t3_v] => :cp_rn_t0_i0_t3_v
  port [:iuq_cpl0, :cp_rn_i0_t3_t] => :cp_rn_t0_i0_t3_t
  port [:iuq_cpl0, :cp_rn_i0_t3_p] => :cp_rn_t0_i0_t3_p
  port [:iuq_cpl0, :cp_rn_i0_t3_a] => :cp_rn_t0_i0_t3_a
  port [:iuq_cpl0, :cp_rn_i1_v] => :cp_rn_t0_i1_v
  port [:iuq_cpl0, :cp_rn_i1_axu_exception_val] => :cp_rn_t0_i1_axu_exception_val
  port [:iuq_cpl0, :cp_rn_i1_axu_exception] => :cp_rn_t0_i1_axu_exception
  port [:iuq_cpl0, :cp_rn_i1_t1_v] => :cp_rn_t0_i1_t1_v
  port [:iuq_cpl0, :cp_rn_i1_t1_t] => :cp_rn_t0_i1_t1_t
  port [:iuq_cpl0, :cp_rn_i1_t1_p] => :cp_rn_t0_i1_t1_p
  port [:iuq_cpl0, :cp_rn_i1_t1_a] => :cp_rn_t0_i1_t1_a
  port [:iuq_cpl0, :cp_rn_i1_t2_v] => :cp_rn_t0_i1_t2_v
  port [:iuq_cpl0, :cp_rn_i1_t2_t] => :cp_rn_t0_i1_t2_t
  port [:iuq_cpl0, :cp_rn_i1_t2_p] => :cp_rn_t0_i1_t2_p
  port [:iuq_cpl0, :cp_rn_i1_t2_a] => :cp_rn_t0_i1_t2_a
  port [:iuq_cpl0, :cp_rn_i1_t3_v] => :cp_rn_t0_i1_t3_v
  port [:iuq_cpl0, :cp_rn_i1_t3_t] => :cp_rn_t0_i1_t3_t
  port [:iuq_cpl0, :cp_rn_i1_t3_p] => :cp_rn_t0_i1_t3_p
  port [:iuq_cpl0, :cp_rn_i1_t3_a] => :cp_rn_t0_i1_t3_a
  port [:iuq_cpl0, :cp_bp_val] => :cp_bp_t0_val
  port [:iuq_cpl0, :cp_bp_ifar] => :cp_bp_t0_ifar
  port [:iuq_cpl0, :cp_bp_bh0_hist] => :cp_bp_t0_bh0_hist
  port [:iuq_cpl0, :cp_bp_bh1_hist] => :cp_bp_t0_bh1_hist
  port [:iuq_cpl0, :cp_bp_bh2_hist] => :cp_bp_t0_bh2_hist
  port [:iuq_cpl0, :cp_bp_br_pred] => :cp_bp_t0_br_pred
  port [:iuq_cpl0, :cp_bp_br_taken] => :cp_bp_t0_br_taken
  port [:iuq_cpl0, :cp_bp_bh_update] => :cp_bp_t0_bh_update
  port [:iuq_cpl0, :cp_bp_bcctr] => :cp_bp_t0_bcctr
  port [:iuq_cpl0, :cp_bp_bclr] => :cp_bp_t0_bclr
  port [:iuq_cpl0, :cp_bp_lk] => :cp_bp_t0_lk
  port [:iuq_cpl0, :cp_bp_bh] => :cp_bp_t0_bh
  port [:iuq_cpl0, :cp_bp_gshare] => :cp_bp_t0_gshare
  port [:iuq_cpl0, :cp_bp_ls_ptr] => :cp_bp_t0_ls_ptr
  port [:iuq_cpl0, :cp_bp_ctr] => :cp_bp_t0_ctr
  port [:iuq_cpl0, :cp_bp_btb_entry] => :cp_bp_t0_btb_entry
  port [:iuq_cpl0, :cp_bp_btb_hist] => :cp_bp_t0_btb_hist
  port [:iuq_cpl0, :cp_bp_getnia] => :cp_bp_t0_getnia
  port [:iuq_cpl0, :cp_bp_group] => :cp_bp_t0_group
  port [:iuq_cpl0, :cp_dis_ivax] => :iuq_cpl0_cp_dis_ivax
  port :lq0_iu_execute_vld => [:iuq_cpl0, :lq0_iu_execute_vld]
  port :lq0_iu_itag => [:iuq_cpl0, :lq0_iu_itag]
  port :lq0_iu_n_flush => [:iuq_cpl0, :lq0_iu_n_flush]
  port :lq0_iu_np1_flush => [:iuq_cpl0, :lq0_iu_np1_flush]
  port :lq0_iu_dacr_type => [:iuq_cpl0, :lq0_iu_dacr_type]
  port :lq0_iu_dacrw => [:iuq_cpl0, :lq0_iu_dacrw]
  port :lq0_iu_instr => [:iuq_cpl0, :lq0_iu_instr]
  port :lq0_iu_eff_addr => [:iuq_cpl0, :lq0_iu_eff_addr]
  port :lq0_iu_exception_val => [:iuq_cpl0, :lq0_iu_exception_val]
  port :lq0_iu_exception => [:iuq_cpl0, :lq0_iu_exception]
  port :lq0_iu_flush2ucode => [:iuq_cpl0, :lq0_iu_flush2ucode]
  port :lq0_iu_flush2ucode_type => [:iuq_cpl0, :lq0_iu_flush2ucode_type]
  port :lq0_iu_recirc_val => [:iuq_cpl0, :lq0_iu_recirc_val]
  port :lq0_iu_dear_val => [:iuq_cpl0, :lq0_iu_dear_val]
  port :lq1_iu_execute_vld => [:iuq_cpl0, :lq1_iu_execute_vld]
  port :lq1_iu_itag => [:iuq_cpl0, :lq1_iu_itag]
  port :lq1_iu_n_flush => [:iuq_cpl0, :lq1_iu_n_flush]
  port :lq1_iu_np1_flush => [:iuq_cpl0, :lq1_iu_np1_flush]
  port :lq1_iu_exception_val => [:iuq_cpl0, :lq1_iu_exception_val]
  port :lq1_iu_exception => [:iuq_cpl0, :lq1_iu_exception]
  port :lq1_iu_dacr_type => [:iuq_cpl0, :lq1_iu_dacr_type]
  port :lq1_iu_dacrw => [:iuq_cpl0, :lq1_iu_dacrw]
  port :lq1_iu_perf_events => [:iuq_cpl0, :lq1_iu_perf_events]
  port [:iuq_cpl0, :iu_lq_i0_completed] => :iuq_cpl0_iu_lq_i0_completed
  port [:iuq_cpl0, :iu_lq_i0_completed_itag] => :iu_lq_t0_i0_completed_itag
  port [:iuq_cpl0, :iu_lq_i1_completed] => :iuq_cpl0_iu_lq_i1_completed
  port [:iuq_cpl0, :iu_lq_i1_completed_itag] => :iu_lq_t0_i1_completed_itag
  port [:iuq_cpl0, :iu_lq_recirc_val] => :iuq_cpl0_iu_lq_recirc_val
  port :br_iu_execute_vld => [:iuq_cpl0, :br_iu_execute_vld]
  port :br_iu_itag => [:iuq_cpl0, :br_iu_itag]
  port :br_iu_redirect => [:iuq_cpl0, :br_iu_redirect]
  port :br_iu_bta => [:iuq_cpl0, :br_iu_bta]
  port :br_iu_taken => [:iuq_cpl0, :br_iu_taken]
  port :br_iu_perf_events => [:iuq_cpl0, :br_iu_perf_events]
  port :xu_iu_execute_vld => [:iuq_cpl0, :xu_iu_execute_vld]
  port :xu_iu_itag => [:iuq_cpl0, :xu_iu_itag]
  port :xu_iu_n_flush => [:iuq_cpl0, :xu_iu_n_flush]
  port :xu_iu_np1_flush => [:iuq_cpl0, :xu_iu_np1_flush]
  port :xu_iu_flush2ucode => [:iuq_cpl0, :xu_iu_flush2ucode]
  port :xu_iu_exception_val => [:iuq_cpl0, :xu_iu_exception_val]
  port :xu_iu_exception => [:iuq_cpl0, :xu_iu_exception]
  port :xu_iu_mtiar => [:iuq_cpl0, :xu_iu_mtiar]
  port :xu_iu_bta => [:iuq_cpl0, :xu_iu_bta]
  port :xu_iu_perf_events => [:iuq_cpl0, :xu_iu_perf_events]
  port :xu1_iu_execute_vld => [:iuq_cpl0, :xu1_iu_execute_vld]
  port :xu1_iu_itag => [:iuq_cpl0, :xu1_iu_itag]
  port :axu0_iu_execute_vld => [:iuq_cpl0, :axu0_iu_execute_vld]
  port :axu0_iu_itag => [:iuq_cpl0, :axu0_iu_itag]
  port :axu0_iu_n_flush => [:iuq_cpl0, :axu0_iu_n_flush]
  port :axu0_iu_np1_flush => [:iuq_cpl0, :axu0_iu_np1_flush]
  port :axu0_iu_n_np1_flush => [:iuq_cpl0, :axu0_iu_n_np1_flush]
  port :axu0_iu_flush2ucode => [:iuq_cpl0, :axu0_iu_flush2ucode]
  port :axu0_iu_flush2ucode_type => [:iuq_cpl0, :axu0_iu_flush2ucode_type]
  port :axu0_iu_exception_val => [:iuq_cpl0, :axu0_iu_exception_val]
  port :axu0_iu_exception => [:iuq_cpl0, :axu0_iu_exception]
  port :axu0_iu_perf_events => [:iuq_cpl0, :axu0_iu_perf_events]
  port :axu1_iu_execute_vld => [:iuq_cpl0, :axu1_iu_execute_vld]
  port :axu1_iu_itag => [:iuq_cpl0, :axu1_iu_itag]
  port :axu1_iu_n_flush => [:iuq_cpl0, :axu1_iu_n_flush]
  port :axu1_iu_np1_flush => [:iuq_cpl0, :axu1_iu_np1_flush]
  port :axu1_iu_flush2ucode => [:iuq_cpl0, :axu1_iu_flush2ucode]
  port :axu1_iu_flush2ucode_type => [:iuq_cpl0, :axu1_iu_flush2ucode_type]
  port :axu1_iu_exception_val => [:iuq_cpl0, :axu1_iu_exception_val]
  port :axu1_iu_exception => [:iuq_cpl0, :axu1_iu_exception]
  port :axu1_iu_perf_events => [:iuq_cpl0, :axu1_iu_perf_events]
  port :an_ac_uncond_dbg_event => [:iuq_cpl0, :an_ac_uncond_dbg_event]
  port :xu_iu_external_mchk => [:iuq_cpl0, :xu_iu_external_mchk]
  port :xu_iu_ext_interrupt => [:iuq_cpl0, :xu_iu_ext_interrupt]
  port :xu_iu_dec_interrupt => [:iuq_cpl0, :xu_iu_dec_interrupt]
  port :xu_iu_udec_interrupt => [:iuq_cpl0, :xu_iu_udec_interrupt]
  port :xu_iu_perf_interrupt => [:iuq_cpl0, :xu_iu_perf_interrupt]
  port :xu_iu_fit_interrupt => [:iuq_cpl0, :xu_iu_fit_interrupt]
  port :xu_iu_crit_interrupt => [:iuq_cpl0, :xu_iu_crit_interrupt]
  port :xu_iu_wdog_interrupt => [:iuq_cpl0, :xu_iu_wdog_interrupt]
  port :xu_iu_gwdog_interrupt => [:iuq_cpl0, :xu_iu_gwdog_interrupt]
  port :xu_iu_gfit_interrupt => [:iuq_cpl0, :xu_iu_gfit_interrupt]
  port :xu_iu_gdec_interrupt => [:iuq_cpl0, :xu_iu_gdec_interrupt]
  port :xu_iu_dbell_interrupt => [:iuq_cpl0, :xu_iu_dbell_interrupt]
  port :xu_iu_cdbell_interrupt => [:iuq_cpl0, :xu_iu_cdbell_interrupt]
  port :xu_iu_gdbell_interrupt => [:iuq_cpl0, :xu_iu_gdbell_interrupt]
  port :xu_iu_gcdbell_interrupt => [:iuq_cpl0, :xu_iu_gcdbell_interrupt]
  port :xu_iu_gmcdbell_interrupt => [:iuq_cpl0, :xu_iu_gmcdbell_interrupt]
  port :xu_iu_dbsr_ide => [:iuq_cpl0, :xu_iu_dbsr_ide]
  port :xu_iu_t0_rest_ifar => [:iuq_cpl0, :xu_iu_rest_ifar]
  port :axu0_iu_async_fex => [:iuq_cpl0, :axu0_iu_async_fex]
  port [:iuq_cpl0, :cp_is_isync] => :iuq_cpl0_cp_is_isync
  port [:iuq_cpl0, :cp_is_csync] => :iuq_cpl0_cp_is_csync
  port [:iuq_cpl0, :iu_flush] => :iuq_cpl0_iu_flush
  port [:iuq_cpl0, :cp_flush_into_uc] => :iuq_cpl0_cp_flush_into_uc
  port [:iuq_cpl0, :cp_uc_flush_ifar] => :cp_uc_t0_flush_ifar
  port [:iuq_cpl0, :cp_uc_np1_flush] => :iuq_cpl0_cp_uc_np1_flush
  port [:iuq_cpl0, :cp_flush] => :iuq_cpl0_cp_flush
  port [:iuq_cpl0, :cp_next_itag] => :cp_t0_next_itag
  port [:iuq_cpl0, :cp_flush_itag] => :cp_t0_flush_itag
  port [:iuq_cpl0, :cp_flush_ifar] => :cp_t0_flush_ifar
  port [:iuq_cpl0, :cp_iu0_flush_2ucode] => :iuq_cpl0_cp_iu0_flush_2ucode
  port [:iuq_cpl0, :cp_iu0_flush_2ucode_type] => :iuq_cpl0_cp_iu0_flush_2ucode_type
  port [:iuq_cpl0, :cp_iu0_flush_nonspec] => :iuq_cpl0_cp_iu0_flush_nonspec
  port :pc_iu_init_reset => [:iuq_cpl0, :pc_iu_init_reset]
  port [:iuq_cpl0, :cp_rn_uc_credit_free] => :iuq_cpl0_cp_rn_uc_credit_free
  port [:iuq_cpl0, :iu_xu_rfi] => :iuq_cpl0_iu_xu_rfi
  port [:iuq_cpl0, :iu_xu_rfgi] => :iuq_cpl0_iu_xu_rfgi
  port [:iuq_cpl0, :iu_xu_rfci] => :iuq_cpl0_iu_xu_rfci
  port [:iuq_cpl0, :iu_xu_rfmci] => :iuq_cpl0_iu_xu_rfmci
  port [:iuq_cpl0, :iu_xu_int] => :iuq_cpl0_iu_xu_int
  port [:iuq_cpl0, :iu_xu_gint] => :iuq_cpl0_iu_xu_gint
  port [:iuq_cpl0, :iu_xu_cint] => :iuq_cpl0_iu_xu_cint
  port [:iuq_cpl0, :iu_xu_mcint] => :iuq_cpl0_iu_xu_mcint
  port [:iuq_cpl0, :iu_xu_nia] => :iu_xu_t0_nia
  port [:iuq_cpl0, :iu_xu_esr] => :iu_xu_t0_esr
  port [:iuq_cpl0, :iu_xu_mcsr] => :iu_xu_t0_mcsr
  port [:iuq_cpl0, :iu_xu_dbsr] => :iu_xu_t0_dbsr
  port [:iuq_cpl0, :iu_xu_dear_update] => :iuq_cpl0_iu_xu_dear_update
  port [:iuq_cpl0, :iu_xu_dear] => :iu_xu_t0_dear
  port [:iuq_cpl0, :iu_xu_dbsr_update] => :iuq_cpl0_iu_xu_dbsr_update
  port [:iuq_cpl0, :iu_xu_dbsr_ude] => :iuq_cpl0_iu_xu_dbsr_ude
  port [:iuq_cpl0, :iu_xu_dbsr_ide] => :iuq_cpl0_iu_xu_dbsr_ide
  port [:iuq_cpl0, :iu_xu_esr_update] => :iuq_cpl0_iu_xu_esr_update
  port [:iuq_cpl0, :iu_xu_act] => :iuq_cpl0_iu_xu_act
  port [:iuq_cpl0, :iu_xu_dbell_taken] => :iuq_cpl0_iu_xu_dbell_taken
  port [:iuq_cpl0, :iu_xu_cdbell_taken] => :iuq_cpl0_iu_xu_cdbell_taken
  port [:iuq_cpl0, :iu_xu_gdbell_taken] => :iuq_cpl0_iu_xu_gdbell_taken
  port [:iuq_cpl0, :iu_xu_gcdbell_taken] => :iuq_cpl0_iu_xu_gcdbell_taken
  port [:iuq_cpl0, :iu_xu_gmcdbell_taken] => :iuq_cpl0_iu_xu_gmcdbell_taken
  port [:iuq_cpl0, :iu_xu_instr_cpl] => :iuq_cpl0_iu_xu_instr_cpl
  port :xu_iu_np1_async_flush => [:iuq_cpl0, :xu_iu_np1_async_flush]
  port [:iuq_cpl0, :iu_xu_async_complete] => :iuq_cpl0_iu_xu_async_complete
  port :dp_cp_hold_req => [:iuq_cpl0, :dp_cp_hold_req]
  port [:iuq_cpl0, :iu_mm_hold_ack] => :iuq_cpl0_iu_mm_hold_ack
  port :dp_cp_bus_snoop_hold_req => [:iuq_cpl0, :dp_cp_bus_snoop_hold_req]
  port [:iuq_cpl0, :iu_mm_bus_snoop_hold_ack] => :iuq_cpl0_iu_mm_bus_snoop_hold_ack
  port [:iuq_cpl0, :iu_spr_eheir_update] => :iuq_cpl0_iu_spr_eheir_update
  port [:iuq_cpl0, :iu_spr_eheir] => :iu_spr_t0_eheir
  port :xu_iu_msr_de => [:iuq_cpl0, :xu_iu_msr_de]
  port :xu_iu_msr_pr => [:iuq_cpl0, :xu_iu_msr_pr]
  port :xu_iu_msr_cm => [:iuq_cpl0, :xu_iu_msr_cm]
  port :xu_iu_msr_gs => [:iuq_cpl0, :xu_iu_msr_gs]
  port :xu_iu_msr_me => [:iuq_cpl0, :xu_iu_msr_me]
  port :xu_iu_dbcr0_edm => [:iuq_cpl0, :xu_iu_dbcr0_edm]
  port :xu_iu_dbcr0_idm => [:iuq_cpl0, :xu_iu_dbcr0_idm]
  port :xu_iu_dbcr0_icmp => [:iuq_cpl0, :xu_iu_dbcr0_icmp]
  port :xu_iu_dbcr0_brt => [:iuq_cpl0, :xu_iu_dbcr0_brt]
  port :xu_iu_dbcr0_irpt => [:iuq_cpl0, :xu_iu_dbcr0_irpt]
  port :xu_iu_dbcr0_trap => [:iuq_cpl0, :xu_iu_dbcr0_trap]
  port :xu_iu_iac1_en => [:iuq_cpl0, :xu_iu_iac1_en]
  port :xu_iu_iac2_en => [:iuq_cpl0, :xu_iu_iac2_en]
  port :xu_iu_iac3_en => [:iuq_cpl0, :xu_iu_iac3_en]
  port :xu_iu_iac4_en => [:iuq_cpl0, :xu_iu_iac4_en]
  port :xu_iu_t0_dbcr0_dac1 => [:iuq_cpl0, :xu_iu_dbcr0_dac1]
  port :xu_iu_t0_dbcr0_dac2 => [:iuq_cpl0, :xu_iu_dbcr0_dac2]
  port :xu_iu_t0_dbcr0_dac3 => [:iuq_cpl0, :xu_iu_dbcr0_dac3]
  port :xu_iu_t0_dbcr0_dac4 => [:iuq_cpl0, :xu_iu_dbcr0_dac4]
  port :xu_iu_dbcr0_ret => [:iuq_cpl0, :xu_iu_dbcr0_ret]
  port :xu_iu_dbcr1_iac12m => [:iuq_cpl0, :xu_iu_dbcr1_iac12m]
  port :xu_iu_dbcr1_iac34m => [:iuq_cpl0, :xu_iu_dbcr1_iac34m]
  port :lq_iu_spr_dbcr3_ivc => [:iuq_cpl0, :lq_iu_spr_dbcr3_ivc]
  port :xu_iu_epcr_extgs => [:iuq_cpl0, :xu_iu_epcr_extgs]
  port :xu_iu_epcr_dtlbgs => [:iuq_cpl0, :xu_iu_epcr_dtlbgs]
  port :xu_iu_epcr_itlbgs => [:iuq_cpl0, :xu_iu_epcr_itlbgs]
  port :xu_iu_epcr_dsigs => [:iuq_cpl0, :xu_iu_epcr_dsigs]
  port :xu_iu_epcr_isigs => [:iuq_cpl0, :xu_iu_epcr_isigs]
  port :xu_iu_epcr_duvd => [:iuq_cpl0, :xu_iu_epcr_duvd]
  port :xu_iu_epcr_icm => [:iuq_cpl0, :xu_iu_epcr_icm]
  port :xu_iu_epcr_gicm => [:iuq_cpl0, :xu_iu_epcr_gicm]
  port :xu_iu_spr_ccr2_en_dcr => [:iuq_cpl0, :xu_iu_ccr2_en_dcr]
  port :xu_iu_spr_ccr2_ucode_dis => [:iuq_cpl0, :xu_iu_ccr2_ucode_dis]
  port :xu_iu_hid_mmu_mode => [:iuq_cpl0, :xu_iu_hid_mmu_mode]
  port :xu_iu_xucr4_mmu_mchk => [:iuq_cpl0, :xu_iu_xucr4_mmu_mchk]
  port [:iuq_cpl0, :iu_xu_quiesce] => :iuq_cpl0_iu_xu_quiesce
  port [:iuq_cpl0, :iu_pc_quiesce] => :iuq_cpl0_iu_pc_quiesce
  port :mm_iu_ierat_rel_val => [:iuq_cpl0, :mm_iu_ierat_rel_val]
  port :mm_iu_ierat_pt_fault => [:iuq_cpl0, :mm_iu_ierat_pt_fault]
  port :mm_iu_ierat_lrat_miss => [:iuq_cpl0, :mm_iu_ierat_lrat_miss]
  port :mm_iu_ierat_tlb_inelig => [:iuq_cpl0, :mm_iu_ierat_tlb_inelig]
  port :mm_iu_tlb_multihit_err => [:iuq_cpl0, :mm_iu_tlb_multihit_err]
  port :mm_iu_tlb_par_err => [:iuq_cpl0, :mm_iu_tlb_par_err]
  port :mm_iu_lru_par_err => [:iuq_cpl0, :mm_iu_lru_par_err]
  port :mm_iu_tlb_miss => [:iuq_cpl0, :mm_iu_tlb_miss]
  port :mm_iu_reload_hit => [:iuq_cpl0, :mm_iu_reload_hit]
  port :mm_iu_ierat_mmucr1 => [:iuq_cpl0, :mm_iu_ierat_mmucr1]
  port :ic_cp_nonspec_hit => [:iuq_cpl0, :ic_cp_nonspec_hit]
  port [:iuq_cpl0, :cp_mm_except_taken] => :cp_mm_except_taken_t0
  port :xu_iu_single_instr_mode => [:iuq_cpl0, :xu_iu_single_instr_mode]
  port :spr_single_issue => [:iuq_cpl0, :spr_single_issue]
  port :spr_ivpr => [:iuq_cpl0, :spr_ivpr]
  port :spr_givpr => [:iuq_cpl0, :spr_givpr]
  port :spr_iac1 => [:iuq_cpl0, :spr_iac1]
  port :spr_iac2 => [:iuq_cpl0, :spr_iac2]
  port :spr_iac3 => [:iuq_cpl0, :spr_iac3]
  port :spr_iac4 => [:iuq_cpl0, :spr_iac4]
  port [:iuq_cpl0, :iu_rf_xer_p] => :iu_rf_t0_xer_p
  port :pc_iu_ram_active => [:iuq_cpl0, :pc_iu_ram_active]
  port :pc_iu_ram_flush_thread => [:iuq_cpl0, :pc_iu_ram_flush_thread]
  port :xu_iu_msrovride_enab => [:iuq_cpl0, :xu_iu_msrovride_enab]
  port [:iuq_cpl0, :iu_pc_ram_done] => :iuq_cpl0_iu_pc_ram_done
  port [:iuq_cpl0, :iu_pc_ram_interrupt] => :iuq_cpl0_iu_pc_ram_interrupt
  port [:iuq_cpl0, :iu_pc_ram_unsupported] => :iuq_cpl0_iu_pc_ram_unsupported
  port :pc_iu_stop => [:iuq_cpl0, :pc_iu_stop]
  port :pc_iu_step => [:iuq_cpl0, :pc_iu_step]
  port :pc_iu_t0_dbg_action => [:iuq_cpl0, :pc_iu_dbg_action]
  port [:iuq_cpl0, :iu_pc_step_done] => :iuq_cpl0_iu_pc_step_done
  port [:iuq_cpl0, :iu_pc_stop_dbg_event] => :iuq_cpl0_iu_pc_stop_dbg_event
  port [:iuq_cpl0, :iu_pc_err_debug_event] => :iuq_cpl0_iu_pc_err_debug_event
  port [:iuq_cpl0, :iu_pc_attention_instr] => :iuq_cpl0_iu_pc_attention_instr
  port [:iuq_cpl0, :iu_pc_err_mchk_disabled] => :iuq_cpl0_iu_pc_err_mchk_disabled
  port [:iuq_cpl0, :ac_an_debug_trigger] => :iuq_cpl0_ac_an_debug_trigger
  port [:iuq_cpl0, :iu_xu_stop] => :iuq_cpl0_iu_xu_stop
  port :vdd => [:iuq_cpl0, :vdd]
  port :gnd => [:iuq_cpl0, :gnd]

  instance :iuq_cpl_dbg, IuqDbg
  port :vdd => [:iuq_cpl_dbg, :vdd]
  port :gnd => [:iuq_cpl_dbg, :gnd]
  port :clk => [:iuq_cpl_dbg, :clk]
  port :rst => [:iuq_cpl_dbg, :rst]
  port :pc_iu_func_sl_thold_2 => [:iuq_cpl_dbg, :thold_2]
  port :pc_iu_sg_2 => [:iuq_cpl_dbg, :pc_iu_sg_2]
  port :clkoff_b => [:iuq_cpl_dbg, :clkoff_b]
  port :act_dis => [:iuq_cpl_dbg, :act_dis]
  port :tc_ac_ccflush_dc => [:iuq_cpl_dbg, :tc_ac_ccflush_dc]
  port :d_mode => [:iuq_cpl_dbg, :d_mode]
  port :delay_lclkr => [:iuq_cpl_dbg, :delay_lclkr]
  port :mpw1_b => [:iuq_cpl_dbg, :mpw1_b]
  port :mpw2_b => [:iuq_cpl_dbg, :mpw2_b]
  port :iuq_cpl_dbg_func_scan_in => [:iuq_cpl_dbg, :func_scan_in]
  port [:iuq_cpl_dbg, :func_scan_out] => :iuq_cpl_dbg_func_scan_out
  port :unit_dbg_data0 => [:iuq_cpl_dbg, :unit_dbg_data0]
  port :unit_dbg_data1 => [:iuq_cpl_dbg, :unit_dbg_data1]
  port :unit_dbg_data2 => [:iuq_cpl_dbg, :unit_dbg_data2]
  port :unit_dbg_data3 => [:iuq_cpl_dbg, :unit_dbg_data3]
  port :unit_dbg_data4 => [:iuq_cpl_dbg, :unit_dbg_data4]
  port :unit_dbg_data5 => [:iuq_cpl_dbg, :unit_dbg_data5]
  port :unit_dbg_data6 => [:iuq_cpl_dbg, :unit_dbg_data6]
  port :unit_dbg_data7 => [:iuq_cpl_dbg, :unit_dbg_data7]
  port :unit_dbg_data8 => [:iuq_cpl_dbg, :unit_dbg_data8]
  port :unit_dbg_data9 => [:iuq_cpl_dbg, :unit_dbg_data9]
  port :unit_dbg_data10 => [:iuq_cpl_dbg, :unit_dbg_data10]
  port :unit_dbg_data11 => [:iuq_cpl_dbg, :unit_dbg_data11]
  port :unit_dbg_data12 => [:iuq_cpl_dbg, :unit_dbg_data12]
  port :unit_dbg_data13 => [:iuq_cpl_dbg, :unit_dbg_data13]
  port :unit_dbg_data14 => [:iuq_cpl_dbg, :unit_dbg_data14]
  port :unit_dbg_data15 => [:iuq_cpl_dbg, :unit_dbg_data15]
  port :pc_iu_trace_bus_enable => [:iuq_cpl_dbg, :pc_iu_trace_bus_enable]
  port :pc_iu_debug_mux_ctrls => [:iuq_cpl_dbg, :pc_iu_debug_mux_ctrls]
  port :debug_bus_in => [:iuq_cpl_dbg, :debug_bus_in]
  port [:iuq_cpl_dbg, :debug_bus_out] => :debug_bus_out
  port :coretrace_ctrls_in => [:iuq_cpl_dbg, :coretrace_ctrls_in]
  port [:iuq_cpl_dbg, :coretrace_ctrls_out] => :coretrace_ctrls_out

  behavior do
    unit_dbg_data0 <= lit(0, width: 32)
    unit_dbg_data1 <= lit(0, width: 32)
    unit_dbg_data2 <= lit(0, width: 32)
    unit_dbg_data3 <= lit(0, width: 32)
    unit_dbg_data4 <= lit(0, width: 32)
    unit_dbg_data5 <= lit(0, width: 32)
    unit_dbg_data6 <= lit(0, width: 32)
    unit_dbg_data7 <= lit(0, width: 32)
    unit_dbg_data8 <= lit(0, width: 32)
    unit_dbg_data9 <= lit(0, width: 32)
    unit_dbg_data10 <= lit(0, width: 32)
    unit_dbg_data11 <= lit(0, width: 32)
    unit_dbg_data12 <= lit(0, width: 32)
    unit_dbg_data13 <= lit(0, width: 32)
    unit_dbg_data14 <= lit(0, width: 32)
    unit_dbg_data15 <= lit(0, width: 32)
    cp_is_isync <= reduce_or(cp_is_isync_int)
    cp_is_csync <= reduce_or(cp_is_csync_int)
    iu_pc_ram_done <= reduce_or(iu_pc_ram_done_int)
    iu_pc_ram_interrupt <= reduce_or(iu_pc_ram_interrupt_int)
    iu_pc_ram_unsupported <= reduce_or(iu_pc_ram_unsupported_int)
    iu_pc_stop_dbg_event <= iu_pc_stop_dbg_event_int
    iuq_cpl0_scan_in <= cp_scan_in[1]
    iuq_cpl0_spr_cp_perf_event_mux_ctrls <= spr_cp_perf_event_mux_ctrls[31..16]
    event_bus_out <= iuq_cpl0_event_bus_out
    cp_rn_empty <= iuq_cpl0_cp_rn_empty
    cp_async_block <= iuq_cpl0_cp_async_block
    cp_dis_ivax <= iuq_cpl0_cp_dis_ivax
    iu_lq_i0_completed <= iuq_cpl0_iu_lq_i0_completed
    iu_lq_i1_completed <= iuq_cpl0_iu_lq_i1_completed
    iu_lq_recirc_val <= iuq_cpl0_iu_lq_recirc_val
    cp_is_isync_int <= iuq_cpl0_cp_is_isync
    cp_is_csync_int <= iuq_cpl0_cp_is_csync
    iu_flush <= iuq_cpl0_iu_flush
    cp_flush_into_uc <= iuq_cpl0_cp_flush_into_uc
    cp_uc_np1_flush <= iuq_cpl0_cp_uc_np1_flush
    cp_flush <= iuq_cpl0_cp_flush
    cp_iu0_flush_2ucode <= iuq_cpl0_cp_iu0_flush_2ucode
    cp_iu0_flush_2ucode_type <= iuq_cpl0_cp_iu0_flush_2ucode_type
    cp_iu0_flush_nonspec <= iuq_cpl0_cp_iu0_flush_nonspec
    cp_rn_uc_credit_free <= iuq_cpl0_cp_rn_uc_credit_free
    iu_xu_rfi <= iuq_cpl0_iu_xu_rfi
    iu_xu_rfgi <= iuq_cpl0_iu_xu_rfgi
    iu_xu_rfci <= iuq_cpl0_iu_xu_rfci
    iu_xu_rfmci <= iuq_cpl0_iu_xu_rfmci
    iu_xu_int <= iuq_cpl0_iu_xu_int
    iu_xu_gint <= iuq_cpl0_iu_xu_gint
    iu_xu_cint <= iuq_cpl0_iu_xu_cint
    iu_xu_mcint <= iuq_cpl0_iu_xu_mcint
    iu_xu_dear_update <= iuq_cpl0_iu_xu_dear_update
    iu_xu_dbsr_update <= iuq_cpl0_iu_xu_dbsr_update
    iu_xu_dbsr_ude <= iuq_cpl0_iu_xu_dbsr_ude
    iu_xu_dbsr_ide <= iuq_cpl0_iu_xu_dbsr_ide
    iu_xu_esr_update <= iuq_cpl0_iu_xu_esr_update
    iu_xu_act <= iuq_cpl0_iu_xu_act
    iu_xu_dbell_taken <= iuq_cpl0_iu_xu_dbell_taken
    iu_xu_cdbell_taken <= iuq_cpl0_iu_xu_cdbell_taken
    iu_xu_gdbell_taken <= iuq_cpl0_iu_xu_gdbell_taken
    iu_xu_gcdbell_taken <= iuq_cpl0_iu_xu_gcdbell_taken
    iu_xu_gmcdbell_taken <= iuq_cpl0_iu_xu_gmcdbell_taken
    iu_xu_instr_cpl <= iuq_cpl0_iu_xu_instr_cpl
    iu_xu_async_complete <= iuq_cpl0_iu_xu_async_complete
    iu_mm_hold_ack <= iuq_cpl0_iu_mm_hold_ack
    iu_mm_bus_snoop_hold_ack <= iuq_cpl0_iu_mm_bus_snoop_hold_ack
    iu_spr_eheir_update <= iuq_cpl0_iu_spr_eheir_update
    iu_xu_quiesce <= iuq_cpl0_iu_xu_quiesce
    iu_pc_quiesce <= iuq_cpl0_iu_pc_quiesce
    iu_pc_ram_done_int <= iuq_cpl0_iu_pc_ram_done
    iu_pc_ram_interrupt_int <= iuq_cpl0_iu_pc_ram_interrupt
    iu_pc_ram_unsupported_int <= iuq_cpl0_iu_pc_ram_unsupported
    iu_pc_step_done <= iuq_cpl0_iu_pc_step_done
    iu_pc_stop_dbg_event_int <= iuq_cpl0_iu_pc_stop_dbg_event
    iu_pc_err_debug_event <= iuq_cpl0_iu_pc_err_debug_event
    iu_pc_attention_instr <= iuq_cpl0_iu_pc_attention_instr
    iu_pc_err_mchk_disabled <= iuq_cpl0_iu_pc_err_mchk_disabled
    ac_an_debug_trigger <= iuq_cpl0_ac_an_debug_trigger
    iu_xu_stop <= iuq_cpl0_iu_xu_stop
    iuq_cpl_dbg_func_scan_in <= cp_scan_in[0]
    cp_scan_out <= cat(iuq_cpl0_scan_out, iuq_cpl_dbg_func_scan_out)
    act_dis <= lit(0, width: 1)
    clkoff_b <= lit(0, width: 1)
    d_mode <= lit(0, width: 1)
    delay_lclkr <= lit(0, width: 1)
    mpw1_b <= lit(0, width: 1)
    mpw2_b <= lit(0, width: 1)
  end
end
