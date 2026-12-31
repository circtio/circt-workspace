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
# //  Description:  XU LSU L2 Command Queue
# //
# //*****************************************************************************

# dev/verilog/work/lq_lsq.v:37 (fixed configuration)
class LqLsq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_lsq"
  end

  input :rv_lq_rv1_i0_vld
  input :rv_lq_rv1_i0_ucode_preissue
  input :rv_lq_rv1_i0_s3_t, width: 3
  input :rv_lq_rv1_i0_isLoad
  input :rv_lq_rv1_i0_isStore
  input :rv_lq_rv1_i0_itag, width: 7
  input :rv_lq_rv1_i0_rte_lq
  input :rv_lq_rv1_i0_rte_sq
  input :rv_lq_rv1_i1_vld
  input :rv_lq_rv1_i1_ucode_preissue
  input :rv_lq_rv1_i1_s3_t, width: 3
  input :rv_lq_rv1_i1_isLoad
  input :rv_lq_rv1_i1_isStore
  input :rv_lq_rv1_i1_itag, width: 7
  input :rv_lq_rv1_i1_rte_lq
  input :rv_lq_rv1_i1_rte_sq
  input :xu1_lq_ex2_stq_val
  input :xu1_lq_ex2_stq_itag, width: 7
  input :xu1_lq_ex2_stq_dvc1_cmp, width: 8
  input :xu1_lq_ex2_stq_dvc2_cmp, width: 8
  input :ctl_lsq_ex4_xu1_data, width: 64
  input :xu1_lq_ex3_illeg_lswx
  input :xu1_lq_ex3_strg_noop
  input :xu_lq_axu_ex_stq_val
  input :xu_lq_axu_ex_stq_itag, width: 7
  input :xu_lq_axu_exp1_stq_data, width: 64
  input :rv_lq_vld
  input :rv_lq_isLoad
  input :rv_lq_rvs_empty
  input :ctl_lsq_rv1_dir_rd_val
  input :ctl_lsq_ex2_streq_val
  input :ctl_lsq_ex2_itag, width: 7
  input :ctl_lsq_ex2_thrd_id
  input :ctl_lsq_ex3_ldreq_val
  input :ctl_lsq_ex3_wchkall_val
  input :ctl_lsq_ex3_pfetch_val
  input :ctl_lsq_ex3_byte_en, width: 16
  input :ctl_lsq_ex3_p_addr, width: 6
  input :ctl_lsq_ex3_thrd_id
  input :ctl_lsq_ex3_algebraic
  input :ctl_lsq_ex3_opsize, width: 3
  input :ctl_lsq_ex4_ldreq_val
  input :ctl_lsq_ex4_binvreq_val
  input :ctl_lsq_ex4_streq_val
  input :ctl_lsq_ex4_othreq_val
  input :ctl_lsq_ex4_p_addr, width: 36
  input :ctl_lsq_ex4_dReq_val
  input :ctl_lsq_ex4_gath_load
  input :ctl_lsq_ex4_send_l2
  input :ctl_lsq_ex4_has_data
  input :ctl_lsq_ex4_cline_chk
  input :ctl_lsq_ex4_wimge, width: 5
  input :ctl_lsq_ex4_byte_swap
  input :ctl_lsq_ex4_is_sync
  input :ctl_lsq_ex4_all_thrd_chk
  input :ctl_lsq_ex4_is_icbi
  input :ctl_lsq_ex4_watch_clr
  input :ctl_lsq_ex4_watch_clr_all
  input :ctl_lsq_ex4_mtspr_trace
  input :ctl_lsq_ex4_is_resv
  input :ctl_lsq_ex4_is_mfgpr
  input :ctl_lsq_ex4_is_icswxr
  input :ctl_lsq_ex4_is_store
  input :ctl_lsq_ex4_is_inval_op
  input :ctl_lsq_ex4_is_cinval
  input :ctl_lsq_ex5_lock_clr
  input :ctl_lsq_ex5_lock_set
  input :ctl_lsq_ex5_watch_set
  input :ctl_lsq_ex5_tgpr, width: 9
  input :ctl_lsq_ex5_axu_val
  input :ctl_lsq_ex5_is_epid
  input :ctl_lsq_ex5_usr_def, width: 4
  input :ctl_lsq_ex5_drop_rel
  input :ctl_lsq_ex5_flush_req
  input :ctl_lsq_ex5_flush_pfetch
  input :ctl_lsq_ex5_cmmt_events, width: 11
  input :ctl_lsq_ex5_perf_val0
  input :ctl_lsq_ex5_perf_sel0, width: 4
  input :ctl_lsq_ex5_perf_val1
  input :ctl_lsq_ex5_perf_sel1, width: 4
  input :ctl_lsq_ex5_perf_val2
  input :ctl_lsq_ex5_perf_sel2, width: 4
  input :ctl_lsq_ex5_perf_val3
  input :ctl_lsq_ex5_perf_sel3, width: 4
  input :ctl_lsq_ex5_not_touch
  input :ctl_lsq_ex5_class_id, width: 2
  input :ctl_lsq_ex5_dvc, width: 2
  input :ctl_lsq_ex5_dacrw, width: 4
  input :ctl_lsq_ex5_ttype, width: 6
  input :ctl_lsq_ex5_l_fld, width: 2
  input :ctl_lsq_ex5_load_hit
  output :lsq_ctl_ex6_ldq_events, width: 4
  output :lsq_ctl_ex6_stq_events, width: 2
  output :lsq_perv_ex7_events
  output :lsq_perv_ldq_events, width: 6
  output :lsq_perv_stq_events, width: 6
  output :lsq_perv_odq_events, width: 5
  input :ctl_lsq_ex6_ldh_dacrw, width: 4
  input :ctl_lsq_stq3_icswx_data, width: 27
  input :ctl_lsq_spr_dvc1_dbg, width: 64
  input :ctl_lsq_spr_dvc2_dbg, width: 64
  input :ctl_lsq_spr_dbcr2_dvc1m, width: 2
  input :ctl_lsq_spr_dbcr2_dvc1be, width: 8
  input :ctl_lsq_spr_dbcr2_dvc2m, width: 2
  input :ctl_lsq_spr_dbcr2_dvc2be, width: 8
  input :ctl_lsq_dbg_int_en
  input :ctl_lsq_ldp_idle
  input :ctl_lsq_spr_lsucr0_b2b
  input :ctl_lsq_spr_lsucr0_lge
  input :ctl_lsq_spr_lsucr0_lca, width: 3
  input :ctl_lsq_spr_lsucr0_sca, width: 3
  input :ctl_lsq_spr_lsucr0_dfwd
  input :ctl_lsq_pf_empty
  input :dir_arr_wr_enable, width: 4
  input :dir_arr_wr_way, width: 8
  input :dir_arr_wr_addr, width: 6
  input :dir_arr_wr_data, width: 34
  output :dir_arr_rd_data1, width: 272
  input :xu_lq_spr_xucr0_cls
  input :xu_lq_spr_xucr0_cred
  input :iu_lq_spr_iucr0_icbi_ack
  input :dat_lsq_stq4_128data, width: 128
  input :iu_lq_request
  input :iu_lq_cTag, width: 2
  input :iu_lq_ra, width: 38
  input :iu_lq_wimge, width: 5
  input :iu_lq_userdef, width: 4
  output :lq_iu_icbi_val
  output :lq_iu_icbi_addr, width: 36
  input :iu_lq_icbi_complete
  output :lq_iu_ici_val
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
  output :lq_mm_lmq_stq_empty
  output :lq_xu_quiesce
  output :lq_pc_ldq_quiesce
  output :lq_pc_stq_quiesce
  output :lq_pc_pfetch_quiesce
  input :iu_lq_cp_flush
  input :iu_lq_recirc_val
  input :iu_lq_cp_next_itag, width: 7
  input :iu_lq_i0_completed
  input :iu_lq_i0_completed_itag, width: 7
  input :iu_lq_i1_completed
  input :iu_lq_i1_completed_itag, width: 7
  input :xu_lq_xer_cp_rd
  input :an_ac_sync_ack
  input :an_ac_stcx_complete
  input :an_ac_stcx_pass
  input :an_ac_icbi_ack
  input :an_ac_icbi_ack_thread, width: 2
  input :an_ac_coreid, width: 2
  input :an_ac_req_ld_pop
  input :an_ac_req_st_pop
  input :an_ac_req_st_gather
  input :an_ac_reld_data_vld
  input :an_ac_reld_core_tag, width: 5
  input :an_ac_reld_qw, width: 2
  input :an_ac_reld_data, width: 128
  input :an_ac_reld_data_coming
  input :an_ac_reld_ditc
  input :an_ac_reld_crit_qw
  input :an_ac_reld_l1_dump
  input :an_ac_reld_ecc_err
  input :an_ac_reld_ecc_err_ue
  input :an_ac_back_inv
  input :an_ac_back_inv_addr, width: 42
  input :an_ac_back_inv_target_bit1
  input :an_ac_back_inv_target_bit3
  input :an_ac_back_inv_target_bit4
  input :an_ac_req_spare_ctrl_a1, width: 4
  output :lq_iu_credit_free
  output :sq_iu_credit_free
  output :lsq_ctl_rv_hold_all
  output :lsq_ctl_rv_set_hold
  output :lsq_ctl_rv_clr_hold
  output :lsq_ctl_stq_release_itag_vld
  output :lsq_ctl_stq_release_itag, width: 7
  output :lsq_ctl_stq_release_tid
  output :lsq_ctl_stq_cpl_ready
  output :lsq_ctl_stq_cpl_ready_itag, width: 7
  output :lsq_ctl_stq_cpl_ready_tid
  output :lsq_ctl_stq_n_flush
  output :lsq_ctl_stq_np1_flush
  output :lsq_ctl_stq_exception_val
  output :lsq_ctl_stq_exception, width: 6
  output :lsq_ctl_stq_dacrw, width: 4
  input :ctl_lsq_stq_cpl_blk
  input :ctl_lsq_ex_pipe_full
  output :lsq_ctl_ex5_ldq_restart
  output :lsq_ctl_ex5_stq_restart
  output :lsq_ctl_ex5_stq_restart_miss
  output :lsq_ctl_ex5_fwd_val
  output :lsq_ctl_ex5_fwd_data, width: 64
  output :lsq_ctl_sync_in_stq
  output :lsq_ctl_sync_done
  output :lq1_iu_execute_vld
  output :lq1_iu_itag, width: 7
  output :lq1_iu_exception_val
  output :lq1_iu_exception, width: 6
  output :lq1_iu_n_flush
  output :lq1_iu_np1_flush
  output :lq1_iu_dacr_type
  output :lq1_iu_dacrw, width: 4
  output :lq1_iu_perf_events, width: 4
  output :lsq_dat_stq1_stg_act
  output :lsq_dat_rel1_data_val
  output :lsq_dat_rel1_qw, width: 3
  output :lsq_dat_stq1_val
  output :lsq_dat_stq1_mftgpr_val
  output :lsq_dat_stq1_store_val
  output :lsq_dat_stq1_byte_en, width: 16
  output :lsq_dat_stq1_op_size, width: 3
  output :lsq_dat_stq1_addr, width: 12
  output :lsq_dat_stq1_le_mode
  output :lsq_dat_stq2_blk_req
  output :lsq_dat_stq2_store_data, width: 144
  output :lsq_ctl_stq1_stg_act
  output :lsq_ctl_oldest_tid
  output :lsq_ctl_oldest_itag, width: 7
  output :lsq_ctl_rel1_clr_val
  output :lsq_ctl_rel1_set_val
  output :lsq_ctl_rel1_data_val
  output :lsq_ctl_rel1_back_inv
  output :lsq_ctl_rel1_tag, width: 4
  output :lsq_ctl_rel1_classid, width: 2
  output :lsq_ctl_rel1_lock_set
  output :lsq_ctl_rel1_watch_set
  output :lsq_ctl_rel2_blk_req
  output :lsq_ctl_stq2_blk_req
  output :lsq_ctl_rel2_upd_val
  output :lsq_ctl_rel2_data, width: 128
  output :lsq_ctl_rel3_l1dump_val
  output :lsq_ctl_rel3_clr_relq
  input :ctl_lsq_stq4_perr_reject
  output :lsq_ctl_stq1_val
  output :lsq_ctl_stq1_mftgpr_val
  output :lsq_ctl_stq1_mfdpf_val
  output :lsq_ctl_stq1_mfdpa_val
  output :lsq_ctl_stq1_thrd_id
  output :lsq_ctl_rel1_thrd_id
  output :lsq_ctl_stq1_store_val
  output :lsq_ctl_stq1_lock_clr
  output :lsq_ctl_stq1_watch_clr
  output :lsq_ctl_stq1_l_fld, width: 2
  output :lsq_ctl_stq1_inval
  output :lsq_ctl_stq1_dci_val
  output :lsq_ctl_stq1_addr, width: 36
  output :lsq_ctl_stq1_ci
  output :lsq_ctl_stq1_axu_val
  output :lsq_ctl_stq1_epid_val
  output :lsq_ctl_stq4_xucr0_cul
  output :lsq_ctl_stq5_itag, width: 7
  output :lsq_ctl_stq5_tgpr, width: 9
  output :lsq_ctl_rel1_gpr_val
  output :lsq_ctl_rel1_ta_gpr, width: 9
  output :lsq_ctl_rel1_upd_gpr
  output :lsq_ctl_stq1_resv
  output :lsq_ctl_ex3_strg_val
  output :lsq_ctl_ex3_strg_noop
  output :lsq_ctl_ex3_illeg_lswx
  output :lsq_ctl_ex3_ct_val
  output :lsq_ctl_ex3_be_ct, width: 6
  output :lsq_ctl_ex3_le_ct, width: 6
  output :odq_pf_report_tid
  output :odq_pf_report_itag, width: 7
  output :odq_pf_resolved
  output :lq_xu_cr_l2_we
  output :lq_xu_cr_l2_wa, width: 5
  output :lq_xu_cr_l2_wd, width: 4
  output :lq_xu_axu_rel_le
  output :lsq_ctl_rv0_back_inv
  output :lsq_ctl_rv1_back_inv_addr, width: 36
  output :lq_rv_itag2_vld
  output :lq_rv_itag2, width: 7
  output :lq_xu_dbell_val
  output :lq_xu_dbell_type, width: 5
  output :lq_xu_dbell_brdcast
  output :lq_xu_dbell_lpid_match
  output :lq_xu_dbell_pirtag, width: 14
  output :ac_an_req_pwr_token
  output :ac_an_req
  output :ac_an_req_ra, width: 42
  output :ac_an_req_ttype, width: 6
  output :ac_an_req_thread, width: 3
  output :ac_an_req_wimg_w
  output :ac_an_req_wimg_i
  output :ac_an_req_wimg_m
  output :ac_an_req_wimg_g
  output :ac_an_req_endian
  output :ac_an_req_user_defined, width: 4
  output :ac_an_req_spare_ctrl_a0, width: 4
  output :ac_an_req_ld_core_tag, width: 5
  output :ac_an_req_ld_xfr_len, width: 3
  output :ac_an_st_byte_enbl, width: 32
  output :ac_an_st_data, width: 256
  output :ac_an_st_data_pwr_token
  input :pc_lq_inj_relq_parity
  output :lq_pc_err_relq_parity
  output :lq_pc_err_invld_reld
  output :lq_pc_err_l2intrf_ecc
  output :lq_pc_err_l2intrf_ue
  output :lq_pc_err_l2credit_overrun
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
  input :pc_lq_ccflush_dc
  input :clkoff_dc_b
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :g8t_clkoff_dc_b
  input :g8t_d_mode_dc
  input :g8t_delay_lclkr_dc, width: 5
  input :g8t_mpw1_dc_b, width: 5
  input :g8t_mpw2_dc_b
  input :abst_sl_thold_2
  input :time_sl_thold_2
  input :ary_nsl_thold_2
  input :repr_sl_thold_2
  input :bolt_sl_thold_2
  input :bo_enable_2
  input :an_ac_scan_dis_dc_b
  input :an_ac_scan_diag_dc
  input :an_ac_lbist_ary_wrt_thru_dc
  input :pc_lq_abist_ena_dc
  input :pc_lq_abist_raw_dc_b
  input :pc_lq_bo_unload
  input :pc_lq_bo_repair
  input :pc_lq_bo_reset
  input :pc_lq_bo_shdata
  input :pc_lq_bo_select, width: 6
  output :lq_pc_bo_fail, width: 6
  output :lq_pc_bo_diagout, width: 6
  input :pc_lq_abist_wl64_comp_ena
  input :pc_lq_abist_g8t_wenb
  input :pc_lq_abist_g8t1p_renb_0
  input :pc_lq_abist_g8t_dcomp, width: 4
  input :pc_lq_abist_g8t_bw_1
  input :pc_lq_abist_g8t_bw_0
  input :pc_lq_abist_di_0, width: 4
  input :pc_lq_abist_waddr_0, width: 6
  input :pc_lq_abist_raddr_0, width: 6
  input :abst_scan_in
  input :time_scan_in
  input :repr_scan_in
  input :func_scan_in, width: 7
  output :abst_scan_out
  output :time_scan_out
  output :repr_scan_out
  output :func_scan_out, width: 7

  wire :spr_xucr0_cls_d
  wire :spr_xucr0_cls_q
  wire :lsq_l2_pwrToken
  wire :lsq_l2_valid
  wire :lsq_l2_tid, width: 2
  wire :lsq_l2_p_addr, width: 42
  wire :lsq_l2_wimge, width: 5
  wire :lsq_l2_usrDef, width: 4
  wire :lsq_l2_byteEn, width: 16
  wire :lsq_l2_ttype, width: 6
  wire :lsq_l2_opSize, width: 3
  wire :lsq_l2_coreTag, width: 5
  wire :lsq_l2_dataToken
  wire :lsq_l2_st_data, width: 128
  wire :an_ac_req_ld_pop_d
  wire :an_ac_req_ld_pop_q
  wire :an_ac_req_st_pop_d
  wire :an_ac_req_st_pop_q
  wire :an_ac_req_st_gather_d
  wire :an_ac_req_st_gather_q
  wire :an_ac_reld_data_vld_d
  wire :an_ac_reld_data_vld_q
  wire :an_ac_reld_data_vld_stg1_d
  wire :an_ac_reld_data_vld_stg1_q
  wire :an_ac_reld_core_tag_d, width: 5
  wire :an_ac_reld_core_tag_q, width: 5
  wire :an_ac_reld_qw_d, width: 2
  wire :an_ac_reld_qw_q, width: 2
  wire :an_ac_reld_data_d, width: 128
  wire :an_ac_reld_data_q, width: 128
  wire :an_ac_reld_data_coming_d
  wire :an_ac_reld_data_coming_q
  wire :an_ac_reld_ditc_d
  wire :an_ac_reld_ditc_q
  wire :an_ac_reld_crit_qw_d
  wire :an_ac_reld_crit_qw_q
  wire :an_ac_reld_l1_dump_d
  wire :an_ac_reld_l1_dump_q
  wire :an_ac_reld_ecc_err_d
  wire :an_ac_reld_ecc_err_q
  wire :an_ac_reld_ecc_err_ue_d
  wire :an_ac_reld_ecc_err_ue_q
  wire :an_ac_back_inv_d
  wire :an_ac_back_inv_q
  wire :an_ac_back_inv_addr_d, width: 42
  wire :an_ac_back_inv_addr_q, width: 42
  wire :an_ac_back_inv_target_bit1_d
  wire :an_ac_back_inv_target_bit1_q
  wire :an_ac_back_inv_target_bit3_d
  wire :an_ac_back_inv_target_bit3_q
  wire :an_ac_back_inv_target_bit4_d
  wire :an_ac_back_inv_target_bit4_q
  wire :mm_lq_lsu_lpidr_d, width: 8
  wire :mm_lq_lsu_lpidr_q, width: 8
  wire :l2_dbell_val_d
  wire :l2_dbell_val_q
  wire :l2_back_inv_val_d
  wire :l2_back_inv_val_q
  wire :l2_back_inv_addr, width: 36
  wire :rv1_back_inv_addr_d, width: 36
  wire :rv1_back_inv_addr_q, width: 36
  wire :an_ac_req_spare_ctrl_a1_d, width: 4
  wire :an_ac_req_spare_ctrl_a1_q, width: 4
  wire :l2_lsq_resp_isComing
  wire :l2_lsq_resp_val
  wire :l2_lsq_resp_cTag, width: 5
  wire :l2_lsq_resp_qw, width: 3
  wire :l2_lsq_resp_crit_qw
  wire :l2_lsq_resp_l1_dump
  wire :l2_lsq_resp_data, width: 128
  wire :l2_lsq_resp_ecc_err
  wire :l2_lsq_resp_ecc_err_ue
  wire :arb_stq_cred_avail
  wire :odq_ldq_n_flush
  wire :odq_ldq_np1_flush
  wire :odq_ldq_resolved
  wire :odq_ldq_report_needed
  wire :odq_ldq_report_tid
  wire :odq_ldq_report_pEvents, width: 4
  wire :odq_ldq_report_itag, width: 7
  wire :odq_ldq_report_dacrw, width: 4
  wire :odq_ldq_report_eccue
  wire :odq_ldq_oldest_ld_tid
  wire :odq_ldq_oldest_ld_itag, width: 7
  wire :odq_ldq_ex7_pfetch_blk
  wire :odq_stq_resolved
  wire :odq_stq_stTag, width: 12
  wire :stq_ldq_empty
  wire :arb_ldq_ldq_unit_sel
  wire :arb_imq_iuq_unit_sel
  wire :arb_imq_mmq_unit_sel
  wire :imq_arb_iuq_ld_req_avail
  wire :imq_arb_iuq_tid, width: 2
  wire :imq_arb_iuq_usr_def, width: 4
  wire :imq_arb_iuq_wimge, width: 5
  wire :imq_arb_iuq_p_addr, width: 42
  wire :imq_arb_iuq_ttype, width: 6
  wire :imq_arb_iuq_opSize, width: 3
  wire :imq_arb_iuq_cTag, width: 5
  wire :imq_arb_mmq_ld_req_avail
  wire :imq_arb_mmq_st_req_avail
  wire :imq_arb_mmq_tid, width: 2
  wire :imq_arb_mmq_usr_def, width: 4
  wire :imq_arb_mmq_wimge, width: 5
  wire :imq_arb_mmq_p_addr, width: 42
  wire :imq_arb_mmq_ttype, width: 6
  wire :imq_arb_mmq_opSize, width: 3
  wire :imq_arb_mmq_cTag, width: 5
  wire :imq_arb_mmq_st_data, width: 16
  wire :ldq_arb_ld_req_pwrToken
  wire :ldq_arb_ld_req_avail
  wire :ldq_arb_tid, width: 2
  wire :ldq_arb_usr_def, width: 4
  wire :ldq_arb_wimge, width: 5
  wire :ldq_arb_p_addr, width: 42
  wire :ldq_arb_ttype, width: 6
  wire :ldq_arb_opsize, width: 3
  wire :ldq_arb_cTag, width: 5
  wire :stq_arb_st_req_avail
  wire :stq_arb_stq3_cmmt_val
  wire :stq_arb_stq3_cmmt_reject
  wire :stq_arb_stq3_req_val
  wire :stq_arb_stq3_tid, width: 2
  wire :stq_arb_stq3_usrDef, width: 4
  wire :stq_arb_stq3_wimge, width: 5
  wire :stq_arb_stq3_p_addr, width: 42
  wire :stq_arb_stq3_ttype, width: 6
  wire :stq_arb_stq3_opSize, width: 3
  wire :stq_arb_stq3_byteEn, width: 16
  wire :stq_arb_stq3_cTag, width: 5
  wire :ldq_stq_ex5_ldm_hit, width: 8
  wire :ldq_stq_ex5_ldm_entry, width: 8
  wire :ldq_stq_ldm_cpl, width: 8
  wire :ldq_stq_stq4_dir_upd
  wire :ldq_stq_stq4_cclass, width: 6
  wire :stq_odq_i0_stTag, width: 4
  wire :stq_odq_i1_stTag, width: 4
  wire :stq_odq_stq4_stTag_inval
  wire :stq_odq_stq4_stTag, width: 4
  wire :odq_stq_ex2_nxt_oldest_val
  wire :odq_stq_ex2_nxt_oldest_stTag, width: 12
  wire :odq_stq_ex2_nxt_youngest_val
  wire :odq_stq_ex2_nxt_youngest_stTag, width: 12
  wire :ldq_stq_rel1_blk_store
  wire :ldq_arb_rel1_data, width: 128
  wire :ldq_arb_rel1_axu_val
  wire :ldq_arb_rel1_op_size, width: 3
  wire :ldq_arb_rel1_addr, width: 42
  wire :ldq_arb_rel1_ci
  wire :ldq_arb_rel1_byte_swap
  wire :ldq_arb_rel1_thrd_id
  wire :ldq_arb_rel2_rdat_sel
  wire :ldq_arb_rel2_rd_data, width: 144
  wire :arb_ldq_rel2_wrt_data, width: 144
  wire :stq_arb_stq1_axu_val
  wire :stq_arb_stq1_epid_val
  wire :stq_arb_stq1_opSize, width: 3
  wire :stq_arb_stq1_p_addr, width: 42
  wire :stq_arb_stq1_wimge_i
  wire :stq_arb_stq1_store_data, width: 64
  wire :stq_arb_stq1_byte_swap
  wire :stq_arb_stq1_thrd_id
  wire :stq_arb_release_itag_vld
  wire :stq_arb_release_itag, width: 7
  wire :stq_arb_release_tid
  wire :ldq_rel2_blk_req
  wire :stq_stq2_blk_req
  wire :ldq_hold_all_req
  wire :stq_hold_all_req
  wire :ldq_rv_set_hold
  wire :stq_rv_set_hold
  wire :ldq_rv_clr_hold
  wire :stq_rv_clr_hold
  wire :an_ac_sync_ack_d
  wire :an_ac_sync_ack_q
  wire :an_ac_stcx_complete_d
  wire :an_ac_stcx_complete_q
  wire :an_ac_stcx_pass_d
  wire :an_ac_stcx_pass_q
  wire :an_ac_icbi_ack_d
  wire :an_ac_icbi_ack_q
  wire :an_ac_icbi_ack_thread_d, width: 2
  wire :an_ac_icbi_ack_thread_q, width: 2
  wire :an_ac_coreid_d, width: 2
  wire :an_ac_coreid_q, width: 2
  wire :ldq_odq_vld
  wire :ldq_odq_pfetch_vld
  wire :ldq_odq_wimge_i
  wire :ldq_odq_ex6_pEvents, width: 4
  wire :ldq_odq_hit
  wire :ldq_odq_fwd
  wire :ldq_odq_inv_d
  wire :ldq_odq_inv_q
  wire :ldq_odq_addr_d, width: 38
  wire :ldq_odq_addr_q, width: 38
  wire :ldq_odq_itag_d, width: 7
  wire :ldq_odq_itag_q, width: 7
  wire :ldq_odq_cline_chk_d
  wire :ldq_odq_cline_chk_q
  wire :ldq_odq_upd_val
  wire :ldq_odq_upd_itag, width: 7
  wire :ldq_odq_upd_nFlush
  wire :ldq_odq_upd_np1Flush
  wire :ldq_odq_upd_tid
  wire :ldq_odq_upd_dacrw, width: 4
  wire :ldq_odq_upd_eccue
  wire :ldq_odq_upd_pEvents, width: 4
  wire :ldq_rel2_byte_swap
  wire :ldq_rel2_data, width: 128
  wire :stq_ldq_ex5_stq_restart
  wire :stq_ldq_ex5_stq_restart_miss
  wire :stq_ldq_ex5_fwd_val
  wire :ex3_itag_d, width: 7
  wire :ex3_itag_q, width: 7
  wire :ex4_itag_d, width: 7
  wire :ex4_itag_q, width: 7
  wire :ex4_byte_en_d, width: 16
  wire :ex4_byte_en_q, width: 16
  wire :ex5_byte_en_d, width: 16
  wire :ex5_byte_en_q, width: 16
  wire :ex4_p_addr, width: 42
  wire :ex4_p_addr_d, width: 6
  wire :ex4_p_addr_q, width: 6
  wire :ex4_thrd_id_d
  wire :ex4_thrd_id_q
  wire :ex5_thrd_id_d
  wire :ex5_thrd_id_q
  wire :ex6_thrd_id_d
  wire :ex6_thrd_id_q
  wire :ex7_thrd_id_d
  wire :ex7_thrd_id_q
  wire :ex4_streq_val
  wire :ex3_ldreq_val
  wire :ex4_algebraic_d
  wire :ex4_algebraic_q
  wire :ex5_algebraic_d
  wire :ex5_algebraic_q
  wire :ex4_opsize_d, width: 3
  wire :ex4_opsize_q, width: 3
  wire :ex5_opsize_d, width: 3
  wire :ex5_opsize_q, width: 3
  wire :ex5_dreq_val_d
  wire :ex5_dreq_val_q
  wire :dir_arr_rd_addr1, width: 6
  wire :ldq_arb_rel1_data_sel
  wire :ldq_ctl_stq1_stg_act
  wire :stq_ctl_stq1_stg_act
  wire :ldq_dat_stq1_stg_act
  wire :stq_dat_stq1_stg_act
  wire :func_nsl_thold_1
  wire :func_sl_thold_1
  wire :func_slp_sl_thold_1
  wire :sg_1
  wire :fce_1
  wire :func_nsl_thold_0
  wire :func_sl_thold_0
  wire :func_slp_sl_thold_0
  wire :sg_0
  wire :fce_0
  wire :func_nsl_thold_0_b
  wire :func_sl_thold_0_b
  wire :func_slp_sl_thold_0_b
  wire :func_nsl_force
  wire :func_sl_force
  wire :func_slp_sl_force
  wire :abst_scan_in_q
  wire :abst_scan_out_int, width: 3
  wire :abst_scan_out_q, width: 3
  wire :time_scan_in_q
  wire :time_scan_out_int, width: 2
  wire :time_scan_out_q, width: 2
  wire :repr_scan_in_q
  wire :repr_scan_out_int, width: 2
  wire :repr_scan_out_q, width: 2
  wire :func_scan_in_q, width: 7
  wire :func_scan_out_int, width: 7
  wire :func_scan_out_q, width: 7
  wire :arb_func_scan_out
  wire :abist_siv, width: 25
  wire :abist_sov, width: 25
  wire :abst_sl_thold_1
  wire :time_sl_thold_1
  wire :ary_nsl_thold_1
  wire :repr_sl_thold_1
  wire :bolt_sl_thold_1
  wire :abst_sl_thold_0
  wire :time_sl_thold_0
  wire :ary_nsl_thold_0
  wire :repr_sl_thold_0
  wire :bolt_sl_thold_0
  wire :abst_sl_thold_0_b
  wire :abst_sl_force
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
  wire :abst_scan_q, width: 4
  wire :abst_scan_q_b, width: 4
  wire :time_scan_q, width: 3
  wire :time_scan_q_b, width: 3
  wire :repr_scan_q, width: 3
  wire :repr_scan_q_b, width: 3
  wire :func_scan_q, width: 14
  wire :func_scan_q_b, width: 14
  wire :siv, width: 363
  wire :sov, width: 363
  wire :tiup
  wire :tidn
  wire :unused
  wire :abst_slat_lclk
  wire :time_slat_lclk
  wire :repr_slat_lclk
  wire :func_slat_lclk
  wire :dc32Kdir64B_arr_abst_scan_out
  wire :dc32Kdir64B_arr_time_scan_out
  wire :dc32Kdir64B_arr_repr_scan_out
  wire :dc32Kdir64B_arr_func_scan_out
  wire :dc32Kdir64B_arr_pc_bo_select, width: 4
  wire :dc32Kdir64B_arr_bo_pc_failout, width: 4
  wire :dc32Kdir64B_arr_bo_pc_diagloop, width: 4
  wire :odq_l2_back_inv_addr, width: 6
  wire :odq_scan_in
  wire :odq_scan_out
  wire :ldq_pc_lq_bo_select, width: 2
  wire :ldq_lq_pc_bo_fail, width: 2
  wire :ldq_lq_pc_bo_diagout, width: 2
  wire :ldq_scan_in
  wire :ldq_abst_scan_in
  wire :ldq_time_scan_in
  wire :ldq_repr_scan_in
  wire :ldq_scan_out
  wire :ldq_abst_scan_out
  wire :ldq_time_scan_out
  wire :ldq_repr_scan_out
  wire :stq_l2_back_inv_addr, width: 6
  wire :stq_an_ac_back_inv_addr, width: 3
  wire :stq_an_ac_back_inv_addr_lo, width: 2
  wire :stq_scan_in
  wire :stq_scan_out
  wire :imq_scan_in
  wire :imq_scan_out
  wire :arb_scan_in
  wire :ldq_odq_inv_reg_scin
  wire :ldq_odq_inv_reg_scout
  wire :ldq_odq_addr_reg_scin, width: 38
  wire :ldq_odq_addr_reg_scout, width: 38
  wire :ldq_odq_itag_reg_scin, width: 7
  wire :ldq_odq_itag_reg_scout, width: 7
  wire :ldq_odq_cline_chk_reg_scin
  wire :ldq_odq_cline_chk_reg_scout
  wire :ex3_itag_reg_scin, width: 7
  wire :ex3_itag_reg_scout, width: 7
  wire :ex4_itag_reg_scin, width: 7
  wire :ex4_itag_reg_scout, width: 7
  wire :ex4_byte_en_reg_scin, width: 16
  wire :ex4_byte_en_reg_scout, width: 16
  wire :ex5_byte_en_reg_scin, width: 16
  wire :ex5_byte_en_reg_scout, width: 16
  wire :ex4_p_addr_reg_scin, width: 6
  wire :ex4_p_addr_reg_scout, width: 6
  wire :ex4_thrd_id_reg_scin
  wire :ex4_thrd_id_reg_scout
  wire :ex5_thrd_id_reg_scin
  wire :ex5_thrd_id_reg_scout
  wire :ex6_thrd_id_reg_scin
  wire :ex6_thrd_id_reg_scout
  wire :ex7_thrd_id_reg_scin
  wire :ex7_thrd_id_reg_scout
  wire :ex4_algebraic_reg_scin
  wire :ex4_algebraic_reg_scout
  wire :ex5_algebraic_reg_scin
  wire :ex5_algebraic_reg_scout
  wire :ex4_opsize_reg_scin, width: 3
  wire :ex4_opsize_reg_scout, width: 3
  wire :ex5_opsize_reg_scin, width: 3
  wire :ex5_opsize_reg_scout, width: 3
  wire :ex5_dreq_val_reg_scin
  wire :ex5_dreq_val_reg_scout
  wire :spr_xucr0_cls_reg_scin
  wire :spr_xucr0_cls_reg_scout
  wire :an_ac_req_ld_pop_reg_scin
  wire :an_ac_req_ld_pop_reg_scout
  wire :an_ac_req_st_pop_reg_scin
  wire :an_ac_req_st_pop_reg_scout
  wire :an_ac_req_st_gather_reg_scin
  wire :an_ac_req_st_gather_reg_scout
  wire :an_ac_reld_data_vld_reg_scin
  wire :an_ac_reld_data_vld_reg_scout
  wire :an_ac_reld_data_vld_stg1_reg_scin
  wire :an_ac_reld_data_vld_stg1_reg_scout
  wire :an_ac_reld_data_coming_reg_scin
  wire :an_ac_reld_data_coming_reg_scout
  wire :an_ac_reld_ditc_reg_scin
  wire :an_ac_reld_ditc_reg_scout
  wire :an_ac_reld_crit_qw_reg_scin
  wire :an_ac_reld_crit_qw_reg_scout
  wire :an_ac_reld_l1_dump_reg_scin
  wire :an_ac_reld_l1_dump_reg_scout
  wire :an_ac_reld_ecc_err_reg_scin
  wire :an_ac_reld_ecc_err_reg_scout
  wire :an_ac_reld_ecc_err_ue_reg_scin
  wire :an_ac_reld_ecc_err_ue_reg_scout
  wire :an_ac_back_inv_reg_scin
  wire :an_ac_back_inv_reg_scout
  wire :an_ac_back_inv_target_bit1_reg_scin
  wire :an_ac_back_inv_target_bit1_reg_scout
  wire :an_ac_back_inv_target_bit3_reg_scin
  wire :an_ac_back_inv_target_bit3_reg_scout
  wire :an_ac_back_inv_target_bit4_reg_scin
  wire :an_ac_back_inv_target_bit4_reg_scout
  wire :mm_lq_lsu_lpidr_reg_scin, width: 8
  wire :mm_lq_lsu_lpidr_reg_scout, width: 8
  wire :l2_dbell_val_reg_scin
  wire :l2_dbell_val_reg_scout
  wire :l2_back_inv_val_reg_scin
  wire :l2_back_inv_val_reg_scout
  wire :rv1_back_inv_addr_reg_scin, width: 36
  wire :rv1_back_inv_addr_reg_scout, width: 36
  wire :an_ac_req_spare_ctrl_a1_reg_scin, width: 4
  wire :an_ac_req_spare_ctrl_a1_reg_scout, width: 4
  wire :an_ac_reld_core_tag_reg_scin, width: 5
  wire :an_ac_reld_core_tag_reg_scout, width: 5
  wire :an_ac_reld_qw_reg_scin, width: 2
  wire :an_ac_reld_qw_reg_scout, width: 2
  wire :an_ac_reld_data_reg_scin, width: 128
  wire :an_ac_reld_data_reg_scout, width: 128
  wire :an_ac_back_inv_addr_reg_scin, width: 42
  wire :an_ac_back_inv_addr_reg_scout, width: 42
  wire :an_ac_sync_ack_reg_scin
  wire :an_ac_sync_ack_reg_scout
  wire :an_ac_stcx_complete_reg_scin
  wire :an_ac_stcx_complete_reg_scout
  wire :an_ac_stcx_pass_reg_scin
  wire :an_ac_stcx_pass_reg_scout
  wire :an_ac_icbi_ack_reg_scin
  wire :an_ac_icbi_ack_reg_scout
  wire :an_ac_icbi_ack_thread_reg_scin, width: 2
  wire :an_ac_icbi_ack_thread_reg_scout, width: 2
  wire :an_ac_coreid_reg_scin, width: 2
  wire :an_ac_coreid_reg_scout, width: 2
  wire :abist_reg_din, width: 25
  wire :abist_reg_scout, width: 25
  wire :abist_reg_dout, width: 25
  wire :perv_2to1_reg_din, width: 10
  wire :perv_2to1_reg_q, width: 10
  wire :perv_1to0_reg_din, width: 10
  wire :perv_1to0_reg_q, width: 10
  wire :perv_abst_stg_scan_in, width: 4
  wire :perv_abst_stg_scan_out, width: 4
  wire :perv_time_stg_scan_in, width: 3
  wire :perv_time_stg_scan_out, width: 3
  wire :perv_repr_stg_scan_in, width: 3
  wire :perv_repr_stg_scan_out, width: 3
  wire :perv_func_stg_scan_in, width: 14
  wire :perv_func_stg_scan_out, width: 14
  wire :func_scan_out_int_0_0
  wire :func_scan_out_int_1_1
  wire :abst_scan_out_int_1_1
  wire :abst_scan_out_q_0_0
  wire :abst_scan_out_q_1_1
  wire :abst_scan_out_q_2_2
  wire :time_scan_out_q_0_0
  wire :time_scan_out_q_1_1
  wire :repr_scan_out_q_0_0
  wire :repr_scan_out_q_1_1
  wire :func_scan_out_q_0_0
  wire :func_scan_out_q_1_1
  wire :func_scan_out_q_2_2
  wire :func_scan_out_q_3_3
  wire :func_scan_out_q_4_4
  wire :func_scan_out_q_5_5
  wire :func_scan_out_q_6_6
  wire :func_scan_in_q_0_0
  wire :func_scan_in_q_1_1
  wire :func_scan_in_q_2_2
  wire :func_scan_in_q_3_3
  wire :func_scan_in_q_4_4
  wire :func_scan_in_q_5_5
  wire :func_scan_in_q_6_6

  instance :dc32Kdir64B_arr, Tri64x348w1r1w
  port :gnd => [:dc32Kdir64B_arr, :gnd]
  port :vdd => [:dc32Kdir64B_arr, :vdd]
  port :vdd => [:dc32Kdir64B_arr, :vcs]
  port :clk => [:dc32Kdir64B_arr, :clk]
  port :rst => [:dc32Kdir64B_arr, :rst]
  port :stq_ctl_stq1_stg_act => [:dc32Kdir64B_arr, :rd_act]
  port :tiup => [:dc32Kdir64B_arr, :wr_act]
  port :sg_0 => [:dc32Kdir64B_arr, :sg_0]
  port :abst_sl_thold_0 => [:dc32Kdir64B_arr, :abst_sl_thold_0]
  port :ary_nsl_thold_0 => [:dc32Kdir64B_arr, :ary_nsl_thold_0]
  port :time_sl_thold_0 => [:dc32Kdir64B_arr, :time_sl_thold_0]
  port :repr_sl_thold_0 => [:dc32Kdir64B_arr, :repr_sl_thold_0]
  port :func_sl_force => [:dc32Kdir64B_arr, :func_sl_force]
  port :func_sl_thold_0_b => [:dc32Kdir64B_arr, :func_sl_thold_0_b]
  port :g8t_clkoff_dc_b => [:dc32Kdir64B_arr, :g8t_clkoff_dc_b]
  port :pc_lq_ccflush_dc => [:dc32Kdir64B_arr, :ccflush_dc]
  port :an_ac_scan_dis_dc_b => [:dc32Kdir64B_arr, :scan_dis_dc_b]
  port :an_ac_scan_diag_dc => [:dc32Kdir64B_arr, :scan_diag_dc]
  port :g8t_d_mode_dc => [:dc32Kdir64B_arr, :g8t_d_mode_dc]
  port :g8t_mpw1_dc_b => [:dc32Kdir64B_arr, :g8t_mpw1_dc_b]
  port :g8t_mpw2_dc_b => [:dc32Kdir64B_arr, :g8t_mpw2_dc_b]
  port :g8t_delay_lclkr_dc => [:dc32Kdir64B_arr, :g8t_delay_lclkr_dc]
  port :d_mode_dc => [:dc32Kdir64B_arr, :d_mode_dc]
  port :mpw1_dc_b => [:dc32Kdir64B_arr, :mpw1_dc_b]
  port :mpw2_dc_b => [:dc32Kdir64B_arr, :mpw2_dc_b]
  port :delay_lclkr_dc => [:dc32Kdir64B_arr, :delay_lclkr_dc]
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
  port :time_scan_in_q => [:dc32Kdir64B_arr, :time_scan_in]
  port :repr_scan_in_q => [:dc32Kdir64B_arr, :repr_scan_in]
  port :arb_func_scan_out => [:dc32Kdir64B_arr, :func_scan_in]
  port [:dc32Kdir64B_arr, :abst_scan_out] => :dc32Kdir64B_arr_abst_scan_out
  port [:dc32Kdir64B_arr, :time_scan_out] => :dc32Kdir64B_arr_time_scan_out
  port [:dc32Kdir64B_arr, :repr_scan_out] => :dc32Kdir64B_arr_repr_scan_out
  port [:dc32Kdir64B_arr, :func_scan_out] => :dc32Kdir64B_arr_func_scan_out
  port :bolt_sl_thold_0 => [:dc32Kdir64B_arr, :lcb_bolt_sl_thold_0]
  port :bo_enable_2 => [:dc32Kdir64B_arr, :pc_bo_enable_2]
  port :pc_lq_bo_reset => [:dc32Kdir64B_arr, :pc_bo_reset]
  port :pc_lq_bo_unload => [:dc32Kdir64B_arr, :pc_bo_unload]
  port :pc_lq_bo_repair => [:dc32Kdir64B_arr, :pc_bo_repair]
  port :pc_lq_bo_shdata => [:dc32Kdir64B_arr, :pc_bo_shdata]
  port :dc32Kdir64B_arr_pc_bo_select => [:dc32Kdir64B_arr, :pc_bo_select]
  port [:dc32Kdir64B_arr, :bo_pc_failout] => :dc32Kdir64B_arr_bo_pc_failout
  port [:dc32Kdir64B_arr, :bo_pc_diagloop] => :dc32Kdir64B_arr_bo_pc_diagloop
  port :mpw1_dc_b => [:dc32Kdir64B_arr, :tri_lcb_mpw1_dc_b]
  port :mpw2_dc_b => [:dc32Kdir64B_arr, :tri_lcb_mpw2_dc_b]
  port :delay_lclkr_dc => [:dc32Kdir64B_arr, :tri_lcb_delay_lclkr_dc]
  port :clkoff_dc_b => [:dc32Kdir64B_arr, :tri_lcb_clkoff_dc_b]
  port :tidn => [:dc32Kdir64B_arr, :tri_lcb_act_dis_dc]
  port :dir_arr_wr_enable => [:dc32Kdir64B_arr, :write_enable]
  port :dir_arr_wr_way => [:dc32Kdir64B_arr, :way]
  port :dir_arr_wr_addr => [:dc32Kdir64B_arr, :addr_wr]
  port :dir_arr_wr_data => [:dc32Kdir64B_arr, :data_in]
  port :dir_arr_rd_addr1 => [:dc32Kdir64B_arr, :addr_rd_01]
  port :dir_arr_rd_addr1 => [:dc32Kdir64B_arr, :addr_rd_23]
  port :dir_arr_rd_addr1 => [:dc32Kdir64B_arr, :addr_rd_45]
  port :dir_arr_rd_addr1 => [:dc32Kdir64B_arr, :addr_rd_67]
  port [:dc32Kdir64B_arr, :data_out] => :dir_arr_rd_data1

  instance :odq, LqOdq
  port :rv_lq_rv1_i0_vld => [:odq, :rv_lq_rv1_i0_vld]
  port :rv_lq_rv1_i0_ucode_preissue => [:odq, :rv_lq_rv1_i0_ucode_preissue]
  port :rv_lq_rv1_i0_s3_t => [:odq, :rv_lq_rv1_i0_s3_t]
  port :rv_lq_rv1_i0_rte_lq => [:odq, :rv_lq_rv1_i0_rte_lq]
  port :rv_lq_rv1_i0_rte_sq => [:odq, :rv_lq_rv1_i0_rte_sq]
  port :rv_lq_rv1_i0_isLoad => [:odq, :rv_lq_rv1_i0_isLoad]
  port :rv_lq_rv1_i0_isStore => [:odq, :rv_lq_rv1_i0_isStore]
  port :rv_lq_rv1_i0_itag => [:odq, :rv_lq_rv1_i0_itag]
  port :rv_lq_rv1_i1_vld => [:odq, :rv_lq_rv1_i1_vld]
  port :rv_lq_rv1_i1_ucode_preissue => [:odq, :rv_lq_rv1_i1_ucode_preissue]
  port :rv_lq_rv1_i1_s3_t => [:odq, :rv_lq_rv1_i1_s3_t]
  port :rv_lq_rv1_i1_rte_lq => [:odq, :rv_lq_rv1_i1_rte_lq]
  port :rv_lq_rv1_i1_rte_sq => [:odq, :rv_lq_rv1_i1_rte_sq]
  port :rv_lq_rv1_i1_isLoad => [:odq, :rv_lq_rv1_i1_isLoad]
  port :rv_lq_rv1_i1_isStore => [:odq, :rv_lq_rv1_i1_isStore]
  port :rv_lq_rv1_i1_itag => [:odq, :rv_lq_rv1_i1_itag]
  port :ldq_odq_vld => [:odq, :ldq_odq_vld]
  port :ex5_thrd_id_q => [:odq, :ldq_odq_tid]
  port :ldq_odq_wimge_i => [:odq, :ldq_odq_wimge_i]
  port :ldq_odq_inv_q => [:odq, :ldq_odq_inv]
  port :ldq_odq_hit => [:odq, :ldq_odq_hit]
  port :ldq_odq_fwd => [:odq, :ldq_odq_fwd]
  port :ldq_odq_addr_q => [:odq, :ldq_odq_addr]
  port :ex5_byte_en_q => [:odq, :ldq_odq_bytemask]
  port :ldq_odq_itag_q => [:odq, :ldq_odq_itag]
  port :ldq_odq_cline_chk_q => [:odq, :ldq_odq_cline_chk]
  port :ldq_odq_ex6_pEvents => [:odq, :ldq_odq_ex6_pEvents]
  port :ctl_lsq_ex6_ldh_dacrw => [:odq, :ctl_lsq_ex6_ldh_dacrw]
  port :ldq_odq_upd_val => [:odq, :ldq_odq_upd_val]
  port :ldq_odq_upd_itag => [:odq, :ldq_odq_upd_itag]
  port :ldq_odq_upd_nFlush => [:odq, :ldq_odq_upd_nFlush]
  port :ldq_odq_upd_np1Flush => [:odq, :ldq_odq_upd_np1Flush]
  port :ldq_odq_upd_tid => [:odq, :ldq_odq_upd_tid]
  port :ldq_odq_upd_dacrw => [:odq, :ldq_odq_upd_dacrw]
  port :ldq_odq_upd_eccue => [:odq, :ldq_odq_upd_eccue]
  port :ldq_odq_upd_pEvents => [:odq, :ldq_odq_upd_pEvents]
  port :ldq_odq_pfetch_vld => [:odq, :ldq_odq_pfetch_vld]
  port [:odq, :odq_ldq_resolved] => :odq_ldq_resolved
  port [:odq, :odq_ldq_report_needed] => :odq_ldq_report_needed
  port [:odq, :odq_ldq_report_itag] => :odq_ldq_report_itag
  port [:odq, :odq_ldq_n_flush] => :odq_ldq_n_flush
  port [:odq, :odq_ldq_np1_flush] => :odq_ldq_np1_flush
  port [:odq, :odq_ldq_report_tid] => :odq_ldq_report_tid
  port [:odq, :odq_ldq_report_dacrw] => :odq_ldq_report_dacrw
  port [:odq, :odq_ldq_report_eccue] => :odq_ldq_report_eccue
  port [:odq, :odq_ldq_report_pEvents] => :odq_ldq_report_pEvents
  port [:odq, :odq_stq_resolved] => :odq_stq_resolved
  port [:odq, :odq_stq_stTag] => :odq_stq_stTag
  port [:odq, :odq_ldq_oldest_ld_tid] => :odq_ldq_oldest_ld_tid
  port [:odq, :odq_ldq_oldest_ld_itag] => :odq_ldq_oldest_ld_itag
  port [:odq, :odq_ldq_ex7_pfetch_blk] => :odq_ldq_ex7_pfetch_blk
  port [:odq, :lsq_ctl_oldest_tid] => :lsq_ctl_oldest_tid
  port [:odq, :lsq_ctl_oldest_itag] => :lsq_ctl_oldest_itag
  port :ctl_lsq_ex2_thrd_id => [:odq, :ctl_lsq_ex2_thrd_id]
  port :ctl_lsq_ex2_itag => [:odq, :ctl_lsq_ex2_itag]
  port :stq_odq_i0_stTag => [:odq, :stq_odq_i0_stTag]
  port :stq_odq_i1_stTag => [:odq, :stq_odq_i1_stTag]
  port :stq_odq_stq4_stTag_inval => [:odq, :stq_odq_stq4_stTag_inval]
  port :stq_odq_stq4_stTag => [:odq, :stq_odq_stq4_stTag]
  port [:odq, :odq_stq_ex2_nxt_oldest_val] => :odq_stq_ex2_nxt_oldest_val
  port [:odq, :odq_stq_ex2_nxt_oldest_stTag] => :odq_stq_ex2_nxt_oldest_stTag
  port [:odq, :odq_stq_ex2_nxt_youngest_val] => :odq_stq_ex2_nxt_youngest_val
  port [:odq, :odq_stq_ex2_nxt_youngest_stTag] => :odq_stq_ex2_nxt_youngest_stTag
  port :iu_lq_cp_next_itag => [:odq, :iu_lq_cp_next_itag]
  port :iu_lq_i0_completed => [:odq, :iu_lq_i0_completed]
  port :iu_lq_i0_completed_itag => [:odq, :iu_lq_i0_completed_itag]
  port :iu_lq_i1_completed => [:odq, :iu_lq_i1_completed]
  port :iu_lq_i1_completed_itag => [:odq, :iu_lq_i1_completed_itag]
  port :l2_back_inv_val_q => [:odq, :l2_back_inv_val]
  port :odq_l2_back_inv_addr => [:odq, :l2_back_inv_addr]
  port :iu_lq_cp_flush => [:odq, :iu_lq_cp_flush]
  port [:odq, :lq_iu_credit_free] => :lq_iu_credit_free
  port :xu_lq_spr_xucr0_cls => [:odq, :xu_lq_spr_xucr0_cls]
  port [:odq, :lsq_perv_odq_events] => :lsq_perv_odq_events
  port :vdd => [:odq, :vdd]
  port :gnd => [:odq, :gnd]
  port :clk => [:odq, :clk]
  port :rst => [:odq, :rst]
  port :sg_0 => [:odq, :sg_0]
  port :func_sl_thold_0_b => [:odq, :func_sl_thold_0_b]
  port :func_sl_force => [:odq, :func_sl_force]
  port :d_mode_dc => [:odq, :d_mode_dc]
  port :delay_lclkr_dc => [:odq, :delay_lclkr_dc]
  port :mpw1_dc_b => [:odq, :mpw1_dc_b]
  port :mpw2_dc_b => [:odq, :mpw2_dc_b]
  port :odq_scan_in => [:odq, :scan_in]
  port [:odq, :scan_out] => :odq_scan_out

  instance :ldq, LqLdq
  port :rv_lq_vld => [:ldq, :rv_lq_vld]
  port :rv_lq_isLoad => [:ldq, :rv_lq_isLoad]
  port :rv_lq_rvs_empty => [:ldq, :rv_lq_rvs_empty]
  port :ctl_lsq_rv1_dir_rd_val => [:ldq, :ctl_lsq_rv1_dir_rd_val]
  port :l2_back_inv_val_q => [:ldq, :l2_back_inv_val]
  port :l2_back_inv_addr => [:ldq, :l2_back_inv_addr]
  port :ex3_ldreq_val => [:ldq, :ctl_lsq_ex3_ldreq_val]
  port :ctl_lsq_ex3_pfetch_val => [:ldq, :ctl_lsq_ex3_pfetch_val]
  port :ctl_lsq_ex4_ldreq_val => [:ldq, :ctl_lsq_ex4_ldreq_val]
  port :ctl_lsq_ex4_streq_val => [:ldq, :ctl_lsq_ex4_streq_val]
  port :ctl_lsq_ex4_othreq_val => [:ldq, :ctl_lsq_ex4_othreq_val]
  port :ex4_p_addr => [:ldq, :ctl_lsq_ex4_p_addr]
  port :ex4_itag_q => [:ldq, :ctl_lsq_ex4_itag]
  port :ctl_lsq_ex4_dReq_val => [:ldq, :ctl_lsq_ex4_dReq_val]
  port :ctl_lsq_ex4_gath_load => [:ldq, :ctl_lsq_ex4_gath_load]
  port :ctl_lsq_ex4_wimge => [:ldq, :ctl_lsq_ex4_wimge]
  port :ctl_lsq_ex4_is_sync => [:ldq, :ctl_lsq_ex4_is_sync]
  port :ctl_lsq_ex4_all_thrd_chk => [:ldq, :ctl_lsq_ex4_all_thrd_chk]
  port :ctl_lsq_ex4_byte_swap => [:ldq, :ctl_lsq_ex4_byte_swap]
  port :ctl_lsq_ex4_is_resv => [:ldq, :ctl_lsq_ex4_is_resv]
  port :ex4_thrd_id_q => [:ldq, :ctl_lsq_ex4_thrd_id]
  port :ctl_lsq_ex5_lock_set => [:ldq, :ctl_lsq_ex5_lock_set]
  port :ctl_lsq_ex5_watch_set => [:ldq, :ctl_lsq_ex5_watch_set]
  port :ex5_thrd_id_q => [:ldq, :ctl_lsq_ex5_thrd_id]
  port :ctl_lsq_ex5_load_hit => [:ldq, :ctl_lsq_ex5_load_hit]
  port :ex5_opsize_q => [:ldq, :ctl_lsq_ex5_opsize]
  port :ctl_lsq_ex5_tgpr => [:ldq, :ctl_lsq_ex5_tgpr]
  port :ctl_lsq_ex5_axu_val => [:ldq, :ctl_lsq_ex5_axu_val]
  port :ctl_lsq_ex5_usr_def => [:ldq, :ctl_lsq_ex5_usr_def]
  port :ctl_lsq_ex5_drop_rel => [:ldq, :ctl_lsq_ex5_drop_rel]
  port :ctl_lsq_ex5_flush_req => [:ldq, :ctl_lsq_ex5_flush_req]
  port :ctl_lsq_ex5_flush_pfetch => [:ldq, :ctl_lsq_ex5_flush_pfetch]
  port :ctl_lsq_ex5_cmmt_events => [:ldq, :ctl_lsq_ex5_cmmt_events]
  port :ctl_lsq_ex5_perf_val0 => [:ldq, :ctl_lsq_ex5_perf_val0]
  port :ctl_lsq_ex5_perf_sel0 => [:ldq, :ctl_lsq_ex5_perf_sel0]
  port :ctl_lsq_ex5_perf_val1 => [:ldq, :ctl_lsq_ex5_perf_val1]
  port :ctl_lsq_ex5_perf_sel1 => [:ldq, :ctl_lsq_ex5_perf_sel1]
  port :ctl_lsq_ex5_perf_val2 => [:ldq, :ctl_lsq_ex5_perf_val2]
  port :ctl_lsq_ex5_perf_sel2 => [:ldq, :ctl_lsq_ex5_perf_sel2]
  port :ctl_lsq_ex5_perf_val3 => [:ldq, :ctl_lsq_ex5_perf_val3]
  port :ctl_lsq_ex5_perf_sel3 => [:ldq, :ctl_lsq_ex5_perf_sel3]
  port :ctl_lsq_ex5_not_touch => [:ldq, :ctl_lsq_ex5_not_touch]
  port :ex5_algebraic_q => [:ldq, :ctl_lsq_ex5_algebraic]
  port :ctl_lsq_ex5_class_id => [:ldq, :ctl_lsq_ex5_class_id]
  port :ctl_lsq_ex5_dvc => [:ldq, :ctl_lsq_ex5_dvc]
  port :ctl_lsq_ex5_ttype => [:ldq, :ctl_lsq_ex5_ttype]
  port :ctl_lsq_ex5_dacrw => [:ldq, :ctl_lsq_ex5_dacrw]
  port [:ldq, :lsq_ctl_ex6_ldq_events] => :lsq_ctl_ex6_ldq_events
  port [:ldq, :lsq_perv_ex7_events] => :lsq_perv_ex7_events
  port [:ldq, :lsq_perv_ldq_events] => :lsq_perv_ldq_events
  port :ex7_thrd_id_q => [:ldq, :ctl_lsq_ex7_thrd_id]
  port :ctl_lsq_pf_empty => [:ldq, :ctl_lsq_pf_empty]
  port :ctl_lsq_spr_dvc1_dbg => [:ldq, :ctl_lsq_spr_dvc1_dbg]
  port :ctl_lsq_spr_dvc2_dbg => [:ldq, :ctl_lsq_spr_dvc2_dbg]
  port :ctl_lsq_spr_dbcr2_dvc1m => [:ldq, :ctl_lsq_spr_dbcr2_dvc1m]
  port :ctl_lsq_spr_dbcr2_dvc1be => [:ldq, :ctl_lsq_spr_dbcr2_dvc1be]
  port :ctl_lsq_spr_dbcr2_dvc2m => [:ldq, :ctl_lsq_spr_dbcr2_dvc2m]
  port :ctl_lsq_spr_dbcr2_dvc2be => [:ldq, :ctl_lsq_spr_dbcr2_dvc2be]
  port :ctl_lsq_dbg_int_en => [:ldq, :ctl_lsq_dbg_int_en]
  port :ctl_lsq_ldp_idle => [:ldq, :ctl_lsq_ldp_idle]
  port :stq_ldq_ex5_stq_restart => [:ldq, :stq_ldq_ex5_stq_restart]
  port :stq_ldq_ex5_stq_restart_miss => [:ldq, :stq_ldq_ex5_stq_restart_miss]
  port :stq_ldq_ex5_fwd_val => [:ldq, :stq_ldq_ex5_fwd_val]
  port :odq_ldq_resolved => [:ldq, :odq_ldq_resolved]
  port :odq_ldq_report_needed => [:ldq, :odq_ldq_report_needed]
  port :odq_ldq_report_itag => [:ldq, :odq_ldq_report_itag]
  port :odq_ldq_n_flush => [:ldq, :odq_ldq_n_flush]
  port :odq_ldq_np1_flush => [:ldq, :odq_ldq_np1_flush]
  port :odq_ldq_report_tid => [:ldq, :odq_ldq_report_tid]
  port :odq_ldq_report_dacrw => [:ldq, :odq_ldq_report_dacrw]
  port :odq_ldq_report_eccue => [:ldq, :odq_ldq_report_eccue]
  port :odq_ldq_report_pEvents => [:ldq, :odq_ldq_report_pEvents]
  port :odq_ldq_oldest_ld_tid => [:ldq, :odq_ldq_oldest_ld_tid]
  port :odq_ldq_oldest_ld_itag => [:ldq, :odq_ldq_oldest_ld_itag]
  port :odq_ldq_ex7_pfetch_blk => [:ldq, :odq_ldq_ex7_pfetch_blk]
  port :stq_ldq_empty => [:ldq, :stq_ldq_empty]
  port :iu_lq_cp_flush => [:ldq, :iu_lq_cp_flush]
  port :iu_lq_cp_next_itag => [:ldq, :iu_lq_cp_next_itag]
  port :arb_ldq_ldq_unit_sel => [:ldq, :arb_ldq_ldq_unit_sel]
  port :l2_lsq_resp_isComing => [:ldq, :l2_lsq_resp_isComing]
  port :l2_lsq_resp_val => [:ldq, :l2_lsq_resp_val]
  port :l2_lsq_resp_cTag => [:ldq, :l2_lsq_resp_cTag]
  port :l2_lsq_resp_qw => [:ldq, :l2_lsq_resp_qw]
  port :l2_lsq_resp_crit_qw => [:ldq, :l2_lsq_resp_crit_qw]
  port :l2_lsq_resp_l1_dump => [:ldq, :l2_lsq_resp_l1_dump]
  port :l2_lsq_resp_data => [:ldq, :l2_lsq_resp_data]
  port :l2_lsq_resp_ecc_err => [:ldq, :l2_lsq_resp_ecc_err]
  port :l2_lsq_resp_ecc_err_ue => [:ldq, :l2_lsq_resp_ecc_err_ue]
  port :xu_lq_spr_xucr0_cls => [:ldq, :xu_lq_spr_xucr0_cls]
  port :ctl_lsq_spr_lsucr0_lge => [:ldq, :ctl_lsq_spr_lsucr0_lge]
  port :ctl_lsq_spr_lsucr0_lca => [:ldq, :ctl_lsq_spr_lsucr0_lca]
  port :pc_lq_inj_relq_parity => [:ldq, :pc_lq_inj_relq_parity]
  port [:ldq, :ldq_stq_rel1_blk_store] => :ldq_stq_rel1_blk_store
  port [:ldq, :ldq_stq_ex5_ldm_hit] => :ldq_stq_ex5_ldm_hit
  port [:ldq, :ldq_stq_ex5_ldm_entry] => :ldq_stq_ex5_ldm_entry
  port [:ldq, :ldq_stq_ldm_cpl] => :ldq_stq_ldm_cpl
  port [:ldq, :ldq_stq_stq4_dir_upd] => :ldq_stq_stq4_dir_upd
  port [:ldq, :ldq_stq_stq4_cclass] => :ldq_stq_stq4_cclass
  port [:ldq, :lq_rv_itag2_vld] => :lq_rv_itag2_vld
  port [:ldq, :lq_rv_itag2] => :lq_rv_itag2
  port [:ldq, :ldq_rel2_byte_swap] => :ldq_rel2_byte_swap
  port [:ldq, :ldq_rel2_data] => :ldq_rel2_data
  port [:ldq, :ldq_odq_vld] => :ldq_odq_vld
  port [:ldq, :ldq_odq_pfetch_vld] => :ldq_odq_pfetch_vld
  port [:ldq, :ldq_odq_wimge_i] => :ldq_odq_wimge_i
  port [:ldq, :ldq_odq_ex6_pEvents] => :ldq_odq_ex6_pEvents
  port [:ldq, :ldq_odq_upd_val] => :ldq_odq_upd_val
  port [:ldq, :ldq_odq_upd_itag] => :ldq_odq_upd_itag
  port [:ldq, :ldq_odq_upd_nFlush] => :ldq_odq_upd_nFlush
  port [:ldq, :ldq_odq_upd_np1Flush] => :ldq_odq_upd_np1Flush
  port [:ldq, :ldq_odq_upd_tid] => :ldq_odq_upd_tid
  port [:ldq, :ldq_odq_upd_dacrw] => :ldq_odq_upd_dacrw
  port [:ldq, :ldq_odq_upd_eccue] => :ldq_odq_upd_eccue
  port [:ldq, :ldq_odq_upd_pEvents] => :ldq_odq_upd_pEvents
  port [:ldq, :lq1_iu_execute_vld] => :lq1_iu_execute_vld
  port [:ldq, :lq1_iu_itag] => :lq1_iu_itag
  port [:ldq, :lq1_iu_exception_val] => :lq1_iu_exception_val
  port [:ldq, :lq1_iu_exception] => :lq1_iu_exception
  port [:ldq, :lq1_iu_n_flush] => :lq1_iu_n_flush
  port [:ldq, :lq1_iu_np1_flush] => :lq1_iu_np1_flush
  port [:ldq, :lq1_iu_dacr_type] => :lq1_iu_dacr_type
  port [:ldq, :lq1_iu_dacrw] => :lq1_iu_dacrw
  port [:ldq, :lq1_iu_perf_events] => :lq1_iu_perf_events
  port [:ldq, :ldq_hold_all_req] => :ldq_hold_all_req
  port [:ldq, :ldq_rv_set_hold] => :ldq_rv_set_hold
  port [:ldq, :ldq_rv_clr_hold] => :ldq_rv_clr_hold
  port [:ldq, :lsq_ctl_ex5_ldq_restart] => :lsq_ctl_ex5_ldq_restart
  port [:ldq, :ldq_arb_ld_req_pwrToken] => :ldq_arb_ld_req_pwrToken
  port [:ldq, :ldq_arb_ld_req_avail] => :ldq_arb_ld_req_avail
  port [:ldq, :ldq_arb_tid] => :ldq_arb_tid
  port [:ldq, :ldq_arb_usr_def] => :ldq_arb_usr_def
  port [:ldq, :ldq_arb_wimge] => :ldq_arb_wimge
  port [:ldq, :ldq_arb_p_addr] => :ldq_arb_p_addr
  port [:ldq, :ldq_arb_ttype] => :ldq_arb_ttype
  port [:ldq, :ldq_arb_opsize] => :ldq_arb_opsize
  port [:ldq, :ldq_arb_cTag] => :ldq_arb_cTag
  port [:ldq, :ldq_dat_stq1_stg_act] => :ldq_dat_stq1_stg_act
  port [:ldq, :lsq_dat_rel1_data_val] => :lsq_dat_rel1_data_val
  port [:ldq, :lsq_dat_rel1_qw] => :lsq_dat_rel1_qw
  port [:ldq, :ldq_ctl_stq1_stg_act] => :ldq_ctl_stq1_stg_act
  port [:ldq, :lsq_ctl_rel1_clr_val] => :lsq_ctl_rel1_clr_val
  port [:ldq, :lsq_ctl_rel1_set_val] => :lsq_ctl_rel1_set_val
  port [:ldq, :lsq_ctl_rel1_data_val] => :lsq_ctl_rel1_data_val
  port [:ldq, :lsq_ctl_rel1_thrd_id] => :lsq_ctl_rel1_thrd_id
  port [:ldq, :lsq_ctl_rel1_back_inv] => :lsq_ctl_rel1_back_inv
  port [:ldq, :lsq_ctl_rel1_tag] => :lsq_ctl_rel1_tag
  port [:ldq, :lsq_ctl_rel1_classid] => :lsq_ctl_rel1_classid
  port [:ldq, :lsq_ctl_rel1_lock_set] => :lsq_ctl_rel1_lock_set
  port [:ldq, :lsq_ctl_rel1_watch_set] => :lsq_ctl_rel1_watch_set
  port [:ldq, :lsq_ctl_rel2_blk_req] => :ldq_rel2_blk_req
  port [:ldq, :lsq_ctl_rel2_upd_val] => :lsq_ctl_rel2_upd_val
  port [:ldq, :lsq_ctl_rel3_l1dump_val] => :lsq_ctl_rel3_l1dump_val
  port [:ldq, :lsq_ctl_rel3_clr_relq] => :lsq_ctl_rel3_clr_relq
  port [:ldq, :ldq_arb_rel1_data_sel] => :ldq_arb_rel1_data_sel
  port [:ldq, :ldq_arb_rel1_axu_val] => :ldq_arb_rel1_axu_val
  port [:ldq, :ldq_arb_rel1_op_size] => :ldq_arb_rel1_op_size
  port [:ldq, :ldq_arb_rel1_addr] => :ldq_arb_rel1_addr
  port [:ldq, :ldq_arb_rel1_ci] => :ldq_arb_rel1_ci
  port [:ldq, :ldq_arb_rel1_byte_swap] => :ldq_arb_rel1_byte_swap
  port [:ldq, :ldq_arb_rel1_thrd_id] => :ldq_arb_rel1_thrd_id
  port [:ldq, :ldq_arb_rel1_data] => :ldq_arb_rel1_data
  port [:ldq, :ldq_arb_rel2_rdat_sel] => :ldq_arb_rel2_rdat_sel
  port [:ldq, :ldq_arb_rel2_rd_data] => :ldq_arb_rel2_rd_data
  port :arb_ldq_rel2_wrt_data => [:ldq, :arb_ldq_rel2_wrt_data]
  port [:ldq, :lsq_ctl_rel1_gpr_val] => :lsq_ctl_rel1_gpr_val
  port [:ldq, :lsq_ctl_rel1_ta_gpr] => :lsq_ctl_rel1_ta_gpr
  port [:ldq, :lsq_ctl_rel1_upd_gpr] => :lsq_ctl_rel1_upd_gpr
  port [:ldq, :lq_pc_err_invld_reld] => :lq_pc_err_invld_reld
  port [:ldq, :lq_pc_err_l2intrf_ecc] => :lq_pc_err_l2intrf_ecc
  port [:ldq, :lq_pc_err_l2intrf_ue] => :lq_pc_err_l2intrf_ue
  port [:ldq, :lq_pc_err_relq_parity] => :lq_pc_err_relq_parity
  port [:ldq, :lq_mm_lmq_stq_empty] => :lq_mm_lmq_stq_empty
  port [:ldq, :lq_xu_quiesce] => :lq_xu_quiesce
  port [:ldq, :lq_pc_ldq_quiesce] => :lq_pc_ldq_quiesce
  port [:ldq, :lq_pc_stq_quiesce] => :lq_pc_stq_quiesce
  port [:ldq, :lq_pc_pfetch_quiesce] => :lq_pc_pfetch_quiesce
  port :bo_enable_2 => [:ldq, :bo_enable_2]
  port :clkoff_dc_b => [:ldq, :clkoff_dc_b]
  port :g8t_clkoff_dc_b => [:ldq, :g8t_clkoff_dc_b]
  port :g8t_d_mode_dc => [:ldq, :g8t_d_mode_dc]
  port :g8t_delay_lclkr_dc => [:ldq, :g8t_delay_lclkr_dc]
  port :g8t_mpw1_dc_b => [:ldq, :g8t_mpw1_dc_b]
  port :g8t_mpw2_dc_b => [:ldq, :g8t_mpw2_dc_b]
  port :pc_lq_ccflush_dc => [:ldq, :pc_lq_ccflush_dc]
  port :an_ac_scan_dis_dc_b => [:ldq, :an_ac_scan_dis_dc_b]
  port :an_ac_scan_diag_dc => [:ldq, :an_ac_scan_diag_dc]
  port :an_ac_lbist_ary_wrt_thru_dc => [:ldq, :an_ac_lbist_ary_wrt_thru_dc]
  port :pc_lq_abist_ena_dc => [:ldq, :pc_lq_abist_ena_dc]
  port :pc_lq_abist_raw_dc_b => [:ldq, :pc_lq_abist_raw_dc_b]
  port :pc_lq_abist_wl64_comp_ena => [:ldq, :pc_lq_abist_wl64_comp_ena]
  port :pc_lq_abist_raddr_0 => [:ldq, :pc_lq_abist_raddr_0]
  port :pc_lq_abist_g8t_wenb => [:ldq, :pc_lq_abist_g8t_wenb]
  port :pc_lq_abist_g8t1p_renb_0 => [:ldq, :pc_lq_abist_g8t1p_renb_0]
  port :pc_lq_abist_g8t_dcomp => [:ldq, :pc_lq_abist_g8t_dcomp]
  port :pc_lq_abist_g8t_bw_1 => [:ldq, :pc_lq_abist_g8t_bw_1]
  port :pc_lq_abist_g8t_bw_0 => [:ldq, :pc_lq_abist_g8t_bw_0]
  port :pc_lq_abist_di_0 => [:ldq, :pc_lq_abist_di_0]
  port :pc_lq_abist_waddr_0 => [:ldq, :pc_lq_abist_waddr_0]
  port :pc_lq_bo_unload => [:ldq, :pc_lq_bo_unload]
  port :pc_lq_bo_repair => [:ldq, :pc_lq_bo_repair]
  port :pc_lq_bo_reset => [:ldq, :pc_lq_bo_reset]
  port :pc_lq_bo_shdata => [:ldq, :pc_lq_bo_shdata]
  port :ldq_pc_lq_bo_select => [:ldq, :pc_lq_bo_select]
  port [:ldq, :lq_pc_bo_fail] => :ldq_lq_pc_bo_fail
  port [:ldq, :lq_pc_bo_diagout] => :ldq_lq_pc_bo_diagout
  port :vdd => [:ldq, :vcs]
  port :vdd => [:ldq, :vdd]
  port :gnd => [:ldq, :gnd]
  port :clk => [:ldq, :clk]
  port :rst => [:ldq, :rst]
  port :sg_0 => [:ldq, :sg_0]
  port :func_sl_thold_0_b => [:ldq, :func_sl_thold_0_b]
  port :func_sl_force => [:ldq, :func_sl_force]
  port :func_nsl_thold_0_b => [:ldq, :func_nsl_thold_0_b]
  port :func_nsl_force => [:ldq, :func_nsl_force]
  port :abst_sl_thold_0 => [:ldq, :abst_sl_thold_0]
  port :ary_nsl_thold_0 => [:ldq, :ary_nsl_thold_0]
  port :time_sl_thold_0 => [:ldq, :time_sl_thold_0]
  port :repr_sl_thold_0 => [:ldq, :repr_sl_thold_0]
  port :bolt_sl_thold_0 => [:ldq, :bolt_sl_thold_0]
  port :d_mode_dc => [:ldq, :d_mode_dc]
  port :delay_lclkr_dc => [:ldq, :delay_lclkr_dc]
  port :mpw1_dc_b => [:ldq, :mpw1_dc_b]
  port :mpw2_dc_b => [:ldq, :mpw2_dc_b]
  port :ldq_scan_in => [:ldq, :scan_in]
  port :ldq_abst_scan_in => [:ldq, :abst_scan_in]
  port :ldq_time_scan_in => [:ldq, :time_scan_in]
  port :ldq_repr_scan_in => [:ldq, :repr_scan_in]
  port [:ldq, :scan_out] => :ldq_scan_out
  port [:ldq, :abst_scan_out] => :ldq_abst_scan_out
  port [:ldq, :time_scan_out] => :ldq_time_scan_out
  port [:ldq, :repr_scan_out] => :ldq_repr_scan_out

  instance :stq, LqStq
  port :rv_lq_rv1_i0_vld => [:stq, :rv_lq_rv1_i0_vld]
  port :rv_lq_rv1_i0_ucode_preissue => [:stq, :rv_lq_rv1_i0_ucode_preissue]
  port :rv_lq_rv1_i0_s3_t => [:stq, :rv_lq_rv1_i0_s3_t]
  port :rv_lq_rv1_i0_rte_sq => [:stq, :rv_lq_rv1_i0_rte_sq]
  port :rv_lq_rv1_i0_itag => [:stq, :rv_lq_rv1_i0_itag]
  port :rv_lq_rv1_i1_vld => [:stq, :rv_lq_rv1_i1_vld]
  port :rv_lq_rv1_i1_ucode_preissue => [:stq, :rv_lq_rv1_i1_ucode_preissue]
  port :rv_lq_rv1_i1_s3_t => [:stq, :rv_lq_rv1_i1_s3_t]
  port :rv_lq_rv1_i1_rte_sq => [:stq, :rv_lq_rv1_i1_rte_sq]
  port :rv_lq_rv1_i1_itag => [:stq, :rv_lq_rv1_i1_itag]
  port :rv_lq_vld => [:stq, :rv_lq_vld]
  port :rv_lq_isLoad => [:stq, :rv_lq_isLoad]
  port :xu1_lq_ex2_stq_val => [:stq, :xu1_lq_ex2_stq_val]
  port :xu1_lq_ex2_stq_itag => [:stq, :xu1_lq_ex2_stq_itag]
  port :xu1_lq_ex2_stq_dvc1_cmp => [:stq, :xu1_lq_ex2_stq_dvc1_cmp]
  port :xu1_lq_ex2_stq_dvc2_cmp => [:stq, :xu1_lq_ex2_stq_dvc2_cmp]
  port :ctl_lsq_ex4_xu1_data => [:stq, :ctl_lsq_ex4_xu1_data]
  port :xu1_lq_ex3_illeg_lswx => [:stq, :xu1_lq_ex3_illeg_lswx]
  port :xu1_lq_ex3_strg_noop => [:stq, :xu1_lq_ex3_strg_noop]
  port :xu_lq_axu_ex_stq_val => [:stq, :xu_lq_axu_ex_stq_val]
  port :xu_lq_axu_ex_stq_itag => [:stq, :xu_lq_axu_ex_stq_itag]
  port :xu_lq_axu_exp1_stq_data => [:stq, :xu_lq_axu_exp1_stq_data]
  port :ctl_lsq_ex2_itag => [:stq, :ctl_lsq_ex2_itag]
  port :ctl_lsq_ex2_thrd_id => [:stq, :ctl_lsq_ex2_thrd_id]
  port :ctl_lsq_ex3_byte_en => [:stq, :ctl_lsq_ex3_byte_en]
  port :ctl_lsq_ex3_p_addr => [:stq, :ctl_lsq_ex3_p_addr]
  port :ctl_lsq_ex3_algebraic => [:stq, :ctl_lsq_ex3_algebraic]
  port :ctl_lsq_ex2_streq_val => [:stq, :ctl_lsq_ex2_streq_val]
  port :ex4_streq_val => [:stq, :ctl_lsq_ex4_streq_val]
  port :ctl_lsq_ex3_ldreq_val => [:stq, :ctl_lsq_ex3_ldreq_val]
  port :ctl_lsq_ex3_pfetch_val => [:stq, :ctl_lsq_ex3_pfetch_val]
  port :ctl_lsq_ex3_wchkall_val => [:stq, :ctl_lsq_ex3_wchkall_val]
  port :ctl_lsq_ex3_opsize => [:stq, :ctl_lsq_ex3_opsize]
  port :ex4_p_addr => [:stq, :ctl_lsq_ex4_p_addr]
  port :ctl_lsq_ex4_cline_chk => [:stq, :ctl_lsq_ex4_cline_chk]
  port :ctl_lsq_ex4_wimge => [:stq, :ctl_lsq_ex4_wimge]
  port :ctl_lsq_ex4_byte_swap => [:stq, :ctl_lsq_ex4_byte_swap]
  port :ctl_lsq_ex4_is_sync => [:stq, :ctl_lsq_ex4_is_sync]
  port :ctl_lsq_ex4_all_thrd_chk => [:stq, :ctl_lsq_ex4_all_thrd_chk]
  port :ctl_lsq_ex4_is_store => [:stq, :ctl_lsq_ex4_is_store]
  port :ctl_lsq_ex4_is_resv => [:stq, :ctl_lsq_ex4_is_resv]
  port :ctl_lsq_ex4_is_mfgpr => [:stq, :ctl_lsq_ex4_is_mfgpr]
  port :ctl_lsq_ex4_is_icswxr => [:stq, :ctl_lsq_ex4_is_icswxr]
  port :ctl_lsq_ex4_is_icbi => [:stq, :ctl_lsq_ex4_is_icbi]
  port :ctl_lsq_ex4_is_inval_op => [:stq, :ctl_lsq_ex4_is_inval_op]
  port :ctl_lsq_ex4_dReq_val => [:stq, :ctl_lsq_ex4_dreq_val]
  port :ctl_lsq_ex4_has_data => [:stq, :ctl_lsq_ex4_has_data]
  port :ctl_lsq_ex4_send_l2 => [:stq, :ctl_lsq_ex4_send_l2]
  port :ctl_lsq_ex4_watch_clr => [:stq, :ctl_lsq_ex4_watch_clr]
  port :ctl_lsq_ex4_watch_clr_all => [:stq, :ctl_lsq_ex4_watch_clr_all]
  port :ctl_lsq_ex4_mtspr_trace => [:stq, :ctl_lsq_ex4_mtspr_trace]
  port :ctl_lsq_ex4_is_cinval => [:stq, :ctl_lsq_ex4_is_cinval]
  port :ctl_lsq_ex5_lock_clr => [:stq, :ctl_lsq_ex5_lock_clr]
  port :ctl_lsq_ex5_ttype => [:stq, :ctl_lsq_ex5_ttype]
  port :ctl_lsq_ex5_axu_val => [:stq, :ctl_lsq_ex5_axu_val]
  port :ctl_lsq_ex5_is_epid => [:stq, :ctl_lsq_ex5_is_epid]
  port :ctl_lsq_ex5_usr_def => [:stq, :ctl_lsq_ex5_usr_def]
  port :ctl_lsq_ex5_l_fld => [:stq, :ctl_lsq_ex5_l_fld]
  port :ctl_lsq_ex5_tgpr => [:stq, :ctl_lsq_ex5_tgpr]
  port :ctl_lsq_ex5_dvc => [:stq, :ctl_lsq_ex5_dvc]
  port :ctl_lsq_ex5_dacrw => [:stq, :ctl_lsq_ex5_dacrw]
  port :ctl_lsq_ex5_load_hit => [:stq, :ctl_lsq_ex5_load_hit]
  port :ctl_lsq_ex5_flush_req => [:stq, :ctl_lsq_ex5_flush_req]
  port :ctl_lsq_rv1_dir_rd_val => [:stq, :ctl_lsq_rv1_dir_rd_val]
  port :ldq_stq_ldm_cpl => [:stq, :ldq_stq_ldm_cpl]
  port :ldq_stq_ex5_ldm_hit => [:stq, :ldq_stq_ex5_ldm_hit]
  port :ldq_stq_ex5_ldm_entry => [:stq, :ldq_stq_ex5_ldm_entry]
  port :ldq_stq_stq4_dir_upd => [:stq, :ldq_stq_stq4_dir_upd]
  port :ldq_stq_stq4_cclass => [:stq, :ldq_stq_stq4_cclass]
  port [:stq, :stq_odq_i0_stTag] => :stq_odq_i0_stTag
  port [:stq, :stq_odq_i1_stTag] => :stq_odq_i1_stTag
  port [:stq, :stq_odq_stq4_stTag_inval] => :stq_odq_stq4_stTag_inval
  port [:stq, :stq_odq_stq4_stTag] => :stq_odq_stq4_stTag
  port :odq_stq_ex2_nxt_oldest_val => [:stq, :odq_stq_ex2_nxt_oldest_val]
  port :odq_stq_ex2_nxt_oldest_stTag => [:stq, :odq_stq_ex2_nxt_oldest_stTag]
  port :odq_stq_ex2_nxt_youngest_val => [:stq, :odq_stq_ex2_nxt_youngest_val]
  port :odq_stq_ex2_nxt_youngest_stTag => [:stq, :odq_stq_ex2_nxt_youngest_stTag]
  port :odq_stq_resolved => [:stq, :odq_stq_resolved]
  port :odq_stq_stTag => [:stq, :odq_stq_stTag]
  port :ctl_lsq_spr_dvc1_dbg => [:stq, :ctl_lsq_spr_dvc1_dbg]
  port :ctl_lsq_spr_dvc2_dbg => [:stq, :ctl_lsq_spr_dvc2_dbg]
  port :ctl_lsq_spr_dbcr2_dvc1m => [:stq, :ctl_lsq_spr_dbcr2_dvc1m]
  port :ctl_lsq_spr_dbcr2_dvc1be => [:stq, :ctl_lsq_spr_dbcr2_dvc1be]
  port :ctl_lsq_spr_dbcr2_dvc2m => [:stq, :ctl_lsq_spr_dbcr2_dvc2m]
  port :ctl_lsq_spr_dbcr2_dvc2be => [:stq, :ctl_lsq_spr_dbcr2_dvc2be]
  port :ctl_lsq_dbg_int_en => [:stq, :ctl_lsq_dbg_int_en]
  port :iu_lq_recirc_val => [:stq, :iu_lq_cp_next_val]
  port :iu_lq_cp_next_itag => [:stq, :iu_lq_cp_next_itag]
  port :iu_lq_cp_flush => [:stq, :iu_lq_cp_flush]
  port :iu_lq_i0_completed => [:stq, :iu_lq_i0_completed]
  port :iu_lq_i0_completed_itag => [:stq, :iu_lq_i0_completed_itag]
  port :iu_lq_i1_completed => [:stq, :iu_lq_i1_completed]
  port :iu_lq_i1_completed_itag => [:stq, :iu_lq_i1_completed_itag]
  port [:stq, :lsq_ctl_stq_cpl_ready] => :lsq_ctl_stq_cpl_ready
  port [:stq, :lsq_ctl_stq_cpl_ready_itag] => :lsq_ctl_stq_cpl_ready_itag
  port [:stq, :lsq_ctl_stq_cpl_ready_tid] => :lsq_ctl_stq_cpl_ready_tid
  port [:stq, :lsq_ctl_stq_n_flush] => :lsq_ctl_stq_n_flush
  port [:stq, :lsq_ctl_stq_np1_flush] => :lsq_ctl_stq_np1_flush
  port [:stq, :lsq_ctl_stq_exception_val] => :lsq_ctl_stq_exception_val
  port [:stq, :lsq_ctl_stq_exception] => :lsq_ctl_stq_exception
  port [:stq, :lsq_ctl_stq_dacrw] => :lsq_ctl_stq_dacrw
  port :ctl_lsq_stq_cpl_blk => [:stq, :ctl_lsq_stq_cpl_blk]
  port :ctl_lsq_ex_pipe_full => [:stq, :ctl_lsq_ex_pipe_full]
  port [:stq, :stq_ldq_empty] => :stq_ldq_empty
  port :arb_stq_cred_avail => [:stq, :arb_stq_cred_avail]
  port :xu_lq_spr_xucr0_cls => [:stq, :xu_lq_spr_xucr0_cls]
  port :iu_lq_spr_iucr0_icbi_ack => [:stq, :iu_lq_spr_iucr0_icbi_ack]
  port :ctl_lsq_spr_lsucr0_sca => [:stq, :ctl_lsq_spr_lsucr0_sca]
  port :ctl_lsq_spr_lsucr0_dfwd => [:stq, :ctl_lsq_spr_lsucr0_dfwd]
  port :ldq_stq_rel1_blk_store => [:stq, :ldq_stq_rel1_blk_store]
  port [:stq, :stq_hold_all_req] => :stq_hold_all_req
  port [:stq, :stq_rv_set_hold] => :stq_rv_set_hold
  port [:stq, :stq_rv_clr_hold] => :stq_rv_clr_hold
  port [:stq, :lsq_ctl_ex5_stq_restart] => :stq_ldq_ex5_stq_restart
  port [:stq, :lsq_ctl_ex5_stq_restart_miss] => :stq_ldq_ex5_stq_restart_miss
  port [:stq, :stq_arb_st_req_avail] => :stq_arb_st_req_avail
  port [:stq, :stq_arb_stq3_cmmt_val] => :stq_arb_stq3_cmmt_val
  port [:stq, :stq_arb_stq3_cmmt_reject] => :stq_arb_stq3_cmmt_reject
  port [:stq, :stq_arb_stq3_req_val] => :stq_arb_stq3_req_val
  port [:stq, :stq_arb_stq3_tid] => :stq_arb_stq3_tid
  port [:stq, :stq_arb_stq3_usrDef] => :stq_arb_stq3_usrDef
  port [:stq, :stq_arb_stq3_wimge] => :stq_arb_stq3_wimge
  port [:stq, :stq_arb_stq3_p_addr] => :stq_arb_stq3_p_addr
  port [:stq, :stq_arb_stq3_ttype] => :stq_arb_stq3_ttype
  port [:stq, :stq_arb_stq3_opSize] => :stq_arb_stq3_opSize
  port [:stq, :stq_arb_stq3_byteEn] => :stq_arb_stq3_byteEn
  port [:stq, :stq_arb_stq3_cTag] => :stq_arb_stq3_cTag
  port [:stq, :stq_arb_stq1_byte_swap] => :stq_arb_stq1_byte_swap
  port [:stq, :stq_arb_stq1_thrd_id] => :stq_arb_stq1_thrd_id
  port [:stq, :stq_dat_stq1_stg_act] => :stq_dat_stq1_stg_act
  port [:stq, :lsq_dat_stq1_val] => :lsq_dat_stq1_val
  port [:stq, :lsq_dat_stq1_mftgpr_val] => :lsq_dat_stq1_mftgpr_val
  port [:stq, :lsq_dat_stq1_store_val] => :lsq_dat_stq1_store_val
  port [:stq, :lsq_dat_stq1_byte_en] => :lsq_dat_stq1_byte_en
  port [:stq, :stq_arb_stq1_axu_val] => :stq_arb_stq1_axu_val
  port [:stq, :stq_arb_stq1_epid_val] => :stq_arb_stq1_epid_val
  port [:stq, :stq_arb_stq1_opSize] => :stq_arb_stq1_opSize
  port [:stq, :stq_arb_stq1_p_addr] => :stq_arb_stq1_p_addr
  port [:stq, :stq_arb_stq1_wimge_i] => :stq_arb_stq1_wimge_i
  port [:stq, :stq_arb_stq1_store_data] => :stq_arb_stq1_store_data
  port [:stq, :stq_ctl_stq1_stg_act] => :stq_ctl_stq1_stg_act
  port [:stq, :lsq_ctl_stq1_val] => :lsq_ctl_stq1_val
  port [:stq, :lsq_ctl_stq1_mftgpr_val] => :lsq_ctl_stq1_mftgpr_val
  port [:stq, :lsq_ctl_stq1_mfdpf_val] => :lsq_ctl_stq1_mfdpf_val
  port [:stq, :lsq_ctl_stq1_mfdpa_val] => :lsq_ctl_stq1_mfdpa_val
  port [:stq, :lsq_ctl_stq1_lock_clr] => :lsq_ctl_stq1_lock_clr
  port [:stq, :lsq_ctl_stq1_watch_clr] => :lsq_ctl_stq1_watch_clr
  port [:stq, :lsq_ctl_stq1_l_fld] => :lsq_ctl_stq1_l_fld
  port [:stq, :lsq_ctl_stq1_inval] => :lsq_ctl_stq1_inval
  port [:stq, :lsq_ctl_stq1_dci_val] => :lsq_ctl_stq1_dci_val
  port [:stq, :lsq_ctl_stq1_store_val] => :lsq_ctl_stq1_store_val
  port [:stq, :lsq_ctl_stq4_xucr0_cul] => :lsq_ctl_stq4_xucr0_cul
  port [:stq, :lsq_ctl_stq5_itag] => :lsq_ctl_stq5_itag
  port [:stq, :lsq_ctl_stq5_tgpr] => :lsq_ctl_stq5_tgpr
  port :ctl_lsq_stq4_perr_reject => [:stq, :ctl_lsq_stq4_perr_reject]
  port [:stq, :lsq_ctl_ex3_strg_val] => :lsq_ctl_ex3_strg_val
  port [:stq, :lsq_ctl_ex3_strg_noop] => :lsq_ctl_ex3_strg_noop
  port [:stq, :lsq_ctl_ex3_illeg_lswx] => :lsq_ctl_ex3_illeg_lswx
  port [:stq, :lsq_ctl_ex3_ct_val] => :lsq_ctl_ex3_ct_val
  port [:stq, :lsq_ctl_ex3_be_ct] => :lsq_ctl_ex3_be_ct
  port [:stq, :lsq_ctl_ex3_le_ct] => :lsq_ctl_ex3_le_ct
  port [:stq, :lsq_ctl_stq1_resv] => :lsq_ctl_stq1_resv
  port [:stq, :stq_stq2_blk_req] => :stq_stq2_blk_req
  port [:stq, :lsq_ctl_ex5_fwd_data] => :lsq_ctl_ex5_fwd_data
  port [:stq, :lsq_ctl_ex5_fwd_val] => :stq_ldq_ex5_fwd_val
  port [:stq, :lsq_ctl_ex6_stq_events] => :lsq_ctl_ex6_stq_events
  port [:stq, :lsq_perv_stq_events] => :lsq_perv_stq_events
  port [:stq, :lsq_ctl_sync_in_stq] => :lsq_ctl_sync_in_stq
  port [:stq, :lsq_ctl_sync_done] => :lsq_ctl_sync_done
  port [:stq, :sq_iu_credit_free] => :sq_iu_credit_free
  port :an_ac_sync_ack => [:stq, :an_ac_sync_ack]
  port [:stq, :lq_iu_icbi_val] => :lq_iu_icbi_val
  port [:stq, :lq_iu_icbi_addr] => :lq_iu_icbi_addr
  port :iu_lq_icbi_complete => [:stq, :iu_lq_icbi_complete]
  port [:stq, :lq_iu_ici_val] => :lq_iu_ici_val
  port :l2_back_inv_val_q => [:stq, :l2_back_inv_val]
  port :stq_l2_back_inv_addr => [:stq, :l2_back_inv_addr]
  port :an_ac_back_inv_q => [:stq, :an_ac_back_inv]
  port :an_ac_back_inv_target_bit3_q => [:stq, :an_ac_back_inv_target_bit3]
  port :stq_an_ac_back_inv_addr => [:stq, :an_ac_back_inv_addr]
  port :stq_an_ac_back_inv_addr_lo => [:stq, :an_ac_back_inv_addr_lo]
  port :an_ac_stcx_complete_q => [:stq, :an_ac_stcx_complete]
  port :an_ac_stcx_pass_q => [:stq, :an_ac_stcx_pass]
  port :an_ac_icbi_ack_q => [:stq, :an_ac_icbi_ack]
  port :an_ac_icbi_ack_thread_q => [:stq, :an_ac_icbi_ack_thread]
  port :an_ac_coreid_q => [:stq, :an_ac_coreid]
  port :xu_lq_xer_cp_rd => [:stq, :xu_lq_xer_cp_rd]
  port [:stq, :lq_xu_cr_l2_we] => :lq_xu_cr_l2_we
  port [:stq, :lq_xu_cr_l2_wa] => :lq_xu_cr_l2_wa
  port [:stq, :lq_xu_cr_l2_wd] => :lq_xu_cr_l2_wd
  port [:stq, :stq_arb_release_itag_vld] => :stq_arb_release_itag_vld
  port [:stq, :stq_arb_release_itag] => :stq_arb_release_itag
  port [:stq, :stq_arb_release_tid] => :stq_arb_release_tid
  port :vdd => [:stq, :vdd]
  port :gnd => [:stq, :gnd]
  port :clk => [:stq, :clk]
  port :rst => [:stq, :rst]
  port :sg_0 => [:stq, :sg_0]
  port :func_sl_thold_0_b => [:stq, :func_sl_thold_0_b]
  port :func_sl_force => [:stq, :func_sl_force]
  port :d_mode_dc => [:stq, :d_mode_dc]
  port :delay_lclkr_dc => [:stq, :delay_lclkr_dc]
  port :mpw1_dc_b => [:stq, :mpw1_dc_b]
  port :mpw2_dc_b => [:stq, :mpw2_dc_b]
  port :stq_scan_in => [:stq, :scan_in]
  port [:stq, :scan_out] => :stq_scan_out

  instance :imq, LqImq
  port :iu_lq_request => [:imq, :iu_lq_request]
  port :iu_lq_cTag => [:imq, :iu_lq_cTag]
  port :iu_lq_ra => [:imq, :iu_lq_ra]
  port :iu_lq_wimge => [:imq, :iu_lq_wimge]
  port :iu_lq_userdef => [:imq, :iu_lq_userdef]
  port :mm_lq_lsu_req => [:imq, :mm_lq_lsu_req]
  port :mm_lq_lsu_ttype => [:imq, :mm_lq_lsu_ttype]
  port :mm_lq_lsu_wimge => [:imq, :mm_lq_lsu_wimge]
  port :mm_lq_lsu_u => [:imq, :mm_lq_lsu_u]
  port :mm_lq_lsu_addr => [:imq, :mm_lq_lsu_addr]
  port :mm_lq_lsu_lpid => [:imq, :mm_lq_lsu_lpid]
  port :mm_lq_lsu_gs => [:imq, :mm_lq_lsu_gs]
  port :mm_lq_lsu_ind => [:imq, :mm_lq_lsu_ind]
  port :mm_lq_lsu_lbit => [:imq, :mm_lq_lsu_lbit]
  port [:imq, :lq_mm_lsu_token] => :lq_mm_lsu_token
  port :arb_imq_iuq_unit_sel => [:imq, :arb_imq_iuq_unit_sel]
  port :arb_imq_mmq_unit_sel => [:imq, :arb_imq_mmq_unit_sel]
  port [:imq, :imq_arb_iuq_ld_req_avail] => :imq_arb_iuq_ld_req_avail
  port [:imq, :imq_arb_iuq_tid] => :imq_arb_iuq_tid
  port [:imq, :imq_arb_iuq_usr_def] => :imq_arb_iuq_usr_def
  port [:imq, :imq_arb_iuq_wimge] => :imq_arb_iuq_wimge
  port [:imq, :imq_arb_iuq_p_addr] => :imq_arb_iuq_p_addr
  port [:imq, :imq_arb_iuq_ttype] => :imq_arb_iuq_ttype
  port [:imq, :imq_arb_iuq_opSize] => :imq_arb_iuq_opSize
  port [:imq, :imq_arb_iuq_cTag] => :imq_arb_iuq_cTag
  port [:imq, :imq_arb_mmq_ld_req_avail] => :imq_arb_mmq_ld_req_avail
  port [:imq, :imq_arb_mmq_st_req_avail] => :imq_arb_mmq_st_req_avail
  port [:imq, :imq_arb_mmq_tid] => :imq_arb_mmq_tid
  port [:imq, :imq_arb_mmq_usr_def] => :imq_arb_mmq_usr_def
  port [:imq, :imq_arb_mmq_wimge] => :imq_arb_mmq_wimge
  port [:imq, :imq_arb_mmq_p_addr] => :imq_arb_mmq_p_addr
  port [:imq, :imq_arb_mmq_ttype] => :imq_arb_mmq_ttype
  port [:imq, :imq_arb_mmq_opSize] => :imq_arb_mmq_opSize
  port [:imq, :imq_arb_mmq_cTag] => :imq_arb_mmq_cTag
  port [:imq, :imq_arb_mmq_st_data] => :imq_arb_mmq_st_data
  port :vdd => [:imq, :vdd]
  port :gnd => [:imq, :gnd]
  port :clk => [:imq, :clk]
  port :rst => [:imq, :rst]
  port :sg_0 => [:imq, :sg_0]
  port :func_sl_thold_0_b => [:imq, :func_sl_thold_0_b]
  port :func_sl_force => [:imq, :func_sl_force]
  port :func_slp_sl_thold_0_b => [:imq, :func_slp_sl_thold_0_b]
  port :func_slp_sl_force => [:imq, :func_slp_sl_force]
  port :d_mode_dc => [:imq, :d_mode_dc]
  port :delay_lclkr_dc => [:imq, :delay_lclkr_dc]
  port :mpw1_dc_b => [:imq, :mpw1_dc_b]
  port :mpw2_dc_b => [:imq, :mpw2_dc_b]
  port :imq_scan_in => [:imq, :scan_in]
  port [:imq, :scan_out] => :imq_scan_out

  instance :arb, LqArb
  port :imq_arb_iuq_ld_req_avail => [:arb, :imq_arb_iuq_ld_req_avail]
  port :imq_arb_iuq_tid => [:arb, :imq_arb_iuq_tid]
  port :imq_arb_iuq_usr_def => [:arb, :imq_arb_iuq_usr_def]
  port :imq_arb_iuq_wimge => [:arb, :imq_arb_iuq_wimge]
  port :imq_arb_iuq_p_addr => [:arb, :imq_arb_iuq_p_addr]
  port :imq_arb_iuq_ttype => [:arb, :imq_arb_iuq_ttype]
  port :imq_arb_iuq_opSize => [:arb, :imq_arb_iuq_opSize]
  port :imq_arb_iuq_cTag => [:arb, :imq_arb_iuq_cTag]
  port :imq_arb_mmq_ld_req_avail => [:arb, :imq_arb_mmq_ld_req_avail]
  port :imq_arb_mmq_st_req_avail => [:arb, :imq_arb_mmq_st_req_avail]
  port :imq_arb_mmq_tid => [:arb, :imq_arb_mmq_tid]
  port :imq_arb_mmq_usr_def => [:arb, :imq_arb_mmq_usr_def]
  port :imq_arb_mmq_wimge => [:arb, :imq_arb_mmq_wimge]
  port :imq_arb_mmq_p_addr => [:arb, :imq_arb_mmq_p_addr]
  port :imq_arb_mmq_ttype => [:arb, :imq_arb_mmq_ttype]
  port :imq_arb_mmq_opSize => [:arb, :imq_arb_mmq_opSize]
  port :imq_arb_mmq_cTag => [:arb, :imq_arb_mmq_cTag]
  port :imq_arb_mmq_st_data => [:arb, :imq_arb_mmq_st_data]
  port :ldq_arb_ld_req_pwrToken => [:arb, :ldq_arb_ld_req_pwrToken]
  port :ldq_arb_ld_req_avail => [:arb, :ldq_arb_ld_req_avail]
  port :ldq_arb_tid => [:arb, :ldq_arb_tid]
  port :ldq_arb_usr_def => [:arb, :ldq_arb_usr_def]
  port :ldq_arb_wimge => [:arb, :ldq_arb_wimge]
  port :ldq_arb_p_addr => [:arb, :ldq_arb_p_addr]
  port :ldq_arb_ttype => [:arb, :ldq_arb_ttype]
  port :ldq_arb_opsize => [:arb, :ldq_arb_opSize]
  port :ldq_arb_cTag => [:arb, :ldq_arb_cTag]
  port :stq_dat_stq1_stg_act => [:arb, :stq_arb_stq1_stg_act]
  port :stq_arb_st_req_avail => [:arb, :stq_arb_st_req_avail]
  port :stq_arb_stq3_cmmt_val => [:arb, :stq_arb_stq3_cmmt_val]
  port :stq_arb_stq3_cmmt_reject => [:arb, :stq_arb_stq3_cmmt_reject]
  port :stq_arb_stq3_req_val => [:arb, :stq_arb_stq3_req_val]
  port :stq_arb_stq3_tid => [:arb, :stq_arb_stq3_tid]
  port :stq_arb_stq3_usrDef => [:arb, :stq_arb_stq3_usrDef]
  port :stq_arb_stq3_wimge => [:arb, :stq_arb_stq3_wimge]
  port :stq_arb_stq3_p_addr => [:arb, :stq_arb_stq3_p_addr]
  port :stq_arb_stq3_ttype => [:arb, :stq_arb_stq3_ttype]
  port :stq_arb_stq3_opSize => [:arb, :stq_arb_stq3_opSize]
  port :stq_arb_stq3_byteEn => [:arb, :stq_arb_stq3_byteEn]
  port :stq_arb_stq3_cTag => [:arb, :stq_arb_stq3_cTag]
  port :dat_lsq_stq4_128data => [:arb, :dat_lsq_stq4_128data]
  port :ldq_ctl_stq1_stg_act => [:arb, :ldq_arb_rel1_stg_act]
  port :ldq_arb_rel1_data_sel => [:arb, :ldq_arb_rel1_data_sel]
  port :ldq_arb_rel1_data => [:arb, :ldq_arb_rel1_data]
  port :ldq_stq_rel1_blk_store => [:arb, :ldq_arb_rel1_blk_store]
  port :ldq_arb_rel1_axu_val => [:arb, :ldq_arb_rel1_axu_val]
  port :ldq_arb_rel1_op_size => [:arb, :ldq_arb_rel1_op_size]
  port :ldq_arb_rel1_addr => [:arb, :ldq_arb_rel1_addr]
  port :ldq_arb_rel1_ci => [:arb, :ldq_arb_rel1_ci]
  port :ldq_arb_rel1_byte_swap => [:arb, :ldq_arb_rel1_byte_swap]
  port :ldq_arb_rel1_thrd_id => [:arb, :ldq_arb_rel1_thrd_id]
  port :ldq_arb_rel2_rdat_sel => [:arb, :ldq_arb_rel2_rdat_sel]
  port :stq_arb_stq1_axu_val => [:arb, :stq_arb_stq1_axu_val]
  port :stq_arb_stq1_epid_val => [:arb, :stq_arb_stq1_epid_val]
  port :stq_arb_stq1_opSize => [:arb, :stq_arb_stq1_opSize]
  port :stq_arb_stq1_p_addr => [:arb, :stq_arb_stq1_p_addr]
  port :stq_arb_stq1_wimge_i => [:arb, :stq_arb_stq1_wimge_i]
  port :stq_arb_stq1_store_data => [:arb, :stq_arb_stq1_store_data]
  port :stq_arb_stq1_byte_swap => [:arb, :stq_arb_stq1_byte_swap]
  port :stq_arb_stq1_thrd_id => [:arb, :stq_arb_stq1_thrd_id]
  port :stq_arb_release_itag_vld => [:arb, :stq_arb_release_itag_vld]
  port :stq_arb_release_itag => [:arb, :stq_arb_release_itag]
  port :stq_arb_release_tid => [:arb, :stq_arb_release_tid]
  port :an_ac_req_ld_pop_q => [:arb, :l2_lsq_req_ld_pop]
  port :an_ac_req_st_pop_q => [:arb, :l2_lsq_req_st_pop]
  port :an_ac_req_st_gather_q => [:arb, :l2_lsq_req_st_gather]
  port :ctl_lsq_stq3_icswx_data => [:arb, :ctl_lsq_stq3_icswx_data]
  port :ldq_arb_rel2_rd_data => [:arb, :ldq_arb_rel2_rd_data]
  port [:arb, :arb_ldq_rel2_wrt_data] => :arb_ldq_rel2_wrt_data
  port [:arb, :arb_stq_cred_avail] => :arb_stq_cred_avail
  port [:arb, :arb_ldq_ldq_unit_sel] => :arb_ldq_ldq_unit_sel
  port [:arb, :arb_imq_iuq_unit_sel] => :arb_imq_iuq_unit_sel
  port [:arb, :arb_imq_mmq_unit_sel] => :arb_imq_mmq_unit_sel
  port [:arb, :lsq_ctl_stq1_axu_val] => :lsq_ctl_stq1_axu_val
  port [:arb, :lsq_ctl_stq1_epid_val] => :lsq_ctl_stq1_epid_val
  port [:arb, :lsq_dat_stq1_le_mode] => :lsq_dat_stq1_le_mode
  port [:arb, :lsq_dat_stq1_op_size] => :lsq_dat_stq1_op_size
  port [:arb, :lsq_dat_stq1_addr] => :lsq_dat_stq1_addr
  port [:arb, :lsq_dat_stq2_store_data] => :lsq_dat_stq2_store_data
  port [:arb, :lsq_ctl_stq1_addr] => :lsq_ctl_stq1_addr
  port [:arb, :lsq_ctl_stq1_ci] => :lsq_ctl_stq1_ci
  port [:arb, :lsq_ctl_stq1_thrd_id] => :lsq_ctl_stq1_thrd_id
  port [:arb, :lsq_ctl_stq_release_itag_vld] => :lsq_ctl_stq_release_itag_vld
  port [:arb, :lsq_ctl_stq_release_itag] => :lsq_ctl_stq_release_itag
  port [:arb, :lsq_ctl_stq_release_tid] => :lsq_ctl_stq_release_tid
  port [:arb, :lsq_l2_pwrToken] => :lsq_l2_pwrToken
  port [:arb, :lsq_l2_valid] => :lsq_l2_valid
  port [:arb, :lsq_l2_tid] => :lsq_l2_tid
  port [:arb, :lsq_l2_p_addr] => :lsq_l2_p_addr
  port [:arb, :lsq_l2_wimge] => :lsq_l2_wimge
  port [:arb, :lsq_l2_usrDef] => :lsq_l2_usrDef
  port [:arb, :lsq_l2_byteEn] => :lsq_l2_byteEn
  port [:arb, :lsq_l2_ttype] => :lsq_l2_ttype
  port [:arb, :lsq_l2_opSize] => :lsq_l2_opSize
  port [:arb, :lsq_l2_coreTag] => :lsq_l2_coreTag
  port [:arb, :lsq_l2_dataToken] => :lsq_l2_dataToken
  port [:arb, :lsq_l2_st_data] => :lsq_l2_st_data
  port :ctl_lsq_spr_lsucr0_b2b => [:arb, :ctl_lsq_spr_lsucr0_b2b]
  port :xu_lq_spr_xucr0_cred => [:arb, :xu_lq_spr_xucr0_cred]
  port :xu_lq_spr_xucr0_cls => [:arb, :xu_lq_spr_xucr0_cls]
  port [:arb, :lq_pc_err_l2credit_overrun] => :lq_pc_err_l2credit_overrun
  port :vdd => [:arb, :vdd]
  port :gnd => [:arb, :gnd]
  port :clk => [:arb, :clk]
  port :rst => [:arb, :rst]
  port :sg_0 => [:arb, :sg_0]
  port :func_sl_thold_0_b => [:arb, :func_sl_thold_0_b]
  port :func_sl_force => [:arb, :func_sl_force]
  port :func_slp_sl_thold_0_b => [:arb, :func_slp_sl_thold_0_b]
  port :func_slp_sl_force => [:arb, :func_slp_sl_force]
  port :d_mode_dc => [:arb, :d_mode_dc]
  port :delay_lclkr_dc => [:arb, :delay_lclkr_dc]
  port :mpw1_dc_b => [:arb, :mpw1_dc_b]
  port :mpw2_dc_b => [:arb, :mpw2_dc_b]
  port :arb_scan_in => [:arb, :scan_in]
  port [:arb, :scan_out] => :arb_func_scan_out

  instance :ldq_odq_inv_reg, TriRlmlatchP
  port :vdd => [:ldq_odq_inv_reg, :vd]
  port :gnd => [:ldq_odq_inv_reg, :gd]
  port :clk => [:ldq_odq_inv_reg, :clk]
  port :rst => [:ldq_odq_inv_reg, :rst]
  port :tiup => [:ldq_odq_inv_reg, :act]
  port :func_sl_force => [:ldq_odq_inv_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_odq_inv_reg, :thold_b]
  port :d_mode_dc => [:ldq_odq_inv_reg, :d_mode]
  port :sg_0 => [:ldq_odq_inv_reg, :sg]
  port :delay_lclkr_dc => [:ldq_odq_inv_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_odq_inv_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_odq_inv_reg, :mpw2_b]
  port :ldq_odq_inv_reg_scin => [:ldq_odq_inv_reg, :scin]
  port :ldq_odq_inv_d => [:ldq_odq_inv_reg, :din]
  port [:ldq_odq_inv_reg, :scout] => :ldq_odq_inv_reg_scout
  port [:ldq_odq_inv_reg, :dout] => :ldq_odq_inv_q

  instance :ldq_odq_addr_reg, TriRlmregP46
  port :vdd => [:ldq_odq_addr_reg, :vd]
  port :gnd => [:ldq_odq_addr_reg, :gd]
  port :clk => [:ldq_odq_addr_reg, :clk]
  port :rst => [:ldq_odq_addr_reg, :rst]
  port :tiup => [:ldq_odq_addr_reg, :act]
  port :func_sl_force => [:ldq_odq_addr_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_odq_addr_reg, :thold_b]
  port :d_mode_dc => [:ldq_odq_addr_reg, :d_mode]
  port :sg_0 => [:ldq_odq_addr_reg, :sg]
  port :delay_lclkr_dc => [:ldq_odq_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_odq_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_odq_addr_reg, :mpw2_b]
  port :ldq_odq_addr_reg_scin => [:ldq_odq_addr_reg, :scin]
  port :ldq_odq_addr_d => [:ldq_odq_addr_reg, :din]
  port [:ldq_odq_addr_reg, :scout] => :ldq_odq_addr_reg_scout
  port [:ldq_odq_addr_reg, :dout] => :ldq_odq_addr_q

  instance :ldq_odq_itag_reg, TriRlmregP31
  port :vdd => [:ldq_odq_itag_reg, :vd]
  port :gnd => [:ldq_odq_itag_reg, :gd]
  port :clk => [:ldq_odq_itag_reg, :clk]
  port :rst => [:ldq_odq_itag_reg, :rst]
  port :tiup => [:ldq_odq_itag_reg, :act]
  port :func_sl_force => [:ldq_odq_itag_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_odq_itag_reg, :thold_b]
  port :d_mode_dc => [:ldq_odq_itag_reg, :d_mode]
  port :sg_0 => [:ldq_odq_itag_reg, :sg]
  port :delay_lclkr_dc => [:ldq_odq_itag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_odq_itag_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_odq_itag_reg, :mpw2_b]
  port :ldq_odq_itag_reg_scin => [:ldq_odq_itag_reg, :scin]
  port :ldq_odq_itag_d => [:ldq_odq_itag_reg, :din]
  port [:ldq_odq_itag_reg, :scout] => :ldq_odq_itag_reg_scout
  port [:ldq_odq_itag_reg, :dout] => :ldq_odq_itag_q

  instance :ldq_odq_cline_chk_reg, TriRlmlatchP
  port :vdd => [:ldq_odq_cline_chk_reg, :vd]
  port :gnd => [:ldq_odq_cline_chk_reg, :gd]
  port :clk => [:ldq_odq_cline_chk_reg, :clk]
  port :rst => [:ldq_odq_cline_chk_reg, :rst]
  port :tiup => [:ldq_odq_cline_chk_reg, :act]
  port :func_sl_force => [:ldq_odq_cline_chk_reg, :force_t]
  port :func_sl_thold_0_b => [:ldq_odq_cline_chk_reg, :thold_b]
  port :d_mode_dc => [:ldq_odq_cline_chk_reg, :d_mode]
  port :sg_0 => [:ldq_odq_cline_chk_reg, :sg]
  port :delay_lclkr_dc => [:ldq_odq_cline_chk_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ldq_odq_cline_chk_reg, :mpw1_b]
  port :mpw2_dc_b => [:ldq_odq_cline_chk_reg, :mpw2_b]
  port :ldq_odq_cline_chk_reg_scin => [:ldq_odq_cline_chk_reg, :scin]
  port :ldq_odq_cline_chk_d => [:ldq_odq_cline_chk_reg, :din]
  port [:ldq_odq_cline_chk_reg, :scout] => :ldq_odq_cline_chk_reg_scout
  port [:ldq_odq_cline_chk_reg, :dout] => :ldq_odq_cline_chk_q

  instance :ex3_itag_reg, TriRlmregP31
  port :vdd => [:ex3_itag_reg, :vd]
  port :gnd => [:ex3_itag_reg, :gd]
  port :clk => [:ex3_itag_reg, :clk]
  port :rst => [:ex3_itag_reg, :rst]
  port :tiup => [:ex3_itag_reg, :act]
  port :func_sl_force => [:ex3_itag_reg, :force_t]
  port :func_sl_thold_0_b => [:ex3_itag_reg, :thold_b]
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
  port :tiup => [:ex4_itag_reg, :act]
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

  instance :ex4_byte_en_reg, TriRlmregP47
  port :vdd => [:ex4_byte_en_reg, :vd]
  port :gnd => [:ex4_byte_en_reg, :gd]
  port :clk => [:ex4_byte_en_reg, :clk]
  port :rst => [:ex4_byte_en_reg, :rst]
  port :tiup => [:ex4_byte_en_reg, :act]
  port :func_sl_force => [:ex4_byte_en_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_byte_en_reg, :thold_b]
  port :d_mode_dc => [:ex4_byte_en_reg, :d_mode]
  port :sg_0 => [:ex4_byte_en_reg, :sg]
  port :delay_lclkr_dc => [:ex4_byte_en_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_byte_en_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_byte_en_reg, :mpw2_b]
  port :ex4_byte_en_reg_scin => [:ex4_byte_en_reg, :scin]
  port :ex4_byte_en_d => [:ex4_byte_en_reg, :din]
  port [:ex4_byte_en_reg, :scout] => :ex4_byte_en_reg_scout
  port [:ex4_byte_en_reg, :dout] => :ex4_byte_en_q

  instance :ex5_byte_en_reg, TriRlmregP47
  port :vdd => [:ex5_byte_en_reg, :vd]
  port :gnd => [:ex5_byte_en_reg, :gd]
  port :clk => [:ex5_byte_en_reg, :clk]
  port :rst => [:ex5_byte_en_reg, :rst]
  port :tiup => [:ex5_byte_en_reg, :act]
  port :func_sl_force => [:ex5_byte_en_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_byte_en_reg, :thold_b]
  port :d_mode_dc => [:ex5_byte_en_reg, :d_mode]
  port :sg_0 => [:ex5_byte_en_reg, :sg]
  port :delay_lclkr_dc => [:ex5_byte_en_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_byte_en_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_byte_en_reg, :mpw2_b]
  port :ex5_byte_en_reg_scin => [:ex5_byte_en_reg, :scin]
  port :ex5_byte_en_d => [:ex5_byte_en_reg, :din]
  port [:ex5_byte_en_reg, :scout] => :ex5_byte_en_reg_scout
  port [:ex5_byte_en_reg, :dout] => :ex5_byte_en_q

  instance :ex4_p_addr_reg, TriRlmregP3
  port :vdd => [:ex4_p_addr_reg, :vd]
  port :gnd => [:ex4_p_addr_reg, :gd]
  port :clk => [:ex4_p_addr_reg, :clk]
  port :rst => [:ex4_p_addr_reg, :rst]
  port :tiup => [:ex4_p_addr_reg, :act]
  port :func_sl_force => [:ex4_p_addr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_p_addr_reg, :thold_b]
  port :d_mode_dc => [:ex4_p_addr_reg, :d_mode]
  port :sg_0 => [:ex4_p_addr_reg, :sg]
  port :delay_lclkr_dc => [:ex4_p_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_p_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_p_addr_reg, :mpw2_b]
  port :ex4_p_addr_reg_scin => [:ex4_p_addr_reg, :scin]
  port :ex4_p_addr_d => [:ex4_p_addr_reg, :din]
  port [:ex4_p_addr_reg, :scout] => :ex4_p_addr_reg_scout
  port [:ex4_p_addr_reg, :dout] => :ex4_p_addr_q

  instance :ex4_thrd_id_reg, TriRlmregP29
  port :vdd => [:ex4_thrd_id_reg, :vd]
  port :gnd => [:ex4_thrd_id_reg, :gd]
  port :clk => [:ex4_thrd_id_reg, :clk]
  port :rst => [:ex4_thrd_id_reg, :rst]
  port :tiup => [:ex4_thrd_id_reg, :act]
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

  instance :ex5_thrd_id_reg, TriRlmregP29
  port :vdd => [:ex5_thrd_id_reg, :vd]
  port :gnd => [:ex5_thrd_id_reg, :gd]
  port :clk => [:ex5_thrd_id_reg, :clk]
  port :rst => [:ex5_thrd_id_reg, :rst]
  port :tiup => [:ex5_thrd_id_reg, :act]
  port :func_sl_force => [:ex5_thrd_id_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_thrd_id_reg, :thold_b]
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
  port :tiup => [:ex6_thrd_id_reg, :act]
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

  instance :ex7_thrd_id_reg, TriRlmregP29
  port :vdd => [:ex7_thrd_id_reg, :vd]
  port :gnd => [:ex7_thrd_id_reg, :gd]
  port :clk => [:ex7_thrd_id_reg, :clk]
  port :rst => [:ex7_thrd_id_reg, :rst]
  port :tiup => [:ex7_thrd_id_reg, :act]
  port :func_sl_force => [:ex7_thrd_id_reg, :force_t]
  port :func_sl_thold_0_b => [:ex7_thrd_id_reg, :thold_b]
  port :d_mode_dc => [:ex7_thrd_id_reg, :d_mode]
  port :sg_0 => [:ex7_thrd_id_reg, :sg]
  port :delay_lclkr_dc => [:ex7_thrd_id_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex7_thrd_id_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex7_thrd_id_reg, :mpw2_b]
  port :ex7_thrd_id_reg_scin => [:ex7_thrd_id_reg, :scin]
  port :ex7_thrd_id_d => [:ex7_thrd_id_reg, :din]
  port [:ex7_thrd_id_reg, :scout] => :ex7_thrd_id_reg_scout
  port [:ex7_thrd_id_reg, :dout] => :ex7_thrd_id_q

  instance :ex4_algebraic_reg, TriRlmlatchP
  port :vdd => [:ex4_algebraic_reg, :vd]
  port :gnd => [:ex4_algebraic_reg, :gd]
  port :clk => [:ex4_algebraic_reg, :clk]
  port :rst => [:ex4_algebraic_reg, :rst]
  port :tiup => [:ex4_algebraic_reg, :act]
  port :func_sl_force => [:ex4_algebraic_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_algebraic_reg, :thold_b]
  port :d_mode_dc => [:ex4_algebraic_reg, :d_mode]
  port :sg_0 => [:ex4_algebraic_reg, :sg]
  port :delay_lclkr_dc => [:ex4_algebraic_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_algebraic_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_algebraic_reg, :mpw2_b]
  port :ex4_algebraic_reg_scin => [:ex4_algebraic_reg, :scin]
  port :ex4_algebraic_d => [:ex4_algebraic_reg, :din]
  port [:ex4_algebraic_reg, :scout] => :ex4_algebraic_reg_scout
  port [:ex4_algebraic_reg, :dout] => :ex4_algebraic_q

  instance :ex5_algebraic_reg, TriRlmlatchP
  port :vdd => [:ex5_algebraic_reg, :vd]
  port :gnd => [:ex5_algebraic_reg, :gd]
  port :clk => [:ex5_algebraic_reg, :clk]
  port :rst => [:ex5_algebraic_reg, :rst]
  port :tiup => [:ex5_algebraic_reg, :act]
  port :func_sl_force => [:ex5_algebraic_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_algebraic_reg, :thold_b]
  port :d_mode_dc => [:ex5_algebraic_reg, :d_mode]
  port :sg_0 => [:ex5_algebraic_reg, :sg]
  port :delay_lclkr_dc => [:ex5_algebraic_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_algebraic_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_algebraic_reg, :mpw2_b]
  port :ex5_algebraic_reg_scin => [:ex5_algebraic_reg, :scin]
  port :ex5_algebraic_d => [:ex5_algebraic_reg, :din]
  port [:ex5_algebraic_reg, :scout] => :ex5_algebraic_reg_scout
  port [:ex5_algebraic_reg, :dout] => :ex5_algebraic_q

  instance :ex4_opsize_reg, TriRlmregP22
  port :vdd => [:ex4_opsize_reg, :vd]
  port :gnd => [:ex4_opsize_reg, :gd]
  port :clk => [:ex4_opsize_reg, :clk]
  port :rst => [:ex4_opsize_reg, :rst]
  port :tiup => [:ex4_opsize_reg, :act]
  port :func_sl_force => [:ex4_opsize_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_opsize_reg, :thold_b]
  port :d_mode_dc => [:ex4_opsize_reg, :d_mode]
  port :sg_0 => [:ex4_opsize_reg, :sg]
  port :delay_lclkr_dc => [:ex4_opsize_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_opsize_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_opsize_reg, :mpw2_b]
  port :ex4_opsize_reg_scin => [:ex4_opsize_reg, :scin]
  port :ex4_opsize_d => [:ex4_opsize_reg, :din]
  port [:ex4_opsize_reg, :scout] => :ex4_opsize_reg_scout
  port [:ex4_opsize_reg, :dout] => :ex4_opsize_q

  instance :ex5_opsize_reg, TriRlmregP22
  port :vdd => [:ex5_opsize_reg, :vd]
  port :gnd => [:ex5_opsize_reg, :gd]
  port :clk => [:ex5_opsize_reg, :clk]
  port :rst => [:ex5_opsize_reg, :rst]
  port :tiup => [:ex5_opsize_reg, :act]
  port :func_sl_force => [:ex5_opsize_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_opsize_reg, :thold_b]
  port :d_mode_dc => [:ex5_opsize_reg, :d_mode]
  port :sg_0 => [:ex5_opsize_reg, :sg]
  port :delay_lclkr_dc => [:ex5_opsize_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_opsize_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_opsize_reg, :mpw2_b]
  port :ex5_opsize_reg_scin => [:ex5_opsize_reg, :scin]
  port :ex5_opsize_d => [:ex5_opsize_reg, :din]
  port [:ex5_opsize_reg, :scout] => :ex5_opsize_reg_scout
  port [:ex5_opsize_reg, :dout] => :ex5_opsize_q

  instance :ex5_dreq_val_reg, TriRlmlatchP
  port :vdd => [:ex5_dreq_val_reg, :vd]
  port :gnd => [:ex5_dreq_val_reg, :gd]
  port :clk => [:ex5_dreq_val_reg, :clk]
  port :rst => [:ex5_dreq_val_reg, :rst]
  port :tiup => [:ex5_dreq_val_reg, :act]
  port :func_sl_force => [:ex5_dreq_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_dreq_val_reg, :thold_b]
  port :d_mode_dc => [:ex5_dreq_val_reg, :d_mode]
  port :sg_0 => [:ex5_dreq_val_reg, :sg]
  port :delay_lclkr_dc => [:ex5_dreq_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_dreq_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_dreq_val_reg, :mpw2_b]
  port :ex5_dreq_val_reg_scin => [:ex5_dreq_val_reg, :scin]
  port :ex5_dreq_val_d => [:ex5_dreq_val_reg, :din]
  port [:ex5_dreq_val_reg, :scout] => :ex5_dreq_val_reg_scout
  port [:ex5_dreq_val_reg, :dout] => :ex5_dreq_val_q

  instance :spr_xucr0_cls_reg, TriRlmlatchP
  port :vdd => [:spr_xucr0_cls_reg, :vd]
  port :gnd => [:spr_xucr0_cls_reg, :gd]
  port :clk => [:spr_xucr0_cls_reg, :clk]
  port :rst => [:spr_xucr0_cls_reg, :rst]
  port :tiup => [:spr_xucr0_cls_reg, :act]
  port :func_sl_force => [:spr_xucr0_cls_reg, :force_t]
  port :func_sl_thold_0_b => [:spr_xucr0_cls_reg, :thold_b]
  port :d_mode_dc => [:spr_xucr0_cls_reg, :d_mode]
  port :sg_0 => [:spr_xucr0_cls_reg, :sg]
  port :delay_lclkr_dc => [:spr_xucr0_cls_reg, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xucr0_cls_reg, :mpw1_b]
  port :mpw2_dc_b => [:spr_xucr0_cls_reg, :mpw2_b]
  port :spr_xucr0_cls_reg_scin => [:spr_xucr0_cls_reg, :scin]
  port :spr_xucr0_cls_d => [:spr_xucr0_cls_reg, :din]
  port [:spr_xucr0_cls_reg, :scout] => :spr_xucr0_cls_reg_scout
  port [:spr_xucr0_cls_reg, :dout] => :spr_xucr0_cls_q

  instance :an_ac_req_ld_pop_reg, TriRlmlatchP
  port :vdd => [:an_ac_req_ld_pop_reg, :vd]
  port :gnd => [:an_ac_req_ld_pop_reg, :gd]
  port :clk => [:an_ac_req_ld_pop_reg, :clk]
  port :rst => [:an_ac_req_ld_pop_reg, :rst]
  port :tiup => [:an_ac_req_ld_pop_reg, :act]
  port :func_slp_sl_force => [:an_ac_req_ld_pop_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:an_ac_req_ld_pop_reg, :thold_b]
  port :d_mode_dc => [:an_ac_req_ld_pop_reg, :d_mode]
  port :sg_0 => [:an_ac_req_ld_pop_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_req_ld_pop_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_req_ld_pop_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_req_ld_pop_reg, :mpw2_b]
  port :an_ac_req_ld_pop_reg_scin => [:an_ac_req_ld_pop_reg, :scin]
  port :an_ac_req_ld_pop_d => [:an_ac_req_ld_pop_reg, :din]
  port [:an_ac_req_ld_pop_reg, :scout] => :an_ac_req_ld_pop_reg_scout
  port [:an_ac_req_ld_pop_reg, :dout] => :an_ac_req_ld_pop_q

  instance :an_ac_req_st_pop_reg, TriRlmlatchP
  port :vdd => [:an_ac_req_st_pop_reg, :vd]
  port :gnd => [:an_ac_req_st_pop_reg, :gd]
  port :clk => [:an_ac_req_st_pop_reg, :clk]
  port :rst => [:an_ac_req_st_pop_reg, :rst]
  port :tiup => [:an_ac_req_st_pop_reg, :act]
  port :func_slp_sl_force => [:an_ac_req_st_pop_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:an_ac_req_st_pop_reg, :thold_b]
  port :d_mode_dc => [:an_ac_req_st_pop_reg, :d_mode]
  port :sg_0 => [:an_ac_req_st_pop_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_req_st_pop_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_req_st_pop_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_req_st_pop_reg, :mpw2_b]
  port :an_ac_req_st_pop_reg_scin => [:an_ac_req_st_pop_reg, :scin]
  port :an_ac_req_st_pop_d => [:an_ac_req_st_pop_reg, :din]
  port [:an_ac_req_st_pop_reg, :scout] => :an_ac_req_st_pop_reg_scout
  port [:an_ac_req_st_pop_reg, :dout] => :an_ac_req_st_pop_q

  instance :an_ac_req_st_gather_reg, TriRlmlatchP
  port :vdd => [:an_ac_req_st_gather_reg, :vd]
  port :gnd => [:an_ac_req_st_gather_reg, :gd]
  port :clk => [:an_ac_req_st_gather_reg, :clk]
  port :rst => [:an_ac_req_st_gather_reg, :rst]
  port :tiup => [:an_ac_req_st_gather_reg, :act]
  port :func_slp_sl_force => [:an_ac_req_st_gather_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:an_ac_req_st_gather_reg, :thold_b]
  port :d_mode_dc => [:an_ac_req_st_gather_reg, :d_mode]
  port :sg_0 => [:an_ac_req_st_gather_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_req_st_gather_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_req_st_gather_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_req_st_gather_reg, :mpw2_b]
  port :an_ac_req_st_gather_reg_scin => [:an_ac_req_st_gather_reg, :scin]
  port :an_ac_req_st_gather_d => [:an_ac_req_st_gather_reg, :din]
  port [:an_ac_req_st_gather_reg, :scout] => :an_ac_req_st_gather_reg_scout
  port [:an_ac_req_st_gather_reg, :dout] => :an_ac_req_st_gather_q

  instance :an_ac_reld_data_vld_reg, TriRlmlatchP
  port :vdd => [:an_ac_reld_data_vld_reg, :vd]
  port :gnd => [:an_ac_reld_data_vld_reg, :gd]
  port :clk => [:an_ac_reld_data_vld_reg, :clk]
  port :rst => [:an_ac_reld_data_vld_reg, :rst]
  port :tiup => [:an_ac_reld_data_vld_reg, :act]
  port :func_sl_force => [:an_ac_reld_data_vld_reg, :force_t]
  port :func_sl_thold_0_b => [:an_ac_reld_data_vld_reg, :thold_b]
  port :d_mode_dc => [:an_ac_reld_data_vld_reg, :d_mode]
  port :sg_0 => [:an_ac_reld_data_vld_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_reld_data_vld_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_reld_data_vld_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_reld_data_vld_reg, :mpw2_b]
  port :an_ac_reld_data_vld_reg_scin => [:an_ac_reld_data_vld_reg, :scin]
  port :an_ac_reld_data_vld_d => [:an_ac_reld_data_vld_reg, :din]
  port [:an_ac_reld_data_vld_reg, :scout] => :an_ac_reld_data_vld_reg_scout
  port [:an_ac_reld_data_vld_reg, :dout] => :an_ac_reld_data_vld_q

  instance :an_ac_reld_data_vld_stg1_reg, TriRlmlatchP
  port :vdd => [:an_ac_reld_data_vld_stg1_reg, :vd]
  port :gnd => [:an_ac_reld_data_vld_stg1_reg, :gd]
  port :clk => [:an_ac_reld_data_vld_stg1_reg, :clk]
  port :rst => [:an_ac_reld_data_vld_stg1_reg, :rst]
  port :tiup => [:an_ac_reld_data_vld_stg1_reg, :act]
  port :func_sl_force => [:an_ac_reld_data_vld_stg1_reg, :force_t]
  port :func_sl_thold_0_b => [:an_ac_reld_data_vld_stg1_reg, :thold_b]
  port :d_mode_dc => [:an_ac_reld_data_vld_stg1_reg, :d_mode]
  port :sg_0 => [:an_ac_reld_data_vld_stg1_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_reld_data_vld_stg1_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_reld_data_vld_stg1_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_reld_data_vld_stg1_reg, :mpw2_b]
  port :an_ac_reld_data_vld_stg1_reg_scin => [:an_ac_reld_data_vld_stg1_reg, :scin]
  port :an_ac_reld_data_vld_stg1_d => [:an_ac_reld_data_vld_stg1_reg, :din]
  port [:an_ac_reld_data_vld_stg1_reg, :scout] => :an_ac_reld_data_vld_stg1_reg_scout
  port [:an_ac_reld_data_vld_stg1_reg, :dout] => :an_ac_reld_data_vld_stg1_q

  instance :an_ac_reld_data_coming_reg, TriRlmlatchP
  port :vdd => [:an_ac_reld_data_coming_reg, :vd]
  port :gnd => [:an_ac_reld_data_coming_reg, :gd]
  port :clk => [:an_ac_reld_data_coming_reg, :clk]
  port :rst => [:an_ac_reld_data_coming_reg, :rst]
  port :tiup => [:an_ac_reld_data_coming_reg, :act]
  port :func_sl_force => [:an_ac_reld_data_coming_reg, :force_t]
  port :func_sl_thold_0_b => [:an_ac_reld_data_coming_reg, :thold_b]
  port :d_mode_dc => [:an_ac_reld_data_coming_reg, :d_mode]
  port :sg_0 => [:an_ac_reld_data_coming_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_reld_data_coming_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_reld_data_coming_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_reld_data_coming_reg, :mpw2_b]
  port :an_ac_reld_data_coming_reg_scin => [:an_ac_reld_data_coming_reg, :scin]
  port :an_ac_reld_data_coming_d => [:an_ac_reld_data_coming_reg, :din]
  port [:an_ac_reld_data_coming_reg, :scout] => :an_ac_reld_data_coming_reg_scout
  port [:an_ac_reld_data_coming_reg, :dout] => :an_ac_reld_data_coming_q

  instance :an_ac_reld_ditc_reg, TriRlmlatchP
  port :vdd => [:an_ac_reld_ditc_reg, :vd]
  port :gnd => [:an_ac_reld_ditc_reg, :gd]
  port :clk => [:an_ac_reld_ditc_reg, :clk]
  port :rst => [:an_ac_reld_ditc_reg, :rst]
  port :tiup => [:an_ac_reld_ditc_reg, :act]
  port :func_sl_force => [:an_ac_reld_ditc_reg, :force_t]
  port :func_sl_thold_0_b => [:an_ac_reld_ditc_reg, :thold_b]
  port :d_mode_dc => [:an_ac_reld_ditc_reg, :d_mode]
  port :sg_0 => [:an_ac_reld_ditc_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_reld_ditc_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_reld_ditc_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_reld_ditc_reg, :mpw2_b]
  port :an_ac_reld_ditc_reg_scin => [:an_ac_reld_ditc_reg, :scin]
  port :an_ac_reld_ditc_d => [:an_ac_reld_ditc_reg, :din]
  port [:an_ac_reld_ditc_reg, :scout] => :an_ac_reld_ditc_reg_scout
  port [:an_ac_reld_ditc_reg, :dout] => :an_ac_reld_ditc_q

  instance :an_ac_reld_crit_qw_reg, TriRlmlatchP
  port :vdd => [:an_ac_reld_crit_qw_reg, :vd]
  port :gnd => [:an_ac_reld_crit_qw_reg, :gd]
  port :clk => [:an_ac_reld_crit_qw_reg, :clk]
  port :rst => [:an_ac_reld_crit_qw_reg, :rst]
  port :tiup => [:an_ac_reld_crit_qw_reg, :act]
  port :func_sl_force => [:an_ac_reld_crit_qw_reg, :force_t]
  port :func_sl_thold_0_b => [:an_ac_reld_crit_qw_reg, :thold_b]
  port :d_mode_dc => [:an_ac_reld_crit_qw_reg, :d_mode]
  port :sg_0 => [:an_ac_reld_crit_qw_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_reld_crit_qw_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_reld_crit_qw_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_reld_crit_qw_reg, :mpw2_b]
  port :an_ac_reld_crit_qw_reg_scin => [:an_ac_reld_crit_qw_reg, :scin]
  port :an_ac_reld_crit_qw_d => [:an_ac_reld_crit_qw_reg, :din]
  port [:an_ac_reld_crit_qw_reg, :scout] => :an_ac_reld_crit_qw_reg_scout
  port [:an_ac_reld_crit_qw_reg, :dout] => :an_ac_reld_crit_qw_q

  instance :an_ac_reld_l1_dump_reg, TriRlmlatchP
  port :vdd => [:an_ac_reld_l1_dump_reg, :vd]
  port :gnd => [:an_ac_reld_l1_dump_reg, :gd]
  port :clk => [:an_ac_reld_l1_dump_reg, :clk]
  port :rst => [:an_ac_reld_l1_dump_reg, :rst]
  port :tiup => [:an_ac_reld_l1_dump_reg, :act]
  port :func_sl_force => [:an_ac_reld_l1_dump_reg, :force_t]
  port :func_sl_thold_0_b => [:an_ac_reld_l1_dump_reg, :thold_b]
  port :d_mode_dc => [:an_ac_reld_l1_dump_reg, :d_mode]
  port :sg_0 => [:an_ac_reld_l1_dump_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_reld_l1_dump_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_reld_l1_dump_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_reld_l1_dump_reg, :mpw2_b]
  port :an_ac_reld_l1_dump_reg_scin => [:an_ac_reld_l1_dump_reg, :scin]
  port :an_ac_reld_l1_dump_d => [:an_ac_reld_l1_dump_reg, :din]
  port [:an_ac_reld_l1_dump_reg, :scout] => :an_ac_reld_l1_dump_reg_scout
  port [:an_ac_reld_l1_dump_reg, :dout] => :an_ac_reld_l1_dump_q

  instance :an_ac_reld_ecc_err_reg, TriRlmlatchP
  port :vdd => [:an_ac_reld_ecc_err_reg, :vd]
  port :gnd => [:an_ac_reld_ecc_err_reg, :gd]
  port :clk => [:an_ac_reld_ecc_err_reg, :clk]
  port :rst => [:an_ac_reld_ecc_err_reg, :rst]
  port :tiup => [:an_ac_reld_ecc_err_reg, :act]
  port :func_sl_force => [:an_ac_reld_ecc_err_reg, :force_t]
  port :func_sl_thold_0_b => [:an_ac_reld_ecc_err_reg, :thold_b]
  port :d_mode_dc => [:an_ac_reld_ecc_err_reg, :d_mode]
  port :sg_0 => [:an_ac_reld_ecc_err_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_reld_ecc_err_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_reld_ecc_err_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_reld_ecc_err_reg, :mpw2_b]
  port :an_ac_reld_ecc_err_reg_scin => [:an_ac_reld_ecc_err_reg, :scin]
  port :an_ac_reld_ecc_err_d => [:an_ac_reld_ecc_err_reg, :din]
  port [:an_ac_reld_ecc_err_reg, :scout] => :an_ac_reld_ecc_err_reg_scout
  port [:an_ac_reld_ecc_err_reg, :dout] => :an_ac_reld_ecc_err_q

  instance :an_ac_reld_ecc_err_ue_reg, TriRlmlatchP
  port :vdd => [:an_ac_reld_ecc_err_ue_reg, :vd]
  port :gnd => [:an_ac_reld_ecc_err_ue_reg, :gd]
  port :clk => [:an_ac_reld_ecc_err_ue_reg, :clk]
  port :rst => [:an_ac_reld_ecc_err_ue_reg, :rst]
  port :tiup => [:an_ac_reld_ecc_err_ue_reg, :act]
  port :func_sl_force => [:an_ac_reld_ecc_err_ue_reg, :force_t]
  port :func_sl_thold_0_b => [:an_ac_reld_ecc_err_ue_reg, :thold_b]
  port :d_mode_dc => [:an_ac_reld_ecc_err_ue_reg, :d_mode]
  port :sg_0 => [:an_ac_reld_ecc_err_ue_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_reld_ecc_err_ue_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_reld_ecc_err_ue_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_reld_ecc_err_ue_reg, :mpw2_b]
  port :an_ac_reld_ecc_err_ue_reg_scin => [:an_ac_reld_ecc_err_ue_reg, :scin]
  port :an_ac_reld_ecc_err_ue_d => [:an_ac_reld_ecc_err_ue_reg, :din]
  port [:an_ac_reld_ecc_err_ue_reg, :scout] => :an_ac_reld_ecc_err_ue_reg_scout
  port [:an_ac_reld_ecc_err_ue_reg, :dout] => :an_ac_reld_ecc_err_ue_q

  instance :an_ac_back_inv_reg, TriRlmlatchP
  port :vdd => [:an_ac_back_inv_reg, :vd]
  port :gnd => [:an_ac_back_inv_reg, :gd]
  port :clk => [:an_ac_back_inv_reg, :clk]
  port :rst => [:an_ac_back_inv_reg, :rst]
  port :tiup => [:an_ac_back_inv_reg, :act]
  port :func_slp_sl_force => [:an_ac_back_inv_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:an_ac_back_inv_reg, :thold_b]
  port :d_mode_dc => [:an_ac_back_inv_reg, :d_mode]
  port :sg_0 => [:an_ac_back_inv_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_back_inv_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_back_inv_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_back_inv_reg, :mpw2_b]
  port :an_ac_back_inv_reg_scin => [:an_ac_back_inv_reg, :scin]
  port :an_ac_back_inv_d => [:an_ac_back_inv_reg, :din]
  port [:an_ac_back_inv_reg, :scout] => :an_ac_back_inv_reg_scout
  port [:an_ac_back_inv_reg, :dout] => :an_ac_back_inv_q

  instance :an_ac_back_inv_target_bit1_reg, TriRlmlatchP
  port :vdd => [:an_ac_back_inv_target_bit1_reg, :vd]
  port :gnd => [:an_ac_back_inv_target_bit1_reg, :gd]
  port :clk => [:an_ac_back_inv_target_bit1_reg, :clk]
  port :rst => [:an_ac_back_inv_target_bit1_reg, :rst]
  port :tiup => [:an_ac_back_inv_target_bit1_reg, :act]
  port :func_slp_sl_force => [:an_ac_back_inv_target_bit1_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:an_ac_back_inv_target_bit1_reg, :thold_b]
  port :d_mode_dc => [:an_ac_back_inv_target_bit1_reg, :d_mode]
  port :sg_0 => [:an_ac_back_inv_target_bit1_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_back_inv_target_bit1_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_back_inv_target_bit1_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_back_inv_target_bit1_reg, :mpw2_b]
  port :an_ac_back_inv_target_bit1_reg_scin => [:an_ac_back_inv_target_bit1_reg, :scin]
  port :an_ac_back_inv_target_bit1_d => [:an_ac_back_inv_target_bit1_reg, :din]
  port [:an_ac_back_inv_target_bit1_reg, :scout] => :an_ac_back_inv_target_bit1_reg_scout
  port [:an_ac_back_inv_target_bit1_reg, :dout] => :an_ac_back_inv_target_bit1_q

  instance :an_ac_back_inv_target_bit3_reg, TriRlmlatchP
  port :vdd => [:an_ac_back_inv_target_bit3_reg, :vd]
  port :gnd => [:an_ac_back_inv_target_bit3_reg, :gd]
  port :clk => [:an_ac_back_inv_target_bit3_reg, :clk]
  port :rst => [:an_ac_back_inv_target_bit3_reg, :rst]
  port :tiup => [:an_ac_back_inv_target_bit3_reg, :act]
  port :func_slp_sl_force => [:an_ac_back_inv_target_bit3_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:an_ac_back_inv_target_bit3_reg, :thold_b]
  port :d_mode_dc => [:an_ac_back_inv_target_bit3_reg, :d_mode]
  port :sg_0 => [:an_ac_back_inv_target_bit3_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_back_inv_target_bit3_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_back_inv_target_bit3_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_back_inv_target_bit3_reg, :mpw2_b]
  port :an_ac_back_inv_target_bit3_reg_scin => [:an_ac_back_inv_target_bit3_reg, :scin]
  port :an_ac_back_inv_target_bit3_d => [:an_ac_back_inv_target_bit3_reg, :din]
  port [:an_ac_back_inv_target_bit3_reg, :scout] => :an_ac_back_inv_target_bit3_reg_scout
  port [:an_ac_back_inv_target_bit3_reg, :dout] => :an_ac_back_inv_target_bit3_q

  instance :an_ac_back_inv_target_bit4_reg, TriRlmlatchP
  port :vdd => [:an_ac_back_inv_target_bit4_reg, :vd]
  port :gnd => [:an_ac_back_inv_target_bit4_reg, :gd]
  port :clk => [:an_ac_back_inv_target_bit4_reg, :clk]
  port :rst => [:an_ac_back_inv_target_bit4_reg, :rst]
  port :tiup => [:an_ac_back_inv_target_bit4_reg, :act]
  port :func_slp_sl_force => [:an_ac_back_inv_target_bit4_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:an_ac_back_inv_target_bit4_reg, :thold_b]
  port :d_mode_dc => [:an_ac_back_inv_target_bit4_reg, :d_mode]
  port :sg_0 => [:an_ac_back_inv_target_bit4_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_back_inv_target_bit4_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_back_inv_target_bit4_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_back_inv_target_bit4_reg, :mpw2_b]
  port :an_ac_back_inv_target_bit4_reg_scin => [:an_ac_back_inv_target_bit4_reg, :scin]
  port :an_ac_back_inv_target_bit4_d => [:an_ac_back_inv_target_bit4_reg, :din]
  port [:an_ac_back_inv_target_bit4_reg, :scout] => :an_ac_back_inv_target_bit4_reg_scout
  port [:an_ac_back_inv_target_bit4_reg, :dout] => :an_ac_back_inv_target_bit4_q

  instance :mm_lq_lsu_lpidr_reg, TriRlmregP16
  port :vdd => [:mm_lq_lsu_lpidr_reg, :vd]
  port :gnd => [:mm_lq_lsu_lpidr_reg, :gd]
  port :clk => [:mm_lq_lsu_lpidr_reg, :clk]
  port :rst => [:mm_lq_lsu_lpidr_reg, :rst]
  port :tiup => [:mm_lq_lsu_lpidr_reg, :act]
  port :func_slp_sl_force => [:mm_lq_lsu_lpidr_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:mm_lq_lsu_lpidr_reg, :thold_b]
  port :d_mode_dc => [:mm_lq_lsu_lpidr_reg, :d_mode]
  port :sg_0 => [:mm_lq_lsu_lpidr_reg, :sg]
  port :delay_lclkr_dc => [:mm_lq_lsu_lpidr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:mm_lq_lsu_lpidr_reg, :mpw1_b]
  port :mpw2_dc_b => [:mm_lq_lsu_lpidr_reg, :mpw2_b]
  port :mm_lq_lsu_lpidr_reg_scin => [:mm_lq_lsu_lpidr_reg, :scin]
  port :mm_lq_lsu_lpidr_d => [:mm_lq_lsu_lpidr_reg, :din]
  port [:mm_lq_lsu_lpidr_reg, :scout] => :mm_lq_lsu_lpidr_reg_scout
  port [:mm_lq_lsu_lpidr_reg, :dout] => :mm_lq_lsu_lpidr_q

  instance :l2_dbell_val_reg, TriRlmlatchP
  port :vdd => [:l2_dbell_val_reg, :vd]
  port :gnd => [:l2_dbell_val_reg, :gd]
  port :clk => [:l2_dbell_val_reg, :clk]
  port :rst => [:l2_dbell_val_reg, :rst]
  port :tiup => [:l2_dbell_val_reg, :act]
  port :func_slp_sl_force => [:l2_dbell_val_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:l2_dbell_val_reg, :thold_b]
  port :d_mode_dc => [:l2_dbell_val_reg, :d_mode]
  port :sg_0 => [:l2_dbell_val_reg, :sg]
  port :delay_lclkr_dc => [:l2_dbell_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:l2_dbell_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:l2_dbell_val_reg, :mpw2_b]
  port :l2_dbell_val_reg_scin => [:l2_dbell_val_reg, :scin]
  port :l2_dbell_val_d => [:l2_dbell_val_reg, :din]
  port [:l2_dbell_val_reg, :scout] => :l2_dbell_val_reg_scout
  port [:l2_dbell_val_reg, :dout] => :l2_dbell_val_q

  instance :l2_back_inv_val_reg, TriRlmlatchP
  port :vdd => [:l2_back_inv_val_reg, :vd]
  port :gnd => [:l2_back_inv_val_reg, :gd]
  port :clk => [:l2_back_inv_val_reg, :clk]
  port :rst => [:l2_back_inv_val_reg, :rst]
  port :tiup => [:l2_back_inv_val_reg, :act]
  port :func_slp_sl_force => [:l2_back_inv_val_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:l2_back_inv_val_reg, :thold_b]
  port :d_mode_dc => [:l2_back_inv_val_reg, :d_mode]
  port :sg_0 => [:l2_back_inv_val_reg, :sg]
  port :delay_lclkr_dc => [:l2_back_inv_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:l2_back_inv_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:l2_back_inv_val_reg, :mpw2_b]
  port :l2_back_inv_val_reg_scin => [:l2_back_inv_val_reg, :scin]
  port :l2_back_inv_val_d => [:l2_back_inv_val_reg, :din]
  port [:l2_back_inv_val_reg, :scout] => :l2_back_inv_val_reg_scout
  port [:l2_back_inv_val_reg, :dout] => :l2_back_inv_val_q

  instance :rv1_back_inv_addr_reg, TriRlmregP48
  port :vdd => [:rv1_back_inv_addr_reg, :vd]
  port :gnd => [:rv1_back_inv_addr_reg, :gd]
  port :clk => [:rv1_back_inv_addr_reg, :clk]
  port :rst => [:rv1_back_inv_addr_reg, :rst]
  port :l2_back_inv_val_q => [:rv1_back_inv_addr_reg, :act]
  port :func_slp_sl_force => [:rv1_back_inv_addr_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:rv1_back_inv_addr_reg, :thold_b]
  port :d_mode_dc => [:rv1_back_inv_addr_reg, :d_mode]
  port :sg_0 => [:rv1_back_inv_addr_reg, :sg]
  port :delay_lclkr_dc => [:rv1_back_inv_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rv1_back_inv_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:rv1_back_inv_addr_reg, :mpw2_b]
  port :rv1_back_inv_addr_reg_scin => [:rv1_back_inv_addr_reg, :scin]
  port :rv1_back_inv_addr_d => [:rv1_back_inv_addr_reg, :din]
  port [:rv1_back_inv_addr_reg, :scout] => :rv1_back_inv_addr_reg_scout
  port [:rv1_back_inv_addr_reg, :dout] => :rv1_back_inv_addr_q

  instance :an_ac_req_spare_ctrl_a1_reg, TriRlmregP14
  port :vdd => [:an_ac_req_spare_ctrl_a1_reg, :vd]
  port :gnd => [:an_ac_req_spare_ctrl_a1_reg, :gd]
  port :clk => [:an_ac_req_spare_ctrl_a1_reg, :clk]
  port :rst => [:an_ac_req_spare_ctrl_a1_reg, :rst]
  port :tiup => [:an_ac_req_spare_ctrl_a1_reg, :act]
  port :func_sl_force => [:an_ac_req_spare_ctrl_a1_reg, :force_t]
  port :func_sl_thold_0_b => [:an_ac_req_spare_ctrl_a1_reg, :thold_b]
  port :d_mode_dc => [:an_ac_req_spare_ctrl_a1_reg, :d_mode]
  port :sg_0 => [:an_ac_req_spare_ctrl_a1_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_req_spare_ctrl_a1_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_req_spare_ctrl_a1_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_req_spare_ctrl_a1_reg, :mpw2_b]
  port :an_ac_req_spare_ctrl_a1_reg_scin => [:an_ac_req_spare_ctrl_a1_reg, :scin]
  port :an_ac_req_spare_ctrl_a1_d => [:an_ac_req_spare_ctrl_a1_reg, :din]
  port [:an_ac_req_spare_ctrl_a1_reg, :scout] => :an_ac_req_spare_ctrl_a1_reg_scout
  port [:an_ac_req_spare_ctrl_a1_reg, :dout] => :an_ac_req_spare_ctrl_a1_q

  instance :an_ac_reld_core_tag_reg, TriRlmregP19
  port :vdd => [:an_ac_reld_core_tag_reg, :vd]
  port :gnd => [:an_ac_reld_core_tag_reg, :gd]
  port :clk => [:an_ac_reld_core_tag_reg, :clk]
  port :rst => [:an_ac_reld_core_tag_reg, :rst]
  port :tiup => [:an_ac_reld_core_tag_reg, :act]
  port :func_sl_force => [:an_ac_reld_core_tag_reg, :force_t]
  port :func_sl_thold_0_b => [:an_ac_reld_core_tag_reg, :thold_b]
  port :d_mode_dc => [:an_ac_reld_core_tag_reg, :d_mode]
  port :sg_0 => [:an_ac_reld_core_tag_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_reld_core_tag_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_reld_core_tag_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_reld_core_tag_reg, :mpw2_b]
  port :an_ac_reld_core_tag_reg_scin => [:an_ac_reld_core_tag_reg, :scin]
  port :an_ac_reld_core_tag_d => [:an_ac_reld_core_tag_reg, :din]
  port [:an_ac_reld_core_tag_reg, :scout] => :an_ac_reld_core_tag_reg_scout
  port [:an_ac_reld_core_tag_reg, :dout] => :an_ac_reld_core_tag_q

  instance :an_ac_reld_qw_reg, TriRlmregP13
  port :vdd => [:an_ac_reld_qw_reg, :vd]
  port :gnd => [:an_ac_reld_qw_reg, :gd]
  port :clk => [:an_ac_reld_qw_reg, :clk]
  port :rst => [:an_ac_reld_qw_reg, :rst]
  port :tiup => [:an_ac_reld_qw_reg, :act]
  port :func_sl_force => [:an_ac_reld_qw_reg, :force_t]
  port :func_sl_thold_0_b => [:an_ac_reld_qw_reg, :thold_b]
  port :d_mode_dc => [:an_ac_reld_qw_reg, :d_mode]
  port :sg_0 => [:an_ac_reld_qw_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_reld_qw_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_reld_qw_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_reld_qw_reg, :mpw2_b]
  port :an_ac_reld_qw_reg_scin => [:an_ac_reld_qw_reg, :scin]
  port :an_ac_reld_qw_d => [:an_ac_reld_qw_reg, :din]
  port [:an_ac_reld_qw_reg, :scout] => :an_ac_reld_qw_reg_scout
  port [:an_ac_reld_qw_reg, :dout] => :an_ac_reld_qw_q

  instance :an_ac_reld_data_reg, TriRlmregP49
  port :vdd => [:an_ac_reld_data_reg, :vd]
  port :gnd => [:an_ac_reld_data_reg, :gd]
  port :clk => [:an_ac_reld_data_reg, :clk]
  port :rst => [:an_ac_reld_data_reg, :rst]
  port :an_ac_reld_data_vld_stg1_q => [:an_ac_reld_data_reg, :act]
  port :func_sl_force => [:an_ac_reld_data_reg, :force_t]
  port :func_sl_thold_0_b => [:an_ac_reld_data_reg, :thold_b]
  port :d_mode_dc => [:an_ac_reld_data_reg, :d_mode]
  port :sg_0 => [:an_ac_reld_data_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_reld_data_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_reld_data_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_reld_data_reg, :mpw2_b]
  port :an_ac_reld_data_reg_scin => [:an_ac_reld_data_reg, :scin]
  port :an_ac_reld_data_d => [:an_ac_reld_data_reg, :din]
  port [:an_ac_reld_data_reg, :scout] => :an_ac_reld_data_reg_scout
  port [:an_ac_reld_data_reg, :dout] => :an_ac_reld_data_q

  instance :an_ac_back_inv_addr_reg, TriRlmregP50
  port :vdd => [:an_ac_back_inv_addr_reg, :vd]
  port :gnd => [:an_ac_back_inv_addr_reg, :gd]
  port :clk => [:an_ac_back_inv_addr_reg, :clk]
  port :rst => [:an_ac_back_inv_addr_reg, :rst]
  port :an_ac_back_inv_q => [:an_ac_back_inv_addr_reg, :act]
  port :func_slp_sl_force => [:an_ac_back_inv_addr_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:an_ac_back_inv_addr_reg, :thold_b]
  port :d_mode_dc => [:an_ac_back_inv_addr_reg, :d_mode]
  port :sg_0 => [:an_ac_back_inv_addr_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_back_inv_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_back_inv_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_back_inv_addr_reg, :mpw2_b]
  port :an_ac_back_inv_addr_reg_scin => [:an_ac_back_inv_addr_reg, :scin]
  port :an_ac_back_inv_addr_d => [:an_ac_back_inv_addr_reg, :din]
  port [:an_ac_back_inv_addr_reg, :scout] => :an_ac_back_inv_addr_reg_scout
  port [:an_ac_back_inv_addr_reg, :dout] => :an_ac_back_inv_addr_q

  instance :an_ac_sync_ack_reg, TriRlmregP29
  port :vdd => [:an_ac_sync_ack_reg, :vd]
  port :gnd => [:an_ac_sync_ack_reg, :gd]
  port :clk => [:an_ac_sync_ack_reg, :clk]
  port :rst => [:an_ac_sync_ack_reg, :rst]
  port :tiup => [:an_ac_sync_ack_reg, :act]
  port :func_sl_force => [:an_ac_sync_ack_reg, :force_t]
  port :func_sl_thold_0_b => [:an_ac_sync_ack_reg, :thold_b]
  port :d_mode_dc => [:an_ac_sync_ack_reg, :d_mode]
  port :sg_0 => [:an_ac_sync_ack_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_sync_ack_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_sync_ack_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_sync_ack_reg, :mpw2_b]
  port :an_ac_sync_ack_reg_scin => [:an_ac_sync_ack_reg, :scin]
  port :an_ac_sync_ack_d => [:an_ac_sync_ack_reg, :din]
  port [:an_ac_sync_ack_reg, :scout] => :an_ac_sync_ack_reg_scout
  port [:an_ac_sync_ack_reg, :dout] => :an_ac_sync_ack_q

  instance :an_ac_stcx_complete_reg, TriRlmregP29
  port :vdd => [:an_ac_stcx_complete_reg, :vd]
  port :gnd => [:an_ac_stcx_complete_reg, :gd]
  port :clk => [:an_ac_stcx_complete_reg, :clk]
  port :rst => [:an_ac_stcx_complete_reg, :rst]
  port :tiup => [:an_ac_stcx_complete_reg, :act]
  port :func_sl_force => [:an_ac_stcx_complete_reg, :force_t]
  port :func_sl_thold_0_b => [:an_ac_stcx_complete_reg, :thold_b]
  port :d_mode_dc => [:an_ac_stcx_complete_reg, :d_mode]
  port :sg_0 => [:an_ac_stcx_complete_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_stcx_complete_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_stcx_complete_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_stcx_complete_reg, :mpw2_b]
  port :an_ac_stcx_complete_reg_scin => [:an_ac_stcx_complete_reg, :scin]
  port :an_ac_stcx_complete_d => [:an_ac_stcx_complete_reg, :din]
  port [:an_ac_stcx_complete_reg, :scout] => :an_ac_stcx_complete_reg_scout
  port [:an_ac_stcx_complete_reg, :dout] => :an_ac_stcx_complete_q

  instance :an_ac_stcx_pass_reg, TriRlmregP29
  port :vdd => [:an_ac_stcx_pass_reg, :vd]
  port :gnd => [:an_ac_stcx_pass_reg, :gd]
  port :clk => [:an_ac_stcx_pass_reg, :clk]
  port :rst => [:an_ac_stcx_pass_reg, :rst]
  port :tiup => [:an_ac_stcx_pass_reg, :act]
  port :func_sl_force => [:an_ac_stcx_pass_reg, :force_t]
  port :func_sl_thold_0_b => [:an_ac_stcx_pass_reg, :thold_b]
  port :d_mode_dc => [:an_ac_stcx_pass_reg, :d_mode]
  port :sg_0 => [:an_ac_stcx_pass_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_stcx_pass_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_stcx_pass_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_stcx_pass_reg, :mpw2_b]
  port :an_ac_stcx_pass_reg_scin => [:an_ac_stcx_pass_reg, :scin]
  port :an_ac_stcx_pass_d => [:an_ac_stcx_pass_reg, :din]
  port [:an_ac_stcx_pass_reg, :scout] => :an_ac_stcx_pass_reg_scout
  port [:an_ac_stcx_pass_reg, :dout] => :an_ac_stcx_pass_q

  instance :an_ac_icbi_ack_reg, TriRlmlatchP
  port :vdd => [:an_ac_icbi_ack_reg, :vd]
  port :gnd => [:an_ac_icbi_ack_reg, :gd]
  port :clk => [:an_ac_icbi_ack_reg, :clk]
  port :rst => [:an_ac_icbi_ack_reg, :rst]
  port :tiup => [:an_ac_icbi_ack_reg, :act]
  port :func_sl_force => [:an_ac_icbi_ack_reg, :force_t]
  port :func_sl_thold_0_b => [:an_ac_icbi_ack_reg, :thold_b]
  port :d_mode_dc => [:an_ac_icbi_ack_reg, :d_mode]
  port :sg_0 => [:an_ac_icbi_ack_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_icbi_ack_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_icbi_ack_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_icbi_ack_reg, :mpw2_b]
  port :an_ac_icbi_ack_reg_scin => [:an_ac_icbi_ack_reg, :scin]
  port :an_ac_icbi_ack_d => [:an_ac_icbi_ack_reg, :din]
  port [:an_ac_icbi_ack_reg, :scout] => :an_ac_icbi_ack_reg_scout
  port [:an_ac_icbi_ack_reg, :dout] => :an_ac_icbi_ack_q

  instance :an_ac_icbi_ack_thread_reg, TriRlmregP13
  port :vdd => [:an_ac_icbi_ack_thread_reg, :vd]
  port :gnd => [:an_ac_icbi_ack_thread_reg, :gd]
  port :clk => [:an_ac_icbi_ack_thread_reg, :clk]
  port :rst => [:an_ac_icbi_ack_thread_reg, :rst]
  port :tiup => [:an_ac_icbi_ack_thread_reg, :act]
  port :func_sl_force => [:an_ac_icbi_ack_thread_reg, :force_t]
  port :func_sl_thold_0_b => [:an_ac_icbi_ack_thread_reg, :thold_b]
  port :d_mode_dc => [:an_ac_icbi_ack_thread_reg, :d_mode]
  port :sg_0 => [:an_ac_icbi_ack_thread_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_icbi_ack_thread_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_icbi_ack_thread_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_icbi_ack_thread_reg, :mpw2_b]
  port :an_ac_icbi_ack_thread_reg_scin => [:an_ac_icbi_ack_thread_reg, :scin]
  port :an_ac_icbi_ack_thread_d => [:an_ac_icbi_ack_thread_reg, :din]
  port [:an_ac_icbi_ack_thread_reg, :scout] => :an_ac_icbi_ack_thread_reg_scout
  port [:an_ac_icbi_ack_thread_reg, :dout] => :an_ac_icbi_ack_thread_q

  instance :an_ac_coreid_reg, TriRlmregP13
  port :vdd => [:an_ac_coreid_reg, :vd]
  port :gnd => [:an_ac_coreid_reg, :gd]
  port :clk => [:an_ac_coreid_reg, :clk]
  port :rst => [:an_ac_coreid_reg, :rst]
  port :tiup => [:an_ac_coreid_reg, :act]
  port :func_slp_sl_force => [:an_ac_coreid_reg, :force_t]
  port :func_slp_sl_thold_0_b => [:an_ac_coreid_reg, :thold_b]
  port :d_mode_dc => [:an_ac_coreid_reg, :d_mode]
  port :sg_0 => [:an_ac_coreid_reg, :sg]
  port :delay_lclkr_dc => [:an_ac_coreid_reg, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_coreid_reg, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_coreid_reg, :mpw2_b]
  port :an_ac_coreid_reg_scin => [:an_ac_coreid_reg, :scin]
  port :an_ac_coreid_d => [:an_ac_coreid_reg, :din]
  port [:an_ac_coreid_reg, :scout] => :an_ac_coreid_reg_scout
  port [:an_ac_coreid_reg, :dout] => :an_ac_coreid_q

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
  port :delay_lclkr_dc => [:abist_reg, :delay_lclkr]
  port :mpw1_dc_b => [:abist_reg, :mpw1_b]
  port :mpw2_dc_b => [:abist_reg, :mpw2_b]
  port :abist_siv => [:abist_reg, :scin]
  port :abist_reg_din => [:abist_reg, :din]
  port [:abist_reg, :scout] => :abist_reg_scout
  port [:abist_reg, :dout] => :abist_reg_dout

  instance :perv_2to1_reg, TriPlat51
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :pc_lq_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat51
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

  instance :perv_lcbor_abst_sl, TriLcbor
  port :clkoff_dc_b => [:perv_lcbor_abst_sl, :clkoff_b]
  port :abst_sl_thold_0 => [:perv_lcbor_abst_sl, :thold]
  port :sg_0 => [:perv_lcbor_abst_sl, :sg]
  port :tidn => [:perv_lcbor_abst_sl, :act_dis]
  port [:perv_lcbor_abst_sl, :force_t] => :abst_sl_force
  port [:perv_lcbor_abst_sl, :thold_b] => :abst_sl_thold_0_b

  instance :perv_abst_stg, TriSlatScan6
  port :vdd => [:perv_abst_stg, :vd]
  port :gnd => [:perv_abst_stg, :gd]
  port :abst_slat_d2clk => [:perv_abst_stg, :dclk]
  port :abst_slat_lclk => [:perv_abst_stg, :lclk]
  port :perv_abst_stg_scan_in => [:perv_abst_stg, :scan_in]
  port [:perv_abst_stg, :scan_out] => :perv_abst_stg_scan_out
  port [:perv_abst_stg, :q] => :abst_scan_q
  port [:perv_abst_stg, :q_b] => :abst_scan_q_b

  instance :perv_time_stg, TriSlatScan9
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

  instance :perv_func_stg, TriSlatScan43
  port :vdd => [:perv_func_stg, :vd]
  port :gnd => [:perv_func_stg, :gd]
  port :func_slat_d2clk => [:perv_func_stg, :dclk]
  port :func_slat_lclk => [:perv_func_stg, :lclk]
  port :perv_func_stg_scan_in => [:perv_func_stg, :scan_in]
  port [:perv_func_stg, :scan_out] => :perv_func_stg_scan_out
  port [:perv_func_stg, :q] => :func_scan_q
  port [:perv_func_stg, :q_b] => :func_scan_q_b

  behavior do
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    _unused_1 = (((reduce_or(abst_scan_q) | reduce_or(abst_scan_q_b)) | reduce_or(time_scan_q)) | reduce_or(time_scan_q_b))
    unused <= ((((_unused_1 | reduce_or(repr_scan_q)) | reduce_or(repr_scan_q_b)) | reduce_or(func_scan_q)) | reduce_or(func_scan_q_b))
    spr_xucr0_cls_d <= xu_lq_spr_xucr0_cls
    an_ac_sync_ack_d <= an_ac_sync_ack
    an_ac_stcx_complete_d <= an_ac_stcx_complete
    an_ac_stcx_pass_d <= an_ac_stcx_pass
    an_ac_icbi_ack_d <= an_ac_icbi_ack
    an_ac_icbi_ack_thread_d <= an_ac_icbi_ack_thread
    an_ac_coreid_d <= an_ac_coreid
    an_ac_req_ld_pop_d <= an_ac_req_ld_pop
    an_ac_req_st_pop_d <= an_ac_req_st_pop
    an_ac_req_st_gather_d <= an_ac_req_st_gather
    an_ac_reld_data_vld_d <= an_ac_reld_data_vld
    an_ac_reld_core_tag_d <= an_ac_reld_core_tag
    an_ac_reld_qw_d <= an_ac_reld_qw
    an_ac_reld_data_d <= an_ac_reld_data
    an_ac_reld_data_coming_d <= an_ac_reld_data_coming
    an_ac_reld_ditc_d <= an_ac_reld_ditc
    an_ac_reld_crit_qw_d <= an_ac_reld_crit_qw
    an_ac_reld_l1_dump_d <= an_ac_reld_l1_dump
    an_ac_reld_ecc_err_d <= an_ac_reld_ecc_err
    an_ac_reld_ecc_err_ue_d <= an_ac_reld_ecc_err_ue
    an_ac_back_inv_d <= an_ac_back_inv
    an_ac_back_inv_addr_d <= an_ac_back_inv_addr
    an_ac_back_inv_target_bit1_d <= an_ac_back_inv_target_bit1
    an_ac_back_inv_target_bit3_d <= an_ac_back_inv_target_bit3
    an_ac_back_inv_target_bit4_d <= an_ac_back_inv_target_bit4
    an_ac_req_spare_ctrl_a1_d <= an_ac_req_spare_ctrl_a1
    l2_back_inv_val_d <= (an_ac_back_inv_q & an_ac_back_inv_target_bit1_q)
    l2_back_inv_addr <= cat(an_ac_back_inv_addr_q[41..7], (an_ac_back_inv_addr_q[6] | spr_xucr0_cls_q))
    rv1_back_inv_addr_d <= l2_back_inv_addr
    ex3_itag_d <= ctl_lsq_ex2_itag
    ex4_itag_d <= ex3_itag_q
    ex4_byte_en_d <= ctl_lsq_ex3_byte_en
    ex5_byte_en_d <= ex4_byte_en_q
    ex4_p_addr_d <= ctl_lsq_ex3_p_addr
    ex4_p_addr <= cat(ctl_lsq_ex4_p_addr, ex4_p_addr_q)
    ex4_thrd_id_d <= ctl_lsq_ex3_thrd_id
    ex5_thrd_id_d <= ex4_thrd_id_q
    ex6_thrd_id_d <= ex5_thrd_id_q
    ex7_thrd_id_d <= ex6_thrd_id_q
    ex4_streq_val <= (ex4_thrd_id_q & ctl_lsq_ex4_streq_val.replicate(1))
    ex3_ldreq_val <= reduce_or(ctl_lsq_ex3_ldreq_val)
    ex4_algebraic_d <= ctl_lsq_ex3_algebraic
    ex5_algebraic_d <= ex4_algebraic_q
    ex4_opsize_d <= ctl_lsq_ex3_opsize
    ex5_opsize_d <= ex4_opsize_q
    ex5_dreq_val_d <= ctl_lsq_ex4_dReq_val
    ldq_odq_hit <= ((ctl_lsq_ex5_load_hit | ex5_dreq_val_q) | stq_ldq_ex5_fwd_val)
    ldq_odq_fwd <= stq_ldq_ex5_fwd_val
    ldq_odq_inv_d <= ctl_lsq_ex4_binvreq_val
    ldq_odq_addr_d <= cat(ctl_lsq_ex4_p_addr, ex4_p_addr_q[5..4])
    ldq_odq_itag_d <= ex4_itag_q
    ldq_odq_cline_chk_d <= ctl_lsq_ex4_cline_chk
    mm_lq_lsu_lpidr_d <= mm_lq_lsu_lpidr
    l2_dbell_val_d <= (an_ac_back_inv_q & an_ac_back_inv_target_bit4_q)
    lq_xu_dbell_val <= l2_dbell_val_q
    lq_xu_dbell_type <= an_ac_back_inv_addr_q[31..27]
    lq_xu_dbell_brdcast <= an_ac_back_inv_addr_q[26]
    lq_xu_dbell_lpid_match <= ((an_ac_back_inv_addr_q[21..14] == mm_lq_lsu_lpidr_q) | (~reduce_or(an_ac_back_inv_addr_q[21..14])))
    lq_xu_dbell_pirtag <= an_ac_back_inv_addr_q[13..0]
    dir_arr_rd_addr1 <= stq_arb_stq1_p_addr[11..6]
    odq_pf_resolved <= odq_ldq_resolved
    odq_pf_report_tid <= odq_ldq_report_tid
    odq_pf_report_itag <= odq_ldq_report_itag
    an_ac_reld_data_vld_stg1_d <= an_ac_reld_data_vld_q
    l2_lsq_resp_isComing <= an_ac_reld_data_coming_q
    l2_lsq_resp_val <= an_ac_reld_data_vld_q
    l2_lsq_resp_cTag <= an_ac_reld_core_tag_q
    l2_lsq_resp_qw <= cat(lit(0, width: 1), an_ac_reld_qw_q)
    l2_lsq_resp_crit_qw <= an_ac_reld_crit_qw_q
    l2_lsq_resp_l1_dump <= an_ac_reld_l1_dump_q
    l2_lsq_resp_data <= an_ac_reld_data_q
    l2_lsq_resp_ecc_err <= an_ac_reld_ecc_err_q
    l2_lsq_resp_ecc_err_ue <= an_ac_reld_ecc_err_ue_q
    ac_an_req_pwr_token <= lsq_l2_pwrToken
    ac_an_req <= lsq_l2_valid
    ac_an_req_ra <= lsq_l2_p_addr
    ac_an_req_ttype <= lsq_l2_ttype
    ac_an_req_wimg_w <= lsq_l2_wimge[4]
    ac_an_req_wimg_i <= lsq_l2_wimge[3]
    ac_an_req_wimg_m <= lsq_l2_wimge[2]
    ac_an_req_wimg_g <= lsq_l2_wimge[1]
    ac_an_req_endian <= lsq_l2_wimge[0]
    ac_an_req_user_defined <= lsq_l2_usrDef
    ac_an_req_spare_ctrl_a0 <= lit(0, width: 4)
    ac_an_req_ld_core_tag <= lsq_l2_coreTag
    ac_an_req_ld_xfr_len <= lsq_l2_opSize
    ac_an_st_data_pwr_token <= lsq_l2_dataToken
    lsq_ctl_stq1_stg_act <= (ldq_ctl_stq1_stg_act | stq_ctl_stq1_stg_act)
    lsq_dat_stq1_stg_act <= (ldq_dat_stq1_stg_act | stq_dat_stq1_stg_act)
    lsq_ctl_rel2_blk_req <= ldq_rel2_blk_req
    lsq_ctl_stq2_blk_req <= stq_stq2_blk_req
    lsq_dat_stq2_blk_req <= (ldq_rel2_blk_req | stq_stq2_blk_req)
    lsq_ctl_rv_hold_all <= (ldq_hold_all_req | stq_hold_all_req)
    lsq_ctl_rv_set_hold <= (ldq_rv_set_hold | stq_rv_set_hold)
    lsq_ctl_rv_clr_hold <= (ldq_rv_clr_hold | stq_rv_clr_hold)
    lsq_ctl_rv0_back_inv <= l2_back_inv_val_q
    lsq_ctl_rv1_back_inv_addr <= rv1_back_inv_addr_q
    lsq_ctl_ex5_stq_restart <= stq_ldq_ex5_stq_restart
    lsq_ctl_ex5_stq_restart_miss <= stq_ldq_ex5_stq_restart_miss
    lsq_ctl_ex5_fwd_val <= stq_ldq_ex5_fwd_val
    lq_xu_axu_rel_le <= ldq_rel2_byte_swap
    lsq_ctl_rel2_data <= ldq_rel2_data
    abst_scan_out <= (abst_scan_out_q_0_0 & an_ac_scan_dis_dc_b)
    time_scan_out <= (time_scan_out_q_0_0 & an_ac_scan_dis_dc_b)
    repr_scan_out <= (repr_scan_out_q_0_0 & an_ac_scan_dis_dc_b)
    func_scan_out <= (func_scan_out_q & an_ac_scan_dis_dc_b.replicate(7))
    slat_force <= sg_0
    abst_slat_thold_b <= (~abst_sl_thold_0)
    time_slat_thold_b <= (~time_sl_thold_0)
    repr_slat_thold_b <= (~repr_sl_thold_0)
    func_slat_thold_b <= (~func_sl_thold_0)
    abst_slat_lclk <= lit(0, width: 1)
    abst_slat_d2clk <= lit(0, width: 1)
    time_slat_lclk <= lit(0, width: 1)
    time_slat_d2clk <= lit(0, width: 1)
    repr_slat_lclk <= lit(0, width: 1)
    repr_slat_d2clk <= lit(0, width: 1)
    func_slat_lclk <= lit(0, width: 1)
    func_slat_d2clk <= lit(0, width: 1)
    _siv_2 = cat(
      ldq_odq_addr_reg_scout, ldq_odq_itag_reg_scout, ldq_odq_cline_chk_reg_scout, ex3_itag_reg_scout,
      ex4_itag_reg_scout, ex4_byte_en_reg_scout, ex5_byte_en_reg_scout, ex4_p_addr_reg_scout,
      ex4_thrd_id_reg_scout, ex5_thrd_id_reg_scout, ex6_thrd_id_reg_scout, ex7_thrd_id_reg_scout,
      ex4_algebraic_reg_scout, ex5_algebraic_reg_scout, ex4_opsize_reg_scout, ex5_opsize_reg_scout,
      ex5_dreq_val_reg_scout, spr_xucr0_cls_reg_scout, an_ac_req_ld_pop_reg_scout,
      an_ac_req_st_pop_reg_scout, an_ac_req_st_gather_reg_scout, an_ac_reld_data_vld_reg_scout,
      an_ac_reld_data_vld_stg1_reg_scout, an_ac_reld_data_coming_reg_scout, an_ac_reld_ditc_reg_scout,
      an_ac_reld_crit_qw_reg_scout, an_ac_reld_l1_dump_reg_scout, an_ac_reld_ecc_err_reg_scout,
      an_ac_reld_ecc_err_ue_reg_scout, an_ac_back_inv_reg_scout, an_ac_back_inv_target_bit1_reg_scout,
      an_ac_back_inv_target_bit3_reg_scout, an_ac_back_inv_target_bit4_reg_scout,
      mm_lq_lsu_lpidr_reg_scout, l2_dbell_val_reg_scout, l2_back_inv_val_reg_scout,
      rv1_back_inv_addr_reg_scout, an_ac_req_spare_ctrl_a1_reg_scout, an_ac_reld_core_tag_reg_scout,
      an_ac_reld_qw_reg_scout, an_ac_reld_data_reg_scout, an_ac_back_inv_addr_reg_scout,
      an_ac_sync_ack_reg_scout, an_ac_stcx_complete_reg_scout, an_ac_stcx_pass_reg_scout,
      an_ac_icbi_ack_reg_scout, an_ac_icbi_ack_thread_reg_scout, an_ac_coreid_reg_scout
    )
    siv <= cat(_siv_2, func_scan_in_q_1_1)
    abist_siv <= cat(abist_sov[23..0], abst_scan_out_q_2_2)
    dc32Kdir64B_arr_pc_bo_select <= pc_lq_bo_select[3..0]
    odq_l2_back_inv_addr <= cat(an_ac_back_inv_addr_q[11..7], (an_ac_back_inv_addr_q[6] | spr_xucr0_cls_q))
    odq_scan_in <= func_scan_in_q_6_6
    ldq_pc_lq_bo_select <= pc_lq_bo_select[5..4]
    ldq_scan_in <= func_scan_in_q_5_5
    ldq_abst_scan_in <= abst_scan_out_q_1_1
    ldq_time_scan_in <= time_scan_out_q_1_1
    ldq_repr_scan_in <= repr_scan_out_q_1_1
    stq_l2_back_inv_addr <= cat(an_ac_back_inv_addr_q[11..7], (an_ac_back_inv_addr_q[6] | spr_xucr0_cls_q))
    stq_an_ac_back_inv_addr <= an_ac_back_inv_addr_q[5..3]
    stq_an_ac_back_inv_addr_lo <= an_ac_back_inv_addr_q[1..0]
    stq_scan_in <= func_scan_in_q_4_4
    imq_scan_in <= func_scan_in_q_3_3
    arb_scan_in <= func_scan_in_q_2_2
    ldq_odq_inv_reg_scin <= ldq_odq_addr_reg_scout[37]
    ldq_odq_addr_reg_scin <= cat(ldq_odq_addr_reg_scout[36..0], ldq_odq_itag_reg_scout[6])
    ldq_odq_itag_reg_scin <= cat(ldq_odq_itag_reg_scout[5..0], ldq_odq_cline_chk_reg_scout)
    ldq_odq_cline_chk_reg_scin <= ex3_itag_reg_scout[6]
    ex3_itag_reg_scin <= cat(ex3_itag_reg_scout[5..0], ex4_itag_reg_scout[6])
    ex4_itag_reg_scin <= cat(ex4_itag_reg_scout[5..0], ex4_byte_en_reg_scout[15])
    ex4_byte_en_reg_scin <= cat(ex4_byte_en_reg_scout[14..0], ex5_byte_en_reg_scout[15])
    ex5_byte_en_reg_scin <= cat(ex5_byte_en_reg_scout[14..0], ex4_p_addr_reg_scout[5])
    ex4_p_addr_reg_scin <= cat(ex4_p_addr_reg_scout[4..0], ex4_thrd_id_reg_scout)
    ex4_thrd_id_reg_scin <= ex5_thrd_id_reg_scout
    ex5_thrd_id_reg_scin <= ex6_thrd_id_reg_scout
    ex6_thrd_id_reg_scin <= ex7_thrd_id_reg_scout
    ex7_thrd_id_reg_scin <= ex4_algebraic_reg_scout
    ex4_algebraic_reg_scin <= ex5_algebraic_reg_scout
    ex5_algebraic_reg_scin <= ex4_opsize_reg_scout[2]
    ex4_opsize_reg_scin <= cat(ex4_opsize_reg_scout[1..0], ex5_opsize_reg_scout[2])
    ex5_opsize_reg_scin <= cat(ex5_opsize_reg_scout[1..0], ex5_dreq_val_reg_scout)
    ex5_dreq_val_reg_scin <= spr_xucr0_cls_reg_scout
    spr_xucr0_cls_reg_scin <= an_ac_req_ld_pop_reg_scout
    an_ac_req_ld_pop_reg_scin <= an_ac_req_st_pop_reg_scout
    an_ac_req_st_pop_reg_scin <= an_ac_req_st_gather_reg_scout
    an_ac_req_st_gather_reg_scin <= an_ac_reld_data_vld_reg_scout
    an_ac_reld_data_vld_reg_scin <= an_ac_reld_data_vld_stg1_reg_scout
    an_ac_reld_data_vld_stg1_reg_scin <= an_ac_reld_data_coming_reg_scout
    an_ac_reld_data_coming_reg_scin <= an_ac_reld_ditc_reg_scout
    an_ac_reld_ditc_reg_scin <= an_ac_reld_crit_qw_reg_scout
    an_ac_reld_crit_qw_reg_scin <= an_ac_reld_l1_dump_reg_scout
    an_ac_reld_l1_dump_reg_scin <= an_ac_reld_ecc_err_reg_scout
    an_ac_reld_ecc_err_reg_scin <= an_ac_reld_ecc_err_ue_reg_scout
    an_ac_reld_ecc_err_ue_reg_scin <= an_ac_back_inv_reg_scout
    an_ac_back_inv_reg_scin <= an_ac_back_inv_target_bit1_reg_scout
    an_ac_back_inv_target_bit1_reg_scin <= an_ac_back_inv_target_bit3_reg_scout
    an_ac_back_inv_target_bit3_reg_scin <= an_ac_back_inv_target_bit4_reg_scout
    an_ac_back_inv_target_bit4_reg_scin <= mm_lq_lsu_lpidr_reg_scout[7]
    mm_lq_lsu_lpidr_reg_scin <= cat(mm_lq_lsu_lpidr_reg_scout[6..0], l2_dbell_val_reg_scout)
    l2_dbell_val_reg_scin <= l2_back_inv_val_reg_scout
    l2_back_inv_val_reg_scin <= rv1_back_inv_addr_reg_scout[35]
    rv1_back_inv_addr_reg_scin <= cat(rv1_back_inv_addr_reg_scout[34..0], an_ac_req_spare_ctrl_a1_reg_scout[3])
    an_ac_req_spare_ctrl_a1_reg_scin <= cat(an_ac_req_spare_ctrl_a1_reg_scout[2..0], an_ac_reld_core_tag_reg_scout[4])
    an_ac_reld_core_tag_reg_scin <= cat(an_ac_reld_core_tag_reg_scout[3..0], an_ac_reld_qw_reg_scout[1])
    an_ac_reld_qw_reg_scin <= cat(an_ac_reld_qw_reg_scout[0], an_ac_reld_data_reg_scout[127])
    an_ac_reld_data_reg_scin <= cat(an_ac_reld_data_reg_scout[126..0], an_ac_back_inv_addr_reg_scout[41])
    an_ac_back_inv_addr_reg_scin <= cat(an_ac_back_inv_addr_reg_scout[40..0], an_ac_sync_ack_reg_scout)
    an_ac_sync_ack_reg_scin <= an_ac_stcx_complete_reg_scout
    an_ac_stcx_complete_reg_scin <= an_ac_stcx_pass_reg_scout
    an_ac_stcx_pass_reg_scin <= an_ac_icbi_ack_reg_scout
    an_ac_icbi_ack_reg_scin <= an_ac_icbi_ack_thread_reg_scout[1]
    an_ac_icbi_ack_thread_reg_scin <= cat(an_ac_icbi_ack_thread_reg_scout[0], an_ac_coreid_reg_scout[1])
    an_ac_coreid_reg_scin <= cat(an_ac_coreid_reg_scout[0], func_scan_in_q_1_1)
    abist_reg_din <= cat(
      pc_lq_abist_wl64_comp_ena, pc_lq_abist_g8t_wenb, pc_lq_abist_g8t1p_renb_0,
      pc_lq_abist_g8t_dcomp, pc_lq_abist_g8t_bw_1, pc_lq_abist_g8t_bw_0, pc_lq_abist_di_0,
      pc_lq_abist_waddr_0, pc_lq_abist_raddr_0
    )
    abist_sov <= abist_reg_scout
    pc_lq_abist_raddr_0_q <= abist_reg_dout[5..0]
    pc_lq_abist_waddr_0_q <= abist_reg_dout[11..6]
    pc_lq_abist_di_0_q <= abist_reg_dout[15..12]
    pc_lq_abist_g8t_bw_0_q <= abist_reg_dout[16]
    pc_lq_abist_g8t_bw_1_q <= abist_reg_dout[17]
    pc_lq_abist_g8t_dcomp_q <= abist_reg_dout[21..18]
    pc_lq_abist_g8t1p_renb_0_q <= abist_reg_dout[22]
    pc_lq_abist_g8t_wenb_q <= abist_reg_dout[23]
    pc_lq_abist_wl64_comp_ena_q <= abist_reg_dout[24]
    perv_2to1_reg_din <= cat(
      func_nsl_thold_2, func_sl_thold_2, func_slp_sl_thold_2, ary_nsl_thold_2, abst_sl_thold_2,
      time_sl_thold_2, repr_sl_thold_2, bolt_sl_thold_2, sg_2, fce_2
    )
    fce_1 <= perv_2to1_reg_q[0]
    sg_1 <= perv_2to1_reg_q[1]
    bolt_sl_thold_1 <= perv_2to1_reg_q[2]
    repr_sl_thold_1 <= perv_2to1_reg_q[3]
    time_sl_thold_1 <= perv_2to1_reg_q[4]
    abst_sl_thold_1 <= perv_2to1_reg_q[5]
    ary_nsl_thold_1 <= perv_2to1_reg_q[6]
    func_slp_sl_thold_1 <= perv_2to1_reg_q[7]
    func_sl_thold_1 <= perv_2to1_reg_q[8]
    func_nsl_thold_1 <= perv_2to1_reg_q[9]
    perv_1to0_reg_din <= cat(
      func_nsl_thold_1, func_sl_thold_1, func_slp_sl_thold_1, ary_nsl_thold_1, abst_sl_thold_1,
      time_sl_thold_1, repr_sl_thold_1, bolt_sl_thold_1, sg_1, fce_1
    )
    fce_0 <= perv_1to0_reg_q[0]
    sg_0 <= perv_1to0_reg_q[1]
    bolt_sl_thold_0 <= perv_1to0_reg_q[2]
    repr_sl_thold_0 <= perv_1to0_reg_q[3]
    time_sl_thold_0 <= perv_1to0_reg_q[4]
    abst_sl_thold_0 <= perv_1to0_reg_q[5]
    ary_nsl_thold_0 <= perv_1to0_reg_q[6]
    func_slp_sl_thold_0 <= perv_1to0_reg_q[7]
    func_sl_thold_0 <= perv_1to0_reg_q[8]
    func_nsl_thold_0 <= perv_1to0_reg_q[9]
    perv_abst_stg_scan_in <= cat(abst_scan_in, dc32Kdir64B_arr_abst_scan_out, abst_scan_out_int_1_1, ldq_abst_scan_out)
    abst_scan_in_q <= perv_abst_stg_scan_out[3]
    perv_time_stg_scan_in <= cat(time_scan_in, dc32Kdir64B_arr_time_scan_out, ldq_time_scan_out)
    time_scan_in_q <= perv_time_stg_scan_out[2]
    perv_repr_stg_scan_in <= cat(repr_scan_in, dc32Kdir64B_arr_repr_scan_out, ldq_repr_scan_out)
    repr_scan_in_q <= perv_repr_stg_scan_out[2]
    perv_func_stg_scan_in <= cat(
      func_scan_in[6], func_scan_in[5], func_scan_in[4], func_scan_in[3], func_scan_in[2],
      func_scan_in[1], func_scan_in[0], odq_scan_out, ldq_scan_out, stq_scan_out, imq_scan_out,
      dc32Kdir64B_arr_func_scan_out, func_scan_out_int_1_1, func_scan_out_int_0_0
    )
    ac_an_req_thread <= cat(lsq_l2_tid, lit(0, width: 1))
    ac_an_st_byte_enbl <= cat(lsq_l2_byteEn, lit(0, width: 16))
    ac_an_st_data <= cat(lsq_l2_st_data, lit(0, width: 128))
    func_scan_out_int_0_0 <= func_scan_in_q_0_0
    func_scan_out_int_1_1 <= ldq_odq_inv_reg_scout
    func_scan_out_int <= cat(
      odq_scan_out, ldq_scan_out, stq_scan_out, imq_scan_out, dc32Kdir64B_arr_func_scan_out,
      func_scan_out_int_1_1, func_scan_out_int_0_0
    )
    abst_scan_out_int_1_1 <= abist_sov[24]
    abst_scan_out_int <= cat(dc32Kdir64B_arr_abst_scan_out, abst_scan_out_int_1_1, ldq_abst_scan_out)
    time_scan_out_int <= cat(dc32Kdir64B_arr_time_scan_out, ldq_time_scan_out)
    repr_scan_out_int <= cat(dc32Kdir64B_arr_repr_scan_out, ldq_repr_scan_out)
    lq_pc_bo_fail <= cat(ldq_lq_pc_bo_fail, dc32Kdir64B_arr_bo_pc_failout)
    lq_pc_bo_diagout <= cat(ldq_lq_pc_bo_diagout, dc32Kdir64B_arr_bo_pc_diagloop)
    sov <= cat(
      ldq_odq_inv_reg_scout, ldq_odq_addr_reg_scout, ldq_odq_itag_reg_scout,
      ldq_odq_cline_chk_reg_scout, ex3_itag_reg_scout, ex4_itag_reg_scout, ex4_byte_en_reg_scout,
      ex5_byte_en_reg_scout, ex4_p_addr_reg_scout, ex4_thrd_id_reg_scout, ex5_thrd_id_reg_scout,
      ex6_thrd_id_reg_scout, ex7_thrd_id_reg_scout, ex4_algebraic_reg_scout, ex5_algebraic_reg_scout,
      ex4_opsize_reg_scout, ex5_opsize_reg_scout, ex5_dreq_val_reg_scout, spr_xucr0_cls_reg_scout,
      an_ac_req_ld_pop_reg_scout, an_ac_req_st_pop_reg_scout, an_ac_req_st_gather_reg_scout,
      an_ac_reld_data_vld_reg_scout, an_ac_reld_data_vld_stg1_reg_scout,
      an_ac_reld_data_coming_reg_scout, an_ac_reld_ditc_reg_scout, an_ac_reld_crit_qw_reg_scout,
      an_ac_reld_l1_dump_reg_scout, an_ac_reld_ecc_err_reg_scout, an_ac_reld_ecc_err_ue_reg_scout,
      an_ac_back_inv_reg_scout, an_ac_back_inv_target_bit1_reg_scout,
      an_ac_back_inv_target_bit3_reg_scout, an_ac_back_inv_target_bit4_reg_scout,
      mm_lq_lsu_lpidr_reg_scout, l2_dbell_val_reg_scout, l2_back_inv_val_reg_scout,
      rv1_back_inv_addr_reg_scout, an_ac_req_spare_ctrl_a1_reg_scout, an_ac_reld_core_tag_reg_scout,
      an_ac_reld_qw_reg_scout, an_ac_reld_data_reg_scout, an_ac_back_inv_addr_reg_scout,
      an_ac_sync_ack_reg_scout, an_ac_stcx_complete_reg_scout, an_ac_stcx_pass_reg_scout,
      an_ac_icbi_ack_reg_scout, an_ac_icbi_ack_thread_reg_scout, an_ac_coreid_reg_scout
    )
    abst_scan_out_q_0_0 <= perv_abst_stg_scan_out[0]
    abst_scan_out_q_1_1 <= perv_abst_stg_scan_out[1]
    abst_scan_out_q_2_2 <= perv_abst_stg_scan_out[2]
    abst_scan_out_q <= cat(abst_scan_out_q_2_2, abst_scan_out_q_1_1, abst_scan_out_q_0_0)
    time_scan_out_q_0_0 <= perv_time_stg_scan_out[0]
    time_scan_out_q_1_1 <= perv_time_stg_scan_out[1]
    time_scan_out_q <= cat(time_scan_out_q_1_1, time_scan_out_q_0_0)
    repr_scan_out_q_0_0 <= perv_repr_stg_scan_out[0]
    repr_scan_out_q_1_1 <= perv_repr_stg_scan_out[1]
    repr_scan_out_q <= cat(repr_scan_out_q_1_1, repr_scan_out_q_0_0)
    func_scan_out_q_0_0 <= perv_func_stg_scan_out[0]
    func_scan_out_q_1_1 <= perv_func_stg_scan_out[1]
    func_scan_out_q_2_2 <= perv_func_stg_scan_out[2]
    func_scan_out_q_3_3 <= perv_func_stg_scan_out[3]
    func_scan_out_q_4_4 <= perv_func_stg_scan_out[4]
    func_scan_out_q_5_5 <= perv_func_stg_scan_out[5]
    func_scan_out_q_6_6 <= perv_func_stg_scan_out[6]
    func_scan_out_q <= cat(
      func_scan_out_q_6_6, func_scan_out_q_5_5, func_scan_out_q_4_4, func_scan_out_q_3_3,
      func_scan_out_q_2_2, func_scan_out_q_1_1, func_scan_out_q_0_0
    )
    func_scan_in_q_0_0 <= perv_func_stg_scan_out[7]
    func_scan_in_q_1_1 <= perv_func_stg_scan_out[8]
    func_scan_in_q_2_2 <= perv_func_stg_scan_out[9]
    func_scan_in_q_3_3 <= perv_func_stg_scan_out[10]
    func_scan_in_q_4_4 <= perv_func_stg_scan_out[11]
    func_scan_in_q_5_5 <= perv_func_stg_scan_out[12]
    func_scan_in_q_6_6 <= perv_func_stg_scan_out[13]
    func_scan_in_q <= cat(
      func_scan_in_q_6_6, func_scan_in_q_5_5, func_scan_in_q_4_4, func_scan_in_q_3_3,
      func_scan_in_q_2_2, func_scan_in_q_1_1, func_scan_in_q_0_0
    )
  end
end
