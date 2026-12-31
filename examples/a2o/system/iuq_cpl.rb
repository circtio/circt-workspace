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

# dev/verilog/work/iuq_cpl.v:37 (fixed configuration)
class IuqCpl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_cpl"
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
  input :func_sl_thold_2
  input :func_slp_sl_thold_2
  input :sg_2
  input :scan_in
  output :scan_out
  input :pc_iu_event_bus_enable
  input :pc_iu_event_count_mode, width: 3
  input :spr_cp_perf_event_mux_ctrls, width: 16
  input :event_bus_in, width: 4
  output :event_bus_out, width: 4
  input :rn_cp_iu6_i0_vld
  input :rn_cp_iu6_i0_itag, width: 6
  input :rn_cp_iu6_i0_ucode, width: 3
  input :rn_cp_iu6_i0_fuse_nop
  input :rn_cp_iu6_i0_rte_lq
  input :rn_cp_iu6_i0_rte_sq
  input :rn_cp_iu6_i0_rte_fx0
  input :rn_cp_iu6_i0_rte_fx1
  input :rn_cp_iu6_i0_rte_axu0
  input :rn_cp_iu6_i0_rte_axu1
  input :rn_cp_iu6_i0_ifar, width: 20
  input :rn_cp_iu6_i0_bta, width: 20
  input :rn_cp_iu6_i0_isram
  input :rn_cp_iu6_i0_instr, width: 32
  input :rn_cp_iu6_i0_valop
  input :rn_cp_iu6_i0_error, width: 3
  input :rn_cp_iu6_i0_br_pred
  input :rn_cp_iu6_i0_bh_update
  input :rn_cp_iu6_i0_bh0_hist, width: 2
  input :rn_cp_iu6_i0_bh1_hist, width: 2
  input :rn_cp_iu6_i0_bh2_hist, width: 2
  input :rn_cp_iu6_i0_gshare, width: 10
  input :rn_cp_iu6_i0_ls_ptr, width: 3
  input :rn_cp_iu6_i0_match
  input :rn_cp_iu6_i0_type_fp
  input :rn_cp_iu6_i0_type_ap
  input :rn_cp_iu6_i0_type_spv
  input :rn_cp_iu6_i0_type_st
  input :rn_cp_iu6_i0_async_block
  input :rn_cp_iu6_i0_np1_flush
  input :rn_cp_iu6_i0_t1_v
  input :rn_cp_iu6_i0_t1_t, width: 3
  input :rn_cp_iu6_i0_t1_p, width: 6
  input :rn_cp_iu6_i0_t1_a, width: 6
  input :rn_cp_iu6_i0_t2_v
  input :rn_cp_iu6_i0_t2_t, width: 3
  input :rn_cp_iu6_i0_t2_p, width: 6
  input :rn_cp_iu6_i0_t2_a, width: 6
  input :rn_cp_iu6_i0_t3_v
  input :rn_cp_iu6_i0_t3_t, width: 3
  input :rn_cp_iu6_i0_t3_p, width: 6
  input :rn_cp_iu6_i0_t3_a, width: 6
  input :rn_cp_iu6_i0_btb_entry
  input :rn_cp_iu6_i0_btb_hist, width: 2
  input :rn_cp_iu6_i0_bta_val
  input :rn_cp_iu6_i1_vld
  input :rn_cp_iu6_i1_itag, width: 6
  input :rn_cp_iu6_i1_ucode, width: 3
  input :rn_cp_iu6_i1_fuse_nop
  input :rn_cp_iu6_i1_rte_lq
  input :rn_cp_iu6_i1_rte_sq
  input :rn_cp_iu6_i1_rte_fx0
  input :rn_cp_iu6_i1_rte_fx1
  input :rn_cp_iu6_i1_rte_axu0
  input :rn_cp_iu6_i1_rte_axu1
  input :rn_cp_iu6_i1_ifar, width: 20
  input :rn_cp_iu6_i1_bta, width: 20
  input :rn_cp_iu6_i1_isram
  input :rn_cp_iu6_i1_instr, width: 32
  input :rn_cp_iu6_i1_valop
  input :rn_cp_iu6_i1_error, width: 3
  input :rn_cp_iu6_i1_br_pred
  input :rn_cp_iu6_i1_bh_update
  input :rn_cp_iu6_i1_bh0_hist, width: 2
  input :rn_cp_iu6_i1_bh1_hist, width: 2
  input :rn_cp_iu6_i1_bh2_hist, width: 2
  input :rn_cp_iu6_i1_gshare, width: 10
  input :rn_cp_iu6_i1_ls_ptr, width: 3
  input :rn_cp_iu6_i1_match
  input :rn_cp_iu6_i1_type_fp
  input :rn_cp_iu6_i1_type_ap
  input :rn_cp_iu6_i1_type_spv
  input :rn_cp_iu6_i1_type_st
  input :rn_cp_iu6_i1_async_block
  input :rn_cp_iu6_i1_np1_flush
  input :rn_cp_iu6_i1_t1_v
  input :rn_cp_iu6_i1_t1_t, width: 3
  input :rn_cp_iu6_i1_t1_p, width: 6
  input :rn_cp_iu6_i1_t1_a, width: 6
  input :rn_cp_iu6_i1_t2_v
  input :rn_cp_iu6_i1_t2_t, width: 3
  input :rn_cp_iu6_i1_t2_p, width: 6
  input :rn_cp_iu6_i1_t2_a, width: 6
  input :rn_cp_iu6_i1_t3_v
  input :rn_cp_iu6_i1_t3_t, width: 3
  input :rn_cp_iu6_i1_t3_p, width: 6
  input :rn_cp_iu6_i1_t3_a, width: 6
  input :rn_cp_iu6_i1_btb_entry
  input :rn_cp_iu6_i1_btb_hist, width: 2
  input :rn_cp_iu6_i1_bta_val
  output :cp_rn_empty
  output :cp_async_block
  output :cp_rn_i0_v
  output :cp_rn_i0_axu_exception_val
  output :cp_rn_i0_axu_exception, width: 4
  output :cp_rn_i0_t1_v
  output :cp_rn_i0_t1_t, width: 3
  output :cp_rn_i0_t1_p, width: 6
  output :cp_rn_i0_t1_a, width: 6
  output :cp_rn_i0_t2_v
  output :cp_rn_i0_t2_t, width: 3
  output :cp_rn_i0_t2_p, width: 6
  output :cp_rn_i0_t2_a, width: 6
  output :cp_rn_i0_t3_v
  output :cp_rn_i0_t3_t, width: 3
  output :cp_rn_i0_t3_p, width: 6
  output :cp_rn_i0_t3_a, width: 6
  output :cp_rn_i1_v
  output :cp_rn_i1_axu_exception_val
  output :cp_rn_i1_axu_exception, width: 4
  output :cp_rn_i1_t1_v
  output :cp_rn_i1_t1_t, width: 3
  output :cp_rn_i1_t1_p, width: 6
  output :cp_rn_i1_t1_a, width: 6
  output :cp_rn_i1_t2_v
  output :cp_rn_i1_t2_t, width: 3
  output :cp_rn_i1_t2_p, width: 6
  output :cp_rn_i1_t2_a, width: 6
  output :cp_rn_i1_t3_v
  output :cp_rn_i1_t3_t, width: 3
  output :cp_rn_i1_t3_p, width: 6
  output :cp_rn_i1_t3_a, width: 6
  output :cp_bp_val
  output :cp_bp_ifar, width: 20
  output :cp_bp_bh0_hist, width: 2
  output :cp_bp_bh1_hist, width: 2
  output :cp_bp_bh2_hist, width: 2
  output :cp_bp_br_pred
  output :cp_bp_br_taken
  output :cp_bp_bh_update
  output :cp_bp_bcctr
  output :cp_bp_bclr
  output :cp_bp_lk
  output :cp_bp_bh, width: 2
  output :cp_bp_gshare, width: 10
  output :cp_bp_ls_ptr, width: 3
  output :cp_bp_ctr, width: 20
  output :cp_bp_btb_entry
  output :cp_bp_btb_hist, width: 2
  output :cp_bp_getnia
  output :cp_bp_group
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
  output :iu_lq_i0_completed_itag, width: 7
  output :iu_lq_i1_completed
  output :iu_lq_i1_completed_itag, width: 7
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
  input :xu_iu_rest_ifar, width: 62
  input :axu0_iu_async_fex
  output :cp_is_isync
  output :cp_is_csync
  output :iu_flush
  output :cp_flush_into_uc
  output :cp_uc_flush_ifar, width: 19
  output :cp_uc_np1_flush
  output :cp_flush
  output :cp_next_itag, width: 7
  output :cp_flush_itag, width: 7
  output :cp_flush_ifar, width: 62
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
  output :iu_xu_nia, width: 62
  output :iu_xu_esr, width: 17
  output :iu_xu_mcsr, width: 15
  output :iu_xu_dbsr, width: 19
  output :iu_xu_dear_update
  output :iu_xu_dear, width: 64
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
  output :iu_spr_eheir_update
  output :iu_spr_eheir, width: 32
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
  input :xu_iu_dbcr0_dac1, width: 2
  input :xu_iu_dbcr0_dac2, width: 2
  input :xu_iu_dbcr0_dac3, width: 2
  input :xu_iu_dbcr0_dac4, width: 2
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
  input :xu_iu_ccr2_en_dcr
  input :xu_iu_ccr2_ucode_dis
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
  output :cp_mm_except_taken, width: 6
  input :xu_iu_single_instr_mode
  input :spr_single_issue
  input :spr_ivpr, width: 52
  input :spr_givpr, width: 52
  input :spr_iac1, width: 62
  input :spr_iac2, width: 62
  input :spr_iac3, width: 62
  input :spr_iac4, width: 62
  output :iu_rf_xer_p, width: 4
  input :pc_iu_ram_active
  input :pc_iu_ram_flush_thread
  input :xu_iu_msrovride_enab
  output :iu_pc_ram_done
  output :iu_pc_ram_interrupt
  output :iu_pc_ram_unsupported
  input :pc_iu_stop
  input :pc_iu_step
  input :pc_iu_dbg_action, width: 3
  output :iu_pc_step_done
  output :iu_pc_stop_dbg_event
  output :iu_pc_err_debug_event
  output :iu_pc_attention_instr
  output :iu_pc_err_mchk_disabled
  output :ac_an_debug_trigger
  output :iu_xu_stop
  input :vdd
  input :gnd

  wire :tidn
  wire :tiup
  wire :func_sl_thold_1
  wire :func_slp_sl_thold_1
  wire :sg_1
  wire :func_sl_force
  wire :func_sl_thold_0
  wire :func_sl_thold_0_b
  wire :func_slp_sl_force
  wire :func_slp_sl_thold_0
  wire :func_slp_sl_thold_0_b
  wire :sg_0
  wire :we0
  wire :we1
  wire :re0
  wire :re1
  wire :wa0, width: 6
  wire :wa1, width: 6
  wire :ra0, width: 6
  wire :ra1, width: 6
  wire :di0, width: 143
  wire :di1, width: 143
  wire :do0, width: 143
  wire :do1, width: 143
  wire :cp2_i0_ifar, width: 20
  wire :cp2_i1_ifar, width: 20
  wire :cp2_i0_bp_pred
  wire :cp2_i1_bp_pred
  wire :cp2_i0_br_pred
  wire :cp2_i1_br_pred
  wire :cp2_i0_bp_val
  wire :cp2_i1_bp_val
  wire :cp2_i0_bp_bcctr
  wire :cp2_i1_bp_bcctr
  wire :cp2_i0_bp_bclr
  wire :cp2_i1_bp_bclr
  wire :cp2_i0_bp_bta, width: 20
  wire :cp2_i1_bp_bta, width: 20
  wire :cp2_i0_rfi
  wire :cp2_i1_rfi
  wire :cp2_i0_rfgi
  wire :cp2_i1_rfgi
  wire :cp2_i0_rfci
  wire :cp2_i1_rfci
  wire :cp2_i0_rfmci
  wire :cp2_i1_rfmci
  wire :cp2_i0_ivax
  wire :cp2_i1_ivax
  wire :cp2_i0_sc
  wire :cp2_i1_sc
  wire :cp2_i0_mtiar
  wire :cp2_i1_mtiar
  wire :cp2_i0_rollover
  wire :cp2_i1_rollover
  wire :cp2_i0_is_csync
  wire :cp2_i1_is_csync
  wire :cp2_i0_is_isync
  wire :cp2_i1_is_isync
  wire :cp2_i0_bh_update
  wire :cp2_i1_bh_update
  wire :cp2_i0_bh0_hist, width: 2
  wire :cp2_i1_bh0_hist, width: 2
  wire :cp2_i0_bh1_hist, width: 2
  wire :cp2_i1_bh1_hist, width: 2
  wire :cp2_i0_bh2_hist, width: 2
  wire :cp2_i1_bh2_hist, width: 2
  wire :cp2_i0_gshare, width: 10
  wire :cp2_i1_gshare, width: 10
  wire :cp2_i0_ls_ptr, width: 3
  wire :cp2_i1_ls_ptr, width: 3
  wire :cp2_i0_bta, width: 20
  wire :cp2_i1_bta, width: 20
  wire :cp2_i0_isram
  wire :cp2_i1_isram
  wire :cp2_i0_lk
  wire :cp2_i1_lk
  wire :cp2_i0_bh, width: 2
  wire :cp2_i1_bh, width: 2
  wire :cp2_i0_getnia
  wire :cp2_i1_getnia
  wire :cp2_i0_ld
  wire :cp2_i1_ld
  wire :cp2_i0_st
  wire :cp2_i1_st
  wire :cp2_i0_epid
  wire :cp2_i1_epid
  wire :cp2_i0_ucode, width: 3
  wire :cp2_i1_ucode, width: 3
  wire :cp2_i0_type_fp
  wire :cp2_i1_type_fp
  wire :cp2_i0_type_ap
  wire :cp2_i1_type_ap
  wire :cp2_i0_type_spv
  wire :cp2_i1_type_spv
  wire :cp2_i0_type_st
  wire :cp2_i1_type_st
  wire :cp2_i0_attn
  wire :cp2_i1_attn
  wire :cp2_i0_fuse_nop
  wire :cp2_i1_fuse_nop
  wire :cp2_i0_icmp_block
  wire :cp2_i1_icmp_block
  wire :cp2_i0_nonspec
  wire :cp2_i1_nonspec
  wire :cp2_i0_t1_v
  wire :cp2_i1_t1_v
  wire :cp2_i0_t1_t, width: 3
  wire :cp2_i1_t1_t, width: 3
  wire :cp2_i0_t1_p, width: 6
  wire :cp2_i1_t1_p, width: 6
  wire :cp2_i0_t1_a, width: 6
  wire :cp2_i1_t1_a, width: 6
  wire :cp2_i0_t2_v
  wire :cp2_i1_t2_v
  wire :cp2_i0_t2_t, width: 3
  wire :cp2_i1_t2_t, width: 3
  wire :cp2_i0_t2_p, width: 6
  wire :cp2_i1_t2_p, width: 6
  wire :cp2_i0_t2_a, width: 6
  wire :cp2_i1_t2_a, width: 6
  wire :cp2_i0_t3_v
  wire :cp2_i1_t3_v
  wire :cp2_i0_t3_t, width: 3
  wire :cp2_i1_t3_t, width: 3
  wire :cp2_i0_t3_p, width: 6
  wire :cp2_i1_t3_p, width: 6
  wire :cp2_i0_t3_a, width: 6
  wire :cp2_i1_t3_a, width: 6
  wire :cp2_i0_btb_entry
  wire :cp2_i1_btb_entry
  wire :cp2_i0_btb_hist, width: 2
  wire :cp2_i1_btb_hist, width: 2
  wire :cp2_i0_completed
  wire :cp2_i1_completed
  wire :cp0_i0_completed_itag, width: 6
  wire :cp0_i1_completed_itag, width: 6
  wire :cp2_i0_axu_exception_val
  wire :cp2_i0_axu_exception, width: 4
  wire :cp2_i1_axu_exception_val
  wire :cp2_i1_axu_exception, width: 4
  wire :b_i0
  wire :bc_i0
  wire :bclr_i0
  wire :bcctr_i0
  wire :br_val_i0
  wire :br_add_chk_i0
  wire :rfi_i0
  wire :rfgi_i0
  wire :rfci_i0
  wire :rfmci_i0
  wire :mtiar_i0
  wire :isync_i0
  wire :sc_i0
  wire :sc_hyp_i0
  wire :sc_illegal_i0
  wire :dcr_illegal_i0
  wire :attn_i0
  wire :icmp_block_i0
  wire :nonspec_i0
  wire :ehpriv_i0
  wire :mtmsr_i0
  wire :ivax_i0
  wire :mtpid_i0
  wire :mtlpidr_i0
  wire :async_block_i0
  wire :i0_np1_flush
  wire :is_csync_i0
  wire :is_isync_i0
  wire :b_i1
  wire :bc_i1
  wire :bclr_i1
  wire :bcctr_i1
  wire :br_val_i1
  wire :br_add_chk_i1
  wire :rfi_i1
  wire :rfgi_i1
  wire :rfci_i1
  wire :rfmci_i1
  wire :mtiar_i1
  wire :isync_i1
  wire :sc_i1
  wire :sc_hyp_i1
  wire :sc_illegal_i1
  wire :dcr_illegal_i1
  wire :attn_i1
  wire :icmp_block_i1
  wire :nonspec_i1
  wire :ehpriv_i1
  wire :mtmsr_i1
  wire :ivax_i1
  wire :mtpid_i1
  wire :mtlpidr_i1
  wire :async_block_i1
  wire :i1_np1_flush
  wire :is_csync_i1
  wire :is_isync_i1
  wire :folded_op_i0
  wire :folded_op_i1
  wire :rollover_i0
  wire :rollover_i1
  wire :xer_cp_p_q, width: 4
  wire :xer_cp_p_d, width: 4
  wire :bta_bd_i0, width: 20
  wire :bta_bd_i1, width: 20
  wire :bta_li_i0, width: 20
  wire :bta_li_i1, width: 20
  wire :bta_abs_i0, width: 20
  wire :bta_abs_i1, width: 20
  wire :bta_off_i0, width: 20
  wire :bta_off_i1, width: 20
  wire :bta_i0, width: 20
  wire :bta_i1, width: 20
  wire :cp_i0_lk
  wire :cp_i0_bh, width: 2
  wire :cp_i0_getnia
  wire :cp_i0_ld
  wire :cp_i0_st
  wire :cp_i0_epid
  wire :cp_i1_lk
  wire :cp_i1_bh, width: 2
  wire :cp_i1_getnia
  wire :cp_i1_ld
  wire :cp_i1_st
  wire :cp_i1_epid
  wire :iu_xu_quiesce_int
  wire :cpl_perr
  wire :siv, width: 4
  wire :sov, width: 4
  wire :scan_con_a
  wire :force_t
  wire :thold_0_b
  wire :funcslp_force
  wire :iuq_cpl_ctrl_axu1_iu_n_np1_flush
  wire :xer_cp_p_latch_scout, width: 4
  wire :perv_2to1_reg_din, width: 3
  wire :perv_2to1_reg_q, width: 3
  wire :perv_1to0_reg_din, width: 3
  wire :perv_1to0_reg_q, width: 3
  wire :bta_bd_i0_0_0
  wire :bta_bd_i0_1_1
  wire :bta_bd_i0_2_2
  wire :bta_bd_i0_3_3
  wire :bta_bd_i0_4_4
  wire :bta_bd_i0_5_5
  wire :bta_bd_i0_6_6
  wire :bta_bd_i0_7_7
  wire :bta_bd_i0_8_8
  wire :bta_bd_i0_9_9
  wire :bta_bd_i0_10_10
  wire :bta_bd_i0_11_11
  wire :bta_bd_i0_12_12
  wire :bta_bd_i0_13_13
  wire :bta_bd_i0_14_14
  wire :bta_bd_i0_15_15
  wire :bta_bd_i0_16_16
  wire :bta_bd_i0_17_17
  wire :bta_bd_i0_18_18
  wire :bta_bd_i0_19_19
  wire :bta_li_i0_0_0
  wire :bta_li_i0_1_1
  wire :bta_li_i0_2_2
  wire :bta_li_i0_3_3
  wire :bta_li_i0_4_4
  wire :bta_li_i0_5_5
  wire :bta_li_i0_6_6
  wire :bta_li_i0_7_7
  wire :bta_li_i0_8_8
  wire :bta_li_i0_9_9
  wire :bta_li_i0_10_10
  wire :bta_li_i0_11_11
  wire :bta_li_i0_12_12
  wire :bta_li_i0_13_13
  wire :bta_li_i0_14_14
  wire :bta_li_i0_15_15
  wire :bta_li_i0_16_16
  wire :bta_li_i0_17_17
  wire :bta_li_i0_18_18
  wire :bta_li_i0_19_19
  wire :bta_bd_i1_0_0
  wire :bta_bd_i1_1_1
  wire :bta_bd_i1_2_2
  wire :bta_bd_i1_3_3
  wire :bta_bd_i1_4_4
  wire :bta_bd_i1_5_5
  wire :bta_bd_i1_6_6
  wire :bta_bd_i1_7_7
  wire :bta_bd_i1_8_8
  wire :bta_bd_i1_9_9
  wire :bta_bd_i1_10_10
  wire :bta_bd_i1_11_11
  wire :bta_bd_i1_12_12
  wire :bta_bd_i1_13_13
  wire :bta_bd_i1_14_14
  wire :bta_bd_i1_15_15
  wire :bta_bd_i1_16_16
  wire :bta_bd_i1_17_17
  wire :bta_bd_i1_18_18
  wire :bta_bd_i1_19_19
  wire :bta_li_i1_0_0
  wire :bta_li_i1_1_1
  wire :bta_li_i1_2_2
  wire :bta_li_i1_3_3
  wire :bta_li_i1_4_4
  wire :bta_li_i1_5_5
  wire :bta_li_i1_6_6
  wire :bta_li_i1_7_7
  wire :bta_li_i1_8_8
  wire :bta_li_i1_9_9
  wire :bta_li_i1_10_10
  wire :bta_li_i1_11_11
  wire :bta_li_i1_12_12
  wire :bta_li_i1_13_13
  wire :bta_li_i1_14_14
  wire :bta_li_i1_15_15
  wire :bta_li_i1_16_16
  wire :bta_li_i1_17_17
  wire :bta_li_i1_18_18
  wire :bta_li_i1_19_19

  instance :iuq_cpl_dec0, IuqCplDec
  port :rn_cp_iu6_i0_instr => [:iuq_cpl_dec0, :cp2_instr]
  port [:iuq_cpl_dec0, :cp2_ld] => :cp_i0_ld
  port [:iuq_cpl_dec0, :cp2_st] => :cp_i0_st
  port [:iuq_cpl_dec0, :cp2_epid] => :cp_i0_epid

  instance :iuq_cpl_dec1, IuqCplDec
  port :rn_cp_iu6_i1_instr => [:iuq_cpl_dec1, :cp2_instr]
  port [:iuq_cpl_dec1, :cp2_ld] => :cp_i1_ld
  port [:iuq_cpl_dec1, :cp2_st] => :cp_i1_st
  port [:iuq_cpl_dec1, :cp2_epid] => :cp_i1_epid

  instance :iuq_cpl_ctrl, IuqCplCtrl
  port :clk => [:iuq_cpl_ctrl, :clk]
  port :rst => [:iuq_cpl_ctrl, :rst]
  port :d_mode_dc => [:iuq_cpl_ctrl, :d_mode_dc]
  port :delay_lclkr_dc => [:iuq_cpl_ctrl, :delay_lclkr_dc]
  port :mpw1_dc_b => [:iuq_cpl_ctrl, :mpw1_dc_b]
  port :mpw2_dc_b => [:iuq_cpl_ctrl, :mpw2_dc_b]
  port :func_sl_force => [:iuq_cpl_ctrl, :func_sl_force]
  port :func_sl_thold_0_b => [:iuq_cpl_ctrl, :func_sl_thold_0_b]
  port :func_slp_sl_force => [:iuq_cpl_ctrl, :func_slp_sl_force]
  port :func_slp_sl_thold_0_b => [:iuq_cpl_ctrl, :func_slp_sl_thold_0_b]
  port :sg_0 => [:iuq_cpl_ctrl, :sg_0]
  port :scan_in => [:iuq_cpl_ctrl, :scan_in]
  port [:iuq_cpl_ctrl, :scan_out] => :scan_con_a
  port :pc_iu_event_bus_enable => [:iuq_cpl_ctrl, :pc_iu_event_bus_enable]
  port :pc_iu_event_count_mode => [:iuq_cpl_ctrl, :pc_iu_event_count_mode]
  port :spr_cp_perf_event_mux_ctrls => [:iuq_cpl_ctrl, :spr_cp_perf_event_mux_ctrls]
  port :event_bus_in => [:iuq_cpl_ctrl, :event_bus_in]
  port [:iuq_cpl_ctrl, :event_bus_out] => :event_bus_out
  port :rn_cp_iu6_i0_vld => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_vld]
  port :rn_cp_iu6_i0_itag => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_itag]
  port :rn_cp_iu6_i0_ifar => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_ifar]
  port :rn_cp_iu6_i0_instr => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_instr]
  port :rn_cp_iu6_i0_ucode => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_ucode]
  port :rn_cp_iu6_i0_fuse_nop => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_fuse_nop]
  port :rn_cp_iu6_i0_error => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_error]
  port :rn_cp_iu6_i0_valop => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_valop]
  port :rfi_i0 => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_is_rfi]
  port :rfgi_i0 => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_is_rfgi]
  port :rfci_i0 => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_is_rfci]
  port :rfmci_i0 => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_is_rfmci]
  port :isync_i0 => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_is_isync]
  port :sc_i0 => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_is_sc]
  port :i0_np1_flush => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_is_np1_flush]
  port :sc_hyp_i0 => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_is_sc_hyp]
  port :sc_illegal_i0 => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_is_sc_ill]
  port :dcr_illegal_i0 => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_is_dcr_ill]
  port :attn_i0 => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_is_attn]
  port :ehpriv_i0 => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_is_ehpriv]
  port :folded_op_i0 => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_is_folded]
  port :async_block_i0 => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_async_block]
  port :br_val_i0 => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_is_br]
  port :br_add_chk_i0 => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_br_add_chk]
  port :rn_cp_iu6_i0_br_pred => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_pred]
  port :rollover_i0 => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_rollover]
  port :rn_cp_iu6_i0_isram => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_isram]
  port :rn_cp_iu6_i0_match => [:iuq_cpl_ctrl, :rn_cp_iu6_i0_match]
  port :rn_cp_iu6_i1_vld => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_vld]
  port :rn_cp_iu6_i1_itag => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_itag]
  port :rn_cp_iu6_i1_ifar => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_ifar]
  port :rn_cp_iu6_i1_instr => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_instr]
  port :rn_cp_iu6_i1_ucode => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_ucode]
  port :rn_cp_iu6_i1_fuse_nop => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_fuse_nop]
  port :rn_cp_iu6_i1_error => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_error]
  port :rn_cp_iu6_i1_valop => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_valop]
  port :rfi_i1 => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_is_rfi]
  port :rfgi_i1 => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_is_rfgi]
  port :rfci_i1 => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_is_rfci]
  port :rfmci_i1 => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_is_rfmci]
  port :isync_i1 => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_is_isync]
  port :sc_i1 => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_is_sc]
  port :i1_np1_flush => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_is_np1_flush]
  port :sc_hyp_i1 => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_is_sc_hyp]
  port :sc_illegal_i1 => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_is_sc_ill]
  port :dcr_illegal_i1 => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_is_dcr_ill]
  port :attn_i1 => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_is_attn]
  port :ehpriv_i1 => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_is_ehpriv]
  port :folded_op_i1 => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_is_folded]
  port :async_block_i1 => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_async_block]
  port :br_val_i1 => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_is_br]
  port :br_add_chk_i1 => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_br_add_chk]
  port :rn_cp_iu6_i1_br_pred => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_pred]
  port :rollover_i1 => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_rollover]
  port :rn_cp_iu6_i1_isram => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_isram]
  port :rn_cp_iu6_i1_match => [:iuq_cpl_ctrl, :rn_cp_iu6_i1_match]
  port [:iuq_cpl_ctrl, :cp2_i0_completed] => :cp2_i0_completed
  port [:iuq_cpl_ctrl, :cp2_i1_completed] => :cp2_i1_completed
  port [:iuq_cpl_ctrl, :cp0_i0_completed_itag] => :cp0_i0_completed_itag
  port [:iuq_cpl_ctrl, :cp0_i1_completed_itag] => :cp0_i1_completed_itag
  port :cp2_i0_ifar => [:iuq_cpl_ctrl, :cp2_i0_ifar]
  port :cp2_i1_ifar => [:iuq_cpl_ctrl, :cp2_i1_ifar]
  port :cp2_i0_bp_bta => [:iuq_cpl_ctrl, :cp2_i0_bp_bta]
  port :cp2_i1_bp_bta => [:iuq_cpl_ctrl, :cp2_i1_bp_bta]
  port :cp2_i0_rfi => [:iuq_cpl_ctrl, :cp2_i0_rfi]
  port :cp2_i0_rfgi => [:iuq_cpl_ctrl, :cp2_i0_rfgi]
  port :cp2_i0_rfci => [:iuq_cpl_ctrl, :cp2_i0_rfci]
  port :cp2_i0_rfmci => [:iuq_cpl_ctrl, :cp2_i0_rfmci]
  port :cp2_i0_sc => [:iuq_cpl_ctrl, :cp2_i0_sc]
  port :cp2_i0_mtiar => [:iuq_cpl_ctrl, :cp2_i0_mtiar]
  port :cp2_i0_rollover => [:iuq_cpl_ctrl, :cp2_i0_rollover]
  port :cp2_i1_rfi => [:iuq_cpl_ctrl, :cp2_i1_rfi]
  port :cp2_i1_rfgi => [:iuq_cpl_ctrl, :cp2_i1_rfgi]
  port :cp2_i1_rfci => [:iuq_cpl_ctrl, :cp2_i1_rfci]
  port :cp2_i1_rfmci => [:iuq_cpl_ctrl, :cp2_i1_rfmci]
  port :cp2_i1_sc => [:iuq_cpl_ctrl, :cp2_i1_sc]
  port :cp2_i1_mtiar => [:iuq_cpl_ctrl, :cp2_i1_mtiar]
  port :cp2_i1_rollover => [:iuq_cpl_ctrl, :cp2_i1_rollover]
  port [:iuq_cpl_ctrl, :cp2_i0_bp_pred] => :cp2_i0_bp_pred
  port [:iuq_cpl_ctrl, :cp2_i1_bp_pred] => :cp2_i1_bp_pred
  port [:iuq_cpl_ctrl, :cp2_i0_br_pred] => :cp2_i0_br_pred
  port [:iuq_cpl_ctrl, :cp2_i1_br_pred] => :cp2_i1_br_pred
  port [:iuq_cpl_ctrl, :cp2_i0_bta] => :cp2_i0_bta
  port [:iuq_cpl_ctrl, :cp2_i1_bta] => :cp2_i1_bta
  port :cp2_i0_isram => [:iuq_cpl_ctrl, :cp2_i0_isram]
  port :cp2_i1_isram => [:iuq_cpl_ctrl, :cp2_i1_isram]
  port :cp2_i0_ld => [:iuq_cpl_ctrl, :cp2_i0_ld]
  port :cp2_i1_ld => [:iuq_cpl_ctrl, :cp2_i1_ld]
  port :cp2_i0_st => [:iuq_cpl_ctrl, :cp2_i0_st]
  port :cp2_i1_st => [:iuq_cpl_ctrl, :cp2_i1_st]
  port :cp2_i0_epid => [:iuq_cpl_ctrl, :cp2_i0_epid]
  port :cp2_i1_epid => [:iuq_cpl_ctrl, :cp2_i1_epid]
  port :cp2_i0_ucode => [:iuq_cpl_ctrl, :cp2_i0_ucode]
  port :cp2_i1_ucode => [:iuq_cpl_ctrl, :cp2_i1_ucode]
  port :cp2_i0_type_fp => [:iuq_cpl_ctrl, :cp2_i0_type_fp]
  port :cp2_i1_type_fp => [:iuq_cpl_ctrl, :cp2_i1_type_fp]
  port :cp2_i0_type_ap => [:iuq_cpl_ctrl, :cp2_i0_type_ap]
  port :cp2_i1_type_ap => [:iuq_cpl_ctrl, :cp2_i1_type_ap]
  port :cp2_i0_type_spv => [:iuq_cpl_ctrl, :cp2_i0_type_spv]
  port :cp2_i1_type_spv => [:iuq_cpl_ctrl, :cp2_i1_type_spv]
  port :cp2_i0_type_st => [:iuq_cpl_ctrl, :cp2_i0_type_st]
  port :cp2_i1_type_st => [:iuq_cpl_ctrl, :cp2_i1_type_st]
  port :cp2_i0_attn => [:iuq_cpl_ctrl, :cp2_i0_attn]
  port :cp2_i1_attn => [:iuq_cpl_ctrl, :cp2_i1_attn]
  port :cp2_i0_fuse_nop => [:iuq_cpl_ctrl, :cp2_i0_fuse_nop]
  port :cp2_i1_fuse_nop => [:iuq_cpl_ctrl, :cp2_i1_fuse_nop]
  port :cp2_i0_icmp_block => [:iuq_cpl_ctrl, :cp2_i0_icmp_block]
  port :cp2_i1_icmp_block => [:iuq_cpl_ctrl, :cp2_i1_icmp_block]
  port [:iuq_cpl_ctrl, :cp2_i0_axu_exception_val] => :cp2_i0_axu_exception_val
  port [:iuq_cpl_ctrl, :cp2_i0_axu_exception] => :cp2_i0_axu_exception
  port [:iuq_cpl_ctrl, :cp2_i1_axu_exception_val] => :cp2_i1_axu_exception_val
  port [:iuq_cpl_ctrl, :cp2_i1_axu_exception] => :cp2_i1_axu_exception
  port :cp2_i0_nonspec => [:iuq_cpl_ctrl, :cp2_i0_nonspec]
  port :cp2_i1_nonspec => [:iuq_cpl_ctrl, :cp2_i1_nonspec]
  port :lq0_iu_execute_vld => [:iuq_cpl_ctrl, :lq0_iu_execute_vld]
  port :lq0_iu_itag => [:iuq_cpl_ctrl, :lq0_iu_itag]
  port :lq0_iu_n_flush => [:iuq_cpl_ctrl, :lq0_iu_n_flush]
  port :lq0_iu_np1_flush => [:iuq_cpl_ctrl, :lq0_iu_np1_flush]
  port :lq0_iu_dacr_type => [:iuq_cpl_ctrl, :lq0_iu_dacr_type]
  port :lq0_iu_dacrw => [:iuq_cpl_ctrl, :lq0_iu_dacrw]
  port :lq0_iu_instr => [:iuq_cpl_ctrl, :lq0_iu_instr]
  port :lq0_iu_eff_addr => [:iuq_cpl_ctrl, :lq0_iu_eff_addr]
  port :lq0_iu_exception_val => [:iuq_cpl_ctrl, :lq0_iu_exception_val]
  port :lq0_iu_exception => [:iuq_cpl_ctrl, :lq0_iu_exception]
  port :lq0_iu_flush2ucode => [:iuq_cpl_ctrl, :lq0_iu_flush2ucode]
  port :lq0_iu_flush2ucode_type => [:iuq_cpl_ctrl, :lq0_iu_flush2ucode_type]
  port :lq0_iu_recirc_val => [:iuq_cpl_ctrl, :lq0_iu_recirc_val]
  port :lq0_iu_dear_val => [:iuq_cpl_ctrl, :lq0_iu_dear_val]
  port :lq1_iu_execute_vld => [:iuq_cpl_ctrl, :lq1_iu_execute_vld]
  port :lq1_iu_itag => [:iuq_cpl_ctrl, :lq1_iu_itag]
  port :lq1_iu_n_flush => [:iuq_cpl_ctrl, :lq1_iu_n_flush]
  port :lq1_iu_np1_flush => [:iuq_cpl_ctrl, :lq1_iu_np1_flush]
  port :lq1_iu_exception_val => [:iuq_cpl_ctrl, :lq1_iu_exception_val]
  port :lq1_iu_exception => [:iuq_cpl_ctrl, :lq1_iu_exception]
  port :lq1_iu_dacr_type => [:iuq_cpl_ctrl, :lq1_iu_dacr_type]
  port :lq1_iu_dacrw => [:iuq_cpl_ctrl, :lq1_iu_dacrw]
  port :lq1_iu_perf_events => [:iuq_cpl_ctrl, :lq1_iu_perf_events]
  port [:iuq_cpl_ctrl, :iu_lq_i0_completed] => :iu_lq_i0_completed
  port [:iuq_cpl_ctrl, :iu_lq_i0_completed_itag] => :iu_lq_i0_completed_itag
  port [:iuq_cpl_ctrl, :iu_lq_i1_completed] => :iu_lq_i1_completed
  port [:iuq_cpl_ctrl, :iu_lq_i1_completed_itag] => :iu_lq_i1_completed_itag
  port [:iuq_cpl_ctrl, :iu_lq_recirc_val] => :iu_lq_recirc_val
  port :br_iu_execute_vld => [:iuq_cpl_ctrl, :br_iu_execute_vld]
  port :br_iu_itag => [:iuq_cpl_ctrl, :br_iu_itag]
  port :br_iu_redirect => [:iuq_cpl_ctrl, :br_iu_redirect]
  port :br_iu_bta => [:iuq_cpl_ctrl, :br_iu_bta]
  port :br_iu_taken => [:iuq_cpl_ctrl, :br_iu_taken]
  port :br_iu_perf_events => [:iuq_cpl_ctrl, :br_iu_perf_events]
  port :xu_iu_execute_vld => [:iuq_cpl_ctrl, :xu_iu_execute_vld]
  port :xu_iu_itag => [:iuq_cpl_ctrl, :xu_iu_itag]
  port :xu_iu_n_flush => [:iuq_cpl_ctrl, :xu_iu_n_flush]
  port :xu_iu_np1_flush => [:iuq_cpl_ctrl, :xu_iu_np1_flush]
  port :xu_iu_flush2ucode => [:iuq_cpl_ctrl, :xu_iu_flush2ucode]
  port :xu_iu_exception_val => [:iuq_cpl_ctrl, :xu_iu_exception_val]
  port :xu_iu_exception => [:iuq_cpl_ctrl, :xu_iu_exception]
  port :xu_iu_mtiar => [:iuq_cpl_ctrl, :xu_iu_mtiar]
  port :xu_iu_bta => [:iuq_cpl_ctrl, :xu_iu_bta]
  port :xu_iu_rest_ifar => [:iuq_cpl_ctrl, :xu_iu_rest_ifar]
  port :xu_iu_perf_events => [:iuq_cpl_ctrl, :xu_iu_perf_events]
  port :xu1_iu_execute_vld => [:iuq_cpl_ctrl, :xu1_iu_execute_vld]
  port :xu1_iu_itag => [:iuq_cpl_ctrl, :xu1_iu_itag]
  port :axu0_iu_execute_vld => [:iuq_cpl_ctrl, :axu0_iu_execute_vld]
  port :axu0_iu_itag => [:iuq_cpl_ctrl, :axu0_iu_itag]
  port :axu0_iu_n_flush => [:iuq_cpl_ctrl, :axu0_iu_n_flush]
  port :axu0_iu_np1_flush => [:iuq_cpl_ctrl, :axu0_iu_np1_flush]
  port :axu0_iu_n_np1_flush => [:iuq_cpl_ctrl, :axu0_iu_n_np1_flush]
  port :axu0_iu_flush2ucode => [:iuq_cpl_ctrl, :axu0_iu_flush2ucode]
  port :axu0_iu_flush2ucode_type => [:iuq_cpl_ctrl, :axu0_iu_flush2ucode_type]
  port :axu0_iu_exception_val => [:iuq_cpl_ctrl, :axu0_iu_exception_val]
  port :axu0_iu_exception => [:iuq_cpl_ctrl, :axu0_iu_exception]
  port :axu0_iu_perf_events => [:iuq_cpl_ctrl, :axu0_iu_perf_events]
  port :axu1_iu_execute_vld => [:iuq_cpl_ctrl, :axu1_iu_execute_vld]
  port :axu1_iu_itag => [:iuq_cpl_ctrl, :axu1_iu_itag]
  port :axu1_iu_n_flush => [:iuq_cpl_ctrl, :axu1_iu_n_flush]
  port :axu1_iu_np1_flush => [:iuq_cpl_ctrl, :axu1_iu_np1_flush]
  port :iuq_cpl_ctrl_axu1_iu_n_np1_flush => [:iuq_cpl_ctrl, :axu1_iu_n_np1_flush]
  port :axu1_iu_flush2ucode => [:iuq_cpl_ctrl, :axu1_iu_flush2ucode]
  port :axu1_iu_flush2ucode_type => [:iuq_cpl_ctrl, :axu1_iu_flush2ucode_type]
  port :axu1_iu_exception_val => [:iuq_cpl_ctrl, :axu1_iu_exception_val]
  port :axu1_iu_exception => [:iuq_cpl_ctrl, :axu1_iu_exception]
  port :axu1_iu_perf_events => [:iuq_cpl_ctrl, :axu1_iu_perf_events]
  port [:iuq_cpl_ctrl, :iu_xu_rfi] => :iu_xu_rfi
  port [:iuq_cpl_ctrl, :iu_xu_rfgi] => :iu_xu_rfgi
  port [:iuq_cpl_ctrl, :iu_xu_rfci] => :iu_xu_rfci
  port [:iuq_cpl_ctrl, :iu_xu_rfmci] => :iu_xu_rfmci
  port [:iuq_cpl_ctrl, :iu_xu_int] => :iu_xu_int
  port [:iuq_cpl_ctrl, :iu_xu_gint] => :iu_xu_gint
  port [:iuq_cpl_ctrl, :iu_xu_cint] => :iu_xu_cint
  port [:iuq_cpl_ctrl, :iu_xu_mcint] => :iu_xu_mcint
  port [:iuq_cpl_ctrl, :iu_xu_nia] => :iu_xu_nia
  port [:iuq_cpl_ctrl, :iu_xu_esr] => :iu_xu_esr
  port [:iuq_cpl_ctrl, :iu_xu_mcsr] => :iu_xu_mcsr
  port [:iuq_cpl_ctrl, :iu_xu_dbsr] => :iu_xu_dbsr
  port [:iuq_cpl_ctrl, :iu_xu_dear_update] => :iu_xu_dear_update
  port [:iuq_cpl_ctrl, :iu_xu_dear] => :iu_xu_dear
  port [:iuq_cpl_ctrl, :iu_xu_dbsr_update] => :iu_xu_dbsr_update
  port [:iuq_cpl_ctrl, :iu_xu_dbsr_ude] => :iu_xu_dbsr_ude
  port [:iuq_cpl_ctrl, :iu_xu_dbsr_ide] => :iu_xu_dbsr_ide
  port [:iuq_cpl_ctrl, :iu_xu_esr_update] => :iu_xu_esr_update
  port [:iuq_cpl_ctrl, :iu_xu_act] => :iu_xu_act
  port [:iuq_cpl_ctrl, :iu_xu_dbell_taken] => :iu_xu_dbell_taken
  port [:iuq_cpl_ctrl, :iu_xu_cdbell_taken] => :iu_xu_cdbell_taken
  port [:iuq_cpl_ctrl, :iu_xu_gdbell_taken] => :iu_xu_gdbell_taken
  port [:iuq_cpl_ctrl, :iu_xu_gcdbell_taken] => :iu_xu_gcdbell_taken
  port [:iuq_cpl_ctrl, :iu_xu_gmcdbell_taken] => :iu_xu_gmcdbell_taken
  port [:iuq_cpl_ctrl, :iu_xu_instr_cpl] => :iu_xu_instr_cpl
  port :xu_iu_np1_async_flush => [:iuq_cpl_ctrl, :xu_iu_np1_async_flush]
  port [:iuq_cpl_ctrl, :iu_xu_async_complete] => :iu_xu_async_complete
  port :dp_cp_hold_req => [:iuq_cpl_ctrl, :dp_cp_hold_req]
  port [:iuq_cpl_ctrl, :iu_mm_hold_ack] => :iu_mm_hold_ack
  port :dp_cp_bus_snoop_hold_req => [:iuq_cpl_ctrl, :dp_cp_bus_snoop_hold_req]
  port [:iuq_cpl_ctrl, :iu_mm_bus_snoop_hold_ack] => :iu_mm_bus_snoop_hold_ack
  port [:iuq_cpl_ctrl, :iu_spr_eheir_update] => :iu_spr_eheir_update
  port [:iuq_cpl_ctrl, :iu_spr_eheir] => :iu_spr_eheir
  port :xu_iu_msr_de => [:iuq_cpl_ctrl, :xu_iu_msr_de]
  port :xu_iu_msr_pr => [:iuq_cpl_ctrl, :xu_iu_msr_pr]
  port :xu_iu_msr_cm => [:iuq_cpl_ctrl, :xu_iu_msr_cm]
  port :xu_iu_msr_gs => [:iuq_cpl_ctrl, :xu_iu_msr_gs]
  port :xu_iu_msr_me => [:iuq_cpl_ctrl, :xu_iu_msr_me]
  port :xu_iu_dbcr0_edm => [:iuq_cpl_ctrl, :xu_iu_dbcr0_edm]
  port :xu_iu_dbcr0_idm => [:iuq_cpl_ctrl, :xu_iu_dbcr0_idm]
  port :xu_iu_dbcr0_icmp => [:iuq_cpl_ctrl, :xu_iu_dbcr0_icmp]
  port :xu_iu_dbcr0_brt => [:iuq_cpl_ctrl, :xu_iu_dbcr0_brt]
  port :xu_iu_dbcr0_irpt => [:iuq_cpl_ctrl, :xu_iu_dbcr0_irpt]
  port :xu_iu_dbcr0_trap => [:iuq_cpl_ctrl, :xu_iu_dbcr0_trap]
  port :xu_iu_iac1_en => [:iuq_cpl_ctrl, :xu_iu_iac1_en]
  port :xu_iu_iac2_en => [:iuq_cpl_ctrl, :xu_iu_iac2_en]
  port :xu_iu_iac3_en => [:iuq_cpl_ctrl, :xu_iu_iac3_en]
  port :xu_iu_iac4_en => [:iuq_cpl_ctrl, :xu_iu_iac4_en]
  port :xu_iu_dbcr0_dac1 => [:iuq_cpl_ctrl, :xu_iu_dbcr0_dac1]
  port :xu_iu_dbcr0_dac2 => [:iuq_cpl_ctrl, :xu_iu_dbcr0_dac2]
  port :xu_iu_dbcr0_dac3 => [:iuq_cpl_ctrl, :xu_iu_dbcr0_dac3]
  port :xu_iu_dbcr0_dac4 => [:iuq_cpl_ctrl, :xu_iu_dbcr0_dac4]
  port :xu_iu_dbcr0_ret => [:iuq_cpl_ctrl, :xu_iu_dbcr0_ret]
  port :xu_iu_dbcr1_iac12m => [:iuq_cpl_ctrl, :xu_iu_dbcr1_iac12m]
  port :xu_iu_dbcr1_iac34m => [:iuq_cpl_ctrl, :xu_iu_dbcr1_iac34m]
  port :lq_iu_spr_dbcr3_ivc => [:iuq_cpl_ctrl, :lq_iu_spr_dbcr3_ivc]
  port :xu_iu_epcr_extgs => [:iuq_cpl_ctrl, :xu_iu_epcr_extgs]
  port :xu_iu_epcr_dtlbgs => [:iuq_cpl_ctrl, :xu_iu_epcr_dtlbgs]
  port :xu_iu_epcr_itlbgs => [:iuq_cpl_ctrl, :xu_iu_epcr_itlbgs]
  port :xu_iu_epcr_dsigs => [:iuq_cpl_ctrl, :xu_iu_epcr_dsigs]
  port :xu_iu_epcr_isigs => [:iuq_cpl_ctrl, :xu_iu_epcr_isigs]
  port :xu_iu_epcr_duvd => [:iuq_cpl_ctrl, :xu_iu_epcr_duvd]
  port :xu_iu_epcr_icm => [:iuq_cpl_ctrl, :xu_iu_epcr_icm]
  port :xu_iu_epcr_gicm => [:iuq_cpl_ctrl, :xu_iu_epcr_gicm]
  port :xu_iu_ccr2_ucode_dis => [:iuq_cpl_ctrl, :xu_iu_ccr2_ucode_dis]
  port :xu_iu_hid_mmu_mode => [:iuq_cpl_ctrl, :xu_iu_hid_mmu_mode]
  port :xu_iu_xucr4_mmu_mchk => [:iuq_cpl_ctrl, :xu_iu_xucr4_mmu_mchk]
  port :an_ac_uncond_dbg_event => [:iuq_cpl_ctrl, :an_ac_uncond_dbg_event]
  port :xu_iu_external_mchk => [:iuq_cpl_ctrl, :xu_iu_external_mchk]
  port :xu_iu_ext_interrupt => [:iuq_cpl_ctrl, :xu_iu_ext_interrupt]
  port :xu_iu_dec_interrupt => [:iuq_cpl_ctrl, :xu_iu_dec_interrupt]
  port :xu_iu_udec_interrupt => [:iuq_cpl_ctrl, :xu_iu_udec_interrupt]
  port :xu_iu_perf_interrupt => [:iuq_cpl_ctrl, :xu_iu_perf_interrupt]
  port :xu_iu_fit_interrupt => [:iuq_cpl_ctrl, :xu_iu_fit_interrupt]
  port :xu_iu_crit_interrupt => [:iuq_cpl_ctrl, :xu_iu_crit_interrupt]
  port :xu_iu_wdog_interrupt => [:iuq_cpl_ctrl, :xu_iu_wdog_interrupt]
  port :xu_iu_gwdog_interrupt => [:iuq_cpl_ctrl, :xu_iu_gwdog_interrupt]
  port :xu_iu_gfit_interrupt => [:iuq_cpl_ctrl, :xu_iu_gfit_interrupt]
  port :xu_iu_gdec_interrupt => [:iuq_cpl_ctrl, :xu_iu_gdec_interrupt]
  port :xu_iu_dbell_interrupt => [:iuq_cpl_ctrl, :xu_iu_dbell_interrupt]
  port :xu_iu_cdbell_interrupt => [:iuq_cpl_ctrl, :xu_iu_cdbell_interrupt]
  port :xu_iu_gdbell_interrupt => [:iuq_cpl_ctrl, :xu_iu_gdbell_interrupt]
  port :xu_iu_gcdbell_interrupt => [:iuq_cpl_ctrl, :xu_iu_gcdbell_interrupt]
  port :xu_iu_gmcdbell_interrupt => [:iuq_cpl_ctrl, :xu_iu_gmcdbell_interrupt]
  port :xu_iu_dbsr_ide => [:iuq_cpl_ctrl, :xu_iu_dbsr_ide]
  port :axu0_iu_async_fex => [:iuq_cpl_ctrl, :axu0_iu_async_fex]
  port [:iuq_cpl_ctrl, :iu_flush] => :iu_flush
  port [:iuq_cpl_ctrl, :cp_flush_into_uc] => :cp_flush_into_uc
  port [:iuq_cpl_ctrl, :cp_uc_flush_ifar] => :cp_uc_flush_ifar
  port [:iuq_cpl_ctrl, :cp_uc_np1_flush] => :cp_uc_np1_flush
  port [:iuq_cpl_ctrl, :cp_flush] => :cp_flush
  port [:iuq_cpl_ctrl, :cp_next_itag] => :cp_next_itag
  port [:iuq_cpl_ctrl, :cp_flush_itag] => :cp_flush_itag
  port [:iuq_cpl_ctrl, :cp_flush_ifar] => :cp_flush_ifar
  port [:iuq_cpl_ctrl, :cp_iu0_flush_2ucode] => :cp_iu0_flush_2ucode
  port [:iuq_cpl_ctrl, :cp_iu0_flush_2ucode_type] => :cp_iu0_flush_2ucode_type
  port [:iuq_cpl_ctrl, :cp_iu0_flush_nonspec] => :cp_iu0_flush_nonspec
  port :pc_iu_init_reset => [:iuq_cpl_ctrl, :pc_iu_init_reset]
  port :xu_iu_single_instr_mode => [:iuq_cpl_ctrl, :xu_iu_single_instr_mode]
  port :spr_single_issue => [:iuq_cpl_ctrl, :spr_single_issue]
  port :spr_ivpr => [:iuq_cpl_ctrl, :spr_ivpr]
  port :spr_givpr => [:iuq_cpl_ctrl, :spr_givpr]
  port :spr_iac1 => [:iuq_cpl_ctrl, :spr_iac1]
  port :spr_iac2 => [:iuq_cpl_ctrl, :spr_iac2]
  port :spr_iac3 => [:iuq_cpl_ctrl, :spr_iac3]
  port :spr_iac4 => [:iuq_cpl_ctrl, :spr_iac4]
  port :pc_iu_ram_active => [:iuq_cpl_ctrl, :pc_iu_ram_active]
  port :pc_iu_ram_flush_thread => [:iuq_cpl_ctrl, :pc_iu_ram_flush_thread]
  port :xu_iu_msrovride_enab => [:iuq_cpl_ctrl, :xu_iu_msrovride_enab]
  port [:iuq_cpl_ctrl, :iu_pc_ram_done] => :iu_pc_ram_done
  port [:iuq_cpl_ctrl, :iu_pc_ram_interrupt] => :iu_pc_ram_interrupt
  port [:iuq_cpl_ctrl, :iu_pc_ram_unsupported] => :iu_pc_ram_unsupported
  port :pc_iu_stop => [:iuq_cpl_ctrl, :pc_iu_stop]
  port :pc_iu_step => [:iuq_cpl_ctrl, :pc_iu_step]
  port :pc_iu_dbg_action => [:iuq_cpl_ctrl, :pc_iu_dbg_action]
  port [:iuq_cpl_ctrl, :iu_pc_step_done] => :iu_pc_step_done
  port [:iuq_cpl_ctrl, :iu_pc_stop_dbg_event] => :iu_pc_stop_dbg_event
  port [:iuq_cpl_ctrl, :iu_pc_err_debug_event] => :iu_pc_err_debug_event
  port [:iuq_cpl_ctrl, :iu_pc_attention_instr] => :iu_pc_attention_instr
  port [:iuq_cpl_ctrl, :iu_pc_err_mchk_disabled] => :iu_pc_err_mchk_disabled
  port [:iuq_cpl_ctrl, :ac_an_debug_trigger] => :ac_an_debug_trigger
  port [:iuq_cpl_ctrl, :iu_xu_stop] => :iu_xu_stop
  port [:iuq_cpl_ctrl, :iu_xu_quiesce] => :iu_xu_quiesce_int
  port :mm_iu_ierat_rel_val => [:iuq_cpl_ctrl, :mm_iu_ierat_rel_val]
  port :mm_iu_ierat_pt_fault => [:iuq_cpl_ctrl, :mm_iu_ierat_pt_fault]
  port :mm_iu_ierat_lrat_miss => [:iuq_cpl_ctrl, :mm_iu_ierat_lrat_miss]
  port :mm_iu_ierat_tlb_inelig => [:iuq_cpl_ctrl, :mm_iu_ierat_tlb_inelig]
  port :mm_iu_tlb_multihit_err => [:iuq_cpl_ctrl, :mm_iu_tlb_multihit_err]
  port :mm_iu_tlb_par_err => [:iuq_cpl_ctrl, :mm_iu_tlb_par_err]
  port :mm_iu_lru_par_err => [:iuq_cpl_ctrl, :mm_iu_lru_par_err]
  port :mm_iu_tlb_miss => [:iuq_cpl_ctrl, :mm_iu_tlb_miss]
  port :mm_iu_reload_hit => [:iuq_cpl_ctrl, :mm_iu_reload_hit]
  port :ic_cp_nonspec_hit => [:iuq_cpl_ctrl, :ic_cp_nonspec_hit]
  port [:iuq_cpl_ctrl, :cp_mm_except_taken] => :cp_mm_except_taken
  port [:iuq_cpl_ctrl, :cp_rn_empty] => :cp_rn_empty
  port [:iuq_cpl_ctrl, :cp_async_block] => :cp_async_block
  port :vdd => [:iuq_cpl_ctrl, :vdd]
  port :gnd => [:iuq_cpl_ctrl, :gnd]

  instance :iuq_cpl_arr, TriIuqCplArr
  port :gnd => [:iuq_cpl_arr, :gnd]
  port :vdd => [:iuq_cpl_arr, :vdd]
  port :clk => [:iuq_cpl_arr, :clk]
  port :rst => [:iuq_cpl_arr, :rst]
  port :delay_lclkr_dc => [:iuq_cpl_arr, :delay_lclkr_dc]
  port :mpw1_dc_b => [:iuq_cpl_arr, :mpw1_dc_b]
  port :mpw2_dc_b => [:iuq_cpl_arr, :mpw2_dc_b]
  port :force_t => [:iuq_cpl_arr, :force_t]
  port :thold_0_b => [:iuq_cpl_arr, :thold_0_b]
  port :sg_0 => [:iuq_cpl_arr, :sg_0]
  port :scan_con_a => [:iuq_cpl_arr, :scan_in]
  port [:iuq_cpl_arr, :scan_out] => :scan_out
  port :re0 => [:iuq_cpl_arr, :re0]
  port :ra0 => [:iuq_cpl_arr, :ra0]
  port [:iuq_cpl_arr, :do0] => :do0
  port :re1 => [:iuq_cpl_arr, :re1]
  port :ra1 => [:iuq_cpl_arr, :ra1]
  port [:iuq_cpl_arr, :do1] => :do1
  port :we0 => [:iuq_cpl_arr, :we0]
  port :wa0 => [:iuq_cpl_arr, :wa0]
  port :di0 => [:iuq_cpl_arr, :di0]
  port :we1 => [:iuq_cpl_arr, :we1]
  port :wa1 => [:iuq_cpl_arr, :wa1]
  port :di1 => [:iuq_cpl_arr, :di1]
  port [:iuq_cpl_arr, :perr] => :cpl_perr

  instance :xer_cp_p_latch, TriRlmregP14
  port :vdd => [:xer_cp_p_latch, :vd]
  port :gnd => [:xer_cp_p_latch, :gd]
  port :clk => [:xer_cp_p_latch, :clk]
  port :rst => [:xer_cp_p_latch, :rst]
  port :tiup => [:xer_cp_p_latch, :act]
  port :func_sl_force => [:xer_cp_p_latch, :force_t]
  port :func_sl_thold_0_b => [:xer_cp_p_latch, :thold_b]
  port :d_mode_dc => [:xer_cp_p_latch, :d_mode]
  port :sg_0 => [:xer_cp_p_latch, :sg]
  port :delay_lclkr_dc => [:xer_cp_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xer_cp_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:xer_cp_p_latch, :mpw2_b]
  port :siv => [:xer_cp_p_latch, :scin]
  port :xer_cp_p_d => [:xer_cp_p_latch, :din]
  port [:xer_cp_p_latch, :scout] => :xer_cp_p_latch_scout
  port [:xer_cp_p_latch, :dout] => :xer_cp_p_q

  instance :perv_2to1_reg, TriPlat12
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat12
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbor_func_sl, TriLcbor
  port :clkoff_dc_b => [:perv_lcbor_func_sl, :clkoff_b]
  port :func_sl_thold_0 => [:perv_lcbor_func_sl, :thold]
  port :sg_0 => [:perv_lcbor_func_sl, :sg]
  port :tidn => [:perv_lcbor_func_sl, :act_dis]
  port [:perv_lcbor_func_sl, :force_t] => :func_sl_force
  port [:perv_lcbor_func_sl, :thold_b] => :func_sl_thold_0_b

  instance :perv_lcbor_func_slp_sl, TriLcbor
  port :clkoff_dc_b => [:perv_lcbor_func_slp_sl, :clkoff_b]
  port :func_slp_sl_thold_0 => [:perv_lcbor_func_slp_sl, :thold]
  port :sg_0 => [:perv_lcbor_func_slp_sl, :sg]
  port :tidn => [:perv_lcbor_func_slp_sl, :act_dis]
  port [:perv_lcbor_func_slp_sl, :force_t] => :func_slp_sl_force
  port [:perv_lcbor_func_slp_sl, :thold_b] => :func_slp_sl_thold_0_b

  behavior do
    tidn <= lit(0, width: 1)
    tiup <= lit(1, width: 1)
    siv <= lit(0, width: 4)
    iu_xu_quiesce <= iu_xu_quiesce_int
    iu_pc_quiesce <= iu_xu_quiesce_int
    _xer_cp_p_d_1 = (((cp2_i1_t2_v == lit(1, width: 1)) & (cp2_i1_completed == lit(1, width: 1))) & (cp2_i1_t2_t == lit(4, width: 3)))
    _xer_cp_p_d_2 = (((cp2_i0_t2_v == lit(1, width: 1)) & (cp2_i0_completed == lit(1, width: 1))) & (cp2_i0_t2_t == lit(4, width: 3)))
    xer_cp_p_d <= mux(_xer_cp_p_d_1, cp2_i1_t2_p[3..0], mux(_xer_cp_p_d_2, cp2_i0_t2_p[3..0], xer_cp_p_q))
    iu_rf_xer_p <= xer_cp_p_q
    _is_csync_i0_3 = ((((((((sc_i0 | ehpriv_i0) | mtmsr_i0) | mtpid_i0) | mtlpidr_i0) | rfi_i0) | rfgi_i0) | rfci_i0) | rfmci_i0)
    is_csync_i0 <= (((~mm_iu_ierat_mmucr1[1]) & (~xu_iu_hid_mmu_mode)) & _is_csync_i0_3)
    _is_csync_i1_4 = ((((((((sc_i1 | ehpriv_i1) | mtmsr_i1) | mtpid_i1) | mtlpidr_i1) | rfi_i1) | rfgi_i1) | rfci_i1) | rfmci_i1)
    is_csync_i1 <= (((~mm_iu_ierat_mmucr1[1]) & (~xu_iu_hid_mmu_mode)) & _is_csync_i1_4)
    is_isync_i0 <= (((~mm_iu_ierat_mmucr1[0]) & (~xu_iu_hid_mmu_mode)) & isync_i0)
    is_isync_i1 <= (((~mm_iu_ierat_mmucr1[0]) & (~xu_iu_hid_mmu_mode)) & isync_i1)
    b_i0 <= (rn_cp_iu6_i0_instr[31..26] == lit(18, width: 6))
    bc_i0 <= (rn_cp_iu6_i0_instr[31..26] == lit(16, width: 6))
    bclr_i0 <= ((rn_cp_iu6_i0_instr[31..26] == lit(19, width: 6)) & (rn_cp_iu6_i0_instr[10..1] == lit(16, width: 10)))
    _bcctr_i0_5 = ((rn_cp_iu6_i0_instr[31..26] == lit(19, width: 6)) & (rn_cp_iu6_i0_instr[10..1] == lit(0x210, width: 10)))
    _bcctr_i0_6 = ((rn_cp_iu6_i0_instr[31..26] == lit(19, width: 6)) & (rn_cp_iu6_i0_instr[10..1] == lit(0x230, width: 10)))
    bcctr_i0 <= (_bcctr_i0_5 | _bcctr_i0_6)
    br_val_i0 <= (((b_i0 | bc_i0) | bclr_i0) | bcctr_i0)
    br_add_chk_i0 <= rn_cp_iu6_i0_bta_val
    _rfi_i0_7 = ((rn_cp_iu6_i0_instr[31..26] == lit(19, width: 6)) & (rn_cp_iu6_i0_instr[10..1] == lit(50, width: 10)))
    rfi_i0 <= (_rfi_i0_7 & (~((xu_iu_msr_gs == lit(1, width: 1)) & (xu_iu_msr_pr == lit(0, width: 1)))))
    _rfgi_i0_8 = ((rn_cp_iu6_i0_instr[31..26] == lit(19, width: 6)) & (rn_cp_iu6_i0_instr[10..1] == lit(102, width: 10)))
    rfgi_i0 <= (_rfgi_i0_8 | ((_rfi_i0_7 & (xu_iu_msr_gs == lit(1, width: 1))) & (xu_iu_msr_pr == lit(0, width: 1))))
    rfci_i0 <= ((rn_cp_iu6_i0_instr[31..26] == lit(19, width: 6)) & (rn_cp_iu6_i0_instr[10..1] == lit(51, width: 10)))
    rfmci_i0 <= ((rn_cp_iu6_i0_instr[31..26] == lit(19, width: 6)) & (rn_cp_iu6_i0_instr[10..1] == lit(38, width: 10)))
    _mtiar_i0_9 = ((rn_cp_iu6_i0_instr[31..26] == lit(31, width: 6)) & (rn_cp_iu6_i0_instr[20..11] == lit(0x25b, width: 10)))
    mtiar_i0 <= (_mtiar_i0_9 & (rn_cp_iu6_i0_instr[10..1] == lit(0x1d3, width: 10)))
    isync_i0 <= ((rn_cp_iu6_i0_instr[31..26] == lit(19, width: 6)) & (rn_cp_iu6_i0_instr[10..1] == lit(150, width: 10)))
    _sc_i0_10 = ((rn_cp_iu6_i0_instr[31..26] == lit(17, width: 6)) & (rn_cp_iu6_i0_instr[11..5] == lit(0, width: 7)))
    sc_i0 <= (_sc_i0_10 & (rn_cp_iu6_i0_instr[1] == lit(1, width: 1)))
    _sc_hyp_i0_11 = ((rn_cp_iu6_i0_instr[31..26] == lit(17, width: 6)) & (rn_cp_iu6_i0_instr[11..5] == lit(1, width: 7)))
    sc_hyp_i0 <= (_sc_hyp_i0_11 & (rn_cp_iu6_i0_instr[1] == lit(1, width: 1)))
    sc_illegal_i0 <= (((rn_cp_iu6_i0_instr[31..26] == lit(17, width: 6)) & reduce_or(rn_cp_iu6_i0_instr[11..6])) & (rn_cp_iu6_i0_instr[1] == lit(1, width: 1)))
    _dcr_illegal_i0_12 = ((rn_cp_iu6_i0_instr[10..1] == lit(0x143, width: 10)) | (rn_cp_iu6_i0_instr[10..1] == lit(0x1c3, width: 10)))
    _dcr_illegal_i0_13 = ((_dcr_illegal_i0_12 | (rn_cp_iu6_i0_instr[10..1] == lit(0x123, width: 10))) | (rn_cp_iu6_i0_instr[10..1] == lit(0x1a3, width: 10)))
    _dcr_illegal_i0_14 = ((_dcr_illegal_i0_13 | (rn_cp_iu6_i0_instr[10..1] == lit(0x103, width: 10))) | (rn_cp_iu6_i0_instr[10..1] == lit(0x183, width: 10)))
    dcr_illegal_i0 <= (((rn_cp_iu6_i0_instr[31..26] == lit(31, width: 6)) & (xu_iu_ccr2_en_dcr == lit(1, width: 1))) & _dcr_illegal_i0_14)
    attn_i0 <= ((rn_cp_iu6_i0_instr[31..26] == lit(0, width: 6)) & (rn_cp_iu6_i0_instr[10..1] == lit(0x100, width: 10)))
    icmp_block_i0 <= (((sc_i0 | sc_hyp_i0) | ehpriv_i0) | attn_i0)
    nonspec_i0 <= ((rn_cp_iu6_i0_error == lit(7, width: 3)) & (~rn_cp_iu6_i0_isram))
    ehpriv_i0 <= ((rn_cp_iu6_i0_instr[31..26] == lit(31, width: 6)) & (rn_cp_iu6_i0_instr[10..1] == lit(0x10e, width: 10)))
    mtmsr_i0 <= ((rn_cp_iu6_i0_instr[31..26] == lit(31, width: 6)) & (rn_cp_iu6_i0_instr[10..1] == lit(146, width: 10)))
    _ivax_i0_15 = ((rn_cp_iu6_i0_instr[31..26] == lit(31, width: 6)) & (rn_cp_iu6_i0_instr[10..1] == lit(0x333, width: 10)))
    _ivax_i0_16 = ((rn_cp_iu6_i0_instr[31..26] == lit(31, width: 6)) & (rn_cp_iu6_i0_instr[10..1] == lit(0x312, width: 10)))
    ivax_i0 <= (_ivax_i0_15 | _ivax_i0_16)
    _mtpid_i0_17 = ((rn_cp_iu6_i0_instr[31..26] == lit(31, width: 6)) & (rn_cp_iu6_i0_instr[10..1] == lit(0x1d3, width: 10)))
    mtpid_i0 <= (_mtpid_i0_17 & (rn_cp_iu6_i0_instr[20..11] == lit(0x201, width: 10)))
    mtlpidr_i0 <= (_mtpid_i0_17 & (rn_cp_iu6_i0_instr[20..11] == lit(0x24a, width: 10)))
    cp_i0_lk <= rn_cp_iu6_i0_instr[0]
    cp_i0_bh <= rn_cp_iu6_i0_instr[12..11]
    cp_i0_getnia <= (rn_cp_iu6_i0_instr == lit(0x429f0005, width: 32))
    async_block_i0 <= rn_cp_iu6_i0_async_block
    i0_np1_flush <= rn_cp_iu6_i0_np1_flush
    _folded_op_i0_18 = ((((~rn_cp_iu6_i0_rte_lq) & (~rn_cp_iu6_i0_rte_sq)) & (~rn_cp_iu6_i0_rte_fx0)) & (~rn_cp_iu6_i0_rte_fx1))
    _folded_op_i0_19 = (((_folded_op_i0_18 & (~rn_cp_iu6_i0_rte_axu0)) & (~rn_cp_iu6_i0_rte_axu1)) | (~rn_cp_iu6_i0_valop))
    folded_op_i0 <= (_folded_op_i0_19 | (rn_cp_iu6_i0_error != lit(0, width: 3)))
    b_i1 <= (rn_cp_iu6_i1_instr[31..26] == lit(18, width: 6))
    bc_i1 <= (rn_cp_iu6_i1_instr[31..26] == lit(16, width: 6))
    bclr_i1 <= ((rn_cp_iu6_i1_instr[31..26] == lit(19, width: 6)) & (rn_cp_iu6_i1_instr[10..1] == lit(16, width: 10)))
    _bcctr_i1_20 = ((rn_cp_iu6_i1_instr[31..26] == lit(19, width: 6)) & (rn_cp_iu6_i1_instr[10..1] == lit(0x210, width: 10)))
    _bcctr_i1_21 = ((rn_cp_iu6_i1_instr[31..26] == lit(19, width: 6)) & (rn_cp_iu6_i1_instr[10..1] == lit(0x230, width: 10)))
    bcctr_i1 <= (_bcctr_i1_20 | _bcctr_i1_21)
    br_val_i1 <= (((b_i1 | bc_i1) | bclr_i1) | bcctr_i1)
    br_add_chk_i1 <= rn_cp_iu6_i1_bta_val
    _rfi_i1_22 = ((rn_cp_iu6_i1_instr[31..26] == lit(19, width: 6)) & (rn_cp_iu6_i1_instr[10..1] == lit(50, width: 10)))
    rfi_i1 <= (_rfi_i1_22 & (~((xu_iu_msr_gs == lit(1, width: 1)) & (xu_iu_msr_pr == lit(0, width: 1)))))
    _rfgi_i1_23 = ((rn_cp_iu6_i1_instr[31..26] == lit(19, width: 6)) & (rn_cp_iu6_i1_instr[10..1] == lit(102, width: 10)))
    rfgi_i1 <= (_rfgi_i1_23 | ((_rfi_i1_22 & (xu_iu_msr_gs == lit(1, width: 1))) & (xu_iu_msr_pr == lit(0, width: 1))))
    rfci_i1 <= ((rn_cp_iu6_i1_instr[31..26] == lit(19, width: 6)) & (rn_cp_iu6_i1_instr[10..1] == lit(51, width: 10)))
    rfmci_i1 <= ((rn_cp_iu6_i1_instr[31..26] == lit(19, width: 6)) & (rn_cp_iu6_i1_instr[10..1] == lit(38, width: 10)))
    _mtiar_i1_24 = ((rn_cp_iu6_i1_instr[31..26] == lit(31, width: 6)) & (rn_cp_iu6_i1_instr[20..11] == lit(0x25b, width: 10)))
    mtiar_i1 <= (_mtiar_i1_24 & (rn_cp_iu6_i1_instr[10..1] == lit(0x1d3, width: 10)))
    isync_i1 <= ((rn_cp_iu6_i1_instr[31..26] == lit(19, width: 6)) & (rn_cp_iu6_i1_instr[10..1] == lit(150, width: 10)))
    _sc_i1_25 = ((rn_cp_iu6_i1_instr[31..26] == lit(17, width: 6)) & (rn_cp_iu6_i1_instr[11..5] == lit(0, width: 7)))
    sc_i1 <= (_sc_i1_25 & (rn_cp_iu6_i1_instr[1] == lit(1, width: 1)))
    _sc_hyp_i1_26 = ((rn_cp_iu6_i1_instr[31..26] == lit(17, width: 6)) & (rn_cp_iu6_i1_instr[11..5] == lit(1, width: 7)))
    sc_hyp_i1 <= (_sc_hyp_i1_26 & (rn_cp_iu6_i1_instr[1] == lit(1, width: 1)))
    sc_illegal_i1 <= (((rn_cp_iu6_i1_instr[31..26] == lit(17, width: 6)) & reduce_or(rn_cp_iu6_i1_instr[11..6])) & (rn_cp_iu6_i1_instr[1] == lit(1, width: 1)))
    _dcr_illegal_i1_27 = ((rn_cp_iu6_i1_instr[10..1] == lit(0x143, width: 10)) | (rn_cp_iu6_i1_instr[10..1] == lit(0x1c3, width: 10)))
    _dcr_illegal_i1_28 = ((_dcr_illegal_i1_27 | (rn_cp_iu6_i1_instr[10..1] == lit(0x123, width: 10))) | (rn_cp_iu6_i1_instr[10..1] == lit(0x1a3, width: 10)))
    _dcr_illegal_i1_29 = ((_dcr_illegal_i1_28 | (rn_cp_iu6_i1_instr[10..1] == lit(0x103, width: 10))) | (rn_cp_iu6_i1_instr[10..1] == lit(0x183, width: 10)))
    dcr_illegal_i1 <= (((rn_cp_iu6_i1_instr[31..26] == lit(31, width: 6)) & (xu_iu_ccr2_en_dcr == lit(1, width: 1))) & _dcr_illegal_i1_29)
    attn_i1 <= ((rn_cp_iu6_i1_instr[31..26] == lit(0, width: 6)) & (rn_cp_iu6_i1_instr[10..1] == lit(0x100, width: 10)))
    icmp_block_i1 <= (((sc_i1 | sc_hyp_i1) | ehpriv_i1) | attn_i1)
    nonspec_i1 <= ((rn_cp_iu6_i1_error == lit(7, width: 3)) & (~rn_cp_iu6_i1_isram))
    ehpriv_i1 <= ((rn_cp_iu6_i1_instr[31..26] == lit(31, width: 6)) & (rn_cp_iu6_i1_instr[10..1] == lit(0x10e, width: 10)))
    mtmsr_i1 <= ((rn_cp_iu6_i1_instr[31..26] == lit(31, width: 6)) & (rn_cp_iu6_i1_instr[10..1] == lit(146, width: 10)))
    _ivax_i1_30 = ((rn_cp_iu6_i1_instr[31..26] == lit(31, width: 6)) & (rn_cp_iu6_i1_instr[10..1] == lit(0x333, width: 10)))
    _ivax_i1_31 = ((rn_cp_iu6_i1_instr[31..26] == lit(31, width: 6)) & (rn_cp_iu6_i1_instr[10..1] == lit(0x312, width: 10)))
    ivax_i1 <= (_ivax_i1_30 | _ivax_i1_31)
    _mtpid_i1_32 = ((rn_cp_iu6_i1_instr[31..26] == lit(31, width: 6)) & (rn_cp_iu6_i1_instr[10..1] == lit(0x1d3, width: 10)))
    mtpid_i1 <= (_mtpid_i1_32 & (rn_cp_iu6_i1_instr[20..11] == lit(0x201, width: 10)))
    mtlpidr_i1 <= (_mtpid_i1_32 & (rn_cp_iu6_i1_instr[20..11] == lit(0x24a, width: 10)))
    cp_i1_lk <= rn_cp_iu6_i1_instr[0]
    cp_i1_bh <= rn_cp_iu6_i1_instr[12..11]
    cp_i1_getnia <= (rn_cp_iu6_i1_instr == lit(0x429f0005, width: 32))
    async_block_i1 <= rn_cp_iu6_i1_async_block
    i1_np1_flush <= rn_cp_iu6_i1_np1_flush
    _folded_op_i1_33 = ((((~rn_cp_iu6_i1_rte_lq) & (~rn_cp_iu6_i1_rte_sq)) & (~rn_cp_iu6_i1_rte_fx0)) & (~rn_cp_iu6_i1_rte_fx1))
    _folded_op_i1_34 = (((_folded_op_i1_33 & (~rn_cp_iu6_i1_rte_axu0)) & (~rn_cp_iu6_i1_rte_axu1)) | (~rn_cp_iu6_i1_valop))
    folded_op_i1 <= (_folded_op_i1_34 | (rn_cp_iu6_i1_error != lit(0, width: 3)))
    rollover_i0 <= (rn_cp_iu6_i0_ifar == lit(0xfffff, width: 20))
    rollover_i1 <= (rn_cp_iu6_i1_ifar == lit(0xfffff, width: 20))
    bta_abs_i0 <= mux((b_i0 == lit(1, width: 1)), bta_li_i0, bta_bd_i0)
    bta_off_i0 <= (bta_abs_i0 + rn_cp_iu6_i0_ifar).resize(20)
    bta_i0 <= mux((rn_cp_iu6_i0_bta_val == lit(1, width: 1)), rn_cp_iu6_i0_bta, mux((rn_cp_iu6_i0_instr[1] == lit(1, width: 1)), bta_abs_i0, bta_off_i0))
    bta_abs_i1 <= mux((b_i1 == lit(1, width: 1)), bta_li_i1, bta_bd_i1)
    bta_off_i1 <= (bta_abs_i1 + rn_cp_iu6_i1_ifar).resize(20)
    bta_i1 <= mux((rn_cp_iu6_i1_bta_val == lit(1, width: 1)), rn_cp_iu6_i1_bta, mux((rn_cp_iu6_i1_instr[1] == lit(1, width: 1)), bta_abs_i1, bta_off_i1))
    re0 <= lit(1, width: 1)
    ra0 <= cp0_i0_completed_itag
    re1 <= lit(1, width: 1)
    ra1 <= cp0_i1_completed_itag
    we0 <= rn_cp_iu6_i0_vld
    wa0 <= rn_cp_iu6_i0_itag
    di0 <= cat(
      rn_cp_iu6_i0_ifar, br_val_i0, bcctr_i0, bclr_i0, bta_i0, rfi_i0, rfgi_i0, rfci_i0, rfmci_i0,
      ivax_i0, (sc_i0 | sc_hyp_i0), mtiar_i0, rollover_i0, is_csync_i0, is_isync_i0,
      rn_cp_iu6_i0_bh_update, rn_cp_iu6_i0_bh0_hist, rn_cp_iu6_i0_bh1_hist, rn_cp_iu6_i0_bh2_hist,
      rn_cp_iu6_i0_gshare, rn_cp_iu6_i0_ls_ptr, rn_cp_iu6_i0_isram, cp_i0_lk, cp_i0_bh, cp_i0_getnia,
      cp_i0_ld, cp_i0_st, cp_i0_epid, rn_cp_iu6_i0_ucode, rn_cp_iu6_i0_type_fp, rn_cp_iu6_i0_type_ap,
      rn_cp_iu6_i0_type_spv, rn_cp_iu6_i0_type_st, attn_i0, rn_cp_iu6_i0_fuse_nop, icmp_block_i0,
      nonspec_i0, rn_cp_iu6_i0_t1_v, rn_cp_iu6_i0_t1_t, rn_cp_iu6_i0_t1_p, rn_cp_iu6_i0_t1_a,
      rn_cp_iu6_i0_t2_v, rn_cp_iu6_i0_t2_t, rn_cp_iu6_i0_t2_p, rn_cp_iu6_i0_t2_a, rn_cp_iu6_i0_t3_v,
      rn_cp_iu6_i0_t3_t, rn_cp_iu6_i0_t3_p, rn_cp_iu6_i0_t3_a, rn_cp_iu6_i0_btb_entry,
      rn_cp_iu6_i0_btb_hist
    )
    we1 <= rn_cp_iu6_i1_vld
    wa1 <= rn_cp_iu6_i1_itag
    di1 <= cat(
      rn_cp_iu6_i1_ifar, br_val_i1, bcctr_i1, bclr_i1, bta_i1, rfi_i1, rfgi_i1, rfci_i1, rfmci_i1,
      ivax_i1, (sc_i1 | sc_hyp_i1), mtiar_i1, rollover_i1, is_csync_i1, is_isync_i1,
      rn_cp_iu6_i1_bh_update, rn_cp_iu6_i1_bh0_hist, rn_cp_iu6_i1_bh1_hist, rn_cp_iu6_i1_bh2_hist,
      rn_cp_iu6_i1_gshare, rn_cp_iu6_i1_ls_ptr, rn_cp_iu6_i1_isram, cp_i1_lk, cp_i1_bh, cp_i1_getnia,
      cp_i1_ld, cp_i1_st, cp_i1_epid, rn_cp_iu6_i1_ucode, rn_cp_iu6_i1_type_fp, rn_cp_iu6_i1_type_ap,
      rn_cp_iu6_i1_type_spv, rn_cp_iu6_i1_type_st, attn_i1, rn_cp_iu6_i1_fuse_nop, icmp_block_i1,
      nonspec_i1, rn_cp_iu6_i1_t1_v, rn_cp_iu6_i1_t1_t, rn_cp_iu6_i1_t1_p, rn_cp_iu6_i1_t1_a,
      rn_cp_iu6_i1_t2_v, rn_cp_iu6_i1_t2_t, rn_cp_iu6_i1_t2_p, rn_cp_iu6_i1_t2_a, rn_cp_iu6_i1_t3_v,
      rn_cp_iu6_i1_t3_t, rn_cp_iu6_i1_t3_p, rn_cp_iu6_i1_t3_a, rn_cp_iu6_i1_btb_entry,
      rn_cp_iu6_i1_btb_hist
    )
    cp2_i0_ifar <= do0[142..123]
    cp2_i0_bp_val <= do0[122]
    cp2_i0_bp_bcctr <= do0[121]
    cp2_i0_bp_bclr <= do0[120]
    cp2_i0_bp_bta <= do0[119..100]
    cp2_i0_rfi <= do0[99]
    cp2_i0_rfgi <= do0[98]
    cp2_i0_rfci <= do0[97]
    cp2_i0_rfmci <= do0[96]
    cp2_i0_ivax <= do0[95]
    cp2_i0_sc <= do0[94]
    cp2_i0_mtiar <= do0[93]
    cp2_i0_rollover <= do0[92]
    cp2_i0_is_csync <= do0[91]
    cp2_i0_is_isync <= do0[90]
    cp2_i0_bh_update <= do0[89]
    cp2_i0_bh0_hist <= do0[88..87]
    cp2_i0_bh1_hist <= do0[86..85]
    cp2_i0_bh2_hist <= do0[84..83]
    cp2_i0_gshare <= do0[82..73]
    cp2_i0_ls_ptr <= do0[72..70]
    cp2_i0_isram <= do0[69]
    cp2_i0_lk <= do0[68]
    cp2_i0_bh <= do0[67..66]
    cp2_i0_getnia <= do0[65]
    cp2_i0_ld <= do0[64]
    cp2_i0_st <= do0[63]
    cp2_i0_epid <= do0[62]
    cp2_i0_ucode <= do0[61..59]
    cp2_i0_type_fp <= do0[58]
    cp2_i0_type_ap <= do0[57]
    cp2_i0_type_spv <= do0[56]
    cp2_i0_type_st <= do0[55]
    cp2_i0_attn <= do0[54]
    cp2_i0_fuse_nop <= do0[53]
    cp2_i0_icmp_block <= do0[52]
    cp2_i0_nonspec <= do0[51]
    cp2_i0_t1_v <= do0[50]
    cp2_i0_t1_t <= do0[49..47]
    cp2_i0_t1_p <= do0[46..41]
    cp2_i0_t1_a <= do0[40..35]
    cp2_i0_t2_v <= do0[34]
    cp2_i0_t2_t <= do0[33..31]
    cp2_i0_t2_p <= do0[30..25]
    cp2_i0_t2_a <= do0[24..19]
    cp2_i0_t3_v <= do0[18]
    cp2_i0_t3_t <= do0[17..15]
    cp2_i0_t3_p <= do0[14..9]
    cp2_i0_t3_a <= do0[8..3]
    cp2_i0_btb_entry <= do0[2]
    cp2_i0_btb_hist <= do0[1..0]
    cp2_i1_ifar <= do1[142..123]
    cp2_i1_bp_val <= do1[122]
    cp2_i1_bp_bcctr <= do1[121]
    cp2_i1_bp_bclr <= do1[120]
    cp2_i1_bp_bta <= do1[119..100]
    cp2_i1_rfi <= do1[99]
    cp2_i1_rfgi <= do1[98]
    cp2_i1_rfci <= do1[97]
    cp2_i1_rfmci <= do1[96]
    cp2_i1_ivax <= do1[95]
    cp2_i1_sc <= do1[94]
    cp2_i1_mtiar <= do1[93]
    cp2_i1_rollover <= do1[92]
    cp2_i1_is_csync <= do1[91]
    cp2_i1_is_isync <= do1[90]
    cp2_i1_bh_update <= do1[89]
    cp2_i1_bh0_hist <= do1[88..87]
    cp2_i1_bh1_hist <= do1[86..85]
    cp2_i1_bh2_hist <= do1[84..83]
    cp2_i1_gshare <= do1[82..73]
    cp2_i1_ls_ptr <= do1[72..70]
    cp2_i1_isram <= do1[69]
    cp2_i1_lk <= do1[68]
    cp2_i1_bh <= do1[67..66]
    cp2_i1_getnia <= do1[65]
    cp2_i1_ld <= do1[64]
    cp2_i1_st <= do1[63]
    cp2_i1_epid <= do1[62]
    cp2_i1_ucode <= do1[61..59]
    cp2_i1_type_fp <= do1[58]
    cp2_i1_type_ap <= do1[57]
    cp2_i1_type_spv <= do1[56]
    cp2_i1_type_st <= do1[55]
    cp2_i1_attn <= do1[54]
    cp2_i1_fuse_nop <= do1[53]
    cp2_i1_icmp_block <= do1[52]
    cp2_i1_nonspec <= do1[51]
    cp2_i1_t1_v <= do1[50]
    cp2_i1_t1_t <= do1[49..47]
    cp2_i1_t1_p <= do1[46..41]
    cp2_i1_t1_a <= do1[40..35]
    cp2_i1_t2_v <= do1[34]
    cp2_i1_t2_t <= do1[33..31]
    cp2_i1_t2_p <= do1[30..25]
    cp2_i1_t2_a <= do1[24..19]
    cp2_i1_t3_v <= do1[18]
    cp2_i1_t3_t <= do1[17..15]
    cp2_i1_t3_p <= do1[14..9]
    cp2_i1_t3_a <= do1[8..3]
    cp2_i1_btb_entry <= do1[2]
    cp2_i1_btb_hist <= do1[1..0]
    cp_rn_i0_v <= cp2_i0_completed
    cp_rn_i0_axu_exception_val <= cp2_i0_axu_exception_val
    cp_rn_i0_axu_exception <= cp2_i0_axu_exception
    cp_rn_i0_t1_v <= (cp2_i0_t1_v & cp2_i0_completed)
    cp_rn_i0_t1_t <= cp2_i0_t1_t
    cp_rn_i0_t1_p <= cp2_i0_t1_p
    cp_rn_i0_t1_a <= cp2_i0_t1_a
    cp_rn_i0_t2_v <= (cp2_i0_t2_v & cp2_i0_completed)
    cp_rn_i0_t2_t <= cp2_i0_t2_t
    cp_rn_i0_t2_p <= cp2_i0_t2_p
    cp_rn_i0_t2_a <= cp2_i0_t2_a
    cp_rn_i0_t3_v <= (cp2_i0_t3_v & cp2_i0_completed)
    cp_rn_i0_t3_t <= cp2_i0_t3_t
    cp_rn_i0_t3_p <= cp2_i0_t3_p
    cp_rn_i0_t3_a <= cp2_i0_t3_a
    cp_rn_i1_v <= cp2_i1_completed
    cp_rn_i1_axu_exception_val <= cp2_i1_axu_exception_val
    cp_rn_i1_axu_exception <= cp2_i1_axu_exception
    cp_rn_i1_t1_v <= (cp2_i1_t1_v & cp2_i1_completed)
    cp_rn_i1_t1_t <= cp2_i1_t1_t
    cp_rn_i1_t1_p <= cp2_i1_t1_p
    cp_rn_i1_t1_a <= cp2_i1_t1_a
    cp_rn_i1_t2_v <= (cp2_i1_t2_v & cp2_i1_completed)
    cp_rn_i1_t2_t <= cp2_i1_t2_t
    cp_rn_i1_t2_p <= cp2_i1_t2_p
    cp_rn_i1_t2_a <= cp2_i1_t2_a
    cp_rn_i1_t3_v <= (cp2_i1_t3_v & cp2_i1_completed)
    cp_rn_i1_t3_t <= cp2_i1_t3_t
    cp_rn_i1_t3_p <= cp2_i1_t3_p
    cp_rn_i1_t3_a <= cp2_i1_t3_a
    cp_rn_uc_credit_free <= ((cp2_i0_completed & (cp2_i0_ucode == lit(5, width: 3))) | (cp2_i1_completed & (cp2_i1_ucode == lit(5, width: 3))))
    cp_bp_val <= ((cp2_i0_bp_val & cp2_i0_completed) | (cp2_i1_bp_val & cp2_i1_completed))
    cp_bp_bcctr <= (((cp2_i0_bp_val & cp2_i0_bp_bcctr) & cp2_i0_completed) | ((cp2_i1_bp_val & cp2_i1_bp_bcctr) & cp2_i1_completed))
    cp_bp_bclr <= (((cp2_i0_bp_val & cp2_i0_bp_bclr) & cp2_i0_completed) | ((cp2_i1_bp_val & cp2_i1_bp_bclr) & cp2_i1_completed))
    cp_bp_br_pred <= (((cp2_i0_bp_val & cp2_i0_bp_pred) & cp2_i0_completed) | ((cp2_i1_bp_val & cp2_i1_bp_pred) & cp2_i1_completed))
    cp_bp_br_taken <= (((cp2_i0_bp_val & cp2_i0_br_pred) & cp2_i0_completed) | ((cp2_i1_bp_val & cp2_i1_br_pred) & cp2_i1_completed))
    cp_bp_ifar <= (((cp2_i0_bp_val & cp2_i0_completed).replicate(20) & cp2_i0_ifar) | ((cp2_i1_bp_val & cp2_i1_completed).replicate(20) & cp2_i1_ifar))
    cp_bp_bh0_hist <= (((cp2_i0_bp_val & cp2_i0_completed).replicate(2) & cp2_i0_bh0_hist) | ((cp2_i1_bp_val & cp2_i1_completed).replicate(2) & cp2_i1_bh0_hist))
    cp_bp_bh1_hist <= (((cp2_i0_bp_val & cp2_i0_completed).replicate(2) & cp2_i0_bh1_hist) | ((cp2_i1_bp_val & cp2_i1_completed).replicate(2) & cp2_i1_bh1_hist))
    cp_bp_bh2_hist <= (((cp2_i0_bp_val & cp2_i0_completed).replicate(2) & cp2_i0_bh2_hist) | ((cp2_i1_bp_val & cp2_i1_completed).replicate(2) & cp2_i1_bh2_hist))
    cp_bp_bh_update <= (((cp2_i0_bp_val & cp2_i0_bh_update) & cp2_i0_completed) | ((cp2_i1_bp_val & cp2_i1_bh_update) & cp2_i1_completed))
    cp_bp_lk <= (((cp2_i0_bp_val & cp2_i0_lk) & cp2_i0_completed) | ((cp2_i1_bp_val & cp2_i1_lk) & cp2_i1_completed))
    cp_bp_bh <= (((cp2_i0_bp_val & cp2_i0_completed).replicate(2) & cp2_i0_bh) | ((cp2_i1_bp_val & cp2_i1_completed).replicate(2) & cp2_i1_bh))
    cp_bp_gshare <= (((cp2_i0_bp_val & cp2_i0_completed).replicate(10) & cp2_i0_gshare) | ((cp2_i1_bp_val & cp2_i1_completed).replicate(10) & cp2_i1_gshare))
    cp_bp_ls_ptr <= (((cp2_i0_bp_val & cp2_i0_completed).replicate(3) & cp2_i0_ls_ptr) | ((cp2_i1_bp_val & cp2_i1_completed).replicate(3) & cp2_i1_ls_ptr))
    cp_bp_ctr <= (((cp2_i0_bp_val & cp2_i0_completed).replicate(20) & cp2_i0_bta) | ((cp2_i1_bp_val & cp2_i1_completed).replicate(20) & cp2_i1_bta))
    cp_bp_btb_entry <= (((cp2_i0_bp_val & cp2_i0_btb_entry) & cp2_i0_completed) | ((cp2_i1_bp_val & cp2_i1_btb_entry) & cp2_i1_completed))
    cp_bp_btb_hist <= (((cp2_i0_bp_val & cp2_i0_completed).replicate(2) & cp2_i0_btb_hist) | ((cp2_i1_bp_val & cp2_i1_completed).replicate(2) & cp2_i1_btb_hist))
    cp_is_csync <= ((cp2_i0_completed & cp2_i0_is_csync) | (cp2_i1_completed & cp2_i1_is_csync))
    cp_is_isync <= ((cp2_i0_completed & cp2_i0_is_isync) | (cp2_i1_completed & cp2_i1_is_isync))
    cp_bp_getnia <= (((cp2_i0_bp_val & cp2_i0_getnia) & cp2_i0_completed) | ((cp2_i1_bp_val & cp2_i1_getnia) & cp2_i1_completed))
    cp_dis_ivax <= ((cp2_i0_completed & cp2_i0_ivax) | (cp2_i1_completed & cp2_i0_ivax))
    cp_bp_group <= ((cp2_i0_completed & (cp2_i0_ifar[1..0] == lit(3, width: 2))) | (cp2_i1_completed & (cp2_i1_ifar[1..0] == lit(3, width: 2))))
    completion0 <= cat(cp2_i0_completed, cp2_i0_ifar, iu_lq_i0_completed_itag)
    completion1 <= cat(cp2_i1_completed, cp2_i1_ifar, iu_lq_i1_completed_itag)
    iuq_cpl_ctrl_axu1_iu_n_np1_flush <= lit(0, width: 1)
    sov <= xer_cp_p_latch_scout
    perv_2to1_reg_din <= cat(func_sl_thold_2, func_slp_sl_thold_2, sg_2)
    sg_1 <= perv_2to1_reg_q[0]
    func_slp_sl_thold_1 <= perv_2to1_reg_q[1]
    func_sl_thold_1 <= perv_2to1_reg_q[2]
    perv_1to0_reg_din <= cat(func_sl_thold_1, func_slp_sl_thold_1, sg_1)
    sg_0 <= perv_1to0_reg_q[0]
    func_slp_sl_thold_0 <= perv_1to0_reg_q[1]
    func_sl_thold_0 <= perv_1to0_reg_q[2]
    bta_bd_i0_0_0 <= rn_cp_iu6_i0_instr[2]
    bta_bd_i0_1_1 <= rn_cp_iu6_i0_instr[3]
    bta_bd_i0_2_2 <= rn_cp_iu6_i0_instr[4]
    bta_bd_i0_3_3 <= rn_cp_iu6_i0_instr[5]
    bta_bd_i0_4_4 <= rn_cp_iu6_i0_instr[6]
    bta_bd_i0_5_5 <= rn_cp_iu6_i0_instr[7]
    bta_bd_i0_6_6 <= rn_cp_iu6_i0_instr[8]
    bta_bd_i0_7_7 <= rn_cp_iu6_i0_instr[9]
    bta_bd_i0_8_8 <= rn_cp_iu6_i0_instr[10]
    bta_bd_i0_9_9 <= rn_cp_iu6_i0_instr[11]
    bta_bd_i0_10_10 <= rn_cp_iu6_i0_instr[12]
    bta_bd_i0_11_11 <= rn_cp_iu6_i0_instr[13]
    bta_bd_i0_12_12 <= rn_cp_iu6_i0_instr[14]
    bta_bd_i0_13_13 <= rn_cp_iu6_i0_instr[15]
    bta_bd_i0_14_14 <= rn_cp_iu6_i0_instr[15]
    bta_bd_i0_15_15 <= rn_cp_iu6_i0_instr[15]
    bta_bd_i0_16_16 <= rn_cp_iu6_i0_instr[15]
    bta_bd_i0_17_17 <= rn_cp_iu6_i0_instr[15]
    bta_bd_i0_18_18 <= rn_cp_iu6_i0_instr[15]
    bta_bd_i0_19_19 <= rn_cp_iu6_i0_instr[15]
    bta_bd_i0 <= cat(
      bta_bd_i0_19_19, bta_bd_i0_18_18, bta_bd_i0_17_17, bta_bd_i0_16_16, bta_bd_i0_15_15,
      bta_bd_i0_14_14, bta_bd_i0_13_13, bta_bd_i0_12_12, bta_bd_i0_11_11, bta_bd_i0_10_10,
      bta_bd_i0_9_9, bta_bd_i0_8_8, bta_bd_i0_7_7, bta_bd_i0_6_6, bta_bd_i0_5_5, bta_bd_i0_4_4,
      bta_bd_i0_3_3, bta_bd_i0_2_2, bta_bd_i0_1_1, bta_bd_i0_0_0
    )
    bta_li_i0_0_0 <= rn_cp_iu6_i0_instr[2]
    bta_li_i0_1_1 <= rn_cp_iu6_i0_instr[3]
    bta_li_i0_2_2 <= rn_cp_iu6_i0_instr[4]
    bta_li_i0_3_3 <= rn_cp_iu6_i0_instr[5]
    bta_li_i0_4_4 <= rn_cp_iu6_i0_instr[6]
    bta_li_i0_5_5 <= rn_cp_iu6_i0_instr[7]
    bta_li_i0_6_6 <= rn_cp_iu6_i0_instr[8]
    bta_li_i0_7_7 <= rn_cp_iu6_i0_instr[9]
    bta_li_i0_8_8 <= rn_cp_iu6_i0_instr[10]
    bta_li_i0_9_9 <= rn_cp_iu6_i0_instr[11]
    bta_li_i0_10_10 <= rn_cp_iu6_i0_instr[12]
    bta_li_i0_11_11 <= rn_cp_iu6_i0_instr[13]
    bta_li_i0_12_12 <= rn_cp_iu6_i0_instr[14]
    bta_li_i0_13_13 <= rn_cp_iu6_i0_instr[15]
    bta_li_i0_14_14 <= rn_cp_iu6_i0_instr[16]
    bta_li_i0_15_15 <= rn_cp_iu6_i0_instr[17]
    bta_li_i0_16_16 <= rn_cp_iu6_i0_instr[18]
    bta_li_i0_17_17 <= rn_cp_iu6_i0_instr[19]
    bta_li_i0_18_18 <= rn_cp_iu6_i0_instr[20]
    bta_li_i0_19_19 <= rn_cp_iu6_i0_instr[21]
    bta_li_i0 <= cat(
      bta_li_i0_19_19, bta_li_i0_18_18, bta_li_i0_17_17, bta_li_i0_16_16, bta_li_i0_15_15,
      bta_li_i0_14_14, bta_li_i0_13_13, bta_li_i0_12_12, bta_li_i0_11_11, bta_li_i0_10_10,
      bta_li_i0_9_9, bta_li_i0_8_8, bta_li_i0_7_7, bta_li_i0_6_6, bta_li_i0_5_5, bta_li_i0_4_4,
      bta_li_i0_3_3, bta_li_i0_2_2, bta_li_i0_1_1, bta_li_i0_0_0
    )
    bta_bd_i1_0_0 <= rn_cp_iu6_i1_instr[2]
    bta_bd_i1_1_1 <= rn_cp_iu6_i1_instr[3]
    bta_bd_i1_2_2 <= rn_cp_iu6_i1_instr[4]
    bta_bd_i1_3_3 <= rn_cp_iu6_i1_instr[5]
    bta_bd_i1_4_4 <= rn_cp_iu6_i1_instr[6]
    bta_bd_i1_5_5 <= rn_cp_iu6_i1_instr[7]
    bta_bd_i1_6_6 <= rn_cp_iu6_i1_instr[8]
    bta_bd_i1_7_7 <= rn_cp_iu6_i1_instr[9]
    bta_bd_i1_8_8 <= rn_cp_iu6_i1_instr[10]
    bta_bd_i1_9_9 <= rn_cp_iu6_i1_instr[11]
    bta_bd_i1_10_10 <= rn_cp_iu6_i1_instr[12]
    bta_bd_i1_11_11 <= rn_cp_iu6_i1_instr[13]
    bta_bd_i1_12_12 <= rn_cp_iu6_i1_instr[14]
    bta_bd_i1_13_13 <= rn_cp_iu6_i1_instr[15]
    bta_bd_i1_14_14 <= rn_cp_iu6_i1_instr[15]
    bta_bd_i1_15_15 <= rn_cp_iu6_i1_instr[15]
    bta_bd_i1_16_16 <= rn_cp_iu6_i1_instr[15]
    bta_bd_i1_17_17 <= rn_cp_iu6_i1_instr[15]
    bta_bd_i1_18_18 <= rn_cp_iu6_i1_instr[15]
    bta_bd_i1_19_19 <= rn_cp_iu6_i1_instr[15]
    bta_bd_i1 <= cat(
      bta_bd_i1_19_19, bta_bd_i1_18_18, bta_bd_i1_17_17, bta_bd_i1_16_16, bta_bd_i1_15_15,
      bta_bd_i1_14_14, bta_bd_i1_13_13, bta_bd_i1_12_12, bta_bd_i1_11_11, bta_bd_i1_10_10,
      bta_bd_i1_9_9, bta_bd_i1_8_8, bta_bd_i1_7_7, bta_bd_i1_6_6, bta_bd_i1_5_5, bta_bd_i1_4_4,
      bta_bd_i1_3_3, bta_bd_i1_2_2, bta_bd_i1_1_1, bta_bd_i1_0_0
    )
    bta_li_i1_0_0 <= rn_cp_iu6_i1_instr[2]
    bta_li_i1_1_1 <= rn_cp_iu6_i1_instr[3]
    bta_li_i1_2_2 <= rn_cp_iu6_i1_instr[4]
    bta_li_i1_3_3 <= rn_cp_iu6_i1_instr[5]
    bta_li_i1_4_4 <= rn_cp_iu6_i1_instr[6]
    bta_li_i1_5_5 <= rn_cp_iu6_i1_instr[7]
    bta_li_i1_6_6 <= rn_cp_iu6_i1_instr[8]
    bta_li_i1_7_7 <= rn_cp_iu6_i1_instr[9]
    bta_li_i1_8_8 <= rn_cp_iu6_i1_instr[10]
    bta_li_i1_9_9 <= rn_cp_iu6_i1_instr[11]
    bta_li_i1_10_10 <= rn_cp_iu6_i1_instr[12]
    bta_li_i1_11_11 <= rn_cp_iu6_i1_instr[13]
    bta_li_i1_12_12 <= rn_cp_iu6_i1_instr[14]
    bta_li_i1_13_13 <= rn_cp_iu6_i1_instr[15]
    bta_li_i1_14_14 <= rn_cp_iu6_i1_instr[16]
    bta_li_i1_15_15 <= rn_cp_iu6_i1_instr[17]
    bta_li_i1_16_16 <= rn_cp_iu6_i1_instr[18]
    bta_li_i1_17_17 <= rn_cp_iu6_i1_instr[19]
    bta_li_i1_18_18 <= rn_cp_iu6_i1_instr[20]
    bta_li_i1_19_19 <= rn_cp_iu6_i1_instr[21]
    bta_li_i1 <= cat(
      bta_li_i1_19_19, bta_li_i1_18_18, bta_li_i1_17_17, bta_li_i1_16_16, bta_li_i1_15_15,
      bta_li_i1_14_14, bta_li_i1_13_13, bta_li_i1_12_12, bta_li_i1_11_11, bta_li_i1_10_10,
      bta_li_i1_9_9, bta_li_i1_8_8, bta_li_i1_7_7, bta_li_i1_6_6, bta_li_i1_5_5, bta_li_i1_4_4,
      bta_li_i1_3_3, bta_li_i1_2_2, bta_li_i1_1_1, bta_li_i1_0_0
    )
    force_t <= lit(0, width: 1)
    thold_0_b <= lit(0, width: 1)
  end
end
