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
# //  Description:  XU LSU Control
# //
# //*****************************************************************************

# dev/verilog/work/lq_ctl.v:37 (fixed configuration)
class LqCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_ctl"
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
  input :xu_lq_spr_xucr0_mddp
  input :xu_lq_spr_xucr0_mdcp
  input :xu_lq_spr_xucr4_mmu_mchk
  input :xu_lq_spr_xucr4_mddmh
  input :xu_lq_spr_msr_cm
  input :xu_lq_spr_msr_ds
  input :xu_lq_spr_msr_fp
  input :xu_lq_spr_msr_spv
  input :xu_lq_spr_msr_gs
  input :xu_lq_spr_msr_pr
  input :xu_lq_spr_msr_de
  input :xu_lq_spr_msr_ucle
  input :xu_lq_spr_msrp_uclep
  input :xu_lq_spr_dbcr0_dac1, width: 2
  input :xu_lq_spr_dbcr0_dac2, width: 2
  input :xu_lq_spr_dbcr0_dac3, width: 2
  input :xu_lq_spr_dbcr0_dac4, width: 2
  input :xu_lq_spr_dbcr0_idm
  input :xu_lq_spr_epcr_duvd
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
  input :iu_lq_cp_next_itag, width: 7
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
  input :rv_lq_rv1_i0_vld
  input :rv_lq_rv1_i0_ucode_preissue
  input :rv_lq_rv1_i0_2ucode
  input :rv_lq_rv1_i0_ucode_cnt, width: 3
  input :rv_lq_rv1_i0_rte_lq
  input :rv_lq_rv1_i0_isLoad
  input :rv_lq_rv1_i0_ifar, width: 12
  input :rv_lq_rv1_i0_itag, width: 7
  input :rv_lq_rv1_i1_vld
  input :rv_lq_rv1_i1_ucode_preissue
  input :rv_lq_rv1_i1_2ucode
  input :rv_lq_rv1_i1_ucode_cnt, width: 3
  input :rv_lq_rv1_i1_rte_lq
  input :rv_lq_rv1_i1_isLoad
  input :rv_lq_rv1_i1_ifar, width: 12
  input :rv_lq_rv1_i1_itag, width: 7
  input :odq_pf_report_tid
  input :odq_pf_report_itag, width: 7
  input :odq_pf_resolved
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
  input :rv_lq_vld
  input :rv_lq_ex0_itag, width: 7
  input :rv_lq_ex0_instr, width: 32
  input :rv_lq_ex0_ucode, width: 2
  input :rv_lq_ex0_ucode_cnt, width: 3
  input :rv_lq_ex0_t1_v
  input :rv_lq_ex0_t1_p, width: 6
  input :rv_lq_ex0_t3_p, width: 6
  input :rv_lq_ex0_s1_v
  input :rv_lq_ex0_s2_v
  output :lq_rv_itag0, width: 7
  output :lq_rv_itag0_vld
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
  output :lq_rv_gpr_rel_wa, width: 6
  output :lq_xu_gpr_rel_wa, width: 9
  output :lq_rv_gpr_rel_wd, width: 72
  output :lq_xu_gpr_rel_wd, width: 72
  output :lq_xu_cr_ex5_we
  output :lq_xu_cr_ex5_wa, width: 5
  input :xu0_lq_ex3_act
  input :xu0_lq_ex3_abort
  input :xu0_lq_ex3_rt, width: 64
  input :xu0_lq_ex4_rt, width: 64
  input :xu0_lq_ex6_act
  input :xu0_lq_ex6_rt, width: 64
  output :lq_xu_ex5_act
  output :lq_xu_ex5_cr, width: 4
  output :lq_xu_ex5_rt, width: 64
  output :lq_xu_ex5_abort
  input :xu1_lq_ex3_act
  input :xu1_lq_ex3_abort
  input :xu1_lq_ex3_rt, width: 64
  output :lq_xu_axu_ex4_addr, width: 5
  output :lq_xu_axu_ex5_we
  output :lq_xu_axu_ex5_le
  input :mm_lq_hold_req
  input :mm_lq_hold_done
  input :mm_lq_pid, width: 14
  input :mm_lq_lsu_lpidr, width: 8
  input :mm_lq_mmucr0, width: 20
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
  output :lq_mm_perf_dtlb
  input :pc_lq_inj_dcachedir_ldp_parity
  input :pc_lq_inj_dcachedir_ldp_multihit
  input :pc_lq_inj_dcachedir_stp_parity
  input :pc_lq_inj_dcachedir_stp_multihit
  input :pc_lq_inj_prefetcher_parity
  input :lsq_ctl_oldest_tid
  input :lsq_ctl_oldest_itag, width: 7
  input :lsq_ctl_stq1_stg_act
  input :lsq_ctl_rv0_back_inv
  input :lsq_ctl_rv1_back_inv_addr, width: 36
  input :lsq_ctl_stq_release_itag_vld
  input :lsq_ctl_stq_release_itag, width: 7
  input :lsq_ctl_stq_release_tid
  input :lsq_ctl_ex5_ldq_restart
  input :lsq_ctl_ex5_stq_restart
  input :lsq_ctl_ex5_stq_restart_miss
  input :lsq_ctl_ex5_fwd_val
  input :lsq_ctl_ex5_fwd_data, width: 64
  input :lsq_ctl_rv_hold_all
  input :lsq_ctl_rv_set_hold
  input :lsq_ctl_rv_clr_hold
  input :lsq_ctl_stq1_val
  input :lsq_ctl_stq1_mftgpr_val
  input :lsq_ctl_stq1_mfdpf_val
  input :lsq_ctl_stq1_mfdpa_val
  input :lsq_ctl_stq1_thrd_id
  input :lsq_ctl_rel1_thrd_id
  input :lsq_ctl_stq1_resv
  input :lsq_ctl_stq1_ci
  input :lsq_ctl_stq1_axu_val
  input :lsq_ctl_stq1_epid_val
  input :lsq_ctl_stq1_store_val
  input :lsq_ctl_stq1_lock_clr
  input :lsq_ctl_stq1_watch_clr
  input :lsq_ctl_stq1_l_fld, width: 2
  input :lsq_ctl_stq1_inval
  input :lsq_ctl_stq1_dci_val
  input :lsq_ctl_stq1_addr, width: 36
  input :lsq_ctl_stq4_xucr0_cul
  input :lsq_ctl_rel1_gpr_val
  input :lsq_ctl_rel1_ta_gpr, width: 9
  input :lsq_ctl_rel1_upd_gpr
  input :lsq_ctl_rel1_clr_val
  input :lsq_ctl_rel1_set_val
  input :lsq_ctl_rel1_data_val
  input :lsq_ctl_rel1_back_inv
  input :lsq_ctl_rel1_tag, width: 4
  input :lsq_ctl_rel1_classid, width: 2
  input :lsq_ctl_rel1_lock_set
  input :lsq_ctl_rel1_watch_set
  input :lsq_ctl_rel2_blk_req
  input :lsq_ctl_rel2_data, width: 128
  input :lsq_ctl_stq2_blk_req
  input :lsq_ctl_stq5_itag, width: 7
  input :lsq_ctl_stq5_tgpr, width: 9
  input :lsq_ctl_rel2_upd_val
  input :lsq_ctl_rel3_l1dump_val
  input :lsq_ctl_rel3_clr_relq
  output :ctl_lsq_stq4_perr_reject
  output :ctl_dat_stq5_way_perr_inval, width: 8
  input :lsq_ctl_ex3_strg_val
  input :lsq_ctl_ex3_strg_noop
  input :lsq_ctl_ex3_illeg_lswx
  input :lsq_ctl_ex3_ct_val
  input :lsq_ctl_ex3_be_ct, width: 6
  input :lsq_ctl_ex3_le_ct, width: 6
  input :lsq_ctl_stq_cpl_ready
  input :lsq_ctl_stq_cpl_ready_itag, width: 7
  input :lsq_ctl_stq_cpl_ready_tid
  input :lsq_ctl_stq_n_flush
  input :lsq_ctl_stq_np1_flush
  input :lsq_ctl_stq_exception_val
  input :lsq_ctl_stq_exception, width: 6
  input :lsq_ctl_stq_dacrw, width: 4
  input :lsq_ctl_sync_in_stq
  input :lsq_ctl_sync_done
  output :ctl_lsq_stq_cpl_blk
  output :ctl_lsq_ex_pipe_full
  output :ctl_lsq_ex2_streq_val
  output :ctl_lsq_ex2_itag, width: 7
  output :ctl_lsq_ex2_thrd_id
  output :ctl_lsq_ex3_ldreq_val
  output :ctl_lsq_ex3_wchkall_val
  output :ctl_lsq_ex3_pfetch_val
  output :ctl_lsq_ex3_byte_en, width: 16
  output :ctl_lsq_ex3_p_addr, width: 6
  output :ctl_lsq_ex3_thrd_id
  output :ctl_lsq_ex3_algebraic
  output :ctl_lsq_ex3_opsize, width: 3
  output :ctl_lsq_ex4_ldreq_val
  output :ctl_lsq_ex4_binvreq_val
  output :ctl_lsq_ex4_streq_val
  output :ctl_lsq_ex4_othreq_val
  output :ctl_lsq_ex4_p_addr, width: 36
  output :ctl_lsq_ex4_dReq_val
  output :ctl_lsq_ex4_gath_load
  output :ctl_lsq_ex4_send_l2
  output :ctl_lsq_ex4_has_data
  output :ctl_lsq_ex4_cline_chk
  output :ctl_lsq_ex4_wimge, width: 5
  output :ctl_lsq_ex4_byte_swap
  output :ctl_lsq_ex4_is_sync
  output :ctl_lsq_ex4_all_thrd_chk
  output :ctl_lsq_ex4_is_store
  output :ctl_lsq_ex4_is_resv
  output :ctl_lsq_ex4_is_mfgpr
  output :ctl_lsq_ex4_is_icswxr
  output :ctl_lsq_ex4_is_icbi
  output :ctl_lsq_ex4_watch_clr
  output :ctl_lsq_ex4_watch_clr_all
  output :ctl_lsq_ex4_mtspr_trace
  output :ctl_lsq_ex4_is_inval_op
  output :ctl_lsq_ex4_is_cinval
  output :ctl_lsq_ex5_lock_clr
  output :ctl_lsq_ex5_lock_set
  output :ctl_lsq_ex5_watch_set
  output :ctl_lsq_ex5_tgpr, width: 9
  output :ctl_lsq_ex5_axu_val
  output :ctl_lsq_ex5_is_epid
  output :ctl_lsq_ex5_usr_def, width: 4
  output :ctl_lsq_ex5_drop_rel
  output :ctl_lsq_ex5_flush_req
  output :ctl_lsq_ex5_flush_pfetch
  output :ctl_lsq_ex5_cmmt_events, width: 11
  output :ctl_lsq_ex5_perf_val0
  output :ctl_lsq_ex5_perf_sel0, width: 4
  output :ctl_lsq_ex5_perf_val1
  output :ctl_lsq_ex5_perf_sel1, width: 4
  output :ctl_lsq_ex5_perf_val2
  output :ctl_lsq_ex5_perf_sel2, width: 4
  output :ctl_lsq_ex5_perf_val3
  output :ctl_lsq_ex5_perf_sel3, width: 4
  output :ctl_lsq_ex5_not_touch
  output :ctl_lsq_ex5_class_id, width: 2
  output :ctl_lsq_ex5_dvc, width: 2
  output :ctl_lsq_ex5_dacrw, width: 4
  output :ctl_lsq_ex5_ttype, width: 6
  output :ctl_lsq_ex5_l_fld, width: 2
  output :ctl_lsq_ex5_load_hit
  input :lsq_ctl_ex6_ldq_events, width: 4
  input :lsq_ctl_ex6_stq_events, width: 2
  output :ctl_lsq_ex6_ldh_dacrw, width: 4
  output :ctl_lsq_stq3_icswx_data, width: 27
  output :ctl_lsq_dbg_int_en
  output :ctl_lsq_ldp_idle
  output :ctl_lsq_rv1_dir_rd_val
  output :ctl_lsq_spr_lsucr0_ford
  output :ctl_lsq_spr_lsucr0_b2b
  output :ctl_lsq_spr_lsucr0_lge
  output :ctl_lsq_spr_lsucr0_lca, width: 3
  output :ctl_lsq_spr_lsucr0_sca, width: 3
  output :ctl_lsq_spr_lsucr0_dfwd
  output :ctl_lsq_ex4_xu1_data, width: 64
  output :ctl_lsq_pf_empty
  output :dir_arr_wr_enable, width: 4
  output :dir_arr_wr_way, width: 8
  output :dir_arr_wr_addr, width: 6
  output :dir_arr_wr_data, width: 34
  input :dir_arr_rd_data1, width: 272
  output :ctl_dat_ex1_data_act
  output :ctl_dat_ex2_eff_addr, width: 8
  output :ctl_dat_ex3_opsize, width: 5
  output :ctl_dat_ex3_le_mode
  output :ctl_dat_ex3_le_ld_rotsel, width: 4
  output :ctl_dat_ex3_be_ld_rotsel, width: 4
  output :ctl_dat_ex3_algebraic
  output :ctl_dat_ex3_le_alg_rotsel, width: 4
  output :ctl_dat_ex4_way_hit, width: 8
  input :dat_ctl_dcarr_perr_way, width: 8
  input :dat_ctl_ex5_load_data, width: 64
  input :dat_ctl_stq6_axu_data, width: 64
  output :stq4_dcarr_wren
  output :stq4_dcarr_way_en, width: 8
  output :ctl_spr_dvc1_dbg, width: 64
  output :ctl_spr_dvc2_dbg, width: 64
  output :ctl_perv_spr_lesr1, width: 24
  output :ctl_perv_spr_lesr2, width: 24
  output :ctl_spr_dbcr2_dvc1be, width: 8
  output :ctl_spr_dbcr2_dvc2be, width: 8
  output :ctl_spr_dbcr2_dvc1m, width: 2
  output :ctl_spr_dbcr2_dvc2m, width: 2
  output :ctl_perv_ex6_perf_events, width: 19
  output :ctl_perv_stq4_perf_events, width: 7
  output :ctl_perv_dir_perf_events, width: 5
  output :lq_pc_err_derat_parity
  output :lq_pc_err_dir_ldp_parity
  output :lq_pc_err_dir_stp_parity
  output :lq_pc_err_dcache_parity
  output :lq_pc_err_derat_multihit
  output :lq_pc_err_dir_ldp_multihit
  output :lq_pc_err_dir_stp_multihit
  output :lq_pc_err_prefetcher_parity
  input :vcs
  input :vdd
  input :gnd
  input :clk
  input :rst
  input :sg_2
  input :fce_2
  input :func_sl_thold_2
  input :func_nsl_thold_2
  input :func_slp_sl_thold_2
  input :func_slp_nsl_thold_2
  input :pc_lq_init_reset
  input :pc_lq_ccflush_dc
  input :clkoff_dc_b
  input :d_mode_dc
  input :delay_lclkr_dc, width: 5
  input :mpw1_dc_b, width: 5
  input :mpw2_dc_b
  input :g8t_clkoff_dc_b
  input :g8t_d_mode_dc
  input :g8t_delay_lclkr_dc, width: 5
  input :g8t_mpw1_dc_b, width: 5
  input :g8t_mpw2_dc_b
  input :cfg_slp_sl_thold_2
  input :cfg_sl_thold_2
  input :regf_slp_sl_thold_2
  input :abst_sl_thold_2
  input :abst_slp_sl_thold_2
  input :time_sl_thold_2
  input :ary_nsl_thold_2
  input :ary_slp_nsl_thold_2
  input :repr_sl_thold_2
  input :bolt_sl_thold_2
  input :bo_enable_2
  input :an_ac_scan_dis_dc_b
  input :an_ac_scan_diag_dc
  input :an_ac_lbist_en_dc
  input :an_ac_atpg_en_dc
  input :an_ac_grffence_en_dc
  input :an_ac_lbist_ary_wrt_thru_dc
  input :pc_lq_abist_ena_dc
  input :pc_lq_abist_raw_dc_b
  input :pc_lq_bo_unload
  input :pc_lq_bo_repair
  input :pc_lq_bo_reset
  input :pc_lq_bo_shdata
  input :pc_lq_bo_select, width: 4
  output :lq_pc_bo_fail, width: 4
  output :lq_pc_bo_diagout, width: 4
  input :pc_lq_ram_active
  output :lq_pc_ram_data_val
  output :lq_pc_ram_data, width: 64
  input :pc_lq_abist_wl64_comp_ena
  input :pc_lq_abist_g8t_wenb
  input :pc_lq_abist_g8t1p_renb_0
  input :pc_lq_abist_g8t_dcomp, width: 4
  input :pc_lq_abist_g8t_bw_1
  input :pc_lq_abist_g8t_bw_0
  input :pc_lq_abist_di_0, width: 4
  input :pc_lq_abist_waddr_0, width: 6
  input :pc_lq_abist_raddr_0, width: 6
  input :cam_clkoff_dc_b
  input :cam_d_mode_dc
  input :cam_act_dis_dc
  input :cam_delay_lclkr_dc, width: 5
  input :cam_mpw1_dc_b, width: 5
  input :cam_mpw2_dc_b
  input :abst_scan_in
  input :time_scan_in
  input :repr_scan_in
  input :func_scan_in, width: 11
  input :regf_scan_in, width: 7
  input :ccfg_scan_in
  output :abst_scan_out
  output :time_scan_out
  output :repr_scan_out
  output :func_scan_out, width: 11
  output :regf_scan_out, width: 7
  output :ccfg_scan_out

  wire :dcc_dec_hold_all
  wire :dec_byp_ex1_s1_vld
  wire :dec_byp_ex1_s2_vld
  wire :dec_byp_ex1_use_imm
  wire :dec_byp_ex1_imm, width: 64
  wire :dec_byp_ex1_rs1_zero
  wire :byp_ex2_req_aborted
  wire :dcc_dec_arr_rd_rv1_val
  wire :dcc_dec_arr_rd_congr_cl, width: 6
  wire :dcc_dec_stq3_mftgpr_val
  wire :dcc_dec_stq5_mftgpr_val
  wire :derat_dec_rv1_snoop_addr, width: 52
  wire :derat_dec_hole_all
  wire :dcc_byp_ram_sel
  wire :dcc_dec_ex5_wren
  wire :dec_dcc_ex1_cmd_act
  wire :dec_derat_ex1_derat_act
  wire :dec_dir_ex2_dir_rd_act
  wire :dec_derat_ex1_pfetch_val
  wire :dec_spr_ex1_valid
  wire :dec_dcc_ex1_ucode_val
  wire :dec_dcc_ex1_ucode_cnt, width: 3
  wire :dec_dcc_ex1_ucode_op
  wire :dec_dcc_ex1_sfx_val
  wire :dec_dcc_ex1_axu_op_val
  wire :dec_dcc_ex1_axu_falign
  wire :dec_dcc_ex1_axu_fexcpt
  wire :dec_dcc_ex1_axu_instr_type, width: 3
  wire :dec_dcc_ex1_cache_acc
  wire :dec_dcc_ex1_thrd_id
  wire :dec_dcc_ex1_instr, width: 32
  wire :dec_dcc_ex1_optype1
  wire :dec_dcc_ex1_optype2
  wire :dec_dcc_ex1_optype4
  wire :dec_dcc_ex1_optype8
  wire :dec_dcc_ex1_optype16
  wire :dec_dcc_ex1_optype32
  wire :dec_dcc_ex1_target_gpr, width: 9
  wire :dec_dcc_ex1_mtspr_trace
  wire :dec_dcc_ex1_load_instr
  wire :dec_dcc_ex1_store_instr
  wire :dec_dcc_ex1_dcbf_instr
  wire :dec_dcc_ex1_sync_instr
  wire :dec_dcc_ex1_l_fld, width: 2
  wire :dec_dcc_ex1_dcbi_instr
  wire :dec_dcc_ex1_dcbz_instr
  wire :dec_dcc_ex1_dcbt_instr
  wire :dec_dcc_ex1_pfetch_val
  wire :dec_dcc_ex1_dcbtst_instr
  wire :dec_dcc_ex1_th_fld, width: 5
  wire :dec_dcc_ex1_dcbtls_instr
  wire :dec_dcc_ex1_dcbtstls_instr
  wire :dec_dcc_ex1_dcblc_instr
  wire :dec_dcc_ex1_dcbst_instr
  wire :dec_dcc_ex1_icbi_instr
  wire :dec_dcc_ex1_icblc_instr
  wire :dec_dcc_ex1_icbt_instr
  wire :dec_dcc_ex1_icbtls_instr
  wire :dec_dcc_ex1_icswx_instr
  wire :dec_dcc_ex1_icswxdot_instr
  wire :dec_dcc_ex1_icswx_epid
  wire :dec_dcc_ex1_tlbsync_instr
  wire :dec_dcc_ex1_ldawx_instr
  wire :dec_dcc_ex1_wclr_instr
  wire :dec_dcc_ex1_wchk_instr
  wire :dec_dcc_ex1_resv_instr
  wire :dec_dcc_ex1_mutex_hint
  wire :dec_dcc_ex1_mbar_instr
  wire :dec_dcc_ex1_makeitso_instr
  wire :dec_dcc_ex1_is_msgsnd
  wire :dec_derat_ex1_is_load
  wire :dec_derat_ex1_is_store
  wire :dec_derat_ex0_val
  wire :dec_derat_ex0_is_extload
  wire :dec_derat_ex0_is_extstore
  wire :dec_derat_ex1_ra_eq_ea
  wire :dec_derat_ex1_is_touch
  wire :dec_dcc_ex1_dci_instr
  wire :dec_dcc_ex1_ici_instr
  wire :dec_dcc_ex1_mword_instr
  wire :dec_dcc_ex1_algebraic
  wire :dec_derat_ex1_byte_rev
  wire :dec_dcc_ex1_strg_index
  wire :dec_dcc_ex1_src_gpr
  wire :dec_dcc_ex1_src_axu
  wire :dec_dcc_ex1_src_dp
  wire :dec_dcc_ex1_targ_gpr
  wire :dec_dcc_ex1_targ_axu
  wire :dec_dcc_ex1_targ_dp
  wire :dec_dcc_ex1_upd_form
  wire :dec_dcc_ex1_itag, width: 7
  wire :dec_dcc_ex2_rotsel_ovrd, width: 5
  wire :dec_dcc_ex3_mtdp_val
  wire :dec_dcc_ex3_mfdp_val
  wire :dec_dcc_ex3_ipc_ba, width: 5
  wire :dec_dcc_ex3_ipc_sz, width: 2
  wire :dec_dcc_ex5_req_abort_rpt
  wire :dec_dcc_ex5_axu_abort_rpt
  wire :dec_ex2_is_any_load_dac
  wire :dec_ex2_is_any_store_dac
  wire :dec_dcc_ex1_cr_fld, width: 5
  wire :dec_dcc_ex1_expt_det
  wire :dec_dcc_ex1_priv_prog
  wire :dec_dcc_ex1_hypv_prog
  wire :dec_dcc_ex1_illeg_prog
  wire :dec_dcc_ex1_dlock_excp
  wire :dec_dcc_ex1_ilock_excp
  wire :dec_dcc_ex1_ehpriv_excp
  wire :dir_dcc_ex2_eff_addr, width: 64
  wire :dir_dcc_ex4_way_tag_a, width: 30
  wire :dir_dcc_ex4_way_tag_b, width: 30
  wire :dir_dcc_ex4_way_tag_c, width: 30
  wire :dir_dcc_ex4_way_tag_d, width: 30
  wire :dir_dcc_ex4_way_tag_e, width: 30
  wire :dir_dcc_ex4_way_tag_f, width: 30
  wire :dir_dcc_ex4_way_tag_g, width: 30
  wire :dir_dcc_ex4_way_tag_h, width: 30
  wire :dir_dcc_ex4_way_par_a, width: 4
  wire :dir_dcc_ex4_way_par_b, width: 4
  wire :dir_dcc_ex4_way_par_c, width: 4
  wire :dir_dcc_ex4_way_par_d, width: 4
  wire :dir_dcc_ex4_way_par_e, width: 4
  wire :dir_dcc_ex4_way_par_f, width: 4
  wire :dir_dcc_ex4_way_par_g, width: 4
  wire :dir_dcc_ex4_way_par_h, width: 4
  wire :dir_dcc_ex5_way_a_dir, width: 3
  wire :dir_dcc_ex5_way_b_dir, width: 3
  wire :dir_dcc_ex5_way_c_dir, width: 3
  wire :dir_dcc_ex5_way_d_dir, width: 3
  wire :dir_dcc_ex5_way_e_dir, width: 3
  wire :dir_dcc_ex5_way_f_dir, width: 3
  wire :dir_dcc_ex5_way_g_dir, width: 3
  wire :dir_dcc_ex5_way_h_dir, width: 3
  wire :dir_dcc_ex5_dir_lru, width: 7
  wire :derat_dcc_ex3_wimge_e
  wire :derat_dcc_ex3_itagHit
  wire :derat_dcc_ex4_wimge, width: 5
  wire :derat_dcc_ex4_usr_bits, width: 4
  wire :derat_dcc_ex4_wlc, width: 2
  wire :derat_dcc_ex4_p_addr, width: 30
  wire :derat_dcc_ex4_noop_touch
  wire :derat_dcc_ex4_miss
  wire :derat_dcc_ex4_tlb_err
  wire :derat_dcc_ex4_dsi
  wire :derat_dcc_ex4_vf
  wire :derat_dcc_ex4_multihit_err_det
  wire :derat_dcc_ex4_multihit_err_flush
  wire :derat_dcc_ex4_par_err_det
  wire :derat_dcc_ex4_par_err_flush
  wire :derat_dcc_ex4_tlb_inelig
  wire :derat_dcc_ex4_pt_fault
  wire :derat_dcc_ex4_lrat_miss
  wire :derat_dcc_ex4_tlb_multihit
  wire :derat_dcc_ex4_tlb_par_err
  wire :derat_dcc_ex4_lru_par_err
  wire :derat_dcc_ex4_restart
  wire :derat_dcc_ex4_setHold
  wire :derat_dcc_clr_hold
  wire :derat_dcc_emq_idle
  wire :derat_fir_par_err
  wire :derat_fir_multihit
  wire :dir_dcc_ex4_hit
  wire :dir_dcc_ex4_miss
  wire :dir_dcc_ex4_set_rel_coll
  wire :dir_dcc_ex4_byp_restart
  wire :dir_dcc_ex5_dir_perr_det
  wire :dir_dcc_ex5_dc_perr_det
  wire :dir_dcc_ex5_dir_perr_flush
  wire :dir_dcc_ex5_dc_perr_flush
  wire :dir_dcc_ex5_multihit_det
  wire :dir_dcc_ex5_multihit_flush
  wire :dir_dcc_stq4_dir_perr_det
  wire :dir_dcc_stq4_multihit_det
  wire :dir_dcc_ex5_stp_flush
  wire :fgen_ex1_stg_flush
  wire :fgen_ex2_stg_flush
  wire :fgen_ex3_stg_flush
  wire :fgen_ex4_cp_flush
  wire :fgen_ex4_stg_flush
  wire :fgen_ex5_stg_flush
  wire :dir_dcc_rel3_dcarr_upd
  wire :dir_dec_rel3_dir_wr_val
  wire :dir_dec_rel3_dir_wr_addr, width: 6
  wire :dir_dcc_stq3_hit
  wire :dir_dcc_ex5_cr_rslt
  wire :dcc_dir_ex2_frc_align2
  wire :dcc_dir_ex2_frc_align4
  wire :dcc_dir_ex2_frc_align8
  wire :dcc_dir_ex2_frc_align16
  wire :dcc_dir_ex2_64bit_agen
  wire :dcc_dir_ex2_thrd_id
  wire :dcc_dir_ex3_lru_upd
  wire :dcc_dir_ex3_cache_acc
  wire :dcc_derat_ex3_strg_noop
  wire :dcc_derat_ex5_blk_tlb_req
  wire :dcc_derat_ex6_cplt
  wire :dcc_derat_ex6_cplt_itag, width: 7
  wire :dcc_dir_ex3_pfetch_val
  wire :dcc_dir_ex3_lock_set
  wire :dcc_dir_ex3_th_c
  wire :dcc_dir_ex3_watch_set
  wire :dcc_dir_ex3_larx_val
  wire :dcc_dir_ex3_watch_chk
  wire :dcc_dir_ex3_ddir_acc
  wire :dcc_dir_ex4_load_val
  wire :dcc_spr_ex3_data_val
  wire :dcc_spr_ex3_eff_addr, width: 64
  wire :dcc_byp_rel2_stg_act
  wire :dcc_byp_rel3_stg_act
  wire :dcc_byp_ram_act
  wire :dcc_byp_ex4_moveOp_val
  wire :dcc_byp_stq6_moveOp_val
  wire :dcc_byp_ex4_move_data, width: 64
  wire :dcc_byp_ex5_lq_req_abort
  wire :dcc_byp_ex5_byte_mask, width: 8
  wire :dcc_byp_ex6_thrd_id
  wire :dcc_byp_ex6_dvc1_en
  wire :dcc_byp_ex6_dvc2_en
  wire :dcc_byp_ex6_dacr_cmpr, width: 4
  wire :dcc_dir_ex4_p_addr, width: 30
  wire :dcc_dir_stq6_store_val
  wire :dcc_dir_spr_xucr2_rmt, width: 32
  wire :dcc_dir_ex2_binv_val
  wire :derat_rv1_snoop_val
  wire :spr_derat_epsc_wr
  wire :spr_derat_eplc_wr
  wire :spr_derat_eplc_epr
  wire :spr_derat_eplc_eas
  wire :spr_derat_eplc_egs
  wire :spr_derat_eplc_elpid, width: 8
  wire :spr_derat_eplc_epid, width: 14
  wire :spr_derat_epsc_epr
  wire :spr_derat_epsc_eas
  wire :spr_derat_epsc_egs
  wire :spr_derat_epsc_elpid, width: 8
  wire :spr_derat_epsc_epid, width: 14
  wire :dir_arr_rd_addr0_01, width: 6
  wire :dir_arr_rd_addr0_23, width: 6
  wire :dir_arr_rd_addr0_45, width: 6
  wire :dir_arr_rd_addr0_67, width: 6
  wire :dir_arr_rd_data0, width: 272
  wire :dir_arr_wr_enable_int, width: 4
  wire :dir_arr_wr_way_int, width: 8
  wire :dir_arr_wr_addr_int, width: 6
  wire :dir_arr_wr_data_int, width: 34
  wire :dir_derat_ex2_eff_addr, width: 52
  wire :dec_byp_ex0_stg_act
  wire :dec_byp_ex1_stg_act
  wire :dec_byp_ex5_stg_act
  wire :dec_byp_ex6_stg_act
  wire :dec_byp_ex7_stg_act
  wire :dcc_pf_ex5_eff_addr, width: 60
  wire :dcc_pf_ex5_req_val_4pf
  wire :dcc_pf_ex5_act
  wire :dcc_pf_ex5_loadmiss
  wire :dcc_pf_ex5_itag, width: 7
  wire :pf_dec_req_addr, width: 58
  wire :pf_dec_req_thrd
  wire :dcc_pf_ex5_thrd_id
  wire :pf_dec_req_val
  wire :dec_pf_ack
  wire :ctl_pf_clear_queue
  wire :byp_dir_ex2_rs1, width: 64
  wire :byp_dir_ex2_rs2, width: 64
  wire :derat_xu_debug_group0, width: 88
  wire :derat_xu_debug_group1, width: 88
  wire :derat_xu_debug_group2, width: 88
  wire :derat_xu_debug_group3, width: 88
  wire :spr_dcc_ex4_dvc1_en
  wire :spr_dcc_ex4_dvc2_en
  wire :spr_dcc_ex4_dacrw1_cmpr
  wire :spr_dcc_ex4_dacrw2_cmpr
  wire :spr_dcc_ex4_dacrw3_cmpr
  wire :spr_dcc_ex4_dacrw4_cmpr
  wire :spr_dcc_spr_xudbg0_exec
  wire :spr_dcc_spr_xudbg0_tid
  wire :dcc_spr_spr_xudbg0_done
  wire :spr_dcc_spr_xudbg0_way, width: 3
  wire :spr_dcc_spr_xudbg0_row, width: 6
  wire :dcc_spr_spr_xudbg1_valid
  wire :dcc_spr_spr_xudbg1_watch, width: 4
  wire :dcc_spr_spr_xudbg1_parity, width: 4
  wire :dcc_spr_spr_xudbg1_lru, width: 7
  wire :dcc_spr_spr_xudbg1_lock
  wire :dcc_spr_spr_xudbg2_tag, width: 31
  wire :spr_dcc_spr_xucr2_rmt, width: 32
  wire :spr_dcc_spr_lsucr0_clchk
  wire :spr_dcc_spr_acop_ct, width: 32
  wire :spr_dcc_spr_hacop_ct, width: 32
  wire :spr_pf_spr_dscr_lsd
  wire :spr_pf_spr_dscr_snse
  wire :spr_pf_spr_dscr_sse
  wire :spr_pf_spr_dscr_dpfd, width: 3
  wire :spr_dbcr2_dvc1be, width: 8
  wire :spr_dbcr2_dvc2be, width: 8
  wire :spr_dbcr2_dvc1m, width: 2
  wire :spr_dbcr2_dvc2m, width: 2
  wire :spr_dvc1_dbg, width: 64
  wire :spr_dvc2_dbg, width: 64
  wire :spr_pf_spr_pesr, width: 32
  wire :dcc_dir_ex2_stg_act
  wire :dcc_dir_ex3_stg_act
  wire :dcc_dir_ex4_stg_act
  wire :dcc_dir_ex5_stg_act
  wire :dcc_dir_stq1_stg_act
  wire :dcc_dir_stq2_stg_act
  wire :dcc_dir_stq3_stg_act
  wire :dcc_dir_stq4_stg_act
  wire :dcc_dir_stq5_stg_act
  wire :dcc_dir_binv2_ex2_stg_act
  wire :dcc_dir_binv3_ex3_stg_act
  wire :dcc_dir_binv4_ex4_stg_act
  wire :dcc_dir_binv5_ex5_stg_act
  wire :dcc_dir_binv6_ex6_stg_act
  wire :spr_lesr1, width: 24
  wire :spr_lesr1_muxseleb0, width: 6
  wire :spr_lesr1_muxseleb1, width: 6
  wire :spr_lesr1_muxseleb2, width: 6
  wire :spr_lesr1_muxseleb3, width: 6
  wire :spr_lesr2, width: 24
  wire :spr_lesr2_muxseleb4, width: 6
  wire :spr_lesr2_muxseleb5, width: 6
  wire :spr_lesr2_muxseleb6, width: 6
  wire :spr_lesr2_muxseleb7, width: 6
  wire :spr_dcc_spr_lesr, width: 48
  wire :func_nsl_thold_1
  wire :func_sl_thold_1
  wire :func_slp_sl_thold_1
  wire :func_slp_nsl_thold_1
  wire :regf_slp_sl_thold_1
  wire :sg_1
  wire :fce_1
  wire :func_nsl_thold_0
  wire :func_sl_thold_0
  wire :func_slp_sl_thold_0
  wire :func_slp_nsl_thold_0
  wire :regf_slp_sl_thold_0
  wire :sg_0
  wire :fce_0
  wire :func_nsl_thold_0_b
  wire :func_sl_thold_0_b
  wire :func_slp_sl_thold_0_b
  wire :func_slp_nsl_thold_0_b
  wire :func_nsl_force
  wire :func_sl_force
  wire :func_slp_sl_force
  wire :func_slp_nsl_force
  wire :tiup
  wire :tidn
  wire :abst_scan_in_q
  wire :abst_scan_out_int, width: 4
  wire :abst_scan_out_q, width: 3
  wire :time_scan_in_q, width: 3
  wire :time_scan_out_int, width: 3
  wire :time_scan_out_q
  wire :repr_scan_in_q, width: 2
  wire :repr_scan_out_int, width: 2
  wire :repr_scan_out_q
  wire :func_scan_in_q, width: 11
  wire :func_scan_out_int, width: 11
  wire :func_scan_out_q, width: 11
  wire :dir_func_scan_in, width: 5
  wire :arr_func_scan_out
  wire :regf_scan_in_q, width: 7
  wire :regf_scan_out_int, width: 7
  wire :regf_scan_out_q, width: 7
  wire :spr_derat_cfg_scan
  wire :spr_pf_func_scan
  wire :ccfg_scan_out_int
  wire :abist_siv, width: 25
  wire :abist_sov, width: 25
  wire :abst_sl_thold_1
  wire :abst_slp_sl_thold_1
  wire :time_sl_thold_1
  wire :ary_nsl_thold_1
  wire :ary_slp_nsl_thold_1
  wire :repr_sl_thold_1
  wire :bolt_sl_thold_1
  wire :cfg_sl_thold_1
  wire :abst_sl_thold_0
  wire :abst_slp_sl_thold_0
  wire :time_sl_thold_0
  wire :ary_nsl_thold_0
  wire :ary_slp_nsl_thold_0
  wire :repr_sl_thold_0
  wire :bolt_sl_thold_0
  wire :cfg_sl_thold_0
  wire :abst_sl_thold_0_b
  wire :abst_sl_force
  wire :cfg_sl_thold_0_b
  wire :cfg_sl_force
  wire :pc_lq_abist_wl64_comp_ena_q
  wire :pc_lq_abist_raddr_0_q, width: 6
  wire :pc_lq_abist_g8t_wenb_q
  wire :pc_lq_abist_g8t1p_renb_0_q
  wire :pc_lq_abist_g8t_dcomp_q, width: 4
  wire :pc_lq_abist_g8t_bw_1_q
  wire :pc_lq_abist_g8t_bw_0_q
  wire :pc_lq_abist_di_0_q, width: 4
  wire :pc_lq_abist_waddr_0_q, width: 6
  wire :slat_force
  wire :abst_slat_thold_b
  wire :abst_slat_d2clk
  wire :time_slat_thold_b
  wire :time_slat_d2clk
  wire :repr_slat_thold_b
  wire :repr_slat_d2clk
  wire :func_slat_thold_b
  wire :func_slat_d2clk
  wire :regf_slat_thold_b
  wire :regf_slat_d2clk
  wire :abst_scan_q, width: 4
  wire :abst_scan_q_b, width: 4
  wire :time_scan_q, width: 4
  wire :time_scan_q_b, width: 4
  wire :repr_scan_q, width: 3
  wire :repr_scan_q_b, width: 3
  wire :func_scan_q, width: 22
  wire :func_scan_q_b, width: 22
  wire :regf_scan_q, width: 14
  wire :regf_scan_q_b, width: 14
  wire :byp_dec_ex1_s1_abort
  wire :byp_dec_ex1_s2_abort
  wire :unused
  wire :abst_slat_lclk
  wire :time_slat_lclk
  wire :repr_slat_lclk
  wire :func_slat_lclk
  wire :regf_slat_lclk
  wire :dec_delay_lclkr_dc
  wire :dec_mpw1_dc_b
  wire :dec_scan_in
  wire :dec_scan_out
  wire :byp_delay_lclkr_dc
  wire :byp_mpw1_dc_b
  wire :byp_scan_in
  wire :byp_scan_out
  wire :dcc_delay_lclkr_dc
  wire :dcc_mpw1_dc_b
  wire :dcc_scan_in
  wire :dcc_scan_out
  wire :spr_delay_lclkr_dc
  wire :spr_mpw1_dc_b
  wire :spr_scan_in
  wire :spr_spr_xucr2_rmt3, width: 8
  wire :spr_spr_xucr2_rmt2, width: 8
  wire :spr_spr_xucr2_rmt1, width: 8
  wire :spr_spr_xucr2_rmt0, width: 8
  wire :dir_derat_dir_ex4_wimge_i
  wire :dir_delay_lclkr_dc
  wire :dir_mpw1_dc_b
  wire :dir_scan_out, width: 5
  wire :dc32Kdir64B_arr_mpw1_dc_b
  wire :dc32Kdir64B_arr_delay_lclkr_dc
  wire :dc32Kdir64B_arr_time_scan_in
  wire :dc32Kdir64B_arr_repr_scan_in
  wire :dc32Kdir64B_arr_func_scan_in
  wire :dc32Kdir64B_arr_abst_scan_out
  wire :dc32Kdir64B_arr_time_scan_out
  wire :dc32Kdir64B_arr_repr_scan_out
  wire :dc32Kdir64B_arr_tri_lcb_mpw1_dc_b
  wire :dc32Kdir64B_arr_tri_lcb_delay_lclkr_dc
  wire :derat_ac_func_scan_in, width: 2
  wire :derat_ac_func_scan_out, width: 2
  wire :derat_time_scan_in
  wire :derat_time_scan_out
  wire :derat_dir_derat_ex2_epn_nonarr, width: 52
  wire :pf_pfetch_delay_lclkr_dc
  wire :pf_pfetch_mpw1_dc_b
  wire :pf_pfetch_scan_out
  wire :pf_pfetch_pc_xu_abist_waddr_0_q, width: 5
  wire :pf_pfetch_pc_xu_abist_raddr_0_q, width: 5
  wire :pf_pfetch_abst_scan_in, width: 2
  wire :pf_pfetch_time_scan_in
  wire :pf_pfetch_repr_scan_in
  wire :pf_pfetch_abst_scan_out, width: 2
  wire :pf_pfetch_time_scan_out
  wire :pf_pfetch_repr_scan_out
  wire :pf_pfetch_pc_xu_bo_select, width: 2
  wire :abist_reg_delay_lclkr
  wire :abist_reg_mpw1_b
  wire :abist_reg_din, width: 25
  wire :abist_reg_scout, width: 25
  wire :abist_reg_dout, width: 25
  wire :perv_2to1_reg_din, width: 15
  wire :perv_2to1_reg_q, width: 15
  wire :perv_1to0_reg_din, width: 15
  wire :perv_1to0_reg_q, width: 15
  wire :perv_abst_stg_scan_in, width: 4
  wire :perv_abst_stg_scan_out, width: 4
  wire :perv_time_stg_scan_in, width: 4
  wire :perv_time_stg_scan_out, width: 4
  wire :perv_repr_stg_scan_in, width: 3
  wire :perv_repr_stg_scan_out, width: 3
  wire :perv_func_stg_scan_in, width: 22
  wire :perv_func_stg_scan_out, width: 22
  wire :perv_regf_stg_scan_in, width: 14
  wire :perv_regf_stg_scan_out, width: 14
  wire :abst_scan_out_int_0_0
  wire :abst_scan_out_int_1_1
  wire :abst_scan_out_int_2_2
  wire :abst_scan_out_q_0_0
  wire :abst_scan_out_q_1_1
  wire :abst_scan_out_q_2_2
  wire :time_scan_in_q_0_0
  wire :time_scan_in_q_1_1
  wire :time_scan_in_q_2_2
  wire :repr_scan_in_q_0_0
  wire :repr_scan_in_q_1_1
  wire :func_scan_out_q_0_0
  wire :func_scan_out_q_1_1
  wire :func_scan_out_q_2_2
  wire :func_scan_out_q_3_3
  wire :func_scan_out_q_4_4
  wire :func_scan_out_q_5_5
  wire :func_scan_out_q_6_6
  wire :func_scan_out_q_7_7
  wire :func_scan_out_q_8_8
  wire :func_scan_out_q_9_9
  wire :func_scan_out_q_10_10
  wire :func_scan_in_q_0_0
  wire :func_scan_in_q_1_1
  wire :func_scan_in_q_2_2
  wire :func_scan_in_q_3_3
  wire :func_scan_in_q_4_4
  wire :func_scan_in_q_5_5
  wire :func_scan_in_q_6_6
  wire :func_scan_in_q_7_7
  wire :func_scan_in_q_8_8
  wire :func_scan_in_q_9_9
  wire :func_scan_in_q_10_10

  instance :dec, LqDec
  port :clk => [:dec, :clk]
  port :rst => [:dec, :rst]
  port :vdd => [:dec, :vdd]
  port :gnd => [:dec, :gnd]
  port :d_mode_dc => [:dec, :d_mode_dc]
  port :dec_delay_lclkr_dc => [:dec, :delay_lclkr_dc]
  port :dec_mpw1_dc_b => [:dec, :mpw1_dc_b]
  port :mpw2_dc_b => [:dec, :mpw2_dc_b]
  port :func_sl_force => [:dec, :func_sl_force]
  port :func_sl_thold_0_b => [:dec, :func_sl_thold_0_b]
  port :func_slp_sl_force => [:dec, :func_slp_sl_force]
  port :func_slp_sl_thold_0_b => [:dec, :func_slp_sl_thold_0_b]
  port :sg_0 => [:dec, :sg_0]
  port :dec_scan_in => [:dec, :scan_in]
  port [:dec, :scan_out] => :dec_scan_out
  port :xu_lq_spr_msr_gs => [:dec, :xu_lq_spr_msr_gs]
  port :xu_lq_spr_msr_pr => [:dec, :xu_lq_spr_msr_pr]
  port :xu_lq_spr_msr_ucle => [:dec, :xu_lq_spr_msr_ucle]
  port :xu_lq_spr_msrp_uclep => [:dec, :xu_lq_spr_msrp_uclep]
  port :xu_lq_spr_ccr2_en_pc => [:dec, :xu_lq_spr_ccr2_en_pc]
  port :xu_lq_spr_ccr2_en_ditc => [:dec, :xu_lq_spr_ccr2_en_ditc]
  port :xu_lq_spr_ccr2_en_icswx => [:dec, :xu_lq_spr_ccr2_en_icswx]
  port :iu_lq_cp_flush => [:dec, :iu_lq_cp_flush]
  port :rv_lq_vld => [:dec, :rv_lq_vld]
  port :rv_lq_ex0_itag => [:dec, :rv_lq_ex0_itag]
  port :rv_lq_ex0_instr => [:dec, :rv_lq_ex0_instr]
  port :rv_lq_ex0_ucode => [:dec, :rv_lq_ex0_ucode]
  port :rv_lq_ex0_ucode_cnt => [:dec, :rv_lq_ex0_ucode_cnt]
  port :rv_lq_ex0_t1_v => [:dec, :rv_lq_ex0_t1_v]
  port :rv_lq_ex0_t1_p => [:dec, :rv_lq_ex0_t1_p]
  port :rv_lq_ex0_t3_p => [:dec, :rv_lq_ex0_t3_p]
  port :rv_lq_ex0_s1_v => [:dec, :rv_lq_ex0_s1_v]
  port :rv_lq_ex0_s2_v => [:dec, :rv_lq_ex0_s2_v]
  port :dcc_dec_hold_all => [:dec, :dcc_dec_hold_all]
  port :xu_lq_hold_req => [:dec, :xu_lq_hold_req]
  port :mm_lq_hold_req => [:dec, :mm_lq_hold_req]
  port :mm_lq_hold_done => [:dec, :mm_lq_hold_done]
  port [:dec, :lq_rv_itag0_vld] => :lq_rv_itag0_vld
  port [:dec, :lq_rv_itag0] => :lq_rv_itag0
  port [:dec, :lq_rv_itag0_abort] => :lq_rv_itag0_abort
  port [:dec, :lq_rv_hold_all] => :lq_rv_hold_all
  port [:dec, :lq_rv_gpr_ex6_we] => :lq_rv_gpr_ex6_we
  port [:dec, :lq_xu_gpr_ex5_we] => :lq_xu_gpr_ex5_we
  port [:dec, :lq_xu_ex5_act] => :lq_xu_ex5_act
  port [:dec, :dec_byp_ex1_s1_vld] => :dec_byp_ex1_s1_vld
  port [:dec, :dec_byp_ex1_s2_vld] => :dec_byp_ex1_s2_vld
  port [:dec, :dec_byp_ex1_use_imm] => :dec_byp_ex1_use_imm
  port [:dec, :dec_byp_ex1_imm] => :dec_byp_ex1_imm
  port [:dec, :dec_byp_ex1_rs1_zero] => :dec_byp_ex1_rs1_zero
  port [:dec, :dec_byp_ex0_stg_act] => :dec_byp_ex0_stg_act
  port [:dec, :dec_byp_ex1_stg_act] => :dec_byp_ex1_stg_act
  port [:dec, :dec_byp_ex5_stg_act] => :dec_byp_ex5_stg_act
  port [:dec, :dec_byp_ex6_stg_act] => :dec_byp_ex6_stg_act
  port [:dec, :dec_byp_ex7_stg_act] => :dec_byp_ex7_stg_act
  port :byp_ex2_req_aborted => [:dec, :byp_dec_ex2_req_aborted]
  port :byp_dec_ex1_s1_abort => [:dec, :byp_dec_ex1_s1_abort]
  port :byp_dec_ex1_s2_abort => [:dec, :byp_dec_ex1_s2_abort]
  port :pf_dec_req_addr => [:dec, :pf_dec_req_addr]
  port :pf_dec_req_thrd => [:dec, :pf_dec_req_thrd]
  port :pf_dec_req_val => [:dec, :pf_dec_req_val]
  port [:dec, :dec_pf_ack] => :dec_pf_ack
  port :lsq_ctl_sync_in_stq => [:dec, :lsq_ctl_sync_in_stq]
  port :lsq_ctl_stq_release_itag_vld => [:dec, :lsq_ctl_stq_release_itag_vld]
  port :lsq_ctl_stq_release_itag => [:dec, :lsq_ctl_stq_release_itag]
  port :lsq_ctl_stq_release_tid => [:dec, :lsq_ctl_stq_release_tid]
  port :lsq_ctl_rv0_back_inv => [:dec, :lsq_ctl_rv0_back_inv]
  port :lsq_ctl_rv1_back_inv_addr => [:dec, :lsq_ctl_rv1_back_inv_addr]
  port :dcc_dec_arr_rd_rv1_val => [:dec, :dcc_dec_arr_rd_rv1_val]
  port :dcc_dec_arr_rd_congr_cl => [:dec, :dcc_dec_arr_rd_congr_cl]
  port :dir_dec_rel3_dir_wr_val => [:dec, :dir_dec_rel3_dir_wr_val]
  port :dir_dec_rel3_dir_wr_addr => [:dec, :dir_dec_rel3_dir_wr_addr]
  port :dcc_dec_stq3_mftgpr_val => [:dec, :dcc_dec_stq3_mftgpr_val]
  port :dcc_dec_stq5_mftgpr_val => [:dec, :dcc_dec_stq5_mftgpr_val]
  port :derat_rv1_snoop_val => [:dec, :derat_rv1_snoop_val]
  port :derat_dec_rv1_snoop_addr => [:dec, :derat_dec_rv1_snoop_addr]
  port :derat_dec_hole_all => [:dec, :derat_dec_hole_all]
  port [:dec, :dec_dcc_ex1_cmd_act] => :dec_dcc_ex1_cmd_act
  port [:dec, :ctl_dat_ex1_data_act] => :ctl_dat_ex1_data_act
  port [:dec, :dec_derat_ex1_derat_act] => :dec_derat_ex1_derat_act
  port [:dec, :dec_dir_ex2_dir_rd_act] => :dec_dir_ex2_dir_rd_act
  port [:dec, :dec_derat_ex1_pfetch_val] => :dec_derat_ex1_pfetch_val
  port [:dec, :dec_spr_ex1_valid] => :dec_spr_ex1_valid
  port [:dec, :dec_dcc_ex1_expt_det] => :dec_dcc_ex1_expt_det
  port [:dec, :dec_dcc_ex1_priv_prog] => :dec_dcc_ex1_priv_prog
  port [:dec, :dec_dcc_ex1_hypv_prog] => :dec_dcc_ex1_hypv_prog
  port [:dec, :dec_dcc_ex1_illeg_prog] => :dec_dcc_ex1_illeg_prog
  port [:dec, :dec_dcc_ex1_dlock_excp] => :dec_dcc_ex1_dlock_excp
  port [:dec, :dec_dcc_ex1_ilock_excp] => :dec_dcc_ex1_ilock_excp
  port [:dec, :dec_dcc_ex1_ehpriv_excp] => :dec_dcc_ex1_ehpriv_excp
  port [:dec, :dec_dcc_ex1_ucode_val] => :dec_dcc_ex1_ucode_val
  port [:dec, :dec_dcc_ex1_ucode_cnt] => :dec_dcc_ex1_ucode_cnt
  port [:dec, :dec_dcc_ex1_ucode_op] => :dec_dcc_ex1_ucode_op
  port [:dec, :dec_dcc_ex1_sfx_val] => :dec_dcc_ex1_sfx_val
  port [:dec, :dec_dcc_ex1_cache_acc] => :dec_dcc_ex1_cache_acc
  port [:dec, :dec_dcc_ex1_thrd_id] => :dec_dcc_ex1_thrd_id
  port [:dec, :dec_dcc_ex1_instr] => :dec_dcc_ex1_instr
  port [:dec, :dec_dcc_ex1_optype1] => :dec_dcc_ex1_optype1
  port [:dec, :dec_dcc_ex1_optype2] => :dec_dcc_ex1_optype2
  port [:dec, :dec_dcc_ex1_optype4] => :dec_dcc_ex1_optype4
  port [:dec, :dec_dcc_ex1_optype8] => :dec_dcc_ex1_optype8
  port [:dec, :dec_dcc_ex1_optype16] => :dec_dcc_ex1_optype16
  port [:dec, :dec_dcc_ex1_optype32] => :dec_dcc_ex1_optype32
  port [:dec, :dec_dcc_ex1_target_gpr] => :dec_dcc_ex1_target_gpr
  port [:dec, :dec_dcc_ex1_load_instr] => :dec_dcc_ex1_load_instr
  port [:dec, :dec_dcc_ex1_store_instr] => :dec_dcc_ex1_store_instr
  port [:dec, :dec_dcc_ex1_dcbf_instr] => :dec_dcc_ex1_dcbf_instr
  port [:dec, :dec_dcc_ex1_sync_instr] => :dec_dcc_ex1_sync_instr
  port [:dec, :dec_dcc_ex1_mbar_instr] => :dec_dcc_ex1_mbar_instr
  port [:dec, :dec_dcc_ex1_makeitso_instr] => :dec_dcc_ex1_makeitso_instr
  port [:dec, :dec_dcc_ex1_l_fld] => :dec_dcc_ex1_l_fld
  port [:dec, :dec_dcc_ex1_dcbi_instr] => :dec_dcc_ex1_dcbi_instr
  port [:dec, :dec_dcc_ex1_dcbz_instr] => :dec_dcc_ex1_dcbz_instr
  port [:dec, :dec_dcc_ex1_dcbt_instr] => :dec_dcc_ex1_dcbt_instr
  port [:dec, :dec_dcc_ex1_pfetch_val] => :dec_dcc_ex1_pfetch_val
  port [:dec, :dec_dcc_ex1_dcbtst_instr] => :dec_dcc_ex1_dcbtst_instr
  port [:dec, :dec_dcc_ex1_th_fld] => :dec_dcc_ex1_th_fld
  port [:dec, :dec_dcc_ex1_dcbtls_instr] => :dec_dcc_ex1_dcbtls_instr
  port [:dec, :dec_dcc_ex1_dcbtstls_instr] => :dec_dcc_ex1_dcbtstls_instr
  port [:dec, :dec_dcc_ex1_dcblc_instr] => :dec_dcc_ex1_dcblc_instr
  port [:dec, :dec_dcc_ex1_dci_instr] => :dec_dcc_ex1_dci_instr
  port [:dec, :dec_dcc_ex1_dcbst_instr] => :dec_dcc_ex1_dcbst_instr
  port [:dec, :dec_dcc_ex1_icbi_instr] => :dec_dcc_ex1_icbi_instr
  port [:dec, :dec_dcc_ex1_ici_instr] => :dec_dcc_ex1_ici_instr
  port [:dec, :dec_dcc_ex1_icblc_instr] => :dec_dcc_ex1_icblc_instr
  port [:dec, :dec_dcc_ex1_icbt_instr] => :dec_dcc_ex1_icbt_instr
  port [:dec, :dec_dcc_ex1_icbtls_instr] => :dec_dcc_ex1_icbtls_instr
  port [:dec, :dec_dcc_ex1_tlbsync_instr] => :dec_dcc_ex1_tlbsync_instr
  port [:dec, :dec_dcc_ex1_resv_instr] => :dec_dcc_ex1_resv_instr
  port [:dec, :dec_dcc_ex1_cr_fld] => :dec_dcc_ex1_cr_fld
  port [:dec, :dec_dcc_ex1_mutex_hint] => :dec_dcc_ex1_mutex_hint
  port [:dec, :dec_dcc_ex1_axu_op_val] => :dec_dcc_ex1_axu_op_val
  port [:dec, :dec_dcc_ex1_axu_falign] => :dec_dcc_ex1_axu_falign
  port [:dec, :dec_dcc_ex1_axu_fexcpt] => :dec_dcc_ex1_axu_fexcpt
  port [:dec, :dec_dcc_ex1_axu_instr_type] => :dec_dcc_ex1_axu_instr_type
  port [:dec, :dec_dcc_ex1_upd_form] => :dec_dcc_ex1_upd_form
  port [:dec, :dec_dcc_ex1_algebraic] => :dec_dcc_ex1_algebraic
  port [:dec, :dec_dcc_ex1_strg_index] => :dec_dcc_ex1_strg_index
  port [:dec, :dec_dcc_ex1_src_gpr] => :dec_dcc_ex1_src_gpr
  port [:dec, :dec_dcc_ex1_src_axu] => :dec_dcc_ex1_src_axu
  port [:dec, :dec_dcc_ex1_src_dp] => :dec_dcc_ex1_src_dp
  port [:dec, :dec_dcc_ex1_targ_gpr] => :dec_dcc_ex1_targ_gpr
  port [:dec, :dec_dcc_ex1_targ_axu] => :dec_dcc_ex1_targ_axu
  port [:dec, :dec_dcc_ex1_targ_dp] => :dec_dcc_ex1_targ_dp
  port [:dec, :dec_derat_ex1_is_load] => :dec_derat_ex1_is_load
  port [:dec, :dec_derat_ex1_is_store] => :dec_derat_ex1_is_store
  port [:dec, :dec_derat_ex0_val] => :dec_derat_ex0_val
  port [:dec, :dec_derat_ex0_is_extload] => :dec_derat_ex0_is_extload
  port [:dec, :dec_derat_ex0_is_extstore] => :dec_derat_ex0_is_extstore
  port [:dec, :dec_derat_ex1_ra_eq_ea] => :dec_derat_ex1_ra_eq_ea
  port [:dec, :dec_derat_ex1_byte_rev] => :dec_derat_ex1_byte_rev
  port [:dec, :dec_derat_ex1_is_touch] => :dec_derat_ex1_is_touch
  port [:dec, :dec_dcc_ex1_is_msgsnd] => :dec_dcc_ex1_is_msgsnd
  port [:dec, :dec_dcc_ex1_mtspr_trace] => :dec_dcc_ex1_mtspr_trace
  port [:dec, :dec_dcc_ex1_mword_instr] => :dec_dcc_ex1_mword_instr
  port [:dec, :dec_dcc_ex1_icswx_instr] => :dec_dcc_ex1_icswx_instr
  port [:dec, :dec_dcc_ex1_icswxdot_instr] => :dec_dcc_ex1_icswxdot_instr
  port [:dec, :dec_dcc_ex1_icswx_epid] => :dec_dcc_ex1_icswx_epid
  port [:dec, :dec_dcc_ex1_ldawx_instr] => :dec_dcc_ex1_ldawx_instr
  port [:dec, :dec_dcc_ex1_wclr_instr] => :dec_dcc_ex1_wclr_instr
  port [:dec, :dec_dcc_ex1_wchk_instr] => :dec_dcc_ex1_wchk_instr
  port [:dec, :dec_dcc_ex1_itag] => :dec_dcc_ex1_itag
  port [:dec, :dec_dcc_ex2_rotsel_ovrd] => :dec_dcc_ex2_rotsel_ovrd
  port [:dec, :dec_dcc_ex3_mtdp_val] => :dec_dcc_ex3_mtdp_val
  port [:dec, :dec_dcc_ex3_mfdp_val] => :dec_dcc_ex3_mfdp_val
  port [:dec, :dec_dcc_ex3_ipc_ba] => :dec_dcc_ex3_ipc_ba
  port [:dec, :dec_dcc_ex3_ipc_sz] => :dec_dcc_ex3_ipc_sz
  port [:dec, :dec_ex2_is_any_load_dac] => :dec_ex2_is_any_load_dac
  port [:dec, :dec_ex2_is_any_store_dac] => :dec_ex2_is_any_store_dac
  port [:dec, :dec_dcc_ex5_req_abort_rpt] => :dec_dcc_ex5_req_abort_rpt
  port [:dec, :dec_dcc_ex5_axu_abort_rpt] => :dec_dcc_ex5_axu_abort_rpt
  port [:dec, :ctl_lsq_ex_pipe_full] => :ctl_lsq_ex_pipe_full
  port :dcc_dec_ex5_wren => [:dec, :dcc_dec_ex5_wren]

  instance :byp, LqByp
  port :clk => [:byp, :clk]
  port :rst => [:byp, :rst]
  port :vdd => [:byp, :vdd]
  port :gnd => [:byp, :gnd]
  port :d_mode_dc => [:byp, :d_mode_dc]
  port :byp_delay_lclkr_dc => [:byp, :delay_lclkr_dc]
  port :byp_mpw1_dc_b => [:byp, :mpw1_dc_b]
  port :mpw2_dc_b => [:byp, :mpw2_dc_b]
  port :func_sl_force => [:byp, :func_sl_force]
  port :func_sl_thold_0_b => [:byp, :func_sl_thold_0_b]
  port :func_slp_sl_force => [:byp, :func_slp_sl_force]
  port :func_slp_sl_thold_0_b => [:byp, :func_slp_sl_thold_0_b]
  port :sg_0 => [:byp, :sg_0]
  port :byp_scan_in => [:byp, :scan_in]
  port [:byp, :scan_out] => :byp_scan_out
  port :xu0_lq_ex3_act => [:byp, :xu0_lq_ex3_act]
  port :xu0_lq_ex3_abort => [:byp, :xu0_lq_ex3_abort]
  port :xu0_lq_ex3_rt => [:byp, :xu0_lq_ex3_rt]
  port :xu0_lq_ex4_rt => [:byp, :xu0_lq_ex4_rt]
  port :xu0_lq_ex6_act => [:byp, :xu0_lq_ex6_act]
  port :xu0_lq_ex6_rt => [:byp, :xu0_lq_ex6_rt]
  port :xu1_lq_ex3_act => [:byp, :xu1_lq_ex3_act]
  port :xu1_lq_ex3_abort => [:byp, :xu1_lq_ex3_abort]
  port :xu1_lq_ex3_rt => [:byp, :xu1_lq_ex3_rt]
  port [:byp, :lq_xu_ex5_rt] => :lq_xu_ex5_rt
  port :dec_byp_ex0_stg_act => [:byp, :dec_byp_ex0_stg_act]
  port :dec_byp_ex1_stg_act => [:byp, :dec_byp_ex1_stg_act]
  port :dec_byp_ex5_stg_act => [:byp, :dec_byp_ex5_stg_act]
  port :dec_byp_ex6_stg_act => [:byp, :dec_byp_ex6_stg_act]
  port :dec_byp_ex7_stg_act => [:byp, :dec_byp_ex7_stg_act]
  port :dec_byp_ex1_s1_vld => [:byp, :dec_byp_ex1_s1_vld]
  port :dec_byp_ex1_s2_vld => [:byp, :dec_byp_ex1_s2_vld]
  port :dec_byp_ex1_use_imm => [:byp, :dec_byp_ex1_use_imm]
  port :dec_byp_ex1_imm => [:byp, :dec_byp_ex1_imm]
  port :dec_byp_ex1_rs1_zero => [:byp, :dec_byp_ex1_rs1_zero]
  port [:byp, :byp_ex2_req_aborted] => :byp_ex2_req_aborted
  port [:byp, :byp_dec_ex1_s1_abort] => :byp_dec_ex1_s1_abort
  port [:byp, :byp_dec_ex1_s2_abort] => :byp_dec_ex1_s2_abort
  port [:byp, :ctl_lsq_ex4_xu1_data] => :ctl_lsq_ex4_xu1_data
  port [:byp, :ctl_lsq_ex6_ldh_dacrw] => :ctl_lsq_ex6_ldh_dacrw
  port :lsq_ctl_ex5_fwd_val => [:byp, :lsq_ctl_ex5_fwd_val]
  port :lsq_ctl_ex5_fwd_data => [:byp, :lsq_ctl_ex5_fwd_data]
  port :lsq_ctl_rel2_data => [:byp, :lsq_ctl_rel2_data]
  port :dcc_byp_rel2_stg_act => [:byp, :dcc_byp_rel2_stg_act]
  port :dcc_byp_rel3_stg_act => [:byp, :dcc_byp_rel3_stg_act]
  port :dcc_byp_ram_act => [:byp, :dcc_byp_ram_act]
  port :dcc_byp_ex4_moveOp_val => [:byp, :dcc_byp_ex4_moveOp_val]
  port :dcc_byp_stq6_moveOp_val => [:byp, :dcc_byp_stq6_moveOp_val]
  port :dcc_byp_ex4_move_data => [:byp, :dcc_byp_ex4_move_data]
  port :dcc_byp_ex5_lq_req_abort => [:byp, :dcc_byp_ex5_lq_req_abort]
  port :dcc_byp_ex5_byte_mask => [:byp, :dcc_byp_ex5_byte_mask]
  port :dcc_byp_ex6_thrd_id => [:byp, :dcc_byp_ex6_thrd_id]
  port :dcc_byp_ex6_dvc1_en => [:byp, :dcc_byp_ex6_dvc1_en]
  port :dcc_byp_ex6_dvc2_en => [:byp, :dcc_byp_ex6_dvc2_en]
  port :dcc_byp_ex6_dacr_cmpr => [:byp, :dcc_byp_ex6_dacr_cmpr]
  port :dat_ctl_ex5_load_data => [:byp, :dat_ctl_ex5_load_data]
  port :dat_ctl_stq6_axu_data => [:byp, :dat_ctl_stq6_axu_data]
  port :dcc_byp_ram_sel => [:byp, :dcc_byp_ram_sel]
  port [:byp, :byp_dir_ex2_rs1] => :byp_dir_ex2_rs1
  port [:byp, :byp_dir_ex2_rs2] => :byp_dir_ex2_rs2
  port :spr_dvc1_dbg => [:byp, :spr_byp_spr_dvc1_dbg]
  port :spr_dvc2_dbg => [:byp, :spr_byp_spr_dvc2_dbg]
  port :spr_dbcr2_dvc1m => [:byp, :spr_byp_spr_dbcr2_dvc1m]
  port :spr_dbcr2_dvc1be => [:byp, :spr_byp_spr_dbcr2_dvc1be]
  port :spr_dbcr2_dvc2m => [:byp, :spr_byp_spr_dbcr2_dvc2m]
  port :spr_dbcr2_dvc2be => [:byp, :spr_byp_spr_dbcr2_dvc2be]
  port :rv_lq_ex0_s1_xu0_sel => [:byp, :rv_lq_ex0_s1_xu0_sel]
  port :rv_lq_ex0_s2_xu0_sel => [:byp, :rv_lq_ex0_s2_xu0_sel]
  port :rv_lq_ex0_s1_xu1_sel => [:byp, :rv_lq_ex0_s1_xu1_sel]
  port :rv_lq_ex0_s2_xu1_sel => [:byp, :rv_lq_ex0_s2_xu1_sel]
  port :rv_lq_ex0_s1_lq_sel => [:byp, :rv_lq_ex0_s1_lq_sel]
  port :rv_lq_ex0_s2_lq_sel => [:byp, :rv_lq_ex0_s2_lq_sel]
  port :rv_lq_ex0_s1_rel_sel => [:byp, :rv_lq_ex0_s1_rel_sel]
  port :rv_lq_ex0_s2_rel_sel => [:byp, :rv_lq_ex0_s2_rel_sel]
  port [:byp, :lq_pc_ram_data] => :lq_pc_ram_data
  port :rv_lq_gpr_ex1_r0d => [:byp, :rv_lq_gpr_ex1_r0d]
  port :rv_lq_gpr_ex1_r1d => [:byp, :rv_lq_gpr_ex1_r1d]
  port [:byp, :lq_rv_gpr_ex6_wd] => :lq_rv_gpr_ex6_wd
  port [:byp, :lq_rv_gpr_rel_wd] => :lq_rv_gpr_rel_wd
  port [:byp, :lq_xu_gpr_rel_wd] => :lq_xu_gpr_rel_wd
  port [:byp, :lq_rv_ex2_s1_abort] => :lq_rv_ex2_s1_abort
  port [:byp, :lq_rv_ex2_s2_abort] => :lq_rv_ex2_s2_abort

  instance :dcc, LqDcc
  port :rv_lq_rv1_i0_vld => [:dcc, :rv_lq_rv1_i0_vld]
  port :rv_lq_rv1_i0_ucode_preissue => [:dcc, :rv_lq_rv1_i0_ucode_preissue]
  port :rv_lq_rv1_i0_2ucode => [:dcc, :rv_lq_rv1_i0_2ucode]
  port :rv_lq_rv1_i0_ucode_cnt => [:dcc, :rv_lq_rv1_i0_ucode_cnt]
  port :rv_lq_rv1_i1_vld => [:dcc, :rv_lq_rv1_i1_vld]
  port :rv_lq_rv1_i1_ucode_preissue => [:dcc, :rv_lq_rv1_i1_ucode_preissue]
  port :rv_lq_rv1_i1_2ucode => [:dcc, :rv_lq_rv1_i1_2ucode]
  port :rv_lq_rv1_i1_ucode_cnt => [:dcc, :rv_lq_rv1_i1_ucode_cnt]
  port :dec_byp_ex0_stg_act => [:dcc, :dec_dcc_ex0_act]
  port :dec_dcc_ex1_cmd_act => [:dcc, :dec_dcc_ex1_cmd_act]
  port :dec_dcc_ex1_ucode_val => [:dcc, :dec_dcc_ex1_ucode_val]
  port :dec_dcc_ex1_ucode_cnt => [:dcc, :dec_dcc_ex1_ucode_cnt]
  port :dec_dcc_ex1_ucode_op => [:dcc, :dec_dcc_ex1_ucode_op]
  port :dec_dcc_ex1_sfx_val => [:dcc, :dec_dcc_ex1_sfx_val]
  port :dec_dcc_ex1_axu_op_val => [:dcc, :dec_dcc_ex1_axu_op_val]
  port :dec_dcc_ex1_axu_falign => [:dcc, :dec_dcc_ex1_axu_falign]
  port :dec_dcc_ex1_axu_fexcpt => [:dcc, :dec_dcc_ex1_axu_fexcpt]
  port :dec_dcc_ex1_axu_instr_type => [:dcc, :dec_dcc_ex1_axu_instr_type]
  port :dec_dcc_ex1_cache_acc => [:dcc, :dec_dcc_ex1_cache_acc]
  port :dec_dcc_ex1_thrd_id => [:dcc, :dec_dcc_ex1_thrd_id]
  port :dec_dcc_ex1_instr => [:dcc, :dec_dcc_ex1_instr]
  port :dec_dcc_ex1_optype1 => [:dcc, :dec_dcc_ex1_optype1]
  port :dec_dcc_ex1_optype2 => [:dcc, :dec_dcc_ex1_optype2]
  port :dec_dcc_ex1_optype4 => [:dcc, :dec_dcc_ex1_optype4]
  port :dec_dcc_ex1_optype8 => [:dcc, :dec_dcc_ex1_optype8]
  port :dec_dcc_ex1_optype16 => [:dcc, :dec_dcc_ex1_optype16]
  port :dec_dcc_ex1_target_gpr => [:dcc, :dec_dcc_ex1_target_gpr]
  port :dec_dcc_ex1_mtspr_trace => [:dcc, :dec_dcc_ex1_mtspr_trace]
  port :dec_dcc_ex1_load_instr => [:dcc, :dec_dcc_ex1_load_instr]
  port :dec_dcc_ex1_store_instr => [:dcc, :dec_dcc_ex1_store_instr]
  port :dec_dcc_ex1_dcbf_instr => [:dcc, :dec_dcc_ex1_dcbf_instr]
  port :dec_dcc_ex1_sync_instr => [:dcc, :dec_dcc_ex1_sync_instr]
  port :dec_dcc_ex1_l_fld => [:dcc, :dec_dcc_ex1_l_fld]
  port :dec_dcc_ex1_dcbi_instr => [:dcc, :dec_dcc_ex1_dcbi_instr]
  port :dec_dcc_ex1_dcbz_instr => [:dcc, :dec_dcc_ex1_dcbz_instr]
  port :dec_dcc_ex1_dcbt_instr => [:dcc, :dec_dcc_ex1_dcbt_instr]
  port :dec_dcc_ex1_pfetch_val => [:dcc, :dec_dcc_ex1_pfetch_val]
  port :dec_dcc_ex1_dcbtst_instr => [:dcc, :dec_dcc_ex1_dcbtst_instr]
  port :dec_dcc_ex1_th_fld => [:dcc, :dec_dcc_ex1_th_fld]
  port :dec_dcc_ex1_dcbtls_instr => [:dcc, :dec_dcc_ex1_dcbtls_instr]
  port :dec_dcc_ex1_dcbtstls_instr => [:dcc, :dec_dcc_ex1_dcbtstls_instr]
  port :dec_dcc_ex1_dcblc_instr => [:dcc, :dec_dcc_ex1_dcblc_instr]
  port :dec_dcc_ex1_dcbst_instr => [:dcc, :dec_dcc_ex1_dcbst_instr]
  port :dec_dcc_ex1_icbi_instr => [:dcc, :dec_dcc_ex1_icbi_instr]
  port :dec_dcc_ex1_icblc_instr => [:dcc, :dec_dcc_ex1_icblc_instr]
  port :dec_dcc_ex1_icbt_instr => [:dcc, :dec_dcc_ex1_icbt_instr]
  port :dec_dcc_ex1_icbtls_instr => [:dcc, :dec_dcc_ex1_icbtls_instr]
  port :dec_dcc_ex1_icswx_instr => [:dcc, :dec_dcc_ex1_icswx_instr]
  port :dec_dcc_ex1_icswxdot_instr => [:dcc, :dec_dcc_ex1_icswxdot_instr]
  port :dec_dcc_ex1_icswx_epid => [:dcc, :dec_dcc_ex1_icswx_epid]
  port :dec_dcc_ex1_tlbsync_instr => [:dcc, :dec_dcc_ex1_tlbsync_instr]
  port :dec_dcc_ex1_ldawx_instr => [:dcc, :dec_dcc_ex1_ldawx_instr]
  port :dec_dcc_ex1_wclr_instr => [:dcc, :dec_dcc_ex1_wclr_instr]
  port :dec_dcc_ex1_wchk_instr => [:dcc, :dec_dcc_ex1_wchk_instr]
  port :dec_dcc_ex1_resv_instr => [:dcc, :dec_dcc_ex1_resv_instr]
  port :dec_dcc_ex1_mutex_hint => [:dcc, :dec_dcc_ex1_mutex_hint]
  port :dec_dcc_ex1_mbar_instr => [:dcc, :dec_dcc_ex1_mbar_instr]
  port :dec_dcc_ex1_makeitso_instr => [:dcc, :dec_dcc_ex1_makeitso_instr]
  port :dec_dcc_ex1_is_msgsnd => [:dcc, :dec_dcc_ex1_is_msgsnd]
  port :dec_dcc_ex1_dci_instr => [:dcc, :dec_dcc_ex1_dci_instr]
  port :dec_dcc_ex1_ici_instr => [:dcc, :dec_dcc_ex1_ici_instr]
  port :dec_dcc_ex1_mword_instr => [:dcc, :dec_dcc_ex1_mword_instr]
  port :dec_dcc_ex1_algebraic => [:dcc, :dec_dcc_ex1_algebraic]
  port :dec_dcc_ex1_strg_index => [:dcc, :dec_dcc_ex1_strg_index]
  port :dec_dcc_ex1_src_gpr => [:dcc, :dec_dcc_ex1_src_gpr]
  port :dec_dcc_ex1_src_axu => [:dcc, :dec_dcc_ex1_src_axu]
  port :dec_dcc_ex1_src_dp => [:dcc, :dec_dcc_ex1_src_dp]
  port :dec_dcc_ex1_targ_gpr => [:dcc, :dec_dcc_ex1_targ_gpr]
  port :dec_dcc_ex1_targ_axu => [:dcc, :dec_dcc_ex1_targ_axu]
  port :dec_dcc_ex1_targ_dp => [:dcc, :dec_dcc_ex1_targ_dp]
  port :dec_dcc_ex1_upd_form => [:dcc, :dec_dcc_ex1_upd_form]
  port :dec_dcc_ex1_itag => [:dcc, :dec_dcc_ex1_itag]
  port :dec_dcc_ex1_cr_fld => [:dcc, :dec_dcc_ex1_cr_fld]
  port :dec_dcc_ex1_expt_det => [:dcc, :dec_dcc_ex1_expt_det]
  port :dec_dcc_ex1_priv_prog => [:dcc, :dec_dcc_ex1_priv_prog]
  port :dec_dcc_ex1_hypv_prog => [:dcc, :dec_dcc_ex1_hypv_prog]
  port :dec_dcc_ex1_illeg_prog => [:dcc, :dec_dcc_ex1_illeg_prog]
  port :dec_dcc_ex1_dlock_excp => [:dcc, :dec_dcc_ex1_dlock_excp]
  port :dec_dcc_ex1_ilock_excp => [:dcc, :dec_dcc_ex1_ilock_excp]
  port :dec_dcc_ex1_ehpriv_excp => [:dcc, :dec_dcc_ex1_ehpriv_excp]
  port :dec_ex2_is_any_load_dac => [:dcc, :dec_dcc_ex2_is_any_load_dac]
  port :dec_dcc_ex5_req_abort_rpt => [:dcc, :dec_dcc_ex5_req_abort_rpt]
  port :dec_dcc_ex5_axu_abort_rpt => [:dcc, :dec_dcc_ex5_axu_abort_rpt]
  port :dir_dcc_ex2_eff_addr => [:dcc, :dir_dcc_ex2_eff_addr]
  port :lsq_ctl_rv0_back_inv => [:dcc, :lsq_ctl_rv0_back_inv]
  port :derat_rv1_snoop_val => [:dcc, :derat_rv1_snoop_val]
  port :dir_dcc_ex4_way_tag_a => [:dcc, :dir_dcc_ex4_way_tag_a]
  port :dir_dcc_ex4_way_tag_b => [:dcc, :dir_dcc_ex4_way_tag_b]
  port :dir_dcc_ex4_way_tag_c => [:dcc, :dir_dcc_ex4_way_tag_c]
  port :dir_dcc_ex4_way_tag_d => [:dcc, :dir_dcc_ex4_way_tag_d]
  port :dir_dcc_ex4_way_tag_e => [:dcc, :dir_dcc_ex4_way_tag_e]
  port :dir_dcc_ex4_way_tag_f => [:dcc, :dir_dcc_ex4_way_tag_f]
  port :dir_dcc_ex4_way_tag_g => [:dcc, :dir_dcc_ex4_way_tag_g]
  port :dir_dcc_ex4_way_tag_h => [:dcc, :dir_dcc_ex4_way_tag_h]
  port :dir_dcc_ex4_way_par_a => [:dcc, :dir_dcc_ex4_way_par_a]
  port :dir_dcc_ex4_way_par_b => [:dcc, :dir_dcc_ex4_way_par_b]
  port :dir_dcc_ex4_way_par_c => [:dcc, :dir_dcc_ex4_way_par_c]
  port :dir_dcc_ex4_way_par_d => [:dcc, :dir_dcc_ex4_way_par_d]
  port :dir_dcc_ex4_way_par_e => [:dcc, :dir_dcc_ex4_way_par_e]
  port :dir_dcc_ex4_way_par_f => [:dcc, :dir_dcc_ex4_way_par_f]
  port :dir_dcc_ex4_way_par_g => [:dcc, :dir_dcc_ex4_way_par_g]
  port :dir_dcc_ex4_way_par_h => [:dcc, :dir_dcc_ex4_way_par_h]
  port :dir_dcc_ex5_way_a_dir => [:dcc, :dir_dcc_ex5_way_a_dir]
  port :dir_dcc_ex5_way_b_dir => [:dcc, :dir_dcc_ex5_way_b_dir]
  port :dir_dcc_ex5_way_c_dir => [:dcc, :dir_dcc_ex5_way_c_dir]
  port :dir_dcc_ex5_way_d_dir => [:dcc, :dir_dcc_ex5_way_d_dir]
  port :dir_dcc_ex5_way_e_dir => [:dcc, :dir_dcc_ex5_way_e_dir]
  port :dir_dcc_ex5_way_f_dir => [:dcc, :dir_dcc_ex5_way_f_dir]
  port :dir_dcc_ex5_way_g_dir => [:dcc, :dir_dcc_ex5_way_g_dir]
  port :dir_dcc_ex5_way_h_dir => [:dcc, :dir_dcc_ex5_way_h_dir]
  port :dir_dcc_ex5_dir_lru => [:dcc, :dir_dcc_ex5_dir_lru]
  port :derat_dcc_ex3_wimge_e => [:dcc, :derat_dcc_ex3_wimge_e]
  port :derat_dcc_ex3_itagHit => [:dcc, :derat_dcc_ex3_itagHit]
  port :derat_dcc_ex4_wimge => [:dcc, :derat_dcc_ex4_wimge]
  port :derat_dcc_ex4_usr_bits => [:dcc, :derat_dcc_ex4_usr_bits]
  port :derat_dcc_ex4_wlc => [:dcc, :derat_dcc_ex4_wlc]
  port :derat_dcc_ex4_p_addr => [:dcc, :derat_dcc_ex4_p_addr]
  port :derat_dcc_ex4_noop_touch => [:dcc, :derat_dcc_ex4_noop_touch]
  port :derat_dcc_ex4_miss => [:dcc, :derat_dcc_ex4_miss]
  port :derat_dcc_ex4_tlb_err => [:dcc, :derat_dcc_ex4_tlb_err]
  port :derat_dcc_ex4_dsi => [:dcc, :derat_dcc_ex4_dsi]
  port :derat_dcc_ex4_vf => [:dcc, :derat_dcc_ex4_vf]
  port :derat_dcc_ex4_multihit_err_det => [:dcc, :derat_dcc_ex4_multihit_err_det]
  port :derat_dcc_ex4_par_err_det => [:dcc, :derat_dcc_ex4_par_err_det]
  port :derat_dcc_ex4_multihit_err_flush => [:dcc, :derat_dcc_ex4_multihit_err_flush]
  port :derat_dcc_ex4_par_err_flush => [:dcc, :derat_dcc_ex4_par_err_flush]
  port :derat_dcc_ex4_tlb_inelig => [:dcc, :derat_dcc_ex4_tlb_inelig]
  port :derat_dcc_ex4_pt_fault => [:dcc, :derat_dcc_ex4_pt_fault]
  port :derat_dcc_ex4_lrat_miss => [:dcc, :derat_dcc_ex4_lrat_miss]
  port :derat_dcc_ex4_tlb_multihit => [:dcc, :derat_dcc_ex4_tlb_multihit]
  port :derat_dcc_ex4_tlb_par_err => [:dcc, :derat_dcc_ex4_tlb_par_err]
  port :derat_dcc_ex4_lru_par_err => [:dcc, :derat_dcc_ex4_lru_par_err]
  port :derat_fir_par_err => [:dcc, :derat_fir_par_err]
  port :derat_fir_multihit => [:dcc, :derat_fir_multihit]
  port :derat_dcc_ex4_restart => [:dcc, :derat_dcc_ex4_restart]
  port :derat_dcc_ex4_setHold => [:dcc, :derat_dcc_ex4_setHold]
  port :derat_dcc_clr_hold => [:dcc, :derat_dcc_clr_hold]
  port :derat_dcc_emq_idle => [:dcc, :derat_dcc_emq_idle]
  port :spr_dcc_ex4_dvc1_en => [:dcc, :spr_dcc_ex4_dvc1_en]
  port :spr_dcc_ex4_dvc2_en => [:dcc, :spr_dcc_ex4_dvc2_en]
  port :spr_dcc_ex4_dacrw1_cmpr => [:dcc, :spr_dcc_ex4_dacrw1_cmpr]
  port :spr_dcc_ex4_dacrw2_cmpr => [:dcc, :spr_dcc_ex4_dacrw2_cmpr]
  port :spr_dcc_ex4_dacrw3_cmpr => [:dcc, :spr_dcc_ex4_dacrw3_cmpr]
  port :spr_dcc_ex4_dacrw4_cmpr => [:dcc, :spr_dcc_ex4_dacrw4_cmpr]
  port :spr_dcc_spr_lesr => [:dcc, :spr_dcc_spr_lesr]
  port :dir_dcc_ex4_hit => [:dcc, :dir_dcc_ex4_hit]
  port :dir_dcc_ex4_miss => [:dcc, :dir_dcc_ex4_miss]
  port :dir_dcc_ex4_set_rel_coll => [:dcc, :dir_dcc_ex4_set_rel_coll]
  port :dir_dcc_ex4_byp_restart => [:dcc, :dir_dcc_ex4_byp_restart]
  port :dir_dcc_ex5_dir_perr_det => [:dcc, :dir_dcc_ex5_dir_perr_det]
  port :dir_dcc_ex5_dc_perr_det => [:dcc, :dir_dcc_ex5_dc_perr_det]
  port :dir_dcc_ex5_dir_perr_flush => [:dcc, :dir_dcc_ex5_dir_perr_flush]
  port :dir_dcc_ex5_dc_perr_flush => [:dcc, :dir_dcc_ex5_dc_perr_flush]
  port :dir_dcc_ex5_multihit_det => [:dcc, :dir_dcc_ex5_multihit_det]
  port :dir_dcc_ex5_multihit_flush => [:dcc, :dir_dcc_ex5_multihit_flush]
  port :dir_dcc_stq4_dir_perr_det => [:dcc, :dir_dcc_stq4_dir_perr_det]
  port :dir_dcc_stq4_multihit_det => [:dcc, :dir_dcc_stq4_multihit_det]
  port :dir_dcc_ex5_stp_flush => [:dcc, :dir_dcc_ex5_stp_flush]
  port :iu_lq_cp_flush => [:dcc, :iu_lq_cp_flush]
  port :iu_lq_recirc_val => [:dcc, :iu_lq_recirc_val]
  port :iu_lq_cp_next_itag => [:dcc, :iu_lq_cp_next_itag]
  port :xu_lq_xer_cp_rd => [:dcc, :xu_lq_xer_cp_rd]
  port [:dcc, :fgen_ex1_stg_flush] => :fgen_ex1_stg_flush
  port [:dcc, :fgen_ex2_stg_flush] => :fgen_ex2_stg_flush
  port [:dcc, :fgen_ex3_stg_flush] => :fgen_ex3_stg_flush
  port [:dcc, :fgen_ex4_cp_flush] => :fgen_ex4_cp_flush
  port [:dcc, :fgen_ex4_stg_flush] => :fgen_ex4_stg_flush
  port [:dcc, :fgen_ex5_stg_flush] => :fgen_ex5_stg_flush
  port :dir_dcc_rel3_dcarr_upd => [:dcc, :dir_dcc_rel3_dcarr_upd]
  port :xu_lq_spr_ccr2_en_trace => [:dcc, :xu_lq_spr_ccr2_en_trace]
  port :xu_lq_spr_ccr2_dfrat => [:dcc, :xu_lq_spr_ccr2_dfrat]
  port :xu_lq_spr_ccr2_ap => [:dcc, :xu_lq_spr_ccr2_ap]
  port :xu_lq_spr_ccr2_ucode_dis => [:dcc, :xu_lq_spr_ccr2_ucode_dis]
  port :xu_lq_spr_ccr2_notlb => [:dcc, :xu_lq_spr_ccr2_notlb]
  port :xu_lq_spr_xucr0_clkg_ctl => [:dcc, :xu_lq_spr_xucr0_clkg_ctl]
  port :xu_lq_spr_xucr0_wlk => [:dcc, :xu_lq_spr_xucr0_wlk]
  port :xu_lq_spr_xucr0_mbar_ack => [:dcc, :xu_lq_spr_xucr0_mbar_ack]
  port :xu_lq_spr_xucr0_tlbsync => [:dcc, :xu_lq_spr_xucr0_tlbsync]
  port :xu_lq_spr_xucr0_dcdis => [:dcc, :xu_lq_spr_xucr0_dcdis]
  port :xu_lq_spr_xucr0_aflsta => [:dcc, :xu_lq_spr_xucr0_aflsta]
  port :xu_lq_spr_xucr0_flsta => [:dcc, :xu_lq_spr_xucr0_flsta]
  port :xu_lq_spr_xucr0_trace_um => [:dcc, :xu_lq_spr_xucr0_trace_um]
  port :xu_lq_spr_xucr0_mddp => [:dcc, :xu_lq_spr_xucr0_mddp]
  port :xu_lq_spr_xucr0_mdcp => [:dcc, :xu_lq_spr_xucr0_mdcp]
  port :xu_lq_spr_xucr4_mmu_mchk => [:dcc, :xu_lq_spr_xucr4_mmu_mchk]
  port :xu_lq_spr_xucr4_mddmh => [:dcc, :xu_lq_spr_xucr4_mddmh]
  port :xu_lq_spr_msr_cm => [:dcc, :xu_lq_spr_msr_cm]
  port :xu_lq_spr_msr_fp => [:dcc, :xu_lq_spr_msr_fp]
  port :xu_lq_spr_msr_spv => [:dcc, :xu_lq_spr_msr_spv]
  port :xu_lq_spr_msr_de => [:dcc, :xu_lq_spr_msr_de]
  port :xu_lq_spr_dbcr0_idm => [:dcc, :xu_lq_spr_dbcr0_idm]
  port :xu_lq_spr_epcr_duvd => [:dcc, :xu_lq_spr_epcr_duvd]
  port :xu_lq_spr_msr_gs => [:dcc, :xu_lq_spr_msr_gs]
  port :xu_lq_spr_msr_pr => [:dcc, :xu_lq_spr_msr_pr]
  port :xu_lq_spr_msr_ds => [:dcc, :xu_lq_spr_msr_ds]
  port :mm_lq_lsu_lpidr => [:dcc, :mm_lq_lsu_lpidr]
  port :mm_lq_pid => [:dcc, :mm_lq_pid]
  port :lsq_ctl_ex5_ldq_restart => [:dcc, :lsq_ctl_ex5_ldq_restart]
  port :lsq_ctl_ex5_stq_restart => [:dcc, :lsq_ctl_ex5_stq_restart]
  port :lsq_ctl_ex5_stq_restart_miss => [:dcc, :lsq_ctl_ex5_stq_restart_miss]
  port :lsq_ctl_ex5_fwd_val => [:dcc, :lsq_ctl_ex5_fwd_val]
  port :lsq_ctl_sync_in_stq => [:dcc, :lsq_ctl_sync_in_stq]
  port :lsq_ctl_rv_hold_all => [:dcc, :lsq_ctl_rv_hold_all]
  port :lsq_ctl_rv_set_hold => [:dcc, :lsq_ctl_rv_set_hold]
  port :lsq_ctl_rv_clr_hold => [:dcc, :lsq_ctl_rv_clr_hold]
  port :lsq_ctl_stq1_stg_act => [:dcc, :lsq_ctl_stq1_stg_act]
  port :lsq_ctl_stq1_val => [:dcc, :lsq_ctl_stq1_val]
  port :lsq_ctl_stq1_thrd_id => [:dcc, :lsq_ctl_stq1_thrd_id]
  port :lsq_ctl_stq1_store_val => [:dcc, :lsq_ctl_stq1_store_val]
  port :lsq_ctl_stq1_watch_clr => [:dcc, :lsq_ctl_stq1_watch_clr]
  port :lsq_ctl_stq1_l_fld => [:dcc, :lsq_ctl_stq1_l_fld]
  port :lsq_ctl_stq1_resv => [:dcc, :lsq_ctl_stq1_resv]
  port :lsq_ctl_stq1_ci => [:dcc, :lsq_ctl_stq1_ci]
  port :lsq_ctl_stq1_axu_val => [:dcc, :lsq_ctl_stq1_axu_val]
  port :lsq_ctl_stq1_epid_val => [:dcc, :lsq_ctl_stq1_epid_val]
  port :lsq_ctl_stq1_mftgpr_val => [:dcc, :lsq_ctl_stq1_mftgpr_val]
  port :lsq_ctl_stq1_mfdpf_val => [:dcc, :lsq_ctl_stq1_mfdpf_val]
  port :lsq_ctl_stq1_mfdpa_val => [:dcc, :lsq_ctl_stq1_mfdpa_val]
  port :lsq_ctl_stq2_blk_req => [:dcc, :lsq_ctl_stq2_blk_req]
  port :lsq_ctl_stq4_xucr0_cul => [:dcc, :lsq_ctl_stq4_xucr0_cul]
  port :lsq_ctl_stq5_itag => [:dcc, :lsq_ctl_stq5_itag]
  port :lsq_ctl_stq5_tgpr => [:dcc, :lsq_ctl_stq5_tgpr]
  port :lsq_ctl_rel1_gpr_val => [:dcc, :lsq_ctl_rel1_gpr_val]
  port :lsq_ctl_rel1_ta_gpr => [:dcc, :lsq_ctl_rel1_ta_gpr]
  port :lsq_ctl_rel1_upd_gpr => [:dcc, :lsq_ctl_rel1_upd_gpr]
  port :lsq_ctl_stq_cpl_ready => [:dcc, :lsq_ctl_stq_cpl_ready]
  port :lsq_ctl_stq_cpl_ready_itag => [:dcc, :lsq_ctl_stq_cpl_ready_itag]
  port :lsq_ctl_stq_cpl_ready_tid => [:dcc, :lsq_ctl_stq_cpl_ready_tid]
  port :lsq_ctl_stq_n_flush => [:dcc, :lsq_ctl_stq_n_flush]
  port :lsq_ctl_stq_np1_flush => [:dcc, :lsq_ctl_stq_np1_flush]
  port :lsq_ctl_stq_exception_val => [:dcc, :lsq_ctl_stq_exception_val]
  port :lsq_ctl_stq_exception => [:dcc, :lsq_ctl_stq_exception]
  port :lsq_ctl_stq_dacrw => [:dcc, :lsq_ctl_stq_dacrw]
  port [:dcc, :ctl_lsq_stq_cpl_blk] => :ctl_lsq_stq_cpl_blk
  port :lsq_ctl_ex3_strg_val => [:dcc, :lsq_ctl_ex3_strg_val]
  port :lsq_ctl_ex3_strg_noop => [:dcc, :lsq_ctl_ex3_strg_noop]
  port :lsq_ctl_ex3_illeg_lswx => [:dcc, :lsq_ctl_ex3_illeg_lswx]
  port :lsq_ctl_ex3_ct_val => [:dcc, :lsq_ctl_ex3_ct_val]
  port :lsq_ctl_ex3_be_ct => [:dcc, :lsq_ctl_ex3_be_ct]
  port :lsq_ctl_ex3_le_ct => [:dcc, :lsq_ctl_ex3_le_ct]
  port :dir_dcc_stq3_hit => [:dcc, :dir_dcc_stq3_hit]
  port :dir_dcc_ex5_cr_rslt => [:dcc, :dir_dcc_ex5_cr_rslt]
  port [:dcc, :dcc_dir_ex2_frc_align2] => :dcc_dir_ex2_frc_align2
  port [:dcc, :dcc_dir_ex2_frc_align4] => :dcc_dir_ex2_frc_align4
  port [:dcc, :dcc_dir_ex2_frc_align8] => :dcc_dir_ex2_frc_align8
  port [:dcc, :dcc_dir_ex2_frc_align16] => :dcc_dir_ex2_frc_align16
  port [:dcc, :dcc_dir_ex2_64bit_agen] => :dcc_dir_ex2_64bit_agen
  port [:dcc, :dcc_dir_ex2_thrd_id] => :dcc_dir_ex2_thrd_id
  port [:dcc, :dcc_derat_ex3_strg_noop] => :dcc_derat_ex3_strg_noop
  port [:dcc, :dcc_derat_ex5_blk_tlb_req] => :dcc_derat_ex5_blk_tlb_req
  port [:dcc, :dcc_derat_ex6_cplt] => :dcc_derat_ex6_cplt
  port [:dcc, :dcc_derat_ex6_cplt_itag] => :dcc_derat_ex6_cplt_itag
  port [:dcc, :dcc_dir_ex3_lru_upd] => :dcc_dir_ex3_lru_upd
  port [:dcc, :dcc_dir_ex3_cache_acc] => :dcc_dir_ex3_cache_acc
  port [:dcc, :dcc_dir_ex3_pfetch_val] => :dcc_dir_ex3_pfetch_val
  port [:dcc, :dcc_dir_ex3_lock_set] => :dcc_dir_ex3_lock_set
  port [:dcc, :dcc_dir_ex3_th_c] => :dcc_dir_ex3_th_c
  port [:dcc, :dcc_dir_ex3_watch_set] => :dcc_dir_ex3_watch_set
  port [:dcc, :dcc_dir_ex3_larx_val] => :dcc_dir_ex3_larx_val
  port [:dcc, :dcc_dir_ex3_watch_chk] => :dcc_dir_ex3_watch_chk
  port [:dcc, :dcc_dir_ex3_ddir_acc] => :dcc_dir_ex3_ddir_acc
  port [:dcc, :dcc_dir_ex4_load_val] => :dcc_dir_ex4_load_val
  port [:dcc, :dcc_spr_ex3_data_val] => :dcc_spr_ex3_data_val
  port [:dcc, :dcc_spr_ex3_eff_addr] => :dcc_spr_ex3_eff_addr
  port [:dcc, :ctl_dat_ex3_opsize] => :ctl_dat_ex3_opsize
  port [:dcc, :ctl_dat_ex3_le_mode] => :ctl_dat_ex3_le_mode
  port [:dcc, :ctl_dat_ex3_le_ld_rotsel] => :ctl_dat_ex3_le_ld_rotsel
  port [:dcc, :ctl_dat_ex3_be_ld_rotsel] => :ctl_dat_ex3_be_ld_rotsel
  port [:dcc, :ctl_dat_ex3_algebraic] => :ctl_dat_ex3_algebraic
  port [:dcc, :ctl_dat_ex3_le_alg_rotsel] => :ctl_dat_ex3_le_alg_rotsel
  port [:dcc, :dcc_byp_rel2_stg_act] => :dcc_byp_rel2_stg_act
  port [:dcc, :dcc_byp_rel3_stg_act] => :dcc_byp_rel3_stg_act
  port [:dcc, :dcc_byp_ram_act] => :dcc_byp_ram_act
  port :byp_ex2_req_aborted => [:dcc, :byp_dcc_ex2_req_aborted]
  port [:dcc, :dcc_byp_ex4_moveOp_val] => :dcc_byp_ex4_moveOp_val
  port [:dcc, :dcc_byp_stq6_moveOp_val] => :dcc_byp_stq6_moveOp_val
  port [:dcc, :dcc_byp_ex4_move_data] => :dcc_byp_ex4_move_data
  port [:dcc, :dcc_byp_ex5_lq_req_abort] => :dcc_byp_ex5_lq_req_abort
  port [:dcc, :dcc_byp_ex5_byte_mask] => :dcc_byp_ex5_byte_mask
  port [:dcc, :dcc_byp_ex6_thrd_id] => :dcc_byp_ex6_thrd_id
  port [:dcc, :dcc_byp_ex6_dvc1_en] => :dcc_byp_ex6_dvc1_en
  port [:dcc, :dcc_byp_ex6_dvc2_en] => :dcc_byp_ex6_dvc2_en
  port [:dcc, :dcc_byp_ex6_dacr_cmpr] => :dcc_byp_ex6_dacr_cmpr
  port [:dcc, :dcc_dir_ex4_p_addr] => :dcc_dir_ex4_p_addr
  port [:dcc, :dcc_dir_stq6_store_val] => :dcc_dir_stq6_store_val
  port [:dcc, :ctl_lsq_ex2_streq_val] => :ctl_lsq_ex2_streq_val
  port [:dcc, :ctl_lsq_ex2_itag] => :ctl_lsq_ex2_itag
  port [:dcc, :ctl_lsq_ex2_thrd_id] => :ctl_lsq_ex2_thrd_id
  port [:dcc, :ctl_lsq_ex3_ldreq_val] => :ctl_lsq_ex3_ldreq_val
  port [:dcc, :ctl_lsq_ex3_wchkall_val] => :ctl_lsq_ex3_wchkall_val
  port [:dcc, :ctl_lsq_ex3_pfetch_val] => :ctl_lsq_ex3_pfetch_val
  port [:dcc, :ctl_lsq_ex3_byte_en] => :ctl_lsq_ex3_byte_en
  port [:dcc, :ctl_lsq_ex3_p_addr] => :ctl_lsq_ex3_p_addr
  port [:dcc, :ctl_lsq_ex3_thrd_id] => :ctl_lsq_ex3_thrd_id
  port [:dcc, :ctl_lsq_ex3_algebraic] => :ctl_lsq_ex3_algebraic
  port [:dcc, :ctl_lsq_ex3_opsize] => :ctl_lsq_ex3_opsize
  port [:dcc, :ctl_lsq_ex4_ldreq_val] => :ctl_lsq_ex4_ldreq_val
  port [:dcc, :ctl_lsq_ex4_binvreq_val] => :ctl_lsq_ex4_binvreq_val
  port [:dcc, :ctl_lsq_ex4_streq_val] => :ctl_lsq_ex4_streq_val
  port [:dcc, :ctl_lsq_ex4_othreq_val] => :ctl_lsq_ex4_othreq_val
  port [:dcc, :ctl_lsq_ex4_p_addr] => :ctl_lsq_ex4_p_addr
  port [:dcc, :ctl_lsq_ex4_dReq_val] => :ctl_lsq_ex4_dReq_val
  port [:dcc, :ctl_lsq_ex4_gath_load] => :ctl_lsq_ex4_gath_load
  port [:dcc, :ctl_lsq_ex4_send_l2] => :ctl_lsq_ex4_send_l2
  port [:dcc, :ctl_lsq_ex4_has_data] => :ctl_lsq_ex4_has_data
  port [:dcc, :ctl_lsq_ex4_cline_chk] => :ctl_lsq_ex4_cline_chk
  port [:dcc, :ctl_lsq_ex4_wimge] => :ctl_lsq_ex4_wimge
  port [:dcc, :ctl_lsq_ex4_byte_swap] => :ctl_lsq_ex4_byte_swap
  port [:dcc, :ctl_lsq_ex4_is_sync] => :ctl_lsq_ex4_is_sync
  port [:dcc, :ctl_lsq_ex4_all_thrd_chk] => :ctl_lsq_ex4_all_thrd_chk
  port [:dcc, :ctl_lsq_ex4_is_store] => :ctl_lsq_ex4_is_store
  port [:dcc, :ctl_lsq_ex4_is_resv] => :ctl_lsq_ex4_is_resv
  port [:dcc, :ctl_lsq_ex4_is_mfgpr] => :ctl_lsq_ex4_is_mfgpr
  port [:dcc, :ctl_lsq_ex4_is_icswxr] => :ctl_lsq_ex4_is_icswxr
  port [:dcc, :ctl_lsq_ex4_is_icbi] => :ctl_lsq_ex4_is_icbi
  port [:dcc, :ctl_lsq_ex4_watch_clr] => :ctl_lsq_ex4_watch_clr
  port [:dcc, :ctl_lsq_ex4_watch_clr_all] => :ctl_lsq_ex4_watch_clr_all
  port [:dcc, :ctl_lsq_ex4_mtspr_trace] => :ctl_lsq_ex4_mtspr_trace
  port [:dcc, :ctl_lsq_ex4_is_inval_op] => :ctl_lsq_ex4_is_inval_op
  port [:dcc, :ctl_lsq_ex4_is_cinval] => :ctl_lsq_ex4_is_cinval
  port [:dcc, :ctl_lsq_ex5_lock_clr] => :ctl_lsq_ex5_lock_clr
  port [:dcc, :ctl_lsq_ex5_lock_set] => :ctl_lsq_ex5_lock_set
  port [:dcc, :ctl_lsq_ex5_watch_set] => :ctl_lsq_ex5_watch_set
  port [:dcc, :ctl_lsq_ex5_tgpr] => :ctl_lsq_ex5_tgpr
  port [:dcc, :ctl_lsq_ex5_axu_val] => :ctl_lsq_ex5_axu_val
  port [:dcc, :ctl_lsq_ex5_is_epid] => :ctl_lsq_ex5_is_epid
  port [:dcc, :ctl_lsq_ex5_usr_def] => :ctl_lsq_ex5_usr_def
  port [:dcc, :ctl_lsq_ex5_drop_rel] => :ctl_lsq_ex5_drop_rel
  port [:dcc, :ctl_lsq_ex5_flush_req] => :ctl_lsq_ex5_flush_req
  port [:dcc, :ctl_lsq_ex5_flush_pfetch] => :ctl_lsq_ex5_flush_pfetch
  port [:dcc, :ctl_lsq_ex5_cmmt_events] => :ctl_lsq_ex5_cmmt_events
  port [:dcc, :ctl_lsq_ex5_perf_val0] => :ctl_lsq_ex5_perf_val0
  port [:dcc, :ctl_lsq_ex5_perf_sel0] => :ctl_lsq_ex5_perf_sel0
  port [:dcc, :ctl_lsq_ex5_perf_val1] => :ctl_lsq_ex5_perf_val1
  port [:dcc, :ctl_lsq_ex5_perf_sel1] => :ctl_lsq_ex5_perf_sel1
  port [:dcc, :ctl_lsq_ex5_perf_val2] => :ctl_lsq_ex5_perf_val2
  port [:dcc, :ctl_lsq_ex5_perf_sel2] => :ctl_lsq_ex5_perf_sel2
  port [:dcc, :ctl_lsq_ex5_perf_val3] => :ctl_lsq_ex5_perf_val3
  port [:dcc, :ctl_lsq_ex5_perf_sel3] => :ctl_lsq_ex5_perf_sel3
  port [:dcc, :ctl_lsq_ex5_not_touch] => :ctl_lsq_ex5_not_touch
  port [:dcc, :ctl_lsq_ex5_class_id] => :ctl_lsq_ex5_class_id
  port [:dcc, :ctl_lsq_ex5_dvc] => :ctl_lsq_ex5_dvc
  port [:dcc, :ctl_lsq_ex5_dacrw] => :ctl_lsq_ex5_dacrw
  port [:dcc, :ctl_lsq_ex5_ttype] => :ctl_lsq_ex5_ttype
  port [:dcc, :ctl_lsq_ex5_l_fld] => :ctl_lsq_ex5_l_fld
  port [:dcc, :ctl_lsq_ex5_load_hit] => :ctl_lsq_ex5_load_hit
  port :lsq_ctl_ex6_ldq_events => [:dcc, :lsq_ctl_ex6_ldq_events]
  port :lsq_ctl_ex6_stq_events => [:dcc, :lsq_ctl_ex6_stq_events]
  port [:dcc, :ctl_lsq_stq3_icswx_data] => :ctl_lsq_stq3_icswx_data
  port [:dcc, :ctl_lsq_dbg_int_en] => :ctl_lsq_dbg_int_en
  port [:dcc, :ctl_lsq_ldp_idle] => :ctl_lsq_ldp_idle
  port [:dcc, :ctl_lsq_rv1_dir_rd_val] => :ctl_lsq_rv1_dir_rd_val
  port [:dcc, :dcc_dec_arr_rd_rv1_val] => :dcc_dec_arr_rd_rv1_val
  port [:dcc, :dcc_dec_arr_rd_congr_cl] => :dcc_dec_arr_rd_congr_cl
  port [:dcc, :dcc_dec_stq3_mftgpr_val] => :dcc_dec_stq3_mftgpr_val
  port [:dcc, :dcc_dec_stq5_mftgpr_val] => :dcc_dec_stq5_mftgpr_val
  port [:dcc, :lq_xu_spr_xucr0_cul] => :lq_xu_spr_xucr0_cul
  port [:dcc, :dcc_dir_spr_xucr2_rmt] => :dcc_dir_spr_xucr2_rmt
  port :spr_dcc_spr_xudbg0_exec => [:dcc, :spr_dcc_spr_xudbg0_exec]
  port :spr_dcc_spr_xudbg0_tid => [:dcc, :spr_dcc_spr_xudbg0_tid]
  port :spr_dcc_spr_xudbg0_way => [:dcc, :spr_dcc_spr_xudbg0_way]
  port :spr_dcc_spr_xudbg0_row => [:dcc, :spr_dcc_spr_xudbg0_row]
  port [:dcc, :dcc_spr_spr_xudbg0_done] => :dcc_spr_spr_xudbg0_done
  port [:dcc, :dcc_spr_spr_xudbg1_valid] => :dcc_spr_spr_xudbg1_valid
  port [:dcc, :dcc_spr_spr_xudbg1_watch] => :dcc_spr_spr_xudbg1_watch
  port [:dcc, :dcc_spr_spr_xudbg1_parity] => :dcc_spr_spr_xudbg1_parity
  port [:dcc, :dcc_spr_spr_xudbg1_lru] => :dcc_spr_spr_xudbg1_lru
  port [:dcc, :dcc_spr_spr_xudbg1_lock] => :dcc_spr_spr_xudbg1_lock
  port [:dcc, :dcc_spr_spr_xudbg2_tag] => :dcc_spr_spr_xudbg2_tag
  port :spr_dcc_spr_xucr2_rmt => [:dcc, :spr_dcc_spr_xucr2_rmt]
  port :spr_dcc_spr_lsucr0_clchk => [:dcc, :spr_dcc_spr_lsucr0_clchk]
  port :spr_dcc_spr_acop_ct => [:dcc, :spr_dcc_spr_acop_ct]
  port :spr_dcc_spr_hacop_ct => [:dcc, :spr_dcc_spr_hacop_ct]
  port :spr_derat_epsc_epr => [:dcc, :spr_dcc_epsc_epr]
  port :spr_derat_epsc_eas => [:dcc, :spr_dcc_epsc_eas]
  port :spr_derat_epsc_egs => [:dcc, :spr_dcc_epsc_egs]
  port :spr_derat_epsc_elpid => [:dcc, :spr_dcc_epsc_elpid]
  port :spr_derat_epsc_epid => [:dcc, :spr_dcc_epsc_epid]
  port [:dcc, :dcc_dir_ex2_binv_val] => :dcc_dir_ex2_binv_val
  port [:dcc, :stq4_dcarr_wren] => :stq4_dcarr_wren
  port [:dcc, :dcc_byp_ram_sel] => :dcc_byp_ram_sel
  port [:dcc, :dcc_dec_ex5_wren] => :dcc_dec_ex5_wren
  port [:dcc, :lq_xu_ex5_abort] => :lq_xu_ex5_abort
  port [:dcc, :lq_xu_gpr_ex5_wa] => :lq_xu_gpr_ex5_wa
  port [:dcc, :lq_rv_gpr_ex6_wa] => :lq_rv_gpr_ex6_wa
  port [:dcc, :lq_xu_axu_rel_we] => :lq_xu_axu_rel_we
  port [:dcc, :lq_xu_gpr_rel_we] => :lq_xu_gpr_rel_we
  port [:dcc, :lq_xu_gpr_rel_wa] => :lq_xu_gpr_rel_wa
  port [:dcc, :lq_rv_gpr_rel_we] => :lq_rv_gpr_rel_we
  port [:dcc, :lq_rv_gpr_rel_wa] => :lq_rv_gpr_rel_wa
  port [:dcc, :lq_xu_cr_ex5_we] => :lq_xu_cr_ex5_we
  port [:dcc, :lq_xu_cr_ex5_wa] => :lq_xu_cr_ex5_wa
  port [:dcc, :lq_xu_ex5_cr] => :lq_xu_ex5_cr
  port [:dcc, :lq_xu_axu_ex4_addr] => :lq_xu_axu_ex4_addr
  port [:dcc, :lq_xu_axu_ex5_we] => :lq_xu_axu_ex5_we
  port [:dcc, :lq_xu_axu_ex5_le] => :lq_xu_axu_ex5_le
  port [:dcc, :lq_rv_itag1_vld] => :lq_rv_itag1_vld
  port [:dcc, :lq_rv_itag1] => :lq_rv_itag1
  port [:dcc, :lq_rv_itag1_restart] => :lq_rv_itag1_restart
  port [:dcc, :lq_rv_itag1_abort] => :lq_rv_itag1_abort
  port [:dcc, :lq_rv_itag1_hold] => :lq_rv_itag1_hold
  port [:dcc, :lq_rv_itag1_cord] => :lq_rv_itag1_cord
  port [:dcc, :lq_rv_clr_hold] => :lq_rv_clr_hold
  port [:dcc, :dcc_dec_hold_all] => :dcc_dec_hold_all
  port [:dcc, :lq0_iu_execute_vld] => :lq0_iu_execute_vld
  port [:dcc, :lq0_iu_recirc_val] => :lq0_iu_recirc_val
  port [:dcc, :lq0_iu_itag] => :lq0_iu_itag
  port [:dcc, :lq0_iu_flush2ucode] => :lq0_iu_flush2ucode
  port [:dcc, :lq0_iu_flush2ucode_type] => :lq0_iu_flush2ucode_type
  port [:dcc, :lq0_iu_exception_val] => :lq0_iu_exception_val
  port [:dcc, :lq0_iu_exception] => :lq0_iu_exception
  port [:dcc, :lq0_iu_dear_val] => :lq0_iu_dear_val
  port [:dcc, :lq0_iu_n_flush] => :lq0_iu_n_flush
  port [:dcc, :lq0_iu_np1_flush] => :lq0_iu_np1_flush
  port [:dcc, :lq0_iu_dacr_type] => :lq0_iu_dacr_type
  port [:dcc, :lq0_iu_dacrw] => :lq0_iu_dacrw
  port [:dcc, :lq0_iu_instr] => :lq0_iu_instr
  port [:dcc, :lq0_iu_eff_addr] => :lq0_iu_eff_addr
  port [:dcc, :dcc_pf_ex5_eff_addr] => :dcc_pf_ex5_eff_addr
  port [:dcc, :dcc_pf_ex5_req_val_4pf] => :dcc_pf_ex5_req_val_4pf
  port [:dcc, :dcc_pf_ex5_act] => :dcc_pf_ex5_act
  port [:dcc, :dcc_pf_ex5_thrd_id] => :dcc_pf_ex5_thrd_id
  port [:dcc, :dcc_pf_ex5_loadmiss] => :dcc_pf_ex5_loadmiss
  port [:dcc, :dcc_pf_ex5_itag] => :dcc_pf_ex5_itag
  port [:dcc, :lq_pc_err_derat_parity] => :lq_pc_err_derat_parity
  port [:dcc, :lq_pc_err_dir_ldp_parity] => :lq_pc_err_dir_ldp_parity
  port [:dcc, :lq_pc_err_dir_stp_parity] => :lq_pc_err_dir_stp_parity
  port [:dcc, :lq_pc_err_dcache_parity] => :lq_pc_err_dcache_parity
  port [:dcc, :lq_pc_err_derat_multihit] => :lq_pc_err_derat_multihit
  port [:dcc, :lq_pc_err_dir_ldp_multihit] => :lq_pc_err_dir_ldp_multihit
  port [:dcc, :lq_pc_err_dir_stp_multihit] => :lq_pc_err_dir_stp_multihit
  port :pc_lq_ram_active => [:dcc, :pc_lq_ram_active]
  port [:dcc, :lq_pc_ram_data_val] => :lq_pc_ram_data_val
  port [:dcc, :ctl_perv_ex6_perf_events] => :ctl_perv_ex6_perf_events
  port [:dcc, :ctl_perv_stq4_perf_events] => :ctl_perv_stq4_perf_events
  port [:dcc, :dcc_dir_ex2_stg_act] => :dcc_dir_ex2_stg_act
  port [:dcc, :dcc_dir_ex3_stg_act] => :dcc_dir_ex3_stg_act
  port [:dcc, :dcc_dir_ex4_stg_act] => :dcc_dir_ex4_stg_act
  port [:dcc, :dcc_dir_ex5_stg_act] => :dcc_dir_ex5_stg_act
  port [:dcc, :dcc_dir_stq1_stg_act] => :dcc_dir_stq1_stg_act
  port [:dcc, :dcc_dir_stq2_stg_act] => :dcc_dir_stq2_stg_act
  port [:dcc, :dcc_dir_stq3_stg_act] => :dcc_dir_stq3_stg_act
  port [:dcc, :dcc_dir_stq4_stg_act] => :dcc_dir_stq4_stg_act
  port [:dcc, :dcc_dir_stq5_stg_act] => :dcc_dir_stq5_stg_act
  port [:dcc, :dcc_dir_binv2_ex2_stg_act] => :dcc_dir_binv2_ex2_stg_act
  port [:dcc, :dcc_dir_binv3_ex3_stg_act] => :dcc_dir_binv3_ex3_stg_act
  port [:dcc, :dcc_dir_binv4_ex4_stg_act] => :dcc_dir_binv4_ex4_stg_act
  port [:dcc, :dcc_dir_binv5_ex5_stg_act] => :dcc_dir_binv5_ex5_stg_act
  port [:dcc, :dcc_dir_binv6_ex6_stg_act] => :dcc_dir_binv6_ex6_stg_act
  port :vdd => [:dcc, :vdd]
  port :gnd => [:dcc, :gnd]
  port :clk => [:dcc, :clk]
  port :rst => [:dcc, :rst]
  port :sg_0 => [:dcc, :sg_0]
  port :func_sl_thold_0_b => [:dcc, :func_sl_thold_0_b]
  port :func_sl_force => [:dcc, :func_sl_force]
  port :func_nsl_thold_0_b => [:dcc, :func_nsl_thold_0_b]
  port :func_nsl_force => [:dcc, :func_nsl_force]
  port :func_slp_sl_thold_0_b => [:dcc, :func_slp_sl_thold_0_b]
  port :func_slp_sl_force => [:dcc, :func_slp_sl_force]
  port :func_slp_nsl_thold_0_b => [:dcc, :func_slp_nsl_thold_0_b]
  port :func_slp_nsl_force => [:dcc, :func_slp_nsl_force]
  port :d_mode_dc => [:dcc, :d_mode_dc]
  port :dcc_delay_lclkr_dc => [:dcc, :delay_lclkr_dc]
  port :dcc_mpw1_dc_b => [:dcc, :mpw1_dc_b]
  port :mpw2_dc_b => [:dcc, :mpw2_dc_b]
  port :dcc_scan_in => [:dcc, :scan_in]
  port [:dcc, :scan_out] => :dcc_scan_out

  instance :spr, LqSpr
  port :clk => [:spr, :clk]
  port :rst => [:spr, :rst]
  port :d_mode_dc => [:spr, :d_mode_dc]
  port :spr_delay_lclkr_dc => [:spr, :delay_lclkr_dc]
  port :spr_mpw1_dc_b => [:spr, :mpw1_dc_b]
  port :mpw2_dc_b => [:spr, :mpw2_dc_b]
  port :cfg_sl_force => [:spr, :ccfg_sl_force]
  port :cfg_sl_thold_0_b => [:spr, :ccfg_sl_thold_0_b]
  port :func_sl_force => [:spr, :func_sl_force]
  port :func_sl_thold_0_b => [:spr, :func_sl_thold_0_b]
  port :func_nsl_force => [:spr, :func_nsl_force]
  port :func_nsl_thold_0_b => [:spr, :func_nsl_thold_0_b]
  port :sg_0 => [:spr, :sg_0]
  port :spr_scan_in => [:spr, :scan_in]
  port [:spr, :scan_out] => :spr_pf_func_scan
  port :ccfg_scan_in => [:spr, :ccfg_scan_in]
  port [:spr, :ccfg_scan_out] => :spr_derat_cfg_scan
  port :iu_lq_cp_flush => [:spr, :flush]
  port :dec_spr_ex1_valid => [:spr, :ex1_valid]
  port :dcc_spr_ex3_data_val => [:spr, :ex3_data_val]
  port :dcc_spr_ex3_eff_addr => [:spr, :ex3_eff_addr]
  port :slowspr_val_in => [:spr, :slowspr_val_in]
  port :slowspr_rw_in => [:spr, :slowspr_rw_in]
  port :slowspr_etid_in => [:spr, :slowspr_etid_in]
  port :slowspr_addr_in => [:spr, :slowspr_addr_in]
  port :slowspr_data_in => [:spr, :slowspr_data_in]
  port :slowspr_done_in => [:spr, :slowspr_done_in]
  port [:spr, :slowspr_val_out] => :slowspr_val_out
  port [:spr, :slowspr_rw_out] => :slowspr_rw_out
  port [:spr, :slowspr_etid_out] => :slowspr_etid_out
  port [:spr, :slowspr_addr_out] => :slowspr_addr_out
  port [:spr, :slowspr_data_out] => :slowspr_data_out
  port [:spr, :slowspr_done_out] => :slowspr_done_out
  port :dec_ex2_is_any_load_dac => [:spr, :ex2_is_any_load_dac]
  port :dec_ex2_is_any_store_dac => [:spr, :ex2_is_any_store_dac]
  port [:spr, :spr_dcc_ex4_dvc1_en] => :spr_dcc_ex4_dvc1_en
  port [:spr, :spr_dcc_ex4_dvc2_en] => :spr_dcc_ex4_dvc2_en
  port [:spr, :spr_dcc_ex4_dacrw1_cmpr] => :spr_dcc_ex4_dacrw1_cmpr
  port [:spr, :spr_dcc_ex4_dacrw2_cmpr] => :spr_dcc_ex4_dacrw2_cmpr
  port [:spr, :spr_dcc_ex4_dacrw3_cmpr] => :spr_dcc_ex4_dacrw3_cmpr
  port [:spr, :spr_dcc_ex4_dacrw4_cmpr] => :spr_dcc_ex4_dacrw4_cmpr
  port :xu_lq_spr_msr_pr => [:spr, :spr_msr_pr]
  port :xu_lq_spr_msr_gs => [:spr, :spr_msr_gs]
  port :xu_lq_spr_msr_ds => [:spr, :spr_msr_ds]
  port :xu_lq_spr_dbcr0_dac1 => [:spr, :spr_dbcr0_dac1]
  port :xu_lq_spr_dbcr0_dac2 => [:spr, :spr_dbcr0_dac2]
  port :xu_lq_spr_dbcr0_dac3 => [:spr, :spr_dbcr0_dac3]
  port :xu_lq_spr_dbcr0_dac4 => [:spr, :spr_dbcr0_dac4]
  port [:spr, :spr_xudbg0_exec] => :spr_dcc_spr_xudbg0_exec
  port [:spr, :spr_xudbg0_tid] => :spr_dcc_spr_xudbg0_tid
  port :dcc_spr_spr_xudbg0_done => [:spr, :spr_xudbg0_done]
  port :dcc_spr_spr_xudbg1_valid => [:spr, :spr_xudbg1_valid]
  port :dcc_spr_spr_xudbg1_watch => [:spr, :spr_xudbg1_watch]
  port :dcc_spr_spr_xudbg1_parity => [:spr, :spr_xudbg1_parity]
  port :dcc_spr_spr_xudbg1_lru => [:spr, :spr_xudbg1_lru]
  port :dcc_spr_spr_xudbg1_lock => [:spr, :spr_xudbg1_lock]
  port :dcc_spr_spr_xudbg2_tag => [:spr, :spr_xudbg2_tag]
  port [:spr, :spr_dbcr2_dvc1be] => :spr_dbcr2_dvc1be
  port [:spr, :spr_dbcr2_dvc2be] => :spr_dbcr2_dvc2be
  port [:spr, :spr_dbcr2_dvc1m] => :spr_dbcr2_dvc1m
  port [:spr, :spr_dbcr2_dvc2m] => :spr_dbcr2_dvc2m
  port [:spr, :spr_epsc_wr] => :spr_derat_epsc_wr
  port [:spr, :spr_eplc_wr] => :spr_derat_eplc_wr
  port [:spr, :spr_pesr] => :spr_pf_spr_pesr
  port [:spr, :spr_dvc1] => :spr_dvc1_dbg
  port [:spr, :spr_dvc2] => :spr_dvc2_dbg
  port [:spr, :spr_lesr1_muxseleb0] => :spr_lesr1_muxseleb0
  port [:spr, :spr_lesr1_muxseleb1] => :spr_lesr1_muxseleb1
  port [:spr, :spr_lesr1_muxseleb2] => :spr_lesr1_muxseleb2
  port [:spr, :spr_lesr1_muxseleb3] => :spr_lesr1_muxseleb3
  port [:spr, :spr_lesr2_muxseleb4] => :spr_lesr2_muxseleb4
  port [:spr, :spr_lesr2_muxseleb5] => :spr_lesr2_muxseleb5
  port [:spr, :spr_lesr2_muxseleb6] => :spr_lesr2_muxseleb6
  port [:spr, :spr_lesr2_muxseleb7] => :spr_lesr2_muxseleb7
  port [:spr, :spr_lsucr0_lca] => :ctl_lsq_spr_lsucr0_lca
  port [:spr, :spr_lsucr0_sca] => :ctl_lsq_spr_lsucr0_sca
  port [:spr, :spr_lsucr0_lge] => :ctl_lsq_spr_lsucr0_lge
  port [:spr, :spr_lsucr0_b2b] => :ctl_lsq_spr_lsucr0_b2b
  port [:spr, :spr_lsucr0_dfwd] => :ctl_lsq_spr_lsucr0_dfwd
  port [:spr, :spr_lsucr0_clchk] => :spr_dcc_spr_lsucr0_clchk
  port [:spr, :spr_lsucr0_ford] => :ctl_lsq_spr_lsucr0_ford
  port [:spr, :spr_xucr2_rmt3] => :spr_spr_xucr2_rmt3
  port [:spr, :spr_xucr2_rmt2] => :spr_spr_xucr2_rmt2
  port [:spr, :spr_xucr2_rmt1] => :spr_spr_xucr2_rmt1
  port [:spr, :spr_xucr2_rmt0] => :spr_spr_xucr2_rmt0
  port [:spr, :spr_xudbg0_way] => :spr_dcc_spr_xudbg0_way
  port [:spr, :spr_xudbg0_row] => :spr_dcc_spr_xudbg0_row
  port [:spr, :spr_acop_ct] => :spr_dcc_spr_acop_ct
  port [:spr, :spr_dbcr3_ivc] => :lq_iu_spr_dbcr3_ivc
  port [:spr, :spr_dscr_lsd] => :spr_pf_spr_dscr_lsd
  port [:spr, :spr_dscr_snse] => :spr_pf_spr_dscr_snse
  port [:spr, :spr_dscr_sse] => :spr_pf_spr_dscr_sse
  port [:spr, :spr_dscr_dpfd] => :spr_pf_spr_dscr_dpfd
  port [:spr, :spr_eplc_epr] => :spr_derat_eplc_epr
  port [:spr, :spr_eplc_eas] => :spr_derat_eplc_eas
  port [:spr, :spr_eplc_egs] => :spr_derat_eplc_egs
  port [:spr, :spr_eplc_elpid] => :spr_derat_eplc_elpid
  port [:spr, :spr_eplc_epid] => :spr_derat_eplc_epid
  port [:spr, :spr_epsc_epr] => :spr_derat_epsc_epr
  port [:spr, :spr_epsc_eas] => :spr_derat_epsc_eas
  port [:spr, :spr_epsc_egs] => :spr_derat_epsc_egs
  port [:spr, :spr_epsc_elpid] => :spr_derat_epsc_elpid
  port [:spr, :spr_epsc_epid] => :spr_derat_epsc_epid
  port [:spr, :spr_hacop_ct] => :spr_dcc_spr_hacop_ct
  port :vdd => [:spr, :vdd]
  port :gnd => [:spr, :gnd]

  instance :dir, LqDir
  port :dcc_dir_ex2_stg_act => [:dir, :dcc_dir_ex2_stg_act]
  port :dcc_dir_ex3_stg_act => [:dir, :dcc_dir_ex3_stg_act]
  port :dcc_dir_ex4_stg_act => [:dir, :dcc_dir_ex4_stg_act]
  port :dcc_dir_ex5_stg_act => [:dir, :dcc_dir_ex5_stg_act]
  port :dcc_dir_stq1_stg_act => [:dir, :dcc_dir_stq1_stg_act]
  port :dcc_dir_stq2_stg_act => [:dir, :dcc_dir_stq2_stg_act]
  port :dcc_dir_stq3_stg_act => [:dir, :dcc_dir_stq3_stg_act]
  port :dcc_dir_stq4_stg_act => [:dir, :dcc_dir_stq4_stg_act]
  port :dcc_dir_stq5_stg_act => [:dir, :dcc_dir_stq5_stg_act]
  port :dcc_dir_binv2_ex2_stg_act => [:dir, :dcc_dir_binv2_ex2_stg_act]
  port :dcc_dir_binv3_ex3_stg_act => [:dir, :dcc_dir_binv3_ex3_stg_act]
  port :dcc_dir_binv4_ex4_stg_act => [:dir, :dcc_dir_binv4_ex4_stg_act]
  port :dcc_dir_binv5_ex5_stg_act => [:dir, :dcc_dir_binv5_ex5_stg_act]
  port :dcc_dir_binv6_ex6_stg_act => [:dir, :dcc_dir_binv6_ex6_stg_act]
  port :byp_dir_ex2_rs1 => [:dir, :byp_dir_ex2_rs1]
  port :byp_dir_ex2_rs2 => [:dir, :byp_dir_ex2_rs2]
  port :dcc_dir_ex2_64bit_agen => [:dir, :dcc_dir_ex2_64bit_agen]
  port :pc_lq_inj_dcachedir_ldp_parity => [:dir, :pc_lq_inj_dcachedir_ldp_parity]
  port :pc_lq_inj_dcachedir_ldp_multihit => [:dir, :pc_lq_inj_dcachedir_ldp_multihit]
  port :pc_lq_inj_dcachedir_stp_parity => [:dir, :pc_lq_inj_dcachedir_stp_parity]
  port :pc_lq_inj_dcachedir_stp_multihit => [:dir, :pc_lq_inj_dcachedir_stp_multihit]
  port :dcc_dir_ex2_binv_val => [:dir, :dcc_dir_ex2_binv_val]
  port :dcc_dir_ex2_thrd_id => [:dir, :dcc_dir_ex2_thrd_id]
  port :dcc_dir_ex3_cache_acc => [:dir, :dcc_dir_ex3_cache_acc]
  port :dcc_dir_ex3_pfetch_val => [:dir, :dcc_dir_ex3_pfetch_val]
  port :dcc_dir_ex3_lru_upd => [:dir, :dcc_dir_ex3_lru_upd]
  port :dcc_dir_ex3_lock_set => [:dir, :dcc_dir_ex3_lock_set]
  port :dcc_dir_ex3_th_c => [:dir, :dcc_dir_ex3_th_c]
  port :dcc_dir_ex3_watch_set => [:dir, :dcc_dir_ex3_watch_set]
  port :dcc_dir_ex3_larx_val => [:dir, :dcc_dir_ex3_larx_val]
  port :dcc_dir_ex3_watch_chk => [:dir, :dcc_dir_ex3_watch_chk]
  port :dcc_dir_ex3_ddir_acc => [:dir, :dcc_dir_ex3_ddir_acc]
  port :dcc_dir_ex4_load_val => [:dir, :dcc_dir_ex4_load_val]
  port :dcc_dir_ex4_p_addr => [:dir, :dcc_dir_ex4_p_addr]
  port :dir_derat_dir_ex4_wimge_i => [:dir, :derat_dir_ex4_wimge_i]
  port :dcc_dir_stq6_store_val => [:dir, :dcc_dir_stq6_store_val]
  port :dat_ctl_dcarr_perr_way => [:dir, :dat_ctl_dcarr_perr_way]
  port :xu_lq_spr_xucr0_wlk => [:dir, :xu_lq_spr_xucr0_wlk]
  port :xu_lq_spr_xucr0_dcdis => [:dir, :xu_lq_spr_xucr0_dcdis]
  port :xu_lq_spr_xucr0_clfc => [:dir, :xu_lq_spr_xucr0_clfc]
  port :xu_lq_spr_xucr0_cls => [:dir, :xu_lq_spr_xucr0_cls]
  port :dcc_dir_spr_xucr2_rmt => [:dir, :dcc_dir_spr_xucr2_rmt]
  port :dcc_dir_ex2_frc_align16 => [:dir, :dcc_dir_ex2_frc_align16]
  port :dcc_dir_ex2_frc_align8 => [:dir, :dcc_dir_ex2_frc_align8]
  port :dcc_dir_ex2_frc_align4 => [:dir, :dcc_dir_ex2_frc_align4]
  port :dcc_dir_ex2_frc_align2 => [:dir, :dcc_dir_ex2_frc_align2]
  port :lsq_ctl_stq1_val => [:dir, :lsq_ctl_stq1_val]
  port :lsq_ctl_stq2_blk_req => [:dir, :lsq_ctl_stq2_blk_req]
  port :lsq_ctl_stq1_thrd_id => [:dir, :lsq_ctl_stq1_thrd_id]
  port :lsq_ctl_rel1_thrd_id => [:dir, :lsq_ctl_rel1_thrd_id]
  port :lsq_ctl_stq1_store_val => [:dir, :lsq_ctl_stq1_store_val]
  port :lsq_ctl_stq1_ci => [:dir, :lsq_ctl_stq1_ci]
  port :lsq_ctl_stq1_lock_clr => [:dir, :lsq_ctl_stq1_lock_clr]
  port :lsq_ctl_stq1_watch_clr => [:dir, :lsq_ctl_stq1_watch_clr]
  port :lsq_ctl_stq1_l_fld => [:dir, :lsq_ctl_stq1_l_fld]
  port :lsq_ctl_stq1_inval => [:dir, :lsq_ctl_stq1_inval]
  port :lsq_ctl_stq1_dci_val => [:dir, :lsq_ctl_stq1_dci_val]
  port :lsq_ctl_stq1_addr => [:dir, :lsq_ctl_stq1_addr]
  port :lsq_ctl_rel1_clr_val => [:dir, :lsq_ctl_rel1_clr_val]
  port :lsq_ctl_rel1_set_val => [:dir, :lsq_ctl_rel1_set_val]
  port :lsq_ctl_rel1_data_val => [:dir, :lsq_ctl_rel1_data_val]
  port :lsq_ctl_rel1_back_inv => [:dir, :lsq_ctl_rel1_back_inv]
  port :lsq_ctl_rel2_blk_req => [:dir, :lsq_ctl_rel2_blk_req]
  port :lsq_ctl_rel1_tag => [:dir, :lsq_ctl_rel1_tag]
  port :lsq_ctl_rel1_classid => [:dir, :lsq_ctl_rel1_classid]
  port :lsq_ctl_rel1_lock_set => [:dir, :lsq_ctl_rel1_lock_set]
  port :lsq_ctl_rel1_watch_set => [:dir, :lsq_ctl_rel1_watch_set]
  port :lsq_ctl_rel2_upd_val => [:dir, :lsq_ctl_rel2_upd_val]
  port :lsq_ctl_rel3_l1dump_val => [:dir, :lsq_ctl_rel3_l1dump_val]
  port :lsq_ctl_rel3_clr_relq => [:dir, :lsq_ctl_rel3_clr_relq]
  port [:dir, :ctl_lsq_stq4_perr_reject] => :ctl_lsq_stq4_perr_reject
  port [:dir, :ctl_dat_stq5_way_perr_inval] => :ctl_dat_stq5_way_perr_inval
  port :fgen_ex3_stg_flush => [:dir, :fgen_ex3_stg_flush]
  port :fgen_ex4_cp_flush => [:dir, :fgen_ex4_cp_flush]
  port :fgen_ex4_stg_flush => [:dir, :fgen_ex4_stg_flush]
  port :fgen_ex5_stg_flush => [:dir, :fgen_ex5_stg_flush]
  port [:dir, :dir_arr_rd_addr0_01] => :dir_arr_rd_addr0_01
  port [:dir, :dir_arr_rd_addr0_23] => :dir_arr_rd_addr0_23
  port [:dir, :dir_arr_rd_addr0_45] => :dir_arr_rd_addr0_45
  port [:dir, :dir_arr_rd_addr0_67] => :dir_arr_rd_addr0_67
  port :dir_arr_rd_data0 => [:dir, :dir_arr_rd_data0]
  port :dir_arr_rd_data1 => [:dir, :dir_arr_rd_data1]
  port [:dir, :dir_arr_wr_enable] => :dir_arr_wr_enable_int
  port [:dir, :dir_arr_wr_way] => :dir_arr_wr_way_int
  port [:dir, :dir_arr_wr_addr] => :dir_arr_wr_addr_int
  port [:dir, :dir_arr_wr_data] => :dir_arr_wr_data_int
  port [:dir, :dir_dcc_ex2_eff_addr] => :dir_dcc_ex2_eff_addr
  port [:dir, :dir_derat_ex2_eff_addr] => :dir_derat_ex2_eff_addr
  port [:dir, :dir_dcc_ex4_hit] => :dir_dcc_ex4_hit
  port [:dir, :dir_dcc_ex4_miss] => :dir_dcc_ex4_miss
  port [:dir, :ctl_dat_ex4_way_hit] => :ctl_dat_ex4_way_hit
  port [:dir, :dir_dcc_stq3_hit] => :dir_dcc_stq3_hit
  port [:dir, :dir_dcc_ex5_cr_rslt] => :dir_dcc_ex5_cr_rslt
  port [:dir, :ctl_perv_dir_perf_events] => :ctl_perv_dir_perf_events
  port [:dir, :dir_dcc_rel3_dcarr_upd] => :dir_dcc_rel3_dcarr_upd
  port [:dir, :dir_dec_rel3_dir_wr_val] => :dir_dec_rel3_dir_wr_val
  port [:dir, :dir_dec_rel3_dir_wr_addr] => :dir_dec_rel3_dir_wr_addr
  port [:dir, :stq4_dcarr_way_en] => :stq4_dcarr_way_en
  port [:dir, :lq_xu_spr_xucr0_cslc_xuop] => :lq_xu_spr_xucr0_cslc_xuop
  port [:dir, :lq_xu_spr_xucr0_cslc_binv] => :lq_xu_spr_xucr0_cslc_binv
  port [:dir, :lq_xu_spr_xucr0_clo] => :lq_xu_spr_xucr0_clo
  port [:dir, :dir_dcc_ex4_way_tag_a] => :dir_dcc_ex4_way_tag_a
  port [:dir, :dir_dcc_ex4_way_tag_b] => :dir_dcc_ex4_way_tag_b
  port [:dir, :dir_dcc_ex4_way_tag_c] => :dir_dcc_ex4_way_tag_c
  port [:dir, :dir_dcc_ex4_way_tag_d] => :dir_dcc_ex4_way_tag_d
  port [:dir, :dir_dcc_ex4_way_tag_e] => :dir_dcc_ex4_way_tag_e
  port [:dir, :dir_dcc_ex4_way_tag_f] => :dir_dcc_ex4_way_tag_f
  port [:dir, :dir_dcc_ex4_way_tag_g] => :dir_dcc_ex4_way_tag_g
  port [:dir, :dir_dcc_ex4_way_tag_h] => :dir_dcc_ex4_way_tag_h
  port [:dir, :dir_dcc_ex4_way_par_a] => :dir_dcc_ex4_way_par_a
  port [:dir, :dir_dcc_ex4_way_par_b] => :dir_dcc_ex4_way_par_b
  port [:dir, :dir_dcc_ex4_way_par_c] => :dir_dcc_ex4_way_par_c
  port [:dir, :dir_dcc_ex4_way_par_d] => :dir_dcc_ex4_way_par_d
  port [:dir, :dir_dcc_ex4_way_par_e] => :dir_dcc_ex4_way_par_e
  port [:dir, :dir_dcc_ex4_way_par_f] => :dir_dcc_ex4_way_par_f
  port [:dir, :dir_dcc_ex4_way_par_g] => :dir_dcc_ex4_way_par_g
  port [:dir, :dir_dcc_ex4_way_par_h] => :dir_dcc_ex4_way_par_h
  port [:dir, :dir_dcc_ex5_way_a_dir] => :dir_dcc_ex5_way_a_dir
  port [:dir, :dir_dcc_ex5_way_b_dir] => :dir_dcc_ex5_way_b_dir
  port [:dir, :dir_dcc_ex5_way_c_dir] => :dir_dcc_ex5_way_c_dir
  port [:dir, :dir_dcc_ex5_way_d_dir] => :dir_dcc_ex5_way_d_dir
  port [:dir, :dir_dcc_ex5_way_e_dir] => :dir_dcc_ex5_way_e_dir
  port [:dir, :dir_dcc_ex5_way_f_dir] => :dir_dcc_ex5_way_f_dir
  port [:dir, :dir_dcc_ex5_way_g_dir] => :dir_dcc_ex5_way_g_dir
  port [:dir, :dir_dcc_ex5_way_h_dir] => :dir_dcc_ex5_way_h_dir
  port [:dir, :dir_dcc_ex5_dir_lru] => :dir_dcc_ex5_dir_lru
  port [:dir, :dir_dcc_ex4_set_rel_coll] => :dir_dcc_ex4_set_rel_coll
  port [:dir, :dir_dcc_ex4_byp_restart] => :dir_dcc_ex4_byp_restart
  port [:dir, :dir_dcc_ex5_dir_perr_det] => :dir_dcc_ex5_dir_perr_det
  port [:dir, :dir_dcc_ex5_dc_perr_det] => :dir_dcc_ex5_dc_perr_det
  port [:dir, :dir_dcc_ex5_dir_perr_flush] => :dir_dcc_ex5_dir_perr_flush
  port [:dir, :dir_dcc_ex5_dc_perr_flush] => :dir_dcc_ex5_dc_perr_flush
  port [:dir, :dir_dcc_ex5_multihit_det] => :dir_dcc_ex5_multihit_det
  port [:dir, :dir_dcc_ex5_multihit_flush] => :dir_dcc_ex5_multihit_flush
  port [:dir, :dir_dcc_stq4_dir_perr_det] => :dir_dcc_stq4_dir_perr_det
  port [:dir, :dir_dcc_stq4_multihit_det] => :dir_dcc_stq4_multihit_det
  port [:dir, :dir_dcc_ex5_stp_flush] => :dir_dcc_ex5_stp_flush
  port :vdd => [:dir, :vdd]
  port :gnd => [:dir, :gnd]
  port :clk => [:dir, :clk]
  port :rst => [:dir, :rst]
  port :sg_0 => [:dir, :sg_0]
  port :func_sl_thold_0_b => [:dir, :func_sl_thold_0_b]
  port :func_sl_force => [:dir, :func_sl_force]
  port :func_slp_sl_thold_0_b => [:dir, :func_slp_sl_thold_0_b]
  port :func_slp_sl_force => [:dir, :func_slp_sl_force]
  port :func_nsl_thold_0_b => [:dir, :func_nsl_thold_0_b]
  port :func_nsl_force => [:dir, :func_nsl_force]
  port :func_slp_nsl_thold_0_b => [:dir, :func_slp_nsl_thold_0_b]
  port :func_slp_nsl_force => [:dir, :func_slp_nsl_force]
  port :d_mode_dc => [:dir, :d_mode_dc]
  port :dir_delay_lclkr_dc => [:dir, :delay_lclkr_dc]
  port :dir_mpw1_dc_b => [:dir, :mpw1_dc_b]
  port :mpw2_dc_b => [:dir, :mpw2_dc_b]
  port :dir_func_scan_in => [:dir, :scan_in]
  port [:dir, :scan_out] => :dir_scan_out

  instance :dc32Kdir64B_arr, Tri64x348w1r1w
  port :gnd => [:dc32Kdir64B_arr, :gnd]
  port :vdd => [:dc32Kdir64B_arr, :vdd]
  port :vdd => [:dc32Kdir64B_arr, :vcs]
  port :clk => [:dc32Kdir64B_arr, :clk]
  port :rst => [:dc32Kdir64B_arr, :rst]
  port :dec_dir_ex2_dir_rd_act => [:dc32Kdir64B_arr, :rd_act]
  port :tiup => [:dc32Kdir64B_arr, :wr_act]
  port :sg_0 => [:dc32Kdir64B_arr, :sg_0]
  port :abst_slp_sl_thold_0 => [:dc32Kdir64B_arr, :abst_sl_thold_0]
  port :ary_slp_nsl_thold_0 => [:dc32Kdir64B_arr, :ary_nsl_thold_0]
  port :time_sl_thold_0 => [:dc32Kdir64B_arr, :time_sl_thold_0]
  port :repr_sl_thold_0 => [:dc32Kdir64B_arr, :repr_sl_thold_0]
  port :func_slp_sl_force => [:dc32Kdir64B_arr, :func_sl_force]
  port :func_slp_sl_thold_0_b => [:dc32Kdir64B_arr, :func_sl_thold_0_b]
  port :g8t_clkoff_dc_b => [:dc32Kdir64B_arr, :g8t_clkoff_dc_b]
  port :pc_lq_ccflush_dc => [:dc32Kdir64B_arr, :ccflush_dc]
  port :an_ac_scan_dis_dc_b => [:dc32Kdir64B_arr, :scan_dis_dc_b]
  port :an_ac_scan_diag_dc => [:dc32Kdir64B_arr, :scan_diag_dc]
  port :g8t_d_mode_dc => [:dc32Kdir64B_arr, :g8t_d_mode_dc]
  port :g8t_mpw1_dc_b => [:dc32Kdir64B_arr, :g8t_mpw1_dc_b]
  port :g8t_mpw2_dc_b => [:dc32Kdir64B_arr, :g8t_mpw2_dc_b]
  port :g8t_delay_lclkr_dc => [:dc32Kdir64B_arr, :g8t_delay_lclkr_dc]
  port :d_mode_dc => [:dc32Kdir64B_arr, :d_mode_dc]
  port :dc32Kdir64B_arr_mpw1_dc_b => [:dc32Kdir64B_arr, :mpw1_dc_b]
  port :mpw2_dc_b => [:dc32Kdir64B_arr, :mpw2_dc_b]
  port :dc32Kdir64B_arr_delay_lclkr_dc => [:dc32Kdir64B_arr, :delay_lclkr_dc]
  port :pc_lq_abist_g8t_wenb_q => [:dc32Kdir64B_arr, :wr_abst_act]
  port :pc_lq_abist_g8t1p_renb_0_q => [:dc32Kdir64B_arr, :rd0_abst_act]
  port :pc_lq_abist_di_0_q => [:dc32Kdir64B_arr, :abist_di]
  port :pc_lq_abist_g8t_bw_1_q => [:dc32Kdir64B_arr, :abist_bw_odd]
  port :pc_lq_abist_g8t_bw_0_q => [:dc32Kdir64B_arr, :abist_bw_even]
  port :pc_lq_abist_waddr_0_q => [:dc32Kdir64B_arr, :abist_wr_adr]
  port :pc_lq_abist_raddr_0_q => [:dc32Kdir64B_arr, :abist_rd0_adr]
  port :an_ac_lbist_ary_wrt_thru_dc => [:dc32Kdir64B_arr, :tc_lbist_ary_wrt_thru_dc]
  port :pc_lq_abist_ena_dc => [:dc32Kdir64B_arr, :abist_ena_1]
  port :pc_lq_abist_wl64_comp_ena_q => [:dc32Kdir64B_arr, :abist_g8t_rd0_comp_ena]
  port :pc_lq_abist_raw_dc_b => [:dc32Kdir64B_arr, :abist_raw_dc_b]
  port :pc_lq_abist_g8t_dcomp_q => [:dc32Kdir64B_arr, :obs0_abist_cmp]
  port :abst_scan_in_q => [:dc32Kdir64B_arr, :abst_scan_in]
  port :dc32Kdir64B_arr_time_scan_in => [:dc32Kdir64B_arr, :time_scan_in]
  port :dc32Kdir64B_arr_repr_scan_in => [:dc32Kdir64B_arr, :repr_scan_in]
  port :dc32Kdir64B_arr_func_scan_in => [:dc32Kdir64B_arr, :func_scan_in]
  port [:dc32Kdir64B_arr, :abst_scan_out] => :dc32Kdir64B_arr_abst_scan_out
  port [:dc32Kdir64B_arr, :time_scan_out] => :dc32Kdir64B_arr_time_scan_out
  port [:dc32Kdir64B_arr, :repr_scan_out] => :dc32Kdir64B_arr_repr_scan_out
  port [:dc32Kdir64B_arr, :func_scan_out] => :arr_func_scan_out
  port :bolt_sl_thold_0 => [:dc32Kdir64B_arr, :lcb_bolt_sl_thold_0]
  port :bo_enable_2 => [:dc32Kdir64B_arr, :pc_bo_enable_2]
  port :pc_lq_bo_reset => [:dc32Kdir64B_arr, :pc_bo_reset]
  port :pc_lq_bo_unload => [:dc32Kdir64B_arr, :pc_bo_unload]
  port :pc_lq_bo_repair => [:dc32Kdir64B_arr, :pc_bo_repair]
  port :pc_lq_bo_shdata => [:dc32Kdir64B_arr, :pc_bo_shdata]
  port :pc_lq_bo_select => [:dc32Kdir64B_arr, :pc_bo_select]
  port [:dc32Kdir64B_arr, :bo_pc_failout] => :lq_pc_bo_fail
  port [:dc32Kdir64B_arr, :bo_pc_diagloop] => :lq_pc_bo_diagout
  port :dc32Kdir64B_arr_tri_lcb_mpw1_dc_b => [:dc32Kdir64B_arr, :tri_lcb_mpw1_dc_b]
  port :mpw2_dc_b => [:dc32Kdir64B_arr, :tri_lcb_mpw2_dc_b]
  port :dc32Kdir64B_arr_tri_lcb_delay_lclkr_dc => [:dc32Kdir64B_arr, :tri_lcb_delay_lclkr_dc]
  port :clkoff_dc_b => [:dc32Kdir64B_arr, :tri_lcb_clkoff_dc_b]
  port :tidn => [:dc32Kdir64B_arr, :tri_lcb_act_dis_dc]
  port :dir_arr_wr_enable_int => [:dc32Kdir64B_arr, :write_enable]
  port :dir_arr_wr_way_int => [:dc32Kdir64B_arr, :way]
  port :dir_arr_wr_addr_int => [:dc32Kdir64B_arr, :addr_wr]
  port :dir_arr_wr_data_int => [:dc32Kdir64B_arr, :data_in]
  port :dir_arr_rd_addr0_01 => [:dc32Kdir64B_arr, :addr_rd_01]
  port :dir_arr_rd_addr0_23 => [:dc32Kdir64B_arr, :addr_rd_23]
  port :dir_arr_rd_addr0_45 => [:dc32Kdir64B_arr, :addr_rd_45]
  port :dir_arr_rd_addr0_67 => [:dc32Kdir64B_arr, :addr_rd_67]
  port [:dc32Kdir64B_arr, :data_out] => :dir_arr_rd_data0

  instance :derat, LqDerat
  port :gnd => [:derat, :gnd]
  port :vdd => [:derat, :vdd]
  port :vdd => [:derat, :vcs]
  port :clk => [:derat, :clk]
  port :rst => [:derat, :rst]
  port :pc_lq_init_reset => [:derat, :pc_xu_init_reset]
  port :pc_lq_ccflush_dc => [:derat, :pc_xu_ccflush_dc]
  port :an_ac_scan_dis_dc_b => [:derat, :tc_scan_dis_dc_b]
  port :an_ac_scan_diag_dc => [:derat, :tc_scan_diag_dc]
  port :an_ac_lbist_en_dc => [:derat, :tc_lbist_en_dc]
  port :an_ac_atpg_en_dc => [:derat, :an_ac_atpg_en_dc]
  port :an_ac_grffence_en_dc => [:derat, :an_ac_grffence_en_dc]
  port :d_mode_dc => [:derat, :lcb_d_mode_dc]
  port :clkoff_dc_b => [:derat, :lcb_clkoff_dc_b]
  port :tidn => [:derat, :lcb_act_dis_dc]
  port :mpw1_dc_b => [:derat, :lcb_mpw1_dc_b]
  port :mpw2_dc_b => [:derat, :lcb_mpw2_dc_b]
  port :delay_lclkr_dc => [:derat, :lcb_delay_lclkr_dc]
  port :func_sl_thold_2 => [:derat, :pc_func_sl_thold_2]
  port :func_slp_sl_thold_2 => [:derat, :pc_func_slp_sl_thold_2]
  port :func_slp_nsl_thold_2 => [:derat, :pc_func_slp_nsl_thold_2]
  port :cfg_slp_sl_thold_2 => [:derat, :pc_cfg_slp_sl_thold_2]
  port :regf_slp_sl_thold_2 => [:derat, :pc_regf_slp_sl_thold_2]
  port :time_sl_thold_2 => [:derat, :pc_time_sl_thold_2]
  port :sg_2 => [:derat, :pc_sg_2]
  port :fce_2 => [:derat, :pc_fce_2]
  port :cam_clkoff_dc_b => [:derat, :cam_clkoff_dc_b]
  port :cam_act_dis_dc => [:derat, :cam_act_dis_dc]
  port :cam_d_mode_dc => [:derat, :cam_d_mode_dc]
  port :cam_delay_lclkr_dc => [:derat, :cam_delay_lclkr_dc]
  port :cam_mpw1_dc_b => [:derat, :cam_mpw1_dc_b]
  port :cam_mpw2_dc_b => [:derat, :cam_mpw2_dc_b]
  port :derat_ac_func_scan_in => [:derat, :ac_func_scan_in]
  port [:derat, :ac_func_scan_out] => :derat_ac_func_scan_out
  port :spr_derat_cfg_scan => [:derat, :ac_ccfg_scan_in]
  port [:derat, :ac_ccfg_scan_out] => :ccfg_scan_out_int
  port :derat_time_scan_in => [:derat, :time_scan_in]
  port [:derat, :time_scan_out] => :derat_time_scan_out
  port :regf_scan_in_q => [:derat, :regf_scan_in]
  port [:derat, :regf_scan_out] => :regf_scan_out_int
  port :dec_derat_ex1_derat_act => [:derat, :dec_derat_ex1_derat_act]
  port :dec_derat_ex0_val => [:derat, :dec_derat_ex0_val]
  port :dec_derat_ex0_is_extload => [:derat, :dec_derat_ex0_is_extload]
  port :dec_derat_ex0_is_extstore => [:derat, :dec_derat_ex0_is_extstore]
  port :dec_dcc_ex1_itag => [:derat, :dec_derat_ex1_itag]
  port :dec_derat_ex1_pfetch_val => [:derat, :dec_derat_ex1_pfetch_val]
  port :dec_derat_ex1_is_load => [:derat, :dec_derat_ex1_is_load]
  port :dec_derat_ex1_is_store => [:derat, :dec_derat_ex1_is_store]
  port :dec_derat_ex1_is_touch => [:derat, :dec_derat_ex1_is_touch]
  port :dec_dcc_ex1_icbtls_instr => [:derat, :dec_derat_ex1_icbtls_instr]
  port :dec_dcc_ex1_icblc_instr => [:derat, :dec_derat_ex1_icblc_instr]
  port :dec_derat_ex1_ra_eq_ea => [:derat, :dec_derat_ex1_ra_eq_ea]
  port :dec_derat_ex1_byte_rev => [:derat, :dec_derat_ex1_byte_rev]
  port :byp_ex2_req_aborted => [:derat, :byp_derat_ex2_req_aborted]
  port :dcc_derat_ex3_strg_noop => [:derat, :dcc_derat_ex3_strg_noop]
  port :dcc_derat_ex5_blk_tlb_req => [:derat, :dcc_derat_ex5_blk_tlb_req]
  port :dcc_derat_ex6_cplt => [:derat, :dcc_derat_ex6_cplt]
  port :dcc_derat_ex6_cplt_itag => [:derat, :dcc_derat_ex6_cplt_itag]
  port :dir_derat_ex2_eff_addr => [:derat, :dir_derat_ex2_epn_arr]
  port :derat_dir_derat_ex2_epn_nonarr => [:derat, :dir_derat_ex2_epn_nonarr]
  port :iu_lq_recirc_val => [:derat, :iu_lq_recirc_val]
  port :iu_lq_cp_next_itag => [:derat, :iu_lq_cp_next_itag]
  port :lsq_ctl_oldest_tid => [:derat, :lsq_ctl_oldest_tid]
  port :lsq_ctl_oldest_itag => [:derat, :lsq_ctl_oldest_itag]
  port [:derat, :derat_dcc_ex4_restart] => :derat_dcc_ex4_restart
  port [:derat, :derat_dcc_ex4_setHold] => :derat_dcc_ex4_setHold
  port [:derat, :derat_dcc_clr_hold] => :derat_dcc_clr_hold
  port [:derat, :derat_dcc_emq_idle] => :derat_dcc_emq_idle
  port :xu_lq_act => [:derat, :xu_lq_act]
  port :xu_lq_val => [:derat, :xu_lq_val]
  port :xu_lq_is_eratre => [:derat, :xu_lq_is_eratre]
  port :xu_lq_is_eratwe => [:derat, :xu_lq_is_eratwe]
  port :xu_lq_is_eratsx => [:derat, :xu_lq_is_eratsx]
  port :xu_lq_is_eratilx => [:derat, :xu_lq_is_eratilx]
  port :xu_lq_ws => [:derat, :xu_lq_ws]
  port :xu_lq_ra_entry => [:derat, :xu_lq_ra_entry]
  port :xu_lq_rs_data => [:derat, :xu_lq_rs_data]
  port [:derat, :lq_xu_ex5_data] => :lq_xu_ex5_data
  port [:derat, :lq_xu_ord_par_err] => :lq_xu_ord_par_err
  port [:derat, :lq_xu_ord_read_done] => :lq_xu_ord_read_done
  port [:derat, :lq_xu_ord_write_done] => :lq_xu_ord_write_done
  port :iu_lq_isync => [:derat, :iu_lq_isync]
  port :iu_lq_csync => [:derat, :iu_lq_csync]
  port :mm_lq_rel_val => [:derat, :mm_derat_rel_val]
  port :mm_lq_rel_data => [:derat, :mm_derat_rel_data]
  port :mm_lq_rel_emq => [:derat, :mm_derat_rel_emq]
  port :mm_lq_itag => [:derat, :mm_lq_itag]
  port :mm_lq_tlb_miss => [:derat, :mm_lq_tlb_miss]
  port :mm_lq_tlb_inelig => [:derat, :mm_lq_tlb_inelig]
  port :mm_lq_pt_fault => [:derat, :mm_lq_pt_fault]
  port :mm_lq_lrat_miss => [:derat, :mm_lq_lrat_miss]
  port :mm_lq_tlb_multihit => [:derat, :mm_lq_tlb_multihit]
  port :mm_lq_tlb_par_err => [:derat, :mm_lq_tlb_par_err]
  port :mm_lq_lru_par_err => [:derat, :mm_lq_lru_par_err]
  port :lsq_ctl_rv0_back_inv => [:derat, :lsq_ctl_rv0_binv_val]
  port :mm_lq_snoop_coming => [:derat, :mm_lq_snoop_coming]
  port :mm_lq_snoop_val => [:derat, :mm_lq_snoop_val]
  port :mm_lq_snoop_attr => [:derat, :mm_lq_snoop_attr]
  port :mm_lq_snoop_vpn => [:derat, :mm_lq_snoop_vpn]
  port [:derat, :lq_mm_snoop_ack] => :lq_mm_snoop_ack
  port [:derat, :derat_dec_rv1_snoop_addr] => :derat_dec_rv1_snoop_addr
  port [:derat, :derat_rv1_snoop_val] => :derat_rv1_snoop_val
  port :iu_lq_cp_flush => [:derat, :iu_lq_cp_flush]
  port [:derat, :derat_dec_hole_all] => :derat_dec_hole_all
  port [:derat, :derat_dcc_ex3_e] => :derat_dcc_ex3_wimge_e
  port [:derat, :derat_dcc_ex3_itagHit] => :derat_dcc_ex3_itagHit
  port [:derat, :derat_dcc_ex4_rpn] => :derat_dcc_ex4_p_addr
  port [:derat, :derat_dcc_ex4_wimge] => :derat_dcc_ex4_wimge
  port [:derat, :derat_dcc_ex4_u] => :derat_dcc_ex4_usr_bits
  port [:derat, :derat_dcc_ex4_wlc] => :derat_dcc_ex4_wlc
  port [:derat, :derat_dcc_ex4_vf] => :derat_dcc_ex4_vf
  port [:derat, :derat_dcc_ex4_miss] => :derat_dcc_ex4_miss
  port [:derat, :derat_dcc_ex4_tlb_err] => :derat_dcc_ex4_tlb_err
  port [:derat, :derat_dcc_ex4_dsi] => :derat_dcc_ex4_dsi
  port [:derat, :derat_dcc_ex4_par_err_flush] => :derat_dcc_ex4_par_err_flush
  port [:derat, :derat_dcc_ex4_multihit_err_flush] => :derat_dcc_ex4_multihit_err_flush
  port [:derat, :derat_dcc_ex4_par_err_det] => :derat_dcc_ex4_par_err_det
  port [:derat, :derat_dcc_ex4_multihit_err_det] => :derat_dcc_ex4_multihit_err_det
  port [:derat, :derat_dcc_ex4_noop_touch] => :derat_dcc_ex4_noop_touch
  port [:derat, :derat_dcc_ex4_tlb_inelig] => :derat_dcc_ex4_tlb_inelig
  port [:derat, :derat_dcc_ex4_pt_fault] => :derat_dcc_ex4_pt_fault
  port [:derat, :derat_dcc_ex4_lrat_miss] => :derat_dcc_ex4_lrat_miss
  port [:derat, :derat_dcc_ex4_tlb_multihit] => :derat_dcc_ex4_tlb_multihit
  port [:derat, :derat_dcc_ex4_tlb_par_err] => :derat_dcc_ex4_tlb_par_err
  port [:derat, :derat_dcc_ex4_lru_par_err] => :derat_dcc_ex4_lru_par_err
  port [:derat, :derat_fir_par_err] => :derat_fir_par_err
  port [:derat, :derat_fir_multihit] => :derat_fir_multihit
  port [:derat, :lq_mm_req] => :lq_mm_req
  port [:derat, :lq_mm_req_nonspec] => :lq_mm_req_nonspec
  port [:derat, :lq_mm_req_itag] => :lq_mm_req_itag
  port [:derat, :lq_mm_req_epn] => :lq_mm_req_epn
  port [:derat, :lq_mm_thdid] => :lq_mm_thdid
  port [:derat, :lq_mm_req_emq] => :lq_mm_req_emq
  port [:derat, :lq_mm_ttype] => :lq_mm_ttype
  port [:derat, :lq_mm_state] => :lq_mm_state
  port [:derat, :lq_mm_lpid] => :lq_mm_lpid
  port [:derat, :lq_mm_tid] => :lq_mm_tid
  port [:derat, :lq_mm_perf_dtlb] => :lq_mm_perf_dtlb
  port [:derat, :lq_mm_mmucr0_we] => :lq_mm_mmucr0_we
  port [:derat, :lq_mm_mmucr0] => :lq_mm_mmucr0
  port [:derat, :lq_mm_mmucr1_we] => :lq_mm_mmucr1_we
  port [:derat, :lq_mm_mmucr1] => :lq_mm_mmucr1
  port :xu_lq_spr_xucr0_clkg_ctl => [:derat, :spr_xucr0_clkg_ctl_b1]
  port :xu_lq_spr_msr_gs => [:derat, :xu_lq_spr_msr_hv]
  port :xu_lq_spr_msr_pr => [:derat, :xu_lq_spr_msr_pr]
  port :xu_lq_spr_msr_ds => [:derat, :xu_lq_spr_msr_ds]
  port :xu_lq_spr_msr_cm => [:derat, :xu_lq_spr_msr_cm]
  port :xu_lq_spr_ccr2_notlb => [:derat, :xu_lq_spr_ccr2_notlb]
  port :xu_lq_spr_ccr2_dfrat => [:derat, :xu_lq_spr_ccr2_dfrat]
  port :xu_lq_spr_ccr2_dfratsc => [:derat, :xu_lq_spr_ccr2_dfratsc]
  port :xu_lq_spr_xucr4_mmu_mchk => [:derat, :xu_lq_spr_xucr4_mmu_mchk]
  port :spr_derat_eplc_wr => [:derat, :spr_derat_eplc_wr]
  port :spr_derat_eplc_epr => [:derat, :spr_derat_eplc_epr]
  port :spr_derat_eplc_eas => [:derat, :spr_derat_eplc_eas]
  port :spr_derat_eplc_egs => [:derat, :spr_derat_eplc_egs]
  port :spr_derat_eplc_elpid => [:derat, :spr_derat_eplc_elpid]
  port :spr_derat_eplc_epid => [:derat, :spr_derat_eplc_epid]
  port :spr_derat_epsc_wr => [:derat, :spr_derat_epsc_wr]
  port :spr_derat_epsc_epr => [:derat, :spr_derat_epsc_epr]
  port :spr_derat_epsc_eas => [:derat, :spr_derat_epsc_eas]
  port :spr_derat_epsc_egs => [:derat, :spr_derat_epsc_egs]
  port :spr_derat_epsc_elpid => [:derat, :spr_derat_epsc_elpid]
  port :spr_derat_epsc_epid => [:derat, :spr_derat_epsc_epid]
  port :mm_lq_pid => [:derat, :mm_lq_pid]
  port :mm_lq_mmucr0 => [:derat, :mm_lq_mmucr0]
  port :mm_lq_mmucr1 => [:derat, :mm_lq_mmucr1]
  port [:derat, :derat_xu_debug_group0] => :derat_xu_debug_group0
  port [:derat, :derat_xu_debug_group1] => :derat_xu_debug_group1
  port [:derat, :derat_xu_debug_group2] => :derat_xu_debug_group2
  port [:derat, :derat_xu_debug_group3] => :derat_xu_debug_group3

  instance :pf_pfetch, LqPfetch
  port :rv_lq_rv1_i0_vld => [:pf_pfetch, :rv_lq_rv1_i0_vld]
  port :rv_lq_rv1_i0_rte_lq => [:pf_pfetch, :rv_lq_rv1_i0_rte_lq]
  port :rv_lq_rv1_i0_isLoad => [:pf_pfetch, :rv_lq_rv1_i0_isLoad]
  port :rv_lq_rv1_i0_ifar => [:pf_pfetch, :rv_lq_rv1_i0_ifar]
  port :rv_lq_rv1_i0_itag => [:pf_pfetch, :rv_lq_rv1_i0_itag]
  port :rv_lq_rv1_i1_vld => [:pf_pfetch, :rv_lq_rv1_i1_vld]
  port :rv_lq_rv1_i1_rte_lq => [:pf_pfetch, :rv_lq_rv1_i1_rte_lq]
  port :rv_lq_rv1_i1_isLoad => [:pf_pfetch, :rv_lq_rv1_i1_isLoad]
  port :rv_lq_rv1_i1_ifar => [:pf_pfetch, :rv_lq_rv1_i1_ifar]
  port :rv_lq_rv1_i1_itag => [:pf_pfetch, :rv_lq_rv1_i1_itag]
  port :iu_lq_cp_flush => [:pf_pfetch, :iu_lq_cp_flush]
  port :ctl_pf_clear_queue => [:pf_pfetch, :ctl_pf_clear_queue]
  port :odq_pf_report_tid => [:pf_pfetch, :odq_pf_report_tid]
  port :odq_pf_report_itag => [:pf_pfetch, :odq_pf_report_itag]
  port :odq_pf_resolved => [:pf_pfetch, :odq_pf_resolved]
  port :dcc_pf_ex5_eff_addr => [:pf_pfetch, :dcc_pf_ex5_eff_addr]
  port :dcc_pf_ex5_req_val_4pf => [:pf_pfetch, :dcc_pf_ex5_req_val_4pf]
  port :dcc_pf_ex5_act => [:pf_pfetch, :dcc_pf_ex5_act]
  port :dcc_pf_ex5_loadmiss => [:pf_pfetch, :dcc_pf_ex5_loadmiss]
  port :dcc_pf_ex5_thrd_id => [:pf_pfetch, :dcc_pf_ex5_thrd_id]
  port :dcc_pf_ex5_itag => [:pf_pfetch, :dcc_pf_ex5_itag]
  port :spr_pf_spr_dscr_lsd => [:pf_pfetch, :spr_pf_spr_dscr_lsd]
  port :spr_pf_spr_dscr_snse => [:pf_pfetch, :spr_pf_spr_dscr_snse]
  port :spr_pf_spr_dscr_sse => [:pf_pfetch, :spr_pf_spr_dscr_sse]
  port :spr_pf_spr_dscr_dpfd => [:pf_pfetch, :spr_pf_spr_dscr_dpfd]
  port :spr_pf_spr_pesr => [:pf_pfetch, :spr_pf_spr_pesr]
  port [:pf_pfetch, :pf_dec_req_addr] => :pf_dec_req_addr
  port [:pf_pfetch, :pf_dec_req_thrd] => :pf_dec_req_thrd
  port [:pf_pfetch, :pf_dec_req_val] => :pf_dec_req_val
  port :dec_pf_ack => [:pf_pfetch, :dec_pf_ack]
  port [:pf_pfetch, :pf_empty] => :ctl_lsq_pf_empty
  port :pc_lq_inj_prefetcher_parity => [:pf_pfetch, :pc_lq_inj_prefetcher_parity]
  port [:pf_pfetch, :lq_pc_err_prefetcher_parity] => :lq_pc_err_prefetcher_parity
  port :vdd => [:pf_pfetch, :vdd]
  port :gnd => [:pf_pfetch, :gnd]
  port :vdd => [:pf_pfetch, :vcs]
  port :clk => [:pf_pfetch, :clk]
  port :rst => [:pf_pfetch, :rst]
  port :sg_0 => [:pf_pfetch, :sg_0]
  port :func_sl_thold_0_b => [:pf_pfetch, :func_sl_thold_0_b]
  port :func_sl_force => [:pf_pfetch, :func_sl_force]
  port :d_mode_dc => [:pf_pfetch, :d_mode_dc]
  port :pf_pfetch_delay_lclkr_dc => [:pf_pfetch, :delay_lclkr_dc]
  port :clkoff_dc_b => [:pf_pfetch, :clkoff_dc_b]
  port :pf_pfetch_mpw1_dc_b => [:pf_pfetch, :mpw1_dc_b]
  port :mpw2_dc_b => [:pf_pfetch, :mpw2_dc_b]
  port :spr_pf_func_scan => [:pf_pfetch, :scan_in]
  port [:pf_pfetch, :scan_out] => :pf_pfetch_scan_out
  port :abst_sl_thold_0 => [:pf_pfetch, :abst_sl_thold_0]
  port :ary_nsl_thold_0 => [:pf_pfetch, :ary_nsl_thold_0]
  port :time_sl_thold_0 => [:pf_pfetch, :time_sl_thold_0]
  port :repr_sl_thold_0 => [:pf_pfetch, :repr_sl_thold_0]
  port :g8t_clkoff_dc_b => [:pf_pfetch, :g8t_clkoff_dc_b]
  port :pc_lq_ccflush_dc => [:pf_pfetch, :pc_lq_ccflush_dc]
  port :an_ac_scan_dis_dc_b => [:pf_pfetch, :an_ac_scan_dis_dc_b]
  port :an_ac_scan_diag_dc => [:pf_pfetch, :an_ac_scan_diag_dc]
  port :g8t_d_mode_dc => [:pf_pfetch, :g8t_d_mode_dc]
  port :g8t_mpw1_dc_b => [:pf_pfetch, :g8t_mpw1_dc_b]
  port :g8t_mpw2_dc_b => [:pf_pfetch, :g8t_mpw2_dc_b]
  port :g8t_delay_lclkr_dc => [:pf_pfetch, :g8t_delay_lclkr_dc]
  port :pc_lq_abist_g8t_wenb_q => [:pf_pfetch, :pc_xu_abist_g8t_wenb_q]
  port :pc_lq_abist_g8t1p_renb_0_q => [:pf_pfetch, :pc_xu_abist_g8t1p_renb_0_q]
  port :pc_lq_abist_di_0_q => [:pf_pfetch, :pc_xu_abist_di_0_q]
  port :pc_lq_abist_g8t_bw_1_q => [:pf_pfetch, :pc_xu_abist_g8t_bw_1_q]
  port :pc_lq_abist_g8t_bw_0_q => [:pf_pfetch, :pc_xu_abist_g8t_bw_0_q]
  port :pf_pfetch_pc_xu_abist_waddr_0_q => [:pf_pfetch, :pc_xu_abist_waddr_0_q]
  port :pf_pfetch_pc_xu_abist_raddr_0_q => [:pf_pfetch, :pc_xu_abist_raddr_0_q]
  port :an_ac_lbist_ary_wrt_thru_dc => [:pf_pfetch, :an_ac_lbist_ary_wrt_thru_dc]
  port :pc_lq_abist_ena_dc => [:pf_pfetch, :pc_xu_abist_ena_dc]
  port :pc_lq_abist_wl64_comp_ena_q => [:pf_pfetch, :pc_xu_abist_wl64_comp_ena_q]
  port :pc_lq_abist_raw_dc_b => [:pf_pfetch, :pc_xu_abist_raw_dc_b]
  port :pc_lq_abist_g8t_dcomp_q => [:pf_pfetch, :pc_xu_abist_g8t_dcomp_q]
  port :pf_pfetch_abst_scan_in => [:pf_pfetch, :abst_scan_in]
  port :pf_pfetch_time_scan_in => [:pf_pfetch, :time_scan_in]
  port :pf_pfetch_repr_scan_in => [:pf_pfetch, :repr_scan_in]
  port [:pf_pfetch, :abst_scan_out] => :pf_pfetch_abst_scan_out
  port [:pf_pfetch, :time_scan_out] => :pf_pfetch_time_scan_out
  port [:pf_pfetch, :repr_scan_out] => :pf_pfetch_repr_scan_out
  port :bolt_sl_thold_0 => [:pf_pfetch, :bolt_sl_thold_0]
  port :bo_enable_2 => [:pf_pfetch, :pc_bo_enable_2]
  port :pc_lq_bo_reset => [:pf_pfetch, :pc_xu_bo_reset]
  port :pc_lq_bo_unload => [:pf_pfetch, :pc_xu_bo_unload]
  port :pc_lq_bo_repair => [:pf_pfetch, :pc_xu_bo_repair]
  port :pc_lq_bo_shdata => [:pf_pfetch, :pc_xu_bo_shdata]
  port :pf_pfetch_pc_xu_bo_select => [:pf_pfetch, :pc_xu_bo_select]

  instance :abist_reg, TriRlmregP41
  port :vdd => [:abist_reg, :vd]
  port :gnd => [:abist_reg, :gd]
  port :clk => [:abist_reg, :clk]
  port :rst => [:abist_reg, :rst]
  port :pc_lq_abist_ena_dc => [:abist_reg, :act]
  port :abst_sl_force => [:abist_reg, :force_t]
  port :abst_sl_thold_0_b => [:abist_reg, :thold_b]
  port :d_mode_dc => [:abist_reg, :d_mode]
  port :sg_0 => [:abist_reg, :sg]
  port :abist_reg_delay_lclkr => [:abist_reg, :delay_lclkr]
  port :abist_reg_mpw1_b => [:abist_reg, :mpw1_b]
  port :mpw2_dc_b => [:abist_reg, :mpw2_b]
  port :abist_siv => [:abist_reg, :scin]
  port :abist_reg_din => [:abist_reg, :din]
  port [:abist_reg, :scout] => :abist_reg_scout
  port [:abist_reg, :dout] => :abist_reg_dout

  instance :perv_2to1_reg, TriPlat
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :pc_lq_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :pc_lq_ccflush_dc => [:perv_1to0_reg, :flush]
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

  instance :perv_lcbor_func_nsl, TriLcbor
  port :clkoff_dc_b => [:perv_lcbor_func_nsl, :clkoff_b]
  port :func_nsl_thold_0 => [:perv_lcbor_func_nsl, :thold]
  port :fce_0 => [:perv_lcbor_func_nsl, :sg]
  port :tidn => [:perv_lcbor_func_nsl, :act_dis]
  port [:perv_lcbor_func_nsl, :force_t] => :func_nsl_force
  port [:perv_lcbor_func_nsl, :thold_b] => :func_nsl_thold_0_b

  instance :perv_lcbor_func_slp_nsl, TriLcbor
  port :clkoff_dc_b => [:perv_lcbor_func_slp_nsl, :clkoff_b]
  port :func_slp_nsl_thold_0 => [:perv_lcbor_func_slp_nsl, :thold]
  port :fce_0 => [:perv_lcbor_func_slp_nsl, :sg]
  port :tidn => [:perv_lcbor_func_slp_nsl, :act_dis]
  port [:perv_lcbor_func_slp_nsl, :force_t] => :func_slp_nsl_force
  port [:perv_lcbor_func_slp_nsl, :thold_b] => :func_slp_nsl_thold_0_b

  instance :perv_lcbor_abst_sl, TriLcbor
  port :clkoff_dc_b => [:perv_lcbor_abst_sl, :clkoff_b]
  port :abst_sl_thold_0 => [:perv_lcbor_abst_sl, :thold]
  port :sg_0 => [:perv_lcbor_abst_sl, :sg]
  port :tidn => [:perv_lcbor_abst_sl, :act_dis]
  port [:perv_lcbor_abst_sl, :force_t] => :abst_sl_force
  port [:perv_lcbor_abst_sl, :thold_b] => :abst_sl_thold_0_b

  instance :perv_lcbor_cfg_sl, TriLcbor
  port :clkoff_dc_b => [:perv_lcbor_cfg_sl, :clkoff_b]
  port :cfg_sl_thold_0 => [:perv_lcbor_cfg_sl, :thold]
  port :sg_0 => [:perv_lcbor_cfg_sl, :sg]
  port :tidn => [:perv_lcbor_cfg_sl, :act_dis]
  port [:perv_lcbor_cfg_sl, :force_t] => :cfg_sl_force
  port [:perv_lcbor_cfg_sl, :thold_b] => :cfg_sl_thold_0_b

  instance :perv_abst_stg, TriSlatScan6
  port :vdd => [:perv_abst_stg, :vd]
  port :gnd => [:perv_abst_stg, :gd]
  port :abst_slat_d2clk => [:perv_abst_stg, :dclk]
  port :abst_slat_lclk => [:perv_abst_stg, :lclk]
  port :perv_abst_stg_scan_in => [:perv_abst_stg, :scan_in]
  port [:perv_abst_stg, :scan_out] => :perv_abst_stg_scan_out
  port [:perv_abst_stg, :q] => :abst_scan_q
  port [:perv_abst_stg, :q_b] => :abst_scan_q_b

  instance :perv_time_stg, TriSlatScan6
  port :vdd => [:perv_time_stg, :vd]
  port :gnd => [:perv_time_stg, :gd]
  port :time_slat_d2clk => [:perv_time_stg, :dclk]
  port :time_slat_lclk => [:perv_time_stg, :lclk]
  port :perv_time_stg_scan_in => [:perv_time_stg, :scan_in]
  port [:perv_time_stg, :scan_out] => :perv_time_stg_scan_out
  port [:perv_time_stg, :q] => :time_scan_q
  port [:perv_time_stg, :q_b] => :time_scan_q_b

  instance :perv_repr_stg, TriSlatScan9
  port :vdd => [:perv_repr_stg, :vd]
  port :gnd => [:perv_repr_stg, :gd]
  port :repr_slat_d2clk => [:perv_repr_stg, :dclk]
  port :repr_slat_lclk => [:perv_repr_stg, :lclk]
  port :perv_repr_stg_scan_in => [:perv_repr_stg, :scan_in]
  port [:perv_repr_stg, :scan_out] => :perv_repr_stg_scan_out
  port [:perv_repr_stg, :q] => :repr_scan_q
  port [:perv_repr_stg, :q_b] => :repr_scan_q_b

  instance :perv_func_stg, TriSlatScan42
  port :vdd => [:perv_func_stg, :vd]
  port :gnd => [:perv_func_stg, :gd]
  port :func_slat_d2clk => [:perv_func_stg, :dclk]
  port :func_slat_lclk => [:perv_func_stg, :lclk]
  port :perv_func_stg_scan_in => [:perv_func_stg, :scan_in]
  port [:perv_func_stg, :scan_out] => :perv_func_stg_scan_out
  port [:perv_func_stg, :q] => :func_scan_q
  port [:perv_func_stg, :q_b] => :func_scan_q_b

  instance :perv_regf_stg, TriSlatScan43
  port :vdd => [:perv_regf_stg, :vd]
  port :gnd => [:perv_regf_stg, :gd]
  port :regf_slat_d2clk => [:perv_regf_stg, :dclk]
  port :regf_slat_lclk => [:perv_regf_stg, :lclk]
  port :perv_regf_stg_scan_in => [:perv_regf_stg, :scan_in]
  port [:perv_regf_stg, :scan_out] => :perv_regf_stg_scan_out
  port [:perv_regf_stg, :q] => :regf_scan_q
  port [:perv_regf_stg, :q_b] => :regf_scan_q_b

  behavior do
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    _unused_1 = (((reduce_or(abst_scan_q) | reduce_or(abst_scan_q_b)) | reduce_or(time_scan_q)) | reduce_or(time_scan_q_b))
    _unused_2 = ((((_unused_1 | reduce_or(repr_scan_q)) | reduce_or(repr_scan_q_b)) | reduce_or(func_scan_q)) | reduce_or(func_scan_q_b))
    unused <= ((_unused_2 | reduce_or(regf_scan_q)) | reduce_or(regf_scan_q_b))
    dir_func_scan_in <= cat(
      cat(func_scan_in_q_7_7, func_scan_in_q_6_6, func_scan_in_q_5_5, func_scan_in_q_4_4),
      arr_func_scan_out
    )
    ctl_pf_clear_queue <= lsq_ctl_sync_done
    ctl_dat_ex2_eff_addr <= dir_dcc_ex2_eff_addr[11..4]
    dir_arr_wr_enable <= dir_arr_wr_enable_int
    dir_arr_wr_way <= dir_arr_wr_way_int
    dir_arr_wr_addr <= dir_arr_wr_addr_int
    dir_arr_wr_data <= dir_arr_wr_data_int
    ctl_spr_dbcr2_dvc1be <= spr_dbcr2_dvc1be
    ctl_spr_dbcr2_dvc2be <= spr_dbcr2_dvc2be
    ctl_spr_dbcr2_dvc1m <= spr_dbcr2_dvc1m
    ctl_spr_dbcr2_dvc2m <= spr_dbcr2_dvc2m
    ctl_spr_dvc1_dbg <= spr_dvc1_dbg
    ctl_spr_dvc2_dbg <= spr_dvc2_dbg
    spr_lesr1 <= cat(spr_lesr1_muxseleb0, spr_lesr1_muxseleb1, spr_lesr1_muxseleb2, spr_lesr1_muxseleb3)
    spr_lesr2 <= cat(spr_lesr2_muxseleb4, spr_lesr2_muxseleb5, spr_lesr2_muxseleb6, spr_lesr2_muxseleb7)
    spr_dcc_spr_lesr <= cat(spr_lesr1, spr_lesr2)
    ctl_perv_spr_lesr1 <= spr_lesr1
    ctl_perv_spr_lesr2 <= spr_lesr2
    abst_scan_out <= (abst_scan_out_q_0_0 & an_ac_scan_dis_dc_b)
    time_scan_out <= (time_scan_out_q & an_ac_scan_dis_dc_b)
    repr_scan_out <= (repr_scan_out_q & an_ac_scan_dis_dc_b)
    func_scan_out <= (func_scan_out_q & an_ac_scan_dis_dc_b.replicate(11))
    regf_scan_out <= (regf_scan_out_q & an_ac_scan_dis_dc_b.replicate(7))
    ccfg_scan_out <= (ccfg_scan_out_int & an_ac_scan_dis_dc_b)
    slat_force <= sg_0
    abst_slat_thold_b <= (~abst_sl_thold_0)
    time_slat_thold_b <= (~time_sl_thold_0)
    repr_slat_thold_b <= (~repr_sl_thold_0)
    func_slat_thold_b <= (~func_sl_thold_0)
    regf_slat_thold_b <= (~regf_slp_sl_thold_0)
    abst_slat_lclk <= lit(0, width: 1)
    abst_slat_d2clk <= lit(0, width: 1)
    time_slat_lclk <= lit(0, width: 1)
    time_slat_d2clk <= lit(0, width: 1)
    repr_slat_lclk <= lit(0, width: 1)
    repr_slat_d2clk <= lit(0, width: 1)
    func_slat_lclk <= lit(0, width: 1)
    func_slat_d2clk <= lit(0, width: 1)
    regf_slat_lclk <= lit(0, width: 1)
    regf_slat_d2clk <= lit(0, width: 1)
    abist_siv <= cat(abist_sov[23..0], abst_scan_out_q_2_2)
    dec_delay_lclkr_dc <= delay_lclkr_dc[4]
    dec_mpw1_dc_b <= mpw1_dc_b[4]
    dec_scan_in <= func_scan_in_q_10_10
    byp_delay_lclkr_dc <= delay_lclkr_dc[4]
    byp_mpw1_dc_b <= mpw1_dc_b[4]
    byp_scan_in <= func_scan_in_q_9_9
    dcc_delay_lclkr_dc <= delay_lclkr_dc[4]
    dcc_mpw1_dc_b <= mpw1_dc_b[4]
    dcc_scan_in <= func_scan_in_q_8_8
    spr_delay_lclkr_dc <= delay_lclkr_dc[4]
    spr_mpw1_dc_b <= mpw1_dc_b[4]
    spr_scan_in <= func_scan_in_q_0_0
    dir_derat_dir_ex4_wimge_i <= derat_dcc_ex4_wimge[3]
    dir_delay_lclkr_dc <= delay_lclkr_dc[4]
    dir_mpw1_dc_b <= mpw1_dc_b[4]
    dc32Kdir64B_arr_mpw1_dc_b <= mpw1_dc_b[4]
    dc32Kdir64B_arr_delay_lclkr_dc <= delay_lclkr_dc[4]
    dc32Kdir64B_arr_time_scan_in <= time_scan_in_q_2_2
    dc32Kdir64B_arr_repr_scan_in <= repr_scan_in_q_1_1
    dc32Kdir64B_arr_func_scan_in <= func_scan_in_q_3_3
    dc32Kdir64B_arr_tri_lcb_mpw1_dc_b <= mpw1_dc_b[4]
    dc32Kdir64B_arr_tri_lcb_delay_lclkr_dc <= delay_lclkr_dc[4]
    derat_ac_func_scan_in <= cat(func_scan_in_q_2_2, func_scan_in_q_1_1)
    derat_time_scan_in <= time_scan_in_q_1_1
    derat_dir_derat_ex2_epn_nonarr <= dir_dcc_ex2_eff_addr[63..12]
    pf_pfetch_delay_lclkr_dc <= delay_lclkr_dc[4]
    pf_pfetch_mpw1_dc_b <= mpw1_dc_b[4]
    pf_pfetch_pc_xu_abist_waddr_0_q <= lit(0, width: 5)
    pf_pfetch_pc_xu_abist_raddr_0_q <= lit(0, width: 5)
    pf_pfetch_abst_scan_in <= cat(abst_scan_out_q_1_1, abst_scan_out_int_1_1)
    pf_pfetch_time_scan_in <= time_scan_in_q_0_0
    pf_pfetch_repr_scan_in <= repr_scan_in_q_0_0
    pf_pfetch_pc_xu_bo_select <= lit(0, width: 2)
    abist_reg_delay_lclkr <= delay_lclkr_dc[4]
    abist_reg_mpw1_b <= mpw1_dc_b[4]
    abist_reg_din <= cat(
      pc_lq_abist_wl64_comp_ena, pc_lq_abist_g8t_wenb, pc_lq_abist_g8t1p_renb_0, pc_lq_abist_di_0,
      pc_lq_abist_g8t_dcomp, pc_lq_abist_g8t_bw_1, pc_lq_abist_g8t_bw_0, pc_lq_abist_raddr_0,
      pc_lq_abist_waddr_0
    )
    abist_sov <= abist_reg_scout
    pc_lq_abist_waddr_0_q <= abist_reg_dout[5..0]
    pc_lq_abist_raddr_0_q <= abist_reg_dout[11..6]
    pc_lq_abist_g8t_bw_0_q <= abist_reg_dout[12]
    pc_lq_abist_g8t_bw_1_q <= abist_reg_dout[13]
    pc_lq_abist_g8t_dcomp_q <= abist_reg_dout[17..14]
    pc_lq_abist_di_0_q <= abist_reg_dout[21..18]
    pc_lq_abist_g8t1p_renb_0_q <= abist_reg_dout[22]
    pc_lq_abist_g8t_wenb_q <= abist_reg_dout[23]
    pc_lq_abist_wl64_comp_ena_q <= abist_reg_dout[24]
    perv_2to1_reg_din <= cat(
      func_nsl_thold_2, func_sl_thold_2, func_slp_sl_thold_2, func_slp_nsl_thold_2,
      regf_slp_sl_thold_2, ary_nsl_thold_2, ary_slp_nsl_thold_2, abst_sl_thold_2, abst_slp_sl_thold_2,
      time_sl_thold_2, repr_sl_thold_2, bolt_sl_thold_2, sg_2, fce_2, cfg_sl_thold_2
    )
    cfg_sl_thold_1 <= perv_2to1_reg_q[0]
    fce_1 <= perv_2to1_reg_q[1]
    sg_1 <= perv_2to1_reg_q[2]
    bolt_sl_thold_1 <= perv_2to1_reg_q[3]
    repr_sl_thold_1 <= perv_2to1_reg_q[4]
    time_sl_thold_1 <= perv_2to1_reg_q[5]
    abst_slp_sl_thold_1 <= perv_2to1_reg_q[6]
    abst_sl_thold_1 <= perv_2to1_reg_q[7]
    ary_slp_nsl_thold_1 <= perv_2to1_reg_q[8]
    ary_nsl_thold_1 <= perv_2to1_reg_q[9]
    regf_slp_sl_thold_1 <= perv_2to1_reg_q[10]
    func_slp_nsl_thold_1 <= perv_2to1_reg_q[11]
    func_slp_sl_thold_1 <= perv_2to1_reg_q[12]
    func_sl_thold_1 <= perv_2to1_reg_q[13]
    func_nsl_thold_1 <= perv_2to1_reg_q[14]
    perv_1to0_reg_din <= cat(
      func_nsl_thold_1, func_sl_thold_1, func_slp_sl_thold_1, func_slp_nsl_thold_1,
      regf_slp_sl_thold_1, ary_nsl_thold_1, ary_slp_nsl_thold_1, abst_sl_thold_1, abst_slp_sl_thold_1,
      time_sl_thold_1, repr_sl_thold_1, bolt_sl_thold_1, sg_1, fce_1, cfg_sl_thold_1
    )
    cfg_sl_thold_0 <= perv_1to0_reg_q[0]
    fce_0 <= perv_1to0_reg_q[1]
    sg_0 <= perv_1to0_reg_q[2]
    bolt_sl_thold_0 <= perv_1to0_reg_q[3]
    repr_sl_thold_0 <= perv_1to0_reg_q[4]
    time_sl_thold_0 <= perv_1to0_reg_q[5]
    abst_slp_sl_thold_0 <= perv_1to0_reg_q[6]
    abst_sl_thold_0 <= perv_1to0_reg_q[7]
    ary_slp_nsl_thold_0 <= perv_1to0_reg_q[8]
    ary_nsl_thold_0 <= perv_1to0_reg_q[9]
    regf_slp_sl_thold_0 <= perv_1to0_reg_q[10]
    func_slp_nsl_thold_0 <= perv_1to0_reg_q[11]
    func_slp_sl_thold_0 <= perv_1to0_reg_q[12]
    func_sl_thold_0 <= perv_1to0_reg_q[13]
    func_nsl_thold_0 <= perv_1to0_reg_q[14]
    perv_abst_stg_scan_in <= cat(abst_scan_in, dc32Kdir64B_arr_abst_scan_out, abst_scan_out_int_2_2, abst_scan_out_int_0_0)
    abst_scan_in_q <= perv_abst_stg_scan_out[3]
    perv_time_stg_scan_in <= cat(time_scan_in, dc32Kdir64B_arr_time_scan_out, derat_time_scan_out, pf_pfetch_time_scan_out)
    time_scan_out_q <= perv_time_stg_scan_out[0]
    perv_repr_stg_scan_in <= cat(repr_scan_in, dc32Kdir64B_arr_repr_scan_out, pf_pfetch_repr_scan_out)
    repr_scan_out_q <= perv_repr_stg_scan_out[0]
    perv_func_stg_scan_in <= cat(
      func_scan_in[10], func_scan_in[9], func_scan_in[8], func_scan_in[7], func_scan_in[6],
      func_scan_in[5], func_scan_in[4], func_scan_in[3], func_scan_in[2], func_scan_in[1],
      func_scan_in[0], dec_scan_out, byp_scan_out, dcc_scan_out, dir_scan_out[4], dir_scan_out[3],
      dir_scan_out[2], dir_scan_out[1], dir_scan_out[0], derat_ac_func_scan_out[1],
      derat_ac_func_scan_out[0], pf_pfetch_scan_out
    )
    perv_regf_stg_scan_in <= cat(regf_scan_out_int, regf_scan_in)
    regf_scan_in_q <= perv_regf_stg_scan_out[6..0]
    regf_scan_out_q <= perv_regf_stg_scan_out[13..7]
    abst_scan_out_int_0_0 <= pf_pfetch_abst_scan_out[0]
    abst_scan_out_int_1_1 <= pf_pfetch_abst_scan_out[1]
    abst_scan_out_int_2_2 <= abist_sov[24]
    abst_scan_out_int <= cat(
      dc32Kdir64B_arr_abst_scan_out, abst_scan_out_int_2_2, abst_scan_out_int_1_1,
      abst_scan_out_int_0_0
    )
    func_scan_out_int <= cat(
      dec_scan_out, byp_scan_out, dcc_scan_out, dir_scan_out, derat_ac_func_scan_out,
      pf_pfetch_scan_out
    )
    spr_dcc_spr_xucr2_rmt <= cat(spr_spr_xucr2_rmt3, spr_spr_xucr2_rmt2, spr_spr_xucr2_rmt1, spr_spr_xucr2_rmt0)
    time_scan_out_int <= cat(dc32Kdir64B_arr_time_scan_out, derat_time_scan_out, pf_pfetch_time_scan_out)
    repr_scan_out_int <= cat(dc32Kdir64B_arr_repr_scan_out, pf_pfetch_repr_scan_out)
    abst_scan_out_q_0_0 <= perv_abst_stg_scan_out[0]
    abst_scan_out_q_1_1 <= perv_abst_stg_scan_out[1]
    abst_scan_out_q_2_2 <= perv_abst_stg_scan_out[2]
    abst_scan_out_q <= cat(abst_scan_out_q_2_2, abst_scan_out_q_1_1, abst_scan_out_q_0_0)
    time_scan_in_q_0_0 <= perv_time_stg_scan_out[1]
    time_scan_in_q_1_1 <= perv_time_stg_scan_out[2]
    time_scan_in_q_2_2 <= perv_time_stg_scan_out[3]
    time_scan_in_q <= cat(time_scan_in_q_2_2, time_scan_in_q_1_1, time_scan_in_q_0_0)
    repr_scan_in_q_0_0 <= perv_repr_stg_scan_out[1]
    repr_scan_in_q_1_1 <= perv_repr_stg_scan_out[2]
    repr_scan_in_q <= cat(repr_scan_in_q_1_1, repr_scan_in_q_0_0)
    func_scan_out_q_0_0 <= perv_func_stg_scan_out[0]
    func_scan_out_q_1_1 <= perv_func_stg_scan_out[1]
    func_scan_out_q_2_2 <= perv_func_stg_scan_out[2]
    func_scan_out_q_3_3 <= perv_func_stg_scan_out[3]
    func_scan_out_q_4_4 <= perv_func_stg_scan_out[4]
    func_scan_out_q_5_5 <= perv_func_stg_scan_out[5]
    func_scan_out_q_6_6 <= perv_func_stg_scan_out[6]
    func_scan_out_q_7_7 <= perv_func_stg_scan_out[7]
    func_scan_out_q_8_8 <= perv_func_stg_scan_out[8]
    func_scan_out_q_9_9 <= perv_func_stg_scan_out[9]
    func_scan_out_q_10_10 <= perv_func_stg_scan_out[10]
    func_scan_out_q <= cat(
      func_scan_out_q_10_10, func_scan_out_q_9_9, func_scan_out_q_8_8, func_scan_out_q_7_7,
      func_scan_out_q_6_6, func_scan_out_q_5_5, func_scan_out_q_4_4, func_scan_out_q_3_3,
      func_scan_out_q_2_2, func_scan_out_q_1_1, func_scan_out_q_0_0
    )
    func_scan_in_q_0_0 <= perv_func_stg_scan_out[11]
    func_scan_in_q_1_1 <= perv_func_stg_scan_out[12]
    func_scan_in_q_2_2 <= perv_func_stg_scan_out[13]
    func_scan_in_q_3_3 <= perv_func_stg_scan_out[14]
    func_scan_in_q_4_4 <= perv_func_stg_scan_out[15]
    func_scan_in_q_5_5 <= perv_func_stg_scan_out[16]
    func_scan_in_q_6_6 <= perv_func_stg_scan_out[17]
    func_scan_in_q_7_7 <= perv_func_stg_scan_out[18]
    func_scan_in_q_8_8 <= perv_func_stg_scan_out[19]
    func_scan_in_q_9_9 <= perv_func_stg_scan_out[20]
    func_scan_in_q_10_10 <= perv_func_stg_scan_out[21]
    func_scan_in_q <= cat(
      func_scan_in_q_10_10, func_scan_in_q_9_9, func_scan_in_q_8_8, func_scan_in_q_7_7,
      func_scan_in_q_6_6, func_scan_in_q_5_5, func_scan_in_q_4_4, func_scan_in_q_3_3,
      func_scan_in_q_2_2, func_scan_in_q_1_1, func_scan_in_q_0_0
    )
  end
end
