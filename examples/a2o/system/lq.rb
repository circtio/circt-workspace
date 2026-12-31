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
# //  Description:  lq Top
# //
# //*****************************************************************************

# dev/verilog/work/lq.v:39 (fixed configuration)
class Lq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq"
  end

  input :xu_lq_spr_ccr2_en_trace
  input :xu_lq_spr_ccr2_en_pc
  input :xu_lq_spr_ccr2_en_ditc
  input :xu_lq_spr_ccr2_en_icswx
  input :xu_lq_spr_ccr2_dfrat
  input :xu_lq_spr_ccr2_dfratsc, width: 9
  input :xu_lq_spr_ccr2_ap
  input :xu_lq_spr_ccr2_ucode_dis
  input :xu_lq_spr_ccr2_notlb
  input :xu_lq_spr_xucr4_mmu_mchk
  input :xu_lq_spr_xucr4_mddmh
  input :xu_lq_spr_xucr0_clkg_ctl
  input :xu_lq_spr_xucr0_wlk
  input :xu_lq_spr_xucr0_mbar_ack
  input :xu_lq_spr_xucr0_tlbsync
  input :xu_lq_spr_xucr0_dcdis
  input :xu_lq_spr_xucr0_aflsta
  input :xu_lq_spr_xucr0_flsta
  input :xu_lq_spr_xucr0_clfc
  input :xu_lq_spr_xucr0_cls
  input :xu_lq_spr_xucr0_trace_um
  input :xu_lq_spr_xucr0_cred
  input :xu_lq_spr_xucr0_mddp
  input :xu_lq_spr_xucr0_mdcp
  input :xu_lq_spr_dbcr0_dac1, width: 2
  input :xu_lq_spr_dbcr0_dac2, width: 2
  input :xu_lq_spr_dbcr0_dac3, width: 2
  input :xu_lq_spr_dbcr0_dac4, width: 2
  input :xu_lq_spr_dbcr0_idm
  input :xu_lq_spr_epcr_duvd
  input :xu_lq_spr_msr_cm
  input :xu_lq_spr_msr_fp
  input :xu_lq_spr_msr_spv
  input :xu_lq_spr_msr_gs
  input :xu_lq_spr_msr_pr
  input :xu_lq_spr_msr_ds
  input :xu_lq_spr_msr_de
  input :xu_lq_spr_msr_ucle
  input :xu_lq_spr_msrp_uclep
  input :iu_lq_spr_iucr0_icbi_ack
  output :lq_xu_spr_xucr0_cul
  output :lq_xu_spr_xucr0_cslc_xuop
  output :lq_xu_spr_xucr0_cslc_binv
  output :lq_xu_spr_xucr0_clo
  output :lq_iu_spr_dbcr3_ivc
  input :slowspr_val_in
  input :slowspr_rw_in
  input :slowspr_etid_in, width: 2
  input :slowspr_addr_in, width: 10
  input :slowspr_data_in, width: 64
  input :slowspr_done_in
  output :slowspr_val_out
  output :slowspr_rw_out
  output :slowspr_etid_out, width: 2
  output :slowspr_addr_out, width: 10
  output :slowspr_data_out, width: 64
  output :slowspr_done_out
  input :iu_lq_cp_flush
  input :iu_lq_recirc_val
  input :iu_lq_cp_next_itag_t0, width: 7
  input :iu_lq_isync
  input :iu_lq_csync
  output :lq0_iu_execute_vld
  output :lq0_iu_recirc_val
  output :lq0_iu_itag, width: 7
  output :lq0_iu_flush2ucode
  output :lq0_iu_flush2ucode_type
  output :lq0_iu_exception_val
  output :lq0_iu_exception, width: 6
  output :lq0_iu_dear_val
  output :lq0_iu_n_flush
  output :lq0_iu_np1_flush
  output :lq0_iu_dacr_type
  output :lq0_iu_dacrw, width: 4
  output :lq0_iu_instr, width: 32
  output :lq0_iu_eff_addr, width: 64
  output :lq1_iu_execute_vld
  output :lq1_iu_itag, width: 7
  output :lq1_iu_exception_val
  output :lq1_iu_exception, width: 6
  output :lq1_iu_n_flush
  output :lq1_iu_np1_flush
  output :lq1_iu_dacr_type
  output :lq1_iu_dacrw, width: 4
  output :lq1_iu_perf_events, width: 4
  output :lq_iu_credit_free
  output :sq_iu_credit_free
  input :iu_lq_i0_completed
  input :iu_lq_i0_completed_itag_t0, width: 7
  input :iu_lq_i1_completed
  input :iu_lq_i1_completed_itag_t0, width: 7
  input :iu_lq_request
  input :iu_lq_cTag, width: 2
  input :iu_lq_ra, width: 38
  input :iu_lq_wimge, width: 5
  input :iu_lq_userdef, width: 4
  output :lq_iu_icbi_val
  output :lq_iu_icbi_addr, width: 36
  input :iu_lq_icbi_complete
  output :lq_iu_ici_val
  input :xu_lq_act
  input :xu_lq_val
  input :xu_lq_is_eratre
  input :xu_lq_is_eratwe
  input :xu_lq_is_eratsx
  input :xu_lq_is_eratilx
  input :xu_lq_ws, width: 2
  input :xu_lq_ra_entry, width: 5
  input :xu_lq_rs_data, width: 64
  input :xu_lq_hold_req
  output :lq_xu_ex5_data, width: 64
  output :lq_xu_ord_par_err
  output :lq_xu_ord_read_done
  output :lq_xu_ord_write_done
  output :lq_xu_dbell_val
  output :lq_xu_dbell_type, width: 5
  output :lq_xu_dbell_brdcast
  output :lq_xu_dbell_lpid_match
  output :lq_xu_dbell_pirtag, width: 14
  input :rv_lq_rv1_i0_vld
  input :rv_lq_rv1_i0_ucode_preissue
  input :rv_lq_rv1_i0_2ucode
  input :rv_lq_rv1_i0_ucode_cnt, width: 3
  input :rv_lq_rv1_i0_s3_t, width: 3
  input :rv_lq_rv1_i0_isLoad
  input :rv_lq_rv1_i0_isStore
  input :rv_lq_rv1_i0_itag, width: 7
  input :rv_lq_rv1_i0_rte_lq
  input :rv_lq_rv1_i0_rte_sq
  input :rv_lq_rv1_i0_ifar, width: 12
  input :rv_lq_rv1_i1_vld
  input :rv_lq_rv1_i1_ucode_preissue
  input :rv_lq_rv1_i1_2ucode
  input :rv_lq_rv1_i1_ucode_cnt, width: 3
  input :rv_lq_rv1_i1_s3_t, width: 3
  input :rv_lq_rv1_i1_isLoad
  input :rv_lq_rv1_i1_isStore
  input :rv_lq_rv1_i1_itag, width: 7
  input :rv_lq_rv1_i1_rte_lq
  input :rv_lq_rv1_i1_rte_sq
  input :rv_lq_rv1_i1_ifar, width: 12
  input :rv_lq_rvs_empty
  input :rv_lq_vld
  input :rv_lq_isLoad
  input :rv_lq_ex0_itag, width: 7
  input :rv_lq_ex0_instr, width: 32
  input :rv_lq_ex0_ucode, width: 2
  input :rv_lq_ex0_ucode_cnt, width: 3
  input :rv_lq_ex0_t1_v
  input :rv_lq_ex0_t1_p, width: 6
  input :rv_lq_ex0_t3_p, width: 6
  input :rv_lq_ex0_s1_v
  input :rv_lq_ex0_s2_v
  output :lq_rv_itag0_vld
  output :lq_rv_itag0, width: 7
  output :lq_rv_itag0_abort
  output :lq_rv_ex2_s1_abort
  output :lq_rv_ex2_s2_abort
  output :lq_rv_hold_all
  output :lq_rv_itag1_vld
  output :lq_rv_itag1, width: 7
  output :lq_rv_itag1_restart
  output :lq_rv_itag1_abort
  output :lq_rv_itag1_hold
  output :lq_rv_itag1_cord
  output :lq_rv_itag2_vld
  output :lq_rv_itag2, width: 7
  output :lq_rv_clr_hold
  input :rv_lq_ex0_s1_xu0_sel, width: 11
  input :rv_lq_ex0_s2_xu0_sel, width: 11
  input :rv_lq_ex0_s1_xu1_sel, width: 6
  input :rv_lq_ex0_s2_xu1_sel, width: 6
  input :rv_lq_ex0_s1_lq_sel, width: 5
  input :rv_lq_ex0_s2_lq_sel, width: 5
  input :rv_lq_ex0_s1_rel_sel, width: 2
  input :rv_lq_ex0_s2_rel_sel, width: 2
  input :xu_lq_xer_cp_rd
  input :rv_lq_gpr_ex1_r0d, width: 64
  input :rv_lq_gpr_ex1_r1d, width: 64
  output :lq_rv_gpr_ex6_we
  output :lq_rv_gpr_ex6_wa, width: 6
  output :lq_rv_gpr_ex6_wd, width: 72
  output :lq_xu_gpr_ex5_we
  output :lq_xu_gpr_ex5_wa, width: 9
  output :lq_rv_gpr_rel_we
  output :lq_xu_gpr_rel_we
  output :lq_xu_axu_rel_we
  output :lq_xu_axu_rel_le
  output :lq_rv_gpr_rel_wa, width: 6
  output :lq_xu_gpr_rel_wa, width: 9
  output :lq_rv_gpr_rel_wd, width: 72
  output :lq_xu_gpr_rel_wd, width: 72
  output :lq_xu_cr_l2_we
  output :lq_xu_cr_l2_wa, width: 5
  output :lq_xu_cr_l2_wd, width: 4
  output :lq_xu_cr_ex5_we
  output :lq_xu_cr_ex5_wa, width: 5
  output :lq_xu_ex5_abort
  input :xu0_lq_ex3_act
  input :xu0_lq_ex3_abort
  input :xu0_lq_ex3_rt, width: 64
  input :xu0_lq_ex4_rt, width: 64
  input :xu0_lq_ex6_act
  input :xu0_lq_ex6_rt, width: 64
  output :lq_xu_ex5_act
  output :lq_xu_ex5_cr, width: 4
  output :lq_xu_ex5_rt, width: 64
  input :xu1_lq_ex3_act
  input :xu1_lq_ex3_abort
  input :xu1_lq_ex3_rt, width: 64
  input :xu1_lq_ex2_stq_val
  input :xu1_lq_ex2_stq_itag, width: 7
  input :xu1_lq_ex2_stq_size, width: 4
  input :xu1_lq_ex2_stq_dvc1_cmp, width: 8
  input :xu1_lq_ex2_stq_dvc2_cmp, width: 8
  input :xu1_lq_ex3_illeg_lswx
  input :xu1_lq_ex3_strg_noop
  input :xu_lq_axu_ex_stq_val
  input :xu_lq_axu_ex_stq_itag, width: 7
  input :xu_lq_axu_exp1_stq_data, width: 64
  output :lq_xu_axu_ex4_addr, width: 5
  output :lq_xu_axu_ex5_we
  output :lq_xu_axu_ex5_le
  input :mm_lq_lsu_req
  input :mm_lq_lsu_ttype, width: 2
  input :mm_lq_lsu_wimge, width: 5
  input :mm_lq_lsu_u, width: 4
  input :mm_lq_lsu_addr, width: 42
  input :mm_lq_lsu_lpid, width: 8
  input :mm_lq_lsu_gs
  input :mm_lq_lsu_ind
  input :mm_lq_lsu_lbit
  input :mm_lq_lsu_lpidr, width: 8
  output :lq_mm_lsu_token
  input :mm_lq_hold_req
  input :mm_lq_hold_done
  input :mm_lq_pid_t0, width: 14
  input :mm_lq_mmucr0_t0, width: 20
  input :mm_lq_mmucr1, width: 10
  input :mm_lq_rel_val, width: 5
  input :mm_lq_rel_data, width: 132
  input :mm_lq_rel_emq, width: 4
  input :mm_lq_itag, width: 7
  input :mm_lq_tlb_miss
  input :mm_lq_tlb_inelig
  input :mm_lq_pt_fault
  input :mm_lq_lrat_miss
  input :mm_lq_tlb_multihit
  input :mm_lq_tlb_par_err
  input :mm_lq_lru_par_err
  input :mm_lq_snoop_coming
  input :mm_lq_snoop_val
  input :mm_lq_snoop_attr, width: 26
  input :mm_lq_snoop_vpn, width: 52
  output :lq_mm_snoop_ack
  output :lq_mm_req
  output :lq_mm_req_nonspec
  output :lq_mm_req_itag, width: 7
  output :lq_mm_req_epn, width: 52
  output :lq_mm_thdid
  output :lq_mm_req_emq, width: 4
  output :lq_mm_ttype, width: 2
  output :lq_mm_state, width: 4
  output :lq_mm_lpid, width: 8
  output :lq_mm_tid, width: 14
  output :lq_mm_mmucr0_we
  output :lq_mm_mmucr0, width: 18
  output :lq_mm_mmucr1_we
  output :lq_mm_mmucr1, width: 5
  output :lq_mm_lmq_stq_empty
  output :lq_mm_perf_dtlb
  output :lq_xu_quiesce
  output :lq_pc_ldq_quiesce
  output :lq_pc_stq_quiesce
  output :lq_pc_pfetch_quiesce
  input :pc_lq_inj_dcachedir_ldp_parity
  input :pc_lq_inj_dcachedir_ldp_multihit
  input :pc_lq_inj_dcachedir_stp_parity
  input :pc_lq_inj_dcachedir_stp_multihit
  input :pc_lq_inj_dcache_parity
  input :pc_lq_inj_prefetcher_parity
  input :pc_lq_inj_relq_parity
  output :lq_pc_err_derat_parity
  output :lq_pc_err_dir_ldp_parity
  output :lq_pc_err_dir_stp_parity
  output :lq_pc_err_relq_parity
  output :lq_pc_err_dcache_parity
  output :lq_pc_err_derat_multihit
  output :lq_pc_err_dir_ldp_multihit
  output :lq_pc_err_dir_stp_multihit
  output :lq_pc_err_invld_reld
  output :lq_pc_err_l2intrf_ecc
  output :lq_pc_err_l2intrf_ue
  output :lq_pc_err_l2credit_overrun
  input :pc_lq_ram_active
  output :lq_pc_ram_data_val
  output :lq_pc_ram_data, width: 64
  output :lq_pc_err_prefetcher_parity
  input :pc_lq_trace_bus_enable
  input :pc_lq_debug_mux1_ctrls, width: 11
  input :pc_lq_debug_mux2_ctrls, width: 11
  input :pc_lq_instr_trace_mode
  input :pc_lq_instr_trace_tid
  input :debug_bus_in, width: 32
  input :coretrace_ctrls_in, width: 4
  output :debug_bus_out, width: 32
  output :coretrace_ctrls_out, width: 4
  input :pc_lq_event_bus_enable
  input :pc_lq_event_count_mode, width: 3
  input :event_bus_in, width: 4
  output :event_bus_out, width: 4
  input :an_ac_coreid, width: 2
  input :an_ac_sync_ack
  input :an_ac_stcx_complete
  input :an_ac_stcx_pass
  input :an_ac_icbi_ack
  input :an_ac_icbi_ack_thread, width: 2
  input :an_ac_back_inv
  input :an_ac_back_inv_addr, width: 42
  input :an_ac_back_inv_target_bit1
  input :an_ac_back_inv_target_bit3
  input :an_ac_back_inv_target_bit4
  input :an_ac_flh2l2_gate
  input :an_ac_req_ld_pop
  input :an_ac_req_st_pop
  input :an_ac_req_st_gather
  input :an_ac_reld_data_vld
  input :an_ac_reld_core_tag, width: 5
  input :an_ac_reld_data, width: 128
  input :an_ac_reld_qw, width: 2
  input :an_ac_reld_ecc_err
  input :an_ac_reld_ecc_err_ue
  input :an_ac_reld_data_coming
  input :an_ac_reld_ditc
  input :an_ac_reld_crit_qw
  input :an_ac_reld_l1_dump
  input :an_ac_req_spare_ctrl_a1, width: 4
  output :ac_an_req_pwr_token
  output :ac_an_req
  output :ac_an_req_ra, width: 42
  output :ac_an_req_ttype, width: 6
  output :ac_an_req_thread, width: 3
  output :ac_an_req_wimg_w
  output :ac_an_req_wimg_i
  output :ac_an_req_wimg_m
  output :ac_an_req_wimg_g
  output :ac_an_req_user_defined, width: 4
  output :ac_an_req_spare_ctrl_a0, width: 4
  output :ac_an_req_ld_core_tag, width: 5
  output :ac_an_req_ld_xfr_len, width: 3
  output :ac_an_st_byte_enbl, width: 32
  output :ac_an_st_data, width: 256
  output :ac_an_req_endian
  output :ac_an_st_data_pwr_token
  input :clk
  input :rst
  input :pc_lq_init_reset
  input :pc_lq_ccflush_dc
  input :pc_lq_gptr_sl_thold_3
  input :pc_lq_time_sl_thold_3
  input :pc_lq_repr_sl_thold_3
  input :pc_lq_bolt_sl_thold_3
  input :pc_lq_abst_sl_thold_3
  input :pc_lq_abst_slp_sl_thold_3
  input :pc_lq_func_sl_thold_3
  input :pc_lq_func_slp_sl_thold_3
  input :pc_lq_cfg_sl_thold_3
  input :pc_lq_cfg_slp_sl_thold_3
  input :pc_lq_regf_slp_sl_thold_3
  input :pc_lq_func_nsl_thold_3
  input :pc_lq_func_slp_nsl_thold_3
  input :pc_lq_ary_nsl_thold_3
  input :pc_lq_ary_slp_nsl_thold_3
  input :pc_lq_sg_3
  input :pc_lq_fce_3
  input :pc_lq_abist_wl64_comp_ena
  input :pc_lq_abist_g8t_wenb
  input :pc_lq_abist_g8t1p_renb_0
  input :pc_lq_abist_g8t_dcomp, width: 4
  input :pc_lq_abist_g8t_bw_1
  input :pc_lq_abist_g8t_bw_0
  input :pc_lq_abist_di_0, width: 4
  input :pc_lq_abist_waddr_0, width: 8
  input :pc_lq_abist_ena_dc
  input :pc_lq_abist_raw_dc_b
  input :pc_lq_abist_g6t_bw, width: 2
  input :pc_lq_abist_di_g6t_2r, width: 4
  input :pc_lq_abist_wl256_comp_ena
  input :pc_lq_abist_dcomp_g6t_2r, width: 4
  input :pc_lq_abist_raddr_0, width: 8
  input :pc_lq_abist_g6t_r_wb
  input :pc_lq_bo_enable_3
  input :pc_lq_bo_unload
  input :pc_lq_bo_repair
  input :pc_lq_bo_reset
  input :pc_lq_bo_shdata
  input :pc_lq_bo_select, width: 14
  output :lq_pc_bo_fail, width: 14
  output :lq_pc_bo_diagout, width: 14
  input :an_ac_lbist_ary_wrt_thru_dc
  input :an_ac_scan_dis_dc_b
  input :an_ac_scan_diag_dc
  input :an_ac_lbist_en_dc
  input :an_ac_atpg_en_dc
  input :an_ac_grffence_en_dc
  input :gptr_scan_in
  output :gptr_scan_out
  input :abst_scan_in, width: 6
  output :abst_scan_out, width: 6
  input :time_scan_in
  output :time_scan_out
  input :repr_scan_in
  output :repr_scan_out
  input :regf_scan_in, width: 7
  output :regf_scan_out, width: 7
  input :ccfg_scan_in
  output :ccfg_scan_out
  input :func_scan_in, width: 25
  output :func_scan_out, width: 25

  wire :lsq_ctl_stq1_stg_act
  wire :lsq_ctl_oldest_tid
  wire :lsq_ctl_oldest_itag, width: 7
  wire :lsq_ctl_rv0_back_inv
  wire :lsq_ctl_rv1_back_inv_addr, width: 36
  wire :lsq_ctl_stq_release_itag_vld
  wire :lsq_ctl_stq_release_itag, width: 7
  wire :lsq_ctl_stq_release_tid
  wire :lsq_ctl_ex5_ldq_restart
  wire :lsq_ctl_ex5_stq_restart
  wire :lsq_ctl_ex5_stq_restart_miss
  wire :lsq_ctl_ex5_fwd_val
  wire :lsq_ctl_ex5_fwd_data, width: 64
  wire :lsq_ctl_rv_hold_all
  wire :lsq_ctl_rv_set_hold
  wire :lsq_ctl_rv_clr_hold
  wire :lsq_ctl_stq1_val
  wire :lsq_ctl_stq5_itag, width: 7
  wire :lsq_ctl_stq5_tgpr, width: 9
  wire :lsq_ctl_stq1_mftgpr_val
  wire :lsq_ctl_stq1_mfdpf_val
  wire :lsq_ctl_stq1_mfdpa_val
  wire :lsq_ctl_stq1_thrd_id
  wire :lsq_ctl_rel1_thrd_id
  wire :lsq_ctl_stq1_resv
  wire :lsq_ctl_stq1_ci
  wire :lsq_ctl_stq1_axu_val
  wire :lsq_ctl_stq1_epid_val
  wire :lsq_ctl_stq1_store_val
  wire :lsq_ctl_stq1_lock_clr
  wire :lsq_ctl_stq1_watch_clr
  wire :lsq_ctl_stq1_l_fld, width: 2
  wire :lsq_ctl_stq1_inval
  wire :lsq_ctl_stq1_dci_val
  wire :lsq_ctl_stq1_addr, width: 36
  wire :lsq_ctl_stq4_xucr0_cul
  wire :lsq_ctl_rel1_gpr_val
  wire :lsq_ctl_rel1_ta_gpr, width: 9
  wire :lsq_ctl_rel1_upd_gpr
  wire :lsq_ctl_rel1_clr_val
  wire :lsq_ctl_rel1_set_val
  wire :lsq_ctl_rel1_data_val
  wire :lsq_ctl_rel1_back_inv
  wire :lsq_ctl_rel1_tag, width: 4
  wire :lsq_ctl_rel1_classid, width: 2
  wire :lsq_ctl_rel1_lock_set
  wire :lsq_ctl_rel1_watch_set
  wire :lsq_ctl_rel2_blk_req
  wire :lsq_ctl_stq2_blk_req
  wire :lsq_ctl_rel2_upd_val
  wire :lsq_ctl_rel2_data, width: 128
  wire :lsq_ctl_rel3_l1dump_val
  wire :lsq_ctl_rel3_clr_relq
  wire :ctl_lsq_stq4_perr_reject
  wire :ctl_dat_stq5_way_perr_inval, width: 8
  wire :lsq_ctl_ex3_strg_val
  wire :lsq_ctl_ex3_strg_noop
  wire :lsq_ctl_ex3_illeg_lswx
  wire :lsq_ctl_ex3_ct_val
  wire :lsq_ctl_ex3_be_ct, width: 6
  wire :lsq_ctl_ex3_le_ct, width: 6
  wire :lsq_ctl_stq_cpl_ready
  wire :lsq_ctl_stq_cpl_ready_itag, width: 7
  wire :lsq_ctl_stq_cpl_ready_tid
  wire :lsq_ctl_stq_n_flush
  wire :lsq_ctl_stq_np1_flush
  wire :lsq_ctl_stq_exception_val
  wire :lsq_ctl_stq_exception, width: 6
  wire :lsq_ctl_stq_dacrw, width: 4
  wire :lsq_ctl_sync_in_stq
  wire :lsq_ctl_sync_done
  wire :ctl_lsq_stq_cpl_blk
  wire :ctl_lsq_ex_pipe_full
  wire :ctl_lsq_ex2_streq_val
  wire :ctl_lsq_ex2_itag, width: 7
  wire :ctl_lsq_ex2_thrd_id
  wire :ctl_lsq_ex3_ldreq_val
  wire :ctl_lsq_ex3_wchkall_val
  wire :ctl_lsq_ex3_pfetch_val
  wire :ctl_lsq_ex3_byte_en, width: 16
  wire :ctl_lsq_ex3_p_addr, width: 6
  wire :ctl_lsq_ex3_thrd_id
  wire :ctl_lsq_ex3_algebraic
  wire :ctl_lsq_ex3_opsize, width: 3
  wire :ctl_lsq_ex4_ldreq_val
  wire :ctl_lsq_ex4_binvreq_val
  wire :ctl_lsq_ex4_streq_val
  wire :ctl_lsq_ex4_othreq_val
  wire :ctl_lsq_ex4_p_addr, width: 36
  wire :ctl_lsq_ex4_dReq_val
  wire :ctl_lsq_ex4_gath_load
  wire :ctl_lsq_ex4_send_l2
  wire :ctl_lsq_ex4_has_data
  wire :ctl_lsq_ex4_cline_chk
  wire :ctl_lsq_ex4_wimge, width: 5
  wire :ctl_lsq_ex4_byte_swap
  wire :ctl_lsq_ex4_is_sync
  wire :ctl_lsq_ex4_all_thrd_chk
  wire :ctl_lsq_ex4_is_store
  wire :ctl_lsq_ex4_is_resv
  wire :ctl_lsq_ex4_is_mfgpr
  wire :ctl_lsq_ex4_is_icswxr
  wire :ctl_lsq_ex4_is_icbi
  wire :ctl_lsq_ex4_watch_clr
  wire :ctl_lsq_ex4_watch_clr_all
  wire :ctl_lsq_ex4_mtspr_trace
  wire :ctl_lsq_ex4_is_inval_op
  wire :ctl_lsq_ex4_is_cinval
  wire :ctl_lsq_ex5_lock_clr
  wire :ctl_lsq_ex5_lock_set
  wire :ctl_lsq_ex5_watch_set
  wire :ctl_lsq_ex5_tgpr, width: 9
  wire :ctl_lsq_ex5_axu_val
  wire :ctl_lsq_ex5_is_epid
  wire :ctl_lsq_ex5_usr_def, width: 4
  wire :ctl_lsq_ex5_drop_rel
  wire :ctl_lsq_ex5_flush_req
  wire :ctl_lsq_ex5_flush_pfetch
  wire :ctl_lsq_ex5_cmmt_events, width: 11
  wire :ctl_lsq_ex5_perf_val0
  wire :ctl_lsq_ex5_perf_sel0, width: 4
  wire :ctl_lsq_ex5_perf_val1
  wire :ctl_lsq_ex5_perf_sel1, width: 4
  wire :ctl_lsq_ex5_perf_val2
  wire :ctl_lsq_ex5_perf_sel2, width: 4
  wire :ctl_lsq_ex5_perf_val3
  wire :ctl_lsq_ex5_perf_sel3, width: 4
  wire :ctl_lsq_ex5_not_touch
  wire :ctl_lsq_ex5_class_id, width: 2
  wire :ctl_lsq_ex5_dvc, width: 2
  wire :ctl_lsq_ex5_dacrw, width: 4
  wire :ctl_lsq_ex5_ttype, width: 6
  wire :ctl_lsq_ex5_l_fld, width: 2
  wire :ctl_lsq_ex5_load_hit
  wire :lsq_ctl_ex6_ldq_events, width: 4
  wire :lsq_ctl_ex6_stq_events, width: 2
  wire :lsq_perv_ex7_events
  wire :lsq_perv_ldq_events, width: 6
  wire :lsq_perv_stq_events, width: 6
  wire :lsq_perv_odq_events, width: 5
  wire :ctl_lsq_ex6_ldh_dacrw, width: 4
  wire :ctl_lsq_stq3_icswx_data, width: 27
  wire :ctl_lsq_dbg_int_en
  wire :ctl_lsq_ldp_idle
  wire :ctl_lsq_spr_lsucr0_b2b
  wire :ctl_lsq_spr_lsucr0_lge
  wire :ctl_lsq_spr_lsucr0_lca, width: 3
  wire :ctl_lsq_spr_lsucr0_sca, width: 3
  wire :ctl_lsq_spr_lsucr0_dfwd
  wire :ctl_lsq_rv1_dir_rd_val
  wire :ctl_lsq_spr_lsucr0_ford
  wire :ctl_lsq_ex4_xu1_data, width: 64
  wire :ctl_lsq_pf_empty
  wire :dir_arr_wr_enable, width: 4
  wire :dir_arr_wr_way, width: 8
  wire :dir_arr_wr_addr, width: 6
  wire :dir_arr_wr_data, width: 34
  wire :dir_arr_rd_data1, width: 272
  wire :ctl_dat_ex1_data_act
  wire :ctl_dat_ex2_eff_addr, width: 8
  wire :ctl_dat_ex3_opsize, width: 5
  wire :ctl_dat_ex3_le_mode
  wire :ctl_dat_ex3_le_ld_rotsel, width: 4
  wire :ctl_dat_ex3_be_ld_rotsel, width: 4
  wire :ctl_dat_ex3_algebraic
  wire :ctl_dat_ex3_le_alg_rotsel, width: 4
  wire :ctl_spr_dvc1_dbg, width: 64
  wire :ctl_spr_dvc2_dbg, width: 64
  wire :ctl_spr_dbcr2_dvc1be, width: 8
  wire :ctl_spr_dbcr2_dvc2be, width: 8
  wire :ctl_spr_dbcr2_dvc1m, width: 2
  wire :ctl_spr_dbcr2_dvc2m, width: 2
  wire :ctl_perv_ex6_perf_events, width: 19
  wire :ctl_perv_stq4_perf_events, width: 7
  wire :ctl_perv_dir_perf_events, width: 5
  wire :ctl_dat_ex4_way_hit, width: 8
  wire :dat_ctl_dcarr_perr_way, width: 8
  wire :dat_ctl_ex5_load_data, width: 64
  wire :dat_ctl_stq6_axu_data, width: 64
  wire :stq4_dcarr_wren
  wire :stq4_dcarr_way_en, width: 8
  wire :lsq_dat_stq1_stg_act
  wire :lsq_dat_stq1_val
  wire :lsq_dat_stq1_mftgpr_val
  wire :lsq_dat_stq1_store_val
  wire :lsq_dat_stq1_byte_en, width: 16
  wire :lsq_dat_stq1_op_size, width: 3
  wire :lsq_dat_stq1_le_mode
  wire :lsq_dat_stq1_addr, width: 12
  wire :lsq_dat_stq2_blk_req
  wire :lsq_dat_stq2_store_data, width: 144
  wire :lsq_dat_rel1_data_val
  wire :lsq_dat_rel1_qw, width: 3
  wire :dat_lsq_stq4_128data, width: 128
  wire :odq_pf_report_tid
  wire :odq_pf_report_itag, width: 7
  wire :odq_pf_resolved
  wire :bo_enable_2
  wire :sg_2
  wire :func_sl_thold_2
  wire :func_nsl_thold_2
  wire :func_slp_sl_thold_2
  wire :func_slp_nsl_thold_2
  wire :ary_nsl_thold_2
  wire :ary_slp_nsl_thold_2
  wire :time_sl_thold_2
  wire :abst_sl_thold_2
  wire :abst_slp_sl_thold_2
  wire :repr_sl_thold_2
  wire :bolt_sl_thold_2
  wire :cfg_sl_thold_2
  wire :cfg_slp_sl_thold_2
  wire :regf_slp_sl_thold_2
  wire :fce_2
  wire :clkoff_dc_b
  wire :d_mode_dc
  wire :delay_lclkr_dc, width: 10
  wire :mpw1_dc_b, width: 10
  wire :mpw2_dc_b
  wire :g6t_clkoff_dc_b
  wire :g6t_d_mode_dc
  wire :g6t_delay_lclkr_dc, width: 5
  wire :g6t_mpw1_dc_b, width: 5
  wire :g6t_mpw2_dc_b
  wire :g8t_clkoff_dc_b
  wire :g8t_d_mode_dc
  wire :g8t_delay_lclkr_dc, width: 5
  wire :g8t_mpw1_dc_b, width: 5
  wire :g8t_mpw2_dc_b
  wire :cam_clkoff_dc_b
  wire :cam_d_mode_dc
  wire :cam_delay_lclkr_dc, width: 5
  wire :cam_act_dis_dc
  wire :cam_mpw1_dc_b, width: 5
  wire :cam_mpw2_dc_b
  wire :ctl_time_scan_out
  wire :dat_time_scan_out
  wire :ctl_repr_scan_out
  wire :dat_repr_scan_out
  wire :iu_lq_cp_next_itag, width: 7
  wire :iu_lq_i0_completed_itag, width: 7
  wire :iu_lq_i1_completed_itag, width: 7
  wire :mm_lq_pid, width: 14
  wire :mm_lq_mmucr0, width: 20
  wire :lsq_func_scan_out, width: 7
  wire :perv_func_scan_in
  wire :perv_func_scan_out
  wire :ctl_perv_spr_lesr1, width: 24
  wire :ctl_perv_spr_lesr2, width: 24
  wire :lq_debug_bus0, width: 32
  wire :vdd
  wire :gnd
  wire :ctl_delay_lclkr_dc, width: 5
  wire :ctl_mpw1_dc_b, width: 5
  wire :ctl_pc_lq_bo_select, width: 4
  wire :ctl_lq_pc_bo_fail, width: 4
  wire :ctl_lq_pc_bo_diagout, width: 4
  wire :ctl_pc_lq_abist_waddr_0, width: 6
  wire :ctl_pc_lq_abist_raddr_0, width: 6
  wire :ctl_abst_scan_in
  wire :ctl_func_scan_in, width: 11
  wire :ctl_abst_scan_out
  wire :ctl_func_scan_out, width: 11
  wire :dat_delay_lclkr_dc
  wire :dat_mpw1_dc_b
  wire :dat_pc_lq_bo_select, width: 4
  wire :dat_lq_pc_bo_fail, width: 4
  wire :dat_lq_pc_bo_diagout, width: 4
  wire :dat_abst_scan_in, width: 4
  wire :dat_func_scan_in, width: 7
  wire :dat_abst_scan_out, width: 4
  wire :dat_func_scan_out, width: 7
  wire :lsq_delay_lclkr_dc
  wire :lsq_mpw1_dc_b
  wire :lsq_pc_lq_bo_select, width: 6
  wire :lsq_lq_pc_bo_fail, width: 6
  wire :lsq_lq_pc_bo_diagout, width: 6
  wire :lsq_pc_lq_abist_waddr_0, width: 6
  wire :lsq_pc_lq_abist_raddr_0, width: 6
  wire :lsq_abst_scan_in
  wire :lsq_func_scan_in, width: 7
  wire :lsq_abst_scan_out
  wire :lsq_func_scan_out_2, width: 7
  wire :func_scan_out_6_0, width: 7

  instance :ctl, LqCtl
  port :xu_lq_spr_ccr2_en_trace => [:ctl, :xu_lq_spr_ccr2_en_trace]
  port :xu_lq_spr_ccr2_en_pc => [:ctl, :xu_lq_spr_ccr2_en_pc]
  port :xu_lq_spr_ccr2_en_ditc => [:ctl, :xu_lq_spr_ccr2_en_ditc]
  port :xu_lq_spr_ccr2_en_icswx => [:ctl, :xu_lq_spr_ccr2_en_icswx]
  port :xu_lq_spr_ccr2_dfrat => [:ctl, :xu_lq_spr_ccr2_dfrat]
  port :xu_lq_spr_ccr2_dfratsc => [:ctl, :xu_lq_spr_ccr2_dfratsc]
  port :xu_lq_spr_ccr2_ap => [:ctl, :xu_lq_spr_ccr2_ap]
  port :xu_lq_spr_ccr2_ucode_dis => [:ctl, :xu_lq_spr_ccr2_ucode_dis]
  port :xu_lq_spr_ccr2_notlb => [:ctl, :xu_lq_spr_ccr2_notlb]
  port :xu_lq_spr_xucr0_clkg_ctl => [:ctl, :xu_lq_spr_xucr0_clkg_ctl]
  port :xu_lq_spr_xucr0_wlk => [:ctl, :xu_lq_spr_xucr0_wlk]
  port :xu_lq_spr_xucr0_mbar_ack => [:ctl, :xu_lq_spr_xucr0_mbar_ack]
  port :xu_lq_spr_xucr0_tlbsync => [:ctl, :xu_lq_spr_xucr0_tlbsync]
  port :xu_lq_spr_xucr0_dcdis => [:ctl, :xu_lq_spr_xucr0_dcdis]
  port :xu_lq_spr_xucr0_aflsta => [:ctl, :xu_lq_spr_xucr0_aflsta]
  port :xu_lq_spr_xucr0_flsta => [:ctl, :xu_lq_spr_xucr0_flsta]
  port :xu_lq_spr_xucr0_clfc => [:ctl, :xu_lq_spr_xucr0_clfc]
  port :xu_lq_spr_xucr0_cls => [:ctl, :xu_lq_spr_xucr0_cls]
  port :xu_lq_spr_xucr0_trace_um => [:ctl, :xu_lq_spr_xucr0_trace_um]
  port :xu_lq_spr_xucr0_mddp => [:ctl, :xu_lq_spr_xucr0_mddp]
  port :xu_lq_spr_xucr0_mdcp => [:ctl, :xu_lq_spr_xucr0_mdcp]
  port :xu_lq_spr_xucr4_mmu_mchk => [:ctl, :xu_lq_spr_xucr4_mmu_mchk]
  port :xu_lq_spr_xucr4_mddmh => [:ctl, :xu_lq_spr_xucr4_mddmh]
  port :xu_lq_spr_msr_cm => [:ctl, :xu_lq_spr_msr_cm]
  port :xu_lq_spr_msr_ds => [:ctl, :xu_lq_spr_msr_ds]
  port :xu_lq_spr_msr_fp => [:ctl, :xu_lq_spr_msr_fp]
  port :xu_lq_spr_msr_spv => [:ctl, :xu_lq_spr_msr_spv]
  port :xu_lq_spr_msr_gs => [:ctl, :xu_lq_spr_msr_gs]
  port :xu_lq_spr_msr_pr => [:ctl, :xu_lq_spr_msr_pr]
  port :xu_lq_spr_msr_de => [:ctl, :xu_lq_spr_msr_de]
  port :xu_lq_spr_msr_ucle => [:ctl, :xu_lq_spr_msr_ucle]
  port :xu_lq_spr_msrp_uclep => [:ctl, :xu_lq_spr_msrp_uclep]
  port :xu_lq_spr_dbcr0_dac1 => [:ctl, :xu_lq_spr_dbcr0_dac1]
  port :xu_lq_spr_dbcr0_dac2 => [:ctl, :xu_lq_spr_dbcr0_dac2]
  port :xu_lq_spr_dbcr0_dac3 => [:ctl, :xu_lq_spr_dbcr0_dac3]
  port :xu_lq_spr_dbcr0_dac4 => [:ctl, :xu_lq_spr_dbcr0_dac4]
  port :xu_lq_spr_dbcr0_idm => [:ctl, :xu_lq_spr_dbcr0_idm]
  port :xu_lq_spr_epcr_duvd => [:ctl, :xu_lq_spr_epcr_duvd]
  port [:ctl, :lq_xu_spr_xucr0_cul] => :lq_xu_spr_xucr0_cul
  port [:ctl, :lq_xu_spr_xucr0_cslc_xuop] => :lq_xu_spr_xucr0_cslc_xuop
  port [:ctl, :lq_xu_spr_xucr0_cslc_binv] => :lq_xu_spr_xucr0_cslc_binv
  port [:ctl, :lq_xu_spr_xucr0_clo] => :lq_xu_spr_xucr0_clo
  port [:ctl, :lq_iu_spr_dbcr3_ivc] => :lq_iu_spr_dbcr3_ivc
  port :slowspr_val_in => [:ctl, :slowspr_val_in]
  port :slowspr_rw_in => [:ctl, :slowspr_rw_in]
  port :slowspr_etid_in => [:ctl, :slowspr_etid_in]
  port :slowspr_addr_in => [:ctl, :slowspr_addr_in]
  port :slowspr_data_in => [:ctl, :slowspr_data_in]
  port :slowspr_done_in => [:ctl, :slowspr_done_in]
  port [:ctl, :slowspr_val_out] => :slowspr_val_out
  port [:ctl, :slowspr_rw_out] => :slowspr_rw_out
  port [:ctl, :slowspr_etid_out] => :slowspr_etid_out
  port [:ctl, :slowspr_addr_out] => :slowspr_addr_out
  port [:ctl, :slowspr_data_out] => :slowspr_data_out
  port [:ctl, :slowspr_done_out] => :slowspr_done_out
  port :iu_lq_cp_flush => [:ctl, :iu_lq_cp_flush]
  port :iu_lq_recirc_val => [:ctl, :iu_lq_recirc_val]
  port :iu_lq_cp_next_itag => [:ctl, :iu_lq_cp_next_itag]
  port :iu_lq_isync => [:ctl, :iu_lq_isync]
  port :iu_lq_csync => [:ctl, :iu_lq_csync]
  port [:ctl, :lq0_iu_execute_vld] => :lq0_iu_execute_vld
  port [:ctl, :lq0_iu_recirc_val] => :lq0_iu_recirc_val
  port [:ctl, :lq0_iu_itag] => :lq0_iu_itag
  port [:ctl, :lq0_iu_flush2ucode] => :lq0_iu_flush2ucode
  port [:ctl, :lq0_iu_flush2ucode_type] => :lq0_iu_flush2ucode_type
  port [:ctl, :lq0_iu_exception_val] => :lq0_iu_exception_val
  port [:ctl, :lq0_iu_exception] => :lq0_iu_exception
  port [:ctl, :lq0_iu_dear_val] => :lq0_iu_dear_val
  port [:ctl, :lq0_iu_n_flush] => :lq0_iu_n_flush
  port [:ctl, :lq0_iu_np1_flush] => :lq0_iu_np1_flush
  port [:ctl, :lq0_iu_dacr_type] => :lq0_iu_dacr_type
  port [:ctl, :lq0_iu_dacrw] => :lq0_iu_dacrw
  port [:ctl, :lq0_iu_instr] => :lq0_iu_instr
  port [:ctl, :lq0_iu_eff_addr] => :lq0_iu_eff_addr
  port :rv_lq_rv1_i0_vld => [:ctl, :rv_lq_rv1_i0_vld]
  port :rv_lq_rv1_i0_ucode_preissue => [:ctl, :rv_lq_rv1_i0_ucode_preissue]
  port :rv_lq_rv1_i0_2ucode => [:ctl, :rv_lq_rv1_i0_2ucode]
  port :rv_lq_rv1_i0_ucode_cnt => [:ctl, :rv_lq_rv1_i0_ucode_cnt]
  port :rv_lq_rv1_i0_rte_lq => [:ctl, :rv_lq_rv1_i0_rte_lq]
  port :rv_lq_rv1_i0_isLoad => [:ctl, :rv_lq_rv1_i0_isLoad]
  port :rv_lq_rv1_i0_ifar => [:ctl, :rv_lq_rv1_i0_ifar]
  port :rv_lq_rv1_i0_itag => [:ctl, :rv_lq_rv1_i0_itag]
  port :rv_lq_rv1_i1_vld => [:ctl, :rv_lq_rv1_i1_vld]
  port :rv_lq_rv1_i1_ucode_preissue => [:ctl, :rv_lq_rv1_i1_ucode_preissue]
  port :rv_lq_rv1_i1_2ucode => [:ctl, :rv_lq_rv1_i1_2ucode]
  port :rv_lq_rv1_i1_ucode_cnt => [:ctl, :rv_lq_rv1_i1_ucode_cnt]
  port :rv_lq_rv1_i1_rte_lq => [:ctl, :rv_lq_rv1_i1_rte_lq]
  port :rv_lq_rv1_i1_isLoad => [:ctl, :rv_lq_rv1_i1_isLoad]
  port :rv_lq_rv1_i1_ifar => [:ctl, :rv_lq_rv1_i1_ifar]
  port :rv_lq_rv1_i1_itag => [:ctl, :rv_lq_rv1_i1_itag]
  port :odq_pf_report_tid => [:ctl, :odq_pf_report_tid]
  port :odq_pf_report_itag => [:ctl, :odq_pf_report_itag]
  port :odq_pf_resolved => [:ctl, :odq_pf_resolved]
  port :xu_lq_act => [:ctl, :xu_lq_act]
  port :xu_lq_val => [:ctl, :xu_lq_val]
  port :xu_lq_is_eratre => [:ctl, :xu_lq_is_eratre]
  port :xu_lq_is_eratwe => [:ctl, :xu_lq_is_eratwe]
  port :xu_lq_is_eratsx => [:ctl, :xu_lq_is_eratsx]
  port :xu_lq_is_eratilx => [:ctl, :xu_lq_is_eratilx]
  port :xu_lq_ws => [:ctl, :xu_lq_ws]
  port :xu_lq_ra_entry => [:ctl, :xu_lq_ra_entry]
  port :xu_lq_rs_data => [:ctl, :xu_lq_rs_data]
  port :xu_lq_hold_req => [:ctl, :xu_lq_hold_req]
  port [:ctl, :lq_xu_ex5_data] => :lq_xu_ex5_data
  port [:ctl, :lq_xu_ord_par_err] => :lq_xu_ord_par_err
  port [:ctl, :lq_xu_ord_read_done] => :lq_xu_ord_read_done
  port [:ctl, :lq_xu_ord_write_done] => :lq_xu_ord_write_done
  port :rv_lq_vld => [:ctl, :rv_lq_vld]
  port :rv_lq_ex0_itag => [:ctl, :rv_lq_ex0_itag]
  port :rv_lq_ex0_instr => [:ctl, :rv_lq_ex0_instr]
  port :rv_lq_ex0_ucode => [:ctl, :rv_lq_ex0_ucode]
  port :rv_lq_ex0_ucode_cnt => [:ctl, :rv_lq_ex0_ucode_cnt]
  port :rv_lq_ex0_t1_v => [:ctl, :rv_lq_ex0_t1_v]
  port :rv_lq_ex0_t1_p => [:ctl, :rv_lq_ex0_t1_p]
  port :rv_lq_ex0_t3_p => [:ctl, :rv_lq_ex0_t3_p]
  port :rv_lq_ex0_s1_v => [:ctl, :rv_lq_ex0_s1_v]
  port :rv_lq_ex0_s2_v => [:ctl, :rv_lq_ex0_s2_v]
  port [:ctl, :lq_rv_itag0] => :lq_rv_itag0
  port [:ctl, :lq_rv_itag0_vld] => :lq_rv_itag0_vld
  port [:ctl, :lq_rv_itag0_abort] => :lq_rv_itag0_abort
  port [:ctl, :lq_rv_ex2_s1_abort] => :lq_rv_ex2_s1_abort
  port [:ctl, :lq_rv_ex2_s2_abort] => :lq_rv_ex2_s2_abort
  port [:ctl, :lq_rv_hold_all] => :lq_rv_hold_all
  port [:ctl, :lq_rv_itag1_vld] => :lq_rv_itag1_vld
  port [:ctl, :lq_rv_itag1] => :lq_rv_itag1
  port [:ctl, :lq_rv_itag1_restart] => :lq_rv_itag1_restart
  port [:ctl, :lq_rv_itag1_abort] => :lq_rv_itag1_abort
  port [:ctl, :lq_rv_itag1_hold] => :lq_rv_itag1_hold
  port [:ctl, :lq_rv_itag1_cord] => :lq_rv_itag1_cord
  port [:ctl, :lq_rv_clr_hold] => :lq_rv_clr_hold
  port :rv_lq_ex0_s1_xu0_sel => [:ctl, :rv_lq_ex0_s1_xu0_sel]
  port :rv_lq_ex0_s2_xu0_sel => [:ctl, :rv_lq_ex0_s2_xu0_sel]
  port :rv_lq_ex0_s1_xu1_sel => [:ctl, :rv_lq_ex0_s1_xu1_sel]
  port :rv_lq_ex0_s2_xu1_sel => [:ctl, :rv_lq_ex0_s2_xu1_sel]
  port :rv_lq_ex0_s1_lq_sel => [:ctl, :rv_lq_ex0_s1_lq_sel]
  port :rv_lq_ex0_s2_lq_sel => [:ctl, :rv_lq_ex0_s2_lq_sel]
  port :rv_lq_ex0_s1_rel_sel => [:ctl, :rv_lq_ex0_s1_rel_sel]
  port :rv_lq_ex0_s2_rel_sel => [:ctl, :rv_lq_ex0_s2_rel_sel]
  port :xu_lq_xer_cp_rd => [:ctl, :xu_lq_xer_cp_rd]
  port :rv_lq_gpr_ex1_r0d => [:ctl, :rv_lq_gpr_ex1_r0d]
  port :rv_lq_gpr_ex1_r1d => [:ctl, :rv_lq_gpr_ex1_r1d]
  port [:ctl, :lq_rv_gpr_ex6_we] => :lq_rv_gpr_ex6_we
  port [:ctl, :lq_rv_gpr_ex6_wa] => :lq_rv_gpr_ex6_wa
  port [:ctl, :lq_rv_gpr_ex6_wd] => :lq_rv_gpr_ex6_wd
  port [:ctl, :lq_xu_gpr_ex5_we] => :lq_xu_gpr_ex5_we
  port [:ctl, :lq_xu_gpr_ex5_wa] => :lq_xu_gpr_ex5_wa
  port [:ctl, :lq_rv_gpr_rel_we] => :lq_rv_gpr_rel_we
  port [:ctl, :lq_xu_gpr_rel_we] => :lq_xu_gpr_rel_we
  port [:ctl, :lq_xu_axu_rel_we] => :lq_xu_axu_rel_we
  port [:ctl, :lq_rv_gpr_rel_wa] => :lq_rv_gpr_rel_wa
  port [:ctl, :lq_xu_gpr_rel_wa] => :lq_xu_gpr_rel_wa
  port [:ctl, :lq_rv_gpr_rel_wd] => :lq_rv_gpr_rel_wd
  port [:ctl, :lq_xu_gpr_rel_wd] => :lq_xu_gpr_rel_wd
  port [:ctl, :lq_xu_cr_ex5_we] => :lq_xu_cr_ex5_we
  port [:ctl, :lq_xu_cr_ex5_wa] => :lq_xu_cr_ex5_wa
  port :xu0_lq_ex3_act => [:ctl, :xu0_lq_ex3_act]
  port :xu0_lq_ex3_abort => [:ctl, :xu0_lq_ex3_abort]
  port :xu0_lq_ex3_rt => [:ctl, :xu0_lq_ex3_rt]
  port :xu0_lq_ex4_rt => [:ctl, :xu0_lq_ex4_rt]
  port :xu0_lq_ex6_act => [:ctl, :xu0_lq_ex6_act]
  port :xu0_lq_ex6_rt => [:ctl, :xu0_lq_ex6_rt]
  port [:ctl, :lq_xu_ex5_act] => :lq_xu_ex5_act
  port [:ctl, :lq_xu_ex5_cr] => :lq_xu_ex5_cr
  port [:ctl, :lq_xu_ex5_rt] => :lq_xu_ex5_rt
  port [:ctl, :lq_xu_ex5_abort] => :lq_xu_ex5_abort
  port :xu1_lq_ex3_act => [:ctl, :xu1_lq_ex3_act]
  port :xu1_lq_ex3_abort => [:ctl, :xu1_lq_ex3_abort]
  port :xu1_lq_ex3_rt => [:ctl, :xu1_lq_ex3_rt]
  port [:ctl, :lq_xu_axu_ex4_addr] => :lq_xu_axu_ex4_addr
  port [:ctl, :lq_xu_axu_ex5_we] => :lq_xu_axu_ex5_we
  port [:ctl, :lq_xu_axu_ex5_le] => :lq_xu_axu_ex5_le
  port :mm_lq_hold_req => [:ctl, :mm_lq_hold_req]
  port :mm_lq_hold_done => [:ctl, :mm_lq_hold_done]
  port :mm_lq_pid => [:ctl, :mm_lq_pid]
  port :mm_lq_lsu_lpidr => [:ctl, :mm_lq_lsu_lpidr]
  port :mm_lq_mmucr0 => [:ctl, :mm_lq_mmucr0]
  port :mm_lq_mmucr1 => [:ctl, :mm_lq_mmucr1]
  port :mm_lq_rel_val => [:ctl, :mm_lq_rel_val]
  port :mm_lq_rel_data => [:ctl, :mm_lq_rel_data]
  port :mm_lq_rel_emq => [:ctl, :mm_lq_rel_emq]
  port :mm_lq_itag => [:ctl, :mm_lq_itag]
  port :mm_lq_tlb_miss => [:ctl, :mm_lq_tlb_miss]
  port :mm_lq_tlb_inelig => [:ctl, :mm_lq_tlb_inelig]
  port :mm_lq_pt_fault => [:ctl, :mm_lq_pt_fault]
  port :mm_lq_lrat_miss => [:ctl, :mm_lq_lrat_miss]
  port :mm_lq_tlb_multihit => [:ctl, :mm_lq_tlb_multihit]
  port :mm_lq_tlb_par_err => [:ctl, :mm_lq_tlb_par_err]
  port :mm_lq_lru_par_err => [:ctl, :mm_lq_lru_par_err]
  port :mm_lq_snoop_coming => [:ctl, :mm_lq_snoop_coming]
  port :mm_lq_snoop_val => [:ctl, :mm_lq_snoop_val]
  port :mm_lq_snoop_attr => [:ctl, :mm_lq_snoop_attr]
  port :mm_lq_snoop_vpn => [:ctl, :mm_lq_snoop_vpn]
  port [:ctl, :lq_mm_snoop_ack] => :lq_mm_snoop_ack
  port [:ctl, :lq_mm_req] => :lq_mm_req
  port [:ctl, :lq_mm_req_nonspec] => :lq_mm_req_nonspec
  port [:ctl, :lq_mm_req_itag] => :lq_mm_req_itag
  port [:ctl, :lq_mm_req_epn] => :lq_mm_req_epn
  port [:ctl, :lq_mm_thdid] => :lq_mm_thdid
  port [:ctl, :lq_mm_req_emq] => :lq_mm_req_emq
  port [:ctl, :lq_mm_ttype] => :lq_mm_ttype
  port [:ctl, :lq_mm_state] => :lq_mm_state
  port [:ctl, :lq_mm_lpid] => :lq_mm_lpid
  port [:ctl, :lq_mm_tid] => :lq_mm_tid
  port [:ctl, :lq_mm_mmucr0_we] => :lq_mm_mmucr0_we
  port [:ctl, :lq_mm_mmucr0] => :lq_mm_mmucr0
  port [:ctl, :lq_mm_mmucr1_we] => :lq_mm_mmucr1_we
  port [:ctl, :lq_mm_mmucr1] => :lq_mm_mmucr1
  port [:ctl, :lq_mm_perf_dtlb] => :lq_mm_perf_dtlb
  port :pc_lq_inj_dcachedir_ldp_parity => [:ctl, :pc_lq_inj_dcachedir_ldp_parity]
  port :pc_lq_inj_dcachedir_ldp_multihit => [:ctl, :pc_lq_inj_dcachedir_ldp_multihit]
  port :pc_lq_inj_dcachedir_stp_parity => [:ctl, :pc_lq_inj_dcachedir_stp_parity]
  port :pc_lq_inj_dcachedir_stp_multihit => [:ctl, :pc_lq_inj_dcachedir_stp_multihit]
  port :pc_lq_inj_prefetcher_parity => [:ctl, :pc_lq_inj_prefetcher_parity]
  port :lsq_ctl_oldest_tid => [:ctl, :lsq_ctl_oldest_tid]
  port :lsq_ctl_oldest_itag => [:ctl, :lsq_ctl_oldest_itag]
  port :lsq_ctl_stq1_stg_act => [:ctl, :lsq_ctl_stq1_stg_act]
  port :lsq_ctl_rv0_back_inv => [:ctl, :lsq_ctl_rv0_back_inv]
  port :lsq_ctl_rv1_back_inv_addr => [:ctl, :lsq_ctl_rv1_back_inv_addr]
  port :lsq_ctl_stq_release_itag_vld => [:ctl, :lsq_ctl_stq_release_itag_vld]
  port :lsq_ctl_stq_release_itag => [:ctl, :lsq_ctl_stq_release_itag]
  port :lsq_ctl_stq_release_tid => [:ctl, :lsq_ctl_stq_release_tid]
  port :lsq_ctl_ex5_ldq_restart => [:ctl, :lsq_ctl_ex5_ldq_restart]
  port :lsq_ctl_ex5_stq_restart => [:ctl, :lsq_ctl_ex5_stq_restart]
  port :lsq_ctl_ex5_stq_restart_miss => [:ctl, :lsq_ctl_ex5_stq_restart_miss]
  port :lsq_ctl_ex5_fwd_val => [:ctl, :lsq_ctl_ex5_fwd_val]
  port :lsq_ctl_ex5_fwd_data => [:ctl, :lsq_ctl_ex5_fwd_data]
  port :lsq_ctl_rv_hold_all => [:ctl, :lsq_ctl_rv_hold_all]
  port :lsq_ctl_rv_set_hold => [:ctl, :lsq_ctl_rv_set_hold]
  port :lsq_ctl_rv_clr_hold => [:ctl, :lsq_ctl_rv_clr_hold]
  port :lsq_ctl_stq1_val => [:ctl, :lsq_ctl_stq1_val]
  port :lsq_ctl_stq1_mftgpr_val => [:ctl, :lsq_ctl_stq1_mftgpr_val]
  port :lsq_ctl_stq1_mfdpf_val => [:ctl, :lsq_ctl_stq1_mfdpf_val]
  port :lsq_ctl_stq1_mfdpa_val => [:ctl, :lsq_ctl_stq1_mfdpa_val]
  port :lsq_ctl_stq1_thrd_id => [:ctl, :lsq_ctl_stq1_thrd_id]
  port :lsq_ctl_rel1_thrd_id => [:ctl, :lsq_ctl_rel1_thrd_id]
  port :lsq_ctl_stq1_resv => [:ctl, :lsq_ctl_stq1_resv]
  port :lsq_ctl_stq1_ci => [:ctl, :lsq_ctl_stq1_ci]
  port :lsq_ctl_stq1_axu_val => [:ctl, :lsq_ctl_stq1_axu_val]
  port :lsq_ctl_stq1_epid_val => [:ctl, :lsq_ctl_stq1_epid_val]
  port :lsq_ctl_stq1_store_val => [:ctl, :lsq_ctl_stq1_store_val]
  port :lsq_ctl_stq1_lock_clr => [:ctl, :lsq_ctl_stq1_lock_clr]
  port :lsq_ctl_stq1_watch_clr => [:ctl, :lsq_ctl_stq1_watch_clr]
  port :lsq_ctl_stq1_l_fld => [:ctl, :lsq_ctl_stq1_l_fld]
  port :lsq_ctl_stq1_inval => [:ctl, :lsq_ctl_stq1_inval]
  port :lsq_ctl_stq1_dci_val => [:ctl, :lsq_ctl_stq1_dci_val]
  port :lsq_ctl_stq1_addr => [:ctl, :lsq_ctl_stq1_addr]
  port :lsq_ctl_stq4_xucr0_cul => [:ctl, :lsq_ctl_stq4_xucr0_cul]
  port :lsq_ctl_rel1_gpr_val => [:ctl, :lsq_ctl_rel1_gpr_val]
  port :lsq_ctl_rel1_ta_gpr => [:ctl, :lsq_ctl_rel1_ta_gpr]
  port :lsq_ctl_rel1_upd_gpr => [:ctl, :lsq_ctl_rel1_upd_gpr]
  port :lsq_ctl_rel1_clr_val => [:ctl, :lsq_ctl_rel1_clr_val]
  port :lsq_ctl_rel1_set_val => [:ctl, :lsq_ctl_rel1_set_val]
  port :lsq_ctl_rel1_data_val => [:ctl, :lsq_ctl_rel1_data_val]
  port :lsq_ctl_rel1_back_inv => [:ctl, :lsq_ctl_rel1_back_inv]
  port :lsq_ctl_rel1_tag => [:ctl, :lsq_ctl_rel1_tag]
  port :lsq_ctl_rel1_classid => [:ctl, :lsq_ctl_rel1_classid]
  port :lsq_ctl_rel1_lock_set => [:ctl, :lsq_ctl_rel1_lock_set]
  port :lsq_ctl_rel1_watch_set => [:ctl, :lsq_ctl_rel1_watch_set]
  port :lsq_ctl_rel2_blk_req => [:ctl, :lsq_ctl_rel2_blk_req]
  port :lsq_ctl_rel2_data => [:ctl, :lsq_ctl_rel2_data]
  port :lsq_ctl_stq2_blk_req => [:ctl, :lsq_ctl_stq2_blk_req]
  port :lsq_ctl_stq5_itag => [:ctl, :lsq_ctl_stq5_itag]
  port :lsq_ctl_stq5_tgpr => [:ctl, :lsq_ctl_stq5_tgpr]
  port :lsq_ctl_rel2_upd_val => [:ctl, :lsq_ctl_rel2_upd_val]
  port :lsq_ctl_rel3_l1dump_val => [:ctl, :lsq_ctl_rel3_l1dump_val]
  port :lsq_ctl_rel3_clr_relq => [:ctl, :lsq_ctl_rel3_clr_relq]
  port [:ctl, :ctl_lsq_stq4_perr_reject] => :ctl_lsq_stq4_perr_reject
  port [:ctl, :ctl_dat_stq5_way_perr_inval] => :ctl_dat_stq5_way_perr_inval
  port :lsq_ctl_ex3_strg_val => [:ctl, :lsq_ctl_ex3_strg_val]
  port :lsq_ctl_ex3_strg_noop => [:ctl, :lsq_ctl_ex3_strg_noop]
  port :lsq_ctl_ex3_illeg_lswx => [:ctl, :lsq_ctl_ex3_illeg_lswx]
  port :lsq_ctl_ex3_ct_val => [:ctl, :lsq_ctl_ex3_ct_val]
  port :lsq_ctl_ex3_be_ct => [:ctl, :lsq_ctl_ex3_be_ct]
  port :lsq_ctl_ex3_le_ct => [:ctl, :lsq_ctl_ex3_le_ct]
  port :lsq_ctl_stq_cpl_ready => [:ctl, :lsq_ctl_stq_cpl_ready]
  port :lsq_ctl_stq_cpl_ready_itag => [:ctl, :lsq_ctl_stq_cpl_ready_itag]
  port :lsq_ctl_stq_cpl_ready_tid => [:ctl, :lsq_ctl_stq_cpl_ready_tid]
  port :lsq_ctl_stq_n_flush => [:ctl, :lsq_ctl_stq_n_flush]
  port :lsq_ctl_stq_np1_flush => [:ctl, :lsq_ctl_stq_np1_flush]
  port :lsq_ctl_stq_exception_val => [:ctl, :lsq_ctl_stq_exception_val]
  port :lsq_ctl_stq_exception => [:ctl, :lsq_ctl_stq_exception]
  port :lsq_ctl_stq_dacrw => [:ctl, :lsq_ctl_stq_dacrw]
  port :lsq_ctl_sync_in_stq => [:ctl, :lsq_ctl_sync_in_stq]
  port :lsq_ctl_sync_done => [:ctl, :lsq_ctl_sync_done]
  port [:ctl, :ctl_lsq_stq_cpl_blk] => :ctl_lsq_stq_cpl_blk
  port [:ctl, :ctl_lsq_ex_pipe_full] => :ctl_lsq_ex_pipe_full
  port [:ctl, :ctl_lsq_ex2_streq_val] => :ctl_lsq_ex2_streq_val
  port [:ctl, :ctl_lsq_ex2_itag] => :ctl_lsq_ex2_itag
  port [:ctl, :ctl_lsq_ex2_thrd_id] => :ctl_lsq_ex2_thrd_id
  port [:ctl, :ctl_lsq_ex3_ldreq_val] => :ctl_lsq_ex3_ldreq_val
  port [:ctl, :ctl_lsq_ex3_wchkall_val] => :ctl_lsq_ex3_wchkall_val
  port [:ctl, :ctl_lsq_ex3_pfetch_val] => :ctl_lsq_ex3_pfetch_val
  port [:ctl, :ctl_lsq_ex3_byte_en] => :ctl_lsq_ex3_byte_en
  port [:ctl, :ctl_lsq_ex3_p_addr] => :ctl_lsq_ex3_p_addr
  port [:ctl, :ctl_lsq_ex3_thrd_id] => :ctl_lsq_ex3_thrd_id
  port [:ctl, :ctl_lsq_ex3_algebraic] => :ctl_lsq_ex3_algebraic
  port [:ctl, :ctl_lsq_ex3_opsize] => :ctl_lsq_ex3_opsize
  port [:ctl, :ctl_lsq_ex4_ldreq_val] => :ctl_lsq_ex4_ldreq_val
  port [:ctl, :ctl_lsq_ex4_binvreq_val] => :ctl_lsq_ex4_binvreq_val
  port [:ctl, :ctl_lsq_ex4_streq_val] => :ctl_lsq_ex4_streq_val
  port [:ctl, :ctl_lsq_ex4_othreq_val] => :ctl_lsq_ex4_othreq_val
  port [:ctl, :ctl_lsq_ex4_p_addr] => :ctl_lsq_ex4_p_addr
  port [:ctl, :ctl_lsq_ex4_dReq_val] => :ctl_lsq_ex4_dReq_val
  port [:ctl, :ctl_lsq_ex4_gath_load] => :ctl_lsq_ex4_gath_load
  port [:ctl, :ctl_lsq_ex4_send_l2] => :ctl_lsq_ex4_send_l2
  port [:ctl, :ctl_lsq_ex4_has_data] => :ctl_lsq_ex4_has_data
  port [:ctl, :ctl_lsq_ex4_cline_chk] => :ctl_lsq_ex4_cline_chk
  port [:ctl, :ctl_lsq_ex4_wimge] => :ctl_lsq_ex4_wimge
  port [:ctl, :ctl_lsq_ex4_byte_swap] => :ctl_lsq_ex4_byte_swap
  port [:ctl, :ctl_lsq_ex4_is_sync] => :ctl_lsq_ex4_is_sync
  port [:ctl, :ctl_lsq_ex4_all_thrd_chk] => :ctl_lsq_ex4_all_thrd_chk
  port [:ctl, :ctl_lsq_ex4_is_store] => :ctl_lsq_ex4_is_store
  port [:ctl, :ctl_lsq_ex4_is_resv] => :ctl_lsq_ex4_is_resv
  port [:ctl, :ctl_lsq_ex4_is_mfgpr] => :ctl_lsq_ex4_is_mfgpr
  port [:ctl, :ctl_lsq_ex4_is_icswxr] => :ctl_lsq_ex4_is_icswxr
  port [:ctl, :ctl_lsq_ex4_is_icbi] => :ctl_lsq_ex4_is_icbi
  port [:ctl, :ctl_lsq_ex4_watch_clr] => :ctl_lsq_ex4_watch_clr
  port [:ctl, :ctl_lsq_ex4_watch_clr_all] => :ctl_lsq_ex4_watch_clr_all
  port [:ctl, :ctl_lsq_ex4_mtspr_trace] => :ctl_lsq_ex4_mtspr_trace
  port [:ctl, :ctl_lsq_ex4_is_inval_op] => :ctl_lsq_ex4_is_inval_op
  port [:ctl, :ctl_lsq_ex4_is_cinval] => :ctl_lsq_ex4_is_cinval
  port [:ctl, :ctl_lsq_ex5_lock_clr] => :ctl_lsq_ex5_lock_clr
  port [:ctl, :ctl_lsq_ex5_lock_set] => :ctl_lsq_ex5_lock_set
  port [:ctl, :ctl_lsq_ex5_watch_set] => :ctl_lsq_ex5_watch_set
  port [:ctl, :ctl_lsq_ex5_tgpr] => :ctl_lsq_ex5_tgpr
  port [:ctl, :ctl_lsq_ex5_axu_val] => :ctl_lsq_ex5_axu_val
  port [:ctl, :ctl_lsq_ex5_is_epid] => :ctl_lsq_ex5_is_epid
  port [:ctl, :ctl_lsq_ex5_usr_def] => :ctl_lsq_ex5_usr_def
  port [:ctl, :ctl_lsq_ex5_drop_rel] => :ctl_lsq_ex5_drop_rel
  port [:ctl, :ctl_lsq_ex5_flush_req] => :ctl_lsq_ex5_flush_req
  port [:ctl, :ctl_lsq_ex5_flush_pfetch] => :ctl_lsq_ex5_flush_pfetch
  port [:ctl, :ctl_lsq_ex5_cmmt_events] => :ctl_lsq_ex5_cmmt_events
  port [:ctl, :ctl_lsq_ex5_perf_val0] => :ctl_lsq_ex5_perf_val0
  port [:ctl, :ctl_lsq_ex5_perf_sel0] => :ctl_lsq_ex5_perf_sel0
  port [:ctl, :ctl_lsq_ex5_perf_val1] => :ctl_lsq_ex5_perf_val1
  port [:ctl, :ctl_lsq_ex5_perf_sel1] => :ctl_lsq_ex5_perf_sel1
  port [:ctl, :ctl_lsq_ex5_perf_val2] => :ctl_lsq_ex5_perf_val2
  port [:ctl, :ctl_lsq_ex5_perf_sel2] => :ctl_lsq_ex5_perf_sel2
  port [:ctl, :ctl_lsq_ex5_perf_val3] => :ctl_lsq_ex5_perf_val3
  port [:ctl, :ctl_lsq_ex5_perf_sel3] => :ctl_lsq_ex5_perf_sel3
  port [:ctl, :ctl_lsq_ex5_not_touch] => :ctl_lsq_ex5_not_touch
  port [:ctl, :ctl_lsq_ex5_class_id] => :ctl_lsq_ex5_class_id
  port [:ctl, :ctl_lsq_ex5_dvc] => :ctl_lsq_ex5_dvc
  port [:ctl, :ctl_lsq_ex5_dacrw] => :ctl_lsq_ex5_dacrw
  port [:ctl, :ctl_lsq_ex5_ttype] => :ctl_lsq_ex5_ttype
  port [:ctl, :ctl_lsq_ex5_l_fld] => :ctl_lsq_ex5_l_fld
  port [:ctl, :ctl_lsq_ex5_load_hit] => :ctl_lsq_ex5_load_hit
  port :lsq_ctl_ex6_ldq_events => [:ctl, :lsq_ctl_ex6_ldq_events]
  port :lsq_ctl_ex6_stq_events => [:ctl, :lsq_ctl_ex6_stq_events]
  port [:ctl, :ctl_lsq_ex6_ldh_dacrw] => :ctl_lsq_ex6_ldh_dacrw
  port [:ctl, :ctl_lsq_stq3_icswx_data] => :ctl_lsq_stq3_icswx_data
  port [:ctl, :ctl_lsq_dbg_int_en] => :ctl_lsq_dbg_int_en
  port [:ctl, :ctl_lsq_ldp_idle] => :ctl_lsq_ldp_idle
  port [:ctl, :ctl_lsq_rv1_dir_rd_val] => :ctl_lsq_rv1_dir_rd_val
  port [:ctl, :ctl_lsq_spr_lsucr0_ford] => :ctl_lsq_spr_lsucr0_ford
  port [:ctl, :ctl_lsq_spr_lsucr0_b2b] => :ctl_lsq_spr_lsucr0_b2b
  port [:ctl, :ctl_lsq_spr_lsucr0_lge] => :ctl_lsq_spr_lsucr0_lge
  port [:ctl, :ctl_lsq_spr_lsucr0_lca] => :ctl_lsq_spr_lsucr0_lca
  port [:ctl, :ctl_lsq_spr_lsucr0_sca] => :ctl_lsq_spr_lsucr0_sca
  port [:ctl, :ctl_lsq_spr_lsucr0_dfwd] => :ctl_lsq_spr_lsucr0_dfwd
  port [:ctl, :ctl_lsq_ex4_xu1_data] => :ctl_lsq_ex4_xu1_data
  port [:ctl, :ctl_lsq_pf_empty] => :ctl_lsq_pf_empty
  port [:ctl, :dir_arr_wr_enable] => :dir_arr_wr_enable
  port [:ctl, :dir_arr_wr_way] => :dir_arr_wr_way
  port [:ctl, :dir_arr_wr_addr] => :dir_arr_wr_addr
  port [:ctl, :dir_arr_wr_data] => :dir_arr_wr_data
  port :dir_arr_rd_data1 => [:ctl, :dir_arr_rd_data1]
  port [:ctl, :ctl_dat_ex1_data_act] => :ctl_dat_ex1_data_act
  port [:ctl, :ctl_dat_ex2_eff_addr] => :ctl_dat_ex2_eff_addr
  port [:ctl, :ctl_dat_ex3_opsize] => :ctl_dat_ex3_opsize
  port [:ctl, :ctl_dat_ex3_le_mode] => :ctl_dat_ex3_le_mode
  port [:ctl, :ctl_dat_ex3_le_ld_rotsel] => :ctl_dat_ex3_le_ld_rotsel
  port [:ctl, :ctl_dat_ex3_be_ld_rotsel] => :ctl_dat_ex3_be_ld_rotsel
  port [:ctl, :ctl_dat_ex3_algebraic] => :ctl_dat_ex3_algebraic
  port [:ctl, :ctl_dat_ex3_le_alg_rotsel] => :ctl_dat_ex3_le_alg_rotsel
  port [:ctl, :ctl_dat_ex4_way_hit] => :ctl_dat_ex4_way_hit
  port :dat_ctl_dcarr_perr_way => [:ctl, :dat_ctl_dcarr_perr_way]
  port :dat_ctl_ex5_load_data => [:ctl, :dat_ctl_ex5_load_data]
  port :dat_ctl_stq6_axu_data => [:ctl, :dat_ctl_stq6_axu_data]
  port [:ctl, :stq4_dcarr_wren] => :stq4_dcarr_wren
  port [:ctl, :stq4_dcarr_way_en] => :stq4_dcarr_way_en
  port [:ctl, :ctl_spr_dvc1_dbg] => :ctl_spr_dvc1_dbg
  port [:ctl, :ctl_spr_dvc2_dbg] => :ctl_spr_dvc2_dbg
  port [:ctl, :ctl_perv_spr_lesr1] => :ctl_perv_spr_lesr1
  port [:ctl, :ctl_perv_spr_lesr2] => :ctl_perv_spr_lesr2
  port [:ctl, :ctl_spr_dbcr2_dvc1be] => :ctl_spr_dbcr2_dvc1be
  port [:ctl, :ctl_spr_dbcr2_dvc2be] => :ctl_spr_dbcr2_dvc2be
  port [:ctl, :ctl_spr_dbcr2_dvc1m] => :ctl_spr_dbcr2_dvc1m
  port [:ctl, :ctl_spr_dbcr2_dvc2m] => :ctl_spr_dbcr2_dvc2m
  port [:ctl, :ctl_perv_ex6_perf_events] => :ctl_perv_ex6_perf_events
  port [:ctl, :ctl_perv_stq4_perf_events] => :ctl_perv_stq4_perf_events
  port [:ctl, :ctl_perv_dir_perf_events] => :ctl_perv_dir_perf_events
  port [:ctl, :lq_pc_err_derat_parity] => :lq_pc_err_derat_parity
  port [:ctl, :lq_pc_err_dir_ldp_parity] => :lq_pc_err_dir_ldp_parity
  port [:ctl, :lq_pc_err_dir_stp_parity] => :lq_pc_err_dir_stp_parity
  port [:ctl, :lq_pc_err_dcache_parity] => :lq_pc_err_dcache_parity
  port [:ctl, :lq_pc_err_derat_multihit] => :lq_pc_err_derat_multihit
  port [:ctl, :lq_pc_err_dir_ldp_multihit] => :lq_pc_err_dir_ldp_multihit
  port [:ctl, :lq_pc_err_dir_stp_multihit] => :lq_pc_err_dir_stp_multihit
  port [:ctl, :lq_pc_err_prefetcher_parity] => :lq_pc_err_prefetcher_parity
  port :vdd => [:ctl, :vcs]
  port :vdd => [:ctl, :vdd]
  port :gnd => [:ctl, :gnd]
  port :clk => [:ctl, :clk]
  port :rst => [:ctl, :rst]
  port :sg_2 => [:ctl, :sg_2]
  port :fce_2 => [:ctl, :fce_2]
  port :func_sl_thold_2 => [:ctl, :func_sl_thold_2]
  port :func_nsl_thold_2 => [:ctl, :func_nsl_thold_2]
  port :func_slp_sl_thold_2 => [:ctl, :func_slp_sl_thold_2]
  port :func_slp_nsl_thold_2 => [:ctl, :func_slp_nsl_thold_2]
  port :pc_lq_init_reset => [:ctl, :pc_lq_init_reset]
  port :pc_lq_ccflush_dc => [:ctl, :pc_lq_ccflush_dc]
  port :clkoff_dc_b => [:ctl, :clkoff_dc_b]
  port :d_mode_dc => [:ctl, :d_mode_dc]
  port :ctl_delay_lclkr_dc => [:ctl, :delay_lclkr_dc]
  port :ctl_mpw1_dc_b => [:ctl, :mpw1_dc_b]
  port :mpw2_dc_b => [:ctl, :mpw2_dc_b]
  port :g8t_clkoff_dc_b => [:ctl, :g8t_clkoff_dc_b]
  port :g8t_d_mode_dc => [:ctl, :g8t_d_mode_dc]
  port :g8t_delay_lclkr_dc => [:ctl, :g8t_delay_lclkr_dc]
  port :g8t_mpw1_dc_b => [:ctl, :g8t_mpw1_dc_b]
  port :g8t_mpw2_dc_b => [:ctl, :g8t_mpw2_dc_b]
  port :cfg_slp_sl_thold_2 => [:ctl, :cfg_slp_sl_thold_2]
  port :cfg_sl_thold_2 => [:ctl, :cfg_sl_thold_2]
  port :regf_slp_sl_thold_2 => [:ctl, :regf_slp_sl_thold_2]
  port :abst_sl_thold_2 => [:ctl, :abst_sl_thold_2]
  port :abst_slp_sl_thold_2 => [:ctl, :abst_slp_sl_thold_2]
  port :time_sl_thold_2 => [:ctl, :time_sl_thold_2]
  port :ary_nsl_thold_2 => [:ctl, :ary_nsl_thold_2]
  port :ary_slp_nsl_thold_2 => [:ctl, :ary_slp_nsl_thold_2]
  port :repr_sl_thold_2 => [:ctl, :repr_sl_thold_2]
  port :bolt_sl_thold_2 => [:ctl, :bolt_sl_thold_2]
  port :bo_enable_2 => [:ctl, :bo_enable_2]
  port :an_ac_scan_dis_dc_b => [:ctl, :an_ac_scan_dis_dc_b]
  port :an_ac_scan_diag_dc => [:ctl, :an_ac_scan_diag_dc]
  port :an_ac_lbist_en_dc => [:ctl, :an_ac_lbist_en_dc]
  port :an_ac_atpg_en_dc => [:ctl, :an_ac_atpg_en_dc]
  port :an_ac_grffence_en_dc => [:ctl, :an_ac_grffence_en_dc]
  port :an_ac_lbist_ary_wrt_thru_dc => [:ctl, :an_ac_lbist_ary_wrt_thru_dc]
  port :pc_lq_abist_ena_dc => [:ctl, :pc_lq_abist_ena_dc]
  port :pc_lq_abist_raw_dc_b => [:ctl, :pc_lq_abist_raw_dc_b]
  port :pc_lq_bo_unload => [:ctl, :pc_lq_bo_unload]
  port :pc_lq_bo_repair => [:ctl, :pc_lq_bo_repair]
  port :pc_lq_bo_reset => [:ctl, :pc_lq_bo_reset]
  port :pc_lq_bo_shdata => [:ctl, :pc_lq_bo_shdata]
  port :ctl_pc_lq_bo_select => [:ctl, :pc_lq_bo_select]
  port [:ctl, :lq_pc_bo_fail] => :ctl_lq_pc_bo_fail
  port [:ctl, :lq_pc_bo_diagout] => :ctl_lq_pc_bo_diagout
  port :pc_lq_ram_active => [:ctl, :pc_lq_ram_active]
  port [:ctl, :lq_pc_ram_data_val] => :lq_pc_ram_data_val
  port [:ctl, :lq_pc_ram_data] => :lq_pc_ram_data
  port :pc_lq_abist_wl64_comp_ena => [:ctl, :pc_lq_abist_wl64_comp_ena]
  port :pc_lq_abist_g8t_wenb => [:ctl, :pc_lq_abist_g8t_wenb]
  port :pc_lq_abist_g8t1p_renb_0 => [:ctl, :pc_lq_abist_g8t1p_renb_0]
  port :pc_lq_abist_g8t_dcomp => [:ctl, :pc_lq_abist_g8t_dcomp]
  port :pc_lq_abist_g8t_bw_1 => [:ctl, :pc_lq_abist_g8t_bw_1]
  port :pc_lq_abist_g8t_bw_0 => [:ctl, :pc_lq_abist_g8t_bw_0]
  port :pc_lq_abist_di_0 => [:ctl, :pc_lq_abist_di_0]
  port :ctl_pc_lq_abist_waddr_0 => [:ctl, :pc_lq_abist_waddr_0]
  port :ctl_pc_lq_abist_raddr_0 => [:ctl, :pc_lq_abist_raddr_0]
  port :cam_clkoff_dc_b => [:ctl, :cam_clkoff_dc_b]
  port :cam_d_mode_dc => [:ctl, :cam_d_mode_dc]
  port :cam_act_dis_dc => [:ctl, :cam_act_dis_dc]
  port :cam_delay_lclkr_dc => [:ctl, :cam_delay_lclkr_dc]
  port :cam_mpw1_dc_b => [:ctl, :cam_mpw1_dc_b]
  port :cam_mpw2_dc_b => [:ctl, :cam_mpw2_dc_b]
  port :ctl_abst_scan_in => [:ctl, :abst_scan_in]
  port :time_scan_in => [:ctl, :time_scan_in]
  port :repr_scan_in => [:ctl, :repr_scan_in]
  port :ctl_func_scan_in => [:ctl, :func_scan_in]
  port :regf_scan_in => [:ctl, :regf_scan_in]
  port :ccfg_scan_in => [:ctl, :ccfg_scan_in]
  port [:ctl, :abst_scan_out] => :ctl_abst_scan_out
  port [:ctl, :time_scan_out] => :ctl_time_scan_out
  port [:ctl, :repr_scan_out] => :ctl_repr_scan_out
  port [:ctl, :func_scan_out] => :ctl_func_scan_out
  port [:ctl, :regf_scan_out] => :regf_scan_out
  port [:ctl, :ccfg_scan_out] => :ccfg_scan_out

  instance :dat, LqData
  port :ctl_dat_ex1_data_act => [:dat, :ctl_dat_ex1_data_act]
  port :ctl_dat_ex2_eff_addr => [:dat, :ctl_dat_ex2_eff_addr]
  port :ctl_dat_ex3_opsize => [:dat, :ctl_dat_ex3_opsize]
  port :ctl_dat_ex3_le_ld_rotsel => [:dat, :ctl_dat_ex3_le_ld_rotsel]
  port :ctl_dat_ex3_be_ld_rotsel => [:dat, :ctl_dat_ex3_be_ld_rotsel]
  port :ctl_dat_ex3_algebraic => [:dat, :ctl_dat_ex3_algebraic]
  port :ctl_dat_ex3_le_alg_rotsel => [:dat, :ctl_dat_ex3_le_alg_rotsel]
  port :ctl_dat_ex3_le_mode => [:dat, :ctl_dat_ex3_le_mode]
  port :ctl_dat_ex4_way_hit => [:dat, :ctl_dat_ex4_way_hit]
  port :xu_lq_spr_xucr0_dcdis => [:dat, :xu_lq_spr_xucr0_dcdis]
  port :lsq_dat_stq1_stg_act => [:dat, :lsq_dat_stq1_stg_act]
  port :lsq_dat_stq1_val => [:dat, :lsq_dat_stq1_val]
  port :lsq_dat_stq1_mftgpr_val => [:dat, :lsq_dat_stq1_mftgpr_val]
  port :lsq_dat_stq1_store_val => [:dat, :lsq_dat_stq1_store_val]
  port :lsq_dat_stq1_byte_en => [:dat, :lsq_dat_stq1_byte_en]
  port :lsq_dat_stq1_op_size => [:dat, :lsq_dat_stq1_op_size]
  port :lsq_dat_stq1_le_mode => [:dat, :lsq_dat_stq1_le_mode]
  port :lsq_dat_stq1_addr => [:dat, :lsq_dat_stq1_addr]
  port :lsq_dat_stq2_blk_req => [:dat, :lsq_dat_stq2_blk_req]
  port :lsq_dat_stq2_store_data => [:dat, :lsq_dat_stq2_store_data]
  port :lsq_dat_rel1_data_val => [:dat, :lsq_dat_rel1_data_val]
  port :lsq_dat_rel1_qw => [:dat, :lsq_dat_rel1_qw]
  port :stq4_dcarr_wren => [:dat, :stq4_dcarr_wren]
  port :stq4_dcarr_way_en => [:dat, :stq4_dcarr_way_en]
  port :ctl_dat_stq5_way_perr_inval => [:dat, :ctl_dat_stq5_way_perr_inval]
  port [:dat, :dat_ctl_dcarr_perr_way] => :dat_ctl_dcarr_perr_way
  port [:dat, :dat_ctl_ex5_load_data] => :dat_ctl_ex5_load_data
  port [:dat, :dat_ctl_stq6_axu_data] => :dat_ctl_stq6_axu_data
  port [:dat, :dat_lsq_stq4_128data] => :dat_lsq_stq4_128data
  port :pc_lq_inj_dcache_parity => [:dat, :pc_lq_inj_dcache_parity]
  port :vdd => [:dat, :vdd]
  port :gnd => [:dat, :gnd]
  port :vdd => [:dat, :vcs]
  port :clk => [:dat, :clk]
  port :rst => [:dat, :rst]
  port :pc_lq_ccflush_dc => [:dat, :pc_lq_ccflush_dc]
  port :sg_2 => [:dat, :sg_2]
  port :fce_2 => [:dat, :fce_2]
  port :func_sl_thold_2 => [:dat, :func_sl_thold_2]
  port :func_nsl_thold_2 => [:dat, :func_nsl_thold_2]
  port :clkoff_dc_b => [:dat, :clkoff_dc_b]
  port :d_mode_dc => [:dat, :d_mode_dc]
  port :dat_delay_lclkr_dc => [:dat, :delay_lclkr_dc]
  port :dat_mpw1_dc_b => [:dat, :mpw1_dc_b]
  port :mpw2_dc_b => [:dat, :mpw2_dc_b]
  port :g8t_clkoff_dc_b => [:dat, :g8t_clkoff_dc_b]
  port :g8t_d_mode_dc => [:dat, :g8t_d_mode_dc]
  port :g8t_delay_lclkr_dc => [:dat, :g8t_delay_lclkr_dc]
  port :g8t_mpw1_dc_b => [:dat, :g8t_mpw1_dc_b]
  port :g8t_mpw2_dc_b => [:dat, :g8t_mpw2_dc_b]
  port :abst_sl_thold_2 => [:dat, :abst_sl_thold_2]
  port :time_sl_thold_2 => [:dat, :time_sl_thold_2]
  port :ary_nsl_thold_2 => [:dat, :ary_nsl_thold_2]
  port :repr_sl_thold_2 => [:dat, :repr_sl_thold_2]
  port :bolt_sl_thold_2 => [:dat, :bolt_sl_thold_2]
  port :bo_enable_2 => [:dat, :bo_enable_2]
  port :an_ac_scan_dis_dc_b => [:dat, :an_ac_scan_dis_dc_b]
  port :an_ac_scan_diag_dc => [:dat, :an_ac_scan_diag_dc]
  port :an_ac_lbist_ary_wrt_thru_dc => [:dat, :an_ac_lbist_ary_wrt_thru_dc]
  port :pc_lq_abist_ena_dc => [:dat, :pc_lq_abist_ena_dc]
  port :pc_lq_abist_raw_dc_b => [:dat, :pc_lq_abist_raw_dc_b]
  port :pc_lq_bo_unload => [:dat, :pc_lq_bo_unload]
  port :pc_lq_bo_repair => [:dat, :pc_lq_bo_repair]
  port :pc_lq_bo_reset => [:dat, :pc_lq_bo_reset]
  port :pc_lq_bo_shdata => [:dat, :pc_lq_bo_shdata]
  port :dat_pc_lq_bo_select => [:dat, :pc_lq_bo_select]
  port [:dat, :lq_pc_bo_fail] => :dat_lq_pc_bo_fail
  port [:dat, :lq_pc_bo_diagout] => :dat_lq_pc_bo_diagout
  port :pc_lq_abist_wl256_comp_ena => [:dat, :pc_lq_abist_wl256_comp_ena]
  port :pc_lq_abist_g8t_wenb => [:dat, :pc_lq_abist_g8t_wenb]
  port :pc_lq_abist_g8t1p_renb_0 => [:dat, :pc_lq_abist_g8t1p_renb_0]
  port :pc_lq_abist_g8t_dcomp => [:dat, :pc_lq_abist_g8t_dcomp]
  port :pc_lq_abist_g8t_bw_1 => [:dat, :pc_lq_abist_g8t_bw_1]
  port :pc_lq_abist_g8t_bw_0 => [:dat, :pc_lq_abist_g8t_bw_0]
  port :pc_lq_abist_di_0 => [:dat, :pc_lq_abist_di_0]
  port :pc_lq_abist_waddr_0 => [:dat, :pc_lq_abist_waddr_0]
  port :pc_lq_abist_raddr_0 => [:dat, :pc_lq_abist_raddr_0]
  port :dat_abst_scan_in => [:dat, :abst_scan_in]
  port :ctl_time_scan_out => [:dat, :time_scan_in]
  port :ctl_repr_scan_out => [:dat, :repr_scan_in]
  port :dat_func_scan_in => [:dat, :func_scan_in]
  port [:dat, :abst_scan_out] => :dat_abst_scan_out
  port [:dat, :time_scan_out] => :dat_time_scan_out
  port [:dat, :repr_scan_out] => :dat_repr_scan_out
  port [:dat, :func_scan_out] => :dat_func_scan_out

  instance :lsq, LqLsq
  port :rv_lq_rv1_i0_vld => [:lsq, :rv_lq_rv1_i0_vld]
  port :rv_lq_rv1_i0_ucode_preissue => [:lsq, :rv_lq_rv1_i0_ucode_preissue]
  port :rv_lq_rv1_i0_s3_t => [:lsq, :rv_lq_rv1_i0_s3_t]
  port :rv_lq_rv1_i0_isLoad => [:lsq, :rv_lq_rv1_i0_isLoad]
  port :rv_lq_rv1_i0_isStore => [:lsq, :rv_lq_rv1_i0_isStore]
  port :rv_lq_rv1_i0_itag => [:lsq, :rv_lq_rv1_i0_itag]
  port :rv_lq_rv1_i0_rte_lq => [:lsq, :rv_lq_rv1_i0_rte_lq]
  port :rv_lq_rv1_i0_rte_sq => [:lsq, :rv_lq_rv1_i0_rte_sq]
  port :rv_lq_rv1_i1_vld => [:lsq, :rv_lq_rv1_i1_vld]
  port :rv_lq_rv1_i1_ucode_preissue => [:lsq, :rv_lq_rv1_i1_ucode_preissue]
  port :rv_lq_rv1_i1_s3_t => [:lsq, :rv_lq_rv1_i1_s3_t]
  port :rv_lq_rv1_i1_isLoad => [:lsq, :rv_lq_rv1_i1_isLoad]
  port :rv_lq_rv1_i1_isStore => [:lsq, :rv_lq_rv1_i1_isStore]
  port :rv_lq_rv1_i1_itag => [:lsq, :rv_lq_rv1_i1_itag]
  port :rv_lq_rv1_i1_rte_lq => [:lsq, :rv_lq_rv1_i1_rte_lq]
  port :rv_lq_rv1_i1_rte_sq => [:lsq, :rv_lq_rv1_i1_rte_sq]
  port :xu1_lq_ex2_stq_val => [:lsq, :xu1_lq_ex2_stq_val]
  port :xu1_lq_ex2_stq_itag => [:lsq, :xu1_lq_ex2_stq_itag]
  port :xu1_lq_ex2_stq_dvc1_cmp => [:lsq, :xu1_lq_ex2_stq_dvc1_cmp]
  port :xu1_lq_ex2_stq_dvc2_cmp => [:lsq, :xu1_lq_ex2_stq_dvc2_cmp]
  port :ctl_lsq_ex4_xu1_data => [:lsq, :ctl_lsq_ex4_xu1_data]
  port :xu1_lq_ex3_illeg_lswx => [:lsq, :xu1_lq_ex3_illeg_lswx]
  port :xu1_lq_ex3_strg_noop => [:lsq, :xu1_lq_ex3_strg_noop]
  port :xu_lq_axu_ex_stq_val => [:lsq, :xu_lq_axu_ex_stq_val]
  port :xu_lq_axu_ex_stq_itag => [:lsq, :xu_lq_axu_ex_stq_itag]
  port :xu_lq_axu_exp1_stq_data => [:lsq, :xu_lq_axu_exp1_stq_data]
  port :rv_lq_vld => [:lsq, :rv_lq_vld]
  port :rv_lq_isLoad => [:lsq, :rv_lq_isLoad]
  port :rv_lq_rvs_empty => [:lsq, :rv_lq_rvs_empty]
  port :ctl_lsq_rv1_dir_rd_val => [:lsq, :ctl_lsq_rv1_dir_rd_val]
  port :ctl_lsq_ex2_streq_val => [:lsq, :ctl_lsq_ex2_streq_val]
  port :ctl_lsq_ex2_itag => [:lsq, :ctl_lsq_ex2_itag]
  port :ctl_lsq_ex2_thrd_id => [:lsq, :ctl_lsq_ex2_thrd_id]
  port :ctl_lsq_ex3_ldreq_val => [:lsq, :ctl_lsq_ex3_ldreq_val]
  port :ctl_lsq_ex3_wchkall_val => [:lsq, :ctl_lsq_ex3_wchkall_val]
  port :ctl_lsq_ex3_pfetch_val => [:lsq, :ctl_lsq_ex3_pfetch_val]
  port :ctl_lsq_ex3_byte_en => [:lsq, :ctl_lsq_ex3_byte_en]
  port :ctl_lsq_ex3_p_addr => [:lsq, :ctl_lsq_ex3_p_addr]
  port :ctl_lsq_ex3_thrd_id => [:lsq, :ctl_lsq_ex3_thrd_id]
  port :ctl_lsq_ex3_algebraic => [:lsq, :ctl_lsq_ex3_algebraic]
  port :ctl_lsq_ex3_opsize => [:lsq, :ctl_lsq_ex3_opsize]
  port :ctl_lsq_ex4_ldreq_val => [:lsq, :ctl_lsq_ex4_ldreq_val]
  port :ctl_lsq_ex4_binvreq_val => [:lsq, :ctl_lsq_ex4_binvreq_val]
  port :ctl_lsq_ex4_streq_val => [:lsq, :ctl_lsq_ex4_streq_val]
  port :ctl_lsq_ex4_othreq_val => [:lsq, :ctl_lsq_ex4_othreq_val]
  port :ctl_lsq_ex4_p_addr => [:lsq, :ctl_lsq_ex4_p_addr]
  port :ctl_lsq_ex4_dReq_val => [:lsq, :ctl_lsq_ex4_dReq_val]
  port :ctl_lsq_ex4_gath_load => [:lsq, :ctl_lsq_ex4_gath_load]
  port :ctl_lsq_ex4_send_l2 => [:lsq, :ctl_lsq_ex4_send_l2]
  port :ctl_lsq_ex4_has_data => [:lsq, :ctl_lsq_ex4_has_data]
  port :ctl_lsq_ex4_cline_chk => [:lsq, :ctl_lsq_ex4_cline_chk]
  port :ctl_lsq_ex4_wimge => [:lsq, :ctl_lsq_ex4_wimge]
  port :ctl_lsq_ex4_byte_swap => [:lsq, :ctl_lsq_ex4_byte_swap]
  port :ctl_lsq_ex4_is_sync => [:lsq, :ctl_lsq_ex4_is_sync]
  port :ctl_lsq_ex4_all_thrd_chk => [:lsq, :ctl_lsq_ex4_all_thrd_chk]
  port :ctl_lsq_ex4_is_icbi => [:lsq, :ctl_lsq_ex4_is_icbi]
  port :ctl_lsq_ex4_watch_clr => [:lsq, :ctl_lsq_ex4_watch_clr]
  port :ctl_lsq_ex4_watch_clr_all => [:lsq, :ctl_lsq_ex4_watch_clr_all]
  port :ctl_lsq_ex4_mtspr_trace => [:lsq, :ctl_lsq_ex4_mtspr_trace]
  port :ctl_lsq_ex4_is_resv => [:lsq, :ctl_lsq_ex4_is_resv]
  port :ctl_lsq_ex4_is_mfgpr => [:lsq, :ctl_lsq_ex4_is_mfgpr]
  port :ctl_lsq_ex4_is_icswxr => [:lsq, :ctl_lsq_ex4_is_icswxr]
  port :ctl_lsq_ex4_is_store => [:lsq, :ctl_lsq_ex4_is_store]
  port :ctl_lsq_ex4_is_inval_op => [:lsq, :ctl_lsq_ex4_is_inval_op]
  port :ctl_lsq_ex4_is_cinval => [:lsq, :ctl_lsq_ex4_is_cinval]
  port :ctl_lsq_ex5_lock_clr => [:lsq, :ctl_lsq_ex5_lock_clr]
  port :ctl_lsq_ex5_lock_set => [:lsq, :ctl_lsq_ex5_lock_set]
  port :ctl_lsq_ex5_watch_set => [:lsq, :ctl_lsq_ex5_watch_set]
  port :ctl_lsq_ex5_tgpr => [:lsq, :ctl_lsq_ex5_tgpr]
  port :ctl_lsq_ex5_axu_val => [:lsq, :ctl_lsq_ex5_axu_val]
  port :ctl_lsq_ex5_is_epid => [:lsq, :ctl_lsq_ex5_is_epid]
  port :ctl_lsq_ex5_usr_def => [:lsq, :ctl_lsq_ex5_usr_def]
  port :ctl_lsq_ex5_drop_rel => [:lsq, :ctl_lsq_ex5_drop_rel]
  port :ctl_lsq_ex5_flush_req => [:lsq, :ctl_lsq_ex5_flush_req]
  port :ctl_lsq_ex5_flush_pfetch => [:lsq, :ctl_lsq_ex5_flush_pfetch]
  port :ctl_lsq_ex5_cmmt_events => [:lsq, :ctl_lsq_ex5_cmmt_events]
  port :ctl_lsq_ex5_perf_val0 => [:lsq, :ctl_lsq_ex5_perf_val0]
  port :ctl_lsq_ex5_perf_sel0 => [:lsq, :ctl_lsq_ex5_perf_sel0]
  port :ctl_lsq_ex5_perf_val1 => [:lsq, :ctl_lsq_ex5_perf_val1]
  port :ctl_lsq_ex5_perf_sel1 => [:lsq, :ctl_lsq_ex5_perf_sel1]
  port :ctl_lsq_ex5_perf_val2 => [:lsq, :ctl_lsq_ex5_perf_val2]
  port :ctl_lsq_ex5_perf_sel2 => [:lsq, :ctl_lsq_ex5_perf_sel2]
  port :ctl_lsq_ex5_perf_val3 => [:lsq, :ctl_lsq_ex5_perf_val3]
  port :ctl_lsq_ex5_perf_sel3 => [:lsq, :ctl_lsq_ex5_perf_sel3]
  port :ctl_lsq_ex5_not_touch => [:lsq, :ctl_lsq_ex5_not_touch]
  port :ctl_lsq_ex5_class_id => [:lsq, :ctl_lsq_ex5_class_id]
  port :ctl_lsq_ex5_dvc => [:lsq, :ctl_lsq_ex5_dvc]
  port :ctl_lsq_ex5_dacrw => [:lsq, :ctl_lsq_ex5_dacrw]
  port :ctl_lsq_ex5_ttype => [:lsq, :ctl_lsq_ex5_ttype]
  port :ctl_lsq_ex5_l_fld => [:lsq, :ctl_lsq_ex5_l_fld]
  port :ctl_lsq_ex5_load_hit => [:lsq, :ctl_lsq_ex5_load_hit]
  port [:lsq, :lsq_ctl_ex6_ldq_events] => :lsq_ctl_ex6_ldq_events
  port [:lsq, :lsq_ctl_ex6_stq_events] => :lsq_ctl_ex6_stq_events
  port [:lsq, :lsq_perv_ex7_events] => :lsq_perv_ex7_events
  port [:lsq, :lsq_perv_ldq_events] => :lsq_perv_ldq_events
  port [:lsq, :lsq_perv_stq_events] => :lsq_perv_stq_events
  port [:lsq, :lsq_perv_odq_events] => :lsq_perv_odq_events
  port :ctl_lsq_ex6_ldh_dacrw => [:lsq, :ctl_lsq_ex6_ldh_dacrw]
  port :ctl_lsq_stq3_icswx_data => [:lsq, :ctl_lsq_stq3_icswx_data]
  port :ctl_spr_dvc1_dbg => [:lsq, :ctl_lsq_spr_dvc1_dbg]
  port :ctl_spr_dvc2_dbg => [:lsq, :ctl_lsq_spr_dvc2_dbg]
  port :ctl_spr_dbcr2_dvc1m => [:lsq, :ctl_lsq_spr_dbcr2_dvc1m]
  port :ctl_spr_dbcr2_dvc1be => [:lsq, :ctl_lsq_spr_dbcr2_dvc1be]
  port :ctl_spr_dbcr2_dvc2m => [:lsq, :ctl_lsq_spr_dbcr2_dvc2m]
  port :ctl_spr_dbcr2_dvc2be => [:lsq, :ctl_lsq_spr_dbcr2_dvc2be]
  port :ctl_lsq_dbg_int_en => [:lsq, :ctl_lsq_dbg_int_en]
  port :ctl_lsq_ldp_idle => [:lsq, :ctl_lsq_ldp_idle]
  port :ctl_lsq_spr_lsucr0_b2b => [:lsq, :ctl_lsq_spr_lsucr0_b2b]
  port :ctl_lsq_spr_lsucr0_lge => [:lsq, :ctl_lsq_spr_lsucr0_lge]
  port :ctl_lsq_spr_lsucr0_lca => [:lsq, :ctl_lsq_spr_lsucr0_lca]
  port :ctl_lsq_spr_lsucr0_sca => [:lsq, :ctl_lsq_spr_lsucr0_sca]
  port :ctl_lsq_spr_lsucr0_dfwd => [:lsq, :ctl_lsq_spr_lsucr0_dfwd]
  port :ctl_lsq_pf_empty => [:lsq, :ctl_lsq_pf_empty]
  port :dir_arr_wr_enable => [:lsq, :dir_arr_wr_enable]
  port :dir_arr_wr_way => [:lsq, :dir_arr_wr_way]
  port :dir_arr_wr_addr => [:lsq, :dir_arr_wr_addr]
  port :dir_arr_wr_data => [:lsq, :dir_arr_wr_data]
  port [:lsq, :dir_arr_rd_data1] => :dir_arr_rd_data1
  port :xu_lq_spr_xucr0_cls => [:lsq, :xu_lq_spr_xucr0_cls]
  port :xu_lq_spr_xucr0_cred => [:lsq, :xu_lq_spr_xucr0_cred]
  port :iu_lq_spr_iucr0_icbi_ack => [:lsq, :iu_lq_spr_iucr0_icbi_ack]
  port :dat_lsq_stq4_128data => [:lsq, :dat_lsq_stq4_128data]
  port :iu_lq_request => [:lsq, :iu_lq_request]
  port :iu_lq_cTag => [:lsq, :iu_lq_cTag]
  port :iu_lq_ra => [:lsq, :iu_lq_ra]
  port :iu_lq_wimge => [:lsq, :iu_lq_wimge]
  port :iu_lq_userdef => [:lsq, :iu_lq_userdef]
  port [:lsq, :lq_iu_icbi_val] => :lq_iu_icbi_val
  port [:lsq, :lq_iu_icbi_addr] => :lq_iu_icbi_addr
  port :iu_lq_icbi_complete => [:lsq, :iu_lq_icbi_complete]
  port [:lsq, :lq_iu_ici_val] => :lq_iu_ici_val
  port :mm_lq_lsu_req => [:lsq, :mm_lq_lsu_req]
  port :mm_lq_lsu_ttype => [:lsq, :mm_lq_lsu_ttype]
  port :mm_lq_lsu_wimge => [:lsq, :mm_lq_lsu_wimge]
  port :mm_lq_lsu_u => [:lsq, :mm_lq_lsu_u]
  port :mm_lq_lsu_addr => [:lsq, :mm_lq_lsu_addr]
  port :mm_lq_lsu_lpid => [:lsq, :mm_lq_lsu_lpid]
  port :mm_lq_lsu_gs => [:lsq, :mm_lq_lsu_gs]
  port :mm_lq_lsu_ind => [:lsq, :mm_lq_lsu_ind]
  port :mm_lq_lsu_lbit => [:lsq, :mm_lq_lsu_lbit]
  port :mm_lq_lsu_lpidr => [:lsq, :mm_lq_lsu_lpidr]
  port [:lsq, :lq_mm_lsu_token] => :lq_mm_lsu_token
  port [:lsq, :lq_mm_lmq_stq_empty] => :lq_mm_lmq_stq_empty
  port [:lsq, :lq_xu_quiesce] => :lq_xu_quiesce
  port [:lsq, :lq_pc_ldq_quiesce] => :lq_pc_ldq_quiesce
  port [:lsq, :lq_pc_stq_quiesce] => :lq_pc_stq_quiesce
  port [:lsq, :lq_pc_pfetch_quiesce] => :lq_pc_pfetch_quiesce
  port :iu_lq_cp_flush => [:lsq, :iu_lq_cp_flush]
  port :iu_lq_recirc_val => [:lsq, :iu_lq_recirc_val]
  port :iu_lq_cp_next_itag => [:lsq, :iu_lq_cp_next_itag]
  port :iu_lq_i0_completed => [:lsq, :iu_lq_i0_completed]
  port :iu_lq_i0_completed_itag => [:lsq, :iu_lq_i0_completed_itag]
  port :iu_lq_i1_completed => [:lsq, :iu_lq_i1_completed]
  port :iu_lq_i1_completed_itag => [:lsq, :iu_lq_i1_completed_itag]
  port :xu_lq_xer_cp_rd => [:lsq, :xu_lq_xer_cp_rd]
  port :an_ac_sync_ack => [:lsq, :an_ac_sync_ack]
  port :an_ac_stcx_complete => [:lsq, :an_ac_stcx_complete]
  port :an_ac_stcx_pass => [:lsq, :an_ac_stcx_pass]
  port :an_ac_icbi_ack => [:lsq, :an_ac_icbi_ack]
  port :an_ac_icbi_ack_thread => [:lsq, :an_ac_icbi_ack_thread]
  port :an_ac_coreid => [:lsq, :an_ac_coreid]
  port :an_ac_req_ld_pop => [:lsq, :an_ac_req_ld_pop]
  port :an_ac_req_st_pop => [:lsq, :an_ac_req_st_pop]
  port :an_ac_req_st_gather => [:lsq, :an_ac_req_st_gather]
  port :an_ac_reld_data_vld => [:lsq, :an_ac_reld_data_vld]
  port :an_ac_reld_core_tag => [:lsq, :an_ac_reld_core_tag]
  port :an_ac_reld_qw => [:lsq, :an_ac_reld_qw]
  port :an_ac_reld_data => [:lsq, :an_ac_reld_data]
  port :an_ac_reld_data_coming => [:lsq, :an_ac_reld_data_coming]
  port :an_ac_reld_ditc => [:lsq, :an_ac_reld_ditc]
  port :an_ac_reld_crit_qw => [:lsq, :an_ac_reld_crit_qw]
  port :an_ac_reld_l1_dump => [:lsq, :an_ac_reld_l1_dump]
  port :an_ac_reld_ecc_err => [:lsq, :an_ac_reld_ecc_err]
  port :an_ac_reld_ecc_err_ue => [:lsq, :an_ac_reld_ecc_err_ue]
  port :an_ac_back_inv => [:lsq, :an_ac_back_inv]
  port :an_ac_back_inv_addr => [:lsq, :an_ac_back_inv_addr]
  port :an_ac_back_inv_target_bit1 => [:lsq, :an_ac_back_inv_target_bit1]
  port :an_ac_back_inv_target_bit3 => [:lsq, :an_ac_back_inv_target_bit3]
  port :an_ac_back_inv_target_bit4 => [:lsq, :an_ac_back_inv_target_bit4]
  port :an_ac_req_spare_ctrl_a1 => [:lsq, :an_ac_req_spare_ctrl_a1]
  port [:lsq, :lq_iu_credit_free] => :lq_iu_credit_free
  port [:lsq, :sq_iu_credit_free] => :sq_iu_credit_free
  port [:lsq, :lsq_ctl_rv_hold_all] => :lsq_ctl_rv_hold_all
  port [:lsq, :lsq_ctl_rv_set_hold] => :lsq_ctl_rv_set_hold
  port [:lsq, :lsq_ctl_rv_clr_hold] => :lsq_ctl_rv_clr_hold
  port [:lsq, :lsq_ctl_stq_release_itag_vld] => :lsq_ctl_stq_release_itag_vld
  port [:lsq, :lsq_ctl_stq_release_itag] => :lsq_ctl_stq_release_itag
  port [:lsq, :lsq_ctl_stq_release_tid] => :lsq_ctl_stq_release_tid
  port [:lsq, :lsq_ctl_stq_cpl_ready] => :lsq_ctl_stq_cpl_ready
  port [:lsq, :lsq_ctl_stq_cpl_ready_itag] => :lsq_ctl_stq_cpl_ready_itag
  port [:lsq, :lsq_ctl_stq_cpl_ready_tid] => :lsq_ctl_stq_cpl_ready_tid
  port [:lsq, :lsq_ctl_stq_n_flush] => :lsq_ctl_stq_n_flush
  port [:lsq, :lsq_ctl_stq_np1_flush] => :lsq_ctl_stq_np1_flush
  port [:lsq, :lsq_ctl_stq_exception_val] => :lsq_ctl_stq_exception_val
  port [:lsq, :lsq_ctl_stq_exception] => :lsq_ctl_stq_exception
  port [:lsq, :lsq_ctl_stq_dacrw] => :lsq_ctl_stq_dacrw
  port :ctl_lsq_stq_cpl_blk => [:lsq, :ctl_lsq_stq_cpl_blk]
  port :ctl_lsq_ex_pipe_full => [:lsq, :ctl_lsq_ex_pipe_full]
  port [:lsq, :lsq_ctl_ex5_ldq_restart] => :lsq_ctl_ex5_ldq_restart
  port [:lsq, :lsq_ctl_ex5_stq_restart] => :lsq_ctl_ex5_stq_restart
  port [:lsq, :lsq_ctl_ex5_stq_restart_miss] => :lsq_ctl_ex5_stq_restart_miss
  port [:lsq, :lsq_ctl_ex5_fwd_val] => :lsq_ctl_ex5_fwd_val
  port [:lsq, :lsq_ctl_ex5_fwd_data] => :lsq_ctl_ex5_fwd_data
  port [:lsq, :lsq_ctl_sync_in_stq] => :lsq_ctl_sync_in_stq
  port [:lsq, :lsq_ctl_sync_done] => :lsq_ctl_sync_done
  port [:lsq, :lq1_iu_execute_vld] => :lq1_iu_execute_vld
  port [:lsq, :lq1_iu_itag] => :lq1_iu_itag
  port [:lsq, :lq1_iu_exception_val] => :lq1_iu_exception_val
  port [:lsq, :lq1_iu_exception] => :lq1_iu_exception
  port [:lsq, :lq1_iu_n_flush] => :lq1_iu_n_flush
  port [:lsq, :lq1_iu_np1_flush] => :lq1_iu_np1_flush
  port [:lsq, :lq1_iu_dacr_type] => :lq1_iu_dacr_type
  port [:lsq, :lq1_iu_dacrw] => :lq1_iu_dacrw
  port [:lsq, :lq1_iu_perf_events] => :lq1_iu_perf_events
  port [:lsq, :lsq_dat_stq1_stg_act] => :lsq_dat_stq1_stg_act
  port [:lsq, :lsq_dat_rel1_data_val] => :lsq_dat_rel1_data_val
  port [:lsq, :lsq_dat_rel1_qw] => :lsq_dat_rel1_qw
  port [:lsq, :lsq_dat_stq1_val] => :lsq_dat_stq1_val
  port [:lsq, :lsq_dat_stq1_mftgpr_val] => :lsq_dat_stq1_mftgpr_val
  port [:lsq, :lsq_dat_stq1_store_val] => :lsq_dat_stq1_store_val
  port [:lsq, :lsq_dat_stq1_byte_en] => :lsq_dat_stq1_byte_en
  port [:lsq, :lsq_dat_stq1_op_size] => :lsq_dat_stq1_op_size
  port [:lsq, :lsq_dat_stq1_addr] => :lsq_dat_stq1_addr
  port [:lsq, :lsq_dat_stq1_le_mode] => :lsq_dat_stq1_le_mode
  port [:lsq, :lsq_dat_stq2_blk_req] => :lsq_dat_stq2_blk_req
  port [:lsq, :lsq_dat_stq2_store_data] => :lsq_dat_stq2_store_data
  port [:lsq, :lsq_ctl_stq1_stg_act] => :lsq_ctl_stq1_stg_act
  port [:lsq, :lsq_ctl_oldest_tid] => :lsq_ctl_oldest_tid
  port [:lsq, :lsq_ctl_oldest_itag] => :lsq_ctl_oldest_itag
  port [:lsq, :lsq_ctl_rel1_clr_val] => :lsq_ctl_rel1_clr_val
  port [:lsq, :lsq_ctl_rel1_set_val] => :lsq_ctl_rel1_set_val
  port [:lsq, :lsq_ctl_rel1_data_val] => :lsq_ctl_rel1_data_val
  port [:lsq, :lsq_ctl_rel1_back_inv] => :lsq_ctl_rel1_back_inv
  port [:lsq, :lsq_ctl_rel1_tag] => :lsq_ctl_rel1_tag
  port [:lsq, :lsq_ctl_rel1_classid] => :lsq_ctl_rel1_classid
  port [:lsq, :lsq_ctl_rel1_lock_set] => :lsq_ctl_rel1_lock_set
  port [:lsq, :lsq_ctl_rel1_watch_set] => :lsq_ctl_rel1_watch_set
  port [:lsq, :lsq_ctl_rel2_blk_req] => :lsq_ctl_rel2_blk_req
  port [:lsq, :lsq_ctl_stq2_blk_req] => :lsq_ctl_stq2_blk_req
  port [:lsq, :lsq_ctl_rel2_upd_val] => :lsq_ctl_rel2_upd_val
  port [:lsq, :lsq_ctl_rel2_data] => :lsq_ctl_rel2_data
  port [:lsq, :lsq_ctl_rel3_l1dump_val] => :lsq_ctl_rel3_l1dump_val
  port [:lsq, :lsq_ctl_rel3_clr_relq] => :lsq_ctl_rel3_clr_relq
  port :ctl_lsq_stq4_perr_reject => [:lsq, :ctl_lsq_stq4_perr_reject]
  port [:lsq, :lsq_ctl_stq1_val] => :lsq_ctl_stq1_val
  port [:lsq, :lsq_ctl_stq1_mftgpr_val] => :lsq_ctl_stq1_mftgpr_val
  port [:lsq, :lsq_ctl_stq1_mfdpf_val] => :lsq_ctl_stq1_mfdpf_val
  port [:lsq, :lsq_ctl_stq1_mfdpa_val] => :lsq_ctl_stq1_mfdpa_val
  port [:lsq, :lsq_ctl_stq1_thrd_id] => :lsq_ctl_stq1_thrd_id
  port [:lsq, :lsq_ctl_rel1_thrd_id] => :lsq_ctl_rel1_thrd_id
  port [:lsq, :lsq_ctl_stq1_store_val] => :lsq_ctl_stq1_store_val
  port [:lsq, :lsq_ctl_stq1_lock_clr] => :lsq_ctl_stq1_lock_clr
  port [:lsq, :lsq_ctl_stq1_watch_clr] => :lsq_ctl_stq1_watch_clr
  port [:lsq, :lsq_ctl_stq1_l_fld] => :lsq_ctl_stq1_l_fld
  port [:lsq, :lsq_ctl_stq1_inval] => :lsq_ctl_stq1_inval
  port [:lsq, :lsq_ctl_stq1_dci_val] => :lsq_ctl_stq1_dci_val
  port [:lsq, :lsq_ctl_stq1_addr] => :lsq_ctl_stq1_addr
  port [:lsq, :lsq_ctl_stq1_ci] => :lsq_ctl_stq1_ci
  port [:lsq, :lsq_ctl_stq1_axu_val] => :lsq_ctl_stq1_axu_val
  port [:lsq, :lsq_ctl_stq1_epid_val] => :lsq_ctl_stq1_epid_val
  port [:lsq, :lsq_ctl_stq4_xucr0_cul] => :lsq_ctl_stq4_xucr0_cul
  port [:lsq, :lsq_ctl_stq5_itag] => :lsq_ctl_stq5_itag
  port [:lsq, :lsq_ctl_stq5_tgpr] => :lsq_ctl_stq5_tgpr
  port [:lsq, :lsq_ctl_rel1_gpr_val] => :lsq_ctl_rel1_gpr_val
  port [:lsq, :lsq_ctl_rel1_ta_gpr] => :lsq_ctl_rel1_ta_gpr
  port [:lsq, :lsq_ctl_rel1_upd_gpr] => :lsq_ctl_rel1_upd_gpr
  port [:lsq, :lsq_ctl_stq1_resv] => :lsq_ctl_stq1_resv
  port [:lsq, :lsq_ctl_ex3_strg_val] => :lsq_ctl_ex3_strg_val
  port [:lsq, :lsq_ctl_ex3_strg_noop] => :lsq_ctl_ex3_strg_noop
  port [:lsq, :lsq_ctl_ex3_illeg_lswx] => :lsq_ctl_ex3_illeg_lswx
  port [:lsq, :lsq_ctl_ex3_ct_val] => :lsq_ctl_ex3_ct_val
  port [:lsq, :lsq_ctl_ex3_be_ct] => :lsq_ctl_ex3_be_ct
  port [:lsq, :lsq_ctl_ex3_le_ct] => :lsq_ctl_ex3_le_ct
  port [:lsq, :odq_pf_report_tid] => :odq_pf_report_tid
  port [:lsq, :odq_pf_report_itag] => :odq_pf_report_itag
  port [:lsq, :odq_pf_resolved] => :odq_pf_resolved
  port [:lsq, :lq_xu_cr_l2_we] => :lq_xu_cr_l2_we
  port [:lsq, :lq_xu_cr_l2_wa] => :lq_xu_cr_l2_wa
  port [:lsq, :lq_xu_cr_l2_wd] => :lq_xu_cr_l2_wd
  port [:lsq, :lq_xu_axu_rel_le] => :lq_xu_axu_rel_le
  port [:lsq, :lsq_ctl_rv0_back_inv] => :lsq_ctl_rv0_back_inv
  port [:lsq, :lsq_ctl_rv1_back_inv_addr] => :lsq_ctl_rv1_back_inv_addr
  port [:lsq, :lq_rv_itag2_vld] => :lq_rv_itag2_vld
  port [:lsq, :lq_rv_itag2] => :lq_rv_itag2
  port [:lsq, :lq_xu_dbell_val] => :lq_xu_dbell_val
  port [:lsq, :lq_xu_dbell_type] => :lq_xu_dbell_type
  port [:lsq, :lq_xu_dbell_brdcast] => :lq_xu_dbell_brdcast
  port [:lsq, :lq_xu_dbell_lpid_match] => :lq_xu_dbell_lpid_match
  port [:lsq, :lq_xu_dbell_pirtag] => :lq_xu_dbell_pirtag
  port [:lsq, :ac_an_req_pwr_token] => :ac_an_req_pwr_token
  port [:lsq, :ac_an_req] => :ac_an_req
  port [:lsq, :ac_an_req_ra] => :ac_an_req_ra
  port [:lsq, :ac_an_req_ttype] => :ac_an_req_ttype
  port [:lsq, :ac_an_req_thread] => :ac_an_req_thread
  port [:lsq, :ac_an_req_wimg_w] => :ac_an_req_wimg_w
  port [:lsq, :ac_an_req_wimg_i] => :ac_an_req_wimg_i
  port [:lsq, :ac_an_req_wimg_m] => :ac_an_req_wimg_m
  port [:lsq, :ac_an_req_wimg_g] => :ac_an_req_wimg_g
  port [:lsq, :ac_an_req_endian] => :ac_an_req_endian
  port [:lsq, :ac_an_req_user_defined] => :ac_an_req_user_defined
  port [:lsq, :ac_an_req_spare_ctrl_a0] => :ac_an_req_spare_ctrl_a0
  port [:lsq, :ac_an_req_ld_core_tag] => :ac_an_req_ld_core_tag
  port [:lsq, :ac_an_req_ld_xfr_len] => :ac_an_req_ld_xfr_len
  port [:lsq, :ac_an_st_byte_enbl] => :ac_an_st_byte_enbl
  port [:lsq, :ac_an_st_data] => :ac_an_st_data
  port [:lsq, :ac_an_st_data_pwr_token] => :ac_an_st_data_pwr_token
  port :pc_lq_inj_relq_parity => [:lsq, :pc_lq_inj_relq_parity]
  port [:lsq, :lq_pc_err_relq_parity] => :lq_pc_err_relq_parity
  port [:lsq, :lq_pc_err_invld_reld] => :lq_pc_err_invld_reld
  port [:lsq, :lq_pc_err_l2intrf_ecc] => :lq_pc_err_l2intrf_ecc
  port [:lsq, :lq_pc_err_l2intrf_ue] => :lq_pc_err_l2intrf_ue
  port [:lsq, :lq_pc_err_l2credit_overrun] => :lq_pc_err_l2credit_overrun
  port :vdd => [:lsq, :vcs]
  port :vdd => [:lsq, :vdd]
  port :gnd => [:lsq, :gnd]
  port :clk => [:lsq, :clk]
  port :rst => [:lsq, :rst]
  port :sg_2 => [:lsq, :sg_2]
  port :fce_2 => [:lsq, :fce_2]
  port :func_sl_thold_2 => [:lsq, :func_sl_thold_2]
  port :func_nsl_thold_2 => [:lsq, :func_nsl_thold_2]
  port :func_slp_sl_thold_2 => [:lsq, :func_slp_sl_thold_2]
  port :pc_lq_ccflush_dc => [:lsq, :pc_lq_ccflush_dc]
  port :clkoff_dc_b => [:lsq, :clkoff_dc_b]
  port :d_mode_dc => [:lsq, :d_mode_dc]
  port :lsq_delay_lclkr_dc => [:lsq, :delay_lclkr_dc]
  port :lsq_mpw1_dc_b => [:lsq, :mpw1_dc_b]
  port :mpw2_dc_b => [:lsq, :mpw2_dc_b]
  port :g8t_clkoff_dc_b => [:lsq, :g8t_clkoff_dc_b]
  port :g8t_d_mode_dc => [:lsq, :g8t_d_mode_dc]
  port :g8t_delay_lclkr_dc => [:lsq, :g8t_delay_lclkr_dc]
  port :g8t_mpw1_dc_b => [:lsq, :g8t_mpw1_dc_b]
  port :g8t_mpw2_dc_b => [:lsq, :g8t_mpw2_dc_b]
  port :abst_sl_thold_2 => [:lsq, :abst_sl_thold_2]
  port :time_sl_thold_2 => [:lsq, :time_sl_thold_2]
  port :ary_nsl_thold_2 => [:lsq, :ary_nsl_thold_2]
  port :repr_sl_thold_2 => [:lsq, :repr_sl_thold_2]
  port :bolt_sl_thold_2 => [:lsq, :bolt_sl_thold_2]
  port :bo_enable_2 => [:lsq, :bo_enable_2]
  port :an_ac_scan_dis_dc_b => [:lsq, :an_ac_scan_dis_dc_b]
  port :an_ac_scan_diag_dc => [:lsq, :an_ac_scan_diag_dc]
  port :an_ac_lbist_ary_wrt_thru_dc => [:lsq, :an_ac_lbist_ary_wrt_thru_dc]
  port :pc_lq_abist_ena_dc => [:lsq, :pc_lq_abist_ena_dc]
  port :pc_lq_abist_raw_dc_b => [:lsq, :pc_lq_abist_raw_dc_b]
  port :pc_lq_bo_unload => [:lsq, :pc_lq_bo_unload]
  port :pc_lq_bo_repair => [:lsq, :pc_lq_bo_repair]
  port :pc_lq_bo_reset => [:lsq, :pc_lq_bo_reset]
  port :pc_lq_bo_shdata => [:lsq, :pc_lq_bo_shdata]
  port :lsq_pc_lq_bo_select => [:lsq, :pc_lq_bo_select]
  port [:lsq, :lq_pc_bo_fail] => :lsq_lq_pc_bo_fail
  port [:lsq, :lq_pc_bo_diagout] => :lsq_lq_pc_bo_diagout
  port :pc_lq_abist_wl64_comp_ena => [:lsq, :pc_lq_abist_wl64_comp_ena]
  port :pc_lq_abist_g8t_wenb => [:lsq, :pc_lq_abist_g8t_wenb]
  port :pc_lq_abist_g8t1p_renb_0 => [:lsq, :pc_lq_abist_g8t1p_renb_0]
  port :pc_lq_abist_g8t_dcomp => [:lsq, :pc_lq_abist_g8t_dcomp]
  port :pc_lq_abist_g8t_bw_1 => [:lsq, :pc_lq_abist_g8t_bw_1]
  port :pc_lq_abist_g8t_bw_0 => [:lsq, :pc_lq_abist_g8t_bw_0]
  port :pc_lq_abist_di_0 => [:lsq, :pc_lq_abist_di_0]
  port :lsq_pc_lq_abist_waddr_0 => [:lsq, :pc_lq_abist_waddr_0]
  port :lsq_pc_lq_abist_raddr_0 => [:lsq, :pc_lq_abist_raddr_0]
  port :lsq_abst_scan_in => [:lsq, :abst_scan_in]
  port :dat_time_scan_out => [:lsq, :time_scan_in]
  port :dat_repr_scan_out => [:lsq, :repr_scan_in]
  port :lsq_func_scan_in => [:lsq, :func_scan_in]
  port [:lsq, :abst_scan_out] => :lsq_abst_scan_out
  port [:lsq, :time_scan_out] => :time_scan_out
  port [:lsq, :repr_scan_out] => :repr_scan_out
  port [:lsq, :func_scan_out] => :lsq_func_scan_out_2

  instance :lq_perv, LqPerv
  port :vdd => [:lq_perv, :vdd]
  port :gnd => [:lq_perv, :gnd]
  port :clk => [:lq_perv, :clk]
  port :rst => [:lq_perv, :rst]
  port :pc_lq_trace_bus_enable => [:lq_perv, :pc_lq_trace_bus_enable]
  port :pc_lq_debug_mux1_ctrls => [:lq_perv, :pc_lq_debug_mux1_ctrls]
  port :pc_lq_debug_mux2_ctrls => [:lq_perv, :pc_lq_debug_mux2_ctrls]
  port :pc_lq_instr_trace_mode => [:lq_perv, :pc_lq_instr_trace_mode]
  port :pc_lq_instr_trace_tid => [:lq_perv, :pc_lq_instr_trace_tid]
  port :debug_bus_in => [:lq_perv, :debug_bus_in]
  port :coretrace_ctrls_in => [:lq_perv, :coretrace_ctrls_in]
  port :lq_debug_bus0 => [:lq_perv, :lq_debug_bus0]
  port [:lq_perv, :debug_bus_out] => :debug_bus_out
  port [:lq_perv, :coretrace_ctrls_out] => :coretrace_ctrls_out
  port :pc_lq_event_bus_enable => [:lq_perv, :pc_lq_event_bus_enable]
  port :pc_lq_event_count_mode => [:lq_perv, :pc_lq_event_count_mode]
  port :ctl_perv_spr_lesr1 => [:lq_perv, :ctl_perv_spr_lesr1]
  port :ctl_perv_spr_lesr2 => [:lq_perv, :ctl_perv_spr_lesr2]
  port :ctl_perv_ex6_perf_events => [:lq_perv, :ctl_perv_ex6_perf_events]
  port :ctl_perv_stq4_perf_events => [:lq_perv, :ctl_perv_stq4_perf_events]
  port :ctl_perv_dir_perf_events => [:lq_perv, :ctl_perv_dir_perf_events]
  port :lsq_perv_ex7_events => [:lq_perv, :lsq_perv_ex7_events]
  port :lsq_perv_ldq_events => [:lq_perv, :lsq_perv_ldq_events]
  port :lsq_perv_stq_events => [:lq_perv, :lsq_perv_stq_events]
  port :lsq_perv_odq_events => [:lq_perv, :lsq_perv_odq_events]
  port :xu_lq_spr_msr_pr => [:lq_perv, :xu_lq_spr_msr_pr]
  port :xu_lq_spr_msr_gs => [:lq_perv, :xu_lq_spr_msr_gs]
  port :event_bus_in => [:lq_perv, :event_bus_in]
  port [:lq_perv, :event_bus_out] => :event_bus_out
  port :pc_lq_sg_3 => [:lq_perv, :pc_lq_sg_3]
  port :pc_lq_func_sl_thold_3 => [:lq_perv, :pc_lq_func_sl_thold_3]
  port :pc_lq_func_slp_sl_thold_3 => [:lq_perv, :pc_lq_func_slp_sl_thold_3]
  port :pc_lq_func_nsl_thold_3 => [:lq_perv, :pc_lq_func_nsl_thold_3]
  port :pc_lq_func_slp_nsl_thold_3 => [:lq_perv, :pc_lq_func_slp_nsl_thold_3]
  port :pc_lq_gptr_sl_thold_3 => [:lq_perv, :pc_lq_gptr_sl_thold_3]
  port :pc_lq_abst_sl_thold_3 => [:lq_perv, :pc_lq_abst_sl_thold_3]
  port :pc_lq_abst_slp_sl_thold_3 => [:lq_perv, :pc_lq_abst_slp_sl_thold_3]
  port :pc_lq_time_sl_thold_3 => [:lq_perv, :pc_lq_time_sl_thold_3]
  port :pc_lq_repr_sl_thold_3 => [:lq_perv, :pc_lq_repr_sl_thold_3]
  port :pc_lq_bolt_sl_thold_3 => [:lq_perv, :pc_lq_bolt_sl_thold_3]
  port :pc_lq_cfg_slp_sl_thold_3 => [:lq_perv, :pc_lq_cfg_slp_sl_thold_3]
  port :pc_lq_regf_slp_sl_thold_3 => [:lq_perv, :pc_lq_regf_slp_sl_thold_3]
  port :pc_lq_cfg_sl_thold_3 => [:lq_perv, :pc_lq_cfg_sl_thold_3]
  port :pc_lq_ary_nsl_thold_3 => [:lq_perv, :pc_lq_ary_nsl_thold_3]
  port :pc_lq_ary_slp_nsl_thold_3 => [:lq_perv, :pc_lq_ary_slp_nsl_thold_3]
  port :pc_lq_fce_3 => [:lq_perv, :pc_lq_fce_3]
  port :pc_lq_ccflush_dc => [:lq_perv, :pc_lq_ccflush_dc]
  port :pc_lq_bo_enable_3 => [:lq_perv, :pc_lq_bo_enable_3]
  port :an_ac_scan_diag_dc => [:lq_perv, :an_ac_scan_diag_dc]
  port [:lq_perv, :bo_enable_2] => :bo_enable_2
  port [:lq_perv, :sg_2] => :sg_2
  port [:lq_perv, :fce_2] => :fce_2
  port [:lq_perv, :func_sl_thold_2] => :func_sl_thold_2
  port [:lq_perv, :func_slp_sl_thold_2] => :func_slp_sl_thold_2
  port [:lq_perv, :func_nsl_thold_2] => :func_nsl_thold_2
  port [:lq_perv, :func_slp_nsl_thold_2] => :func_slp_nsl_thold_2
  port [:lq_perv, :abst_sl_thold_2] => :abst_sl_thold_2
  port [:lq_perv, :abst_slp_sl_thold_2] => :abst_slp_sl_thold_2
  port [:lq_perv, :time_sl_thold_2] => :time_sl_thold_2
  port [:lq_perv, :repr_sl_thold_2] => :repr_sl_thold_2
  port [:lq_perv, :bolt_sl_thold_2] => :bolt_sl_thold_2
  port [:lq_perv, :cfg_slp_sl_thold_2] => :cfg_slp_sl_thold_2
  port [:lq_perv, :regf_slp_sl_thold_2] => :regf_slp_sl_thold_2
  port [:lq_perv, :ary_nsl_thold_2] => :ary_nsl_thold_2
  port [:lq_perv, :ary_slp_nsl_thold_2] => :ary_slp_nsl_thold_2
  port [:lq_perv, :cfg_sl_thold_2] => :cfg_sl_thold_2
  port [:lq_perv, :clkoff_dc_b] => :clkoff_dc_b
  port [:lq_perv, :d_mode_dc] => :d_mode_dc
  port [:lq_perv, :delay_lclkr_dc] => :delay_lclkr_dc
  port [:lq_perv, :mpw1_dc_b] => :mpw1_dc_b
  port [:lq_perv, :mpw2_dc_b] => :mpw2_dc_b
  port [:lq_perv, :g6t_clkoff_dc_b] => :g6t_clkoff_dc_b
  port [:lq_perv, :g6t_d_mode_dc] => :g6t_d_mode_dc
  port [:lq_perv, :g6t_delay_lclkr_dc] => :g6t_delay_lclkr_dc
  port [:lq_perv, :g6t_mpw1_dc_b] => :g6t_mpw1_dc_b
  port [:lq_perv, :g6t_mpw2_dc_b] => :g6t_mpw2_dc_b
  port [:lq_perv, :g8t_clkoff_dc_b] => :g8t_clkoff_dc_b
  port [:lq_perv, :g8t_d_mode_dc] => :g8t_d_mode_dc
  port [:lq_perv, :g8t_delay_lclkr_dc] => :g8t_delay_lclkr_dc
  port [:lq_perv, :g8t_mpw1_dc_b] => :g8t_mpw1_dc_b
  port [:lq_perv, :g8t_mpw2_dc_b] => :g8t_mpw2_dc_b
  port [:lq_perv, :cam_clkoff_dc_b] => :cam_clkoff_dc_b
  port [:lq_perv, :cam_d_mode_dc] => :cam_d_mode_dc
  port [:lq_perv, :cam_delay_lclkr_dc] => :cam_delay_lclkr_dc
  port [:lq_perv, :cam_act_dis_dc] => :cam_act_dis_dc
  port [:lq_perv, :cam_mpw1_dc_b] => :cam_mpw1_dc_b
  port [:lq_perv, :cam_mpw2_dc_b] => :cam_mpw2_dc_b
  port :gptr_scan_in => [:lq_perv, :gptr_scan_in]
  port [:lq_perv, :gptr_scan_out] => :gptr_scan_out
  port :perv_func_scan_in => [:lq_perv, :func_scan_in]
  port [:lq_perv, :func_scan_out] => :perv_func_scan_out

  behavior do
    iu_lq_cp_next_itag <= iu_lq_cp_next_itag_t0
    iu_lq_i0_completed_itag <= iu_lq_i0_completed_itag_t0
    iu_lq_i1_completed_itag <= iu_lq_i1_completed_itag_t0
    mm_lq_pid <= mm_lq_pid_t0
    mm_lq_mmucr0 <= mm_lq_mmucr0_t0
    perv_func_scan_in <= lsq_func_scan_out[0]
    lq_debug_bus0 <= lit(0, width: 32)
    ctl_delay_lclkr_dc <= delay_lclkr_dc[4..0]
    ctl_mpw1_dc_b <= mpw1_dc_b[4..0]
    ctl_pc_lq_bo_select <= pc_lq_bo_select[9..6]
    ctl_pc_lq_abist_waddr_0 <= pc_lq_abist_waddr_0[5..0]
    ctl_pc_lq_abist_raddr_0 <= pc_lq_abist_raddr_0[5..0]
    ctl_abst_scan_in <= abst_scan_in[1]
    ctl_func_scan_in <= func_scan_in[24..14]
    dat_delay_lclkr_dc <= delay_lclkr_dc[9]
    dat_mpw1_dc_b <= mpw1_dc_b[9]
    dat_pc_lq_bo_select <= pc_lq_bo_select[13..10]
    dat_abst_scan_in <= abst_scan_in[5..2]
    dat_func_scan_in <= func_scan_in[13..7]
    lsq_delay_lclkr_dc <= delay_lclkr_dc[9]
    lsq_mpw1_dc_b <= mpw1_dc_b[9]
    lsq_pc_lq_bo_select <= pc_lq_bo_select[5..0]
    lsq_pc_lq_abist_waddr_0 <= pc_lq_abist_waddr_0[5..0]
    lsq_pc_lq_abist_raddr_0 <= pc_lq_abist_raddr_0[5..0]
    lsq_abst_scan_in <= abst_scan_in[0]
    lsq_func_scan_in <= func_scan_in[6..0]
    lsq_func_scan_out <= lsq_func_scan_out_2
    func_scan_out_6_0 <= cat(lsq_func_scan_out[6..1], perv_func_scan_out)
    func_scan_out <= cat(ctl_func_scan_out, dat_func_scan_out, func_scan_out_6_0)
    lq_pc_bo_fail <= cat(dat_lq_pc_bo_fail, ctl_lq_pc_bo_fail, lsq_lq_pc_bo_fail)
    lq_pc_bo_diagout <= cat(dat_lq_pc_bo_diagout, ctl_lq_pc_bo_diagout, lsq_lq_pc_bo_diagout)
    abst_scan_out <= cat(dat_abst_scan_out, ctl_abst_scan_out, lsq_abst_scan_out)
    gnd <= lit(0, width: 1)
    vdd <= lit(0, width: 1)
  end
end
