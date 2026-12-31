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
# //********************************************************************
# //*
# //* TITLE: Instruction Buffer
# //*
# //* NAME: iuq.v
# //*
# //*********************************************************************

# dev/verilog/work/iuq.v:42 (fixed configuration)
class Iuq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq"
  end

  output :completion0, width: 28
  output :completion1, width: 28
  input :clk
  input :rst
  input :pc_iu_sg_3
  input :pc_iu_fce_3
  input :pc_iu_func_slp_sl_thold_3
  input :pc_iu_func_nsl_thold_3
  input :pc_iu_cfg_slp_sl_thold_3
  input :pc_iu_regf_slp_sl_thold_3
  input :pc_iu_func_sl_thold_3
  input :pc_iu_time_sl_thold_3
  input :pc_iu_abst_sl_thold_3
  input :pc_iu_abst_slp_sl_thold_3
  input :pc_iu_repr_sl_thold_3
  input :pc_iu_ary_nsl_thold_3
  input :pc_iu_ary_slp_nsl_thold_3
  input :pc_iu_func_slp_nsl_thold_3
  input :pc_iu_bolt_sl_thold_3
  input :clkoff_b
  input :act_dis
  input :tc_ac_ccflush_dc
  input :tc_ac_scan_dis_dc_b
  input :tc_ac_scan_diag_dc
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :scan_in
  output :scan_out
  input :pc_iu_abist_dcomp_g6t_2r, width: 4
  input :pc_iu_abist_di_0, width: 4
  input :pc_iu_abist_di_g6t_2r, width: 4
  input :pc_iu_abist_ena_dc
  input :pc_iu_abist_g6t_bw, width: 2
  input :pc_iu_abist_g6t_r_wb
  input :pc_iu_abist_g8t1p_renb_0
  input :pc_iu_abist_g8t_bw_0
  input :pc_iu_abist_g8t_bw_1
  input :pc_iu_abist_g8t_dcomp, width: 4
  input :pc_iu_abist_g8t_wenb
  input :pc_iu_abist_raddr_0, width: 9
  input :pc_iu_abist_raw_dc_b
  input :pc_iu_abist_waddr_0, width: 7
  input :pc_iu_abist_wl512_comp_ena
  input :pc_iu_abist_wl128_comp_ena
  input :an_ac_lbist_ary_wrt_thru_dc
  input :an_ac_lbist_en_dc
  input :an_ac_atpg_en_dc
  input :an_ac_grffence_en_dc
  input :pc_iu_bo_enable_3
  input :pc_iu_bo_reset
  input :pc_iu_bo_unload
  input :pc_iu_bo_repair
  input :pc_iu_bo_shdata
  input :pc_iu_bo_select, width: 5
  output :iu_pc_bo_fail, width: 5
  output :iu_pc_bo_diagout, width: 5
  output :iu_pc_err_ucode_illegal
  output :iu_pc_err_icache_parity
  output :iu_pc_err_icachedir_parity
  output :iu_pc_err_icachedir_multihit
  output :iu_pc_err_ierat_multihit
  output :iu_pc_err_ierat_parity
  input :pc_iu_inj_icache_parity
  input :pc_iu_inj_icachedir_parity
  input :pc_iu_inj_icachedir_multihit
  input :pc_iu_init_reset
  input :iu_slowspr_val_in
  input :iu_slowspr_rw_in
  input :iu_slowspr_etid_in, width: 2
  input :iu_slowspr_addr_in, width: 10
  input :iu_slowspr_data_in, width: 64
  input :iu_slowspr_done_in
  output :iu_slowspr_val_out
  output :iu_slowspr_rw_out
  output :iu_slowspr_etid_out, width: 2
  output :iu_slowspr_addr_out, width: 10
  output :iu_slowspr_data_out, width: 64
  output :iu_slowspr_done_out
  input :xu_iu_msr_ucle
  input :xu_iu_msr_de
  input :xu_iu_msr_pr
  input :xu_iu_msr_is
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
  input :xu_iu_t0_dbcr0_dac1, width: 2
  input :xu_iu_t0_dbcr0_dac2, width: 2
  input :xu_iu_t0_dbcr0_dac3, width: 2
  input :xu_iu_t0_dbcr0_dac4, width: 2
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
  input :xu_iu_epcr_dgtmi
  input :xu_iu_epcr_icm
  input :xu_iu_epcr_gicm
  input :xu_iu_msrp_uclep
  input :xu_iu_hid_mmu_mode
  input :xu_iu_spr_ccr2_en_dcr
  input :xu_iu_spr_ccr2_ifrat
  input :xu_iu_spr_ccr2_ifratsc, width: 9
  input :xu_iu_spr_ccr2_ucode_dis
  input :xu_iu_xucr4_mmu_mchk
  output :iu_mm_ierat_req
  output :iu_mm_ierat_req_nonspec
  output :iu_mm_ierat_epn, width: 52
  output :iu_mm_ierat_thdid
  output :iu_mm_ierat_state, width: 4
  output :iu_mm_ierat_tid, width: 14
  output :iu_mm_ierat_flush
  output :iu_mm_perf_itlb
  input :mm_iu_ierat_rel_val, width: 5
  input :mm_iu_ierat_rel_data, width: 132
  input :mm_iu_ierat_pt_fault
  input :mm_iu_ierat_lrat_miss
  input :mm_iu_ierat_tlb_inelig
  input :mm_iu_tlb_multihit_err
  input :mm_iu_tlb_par_err
  input :mm_iu_lru_par_err
  input :mm_iu_tlb_miss
  input :mm_iu_t0_ierat_pid, width: 14
  input :mm_iu_t0_ierat_mmucr0, width: 20
  output :iu_mm_ierat_mmucr0, width: 18
  output :iu_mm_ierat_mmucr0_we
  input :mm_iu_ierat_mmucr1, width: 9
  output :iu_mm_ierat_mmucr1, width: 4
  output :iu_mm_ierat_mmucr1_we
  input :mm_iu_ierat_snoop_coming
  input :mm_iu_ierat_snoop_val
  input :mm_iu_ierat_snoop_attr, width: 26
  input :mm_iu_ierat_snoop_vpn, width: 52
  output :iu_mm_ierat_snoop_ack
  output :iu_mm_hold_ack
  input :mm_iu_hold_req
  input :mm_iu_flush_req
  input :mm_iu_hold_done
  output :iu_mm_bus_snoop_hold_ack
  input :mm_iu_bus_snoop_hold_req
  input :mm_iu_bus_snoop_hold_done
  input :mm_iu_tlbi_complete
  input :mm_iu_tlbwe_binv
  output :cp_mm_except_taken_t0, width: 6
  input :an_ac_back_inv
  input :an_ac_back_inv_addr, width: 36
  input :an_ac_back_inv_target
  output :iu_lq_request
  output :iu_lq_ctag, width: 2
  output :iu_lq_ra, width: 38
  output :iu_lq_wimge, width: 5
  output :iu_lq_userdef, width: 4
  input :an_ac_reld_data_vld
  input :an_ac_reld_core_tag, width: 5
  input :an_ac_reld_qw, width: 2
  input :an_ac_reld_data, width: 128
  input :an_ac_reld_ecc_err
  input :an_ac_reld_ecc_err_ue
  output :iu_mm_lmq_empty
  output :iu_xu_icache_quiesce
  output :iu_pc_icache_quiesce
  output :iu_pc_err_btb_parity
  output :iu_rv_iu6_t0_i0_vld
  output :iu_rv_iu6_t0_i0_act
  output :iu_rv_iu6_t0_i0_itag, width: 7
  output :iu_rv_iu6_t0_i0_ucode, width: 3
  output :iu_rv_iu6_t0_i0_ucode_cnt, width: 3
  output :iu_rv_iu6_t0_i0_2ucode
  output :iu_rv_iu6_t0_i0_rte_lq
  output :iu_rv_iu6_t0_i0_rte_sq
  output :iu_rv_iu6_t0_i0_rte_fx0
  output :iu_rv_iu6_t0_i0_rte_fx1
  output :iu_rv_iu6_t0_i0_rte_axu0
  output :iu_rv_iu6_t0_i0_rte_axu1
  output :iu_rv_iu6_t0_i0_ord
  output :iu_rv_iu6_t0_i0_cord
  output :iu_rv_iu6_t0_i0_bta_val
  output :iu_rv_iu6_t0_i0_fusion, width: 20
  output :iu_rv_iu6_t0_i0_spec
  output :iu_rv_iu6_t0_i0_isload
  output :iu_rv_iu6_t0_i0_isstore
  output :iu_rv_iu6_t0_i0_instr, width: 32
  output :iu_rv_iu6_t0_i0_ifar, width: 20
  output :iu_rv_iu6_t0_i0_bta, width: 20
  output :iu_rv_iu6_t0_i0_br_pred
  output :iu_rv_iu6_t0_i0_bh_update
  output :iu_rv_iu6_t0_i0_gshare, width: 18
  output :iu_rv_iu6_t0_i0_ls_ptr, width: 3
  output :iu_rv_iu6_t0_i0_ilat, width: 4
  output :iu_rv_iu6_t0_i0_t1_v
  output :iu_rv_iu6_t0_i0_t1_t, width: 3
  output :iu_rv_iu6_t0_i0_t1_p, width: 6
  output :iu_rv_iu6_t0_i0_t2_v
  output :iu_rv_iu6_t0_i0_t2_p, width: 6
  output :iu_rv_iu6_t0_i0_t2_t, width: 3
  output :iu_rv_iu6_t0_i0_t3_v
  output :iu_rv_iu6_t0_i0_t3_p, width: 6
  output :iu_rv_iu6_t0_i0_t3_t, width: 3
  output :iu_rv_iu6_t0_i0_s1_v
  output :iu_rv_iu6_t0_i0_s1_a, width: 6
  output :iu_rv_iu6_t0_i0_s1_p, width: 6
  output :iu_rv_iu6_t0_i0_s1_itag, width: 7
  output :iu_rv_iu6_t0_i0_s1_t, width: 3
  output :iu_rv_iu6_t0_i0_s2_v
  output :iu_rv_iu6_t0_i0_s2_a, width: 6
  output :iu_rv_iu6_t0_i0_s2_p, width: 6
  output :iu_rv_iu6_t0_i0_s2_itag, width: 7
  output :iu_rv_iu6_t0_i0_s2_t, width: 3
  output :iu_rv_iu6_t0_i0_s3_v
  output :iu_rv_iu6_t0_i0_s3_a, width: 6
  output :iu_rv_iu6_t0_i0_s3_p, width: 6
  output :iu_rv_iu6_t0_i0_s3_itag, width: 7
  output :iu_rv_iu6_t0_i0_s3_t, width: 3
  output :iu_rv_iu6_t0_i1_vld
  output :iu_rv_iu6_t0_i1_act
  output :iu_rv_iu6_t0_i1_itag, width: 7
  output :iu_rv_iu6_t0_i1_ucode, width: 3
  output :iu_rv_iu6_t0_i1_ucode_cnt, width: 3
  output :iu_rv_iu6_t0_i1_rte_lq
  output :iu_rv_iu6_t0_i1_rte_sq
  output :iu_rv_iu6_t0_i1_rte_fx0
  output :iu_rv_iu6_t0_i1_rte_fx1
  output :iu_rv_iu6_t0_i1_rte_axu0
  output :iu_rv_iu6_t0_i1_rte_axu1
  output :iu_rv_iu6_t0_i1_ord
  output :iu_rv_iu6_t0_i1_cord
  output :iu_rv_iu6_t0_i1_bta_val
  output :iu_rv_iu6_t0_i1_fusion, width: 20
  output :iu_rv_iu6_t0_i1_spec
  output :iu_rv_iu6_t0_i1_isload
  output :iu_rv_iu6_t0_i1_isstore
  output :iu_rv_iu6_t0_i1_instr, width: 32
  output :iu_rv_iu6_t0_i1_ifar, width: 20
  output :iu_rv_iu6_t0_i1_bta, width: 20
  output :iu_rv_iu6_t0_i1_br_pred
  output :iu_rv_iu6_t0_i1_bh_update
  output :iu_rv_iu6_t0_i1_gshare, width: 18
  output :iu_rv_iu6_t0_i1_ls_ptr, width: 3
  output :iu_rv_iu6_t0_i1_ilat, width: 4
  output :iu_rv_iu6_t0_i1_t1_v
  output :iu_rv_iu6_t0_i1_t1_t, width: 3
  output :iu_rv_iu6_t0_i1_t1_p, width: 6
  output :iu_rv_iu6_t0_i1_t2_v
  output :iu_rv_iu6_t0_i1_t2_p, width: 6
  output :iu_rv_iu6_t0_i1_t2_t, width: 3
  output :iu_rv_iu6_t0_i1_t3_v
  output :iu_rv_iu6_t0_i1_t3_p, width: 6
  output :iu_rv_iu6_t0_i1_t3_t, width: 3
  output :iu_rv_iu6_t0_i1_s1_v
  output :iu_rv_iu6_t0_i1_s1_a, width: 6
  output :iu_rv_iu6_t0_i1_s1_p, width: 6
  output :iu_rv_iu6_t0_i1_s1_itag, width: 7
  output :iu_rv_iu6_t0_i1_s1_t, width: 3
  output :iu_rv_iu6_t0_i1_s1_dep_hit
  output :iu_rv_iu6_t0_i1_s2_v
  output :iu_rv_iu6_t0_i1_s2_a, width: 6
  output :iu_rv_iu6_t0_i1_s2_p, width: 6
  output :iu_rv_iu6_t0_i1_s2_itag, width: 7
  output :iu_rv_iu6_t0_i1_s2_t, width: 3
  output :iu_rv_iu6_t0_i1_s2_dep_hit
  output :iu_rv_iu6_t0_i1_s3_v
  output :iu_rv_iu6_t0_i1_s3_a, width: 6
  output :iu_rv_iu6_t0_i1_s3_p, width: 6
  output :iu_rv_iu6_t0_i1_s3_itag, width: 7
  output :iu_rv_iu6_t0_i1_s3_t, width: 3
  output :iu_rv_iu6_t0_i1_s3_dep_hit
  output :iu_rf_t0_xer_p, width: 4
  input :rv_iu_fx0_credit_free
  input :rv_iu_fx1_credit_free
  input :axu0_iu_credit_free
  input :axu1_iu_credit_free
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
  input :lq_iu_credit_free
  input :sq_iu_credit_free
  input :xu_iu_ucode_xer_val
  input :xu_iu_ucode_xer, width: 7
  output :iu_lq_i0_completed
  output :iu_lq_i1_completed
  output :iu_lq_t0_i0_completed_itag, width: 7
  output :iu_lq_t0_i1_completed_itag, width: 7
  output :iu_lq_recirc_val
  input :lq_iu_icbi_val
  input :lq_iu_icbi_addr, width: 36
  output :iu_lq_icbi_complete
  input :lq_iu_ici_val
  output :iu_lq_spr_iucr0_icbi_ack
  input :br_iu_execute_vld
  input :br_iu_itag, width: 7
  input :br_iu_bta, width: 62
  input :br_iu_taken
  input :br_iu_redirect
  input :br_iu_perf_events, width: 4
  input :br_iu_gshare, width: 18
  input :br_iu_ls_ptr, width: 3
  input :br_iu_ls_data, width: 20
  input :br_iu_ls_update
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
  input :xu_iu_val
  input :xu_iu_pri_val
  input :xu_iu_pri, width: 3
  input :xu_iu_is_eratre
  input :xu_iu_is_eratwe
  input :xu_iu_is_eratsx
  input :xu_iu_is_eratilx
  input :xu_iu_ws, width: 2
  input :xu_iu_ra_entry, width: 4
  input :xu_iu_rb, width: 52
  input :xu_iu_rs_data, width: 64
  output :iu_xu_ord_read_done
  output :iu_xu_ord_write_done
  output :iu_xu_ord_par_err
  output :iu_xu_ord_n_flush_req
  output :iu_xu_ex5_data, width: 64
  input :axu0_iu_execute_vld
  input :axu0_iu_itag, width: 7
  input :axu0_iu_n_flush
  input :axu0_iu_np1_flush
  input :axu0_iu_n_np1_flush
  input :axu0_iu_exception, width: 4
  input :axu0_iu_flush2ucode
  input :axu0_iu_flush2ucode_type
  input :axu0_iu_exception_val
  input :axu0_iu_async_fex
  input :axu0_iu_perf_events, width: 4
  input :axu1_iu_execute_vld
  input :axu1_iu_itag, width: 7
  input :axu1_iu_n_flush
  input :axu1_iu_np1_flush
  input :axu1_iu_exception, width: 4
  input :axu1_iu_flush2ucode
  input :axu1_iu_flush2ucode_type
  input :axu1_iu_exception_val
  input :axu1_iu_perf_events, width: 4
  output :iu_xu_stop
  input :xu_iu_run_thread
  output :iu_xu_credits_returned
  input :xu_iu_single_instr_mode
  input :xu_iu_raise_iss_pri
  output :iu_xu_quiesce
  output :iu_pc_quiesce
  output :iu_xu_rfi
  output :iu_xu_rfgi
  output :iu_xu_rfci
  output :iu_xu_rfmci
  output :iu_xu_int
  output :iu_xu_gint
  output :iu_xu_cint
  output :iu_xu_mcint
  output :iu_xu_dear_update
  output :iu_xu_t0_nia, width: 62
  output :iu_xu_t0_esr, width: 17
  output :iu_xu_t0_mcsr, width: 15
  output :iu_xu_t0_dbsr, width: 19
  output :iu_xu_t0_dear, width: 64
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
  input :pc_iu_pm_fetch_halt
  input :pc_iu_ram_instr, width: 32
  input :pc_iu_ram_instr_ext, width: 4
  input :pc_iu_ram_issue
  output :iu_pc_ram_done
  output :iu_pc_ram_interrupt
  output :iu_pc_ram_unsupported
  input :pc_iu_ram_active
  input :pc_iu_ram_flush_thread
  input :xu_iu_msrovride_enab
  input :pc_iu_stop
  input :pc_iu_step
  input :pc_iu_t0_dbg_action, width: 3
  output :iu_pc_step_done
  output :iu_pc_stop_dbg_event
  output :iu_pc_err_debug_event
  output :iu_pc_attention_instr
  output :iu_pc_err_mchk_disabled
  output :ac_an_debug_trigger
  output :cp_axu_i0_t1_v
  output :cp_axu_i1_t1_v
  output :cp_axu_t0_i0_t1_t, width: 3
  output :cp_axu_t0_i0_t1_p, width: 6
  output :cp_axu_t0_i1_t1_t, width: 3
  output :cp_axu_t0_i1_t1_p, width: 6
  output :cp_is_isync
  output :cp_is_csync
  output :cp_flush
  output :cp_t0_next_itag, width: 7
  output :cp_t0_flush_itag, width: 7
  output :cp_t0_flush_ifar, width: 62
  input :pc_iu_event_bus_enable
  input :pc_iu_event_count_mode, width: 3
  input :iu_event_bus_in, width: 4
  output :iu_event_bus_out, width: 4
  output :iu_pc_fx0_credit_ok
  output :iu_pc_fx1_credit_ok
  output :iu_pc_axu0_credit_ok
  output :iu_pc_axu1_credit_ok
  output :iu_pc_lq_credit_ok
  output :iu_pc_sq_credit_ok
  input :pc_iu_trace_bus_enable
  input :pc_iu_debug_mux1_ctrls, width: 11
  input :pc_iu_debug_mux2_ctrls, width: 11
  input :debug_bus_in, width: 32
  output :debug_bus_out, width: 32
  input :coretrace_ctrls_in, width: 4
  output :coretrace_ctrls_out, width: 4

  wire :btb_scan_in
  wire :btb_scan_out
  wire :bh0_scan_in
  wire :bh0_scan_out
  wire :bh1_scan_in
  wire :bh1_scan_out
  wire :bh2_scan_in
  wire :bh2_scan_out
  wire :bp_scan_in, width: 2
  wire :bp_scan_out, width: 2
  wire :slice_scan_in, width: 8
  wire :slice_scan_out, width: 8
  wire :cp_scan_in, width: 2
  wire :cp_scan_out, width: 2
  wire :func_scan_in
  wire :func_scan_out
  wire :ac_ccfg_scan_in
  wire :ac_ccfg_scan_out
  wire :time_scan_in
  wire :time_scan_out
  wire :repr_scan_in
  wire :repr_scan_out
  wire :abst_scan_in, width: 3
  wire :abst_scan_out, width: 3
  wire :regf_scan_in, width: 5
  wire :regf_scan_out, width: 5
  wire :uc_scan_in
  wire :uc_scan_out
  wire :ram_scan_in
  wire :ram_scan_out
  wire :dbg1_scan_in
  wire :dbg1_scan_out
  wire :cp_async_block
  wire :cp_ic_is_isync
  wire :cp_ic_is_csync
  wire :iu2_0_bh0_rd_data, width: 2
  wire :iu2_1_bh0_rd_data, width: 2
  wire :iu2_2_bh0_rd_data, width: 2
  wire :iu2_3_bh0_rd_data, width: 2
  wire :iu2_0_bh1_rd_data, width: 2
  wire :iu2_1_bh1_rd_data, width: 2
  wire :iu2_2_bh1_rd_data, width: 2
  wire :iu2_3_bh1_rd_data, width: 2
  wire :iu2_0_bh2_rd_data
  wire :iu2_1_bh2_rd_data
  wire :iu2_2_bh2_rd_data
  wire :iu2_3_bh2_rd_data
  wire :iu0_bh0_rd_addr, width: 10
  wire :iu0_bh1_rd_addr, width: 10
  wire :iu0_bh2_rd_addr, width: 9
  wire :iu0_bh0_rd_act
  wire :iu0_bh1_rd_act
  wire :iu0_bh2_rd_act
  wire :ex5_bh0_wr_data, width: 2
  wire :ex5_bh1_wr_data, width: 2
  wire :ex5_bh2_wr_data
  wire :ex5_bh0_wr_addr, width: 10
  wire :ex5_bh1_wr_addr, width: 10
  wire :ex5_bh2_wr_addr, width: 9
  wire :ex5_bh0_wr_act, width: 4
  wire :ex5_bh1_wr_act, width: 4
  wire :ex5_bh2_wr_act, width: 4
  wire :iu0_btb_rd_addr, width: 6
  wire :iu0_btb_rd_act
  wire :iu2_btb_rd_data, width: 64
  wire :ex5_btb_wr_addr, width: 6
  wire :ex5_btb_wr_act
  wire :ex5_btb_wr_data, width: 64
  wire :cp_bp_val
  wire :cp_bp_t0_ifar, width: 20
  wire :cp_bp_t0_bh0_hist, width: 2
  wire :cp_bp_t0_bh1_hist, width: 2
  wire :cp_bp_t0_bh2_hist, width: 2
  wire :cp_bp_br_pred
  wire :cp_bp_br_taken
  wire :cp_bp_bh_update
  wire :cp_bp_bcctr
  wire :cp_bp_bclr
  wire :cp_bp_getNIA
  wire :cp_bp_group
  wire :cp_bp_lk
  wire :cp_bp_t0_bh, width: 2
  wire :cp_bp_t0_ctr, width: 20
  wire :cp_bp_t0_gshare, width: 10
  wire :cp_bp_t0_ls_ptr, width: 3
  wire :cp_bp_btb_entry
  wire :cp_bp_t0_btb_hist, width: 2
  wire :ib_ic_t0_need_fetch, width: 4
  wire :bp_ib_iu3_t0_val, width: 4
  wire :bp_ib_iu3_t0_ifar, width: 20
  wire :bp_ib_iu3_t0_bta, width: 20
  wire :bp_ib_iu3_t0_0_instr, width: 70
  wire :bp_ib_iu3_t0_1_instr, width: 70
  wire :bp_ib_iu3_t0_2_instr, width: 70
  wire :bp_ib_iu3_t0_3_instr, width: 70
  wire :spr_dec_mask, width: 32
  wire :spr_dec_match, width: 32
  wire :spr_single_issue
  wire :cp_rn_empty
  wire :iu_flush
  wire :cp_iu0_flush_2ucode
  wire :cp_iu0_flush_2ucode_type
  wire :cp_iu0_flush_nonspec
  wire :ic_cp_nonspec_hit
  wire :cp_dis_ivax
  wire :cp_rn_t0_i0_v
  wire :cp_rn_t0_i0_axu_exception_val
  wire :cp_rn_t0_i0_axu_exception, width: 4
  wire :cp_rn_t0_i0_t1_v
  wire :cp_rn_t0_i0_t1_t, width: 3
  wire :cp_rn_t0_i0_t1_p, width: 6
  wire :cp_rn_t0_i0_t1_a, width: 6
  wire :cp_rn_t0_i0_t2_v
  wire :cp_rn_t0_i0_t2_t, width: 3
  wire :cp_rn_t0_i0_t2_p, width: 6
  wire :cp_rn_t0_i0_t2_a, width: 6
  wire :cp_rn_t0_i0_t3_v
  wire :cp_rn_t0_i0_t3_t, width: 3
  wire :cp_rn_t0_i0_t3_p, width: 6
  wire :cp_rn_t0_i0_t3_a, width: 6
  wire :cp_rn_t0_i1_v
  wire :cp_rn_t0_i1_axu_exception_val
  wire :cp_rn_t0_i1_axu_exception, width: 4
  wire :cp_rn_t0_i1_t1_v
  wire :cp_rn_t0_i1_t1_t, width: 3
  wire :cp_rn_t0_i1_t1_p, width: 6
  wire :cp_rn_t0_i1_t1_a, width: 6
  wire :cp_rn_t0_i1_t2_v
  wire :cp_rn_t0_i1_t2_t, width: 3
  wire :cp_rn_t0_i1_t2_p, width: 6
  wire :cp_rn_t0_i1_t2_a, width: 6
  wire :cp_rn_t0_i1_t3_v
  wire :cp_rn_t0_i1_t3_t, width: 3
  wire :cp_rn_t0_i1_t3_p, width: 6
  wire :cp_rn_t0_i1_t3_a, width: 6
  wire :rn_cp_iu6_t0_i0_vld
  wire :rn_cp_iu6_t0_i0_itag, width: 7
  wire :rn_cp_iu6_t0_i0_ucode, width: 3
  wire :rn_cp_iu6_t0_i0_fuse_nop
  wire :rn_cp_iu6_t0_i0_rte_lq
  wire :rn_cp_iu6_t0_i0_rte_sq
  wire :rn_cp_iu6_t0_i0_rte_fx0
  wire :rn_cp_iu6_t0_i0_rte_fx1
  wire :rn_cp_iu6_t0_i0_rte_axu0
  wire :rn_cp_iu6_t0_i0_rte_axu1
  wire :rn_cp_iu6_t0_i0_ifar, width: 20
  wire :rn_cp_iu6_t0_i0_bta, width: 20
  wire :rn_cp_iu6_t0_i0_isram
  wire :rn_cp_iu6_t0_i0_instr, width: 32
  wire :rn_cp_iu6_t0_i0_valop
  wire :rn_cp_iu6_t0_i0_error, width: 3
  wire :rn_cp_iu6_t0_i0_br_pred
  wire :rn_cp_iu6_t0_i0_bh_update
  wire :rn_cp_iu6_t0_i0_bh0_hist, width: 2
  wire :rn_cp_iu6_t0_i0_bh1_hist, width: 2
  wire :rn_cp_iu6_t0_i0_bh2_hist, width: 2
  wire :rn_cp_iu6_t0_i0_gshare, width: 18
  wire :rn_cp_iu6_t0_i0_ls_ptr, width: 3
  wire :rn_cp_iu6_t0_i0_match
  wire :rn_cp_iu6_t0_i0_type_fp
  wire :rn_cp_iu6_t0_i0_type_ap
  wire :rn_cp_iu6_t0_i0_type_spv
  wire :rn_cp_iu6_t0_i0_type_st
  wire :rn_cp_iu6_t0_i0_async_block
  wire :rn_cp_iu6_t0_i0_np1_flush
  wire :rn_cp_iu6_t0_i0_t1_v
  wire :rn_cp_iu6_t0_i0_t1_t, width: 3
  wire :rn_cp_iu6_t0_i0_t1_p, width: 6
  wire :rn_cp_iu6_t0_i0_t1_a, width: 6
  wire :rn_cp_iu6_t0_i0_t2_v
  wire :rn_cp_iu6_t0_i0_t2_t, width: 3
  wire :rn_cp_iu6_t0_i0_t2_p, width: 6
  wire :rn_cp_iu6_t0_i0_t2_a, width: 6
  wire :rn_cp_iu6_t0_i0_t3_v
  wire :rn_cp_iu6_t0_i0_t3_t, width: 3
  wire :rn_cp_iu6_t0_i0_t3_p, width: 6
  wire :rn_cp_iu6_t0_i0_t3_a, width: 6
  wire :rn_cp_iu6_t0_i0_btb_entry
  wire :rn_cp_iu6_t0_i0_btb_hist, width: 2
  wire :rn_cp_iu6_t0_i0_bta_val
  wire :rn_cp_iu6_t0_i1_vld
  wire :rn_cp_iu6_t0_i1_itag, width: 7
  wire :rn_cp_iu6_t0_i1_ucode, width: 3
  wire :rn_cp_iu6_t0_i1_fuse_nop
  wire :rn_cp_iu6_t0_i1_rte_lq
  wire :rn_cp_iu6_t0_i1_rte_sq
  wire :rn_cp_iu6_t0_i1_rte_fx0
  wire :rn_cp_iu6_t0_i1_rte_fx1
  wire :rn_cp_iu6_t0_i1_rte_axu0
  wire :rn_cp_iu6_t0_i1_rte_axu1
  wire :rn_cp_iu6_t0_i1_ifar, width: 20
  wire :rn_cp_iu6_t0_i1_bta, width: 20
  wire :rn_cp_iu6_t0_i1_isram
  wire :rn_cp_iu6_t0_i1_instr, width: 32
  wire :rn_cp_iu6_t0_i1_valop
  wire :rn_cp_iu6_t0_i1_error, width: 3
  wire :rn_cp_iu6_t0_i1_br_pred
  wire :rn_cp_iu6_t0_i1_bh_update
  wire :rn_cp_iu6_t0_i1_bh0_hist, width: 2
  wire :rn_cp_iu6_t0_i1_bh1_hist, width: 2
  wire :rn_cp_iu6_t0_i1_bh2_hist, width: 2
  wire :rn_cp_iu6_t0_i1_gshare, width: 18
  wire :rn_cp_iu6_t0_i1_ls_ptr, width: 3
  wire :rn_cp_iu6_t0_i1_match
  wire :rn_cp_iu6_t0_i1_type_fp
  wire :rn_cp_iu6_t0_i1_type_ap
  wire :rn_cp_iu6_t0_i1_type_spv
  wire :rn_cp_iu6_t0_i1_type_st
  wire :rn_cp_iu6_t0_i1_async_block
  wire :rn_cp_iu6_t0_i1_np1_flush
  wire :rn_cp_iu6_t0_i1_t1_v
  wire :rn_cp_iu6_t0_i1_t1_t, width: 3
  wire :rn_cp_iu6_t0_i1_t1_p, width: 6
  wire :rn_cp_iu6_t0_i1_t1_a, width: 6
  wire :rn_cp_iu6_t0_i1_t2_v
  wire :rn_cp_iu6_t0_i1_t2_t, width: 3
  wire :rn_cp_iu6_t0_i1_t2_p, width: 6
  wire :rn_cp_iu6_t0_i1_t2_a, width: 6
  wire :rn_cp_iu6_t0_i1_t3_v
  wire :rn_cp_iu6_t0_i1_t3_t, width: 3
  wire :rn_cp_iu6_t0_i1_t3_p, width: 6
  wire :rn_cp_iu6_t0_i1_t3_a, width: 6
  wire :rn_cp_iu6_t0_i1_btb_entry
  wire :rn_cp_iu6_t0_i1_btb_hist, width: 2
  wire :rn_cp_iu6_t0_i1_bta_val
  wire :spr_ivpr, width: 52
  wire :spr_givpr, width: 52
  wire :spr_iac1, width: 62
  wire :spr_iac2, width: 62
  wire :spr_iac3, width: 62
  wire :spr_iac4, width: 62
  wire :spr_cpcr_we
  wire :spr_t0_cpcr2_fx0_cnt, width: 5
  wire :spr_t0_cpcr2_fx1_cnt, width: 5
  wire :spr_t0_cpcr2_lq_cnt, width: 5
  wire :spr_t0_cpcr2_sq_cnt, width: 5
  wire :spr_t0_cpcr3_fu0_cnt, width: 5
  wire :spr_t0_cpcr3_fu1_cnt, width: 5
  wire :spr_t0_cpcr3_cp_cnt, width: 7
  wire :spr_t0_cpcr4_fx0_cnt, width: 5
  wire :spr_t0_cpcr4_fx1_cnt, width: 5
  wire :spr_t0_cpcr4_lq_cnt, width: 5
  wire :spr_t0_cpcr4_sq_cnt, width: 5
  wire :spr_t0_cpcr5_fu0_cnt, width: 5
  wire :spr_t0_cpcr5_fu1_cnt, width: 5
  wire :spr_t0_cpcr5_cp_cnt, width: 7
  wire :spr_cpcr0_fx0_cnt, width: 5
  wire :spr_cpcr0_fx1_cnt, width: 5
  wire :spr_cpcr0_lq_cnt, width: 5
  wire :spr_cpcr0_sq_cnt, width: 5
  wire :spr_cpcr1_fu0_cnt, width: 5
  wire :spr_cpcr1_fu1_cnt, width: 5
  wire :spr_high_pri_mask
  wire :spr_med_pri_mask
  wire :spr_t0_low_pri_count, width: 6
  wire :cp_rn_uc_credit_free
  wire :dp_cp_hold_req
  wire :dp_cp_bus_snoop_hold_req
  wire :iu_spr_eheir_update
  wire :iu_spr_t0_eheir, width: 32
  wire :iu_au_t0_config_iucr, width: 8
  wire :ib_uc_rdy
  wire :uc_ib_iu3_t0_invalid, width: 4
  wire :uc_ib_t0_val, width: 2
  wire :uc_ib_done
  wire :uc_ib_iu3_flush_all
  wire :uc_ib_t0_instr0, width: 32
  wire :uc_ib_t0_instr1, width: 32
  wire :uc_ib_t0_ifar0, width: 20
  wire :uc_ib_t0_ifar1, width: 20
  wire :uc_ib_t0_ext0, width: 4
  wire :uc_ib_t0_ext1, width: 4
  wire :iu_pc_ram_done_int
  wire :ib_rm_rdy
  wire :rm_ib_iu3_val
  wire :rm_ib_iu3_instr, width: 36
  wire :cp_flush_internal
  wire :iu_xu_stop_internal
  wire :cp_t0_flush_ifar_internal, width: 62
  wire :iu_mm_bus_snoop_hold_ack_int
  wire :cp_flush_into_uc
  wire :cp_uc_t0_flush_ifar, width: 19
  wire :cp_uc_np1_flush
  wire :g8t_clkoff_b
  wire :g8t_d_mode
  wire :g8t_delay_lclkr, width: 5
  wire :g8t_mpw1_b, width: 5
  wire :g8t_mpw2_b
  wire :g6t_clkoff_b
  wire :g6t_act_dis
  wire :g6t_d_mode
  wire :g6t_delay_lclkr, width: 4
  wire :g6t_mpw1_b, width: 5
  wire :g6t_mpw2_b
  wire :cam_clkoff_b
  wire :cam_act_dis
  wire :cam_d_mode
  wire :cam_delay_lclkr, width: 5
  wire :cam_mpw1_b, width: 5
  wire :cam_mpw2_b
  wire :mm_iu_reload_hit
  wire :ifetch_debug_bus_out, width: 32
  wire :ifetch_coretrace_ctrls_out, width: 4
  wire :slice_ic_t0_perf_events, width: 21
  wire :spr_cp_perf_event_mux_ctrls, width: 32
  wire :tidn
  wire :tiup
  wire :cp_ib_iu4_hold
  wire :iu_lq_t0_i0_completed_itag_int, width: 7
  wire :iu_lq_t0_i1_completed_itag_int, width: 7
  wire :pc_iu_func_slp_sl_thold_2
  wire :pc_iu_func_nsl_thold_2
  wire :pc_iu_cfg_slp_sl_thold_2
  wire :pc_iu_regf_slp_sl_thold_2
  wire :pc_iu_func_sl_thold_2
  wire :pc_iu_time_sl_thold_2
  wire :pc_iu_abst_sl_thold_2
  wire :pc_iu_abst_slp_sl_thold_2
  wire :pc_iu_repr_sl_thold_2
  wire :pc_iu_ary_nsl_thold_2
  wire :pc_iu_ary_slp_nsl_thold_2
  wire :pc_iu_func_slp_nsl_thold_2
  wire :pc_iu_bolt_sl_thold_2
  wire :pc_iu_sg_2
  wire :pc_iu_fce_2
  wire :event_bus_in, width: 8
  wire :event_bus_out, width: 8
  wire :vdd
  wire :gnd
  wire :iuq_btb0_data_in, width: 43
  wire :iuq_btb0_data_out, width: 43
  wire :iuq_ifetch0_pc_iu_bo_select, width: 4
  wire :iuq_ifetch0_iu_pc_bo_fail, width: 4
  wire :iuq_ifetch0_iu_pc_bo_diagout, width: 4
  wire :iuq_ifetch0_event_bus_in, width: 4
  wire :iuq_ifetch0_event_bus_out, width: 4
  wire :bht0_time_scan_in
  wire :bht0_abst_scan_in
  wire :bht0_repr_scan_in
  wire :bht0_pc_iu_abist_raddr_0, width: 7
  wire :bht0_pc_iu_bo_select
  wire :bht1_time_scan_in
  wire :bht1_abst_scan_in
  wire :bht1_repr_scan_in
  wire :bht1_pc_iu_abist_raddr_0, width: 7
  wire :bht1_pc_iu_bo_select
  wire :bht2_time_scan_in
  wire :bht2_abst_scan_in
  wire :bht2_repr_scan_in
  wire :bht2_pc_iu_abist_raddr_0, width: 7
  wire :bht2_pc_iu_bo_select
  wire :iuq_cpl_top0_event_bus_in, width: 4
  wire :iuq_cpl_top0_event_bus_out, width: 4
  wire :iuq_cpl_top0_rn_cp_iu6_t0_i0_itag, width: 6
  wire :iuq_cpl_top0_rn_cp_iu6_t0_i0_gshare, width: 10
  wire :iuq_cpl_top0_rn_cp_iu6_t0_i1_itag, width: 6
  wire :iuq_cpl_top0_rn_cp_iu6_t0_i1_gshare, width: 10
  wire :iuq_cpl_top0_cp_bp_t0_val
  wire :iuq_cpl_top0_cp_bp_t0_br_pred
  wire :iuq_cpl_top0_cp_bp_t0_br_taken
  wire :iuq_cpl_top0_cp_bp_t0_bh_update
  wire :iuq_cpl_top0_cp_bp_t0_bcctr
  wire :iuq_cpl_top0_cp_bp_t0_bclr
  wire :iuq_cpl_top0_cp_bp_t0_getnia
  wire :iuq_cpl_top0_cp_bp_t0_group
  wire :iuq_cpl_top0_cp_bp_t0_lk
  wire :iuq_cpl_top0_cp_bp_t0_btb_entry
  wire :iuq_cpl_top0_mm_iu_ierat_rel_val
  wire :iuq_cpl_top0_mm_iu_ierat_mmucr1, width: 2
  wire :perv_3to2_reg_din, width: 15
  wire :perv_3to2_reg_q, width: 15
  wire :event_bus_in_3_0, width: 4

  instance :iuq_btb0, IuqBtb
  port :gnd => [:iuq_btb0, :gnd]
  port :vdd => [:iuq_btb0, :vdd]
  port :vdd => [:iuq_btb0, :vcs]
  port :clk => [:iuq_btb0, :clk]
  port :rst => [:iuq_btb0, :rst]
  port :pc_iu_func_sl_thold_2 => [:iuq_btb0, :pc_iu_func_sl_thold_2]
  port :pc_iu_sg_2 => [:iuq_btb0, :pc_iu_sg_2]
  port :pc_iu_fce_2 => [:iuq_btb0, :pc_iu_fce_2]
  port :tc_ac_ccflush_dc => [:iuq_btb0, :tc_ac_ccflush_dc]
  port :clkoff_b => [:iuq_btb0, :clkoff_b]
  port :act_dis => [:iuq_btb0, :act_dis]
  port :d_mode => [:iuq_btb0, :d_mode]
  port :delay_lclkr => [:iuq_btb0, :delay_lclkr]
  port :mpw1_b => [:iuq_btb0, :mpw1_b]
  port :mpw2_b => [:iuq_btb0, :mpw2_b]
  port :btb_scan_in => [:iuq_btb0, :scan_in]
  port [:iuq_btb0, :scan_out] => :btb_scan_out
  port :iu0_btb_rd_act => [:iuq_btb0, :r_act]
  port :ex5_btb_wr_act => [:iuq_btb0, :w_act]
  port :iu0_btb_rd_addr => [:iuq_btb0, :r_addr]
  port :ex5_btb_wr_addr => [:iuq_btb0, :w_addr]
  port :iuq_btb0_data_in => [:iuq_btb0, :data_in]
  port [:iuq_btb0, :data_out] => :iuq_btb0_data_out
  port :pc_iu_init_reset => [:iuq_btb0, :pc_iu_init_reset]

  instance :iuq_ifetch0, IuqIfetch
  port :clk => [:iuq_ifetch0, :clk]
  port :rst => [:iuq_ifetch0, :rst]
  port :tc_ac_ccflush_dc => [:iuq_ifetch0, :tc_ac_ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:iuq_ifetch0, :tc_ac_scan_dis_dc_b]
  port :tc_ac_scan_diag_dc => [:iuq_ifetch0, :tc_ac_scan_diag_dc]
  port :pc_iu_func_sl_thold_2 => [:iuq_ifetch0, :pc_iu_func_sl_thold_2]
  port :pc_iu_func_slp_sl_thold_2 => [:iuq_ifetch0, :pc_iu_func_slp_sl_thold_2]
  port :pc_iu_func_nsl_thold_2 => [:iuq_ifetch0, :pc_iu_func_nsl_thold_2]
  port :pc_iu_cfg_slp_sl_thold_2 => [:iuq_ifetch0, :pc_iu_cfg_slp_sl_thold_2]
  port :pc_iu_regf_slp_sl_thold_2 => [:iuq_ifetch0, :pc_iu_regf_slp_sl_thold_2]
  port :pc_iu_time_sl_thold_2 => [:iuq_ifetch0, :pc_iu_time_sl_thold_2]
  port :pc_iu_abst_sl_thold_2 => [:iuq_ifetch0, :pc_iu_abst_sl_thold_2]
  port :pc_iu_abst_slp_sl_thold_2 => [:iuq_ifetch0, :pc_iu_abst_slp_sl_thold_2]
  port :pc_iu_repr_sl_thold_2 => [:iuq_ifetch0, :pc_iu_repr_sl_thold_2]
  port :pc_iu_ary_nsl_thold_2 => [:iuq_ifetch0, :pc_iu_ary_nsl_thold_2]
  port :pc_iu_ary_slp_nsl_thold_2 => [:iuq_ifetch0, :pc_iu_ary_slp_nsl_thold_2]
  port :pc_iu_func_slp_nsl_thold_2 => [:iuq_ifetch0, :pc_iu_func_slp_nsl_thold_2]
  port :pc_iu_bolt_sl_thold_2 => [:iuq_ifetch0, :pc_iu_bolt_sl_thold_2]
  port :pc_iu_sg_2 => [:iuq_ifetch0, :pc_iu_sg_2]
  port :pc_iu_fce_2 => [:iuq_ifetch0, :pc_iu_fce_2]
  port :clkoff_b => [:iuq_ifetch0, :clkoff_b]
  port :act_dis => [:iuq_ifetch0, :act_dis]
  port :delay_lclkr => [:iuq_ifetch0, :delay_lclkr]
  port :mpw1_b => [:iuq_ifetch0, :mpw1_b]
  port :g8t_clkoff_b => [:iuq_ifetch0, :g8t_clkoff_b]
  port :g8t_d_mode => [:iuq_ifetch0, :g8t_d_mode]
  port :g8t_delay_lclkr => [:iuq_ifetch0, :g8t_delay_lclkr]
  port :g8t_mpw1_b => [:iuq_ifetch0, :g8t_mpw1_b]
  port :g8t_mpw2_b => [:iuq_ifetch0, :g8t_mpw2_b]
  port :g6t_clkoff_b => [:iuq_ifetch0, :g6t_clkoff_b]
  port :g6t_act_dis => [:iuq_ifetch0, :g6t_act_dis]
  port :g6t_d_mode => [:iuq_ifetch0, :g6t_d_mode]
  port :g6t_delay_lclkr => [:iuq_ifetch0, :g6t_delay_lclkr]
  port :g6t_mpw1_b => [:iuq_ifetch0, :g6t_mpw1_b]
  port :g6t_mpw2_b => [:iuq_ifetch0, :g6t_mpw2_b]
  port :cam_clkoff_b => [:iuq_ifetch0, :cam_clkoff_b]
  port :cam_act_dis => [:iuq_ifetch0, :cam_act_dis]
  port :cam_d_mode => [:iuq_ifetch0, :cam_d_mode]
  port :cam_delay_lclkr => [:iuq_ifetch0, :cam_delay_lclkr]
  port :cam_mpw1_b => [:iuq_ifetch0, :cam_mpw1_b]
  port :cam_mpw2_b => [:iuq_ifetch0, :cam_mpw2_b]
  port :func_scan_in => [:iuq_ifetch0, :func_scan_in]
  port [:iuq_ifetch0, :func_scan_out] => :func_scan_out
  port :ac_ccfg_scan_in => [:iuq_ifetch0, :ac_ccfg_scan_in]
  port [:iuq_ifetch0, :ac_ccfg_scan_out] => :ac_ccfg_scan_out
  port :time_scan_in => [:iuq_ifetch0, :time_scan_in]
  port [:iuq_ifetch0, :time_scan_out] => :time_scan_out
  port :repr_scan_in => [:iuq_ifetch0, :repr_scan_in]
  port [:iuq_ifetch0, :repr_scan_out] => :repr_scan_out
  port :abst_scan_in => [:iuq_ifetch0, :abst_scan_in]
  port [:iuq_ifetch0, :abst_scan_out] => :abst_scan_out
  port :regf_scan_in => [:iuq_ifetch0, :regf_scan_in]
  port [:iuq_ifetch0, :regf_scan_out] => :regf_scan_out
  port [:iuq_ifetch0, :iu_pc_err_icache_parity] => :iu_pc_err_icache_parity
  port [:iuq_ifetch0, :iu_pc_err_icachedir_parity] => :iu_pc_err_icachedir_parity
  port [:iuq_ifetch0, :iu_pc_err_icachedir_multihit] => :iu_pc_err_icachedir_multihit
  port [:iuq_ifetch0, :iu_pc_err_ierat_multihit] => :iu_pc_err_ierat_multihit
  port [:iuq_ifetch0, :iu_pc_err_ierat_parity] => :iu_pc_err_ierat_parity
  port :pc_iu_inj_icache_parity => [:iuq_ifetch0, :pc_iu_inj_icache_parity]
  port :pc_iu_inj_icachedir_parity => [:iuq_ifetch0, :pc_iu_inj_icachedir_parity]
  port :pc_iu_inj_icachedir_multihit => [:iuq_ifetch0, :pc_iu_inj_icachedir_multihit]
  port :pc_iu_abist_g8t_wenb => [:iuq_ifetch0, :pc_iu_abist_g8t_wenb]
  port :pc_iu_abist_g8t1p_renb_0 => [:iuq_ifetch0, :pc_iu_abist_g8t1p_renb_0]
  port :pc_iu_abist_di_0 => [:iuq_ifetch0, :pc_iu_abist_di_0]
  port :pc_iu_abist_g8t_bw_1 => [:iuq_ifetch0, :pc_iu_abist_g8t_bw_1]
  port :pc_iu_abist_g8t_bw_0 => [:iuq_ifetch0, :pc_iu_abist_g8t_bw_0]
  port :pc_iu_abist_waddr_0 => [:iuq_ifetch0, :pc_iu_abist_waddr_0]
  port :pc_iu_abist_raddr_0 => [:iuq_ifetch0, :pc_iu_abist_raddr_0]
  port :pc_iu_abist_ena_dc => [:iuq_ifetch0, :pc_iu_abist_ena_dc]
  port :pc_iu_abist_wl128_comp_ena => [:iuq_ifetch0, :pc_iu_abist_wl128_comp_ena]
  port :pc_iu_abist_raw_dc_b => [:iuq_ifetch0, :pc_iu_abist_raw_dc_b]
  port :pc_iu_abist_g8t_dcomp => [:iuq_ifetch0, :pc_iu_abist_g8t_dcomp]
  port :pc_iu_abist_g6t_bw => [:iuq_ifetch0, :pc_iu_abist_g6t_bw]
  port :pc_iu_abist_di_g6t_2r => [:iuq_ifetch0, :pc_iu_abist_di_g6t_2r]
  port :pc_iu_abist_wl512_comp_ena => [:iuq_ifetch0, :pc_iu_abist_wl512_comp_ena]
  port :pc_iu_abist_dcomp_g6t_2r => [:iuq_ifetch0, :pc_iu_abist_dcomp_g6t_2r]
  port :pc_iu_abist_g6t_r_wb => [:iuq_ifetch0, :pc_iu_abist_g6t_r_wb]
  port :an_ac_lbist_ary_wrt_thru_dc => [:iuq_ifetch0, :an_ac_lbist_ary_wrt_thru_dc]
  port :an_ac_lbist_en_dc => [:iuq_ifetch0, :an_ac_lbist_en_dc]
  port :an_ac_atpg_en_dc => [:iuq_ifetch0, :an_ac_atpg_en_dc]
  port :an_ac_grffence_en_dc => [:iuq_ifetch0, :an_ac_grffence_en_dc]
  port :pc_iu_bo_enable_3 => [:iuq_ifetch0, :pc_iu_bo_enable_3]
  port :pc_iu_bo_reset => [:iuq_ifetch0, :pc_iu_bo_reset]
  port :pc_iu_bo_unload => [:iuq_ifetch0, :pc_iu_bo_unload]
  port :pc_iu_bo_repair => [:iuq_ifetch0, :pc_iu_bo_repair]
  port :pc_iu_bo_shdata => [:iuq_ifetch0, :pc_iu_bo_shdata]
  port :iuq_ifetch0_pc_iu_bo_select => [:iuq_ifetch0, :pc_iu_bo_select]
  port [:iuq_ifetch0, :iu_pc_bo_fail] => :iuq_ifetch0_iu_pc_bo_fail
  port [:iuq_ifetch0, :iu_pc_bo_diagout] => :iuq_ifetch0_iu_pc_bo_diagout
  port :lq_iu_icbi_val => [:iuq_ifetch0, :lq_iu_icbi_val]
  port :lq_iu_icbi_addr => [:iuq_ifetch0, :lq_iu_icbi_addr]
  port [:iuq_ifetch0, :iu_lq_icbi_complete] => :iu_lq_icbi_complete
  port :lq_iu_ici_val => [:iuq_ifetch0, :lq_iu_ici_val]
  port [:iuq_ifetch0, :iu_lq_spr_iucr0_icbi_ack] => :iu_lq_spr_iucr0_icbi_ack
  port :pc_iu_init_reset => [:iuq_ifetch0, :pc_iu_init_reset]
  port :xu_iu_val => [:iuq_ifetch0, :xu_iu_val]
  port :xu_iu_is_eratre => [:iuq_ifetch0, :xu_iu_is_eratre]
  port :xu_iu_is_eratwe => [:iuq_ifetch0, :xu_iu_is_eratwe]
  port :xu_iu_is_eratsx => [:iuq_ifetch0, :xu_iu_is_eratsx]
  port :xu_iu_is_eratilx => [:iuq_ifetch0, :xu_iu_is_eratilx]
  port :cp_ic_is_isync => [:iuq_ifetch0, :cp_is_isync]
  port :cp_ic_is_csync => [:iuq_ifetch0, :cp_is_csync]
  port :xu_iu_ws => [:iuq_ifetch0, :xu_iu_ws]
  port :xu_iu_ra_entry => [:iuq_ifetch0, :xu_iu_ra_entry]
  port :xu_iu_rb => [:iuq_ifetch0, :xu_iu_rb]
  port :xu_iu_rs_data => [:iuq_ifetch0, :xu_iu_rs_data]
  port [:iuq_ifetch0, :iu_xu_ord_read_done] => :iu_xu_ord_read_done
  port [:iuq_ifetch0, :iu_xu_ord_write_done] => :iu_xu_ord_write_done
  port [:iuq_ifetch0, :iu_xu_ord_par_err] => :iu_xu_ord_par_err
  port [:iuq_ifetch0, :iu_xu_ord_n_flush_req] => :iu_xu_ord_n_flush_req
  port :xu_iu_msr_gs => [:iuq_ifetch0, :xu_iu_msr_gs]
  port :xu_iu_msr_pr => [:iuq_ifetch0, :xu_iu_msr_pr]
  port :xu_iu_msr_is => [:iuq_ifetch0, :xu_iu_msr_is]
  port :xu_iu_hid_mmu_mode => [:iuq_ifetch0, :xu_iu_hid_mmu_mode]
  port :xu_iu_spr_ccr2_ifrat => [:iuq_ifetch0, :xu_iu_spr_ccr2_ifrat]
  port :xu_iu_spr_ccr2_ifratsc => [:iuq_ifetch0, :xu_iu_spr_ccr2_ifratsc]
  port :xu_iu_xucr4_mmu_mchk => [:iuq_ifetch0, :xu_iu_xucr4_mmu_mchk]
  port [:iuq_ifetch0, :iu_xu_ex5_data] => :iu_xu_ex5_data
  port [:iuq_ifetch0, :iu_mm_ierat_req] => :iu_mm_ierat_req
  port [:iuq_ifetch0, :iu_mm_ierat_req_nonspec] => :iu_mm_ierat_req_nonspec
  port [:iuq_ifetch0, :iu_mm_ierat_epn] => :iu_mm_ierat_epn
  port [:iuq_ifetch0, :iu_mm_ierat_thdid] => :iu_mm_ierat_thdid
  port [:iuq_ifetch0, :iu_mm_ierat_state] => :iu_mm_ierat_state
  port [:iuq_ifetch0, :iu_mm_ierat_tid] => :iu_mm_ierat_tid
  port [:iuq_ifetch0, :iu_mm_ierat_flush] => :iu_mm_ierat_flush
  port [:iuq_ifetch0, :iu_mm_perf_itlb] => :iu_mm_perf_itlb
  port :mm_iu_ierat_rel_val => [:iuq_ifetch0, :mm_iu_ierat_rel_val]
  port :mm_iu_ierat_rel_data => [:iuq_ifetch0, :mm_iu_ierat_rel_data]
  port :mm_iu_t0_ierat_pid => [:iuq_ifetch0, :mm_iu_t0_ierat_pid]
  port :mm_iu_t0_ierat_mmucr0 => [:iuq_ifetch0, :mm_iu_t0_ierat_mmucr0]
  port [:iuq_ifetch0, :iu_mm_ierat_mmucr0] => :iu_mm_ierat_mmucr0
  port [:iuq_ifetch0, :iu_mm_ierat_mmucr0_we] => :iu_mm_ierat_mmucr0_we
  port :mm_iu_ierat_mmucr1 => [:iuq_ifetch0, :mm_iu_ierat_mmucr1]
  port [:iuq_ifetch0, :iu_mm_ierat_mmucr1] => :iu_mm_ierat_mmucr1
  port [:iuq_ifetch0, :iu_mm_ierat_mmucr1_we] => :iu_mm_ierat_mmucr1_we
  port :mm_iu_ierat_snoop_coming => [:iuq_ifetch0, :mm_iu_ierat_snoop_coming]
  port :mm_iu_ierat_snoop_val => [:iuq_ifetch0, :mm_iu_ierat_snoop_val]
  port :mm_iu_ierat_snoop_attr => [:iuq_ifetch0, :mm_iu_ierat_snoop_attr]
  port :mm_iu_ierat_snoop_vpn => [:iuq_ifetch0, :mm_iu_ierat_snoop_vpn]
  port [:iuq_ifetch0, :iu_mm_ierat_snoop_ack] => :iu_mm_ierat_snoop_ack
  port :mm_iu_hold_req => [:iuq_ifetch0, :mm_iu_hold_req]
  port :mm_iu_hold_done => [:iuq_ifetch0, :mm_iu_hold_done]
  port :iu_mm_bus_snoop_hold_ack_int => [:iuq_ifetch0, :mm_iu_bus_snoop_hold_req]
  port :mm_iu_bus_snoop_hold_done => [:iuq_ifetch0, :mm_iu_bus_snoop_hold_done]
  port :pc_iu_pm_fetch_halt => [:iuq_ifetch0, :pc_iu_pm_fetch_halt]
  port :xu_iu_run_thread => [:iuq_ifetch0, :xu_iu_run_thread]
  port :iu_xu_stop_internal => [:iuq_ifetch0, :cp_ic_stop]
  port :xu_iu_msr_cm => [:iuq_ifetch0, :xu_iu_msr_cm]
  port :iu_flush => [:iuq_ifetch0, :iu_flush]
  port :br_iu_redirect => [:iuq_ifetch0, :br_iu_redirect]
  port :br_iu_bta => [:iuq_ifetch0, :br_iu_bta]
  port :cp_flush_internal => [:iuq_ifetch0, :cp_flush]
  port :cp_t0_flush_ifar_internal => [:iuq_ifetch0, :cp_iu0_t0_flush_ifar]
  port :cp_iu0_flush_2ucode => [:iuq_ifetch0, :cp_iu0_flush_2ucode]
  port :cp_iu0_flush_2ucode_type => [:iuq_ifetch0, :cp_iu0_flush_2ucode_type]
  port :cp_iu0_flush_nonspec => [:iuq_ifetch0, :cp_iu0_flush_nonspec]
  port :cp_flush_into_uc => [:iuq_ifetch0, :cp_flush_into_uc]
  port :cp_uc_np1_flush => [:iuq_ifetch0, :cp_uc_np1_flush]
  port :cp_uc_t0_flush_ifar => [:iuq_ifetch0, :cp_uc_t0_flush_ifar]
  port :cp_rn_uc_credit_free => [:iuq_ifetch0, :cp_uc_credit_free]
  port [:iuq_ifetch0, :ic_cp_nonspec_hit] => :ic_cp_nonspec_hit
  port :an_ac_back_inv => [:iuq_ifetch0, :an_ac_back_inv]
  port :an_ac_back_inv_addr => [:iuq_ifetch0, :an_ac_back_inv_addr]
  port :an_ac_back_inv_target => [:iuq_ifetch0, :an_ac_back_inv_target]
  port [:iuq_ifetch0, :iu_lq_request] => :iu_lq_request
  port [:iuq_ifetch0, :iu_lq_ctag] => :iu_lq_ctag
  port [:iuq_ifetch0, :iu_lq_ra] => :iu_lq_ra
  port [:iuq_ifetch0, :iu_lq_wimge] => :iu_lq_wimge
  port [:iuq_ifetch0, :iu_lq_userdef] => :iu_lq_userdef
  port :an_ac_reld_data_vld => [:iuq_ifetch0, :an_ac_reld_data_vld]
  port :an_ac_reld_core_tag => [:iuq_ifetch0, :an_ac_reld_core_tag]
  port :an_ac_reld_qw => [:iuq_ifetch0, :an_ac_reld_qw]
  port :an_ac_reld_data => [:iuq_ifetch0, :an_ac_reld_data]
  port :an_ac_reld_ecc_err => [:iuq_ifetch0, :an_ac_reld_ecc_err]
  port :an_ac_reld_ecc_err_ue => [:iuq_ifetch0, :an_ac_reld_ecc_err_ue]
  port :ib_ic_t0_need_fetch => [:iuq_ifetch0, :ib_ic_t0_need_fetch]
  port :cp_async_block => [:iuq_ifetch0, :cp_async_block]
  port [:iuq_ifetch0, :iu_mm_lmq_empty] => :iu_mm_lmq_empty
  port [:iuq_ifetch0, :iu_xu_icache_quiesce] => :iu_xu_icache_quiesce
  port [:iuq_ifetch0, :iu_pc_icache_quiesce] => :iu_pc_icache_quiesce
  port :iu2_0_bh0_rd_data => [:iuq_ifetch0, :iu2_0_bh0_rd_data]
  port :iu2_1_bh0_rd_data => [:iuq_ifetch0, :iu2_1_bh0_rd_data]
  port :iu2_2_bh0_rd_data => [:iuq_ifetch0, :iu2_2_bh0_rd_data]
  port :iu2_3_bh0_rd_data => [:iuq_ifetch0, :iu2_3_bh0_rd_data]
  port :iu2_0_bh1_rd_data => [:iuq_ifetch0, :iu2_0_bh1_rd_data]
  port :iu2_1_bh1_rd_data => [:iuq_ifetch0, :iu2_1_bh1_rd_data]
  port :iu2_2_bh1_rd_data => [:iuq_ifetch0, :iu2_2_bh1_rd_data]
  port :iu2_3_bh1_rd_data => [:iuq_ifetch0, :iu2_3_bh1_rd_data]
  port :iu2_0_bh2_rd_data => [:iuq_ifetch0, :iu2_0_bh2_rd_data]
  port :iu2_1_bh2_rd_data => [:iuq_ifetch0, :iu2_1_bh2_rd_data]
  port :iu2_2_bh2_rd_data => [:iuq_ifetch0, :iu2_2_bh2_rd_data]
  port :iu2_3_bh2_rd_data => [:iuq_ifetch0, :iu2_3_bh2_rd_data]
  port [:iuq_ifetch0, :iu0_bh0_rd_addr] => :iu0_bh0_rd_addr
  port [:iuq_ifetch0, :iu0_bh1_rd_addr] => :iu0_bh1_rd_addr
  port [:iuq_ifetch0, :iu0_bh2_rd_addr] => :iu0_bh2_rd_addr
  port [:iuq_ifetch0, :iu0_bh0_rd_act] => :iu0_bh0_rd_act
  port [:iuq_ifetch0, :iu0_bh1_rd_act] => :iu0_bh1_rd_act
  port [:iuq_ifetch0, :iu0_bh2_rd_act] => :iu0_bh2_rd_act
  port [:iuq_ifetch0, :ex5_bh0_wr_data] => :ex5_bh0_wr_data
  port [:iuq_ifetch0, :ex5_bh1_wr_data] => :ex5_bh1_wr_data
  port [:iuq_ifetch0, :ex5_bh2_wr_data] => :ex5_bh2_wr_data
  port [:iuq_ifetch0, :ex5_bh0_wr_addr] => :ex5_bh0_wr_addr
  port [:iuq_ifetch0, :ex5_bh1_wr_addr] => :ex5_bh1_wr_addr
  port [:iuq_ifetch0, :ex5_bh2_wr_addr] => :ex5_bh2_wr_addr
  port [:iuq_ifetch0, :ex5_bh0_wr_act] => :ex5_bh0_wr_act
  port [:iuq_ifetch0, :ex5_bh1_wr_act] => :ex5_bh1_wr_act
  port [:iuq_ifetch0, :ex5_bh2_wr_act] => :ex5_bh2_wr_act
  port [:iuq_ifetch0, :iu0_btb_rd_addr] => :iu0_btb_rd_addr
  port [:iuq_ifetch0, :iu0_btb_rd_act] => :iu0_btb_rd_act
  port :iu2_btb_rd_data => [:iuq_ifetch0, :iu2_btb_rd_data]
  port [:iuq_ifetch0, :ex5_btb_wr_addr] => :ex5_btb_wr_addr
  port [:iuq_ifetch0, :ex5_btb_wr_act] => :ex5_btb_wr_act
  port [:iuq_ifetch0, :ex5_btb_wr_data] => :ex5_btb_wr_data
  port [:iuq_ifetch0, :bp_ib_iu3_t0_val] => :bp_ib_iu3_t0_val
  port [:iuq_ifetch0, :bp_ib_iu3_t0_ifar] => :bp_ib_iu3_t0_ifar
  port [:iuq_ifetch0, :bp_ib_iu3_t0_bta] => :bp_ib_iu3_t0_bta
  port [:iuq_ifetch0, :bp_ib_iu3_t0_0_instr] => :bp_ib_iu3_t0_0_instr
  port [:iuq_ifetch0, :bp_ib_iu3_t0_1_instr] => :bp_ib_iu3_t0_1_instr
  port [:iuq_ifetch0, :bp_ib_iu3_t0_2_instr] => :bp_ib_iu3_t0_2_instr
  port [:iuq_ifetch0, :bp_ib_iu3_t0_3_instr] => :bp_ib_iu3_t0_3_instr
  port :cp_bp_val => [:iuq_ifetch0, :cp_bp_val]
  port :cp_bp_t0_ifar => [:iuq_ifetch0, :cp_bp_t0_ifar]
  port :cp_bp_t0_bh0_hist => [:iuq_ifetch0, :cp_bp_t0_bh0_hist]
  port :cp_bp_t0_bh1_hist => [:iuq_ifetch0, :cp_bp_t0_bh1_hist]
  port :cp_bp_t0_bh2_hist => [:iuq_ifetch0, :cp_bp_t0_bh2_hist]
  port :cp_bp_br_pred => [:iuq_ifetch0, :cp_bp_br_pred]
  port :cp_bp_br_taken => [:iuq_ifetch0, :cp_bp_br_taken]
  port :cp_bp_bh_update => [:iuq_ifetch0, :cp_bp_bh_update]
  port :cp_bp_bcctr => [:iuq_ifetch0, :cp_bp_bcctr]
  port :cp_bp_bclr => [:iuq_ifetch0, :cp_bp_bclr]
  port :cp_bp_getNIA => [:iuq_ifetch0, :cp_bp_getNIA]
  port :cp_bp_group => [:iuq_ifetch0, :cp_bp_group]
  port :cp_bp_lk => [:iuq_ifetch0, :cp_bp_lk]
  port :cp_bp_t0_bh => [:iuq_ifetch0, :cp_bp_t0_bh]
  port :cp_bp_t0_ctr => [:iuq_ifetch0, :cp_bp_t0_bta]
  port :cp_bp_t0_gshare => [:iuq_ifetch0, :cp_bp_t0_gshare]
  port :cp_bp_t0_ls_ptr => [:iuq_ifetch0, :cp_bp_t0_ls_ptr]
  port :cp_bp_t0_btb_hist => [:iuq_ifetch0, :cp_bp_t0_btb_hist]
  port :cp_bp_btb_entry => [:iuq_ifetch0, :cp_bp_btb_entry]
  port :br_iu_gshare => [:iuq_ifetch0, :br_iu_gshare]
  port :br_iu_ls_ptr => [:iuq_ifetch0, :br_iu_ls_ptr]
  port :br_iu_ls_data => [:iuq_ifetch0, :br_iu_ls_data]
  port :br_iu_ls_update => [:iuq_ifetch0, :br_iu_ls_update]
  port :xu_iu_msr_de => [:iuq_ifetch0, :xu_iu_msr_de]
  port :xu_iu_dbcr0_icmp => [:iuq_ifetch0, :xu_iu_dbcr0_icmp]
  port :xu_iu_dbcr0_brt => [:iuq_ifetch0, :xu_iu_dbcr0_brt]
  port :xu_iu_iac1_en => [:iuq_ifetch0, :xu_iu_iac1_en]
  port :xu_iu_iac2_en => [:iuq_ifetch0, :xu_iu_iac2_en]
  port :xu_iu_iac3_en => [:iuq_ifetch0, :xu_iu_iac3_en]
  port :xu_iu_iac4_en => [:iuq_ifetch0, :xu_iu_iac4_en]
  port :lq_iu_spr_dbcr3_ivc => [:iuq_ifetch0, :lq_iu_spr_dbcr3_ivc]
  port :xu_iu_single_instr_mode => [:iuq_ifetch0, :xu_iu_single_instr_mode]
  port :xu_iu_raise_iss_pri => [:iuq_ifetch0, :xu_iu_raise_iss_pri]
  port :bp_scan_in => [:iuq_ifetch0, :bp_scan_in]
  port [:iuq_ifetch0, :bp_scan_out] => :bp_scan_out
  port :pc_iu_ram_instr => [:iuq_ifetch0, :pc_iu_ram_instr]
  port :pc_iu_ram_instr_ext => [:iuq_ifetch0, :pc_iu_ram_instr_ext]
  port :pc_iu_ram_issue => [:iuq_ifetch0, :pc_iu_ram_issue]
  port :pc_iu_ram_active => [:iuq_ifetch0, :pc_iu_ram_active]
  port :iu_pc_ram_done_int => [:iuq_ifetch0, :iu_pc_ram_done]
  port :ib_rm_rdy => [:iuq_ifetch0, :ib_rm_rdy]
  port [:iuq_ifetch0, :rm_ib_iu3_val] => :rm_ib_iu3_val
  port [:iuq_ifetch0, :rm_ib_iu3_instr] => :rm_ib_iu3_instr
  port :ram_scan_in => [:iuq_ifetch0, :ram_scan_in]
  port [:iuq_ifetch0, :ram_scan_out] => :ram_scan_out
  port :uc_scan_in => [:iuq_ifetch0, :uc_scan_in]
  port [:iuq_ifetch0, :uc_scan_out] => :uc_scan_out
  port [:iuq_ifetch0, :iu_pc_err_ucode_illegal] => :iu_pc_err_ucode_illegal
  port :xu_iu_ucode_xer_val => [:iuq_ifetch0, :xu_iu_ucode_xer_val]
  port :xu_iu_ucode_xer => [:iuq_ifetch0, :xu_iu_ucode_xer]
  port :ib_uc_rdy => [:iuq_ifetch0, :ib_uc_rdy]
  port [:iuq_ifetch0, :uc_ib_iu3_t0_invalid] => :uc_ib_iu3_t0_invalid
  port [:iuq_ifetch0, :uc_ib_t0_val] => :uc_ib_t0_val
  port [:iuq_ifetch0, :uc_ib_done] => :uc_ib_done
  port [:iuq_ifetch0, :uc_ib_iu3_flush_all] => :uc_ib_iu3_flush_all
  port [:iuq_ifetch0, :uc_ib_t0_instr0] => :uc_ib_t0_instr0
  port [:iuq_ifetch0, :uc_ib_t0_instr1] => :uc_ib_t0_instr1
  port [:iuq_ifetch0, :uc_ib_t0_ifar0] => :uc_ib_t0_ifar0
  port [:iuq_ifetch0, :uc_ib_t0_ifar1] => :uc_ib_t0_ifar1
  port [:iuq_ifetch0, :uc_ib_t0_ext0] => :uc_ib_t0_ext0
  port [:iuq_ifetch0, :uc_ib_t0_ext1] => :uc_ib_t0_ext1
  port :iu_slowspr_val_in => [:iuq_ifetch0, :iu_slowspr_val_in]
  port :iu_slowspr_rw_in => [:iuq_ifetch0, :iu_slowspr_rw_in]
  port :iu_slowspr_etid_in => [:iuq_ifetch0, :iu_slowspr_etid_in]
  port :iu_slowspr_addr_in => [:iuq_ifetch0, :iu_slowspr_addr_in]
  port :iu_slowspr_data_in => [:iuq_ifetch0, :iu_slowspr_data_in]
  port :iu_slowspr_done_in => [:iuq_ifetch0, :iu_slowspr_done_in]
  port [:iuq_ifetch0, :iu_slowspr_val_out] => :iu_slowspr_val_out
  port [:iuq_ifetch0, :iu_slowspr_rw_out] => :iu_slowspr_rw_out
  port [:iuq_ifetch0, :iu_slowspr_etid_out] => :iu_slowspr_etid_out
  port [:iuq_ifetch0, :iu_slowspr_addr_out] => :iu_slowspr_addr_out
  port [:iuq_ifetch0, :iu_slowspr_data_out] => :iu_slowspr_data_out
  port [:iuq_ifetch0, :iu_slowspr_done_out] => :iu_slowspr_done_out
  port [:iuq_ifetch0, :spr_dec_mask] => :spr_dec_mask
  port [:iuq_ifetch0, :spr_dec_match] => :spr_dec_match
  port [:iuq_ifetch0, :spr_single_issue] => :spr_single_issue
  port [:iuq_ifetch0, :iu_au_t0_config_iucr] => :iu_au_t0_config_iucr
  port :xu_iu_pri_val => [:iuq_ifetch0, :xu_iu_pri_val]
  port :xu_iu_pri => [:iuq_ifetch0, :xu_iu_pri]
  port :slice_ic_t0_perf_events => [:iuq_ifetch0, :slice_ic_t0_perf_events]
  port [:iuq_ifetch0, :spr_cp_perf_event_mux_ctrls] => :spr_cp_perf_event_mux_ctrls
  port [:iuq_ifetch0, :spr_ivpr] => :spr_ivpr
  port [:iuq_ifetch0, :spr_givpr] => :spr_givpr
  port [:iuq_ifetch0, :spr_iac1] => :spr_iac1
  port [:iuq_ifetch0, :spr_iac2] => :spr_iac2
  port [:iuq_ifetch0, :spr_iac3] => :spr_iac3
  port [:iuq_ifetch0, :spr_iac4] => :spr_iac4
  port [:iuq_ifetch0, :spr_cpcr_we] => :spr_cpcr_we
  port [:iuq_ifetch0, :spr_t0_cpcr2_fx0_cnt] => :spr_t0_cpcr2_fx0_cnt
  port [:iuq_ifetch0, :spr_t0_cpcr2_fx1_cnt] => :spr_t0_cpcr2_fx1_cnt
  port [:iuq_ifetch0, :spr_t0_cpcr2_lq_cnt] => :spr_t0_cpcr2_lq_cnt
  port [:iuq_ifetch0, :spr_t0_cpcr2_sq_cnt] => :spr_t0_cpcr2_sq_cnt
  port [:iuq_ifetch0, :spr_t0_cpcr3_fu0_cnt] => :spr_t0_cpcr3_fu0_cnt
  port [:iuq_ifetch0, :spr_t0_cpcr3_fu1_cnt] => :spr_t0_cpcr3_fu1_cnt
  port [:iuq_ifetch0, :spr_t0_cpcr3_cp_cnt] => :spr_t0_cpcr3_cp_cnt
  port [:iuq_ifetch0, :spr_t0_cpcr4_fx0_cnt] => :spr_t0_cpcr4_fx0_cnt
  port [:iuq_ifetch0, :spr_t0_cpcr4_fx1_cnt] => :spr_t0_cpcr4_fx1_cnt
  port [:iuq_ifetch0, :spr_t0_cpcr4_lq_cnt] => :spr_t0_cpcr4_lq_cnt
  port [:iuq_ifetch0, :spr_t0_cpcr4_sq_cnt] => :spr_t0_cpcr4_sq_cnt
  port [:iuq_ifetch0, :spr_t0_cpcr5_fu0_cnt] => :spr_t0_cpcr5_fu0_cnt
  port [:iuq_ifetch0, :spr_t0_cpcr5_fu1_cnt] => :spr_t0_cpcr5_fu1_cnt
  port [:iuq_ifetch0, :spr_t0_cpcr5_cp_cnt] => :spr_t0_cpcr5_cp_cnt
  port [:iuq_ifetch0, :spr_cpcr0_fx0_cnt] => :spr_cpcr0_fx0_cnt
  port [:iuq_ifetch0, :spr_cpcr0_fx1_cnt] => :spr_cpcr0_fx1_cnt
  port [:iuq_ifetch0, :spr_cpcr0_lq_cnt] => :spr_cpcr0_lq_cnt
  port [:iuq_ifetch0, :spr_cpcr0_sq_cnt] => :spr_cpcr0_sq_cnt
  port [:iuq_ifetch0, :spr_cpcr1_fu0_cnt] => :spr_cpcr1_fu0_cnt
  port [:iuq_ifetch0, :spr_cpcr1_fu1_cnt] => :spr_cpcr1_fu1_cnt
  port [:iuq_ifetch0, :spr_high_pri_mask] => :spr_high_pri_mask
  port [:iuq_ifetch0, :spr_med_pri_mask] => :spr_med_pri_mask
  port [:iuq_ifetch0, :spr_t0_low_pri_count] => :spr_t0_low_pri_count
  port :iu_spr_eheir_update => [:iuq_ifetch0, :iu_spr_eheir_update]
  port :iu_spr_t0_eheir => [:iuq_ifetch0, :iu_spr_t0_eheir]
  port :scan_in => [:iuq_ifetch0, :spr_scan_in]
  port [:iuq_ifetch0, :spr_scan_out] => :scan_out
  port :pc_iu_event_bus_enable => [:iuq_ifetch0, :pc_iu_event_bus_enable]
  port :pc_iu_event_count_mode => [:iuq_ifetch0, :pc_iu_event_count_mode]
  port :iuq_ifetch0_event_bus_in => [:iuq_ifetch0, :event_bus_in]
  port [:iuq_ifetch0, :event_bus_out] => :iuq_ifetch0_event_bus_out
  port :dbg1_scan_in => [:iuq_ifetch0, :dbg1_scan_in]
  port [:iuq_ifetch0, :dbg1_scan_out] => :dbg1_scan_out
  port :pc_iu_trace_bus_enable => [:iuq_ifetch0, :pc_iu_trace_bus_enable]
  port :pc_iu_debug_mux1_ctrls => [:iuq_ifetch0, :pc_iu_debug_mux1_ctrls]
  port :debug_bus_in => [:iuq_ifetch0, :debug_bus_in]
  port [:iuq_ifetch0, :debug_bus_out] => :ifetch_debug_bus_out
  port :coretrace_ctrls_in => [:iuq_ifetch0, :coretrace_ctrls_in]
  port [:iuq_ifetch0, :coretrace_ctrls_out] => :ifetch_coretrace_ctrls_out

  instance :bht0, TriBht1024x81r1w
  port :gnd => [:bht0, :gnd]
  port :vdd => [:bht0, :vdd]
  port :vdd => [:bht0, :vcs]
  port :clk => [:bht0, :clk]
  port :rst => [:bht0, :rst]
  port :pc_iu_func_sl_thold_2 => [:bht0, :pc_iu_func_sl_thold_2]
  port :pc_iu_sg_2 => [:bht0, :pc_iu_sg_2]
  port :pc_iu_time_sl_thold_2 => [:bht0, :pc_iu_time_sl_thold_2]
  port :pc_iu_abst_sl_thold_2 => [:bht0, :pc_iu_abst_sl_thold_2]
  port :pc_iu_ary_nsl_thold_2 => [:bht0, :pc_iu_ary_nsl_thold_2]
  port :pc_iu_repr_sl_thold_2 => [:bht0, :pc_iu_repr_sl_thold_2]
  port :pc_iu_bolt_sl_thold_2 => [:bht0, :pc_iu_bolt_sl_thold_2]
  port :tc_ac_ccflush_dc => [:bht0, :tc_ac_ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:bht0, :tc_ac_scan_dis_dc_b]
  port :clkoff_b => [:bht0, :clkoff_b]
  port :tc_ac_scan_diag_dc => [:bht0, :scan_diag_dc]
  port :act_dis => [:bht0, :act_dis]
  port :d_mode => [:bht0, :d_mode]
  port :delay_lclkr => [:bht0, :delay_lclkr]
  port :mpw1_b => [:bht0, :mpw1_b]
  port :mpw2_b => [:bht0, :mpw2_b]
  port :g8t_clkoff_b => [:bht0, :g8t_clkoff_b]
  port :g8t_d_mode => [:bht0, :g8t_d_mode]
  port :g8t_delay_lclkr => [:bht0, :g8t_delay_lclkr]
  port :g8t_mpw1_b => [:bht0, :g8t_mpw1_b]
  port :g8t_mpw2_b => [:bht0, :g8t_mpw2_b]
  port :bh0_scan_in => [:bht0, :func_scan_in]
  port :bht0_time_scan_in => [:bht0, :time_scan_in]
  port :bht0_abst_scan_in => [:bht0, :abst_scan_in]
  port :bht0_repr_scan_in => [:bht0, :repr_scan_in]
  port [:bht0, :func_scan_out] => :bh0_scan_out
  port :pc_iu_abist_di_0 => [:bht0, :pc_iu_abist_di_0]
  port :pc_iu_abist_g8t_bw_1 => [:bht0, :pc_iu_abist_g8t_bw_1]
  port :pc_iu_abist_g8t_bw_0 => [:bht0, :pc_iu_abist_g8t_bw_0]
  port :pc_iu_abist_waddr_0 => [:bht0, :pc_iu_abist_waddr_0]
  port :pc_iu_abist_g8t_wenb => [:bht0, :pc_iu_abist_g8t_wenb]
  port :bht0_pc_iu_abist_raddr_0 => [:bht0, :pc_iu_abist_raddr_0]
  port :pc_iu_abist_g8t1p_renb_0 => [:bht0, :pc_iu_abist_g8t1p_renb_0]
  port :an_ac_lbist_ary_wrt_thru_dc => [:bht0, :an_ac_lbist_ary_wrt_thru_dc]
  port :pc_iu_abist_ena_dc => [:bht0, :pc_iu_abist_ena_dc]
  port :pc_iu_abist_wl128_comp_ena => [:bht0, :pc_iu_abist_wl128_comp_ena]
  port :pc_iu_abist_raw_dc_b => [:bht0, :pc_iu_abist_raw_dc_b]
  port :pc_iu_abist_g8t_dcomp => [:bht0, :pc_iu_abist_g8t_dcomp]
  port :pc_iu_bo_enable_3 => [:bht0, :pc_iu_bo_enable_2]
  port :pc_iu_bo_reset => [:bht0, :pc_iu_bo_reset]
  port :pc_iu_bo_unload => [:bht0, :pc_iu_bo_unload]
  port :pc_iu_bo_repair => [:bht0, :pc_iu_bo_repair]
  port :pc_iu_bo_shdata => [:bht0, :pc_iu_bo_shdata]
  port :bht0_pc_iu_bo_select => [:bht0, :pc_iu_bo_select]
  port :iu0_bh0_rd_act => [:bht0, :r_act]
  port :ex5_bh0_wr_act => [:bht0, :w_act]
  port :iu0_bh0_rd_addr => [:bht0, :r_addr]
  port :ex5_bh0_wr_addr => [:bht0, :w_addr]
  port :ex5_bh0_wr_data => [:bht0, :data_in]
  port [:bht0, :data_out0] => :iu2_0_bh0_rd_data
  port [:bht0, :data_out1] => :iu2_1_bh0_rd_data
  port [:bht0, :data_out2] => :iu2_2_bh0_rd_data
  port [:bht0, :data_out3] => :iu2_3_bh0_rd_data
  port :pc_iu_init_reset => [:bht0, :pc_iu_init_reset]

  instance :bht1, TriBht1024x81r1w
  port :gnd => [:bht1, :gnd]
  port :vdd => [:bht1, :vdd]
  port :vdd => [:bht1, :vcs]
  port :clk => [:bht1, :clk]
  port :rst => [:bht1, :rst]
  port :pc_iu_func_sl_thold_2 => [:bht1, :pc_iu_func_sl_thold_2]
  port :pc_iu_sg_2 => [:bht1, :pc_iu_sg_2]
  port :pc_iu_time_sl_thold_2 => [:bht1, :pc_iu_time_sl_thold_2]
  port :pc_iu_abst_sl_thold_2 => [:bht1, :pc_iu_abst_sl_thold_2]
  port :pc_iu_ary_nsl_thold_2 => [:bht1, :pc_iu_ary_nsl_thold_2]
  port :pc_iu_repr_sl_thold_2 => [:bht1, :pc_iu_repr_sl_thold_2]
  port :pc_iu_bolt_sl_thold_2 => [:bht1, :pc_iu_bolt_sl_thold_2]
  port :tc_ac_ccflush_dc => [:bht1, :tc_ac_ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:bht1, :tc_ac_scan_dis_dc_b]
  port :clkoff_b => [:bht1, :clkoff_b]
  port :tc_ac_scan_diag_dc => [:bht1, :scan_diag_dc]
  port :act_dis => [:bht1, :act_dis]
  port :d_mode => [:bht1, :d_mode]
  port :delay_lclkr => [:bht1, :delay_lclkr]
  port :mpw1_b => [:bht1, :mpw1_b]
  port :mpw2_b => [:bht1, :mpw2_b]
  port :g8t_clkoff_b => [:bht1, :g8t_clkoff_b]
  port :g8t_d_mode => [:bht1, :g8t_d_mode]
  port :g8t_delay_lclkr => [:bht1, :g8t_delay_lclkr]
  port :g8t_mpw1_b => [:bht1, :g8t_mpw1_b]
  port :g8t_mpw2_b => [:bht1, :g8t_mpw2_b]
  port :bh1_scan_in => [:bht1, :func_scan_in]
  port :bht1_time_scan_in => [:bht1, :time_scan_in]
  port :bht1_abst_scan_in => [:bht1, :abst_scan_in]
  port :bht1_repr_scan_in => [:bht1, :repr_scan_in]
  port [:bht1, :func_scan_out] => :bh1_scan_out
  port :pc_iu_abist_di_0 => [:bht1, :pc_iu_abist_di_0]
  port :pc_iu_abist_g8t_bw_1 => [:bht1, :pc_iu_abist_g8t_bw_1]
  port :pc_iu_abist_g8t_bw_0 => [:bht1, :pc_iu_abist_g8t_bw_0]
  port :pc_iu_abist_waddr_0 => [:bht1, :pc_iu_abist_waddr_0]
  port :pc_iu_abist_g8t_wenb => [:bht1, :pc_iu_abist_g8t_wenb]
  port :bht1_pc_iu_abist_raddr_0 => [:bht1, :pc_iu_abist_raddr_0]
  port :pc_iu_abist_g8t1p_renb_0 => [:bht1, :pc_iu_abist_g8t1p_renb_0]
  port :an_ac_lbist_ary_wrt_thru_dc => [:bht1, :an_ac_lbist_ary_wrt_thru_dc]
  port :pc_iu_abist_ena_dc => [:bht1, :pc_iu_abist_ena_dc]
  port :pc_iu_abist_wl128_comp_ena => [:bht1, :pc_iu_abist_wl128_comp_ena]
  port :pc_iu_abist_raw_dc_b => [:bht1, :pc_iu_abist_raw_dc_b]
  port :pc_iu_abist_g8t_dcomp => [:bht1, :pc_iu_abist_g8t_dcomp]
  port :pc_iu_bo_enable_3 => [:bht1, :pc_iu_bo_enable_2]
  port :pc_iu_bo_reset => [:bht1, :pc_iu_bo_reset]
  port :pc_iu_bo_unload => [:bht1, :pc_iu_bo_unload]
  port :pc_iu_bo_repair => [:bht1, :pc_iu_bo_repair]
  port :pc_iu_bo_shdata => [:bht1, :pc_iu_bo_shdata]
  port :bht1_pc_iu_bo_select => [:bht1, :pc_iu_bo_select]
  port :iu0_bh1_rd_act => [:bht1, :r_act]
  port :ex5_bh1_wr_act => [:bht1, :w_act]
  port :iu0_bh1_rd_addr => [:bht1, :r_addr]
  port :ex5_bh1_wr_addr => [:bht1, :w_addr]
  port :ex5_bh1_wr_data => [:bht1, :data_in]
  port [:bht1, :data_out0] => :iu2_0_bh1_rd_data
  port [:bht1, :data_out1] => :iu2_1_bh1_rd_data
  port [:bht1, :data_out2] => :iu2_2_bh1_rd_data
  port [:bht1, :data_out3] => :iu2_3_bh1_rd_data
  port :pc_iu_init_reset => [:bht1, :pc_iu_init_reset]

  instance :bht2, TriBht512x41r1w
  port :gnd => [:bht2, :gnd]
  port :vdd => [:bht2, :vdd]
  port :vdd => [:bht2, :vcs]
  port :clk => [:bht2, :clk]
  port :rst => [:bht2, :rst]
  port :pc_iu_func_sl_thold_2 => [:bht2, :pc_iu_func_sl_thold_2]
  port :pc_iu_sg_2 => [:bht2, :pc_iu_sg_2]
  port :pc_iu_time_sl_thold_2 => [:bht2, :pc_iu_time_sl_thold_2]
  port :pc_iu_abst_sl_thold_2 => [:bht2, :pc_iu_abst_sl_thold_2]
  port :pc_iu_ary_nsl_thold_2 => [:bht2, :pc_iu_ary_nsl_thold_2]
  port :pc_iu_repr_sl_thold_2 => [:bht2, :pc_iu_repr_sl_thold_2]
  port :pc_iu_bolt_sl_thold_2 => [:bht2, :pc_iu_bolt_sl_thold_2]
  port :tc_ac_ccflush_dc => [:bht2, :tc_ac_ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:bht2, :tc_ac_scan_dis_dc_b]
  port :clkoff_b => [:bht2, :clkoff_b]
  port :tc_ac_scan_diag_dc => [:bht2, :scan_diag_dc]
  port :act_dis => [:bht2, :act_dis]
  port :d_mode => [:bht2, :d_mode]
  port :delay_lclkr => [:bht2, :delay_lclkr]
  port :mpw1_b => [:bht2, :mpw1_b]
  port :mpw2_b => [:bht2, :mpw2_b]
  port :g8t_clkoff_b => [:bht2, :g8t_clkoff_b]
  port :g8t_d_mode => [:bht2, :g8t_d_mode]
  port :g8t_delay_lclkr => [:bht2, :g8t_delay_lclkr]
  port :g8t_mpw1_b => [:bht2, :g8t_mpw1_b]
  port :g8t_mpw2_b => [:bht2, :g8t_mpw2_b]
  port :bh2_scan_in => [:bht2, :func_scan_in]
  port :bht2_time_scan_in => [:bht2, :time_scan_in]
  port :bht2_abst_scan_in => [:bht2, :abst_scan_in]
  port :bht2_repr_scan_in => [:bht2, :repr_scan_in]
  port [:bht2, :func_scan_out] => :bh2_scan_out
  port :pc_iu_abist_di_0 => [:bht2, :pc_iu_abist_di_0]
  port :pc_iu_abist_g8t_bw_1 => [:bht2, :pc_iu_abist_g8t_bw_1]
  port :pc_iu_abist_g8t_bw_0 => [:bht2, :pc_iu_abist_g8t_bw_0]
  port :pc_iu_abist_waddr_0 => [:bht2, :pc_iu_abist_waddr_0]
  port :pc_iu_abist_g8t_wenb => [:bht2, :pc_iu_abist_g8t_wenb]
  port :bht2_pc_iu_abist_raddr_0 => [:bht2, :pc_iu_abist_raddr_0]
  port :pc_iu_abist_g8t1p_renb_0 => [:bht2, :pc_iu_abist_g8t1p_renb_0]
  port :an_ac_lbist_ary_wrt_thru_dc => [:bht2, :an_ac_lbist_ary_wrt_thru_dc]
  port :pc_iu_abist_ena_dc => [:bht2, :pc_iu_abist_ena_dc]
  port :pc_iu_abist_wl128_comp_ena => [:bht2, :pc_iu_abist_wl128_comp_ena]
  port :pc_iu_abist_raw_dc_b => [:bht2, :pc_iu_abist_raw_dc_b]
  port :pc_iu_abist_g8t_dcomp => [:bht2, :pc_iu_abist_g8t_dcomp]
  port :pc_iu_bo_enable_3 => [:bht2, :pc_iu_bo_enable_2]
  port :pc_iu_bo_reset => [:bht2, :pc_iu_bo_reset]
  port :pc_iu_bo_unload => [:bht2, :pc_iu_bo_unload]
  port :pc_iu_bo_repair => [:bht2, :pc_iu_bo_repair]
  port :pc_iu_bo_shdata => [:bht2, :pc_iu_bo_shdata]
  port :bht2_pc_iu_bo_select => [:bht2, :pc_iu_bo_select]
  port :iu0_bh2_rd_act => [:bht2, :r_act]
  port :ex5_bh2_wr_act => [:bht2, :w_act]
  port :iu0_bh2_rd_addr => [:bht2, :r_addr]
  port :ex5_bh2_wr_addr => [:bht2, :w_addr]
  port :ex5_bh2_wr_data => [:bht2, :data_in]
  port [:bht2, :data_out0] => :iu2_0_bh2_rd_data
  port [:bht2, :data_out1] => :iu2_1_bh2_rd_data
  port [:bht2, :data_out2] => :iu2_2_bh2_rd_data
  port [:bht2, :data_out3] => :iu2_3_bh2_rd_data
  port :pc_iu_init_reset => [:bht2, :pc_iu_init_reset]

  instance :iuq_slice_top0, IuqSliceTop
  port :clk => [:iuq_slice_top0, :clk]
  port :rst => [:iuq_slice_top0, :rst]
  port :pc_iu_sg_2 => [:iuq_slice_top0, :pc_iu_sg_2]
  port :pc_iu_func_sl_thold_2 => [:iuq_slice_top0, :pc_iu_func_sl_thold_2]
  port :pc_iu_func_slp_sl_thold_2 => [:iuq_slice_top0, :pc_iu_func_slp_sl_thold_2]
  port :clkoff_b => [:iuq_slice_top0, :clkoff_b]
  port :act_dis => [:iuq_slice_top0, :act_dis]
  port :tc_ac_ccflush_dc => [:iuq_slice_top0, :tc_ac_ccflush_dc]
  port :d_mode => [:iuq_slice_top0, :d_mode]
  port :delay_lclkr => [:iuq_slice_top0, :delay_lclkr]
  port :mpw1_b => [:iuq_slice_top0, :mpw1_b]
  port :mpw2_b => [:iuq_slice_top0, :mpw2_b]
  port :slice_scan_in => [:iuq_slice_top0, :scan_in]
  port [:iuq_slice_top0, :scan_out] => :slice_scan_out
  port [:iuq_slice_top0, :iu_pc_fx0_credit_ok] => :iu_pc_fx0_credit_ok
  port [:iuq_slice_top0, :iu_pc_fx1_credit_ok] => :iu_pc_fx1_credit_ok
  port [:iuq_slice_top0, :iu_pc_axu0_credit_ok] => :iu_pc_axu0_credit_ok
  port [:iuq_slice_top0, :iu_pc_axu1_credit_ok] => :iu_pc_axu1_credit_ok
  port [:iuq_slice_top0, :iu_pc_lq_credit_ok] => :iu_pc_lq_credit_ok
  port [:iuq_slice_top0, :iu_pc_sq_credit_ok] => :iu_pc_sq_credit_ok
  port :pc_iu_event_bus_enable => [:iuq_slice_top0, :pc_iu_event_bus_enable]
  port [:iuq_slice_top0, :slice_ic_t0_perf_events] => :slice_ic_t0_perf_events
  port :spr_dec_mask => [:iuq_slice_top0, :spr_dec_mask]
  port :spr_dec_match => [:iuq_slice_top0, :spr_dec_match]
  port :xu_iu_spr_ccr2_ucode_dis => [:iuq_slice_top0, :xu_iu_ccr2_ucode_dis]
  port :mm_iu_tlbwe_binv => [:iuq_slice_top0, :mm_iu_tlbwe_binv]
  port :rm_ib_iu3_instr => [:iuq_slice_top0, :rm_ib_iu3_instr]
  port :bp_ib_iu3_t0_ifar => [:iuq_slice_top0, :bp_ib_iu3_t0_ifar]
  port :bp_ib_iu3_t0_0_instr => [:iuq_slice_top0, :bp_ib_iu3_t0_0_instr]
  port :bp_ib_iu3_t0_1_instr => [:iuq_slice_top0, :bp_ib_iu3_t0_1_instr]
  port :bp_ib_iu3_t0_2_instr => [:iuq_slice_top0, :bp_ib_iu3_t0_2_instr]
  port :bp_ib_iu3_t0_3_instr => [:iuq_slice_top0, :bp_ib_iu3_t0_3_instr]
  port :bp_ib_iu3_t0_bta => [:iuq_slice_top0, :bp_ib_iu3_t0_bta]
  port :iu_flush => [:iuq_slice_top0, :cp_iu_iu4_flush]
  port :cp_flush_into_uc => [:iuq_slice_top0, :cp_flush_into_uc]
  port :xu_iu_epcr_dgtmi => [:iuq_slice_top0, :xu_iu_epcr_dgtmi]
  port :xu_iu_msrp_uclep => [:iuq_slice_top0, :xu_iu_msrp_uclep]
  port :xu_iu_msr_pr => [:iuq_slice_top0, :xu_iu_msr_pr]
  port :xu_iu_msr_gs => [:iuq_slice_top0, :xu_iu_msr_gs]
  port :xu_iu_msr_ucle => [:iuq_slice_top0, :xu_iu_msr_ucle]
  port :spr_single_issue => [:iuq_slice_top0, :spr_single_issue]
  port :cp_dis_ivax => [:iuq_slice_top0, :cp_dis_ivax]
  port :mm_iu_flush_req => [:iuq_slice_top0, :mm_iu_flush_req]
  port [:iuq_slice_top0, :dp_cp_hold_req] => :dp_cp_hold_req
  port :mm_iu_hold_done => [:iuq_slice_top0, :mm_iu_hold_done]
  port :mm_iu_bus_snoop_hold_req => [:iuq_slice_top0, :mm_iu_bus_snoop_hold_req]
  port [:iuq_slice_top0, :dp_cp_bus_snoop_hold_req] => :dp_cp_bus_snoop_hold_req
  port :mm_iu_bus_snoop_hold_done => [:iuq_slice_top0, :mm_iu_bus_snoop_hold_done]
  port :mm_iu_tlbi_complete => [:iuq_slice_top0, :mm_iu_tlbi_complete]
  port :rv_iu_fx0_credit_free => [:iuq_slice_top0, :rv_iu_fx0_credit_free]
  port :rv_iu_fx1_credit_free => [:iuq_slice_top0, :rv_iu_fx1_credit_free]
  port :lq_iu_credit_free => [:iuq_slice_top0, :lq_iu_credit_free]
  port :sq_iu_credit_free => [:iuq_slice_top0, :sq_iu_credit_free]
  port :axu0_iu_credit_free => [:iuq_slice_top0, :axu0_iu_credit_free]
  port :axu1_iu_credit_free => [:iuq_slice_top0, :axu1_iu_credit_free]
  port [:iuq_slice_top0, :ib_rm_rdy] => :ib_rm_rdy
  port :rm_ib_iu3_val => [:iuq_slice_top0, :rm_ib_iu3_val]
  port [:iuq_slice_top0, :ib_uc_rdy] => :ib_uc_rdy
  port :uc_ib_done => [:iuq_slice_top0, :uc_ib_done]
  port :iu_flush => [:iuq_slice_top0, :iu_flush]
  port :cp_flush_internal => [:iuq_slice_top0, :cp_flush]
  port :br_iu_redirect => [:iuq_slice_top0, :br_iu_redirect]
  port :uc_ib_iu3_flush_all => [:iuq_slice_top0, :uc_ib_iu3_flush_all]
  port :cp_rn_uc_credit_free => [:iuq_slice_top0, :cp_rn_uc_credit_free]
  port :xu_iu_run_thread => [:iuq_slice_top0, :xu_iu_run_thread]
  port [:iuq_slice_top0, :iu_xu_credits_returned] => :iu_xu_credits_returned
  port :spr_cpcr_we => [:iuq_slice_top0, :spr_cpcr_we]
  port :spr_t0_cpcr2_fx0_cnt => [:iuq_slice_top0, :spr_t0_cpcr2_fx0_cnt]
  port :spr_t0_cpcr2_fx1_cnt => [:iuq_slice_top0, :spr_t0_cpcr2_fx1_cnt]
  port :spr_t0_cpcr2_lq_cnt => [:iuq_slice_top0, :spr_t0_cpcr2_lq_cnt]
  port :spr_t0_cpcr2_sq_cnt => [:iuq_slice_top0, :spr_t0_cpcr2_sq_cnt]
  port :spr_t0_cpcr3_fu0_cnt => [:iuq_slice_top0, :spr_t0_cpcr3_fu0_cnt]
  port :spr_t0_cpcr3_fu1_cnt => [:iuq_slice_top0, :spr_t0_cpcr3_fu1_cnt]
  port :spr_t0_cpcr3_cp_cnt => [:iuq_slice_top0, :spr_t0_cpcr3_cp_cnt]
  port :spr_t0_cpcr4_fx0_cnt => [:iuq_slice_top0, :spr_t0_cpcr4_fx0_cnt]
  port :spr_t0_cpcr4_fx1_cnt => [:iuq_slice_top0, :spr_t0_cpcr4_fx1_cnt]
  port :spr_t0_cpcr4_lq_cnt => [:iuq_slice_top0, :spr_t0_cpcr4_lq_cnt]
  port :spr_t0_cpcr4_sq_cnt => [:iuq_slice_top0, :spr_t0_cpcr4_sq_cnt]
  port :spr_t0_cpcr5_fu0_cnt => [:iuq_slice_top0, :spr_t0_cpcr5_fu0_cnt]
  port :spr_t0_cpcr5_fu1_cnt => [:iuq_slice_top0, :spr_t0_cpcr5_fu1_cnt]
  port :spr_t0_cpcr5_cp_cnt => [:iuq_slice_top0, :spr_t0_cpcr5_cp_cnt]
  port :spr_cpcr0_fx0_cnt => [:iuq_slice_top0, :spr_cpcr0_fx0_cnt]
  port :spr_cpcr0_fx1_cnt => [:iuq_slice_top0, :spr_cpcr0_fx1_cnt]
  port :spr_cpcr0_lq_cnt => [:iuq_slice_top0, :spr_cpcr0_lq_cnt]
  port :spr_cpcr0_sq_cnt => [:iuq_slice_top0, :spr_cpcr0_sq_cnt]
  port :spr_cpcr1_fu0_cnt => [:iuq_slice_top0, :spr_cpcr1_fu0_cnt]
  port :spr_cpcr1_fu1_cnt => [:iuq_slice_top0, :spr_cpcr1_fu1_cnt]
  port :spr_high_pri_mask => [:iuq_slice_top0, :spr_high_pri_mask]
  port :spr_med_pri_mask => [:iuq_slice_top0, :spr_med_pri_mask]
  port :spr_t0_low_pri_count => [:iuq_slice_top0, :spr_t0_low_pri_count]
  port :iu_au_t0_config_iucr => [:iuq_slice_top0, :iu_au_t0_config_iucr]
  port :uc_ib_iu3_t0_invalid => [:iuq_slice_top0, :uc_ib_iu3_t0_invalid]
  port :uc_ib_t0_val => [:iuq_slice_top0, :uc_ib_t0_val]
  port :uc_ib_t0_instr0 => [:iuq_slice_top0, :uc_ib_t0_instr0]
  port :uc_ib_t0_instr1 => [:iuq_slice_top0, :uc_ib_t0_instr1]
  port :uc_ib_t0_ifar0 => [:iuq_slice_top0, :uc_ib_t0_ifar0]
  port :uc_ib_t0_ifar1 => [:iuq_slice_top0, :uc_ib_t0_ifar1]
  port :uc_ib_t0_ext0 => [:iuq_slice_top0, :uc_ib_t0_ext0]
  port :uc_ib_t0_ext1 => [:iuq_slice_top0, :uc_ib_t0_ext1]
  port :cp_rn_empty => [:iuq_slice_top0, :cp_rn_empty]
  port :cp_rn_t0_i0_axu_exception_val => [:iuq_slice_top0, :cp_rn_t0_i0_axu_exception_val]
  port :cp_rn_t0_i0_axu_exception => [:iuq_slice_top0, :cp_rn_t0_i0_axu_exception]
  port :cp_rn_t0_i1_axu_exception_val => [:iuq_slice_top0, :cp_rn_t0_i1_axu_exception_val]
  port :cp_rn_t0_i1_axu_exception => [:iuq_slice_top0, :cp_rn_t0_i1_axu_exception]
  port :cp_rn_t0_i0_v => [:iuq_slice_top0, :cp_rn_t0_i0_v]
  port :iu_lq_t0_i0_completed_itag_int => [:iuq_slice_top0, :cp_rn_t0_i0_itag]
  port :cp_rn_t0_i0_t1_v => [:iuq_slice_top0, :cp_rn_t0_i0_t1_v]
  port :cp_rn_t0_i0_t1_t => [:iuq_slice_top0, :cp_rn_t0_i0_t1_t]
  port :cp_rn_t0_i0_t1_p => [:iuq_slice_top0, :cp_rn_t0_i0_t1_p]
  port :cp_rn_t0_i0_t1_a => [:iuq_slice_top0, :cp_rn_t0_i0_t1_a]
  port :cp_rn_t0_i0_t2_v => [:iuq_slice_top0, :cp_rn_t0_i0_t2_v]
  port :cp_rn_t0_i0_t2_t => [:iuq_slice_top0, :cp_rn_t0_i0_t2_t]
  port :cp_rn_t0_i0_t2_p => [:iuq_slice_top0, :cp_rn_t0_i0_t2_p]
  port :cp_rn_t0_i0_t2_a => [:iuq_slice_top0, :cp_rn_t0_i0_t2_a]
  port :cp_rn_t0_i0_t3_v => [:iuq_slice_top0, :cp_rn_t0_i0_t3_v]
  port :cp_rn_t0_i0_t3_t => [:iuq_slice_top0, :cp_rn_t0_i0_t3_t]
  port :cp_rn_t0_i0_t3_p => [:iuq_slice_top0, :cp_rn_t0_i0_t3_p]
  port :cp_rn_t0_i0_t3_a => [:iuq_slice_top0, :cp_rn_t0_i0_t3_a]
  port :cp_rn_t0_i1_v => [:iuq_slice_top0, :cp_rn_t0_i1_v]
  port :iu_lq_t0_i1_completed_itag_int => [:iuq_slice_top0, :cp_rn_t0_i1_itag]
  port :cp_rn_t0_i1_t1_v => [:iuq_slice_top0, :cp_rn_t0_i1_t1_v]
  port :cp_rn_t0_i1_t1_t => [:iuq_slice_top0, :cp_rn_t0_i1_t1_t]
  port :cp_rn_t0_i1_t1_p => [:iuq_slice_top0, :cp_rn_t0_i1_t1_p]
  port :cp_rn_t0_i1_t1_a => [:iuq_slice_top0, :cp_rn_t0_i1_t1_a]
  port :cp_rn_t0_i1_t2_v => [:iuq_slice_top0, :cp_rn_t0_i1_t2_v]
  port :cp_rn_t0_i1_t2_t => [:iuq_slice_top0, :cp_rn_t0_i1_t2_t]
  port :cp_rn_t0_i1_t2_p => [:iuq_slice_top0, :cp_rn_t0_i1_t2_p]
  port :cp_rn_t0_i1_t2_a => [:iuq_slice_top0, :cp_rn_t0_i1_t2_a]
  port :cp_rn_t0_i1_t3_v => [:iuq_slice_top0, :cp_rn_t0_i1_t3_v]
  port :cp_rn_t0_i1_t3_t => [:iuq_slice_top0, :cp_rn_t0_i1_t3_t]
  port :cp_rn_t0_i1_t3_p => [:iuq_slice_top0, :cp_rn_t0_i1_t3_p]
  port :cp_rn_t0_i1_t3_a => [:iuq_slice_top0, :cp_rn_t0_i1_t3_a]
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_vld] => :rn_cp_iu6_t0_i0_vld
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_act] => :iu_rv_iu6_t0_i0_act
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_itag] => :rn_cp_iu6_t0_i0_itag
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_ucode] => :rn_cp_iu6_t0_i0_ucode
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_ucode_cnt] => :iu_rv_iu6_t0_i0_ucode_cnt
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_2ucode] => :iu_rv_iu6_t0_i0_2ucode
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_fuse_nop] => :rn_cp_iu6_t0_i0_fuse_nop
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_rte_lq] => :rn_cp_iu6_t0_i0_rte_lq
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_rte_sq] => :rn_cp_iu6_t0_i0_rte_sq
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_rte_fx0] => :rn_cp_iu6_t0_i0_rte_fx0
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_rte_fx1] => :rn_cp_iu6_t0_i0_rte_fx1
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_rte_axu0] => :rn_cp_iu6_t0_i0_rte_axu0
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_rte_axu1] => :rn_cp_iu6_t0_i0_rte_axu1
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_valop] => :rn_cp_iu6_t0_i0_valop
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_ord] => :iu_rv_iu6_t0_i0_ord
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_cord] => :iu_rv_iu6_t0_i0_cord
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_error] => :rn_cp_iu6_t0_i0_error
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_btb_entry] => :rn_cp_iu6_t0_i0_btb_entry
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_btb_hist] => :rn_cp_iu6_t0_i0_btb_hist
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_bta_val] => :rn_cp_iu6_t0_i0_bta_val
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_fusion] => :iu_rv_iu6_t0_i0_fusion
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_spec] => :iu_rv_iu6_t0_i0_spec
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_type_fp] => :rn_cp_iu6_t0_i0_type_fp
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_type_ap] => :rn_cp_iu6_t0_i0_type_ap
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_type_spv] => :rn_cp_iu6_t0_i0_type_spv
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_type_st] => :rn_cp_iu6_t0_i0_type_st
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_async_block] => :rn_cp_iu6_t0_i0_async_block
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_np1_flush] => :rn_cp_iu6_t0_i0_np1_flush
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_isram] => :rn_cp_iu6_t0_i0_isram
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_isload] => :iu_rv_iu6_t0_i0_isload
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_isstore] => :iu_rv_iu6_t0_i0_isstore
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_instr] => :rn_cp_iu6_t0_i0_instr
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_ifar] => :rn_cp_iu6_t0_i0_ifar
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_bta] => :rn_cp_iu6_t0_i0_bta
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_br_pred] => :rn_cp_iu6_t0_i0_br_pred
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_bh_update] => :rn_cp_iu6_t0_i0_bh_update
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_bh0_hist] => :rn_cp_iu6_t0_i0_bh0_hist
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_bh1_hist] => :rn_cp_iu6_t0_i0_bh1_hist
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_bh2_hist] => :rn_cp_iu6_t0_i0_bh2_hist
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_gshare] => :rn_cp_iu6_t0_i0_gshare
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_ls_ptr] => :rn_cp_iu6_t0_i0_ls_ptr
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_match] => :rn_cp_iu6_t0_i0_match
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_ilat] => :iu_rv_iu6_t0_i0_ilat
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_t1_v] => :rn_cp_iu6_t0_i0_t1_v
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_t1_t] => :rn_cp_iu6_t0_i0_t1_t
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_t1_a] => :rn_cp_iu6_t0_i0_t1_a
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_t1_p] => :rn_cp_iu6_t0_i0_t1_p
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_t2_v] => :rn_cp_iu6_t0_i0_t2_v
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_t2_a] => :rn_cp_iu6_t0_i0_t2_a
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_t2_p] => :rn_cp_iu6_t0_i0_t2_p
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_t2_t] => :rn_cp_iu6_t0_i0_t2_t
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_t3_v] => :rn_cp_iu6_t0_i0_t3_v
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_t3_a] => :rn_cp_iu6_t0_i0_t3_a
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_t3_p] => :rn_cp_iu6_t0_i0_t3_p
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_t3_t] => :rn_cp_iu6_t0_i0_t3_t
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_s1_v] => :iu_rv_iu6_t0_i0_s1_v
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_s1_a] => :iu_rv_iu6_t0_i0_s1_a
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_s1_p] => :iu_rv_iu6_t0_i0_s1_p
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_s1_itag] => :iu_rv_iu6_t0_i0_s1_itag
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_s1_t] => :iu_rv_iu6_t0_i0_s1_t
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_s2_v] => :iu_rv_iu6_t0_i0_s2_v
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_s2_a] => :iu_rv_iu6_t0_i0_s2_a
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_s2_p] => :iu_rv_iu6_t0_i0_s2_p
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_s2_itag] => :iu_rv_iu6_t0_i0_s2_itag
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_s2_t] => :iu_rv_iu6_t0_i0_s2_t
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_s3_v] => :iu_rv_iu6_t0_i0_s3_v
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_s3_a] => :iu_rv_iu6_t0_i0_s3_a
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_s3_p] => :iu_rv_iu6_t0_i0_s3_p
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_s3_itag] => :iu_rv_iu6_t0_i0_s3_itag
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i0_s3_t] => :iu_rv_iu6_t0_i0_s3_t
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_vld] => :rn_cp_iu6_t0_i1_vld
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_act] => :iu_rv_iu6_t0_i1_act
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_itag] => :rn_cp_iu6_t0_i1_itag
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_ucode] => :rn_cp_iu6_t0_i1_ucode
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_ucode_cnt] => :iu_rv_iu6_t0_i1_ucode_cnt
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_fuse_nop] => :rn_cp_iu6_t0_i1_fuse_nop
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_rte_lq] => :rn_cp_iu6_t0_i1_rte_lq
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_rte_sq] => :rn_cp_iu6_t0_i1_rte_sq
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_rte_fx0] => :rn_cp_iu6_t0_i1_rte_fx0
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_rte_fx1] => :rn_cp_iu6_t0_i1_rte_fx1
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_rte_axu0] => :rn_cp_iu6_t0_i1_rte_axu0
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_rte_axu1] => :rn_cp_iu6_t0_i1_rte_axu1
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_valop] => :rn_cp_iu6_t0_i1_valop
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_ord] => :iu_rv_iu6_t0_i1_ord
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_cord] => :iu_rv_iu6_t0_i1_cord
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_error] => :rn_cp_iu6_t0_i1_error
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_btb_entry] => :rn_cp_iu6_t0_i1_btb_entry
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_btb_hist] => :rn_cp_iu6_t0_i1_btb_hist
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_bta_val] => :rn_cp_iu6_t0_i1_bta_val
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_fusion] => :iu_rv_iu6_t0_i1_fusion
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_spec] => :iu_rv_iu6_t0_i1_spec
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_type_fp] => :rn_cp_iu6_t0_i1_type_fp
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_type_ap] => :rn_cp_iu6_t0_i1_type_ap
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_type_spv] => :rn_cp_iu6_t0_i1_type_spv
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_type_st] => :rn_cp_iu6_t0_i1_type_st
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_async_block] => :rn_cp_iu6_t0_i1_async_block
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_np1_flush] => :rn_cp_iu6_t0_i1_np1_flush
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_isram] => :rn_cp_iu6_t0_i1_isram
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_isload] => :iu_rv_iu6_t0_i1_isload
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_isstore] => :iu_rv_iu6_t0_i1_isstore
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_instr] => :rn_cp_iu6_t0_i1_instr
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_ifar] => :rn_cp_iu6_t0_i1_ifar
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_bta] => :rn_cp_iu6_t0_i1_bta
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_br_pred] => :rn_cp_iu6_t0_i1_br_pred
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_bh_update] => :rn_cp_iu6_t0_i1_bh_update
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_bh0_hist] => :rn_cp_iu6_t0_i1_bh0_hist
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_bh1_hist] => :rn_cp_iu6_t0_i1_bh1_hist
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_bh2_hist] => :rn_cp_iu6_t0_i1_bh2_hist
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_gshare] => :rn_cp_iu6_t0_i1_gshare
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_ls_ptr] => :rn_cp_iu6_t0_i1_ls_ptr
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_match] => :rn_cp_iu6_t0_i1_match
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_ilat] => :iu_rv_iu6_t0_i1_ilat
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_t1_v] => :rn_cp_iu6_t0_i1_t1_v
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_t1_t] => :rn_cp_iu6_t0_i1_t1_t
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_t1_a] => :rn_cp_iu6_t0_i1_t1_a
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_t1_p] => :rn_cp_iu6_t0_i1_t1_p
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_t2_v] => :rn_cp_iu6_t0_i1_t2_v
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_t2_a] => :rn_cp_iu6_t0_i1_t2_a
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_t2_p] => :rn_cp_iu6_t0_i1_t2_p
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_t2_t] => :rn_cp_iu6_t0_i1_t2_t
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_t3_v] => :rn_cp_iu6_t0_i1_t3_v
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_t3_a] => :rn_cp_iu6_t0_i1_t3_a
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_t3_p] => :rn_cp_iu6_t0_i1_t3_p
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_t3_t] => :rn_cp_iu6_t0_i1_t3_t
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_s1_v] => :iu_rv_iu6_t0_i1_s1_v
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_s1_a] => :iu_rv_iu6_t0_i1_s1_a
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_s1_p] => :iu_rv_iu6_t0_i1_s1_p
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_s1_itag] => :iu_rv_iu6_t0_i1_s1_itag
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_s1_t] => :iu_rv_iu6_t0_i1_s1_t
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_s1_dep_hit] => :iu_rv_iu6_t0_i1_s1_dep_hit
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_s2_v] => :iu_rv_iu6_t0_i1_s2_v
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_s2_a] => :iu_rv_iu6_t0_i1_s2_a
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_s2_p] => :iu_rv_iu6_t0_i1_s2_p
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_s2_itag] => :iu_rv_iu6_t0_i1_s2_itag
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_s2_t] => :iu_rv_iu6_t0_i1_s2_t
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_s2_dep_hit] => :iu_rv_iu6_t0_i1_s2_dep_hit
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_s3_v] => :iu_rv_iu6_t0_i1_s3_v
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_s3_a] => :iu_rv_iu6_t0_i1_s3_a
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_s3_p] => :iu_rv_iu6_t0_i1_s3_p
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_s3_itag] => :iu_rv_iu6_t0_i1_s3_itag
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_s3_t] => :iu_rv_iu6_t0_i1_s3_t
  port [:iuq_slice_top0, :iu_rv_iu6_t0_i1_s3_dep_hit] => :iu_rv_iu6_t0_i1_s3_dep_hit
  port [:iuq_slice_top0, :ib_ic_t0_need_fetch] => :ib_ic_t0_need_fetch
  port :bp_ib_iu3_t0_val => [:iuq_slice_top0, :bp_ib_iu3_t0_val]

  instance :iuq_cpl_top0, IuqCplTop
  port [:iuq_cpl_top0, :completion0] => :completion0
  port [:iuq_cpl_top0, :completion1] => :completion1
  port :clk => [:iuq_cpl_top0, :clk]
  port :rst => [:iuq_cpl_top0, :rst]
  port :tc_ac_ccflush_dc => [:iuq_cpl_top0, :tc_ac_ccflush_dc]
  port :clkoff_b => [:iuq_cpl_top0, :clkoff_dc_b]
  port :d_mode => [:iuq_cpl_top0, :d_mode_dc]
  port :delay_lclkr => [:iuq_cpl_top0, :delay_lclkr_dc]
  port :mpw1_b => [:iuq_cpl_top0, :mpw1_dc_b]
  port :mpw2_b => [:iuq_cpl_top0, :mpw2_dc_b]
  port :pc_iu_func_sl_thold_2 => [:iuq_cpl_top0, :pc_iu_func_sl_thold_2]
  port :pc_iu_func_slp_sl_thold_2 => [:iuq_cpl_top0, :pc_iu_func_slp_sl_thold_2]
  port :pc_iu_sg_2 => [:iuq_cpl_top0, :pc_iu_sg_2]
  port :cp_scan_in => [:iuq_cpl_top0, :cp_scan_in]
  port [:iuq_cpl_top0, :cp_scan_out] => :cp_scan_out
  port :pc_iu_event_bus_enable => [:iuq_cpl_top0, :pc_iu_event_bus_enable]
  port :pc_iu_event_count_mode => [:iuq_cpl_top0, :pc_iu_event_count_mode]
  port :spr_cp_perf_event_mux_ctrls => [:iuq_cpl_top0, :spr_cp_perf_event_mux_ctrls]
  port :iuq_cpl_top0_event_bus_in => [:iuq_cpl_top0, :event_bus_in]
  port [:iuq_cpl_top0, :event_bus_out] => :iuq_cpl_top0_event_bus_out
  port :rn_cp_iu6_t0_i0_vld => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_vld]
  port :iuq_cpl_top0_rn_cp_iu6_t0_i0_itag => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_itag]
  port :rn_cp_iu6_t0_i0_ucode => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_ucode]
  port :rn_cp_iu6_t0_i0_fuse_nop => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_fuse_nop]
  port :rn_cp_iu6_t0_i0_rte_lq => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_rte_lq]
  port :rn_cp_iu6_t0_i0_rte_sq => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_rte_sq]
  port :rn_cp_iu6_t0_i0_rte_fx0 => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_rte_fx0]
  port :rn_cp_iu6_t0_i0_rte_fx1 => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_rte_fx1]
  port :rn_cp_iu6_t0_i0_rte_axu0 => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_rte_axu0]
  port :rn_cp_iu6_t0_i0_rte_axu1 => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_rte_axu1]
  port :rn_cp_iu6_t0_i0_ifar => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_ifar]
  port :rn_cp_iu6_t0_i0_bta => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_bta]
  port :rn_cp_iu6_t0_i0_isram => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_isram]
  port :rn_cp_iu6_t0_i0_instr => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_instr]
  port :rn_cp_iu6_t0_i0_valop => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_valop]
  port :rn_cp_iu6_t0_i0_error => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_error]
  port :rn_cp_iu6_t0_i0_br_pred => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_br_pred]
  port :rn_cp_iu6_t0_i0_bh_update => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_bh_update]
  port :rn_cp_iu6_t0_i0_bh0_hist => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_bh0_hist]
  port :rn_cp_iu6_t0_i0_bh1_hist => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_bh1_hist]
  port :rn_cp_iu6_t0_i0_bh2_hist => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_bh2_hist]
  port :iuq_cpl_top0_rn_cp_iu6_t0_i0_gshare => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_gshare]
  port :rn_cp_iu6_t0_i0_ls_ptr => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_ls_ptr]
  port :rn_cp_iu6_t0_i0_match => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_match]
  port :rn_cp_iu6_t0_i0_type_fp => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_type_fp]
  port :rn_cp_iu6_t0_i0_type_ap => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_type_ap]
  port :rn_cp_iu6_t0_i0_type_spv => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_type_spv]
  port :rn_cp_iu6_t0_i0_type_st => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_type_st]
  port :rn_cp_iu6_t0_i0_async_block => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_async_block]
  port :rn_cp_iu6_t0_i0_np1_flush => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_np1_flush]
  port :rn_cp_iu6_t0_i0_t1_v => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_t1_v]
  port :rn_cp_iu6_t0_i0_t1_t => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_t1_t]
  port :rn_cp_iu6_t0_i0_t1_p => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_t1_p]
  port :rn_cp_iu6_t0_i0_t1_a => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_t1_a]
  port :rn_cp_iu6_t0_i0_t2_v => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_t2_v]
  port :rn_cp_iu6_t0_i0_t2_t => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_t2_t]
  port :rn_cp_iu6_t0_i0_t2_p => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_t2_p]
  port :rn_cp_iu6_t0_i0_t2_a => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_t2_a]
  port :rn_cp_iu6_t0_i0_t3_v => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_t3_v]
  port :rn_cp_iu6_t0_i0_t3_t => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_t3_t]
  port :rn_cp_iu6_t0_i0_t3_p => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_t3_p]
  port :rn_cp_iu6_t0_i0_t3_a => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_t3_a]
  port :rn_cp_iu6_t0_i0_btb_entry => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_btb_entry]
  port :rn_cp_iu6_t0_i0_btb_hist => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_btb_hist]
  port :rn_cp_iu6_t0_i0_bta_val => [:iuq_cpl_top0, :rn_cp_iu6_t0_i0_bta_val]
  port :rn_cp_iu6_t0_i1_vld => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_vld]
  port :iuq_cpl_top0_rn_cp_iu6_t0_i1_itag => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_itag]
  port :rn_cp_iu6_t0_i1_ucode => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_ucode]
  port :rn_cp_iu6_t0_i1_fuse_nop => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_fuse_nop]
  port :rn_cp_iu6_t0_i1_rte_lq => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_rte_lq]
  port :rn_cp_iu6_t0_i1_rte_sq => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_rte_sq]
  port :rn_cp_iu6_t0_i1_rte_fx0 => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_rte_fx0]
  port :rn_cp_iu6_t0_i1_rte_fx1 => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_rte_fx1]
  port :rn_cp_iu6_t0_i1_rte_axu0 => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_rte_axu0]
  port :rn_cp_iu6_t0_i1_rte_axu1 => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_rte_axu1]
  port :rn_cp_iu6_t0_i1_ifar => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_ifar]
  port :rn_cp_iu6_t0_i1_bta => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_bta]
  port :rn_cp_iu6_t0_i1_isram => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_isram]
  port :rn_cp_iu6_t0_i1_instr => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_instr]
  port :rn_cp_iu6_t0_i1_valop => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_valop]
  port :rn_cp_iu6_t0_i1_error => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_error]
  port :rn_cp_iu6_t0_i1_br_pred => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_br_pred]
  port :rn_cp_iu6_t0_i1_bh_update => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_bh_update]
  port :rn_cp_iu6_t0_i1_bh0_hist => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_bh0_hist]
  port :rn_cp_iu6_t0_i1_bh1_hist => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_bh1_hist]
  port :rn_cp_iu6_t0_i1_bh2_hist => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_bh2_hist]
  port :iuq_cpl_top0_rn_cp_iu6_t0_i1_gshare => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_gshare]
  port :rn_cp_iu6_t0_i1_ls_ptr => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_ls_ptr]
  port :rn_cp_iu6_t0_i1_match => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_match]
  port :rn_cp_iu6_t0_i1_type_fp => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_type_fp]
  port :rn_cp_iu6_t0_i1_type_ap => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_type_ap]
  port :rn_cp_iu6_t0_i1_type_spv => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_type_spv]
  port :rn_cp_iu6_t0_i1_type_st => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_type_st]
  port :rn_cp_iu6_t0_i1_async_block => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_async_block]
  port :rn_cp_iu6_t0_i1_np1_flush => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_np1_flush]
  port :rn_cp_iu6_t0_i1_t1_v => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_t1_v]
  port :rn_cp_iu6_t0_i1_t1_t => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_t1_t]
  port :rn_cp_iu6_t0_i1_t1_p => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_t1_p]
  port :rn_cp_iu6_t0_i1_t1_a => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_t1_a]
  port :rn_cp_iu6_t0_i1_t2_v => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_t2_v]
  port :rn_cp_iu6_t0_i1_t2_t => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_t2_t]
  port :rn_cp_iu6_t0_i1_t2_p => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_t2_p]
  port :rn_cp_iu6_t0_i1_t2_a => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_t2_a]
  port :rn_cp_iu6_t0_i1_t3_v => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_t3_v]
  port :rn_cp_iu6_t0_i1_t3_t => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_t3_t]
  port :rn_cp_iu6_t0_i1_t3_p => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_t3_p]
  port :rn_cp_iu6_t0_i1_t3_a => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_t3_a]
  port :rn_cp_iu6_t0_i1_btb_entry => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_btb_entry]
  port :rn_cp_iu6_t0_i1_btb_hist => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_btb_hist]
  port :rn_cp_iu6_t0_i1_bta_val => [:iuq_cpl_top0, :rn_cp_iu6_t0_i1_bta_val]
  port [:iuq_cpl_top0, :cp_rn_empty] => :cp_rn_empty
  port [:iuq_cpl_top0, :cp_async_block] => :cp_async_block
  port [:iuq_cpl_top0, :cp_rn_t0_i0_v] => :cp_rn_t0_i0_v
  port [:iuq_cpl_top0, :cp_rn_t0_i0_axu_exception_val] => :cp_rn_t0_i0_axu_exception_val
  port [:iuq_cpl_top0, :cp_rn_t0_i0_axu_exception] => :cp_rn_t0_i0_axu_exception
  port [:iuq_cpl_top0, :cp_rn_t0_i0_t1_v] => :cp_rn_t0_i0_t1_v
  port [:iuq_cpl_top0, :cp_rn_t0_i0_t1_t] => :cp_rn_t0_i0_t1_t
  port [:iuq_cpl_top0, :cp_rn_t0_i0_t1_p] => :cp_rn_t0_i0_t1_p
  port [:iuq_cpl_top0, :cp_rn_t0_i0_t1_a] => :cp_rn_t0_i0_t1_a
  port [:iuq_cpl_top0, :cp_rn_t0_i0_t2_v] => :cp_rn_t0_i0_t2_v
  port [:iuq_cpl_top0, :cp_rn_t0_i0_t2_t] => :cp_rn_t0_i0_t2_t
  port [:iuq_cpl_top0, :cp_rn_t0_i0_t2_p] => :cp_rn_t0_i0_t2_p
  port [:iuq_cpl_top0, :cp_rn_t0_i0_t2_a] => :cp_rn_t0_i0_t2_a
  port [:iuq_cpl_top0, :cp_rn_t0_i0_t3_v] => :cp_rn_t0_i0_t3_v
  port [:iuq_cpl_top0, :cp_rn_t0_i0_t3_t] => :cp_rn_t0_i0_t3_t
  port [:iuq_cpl_top0, :cp_rn_t0_i0_t3_p] => :cp_rn_t0_i0_t3_p
  port [:iuq_cpl_top0, :cp_rn_t0_i0_t3_a] => :cp_rn_t0_i0_t3_a
  port [:iuq_cpl_top0, :cp_rn_t0_i1_v] => :cp_rn_t0_i1_v
  port [:iuq_cpl_top0, :cp_rn_t0_i1_axu_exception_val] => :cp_rn_t0_i1_axu_exception_val
  port [:iuq_cpl_top0, :cp_rn_t0_i1_axu_exception] => :cp_rn_t0_i1_axu_exception
  port [:iuq_cpl_top0, :cp_rn_t0_i1_t1_v] => :cp_rn_t0_i1_t1_v
  port [:iuq_cpl_top0, :cp_rn_t0_i1_t1_t] => :cp_rn_t0_i1_t1_t
  port [:iuq_cpl_top0, :cp_rn_t0_i1_t1_p] => :cp_rn_t0_i1_t1_p
  port [:iuq_cpl_top0, :cp_rn_t0_i1_t1_a] => :cp_rn_t0_i1_t1_a
  port [:iuq_cpl_top0, :cp_rn_t0_i1_t2_v] => :cp_rn_t0_i1_t2_v
  port [:iuq_cpl_top0, :cp_rn_t0_i1_t2_t] => :cp_rn_t0_i1_t2_t
  port [:iuq_cpl_top0, :cp_rn_t0_i1_t2_p] => :cp_rn_t0_i1_t2_p
  port [:iuq_cpl_top0, :cp_rn_t0_i1_t2_a] => :cp_rn_t0_i1_t2_a
  port [:iuq_cpl_top0, :cp_rn_t0_i1_t3_v] => :cp_rn_t0_i1_t3_v
  port [:iuq_cpl_top0, :cp_rn_t0_i1_t3_t] => :cp_rn_t0_i1_t3_t
  port [:iuq_cpl_top0, :cp_rn_t0_i1_t3_p] => :cp_rn_t0_i1_t3_p
  port [:iuq_cpl_top0, :cp_rn_t0_i1_t3_a] => :cp_rn_t0_i1_t3_a
  port [:iuq_cpl_top0, :cp_bp_t0_val] => :iuq_cpl_top0_cp_bp_t0_val
  port [:iuq_cpl_top0, :cp_bp_t0_ifar] => :cp_bp_t0_ifar
  port [:iuq_cpl_top0, :cp_bp_t0_bh0_hist] => :cp_bp_t0_bh0_hist
  port [:iuq_cpl_top0, :cp_bp_t0_bh1_hist] => :cp_bp_t0_bh1_hist
  port [:iuq_cpl_top0, :cp_bp_t0_bh2_hist] => :cp_bp_t0_bh2_hist
  port [:iuq_cpl_top0, :cp_bp_t0_br_pred] => :iuq_cpl_top0_cp_bp_t0_br_pred
  port [:iuq_cpl_top0, :cp_bp_t0_br_taken] => :iuq_cpl_top0_cp_bp_t0_br_taken
  port [:iuq_cpl_top0, :cp_bp_t0_bh_update] => :iuq_cpl_top0_cp_bp_t0_bh_update
  port [:iuq_cpl_top0, :cp_bp_t0_bcctr] => :iuq_cpl_top0_cp_bp_t0_bcctr
  port [:iuq_cpl_top0, :cp_bp_t0_bclr] => :iuq_cpl_top0_cp_bp_t0_bclr
  port [:iuq_cpl_top0, :cp_bp_t0_getnia] => :iuq_cpl_top0_cp_bp_t0_getnia
  port [:iuq_cpl_top0, :cp_bp_t0_group] => :iuq_cpl_top0_cp_bp_t0_group
  port [:iuq_cpl_top0, :cp_bp_t0_lk] => :iuq_cpl_top0_cp_bp_t0_lk
  port [:iuq_cpl_top0, :cp_bp_t0_bh] => :cp_bp_t0_bh
  port [:iuq_cpl_top0, :cp_bp_t0_gshare] => :cp_bp_t0_gshare
  port [:iuq_cpl_top0, :cp_bp_t0_ls_ptr] => :cp_bp_t0_ls_ptr
  port [:iuq_cpl_top0, :cp_bp_t0_ctr] => :cp_bp_t0_ctr
  port [:iuq_cpl_top0, :cp_bp_t0_btb_entry] => :iuq_cpl_top0_cp_bp_t0_btb_entry
  port [:iuq_cpl_top0, :cp_bp_t0_btb_hist] => :cp_bp_t0_btb_hist
  port [:iuq_cpl_top0, :cp_dis_ivax] => :cp_dis_ivax
  port :lq0_iu_execute_vld => [:iuq_cpl_top0, :lq0_iu_execute_vld]
  port :lq0_iu_itag => [:iuq_cpl_top0, :lq0_iu_itag]
  port :lq0_iu_n_flush => [:iuq_cpl_top0, :lq0_iu_n_flush]
  port :lq0_iu_np1_flush => [:iuq_cpl_top0, :lq0_iu_np1_flush]
  port :lq0_iu_dacr_type => [:iuq_cpl_top0, :lq0_iu_dacr_type]
  port :lq0_iu_dacrw => [:iuq_cpl_top0, :lq0_iu_dacrw]
  port :lq0_iu_instr => [:iuq_cpl_top0, :lq0_iu_instr]
  port :lq0_iu_eff_addr => [:iuq_cpl_top0, :lq0_iu_eff_addr]
  port :lq0_iu_exception_val => [:iuq_cpl_top0, :lq0_iu_exception_val]
  port :lq0_iu_exception => [:iuq_cpl_top0, :lq0_iu_exception]
  port :lq0_iu_flush2ucode => [:iuq_cpl_top0, :lq0_iu_flush2ucode]
  port :lq0_iu_flush2ucode_type => [:iuq_cpl_top0, :lq0_iu_flush2ucode_type]
  port :lq0_iu_recirc_val => [:iuq_cpl_top0, :lq0_iu_recirc_val]
  port :lq0_iu_dear_val => [:iuq_cpl_top0, :lq0_iu_dear_val]
  port :lq1_iu_execute_vld => [:iuq_cpl_top0, :lq1_iu_execute_vld]
  port :lq1_iu_itag => [:iuq_cpl_top0, :lq1_iu_itag]
  port :lq1_iu_n_flush => [:iuq_cpl_top0, :lq1_iu_n_flush]
  port :lq1_iu_np1_flush => [:iuq_cpl_top0, :lq1_iu_np1_flush]
  port :lq1_iu_exception_val => [:iuq_cpl_top0, :lq1_iu_exception_val]
  port :lq1_iu_exception => [:iuq_cpl_top0, :lq1_iu_exception]
  port :lq1_iu_dacr_type => [:iuq_cpl_top0, :lq1_iu_dacr_type]
  port :lq1_iu_dacrw => [:iuq_cpl_top0, :lq1_iu_dacrw]
  port :lq1_iu_perf_events => [:iuq_cpl_top0, :lq1_iu_perf_events]
  port [:iuq_cpl_top0, :iu_lq_i0_completed] => :iu_lq_i0_completed
  port [:iuq_cpl_top0, :iu_lq_i1_completed] => :iu_lq_i1_completed
  port [:iuq_cpl_top0, :iu_lq_t0_i0_completed_itag] => :iu_lq_t0_i0_completed_itag_int
  port [:iuq_cpl_top0, :iu_lq_t0_i1_completed_itag] => :iu_lq_t0_i1_completed_itag_int
  port [:iuq_cpl_top0, :iu_lq_recirc_val] => :iu_lq_recirc_val
  port :br_iu_execute_vld => [:iuq_cpl_top0, :br_iu_execute_vld]
  port :br_iu_itag => [:iuq_cpl_top0, :br_iu_itag]
  port :br_iu_redirect => [:iuq_cpl_top0, :br_iu_redirect]
  port :br_iu_bta => [:iuq_cpl_top0, :br_iu_bta]
  port :br_iu_taken => [:iuq_cpl_top0, :br_iu_taken]
  port :br_iu_perf_events => [:iuq_cpl_top0, :br_iu_perf_events]
  port :xu_iu_execute_vld => [:iuq_cpl_top0, :xu_iu_execute_vld]
  port :xu_iu_itag => [:iuq_cpl_top0, :xu_iu_itag]
  port :xu_iu_n_flush => [:iuq_cpl_top0, :xu_iu_n_flush]
  port :xu_iu_np1_flush => [:iuq_cpl_top0, :xu_iu_np1_flush]
  port :xu_iu_flush2ucode => [:iuq_cpl_top0, :xu_iu_flush2ucode]
  port :xu_iu_exception_val => [:iuq_cpl_top0, :xu_iu_exception_val]
  port :xu_iu_exception => [:iuq_cpl_top0, :xu_iu_exception]
  port :xu_iu_mtiar => [:iuq_cpl_top0, :xu_iu_mtiar]
  port :xu_iu_bta => [:iuq_cpl_top0, :xu_iu_bta]
  port :xu_iu_perf_events => [:iuq_cpl_top0, :xu_iu_perf_events]
  port :xu1_iu_execute_vld => [:iuq_cpl_top0, :xu1_iu_execute_vld]
  port :xu1_iu_itag => [:iuq_cpl_top0, :xu1_iu_itag]
  port :axu0_iu_execute_vld => [:iuq_cpl_top0, :axu0_iu_execute_vld]
  port :axu0_iu_itag => [:iuq_cpl_top0, :axu0_iu_itag]
  port :axu0_iu_n_flush => [:iuq_cpl_top0, :axu0_iu_n_flush]
  port :axu0_iu_np1_flush => [:iuq_cpl_top0, :axu0_iu_np1_flush]
  port :axu0_iu_n_np1_flush => [:iuq_cpl_top0, :axu0_iu_n_np1_flush]
  port :axu0_iu_flush2ucode => [:iuq_cpl_top0, :axu0_iu_flush2ucode]
  port :axu0_iu_flush2ucode_type => [:iuq_cpl_top0, :axu0_iu_flush2ucode_type]
  port :axu0_iu_exception_val => [:iuq_cpl_top0, :axu0_iu_exception_val]
  port :axu0_iu_exception => [:iuq_cpl_top0, :axu0_iu_exception]
  port :axu0_iu_perf_events => [:iuq_cpl_top0, :axu0_iu_perf_events]
  port :axu1_iu_execute_vld => [:iuq_cpl_top0, :axu1_iu_execute_vld]
  port :axu1_iu_itag => [:iuq_cpl_top0, :axu1_iu_itag]
  port :axu1_iu_n_flush => [:iuq_cpl_top0, :axu1_iu_n_flush]
  port :axu1_iu_np1_flush => [:iuq_cpl_top0, :axu1_iu_np1_flush]
  port :axu1_iu_flush2ucode => [:iuq_cpl_top0, :axu1_iu_flush2ucode]
  port :axu1_iu_flush2ucode_type => [:iuq_cpl_top0, :axu1_iu_flush2ucode_type]
  port :axu1_iu_exception_val => [:iuq_cpl_top0, :axu1_iu_exception_val]
  port :axu1_iu_exception => [:iuq_cpl_top0, :axu1_iu_exception]
  port :axu1_iu_perf_events => [:iuq_cpl_top0, :axu1_iu_perf_events]
  port :an_ac_uncond_dbg_event => [:iuq_cpl_top0, :an_ac_uncond_dbg_event]
  port :xu_iu_external_mchk => [:iuq_cpl_top0, :xu_iu_external_mchk]
  port :xu_iu_ext_interrupt => [:iuq_cpl_top0, :xu_iu_ext_interrupt]
  port :xu_iu_dec_interrupt => [:iuq_cpl_top0, :xu_iu_dec_interrupt]
  port :xu_iu_udec_interrupt => [:iuq_cpl_top0, :xu_iu_udec_interrupt]
  port :xu_iu_perf_interrupt => [:iuq_cpl_top0, :xu_iu_perf_interrupt]
  port :xu_iu_fit_interrupt => [:iuq_cpl_top0, :xu_iu_fit_interrupt]
  port :xu_iu_crit_interrupt => [:iuq_cpl_top0, :xu_iu_crit_interrupt]
  port :xu_iu_wdog_interrupt => [:iuq_cpl_top0, :xu_iu_wdog_interrupt]
  port :xu_iu_gwdog_interrupt => [:iuq_cpl_top0, :xu_iu_gwdog_interrupt]
  port :xu_iu_gfit_interrupt => [:iuq_cpl_top0, :xu_iu_gfit_interrupt]
  port :xu_iu_gdec_interrupt => [:iuq_cpl_top0, :xu_iu_gdec_interrupt]
  port :xu_iu_dbell_interrupt => [:iuq_cpl_top0, :xu_iu_dbell_interrupt]
  port :xu_iu_cdbell_interrupt => [:iuq_cpl_top0, :xu_iu_cdbell_interrupt]
  port :xu_iu_gdbell_interrupt => [:iuq_cpl_top0, :xu_iu_gdbell_interrupt]
  port :xu_iu_gcdbell_interrupt => [:iuq_cpl_top0, :xu_iu_gcdbell_interrupt]
  port :xu_iu_gmcdbell_interrupt => [:iuq_cpl_top0, :xu_iu_gmcdbell_interrupt]
  port :xu_iu_dbsr_ide => [:iuq_cpl_top0, :xu_iu_dbsr_ide]
  port :xu_iu_t0_rest_ifar => [:iuq_cpl_top0, :xu_iu_t0_rest_ifar]
  port :axu0_iu_async_fex => [:iuq_cpl_top0, :axu0_iu_async_fex]
  port [:iuq_cpl_top0, :cp_is_isync] => :cp_ic_is_isync
  port [:iuq_cpl_top0, :cp_is_csync] => :cp_ic_is_csync
  port [:iuq_cpl_top0, :iu_flush] => :iu_flush
  port [:iuq_cpl_top0, :cp_flush_into_uc] => :cp_flush_into_uc
  port [:iuq_cpl_top0, :cp_uc_t0_flush_ifar] => :cp_uc_t0_flush_ifar
  port [:iuq_cpl_top0, :cp_uc_np1_flush] => :cp_uc_np1_flush
  port [:iuq_cpl_top0, :cp_flush] => :cp_flush_internal
  port [:iuq_cpl_top0, :cp_t0_next_itag] => :cp_t0_next_itag
  port [:iuq_cpl_top0, :cp_t0_flush_itag] => :cp_t0_flush_itag
  port [:iuq_cpl_top0, :cp_t0_flush_ifar] => :cp_t0_flush_ifar_internal
  port [:iuq_cpl_top0, :cp_iu0_flush_2ucode] => :cp_iu0_flush_2ucode
  port [:iuq_cpl_top0, :cp_iu0_flush_2ucode_type] => :cp_iu0_flush_2ucode_type
  port [:iuq_cpl_top0, :cp_iu0_flush_nonspec] => :cp_iu0_flush_nonspec
  port :pc_iu_init_reset => [:iuq_cpl_top0, :pc_iu_init_reset]
  port [:iuq_cpl_top0, :cp_rn_uc_credit_free] => :cp_rn_uc_credit_free
  port [:iuq_cpl_top0, :iu_xu_rfi] => :iu_xu_rfi
  port [:iuq_cpl_top0, :iu_xu_rfgi] => :iu_xu_rfgi
  port [:iuq_cpl_top0, :iu_xu_rfci] => :iu_xu_rfci
  port [:iuq_cpl_top0, :iu_xu_rfmci] => :iu_xu_rfmci
  port [:iuq_cpl_top0, :iu_xu_int] => :iu_xu_int
  port [:iuq_cpl_top0, :iu_xu_gint] => :iu_xu_gint
  port [:iuq_cpl_top0, :iu_xu_cint] => :iu_xu_cint
  port [:iuq_cpl_top0, :iu_xu_mcint] => :iu_xu_mcint
  port [:iuq_cpl_top0, :iu_xu_dear_update] => :iu_xu_dear_update
  port [:iuq_cpl_top0, :iu_spr_eheir_update] => :iu_spr_eheir_update
  port [:iuq_cpl_top0, :iu_xu_t0_nia] => :iu_xu_t0_nia
  port [:iuq_cpl_top0, :iu_xu_t0_esr] => :iu_xu_t0_esr
  port [:iuq_cpl_top0, :iu_xu_t0_mcsr] => :iu_xu_t0_mcsr
  port [:iuq_cpl_top0, :iu_xu_t0_dbsr] => :iu_xu_t0_dbsr
  port [:iuq_cpl_top0, :iu_xu_t0_dear] => :iu_xu_t0_dear
  port [:iuq_cpl_top0, :iu_spr_t0_eheir] => :iu_spr_t0_eheir
  port :xu_iu_t0_dbcr0_dac1 => [:iuq_cpl_top0, :xu_iu_t0_dbcr0_dac1]
  port :xu_iu_t0_dbcr0_dac2 => [:iuq_cpl_top0, :xu_iu_t0_dbcr0_dac2]
  port :xu_iu_t0_dbcr0_dac3 => [:iuq_cpl_top0, :xu_iu_t0_dbcr0_dac3]
  port :xu_iu_t0_dbcr0_dac4 => [:iuq_cpl_top0, :xu_iu_t0_dbcr0_dac4]
  port [:iuq_cpl_top0, :iu_xu_dbsr_update] => :iu_xu_dbsr_update
  port [:iuq_cpl_top0, :iu_xu_dbsr_ude] => :iu_xu_dbsr_ude
  port [:iuq_cpl_top0, :iu_xu_dbsr_ide] => :iu_xu_dbsr_ide
  port [:iuq_cpl_top0, :iu_xu_esr_update] => :iu_xu_esr_update
  port [:iuq_cpl_top0, :iu_xu_act] => :iu_xu_act
  port [:iuq_cpl_top0, :iu_xu_dbell_taken] => :iu_xu_dbell_taken
  port [:iuq_cpl_top0, :iu_xu_cdbell_taken] => :iu_xu_cdbell_taken
  port [:iuq_cpl_top0, :iu_xu_gdbell_taken] => :iu_xu_gdbell_taken
  port [:iuq_cpl_top0, :iu_xu_gcdbell_taken] => :iu_xu_gcdbell_taken
  port [:iuq_cpl_top0, :iu_xu_gmcdbell_taken] => :iu_xu_gmcdbell_taken
  port [:iuq_cpl_top0, :iu_xu_instr_cpl] => :iu_xu_instr_cpl
  port :xu_iu_np1_async_flush => [:iuq_cpl_top0, :xu_iu_np1_async_flush]
  port [:iuq_cpl_top0, :iu_xu_async_complete] => :iu_xu_async_complete
  port :dp_cp_hold_req => [:iuq_cpl_top0, :dp_cp_hold_req]
  port [:iuq_cpl_top0, :iu_mm_hold_ack] => :iu_mm_hold_ack
  port :dp_cp_bus_snoop_hold_req => [:iuq_cpl_top0, :dp_cp_bus_snoop_hold_req]
  port [:iuq_cpl_top0, :iu_mm_bus_snoop_hold_ack] => :iu_mm_bus_snoop_hold_ack_int
  port :xu_iu_msr_de => [:iuq_cpl_top0, :xu_iu_msr_de]
  port :xu_iu_msr_pr => [:iuq_cpl_top0, :xu_iu_msr_pr]
  port :xu_iu_msr_cm => [:iuq_cpl_top0, :xu_iu_msr_cm]
  port :xu_iu_msr_gs => [:iuq_cpl_top0, :xu_iu_msr_gs]
  port :xu_iu_msr_me => [:iuq_cpl_top0, :xu_iu_msr_me]
  port :xu_iu_dbcr0_edm => [:iuq_cpl_top0, :xu_iu_dbcr0_edm]
  port :xu_iu_dbcr0_idm => [:iuq_cpl_top0, :xu_iu_dbcr0_idm]
  port :xu_iu_dbcr0_icmp => [:iuq_cpl_top0, :xu_iu_dbcr0_icmp]
  port :xu_iu_dbcr0_brt => [:iuq_cpl_top0, :xu_iu_dbcr0_brt]
  port :xu_iu_dbcr0_irpt => [:iuq_cpl_top0, :xu_iu_dbcr0_irpt]
  port :xu_iu_dbcr0_trap => [:iuq_cpl_top0, :xu_iu_dbcr0_trap]
  port :xu_iu_iac1_en => [:iuq_cpl_top0, :xu_iu_iac1_en]
  port :xu_iu_iac2_en => [:iuq_cpl_top0, :xu_iu_iac2_en]
  port :xu_iu_iac3_en => [:iuq_cpl_top0, :xu_iu_iac3_en]
  port :xu_iu_iac4_en => [:iuq_cpl_top0, :xu_iu_iac4_en]
  port :xu_iu_dbcr0_ret => [:iuq_cpl_top0, :xu_iu_dbcr0_ret]
  port :xu_iu_dbcr1_iac12m => [:iuq_cpl_top0, :xu_iu_dbcr1_iac12m]
  port :xu_iu_dbcr1_iac34m => [:iuq_cpl_top0, :xu_iu_dbcr1_iac34m]
  port :lq_iu_spr_dbcr3_ivc => [:iuq_cpl_top0, :lq_iu_spr_dbcr3_ivc]
  port :xu_iu_epcr_extgs => [:iuq_cpl_top0, :xu_iu_epcr_extgs]
  port :xu_iu_epcr_dtlbgs => [:iuq_cpl_top0, :xu_iu_epcr_dtlbgs]
  port :xu_iu_epcr_itlbgs => [:iuq_cpl_top0, :xu_iu_epcr_itlbgs]
  port :xu_iu_epcr_dsigs => [:iuq_cpl_top0, :xu_iu_epcr_dsigs]
  port :xu_iu_epcr_isigs => [:iuq_cpl_top0, :xu_iu_epcr_isigs]
  port :xu_iu_epcr_duvd => [:iuq_cpl_top0, :xu_iu_epcr_duvd]
  port :xu_iu_epcr_icm => [:iuq_cpl_top0, :xu_iu_epcr_icm]
  port :xu_iu_epcr_gicm => [:iuq_cpl_top0, :xu_iu_epcr_gicm]
  port :xu_iu_spr_ccr2_en_dcr => [:iuq_cpl_top0, :xu_iu_spr_ccr2_en_dcr]
  port :xu_iu_spr_ccr2_ucode_dis => [:iuq_cpl_top0, :xu_iu_spr_ccr2_ucode_dis]
  port :xu_iu_hid_mmu_mode => [:iuq_cpl_top0, :xu_iu_hid_mmu_mode]
  port :xu_iu_xucr4_mmu_mchk => [:iuq_cpl_top0, :xu_iu_xucr4_mmu_mchk]
  port [:iuq_cpl_top0, :iu_xu_quiesce] => :iu_xu_quiesce
  port [:iuq_cpl_top0, :iu_pc_quiesce] => :iu_pc_quiesce
  port :iuq_cpl_top0_mm_iu_ierat_rel_val => [:iuq_cpl_top0, :mm_iu_ierat_rel_val]
  port :mm_iu_ierat_pt_fault => [:iuq_cpl_top0, :mm_iu_ierat_pt_fault]
  port :mm_iu_ierat_lrat_miss => [:iuq_cpl_top0, :mm_iu_ierat_lrat_miss]
  port :mm_iu_ierat_tlb_inelig => [:iuq_cpl_top0, :mm_iu_ierat_tlb_inelig]
  port :mm_iu_tlb_multihit_err => [:iuq_cpl_top0, :mm_iu_tlb_multihit_err]
  port :mm_iu_tlb_par_err => [:iuq_cpl_top0, :mm_iu_tlb_par_err]
  port :mm_iu_lru_par_err => [:iuq_cpl_top0, :mm_iu_lru_par_err]
  port :mm_iu_tlb_miss => [:iuq_cpl_top0, :mm_iu_tlb_miss]
  port :mm_iu_reload_hit => [:iuq_cpl_top0, :mm_iu_reload_hit]
  port :iuq_cpl_top0_mm_iu_ierat_mmucr1 => [:iuq_cpl_top0, :mm_iu_ierat_mmucr1]
  port :ic_cp_nonspec_hit => [:iuq_cpl_top0, :ic_cp_nonspec_hit]
  port [:iuq_cpl_top0, :cp_mm_except_taken_t0] => :cp_mm_except_taken_t0
  port :xu_iu_single_instr_mode => [:iuq_cpl_top0, :xu_iu_single_instr_mode]
  port :spr_single_issue => [:iuq_cpl_top0, :spr_single_issue]
  port :spr_ivpr => [:iuq_cpl_top0, :spr_ivpr]
  port :spr_givpr => [:iuq_cpl_top0, :spr_givpr]
  port :spr_iac1 => [:iuq_cpl_top0, :spr_iac1]
  port :spr_iac2 => [:iuq_cpl_top0, :spr_iac2]
  port :spr_iac3 => [:iuq_cpl_top0, :spr_iac3]
  port :spr_iac4 => [:iuq_cpl_top0, :spr_iac4]
  port [:iuq_cpl_top0, :iu_rf_t0_xer_p] => :iu_rf_t0_xer_p
  port :pc_iu_ram_active => [:iuq_cpl_top0, :pc_iu_ram_active]
  port :pc_iu_ram_flush_thread => [:iuq_cpl_top0, :pc_iu_ram_flush_thread]
  port :xu_iu_msrovride_enab => [:iuq_cpl_top0, :xu_iu_msrovride_enab]
  port [:iuq_cpl_top0, :iu_pc_ram_done] => :iu_pc_ram_done_int
  port [:iuq_cpl_top0, :iu_pc_ram_interrupt] => :iu_pc_ram_interrupt
  port [:iuq_cpl_top0, :iu_pc_ram_unsupported] => :iu_pc_ram_unsupported
  port :pc_iu_stop => [:iuq_cpl_top0, :pc_iu_stop]
  port :pc_iu_step => [:iuq_cpl_top0, :pc_iu_step]
  port :pc_iu_t0_dbg_action => [:iuq_cpl_top0, :pc_iu_t0_dbg_action]
  port [:iuq_cpl_top0, :iu_pc_step_done] => :iu_pc_step_done
  port [:iuq_cpl_top0, :iu_pc_stop_dbg_event] => :iu_pc_stop_dbg_event
  port [:iuq_cpl_top0, :iu_pc_err_debug_event] => :iu_pc_err_debug_event
  port [:iuq_cpl_top0, :iu_pc_attention_instr] => :iu_pc_attention_instr
  port [:iuq_cpl_top0, :iu_pc_err_mchk_disabled] => :iu_pc_err_mchk_disabled
  port [:iuq_cpl_top0, :ac_an_debug_trigger] => :ac_an_debug_trigger
  port [:iuq_cpl_top0, :iu_xu_stop] => :iu_xu_stop_internal
  port :pc_iu_trace_bus_enable => [:iuq_cpl_top0, :pc_iu_trace_bus_enable]
  port :pc_iu_debug_mux2_ctrls => [:iuq_cpl_top0, :pc_iu_debug_mux_ctrls]
  port :ifetch_debug_bus_out => [:iuq_cpl_top0, :debug_bus_in]
  port [:iuq_cpl_top0, :debug_bus_out] => :debug_bus_out
  port :ifetch_coretrace_ctrls_out => [:iuq_cpl_top0, :coretrace_ctrls_in]
  port [:iuq_cpl_top0, :coretrace_ctrls_out] => :coretrace_ctrls_out
  port :vdd => [:iuq_cpl_top0, :vdd]
  port :gnd => [:iuq_cpl_top0, :gnd]

  instance :perv_3to2_reg, TriPlat
  port :vdd => [:perv_3to2_reg, :vd]
  port :gnd => [:perv_3to2_reg, :gd]
  port :clk => [:perv_3to2_reg, :clk]
  port :rst => [:perv_3to2_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_3to2_reg, :flush]
  port :perv_3to2_reg_din => [:perv_3to2_reg, :din]
  port [:perv_3to2_reg, :q] => :perv_3to2_reg_q

  behavior do
    mm_iu_reload_hit <= (mm_iu_ierat_rel_val[4] & mm_iu_ierat_rel_val[0])
    cp_flush <= cp_flush_internal
    iu_xu_stop <= iu_xu_stop_internal
    cp_t0_flush_ifar <= cp_t0_flush_ifar_internal
    iu_mm_bus_snoop_hold_ack <= iu_mm_bus_snoop_hold_ack_int
    tidn <= lit(0, width: 1)
    tiup <= lit(1, width: 1)
    cp_ib_iu4_hold <= lit(0, width: 1)
    cp_is_isync <= cp_ic_is_isync
    cp_is_csync <= cp_ic_is_csync
    iu_lq_t0_i0_completed_itag <= iu_lq_t0_i0_completed_itag_int
    iu_lq_t0_i1_completed_itag <= iu_lq_t0_i1_completed_itag_int
    iu_event_bus_out <= iuq_cpl_top0_event_bus_out
    iu_rv_iu6_t0_i0_vld <= rn_cp_iu6_t0_i0_vld
    iu_rv_iu6_t0_i0_itag <= rn_cp_iu6_t0_i0_itag
    iu_rv_iu6_t0_i0_ucode <= rn_cp_iu6_t0_i0_ucode
    iu_rv_iu6_t0_i0_rte_lq <= rn_cp_iu6_t0_i0_rte_lq
    iu_rv_iu6_t0_i0_rte_sq <= rn_cp_iu6_t0_i0_rte_sq
    iu_rv_iu6_t0_i0_rte_fx0 <= rn_cp_iu6_t0_i0_rte_fx0
    iu_rv_iu6_t0_i0_rte_fx1 <= rn_cp_iu6_t0_i0_rte_fx1
    iu_rv_iu6_t0_i0_rte_axu0 <= rn_cp_iu6_t0_i0_rte_axu0
    iu_rv_iu6_t0_i0_rte_axu1 <= rn_cp_iu6_t0_i0_rte_axu1
    iu_rv_iu6_t0_i0_instr <= rn_cp_iu6_t0_i0_instr
    iu_rv_iu6_t0_i0_ifar <= rn_cp_iu6_t0_i0_ifar
    iu_rv_iu6_t0_i0_bta <= rn_cp_iu6_t0_i0_bta
    iu_rv_iu6_t0_i0_br_pred <= rn_cp_iu6_t0_i0_br_pred
    iu_rv_iu6_t0_i0_bh_update <= rn_cp_iu6_t0_i0_bh_update
    iu_rv_iu6_t0_i0_gshare <= rn_cp_iu6_t0_i0_gshare
    iu_rv_iu6_t0_i0_ls_ptr <= rn_cp_iu6_t0_i0_ls_ptr
    iu_rv_iu6_t0_i0_t1_v <= rn_cp_iu6_t0_i0_t1_v
    iu_rv_iu6_t0_i0_t1_t <= rn_cp_iu6_t0_i0_t1_t
    iu_rv_iu6_t0_i0_t1_p <= rn_cp_iu6_t0_i0_t1_p
    iu_rv_iu6_t0_i0_t2_v <= rn_cp_iu6_t0_i0_t2_v
    iu_rv_iu6_t0_i0_t2_p <= rn_cp_iu6_t0_i0_t2_p
    iu_rv_iu6_t0_i0_t2_t <= rn_cp_iu6_t0_i0_t2_t
    iu_rv_iu6_t0_i0_t3_v <= rn_cp_iu6_t0_i0_t3_v
    iu_rv_iu6_t0_i0_t3_p <= rn_cp_iu6_t0_i0_t3_p
    iu_rv_iu6_t0_i0_t3_t <= rn_cp_iu6_t0_i0_t3_t
    iu_rv_iu6_t0_i0_bta_val <= rn_cp_iu6_t0_i0_bta_val
    iu_rv_iu6_t0_i1_vld <= rn_cp_iu6_t0_i1_vld
    iu_rv_iu6_t0_i1_itag <= rn_cp_iu6_t0_i1_itag
    iu_rv_iu6_t0_i1_ucode <= rn_cp_iu6_t0_i1_ucode
    iu_rv_iu6_t0_i1_rte_lq <= rn_cp_iu6_t0_i1_rte_lq
    iu_rv_iu6_t0_i1_rte_sq <= rn_cp_iu6_t0_i1_rte_sq
    iu_rv_iu6_t0_i1_rte_fx0 <= rn_cp_iu6_t0_i1_rte_fx0
    iu_rv_iu6_t0_i1_rte_fx1 <= rn_cp_iu6_t0_i1_rte_fx1
    iu_rv_iu6_t0_i1_rte_axu0 <= rn_cp_iu6_t0_i1_rte_axu0
    iu_rv_iu6_t0_i1_rte_axu1 <= rn_cp_iu6_t0_i1_rte_axu1
    iu_rv_iu6_t0_i1_instr <= rn_cp_iu6_t0_i1_instr
    iu_rv_iu6_t0_i1_ifar <= rn_cp_iu6_t0_i1_ifar
    iu_rv_iu6_t0_i1_bta <= rn_cp_iu6_t0_i1_bta
    iu_rv_iu6_t0_i1_br_pred <= rn_cp_iu6_t0_i1_br_pred
    iu_rv_iu6_t0_i1_bh_update <= rn_cp_iu6_t0_i1_bh_update
    iu_rv_iu6_t0_i1_gshare <= rn_cp_iu6_t0_i1_gshare
    iu_rv_iu6_t0_i1_ls_ptr <= rn_cp_iu6_t0_i1_ls_ptr
    iu_rv_iu6_t0_i1_t1_v <= rn_cp_iu6_t0_i1_t1_v
    iu_rv_iu6_t0_i1_t1_t <= rn_cp_iu6_t0_i1_t1_t
    iu_rv_iu6_t0_i1_t1_p <= rn_cp_iu6_t0_i1_t1_p
    iu_rv_iu6_t0_i1_t2_v <= rn_cp_iu6_t0_i1_t2_v
    iu_rv_iu6_t0_i1_t2_p <= rn_cp_iu6_t0_i1_t2_p
    iu_rv_iu6_t0_i1_t2_t <= rn_cp_iu6_t0_i1_t2_t
    iu_rv_iu6_t0_i1_t3_v <= rn_cp_iu6_t0_i1_t3_v
    iu_rv_iu6_t0_i1_t3_p <= rn_cp_iu6_t0_i1_t3_p
    iu_rv_iu6_t0_i1_t3_t <= rn_cp_iu6_t0_i1_t3_t
    iu_rv_iu6_t0_i1_bta_val <= rn_cp_iu6_t0_i1_bta_val
    cp_axu_i1_t1_v <= cp_rn_t0_i1_t1_v
    cp_axu_i0_t1_v <= cp_rn_t0_i0_t1_v
    cp_axu_t0_i0_t1_t <= cp_rn_t0_i0_t1_t
    cp_axu_t0_i0_t1_p <= cp_rn_t0_i0_t1_p
    cp_axu_t0_i1_t1_t <= cp_rn_t0_i1_t1_t
    cp_axu_t0_i1_t1_p <= cp_rn_t0_i1_t1_p
    iu_pc_ram_done <= iu_pc_ram_done_int
    g8t_clkoff_b <= lit(1, width: 1)
    g8t_d_mode <= lit(0, width: 1)
    g8t_delay_lclkr <= lit(0, width: 5)
    g8t_mpw1_b <= lit(31, width: 5)
    g8t_mpw2_b <= lit(1, width: 1)
    g6t_clkoff_b <= lit(1, width: 1)
    g6t_act_dis <= lit(0, width: 1)
    g6t_d_mode <= lit(0, width: 1)
    g6t_delay_lclkr <= lit(0, width: 4)
    g6t_mpw1_b <= lit(31, width: 5)
    g6t_mpw2_b <= lit(1, width: 1)
    cam_clkoff_b <= lit(1, width: 1)
    cam_act_dis <= lit(0, width: 1)
    cam_d_mode <= lit(0, width: 1)
    cam_delay_lclkr <= lit(0, width: 5)
    cam_mpw1_b <= lit(31, width: 5)
    cam_mpw2_b <= lit(1, width: 1)
    btb_scan_in <= lit(0, width: 1)
    func_scan_in <= lit(0, width: 1)
    ac_ccfg_scan_in <= lit(0, width: 1)
    time_scan_in <= lit(0, width: 1)
    repr_scan_in <= lit(0, width: 1)
    abst_scan_in <= lit(0, width: 3)
    regf_scan_in <= lit(0, width: 5)
    bp_scan_in <= lit(0, width: 2)
    ram_scan_in <= lit(0, width: 1)
    uc_scan_in <= lit(0, width: 1)
    dbg1_scan_in <= lit(0, width: 1)
    bh0_scan_in <= lit(0, width: 1)
    bh1_scan_in <= lit(0, width: 1)
    bh2_scan_in <= lit(0, width: 1)
    slice_scan_in <= lit(0, width: 8)
    cp_scan_in <= lit(0, width: 2)
    iuq_btb0_data_in <= ex5_btb_wr_data[63..21]
    iuq_ifetch0_pc_iu_bo_select <= pc_iu_bo_select[4..1]
    iuq_ifetch0_event_bus_in <= iu_event_bus_in
    bht0_time_scan_in <= lit(0, width: 1)
    bht0_abst_scan_in <= lit(0, width: 1)
    bht0_repr_scan_in <= lit(0, width: 1)
    bht0_pc_iu_abist_raddr_0 <= pc_iu_abist_raddr_0[6..0]
    bht0_pc_iu_bo_select <= pc_iu_bo_select[4]
    bht1_time_scan_in <= lit(0, width: 1)
    bht1_abst_scan_in <= lit(0, width: 1)
    bht1_repr_scan_in <= lit(0, width: 1)
    bht1_pc_iu_abist_raddr_0 <= pc_iu_abist_raddr_0[6..0]
    bht1_pc_iu_bo_select <= pc_iu_bo_select[4]
    bht2_time_scan_in <= lit(0, width: 1)
    bht2_abst_scan_in <= lit(0, width: 1)
    bht2_repr_scan_in <= lit(0, width: 1)
    bht2_pc_iu_abist_raddr_0 <= pc_iu_abist_raddr_0[6..0]
    bht2_pc_iu_bo_select <= pc_iu_bo_select[4]
    iuq_cpl_top0_event_bus_in <= event_bus_in_3_0
    iuq_cpl_top0_rn_cp_iu6_t0_i0_itag <= rn_cp_iu6_t0_i0_itag[5..0]
    iuq_cpl_top0_rn_cp_iu6_t0_i0_gshare <= rn_cp_iu6_t0_i0_gshare[17..8]
    iuq_cpl_top0_rn_cp_iu6_t0_i1_itag <= rn_cp_iu6_t0_i1_itag[5..0]
    iuq_cpl_top0_rn_cp_iu6_t0_i1_gshare <= rn_cp_iu6_t0_i1_gshare[17..8]
    cp_bp_val <= iuq_cpl_top0_cp_bp_t0_val
    cp_bp_br_pred <= iuq_cpl_top0_cp_bp_t0_br_pred
    cp_bp_br_taken <= iuq_cpl_top0_cp_bp_t0_br_taken
    cp_bp_bh_update <= iuq_cpl_top0_cp_bp_t0_bh_update
    cp_bp_bcctr <= iuq_cpl_top0_cp_bp_t0_bcctr
    cp_bp_bclr <= iuq_cpl_top0_cp_bp_t0_bclr
    cp_bp_getNIA <= iuq_cpl_top0_cp_bp_t0_getnia
    cp_bp_group <= iuq_cpl_top0_cp_bp_t0_group
    cp_bp_lk <= iuq_cpl_top0_cp_bp_t0_lk
    cp_bp_btb_entry <= iuq_cpl_top0_cp_bp_t0_btb_entry
    iuq_cpl_top0_mm_iu_ierat_rel_val <= mm_iu_ierat_rel_val[4]
    iuq_cpl_top0_mm_iu_ierat_mmucr1 <= mm_iu_ierat_mmucr1[5..4]
    perv_3to2_reg_din <= cat(
      pc_iu_func_slp_sl_thold_3, pc_iu_func_nsl_thold_3, pc_iu_func_slp_nsl_thold_3,
      pc_iu_func_sl_thold_3, pc_iu_cfg_slp_sl_thold_3, pc_iu_regf_slp_sl_thold_3,
      pc_iu_time_sl_thold_3, pc_iu_abst_sl_thold_3, pc_iu_abst_slp_sl_thold_3, pc_iu_repr_sl_thold_3,
      pc_iu_ary_nsl_thold_3, pc_iu_ary_slp_nsl_thold_3, pc_iu_bolt_sl_thold_3, pc_iu_sg_3,
      pc_iu_fce_3
    )
    pc_iu_fce_2 <= perv_3to2_reg_q[0]
    pc_iu_sg_2 <= perv_3to2_reg_q[1]
    pc_iu_bolt_sl_thold_2 <= perv_3to2_reg_q[2]
    pc_iu_ary_slp_nsl_thold_2 <= perv_3to2_reg_q[3]
    pc_iu_ary_nsl_thold_2 <= perv_3to2_reg_q[4]
    pc_iu_repr_sl_thold_2 <= perv_3to2_reg_q[5]
    pc_iu_abst_slp_sl_thold_2 <= perv_3to2_reg_q[6]
    pc_iu_abst_sl_thold_2 <= perv_3to2_reg_q[7]
    pc_iu_time_sl_thold_2 <= perv_3to2_reg_q[8]
    pc_iu_regf_slp_sl_thold_2 <= perv_3to2_reg_q[9]
    pc_iu_cfg_slp_sl_thold_2 <= perv_3to2_reg_q[10]
    pc_iu_func_sl_thold_2 <= perv_3to2_reg_q[11]
    pc_iu_func_slp_nsl_thold_2 <= perv_3to2_reg_q[12]
    pc_iu_func_nsl_thold_2 <= perv_3to2_reg_q[13]
    pc_iu_func_slp_sl_thold_2 <= perv_3to2_reg_q[14]
    iu2_btb_rd_data <= cat(iuq_btb0_data_out, lit(0, width: 21))
    event_bus_in_3_0 <= iuq_ifetch0_event_bus_out
    event_bus_in <= cat(iu_event_bus_in, event_bus_in_3_0)
    iu_pc_bo_fail <= cat(iuq_ifetch0_iu_pc_bo_fail, lit(0, width: 1))
    iu_pc_bo_diagout <= cat(iuq_ifetch0_iu_pc_bo_diagout, lit(0, width: 1))
    event_bus_out <= cat(iuq_ifetch0_event_bus_out, iuq_cpl_top0_event_bus_out)
    gnd <= lit(0, width: 1)
    iu_pc_err_btb_parity <= lit(0, width: 1)
    vdd <= lit(0, width: 1)
  end
end
