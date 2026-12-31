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
# //  Description:  XU LSU L1 Data Cache Control
# //
# //*****************************************************************************

# dev/verilog/work/lq_dcc.v:37 (fixed configuration)
class LqDcc < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_dcc"
  end

  input :rv_lq_rv1_i0_vld
  input :rv_lq_rv1_i0_ucode_preissue
  input :rv_lq_rv1_i0_2ucode
  input :rv_lq_rv1_i0_ucode_cnt, width: 3
  input :rv_lq_rv1_i1_vld
  input :rv_lq_rv1_i1_ucode_preissue
  input :rv_lq_rv1_i1_2ucode
  input :rv_lq_rv1_i1_ucode_cnt, width: 3
  input :dec_dcc_ex0_act
  input :dec_dcc_ex1_cmd_act
  input :dec_dcc_ex1_ucode_val
  input :dec_dcc_ex1_ucode_cnt, width: 3
  input :dec_dcc_ex1_ucode_op
  input :dec_dcc_ex1_sfx_val
  input :dec_dcc_ex1_axu_op_val
  input :dec_dcc_ex1_axu_falign
  input :dec_dcc_ex1_axu_fexcpt
  input :dec_dcc_ex1_axu_instr_type, width: 3
  input :dec_dcc_ex1_cache_acc
  input :dec_dcc_ex1_thrd_id
  input :dec_dcc_ex1_instr, width: 32
  input :dec_dcc_ex1_optype1
  input :dec_dcc_ex1_optype2
  input :dec_dcc_ex1_optype4
  input :dec_dcc_ex1_optype8
  input :dec_dcc_ex1_optype16
  input :dec_dcc_ex1_target_gpr, width: 9
  input :dec_dcc_ex1_mtspr_trace
  input :dec_dcc_ex1_load_instr
  input :dec_dcc_ex1_store_instr
  input :dec_dcc_ex1_dcbf_instr
  input :dec_dcc_ex1_sync_instr
  input :dec_dcc_ex1_l_fld, width: 2
  input :dec_dcc_ex1_dcbi_instr
  input :dec_dcc_ex1_dcbz_instr
  input :dec_dcc_ex1_dcbt_instr
  input :dec_dcc_ex1_pfetch_val
  input :dec_dcc_ex1_dcbtst_instr
  input :dec_dcc_ex1_th_fld, width: 5
  input :dec_dcc_ex1_dcbtls_instr
  input :dec_dcc_ex1_dcbtstls_instr
  input :dec_dcc_ex1_dcblc_instr
  input :dec_dcc_ex1_dcbst_instr
  input :dec_dcc_ex1_icbi_instr
  input :dec_dcc_ex1_icblc_instr
  input :dec_dcc_ex1_icbt_instr
  input :dec_dcc_ex1_icbtls_instr
  input :dec_dcc_ex1_icswx_instr
  input :dec_dcc_ex1_icswxdot_instr
  input :dec_dcc_ex1_icswx_epid
  input :dec_dcc_ex1_tlbsync_instr
  input :dec_dcc_ex1_ldawx_instr
  input :dec_dcc_ex1_wclr_instr
  input :dec_dcc_ex1_wchk_instr
  input :dec_dcc_ex1_resv_instr
  input :dec_dcc_ex1_mutex_hint
  input :dec_dcc_ex1_mbar_instr
  input :dec_dcc_ex1_makeitso_instr
  input :dec_dcc_ex1_is_msgsnd
  input :dec_dcc_ex1_dci_instr
  input :dec_dcc_ex1_ici_instr
  input :dec_dcc_ex1_mword_instr
  input :dec_dcc_ex1_algebraic
  input :dec_dcc_ex1_strg_index
  input :dec_dcc_ex1_src_gpr
  input :dec_dcc_ex1_src_axu
  input :dec_dcc_ex1_src_dp
  input :dec_dcc_ex1_targ_gpr
  input :dec_dcc_ex1_targ_axu
  input :dec_dcc_ex1_targ_dp
  input :dec_dcc_ex1_upd_form
  input :dec_dcc_ex1_itag, width: 7
  input :dec_dcc_ex1_cr_fld, width: 5
  input :dec_dcc_ex1_expt_det
  input :dec_dcc_ex1_priv_prog
  input :dec_dcc_ex1_hypv_prog
  input :dec_dcc_ex1_illeg_prog
  input :dec_dcc_ex1_dlock_excp
  input :dec_dcc_ex1_ilock_excp
  input :dec_dcc_ex1_ehpriv_excp
  input :dec_dcc_ex2_is_any_load_dac
  input :dec_dcc_ex5_req_abort_rpt
  input :dec_dcc_ex5_axu_abort_rpt
  input :dir_dcc_ex2_eff_addr, width: 64
  input :lsq_ctl_rv0_back_inv
  input :derat_rv1_snoop_val
  input :dir_dcc_ex4_way_tag_a, width: 30
  input :dir_dcc_ex4_way_tag_b, width: 30
  input :dir_dcc_ex4_way_tag_c, width: 30
  input :dir_dcc_ex4_way_tag_d, width: 30
  input :dir_dcc_ex4_way_tag_e, width: 30
  input :dir_dcc_ex4_way_tag_f, width: 30
  input :dir_dcc_ex4_way_tag_g, width: 30
  input :dir_dcc_ex4_way_tag_h, width: 30
  input :dir_dcc_ex4_way_par_a, width: 4
  input :dir_dcc_ex4_way_par_b, width: 4
  input :dir_dcc_ex4_way_par_c, width: 4
  input :dir_dcc_ex4_way_par_d, width: 4
  input :dir_dcc_ex4_way_par_e, width: 4
  input :dir_dcc_ex4_way_par_f, width: 4
  input :dir_dcc_ex4_way_par_g, width: 4
  input :dir_dcc_ex4_way_par_h, width: 4
  input :dir_dcc_ex5_way_a_dir, width: 3
  input :dir_dcc_ex5_way_b_dir, width: 3
  input :dir_dcc_ex5_way_c_dir, width: 3
  input :dir_dcc_ex5_way_d_dir, width: 3
  input :dir_dcc_ex5_way_e_dir, width: 3
  input :dir_dcc_ex5_way_f_dir, width: 3
  input :dir_dcc_ex5_way_g_dir, width: 3
  input :dir_dcc_ex5_way_h_dir, width: 3
  input :dir_dcc_ex5_dir_lru, width: 7
  input :derat_dcc_ex3_wimge_e
  input :derat_dcc_ex3_itagHit
  input :derat_dcc_ex4_wimge, width: 5
  input :derat_dcc_ex4_usr_bits, width: 4
  input :derat_dcc_ex4_wlc, width: 2
  input :derat_dcc_ex4_p_addr, width: 30
  input :derat_dcc_ex4_noop_touch
  input :derat_dcc_ex4_miss
  input :derat_dcc_ex4_tlb_err
  input :derat_dcc_ex4_dsi
  input :derat_dcc_ex4_vf
  input :derat_dcc_ex4_multihit_err_det
  input :derat_dcc_ex4_par_err_det
  input :derat_dcc_ex4_multihit_err_flush
  input :derat_dcc_ex4_par_err_flush
  input :derat_dcc_ex4_tlb_inelig
  input :derat_dcc_ex4_pt_fault
  input :derat_dcc_ex4_lrat_miss
  input :derat_dcc_ex4_tlb_multihit
  input :derat_dcc_ex4_tlb_par_err
  input :derat_dcc_ex4_lru_par_err
  input :derat_fir_par_err
  input :derat_fir_multihit
  input :derat_dcc_ex4_restart
  input :derat_dcc_ex4_setHold
  input :derat_dcc_clr_hold
  input :derat_dcc_emq_idle
  input :spr_dcc_ex4_dvc1_en
  input :spr_dcc_ex4_dvc2_en
  input :spr_dcc_ex4_dacrw1_cmpr
  input :spr_dcc_ex4_dacrw2_cmpr
  input :spr_dcc_ex4_dacrw3_cmpr
  input :spr_dcc_ex4_dacrw4_cmpr
  input :spr_dcc_spr_lesr, width: 48
  input :dir_dcc_ex4_hit
  input :dir_dcc_ex4_miss
  input :dir_dcc_ex4_set_rel_coll
  input :dir_dcc_ex4_byp_restart
  input :dir_dcc_ex5_dir_perr_det
  input :dir_dcc_ex5_dc_perr_det
  input :dir_dcc_ex5_dir_perr_flush
  input :dir_dcc_ex5_dc_perr_flush
  input :dir_dcc_ex5_multihit_det
  input :dir_dcc_ex5_multihit_flush
  input :dir_dcc_stq4_dir_perr_det
  input :dir_dcc_stq4_multihit_det
  input :dir_dcc_ex5_stp_flush
  input :iu_lq_cp_flush
  input :iu_lq_recirc_val
  input :iu_lq_cp_next_itag, width: 7
  input :xu_lq_xer_cp_rd
  output :fgen_ex1_stg_flush
  output :fgen_ex2_stg_flush
  output :fgen_ex3_stg_flush
  output :fgen_ex4_cp_flush
  output :fgen_ex4_stg_flush
  output :fgen_ex5_stg_flush
  input :dir_dcc_rel3_dcarr_upd
  input :xu_lq_spr_ccr2_en_trace
  input :xu_lq_spr_ccr2_dfrat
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
  input :xu_lq_spr_xucr0_trace_um
  input :xu_lq_spr_xucr0_mddp
  input :xu_lq_spr_xucr0_mdcp
  input :xu_lq_spr_xucr4_mmu_mchk
  input :xu_lq_spr_xucr4_mddmh
  input :xu_lq_spr_msr_cm
  input :xu_lq_spr_msr_fp
  input :xu_lq_spr_msr_spv
  input :xu_lq_spr_msr_de
  input :xu_lq_spr_dbcr0_idm
  input :xu_lq_spr_epcr_duvd
  input :xu_lq_spr_msr_gs
  input :xu_lq_spr_msr_pr
  input :xu_lq_spr_msr_ds
  input :mm_lq_lsu_lpidr, width: 8
  input :mm_lq_pid, width: 14
  input :lsq_ctl_ex5_ldq_restart
  input :lsq_ctl_ex5_stq_restart
  input :lsq_ctl_ex5_stq_restart_miss
  input :lsq_ctl_ex5_fwd_val
  input :lsq_ctl_sync_in_stq
  input :lsq_ctl_rv_hold_all
  input :lsq_ctl_rv_set_hold
  input :lsq_ctl_rv_clr_hold
  input :lsq_ctl_stq1_stg_act
  input :lsq_ctl_stq1_val
  input :lsq_ctl_stq1_thrd_id
  input :lsq_ctl_stq1_store_val
  input :lsq_ctl_stq1_watch_clr
  input :lsq_ctl_stq1_l_fld, width: 2
  input :lsq_ctl_stq1_resv
  input :lsq_ctl_stq1_ci
  input :lsq_ctl_stq1_axu_val
  input :lsq_ctl_stq1_epid_val
  input :lsq_ctl_stq1_mftgpr_val
  input :lsq_ctl_stq1_mfdpf_val
  input :lsq_ctl_stq1_mfdpa_val
  input :lsq_ctl_stq2_blk_req
  input :lsq_ctl_stq4_xucr0_cul
  input :lsq_ctl_stq5_itag, width: 7
  input :lsq_ctl_stq5_tgpr, width: 9
  input :lsq_ctl_rel1_gpr_val
  input :lsq_ctl_rel1_ta_gpr, width: 9
  input :lsq_ctl_rel1_upd_gpr
  input :lsq_ctl_stq_cpl_ready
  input :lsq_ctl_stq_cpl_ready_itag, width: 7
  input :lsq_ctl_stq_cpl_ready_tid
  input :lsq_ctl_stq_n_flush
  input :lsq_ctl_stq_np1_flush
  input :lsq_ctl_stq_exception_val
  input :lsq_ctl_stq_exception, width: 6
  input :lsq_ctl_stq_dacrw, width: 4
  output :ctl_lsq_stq_cpl_blk
  input :lsq_ctl_ex3_strg_val
  input :lsq_ctl_ex3_strg_noop
  input :lsq_ctl_ex3_illeg_lswx
  input :lsq_ctl_ex3_ct_val
  input :lsq_ctl_ex3_be_ct, width: 6
  input :lsq_ctl_ex3_le_ct, width: 6
  input :dir_dcc_stq3_hit
  input :dir_dcc_ex5_cr_rslt
  output :dcc_dir_ex2_frc_align2
  output :dcc_dir_ex2_frc_align4
  output :dcc_dir_ex2_frc_align8
  output :dcc_dir_ex2_frc_align16
  output :dcc_dir_ex2_64bit_agen
  output :dcc_dir_ex2_thrd_id
  output :dcc_derat_ex3_strg_noop
  output :dcc_derat_ex5_blk_tlb_req
  output :dcc_derat_ex6_cplt
  output :dcc_derat_ex6_cplt_itag, width: 7
  output :dcc_dir_ex3_lru_upd
  output :dcc_dir_ex3_cache_acc
  output :dcc_dir_ex3_pfetch_val
  output :dcc_dir_ex3_lock_set
  output :dcc_dir_ex3_th_c
  output :dcc_dir_ex3_watch_set
  output :dcc_dir_ex3_larx_val
  output :dcc_dir_ex3_watch_chk
  output :dcc_dir_ex3_ddir_acc
  output :dcc_dir_ex4_load_val
  output :dcc_spr_ex3_data_val
  output :dcc_spr_ex3_eff_addr, width: 64
  output :ctl_dat_ex3_opsize, width: 5
  output :ctl_dat_ex3_le_mode
  output :ctl_dat_ex3_le_ld_rotsel, width: 4
  output :ctl_dat_ex3_be_ld_rotsel, width: 4
  output :ctl_dat_ex3_algebraic
  output :ctl_dat_ex3_le_alg_rotsel, width: 4
  output :dcc_byp_rel2_stg_act
  output :dcc_byp_rel3_stg_act
  output :dcc_byp_ram_act
  input :byp_dcc_ex2_req_aborted
  output :dcc_byp_ex4_moveOp_val
  output :dcc_byp_stq6_moveOp_val
  output :dcc_byp_ex4_move_data, width: 64
  output :dcc_byp_ex5_lq_req_abort
  output :dcc_byp_ex5_byte_mask, width: 8
  output :dcc_byp_ex6_thrd_id
  output :dcc_byp_ex6_dvc1_en
  output :dcc_byp_ex6_dvc2_en
  output :dcc_byp_ex6_dacr_cmpr, width: 4
  output :dcc_dir_ex4_p_addr, width: 30
  output :dcc_dir_stq6_store_val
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
  output :ctl_lsq_stq3_icswx_data, width: 27
  output :ctl_lsq_dbg_int_en
  output :ctl_lsq_ldp_idle
  output :ctl_lsq_rv1_dir_rd_val
  output :dcc_dec_arr_rd_rv1_val
  output :dcc_dec_arr_rd_congr_cl, width: 6
  output :dcc_dec_stq3_mftgpr_val
  output :dcc_dec_stq5_mftgpr_val
  output :lq_xu_spr_xucr0_cul
  output :dcc_dir_spr_xucr2_rmt, width: 32
  input :spr_dcc_spr_xudbg0_exec
  input :spr_dcc_spr_xudbg0_tid
  input :spr_dcc_spr_xudbg0_way, width: 3
  input :spr_dcc_spr_xudbg0_row, width: 6
  output :dcc_spr_spr_xudbg0_done
  output :dcc_spr_spr_xudbg1_valid
  output :dcc_spr_spr_xudbg1_watch, width: 4
  output :dcc_spr_spr_xudbg1_parity, width: 4
  output :dcc_spr_spr_xudbg1_lru, width: 7
  output :dcc_spr_spr_xudbg1_lock
  output :dcc_spr_spr_xudbg2_tag, width: 31
  input :spr_dcc_spr_xucr2_rmt, width: 32
  input :spr_dcc_spr_lsucr0_clchk
  input :spr_dcc_spr_acop_ct, width: 32
  input :spr_dcc_spr_hacop_ct, width: 32
  input :spr_dcc_epsc_epr
  input :spr_dcc_epsc_eas
  input :spr_dcc_epsc_egs
  input :spr_dcc_epsc_elpid, width: 8
  input :spr_dcc_epsc_epid, width: 14
  output :dcc_dir_ex2_binv_val
  output :stq4_dcarr_wren
  output :dcc_byp_ram_sel
  output :dcc_dec_ex5_wren
  output :lq_xu_ex5_abort
  output :lq_xu_gpr_ex5_wa, width: 9
  output :lq_rv_gpr_ex6_wa, width: 6
  output :lq_xu_axu_rel_we
  output :lq_xu_gpr_rel_we
  output :lq_xu_gpr_rel_wa, width: 9
  output :lq_rv_gpr_rel_we
  output :lq_rv_gpr_rel_wa, width: 6
  output :lq_xu_cr_ex5_we
  output :lq_xu_cr_ex5_wa, width: 5
  output :lq_xu_ex5_cr, width: 4
  output :lq_xu_axu_ex4_addr, width: 5
  output :lq_xu_axu_ex5_we
  output :lq_xu_axu_ex5_le
  output :lq_rv_itag1_vld
  output :lq_rv_itag1, width: 7
  output :lq_rv_itag1_restart
  output :lq_rv_itag1_abort
  output :lq_rv_itag1_hold
  output :lq_rv_itag1_cord
  output :lq_rv_clr_hold
  output :dcc_dec_hold_all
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
  output :dcc_pf_ex5_eff_addr, width: 60
  output :dcc_pf_ex5_req_val_4pf
  output :dcc_pf_ex5_act
  output :dcc_pf_ex5_thrd_id
  output :dcc_pf_ex5_loadmiss
  output :dcc_pf_ex5_itag, width: 7
  output :lq_pc_err_derat_parity
  output :lq_pc_err_dir_ldp_parity
  output :lq_pc_err_dir_stp_parity
  output :lq_pc_err_dcache_parity
  output :lq_pc_err_derat_multihit
  output :lq_pc_err_dir_ldp_multihit
  output :lq_pc_err_dir_stp_multihit
  input :pc_lq_ram_active
  output :lq_pc_ram_data_val
  output :ctl_perv_ex6_perf_events, width: 19
  output :ctl_perv_stq4_perf_events, width: 7
  output :dcc_dir_ex2_stg_act
  output :dcc_dir_ex3_stg_act
  output :dcc_dir_ex4_stg_act
  output :dcc_dir_ex5_stg_act
  output :dcc_dir_stq1_stg_act
  output :dcc_dir_stq2_stg_act
  output :dcc_dir_stq3_stg_act
  output :dcc_dir_stq4_stg_act
  output :dcc_dir_stq5_stg_act
  output :dcc_dir_binv2_ex2_stg_act
  output :dcc_dir_binv3_ex3_stg_act
  output :dcc_dir_binv4_ex4_stg_act
  output :dcc_dir_binv5_ex5_stg_act
  output :dcc_dir_binv6_ex6_stg_act
  input :vdd
  input :gnd
  input :clk
  input :rst
  input :sg_0
  input :func_sl_thold_0_b
  input :func_sl_force
  input :func_nsl_thold_0_b
  input :func_nsl_force
  input :func_slp_sl_thold_0_b
  input :func_slp_sl_force
  input :func_slp_nsl_thold_0_b
  input :func_slp_nsl_force
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :scan_in
  output :scan_out

  wire :iu_lq_recirc_val_d
  wire :iu_lq_recirc_val_q
  wire :iu_lq_cp_next_itag_q, width: 7
  wire :iu_lq_cp_flush_d
  wire :iu_lq_cp_flush_q
  wire :ex0_i0_vld_d
  wire :ex0_i0_vld_q
  wire :ex0_i0_ucode_preissue_d
  wire :ex0_i0_ucode_preissue_q
  wire :ex0_i0_2ucode_d
  wire :ex0_i0_2ucode_q
  wire :ex0_i0_ucode_cnt_d, width: 3
  wire :ex0_i0_ucode_cnt_q, width: 3
  wire :ex0_i1_vld_d
  wire :ex0_i1_vld_q
  wire :ex0_i1_ucode_preissue_d
  wire :ex0_i1_ucode_preissue_q
  wire :ex0_i1_2ucode_d
  wire :ex0_i1_2ucode_q
  wire :ex0_i1_ucode_cnt_d, width: 3
  wire :ex0_i1_ucode_cnt_q, width: 3
  wire :xer_lq_cp_rd_so_d
  wire :xer_lq_cp_rd_so_q
  wire :ex2_optype1_d
  wire :ex2_optype1_q
  wire :ex3_optype1_d
  wire :ex3_optype1_q
  wire :ex2_optype2_d
  wire :ex2_optype2_q
  wire :ex3_optype2_d
  wire :ex3_optype2_q
  wire :ex2_optype4_d
  wire :ex2_optype4_q
  wire :ex3_optype4_d
  wire :ex3_optype4_q
  wire :ex2_optype8_d
  wire :ex2_optype8_q
  wire :ex3_optype8_d
  wire :ex3_optype8_q
  wire :ex2_optype16_d
  wire :ex2_optype16_q
  wire :ex3_optype16_d
  wire :ex3_optype16_q
  wire :ex3_dacr_type_d
  wire :ex3_dacr_type_q
  wire :ex4_dacr_type_d
  wire :ex4_dacr_type_q
  wire :ex5_dacr_type_d
  wire :ex5_dacr_type_q
  wire :ex2_cache_acc_d
  wire :ex2_cache_acc_q
  wire :ex3_cache_acc_d
  wire :ex3_cache_acc_q
  wire :ex4_cache_acc_d
  wire :ex4_cache_acc_q
  wire :ex5_cache_acc_d
  wire :ex5_cache_acc_q
  wire :ex6_cache_acc_d
  wire :ex6_cache_acc_q
  wire :ex2_thrd_id_d
  wire :ex2_thrd_id_q
  wire :ex3_thrd_id_d
  wire :ex3_thrd_id_q
  wire :ex4_thrd_id_d
  wire :ex4_thrd_id_q
  wire :ex5_thrd_id_d
  wire :ex5_thrd_id_q
  wire :ex6_thrd_id_d
  wire :ex6_thrd_id_q
  wire :ex2_instr_d, width: 32
  wire :ex2_instr_q, width: 32
  wire :ex3_instr_d, width: 32
  wire :ex3_instr_q, width: 32
  wire :ex4_instr_d, width: 32
  wire :ex4_instr_q, width: 32
  wire :ex5_instr_d, width: 32
  wire :ex5_instr_q, width: 32
  wire :ex2_target_gpr_d, width: 9
  wire :ex2_target_gpr_q, width: 9
  wire :ex3_target_gpr_d, width: 9
  wire :ex3_target_gpr_q, width: 9
  wire :ex4_target_gpr_d, width: 9
  wire :ex4_target_gpr_q, width: 9
  wire :ex5_target_gpr_d, width: 9
  wire :ex5_target_gpr_q, width: 9
  wire :ex2_dcbt_instr_d
  wire :ex2_dcbt_instr_q
  wire :ex3_dcbt_instr_d
  wire :ex3_dcbt_instr_q
  wire :ex4_dcbt_instr_d
  wire :ex4_dcbt_instr_q
  wire :ex2_pfetch_val_d
  wire :ex2_pfetch_val_q
  wire :ex3_pfetch_val_d
  wire :ex3_pfetch_val_q
  wire :ex4_pfetch_val_d
  wire :ex4_pfetch_val_q
  wire :ex5_pfetch_val_d
  wire :ex5_pfetch_val_q
  wire :ex6_pfetch_val_d
  wire :ex6_pfetch_val_q
  wire :ldp_pfetch_inPipe
  wire :ex2_dcbtst_instr_d
  wire :ex2_dcbtst_instr_q
  wire :ex3_dcbtst_instr_d
  wire :ex3_dcbtst_instr_q
  wire :ex4_dcbtst_instr_d
  wire :ex4_dcbtst_instr_q
  wire :ex2_store_instr_d
  wire :ex2_store_instr_q
  wire :ex2_wchk_instr_d
  wire :ex2_wchk_instr_q
  wire :ex3_wchk_instr_d
  wire :ex3_wchk_instr_q
  wire :ex4_wchk_instr_d
  wire :ex4_wchk_instr_q
  wire :ex2_dcbst_instr_d
  wire :ex2_dcbst_instr_q
  wire :ex3_dcbst_instr_d
  wire :ex3_dcbst_instr_q
  wire :ex4_dcbst_instr_d
  wire :ex4_dcbst_instr_q
  wire :ex2_dcbf_instr_d
  wire :ex2_dcbf_instr_q
  wire :ex3_dcbf_instr_d
  wire :ex3_dcbf_instr_q
  wire :ex4_dcbf_instr_d
  wire :ex4_dcbf_instr_q
  wire :ex2_mtspr_trace_d
  wire :ex2_mtspr_trace_q
  wire :ex3_mtspr_trace_d
  wire :ex3_mtspr_trace_q
  wire :ex4_mtspr_trace_d
  wire :ex4_mtspr_trace_q
  wire :ex2_sync_instr_d
  wire :ex2_sync_instr_q
  wire :ex3_sync_instr_d
  wire :ex3_sync_instr_q
  wire :ex4_sync_instr_d
  wire :ex4_sync_instr_q
  wire :ex2_l_fld_d, width: 2
  wire :ex2_l_fld_q, width: 2
  wire :ex3_l_fld_d, width: 2
  wire :ex3_l_fld_q, width: 2
  wire :ex4_l_fld_d, width: 2
  wire :ex4_l_fld_q, width: 2
  wire :ex5_l_fld_d, width: 2
  wire :ex5_l_fld_q, width: 2
  wire :ex3_l_fld_sel, width: 4
  wire :ex3_l_fld_mbar, width: 2
  wire :ex3_l_fld_sync, width: 2
  wire :ex3_l_fld_tlbsync, width: 2
  wire :ex3_l_fld_makeitso, width: 2
  wire :ex3_l_fld, width: 2
  wire :ex2_dcbi_instr_d
  wire :ex2_dcbi_instr_q
  wire :ex3_dcbi_instr_d
  wire :ex3_dcbi_instr_q
  wire :ex4_dcbi_instr_d
  wire :ex4_dcbi_instr_q
  wire :ex2_dcbz_instr_d
  wire :ex2_dcbz_instr_q
  wire :ex3_dcbz_instr_d
  wire :ex3_dcbz_instr_q
  wire :ex4_dcbz_instr_d
  wire :ex4_dcbz_instr_q
  wire :ex2_icbi_instr_d
  wire :ex2_icbi_instr_q
  wire :ex3_icbi_instr_d
  wire :ex3_icbi_instr_q
  wire :ex4_icbi_instr_d
  wire :ex4_icbi_instr_q
  wire :ex2_mbar_instr_d
  wire :ex2_mbar_instr_q
  wire :ex3_mbar_instr_d
  wire :ex3_mbar_instr_q
  wire :ex4_mbar_instr_d
  wire :ex4_mbar_instr_q
  wire :ex2_makeitso_instr_d
  wire :ex2_makeitso_instr_q
  wire :ex3_makeitso_instr_d
  wire :ex3_makeitso_instr_q
  wire :ex4_makeitso_instr_d
  wire :ex4_makeitso_instr_q
  wire :ex2_dci_instr_d
  wire :ex2_dci_instr_q
  wire :ex3_dci_instr_d
  wire :ex3_dci_instr_q
  wire :ex4_dci_instr_d
  wire :ex4_dci_instr_q
  wire :ex4_dci_l2_val
  wire :ex4_is_cinval
  wire :ex4_is_cinval_drop
  wire :ex2_ici_instr_d
  wire :ex2_ici_instr_q
  wire :ex3_ici_instr_d
  wire :ex3_ici_instr_q
  wire :ex4_ici_instr_d
  wire :ex4_ici_instr_q
  wire :ex4_ici_l2_val
  wire :ex2_resv_instr_d
  wire :ex2_resv_instr_q
  wire :ex3_resv_instr_d
  wire :ex3_resv_instr_q
  wire :ex4_resv_instr_d
  wire :ex4_resv_instr_q
  wire :ex2_load_instr_d
  wire :ex2_load_instr_q
  wire :ex3_load_instr_d
  wire :ex3_load_instr_q
  wire :ex4_load_instr_d
  wire :ex4_load_instr_q
  wire :ex3_load_type
  wire :ex4_load_type_d
  wire :ex4_load_type_q
  wire :ex4_gath_load_d
  wire :ex4_gath_load_q
  wire :ex3_store_instr_d
  wire :ex3_store_instr_q
  wire :ex4_store_instr_d
  wire :ex4_store_instr_q
  wire :ex3_le_mode
  wire :ex4_le_mode_d
  wire :ex4_le_mode_q
  wire :ex5_wimge_i_bits_d
  wire :ex5_wimge_i_bits_q
  wire :ex5_usr_bits_d, width: 4
  wire :ex5_usr_bits_q, width: 4
  wire :ex5_classid_d, width: 2
  wire :ex5_classid_q, width: 2
  wire :ex5_derat_setHold_d
  wire :ex5_derat_setHold_q
  wire :ex3_icswx_type
  wire :ex4_icswx_type
  wire :ex4_stx_instr
  wire :ex4_larx_instr
  wire :is_mem_bar_op
  wire :is_inval_op
  wire :ex3_l1_lock_set
  wire :is_lock_clr
  wire :ex3_lru_upd
  wire :stq6_tgpr_val
  wire :reg_upd_ta_gpr, width: 9
  wire :lq_wren
  wire :ex5_lq_wren
  wire :ex5_lq_wren_d
  wire :ex5_lq_wren_q
  wire :ex6_lq_wren_d
  wire :ex6_lq_wren_q
  wire :axu_wren
  wire :rel2_axu_wren_d
  wire :rel2_axu_wren_q
  wire :stq2_axu_val_d
  wire :stq2_axu_val_q
  wire :stq3_axu_val_d
  wire :stq3_axu_val_q
  wire :stq4_axu_val_d
  wire :stq4_axu_val_q
  wire :stq3_store_hit
  wire :stq3_store_miss
  wire :stq4_store_hit_d
  wire :stq4_store_hit_q
  wire :stq5_store_hit_d
  wire :stq5_store_hit_q
  wire :stq6_store_hit_d
  wire :stq6_store_hit_q
  wire :ex4_load_hit
  wire :ex4_load_miss
  wire :ex5_load_miss_d
  wire :ex5_load_miss_q
  wire :ex5_load_hit_d
  wire :ex5_load_hit_q
  wire :ex6_load_hit_d
  wire :ex6_load_hit_q
  wire :ex2_axu_op_val_d
  wire :ex2_axu_op_val_q
  wire :ex3_axu_op_val_d
  wire :ex3_axu_op_val_q
  wire :ex4_axu_op_val_d
  wire :ex4_axu_op_val_q
  wire :ex5_axu_op_val_d
  wire :ex5_axu_op_val_q
  wire :ex2_upd_form_d
  wire :ex2_upd_form_q
  wire :ex3_upd_form_d
  wire :ex3_upd_form_q
  wire :ex2_axu_instr_type_d, width: 3
  wire :ex2_axu_instr_type_q, width: 3
  wire :ex3_axu_instr_type_d, width: 3
  wire :ex3_axu_instr_type_q, width: 3
  wire :ex5_axu_wren_d
  wire :ex5_axu_wren_q
  wire :ex6_axu_wren_d
  wire :ex6_axu_wren_q
  wire :ex5_lq_ta_gpr_d, width: 9
  wire :ex5_lq_ta_gpr_q, width: 9
  wire :ex6_lq_ta_gpr_d, width: 6
  wire :ex6_lq_ta_gpr_q, width: 6
  wire :ex5_load_le_d
  wire :ex5_load_le_q
  wire :ex2_algebraic_d
  wire :ex2_algebraic_q
  wire :ex3_algebraic_d
  wire :ex3_algebraic_q
  wire :ex2_strg_index_d
  wire :ex2_strg_index_q
  wire :ex3_strg_index_d
  wire :ex3_strg_index_q
  wire :ex4_strg_index_d
  wire :ex4_strg_index_q
  wire :ex4_nogpr_upd
  wire :ex1_th_b0
  wire :ex2_th_fld_c_d
  wire :ex2_th_fld_c_q
  wire :ex3_th_fld_c_d
  wire :ex3_th_fld_c_q
  wire :ex4_th_fld_c_d
  wire :ex4_th_fld_c_q
  wire :ex2_th_fld_l2_d
  wire :ex2_th_fld_l2_q
  wire :ex3_th_fld_l2_d
  wire :ex3_th_fld_l2_q
  wire :ex4_th_fld_l2_d
  wire :ex4_th_fld_l2_q
  wire :ex2_undef_touch
  wire :ex3_undef_touch_d
  wire :ex3_undef_touch_q
  wire :ex4_undef_touch_d
  wire :ex4_undef_touch_q
  wire :ex2_dcbtls_instr_d
  wire :ex2_dcbtls_instr_q
  wire :ex3_dcbtls_instr_d
  wire :ex3_dcbtls_instr_q
  wire :ex4_dcbtls_instr_d
  wire :ex4_dcbtls_instr_q
  wire :ex2_dcbtstls_instr_d
  wire :ex2_dcbtstls_instr_q
  wire :ex3_dcbtstls_instr_d
  wire :ex3_dcbtstls_instr_q
  wire :ex4_dcbtstls_instr_d
  wire :ex4_dcbtstls_instr_q
  wire :ex2_dcblc_instr_d
  wire :ex2_dcblc_instr_q
  wire :ex3_dcblc_instr_d
  wire :ex3_dcblc_instr_q
  wire :ex4_dcblc_instr_d
  wire :ex4_dcblc_instr_q
  wire :ex2_icblc_l2_instr_d
  wire :ex2_icblc_l2_instr_q
  wire :ex3_icblc_l2_instr_d
  wire :ex3_icblc_l2_instr_q
  wire :ex4_icblc_l2_instr_d
  wire :ex4_icblc_l2_instr_q
  wire :ex2_icbt_l2_instr_d
  wire :ex2_icbt_l2_instr_q
  wire :ex3_icbt_l2_instr_d
  wire :ex3_icbt_l2_instr_q
  wire :ex4_icbt_l2_instr_d
  wire :ex4_icbt_l2_instr_q
  wire :ex2_icbtls_l2_instr_d
  wire :ex2_icbtls_l2_instr_q
  wire :ex3_icbtls_l2_instr_d
  wire :ex3_icbtls_l2_instr_q
  wire :ex4_icbtls_l2_instr_d
  wire :ex4_icbtls_l2_instr_q
  wire :ex2_tlbsync_instr_d
  wire :ex2_tlbsync_instr_q
  wire :ex3_tlbsync_instr_d
  wire :ex3_tlbsync_instr_q
  wire :ex4_tlbsync_instr_d
  wire :ex4_tlbsync_instr_q
  wire :ex2_ldst_falign_d
  wire :ex2_ldst_falign_q
  wire :ex2_ldst_fexcpt_d
  wire :ex2_ldst_fexcpt_q
  wire :ex3_ldst_fexcpt_d
  wire :ex3_ldst_fexcpt_q
  wire :xudbg1_dir_reg_d, width: 10
  wire :xudbg1_dir_reg_q, width: 10
  wire :xudbg1_parity_reg_d, width: 4
  wire :xudbg1_parity_reg_q, width: 4
  wire :xudbg2_tag_d, width: 30
  wire :xudbg2_tag_q, width: 30
  wire :epsc_t_reg, width: 25
  wire :lesr_t_reg, width: 24
  wire :way_lck_rmt, width: 32
  wire :spr_ccr2_ap_d
  wire :spr_ccr2_ap_q
  wire :spr_ccr2_en_trace_d
  wire :spr_ccr2_en_trace_q
  wire :spr_ccr2_ucode_dis_d
  wire :spr_ccr2_ucode_dis_q
  wire :spr_ccr2_notlb_d
  wire :spr_ccr2_notlb_q
  wire :clkg_ctl_override_d
  wire :clkg_ctl_override_q
  wire :spr_xucr0_wlk_d
  wire :spr_xucr0_wlk_q
  wire :spr_xucr0_mbar_ack_d
  wire :spr_xucr0_mbar_ack_q
  wire :spr_xucr0_tlbsync_d
  wire :spr_xucr0_tlbsync_q
  wire :spr_xucr0_dcdis_d
  wire :spr_xucr0_dcdis_q
  wire :spr_xucr0_aflsta_d
  wire :spr_xucr0_aflsta_q
  wire :spr_xucr0_flsta_d
  wire :spr_xucr0_flsta_q
  wire :spr_xucr0_mddp_d
  wire :spr_xucr0_mddp_q
  wire :spr_xucr0_mdcp_d
  wire :spr_xucr0_mdcp_q
  wire :spr_xucr4_mmu_mchk_d
  wire :spr_xucr4_mmu_mchk_q
  wire :spr_xucr4_mddmh_d
  wire :spr_xucr4_mddmh_q
  wire :spr_xucr0_en_trace_um_d
  wire :spr_xucr0_en_trace_um_q
  wire :ex4_mtspr_trace_tid_en
  wire :ex4_mtspr_trace_en
  wire :ex4_mtspr_trace_dis
  wire :ex1_lsu_64bit_mode
  wire :ex1_lsu_64bit_mode_d
  wire :ex1_lsu_64bit_mode_q
  wire :ex2_lsu_64bit_agen_d
  wire :ex2_lsu_64bit_agen_q
  wire :ex3_lsu_64bit_agen_d
  wire :ex3_lsu_64bit_agen_q
  wire :ex4_lsu_64bit_agen_d
  wire :ex4_lsu_64bit_agen_q
  wire :stq4_dcarr_wren_d
  wire :stq4_dcarr_wren_q
  wire :ex2_sgpr_instr_d
  wire :ex2_sgpr_instr_q
  wire :ex2_saxu_instr_d
  wire :ex2_saxu_instr_q
  wire :ex2_sdp_instr_d
  wire :ex2_sdp_instr_q
  wire :ex2_tgpr_instr_d
  wire :ex2_tgpr_instr_q
  wire :ex2_taxu_instr_d
  wire :ex2_taxu_instr_q
  wire :ex2_tdp_instr_d
  wire :ex2_tdp_instr_q
  wire :ex3_sgpr_instr_d
  wire :ex3_sgpr_instr_q
  wire :ex3_saxu_instr_d
  wire :ex3_saxu_instr_q
  wire :ex3_sdp_instr_d
  wire :ex3_sdp_instr_q
  wire :ex3_tgpr_instr_d
  wire :ex3_tgpr_instr_q
  wire :ex3_taxu_instr_d
  wire :ex3_taxu_instr_q
  wire :ex3_tdp_instr_d
  wire :ex3_tdp_instr_q
  wire :ex4_sgpr_instr_d
  wire :ex4_sgpr_instr_q
  wire :ex4_saxu_instr_d
  wire :ex4_saxu_instr_q
  wire :ex4_sdp_instr_d
  wire :ex4_sdp_instr_q
  wire :ex4_tgpr_instr_d
  wire :ex4_tgpr_instr_q
  wire :ex4_taxu_instr_d
  wire :ex4_taxu_instr_q
  wire :ex4_tdp_instr_d
  wire :ex4_tdp_instr_q
  wire :ex4_mfdpa_val
  wire :ex4_mfdpf_val
  wire :ex4_ditc_val
  wire :ex3_mffgpr_val
  wire :ex4_mffgpr_val
  wire :ex4_mftgpr_val
  wire :ex5_mftgpr_val_d
  wire :ex5_mftgpr_val_q
  wire :ex2_mftgpr_val
  wire :ex3_mftgpr_val
  wire :ex3_mfgpr_val
  wire :ex4_moveOp_val_d
  wire :ex4_moveOp_val_q
  wire :stq6_moveOp_val_d
  wire :stq6_moveOp_val_q
  wire :data_touch_op
  wire :inst_touch_op
  wire :all_touch_op
  wire :ddir_acc_instr
  wire :ex4_c_dcbtls
  wire :ex4_c_dcbtstls
  wire :ex4_c_icbtls
  wire :ex4_l2_dcbtls
  wire :ex4_l2_dcbtstls
  wire :ex4_l2_icbtls
  wire :ex4_l2_icblc
  wire :ex4_l2_dcblc
  wire :ex4_blkable_touch_d
  wire :ex4_blkable_touch_q
  wire :ex5_blk_touch_d
  wire :ex5_blk_touch_q
  wire :ex6_blk_touch_d
  wire :ex6_blk_touch_q
  wire :ex4_excp_touch
  wire :ex4_cinh_touch
  wire :ex4_blk_touch
  wire :ex4_blk_touch_instr
  wire :ex3_local_dcbf
  wire :ex2_mutex_hint_d
  wire :ex2_mutex_hint_q
  wire :ex3_mutex_hint_d
  wire :ex3_mutex_hint_q
  wire :ex4_mutex_hint_d
  wire :ex4_mutex_hint_q
  wire :ex4_p_addr, width: 42
  wire :ex3_eff_addr_d, width: 64
  wire :ex3_eff_addr_q, width: 64
  wire :ex4_eff_addr_d, width: 64
  wire :ex4_eff_addr_q, width: 64
  wire :ex5_eff_addr_d, width: 64
  wire :ex5_eff_addr_q, width: 64
  wire :ex2_lockset_instr
  wire :ex3_undef_lockset_d
  wire :ex3_undef_lockset_q
  wire :ex4_undef_lockset_d
  wire :ex4_undef_lockset_q
  wire :ex4_cinh_lockset
  wire :ex4_l1dc_dis_lockset
  wire :ex4_l1dc_dis_lockclr
  wire :ex4_noop_lockset
  wire :ex5_unable_2lock_d
  wire :ex5_unable_2lock_q
  wire :ex6_stq5_unable_2lock_d
  wire :ex6_stq5_unable_2lock_q
  wire :ex2_stq_val_cacc
  wire :ex2_stq_nval_cacc
  wire :ex2_stq_val_req
  wire :ex3_stq_val_req_d
  wire :ex3_stq_val_req_q
  wire :ex4_stq_val_req_d
  wire :ex4_stq_val_req_q
  wire :ex5_load_instr_d
  wire :ex5_load_instr_q
  wire :ex2_mword_instr_d
  wire :ex2_mword_instr_q
  wire :ex3_mword_instr_d
  wire :ex3_mword_instr_q
  wire :stq4_store_miss_d
  wire :stq4_store_miss_q
  wire :ex5_perf_dcbt_d
  wire :ex5_perf_dcbt_q
  wire :ex5_spr_lesr, width: 24
  wire :perf_stq_stores
  wire :perf_stq_store_miss
  wire :perf_stq_stcx_exec
  wire :perf_stq_axu_store
  wire :perf_stq_wclr
  wire :perf_stq_wclr_set
  wire :perf_com_loadmiss
  wire :perf_com_cinh_loads
  wire :perf_com_loads
  wire :perf_com_dcbt_sent
  wire :perf_com_dcbt_hit
  wire :perf_com_axu_load
  wire :perf_com_load_fwd
  wire :perf_ex6_pfetch_iss
  wire :perf_ex6_pfetch_hit
  wire :perf_ex6_pfetch_emiss
  wire :perf_ex6_align_flush
  wire :perf_ex6_dir_restart
  wire :perf_ex6_dec_restart
  wire :perf_ex6_wNComp_restart
  wire :perf_ex6_pfetch_ldq_full
  wire :perf_ex6_pfetch_ldq_hit
  wire :perf_ex6_pfetch_stq
  wire :perf_ex6_ldq_full
  wire :perf_ex6_ldq_hit
  wire :perf_ex6_lgq_full
  wire :perf_ex6_lgq_hit
  wire :perf_ex6_stq_sametid
  wire :perf_ex6_stq_difftid
  wire :perf_ex6_derat_attmpts
  wire :ex5_cmmt_events, width: 11
  wire :stq_perf_events, width: 7
  wire :ex6_dcc_perf_events, width: 19
  wire :perf_com_watch_set
  wire :perf_com_watch_dup
  wire :perf_com_wchkall
  wire :perf_com_wchkall_succ
  wire :ex3_watch_clr_entry
  wire :ex3_watch_clr_all
  wire :ex4_local_dcbf_d
  wire :ex4_local_dcbf_q
  wire :ex2_msgsnd_instr_d
  wire :ex2_msgsnd_instr_q
  wire :ex3_msgsnd_instr_d
  wire :ex3_msgsnd_instr_q
  wire :ex4_msgsnd_instr_d
  wire :ex4_msgsnd_instr_q
  wire :ex4_l2load_type_d
  wire :ex4_l2load_type_q
  wire :ex2_ldawx_instr_d
  wire :ex2_ldawx_instr_q
  wire :ex3_ldawx_instr_d
  wire :ex3_ldawx_instr_q
  wire :ex4_ldawx_instr_d
  wire :ex4_ldawx_instr_q
  wire :ex5_ldawx_instr_d
  wire :ex5_ldawx_instr_q
  wire :ex2_wclr_instr_d
  wire :ex2_wclr_instr_q
  wire :ex3_wclr_instr_d
  wire :ex3_wclr_instr_q
  wire :ex4_wclr_instr_d
  wire :ex4_wclr_instr_q
  wire :ex4_wclr_all_val
  wire :ex3_opsize, width: 5
  wire :ex3_opsize_enc, width: 3
  wire :ex4_opsize_enc_d, width: 3
  wire :ex4_opsize_enc_q, width: 3
  wire :ex5_opsize_enc_d, width: 3
  wire :ex5_opsize_enc_q, width: 3
  wire :ex5_opsize, width: 4
  wire :ex5_byte_mask, width: 8
  wire :ex3_rot_size, width: 5
  wire :ex3_rot_sel_non_le, width: 5
  wire :ex3_alg_bit_le_sel, width: 5
  wire :ex2_itag_d, width: 7
  wire :ex2_itag_q, width: 7
  wire :ex3_itag_d, width: 7
  wire :ex3_itag_q, width: 7
  wire :ex4_itag_d, width: 7
  wire :ex4_itag_q, width: 7
  wire :ex5_itag_d, width: 7
  wire :ex5_itag_q, width: 7
  wire :ex6_itag_d, width: 7
  wire :ex6_itag_q, width: 7
  wire :ex5_drop_rel_d
  wire :ex5_drop_rel_q
  wire :ex2_icswx_instr_d
  wire :ex2_icswx_instr_q
  wire :ex3_icswx_instr_d
  wire :ex3_icswx_instr_q
  wire :ex4_icswx_instr_d
  wire :ex4_icswx_instr_q
  wire :ex2_icswxdot_instr_d
  wire :ex2_icswxdot_instr_q
  wire :ex3_icswxdot_instr_d
  wire :ex3_icswxdot_instr_q
  wire :ex4_icswxdot_instr_d
  wire :ex4_icswxdot_instr_q
  wire :ex2_icswx_epid_d
  wire :ex2_icswx_epid_q
  wire :ex3_icswx_epid_d
  wire :ex3_icswx_epid_q
  wire :ex4_icswx_epid_d
  wire :ex4_icswx_epid_q
  wire :ex5_icswx_epid_d
  wire :ex5_icswx_epid_q
  wire :ex4_c_inh_drop_op_d
  wire :ex4_c_inh_drop_op_q
  wire :ex4_cache_enabled
  wire :ex4_cache_inhibited
  wire :ex4_mem_attr, width: 9
  wire :rel2_ta_gpr_d, width: 9
  wire :rel2_ta_gpr_q, width: 9
  wire :rv1_binv_val_d
  wire :rv1_binv_val_q
  wire :ex0_binv_val_d
  wire :ex0_binv_val_q
  wire :ex1_binv_val_d
  wire :ex1_binv_val_q
  wire :ex2_binv_val_d
  wire :ex2_binv_val_q
  wire :ex3_binv_val_d
  wire :ex3_binv_val_q
  wire :ex4_binv_val_d
  wire :ex4_binv_val_q
  wire :ex0_derat_snoop_val_d
  wire :ex0_derat_snoop_val_q
  wire :ex1_derat_snoop_val_d
  wire :ex1_derat_snoop_val_q
  wire :spr_msr_fp
  wire :spr_msr_fp_d
  wire :spr_msr_fp_q
  wire :spr_msr_spv
  wire :spr_msr_spv_d
  wire :spr_msr_spv_q
  wire :spr_msr_gs_d
  wire :spr_msr_gs_q
  wire :spr_msr_pr_d
  wire :spr_msr_pr_q
  wire :spr_msr_ds_d
  wire :spr_msr_ds_q
  wire :spr_msr_de_d
  wire :spr_msr_de_q
  wire :spr_dbcr0_idm_d
  wire :spr_dbcr0_idm_q
  wire :spr_epcr_duvd_d
  wire :spr_epcr_duvd_q
  wire :spr_lpidr_d, width: 8
  wire :spr_lpidr_q, width: 8
  wire :spr_pid_d, width: 14
  wire :spr_pid_q, width: 14
  wire :spr_acop_ct, width: 32
  wire :spr_hacop_ct, width: 32
  wire :ex2_epsc_egs
  wire :ex2_epsc_epr
  wire :ex2_msr_gs
  wire :ex2_msr_pr
  wire :ex3_icswx_gs_d
  wire :ex3_icswx_gs_q
  wire :ex3_icswx_pr_d
  wire :ex3_icswx_pr_q
  wire :ex4_icswx_ct_val_d
  wire :ex4_icswx_ct_val_q
  wire :ex3_acop_ct, width: 32
  wire :ex3_hacop_ct, width: 32
  wire :ex3_acop_ct_npr, width: 32
  wire :ex3_cop_ct, width: 32
  wire :ex3_icswx_ct, width: 2
  wire :ex4_icswx_ct_d, width: 2
  wire :ex4_icswx_ct_q, width: 2
  wire :ex4_icswx_ct
  wire :ex4_icswx_dsi
  wire :dbg_int_en_d
  wire :dbg_int_en_q
  wire :stq2_pid, width: 14
  wire :stq2_epsc, width: 25
  wire :stq2_icswx_epid, width: 25
  wire :stq2_icswx_nepid, width: 25
  wire :stq3_icswx_data_d, width: 25
  wire :stq3_icswx_data_q, width: 25
  wire :ex4_spr_msr_pr
  wire :hypervisor_state
  wire :ex4_load_val
  wire :ex5_ttype_d, width: 6
  wire :ex5_ttype_q, width: 6
  wire :ex4_store_val
  wire :ex4_othreq_val
  wire :ex3_illeg_lswx
  wire :ex3_strg_index_noop
  wire :ex4_strg_gate_d
  wire :ex4_strg_gate_q
  wire :ex3_wNComp
  wire :ex3_wNComp_tid
  wire :ex3_wNComp_rcvd
  wire :ex4_wNComp_rcvd_d
  wire :ex4_wNComp_rcvd_q
  wire :ex4_wNComp_d
  wire :ex4_wNComp_q
  wire :ex5_wNComp_d
  wire :ex5_wNComp_q
  wire :ex5_wNComp_cr_upd_d
  wire :ex5_wNComp_cr_upd_q
  wire :ex4_wNComp_excp_restart
  wire :ex4_2younger_restart
  wire :ex5_flush_req
  wire :ex5_blk_tlb_req
  wire :ex5_flush_pfetch
  wire :ex5_dvc_en_d, width: 2
  wire :ex5_dvc_en_q, width: 2
  wire :ex6_dvc_en_d, width: 2
  wire :ex6_dvc_en_q, width: 2
  wire :ex4_is_inval_op_d
  wire :ex4_is_inval_op_q
  wire :op_sel, width: 16
  wire :beC840_en, width: 16
  wire :be3210_en, width: 16
  wire :byte_en, width: 16
  wire :ex3_byte_en, width: 16
  wire :ex2_sfx_val_d
  wire :ex2_sfx_val_q
  wire :ex3_sfx_val_d
  wire :ex3_sfx_val_q
  wire :ex4_sfx_val_d
  wire :ex4_sfx_val_q
  wire :ex2_ucode_val_d
  wire :ex2_ucode_val_q
  wire :ex3_ucode_val_d
  wire :ex3_ucode_val_q
  wire :ex4_ucode_val_d
  wire :ex4_ucode_val_q
  wire :ex6_lq_comp_rpt_d
  wire :ex6_lq_comp_rpt_q
  wire :lq0_iu_execute_vld_d
  wire :lq0_iu_execute_vld_q
  wire :lq0_iu_itag_d, width: 7
  wire :lq0_iu_itag_q, width: 7
  wire :lq0_iu_flush2ucode_type_d
  wire :lq0_iu_flush2ucode_type_q
  wire :lq0_iu_recirc_val_d
  wire :lq0_iu_recirc_val_q
  wire :lq0_iu_flush2ucode_d
  wire :lq0_iu_flush2ucode_q
  wire :lq0_iu_dear_val_d
  wire :lq0_iu_dear_val_q
  wire :lq0_iu_eff_addr_d, width: 64
  wire :lq0_iu_eff_addr_q, width: 64
  wire :lq0_iu_n_flush_d
  wire :lq0_iu_n_flush_q
  wire :lq0_iu_np1_flush_d
  wire :lq0_iu_np1_flush_q
  wire :lq0_iu_exception_val_d
  wire :lq0_iu_exception_val_q
  wire :lq0_iu_exception_d, width: 6
  wire :lq0_iu_exception_q, width: 6
  wire :lq0_iu_dacr_type_d
  wire :lq0_iu_dacr_type_q
  wire :lq0_iu_dacrw_d, width: 4
  wire :lq0_iu_dacrw_q, width: 4
  wire :lq0_iu_instr_d, width: 32
  wire :lq0_iu_instr_q, width: 32
  wire :ex4_spec_load_miss
  wire :ex5_spec_load_miss_d
  wire :ex5_spec_load_miss_q
  wire :ex5_spec_itag_vld_d
  wire :ex5_spec_itag_vld_q
  wire :ex4_spec_itag, width: 7
  wire :ex4_spec_thrd_id
  wire :ex5_spec_itag_d, width: 7
  wire :ex5_spec_itag_q, width: 7
  wire :ex5_spec_tid_d
  wire :ex5_spec_tid_q
  wire :ex4_guarded_load
  wire :ex5_blk_pf_load_d
  wire :ex5_blk_pf_load_q
  wire :ex4_lq_wNComp_req
  wire :ex4_wNcomp_oth
  wire :ex4_wNComp_req
  wire :ex5_lq_wNComp_val_d
  wire :ex5_lq_wNComp_val_q
  wire :ex6_lq_wNComp_val_d
  wire :ex6_lq_wNComp_val_q
  wire :ex5_wNComp_ord_d
  wire :ex5_wNComp_ord_q
  wire :ex3_lswx_restart
  wire :ex4_lswx_restart_d
  wire :ex4_lswx_restart_q
  wire :ex3_icswx_restart
  wire :ex4_icswx_restart_d
  wire :ex4_icswx_restart_q
  wire :ex4_restart_val
  wire :ex5_restart_val_d
  wire :ex5_restart_val_q
  wire :ex5_derat_restart_d
  wire :ex5_derat_restart_q
  wire :ex6_derat_restart_d
  wire :ex6_derat_restart_q
  wire :ex5_dir_restart_d
  wire :ex5_dir_restart_q
  wire :ex6_dir_restart_d
  wire :ex6_dir_restart_q
  wire :ex5_dec_restart_d
  wire :ex5_dec_restart_q
  wire :ex6_dec_restart_d
  wire :ex6_dec_restart_q
  wire :ex4_derat_itagHit_d
  wire :ex4_derat_itagHit_q
  wire :ex6_stq_restart_val_d
  wire :ex6_stq_restart_val_q
  wire :ex6_restart_val_d
  wire :ex6_restart_val_q
  wire :ex5_execute_vld
  wire :ex5_execute_vld_d
  wire :ex5_execute_vld_q
  wire :ex5_flush2ucode_type_d
  wire :ex5_flush2ucode_type_q
  wire :ex5_recirc_val
  wire :ex5_recirc_val_d
  wire :ex5_recirc_val_q
  wire :lq0_rpt_thrd_id
  wire :ex5_wchkall_cplt
  wire :ex5_wchkall_cplt_d
  wire :ex5_wchkall_cplt_q
  wire :ex6_misalign_flush_d
  wire :ex6_misalign_flush_q
  wire :ldq_idle_d
  wire :ldq_idle_q
  wire :ex5_lq_comp_rpt_val
  wire :ex5_restart_val
  wire :ex5_lq_req_abort
  wire :ex5_ldq_restart_val
  wire :ex5_stq_restart_miss
  wire :ex5_stq_restart_val
  wire :ex4_is_sync_d
  wire :ex4_is_sync_q
  wire :ex4_l1_lock_set_d
  wire :ex4_l1_lock_set_q
  wire :ex5_l1_lock_set_d
  wire :ex5_l1_lock_set_q
  wire :ex4_lock_clr_d
  wire :ex4_lock_clr_q
  wire :ex5_lock_clr_d
  wire :ex5_lock_clr_q
  wire :rel2_xu_wren_d
  wire :rel2_xu_wren_q
  wire :stq2_store_val_d
  wire :stq2_store_val_q
  wire :stq3_store_val_d
  wire :stq3_store_val_q
  wire :stq4_store_val_d
  wire :stq4_store_val_q
  wire :stq2_ci_d
  wire :stq2_ci_q
  wire :stq3_ci_d
  wire :stq3_ci_q
  wire :stq2_resv_d
  wire :stq2_resv_q
  wire :stq3_resv_d
  wire :stq3_resv_q
  wire :stq2_wclr_val_d
  wire :stq2_wclr_val_q
  wire :stq3_wclr_val_d
  wire :stq3_wclr_val_q
  wire :stq4_wclr_val_d
  wire :stq4_wclr_val_q
  wire :stq2_wclr_all_set_d
  wire :stq2_wclr_all_set_q
  wire :stq3_wclr_all_set_d
  wire :stq3_wclr_all_set_q
  wire :stq4_wclr_all_set_d
  wire :stq4_wclr_all_set_q
  wire :stq4_rec_stcx_d
  wire :stq4_rec_stcx_q
  wire :stq6_itag_d, width: 7
  wire :stq6_itag_q, width: 7
  wire :stq6_tgpr_d, width: 9
  wire :stq6_tgpr_q, width: 9
  wire :stq2_thrd_id_d
  wire :stq2_thrd_id_q
  wire :stq3_thrd_id_d
  wire :stq3_thrd_id_q
  wire :stq4_thrd_id_d
  wire :stq4_thrd_id_q
  wire :stq5_thrd_id_d
  wire :stq5_thrd_id_q
  wire :stq6_thrd_id_d
  wire :stq6_thrd_id_q
  wire :stq7_thrd_id_d
  wire :stq7_thrd_id_q
  wire :stq8_thrd_id_d
  wire :stq8_thrd_id_q
  wire :stq2_epid_val_d
  wire :stq2_epid_val_q
  wire :stq2_mftgpr_val_d
  wire :stq2_mftgpr_val_q
  wire :stq3_mftgpr_val_d
  wire :stq3_mftgpr_val_q
  wire :stq4_mftgpr_val_d
  wire :stq4_mftgpr_val_q
  wire :stq5_mftgpr_val_d
  wire :stq5_mftgpr_val_q
  wire :stq6_mftgpr_val_d
  wire :stq6_mftgpr_val_q
  wire :stq7_mftgpr_val_d
  wire :stq7_mftgpr_val_q
  wire :stq8_mftgpr_val_d
  wire :stq8_mftgpr_val_q
  wire :stq2_mfdpf_val_d
  wire :stq2_mfdpf_val_q
  wire :stq3_mfdpf_val_d
  wire :stq3_mfdpf_val_q
  wire :stq4_mfdpf_val_d
  wire :stq4_mfdpf_val_q
  wire :stq5_mfdpf_val_d
  wire :stq5_mfdpf_val_q
  wire :stq2_mfdpa_val_d
  wire :stq2_mfdpa_val_q
  wire :stq3_mfdpa_val_d
  wire :stq3_mfdpa_val_q
  wire :stq4_mfdpa_val_d
  wire :stq4_mfdpa_val_q
  wire :stq5_mfdpa_val_d
  wire :stq5_mfdpa_val_q
  wire :stq6_mfdpa_val_d
  wire :stq6_mfdpa_val_q
  wire :ex2_cr_fld_d, width: 5
  wire :ex2_cr_fld_q, width: 5
  wire :ex3_cr_fld_d, width: 5
  wire :ex3_cr_fld_q, width: 5
  wire :ex4_cr_fld_d, width: 5
  wire :ex4_cr_fld_q, width: 5
  wire :ex5_cr_fld_d, width: 5
  wire :ex5_cr_fld_q, width: 5
  wire :ex4_cr_sel
  wire :ex4_cr_fld, width: 9
  wire :ex5_cr_wd, width: 4
  wire :ex2_ucode_cnt_d, width: 3
  wire :ex2_ucode_cnt_q, width: 3
  wire :ex3_ucode_cnt_d, width: 3
  wire :ex3_ucode_cnt_q, width: 3
  wire :ex2_ucode_op_d
  wire :ex2_ucode_op_q
  wire :ex3_ucode_op_d
  wire :ex3_ucode_op_q
  wire :ex4_ucode_op_d
  wire :ex4_ucode_op_q
  wire :ex4_cline_chk
  wire :ex4_send_l2
  wire :ex4_has_data
  wire :ex4_dReq_val
  wire :ex4_excp_rpt_val
  wire :ex4_ucode_rpt
  wire :ex4_ucode_rpt_val
  wire :ex4_mffgpr_rpt_val
  wire :ex4_ucode_restart
  wire :ex4_sfx_excpt_det
  wire :ex4_excp_det
  wire :ex4_wNComp_excp
  wire :dir_arr_rd_rv1_done
  wire :dir_arr_rd_cntrl, width: 2
  wire :dir_arr_rd_val_d
  wire :dir_arr_rd_val_q
  wire :dir_arr_rd_tid_d
  wire :dir_arr_rd_tid_q
  wire :dir_arr_rd_rv1_val_d
  wire :dir_arr_rd_rv1_val_q
  wire :dir_arr_rd_ex0_done_d
  wire :dir_arr_rd_ex0_done_q
  wire :dir_arr_rd_ex1_done_d
  wire :dir_arr_rd_ex1_done_q
  wire :dir_arr_rd_ex2_done_d
  wire :dir_arr_rd_ex2_done_q
  wire :dir_arr_rd_ex3_done_d
  wire :dir_arr_rd_ex3_done_q
  wire :dir_arr_rd_ex4_done_d
  wire :dir_arr_rd_ex4_done_q
  wire :dir_arr_rd_ex5_done_d
  wire :dir_arr_rd_ex5_done_q
  wire :dir_arr_rd_ex6_done_d
  wire :dir_arr_rd_ex6_done_q
  wire :dir_arr_rd_busy
  wire :dir_arr_rd_tid_busy
  wire :dir_arr_rd_tag, width: 30
  wire :dir_arr_rd_directory, width: 3
  wire :dir_arr_rd_parity, width: 4
  wire :dir_arr_rd_lru, width: 7
  wire :ex4_dacrw1_cmpr
  wire :ex4_dacrw2_cmpr
  wire :ex4_dacrw3_cmpr
  wire :ex4_dacrw4_cmpr
  wire :ex5_dacrw_rpt_val
  wire :ex5_dacrw_cmpr, width: 4
  wire :ex5_dacrw_cmpr_d, width: 4
  wire :ex5_dacrw_cmpr_q, width: 4
  wire :ex6_dacrw_cmpr_d, width: 4
  wire :ex6_dacrw_cmpr_q, width: 4
  wire :ex4_dac_int_det
  wire :ex4_dbg_int_en
  wire :ex5_flush2ucode
  wire :ex5_n_flush
  wire :ex5_np1_flush
  wire :ex5_exception_val
  wire :ex5_exception, width: 6
  wire :ex5_dear_val
  wire :ex5_misalign_flush
  wire :lq_ram_data_val
  wire :ex6_ram_thrd
  wire :ex6_ram_active_thrd
  wire :stq8_ram_thrd
  wire :stq8_ram_active_thrd
  wire :rel2_ram_thrd
  wire :rel2_ram_active_thrd
  wire :pc_lq_ram_active_d
  wire :pc_lq_ram_active_q
  wire :lq_pc_ram_data_val_d
  wire :lq_pc_ram_data_val_q
  wire :ex1_instr_act
  wire :ex1_stg_act
  wire :ex1_stg_act_d
  wire :ex1_stg_act_q
  wire :ex2_stg_act_d
  wire :ex2_stg_act_q
  wire :ex3_stg_act_d
  wire :ex3_stg_act_q
  wire :ex4_stg_act_d
  wire :ex4_stg_act_q
  wire :ex5_stg_act_d
  wire :ex5_stg_act_q
  wire :ex6_stg_act_d
  wire :ex6_stg_act_q
  wire :binv1_stg_act
  wire :binv2_stg_act_d
  wire :binv2_stg_act_q
  wire :binv3_stg_act_d
  wire :binv3_stg_act_q
  wire :binv4_stg_act_d
  wire :binv4_stg_act_q
  wire :binv5_stg_act_d
  wire :binv5_stg_act_q
  wire :binv6_stg_act_d
  wire :binv6_stg_act_q
  wire :ex2_binv2_stg_act
  wire :ex3_binv3_stg_act
  wire :ex4_binv4_stg_act
  wire :ex5_binv5_stg_act
  wire :ex6_binv6_stg_act
  wire :ex4_darr_rd_act
  wire :ex5_darr_rd_act
  wire :lq0_iu_act
  wire :stq1_stg_act
  wire :stq2_stg_act_d
  wire :stq2_stg_act_q
  wire :stq3_stg_act_d
  wire :stq3_stg_act_q
  wire :stq4_stg_act_d
  wire :stq4_stg_act_q
  wire :stq5_stg_act_d
  wire :stq5_stg_act_q
  wire :fgen_ex1_stg_flush_int
  wire :fgen_ex2_stg_flush_int
  wire :fgen_ex3_stg_flush_int
  wire :fgen_ex4_stg_flush_int
  wire :fgen_ex5_stg_flush_int
  wire :fgen_ex4_cp_flush_int
  wire :fgen_ex5_cp_flush
  wire :fgen_scan_in
  wire :fgen_scan_out
  wire :perf_ex6_derat_restarts
  wire :tiup
  wire :tidn
  wire :siv, width: 1102
  wire :sov, width: 1102
  wire :unused
  wire :fgen_ex3_eff_addr, width: 7
  wire :fgen_derat_dcc_ex4_wimge_w
  wire :fgen_derat_dcc_ex4_wimge_i
  wire :iu_lq_recirc_val_reg_scin
  wire :iu_lq_recirc_val_reg_scout
  wire :iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg_scin, width: 7
  wire :iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg_scout, width: 7
  wire :iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg_dout, width: 7
  wire :iu_lq_cp_flush_reg_scin
  wire :iu_lq_cp_flush_reg_scout
  wire :xer_lq_cp_rd_so_reg_scin
  wire :xer_lq_cp_rd_so_reg_scout
  wire :ex0_i0_vld_reg_scin
  wire :ex0_i0_vld_reg_scout
  wire :ex0_i0_ucode_preissue_reg_scin
  wire :ex0_i0_ucode_preissue_reg_scout
  wire :ex0_i0_2ucode_reg_scin
  wire :ex0_i0_2ucode_reg_scout
  wire :ex0_i0_ucode_cnt_reg_scin, width: 3
  wire :ex0_i0_ucode_cnt_reg_scout, width: 3
  wire :ex0_i1_vld_reg_scin
  wire :ex0_i1_vld_reg_scout
  wire :ex0_i1_ucode_preissue_reg_scin
  wire :ex0_i1_ucode_preissue_reg_scout
  wire :ex0_i1_2ucode_reg_scin
  wire :ex0_i1_2ucode_reg_scout
  wire :ex0_i1_ucode_cnt_reg_scin, width: 3
  wire :ex0_i1_ucode_cnt_reg_scout, width: 3
  wire :ex2_optype1_reg_scin
  wire :ex2_optype1_reg_scout
  wire :ex2_optype2_reg_scin
  wire :ex2_optype2_reg_scout
  wire :ex2_optype4_reg_scin
  wire :ex2_optype4_reg_scout
  wire :ex2_optype8_reg_scin
  wire :ex2_optype8_reg_scout
  wire :ex2_optype16_reg_scin
  wire :ex2_optype16_reg_scout
  wire :ex3_optype1_reg_scin
  wire :ex3_optype1_reg_scout
  wire :ex3_optype2_reg_scin
  wire :ex3_optype2_reg_scout
  wire :ex3_optype4_reg_scin
  wire :ex3_optype4_reg_scout
  wire :ex3_optype8_reg_scin
  wire :ex3_optype8_reg_scout
  wire :ex3_optype16_reg_scin
  wire :ex3_optype16_reg_scout
  wire :ex3_dacr_type_reg_scin
  wire :ex3_dacr_type_reg_scout
  wire :ex4_dacr_type_reg_scin
  wire :ex4_dacr_type_reg_scout
  wire :ex5_dacr_type_reg_scin
  wire :ex5_dacr_type_reg_scout
  wire :ex2_cache_acc_reg_scin
  wire :ex2_cache_acc_reg_scout
  wire :ex3_cache_acc_reg_scin
  wire :ex3_cache_acc_reg_scout
  wire :ex4_cache_acc_reg_scin
  wire :ex4_cache_acc_reg_scout
  wire :ex5_cache_acc_reg_scin
  wire :ex5_cache_acc_reg_scout
  wire :ex6_cache_acc_reg_scin
  wire :ex6_cache_acc_reg_scout
  wire :ex2_thrd_id_reg_scin
  wire :ex2_thrd_id_reg_scout
  wire :ex3_thrd_id_reg_scin
  wire :ex3_thrd_id_reg_scout
  wire :ex4_thrd_id_reg_scin
  wire :ex4_thrd_id_reg_scout
  wire :ex5_thrd_id_reg_scin
  wire :ex5_thrd_id_reg_scout
  wire :ex6_thrd_id_reg_scin
  wire :ex6_thrd_id_reg_scout
  wire :ex2_instr_reg_scin, width: 32
  wire :ex2_instr_reg_scout, width: 32
  wire :ex3_instr_reg_scin, width: 32
  wire :ex3_instr_reg_scout, width: 32
  wire :ex4_instr_reg_scin, width: 32
  wire :ex4_instr_reg_scout, width: 32
  wire :ex5_instr_reg_scin, width: 32
  wire :ex5_instr_reg_scout, width: 32
  wire :ex2_target_gpr_reg_scin, width: 9
  wire :ex2_target_gpr_reg_scout, width: 9
  wire :ex3_target_gpr_reg_scin, width: 9
  wire :ex3_target_gpr_reg_scout, width: 9
  wire :ex4_target_gpr_reg_scin, width: 9
  wire :ex4_target_gpr_reg_scout, width: 9
  wire :ex5_target_gpr_reg_scin, width: 9
  wire :ex5_target_gpr_reg_scout, width: 9
  wire :ex2_dcbt_instr_reg_scin
  wire :ex2_dcbt_instr_reg_scout
  wire :ex3_dcbt_instr_reg_scin
  wire :ex3_dcbt_instr_reg_scout
  wire :ex4_dcbt_instr_reg_scin
  wire :ex4_dcbt_instr_reg_scout
  wire :ex2_pfetch_val_reg_scin
  wire :ex2_pfetch_val_reg_scout
  wire :ex3_pfetch_val_reg_scin
  wire :ex3_pfetch_val_reg_scout
  wire :ex4_pfetch_val_reg_scin
  wire :ex4_pfetch_val_reg_scout
  wire :ex5_pfetch_val_reg_scin
  wire :ex5_pfetch_val_reg_scout
  wire :ex6_pfetch_val_reg_scin
  wire :ex6_pfetch_val_reg_scout
  wire :ex2_dcbtst_instr_reg_scin
  wire :ex2_dcbtst_instr_reg_scout
  wire :ex3_dcbtst_instr_reg_scin
  wire :ex3_dcbtst_instr_reg_scout
  wire :ex4_dcbtst_instr_reg_scin
  wire :ex4_dcbtst_instr_reg_scout
  wire :ex2_wchk_instr_reg_scin
  wire :ex2_wchk_instr_reg_scout
  wire :ex3_wchk_instr_reg_scin
  wire :ex3_wchk_instr_reg_scout
  wire :ex4_wchk_instr_reg_scin
  wire :ex4_wchk_instr_reg_scout
  wire :ex2_dcbst_instr_reg_scin
  wire :ex2_dcbst_instr_reg_scout
  wire :ex3_dcbst_instr_reg_scin
  wire :ex3_dcbst_instr_reg_scout
  wire :ex4_dcbst_instr_reg_scin
  wire :ex4_dcbst_instr_reg_scout
  wire :ex2_dcbf_instr_reg_scin
  wire :ex2_dcbf_instr_reg_scout
  wire :ex3_dcbf_instr_reg_scin
  wire :ex3_dcbf_instr_reg_scout
  wire :ex4_dcbf_instr_reg_scin
  wire :ex4_dcbf_instr_reg_scout
  wire :ex2_mtspr_trace_reg_scin
  wire :ex2_mtspr_trace_reg_scout
  wire :ex3_mtspr_trace_reg_scin
  wire :ex3_mtspr_trace_reg_scout
  wire :ex4_mtspr_trace_reg_scin
  wire :ex4_mtspr_trace_reg_scout
  wire :ex2_sync_instr_reg_scin
  wire :ex2_sync_instr_reg_scout
  wire :ex3_sync_instr_reg_scin
  wire :ex3_sync_instr_reg_scout
  wire :ex4_sync_instr_reg_scin
  wire :ex4_sync_instr_reg_scout
  wire :ex2_l_fld_reg_scin, width: 2
  wire :ex2_l_fld_reg_scout, width: 2
  wire :ex3_l_fld_reg_scin, width: 2
  wire :ex3_l_fld_reg_scout, width: 2
  wire :ex4_l_fld_reg_scin, width: 2
  wire :ex4_l_fld_reg_scout, width: 2
  wire :ex5_l_fld_reg_scin, width: 2
  wire :ex5_l_fld_reg_scout, width: 2
  wire :ex2_dcbi_instr_reg_scin
  wire :ex2_dcbi_instr_reg_scout
  wire :ex3_dcbi_instr_reg_scin
  wire :ex3_dcbi_instr_reg_scout
  wire :ex4_dcbi_instr_reg_scin
  wire :ex4_dcbi_instr_reg_scout
  wire :ex2_dcbz_instr_reg_scin
  wire :ex2_dcbz_instr_reg_scout
  wire :ex3_dcbz_instr_reg_scin
  wire :ex3_dcbz_instr_reg_scout
  wire :ex4_dcbz_instr_reg_scin
  wire :ex4_dcbz_instr_reg_scout
  wire :ex2_icbi_instr_reg_scin
  wire :ex2_icbi_instr_reg_scout
  wire :ex3_icbi_instr_reg_scin
  wire :ex3_icbi_instr_reg_scout
  wire :ex4_icbi_instr_reg_scin
  wire :ex4_icbi_instr_reg_scout
  wire :ex2_mbar_instr_reg_scin
  wire :ex2_mbar_instr_reg_scout
  wire :ex3_mbar_instr_reg_scin
  wire :ex3_mbar_instr_reg_scout
  wire :ex4_mbar_instr_reg_scin
  wire :ex4_mbar_instr_reg_scout
  wire :ex2_makeitso_instr_reg_scin
  wire :ex2_makeitso_instr_reg_scout
  wire :ex3_makeitso_instr_reg_scin
  wire :ex3_makeitso_instr_reg_scout
  wire :ex4_makeitso_instr_reg_scin
  wire :ex4_makeitso_instr_reg_scout
  wire :ex2_dci_instr_reg_scin
  wire :ex2_dci_instr_reg_scout
  wire :ex3_dci_instr_reg_scin
  wire :ex3_dci_instr_reg_scout
  wire :ex4_dci_instr_reg_scin
  wire :ex4_dci_instr_reg_scout
  wire :ex2_ici_instr_reg_scin
  wire :ex2_ici_instr_reg_scout
  wire :ex3_ici_instr_reg_scin
  wire :ex3_ici_instr_reg_scout
  wire :ex4_ici_instr_reg_scin
  wire :ex4_ici_instr_reg_scout
  wire :ex2_algebraic_reg_scin
  wire :ex2_algebraic_reg_scout
  wire :ex3_algebraic_reg_scin
  wire :ex3_algebraic_reg_scout
  wire :ex2_strg_index_reg_scin
  wire :ex2_strg_index_reg_scout
  wire :ex3_strg_index_reg_scin
  wire :ex3_strg_index_reg_scout
  wire :ex4_strg_index_reg_scin
  wire :ex4_strg_index_reg_scout
  wire :ex2_resv_instr_reg_scin
  wire :ex2_resv_instr_reg_scout
  wire :ex3_resv_instr_reg_scin
  wire :ex3_resv_instr_reg_scout
  wire :ex4_resv_instr_reg_scin
  wire :ex4_resv_instr_reg_scout
  wire :ex2_mutex_hint_reg_scin
  wire :ex2_mutex_hint_reg_scout
  wire :ex3_mutex_hint_reg_scin
  wire :ex3_mutex_hint_reg_scout
  wire :ex4_mutex_hint_reg_scin
  wire :ex4_mutex_hint_reg_scout
  wire :ex2_load_instr_reg_scin
  wire :ex2_load_instr_reg_scout
  wire :ex3_load_instr_reg_scin
  wire :ex3_load_instr_reg_scout
  wire :ex4_load_instr_reg_scin
  wire :ex4_load_instr_reg_scout
  wire :ex2_store_instr_reg_scin
  wire :ex2_store_instr_reg_scout
  wire :ex3_store_instr_reg_scin
  wire :ex3_store_instr_reg_scout
  wire :ex4_store_instr_reg_scin
  wire :ex4_store_instr_reg_scout
  wire :ex4_le_mode_reg_scin
  wire :ex4_le_mode_reg_scout
  wire :ex5_wimge_i_bits_reg_scin
  wire :ex5_wimge_i_bits_reg_scout
  wire :ex2_axu_op_val_reg_scin
  wire :ex2_axu_op_val_reg_scout
  wire :ex3_axu_op_val_reg_scin
  wire :ex3_axu_op_val_reg_scout
  wire :ex4_axu_op_val_reg_scin
  wire :ex4_axu_op_val_reg_scout
  wire :ex5_axu_op_val_reg_scin
  wire :ex5_axu_op_val_reg_scout
  wire :ex2_upd_form_reg_scin
  wire :ex2_upd_form_reg_scout
  wire :ex3_upd_form_reg_scin
  wire :ex3_upd_form_reg_scout
  wire :ex2_axu_instr_type_reg_scin, width: 3
  wire :ex2_axu_instr_type_reg_scout, width: 3
  wire :ex3_axu_instr_type_reg_scin, width: 3
  wire :ex3_axu_instr_type_reg_scout, width: 3
  wire :ex5_load_hit_reg_scin
  wire :ex5_load_hit_reg_scout
  wire :ex6_load_hit_reg_scin
  wire :ex6_load_hit_reg_scout
  wire :ex5_usr_bits_reg_scin, width: 4
  wire :ex5_usr_bits_reg_scout, width: 4
  wire :ex5_classid_reg_scin, width: 2
  wire :ex5_classid_reg_scout, width: 2
  wire :ex5_derat_setHold_reg_scin
  wire :ex5_derat_setHold_reg_scout
  wire :ex5_axu_wren_reg_scin
  wire :ex5_axu_wren_reg_scout
  wire :ex6_axu_wren_reg_scin
  wire :ex6_axu_wren_reg_scout
  wire :ex5_lq_ta_gpr_reg_scin, width: 9
  wire :ex5_lq_ta_gpr_reg_scout, width: 9
  wire :ex6_lq_ta_gpr_reg_scin, width: 6
  wire :ex6_lq_ta_gpr_reg_scout, width: 6
  wire :ex5_load_le_reg_scin
  wire :ex5_load_le_reg_scout
  wire :ex2_th_fld_c_reg_scin
  wire :ex2_th_fld_c_reg_scout
  wire :ex3_th_fld_c_reg_scin
  wire :ex3_th_fld_c_reg_scout
  wire :ex4_th_fld_c_reg_scin
  wire :ex4_th_fld_c_reg_scout
  wire :ex2_th_fld_l2_reg_scin
  wire :ex2_th_fld_l2_reg_scout
  wire :ex3_th_fld_l2_reg_scin
  wire :ex3_th_fld_l2_reg_scout
  wire :ex4_th_fld_l2_reg_scin
  wire :ex4_th_fld_l2_reg_scout
  wire :ex2_dcbtls_instr_reg_scin
  wire :ex2_dcbtls_instr_reg_scout
  wire :ex3_dcbtls_instr_reg_scin
  wire :ex3_dcbtls_instr_reg_scout
  wire :ex4_dcbtls_instr_reg_scin
  wire :ex4_dcbtls_instr_reg_scout
  wire :ex2_dcbtstls_instr_reg_scin
  wire :ex2_dcbtstls_instr_reg_scout
  wire :ex3_dcbtstls_instr_reg_scin
  wire :ex3_dcbtstls_instr_reg_scout
  wire :ex4_dcbtstls_instr_reg_scin
  wire :ex4_dcbtstls_instr_reg_scout
  wire :ex2_dcblc_instr_reg_scin
  wire :ex2_dcblc_instr_reg_scout
  wire :ex3_dcblc_instr_reg_scin
  wire :ex3_dcblc_instr_reg_scout
  wire :ex4_dcblc_instr_reg_scin
  wire :ex4_dcblc_instr_reg_scout
  wire :ex2_icblc_l2_instr_reg_scin
  wire :ex2_icblc_l2_instr_reg_scout
  wire :ex3_icblc_l2_instr_reg_scin
  wire :ex3_icblc_l2_instr_reg_scout
  wire :ex4_icblc_l2_instr_reg_scin
  wire :ex4_icblc_l2_instr_reg_scout
  wire :ex2_icbt_l2_instr_reg_scin
  wire :ex2_icbt_l2_instr_reg_scout
  wire :ex3_icbt_l2_instr_reg_scin
  wire :ex3_icbt_l2_instr_reg_scout
  wire :ex4_icbt_l2_instr_reg_scin
  wire :ex4_icbt_l2_instr_reg_scout
  wire :ex2_icbtls_l2_instr_reg_scin
  wire :ex2_icbtls_l2_instr_reg_scout
  wire :ex3_icbtls_l2_instr_reg_scin
  wire :ex3_icbtls_l2_instr_reg_scout
  wire :ex4_icbtls_l2_instr_reg_scin
  wire :ex4_icbtls_l2_instr_reg_scout
  wire :ex2_tlbsync_instr_reg_scin
  wire :ex2_tlbsync_instr_reg_scout
  wire :ex3_tlbsync_instr_reg_scin
  wire :ex3_tlbsync_instr_reg_scout
  wire :ex4_tlbsync_instr_reg_scin
  wire :ex4_tlbsync_instr_reg_scout
  wire :ex2_ldst_falign_reg_scin
  wire :ex2_ldst_falign_reg_scout
  wire :ex2_ldst_fexcpt_reg_scin
  wire :ex2_ldst_fexcpt_reg_scout
  wire :ex3_ldst_fexcpt_reg_scin
  wire :ex3_ldst_fexcpt_reg_scout
  wire :ex5_load_miss_reg_scin
  wire :ex5_load_miss_reg_scout
  wire :xudbg1_dir_reg_reg_scin, width: 10
  wire :xudbg1_dir_reg_reg_scout, width: 10
  wire :xudbg1_parity_reg_reg_scin, width: 4
  wire :xudbg1_parity_reg_reg_scout, width: 4
  wire :xudbg2_tag_reg_scin, width: 30
  wire :xudbg2_tag_reg_scout, width: 30
  wire :stq4_dcarr_wren_reg_scin
  wire :stq4_dcarr_wren_reg_scout
  wire :ex2_sgpr_instr_reg_scin
  wire :ex2_sgpr_instr_reg_scout
  wire :ex2_saxu_instr_reg_scin
  wire :ex2_saxu_instr_reg_scout
  wire :ex2_sdp_instr_reg_scin
  wire :ex2_sdp_instr_reg_scout
  wire :ex2_tgpr_instr_reg_scin
  wire :ex2_tgpr_instr_reg_scout
  wire :ex2_taxu_instr_reg_scin
  wire :ex2_taxu_instr_reg_scout
  wire :ex2_tdp_instr_reg_scin
  wire :ex2_tdp_instr_reg_scout
  wire :ex3_sgpr_instr_reg_scin
  wire :ex3_sgpr_instr_reg_scout
  wire :ex3_saxu_instr_reg_scin
  wire :ex3_saxu_instr_reg_scout
  wire :ex3_sdp_instr_reg_scin
  wire :ex3_sdp_instr_reg_scout
  wire :ex3_tgpr_instr_reg_scin
  wire :ex3_tgpr_instr_reg_scout
  wire :ex3_taxu_instr_reg_scin
  wire :ex3_taxu_instr_reg_scout
  wire :ex3_tdp_instr_reg_scin
  wire :ex3_tdp_instr_reg_scout
  wire :ex4_sgpr_instr_reg_scin
  wire :ex4_sgpr_instr_reg_scout
  wire :ex4_saxu_instr_reg_scin
  wire :ex4_saxu_instr_reg_scout
  wire :ex4_sdp_instr_reg_scin
  wire :ex4_sdp_instr_reg_scout
  wire :ex4_tgpr_instr_reg_scin
  wire :ex4_tgpr_instr_reg_scout
  wire :ex4_taxu_instr_reg_scin
  wire :ex4_taxu_instr_reg_scout
  wire :ex4_tdp_instr_reg_scin
  wire :ex4_tdp_instr_reg_scout
  wire :ex5_mftgpr_val_reg_scin
  wire :ex5_mftgpr_val_reg_scout
  wire :ex4_moveOp_val_reg_scin
  wire :ex4_moveOp_val_reg_scout
  wire :stq6_moveOp_val_reg_scin
  wire :stq6_moveOp_val_reg_scout
  wire :ex3_undef_touch_reg_scin
  wire :ex3_undef_touch_reg_scout
  wire :ex4_undef_touch_reg_scin
  wire :ex4_undef_touch_reg_scout
  wire :ex4_blkable_touch_reg_scin
  wire :ex4_blkable_touch_reg_scout
  wire :ex5_blk_touch_reg_scin
  wire :ex5_blk_touch_reg_scout
  wire :ex6_blk_touch_reg_scin
  wire :ex6_blk_touch_reg_scout
  wire :ex3_eff_addr_reg_scin, width: 64
  wire :ex3_eff_addr_reg_scout, width: 64
  wire :ex4_eff_addr_reg_scin, width: 64
  wire :ex4_eff_addr_reg_scout, width: 64
  wire :ex5_eff_addr_reg_scin, width: 64
  wire :ex5_eff_addr_reg_scout, width: 64
  wire :ex3_undef_lockset_reg_scin
  wire :ex3_undef_lockset_reg_scout
  wire :ex4_undef_lockset_reg_scin
  wire :ex4_undef_lockset_reg_scout
  wire :ex5_unable_2lock_reg_scin
  wire :ex5_unable_2lock_reg_scout
  wire :ex6_stq5_unable_2lock_reg_scin
  wire :ex6_stq5_unable_2lock_reg_scout
  wire :ex5_dacrw_cmpr_reg_scin, width: 4
  wire :ex5_dacrw_cmpr_reg_scout, width: 4
  wire :ex6_dacrw_cmpr_reg_scin, width: 4
  wire :ex6_dacrw_cmpr_reg_scout, width: 4
  wire :ex3_stq_val_req_reg_scin
  wire :ex3_stq_val_req_reg_scout
  wire :ex4_stq_val_req_reg_scin
  wire :ex4_stq_val_req_reg_scout
  wire :ex5_load_instr_reg_scin
  wire :ex5_load_instr_reg_scout
  wire :ex2_mword_instr_reg_scin
  wire :ex2_mword_instr_reg_scout
  wire :ex3_mword_instr_reg_scin
  wire :ex3_mword_instr_reg_scout
  wire :stq4_store_miss_reg_scin
  wire :stq4_store_miss_reg_scout
  wire :ex5_perf_dcbt_reg_scin
  wire :ex5_perf_dcbt_reg_scout
  wire :spr_ccr2_ap_reg_scin
  wire :spr_ccr2_ap_reg_scout
  wire :spr_ccr2_en_trace_reg_scin
  wire :spr_ccr2_en_trace_reg_scout
  wire :spr_ccr2_ucode_dis_reg_scin
  wire :spr_ccr2_ucode_dis_reg_scout
  wire :spr_ccr2_notlb_reg_scin
  wire :spr_ccr2_notlb_reg_scout
  wire :clkg_ctl_override_reg_scin
  wire :clkg_ctl_override_reg_scout
  wire :spr_xucr0_wlk_reg_scin
  wire :spr_xucr0_wlk_reg_scout
  wire :spr_xucr0_mbar_ack_reg_scin
  wire :spr_xucr0_mbar_ack_reg_scout
  wire :spr_xucr0_tlbsync_reg_scin
  wire :spr_xucr0_tlbsync_reg_scout
  wire :spr_xucr0_dcdis_reg_scin
  wire :spr_xucr0_dcdis_reg_scout
  wire :spr_xucr0_aflsta_reg_scin
  wire :spr_xucr0_aflsta_reg_scout
  wire :spr_xucr0_flsta_reg_scin
  wire :spr_xucr0_flsta_reg_scout
  wire :spr_xucr0_mddp_reg_scin
  wire :spr_xucr0_mddp_reg_scout
  wire :spr_xucr0_mdcp_reg_scin
  wire :spr_xucr0_mdcp_reg_scout
  wire :spr_xucr4_mmu_mchk_reg_scin
  wire :spr_xucr4_mmu_mchk_reg_scout
  wire :spr_xucr4_mddmh_reg_scin
  wire :spr_xucr4_mddmh_reg_scout
  wire :spr_xucr0_en_trace_um_reg_scin
  wire :spr_xucr0_en_trace_um_reg_scout
  wire :ex1_lsu_64bit_mode_reg_scin
  wire :ex1_lsu_64bit_mode_reg_scout
  wire :ex2_lsu_64bit_agen_reg_scin
  wire :ex2_lsu_64bit_agen_reg_scout
  wire :ex3_lsu_64bit_agen_reg_scin
  wire :ex3_lsu_64bit_agen_reg_scout
  wire :ex4_lsu_64bit_agen_reg_scin
  wire :ex4_lsu_64bit_agen_reg_scout
  wire :ex4_local_dcbf_reg_scin
  wire :ex4_local_dcbf_reg_scout
  wire :ex2_msgsnd_instr_reg_scin
  wire :ex2_msgsnd_instr_reg_scout
  wire :ex3_msgsnd_instr_reg_scin
  wire :ex3_msgsnd_instr_reg_scout
  wire :ex4_msgsnd_instr_reg_scin
  wire :ex4_msgsnd_instr_reg_scout
  wire :ex4_load_type_reg_scin
  wire :ex4_load_type_reg_scout
  wire :ex4_gath_load_reg_scin
  wire :ex4_gath_load_reg_scout
  wire :ex4_l2load_type_reg_scin
  wire :ex4_l2load_type_reg_scout
  wire :ex5_lq_wren_reg_scin
  wire :ex5_lq_wren_reg_scout
  wire :ex6_lq_wren_reg_scin
  wire :ex6_lq_wren_reg_scout
  wire :ex2_ldawx_instr_reg_scin
  wire :ex2_ldawx_instr_reg_scout
  wire :ex3_ldawx_instr_reg_scin
  wire :ex3_ldawx_instr_reg_scout
  wire :ex4_ldawx_instr_reg_scin
  wire :ex4_ldawx_instr_reg_scout
  wire :ex5_ldawx_instr_reg_scin
  wire :ex5_ldawx_instr_reg_scout
  wire :ex2_wclr_instr_reg_scin
  wire :ex2_wclr_instr_reg_scout
  wire :ex3_wclr_instr_reg_scin
  wire :ex3_wclr_instr_reg_scout
  wire :ex4_wclr_instr_reg_scin
  wire :ex4_wclr_instr_reg_scout
  wire :ex4_opsize_enc_reg_scin, width: 3
  wire :ex4_opsize_enc_reg_scout, width: 3
  wire :ex5_opsize_enc_reg_scin, width: 3
  wire :ex5_opsize_enc_reg_scout, width: 3
  wire :ex2_itag_reg_scin, width: 7
  wire :ex2_itag_reg_scout, width: 7
  wire :ex3_itag_reg_scin, width: 7
  wire :ex3_itag_reg_scout, width: 7
  wire :ex4_itag_reg_scin, width: 7
  wire :ex4_itag_reg_scout, width: 7
  wire :ex5_itag_reg_scin, width: 7
  wire :ex5_itag_reg_scout, width: 7
  wire :ex6_itag_reg_scin, width: 7
  wire :ex6_itag_reg_scout, width: 7
  wire :ex5_drop_rel_reg_scin
  wire :ex5_drop_rel_reg_scout
  wire :ex2_icswx_instr_reg_scin
  wire :ex2_icswx_instr_reg_scout
  wire :ex3_icswx_instr_reg_scin
  wire :ex3_icswx_instr_reg_scout
  wire :ex4_icswx_instr_reg_scin
  wire :ex4_icswx_instr_reg_scout
  wire :ex2_icswxdot_instr_reg_scin
  wire :ex2_icswxdot_instr_reg_scout
  wire :ex3_icswxdot_instr_reg_scin
  wire :ex3_icswxdot_instr_reg_scout
  wire :ex4_icswxdot_instr_reg_scin
  wire :ex4_icswxdot_instr_reg_scout
  wire :ex2_icswx_epid_reg_scin
  wire :ex2_icswx_epid_reg_scout
  wire :ex3_icswx_epid_reg_scin
  wire :ex3_icswx_epid_reg_scout
  wire :ex4_icswx_epid_reg_scin
  wire :ex4_icswx_epid_reg_scout
  wire :ex5_icswx_epid_reg_scin
  wire :ex5_icswx_epid_reg_scout
  wire :ex4_c_inh_drop_op_reg_scin
  wire :ex4_c_inh_drop_op_reg_scout
  wire :rel2_axu_wren_reg_scin
  wire :rel2_axu_wren_reg_scout
  wire :stq2_axu_val_reg_scin
  wire :stq2_axu_val_reg_scout
  wire :stq3_axu_val_reg_scin
  wire :stq3_axu_val_reg_scout
  wire :stq4_axu_val_reg_scin
  wire :stq4_axu_val_reg_scout
  wire :stq4_store_hit_reg_scin
  wire :stq4_store_hit_reg_scout
  wire :stq5_store_hit_reg_scin
  wire :stq5_store_hit_reg_scout
  wire :stq6_store_hit_reg_scin
  wire :stq6_store_hit_reg_scout
  wire :rel2_ta_gpr_reg_scin, width: 9
  wire :rel2_ta_gpr_reg_scout, width: 9
  wire :rv1_binv_val_reg_scin
  wire :rv1_binv_val_reg_scout
  wire :ex0_binv_val_reg_scin
  wire :ex0_binv_val_reg_scout
  wire :ex1_binv_val_reg_scin
  wire :ex1_binv_val_reg_scout
  wire :ex2_binv_val_reg_scin
  wire :ex2_binv_val_reg_scout
  wire :ex3_binv_val_reg_scin
  wire :ex3_binv_val_reg_scout
  wire :ex4_binv_val_reg_scin
  wire :ex4_binv_val_reg_scout
  wire :ex0_derat_snoop_val_reg_scin
  wire :ex0_derat_snoop_val_reg_scout
  wire :ex1_derat_snoop_val_reg_scin
  wire :ex1_derat_snoop_val_reg_scout
  wire :spr_msr_fp_reg_scin
  wire :spr_msr_fp_reg_scout
  wire :spr_msr_spv_reg_scin
  wire :spr_msr_spv_reg_scout
  wire :spr_msr_gs_reg_scin
  wire :spr_msr_gs_reg_scout
  wire :spr_msr_pr_reg_scin
  wire :spr_msr_pr_reg_scout
  wire :spr_msr_ds_reg_scin
  wire :spr_msr_ds_reg_scout
  wire :spr_msr_de_reg_scin
  wire :spr_msr_de_reg_scout
  wire :spr_dbcr0_idm_reg_scin
  wire :spr_dbcr0_idm_reg_scout
  wire :spr_epcr_duvd_reg_scin
  wire :spr_epcr_duvd_reg_scout
  wire :spr_lpidr_reg_scin, width: 8
  wire :spr_lpidr_reg_scout, width: 8
  wire :spr_pid_reg_spr_pid_reg_0_spr_pid_reg_scin, width: 14
  wire :spr_pid_reg_spr_pid_reg_0_spr_pid_reg_scout, width: 14
  wire :spr_pid_reg_spr_pid_reg_0_spr_pid_reg_dout, width: 14
  wire :ex3_icswx_gs_reg_scin
  wire :ex3_icswx_gs_reg_scout
  wire :ex3_icswx_pr_reg_scin
  wire :ex3_icswx_pr_reg_scout
  wire :ex4_icswx_ct_val_reg_scin
  wire :ex4_icswx_ct_val_reg_scout
  wire :ex4_icswx_ct_reg_scin, width: 2
  wire :ex4_icswx_ct_reg_scout, width: 2
  wire :dbg_int_en_reg_scin
  wire :dbg_int_en_reg_scout
  wire :ex5_ttype_reg_scin, width: 6
  wire :ex5_ttype_reg_scout, width: 6
  wire :ex4_wNComp_rcvd_reg_scin
  wire :ex4_wNComp_rcvd_reg_scout
  wire :ex4_wNComp_reg_scin
  wire :ex4_wNComp_reg_scout
  wire :ex5_wNComp_reg_scin
  wire :ex5_wNComp_reg_scout
  wire :ex5_wNComp_cr_upd_reg_scin
  wire :ex5_wNComp_cr_upd_reg_scout
  wire :ex5_dvc_en_reg_scin, width: 2
  wire :ex5_dvc_en_reg_scout, width: 2
  wire :ex6_dvc_en_reg_scin, width: 2
  wire :ex6_dvc_en_reg_scout, width: 2
  wire :ex4_is_inval_op_reg_scin
  wire :ex4_is_inval_op_reg_scout
  wire :ex4_l1_lock_set_reg_scin
  wire :ex4_l1_lock_set_reg_scout
  wire :ex5_l1_lock_set_reg_scin
  wire :ex5_l1_lock_set_reg_scout
  wire :ex4_lock_clr_reg_scin
  wire :ex4_lock_clr_reg_scout
  wire :ex5_lock_clr_reg_scin
  wire :ex5_lock_clr_reg_scout
  wire :ex2_sfx_val_reg_scin
  wire :ex2_sfx_val_reg_scout
  wire :ex3_sfx_val_reg_scin
  wire :ex3_sfx_val_reg_scout
  wire :ex4_sfx_val_reg_scin
  wire :ex4_sfx_val_reg_scout
  wire :ex2_ucode_val_reg_scin
  wire :ex2_ucode_val_reg_scout
  wire :ex3_ucode_val_reg_scin
  wire :ex3_ucode_val_reg_scout
  wire :ex4_ucode_val_reg_scin
  wire :ex4_ucode_val_reg_scout
  wire :ex2_ucode_cnt_reg_scin, width: 3
  wire :ex2_ucode_cnt_reg_scout, width: 3
  wire :ex3_ucode_cnt_reg_scin, width: 3
  wire :ex3_ucode_cnt_reg_scout, width: 3
  wire :ex2_ucode_op_reg_scin
  wire :ex2_ucode_op_reg_scout
  wire :ex3_ucode_op_reg_scin
  wire :ex3_ucode_op_reg_scout
  wire :ex4_ucode_op_reg_scin
  wire :ex4_ucode_op_reg_scout
  wire :ex6_lq_comp_rpt_reg_scin
  wire :ex6_lq_comp_rpt_reg_scout
  wire :lq0_iu_execute_vld_reg_scin
  wire :lq0_iu_execute_vld_reg_scout
  wire :lq0_iu_itag_reg_scin, width: 7
  wire :lq0_iu_itag_reg_scout, width: 7
  wire :lq0_iu_flush2ucode_type_reg_scin
  wire :lq0_iu_flush2ucode_type_reg_scout
  wire :lq0_iu_recirc_val_reg_scin
  wire :lq0_iu_recirc_val_reg_scout
  wire :lq0_iu_flush2ucode_reg_scin
  wire :lq0_iu_flush2ucode_reg_scout
  wire :lq0_iu_dear_val_reg_scin
  wire :lq0_iu_dear_val_reg_scout
  wire :lq0_iu_eff_addr_reg_scin, width: 64
  wire :lq0_iu_eff_addr_reg_scout, width: 64
  wire :lq0_iu_n_flush_reg_scin
  wire :lq0_iu_n_flush_reg_scout
  wire :lq0_iu_np1_flush_reg_scin
  wire :lq0_iu_np1_flush_reg_scout
  wire :lq0_iu_exception_val_reg_scin
  wire :lq0_iu_exception_val_reg_scout
  wire :lq0_iu_exception_reg_scin, width: 6
  wire :lq0_iu_exception_reg_scout, width: 6
  wire :lq0_iu_dacr_type_reg_scin
  wire :lq0_iu_dacr_type_reg_scout
  wire :lq0_iu_dacrw_reg_scin, width: 4
  wire :lq0_iu_dacrw_reg_scout, width: 4
  wire :lq0_iu_instr_reg_scin, width: 32
  wire :lq0_iu_instr_reg_scout, width: 32
  wire :ex5_spec_load_miss_reg_scin
  wire :ex5_spec_load_miss_reg_scout
  wire :ex5_spec_itag_vld_reg_scin
  wire :ex5_spec_itag_vld_reg_scout
  wire :ex5_spec_itag_reg_scin, width: 7
  wire :ex5_spec_itag_reg_scout, width: 7
  wire :ex5_spec_tid_reg_scin
  wire :ex5_spec_tid_reg_scout
  wire :ex5_blk_pf_load_reg_scin
  wire :ex5_blk_pf_load_reg_scout
  wire :ex5_lq_wNComp_val_reg_scin
  wire :ex5_lq_wNComp_val_reg_scout
  wire :ex6_lq_wNComp_val_reg_scin
  wire :ex6_lq_wNComp_val_reg_scout
  wire :ex5_wNComp_ord_reg_scin
  wire :ex5_wNComp_ord_reg_scout
  wire :ex5_restart_val_reg_scin
  wire :ex5_restart_val_reg_scout
  wire :ex5_derat_restart_reg_scin
  wire :ex5_derat_restart_reg_scout
  wire :ex6_derat_restart_reg_scin
  wire :ex6_derat_restart_reg_scout
  wire :ex5_dir_restart_reg_scin
  wire :ex5_dir_restart_reg_scout
  wire :ex6_dir_restart_reg_scin
  wire :ex6_dir_restart_reg_scout
  wire :ex5_dec_restart_reg_scin
  wire :ex5_dec_restart_reg_scout
  wire :ex6_dec_restart_reg_scin
  wire :ex6_dec_restart_reg_scout
  wire :ex4_derat_itagHit_reg_scin
  wire :ex4_derat_itagHit_reg_scout
  wire :ex6_stq_restart_val_reg_scin
  wire :ex6_stq_restart_val_reg_scout
  wire :ex6_restart_val_reg_scin
  wire :ex6_restart_val_reg_scout
  wire :ex5_execute_vld_reg_scin
  wire :ex5_execute_vld_reg_scout
  wire :ex5_flush2ucode_type_reg_scin
  wire :ex5_flush2ucode_type_reg_scout
  wire :ex5_recirc_val_reg_scin
  wire :ex5_recirc_val_reg_scout
  wire :ex5_wchkall_cplt_reg_scin
  wire :ex5_wchkall_cplt_reg_scout
  wire :ex6_misalign_flush_reg_scin
  wire :ex6_misalign_flush_reg_scout
  wire :ldq_idle_reg_scin
  wire :ldq_idle_reg_scout
  wire :ex4_strg_gate_reg_scin
  wire :ex4_strg_gate_reg_scout
  wire :ex4_lswx_restart_reg_scin
  wire :ex4_lswx_restart_reg_scout
  wire :ex4_icswx_restart_reg_scin
  wire :ex4_icswx_restart_reg_scout
  wire :ex4_is_sync_reg_scin
  wire :ex4_is_sync_reg_scout
  wire :rel2_xu_wren_reg_scin
  wire :rel2_xu_wren_reg_scout
  wire :stq2_store_val_reg_scin
  wire :stq2_store_val_reg_scout
  wire :stq3_store_val_reg_scin
  wire :stq3_store_val_reg_scout
  wire :stq4_store_val_reg_scin
  wire :stq4_store_val_reg_scout
  wire :stq6_itag_reg_scin, width: 7
  wire :stq6_itag_reg_scout, width: 7
  wire :stq6_tgpr_reg_scin, width: 9
  wire :stq6_tgpr_reg_scout, width: 9
  wire :stq2_thrd_id_reg_scin
  wire :stq2_thrd_id_reg_scout
  wire :stq3_thrd_id_reg_scin
  wire :stq3_thrd_id_reg_scout
  wire :stq4_thrd_id_reg_scin
  wire :stq4_thrd_id_reg_scout
  wire :stq5_thrd_id_reg_scin
  wire :stq5_thrd_id_reg_scout
  wire :stq6_thrd_id_reg_scin
  wire :stq6_thrd_id_reg_scout
  wire :stq7_thrd_id_reg_scin
  wire :stq7_thrd_id_reg_scout
  wire :stq8_thrd_id_reg_scin
  wire :stq8_thrd_id_reg_scout
  wire :stq2_mftgpr_val_reg_scin
  wire :stq2_mftgpr_val_reg_scout
  wire :stq3_mftgpr_val_reg_scin
  wire :stq3_mftgpr_val_reg_scout
  wire :stq4_mftgpr_val_reg_scin
  wire :stq4_mftgpr_val_reg_scout
  wire :stq5_mftgpr_val_reg_scin
  wire :stq5_mftgpr_val_reg_scout
  wire :stq6_mftgpr_val_reg_scin
  wire :stq6_mftgpr_val_reg_scout
  wire :stq7_mftgpr_val_reg_scin
  wire :stq7_mftgpr_val_reg_scout
  wire :stq8_mftgpr_val_reg_scin
  wire :stq8_mftgpr_val_reg_scout
  wire :stq2_mfdpf_val_reg_scin
  wire :stq2_mfdpf_val_reg_scout
  wire :stq3_mfdpf_val_reg_scin
  wire :stq3_mfdpf_val_reg_scout
  wire :stq4_mfdpf_val_reg_scin
  wire :stq4_mfdpf_val_reg_scout
  wire :stq5_mfdpf_val_reg_scin
  wire :stq5_mfdpf_val_reg_scout
  wire :stq2_mfdpa_val_reg_scin
  wire :stq2_mfdpa_val_reg_scout
  wire :stq3_mfdpa_val_reg_scin
  wire :stq3_mfdpa_val_reg_scout
  wire :stq4_mfdpa_val_reg_scin
  wire :stq4_mfdpa_val_reg_scout
  wire :stq5_mfdpa_val_reg_scin
  wire :stq5_mfdpa_val_reg_scout
  wire :stq6_mfdpa_val_reg_scin
  wire :stq6_mfdpa_val_reg_scout
  wire :stq2_ci_reg_scin
  wire :stq2_ci_reg_scout
  wire :stq3_ci_reg_scin
  wire :stq3_ci_reg_scout
  wire :stq2_resv_reg_scin
  wire :stq2_resv_reg_scout
  wire :stq3_resv_reg_scin
  wire :stq3_resv_reg_scout
  wire :stq2_wclr_val_reg_scin
  wire :stq2_wclr_val_reg_scout
  wire :stq3_wclr_val_reg_scin
  wire :stq3_wclr_val_reg_scout
  wire :stq4_wclr_val_reg_scin
  wire :stq4_wclr_val_reg_scout
  wire :stq2_wclr_all_set_reg_scin
  wire :stq2_wclr_all_set_reg_scout
  wire :stq3_wclr_all_set_reg_scin
  wire :stq3_wclr_all_set_reg_scout
  wire :stq4_wclr_all_set_reg_scin
  wire :stq4_wclr_all_set_reg_scout
  wire :stq2_epid_val_reg_scin
  wire :stq2_epid_val_reg_scout
  wire :stq4_rec_stcx_reg_scin
  wire :stq4_rec_stcx_reg_scout
  wire :stq3_icswx_data_reg_scin, width: 25
  wire :stq3_icswx_data_reg_scout, width: 25
  wire :ex2_cr_fld_reg_scin, width: 5
  wire :ex2_cr_fld_reg_scout, width: 5
  wire :ex3_cr_fld_reg_scin, width: 5
  wire :ex3_cr_fld_reg_scout, width: 5
  wire :ex4_cr_fld_reg_scin, width: 5
  wire :ex4_cr_fld_reg_scout, width: 5
  wire :ex5_cr_fld_reg_scin, width: 5
  wire :ex5_cr_fld_reg_scout, width: 5
  wire :dir_arr_rd_val_reg_scin
  wire :dir_arr_rd_val_reg_scout
  wire :dir_arr_rd_tid_reg_scin
  wire :dir_arr_rd_tid_reg_scout
  wire :dir_arr_rd_rv1_val_reg_scin
  wire :dir_arr_rd_rv1_val_reg_scout
  wire :dir_arr_rd_ex0_done_reg_scin
  wire :dir_arr_rd_ex0_done_reg_scout
  wire :dir_arr_rd_ex1_done_reg_scin
  wire :dir_arr_rd_ex1_done_reg_scout
  wire :dir_arr_rd_ex2_done_reg_scin
  wire :dir_arr_rd_ex2_done_reg_scout
  wire :dir_arr_rd_ex3_done_reg_scin
  wire :dir_arr_rd_ex3_done_reg_scout
  wire :dir_arr_rd_ex4_done_reg_scin
  wire :dir_arr_rd_ex4_done_reg_scout
  wire :dir_arr_rd_ex5_done_reg_scin
  wire :dir_arr_rd_ex5_done_reg_scout
  wire :dir_arr_rd_ex6_done_reg_scin
  wire :dir_arr_rd_ex6_done_reg_scout
  wire :pc_lq_ram_active_reg_scin
  wire :pc_lq_ram_active_reg_scout
  wire :lq_pc_ram_data_val_reg_scin
  wire :lq_pc_ram_data_val_reg_scout
  wire :ex1_stg_act_reg_scin
  wire :ex1_stg_act_reg_scout
  wire :ex2_stg_act_reg_scin
  wire :ex2_stg_act_reg_scout
  wire :ex3_stg_act_reg_scin
  wire :ex3_stg_act_reg_scout
  wire :ex4_stg_act_reg_scin
  wire :ex4_stg_act_reg_scout
  wire :ex5_stg_act_reg_scin
  wire :ex5_stg_act_reg_scout
  wire :ex6_stg_act_reg_scin
  wire :ex6_stg_act_reg_scout
  wire :binv2_stg_act_reg_scin
  wire :binv2_stg_act_reg_scout
  wire :binv3_stg_act_reg_scin
  wire :binv3_stg_act_reg_scout
  wire :binv4_stg_act_reg_scin
  wire :binv4_stg_act_reg_scout
  wire :binv5_stg_act_reg_scin
  wire :binv5_stg_act_reg_scout
  wire :binv6_stg_act_reg_scin
  wire :binv6_stg_act_reg_scout
  wire :stq2_stg_act_reg_scin
  wire :stq2_stg_act_reg_scout
  wire :stq3_stg_act_reg_scin
  wire :stq3_stg_act_reg_scout
  wire :stq4_stg_act_reg_scin
  wire :stq4_stg_act_reg_scout
  wire :stq5_stg_act_reg_scin
  wire :stq5_stg_act_reg_scout
  wire :ex5_eff_addr_d_31_0, width: 32
  wire :ex5_eff_addr_d_63_32, width: 32
  wire :ex4_icswx_ct_d_0_0
  wire :ex4_icswx_ct_d_1_1
  wire :ex3_icswx_ct_0_0
  wire :ex3_icswx_ct_1_1
  wire :stq2_icswx_epid_21_0, width: 22
  wire :stq2_icswx_epid_24_22, width: 3
  wire :stq2_icswx_nepid_21_0, width: 22
  wire :stq2_icswx_nepid_24_22, width: 3
  wire :ex5_cr_wd_0_0
  wire :op_sel_8_8
  wire :op_sel_9_9
  wire :op_sel_10_10
  wire :op_sel_11_11
  wire :op_sel_12_12
  wire :op_sel_13_13
  wire :op_sel_14_14
  wire :op_sel_15_15
  wire :byte_en_0_0
  wire :byte_en_1_1
  wire :byte_en_2_2
  wire :byte_en_3_3
  wire :byte_en_4_4
  wire :byte_en_5_5
  wire :byte_en_6_6
  wire :byte_en_7_7
  wire :byte_en_8_8
  wire :byte_en_9_9
  wire :byte_en_10_10
  wire :byte_en_11_11
  wire :byte_en_12_12
  wire :byte_en_13_13
  wire :byte_en_14_14
  wire :byte_en_15_15
  wire :dcc_spr_spr_xudbg1_watch_3_3

  instance :fgen, LqFgen
  port :ex0_i0_vld_q => [:fgen, :ex0_i0_vld]
  port :ex0_i0_ucode_preissue_q => [:fgen, :ex0_i0_ucode_preissue]
  port :ex0_i0_2ucode_q => [:fgen, :ex0_i0_2ucode]
  port :ex0_i0_ucode_cnt_q => [:fgen, :ex0_i0_ucode_cnt]
  port :ex0_i1_vld_q => [:fgen, :ex0_i1_vld]
  port :ex0_i1_ucode_preissue_q => [:fgen, :ex0_i1_ucode_preissue]
  port :ex0_i1_2ucode_q => [:fgen, :ex0_i1_2ucode]
  port :ex0_i1_ucode_cnt_q => [:fgen, :ex0_i1_ucode_cnt]
  port :dec_dcc_ex1_expt_det => [:fgen, :dec_dcc_ex1_expt_det]
  port :dec_dcc_ex1_priv_prog => [:fgen, :dec_dcc_ex1_priv_prog]
  port :dec_dcc_ex1_hypv_prog => [:fgen, :dec_dcc_ex1_hypv_prog]
  port :dec_dcc_ex1_illeg_prog => [:fgen, :dec_dcc_ex1_illeg_prog]
  port :dec_dcc_ex1_dlock_excp => [:fgen, :dec_dcc_ex1_dlock_excp]
  port :dec_dcc_ex1_ilock_excp => [:fgen, :dec_dcc_ex1_ilock_excp]
  port :dec_dcc_ex1_ehpriv_excp => [:fgen, :dec_dcc_ex1_ehpriv_excp]
  port :byp_dcc_ex2_req_aborted => [:fgen, :byp_dcc_ex2_req_aborted]
  port :ex3_stg_act_q => [:fgen, :ex3_stg_act]
  port :ex4_stg_act_q => [:fgen, :ex4_stg_act]
  port :dec_dcc_ex1_thrd_id => [:fgen, :ex1_thrd_id]
  port :ex2_thrd_id_q => [:fgen, :ex2_thrd_id]
  port :ex3_thrd_id_q => [:fgen, :ex3_thrd_id]
  port :ex4_thrd_id_q => [:fgen, :ex4_thrd_id]
  port :ex5_thrd_id_q => [:fgen, :ex5_thrd_id]
  port :ex3_cache_acc_q => [:fgen, :ex3_cache_acc]
  port :ex3_ucode_val_q => [:fgen, :ex3_ucode_val]
  port :ex3_ucode_cnt_q => [:fgen, :ex3_ucode_cnt]
  port :ex4_ucode_op_q => [:fgen, :ex4_ucode_op]
  port :ex4_mem_attr => [:fgen, :ex4_mem_attr]
  port :ex4_blkable_touch_q => [:fgen, :ex4_blkable_touch]
  port :ex3_ldst_fexcpt_q => [:fgen, :ex3_ldst_fexcpt]
  port :ex3_axu_op_val_q => [:fgen, :ex3_axu_op_val]
  port :ex3_axu_instr_type_q => [:fgen, :ex3_axu_instr_type]
  port :ex3_optype16_q => [:fgen, :ex3_optype16]
  port :ex3_optype8_q => [:fgen, :ex3_optype8]
  port :ex3_optype4_q => [:fgen, :ex3_optype4]
  port :ex3_optype2_q => [:fgen, :ex3_optype2]
  port :fgen_ex3_eff_addr => [:fgen, :ex3_eff_addr]
  port :ex3_icswx_type => [:fgen, :ex3_icswx_type]
  port :ex3_dcbz_instr_q => [:fgen, :ex3_dcbz_instr]
  port :ex3_resv_instr_q => [:fgen, :ex3_resv_instr]
  port :ex3_mword_instr_q => [:fgen, :ex3_mword_instr]
  port :ex3_ldawx_instr_q => [:fgen, :ex3_ldawx_instr]
  port :ex3_illeg_lswx => [:fgen, :ex3_illeg_lswx]
  port :ex4_icswx_dsi => [:fgen, :ex4_icswx_dsi]
  port :ex4_wclr_all_val => [:fgen, :ex4_wclr_all_val]
  port :ex4_wNComp_rcvd_q => [:fgen, :ex4_wNComp_rcvd]
  port :ex4_dac_int_det => [:fgen, :ex4_dac_int_det]
  port :ex4_strg_gate_q => [:fgen, :ex4_strg_gate]
  port :ex4_restart_val => [:fgen, :ex4_restart_val]
  port :ex5_restart_val => [:fgen, :ex5_restart_val]
  port :spr_ccr2_ucode_dis_q => [:fgen, :spr_ccr2_ucode_dis]
  port :spr_ccr2_notlb_q => [:fgen, :spr_ccr2_notlb]
  port :spr_xucr0_mddp_q => [:fgen, :spr_xucr0_mddp]
  port :spr_xucr0_mdcp_q => [:fgen, :spr_xucr0_mdcp]
  port :spr_xucr4_mmu_mchk_q => [:fgen, :spr_xucr4_mmu_mchk]
  port :spr_xucr4_mddmh_q => [:fgen, :spr_xucr4_mddmh]
  port :derat_dcc_ex4_restart => [:fgen, :derat_dcc_ex4_restart]
  port :fgen_derat_dcc_ex4_wimge_w => [:fgen, :derat_dcc_ex4_wimge_w]
  port :fgen_derat_dcc_ex4_wimge_i => [:fgen, :derat_dcc_ex4_wimge_i]
  port :derat_dcc_ex4_miss => [:fgen, :derat_dcc_ex4_miss]
  port :derat_dcc_ex4_tlb_err => [:fgen, :derat_dcc_ex4_tlb_err]
  port :derat_dcc_ex4_dsi => [:fgen, :derat_dcc_ex4_dsi]
  port :derat_dcc_ex4_vf => [:fgen, :derat_dcc_ex4_vf]
  port :derat_dcc_ex4_multihit_err_det => [:fgen, :derat_dcc_ex4_multihit_err_det]
  port :derat_dcc_ex4_multihit_err_flush => [:fgen, :derat_dcc_ex4_multihit_err_flush]
  port :derat_dcc_ex4_tlb_inelig => [:fgen, :derat_dcc_ex4_tlb_inelig]
  port :derat_dcc_ex4_pt_fault => [:fgen, :derat_dcc_ex4_pt_fault]
  port :derat_dcc_ex4_lrat_miss => [:fgen, :derat_dcc_ex4_lrat_miss]
  port :derat_dcc_ex4_tlb_multihit => [:fgen, :derat_dcc_ex4_tlb_multihit]
  port :derat_dcc_ex4_tlb_par_err => [:fgen, :derat_dcc_ex4_tlb_par_err]
  port :derat_dcc_ex4_lru_par_err => [:fgen, :derat_dcc_ex4_lru_par_err]
  port :derat_dcc_ex4_par_err_det => [:fgen, :derat_dcc_ex4_par_err_det]
  port :derat_dcc_ex4_par_err_flush => [:fgen, :derat_dcc_ex4_par_err_flush]
  port :derat_fir_par_err => [:fgen, :derat_fir_par_err]
  port :derat_fir_multihit => [:fgen, :derat_fir_multihit]
  port :dir_dcc_ex5_dir_perr_det => [:fgen, :dir_dcc_ex5_dir_perr_det]
  port :dir_dcc_ex5_dc_perr_det => [:fgen, :dir_dcc_ex5_dc_perr_det]
  port :dir_dcc_ex5_dir_perr_flush => [:fgen, :dir_dcc_ex5_dir_perr_flush]
  port :dir_dcc_ex5_dc_perr_flush => [:fgen, :dir_dcc_ex5_dc_perr_flush]
  port :dir_dcc_ex5_multihit_det => [:fgen, :dir_dcc_ex5_multihit_det]
  port :dir_dcc_ex5_multihit_flush => [:fgen, :dir_dcc_ex5_multihit_flush]
  port :dir_dcc_stq4_dir_perr_det => [:fgen, :dir_dcc_stq4_dir_perr_det]
  port :dir_dcc_stq4_multihit_det => [:fgen, :dir_dcc_stq4_multihit_det]
  port :dir_dcc_ex5_stp_flush => [:fgen, :dir_dcc_ex5_stp_flush]
  port :spr_xucr0_aflsta_q => [:fgen, :spr_xucr0_aflsta]
  port :spr_xucr0_flsta_q => [:fgen, :spr_xucr0_flsta]
  port :spr_ccr2_ap_q => [:fgen, :spr_ccr2_ap]
  port :spr_msr_fp => [:fgen, :spr_msr_fp]
  port :spr_msr_spv => [:fgen, :spr_msr_spv]
  port :iu_lq_cp_flush_q => [:fgen, :iu_lq_cp_flush]
  port [:fgen, :ex4_ucode_restart] => :ex4_ucode_restart
  port [:fgen, :ex4_sfx_excpt_det] => :ex4_sfx_excpt_det
  port [:fgen, :ex4_excp_det] => :ex4_excp_det
  port [:fgen, :ex4_wNComp_excp] => :ex4_wNComp_excp
  port [:fgen, :ex4_wNComp_excp_restart] => :ex4_wNComp_excp_restart
  port [:fgen, :ex5_flush_req] => :ex5_flush_req
  port [:fgen, :ex5_blk_tlb_req] => :ex5_blk_tlb_req
  port [:fgen, :ex5_flush_pfetch] => :ex5_flush_pfetch
  port [:fgen, :fgen_ex4_cp_flush] => :fgen_ex4_cp_flush_int
  port [:fgen, :fgen_ex5_cp_flush] => :fgen_ex5_cp_flush
  port [:fgen, :fgen_ex1_stg_flush] => :fgen_ex1_stg_flush_int
  port [:fgen, :fgen_ex2_stg_flush] => :fgen_ex2_stg_flush_int
  port [:fgen, :fgen_ex3_stg_flush] => :fgen_ex3_stg_flush_int
  port [:fgen, :fgen_ex4_stg_flush] => :fgen_ex4_stg_flush_int
  port [:fgen, :fgen_ex5_stg_flush] => :fgen_ex5_stg_flush_int
  port [:fgen, :ex5_flush2ucode] => :ex5_flush2ucode
  port [:fgen, :ex5_n_flush] => :ex5_n_flush
  port [:fgen, :ex5_np1_flush] => :ex5_np1_flush
  port [:fgen, :ex5_exception_val] => :ex5_exception_val
  port [:fgen, :ex5_exception] => :ex5_exception
  port [:fgen, :ex5_dear_val] => :ex5_dear_val
  port [:fgen, :ex5_misalign_flush] => :ex5_misalign_flush
  port [:fgen, :lq_pc_err_derat_parity] => :lq_pc_err_derat_parity
  port [:fgen, :lq_pc_err_dir_ldp_parity] => :lq_pc_err_dir_ldp_parity
  port [:fgen, :lq_pc_err_dir_stp_parity] => :lq_pc_err_dir_stp_parity
  port [:fgen, :lq_pc_err_dcache_parity] => :lq_pc_err_dcache_parity
  port [:fgen, :lq_pc_err_derat_multihit] => :lq_pc_err_derat_multihit
  port [:fgen, :lq_pc_err_dir_ldp_multihit] => :lq_pc_err_dir_ldp_multihit
  port [:fgen, :lq_pc_err_dir_stp_multihit] => :lq_pc_err_dir_stp_multihit
  port :vdd => [:fgen, :vdd]
  port :gnd => [:fgen, :gnd]
  port :clk => [:fgen, :clk]
  port :rst => [:fgen, :rst]
  port :sg_0 => [:fgen, :sg_0]
  port :func_sl_thold_0_b => [:fgen, :func_sl_thold_0_b]
  port :func_sl_force => [:fgen, :func_sl_force]
  port :d_mode_dc => [:fgen, :d_mode_dc]
  port :delay_lclkr_dc => [:fgen, :delay_lclkr_dc]
  port :mpw1_dc_b => [:fgen, :mpw1_dc_b]
  port :mpw2_dc_b => [:fgen, :mpw2_dc_b]
  port :fgen_scan_in => [:fgen, :scan_in]
  port [:fgen, :scan_out] => :fgen_scan_out

  instance :iu_lq_recirc_val_reg, TriRlmregP29
  port :vdd => [:iu_lq_recirc_val_reg, :vd]
  port :gnd => [:iu_lq_recirc_val_reg, :gd]
  port :clk => [:iu_lq_recirc_val_reg, :clk]
  port :rst => [:iu_lq_recirc_val_reg, :rst]
  port :tiup => [:iu_lq_recirc_val_reg, :act]
  port :func_sl_force => [:iu_lq_recirc_val_reg, :force_t]
  port :func_sl_thold_0_b => [:iu_lq_recirc_val_reg, :thold_b]
  port :d_mode_dc => [:iu_lq_recirc_val_reg, :d_mode]
  port :sg_0 => [:iu_lq_recirc_val_reg, :sg]
  port :delay_lclkr_dc => [:iu_lq_recirc_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iu_lq_recirc_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:iu_lq_recirc_val_reg, :mpw2_b]
  port :iu_lq_recirc_val_reg_scin => [:iu_lq_recirc_val_reg, :scin]
  port :iu_lq_recirc_val_d => [:iu_lq_recirc_val_reg, :din]
  port [:iu_lq_recirc_val_reg, :scout] => :iu_lq_recirc_val_reg_scout
  port [:iu_lq_recirc_val_reg, :dout] => :iu_lq_recirc_val_q

  instance :iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg, TriRlmregP31
  port :vdd => [:iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg, :vd]
  port :gnd => [:iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg, :gd]
  port :clk => [:iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg, :clk]
  port :rst => [:iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg, :rst]
  port :tiup => [:iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg, :act]
  port :func_sl_force => [:iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg, :force_t]
  port :func_sl_thold_0_b => [:iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg, :thold_b]
  port :d_mode_dc => [:iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg, :d_mode]
  port :sg_0 => [:iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg, :sg]
  port :delay_lclkr_dc => [:iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg, :mpw1_b]
  port :mpw2_dc_b => [:iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg, :mpw2_b]
  port :iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg_scin => [:iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg, :scin]
  port :iu_lq_cp_next_itag => [:iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg, :din]
  port [:iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg, :scout] => :iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg_scout
  port [:iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg, :dout] => :iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg_dout

  instance :iu_lq_cp_flush_reg, TriRlmregP29
  port :vdd => [:iu_lq_cp_flush_reg, :vd]
  port :gnd => [:iu_lq_cp_flush_reg, :gd]
  port :clk => [:iu_lq_cp_flush_reg, :clk]
  port :rst => [:iu_lq_cp_flush_reg, :rst]
  port :tiup => [:iu_lq_cp_flush_reg, :act]
  port :func_sl_force => [:iu_lq_cp_flush_reg, :force_t]
  port :func_sl_thold_0_b => [:iu_lq_cp_flush_reg, :thold_b]
  port :d_mode_dc => [:iu_lq_cp_flush_reg, :d_mode]
  port :sg_0 => [:iu_lq_cp_flush_reg, :sg]
  port :delay_lclkr_dc => [:iu_lq_cp_flush_reg, :delay_lclkr]
  port :mpw1_dc_b => [:iu_lq_cp_flush_reg, :mpw1_b]
  port :mpw2_dc_b => [:iu_lq_cp_flush_reg, :mpw2_b]
  port :iu_lq_cp_flush_reg_scin => [:iu_lq_cp_flush_reg, :scin]
  port :iu_lq_cp_flush_d => [:iu_lq_cp_flush_reg, :din]
  port [:iu_lq_cp_flush_reg, :scout] => :iu_lq_cp_flush_reg_scout
  port [:iu_lq_cp_flush_reg, :dout] => :iu_lq_cp_flush_q

  instance :xer_lq_cp_rd_so_reg, TriRlmregP29
  port :vdd => [:xer_lq_cp_rd_so_reg, :vd]
  port :gnd => [:xer_lq_cp_rd_so_reg, :gd]
  port :clk => [:xer_lq_cp_rd_so_reg, :clk]
  port :rst => [:xer_lq_cp_rd_so_reg, :rst]
  port :tiup => [:xer_lq_cp_rd_so_reg, :act]
  port :func_sl_force => [:xer_lq_cp_rd_so_reg, :force_t]
  port :func_sl_thold_0_b => [:xer_lq_cp_rd_so_reg, :thold_b]
  port :d_mode_dc => [:xer_lq_cp_rd_so_reg, :d_mode]
  port :sg_0 => [:xer_lq_cp_rd_so_reg, :sg]
  port :delay_lclkr_dc => [:xer_lq_cp_rd_so_reg, :delay_lclkr]
  port :mpw1_dc_b => [:xer_lq_cp_rd_so_reg, :mpw1_b]
  port :mpw2_dc_b => [:xer_lq_cp_rd_so_reg, :mpw2_b]
  port :xer_lq_cp_rd_so_reg_scin => [:xer_lq_cp_rd_so_reg, :scin]
  port :xer_lq_cp_rd_so_d => [:xer_lq_cp_rd_so_reg, :din]
  port [:xer_lq_cp_rd_so_reg, :scout] => :xer_lq_cp_rd_so_reg_scout
  port [:xer_lq_cp_rd_so_reg, :dout] => :xer_lq_cp_rd_so_q

  instance :ex0_i0_vld_reg, TriRlmregP29
  port :vdd => [:ex0_i0_vld_reg, :vd]
  port :gnd => [:ex0_i0_vld_reg, :gd]
  port :clk => [:ex0_i0_vld_reg, :clk]
  port :rst => [:ex0_i0_vld_reg, :rst]
  port :tiup => [:ex0_i0_vld_reg, :act]
  port :func_sl_force => [:ex0_i0_vld_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_i0_vld_reg, :thold_b]
  port :d_mode_dc => [:ex0_i0_vld_reg, :d_mode]
  port :sg_0 => [:ex0_i0_vld_reg, :sg]
  port :delay_lclkr_dc => [:ex0_i0_vld_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_i0_vld_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex0_i0_vld_reg, :mpw2_b]
  port :ex0_i0_vld_reg_scin => [:ex0_i0_vld_reg, :scin]
  port :ex0_i0_vld_d => [:ex0_i0_vld_reg, :din]
  port [:ex0_i0_vld_reg, :scout] => :ex0_i0_vld_reg_scout
  port [:ex0_i0_vld_reg, :dout] => :ex0_i0_vld_q

  instance :ex0_i0_ucode_preissue_reg, TriRlmlatchP
  port :vdd => [:ex0_i0_ucode_preissue_reg, :vd]
  port :gnd => [:ex0_i0_ucode_preissue_reg, :gd]
  port :clk => [:ex0_i0_ucode_preissue_reg, :clk]
  port :rst => [:ex0_i0_ucode_preissue_reg, :rst]
  port :tiup => [:ex0_i0_ucode_preissue_reg, :act]
  port :func_sl_force => [:ex0_i0_ucode_preissue_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_i0_ucode_preissue_reg, :thold_b]
  port :d_mode_dc => [:ex0_i0_ucode_preissue_reg, :d_mode]
  port :sg_0 => [:ex0_i0_ucode_preissue_reg, :sg]
  port :delay_lclkr_dc => [:ex0_i0_ucode_preissue_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_i0_ucode_preissue_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex0_i0_ucode_preissue_reg, :mpw2_b]
  port :ex0_i0_ucode_preissue_reg_scin => [:ex0_i0_ucode_preissue_reg, :scin]
  port :ex0_i0_ucode_preissue_d => [:ex0_i0_ucode_preissue_reg, :din]
  port [:ex0_i0_ucode_preissue_reg, :scout] => :ex0_i0_ucode_preissue_reg_scout
  port [:ex0_i0_ucode_preissue_reg, :dout] => :ex0_i0_ucode_preissue_q

  instance :ex0_i0_2ucode_reg, TriRlmlatchP
  port :vdd => [:ex0_i0_2ucode_reg, :vd]
  port :gnd => [:ex0_i0_2ucode_reg, :gd]
  port :clk => [:ex0_i0_2ucode_reg, :clk]
  port :rst => [:ex0_i0_2ucode_reg, :rst]
  port :tiup => [:ex0_i0_2ucode_reg, :act]
  port :func_sl_force => [:ex0_i0_2ucode_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_i0_2ucode_reg, :thold_b]
  port :d_mode_dc => [:ex0_i0_2ucode_reg, :d_mode]
  port :sg_0 => [:ex0_i0_2ucode_reg, :sg]
  port :delay_lclkr_dc => [:ex0_i0_2ucode_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_i0_2ucode_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex0_i0_2ucode_reg, :mpw2_b]
  port :ex0_i0_2ucode_reg_scin => [:ex0_i0_2ucode_reg, :scin]
  port :ex0_i0_2ucode_d => [:ex0_i0_2ucode_reg, :din]
  port [:ex0_i0_2ucode_reg, :scout] => :ex0_i0_2ucode_reg_scout
  port [:ex0_i0_2ucode_reg, :dout] => :ex0_i0_2ucode_q

  instance :ex0_i0_ucode_cnt_reg, TriRlmregP22
  port :vdd => [:ex0_i0_ucode_cnt_reg, :vd]
  port :gnd => [:ex0_i0_ucode_cnt_reg, :gd]
  port :clk => [:ex0_i0_ucode_cnt_reg, :clk]
  port :rst => [:ex0_i0_ucode_cnt_reg, :rst]
  port :tiup => [:ex0_i0_ucode_cnt_reg, :act]
  port :func_sl_force => [:ex0_i0_ucode_cnt_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_i0_ucode_cnt_reg, :thold_b]
  port :d_mode_dc => [:ex0_i0_ucode_cnt_reg, :d_mode]
  port :sg_0 => [:ex0_i0_ucode_cnt_reg, :sg]
  port :delay_lclkr_dc => [:ex0_i0_ucode_cnt_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_i0_ucode_cnt_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex0_i0_ucode_cnt_reg, :mpw2_b]
  port :ex0_i0_ucode_cnt_reg_scin => [:ex0_i0_ucode_cnt_reg, :scin]
  port :ex0_i0_ucode_cnt_d => [:ex0_i0_ucode_cnt_reg, :din]
  port [:ex0_i0_ucode_cnt_reg, :scout] => :ex0_i0_ucode_cnt_reg_scout
  port [:ex0_i0_ucode_cnt_reg, :dout] => :ex0_i0_ucode_cnt_q

  instance :ex0_i1_vld_reg, TriRlmregP29
  port :vdd => [:ex0_i1_vld_reg, :vd]
  port :gnd => [:ex0_i1_vld_reg, :gd]
  port :clk => [:ex0_i1_vld_reg, :clk]
  port :rst => [:ex0_i1_vld_reg, :rst]
  port :tiup => [:ex0_i1_vld_reg, :act]
  port :func_sl_force => [:ex0_i1_vld_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_i1_vld_reg, :thold_b]
  port :d_mode_dc => [:ex0_i1_vld_reg, :d_mode]
  port :sg_0 => [:ex0_i1_vld_reg, :sg]
  port :delay_lclkr_dc => [:ex0_i1_vld_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_i1_vld_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex0_i1_vld_reg, :mpw2_b]
  port :ex0_i1_vld_reg_scin => [:ex0_i1_vld_reg, :scin]
  port :ex0_i1_vld_d => [:ex0_i1_vld_reg, :din]
  port [:ex0_i1_vld_reg, :scout] => :ex0_i1_vld_reg_scout
  port [:ex0_i1_vld_reg, :dout] => :ex0_i1_vld_q

  instance :ex0_i1_ucode_preissue_reg, TriRlmlatchP
  port :vdd => [:ex0_i1_ucode_preissue_reg, :vd]
  port :gnd => [:ex0_i1_ucode_preissue_reg, :gd]
  port :clk => [:ex0_i1_ucode_preissue_reg, :clk]
  port :rst => [:ex0_i1_ucode_preissue_reg, :rst]
  port :tiup => [:ex0_i1_ucode_preissue_reg, :act]
  port :func_sl_force => [:ex0_i1_ucode_preissue_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_i1_ucode_preissue_reg, :thold_b]
  port :d_mode_dc => [:ex0_i1_ucode_preissue_reg, :d_mode]
  port :sg_0 => [:ex0_i1_ucode_preissue_reg, :sg]
  port :delay_lclkr_dc => [:ex0_i1_ucode_preissue_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_i1_ucode_preissue_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex0_i1_ucode_preissue_reg, :mpw2_b]
  port :ex0_i1_ucode_preissue_reg_scin => [:ex0_i1_ucode_preissue_reg, :scin]
  port :ex0_i1_ucode_preissue_d => [:ex0_i1_ucode_preissue_reg, :din]
  port [:ex0_i1_ucode_preissue_reg, :scout] => :ex0_i1_ucode_preissue_reg_scout
  port [:ex0_i1_ucode_preissue_reg, :dout] => :ex0_i1_ucode_preissue_q

  instance :ex0_i1_2ucode_reg, TriRlmlatchP
  port :vdd => [:ex0_i1_2ucode_reg, :vd]
  port :gnd => [:ex0_i1_2ucode_reg, :gd]
  port :clk => [:ex0_i1_2ucode_reg, :clk]
  port :rst => [:ex0_i1_2ucode_reg, :rst]
  port :tiup => [:ex0_i1_2ucode_reg, :act]
  port :func_sl_force => [:ex0_i1_2ucode_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_i1_2ucode_reg, :thold_b]
  port :d_mode_dc => [:ex0_i1_2ucode_reg, :d_mode]
  port :sg_0 => [:ex0_i1_2ucode_reg, :sg]
  port :delay_lclkr_dc => [:ex0_i1_2ucode_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_i1_2ucode_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex0_i1_2ucode_reg, :mpw2_b]
  port :ex0_i1_2ucode_reg_scin => [:ex0_i1_2ucode_reg, :scin]
  port :ex0_i1_2ucode_d => [:ex0_i1_2ucode_reg, :din]
  port [:ex0_i1_2ucode_reg, :scout] => :ex0_i1_2ucode_reg_scout
  port [:ex0_i1_2ucode_reg, :dout] => :ex0_i1_2ucode_q

  instance :ex0_i1_ucode_cnt_reg, TriRlmregP22
  port :vdd => [:ex0_i1_ucode_cnt_reg, :vd]
  port :gnd => [:ex0_i1_ucode_cnt_reg, :gd]
  port :clk => [:ex0_i1_ucode_cnt_reg, :clk]
  port :rst => [:ex0_i1_ucode_cnt_reg, :rst]
  port :tiup => [:ex0_i1_ucode_cnt_reg, :act]
  port :func_sl_force => [:ex0_i1_ucode_cnt_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_i1_ucode_cnt_reg, :thold_b]
  port :d_mode_dc => [:ex0_i1_ucode_cnt_reg, :d_mode]
  port :sg_0 => [:ex0_i1_ucode_cnt_reg, :sg]
  port :delay_lclkr_dc => [:ex0_i1_ucode_cnt_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_i1_ucode_cnt_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex0_i1_ucode_cnt_reg, :mpw2_b]
  port :ex0_i1_ucode_cnt_reg_scin => [:ex0_i1_ucode_cnt_reg, :scin]
  port :ex0_i1_ucode_cnt_d => [:ex0_i1_ucode_cnt_reg, :din]
  port [:ex0_i1_ucode_cnt_reg, :scout] => :ex0_i1_ucode_cnt_reg_scout
  port [:ex0_i1_ucode_cnt_reg, :dout] => :ex0_i1_ucode_cnt_q

  instance :ex2_optype1_reg, TriRlmlatchP
  port :vdd => [:ex2_optype1_reg, :vd]
  port :gnd => [:ex2_optype1_reg, :gd]
  port :clk => [:ex2_optype1_reg, :clk]
  port :rst => [:ex2_optype1_reg, :rst]
  port :ex1_instr_act => [:ex2_optype1_reg, :act]
  port :func_sl_force => [:ex2_optype1_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_optype1_reg, :thold_b]
  port :d_mode_dc => [:ex2_optype1_reg, :d_mode]
  port :sg_0 => [:ex2_optype1_reg, :sg]
  port :delay_lclkr_dc => [:ex2_optype1_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_optype1_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_optype1_reg, :mpw2_b]
  port :ex2_optype1_reg_scin => [:ex2_optype1_reg, :scin]
  port :ex2_optype1_d => [:ex2_optype1_reg, :din]
  port [:ex2_optype1_reg, :scout] => :ex2_optype1_reg_scout
  port [:ex2_optype1_reg, :dout] => :ex2_optype1_q

  instance :ex2_optype2_reg, TriRlmlatchP
  port :vdd => [:ex2_optype2_reg, :vd]
  port :gnd => [:ex2_optype2_reg, :gd]
  port :clk => [:ex2_optype2_reg, :clk]
  port :rst => [:ex2_optype2_reg, :rst]
  port :ex1_instr_act => [:ex2_optype2_reg, :act]
  port :func_sl_force => [:ex2_optype2_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_optype2_reg, :thold_b]
  port :d_mode_dc => [:ex2_optype2_reg, :d_mode]
  port :sg_0 => [:ex2_optype2_reg, :sg]
  port :delay_lclkr_dc => [:ex2_optype2_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_optype2_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_optype2_reg, :mpw2_b]
  port :ex2_optype2_reg_scin => [:ex2_optype2_reg, :scin]
  port :ex2_optype2_d => [:ex2_optype2_reg, :din]
  port [:ex2_optype2_reg, :scout] => :ex2_optype2_reg_scout
  port [:ex2_optype2_reg, :dout] => :ex2_optype2_q

  instance :ex2_optype4_reg, TriRlmlatchP
  port :vdd => [:ex2_optype4_reg, :vd]
  port :gnd => [:ex2_optype4_reg, :gd]
  port :clk => [:ex2_optype4_reg, :clk]
  port :rst => [:ex2_optype4_reg, :rst]
  port :ex1_instr_act => [:ex2_optype4_reg, :act]
  port :func_sl_force => [:ex2_optype4_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_optype4_reg, :thold_b]
  port :d_mode_dc => [:ex2_optype4_reg, :d_mode]
  port :sg_0 => [:ex2_optype4_reg, :sg]
  port :delay_lclkr_dc => [:ex2_optype4_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_optype4_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_optype4_reg, :mpw2_b]
  port :ex2_optype4_reg_scin => [:ex2_optype4_reg, :scin]
  port :ex2_optype4_d => [:ex2_optype4_reg, :din]
  port [:ex2_optype4_reg, :scout] => :ex2_optype4_reg_scout
  port [:ex2_optype4_reg, :dout] => :ex2_optype4_q

  instance :ex2_optype8_reg, TriRlmlatchP
  port :vdd => [:ex2_optype8_reg, :vd]
  port :gnd => [:ex2_optype8_reg, :gd]
  port :clk => [:ex2_optype8_reg, :clk]
  port :rst => [:ex2_optype8_reg, :rst]
  port :ex1_instr_act => [:ex2_optype8_reg, :act]
  port :func_sl_force => [:ex2_optype8_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_optype8_reg, :thold_b]
  port :d_mode_dc => [:ex2_optype8_reg, :d_mode]
  port :sg_0 => [:ex2_optype8_reg, :sg]
  port :delay_lclkr_dc => [:ex2_optype8_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_optype8_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_optype8_reg, :mpw2_b]
  port :ex2_optype8_reg_scin => [:ex2_optype8_reg, :scin]
  port :ex2_optype8_d => [:ex2_optype8_reg, :din]
  port [:ex2_optype8_reg, :scout] => :ex2_optype8_reg_scout
  port [:ex2_optype8_reg, :dout] => :ex2_optype8_q

  instance :ex2_optype16_reg, TriRlmlatchP
  port :vdd => [:ex2_optype16_reg, :vd]
  port :gnd => [:ex2_optype16_reg, :gd]
  port :clk => [:ex2_optype16_reg, :clk]
  port :rst => [:ex2_optype16_reg, :rst]
  port :ex1_instr_act => [:ex2_optype16_reg, :act]
  port :func_sl_force => [:ex2_optype16_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_optype16_reg, :thold_b]
  port :d_mode_dc => [:ex2_optype16_reg, :d_mode]
  port :sg_0 => [:ex2_optype16_reg, :sg]
  port :delay_lclkr_dc => [:ex2_optype16_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_optype16_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_optype16_reg, :mpw2_b]
  port :ex2_optype16_reg_scin => [:ex2_optype16_reg, :scin]
  port :ex2_optype16_d => [:ex2_optype16_reg, :din]
  port [:ex2_optype16_reg, :scout] => :ex2_optype16_reg_scout
  port [:ex2_optype16_reg, :dout] => :ex2_optype16_q

  instance :ex3_optype1_reg, TriRegk23
  port :vdd => [:ex3_optype1_reg, :vd]
  port :gnd => [:ex3_optype1_reg, :gd]
  port :clk => [:ex3_optype1_reg, :clk]
  port :rst => [:ex3_optype1_reg, :rst]
  port :ex2_stg_act_q => [:ex3_optype1_reg, :act]
  port :func_nsl_force => [:ex3_optype1_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_optype1_reg, :thold_b]
  port :d_mode_dc => [:ex3_optype1_reg, :d_mode]
  port :sg_0 => [:ex3_optype1_reg, :sg]
  port :delay_lclkr_dc => [:ex3_optype1_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_optype1_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_optype1_reg, :mpw2_b]
  port :ex3_optype1_reg_scin => [:ex3_optype1_reg, :scin]
  port :ex3_optype1_d => [:ex3_optype1_reg, :din]
  port [:ex3_optype1_reg, :scout] => :ex3_optype1_reg_scout
  port [:ex3_optype1_reg, :dout] => :ex3_optype1_q

  instance :ex3_optype2_reg, TriRegk23
  port :vdd => [:ex3_optype2_reg, :vd]
  port :gnd => [:ex3_optype2_reg, :gd]
  port :clk => [:ex3_optype2_reg, :clk]
  port :rst => [:ex3_optype2_reg, :rst]
  port :ex2_stg_act_q => [:ex3_optype2_reg, :act]
  port :func_nsl_force => [:ex3_optype2_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_optype2_reg, :thold_b]
  port :d_mode_dc => [:ex3_optype2_reg, :d_mode]
  port :sg_0 => [:ex3_optype2_reg, :sg]
  port :delay_lclkr_dc => [:ex3_optype2_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_optype2_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_optype2_reg, :mpw2_b]
  port :ex3_optype2_reg_scin => [:ex3_optype2_reg, :scin]
  port :ex3_optype2_d => [:ex3_optype2_reg, :din]
  port [:ex3_optype2_reg, :scout] => :ex3_optype2_reg_scout
  port [:ex3_optype2_reg, :dout] => :ex3_optype2_q

  instance :ex3_optype4_reg, TriRegk23
  port :vdd => [:ex3_optype4_reg, :vd]
  port :gnd => [:ex3_optype4_reg, :gd]
  port :clk => [:ex3_optype4_reg, :clk]
  port :rst => [:ex3_optype4_reg, :rst]
  port :ex2_stg_act_q => [:ex3_optype4_reg, :act]
  port :func_nsl_force => [:ex3_optype4_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_optype4_reg, :thold_b]
  port :d_mode_dc => [:ex3_optype4_reg, :d_mode]
  port :sg_0 => [:ex3_optype4_reg, :sg]
  port :delay_lclkr_dc => [:ex3_optype4_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_optype4_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_optype4_reg, :mpw2_b]
  port :ex3_optype4_reg_scin => [:ex3_optype4_reg, :scin]
  port :ex3_optype4_d => [:ex3_optype4_reg, :din]
  port [:ex3_optype4_reg, :scout] => :ex3_optype4_reg_scout
  port [:ex3_optype4_reg, :dout] => :ex3_optype4_q

  instance :ex3_optype8_reg, TriRegk23
  port :vdd => [:ex3_optype8_reg, :vd]
  port :gnd => [:ex3_optype8_reg, :gd]
  port :clk => [:ex3_optype8_reg, :clk]
  port :rst => [:ex3_optype8_reg, :rst]
  port :ex2_stg_act_q => [:ex3_optype8_reg, :act]
  port :func_nsl_force => [:ex3_optype8_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_optype8_reg, :thold_b]
  port :d_mode_dc => [:ex3_optype8_reg, :d_mode]
  port :sg_0 => [:ex3_optype8_reg, :sg]
  port :delay_lclkr_dc => [:ex3_optype8_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_optype8_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_optype8_reg, :mpw2_b]
  port :ex3_optype8_reg_scin => [:ex3_optype8_reg, :scin]
  port :ex3_optype8_d => [:ex3_optype8_reg, :din]
  port [:ex3_optype8_reg, :scout] => :ex3_optype8_reg_scout
  port [:ex3_optype8_reg, :dout] => :ex3_optype8_q

  instance :ex3_optype16_reg, TriRegk23
  port :vdd => [:ex3_optype16_reg, :vd]
  port :gnd => [:ex3_optype16_reg, :gd]
  port :clk => [:ex3_optype16_reg, :clk]
  port :rst => [:ex3_optype16_reg, :rst]
  port :ex2_stg_act_q => [:ex3_optype16_reg, :act]
  port :func_nsl_force => [:ex3_optype16_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_optype16_reg, :thold_b]
  port :d_mode_dc => [:ex3_optype16_reg, :d_mode]
  port :sg_0 => [:ex3_optype16_reg, :sg]
  port :delay_lclkr_dc => [:ex3_optype16_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_optype16_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_optype16_reg, :mpw2_b]
  port :ex3_optype16_reg_scin => [:ex3_optype16_reg, :scin]
  port :ex3_optype16_d => [:ex3_optype16_reg, :din]
  port [:ex3_optype16_reg, :scout] => :ex3_optype16_reg_scout
  port [:ex3_optype16_reg, :dout] => :ex3_optype16_q

  instance :ex3_dacr_type_reg, TriRegk23
  port :vdd => [:ex3_dacr_type_reg, :vd]
  port :gnd => [:ex3_dacr_type_reg, :gd]
  port :clk => [:ex3_dacr_type_reg, :clk]
  port :rst => [:ex3_dacr_type_reg, :rst]
  port :ex2_stg_act_q => [:ex3_dacr_type_reg, :act]
  port :func_nsl_force => [:ex3_dacr_type_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_dacr_type_reg, :thold_b]
  port :d_mode_dc => [:ex3_dacr_type_reg, :d_mode]
  port :sg_0 => [:ex3_dacr_type_reg, :sg]
  port :delay_lclkr_dc => [:ex3_dacr_type_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_dacr_type_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_dacr_type_reg, :mpw2_b]
  port :ex3_dacr_type_reg_scin => [:ex3_dacr_type_reg, :scin]
  port :ex3_dacr_type_d => [:ex3_dacr_type_reg, :din]
  port [:ex3_dacr_type_reg, :scout] => :ex3_dacr_type_reg_scout
  port [:ex3_dacr_type_reg, :dout] => :ex3_dacr_type_q

  instance :ex4_dacr_type_reg, TriRlmlatchP
  port :vdd => [:ex4_dacr_type_reg, :vd]
  port :gnd => [:ex4_dacr_type_reg, :gd]
  port :clk => [:ex4_dacr_type_reg, :clk]
  port :rst => [:ex4_dacr_type_reg, :rst]
  port :ex3_stg_act_q => [:ex4_dacr_type_reg, :act]
  port :func_sl_force => [:ex4_dacr_type_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_dacr_type_reg, :thold_b]
  port :d_mode_dc => [:ex4_dacr_type_reg, :d_mode]
  port :sg_0 => [:ex4_dacr_type_reg, :sg]
  port :delay_lclkr_dc => [:ex4_dacr_type_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_dacr_type_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_dacr_type_reg, :mpw2_b]
  port :ex4_dacr_type_reg_scin => [:ex4_dacr_type_reg, :scin]
  port :ex4_dacr_type_d => [:ex4_dacr_type_reg, :din]
  port [:ex4_dacr_type_reg, :scout] => :ex4_dacr_type_reg_scout
  port [:ex4_dacr_type_reg, :dout] => :ex4_dacr_type_q

  instance :ex5_dacr_type_reg, TriRegk23
  port :vdd => [:ex5_dacr_type_reg, :vd]
  port :gnd => [:ex5_dacr_type_reg, :gd]
  port :clk => [:ex5_dacr_type_reg, :clk]
  port :rst => [:ex5_dacr_type_reg, :rst]
  port :ex4_stg_act_q => [:ex5_dacr_type_reg, :act]
  port :func_nsl_force => [:ex5_dacr_type_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_dacr_type_reg, :thold_b]
  port :d_mode_dc => [:ex5_dacr_type_reg, :d_mode]
  port :sg_0 => [:ex5_dacr_type_reg, :sg]
  port :delay_lclkr_dc => [:ex5_dacr_type_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_dacr_type_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_dacr_type_reg, :mpw2_b]
  port :ex5_dacr_type_reg_scin => [:ex5_dacr_type_reg, :scin]
  port :ex5_dacr_type_d => [:ex5_dacr_type_reg, :din]
  port [:ex5_dacr_type_reg, :scout] => :ex5_dacr_type_reg_scout
  port [:ex5_dacr_type_reg, :dout] => :ex5_dacr_type_q

  instance :ex2_cache_acc_reg, TriRlmlatchP
  port :vdd => [:ex2_cache_acc_reg, :vd]
  port :gnd => [:ex2_cache_acc_reg, :gd]
  port :clk => [:ex2_cache_acc_reg, :clk]
  port :rst => [:ex2_cache_acc_reg, :rst]
  port :tiup => [:ex2_cache_acc_reg, :act]
  port :func_sl_force => [:ex2_cache_acc_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_cache_acc_reg, :thold_b]
  port :d_mode_dc => [:ex2_cache_acc_reg, :d_mode]
  port :sg_0 => [:ex2_cache_acc_reg, :sg]
  port :delay_lclkr_dc => [:ex2_cache_acc_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_cache_acc_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_cache_acc_reg, :mpw2_b]
  port :ex2_cache_acc_reg_scin => [:ex2_cache_acc_reg, :scin]
  port :ex2_cache_acc_d => [:ex2_cache_acc_reg, :din]
  port [:ex2_cache_acc_reg, :scout] => :ex2_cache_acc_reg_scout
  port [:ex2_cache_acc_reg, :dout] => :ex2_cache_acc_q

  instance :ex3_cache_acc_reg, TriRegk23
  port :vdd => [:ex3_cache_acc_reg, :vd]
  port :gnd => [:ex3_cache_acc_reg, :gd]
  port :clk => [:ex3_cache_acc_reg, :clk]
  port :rst => [:ex3_cache_acc_reg, :rst]
  port :tiup => [:ex3_cache_acc_reg, :act]
  port :func_nsl_force => [:ex3_cache_acc_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_cache_acc_reg, :thold_b]
  port :d_mode_dc => [:ex3_cache_acc_reg, :d_mode]
  port :sg_0 => [:ex3_cache_acc_reg, :sg]
  port :delay_lclkr_dc => [:ex3_cache_acc_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_cache_acc_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_cache_acc_reg, :mpw2_b]
  port :ex3_cache_acc_reg_scin => [:ex3_cache_acc_reg, :scin]
  port :ex3_cache_acc_d => [:ex3_cache_acc_reg, :din]
  port [:ex3_cache_acc_reg, :scout] => :ex3_cache_acc_reg_scout
  port [:ex3_cache_acc_reg, :dout] => :ex3_cache_acc_q

  instance :ex4_cache_acc_reg, TriRlmlatchP
  port :vdd => [:ex4_cache_acc_reg, :vd]
  port :gnd => [:ex4_cache_acc_reg, :gd]
  port :clk => [:ex4_cache_acc_reg, :clk]
  port :rst => [:ex4_cache_acc_reg, :rst]
  port :tiup => [:ex4_cache_acc_reg, :act]
  port :func_sl_force => [:ex4_cache_acc_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_cache_acc_reg, :thold_b]
  port :d_mode_dc => [:ex4_cache_acc_reg, :d_mode]
  port :sg_0 => [:ex4_cache_acc_reg, :sg]
  port :delay_lclkr_dc => [:ex4_cache_acc_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_cache_acc_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_cache_acc_reg, :mpw2_b]
  port :ex4_cache_acc_reg_scin => [:ex4_cache_acc_reg, :scin]
  port :ex4_cache_acc_d => [:ex4_cache_acc_reg, :din]
  port [:ex4_cache_acc_reg, :scout] => :ex4_cache_acc_reg_scout
  port [:ex4_cache_acc_reg, :dout] => :ex4_cache_acc_q

  instance :ex5_cache_acc_reg, TriRegk23
  port :vdd => [:ex5_cache_acc_reg, :vd]
  port :gnd => [:ex5_cache_acc_reg, :gd]
  port :clk => [:ex5_cache_acc_reg, :clk]
  port :rst => [:ex5_cache_acc_reg, :rst]
  port :tiup => [:ex5_cache_acc_reg, :act]
  port :func_nsl_force => [:ex5_cache_acc_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_cache_acc_reg, :thold_b]
  port :d_mode_dc => [:ex5_cache_acc_reg, :d_mode]
  port :sg_0 => [:ex5_cache_acc_reg, :sg]
  port :delay_lclkr_dc => [:ex5_cache_acc_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_cache_acc_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_cache_acc_reg, :mpw2_b]
  port :ex5_cache_acc_reg_scin => [:ex5_cache_acc_reg, :scin]
  port :ex5_cache_acc_d => [:ex5_cache_acc_reg, :din]
  port [:ex5_cache_acc_reg, :scout] => :ex5_cache_acc_reg_scout
  port [:ex5_cache_acc_reg, :dout] => :ex5_cache_acc_q

  instance :ex6_cache_acc_reg, TriRlmlatchP
  port :vdd => [:ex6_cache_acc_reg, :vd]
  port :gnd => [:ex6_cache_acc_reg, :gd]
  port :clk => [:ex6_cache_acc_reg, :clk]
  port :rst => [:ex6_cache_acc_reg, :rst]
  port :tiup => [:ex6_cache_acc_reg, :act]
  port :func_sl_force => [:ex6_cache_acc_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_cache_acc_reg, :thold_b]
  port :d_mode_dc => [:ex6_cache_acc_reg, :d_mode]
  port :sg_0 => [:ex6_cache_acc_reg, :sg]
  port :delay_lclkr_dc => [:ex6_cache_acc_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_cache_acc_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_cache_acc_reg, :mpw2_b]
  port :ex6_cache_acc_reg_scin => [:ex6_cache_acc_reg, :scin]
  port :ex6_cache_acc_d => [:ex6_cache_acc_reg, :din]
  port [:ex6_cache_acc_reg, :scout] => :ex6_cache_acc_reg_scout
  port [:ex6_cache_acc_reg, :dout] => :ex6_cache_acc_q

  instance :ex2_thrd_id_reg, TriRlmregP29
  port :vdd => [:ex2_thrd_id_reg, :vd]
  port :gnd => [:ex2_thrd_id_reg, :gd]
  port :clk => [:ex2_thrd_id_reg, :clk]
  port :rst => [:ex2_thrd_id_reg, :rst]
  port :ex1_instr_act => [:ex2_thrd_id_reg, :act]
  port :func_sl_force => [:ex2_thrd_id_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_thrd_id_reg, :thold_b]
  port :d_mode_dc => [:ex2_thrd_id_reg, :d_mode]
  port :sg_0 => [:ex2_thrd_id_reg, :sg]
  port :delay_lclkr_dc => [:ex2_thrd_id_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_thrd_id_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_thrd_id_reg, :mpw2_b]
  port :ex2_thrd_id_reg_scin => [:ex2_thrd_id_reg, :scin]
  port :ex2_thrd_id_d => [:ex2_thrd_id_reg, :din]
  port [:ex2_thrd_id_reg, :scout] => :ex2_thrd_id_reg_scout
  port [:ex2_thrd_id_reg, :dout] => :ex2_thrd_id_q

  instance :ex3_thrd_id_reg, TriRegk23
  port :vdd => [:ex3_thrd_id_reg, :vd]
  port :gnd => [:ex3_thrd_id_reg, :gd]
  port :clk => [:ex3_thrd_id_reg, :clk]
  port :rst => [:ex3_thrd_id_reg, :rst]
  port :ex2_stg_act_q => [:ex3_thrd_id_reg, :act]
  port :func_nsl_force => [:ex3_thrd_id_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_thrd_id_reg, :thold_b]
  port :d_mode_dc => [:ex3_thrd_id_reg, :d_mode]
  port :sg_0 => [:ex3_thrd_id_reg, :sg]
  port :delay_lclkr_dc => [:ex3_thrd_id_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_thrd_id_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_thrd_id_reg, :mpw2_b]
  port :ex3_thrd_id_reg_scin => [:ex3_thrd_id_reg, :scin]
  port :ex3_thrd_id_d => [:ex3_thrd_id_reg, :din]
  port [:ex3_thrd_id_reg, :scout] => :ex3_thrd_id_reg_scout
  port [:ex3_thrd_id_reg, :dout] => :ex3_thrd_id_q

  instance :ex4_thrd_id_reg, TriRlmregP29
  port :vdd => [:ex4_thrd_id_reg, :vd]
  port :gnd => [:ex4_thrd_id_reg, :gd]
  port :clk => [:ex4_thrd_id_reg, :clk]
  port :rst => [:ex4_thrd_id_reg, :rst]
  port :ex3_stg_act_q => [:ex4_thrd_id_reg, :act]
  port :func_sl_force => [:ex4_thrd_id_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_thrd_id_reg, :thold_b]
  port :d_mode_dc => [:ex4_thrd_id_reg, :d_mode]
  port :sg_0 => [:ex4_thrd_id_reg, :sg]
  port :delay_lclkr_dc => [:ex4_thrd_id_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_thrd_id_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_thrd_id_reg, :mpw2_b]
  port :ex4_thrd_id_reg_scin => [:ex4_thrd_id_reg, :scin]
  port :ex4_thrd_id_d => [:ex4_thrd_id_reg, :din]
  port [:ex4_thrd_id_reg, :scout] => :ex4_thrd_id_reg_scout
  port [:ex4_thrd_id_reg, :dout] => :ex4_thrd_id_q

  instance :ex5_thrd_id_reg, TriRegk23
  port :vdd => [:ex5_thrd_id_reg, :vd]
  port :gnd => [:ex5_thrd_id_reg, :gd]
  port :clk => [:ex5_thrd_id_reg, :clk]
  port :rst => [:ex5_thrd_id_reg, :rst]
  port :ex4_stg_act_q => [:ex5_thrd_id_reg, :act]
  port :func_nsl_force => [:ex5_thrd_id_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_thrd_id_reg, :thold_b]
  port :d_mode_dc => [:ex5_thrd_id_reg, :d_mode]
  port :sg_0 => [:ex5_thrd_id_reg, :sg]
  port :delay_lclkr_dc => [:ex5_thrd_id_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_thrd_id_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_thrd_id_reg, :mpw2_b]
  port :ex5_thrd_id_reg_scin => [:ex5_thrd_id_reg, :scin]
  port :ex5_thrd_id_d => [:ex5_thrd_id_reg, :din]
  port [:ex5_thrd_id_reg, :scout] => :ex5_thrd_id_reg_scout
  port [:ex5_thrd_id_reg, :dout] => :ex5_thrd_id_q

  instance :ex6_thrd_id_reg, TriRlmregP29
  port :vdd => [:ex6_thrd_id_reg, :vd]
  port :gnd => [:ex6_thrd_id_reg, :gd]
  port :clk => [:ex6_thrd_id_reg, :clk]
  port :rst => [:ex6_thrd_id_reg, :rst]
  port :ex5_stg_act_q => [:ex6_thrd_id_reg, :act]
  port :func_sl_force => [:ex6_thrd_id_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_thrd_id_reg, :thold_b]
  port :d_mode_dc => [:ex6_thrd_id_reg, :d_mode]
  port :sg_0 => [:ex6_thrd_id_reg, :sg]
  port :delay_lclkr_dc => [:ex6_thrd_id_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_thrd_id_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_thrd_id_reg, :mpw2_b]
  port :ex6_thrd_id_reg_scin => [:ex6_thrd_id_reg, :scin]
  port :ex6_thrd_id_d => [:ex6_thrd_id_reg, :din]
  port [:ex6_thrd_id_reg, :scout] => :ex6_thrd_id_reg_scout
  port [:ex6_thrd_id_reg, :dout] => :ex6_thrd_id_q

  instance :ex2_instr_reg, TriRlmregP26
  port :vdd => [:ex2_instr_reg, :vd]
  port :gnd => [:ex2_instr_reg, :gd]
  port :clk => [:ex2_instr_reg, :clk]
  port :rst => [:ex2_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_instr_reg, :act]
  port :func_sl_force => [:ex2_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_instr_reg, :d_mode]
  port :sg_0 => [:ex2_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_instr_reg, :mpw2_b]
  port :ex2_instr_reg_scin => [:ex2_instr_reg, :scin]
  port :ex2_instr_d => [:ex2_instr_reg, :din]
  port [:ex2_instr_reg, :scout] => :ex2_instr_reg_scout
  port [:ex2_instr_reg, :dout] => :ex2_instr_q

  instance :ex3_instr_reg, TriRegk216
  port :vdd => [:ex3_instr_reg, :vd]
  port :gnd => [:ex3_instr_reg, :gd]
  port :clk => [:ex3_instr_reg, :clk]
  port :rst => [:ex3_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_instr_reg, :act]
  port :func_nsl_force => [:ex3_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_instr_reg, :d_mode]
  port :sg_0 => [:ex3_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_instr_reg, :mpw2_b]
  port :ex3_instr_reg_scin => [:ex3_instr_reg, :scin]
  port :ex3_instr_d => [:ex3_instr_reg, :din]
  port [:ex3_instr_reg, :scout] => :ex3_instr_reg_scout
  port [:ex3_instr_reg, :dout] => :ex3_instr_q

  instance :ex4_instr_reg, TriRlmregP26
  port :vdd => [:ex4_instr_reg, :vd]
  port :gnd => [:ex4_instr_reg, :gd]
  port :clk => [:ex4_instr_reg, :clk]
  port :rst => [:ex4_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_instr_reg, :act]
  port :func_sl_force => [:ex4_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_instr_reg, :d_mode]
  port :sg_0 => [:ex4_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_instr_reg, :mpw2_b]
  port :ex4_instr_reg_scin => [:ex4_instr_reg, :scin]
  port :ex4_instr_d => [:ex4_instr_reg, :din]
  port [:ex4_instr_reg, :scout] => :ex4_instr_reg_scout
  port [:ex4_instr_reg, :dout] => :ex4_instr_q

  instance :ex5_instr_reg, TriRegk216
  port :vdd => [:ex5_instr_reg, :vd]
  port :gnd => [:ex5_instr_reg, :gd]
  port :clk => [:ex5_instr_reg, :clk]
  port :rst => [:ex5_instr_reg, :rst]
  port :ex4_stg_act_q => [:ex5_instr_reg, :act]
  port :func_nsl_force => [:ex5_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_instr_reg, :thold_b]
  port :d_mode_dc => [:ex5_instr_reg, :d_mode]
  port :sg_0 => [:ex5_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex5_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_instr_reg, :mpw2_b]
  port :ex5_instr_reg_scin => [:ex5_instr_reg, :scin]
  port :ex5_instr_d => [:ex5_instr_reg, :din]
  port [:ex5_instr_reg, :scout] => :ex5_instr_reg_scout
  port [:ex5_instr_reg, :dout] => :ex5_instr_q

  instance :ex2_target_gpr_reg, TriRlmregP17
  port :vdd => [:ex2_target_gpr_reg, :vd]
  port :gnd => [:ex2_target_gpr_reg, :gd]
  port :clk => [:ex2_target_gpr_reg, :clk]
  port :rst => [:ex2_target_gpr_reg, :rst]
  port :ex1_instr_act => [:ex2_target_gpr_reg, :act]
  port :func_sl_force => [:ex2_target_gpr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_target_gpr_reg, :thold_b]
  port :d_mode_dc => [:ex2_target_gpr_reg, :d_mode]
  port :sg_0 => [:ex2_target_gpr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_target_gpr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_target_gpr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_target_gpr_reg, :mpw2_b]
  port :ex2_target_gpr_reg_scin => [:ex2_target_gpr_reg, :scin]
  port :ex2_target_gpr_d => [:ex2_target_gpr_reg, :din]
  port [:ex2_target_gpr_reg, :scout] => :ex2_target_gpr_reg_scout
  port [:ex2_target_gpr_reg, :dout] => :ex2_target_gpr_q

  instance :ex3_target_gpr_reg, TriRegk174
  port :vdd => [:ex3_target_gpr_reg, :vd]
  port :gnd => [:ex3_target_gpr_reg, :gd]
  port :clk => [:ex3_target_gpr_reg, :clk]
  port :rst => [:ex3_target_gpr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_target_gpr_reg, :act]
  port :func_nsl_force => [:ex3_target_gpr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_target_gpr_reg, :thold_b]
  port :d_mode_dc => [:ex3_target_gpr_reg, :d_mode]
  port :sg_0 => [:ex3_target_gpr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_target_gpr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_target_gpr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_target_gpr_reg, :mpw2_b]
  port :ex3_target_gpr_reg_scin => [:ex3_target_gpr_reg, :scin]
  port :ex3_target_gpr_d => [:ex3_target_gpr_reg, :din]
  port [:ex3_target_gpr_reg, :scout] => :ex3_target_gpr_reg_scout
  port [:ex3_target_gpr_reg, :dout] => :ex3_target_gpr_q

  instance :ex4_target_gpr_reg, TriRlmregP17
  port :vdd => [:ex4_target_gpr_reg, :vd]
  port :gnd => [:ex4_target_gpr_reg, :gd]
  port :clk => [:ex4_target_gpr_reg, :clk]
  port :rst => [:ex4_target_gpr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_target_gpr_reg, :act]
  port :func_sl_force => [:ex4_target_gpr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_target_gpr_reg, :thold_b]
  port :d_mode_dc => [:ex4_target_gpr_reg, :d_mode]
  port :sg_0 => [:ex4_target_gpr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_target_gpr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_target_gpr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_target_gpr_reg, :mpw2_b]
  port :ex4_target_gpr_reg_scin => [:ex4_target_gpr_reg, :scin]
  port :ex4_target_gpr_d => [:ex4_target_gpr_reg, :din]
  port [:ex4_target_gpr_reg, :scout] => :ex4_target_gpr_reg_scout
  port [:ex4_target_gpr_reg, :dout] => :ex4_target_gpr_q

  instance :ex5_target_gpr_reg, TriRegk174
  port :vdd => [:ex5_target_gpr_reg, :vd]
  port :gnd => [:ex5_target_gpr_reg, :gd]
  port :clk => [:ex5_target_gpr_reg, :clk]
  port :rst => [:ex5_target_gpr_reg, :rst]
  port :ex4_stg_act_q => [:ex5_target_gpr_reg, :act]
  port :func_nsl_force => [:ex5_target_gpr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_target_gpr_reg, :thold_b]
  port :d_mode_dc => [:ex5_target_gpr_reg, :d_mode]
  port :sg_0 => [:ex5_target_gpr_reg, :sg]
  port :delay_lclkr_dc => [:ex5_target_gpr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_target_gpr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_target_gpr_reg, :mpw2_b]
  port :ex5_target_gpr_reg_scin => [:ex5_target_gpr_reg, :scin]
  port :ex5_target_gpr_d => [:ex5_target_gpr_reg, :din]
  port [:ex5_target_gpr_reg, :scout] => :ex5_target_gpr_reg_scout
  port [:ex5_target_gpr_reg, :dout] => :ex5_target_gpr_q

  instance :ex2_dcbt_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_dcbt_instr_reg, :vd]
  port :gnd => [:ex2_dcbt_instr_reg, :gd]
  port :clk => [:ex2_dcbt_instr_reg, :clk]
  port :rst => [:ex2_dcbt_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_dcbt_instr_reg, :act]
  port :func_sl_force => [:ex2_dcbt_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_dcbt_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_dcbt_instr_reg, :d_mode]
  port :sg_0 => [:ex2_dcbt_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_dcbt_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_dcbt_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_dcbt_instr_reg, :mpw2_b]
  port :ex2_dcbt_instr_reg_scin => [:ex2_dcbt_instr_reg, :scin]
  port :ex2_dcbt_instr_d => [:ex2_dcbt_instr_reg, :din]
  port [:ex2_dcbt_instr_reg, :scout] => :ex2_dcbt_instr_reg_scout
  port [:ex2_dcbt_instr_reg, :dout] => :ex2_dcbt_instr_q

  instance :ex3_dcbt_instr_reg, TriRegk23
  port :vdd => [:ex3_dcbt_instr_reg, :vd]
  port :gnd => [:ex3_dcbt_instr_reg, :gd]
  port :clk => [:ex3_dcbt_instr_reg, :clk]
  port :rst => [:ex3_dcbt_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_dcbt_instr_reg, :act]
  port :func_nsl_force => [:ex3_dcbt_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_dcbt_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_dcbt_instr_reg, :d_mode]
  port :sg_0 => [:ex3_dcbt_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_dcbt_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_dcbt_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_dcbt_instr_reg, :mpw2_b]
  port :ex3_dcbt_instr_reg_scin => [:ex3_dcbt_instr_reg, :scin]
  port :ex3_dcbt_instr_d => [:ex3_dcbt_instr_reg, :din]
  port [:ex3_dcbt_instr_reg, :scout] => :ex3_dcbt_instr_reg_scout
  port [:ex3_dcbt_instr_reg, :dout] => :ex3_dcbt_instr_q

  instance :ex4_dcbt_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_dcbt_instr_reg, :vd]
  port :gnd => [:ex4_dcbt_instr_reg, :gd]
  port :clk => [:ex4_dcbt_instr_reg, :clk]
  port :rst => [:ex4_dcbt_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_dcbt_instr_reg, :act]
  port :func_sl_force => [:ex4_dcbt_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_dcbt_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_dcbt_instr_reg, :d_mode]
  port :sg_0 => [:ex4_dcbt_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_dcbt_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_dcbt_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_dcbt_instr_reg, :mpw2_b]
  port :ex4_dcbt_instr_reg_scin => [:ex4_dcbt_instr_reg, :scin]
  port :ex4_dcbt_instr_d => [:ex4_dcbt_instr_reg, :din]
  port [:ex4_dcbt_instr_reg, :scout] => :ex4_dcbt_instr_reg_scout
  port [:ex4_dcbt_instr_reg, :dout] => :ex4_dcbt_instr_q

  instance :ex2_pfetch_val_reg, TriRlmlatchP
  port :vdd => [:ex2_pfetch_val_reg, :vd]
  port :gnd => [:ex2_pfetch_val_reg, :gd]
  port :clk => [:ex2_pfetch_val_reg, :clk]
  port :rst => [:ex2_pfetch_val_reg, :rst]
  port :tiup => [:ex2_pfetch_val_reg, :act]
  port :func_sl_force => [:ex2_pfetch_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_pfetch_val_reg, :thold_b]
  port :d_mode_dc => [:ex2_pfetch_val_reg, :d_mode]
  port :sg_0 => [:ex2_pfetch_val_reg, :sg]
  port :delay_lclkr_dc => [:ex2_pfetch_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_pfetch_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_pfetch_val_reg, :mpw2_b]
  port :ex2_pfetch_val_reg_scin => [:ex2_pfetch_val_reg, :scin]
  port :ex2_pfetch_val_d => [:ex2_pfetch_val_reg, :din]
  port [:ex2_pfetch_val_reg, :scout] => :ex2_pfetch_val_reg_scout
  port [:ex2_pfetch_val_reg, :dout] => :ex2_pfetch_val_q

  instance :ex3_pfetch_val_reg, TriRlmlatchP
  port :vdd => [:ex3_pfetch_val_reg, :vd]
  port :gnd => [:ex3_pfetch_val_reg, :gd]
  port :clk => [:ex3_pfetch_val_reg, :clk]
  port :rst => [:ex3_pfetch_val_reg, :rst]
  port :tiup => [:ex3_pfetch_val_reg, :act]
  port :func_sl_force => [:ex3_pfetch_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex3_pfetch_val_reg, :thold_b]
  port :d_mode_dc => [:ex3_pfetch_val_reg, :d_mode]
  port :sg_0 => [:ex3_pfetch_val_reg, :sg]
  port :delay_lclkr_dc => [:ex3_pfetch_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_pfetch_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_pfetch_val_reg, :mpw2_b]
  port :ex3_pfetch_val_reg_scin => [:ex3_pfetch_val_reg, :scin]
  port :ex3_pfetch_val_d => [:ex3_pfetch_val_reg, :din]
  port [:ex3_pfetch_val_reg, :scout] => :ex3_pfetch_val_reg_scout
  port [:ex3_pfetch_val_reg, :dout] => :ex3_pfetch_val_q

  instance :ex4_pfetch_val_reg, TriRlmlatchP
  port :vdd => [:ex4_pfetch_val_reg, :vd]
  port :gnd => [:ex4_pfetch_val_reg, :gd]
  port :clk => [:ex4_pfetch_val_reg, :clk]
  port :rst => [:ex4_pfetch_val_reg, :rst]
  port :tiup => [:ex4_pfetch_val_reg, :act]
  port :func_sl_force => [:ex4_pfetch_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_pfetch_val_reg, :thold_b]
  port :d_mode_dc => [:ex4_pfetch_val_reg, :d_mode]
  port :sg_0 => [:ex4_pfetch_val_reg, :sg]
  port :delay_lclkr_dc => [:ex4_pfetch_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_pfetch_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_pfetch_val_reg, :mpw2_b]
  port :ex4_pfetch_val_reg_scin => [:ex4_pfetch_val_reg, :scin]
  port :ex4_pfetch_val_d => [:ex4_pfetch_val_reg, :din]
  port [:ex4_pfetch_val_reg, :scout] => :ex4_pfetch_val_reg_scout
  port [:ex4_pfetch_val_reg, :dout] => :ex4_pfetch_val_q

  instance :ex5_pfetch_val_reg, TriRlmlatchP
  port :vdd => [:ex5_pfetch_val_reg, :vd]
  port :gnd => [:ex5_pfetch_val_reg, :gd]
  port :clk => [:ex5_pfetch_val_reg, :clk]
  port :rst => [:ex5_pfetch_val_reg, :rst]
  port :tiup => [:ex5_pfetch_val_reg, :act]
  port :func_sl_force => [:ex5_pfetch_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_pfetch_val_reg, :thold_b]
  port :d_mode_dc => [:ex5_pfetch_val_reg, :d_mode]
  port :sg_0 => [:ex5_pfetch_val_reg, :sg]
  port :delay_lclkr_dc => [:ex5_pfetch_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_pfetch_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_pfetch_val_reg, :mpw2_b]
  port :ex5_pfetch_val_reg_scin => [:ex5_pfetch_val_reg, :scin]
  port :ex5_pfetch_val_d => [:ex5_pfetch_val_reg, :din]
  port [:ex5_pfetch_val_reg, :scout] => :ex5_pfetch_val_reg_scout
  port [:ex5_pfetch_val_reg, :dout] => :ex5_pfetch_val_q

  instance :ex6_pfetch_val_reg, TriRlmlatchP
  port :vdd => [:ex6_pfetch_val_reg, :vd]
  port :gnd => [:ex6_pfetch_val_reg, :gd]
  port :clk => [:ex6_pfetch_val_reg, :clk]
  port :rst => [:ex6_pfetch_val_reg, :rst]
  port :tiup => [:ex6_pfetch_val_reg, :act]
  port :func_sl_force => [:ex6_pfetch_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_pfetch_val_reg, :thold_b]
  port :d_mode_dc => [:ex6_pfetch_val_reg, :d_mode]
  port :sg_0 => [:ex6_pfetch_val_reg, :sg]
  port :delay_lclkr_dc => [:ex6_pfetch_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_pfetch_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_pfetch_val_reg, :mpw2_b]
  port :ex6_pfetch_val_reg_scin => [:ex6_pfetch_val_reg, :scin]
  port :ex6_pfetch_val_d => [:ex6_pfetch_val_reg, :din]
  port [:ex6_pfetch_val_reg, :scout] => :ex6_pfetch_val_reg_scout
  port [:ex6_pfetch_val_reg, :dout] => :ex6_pfetch_val_q

  instance :ex2_dcbtst_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_dcbtst_instr_reg, :vd]
  port :gnd => [:ex2_dcbtst_instr_reg, :gd]
  port :clk => [:ex2_dcbtst_instr_reg, :clk]
  port :rst => [:ex2_dcbtst_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_dcbtst_instr_reg, :act]
  port :func_sl_force => [:ex2_dcbtst_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_dcbtst_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_dcbtst_instr_reg, :d_mode]
  port :sg_0 => [:ex2_dcbtst_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_dcbtst_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_dcbtst_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_dcbtst_instr_reg, :mpw2_b]
  port :ex2_dcbtst_instr_reg_scin => [:ex2_dcbtst_instr_reg, :scin]
  port :ex2_dcbtst_instr_d => [:ex2_dcbtst_instr_reg, :din]
  port [:ex2_dcbtst_instr_reg, :scout] => :ex2_dcbtst_instr_reg_scout
  port [:ex2_dcbtst_instr_reg, :dout] => :ex2_dcbtst_instr_q

  instance :ex3_dcbtst_instr_reg, TriRegk23
  port :vdd => [:ex3_dcbtst_instr_reg, :vd]
  port :gnd => [:ex3_dcbtst_instr_reg, :gd]
  port :clk => [:ex3_dcbtst_instr_reg, :clk]
  port :rst => [:ex3_dcbtst_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_dcbtst_instr_reg, :act]
  port :func_nsl_force => [:ex3_dcbtst_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_dcbtst_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_dcbtst_instr_reg, :d_mode]
  port :sg_0 => [:ex3_dcbtst_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_dcbtst_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_dcbtst_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_dcbtst_instr_reg, :mpw2_b]
  port :ex3_dcbtst_instr_reg_scin => [:ex3_dcbtst_instr_reg, :scin]
  port :ex3_dcbtst_instr_d => [:ex3_dcbtst_instr_reg, :din]
  port [:ex3_dcbtst_instr_reg, :scout] => :ex3_dcbtst_instr_reg_scout
  port [:ex3_dcbtst_instr_reg, :dout] => :ex3_dcbtst_instr_q

  instance :ex4_dcbtst_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_dcbtst_instr_reg, :vd]
  port :gnd => [:ex4_dcbtst_instr_reg, :gd]
  port :clk => [:ex4_dcbtst_instr_reg, :clk]
  port :rst => [:ex4_dcbtst_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_dcbtst_instr_reg, :act]
  port :func_sl_force => [:ex4_dcbtst_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_dcbtst_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_dcbtst_instr_reg, :d_mode]
  port :sg_0 => [:ex4_dcbtst_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_dcbtst_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_dcbtst_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_dcbtst_instr_reg, :mpw2_b]
  port :ex4_dcbtst_instr_reg_scin => [:ex4_dcbtst_instr_reg, :scin]
  port :ex4_dcbtst_instr_d => [:ex4_dcbtst_instr_reg, :din]
  port [:ex4_dcbtst_instr_reg, :scout] => :ex4_dcbtst_instr_reg_scout
  port [:ex4_dcbtst_instr_reg, :dout] => :ex4_dcbtst_instr_q

  instance :ex2_wchk_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_wchk_instr_reg, :vd]
  port :gnd => [:ex2_wchk_instr_reg, :gd]
  port :clk => [:ex2_wchk_instr_reg, :clk]
  port :rst => [:ex2_wchk_instr_reg, :rst]
  port :tiup => [:ex2_wchk_instr_reg, :act]
  port :func_sl_force => [:ex2_wchk_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_wchk_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_wchk_instr_reg, :d_mode]
  port :sg_0 => [:ex2_wchk_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_wchk_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_wchk_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_wchk_instr_reg, :mpw2_b]
  port :ex2_wchk_instr_reg_scin => [:ex2_wchk_instr_reg, :scin]
  port :ex2_wchk_instr_d => [:ex2_wchk_instr_reg, :din]
  port [:ex2_wchk_instr_reg, :scout] => :ex2_wchk_instr_reg_scout
  port [:ex2_wchk_instr_reg, :dout] => :ex2_wchk_instr_q

  instance :ex3_wchk_instr_reg, TriRegk23
  port :vdd => [:ex3_wchk_instr_reg, :vd]
  port :gnd => [:ex3_wchk_instr_reg, :gd]
  port :clk => [:ex3_wchk_instr_reg, :clk]
  port :rst => [:ex3_wchk_instr_reg, :rst]
  port :tiup => [:ex3_wchk_instr_reg, :act]
  port :func_nsl_force => [:ex3_wchk_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_wchk_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_wchk_instr_reg, :d_mode]
  port :sg_0 => [:ex3_wchk_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_wchk_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_wchk_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_wchk_instr_reg, :mpw2_b]
  port :ex3_wchk_instr_reg_scin => [:ex3_wchk_instr_reg, :scin]
  port :ex3_wchk_instr_d => [:ex3_wchk_instr_reg, :din]
  port [:ex3_wchk_instr_reg, :scout] => :ex3_wchk_instr_reg_scout
  port [:ex3_wchk_instr_reg, :dout] => :ex3_wchk_instr_q

  instance :ex4_wchk_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_wchk_instr_reg, :vd]
  port :gnd => [:ex4_wchk_instr_reg, :gd]
  port :clk => [:ex4_wchk_instr_reg, :clk]
  port :rst => [:ex4_wchk_instr_reg, :rst]
  port :tiup => [:ex4_wchk_instr_reg, :act]
  port :func_sl_force => [:ex4_wchk_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_wchk_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_wchk_instr_reg, :d_mode]
  port :sg_0 => [:ex4_wchk_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_wchk_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_wchk_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_wchk_instr_reg, :mpw2_b]
  port :ex4_wchk_instr_reg_scin => [:ex4_wchk_instr_reg, :scin]
  port :ex4_wchk_instr_d => [:ex4_wchk_instr_reg, :din]
  port [:ex4_wchk_instr_reg, :scout] => :ex4_wchk_instr_reg_scout
  port [:ex4_wchk_instr_reg, :dout] => :ex4_wchk_instr_q

  instance :ex2_dcbst_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_dcbst_instr_reg, :vd]
  port :gnd => [:ex2_dcbst_instr_reg, :gd]
  port :clk => [:ex2_dcbst_instr_reg, :clk]
  port :rst => [:ex2_dcbst_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_dcbst_instr_reg, :act]
  port :func_sl_force => [:ex2_dcbst_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_dcbst_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_dcbst_instr_reg, :d_mode]
  port :sg_0 => [:ex2_dcbst_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_dcbst_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_dcbst_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_dcbst_instr_reg, :mpw2_b]
  port :ex2_dcbst_instr_reg_scin => [:ex2_dcbst_instr_reg, :scin]
  port :ex2_dcbst_instr_d => [:ex2_dcbst_instr_reg, :din]
  port [:ex2_dcbst_instr_reg, :scout] => :ex2_dcbst_instr_reg_scout
  port [:ex2_dcbst_instr_reg, :dout] => :ex2_dcbst_instr_q

  instance :ex3_dcbst_instr_reg, TriRegk23
  port :vdd => [:ex3_dcbst_instr_reg, :vd]
  port :gnd => [:ex3_dcbst_instr_reg, :gd]
  port :clk => [:ex3_dcbst_instr_reg, :clk]
  port :rst => [:ex3_dcbst_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_dcbst_instr_reg, :act]
  port :func_nsl_force => [:ex3_dcbst_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_dcbst_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_dcbst_instr_reg, :d_mode]
  port :sg_0 => [:ex3_dcbst_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_dcbst_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_dcbst_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_dcbst_instr_reg, :mpw2_b]
  port :ex3_dcbst_instr_reg_scin => [:ex3_dcbst_instr_reg, :scin]
  port :ex3_dcbst_instr_d => [:ex3_dcbst_instr_reg, :din]
  port [:ex3_dcbst_instr_reg, :scout] => :ex3_dcbst_instr_reg_scout
  port [:ex3_dcbst_instr_reg, :dout] => :ex3_dcbst_instr_q

  instance :ex4_dcbst_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_dcbst_instr_reg, :vd]
  port :gnd => [:ex4_dcbst_instr_reg, :gd]
  port :clk => [:ex4_dcbst_instr_reg, :clk]
  port :rst => [:ex4_dcbst_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_dcbst_instr_reg, :act]
  port :func_sl_force => [:ex4_dcbst_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_dcbst_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_dcbst_instr_reg, :d_mode]
  port :sg_0 => [:ex4_dcbst_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_dcbst_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_dcbst_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_dcbst_instr_reg, :mpw2_b]
  port :ex4_dcbst_instr_reg_scin => [:ex4_dcbst_instr_reg, :scin]
  port :ex4_dcbst_instr_d => [:ex4_dcbst_instr_reg, :din]
  port [:ex4_dcbst_instr_reg, :scout] => :ex4_dcbst_instr_reg_scout
  port [:ex4_dcbst_instr_reg, :dout] => :ex4_dcbst_instr_q

  instance :ex2_dcbf_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_dcbf_instr_reg, :vd]
  port :gnd => [:ex2_dcbf_instr_reg, :gd]
  port :clk => [:ex2_dcbf_instr_reg, :clk]
  port :rst => [:ex2_dcbf_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_dcbf_instr_reg, :act]
  port :func_sl_force => [:ex2_dcbf_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_dcbf_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_dcbf_instr_reg, :d_mode]
  port :sg_0 => [:ex2_dcbf_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_dcbf_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_dcbf_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_dcbf_instr_reg, :mpw2_b]
  port :ex2_dcbf_instr_reg_scin => [:ex2_dcbf_instr_reg, :scin]
  port :ex2_dcbf_instr_d => [:ex2_dcbf_instr_reg, :din]
  port [:ex2_dcbf_instr_reg, :scout] => :ex2_dcbf_instr_reg_scout
  port [:ex2_dcbf_instr_reg, :dout] => :ex2_dcbf_instr_q

  instance :ex3_dcbf_instr_reg, TriRegk23
  port :vdd => [:ex3_dcbf_instr_reg, :vd]
  port :gnd => [:ex3_dcbf_instr_reg, :gd]
  port :clk => [:ex3_dcbf_instr_reg, :clk]
  port :rst => [:ex3_dcbf_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_dcbf_instr_reg, :act]
  port :func_nsl_force => [:ex3_dcbf_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_dcbf_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_dcbf_instr_reg, :d_mode]
  port :sg_0 => [:ex3_dcbf_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_dcbf_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_dcbf_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_dcbf_instr_reg, :mpw2_b]
  port :ex3_dcbf_instr_reg_scin => [:ex3_dcbf_instr_reg, :scin]
  port :ex3_dcbf_instr_d => [:ex3_dcbf_instr_reg, :din]
  port [:ex3_dcbf_instr_reg, :scout] => :ex3_dcbf_instr_reg_scout
  port [:ex3_dcbf_instr_reg, :dout] => :ex3_dcbf_instr_q

  instance :ex4_dcbf_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_dcbf_instr_reg, :vd]
  port :gnd => [:ex4_dcbf_instr_reg, :gd]
  port :clk => [:ex4_dcbf_instr_reg, :clk]
  port :rst => [:ex4_dcbf_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_dcbf_instr_reg, :act]
  port :func_sl_force => [:ex4_dcbf_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_dcbf_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_dcbf_instr_reg, :d_mode]
  port :sg_0 => [:ex4_dcbf_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_dcbf_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_dcbf_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_dcbf_instr_reg, :mpw2_b]
  port :ex4_dcbf_instr_reg_scin => [:ex4_dcbf_instr_reg, :scin]
  port :ex4_dcbf_instr_d => [:ex4_dcbf_instr_reg, :din]
  port [:ex4_dcbf_instr_reg, :scout] => :ex4_dcbf_instr_reg_scout
  port [:ex4_dcbf_instr_reg, :dout] => :ex4_dcbf_instr_q

  instance :ex2_mtspr_trace_reg, TriRlmlatchP
  port :vdd => [:ex2_mtspr_trace_reg, :vd]
  port :gnd => [:ex2_mtspr_trace_reg, :gd]
  port :clk => [:ex2_mtspr_trace_reg, :clk]
  port :rst => [:ex2_mtspr_trace_reg, :rst]
  port :tiup => [:ex2_mtspr_trace_reg, :act]
  port :func_sl_force => [:ex2_mtspr_trace_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_mtspr_trace_reg, :thold_b]
  port :d_mode_dc => [:ex2_mtspr_trace_reg, :d_mode]
  port :sg_0 => [:ex2_mtspr_trace_reg, :sg]
  port :delay_lclkr_dc => [:ex2_mtspr_trace_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_mtspr_trace_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_mtspr_trace_reg, :mpw2_b]
  port :ex2_mtspr_trace_reg_scin => [:ex2_mtspr_trace_reg, :scin]
  port :ex2_mtspr_trace_d => [:ex2_mtspr_trace_reg, :din]
  port [:ex2_mtspr_trace_reg, :scout] => :ex2_mtspr_trace_reg_scout
  port [:ex2_mtspr_trace_reg, :dout] => :ex2_mtspr_trace_q

  instance :ex3_mtspr_trace_reg, TriRegk23
  port :vdd => [:ex3_mtspr_trace_reg, :vd]
  port :gnd => [:ex3_mtspr_trace_reg, :gd]
  port :clk => [:ex3_mtspr_trace_reg, :clk]
  port :rst => [:ex3_mtspr_trace_reg, :rst]
  port :tiup => [:ex3_mtspr_trace_reg, :act]
  port :func_nsl_force => [:ex3_mtspr_trace_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_mtspr_trace_reg, :thold_b]
  port :d_mode_dc => [:ex3_mtspr_trace_reg, :d_mode]
  port :sg_0 => [:ex3_mtspr_trace_reg, :sg]
  port :delay_lclkr_dc => [:ex3_mtspr_trace_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_mtspr_trace_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_mtspr_trace_reg, :mpw2_b]
  port :ex3_mtspr_trace_reg_scin => [:ex3_mtspr_trace_reg, :scin]
  port :ex3_mtspr_trace_d => [:ex3_mtspr_trace_reg, :din]
  port [:ex3_mtspr_trace_reg, :scout] => :ex3_mtspr_trace_reg_scout
  port [:ex3_mtspr_trace_reg, :dout] => :ex3_mtspr_trace_q

  instance :ex4_mtspr_trace_reg, TriRlmlatchP
  port :vdd => [:ex4_mtspr_trace_reg, :vd]
  port :gnd => [:ex4_mtspr_trace_reg, :gd]
  port :clk => [:ex4_mtspr_trace_reg, :clk]
  port :rst => [:ex4_mtspr_trace_reg, :rst]
  port :tiup => [:ex4_mtspr_trace_reg, :act]
  port :func_sl_force => [:ex4_mtspr_trace_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_mtspr_trace_reg, :thold_b]
  port :d_mode_dc => [:ex4_mtspr_trace_reg, :d_mode]
  port :sg_0 => [:ex4_mtspr_trace_reg, :sg]
  port :delay_lclkr_dc => [:ex4_mtspr_trace_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_mtspr_trace_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_mtspr_trace_reg, :mpw2_b]
  port :ex4_mtspr_trace_reg_scin => [:ex4_mtspr_trace_reg, :scin]
  port :ex4_mtspr_trace_d => [:ex4_mtspr_trace_reg, :din]
  port [:ex4_mtspr_trace_reg, :scout] => :ex4_mtspr_trace_reg_scout
  port [:ex4_mtspr_trace_reg, :dout] => :ex4_mtspr_trace_q

  instance :ex2_sync_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_sync_instr_reg, :vd]
  port :gnd => [:ex2_sync_instr_reg, :gd]
  port :clk => [:ex2_sync_instr_reg, :clk]
  port :rst => [:ex2_sync_instr_reg, :rst]
  port :tiup => [:ex2_sync_instr_reg, :act]
  port :func_sl_force => [:ex2_sync_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_sync_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_sync_instr_reg, :d_mode]
  port :sg_0 => [:ex2_sync_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_sync_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_sync_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_sync_instr_reg, :mpw2_b]
  port :ex2_sync_instr_reg_scin => [:ex2_sync_instr_reg, :scin]
  port :ex2_sync_instr_d => [:ex2_sync_instr_reg, :din]
  port [:ex2_sync_instr_reg, :scout] => :ex2_sync_instr_reg_scout
  port [:ex2_sync_instr_reg, :dout] => :ex2_sync_instr_q

  instance :ex3_sync_instr_reg, TriRegk23
  port :vdd => [:ex3_sync_instr_reg, :vd]
  port :gnd => [:ex3_sync_instr_reg, :gd]
  port :clk => [:ex3_sync_instr_reg, :clk]
  port :rst => [:ex3_sync_instr_reg, :rst]
  port :tiup => [:ex3_sync_instr_reg, :act]
  port :func_nsl_force => [:ex3_sync_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_sync_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_sync_instr_reg, :d_mode]
  port :sg_0 => [:ex3_sync_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_sync_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_sync_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_sync_instr_reg, :mpw2_b]
  port :ex3_sync_instr_reg_scin => [:ex3_sync_instr_reg, :scin]
  port :ex3_sync_instr_d => [:ex3_sync_instr_reg, :din]
  port [:ex3_sync_instr_reg, :scout] => :ex3_sync_instr_reg_scout
  port [:ex3_sync_instr_reg, :dout] => :ex3_sync_instr_q

  instance :ex4_sync_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_sync_instr_reg, :vd]
  port :gnd => [:ex4_sync_instr_reg, :gd]
  port :clk => [:ex4_sync_instr_reg, :clk]
  port :rst => [:ex4_sync_instr_reg, :rst]
  port :tiup => [:ex4_sync_instr_reg, :act]
  port :func_sl_force => [:ex4_sync_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_sync_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_sync_instr_reg, :d_mode]
  port :sg_0 => [:ex4_sync_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_sync_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_sync_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_sync_instr_reg, :mpw2_b]
  port :ex4_sync_instr_reg_scin => [:ex4_sync_instr_reg, :scin]
  port :ex4_sync_instr_d => [:ex4_sync_instr_reg, :din]
  port [:ex4_sync_instr_reg, :scout] => :ex4_sync_instr_reg_scout
  port [:ex4_sync_instr_reg, :dout] => :ex4_sync_instr_q

  instance :ex2_l_fld_reg, TriRlmregP13
  port :vdd => [:ex2_l_fld_reg, :vd]
  port :gnd => [:ex2_l_fld_reg, :gd]
  port :clk => [:ex2_l_fld_reg, :clk]
  port :rst => [:ex2_l_fld_reg, :rst]
  port :ex1_instr_act => [:ex2_l_fld_reg, :act]
  port :func_sl_force => [:ex2_l_fld_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_l_fld_reg, :thold_b]
  port :d_mode_dc => [:ex2_l_fld_reg, :d_mode]
  port :sg_0 => [:ex2_l_fld_reg, :sg]
  port :delay_lclkr_dc => [:ex2_l_fld_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_l_fld_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_l_fld_reg, :mpw2_b]
  port :ex2_l_fld_reg_scin => [:ex2_l_fld_reg, :scin]
  port :ex2_l_fld_d => [:ex2_l_fld_reg, :din]
  port [:ex2_l_fld_reg, :scout] => :ex2_l_fld_reg_scout
  port [:ex2_l_fld_reg, :dout] => :ex2_l_fld_q

  instance :ex3_l_fld_reg, TriRegk170
  port :vdd => [:ex3_l_fld_reg, :vd]
  port :gnd => [:ex3_l_fld_reg, :gd]
  port :clk => [:ex3_l_fld_reg, :clk]
  port :rst => [:ex3_l_fld_reg, :rst]
  port :ex2_stg_act_q => [:ex3_l_fld_reg, :act]
  port :func_nsl_force => [:ex3_l_fld_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_l_fld_reg, :thold_b]
  port :d_mode_dc => [:ex3_l_fld_reg, :d_mode]
  port :sg_0 => [:ex3_l_fld_reg, :sg]
  port :delay_lclkr_dc => [:ex3_l_fld_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_l_fld_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_l_fld_reg, :mpw2_b]
  port :ex3_l_fld_reg_scin => [:ex3_l_fld_reg, :scin]
  port :ex3_l_fld_d => [:ex3_l_fld_reg, :din]
  port [:ex3_l_fld_reg, :scout] => :ex3_l_fld_reg_scout
  port [:ex3_l_fld_reg, :dout] => :ex3_l_fld_q

  instance :ex4_l_fld_reg, TriRlmregP13
  port :vdd => [:ex4_l_fld_reg, :vd]
  port :gnd => [:ex4_l_fld_reg, :gd]
  port :clk => [:ex4_l_fld_reg, :clk]
  port :rst => [:ex4_l_fld_reg, :rst]
  port :ex3_stg_act_q => [:ex4_l_fld_reg, :act]
  port :func_sl_force => [:ex4_l_fld_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_l_fld_reg, :thold_b]
  port :d_mode_dc => [:ex4_l_fld_reg, :d_mode]
  port :sg_0 => [:ex4_l_fld_reg, :sg]
  port :delay_lclkr_dc => [:ex4_l_fld_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_l_fld_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_l_fld_reg, :mpw2_b]
  port :ex4_l_fld_reg_scin => [:ex4_l_fld_reg, :scin]
  port :ex4_l_fld_d => [:ex4_l_fld_reg, :din]
  port [:ex4_l_fld_reg, :scout] => :ex4_l_fld_reg_scout
  port [:ex4_l_fld_reg, :dout] => :ex4_l_fld_q

  instance :ex5_l_fld_reg, TriRegk170
  port :vdd => [:ex5_l_fld_reg, :vd]
  port :gnd => [:ex5_l_fld_reg, :gd]
  port :clk => [:ex5_l_fld_reg, :clk]
  port :rst => [:ex5_l_fld_reg, :rst]
  port :ex4_stg_act_q => [:ex5_l_fld_reg, :act]
  port :func_nsl_force => [:ex5_l_fld_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_l_fld_reg, :thold_b]
  port :d_mode_dc => [:ex5_l_fld_reg, :d_mode]
  port :sg_0 => [:ex5_l_fld_reg, :sg]
  port :delay_lclkr_dc => [:ex5_l_fld_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_l_fld_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_l_fld_reg, :mpw2_b]
  port :ex5_l_fld_reg_scin => [:ex5_l_fld_reg, :scin]
  port :ex5_l_fld_d => [:ex5_l_fld_reg, :din]
  port [:ex5_l_fld_reg, :scout] => :ex5_l_fld_reg_scout
  port [:ex5_l_fld_reg, :dout] => :ex5_l_fld_q

  instance :ex2_dcbi_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_dcbi_instr_reg, :vd]
  port :gnd => [:ex2_dcbi_instr_reg, :gd]
  port :clk => [:ex2_dcbi_instr_reg, :clk]
  port :rst => [:ex2_dcbi_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_dcbi_instr_reg, :act]
  port :func_sl_force => [:ex2_dcbi_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_dcbi_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_dcbi_instr_reg, :d_mode]
  port :sg_0 => [:ex2_dcbi_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_dcbi_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_dcbi_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_dcbi_instr_reg, :mpw2_b]
  port :ex2_dcbi_instr_reg_scin => [:ex2_dcbi_instr_reg, :scin]
  port :ex2_dcbi_instr_d => [:ex2_dcbi_instr_reg, :din]
  port [:ex2_dcbi_instr_reg, :scout] => :ex2_dcbi_instr_reg_scout
  port [:ex2_dcbi_instr_reg, :dout] => :ex2_dcbi_instr_q

  instance :ex3_dcbi_instr_reg, TriRegk23
  port :vdd => [:ex3_dcbi_instr_reg, :vd]
  port :gnd => [:ex3_dcbi_instr_reg, :gd]
  port :clk => [:ex3_dcbi_instr_reg, :clk]
  port :rst => [:ex3_dcbi_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_dcbi_instr_reg, :act]
  port :func_nsl_force => [:ex3_dcbi_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_dcbi_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_dcbi_instr_reg, :d_mode]
  port :sg_0 => [:ex3_dcbi_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_dcbi_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_dcbi_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_dcbi_instr_reg, :mpw2_b]
  port :ex3_dcbi_instr_reg_scin => [:ex3_dcbi_instr_reg, :scin]
  port :ex3_dcbi_instr_d => [:ex3_dcbi_instr_reg, :din]
  port [:ex3_dcbi_instr_reg, :scout] => :ex3_dcbi_instr_reg_scout
  port [:ex3_dcbi_instr_reg, :dout] => :ex3_dcbi_instr_q

  instance :ex4_dcbi_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_dcbi_instr_reg, :vd]
  port :gnd => [:ex4_dcbi_instr_reg, :gd]
  port :clk => [:ex4_dcbi_instr_reg, :clk]
  port :rst => [:ex4_dcbi_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_dcbi_instr_reg, :act]
  port :func_sl_force => [:ex4_dcbi_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_dcbi_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_dcbi_instr_reg, :d_mode]
  port :sg_0 => [:ex4_dcbi_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_dcbi_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_dcbi_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_dcbi_instr_reg, :mpw2_b]
  port :ex4_dcbi_instr_reg_scin => [:ex4_dcbi_instr_reg, :scin]
  port :ex4_dcbi_instr_d => [:ex4_dcbi_instr_reg, :din]
  port [:ex4_dcbi_instr_reg, :scout] => :ex4_dcbi_instr_reg_scout
  port [:ex4_dcbi_instr_reg, :dout] => :ex4_dcbi_instr_q

  instance :ex2_dcbz_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_dcbz_instr_reg, :vd]
  port :gnd => [:ex2_dcbz_instr_reg, :gd]
  port :clk => [:ex2_dcbz_instr_reg, :clk]
  port :rst => [:ex2_dcbz_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_dcbz_instr_reg, :act]
  port :func_sl_force => [:ex2_dcbz_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_dcbz_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_dcbz_instr_reg, :d_mode]
  port :sg_0 => [:ex2_dcbz_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_dcbz_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_dcbz_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_dcbz_instr_reg, :mpw2_b]
  port :ex2_dcbz_instr_reg_scin => [:ex2_dcbz_instr_reg, :scin]
  port :ex2_dcbz_instr_d => [:ex2_dcbz_instr_reg, :din]
  port [:ex2_dcbz_instr_reg, :scout] => :ex2_dcbz_instr_reg_scout
  port [:ex2_dcbz_instr_reg, :dout] => :ex2_dcbz_instr_q

  instance :ex3_dcbz_instr_reg, TriRegk23
  port :vdd => [:ex3_dcbz_instr_reg, :vd]
  port :gnd => [:ex3_dcbz_instr_reg, :gd]
  port :clk => [:ex3_dcbz_instr_reg, :clk]
  port :rst => [:ex3_dcbz_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_dcbz_instr_reg, :act]
  port :func_nsl_force => [:ex3_dcbz_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_dcbz_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_dcbz_instr_reg, :d_mode]
  port :sg_0 => [:ex3_dcbz_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_dcbz_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_dcbz_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_dcbz_instr_reg, :mpw2_b]
  port :ex3_dcbz_instr_reg_scin => [:ex3_dcbz_instr_reg, :scin]
  port :ex3_dcbz_instr_d => [:ex3_dcbz_instr_reg, :din]
  port [:ex3_dcbz_instr_reg, :scout] => :ex3_dcbz_instr_reg_scout
  port [:ex3_dcbz_instr_reg, :dout] => :ex3_dcbz_instr_q

  instance :ex4_dcbz_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_dcbz_instr_reg, :vd]
  port :gnd => [:ex4_dcbz_instr_reg, :gd]
  port :clk => [:ex4_dcbz_instr_reg, :clk]
  port :rst => [:ex4_dcbz_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_dcbz_instr_reg, :act]
  port :func_sl_force => [:ex4_dcbz_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_dcbz_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_dcbz_instr_reg, :d_mode]
  port :sg_0 => [:ex4_dcbz_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_dcbz_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_dcbz_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_dcbz_instr_reg, :mpw2_b]
  port :ex4_dcbz_instr_reg_scin => [:ex4_dcbz_instr_reg, :scin]
  port :ex4_dcbz_instr_d => [:ex4_dcbz_instr_reg, :din]
  port [:ex4_dcbz_instr_reg, :scout] => :ex4_dcbz_instr_reg_scout
  port [:ex4_dcbz_instr_reg, :dout] => :ex4_dcbz_instr_q

  instance :ex2_icbi_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_icbi_instr_reg, :vd]
  port :gnd => [:ex2_icbi_instr_reg, :gd]
  port :clk => [:ex2_icbi_instr_reg, :clk]
  port :rst => [:ex2_icbi_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_icbi_instr_reg, :act]
  port :func_sl_force => [:ex2_icbi_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_icbi_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_icbi_instr_reg, :d_mode]
  port :sg_0 => [:ex2_icbi_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_icbi_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_icbi_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_icbi_instr_reg, :mpw2_b]
  port :ex2_icbi_instr_reg_scin => [:ex2_icbi_instr_reg, :scin]
  port :ex2_icbi_instr_d => [:ex2_icbi_instr_reg, :din]
  port [:ex2_icbi_instr_reg, :scout] => :ex2_icbi_instr_reg_scout
  port [:ex2_icbi_instr_reg, :dout] => :ex2_icbi_instr_q

  instance :ex3_icbi_instr_reg, TriRegk23
  port :vdd => [:ex3_icbi_instr_reg, :vd]
  port :gnd => [:ex3_icbi_instr_reg, :gd]
  port :clk => [:ex3_icbi_instr_reg, :clk]
  port :rst => [:ex3_icbi_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_icbi_instr_reg, :act]
  port :func_nsl_force => [:ex3_icbi_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_icbi_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_icbi_instr_reg, :d_mode]
  port :sg_0 => [:ex3_icbi_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_icbi_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_icbi_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_icbi_instr_reg, :mpw2_b]
  port :ex3_icbi_instr_reg_scin => [:ex3_icbi_instr_reg, :scin]
  port :ex3_icbi_instr_d => [:ex3_icbi_instr_reg, :din]
  port [:ex3_icbi_instr_reg, :scout] => :ex3_icbi_instr_reg_scout
  port [:ex3_icbi_instr_reg, :dout] => :ex3_icbi_instr_q

  instance :ex4_icbi_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_icbi_instr_reg, :vd]
  port :gnd => [:ex4_icbi_instr_reg, :gd]
  port :clk => [:ex4_icbi_instr_reg, :clk]
  port :rst => [:ex4_icbi_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_icbi_instr_reg, :act]
  port :func_sl_force => [:ex4_icbi_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_icbi_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_icbi_instr_reg, :d_mode]
  port :sg_0 => [:ex4_icbi_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_icbi_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_icbi_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_icbi_instr_reg, :mpw2_b]
  port :ex4_icbi_instr_reg_scin => [:ex4_icbi_instr_reg, :scin]
  port :ex4_icbi_instr_d => [:ex4_icbi_instr_reg, :din]
  port [:ex4_icbi_instr_reg, :scout] => :ex4_icbi_instr_reg_scout
  port [:ex4_icbi_instr_reg, :dout] => :ex4_icbi_instr_q

  instance :ex2_mbar_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_mbar_instr_reg, :vd]
  port :gnd => [:ex2_mbar_instr_reg, :gd]
  port :clk => [:ex2_mbar_instr_reg, :clk]
  port :rst => [:ex2_mbar_instr_reg, :rst]
  port :tiup => [:ex2_mbar_instr_reg, :act]
  port :func_sl_force => [:ex2_mbar_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_mbar_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_mbar_instr_reg, :d_mode]
  port :sg_0 => [:ex2_mbar_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_mbar_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_mbar_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_mbar_instr_reg, :mpw2_b]
  port :ex2_mbar_instr_reg_scin => [:ex2_mbar_instr_reg, :scin]
  port :ex2_mbar_instr_d => [:ex2_mbar_instr_reg, :din]
  port [:ex2_mbar_instr_reg, :scout] => :ex2_mbar_instr_reg_scout
  port [:ex2_mbar_instr_reg, :dout] => :ex2_mbar_instr_q

  instance :ex3_mbar_instr_reg, TriRegk23
  port :vdd => [:ex3_mbar_instr_reg, :vd]
  port :gnd => [:ex3_mbar_instr_reg, :gd]
  port :clk => [:ex3_mbar_instr_reg, :clk]
  port :rst => [:ex3_mbar_instr_reg, :rst]
  port :tiup => [:ex3_mbar_instr_reg, :act]
  port :func_nsl_force => [:ex3_mbar_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_mbar_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_mbar_instr_reg, :d_mode]
  port :sg_0 => [:ex3_mbar_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_mbar_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_mbar_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_mbar_instr_reg, :mpw2_b]
  port :ex3_mbar_instr_reg_scin => [:ex3_mbar_instr_reg, :scin]
  port :ex3_mbar_instr_d => [:ex3_mbar_instr_reg, :din]
  port [:ex3_mbar_instr_reg, :scout] => :ex3_mbar_instr_reg_scout
  port [:ex3_mbar_instr_reg, :dout] => :ex3_mbar_instr_q

  instance :ex4_mbar_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_mbar_instr_reg, :vd]
  port :gnd => [:ex4_mbar_instr_reg, :gd]
  port :clk => [:ex4_mbar_instr_reg, :clk]
  port :rst => [:ex4_mbar_instr_reg, :rst]
  port :tiup => [:ex4_mbar_instr_reg, :act]
  port :func_sl_force => [:ex4_mbar_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_mbar_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_mbar_instr_reg, :d_mode]
  port :sg_0 => [:ex4_mbar_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_mbar_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_mbar_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_mbar_instr_reg, :mpw2_b]
  port :ex4_mbar_instr_reg_scin => [:ex4_mbar_instr_reg, :scin]
  port :ex4_mbar_instr_d => [:ex4_mbar_instr_reg, :din]
  port [:ex4_mbar_instr_reg, :scout] => :ex4_mbar_instr_reg_scout
  port [:ex4_mbar_instr_reg, :dout] => :ex4_mbar_instr_q

  instance :ex2_makeitso_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_makeitso_instr_reg, :vd]
  port :gnd => [:ex2_makeitso_instr_reg, :gd]
  port :clk => [:ex2_makeitso_instr_reg, :clk]
  port :rst => [:ex2_makeitso_instr_reg, :rst]
  port :tiup => [:ex2_makeitso_instr_reg, :act]
  port :func_sl_force => [:ex2_makeitso_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_makeitso_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_makeitso_instr_reg, :d_mode]
  port :sg_0 => [:ex2_makeitso_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_makeitso_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_makeitso_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_makeitso_instr_reg, :mpw2_b]
  port :ex2_makeitso_instr_reg_scin => [:ex2_makeitso_instr_reg, :scin]
  port :ex2_makeitso_instr_d => [:ex2_makeitso_instr_reg, :din]
  port [:ex2_makeitso_instr_reg, :scout] => :ex2_makeitso_instr_reg_scout
  port [:ex2_makeitso_instr_reg, :dout] => :ex2_makeitso_instr_q

  instance :ex3_makeitso_instr_reg, TriRegk23
  port :vdd => [:ex3_makeitso_instr_reg, :vd]
  port :gnd => [:ex3_makeitso_instr_reg, :gd]
  port :clk => [:ex3_makeitso_instr_reg, :clk]
  port :rst => [:ex3_makeitso_instr_reg, :rst]
  port :tiup => [:ex3_makeitso_instr_reg, :act]
  port :func_nsl_force => [:ex3_makeitso_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_makeitso_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_makeitso_instr_reg, :d_mode]
  port :sg_0 => [:ex3_makeitso_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_makeitso_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_makeitso_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_makeitso_instr_reg, :mpw2_b]
  port :ex3_makeitso_instr_reg_scin => [:ex3_makeitso_instr_reg, :scin]
  port :ex3_makeitso_instr_d => [:ex3_makeitso_instr_reg, :din]
  port [:ex3_makeitso_instr_reg, :scout] => :ex3_makeitso_instr_reg_scout
  port [:ex3_makeitso_instr_reg, :dout] => :ex3_makeitso_instr_q

  instance :ex4_makeitso_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_makeitso_instr_reg, :vd]
  port :gnd => [:ex4_makeitso_instr_reg, :gd]
  port :clk => [:ex4_makeitso_instr_reg, :clk]
  port :rst => [:ex4_makeitso_instr_reg, :rst]
  port :tiup => [:ex4_makeitso_instr_reg, :act]
  port :func_sl_force => [:ex4_makeitso_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_makeitso_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_makeitso_instr_reg, :d_mode]
  port :sg_0 => [:ex4_makeitso_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_makeitso_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_makeitso_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_makeitso_instr_reg, :mpw2_b]
  port :ex4_makeitso_instr_reg_scin => [:ex4_makeitso_instr_reg, :scin]
  port :ex4_makeitso_instr_d => [:ex4_makeitso_instr_reg, :din]
  port [:ex4_makeitso_instr_reg, :scout] => :ex4_makeitso_instr_reg_scout
  port [:ex4_makeitso_instr_reg, :dout] => :ex4_makeitso_instr_q

  instance :ex2_dci_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_dci_instr_reg, :vd]
  port :gnd => [:ex2_dci_instr_reg, :gd]
  port :clk => [:ex2_dci_instr_reg, :clk]
  port :rst => [:ex2_dci_instr_reg, :rst]
  port :tiup => [:ex2_dci_instr_reg, :act]
  port :func_sl_force => [:ex2_dci_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_dci_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_dci_instr_reg, :d_mode]
  port :sg_0 => [:ex2_dci_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_dci_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_dci_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_dci_instr_reg, :mpw2_b]
  port :ex2_dci_instr_reg_scin => [:ex2_dci_instr_reg, :scin]
  port :ex2_dci_instr_d => [:ex2_dci_instr_reg, :din]
  port [:ex2_dci_instr_reg, :scout] => :ex2_dci_instr_reg_scout
  port [:ex2_dci_instr_reg, :dout] => :ex2_dci_instr_q

  instance :ex3_dci_instr_reg, TriRegk23
  port :vdd => [:ex3_dci_instr_reg, :vd]
  port :gnd => [:ex3_dci_instr_reg, :gd]
  port :clk => [:ex3_dci_instr_reg, :clk]
  port :rst => [:ex3_dci_instr_reg, :rst]
  port :tiup => [:ex3_dci_instr_reg, :act]
  port :func_nsl_force => [:ex3_dci_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_dci_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_dci_instr_reg, :d_mode]
  port :sg_0 => [:ex3_dci_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_dci_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_dci_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_dci_instr_reg, :mpw2_b]
  port :ex3_dci_instr_reg_scin => [:ex3_dci_instr_reg, :scin]
  port :ex3_dci_instr_d => [:ex3_dci_instr_reg, :din]
  port [:ex3_dci_instr_reg, :scout] => :ex3_dci_instr_reg_scout
  port [:ex3_dci_instr_reg, :dout] => :ex3_dci_instr_q

  instance :ex4_dci_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_dci_instr_reg, :vd]
  port :gnd => [:ex4_dci_instr_reg, :gd]
  port :clk => [:ex4_dci_instr_reg, :clk]
  port :rst => [:ex4_dci_instr_reg, :rst]
  port :tiup => [:ex4_dci_instr_reg, :act]
  port :func_sl_force => [:ex4_dci_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_dci_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_dci_instr_reg, :d_mode]
  port :sg_0 => [:ex4_dci_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_dci_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_dci_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_dci_instr_reg, :mpw2_b]
  port :ex4_dci_instr_reg_scin => [:ex4_dci_instr_reg, :scin]
  port :ex4_dci_instr_d => [:ex4_dci_instr_reg, :din]
  port [:ex4_dci_instr_reg, :scout] => :ex4_dci_instr_reg_scout
  port [:ex4_dci_instr_reg, :dout] => :ex4_dci_instr_q

  instance :ex2_ici_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_ici_instr_reg, :vd]
  port :gnd => [:ex2_ici_instr_reg, :gd]
  port :clk => [:ex2_ici_instr_reg, :clk]
  port :rst => [:ex2_ici_instr_reg, :rst]
  port :tiup => [:ex2_ici_instr_reg, :act]
  port :func_sl_force => [:ex2_ici_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_ici_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_ici_instr_reg, :d_mode]
  port :sg_0 => [:ex2_ici_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_ici_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ici_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ici_instr_reg, :mpw2_b]
  port :ex2_ici_instr_reg_scin => [:ex2_ici_instr_reg, :scin]
  port :ex2_ici_instr_d => [:ex2_ici_instr_reg, :din]
  port [:ex2_ici_instr_reg, :scout] => :ex2_ici_instr_reg_scout
  port [:ex2_ici_instr_reg, :dout] => :ex2_ici_instr_q

  instance :ex3_ici_instr_reg, TriRegk23
  port :vdd => [:ex3_ici_instr_reg, :vd]
  port :gnd => [:ex3_ici_instr_reg, :gd]
  port :clk => [:ex3_ici_instr_reg, :clk]
  port :rst => [:ex3_ici_instr_reg, :rst]
  port :tiup => [:ex3_ici_instr_reg, :act]
  port :func_nsl_force => [:ex3_ici_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_ici_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_ici_instr_reg, :d_mode]
  port :sg_0 => [:ex3_ici_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_ici_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_ici_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_ici_instr_reg, :mpw2_b]
  port :ex3_ici_instr_reg_scin => [:ex3_ici_instr_reg, :scin]
  port :ex3_ici_instr_d => [:ex3_ici_instr_reg, :din]
  port [:ex3_ici_instr_reg, :scout] => :ex3_ici_instr_reg_scout
  port [:ex3_ici_instr_reg, :dout] => :ex3_ici_instr_q

  instance :ex4_ici_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_ici_instr_reg, :vd]
  port :gnd => [:ex4_ici_instr_reg, :gd]
  port :clk => [:ex4_ici_instr_reg, :clk]
  port :rst => [:ex4_ici_instr_reg, :rst]
  port :tiup => [:ex4_ici_instr_reg, :act]
  port :func_sl_force => [:ex4_ici_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_ici_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_ici_instr_reg, :d_mode]
  port :sg_0 => [:ex4_ici_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_ici_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_ici_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_ici_instr_reg, :mpw2_b]
  port :ex4_ici_instr_reg_scin => [:ex4_ici_instr_reg, :scin]
  port :ex4_ici_instr_d => [:ex4_ici_instr_reg, :din]
  port [:ex4_ici_instr_reg, :scout] => :ex4_ici_instr_reg_scout
  port [:ex4_ici_instr_reg, :dout] => :ex4_ici_instr_q

  instance :ex2_algebraic_reg, TriRlmlatchP
  port :vdd => [:ex2_algebraic_reg, :vd]
  port :gnd => [:ex2_algebraic_reg, :gd]
  port :clk => [:ex2_algebraic_reg, :clk]
  port :rst => [:ex2_algebraic_reg, :rst]
  port :ex1_instr_act => [:ex2_algebraic_reg, :act]
  port :func_sl_force => [:ex2_algebraic_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_algebraic_reg, :thold_b]
  port :d_mode_dc => [:ex2_algebraic_reg, :d_mode]
  port :sg_0 => [:ex2_algebraic_reg, :sg]
  port :delay_lclkr_dc => [:ex2_algebraic_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_algebraic_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_algebraic_reg, :mpw2_b]
  port :ex2_algebraic_reg_scin => [:ex2_algebraic_reg, :scin]
  port :ex2_algebraic_d => [:ex2_algebraic_reg, :din]
  port [:ex2_algebraic_reg, :scout] => :ex2_algebraic_reg_scout
  port [:ex2_algebraic_reg, :dout] => :ex2_algebraic_q

  instance :ex3_algebraic_reg, TriRegk23
  port :vdd => [:ex3_algebraic_reg, :vd]
  port :gnd => [:ex3_algebraic_reg, :gd]
  port :clk => [:ex3_algebraic_reg, :clk]
  port :rst => [:ex3_algebraic_reg, :rst]
  port :ex2_stg_act_q => [:ex3_algebraic_reg, :act]
  port :func_nsl_force => [:ex3_algebraic_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_algebraic_reg, :thold_b]
  port :d_mode_dc => [:ex3_algebraic_reg, :d_mode]
  port :sg_0 => [:ex3_algebraic_reg, :sg]
  port :delay_lclkr_dc => [:ex3_algebraic_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_algebraic_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_algebraic_reg, :mpw2_b]
  port :ex3_algebraic_reg_scin => [:ex3_algebraic_reg, :scin]
  port :ex3_algebraic_d => [:ex3_algebraic_reg, :din]
  port [:ex3_algebraic_reg, :scout] => :ex3_algebraic_reg_scout
  port [:ex3_algebraic_reg, :dout] => :ex3_algebraic_q

  instance :ex2_strg_index_reg, TriRlmlatchP
  port :vdd => [:ex2_strg_index_reg, :vd]
  port :gnd => [:ex2_strg_index_reg, :gd]
  port :clk => [:ex2_strg_index_reg, :clk]
  port :rst => [:ex2_strg_index_reg, :rst]
  port :ex1_instr_act => [:ex2_strg_index_reg, :act]
  port :func_sl_force => [:ex2_strg_index_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_strg_index_reg, :thold_b]
  port :d_mode_dc => [:ex2_strg_index_reg, :d_mode]
  port :sg_0 => [:ex2_strg_index_reg, :sg]
  port :delay_lclkr_dc => [:ex2_strg_index_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_strg_index_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_strg_index_reg, :mpw2_b]
  port :ex2_strg_index_reg_scin => [:ex2_strg_index_reg, :scin]
  port :ex2_strg_index_d => [:ex2_strg_index_reg, :din]
  port [:ex2_strg_index_reg, :scout] => :ex2_strg_index_reg_scout
  port [:ex2_strg_index_reg, :dout] => :ex2_strg_index_q

  instance :ex3_strg_index_reg, TriRegk23
  port :vdd => [:ex3_strg_index_reg, :vd]
  port :gnd => [:ex3_strg_index_reg, :gd]
  port :clk => [:ex3_strg_index_reg, :clk]
  port :rst => [:ex3_strg_index_reg, :rst]
  port :ex2_stg_act_q => [:ex3_strg_index_reg, :act]
  port :func_nsl_force => [:ex3_strg_index_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_strg_index_reg, :thold_b]
  port :d_mode_dc => [:ex3_strg_index_reg, :d_mode]
  port :sg_0 => [:ex3_strg_index_reg, :sg]
  port :delay_lclkr_dc => [:ex3_strg_index_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_strg_index_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_strg_index_reg, :mpw2_b]
  port :ex3_strg_index_reg_scin => [:ex3_strg_index_reg, :scin]
  port :ex3_strg_index_d => [:ex3_strg_index_reg, :din]
  port [:ex3_strg_index_reg, :scout] => :ex3_strg_index_reg_scout
  port [:ex3_strg_index_reg, :dout] => :ex3_strg_index_q

  instance :ex4_strg_index_reg, TriRlmlatchP
  port :vdd => [:ex4_strg_index_reg, :vd]
  port :gnd => [:ex4_strg_index_reg, :gd]
  port :clk => [:ex4_strg_index_reg, :clk]
  port :rst => [:ex4_strg_index_reg, :rst]
  port :ex3_stg_act_q => [:ex4_strg_index_reg, :act]
  port :func_sl_force => [:ex4_strg_index_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_strg_index_reg, :thold_b]
  port :d_mode_dc => [:ex4_strg_index_reg, :d_mode]
  port :sg_0 => [:ex4_strg_index_reg, :sg]
  port :delay_lclkr_dc => [:ex4_strg_index_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_strg_index_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_strg_index_reg, :mpw2_b]
  port :ex4_strg_index_reg_scin => [:ex4_strg_index_reg, :scin]
  port :ex4_strg_index_d => [:ex4_strg_index_reg, :din]
  port [:ex4_strg_index_reg, :scout] => :ex4_strg_index_reg_scout
  port [:ex4_strg_index_reg, :dout] => :ex4_strg_index_q

  instance :ex2_resv_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_resv_instr_reg, :vd]
  port :gnd => [:ex2_resv_instr_reg, :gd]
  port :clk => [:ex2_resv_instr_reg, :clk]
  port :rst => [:ex2_resv_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_resv_instr_reg, :act]
  port :func_sl_force => [:ex2_resv_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_resv_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_resv_instr_reg, :d_mode]
  port :sg_0 => [:ex2_resv_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_resv_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_resv_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_resv_instr_reg, :mpw2_b]
  port :ex2_resv_instr_reg_scin => [:ex2_resv_instr_reg, :scin]
  port :ex2_resv_instr_d => [:ex2_resv_instr_reg, :din]
  port [:ex2_resv_instr_reg, :scout] => :ex2_resv_instr_reg_scout
  port [:ex2_resv_instr_reg, :dout] => :ex2_resv_instr_q

  instance :ex3_resv_instr_reg, TriRegk23
  port :vdd => [:ex3_resv_instr_reg, :vd]
  port :gnd => [:ex3_resv_instr_reg, :gd]
  port :clk => [:ex3_resv_instr_reg, :clk]
  port :rst => [:ex3_resv_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_resv_instr_reg, :act]
  port :func_nsl_force => [:ex3_resv_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_resv_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_resv_instr_reg, :d_mode]
  port :sg_0 => [:ex3_resv_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_resv_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_resv_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_resv_instr_reg, :mpw2_b]
  port :ex3_resv_instr_reg_scin => [:ex3_resv_instr_reg, :scin]
  port :ex3_resv_instr_d => [:ex3_resv_instr_reg, :din]
  port [:ex3_resv_instr_reg, :scout] => :ex3_resv_instr_reg_scout
  port [:ex3_resv_instr_reg, :dout] => :ex3_resv_instr_q

  instance :ex4_resv_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_resv_instr_reg, :vd]
  port :gnd => [:ex4_resv_instr_reg, :gd]
  port :clk => [:ex4_resv_instr_reg, :clk]
  port :rst => [:ex4_resv_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_resv_instr_reg, :act]
  port :func_sl_force => [:ex4_resv_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_resv_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_resv_instr_reg, :d_mode]
  port :sg_0 => [:ex4_resv_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_resv_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_resv_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_resv_instr_reg, :mpw2_b]
  port :ex4_resv_instr_reg_scin => [:ex4_resv_instr_reg, :scin]
  port :ex4_resv_instr_d => [:ex4_resv_instr_reg, :din]
  port [:ex4_resv_instr_reg, :scout] => :ex4_resv_instr_reg_scout
  port [:ex4_resv_instr_reg, :dout] => :ex4_resv_instr_q

  instance :ex2_mutex_hint_reg, TriRlmlatchP
  port :vdd => [:ex2_mutex_hint_reg, :vd]
  port :gnd => [:ex2_mutex_hint_reg, :gd]
  port :clk => [:ex2_mutex_hint_reg, :clk]
  port :rst => [:ex2_mutex_hint_reg, :rst]
  port :ex1_instr_act => [:ex2_mutex_hint_reg, :act]
  port :func_sl_force => [:ex2_mutex_hint_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_mutex_hint_reg, :thold_b]
  port :d_mode_dc => [:ex2_mutex_hint_reg, :d_mode]
  port :sg_0 => [:ex2_mutex_hint_reg, :sg]
  port :delay_lclkr_dc => [:ex2_mutex_hint_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_mutex_hint_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_mutex_hint_reg, :mpw2_b]
  port :ex2_mutex_hint_reg_scin => [:ex2_mutex_hint_reg, :scin]
  port :ex2_mutex_hint_d => [:ex2_mutex_hint_reg, :din]
  port [:ex2_mutex_hint_reg, :scout] => :ex2_mutex_hint_reg_scout
  port [:ex2_mutex_hint_reg, :dout] => :ex2_mutex_hint_q

  instance :ex3_mutex_hint_reg, TriRegk23
  port :vdd => [:ex3_mutex_hint_reg, :vd]
  port :gnd => [:ex3_mutex_hint_reg, :gd]
  port :clk => [:ex3_mutex_hint_reg, :clk]
  port :rst => [:ex3_mutex_hint_reg, :rst]
  port :ex2_stg_act_q => [:ex3_mutex_hint_reg, :act]
  port :func_nsl_force => [:ex3_mutex_hint_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_mutex_hint_reg, :thold_b]
  port :d_mode_dc => [:ex3_mutex_hint_reg, :d_mode]
  port :sg_0 => [:ex3_mutex_hint_reg, :sg]
  port :delay_lclkr_dc => [:ex3_mutex_hint_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_mutex_hint_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_mutex_hint_reg, :mpw2_b]
  port :ex3_mutex_hint_reg_scin => [:ex3_mutex_hint_reg, :scin]
  port :ex3_mutex_hint_d => [:ex3_mutex_hint_reg, :din]
  port [:ex3_mutex_hint_reg, :scout] => :ex3_mutex_hint_reg_scout
  port [:ex3_mutex_hint_reg, :dout] => :ex3_mutex_hint_q

  instance :ex4_mutex_hint_reg, TriRlmlatchP
  port :vdd => [:ex4_mutex_hint_reg, :vd]
  port :gnd => [:ex4_mutex_hint_reg, :gd]
  port :clk => [:ex4_mutex_hint_reg, :clk]
  port :rst => [:ex4_mutex_hint_reg, :rst]
  port :ex3_stg_act_q => [:ex4_mutex_hint_reg, :act]
  port :func_sl_force => [:ex4_mutex_hint_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_mutex_hint_reg, :thold_b]
  port :d_mode_dc => [:ex4_mutex_hint_reg, :d_mode]
  port :sg_0 => [:ex4_mutex_hint_reg, :sg]
  port :delay_lclkr_dc => [:ex4_mutex_hint_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_mutex_hint_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_mutex_hint_reg, :mpw2_b]
  port :ex4_mutex_hint_reg_scin => [:ex4_mutex_hint_reg, :scin]
  port :ex4_mutex_hint_d => [:ex4_mutex_hint_reg, :din]
  port [:ex4_mutex_hint_reg, :scout] => :ex4_mutex_hint_reg_scout
  port [:ex4_mutex_hint_reg, :dout] => :ex4_mutex_hint_q

  instance :ex2_load_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_load_instr_reg, :vd]
  port :gnd => [:ex2_load_instr_reg, :gd]
  port :clk => [:ex2_load_instr_reg, :clk]
  port :rst => [:ex2_load_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_load_instr_reg, :act]
  port :func_sl_force => [:ex2_load_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_load_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_load_instr_reg, :d_mode]
  port :sg_0 => [:ex2_load_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_load_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_load_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_load_instr_reg, :mpw2_b]
  port :ex2_load_instr_reg_scin => [:ex2_load_instr_reg, :scin]
  port :ex2_load_instr_d => [:ex2_load_instr_reg, :din]
  port [:ex2_load_instr_reg, :scout] => :ex2_load_instr_reg_scout
  port [:ex2_load_instr_reg, :dout] => :ex2_load_instr_q

  instance :ex3_load_instr_reg, TriRegk23
  port :vdd => [:ex3_load_instr_reg, :vd]
  port :gnd => [:ex3_load_instr_reg, :gd]
  port :clk => [:ex3_load_instr_reg, :clk]
  port :rst => [:ex3_load_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_load_instr_reg, :act]
  port :func_nsl_force => [:ex3_load_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_load_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_load_instr_reg, :d_mode]
  port :sg_0 => [:ex3_load_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_load_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_load_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_load_instr_reg, :mpw2_b]
  port :ex3_load_instr_reg_scin => [:ex3_load_instr_reg, :scin]
  port :ex3_load_instr_d => [:ex3_load_instr_reg, :din]
  port [:ex3_load_instr_reg, :scout] => :ex3_load_instr_reg_scout
  port [:ex3_load_instr_reg, :dout] => :ex3_load_instr_q

  instance :ex4_load_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_load_instr_reg, :vd]
  port :gnd => [:ex4_load_instr_reg, :gd]
  port :clk => [:ex4_load_instr_reg, :clk]
  port :rst => [:ex4_load_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_load_instr_reg, :act]
  port :func_sl_force => [:ex4_load_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_load_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_load_instr_reg, :d_mode]
  port :sg_0 => [:ex4_load_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_load_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_load_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_load_instr_reg, :mpw2_b]
  port :ex4_load_instr_reg_scin => [:ex4_load_instr_reg, :scin]
  port :ex4_load_instr_d => [:ex4_load_instr_reg, :din]
  port [:ex4_load_instr_reg, :scout] => :ex4_load_instr_reg_scout
  port [:ex4_load_instr_reg, :dout] => :ex4_load_instr_q

  instance :ex2_store_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_store_instr_reg, :vd]
  port :gnd => [:ex2_store_instr_reg, :gd]
  port :clk => [:ex2_store_instr_reg, :clk]
  port :rst => [:ex2_store_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_store_instr_reg, :act]
  port :func_sl_force => [:ex2_store_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_store_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_store_instr_reg, :d_mode]
  port :sg_0 => [:ex2_store_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_store_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_store_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_store_instr_reg, :mpw2_b]
  port :ex2_store_instr_reg_scin => [:ex2_store_instr_reg, :scin]
  port :ex2_store_instr_d => [:ex2_store_instr_reg, :din]
  port [:ex2_store_instr_reg, :scout] => :ex2_store_instr_reg_scout
  port [:ex2_store_instr_reg, :dout] => :ex2_store_instr_q

  instance :ex3_store_instr_reg, TriRegk23
  port :vdd => [:ex3_store_instr_reg, :vd]
  port :gnd => [:ex3_store_instr_reg, :gd]
  port :clk => [:ex3_store_instr_reg, :clk]
  port :rst => [:ex3_store_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_store_instr_reg, :act]
  port :func_nsl_force => [:ex3_store_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_store_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_store_instr_reg, :d_mode]
  port :sg_0 => [:ex3_store_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_store_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_store_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_store_instr_reg, :mpw2_b]
  port :ex3_store_instr_reg_scin => [:ex3_store_instr_reg, :scin]
  port :ex3_store_instr_d => [:ex3_store_instr_reg, :din]
  port [:ex3_store_instr_reg, :scout] => :ex3_store_instr_reg_scout
  port [:ex3_store_instr_reg, :dout] => :ex3_store_instr_q

  instance :ex4_store_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_store_instr_reg, :vd]
  port :gnd => [:ex4_store_instr_reg, :gd]
  port :clk => [:ex4_store_instr_reg, :clk]
  port :rst => [:ex4_store_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_store_instr_reg, :act]
  port :func_sl_force => [:ex4_store_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_store_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_store_instr_reg, :d_mode]
  port :sg_0 => [:ex4_store_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_store_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_store_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_store_instr_reg, :mpw2_b]
  port :ex4_store_instr_reg_scin => [:ex4_store_instr_reg, :scin]
  port :ex4_store_instr_d => [:ex4_store_instr_reg, :din]
  port [:ex4_store_instr_reg, :scout] => :ex4_store_instr_reg_scout
  port [:ex4_store_instr_reg, :dout] => :ex4_store_instr_q

  instance :ex4_le_mode_reg, TriRlmlatchP
  port :vdd => [:ex4_le_mode_reg, :vd]
  port :gnd => [:ex4_le_mode_reg, :gd]
  port :clk => [:ex4_le_mode_reg, :clk]
  port :rst => [:ex4_le_mode_reg, :rst]
  port :ex3_stg_act_q => [:ex4_le_mode_reg, :act]
  port :func_sl_force => [:ex4_le_mode_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_le_mode_reg, :thold_b]
  port :d_mode_dc => [:ex4_le_mode_reg, :d_mode]
  port :sg_0 => [:ex4_le_mode_reg, :sg]
  port :delay_lclkr_dc => [:ex4_le_mode_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_le_mode_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_le_mode_reg, :mpw2_b]
  port :ex4_le_mode_reg_scin => [:ex4_le_mode_reg, :scin]
  port :ex4_le_mode_d => [:ex4_le_mode_reg, :din]
  port [:ex4_le_mode_reg, :scout] => :ex4_le_mode_reg_scout
  port [:ex4_le_mode_reg, :dout] => :ex4_le_mode_q

  instance :ex5_wimge_i_bits_reg, TriRegk23
  port :vdd => [:ex5_wimge_i_bits_reg, :vd]
  port :gnd => [:ex5_wimge_i_bits_reg, :gd]
  port :clk => [:ex5_wimge_i_bits_reg, :clk]
  port :rst => [:ex5_wimge_i_bits_reg, :rst]
  port :ex4_stg_act_q => [:ex5_wimge_i_bits_reg, :act]
  port :func_nsl_force => [:ex5_wimge_i_bits_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_wimge_i_bits_reg, :thold_b]
  port :d_mode_dc => [:ex5_wimge_i_bits_reg, :d_mode]
  port :sg_0 => [:ex5_wimge_i_bits_reg, :sg]
  port :delay_lclkr_dc => [:ex5_wimge_i_bits_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_wimge_i_bits_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_wimge_i_bits_reg, :mpw2_b]
  port :ex5_wimge_i_bits_reg_scin => [:ex5_wimge_i_bits_reg, :scin]
  port :ex5_wimge_i_bits_d => [:ex5_wimge_i_bits_reg, :din]
  port [:ex5_wimge_i_bits_reg, :scout] => :ex5_wimge_i_bits_reg_scout
  port [:ex5_wimge_i_bits_reg, :dout] => :ex5_wimge_i_bits_q

  instance :ex2_axu_op_val_reg, TriRlmlatchP
  port :vdd => [:ex2_axu_op_val_reg, :vd]
  port :gnd => [:ex2_axu_op_val_reg, :gd]
  port :clk => [:ex2_axu_op_val_reg, :clk]
  port :rst => [:ex2_axu_op_val_reg, :rst]
  port :ex1_instr_act => [:ex2_axu_op_val_reg, :act]
  port :func_sl_force => [:ex2_axu_op_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_axu_op_val_reg, :thold_b]
  port :d_mode_dc => [:ex2_axu_op_val_reg, :d_mode]
  port :sg_0 => [:ex2_axu_op_val_reg, :sg]
  port :delay_lclkr_dc => [:ex2_axu_op_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_axu_op_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_axu_op_val_reg, :mpw2_b]
  port :ex2_axu_op_val_reg_scin => [:ex2_axu_op_val_reg, :scin]
  port :ex2_axu_op_val_d => [:ex2_axu_op_val_reg, :din]
  port [:ex2_axu_op_val_reg, :scout] => :ex2_axu_op_val_reg_scout
  port [:ex2_axu_op_val_reg, :dout] => :ex2_axu_op_val_q

  instance :ex3_axu_op_val_reg, TriRegk23
  port :vdd => [:ex3_axu_op_val_reg, :vd]
  port :gnd => [:ex3_axu_op_val_reg, :gd]
  port :clk => [:ex3_axu_op_val_reg, :clk]
  port :rst => [:ex3_axu_op_val_reg, :rst]
  port :ex2_stg_act_q => [:ex3_axu_op_val_reg, :act]
  port :func_nsl_force => [:ex3_axu_op_val_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_axu_op_val_reg, :thold_b]
  port :d_mode_dc => [:ex3_axu_op_val_reg, :d_mode]
  port :sg_0 => [:ex3_axu_op_val_reg, :sg]
  port :delay_lclkr_dc => [:ex3_axu_op_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_axu_op_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_axu_op_val_reg, :mpw2_b]
  port :ex3_axu_op_val_reg_scin => [:ex3_axu_op_val_reg, :scin]
  port :ex3_axu_op_val_d => [:ex3_axu_op_val_reg, :din]
  port [:ex3_axu_op_val_reg, :scout] => :ex3_axu_op_val_reg_scout
  port [:ex3_axu_op_val_reg, :dout] => :ex3_axu_op_val_q

  instance :ex4_axu_op_val_reg, TriRlmlatchP
  port :vdd => [:ex4_axu_op_val_reg, :vd]
  port :gnd => [:ex4_axu_op_val_reg, :gd]
  port :clk => [:ex4_axu_op_val_reg, :clk]
  port :rst => [:ex4_axu_op_val_reg, :rst]
  port :ex3_stg_act_q => [:ex4_axu_op_val_reg, :act]
  port :func_sl_force => [:ex4_axu_op_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_axu_op_val_reg, :thold_b]
  port :d_mode_dc => [:ex4_axu_op_val_reg, :d_mode]
  port :sg_0 => [:ex4_axu_op_val_reg, :sg]
  port :delay_lclkr_dc => [:ex4_axu_op_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_axu_op_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_axu_op_val_reg, :mpw2_b]
  port :ex4_axu_op_val_reg_scin => [:ex4_axu_op_val_reg, :scin]
  port :ex4_axu_op_val_d => [:ex4_axu_op_val_reg, :din]
  port [:ex4_axu_op_val_reg, :scout] => :ex4_axu_op_val_reg_scout
  port [:ex4_axu_op_val_reg, :dout] => :ex4_axu_op_val_q

  instance :ex5_axu_op_val_reg, TriRegk23
  port :vdd => [:ex5_axu_op_val_reg, :vd]
  port :gnd => [:ex5_axu_op_val_reg, :gd]
  port :clk => [:ex5_axu_op_val_reg, :clk]
  port :rst => [:ex5_axu_op_val_reg, :rst]
  port :ex4_stg_act_q => [:ex5_axu_op_val_reg, :act]
  port :func_nsl_force => [:ex5_axu_op_val_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_axu_op_val_reg, :thold_b]
  port :d_mode_dc => [:ex5_axu_op_val_reg, :d_mode]
  port :sg_0 => [:ex5_axu_op_val_reg, :sg]
  port :delay_lclkr_dc => [:ex5_axu_op_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_axu_op_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_axu_op_val_reg, :mpw2_b]
  port :ex5_axu_op_val_reg_scin => [:ex5_axu_op_val_reg, :scin]
  port :ex5_axu_op_val_d => [:ex5_axu_op_val_reg, :din]
  port [:ex5_axu_op_val_reg, :scout] => :ex5_axu_op_val_reg_scout
  port [:ex5_axu_op_val_reg, :dout] => :ex5_axu_op_val_q

  instance :ex2_upd_form_reg, TriRlmlatchP
  port :vdd => [:ex2_upd_form_reg, :vd]
  port :gnd => [:ex2_upd_form_reg, :gd]
  port :clk => [:ex2_upd_form_reg, :clk]
  port :rst => [:ex2_upd_form_reg, :rst]
  port :ex1_instr_act => [:ex2_upd_form_reg, :act]
  port :func_sl_force => [:ex2_upd_form_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_upd_form_reg, :thold_b]
  port :d_mode_dc => [:ex2_upd_form_reg, :d_mode]
  port :sg_0 => [:ex2_upd_form_reg, :sg]
  port :delay_lclkr_dc => [:ex2_upd_form_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_upd_form_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_upd_form_reg, :mpw2_b]
  port :ex2_upd_form_reg_scin => [:ex2_upd_form_reg, :scin]
  port :ex2_upd_form_d => [:ex2_upd_form_reg, :din]
  port [:ex2_upd_form_reg, :scout] => :ex2_upd_form_reg_scout
  port [:ex2_upd_form_reg, :dout] => :ex2_upd_form_q

  instance :ex3_upd_form_reg, TriRegk23
  port :vdd => [:ex3_upd_form_reg, :vd]
  port :gnd => [:ex3_upd_form_reg, :gd]
  port :clk => [:ex3_upd_form_reg, :clk]
  port :rst => [:ex3_upd_form_reg, :rst]
  port :ex2_stg_act_q => [:ex3_upd_form_reg, :act]
  port :func_nsl_force => [:ex3_upd_form_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_upd_form_reg, :thold_b]
  port :d_mode_dc => [:ex3_upd_form_reg, :d_mode]
  port :sg_0 => [:ex3_upd_form_reg, :sg]
  port :delay_lclkr_dc => [:ex3_upd_form_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_upd_form_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_upd_form_reg, :mpw2_b]
  port :ex3_upd_form_reg_scin => [:ex3_upd_form_reg, :scin]
  port :ex3_upd_form_d => [:ex3_upd_form_reg, :din]
  port [:ex3_upd_form_reg, :scout] => :ex3_upd_form_reg_scout
  port [:ex3_upd_form_reg, :dout] => :ex3_upd_form_q

  instance :ex2_axu_instr_type_reg, TriRlmregP22
  port :vdd => [:ex2_axu_instr_type_reg, :vd]
  port :gnd => [:ex2_axu_instr_type_reg, :gd]
  port :clk => [:ex2_axu_instr_type_reg, :clk]
  port :rst => [:ex2_axu_instr_type_reg, :rst]
  port :ex1_instr_act => [:ex2_axu_instr_type_reg, :act]
  port :func_sl_force => [:ex2_axu_instr_type_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_axu_instr_type_reg, :thold_b]
  port :d_mode_dc => [:ex2_axu_instr_type_reg, :d_mode]
  port :sg_0 => [:ex2_axu_instr_type_reg, :sg]
  port :delay_lclkr_dc => [:ex2_axu_instr_type_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_axu_instr_type_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_axu_instr_type_reg, :mpw2_b]
  port :ex2_axu_instr_type_reg_scin => [:ex2_axu_instr_type_reg, :scin]
  port :ex2_axu_instr_type_d => [:ex2_axu_instr_type_reg, :din]
  port [:ex2_axu_instr_type_reg, :scout] => :ex2_axu_instr_type_reg_scout
  port [:ex2_axu_instr_type_reg, :dout] => :ex2_axu_instr_type_q

  instance :ex3_axu_instr_type_reg, TriRegk217
  port :vdd => [:ex3_axu_instr_type_reg, :vd]
  port :gnd => [:ex3_axu_instr_type_reg, :gd]
  port :clk => [:ex3_axu_instr_type_reg, :clk]
  port :rst => [:ex3_axu_instr_type_reg, :rst]
  port :ex2_stg_act_q => [:ex3_axu_instr_type_reg, :act]
  port :func_nsl_force => [:ex3_axu_instr_type_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_axu_instr_type_reg, :thold_b]
  port :d_mode_dc => [:ex3_axu_instr_type_reg, :d_mode]
  port :sg_0 => [:ex3_axu_instr_type_reg, :sg]
  port :delay_lclkr_dc => [:ex3_axu_instr_type_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_axu_instr_type_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_axu_instr_type_reg, :mpw2_b]
  port :ex3_axu_instr_type_reg_scin => [:ex3_axu_instr_type_reg, :scin]
  port :ex3_axu_instr_type_d => [:ex3_axu_instr_type_reg, :din]
  port [:ex3_axu_instr_type_reg, :scout] => :ex3_axu_instr_type_reg_scout
  port [:ex3_axu_instr_type_reg, :dout] => :ex3_axu_instr_type_q

  instance :ex5_load_hit_reg, TriRegk23
  port :vdd => [:ex5_load_hit_reg, :vd]
  port :gnd => [:ex5_load_hit_reg, :gd]
  port :clk => [:ex5_load_hit_reg, :clk]
  port :rst => [:ex5_load_hit_reg, :rst]
  port :ex4_stg_act_q => [:ex5_load_hit_reg, :act]
  port :func_nsl_force => [:ex5_load_hit_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_load_hit_reg, :thold_b]
  port :d_mode_dc => [:ex5_load_hit_reg, :d_mode]
  port :sg_0 => [:ex5_load_hit_reg, :sg]
  port :delay_lclkr_dc => [:ex5_load_hit_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_load_hit_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_load_hit_reg, :mpw2_b]
  port :ex5_load_hit_reg_scin => [:ex5_load_hit_reg, :scin]
  port :ex5_load_hit_d => [:ex5_load_hit_reg, :din]
  port [:ex5_load_hit_reg, :scout] => :ex5_load_hit_reg_scout
  port [:ex5_load_hit_reg, :dout] => :ex5_load_hit_q

  instance :ex6_load_hit_reg, TriRlmlatchP
  port :vdd => [:ex6_load_hit_reg, :vd]
  port :gnd => [:ex6_load_hit_reg, :gd]
  port :clk => [:ex6_load_hit_reg, :clk]
  port :rst => [:ex6_load_hit_reg, :rst]
  port :ex5_stg_act_q => [:ex6_load_hit_reg, :act]
  port :func_sl_force => [:ex6_load_hit_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_load_hit_reg, :thold_b]
  port :d_mode_dc => [:ex6_load_hit_reg, :d_mode]
  port :sg_0 => [:ex6_load_hit_reg, :sg]
  port :delay_lclkr_dc => [:ex6_load_hit_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_load_hit_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_load_hit_reg, :mpw2_b]
  port :ex6_load_hit_reg_scin => [:ex6_load_hit_reg, :scin]
  port :ex6_load_hit_d => [:ex6_load_hit_reg, :din]
  port [:ex6_load_hit_reg, :scout] => :ex6_load_hit_reg_scout
  port [:ex6_load_hit_reg, :dout] => :ex6_load_hit_q

  instance :ex5_usr_bits_reg, TriRegk
  port :vdd => [:ex5_usr_bits_reg, :vd]
  port :gnd => [:ex5_usr_bits_reg, :gd]
  port :clk => [:ex5_usr_bits_reg, :clk]
  port :rst => [:ex5_usr_bits_reg, :rst]
  port :ex4_stg_act_q => [:ex5_usr_bits_reg, :act]
  port :func_nsl_force => [:ex5_usr_bits_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_usr_bits_reg, :thold_b]
  port :d_mode_dc => [:ex5_usr_bits_reg, :d_mode]
  port :sg_0 => [:ex5_usr_bits_reg, :sg]
  port :delay_lclkr_dc => [:ex5_usr_bits_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_usr_bits_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_usr_bits_reg, :mpw2_b]
  port :ex5_usr_bits_reg_scin => [:ex5_usr_bits_reg, :scin]
  port :ex5_usr_bits_d => [:ex5_usr_bits_reg, :din]
  port [:ex5_usr_bits_reg, :scout] => :ex5_usr_bits_reg_scout
  port [:ex5_usr_bits_reg, :dout] => :ex5_usr_bits_q

  instance :ex5_classid_reg, TriRegk170
  port :vdd => [:ex5_classid_reg, :vd]
  port :gnd => [:ex5_classid_reg, :gd]
  port :clk => [:ex5_classid_reg, :clk]
  port :rst => [:ex5_classid_reg, :rst]
  port :ex4_stg_act_q => [:ex5_classid_reg, :act]
  port :func_nsl_force => [:ex5_classid_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_classid_reg, :thold_b]
  port :d_mode_dc => [:ex5_classid_reg, :d_mode]
  port :sg_0 => [:ex5_classid_reg, :sg]
  port :delay_lclkr_dc => [:ex5_classid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_classid_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_classid_reg, :mpw2_b]
  port :ex5_classid_reg_scin => [:ex5_classid_reg, :scin]
  port :ex5_classid_d => [:ex5_classid_reg, :din]
  port [:ex5_classid_reg, :scout] => :ex5_classid_reg_scout
  port [:ex5_classid_reg, :dout] => :ex5_classid_q

  instance :ex5_derat_setHold_reg, TriRegk23
  port :vdd => [:ex5_derat_setHold_reg, :vd]
  port :gnd => [:ex5_derat_setHold_reg, :gd]
  port :clk => [:ex5_derat_setHold_reg, :clk]
  port :rst => [:ex5_derat_setHold_reg, :rst]
  port :tiup => [:ex5_derat_setHold_reg, :act]
  port :func_nsl_force => [:ex5_derat_setHold_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_derat_setHold_reg, :thold_b]
  port :d_mode_dc => [:ex5_derat_setHold_reg, :d_mode]
  port :sg_0 => [:ex5_derat_setHold_reg, :sg]
  port :delay_lclkr_dc => [:ex5_derat_setHold_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_derat_setHold_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_derat_setHold_reg, :mpw2_b]
  port :ex5_derat_setHold_reg_scin => [:ex5_derat_setHold_reg, :scin]
  port :ex5_derat_setHold_d => [:ex5_derat_setHold_reg, :din]
  port [:ex5_derat_setHold_reg, :scout] => :ex5_derat_setHold_reg_scout
  port [:ex5_derat_setHold_reg, :dout] => :ex5_derat_setHold_q

  instance :ex5_axu_wren_reg, TriRegk23
  port :vdd => [:ex5_axu_wren_reg, :vd]
  port :gnd => [:ex5_axu_wren_reg, :gd]
  port :clk => [:ex5_axu_wren_reg, :clk]
  port :rst => [:ex5_axu_wren_reg, :rst]
  port :tiup => [:ex5_axu_wren_reg, :act]
  port :func_nsl_force => [:ex5_axu_wren_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_axu_wren_reg, :thold_b]
  port :d_mode_dc => [:ex5_axu_wren_reg, :d_mode]
  port :sg_0 => [:ex5_axu_wren_reg, :sg]
  port :delay_lclkr_dc => [:ex5_axu_wren_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_axu_wren_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_axu_wren_reg, :mpw2_b]
  port :ex5_axu_wren_reg_scin => [:ex5_axu_wren_reg, :scin]
  port :ex5_axu_wren_d => [:ex5_axu_wren_reg, :din]
  port [:ex5_axu_wren_reg, :scout] => :ex5_axu_wren_reg_scout
  port [:ex5_axu_wren_reg, :dout] => :ex5_axu_wren_q

  instance :ex6_axu_wren_reg, TriRlmlatchP
  port :vdd => [:ex6_axu_wren_reg, :vd]
  port :gnd => [:ex6_axu_wren_reg, :gd]
  port :clk => [:ex6_axu_wren_reg, :clk]
  port :rst => [:ex6_axu_wren_reg, :rst]
  port :tiup => [:ex6_axu_wren_reg, :act]
  port :func_sl_force => [:ex6_axu_wren_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_axu_wren_reg, :thold_b]
  port :d_mode_dc => [:ex6_axu_wren_reg, :d_mode]
  port :sg_0 => [:ex6_axu_wren_reg, :sg]
  port :delay_lclkr_dc => [:ex6_axu_wren_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_axu_wren_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_axu_wren_reg, :mpw2_b]
  port :ex6_axu_wren_reg_scin => [:ex6_axu_wren_reg, :scin]
  port :ex6_axu_wren_d => [:ex6_axu_wren_reg, :din]
  port [:ex6_axu_wren_reg, :scout] => :ex6_axu_wren_reg_scout
  port [:ex6_axu_wren_reg, :dout] => :ex6_axu_wren_q

  instance :ex5_lq_ta_gpr_reg, TriRegk174
  port :vdd => [:ex5_lq_ta_gpr_reg, :vd]
  port :gnd => [:ex5_lq_ta_gpr_reg, :gd]
  port :clk => [:ex5_lq_ta_gpr_reg, :clk]
  port :rst => [:ex5_lq_ta_gpr_reg, :rst]
  port :tiup => [:ex5_lq_ta_gpr_reg, :act]
  port :func_nsl_force => [:ex5_lq_ta_gpr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_lq_ta_gpr_reg, :thold_b]
  port :d_mode_dc => [:ex5_lq_ta_gpr_reg, :d_mode]
  port :sg_0 => [:ex5_lq_ta_gpr_reg, :sg]
  port :delay_lclkr_dc => [:ex5_lq_ta_gpr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_lq_ta_gpr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_lq_ta_gpr_reg, :mpw2_b]
  port :ex5_lq_ta_gpr_reg_scin => [:ex5_lq_ta_gpr_reg, :scin]
  port :ex5_lq_ta_gpr_d => [:ex5_lq_ta_gpr_reg, :din]
  port [:ex5_lq_ta_gpr_reg, :scout] => :ex5_lq_ta_gpr_reg_scout
  port [:ex5_lq_ta_gpr_reg, :dout] => :ex5_lq_ta_gpr_q

  instance :ex6_lq_ta_gpr_reg, TriRlmregP3
  port :vdd => [:ex6_lq_ta_gpr_reg, :vd]
  port :gnd => [:ex6_lq_ta_gpr_reg, :gd]
  port :clk => [:ex6_lq_ta_gpr_reg, :clk]
  port :rst => [:ex6_lq_ta_gpr_reg, :rst]
  port :tiup => [:ex6_lq_ta_gpr_reg, :act]
  port :func_sl_force => [:ex6_lq_ta_gpr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_lq_ta_gpr_reg, :thold_b]
  port :d_mode_dc => [:ex6_lq_ta_gpr_reg, :d_mode]
  port :sg_0 => [:ex6_lq_ta_gpr_reg, :sg]
  port :delay_lclkr_dc => [:ex6_lq_ta_gpr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_lq_ta_gpr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_lq_ta_gpr_reg, :mpw2_b]
  port :ex6_lq_ta_gpr_reg_scin => [:ex6_lq_ta_gpr_reg, :scin]
  port :ex6_lq_ta_gpr_d => [:ex6_lq_ta_gpr_reg, :din]
  port [:ex6_lq_ta_gpr_reg, :scout] => :ex6_lq_ta_gpr_reg_scout
  port [:ex6_lq_ta_gpr_reg, :dout] => :ex6_lq_ta_gpr_q

  instance :ex5_load_le_reg, TriRegk23
  port :vdd => [:ex5_load_le_reg, :vd]
  port :gnd => [:ex5_load_le_reg, :gd]
  port :clk => [:ex5_load_le_reg, :clk]
  port :rst => [:ex5_load_le_reg, :rst]
  port :tiup => [:ex5_load_le_reg, :act]
  port :func_nsl_force => [:ex5_load_le_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_load_le_reg, :thold_b]
  port :d_mode_dc => [:ex5_load_le_reg, :d_mode]
  port :sg_0 => [:ex5_load_le_reg, :sg]
  port :delay_lclkr_dc => [:ex5_load_le_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_load_le_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_load_le_reg, :mpw2_b]
  port :ex5_load_le_reg_scin => [:ex5_load_le_reg, :scin]
  port :ex5_load_le_d => [:ex5_load_le_reg, :din]
  port [:ex5_load_le_reg, :scout] => :ex5_load_le_reg_scout
  port [:ex5_load_le_reg, :dout] => :ex5_load_le_q

  instance :ex2_th_fld_c_reg, TriRlmlatchP
  port :vdd => [:ex2_th_fld_c_reg, :vd]
  port :gnd => [:ex2_th_fld_c_reg, :gd]
  port :clk => [:ex2_th_fld_c_reg, :clk]
  port :rst => [:ex2_th_fld_c_reg, :rst]
  port :ex1_instr_act => [:ex2_th_fld_c_reg, :act]
  port :func_sl_force => [:ex2_th_fld_c_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_th_fld_c_reg, :thold_b]
  port :d_mode_dc => [:ex2_th_fld_c_reg, :d_mode]
  port :sg_0 => [:ex2_th_fld_c_reg, :sg]
  port :delay_lclkr_dc => [:ex2_th_fld_c_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_th_fld_c_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_th_fld_c_reg, :mpw2_b]
  port :ex2_th_fld_c_reg_scin => [:ex2_th_fld_c_reg, :scin]
  port :ex2_th_fld_c_d => [:ex2_th_fld_c_reg, :din]
  port [:ex2_th_fld_c_reg, :scout] => :ex2_th_fld_c_reg_scout
  port [:ex2_th_fld_c_reg, :dout] => :ex2_th_fld_c_q

  instance :ex3_th_fld_c_reg, TriRegk23
  port :vdd => [:ex3_th_fld_c_reg, :vd]
  port :gnd => [:ex3_th_fld_c_reg, :gd]
  port :clk => [:ex3_th_fld_c_reg, :clk]
  port :rst => [:ex3_th_fld_c_reg, :rst]
  port :ex2_stg_act_q => [:ex3_th_fld_c_reg, :act]
  port :func_nsl_force => [:ex3_th_fld_c_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_th_fld_c_reg, :thold_b]
  port :d_mode_dc => [:ex3_th_fld_c_reg, :d_mode]
  port :sg_0 => [:ex3_th_fld_c_reg, :sg]
  port :delay_lclkr_dc => [:ex3_th_fld_c_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_th_fld_c_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_th_fld_c_reg, :mpw2_b]
  port :ex3_th_fld_c_reg_scin => [:ex3_th_fld_c_reg, :scin]
  port :ex3_th_fld_c_d => [:ex3_th_fld_c_reg, :din]
  port [:ex3_th_fld_c_reg, :scout] => :ex3_th_fld_c_reg_scout
  port [:ex3_th_fld_c_reg, :dout] => :ex3_th_fld_c_q

  instance :ex4_th_fld_c_reg, TriRlmlatchP
  port :vdd => [:ex4_th_fld_c_reg, :vd]
  port :gnd => [:ex4_th_fld_c_reg, :gd]
  port :clk => [:ex4_th_fld_c_reg, :clk]
  port :rst => [:ex4_th_fld_c_reg, :rst]
  port :ex3_stg_act_q => [:ex4_th_fld_c_reg, :act]
  port :func_sl_force => [:ex4_th_fld_c_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_th_fld_c_reg, :thold_b]
  port :d_mode_dc => [:ex4_th_fld_c_reg, :d_mode]
  port :sg_0 => [:ex4_th_fld_c_reg, :sg]
  port :delay_lclkr_dc => [:ex4_th_fld_c_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_th_fld_c_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_th_fld_c_reg, :mpw2_b]
  port :ex4_th_fld_c_reg_scin => [:ex4_th_fld_c_reg, :scin]
  port :ex4_th_fld_c_d => [:ex4_th_fld_c_reg, :din]
  port [:ex4_th_fld_c_reg, :scout] => :ex4_th_fld_c_reg_scout
  port [:ex4_th_fld_c_reg, :dout] => :ex4_th_fld_c_q

  instance :ex2_th_fld_l2_reg, TriRlmlatchP
  port :vdd => [:ex2_th_fld_l2_reg, :vd]
  port :gnd => [:ex2_th_fld_l2_reg, :gd]
  port :clk => [:ex2_th_fld_l2_reg, :clk]
  port :rst => [:ex2_th_fld_l2_reg, :rst]
  port :ex1_instr_act => [:ex2_th_fld_l2_reg, :act]
  port :func_sl_force => [:ex2_th_fld_l2_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_th_fld_l2_reg, :thold_b]
  port :d_mode_dc => [:ex2_th_fld_l2_reg, :d_mode]
  port :sg_0 => [:ex2_th_fld_l2_reg, :sg]
  port :delay_lclkr_dc => [:ex2_th_fld_l2_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_th_fld_l2_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_th_fld_l2_reg, :mpw2_b]
  port :ex2_th_fld_l2_reg_scin => [:ex2_th_fld_l2_reg, :scin]
  port :ex2_th_fld_l2_d => [:ex2_th_fld_l2_reg, :din]
  port [:ex2_th_fld_l2_reg, :scout] => :ex2_th_fld_l2_reg_scout
  port [:ex2_th_fld_l2_reg, :dout] => :ex2_th_fld_l2_q

  instance :ex3_th_fld_l2_reg, TriRegk23
  port :vdd => [:ex3_th_fld_l2_reg, :vd]
  port :gnd => [:ex3_th_fld_l2_reg, :gd]
  port :clk => [:ex3_th_fld_l2_reg, :clk]
  port :rst => [:ex3_th_fld_l2_reg, :rst]
  port :ex2_stg_act_q => [:ex3_th_fld_l2_reg, :act]
  port :func_nsl_force => [:ex3_th_fld_l2_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_th_fld_l2_reg, :thold_b]
  port :d_mode_dc => [:ex3_th_fld_l2_reg, :d_mode]
  port :sg_0 => [:ex3_th_fld_l2_reg, :sg]
  port :delay_lclkr_dc => [:ex3_th_fld_l2_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_th_fld_l2_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_th_fld_l2_reg, :mpw2_b]
  port :ex3_th_fld_l2_reg_scin => [:ex3_th_fld_l2_reg, :scin]
  port :ex3_th_fld_l2_d => [:ex3_th_fld_l2_reg, :din]
  port [:ex3_th_fld_l2_reg, :scout] => :ex3_th_fld_l2_reg_scout
  port [:ex3_th_fld_l2_reg, :dout] => :ex3_th_fld_l2_q

  instance :ex4_th_fld_l2_reg, TriRlmlatchP
  port :vdd => [:ex4_th_fld_l2_reg, :vd]
  port :gnd => [:ex4_th_fld_l2_reg, :gd]
  port :clk => [:ex4_th_fld_l2_reg, :clk]
  port :rst => [:ex4_th_fld_l2_reg, :rst]
  port :ex3_stg_act_q => [:ex4_th_fld_l2_reg, :act]
  port :func_sl_force => [:ex4_th_fld_l2_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_th_fld_l2_reg, :thold_b]
  port :d_mode_dc => [:ex4_th_fld_l2_reg, :d_mode]
  port :sg_0 => [:ex4_th_fld_l2_reg, :sg]
  port :delay_lclkr_dc => [:ex4_th_fld_l2_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_th_fld_l2_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_th_fld_l2_reg, :mpw2_b]
  port :ex4_th_fld_l2_reg_scin => [:ex4_th_fld_l2_reg, :scin]
  port :ex4_th_fld_l2_d => [:ex4_th_fld_l2_reg, :din]
  port [:ex4_th_fld_l2_reg, :scout] => :ex4_th_fld_l2_reg_scout
  port [:ex4_th_fld_l2_reg, :dout] => :ex4_th_fld_l2_q

  instance :ex2_dcbtls_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_dcbtls_instr_reg, :vd]
  port :gnd => [:ex2_dcbtls_instr_reg, :gd]
  port :clk => [:ex2_dcbtls_instr_reg, :clk]
  port :rst => [:ex2_dcbtls_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_dcbtls_instr_reg, :act]
  port :func_sl_force => [:ex2_dcbtls_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_dcbtls_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_dcbtls_instr_reg, :d_mode]
  port :sg_0 => [:ex2_dcbtls_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_dcbtls_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_dcbtls_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_dcbtls_instr_reg, :mpw2_b]
  port :ex2_dcbtls_instr_reg_scin => [:ex2_dcbtls_instr_reg, :scin]
  port :ex2_dcbtls_instr_d => [:ex2_dcbtls_instr_reg, :din]
  port [:ex2_dcbtls_instr_reg, :scout] => :ex2_dcbtls_instr_reg_scout
  port [:ex2_dcbtls_instr_reg, :dout] => :ex2_dcbtls_instr_q

  instance :ex3_dcbtls_instr_reg, TriRegk23
  port :vdd => [:ex3_dcbtls_instr_reg, :vd]
  port :gnd => [:ex3_dcbtls_instr_reg, :gd]
  port :clk => [:ex3_dcbtls_instr_reg, :clk]
  port :rst => [:ex3_dcbtls_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_dcbtls_instr_reg, :act]
  port :func_nsl_force => [:ex3_dcbtls_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_dcbtls_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_dcbtls_instr_reg, :d_mode]
  port :sg_0 => [:ex3_dcbtls_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_dcbtls_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_dcbtls_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_dcbtls_instr_reg, :mpw2_b]
  port :ex3_dcbtls_instr_reg_scin => [:ex3_dcbtls_instr_reg, :scin]
  port :ex3_dcbtls_instr_d => [:ex3_dcbtls_instr_reg, :din]
  port [:ex3_dcbtls_instr_reg, :scout] => :ex3_dcbtls_instr_reg_scout
  port [:ex3_dcbtls_instr_reg, :dout] => :ex3_dcbtls_instr_q

  instance :ex4_dcbtls_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_dcbtls_instr_reg, :vd]
  port :gnd => [:ex4_dcbtls_instr_reg, :gd]
  port :clk => [:ex4_dcbtls_instr_reg, :clk]
  port :rst => [:ex4_dcbtls_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_dcbtls_instr_reg, :act]
  port :func_sl_force => [:ex4_dcbtls_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_dcbtls_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_dcbtls_instr_reg, :d_mode]
  port :sg_0 => [:ex4_dcbtls_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_dcbtls_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_dcbtls_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_dcbtls_instr_reg, :mpw2_b]
  port :ex4_dcbtls_instr_reg_scin => [:ex4_dcbtls_instr_reg, :scin]
  port :ex4_dcbtls_instr_d => [:ex4_dcbtls_instr_reg, :din]
  port [:ex4_dcbtls_instr_reg, :scout] => :ex4_dcbtls_instr_reg_scout
  port [:ex4_dcbtls_instr_reg, :dout] => :ex4_dcbtls_instr_q

  instance :ex2_dcbtstls_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_dcbtstls_instr_reg, :vd]
  port :gnd => [:ex2_dcbtstls_instr_reg, :gd]
  port :clk => [:ex2_dcbtstls_instr_reg, :clk]
  port :rst => [:ex2_dcbtstls_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_dcbtstls_instr_reg, :act]
  port :func_sl_force => [:ex2_dcbtstls_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_dcbtstls_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_dcbtstls_instr_reg, :d_mode]
  port :sg_0 => [:ex2_dcbtstls_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_dcbtstls_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_dcbtstls_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_dcbtstls_instr_reg, :mpw2_b]
  port :ex2_dcbtstls_instr_reg_scin => [:ex2_dcbtstls_instr_reg, :scin]
  port :ex2_dcbtstls_instr_d => [:ex2_dcbtstls_instr_reg, :din]
  port [:ex2_dcbtstls_instr_reg, :scout] => :ex2_dcbtstls_instr_reg_scout
  port [:ex2_dcbtstls_instr_reg, :dout] => :ex2_dcbtstls_instr_q

  instance :ex3_dcbtstls_instr_reg, TriRegk23
  port :vdd => [:ex3_dcbtstls_instr_reg, :vd]
  port :gnd => [:ex3_dcbtstls_instr_reg, :gd]
  port :clk => [:ex3_dcbtstls_instr_reg, :clk]
  port :rst => [:ex3_dcbtstls_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_dcbtstls_instr_reg, :act]
  port :func_nsl_force => [:ex3_dcbtstls_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_dcbtstls_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_dcbtstls_instr_reg, :d_mode]
  port :sg_0 => [:ex3_dcbtstls_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_dcbtstls_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_dcbtstls_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_dcbtstls_instr_reg, :mpw2_b]
  port :ex3_dcbtstls_instr_reg_scin => [:ex3_dcbtstls_instr_reg, :scin]
  port :ex3_dcbtstls_instr_d => [:ex3_dcbtstls_instr_reg, :din]
  port [:ex3_dcbtstls_instr_reg, :scout] => :ex3_dcbtstls_instr_reg_scout
  port [:ex3_dcbtstls_instr_reg, :dout] => :ex3_dcbtstls_instr_q

  instance :ex4_dcbtstls_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_dcbtstls_instr_reg, :vd]
  port :gnd => [:ex4_dcbtstls_instr_reg, :gd]
  port :clk => [:ex4_dcbtstls_instr_reg, :clk]
  port :rst => [:ex4_dcbtstls_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_dcbtstls_instr_reg, :act]
  port :func_sl_force => [:ex4_dcbtstls_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_dcbtstls_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_dcbtstls_instr_reg, :d_mode]
  port :sg_0 => [:ex4_dcbtstls_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_dcbtstls_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_dcbtstls_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_dcbtstls_instr_reg, :mpw2_b]
  port :ex4_dcbtstls_instr_reg_scin => [:ex4_dcbtstls_instr_reg, :scin]
  port :ex4_dcbtstls_instr_d => [:ex4_dcbtstls_instr_reg, :din]
  port [:ex4_dcbtstls_instr_reg, :scout] => :ex4_dcbtstls_instr_reg_scout
  port [:ex4_dcbtstls_instr_reg, :dout] => :ex4_dcbtstls_instr_q

  instance :ex2_dcblc_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_dcblc_instr_reg, :vd]
  port :gnd => [:ex2_dcblc_instr_reg, :gd]
  port :clk => [:ex2_dcblc_instr_reg, :clk]
  port :rst => [:ex2_dcblc_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_dcblc_instr_reg, :act]
  port :func_sl_force => [:ex2_dcblc_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_dcblc_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_dcblc_instr_reg, :d_mode]
  port :sg_0 => [:ex2_dcblc_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_dcblc_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_dcblc_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_dcblc_instr_reg, :mpw2_b]
  port :ex2_dcblc_instr_reg_scin => [:ex2_dcblc_instr_reg, :scin]
  port :ex2_dcblc_instr_d => [:ex2_dcblc_instr_reg, :din]
  port [:ex2_dcblc_instr_reg, :scout] => :ex2_dcblc_instr_reg_scout
  port [:ex2_dcblc_instr_reg, :dout] => :ex2_dcblc_instr_q

  instance :ex3_dcblc_instr_reg, TriRegk23
  port :vdd => [:ex3_dcblc_instr_reg, :vd]
  port :gnd => [:ex3_dcblc_instr_reg, :gd]
  port :clk => [:ex3_dcblc_instr_reg, :clk]
  port :rst => [:ex3_dcblc_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_dcblc_instr_reg, :act]
  port :func_nsl_force => [:ex3_dcblc_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_dcblc_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_dcblc_instr_reg, :d_mode]
  port :sg_0 => [:ex3_dcblc_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_dcblc_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_dcblc_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_dcblc_instr_reg, :mpw2_b]
  port :ex3_dcblc_instr_reg_scin => [:ex3_dcblc_instr_reg, :scin]
  port :ex3_dcblc_instr_d => [:ex3_dcblc_instr_reg, :din]
  port [:ex3_dcblc_instr_reg, :scout] => :ex3_dcblc_instr_reg_scout
  port [:ex3_dcblc_instr_reg, :dout] => :ex3_dcblc_instr_q

  instance :ex4_dcblc_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_dcblc_instr_reg, :vd]
  port :gnd => [:ex4_dcblc_instr_reg, :gd]
  port :clk => [:ex4_dcblc_instr_reg, :clk]
  port :rst => [:ex4_dcblc_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_dcblc_instr_reg, :act]
  port :func_sl_force => [:ex4_dcblc_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_dcblc_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_dcblc_instr_reg, :d_mode]
  port :sg_0 => [:ex4_dcblc_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_dcblc_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_dcblc_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_dcblc_instr_reg, :mpw2_b]
  port :ex4_dcblc_instr_reg_scin => [:ex4_dcblc_instr_reg, :scin]
  port :ex4_dcblc_instr_d => [:ex4_dcblc_instr_reg, :din]
  port [:ex4_dcblc_instr_reg, :scout] => :ex4_dcblc_instr_reg_scout
  port [:ex4_dcblc_instr_reg, :dout] => :ex4_dcblc_instr_q

  instance :ex2_icblc_l2_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_icblc_l2_instr_reg, :vd]
  port :gnd => [:ex2_icblc_l2_instr_reg, :gd]
  port :clk => [:ex2_icblc_l2_instr_reg, :clk]
  port :rst => [:ex2_icblc_l2_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_icblc_l2_instr_reg, :act]
  port :func_sl_force => [:ex2_icblc_l2_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_icblc_l2_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_icblc_l2_instr_reg, :d_mode]
  port :sg_0 => [:ex2_icblc_l2_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_icblc_l2_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_icblc_l2_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_icblc_l2_instr_reg, :mpw2_b]
  port :ex2_icblc_l2_instr_reg_scin => [:ex2_icblc_l2_instr_reg, :scin]
  port :ex2_icblc_l2_instr_d => [:ex2_icblc_l2_instr_reg, :din]
  port [:ex2_icblc_l2_instr_reg, :scout] => :ex2_icblc_l2_instr_reg_scout
  port [:ex2_icblc_l2_instr_reg, :dout] => :ex2_icblc_l2_instr_q

  instance :ex3_icblc_l2_instr_reg, TriRegk23
  port :vdd => [:ex3_icblc_l2_instr_reg, :vd]
  port :gnd => [:ex3_icblc_l2_instr_reg, :gd]
  port :clk => [:ex3_icblc_l2_instr_reg, :clk]
  port :rst => [:ex3_icblc_l2_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_icblc_l2_instr_reg, :act]
  port :func_nsl_force => [:ex3_icblc_l2_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_icblc_l2_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_icblc_l2_instr_reg, :d_mode]
  port :sg_0 => [:ex3_icblc_l2_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_icblc_l2_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_icblc_l2_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_icblc_l2_instr_reg, :mpw2_b]
  port :ex3_icblc_l2_instr_reg_scin => [:ex3_icblc_l2_instr_reg, :scin]
  port :ex3_icblc_l2_instr_d => [:ex3_icblc_l2_instr_reg, :din]
  port [:ex3_icblc_l2_instr_reg, :scout] => :ex3_icblc_l2_instr_reg_scout
  port [:ex3_icblc_l2_instr_reg, :dout] => :ex3_icblc_l2_instr_q

  instance :ex4_icblc_l2_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_icblc_l2_instr_reg, :vd]
  port :gnd => [:ex4_icblc_l2_instr_reg, :gd]
  port :clk => [:ex4_icblc_l2_instr_reg, :clk]
  port :rst => [:ex4_icblc_l2_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_icblc_l2_instr_reg, :act]
  port :func_sl_force => [:ex4_icblc_l2_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_icblc_l2_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_icblc_l2_instr_reg, :d_mode]
  port :sg_0 => [:ex4_icblc_l2_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_icblc_l2_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_icblc_l2_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_icblc_l2_instr_reg, :mpw2_b]
  port :ex4_icblc_l2_instr_reg_scin => [:ex4_icblc_l2_instr_reg, :scin]
  port :ex4_icblc_l2_instr_d => [:ex4_icblc_l2_instr_reg, :din]
  port [:ex4_icblc_l2_instr_reg, :scout] => :ex4_icblc_l2_instr_reg_scout
  port [:ex4_icblc_l2_instr_reg, :dout] => :ex4_icblc_l2_instr_q

  instance :ex2_icbt_l2_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_icbt_l2_instr_reg, :vd]
  port :gnd => [:ex2_icbt_l2_instr_reg, :gd]
  port :clk => [:ex2_icbt_l2_instr_reg, :clk]
  port :rst => [:ex2_icbt_l2_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_icbt_l2_instr_reg, :act]
  port :func_sl_force => [:ex2_icbt_l2_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_icbt_l2_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_icbt_l2_instr_reg, :d_mode]
  port :sg_0 => [:ex2_icbt_l2_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_icbt_l2_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_icbt_l2_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_icbt_l2_instr_reg, :mpw2_b]
  port :ex2_icbt_l2_instr_reg_scin => [:ex2_icbt_l2_instr_reg, :scin]
  port :ex2_icbt_l2_instr_d => [:ex2_icbt_l2_instr_reg, :din]
  port [:ex2_icbt_l2_instr_reg, :scout] => :ex2_icbt_l2_instr_reg_scout
  port [:ex2_icbt_l2_instr_reg, :dout] => :ex2_icbt_l2_instr_q

  instance :ex3_icbt_l2_instr_reg, TriRegk23
  port :vdd => [:ex3_icbt_l2_instr_reg, :vd]
  port :gnd => [:ex3_icbt_l2_instr_reg, :gd]
  port :clk => [:ex3_icbt_l2_instr_reg, :clk]
  port :rst => [:ex3_icbt_l2_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_icbt_l2_instr_reg, :act]
  port :func_nsl_force => [:ex3_icbt_l2_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_icbt_l2_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_icbt_l2_instr_reg, :d_mode]
  port :sg_0 => [:ex3_icbt_l2_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_icbt_l2_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_icbt_l2_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_icbt_l2_instr_reg, :mpw2_b]
  port :ex3_icbt_l2_instr_reg_scin => [:ex3_icbt_l2_instr_reg, :scin]
  port :ex3_icbt_l2_instr_d => [:ex3_icbt_l2_instr_reg, :din]
  port [:ex3_icbt_l2_instr_reg, :scout] => :ex3_icbt_l2_instr_reg_scout
  port [:ex3_icbt_l2_instr_reg, :dout] => :ex3_icbt_l2_instr_q

  instance :ex4_icbt_l2_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_icbt_l2_instr_reg, :vd]
  port :gnd => [:ex4_icbt_l2_instr_reg, :gd]
  port :clk => [:ex4_icbt_l2_instr_reg, :clk]
  port :rst => [:ex4_icbt_l2_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_icbt_l2_instr_reg, :act]
  port :func_sl_force => [:ex4_icbt_l2_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_icbt_l2_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_icbt_l2_instr_reg, :d_mode]
  port :sg_0 => [:ex4_icbt_l2_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_icbt_l2_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_icbt_l2_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_icbt_l2_instr_reg, :mpw2_b]
  port :ex4_icbt_l2_instr_reg_scin => [:ex4_icbt_l2_instr_reg, :scin]
  port :ex4_icbt_l2_instr_d => [:ex4_icbt_l2_instr_reg, :din]
  port [:ex4_icbt_l2_instr_reg, :scout] => :ex4_icbt_l2_instr_reg_scout
  port [:ex4_icbt_l2_instr_reg, :dout] => :ex4_icbt_l2_instr_q

  instance :ex2_icbtls_l2_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_icbtls_l2_instr_reg, :vd]
  port :gnd => [:ex2_icbtls_l2_instr_reg, :gd]
  port :clk => [:ex2_icbtls_l2_instr_reg, :clk]
  port :rst => [:ex2_icbtls_l2_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_icbtls_l2_instr_reg, :act]
  port :func_sl_force => [:ex2_icbtls_l2_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_icbtls_l2_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_icbtls_l2_instr_reg, :d_mode]
  port :sg_0 => [:ex2_icbtls_l2_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_icbtls_l2_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_icbtls_l2_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_icbtls_l2_instr_reg, :mpw2_b]
  port :ex2_icbtls_l2_instr_reg_scin => [:ex2_icbtls_l2_instr_reg, :scin]
  port :ex2_icbtls_l2_instr_d => [:ex2_icbtls_l2_instr_reg, :din]
  port [:ex2_icbtls_l2_instr_reg, :scout] => :ex2_icbtls_l2_instr_reg_scout
  port [:ex2_icbtls_l2_instr_reg, :dout] => :ex2_icbtls_l2_instr_q

  instance :ex3_icbtls_l2_instr_reg, TriRegk23
  port :vdd => [:ex3_icbtls_l2_instr_reg, :vd]
  port :gnd => [:ex3_icbtls_l2_instr_reg, :gd]
  port :clk => [:ex3_icbtls_l2_instr_reg, :clk]
  port :rst => [:ex3_icbtls_l2_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_icbtls_l2_instr_reg, :act]
  port :func_nsl_force => [:ex3_icbtls_l2_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_icbtls_l2_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_icbtls_l2_instr_reg, :d_mode]
  port :sg_0 => [:ex3_icbtls_l2_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_icbtls_l2_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_icbtls_l2_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_icbtls_l2_instr_reg, :mpw2_b]
  port :ex3_icbtls_l2_instr_reg_scin => [:ex3_icbtls_l2_instr_reg, :scin]
  port :ex3_icbtls_l2_instr_d => [:ex3_icbtls_l2_instr_reg, :din]
  port [:ex3_icbtls_l2_instr_reg, :scout] => :ex3_icbtls_l2_instr_reg_scout
  port [:ex3_icbtls_l2_instr_reg, :dout] => :ex3_icbtls_l2_instr_q

  instance :ex4_icbtls_l2_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_icbtls_l2_instr_reg, :vd]
  port :gnd => [:ex4_icbtls_l2_instr_reg, :gd]
  port :clk => [:ex4_icbtls_l2_instr_reg, :clk]
  port :rst => [:ex4_icbtls_l2_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_icbtls_l2_instr_reg, :act]
  port :func_sl_force => [:ex4_icbtls_l2_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_icbtls_l2_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_icbtls_l2_instr_reg, :d_mode]
  port :sg_0 => [:ex4_icbtls_l2_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_icbtls_l2_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_icbtls_l2_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_icbtls_l2_instr_reg, :mpw2_b]
  port :ex4_icbtls_l2_instr_reg_scin => [:ex4_icbtls_l2_instr_reg, :scin]
  port :ex4_icbtls_l2_instr_d => [:ex4_icbtls_l2_instr_reg, :din]
  port [:ex4_icbtls_l2_instr_reg, :scout] => :ex4_icbtls_l2_instr_reg_scout
  port [:ex4_icbtls_l2_instr_reg, :dout] => :ex4_icbtls_l2_instr_q

  instance :ex2_tlbsync_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_tlbsync_instr_reg, :vd]
  port :gnd => [:ex2_tlbsync_instr_reg, :gd]
  port :clk => [:ex2_tlbsync_instr_reg, :clk]
  port :rst => [:ex2_tlbsync_instr_reg, :rst]
  port :tiup => [:ex2_tlbsync_instr_reg, :act]
  port :func_sl_force => [:ex2_tlbsync_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_tlbsync_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_tlbsync_instr_reg, :d_mode]
  port :sg_0 => [:ex2_tlbsync_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_tlbsync_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_tlbsync_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_tlbsync_instr_reg, :mpw2_b]
  port :ex2_tlbsync_instr_reg_scin => [:ex2_tlbsync_instr_reg, :scin]
  port :ex2_tlbsync_instr_d => [:ex2_tlbsync_instr_reg, :din]
  port [:ex2_tlbsync_instr_reg, :scout] => :ex2_tlbsync_instr_reg_scout
  port [:ex2_tlbsync_instr_reg, :dout] => :ex2_tlbsync_instr_q

  instance :ex3_tlbsync_instr_reg, TriRegk23
  port :vdd => [:ex3_tlbsync_instr_reg, :vd]
  port :gnd => [:ex3_tlbsync_instr_reg, :gd]
  port :clk => [:ex3_tlbsync_instr_reg, :clk]
  port :rst => [:ex3_tlbsync_instr_reg, :rst]
  port :tiup => [:ex3_tlbsync_instr_reg, :act]
  port :func_nsl_force => [:ex3_tlbsync_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_tlbsync_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_tlbsync_instr_reg, :d_mode]
  port :sg_0 => [:ex3_tlbsync_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_tlbsync_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_tlbsync_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_tlbsync_instr_reg, :mpw2_b]
  port :ex3_tlbsync_instr_reg_scin => [:ex3_tlbsync_instr_reg, :scin]
  port :ex3_tlbsync_instr_d => [:ex3_tlbsync_instr_reg, :din]
  port [:ex3_tlbsync_instr_reg, :scout] => :ex3_tlbsync_instr_reg_scout
  port [:ex3_tlbsync_instr_reg, :dout] => :ex3_tlbsync_instr_q

  instance :ex4_tlbsync_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_tlbsync_instr_reg, :vd]
  port :gnd => [:ex4_tlbsync_instr_reg, :gd]
  port :clk => [:ex4_tlbsync_instr_reg, :clk]
  port :rst => [:ex4_tlbsync_instr_reg, :rst]
  port :tiup => [:ex4_tlbsync_instr_reg, :act]
  port :func_sl_force => [:ex4_tlbsync_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_tlbsync_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_tlbsync_instr_reg, :d_mode]
  port :sg_0 => [:ex4_tlbsync_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_tlbsync_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_tlbsync_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_tlbsync_instr_reg, :mpw2_b]
  port :ex4_tlbsync_instr_reg_scin => [:ex4_tlbsync_instr_reg, :scin]
  port :ex4_tlbsync_instr_d => [:ex4_tlbsync_instr_reg, :din]
  port [:ex4_tlbsync_instr_reg, :scout] => :ex4_tlbsync_instr_reg_scout
  port [:ex4_tlbsync_instr_reg, :dout] => :ex4_tlbsync_instr_q

  instance :ex2_ldst_falign_reg, TriRlmlatchP
  port :vdd => [:ex2_ldst_falign_reg, :vd]
  port :gnd => [:ex2_ldst_falign_reg, :gd]
  port :clk => [:ex2_ldst_falign_reg, :clk]
  port :rst => [:ex2_ldst_falign_reg, :rst]
  port :ex1_instr_act => [:ex2_ldst_falign_reg, :act]
  port :func_sl_force => [:ex2_ldst_falign_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_ldst_falign_reg, :thold_b]
  port :d_mode_dc => [:ex2_ldst_falign_reg, :d_mode]
  port :sg_0 => [:ex2_ldst_falign_reg, :sg]
  port :delay_lclkr_dc => [:ex2_ldst_falign_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ldst_falign_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ldst_falign_reg, :mpw2_b]
  port :ex2_ldst_falign_reg_scin => [:ex2_ldst_falign_reg, :scin]
  port :ex2_ldst_falign_d => [:ex2_ldst_falign_reg, :din]
  port [:ex2_ldst_falign_reg, :scout] => :ex2_ldst_falign_reg_scout
  port [:ex2_ldst_falign_reg, :dout] => :ex2_ldst_falign_q

  instance :ex2_ldst_fexcpt_reg, TriRlmlatchP
  port :vdd => [:ex2_ldst_fexcpt_reg, :vd]
  port :gnd => [:ex2_ldst_fexcpt_reg, :gd]
  port :clk => [:ex2_ldst_fexcpt_reg, :clk]
  port :rst => [:ex2_ldst_fexcpt_reg, :rst]
  port :ex1_instr_act => [:ex2_ldst_fexcpt_reg, :act]
  port :func_sl_force => [:ex2_ldst_fexcpt_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_ldst_fexcpt_reg, :thold_b]
  port :d_mode_dc => [:ex2_ldst_fexcpt_reg, :d_mode]
  port :sg_0 => [:ex2_ldst_fexcpt_reg, :sg]
  port :delay_lclkr_dc => [:ex2_ldst_fexcpt_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ldst_fexcpt_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ldst_fexcpt_reg, :mpw2_b]
  port :ex2_ldst_fexcpt_reg_scin => [:ex2_ldst_fexcpt_reg, :scin]
  port :ex2_ldst_fexcpt_d => [:ex2_ldst_fexcpt_reg, :din]
  port [:ex2_ldst_fexcpt_reg, :scout] => :ex2_ldst_fexcpt_reg_scout
  port [:ex2_ldst_fexcpt_reg, :dout] => :ex2_ldst_fexcpt_q

  instance :ex3_ldst_fexcpt_reg, TriRegk23
  port :vdd => [:ex3_ldst_fexcpt_reg, :vd]
  port :gnd => [:ex3_ldst_fexcpt_reg, :gd]
  port :clk => [:ex3_ldst_fexcpt_reg, :clk]
  port :rst => [:ex3_ldst_fexcpt_reg, :rst]
  port :ex2_stg_act_q => [:ex3_ldst_fexcpt_reg, :act]
  port :func_nsl_force => [:ex3_ldst_fexcpt_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_ldst_fexcpt_reg, :thold_b]
  port :d_mode_dc => [:ex3_ldst_fexcpt_reg, :d_mode]
  port :sg_0 => [:ex3_ldst_fexcpt_reg, :sg]
  port :delay_lclkr_dc => [:ex3_ldst_fexcpt_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_ldst_fexcpt_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_ldst_fexcpt_reg, :mpw2_b]
  port :ex3_ldst_fexcpt_reg_scin => [:ex3_ldst_fexcpt_reg, :scin]
  port :ex3_ldst_fexcpt_d => [:ex3_ldst_fexcpt_reg, :din]
  port [:ex3_ldst_fexcpt_reg, :scout] => :ex3_ldst_fexcpt_reg_scout
  port [:ex3_ldst_fexcpt_reg, :dout] => :ex3_ldst_fexcpt_q

  instance :ex5_load_miss_reg, TriRegk23
  port :vdd => [:ex5_load_miss_reg, :vd]
  port :gnd => [:ex5_load_miss_reg, :gd]
  port :clk => [:ex5_load_miss_reg, :clk]
  port :rst => [:ex5_load_miss_reg, :rst]
  port :ex4_stg_act_q => [:ex5_load_miss_reg, :act]
  port :func_nsl_force => [:ex5_load_miss_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_load_miss_reg, :thold_b]
  port :d_mode_dc => [:ex5_load_miss_reg, :d_mode]
  port :sg_0 => [:ex5_load_miss_reg, :sg]
  port :delay_lclkr_dc => [:ex5_load_miss_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_load_miss_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_load_miss_reg, :mpw2_b]
  port :ex5_load_miss_reg_scin => [:ex5_load_miss_reg, :scin]
  port :ex5_load_miss_d => [:ex5_load_miss_reg, :din]
  port [:ex5_load_miss_reg, :scout] => :ex5_load_miss_reg_scout
  port [:ex5_load_miss_reg, :dout] => :ex5_load_miss_q

  instance :xudbg1_dir_reg_reg, TriSerRlmregP187
  port :vdd => [:xudbg1_dir_reg_reg, :vd]
  port :gnd => [:xudbg1_dir_reg_reg, :gd]
  port :clk => [:xudbg1_dir_reg_reg, :clk]
  port :rst => [:xudbg1_dir_reg_reg, :rst]
  port :ex5_darr_rd_act => [:xudbg1_dir_reg_reg, :act]
  port :func_sl_force => [:xudbg1_dir_reg_reg, :force_t]
  port :func_sl_thold_0_b => [:xudbg1_dir_reg_reg, :thold_b]
  port :d_mode_dc => [:xudbg1_dir_reg_reg, :d_mode]
  port :sg_0 => [:xudbg1_dir_reg_reg, :sg]
  port :delay_lclkr_dc => [:xudbg1_dir_reg_reg, :delay_lclkr]
  port :mpw1_dc_b => [:xudbg1_dir_reg_reg, :mpw1_b]
  port :mpw2_dc_b => [:xudbg1_dir_reg_reg, :mpw2_b]
  port :xudbg1_dir_reg_reg_scin => [:xudbg1_dir_reg_reg, :scin]
  port :xudbg1_dir_reg_d => [:xudbg1_dir_reg_reg, :din]
  port [:xudbg1_dir_reg_reg, :scout] => :xudbg1_dir_reg_reg_scout
  port [:xudbg1_dir_reg_reg, :dout] => :xudbg1_dir_reg_q

  instance :xudbg1_parity_reg_reg, TriSerRlmregP166
  port :vdd => [:xudbg1_parity_reg_reg, :vd]
  port :gnd => [:xudbg1_parity_reg_reg, :gd]
  port :clk => [:xudbg1_parity_reg_reg, :clk]
  port :rst => [:xudbg1_parity_reg_reg, :rst]
  port :ex4_darr_rd_act => [:xudbg1_parity_reg_reg, :act]
  port :func_sl_force => [:xudbg1_parity_reg_reg, :force_t]
  port :func_sl_thold_0_b => [:xudbg1_parity_reg_reg, :thold_b]
  port :d_mode_dc => [:xudbg1_parity_reg_reg, :d_mode]
  port :sg_0 => [:xudbg1_parity_reg_reg, :sg]
  port :delay_lclkr_dc => [:xudbg1_parity_reg_reg, :delay_lclkr]
  port :mpw1_dc_b => [:xudbg1_parity_reg_reg, :mpw1_b]
  port :mpw2_dc_b => [:xudbg1_parity_reg_reg, :mpw2_b]
  port :xudbg1_parity_reg_reg_scin => [:xudbg1_parity_reg_reg, :scin]
  port :xudbg1_parity_reg_d => [:xudbg1_parity_reg_reg, :din]
  port [:xudbg1_parity_reg_reg, :scout] => :xudbg1_parity_reg_reg_scout
  port [:xudbg1_parity_reg_reg, :dout] => :xudbg1_parity_reg_q

  instance :xudbg2_tag_reg, TriSerRlmregP218
  port :vdd => [:xudbg2_tag_reg, :vd]
  port :gnd => [:xudbg2_tag_reg, :gd]
  port :clk => [:xudbg2_tag_reg, :clk]
  port :rst => [:xudbg2_tag_reg, :rst]
  port :ex4_darr_rd_act => [:xudbg2_tag_reg, :act]
  port :func_sl_force => [:xudbg2_tag_reg, :force_t]
  port :func_sl_thold_0_b => [:xudbg2_tag_reg, :thold_b]
  port :d_mode_dc => [:xudbg2_tag_reg, :d_mode]
  port :sg_0 => [:xudbg2_tag_reg, :sg]
  port :delay_lclkr_dc => [:xudbg2_tag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:xudbg2_tag_reg, :mpw1_b]
  port :mpw2_dc_b => [:xudbg2_tag_reg, :mpw2_b]
  port :xudbg2_tag_reg_scin => [:xudbg2_tag_reg, :scin]
  port :xudbg2_tag_d => [:xudbg2_tag_reg, :din]
  port [:xudbg2_tag_reg, :scout] => :xudbg2_tag_reg_scout
  port [:xudbg2_tag_reg, :dout] => :xudbg2_tag_q

  instance :stq4_dcarr_wren_reg, TriRlmlatchP
  port :vdd => [:stq4_dcarr_wren_reg, :vd]
  port :gnd => [:stq4_dcarr_wren_reg, :gd]
  port :clk => [:stq4_dcarr_wren_reg, :clk]
  port :rst => [:stq4_dcarr_wren_reg, :rst]
  port :tiup => [:stq4_dcarr_wren_reg, :act]
  port :func_sl_force => [:stq4_dcarr_wren_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_dcarr_wren_reg, :thold_b]
  port :d_mode_dc => [:stq4_dcarr_wren_reg, :d_mode]
  port :sg_0 => [:stq4_dcarr_wren_reg, :sg]
  port :delay_lclkr_dc => [:stq4_dcarr_wren_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_dcarr_wren_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_dcarr_wren_reg, :mpw2_b]
  port :stq4_dcarr_wren_reg_scin => [:stq4_dcarr_wren_reg, :scin]
  port :stq4_dcarr_wren_d => [:stq4_dcarr_wren_reg, :din]
  port [:stq4_dcarr_wren_reg, :scout] => :stq4_dcarr_wren_reg_scout
  port [:stq4_dcarr_wren_reg, :dout] => :stq4_dcarr_wren_q

  instance :ex2_sgpr_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_sgpr_instr_reg, :vd]
  port :gnd => [:ex2_sgpr_instr_reg, :gd]
  port :clk => [:ex2_sgpr_instr_reg, :clk]
  port :rst => [:ex2_sgpr_instr_reg, :rst]
  port :tiup => [:ex2_sgpr_instr_reg, :act]
  port :func_sl_force => [:ex2_sgpr_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_sgpr_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_sgpr_instr_reg, :d_mode]
  port :sg_0 => [:ex2_sgpr_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_sgpr_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_sgpr_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_sgpr_instr_reg, :mpw2_b]
  port :ex2_sgpr_instr_reg_scin => [:ex2_sgpr_instr_reg, :scin]
  port :ex2_sgpr_instr_d => [:ex2_sgpr_instr_reg, :din]
  port [:ex2_sgpr_instr_reg, :scout] => :ex2_sgpr_instr_reg_scout
  port [:ex2_sgpr_instr_reg, :dout] => :ex2_sgpr_instr_q

  instance :ex2_saxu_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_saxu_instr_reg, :vd]
  port :gnd => [:ex2_saxu_instr_reg, :gd]
  port :clk => [:ex2_saxu_instr_reg, :clk]
  port :rst => [:ex2_saxu_instr_reg, :rst]
  port :tiup => [:ex2_saxu_instr_reg, :act]
  port :func_sl_force => [:ex2_saxu_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_saxu_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_saxu_instr_reg, :d_mode]
  port :sg_0 => [:ex2_saxu_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_saxu_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_saxu_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_saxu_instr_reg, :mpw2_b]
  port :ex2_saxu_instr_reg_scin => [:ex2_saxu_instr_reg, :scin]
  port :ex2_saxu_instr_d => [:ex2_saxu_instr_reg, :din]
  port [:ex2_saxu_instr_reg, :scout] => :ex2_saxu_instr_reg_scout
  port [:ex2_saxu_instr_reg, :dout] => :ex2_saxu_instr_q

  instance :ex2_sdp_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_sdp_instr_reg, :vd]
  port :gnd => [:ex2_sdp_instr_reg, :gd]
  port :clk => [:ex2_sdp_instr_reg, :clk]
  port :rst => [:ex2_sdp_instr_reg, :rst]
  port :tiup => [:ex2_sdp_instr_reg, :act]
  port :func_sl_force => [:ex2_sdp_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_sdp_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_sdp_instr_reg, :d_mode]
  port :sg_0 => [:ex2_sdp_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_sdp_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_sdp_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_sdp_instr_reg, :mpw2_b]
  port :ex2_sdp_instr_reg_scin => [:ex2_sdp_instr_reg, :scin]
  port :ex2_sdp_instr_d => [:ex2_sdp_instr_reg, :din]
  port [:ex2_sdp_instr_reg, :scout] => :ex2_sdp_instr_reg_scout
  port [:ex2_sdp_instr_reg, :dout] => :ex2_sdp_instr_q

  instance :ex2_tgpr_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_tgpr_instr_reg, :vd]
  port :gnd => [:ex2_tgpr_instr_reg, :gd]
  port :clk => [:ex2_tgpr_instr_reg, :clk]
  port :rst => [:ex2_tgpr_instr_reg, :rst]
  port :tiup => [:ex2_tgpr_instr_reg, :act]
  port :func_sl_force => [:ex2_tgpr_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_tgpr_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_tgpr_instr_reg, :d_mode]
  port :sg_0 => [:ex2_tgpr_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_tgpr_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_tgpr_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_tgpr_instr_reg, :mpw2_b]
  port :ex2_tgpr_instr_reg_scin => [:ex2_tgpr_instr_reg, :scin]
  port :ex2_tgpr_instr_d => [:ex2_tgpr_instr_reg, :din]
  port [:ex2_tgpr_instr_reg, :scout] => :ex2_tgpr_instr_reg_scout
  port [:ex2_tgpr_instr_reg, :dout] => :ex2_tgpr_instr_q

  instance :ex2_taxu_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_taxu_instr_reg, :vd]
  port :gnd => [:ex2_taxu_instr_reg, :gd]
  port :clk => [:ex2_taxu_instr_reg, :clk]
  port :rst => [:ex2_taxu_instr_reg, :rst]
  port :tiup => [:ex2_taxu_instr_reg, :act]
  port :func_sl_force => [:ex2_taxu_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_taxu_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_taxu_instr_reg, :d_mode]
  port :sg_0 => [:ex2_taxu_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_taxu_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_taxu_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_taxu_instr_reg, :mpw2_b]
  port :ex2_taxu_instr_reg_scin => [:ex2_taxu_instr_reg, :scin]
  port :ex2_taxu_instr_d => [:ex2_taxu_instr_reg, :din]
  port [:ex2_taxu_instr_reg, :scout] => :ex2_taxu_instr_reg_scout
  port [:ex2_taxu_instr_reg, :dout] => :ex2_taxu_instr_q

  instance :ex2_tdp_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_tdp_instr_reg, :vd]
  port :gnd => [:ex2_tdp_instr_reg, :gd]
  port :clk => [:ex2_tdp_instr_reg, :clk]
  port :rst => [:ex2_tdp_instr_reg, :rst]
  port :tiup => [:ex2_tdp_instr_reg, :act]
  port :func_sl_force => [:ex2_tdp_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_tdp_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_tdp_instr_reg, :d_mode]
  port :sg_0 => [:ex2_tdp_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_tdp_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_tdp_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_tdp_instr_reg, :mpw2_b]
  port :ex2_tdp_instr_reg_scin => [:ex2_tdp_instr_reg, :scin]
  port :ex2_tdp_instr_d => [:ex2_tdp_instr_reg, :din]
  port [:ex2_tdp_instr_reg, :scout] => :ex2_tdp_instr_reg_scout
  port [:ex2_tdp_instr_reg, :dout] => :ex2_tdp_instr_q

  instance :ex3_sgpr_instr_reg, TriRegk23
  port :vdd => [:ex3_sgpr_instr_reg, :vd]
  port :gnd => [:ex3_sgpr_instr_reg, :gd]
  port :clk => [:ex3_sgpr_instr_reg, :clk]
  port :rst => [:ex3_sgpr_instr_reg, :rst]
  port :tiup => [:ex3_sgpr_instr_reg, :act]
  port :func_nsl_force => [:ex3_sgpr_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_sgpr_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_sgpr_instr_reg, :d_mode]
  port :sg_0 => [:ex3_sgpr_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_sgpr_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_sgpr_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_sgpr_instr_reg, :mpw2_b]
  port :ex3_sgpr_instr_reg_scin => [:ex3_sgpr_instr_reg, :scin]
  port :ex3_sgpr_instr_d => [:ex3_sgpr_instr_reg, :din]
  port [:ex3_sgpr_instr_reg, :scout] => :ex3_sgpr_instr_reg_scout
  port [:ex3_sgpr_instr_reg, :dout] => :ex3_sgpr_instr_q

  instance :ex3_saxu_instr_reg, TriRegk23
  port :vdd => [:ex3_saxu_instr_reg, :vd]
  port :gnd => [:ex3_saxu_instr_reg, :gd]
  port :clk => [:ex3_saxu_instr_reg, :clk]
  port :rst => [:ex3_saxu_instr_reg, :rst]
  port :tiup => [:ex3_saxu_instr_reg, :act]
  port :func_nsl_force => [:ex3_saxu_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_saxu_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_saxu_instr_reg, :d_mode]
  port :sg_0 => [:ex3_saxu_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_saxu_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_saxu_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_saxu_instr_reg, :mpw2_b]
  port :ex3_saxu_instr_reg_scin => [:ex3_saxu_instr_reg, :scin]
  port :ex3_saxu_instr_d => [:ex3_saxu_instr_reg, :din]
  port [:ex3_saxu_instr_reg, :scout] => :ex3_saxu_instr_reg_scout
  port [:ex3_saxu_instr_reg, :dout] => :ex3_saxu_instr_q

  instance :ex3_sdp_instr_reg, TriRegk23
  port :vdd => [:ex3_sdp_instr_reg, :vd]
  port :gnd => [:ex3_sdp_instr_reg, :gd]
  port :clk => [:ex3_sdp_instr_reg, :clk]
  port :rst => [:ex3_sdp_instr_reg, :rst]
  port :tiup => [:ex3_sdp_instr_reg, :act]
  port :func_nsl_force => [:ex3_sdp_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_sdp_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_sdp_instr_reg, :d_mode]
  port :sg_0 => [:ex3_sdp_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_sdp_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_sdp_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_sdp_instr_reg, :mpw2_b]
  port :ex3_sdp_instr_reg_scin => [:ex3_sdp_instr_reg, :scin]
  port :ex3_sdp_instr_d => [:ex3_sdp_instr_reg, :din]
  port [:ex3_sdp_instr_reg, :scout] => :ex3_sdp_instr_reg_scout
  port [:ex3_sdp_instr_reg, :dout] => :ex3_sdp_instr_q

  instance :ex3_tgpr_instr_reg, TriRegk23
  port :vdd => [:ex3_tgpr_instr_reg, :vd]
  port :gnd => [:ex3_tgpr_instr_reg, :gd]
  port :clk => [:ex3_tgpr_instr_reg, :clk]
  port :rst => [:ex3_tgpr_instr_reg, :rst]
  port :tiup => [:ex3_tgpr_instr_reg, :act]
  port :func_nsl_force => [:ex3_tgpr_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_tgpr_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_tgpr_instr_reg, :d_mode]
  port :sg_0 => [:ex3_tgpr_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_tgpr_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_tgpr_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_tgpr_instr_reg, :mpw2_b]
  port :ex3_tgpr_instr_reg_scin => [:ex3_tgpr_instr_reg, :scin]
  port :ex3_tgpr_instr_d => [:ex3_tgpr_instr_reg, :din]
  port [:ex3_tgpr_instr_reg, :scout] => :ex3_tgpr_instr_reg_scout
  port [:ex3_tgpr_instr_reg, :dout] => :ex3_tgpr_instr_q

  instance :ex3_taxu_instr_reg, TriRegk23
  port :vdd => [:ex3_taxu_instr_reg, :vd]
  port :gnd => [:ex3_taxu_instr_reg, :gd]
  port :clk => [:ex3_taxu_instr_reg, :clk]
  port :rst => [:ex3_taxu_instr_reg, :rst]
  port :tiup => [:ex3_taxu_instr_reg, :act]
  port :func_nsl_force => [:ex3_taxu_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_taxu_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_taxu_instr_reg, :d_mode]
  port :sg_0 => [:ex3_taxu_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_taxu_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_taxu_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_taxu_instr_reg, :mpw2_b]
  port :ex3_taxu_instr_reg_scin => [:ex3_taxu_instr_reg, :scin]
  port :ex3_taxu_instr_d => [:ex3_taxu_instr_reg, :din]
  port [:ex3_taxu_instr_reg, :scout] => :ex3_taxu_instr_reg_scout
  port [:ex3_taxu_instr_reg, :dout] => :ex3_taxu_instr_q

  instance :ex3_tdp_instr_reg, TriRegk23
  port :vdd => [:ex3_tdp_instr_reg, :vd]
  port :gnd => [:ex3_tdp_instr_reg, :gd]
  port :clk => [:ex3_tdp_instr_reg, :clk]
  port :rst => [:ex3_tdp_instr_reg, :rst]
  port :tiup => [:ex3_tdp_instr_reg, :act]
  port :func_nsl_force => [:ex3_tdp_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_tdp_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_tdp_instr_reg, :d_mode]
  port :sg_0 => [:ex3_tdp_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_tdp_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_tdp_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_tdp_instr_reg, :mpw2_b]
  port :ex3_tdp_instr_reg_scin => [:ex3_tdp_instr_reg, :scin]
  port :ex3_tdp_instr_d => [:ex3_tdp_instr_reg, :din]
  port [:ex3_tdp_instr_reg, :scout] => :ex3_tdp_instr_reg_scout
  port [:ex3_tdp_instr_reg, :dout] => :ex3_tdp_instr_q

  instance :ex4_sgpr_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_sgpr_instr_reg, :vd]
  port :gnd => [:ex4_sgpr_instr_reg, :gd]
  port :clk => [:ex4_sgpr_instr_reg, :clk]
  port :rst => [:ex4_sgpr_instr_reg, :rst]
  port :tiup => [:ex4_sgpr_instr_reg, :act]
  port :func_sl_force => [:ex4_sgpr_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_sgpr_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_sgpr_instr_reg, :d_mode]
  port :sg_0 => [:ex4_sgpr_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_sgpr_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_sgpr_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_sgpr_instr_reg, :mpw2_b]
  port :ex4_sgpr_instr_reg_scin => [:ex4_sgpr_instr_reg, :scin]
  port :ex4_sgpr_instr_d => [:ex4_sgpr_instr_reg, :din]
  port [:ex4_sgpr_instr_reg, :scout] => :ex4_sgpr_instr_reg_scout
  port [:ex4_sgpr_instr_reg, :dout] => :ex4_sgpr_instr_q

  instance :ex4_saxu_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_saxu_instr_reg, :vd]
  port :gnd => [:ex4_saxu_instr_reg, :gd]
  port :clk => [:ex4_saxu_instr_reg, :clk]
  port :rst => [:ex4_saxu_instr_reg, :rst]
  port :tiup => [:ex4_saxu_instr_reg, :act]
  port :func_sl_force => [:ex4_saxu_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_saxu_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_saxu_instr_reg, :d_mode]
  port :sg_0 => [:ex4_saxu_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_saxu_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_saxu_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_saxu_instr_reg, :mpw2_b]
  port :ex4_saxu_instr_reg_scin => [:ex4_saxu_instr_reg, :scin]
  port :ex4_saxu_instr_d => [:ex4_saxu_instr_reg, :din]
  port [:ex4_saxu_instr_reg, :scout] => :ex4_saxu_instr_reg_scout
  port [:ex4_saxu_instr_reg, :dout] => :ex4_saxu_instr_q

  instance :ex4_sdp_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_sdp_instr_reg, :vd]
  port :gnd => [:ex4_sdp_instr_reg, :gd]
  port :clk => [:ex4_sdp_instr_reg, :clk]
  port :rst => [:ex4_sdp_instr_reg, :rst]
  port :tiup => [:ex4_sdp_instr_reg, :act]
  port :func_sl_force => [:ex4_sdp_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_sdp_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_sdp_instr_reg, :d_mode]
  port :sg_0 => [:ex4_sdp_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_sdp_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_sdp_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_sdp_instr_reg, :mpw2_b]
  port :ex4_sdp_instr_reg_scin => [:ex4_sdp_instr_reg, :scin]
  port :ex4_sdp_instr_d => [:ex4_sdp_instr_reg, :din]
  port [:ex4_sdp_instr_reg, :scout] => :ex4_sdp_instr_reg_scout
  port [:ex4_sdp_instr_reg, :dout] => :ex4_sdp_instr_q

  instance :ex4_tgpr_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_tgpr_instr_reg, :vd]
  port :gnd => [:ex4_tgpr_instr_reg, :gd]
  port :clk => [:ex4_tgpr_instr_reg, :clk]
  port :rst => [:ex4_tgpr_instr_reg, :rst]
  port :tiup => [:ex4_tgpr_instr_reg, :act]
  port :func_sl_force => [:ex4_tgpr_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_tgpr_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_tgpr_instr_reg, :d_mode]
  port :sg_0 => [:ex4_tgpr_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_tgpr_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_tgpr_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_tgpr_instr_reg, :mpw2_b]
  port :ex4_tgpr_instr_reg_scin => [:ex4_tgpr_instr_reg, :scin]
  port :ex4_tgpr_instr_d => [:ex4_tgpr_instr_reg, :din]
  port [:ex4_tgpr_instr_reg, :scout] => :ex4_tgpr_instr_reg_scout
  port [:ex4_tgpr_instr_reg, :dout] => :ex4_tgpr_instr_q

  instance :ex4_taxu_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_taxu_instr_reg, :vd]
  port :gnd => [:ex4_taxu_instr_reg, :gd]
  port :clk => [:ex4_taxu_instr_reg, :clk]
  port :rst => [:ex4_taxu_instr_reg, :rst]
  port :tiup => [:ex4_taxu_instr_reg, :act]
  port :func_sl_force => [:ex4_taxu_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_taxu_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_taxu_instr_reg, :d_mode]
  port :sg_0 => [:ex4_taxu_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_taxu_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_taxu_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_taxu_instr_reg, :mpw2_b]
  port :ex4_taxu_instr_reg_scin => [:ex4_taxu_instr_reg, :scin]
  port :ex4_taxu_instr_d => [:ex4_taxu_instr_reg, :din]
  port [:ex4_taxu_instr_reg, :scout] => :ex4_taxu_instr_reg_scout
  port [:ex4_taxu_instr_reg, :dout] => :ex4_taxu_instr_q

  instance :ex4_tdp_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_tdp_instr_reg, :vd]
  port :gnd => [:ex4_tdp_instr_reg, :gd]
  port :clk => [:ex4_tdp_instr_reg, :clk]
  port :rst => [:ex4_tdp_instr_reg, :rst]
  port :tiup => [:ex4_tdp_instr_reg, :act]
  port :func_sl_force => [:ex4_tdp_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_tdp_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_tdp_instr_reg, :d_mode]
  port :sg_0 => [:ex4_tdp_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_tdp_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_tdp_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_tdp_instr_reg, :mpw2_b]
  port :ex4_tdp_instr_reg_scin => [:ex4_tdp_instr_reg, :scin]
  port :ex4_tdp_instr_d => [:ex4_tdp_instr_reg, :din]
  port [:ex4_tdp_instr_reg, :scout] => :ex4_tdp_instr_reg_scout
  port [:ex4_tdp_instr_reg, :dout] => :ex4_tdp_instr_q

  instance :ex5_mftgpr_val_reg, TriRegk23
  port :vdd => [:ex5_mftgpr_val_reg, :vd]
  port :gnd => [:ex5_mftgpr_val_reg, :gd]
  port :clk => [:ex5_mftgpr_val_reg, :clk]
  port :rst => [:ex5_mftgpr_val_reg, :rst]
  port :tiup => [:ex5_mftgpr_val_reg, :act]
  port :func_nsl_force => [:ex5_mftgpr_val_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_mftgpr_val_reg, :thold_b]
  port :d_mode_dc => [:ex5_mftgpr_val_reg, :d_mode]
  port :sg_0 => [:ex5_mftgpr_val_reg, :sg]
  port :delay_lclkr_dc => [:ex5_mftgpr_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_mftgpr_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_mftgpr_val_reg, :mpw2_b]
  port :ex5_mftgpr_val_reg_scin => [:ex5_mftgpr_val_reg, :scin]
  port :ex5_mftgpr_val_d => [:ex5_mftgpr_val_reg, :din]
  port [:ex5_mftgpr_val_reg, :scout] => :ex5_mftgpr_val_reg_scout
  port [:ex5_mftgpr_val_reg, :dout] => :ex5_mftgpr_val_q

  instance :ex4_moveOp_val_reg, TriRlmlatchP
  port :vdd => [:ex4_moveOp_val_reg, :vd]
  port :gnd => [:ex4_moveOp_val_reg, :gd]
  port :clk => [:ex4_moveOp_val_reg, :clk]
  port :rst => [:ex4_moveOp_val_reg, :rst]
  port :tiup => [:ex4_moveOp_val_reg, :act]
  port :func_sl_force => [:ex4_moveOp_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_moveOp_val_reg, :thold_b]
  port :d_mode_dc => [:ex4_moveOp_val_reg, :d_mode]
  port :sg_0 => [:ex4_moveOp_val_reg, :sg]
  port :delay_lclkr_dc => [:ex4_moveOp_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_moveOp_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_moveOp_val_reg, :mpw2_b]
  port :ex4_moveOp_val_reg_scin => [:ex4_moveOp_val_reg, :scin]
  port :ex4_moveOp_val_d => [:ex4_moveOp_val_reg, :din]
  port [:ex4_moveOp_val_reg, :scout] => :ex4_moveOp_val_reg_scout
  port [:ex4_moveOp_val_reg, :dout] => :ex4_moveOp_val_q

  instance :stq6_moveOp_val_reg, TriRlmlatchP
  port :vdd => [:stq6_moveOp_val_reg, :vd]
  port :gnd => [:stq6_moveOp_val_reg, :gd]
  port :clk => [:stq6_moveOp_val_reg, :clk]
  port :rst => [:stq6_moveOp_val_reg, :rst]
  port :tiup => [:stq6_moveOp_val_reg, :act]
  port :func_sl_force => [:stq6_moveOp_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq6_moveOp_val_reg, :thold_b]
  port :d_mode_dc => [:stq6_moveOp_val_reg, :d_mode]
  port :sg_0 => [:stq6_moveOp_val_reg, :sg]
  port :delay_lclkr_dc => [:stq6_moveOp_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq6_moveOp_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq6_moveOp_val_reg, :mpw2_b]
  port :stq6_moveOp_val_reg_scin => [:stq6_moveOp_val_reg, :scin]
  port :stq6_moveOp_val_d => [:stq6_moveOp_val_reg, :din]
  port [:stq6_moveOp_val_reg, :scout] => :stq6_moveOp_val_reg_scout
  port [:stq6_moveOp_val_reg, :dout] => :stq6_moveOp_val_q

  instance :ex3_undef_touch_reg, TriRegk23
  port :vdd => [:ex3_undef_touch_reg, :vd]
  port :gnd => [:ex3_undef_touch_reg, :gd]
  port :clk => [:ex3_undef_touch_reg, :clk]
  port :rst => [:ex3_undef_touch_reg, :rst]
  port :ex2_stg_act_q => [:ex3_undef_touch_reg, :act]
  port :func_nsl_force => [:ex3_undef_touch_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_undef_touch_reg, :thold_b]
  port :d_mode_dc => [:ex3_undef_touch_reg, :d_mode]
  port :sg_0 => [:ex3_undef_touch_reg, :sg]
  port :delay_lclkr_dc => [:ex3_undef_touch_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_undef_touch_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_undef_touch_reg, :mpw2_b]
  port :ex3_undef_touch_reg_scin => [:ex3_undef_touch_reg, :scin]
  port :ex3_undef_touch_d => [:ex3_undef_touch_reg, :din]
  port [:ex3_undef_touch_reg, :scout] => :ex3_undef_touch_reg_scout
  port [:ex3_undef_touch_reg, :dout] => :ex3_undef_touch_q

  instance :ex4_undef_touch_reg, TriRlmlatchP
  port :vdd => [:ex4_undef_touch_reg, :vd]
  port :gnd => [:ex4_undef_touch_reg, :gd]
  port :clk => [:ex4_undef_touch_reg, :clk]
  port :rst => [:ex4_undef_touch_reg, :rst]
  port :ex3_stg_act_q => [:ex4_undef_touch_reg, :act]
  port :func_sl_force => [:ex4_undef_touch_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_undef_touch_reg, :thold_b]
  port :d_mode_dc => [:ex4_undef_touch_reg, :d_mode]
  port :sg_0 => [:ex4_undef_touch_reg, :sg]
  port :delay_lclkr_dc => [:ex4_undef_touch_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_undef_touch_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_undef_touch_reg, :mpw2_b]
  port :ex4_undef_touch_reg_scin => [:ex4_undef_touch_reg, :scin]
  port :ex4_undef_touch_d => [:ex4_undef_touch_reg, :din]
  port [:ex4_undef_touch_reg, :scout] => :ex4_undef_touch_reg_scout
  port [:ex4_undef_touch_reg, :dout] => :ex4_undef_touch_q

  instance :ex4_blkable_touch_reg, TriRlmlatchP
  port :vdd => [:ex4_blkable_touch_reg, :vd]
  port :gnd => [:ex4_blkable_touch_reg, :gd]
  port :clk => [:ex4_blkable_touch_reg, :clk]
  port :rst => [:ex4_blkable_touch_reg, :rst]
  port :ex3_stg_act_q => [:ex4_blkable_touch_reg, :act]
  port :func_sl_force => [:ex4_blkable_touch_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_blkable_touch_reg, :thold_b]
  port :d_mode_dc => [:ex4_blkable_touch_reg, :d_mode]
  port :sg_0 => [:ex4_blkable_touch_reg, :sg]
  port :delay_lclkr_dc => [:ex4_blkable_touch_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_blkable_touch_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_blkable_touch_reg, :mpw2_b]
  port :ex4_blkable_touch_reg_scin => [:ex4_blkable_touch_reg, :scin]
  port :ex4_blkable_touch_d => [:ex4_blkable_touch_reg, :din]
  port [:ex4_blkable_touch_reg, :scout] => :ex4_blkable_touch_reg_scout
  port [:ex4_blkable_touch_reg, :dout] => :ex4_blkable_touch_q

  instance :ex5_blk_touch_reg, TriRlmlatchP
  port :vdd => [:ex5_blk_touch_reg, :vd]
  port :gnd => [:ex5_blk_touch_reg, :gd]
  port :clk => [:ex5_blk_touch_reg, :clk]
  port :rst => [:ex5_blk_touch_reg, :rst]
  port :ex4_stg_act_q => [:ex5_blk_touch_reg, :act]
  port :func_sl_force => [:ex5_blk_touch_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_blk_touch_reg, :thold_b]
  port :d_mode_dc => [:ex5_blk_touch_reg, :d_mode]
  port :sg_0 => [:ex5_blk_touch_reg, :sg]
  port :delay_lclkr_dc => [:ex5_blk_touch_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_blk_touch_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_blk_touch_reg, :mpw2_b]
  port :ex5_blk_touch_reg_scin => [:ex5_blk_touch_reg, :scin]
  port :ex5_blk_touch_d => [:ex5_blk_touch_reg, :din]
  port [:ex5_blk_touch_reg, :scout] => :ex5_blk_touch_reg_scout
  port [:ex5_blk_touch_reg, :dout] => :ex5_blk_touch_q

  instance :ex6_blk_touch_reg, TriRlmlatchP
  port :vdd => [:ex6_blk_touch_reg, :vd]
  port :gnd => [:ex6_blk_touch_reg, :gd]
  port :clk => [:ex6_blk_touch_reg, :clk]
  port :rst => [:ex6_blk_touch_reg, :rst]
  port :ex5_stg_act_q => [:ex6_blk_touch_reg, :act]
  port :func_sl_force => [:ex6_blk_touch_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_blk_touch_reg, :thold_b]
  port :d_mode_dc => [:ex6_blk_touch_reg, :d_mode]
  port :sg_0 => [:ex6_blk_touch_reg, :sg]
  port :delay_lclkr_dc => [:ex6_blk_touch_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_blk_touch_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_blk_touch_reg, :mpw2_b]
  port :ex6_blk_touch_reg_scin => [:ex6_blk_touch_reg, :scin]
  port :ex6_blk_touch_d => [:ex6_blk_touch_reg, :din]
  port [:ex6_blk_touch_reg, :scout] => :ex6_blk_touch_reg_scout
  port [:ex6_blk_touch_reg, :dout] => :ex6_blk_touch_q

  instance :ex3_eff_addr_reg, TriRegk21
  port :vdd => [:ex3_eff_addr_reg, :vd]
  port :gnd => [:ex3_eff_addr_reg, :gd]
  port :clk => [:ex3_eff_addr_reg, :clk]
  port :rst => [:ex3_eff_addr_reg, :rst]
  port :ex2_binv2_stg_act => [:ex3_eff_addr_reg, :act]
  port :func_slp_nsl_force => [:ex3_eff_addr_reg, :force_t]
  port :func_slp_nsl_thold_0_b => [:ex3_eff_addr_reg, :thold_b]
  port :d_mode_dc => [:ex3_eff_addr_reg, :d_mode]
  port :sg_0 => [:ex3_eff_addr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_eff_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_eff_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_eff_addr_reg, :mpw2_b]
  port :ex3_eff_addr_reg_scin => [:ex3_eff_addr_reg, :scin]
  port :ex3_eff_addr_d => [:ex3_eff_addr_reg, :din]
  port [:ex3_eff_addr_reg, :scout] => :ex3_eff_addr_reg_scout
  port [:ex3_eff_addr_reg, :dout] => :ex3_eff_addr_q

  instance :ex4_eff_addr_reg, TriRlmregP
  port :vdd => [:ex4_eff_addr_reg, :vd]
  port :gnd => [:ex4_eff_addr_reg, :gd]
  port :clk => [:ex4_eff_addr_reg, :clk]
  port :rst => [:ex4_eff_addr_reg, :rst]
  port :ex3_binv3_stg_act => [:ex4_eff_addr_reg, :act]
  port :func_slp_sl_force => [:ex4_eff_addr_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:ex4_eff_addr_reg, :thold_b]
  port :d_mode_dc => [:ex4_eff_addr_reg, :d_mode]
  port :sg_0 => [:ex4_eff_addr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_eff_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_eff_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_eff_addr_reg, :mpw2_b]
  port :ex4_eff_addr_reg_scin => [:ex4_eff_addr_reg, :scin]
  port :ex4_eff_addr_d => [:ex4_eff_addr_reg, :din]
  port [:ex4_eff_addr_reg, :scout] => :ex4_eff_addr_reg_scout
  port [:ex4_eff_addr_reg, :dout] => :ex4_eff_addr_q

  instance :ex5_eff_addr_reg, TriRegk21
  port :vdd => [:ex5_eff_addr_reg, :vd]
  port :gnd => [:ex5_eff_addr_reg, :gd]
  port :clk => [:ex5_eff_addr_reg, :clk]
  port :rst => [:ex5_eff_addr_reg, :rst]
  port :ex4_stg_act_q => [:ex5_eff_addr_reg, :act]
  port :func_nsl_force => [:ex5_eff_addr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_eff_addr_reg, :thold_b]
  port :d_mode_dc => [:ex5_eff_addr_reg, :d_mode]
  port :sg_0 => [:ex5_eff_addr_reg, :sg]
  port :delay_lclkr_dc => [:ex5_eff_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_eff_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_eff_addr_reg, :mpw2_b]
  port :ex5_eff_addr_reg_scin => [:ex5_eff_addr_reg, :scin]
  port :ex5_eff_addr_d => [:ex5_eff_addr_reg, :din]
  port [:ex5_eff_addr_reg, :scout] => :ex5_eff_addr_reg_scout
  port [:ex5_eff_addr_reg, :dout] => :ex5_eff_addr_q

  instance :ex3_undef_lockset_reg, TriRegk23
  port :vdd => [:ex3_undef_lockset_reg, :vd]
  port :gnd => [:ex3_undef_lockset_reg, :gd]
  port :clk => [:ex3_undef_lockset_reg, :clk]
  port :rst => [:ex3_undef_lockset_reg, :rst]
  port :tiup => [:ex3_undef_lockset_reg, :act]
  port :func_nsl_force => [:ex3_undef_lockset_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_undef_lockset_reg, :thold_b]
  port :d_mode_dc => [:ex3_undef_lockset_reg, :d_mode]
  port :sg_0 => [:ex3_undef_lockset_reg, :sg]
  port :delay_lclkr_dc => [:ex3_undef_lockset_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_undef_lockset_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_undef_lockset_reg, :mpw2_b]
  port :ex3_undef_lockset_reg_scin => [:ex3_undef_lockset_reg, :scin]
  port :ex3_undef_lockset_d => [:ex3_undef_lockset_reg, :din]
  port [:ex3_undef_lockset_reg, :scout] => :ex3_undef_lockset_reg_scout
  port [:ex3_undef_lockset_reg, :dout] => :ex3_undef_lockset_q

  instance :ex4_undef_lockset_reg, TriRlmlatchP
  port :vdd => [:ex4_undef_lockset_reg, :vd]
  port :gnd => [:ex4_undef_lockset_reg, :gd]
  port :clk => [:ex4_undef_lockset_reg, :clk]
  port :rst => [:ex4_undef_lockset_reg, :rst]
  port :tiup => [:ex4_undef_lockset_reg, :act]
  port :func_sl_force => [:ex4_undef_lockset_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_undef_lockset_reg, :thold_b]
  port :d_mode_dc => [:ex4_undef_lockset_reg, :d_mode]
  port :sg_0 => [:ex4_undef_lockset_reg, :sg]
  port :delay_lclkr_dc => [:ex4_undef_lockset_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_undef_lockset_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_undef_lockset_reg, :mpw2_b]
  port :ex4_undef_lockset_reg_scin => [:ex4_undef_lockset_reg, :scin]
  port :ex4_undef_lockset_d => [:ex4_undef_lockset_reg, :din]
  port [:ex4_undef_lockset_reg, :scout] => :ex4_undef_lockset_reg_scout
  port [:ex4_undef_lockset_reg, :dout] => :ex4_undef_lockset_q

  instance :ex5_unable_2lock_reg, TriRegk23
  port :vdd => [:ex5_unable_2lock_reg, :vd]
  port :gnd => [:ex5_unable_2lock_reg, :gd]
  port :clk => [:ex5_unable_2lock_reg, :clk]
  port :rst => [:ex5_unable_2lock_reg, :rst]
  port :tiup => [:ex5_unable_2lock_reg, :act]
  port :func_nsl_force => [:ex5_unable_2lock_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_unable_2lock_reg, :thold_b]
  port :d_mode_dc => [:ex5_unable_2lock_reg, :d_mode]
  port :sg_0 => [:ex5_unable_2lock_reg, :sg]
  port :delay_lclkr_dc => [:ex5_unable_2lock_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_unable_2lock_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_unable_2lock_reg, :mpw2_b]
  port :ex5_unable_2lock_reg_scin => [:ex5_unable_2lock_reg, :scin]
  port :ex5_unable_2lock_d => [:ex5_unable_2lock_reg, :din]
  port [:ex5_unable_2lock_reg, :scout] => :ex5_unable_2lock_reg_scout
  port [:ex5_unable_2lock_reg, :dout] => :ex5_unable_2lock_q

  instance :ex6_stq5_unable_2lock_reg, TriRlmlatchP
  port :vdd => [:ex6_stq5_unable_2lock_reg, :vd]
  port :gnd => [:ex6_stq5_unable_2lock_reg, :gd]
  port :clk => [:ex6_stq5_unable_2lock_reg, :clk]
  port :rst => [:ex6_stq5_unable_2lock_reg, :rst]
  port :tiup => [:ex6_stq5_unable_2lock_reg, :act]
  port :func_sl_force => [:ex6_stq5_unable_2lock_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_stq5_unable_2lock_reg, :thold_b]
  port :d_mode_dc => [:ex6_stq5_unable_2lock_reg, :d_mode]
  port :sg_0 => [:ex6_stq5_unable_2lock_reg, :sg]
  port :delay_lclkr_dc => [:ex6_stq5_unable_2lock_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_stq5_unable_2lock_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_stq5_unable_2lock_reg, :mpw2_b]
  port :ex6_stq5_unable_2lock_reg_scin => [:ex6_stq5_unable_2lock_reg, :scin]
  port :ex6_stq5_unable_2lock_d => [:ex6_stq5_unable_2lock_reg, :din]
  port [:ex6_stq5_unable_2lock_reg, :scout] => :ex6_stq5_unable_2lock_reg_scout
  port [:ex6_stq5_unable_2lock_reg, :dout] => :ex6_stq5_unable_2lock_q

  instance :ex5_dacrw_cmpr_reg, TriRegk
  port :vdd => [:ex5_dacrw_cmpr_reg, :vd]
  port :gnd => [:ex5_dacrw_cmpr_reg, :gd]
  port :clk => [:ex5_dacrw_cmpr_reg, :clk]
  port :rst => [:ex5_dacrw_cmpr_reg, :rst]
  port :ex4_stg_act_q => [:ex5_dacrw_cmpr_reg, :act]
  port :func_nsl_force => [:ex5_dacrw_cmpr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_dacrw_cmpr_reg, :thold_b]
  port :d_mode_dc => [:ex5_dacrw_cmpr_reg, :d_mode]
  port :sg_0 => [:ex5_dacrw_cmpr_reg, :sg]
  port :delay_lclkr_dc => [:ex5_dacrw_cmpr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_dacrw_cmpr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_dacrw_cmpr_reg, :mpw2_b]
  port :ex5_dacrw_cmpr_reg_scin => [:ex5_dacrw_cmpr_reg, :scin]
  port :ex5_dacrw_cmpr_d => [:ex5_dacrw_cmpr_reg, :din]
  port [:ex5_dacrw_cmpr_reg, :scout] => :ex5_dacrw_cmpr_reg_scout
  port [:ex5_dacrw_cmpr_reg, :dout] => :ex5_dacrw_cmpr_q

  instance :ex6_dacrw_cmpr_reg, TriRlmregP14
  port :vdd => [:ex6_dacrw_cmpr_reg, :vd]
  port :gnd => [:ex6_dacrw_cmpr_reg, :gd]
  port :clk => [:ex6_dacrw_cmpr_reg, :clk]
  port :rst => [:ex6_dacrw_cmpr_reg, :rst]
  port :ex5_stg_act_q => [:ex6_dacrw_cmpr_reg, :act]
  port :func_sl_force => [:ex6_dacrw_cmpr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_dacrw_cmpr_reg, :thold_b]
  port :d_mode_dc => [:ex6_dacrw_cmpr_reg, :d_mode]
  port :sg_0 => [:ex6_dacrw_cmpr_reg, :sg]
  port :delay_lclkr_dc => [:ex6_dacrw_cmpr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_dacrw_cmpr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_dacrw_cmpr_reg, :mpw2_b]
  port :ex6_dacrw_cmpr_reg_scin => [:ex6_dacrw_cmpr_reg, :scin]
  port :ex6_dacrw_cmpr_d => [:ex6_dacrw_cmpr_reg, :din]
  port [:ex6_dacrw_cmpr_reg, :scout] => :ex6_dacrw_cmpr_reg_scout
  port [:ex6_dacrw_cmpr_reg, :dout] => :ex6_dacrw_cmpr_q

  instance :ex3_stq_val_req_reg, TriRegk23
  port :vdd => [:ex3_stq_val_req_reg, :vd]
  port :gnd => [:ex3_stq_val_req_reg, :gd]
  port :clk => [:ex3_stq_val_req_reg, :clk]
  port :rst => [:ex3_stq_val_req_reg, :rst]
  port :tiup => [:ex3_stq_val_req_reg, :act]
  port :func_nsl_force => [:ex3_stq_val_req_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_stq_val_req_reg, :thold_b]
  port :d_mode_dc => [:ex3_stq_val_req_reg, :d_mode]
  port :sg_0 => [:ex3_stq_val_req_reg, :sg]
  port :delay_lclkr_dc => [:ex3_stq_val_req_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_stq_val_req_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_stq_val_req_reg, :mpw2_b]
  port :ex3_stq_val_req_reg_scin => [:ex3_stq_val_req_reg, :scin]
  port :ex3_stq_val_req_d => [:ex3_stq_val_req_reg, :din]
  port [:ex3_stq_val_req_reg, :scout] => :ex3_stq_val_req_reg_scout
  port [:ex3_stq_val_req_reg, :dout] => :ex3_stq_val_req_q

  instance :ex4_stq_val_req_reg, TriRlmlatchP
  port :vdd => [:ex4_stq_val_req_reg, :vd]
  port :gnd => [:ex4_stq_val_req_reg, :gd]
  port :clk => [:ex4_stq_val_req_reg, :clk]
  port :rst => [:ex4_stq_val_req_reg, :rst]
  port :tiup => [:ex4_stq_val_req_reg, :act]
  port :func_sl_force => [:ex4_stq_val_req_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_stq_val_req_reg, :thold_b]
  port :d_mode_dc => [:ex4_stq_val_req_reg, :d_mode]
  port :sg_0 => [:ex4_stq_val_req_reg, :sg]
  port :delay_lclkr_dc => [:ex4_stq_val_req_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_stq_val_req_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_stq_val_req_reg, :mpw2_b]
  port :ex4_stq_val_req_reg_scin => [:ex4_stq_val_req_reg, :scin]
  port :ex4_stq_val_req_d => [:ex4_stq_val_req_reg, :din]
  port [:ex4_stq_val_req_reg, :scout] => :ex4_stq_val_req_reg_scout
  port [:ex4_stq_val_req_reg, :dout] => :ex4_stq_val_req_q

  instance :ex5_load_instr_reg, TriRegk23
  port :vdd => [:ex5_load_instr_reg, :vd]
  port :gnd => [:ex5_load_instr_reg, :gd]
  port :clk => [:ex5_load_instr_reg, :clk]
  port :rst => [:ex5_load_instr_reg, :rst]
  port :ex4_stg_act_q => [:ex5_load_instr_reg, :act]
  port :func_nsl_force => [:ex5_load_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_load_instr_reg, :thold_b]
  port :d_mode_dc => [:ex5_load_instr_reg, :d_mode]
  port :sg_0 => [:ex5_load_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex5_load_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_load_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_load_instr_reg, :mpw2_b]
  port :ex5_load_instr_reg_scin => [:ex5_load_instr_reg, :scin]
  port :ex5_load_instr_d => [:ex5_load_instr_reg, :din]
  port [:ex5_load_instr_reg, :scout] => :ex5_load_instr_reg_scout
  port [:ex5_load_instr_reg, :dout] => :ex5_load_instr_q

  instance :ex2_mword_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_mword_instr_reg, :vd]
  port :gnd => [:ex2_mword_instr_reg, :gd]
  port :clk => [:ex2_mword_instr_reg, :clk]
  port :rst => [:ex2_mword_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_mword_instr_reg, :act]
  port :func_sl_force => [:ex2_mword_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_mword_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_mword_instr_reg, :d_mode]
  port :sg_0 => [:ex2_mword_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_mword_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_mword_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_mword_instr_reg, :mpw2_b]
  port :ex2_mword_instr_reg_scin => [:ex2_mword_instr_reg, :scin]
  port :ex2_mword_instr_d => [:ex2_mword_instr_reg, :din]
  port [:ex2_mword_instr_reg, :scout] => :ex2_mword_instr_reg_scout
  port [:ex2_mword_instr_reg, :dout] => :ex2_mword_instr_q

  instance :ex3_mword_instr_reg, TriRegk23
  port :vdd => [:ex3_mword_instr_reg, :vd]
  port :gnd => [:ex3_mword_instr_reg, :gd]
  port :clk => [:ex3_mword_instr_reg, :clk]
  port :rst => [:ex3_mword_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_mword_instr_reg, :act]
  port :func_nsl_force => [:ex3_mword_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_mword_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_mword_instr_reg, :d_mode]
  port :sg_0 => [:ex3_mword_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_mword_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_mword_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_mword_instr_reg, :mpw2_b]
  port :ex3_mword_instr_reg_scin => [:ex3_mword_instr_reg, :scin]
  port :ex3_mword_instr_d => [:ex3_mword_instr_reg, :din]
  port [:ex3_mword_instr_reg, :scout] => :ex3_mword_instr_reg_scout
  port [:ex3_mword_instr_reg, :dout] => :ex3_mword_instr_q

  instance :stq4_store_miss_reg, TriRlmlatchP
  port :vdd => [:stq4_store_miss_reg, :vd]
  port :gnd => [:stq4_store_miss_reg, :gd]
  port :clk => [:stq4_store_miss_reg, :clk]
  port :rst => [:stq4_store_miss_reg, :rst]
  port :tiup => [:stq4_store_miss_reg, :act]
  port :func_sl_force => [:stq4_store_miss_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_store_miss_reg, :thold_b]
  port :d_mode_dc => [:stq4_store_miss_reg, :d_mode]
  port :sg_0 => [:stq4_store_miss_reg, :sg]
  port :delay_lclkr_dc => [:stq4_store_miss_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_store_miss_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_store_miss_reg, :mpw2_b]
  port :stq4_store_miss_reg_scin => [:stq4_store_miss_reg, :scin]
  port :stq4_store_miss_d => [:stq4_store_miss_reg, :din]
  port [:stq4_store_miss_reg, :scout] => :stq4_store_miss_reg_scout
  port [:stq4_store_miss_reg, :dout] => :stq4_store_miss_q

  instance :ex5_perf_dcbt_reg, TriRegk23
  port :vdd => [:ex5_perf_dcbt_reg, :vd]
  port :gnd => [:ex5_perf_dcbt_reg, :gd]
  port :clk => [:ex5_perf_dcbt_reg, :clk]
  port :rst => [:ex5_perf_dcbt_reg, :rst]
  port :ex4_stg_act_q => [:ex5_perf_dcbt_reg, :act]
  port :func_nsl_force => [:ex5_perf_dcbt_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_perf_dcbt_reg, :thold_b]
  port :d_mode_dc => [:ex5_perf_dcbt_reg, :d_mode]
  port :sg_0 => [:ex5_perf_dcbt_reg, :sg]
  port :delay_lclkr_dc => [:ex5_perf_dcbt_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_perf_dcbt_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_perf_dcbt_reg, :mpw2_b]
  port :ex5_perf_dcbt_reg_scin => [:ex5_perf_dcbt_reg, :scin]
  port :ex5_perf_dcbt_d => [:ex5_perf_dcbt_reg, :din]
  port [:ex5_perf_dcbt_reg, :scout] => :ex5_perf_dcbt_reg_scout
  port [:ex5_perf_dcbt_reg, :dout] => :ex5_perf_dcbt_q

  instance :spr_ccr2_ap_reg, TriRlmlatchP
  port :vdd => [:spr_ccr2_ap_reg, :vd]
  port :gnd => [:spr_ccr2_ap_reg, :gd]
  port :clk => [:spr_ccr2_ap_reg, :clk]
  port :rst => [:spr_ccr2_ap_reg, :rst]
  port :tiup => [:spr_ccr2_ap_reg, :act]
  port :func_sl_force => [:spr_ccr2_ap_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_ccr2_ap_reg, :thold_b]
  port :d_mode_dc => [:spr_ccr2_ap_reg, :d_mode]
  port :sg_0 => [:spr_ccr2_ap_reg, :sg]
  port :delay_lclkr_dc => [:spr_ccr2_ap_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_ccr2_ap_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_ccr2_ap_reg, :mpw2_b]
  port :spr_ccr2_ap_reg_scin => [:spr_ccr2_ap_reg, :scin]
  port :spr_ccr2_ap_d => [:spr_ccr2_ap_reg, :din]
  port [:spr_ccr2_ap_reg, :scout] => :spr_ccr2_ap_reg_scout
  port [:spr_ccr2_ap_reg, :dout] => :spr_ccr2_ap_q

  instance :spr_ccr2_en_trace_reg, TriRlmlatchP
  port :vdd => [:spr_ccr2_en_trace_reg, :vd]
  port :gnd => [:spr_ccr2_en_trace_reg, :gd]
  port :clk => [:spr_ccr2_en_trace_reg, :clk]
  port :rst => [:spr_ccr2_en_trace_reg, :rst]
  port :tiup => [:spr_ccr2_en_trace_reg, :act]
  port :func_sl_force => [:spr_ccr2_en_trace_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_ccr2_en_trace_reg, :thold_b]
  port :d_mode_dc => [:spr_ccr2_en_trace_reg, :d_mode]
  port :sg_0 => [:spr_ccr2_en_trace_reg, :sg]
  port :delay_lclkr_dc => [:spr_ccr2_en_trace_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_ccr2_en_trace_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_ccr2_en_trace_reg, :mpw2_b]
  port :spr_ccr2_en_trace_reg_scin => [:spr_ccr2_en_trace_reg, :scin]
  port :spr_ccr2_en_trace_d => [:spr_ccr2_en_trace_reg, :din]
  port [:spr_ccr2_en_trace_reg, :scout] => :spr_ccr2_en_trace_reg_scout
  port [:spr_ccr2_en_trace_reg, :dout] => :spr_ccr2_en_trace_q

  instance :spr_ccr2_ucode_dis_reg, TriRlmlatchP
  port :vdd => [:spr_ccr2_ucode_dis_reg, :vd]
  port :gnd => [:spr_ccr2_ucode_dis_reg, :gd]
  port :clk => [:spr_ccr2_ucode_dis_reg, :clk]
  port :rst => [:spr_ccr2_ucode_dis_reg, :rst]
  port :tiup => [:spr_ccr2_ucode_dis_reg, :act]
  port :func_sl_force => [:spr_ccr2_ucode_dis_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_ccr2_ucode_dis_reg, :thold_b]
  port :d_mode_dc => [:spr_ccr2_ucode_dis_reg, :d_mode]
  port :sg_0 => [:spr_ccr2_ucode_dis_reg, :sg]
  port :delay_lclkr_dc => [:spr_ccr2_ucode_dis_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_ccr2_ucode_dis_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_ccr2_ucode_dis_reg, :mpw2_b]
  port :spr_ccr2_ucode_dis_reg_scin => [:spr_ccr2_ucode_dis_reg, :scin]
  port :spr_ccr2_ucode_dis_d => [:spr_ccr2_ucode_dis_reg, :din]
  port [:spr_ccr2_ucode_dis_reg, :scout] => :spr_ccr2_ucode_dis_reg_scout
  port [:spr_ccr2_ucode_dis_reg, :dout] => :spr_ccr2_ucode_dis_q

  instance :spr_ccr2_notlb_reg, TriRlmlatchP
  port :vdd => [:spr_ccr2_notlb_reg, :vd]
  port :gnd => [:spr_ccr2_notlb_reg, :gd]
  port :clk => [:spr_ccr2_notlb_reg, :clk]
  port :rst => [:spr_ccr2_notlb_reg, :rst]
  port :tiup => [:spr_ccr2_notlb_reg, :act]
  port :func_sl_force => [:spr_ccr2_notlb_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_ccr2_notlb_reg, :thold_b]
  port :d_mode_dc => [:spr_ccr2_notlb_reg, :d_mode]
  port :sg_0 => [:spr_ccr2_notlb_reg, :sg]
  port :delay_lclkr_dc => [:spr_ccr2_notlb_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_ccr2_notlb_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_ccr2_notlb_reg, :mpw2_b]
  port :spr_ccr2_notlb_reg_scin => [:spr_ccr2_notlb_reg, :scin]
  port :spr_ccr2_notlb_d => [:spr_ccr2_notlb_reg, :din]
  port [:spr_ccr2_notlb_reg, :scout] => :spr_ccr2_notlb_reg_scout
  port [:spr_ccr2_notlb_reg, :dout] => :spr_ccr2_notlb_q

  instance :clkg_ctl_override_reg, TriRlmlatchP
  port :vdd => [:clkg_ctl_override_reg, :vd]
  port :gnd => [:clkg_ctl_override_reg, :gd]
  port :clk => [:clkg_ctl_override_reg, :clk]
  port :rst => [:clkg_ctl_override_reg, :rst]
  port :tiup => [:clkg_ctl_override_reg, :act]
  port :func_sl_force => [:clkg_ctl_override_reg, :force_t]
  port :func_sl_thold_0_b => [:clkg_ctl_override_reg, :thold_b]
  port :d_mode_dc => [:clkg_ctl_override_reg, :d_mode]
  port :sg_0 => [:clkg_ctl_override_reg, :sg]
  port :delay_lclkr_dc => [:clkg_ctl_override_reg, :delay_lclkr]
  port :mpw1_dc_b => [:clkg_ctl_override_reg, :mpw1_b]
  port :mpw2_dc_b => [:clkg_ctl_override_reg, :mpw2_b]
  port :clkg_ctl_override_reg_scin => [:clkg_ctl_override_reg, :scin]
  port :clkg_ctl_override_d => [:clkg_ctl_override_reg, :din]
  port [:clkg_ctl_override_reg, :scout] => :clkg_ctl_override_reg_scout
  port [:clkg_ctl_override_reg, :dout] => :clkg_ctl_override_q

  instance :spr_xucr0_wlk_reg, TriRlmlatchP
  port :vdd => [:spr_xucr0_wlk_reg, :vd]
  port :gnd => [:spr_xucr0_wlk_reg, :gd]
  port :clk => [:spr_xucr0_wlk_reg, :clk]
  port :rst => [:spr_xucr0_wlk_reg, :rst]
  port :tiup => [:spr_xucr0_wlk_reg, :act]
  port :func_sl_force => [:spr_xucr0_wlk_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_xucr0_wlk_reg, :thold_b]
  port :d_mode_dc => [:spr_xucr0_wlk_reg, :d_mode]
  port :sg_0 => [:spr_xucr0_wlk_reg, :sg]
  port :delay_lclkr_dc => [:spr_xucr0_wlk_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xucr0_wlk_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_xucr0_wlk_reg, :mpw2_b]
  port :spr_xucr0_wlk_reg_scin => [:spr_xucr0_wlk_reg, :scin]
  port :spr_xucr0_wlk_d => [:spr_xucr0_wlk_reg, :din]
  port [:spr_xucr0_wlk_reg, :scout] => :spr_xucr0_wlk_reg_scout
  port [:spr_xucr0_wlk_reg, :dout] => :spr_xucr0_wlk_q

  instance :spr_xucr0_mbar_ack_reg, TriRlmlatchP
  port :vdd => [:spr_xucr0_mbar_ack_reg, :vd]
  port :gnd => [:spr_xucr0_mbar_ack_reg, :gd]
  port :clk => [:spr_xucr0_mbar_ack_reg, :clk]
  port :rst => [:spr_xucr0_mbar_ack_reg, :rst]
  port :tiup => [:spr_xucr0_mbar_ack_reg, :act]
  port :func_sl_force => [:spr_xucr0_mbar_ack_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_xucr0_mbar_ack_reg, :thold_b]
  port :d_mode_dc => [:spr_xucr0_mbar_ack_reg, :d_mode]
  port :sg_0 => [:spr_xucr0_mbar_ack_reg, :sg]
  port :delay_lclkr_dc => [:spr_xucr0_mbar_ack_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xucr0_mbar_ack_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_xucr0_mbar_ack_reg, :mpw2_b]
  port :spr_xucr0_mbar_ack_reg_scin => [:spr_xucr0_mbar_ack_reg, :scin]
  port :spr_xucr0_mbar_ack_d => [:spr_xucr0_mbar_ack_reg, :din]
  port [:spr_xucr0_mbar_ack_reg, :scout] => :spr_xucr0_mbar_ack_reg_scout
  port [:spr_xucr0_mbar_ack_reg, :dout] => :spr_xucr0_mbar_ack_q

  instance :spr_xucr0_tlbsync_reg, TriRlmlatchP
  port :vdd => [:spr_xucr0_tlbsync_reg, :vd]
  port :gnd => [:spr_xucr0_tlbsync_reg, :gd]
  port :clk => [:spr_xucr0_tlbsync_reg, :clk]
  port :rst => [:spr_xucr0_tlbsync_reg, :rst]
  port :tiup => [:spr_xucr0_tlbsync_reg, :act]
  port :func_sl_force => [:spr_xucr0_tlbsync_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_xucr0_tlbsync_reg, :thold_b]
  port :d_mode_dc => [:spr_xucr0_tlbsync_reg, :d_mode]
  port :sg_0 => [:spr_xucr0_tlbsync_reg, :sg]
  port :delay_lclkr_dc => [:spr_xucr0_tlbsync_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xucr0_tlbsync_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_xucr0_tlbsync_reg, :mpw2_b]
  port :spr_xucr0_tlbsync_reg_scin => [:spr_xucr0_tlbsync_reg, :scin]
  port :spr_xucr0_tlbsync_d => [:spr_xucr0_tlbsync_reg, :din]
  port [:spr_xucr0_tlbsync_reg, :scout] => :spr_xucr0_tlbsync_reg_scout
  port [:spr_xucr0_tlbsync_reg, :dout] => :spr_xucr0_tlbsync_q

  instance :spr_xucr0_dcdis_reg, TriRlmlatchP
  port :vdd => [:spr_xucr0_dcdis_reg, :vd]
  port :gnd => [:spr_xucr0_dcdis_reg, :gd]
  port :clk => [:spr_xucr0_dcdis_reg, :clk]
  port :rst => [:spr_xucr0_dcdis_reg, :rst]
  port :tiup => [:spr_xucr0_dcdis_reg, :act]
  port :func_sl_force => [:spr_xucr0_dcdis_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_xucr0_dcdis_reg, :thold_b]
  port :d_mode_dc => [:spr_xucr0_dcdis_reg, :d_mode]
  port :sg_0 => [:spr_xucr0_dcdis_reg, :sg]
  port :delay_lclkr_dc => [:spr_xucr0_dcdis_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xucr0_dcdis_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_xucr0_dcdis_reg, :mpw2_b]
  port :spr_xucr0_dcdis_reg_scin => [:spr_xucr0_dcdis_reg, :scin]
  port :spr_xucr0_dcdis_d => [:spr_xucr0_dcdis_reg, :din]
  port [:spr_xucr0_dcdis_reg, :scout] => :spr_xucr0_dcdis_reg_scout
  port [:spr_xucr0_dcdis_reg, :dout] => :spr_xucr0_dcdis_q

  instance :spr_xucr0_aflsta_reg, TriRlmlatchP
  port :vdd => [:spr_xucr0_aflsta_reg, :vd]
  port :gnd => [:spr_xucr0_aflsta_reg, :gd]
  port :clk => [:spr_xucr0_aflsta_reg, :clk]
  port :rst => [:spr_xucr0_aflsta_reg, :rst]
  port :tiup => [:spr_xucr0_aflsta_reg, :act]
  port :func_sl_force => [:spr_xucr0_aflsta_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_xucr0_aflsta_reg, :thold_b]
  port :d_mode_dc => [:spr_xucr0_aflsta_reg, :d_mode]
  port :sg_0 => [:spr_xucr0_aflsta_reg, :sg]
  port :delay_lclkr_dc => [:spr_xucr0_aflsta_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xucr0_aflsta_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_xucr0_aflsta_reg, :mpw2_b]
  port :spr_xucr0_aflsta_reg_scin => [:spr_xucr0_aflsta_reg, :scin]
  port :spr_xucr0_aflsta_d => [:spr_xucr0_aflsta_reg, :din]
  port [:spr_xucr0_aflsta_reg, :scout] => :spr_xucr0_aflsta_reg_scout
  port [:spr_xucr0_aflsta_reg, :dout] => :spr_xucr0_aflsta_q

  instance :spr_xucr0_flsta_reg, TriRlmlatchP
  port :vdd => [:spr_xucr0_flsta_reg, :vd]
  port :gnd => [:spr_xucr0_flsta_reg, :gd]
  port :clk => [:spr_xucr0_flsta_reg, :clk]
  port :rst => [:spr_xucr0_flsta_reg, :rst]
  port :tiup => [:spr_xucr0_flsta_reg, :act]
  port :func_sl_force => [:spr_xucr0_flsta_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_xucr0_flsta_reg, :thold_b]
  port :d_mode_dc => [:spr_xucr0_flsta_reg, :d_mode]
  port :sg_0 => [:spr_xucr0_flsta_reg, :sg]
  port :delay_lclkr_dc => [:spr_xucr0_flsta_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xucr0_flsta_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_xucr0_flsta_reg, :mpw2_b]
  port :spr_xucr0_flsta_reg_scin => [:spr_xucr0_flsta_reg, :scin]
  port :spr_xucr0_flsta_d => [:spr_xucr0_flsta_reg, :din]
  port [:spr_xucr0_flsta_reg, :scout] => :spr_xucr0_flsta_reg_scout
  port [:spr_xucr0_flsta_reg, :dout] => :spr_xucr0_flsta_q

  instance :spr_xucr0_mddp_reg, TriRlmlatchP
  port :vdd => [:spr_xucr0_mddp_reg, :vd]
  port :gnd => [:spr_xucr0_mddp_reg, :gd]
  port :clk => [:spr_xucr0_mddp_reg, :clk]
  port :rst => [:spr_xucr0_mddp_reg, :rst]
  port :tiup => [:spr_xucr0_mddp_reg, :act]
  port :func_sl_force => [:spr_xucr0_mddp_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_xucr0_mddp_reg, :thold_b]
  port :d_mode_dc => [:spr_xucr0_mddp_reg, :d_mode]
  port :sg_0 => [:spr_xucr0_mddp_reg, :sg]
  port :delay_lclkr_dc => [:spr_xucr0_mddp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xucr0_mddp_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_xucr0_mddp_reg, :mpw2_b]
  port :spr_xucr0_mddp_reg_scin => [:spr_xucr0_mddp_reg, :scin]
  port :spr_xucr0_mddp_d => [:spr_xucr0_mddp_reg, :din]
  port [:spr_xucr0_mddp_reg, :scout] => :spr_xucr0_mddp_reg_scout
  port [:spr_xucr0_mddp_reg, :dout] => :spr_xucr0_mddp_q

  instance :spr_xucr0_mdcp_reg, TriRlmlatchP
  port :vdd => [:spr_xucr0_mdcp_reg, :vd]
  port :gnd => [:spr_xucr0_mdcp_reg, :gd]
  port :clk => [:spr_xucr0_mdcp_reg, :clk]
  port :rst => [:spr_xucr0_mdcp_reg, :rst]
  port :tiup => [:spr_xucr0_mdcp_reg, :act]
  port :func_sl_force => [:spr_xucr0_mdcp_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_xucr0_mdcp_reg, :thold_b]
  port :d_mode_dc => [:spr_xucr0_mdcp_reg, :d_mode]
  port :sg_0 => [:spr_xucr0_mdcp_reg, :sg]
  port :delay_lclkr_dc => [:spr_xucr0_mdcp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xucr0_mdcp_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_xucr0_mdcp_reg, :mpw2_b]
  port :spr_xucr0_mdcp_reg_scin => [:spr_xucr0_mdcp_reg, :scin]
  port :spr_xucr0_mdcp_d => [:spr_xucr0_mdcp_reg, :din]
  port [:spr_xucr0_mdcp_reg, :scout] => :spr_xucr0_mdcp_reg_scout
  port [:spr_xucr0_mdcp_reg, :dout] => :spr_xucr0_mdcp_q

  instance :spr_xucr4_mmu_mchk_reg, TriRlmlatchP
  port :vdd => [:spr_xucr4_mmu_mchk_reg, :vd]
  port :gnd => [:spr_xucr4_mmu_mchk_reg, :gd]
  port :clk => [:spr_xucr4_mmu_mchk_reg, :clk]
  port :rst => [:spr_xucr4_mmu_mchk_reg, :rst]
  port :tiup => [:spr_xucr4_mmu_mchk_reg, :act]
  port :func_sl_force => [:spr_xucr4_mmu_mchk_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_xucr4_mmu_mchk_reg, :thold_b]
  port :d_mode_dc => [:spr_xucr4_mmu_mchk_reg, :d_mode]
  port :sg_0 => [:spr_xucr4_mmu_mchk_reg, :sg]
  port :delay_lclkr_dc => [:spr_xucr4_mmu_mchk_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xucr4_mmu_mchk_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_xucr4_mmu_mchk_reg, :mpw2_b]
  port :spr_xucr4_mmu_mchk_reg_scin => [:spr_xucr4_mmu_mchk_reg, :scin]
  port :spr_xucr4_mmu_mchk_d => [:spr_xucr4_mmu_mchk_reg, :din]
  port [:spr_xucr4_mmu_mchk_reg, :scout] => :spr_xucr4_mmu_mchk_reg_scout
  port [:spr_xucr4_mmu_mchk_reg, :dout] => :spr_xucr4_mmu_mchk_q

  instance :spr_xucr4_mddmh_reg, TriRlmlatchP
  port :vdd => [:spr_xucr4_mddmh_reg, :vd]
  port :gnd => [:spr_xucr4_mddmh_reg, :gd]
  port :clk => [:spr_xucr4_mddmh_reg, :clk]
  port :rst => [:spr_xucr4_mddmh_reg, :rst]
  port :tiup => [:spr_xucr4_mddmh_reg, :act]
  port :func_sl_force => [:spr_xucr4_mddmh_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_xucr4_mddmh_reg, :thold_b]
  port :d_mode_dc => [:spr_xucr4_mddmh_reg, :d_mode]
  port :sg_0 => [:spr_xucr4_mddmh_reg, :sg]
  port :delay_lclkr_dc => [:spr_xucr4_mddmh_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xucr4_mddmh_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_xucr4_mddmh_reg, :mpw2_b]
  port :spr_xucr4_mddmh_reg_scin => [:spr_xucr4_mddmh_reg, :scin]
  port :spr_xucr4_mddmh_d => [:spr_xucr4_mddmh_reg, :din]
  port [:spr_xucr4_mddmh_reg, :scout] => :spr_xucr4_mddmh_reg_scout
  port [:spr_xucr4_mddmh_reg, :dout] => :spr_xucr4_mddmh_q

  instance :spr_xucr0_en_trace_um_reg, TriRlmregP29
  port :vdd => [:spr_xucr0_en_trace_um_reg, :vd]
  port :gnd => [:spr_xucr0_en_trace_um_reg, :gd]
  port :clk => [:spr_xucr0_en_trace_um_reg, :clk]
  port :rst => [:spr_xucr0_en_trace_um_reg, :rst]
  port :tiup => [:spr_xucr0_en_trace_um_reg, :act]
  port :func_sl_force => [:spr_xucr0_en_trace_um_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_xucr0_en_trace_um_reg, :thold_b]
  port :d_mode_dc => [:spr_xucr0_en_trace_um_reg, :d_mode]
  port :sg_0 => [:spr_xucr0_en_trace_um_reg, :sg]
  port :delay_lclkr_dc => [:spr_xucr0_en_trace_um_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xucr0_en_trace_um_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_xucr0_en_trace_um_reg, :mpw2_b]
  port :spr_xucr0_en_trace_um_reg_scin => [:spr_xucr0_en_trace_um_reg, :scin]
  port :spr_xucr0_en_trace_um_d => [:spr_xucr0_en_trace_um_reg, :din]
  port [:spr_xucr0_en_trace_um_reg, :scout] => :spr_xucr0_en_trace_um_reg_scout
  port [:spr_xucr0_en_trace_um_reg, :dout] => :spr_xucr0_en_trace_um_q

  instance :ex1_lsu_64bit_mode_reg, TriRegk23
  port :vdd => [:ex1_lsu_64bit_mode_reg, :vd]
  port :gnd => [:ex1_lsu_64bit_mode_reg, :gd]
  port :clk => [:ex1_lsu_64bit_mode_reg, :clk]
  port :rst => [:ex1_lsu_64bit_mode_reg, :rst]
  port :tiup => [:ex1_lsu_64bit_mode_reg, :act]
  port :func_nsl_force => [:ex1_lsu_64bit_mode_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex1_lsu_64bit_mode_reg, :thold_b]
  port :d_mode_dc => [:ex1_lsu_64bit_mode_reg, :d_mode]
  port :sg_0 => [:ex1_lsu_64bit_mode_reg, :sg]
  port :delay_lclkr_dc => [:ex1_lsu_64bit_mode_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_lsu_64bit_mode_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex1_lsu_64bit_mode_reg, :mpw2_b]
  port :ex1_lsu_64bit_mode_reg_scin => [:ex1_lsu_64bit_mode_reg, :scin]
  port :ex1_lsu_64bit_mode_d => [:ex1_lsu_64bit_mode_reg, :din]
  port [:ex1_lsu_64bit_mode_reg, :scout] => :ex1_lsu_64bit_mode_reg_scout
  port [:ex1_lsu_64bit_mode_reg, :dout] => :ex1_lsu_64bit_mode_q

  instance :ex2_lsu_64bit_agen_reg, TriRlmlatchP
  port :vdd => [:ex2_lsu_64bit_agen_reg, :vd]
  port :gnd => [:ex2_lsu_64bit_agen_reg, :gd]
  port :clk => [:ex2_lsu_64bit_agen_reg, :clk]
  port :rst => [:ex2_lsu_64bit_agen_reg, :rst]
  port :tiup => [:ex2_lsu_64bit_agen_reg, :act]
  port :func_slp_sl_force => [:ex2_lsu_64bit_agen_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:ex2_lsu_64bit_agen_reg, :thold_b]
  port :d_mode_dc => [:ex2_lsu_64bit_agen_reg, :d_mode]
  port :sg_0 => [:ex2_lsu_64bit_agen_reg, :sg]
  port :delay_lclkr_dc => [:ex2_lsu_64bit_agen_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_lsu_64bit_agen_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_lsu_64bit_agen_reg, :mpw2_b]
  port :ex2_lsu_64bit_agen_reg_scin => [:ex2_lsu_64bit_agen_reg, :scin]
  port :ex2_lsu_64bit_agen_d => [:ex2_lsu_64bit_agen_reg, :din]
  port [:ex2_lsu_64bit_agen_reg, :scout] => :ex2_lsu_64bit_agen_reg_scout
  port [:ex2_lsu_64bit_agen_reg, :dout] => :ex2_lsu_64bit_agen_q

  instance :ex3_lsu_64bit_agen_reg, TriRegk23
  port :vdd => [:ex3_lsu_64bit_agen_reg, :vd]
  port :gnd => [:ex3_lsu_64bit_agen_reg, :gd]
  port :clk => [:ex3_lsu_64bit_agen_reg, :clk]
  port :rst => [:ex3_lsu_64bit_agen_reg, :rst]
  port :tiup => [:ex3_lsu_64bit_agen_reg, :act]
  port :func_nsl_force => [:ex3_lsu_64bit_agen_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_lsu_64bit_agen_reg, :thold_b]
  port :d_mode_dc => [:ex3_lsu_64bit_agen_reg, :d_mode]
  port :sg_0 => [:ex3_lsu_64bit_agen_reg, :sg]
  port :delay_lclkr_dc => [:ex3_lsu_64bit_agen_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_lsu_64bit_agen_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_lsu_64bit_agen_reg, :mpw2_b]
  port :ex3_lsu_64bit_agen_reg_scin => [:ex3_lsu_64bit_agen_reg, :scin]
  port :ex3_lsu_64bit_agen_d => [:ex3_lsu_64bit_agen_reg, :din]
  port [:ex3_lsu_64bit_agen_reg, :scout] => :ex3_lsu_64bit_agen_reg_scout
  port [:ex3_lsu_64bit_agen_reg, :dout] => :ex3_lsu_64bit_agen_q

  instance :ex4_lsu_64bit_agen_reg, TriRlmlatchP
  port :vdd => [:ex4_lsu_64bit_agen_reg, :vd]
  port :gnd => [:ex4_lsu_64bit_agen_reg, :gd]
  port :clk => [:ex4_lsu_64bit_agen_reg, :clk]
  port :rst => [:ex4_lsu_64bit_agen_reg, :rst]
  port :tiup => [:ex4_lsu_64bit_agen_reg, :act]
  port :func_slp_sl_force => [:ex4_lsu_64bit_agen_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:ex4_lsu_64bit_agen_reg, :thold_b]
  port :d_mode_dc => [:ex4_lsu_64bit_agen_reg, :d_mode]
  port :sg_0 => [:ex4_lsu_64bit_agen_reg, :sg]
  port :delay_lclkr_dc => [:ex4_lsu_64bit_agen_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_lsu_64bit_agen_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_lsu_64bit_agen_reg, :mpw2_b]
  port :ex4_lsu_64bit_agen_reg_scin => [:ex4_lsu_64bit_agen_reg, :scin]
  port :ex4_lsu_64bit_agen_d => [:ex4_lsu_64bit_agen_reg, :din]
  port [:ex4_lsu_64bit_agen_reg, :scout] => :ex4_lsu_64bit_agen_reg_scout
  port [:ex4_lsu_64bit_agen_reg, :dout] => :ex4_lsu_64bit_agen_q

  instance :ex4_local_dcbf_reg, TriRlmlatchP
  port :vdd => [:ex4_local_dcbf_reg, :vd]
  port :gnd => [:ex4_local_dcbf_reg, :gd]
  port :clk => [:ex4_local_dcbf_reg, :clk]
  port :rst => [:ex4_local_dcbf_reg, :rst]
  port :ex3_stg_act_q => [:ex4_local_dcbf_reg, :act]
  port :func_sl_force => [:ex4_local_dcbf_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_local_dcbf_reg, :thold_b]
  port :d_mode_dc => [:ex4_local_dcbf_reg, :d_mode]
  port :sg_0 => [:ex4_local_dcbf_reg, :sg]
  port :delay_lclkr_dc => [:ex4_local_dcbf_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_local_dcbf_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_local_dcbf_reg, :mpw2_b]
  port :ex4_local_dcbf_reg_scin => [:ex4_local_dcbf_reg, :scin]
  port :ex4_local_dcbf_d => [:ex4_local_dcbf_reg, :din]
  port [:ex4_local_dcbf_reg, :scout] => :ex4_local_dcbf_reg_scout
  port [:ex4_local_dcbf_reg, :dout] => :ex4_local_dcbf_q

  instance :ex2_msgsnd_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_msgsnd_instr_reg, :vd]
  port :gnd => [:ex2_msgsnd_instr_reg, :gd]
  port :clk => [:ex2_msgsnd_instr_reg, :clk]
  port :rst => [:ex2_msgsnd_instr_reg, :rst]
  port :tiup => [:ex2_msgsnd_instr_reg, :act]
  port :func_sl_force => [:ex2_msgsnd_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_msgsnd_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_msgsnd_instr_reg, :d_mode]
  port :sg_0 => [:ex2_msgsnd_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_msgsnd_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_msgsnd_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_msgsnd_instr_reg, :mpw2_b]
  port :ex2_msgsnd_instr_reg_scin => [:ex2_msgsnd_instr_reg, :scin]
  port :ex2_msgsnd_instr_d => [:ex2_msgsnd_instr_reg, :din]
  port [:ex2_msgsnd_instr_reg, :scout] => :ex2_msgsnd_instr_reg_scout
  port [:ex2_msgsnd_instr_reg, :dout] => :ex2_msgsnd_instr_q

  instance :ex3_msgsnd_instr_reg, TriRegk23
  port :vdd => [:ex3_msgsnd_instr_reg, :vd]
  port :gnd => [:ex3_msgsnd_instr_reg, :gd]
  port :clk => [:ex3_msgsnd_instr_reg, :clk]
  port :rst => [:ex3_msgsnd_instr_reg, :rst]
  port :tiup => [:ex3_msgsnd_instr_reg, :act]
  port :func_nsl_force => [:ex3_msgsnd_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_msgsnd_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_msgsnd_instr_reg, :d_mode]
  port :sg_0 => [:ex3_msgsnd_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_msgsnd_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_msgsnd_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_msgsnd_instr_reg, :mpw2_b]
  port :ex3_msgsnd_instr_reg_scin => [:ex3_msgsnd_instr_reg, :scin]
  port :ex3_msgsnd_instr_d => [:ex3_msgsnd_instr_reg, :din]
  port [:ex3_msgsnd_instr_reg, :scout] => :ex3_msgsnd_instr_reg_scout
  port [:ex3_msgsnd_instr_reg, :dout] => :ex3_msgsnd_instr_q

  instance :ex4_msgsnd_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_msgsnd_instr_reg, :vd]
  port :gnd => [:ex4_msgsnd_instr_reg, :gd]
  port :clk => [:ex4_msgsnd_instr_reg, :clk]
  port :rst => [:ex4_msgsnd_instr_reg, :rst]
  port :tiup => [:ex4_msgsnd_instr_reg, :act]
  port :func_sl_force => [:ex4_msgsnd_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_msgsnd_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_msgsnd_instr_reg, :d_mode]
  port :sg_0 => [:ex4_msgsnd_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_msgsnd_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_msgsnd_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_msgsnd_instr_reg, :mpw2_b]
  port :ex4_msgsnd_instr_reg_scin => [:ex4_msgsnd_instr_reg, :scin]
  port :ex4_msgsnd_instr_d => [:ex4_msgsnd_instr_reg, :din]
  port [:ex4_msgsnd_instr_reg, :scout] => :ex4_msgsnd_instr_reg_scout
  port [:ex4_msgsnd_instr_reg, :dout] => :ex4_msgsnd_instr_q

  instance :ex4_load_type_reg, TriRlmlatchP
  port :vdd => [:ex4_load_type_reg, :vd]
  port :gnd => [:ex4_load_type_reg, :gd]
  port :clk => [:ex4_load_type_reg, :clk]
  port :rst => [:ex4_load_type_reg, :rst]
  port :ex3_stg_act_q => [:ex4_load_type_reg, :act]
  port :func_sl_force => [:ex4_load_type_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_load_type_reg, :thold_b]
  port :d_mode_dc => [:ex4_load_type_reg, :d_mode]
  port :sg_0 => [:ex4_load_type_reg, :sg]
  port :delay_lclkr_dc => [:ex4_load_type_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_load_type_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_load_type_reg, :mpw2_b]
  port :ex4_load_type_reg_scin => [:ex4_load_type_reg, :scin]
  port :ex4_load_type_d => [:ex4_load_type_reg, :din]
  port [:ex4_load_type_reg, :scout] => :ex4_load_type_reg_scout
  port [:ex4_load_type_reg, :dout] => :ex4_load_type_q

  instance :ex4_gath_load_reg, TriRlmlatchP
  port :vdd => [:ex4_gath_load_reg, :vd]
  port :gnd => [:ex4_gath_load_reg, :gd]
  port :clk => [:ex4_gath_load_reg, :clk]
  port :rst => [:ex4_gath_load_reg, :rst]
  port :ex3_stg_act_q => [:ex4_gath_load_reg, :act]
  port :func_sl_force => [:ex4_gath_load_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_gath_load_reg, :thold_b]
  port :d_mode_dc => [:ex4_gath_load_reg, :d_mode]
  port :sg_0 => [:ex4_gath_load_reg, :sg]
  port :delay_lclkr_dc => [:ex4_gath_load_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_gath_load_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_gath_load_reg, :mpw2_b]
  port :ex4_gath_load_reg_scin => [:ex4_gath_load_reg, :scin]
  port :ex4_gath_load_d => [:ex4_gath_load_reg, :din]
  port [:ex4_gath_load_reg, :scout] => :ex4_gath_load_reg_scout
  port [:ex4_gath_load_reg, :dout] => :ex4_gath_load_q

  instance :ex4_l2load_type_reg, TriRlmlatchP
  port :vdd => [:ex4_l2load_type_reg, :vd]
  port :gnd => [:ex4_l2load_type_reg, :gd]
  port :clk => [:ex4_l2load_type_reg, :clk]
  port :rst => [:ex4_l2load_type_reg, :rst]
  port :ex3_stg_act_q => [:ex4_l2load_type_reg, :act]
  port :func_sl_force => [:ex4_l2load_type_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_l2load_type_reg, :thold_b]
  port :d_mode_dc => [:ex4_l2load_type_reg, :d_mode]
  port :sg_0 => [:ex4_l2load_type_reg, :sg]
  port :delay_lclkr_dc => [:ex4_l2load_type_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_l2load_type_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_l2load_type_reg, :mpw2_b]
  port :ex4_l2load_type_reg_scin => [:ex4_l2load_type_reg, :scin]
  port :ex4_l2load_type_d => [:ex4_l2load_type_reg, :din]
  port [:ex4_l2load_type_reg, :scout] => :ex4_l2load_type_reg_scout
  port [:ex4_l2load_type_reg, :dout] => :ex4_l2load_type_q

  instance :ex5_lq_wren_reg, TriRegk23
  port :vdd => [:ex5_lq_wren_reg, :vd]
  port :gnd => [:ex5_lq_wren_reg, :gd]
  port :clk => [:ex5_lq_wren_reg, :clk]
  port :rst => [:ex5_lq_wren_reg, :rst]
  port :tiup => [:ex5_lq_wren_reg, :act]
  port :func_nsl_force => [:ex5_lq_wren_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_lq_wren_reg, :thold_b]
  port :d_mode_dc => [:ex5_lq_wren_reg, :d_mode]
  port :sg_0 => [:ex5_lq_wren_reg, :sg]
  port :delay_lclkr_dc => [:ex5_lq_wren_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_lq_wren_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_lq_wren_reg, :mpw2_b]
  port :ex5_lq_wren_reg_scin => [:ex5_lq_wren_reg, :scin]
  port :ex5_lq_wren_d => [:ex5_lq_wren_reg, :din]
  port [:ex5_lq_wren_reg, :scout] => :ex5_lq_wren_reg_scout
  port [:ex5_lq_wren_reg, :dout] => :ex5_lq_wren_q

  instance :ex6_lq_wren_reg, TriRlmlatchP
  port :vdd => [:ex6_lq_wren_reg, :vd]
  port :gnd => [:ex6_lq_wren_reg, :gd]
  port :clk => [:ex6_lq_wren_reg, :clk]
  port :rst => [:ex6_lq_wren_reg, :rst]
  port :tiup => [:ex6_lq_wren_reg, :act]
  port :func_sl_force => [:ex6_lq_wren_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_lq_wren_reg, :thold_b]
  port :d_mode_dc => [:ex6_lq_wren_reg, :d_mode]
  port :sg_0 => [:ex6_lq_wren_reg, :sg]
  port :delay_lclkr_dc => [:ex6_lq_wren_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_lq_wren_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_lq_wren_reg, :mpw2_b]
  port :ex6_lq_wren_reg_scin => [:ex6_lq_wren_reg, :scin]
  port :ex6_lq_wren_d => [:ex6_lq_wren_reg, :din]
  port [:ex6_lq_wren_reg, :scout] => :ex6_lq_wren_reg_scout
  port [:ex6_lq_wren_reg, :dout] => :ex6_lq_wren_q

  instance :ex2_ldawx_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_ldawx_instr_reg, :vd]
  port :gnd => [:ex2_ldawx_instr_reg, :gd]
  port :clk => [:ex2_ldawx_instr_reg, :clk]
  port :rst => [:ex2_ldawx_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_ldawx_instr_reg, :act]
  port :func_sl_force => [:ex2_ldawx_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_ldawx_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_ldawx_instr_reg, :d_mode]
  port :sg_0 => [:ex2_ldawx_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_ldawx_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ldawx_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ldawx_instr_reg, :mpw2_b]
  port :ex2_ldawx_instr_reg_scin => [:ex2_ldawx_instr_reg, :scin]
  port :ex2_ldawx_instr_d => [:ex2_ldawx_instr_reg, :din]
  port [:ex2_ldawx_instr_reg, :scout] => :ex2_ldawx_instr_reg_scout
  port [:ex2_ldawx_instr_reg, :dout] => :ex2_ldawx_instr_q

  instance :ex3_ldawx_instr_reg, TriRegk23
  port :vdd => [:ex3_ldawx_instr_reg, :vd]
  port :gnd => [:ex3_ldawx_instr_reg, :gd]
  port :clk => [:ex3_ldawx_instr_reg, :clk]
  port :rst => [:ex3_ldawx_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_ldawx_instr_reg, :act]
  port :func_nsl_force => [:ex3_ldawx_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_ldawx_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_ldawx_instr_reg, :d_mode]
  port :sg_0 => [:ex3_ldawx_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_ldawx_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_ldawx_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_ldawx_instr_reg, :mpw2_b]
  port :ex3_ldawx_instr_reg_scin => [:ex3_ldawx_instr_reg, :scin]
  port :ex3_ldawx_instr_d => [:ex3_ldawx_instr_reg, :din]
  port [:ex3_ldawx_instr_reg, :scout] => :ex3_ldawx_instr_reg_scout
  port [:ex3_ldawx_instr_reg, :dout] => :ex3_ldawx_instr_q

  instance :ex4_ldawx_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_ldawx_instr_reg, :vd]
  port :gnd => [:ex4_ldawx_instr_reg, :gd]
  port :clk => [:ex4_ldawx_instr_reg, :clk]
  port :rst => [:ex4_ldawx_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_ldawx_instr_reg, :act]
  port :func_sl_force => [:ex4_ldawx_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_ldawx_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_ldawx_instr_reg, :d_mode]
  port :sg_0 => [:ex4_ldawx_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_ldawx_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_ldawx_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_ldawx_instr_reg, :mpw2_b]
  port :ex4_ldawx_instr_reg_scin => [:ex4_ldawx_instr_reg, :scin]
  port :ex4_ldawx_instr_d => [:ex4_ldawx_instr_reg, :din]
  port [:ex4_ldawx_instr_reg, :scout] => :ex4_ldawx_instr_reg_scout
  port [:ex4_ldawx_instr_reg, :dout] => :ex4_ldawx_instr_q

  instance :ex5_ldawx_instr_reg, TriRegk23
  port :vdd => [:ex5_ldawx_instr_reg, :vd]
  port :gnd => [:ex5_ldawx_instr_reg, :gd]
  port :clk => [:ex5_ldawx_instr_reg, :clk]
  port :rst => [:ex5_ldawx_instr_reg, :rst]
  port :ex4_stg_act_q => [:ex5_ldawx_instr_reg, :act]
  port :func_nsl_force => [:ex5_ldawx_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_ldawx_instr_reg, :thold_b]
  port :d_mode_dc => [:ex5_ldawx_instr_reg, :d_mode]
  port :sg_0 => [:ex5_ldawx_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex5_ldawx_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_ldawx_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_ldawx_instr_reg, :mpw2_b]
  port :ex5_ldawx_instr_reg_scin => [:ex5_ldawx_instr_reg, :scin]
  port :ex5_ldawx_instr_d => [:ex5_ldawx_instr_reg, :din]
  port [:ex5_ldawx_instr_reg, :scout] => :ex5_ldawx_instr_reg_scout
  port [:ex5_ldawx_instr_reg, :dout] => :ex5_ldawx_instr_q

  instance :ex2_wclr_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_wclr_instr_reg, :vd]
  port :gnd => [:ex2_wclr_instr_reg, :gd]
  port :clk => [:ex2_wclr_instr_reg, :clk]
  port :rst => [:ex2_wclr_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_wclr_instr_reg, :act]
  port :func_sl_force => [:ex2_wclr_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_wclr_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_wclr_instr_reg, :d_mode]
  port :sg_0 => [:ex2_wclr_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_wclr_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_wclr_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_wclr_instr_reg, :mpw2_b]
  port :ex2_wclr_instr_reg_scin => [:ex2_wclr_instr_reg, :scin]
  port :ex2_wclr_instr_d => [:ex2_wclr_instr_reg, :din]
  port [:ex2_wclr_instr_reg, :scout] => :ex2_wclr_instr_reg_scout
  port [:ex2_wclr_instr_reg, :dout] => :ex2_wclr_instr_q

  instance :ex3_wclr_instr_reg, TriRegk23
  port :vdd => [:ex3_wclr_instr_reg, :vd]
  port :gnd => [:ex3_wclr_instr_reg, :gd]
  port :clk => [:ex3_wclr_instr_reg, :clk]
  port :rst => [:ex3_wclr_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_wclr_instr_reg, :act]
  port :func_nsl_force => [:ex3_wclr_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_wclr_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_wclr_instr_reg, :d_mode]
  port :sg_0 => [:ex3_wclr_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_wclr_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_wclr_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_wclr_instr_reg, :mpw2_b]
  port :ex3_wclr_instr_reg_scin => [:ex3_wclr_instr_reg, :scin]
  port :ex3_wclr_instr_d => [:ex3_wclr_instr_reg, :din]
  port [:ex3_wclr_instr_reg, :scout] => :ex3_wclr_instr_reg_scout
  port [:ex3_wclr_instr_reg, :dout] => :ex3_wclr_instr_q

  instance :ex4_wclr_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_wclr_instr_reg, :vd]
  port :gnd => [:ex4_wclr_instr_reg, :gd]
  port :clk => [:ex4_wclr_instr_reg, :clk]
  port :rst => [:ex4_wclr_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_wclr_instr_reg, :act]
  port :func_sl_force => [:ex4_wclr_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_wclr_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_wclr_instr_reg, :d_mode]
  port :sg_0 => [:ex4_wclr_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_wclr_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_wclr_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_wclr_instr_reg, :mpw2_b]
  port :ex4_wclr_instr_reg_scin => [:ex4_wclr_instr_reg, :scin]
  port :ex4_wclr_instr_d => [:ex4_wclr_instr_reg, :din]
  port [:ex4_wclr_instr_reg, :scout] => :ex4_wclr_instr_reg_scout
  port [:ex4_wclr_instr_reg, :dout] => :ex4_wclr_instr_q

  instance :ex4_opsize_enc_reg, TriRlmregP22
  port :vdd => [:ex4_opsize_enc_reg, :vd]
  port :gnd => [:ex4_opsize_enc_reg, :gd]
  port :clk => [:ex4_opsize_enc_reg, :clk]
  port :rst => [:ex4_opsize_enc_reg, :rst]
  port :ex3_stg_act_q => [:ex4_opsize_enc_reg, :act]
  port :func_sl_force => [:ex4_opsize_enc_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_opsize_enc_reg, :thold_b]
  port :d_mode_dc => [:ex4_opsize_enc_reg, :d_mode]
  port :sg_0 => [:ex4_opsize_enc_reg, :sg]
  port :delay_lclkr_dc => [:ex4_opsize_enc_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_opsize_enc_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_opsize_enc_reg, :mpw2_b]
  port :ex4_opsize_enc_reg_scin => [:ex4_opsize_enc_reg, :scin]
  port :ex4_opsize_enc_d => [:ex4_opsize_enc_reg, :din]
  port [:ex4_opsize_enc_reg, :scout] => :ex4_opsize_enc_reg_scout
  port [:ex4_opsize_enc_reg, :dout] => :ex4_opsize_enc_q

  instance :ex5_opsize_enc_reg, TriRegk217
  port :vdd => [:ex5_opsize_enc_reg, :vd]
  port :gnd => [:ex5_opsize_enc_reg, :gd]
  port :clk => [:ex5_opsize_enc_reg, :clk]
  port :rst => [:ex5_opsize_enc_reg, :rst]
  port :ex4_stg_act_q => [:ex5_opsize_enc_reg, :act]
  port :func_nsl_force => [:ex5_opsize_enc_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_opsize_enc_reg, :thold_b]
  port :d_mode_dc => [:ex5_opsize_enc_reg, :d_mode]
  port :sg_0 => [:ex5_opsize_enc_reg, :sg]
  port :delay_lclkr_dc => [:ex5_opsize_enc_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_opsize_enc_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_opsize_enc_reg, :mpw2_b]
  port :ex5_opsize_enc_reg_scin => [:ex5_opsize_enc_reg, :scin]
  port :ex5_opsize_enc_d => [:ex5_opsize_enc_reg, :din]
  port [:ex5_opsize_enc_reg, :scout] => :ex5_opsize_enc_reg_scout
  port [:ex5_opsize_enc_reg, :dout] => :ex5_opsize_enc_q

  instance :ex2_itag_reg, TriRlmregP31
  port :vdd => [:ex2_itag_reg, :vd]
  port :gnd => [:ex2_itag_reg, :gd]
  port :clk => [:ex2_itag_reg, :clk]
  port :rst => [:ex2_itag_reg, :rst]
  port :ex1_instr_act => [:ex2_itag_reg, :act]
  port :func_sl_force => [:ex2_itag_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_itag_reg, :thold_b]
  port :d_mode_dc => [:ex2_itag_reg, :d_mode]
  port :sg_0 => [:ex2_itag_reg, :sg]
  port :delay_lclkr_dc => [:ex2_itag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_itag_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_itag_reg, :mpw2_b]
  port :ex2_itag_reg_scin => [:ex2_itag_reg, :scin]
  port :ex2_itag_d => [:ex2_itag_reg, :din]
  port [:ex2_itag_reg, :scout] => :ex2_itag_reg_scout
  port [:ex2_itag_reg, :dout] => :ex2_itag_q

  instance :ex3_itag_reg, TriRegk219
  port :vdd => [:ex3_itag_reg, :vd]
  port :gnd => [:ex3_itag_reg, :gd]
  port :clk => [:ex3_itag_reg, :clk]
  port :rst => [:ex3_itag_reg, :rst]
  port :ex2_stg_act_q => [:ex3_itag_reg, :act]
  port :func_nsl_force => [:ex3_itag_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_itag_reg, :thold_b]
  port :d_mode_dc => [:ex3_itag_reg, :d_mode]
  port :sg_0 => [:ex3_itag_reg, :sg]
  port :delay_lclkr_dc => [:ex3_itag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_itag_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_itag_reg, :mpw2_b]
  port :ex3_itag_reg_scin => [:ex3_itag_reg, :scin]
  port :ex3_itag_d => [:ex3_itag_reg, :din]
  port [:ex3_itag_reg, :scout] => :ex3_itag_reg_scout
  port [:ex3_itag_reg, :dout] => :ex3_itag_q

  instance :ex4_itag_reg, TriRlmregP31
  port :vdd => [:ex4_itag_reg, :vd]
  port :gnd => [:ex4_itag_reg, :gd]
  port :clk => [:ex4_itag_reg, :clk]
  port :rst => [:ex4_itag_reg, :rst]
  port :ex3_stg_act_q => [:ex4_itag_reg, :act]
  port :func_sl_force => [:ex4_itag_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_itag_reg, :thold_b]
  port :d_mode_dc => [:ex4_itag_reg, :d_mode]
  port :sg_0 => [:ex4_itag_reg, :sg]
  port :delay_lclkr_dc => [:ex4_itag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_itag_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_itag_reg, :mpw2_b]
  port :ex4_itag_reg_scin => [:ex4_itag_reg, :scin]
  port :ex4_itag_d => [:ex4_itag_reg, :din]
  port [:ex4_itag_reg, :scout] => :ex4_itag_reg_scout
  port [:ex4_itag_reg, :dout] => :ex4_itag_q

  instance :ex5_itag_reg, TriRegk219
  port :vdd => [:ex5_itag_reg, :vd]
  port :gnd => [:ex5_itag_reg, :gd]
  port :clk => [:ex5_itag_reg, :clk]
  port :rst => [:ex5_itag_reg, :rst]
  port :ex4_stg_act_q => [:ex5_itag_reg, :act]
  port :func_nsl_force => [:ex5_itag_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_itag_reg, :thold_b]
  port :d_mode_dc => [:ex5_itag_reg, :d_mode]
  port :sg_0 => [:ex5_itag_reg, :sg]
  port :delay_lclkr_dc => [:ex5_itag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_itag_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_itag_reg, :mpw2_b]
  port :ex5_itag_reg_scin => [:ex5_itag_reg, :scin]
  port :ex5_itag_d => [:ex5_itag_reg, :din]
  port [:ex5_itag_reg, :scout] => :ex5_itag_reg_scout
  port [:ex5_itag_reg, :dout] => :ex5_itag_q

  instance :ex6_itag_reg, TriRlmregP31
  port :vdd => [:ex6_itag_reg, :vd]
  port :gnd => [:ex6_itag_reg, :gd]
  port :clk => [:ex6_itag_reg, :clk]
  port :rst => [:ex6_itag_reg, :rst]
  port :ex5_stg_act_q => [:ex6_itag_reg, :act]
  port :func_sl_force => [:ex6_itag_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_itag_reg, :thold_b]
  port :d_mode_dc => [:ex6_itag_reg, :d_mode]
  port :sg_0 => [:ex6_itag_reg, :sg]
  port :delay_lclkr_dc => [:ex6_itag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_itag_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_itag_reg, :mpw2_b]
  port :ex6_itag_reg_scin => [:ex6_itag_reg, :scin]
  port :ex6_itag_d => [:ex6_itag_reg, :din]
  port [:ex6_itag_reg, :scout] => :ex6_itag_reg_scout
  port [:ex6_itag_reg, :dout] => :ex6_itag_q

  instance :ex5_drop_rel_reg, TriRegk23
  port :vdd => [:ex5_drop_rel_reg, :vd]
  port :gnd => [:ex5_drop_rel_reg, :gd]
  port :clk => [:ex5_drop_rel_reg, :clk]
  port :rst => [:ex5_drop_rel_reg, :rst]
  port :ex4_stg_act_q => [:ex5_drop_rel_reg, :act]
  port :func_nsl_force => [:ex5_drop_rel_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_drop_rel_reg, :thold_b]
  port :d_mode_dc => [:ex5_drop_rel_reg, :d_mode]
  port :sg_0 => [:ex5_drop_rel_reg, :sg]
  port :delay_lclkr_dc => [:ex5_drop_rel_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_drop_rel_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_drop_rel_reg, :mpw2_b]
  port :ex5_drop_rel_reg_scin => [:ex5_drop_rel_reg, :scin]
  port :ex5_drop_rel_d => [:ex5_drop_rel_reg, :din]
  port [:ex5_drop_rel_reg, :scout] => :ex5_drop_rel_reg_scout
  port [:ex5_drop_rel_reg, :dout] => :ex5_drop_rel_q

  instance :ex2_icswx_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_icswx_instr_reg, :vd]
  port :gnd => [:ex2_icswx_instr_reg, :gd]
  port :clk => [:ex2_icswx_instr_reg, :clk]
  port :rst => [:ex2_icswx_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_icswx_instr_reg, :act]
  port :func_sl_force => [:ex2_icswx_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_icswx_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_icswx_instr_reg, :d_mode]
  port :sg_0 => [:ex2_icswx_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_icswx_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_icswx_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_icswx_instr_reg, :mpw2_b]
  port :ex2_icswx_instr_reg_scin => [:ex2_icswx_instr_reg, :scin]
  port :ex2_icswx_instr_d => [:ex2_icswx_instr_reg, :din]
  port [:ex2_icswx_instr_reg, :scout] => :ex2_icswx_instr_reg_scout
  port [:ex2_icswx_instr_reg, :dout] => :ex2_icswx_instr_q

  instance :ex3_icswx_instr_reg, TriRegk23
  port :vdd => [:ex3_icswx_instr_reg, :vd]
  port :gnd => [:ex3_icswx_instr_reg, :gd]
  port :clk => [:ex3_icswx_instr_reg, :clk]
  port :rst => [:ex3_icswx_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_icswx_instr_reg, :act]
  port :func_nsl_force => [:ex3_icswx_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_icswx_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_icswx_instr_reg, :d_mode]
  port :sg_0 => [:ex3_icswx_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_icswx_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_icswx_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_icswx_instr_reg, :mpw2_b]
  port :ex3_icswx_instr_reg_scin => [:ex3_icswx_instr_reg, :scin]
  port :ex3_icswx_instr_d => [:ex3_icswx_instr_reg, :din]
  port [:ex3_icswx_instr_reg, :scout] => :ex3_icswx_instr_reg_scout
  port [:ex3_icswx_instr_reg, :dout] => :ex3_icswx_instr_q

  instance :ex4_icswx_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_icswx_instr_reg, :vd]
  port :gnd => [:ex4_icswx_instr_reg, :gd]
  port :clk => [:ex4_icswx_instr_reg, :clk]
  port :rst => [:ex4_icswx_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_icswx_instr_reg, :act]
  port :func_sl_force => [:ex4_icswx_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_icswx_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_icswx_instr_reg, :d_mode]
  port :sg_0 => [:ex4_icswx_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_icswx_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_icswx_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_icswx_instr_reg, :mpw2_b]
  port :ex4_icswx_instr_reg_scin => [:ex4_icswx_instr_reg, :scin]
  port :ex4_icswx_instr_d => [:ex4_icswx_instr_reg, :din]
  port [:ex4_icswx_instr_reg, :scout] => :ex4_icswx_instr_reg_scout
  port [:ex4_icswx_instr_reg, :dout] => :ex4_icswx_instr_q

  instance :ex2_icswxdot_instr_reg, TriRlmlatchP
  port :vdd => [:ex2_icswxdot_instr_reg, :vd]
  port :gnd => [:ex2_icswxdot_instr_reg, :gd]
  port :clk => [:ex2_icswxdot_instr_reg, :clk]
  port :rst => [:ex2_icswxdot_instr_reg, :rst]
  port :ex1_instr_act => [:ex2_icswxdot_instr_reg, :act]
  port :func_sl_force => [:ex2_icswxdot_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_icswxdot_instr_reg, :thold_b]
  port :d_mode_dc => [:ex2_icswxdot_instr_reg, :d_mode]
  port :sg_0 => [:ex2_icswxdot_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex2_icswxdot_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_icswxdot_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_icswxdot_instr_reg, :mpw2_b]
  port :ex2_icswxdot_instr_reg_scin => [:ex2_icswxdot_instr_reg, :scin]
  port :ex2_icswxdot_instr_d => [:ex2_icswxdot_instr_reg, :din]
  port [:ex2_icswxdot_instr_reg, :scout] => :ex2_icswxdot_instr_reg_scout
  port [:ex2_icswxdot_instr_reg, :dout] => :ex2_icswxdot_instr_q

  instance :ex3_icswxdot_instr_reg, TriRegk23
  port :vdd => [:ex3_icswxdot_instr_reg, :vd]
  port :gnd => [:ex3_icswxdot_instr_reg, :gd]
  port :clk => [:ex3_icswxdot_instr_reg, :clk]
  port :rst => [:ex3_icswxdot_instr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_icswxdot_instr_reg, :act]
  port :func_nsl_force => [:ex3_icswxdot_instr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_icswxdot_instr_reg, :thold_b]
  port :d_mode_dc => [:ex3_icswxdot_instr_reg, :d_mode]
  port :sg_0 => [:ex3_icswxdot_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_icswxdot_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_icswxdot_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_icswxdot_instr_reg, :mpw2_b]
  port :ex3_icswxdot_instr_reg_scin => [:ex3_icswxdot_instr_reg, :scin]
  port :ex3_icswxdot_instr_d => [:ex3_icswxdot_instr_reg, :din]
  port [:ex3_icswxdot_instr_reg, :scout] => :ex3_icswxdot_instr_reg_scout
  port [:ex3_icswxdot_instr_reg, :dout] => :ex3_icswxdot_instr_q

  instance :ex4_icswxdot_instr_reg, TriRlmlatchP
  port :vdd => [:ex4_icswxdot_instr_reg, :vd]
  port :gnd => [:ex4_icswxdot_instr_reg, :gd]
  port :clk => [:ex4_icswxdot_instr_reg, :clk]
  port :rst => [:ex4_icswxdot_instr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_icswxdot_instr_reg, :act]
  port :func_sl_force => [:ex4_icswxdot_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_icswxdot_instr_reg, :thold_b]
  port :d_mode_dc => [:ex4_icswxdot_instr_reg, :d_mode]
  port :sg_0 => [:ex4_icswxdot_instr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_icswxdot_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_icswxdot_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_icswxdot_instr_reg, :mpw2_b]
  port :ex4_icswxdot_instr_reg_scin => [:ex4_icswxdot_instr_reg, :scin]
  port :ex4_icswxdot_instr_d => [:ex4_icswxdot_instr_reg, :din]
  port [:ex4_icswxdot_instr_reg, :scout] => :ex4_icswxdot_instr_reg_scout
  port [:ex4_icswxdot_instr_reg, :dout] => :ex4_icswxdot_instr_q

  instance :ex2_icswx_epid_reg, TriRlmlatchP
  port :vdd => [:ex2_icswx_epid_reg, :vd]
  port :gnd => [:ex2_icswx_epid_reg, :gd]
  port :clk => [:ex2_icswx_epid_reg, :clk]
  port :rst => [:ex2_icswx_epid_reg, :rst]
  port :ex1_instr_act => [:ex2_icswx_epid_reg, :act]
  port :func_sl_force => [:ex2_icswx_epid_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_icswx_epid_reg, :thold_b]
  port :d_mode_dc => [:ex2_icswx_epid_reg, :d_mode]
  port :sg_0 => [:ex2_icswx_epid_reg, :sg]
  port :delay_lclkr_dc => [:ex2_icswx_epid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_icswx_epid_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_icswx_epid_reg, :mpw2_b]
  port :ex2_icswx_epid_reg_scin => [:ex2_icswx_epid_reg, :scin]
  port :ex2_icswx_epid_d => [:ex2_icswx_epid_reg, :din]
  port [:ex2_icswx_epid_reg, :scout] => :ex2_icswx_epid_reg_scout
  port [:ex2_icswx_epid_reg, :dout] => :ex2_icswx_epid_q

  instance :ex3_icswx_epid_reg, TriRegk23
  port :vdd => [:ex3_icswx_epid_reg, :vd]
  port :gnd => [:ex3_icswx_epid_reg, :gd]
  port :clk => [:ex3_icswx_epid_reg, :clk]
  port :rst => [:ex3_icswx_epid_reg, :rst]
  port :ex2_stg_act_q => [:ex3_icswx_epid_reg, :act]
  port :func_nsl_force => [:ex3_icswx_epid_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_icswx_epid_reg, :thold_b]
  port :d_mode_dc => [:ex3_icswx_epid_reg, :d_mode]
  port :sg_0 => [:ex3_icswx_epid_reg, :sg]
  port :delay_lclkr_dc => [:ex3_icswx_epid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_icswx_epid_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_icswx_epid_reg, :mpw2_b]
  port :ex3_icswx_epid_reg_scin => [:ex3_icswx_epid_reg, :scin]
  port :ex3_icswx_epid_d => [:ex3_icswx_epid_reg, :din]
  port [:ex3_icswx_epid_reg, :scout] => :ex3_icswx_epid_reg_scout
  port [:ex3_icswx_epid_reg, :dout] => :ex3_icswx_epid_q

  instance :ex4_icswx_epid_reg, TriRlmlatchP
  port :vdd => [:ex4_icswx_epid_reg, :vd]
  port :gnd => [:ex4_icswx_epid_reg, :gd]
  port :clk => [:ex4_icswx_epid_reg, :clk]
  port :rst => [:ex4_icswx_epid_reg, :rst]
  port :ex3_stg_act_q => [:ex4_icswx_epid_reg, :act]
  port :func_sl_force => [:ex4_icswx_epid_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_icswx_epid_reg, :thold_b]
  port :d_mode_dc => [:ex4_icswx_epid_reg, :d_mode]
  port :sg_0 => [:ex4_icswx_epid_reg, :sg]
  port :delay_lclkr_dc => [:ex4_icswx_epid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_icswx_epid_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_icswx_epid_reg, :mpw2_b]
  port :ex4_icswx_epid_reg_scin => [:ex4_icswx_epid_reg, :scin]
  port :ex4_icswx_epid_d => [:ex4_icswx_epid_reg, :din]
  port [:ex4_icswx_epid_reg, :scout] => :ex4_icswx_epid_reg_scout
  port [:ex4_icswx_epid_reg, :dout] => :ex4_icswx_epid_q

  instance :ex5_icswx_epid_reg, TriRegk23
  port :vdd => [:ex5_icswx_epid_reg, :vd]
  port :gnd => [:ex5_icswx_epid_reg, :gd]
  port :clk => [:ex5_icswx_epid_reg, :clk]
  port :rst => [:ex5_icswx_epid_reg, :rst]
  port :ex4_stg_act_q => [:ex5_icswx_epid_reg, :act]
  port :func_nsl_force => [:ex5_icswx_epid_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_icswx_epid_reg, :thold_b]
  port :d_mode_dc => [:ex5_icswx_epid_reg, :d_mode]
  port :sg_0 => [:ex5_icswx_epid_reg, :sg]
  port :delay_lclkr_dc => [:ex5_icswx_epid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_icswx_epid_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_icswx_epid_reg, :mpw2_b]
  port :ex5_icswx_epid_reg_scin => [:ex5_icswx_epid_reg, :scin]
  port :ex5_icswx_epid_d => [:ex5_icswx_epid_reg, :din]
  port [:ex5_icswx_epid_reg, :scout] => :ex5_icswx_epid_reg_scout
  port [:ex5_icswx_epid_reg, :dout] => :ex5_icswx_epid_q

  instance :ex4_c_inh_drop_op_reg, TriRlmlatchP
  port :vdd => [:ex4_c_inh_drop_op_reg, :vd]
  port :gnd => [:ex4_c_inh_drop_op_reg, :gd]
  port :clk => [:ex4_c_inh_drop_op_reg, :clk]
  port :rst => [:ex4_c_inh_drop_op_reg, :rst]
  port :ex3_stg_act_q => [:ex4_c_inh_drop_op_reg, :act]
  port :func_sl_force => [:ex4_c_inh_drop_op_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_c_inh_drop_op_reg, :thold_b]
  port :d_mode_dc => [:ex4_c_inh_drop_op_reg, :d_mode]
  port :sg_0 => [:ex4_c_inh_drop_op_reg, :sg]
  port :delay_lclkr_dc => [:ex4_c_inh_drop_op_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_c_inh_drop_op_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_c_inh_drop_op_reg, :mpw2_b]
  port :ex4_c_inh_drop_op_reg_scin => [:ex4_c_inh_drop_op_reg, :scin]
  port :ex4_c_inh_drop_op_d => [:ex4_c_inh_drop_op_reg, :din]
  port [:ex4_c_inh_drop_op_reg, :scout] => :ex4_c_inh_drop_op_reg_scout
  port [:ex4_c_inh_drop_op_reg, :dout] => :ex4_c_inh_drop_op_q

  instance :rel2_axu_wren_reg, TriRlmlatchP
  port :vdd => [:rel2_axu_wren_reg, :vd]
  port :gnd => [:rel2_axu_wren_reg, :gd]
  port :clk => [:rel2_axu_wren_reg, :clk]
  port :rst => [:rel2_axu_wren_reg, :rst]
  port :tiup => [:rel2_axu_wren_reg, :act]
  port :func_sl_force => [:rel2_axu_wren_reg, :force_t]
  port :func_sl_thold_0_b => [:rel2_axu_wren_reg, :thold_b]
  port :d_mode_dc => [:rel2_axu_wren_reg, :d_mode]
  port :sg_0 => [:rel2_axu_wren_reg, :sg]
  port :delay_lclkr_dc => [:rel2_axu_wren_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel2_axu_wren_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel2_axu_wren_reg, :mpw2_b]
  port :rel2_axu_wren_reg_scin => [:rel2_axu_wren_reg, :scin]
  port :rel2_axu_wren_d => [:rel2_axu_wren_reg, :din]
  port [:rel2_axu_wren_reg, :scout] => :rel2_axu_wren_reg_scout
  port [:rel2_axu_wren_reg, :dout] => :rel2_axu_wren_q

  instance :stq2_axu_val_reg, TriRlmlatchP
  port :vdd => [:stq2_axu_val_reg, :vd]
  port :gnd => [:stq2_axu_val_reg, :gd]
  port :clk => [:stq2_axu_val_reg, :clk]
  port :rst => [:stq2_axu_val_reg, :rst]
  port :stq1_stg_act => [:stq2_axu_val_reg, :act]
  port :func_sl_force => [:stq2_axu_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_axu_val_reg, :thold_b]
  port :d_mode_dc => [:stq2_axu_val_reg, :d_mode]
  port :sg_0 => [:stq2_axu_val_reg, :sg]
  port :delay_lclkr_dc => [:stq2_axu_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_axu_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_axu_val_reg, :mpw2_b]
  port :stq2_axu_val_reg_scin => [:stq2_axu_val_reg, :scin]
  port :stq2_axu_val_d => [:stq2_axu_val_reg, :din]
  port [:stq2_axu_val_reg, :scout] => :stq2_axu_val_reg_scout
  port [:stq2_axu_val_reg, :dout] => :stq2_axu_val_q

  instance :stq3_axu_val_reg, TriRegk23
  port :vdd => [:stq3_axu_val_reg, :vd]
  port :gnd => [:stq3_axu_val_reg, :gd]
  port :clk => [:stq3_axu_val_reg, :clk]
  port :rst => [:stq3_axu_val_reg, :rst]
  port :stq2_stg_act_q => [:stq3_axu_val_reg, :act]
  port :func_nsl_force => [:stq3_axu_val_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq3_axu_val_reg, :thold_b]
  port :d_mode_dc => [:stq3_axu_val_reg, :d_mode]
  port :sg_0 => [:stq3_axu_val_reg, :sg]
  port :delay_lclkr_dc => [:stq3_axu_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_axu_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_axu_val_reg, :mpw2_b]
  port :stq3_axu_val_reg_scin => [:stq3_axu_val_reg, :scin]
  port :stq3_axu_val_d => [:stq3_axu_val_reg, :din]
  port [:stq3_axu_val_reg, :scout] => :stq3_axu_val_reg_scout
  port [:stq3_axu_val_reg, :dout] => :stq3_axu_val_q

  instance :stq4_axu_val_reg, TriRlmlatchP
  port :vdd => [:stq4_axu_val_reg, :vd]
  port :gnd => [:stq4_axu_val_reg, :gd]
  port :clk => [:stq4_axu_val_reg, :clk]
  port :rst => [:stq4_axu_val_reg, :rst]
  port :stq3_stg_act_q => [:stq4_axu_val_reg, :act]
  port :func_sl_force => [:stq4_axu_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_axu_val_reg, :thold_b]
  port :d_mode_dc => [:stq4_axu_val_reg, :d_mode]
  port :sg_0 => [:stq4_axu_val_reg, :sg]
  port :delay_lclkr_dc => [:stq4_axu_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_axu_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_axu_val_reg, :mpw2_b]
  port :stq4_axu_val_reg_scin => [:stq4_axu_val_reg, :scin]
  port :stq4_axu_val_d => [:stq4_axu_val_reg, :din]
  port [:stq4_axu_val_reg, :scout] => :stq4_axu_val_reg_scout
  port [:stq4_axu_val_reg, :dout] => :stq4_axu_val_q

  instance :stq4_store_hit_reg, TriRlmlatchP
  port :vdd => [:stq4_store_hit_reg, :vd]
  port :gnd => [:stq4_store_hit_reg, :gd]
  port :clk => [:stq4_store_hit_reg, :clk]
  port :rst => [:stq4_store_hit_reg, :rst]
  port :tiup => [:stq4_store_hit_reg, :act]
  port :func_sl_force => [:stq4_store_hit_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_store_hit_reg, :thold_b]
  port :d_mode_dc => [:stq4_store_hit_reg, :d_mode]
  port :sg_0 => [:stq4_store_hit_reg, :sg]
  port :delay_lclkr_dc => [:stq4_store_hit_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_store_hit_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_store_hit_reg, :mpw2_b]
  port :stq4_store_hit_reg_scin => [:stq4_store_hit_reg, :scin]
  port :stq4_store_hit_d => [:stq4_store_hit_reg, :din]
  port [:stq4_store_hit_reg, :scout] => :stq4_store_hit_reg_scout
  port [:stq4_store_hit_reg, :dout] => :stq4_store_hit_q

  instance :stq5_store_hit_reg, TriRlmlatchP
  port :vdd => [:stq5_store_hit_reg, :vd]
  port :gnd => [:stq5_store_hit_reg, :gd]
  port :clk => [:stq5_store_hit_reg, :clk]
  port :rst => [:stq5_store_hit_reg, :rst]
  port :tiup => [:stq5_store_hit_reg, :act]
  port :func_sl_force => [:stq5_store_hit_reg, :force_t]
  port :func_sl_thold_0_b => [:stq5_store_hit_reg, :thold_b]
  port :d_mode_dc => [:stq5_store_hit_reg, :d_mode]
  port :sg_0 => [:stq5_store_hit_reg, :sg]
  port :delay_lclkr_dc => [:stq5_store_hit_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq5_store_hit_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq5_store_hit_reg, :mpw2_b]
  port :stq5_store_hit_reg_scin => [:stq5_store_hit_reg, :scin]
  port :stq5_store_hit_d => [:stq5_store_hit_reg, :din]
  port [:stq5_store_hit_reg, :scout] => :stq5_store_hit_reg_scout
  port [:stq5_store_hit_reg, :dout] => :stq5_store_hit_q

  instance :stq6_store_hit_reg, TriRlmlatchP
  port :vdd => [:stq6_store_hit_reg, :vd]
  port :gnd => [:stq6_store_hit_reg, :gd]
  port :clk => [:stq6_store_hit_reg, :clk]
  port :rst => [:stq6_store_hit_reg, :rst]
  port :tiup => [:stq6_store_hit_reg, :act]
  port :func_sl_force => [:stq6_store_hit_reg, :force_t]
  port :func_sl_thold_0_b => [:stq6_store_hit_reg, :thold_b]
  port :d_mode_dc => [:stq6_store_hit_reg, :d_mode]
  port :sg_0 => [:stq6_store_hit_reg, :sg]
  port :delay_lclkr_dc => [:stq6_store_hit_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq6_store_hit_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq6_store_hit_reg, :mpw2_b]
  port :stq6_store_hit_reg_scin => [:stq6_store_hit_reg, :scin]
  port :stq6_store_hit_d => [:stq6_store_hit_reg, :din]
  port [:stq6_store_hit_reg, :scout] => :stq6_store_hit_reg_scout
  port [:stq6_store_hit_reg, :dout] => :stq6_store_hit_q

  instance :rel2_ta_gpr_reg, TriRlmregP17
  port :vdd => [:rel2_ta_gpr_reg, :vd]
  port :gnd => [:rel2_ta_gpr_reg, :gd]
  port :clk => [:rel2_ta_gpr_reg, :clk]
  port :rst => [:rel2_ta_gpr_reg, :rst]
  port :stq1_stg_act => [:rel2_ta_gpr_reg, :act]
  port :func_sl_force => [:rel2_ta_gpr_reg, :force_t]
  port :func_sl_thold_0_b => [:rel2_ta_gpr_reg, :thold_b]
  port :d_mode_dc => [:rel2_ta_gpr_reg, :d_mode]
  port :sg_0 => [:rel2_ta_gpr_reg, :sg]
  port :delay_lclkr_dc => [:rel2_ta_gpr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel2_ta_gpr_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel2_ta_gpr_reg, :mpw2_b]
  port :rel2_ta_gpr_reg_scin => [:rel2_ta_gpr_reg, :scin]
  port :rel2_ta_gpr_d => [:rel2_ta_gpr_reg, :din]
  port [:rel2_ta_gpr_reg, :scout] => :rel2_ta_gpr_reg_scout
  port [:rel2_ta_gpr_reg, :dout] => :rel2_ta_gpr_q

  instance :rv1_binv_val_reg, TriRegk23
  port :vdd => [:rv1_binv_val_reg, :vd]
  port :gnd => [:rv1_binv_val_reg, :gd]
  port :clk => [:rv1_binv_val_reg, :clk]
  port :rst => [:rv1_binv_val_reg, :rst]
  port :tiup => [:rv1_binv_val_reg, :act]
  port :func_slp_nsl_force => [:rv1_binv_val_reg, :force_t]
  port :func_slp_nsl_thold_0_b => [:rv1_binv_val_reg, :thold_b]
  port :d_mode_dc => [:rv1_binv_val_reg, :d_mode]
  port :sg_0 => [:rv1_binv_val_reg, :sg]
  port :delay_lclkr_dc => [:rv1_binv_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rv1_binv_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:rv1_binv_val_reg, :mpw2_b]
  port :rv1_binv_val_reg_scin => [:rv1_binv_val_reg, :scin]
  port :rv1_binv_val_d => [:rv1_binv_val_reg, :din]
  port [:rv1_binv_val_reg, :scout] => :rv1_binv_val_reg_scout
  port [:rv1_binv_val_reg, :dout] => :rv1_binv_val_q

  instance :ex0_binv_val_reg, TriRlmlatchP
  port :vdd => [:ex0_binv_val_reg, :vd]
  port :gnd => [:ex0_binv_val_reg, :gd]
  port :clk => [:ex0_binv_val_reg, :clk]
  port :rst => [:ex0_binv_val_reg, :rst]
  port :tiup => [:ex0_binv_val_reg, :act]
  port :func_slp_sl_force => [:ex0_binv_val_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:ex0_binv_val_reg, :thold_b]
  port :d_mode_dc => [:ex0_binv_val_reg, :d_mode]
  port :sg_0 => [:ex0_binv_val_reg, :sg]
  port :delay_lclkr_dc => [:ex0_binv_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_binv_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex0_binv_val_reg, :mpw2_b]
  port :ex0_binv_val_reg_scin => [:ex0_binv_val_reg, :scin]
  port :ex0_binv_val_d => [:ex0_binv_val_reg, :din]
  port [:ex0_binv_val_reg, :scout] => :ex0_binv_val_reg_scout
  port [:ex0_binv_val_reg, :dout] => :ex0_binv_val_q

  instance :ex1_binv_val_reg, TriRegk23
  port :vdd => [:ex1_binv_val_reg, :vd]
  port :gnd => [:ex1_binv_val_reg, :gd]
  port :clk => [:ex1_binv_val_reg, :clk]
  port :rst => [:ex1_binv_val_reg, :rst]
  port :tiup => [:ex1_binv_val_reg, :act]
  port :func_slp_nsl_force => [:ex1_binv_val_reg, :force_t]
  port :func_slp_nsl_thold_0_b => [:ex1_binv_val_reg, :thold_b]
  port :d_mode_dc => [:ex1_binv_val_reg, :d_mode]
  port :sg_0 => [:ex1_binv_val_reg, :sg]
  port :delay_lclkr_dc => [:ex1_binv_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_binv_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex1_binv_val_reg, :mpw2_b]
  port :ex1_binv_val_reg_scin => [:ex1_binv_val_reg, :scin]
  port :ex1_binv_val_d => [:ex1_binv_val_reg, :din]
  port [:ex1_binv_val_reg, :scout] => :ex1_binv_val_reg_scout
  port [:ex1_binv_val_reg, :dout] => :ex1_binv_val_q

  instance :ex2_binv_val_reg, TriRlmlatchP
  port :vdd => [:ex2_binv_val_reg, :vd]
  port :gnd => [:ex2_binv_val_reg, :gd]
  port :clk => [:ex2_binv_val_reg, :clk]
  port :rst => [:ex2_binv_val_reg, :rst]
  port :tiup => [:ex2_binv_val_reg, :act]
  port :func_slp_sl_force => [:ex2_binv_val_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:ex2_binv_val_reg, :thold_b]
  port :d_mode_dc => [:ex2_binv_val_reg, :d_mode]
  port :sg_0 => [:ex2_binv_val_reg, :sg]
  port :delay_lclkr_dc => [:ex2_binv_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_binv_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_binv_val_reg, :mpw2_b]
  port :ex2_binv_val_reg_scin => [:ex2_binv_val_reg, :scin]
  port :ex2_binv_val_d => [:ex2_binv_val_reg, :din]
  port [:ex2_binv_val_reg, :scout] => :ex2_binv_val_reg_scout
  port [:ex2_binv_val_reg, :dout] => :ex2_binv_val_q

  instance :ex3_binv_val_reg, TriRegk23
  port :vdd => [:ex3_binv_val_reg, :vd]
  port :gnd => [:ex3_binv_val_reg, :gd]
  port :clk => [:ex3_binv_val_reg, :clk]
  port :rst => [:ex3_binv_val_reg, :rst]
  port :tiup => [:ex3_binv_val_reg, :act]
  port :func_slp_nsl_force => [:ex3_binv_val_reg, :force_t]
  port :func_slp_nsl_thold_0_b => [:ex3_binv_val_reg, :thold_b]
  port :d_mode_dc => [:ex3_binv_val_reg, :d_mode]
  port :sg_0 => [:ex3_binv_val_reg, :sg]
  port :delay_lclkr_dc => [:ex3_binv_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_binv_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_binv_val_reg, :mpw2_b]
  port :ex3_binv_val_reg_scin => [:ex3_binv_val_reg, :scin]
  port :ex3_binv_val_d => [:ex3_binv_val_reg, :din]
  port [:ex3_binv_val_reg, :scout] => :ex3_binv_val_reg_scout
  port [:ex3_binv_val_reg, :dout] => :ex3_binv_val_q

  instance :ex4_binv_val_reg, TriRlmlatchP
  port :vdd => [:ex4_binv_val_reg, :vd]
  port :gnd => [:ex4_binv_val_reg, :gd]
  port :clk => [:ex4_binv_val_reg, :clk]
  port :rst => [:ex4_binv_val_reg, :rst]
  port :tiup => [:ex4_binv_val_reg, :act]
  port :func_slp_sl_force => [:ex4_binv_val_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:ex4_binv_val_reg, :thold_b]
  port :d_mode_dc => [:ex4_binv_val_reg, :d_mode]
  port :sg_0 => [:ex4_binv_val_reg, :sg]
  port :delay_lclkr_dc => [:ex4_binv_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_binv_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_binv_val_reg, :mpw2_b]
  port :ex4_binv_val_reg_scin => [:ex4_binv_val_reg, :scin]
  port :ex4_binv_val_d => [:ex4_binv_val_reg, :din]
  port [:ex4_binv_val_reg, :scout] => :ex4_binv_val_reg_scout
  port [:ex4_binv_val_reg, :dout] => :ex4_binv_val_q

  instance :ex0_derat_snoop_val_reg, TriRlmlatchP
  port :vdd => [:ex0_derat_snoop_val_reg, :vd]
  port :gnd => [:ex0_derat_snoop_val_reg, :gd]
  port :clk => [:ex0_derat_snoop_val_reg, :clk]
  port :rst => [:ex0_derat_snoop_val_reg, :rst]
  port :tiup => [:ex0_derat_snoop_val_reg, :act]
  port :func_sl_force => [:ex0_derat_snoop_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_derat_snoop_val_reg, :thold_b]
  port :d_mode_dc => [:ex0_derat_snoop_val_reg, :d_mode]
  port :sg_0 => [:ex0_derat_snoop_val_reg, :sg]
  port :delay_lclkr_dc => [:ex0_derat_snoop_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_derat_snoop_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex0_derat_snoop_val_reg, :mpw2_b]
  port :ex0_derat_snoop_val_reg_scin => [:ex0_derat_snoop_val_reg, :scin]
  port :ex0_derat_snoop_val_d => [:ex0_derat_snoop_val_reg, :din]
  port [:ex0_derat_snoop_val_reg, :scout] => :ex0_derat_snoop_val_reg_scout
  port [:ex0_derat_snoop_val_reg, :dout] => :ex0_derat_snoop_val_q

  instance :ex1_derat_snoop_val_reg, TriRegk23
  port :vdd => [:ex1_derat_snoop_val_reg, :vd]
  port :gnd => [:ex1_derat_snoop_val_reg, :gd]
  port :clk => [:ex1_derat_snoop_val_reg, :clk]
  port :rst => [:ex1_derat_snoop_val_reg, :rst]
  port :tiup => [:ex1_derat_snoop_val_reg, :act]
  port :func_nsl_force => [:ex1_derat_snoop_val_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex1_derat_snoop_val_reg, :thold_b]
  port :d_mode_dc => [:ex1_derat_snoop_val_reg, :d_mode]
  port :sg_0 => [:ex1_derat_snoop_val_reg, :sg]
  port :delay_lclkr_dc => [:ex1_derat_snoop_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_derat_snoop_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex1_derat_snoop_val_reg, :mpw2_b]
  port :ex1_derat_snoop_val_reg_scin => [:ex1_derat_snoop_val_reg, :scin]
  port :ex1_derat_snoop_val_d => [:ex1_derat_snoop_val_reg, :din]
  port [:ex1_derat_snoop_val_reg, :scout] => :ex1_derat_snoop_val_reg_scout
  port [:ex1_derat_snoop_val_reg, :dout] => :ex1_derat_snoop_val_q

  instance :spr_msr_fp_reg, TriRlmregP29
  port :vdd => [:spr_msr_fp_reg, :vd]
  port :gnd => [:spr_msr_fp_reg, :gd]
  port :clk => [:spr_msr_fp_reg, :clk]
  port :rst => [:spr_msr_fp_reg, :rst]
  port :tiup => [:spr_msr_fp_reg, :act]
  port :func_sl_force => [:spr_msr_fp_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_msr_fp_reg, :thold_b]
  port :d_mode_dc => [:spr_msr_fp_reg, :d_mode]
  port :sg_0 => [:spr_msr_fp_reg, :sg]
  port :delay_lclkr_dc => [:spr_msr_fp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_msr_fp_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_msr_fp_reg, :mpw2_b]
  port :spr_msr_fp_reg_scin => [:spr_msr_fp_reg, :scin]
  port :spr_msr_fp_d => [:spr_msr_fp_reg, :din]
  port [:spr_msr_fp_reg, :scout] => :spr_msr_fp_reg_scout
  port [:spr_msr_fp_reg, :dout] => :spr_msr_fp_q

  instance :spr_msr_spv_reg, TriRlmregP29
  port :vdd => [:spr_msr_spv_reg, :vd]
  port :gnd => [:spr_msr_spv_reg, :gd]
  port :clk => [:spr_msr_spv_reg, :clk]
  port :rst => [:spr_msr_spv_reg, :rst]
  port :tiup => [:spr_msr_spv_reg, :act]
  port :func_sl_force => [:spr_msr_spv_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_msr_spv_reg, :thold_b]
  port :d_mode_dc => [:spr_msr_spv_reg, :d_mode]
  port :sg_0 => [:spr_msr_spv_reg, :sg]
  port :delay_lclkr_dc => [:spr_msr_spv_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_msr_spv_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_msr_spv_reg, :mpw2_b]
  port :spr_msr_spv_reg_scin => [:spr_msr_spv_reg, :scin]
  port :spr_msr_spv_d => [:spr_msr_spv_reg, :din]
  port [:spr_msr_spv_reg, :scout] => :spr_msr_spv_reg_scout
  port [:spr_msr_spv_reg, :dout] => :spr_msr_spv_q

  instance :spr_msr_gs_reg, TriRlmregP29
  port :vdd => [:spr_msr_gs_reg, :vd]
  port :gnd => [:spr_msr_gs_reg, :gd]
  port :clk => [:spr_msr_gs_reg, :clk]
  port :rst => [:spr_msr_gs_reg, :rst]
  port :tiup => [:spr_msr_gs_reg, :act]
  port :func_sl_force => [:spr_msr_gs_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_msr_gs_reg, :thold_b]
  port :d_mode_dc => [:spr_msr_gs_reg, :d_mode]
  port :sg_0 => [:spr_msr_gs_reg, :sg]
  port :delay_lclkr_dc => [:spr_msr_gs_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_msr_gs_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_msr_gs_reg, :mpw2_b]
  port :spr_msr_gs_reg_scin => [:spr_msr_gs_reg, :scin]
  port :spr_msr_gs_d => [:spr_msr_gs_reg, :din]
  port [:spr_msr_gs_reg, :scout] => :spr_msr_gs_reg_scout
  port [:spr_msr_gs_reg, :dout] => :spr_msr_gs_q

  instance :spr_msr_pr_reg, TriRlmregP29
  port :vdd => [:spr_msr_pr_reg, :vd]
  port :gnd => [:spr_msr_pr_reg, :gd]
  port :clk => [:spr_msr_pr_reg, :clk]
  port :rst => [:spr_msr_pr_reg, :rst]
  port :tiup => [:spr_msr_pr_reg, :act]
  port :func_sl_force => [:spr_msr_pr_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_msr_pr_reg, :thold_b]
  port :d_mode_dc => [:spr_msr_pr_reg, :d_mode]
  port :sg_0 => [:spr_msr_pr_reg, :sg]
  port :delay_lclkr_dc => [:spr_msr_pr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_msr_pr_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_msr_pr_reg, :mpw2_b]
  port :spr_msr_pr_reg_scin => [:spr_msr_pr_reg, :scin]
  port :spr_msr_pr_d => [:spr_msr_pr_reg, :din]
  port [:spr_msr_pr_reg, :scout] => :spr_msr_pr_reg_scout
  port [:spr_msr_pr_reg, :dout] => :spr_msr_pr_q

  instance :spr_msr_ds_reg, TriRlmregP29
  port :vdd => [:spr_msr_ds_reg, :vd]
  port :gnd => [:spr_msr_ds_reg, :gd]
  port :clk => [:spr_msr_ds_reg, :clk]
  port :rst => [:spr_msr_ds_reg, :rst]
  port :tiup => [:spr_msr_ds_reg, :act]
  port :func_sl_force => [:spr_msr_ds_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_msr_ds_reg, :thold_b]
  port :d_mode_dc => [:spr_msr_ds_reg, :d_mode]
  port :sg_0 => [:spr_msr_ds_reg, :sg]
  port :delay_lclkr_dc => [:spr_msr_ds_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_msr_ds_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_msr_ds_reg, :mpw2_b]
  port :spr_msr_ds_reg_scin => [:spr_msr_ds_reg, :scin]
  port :spr_msr_ds_d => [:spr_msr_ds_reg, :din]
  port [:spr_msr_ds_reg, :scout] => :spr_msr_ds_reg_scout
  port [:spr_msr_ds_reg, :dout] => :spr_msr_ds_q

  instance :spr_msr_de_reg, TriRlmregP29
  port :vdd => [:spr_msr_de_reg, :vd]
  port :gnd => [:spr_msr_de_reg, :gd]
  port :clk => [:spr_msr_de_reg, :clk]
  port :rst => [:spr_msr_de_reg, :rst]
  port :tiup => [:spr_msr_de_reg, :act]
  port :func_sl_force => [:spr_msr_de_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_msr_de_reg, :thold_b]
  port :d_mode_dc => [:spr_msr_de_reg, :d_mode]
  port :sg_0 => [:spr_msr_de_reg, :sg]
  port :delay_lclkr_dc => [:spr_msr_de_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_msr_de_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_msr_de_reg, :mpw2_b]
  port :spr_msr_de_reg_scin => [:spr_msr_de_reg, :scin]
  port :spr_msr_de_d => [:spr_msr_de_reg, :din]
  port [:spr_msr_de_reg, :scout] => :spr_msr_de_reg_scout
  port [:spr_msr_de_reg, :dout] => :spr_msr_de_q

  instance :spr_dbcr0_idm_reg, TriRlmregP29
  port :vdd => [:spr_dbcr0_idm_reg, :vd]
  port :gnd => [:spr_dbcr0_idm_reg, :gd]
  port :clk => [:spr_dbcr0_idm_reg, :clk]
  port :rst => [:spr_dbcr0_idm_reg, :rst]
  port :tiup => [:spr_dbcr0_idm_reg, :act]
  port :func_sl_force => [:spr_dbcr0_idm_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_dbcr0_idm_reg, :thold_b]
  port :d_mode_dc => [:spr_dbcr0_idm_reg, :d_mode]
  port :sg_0 => [:spr_dbcr0_idm_reg, :sg]
  port :delay_lclkr_dc => [:spr_dbcr0_idm_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_dbcr0_idm_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_dbcr0_idm_reg, :mpw2_b]
  port :spr_dbcr0_idm_reg_scin => [:spr_dbcr0_idm_reg, :scin]
  port :spr_dbcr0_idm_d => [:spr_dbcr0_idm_reg, :din]
  port [:spr_dbcr0_idm_reg, :scout] => :spr_dbcr0_idm_reg_scout
  port [:spr_dbcr0_idm_reg, :dout] => :spr_dbcr0_idm_q

  instance :spr_epcr_duvd_reg, TriRlmregP29
  port :vdd => [:spr_epcr_duvd_reg, :vd]
  port :gnd => [:spr_epcr_duvd_reg, :gd]
  port :clk => [:spr_epcr_duvd_reg, :clk]
  port :rst => [:spr_epcr_duvd_reg, :rst]
  port :tiup => [:spr_epcr_duvd_reg, :act]
  port :func_sl_force => [:spr_epcr_duvd_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_epcr_duvd_reg, :thold_b]
  port :d_mode_dc => [:spr_epcr_duvd_reg, :d_mode]
  port :sg_0 => [:spr_epcr_duvd_reg, :sg]
  port :delay_lclkr_dc => [:spr_epcr_duvd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_epcr_duvd_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_epcr_duvd_reg, :mpw2_b]
  port :spr_epcr_duvd_reg_scin => [:spr_epcr_duvd_reg, :scin]
  port :spr_epcr_duvd_d => [:spr_epcr_duvd_reg, :din]
  port [:spr_epcr_duvd_reg, :scout] => :spr_epcr_duvd_reg_scout
  port [:spr_epcr_duvd_reg, :dout] => :spr_epcr_duvd_q

  instance :spr_lpidr_reg, TriRlmregP16
  port :vdd => [:spr_lpidr_reg, :vd]
  port :gnd => [:spr_lpidr_reg, :gd]
  port :clk => [:spr_lpidr_reg, :clk]
  port :rst => [:spr_lpidr_reg, :rst]
  port :tiup => [:spr_lpidr_reg, :act]
  port :func_sl_force => [:spr_lpidr_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_lpidr_reg, :thold_b]
  port :d_mode_dc => [:spr_lpidr_reg, :d_mode]
  port :sg_0 => [:spr_lpidr_reg, :sg]
  port :delay_lclkr_dc => [:spr_lpidr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_lpidr_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_lpidr_reg, :mpw2_b]
  port :spr_lpidr_reg_scin => [:spr_lpidr_reg, :scin]
  port :spr_lpidr_d => [:spr_lpidr_reg, :din]
  port [:spr_lpidr_reg, :scout] => :spr_lpidr_reg_scout
  port [:spr_lpidr_reg, :dout] => :spr_lpidr_q

  instance :spr_pid_reg_spr_pid_reg_0_spr_pid_reg, TriSerRlmregP180
  port :vdd => [:spr_pid_reg_spr_pid_reg_0_spr_pid_reg, :vd]
  port :gnd => [:spr_pid_reg_spr_pid_reg_0_spr_pid_reg, :gd]
  port :clk => [:spr_pid_reg_spr_pid_reg_0_spr_pid_reg, :clk]
  port :rst => [:spr_pid_reg_spr_pid_reg_0_spr_pid_reg, :rst]
  port :tiup => [:spr_pid_reg_spr_pid_reg_0_spr_pid_reg, :act]
  port :func_sl_force => [:spr_pid_reg_spr_pid_reg_0_spr_pid_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_pid_reg_spr_pid_reg_0_spr_pid_reg, :thold_b]
  port :d_mode_dc => [:spr_pid_reg_spr_pid_reg_0_spr_pid_reg, :d_mode]
  port :sg_0 => [:spr_pid_reg_spr_pid_reg_0_spr_pid_reg, :sg]
  port :delay_lclkr_dc => [:spr_pid_reg_spr_pid_reg_0_spr_pid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_pid_reg_spr_pid_reg_0_spr_pid_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_pid_reg_spr_pid_reg_0_spr_pid_reg, :mpw2_b]
  port :spr_pid_reg_spr_pid_reg_0_spr_pid_reg_scin => [:spr_pid_reg_spr_pid_reg_0_spr_pid_reg, :scin]
  port :spr_pid_d => [:spr_pid_reg_spr_pid_reg_0_spr_pid_reg, :din]
  port [:spr_pid_reg_spr_pid_reg_0_spr_pid_reg, :scout] => :spr_pid_reg_spr_pid_reg_0_spr_pid_reg_scout
  port [:spr_pid_reg_spr_pid_reg_0_spr_pid_reg, :dout] => :spr_pid_reg_spr_pid_reg_0_spr_pid_reg_dout

  instance :ex3_icswx_gs_reg, TriRlmlatchP
  port :vdd => [:ex3_icswx_gs_reg, :vd]
  port :gnd => [:ex3_icswx_gs_reg, :gd]
  port :clk => [:ex3_icswx_gs_reg, :clk]
  port :rst => [:ex3_icswx_gs_reg, :rst]
  port :ex2_stg_act_q => [:ex3_icswx_gs_reg, :act]
  port :func_sl_force => [:ex3_icswx_gs_reg, :force_t]
  port :func_sl_thold_0_b => [:ex3_icswx_gs_reg, :thold_b]
  port :d_mode_dc => [:ex3_icswx_gs_reg, :d_mode]
  port :sg_0 => [:ex3_icswx_gs_reg, :sg]
  port :delay_lclkr_dc => [:ex3_icswx_gs_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_icswx_gs_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_icswx_gs_reg, :mpw2_b]
  port :ex3_icswx_gs_reg_scin => [:ex3_icswx_gs_reg, :scin]
  port :ex3_icswx_gs_d => [:ex3_icswx_gs_reg, :din]
  port [:ex3_icswx_gs_reg, :scout] => :ex3_icswx_gs_reg_scout
  port [:ex3_icswx_gs_reg, :dout] => :ex3_icswx_gs_q

  instance :ex3_icswx_pr_reg, TriRlmlatchP
  port :vdd => [:ex3_icswx_pr_reg, :vd]
  port :gnd => [:ex3_icswx_pr_reg, :gd]
  port :clk => [:ex3_icswx_pr_reg, :clk]
  port :rst => [:ex3_icswx_pr_reg, :rst]
  port :ex2_stg_act_q => [:ex3_icswx_pr_reg, :act]
  port :func_sl_force => [:ex3_icswx_pr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex3_icswx_pr_reg, :thold_b]
  port :d_mode_dc => [:ex3_icswx_pr_reg, :d_mode]
  port :sg_0 => [:ex3_icswx_pr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_icswx_pr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_icswx_pr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_icswx_pr_reg, :mpw2_b]
  port :ex3_icswx_pr_reg_scin => [:ex3_icswx_pr_reg, :scin]
  port :ex3_icswx_pr_d => [:ex3_icswx_pr_reg, :din]
  port [:ex3_icswx_pr_reg, :scout] => :ex3_icswx_pr_reg_scout
  port [:ex3_icswx_pr_reg, :dout] => :ex3_icswx_pr_q

  instance :ex4_icswx_ct_val_reg, TriRlmlatchP
  port :vdd => [:ex4_icswx_ct_val_reg, :vd]
  port :gnd => [:ex4_icswx_ct_val_reg, :gd]
  port :clk => [:ex4_icswx_ct_val_reg, :clk]
  port :rst => [:ex4_icswx_ct_val_reg, :rst]
  port :ex3_stg_act_q => [:ex4_icswx_ct_val_reg, :act]
  port :func_sl_force => [:ex4_icswx_ct_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_icswx_ct_val_reg, :thold_b]
  port :d_mode_dc => [:ex4_icswx_ct_val_reg, :d_mode]
  port :sg_0 => [:ex4_icswx_ct_val_reg, :sg]
  port :delay_lclkr_dc => [:ex4_icswx_ct_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_icswx_ct_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_icswx_ct_val_reg, :mpw2_b]
  port :ex4_icswx_ct_val_reg_scin => [:ex4_icswx_ct_val_reg, :scin]
  port :ex4_icswx_ct_val_d => [:ex4_icswx_ct_val_reg, :din]
  port [:ex4_icswx_ct_val_reg, :scout] => :ex4_icswx_ct_val_reg_scout
  port [:ex4_icswx_ct_val_reg, :dout] => :ex4_icswx_ct_val_q

  instance :ex4_icswx_ct_reg, TriRlmregP13
  port :vdd => [:ex4_icswx_ct_reg, :vd]
  port :gnd => [:ex4_icswx_ct_reg, :gd]
  port :clk => [:ex4_icswx_ct_reg, :clk]
  port :rst => [:ex4_icswx_ct_reg, :rst]
  port :ex3_stg_act_q => [:ex4_icswx_ct_reg, :act]
  port :func_sl_force => [:ex4_icswx_ct_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_icswx_ct_reg, :thold_b]
  port :d_mode_dc => [:ex4_icswx_ct_reg, :d_mode]
  port :sg_0 => [:ex4_icswx_ct_reg, :sg]
  port :delay_lclkr_dc => [:ex4_icswx_ct_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_icswx_ct_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_icswx_ct_reg, :mpw2_b]
  port :ex4_icswx_ct_reg_scin => [:ex4_icswx_ct_reg, :scin]
  port :ex4_icswx_ct_d => [:ex4_icswx_ct_reg, :din]
  port [:ex4_icswx_ct_reg, :scout] => :ex4_icswx_ct_reg_scout
  port [:ex4_icswx_ct_reg, :dout] => :ex4_icswx_ct_q

  instance :dbg_int_en_reg, TriRlmregP29
  port :vdd => [:dbg_int_en_reg, :vd]
  port :gnd => [:dbg_int_en_reg, :gd]
  port :clk => [:dbg_int_en_reg, :clk]
  port :rst => [:dbg_int_en_reg, :rst]
  port :tiup => [:dbg_int_en_reg, :act]
  port :func_sl_force => [:dbg_int_en_reg, :force_t]
  port :func_sl_thold_0_b => [:dbg_int_en_reg, :thold_b]
  port :d_mode_dc => [:dbg_int_en_reg, :d_mode]
  port :sg_0 => [:dbg_int_en_reg, :sg]
  port :delay_lclkr_dc => [:dbg_int_en_reg, :delay_lclkr]
  port :mpw1_dc_b => [:dbg_int_en_reg, :mpw1_b]
  port :mpw2_dc_b => [:dbg_int_en_reg, :mpw2_b]
  port :dbg_int_en_reg_scin => [:dbg_int_en_reg, :scin]
  port :dbg_int_en_d => [:dbg_int_en_reg, :din]
  port [:dbg_int_en_reg, :scout] => :dbg_int_en_reg_scout
  port [:dbg_int_en_reg, :dout] => :dbg_int_en_q

  instance :ex5_ttype_reg, TriRegk220
  port :vdd => [:ex5_ttype_reg, :vd]
  port :gnd => [:ex5_ttype_reg, :gd]
  port :clk => [:ex5_ttype_reg, :clk]
  port :rst => [:ex5_ttype_reg, :rst]
  port :ex4_stg_act_q => [:ex5_ttype_reg, :act]
  port :func_nsl_force => [:ex5_ttype_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_ttype_reg, :thold_b]
  port :d_mode_dc => [:ex5_ttype_reg, :d_mode]
  port :sg_0 => [:ex5_ttype_reg, :sg]
  port :delay_lclkr_dc => [:ex5_ttype_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_ttype_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_ttype_reg, :mpw2_b]
  port :ex5_ttype_reg_scin => [:ex5_ttype_reg, :scin]
  port :ex5_ttype_d => [:ex5_ttype_reg, :din]
  port [:ex5_ttype_reg, :scout] => :ex5_ttype_reg_scout
  port [:ex5_ttype_reg, :dout] => :ex5_ttype_q

  instance :ex4_wNComp_rcvd_reg, TriRlmlatchP
  port :vdd => [:ex4_wNComp_rcvd_reg, :vd]
  port :gnd => [:ex4_wNComp_rcvd_reg, :gd]
  port :clk => [:ex4_wNComp_rcvd_reg, :clk]
  port :rst => [:ex4_wNComp_rcvd_reg, :rst]
  port :ex3_stg_act_q => [:ex4_wNComp_rcvd_reg, :act]
  port :func_sl_force => [:ex4_wNComp_rcvd_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_wNComp_rcvd_reg, :thold_b]
  port :d_mode_dc => [:ex4_wNComp_rcvd_reg, :d_mode]
  port :sg_0 => [:ex4_wNComp_rcvd_reg, :sg]
  port :delay_lclkr_dc => [:ex4_wNComp_rcvd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_wNComp_rcvd_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_wNComp_rcvd_reg, :mpw2_b]
  port :ex4_wNComp_rcvd_reg_scin => [:ex4_wNComp_rcvd_reg, :scin]
  port :ex4_wNComp_rcvd_d => [:ex4_wNComp_rcvd_reg, :din]
  port [:ex4_wNComp_rcvd_reg, :scout] => :ex4_wNComp_rcvd_reg_scout
  port [:ex4_wNComp_rcvd_reg, :dout] => :ex4_wNComp_rcvd_q

  instance :ex4_wNComp_reg, TriRlmlatchP
  port :vdd => [:ex4_wNComp_reg, :vd]
  port :gnd => [:ex4_wNComp_reg, :gd]
  port :clk => [:ex4_wNComp_reg, :clk]
  port :rst => [:ex4_wNComp_reg, :rst]
  port :ex3_stg_act_q => [:ex4_wNComp_reg, :act]
  port :func_sl_force => [:ex4_wNComp_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_wNComp_reg, :thold_b]
  port :d_mode_dc => [:ex4_wNComp_reg, :d_mode]
  port :sg_0 => [:ex4_wNComp_reg, :sg]
  port :delay_lclkr_dc => [:ex4_wNComp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_wNComp_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_wNComp_reg, :mpw2_b]
  port :ex4_wNComp_reg_scin => [:ex4_wNComp_reg, :scin]
  port :ex4_wNComp_d => [:ex4_wNComp_reg, :din]
  port [:ex4_wNComp_reg, :scout] => :ex4_wNComp_reg_scout
  port [:ex4_wNComp_reg, :dout] => :ex4_wNComp_q

  instance :ex5_wNComp_reg, TriRegk23
  port :vdd => [:ex5_wNComp_reg, :vd]
  port :gnd => [:ex5_wNComp_reg, :gd]
  port :clk => [:ex5_wNComp_reg, :clk]
  port :rst => [:ex5_wNComp_reg, :rst]
  port :ex4_stg_act_q => [:ex5_wNComp_reg, :act]
  port :func_nsl_force => [:ex5_wNComp_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_wNComp_reg, :thold_b]
  port :d_mode_dc => [:ex5_wNComp_reg, :d_mode]
  port :sg_0 => [:ex5_wNComp_reg, :sg]
  port :delay_lclkr_dc => [:ex5_wNComp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_wNComp_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_wNComp_reg, :mpw2_b]
  port :ex5_wNComp_reg_scin => [:ex5_wNComp_reg, :scin]
  port :ex5_wNComp_d => [:ex5_wNComp_reg, :din]
  port [:ex5_wNComp_reg, :scout] => :ex5_wNComp_reg_scout
  port [:ex5_wNComp_reg, :dout] => :ex5_wNComp_q

  instance :ex5_wNComp_cr_upd_reg, TriRegk23
  port :vdd => [:ex5_wNComp_cr_upd_reg, :vd]
  port :gnd => [:ex5_wNComp_cr_upd_reg, :gd]
  port :clk => [:ex5_wNComp_cr_upd_reg, :clk]
  port :rst => [:ex5_wNComp_cr_upd_reg, :rst]
  port :tiup => [:ex5_wNComp_cr_upd_reg, :act]
  port :func_nsl_force => [:ex5_wNComp_cr_upd_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_wNComp_cr_upd_reg, :thold_b]
  port :d_mode_dc => [:ex5_wNComp_cr_upd_reg, :d_mode]
  port :sg_0 => [:ex5_wNComp_cr_upd_reg, :sg]
  port :delay_lclkr_dc => [:ex5_wNComp_cr_upd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_wNComp_cr_upd_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_wNComp_cr_upd_reg, :mpw2_b]
  port :ex5_wNComp_cr_upd_reg_scin => [:ex5_wNComp_cr_upd_reg, :scin]
  port :ex5_wNComp_cr_upd_d => [:ex5_wNComp_cr_upd_reg, :din]
  port [:ex5_wNComp_cr_upd_reg, :scout] => :ex5_wNComp_cr_upd_reg_scout
  port [:ex5_wNComp_cr_upd_reg, :dout] => :ex5_wNComp_cr_upd_q

  instance :ex5_dvc_en_reg, TriRegk170
  port :vdd => [:ex5_dvc_en_reg, :vd]
  port :gnd => [:ex5_dvc_en_reg, :gd]
  port :clk => [:ex5_dvc_en_reg, :clk]
  port :rst => [:ex5_dvc_en_reg, :rst]
  port :ex4_stg_act_q => [:ex5_dvc_en_reg, :act]
  port :func_nsl_force => [:ex5_dvc_en_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_dvc_en_reg, :thold_b]
  port :d_mode_dc => [:ex5_dvc_en_reg, :d_mode]
  port :sg_0 => [:ex5_dvc_en_reg, :sg]
  port :delay_lclkr_dc => [:ex5_dvc_en_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_dvc_en_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_dvc_en_reg, :mpw2_b]
  port :ex5_dvc_en_reg_scin => [:ex5_dvc_en_reg, :scin]
  port :ex5_dvc_en_d => [:ex5_dvc_en_reg, :din]
  port [:ex5_dvc_en_reg, :scout] => :ex5_dvc_en_reg_scout
  port [:ex5_dvc_en_reg, :dout] => :ex5_dvc_en_q

  instance :ex6_dvc_en_reg, TriRlmregP13
  port :vdd => [:ex6_dvc_en_reg, :vd]
  port :gnd => [:ex6_dvc_en_reg, :gd]
  port :clk => [:ex6_dvc_en_reg, :clk]
  port :rst => [:ex6_dvc_en_reg, :rst]
  port :ex5_stg_act_q => [:ex6_dvc_en_reg, :act]
  port :func_sl_force => [:ex6_dvc_en_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_dvc_en_reg, :thold_b]
  port :d_mode_dc => [:ex6_dvc_en_reg, :d_mode]
  port :sg_0 => [:ex6_dvc_en_reg, :sg]
  port :delay_lclkr_dc => [:ex6_dvc_en_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_dvc_en_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_dvc_en_reg, :mpw2_b]
  port :ex6_dvc_en_reg_scin => [:ex6_dvc_en_reg, :scin]
  port :ex6_dvc_en_d => [:ex6_dvc_en_reg, :din]
  port [:ex6_dvc_en_reg, :scout] => :ex6_dvc_en_reg_scout
  port [:ex6_dvc_en_reg, :dout] => :ex6_dvc_en_q

  instance :ex4_is_inval_op_reg, TriRlmlatchP
  port :vdd => [:ex4_is_inval_op_reg, :vd]
  port :gnd => [:ex4_is_inval_op_reg, :gd]
  port :clk => [:ex4_is_inval_op_reg, :clk]
  port :rst => [:ex4_is_inval_op_reg, :rst]
  port :ex3_stg_act_q => [:ex4_is_inval_op_reg, :act]
  port :func_sl_force => [:ex4_is_inval_op_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_is_inval_op_reg, :thold_b]
  port :d_mode_dc => [:ex4_is_inval_op_reg, :d_mode]
  port :sg_0 => [:ex4_is_inval_op_reg, :sg]
  port :delay_lclkr_dc => [:ex4_is_inval_op_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_is_inval_op_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_is_inval_op_reg, :mpw2_b]
  port :ex4_is_inval_op_reg_scin => [:ex4_is_inval_op_reg, :scin]
  port :ex4_is_inval_op_d => [:ex4_is_inval_op_reg, :din]
  port [:ex4_is_inval_op_reg, :scout] => :ex4_is_inval_op_reg_scout
  port [:ex4_is_inval_op_reg, :dout] => :ex4_is_inval_op_q

  instance :ex4_l1_lock_set_reg, TriRlmlatchP
  port :vdd => [:ex4_l1_lock_set_reg, :vd]
  port :gnd => [:ex4_l1_lock_set_reg, :gd]
  port :clk => [:ex4_l1_lock_set_reg, :clk]
  port :rst => [:ex4_l1_lock_set_reg, :rst]
  port :ex3_stg_act_q => [:ex4_l1_lock_set_reg, :act]
  port :func_sl_force => [:ex4_l1_lock_set_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_l1_lock_set_reg, :thold_b]
  port :d_mode_dc => [:ex4_l1_lock_set_reg, :d_mode]
  port :sg_0 => [:ex4_l1_lock_set_reg, :sg]
  port :delay_lclkr_dc => [:ex4_l1_lock_set_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_l1_lock_set_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_l1_lock_set_reg, :mpw2_b]
  port :ex4_l1_lock_set_reg_scin => [:ex4_l1_lock_set_reg, :scin]
  port :ex4_l1_lock_set_d => [:ex4_l1_lock_set_reg, :din]
  port [:ex4_l1_lock_set_reg, :scout] => :ex4_l1_lock_set_reg_scout
  port [:ex4_l1_lock_set_reg, :dout] => :ex4_l1_lock_set_q

  instance :ex5_l1_lock_set_reg, TriRegk23
  port :vdd => [:ex5_l1_lock_set_reg, :vd]
  port :gnd => [:ex5_l1_lock_set_reg, :gd]
  port :clk => [:ex5_l1_lock_set_reg, :clk]
  port :rst => [:ex5_l1_lock_set_reg, :rst]
  port :tiup => [:ex5_l1_lock_set_reg, :act]
  port :func_nsl_force => [:ex5_l1_lock_set_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_l1_lock_set_reg, :thold_b]
  port :d_mode_dc => [:ex5_l1_lock_set_reg, :d_mode]
  port :sg_0 => [:ex5_l1_lock_set_reg, :sg]
  port :delay_lclkr_dc => [:ex5_l1_lock_set_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_l1_lock_set_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_l1_lock_set_reg, :mpw2_b]
  port :ex5_l1_lock_set_reg_scin => [:ex5_l1_lock_set_reg, :scin]
  port :ex5_l1_lock_set_d => [:ex5_l1_lock_set_reg, :din]
  port [:ex5_l1_lock_set_reg, :scout] => :ex5_l1_lock_set_reg_scout
  port [:ex5_l1_lock_set_reg, :dout] => :ex5_l1_lock_set_q

  instance :ex4_lock_clr_reg, TriRlmlatchP
  port :vdd => [:ex4_lock_clr_reg, :vd]
  port :gnd => [:ex4_lock_clr_reg, :gd]
  port :clk => [:ex4_lock_clr_reg, :clk]
  port :rst => [:ex4_lock_clr_reg, :rst]
  port :ex3_stg_act_q => [:ex4_lock_clr_reg, :act]
  port :func_sl_force => [:ex4_lock_clr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_lock_clr_reg, :thold_b]
  port :d_mode_dc => [:ex4_lock_clr_reg, :d_mode]
  port :sg_0 => [:ex4_lock_clr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_lock_clr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_lock_clr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_lock_clr_reg, :mpw2_b]
  port :ex4_lock_clr_reg_scin => [:ex4_lock_clr_reg, :scin]
  port :ex4_lock_clr_d => [:ex4_lock_clr_reg, :din]
  port [:ex4_lock_clr_reg, :scout] => :ex4_lock_clr_reg_scout
  port [:ex4_lock_clr_reg, :dout] => :ex4_lock_clr_q

  instance :ex5_lock_clr_reg, TriRegk23
  port :vdd => [:ex5_lock_clr_reg, :vd]
  port :gnd => [:ex5_lock_clr_reg, :gd]
  port :clk => [:ex5_lock_clr_reg, :clk]
  port :rst => [:ex5_lock_clr_reg, :rst]
  port :tiup => [:ex5_lock_clr_reg, :act]
  port :func_nsl_force => [:ex5_lock_clr_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_lock_clr_reg, :thold_b]
  port :d_mode_dc => [:ex5_lock_clr_reg, :d_mode]
  port :sg_0 => [:ex5_lock_clr_reg, :sg]
  port :delay_lclkr_dc => [:ex5_lock_clr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_lock_clr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_lock_clr_reg, :mpw2_b]
  port :ex5_lock_clr_reg_scin => [:ex5_lock_clr_reg, :scin]
  port :ex5_lock_clr_d => [:ex5_lock_clr_reg, :din]
  port [:ex5_lock_clr_reg, :scout] => :ex5_lock_clr_reg_scout
  port [:ex5_lock_clr_reg, :dout] => :ex5_lock_clr_q

  instance :ex2_sfx_val_reg, TriRlmlatchP
  port :vdd => [:ex2_sfx_val_reg, :vd]
  port :gnd => [:ex2_sfx_val_reg, :gd]
  port :clk => [:ex2_sfx_val_reg, :clk]
  port :rst => [:ex2_sfx_val_reg, :rst]
  port :tiup => [:ex2_sfx_val_reg, :act]
  port :func_sl_force => [:ex2_sfx_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_sfx_val_reg, :thold_b]
  port :d_mode_dc => [:ex2_sfx_val_reg, :d_mode]
  port :sg_0 => [:ex2_sfx_val_reg, :sg]
  port :delay_lclkr_dc => [:ex2_sfx_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_sfx_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_sfx_val_reg, :mpw2_b]
  port :ex2_sfx_val_reg_scin => [:ex2_sfx_val_reg, :scin]
  port :ex2_sfx_val_d => [:ex2_sfx_val_reg, :din]
  port [:ex2_sfx_val_reg, :scout] => :ex2_sfx_val_reg_scout
  port [:ex2_sfx_val_reg, :dout] => :ex2_sfx_val_q

  instance :ex3_sfx_val_reg, TriRegk23
  port :vdd => [:ex3_sfx_val_reg, :vd]
  port :gnd => [:ex3_sfx_val_reg, :gd]
  port :clk => [:ex3_sfx_val_reg, :clk]
  port :rst => [:ex3_sfx_val_reg, :rst]
  port :tiup => [:ex3_sfx_val_reg, :act]
  port :func_nsl_force => [:ex3_sfx_val_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_sfx_val_reg, :thold_b]
  port :d_mode_dc => [:ex3_sfx_val_reg, :d_mode]
  port :sg_0 => [:ex3_sfx_val_reg, :sg]
  port :delay_lclkr_dc => [:ex3_sfx_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_sfx_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_sfx_val_reg, :mpw2_b]
  port :ex3_sfx_val_reg_scin => [:ex3_sfx_val_reg, :scin]
  port :ex3_sfx_val_d => [:ex3_sfx_val_reg, :din]
  port [:ex3_sfx_val_reg, :scout] => :ex3_sfx_val_reg_scout
  port [:ex3_sfx_val_reg, :dout] => :ex3_sfx_val_q

  instance :ex4_sfx_val_reg, TriRlmlatchP
  port :vdd => [:ex4_sfx_val_reg, :vd]
  port :gnd => [:ex4_sfx_val_reg, :gd]
  port :clk => [:ex4_sfx_val_reg, :clk]
  port :rst => [:ex4_sfx_val_reg, :rst]
  port :tiup => [:ex4_sfx_val_reg, :act]
  port :func_sl_force => [:ex4_sfx_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_sfx_val_reg, :thold_b]
  port :d_mode_dc => [:ex4_sfx_val_reg, :d_mode]
  port :sg_0 => [:ex4_sfx_val_reg, :sg]
  port :delay_lclkr_dc => [:ex4_sfx_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_sfx_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_sfx_val_reg, :mpw2_b]
  port :ex4_sfx_val_reg_scin => [:ex4_sfx_val_reg, :scin]
  port :ex4_sfx_val_d => [:ex4_sfx_val_reg, :din]
  port [:ex4_sfx_val_reg, :scout] => :ex4_sfx_val_reg_scout
  port [:ex4_sfx_val_reg, :dout] => :ex4_sfx_val_q

  instance :ex2_ucode_val_reg, TriRlmlatchP
  port :vdd => [:ex2_ucode_val_reg, :vd]
  port :gnd => [:ex2_ucode_val_reg, :gd]
  port :clk => [:ex2_ucode_val_reg, :clk]
  port :rst => [:ex2_ucode_val_reg, :rst]
  port :tiup => [:ex2_ucode_val_reg, :act]
  port :func_sl_force => [:ex2_ucode_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_ucode_val_reg, :thold_b]
  port :d_mode_dc => [:ex2_ucode_val_reg, :d_mode]
  port :sg_0 => [:ex2_ucode_val_reg, :sg]
  port :delay_lclkr_dc => [:ex2_ucode_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ucode_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ucode_val_reg, :mpw2_b]
  port :ex2_ucode_val_reg_scin => [:ex2_ucode_val_reg, :scin]
  port :ex2_ucode_val_d => [:ex2_ucode_val_reg, :din]
  port [:ex2_ucode_val_reg, :scout] => :ex2_ucode_val_reg_scout
  port [:ex2_ucode_val_reg, :dout] => :ex2_ucode_val_q

  instance :ex3_ucode_val_reg, TriRegk23
  port :vdd => [:ex3_ucode_val_reg, :vd]
  port :gnd => [:ex3_ucode_val_reg, :gd]
  port :clk => [:ex3_ucode_val_reg, :clk]
  port :rst => [:ex3_ucode_val_reg, :rst]
  port :tiup => [:ex3_ucode_val_reg, :act]
  port :func_nsl_force => [:ex3_ucode_val_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_ucode_val_reg, :thold_b]
  port :d_mode_dc => [:ex3_ucode_val_reg, :d_mode]
  port :sg_0 => [:ex3_ucode_val_reg, :sg]
  port :delay_lclkr_dc => [:ex3_ucode_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_ucode_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_ucode_val_reg, :mpw2_b]
  port :ex3_ucode_val_reg_scin => [:ex3_ucode_val_reg, :scin]
  port :ex3_ucode_val_d => [:ex3_ucode_val_reg, :din]
  port [:ex3_ucode_val_reg, :scout] => :ex3_ucode_val_reg_scout
  port [:ex3_ucode_val_reg, :dout] => :ex3_ucode_val_q

  instance :ex4_ucode_val_reg, TriRlmlatchP
  port :vdd => [:ex4_ucode_val_reg, :vd]
  port :gnd => [:ex4_ucode_val_reg, :gd]
  port :clk => [:ex4_ucode_val_reg, :clk]
  port :rst => [:ex4_ucode_val_reg, :rst]
  port :tiup => [:ex4_ucode_val_reg, :act]
  port :func_sl_force => [:ex4_ucode_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_ucode_val_reg, :thold_b]
  port :d_mode_dc => [:ex4_ucode_val_reg, :d_mode]
  port :sg_0 => [:ex4_ucode_val_reg, :sg]
  port :delay_lclkr_dc => [:ex4_ucode_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_ucode_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_ucode_val_reg, :mpw2_b]
  port :ex4_ucode_val_reg_scin => [:ex4_ucode_val_reg, :scin]
  port :ex4_ucode_val_d => [:ex4_ucode_val_reg, :din]
  port [:ex4_ucode_val_reg, :scout] => :ex4_ucode_val_reg_scout
  port [:ex4_ucode_val_reg, :dout] => :ex4_ucode_val_q

  instance :ex2_ucode_cnt_reg, TriRlmregP22
  port :vdd => [:ex2_ucode_cnt_reg, :vd]
  port :gnd => [:ex2_ucode_cnt_reg, :gd]
  port :clk => [:ex2_ucode_cnt_reg, :clk]
  port :rst => [:ex2_ucode_cnt_reg, :rst]
  port :ex1_instr_act => [:ex2_ucode_cnt_reg, :act]
  port :func_sl_force => [:ex2_ucode_cnt_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_ucode_cnt_reg, :thold_b]
  port :d_mode_dc => [:ex2_ucode_cnt_reg, :d_mode]
  port :sg_0 => [:ex2_ucode_cnt_reg, :sg]
  port :delay_lclkr_dc => [:ex2_ucode_cnt_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ucode_cnt_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ucode_cnt_reg, :mpw2_b]
  port :ex2_ucode_cnt_reg_scin => [:ex2_ucode_cnt_reg, :scin]
  port :ex2_ucode_cnt_d => [:ex2_ucode_cnt_reg, :din]
  port [:ex2_ucode_cnt_reg, :scout] => :ex2_ucode_cnt_reg_scout
  port [:ex2_ucode_cnt_reg, :dout] => :ex2_ucode_cnt_q

  instance :ex3_ucode_cnt_reg, TriRegk217
  port :vdd => [:ex3_ucode_cnt_reg, :vd]
  port :gnd => [:ex3_ucode_cnt_reg, :gd]
  port :clk => [:ex3_ucode_cnt_reg, :clk]
  port :rst => [:ex3_ucode_cnt_reg, :rst]
  port :ex2_stg_act_q => [:ex3_ucode_cnt_reg, :act]
  port :func_nsl_force => [:ex3_ucode_cnt_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_ucode_cnt_reg, :thold_b]
  port :d_mode_dc => [:ex3_ucode_cnt_reg, :d_mode]
  port :sg_0 => [:ex3_ucode_cnt_reg, :sg]
  port :delay_lclkr_dc => [:ex3_ucode_cnt_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_ucode_cnt_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_ucode_cnt_reg, :mpw2_b]
  port :ex3_ucode_cnt_reg_scin => [:ex3_ucode_cnt_reg, :scin]
  port :ex3_ucode_cnt_d => [:ex3_ucode_cnt_reg, :din]
  port [:ex3_ucode_cnt_reg, :scout] => :ex3_ucode_cnt_reg_scout
  port [:ex3_ucode_cnt_reg, :dout] => :ex3_ucode_cnt_q

  instance :ex2_ucode_op_reg, TriRlmlatchP
  port :vdd => [:ex2_ucode_op_reg, :vd]
  port :gnd => [:ex2_ucode_op_reg, :gd]
  port :clk => [:ex2_ucode_op_reg, :clk]
  port :rst => [:ex2_ucode_op_reg, :rst]
  port :ex1_instr_act => [:ex2_ucode_op_reg, :act]
  port :func_sl_force => [:ex2_ucode_op_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_ucode_op_reg, :thold_b]
  port :d_mode_dc => [:ex2_ucode_op_reg, :d_mode]
  port :sg_0 => [:ex2_ucode_op_reg, :sg]
  port :delay_lclkr_dc => [:ex2_ucode_op_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ucode_op_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ucode_op_reg, :mpw2_b]
  port :ex2_ucode_op_reg_scin => [:ex2_ucode_op_reg, :scin]
  port :ex2_ucode_op_d => [:ex2_ucode_op_reg, :din]
  port [:ex2_ucode_op_reg, :scout] => :ex2_ucode_op_reg_scout
  port [:ex2_ucode_op_reg, :dout] => :ex2_ucode_op_q

  instance :ex3_ucode_op_reg, TriRegk23
  port :vdd => [:ex3_ucode_op_reg, :vd]
  port :gnd => [:ex3_ucode_op_reg, :gd]
  port :clk => [:ex3_ucode_op_reg, :clk]
  port :rst => [:ex3_ucode_op_reg, :rst]
  port :ex2_stg_act_q => [:ex3_ucode_op_reg, :act]
  port :func_nsl_force => [:ex3_ucode_op_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_ucode_op_reg, :thold_b]
  port :d_mode_dc => [:ex3_ucode_op_reg, :d_mode]
  port :sg_0 => [:ex3_ucode_op_reg, :sg]
  port :delay_lclkr_dc => [:ex3_ucode_op_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_ucode_op_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_ucode_op_reg, :mpw2_b]
  port :ex3_ucode_op_reg_scin => [:ex3_ucode_op_reg, :scin]
  port :ex3_ucode_op_d => [:ex3_ucode_op_reg, :din]
  port [:ex3_ucode_op_reg, :scout] => :ex3_ucode_op_reg_scout
  port [:ex3_ucode_op_reg, :dout] => :ex3_ucode_op_q

  instance :ex4_ucode_op_reg, TriRlmlatchP
  port :vdd => [:ex4_ucode_op_reg, :vd]
  port :gnd => [:ex4_ucode_op_reg, :gd]
  port :clk => [:ex4_ucode_op_reg, :clk]
  port :rst => [:ex4_ucode_op_reg, :rst]
  port :ex3_stg_act_q => [:ex4_ucode_op_reg, :act]
  port :func_sl_force => [:ex4_ucode_op_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_ucode_op_reg, :thold_b]
  port :d_mode_dc => [:ex4_ucode_op_reg, :d_mode]
  port :sg_0 => [:ex4_ucode_op_reg, :sg]
  port :delay_lclkr_dc => [:ex4_ucode_op_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_ucode_op_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_ucode_op_reg, :mpw2_b]
  port :ex4_ucode_op_reg_scin => [:ex4_ucode_op_reg, :scin]
  port :ex4_ucode_op_d => [:ex4_ucode_op_reg, :din]
  port [:ex4_ucode_op_reg, :scout] => :ex4_ucode_op_reg_scout
  port [:ex4_ucode_op_reg, :dout] => :ex4_ucode_op_q

  instance :ex6_lq_comp_rpt_reg, TriRlmlatchP
  port :vdd => [:ex6_lq_comp_rpt_reg, :vd]
  port :gnd => [:ex6_lq_comp_rpt_reg, :gd]
  port :clk => [:ex6_lq_comp_rpt_reg, :clk]
  port :rst => [:ex6_lq_comp_rpt_reg, :rst]
  port :tiup => [:ex6_lq_comp_rpt_reg, :act]
  port :func_sl_force => [:ex6_lq_comp_rpt_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_lq_comp_rpt_reg, :thold_b]
  port :d_mode_dc => [:ex6_lq_comp_rpt_reg, :d_mode]
  port :sg_0 => [:ex6_lq_comp_rpt_reg, :sg]
  port :delay_lclkr_dc => [:ex6_lq_comp_rpt_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_lq_comp_rpt_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_lq_comp_rpt_reg, :mpw2_b]
  port :ex6_lq_comp_rpt_reg_scin => [:ex6_lq_comp_rpt_reg, :scin]
  port :ex6_lq_comp_rpt_d => [:ex6_lq_comp_rpt_reg, :din]
  port [:ex6_lq_comp_rpt_reg, :scout] => :ex6_lq_comp_rpt_reg_scout
  port [:ex6_lq_comp_rpt_reg, :dout] => :ex6_lq_comp_rpt_q

  instance :lq0_iu_execute_vld_reg, TriRlmregP29
  port :vdd => [:lq0_iu_execute_vld_reg, :vd]
  port :gnd => [:lq0_iu_execute_vld_reg, :gd]
  port :clk => [:lq0_iu_execute_vld_reg, :clk]
  port :rst => [:lq0_iu_execute_vld_reg, :rst]
  port :tiup => [:lq0_iu_execute_vld_reg, :act]
  port :func_sl_force => [:lq0_iu_execute_vld_reg, :force_t]
  port :func_sl_thold_0_b => [:lq0_iu_execute_vld_reg, :thold_b]
  port :d_mode_dc => [:lq0_iu_execute_vld_reg, :d_mode]
  port :sg_0 => [:lq0_iu_execute_vld_reg, :sg]
  port :delay_lclkr_dc => [:lq0_iu_execute_vld_reg, :delay_lclkr]
  port :mpw1_dc_b => [:lq0_iu_execute_vld_reg, :mpw1_b]
  port :mpw2_dc_b => [:lq0_iu_execute_vld_reg, :mpw2_b]
  port :lq0_iu_execute_vld_reg_scin => [:lq0_iu_execute_vld_reg, :scin]
  port :lq0_iu_execute_vld_d => [:lq0_iu_execute_vld_reg, :din]
  port [:lq0_iu_execute_vld_reg, :scout] => :lq0_iu_execute_vld_reg_scout
  port [:lq0_iu_execute_vld_reg, :dout] => :lq0_iu_execute_vld_q

  instance :lq0_iu_itag_reg, TriRlmregP31
  port :vdd => [:lq0_iu_itag_reg, :vd]
  port :gnd => [:lq0_iu_itag_reg, :gd]
  port :clk => [:lq0_iu_itag_reg, :clk]
  port :rst => [:lq0_iu_itag_reg, :rst]
  port :lq0_iu_act => [:lq0_iu_itag_reg, :act]
  port :func_sl_force => [:lq0_iu_itag_reg, :force_t]
  port :func_sl_thold_0_b => [:lq0_iu_itag_reg, :thold_b]
  port :d_mode_dc => [:lq0_iu_itag_reg, :d_mode]
  port :sg_0 => [:lq0_iu_itag_reg, :sg]
  port :delay_lclkr_dc => [:lq0_iu_itag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:lq0_iu_itag_reg, :mpw1_b]
  port :mpw2_dc_b => [:lq0_iu_itag_reg, :mpw2_b]
  port :lq0_iu_itag_reg_scin => [:lq0_iu_itag_reg, :scin]
  port :lq0_iu_itag_d => [:lq0_iu_itag_reg, :din]
  port [:lq0_iu_itag_reg, :scout] => :lq0_iu_itag_reg_scout
  port [:lq0_iu_itag_reg, :dout] => :lq0_iu_itag_q

  instance :lq0_iu_flush2ucode_type_reg, TriRlmlatchP
  port :vdd => [:lq0_iu_flush2ucode_type_reg, :vd]
  port :gnd => [:lq0_iu_flush2ucode_type_reg, :gd]
  port :clk => [:lq0_iu_flush2ucode_type_reg, :clk]
  port :rst => [:lq0_iu_flush2ucode_type_reg, :rst]
  port :lq0_iu_act => [:lq0_iu_flush2ucode_type_reg, :act]
  port :func_sl_force => [:lq0_iu_flush2ucode_type_reg, :force_t]
  port :func_sl_thold_0_b => [:lq0_iu_flush2ucode_type_reg, :thold_b]
  port :d_mode_dc => [:lq0_iu_flush2ucode_type_reg, :d_mode]
  port :sg_0 => [:lq0_iu_flush2ucode_type_reg, :sg]
  port :delay_lclkr_dc => [:lq0_iu_flush2ucode_type_reg, :delay_lclkr]
  port :mpw1_dc_b => [:lq0_iu_flush2ucode_type_reg, :mpw1_b]
  port :mpw2_dc_b => [:lq0_iu_flush2ucode_type_reg, :mpw2_b]
  port :lq0_iu_flush2ucode_type_reg_scin => [:lq0_iu_flush2ucode_type_reg, :scin]
  port :lq0_iu_flush2ucode_type_d => [:lq0_iu_flush2ucode_type_reg, :din]
  port [:lq0_iu_flush2ucode_type_reg, :scout] => :lq0_iu_flush2ucode_type_reg_scout
  port [:lq0_iu_flush2ucode_type_reg, :dout] => :lq0_iu_flush2ucode_type_q

  instance :lq0_iu_recirc_val_reg, TriRlmregP29
  port :vdd => [:lq0_iu_recirc_val_reg, :vd]
  port :gnd => [:lq0_iu_recirc_val_reg, :gd]
  port :clk => [:lq0_iu_recirc_val_reg, :clk]
  port :rst => [:lq0_iu_recirc_val_reg, :rst]
  port :tiup => [:lq0_iu_recirc_val_reg, :act]
  port :func_sl_force => [:lq0_iu_recirc_val_reg, :force_t]
  port :func_sl_thold_0_b => [:lq0_iu_recirc_val_reg, :thold_b]
  port :d_mode_dc => [:lq0_iu_recirc_val_reg, :d_mode]
  port :sg_0 => [:lq0_iu_recirc_val_reg, :sg]
  port :delay_lclkr_dc => [:lq0_iu_recirc_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:lq0_iu_recirc_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:lq0_iu_recirc_val_reg, :mpw2_b]
  port :lq0_iu_recirc_val_reg_scin => [:lq0_iu_recirc_val_reg, :scin]
  port :lq0_iu_recirc_val_d => [:lq0_iu_recirc_val_reg, :din]
  port [:lq0_iu_recirc_val_reg, :scout] => :lq0_iu_recirc_val_reg_scout
  port [:lq0_iu_recirc_val_reg, :dout] => :lq0_iu_recirc_val_q

  instance :lq0_iu_flush2ucode_reg, TriRlmlatchP
  port :vdd => [:lq0_iu_flush2ucode_reg, :vd]
  port :gnd => [:lq0_iu_flush2ucode_reg, :gd]
  port :clk => [:lq0_iu_flush2ucode_reg, :clk]
  port :rst => [:lq0_iu_flush2ucode_reg, :rst]
  port :lq0_iu_act => [:lq0_iu_flush2ucode_reg, :act]
  port :func_sl_force => [:lq0_iu_flush2ucode_reg, :force_t]
  port :func_sl_thold_0_b => [:lq0_iu_flush2ucode_reg, :thold_b]
  port :d_mode_dc => [:lq0_iu_flush2ucode_reg, :d_mode]
  port :sg_0 => [:lq0_iu_flush2ucode_reg, :sg]
  port :delay_lclkr_dc => [:lq0_iu_flush2ucode_reg, :delay_lclkr]
  port :mpw1_dc_b => [:lq0_iu_flush2ucode_reg, :mpw1_b]
  port :mpw2_dc_b => [:lq0_iu_flush2ucode_reg, :mpw2_b]
  port :lq0_iu_flush2ucode_reg_scin => [:lq0_iu_flush2ucode_reg, :scin]
  port :lq0_iu_flush2ucode_d => [:lq0_iu_flush2ucode_reg, :din]
  port [:lq0_iu_flush2ucode_reg, :scout] => :lq0_iu_flush2ucode_reg_scout
  port [:lq0_iu_flush2ucode_reg, :dout] => :lq0_iu_flush2ucode_q

  instance :lq0_iu_dear_val_reg, TriRlmregP29
  port :vdd => [:lq0_iu_dear_val_reg, :vd]
  port :gnd => [:lq0_iu_dear_val_reg, :gd]
  port :clk => [:lq0_iu_dear_val_reg, :clk]
  port :rst => [:lq0_iu_dear_val_reg, :rst]
  port :tiup => [:lq0_iu_dear_val_reg, :act]
  port :func_sl_force => [:lq0_iu_dear_val_reg, :force_t]
  port :func_sl_thold_0_b => [:lq0_iu_dear_val_reg, :thold_b]
  port :d_mode_dc => [:lq0_iu_dear_val_reg, :d_mode]
  port :sg_0 => [:lq0_iu_dear_val_reg, :sg]
  port :delay_lclkr_dc => [:lq0_iu_dear_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:lq0_iu_dear_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:lq0_iu_dear_val_reg, :mpw2_b]
  port :lq0_iu_dear_val_reg_scin => [:lq0_iu_dear_val_reg, :scin]
  port :lq0_iu_dear_val_d => [:lq0_iu_dear_val_reg, :din]
  port [:lq0_iu_dear_val_reg, :scout] => :lq0_iu_dear_val_reg_scout
  port [:lq0_iu_dear_val_reg, :dout] => :lq0_iu_dear_val_q

  instance :lq0_iu_eff_addr_reg, TriRlmregP
  port :vdd => [:lq0_iu_eff_addr_reg, :vd]
  port :gnd => [:lq0_iu_eff_addr_reg, :gd]
  port :clk => [:lq0_iu_eff_addr_reg, :clk]
  port :rst => [:lq0_iu_eff_addr_reg, :rst]
  port :lq0_iu_act => [:lq0_iu_eff_addr_reg, :act]
  port :func_sl_force => [:lq0_iu_eff_addr_reg, :force_t]
  port :func_sl_thold_0_b => [:lq0_iu_eff_addr_reg, :thold_b]
  port :d_mode_dc => [:lq0_iu_eff_addr_reg, :d_mode]
  port :sg_0 => [:lq0_iu_eff_addr_reg, :sg]
  port :delay_lclkr_dc => [:lq0_iu_eff_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:lq0_iu_eff_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:lq0_iu_eff_addr_reg, :mpw2_b]
  port :lq0_iu_eff_addr_reg_scin => [:lq0_iu_eff_addr_reg, :scin]
  port :lq0_iu_eff_addr_d => [:lq0_iu_eff_addr_reg, :din]
  port [:lq0_iu_eff_addr_reg, :scout] => :lq0_iu_eff_addr_reg_scout
  port [:lq0_iu_eff_addr_reg, :dout] => :lq0_iu_eff_addr_q

  instance :lq0_iu_n_flush_reg, TriRlmlatchP
  port :vdd => [:lq0_iu_n_flush_reg, :vd]
  port :gnd => [:lq0_iu_n_flush_reg, :gd]
  port :clk => [:lq0_iu_n_flush_reg, :clk]
  port :rst => [:lq0_iu_n_flush_reg, :rst]
  port :lq0_iu_act => [:lq0_iu_n_flush_reg, :act]
  port :func_sl_force => [:lq0_iu_n_flush_reg, :force_t]
  port :func_sl_thold_0_b => [:lq0_iu_n_flush_reg, :thold_b]
  port :d_mode_dc => [:lq0_iu_n_flush_reg, :d_mode]
  port :sg_0 => [:lq0_iu_n_flush_reg, :sg]
  port :delay_lclkr_dc => [:lq0_iu_n_flush_reg, :delay_lclkr]
  port :mpw1_dc_b => [:lq0_iu_n_flush_reg, :mpw1_b]
  port :mpw2_dc_b => [:lq0_iu_n_flush_reg, :mpw2_b]
  port :lq0_iu_n_flush_reg_scin => [:lq0_iu_n_flush_reg, :scin]
  port :lq0_iu_n_flush_d => [:lq0_iu_n_flush_reg, :din]
  port [:lq0_iu_n_flush_reg, :scout] => :lq0_iu_n_flush_reg_scout
  port [:lq0_iu_n_flush_reg, :dout] => :lq0_iu_n_flush_q

  instance :lq0_iu_np1_flush_reg, TriRlmlatchP
  port :vdd => [:lq0_iu_np1_flush_reg, :vd]
  port :gnd => [:lq0_iu_np1_flush_reg, :gd]
  port :clk => [:lq0_iu_np1_flush_reg, :clk]
  port :rst => [:lq0_iu_np1_flush_reg, :rst]
  port :lq0_iu_act => [:lq0_iu_np1_flush_reg, :act]
  port :func_sl_force => [:lq0_iu_np1_flush_reg, :force_t]
  port :func_sl_thold_0_b => [:lq0_iu_np1_flush_reg, :thold_b]
  port :d_mode_dc => [:lq0_iu_np1_flush_reg, :d_mode]
  port :sg_0 => [:lq0_iu_np1_flush_reg, :sg]
  port :delay_lclkr_dc => [:lq0_iu_np1_flush_reg, :delay_lclkr]
  port :mpw1_dc_b => [:lq0_iu_np1_flush_reg, :mpw1_b]
  port :mpw2_dc_b => [:lq0_iu_np1_flush_reg, :mpw2_b]
  port :lq0_iu_np1_flush_reg_scin => [:lq0_iu_np1_flush_reg, :scin]
  port :lq0_iu_np1_flush_d => [:lq0_iu_np1_flush_reg, :din]
  port [:lq0_iu_np1_flush_reg, :scout] => :lq0_iu_np1_flush_reg_scout
  port [:lq0_iu_np1_flush_reg, :dout] => :lq0_iu_np1_flush_q

  instance :lq0_iu_exception_val_reg, TriRlmlatchP
  port :vdd => [:lq0_iu_exception_val_reg, :vd]
  port :gnd => [:lq0_iu_exception_val_reg, :gd]
  port :clk => [:lq0_iu_exception_val_reg, :clk]
  port :rst => [:lq0_iu_exception_val_reg, :rst]
  port :lq0_iu_act => [:lq0_iu_exception_val_reg, :act]
  port :func_sl_force => [:lq0_iu_exception_val_reg, :force_t]
  port :func_sl_thold_0_b => [:lq0_iu_exception_val_reg, :thold_b]
  port :d_mode_dc => [:lq0_iu_exception_val_reg, :d_mode]
  port :sg_0 => [:lq0_iu_exception_val_reg, :sg]
  port :delay_lclkr_dc => [:lq0_iu_exception_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:lq0_iu_exception_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:lq0_iu_exception_val_reg, :mpw2_b]
  port :lq0_iu_exception_val_reg_scin => [:lq0_iu_exception_val_reg, :scin]
  port :lq0_iu_exception_val_d => [:lq0_iu_exception_val_reg, :din]
  port [:lq0_iu_exception_val_reg, :scout] => :lq0_iu_exception_val_reg_scout
  port [:lq0_iu_exception_val_reg, :dout] => :lq0_iu_exception_val_q

  instance :lq0_iu_exception_reg, TriRlmregP3
  port :vdd => [:lq0_iu_exception_reg, :vd]
  port :gnd => [:lq0_iu_exception_reg, :gd]
  port :clk => [:lq0_iu_exception_reg, :clk]
  port :rst => [:lq0_iu_exception_reg, :rst]
  port :lq0_iu_act => [:lq0_iu_exception_reg, :act]
  port :func_sl_force => [:lq0_iu_exception_reg, :force_t]
  port :func_sl_thold_0_b => [:lq0_iu_exception_reg, :thold_b]
  port :d_mode_dc => [:lq0_iu_exception_reg, :d_mode]
  port :sg_0 => [:lq0_iu_exception_reg, :sg]
  port :delay_lclkr_dc => [:lq0_iu_exception_reg, :delay_lclkr]
  port :mpw1_dc_b => [:lq0_iu_exception_reg, :mpw1_b]
  port :mpw2_dc_b => [:lq0_iu_exception_reg, :mpw2_b]
  port :lq0_iu_exception_reg_scin => [:lq0_iu_exception_reg, :scin]
  port :lq0_iu_exception_d => [:lq0_iu_exception_reg, :din]
  port [:lq0_iu_exception_reg, :scout] => :lq0_iu_exception_reg_scout
  port [:lq0_iu_exception_reg, :dout] => :lq0_iu_exception_q

  instance :lq0_iu_dacr_type_reg, TriRlmlatchP
  port :vdd => [:lq0_iu_dacr_type_reg, :vd]
  port :gnd => [:lq0_iu_dacr_type_reg, :gd]
  port :clk => [:lq0_iu_dacr_type_reg, :clk]
  port :rst => [:lq0_iu_dacr_type_reg, :rst]
  port :lq0_iu_act => [:lq0_iu_dacr_type_reg, :act]
  port :func_sl_force => [:lq0_iu_dacr_type_reg, :force_t]
  port :func_sl_thold_0_b => [:lq0_iu_dacr_type_reg, :thold_b]
  port :d_mode_dc => [:lq0_iu_dacr_type_reg, :d_mode]
  port :sg_0 => [:lq0_iu_dacr_type_reg, :sg]
  port :delay_lclkr_dc => [:lq0_iu_dacr_type_reg, :delay_lclkr]
  port :mpw1_dc_b => [:lq0_iu_dacr_type_reg, :mpw1_b]
  port :mpw2_dc_b => [:lq0_iu_dacr_type_reg, :mpw2_b]
  port :lq0_iu_dacr_type_reg_scin => [:lq0_iu_dacr_type_reg, :scin]
  port :lq0_iu_dacr_type_d => [:lq0_iu_dacr_type_reg, :din]
  port [:lq0_iu_dacr_type_reg, :scout] => :lq0_iu_dacr_type_reg_scout
  port [:lq0_iu_dacr_type_reg, :dout] => :lq0_iu_dacr_type_q

  instance :lq0_iu_dacrw_reg, TriRlmregP14
  port :vdd => [:lq0_iu_dacrw_reg, :vd]
  port :gnd => [:lq0_iu_dacrw_reg, :gd]
  port :clk => [:lq0_iu_dacrw_reg, :clk]
  port :rst => [:lq0_iu_dacrw_reg, :rst]
  port :lq0_iu_act => [:lq0_iu_dacrw_reg, :act]
  port :func_sl_force => [:lq0_iu_dacrw_reg, :force_t]
  port :func_sl_thold_0_b => [:lq0_iu_dacrw_reg, :thold_b]
  port :d_mode_dc => [:lq0_iu_dacrw_reg, :d_mode]
  port :sg_0 => [:lq0_iu_dacrw_reg, :sg]
  port :delay_lclkr_dc => [:lq0_iu_dacrw_reg, :delay_lclkr]
  port :mpw1_dc_b => [:lq0_iu_dacrw_reg, :mpw1_b]
  port :mpw2_dc_b => [:lq0_iu_dacrw_reg, :mpw2_b]
  port :lq0_iu_dacrw_reg_scin => [:lq0_iu_dacrw_reg, :scin]
  port :lq0_iu_dacrw_d => [:lq0_iu_dacrw_reg, :din]
  port [:lq0_iu_dacrw_reg, :scout] => :lq0_iu_dacrw_reg_scout
  port [:lq0_iu_dacrw_reg, :dout] => :lq0_iu_dacrw_q

  instance :lq0_iu_instr_reg, TriRlmregP26
  port :vdd => [:lq0_iu_instr_reg, :vd]
  port :gnd => [:lq0_iu_instr_reg, :gd]
  port :clk => [:lq0_iu_instr_reg, :clk]
  port :rst => [:lq0_iu_instr_reg, :rst]
  port :lq0_iu_act => [:lq0_iu_instr_reg, :act]
  port :func_sl_force => [:lq0_iu_instr_reg, :force_t]
  port :func_sl_thold_0_b => [:lq0_iu_instr_reg, :thold_b]
  port :d_mode_dc => [:lq0_iu_instr_reg, :d_mode]
  port :sg_0 => [:lq0_iu_instr_reg, :sg]
  port :delay_lclkr_dc => [:lq0_iu_instr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:lq0_iu_instr_reg, :mpw1_b]
  port :mpw2_dc_b => [:lq0_iu_instr_reg, :mpw2_b]
  port :lq0_iu_instr_reg_scin => [:lq0_iu_instr_reg, :scin]
  port :lq0_iu_instr_d => [:lq0_iu_instr_reg, :din]
  port [:lq0_iu_instr_reg, :scout] => :lq0_iu_instr_reg_scout
  port [:lq0_iu_instr_reg, :dout] => :lq0_iu_instr_q

  instance :ex5_spec_load_miss_reg, TriRegk23
  port :vdd => [:ex5_spec_load_miss_reg, :vd]
  port :gnd => [:ex5_spec_load_miss_reg, :gd]
  port :clk => [:ex5_spec_load_miss_reg, :clk]
  port :rst => [:ex5_spec_load_miss_reg, :rst]
  port :tiup => [:ex5_spec_load_miss_reg, :act]
  port :func_nsl_force => [:ex5_spec_load_miss_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_spec_load_miss_reg, :thold_b]
  port :d_mode_dc => [:ex5_spec_load_miss_reg, :d_mode]
  port :sg_0 => [:ex5_spec_load_miss_reg, :sg]
  port :delay_lclkr_dc => [:ex5_spec_load_miss_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_spec_load_miss_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_spec_load_miss_reg, :mpw2_b]
  port :ex5_spec_load_miss_reg_scin => [:ex5_spec_load_miss_reg, :scin]
  port :ex5_spec_load_miss_d => [:ex5_spec_load_miss_reg, :din]
  port [:ex5_spec_load_miss_reg, :scout] => :ex5_spec_load_miss_reg_scout
  port [:ex5_spec_load_miss_reg, :dout] => :ex5_spec_load_miss_q

  instance :ex5_spec_itag_vld_reg, TriRlmlatchP
  port :vdd => [:ex5_spec_itag_vld_reg, :vd]
  port :gnd => [:ex5_spec_itag_vld_reg, :gd]
  port :clk => [:ex5_spec_itag_vld_reg, :clk]
  port :rst => [:ex5_spec_itag_vld_reg, :rst]
  port :tiup => [:ex5_spec_itag_vld_reg, :act]
  port :func_sl_force => [:ex5_spec_itag_vld_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_spec_itag_vld_reg, :thold_b]
  port :d_mode_dc => [:ex5_spec_itag_vld_reg, :d_mode]
  port :sg_0 => [:ex5_spec_itag_vld_reg, :sg]
  port :delay_lclkr_dc => [:ex5_spec_itag_vld_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_spec_itag_vld_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_spec_itag_vld_reg, :mpw2_b]
  port :ex5_spec_itag_vld_reg_scin => [:ex5_spec_itag_vld_reg, :scin]
  port :ex5_spec_itag_vld_d => [:ex5_spec_itag_vld_reg, :din]
  port [:ex5_spec_itag_vld_reg, :scout] => :ex5_spec_itag_vld_reg_scout
  port [:ex5_spec_itag_vld_reg, :dout] => :ex5_spec_itag_vld_q

  instance :ex5_spec_itag_reg, TriRegk219
  port :vdd => [:ex5_spec_itag_reg, :vd]
  port :gnd => [:ex5_spec_itag_reg, :gd]
  port :clk => [:ex5_spec_itag_reg, :clk]
  port :rst => [:ex5_spec_itag_reg, :rst]
  port :tiup => [:ex5_spec_itag_reg, :act]
  port :func_nsl_force => [:ex5_spec_itag_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_spec_itag_reg, :thold_b]
  port :d_mode_dc => [:ex5_spec_itag_reg, :d_mode]
  port :sg_0 => [:ex5_spec_itag_reg, :sg]
  port :delay_lclkr_dc => [:ex5_spec_itag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_spec_itag_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_spec_itag_reg, :mpw2_b]
  port :ex5_spec_itag_reg_scin => [:ex5_spec_itag_reg, :scin]
  port :ex5_spec_itag_d => [:ex5_spec_itag_reg, :din]
  port [:ex5_spec_itag_reg, :scout] => :ex5_spec_itag_reg_scout
  port [:ex5_spec_itag_reg, :dout] => :ex5_spec_itag_q

  instance :ex5_spec_tid_reg, TriRegk23
  port :vdd => [:ex5_spec_tid_reg, :vd]
  port :gnd => [:ex5_spec_tid_reg, :gd]
  port :clk => [:ex5_spec_tid_reg, :clk]
  port :rst => [:ex5_spec_tid_reg, :rst]
  port :tiup => [:ex5_spec_tid_reg, :act]
  port :func_nsl_force => [:ex5_spec_tid_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_spec_tid_reg, :thold_b]
  port :d_mode_dc => [:ex5_spec_tid_reg, :d_mode]
  port :sg_0 => [:ex5_spec_tid_reg, :sg]
  port :delay_lclkr_dc => [:ex5_spec_tid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_spec_tid_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_spec_tid_reg, :mpw2_b]
  port :ex5_spec_tid_reg_scin => [:ex5_spec_tid_reg, :scin]
  port :ex5_spec_tid_d => [:ex5_spec_tid_reg, :din]
  port [:ex5_spec_tid_reg, :scout] => :ex5_spec_tid_reg_scout
  port [:ex5_spec_tid_reg, :dout] => :ex5_spec_tid_q

  instance :ex5_blk_pf_load_reg, TriRegk23
  port :vdd => [:ex5_blk_pf_load_reg, :vd]
  port :gnd => [:ex5_blk_pf_load_reg, :gd]
  port :clk => [:ex5_blk_pf_load_reg, :clk]
  port :rst => [:ex5_blk_pf_load_reg, :rst]
  port :tiup => [:ex5_blk_pf_load_reg, :act]
  port :func_nsl_force => [:ex5_blk_pf_load_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_blk_pf_load_reg, :thold_b]
  port :d_mode_dc => [:ex5_blk_pf_load_reg, :d_mode]
  port :sg_0 => [:ex5_blk_pf_load_reg, :sg]
  port :delay_lclkr_dc => [:ex5_blk_pf_load_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_blk_pf_load_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_blk_pf_load_reg, :mpw2_b]
  port :ex5_blk_pf_load_reg_scin => [:ex5_blk_pf_load_reg, :scin]
  port :ex5_blk_pf_load_d => [:ex5_blk_pf_load_reg, :din]
  port [:ex5_blk_pf_load_reg, :scout] => :ex5_blk_pf_load_reg_scout
  port [:ex5_blk_pf_load_reg, :dout] => :ex5_blk_pf_load_q

  instance :ex5_lq_wNComp_val_reg, TriRegk23
  port :vdd => [:ex5_lq_wNComp_val_reg, :vd]
  port :gnd => [:ex5_lq_wNComp_val_reg, :gd]
  port :clk => [:ex5_lq_wNComp_val_reg, :clk]
  port :rst => [:ex5_lq_wNComp_val_reg, :rst]
  port :tiup => [:ex5_lq_wNComp_val_reg, :act]
  port :func_nsl_force => [:ex5_lq_wNComp_val_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_lq_wNComp_val_reg, :thold_b]
  port :d_mode_dc => [:ex5_lq_wNComp_val_reg, :d_mode]
  port :sg_0 => [:ex5_lq_wNComp_val_reg, :sg]
  port :delay_lclkr_dc => [:ex5_lq_wNComp_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_lq_wNComp_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_lq_wNComp_val_reg, :mpw2_b]
  port :ex5_lq_wNComp_val_reg_scin => [:ex5_lq_wNComp_val_reg, :scin]
  port :ex5_lq_wNComp_val_d => [:ex5_lq_wNComp_val_reg, :din]
  port [:ex5_lq_wNComp_val_reg, :scout] => :ex5_lq_wNComp_val_reg_scout
  port [:ex5_lq_wNComp_val_reg, :dout] => :ex5_lq_wNComp_val_q

  instance :ex6_lq_wNComp_val_reg, TriRlmlatchP
  port :vdd => [:ex6_lq_wNComp_val_reg, :vd]
  port :gnd => [:ex6_lq_wNComp_val_reg, :gd]
  port :clk => [:ex6_lq_wNComp_val_reg, :clk]
  port :rst => [:ex6_lq_wNComp_val_reg, :rst]
  port :ex5_stg_act_q => [:ex6_lq_wNComp_val_reg, :act]
  port :func_sl_force => [:ex6_lq_wNComp_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_lq_wNComp_val_reg, :thold_b]
  port :d_mode_dc => [:ex6_lq_wNComp_val_reg, :d_mode]
  port :sg_0 => [:ex6_lq_wNComp_val_reg, :sg]
  port :delay_lclkr_dc => [:ex6_lq_wNComp_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_lq_wNComp_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_lq_wNComp_val_reg, :mpw2_b]
  port :ex6_lq_wNComp_val_reg_scin => [:ex6_lq_wNComp_val_reg, :scin]
  port :ex6_lq_wNComp_val_d => [:ex6_lq_wNComp_val_reg, :din]
  port [:ex6_lq_wNComp_val_reg, :scout] => :ex6_lq_wNComp_val_reg_scout
  port [:ex6_lq_wNComp_val_reg, :dout] => :ex6_lq_wNComp_val_q

  instance :ex5_wNComp_ord_reg, TriRegk23
  port :vdd => [:ex5_wNComp_ord_reg, :vd]
  port :gnd => [:ex5_wNComp_ord_reg, :gd]
  port :clk => [:ex5_wNComp_ord_reg, :clk]
  port :rst => [:ex5_wNComp_ord_reg, :rst]
  port :tiup => [:ex5_wNComp_ord_reg, :act]
  port :func_nsl_force => [:ex5_wNComp_ord_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_wNComp_ord_reg, :thold_b]
  port :d_mode_dc => [:ex5_wNComp_ord_reg, :d_mode]
  port :sg_0 => [:ex5_wNComp_ord_reg, :sg]
  port :delay_lclkr_dc => [:ex5_wNComp_ord_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_wNComp_ord_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_wNComp_ord_reg, :mpw2_b]
  port :ex5_wNComp_ord_reg_scin => [:ex5_wNComp_ord_reg, :scin]
  port :ex5_wNComp_ord_d => [:ex5_wNComp_ord_reg, :din]
  port [:ex5_wNComp_ord_reg, :scout] => :ex5_wNComp_ord_reg_scout
  port [:ex5_wNComp_ord_reg, :dout] => :ex5_wNComp_ord_q

  instance :ex5_restart_val_reg, TriRegk23
  port :vdd => [:ex5_restart_val_reg, :vd]
  port :gnd => [:ex5_restart_val_reg, :gd]
  port :clk => [:ex5_restart_val_reg, :clk]
  port :rst => [:ex5_restart_val_reg, :rst]
  port :tiup => [:ex5_restart_val_reg, :act]
  port :func_nsl_force => [:ex5_restart_val_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_restart_val_reg, :thold_b]
  port :d_mode_dc => [:ex5_restart_val_reg, :d_mode]
  port :sg_0 => [:ex5_restart_val_reg, :sg]
  port :delay_lclkr_dc => [:ex5_restart_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_restart_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_restart_val_reg, :mpw2_b]
  port :ex5_restart_val_reg_scin => [:ex5_restart_val_reg, :scin]
  port :ex5_restart_val_d => [:ex5_restart_val_reg, :din]
  port [:ex5_restart_val_reg, :scout] => :ex5_restart_val_reg_scout
  port [:ex5_restart_val_reg, :dout] => :ex5_restart_val_q

  instance :ex5_derat_restart_reg, TriRlmlatchP
  port :vdd => [:ex5_derat_restart_reg, :vd]
  port :gnd => [:ex5_derat_restart_reg, :gd]
  port :clk => [:ex5_derat_restart_reg, :clk]
  port :rst => [:ex5_derat_restart_reg, :rst]
  port :ex4_stg_act_q => [:ex5_derat_restart_reg, :act]
  port :func_sl_force => [:ex5_derat_restart_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_derat_restart_reg, :thold_b]
  port :d_mode_dc => [:ex5_derat_restart_reg, :d_mode]
  port :sg_0 => [:ex5_derat_restart_reg, :sg]
  port :delay_lclkr_dc => [:ex5_derat_restart_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_derat_restart_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_derat_restart_reg, :mpw2_b]
  port :ex5_derat_restart_reg_scin => [:ex5_derat_restart_reg, :scin]
  port :ex5_derat_restart_d => [:ex5_derat_restart_reg, :din]
  port [:ex5_derat_restart_reg, :scout] => :ex5_derat_restart_reg_scout
  port [:ex5_derat_restart_reg, :dout] => :ex5_derat_restart_q

  instance :ex6_derat_restart_reg, TriRlmlatchP
  port :vdd => [:ex6_derat_restart_reg, :vd]
  port :gnd => [:ex6_derat_restart_reg, :gd]
  port :clk => [:ex6_derat_restart_reg, :clk]
  port :rst => [:ex6_derat_restart_reg, :rst]
  port :ex5_stg_act_q => [:ex6_derat_restart_reg, :act]
  port :func_sl_force => [:ex6_derat_restart_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_derat_restart_reg, :thold_b]
  port :d_mode_dc => [:ex6_derat_restart_reg, :d_mode]
  port :sg_0 => [:ex6_derat_restart_reg, :sg]
  port :delay_lclkr_dc => [:ex6_derat_restart_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_derat_restart_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_derat_restart_reg, :mpw2_b]
  port :ex6_derat_restart_reg_scin => [:ex6_derat_restart_reg, :scin]
  port :ex6_derat_restart_d => [:ex6_derat_restart_reg, :din]
  port [:ex6_derat_restart_reg, :scout] => :ex6_derat_restart_reg_scout
  port [:ex6_derat_restart_reg, :dout] => :ex6_derat_restart_q

  instance :ex5_dir_restart_reg, TriRlmlatchP
  port :vdd => [:ex5_dir_restart_reg, :vd]
  port :gnd => [:ex5_dir_restart_reg, :gd]
  port :clk => [:ex5_dir_restart_reg, :clk]
  port :rst => [:ex5_dir_restart_reg, :rst]
  port :ex4_stg_act_q => [:ex5_dir_restart_reg, :act]
  port :func_sl_force => [:ex5_dir_restart_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_dir_restart_reg, :thold_b]
  port :d_mode_dc => [:ex5_dir_restart_reg, :d_mode]
  port :sg_0 => [:ex5_dir_restart_reg, :sg]
  port :delay_lclkr_dc => [:ex5_dir_restart_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_dir_restart_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_dir_restart_reg, :mpw2_b]
  port :ex5_dir_restart_reg_scin => [:ex5_dir_restart_reg, :scin]
  port :ex5_dir_restart_d => [:ex5_dir_restart_reg, :din]
  port [:ex5_dir_restart_reg, :scout] => :ex5_dir_restart_reg_scout
  port [:ex5_dir_restart_reg, :dout] => :ex5_dir_restart_q

  instance :ex6_dir_restart_reg, TriRlmlatchP
  port :vdd => [:ex6_dir_restart_reg, :vd]
  port :gnd => [:ex6_dir_restart_reg, :gd]
  port :clk => [:ex6_dir_restart_reg, :clk]
  port :rst => [:ex6_dir_restart_reg, :rst]
  port :ex5_stg_act_q => [:ex6_dir_restart_reg, :act]
  port :func_sl_force => [:ex6_dir_restart_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_dir_restart_reg, :thold_b]
  port :d_mode_dc => [:ex6_dir_restart_reg, :d_mode]
  port :sg_0 => [:ex6_dir_restart_reg, :sg]
  port :delay_lclkr_dc => [:ex6_dir_restart_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_dir_restart_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_dir_restart_reg, :mpw2_b]
  port :ex6_dir_restart_reg_scin => [:ex6_dir_restart_reg, :scin]
  port :ex6_dir_restart_d => [:ex6_dir_restart_reg, :din]
  port [:ex6_dir_restart_reg, :scout] => :ex6_dir_restart_reg_scout
  port [:ex6_dir_restart_reg, :dout] => :ex6_dir_restart_q

  instance :ex5_dec_restart_reg, TriRlmlatchP
  port :vdd => [:ex5_dec_restart_reg, :vd]
  port :gnd => [:ex5_dec_restart_reg, :gd]
  port :clk => [:ex5_dec_restart_reg, :clk]
  port :rst => [:ex5_dec_restart_reg, :rst]
  port :ex4_stg_act_q => [:ex5_dec_restart_reg, :act]
  port :func_sl_force => [:ex5_dec_restart_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_dec_restart_reg, :thold_b]
  port :d_mode_dc => [:ex5_dec_restart_reg, :d_mode]
  port :sg_0 => [:ex5_dec_restart_reg, :sg]
  port :delay_lclkr_dc => [:ex5_dec_restart_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_dec_restart_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_dec_restart_reg, :mpw2_b]
  port :ex5_dec_restart_reg_scin => [:ex5_dec_restart_reg, :scin]
  port :ex5_dec_restart_d => [:ex5_dec_restart_reg, :din]
  port [:ex5_dec_restart_reg, :scout] => :ex5_dec_restart_reg_scout
  port [:ex5_dec_restart_reg, :dout] => :ex5_dec_restart_q

  instance :ex6_dec_restart_reg, TriRlmlatchP
  port :vdd => [:ex6_dec_restart_reg, :vd]
  port :gnd => [:ex6_dec_restart_reg, :gd]
  port :clk => [:ex6_dec_restart_reg, :clk]
  port :rst => [:ex6_dec_restart_reg, :rst]
  port :ex5_stg_act_q => [:ex6_dec_restart_reg, :act]
  port :func_sl_force => [:ex6_dec_restart_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_dec_restart_reg, :thold_b]
  port :d_mode_dc => [:ex6_dec_restart_reg, :d_mode]
  port :sg_0 => [:ex6_dec_restart_reg, :sg]
  port :delay_lclkr_dc => [:ex6_dec_restart_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_dec_restart_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_dec_restart_reg, :mpw2_b]
  port :ex6_dec_restart_reg_scin => [:ex6_dec_restart_reg, :scin]
  port :ex6_dec_restart_d => [:ex6_dec_restart_reg, :din]
  port [:ex6_dec_restart_reg, :scout] => :ex6_dec_restart_reg_scout
  port [:ex6_dec_restart_reg, :dout] => :ex6_dec_restart_q

  instance :ex4_derat_itagHit_reg, TriRlmlatchP
  port :vdd => [:ex4_derat_itagHit_reg, :vd]
  port :gnd => [:ex4_derat_itagHit_reg, :gd]
  port :clk => [:ex4_derat_itagHit_reg, :clk]
  port :rst => [:ex4_derat_itagHit_reg, :rst]
  port :tiup => [:ex4_derat_itagHit_reg, :act]
  port :func_sl_force => [:ex4_derat_itagHit_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_derat_itagHit_reg, :thold_b]
  port :d_mode_dc => [:ex4_derat_itagHit_reg, :d_mode]
  port :sg_0 => [:ex4_derat_itagHit_reg, :sg]
  port :delay_lclkr_dc => [:ex4_derat_itagHit_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_derat_itagHit_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_derat_itagHit_reg, :mpw2_b]
  port :ex4_derat_itagHit_reg_scin => [:ex4_derat_itagHit_reg, :scin]
  port :ex4_derat_itagHit_d => [:ex4_derat_itagHit_reg, :din]
  port [:ex4_derat_itagHit_reg, :scout] => :ex4_derat_itagHit_reg_scout
  port [:ex4_derat_itagHit_reg, :dout] => :ex4_derat_itagHit_q

  instance :ex6_stq_restart_val_reg, TriRlmlatchP
  port :vdd => [:ex6_stq_restart_val_reg, :vd]
  port :gnd => [:ex6_stq_restart_val_reg, :gd]
  port :clk => [:ex6_stq_restart_val_reg, :clk]
  port :rst => [:ex6_stq_restart_val_reg, :rst]
  port :ex5_stg_act_q => [:ex6_stq_restart_val_reg, :act]
  port :func_sl_force => [:ex6_stq_restart_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_stq_restart_val_reg, :thold_b]
  port :d_mode_dc => [:ex6_stq_restart_val_reg, :d_mode]
  port :sg_0 => [:ex6_stq_restart_val_reg, :sg]
  port :delay_lclkr_dc => [:ex6_stq_restart_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_stq_restart_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_stq_restart_val_reg, :mpw2_b]
  port :ex6_stq_restart_val_reg_scin => [:ex6_stq_restart_val_reg, :scin]
  port :ex6_stq_restart_val_d => [:ex6_stq_restart_val_reg, :din]
  port [:ex6_stq_restart_val_reg, :scout] => :ex6_stq_restart_val_reg_scout
  port [:ex6_stq_restart_val_reg, :dout] => :ex6_stq_restart_val_q

  instance :ex6_restart_val_reg, TriRlmlatchP
  port :vdd => [:ex6_restart_val_reg, :vd]
  port :gnd => [:ex6_restart_val_reg, :gd]
  port :clk => [:ex6_restart_val_reg, :clk]
  port :rst => [:ex6_restart_val_reg, :rst]
  port :ex5_stg_act_q => [:ex6_restart_val_reg, :act]
  port :func_sl_force => [:ex6_restart_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_restart_val_reg, :thold_b]
  port :d_mode_dc => [:ex6_restart_val_reg, :d_mode]
  port :sg_0 => [:ex6_restart_val_reg, :sg]
  port :delay_lclkr_dc => [:ex6_restart_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_restart_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_restart_val_reg, :mpw2_b]
  port :ex6_restart_val_reg_scin => [:ex6_restart_val_reg, :scin]
  port :ex6_restart_val_d => [:ex6_restart_val_reg, :din]
  port [:ex6_restart_val_reg, :scout] => :ex6_restart_val_reg_scout
  port [:ex6_restart_val_reg, :dout] => :ex6_restart_val_q

  instance :ex5_execute_vld_reg, TriRegk23
  port :vdd => [:ex5_execute_vld_reg, :vd]
  port :gnd => [:ex5_execute_vld_reg, :gd]
  port :clk => [:ex5_execute_vld_reg, :clk]
  port :rst => [:ex5_execute_vld_reg, :rst]
  port :tiup => [:ex5_execute_vld_reg, :act]
  port :func_nsl_force => [:ex5_execute_vld_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_execute_vld_reg, :thold_b]
  port :d_mode_dc => [:ex5_execute_vld_reg, :d_mode]
  port :sg_0 => [:ex5_execute_vld_reg, :sg]
  port :delay_lclkr_dc => [:ex5_execute_vld_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_execute_vld_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_execute_vld_reg, :mpw2_b]
  port :ex5_execute_vld_reg_scin => [:ex5_execute_vld_reg, :scin]
  port :ex5_execute_vld_d => [:ex5_execute_vld_reg, :din]
  port [:ex5_execute_vld_reg, :scout] => :ex5_execute_vld_reg_scout
  port [:ex5_execute_vld_reg, :dout] => :ex5_execute_vld_q

  instance :ex5_flush2ucode_type_reg, TriRegk23
  port :vdd => [:ex5_flush2ucode_type_reg, :vd]
  port :gnd => [:ex5_flush2ucode_type_reg, :gd]
  port :clk => [:ex5_flush2ucode_type_reg, :clk]
  port :rst => [:ex5_flush2ucode_type_reg, :rst]
  port :tiup => [:ex5_flush2ucode_type_reg, :act]
  port :func_nsl_force => [:ex5_flush2ucode_type_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_flush2ucode_type_reg, :thold_b]
  port :d_mode_dc => [:ex5_flush2ucode_type_reg, :d_mode]
  port :sg_0 => [:ex5_flush2ucode_type_reg, :sg]
  port :delay_lclkr_dc => [:ex5_flush2ucode_type_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_flush2ucode_type_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_flush2ucode_type_reg, :mpw2_b]
  port :ex5_flush2ucode_type_reg_scin => [:ex5_flush2ucode_type_reg, :scin]
  port :ex5_flush2ucode_type_d => [:ex5_flush2ucode_type_reg, :din]
  port [:ex5_flush2ucode_type_reg, :scout] => :ex5_flush2ucode_type_reg_scout
  port [:ex5_flush2ucode_type_reg, :dout] => :ex5_flush2ucode_type_q

  instance :ex5_recirc_val_reg, TriRegk23
  port :vdd => [:ex5_recirc_val_reg, :vd]
  port :gnd => [:ex5_recirc_val_reg, :gd]
  port :clk => [:ex5_recirc_val_reg, :clk]
  port :rst => [:ex5_recirc_val_reg, :rst]
  port :tiup => [:ex5_recirc_val_reg, :act]
  port :func_nsl_force => [:ex5_recirc_val_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_recirc_val_reg, :thold_b]
  port :d_mode_dc => [:ex5_recirc_val_reg, :d_mode]
  port :sg_0 => [:ex5_recirc_val_reg, :sg]
  port :delay_lclkr_dc => [:ex5_recirc_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_recirc_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_recirc_val_reg, :mpw2_b]
  port :ex5_recirc_val_reg_scin => [:ex5_recirc_val_reg, :scin]
  port :ex5_recirc_val_d => [:ex5_recirc_val_reg, :din]
  port [:ex5_recirc_val_reg, :scout] => :ex5_recirc_val_reg_scout
  port [:ex5_recirc_val_reg, :dout] => :ex5_recirc_val_q

  instance :ex5_wchkall_cplt_reg, TriRegk23
  port :vdd => [:ex5_wchkall_cplt_reg, :vd]
  port :gnd => [:ex5_wchkall_cplt_reg, :gd]
  port :clk => [:ex5_wchkall_cplt_reg, :clk]
  port :rst => [:ex5_wchkall_cplt_reg, :rst]
  port :tiup => [:ex5_wchkall_cplt_reg, :act]
  port :func_nsl_force => [:ex5_wchkall_cplt_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_wchkall_cplt_reg, :thold_b]
  port :d_mode_dc => [:ex5_wchkall_cplt_reg, :d_mode]
  port :sg_0 => [:ex5_wchkall_cplt_reg, :sg]
  port :delay_lclkr_dc => [:ex5_wchkall_cplt_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_wchkall_cplt_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_wchkall_cplt_reg, :mpw2_b]
  port :ex5_wchkall_cplt_reg_scin => [:ex5_wchkall_cplt_reg, :scin]
  port :ex5_wchkall_cplt_d => [:ex5_wchkall_cplt_reg, :din]
  port [:ex5_wchkall_cplt_reg, :scout] => :ex5_wchkall_cplt_reg_scout
  port [:ex5_wchkall_cplt_reg, :dout] => :ex5_wchkall_cplt_q

  instance :ex6_misalign_flush_reg, TriRlmlatchP
  port :vdd => [:ex6_misalign_flush_reg, :vd]
  port :gnd => [:ex6_misalign_flush_reg, :gd]
  port :clk => [:ex6_misalign_flush_reg, :clk]
  port :rst => [:ex6_misalign_flush_reg, :rst]
  port :ex5_stg_act_q => [:ex6_misalign_flush_reg, :act]
  port :func_sl_force => [:ex6_misalign_flush_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_misalign_flush_reg, :thold_b]
  port :d_mode_dc => [:ex6_misalign_flush_reg, :d_mode]
  port :sg_0 => [:ex6_misalign_flush_reg, :sg]
  port :delay_lclkr_dc => [:ex6_misalign_flush_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_misalign_flush_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_misalign_flush_reg, :mpw2_b]
  port :ex6_misalign_flush_reg_scin => [:ex6_misalign_flush_reg, :scin]
  port :ex6_misalign_flush_d => [:ex6_misalign_flush_reg, :din]
  port [:ex6_misalign_flush_reg, :scout] => :ex6_misalign_flush_reg_scout
  port [:ex6_misalign_flush_reg, :dout] => :ex6_misalign_flush_q

  instance :ldq_idle_reg, TriRlmregP29
  port :vdd => [:ldq_idle_reg, :vd]
  port :gnd => [:ldq_idle_reg, :gd]
  port :clk => [:ldq_idle_reg, :clk]
  port :rst => [:ldq_idle_reg, :rst]
  port :tiup => [:ldq_idle_reg, :act]
  port :func_sl_force => [:ldq_idle_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_idle_reg, :thold_b]
  port :d_mode_dc => [:ldq_idle_reg, :d_mode]
  port :sg_0 => [:ldq_idle_reg, :sg]
  port :delay_lclkr_dc => [:ldq_idle_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_idle_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_idle_reg, :mpw2_b]
  port :ldq_idle_reg_scin => [:ldq_idle_reg, :scin]
  port :ldq_idle_d => [:ldq_idle_reg, :din]
  port [:ldq_idle_reg, :scout] => :ldq_idle_reg_scout
  port [:ldq_idle_reg, :dout] => :ldq_idle_q

  instance :ex4_strg_gate_reg, TriRlmlatchP
  port :vdd => [:ex4_strg_gate_reg, :vd]
  port :gnd => [:ex4_strg_gate_reg, :gd]
  port :clk => [:ex4_strg_gate_reg, :clk]
  port :rst => [:ex4_strg_gate_reg, :rst]
  port :tiup => [:ex4_strg_gate_reg, :act]
  port :func_sl_force => [:ex4_strg_gate_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_strg_gate_reg, :thold_b]
  port :d_mode_dc => [:ex4_strg_gate_reg, :d_mode]
  port :sg_0 => [:ex4_strg_gate_reg, :sg]
  port :delay_lclkr_dc => [:ex4_strg_gate_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_strg_gate_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_strg_gate_reg, :mpw2_b]
  port :ex4_strg_gate_reg_scin => [:ex4_strg_gate_reg, :scin]
  port :ex4_strg_gate_d => [:ex4_strg_gate_reg, :din]
  port [:ex4_strg_gate_reg, :scout] => :ex4_strg_gate_reg_scout
  port [:ex4_strg_gate_reg, :dout] => :ex4_strg_gate_q

  instance :ex4_lswx_restart_reg, TriRlmlatchP
  port :vdd => [:ex4_lswx_restart_reg, :vd]
  port :gnd => [:ex4_lswx_restart_reg, :gd]
  port :clk => [:ex4_lswx_restart_reg, :clk]
  port :rst => [:ex4_lswx_restart_reg, :rst]
  port :tiup => [:ex4_lswx_restart_reg, :act]
  port :func_sl_force => [:ex4_lswx_restart_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_lswx_restart_reg, :thold_b]
  port :d_mode_dc => [:ex4_lswx_restart_reg, :d_mode]
  port :sg_0 => [:ex4_lswx_restart_reg, :sg]
  port :delay_lclkr_dc => [:ex4_lswx_restart_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_lswx_restart_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_lswx_restart_reg, :mpw2_b]
  port :ex4_lswx_restart_reg_scin => [:ex4_lswx_restart_reg, :scin]
  port :ex4_lswx_restart_d => [:ex4_lswx_restart_reg, :din]
  port [:ex4_lswx_restart_reg, :scout] => :ex4_lswx_restart_reg_scout
  port [:ex4_lswx_restart_reg, :dout] => :ex4_lswx_restart_q

  instance :ex4_icswx_restart_reg, TriRlmlatchP
  port :vdd => [:ex4_icswx_restart_reg, :vd]
  port :gnd => [:ex4_icswx_restart_reg, :gd]
  port :clk => [:ex4_icswx_restart_reg, :clk]
  port :rst => [:ex4_icswx_restart_reg, :rst]
  port :tiup => [:ex4_icswx_restart_reg, :act]
  port :func_sl_force => [:ex4_icswx_restart_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_icswx_restart_reg, :thold_b]
  port :d_mode_dc => [:ex4_icswx_restart_reg, :d_mode]
  port :sg_0 => [:ex4_icswx_restart_reg, :sg]
  port :delay_lclkr_dc => [:ex4_icswx_restart_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_icswx_restart_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_icswx_restart_reg, :mpw2_b]
  port :ex4_icswx_restart_reg_scin => [:ex4_icswx_restart_reg, :scin]
  port :ex4_icswx_restart_d => [:ex4_icswx_restart_reg, :din]
  port [:ex4_icswx_restart_reg, :scout] => :ex4_icswx_restart_reg_scout
  port [:ex4_icswx_restart_reg, :dout] => :ex4_icswx_restart_q

  instance :ex4_is_sync_reg, TriRlmlatchP
  port :vdd => [:ex4_is_sync_reg, :vd]
  port :gnd => [:ex4_is_sync_reg, :gd]
  port :clk => [:ex4_is_sync_reg, :clk]
  port :rst => [:ex4_is_sync_reg, :rst]
  port :tiup => [:ex4_is_sync_reg, :act]
  port :func_sl_force => [:ex4_is_sync_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_is_sync_reg, :thold_b]
  port :d_mode_dc => [:ex4_is_sync_reg, :d_mode]
  port :sg_0 => [:ex4_is_sync_reg, :sg]
  port :delay_lclkr_dc => [:ex4_is_sync_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_is_sync_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_is_sync_reg, :mpw2_b]
  port :ex4_is_sync_reg_scin => [:ex4_is_sync_reg, :scin]
  port :ex4_is_sync_d => [:ex4_is_sync_reg, :din]
  port [:ex4_is_sync_reg, :scout] => :ex4_is_sync_reg_scout
  port [:ex4_is_sync_reg, :dout] => :ex4_is_sync_q

  instance :rel2_xu_wren_reg, TriRlmlatchP
  port :vdd => [:rel2_xu_wren_reg, :vd]
  port :gnd => [:rel2_xu_wren_reg, :gd]
  port :clk => [:rel2_xu_wren_reg, :clk]
  port :rst => [:rel2_xu_wren_reg, :rst]
  port :tiup => [:rel2_xu_wren_reg, :act]
  port :func_sl_force => [:rel2_xu_wren_reg, :force_t]
  port :func_sl_thold_0_b => [:rel2_xu_wren_reg, :thold_b]
  port :d_mode_dc => [:rel2_xu_wren_reg, :d_mode]
  port :sg_0 => [:rel2_xu_wren_reg, :sg]
  port :delay_lclkr_dc => [:rel2_xu_wren_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rel2_xu_wren_reg, :mpw1_b]
  port :mpw2_dc_b => [:rel2_xu_wren_reg, :mpw2_b]
  port :rel2_xu_wren_reg_scin => [:rel2_xu_wren_reg, :scin]
  port :rel2_xu_wren_d => [:rel2_xu_wren_reg, :din]
  port [:rel2_xu_wren_reg, :scout] => :rel2_xu_wren_reg_scout
  port [:rel2_xu_wren_reg, :dout] => :rel2_xu_wren_q

  instance :stq2_store_val_reg, TriRlmlatchP
  port :vdd => [:stq2_store_val_reg, :vd]
  port :gnd => [:stq2_store_val_reg, :gd]
  port :clk => [:stq2_store_val_reg, :clk]
  port :rst => [:stq2_store_val_reg, :rst]
  port :tiup => [:stq2_store_val_reg, :act]
  port :func_sl_force => [:stq2_store_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_store_val_reg, :thold_b]
  port :d_mode_dc => [:stq2_store_val_reg, :d_mode]
  port :sg_0 => [:stq2_store_val_reg, :sg]
  port :delay_lclkr_dc => [:stq2_store_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_store_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_store_val_reg, :mpw2_b]
  port :stq2_store_val_reg_scin => [:stq2_store_val_reg, :scin]
  port :stq2_store_val_d => [:stq2_store_val_reg, :din]
  port [:stq2_store_val_reg, :scout] => :stq2_store_val_reg_scout
  port [:stq2_store_val_reg, :dout] => :stq2_store_val_q

  instance :stq3_store_val_reg, TriRegk23
  port :vdd => [:stq3_store_val_reg, :vd]
  port :gnd => [:stq3_store_val_reg, :gd]
  port :clk => [:stq3_store_val_reg, :clk]
  port :rst => [:stq3_store_val_reg, :rst]
  port :tiup => [:stq3_store_val_reg, :act]
  port :func_nsl_force => [:stq3_store_val_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq3_store_val_reg, :thold_b]
  port :d_mode_dc => [:stq3_store_val_reg, :d_mode]
  port :sg_0 => [:stq3_store_val_reg, :sg]
  port :delay_lclkr_dc => [:stq3_store_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_store_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_store_val_reg, :mpw2_b]
  port :stq3_store_val_reg_scin => [:stq3_store_val_reg, :scin]
  port :stq3_store_val_d => [:stq3_store_val_reg, :din]
  port [:stq3_store_val_reg, :scout] => :stq3_store_val_reg_scout
  port [:stq3_store_val_reg, :dout] => :stq3_store_val_q

  instance :stq4_store_val_reg, TriRlmlatchP
  port :vdd => [:stq4_store_val_reg, :vd]
  port :gnd => [:stq4_store_val_reg, :gd]
  port :clk => [:stq4_store_val_reg, :clk]
  port :rst => [:stq4_store_val_reg, :rst]
  port :tiup => [:stq4_store_val_reg, :act]
  port :func_sl_force => [:stq4_store_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_store_val_reg, :thold_b]
  port :d_mode_dc => [:stq4_store_val_reg, :d_mode]
  port :sg_0 => [:stq4_store_val_reg, :sg]
  port :delay_lclkr_dc => [:stq4_store_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_store_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_store_val_reg, :mpw2_b]
  port :stq4_store_val_reg_scin => [:stq4_store_val_reg, :scin]
  port :stq4_store_val_d => [:stq4_store_val_reg, :din]
  port [:stq4_store_val_reg, :scout] => :stq4_store_val_reg_scout
  port [:stq4_store_val_reg, :dout] => :stq4_store_val_q

  instance :stq6_itag_reg, TriRlmregP31
  port :vdd => [:stq6_itag_reg, :vd]
  port :gnd => [:stq6_itag_reg, :gd]
  port :clk => [:stq6_itag_reg, :clk]
  port :rst => [:stq6_itag_reg, :rst]
  port :stq5_stg_act_q => [:stq6_itag_reg, :act]
  port :func_sl_force => [:stq6_itag_reg, :force_t]
  port :func_sl_thold_0_b => [:stq6_itag_reg, :thold_b]
  port :d_mode_dc => [:stq6_itag_reg, :d_mode]
  port :sg_0 => [:stq6_itag_reg, :sg]
  port :delay_lclkr_dc => [:stq6_itag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq6_itag_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq6_itag_reg, :mpw2_b]
  port :stq6_itag_reg_scin => [:stq6_itag_reg, :scin]
  port :stq6_itag_d => [:stq6_itag_reg, :din]
  port [:stq6_itag_reg, :scout] => :stq6_itag_reg_scout
  port [:stq6_itag_reg, :dout] => :stq6_itag_q

  instance :stq6_tgpr_reg, TriRlmregP17
  port :vdd => [:stq6_tgpr_reg, :vd]
  port :gnd => [:stq6_tgpr_reg, :gd]
  port :clk => [:stq6_tgpr_reg, :clk]
  port :rst => [:stq6_tgpr_reg, :rst]
  port :stq5_stg_act_q => [:stq6_tgpr_reg, :act]
  port :func_sl_force => [:stq6_tgpr_reg, :force_t]
  port :func_sl_thold_0_b => [:stq6_tgpr_reg, :thold_b]
  port :d_mode_dc => [:stq6_tgpr_reg, :d_mode]
  port :sg_0 => [:stq6_tgpr_reg, :sg]
  port :delay_lclkr_dc => [:stq6_tgpr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq6_tgpr_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq6_tgpr_reg, :mpw2_b]
  port :stq6_tgpr_reg_scin => [:stq6_tgpr_reg, :scin]
  port :stq6_tgpr_d => [:stq6_tgpr_reg, :din]
  port [:stq6_tgpr_reg, :scout] => :stq6_tgpr_reg_scout
  port [:stq6_tgpr_reg, :dout] => :stq6_tgpr_q

  instance :stq2_thrd_id_reg, TriRlmregP29
  port :vdd => [:stq2_thrd_id_reg, :vd]
  port :gnd => [:stq2_thrd_id_reg, :gd]
  port :clk => [:stq2_thrd_id_reg, :clk]
  port :rst => [:stq2_thrd_id_reg, :rst]
  port :stq1_stg_act => [:stq2_thrd_id_reg, :act]
  port :func_sl_force => [:stq2_thrd_id_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_thrd_id_reg, :thold_b]
  port :d_mode_dc => [:stq2_thrd_id_reg, :d_mode]
  port :sg_0 => [:stq2_thrd_id_reg, :sg]
  port :delay_lclkr_dc => [:stq2_thrd_id_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_thrd_id_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_thrd_id_reg, :mpw2_b]
  port :stq2_thrd_id_reg_scin => [:stq2_thrd_id_reg, :scin]
  port :stq2_thrd_id_d => [:stq2_thrd_id_reg, :din]
  port [:stq2_thrd_id_reg, :scout] => :stq2_thrd_id_reg_scout
  port [:stq2_thrd_id_reg, :dout] => :stq2_thrd_id_q

  instance :stq3_thrd_id_reg, TriRlmregP29
  port :vdd => [:stq3_thrd_id_reg, :vd]
  port :gnd => [:stq3_thrd_id_reg, :gd]
  port :clk => [:stq3_thrd_id_reg, :clk]
  port :rst => [:stq3_thrd_id_reg, :rst]
  port :stq2_stg_act_q => [:stq3_thrd_id_reg, :act]
  port :func_sl_force => [:stq3_thrd_id_reg, :force_t]
  port :func_sl_thold_0_b => [:stq3_thrd_id_reg, :thold_b]
  port :d_mode_dc => [:stq3_thrd_id_reg, :d_mode]
  port :sg_0 => [:stq3_thrd_id_reg, :sg]
  port :delay_lclkr_dc => [:stq3_thrd_id_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_thrd_id_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_thrd_id_reg, :mpw2_b]
  port :stq3_thrd_id_reg_scin => [:stq3_thrd_id_reg, :scin]
  port :stq3_thrd_id_d => [:stq3_thrd_id_reg, :din]
  port [:stq3_thrd_id_reg, :scout] => :stq3_thrd_id_reg_scout
  port [:stq3_thrd_id_reg, :dout] => :stq3_thrd_id_q

  instance :stq4_thrd_id_reg, TriRlmregP29
  port :vdd => [:stq4_thrd_id_reg, :vd]
  port :gnd => [:stq4_thrd_id_reg, :gd]
  port :clk => [:stq4_thrd_id_reg, :clk]
  port :rst => [:stq4_thrd_id_reg, :rst]
  port :stq3_stg_act_q => [:stq4_thrd_id_reg, :act]
  port :func_sl_force => [:stq4_thrd_id_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_thrd_id_reg, :thold_b]
  port :d_mode_dc => [:stq4_thrd_id_reg, :d_mode]
  port :sg_0 => [:stq4_thrd_id_reg, :sg]
  port :delay_lclkr_dc => [:stq4_thrd_id_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_thrd_id_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_thrd_id_reg, :mpw2_b]
  port :stq4_thrd_id_reg_scin => [:stq4_thrd_id_reg, :scin]
  port :stq4_thrd_id_d => [:stq4_thrd_id_reg, :din]
  port [:stq4_thrd_id_reg, :scout] => :stq4_thrd_id_reg_scout
  port [:stq4_thrd_id_reg, :dout] => :stq4_thrd_id_q

  instance :stq5_thrd_id_reg, TriRlmregP29
  port :vdd => [:stq5_thrd_id_reg, :vd]
  port :gnd => [:stq5_thrd_id_reg, :gd]
  port :clk => [:stq5_thrd_id_reg, :clk]
  port :rst => [:stq5_thrd_id_reg, :rst]
  port :stq4_stg_act_q => [:stq5_thrd_id_reg, :act]
  port :func_sl_force => [:stq5_thrd_id_reg, :force_t]
  port :func_sl_thold_0_b => [:stq5_thrd_id_reg, :thold_b]
  port :d_mode_dc => [:stq5_thrd_id_reg, :d_mode]
  port :sg_0 => [:stq5_thrd_id_reg, :sg]
  port :delay_lclkr_dc => [:stq5_thrd_id_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq5_thrd_id_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq5_thrd_id_reg, :mpw2_b]
  port :stq5_thrd_id_reg_scin => [:stq5_thrd_id_reg, :scin]
  port :stq5_thrd_id_d => [:stq5_thrd_id_reg, :din]
  port [:stq5_thrd_id_reg, :scout] => :stq5_thrd_id_reg_scout
  port [:stq5_thrd_id_reg, :dout] => :stq5_thrd_id_q

  instance :stq6_thrd_id_reg, TriRlmregP29
  port :vdd => [:stq6_thrd_id_reg, :vd]
  port :gnd => [:stq6_thrd_id_reg, :gd]
  port :clk => [:stq6_thrd_id_reg, :clk]
  port :rst => [:stq6_thrd_id_reg, :rst]
  port :stq5_stg_act_q => [:stq6_thrd_id_reg, :act]
  port :func_sl_force => [:stq6_thrd_id_reg, :force_t]
  port :func_sl_thold_0_b => [:stq6_thrd_id_reg, :thold_b]
  port :d_mode_dc => [:stq6_thrd_id_reg, :d_mode]
  port :sg_0 => [:stq6_thrd_id_reg, :sg]
  port :delay_lclkr_dc => [:stq6_thrd_id_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq6_thrd_id_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq6_thrd_id_reg, :mpw2_b]
  port :stq6_thrd_id_reg_scin => [:stq6_thrd_id_reg, :scin]
  port :stq6_thrd_id_d => [:stq6_thrd_id_reg, :din]
  port [:stq6_thrd_id_reg, :scout] => :stq6_thrd_id_reg_scout
  port [:stq6_thrd_id_reg, :dout] => :stq6_thrd_id_q

  instance :stq7_thrd_id_reg, TriRlmregP29
  port :vdd => [:stq7_thrd_id_reg, :vd]
  port :gnd => [:stq7_thrd_id_reg, :gd]
  port :clk => [:stq7_thrd_id_reg, :clk]
  port :rst => [:stq7_thrd_id_reg, :rst]
  port :tiup => [:stq7_thrd_id_reg, :act]
  port :func_sl_force => [:stq7_thrd_id_reg, :force_t]
  port :func_sl_thold_0_b => [:stq7_thrd_id_reg, :thold_b]
  port :d_mode_dc => [:stq7_thrd_id_reg, :d_mode]
  port :sg_0 => [:stq7_thrd_id_reg, :sg]
  port :delay_lclkr_dc => [:stq7_thrd_id_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq7_thrd_id_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq7_thrd_id_reg, :mpw2_b]
  port :stq7_thrd_id_reg_scin => [:stq7_thrd_id_reg, :scin]
  port :stq7_thrd_id_d => [:stq7_thrd_id_reg, :din]
  port [:stq7_thrd_id_reg, :scout] => :stq7_thrd_id_reg_scout
  port [:stq7_thrd_id_reg, :dout] => :stq7_thrd_id_q

  instance :stq8_thrd_id_reg, TriRlmregP29
  port :vdd => [:stq8_thrd_id_reg, :vd]
  port :gnd => [:stq8_thrd_id_reg, :gd]
  port :clk => [:stq8_thrd_id_reg, :clk]
  port :rst => [:stq8_thrd_id_reg, :rst]
  port :tiup => [:stq8_thrd_id_reg, :act]
  port :func_sl_force => [:stq8_thrd_id_reg, :force_t]
  port :func_sl_thold_0_b => [:stq8_thrd_id_reg, :thold_b]
  port :d_mode_dc => [:stq8_thrd_id_reg, :d_mode]
  port :sg_0 => [:stq8_thrd_id_reg, :sg]
  port :delay_lclkr_dc => [:stq8_thrd_id_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq8_thrd_id_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq8_thrd_id_reg, :mpw2_b]
  port :stq8_thrd_id_reg_scin => [:stq8_thrd_id_reg, :scin]
  port :stq8_thrd_id_d => [:stq8_thrd_id_reg, :din]
  port [:stq8_thrd_id_reg, :scout] => :stq8_thrd_id_reg_scout
  port [:stq8_thrd_id_reg, :dout] => :stq8_thrd_id_q

  instance :stq2_mftgpr_val_reg, TriRlmlatchP
  port :vdd => [:stq2_mftgpr_val_reg, :vd]
  port :gnd => [:stq2_mftgpr_val_reg, :gd]
  port :clk => [:stq2_mftgpr_val_reg, :clk]
  port :rst => [:stq2_mftgpr_val_reg, :rst]
  port :tiup => [:stq2_mftgpr_val_reg, :act]
  port :func_sl_force => [:stq2_mftgpr_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_mftgpr_val_reg, :thold_b]
  port :d_mode_dc => [:stq2_mftgpr_val_reg, :d_mode]
  port :sg_0 => [:stq2_mftgpr_val_reg, :sg]
  port :delay_lclkr_dc => [:stq2_mftgpr_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_mftgpr_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_mftgpr_val_reg, :mpw2_b]
  port :stq2_mftgpr_val_reg_scin => [:stq2_mftgpr_val_reg, :scin]
  port :stq2_mftgpr_val_d => [:stq2_mftgpr_val_reg, :din]
  port [:stq2_mftgpr_val_reg, :scout] => :stq2_mftgpr_val_reg_scout
  port [:stq2_mftgpr_val_reg, :dout] => :stq2_mftgpr_val_q

  instance :stq3_mftgpr_val_reg, TriRegk23
  port :vdd => [:stq3_mftgpr_val_reg, :vd]
  port :gnd => [:stq3_mftgpr_val_reg, :gd]
  port :clk => [:stq3_mftgpr_val_reg, :clk]
  port :rst => [:stq3_mftgpr_val_reg, :rst]
  port :tiup => [:stq3_mftgpr_val_reg, :act]
  port :func_nsl_force => [:stq3_mftgpr_val_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq3_mftgpr_val_reg, :thold_b]
  port :d_mode_dc => [:stq3_mftgpr_val_reg, :d_mode]
  port :sg_0 => [:stq3_mftgpr_val_reg, :sg]
  port :delay_lclkr_dc => [:stq3_mftgpr_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_mftgpr_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_mftgpr_val_reg, :mpw2_b]
  port :stq3_mftgpr_val_reg_scin => [:stq3_mftgpr_val_reg, :scin]
  port :stq3_mftgpr_val_d => [:stq3_mftgpr_val_reg, :din]
  port [:stq3_mftgpr_val_reg, :scout] => :stq3_mftgpr_val_reg_scout
  port [:stq3_mftgpr_val_reg, :dout] => :stq3_mftgpr_val_q

  instance :stq4_mftgpr_val_reg, TriRlmlatchP
  port :vdd => [:stq4_mftgpr_val_reg, :vd]
  port :gnd => [:stq4_mftgpr_val_reg, :gd]
  port :clk => [:stq4_mftgpr_val_reg, :clk]
  port :rst => [:stq4_mftgpr_val_reg, :rst]
  port :tiup => [:stq4_mftgpr_val_reg, :act]
  port :func_sl_force => [:stq4_mftgpr_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_mftgpr_val_reg, :thold_b]
  port :d_mode_dc => [:stq4_mftgpr_val_reg, :d_mode]
  port :sg_0 => [:stq4_mftgpr_val_reg, :sg]
  port :delay_lclkr_dc => [:stq4_mftgpr_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_mftgpr_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_mftgpr_val_reg, :mpw2_b]
  port :stq4_mftgpr_val_reg_scin => [:stq4_mftgpr_val_reg, :scin]
  port :stq4_mftgpr_val_d => [:stq4_mftgpr_val_reg, :din]
  port [:stq4_mftgpr_val_reg, :scout] => :stq4_mftgpr_val_reg_scout
  port [:stq4_mftgpr_val_reg, :dout] => :stq4_mftgpr_val_q

  instance :stq5_mftgpr_val_reg, TriRegk23
  port :vdd => [:stq5_mftgpr_val_reg, :vd]
  port :gnd => [:stq5_mftgpr_val_reg, :gd]
  port :clk => [:stq5_mftgpr_val_reg, :clk]
  port :rst => [:stq5_mftgpr_val_reg, :rst]
  port :tiup => [:stq5_mftgpr_val_reg, :act]
  port :func_nsl_force => [:stq5_mftgpr_val_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq5_mftgpr_val_reg, :thold_b]
  port :d_mode_dc => [:stq5_mftgpr_val_reg, :d_mode]
  port :sg_0 => [:stq5_mftgpr_val_reg, :sg]
  port :delay_lclkr_dc => [:stq5_mftgpr_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq5_mftgpr_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq5_mftgpr_val_reg, :mpw2_b]
  port :stq5_mftgpr_val_reg_scin => [:stq5_mftgpr_val_reg, :scin]
  port :stq5_mftgpr_val_d => [:stq5_mftgpr_val_reg, :din]
  port [:stq5_mftgpr_val_reg, :scout] => :stq5_mftgpr_val_reg_scout
  port [:stq5_mftgpr_val_reg, :dout] => :stq5_mftgpr_val_q

  instance :stq6_mftgpr_val_reg, TriRlmlatchP
  port :vdd => [:stq6_mftgpr_val_reg, :vd]
  port :gnd => [:stq6_mftgpr_val_reg, :gd]
  port :clk => [:stq6_mftgpr_val_reg, :clk]
  port :rst => [:stq6_mftgpr_val_reg, :rst]
  port :tiup => [:stq6_mftgpr_val_reg, :act]
  port :func_sl_force => [:stq6_mftgpr_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq6_mftgpr_val_reg, :thold_b]
  port :d_mode_dc => [:stq6_mftgpr_val_reg, :d_mode]
  port :sg_0 => [:stq6_mftgpr_val_reg, :sg]
  port :delay_lclkr_dc => [:stq6_mftgpr_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq6_mftgpr_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq6_mftgpr_val_reg, :mpw2_b]
  port :stq6_mftgpr_val_reg_scin => [:stq6_mftgpr_val_reg, :scin]
  port :stq6_mftgpr_val_d => [:stq6_mftgpr_val_reg, :din]
  port [:stq6_mftgpr_val_reg, :scout] => :stq6_mftgpr_val_reg_scout
  port [:stq6_mftgpr_val_reg, :dout] => :stq6_mftgpr_val_q

  instance :stq7_mftgpr_val_reg, TriRegk23
  port :vdd => [:stq7_mftgpr_val_reg, :vd]
  port :gnd => [:stq7_mftgpr_val_reg, :gd]
  port :clk => [:stq7_mftgpr_val_reg, :clk]
  port :rst => [:stq7_mftgpr_val_reg, :rst]
  port :tiup => [:stq7_mftgpr_val_reg, :act]
  port :func_nsl_force => [:stq7_mftgpr_val_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq7_mftgpr_val_reg, :thold_b]
  port :d_mode_dc => [:stq7_mftgpr_val_reg, :d_mode]
  port :sg_0 => [:stq7_mftgpr_val_reg, :sg]
  port :delay_lclkr_dc => [:stq7_mftgpr_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq7_mftgpr_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq7_mftgpr_val_reg, :mpw2_b]
  port :stq7_mftgpr_val_reg_scin => [:stq7_mftgpr_val_reg, :scin]
  port :stq7_mftgpr_val_d => [:stq7_mftgpr_val_reg, :din]
  port [:stq7_mftgpr_val_reg, :scout] => :stq7_mftgpr_val_reg_scout
  port [:stq7_mftgpr_val_reg, :dout] => :stq7_mftgpr_val_q

  instance :stq8_mftgpr_val_reg, TriRlmlatchP
  port :vdd => [:stq8_mftgpr_val_reg, :vd]
  port :gnd => [:stq8_mftgpr_val_reg, :gd]
  port :clk => [:stq8_mftgpr_val_reg, :clk]
  port :rst => [:stq8_mftgpr_val_reg, :rst]
  port :tiup => [:stq8_mftgpr_val_reg, :act]
  port :func_sl_force => [:stq8_mftgpr_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq8_mftgpr_val_reg, :thold_b]
  port :d_mode_dc => [:stq8_mftgpr_val_reg, :d_mode]
  port :sg_0 => [:stq8_mftgpr_val_reg, :sg]
  port :delay_lclkr_dc => [:stq8_mftgpr_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq8_mftgpr_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq8_mftgpr_val_reg, :mpw2_b]
  port :stq8_mftgpr_val_reg_scin => [:stq8_mftgpr_val_reg, :scin]
  port :stq8_mftgpr_val_d => [:stq8_mftgpr_val_reg, :din]
  port [:stq8_mftgpr_val_reg, :scout] => :stq8_mftgpr_val_reg_scout
  port [:stq8_mftgpr_val_reg, :dout] => :stq8_mftgpr_val_q

  instance :stq2_mfdpf_val_reg, TriRlmlatchP
  port :vdd => [:stq2_mfdpf_val_reg, :vd]
  port :gnd => [:stq2_mfdpf_val_reg, :gd]
  port :clk => [:stq2_mfdpf_val_reg, :clk]
  port :rst => [:stq2_mfdpf_val_reg, :rst]
  port :tiup => [:stq2_mfdpf_val_reg, :act]
  port :func_sl_force => [:stq2_mfdpf_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_mfdpf_val_reg, :thold_b]
  port :d_mode_dc => [:stq2_mfdpf_val_reg, :d_mode]
  port :sg_0 => [:stq2_mfdpf_val_reg, :sg]
  port :delay_lclkr_dc => [:stq2_mfdpf_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_mfdpf_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_mfdpf_val_reg, :mpw2_b]
  port :stq2_mfdpf_val_reg_scin => [:stq2_mfdpf_val_reg, :scin]
  port :stq2_mfdpf_val_d => [:stq2_mfdpf_val_reg, :din]
  port [:stq2_mfdpf_val_reg, :scout] => :stq2_mfdpf_val_reg_scout
  port [:stq2_mfdpf_val_reg, :dout] => :stq2_mfdpf_val_q

  instance :stq3_mfdpf_val_reg, TriRegk23
  port :vdd => [:stq3_mfdpf_val_reg, :vd]
  port :gnd => [:stq3_mfdpf_val_reg, :gd]
  port :clk => [:stq3_mfdpf_val_reg, :clk]
  port :rst => [:stq3_mfdpf_val_reg, :rst]
  port :tiup => [:stq3_mfdpf_val_reg, :act]
  port :func_nsl_force => [:stq3_mfdpf_val_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq3_mfdpf_val_reg, :thold_b]
  port :d_mode_dc => [:stq3_mfdpf_val_reg, :d_mode]
  port :sg_0 => [:stq3_mfdpf_val_reg, :sg]
  port :delay_lclkr_dc => [:stq3_mfdpf_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_mfdpf_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_mfdpf_val_reg, :mpw2_b]
  port :stq3_mfdpf_val_reg_scin => [:stq3_mfdpf_val_reg, :scin]
  port :stq3_mfdpf_val_d => [:stq3_mfdpf_val_reg, :din]
  port [:stq3_mfdpf_val_reg, :scout] => :stq3_mfdpf_val_reg_scout
  port [:stq3_mfdpf_val_reg, :dout] => :stq3_mfdpf_val_q

  instance :stq4_mfdpf_val_reg, TriRlmlatchP
  port :vdd => [:stq4_mfdpf_val_reg, :vd]
  port :gnd => [:stq4_mfdpf_val_reg, :gd]
  port :clk => [:stq4_mfdpf_val_reg, :clk]
  port :rst => [:stq4_mfdpf_val_reg, :rst]
  port :tiup => [:stq4_mfdpf_val_reg, :act]
  port :func_sl_force => [:stq4_mfdpf_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_mfdpf_val_reg, :thold_b]
  port :d_mode_dc => [:stq4_mfdpf_val_reg, :d_mode]
  port :sg_0 => [:stq4_mfdpf_val_reg, :sg]
  port :delay_lclkr_dc => [:stq4_mfdpf_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_mfdpf_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_mfdpf_val_reg, :mpw2_b]
  port :stq4_mfdpf_val_reg_scin => [:stq4_mfdpf_val_reg, :scin]
  port :stq4_mfdpf_val_d => [:stq4_mfdpf_val_reg, :din]
  port [:stq4_mfdpf_val_reg, :scout] => :stq4_mfdpf_val_reg_scout
  port [:stq4_mfdpf_val_reg, :dout] => :stq4_mfdpf_val_q

  instance :stq5_mfdpf_val_reg, TriRegk23
  port :vdd => [:stq5_mfdpf_val_reg, :vd]
  port :gnd => [:stq5_mfdpf_val_reg, :gd]
  port :clk => [:stq5_mfdpf_val_reg, :clk]
  port :rst => [:stq5_mfdpf_val_reg, :rst]
  port :tiup => [:stq5_mfdpf_val_reg, :act]
  port :func_nsl_force => [:stq5_mfdpf_val_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq5_mfdpf_val_reg, :thold_b]
  port :d_mode_dc => [:stq5_mfdpf_val_reg, :d_mode]
  port :sg_0 => [:stq5_mfdpf_val_reg, :sg]
  port :delay_lclkr_dc => [:stq5_mfdpf_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq5_mfdpf_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq5_mfdpf_val_reg, :mpw2_b]
  port :stq5_mfdpf_val_reg_scin => [:stq5_mfdpf_val_reg, :scin]
  port :stq5_mfdpf_val_d => [:stq5_mfdpf_val_reg, :din]
  port [:stq5_mfdpf_val_reg, :scout] => :stq5_mfdpf_val_reg_scout
  port [:stq5_mfdpf_val_reg, :dout] => :stq5_mfdpf_val_q

  instance :stq2_mfdpa_val_reg, TriRlmlatchP
  port :vdd => [:stq2_mfdpa_val_reg, :vd]
  port :gnd => [:stq2_mfdpa_val_reg, :gd]
  port :clk => [:stq2_mfdpa_val_reg, :clk]
  port :rst => [:stq2_mfdpa_val_reg, :rst]
  port :tiup => [:stq2_mfdpa_val_reg, :act]
  port :func_sl_force => [:stq2_mfdpa_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_mfdpa_val_reg, :thold_b]
  port :d_mode_dc => [:stq2_mfdpa_val_reg, :d_mode]
  port :sg_0 => [:stq2_mfdpa_val_reg, :sg]
  port :delay_lclkr_dc => [:stq2_mfdpa_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_mfdpa_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_mfdpa_val_reg, :mpw2_b]
  port :stq2_mfdpa_val_reg_scin => [:stq2_mfdpa_val_reg, :scin]
  port :stq2_mfdpa_val_d => [:stq2_mfdpa_val_reg, :din]
  port [:stq2_mfdpa_val_reg, :scout] => :stq2_mfdpa_val_reg_scout
  port [:stq2_mfdpa_val_reg, :dout] => :stq2_mfdpa_val_q

  instance :stq3_mfdpa_val_reg, TriRegk23
  port :vdd => [:stq3_mfdpa_val_reg, :vd]
  port :gnd => [:stq3_mfdpa_val_reg, :gd]
  port :clk => [:stq3_mfdpa_val_reg, :clk]
  port :rst => [:stq3_mfdpa_val_reg, :rst]
  port :tiup => [:stq3_mfdpa_val_reg, :act]
  port :func_nsl_force => [:stq3_mfdpa_val_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq3_mfdpa_val_reg, :thold_b]
  port :d_mode_dc => [:stq3_mfdpa_val_reg, :d_mode]
  port :sg_0 => [:stq3_mfdpa_val_reg, :sg]
  port :delay_lclkr_dc => [:stq3_mfdpa_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_mfdpa_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_mfdpa_val_reg, :mpw2_b]
  port :stq3_mfdpa_val_reg_scin => [:stq3_mfdpa_val_reg, :scin]
  port :stq3_mfdpa_val_d => [:stq3_mfdpa_val_reg, :din]
  port [:stq3_mfdpa_val_reg, :scout] => :stq3_mfdpa_val_reg_scout
  port [:stq3_mfdpa_val_reg, :dout] => :stq3_mfdpa_val_q

  instance :stq4_mfdpa_val_reg, TriRlmlatchP
  port :vdd => [:stq4_mfdpa_val_reg, :vd]
  port :gnd => [:stq4_mfdpa_val_reg, :gd]
  port :clk => [:stq4_mfdpa_val_reg, :clk]
  port :rst => [:stq4_mfdpa_val_reg, :rst]
  port :tiup => [:stq4_mfdpa_val_reg, :act]
  port :func_sl_force => [:stq4_mfdpa_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_mfdpa_val_reg, :thold_b]
  port :d_mode_dc => [:stq4_mfdpa_val_reg, :d_mode]
  port :sg_0 => [:stq4_mfdpa_val_reg, :sg]
  port :delay_lclkr_dc => [:stq4_mfdpa_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_mfdpa_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_mfdpa_val_reg, :mpw2_b]
  port :stq4_mfdpa_val_reg_scin => [:stq4_mfdpa_val_reg, :scin]
  port :stq4_mfdpa_val_d => [:stq4_mfdpa_val_reg, :din]
  port [:stq4_mfdpa_val_reg, :scout] => :stq4_mfdpa_val_reg_scout
  port [:stq4_mfdpa_val_reg, :dout] => :stq4_mfdpa_val_q

  instance :stq5_mfdpa_val_reg, TriRegk23
  port :vdd => [:stq5_mfdpa_val_reg, :vd]
  port :gnd => [:stq5_mfdpa_val_reg, :gd]
  port :clk => [:stq5_mfdpa_val_reg, :clk]
  port :rst => [:stq5_mfdpa_val_reg, :rst]
  port :tiup => [:stq5_mfdpa_val_reg, :act]
  port :func_nsl_force => [:stq5_mfdpa_val_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq5_mfdpa_val_reg, :thold_b]
  port :d_mode_dc => [:stq5_mfdpa_val_reg, :d_mode]
  port :sg_0 => [:stq5_mfdpa_val_reg, :sg]
  port :delay_lclkr_dc => [:stq5_mfdpa_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq5_mfdpa_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq5_mfdpa_val_reg, :mpw2_b]
  port :stq5_mfdpa_val_reg_scin => [:stq5_mfdpa_val_reg, :scin]
  port :stq5_mfdpa_val_d => [:stq5_mfdpa_val_reg, :din]
  port [:stq5_mfdpa_val_reg, :scout] => :stq5_mfdpa_val_reg_scout
  port [:stq5_mfdpa_val_reg, :dout] => :stq5_mfdpa_val_q

  instance :stq6_mfdpa_val_reg, TriRlmlatchP
  port :vdd => [:stq6_mfdpa_val_reg, :vd]
  port :gnd => [:stq6_mfdpa_val_reg, :gd]
  port :clk => [:stq6_mfdpa_val_reg, :clk]
  port :rst => [:stq6_mfdpa_val_reg, :rst]
  port :tiup => [:stq6_mfdpa_val_reg, :act]
  port :func_sl_force => [:stq6_mfdpa_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq6_mfdpa_val_reg, :thold_b]
  port :d_mode_dc => [:stq6_mfdpa_val_reg, :d_mode]
  port :sg_0 => [:stq6_mfdpa_val_reg, :sg]
  port :delay_lclkr_dc => [:stq6_mfdpa_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq6_mfdpa_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq6_mfdpa_val_reg, :mpw2_b]
  port :stq6_mfdpa_val_reg_scin => [:stq6_mfdpa_val_reg, :scin]
  port :stq6_mfdpa_val_d => [:stq6_mfdpa_val_reg, :din]
  port [:stq6_mfdpa_val_reg, :scout] => :stq6_mfdpa_val_reg_scout
  port [:stq6_mfdpa_val_reg, :dout] => :stq6_mfdpa_val_q

  instance :stq2_ci_reg, TriRlmlatchP
  port :vdd => [:stq2_ci_reg, :vd]
  port :gnd => [:stq2_ci_reg, :gd]
  port :clk => [:stq2_ci_reg, :clk]
  port :rst => [:stq2_ci_reg, :rst]
  port :stq1_stg_act => [:stq2_ci_reg, :act]
  port :func_sl_force => [:stq2_ci_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_ci_reg, :thold_b]
  port :d_mode_dc => [:stq2_ci_reg, :d_mode]
  port :sg_0 => [:stq2_ci_reg, :sg]
  port :delay_lclkr_dc => [:stq2_ci_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_ci_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_ci_reg, :mpw2_b]
  port :stq2_ci_reg_scin => [:stq2_ci_reg, :scin]
  port :stq2_ci_d => [:stq2_ci_reg, :din]
  port [:stq2_ci_reg, :scout] => :stq2_ci_reg_scout
  port [:stq2_ci_reg, :dout] => :stq2_ci_q

  instance :stq3_ci_reg, TriRegk23
  port :vdd => [:stq3_ci_reg, :vd]
  port :gnd => [:stq3_ci_reg, :gd]
  port :clk => [:stq3_ci_reg, :clk]
  port :rst => [:stq3_ci_reg, :rst]
  port :stq2_stg_act_q => [:stq3_ci_reg, :act]
  port :func_nsl_force => [:stq3_ci_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq3_ci_reg, :thold_b]
  port :d_mode_dc => [:stq3_ci_reg, :d_mode]
  port :sg_0 => [:stq3_ci_reg, :sg]
  port :delay_lclkr_dc => [:stq3_ci_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_ci_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_ci_reg, :mpw2_b]
  port :stq3_ci_reg_scin => [:stq3_ci_reg, :scin]
  port :stq3_ci_d => [:stq3_ci_reg, :din]
  port [:stq3_ci_reg, :scout] => :stq3_ci_reg_scout
  port [:stq3_ci_reg, :dout] => :stq3_ci_q

  instance :stq2_resv_reg, TriRlmlatchP
  port :vdd => [:stq2_resv_reg, :vd]
  port :gnd => [:stq2_resv_reg, :gd]
  port :clk => [:stq2_resv_reg, :clk]
  port :rst => [:stq2_resv_reg, :rst]
  port :stq1_stg_act => [:stq2_resv_reg, :act]
  port :func_sl_force => [:stq2_resv_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_resv_reg, :thold_b]
  port :d_mode_dc => [:stq2_resv_reg, :d_mode]
  port :sg_0 => [:stq2_resv_reg, :sg]
  port :delay_lclkr_dc => [:stq2_resv_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_resv_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_resv_reg, :mpw2_b]
  port :stq2_resv_reg_scin => [:stq2_resv_reg, :scin]
  port :stq2_resv_d => [:stq2_resv_reg, :din]
  port [:stq2_resv_reg, :scout] => :stq2_resv_reg_scout
  port [:stq2_resv_reg, :dout] => :stq2_resv_q

  instance :stq3_resv_reg, TriRegk23
  port :vdd => [:stq3_resv_reg, :vd]
  port :gnd => [:stq3_resv_reg, :gd]
  port :clk => [:stq3_resv_reg, :clk]
  port :rst => [:stq3_resv_reg, :rst]
  port :stq2_stg_act_q => [:stq3_resv_reg, :act]
  port :func_nsl_force => [:stq3_resv_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq3_resv_reg, :thold_b]
  port :d_mode_dc => [:stq3_resv_reg, :d_mode]
  port :sg_0 => [:stq3_resv_reg, :sg]
  port :delay_lclkr_dc => [:stq3_resv_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_resv_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_resv_reg, :mpw2_b]
  port :stq3_resv_reg_scin => [:stq3_resv_reg, :scin]
  port :stq3_resv_d => [:stq3_resv_reg, :din]
  port [:stq3_resv_reg, :scout] => :stq3_resv_reg_scout
  port [:stq3_resv_reg, :dout] => :stq3_resv_q

  instance :stq2_wclr_val_reg, TriRlmlatchP
  port :vdd => [:stq2_wclr_val_reg, :vd]
  port :gnd => [:stq2_wclr_val_reg, :gd]
  port :clk => [:stq2_wclr_val_reg, :clk]
  port :rst => [:stq2_wclr_val_reg, :rst]
  port :tiup => [:stq2_wclr_val_reg, :act]
  port :func_sl_force => [:stq2_wclr_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_wclr_val_reg, :thold_b]
  port :d_mode_dc => [:stq2_wclr_val_reg, :d_mode]
  port :sg_0 => [:stq2_wclr_val_reg, :sg]
  port :delay_lclkr_dc => [:stq2_wclr_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_wclr_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_wclr_val_reg, :mpw2_b]
  port :stq2_wclr_val_reg_scin => [:stq2_wclr_val_reg, :scin]
  port :stq2_wclr_val_d => [:stq2_wclr_val_reg, :din]
  port [:stq2_wclr_val_reg, :scout] => :stq2_wclr_val_reg_scout
  port [:stq2_wclr_val_reg, :dout] => :stq2_wclr_val_q

  instance :stq3_wclr_val_reg, TriRlmlatchP
  port :vdd => [:stq3_wclr_val_reg, :vd]
  port :gnd => [:stq3_wclr_val_reg, :gd]
  port :clk => [:stq3_wclr_val_reg, :clk]
  port :rst => [:stq3_wclr_val_reg, :rst]
  port :tiup => [:stq3_wclr_val_reg, :act]
  port :func_sl_force => [:stq3_wclr_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq3_wclr_val_reg, :thold_b]
  port :d_mode_dc => [:stq3_wclr_val_reg, :d_mode]
  port :sg_0 => [:stq3_wclr_val_reg, :sg]
  port :delay_lclkr_dc => [:stq3_wclr_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_wclr_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_wclr_val_reg, :mpw2_b]
  port :stq3_wclr_val_reg_scin => [:stq3_wclr_val_reg, :scin]
  port :stq3_wclr_val_d => [:stq3_wclr_val_reg, :din]
  port [:stq3_wclr_val_reg, :scout] => :stq3_wclr_val_reg_scout
  port [:stq3_wclr_val_reg, :dout] => :stq3_wclr_val_q

  instance :stq4_wclr_val_reg, TriRlmlatchP
  port :vdd => [:stq4_wclr_val_reg, :vd]
  port :gnd => [:stq4_wclr_val_reg, :gd]
  port :clk => [:stq4_wclr_val_reg, :clk]
  port :rst => [:stq4_wclr_val_reg, :rst]
  port :tiup => [:stq4_wclr_val_reg, :act]
  port :func_sl_force => [:stq4_wclr_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_wclr_val_reg, :thold_b]
  port :d_mode_dc => [:stq4_wclr_val_reg, :d_mode]
  port :sg_0 => [:stq4_wclr_val_reg, :sg]
  port :delay_lclkr_dc => [:stq4_wclr_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_wclr_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_wclr_val_reg, :mpw2_b]
  port :stq4_wclr_val_reg_scin => [:stq4_wclr_val_reg, :scin]
  port :stq4_wclr_val_d => [:stq4_wclr_val_reg, :din]
  port [:stq4_wclr_val_reg, :scout] => :stq4_wclr_val_reg_scout
  port [:stq4_wclr_val_reg, :dout] => :stq4_wclr_val_q

  instance :stq2_wclr_all_set_reg, TriRlmlatchP
  port :vdd => [:stq2_wclr_all_set_reg, :vd]
  port :gnd => [:stq2_wclr_all_set_reg, :gd]
  port :clk => [:stq2_wclr_all_set_reg, :clk]
  port :rst => [:stq2_wclr_all_set_reg, :rst]
  port :stq1_stg_act => [:stq2_wclr_all_set_reg, :act]
  port :func_sl_force => [:stq2_wclr_all_set_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_wclr_all_set_reg, :thold_b]
  port :d_mode_dc => [:stq2_wclr_all_set_reg, :d_mode]
  port :sg_0 => [:stq2_wclr_all_set_reg, :sg]
  port :delay_lclkr_dc => [:stq2_wclr_all_set_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_wclr_all_set_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_wclr_all_set_reg, :mpw2_b]
  port :stq2_wclr_all_set_reg_scin => [:stq2_wclr_all_set_reg, :scin]
  port :stq2_wclr_all_set_d => [:stq2_wclr_all_set_reg, :din]
  port [:stq2_wclr_all_set_reg, :scout] => :stq2_wclr_all_set_reg_scout
  port [:stq2_wclr_all_set_reg, :dout] => :stq2_wclr_all_set_q

  instance :stq3_wclr_all_set_reg, TriRegk23
  port :vdd => [:stq3_wclr_all_set_reg, :vd]
  port :gnd => [:stq3_wclr_all_set_reg, :gd]
  port :clk => [:stq3_wclr_all_set_reg, :clk]
  port :rst => [:stq3_wclr_all_set_reg, :rst]
  port :stq2_stg_act_q => [:stq3_wclr_all_set_reg, :act]
  port :func_nsl_force => [:stq3_wclr_all_set_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq3_wclr_all_set_reg, :thold_b]
  port :d_mode_dc => [:stq3_wclr_all_set_reg, :d_mode]
  port :sg_0 => [:stq3_wclr_all_set_reg, :sg]
  port :delay_lclkr_dc => [:stq3_wclr_all_set_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_wclr_all_set_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_wclr_all_set_reg, :mpw2_b]
  port :stq3_wclr_all_set_reg_scin => [:stq3_wclr_all_set_reg, :scin]
  port :stq3_wclr_all_set_d => [:stq3_wclr_all_set_reg, :din]
  port [:stq3_wclr_all_set_reg, :scout] => :stq3_wclr_all_set_reg_scout
  port [:stq3_wclr_all_set_reg, :dout] => :stq3_wclr_all_set_q

  instance :stq4_wclr_all_set_reg, TriRlmlatchP
  port :vdd => [:stq4_wclr_all_set_reg, :vd]
  port :gnd => [:stq4_wclr_all_set_reg, :gd]
  port :clk => [:stq4_wclr_all_set_reg, :clk]
  port :rst => [:stq4_wclr_all_set_reg, :rst]
  port :stq3_stg_act_q => [:stq4_wclr_all_set_reg, :act]
  port :func_sl_force => [:stq4_wclr_all_set_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_wclr_all_set_reg, :thold_b]
  port :d_mode_dc => [:stq4_wclr_all_set_reg, :d_mode]
  port :sg_0 => [:stq4_wclr_all_set_reg, :sg]
  port :delay_lclkr_dc => [:stq4_wclr_all_set_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_wclr_all_set_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_wclr_all_set_reg, :mpw2_b]
  port :stq4_wclr_all_set_reg_scin => [:stq4_wclr_all_set_reg, :scin]
  port :stq4_wclr_all_set_d => [:stq4_wclr_all_set_reg, :din]
  port [:stq4_wclr_all_set_reg, :scout] => :stq4_wclr_all_set_reg_scout
  port [:stq4_wclr_all_set_reg, :dout] => :stq4_wclr_all_set_q

  instance :stq2_epid_val_reg, TriRlmlatchP
  port :vdd => [:stq2_epid_val_reg, :vd]
  port :gnd => [:stq2_epid_val_reg, :gd]
  port :clk => [:stq2_epid_val_reg, :clk]
  port :rst => [:stq2_epid_val_reg, :rst]
  port :stq1_stg_act => [:stq2_epid_val_reg, :act]
  port :func_sl_force => [:stq2_epid_val_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_epid_val_reg, :thold_b]
  port :d_mode_dc => [:stq2_epid_val_reg, :d_mode]
  port :sg_0 => [:stq2_epid_val_reg, :sg]
  port :delay_lclkr_dc => [:stq2_epid_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_epid_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_epid_val_reg, :mpw2_b]
  port :stq2_epid_val_reg_scin => [:stq2_epid_val_reg, :scin]
  port :stq2_epid_val_d => [:stq2_epid_val_reg, :din]
  port [:stq2_epid_val_reg, :scout] => :stq2_epid_val_reg_scout
  port [:stq2_epid_val_reg, :dout] => :stq2_epid_val_q

  instance :stq4_rec_stcx_reg, TriRlmlatchP
  port :vdd => [:stq4_rec_stcx_reg, :vd]
  port :gnd => [:stq4_rec_stcx_reg, :gd]
  port :clk => [:stq4_rec_stcx_reg, :clk]
  port :rst => [:stq4_rec_stcx_reg, :rst]
  port :tiup => [:stq4_rec_stcx_reg, :act]
  port :func_sl_force => [:stq4_rec_stcx_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_rec_stcx_reg, :thold_b]
  port :d_mode_dc => [:stq4_rec_stcx_reg, :d_mode]
  port :sg_0 => [:stq4_rec_stcx_reg, :sg]
  port :delay_lclkr_dc => [:stq4_rec_stcx_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_rec_stcx_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_rec_stcx_reg, :mpw2_b]
  port :stq4_rec_stcx_reg_scin => [:stq4_rec_stcx_reg, :scin]
  port :stq4_rec_stcx_d => [:stq4_rec_stcx_reg, :din]
  port [:stq4_rec_stcx_reg, :scout] => :stq4_rec_stcx_reg_scout
  port [:stq4_rec_stcx_reg, :dout] => :stq4_rec_stcx_q

  instance :stq3_icswx_data_reg, TriRegk221
  port :vdd => [:stq3_icswx_data_reg, :vd]
  port :gnd => [:stq3_icswx_data_reg, :gd]
  port :clk => [:stq3_icswx_data_reg, :clk]
  port :rst => [:stq3_icswx_data_reg, :rst]
  port :stq2_stg_act_q => [:stq3_icswx_data_reg, :act]
  port :func_nsl_force => [:stq3_icswx_data_reg, :force_t]
  port :func_nsl_thold_0_b => [:stq3_icswx_data_reg, :thold_b]
  port :d_mode_dc => [:stq3_icswx_data_reg, :d_mode]
  port :sg_0 => [:stq3_icswx_data_reg, :sg]
  port :delay_lclkr_dc => [:stq3_icswx_data_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_icswx_data_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_icswx_data_reg, :mpw2_b]
  port :stq3_icswx_data_reg_scin => [:stq3_icswx_data_reg, :scin]
  port :stq3_icswx_data_d => [:stq3_icswx_data_reg, :din]
  port [:stq3_icswx_data_reg, :scout] => :stq3_icswx_data_reg_scout
  port [:stq3_icswx_data_reg, :dout] => :stq3_icswx_data_q

  instance :ex2_cr_fld_reg, TriRlmregP19
  port :vdd => [:ex2_cr_fld_reg, :vd]
  port :gnd => [:ex2_cr_fld_reg, :gd]
  port :clk => [:ex2_cr_fld_reg, :clk]
  port :rst => [:ex2_cr_fld_reg, :rst]
  port :ex1_instr_act => [:ex2_cr_fld_reg, :act]
  port :func_sl_force => [:ex2_cr_fld_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_cr_fld_reg, :thold_b]
  port :d_mode_dc => [:ex2_cr_fld_reg, :d_mode]
  port :sg_0 => [:ex2_cr_fld_reg, :sg]
  port :delay_lclkr_dc => [:ex2_cr_fld_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_cr_fld_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_cr_fld_reg, :mpw2_b]
  port :ex2_cr_fld_reg_scin => [:ex2_cr_fld_reg, :scin]
  port :ex2_cr_fld_d => [:ex2_cr_fld_reg, :din]
  port [:ex2_cr_fld_reg, :scout] => :ex2_cr_fld_reg_scout
  port [:ex2_cr_fld_reg, :dout] => :ex2_cr_fld_q

  instance :ex3_cr_fld_reg, TriRegk222
  port :vdd => [:ex3_cr_fld_reg, :vd]
  port :gnd => [:ex3_cr_fld_reg, :gd]
  port :clk => [:ex3_cr_fld_reg, :clk]
  port :rst => [:ex3_cr_fld_reg, :rst]
  port :ex2_stg_act_q => [:ex3_cr_fld_reg, :act]
  port :func_nsl_force => [:ex3_cr_fld_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex3_cr_fld_reg, :thold_b]
  port :d_mode_dc => [:ex3_cr_fld_reg, :d_mode]
  port :sg_0 => [:ex3_cr_fld_reg, :sg]
  port :delay_lclkr_dc => [:ex3_cr_fld_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_cr_fld_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_cr_fld_reg, :mpw2_b]
  port :ex3_cr_fld_reg_scin => [:ex3_cr_fld_reg, :scin]
  port :ex3_cr_fld_d => [:ex3_cr_fld_reg, :din]
  port [:ex3_cr_fld_reg, :scout] => :ex3_cr_fld_reg_scout
  port [:ex3_cr_fld_reg, :dout] => :ex3_cr_fld_q

  instance :ex4_cr_fld_reg, TriRlmregP19
  port :vdd => [:ex4_cr_fld_reg, :vd]
  port :gnd => [:ex4_cr_fld_reg, :gd]
  port :clk => [:ex4_cr_fld_reg, :clk]
  port :rst => [:ex4_cr_fld_reg, :rst]
  port :ex3_stg_act_q => [:ex4_cr_fld_reg, :act]
  port :func_sl_force => [:ex4_cr_fld_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_cr_fld_reg, :thold_b]
  port :d_mode_dc => [:ex4_cr_fld_reg, :d_mode]
  port :sg_0 => [:ex4_cr_fld_reg, :sg]
  port :delay_lclkr_dc => [:ex4_cr_fld_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_cr_fld_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_cr_fld_reg, :mpw2_b]
  port :ex4_cr_fld_reg_scin => [:ex4_cr_fld_reg, :scin]
  port :ex4_cr_fld_d => [:ex4_cr_fld_reg, :din]
  port [:ex4_cr_fld_reg, :scout] => :ex4_cr_fld_reg_scout
  port [:ex4_cr_fld_reg, :dout] => :ex4_cr_fld_q

  instance :ex5_cr_fld_reg, TriRegk222
  port :vdd => [:ex5_cr_fld_reg, :vd]
  port :gnd => [:ex5_cr_fld_reg, :gd]
  port :clk => [:ex5_cr_fld_reg, :clk]
  port :rst => [:ex5_cr_fld_reg, :rst]
  port :ex4_stg_act_q => [:ex5_cr_fld_reg, :act]
  port :func_nsl_force => [:ex5_cr_fld_reg, :force_t]
  port :func_nsl_thold_0_b => [:ex5_cr_fld_reg, :thold_b]
  port :d_mode_dc => [:ex5_cr_fld_reg, :d_mode]
  port :sg_0 => [:ex5_cr_fld_reg, :sg]
  port :delay_lclkr_dc => [:ex5_cr_fld_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_cr_fld_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_cr_fld_reg, :mpw2_b]
  port :ex5_cr_fld_reg_scin => [:ex5_cr_fld_reg, :scin]
  port :ex5_cr_fld_d => [:ex5_cr_fld_reg, :din]
  port [:ex5_cr_fld_reg, :scout] => :ex5_cr_fld_reg_scout
  port [:ex5_cr_fld_reg, :dout] => :ex5_cr_fld_q

  instance :dir_arr_rd_val_reg, TriRlmlatchP
  port :vdd => [:dir_arr_rd_val_reg, :vd]
  port :gnd => [:dir_arr_rd_val_reg, :gd]
  port :clk => [:dir_arr_rd_val_reg, :clk]
  port :rst => [:dir_arr_rd_val_reg, :rst]
  port :tiup => [:dir_arr_rd_val_reg, :act]
  port :func_sl_force => [:dir_arr_rd_val_reg, :force_t]
  port :func_sl_thold_0_b => [:dir_arr_rd_val_reg, :thold_b]
  port :d_mode_dc => [:dir_arr_rd_val_reg, :d_mode]
  port :sg_0 => [:dir_arr_rd_val_reg, :sg]
  port :delay_lclkr_dc => [:dir_arr_rd_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:dir_arr_rd_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:dir_arr_rd_val_reg, :mpw2_b]
  port :dir_arr_rd_val_reg_scin => [:dir_arr_rd_val_reg, :scin]
  port :dir_arr_rd_val_d => [:dir_arr_rd_val_reg, :din]
  port [:dir_arr_rd_val_reg, :scout] => :dir_arr_rd_val_reg_scout
  port [:dir_arr_rd_val_reg, :dout] => :dir_arr_rd_val_q

  instance :dir_arr_rd_tid_reg, TriRlmregP29
  port :vdd => [:dir_arr_rd_tid_reg, :vd]
  port :gnd => [:dir_arr_rd_tid_reg, :gd]
  port :clk => [:dir_arr_rd_tid_reg, :clk]
  port :rst => [:dir_arr_rd_tid_reg, :rst]
  port :tiup => [:dir_arr_rd_tid_reg, :act]
  port :func_sl_force => [:dir_arr_rd_tid_reg, :force_t]
  port :func_sl_thold_0_b => [:dir_arr_rd_tid_reg, :thold_b]
  port :d_mode_dc => [:dir_arr_rd_tid_reg, :d_mode]
  port :sg_0 => [:dir_arr_rd_tid_reg, :sg]
  port :delay_lclkr_dc => [:dir_arr_rd_tid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:dir_arr_rd_tid_reg, :mpw1_b]
  port :mpw2_dc_b => [:dir_arr_rd_tid_reg, :mpw2_b]
  port :dir_arr_rd_tid_reg_scin => [:dir_arr_rd_tid_reg, :scin]
  port :dir_arr_rd_tid_d => [:dir_arr_rd_tid_reg, :din]
  port [:dir_arr_rd_tid_reg, :scout] => :dir_arr_rd_tid_reg_scout
  port [:dir_arr_rd_tid_reg, :dout] => :dir_arr_rd_tid_q

  instance :dir_arr_rd_rv1_val_reg, TriRlmlatchP
  port :vdd => [:dir_arr_rd_rv1_val_reg, :vd]
  port :gnd => [:dir_arr_rd_rv1_val_reg, :gd]
  port :clk => [:dir_arr_rd_rv1_val_reg, :clk]
  port :rst => [:dir_arr_rd_rv1_val_reg, :rst]
  port :tiup => [:dir_arr_rd_rv1_val_reg, :act]
  port :func_sl_force => [:dir_arr_rd_rv1_val_reg, :force_t]
  port :func_sl_thold_0_b => [:dir_arr_rd_rv1_val_reg, :thold_b]
  port :d_mode_dc => [:dir_arr_rd_rv1_val_reg, :d_mode]
  port :sg_0 => [:dir_arr_rd_rv1_val_reg, :sg]
  port :delay_lclkr_dc => [:dir_arr_rd_rv1_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:dir_arr_rd_rv1_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:dir_arr_rd_rv1_val_reg, :mpw2_b]
  port :dir_arr_rd_rv1_val_reg_scin => [:dir_arr_rd_rv1_val_reg, :scin]
  port :dir_arr_rd_rv1_val_d => [:dir_arr_rd_rv1_val_reg, :din]
  port [:dir_arr_rd_rv1_val_reg, :scout] => :dir_arr_rd_rv1_val_reg_scout
  port [:dir_arr_rd_rv1_val_reg, :dout] => :dir_arr_rd_rv1_val_q

  instance :dir_arr_rd_ex0_done_reg, TriRlmlatchP
  port :vdd => [:dir_arr_rd_ex0_done_reg, :vd]
  port :gnd => [:dir_arr_rd_ex0_done_reg, :gd]
  port :clk => [:dir_arr_rd_ex0_done_reg, :clk]
  port :rst => [:dir_arr_rd_ex0_done_reg, :rst]
  port :tiup => [:dir_arr_rd_ex0_done_reg, :act]
  port :func_sl_force => [:dir_arr_rd_ex0_done_reg, :force_t]
  port :func_sl_thold_0_b => [:dir_arr_rd_ex0_done_reg, :thold_b]
  port :d_mode_dc => [:dir_arr_rd_ex0_done_reg, :d_mode]
  port :sg_0 => [:dir_arr_rd_ex0_done_reg, :sg]
  port :delay_lclkr_dc => [:dir_arr_rd_ex0_done_reg, :delay_lclkr]
  port :mpw1_dc_b => [:dir_arr_rd_ex0_done_reg, :mpw1_b]
  port :mpw2_dc_b => [:dir_arr_rd_ex0_done_reg, :mpw2_b]
  port :dir_arr_rd_ex0_done_reg_scin => [:dir_arr_rd_ex0_done_reg, :scin]
  port :dir_arr_rd_ex0_done_d => [:dir_arr_rd_ex0_done_reg, :din]
  port [:dir_arr_rd_ex0_done_reg, :scout] => :dir_arr_rd_ex0_done_reg_scout
  port [:dir_arr_rd_ex0_done_reg, :dout] => :dir_arr_rd_ex0_done_q

  instance :dir_arr_rd_ex1_done_reg, TriRegk23
  port :vdd => [:dir_arr_rd_ex1_done_reg, :vd]
  port :gnd => [:dir_arr_rd_ex1_done_reg, :gd]
  port :clk => [:dir_arr_rd_ex1_done_reg, :clk]
  port :rst => [:dir_arr_rd_ex1_done_reg, :rst]
  port :tiup => [:dir_arr_rd_ex1_done_reg, :act]
  port :func_nsl_force => [:dir_arr_rd_ex1_done_reg, :force_t]
  port :func_nsl_thold_0_b => [:dir_arr_rd_ex1_done_reg, :thold_b]
  port :d_mode_dc => [:dir_arr_rd_ex1_done_reg, :d_mode]
  port :sg_0 => [:dir_arr_rd_ex1_done_reg, :sg]
  port :delay_lclkr_dc => [:dir_arr_rd_ex1_done_reg, :delay_lclkr]
  port :mpw1_dc_b => [:dir_arr_rd_ex1_done_reg, :mpw1_b]
  port :mpw2_dc_b => [:dir_arr_rd_ex1_done_reg, :mpw2_b]
  port :dir_arr_rd_ex1_done_reg_scin => [:dir_arr_rd_ex1_done_reg, :scin]
  port :dir_arr_rd_ex1_done_d => [:dir_arr_rd_ex1_done_reg, :din]
  port [:dir_arr_rd_ex1_done_reg, :scout] => :dir_arr_rd_ex1_done_reg_scout
  port [:dir_arr_rd_ex1_done_reg, :dout] => :dir_arr_rd_ex1_done_q

  instance :dir_arr_rd_ex2_done_reg, TriRlmlatchP
  port :vdd => [:dir_arr_rd_ex2_done_reg, :vd]
  port :gnd => [:dir_arr_rd_ex2_done_reg, :gd]
  port :clk => [:dir_arr_rd_ex2_done_reg, :clk]
  port :rst => [:dir_arr_rd_ex2_done_reg, :rst]
  port :tiup => [:dir_arr_rd_ex2_done_reg, :act]
  port :func_sl_force => [:dir_arr_rd_ex2_done_reg, :force_t]
  port :func_sl_thold_0_b => [:dir_arr_rd_ex2_done_reg, :thold_b]
  port :d_mode_dc => [:dir_arr_rd_ex2_done_reg, :d_mode]
  port :sg_0 => [:dir_arr_rd_ex2_done_reg, :sg]
  port :delay_lclkr_dc => [:dir_arr_rd_ex2_done_reg, :delay_lclkr]
  port :mpw1_dc_b => [:dir_arr_rd_ex2_done_reg, :mpw1_b]
  port :mpw2_dc_b => [:dir_arr_rd_ex2_done_reg, :mpw2_b]
  port :dir_arr_rd_ex2_done_reg_scin => [:dir_arr_rd_ex2_done_reg, :scin]
  port :dir_arr_rd_ex2_done_d => [:dir_arr_rd_ex2_done_reg, :din]
  port [:dir_arr_rd_ex2_done_reg, :scout] => :dir_arr_rd_ex2_done_reg_scout
  port [:dir_arr_rd_ex2_done_reg, :dout] => :dir_arr_rd_ex2_done_q

  instance :dir_arr_rd_ex3_done_reg, TriRegk23
  port :vdd => [:dir_arr_rd_ex3_done_reg, :vd]
  port :gnd => [:dir_arr_rd_ex3_done_reg, :gd]
  port :clk => [:dir_arr_rd_ex3_done_reg, :clk]
  port :rst => [:dir_arr_rd_ex3_done_reg, :rst]
  port :tiup => [:dir_arr_rd_ex3_done_reg, :act]
  port :func_nsl_force => [:dir_arr_rd_ex3_done_reg, :force_t]
  port :func_nsl_thold_0_b => [:dir_arr_rd_ex3_done_reg, :thold_b]
  port :d_mode_dc => [:dir_arr_rd_ex3_done_reg, :d_mode]
  port :sg_0 => [:dir_arr_rd_ex3_done_reg, :sg]
  port :delay_lclkr_dc => [:dir_arr_rd_ex3_done_reg, :delay_lclkr]
  port :mpw1_dc_b => [:dir_arr_rd_ex3_done_reg, :mpw1_b]
  port :mpw2_dc_b => [:dir_arr_rd_ex3_done_reg, :mpw2_b]
  port :dir_arr_rd_ex3_done_reg_scin => [:dir_arr_rd_ex3_done_reg, :scin]
  port :dir_arr_rd_ex3_done_d => [:dir_arr_rd_ex3_done_reg, :din]
  port [:dir_arr_rd_ex3_done_reg, :scout] => :dir_arr_rd_ex3_done_reg_scout
  port [:dir_arr_rd_ex3_done_reg, :dout] => :dir_arr_rd_ex3_done_q

  instance :dir_arr_rd_ex4_done_reg, TriRlmlatchP
  port :vdd => [:dir_arr_rd_ex4_done_reg, :vd]
  port :gnd => [:dir_arr_rd_ex4_done_reg, :gd]
  port :clk => [:dir_arr_rd_ex4_done_reg, :clk]
  port :rst => [:dir_arr_rd_ex4_done_reg, :rst]
  port :tiup => [:dir_arr_rd_ex4_done_reg, :act]
  port :func_sl_force => [:dir_arr_rd_ex4_done_reg, :force_t]
  port :func_sl_thold_0_b => [:dir_arr_rd_ex4_done_reg, :thold_b]
  port :d_mode_dc => [:dir_arr_rd_ex4_done_reg, :d_mode]
  port :sg_0 => [:dir_arr_rd_ex4_done_reg, :sg]
  port :delay_lclkr_dc => [:dir_arr_rd_ex4_done_reg, :delay_lclkr]
  port :mpw1_dc_b => [:dir_arr_rd_ex4_done_reg, :mpw1_b]
  port :mpw2_dc_b => [:dir_arr_rd_ex4_done_reg, :mpw2_b]
  port :dir_arr_rd_ex4_done_reg_scin => [:dir_arr_rd_ex4_done_reg, :scin]
  port :dir_arr_rd_ex4_done_d => [:dir_arr_rd_ex4_done_reg, :din]
  port [:dir_arr_rd_ex4_done_reg, :scout] => :dir_arr_rd_ex4_done_reg_scout
  port [:dir_arr_rd_ex4_done_reg, :dout] => :dir_arr_rd_ex4_done_q

  instance :dir_arr_rd_ex5_done_reg, TriRegk23
  port :vdd => [:dir_arr_rd_ex5_done_reg, :vd]
  port :gnd => [:dir_arr_rd_ex5_done_reg, :gd]
  port :clk => [:dir_arr_rd_ex5_done_reg, :clk]
  port :rst => [:dir_arr_rd_ex5_done_reg, :rst]
  port :tiup => [:dir_arr_rd_ex5_done_reg, :act]
  port :func_nsl_force => [:dir_arr_rd_ex5_done_reg, :force_t]
  port :func_nsl_thold_0_b => [:dir_arr_rd_ex5_done_reg, :thold_b]
  port :d_mode_dc => [:dir_arr_rd_ex5_done_reg, :d_mode]
  port :sg_0 => [:dir_arr_rd_ex5_done_reg, :sg]
  port :delay_lclkr_dc => [:dir_arr_rd_ex5_done_reg, :delay_lclkr]
  port :mpw1_dc_b => [:dir_arr_rd_ex5_done_reg, :mpw1_b]
  port :mpw2_dc_b => [:dir_arr_rd_ex5_done_reg, :mpw2_b]
  port :dir_arr_rd_ex5_done_reg_scin => [:dir_arr_rd_ex5_done_reg, :scin]
  port :dir_arr_rd_ex5_done_d => [:dir_arr_rd_ex5_done_reg, :din]
  port [:dir_arr_rd_ex5_done_reg, :scout] => :dir_arr_rd_ex5_done_reg_scout
  port [:dir_arr_rd_ex5_done_reg, :dout] => :dir_arr_rd_ex5_done_q

  instance :dir_arr_rd_ex6_done_reg, TriRlmlatchP
  port :vdd => [:dir_arr_rd_ex6_done_reg, :vd]
  port :gnd => [:dir_arr_rd_ex6_done_reg, :gd]
  port :clk => [:dir_arr_rd_ex6_done_reg, :clk]
  port :rst => [:dir_arr_rd_ex6_done_reg, :rst]
  port :tiup => [:dir_arr_rd_ex6_done_reg, :act]
  port :func_sl_force => [:dir_arr_rd_ex6_done_reg, :force_t]
  port :func_sl_thold_0_b => [:dir_arr_rd_ex6_done_reg, :thold_b]
  port :d_mode_dc => [:dir_arr_rd_ex6_done_reg, :d_mode]
  port :sg_0 => [:dir_arr_rd_ex6_done_reg, :sg]
  port :delay_lclkr_dc => [:dir_arr_rd_ex6_done_reg, :delay_lclkr]
  port :mpw1_dc_b => [:dir_arr_rd_ex6_done_reg, :mpw1_b]
  port :mpw2_dc_b => [:dir_arr_rd_ex6_done_reg, :mpw2_b]
  port :dir_arr_rd_ex6_done_reg_scin => [:dir_arr_rd_ex6_done_reg, :scin]
  port :dir_arr_rd_ex6_done_d => [:dir_arr_rd_ex6_done_reg, :din]
  port [:dir_arr_rd_ex6_done_reg, :scout] => :dir_arr_rd_ex6_done_reg_scout
  port [:dir_arr_rd_ex6_done_reg, :dout] => :dir_arr_rd_ex6_done_q

  instance :pc_lq_ram_active_reg, TriRlmregP29
  port :vdd => [:pc_lq_ram_active_reg, :vd]
  port :gnd => [:pc_lq_ram_active_reg, :gd]
  port :clk => [:pc_lq_ram_active_reg, :clk]
  port :rst => [:pc_lq_ram_active_reg, :rst]
  port :tiup => [:pc_lq_ram_active_reg, :act]
  port :func_sl_force => [:pc_lq_ram_active_reg, :force_t]
  port :func_sl_thold_0_b => [:pc_lq_ram_active_reg, :thold_b]
  port :d_mode_dc => [:pc_lq_ram_active_reg, :d_mode]
  port :sg_0 => [:pc_lq_ram_active_reg, :sg]
  port :delay_lclkr_dc => [:pc_lq_ram_active_reg, :delay_lclkr]
  port :mpw1_dc_b => [:pc_lq_ram_active_reg, :mpw1_b]
  port :mpw2_dc_b => [:pc_lq_ram_active_reg, :mpw2_b]
  port :pc_lq_ram_active_reg_scin => [:pc_lq_ram_active_reg, :scin]
  port :pc_lq_ram_active_d => [:pc_lq_ram_active_reg, :din]
  port [:pc_lq_ram_active_reg, :scout] => :pc_lq_ram_active_reg_scout
  port [:pc_lq_ram_active_reg, :dout] => :pc_lq_ram_active_q

  instance :lq_pc_ram_data_val_reg, TriRlmlatchP
  port :vdd => [:lq_pc_ram_data_val_reg, :vd]
  port :gnd => [:lq_pc_ram_data_val_reg, :gd]
  port :clk => [:lq_pc_ram_data_val_reg, :clk]
  port :rst => [:lq_pc_ram_data_val_reg, :rst]
  port :tiup => [:lq_pc_ram_data_val_reg, :act]
  port :func_sl_force => [:lq_pc_ram_data_val_reg, :force_t]
  port :func_sl_thold_0_b => [:lq_pc_ram_data_val_reg, :thold_b]
  port :d_mode_dc => [:lq_pc_ram_data_val_reg, :d_mode]
  port :sg_0 => [:lq_pc_ram_data_val_reg, :sg]
  port :delay_lclkr_dc => [:lq_pc_ram_data_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:lq_pc_ram_data_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:lq_pc_ram_data_val_reg, :mpw2_b]
  port :lq_pc_ram_data_val_reg_scin => [:lq_pc_ram_data_val_reg, :scin]
  port :lq_pc_ram_data_val_d => [:lq_pc_ram_data_val_reg, :din]
  port [:lq_pc_ram_data_val_reg, :scout] => :lq_pc_ram_data_val_reg_scout
  port [:lq_pc_ram_data_val_reg, :dout] => :lq_pc_ram_data_val_q

  instance :ex1_stg_act_reg, TriRlmlatchP
  port :vdd => [:ex1_stg_act_reg, :vd]
  port :gnd => [:ex1_stg_act_reg, :gd]
  port :clk => [:ex1_stg_act_reg, :clk]
  port :rst => [:ex1_stg_act_reg, :rst]
  port :tiup => [:ex1_stg_act_reg, :act]
  port :func_sl_force => [:ex1_stg_act_reg, :force_t]
  port :func_sl_thold_0_b => [:ex1_stg_act_reg, :thold_b]
  port :d_mode_dc => [:ex1_stg_act_reg, :d_mode]
  port :sg_0 => [:ex1_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:ex1_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex1_stg_act_reg, :mpw2_b]
  port :ex1_stg_act_reg_scin => [:ex1_stg_act_reg, :scin]
  port :ex1_stg_act_d => [:ex1_stg_act_reg, :din]
  port [:ex1_stg_act_reg, :scout] => :ex1_stg_act_reg_scout
  port [:ex1_stg_act_reg, :dout] => :ex1_stg_act_q

  instance :ex2_stg_act_reg, TriRlmlatchP
  port :vdd => [:ex2_stg_act_reg, :vd]
  port :gnd => [:ex2_stg_act_reg, :gd]
  port :clk => [:ex2_stg_act_reg, :clk]
  port :rst => [:ex2_stg_act_reg, :rst]
  port :tiup => [:ex2_stg_act_reg, :act]
  port :func_sl_force => [:ex2_stg_act_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_stg_act_reg, :thold_b]
  port :d_mode_dc => [:ex2_stg_act_reg, :d_mode]
  port :sg_0 => [:ex2_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:ex2_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_stg_act_reg, :mpw2_b]
  port :ex2_stg_act_reg_scin => [:ex2_stg_act_reg, :scin]
  port :ex2_stg_act_d => [:ex2_stg_act_reg, :din]
  port [:ex2_stg_act_reg, :scout] => :ex2_stg_act_reg_scout
  port [:ex2_stg_act_reg, :dout] => :ex2_stg_act_q

  instance :ex3_stg_act_reg, TriRlmlatchP
  port :vdd => [:ex3_stg_act_reg, :vd]
  port :gnd => [:ex3_stg_act_reg, :gd]
  port :clk => [:ex3_stg_act_reg, :clk]
  port :rst => [:ex3_stg_act_reg, :rst]
  port :tiup => [:ex3_stg_act_reg, :act]
  port :func_sl_force => [:ex3_stg_act_reg, :force_t]
  port :func_sl_thold_0_b => [:ex3_stg_act_reg, :thold_b]
  port :d_mode_dc => [:ex3_stg_act_reg, :d_mode]
  port :sg_0 => [:ex3_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:ex3_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_stg_act_reg, :mpw2_b]
  port :ex3_stg_act_reg_scin => [:ex3_stg_act_reg, :scin]
  port :ex3_stg_act_d => [:ex3_stg_act_reg, :din]
  port [:ex3_stg_act_reg, :scout] => :ex3_stg_act_reg_scout
  port [:ex3_stg_act_reg, :dout] => :ex3_stg_act_q

  instance :ex4_stg_act_reg, TriRlmlatchP
  port :vdd => [:ex4_stg_act_reg, :vd]
  port :gnd => [:ex4_stg_act_reg, :gd]
  port :clk => [:ex4_stg_act_reg, :clk]
  port :rst => [:ex4_stg_act_reg, :rst]
  port :tiup => [:ex4_stg_act_reg, :act]
  port :func_sl_force => [:ex4_stg_act_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_stg_act_reg, :thold_b]
  port :d_mode_dc => [:ex4_stg_act_reg, :d_mode]
  port :sg_0 => [:ex4_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:ex4_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_stg_act_reg, :mpw2_b]
  port :ex4_stg_act_reg_scin => [:ex4_stg_act_reg, :scin]
  port :ex4_stg_act_d => [:ex4_stg_act_reg, :din]
  port [:ex4_stg_act_reg, :scout] => :ex4_stg_act_reg_scout
  port [:ex4_stg_act_reg, :dout] => :ex4_stg_act_q

  instance :ex5_stg_act_reg, TriRlmlatchP
  port :vdd => [:ex5_stg_act_reg, :vd]
  port :gnd => [:ex5_stg_act_reg, :gd]
  port :clk => [:ex5_stg_act_reg, :clk]
  port :rst => [:ex5_stg_act_reg, :rst]
  port :tiup => [:ex5_stg_act_reg, :act]
  port :func_sl_force => [:ex5_stg_act_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_stg_act_reg, :thold_b]
  port :d_mode_dc => [:ex5_stg_act_reg, :d_mode]
  port :sg_0 => [:ex5_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:ex5_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_stg_act_reg, :mpw2_b]
  port :ex5_stg_act_reg_scin => [:ex5_stg_act_reg, :scin]
  port :ex5_stg_act_d => [:ex5_stg_act_reg, :din]
  port [:ex5_stg_act_reg, :scout] => :ex5_stg_act_reg_scout
  port [:ex5_stg_act_reg, :dout] => :ex5_stg_act_q

  instance :ex6_stg_act_reg, TriRlmlatchP
  port :vdd => [:ex6_stg_act_reg, :vd]
  port :gnd => [:ex6_stg_act_reg, :gd]
  port :clk => [:ex6_stg_act_reg, :clk]
  port :rst => [:ex6_stg_act_reg, :rst]
  port :tiup => [:ex6_stg_act_reg, :act]
  port :func_sl_force => [:ex6_stg_act_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_stg_act_reg, :thold_b]
  port :d_mode_dc => [:ex6_stg_act_reg, :d_mode]
  port :sg_0 => [:ex6_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:ex6_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_stg_act_reg, :mpw2_b]
  port :ex6_stg_act_reg_scin => [:ex6_stg_act_reg, :scin]
  port :ex6_stg_act_d => [:ex6_stg_act_reg, :din]
  port [:ex6_stg_act_reg, :scout] => :ex6_stg_act_reg_scout
  port [:ex6_stg_act_reg, :dout] => :ex6_stg_act_q

  instance :binv2_stg_act_reg, TriRlmlatchP
  port :vdd => [:binv2_stg_act_reg, :vd]
  port :gnd => [:binv2_stg_act_reg, :gd]
  port :clk => [:binv2_stg_act_reg, :clk]
  port :rst => [:binv2_stg_act_reg, :rst]
  port :tiup => [:binv2_stg_act_reg, :act]
  port :func_slp_sl_force => [:binv2_stg_act_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:binv2_stg_act_reg, :thold_b]
  port :d_mode_dc => [:binv2_stg_act_reg, :d_mode]
  port :sg_0 => [:binv2_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:binv2_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:binv2_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:binv2_stg_act_reg, :mpw2_b]
  port :binv2_stg_act_reg_scin => [:binv2_stg_act_reg, :scin]
  port :binv2_stg_act_d => [:binv2_stg_act_reg, :din]
  port [:binv2_stg_act_reg, :scout] => :binv2_stg_act_reg_scout
  port [:binv2_stg_act_reg, :dout] => :binv2_stg_act_q

  instance :binv3_stg_act_reg, TriRlmlatchP
  port :vdd => [:binv3_stg_act_reg, :vd]
  port :gnd => [:binv3_stg_act_reg, :gd]
  port :clk => [:binv3_stg_act_reg, :clk]
  port :rst => [:binv3_stg_act_reg, :rst]
  port :tiup => [:binv3_stg_act_reg, :act]
  port :func_slp_sl_force => [:binv3_stg_act_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:binv3_stg_act_reg, :thold_b]
  port :d_mode_dc => [:binv3_stg_act_reg, :d_mode]
  port :sg_0 => [:binv3_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:binv3_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:binv3_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:binv3_stg_act_reg, :mpw2_b]
  port :binv3_stg_act_reg_scin => [:binv3_stg_act_reg, :scin]
  port :binv3_stg_act_d => [:binv3_stg_act_reg, :din]
  port [:binv3_stg_act_reg, :scout] => :binv3_stg_act_reg_scout
  port [:binv3_stg_act_reg, :dout] => :binv3_stg_act_q

  instance :binv4_stg_act_reg, TriRlmlatchP
  port :vdd => [:binv4_stg_act_reg, :vd]
  port :gnd => [:binv4_stg_act_reg, :gd]
  port :clk => [:binv4_stg_act_reg, :clk]
  port :rst => [:binv4_stg_act_reg, :rst]
  port :tiup => [:binv4_stg_act_reg, :act]
  port :func_slp_sl_force => [:binv4_stg_act_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:binv4_stg_act_reg, :thold_b]
  port :d_mode_dc => [:binv4_stg_act_reg, :d_mode]
  port :sg_0 => [:binv4_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:binv4_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:binv4_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:binv4_stg_act_reg, :mpw2_b]
  port :binv4_stg_act_reg_scin => [:binv4_stg_act_reg, :scin]
  port :binv4_stg_act_d => [:binv4_stg_act_reg, :din]
  port [:binv4_stg_act_reg, :scout] => :binv4_stg_act_reg_scout
  port [:binv4_stg_act_reg, :dout] => :binv4_stg_act_q

  instance :binv5_stg_act_reg, TriRlmlatchP
  port :vdd => [:binv5_stg_act_reg, :vd]
  port :gnd => [:binv5_stg_act_reg, :gd]
  port :clk => [:binv5_stg_act_reg, :clk]
  port :rst => [:binv5_stg_act_reg, :rst]
  port :tiup => [:binv5_stg_act_reg, :act]
  port :func_slp_sl_force => [:binv5_stg_act_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:binv5_stg_act_reg, :thold_b]
  port :d_mode_dc => [:binv5_stg_act_reg, :d_mode]
  port :sg_0 => [:binv5_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:binv5_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:binv5_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:binv5_stg_act_reg, :mpw2_b]
  port :binv5_stg_act_reg_scin => [:binv5_stg_act_reg, :scin]
  port :binv5_stg_act_d => [:binv5_stg_act_reg, :din]
  port [:binv5_stg_act_reg, :scout] => :binv5_stg_act_reg_scout
  port [:binv5_stg_act_reg, :dout] => :binv5_stg_act_q

  instance :binv6_stg_act_reg, TriRlmlatchP
  port :vdd => [:binv6_stg_act_reg, :vd]
  port :gnd => [:binv6_stg_act_reg, :gd]
  port :clk => [:binv6_stg_act_reg, :clk]
  port :rst => [:binv6_stg_act_reg, :rst]
  port :tiup => [:binv6_stg_act_reg, :act]
  port :func_slp_sl_force => [:binv6_stg_act_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:binv6_stg_act_reg, :thold_b]
  port :d_mode_dc => [:binv6_stg_act_reg, :d_mode]
  port :sg_0 => [:binv6_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:binv6_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:binv6_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:binv6_stg_act_reg, :mpw2_b]
  port :binv6_stg_act_reg_scin => [:binv6_stg_act_reg, :scin]
  port :binv6_stg_act_d => [:binv6_stg_act_reg, :din]
  port [:binv6_stg_act_reg, :scout] => :binv6_stg_act_reg_scout
  port [:binv6_stg_act_reg, :dout] => :binv6_stg_act_q

  instance :stq2_stg_act_reg, TriRlmlatchP
  port :vdd => [:stq2_stg_act_reg, :vd]
  port :gnd => [:stq2_stg_act_reg, :gd]
  port :clk => [:stq2_stg_act_reg, :clk]
  port :rst => [:stq2_stg_act_reg, :rst]
  port :tiup => [:stq2_stg_act_reg, :act]
  port :func_sl_force => [:stq2_stg_act_reg, :force_t]
  port :func_sl_thold_0_b => [:stq2_stg_act_reg, :thold_b]
  port :d_mode_dc => [:stq2_stg_act_reg, :d_mode]
  port :sg_0 => [:stq2_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:stq2_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq2_stg_act_reg, :mpw2_b]
  port :stq2_stg_act_reg_scin => [:stq2_stg_act_reg, :scin]
  port :stq2_stg_act_d => [:stq2_stg_act_reg, :din]
  port [:stq2_stg_act_reg, :scout] => :stq2_stg_act_reg_scout
  port [:stq2_stg_act_reg, :dout] => :stq2_stg_act_q

  instance :stq3_stg_act_reg, TriRlmlatchP
  port :vdd => [:stq3_stg_act_reg, :vd]
  port :gnd => [:stq3_stg_act_reg, :gd]
  port :clk => [:stq3_stg_act_reg, :clk]
  port :rst => [:stq3_stg_act_reg, :rst]
  port :tiup => [:stq3_stg_act_reg, :act]
  port :func_sl_force => [:stq3_stg_act_reg, :force_t]
  port :func_sl_thold_0_b => [:stq3_stg_act_reg, :thold_b]
  port :d_mode_dc => [:stq3_stg_act_reg, :d_mode]
  port :sg_0 => [:stq3_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:stq3_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq3_stg_act_reg, :mpw2_b]
  port :stq3_stg_act_reg_scin => [:stq3_stg_act_reg, :scin]
  port :stq3_stg_act_d => [:stq3_stg_act_reg, :din]
  port [:stq3_stg_act_reg, :scout] => :stq3_stg_act_reg_scout
  port [:stq3_stg_act_reg, :dout] => :stq3_stg_act_q

  instance :stq4_stg_act_reg, TriRlmlatchP
  port :vdd => [:stq4_stg_act_reg, :vd]
  port :gnd => [:stq4_stg_act_reg, :gd]
  port :clk => [:stq4_stg_act_reg, :clk]
  port :rst => [:stq4_stg_act_reg, :rst]
  port :tiup => [:stq4_stg_act_reg, :act]
  port :func_sl_force => [:stq4_stg_act_reg, :force_t]
  port :func_sl_thold_0_b => [:stq4_stg_act_reg, :thold_b]
  port :d_mode_dc => [:stq4_stg_act_reg, :d_mode]
  port :sg_0 => [:stq4_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:stq4_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq4_stg_act_reg, :mpw2_b]
  port :stq4_stg_act_reg_scin => [:stq4_stg_act_reg, :scin]
  port :stq4_stg_act_d => [:stq4_stg_act_reg, :din]
  port [:stq4_stg_act_reg, :scout] => :stq4_stg_act_reg_scout
  port [:stq4_stg_act_reg, :dout] => :stq4_stg_act_q

  instance :stq5_stg_act_reg, TriRlmlatchP
  port :vdd => [:stq5_stg_act_reg, :vd]
  port :gnd => [:stq5_stg_act_reg, :gd]
  port :clk => [:stq5_stg_act_reg, :clk]
  port :rst => [:stq5_stg_act_reg, :rst]
  port :tiup => [:stq5_stg_act_reg, :act]
  port :func_sl_force => [:stq5_stg_act_reg, :force_t]
  port :func_sl_thold_0_b => [:stq5_stg_act_reg, :thold_b]
  port :d_mode_dc => [:stq5_stg_act_reg, :d_mode]
  port :sg_0 => [:stq5_stg_act_reg, :sg]
  port :delay_lclkr_dc => [:stq5_stg_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq5_stg_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq5_stg_act_reg, :mpw2_b]
  port :stq5_stg_act_reg_scin => [:stq5_stg_act_reg, :scin]
  port :stq5_stg_act_d => [:stq5_stg_act_reg, :din]
  port [:stq5_stg_act_reg, :scout] => :stq5_stg_act_reg_scout
  port [:stq5_stg_act_reg, :dout] => :stq5_stg_act_q

  behavior do
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    _unused_1 = (((ex3_rot_sel_non_le[4] | ex3_alg_bit_le_sel[4]) | reduce_or(hypervisor_state)) | reduce_or(ex4_p_addr[5..0]))
    unused <= ((_unused_1 | tidn) | reduce_or(spr_dcc_spr_lesr))
    ex1_stg_act_d <= (dec_dcc_ex0_act | clkg_ctl_override_q)
    ex1_stg_act <= (dec_dcc_ex1_cmd_act | clkg_ctl_override_q)
    ex2_stg_act_d <= ex1_stg_act
    ex3_stg_act_d <= ex2_stg_act_q
    ex4_stg_act_d <= ex3_stg_act_q
    ex5_stg_act_d <= ex4_stg_act_q
    ex6_stg_act_d <= ex5_stg_act_q
    ex1_instr_act <= (ex1_stg_act_q | dec_dcc_ex1_pfetch_val)
    binv1_stg_act <= (ex1_binv_val_q | clkg_ctl_override_q)
    binv2_stg_act_d <= binv1_stg_act
    binv3_stg_act_d <= binv2_stg_act_q
    binv4_stg_act_d <= binv3_stg_act_q
    binv5_stg_act_d <= binv4_stg_act_q
    binv6_stg_act_d <= binv5_stg_act_q
    ex2_binv2_stg_act <= (ex2_stg_act_q | binv2_stg_act_q)
    ex3_binv3_stg_act <= (ex3_stg_act_q | binv3_stg_act_q)
    ex4_binv4_stg_act <= (ex4_stg_act_q | binv4_stg_act_q)
    ex5_binv5_stg_act <= (ex5_stg_act_q | binv5_stg_act_q)
    ex6_binv6_stg_act <= (ex6_stg_act_q | binv6_stg_act_q)
    ex4_darr_rd_act <= dir_arr_rd_ex4_done_q
    ex5_darr_rd_act <= dir_arr_rd_ex5_done_q
    lq0_iu_act <= (ex5_stg_act_q | lsq_ctl_stq_cpl_ready)
    stq1_stg_act <= (lsq_ctl_stq1_stg_act | clkg_ctl_override_q)
    stq2_stg_act_d <= stq1_stg_act
    stq3_stg_act_d <= stq2_stg_act_q
    stq4_stg_act_d <= stq3_stg_act_q
    stq5_stg_act_d <= stq4_stg_act_q
    iu_lq_recirc_val_d <= iu_lq_recirc_val
    iu_lq_cp_flush_d <= iu_lq_cp_flush
    xer_lq_cp_rd_so_d <= xu_lq_xer_cp_rd
    ex0_i0_vld_d <= rv_lq_rv1_i0_vld
    ex0_i0_ucode_preissue_d <= rv_lq_rv1_i0_ucode_preissue
    ex0_i0_2ucode_d <= rv_lq_rv1_i0_2ucode
    ex0_i0_ucode_cnt_d <= rv_lq_rv1_i0_ucode_cnt
    ex0_i1_vld_d <= rv_lq_rv1_i1_vld
    ex0_i1_ucode_preissue_d <= rv_lq_rv1_i1_ucode_preissue
    ex0_i1_2ucode_d <= rv_lq_rv1_i1_2ucode
    ex0_i1_ucode_cnt_d <= rv_lq_rv1_i1_ucode_cnt
    spr_ccr2_ap_d <= xu_lq_spr_ccr2_ap
    spr_ccr2_en_trace_d <= xu_lq_spr_ccr2_en_trace
    spr_ccr2_ucode_dis_d <= xu_lq_spr_ccr2_ucode_dis
    spr_ccr2_notlb_d <= xu_lq_spr_ccr2_notlb
    spr_xucr0_en_trace_um_d <= xu_lq_spr_xucr0_trace_um
    ex4_mtspr_trace_tid_en <= reduce_or((spr_xucr0_en_trace_um_q & ex4_thrd_id_q))
    ex4_mtspr_trace_en <= ((ex4_mtspr_trace_q & spr_ccr2_en_trace_q) & (ex4_mtspr_trace_tid_en | (~ex4_spr_msr_pr)))
    ex4_mtspr_trace_dis <= (ex4_mtspr_trace_q & (~(spr_ccr2_en_trace_q & (ex4_mtspr_trace_tid_en | (~ex4_spr_msr_pr)))))
    clkg_ctl_override_d <= xu_lq_spr_xucr0_clkg_ctl
    spr_xucr0_wlk_d <= (xu_lq_spr_xucr0_wlk & (~xu_lq_spr_ccr2_dfrat))
    way_lck_rmt <= mux((~spr_xucr0_wlk_q), lit(0xffffffff, width: 32), spr_dcc_spr_xucr2_rmt)
    spr_xucr0_mbar_ack_d <= xu_lq_spr_xucr0_mbar_ack
    spr_xucr0_tlbsync_d <= xu_lq_spr_xucr0_tlbsync
    spr_xucr0_dcdis_d <= xu_lq_spr_xucr0_dcdis
    spr_xucr0_aflsta_d <= xu_lq_spr_xucr0_aflsta
    spr_xucr0_flsta_d <= xu_lq_spr_xucr0_flsta
    spr_xucr0_mddp_d <= xu_lq_spr_xucr0_mddp
    spr_xucr0_mdcp_d <= xu_lq_spr_xucr0_mdcp
    spr_xucr4_mmu_mchk_d <= xu_lq_spr_xucr4_mmu_mchk
    spr_xucr4_mddmh_d <= xu_lq_spr_xucr4_mddmh
    spr_msr_fp_d <= xu_lq_spr_msr_fp
    spr_msr_fp <= reduce_or((spr_msr_fp_q & ex3_thrd_id_q))
    spr_msr_spv_d <= xu_lq_spr_msr_spv
    spr_msr_spv <= reduce_or((spr_msr_spv_q & ex3_thrd_id_q))
    spr_msr_gs_d <= xu_lq_spr_msr_gs
    spr_msr_pr_d <= xu_lq_spr_msr_pr
    ex4_spr_msr_pr <= reduce_or((spr_msr_pr_q & ex4_thrd_id_q))
    spr_msr_ds_d <= xu_lq_spr_msr_ds
    spr_msr_de_d <= xu_lq_spr_msr_de
    spr_dbcr0_idm_d <= xu_lq_spr_dbcr0_idm
    spr_epcr_duvd_d <= xu_lq_spr_epcr_duvd
    spr_lpidr_d <= mm_lq_lsu_lpidr
    spr_pid_d <= mm_lq_pid
    spr_acop_ct <= spr_dcc_spr_acop_ct
    spr_hacop_ct <= spr_dcc_spr_hacop_ct
    hypervisor_state <= (~(spr_msr_gs_q | spr_msr_pr_q))
    dbg_int_en_d <= ((spr_msr_de_q & spr_dbcr0_idm_q) & (~((spr_epcr_duvd_q & (~spr_msr_gs_q)) & (~spr_msr_pr_q))))
    ex1_lsu_64bit_mode_d <= xu_lq_spr_msr_cm
    ex1_lsu_64bit_mode <= reduce_or((ex1_lsu_64bit_mode_q & dec_dcc_ex1_thrd_id))
    ex2_lsu_64bit_agen_d <= ((ex1_lsu_64bit_mode | ex1_binv_val_q) | ex1_derat_snoop_val_q)
    ex3_lsu_64bit_agen_d <= ex2_lsu_64bit_agen_q
    ex4_lsu_64bit_agen_d <= ex3_lsu_64bit_agen_q
    rv1_binv_val_d <= lsq_ctl_rv0_back_inv
    ex0_binv_val_d <= rv1_binv_val_q
    ex1_binv_val_d <= ex0_binv_val_q
    ex2_binv_val_d <= ex1_binv_val_q
    ex3_binv_val_d <= ex2_binv_val_q
    ex4_binv_val_d <= ex3_binv_val_q
    ex0_derat_snoop_val_d <= derat_rv1_snoop_val
    ex1_derat_snoop_val_d <= ex0_derat_snoop_val_q
    ex2_itag_d <= dec_dcc_ex1_itag
    ex3_itag_d <= ex2_itag_q
    ex4_itag_d <= ex3_itag_q
    ex5_itag_d <= ex4_itag_q
    ex6_itag_d <= ex5_itag_q
    ex2_optype1_d <= dec_dcc_ex1_optype1
    ex3_optype1_d <= ex2_optype1_q
    ex2_optype2_d <= dec_dcc_ex1_optype2
    ex3_optype2_d <= ex2_optype2_q
    ex2_optype4_d <= dec_dcc_ex1_optype4
    ex3_optype4_d <= ex2_optype4_q
    ex2_optype8_d <= dec_dcc_ex1_optype8
    ex3_optype8_d <= ex2_optype8_q
    ex2_optype16_d <= dec_dcc_ex1_optype16
    ex3_optype16_d <= ex2_optype16_q
    ex3_dacr_type_d <= dec_dcc_ex2_is_any_load_dac
    ex4_dacr_type_d <= ex3_dacr_type_q
    ex5_dacr_type_d <= ex4_dacr_type_q
    ex3_eff_addr_d <= dir_dcc_ex2_eff_addr
    ex4_eff_addr_d <= ex3_eff_addr_q
    ex4_p_addr <= cat(derat_dcc_ex4_p_addr, ex4_eff_addr_q[11..0])
    ex2_cache_acc_d <= (dec_dcc_ex1_cache_acc & (~fgen_ex1_stg_flush_int))
    ex3_cache_acc_d <= (ex2_cache_acc_q & (~fgen_ex2_stg_flush_int))
    ex4_cache_acc_d <= (ex3_cache_acc_q & (~fgen_ex3_stg_flush_int))
    ex5_cache_acc_d <= (ex4_cache_acc_q & (~fgen_ex4_stg_flush_int))
    ex6_cache_acc_d <= (ex5_cache_acc_q & (~fgen_ex5_cp_flush))
    ex2_thrd_id_d <= dec_dcc_ex1_thrd_id
    ex3_thrd_id_d <= ex2_thrd_id_q
    ex4_thrd_id_d <= ex3_thrd_id_q
    ex5_thrd_id_d <= ex4_thrd_id_q
    ex6_thrd_id_d <= ex5_thrd_id_q
    ex2_instr_d <= dec_dcc_ex1_instr
    ex3_instr_d <= ex2_instr_q
    ex4_instr_d <= ex3_instr_q
    ex5_instr_d <= ex4_instr_q
    ex2_target_gpr_d <= dec_dcc_ex1_target_gpr
    ex3_target_gpr_d <= ex2_target_gpr_q
    ex4_target_gpr_d <= ex3_target_gpr_q
    ex4_cr_sel <= (ex4_icswxdot_instr_q | ex4_stx_instr)
    ex4_cr_fld <= cat(lit(0, width: 4), ex4_cr_fld_q)
    ex5_target_gpr_d <= mux(ex4_cr_sel, ex4_cr_fld, ex4_target_gpr_q)
    ex2_dcbt_instr_d <= dec_dcc_ex1_dcbt_instr
    ex3_dcbt_instr_d <= ex2_dcbt_instr_q
    ex4_dcbt_instr_d <= ex3_dcbt_instr_q
    ex2_pfetch_val_d <= dec_dcc_ex1_pfetch_val
    ex3_pfetch_val_d <= ex2_pfetch_val_q
    ex4_pfetch_val_d <= ex3_pfetch_val_q
    ex5_pfetch_val_d <= (ex4_pfetch_val_q & (~ex4_wNComp_excp_restart))
    ex6_pfetch_val_d <= ex5_pfetch_val_q
    _ldp_pfetch_inpipe_2 = ((dec_dcc_ex1_thrd_id & dec_dcc_ex1_pfetch_val.replicate(1)) | (ex2_thrd_id_q & ex2_pfetch_val_q.replicate(1)))
    _ldp_pfetch_inpipe_3 = ((_ldp_pfetch_inpipe_2 | (ex3_thrd_id_q & ex3_pfetch_val_q.replicate(1))) | (ex4_thrd_id_q & ex4_pfetch_val_q.replicate(1)))
    ldp_pfetch_inPipe <= (_ldp_pfetch_inpipe_3 | (ex5_thrd_id_q & ex5_pfetch_val_q.replicate(1)))
    ex2_dcbtst_instr_d <= dec_dcc_ex1_dcbtst_instr
    ex3_dcbtst_instr_d <= ex2_dcbtst_instr_q
    ex4_dcbtst_instr_d <= ex3_dcbtst_instr_q
    ex5_perf_dcbt_d <= (ex4_th_fld_c_q & (((ex4_dcbtst_instr_q | ex4_dcbt_instr_q) | ex4_dcbtstls_instr_q) | ex4_dcbtls_instr_q))
    ex1_th_b0 <= (dec_dcc_ex1_th_fld[4] & (dec_dcc_ex1_dcbt_instr | dec_dcc_ex1_dcbtst_instr))
    ex2_th_fld_c_d <= ((~ex1_th_b0) & (~reduce_or(dec_dcc_ex1_th_fld[3..0])))
    ex3_th_fld_c_d <= ex2_th_fld_c_q
    ex4_th_fld_c_d <= ex3_th_fld_c_q
    ex2_th_fld_l2_d <= ((~ex1_th_b0) & (dec_dcc_ex1_th_fld[3..0] == lit(2, width: 4)))
    ex3_th_fld_l2_d <= ex2_th_fld_l2_q
    ex4_th_fld_l2_d <= ex3_th_fld_l2_q
    ex2_dcbtls_instr_d <= dec_dcc_ex1_dcbtls_instr
    ex3_dcbtls_instr_d <= ex2_dcbtls_instr_q
    ex4_dcbtls_instr_d <= ex3_dcbtls_instr_q
    ex2_dcbtstls_instr_d <= dec_dcc_ex1_dcbtstls_instr
    ex3_dcbtstls_instr_d <= ex2_dcbtstls_instr_q
    ex4_dcbtstls_instr_d <= ex3_dcbtstls_instr_q
    ex2_dcblc_instr_d <= dec_dcc_ex1_dcblc_instr
    ex3_dcblc_instr_d <= ex2_dcblc_instr_q
    ex4_dcblc_instr_d <= ex3_dcblc_instr_q
    ex2_icblc_l2_instr_d <= dec_dcc_ex1_icblc_instr
    ex3_icblc_l2_instr_d <= ex2_icblc_l2_instr_q
    ex4_icblc_l2_instr_d <= ex3_icblc_l2_instr_q
    ex2_icbt_l2_instr_d <= dec_dcc_ex1_icbt_instr
    ex3_icbt_l2_instr_d <= ex2_icbt_l2_instr_q
    ex4_icbt_l2_instr_d <= ex3_icbt_l2_instr_q
    ex2_icbtls_l2_instr_d <= dec_dcc_ex1_icbtls_instr
    ex3_icbtls_l2_instr_d <= ex2_icbtls_l2_instr_q
    ex4_icbtls_l2_instr_d <= ex3_icbtls_l2_instr_q
    ex2_tlbsync_instr_d <= (dec_dcc_ex1_tlbsync_instr & (~fgen_ex1_stg_flush_int))
    ex3_tlbsync_instr_d <= (ex2_tlbsync_instr_q & (~fgen_ex2_stg_flush_int))
    ex4_tlbsync_instr_d <= (ex3_tlbsync_instr_q & (~fgen_ex3_stg_flush_int))
    ex2_ldawx_instr_d <= dec_dcc_ex1_ldawx_instr
    ex3_ldawx_instr_d <= ex2_ldawx_instr_q
    ex4_ldawx_instr_d <= ex3_ldawx_instr_q
    ex5_ldawx_instr_d <= ex4_ldawx_instr_q
    ex2_icswx_instr_d <= dec_dcc_ex1_icswx_instr
    ex3_icswx_instr_d <= ex2_icswx_instr_q
    ex4_icswx_instr_d <= ex3_icswx_instr_q
    ex2_icswxdot_instr_d <= dec_dcc_ex1_icswxdot_instr
    ex3_icswxdot_instr_d <= ex2_icswxdot_instr_q
    ex4_icswxdot_instr_d <= ex3_icswxdot_instr_q
    ex2_icswx_epid_d <= dec_dcc_ex1_icswx_epid
    ex3_icswx_epid_d <= ex2_icswx_epid_q
    ex4_icswx_epid_d <= ex3_icswx_epid_q
    ex5_icswx_epid_d <= ex4_icswx_epid_q
    ex2_wclr_instr_d <= dec_dcc_ex1_wclr_instr
    ex3_wclr_instr_d <= ex2_wclr_instr_q
    ex4_wclr_instr_d <= ex3_wclr_instr_q
    ex4_wclr_all_val <= (ex4_wclr_instr_q & (~ex4_l_fld_q[1]))
    ex2_wchk_instr_d <= (dec_dcc_ex1_wchk_instr & (~fgen_ex1_stg_flush_int))
    ex3_wchk_instr_d <= (ex2_wchk_instr_q & (~fgen_ex2_stg_flush_int))
    ex4_wchk_instr_d <= (ex3_wchk_instr_q & (~fgen_ex3_stg_flush_int))
    ex2_dcbst_instr_d <= dec_dcc_ex1_dcbst_instr
    ex3_dcbst_instr_d <= ex2_dcbst_instr_q
    ex4_dcbst_instr_d <= ex3_dcbst_instr_q
    ex2_dcbf_instr_d <= dec_dcc_ex1_dcbf_instr
    ex3_dcbf_instr_d <= ex2_dcbf_instr_q
    ex3_local_dcbf <= (ex3_dcbf_instr_q & (ex3_l_fld_q == lit(3, width: 2)))
    ex4_dcbf_instr_d <= ex3_dcbf_instr_q
    ex2_mtspr_trace_d <= (dec_dcc_ex1_mtspr_trace & (~fgen_ex1_stg_flush_int))
    ex3_mtspr_trace_d <= (ex2_mtspr_trace_q & (~fgen_ex2_stg_flush_int))
    ex4_mtspr_trace_d <= (ex3_mtspr_trace_q & (~fgen_ex3_stg_flush_int))
    ex2_sync_instr_d <= (dec_dcc_ex1_sync_instr & (~fgen_ex1_stg_flush_int))
    ex3_sync_instr_d <= (ex2_sync_instr_q & (~fgen_ex2_stg_flush_int))
    ex4_sync_instr_d <= (ex3_sync_instr_q & (~fgen_ex3_stg_flush_int))
    ex2_l_fld_d <= dec_dcc_ex1_l_fld
    ex3_l_fld_d <= ex2_l_fld_q
    ex3_l_fld_sel <= cat(ex3_sync_instr_q, ex3_mbar_instr_q, ex3_tlbsync_instr_q, ex3_makeitso_instr_q)
    ex3_l_fld_mbar <= cat(lit(0, width: 1), (~spr_xucr0_mbar_ack_q))
    ex3_l_fld_sync <= cat(lit(0, width: 1), (ex3_l_fld_q[0] & (~(ex3_l_fld_q[1] | spr_xucr0_mbar_ack_q))))
    ex3_l_fld_makeitso <= lit(1, width: 2)
    ex3_l_fld_tlbsync <= mux((spr_xucr0_tlbsync_q == lit(0, width: 1)), lit(1, width: 2), lit(0, width: 2))
    ex3_l_fld <= case_expr(ex3_l_fld_sel, {
      1 => ex3_l_fld_makeitso,
      2 => ex3_l_fld_tlbsync,
      4 => ex3_l_fld_mbar,
      8 => ex3_l_fld_sync
    }, default: ex3_l_fld_q, width: 2)
    ex4_l_fld_d <= ex3_l_fld
    ex5_l_fld_d <= ex4_l_fld_q
    ex2_dcbi_instr_d <= dec_dcc_ex1_dcbi_instr
    ex3_dcbi_instr_d <= ex2_dcbi_instr_q
    ex4_dcbi_instr_d <= ex3_dcbi_instr_q
    ex2_dcbz_instr_d <= dec_dcc_ex1_dcbz_instr
    ex3_dcbz_instr_d <= ex2_dcbz_instr_q
    ex4_dcbz_instr_d <= ex3_dcbz_instr_q
    ex2_icbi_instr_d <= dec_dcc_ex1_icbi_instr
    ex3_icbi_instr_d <= ex2_icbi_instr_q
    ex4_icbi_instr_d <= ex3_icbi_instr_q
    ex2_mbar_instr_d <= (dec_dcc_ex1_mbar_instr & (~fgen_ex1_stg_flush_int))
    ex3_mbar_instr_d <= (ex2_mbar_instr_q & (~fgen_ex2_stg_flush_int))
    ex4_mbar_instr_d <= (ex3_mbar_instr_q & (~fgen_ex3_stg_flush_int))
    ex2_makeitso_instr_d <= (dec_dcc_ex1_makeitso_instr & (~fgen_ex1_stg_flush_int))
    ex3_makeitso_instr_d <= (ex2_makeitso_instr_q & (~fgen_ex2_stg_flush_int))
    ex4_makeitso_instr_d <= (ex3_makeitso_instr_q & (~fgen_ex3_stg_flush_int))
    ex2_msgsnd_instr_d <= (dec_dcc_ex1_is_msgsnd & (~fgen_ex1_stg_flush_int))
    ex3_msgsnd_instr_d <= (ex2_msgsnd_instr_q & (~fgen_ex2_stg_flush_int))
    ex4_msgsnd_instr_d <= (ex3_msgsnd_instr_q & (~fgen_ex3_stg_flush_int))
    ex2_dci_instr_d <= (dec_dcc_ex1_dci_instr & (~fgen_ex1_stg_flush_int))
    ex3_dci_instr_d <= (ex2_dci_instr_q & (~fgen_ex2_stg_flush_int))
    ex4_dci_instr_d <= (ex3_dci_instr_q & (~fgen_ex3_stg_flush_int))
    ex4_dci_l2_val <= (ex4_dci_instr_q & ex4_th_fld_l2_q)
    ex4_is_cinval <= ((ex4_dci_instr_q | ex4_ici_instr_q) & (ex4_th_fld_l2_q | ex4_th_fld_c_q))
    ex4_is_cinval_drop <= ((ex4_dci_instr_q | ex4_ici_instr_q) & (~(ex4_th_fld_l2_q | ex4_th_fld_c_q)))
    ex2_ici_instr_d <= (dec_dcc_ex1_ici_instr & (~fgen_ex1_stg_flush_int))
    ex3_ici_instr_d <= (ex2_ici_instr_q & (~fgen_ex2_stg_flush_int))
    ex4_ici_instr_d <= (ex3_ici_instr_q & (~fgen_ex3_stg_flush_int))
    ex4_ici_l2_val <= (ex4_ici_instr_q & ex4_th_fld_l2_q)
    ex2_algebraic_d <= dec_dcc_ex1_algebraic
    ex3_algebraic_d <= ex2_algebraic_q
    ex2_strg_index_d <= dec_dcc_ex1_strg_index
    ex3_strg_index_d <= ex2_strg_index_q
    ex4_strg_index_d <= ex3_strg_index_q
    ex2_resv_instr_d <= dec_dcc_ex1_resv_instr
    ex3_resv_instr_d <= ex2_resv_instr_q
    ex4_resv_instr_d <= ex3_resv_instr_q
    ex2_mutex_hint_d <= dec_dcc_ex1_mutex_hint
    ex3_mutex_hint_d <= ex2_mutex_hint_q
    ex4_mutex_hint_d <= ex3_mutex_hint_q
    ex2_cr_fld_d <= dec_dcc_ex1_cr_fld
    ex3_cr_fld_d <= ex2_cr_fld_q
    ex4_cr_fld_d <= ex3_cr_fld_q
    ex5_cr_fld_d <= ex4_cr_fld_q
    ex2_load_instr_d <= dec_dcc_ex1_load_instr
    ex3_load_instr_d <= ex2_load_instr_q
    ex4_load_instr_d <= ex3_load_instr_q
    ex5_load_instr_d <= ex4_load_instr_q
    ex3_load_type <= ((((ex3_load_instr_q | ex3_dcbt_instr_q) | ex3_dcbtst_instr_q) | ex3_dcbtls_instr_q) | ex3_dcbtstls_instr_q)
    ex4_load_type_d <= ex3_load_type
    ex4_gath_load_d <= (ex3_load_instr_q & (~(ex3_resv_instr_q | ex3_ldawx_instr_q)))
    ex4_l2load_type_d <= ((ex3_load_type | ex3_icbt_l2_instr_q) | ex3_icbtls_l2_instr_q)
    ex2_store_instr_d <= dec_dcc_ex1_store_instr
    ex3_store_instr_d <= ex2_store_instr_q
    ex4_store_instr_d <= ex3_store_instr_q
    ex2_axu_op_val_d <= dec_dcc_ex1_axu_op_val
    ex3_axu_op_val_d <= ex2_axu_op_val_q
    ex4_axu_op_val_d <= ex3_axu_op_val_q
    ex5_axu_op_val_d <= ex4_axu_op_val_q
    ex2_sgpr_instr_d <= (dec_dcc_ex1_src_gpr & (~fgen_ex1_stg_flush_int))
    ex2_saxu_instr_d <= (dec_dcc_ex1_src_axu & (~fgen_ex1_stg_flush_int))
    ex2_sdp_instr_d <= (dec_dcc_ex1_src_dp & (~fgen_ex1_stg_flush_int))
    ex2_tgpr_instr_d <= (dec_dcc_ex1_targ_gpr & (~fgen_ex1_stg_flush_int))
    ex2_taxu_instr_d <= (dec_dcc_ex1_targ_axu & (~fgen_ex1_stg_flush_int))
    ex2_tdp_instr_d <= (dec_dcc_ex1_targ_dp & (~fgen_ex1_stg_flush_int))
    ex3_sgpr_instr_d <= ex2_sgpr_instr_q
    ex3_saxu_instr_d <= ex2_saxu_instr_q
    ex3_sdp_instr_d <= ex2_sdp_instr_q
    ex4_sgpr_instr_d <= ex3_sgpr_instr_q
    ex4_saxu_instr_d <= ex3_saxu_instr_q
    ex4_sdp_instr_d <= ex3_sdp_instr_q
    ex3_tgpr_instr_d <= (ex2_tgpr_instr_q & (~fgen_ex2_stg_flush_int))
    ex3_taxu_instr_d <= (ex2_taxu_instr_q & (~fgen_ex2_stg_flush_int))
    ex3_tdp_instr_d <= (ex2_tdp_instr_q & (~fgen_ex2_stg_flush_int))
    ex4_tgpr_instr_d <= (ex3_tgpr_instr_q & (~fgen_ex3_stg_flush_int))
    ex4_taxu_instr_d <= (ex3_taxu_instr_q & (~fgen_ex3_stg_flush_int))
    ex4_tdp_instr_d <= (ex3_tdp_instr_q & (~fgen_ex3_stg_flush_int))
    ex4_mfdpa_val <= (ex4_sdp_instr_q & ex4_taxu_instr_q)
    ex4_mfdpf_val <= (ex4_sdp_instr_q & ex4_tgpr_instr_q)
    ex4_ditc_val <= (ex4_tdp_instr_q | (ex4_sdp_instr_q & (ex4_taxu_instr_q | ex4_tgpr_instr_q)))
    ex2_mftgpr_val <= (ex2_saxu_instr_q & ex2_tgpr_instr_q)
    ex3_mftgpr_val <= (ex3_saxu_instr_q & ex3_tgpr_instr_q)
    ex4_mftgpr_val <= (ex4_saxu_instr_q & ex4_tgpr_instr_q)
    ex5_mftgpr_val_d <= (ex4_mftgpr_val & (~fgen_ex4_stg_flush_int))
    ex3_mffgpr_val <= (ex3_sgpr_instr_q & ex3_taxu_instr_q)
    ex4_mffgpr_val <= (ex4_sgpr_instr_q & ex4_taxu_instr_q)
    ex3_mfgpr_val <= ((ex3_tgpr_instr_q | ex3_taxu_instr_q) | ex3_tdp_instr_q)
    ex2_ldst_falign_d <= dec_dcc_ex1_axu_falign
    ex2_ldst_fexcpt_d <= dec_dcc_ex1_axu_fexcpt
    ex3_ldst_fexcpt_d <= ex2_ldst_fexcpt_q
    ex2_mword_instr_d <= dec_dcc_ex1_mword_instr
    ex3_mword_instr_d <= ex2_mword_instr_q
    ex2_sfx_val_d <= (dec_dcc_ex1_sfx_val & (~fgen_ex1_stg_flush_int))
    ex3_sfx_val_d <= (ex2_sfx_val_q & (~fgen_ex2_stg_flush_int))
    ex4_sfx_val_d <= (ex3_sfx_val_q & (~fgen_ex3_stg_flush_int))
    ex2_ucode_val_d <= (dec_dcc_ex1_ucode_val & (~fgen_ex1_stg_flush_int))
    ex3_ucode_val_d <= (ex2_ucode_val_q & (~fgen_ex2_stg_flush_int))
    ex4_ucode_val_d <= (ex3_ucode_val_q & (~fgen_ex3_stg_flush_int))
    ex2_ucode_cnt_d <= dec_dcc_ex1_ucode_cnt
    ex3_ucode_cnt_d <= ex2_ucode_cnt_q
    ex2_ucode_op_d <= dec_dcc_ex1_ucode_op
    ex3_ucode_op_d <= ex2_ucode_op_q
    ex4_ucode_op_d <= ex3_ucode_op_q
    ex2_upd_form_d <= dec_dcc_ex1_upd_form
    ex3_upd_form_d <= ex2_upd_form_q
    ex2_axu_instr_type_d <= dec_dcc_ex1_axu_instr_type
    ex3_axu_instr_type_d <= ex2_axu_instr_type_q
    stq2_store_val_d <= (lsq_ctl_stq1_store_val & lsq_ctl_stq1_val)
    stq3_store_val_d <= (stq2_store_val_q & (~lsq_ctl_stq2_blk_req))
    stq4_store_val_d <= stq3_store_val_q
    stq2_ci_d <= lsq_ctl_stq1_ci
    stq3_ci_d <= stq2_ci_q
    stq2_resv_d <= lsq_ctl_stq1_resv
    stq3_resv_d <= stq2_resv_q
    stq4_rec_stcx_d <= (stq3_resv_q & stq3_store_val_q)
    stq2_wclr_val_d <= (lsq_ctl_stq1_val & lsq_ctl_stq1_watch_clr)
    stq3_wclr_val_d <= (stq2_wclr_val_q & (~lsq_ctl_stq2_blk_req))
    stq4_wclr_val_d <= stq3_wclr_val_q
    stq2_wclr_all_set_d <= ((lsq_ctl_stq1_watch_clr & (~lsq_ctl_stq1_l_fld[1])) & lsq_ctl_stq1_l_fld[0])
    stq3_wclr_all_set_d <= stq2_wclr_all_set_q
    stq4_wclr_all_set_d <= stq3_wclr_all_set_q
    stq6_itag_d <= lsq_ctl_stq5_itag
    stq6_tgpr_d <= lsq_ctl_stq5_tgpr
    stq2_epid_val_d <= lsq_ctl_stq1_epid_val
    stq2_thrd_id_d <= lsq_ctl_stq1_thrd_id
    stq3_thrd_id_d <= stq2_thrd_id_q
    stq4_thrd_id_d <= stq3_thrd_id_q
    stq5_thrd_id_d <= stq4_thrd_id_q
    stq6_thrd_id_d <= stq5_thrd_id_q
    stq7_thrd_id_d <= stq6_thrd_id_q
    stq8_thrd_id_d <= stq7_thrd_id_q
    stq2_mftgpr_val_d <= (lsq_ctl_stq1_mftgpr_val & lsq_ctl_stq1_val)
    stq3_mftgpr_val_d <= (stq2_mftgpr_val_q & (~lsq_ctl_stq2_blk_req))
    stq4_mftgpr_val_d <= stq3_mftgpr_val_q
    stq5_mftgpr_val_d <= stq4_mftgpr_val_q
    stq6_mftgpr_val_d <= stq5_mftgpr_val_q
    stq7_mftgpr_val_d <= stq6_mftgpr_val_q
    stq8_mftgpr_val_d <= stq7_mftgpr_val_q
    stq2_mfdpf_val_d <= (lsq_ctl_stq1_mfdpf_val & lsq_ctl_stq1_val)
    stq3_mfdpf_val_d <= (stq2_mfdpf_val_q & (~lsq_ctl_stq2_blk_req))
    stq4_mfdpf_val_d <= stq3_mfdpf_val_q
    stq5_mfdpf_val_d <= stq4_mfdpf_val_q
    stq2_mfdpa_val_d <= (lsq_ctl_stq1_mfdpa_val & lsq_ctl_stq1_val)
    stq3_mfdpa_val_d <= (stq2_mfdpa_val_q & (~lsq_ctl_stq2_blk_req))
    stq4_mfdpa_val_d <= stq3_mfdpa_val_q
    stq5_mfdpa_val_d <= stq4_mfdpa_val_q
    stq6_mfdpa_val_d <= stq5_mfdpa_val_q
    ex2_epsc_egs <= reduce_or((spr_dcc_epsc_egs & ex2_thrd_id_q))
    ex2_epsc_epr <= reduce_or((spr_dcc_epsc_epr & ex2_thrd_id_q))
    ex2_msr_gs <= reduce_or((spr_msr_gs_q & ex2_thrd_id_q))
    ex2_msr_pr <= reduce_or((spr_msr_pr_q & ex2_thrd_id_q))
    ex3_icswx_gs_d <= mux(ex2_icswx_epid_q, ex2_epsc_egs, ex2_msr_gs)
    ex3_icswx_pr_d <= mux(ex2_icswx_epid_q, ex2_epsc_epr, ex2_msr_pr)
    ex4_icswx_ct_val_d <= lsq_ctl_ex3_ct_val
    ex3_acop_ct_npr <= (ex3_acop_ct | (~ex3_icswx_pr_q).replicate(32))
    ex3_cop_ct <= (ex3_hacop_ct & ex3_acop_ct_npr)
    ex4_icswx_ct <= ((ex4_icswx_ct_q[1] & (~derat_dcc_ex4_wimge[0])) | (ex4_icswx_ct_q[0] & derat_dcc_ex4_wimge[0]))
    ex4_icswx_dsi <= (((ex4_cache_acc_q & ex4_icswx_type) & ex4_icswx_ct_val_q) & (~ex4_icswx_ct))
    epsc_t_reg <= cat(
      spr_dcc_epsc_epr, spr_dcc_epsc_eas, spr_dcc_epsc_egs, spr_dcc_epsc_elpid, spr_dcc_epsc_epid
    )
    lesr_t_reg <= spr_dcc_spr_lesr[47..24]
    stq2_pid <= ((spr_pid_q & stq2_thrd_id_q.replicate(14)) | lit(0, width: 14))
    stq2_epsc <= ((epsc_t_reg & stq2_thrd_id_q.replicate(25)) | lit(0, width: 25))
    ex3_acop_ct <= ((spr_acop_ct & ex3_thrd_id_q.replicate(32)) | lit(0, width: 32))
    ex3_hacop_ct <= ((spr_hacop_ct & ex3_thrd_id_q.replicate(32)) | lit(0, width: 32))
    ex5_spr_lesr <= ((lesr_t_reg & ex5_thrd_id_q.replicate(24)) | lit(0, width: 24))
    stq3_icswx_data_d <= mux(stq2_epid_val_q, stq2_icswx_epid, stq2_icswx_nepid)
    _bec840_en_4 = cat(
      op_sel_15_15, op_sel_14_14, op_sel_13_13, op_sel_12_12, op_sel_11_11, op_sel_10_10, op_sel_9_9,
      op_sel_8_8, lit(0, width: 4)
    )
    _bec840_en_5 = cat(
      op_sel_15_15, op_sel_14_14, op_sel_13_13, op_sel_12_12, op_sel_11_11, op_sel_10_10, op_sel_9_9,
      op_sel_8_8
    )
    beC840_en <= case_expr(ex3_eff_addr_q[3..2], {
      0 => op_sel,
      1 => cat(lit(0, width: 4), _bec840_en_4),
      2 => cat(lit(0, width: 8), _bec840_en_5)
    }, default: cat(lit(0, width: 12), cat(op_sel_15_15, op_sel_14_14, op_sel_13_13, op_sel_12_12)), width: 16)
    be3210_en <= case_expr(ex3_eff_addr_q[1..0], {
      0 => beC840_en,
      1 => cat(lit(0, width: 1), beC840_en[15..1]),
      2 => cat(lit(0, width: 2), beC840_en[15..2])
    }, default: cat(lit(0, width: 3), beC840_en[15..3]), width: 16)
    ex3_byte_en <= (byte_en & (~(ex3_mfgpr_val | ex3_msgsnd_instr_q)).replicate(16))
    ex3_opsize <= mux(ex3_mftgpr_val, lit(16, width: 5), cat(ex3_optype16_q, ex3_optype8_q, ex3_optype4_q, ex3_optype2_q, ex3_optype1_q))
    ex3_opsize_enc <= case_expr(ex3_opsize, {
      16 => lit(6, width: 3),
      8 => lit(5, width: 3),
      4 => lit(4, width: 3),
      2 => lit(2, width: 3),
      1 => lit(1, width: 3)
    }, default: lit(0, width: 3), width: 3)
    ex4_opsize_enc_d <= ex3_opsize_enc
    ex5_opsize_enc_d <= ex4_opsize_enc_q
    ex5_opsize <= case_expr(ex5_opsize_enc_q, {
      5 => lit(8, width: 4),
      4 => lit(4, width: 4),
      2 => lit(2, width: 4),
      1 => lit(1, width: 4)
    }, default: lit(0, width: 4), width: 4)
    _ex5_byte_mask_6 = ((lit(1, width: 8) & ex5_opsize[0].replicate(8)) | (lit(3, width: 8) & ex5_opsize[1].replicate(8)))
    ex5_byte_mask <= ((_ex5_byte_mask_6 | (lit(15, width: 8) & ex5_opsize[2].replicate(8))) | (lit(255, width: 8) & ex5_opsize[3].replicate(8)))
    ex3_rot_size <= (ex3_eff_addr_q[4..0] + ex3_opsize).resize(5)
    ex3_rot_sel_non_le <= (lit(16, width: 5) - ex3_rot_size)
    ex3_alg_bit_le_sel <= (ex3_rot_size - lit(1, width: 5))
    _ex5_spec_itag_vld_d_7 = (((((ex4_cache_acc_q | ex4_mffgpr_val) | ex4_mftgpr_val) | ex4_wchk_instr_q) | ex4_ditc_val) & (~fgen_ex4_stg_flush_int))
    ex5_spec_itag_vld_d <= ((_ex5_spec_itag_vld_d_7 | ((ex4_wNComp_excp | ex4_ucode_val_q) & (~fgen_ex4_cp_flush_int))) | stq6_mftgpr_val_q)
    ex4_spec_itag <= mux(stq6_mftgpr_val_q, stq6_itag_q, ex4_itag_q)
    ex4_spec_thrd_id <= mux(stq6_mftgpr_val_q, stq6_thrd_id_q, ex4_thrd_id_q)
    ex5_spec_itag_d <= ex4_spec_itag
    ex5_spec_tid_d <= ex4_spec_thrd_id
    ex4_spec_load_miss <= ((((dir_dcc_ex4_miss | derat_dcc_ex4_wimge[3]) | spr_xucr0_dcdis_q) & ex4_load_instr_q) & (~ex4_blk_touch))
    ex5_spec_load_miss_d <= ((((ex4_spec_load_miss | ex4_resv_instr_q) | ex4_icswxdot_instr_q) & ex4_cache_acc_q) & (~(fgen_ex4_stg_flush_int | stq6_mftgpr_val_q)))
    ex3_lswx_restart <= (((ex3_ucode_val_q & ex3_load_instr_q) & ex3_strg_index_q) & (~lsq_ctl_ex3_strg_val))
    ex4_lswx_restart_d <= ex3_lswx_restart
    ex3_icswx_restart <= ((ex3_cache_acc_q & ex3_icswx_type) & (~lsq_ctl_ex3_ct_val))
    ex4_icswx_restart_d <= ex3_icswx_restart
    ex4_2younger_restart <= (ex4_wNComp_excp_restart & ((ex4_cache_acc_q | ex4_ucode_val_q) | ex4_wchk_instr_q))
    _ex4_restart_val_8 = (((dir_dcc_ex4_set_rel_coll | dir_dcc_ex4_byp_restart) | derat_dcc_ex4_restart) | ex4_lswx_restart_q)
    ex4_restart_val <= (((_ex4_restart_val_8 | ex4_icswx_restart_q) | ex4_2younger_restart) | ex4_ucode_restart)
    ex5_restart_val_d <= ex4_restart_val
    ex5_ldq_restart_val <= lsq_ctl_ex5_ldq_restart
    ex5_derat_restart_d <= derat_dcc_ex4_restart
    ex6_derat_restart_d <= ex5_derat_restart_q
    ex5_dir_restart_d <= (dir_dcc_ex4_set_rel_coll | dir_dcc_ex4_byp_restart)
    ex6_dir_restart_d <= ex5_dir_restart_q
    ex5_dec_restart_d <= ((ex4_lswx_restart_q | ex4_icswx_restart_q) | ex4_ucode_restart)
    ex6_dec_restart_d <= ex5_dec_restart_q
    ex4_derat_itagHit_d <= derat_dcc_ex3_itagHit
    ex5_stq_restart_miss <= (lsq_ctl_ex5_stq_restart_miss & ex5_load_miss_q)
    ex5_stq_restart_val <= (lsq_ctl_ex5_stq_restart | ex5_stq_restart_miss)
    ex6_stq_restart_val_d <= ex5_stq_restart_val
    _ex5_restart_val_9 = ((((ex5_ldq_restart_val | ex5_stq_restart_val) | ex5_lq_wNComp_val_q) | ex5_restart_val_q) & ex5_spec_itag_vld_q)
    ex5_restart_val <= (_ex5_restart_val_9 & (~(stq7_mftgpr_val_q | ex5_flush_req)))
    ex6_restart_val_d <= ex5_restart_val
    ex5_lq_req_abort <= ((((ex5_spec_load_miss_q & (~lsq_ctl_ex5_fwd_val)) | ex5_restart_val) | ex5_mftgpr_val_q) & ex5_spec_itag_vld_q)
    ex4_excp_rpt_val <= (((ex4_cache_acc_q | ex4_sfx_val_q) | ex4_sfx_excpt_det) & ex4_excp_det)
    _ex4_ucode_rpt_10 = (((~ex4_strg_index_q) & (~ex4_wNComp_excp)) & (~(derat_dcc_ex4_restart | ex4_2younger_restart)))
    ex4_ucode_rpt <= (_ex4_ucode_rpt_10 | (ex4_excp_det & (~ex4_lswx_restart_q)))
    ex4_ucode_rpt_val <= (ex4_ucode_val_q & ex4_ucode_rpt)
    ex4_mffgpr_rpt_val <= ex4_mffgpr_val
    ex5_execute_vld_d <= (((ex4_ucode_rpt_val | ex4_mffgpr_rpt_val) | ex4_excp_rpt_val) & (~fgen_ex4_cp_flush_int))
    ex5_flush2ucode_type_d <= ex4_le_mode_q
    ex5_recirc_val_d <= ((ex4_wNComp_req & (~(ex4_wNComp_rcvd_q | fgen_ex4_stg_flush_int))) | (ex4_wNComp_excp & (~(ex4_wNComp_rcvd_q | fgen_ex4_cp_flush_int))))
    ex5_lq_comp_rpt_val <= ((((ex5_execute_vld_q | ex5_wchkall_cplt) | ex5_flush_req) | ex5_recirc_val_q) & (~fgen_ex5_cp_flush))
    ex6_lq_comp_rpt_d <= (((ex5_execute_vld_q | ex5_wchkall_cplt) | ex5_flush_req) & (~fgen_ex5_cp_flush))
    ex5_execute_vld <= ((((ex5_execute_vld_q | ex5_wchkall_cplt) | ex5_flush_req) & (~fgen_ex5_cp_flush)) | (lsq_ctl_stq_cpl_ready & (~ex5_lq_comp_rpt_val)))
    ex5_recirc_val <= (ex5_recirc_val_q & (~(fgen_ex5_cp_flush | ex5_flush_req)))
    lq0_rpt_thrd_id <= ((ex5_thrd_id_q & ex5_lq_comp_rpt_val.replicate(1)) | (lsq_ctl_stq_cpl_ready_tid & (~ex5_lq_comp_rpt_val).replicate(1)))
    lq0_iu_execute_vld_d <= (lq0_rpt_thrd_id & ex5_execute_vld.replicate(1))
    lq0_iu_itag_d <= ((ex5_itag_q & ex5_lq_comp_rpt_val.replicate(7)) | (lsq_ctl_stq_cpl_ready_itag & (~ex5_lq_comp_rpt_val).replicate(7)))
    lq0_iu_recirc_val_d <= (ex5_thrd_id_q & ex5_recirc_val.replicate(1))
    lq0_iu_flush2ucode_d <= (ex5_flush2ucode & ex5_lq_comp_rpt_val)
    lq0_iu_flush2ucode_type_d <= ex5_flush2ucode_type_q
    lq0_iu_dear_val_d <= (ex5_dear_val & ex5_lq_comp_rpt_val.replicate(1))
    lq0_iu_eff_addr_d <= ex5_eff_addr_q
    lq0_iu_n_flush_d <= ((ex5_n_flush & ex5_lq_comp_rpt_val) | (lsq_ctl_stq_n_flush & (~ex5_lq_comp_rpt_val)))
    lq0_iu_np1_flush_d <= ((ex5_np1_flush & ex5_lq_comp_rpt_val) | (lsq_ctl_stq_np1_flush & (~ex5_lq_comp_rpt_val)))
    lq0_iu_exception_val_d <= ((ex5_exception_val & ex5_lq_comp_rpt_val) | (lsq_ctl_stq_exception_val & (~ex5_lq_comp_rpt_val)))
    lq0_iu_exception_d <= ((ex5_exception & ex5_lq_comp_rpt_val.replicate(6)) | (lsq_ctl_stq_exception & (~ex5_lq_comp_rpt_val).replicate(6)))
    lq0_iu_dacr_type_d <= (ex5_dacr_type_q & ex5_lq_comp_rpt_val)
    lq0_iu_dacrw_d <= ((ex5_dacrw_cmpr & ex5_lq_comp_rpt_val.replicate(4)) | (lsq_ctl_stq_dacrw & (~ex5_lq_comp_rpt_val).replicate(4)))
    lq0_iu_instr_d <= ex5_instr_q
    ex4_dbg_int_en <= reduce_or((dbg_int_en_q & ex4_thrd_id_q))
    ex4_dacrw1_cmpr <= (spr_dcc_ex4_dacrw1_cmpr & (~ex4_blk_touch_instr))
    ex4_dacrw2_cmpr <= (spr_dcc_ex4_dacrw2_cmpr & (~ex4_blk_touch_instr))
    ex4_dacrw3_cmpr <= (spr_dcc_ex4_dacrw3_cmpr & (~ex4_blk_touch_instr))
    ex4_dacrw4_cmpr <= (spr_dcc_ex4_dacrw4_cmpr & (~ex4_blk_touch_instr))
    ex5_dacrw_cmpr_d <= cat(ex4_dacrw1_cmpr, ex4_dacrw2_cmpr, ex4_dacrw3_cmpr, ex4_dacrw4_cmpr)
    ex5_dacrw_rpt_val <= (~(ex5_flush_req | ex5_flush2ucode))
    ex5_dacrw_cmpr <= (ex5_dacrw_cmpr_q & ex5_dacrw_rpt_val.replicate(4))
    ex6_dacrw_cmpr_d <= ex5_dacrw_cmpr
    ex5_dvc_en_d <= cat(spr_dcc_ex4_dvc1_en, spr_dcc_ex4_dvc2_en)
    ex6_dvc_en_d <= (ex5_dvc_en_q & ex5_load_hit_q.replicate(2))
    _ex4_dac_int_det_11 = ((((ex4_dacrw1_cmpr | ex4_dacrw2_cmpr) | ex4_dacrw3_cmpr) | ex4_dacrw4_cmpr) & (~(spr_dcc_ex4_dvc1_en | spr_dcc_ex4_dvc2_en)))
    ex4_dac_int_det <= (_ex4_dac_int_det_11 & ex4_dbg_int_en)
    _ex2_undef_touch_12 = ((((ex2_dcbt_instr_q | ex2_dcblc_instr_q) | ex2_dcbtls_instr_q) | ex2_dcbtstls_instr_q) | ex2_dcbtst_instr_q)
    ex2_undef_touch <= ((((_ex2_undef_touch_12 | ex2_icbt_l2_instr_q) | ex2_icblc_l2_instr_q) | ex2_icbtls_l2_instr_q) & (~(ex2_th_fld_c_q | ex2_th_fld_l2_q)))
    ex3_undef_touch_d <= ex2_undef_touch
    ex4_undef_touch_d <= ex3_undef_touch_q
    ex2_lockset_instr <= ((ex2_dcbtls_instr_q | ex2_dcbtstls_instr_q) | ex2_icbtls_l2_instr_q)
    ex3_undef_lockset_d <= (ex2_lockset_instr & (~(ex2_th_fld_c_q | ex2_th_fld_l2_q)))
    ex4_undef_lockset_d <= ex3_undef_lockset_q
    ex4_cinh_lockset <= (((ex4_dcbtls_instr_q | ex4_dcbtstls_instr_q) | ex4_icbtls_l2_instr_q) & derat_dcc_ex4_wimge[3])
    ex4_l1dc_dis_lockset <= (((ex4_dcbtls_instr_q | ex4_dcbtstls_instr_q) & ex4_th_fld_c_q) & spr_xucr0_dcdis_q)
    ex4_l1dc_dis_lockclr <= ((ex4_dcblc_instr_q & ex4_th_fld_c_q) & spr_xucr0_dcdis_q)
    ex4_noop_lockset <= (((ex4_dcbtls_instr_q | ex4_dcbtstls_instr_q) | ex4_icbtls_l2_instr_q) & derat_dcc_ex4_noop_touch)
    _ex5_unable_2lock_d_13 = ((((ex4_undef_lockset_q | ex4_cinh_lockset) | ex4_l1dc_dis_lockset) | ex4_noop_lockset) & ex4_wNComp_rcvd_q)
    ex5_unable_2lock_d <= ((_ex5_unable_2lock_d_13 & ex4_cache_acc_q) & (~fgen_ex4_stg_flush_int))
    ex6_stq5_unable_2lock_d <= ((ex5_unable_2lock_q & (~fgen_ex5_stg_flush_int)) | lsq_ctl_stq4_xucr0_cul)
    data_touch_op <= (((ex3_dcbt_instr_q | ex3_dcbtst_instr_q) | ex3_dcbtls_instr_q) | ex3_dcbtstls_instr_q)
    inst_touch_op <= (ex3_icbt_l2_instr_q | ex3_icbtls_l2_instr_q)
    all_touch_op <= (data_touch_op | inst_touch_op)
    ex3_l1_lock_set <= ((ex3_dcbtstls_instr_q | ex3_dcbtls_instr_q) & ex3_th_fld_c_q)
    ex4_l1_lock_set_d <= ex3_l1_lock_set
    ex5_l1_lock_set_d <= ex4_l1_lock_set_q
    ex4_c_dcbtls <= (ex4_dcbtls_instr_q & ex4_th_fld_c_q)
    ex4_c_dcbtstls <= (ex4_dcbtstls_instr_q & ex4_th_fld_c_q)
    ex4_c_icbtls <= (ex4_icbtls_l2_instr_q & ex4_th_fld_c_q)
    ex4_l2_dcbtls <= (ex4_dcbtls_instr_q & ex4_th_fld_l2_q)
    ex4_l2_dcbtstls <= (ex4_dcbtstls_instr_q & ex4_th_fld_l2_q)
    ex4_l2_icbtls <= (ex4_icbtls_l2_instr_q & ex4_th_fld_l2_q)
    ex4_l2_icblc <= (ex4_icblc_l2_instr_q & ex4_th_fld_l2_q)
    ex4_l2_dcblc <= (ex4_dcblc_instr_q & ex4_th_fld_l2_q)
    is_lock_clr <= ((ex3_dcblc_instr_q & ex3_th_fld_c_q) | is_inval_op)
    ex4_lock_clr_d <= is_lock_clr
    ex5_lock_clr_d <= ex4_lock_clr_q
    ex4_c_inh_drop_op_d <= (((all_touch_op | ex3_icblc_l2_instr_q) | ex3_dcblc_instr_q) & ((ex3_cache_acc_q & (~fgen_ex3_stg_flush_int)) | ex3_pfetch_val_q))
    ex4_blkable_touch_d <= (((ex3_dcbt_instr_q | ex3_dcbtst_instr_q) | ex3_icbt_l2_instr_q) | ex3_undef_touch_q)
    ex4_excp_touch <= (ex4_blkable_touch_q & derat_dcc_ex4_noop_touch)
    ex4_cinh_touch <= (ex4_cache_inhibited & ex4_c_inh_drop_op_q)
    ex4_blk_touch <= (((ex4_excp_touch | ex4_cinh_touch) | ex4_undef_touch_q) | (ex4_pfetch_val_q & (derat_dcc_ex4_wimge[1] | lsq_ctl_sync_in_stq)))
    ex4_blk_touch_instr <= ex4_undef_touch_q
    ex5_blk_touch_d <= ex4_blk_touch
    ex6_blk_touch_d <= ex5_blk_touch_q
    is_mem_bar_op <= (((ex3_sync_instr_q | ex3_mbar_instr_q) | ex3_tlbsync_instr_q) | ex3_makeitso_instr_q)
    ex4_is_sync_d <= (is_mem_bar_op & (~fgen_ex3_stg_flush_int))
    ex3_icswx_type <= ((ex3_icswx_instr_q | ex3_icswxdot_instr_q) | ex3_icswx_epid_q)
    ex4_icswx_type <= ((ex4_icswx_instr_q | ex4_icswxdot_instr_q) | ex4_icswx_epid_q)
    is_inval_op <= ((((ex3_dcbf_instr_q | ex3_dcbi_instr_q) | ex3_resv_instr_q) | ex3_dcbz_instr_q) | ex3_icswx_type)
    ex4_is_inval_op_d <= is_inval_op
    stq3_store_hit <= ((dir_dcc_stq3_hit & stq3_store_val_q) & (~(stq3_ci_q | stq3_resv_q)))
    stq4_store_hit_d <= stq3_store_hit
    stq5_store_hit_d <= stq4_store_hit_q
    stq6_store_hit_d <= stq5_store_hit_q
    ex4_load_hit <= (((dir_dcc_ex4_hit & ex4_load_type_q) & ex4_cache_enabled) & (~((fgen_ex4_stg_flush_int | spr_xucr0_dcdis_q) | ex4_nogpr_upd)))
    ex5_load_hit_d <= (((dir_dcc_ex4_hit & ex4_load_type_q) & ex4_cache_enabled) & (~(((spr_xucr0_dcdis_q | ex4_resv_instr_q) | ex4_l2_dcbtls) | ex4_l2_dcbtstls)))
    ex6_load_hit_d <= ex5_load_hit_q
    stq4_dcarr_wren_d <= (dir_dcc_rel3_dcarr_upd | stq3_store_hit)
    stq3_store_miss <= (((~dir_dcc_stq3_hit) & (stq3_store_val_q | stq3_resv_q)) & (~stq3_ci_q))
    stq4_store_miss_d <= stq3_store_miss
    ex4_load_miss <= (((dir_dcc_ex4_miss | spr_xucr0_dcdis_q) & ex4_load_type_q) & ex4_cache_enabled)
    ex5_load_miss_d <= ex4_load_miss
    _ex5_drop_rel_d_14 = (ex4_th_fld_l2_q & (((ex4_dcbt_instr_q | ex4_dcbtst_instr_q) | ex4_dcbtls_instr_q) | ex4_dcbtstls_instr_q))
    ex5_drop_rel_d <= (((dir_dcc_ex4_hit & (ex4_dcbtls_instr_q | ex4_dcbtstls_instr_q)) | _ex5_drop_rel_d_14) | (ex4_icbt_l2_instr_q | ex4_icbtls_l2_instr_q))
    ex3_le_mode <= derat_dcc_ex3_wimge_e
    ex4_le_mode_d <= ex3_le_mode
    ex5_wimge_i_bits_d <= derat_dcc_ex4_wimge[3]
    ex5_usr_bits_d <= derat_dcc_ex4_usr_bits
    ex5_classid_d <= derat_dcc_ex4_wlc
    ex4_cache_enabled <= ((ex4_cache_acc_q | ex4_pfetch_val_q) & (~derat_dcc_ex4_wimge[3]))
    ex4_cache_inhibited <= ((ex4_cache_acc_q | ex4_pfetch_val_q) & derat_dcc_ex4_wimge[3])
    ex4_mem_attr <= cat(derat_dcc_ex4_usr_bits, derat_dcc_ex4_wimge)
    ex5_derat_setHold_d <= derat_dcc_ex4_setHold
    ddir_acc_instr <= ((ex3_load_instr_q | ex3_ldawx_instr_q) | data_touch_op)
    ex3_lru_upd <= ((ex3_load_instr_q & (~ex3_resv_instr_q)) | (ex3_ldawx_instr_q & ex3_wNComp_rcvd))
    ex4_nogpr_upd <= ((((ex4_dcbt_instr_q | ex4_dcbtst_instr_q) | ex4_resv_instr_q) | ex4_dcbtls_instr_q) | ex4_dcbtstls_instr_q)
    ex3_watch_clr_entry <= (ex3_wclr_instr_q & ex3_l_fld_q[1])
    ex3_watch_clr_all <= (ex3_wclr_instr_q & (~ex3_l_fld_q[1]))
    ex4_moveOp_val_d <= (ex3_mffgpr_val | (ex3_upd_form_q & ex3_cache_acc_q))
    stq6_moveOp_val_d <= ((stq5_mftgpr_val_q | stq5_mfdpf_val_q) | stq5_mfdpa_val_q)
    ex4_local_dcbf_d <= (((ex3_local_dcbf | ex3_watch_clr_entry) & ex3_cache_acc_q) & (~fgen_ex3_stg_flush_int))
    ex4_stx_instr <= (ex4_store_instr_q & ex4_resv_instr_q)
    ex4_larx_instr <= (ex4_load_instr_q & ex4_resv_instr_q)
    ex4_load_val <= (ex4_load_instr_q & (~ex4_resv_instr_q))
    ex4_store_val <= (ex4_store_instr_q & (~ex4_resv_instr_q))
    ex3_illeg_lswx <= ((((ex3_ucode_val_q & ex3_load_instr_q) & ex3_strg_index_q) & lsq_ctl_ex3_strg_val) & lsq_ctl_ex3_illeg_lswx)
    ex3_strg_index_noop <= (((ex3_ucode_val_q & ex3_strg_index_q) & lsq_ctl_ex3_strg_val) & lsq_ctl_ex3_strg_noop)
    ex4_strg_gate_d <= (ex3_lswx_restart | ex3_strg_index_noop)
    ex4_othreq_val <= (((ex4_mffgpr_val | (ex4_wchk_instr_q & ex4_wNComp_rcvd_q)) | ex4_ucode_val_q) | ex4_ditc_val)
    ex5_wchkall_cplt_d <= ((ex4_wchk_instr_q & ex4_wNComp_rcvd_q) & (~ex4_restart_val))
    ex5_wchkall_cplt <= (ex5_wchkall_cplt_q & (~lsq_ctl_ex5_stq_restart))
    ldq_idle_d <= (((~ldp_pfetch_inPipe) & (~dir_arr_rd_tid_busy)) & derat_dcc_emq_idle)
    ex6_misalign_flush_d <= ((ex5_cache_acc_q & ex5_misalign_flush) & (~fgen_ex5_cp_flush))
    _ex2_stq_val_cacc_15 = ((((ex2_store_instr_q | ex2_dcbf_instr_q) | ex2_dcbi_instr_q) | ex2_dcbz_instr_q) | ex2_wclr_instr_q)
    _ex2_stq_val_cacc_16 = ((((_ex2_stq_val_cacc_15 | ex2_dcbst_instr_q) | ex2_icbi_instr_q) | ex2_icswx_instr_q) | ex2_icswxdot_instr_q)
    ex2_stq_val_cacc <= ((((_ex2_stq_val_cacc_16 | ex2_icswx_epid_q) | ex2_dcblc_instr_q) | ex2_icblc_l2_instr_q) & ex2_cache_acc_q)
    _ex2_stq_nval_cacc_17 = ((((ex2_msgsnd_instr_q | ex2_mtspr_trace_q) | ex2_dci_instr_q) | ex2_ici_instr_q) | ex2_sync_instr_q)
    ex2_stq_nval_cacc <= ((((_ex2_stq_nval_cacc_17 | ex2_mbar_instr_q) | ex2_tlbsync_instr_q) | ex2_mftgpr_val) | ex2_makeitso_instr_q)
    ex2_stq_val_req <= ((ex2_stq_val_cacc | ex2_stq_nval_cacc) | (ex2_strg_index_q & ex2_ucode_val_q))
    ex3_stq_val_req_d <= (ex2_stq_val_req & (~fgen_ex2_stg_flush_int))
    ex4_stq_val_req_d <= (ex3_stq_val_req_q & (~fgen_ex3_stg_flush_int))
    ex3_wNComp_tid <= ((ex3_thrd_id_q & iu_lq_recirc_val_q) & (ex3_itag_q == iu_lq_cp_next_itag_q))
    ex3_wNComp_rcvd <= reduce_or(ex3_wNComp_tid)
    ex4_wNComp_rcvd_d <= ex3_wNComp_rcvd
    _ex3_wncomp_18 = ((((ex3_resv_instr_q | ex3_icbi_instr_q) | ex3_ldawx_instr_q) | ex3_icswx_instr_q) | ex3_icswxdot_instr_q)
    _ex3_wncomp_19 = ((((_ex3_wncomp_18 | ex3_icswx_epid_q) | ex3_dcbtls_instr_q) | ex3_dcbtstls_instr_q) | ex3_icbtls_l2_instr_q)
    ex3_wNComp <= (_ex3_wncomp_19 | ex3_watch_clr_all)
    ex4_wNComp_d <= ex3_wNComp
    ex5_wNComp_d <= (ex4_wNComp_q & (~ex4_wNComp_rcvd_q))
    ex4_guarded_load <= (derat_dcc_ex4_wimge[1] & ex4_l2load_type_q)
    ex5_blk_pf_load_d <= ((derat_dcc_ex4_wimge[3] | derat_dcc_ex4_wimge[1]) & ex4_l2load_type_q)
    ex4_wNcomp_oth <= (((((ex4_wchk_instr_q | ex4_is_sync_q) | ex4_mftgpr_val) | ex4_mfdpa_val) | ex4_mfdpf_val) | ex4_is_cinval)
    ex4_wNComp_req <= (((ex4_wNComp_q | ex4_guarded_load) & ex4_cache_acc_q) | ex4_wNcomp_oth)
    _ex4_lq_wncomp_req_20 = ((((ex4_larx_instr | ex4_ldawx_instr_q) | ex4_guarded_load) | ex4_wchk_instr_q) | ex4_dcbtls_instr_q)
    ex4_lq_wNComp_req <= ((_ex4_lq_wncomp_req_20 | ex4_dcbtstls_instr_q) | ex4_icbtls_l2_instr_q)
    ex5_lq_wNComp_val_d <= (((ex4_wNComp_req & ex4_lq_wNComp_req) & (~(ex4_wNComp_rcvd_q | fgen_ex4_stg_flush_int))) | (ex4_wNComp_excp & (~(ex4_wNComp_rcvd_q | fgen_ex4_cp_flush_int))))
    ex6_lq_wNComp_val_d <= ex5_lq_wNComp_val_q
    ex5_wNComp_ord_d <= ((ex4_wNComp_req & ex4_lq_wNComp_req) & (~(ex4_wNComp_rcvd_q | fgen_ex4_stg_flush_int)))
    ex5_wNComp_cr_upd_d <= (((ex4_ldawx_instr_q & ex4_cache_acc_q) | ex4_wchk_instr_q) & ex4_wNComp_rcvd_q)
    _ex4_cline_chk_21 = ((((spr_dcc_spr_lsucr0_clchk | ex4_dcbt_instr_q) | ex4_larx_instr) | ex4_dcbtls_instr_q) | ex4_dcbtst_instr_q)
    _ex4_cline_chk_22 = ((((_ex4_cline_chk_21 | ex4_dcbtstls_instr_q) | ex4_icbt_l2_instr_q) | ex4_icbtls_l2_instr_q) | ex4_stx_instr)
    _ex4_cline_chk_23 = ((((_ex4_cline_chk_22 | ex4_icbi_instr_q) | ex4_dcbf_instr_q) | ex4_dcbi_instr_q) | ex4_dcbz_instr_q)
    _ex4_cline_chk_24 = ((((_ex4_cline_chk_23 | ex4_dcbst_instr_q) | ex4_icblc_l2_instr_q) | ex4_dcblc_instr_q) | derat_dcc_ex4_wimge[3])
    _ex4_cline_chk_25 = ((((_ex4_cline_chk_24 | ex4_wclr_instr_q) | ex4_ldawx_instr_q) | ex4_icswx_instr_q) | ex4_icswxdot_instr_q)
    ex4_cline_chk <= ((_ex4_cline_chk_25 | ex4_icswx_epid_q) & (~(((ex4_tgpr_instr_q | ex4_taxu_instr_q) | ex4_tdp_instr_q) | ex4_msgsnd_instr_q)))
    _ex4_send_l2_26 = (((ex4_store_val | ex4_stx_instr) | (ex4_dcbf_instr_q & (~ex4_local_dcbf_q))) | ex4_dcbi_instr_q)
    _ex4_send_l2_27 = ((((_ex4_send_l2_26 | ex4_dcbz_instr_q) | ex4_dcbst_instr_q) | ex4_sync_instr_q) | ex4_mbar_instr_q)
    _ex4_send_l2_28 = (((((_ex4_send_l2_27 | ex4_tlbsync_instr_q) | ex4_l2_icblc) | ex4_l2_dcblc) | ex4_dci_l2_val) | ex4_ici_l2_val)
    _ex4_send_l2_29 = ((((_ex4_send_l2_28 | ex4_msgsnd_instr_q) | ex4_icbi_instr_q) | ex4_icswx_instr_q) | ex4_icswxdot_instr_q)
    ex4_send_l2 <= (((_ex4_send_l2_29 | ex4_icswx_epid_q) | ex4_mtspr_trace_en) | ex4_makeitso_instr_q)
    ex4_dReq_val <= ((((ex4_blk_touch | ex4_ucode_val_q) | ex4_mtspr_trace_dis) | ex4_is_cinval_drop) | ex4_l1dc_dis_lockclr)
    _ex4_has_data_30 = ((((ex4_store_val | ex4_stx_instr) | ex4_icswx_instr_q) | ex4_icswxdot_instr_q) | ex4_icswx_epid_q)
    ex4_has_data <= ((_ex4_has_data_30 | ex4_mftgpr_val) | ex4_strg_index_q)
    _ex5_ttype_d_31 = ((ex4_load_val.replicate(6) & lit(8, width: 6)) | (ex4_larx_instr.replicate(6) & cat(lit(2, width: 4), ex4_mutex_hint_q, lit(1, width: 1))))
    _ex5_ttype_d_32 = (_ex5_ttype_d_31 | (((ex4_dcbt_instr_q & ex4_th_fld_c_q) | ex4_c_dcbtls).replicate(6) & lit(15, width: 6)))
    _ex5_ttype_d_33 = ((_ex5_ttype_d_32 | ((ex4_dcbt_instr_q & ex4_th_fld_l2_q).replicate(6) & lit(7, width: 6))) | (ex4_l2_dcbtls.replicate(6) & lit(23, width: 6)))
    _ex5_ttype_d_34 = (_ex5_ttype_d_33 | (((ex4_dcbtst_instr_q & ex4_th_fld_c_q) | ex4_c_dcbtstls).replicate(6) & lit(13, width: 6)))
    _ex5_ttype_d_35 = ((_ex5_ttype_d_34 | ((ex4_dcbtst_instr_q & ex4_th_fld_l2_q).replicate(6) & lit(5, width: 6))) | (ex4_l2_dcbtstls.replicate(6) & lit(21, width: 6)))
    _ex5_ttype_d_36 = ((_ex5_ttype_d_35 | ((ex4_icbt_l2_instr_q | ex4_c_icbtls).replicate(6) & lit(4, width: 6))) | (ex4_l2_icbtls.replicate(6) & lit(20, width: 6)))
    _ex5_ttype_d_37 = ((_ex5_ttype_d_36 | (ex4_store_val.replicate(6) & lit(32, width: 6))) | (ex4_stx_instr.replicate(6) & lit(41, width: 6)))
    _ex5_ttype_d_38 = ((_ex5_ttype_d_37 | (ex4_icbi_instr_q.replicate(6) & lit(62, width: 6))) | ((ex4_dcbf_instr_q & (ex4_l_fld_q == lit(1, width: 2))).replicate(6) & lit(54, width: 6)))
    _ex5_ttype_d_39 = (_ex5_ttype_d_38 | ((ex4_dcbf_instr_q & (~(ex4_l_fld_q == lit(1, width: 2)))).replicate(6) & lit(55, width: 6)))
    _ex5_ttype_d_40 = ((_ex5_ttype_d_39 | (ex4_dcbi_instr_q.replicate(6) & lit(63, width: 6))) | (ex4_dcbz_instr_q.replicate(6) & lit(33, width: 6)))
    _ex5_ttype_d_41 = ((_ex5_ttype_d_40 | (ex4_dcbst_instr_q.replicate(6) & lit(53, width: 6))) | ((ex4_sync_instr_q & (ex4_l_fld_q != lit(1, width: 2))).replicate(6) & lit(43, width: 6)))
    _ex5_ttype_d_42 = (_ex5_ttype_d_41 | ((ex4_mbar_instr_q & spr_xucr0_mbar_ack_q).replicate(6) & lit(43, width: 6)))
    _ex5_ttype_d_43 = (_ex5_ttype_d_42 | ((ex4_mbar_instr_q & (~spr_xucr0_mbar_ack_q)).replicate(6) & lit(50, width: 6)))
    _ex5_ttype_d_44 = (_ex5_ttype_d_43 | ((ex4_sync_instr_q & (ex4_l_fld_q == lit(1, width: 2))).replicate(6) & lit(42, width: 6)))
    _ex5_ttype_d_45 = ((_ex5_ttype_d_44 | (ex4_makeitso_instr_q.replicate(6) & lit(35, width: 6))) | (ex4_tlbsync_instr_q.replicate(6) & lit(58, width: 6)))
    _ex5_ttype_d_46 = ((_ex5_ttype_d_45 | (ex4_icblc_l2_instr_q.replicate(6) & lit(36, width: 6))) | (ex4_dcblc_instr_q.replicate(6) & lit(37, width: 6)))
    _ex5_ttype_d_47 = ((_ex5_ttype_d_46 | (ex4_dci_instr_q.replicate(6) & lit(47, width: 6))) | (ex4_ici_instr_q.replicate(6) & lit(46, width: 6)))
    _ex5_ttype_d_48 = ((_ex5_ttype_d_47 | (ex4_msgsnd_instr_q.replicate(6) & lit(45, width: 6))) | (ex4_icswx_instr_q.replicate(6) & lit(38, width: 6)))
    _ex5_ttype_d_49 = ((_ex5_ttype_d_48 | (ex4_icswxdot_instr_q.replicate(6) & lit(39, width: 6))) | (ex4_mtspr_trace_q.replicate(6) & lit(44, width: 6)))
    _ex5_ttype_d_50 = ((_ex5_ttype_d_49 | (ex4_mfdpf_val.replicate(6) & lit(24, width: 6))) | (ex4_mfdpa_val.replicate(6) & lit(16, width: 6)))
    ex5_ttype_d <= ((_ex5_ttype_d_50 | (ex4_tdp_instr_q.replicate(6) & lit(48, width: 6))) | (ex4_mftgpr_val.replicate(6) & lit(56, width: 6)))
    dir_arr_rd_cntrl <= cat(spr_dcc_spr_xudbg0_exec, dir_arr_rd_rv1_done)
    dir_arr_rd_val_d <= case_expr(dir_arr_rd_cntrl, {
      2 => spr_dcc_spr_xudbg0_exec,
      1 => lit(0, width: 1)
    }, default: dir_arr_rd_val_q, width: 1)
    dir_arr_rd_tid_d <= mux(spr_dcc_spr_xudbg0_exec, spr_dcc_spr_xudbg0_tid, dir_arr_rd_tid_q)
    dir_arr_rd_rv1_val_d <= dir_arr_rd_val_q
    dir_arr_rd_rv1_done <= (dir_arr_rd_rv1_val_q & (~(((rv1_binv_val_q | dir_arr_rd_ex0_done_q) | dir_arr_rd_ex1_done_q) | dir_arr_rd_ex2_done_q)))
    dir_arr_rd_ex0_done_d <= dir_arr_rd_rv1_done
    dir_arr_rd_ex1_done_d <= dir_arr_rd_ex0_done_q
    dir_arr_rd_ex2_done_d <= dir_arr_rd_ex1_done_q
    dir_arr_rd_ex3_done_d <= dir_arr_rd_ex2_done_q
    dir_arr_rd_ex4_done_d <= dir_arr_rd_ex3_done_q
    dir_arr_rd_ex5_done_d <= dir_arr_rd_ex4_done_q
    dir_arr_rd_ex6_done_d <= dir_arr_rd_ex5_done_q
    _dir_arr_rd_busy_51 = (((dir_arr_rd_rv1_val_q | dir_arr_rd_ex0_done_q) | dir_arr_rd_ex1_done_q) | dir_arr_rd_ex2_done_q)
    _dir_arr_rd_busy_52 = (((_dir_arr_rd_busy_51 | dir_arr_rd_ex3_done_q) | dir_arr_rd_ex4_done_q) | dir_arr_rd_ex5_done_q)
    dir_arr_rd_busy <= (_dir_arr_rd_busy_52 | dir_arr_rd_ex6_done_q)
    dir_arr_rd_tid_busy <= (dir_arr_rd_tid_q & dir_arr_rd_busy.replicate(1))
    dir_arr_rd_tag <= case_expr(spr_dcc_spr_xudbg0_way, {
      0 => dir_dcc_ex4_way_tag_a,
      1 => dir_dcc_ex4_way_tag_b,
      2 => dir_dcc_ex4_way_tag_c,
      3 => dir_dcc_ex4_way_tag_d,
      4 => dir_dcc_ex4_way_tag_e,
      5 => dir_dcc_ex4_way_tag_f,
      6 => dir_dcc_ex4_way_tag_g
    }, default: dir_dcc_ex4_way_tag_h, width: 30)
    dir_arr_rd_directory <= case_expr(spr_dcc_spr_xudbg0_way, {
      0 => dir_dcc_ex5_way_a_dir,
      1 => dir_dcc_ex5_way_b_dir,
      2 => dir_dcc_ex5_way_c_dir,
      3 => dir_dcc_ex5_way_d_dir,
      4 => dir_dcc_ex5_way_e_dir,
      5 => dir_dcc_ex5_way_f_dir,
      6 => dir_dcc_ex5_way_g_dir
    }, default: dir_dcc_ex5_way_h_dir, width: 3)
    dir_arr_rd_parity <= case_expr(spr_dcc_spr_xudbg0_way, {
      0 => dir_dcc_ex4_way_par_a,
      1 => dir_dcc_ex4_way_par_b,
      2 => dir_dcc_ex4_way_par_c,
      3 => dir_dcc_ex4_way_par_d,
      4 => dir_dcc_ex4_way_par_e,
      5 => dir_dcc_ex4_way_par_f,
      6 => dir_dcc_ex4_way_par_g
    }, default: dir_dcc_ex4_way_par_h, width: 4)
    dir_arr_rd_lru <= dir_dcc_ex5_dir_lru
    dcc_spr_spr_xudbg0_done <= dir_arr_rd_ex5_done_q
    xudbg1_dir_reg_d <= cat(dir_arr_rd_directory, dir_arr_rd_lru)
    xudbg1_parity_reg_d <= dir_arr_rd_parity
    dcc_spr_spr_xudbg1_parity <= xudbg1_parity_reg_q
    dcc_spr_spr_xudbg1_lock <= xudbg1_dir_reg_q[8]
    dcc_spr_spr_xudbg1_valid <= xudbg1_dir_reg_q[9]
    dcc_spr_spr_xudbg1_lru <= xudbg1_dir_reg_q[6..0]
    xudbg2_tag_d <= dir_arr_rd_tag
    rel2_axu_wren_d <= ((lsq_ctl_rel1_gpr_val & lsq_ctl_rel1_upd_gpr) & lsq_ctl_stq1_axu_val)
    stq2_axu_val_d <= lsq_ctl_stq1_axu_val
    stq3_axu_val_d <= stq2_axu_val_q
    stq4_axu_val_d <= stq3_axu_val_q
    rel2_ta_gpr_d <= lsq_ctl_rel1_ta_gpr
    rel2_xu_wren_d <= ((lsq_ctl_rel1_gpr_val & lsq_ctl_rel1_upd_gpr) & (~lsq_ctl_stq1_axu_val))
    stq6_tgpr_val <= (stq6_mfdpa_val_q | stq6_mftgpr_val_q)
    reg_upd_ta_gpr <= mux(stq6_tgpr_val, stq6_tgpr_q, ex4_target_gpr_q)
    lq_wren <= (ex4_load_hit & (~ex4_axu_op_val_q))
    axu_wren <= (((ex4_load_hit & ex4_axu_op_val_q) | ex4_mffgpr_val) | stq6_mfdpa_val_q)
    ex5_lq_wren_d <= lq_wren
    ex5_lq_wren <= (ex5_lq_wren_q | (lsq_ctl_ex5_fwd_val & (~ex5_axu_op_val_q)))
    ex6_lq_wren_d <= ex5_lq_wren
    ex5_axu_wren_d <= axu_wren
    ex6_axu_wren_d <= ex5_axu_wren_q
    ex5_lq_ta_gpr_d <= reg_upd_ta_gpr
    ex6_lq_ta_gpr_d <= ex5_lq_ta_gpr_q[5..0]
    ex5_load_le_d <= derat_dcc_ex4_wimge[0]
    pc_lq_ram_active_d <= pc_lq_ram_active
    ex6_ram_thrd <= (pc_lq_ram_active_q & ex6_thrd_id_q)
    ex6_ram_active_thrd <= (ex6_ram_thrd & (ex6_lq_wren_q | ex6_axu_wren_q).replicate(1))
    stq8_ram_thrd <= (pc_lq_ram_active_q & stq8_thrd_id_q)
    stq8_ram_active_thrd <= (stq8_ram_thrd & stq8_mftgpr_val_q.replicate(1))
    rel2_ram_thrd <= (pc_lq_ram_active_q & stq2_thrd_id_q)
    rel2_ram_active_thrd <= (rel2_ram_thrd & (rel2_xu_wren_q | rel2_axu_wren_q).replicate(1))
    lq_ram_data_val <= ((ex6_ram_active_thrd | stq8_ram_active_thrd) | rel2_ram_active_thrd)
    lq_pc_ram_data_val_d <= reduce_or(lq_ram_data_val)
    dcc_byp_ram_act <= reduce_or(lq_ram_data_val)
    perf_com_loadmiss <= (((ex5_cache_acc_q & ex5_load_instr_q) & ex5_load_miss_q) & (~lsq_ctl_ex5_fwd_val))
    perf_com_loads <= ((ex5_cache_acc_q & ex5_load_instr_q) & (~ex5_wimge_i_bits_q))
    perf_com_cinh_loads <= ((ex5_cache_acc_q & ex5_load_instr_q) & ex5_wimge_i_bits_q)
    perf_com_dcbt_hit <= ((ex5_cache_acc_q & ex5_perf_dcbt_q) & ex5_load_hit_q)
    perf_com_dcbt_sent <= ((ex5_cache_acc_q & ex5_perf_dcbt_q) & ex5_load_miss_q)
    perf_com_axu_load <= ((ex5_cache_acc_q & ex5_axu_op_val_q) & ex5_load_instr_q)
    perf_com_load_fwd <= ((ex5_cache_acc_q & ex5_load_instr_q) & lsq_ctl_ex5_fwd_val)
    perf_com_watch_set <= (ex5_cache_acc_q & ex5_ldawx_instr_q)
    perf_com_watch_dup <= ((ex5_cache_acc_q & ex5_ldawx_instr_q) & dir_dcc_ex5_cr_rslt)
    perf_com_wchkall <= ex5_wchkall_cplt
    perf_com_wchkall_succ <= (ex5_wchkall_cplt & (~dir_dcc_ex5_cr_rslt))
    ex5_cmmt_events <= cat(
      perf_com_loads, perf_com_loadmiss, perf_com_cinh_loads, perf_com_load_fwd, perf_com_axu_load,
      perf_com_dcbt_sent, perf_com_dcbt_hit, perf_com_watch_set, perf_com_watch_dup, perf_com_wchkall,
      perf_com_wchkall_succ
    )
    perf_stq_stores <= stq4_store_val_q
    perf_stq_store_miss <= stq4_store_miss_q
    perf_stq_stcx_exec <= stq4_rec_stcx_q
    perf_stq_axu_store <= (stq4_store_val_q & stq4_axu_val_q)
    perf_stq_wclr <= stq4_wclr_val_q
    perf_stq_wclr_set <= (stq4_wclr_val_q & stq4_wclr_all_set_q)
    stq_perf_events <= cat(
      perf_stq_stores, perf_stq_store_miss, perf_stq_stcx_exec, perf_stq_axu_store, perf_stq_wclr,
      perf_stq_wclr_set, stq4_thrd_id_q
    )
    perf_ex6_derat_attmpts <= lit(0, width: 1)
    perf_ex6_derat_restarts <= ((ex6_cache_acc_q & ex6_restart_val_q) & ex6_derat_restart_q)
    perf_ex6_pfetch_iss <= ex6_pfetch_val_q
    perf_ex6_pfetch_hit <= (ex6_pfetch_val_q & ex6_load_hit_q)
    perf_ex6_pfetch_emiss <= (ex6_pfetch_val_q & ex6_blk_touch_q)
    perf_ex6_pfetch_ldq_full <= (ex6_pfetch_val_q & lsq_ctl_ex6_ldq_events[3])
    perf_ex6_pfetch_ldq_hit <= (ex6_pfetch_val_q & lsq_ctl_ex6_ldq_events[2])
    perf_ex6_pfetch_stq <= (ex6_pfetch_val_q & ex6_stq_restart_val_q)
    perf_ex6_align_flush <= (ex6_cache_acc_q & ex6_misalign_flush_q)
    perf_ex6_dir_restart <= ((ex6_cache_acc_q & ex6_restart_val_q) & ex6_dir_restart_q)
    perf_ex6_dec_restart <= ((ex6_cache_acc_q & ex6_restart_val_q) & ex6_dec_restart_q)
    perf_ex6_wNComp_restart <= ((ex6_cache_acc_q & ex6_restart_val_q) & ex6_lq_wNComp_val_q)
    perf_ex6_ldq_full <= ((ex6_cache_acc_q & ex6_restart_val_q) & lsq_ctl_ex6_ldq_events[3])
    perf_ex6_ldq_hit <= ((ex6_cache_acc_q & ex6_restart_val_q) & lsq_ctl_ex6_ldq_events[2])
    perf_ex6_lgq_full <= ((ex6_cache_acc_q & ex6_restart_val_q) & lsq_ctl_ex6_ldq_events[1])
    perf_ex6_lgq_hit <= ((ex6_cache_acc_q & ex6_restart_val_q) & lsq_ctl_ex6_ldq_events[0])
    perf_ex6_stq_sametid <= ((ex6_cache_acc_q & ex6_restart_val_q) & lsq_ctl_ex6_stq_events[1])
    perf_ex6_stq_difftid <= ((ex6_cache_acc_q & ex6_restart_val_q) & lsq_ctl_ex6_stq_events[0])
    ex6_dcc_perf_events <= cat(
      perf_ex6_derat_attmpts, perf_ex6_derat_restarts, perf_ex6_pfetch_iss, perf_ex6_pfetch_hit,
      perf_ex6_pfetch_emiss, perf_ex6_pfetch_ldq_full, perf_ex6_pfetch_ldq_hit, perf_ex6_pfetch_stq,
      perf_ex6_dir_restart, perf_ex6_dec_restart, perf_ex6_wNComp_restart, perf_ex6_ldq_full,
      perf_ex6_ldq_hit, perf_ex6_lgq_full, perf_ex6_lgq_hit, perf_ex6_stq_sametid,
      perf_ex6_stq_difftid, perf_ex6_align_flush, ex6_thrd_id_q
    )
    dcc_dir_ex2_frc_align2 <= (ex2_ldst_falign_q & ex2_optype2_q)
    dcc_dir_ex2_frc_align4 <= (ex2_ldst_falign_q & ex2_optype4_q)
    dcc_dir_ex2_frc_align8 <= (ex2_ldst_falign_q & ex2_optype8_q)
    dcc_dir_ex2_frc_align16 <= (ex2_ldst_falign_q & ex2_optype16_q)
    dcc_dir_spr_xucr2_rmt <= way_lck_rmt
    dcc_dir_ex2_64bit_agen <= ex2_lsu_64bit_agen_q
    dcc_dir_ex4_p_addr <= ex4_p_addr[41..12]
    ctl_dat_ex3_opsize <= ex3_opsize
    ctl_dat_ex3_le_mode <= ex3_le_mode
    ctl_dat_ex3_le_ld_rotsel <= ex3_eff_addr_q[3..0]
    ctl_dat_ex3_be_ld_rotsel <= ex3_rot_sel_non_le[3..0]
    ctl_dat_ex3_algebraic <= ex3_algebraic_q
    ctl_dat_ex3_le_alg_rotsel <= ex3_alg_bit_le_sel[3..0]
    dcc_byp_ex4_moveOp_val <= ex4_moveOp_val_q
    dcc_byp_stq6_moveOp_val <= stq6_moveOp_val_q
    dcc_byp_ex4_move_data <= ex4_eff_addr_q
    dcc_byp_ex5_lq_req_abort <= ex5_lq_req_abort
    dcc_byp_ex5_byte_mask <= ex5_byte_mask
    dcc_byp_ex6_thrd_id <= ex6_thrd_id_q
    dcc_byp_ex6_dvc1_en <= ex6_dvc_en_q[1]
    dcc_byp_ex6_dvc2_en <= ex6_dvc_en_q[0]
    dcc_byp_ex6_dacr_cmpr <= ex6_dacrw_cmpr_q
    dcc_dec_arr_rd_rv1_val <= dir_arr_rd_rv1_done
    dcc_dec_arr_rd_congr_cl <= spr_dcc_spr_xudbg0_row
    dcc_dec_stq3_mftgpr_val <= stq3_mftgpr_val_q
    dcc_dec_stq5_mftgpr_val <= stq5_mftgpr_val_q
    ctl_lsq_ex2_streq_val <= (ex2_thrd_id_q & ex2_stq_val_req.replicate(1))
    ctl_lsq_ex2_itag <= ex2_itag_q
    ctl_lsq_ex2_thrd_id <= ex2_thrd_id_q
    ctl_lsq_ex3_ldreq_val <= (ex3_thrd_id_q & (ex3_cache_acc_q & ex4_l2load_type_d).replicate(1))
    ctl_lsq_ex3_wchkall_val <= (ex3_thrd_id_q & ex3_wchk_instr_q.replicate(1))
    ctl_lsq_ex3_pfetch_val <= ex3_pfetch_val_q
    ctl_lsq_ex3_byte_en <= ex3_byte_en
    ctl_lsq_ex3_p_addr <= ex3_eff_addr_q[5..0]
    ctl_lsq_ex3_thrd_id <= ex3_thrd_id_q
    ctl_lsq_ex3_algebraic <= ex3_algebraic_q
    ctl_lsq_ex3_opsize <= ex3_opsize_enc
    ctl_lsq_ex4_ldreq_val <= (((ex4_cache_acc_q & ex4_l2load_type_q) & ((~ex4_wNComp_req) | ex4_wNComp_rcvd_q)) & (~(fgen_ex4_stg_flush_int | ex4_restart_val)))
    ctl_lsq_ex4_binvreq_val <= ex4_binv_val_q
    ctl_lsq_ex4_streq_val <= (ex4_stq_val_req_q & (~(fgen_ex4_stg_flush_int | ex4_restart_val)))
    ctl_lsq_ex4_othreq_val <= (ex4_othreq_val & (~(fgen_ex4_stg_flush_int | ex4_restart_val)))
    ctl_lsq_ex4_p_addr <= ex4_p_addr[41..6]
    ctl_lsq_ex4_dReq_val <= ex4_dReq_val
    ctl_lsq_ex4_gath_load <= ex4_gath_load_q
    ctl_lsq_ex4_send_l2 <= ex4_send_l2
    ctl_lsq_ex4_has_data <= ex4_has_data
    ctl_lsq_ex4_cline_chk <= ex4_cline_chk
    ctl_lsq_ex4_wimge <= derat_dcc_ex4_wimge
    ctl_lsq_ex4_byte_swap <= ex4_le_mode_q
    ctl_lsq_ex4_is_sync <= ex4_is_sync_q
    ctl_lsq_ex4_all_thrd_chk <= (ex4_dci_instr_q & (ex4_th_fld_l2_q | ex4_th_fld_c_q))
    ctl_lsq_ex4_is_store <= ex4_store_val
    ctl_lsq_ex4_is_resv <= ex4_resv_instr_q
    ctl_lsq_ex4_is_mfgpr <= ((ex4_mftgpr_val | ex4_mfdpf_val) | ex4_mfdpa_val)
    ctl_lsq_ex4_is_icswxr <= ((ex4_icswx_instr_q | ex4_icswxdot_instr_q) | ex4_icswx_epid_q)
    ctl_lsq_ex4_is_icbi <= ex4_icbi_instr_q
    ctl_lsq_ex4_watch_clr <= ex4_wclr_instr_q
    ctl_lsq_ex4_watch_clr_all <= ex4_wclr_all_val
    ctl_lsq_ex4_mtspr_trace <= ex4_mtspr_trace_q
    ctl_lsq_ex4_is_inval_op <= ex4_is_inval_op_q
    ctl_lsq_ex4_is_cinval <= ex4_is_cinval
    ctl_lsq_ex5_lock_clr <= ex5_lock_clr_q
    ctl_lsq_ex5_lock_set <= ex5_l1_lock_set_q
    ctl_lsq_ex5_watch_set <= ex5_ldawx_instr_q
    ctl_lsq_ex5_tgpr <= ex5_target_gpr_q
    ctl_lsq_ex5_axu_val <= ex5_axu_op_val_q
    ctl_lsq_ex5_is_epid <= ex5_icswx_epid_q
    ctl_lsq_ex5_usr_def <= ex5_usr_bits_q
    ctl_lsq_ex5_not_touch <= ex5_load_instr_q
    ctl_lsq_ex5_class_id <= ex5_classid_q
    ctl_lsq_ex5_dvc <= ex5_dvc_en_q
    ctl_lsq_ex5_dacrw <= ex5_dacrw_cmpr_q
    ctl_lsq_ex5_ttype <= ex5_ttype_q
    ctl_lsq_ex5_l_fld <= ex5_l_fld_q
    ctl_lsq_ex5_load_hit <= ex5_load_hit_q
    ctl_lsq_ex5_drop_rel <= ex5_drop_rel_q
    ctl_lsq_ex5_flush_req <= ex5_flush_req
    ctl_lsq_ex5_flush_pfetch <= (ex5_flush_pfetch | ex5_restart_val_q)
    ctl_lsq_ex5_cmmt_events <= ex5_cmmt_events
    ctl_lsq_ex5_perf_val0 <= reduce_and(ex5_spr_lesr[23..22])
    ctl_lsq_ex5_perf_sel0 <= ex5_spr_lesr[21..18]
    ctl_lsq_ex5_perf_val1 <= reduce_and(ex5_spr_lesr[17..16])
    ctl_lsq_ex5_perf_sel1 <= ex5_spr_lesr[15..12]
    ctl_lsq_ex5_perf_val2 <= reduce_and(ex5_spr_lesr[11..10])
    ctl_lsq_ex5_perf_sel2 <= ex5_spr_lesr[9..6]
    ctl_lsq_ex5_perf_val3 <= reduce_and(ex5_spr_lesr[5..4])
    ctl_lsq_ex5_perf_sel3 <= ex5_spr_lesr[3..0]
    ctl_lsq_stq3_icswx_data <= cat(stq3_icswx_data_q[24..14], lit(0, width: 2), stq3_icswx_data_q[13..0])
    ctl_lsq_stq_cpl_blk <= ex5_lq_comp_rpt_val
    ctl_lsq_rv1_dir_rd_val <= dir_arr_rd_rv1_done
    ctl_lsq_dbg_int_en <= dbg_int_en_q
    ctl_lsq_ldp_idle <= ldq_idle_q
    stq4_dcarr_wren <= stq4_dcarr_wren_q
    dcc_byp_ram_sel <= reduce_or(rel2_ram_active_thrd)
    dcc_dec_ex5_wren <= ex5_lq_wren
    dcc_byp_rel2_stg_act <= stq2_stg_act_q
    dcc_byp_rel3_stg_act <= stq3_stg_act_q
    lq_xu_ex5_abort <= (ex5_lq_req_abort | dec_dcc_ex5_req_abort_rpt)
    lq_xu_gpr_ex5_wa <= ex5_lq_ta_gpr_q
    lq_rv_gpr_ex6_wa <= ex6_lq_ta_gpr_q
    lq_xu_axu_rel_we <= rel2_axu_wren_q
    lq_xu_gpr_rel_we <= rel2_xu_wren_q
    lq_xu_gpr_rel_wa <= rel2_ta_gpr_q
    lq_rv_gpr_rel_we <= rel2_xu_wren_q
    lq_rv_gpr_rel_wa <= rel2_ta_gpr_q[5..0]
    lq_xu_cr_ex5_we <= ex5_wNComp_cr_upd_q
    lq_xu_cr_ex5_wa <= ex5_cr_fld_q
    lq_xu_ex5_cr <= ex5_cr_wd
    dcc_dir_ex2_binv_val <= ex2_binv_val_q
    dcc_dir_ex2_thrd_id <= ex2_thrd_id_q
    dcc_dir_ex3_lru_upd <= ex3_lru_upd
    dcc_dir_ex3_cache_acc <= (ex3_cache_acc_q & ex3_load_type)
    dcc_dir_ex3_pfetch_val <= ex3_pfetch_val_q
    dcc_derat_ex3_strg_noop <= (ex3_lswx_restart | ex3_strg_index_noop)
    dcc_derat_ex5_blk_tlb_req <= ex5_blk_tlb_req
    dcc_derat_ex6_cplt <= (ex6_thrd_id_q & ex6_lq_comp_rpt_q.replicate(1))
    dcc_derat_ex6_cplt_itag <= ex6_itag_q
    dcc_dir_ex3_lock_set <= (((ex3_dcbtstls_instr_q | ex3_dcbtls_instr_q) & ex3_cache_acc_q) & ex3_wNComp_rcvd)
    dcc_dir_ex3_th_c <= ex3_th_fld_c_q
    dcc_dir_ex3_watch_set <= ((ex3_ldawx_instr_q & ex3_cache_acc_q) & ex3_wNComp_rcvd)
    dcc_dir_ex3_larx_val <= (((ex3_load_instr_q & ex3_resv_instr_q) & ex3_cache_acc_q) & ex3_wNComp_rcvd)
    dcc_dir_ex3_watch_chk <= (ex3_wchk_instr_q & ex3_wNComp_rcvd)
    dcc_dir_ex3_ddir_acc <= (ddir_acc_instr & ((ex3_cache_acc_q & (~(derat_dcc_ex3_itagHit | fgen_ex3_stg_flush_int))) | ex3_pfetch_val_q))
    dcc_dir_ex4_load_val <= ((ex4_load_val & ex4_cache_enabled) & (~(spr_xucr0_dcdis_q | ex4_derat_itagHit_q)))
    dcc_spr_ex3_data_val <= ((ex3_load_instr_q | ex3_store_instr_q) & (~ex3_axu_op_val_q))
    dcc_spr_ex3_eff_addr <= ex3_eff_addr_q
    dcc_dir_stq6_store_val <= stq6_store_hit_q
    lq_pc_ram_data_val <= lq_pc_ram_data_val_q
    ctl_perv_ex6_perf_events <= ex6_dcc_perf_events
    ctl_perv_stq4_perf_events <= stq_perf_events
    lq_rv_itag1_vld <= (ex5_spec_tid_q & ex5_spec_itag_vld_q.replicate(1))
    lq_rv_itag1 <= ex5_spec_itag_q
    lq_rv_itag1_restart <= ex5_restart_val
    lq_rv_itag1_abort <= ex5_lq_req_abort
    lq_rv_itag1_hold <= ((lsq_ctl_rv_set_hold | ex5_derat_setHold_q) & ex5_restart_val)
    lq_rv_itag1_cord <= (ex5_wNComp_ord_q & (~ex5_flush_req))
    lq_rv_clr_hold <= (lsq_ctl_rv_clr_hold | derat_dcc_clr_hold)
    dcc_dec_hold_all <= (dir_arr_rd_val_q | lsq_ctl_rv_hold_all)
    lq0_iu_execute_vld <= lq0_iu_execute_vld_q
    lq0_iu_flush2ucode_type <= lq0_iu_flush2ucode_type_q
    lq0_iu_recirc_val <= lq0_iu_recirc_val_q
    lq0_iu_itag <= lq0_iu_itag_q
    lq0_iu_flush2ucode <= lq0_iu_flush2ucode_q
    lq0_iu_n_flush <= lq0_iu_n_flush_q
    lq0_iu_np1_flush <= lq0_iu_np1_flush_q
    lq0_iu_exception_val <= lq0_iu_exception_val_q
    lq0_iu_exception <= lq0_iu_exception_q
    lq0_iu_dear_val <= lq0_iu_dear_val_q
    lq0_iu_eff_addr <= lq0_iu_eff_addr_q
    lq0_iu_dacr_type <= lq0_iu_dacr_type_q
    lq0_iu_dacrw <= lq0_iu_dacrw_q
    lq0_iu_instr <= lq0_iu_instr_q
    dcc_pf_ex5_eff_addr <= ex5_eff_addr_q[63..4]
    _dcc_pf_ex5_req_val_4pf_53 = ((((ex5_cache_acc_q & ex5_load_instr_q) & (~ex5_wNComp_q)) & (~ex5_lq_wNComp_val_q)) & (~spr_xucr0_dcdis_q))
    dcc_pf_ex5_req_val_4pf <= ((_dcc_pf_ex5_req_val_4pf_53 & (~ex5_blk_pf_load_q)) & (~fgen_ex5_stg_flush_int))
    dcc_pf_ex5_act <= _dcc_pf_ex5_req_val_4pf_53
    dcc_pf_ex5_thrd_id <= ex5_thrd_id_q
    dcc_pf_ex5_loadmiss <= ex5_load_miss_q
    dcc_pf_ex5_itag <= ex5_itag_q
    fgen_ex1_stg_flush <= fgen_ex1_stg_flush_int
    fgen_ex2_stg_flush <= fgen_ex2_stg_flush_int
    fgen_ex3_stg_flush <= fgen_ex3_stg_flush_int
    fgen_ex4_cp_flush <= fgen_ex4_cp_flush_int
    fgen_ex4_stg_flush <= fgen_ex4_stg_flush_int
    fgen_ex5_stg_flush <= fgen_ex5_stg_flush_int
    lq_xu_spr_xucr0_cul <= ex6_stq5_unable_2lock_q
    lq_xu_axu_ex4_addr <= ex4_eff_addr_q[4..0]
    lq_xu_axu_ex5_we <= ((ex5_axu_wren_q | (lsq_ctl_ex5_fwd_val & ex5_axu_op_val_q)) | dec_dcc_ex5_axu_abort_rpt)
    lq_xu_axu_ex5_le <= ex5_load_le_q
    dcc_dir_ex2_stg_act <= ex2_stg_act_q
    dcc_dir_ex3_stg_act <= ex3_stg_act_q
    dcc_dir_ex4_stg_act <= ex4_stg_act_q
    dcc_dir_ex5_stg_act <= ex5_stg_act_q
    dcc_dir_stq1_stg_act <= stq1_stg_act
    dcc_dir_stq2_stg_act <= stq2_stg_act_q
    dcc_dir_stq3_stg_act <= stq3_stg_act_q
    dcc_dir_stq4_stg_act <= stq4_stg_act_q
    dcc_dir_stq5_stg_act <= stq5_stg_act_q
    dcc_dir_binv2_ex2_stg_act <= ex2_binv2_stg_act
    dcc_dir_binv3_ex3_stg_act <= ex3_binv3_stg_act
    dcc_dir_binv4_ex4_stg_act <= ex4_binv4_stg_act
    dcc_dir_binv5_ex5_stg_act <= ex5_binv5_stg_act
    dcc_dir_binv6_ex6_stg_act <= ex6_binv6_stg_act
    _siv_54 = cat(
      iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg_scout,
      iu_lq_cp_flush_reg_scout, xer_lq_cp_rd_so_reg_scout, ex0_i0_vld_reg_scout,
      ex0_i0_ucode_preissue_reg_scout, ex0_i0_2ucode_reg_scout, ex0_i0_ucode_cnt_reg_scout,
      ex0_i1_vld_reg_scout, ex0_i1_ucode_preissue_reg_scout, ex0_i1_2ucode_reg_scout,
      ex0_i1_ucode_cnt_reg_scout, ex2_optype1_reg_scout, ex2_optype2_reg_scout, ex2_optype4_reg_scout,
      ex2_optype8_reg_scout, ex2_optype16_reg_scout, ex3_optype1_reg_scout, ex3_optype2_reg_scout,
      ex3_optype4_reg_scout, ex3_optype8_reg_scout, ex3_optype16_reg_scout, ex3_dacr_type_reg_scout,
      ex4_dacr_type_reg_scout, ex5_dacr_type_reg_scout, ex2_cache_acc_reg_scout,
      ex3_cache_acc_reg_scout, ex4_cache_acc_reg_scout, ex5_cache_acc_reg_scout,
      ex6_cache_acc_reg_scout, ex2_thrd_id_reg_scout, ex3_thrd_id_reg_scout, ex4_thrd_id_reg_scout,
      ex5_thrd_id_reg_scout, ex6_thrd_id_reg_scout, ex2_instr_reg_scout, ex3_instr_reg_scout,
      ex4_instr_reg_scout, ex5_instr_reg_scout, ex2_target_gpr_reg_scout, ex3_target_gpr_reg_scout,
      ex4_target_gpr_reg_scout, ex5_target_gpr_reg_scout, ex2_dcbt_instr_reg_scout,
      ex3_dcbt_instr_reg_scout, ex4_dcbt_instr_reg_scout, ex2_pfetch_val_reg_scout,
      ex3_pfetch_val_reg_scout, ex4_pfetch_val_reg_scout, ex5_pfetch_val_reg_scout,
      ex6_pfetch_val_reg_scout, ex2_dcbtst_instr_reg_scout, ex3_dcbtst_instr_reg_scout,
      ex4_dcbtst_instr_reg_scout, ex2_wchk_instr_reg_scout, ex3_wchk_instr_reg_scout,
      ex4_wchk_instr_reg_scout, ex2_dcbst_instr_reg_scout, ex3_dcbst_instr_reg_scout,
      ex4_dcbst_instr_reg_scout, ex2_dcbf_instr_reg_scout, ex3_dcbf_instr_reg_scout,
      ex4_dcbf_instr_reg_scout, ex2_mtspr_trace_reg_scout, ex3_mtspr_trace_reg_scout,
      ex4_mtspr_trace_reg_scout, ex2_sync_instr_reg_scout, ex3_sync_instr_reg_scout,
      ex4_sync_instr_reg_scout, ex2_l_fld_reg_scout, ex3_l_fld_reg_scout, ex4_l_fld_reg_scout,
      ex5_l_fld_reg_scout, ex2_dcbi_instr_reg_scout, ex3_dcbi_instr_reg_scout,
      ex4_dcbi_instr_reg_scout, ex2_dcbz_instr_reg_scout, ex3_dcbz_instr_reg_scout,
      ex4_dcbz_instr_reg_scout, ex2_icbi_instr_reg_scout, ex3_icbi_instr_reg_scout,
      ex4_icbi_instr_reg_scout, ex2_mbar_instr_reg_scout, ex3_mbar_instr_reg_scout,
      ex4_mbar_instr_reg_scout, ex2_makeitso_instr_reg_scout, ex3_makeitso_instr_reg_scout,
      ex4_makeitso_instr_reg_scout, ex2_dci_instr_reg_scout, ex3_dci_instr_reg_scout,
      ex4_dci_instr_reg_scout, ex2_ici_instr_reg_scout, ex3_ici_instr_reg_scout,
      ex4_ici_instr_reg_scout, ex2_algebraic_reg_scout, ex3_algebraic_reg_scout,
      ex2_strg_index_reg_scout, ex3_strg_index_reg_scout, ex4_strg_index_reg_scout,
      ex2_resv_instr_reg_scout, ex3_resv_instr_reg_scout, ex4_resv_instr_reg_scout,
      ex2_mutex_hint_reg_scout, ex3_mutex_hint_reg_scout, ex4_mutex_hint_reg_scout,
      ex2_load_instr_reg_scout, ex3_load_instr_reg_scout, ex4_load_instr_reg_scout,
      ex2_store_instr_reg_scout, ex3_store_instr_reg_scout, ex4_store_instr_reg_scout,
      ex4_le_mode_reg_scout, ex5_wimge_i_bits_reg_scout, ex2_axu_op_val_reg_scout,
      ex3_axu_op_val_reg_scout, ex4_axu_op_val_reg_scout, ex5_axu_op_val_reg_scout,
      ex2_upd_form_reg_scout, ex3_upd_form_reg_scout, ex2_axu_instr_type_reg_scout,
      ex3_axu_instr_type_reg_scout, ex5_load_hit_reg_scout, ex6_load_hit_reg_scout,
      ex5_usr_bits_reg_scout, ex5_classid_reg_scout, ex5_derat_setHold_reg_scout,
      ex5_axu_wren_reg_scout, ex6_axu_wren_reg_scout, ex5_lq_ta_gpr_reg_scout,
      ex6_lq_ta_gpr_reg_scout, ex5_load_le_reg_scout, ex2_th_fld_c_reg_scout, ex3_th_fld_c_reg_scout,
      ex4_th_fld_c_reg_scout, ex2_th_fld_l2_reg_scout, ex3_th_fld_l2_reg_scout,
      ex4_th_fld_l2_reg_scout, ex2_dcbtls_instr_reg_scout, ex3_dcbtls_instr_reg_scout,
      ex4_dcbtls_instr_reg_scout, ex2_dcbtstls_instr_reg_scout, ex3_dcbtstls_instr_reg_scout,
      ex4_dcbtstls_instr_reg_scout, ex2_dcblc_instr_reg_scout, ex3_dcblc_instr_reg_scout,
      ex4_dcblc_instr_reg_scout, ex2_icblc_l2_instr_reg_scout, ex3_icblc_l2_instr_reg_scout,
      ex4_icblc_l2_instr_reg_scout, ex2_icbt_l2_instr_reg_scout, ex3_icbt_l2_instr_reg_scout,
      ex4_icbt_l2_instr_reg_scout, ex2_icbtls_l2_instr_reg_scout, ex3_icbtls_l2_instr_reg_scout,
      ex4_icbtls_l2_instr_reg_scout, ex2_tlbsync_instr_reg_scout, ex3_tlbsync_instr_reg_scout,
      ex4_tlbsync_instr_reg_scout, ex2_ldst_falign_reg_scout, ex2_ldst_fexcpt_reg_scout,
      ex3_ldst_fexcpt_reg_scout, ex5_load_miss_reg_scout, xudbg1_dir_reg_reg_scout,
      xudbg1_parity_reg_reg_scout, xudbg2_tag_reg_scout, stq4_dcarr_wren_reg_scout,
      ex2_sgpr_instr_reg_scout, ex2_saxu_instr_reg_scout, ex2_sdp_instr_reg_scout,
      ex2_tgpr_instr_reg_scout, ex2_taxu_instr_reg_scout, ex2_tdp_instr_reg_scout,
      ex3_sgpr_instr_reg_scout, ex3_saxu_instr_reg_scout, ex3_sdp_instr_reg_scout,
      ex3_tgpr_instr_reg_scout, ex3_taxu_instr_reg_scout, ex3_tdp_instr_reg_scout,
      ex4_sgpr_instr_reg_scout, ex4_saxu_instr_reg_scout, ex4_sdp_instr_reg_scout,
      ex4_tgpr_instr_reg_scout, ex4_taxu_instr_reg_scout, ex4_tdp_instr_reg_scout,
      ex5_mftgpr_val_reg_scout, ex4_moveOp_val_reg_scout, stq6_moveOp_val_reg_scout,
      ex3_undef_touch_reg_scout, ex4_undef_touch_reg_scout, ex4_blkable_touch_reg_scout,
      ex5_blk_touch_reg_scout, ex6_blk_touch_reg_scout, ex3_eff_addr_reg_scout,
      ex4_eff_addr_reg_scout, ex5_eff_addr_reg_scout, ex3_undef_lockset_reg_scout,
      ex4_undef_lockset_reg_scout, ex5_unable_2lock_reg_scout, ex6_stq5_unable_2lock_reg_scout,
      ex5_dacrw_cmpr_reg_scout, ex6_dacrw_cmpr_reg_scout, ex3_stq_val_req_reg_scout,
      ex4_stq_val_req_reg_scout, ex5_load_instr_reg_scout, ex2_mword_instr_reg_scout,
      ex3_mword_instr_reg_scout, stq4_store_miss_reg_scout, ex5_perf_dcbt_reg_scout,
      spr_ccr2_ap_reg_scout, spr_ccr2_en_trace_reg_scout, spr_ccr2_ucode_dis_reg_scout,
      spr_ccr2_notlb_reg_scout, clkg_ctl_override_reg_scout, spr_xucr0_wlk_reg_scout,
      spr_xucr0_mbar_ack_reg_scout, spr_xucr0_tlbsync_reg_scout, spr_xucr0_dcdis_reg_scout,
      spr_xucr0_aflsta_reg_scout, spr_xucr0_flsta_reg_scout, spr_xucr0_mddp_reg_scout,
      spr_xucr0_mdcp_reg_scout, spr_xucr4_mmu_mchk_reg_scout, spr_xucr4_mddmh_reg_scout,
      spr_xucr0_en_trace_um_reg_scout, ex1_lsu_64bit_mode_reg_scout, ex2_lsu_64bit_agen_reg_scout,
      ex3_lsu_64bit_agen_reg_scout, ex4_lsu_64bit_agen_reg_scout, ex4_local_dcbf_reg_scout,
      ex2_msgsnd_instr_reg_scout, ex3_msgsnd_instr_reg_scout, ex4_msgsnd_instr_reg_scout,
      ex4_load_type_reg_scout, ex4_gath_load_reg_scout, ex4_l2load_type_reg_scout,
      ex5_lq_wren_reg_scout, ex6_lq_wren_reg_scout, ex2_ldawx_instr_reg_scout,
      ex3_ldawx_instr_reg_scout, ex4_ldawx_instr_reg_scout, ex5_ldawx_instr_reg_scout,
      ex2_wclr_instr_reg_scout, ex3_wclr_instr_reg_scout, ex4_wclr_instr_reg_scout,
      ex4_opsize_enc_reg_scout, ex5_opsize_enc_reg_scout, ex2_itag_reg_scout, ex3_itag_reg_scout,
      ex4_itag_reg_scout, ex5_itag_reg_scout, ex6_itag_reg_scout, ex5_drop_rel_reg_scout,
      ex2_icswx_instr_reg_scout, ex3_icswx_instr_reg_scout, ex4_icswx_instr_reg_scout,
      ex2_icswxdot_instr_reg_scout, ex3_icswxdot_instr_reg_scout, ex4_icswxdot_instr_reg_scout,
      ex2_icswx_epid_reg_scout, ex3_icswx_epid_reg_scout, ex4_icswx_epid_reg_scout,
      ex5_icswx_epid_reg_scout, ex4_c_inh_drop_op_reg_scout, rel2_axu_wren_reg_scout,
      stq2_axu_val_reg_scout, stq3_axu_val_reg_scout, stq4_axu_val_reg_scout,
      stq4_store_hit_reg_scout, stq5_store_hit_reg_scout, stq6_store_hit_reg_scout,
      rel2_ta_gpr_reg_scout, rv1_binv_val_reg_scout, ex0_binv_val_reg_scout, ex1_binv_val_reg_scout,
      ex2_binv_val_reg_scout, ex3_binv_val_reg_scout, ex4_binv_val_reg_scout,
      ex0_derat_snoop_val_reg_scout, ex1_derat_snoop_val_reg_scout, spr_msr_fp_reg_scout,
      spr_msr_spv_reg_scout, spr_msr_gs_reg_scout, spr_msr_pr_reg_scout, spr_msr_ds_reg_scout,
      spr_msr_de_reg_scout, spr_dbcr0_idm_reg_scout, spr_epcr_duvd_reg_scout, spr_lpidr_reg_scout,
      spr_pid_reg_spr_pid_reg_0_spr_pid_reg_scout, ex3_icswx_gs_reg_scout, ex3_icswx_pr_reg_scout,
      ex4_icswx_ct_reg_scout, ex4_icswx_ct_val_reg_scout, dbg_int_en_reg_scout, ex5_ttype_reg_scout,
      ex4_wNComp_rcvd_reg_scout, ex4_wNComp_reg_scout, ex5_wNComp_reg_scout,
      ex5_wNComp_cr_upd_reg_scout, ex5_dvc_en_reg_scout, ex6_dvc_en_reg_scout,
      ex4_is_inval_op_reg_scout, ex4_l1_lock_set_reg_scout, ex5_l1_lock_set_reg_scout,
      ex4_lock_clr_reg_scout, ex5_lock_clr_reg_scout, ex2_sfx_val_reg_scout, ex3_sfx_val_reg_scout,
      ex4_sfx_val_reg_scout, ex2_ucode_val_reg_scout, ex3_ucode_val_reg_scout,
      ex4_ucode_val_reg_scout, ex2_ucode_cnt_reg_scout, ex3_ucode_cnt_reg_scout,
      ex2_ucode_op_reg_scout, ex3_ucode_op_reg_scout, ex4_ucode_op_reg_scout,
      ex6_lq_comp_rpt_reg_scout, lq0_iu_execute_vld_reg_scout, lq0_iu_itag_reg_scout,
      lq0_iu_flush2ucode_type_reg_scout, lq0_iu_recirc_val_reg_scout, lq0_iu_flush2ucode_reg_scout,
      lq0_iu_dear_val_reg_scout, lq0_iu_eff_addr_reg_scout, lq0_iu_n_flush_reg_scout,
      lq0_iu_np1_flush_reg_scout, lq0_iu_exception_val_reg_scout, lq0_iu_exception_reg_scout,
      lq0_iu_dacr_type_reg_scout, lq0_iu_dacrw_reg_scout, lq0_iu_instr_reg_scout,
      ex5_spec_load_miss_reg_scout, ex5_spec_itag_vld_reg_scout, ex5_spec_itag_reg_scout,
      ex5_spec_tid_reg_scout, ex5_blk_pf_load_reg_scout, ex5_lq_wNComp_val_reg_scout,
      ex6_lq_wNComp_val_reg_scout, ex5_wNComp_ord_reg_scout, ex5_restart_val_reg_scout,
      ex5_derat_restart_reg_scout, ex6_derat_restart_reg_scout, ex5_dir_restart_reg_scout,
      ex6_dir_restart_reg_scout, ex5_dec_restart_reg_scout, ex6_dec_restart_reg_scout,
      ex4_derat_itagHit_reg_scout, ex6_stq_restart_val_reg_scout, ex6_restart_val_reg_scout,
      ex5_execute_vld_reg_scout, ex5_flush2ucode_type_reg_scout, ex5_recirc_val_reg_scout,
      ex5_wchkall_cplt_reg_scout, ex6_misalign_flush_reg_scout, ldq_idle_reg_scout,
      ex4_strg_gate_reg_scout, ex4_lswx_restart_reg_scout, ex4_icswx_restart_reg_scout,
      ex4_is_sync_reg_scout, rel2_xu_wren_reg_scout, stq2_store_val_reg_scout,
      stq3_store_val_reg_scout, stq4_store_val_reg_scout, stq6_itag_reg_scout, stq6_tgpr_reg_scout,
      stq2_thrd_id_reg_scout, stq3_thrd_id_reg_scout, stq4_thrd_id_reg_scout, stq5_thrd_id_reg_scout,
      stq6_thrd_id_reg_scout, stq7_thrd_id_reg_scout, stq8_thrd_id_reg_scout,
      stq2_mftgpr_val_reg_scout, stq3_mftgpr_val_reg_scout, stq4_mftgpr_val_reg_scout,
      stq5_mftgpr_val_reg_scout, stq6_mftgpr_val_reg_scout, stq7_mftgpr_val_reg_scout,
      stq8_mftgpr_val_reg_scout, stq2_mfdpf_val_reg_scout, stq3_mfdpf_val_reg_scout,
      stq4_mfdpf_val_reg_scout, stq5_mfdpf_val_reg_scout, stq2_mfdpa_val_reg_scout,
      stq3_mfdpa_val_reg_scout, stq4_mfdpa_val_reg_scout, stq5_mfdpa_val_reg_scout,
      stq6_mfdpa_val_reg_scout, stq2_ci_reg_scout, stq3_ci_reg_scout, stq2_resv_reg_scout,
      stq3_resv_reg_scout, stq2_wclr_val_reg_scout, stq3_wclr_val_reg_scout, stq4_wclr_val_reg_scout,
      stq2_wclr_all_set_reg_scout, stq3_wclr_all_set_reg_scout, stq4_wclr_all_set_reg_scout,
      stq2_epid_val_reg_scout, stq4_rec_stcx_reg_scout, stq3_icswx_data_reg_scout,
      ex2_cr_fld_reg_scout, ex3_cr_fld_reg_scout, ex4_cr_fld_reg_scout, ex5_cr_fld_reg_scout,
      dir_arr_rd_val_reg_scout, dir_arr_rd_tid_reg_scout, dir_arr_rd_rv1_val_reg_scout,
      dir_arr_rd_ex0_done_reg_scout, dir_arr_rd_ex1_done_reg_scout, dir_arr_rd_ex2_done_reg_scout,
      dir_arr_rd_ex3_done_reg_scout, dir_arr_rd_ex4_done_reg_scout, dir_arr_rd_ex5_done_reg_scout,
      dir_arr_rd_ex6_done_reg_scout, pc_lq_ram_active_reg_scout, lq_pc_ram_data_val_reg_scout,
      ex1_stg_act_reg_scout, ex2_stg_act_reg_scout, ex3_stg_act_reg_scout, ex4_stg_act_reg_scout,
      ex5_stg_act_reg_scout, ex6_stg_act_reg_scout, binv2_stg_act_reg_scout, binv3_stg_act_reg_scout,
      binv4_stg_act_reg_scout, binv5_stg_act_reg_scout, binv6_stg_act_reg_scout,
      stq2_stg_act_reg_scout, stq3_stg_act_reg_scout, stq4_stg_act_reg_scout, stq5_stg_act_reg_scout
    )
    siv <= cat(_siv_54, scan_in)
    fgen_scan_in <= iu_lq_recirc_val_reg_scout
    scan_out <= fgen_scan_out
    fgen_ex3_eff_addr <= ex3_eff_addr_q[6..0]
    fgen_derat_dcc_ex4_wimge_w <= derat_dcc_ex4_wimge[4]
    fgen_derat_dcc_ex4_wimge_i <= derat_dcc_ex4_wimge[3]
    iu_lq_recirc_val_reg_scin <= iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg_scout[6]
    iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg_scin <= cat(
      iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg_scout[5..0],
      iu_lq_cp_flush_reg_scout
    )
    iu_lq_cp_next_itag_q <= iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg_dout
    iu_lq_cp_flush_reg_scin <= xer_lq_cp_rd_so_reg_scout
    xer_lq_cp_rd_so_reg_scin <= ex0_i0_vld_reg_scout
    ex0_i0_vld_reg_scin <= ex0_i0_ucode_preissue_reg_scout
    ex0_i0_ucode_preissue_reg_scin <= ex0_i0_2ucode_reg_scout
    ex0_i0_2ucode_reg_scin <= ex0_i0_ucode_cnt_reg_scout[2]
    ex0_i0_ucode_cnt_reg_scin <= cat(ex0_i0_ucode_cnt_reg_scout[1..0], ex0_i1_vld_reg_scout)
    ex0_i1_vld_reg_scin <= ex0_i1_ucode_preissue_reg_scout
    ex0_i1_ucode_preissue_reg_scin <= ex0_i1_2ucode_reg_scout
    ex0_i1_2ucode_reg_scin <= ex0_i1_ucode_cnt_reg_scout[2]
    ex0_i1_ucode_cnt_reg_scin <= cat(ex0_i1_ucode_cnt_reg_scout[1..0], ex2_optype1_reg_scout)
    ex2_optype1_reg_scin <= ex2_optype2_reg_scout
    ex2_optype2_reg_scin <= ex2_optype4_reg_scout
    ex2_optype4_reg_scin <= ex2_optype8_reg_scout
    ex2_optype8_reg_scin <= ex2_optype16_reg_scout
    ex2_optype16_reg_scin <= ex3_optype1_reg_scout
    ex3_optype1_reg_scin <= ex3_optype2_reg_scout
    ex3_optype2_reg_scin <= ex3_optype4_reg_scout
    ex3_optype4_reg_scin <= ex3_optype8_reg_scout
    ex3_optype8_reg_scin <= ex3_optype16_reg_scout
    ex3_optype16_reg_scin <= ex3_dacr_type_reg_scout
    ex3_dacr_type_reg_scin <= ex4_dacr_type_reg_scout
    ex4_dacr_type_reg_scin <= ex5_dacr_type_reg_scout
    ex5_dacr_type_reg_scin <= ex2_cache_acc_reg_scout
    ex2_cache_acc_reg_scin <= ex3_cache_acc_reg_scout
    ex3_cache_acc_reg_scin <= ex4_cache_acc_reg_scout
    ex4_cache_acc_reg_scin <= ex5_cache_acc_reg_scout
    ex5_cache_acc_reg_scin <= ex6_cache_acc_reg_scout
    ex6_cache_acc_reg_scin <= ex2_thrd_id_reg_scout
    ex2_thrd_id_reg_scin <= ex3_thrd_id_reg_scout
    ex3_thrd_id_reg_scin <= ex4_thrd_id_reg_scout
    ex4_thrd_id_reg_scin <= ex5_thrd_id_reg_scout
    ex5_thrd_id_reg_scin <= ex6_thrd_id_reg_scout
    ex6_thrd_id_reg_scin <= ex2_instr_reg_scout[31]
    ex2_instr_reg_scin <= cat(ex2_instr_reg_scout[30..0], ex3_instr_reg_scout[31])
    ex3_instr_reg_scin <= cat(ex3_instr_reg_scout[30..0], ex4_instr_reg_scout[31])
    ex4_instr_reg_scin <= cat(ex4_instr_reg_scout[30..0], ex5_instr_reg_scout[31])
    ex5_instr_reg_scin <= cat(ex5_instr_reg_scout[30..0], ex2_target_gpr_reg_scout[8])
    ex2_target_gpr_reg_scin <= cat(ex2_target_gpr_reg_scout[7..0], ex3_target_gpr_reg_scout[8])
    ex3_target_gpr_reg_scin <= cat(ex3_target_gpr_reg_scout[7..0], ex4_target_gpr_reg_scout[8])
    ex4_target_gpr_reg_scin <= cat(ex4_target_gpr_reg_scout[7..0], ex5_target_gpr_reg_scout[8])
    ex5_target_gpr_reg_scin <= cat(ex5_target_gpr_reg_scout[7..0], ex2_dcbt_instr_reg_scout)
    ex2_dcbt_instr_reg_scin <= ex3_dcbt_instr_reg_scout
    ex3_dcbt_instr_reg_scin <= ex4_dcbt_instr_reg_scout
    ex4_dcbt_instr_reg_scin <= ex2_pfetch_val_reg_scout
    ex2_pfetch_val_reg_scin <= ex3_pfetch_val_reg_scout
    ex3_pfetch_val_reg_scin <= ex4_pfetch_val_reg_scout
    ex4_pfetch_val_reg_scin <= ex5_pfetch_val_reg_scout
    ex5_pfetch_val_reg_scin <= ex6_pfetch_val_reg_scout
    ex6_pfetch_val_reg_scin <= ex2_dcbtst_instr_reg_scout
    ex2_dcbtst_instr_reg_scin <= ex3_dcbtst_instr_reg_scout
    ex3_dcbtst_instr_reg_scin <= ex4_dcbtst_instr_reg_scout
    ex4_dcbtst_instr_reg_scin <= ex2_wchk_instr_reg_scout
    ex2_wchk_instr_reg_scin <= ex3_wchk_instr_reg_scout
    ex3_wchk_instr_reg_scin <= ex4_wchk_instr_reg_scout
    ex4_wchk_instr_reg_scin <= ex2_dcbst_instr_reg_scout
    ex2_dcbst_instr_reg_scin <= ex3_dcbst_instr_reg_scout
    ex3_dcbst_instr_reg_scin <= ex4_dcbst_instr_reg_scout
    ex4_dcbst_instr_reg_scin <= ex2_dcbf_instr_reg_scout
    ex2_dcbf_instr_reg_scin <= ex3_dcbf_instr_reg_scout
    ex3_dcbf_instr_reg_scin <= ex4_dcbf_instr_reg_scout
    ex4_dcbf_instr_reg_scin <= ex2_mtspr_trace_reg_scout
    ex2_mtspr_trace_reg_scin <= ex3_mtspr_trace_reg_scout
    ex3_mtspr_trace_reg_scin <= ex4_mtspr_trace_reg_scout
    ex4_mtspr_trace_reg_scin <= ex2_sync_instr_reg_scout
    ex2_sync_instr_reg_scin <= ex3_sync_instr_reg_scout
    ex3_sync_instr_reg_scin <= ex4_sync_instr_reg_scout
    ex4_sync_instr_reg_scin <= ex2_l_fld_reg_scout[1]
    ex2_l_fld_reg_scin <= cat(ex2_l_fld_reg_scout[0], ex3_l_fld_reg_scout[1])
    ex3_l_fld_reg_scin <= cat(ex3_l_fld_reg_scout[0], ex4_l_fld_reg_scout[1])
    ex4_l_fld_reg_scin <= cat(ex4_l_fld_reg_scout[0], ex5_l_fld_reg_scout[1])
    ex5_l_fld_reg_scin <= cat(ex5_l_fld_reg_scout[0], ex2_dcbi_instr_reg_scout)
    ex2_dcbi_instr_reg_scin <= ex3_dcbi_instr_reg_scout
    ex3_dcbi_instr_reg_scin <= ex4_dcbi_instr_reg_scout
    ex4_dcbi_instr_reg_scin <= ex2_dcbz_instr_reg_scout
    ex2_dcbz_instr_reg_scin <= ex3_dcbz_instr_reg_scout
    ex3_dcbz_instr_reg_scin <= ex4_dcbz_instr_reg_scout
    ex4_dcbz_instr_reg_scin <= ex2_icbi_instr_reg_scout
    ex2_icbi_instr_reg_scin <= ex3_icbi_instr_reg_scout
    ex3_icbi_instr_reg_scin <= ex4_icbi_instr_reg_scout
    ex4_icbi_instr_reg_scin <= ex2_mbar_instr_reg_scout
    ex2_mbar_instr_reg_scin <= ex3_mbar_instr_reg_scout
    ex3_mbar_instr_reg_scin <= ex4_mbar_instr_reg_scout
    ex4_mbar_instr_reg_scin <= ex2_makeitso_instr_reg_scout
    ex2_makeitso_instr_reg_scin <= ex3_makeitso_instr_reg_scout
    ex3_makeitso_instr_reg_scin <= ex4_makeitso_instr_reg_scout
    ex4_makeitso_instr_reg_scin <= ex2_dci_instr_reg_scout
    ex2_dci_instr_reg_scin <= ex3_dci_instr_reg_scout
    ex3_dci_instr_reg_scin <= ex4_dci_instr_reg_scout
    ex4_dci_instr_reg_scin <= ex2_ici_instr_reg_scout
    ex2_ici_instr_reg_scin <= ex3_ici_instr_reg_scout
    ex3_ici_instr_reg_scin <= ex4_ici_instr_reg_scout
    ex4_ici_instr_reg_scin <= ex2_algebraic_reg_scout
    ex2_algebraic_reg_scin <= ex3_algebraic_reg_scout
    ex3_algebraic_reg_scin <= ex2_strg_index_reg_scout
    ex2_strg_index_reg_scin <= ex3_strg_index_reg_scout
    ex3_strg_index_reg_scin <= ex4_strg_index_reg_scout
    ex4_strg_index_reg_scin <= ex2_resv_instr_reg_scout
    ex2_resv_instr_reg_scin <= ex3_resv_instr_reg_scout
    ex3_resv_instr_reg_scin <= ex4_resv_instr_reg_scout
    ex4_resv_instr_reg_scin <= ex2_mutex_hint_reg_scout
    ex2_mutex_hint_reg_scin <= ex3_mutex_hint_reg_scout
    ex3_mutex_hint_reg_scin <= ex4_mutex_hint_reg_scout
    ex4_mutex_hint_reg_scin <= ex2_load_instr_reg_scout
    ex2_load_instr_reg_scin <= ex3_load_instr_reg_scout
    ex3_load_instr_reg_scin <= ex4_load_instr_reg_scout
    ex4_load_instr_reg_scin <= ex2_store_instr_reg_scout
    ex2_store_instr_reg_scin <= ex3_store_instr_reg_scout
    ex3_store_instr_reg_scin <= ex4_store_instr_reg_scout
    ex4_store_instr_reg_scin <= ex4_le_mode_reg_scout
    ex4_le_mode_reg_scin <= ex5_wimge_i_bits_reg_scout
    ex5_wimge_i_bits_reg_scin <= ex2_axu_op_val_reg_scout
    ex2_axu_op_val_reg_scin <= ex3_axu_op_val_reg_scout
    ex3_axu_op_val_reg_scin <= ex4_axu_op_val_reg_scout
    ex4_axu_op_val_reg_scin <= ex5_axu_op_val_reg_scout
    ex5_axu_op_val_reg_scin <= ex2_upd_form_reg_scout
    ex2_upd_form_reg_scin <= ex3_upd_form_reg_scout
    ex3_upd_form_reg_scin <= ex2_axu_instr_type_reg_scout[2]
    ex2_axu_instr_type_reg_scin <= cat(ex2_axu_instr_type_reg_scout[1..0], ex3_axu_instr_type_reg_scout[2])
    ex3_axu_instr_type_reg_scin <= cat(ex3_axu_instr_type_reg_scout[1..0], ex5_load_hit_reg_scout)
    ex5_load_hit_reg_scin <= ex6_load_hit_reg_scout
    ex6_load_hit_reg_scin <= ex5_usr_bits_reg_scout[3]
    ex5_usr_bits_reg_scin <= cat(ex5_usr_bits_reg_scout[2..0], ex5_classid_reg_scout[1])
    ex5_classid_reg_scin <= cat(ex5_classid_reg_scout[0], ex5_derat_setHold_reg_scout)
    ex5_derat_setHold_reg_scin <= ex5_axu_wren_reg_scout
    ex5_axu_wren_reg_scin <= ex6_axu_wren_reg_scout
    ex6_axu_wren_reg_scin <= ex5_lq_ta_gpr_reg_scout[8]
    ex5_lq_ta_gpr_reg_scin <= cat(ex5_lq_ta_gpr_reg_scout[7..0], ex6_lq_ta_gpr_reg_scout[5])
    ex6_lq_ta_gpr_reg_scin <= cat(ex6_lq_ta_gpr_reg_scout[4..0], ex5_load_le_reg_scout)
    ex5_load_le_reg_scin <= ex2_th_fld_c_reg_scout
    ex2_th_fld_c_reg_scin <= ex3_th_fld_c_reg_scout
    ex3_th_fld_c_reg_scin <= ex4_th_fld_c_reg_scout
    ex4_th_fld_c_reg_scin <= ex2_th_fld_l2_reg_scout
    ex2_th_fld_l2_reg_scin <= ex3_th_fld_l2_reg_scout
    ex3_th_fld_l2_reg_scin <= ex4_th_fld_l2_reg_scout
    ex4_th_fld_l2_reg_scin <= ex2_dcbtls_instr_reg_scout
    ex2_dcbtls_instr_reg_scin <= ex3_dcbtls_instr_reg_scout
    ex3_dcbtls_instr_reg_scin <= ex4_dcbtls_instr_reg_scout
    ex4_dcbtls_instr_reg_scin <= ex2_dcbtstls_instr_reg_scout
    ex2_dcbtstls_instr_reg_scin <= ex3_dcbtstls_instr_reg_scout
    ex3_dcbtstls_instr_reg_scin <= ex4_dcbtstls_instr_reg_scout
    ex4_dcbtstls_instr_reg_scin <= ex2_dcblc_instr_reg_scout
    ex2_dcblc_instr_reg_scin <= ex3_dcblc_instr_reg_scout
    ex3_dcblc_instr_reg_scin <= ex4_dcblc_instr_reg_scout
    ex4_dcblc_instr_reg_scin <= ex2_icblc_l2_instr_reg_scout
    ex2_icblc_l2_instr_reg_scin <= ex3_icblc_l2_instr_reg_scout
    ex3_icblc_l2_instr_reg_scin <= ex4_icblc_l2_instr_reg_scout
    ex4_icblc_l2_instr_reg_scin <= ex2_icbt_l2_instr_reg_scout
    ex2_icbt_l2_instr_reg_scin <= ex3_icbt_l2_instr_reg_scout
    ex3_icbt_l2_instr_reg_scin <= ex4_icbt_l2_instr_reg_scout
    ex4_icbt_l2_instr_reg_scin <= ex2_icbtls_l2_instr_reg_scout
    ex2_icbtls_l2_instr_reg_scin <= ex3_icbtls_l2_instr_reg_scout
    ex3_icbtls_l2_instr_reg_scin <= ex4_icbtls_l2_instr_reg_scout
    ex4_icbtls_l2_instr_reg_scin <= ex2_tlbsync_instr_reg_scout
    ex2_tlbsync_instr_reg_scin <= ex3_tlbsync_instr_reg_scout
    ex3_tlbsync_instr_reg_scin <= ex4_tlbsync_instr_reg_scout
    ex4_tlbsync_instr_reg_scin <= ex2_ldst_falign_reg_scout
    ex2_ldst_falign_reg_scin <= ex2_ldst_fexcpt_reg_scout
    ex2_ldst_fexcpt_reg_scin <= ex3_ldst_fexcpt_reg_scout
    ex3_ldst_fexcpt_reg_scin <= ex5_load_miss_reg_scout
    ex5_load_miss_reg_scin <= xudbg1_dir_reg_reg_scout[9]
    xudbg1_dir_reg_reg_scin <= cat(xudbg1_dir_reg_reg_scout[8..0], xudbg1_parity_reg_reg_scout[3])
    xudbg1_parity_reg_reg_scin <= cat(xudbg1_parity_reg_reg_scout[2..0], xudbg2_tag_reg_scout[29])
    xudbg2_tag_reg_scin <= cat(xudbg2_tag_reg_scout[28..0], stq4_dcarr_wren_reg_scout)
    stq4_dcarr_wren_reg_scin <= ex2_sgpr_instr_reg_scout
    ex2_sgpr_instr_reg_scin <= ex2_saxu_instr_reg_scout
    ex2_saxu_instr_reg_scin <= ex2_sdp_instr_reg_scout
    ex2_sdp_instr_reg_scin <= ex2_tgpr_instr_reg_scout
    ex2_tgpr_instr_reg_scin <= ex2_taxu_instr_reg_scout
    ex2_taxu_instr_reg_scin <= ex2_tdp_instr_reg_scout
    ex2_tdp_instr_reg_scin <= ex3_sgpr_instr_reg_scout
    ex3_sgpr_instr_reg_scin <= ex3_saxu_instr_reg_scout
    ex3_saxu_instr_reg_scin <= ex3_sdp_instr_reg_scout
    ex3_sdp_instr_reg_scin <= ex3_tgpr_instr_reg_scout
    ex3_tgpr_instr_reg_scin <= ex3_taxu_instr_reg_scout
    ex3_taxu_instr_reg_scin <= ex3_tdp_instr_reg_scout
    ex3_tdp_instr_reg_scin <= ex4_sgpr_instr_reg_scout
    ex4_sgpr_instr_reg_scin <= ex4_saxu_instr_reg_scout
    ex4_saxu_instr_reg_scin <= ex4_sdp_instr_reg_scout
    ex4_sdp_instr_reg_scin <= ex4_tgpr_instr_reg_scout
    ex4_tgpr_instr_reg_scin <= ex4_taxu_instr_reg_scout
    ex4_taxu_instr_reg_scin <= ex4_tdp_instr_reg_scout
    ex4_tdp_instr_reg_scin <= ex5_mftgpr_val_reg_scout
    ex5_mftgpr_val_reg_scin <= ex4_moveOp_val_reg_scout
    ex4_moveOp_val_reg_scin <= stq6_moveOp_val_reg_scout
    stq6_moveOp_val_reg_scin <= ex3_undef_touch_reg_scout
    ex3_undef_touch_reg_scin <= ex4_undef_touch_reg_scout
    ex4_undef_touch_reg_scin <= ex4_blkable_touch_reg_scout
    ex4_blkable_touch_reg_scin <= ex5_blk_touch_reg_scout
    ex5_blk_touch_reg_scin <= ex6_blk_touch_reg_scout
    ex6_blk_touch_reg_scin <= ex3_eff_addr_reg_scout[63]
    ex3_eff_addr_reg_scin <= cat(ex3_eff_addr_reg_scout[62..0], ex4_eff_addr_reg_scout[63])
    ex4_eff_addr_reg_scin <= cat(ex4_eff_addr_reg_scout[62..0], ex5_eff_addr_reg_scout[63])
    ex5_eff_addr_reg_scin <= cat(ex5_eff_addr_reg_scout[62..0], ex3_undef_lockset_reg_scout)
    ex3_undef_lockset_reg_scin <= ex4_undef_lockset_reg_scout
    ex4_undef_lockset_reg_scin <= ex5_unable_2lock_reg_scout
    ex5_unable_2lock_reg_scin <= ex6_stq5_unable_2lock_reg_scout
    ex6_stq5_unable_2lock_reg_scin <= ex5_dacrw_cmpr_reg_scout[3]
    ex5_dacrw_cmpr_reg_scin <= cat(ex5_dacrw_cmpr_reg_scout[2..0], ex6_dacrw_cmpr_reg_scout[3])
    ex6_dacrw_cmpr_reg_scin <= cat(ex6_dacrw_cmpr_reg_scout[2..0], ex3_stq_val_req_reg_scout)
    ex3_stq_val_req_reg_scin <= ex4_stq_val_req_reg_scout
    ex4_stq_val_req_reg_scin <= ex5_load_instr_reg_scout
    ex5_load_instr_reg_scin <= ex2_mword_instr_reg_scout
    ex2_mword_instr_reg_scin <= ex3_mword_instr_reg_scout
    ex3_mword_instr_reg_scin <= stq4_store_miss_reg_scout
    stq4_store_miss_reg_scin <= ex5_perf_dcbt_reg_scout
    ex5_perf_dcbt_reg_scin <= spr_ccr2_ap_reg_scout
    spr_ccr2_ap_reg_scin <= spr_ccr2_en_trace_reg_scout
    spr_ccr2_en_trace_reg_scin <= spr_ccr2_ucode_dis_reg_scout
    spr_ccr2_ucode_dis_reg_scin <= spr_ccr2_notlb_reg_scout
    spr_ccr2_notlb_reg_scin <= clkg_ctl_override_reg_scout
    clkg_ctl_override_reg_scin <= spr_xucr0_wlk_reg_scout
    spr_xucr0_wlk_reg_scin <= spr_xucr0_mbar_ack_reg_scout
    spr_xucr0_mbar_ack_reg_scin <= spr_xucr0_tlbsync_reg_scout
    spr_xucr0_tlbsync_reg_scin <= spr_xucr0_dcdis_reg_scout
    spr_xucr0_dcdis_reg_scin <= spr_xucr0_aflsta_reg_scout
    spr_xucr0_aflsta_reg_scin <= spr_xucr0_flsta_reg_scout
    spr_xucr0_flsta_reg_scin <= spr_xucr0_mddp_reg_scout
    spr_xucr0_mddp_reg_scin <= spr_xucr0_mdcp_reg_scout
    spr_xucr0_mdcp_reg_scin <= spr_xucr4_mmu_mchk_reg_scout
    spr_xucr4_mmu_mchk_reg_scin <= spr_xucr4_mddmh_reg_scout
    spr_xucr4_mddmh_reg_scin <= spr_xucr0_en_trace_um_reg_scout
    spr_xucr0_en_trace_um_reg_scin <= ex1_lsu_64bit_mode_reg_scout
    ex1_lsu_64bit_mode_reg_scin <= ex2_lsu_64bit_agen_reg_scout
    ex2_lsu_64bit_agen_reg_scin <= ex3_lsu_64bit_agen_reg_scout
    ex3_lsu_64bit_agen_reg_scin <= ex4_lsu_64bit_agen_reg_scout
    ex4_lsu_64bit_agen_reg_scin <= ex4_local_dcbf_reg_scout
    ex4_local_dcbf_reg_scin <= ex2_msgsnd_instr_reg_scout
    ex2_msgsnd_instr_reg_scin <= ex3_msgsnd_instr_reg_scout
    ex3_msgsnd_instr_reg_scin <= ex4_msgsnd_instr_reg_scout
    ex4_msgsnd_instr_reg_scin <= ex4_load_type_reg_scout
    ex4_load_type_reg_scin <= ex4_gath_load_reg_scout
    ex4_gath_load_reg_scin <= ex4_l2load_type_reg_scout
    ex4_l2load_type_reg_scin <= ex5_lq_wren_reg_scout
    ex5_lq_wren_reg_scin <= ex6_lq_wren_reg_scout
    ex6_lq_wren_reg_scin <= ex2_ldawx_instr_reg_scout
    ex2_ldawx_instr_reg_scin <= ex3_ldawx_instr_reg_scout
    ex3_ldawx_instr_reg_scin <= ex4_ldawx_instr_reg_scout
    ex4_ldawx_instr_reg_scin <= ex5_ldawx_instr_reg_scout
    ex5_ldawx_instr_reg_scin <= ex2_wclr_instr_reg_scout
    ex2_wclr_instr_reg_scin <= ex3_wclr_instr_reg_scout
    ex3_wclr_instr_reg_scin <= ex4_wclr_instr_reg_scout
    ex4_wclr_instr_reg_scin <= ex4_opsize_enc_reg_scout[2]
    ex4_opsize_enc_reg_scin <= cat(ex4_opsize_enc_reg_scout[1..0], ex5_opsize_enc_reg_scout[2])
    ex5_opsize_enc_reg_scin <= cat(ex5_opsize_enc_reg_scout[1..0], ex2_itag_reg_scout[6])
    ex2_itag_reg_scin <= cat(ex2_itag_reg_scout[5..0], ex3_itag_reg_scout[6])
    ex3_itag_reg_scin <= cat(ex3_itag_reg_scout[5..0], ex4_itag_reg_scout[6])
    ex4_itag_reg_scin <= cat(ex4_itag_reg_scout[5..0], ex5_itag_reg_scout[6])
    ex5_itag_reg_scin <= cat(ex5_itag_reg_scout[5..0], ex6_itag_reg_scout[6])
    ex6_itag_reg_scin <= cat(ex6_itag_reg_scout[5..0], ex5_drop_rel_reg_scout)
    ex5_drop_rel_reg_scin <= ex2_icswx_instr_reg_scout
    ex2_icswx_instr_reg_scin <= ex3_icswx_instr_reg_scout
    ex3_icswx_instr_reg_scin <= ex4_icswx_instr_reg_scout
    ex4_icswx_instr_reg_scin <= ex2_icswxdot_instr_reg_scout
    ex2_icswxdot_instr_reg_scin <= ex3_icswxdot_instr_reg_scout
    ex3_icswxdot_instr_reg_scin <= ex4_icswxdot_instr_reg_scout
    ex4_icswxdot_instr_reg_scin <= ex2_icswx_epid_reg_scout
    ex2_icswx_epid_reg_scin <= ex3_icswx_epid_reg_scout
    ex3_icswx_epid_reg_scin <= ex4_icswx_epid_reg_scout
    ex4_icswx_epid_reg_scin <= ex5_icswx_epid_reg_scout
    ex5_icswx_epid_reg_scin <= ex4_c_inh_drop_op_reg_scout
    ex4_c_inh_drop_op_reg_scin <= rel2_axu_wren_reg_scout
    rel2_axu_wren_reg_scin <= stq2_axu_val_reg_scout
    stq2_axu_val_reg_scin <= stq3_axu_val_reg_scout
    stq3_axu_val_reg_scin <= stq4_axu_val_reg_scout
    stq4_axu_val_reg_scin <= stq4_store_hit_reg_scout
    stq4_store_hit_reg_scin <= stq5_store_hit_reg_scout
    stq5_store_hit_reg_scin <= stq6_store_hit_reg_scout
    stq6_store_hit_reg_scin <= rel2_ta_gpr_reg_scout[8]
    rel2_ta_gpr_reg_scin <= cat(rel2_ta_gpr_reg_scout[7..0], rv1_binv_val_reg_scout)
    rv1_binv_val_reg_scin <= ex0_binv_val_reg_scout
    ex0_binv_val_reg_scin <= ex1_binv_val_reg_scout
    ex1_binv_val_reg_scin <= ex2_binv_val_reg_scout
    ex2_binv_val_reg_scin <= ex3_binv_val_reg_scout
    ex3_binv_val_reg_scin <= ex4_binv_val_reg_scout
    ex4_binv_val_reg_scin <= ex0_derat_snoop_val_reg_scout
    ex0_derat_snoop_val_reg_scin <= ex1_derat_snoop_val_reg_scout
    ex1_derat_snoop_val_reg_scin <= spr_msr_fp_reg_scout
    spr_msr_fp_reg_scin <= spr_msr_spv_reg_scout
    spr_msr_spv_reg_scin <= spr_msr_gs_reg_scout
    spr_msr_gs_reg_scin <= spr_msr_pr_reg_scout
    spr_msr_pr_reg_scin <= spr_msr_ds_reg_scout
    spr_msr_ds_reg_scin <= spr_msr_de_reg_scout
    spr_msr_de_reg_scin <= spr_dbcr0_idm_reg_scout
    spr_dbcr0_idm_reg_scin <= spr_epcr_duvd_reg_scout
    spr_epcr_duvd_reg_scin <= spr_lpidr_reg_scout[7]
    spr_lpidr_reg_scin <= cat(spr_lpidr_reg_scout[6..0], spr_pid_reg_spr_pid_reg_0_spr_pid_reg_scout[13])
    spr_pid_reg_spr_pid_reg_0_spr_pid_reg_scin <= cat(spr_pid_reg_spr_pid_reg_0_spr_pid_reg_scout[12..0], ex3_icswx_gs_reg_scout)
    spr_pid_q <= spr_pid_reg_spr_pid_reg_0_spr_pid_reg_dout
    ex3_icswx_gs_reg_scin <= ex3_icswx_pr_reg_scout
    ex3_icswx_pr_reg_scin <= ex4_icswx_ct_reg_scout[1]
    ex4_icswx_ct_val_reg_scin <= dbg_int_en_reg_scout
    ex4_icswx_ct_reg_scin <= cat(ex4_icswx_ct_reg_scout[0], ex4_icswx_ct_val_reg_scout)
    dbg_int_en_reg_scin <= ex5_ttype_reg_scout[5]
    ex5_ttype_reg_scin <= cat(ex5_ttype_reg_scout[4..0], ex4_wNComp_rcvd_reg_scout)
    ex4_wNComp_rcvd_reg_scin <= ex4_wNComp_reg_scout
    ex4_wNComp_reg_scin <= ex5_wNComp_reg_scout
    ex5_wNComp_reg_scin <= ex5_wNComp_cr_upd_reg_scout
    ex5_wNComp_cr_upd_reg_scin <= ex5_dvc_en_reg_scout[1]
    ex5_dvc_en_reg_scin <= cat(ex5_dvc_en_reg_scout[0], ex6_dvc_en_reg_scout[1])
    ex6_dvc_en_reg_scin <= cat(ex6_dvc_en_reg_scout[0], ex4_is_inval_op_reg_scout)
    ex4_is_inval_op_reg_scin <= ex4_l1_lock_set_reg_scout
    ex4_l1_lock_set_reg_scin <= ex5_l1_lock_set_reg_scout
    ex5_l1_lock_set_reg_scin <= ex4_lock_clr_reg_scout
    ex4_lock_clr_reg_scin <= ex5_lock_clr_reg_scout
    ex5_lock_clr_reg_scin <= ex2_sfx_val_reg_scout
    ex2_sfx_val_reg_scin <= ex3_sfx_val_reg_scout
    ex3_sfx_val_reg_scin <= ex4_sfx_val_reg_scout
    ex4_sfx_val_reg_scin <= ex2_ucode_val_reg_scout
    ex2_ucode_val_reg_scin <= ex3_ucode_val_reg_scout
    ex3_ucode_val_reg_scin <= ex4_ucode_val_reg_scout
    ex4_ucode_val_reg_scin <= ex2_ucode_cnt_reg_scout[2]
    ex2_ucode_cnt_reg_scin <= cat(ex2_ucode_cnt_reg_scout[1..0], ex3_ucode_cnt_reg_scout[2])
    ex3_ucode_cnt_reg_scin <= cat(ex3_ucode_cnt_reg_scout[1..0], ex2_ucode_op_reg_scout)
    ex2_ucode_op_reg_scin <= ex3_ucode_op_reg_scout
    ex3_ucode_op_reg_scin <= ex4_ucode_op_reg_scout
    ex4_ucode_op_reg_scin <= ex6_lq_comp_rpt_reg_scout
    ex6_lq_comp_rpt_reg_scin <= lq0_iu_execute_vld_reg_scout
    lq0_iu_execute_vld_reg_scin <= lq0_iu_itag_reg_scout[6]
    lq0_iu_itag_reg_scin <= cat(lq0_iu_itag_reg_scout[5..0], lq0_iu_flush2ucode_type_reg_scout)
    lq0_iu_flush2ucode_type_reg_scin <= lq0_iu_recirc_val_reg_scout
    lq0_iu_recirc_val_reg_scin <= lq0_iu_flush2ucode_reg_scout
    lq0_iu_flush2ucode_reg_scin <= lq0_iu_dear_val_reg_scout
    lq0_iu_dear_val_reg_scin <= lq0_iu_eff_addr_reg_scout[63]
    lq0_iu_eff_addr_reg_scin <= cat(lq0_iu_eff_addr_reg_scout[62..0], lq0_iu_n_flush_reg_scout)
    lq0_iu_n_flush_reg_scin <= lq0_iu_np1_flush_reg_scout
    lq0_iu_np1_flush_reg_scin <= lq0_iu_exception_val_reg_scout
    lq0_iu_exception_val_reg_scin <= lq0_iu_exception_reg_scout[5]
    lq0_iu_exception_reg_scin <= cat(lq0_iu_exception_reg_scout[4..0], lq0_iu_dacr_type_reg_scout)
    lq0_iu_dacr_type_reg_scin <= lq0_iu_dacrw_reg_scout[3]
    lq0_iu_dacrw_reg_scin <= cat(lq0_iu_dacrw_reg_scout[2..0], lq0_iu_instr_reg_scout[31])
    lq0_iu_instr_reg_scin <= cat(lq0_iu_instr_reg_scout[30..0], ex5_spec_load_miss_reg_scout)
    ex5_spec_load_miss_reg_scin <= ex5_spec_itag_vld_reg_scout
    ex5_spec_itag_vld_reg_scin <= ex5_spec_itag_reg_scout[6]
    ex5_spec_itag_reg_scin <= cat(ex5_spec_itag_reg_scout[5..0], ex5_spec_tid_reg_scout)
    ex5_spec_tid_reg_scin <= ex5_blk_pf_load_reg_scout
    ex5_blk_pf_load_reg_scin <= ex5_lq_wNComp_val_reg_scout
    ex5_lq_wNComp_val_reg_scin <= ex6_lq_wNComp_val_reg_scout
    ex6_lq_wNComp_val_reg_scin <= ex5_wNComp_ord_reg_scout
    ex5_wNComp_ord_reg_scin <= ex5_restart_val_reg_scout
    ex5_restart_val_reg_scin <= ex5_derat_restart_reg_scout
    ex5_derat_restart_reg_scin <= ex6_derat_restart_reg_scout
    ex6_derat_restart_reg_scin <= ex5_dir_restart_reg_scout
    ex5_dir_restart_reg_scin <= ex6_dir_restart_reg_scout
    ex6_dir_restart_reg_scin <= ex5_dec_restart_reg_scout
    ex5_dec_restart_reg_scin <= ex6_dec_restart_reg_scout
    ex6_dec_restart_reg_scin <= ex4_derat_itagHit_reg_scout
    ex4_derat_itagHit_reg_scin <= ex6_stq_restart_val_reg_scout
    ex6_stq_restart_val_reg_scin <= ex6_restart_val_reg_scout
    ex6_restart_val_reg_scin <= ex5_execute_vld_reg_scout
    ex5_execute_vld_reg_scin <= ex5_flush2ucode_type_reg_scout
    ex5_flush2ucode_type_reg_scin <= ex5_recirc_val_reg_scout
    ex5_recirc_val_reg_scin <= ex5_wchkall_cplt_reg_scout
    ex5_wchkall_cplt_reg_scin <= ex6_misalign_flush_reg_scout
    ex6_misalign_flush_reg_scin <= ldq_idle_reg_scout
    ldq_idle_reg_scin <= ex4_strg_gate_reg_scout
    ex4_strg_gate_reg_scin <= ex4_lswx_restart_reg_scout
    ex4_lswx_restart_reg_scin <= ex4_icswx_restart_reg_scout
    ex4_icswx_restart_reg_scin <= ex4_is_sync_reg_scout
    ex4_is_sync_reg_scin <= rel2_xu_wren_reg_scout
    rel2_xu_wren_reg_scin <= stq2_store_val_reg_scout
    stq2_store_val_reg_scin <= stq3_store_val_reg_scout
    stq3_store_val_reg_scin <= stq4_store_val_reg_scout
    stq4_store_val_reg_scin <= stq6_itag_reg_scout[6]
    stq6_itag_reg_scin <= cat(stq6_itag_reg_scout[5..0], stq6_tgpr_reg_scout[8])
    stq6_tgpr_reg_scin <= cat(stq6_tgpr_reg_scout[7..0], stq2_thrd_id_reg_scout)
    stq2_thrd_id_reg_scin <= stq3_thrd_id_reg_scout
    stq3_thrd_id_reg_scin <= stq4_thrd_id_reg_scout
    stq4_thrd_id_reg_scin <= stq5_thrd_id_reg_scout
    stq5_thrd_id_reg_scin <= stq6_thrd_id_reg_scout
    stq6_thrd_id_reg_scin <= stq7_thrd_id_reg_scout
    stq7_thrd_id_reg_scin <= stq8_thrd_id_reg_scout
    stq8_thrd_id_reg_scin <= stq2_mftgpr_val_reg_scout
    stq2_mftgpr_val_reg_scin <= stq3_mftgpr_val_reg_scout
    stq3_mftgpr_val_reg_scin <= stq4_mftgpr_val_reg_scout
    stq4_mftgpr_val_reg_scin <= stq5_mftgpr_val_reg_scout
    stq5_mftgpr_val_reg_scin <= stq6_mftgpr_val_reg_scout
    stq6_mftgpr_val_reg_scin <= stq7_mftgpr_val_reg_scout
    stq7_mftgpr_val_reg_scin <= stq8_mftgpr_val_reg_scout
    stq8_mftgpr_val_reg_scin <= stq2_mfdpf_val_reg_scout
    stq2_mfdpf_val_reg_scin <= stq3_mfdpf_val_reg_scout
    stq3_mfdpf_val_reg_scin <= stq4_mfdpf_val_reg_scout
    stq4_mfdpf_val_reg_scin <= stq5_mfdpf_val_reg_scout
    stq5_mfdpf_val_reg_scin <= stq2_mfdpa_val_reg_scout
    stq2_mfdpa_val_reg_scin <= stq3_mfdpa_val_reg_scout
    stq3_mfdpa_val_reg_scin <= stq4_mfdpa_val_reg_scout
    stq4_mfdpa_val_reg_scin <= stq5_mfdpa_val_reg_scout
    stq5_mfdpa_val_reg_scin <= stq6_mfdpa_val_reg_scout
    stq6_mfdpa_val_reg_scin <= stq2_ci_reg_scout
    stq2_ci_reg_scin <= stq3_ci_reg_scout
    stq3_ci_reg_scin <= stq2_resv_reg_scout
    stq2_resv_reg_scin <= stq3_resv_reg_scout
    stq3_resv_reg_scin <= stq2_wclr_val_reg_scout
    stq2_wclr_val_reg_scin <= stq3_wclr_val_reg_scout
    stq3_wclr_val_reg_scin <= stq4_wclr_val_reg_scout
    stq4_wclr_val_reg_scin <= stq2_wclr_all_set_reg_scout
    stq2_wclr_all_set_reg_scin <= stq3_wclr_all_set_reg_scout
    stq3_wclr_all_set_reg_scin <= stq4_wclr_all_set_reg_scout
    stq4_wclr_all_set_reg_scin <= stq2_epid_val_reg_scout
    stq2_epid_val_reg_scin <= stq4_rec_stcx_reg_scout
    stq4_rec_stcx_reg_scin <= stq3_icswx_data_reg_scout[24]
    stq3_icswx_data_reg_scin <= cat(stq3_icswx_data_reg_scout[23..0], ex2_cr_fld_reg_scout[4])
    ex2_cr_fld_reg_scin <= cat(ex2_cr_fld_reg_scout[3..0], ex3_cr_fld_reg_scout[4])
    ex3_cr_fld_reg_scin <= cat(ex3_cr_fld_reg_scout[3..0], ex4_cr_fld_reg_scout[4])
    ex4_cr_fld_reg_scin <= cat(ex4_cr_fld_reg_scout[3..0], ex5_cr_fld_reg_scout[4])
    ex5_cr_fld_reg_scin <= cat(ex5_cr_fld_reg_scout[3..0], dir_arr_rd_val_reg_scout)
    dir_arr_rd_val_reg_scin <= dir_arr_rd_tid_reg_scout
    dir_arr_rd_tid_reg_scin <= dir_arr_rd_rv1_val_reg_scout
    dir_arr_rd_rv1_val_reg_scin <= dir_arr_rd_ex0_done_reg_scout
    dir_arr_rd_ex0_done_reg_scin <= dir_arr_rd_ex1_done_reg_scout
    dir_arr_rd_ex1_done_reg_scin <= dir_arr_rd_ex2_done_reg_scout
    dir_arr_rd_ex2_done_reg_scin <= dir_arr_rd_ex3_done_reg_scout
    dir_arr_rd_ex3_done_reg_scin <= dir_arr_rd_ex4_done_reg_scout
    dir_arr_rd_ex4_done_reg_scin <= dir_arr_rd_ex5_done_reg_scout
    dir_arr_rd_ex5_done_reg_scin <= dir_arr_rd_ex6_done_reg_scout
    dir_arr_rd_ex6_done_reg_scin <= pc_lq_ram_active_reg_scout
    pc_lq_ram_active_reg_scin <= lq_pc_ram_data_val_reg_scout
    lq_pc_ram_data_val_reg_scin <= ex1_stg_act_reg_scout
    ex1_stg_act_reg_scin <= ex2_stg_act_reg_scout
    ex2_stg_act_reg_scin <= ex3_stg_act_reg_scout
    ex3_stg_act_reg_scin <= ex4_stg_act_reg_scout
    ex4_stg_act_reg_scin <= ex5_stg_act_reg_scout
    ex5_stg_act_reg_scin <= ex6_stg_act_reg_scout
    ex6_stg_act_reg_scin <= binv2_stg_act_reg_scout
    binv2_stg_act_reg_scin <= binv3_stg_act_reg_scout
    binv3_stg_act_reg_scin <= binv4_stg_act_reg_scout
    binv4_stg_act_reg_scin <= binv5_stg_act_reg_scout
    binv5_stg_act_reg_scin <= binv6_stg_act_reg_scout
    binv6_stg_act_reg_scin <= stq2_stg_act_reg_scout
    stq2_stg_act_reg_scin <= stq3_stg_act_reg_scout
    stq3_stg_act_reg_scin <= stq4_stg_act_reg_scout
    stq4_stg_act_reg_scin <= stq5_stg_act_reg_scout
    stq5_stg_act_reg_scin <= scan_in
    ex5_eff_addr_d_31_0 <= ex4_eff_addr_q[31..0]
    ex5_eff_addr_d_63_32 <= (ex4_eff_addr_q[63..32] & ex4_lsu_64bit_agen_q.replicate(32))
    ex5_eff_addr_d <= cat(ex5_eff_addr_d_63_32, ex5_eff_addr_d_31_0)
    ex4_icswx_ct_d_0_0 <= (ex3_icswx_ct_0_0 | ((~ex3_icswx_pr_q) & (~ex3_icswx_gs_q)))
    ex4_icswx_ct_d_1_1 <= (ex3_icswx_ct_1_1 | ((~ex3_icswx_pr_q) & (~ex3_icswx_gs_q)))
    ex4_icswx_ct_d <= cat(ex4_icswx_ct_d_1_1, ex4_icswx_ct_d_0_0)
    ex3_icswx_ct_0_0 <= case_expr(lsq_ctl_ex3_le_ct, {
      32 => ex3_cop_ct[31],
      33 => ex3_cop_ct[30],
      34 => ex3_cop_ct[29],
      35 => ex3_cop_ct[28],
      36 => ex3_cop_ct[27],
      37 => ex3_cop_ct[26],
      38 => ex3_cop_ct[25],
      39 => ex3_cop_ct[24],
      40 => ex3_cop_ct[23],
      41 => ex3_cop_ct[22],
      42 => ex3_cop_ct[21],
      43 => ex3_cop_ct[20],
      44 => ex3_cop_ct[19],
      45 => ex3_cop_ct[18],
      46 => ex3_cop_ct[17],
      47 => ex3_cop_ct[16],
      48 => ex3_cop_ct[15],
      49 => ex3_cop_ct[14],
      50 => ex3_cop_ct[13],
      51 => ex3_cop_ct[12],
      52 => ex3_cop_ct[11],
      53 => ex3_cop_ct[10],
      54 => ex3_cop_ct[9],
      55 => ex3_cop_ct[8],
      56 => ex3_cop_ct[7],
      57 => ex3_cop_ct[6],
      58 => ex3_cop_ct[5],
      59 => ex3_cop_ct[4],
      60 => ex3_cop_ct[3],
      61 => ex3_cop_ct[2],
      62 => ex3_cop_ct[1],
      63 => ex3_cop_ct[0]
    }, default: lit(0, width: 1), width: 1)
    ex3_icswx_ct_1_1 <= case_expr(lsq_ctl_ex3_be_ct, {
      32 => ex3_cop_ct[31],
      33 => ex3_cop_ct[30],
      34 => ex3_cop_ct[29],
      35 => ex3_cop_ct[28],
      36 => ex3_cop_ct[27],
      37 => ex3_cop_ct[26],
      38 => ex3_cop_ct[25],
      39 => ex3_cop_ct[24],
      40 => ex3_cop_ct[23],
      41 => ex3_cop_ct[22],
      42 => ex3_cop_ct[21],
      43 => ex3_cop_ct[20],
      44 => ex3_cop_ct[19],
      45 => ex3_cop_ct[18],
      46 => ex3_cop_ct[17],
      47 => ex3_cop_ct[16],
      48 => ex3_cop_ct[15],
      49 => ex3_cop_ct[14],
      50 => ex3_cop_ct[13],
      51 => ex3_cop_ct[12],
      52 => ex3_cop_ct[11],
      53 => ex3_cop_ct[10],
      54 => ex3_cop_ct[9],
      55 => ex3_cop_ct[8],
      56 => ex3_cop_ct[7],
      57 => ex3_cop_ct[6],
      58 => ex3_cop_ct[5],
      59 => ex3_cop_ct[4],
      60 => ex3_cop_ct[3],
      61 => ex3_cop_ct[2],
      62 => ex3_cop_ct[1],
      63 => ex3_cop_ct[0]
    }, default: lit(0, width: 1), width: 1)
    ex3_icswx_ct <= cat(ex3_icswx_ct_1_1, ex3_icswx_ct_0_0)
    stq2_icswx_epid_21_0 <= stq2_epsc[21..0]
    stq2_icswx_epid_24_22 <= cat((~stq2_epsc[22]), stq2_epsc[24], stq2_epsc[23])
    stq2_icswx_epid <= cat(stq2_icswx_epid_24_22, stq2_icswx_epid_21_0)
    stq2_icswx_nepid_21_0 <= cat(spr_lpidr_q, stq2_pid)
    stq2_icswx_nepid_24_22 <= cat(
      (~reduce_or((spr_msr_gs_q & stq2_thrd_id_q))), reduce_or((spr_msr_pr_q & stq2_thrd_id_q)),
      reduce_or((spr_msr_ds_q & stq2_thrd_id_q))
    )
    stq2_icswx_nepid <= cat(stq2_icswx_nepid_24_22, stq2_icswx_nepid_21_0)
    ex5_cr_wd_0_0 <= reduce_or((xer_lq_cp_rd_so_q & ex5_thrd_id_q))
    ex5_cr_wd <= cat(lit(0, width: 1), lit(0, width: 1), dir_dcc_ex5_cr_rslt, ex5_cr_wd_0_0)
    op_sel_8_8 <= ex3_opsize[3]
    op_sel_9_9 <= ex3_opsize[3]
    op_sel_10_10 <= ex3_opsize[3]
    op_sel_11_11 <= ex3_opsize[3]
    op_sel_12_12 <= (ex3_opsize[3] | ex3_opsize[2])
    op_sel_13_13 <= (ex3_opsize[3] | ex3_opsize[2])
    op_sel_14_14 <= ((ex3_opsize[3] | ex3_opsize[2]) | ex3_opsize[1])
    op_sel_15_15 <= (((ex3_opsize[3] | ex3_opsize[2]) | ex3_opsize[1]) | ex3_opsize[0])
    op_sel <= cat(
      op_sel_15_15, op_sel_14_14, op_sel_13_13, op_sel_12_12, op_sel_11_11, op_sel_10_10, op_sel_9_9,
      op_sel_8_8, lit(0, width: 8)
    )
    byte_en_0_0 <= (ex3_opsize[4] | be3210_en[0])
    byte_en_1_1 <= (ex3_opsize[4] | be3210_en[1])
    byte_en_2_2 <= (ex3_opsize[4] | be3210_en[2])
    byte_en_3_3 <= (ex3_opsize[4] | be3210_en[3])
    byte_en_4_4 <= (ex3_opsize[4] | be3210_en[4])
    byte_en_5_5 <= (ex3_opsize[4] | be3210_en[5])
    byte_en_6_6 <= (ex3_opsize[4] | be3210_en[6])
    byte_en_7_7 <= (ex3_opsize[4] | be3210_en[7])
    byte_en_8_8 <= (ex3_opsize[4] | be3210_en[8])
    byte_en_9_9 <= (ex3_opsize[4] | be3210_en[9])
    byte_en_10_10 <= (ex3_opsize[4] | be3210_en[10])
    byte_en_11_11 <= (ex3_opsize[4] | be3210_en[11])
    byte_en_12_12 <= (ex3_opsize[4] | be3210_en[12])
    byte_en_13_13 <= (ex3_opsize[4] | be3210_en[13])
    byte_en_14_14 <= (ex3_opsize[4] | be3210_en[14])
    byte_en_15_15 <= (ex3_opsize[4] | be3210_en[15])
    byte_en <= cat(
      byte_en_15_15, byte_en_14_14, byte_en_13_13, byte_en_12_12, byte_en_11_11, byte_en_10_10,
      byte_en_9_9, byte_en_8_8, byte_en_7_7, byte_en_6_6, byte_en_5_5, byte_en_4_4, byte_en_3_3,
      byte_en_2_2, byte_en_1_1, byte_en_0_0
    )
    dcc_spr_spr_xudbg1_watch_3_3 <= xudbg1_dir_reg_q[7]
    dcc_spr_spr_xudbg1_watch <= cat(dcc_spr_spr_xudbg1_watch_3_3, lit(0, width: 1), lit(0, width: 1), lit(0, width: 1))
    dcc_spr_spr_xudbg2_tag <= cat(lit(0, width: 1), xudbg2_tag_q)
    sov <= cat(
      iu_lq_recirc_val_reg_scout,
      iu_lq_cp_next_itag_tid_iu_lq_cp_next_itag_tid_0_iu_lq_cp_next_itag_reg_scout,
      iu_lq_cp_flush_reg_scout, xer_lq_cp_rd_so_reg_scout, ex0_i0_vld_reg_scout,
      ex0_i0_ucode_preissue_reg_scout, ex0_i0_2ucode_reg_scout, ex0_i0_ucode_cnt_reg_scout,
      ex0_i1_vld_reg_scout, ex0_i1_ucode_preissue_reg_scout, ex0_i1_2ucode_reg_scout,
      ex0_i1_ucode_cnt_reg_scout, ex2_optype1_reg_scout, ex2_optype2_reg_scout, ex2_optype4_reg_scout,
      ex2_optype8_reg_scout, ex2_optype16_reg_scout, ex3_optype1_reg_scout, ex3_optype2_reg_scout,
      ex3_optype4_reg_scout, ex3_optype8_reg_scout, ex3_optype16_reg_scout, ex3_dacr_type_reg_scout,
      ex4_dacr_type_reg_scout, ex5_dacr_type_reg_scout, ex2_cache_acc_reg_scout,
      ex3_cache_acc_reg_scout, ex4_cache_acc_reg_scout, ex5_cache_acc_reg_scout,
      ex6_cache_acc_reg_scout, ex2_thrd_id_reg_scout, ex3_thrd_id_reg_scout, ex4_thrd_id_reg_scout,
      ex5_thrd_id_reg_scout, ex6_thrd_id_reg_scout, ex2_instr_reg_scout, ex3_instr_reg_scout,
      ex4_instr_reg_scout, ex5_instr_reg_scout, ex2_target_gpr_reg_scout, ex3_target_gpr_reg_scout,
      ex4_target_gpr_reg_scout, ex5_target_gpr_reg_scout, ex2_dcbt_instr_reg_scout,
      ex3_dcbt_instr_reg_scout, ex4_dcbt_instr_reg_scout, ex2_pfetch_val_reg_scout,
      ex3_pfetch_val_reg_scout, ex4_pfetch_val_reg_scout, ex5_pfetch_val_reg_scout,
      ex6_pfetch_val_reg_scout, ex2_dcbtst_instr_reg_scout, ex3_dcbtst_instr_reg_scout,
      ex4_dcbtst_instr_reg_scout, ex2_wchk_instr_reg_scout, ex3_wchk_instr_reg_scout,
      ex4_wchk_instr_reg_scout, ex2_dcbst_instr_reg_scout, ex3_dcbst_instr_reg_scout,
      ex4_dcbst_instr_reg_scout, ex2_dcbf_instr_reg_scout, ex3_dcbf_instr_reg_scout,
      ex4_dcbf_instr_reg_scout, ex2_mtspr_trace_reg_scout, ex3_mtspr_trace_reg_scout,
      ex4_mtspr_trace_reg_scout, ex2_sync_instr_reg_scout, ex3_sync_instr_reg_scout,
      ex4_sync_instr_reg_scout, ex2_l_fld_reg_scout, ex3_l_fld_reg_scout, ex4_l_fld_reg_scout,
      ex5_l_fld_reg_scout, ex2_dcbi_instr_reg_scout, ex3_dcbi_instr_reg_scout,
      ex4_dcbi_instr_reg_scout, ex2_dcbz_instr_reg_scout, ex3_dcbz_instr_reg_scout,
      ex4_dcbz_instr_reg_scout, ex2_icbi_instr_reg_scout, ex3_icbi_instr_reg_scout,
      ex4_icbi_instr_reg_scout, ex2_mbar_instr_reg_scout, ex3_mbar_instr_reg_scout,
      ex4_mbar_instr_reg_scout, ex2_makeitso_instr_reg_scout, ex3_makeitso_instr_reg_scout,
      ex4_makeitso_instr_reg_scout, ex2_dci_instr_reg_scout, ex3_dci_instr_reg_scout,
      ex4_dci_instr_reg_scout, ex2_ici_instr_reg_scout, ex3_ici_instr_reg_scout,
      ex4_ici_instr_reg_scout, ex2_algebraic_reg_scout, ex3_algebraic_reg_scout,
      ex2_strg_index_reg_scout, ex3_strg_index_reg_scout, ex4_strg_index_reg_scout,
      ex2_resv_instr_reg_scout, ex3_resv_instr_reg_scout, ex4_resv_instr_reg_scout,
      ex2_mutex_hint_reg_scout, ex3_mutex_hint_reg_scout, ex4_mutex_hint_reg_scout,
      ex2_load_instr_reg_scout, ex3_load_instr_reg_scout, ex4_load_instr_reg_scout,
      ex2_store_instr_reg_scout, ex3_store_instr_reg_scout, ex4_store_instr_reg_scout,
      ex4_le_mode_reg_scout, ex5_wimge_i_bits_reg_scout, ex2_axu_op_val_reg_scout,
      ex3_axu_op_val_reg_scout, ex4_axu_op_val_reg_scout, ex5_axu_op_val_reg_scout,
      ex2_upd_form_reg_scout, ex3_upd_form_reg_scout, ex2_axu_instr_type_reg_scout,
      ex3_axu_instr_type_reg_scout, ex5_load_hit_reg_scout, ex6_load_hit_reg_scout,
      ex5_usr_bits_reg_scout, ex5_classid_reg_scout, ex5_derat_setHold_reg_scout,
      ex5_axu_wren_reg_scout, ex6_axu_wren_reg_scout, ex5_lq_ta_gpr_reg_scout,
      ex6_lq_ta_gpr_reg_scout, ex5_load_le_reg_scout, ex2_th_fld_c_reg_scout, ex3_th_fld_c_reg_scout,
      ex4_th_fld_c_reg_scout, ex2_th_fld_l2_reg_scout, ex3_th_fld_l2_reg_scout,
      ex4_th_fld_l2_reg_scout, ex2_dcbtls_instr_reg_scout, ex3_dcbtls_instr_reg_scout,
      ex4_dcbtls_instr_reg_scout, ex2_dcbtstls_instr_reg_scout, ex3_dcbtstls_instr_reg_scout,
      ex4_dcbtstls_instr_reg_scout, ex2_dcblc_instr_reg_scout, ex3_dcblc_instr_reg_scout,
      ex4_dcblc_instr_reg_scout, ex2_icblc_l2_instr_reg_scout, ex3_icblc_l2_instr_reg_scout,
      ex4_icblc_l2_instr_reg_scout, ex2_icbt_l2_instr_reg_scout, ex3_icbt_l2_instr_reg_scout,
      ex4_icbt_l2_instr_reg_scout, ex2_icbtls_l2_instr_reg_scout, ex3_icbtls_l2_instr_reg_scout,
      ex4_icbtls_l2_instr_reg_scout, ex2_tlbsync_instr_reg_scout, ex3_tlbsync_instr_reg_scout,
      ex4_tlbsync_instr_reg_scout, ex2_ldst_falign_reg_scout, ex2_ldst_fexcpt_reg_scout,
      ex3_ldst_fexcpt_reg_scout, ex5_load_miss_reg_scout, xudbg1_dir_reg_reg_scout,
      xudbg1_parity_reg_reg_scout, xudbg2_tag_reg_scout, stq4_dcarr_wren_reg_scout,
      ex2_sgpr_instr_reg_scout, ex2_saxu_instr_reg_scout, ex2_sdp_instr_reg_scout,
      ex2_tgpr_instr_reg_scout, ex2_taxu_instr_reg_scout, ex2_tdp_instr_reg_scout,
      ex3_sgpr_instr_reg_scout, ex3_saxu_instr_reg_scout, ex3_sdp_instr_reg_scout,
      ex3_tgpr_instr_reg_scout, ex3_taxu_instr_reg_scout, ex3_tdp_instr_reg_scout,
      ex4_sgpr_instr_reg_scout, ex4_saxu_instr_reg_scout, ex4_sdp_instr_reg_scout,
      ex4_tgpr_instr_reg_scout, ex4_taxu_instr_reg_scout, ex4_tdp_instr_reg_scout,
      ex5_mftgpr_val_reg_scout, ex4_moveOp_val_reg_scout, stq6_moveOp_val_reg_scout,
      ex3_undef_touch_reg_scout, ex4_undef_touch_reg_scout, ex4_blkable_touch_reg_scout,
      ex5_blk_touch_reg_scout, ex6_blk_touch_reg_scout, ex3_eff_addr_reg_scout,
      ex4_eff_addr_reg_scout, ex5_eff_addr_reg_scout, ex3_undef_lockset_reg_scout,
      ex4_undef_lockset_reg_scout, ex5_unable_2lock_reg_scout, ex6_stq5_unable_2lock_reg_scout,
      ex5_dacrw_cmpr_reg_scout, ex6_dacrw_cmpr_reg_scout, ex3_stq_val_req_reg_scout,
      ex4_stq_val_req_reg_scout, ex5_load_instr_reg_scout, ex2_mword_instr_reg_scout,
      ex3_mword_instr_reg_scout, stq4_store_miss_reg_scout, ex5_perf_dcbt_reg_scout,
      spr_ccr2_ap_reg_scout, spr_ccr2_en_trace_reg_scout, spr_ccr2_ucode_dis_reg_scout,
      spr_ccr2_notlb_reg_scout, clkg_ctl_override_reg_scout, spr_xucr0_wlk_reg_scout,
      spr_xucr0_mbar_ack_reg_scout, spr_xucr0_tlbsync_reg_scout, spr_xucr0_dcdis_reg_scout,
      spr_xucr0_aflsta_reg_scout, spr_xucr0_flsta_reg_scout, spr_xucr0_mddp_reg_scout,
      spr_xucr0_mdcp_reg_scout, spr_xucr4_mmu_mchk_reg_scout, spr_xucr4_mddmh_reg_scout,
      spr_xucr0_en_trace_um_reg_scout, ex1_lsu_64bit_mode_reg_scout, ex2_lsu_64bit_agen_reg_scout,
      ex3_lsu_64bit_agen_reg_scout, ex4_lsu_64bit_agen_reg_scout, ex4_local_dcbf_reg_scout,
      ex2_msgsnd_instr_reg_scout, ex3_msgsnd_instr_reg_scout, ex4_msgsnd_instr_reg_scout,
      ex4_load_type_reg_scout, ex4_gath_load_reg_scout, ex4_l2load_type_reg_scout,
      ex5_lq_wren_reg_scout, ex6_lq_wren_reg_scout, ex2_ldawx_instr_reg_scout,
      ex3_ldawx_instr_reg_scout, ex4_ldawx_instr_reg_scout, ex5_ldawx_instr_reg_scout,
      ex2_wclr_instr_reg_scout, ex3_wclr_instr_reg_scout, ex4_wclr_instr_reg_scout,
      ex4_opsize_enc_reg_scout, ex5_opsize_enc_reg_scout, ex2_itag_reg_scout, ex3_itag_reg_scout,
      ex4_itag_reg_scout, ex5_itag_reg_scout, ex6_itag_reg_scout, ex5_drop_rel_reg_scout,
      ex2_icswx_instr_reg_scout, ex3_icswx_instr_reg_scout, ex4_icswx_instr_reg_scout,
      ex2_icswxdot_instr_reg_scout, ex3_icswxdot_instr_reg_scout, ex4_icswxdot_instr_reg_scout,
      ex2_icswx_epid_reg_scout, ex3_icswx_epid_reg_scout, ex4_icswx_epid_reg_scout,
      ex5_icswx_epid_reg_scout, ex4_c_inh_drop_op_reg_scout, rel2_axu_wren_reg_scout,
      stq2_axu_val_reg_scout, stq3_axu_val_reg_scout, stq4_axu_val_reg_scout,
      stq4_store_hit_reg_scout, stq5_store_hit_reg_scout, stq6_store_hit_reg_scout,
      rel2_ta_gpr_reg_scout, rv1_binv_val_reg_scout, ex0_binv_val_reg_scout, ex1_binv_val_reg_scout,
      ex2_binv_val_reg_scout, ex3_binv_val_reg_scout, ex4_binv_val_reg_scout,
      ex0_derat_snoop_val_reg_scout, ex1_derat_snoop_val_reg_scout, spr_msr_fp_reg_scout,
      spr_msr_spv_reg_scout, spr_msr_gs_reg_scout, spr_msr_pr_reg_scout, spr_msr_ds_reg_scout,
      spr_msr_de_reg_scout, spr_dbcr0_idm_reg_scout, spr_epcr_duvd_reg_scout, spr_lpidr_reg_scout,
      spr_pid_reg_spr_pid_reg_0_spr_pid_reg_scout, ex3_icswx_gs_reg_scout, ex3_icswx_pr_reg_scout,
      ex4_icswx_ct_reg_scout, ex4_icswx_ct_val_reg_scout, dbg_int_en_reg_scout, ex5_ttype_reg_scout,
      ex4_wNComp_rcvd_reg_scout, ex4_wNComp_reg_scout, ex5_wNComp_reg_scout,
      ex5_wNComp_cr_upd_reg_scout, ex5_dvc_en_reg_scout, ex6_dvc_en_reg_scout,
      ex4_is_inval_op_reg_scout, ex4_l1_lock_set_reg_scout, ex5_l1_lock_set_reg_scout,
      ex4_lock_clr_reg_scout, ex5_lock_clr_reg_scout, ex2_sfx_val_reg_scout, ex3_sfx_val_reg_scout,
      ex4_sfx_val_reg_scout, ex2_ucode_val_reg_scout, ex3_ucode_val_reg_scout,
      ex4_ucode_val_reg_scout, ex2_ucode_cnt_reg_scout, ex3_ucode_cnt_reg_scout,
      ex2_ucode_op_reg_scout, ex3_ucode_op_reg_scout, ex4_ucode_op_reg_scout,
      ex6_lq_comp_rpt_reg_scout, lq0_iu_execute_vld_reg_scout, lq0_iu_itag_reg_scout,
      lq0_iu_flush2ucode_type_reg_scout, lq0_iu_recirc_val_reg_scout, lq0_iu_flush2ucode_reg_scout,
      lq0_iu_dear_val_reg_scout, lq0_iu_eff_addr_reg_scout, lq0_iu_n_flush_reg_scout,
      lq0_iu_np1_flush_reg_scout, lq0_iu_exception_val_reg_scout, lq0_iu_exception_reg_scout,
      lq0_iu_dacr_type_reg_scout, lq0_iu_dacrw_reg_scout, lq0_iu_instr_reg_scout,
      ex5_spec_load_miss_reg_scout, ex5_spec_itag_vld_reg_scout, ex5_spec_itag_reg_scout,
      ex5_spec_tid_reg_scout, ex5_blk_pf_load_reg_scout, ex5_lq_wNComp_val_reg_scout,
      ex6_lq_wNComp_val_reg_scout, ex5_wNComp_ord_reg_scout, ex5_restart_val_reg_scout,
      ex5_derat_restart_reg_scout, ex6_derat_restart_reg_scout, ex5_dir_restart_reg_scout,
      ex6_dir_restart_reg_scout, ex5_dec_restart_reg_scout, ex6_dec_restart_reg_scout,
      ex4_derat_itagHit_reg_scout, ex6_stq_restart_val_reg_scout, ex6_restart_val_reg_scout,
      ex5_execute_vld_reg_scout, ex5_flush2ucode_type_reg_scout, ex5_recirc_val_reg_scout,
      ex5_wchkall_cplt_reg_scout, ex6_misalign_flush_reg_scout, ldq_idle_reg_scout,
      ex4_strg_gate_reg_scout, ex4_lswx_restart_reg_scout, ex4_icswx_restart_reg_scout,
      ex4_is_sync_reg_scout, rel2_xu_wren_reg_scout, stq2_store_val_reg_scout,
      stq3_store_val_reg_scout, stq4_store_val_reg_scout, stq6_itag_reg_scout, stq6_tgpr_reg_scout,
      stq2_thrd_id_reg_scout, stq3_thrd_id_reg_scout, stq4_thrd_id_reg_scout, stq5_thrd_id_reg_scout,
      stq6_thrd_id_reg_scout, stq7_thrd_id_reg_scout, stq8_thrd_id_reg_scout,
      stq2_mftgpr_val_reg_scout, stq3_mftgpr_val_reg_scout, stq4_mftgpr_val_reg_scout,
      stq5_mftgpr_val_reg_scout, stq6_mftgpr_val_reg_scout, stq7_mftgpr_val_reg_scout,
      stq8_mftgpr_val_reg_scout, stq2_mfdpf_val_reg_scout, stq3_mfdpf_val_reg_scout,
      stq4_mfdpf_val_reg_scout, stq5_mfdpf_val_reg_scout, stq2_mfdpa_val_reg_scout,
      stq3_mfdpa_val_reg_scout, stq4_mfdpa_val_reg_scout, stq5_mfdpa_val_reg_scout,
      stq6_mfdpa_val_reg_scout, stq2_ci_reg_scout, stq3_ci_reg_scout, stq2_resv_reg_scout,
      stq3_resv_reg_scout, stq2_wclr_val_reg_scout, stq3_wclr_val_reg_scout, stq4_wclr_val_reg_scout,
      stq2_wclr_all_set_reg_scout, stq3_wclr_all_set_reg_scout, stq4_wclr_all_set_reg_scout,
      stq2_epid_val_reg_scout, stq4_rec_stcx_reg_scout, stq3_icswx_data_reg_scout,
      ex2_cr_fld_reg_scout, ex3_cr_fld_reg_scout, ex4_cr_fld_reg_scout, ex5_cr_fld_reg_scout,
      dir_arr_rd_val_reg_scout, dir_arr_rd_tid_reg_scout, dir_arr_rd_rv1_val_reg_scout,
      dir_arr_rd_ex0_done_reg_scout, dir_arr_rd_ex1_done_reg_scout, dir_arr_rd_ex2_done_reg_scout,
      dir_arr_rd_ex3_done_reg_scout, dir_arr_rd_ex4_done_reg_scout, dir_arr_rd_ex5_done_reg_scout,
      dir_arr_rd_ex6_done_reg_scout, pc_lq_ram_active_reg_scout, lq_pc_ram_data_val_reg_scout,
      ex1_stg_act_reg_scout, ex2_stg_act_reg_scout, ex3_stg_act_reg_scout, ex4_stg_act_reg_scout,
      ex5_stg_act_reg_scout, ex6_stg_act_reg_scout, binv2_stg_act_reg_scout, binv3_stg_act_reg_scout,
      binv4_stg_act_reg_scout, binv5_stg_act_reg_scout, binv6_stg_act_reg_scout,
      stq2_stg_act_reg_scout, stq3_stg_act_reg_scout, stq4_stg_act_reg_scout, stq5_stg_act_reg_scout
    )
  end
end
