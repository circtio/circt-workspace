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
# //********************************************************************
# //*
# //* TITLE:
# //*
# //* NAME: c.v
# //*
# //*********************************************************************
#
#
# // For RLMs & Top-level only

# dev/verilog/work/c.v:42 (fixed configuration)
class C < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "c"
  end

  output :completion0, width: 28
  output :completion1, width: 28
  input :clk
  input :rst
  input :scan_in
  output :scan_out
  input :an_ac_rtim_sl_thold_8
  input :an_ac_func_sl_thold_8
  input :an_ac_func_nsl_thold_8
  input :an_ac_ary_nsl_thold_8
  input :an_ac_sg_8
  input :an_ac_fce_8
  input :an_ac_abst_scan_in, width: 8
  input :an_ac_stcx_complete
  input :an_ac_stcx_pass
  input :an_ac_icbi_ack
  input :an_ac_icbi_ack_thread, width: 2
  input :an_ac_back_inv
  input :an_ac_back_inv_addr, width: 42
  input :an_ac_back_inv_target, width: 5
  input :an_ac_back_inv_local
  input :an_ac_back_inv_lbit
  input :an_ac_back_inv_gs
  input :an_ac_back_inv_ind
  input :an_ac_back_inv_lpar_id, width: 8
  output :ac_an_back_inv_reject
  output :ac_an_lpar_id, width: 8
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
  input :an_ac_flh2l2_gate
  input :an_ac_req_ld_pop
  input :an_ac_req_st_pop
  input :an_ac_req_st_gather
  input :an_ac_sync_ack
  input :an_ac_scom_sat_id, width: 4
  input :an_ac_scom_dch
  input :an_ac_scom_cch
  output :ac_an_scom_dch
  output :ac_an_scom_cch
  output :ac_an_special_attn
  output :ac_an_checkstop, width: 3
  output :ac_an_local_checkstop, width: 3
  output :ac_an_recov_err, width: 3
  output :ac_an_trace_error
  output :ac_an_livelock_active
  input :an_ac_checkstop
  input :an_ac_external_mchk
  output :ac_an_event_bus0, width: 4
  output :ac_an_event_bus1, width: 4
  input :an_ac_reset_1_complete
  input :an_ac_reset_2_complete
  input :an_ac_reset_3_complete
  input :an_ac_reset_wd_complete
  output :ac_an_pm_thread_running
  input :an_ac_pm_thread_stop
  input :an_ac_pm_fetch_halt
  output :ac_an_power_managed
  output :ac_an_rvwinkle_mode
  input :an_ac_gsd_test_enable_dc
  input :an_ac_gsd_test_acmode_dc
  input :an_ac_ccflush_dc
  input :an_ac_ccenable_dc
  input :an_ac_lbist_en_dc
  input :an_ac_lbist_ip_dc
  input :an_ac_lbist_ac_mode_dc
  input :an_ac_scan_diag_dc
  input :an_ac_scan_dis_dc_b
  input :an_ac_scan_type_dc, width: 9
  output :ac_an_reset_1_request
  output :ac_an_reset_2_request
  output :ac_an_reset_3_request
  output :ac_an_reset_wd_request
  input :an_ac_lbist_ary_wrt_thru_dc
  input :an_ac_reservation_vld
  input :an_ac_sleep_en
  input :an_ac_ext_interrupt
  input :an_ac_crit_interrupt
  input :an_ac_perf_interrupt
  input :an_ac_hang_pulse
  input :an_ac_tb_update_enable
  input :an_ac_tb_update_pulse
  input :an_ac_chipid_dc, width: 4
  input :an_ac_coreid, width: 8
  output :ac_an_machine_check
  input :an_ac_debug_stop
  output :ac_an_debug_trigger
  input :an_ac_uncond_dbg_event
  output :ac_an_debug_bus, width: 32
  output :ac_an_coretrace_first_valid
  output :ac_an_coretrace_valid
  output :ac_an_coretrace_type, width: 2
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

  wire :iu_pc_err_icache_parity
  wire :iu_pc_err_icachedir_parity
  wire :iu_pc_err_icachedir_multihit
  wire :iu_pc_err_ierat_multihit
  wire :iu_pc_err_ierat_parity
  wire :pc_iu_inj_icache_parity
  wire :pc_iu_inj_icachedir_parity
  wire :pc_iu_init_reset
  wire :iu_slowspr_val_out
  wire :iu_slowspr_rw_out
  wire :iu_slowspr_etid_out, width: 2
  wire :iu_slowspr_addr_out, width: 10
  wire :iu_slowspr_data_out, width: 64
  wire :iu_slowspr_done_out
  wire :iu_slowspr_val_in
  wire :iu_slowspr_rw_in
  wire :iu_slowspr_etid_in, width: 2
  wire :iu_slowspr_addr_in, width: 10
  wire :iu_slowspr_data_in, width: 64
  wire :iu_slowspr_done_in
  wire :xu_slowspr_val_out
  wire :xu_slowspr_rw_out
  wire :xu_slowspr_etid_out, width: 2
  wire :xu_slowspr_addr_out, width: 10
  wire :xu_slowspr_data_out, width: 64
  wire :xu_slowspr_val_in
  wire :xu_slowspr_rw_in
  wire :xu_slowspr_etid_in, width: 2
  wire :xu_slowspr_addr_in, width: 10
  wire :xu_slowspr_data_in, width: 64
  wire :xu_slowspr_done_in
  wire :lq_slowspr_val_out
  wire :lq_slowspr_rw_out
  wire :lq_slowspr_etid_out, width: 2
  wire :lq_slowspr_addr_out, width: 10
  wire :lq_slowspr_data_out, width: 64
  wire :lq_slowspr_done_out
  wire :lq_slowspr_val_in
  wire :lq_slowspr_rw_in
  wire :lq_slowspr_etid_in, width: 2
  wire :lq_slowspr_addr_in, width: 10
  wire :lq_slowspr_data_in, width: 64
  wire :lq_slowspr_done_in
  wire :pc_slowspr_val_out
  wire :pc_slowspr_rw_out
  wire :pc_slowspr_etid_out, width: 2
  wire :pc_slowspr_addr_out, width: 10
  wire :pc_slowspr_data_out, width: 64
  wire :pc_slowspr_done_out
  wire :pc_slowspr_val_in
  wire :pc_slowspr_rw_in
  wire :pc_slowspr_etid_in, width: 2
  wire :pc_slowspr_addr_in, width: 10
  wire :pc_slowspr_data_in, width: 64
  wire :pc_slowspr_done_in
  wire :fu_slowspr_val_out
  wire :fu_slowspr_rw_out
  wire :fu_slowspr_etid_out, width: 2
  wire :fu_slowspr_addr_out, width: 10
  wire :fu_slowspr_data_out, width: 64
  wire :fu_slowspr_done_out
  wire :fu_slowspr_val_in
  wire :fu_slowspr_rw_in
  wire :fu_slowspr_etid_in, width: 2
  wire :fu_slowspr_addr_in, width: 10
  wire :fu_slowspr_data_in, width: 64
  wire :fu_slowspr_done_in
  wire :mm_slowspr_val_out
  wire :mm_slowspr_rw_out
  wire :mm_slowspr_etid_out, width: 2
  wire :mm_slowspr_addr_out, width: 10
  wire :mm_slowspr_data_out, width: 64
  wire :mm_slowspr_done_out
  wire :mm_slowspr_val_in
  wire :mm_slowspr_rw_in
  wire :mm_slowspr_etid_in, width: 2
  wire :mm_slowspr_addr_in, width: 10
  wire :mm_slowspr_data_in, width: 64
  wire :mm_slowspr_done_in
  wire :xu_iu_hid_mmu_mode
  wire :iu_mm_ierat_req
  wire :iu_mm_ierat_req_nonspec
  wire :iu_mm_ierat_epn, width: 52
  wire :iu_mm_ierat_thdid
  wire :iu_mm_ierat_state, width: 4
  wire :iu_mm_ierat_tid, width: 14
  wire :iu_mm_ierat_flush
  wire :iu_mm_perf_itlb
  wire :mm_iu_ierat_rel_val, width: 5
  wire :mm_iu_ierat_rel_data, width: 132
  wire :mm_iu_t0_ierat_pid, width: 14
  wire :mm_iu_t0_ierat_mmucr0, width: 20
  wire :mm_iu_tlbwe_binv
  wire :cp_mm_except_taken_t0, width: 6
  wire :iu_mm_ierat_mmucr0, width: 18
  wire :iu_mm_ierat_mmucr0_we
  wire :mm_iu_ierat_mmucr1, width: 9
  wire :iu_mm_ierat_mmucr1, width: 4
  wire :iu_mm_ierat_mmucr1_we
  wire :mm_iu_ierat_snoop_coming
  wire :mm_iu_ierat_snoop_val
  wire :mm_iu_ierat_snoop_attr, width: 26
  wire :mm_iu_ierat_snoop_vpn, width: 52
  wire :iu_mm_ierat_snoop_ack
  wire :iu_mm_hold_ack
  wire :iu_mm_bus_snoop_hold_ack
  wire :mm_iu_bus_snoop_hold_req
  wire :mm_iu_bus_snoop_hold_done
  wire :mm_iu_tlbi_complete
  wire :mm_iu_hold_req
  wire :mm_iu_hold_done
  wire :mm_iu_flush_req
  wire :iu_lq_request
  wire :iu_lq_cTag, width: 2
  wire :iu_lq_ra, width: 38
  wire :iu_lq_wimge, width: 5
  wire :iu_lq_userdef, width: 4
  wire :lq_iu_icbi_val
  wire :lq_iu_icbi_addr, width: 36
  wire :iu_lq_icbi_complete
  wire :lq_iu_ici_val
  wire :iu_rv_iu6_t0_i0_vld
  wire :iu_rv_iu6_t0_i0_act
  wire :iu_rv_iu6_t0_i0_rte_lq
  wire :iu_rv_iu6_t0_i0_rte_sq
  wire :iu_rv_iu6_t0_i0_rte_fx0
  wire :iu_rv_iu6_t0_i0_rte_fx1
  wire :iu_rv_iu6_t0_i0_rte_axu0
  wire :iu_rv_iu6_t0_i0_rte_axu1
  wire :iu_rv_iu6_t0_i0_instr, width: 32
  wire :iu_rv_iu6_t0_i0_ifar, width: 20
  wire :iu_rv_iu6_t0_i0_ucode, width: 3
  wire :iu_rv_iu6_t0_i0_2ucode
  wire :iu_rv_iu6_t0_i0_ucode_cnt, width: 3
  wire :iu_rv_iu6_t0_i0_itag, width: 7
  wire :iu_rv_iu6_t0_i0_ord
  wire :iu_rv_iu6_t0_i0_cord
  wire :iu_rv_iu6_t0_i0_spec
  wire :iu_rv_iu6_t0_i0_t1_v
  wire :iu_rv_iu6_t0_i0_t1_t, width: 3
  wire :iu_rv_iu6_t0_i0_t1_p, width: 6
  wire :iu_rv_iu6_t0_i0_t2_v
  wire :iu_rv_iu6_t0_i0_t2_p, width: 6
  wire :iu_rv_iu6_t0_i0_t2_t, width: 3
  wire :iu_rv_iu6_t0_i0_t3_v
  wire :iu_rv_iu6_t0_i0_t3_p, width: 6
  wire :iu_rv_iu6_t0_i0_t3_t, width: 3
  wire :iu_rv_iu6_t0_i0_s1_v
  wire :iu_rv_iu6_t0_i0_s1_p, width: 6
  wire :iu_rv_iu6_t0_i0_s1_t, width: 3
  wire :iu_rv_iu6_t0_i0_s2_v
  wire :iu_rv_iu6_t0_i0_s2_p, width: 6
  wire :iu_rv_iu6_t0_i0_s2_t, width: 3
  wire :iu_rv_iu6_t0_i0_s3_v
  wire :iu_rv_iu6_t0_i0_s3_p, width: 6
  wire :iu_rv_iu6_t0_i0_s3_t, width: 3
  wire :iu_rv_iu6_t0_i0_ilat, width: 4
  wire :iu_rv_iu6_t0_i0_bta, width: 20
  wire :iu_rv_iu6_t0_i0_bta_val
  wire :iu_rv_iu6_t0_i0_br_pred
  wire :iu_rv_iu6_t0_i0_fusion, width: 20
  wire :iu_rv_iu6_t0_i0_ls_ptr, width: 3
  wire :iu_rv_iu6_t0_i0_gshare, width: 18
  wire :iu_rv_iu6_t0_i0_bh_update
  wire :iu_rv_iu6_t0_i0_isLoad
  wire :iu_rv_iu6_t0_i0_isStore
  wire :iu_rv_iu6_t0_i0_s1_itag, width: 7
  wire :iu_rv_iu6_t0_i0_s2_itag, width: 7
  wire :iu_rv_iu6_t0_i0_s3_itag, width: 7
  wire :iu_rv_iu6_t0_i1_vld
  wire :iu_rv_iu6_t0_i1_act
  wire :iu_rv_iu6_t0_i1_rte_lq
  wire :iu_rv_iu6_t0_i1_rte_sq
  wire :iu_rv_iu6_t0_i1_rte_fx0
  wire :iu_rv_iu6_t0_i1_rte_fx1
  wire :iu_rv_iu6_t0_i1_rte_axu0
  wire :iu_rv_iu6_t0_i1_rte_axu1
  wire :iu_rv_iu6_t0_i1_instr, width: 32
  wire :iu_rv_iu6_t0_i1_ifar, width: 20
  wire :iu_rv_iu6_t0_i1_ucode, width: 3
  wire :iu_rv_iu6_t0_i1_ucode_cnt, width: 3
  wire :iu_rv_iu6_t0_i1_itag, width: 7
  wire :iu_rv_iu6_t0_i1_ord
  wire :iu_rv_iu6_t0_i1_cord
  wire :iu_rv_iu6_t0_i1_spec
  wire :iu_rv_iu6_t0_i1_t1_v
  wire :iu_rv_iu6_t0_i1_t1_t, width: 3
  wire :iu_rv_iu6_t0_i1_t1_p, width: 6
  wire :iu_rv_iu6_t0_i1_t2_v
  wire :iu_rv_iu6_t0_i1_t2_p, width: 6
  wire :iu_rv_iu6_t0_i1_t2_t, width: 3
  wire :iu_rv_iu6_t0_i1_t3_v
  wire :iu_rv_iu6_t0_i1_t3_p, width: 6
  wire :iu_rv_iu6_t0_i1_t3_t, width: 3
  wire :iu_rv_iu6_t0_i1_s1_v
  wire :iu_rv_iu6_t0_i1_s1_p, width: 6
  wire :iu_rv_iu6_t0_i1_s1_t, width: 3
  wire :iu_rv_iu6_t0_i1_s1_dep_hit
  wire :iu_rv_iu6_t0_i1_s2_v
  wire :iu_rv_iu6_t0_i1_s2_p, width: 6
  wire :iu_rv_iu6_t0_i1_s2_t, width: 3
  wire :iu_rv_iu6_t0_i1_s2_dep_hit
  wire :iu_rv_iu6_t0_i1_s3_v
  wire :iu_rv_iu6_t0_i1_s3_p, width: 6
  wire :iu_rv_iu6_t0_i1_s3_t, width: 3
  wire :iu_rv_iu6_t0_i1_s3_dep_hit
  wire :iu_rv_iu6_t0_i1_ilat, width: 4
  wire :iu_rv_iu6_t0_i1_bta, width: 20
  wire :iu_rv_iu6_t0_i1_bta_val
  wire :iu_rv_iu6_t0_i1_br_pred
  wire :iu_rv_iu6_t0_i1_fusion, width: 20
  wire :iu_rv_iu6_t0_i1_ls_ptr, width: 3
  wire :iu_rv_iu6_t0_i1_gshare, width: 18
  wire :iu_rv_iu6_t0_i1_bh_update
  wire :iu_rv_iu6_t0_i1_isLoad
  wire :iu_rv_iu6_t0_i1_isStore
  wire :iu_rv_iu6_t0_i1_s1_itag, width: 7
  wire :iu_rv_iu6_t0_i1_s2_itag, width: 7
  wire :iu_rv_iu6_t0_i1_s3_itag, width: 7
  wire :rv_iu_fx0_credit_free
  wire :rv_iu_fx1_credit_free
  wire :rv_iu_axu0_credit_free
  wire :rv_iu_axu1_credit_free
  wire :lq0_iu_execute_vld
  wire :lq0_iu_itag, width: 7
  wire :lq0_iu_n_flush
  wire :lq0_iu_np1_flush
  wire :lq0_iu_dacr_type
  wire :lq0_iu_dacrw, width: 4
  wire :lq0_iu_instr, width: 32
  wire :lq0_iu_eff_addr, width: 64
  wire :lq0_iu_exception_val
  wire :lq0_iu_exception, width: 6
  wire :lq0_iu_flush2ucode
  wire :lq0_iu_flush2ucode_type
  wire :lq0_iu_recirc_val
  wire :lq0_iu_dear_val
  wire :lq1_iu_execute_vld
  wire :lq1_iu_itag, width: 7
  wire :lq1_iu_n_flush
  wire :lq1_iu_np1_flush
  wire :lq1_iu_exception_val
  wire :lq1_iu_exception, width: 6
  wire :lq1_iu_dacr_type
  wire :lq1_iu_dacrw, width: 4
  wire :lq1_iu_perf_events, width: 4
  wire :lq_iu_credit_free
  wire :sq_iu_credit_free
  wire :pc_lq_init_reset
  wire :br_iu_execute_vld
  wire :br_iu_itag, width: 7
  wire :br_iu_bta, width: 62
  wire :br_iu_taken
  wire :br_iu_redirect
  wire :br_iu_perf_events, width: 4
  wire :br_iu_gshare, width: 18
  wire :br_iu_ls_ptr, width: 3
  wire :br_iu_ls_data, width: 20
  wire :br_iu_ls_update
  wire :axu0_rv_itag_vld
  wire :axu0_rv_itag, width: 7
  wire :axu1_rv_itag_vld
  wire :axu1_rv_itag, width: 7
  wire :axu0_rv_hold_all
  wire :axu1_rv_hold_all
  wire :lq_rv_ex2_s1_abort
  wire :lq_rv_ex2_s2_abort
  wire :fx0_rv_ex2_s1_abort
  wire :fx0_rv_ex2_s2_abort
  wire :fx0_rv_ex2_s3_abort
  wire :fx1_rv_ex2_s1_abort
  wire :fx1_rv_ex2_s2_abort
  wire :fx1_rv_ex2_s3_abort
  wire :axu0_rv_ex2_s1_abort
  wire :axu0_rv_ex2_s2_abort
  wire :axu0_rv_ex2_s3_abort
  wire :fu_lq_ex3_abort
  wire :xu_iu_ucode_xer_val
  wire :xu_iu_ucode_xer, width: 7
  wire :xu_iu_execute_vld
  wire :xu_iu_itag, width: 7
  wire :xu_iu_n_flush
  wire :xu_iu_np1_flush
  wire :xu_iu_flush2ucode
  wire :xu0_iu_perf_events, width: 4
  wire :xu_iu_exception_val
  wire :xu_iu_exception, width: 5
  wire :xu_iu_mtiar
  wire :xu_iu_bta, width: 62
  wire :xu1_iu_execute_vld
  wire :xu1_iu_itag, width: 7
  wire :xu_iu_val
  wire :xu_iu_pri_val
  wire :xu_iu_pri, width: 3
  wire :xu_iu_is_eratre
  wire :xu_iu_is_eratwe
  wire :xu_iu_is_eratsx
  wire :xu_iu_is_eratilx
  wire :xu_iu_is_erativax
  wire :xu_iu_ws, width: 2
  wire :xu_iu_t, width: 3
  wire :xu_iu_rs_is, width: 9
  wire :xu_iu_ra_entry, width: 4
  wire :xu_iu_rb, width: 52
  wire :xu_iu_rs_data, width: 64
  wire :xu_iu_ord_ready
  wire :iu_xu_ord_read_done
  wire :iu_xu_ord_write_done
  wire :iu_xu_ord_n_flush_req
  wire :iu_xu_ord_par_err
  wire :mm_xu_ord_read_done
  wire :mm_xu_ord_write_done
  wire :mm_xu_ord_n_flush_req
  wire :mm_xu_ord_np1_flush_req
  wire :mm_xu_ord_tlb_multihit
  wire :mm_xu_ord_tlb_par_err
  wire :mm_xu_ord_lru_par_err
  wire :mm_xu_local_snoop_reject
  wire :mm_xu_itag, width: 7
  wire :xu_mm_ord_ready
  wire :mm_xu_cr0_eq
  wire :mm_xu_cr0_eq_valid
  wire :mm_xu_tlb_miss
  wire :mm_xu_lrat_miss
  wire :mm_xu_tlb_inelig
  wire :mm_xu_pt_fault
  wire :mm_xu_hv_priv
  wire :mm_xu_illeg_instr
  wire :mm_xu_t0_mmucr0_tlbsel, width: 2
  wire :mm_xu_tlb_miss_ored
  wire :mm_xu_lrat_miss_ored
  wire :mm_xu_tlb_inelig_ored
  wire :mm_xu_pt_fault_ored
  wire :mm_xu_hv_priv_ored
  wire :mm_xu_illeg_instr_ored
  wire :mm_xu_cr0_eq_ored
  wire :mm_xu_cr0_eq_valid_ored
  wire :mm_xu_ord_n_flush_req_ored
  wire :mm_xu_ord_np1_flush_req_ored
  wire :mm_xu_ord_read_done_ored
  wire :mm_xu_ord_write_done_ored
  wire :mm_pc_tlb_multihit_err_ored
  wire :mm_pc_tlb_par_err_ored
  wire :mm_pc_lru_par_err_ored
  wire :mm_pc_local_snoop_reject_ored
  wire :mm_tlb_multihit_err
  wire :mm_tlb_par_err
  wire :mm_lru_par_err
  wire :mm_iu_local_snoop_reject
  wire :iu_xu_ex5_data, width: 64
  wire :xu_lq_act
  wire :xu_lq_val
  wire :xu_lq_is_eratre
  wire :xu_lq_is_eratwe
  wire :xu_lq_is_eratsx
  wire :xu_lq_is_eratilx
  wire :xu_lq_ws, width: 2
  wire :xu_lq_t, width: 3
  wire :xu_lq_rs_is, width: 9
  wire :xu_lq_ra_entry, width: 5
  wire :xu_lq_rb, width: 52
  wire :xu_lq_rs_data, width: 64
  wire :xu_lq_ord_ready
  wire :xu_lq_hold_req
  wire :lq_xu_ord_read_done
  wire :lq_xu_ord_write_done
  wire :lq_xu_ord_n_flush_req
  wire :lq_xu_ord_par_err
  wire :lq_xu_ex5_data, width: 64
  wire :lq_xu_dbell_val
  wire :lq_xu_dbell_type, width: 5
  wire :lq_xu_dbell_brdcast
  wire :lq_xu_dbell_lpid_match
  wire :lq_xu_dbell_pirtag, width: 14
  wire :xu_mm_is_tlbre
  wire :xu_mm_is_tlbwe
  wire :xu_mm_is_tlbsx
  wire :xu_mm_is_tlbsxr
  wire :xu_mm_is_tlbsrx
  wire :xu_mm_is_tlbivax
  wire :xu_mm_is_tlbilx
  wire :xu_mm_ra_entry, width: 12
  wire :xu_mm_rb, width: 64
  wire :lq_xu_spr_xucr0_cslc_xuop
  wire :lq_xu_spr_xucr0_cslc_binv
  wire :lq_xu_spr_xucr0_clo
  wire :lq_xu_spr_xucr0_cul
  wire :lq_iu_spr_dbcr3_ivc
  wire :axu0_iu_execute_vld
  wire :axu0_iu_itag, width: 7
  wire :axu0_iu_n_flush
  wire :axu0_iu_np1_flush
  wire :axu0_iu_n_np1_flush
  wire :axu0_iu_flush2ucode
  wire :axu0_iu_flush2ucode_type
  wire :axu0_iu_exception_val
  wire :axu0_iu_exception, width: 4
  wire :axu0_iu_async_fex
  wire :axu0_iu_perf_events, width: 4
  wire :axu1_iu_execute_vld
  wire :axu1_iu_itag, width: 7
  wire :axu1_iu_n_flush
  wire :axu1_iu_np1_flush
  wire :axu1_iu_flush2ucode
  wire :axu1_iu_flush2ucode_type
  wire :axu1_iu_exception_val
  wire :axu1_iu_exception, width: 4
  wire :axu1_iu_perf_events, width: 4
  wire :cp_flush
  wire :cp_t0_next_itag, width: 7
  wire :cp_t0_flush_itag, width: 7
  wire :cp_t0_flush_ifar, width: 62
  wire :cp_axu_i0_t1_v
  wire :cp_axu_i1_t1_v
  wire :cp_axu_t0_i0_t1_t, width: 3
  wire :cp_axu_t0_i0_t1_p, width: 6
  wire :cp_axu_t0_i1_t1_t, width: 3
  wire :cp_axu_t0_i1_t1_p, width: 6
  wire :cp_t1_next_itag, width: 7
  wire :cp_t1_flush_itag, width: 7
  wire :cp_t1_flush_ifar, width: 62
  wire :cp_axu_t1_i0_t1_t, width: 3
  wire :cp_axu_t1_i0_t1_p, width: 6
  wire :cp_axu_t1_i1_t1_t, width: 3
  wire :cp_axu_t1_i1_t1_p, width: 6
  wire :cp_is_isync
  wire :cp_is_csync
  wire :gpr_xu0_ex1_r0d, width: 72
  wire :gpr_xu0_ex1_r1d, width: 72
  wire :gpr_xu0_ex1_r2d, width: 72
  wire :xu0_gpr_ex6_we
  wire :xu0_gpr_ex6_wa, width: 6
  wire :xu0_gpr_ex6_wd, width: 72
  wire :gpr_xu1_ex1_r0d, width: 72
  wire :gpr_xu1_ex1_r1d, width: 72
  wire :gpr_xu1_ex1_r2d, width: 72
  wire :xu1_gpr_ex3_we
  wire :xu1_gpr_ex3_wa, width: 6
  wire :xu1_gpr_ex3_wd, width: 72
  wire :rv_lq_gpr_ex1_r0d, width: 72
  wire :rv_lq_gpr_ex1_r1d, width: 72
  wire :gpr_lq_ex1_r2d, width: 72
  wire :lq_rv_gpr_ex6_we
  wire :lq_rv_gpr_ex6_wa, width: 6
  wire :lq_rv_gpr_ex6_wd, width: 72
  wire :lq_xu_gpr_ex5_we
  wire :lq_xu_gpr_ex5_wa, width: 9
  wire :lq_rv_gpr_rel_we
  wire :lq_rv_gpr_rel_wa, width: 6
  wire :lq_rv_gpr_rel_wd, width: 72
  wire :lq_xu_gpr_rel_we
  wire :lq_xu_gpr_rel_wa, width: 9
  wire :lq_xu_gpr_rel_wd, width: 72
  wire :lq_xu_cr_ex5_we
  wire :lq_xu_cr_ex5_wa, width: 5
  wire :lq_xu_cr_l2_we
  wire :lq_xu_cr_l2_wa, width: 5
  wire :lq_xu_cr_l2_wd, width: 4
  wire :iu_rf_t0_xer_p, width: 4
  wire :xu_lq_xer_cp_rd
  wire :rv_fx0_vld
  wire :rv_fx0_s1_v
  wire :rv_fx0_s1_p, width: 6
  wire :rv_fx0_s1_t, width: 3
  wire :rv_fx0_s2_v
  wire :rv_fx0_s2_p, width: 6
  wire :rv_fx0_s2_t, width: 3
  wire :rv_fx0_s3_v
  wire :rv_fx0_s3_p, width: 6
  wire :rv_fx0_s3_t, width: 3
  wire :rv_fx0_ex0_instr, width: 32
  wire :rv_fx0_ex0_ifar, width: 20
  wire :rv_fx0_ex0_itag, width: 7
  wire :rv_fx0_ex0_ucode, width: 3
  wire :rv_fx0_ex0_ucode_cnt, width: 3
  wire :rv_fx0_ex0_ord
  wire :rv_fx0_ex0_t1_v
  wire :rv_fx0_ex0_t1_p, width: 6
  wire :rv_fx0_ex0_t1_t, width: 3
  wire :rv_fx0_ex0_t2_v
  wire :rv_fx0_ex0_t2_p, width: 6
  wire :rv_fx0_ex0_t2_t, width: 3
  wire :rv_fx0_ex0_t3_v
  wire :rv_fx0_ex0_t3_p, width: 6
  wire :rv_fx0_ex0_t3_t, width: 3
  wire :rv_fx0_ex0_s1_v
  wire :rv_fx0_ex0_s2_v
  wire :rv_fx0_ex0_s2_t, width: 3
  wire :rv_fx0_ex0_s3_v
  wire :rv_fx0_ex0_s3_t, width: 3
  wire :rv_fx0_ex0_fusion, width: 20
  wire :rv_fx0_ex0_pred_bta, width: 20
  wire :rv_fx0_ex0_bta_val
  wire :rv_fx0_ex0_br_pred
  wire :rv_fx0_ex0_ls_ptr, width: 3
  wire :rv_fx0_ex0_bh_update
  wire :rv_fx0_ex0_gshare, width: 18
  wire :rv_fx0_ex0_spec_flush
  wire :rv_fx0_ex1_spec_flush
  wire :rv_fx0_ex2_spec_flush
  wire :fx0_rv_hold_all
  wire :fx0_rv_ord_itag, width: 7
  wire :fx0_rv_ord_complete
  wire :rv_fx1_vld
  wire :rv_fx1_s1_v
  wire :rv_fx1_s1_p, width: 6
  wire :rv_fx1_s1_t, width: 3
  wire :rv_fx1_s2_v
  wire :rv_fx1_s2_p, width: 6
  wire :rv_fx1_s2_t, width: 3
  wire :rv_fx1_s3_v
  wire :rv_fx1_s3_p, width: 6
  wire :rv_fx1_s3_t, width: 3
  wire :rv_fx1_ex0_instr, width: 32
  wire :rv_fx1_ex0_itag, width: 7
  wire :rv_fx1_ex0_ucode, width: 3
  wire :rv_fx1_ex0_t1_v
  wire :rv_fx1_ex0_t1_p, width: 6
  wire :rv_fx1_ex0_t2_v
  wire :rv_fx1_ex0_t2_p, width: 6
  wire :rv_fx1_ex0_t3_v
  wire :rv_fx1_ex0_t3_p, width: 6
  wire :rv_fx1_ex0_s1_v
  wire :rv_fx1_ex0_s3_t, width: 3
  wire :rv_fx1_ex0_isStore
  wire :rv_fx1_ex0_spec_flush
  wire :rv_fx1_ex1_spec_flush
  wire :rv_fx1_ex2_spec_flush
  wire :fx1_rv_hold_all
  wire :fx1_rv_hold_ordered
  wire :lq_xu_axu_ex4_addr, width: 5
  wire :lq_xu_axu_ex5_we
  wire :lq_xu_axu_ex5_le
  wire :xu_axu_lq_ex4_addr, width: 5
  wire :xu_axu_lq_ex5_we
  wire :xu_axu_lq_ex5_le
  wire :xu_axu_lq_ex5_wa, width: 9
  wire :xu_axu_lq_ex5_wd, width: 64
  wire :lq_xu_axu_rel_we
  wire :lq_xu_axu_rel_le
  wire :xu_axu_lq_rel_we
  wire :xu_axu_lq_rel_le
  wire :xu_axu_lq_rel_wa, width: 9
  wire :xu_axu_lq_rel_wd, width: 72
  wire :axu_xu_lq_ex_stq_val
  wire :axu_xu_lq_ex_stq_itag, width: 7
  wire :axu_xu_lq_exp1_stq_data, width: 64
  wire :xu_lq_axu_ex_stq_val
  wire :xu_lq_axu_ex_stq_itag, width: 7
  wire :xu_lq_axu_exp1_stq_data, width: 64
  wire :axu_xu_lq_exp1_sto_parity_err
  wire :rv_lq_rvs_empty
  wire :rv_lq_vld
  wire :rv_lq_ex0_itag, width: 7
  wire :rv_lq_isLoad
  wire :rv_lq_rv1_i0_vld
  wire :rv_lq_rv1_i0_ucode_preissue
  wire :rv_lq_rv1_i0_2ucode
  wire :rv_lq_rv1_i0_ucode_cnt, width: 3
  wire :rv_lq_rv1_i0_s3_t, width: 3
  wire :rv_lq_rv1_i0_isLoad
  wire :rv_lq_rv1_i0_isStore
  wire :rv_lq_rv1_i0_itag, width: 7
  wire :rv_lq_rv1_i0_rte_lq
  wire :rv_lq_rv1_i0_rte_sq
  wire :rv_lq_rv1_i0_ifar, width: 12
  wire :rv_lq_rv1_i1_vld
  wire :rv_lq_rv1_i1_ucode_preissue
  wire :rv_lq_rv1_i1_2ucode
  wire :rv_lq_rv1_i1_ucode_cnt, width: 3
  wire :rv_lq_rv1_i1_s3_t, width: 3
  wire :rv_lq_rv1_i1_isLoad
  wire :rv_lq_rv1_i1_isStore
  wire :rv_lq_rv1_i1_itag, width: 7
  wire :rv_lq_rv1_i1_rte_lq
  wire :rv_lq_rv1_i1_rte_sq
  wire :rv_lq_rv1_i1_ifar, width: 12
  wire :rv_lq_ex0_instr, width: 32
  wire :rv_lq_ex0_ucode, width: 3
  wire :rv_lq_ex0_ucode_cnt, width: 3
  wire :rv_lq_ex0_spec
  wire :rv_lq_ex0_t1_v
  wire :rv_lq_ex0_t1_p, width: 6
  wire :rv_lq_ex0_t3_p, width: 6
  wire :rv_lq_ex0_s1_v
  wire :rv_lq_ex0_s2_v
  wire :rv_lq_ex0_s2_t, width: 3
  wire :lq_rv_hold_all
  wire :lq_rv_itag0_vld
  wire :lq_rv_itag0, width: 7
  wire :lq_rv_itag1_vld
  wire :lq_rv_itag1, width: 7
  wire :lq_rv_itag2_vld
  wire :lq_rv_itag2, width: 7
  wire :lq_rv_itag0_spec
  wire :lq_rv_itag0_abort
  wire :lq_rv_itag1_restart
  wire :lq_rv_itag1_abort
  wire :lq_rv_itag1_hold
  wire :lq_rv_itag1_cord
  wire :lq_rv_clr_hold
  wire :lq_rv_ord_complete
  wire :rv_sq_s3_p, width: 6
  wire :rv_axu0_vld
  wire :rv_axu0_s1_v
  wire :rv_axu0_s1_p, width: 6
  wire :rv_axu0_s1_t, width: 3
  wire :rv_axu0_s2_v
  wire :rv_axu0_s2_p, width: 6
  wire :rv_axu0_s2_t, width: 3
  wire :rv_axu0_s3_v
  wire :rv_axu0_s3_p, width: 6
  wire :rv_axu0_s3_t, width: 3
  wire :rv_axu0_s1_spec
  wire :rv_axu0_s1_itag, width: 7
  wire :rv_axu0_s2_spec
  wire :rv_axu0_s2_itag, width: 7
  wire :rv_axu0_s3_spec
  wire :rv_axu0_s3_itag, width: 7
  wire :rv_axu0_ex0_itag, width: 7
  wire :rv_axu0_ex0_instr, width: 32
  wire :rv_axu0_ex0_ucode, width: 3
  wire :rv_axu0_ex0_t1_v
  wire :rv_axu0_ex0_t1_p, width: 6
  wire :rv_axu0_ex0_t2_p, width: 6
  wire :rv_axu0_ex0_t3_p, width: 6
  wire :axu0_rv_ord_complete
  wire :sq_rv_itag0_vld
  wire :sq_rv_itag0, width: 7
  wire :iu_lq_i0_completed
  wire :iu_lq_i1_completed
  wire :iu_lq_t0_i0_completed_itag, width: 7
  wire :iu_lq_t0_i1_completed_itag, width: 7
  wire :iu_lq_recirc_val
  wire :iu_lq_ls5_tlb_data, width: 64
  wire :fu_lq_ex2_store_data_val
  wire :fu_lq_ex2_store_itag, width: 7
  wire :fu_lq_ex3_store_data, width: 64
  wire :mm_lq_lsu_req
  wire :mm_lq_lsu_ttype, width: 2
  wire :mm_lq_lsu_wimge, width: 5
  wire :mm_lq_lsu_u, width: 4
  wire :mm_lq_lsu_addr, width: 42
  wire :mm_lq_lsu_lpid, width: 8
  wire :mm_lq_lsu_lpidr, width: 8
  wire :mm_lq_lsu_gs
  wire :mm_lq_lsu_ind
  wire :mm_lq_lsu_lbit
  wire :lq_mm_lsu_token
  wire :xu_lq_xucr0_aflsta
  wire :xu_lq_xucr0_cred
  wire :xu_lq_xucr0_rel
  wire :xu_lq_xucr0_flsta
  wire :xu_lq_xucr0_l2siw
  wire :xu_lq_xucr0_flh2l2
  wire :xu_lq_xucr0_dc_dis
  wire :xu_lq_xucr0_wlk
  wire :xu_lq_xucr0_clfc
  wire :xu_lq_xucr0_bypErat
  wire :lq_mm_derat_req
  wire :lq_mm_derat_epn, width: 52
  wire :lq_mm_derat_thdid
  wire :lq_mm_derat_req_emq, width: 4
  wire :lq_mm_derat_ttype, width: 2
  wire :lq_mm_derat_state, width: 4
  wire :lq_mm_derat_lpid, width: 8
  wire :lq_mm_derat_tid, width: 14
  wire :lq_mm_derat_req_nonspec
  wire :lq_mm_derat_req_itag, width: 7
  wire :lq_mm_perf_dtlb
  wire :mm_lq_derat_rel_val, width: 5
  wire :mm_lq_derat_rel_data, width: 132
  wire :mm_lq_derat_rel_emq, width: 4
  wire :mm_lq_derat_rel_itag, width: 7
  wire :mm_lq_derat_snoop_coming
  wire :mm_lq_derat_snoop_val
  wire :mm_lq_derat_snoop_attr, width: 26
  wire :mm_lq_derat_snoop_vpn, width: 52
  wire :lq_mm_derat_snoop_ack
  wire :mm_lq_t0_derat_pid, width: 14
  wire :mm_lq_t0_derat_mmucr0, width: 20
  wire :lq_mm_derat_mmucr0, width: 18
  wire :lq_mm_derat_mmucr0_we
  wire :mm_lq_derat_mmucr1, width: 10
  wire :lq_mm_derat_mmucr1, width: 5
  wire :lq_mm_derat_mmucr1_we
  wire :lq_mm_lmq_stq_empty
  wire :lq_fu_ex4_eff_addr, width: 5
  wire :lq_fu_ex5_load_val
  wire :lq_fu_ex5_load_le
  wire :lq_fu_ex5_load_data, width: 64
  wire :pc_iu_ram_instr, width: 32
  wire :pc_iu_ram_instr_ext, width: 4
  wire :pc_iu_ram_active
  wire :pc_iu_ram_flush_thread
  wire :pc_iu_ram_issue
  wire :iu_pc_ram_done
  wire :iu_pc_ram_interrupt
  wire :iu_pc_ram_unsupported
  wire :xu_pc_ram_data_val
  wire :xu_pc_ram_data, width: 64
  wire :xu_pc_ram_exception
  wire :pc_xu_ram_active
  wire :pc_xu_msrovride_enab
  wire :xu_iu_msrovride_enab
  wire :pc_xu_msrovride_pr
  wire :pc_xu_msrovride_gs
  wire :pc_xu_msrovride_de
  wire :pc_lq_ram_active
  wire :lq_pc_ram_data_val
  wire :lq_pc_ram_data, width: 64
  wire :pc_iu_stop
  wire :pc_iu_step
  wire :iu_pc_step_done
  wire :iu_pc_stop_dbg_event
  wire :xu_pc_stop_dnh_instr
  wire :pc_iu_t0_dbg_action, width: 3
  wire :pc_iu_dbg_action_int, width: 3
  wire :pc_xu_extirpts_dis_on_stop
  wire :pc_xu_timebase_dis_on_stop
  wire :pc_xu_decrem_dis_on_stop
  wire :ac_an_power_managed_int
  wire :pc_xu_spr_dbcr0_edm
  wire :pc_iu_spr_dbcr0_edm
  wire :spr_msr_ucle
  wire :spr_msr_spv
  wire :spr_msr_fp
  wire :spr_msr_fe0
  wire :spr_msr_fe1
  wire :spr_msr_de
  wire :spr_msrp_uclep
  wire :spr_msr_pr
  wire :spr_msr_is
  wire :spr_msr_cm
  wire :spr_msr_gs
  wire :spr_msr_ee
  wire :spr_msr_ce
  wire :spr_msr_me
  wire :spr_msr_ds
  wire :spr_dbcr0_idm
  wire :spr_dbcr0_icmp
  wire :spr_dbcr0_brt
  wire :spr_dbcr0_irpt
  wire :spr_dbcr0_trap
  wire :xu_iu_iac1_en
  wire :xu_iu_iac2_en
  wire :xu_iu_iac3_en
  wire :xu_iu_iac4_en
  wire :spr_dbcr0_dac1, width: 2
  wire :spr_dbcr0_dac2, width: 2
  wire :spr_dbcr0_dac3, width: 2
  wire :spr_dbcr0_dac4, width: 2
  wire :spr_dbcr0_ret
  wire :spr_dbcr1_iac12m
  wire :spr_dbcr1_iac34m
  wire :spr_ccr2_en_dcr
  wire :spr_ccr2_en_trace
  wire :spr_ccr2_en_pc
  wire :spr_ccr2_ifratsc, width: 9
  wire :spr_ccr2_ifrat
  wire :spr_ccr2_dfratsc, width: 9
  wire :spr_ccr2_dfrat
  wire :spr_ccr2_ucode_dis
  wire :spr_ccr2_ap, width: 4
  wire :spr_ccr2_en_attn
  wire :spr_ccr2_en_ditc
  wire :spr_ccr2_en_icswx
  wire :spr_ccr2_notlb
  wire :spr_xucr0_clfc
  wire :spr_xucr0_cls
  wire :spr_xucr0_mbar_ack
  wire :spr_xucr0_tlbsync
  wire :spr_xucr0_aflsta
  wire :spr_xucr0_mddp
  wire :spr_xucr0_cred
  wire :spr_xucr0_rel
  wire :spr_xucr0_mdcp
  wire :spr_xucr0_flsta
  wire :spr_xucr0_l2siw
  wire :spr_xucr0_flh2l2
  wire :spr_xucr0_dc_dis
  wire :spr_xucr0_wlk
  wire :spr_xucr0_trace_um, width: 4
  wire :spr_cpcr2_lsu_inorder
  wire :xu_iu_epcr_extgs
  wire :xu_iu_epcr_dtlbgs
  wire :xu_iu_epcr_itlbgs
  wire :xu_iu_epcr_dsigs
  wire :xu_iu_epcr_isigs
  wire :xu_iu_epcr_duvd
  wire :spr_epcr_dgtmi
  wire :xu_iu_epcr_icm
  wire :xu_iu_epcr_gicm
  wire :xu_mm_spr_epcr_dmiuh
  wire :iu_lq_spr_iucr0_icbi_ack
  wire :rv_fx0_ex0_s1_fx0_sel, width: 11
  wire :rv_fx0_ex0_s2_fx0_sel, width: 11
  wire :rv_fx0_ex0_s3_fx0_sel, width: 11
  wire :rv_fx0_ex0_s1_lq_sel, width: 5
  wire :rv_fx0_ex0_s2_lq_sel, width: 5
  wire :rv_fx0_ex0_s3_lq_sel, width: 5
  wire :rv_fx0_ex0_s1_fx1_sel, width: 6
  wire :rv_fx0_ex0_s2_fx1_sel, width: 6
  wire :rv_fx0_ex0_s3_fx1_sel, width: 6
  wire :rv_lq_ex0_s1_fx0_sel, width: 11
  wire :rv_lq_ex0_s2_fx0_sel, width: 11
  wire :rv_lq_ex0_s1_lq_sel, width: 5
  wire :rv_lq_ex0_s2_lq_sel, width: 5
  wire :rv_lq_ex0_s1_fx1_sel, width: 6
  wire :rv_lq_ex0_s2_fx1_sel, width: 6
  wire :rv_fx1_ex0_s1_fx0_sel, width: 11
  wire :rv_fx1_ex0_s2_fx0_sel, width: 11
  wire :rv_fx1_ex0_s3_fx0_sel, width: 11
  wire :rv_fx1_ex0_s1_lq_sel, width: 5
  wire :rv_fx1_ex0_s2_lq_sel, width: 5
  wire :rv_fx1_ex0_s3_lq_sel, width: 5
  wire :rv_fx1_ex0_s1_fx1_sel, width: 6
  wire :rv_fx1_ex0_s2_fx1_sel, width: 6
  wire :rv_fx1_ex0_s3_fx1_sel, width: 6
  wire :rv_fx0_ex0_s1_rel_sel, width: 2
  wire :rv_fx0_ex0_s2_rel_sel, width: 2
  wire :rv_fx0_ex0_s3_rel_sel, width: 2
  wire :rv_lq_ex0_s1_rel_sel, width: 2
  wire :rv_lq_ex0_s2_rel_sel, width: 2
  wire :rv_fx1_ex0_s1_rel_sel, width: 2
  wire :rv_fx1_ex0_s2_rel_sel, width: 2
  wire :rv_fx1_ex0_s3_rel_sel, width: 2
  wire :lq_xu_ex5_cr, width: 4
  wire :fxu0_fxu1_ex3_rt, width: 64
  wire :fxu0_fxu1_ex3_cr, width: 4
  wire :fxu0_fxu1_ex3_xer, width: 10
  wire :fxu1_fxu0_ex3_rt, width: 64
  wire :fxu1_fxu0_ex3_cr, width: 4
  wire :fxu1_fxu0_ex3_xer, width: 10
  wire :xu0_lq_ex3_rt, width: 64
  wire :xu0_lq_ex4_rt, width: 64
  wire :xu1_lq_ex3_act
  wire :xu0_lq_ex6_rt, width: 64
  wire :xu1_lq_ex6_act
  wire :xu1_lq_ex3_abort
  wire :xu1_lq_ex3_rt, width: 64
  wire :xu0_lq_ex3_act
  wire :xu0_lq_ex3_abort
  wire :xu1_lq_ex3_illeg_lswx
  wire :xu1_lq_ex3_strg_noop
  wire :xu1_lq_ex2_stq_val
  wire :xu1_lq_ex2_stq_itag, width: 7
  wire :xu1_lq_ex2_stq_size, width: 4
  wire :xu1_lq_ex2_stq_dvc1_cmp, width: 8
  wire :xu1_lq_ex2_stq_dvc2_cmp, width: 8
  wire :lq_xu_ex5_act
  wire :lq_xu_ex5_rt, width: 64
  wire :lq_xu_ex5_abort
  wire :xu_axu_lq_ex5_abort
  wire :cr_r3a, width: 5
  wire :cr_r3d, width: 4
  wire :axu0_cr_w4e
  wire :axu0_cr_w4a, width: 5
  wire :axu0_cr_w4d, width: 4
  wire :xer_r1a, width: 4
  wire :xer_r1d, width: 10
  wire :xer_r2a, width: 4
  wire :xer_r2d, width: 10
  wire :xer_r3a, width: 4
  wire :xer_r3d, width: 10
  wire :xer_r4a, width: 4
  wire :xer_r4d, width: 10
  wire :xer_r5a, width: 4
  wire :xer_r5d, width: 10
  wire :xer_r6a, width: 4
  wire :xer_r6d, width: 10
  wire :scan_in_ic
  wire :scan_out_ic
  wire :scan_in_rv
  wire :scan_out_rv
  wire :scan_in_xu, width: 4
  wire :scan_out_xu, width: 4
  wire :scan_in_lq, width: 25
  wire :scan_out_lq, width: 25
  wire :scan_in_rf_gpr
  wire :scan_out_rf_gpr
  wire :scan_in_rf_ctr
  wire :scan_out_rf_ctr
  wire :scan_in_rf_lr
  wire :scan_out_rf_lr
  wire :scan_in_rf_cr
  wire :scan_out_rf_cr
  wire :scan_in_rf_xer
  wire :scan_out_rf_xer
  wire :scan_in_br
  wire :scan_out_br
  wire :scan_in_rv_byp
  wire :scan_out_rv_byp
  wire :iu_xu_icache_quiesce
  wire :iu_pc_icache_quiesce
  wire :iu_mm_lmq_empty
  wire :force_xhdl0
  wire :iu_xu_stop
  wire :xu_iu_run_thread
  wire :xu_iu_single_instr_mode
  wire :xu_iu_raise_iss_pri
  wire :xu_iu_np1_async_flush
  wire :iu_xu_async_complete
  wire :iu_xu_credits_returned
  wire :iu_xu_quiesce
  wire :iu_pc_quiesce
  wire :iu_xu_act
  wire :iu_xu_rfi
  wire :iu_xu_rfgi
  wire :iu_xu_rfci
  wire :iu_xu_rfmci
  wire :iu_xu_int
  wire :iu_xu_gint
  wire :iu_xu_cint
  wire :iu_xu_mcint
  wire :iu_xu_t0_nia, width: 62
  wire :iu_xu_t0_esr, width: 17
  wire :iu_xu_t0_mcsr, width: 15
  wire :iu_xu_t0_dbsr, width: 19
  wire :iu_xu_t0_dear, width: 64
  wire :iu_xu_dear_update
  wire :iu_xu_dbsr_update
  wire :iu_xu_dbsr_ude
  wire :iu_xu_dbsr_ide
  wire :iu_xu_esr_update
  wire :iu_xu_dbell_taken
  wire :iu_xu_cdbell_taken
  wire :iu_xu_gdbell_taken
  wire :iu_xu_gcdbell_taken
  wire :iu_xu_gmcdbell_taken
  wire :xu_iu_dbsr_ide
  wire :iu_xu_instr_cpl
  wire :xu_iu_external_mchk
  wire :xu_iu_ext_interrupt
  wire :xu_iu_dec_interrupt
  wire :xu_iu_udec_interrupt
  wire :xu_iu_perf_interrupt
  wire :xu_iu_fit_interrupt
  wire :xu_iu_crit_interrupt
  wire :xu_iu_wdog_interrupt
  wire :xu_iu_gwdog_interrupt
  wire :xu_iu_gfit_interrupt
  wire :xu_iu_gdec_interrupt
  wire :xu_iu_dbell_interrupt
  wire :xu_iu_cdbell_interrupt
  wire :xu_iu_gdbell_interrupt
  wire :xu_iu_gcdbell_interrupt
  wire :xu_iu_gmcdbell_interrupt
  wire :xu_iu_t0_rest_ifar, width: 62
  wire :lq_xu_quiesce
  wire :mm_xu_quiesce
  wire :mm_pc_tlb_req_quiesce
  wire :mm_pc_tlb_ctl_quiesce
  wire :mm_pc_htw_quiesce
  wire :mm_pc_inval_quiesce
  wire :xu_pc_running
  wire :lq_pc_ldq_quiesce
  wire :lq_pc_stq_quiesce
  wire :lq_pc_pfetch_quiesce
  wire :rp_pc_scom_dch_q
  wire :rp_pc_scom_cch_q
  wire :pc_rp_scom_dch
  wire :pc_rp_scom_cch
  wire :pc_rp_special_attn
  wire :pc_rp_checkstop, width: 3
  wire :pc_rp_local_checkstop, width: 3
  wire :pc_rp_recov_err, width: 3
  wire :pc_rp_trace_error
  wire :pc_rp_livelock_active
  wire :rp_pc_checkstop_q
  wire :lq_pc_err_dcache_parity
  wire :lq_pc_err_dcachedir_ldp_parity
  wire :lq_pc_err_dcachedir_stp_parity
  wire :lq_pc_err_dcachedir_ldp_multihit
  wire :lq_pc_err_dcachedir_stp_multihit
  wire :lq_pc_err_prefetcher_parity
  wire :iu_pc_err_btb_parity
  wire :lq_pc_err_relq_parity
  wire :xu_pc_err_sprg_ecc
  wire :xu_pc_err_sprg_ue
  wire :xu_pc_err_regfile_parity
  wire :xu_pc_err_regfile_ue
  wire :lq_pc_err_regfile_parity
  wire :lq_pc_err_regfile_ue
  wire :lq_pc_err_l2intrf_ecc
  wire :lq_pc_err_l2intrf_ue
  wire :lq_pc_err_l2credit_overrun
  wire :lq_pc_err_invld_reld
  wire :xu_pc_err_llbust_attempt
  wire :xu_pc_err_llbust_failed
  wire :xu_pc_err_wdt_reset
  wire :iu_pc_err_cpArray_parity
  wire :iu_pc_err_debug_event
  wire :iu_pc_err_ucode_illegal
  wire :iu_pc_err_mchk_disabled
  wire :lq_pc_err_derat_parity
  wire :lq_pc_err_derat_multihit
  wire :iu_pc_err_attention_instr
  wire :pc_iu_inj_icachedir_multihit
  wire :pc_lq_inj_dcache_parity
  wire :pc_lq_inj_dcachedir_ldp_parity
  wire :pc_lq_inj_dcachedir_stp_parity
  wire :pc_lq_inj_dcachedir_ldp_multihit
  wire :pc_lq_inj_dcachedir_stp_multihit
  wire :pc_lq_inj_prefetcher_parity
  wire :pc_lq_inj_relq_parity
  wire :pc_lq_inj_regfile_parity
  wire :pc_xu_inj_sprg_ecc
  wire :pc_fx0_inj_regfile_parity
  wire :pc_fx1_inj_regfile_parity
  wire :pc_xu_inj_llbust_attempt
  wire :pc_xu_inj_llbust_failed
  wire :pc_iu_inj_cpArray_parity
  wire :rp_pc_pm_thread_stop_q
  wire :rp_pc_pm_fetch_halt_q
  wire :xu_pc_spr_ccr0_pme, width: 2
  wire :pc_iu_pm_fetch_halt
  wire :xu_pc_spr_ccr0_we
  wire :pc_rp_pm_thread_running
  wire :pc_rp_power_managed
  wire :pc_rp_rvwinkle_mode
  wire :pc_xu_pm_hold_thread
  wire :rp_pc_debug_stop_q
  wire :pc_iu_trace_bus_enable
  wire :pc_rv_trace_bus_enable
  wire :pc_mm_trace_bus_enable
  wire :pc_xu_trace_bus_enable
  wire :pc_lq_trace_bus_enable
  wire :xu_pc_perfmon_alert
  wire :pc_xu_spr_cesr1_pmae
  wire :pc_iu_debug_mux1_ctrls, width: 11
  wire :pc_iu_debug_mux2_ctrls, width: 11
  wire :pc_rv_debug_mux_ctrls, width: 11
  wire :pc_mm_debug_mux_ctrls, width: 11
  wire :pc_xu_debug_mux_ctrls, width: 11
  wire :pc_lq_debug_mux1_ctrls, width: 11
  wire :pc_lq_debug_mux2_ctrls, width: 11
  wire :pc_xu_cache_par_err_event
  wire :pc_iu_event_bus_enable
  wire :pc_rv_event_bus_enable
  wire :pc_rp_event_bus_enable
  wire :pc_mm_event_bus_enable
  wire :pc_xu_event_bus_enable
  wire :pc_lq_event_bus_enable
  wire :pc_iu_event_count_mode, width: 3
  wire :pc_rv_event_count_mode, width: 3
  wire :pc_mm_event_count_mode, width: 3
  wire :pc_xu_event_count_mode, width: 3
  wire :pc_lq_event_count_mode, width: 3
  wire :pc_rv_event_mux_ctrls, width: 40
  wire :rv_rp_event_bus, width: 8
  wire :pc_iu_instr_trace_mode
  wire :pc_iu_instr_trace_tid, width: 2
  wire :pc_lq_instr_trace_mode
  wire :pc_lq_instr_trace_tid
  wire :pc_xu_instr_trace_mode
  wire :pc_xu_instr_trace_tid, width: 2
  wire :pc_lq_event_bus_seldbghi
  wire :pc_lq_event_bus_seldbglo
  wire :rp_pc_rtim_sl_thold_7
  wire :rp_pc_func_sl_thold_7
  wire :rp_pc_func_nsl_thold_7
  wire :rp_pc_ary_nsl_thold_7
  wire :rp_pc_sg_7
  wire :rp_pc_fce_7
  wire :pc_rp_ccflush_out_dc
  wire :pc_rp_gptr_sl_thold_4
  wire :pc_rp_time_sl_thold_4
  wire :pc_rp_repr_sl_thold_4
  wire :pc_rp_abst_sl_thold_4
  wire :pc_rp_abst_slp_sl_thold_4
  wire :pc_rp_regf_sl_thold_4
  wire :pc_rp_regf_slp_sl_thold_4
  wire :pc_rp_func_sl_thold_4
  wire :pc_rp_func_slp_sl_thold_4
  wire :pc_rp_cfg_sl_thold_4
  wire :pc_rp_cfg_slp_sl_thold_4
  wire :pc_rp_func_nsl_thold_4
  wire :pc_rp_func_slp_nsl_thold_4
  wire :pc_rp_ary_nsl_thold_4
  wire :pc_rp_ary_slp_nsl_thold_4
  wire :pc_rp_rtim_sl_thold_4
  wire :pc_rp_sg_4
  wire :pc_rp_fce_4
  wire :rp_iu_ccflush_dc
  wire :rp_iu_gptr_sl_thold_3
  wire :rp_iu_time_sl_thold_3
  wire :rp_iu_repr_sl_thold_3
  wire :rp_iu_abst_sl_thold_3
  wire :rp_iu_abst_slp_sl_thold_3
  wire :rp_iu_regf_slp_sl_thold_3
  wire :rp_iu_func_sl_thold_3
  wire :rp_iu_func_slp_sl_thold_3
  wire :rp_iu_cfg_sl_thold_3
  wire :rp_iu_cfg_slp_sl_thold_3
  wire :rp_iu_func_nsl_thold_3
  wire :rp_iu_func_slp_nsl_thold_3
  wire :rp_iu_ary_nsl_thold_3
  wire :rp_iu_ary_slp_nsl_thold_3
  wire :rp_iu_sg_3
  wire :rp_iu_fce_3
  wire :rp_rv_ccflush_dc
  wire :rp_rv_gptr_sl_thold_3
  wire :rp_rv_time_sl_thold_3
  wire :rp_rv_repr_sl_thold_3
  wire :rp_rv_abst_sl_thold_3
  wire :rp_rv_abst_slp_sl_thold_3
  wire :rp_rv_func_sl_thold_3
  wire :rp_rv_func_slp_sl_thold_3
  wire :rp_rv_cfg_sl_thold_3
  wire :rp_rv_cfg_slp_sl_thold_3
  wire :rp_rv_func_nsl_thold_3
  wire :rp_rv_func_slp_nsl_thold_3
  wire :rp_rv_ary_nsl_thold_3
  wire :rp_rv_ary_slp_nsl_thold_3
  wire :rp_rv_sg_3
  wire :rp_rv_fce_3
  wire :rp_xu_ccflush_dc
  wire :rp_xu_gptr_sl_thold_3
  wire :rp_xu_time_sl_thold_3
  wire :rp_xu_repr_sl_thold_3
  wire :rp_xu_abst_sl_thold_3
  wire :rp_xu_abst_slp_sl_thold_3
  wire :rp_xu_regf_slp_sl_thold_3
  wire :rp_xu_func_sl_thold_3
  wire :rp_xu_func_slp_sl_thold_3
  wire :rp_xu_cfg_sl_thold_3
  wire :rp_xu_cfg_slp_sl_thold_3
  wire :rp_xu_func_nsl_thold_3
  wire :rp_xu_func_slp_nsl_thold_3
  wire :rp_xu_ary_nsl_thold_3
  wire :rp_xu_ary_slp_nsl_thold_3
  wire :rp_xu_sg_3
  wire :rp_xu_fce_3
  wire :TEMP_rp_xu_func_sl_thold_3, width: 5
  wire :TEMP_rp_xu_func_slp_sl_thold_3, width: 5
  wire :TEMP_rp_xu_sg_3, width: 5
  wire :TEMP_rp_xu_fce_3, width: 2
  wire :rp_lq_ccflush_dc
  wire :rp_lq_gptr_sl_thold_3
  wire :rp_lq_time_sl_thold_3
  wire :rp_lq_repr_sl_thold_3
  wire :rp_lq_abst_sl_thold_3
  wire :rp_lq_abst_slp_sl_thold_3
  wire :rp_lq_regf_slp_sl_thold_3
  wire :rp_lq_func_sl_thold_3
  wire :rp_lq_func_slp_sl_thold_3
  wire :rp_lq_cfg_sl_thold_3
  wire :rp_lq_cfg_slp_sl_thold_3
  wire :rp_lq_func_nsl_thold_3
  wire :rp_lq_func_slp_nsl_thold_3
  wire :rp_lq_ary_nsl_thold_3
  wire :rp_lq_ary_slp_nsl_thold_3
  wire :rp_lq_sg_3
  wire :rp_lq_fce_3
  wire :rp_mm_ccflush_dc
  wire :rp_mm_gptr_sl_thold_3
  wire :rp_mm_time_sl_thold_3
  wire :rp_mm_repr_sl_thold_3
  wire :rp_mm_abst_sl_thold_3
  wire :rp_mm_abst_slp_sl_thold_3
  wire :rp_mm_func_sl_thold_3
  wire :rp_mm_func_slp_sl_thold_3
  wire :rp_mm_cfg_sl_thold_3
  wire :rp_mm_cfg_slp_sl_thold_3
  wire :rp_mm_func_nsl_thold_3
  wire :rp_mm_func_slp_nsl_thold_3
  wire :rp_mm_ary_nsl_thold_3
  wire :rp_mm_ary_slp_nsl_thold_3
  wire :rp_mm_sg_3
  wire :rp_mm_fce_3
  wire :TEMP_rp_mm_func_sl_thold_3, width: 2
  wire :TEMP_rp_mm_func_slp_sl_thold_3, width: 2
  wire :TEMP_rp_mm_sg_3, width: 2
  wire :spr_pvr_version_dc, width: 8
  wire :spr_pvr_revision_dc, width: 4
  wire :spr_pvr_revision_minor_dc, width: 4
  wire :spr_xucr4_mmu_mchk
  wire :spr_xucr4_mddmh
  wire :fu_debug_bus_in, width: 32
  wire :fu_debug_bus_out, width: 32
  wire :fu_coretrace_ctrls_in, width: 4
  wire :fu_coretrace_ctrls_out, width: 4
  wire :mm_debug_bus_in, width: 32
  wire :mm_debug_bus_out, width: 32
  wire :mm_coretrace_ctrls_in, width: 4
  wire :mm_coretrace_ctrls_out, width: 4
  wire :xu_debug_bus_in, width: 32
  wire :xu_debug_bus_out, width: 32
  wire :xu_coretrace_ctrls_in, width: 4
  wire :xu_coretrace_ctrls_out, width: 4
  wire :lq_debug_bus_in, width: 32
  wire :lq_debug_bus_out, width: 32
  wire :lq_coretrace_ctrls_in, width: 4
  wire :lq_coretrace_ctrls_out, width: 4
  wire :rv_debug_bus_in, width: 32
  wire :rv_debug_bus_out, width: 32
  wire :rv_coretrace_ctrls_in, width: 4
  wire :rv_coretrace_ctrls_out, width: 4
  wire :iu_debug_bus_in, width: 32
  wire :iu_debug_bus_out, width: 32
  wire :iu_coretrace_ctrls_in, width: 4
  wire :iu_coretrace_ctrls_out, width: 4
  wire :pc_debug_bus_in, width: 32
  wire :pc_debug_bus_out, width: 32
  wire :pc_coretrace_ctrls_in, width: 4
  wire :pc_coretrace_ctrls_out, width: 4
  wire :fu_event_bus_in, width: 4
  wire :fu_event_bus_out, width: 4
  wire :mm_event_bus_in, width: 4
  wire :mm_event_bus_out, width: 4
  wire :xu_event_bus_in, width: 4
  wire :xu_event_bus_out, width: 4
  wire :lq_event_bus_in, width: 4
  wire :lq_event_bus_out, width: 4
  wire :rv_event_bus_in, width: 4
  wire :rv_event_bus_out, width: 4
  wire :iu_event_bus_in, width: 4
  wire :iu_event_bus0_out, width: 4
  wire :iu_event_bus1_out, width: 4
  wire :iu_pc_fx0_credit_ok
  wire :iu_pc_fx1_credit_ok
  wire :iu_pc_axu0_credit_ok
  wire :iu_pc_axu1_credit_ok
  wire :iu_pc_lq_credit_ok
  wire :iu_pc_sq_credit_ok
  wire :xu_mm_val
  wire :xu_mm_itag, width: 7
  wire :bx_xu_quiesce
  wire :func_sl_thold_0_b
  wire :func_slp_sl_thold_0_b
  wire :xu0_lq_ex6_act
  wire :axu0_rv_itag_abort
  wire :axu1_rv_itag_abort
  wire :tidn, width: 64
  wire :tiup, width: 64
  wire :iu_br_t0_flush_ifar, width: 42
  wire :iuq0_pc_iu_bolt_sl_thold_3
  wire :iuq0_clkoff_b
  wire :iuq0_act_dis
  wire :iuq0_d_mode
  wire :iuq0_delay_lclkr
  wire :iuq0_mpw1_b
  wire :iuq0_mpw2_b
  wire :iuq0_pc_iu_abist_dcomp_g6t_2r, width: 4
  wire :iuq0_pc_iu_abist_di_0, width: 4
  wire :iuq0_pc_iu_abist_di_g6t_2r, width: 4
  wire :iuq0_pc_iu_abist_ena_dc
  wire :iuq0_pc_iu_abist_g6t_bw, width: 2
  wire :iuq0_pc_iu_abist_g6t_r_wb
  wire :iuq0_pc_iu_abist_g8t1p_renb_0
  wire :iuq0_pc_iu_abist_g8t_bw_0
  wire :iuq0_pc_iu_abist_g8t_bw_1
  wire :iuq0_pc_iu_abist_g8t_dcomp, width: 4
  wire :iuq0_pc_iu_abist_g8t_wenb
  wire :iuq0_pc_iu_abist_raddr_0, width: 9
  wire :iuq0_pc_iu_abist_raw_dc_b
  wire :iuq0_pc_iu_abist_waddr_0, width: 7
  wire :iuq0_pc_iu_abist_wl512_comp_ena
  wire :iuq0_pc_iu_abist_wl128_comp_ena
  wire :iuq0_an_ac_atpg_en_dc
  wire :iuq0_an_ac_grffence_en_dc
  wire :iuq0_pc_iu_bo_enable_3
  wire :iuq0_pc_iu_bo_reset
  wire :iuq0_pc_iu_bo_unload
  wire :iuq0_pc_iu_bo_repair
  wire :iuq0_pc_iu_bo_shdata
  wire :iuq0_pc_iu_bo_select, width: 5
  wire :iuq0_an_ac_back_inv_addr, width: 36
  wire :iuq0_an_ac_back_inv_target
  wire :xu0_clkoff_dc_b
  wire :xu0_d_mode_dc
  wire :xu0_delay_lclkr_dc
  wire :xu0_mpw1_dc_b
  wire :xu0_mpw2_dc_b
  wire :xu0_func_sl_force
  wire :xu0_scan_in
  wire :xu0_rv_xu0_s3_fxu0_sel, width: 10
  wire :xu0_rv_xu0_s3_fxu1_sel, width: 5
  wire :xu0_rv_xu1_ex0_ucode
  wire :xu0_rv_xu1_s3_fxu0_sel, width: 10
  wire :xu0_rv_xu1_s3_fxu1_sel, width: 5
  wire :xu0_pc_xu_inj_wdt_reset
  wire :xu0_bo_enable_2
  wire :xu0_pc_xu_bo_reset
  wire :xu0_pc_xu_bo_unload
  wire :xu0_pc_xu_bo_repair
  wire :xu0_pc_xu_bo_shdata
  wire :xu0_pc_xu_bo_select
  wire :xu0_pc_xu_abist_ena_dc
  wire :xu0_pc_xu_abist_g8t_wenb
  wire :xu0_pc_xu_abist_waddr_0, width: 6
  wire :xu0_pc_xu_abist_di_0, width: 4
  wire :xu0_pc_xu_abist_g8t1p_renb_0
  wire :xu0_pc_xu_abist_raddr_0, width: 6
  wire :xu0_pc_xu_abist_wl32_comp_ena
  wire :xu0_pc_xu_abist_raw_dc_b
  wire :xu0_pc_xu_abist_g8t_dcomp, width: 4
  wire :xu0_pc_xu_abist_g8t_bw_1
  wire :xu0_pc_xu_abist_g8t_bw_0
  wire :lq0_xu_lq_spr_ccr2_ap
  wire :lq0_xu_lq_spr_xucr0_clkg_ctl
  wire :lq0_xu_lq_spr_xucr0_trace_um
  wire :lq0_rv_lq_ex0_ucode, width: 2
  wire :lq0_rv_lq_gpr_ex1_r0d, width: 64
  wire :lq0_rv_lq_gpr_ex1_r1d, width: 64
  wire :lq0_an_ac_coreid, width: 2
  wire :lq0_an_ac_back_inv_target_bit1
  wire :lq0_an_ac_back_inv_target_bit3
  wire :lq0_an_ac_back_inv_target_bit4
  wire :lq0_pc_lq_bolt_sl_thold_3
  wire :lq0_pc_lq_abist_wl64_comp_ena
  wire :lq0_pc_lq_abist_g8t_wenb
  wire :lq0_pc_lq_abist_g8t1p_renb_0
  wire :lq0_pc_lq_abist_g8t_dcomp, width: 4
  wire :lq0_pc_lq_abist_g8t_bw_1
  wire :lq0_pc_lq_abist_g8t_bw_0
  wire :lq0_pc_lq_abist_di_0, width: 4
  wire :lq0_pc_lq_abist_waddr_0, width: 8
  wire :lq0_pc_lq_abist_ena_dc
  wire :lq0_pc_lq_abist_raw_dc_b
  wire :lq0_pc_lq_abist_g6t_bw, width: 2
  wire :lq0_pc_lq_abist_di_g6t_2r, width: 4
  wire :lq0_pc_lq_abist_wl256_comp_ena
  wire :lq0_pc_lq_abist_dcomp_g6t_2r, width: 4
  wire :lq0_pc_lq_abist_raddr_0, width: 8
  wire :lq0_pc_lq_abist_g6t_r_wb
  wire :lq0_pc_lq_bo_enable_3
  wire :lq0_pc_lq_bo_unload
  wire :lq0_pc_lq_bo_repair
  wire :lq0_pc_lq_bo_reset
  wire :lq0_pc_lq_bo_shdata
  wire :lq0_pc_lq_bo_select, width: 14
  wire :lq0_an_ac_atpg_en_dc
  wire :lq0_an_ac_grffence_en_dc
  wire :lq0_gptr_scan_in
  wire :lq0_abst_scan_in, width: 6
  wire :lq0_time_scan_in
  wire :lq0_repr_scan_in
  wire :lq0_regf_scan_in, width: 7
  wire :lq0_ccfg_scan_in
  wire :mmu0_tc_ac_lbist_en_dc
  wire :mmu0_pc_mm_abist_dcomp_g6t_2r, width: 4
  wire :mmu0_pc_mm_abist_di_0, width: 4
  wire :mmu0_pc_mm_abist_di_g6t_2r, width: 4
  wire :mmu0_pc_mm_abist_ena_dc
  wire :mmu0_pc_mm_abist_g6t_r_wb
  wire :mmu0_pc_mm_abist_g8t1p_renb_0
  wire :mmu0_pc_mm_abist_g8t_bw_0
  wire :mmu0_pc_mm_abist_g8t_bw_1
  wire :mmu0_pc_mm_abist_g8t_dcomp, width: 4
  wire :mmu0_pc_mm_abist_g8t_wenb
  wire :mmu0_pc_mm_abist_raddr_0, width: 10
  wire :mmu0_pc_mm_abist_raw_dc_b
  wire :mmu0_pc_mm_abist_waddr_0, width: 10
  wire :mmu0_pc_mm_abist_wl128_comp_ena
  wire :mmu0_pc_mm_bolt_sl_thold_3
  wire :mmu0_pc_mm_bo_enable_3
  wire :mmu0_pc_mm_bo_reset
  wire :mmu0_pc_mm_bo_unload
  wire :mmu0_pc_mm_bo_repair
  wire :mmu0_pc_mm_bo_shdata
  wire :mmu0_pc_mm_bo_select, width: 5
  wire :mmu0_iu_mm_ierat_flush
  wire :mmu0_xu_mm_ierat_miss
  wire :mmu0_xu_mm_ierat_flush
  wire :mmu0_gptr_scan_in
  wire :mmu0_time_scan_in
  wire :mmu0_repr_scan_in
  wire :mmu0_abst_scan_in, width: 2
  wire :mmu0_func_scan_in, width: 10
  wire :mmu0_bcfg_scan_in
  wire :mmu0_ccfg_scan_in
  wire :mmu0_dcfg_scan_in
  wire :mmu0_an_ac_back_inv_target
  wire :fupc_fu_gptr_scan_in
  wire :fupc_fu_time_scan_in
  wire :fupc_fu_repr_scan_in
  wire :fupc_fu_bcfg_scan_in
  wire :fupc_fu_ccfg_scan_in
  wire :fupc_fu_dcfg_scan_in
  wire :fupc_fu_func_scan_in, width: 4
  wire :fupc_fu_abst_scan_in
  wire :fupc_pc_gptr_scan_in
  wire :fupc_pc_ccfg_scan_in
  wire :fupc_pc_bcfg_scan_in
  wire :fupc_pc_dcfg_scan_in
  wire :fupc_pc_func_scan_in, width: 2
  wire :fupc_lq_gpr_rel_wd, width: 64
  wire :fupc_pc_fu_abist_di_0, width: 4
  wire :fupc_pc_fu_abist_di_1, width: 4
  wire :fupc_pc_fu_abist_ena_dc
  wire :fupc_pc_fu_abist_grf_renb_0
  wire :fupc_pc_fu_abist_grf_renb_1
  wire :fupc_pc_fu_abist_grf_wenb_0
  wire :fupc_pc_fu_abist_grf_wenb_1
  wire :fupc_pc_fu_abist_raddr_0, width: 10
  wire :fupc_pc_fu_abist_raddr_1, width: 10
  wire :fupc_pc_fu_abist_raw_dc_b
  wire :fupc_pc_fu_abist_waddr_0, width: 10
  wire :fupc_pc_fu_abist_waddr_1, width: 10
  wire :fupc_pc_fu_abist_wl144_comp_ena
  wire :fupc_pc_iu_instr_trace_tid
  wire :fupc_pc_lq_instr_trace_tid
  wire :fupc_pc_xu_instr_trace_tid
  wire :perv_rp_pc_bcfg_scan_in
  wire :perv_rp_pc_dcfg_scan_in
  wire :perv_rp_pc_bcfg_scan_out
  wire :perv_rp_pc_ccfg_scan_out
  wire :perv_rp_pc_dcfg_scan_out
  wire :perv_rp_pc_func_scan_in, width: 2
  wire :perv_rp_pc_func_scan_out, width: 2
  wire :perv_rp_fu_abst_scan_in
  wire :perv_rp_fu_abst_scan_out
  wire :perv_rp_fu_ccfg_scan_out
  wire :perv_rp_fu_bcfg_scan_out
  wire :perv_rp_fu_dcfg_scan_out
  wire :perv_rp_fu_func_scan_in, width: 4
  wire :perv_rp_fu_func_scan_out, width: 4
  wire :perv_rp_func_scan_in
  wire :perv_rp_gptr_scan_in

  instance :iuq0, Iuq
  port [:iuq0, :completion0] => :completion0
  port [:iuq0, :completion1] => :completion1
  port :clk => [:iuq0, :clk]
  port :rst => [:iuq0, :rst]
  port :rp_iu_sg_3 => [:iuq0, :pc_iu_sg_3]
  port :rp_iu_fce_3 => [:iuq0, :pc_iu_fce_3]
  port :rp_iu_func_slp_sl_thold_3 => [:iuq0, :pc_iu_func_slp_sl_thold_3]
  port :rp_iu_func_nsl_thold_3 => [:iuq0, :pc_iu_func_nsl_thold_3]
  port :rp_iu_cfg_slp_sl_thold_3 => [:iuq0, :pc_iu_cfg_slp_sl_thold_3]
  port :rp_iu_regf_slp_sl_thold_3 => [:iuq0, :pc_iu_regf_slp_sl_thold_3]
  port :rp_iu_func_sl_thold_3 => [:iuq0, :pc_iu_func_sl_thold_3]
  port :rp_iu_time_sl_thold_3 => [:iuq0, :pc_iu_time_sl_thold_3]
  port :rp_iu_abst_sl_thold_3 => [:iuq0, :pc_iu_abst_sl_thold_3]
  port :rp_iu_abst_slp_sl_thold_3 => [:iuq0, :pc_iu_abst_slp_sl_thold_3]
  port :rp_iu_repr_sl_thold_3 => [:iuq0, :pc_iu_repr_sl_thold_3]
  port :rp_iu_ary_nsl_thold_3 => [:iuq0, :pc_iu_ary_nsl_thold_3]
  port :rp_iu_ary_slp_nsl_thold_3 => [:iuq0, :pc_iu_ary_slp_nsl_thold_3]
  port :rp_iu_func_slp_nsl_thold_3 => [:iuq0, :pc_iu_func_slp_nsl_thold_3]
  port :iuq0_pc_iu_bolt_sl_thold_3 => [:iuq0, :pc_iu_bolt_sl_thold_3]
  port :iuq0_clkoff_b => [:iuq0, :clkoff_b]
  port :iuq0_act_dis => [:iuq0, :act_dis]
  port :rp_iu_ccflush_dc => [:iuq0, :tc_ac_ccflush_dc]
  port :an_ac_scan_dis_dc_b => [:iuq0, :tc_ac_scan_dis_dc_b]
  port :an_ac_scan_diag_dc => [:iuq0, :tc_ac_scan_diag_dc]
  port :iuq0_d_mode => [:iuq0, :d_mode]
  port :iuq0_delay_lclkr => [:iuq0, :delay_lclkr]
  port :iuq0_mpw1_b => [:iuq0, :mpw1_b]
  port :iuq0_mpw2_b => [:iuq0, :mpw2_b]
  port :scan_in_ic => [:iuq0, :scan_in]
  port [:iuq0, :scan_out] => :scan_out_ic
  port :iuq0_pc_iu_abist_dcomp_g6t_2r => [:iuq0, :pc_iu_abist_dcomp_g6t_2r]
  port :iuq0_pc_iu_abist_di_0 => [:iuq0, :pc_iu_abist_di_0]
  port :iuq0_pc_iu_abist_di_g6t_2r => [:iuq0, :pc_iu_abist_di_g6t_2r]
  port :iuq0_pc_iu_abist_ena_dc => [:iuq0, :pc_iu_abist_ena_dc]
  port :iuq0_pc_iu_abist_g6t_bw => [:iuq0, :pc_iu_abist_g6t_bw]
  port :iuq0_pc_iu_abist_g6t_r_wb => [:iuq0, :pc_iu_abist_g6t_r_wb]
  port :iuq0_pc_iu_abist_g8t1p_renb_0 => [:iuq0, :pc_iu_abist_g8t1p_renb_0]
  port :iuq0_pc_iu_abist_g8t_bw_0 => [:iuq0, :pc_iu_abist_g8t_bw_0]
  port :iuq0_pc_iu_abist_g8t_bw_1 => [:iuq0, :pc_iu_abist_g8t_bw_1]
  port :iuq0_pc_iu_abist_g8t_dcomp => [:iuq0, :pc_iu_abist_g8t_dcomp]
  port :iuq0_pc_iu_abist_g8t_wenb => [:iuq0, :pc_iu_abist_g8t_wenb]
  port :iuq0_pc_iu_abist_raddr_0 => [:iuq0, :pc_iu_abist_raddr_0]
  port :iuq0_pc_iu_abist_raw_dc_b => [:iuq0, :pc_iu_abist_raw_dc_b]
  port :iuq0_pc_iu_abist_waddr_0 => [:iuq0, :pc_iu_abist_waddr_0]
  port :iuq0_pc_iu_abist_wl512_comp_ena => [:iuq0, :pc_iu_abist_wl512_comp_ena]
  port :iuq0_pc_iu_abist_wl128_comp_ena => [:iuq0, :pc_iu_abist_wl128_comp_ena]
  port :an_ac_lbist_ary_wrt_thru_dc => [:iuq0, :an_ac_lbist_ary_wrt_thru_dc]
  port :an_ac_lbist_en_dc => [:iuq0, :an_ac_lbist_en_dc]
  port :iuq0_an_ac_atpg_en_dc => [:iuq0, :an_ac_atpg_en_dc]
  port :iuq0_an_ac_grffence_en_dc => [:iuq0, :an_ac_grffence_en_dc]
  port :iuq0_pc_iu_bo_enable_3 => [:iuq0, :pc_iu_bo_enable_3]
  port :iuq0_pc_iu_bo_reset => [:iuq0, :pc_iu_bo_reset]
  port :iuq0_pc_iu_bo_unload => [:iuq0, :pc_iu_bo_unload]
  port :iuq0_pc_iu_bo_repair => [:iuq0, :pc_iu_bo_repair]
  port :iuq0_pc_iu_bo_shdata => [:iuq0, :pc_iu_bo_shdata]
  port :iuq0_pc_iu_bo_select => [:iuq0, :pc_iu_bo_select]
  port [:iuq0, :iu_pc_err_ucode_illegal] => :iu_pc_err_ucode_illegal
  port [:iuq0, :iu_pc_err_icache_parity] => :iu_pc_err_icache_parity
  port [:iuq0, :iu_pc_err_icachedir_parity] => :iu_pc_err_icachedir_parity
  port [:iuq0, :iu_pc_err_icachedir_multihit] => :iu_pc_err_icachedir_multihit
  port [:iuq0, :iu_pc_err_ierat_multihit] => :iu_pc_err_ierat_multihit
  port [:iuq0, :iu_pc_err_ierat_parity] => :iu_pc_err_ierat_parity
  port :pc_iu_inj_icache_parity => [:iuq0, :pc_iu_inj_icache_parity]
  port :pc_iu_inj_icachedir_parity => [:iuq0, :pc_iu_inj_icachedir_parity]
  port :pc_iu_inj_icachedir_multihit => [:iuq0, :pc_iu_inj_icachedir_multihit]
  port :pc_iu_init_reset => [:iuq0, :pc_iu_init_reset]
  port :iu_slowspr_val_in => [:iuq0, :iu_slowspr_val_in]
  port :iu_slowspr_rw_in => [:iuq0, :iu_slowspr_rw_in]
  port :iu_slowspr_etid_in => [:iuq0, :iu_slowspr_etid_in]
  port :iu_slowspr_addr_in => [:iuq0, :iu_slowspr_addr_in]
  port :iu_slowspr_data_in => [:iuq0, :iu_slowspr_data_in]
  port :iu_slowspr_done_in => [:iuq0, :iu_slowspr_done_in]
  port [:iuq0, :iu_slowspr_val_out] => :iu_slowspr_val_out
  port [:iuq0, :iu_slowspr_rw_out] => :iu_slowspr_rw_out
  port [:iuq0, :iu_slowspr_etid_out] => :iu_slowspr_etid_out
  port [:iuq0, :iu_slowspr_addr_out] => :iu_slowspr_addr_out
  port [:iuq0, :iu_slowspr_data_out] => :iu_slowspr_data_out
  port [:iuq0, :iu_slowspr_done_out] => :iu_slowspr_done_out
  port :spr_msr_ucle => [:iuq0, :xu_iu_msr_ucle]
  port :spr_msr_de => [:iuq0, :xu_iu_msr_de]
  port :spr_msr_pr => [:iuq0, :xu_iu_msr_pr]
  port :spr_msr_is => [:iuq0, :xu_iu_msr_is]
  port :spr_msr_cm => [:iuq0, :xu_iu_msr_cm]
  port :spr_msr_gs => [:iuq0, :xu_iu_msr_gs]
  port :spr_msr_me => [:iuq0, :xu_iu_msr_me]
  port :pc_iu_spr_dbcr0_edm => [:iuq0, :xu_iu_dbcr0_edm]
  port :spr_dbcr0_idm => [:iuq0, :xu_iu_dbcr0_idm]
  port :spr_dbcr0_icmp => [:iuq0, :xu_iu_dbcr0_icmp]
  port :spr_dbcr0_brt => [:iuq0, :xu_iu_dbcr0_brt]
  port :spr_dbcr0_irpt => [:iuq0, :xu_iu_dbcr0_irpt]
  port :spr_dbcr0_trap => [:iuq0, :xu_iu_dbcr0_trap]
  port :xu_iu_iac1_en => [:iuq0, :xu_iu_iac1_en]
  port :xu_iu_iac2_en => [:iuq0, :xu_iu_iac2_en]
  port :xu_iu_iac3_en => [:iuq0, :xu_iu_iac3_en]
  port :xu_iu_iac4_en => [:iuq0, :xu_iu_iac4_en]
  port :spr_dbcr0_dac1 => [:iuq0, :xu_iu_t0_dbcr0_dac1]
  port :spr_dbcr0_dac2 => [:iuq0, :xu_iu_t0_dbcr0_dac2]
  port :spr_dbcr0_dac3 => [:iuq0, :xu_iu_t0_dbcr0_dac3]
  port :spr_dbcr0_dac4 => [:iuq0, :xu_iu_t0_dbcr0_dac4]
  port :spr_dbcr0_ret => [:iuq0, :xu_iu_dbcr0_ret]
  port :spr_dbcr1_iac12m => [:iuq0, :xu_iu_dbcr1_iac12m]
  port :spr_dbcr1_iac34m => [:iuq0, :xu_iu_dbcr1_iac34m]
  port :lq_iu_spr_dbcr3_ivc => [:iuq0, :lq_iu_spr_dbcr3_ivc]
  port :xu_iu_epcr_extgs => [:iuq0, :xu_iu_epcr_extgs]
  port :xu_iu_epcr_dtlbgs => [:iuq0, :xu_iu_epcr_dtlbgs]
  port :xu_iu_epcr_itlbgs => [:iuq0, :xu_iu_epcr_itlbgs]
  port :xu_iu_epcr_dsigs => [:iuq0, :xu_iu_epcr_dsigs]
  port :xu_iu_epcr_isigs => [:iuq0, :xu_iu_epcr_isigs]
  port :xu_iu_epcr_duvd => [:iuq0, :xu_iu_epcr_duvd]
  port :spr_epcr_dgtmi => [:iuq0, :xu_iu_epcr_dgtmi]
  port :xu_iu_epcr_icm => [:iuq0, :xu_iu_epcr_icm]
  port :xu_iu_epcr_gicm => [:iuq0, :xu_iu_epcr_gicm]
  port :spr_msrp_uclep => [:iuq0, :xu_iu_msrp_uclep]
  port :spr_ccr2_notlb => [:iuq0, :xu_iu_hid_mmu_mode]
  port :spr_ccr2_en_dcr => [:iuq0, :xu_iu_spr_ccr2_en_dcr]
  port :spr_ccr2_ifrat => [:iuq0, :xu_iu_spr_ccr2_ifrat]
  port :spr_ccr2_ifratsc => [:iuq0, :xu_iu_spr_ccr2_ifratsc]
  port :spr_ccr2_ucode_dis => [:iuq0, :xu_iu_spr_ccr2_ucode_dis]
  port :spr_xucr4_mmu_mchk => [:iuq0, :xu_iu_xucr4_mmu_mchk]
  port [:iuq0, :iu_mm_ierat_req] => :iu_mm_ierat_req
  port [:iuq0, :iu_mm_ierat_req_nonspec] => :iu_mm_ierat_req_nonspec
  port [:iuq0, :iu_mm_ierat_epn] => :iu_mm_ierat_epn
  port [:iuq0, :iu_mm_ierat_thdid] => :iu_mm_ierat_thdid
  port [:iuq0, :iu_mm_ierat_state] => :iu_mm_ierat_state
  port [:iuq0, :iu_mm_ierat_tid] => :iu_mm_ierat_tid
  port [:iuq0, :iu_mm_ierat_flush] => :iu_mm_ierat_flush
  port [:iuq0, :iu_mm_perf_itlb] => :iu_mm_perf_itlb
  port :mm_iu_ierat_rel_val => [:iuq0, :mm_iu_ierat_rel_val]
  port :mm_iu_ierat_rel_data => [:iuq0, :mm_iu_ierat_rel_data]
  port :mm_xu_pt_fault => [:iuq0, :mm_iu_ierat_pt_fault]
  port :mm_xu_lrat_miss => [:iuq0, :mm_iu_ierat_lrat_miss]
  port :mm_xu_tlb_inelig => [:iuq0, :mm_iu_ierat_tlb_inelig]
  port :mm_tlb_multihit_err => [:iuq0, :mm_iu_tlb_multihit_err]
  port :mm_tlb_par_err => [:iuq0, :mm_iu_tlb_par_err]
  port :mm_lru_par_err => [:iuq0, :mm_iu_lru_par_err]
  port :mm_xu_tlb_miss => [:iuq0, :mm_iu_tlb_miss]
  port :mm_iu_t0_ierat_pid => [:iuq0, :mm_iu_t0_ierat_pid]
  port :mm_iu_t0_ierat_mmucr0 => [:iuq0, :mm_iu_t0_ierat_mmucr0]
  port [:iuq0, :iu_mm_ierat_mmucr0] => :iu_mm_ierat_mmucr0
  port [:iuq0, :iu_mm_ierat_mmucr0_we] => :iu_mm_ierat_mmucr0_we
  port :mm_iu_ierat_mmucr1 => [:iuq0, :mm_iu_ierat_mmucr1]
  port [:iuq0, :iu_mm_ierat_mmucr1] => :iu_mm_ierat_mmucr1
  port [:iuq0, :iu_mm_ierat_mmucr1_we] => :iu_mm_ierat_mmucr1_we
  port :mm_iu_ierat_snoop_coming => [:iuq0, :mm_iu_ierat_snoop_coming]
  port :mm_iu_ierat_snoop_val => [:iuq0, :mm_iu_ierat_snoop_val]
  port :mm_iu_ierat_snoop_attr => [:iuq0, :mm_iu_ierat_snoop_attr]
  port :mm_iu_ierat_snoop_vpn => [:iuq0, :mm_iu_ierat_snoop_vpn]
  port [:iuq0, :iu_mm_ierat_snoop_ack] => :iu_mm_ierat_snoop_ack
  port [:iuq0, :iu_mm_hold_ack] => :iu_mm_hold_ack
  port :mm_iu_hold_req => [:iuq0, :mm_iu_hold_req]
  port :mm_iu_flush_req => [:iuq0, :mm_iu_flush_req]
  port :mm_iu_hold_done => [:iuq0, :mm_iu_hold_done]
  port [:iuq0, :iu_mm_bus_snoop_hold_ack] => :iu_mm_bus_snoop_hold_ack
  port :mm_iu_bus_snoop_hold_req => [:iuq0, :mm_iu_bus_snoop_hold_req]
  port :mm_iu_bus_snoop_hold_done => [:iuq0, :mm_iu_bus_snoop_hold_done]
  port :mm_iu_tlbi_complete => [:iuq0, :mm_iu_tlbi_complete]
  port :mm_iu_tlbwe_binv => [:iuq0, :mm_iu_tlbwe_binv]
  port [:iuq0, :cp_mm_except_taken_t0] => :cp_mm_except_taken_t0
  port :an_ac_back_inv => [:iuq0, :an_ac_back_inv]
  port :iuq0_an_ac_back_inv_addr => [:iuq0, :an_ac_back_inv_addr]
  port :iuq0_an_ac_back_inv_target => [:iuq0, :an_ac_back_inv_target]
  port [:iuq0, :iu_lq_request] => :iu_lq_request
  port [:iuq0, :iu_lq_ctag] => :iu_lq_cTag
  port [:iuq0, :iu_lq_ra] => :iu_lq_ra
  port [:iuq0, :iu_lq_wimge] => :iu_lq_wimge
  port [:iuq0, :iu_lq_userdef] => :iu_lq_userdef
  port :an_ac_reld_data_vld => [:iuq0, :an_ac_reld_data_vld]
  port :an_ac_reld_core_tag => [:iuq0, :an_ac_reld_core_tag]
  port :an_ac_reld_qw => [:iuq0, :an_ac_reld_qw]
  port :an_ac_reld_data => [:iuq0, :an_ac_reld_data]
  port :an_ac_reld_ecc_err => [:iuq0, :an_ac_reld_ecc_err]
  port :an_ac_reld_ecc_err_ue => [:iuq0, :an_ac_reld_ecc_err_ue]
  port [:iuq0, :iu_mm_lmq_empty] => :iu_mm_lmq_empty
  port [:iuq0, :iu_xu_icache_quiesce] => :iu_xu_icache_quiesce
  port [:iuq0, :iu_pc_icache_quiesce] => :iu_pc_icache_quiesce
  port [:iuq0, :iu_pc_err_btb_parity] => :iu_pc_err_btb_parity
  port [:iuq0, :iu_rv_iu6_t0_i0_vld] => :iu_rv_iu6_t0_i0_vld
  port [:iuq0, :iu_rv_iu6_t0_i0_act] => :iu_rv_iu6_t0_i0_act
  port [:iuq0, :iu_rv_iu6_t0_i0_itag] => :iu_rv_iu6_t0_i0_itag
  port [:iuq0, :iu_rv_iu6_t0_i0_ucode] => :iu_rv_iu6_t0_i0_ucode
  port [:iuq0, :iu_rv_iu6_t0_i0_ucode_cnt] => :iu_rv_iu6_t0_i0_ucode_cnt
  port [:iuq0, :iu_rv_iu6_t0_i0_2ucode] => :iu_rv_iu6_t0_i0_2ucode
  port [:iuq0, :iu_rv_iu6_t0_i0_rte_lq] => :iu_rv_iu6_t0_i0_rte_lq
  port [:iuq0, :iu_rv_iu6_t0_i0_rte_sq] => :iu_rv_iu6_t0_i0_rte_sq
  port [:iuq0, :iu_rv_iu6_t0_i0_rte_fx0] => :iu_rv_iu6_t0_i0_rte_fx0
  port [:iuq0, :iu_rv_iu6_t0_i0_rte_fx1] => :iu_rv_iu6_t0_i0_rte_fx1
  port [:iuq0, :iu_rv_iu6_t0_i0_rte_axu0] => :iu_rv_iu6_t0_i0_rte_axu0
  port [:iuq0, :iu_rv_iu6_t0_i0_rte_axu1] => :iu_rv_iu6_t0_i0_rte_axu1
  port [:iuq0, :iu_rv_iu6_t0_i0_ord] => :iu_rv_iu6_t0_i0_ord
  port [:iuq0, :iu_rv_iu6_t0_i0_cord] => :iu_rv_iu6_t0_i0_cord
  port [:iuq0, :iu_rv_iu6_t0_i0_bta_val] => :iu_rv_iu6_t0_i0_bta_val
  port [:iuq0, :iu_rv_iu6_t0_i0_fusion] => :iu_rv_iu6_t0_i0_fusion
  port [:iuq0, :iu_rv_iu6_t0_i0_spec] => :iu_rv_iu6_t0_i0_spec
  port [:iuq0, :iu_rv_iu6_t0_i0_isload] => :iu_rv_iu6_t0_i0_isLoad
  port [:iuq0, :iu_rv_iu6_t0_i0_isstore] => :iu_rv_iu6_t0_i0_isStore
  port [:iuq0, :iu_rv_iu6_t0_i0_instr] => :iu_rv_iu6_t0_i0_instr
  port [:iuq0, :iu_rv_iu6_t0_i0_ifar] => :iu_rv_iu6_t0_i0_ifar
  port [:iuq0, :iu_rv_iu6_t0_i0_bta] => :iu_rv_iu6_t0_i0_bta
  port [:iuq0, :iu_rv_iu6_t0_i0_br_pred] => :iu_rv_iu6_t0_i0_br_pred
  port [:iuq0, :iu_rv_iu6_t0_i0_bh_update] => :iu_rv_iu6_t0_i0_bh_update
  port [:iuq0, :iu_rv_iu6_t0_i0_gshare] => :iu_rv_iu6_t0_i0_gshare
  port [:iuq0, :iu_rv_iu6_t0_i0_ls_ptr] => :iu_rv_iu6_t0_i0_ls_ptr
  port [:iuq0, :iu_rv_iu6_t0_i0_ilat] => :iu_rv_iu6_t0_i0_ilat
  port [:iuq0, :iu_rv_iu6_t0_i0_t1_v] => :iu_rv_iu6_t0_i0_t1_v
  port [:iuq0, :iu_rv_iu6_t0_i0_t1_t] => :iu_rv_iu6_t0_i0_t1_t
  port [:iuq0, :iu_rv_iu6_t0_i0_t1_p] => :iu_rv_iu6_t0_i0_t1_p
  port [:iuq0, :iu_rv_iu6_t0_i0_t2_v] => :iu_rv_iu6_t0_i0_t2_v
  port [:iuq0, :iu_rv_iu6_t0_i0_t2_p] => :iu_rv_iu6_t0_i0_t2_p
  port [:iuq0, :iu_rv_iu6_t0_i0_t2_t] => :iu_rv_iu6_t0_i0_t2_t
  port [:iuq0, :iu_rv_iu6_t0_i0_t3_v] => :iu_rv_iu6_t0_i0_t3_v
  port [:iuq0, :iu_rv_iu6_t0_i0_t3_p] => :iu_rv_iu6_t0_i0_t3_p
  port [:iuq0, :iu_rv_iu6_t0_i0_t3_t] => :iu_rv_iu6_t0_i0_t3_t
  port [:iuq0, :iu_rv_iu6_t0_i0_s1_v] => :iu_rv_iu6_t0_i0_s1_v
  port [:iuq0, :iu_rv_iu6_t0_i0_s1_p] => :iu_rv_iu6_t0_i0_s1_p
  port [:iuq0, :iu_rv_iu6_t0_i0_s1_itag] => :iu_rv_iu6_t0_i0_s1_itag
  port [:iuq0, :iu_rv_iu6_t0_i0_s1_t] => :iu_rv_iu6_t0_i0_s1_t
  port [:iuq0, :iu_rv_iu6_t0_i0_s2_v] => :iu_rv_iu6_t0_i0_s2_v
  port [:iuq0, :iu_rv_iu6_t0_i0_s2_p] => :iu_rv_iu6_t0_i0_s2_p
  port [:iuq0, :iu_rv_iu6_t0_i0_s2_itag] => :iu_rv_iu6_t0_i0_s2_itag
  port [:iuq0, :iu_rv_iu6_t0_i0_s2_t] => :iu_rv_iu6_t0_i0_s2_t
  port [:iuq0, :iu_rv_iu6_t0_i0_s3_v] => :iu_rv_iu6_t0_i0_s3_v
  port [:iuq0, :iu_rv_iu6_t0_i0_s3_p] => :iu_rv_iu6_t0_i0_s3_p
  port [:iuq0, :iu_rv_iu6_t0_i0_s3_itag] => :iu_rv_iu6_t0_i0_s3_itag
  port [:iuq0, :iu_rv_iu6_t0_i0_s3_t] => :iu_rv_iu6_t0_i0_s3_t
  port [:iuq0, :iu_rv_iu6_t0_i1_vld] => :iu_rv_iu6_t0_i1_vld
  port [:iuq0, :iu_rv_iu6_t0_i1_act] => :iu_rv_iu6_t0_i1_act
  port [:iuq0, :iu_rv_iu6_t0_i1_itag] => :iu_rv_iu6_t0_i1_itag
  port [:iuq0, :iu_rv_iu6_t0_i1_ucode] => :iu_rv_iu6_t0_i1_ucode
  port [:iuq0, :iu_rv_iu6_t0_i1_ucode_cnt] => :iu_rv_iu6_t0_i1_ucode_cnt
  port [:iuq0, :iu_rv_iu6_t0_i1_rte_lq] => :iu_rv_iu6_t0_i1_rte_lq
  port [:iuq0, :iu_rv_iu6_t0_i1_rte_sq] => :iu_rv_iu6_t0_i1_rte_sq
  port [:iuq0, :iu_rv_iu6_t0_i1_rte_fx0] => :iu_rv_iu6_t0_i1_rte_fx0
  port [:iuq0, :iu_rv_iu6_t0_i1_rte_fx1] => :iu_rv_iu6_t0_i1_rte_fx1
  port [:iuq0, :iu_rv_iu6_t0_i1_rte_axu0] => :iu_rv_iu6_t0_i1_rte_axu0
  port [:iuq0, :iu_rv_iu6_t0_i1_rte_axu1] => :iu_rv_iu6_t0_i1_rte_axu1
  port [:iuq0, :iu_rv_iu6_t0_i1_ord] => :iu_rv_iu6_t0_i1_ord
  port [:iuq0, :iu_rv_iu6_t0_i1_cord] => :iu_rv_iu6_t0_i1_cord
  port [:iuq0, :iu_rv_iu6_t0_i1_bta_val] => :iu_rv_iu6_t0_i1_bta_val
  port [:iuq0, :iu_rv_iu6_t0_i1_fusion] => :iu_rv_iu6_t0_i1_fusion
  port [:iuq0, :iu_rv_iu6_t0_i1_spec] => :iu_rv_iu6_t0_i1_spec
  port [:iuq0, :iu_rv_iu6_t0_i1_isload] => :iu_rv_iu6_t0_i1_isLoad
  port [:iuq0, :iu_rv_iu6_t0_i1_isstore] => :iu_rv_iu6_t0_i1_isStore
  port [:iuq0, :iu_rv_iu6_t0_i1_instr] => :iu_rv_iu6_t0_i1_instr
  port [:iuq0, :iu_rv_iu6_t0_i1_ifar] => :iu_rv_iu6_t0_i1_ifar
  port [:iuq0, :iu_rv_iu6_t0_i1_bta] => :iu_rv_iu6_t0_i1_bta
  port [:iuq0, :iu_rv_iu6_t0_i1_br_pred] => :iu_rv_iu6_t0_i1_br_pred
  port [:iuq0, :iu_rv_iu6_t0_i1_bh_update] => :iu_rv_iu6_t0_i1_bh_update
  port [:iuq0, :iu_rv_iu6_t0_i1_gshare] => :iu_rv_iu6_t0_i1_gshare
  port [:iuq0, :iu_rv_iu6_t0_i1_ls_ptr] => :iu_rv_iu6_t0_i1_ls_ptr
  port [:iuq0, :iu_rv_iu6_t0_i1_ilat] => :iu_rv_iu6_t0_i1_ilat
  port [:iuq0, :iu_rv_iu6_t0_i1_t1_v] => :iu_rv_iu6_t0_i1_t1_v
  port [:iuq0, :iu_rv_iu6_t0_i1_t1_t] => :iu_rv_iu6_t0_i1_t1_t
  port [:iuq0, :iu_rv_iu6_t0_i1_t1_p] => :iu_rv_iu6_t0_i1_t1_p
  port [:iuq0, :iu_rv_iu6_t0_i1_t2_v] => :iu_rv_iu6_t0_i1_t2_v
  port [:iuq0, :iu_rv_iu6_t0_i1_t2_p] => :iu_rv_iu6_t0_i1_t2_p
  port [:iuq0, :iu_rv_iu6_t0_i1_t2_t] => :iu_rv_iu6_t0_i1_t2_t
  port [:iuq0, :iu_rv_iu6_t0_i1_t3_v] => :iu_rv_iu6_t0_i1_t3_v
  port [:iuq0, :iu_rv_iu6_t0_i1_t3_p] => :iu_rv_iu6_t0_i1_t3_p
  port [:iuq0, :iu_rv_iu6_t0_i1_t3_t] => :iu_rv_iu6_t0_i1_t3_t
  port [:iuq0, :iu_rv_iu6_t0_i1_s1_v] => :iu_rv_iu6_t0_i1_s1_v
  port [:iuq0, :iu_rv_iu6_t0_i1_s1_p] => :iu_rv_iu6_t0_i1_s1_p
  port [:iuq0, :iu_rv_iu6_t0_i1_s1_itag] => :iu_rv_iu6_t0_i1_s1_itag
  port [:iuq0, :iu_rv_iu6_t0_i1_s1_t] => :iu_rv_iu6_t0_i1_s1_t
  port [:iuq0, :iu_rv_iu6_t0_i1_s1_dep_hit] => :iu_rv_iu6_t0_i1_s1_dep_hit
  port [:iuq0, :iu_rv_iu6_t0_i1_s2_v] => :iu_rv_iu6_t0_i1_s2_v
  port [:iuq0, :iu_rv_iu6_t0_i1_s2_p] => :iu_rv_iu6_t0_i1_s2_p
  port [:iuq0, :iu_rv_iu6_t0_i1_s2_itag] => :iu_rv_iu6_t0_i1_s2_itag
  port [:iuq0, :iu_rv_iu6_t0_i1_s2_t] => :iu_rv_iu6_t0_i1_s2_t
  port [:iuq0, :iu_rv_iu6_t0_i1_s2_dep_hit] => :iu_rv_iu6_t0_i1_s2_dep_hit
  port [:iuq0, :iu_rv_iu6_t0_i1_s3_v] => :iu_rv_iu6_t0_i1_s3_v
  port [:iuq0, :iu_rv_iu6_t0_i1_s3_p] => :iu_rv_iu6_t0_i1_s3_p
  port [:iuq0, :iu_rv_iu6_t0_i1_s3_itag] => :iu_rv_iu6_t0_i1_s3_itag
  port [:iuq0, :iu_rv_iu6_t0_i1_s3_t] => :iu_rv_iu6_t0_i1_s3_t
  port [:iuq0, :iu_rv_iu6_t0_i1_s3_dep_hit] => :iu_rv_iu6_t0_i1_s3_dep_hit
  port [:iuq0, :iu_rf_t0_xer_p] => :iu_rf_t0_xer_p
  port :rv_iu_fx0_credit_free => [:iuq0, :rv_iu_fx0_credit_free]
  port :rv_iu_fx1_credit_free => [:iuq0, :rv_iu_fx1_credit_free]
  port :rv_iu_axu0_credit_free => [:iuq0, :axu0_iu_credit_free]
  port :rv_iu_axu1_credit_free => [:iuq0, :axu1_iu_credit_free]
  port :lq0_iu_execute_vld => [:iuq0, :lq0_iu_execute_vld]
  port :lq0_iu_itag => [:iuq0, :lq0_iu_itag]
  port :lq0_iu_n_flush => [:iuq0, :lq0_iu_n_flush]
  port :lq0_iu_np1_flush => [:iuq0, :lq0_iu_np1_flush]
  port :lq0_iu_dacr_type => [:iuq0, :lq0_iu_dacr_type]
  port :lq0_iu_dacrw => [:iuq0, :lq0_iu_dacrw]
  port :lq0_iu_instr => [:iuq0, :lq0_iu_instr]
  port :lq0_iu_eff_addr => [:iuq0, :lq0_iu_eff_addr]
  port :lq0_iu_exception_val => [:iuq0, :lq0_iu_exception_val]
  port :lq0_iu_exception => [:iuq0, :lq0_iu_exception]
  port :lq0_iu_flush2ucode => [:iuq0, :lq0_iu_flush2ucode]
  port :lq0_iu_flush2ucode_type => [:iuq0, :lq0_iu_flush2ucode_type]
  port :lq0_iu_recirc_val => [:iuq0, :lq0_iu_recirc_val]
  port :lq0_iu_dear_val => [:iuq0, :lq0_iu_dear_val]
  port :lq1_iu_execute_vld => [:iuq0, :lq1_iu_execute_vld]
  port :lq1_iu_itag => [:iuq0, :lq1_iu_itag]
  port :lq1_iu_n_flush => [:iuq0, :lq1_iu_n_flush]
  port :lq1_iu_np1_flush => [:iuq0, :lq1_iu_np1_flush]
  port :lq1_iu_exception_val => [:iuq0, :lq1_iu_exception_val]
  port :lq1_iu_exception => [:iuq0, :lq1_iu_exception]
  port :lq1_iu_dacr_type => [:iuq0, :lq1_iu_dacr_type]
  port :lq1_iu_dacrw => [:iuq0, :lq1_iu_dacrw]
  port :lq1_iu_perf_events => [:iuq0, :lq1_iu_perf_events]
  port :lq_iu_credit_free => [:iuq0, :lq_iu_credit_free]
  port :sq_iu_credit_free => [:iuq0, :sq_iu_credit_free]
  port :xu_iu_ucode_xer_val => [:iuq0, :xu_iu_ucode_xer_val]
  port :xu_iu_ucode_xer => [:iuq0, :xu_iu_ucode_xer]
  port [:iuq0, :iu_lq_i0_completed] => :iu_lq_i0_completed
  port [:iuq0, :iu_lq_i1_completed] => :iu_lq_i1_completed
  port [:iuq0, :iu_lq_t0_i0_completed_itag] => :iu_lq_t0_i0_completed_itag
  port [:iuq0, :iu_lq_t0_i1_completed_itag] => :iu_lq_t0_i1_completed_itag
  port [:iuq0, :iu_lq_recirc_val] => :iu_lq_recirc_val
  port :lq_iu_icbi_val => [:iuq0, :lq_iu_icbi_val]
  port :lq_iu_icbi_addr => [:iuq0, :lq_iu_icbi_addr]
  port [:iuq0, :iu_lq_icbi_complete] => :iu_lq_icbi_complete
  port :lq_iu_ici_val => [:iuq0, :lq_iu_ici_val]
  port [:iuq0, :iu_lq_spr_iucr0_icbi_ack] => :iu_lq_spr_iucr0_icbi_ack
  port :br_iu_execute_vld => [:iuq0, :br_iu_execute_vld]
  port :br_iu_itag => [:iuq0, :br_iu_itag]
  port :br_iu_bta => [:iuq0, :br_iu_bta]
  port :br_iu_taken => [:iuq0, :br_iu_taken]
  port :br_iu_redirect => [:iuq0, :br_iu_redirect]
  port :br_iu_perf_events => [:iuq0, :br_iu_perf_events]
  port :br_iu_gshare => [:iuq0, :br_iu_gshare]
  port :br_iu_ls_ptr => [:iuq0, :br_iu_ls_ptr]
  port :br_iu_ls_data => [:iuq0, :br_iu_ls_data]
  port :br_iu_ls_update => [:iuq0, :br_iu_ls_update]
  port :xu_iu_execute_vld => [:iuq0, :xu_iu_execute_vld]
  port :xu_iu_itag => [:iuq0, :xu_iu_itag]
  port :xu_iu_n_flush => [:iuq0, :xu_iu_n_flush]
  port :xu_iu_np1_flush => [:iuq0, :xu_iu_np1_flush]
  port :xu_iu_flush2ucode => [:iuq0, :xu_iu_flush2ucode]
  port :xu_iu_exception_val => [:iuq0, :xu_iu_exception_val]
  port :xu_iu_exception => [:iuq0, :xu_iu_exception]
  port :xu_iu_mtiar => [:iuq0, :xu_iu_mtiar]
  port :xu_iu_bta => [:iuq0, :xu_iu_bta]
  port :xu0_iu_perf_events => [:iuq0, :xu_iu_perf_events]
  port :xu1_iu_execute_vld => [:iuq0, :xu1_iu_execute_vld]
  port :xu1_iu_itag => [:iuq0, :xu1_iu_itag]
  port :xu_iu_val => [:iuq0, :xu_iu_val]
  port :xu_iu_pri_val => [:iuq0, :xu_iu_pri_val]
  port :xu_iu_pri => [:iuq0, :xu_iu_pri]
  port :xu_iu_is_eratre => [:iuq0, :xu_iu_is_eratre]
  port :xu_iu_is_eratwe => [:iuq0, :xu_iu_is_eratwe]
  port :xu_iu_is_eratsx => [:iuq0, :xu_iu_is_eratsx]
  port :xu_iu_is_eratilx => [:iuq0, :xu_iu_is_eratilx]
  port :xu_iu_ws => [:iuq0, :xu_iu_ws]
  port :xu_iu_ra_entry => [:iuq0, :xu_iu_ra_entry]
  port :xu_iu_rb => [:iuq0, :xu_iu_rb]
  port :xu_iu_rs_data => [:iuq0, :xu_iu_rs_data]
  port [:iuq0, :iu_xu_ord_read_done] => :iu_xu_ord_read_done
  port [:iuq0, :iu_xu_ord_write_done] => :iu_xu_ord_write_done
  port [:iuq0, :iu_xu_ord_par_err] => :iu_xu_ord_par_err
  port [:iuq0, :iu_xu_ord_n_flush_req] => :iu_xu_ord_n_flush_req
  port [:iuq0, :iu_xu_ex5_data] => :iu_xu_ex5_data
  port :axu0_iu_execute_vld => [:iuq0, :axu0_iu_execute_vld]
  port :axu0_iu_itag => [:iuq0, :axu0_iu_itag]
  port :axu0_iu_n_flush => [:iuq0, :axu0_iu_n_flush]
  port :axu0_iu_np1_flush => [:iuq0, :axu0_iu_np1_flush]
  port :axu0_iu_n_np1_flush => [:iuq0, :axu0_iu_n_np1_flush]
  port :axu0_iu_exception => [:iuq0, :axu0_iu_exception]
  port :axu0_iu_flush2ucode => [:iuq0, :axu0_iu_flush2ucode]
  port :axu0_iu_flush2ucode_type => [:iuq0, :axu0_iu_flush2ucode_type]
  port :axu0_iu_exception_val => [:iuq0, :axu0_iu_exception_val]
  port :axu0_iu_async_fex => [:iuq0, :axu0_iu_async_fex]
  port :axu0_iu_perf_events => [:iuq0, :axu0_iu_perf_events]
  port :axu1_iu_execute_vld => [:iuq0, :axu1_iu_execute_vld]
  port :axu1_iu_itag => [:iuq0, :axu1_iu_itag]
  port :axu1_iu_n_flush => [:iuq0, :axu1_iu_n_flush]
  port :axu1_iu_np1_flush => [:iuq0, :axu1_iu_np1_flush]
  port :axu1_iu_exception => [:iuq0, :axu1_iu_exception]
  port :axu1_iu_flush2ucode => [:iuq0, :axu1_iu_flush2ucode]
  port :axu1_iu_flush2ucode_type => [:iuq0, :axu1_iu_flush2ucode_type]
  port :axu1_iu_exception_val => [:iuq0, :axu1_iu_exception_val]
  port :axu1_iu_perf_events => [:iuq0, :axu1_iu_perf_events]
  port [:iuq0, :iu_xu_stop] => :iu_xu_stop
  port :xu_iu_run_thread => [:iuq0, :xu_iu_run_thread]
  port [:iuq0, :iu_xu_credits_returned] => :iu_xu_credits_returned
  port :xu_iu_single_instr_mode => [:iuq0, :xu_iu_single_instr_mode]
  port :xu_iu_raise_iss_pri => [:iuq0, :xu_iu_raise_iss_pri]
  port [:iuq0, :iu_xu_quiesce] => :iu_xu_quiesce
  port [:iuq0, :iu_pc_quiesce] => :iu_pc_quiesce
  port [:iuq0, :iu_xu_rfi] => :iu_xu_rfi
  port [:iuq0, :iu_xu_rfgi] => :iu_xu_rfgi
  port [:iuq0, :iu_xu_rfci] => :iu_xu_rfci
  port [:iuq0, :iu_xu_rfmci] => :iu_xu_rfmci
  port [:iuq0, :iu_xu_int] => :iu_xu_int
  port [:iuq0, :iu_xu_gint] => :iu_xu_gint
  port [:iuq0, :iu_xu_cint] => :iu_xu_cint
  port [:iuq0, :iu_xu_mcint] => :iu_xu_mcint
  port [:iuq0, :iu_xu_dear_update] => :iu_xu_dear_update
  port [:iuq0, :iu_xu_t0_nia] => :iu_xu_t0_nia
  port [:iuq0, :iu_xu_t0_esr] => :iu_xu_t0_esr
  port [:iuq0, :iu_xu_t0_mcsr] => :iu_xu_t0_mcsr
  port [:iuq0, :iu_xu_t0_dbsr] => :iu_xu_t0_dbsr
  port [:iuq0, :iu_xu_t0_dear] => :iu_xu_t0_dear
  port [:iuq0, :iu_xu_dbsr_update] => :iu_xu_dbsr_update
  port [:iuq0, :iu_xu_dbsr_ude] => :iu_xu_dbsr_ude
  port [:iuq0, :iu_xu_dbsr_ide] => :iu_xu_dbsr_ide
  port [:iuq0, :iu_xu_esr_update] => :iu_xu_esr_update
  port [:iuq0, :iu_xu_act] => :iu_xu_act
  port [:iuq0, :iu_xu_dbell_taken] => :iu_xu_dbell_taken
  port [:iuq0, :iu_xu_cdbell_taken] => :iu_xu_cdbell_taken
  port [:iuq0, :iu_xu_gdbell_taken] => :iu_xu_gdbell_taken
  port [:iuq0, :iu_xu_gcdbell_taken] => :iu_xu_gcdbell_taken
  port [:iuq0, :iu_xu_gmcdbell_taken] => :iu_xu_gmcdbell_taken
  port [:iuq0, :iu_xu_instr_cpl] => :iu_xu_instr_cpl
  port :xu_iu_np1_async_flush => [:iuq0, :xu_iu_np1_async_flush]
  port [:iuq0, :iu_xu_async_complete] => :iu_xu_async_complete
  port :an_ac_uncond_dbg_event => [:iuq0, :an_ac_uncond_dbg_event]
  port :xu_iu_external_mchk => [:iuq0, :xu_iu_external_mchk]
  port :xu_iu_ext_interrupt => [:iuq0, :xu_iu_ext_interrupt]
  port :xu_iu_dec_interrupt => [:iuq0, :xu_iu_dec_interrupt]
  port :xu_iu_udec_interrupt => [:iuq0, :xu_iu_udec_interrupt]
  port :xu_iu_perf_interrupt => [:iuq0, :xu_iu_perf_interrupt]
  port :xu_iu_fit_interrupt => [:iuq0, :xu_iu_fit_interrupt]
  port :xu_iu_crit_interrupt => [:iuq0, :xu_iu_crit_interrupt]
  port :xu_iu_wdog_interrupt => [:iuq0, :xu_iu_wdog_interrupt]
  port :xu_iu_gwdog_interrupt => [:iuq0, :xu_iu_gwdog_interrupt]
  port :xu_iu_gfit_interrupt => [:iuq0, :xu_iu_gfit_interrupt]
  port :xu_iu_gdec_interrupt => [:iuq0, :xu_iu_gdec_interrupt]
  port :xu_iu_dbell_interrupt => [:iuq0, :xu_iu_dbell_interrupt]
  port :xu_iu_cdbell_interrupt => [:iuq0, :xu_iu_cdbell_interrupt]
  port :xu_iu_gdbell_interrupt => [:iuq0, :xu_iu_gdbell_interrupt]
  port :xu_iu_gcdbell_interrupt => [:iuq0, :xu_iu_gcdbell_interrupt]
  port :xu_iu_gmcdbell_interrupt => [:iuq0, :xu_iu_gmcdbell_interrupt]
  port :xu_iu_dbsr_ide => [:iuq0, :xu_iu_dbsr_ide]
  port :xu_iu_t0_rest_ifar => [:iuq0, :xu_iu_t0_rest_ifar]
  port :pc_iu_pm_fetch_halt => [:iuq0, :pc_iu_pm_fetch_halt]
  port :pc_iu_ram_instr => [:iuq0, :pc_iu_ram_instr]
  port :pc_iu_ram_instr_ext => [:iuq0, :pc_iu_ram_instr_ext]
  port :pc_iu_ram_issue => [:iuq0, :pc_iu_ram_issue]
  port [:iuq0, :iu_pc_ram_done] => :iu_pc_ram_done
  port [:iuq0, :iu_pc_ram_interrupt] => :iu_pc_ram_interrupt
  port [:iuq0, :iu_pc_ram_unsupported] => :iu_pc_ram_unsupported
  port :pc_iu_ram_active => [:iuq0, :pc_iu_ram_active]
  port :pc_iu_ram_flush_thread => [:iuq0, :pc_iu_ram_flush_thread]
  port :xu_iu_msrovride_enab => [:iuq0, :xu_iu_msrovride_enab]
  port :pc_iu_stop => [:iuq0, :pc_iu_stop]
  port :pc_iu_step => [:iuq0, :pc_iu_step]
  port :pc_iu_t0_dbg_action => [:iuq0, :pc_iu_t0_dbg_action]
  port [:iuq0, :iu_pc_step_done] => :iu_pc_step_done
  port [:iuq0, :iu_pc_stop_dbg_event] => :iu_pc_stop_dbg_event
  port [:iuq0, :iu_pc_err_debug_event] => :iu_pc_err_debug_event
  port [:iuq0, :iu_pc_attention_instr] => :iu_pc_err_attention_instr
  port [:iuq0, :iu_pc_err_mchk_disabled] => :iu_pc_err_mchk_disabled
  port [:iuq0, :ac_an_debug_trigger] => :ac_an_debug_trigger
  port [:iuq0, :cp_axu_i0_t1_v] => :cp_axu_i0_t1_v
  port [:iuq0, :cp_axu_i1_t1_v] => :cp_axu_i1_t1_v
  port [:iuq0, :cp_axu_t0_i0_t1_t] => :cp_axu_t0_i0_t1_t
  port [:iuq0, :cp_axu_t0_i0_t1_p] => :cp_axu_t0_i0_t1_p
  port [:iuq0, :cp_axu_t0_i1_t1_t] => :cp_axu_t0_i1_t1_t
  port [:iuq0, :cp_axu_t0_i1_t1_p] => :cp_axu_t0_i1_t1_p
  port [:iuq0, :cp_is_isync] => :cp_is_isync
  port [:iuq0, :cp_is_csync] => :cp_is_csync
  port [:iuq0, :cp_flush] => :cp_flush
  port [:iuq0, :cp_t0_next_itag] => :cp_t0_next_itag
  port [:iuq0, :cp_t0_flush_itag] => :cp_t0_flush_itag
  port [:iuq0, :cp_t0_flush_ifar] => :cp_t0_flush_ifar
  port :pc_iu_event_bus_enable => [:iuq0, :pc_iu_event_bus_enable]
  port :pc_iu_event_count_mode => [:iuq0, :pc_iu_event_count_mode]
  port :iu_event_bus_in => [:iuq0, :iu_event_bus_in]
  port [:iuq0, :iu_event_bus_out] => :iu_event_bus0_out
  port [:iuq0, :iu_pc_fx0_credit_ok] => :iu_pc_fx0_credit_ok
  port [:iuq0, :iu_pc_fx1_credit_ok] => :iu_pc_fx1_credit_ok
  port [:iuq0, :iu_pc_axu0_credit_ok] => :iu_pc_axu0_credit_ok
  port [:iuq0, :iu_pc_axu1_credit_ok] => :iu_pc_axu1_credit_ok
  port [:iuq0, :iu_pc_lq_credit_ok] => :iu_pc_lq_credit_ok
  port [:iuq0, :iu_pc_sq_credit_ok] => :iu_pc_sq_credit_ok
  port :pc_iu_trace_bus_enable => [:iuq0, :pc_iu_trace_bus_enable]
  port :pc_iu_debug_mux1_ctrls => [:iuq0, :pc_iu_debug_mux1_ctrls]
  port :pc_iu_debug_mux2_ctrls => [:iuq0, :pc_iu_debug_mux2_ctrls]
  port :iu_debug_bus_in => [:iuq0, :debug_bus_in]
  port [:iuq0, :debug_bus_out] => :iu_debug_bus_out
  port :iu_coretrace_ctrls_in => [:iuq0, :coretrace_ctrls_in]
  port [:iuq0, :coretrace_ctrls_out] => :iu_coretrace_ctrls_out

  instance :xu0, Xu
  port :clk => [:xu0, :clk]
  port :rst => [:xu0, :rst]
  port :rp_xu_ccflush_dc => [:xu0, :pc_xu_ccflush_dc]
  port :xu0_clkoff_dc_b => [:xu0, :clkoff_dc_b]
  port :xu0_d_mode_dc => [:xu0, :d_mode_dc]
  port :xu0_delay_lclkr_dc => [:xu0, :delay_lclkr_dc]
  port :xu0_mpw1_dc_b => [:xu0, :mpw1_dc_b]
  port :xu0_mpw2_dc_b => [:xu0, :mpw2_dc_b]
  port :xu0_func_sl_force => [:xu0, :func_sl_force]
  port :func_sl_thold_0_b => [:xu0, :func_sl_thold_0_b]
  port :func_slp_sl_thold_0_b => [:xu0, :func_slp_sl_thold_0_b]
  port :rp_xu_sg_3 => [:xu0, :sg_0]
  port :rp_xu_fce_3 => [:xu0, :fce_0]
  port :xu0_scan_in => [:xu0, :scan_in]
  port [:xu0, :xu_pc_ram_done] => :xu_pc_ram_data_val
  port [:xu0, :xu_pc_ram_data] => :xu_pc_ram_data
  port :cp_flush => [:xu0, :cp_flush]
  port :iu_br_t0_flush_ifar => [:xu0, :iu_br_t0_flush_ifar]
  port :cp_t0_next_itag => [:xu0, :cp_next_itag_t0]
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
  port :rv_fx0_vld => [:xu0, :rv_xu0_vld]
  port :rv_fx0_s1_v => [:xu0, :rv_xu0_s1_v]
  port :rv_fx0_s1_p => [:xu0, :rv_xu0_s1_p]
  port :rv_fx0_s2_v => [:xu0, :rv_xu0_s2_v]
  port :rv_fx0_s2_p => [:xu0, :rv_xu0_s2_p]
  port :rv_fx0_s3_v => [:xu0, :rv_xu0_s3_v]
  port :rv_fx0_s3_p => [:xu0, :rv_xu0_s3_p]
  port :rv_fx0_ex0_ord => [:xu0, :rv_xu0_ex0_ord]
  port :rv_fx0_ex0_fusion => [:xu0, :rv_xu0_ex0_fusion]
  port :rv_fx0_ex0_instr => [:xu0, :rv_xu0_ex0_instr]
  port :rv_fx0_ex0_ifar => [:xu0, :rv_xu0_ex0_ifar]
  port :rv_fx0_ex0_itag => [:xu0, :rv_xu0_ex0_itag]
  port :rv_fx0_ex0_ucode => [:xu0, :rv_xu0_ex0_ucode]
  port :rv_fx0_ex0_bta_val => [:xu0, :rv_xu0_ex0_bta_val]
  port :rv_fx0_ex0_pred_bta => [:xu0, :rv_xu0_ex0_pred_bta]
  port :rv_fx0_ex0_br_pred => [:xu0, :rv_xu0_ex0_pred]
  port :rv_fx0_ex0_ls_ptr => [:xu0, :rv_xu0_ex0_ls_ptr]
  port :rv_fx0_ex0_bh_update => [:xu0, :rv_xu0_ex0_bh_update]
  port :rv_fx0_ex0_gshare => [:xu0, :rv_xu0_ex0_gshare]
  port :rv_fx0_ex0_s1_v => [:xu0, :rv_xu0_ex0_s1_v]
  port :rv_fx0_ex0_s2_v => [:xu0, :rv_xu0_ex0_s2_v]
  port :rv_fx0_ex0_s2_t => [:xu0, :rv_xu0_ex0_s2_t]
  port :rv_fx0_ex0_s3_v => [:xu0, :rv_xu0_ex0_s3_v]
  port :rv_fx0_ex0_s3_t => [:xu0, :rv_xu0_ex0_s3_t]
  port :rv_fx0_ex0_t1_v => [:xu0, :rv_xu0_ex0_t1_v]
  port :rv_fx0_ex0_t1_p => [:xu0, :rv_xu0_ex0_t1_p]
  port :rv_fx0_ex0_t1_t => [:xu0, :rv_xu0_ex0_t1_t]
  port :rv_fx0_ex0_t2_v => [:xu0, :rv_xu0_ex0_t2_v]
  port :rv_fx0_ex0_t2_p => [:xu0, :rv_xu0_ex0_t2_p]
  port :rv_fx0_ex0_t2_t => [:xu0, :rv_xu0_ex0_t2_t]
  port :rv_fx0_ex0_t3_v => [:xu0, :rv_xu0_ex0_t3_v]
  port :rv_fx0_ex0_t3_p => [:xu0, :rv_xu0_ex0_t3_p]
  port :rv_fx0_ex0_t3_t => [:xu0, :rv_xu0_ex0_t3_t]
  port :rv_fx0_ex0_spec_flush => [:xu0, :rv_xu0_ex0_spec_flush]
  port :rv_fx0_ex1_spec_flush => [:xu0, :rv_xu0_ex1_spec_flush]
  port :rv_fx0_ex2_spec_flush => [:xu0, :rv_xu0_ex2_spec_flush]
  port :rv_fx0_ex0_s1_fx0_sel => [:xu0, :rv_xu0_s1_fxu0_sel]
  port :rv_fx0_ex0_s2_fx0_sel => [:xu0, :rv_xu0_s2_fxu0_sel]
  port :xu0_rv_xu0_s3_fxu0_sel => [:xu0, :rv_xu0_s3_fxu0_sel]
  port :rv_fx0_ex0_s1_fx1_sel => [:xu0, :rv_xu0_s1_fxu1_sel]
  port :rv_fx0_ex0_s2_fx1_sel => [:xu0, :rv_xu0_s2_fxu1_sel]
  port :xu0_rv_xu0_s3_fxu1_sel => [:xu0, :rv_xu0_s3_fxu1_sel]
  port :rv_fx0_ex0_s1_lq_sel => [:xu0, :rv_xu0_s1_lq_sel]
  port :rv_fx0_ex0_s2_lq_sel => [:xu0, :rv_xu0_s2_lq_sel]
  port :rv_fx0_ex0_s3_lq_sel => [:xu0, :rv_xu0_s3_lq_sel]
  port :rv_fx0_ex0_s1_rel_sel => [:xu0, :rv_xu0_s1_rel_sel]
  port :rv_fx0_ex0_s2_rel_sel => [:xu0, :rv_xu0_s2_rel_sel]
  port [:xu0, :xu0_rv_ord_complete] => :fx0_rv_ord_complete
  port [:xu0, :xu0_rv_ord_itag] => :fx0_rv_ord_itag
  port [:xu0, :xu0_rv_hold_all] => :fx0_rv_hold_all
  port :lq_xu_ex5_act => [:xu0, :lq_xu_ex5_act]
  port :lq_xu_ex5_abort => [:xu0, :lq_xu_ex5_abort]
  port :lq_xu_ex5_rt => [:xu0, :lq_xu_ex5_rt]
  port :lq_xu_ex5_data => [:xu0, :lq_xu_ex5_data]
  port :iu_xu_ex5_data => [:xu0, :iu_xu_ex5_data]
  port :lq_xu_ex5_cr => [:xu0, :lq_xu_ex5_cr]
  port [:xu0, :xu_iu_ord_ready] => :xu_iu_ord_ready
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
  port :mm_xu_ord_n_flush_req_ored => [:xu0, :mm_xu_ord_n_flush_req]
  port :mm_xu_ord_read_done_ored => [:xu0, :mm_xu_ord_read_done]
  port :mm_xu_ord_write_done_ored => [:xu0, :mm_xu_ord_write_done]
  port :mm_xu_tlb_miss_ored => [:xu0, :mm_xu_tlb_miss]
  port :mm_xu_lrat_miss_ored => [:xu0, :mm_xu_lrat_miss]
  port :mm_xu_tlb_inelig_ored => [:xu0, :mm_xu_tlb_inelig]
  port :mm_xu_pt_fault_ored => [:xu0, :mm_xu_pt_fault]
  port :mm_xu_hv_priv_ored => [:xu0, :mm_xu_hv_priv]
  port :mm_xu_illeg_instr_ored => [:xu0, :mm_xu_illeg_instr]
  port :mm_xu_ord_tlb_multihit => [:xu0, :mm_xu_tlb_multihit]
  port :mm_xu_ord_tlb_par_err => [:xu0, :mm_xu_tlb_par_err]
  port :mm_xu_ord_lru_par_err => [:xu0, :mm_xu_lru_par_err]
  port :mm_xu_local_snoop_reject => [:xu0, :mm_xu_local_snoop_reject]
  port :mm_xu_t0_mmucr0_tlbsel => [:xu0, :mm_xu_mmucr0_tlbsel_t0]
  port :mm_iu_tlbwe_binv => [:xu0, :mm_xu_tlbwe_binv]
  port :mm_xu_cr0_eq_ored => [:xu0, :mm_xu_cr0_eq]
  port :mm_xu_cr0_eq_valid_ored => [:xu0, :mm_xu_cr0_eq_valid]
  port [:xu0, :xu0_lq_ex3_act] => :xu0_lq_ex3_act
  port [:xu0, :xu0_lq_ex3_abort] => :xu0_lq_ex3_abort
  port [:xu0, :xu0_lq_ex3_rt] => :xu0_lq_ex3_rt
  port [:xu0, :xu0_lq_ex4_rt] => :xu0_lq_ex4_rt
  port [:xu0, :xu0_lq_ex6_act] => :xu0_lq_ex6_act
  port [:xu0, :xu0_lq_ex6_rt] => :xu0_lq_ex6_rt
  port [:xu0, :xu0_iu_execute_vld] => :xu_iu_execute_vld
  port [:xu0, :xu0_iu_itag] => :xu_iu_itag
  port [:xu0, :xu0_iu_mtiar] => :xu_iu_mtiar
  port [:xu0, :xu0_iu_exception_val] => :xu_iu_exception_val
  port [:xu0, :xu0_iu_exception] => :xu_iu_exception
  port [:xu0, :xu0_iu_n_flush] => :xu_iu_n_flush
  port [:xu0, :xu0_iu_np1_flush] => :xu_iu_np1_flush
  port [:xu0, :xu0_iu_flush2ucode] => :xu_iu_flush2ucode
  port [:xu0, :xu0_iu_perf_events] => :xu0_iu_perf_events
  port [:xu0, :xu0_iu_bta] => :xu_iu_bta
  port [:xu0, :xu_iu_pri_val] => :xu_iu_pri_val
  port [:xu0, :xu_iu_pri] => :xu_iu_pri
  port [:xu0, :xu_iu_ucode_xer_val] => :xu_iu_ucode_xer_val
  port [:xu0, :xu_iu_ucode_xer] => :xu_iu_ucode_xer
  port [:xu0, :xu1_rv_ex2_s1_abort] => :fx1_rv_ex2_s1_abort
  port [:xu0, :xu1_rv_ex2_s2_abort] => :fx1_rv_ex2_s2_abort
  port [:xu0, :xu1_rv_ex2_s3_abort] => :fx1_rv_ex2_s3_abort
  port :xu_slowspr_val_in => [:xu0, :xu_slowspr_val_in]
  port :xu_slowspr_rw_in => [:xu0, :xu_slowspr_rw_in]
  port :xu_slowspr_data_in => [:xu0, :xu_slowspr_data_in]
  port :xu_slowspr_done_in => [:xu0, :xu_slowspr_done_in]
  port :rv_fx1_vld => [:xu0, :rv_xu1_vld]
  port :rv_fx1_s1_v => [:xu0, :rv_xu1_s1_v]
  port :rv_fx1_s1_p => [:xu0, :rv_xu1_s1_p]
  port :rv_fx1_s2_v => [:xu0, :rv_xu1_s2_v]
  port :rv_fx1_s2_p => [:xu0, :rv_xu1_s2_p]
  port :rv_fx1_s3_v => [:xu0, :rv_xu1_s3_v]
  port :rv_fx1_s3_p => [:xu0, :rv_xu1_s3_p]
  port :rv_fx1_ex0_instr => [:xu0, :rv_xu1_ex0_instr]
  port :rv_fx1_ex0_itag => [:xu0, :rv_xu1_ex0_itag]
  port :rv_fx1_ex0_isStore => [:xu0, :rv_xu1_ex0_isstore]
  port :xu0_rv_xu1_ex0_ucode => [:xu0, :rv_xu1_ex0_ucode]
  port :rv_fx1_ex0_t1_v => [:xu0, :rv_xu1_ex0_t1_v]
  port :rv_fx1_ex0_t1_p => [:xu0, :rv_xu1_ex0_t1_p]
  port :rv_fx1_ex0_t2_v => [:xu0, :rv_xu1_ex0_t2_v]
  port :rv_fx1_ex0_t2_p => [:xu0, :rv_xu1_ex0_t2_p]
  port :rv_fx1_ex0_t3_v => [:xu0, :rv_xu1_ex0_t3_v]
  port :rv_fx1_ex0_t3_p => [:xu0, :rv_xu1_ex0_t3_p]
  port :rv_fx1_ex0_s1_v => [:xu0, :rv_xu1_ex0_s1_v]
  port :rv_fx1_ex0_s3_t => [:xu0, :rv_xu1_ex0_s3_t]
  port :rv_fx1_ex0_spec_flush => [:xu0, :rv_xu1_ex0_spec_flush]
  port :rv_fx1_ex1_spec_flush => [:xu0, :rv_xu1_ex1_spec_flush]
  port :rv_fx1_ex2_spec_flush => [:xu0, :rv_xu1_ex2_spec_flush]
  port :rv_fx1_ex0_s1_fx0_sel => [:xu0, :rv_xu1_s1_fxu0_sel]
  port :rv_fx1_ex0_s2_fx0_sel => [:xu0, :rv_xu1_s2_fxu0_sel]
  port :xu0_rv_xu1_s3_fxu0_sel => [:xu0, :rv_xu1_s3_fxu0_sel]
  port :rv_fx1_ex0_s1_fx1_sel => [:xu0, :rv_xu1_s1_fxu1_sel]
  port :rv_fx1_ex0_s2_fx1_sel => [:xu0, :rv_xu1_s2_fxu1_sel]
  port :xu0_rv_xu1_s3_fxu1_sel => [:xu0, :rv_xu1_s3_fxu1_sel]
  port :rv_fx1_ex0_s1_lq_sel => [:xu0, :rv_xu1_s1_lq_sel]
  port :rv_fx1_ex0_s2_lq_sel => [:xu0, :rv_xu1_s2_lq_sel]
  port :rv_fx1_ex0_s3_lq_sel => [:xu0, :rv_xu1_s3_lq_sel]
  port :rv_fx1_ex0_s1_rel_sel => [:xu0, :rv_xu1_s1_rel_sel]
  port :rv_fx1_ex0_s2_rel_sel => [:xu0, :rv_xu1_s2_rel_sel]
  port [:xu0, :xu1_lq_ex2_stq_val] => :xu1_lq_ex2_stq_val
  port [:xu0, :xu1_lq_ex2_stq_itag] => :xu1_lq_ex2_stq_itag
  port [:xu0, :xu1_lq_ex2_stq_size] => :xu1_lq_ex2_stq_size
  port [:xu0, :xu1_lq_ex3_illeg_lswx] => :xu1_lq_ex3_illeg_lswx
  port [:xu0, :xu1_lq_ex3_strg_noop] => :xu1_lq_ex3_strg_noop
  port [:xu0, :xu1_lq_ex2_stq_dvc1_cmp] => :xu1_lq_ex2_stq_dvc1_cmp
  port [:xu0, :xu1_lq_ex2_stq_dvc2_cmp] => :xu1_lq_ex2_stq_dvc2_cmp
  port [:xu0, :xu1_iu_execute_vld] => :xu1_iu_execute_vld
  port [:xu0, :xu1_iu_itag] => :xu1_iu_itag
  port [:xu0, :xu0_rv_ex2_s1_abort] => :fx0_rv_ex2_s1_abort
  port [:xu0, :xu0_rv_ex2_s2_abort] => :fx0_rv_ex2_s2_abort
  port [:xu0, :xu0_rv_ex2_s3_abort] => :fx0_rv_ex2_s3_abort
  port [:xu0, :xu1_lq_ex3_act] => :xu1_lq_ex3_act
  port [:xu0, :xu1_lq_ex3_abort] => :xu1_lq_ex3_abort
  port [:xu0, :xu1_lq_ex3_rt] => :xu1_lq_ex3_rt
  port [:xu0, :xu0_gpr_ex6_we] => :xu0_gpr_ex6_we
  port [:xu0, :xu0_gpr_ex6_wa] => :xu0_gpr_ex6_wa
  port [:xu0, :xu0_gpr_ex6_wd] => :xu0_gpr_ex6_wd
  port [:xu0, :xu1_gpr_ex3_we] => :xu1_gpr_ex3_we
  port [:xu0, :xu1_gpr_ex3_wa] => :xu1_gpr_ex3_wa
  port [:xu0, :xu1_gpr_ex3_wd] => :xu1_gpr_ex3_wd
  port :lq_xu_gpr_ex5_we => [:xu0, :lq_xu_gpr_ex5_we]
  port :lq_xu_gpr_ex5_wa => [:xu0, :lq_xu_gpr_ex5_wa]
  port :lq_xu_gpr_rel_we => [:xu0, :lq_xu_gpr_rel_we]
  port :lq_xu_gpr_rel_wa => [:xu0, :lq_xu_gpr_rel_wa]
  port :lq_xu_gpr_rel_wd => [:xu0, :lq_xu_gpr_rel_wd]
  port :lq_xu_cr_ex5_we => [:xu0, :lq_xu_cr_ex5_we]
  port :lq_xu_cr_ex5_wa => [:xu0, :lq_xu_cr_ex5_wa]
  port :lq_xu_cr_l2_we => [:xu0, :lq_xu_cr_l2_we]
  port :lq_xu_cr_l2_wa => [:xu0, :lq_xu_cr_l2_wa]
  port :lq_xu_cr_l2_wd => [:xu0, :lq_xu_cr_l2_wd]
  port :axu0_cr_w4e => [:xu0, :axu_xu_cr_w0e]
  port :axu0_cr_w4a => [:xu0, :axu_xu_cr_w0a]
  port :axu0_cr_w4d => [:xu0, :axu_xu_cr_w0d]
  port :iu_rf_t0_xer_p => [:xu0, :iu_rf_xer_p_t0]
  port [:xu0, :xer_lq_cp_rd] => :xu_lq_xer_cp_rd
  port :lq_xu_axu_ex4_addr => [:xu0, :lq_xu_axu_ex4_addr]
  port :lq_xu_axu_ex5_we => [:xu0, :lq_xu_axu_ex5_we]
  port :lq_xu_axu_ex5_le => [:xu0, :lq_xu_axu_ex5_le]
  port [:xu0, :xu_axu_lq_ex4_addr] => :xu_axu_lq_ex4_addr
  port [:xu0, :xu_axu_lq_ex5_we] => :xu_axu_lq_ex5_we
  port [:xu0, :xu_axu_lq_ex5_le] => :xu_axu_lq_ex5_le
  port [:xu0, :xu_axu_lq_ex5_wa] => :xu_axu_lq_ex5_wa
  port [:xu0, :xu_axu_lq_ex5_wd] => :xu_axu_lq_ex5_wd
  port [:xu0, :xu_axu_lq_ex5_abort] => :xu_axu_lq_ex5_abort
  port :lq_xu_axu_rel_we => [:xu0, :lq_xu_axu_rel_we]
  port :lq_xu_axu_rel_le => [:xu0, :lq_xu_axu_rel_le]
  port [:xu0, :xu_axu_lq_rel_we] => :xu_axu_lq_rel_we
  port [:xu0, :xu_axu_lq_rel_le] => :xu_axu_lq_rel_le
  port [:xu0, :xu_axu_lq_rel_wa] => :xu_axu_lq_rel_wa
  port [:xu0, :xu_axu_lq_rel_wd] => :xu_axu_lq_rel_wd
  port :axu_xu_lq_ex_stq_val => [:xu0, :axu_xu_lq_ex_stq_val]
  port :axu_xu_lq_ex_stq_itag => [:xu0, :axu_xu_lq_ex_stq_itag]
  port :axu_xu_lq_exp1_stq_data => [:xu0, :axu_xu_lq_exp1_stq_data]
  port [:xu0, :xu_lq_axu_ex_stq_val] => :xu_lq_axu_ex_stq_val
  port [:xu0, :xu_lq_axu_ex_stq_itag] => :xu_lq_axu_ex_stq_itag
  port [:xu0, :xu_lq_axu_exp1_stq_data] => :xu_lq_axu_exp1_stq_data
  port :iu_xu_rfi => [:xu0, :iu_xu_rfi]
  port :iu_xu_rfgi => [:xu0, :iu_xu_rfgi]
  port :iu_xu_rfci => [:xu0, :iu_xu_rfci]
  port :iu_xu_rfmci => [:xu0, :iu_xu_rfmci]
  port :iu_xu_act => [:xu0, :iu_xu_act]
  port :iu_xu_int => [:xu0, :iu_xu_int]
  port :iu_xu_gint => [:xu0, :iu_xu_gint]
  port :iu_xu_cint => [:xu0, :iu_xu_cint]
  port :iu_xu_mcint => [:xu0, :iu_xu_mcint]
  port :iu_xu_dear_update => [:xu0, :iu_xu_dear_update]
  port :iu_xu_dbsr_update => [:xu0, :iu_xu_dbsr_update]
  port :iu_xu_esr_update => [:xu0, :iu_xu_esr_update]
  port :iu_xu_gdbell_taken => [:xu0, :iu_xu_force_gsrr]
  port :iu_xu_dbsr_ude => [:xu0, :iu_xu_dbsr_ude]
  port :iu_xu_dbsr_ide => [:xu0, :iu_xu_dbsr_ide]
  port [:xu0, :xu_iu_dbsr_ide] => :xu_iu_dbsr_ide
  port :iu_xu_t0_nia => [:xu0, :iu_xu_nia_t0]
  port :iu_xu_t0_esr => [:xu0, :iu_xu_esr_t0]
  port :iu_xu_t0_mcsr => [:xu0, :iu_xu_mcsr_t0]
  port :iu_xu_t0_dbsr => [:xu0, :iu_xu_dbsr_t0]
  port :iu_xu_t0_dear => [:xu0, :iu_xu_dear_t0]
  port [:xu0, :xu_iu_rest_ifar_t0] => :xu_iu_t0_rest_ifar
  port [:xu0, :xu_iu_external_mchk] => :xu_iu_external_mchk
  port [:xu0, :xu_iu_ext_interrupt] => :xu_iu_ext_interrupt
  port [:xu0, :xu_iu_dec_interrupt] => :xu_iu_dec_interrupt
  port [:xu0, :xu_iu_udec_interrupt] => :xu_iu_udec_interrupt
  port [:xu0, :xu_iu_perf_interrupt] => :xu_iu_perf_interrupt
  port [:xu0, :xu_iu_fit_interrupt] => :xu_iu_fit_interrupt
  port [:xu0, :xu_iu_crit_interrupt] => :xu_iu_crit_interrupt
  port [:xu0, :xu_iu_wdog_interrupt] => :xu_iu_wdog_interrupt
  port [:xu0, :xu_iu_gwdog_interrupt] => :xu_iu_gwdog_interrupt
  port [:xu0, :xu_iu_gfit_interrupt] => :xu_iu_gfit_interrupt
  port [:xu0, :xu_iu_gdec_interrupt] => :xu_iu_gdec_interrupt
  port [:xu0, :xu_iu_dbell_interrupt] => :xu_iu_dbell_interrupt
  port [:xu0, :xu_iu_cdbell_interrupt] => :xu_iu_cdbell_interrupt
  port [:xu0, :xu_iu_gdbell_interrupt] => :xu_iu_gdbell_interrupt
  port [:xu0, :xu_iu_gcdbell_interrupt] => :xu_iu_gcdbell_interrupt
  port [:xu0, :xu_iu_gmcdbell_interrupt] => :xu_iu_gmcdbell_interrupt
  port :iu_xu_dbell_taken => [:xu0, :iu_xu_dbell_taken]
  port :iu_xu_cdbell_taken => [:xu0, :iu_xu_cdbell_taken]
  port :iu_xu_gdbell_taken => [:xu0, :iu_xu_gdbell_taken]
  port :iu_xu_gcdbell_taken => [:xu0, :iu_xu_gcdbell_taken]
  port :iu_xu_gmcdbell_taken => [:xu0, :iu_xu_gmcdbell_taken]
  port :lq_xu_dbell_val => [:xu0, :lq_xu_dbell_val]
  port :lq_xu_dbell_type => [:xu0, :lq_xu_dbell_type]
  port :lq_xu_dbell_brdcast => [:xu0, :lq_xu_dbell_brdcast]
  port :lq_xu_dbell_lpid_match => [:xu0, :lq_xu_dbell_lpid_match]
  port :lq_xu_dbell_pirtag => [:xu0, :lq_xu_dbell_pirtag]
  port [:xu0, :xu_slowspr_val_out] => :xu_slowspr_val_out
  port [:xu0, :xu_slowspr_rw_out] => :xu_slowspr_rw_out
  port [:xu0, :xu_slowspr_etid_out] => :xu_slowspr_etid_out
  port [:xu0, :xu_slowspr_addr_out] => :xu_slowspr_addr_out
  port [:xu0, :xu_slowspr_data_out] => :xu_slowspr_data_out
  port :pc_xu_pm_hold_thread => [:xu0, :pc_xu_pm_hold_thread]
  port :iu_xu_stop => [:xu0, :iu_xu_stop]
  port [:xu0, :xu_pc_running] => :xu_pc_running
  port [:xu0, :xu_iu_run_thread] => :xu_iu_run_thread
  port [:xu0, :xu_iu_single_instr_mode] => :xu_iu_single_instr_mode
  port [:xu0, :xu_iu_raise_iss_pri] => :xu_iu_raise_iss_pri
  port [:xu0, :xu_iu_np1_async_flush] => :xu_iu_np1_async_flush
  port :iu_xu_async_complete => [:xu0, :iu_xu_async_complete]
  port :iu_xu_credits_returned => [:xu0, :iu_xu_credits_returned]
  port [:xu0, :xu_pc_spr_ccr0_we] => :xu_pc_spr_ccr0_we
  port [:xu0, :xu_pc_stop_dnh_instr] => :xu_pc_stop_dnh_instr
  port :iu_xu_quiesce => [:xu0, :iu_xu_quiesce]
  port :iu_xu_icache_quiesce => [:xu0, :iu_xu_icache_quiesce]
  port :lq_xu_quiesce => [:xu0, :lq_xu_quiesce]
  port :mm_xu_quiesce => [:xu0, :mm_xu_quiesce]
  port :bx_xu_quiesce => [:xu0, :bx_xu_quiesce]
  port :pc_xu_extirpts_dis_on_stop => [:xu0, :pc_xu_extirpts_dis_on_stop]
  port :pc_xu_timebase_dis_on_stop => [:xu0, :pc_xu_timebase_dis_on_stop]
  port :pc_xu_decrem_dis_on_stop => [:xu0, :pc_xu_decrem_dis_on_stop]
  port :pc_xu_ram_active => [:xu0, :pc_xu_ram_active]
  port [:xu0, :xu_iu_msrovride_enab] => :xu_iu_msrovride_enab
  port :pc_xu_msrovride_enab => [:xu0, :pc_xu_msrovride_enab]
  port :pc_xu_msrovride_pr => [:xu0, :pc_xu_msrovride_pr]
  port :pc_xu_msrovride_gs => [:xu0, :pc_xu_msrovride_gs]
  port :pc_xu_msrovride_de => [:xu0, :pc_xu_msrovride_de]
  port :pc_xu_spr_cesr1_pmae => [:xu0, :pc_xu_spr_cesr1_pmae]
  port [:xu0, :xu_pc_perfmon_alert] => :xu_pc_perfmon_alert
  port :iu_xu_instr_cpl => [:xu0, :iu_xu_instr_cpl]
  port [:xu0, :xu_pc_err_llbust_attempt] => :xu_pc_err_llbust_attempt
  port [:xu0, :xu_pc_err_llbust_failed] => :xu_pc_err_llbust_failed
  port :an_ac_reset_wd_complete => [:xu0, :pc_xu_reset_wd_complete]
  port :an_ac_reset_1_complete => [:xu0, :pc_xu_reset_1_complete]
  port :an_ac_reset_2_complete => [:xu0, :pc_xu_reset_2_complete]
  port :an_ac_reset_3_complete => [:xu0, :pc_xu_reset_3_complete]
  port [:xu0, :ac_tc_reset_1_request] => :ac_an_reset_1_request
  port [:xu0, :ac_tc_reset_2_request] => :ac_an_reset_2_request
  port [:xu0, :ac_tc_reset_3_request] => :ac_an_reset_3_request
  port [:xu0, :ac_tc_reset_wd_request] => :ac_an_reset_wd_request
  port :pc_xu_inj_llbust_attempt => [:xu0, :pc_xu_inj_llbust_attempt]
  port :pc_xu_inj_llbust_failed => [:xu0, :pc_xu_inj_llbust_failed]
  port :xu0_pc_xu_inj_wdt_reset => [:xu0, :pc_xu_inj_wdt_reset]
  port [:xu0, :xu_pc_err_wdt_reset] => :xu_pc_err_wdt_reset
  port :pc_xu_inj_sprg_ecc => [:xu0, :pc_xu_inj_sprg_ecc]
  port [:xu0, :xu_pc_err_sprg_ecc] => :xu_pc_err_sprg_ecc
  port [:xu0, :xu_pc_err_sprg_ue] => :xu_pc_err_sprg_ue
  port :pc_xu_event_count_mode => [:xu0, :pc_xu_event_count_mode]
  port :pc_xu_event_bus_enable => [:xu0, :pc_xu_event_bus_enable]
  port :xu_event_bus_in => [:xu0, :xu_event_bus_in]
  port [:xu0, :xu_event_bus_out] => :xu_event_bus_out
  port :pc_xu_debug_mux_ctrls => [:xu0, :pc_xu_debug_mux_ctrls]
  port :xu_debug_bus_in => [:xu0, :xu_debug_bus_in]
  port [:xu0, :xu_debug_bus_out] => :xu_debug_bus_out
  port :xu_coretrace_ctrls_in => [:xu0, :xu_coretrace_ctrls_in]
  port [:xu0, :xu_coretrace_ctrls_out] => :xu_coretrace_ctrls_out
  port :an_ac_coreid => [:xu0, :an_ac_coreid]
  port :an_ac_chipid_dc => [:xu0, :an_ac_chipid_dc]
  port :spr_pvr_version_dc => [:xu0, :spr_pvr_version_dc]
  port :spr_pvr_revision_dc => [:xu0, :spr_pvr_revision_dc]
  port :spr_pvr_revision_minor_dc => [:xu0, :spr_pvr_revision_minor_dc]
  port :an_ac_ext_interrupt => [:xu0, :an_ac_ext_interrupt]
  port :an_ac_crit_interrupt => [:xu0, :an_ac_crit_interrupt]
  port :an_ac_perf_interrupt => [:xu0, :an_ac_perf_interrupt]
  port :an_ac_reservation_vld => [:xu0, :an_ac_reservation_vld]
  port :an_ac_tb_update_pulse => [:xu0, :an_ac_tb_update_pulse]
  port :an_ac_tb_update_enable => [:xu0, :an_ac_tb_update_enable]
  port :an_ac_sleep_en => [:xu0, :an_ac_sleep_en]
  port :an_ac_hang_pulse => [:xu0, :an_ac_hang_pulse]
  port [:xu0, :ac_tc_machine_check] => :ac_an_machine_check
  port :an_ac_external_mchk => [:xu0, :an_ac_external_mchk]
  port :pc_xu_instr_trace_mode => [:xu0, :pc_xu_instr_trace_mode]
  port :pc_xu_instr_trace_tid => [:xu0, :pc_xu_instr_trace_tid]
  port :pc_xu_spr_dbcr0_edm => [:xu0, :spr_dbcr0_edm]
  port [:xu0, :xu_iu_iac1_en] => :xu_iu_iac1_en
  port [:xu0, :xu_iu_iac2_en] => :xu_iu_iac2_en
  port [:xu0, :xu_iu_iac3_en] => :xu_iu_iac3_en
  port [:xu0, :xu_iu_iac4_en] => :xu_iu_iac4_en
  port :lq_xu_spr_xucr0_cslc_xuop => [:xu0, :lq_xu_spr_xucr0_cslc_xuop]
  port :lq_xu_spr_xucr0_cslc_binv => [:xu0, :lq_xu_spr_xucr0_cslc_binv]
  port :lq_xu_spr_xucr0_clo => [:xu0, :lq_xu_spr_xucr0_clo]
  port :lq_xu_spr_xucr0_cul => [:xu0, :lq_xu_spr_xucr0_cul]
  port [:xu0, :spr_epcr_extgs] => :xu_iu_epcr_extgs
  port [:xu0, :spr_epcr_icm] => :xu_iu_epcr_icm
  port [:xu0, :spr_epcr_gicm] => :xu_iu_epcr_gicm
  port [:xu0, :spr_msr_de] => :spr_msr_de
  port [:xu0, :spr_msr_pr] => :spr_msr_pr
  port [:xu0, :spr_msr_is] => :spr_msr_is
  port [:xu0, :spr_msr_cm] => :spr_msr_cm
  port [:xu0, :spr_msr_gs] => :spr_msr_gs
  port [:xu0, :spr_msr_ee] => :spr_msr_ee
  port [:xu0, :spr_msr_ce] => :spr_msr_ce
  port [:xu0, :spr_msr_me] => :spr_msr_me
  port [:xu0, :spr_msr_fe0] => :spr_msr_fe0
  port [:xu0, :spr_msr_fe1] => :spr_msr_fe1
  port [:xu0, :xu_lsu_spr_xucr0_clfc] => :spr_xucr0_clfc
  port [:xu0, :xu_pc_spr_ccr0_pme] => :xu_pc_spr_ccr0_pme
  port [:xu0, :spr_ccr2_en_dcr] => :spr_ccr2_en_dcr
  port [:xu0, :spr_ccr2_en_trace] => :spr_ccr2_en_trace
  port [:xu0, :spr_ccr2_ifratsc] => :spr_ccr2_ifratsc
  port [:xu0, :spr_ccr2_ifrat] => :spr_ccr2_ifrat
  port [:xu0, :spr_ccr2_dfratsc] => :spr_ccr2_dfratsc
  port [:xu0, :spr_ccr2_dfrat] => :spr_ccr2_dfrat
  port [:xu0, :spr_ccr2_ucode_dis] => :spr_ccr2_ucode_dis
  port [:xu0, :spr_ccr2_ap] => :spr_ccr2_ap
  port [:xu0, :spr_ccr2_en_ditc] => :spr_ccr2_en_ditc
  port [:xu0, :spr_ccr2_en_icswx] => :spr_ccr2_en_icswx
  port [:xu0, :spr_ccr2_notlb] => :spr_ccr2_notlb
  port [:xu0, :spr_ccr2_en_pc] => :spr_ccr2_en_pc
  port [:xu0, :spr_xucr0_trace_um] => :spr_xucr0_trace_um
  port [:xu0, :xu_lsu_spr_xucr0_mbar_ack] => :spr_xucr0_mbar_ack
  port [:xu0, :xu_lsu_spr_xucr0_tlbsync] => :spr_xucr0_tlbsync
  port [:xu0, :spr_xucr0_cls] => :spr_xucr0_cls
  port [:xu0, :xu_lsu_spr_xucr0_aflsta] => :spr_xucr0_aflsta
  port [:xu0, :spr_xucr0_mddp] => :spr_xucr0_mddp
  port [:xu0, :xu_lsu_spr_xucr0_cred] => :spr_xucr0_cred
  port [:xu0, :xu_lsu_spr_xucr0_rel] => :spr_xucr0_rel
  port [:xu0, :spr_xucr0_mdcp] => :spr_xucr0_mdcp
  port [:xu0, :xu_lsu_spr_xucr0_flsta] => :spr_xucr0_flsta
  port [:xu0, :xu_lsu_spr_xucr0_l2siw] => :spr_xucr0_l2siw
  port [:xu0, :xu_lsu_spr_xucr0_flh2l2] => :spr_xucr0_flh2l2
  port [:xu0, :xu_lsu_spr_xucr0_dcdis] => :spr_xucr0_dc_dis
  port [:xu0, :xu_lsu_spr_xucr0_wlk] => :spr_xucr0_wlk
  port [:xu0, :spr_dbcr0_idm] => :spr_dbcr0_idm
  port [:xu0, :spr_dbcr0_icmp] => :spr_dbcr0_icmp
  port [:xu0, :spr_dbcr0_brt] => :spr_dbcr0_brt
  port [:xu0, :spr_dbcr0_irpt] => :spr_dbcr0_irpt
  port [:xu0, :spr_dbcr0_trap] => :spr_dbcr0_trap
  port [:xu0, :spr_dbcr0_dac1] => :spr_dbcr0_dac1
  port [:xu0, :spr_dbcr0_dac2] => :spr_dbcr0_dac2
  port [:xu0, :spr_dbcr0_ret] => :spr_dbcr0_ret
  port [:xu0, :spr_dbcr0_dac3] => :spr_dbcr0_dac3
  port [:xu0, :spr_dbcr0_dac4] => :spr_dbcr0_dac4
  port [:xu0, :spr_dbcr1_iac12m] => :spr_dbcr1_iac12m
  port [:xu0, :spr_dbcr1_iac34m] => :spr_dbcr1_iac34m
  port [:xu0, :spr_epcr_dtlbgs] => :xu_iu_epcr_dtlbgs
  port [:xu0, :spr_epcr_itlbgs] => :xu_iu_epcr_itlbgs
  port [:xu0, :spr_epcr_dsigs] => :xu_iu_epcr_dsigs
  port [:xu0, :spr_epcr_isigs] => :xu_iu_epcr_isigs
  port [:xu0, :spr_epcr_duvd] => :xu_iu_epcr_duvd
  port [:xu0, :spr_epcr_dgtmi] => :spr_epcr_dgtmi
  port [:xu0, :xu_mm_spr_epcr_dmiuh] => :xu_mm_spr_epcr_dmiuh
  port [:xu0, :spr_msr_ucle] => :spr_msr_ucle
  port [:xu0, :spr_msr_spv] => :spr_msr_spv
  port [:xu0, :spr_msr_fp] => :spr_msr_fp
  port [:xu0, :spr_msr_ds] => :spr_msr_ds
  port [:xu0, :spr_msrp_uclep] => :spr_msrp_uclep
  port [:xu0, :spr_xucr4_mmu_mchk] => :spr_xucr4_mmu_mchk
  port [:xu0, :spr_xucr4_mddmh] => :spr_xucr4_mddmh
  port :an_ac_scan_dis_dc_b => [:xu0, :an_ac_scan_dis_dc_b]
  port :an_ac_scan_diag_dc => [:xu0, :an_ac_scan_diag_dc]
  port :xu0_bo_enable_2 => [:xu0, :bo_enable_2]
  port :xu0_pc_xu_bo_reset => [:xu0, :pc_xu_bo_reset]
  port :xu0_pc_xu_bo_unload => [:xu0, :pc_xu_bo_unload]
  port :xu0_pc_xu_bo_repair => [:xu0, :pc_xu_bo_repair]
  port :xu0_pc_xu_bo_shdata => [:xu0, :pc_xu_bo_shdata]
  port :xu0_pc_xu_bo_select => [:xu0, :pc_xu_bo_select]
  port :an_ac_lbist_ary_wrt_thru_dc => [:xu0, :an_ac_lbist_ary_wrt_thru_dc]
  port :xu0_pc_xu_abist_ena_dc => [:xu0, :pc_xu_abist_ena_dc]
  port :xu0_pc_xu_abist_g8t_wenb => [:xu0, :pc_xu_abist_g8t_wenb]
  port :xu0_pc_xu_abist_waddr_0 => [:xu0, :pc_xu_abist_waddr_0]
  port :xu0_pc_xu_abist_di_0 => [:xu0, :pc_xu_abist_di_0]
  port :xu0_pc_xu_abist_g8t1p_renb_0 => [:xu0, :pc_xu_abist_g8t1p_renb_0]
  port :xu0_pc_xu_abist_raddr_0 => [:xu0, :pc_xu_abist_raddr_0]
  port :xu0_pc_xu_abist_wl32_comp_ena => [:xu0, :pc_xu_abist_wl32_comp_ena]
  port :xu0_pc_xu_abist_raw_dc_b => [:xu0, :pc_xu_abist_raw_dc_b]
  port :xu0_pc_xu_abist_g8t_dcomp => [:xu0, :pc_xu_abist_g8t_dcomp]
  port :xu0_pc_xu_abist_g8t_bw_1 => [:xu0, :pc_xu_abist_g8t_bw_1]
  port :xu0_pc_xu_abist_g8t_bw_0 => [:xu0, :pc_xu_abist_g8t_bw_0]
  port :pc_xu_trace_bus_enable => [:xu0, :pc_xu_trace_bus_enable]

  instance :rv0, Rv
  port :iu_rv_iu6_t0_i0_vld => [:rv0, :iu_rv_iu6_t0_i0_vld]
  port :iu_rv_iu6_t0_i0_rte_lq => [:rv0, :iu_rv_iu6_t0_i0_rte_lq]
  port :iu_rv_iu6_t0_i0_rte_sq => [:rv0, :iu_rv_iu6_t0_i0_rte_sq]
  port :iu_rv_iu6_t0_i0_rte_fx0 => [:rv0, :iu_rv_iu6_t0_i0_rte_fx0]
  port :iu_rv_iu6_t0_i0_rte_fx1 => [:rv0, :iu_rv_iu6_t0_i0_rte_fx1]
  port :iu_rv_iu6_t0_i0_rte_axu0 => [:rv0, :iu_rv_iu6_t0_i0_rte_axu0]
  port :iu_rv_iu6_t0_i0_rte_axu1 => [:rv0, :iu_rv_iu6_t0_i0_rte_axu1]
  port :iu_rv_iu6_t0_i0_act => [:rv0, :iu_rv_iu6_t0_i0_act]
  port :iu_rv_iu6_t0_i0_instr => [:rv0, :iu_rv_iu6_t0_i0_instr]
  port :iu_rv_iu6_t0_i0_ifar => [:rv0, :iu_rv_iu6_t0_i0_ifar]
  port :iu_rv_iu6_t0_i0_ucode => [:rv0, :iu_rv_iu6_t0_i0_ucode]
  port :iu_rv_iu6_t0_i0_2ucode => [:rv0, :iu_rv_iu6_t0_i0_2ucode]
  port :iu_rv_iu6_t0_i0_ucode_cnt => [:rv0, :iu_rv_iu6_t0_i0_ucode_cnt]
  port :iu_rv_iu6_t0_i0_itag => [:rv0, :iu_rv_iu6_t0_i0_itag]
  port :iu_rv_iu6_t0_i0_ord => [:rv0, :iu_rv_iu6_t0_i0_ord]
  port :iu_rv_iu6_t0_i0_cord => [:rv0, :iu_rv_iu6_t0_i0_cord]
  port :iu_rv_iu6_t0_i0_spec => [:rv0, :iu_rv_iu6_t0_i0_spec]
  port :iu_rv_iu6_t0_i0_t1_v => [:rv0, :iu_rv_iu6_t0_i0_t1_v]
  port :iu_rv_iu6_t0_i0_t1_t => [:rv0, :iu_rv_iu6_t0_i0_t1_t]
  port :iu_rv_iu6_t0_i0_t1_p => [:rv0, :iu_rv_iu6_t0_i0_t1_p]
  port :iu_rv_iu6_t0_i0_t2_v => [:rv0, :iu_rv_iu6_t0_i0_t2_v]
  port :iu_rv_iu6_t0_i0_t2_p => [:rv0, :iu_rv_iu6_t0_i0_t2_p]
  port :iu_rv_iu6_t0_i0_t2_t => [:rv0, :iu_rv_iu6_t0_i0_t2_t]
  port :iu_rv_iu6_t0_i0_t3_v => [:rv0, :iu_rv_iu6_t0_i0_t3_v]
  port :iu_rv_iu6_t0_i0_t3_p => [:rv0, :iu_rv_iu6_t0_i0_t3_p]
  port :iu_rv_iu6_t0_i0_t3_t => [:rv0, :iu_rv_iu6_t0_i0_t3_t]
  port :iu_rv_iu6_t0_i0_s1_v => [:rv0, :iu_rv_iu6_t0_i0_s1_v]
  port :iu_rv_iu6_t0_i0_s1_p => [:rv0, :iu_rv_iu6_t0_i0_s1_p]
  port :iu_rv_iu6_t0_i0_s1_t => [:rv0, :iu_rv_iu6_t0_i0_s1_t]
  port :iu_rv_iu6_t0_i0_s2_v => [:rv0, :iu_rv_iu6_t0_i0_s2_v]
  port :iu_rv_iu6_t0_i0_s2_p => [:rv0, :iu_rv_iu6_t0_i0_s2_p]
  port :iu_rv_iu6_t0_i0_s2_t => [:rv0, :iu_rv_iu6_t0_i0_s2_t]
  port :iu_rv_iu6_t0_i0_s3_v => [:rv0, :iu_rv_iu6_t0_i0_s3_v]
  port :iu_rv_iu6_t0_i0_s3_p => [:rv0, :iu_rv_iu6_t0_i0_s3_p]
  port :iu_rv_iu6_t0_i0_s3_t => [:rv0, :iu_rv_iu6_t0_i0_s3_t]
  port :iu_rv_iu6_t0_i0_ilat => [:rv0, :iu_rv_iu6_t0_i0_ilat]
  port :iu_rv_iu6_t0_i0_bta => [:rv0, :iu_rv_iu6_t0_i0_bta]
  port :iu_rv_iu6_t0_i0_bta_val => [:rv0, :iu_rv_iu6_t0_i0_bta_val]
  port :iu_rv_iu6_t0_i0_br_pred => [:rv0, :iu_rv_iu6_t0_i0_br_pred]
  port :iu_rv_iu6_t0_i0_fusion => [:rv0, :iu_rv_iu6_t0_i0_fusion]
  port :iu_rv_iu6_t0_i0_ls_ptr => [:rv0, :iu_rv_iu6_t0_i0_ls_ptr]
  port :iu_rv_iu6_t0_i0_gshare => [:rv0, :iu_rv_iu6_t0_i0_gshare]
  port :iu_rv_iu6_t0_i0_bh_update => [:rv0, :iu_rv_iu6_t0_i0_bh_update]
  port :iu_rv_iu6_t0_i0_isLoad => [:rv0, :iu_rv_iu6_t0_i0_isLoad]
  port :iu_rv_iu6_t0_i0_isStore => [:rv0, :iu_rv_iu6_t0_i0_isStore]
  port :iu_rv_iu6_t0_i0_s1_itag => [:rv0, :iu_rv_iu6_t0_i0_s1_itag]
  port :iu_rv_iu6_t0_i0_s2_itag => [:rv0, :iu_rv_iu6_t0_i0_s2_itag]
  port :iu_rv_iu6_t0_i0_s3_itag => [:rv0, :iu_rv_iu6_t0_i0_s3_itag]
  port :iu_rv_iu6_t0_i1_vld => [:rv0, :iu_rv_iu6_t0_i1_vld]
  port :iu_rv_iu6_t0_i1_rte_lq => [:rv0, :iu_rv_iu6_t0_i1_rte_lq]
  port :iu_rv_iu6_t0_i1_rte_sq => [:rv0, :iu_rv_iu6_t0_i1_rte_sq]
  port :iu_rv_iu6_t0_i1_rte_fx0 => [:rv0, :iu_rv_iu6_t0_i1_rte_fx0]
  port :iu_rv_iu6_t0_i1_rte_fx1 => [:rv0, :iu_rv_iu6_t0_i1_rte_fx1]
  port :iu_rv_iu6_t0_i1_rte_axu0 => [:rv0, :iu_rv_iu6_t0_i1_rte_axu0]
  port :iu_rv_iu6_t0_i1_rte_axu1 => [:rv0, :iu_rv_iu6_t0_i1_rte_axu1]
  port :iu_rv_iu6_t0_i1_act => [:rv0, :iu_rv_iu6_t0_i1_act]
  port :iu_rv_iu6_t0_i1_instr => [:rv0, :iu_rv_iu6_t0_i1_instr]
  port :iu_rv_iu6_t0_i1_ifar => [:rv0, :iu_rv_iu6_t0_i1_ifar]
  port :iu_rv_iu6_t0_i1_ucode => [:rv0, :iu_rv_iu6_t0_i1_ucode]
  port :iu_rv_iu6_t0_i1_ucode_cnt => [:rv0, :iu_rv_iu6_t0_i1_ucode_cnt]
  port :iu_rv_iu6_t0_i1_itag => [:rv0, :iu_rv_iu6_t0_i1_itag]
  port :iu_rv_iu6_t0_i1_ord => [:rv0, :iu_rv_iu6_t0_i1_ord]
  port :iu_rv_iu6_t0_i1_cord => [:rv0, :iu_rv_iu6_t0_i1_cord]
  port :iu_rv_iu6_t0_i1_spec => [:rv0, :iu_rv_iu6_t0_i1_spec]
  port :iu_rv_iu6_t0_i1_t1_v => [:rv0, :iu_rv_iu6_t0_i1_t1_v]
  port :iu_rv_iu6_t0_i1_t1_t => [:rv0, :iu_rv_iu6_t0_i1_t1_t]
  port :iu_rv_iu6_t0_i1_t1_p => [:rv0, :iu_rv_iu6_t0_i1_t1_p]
  port :iu_rv_iu6_t0_i1_t2_v => [:rv0, :iu_rv_iu6_t0_i1_t2_v]
  port :iu_rv_iu6_t0_i1_t2_p => [:rv0, :iu_rv_iu6_t0_i1_t2_p]
  port :iu_rv_iu6_t0_i1_t2_t => [:rv0, :iu_rv_iu6_t0_i1_t2_t]
  port :iu_rv_iu6_t0_i1_t3_v => [:rv0, :iu_rv_iu6_t0_i1_t3_v]
  port :iu_rv_iu6_t0_i1_t3_p => [:rv0, :iu_rv_iu6_t0_i1_t3_p]
  port :iu_rv_iu6_t0_i1_t3_t => [:rv0, :iu_rv_iu6_t0_i1_t3_t]
  port :iu_rv_iu6_t0_i1_s1_v => [:rv0, :iu_rv_iu6_t0_i1_s1_v]
  port :iu_rv_iu6_t0_i1_s1_p => [:rv0, :iu_rv_iu6_t0_i1_s1_p]
  port :iu_rv_iu6_t0_i1_s1_t => [:rv0, :iu_rv_iu6_t0_i1_s1_t]
  port :iu_rv_iu6_t0_i1_s2_v => [:rv0, :iu_rv_iu6_t0_i1_s2_v]
  port :iu_rv_iu6_t0_i1_s2_p => [:rv0, :iu_rv_iu6_t0_i1_s2_p]
  port :iu_rv_iu6_t0_i1_s2_t => [:rv0, :iu_rv_iu6_t0_i1_s2_t]
  port :iu_rv_iu6_t0_i1_s3_v => [:rv0, :iu_rv_iu6_t0_i1_s3_v]
  port :iu_rv_iu6_t0_i1_s3_p => [:rv0, :iu_rv_iu6_t0_i1_s3_p]
  port :iu_rv_iu6_t0_i1_s3_t => [:rv0, :iu_rv_iu6_t0_i1_s3_t]
  port :iu_rv_iu6_t0_i1_ilat => [:rv0, :iu_rv_iu6_t0_i1_ilat]
  port :iu_rv_iu6_t0_i1_bta => [:rv0, :iu_rv_iu6_t0_i1_bta]
  port :iu_rv_iu6_t0_i1_bta_val => [:rv0, :iu_rv_iu6_t0_i1_bta_val]
  port :iu_rv_iu6_t0_i1_br_pred => [:rv0, :iu_rv_iu6_t0_i1_br_pred]
  port :iu_rv_iu6_t0_i1_fusion => [:rv0, :iu_rv_iu6_t0_i1_fusion]
  port :iu_rv_iu6_t0_i1_ls_ptr => [:rv0, :iu_rv_iu6_t0_i1_ls_ptr]
  port :iu_rv_iu6_t0_i1_gshare => [:rv0, :iu_rv_iu6_t0_i1_gshare]
  port :iu_rv_iu6_t0_i1_bh_update => [:rv0, :iu_rv_iu6_t0_i1_bh_update]
  port :iu_rv_iu6_t0_i1_isLoad => [:rv0, :iu_rv_iu6_t0_i1_isLoad]
  port :iu_rv_iu6_t0_i1_isStore => [:rv0, :iu_rv_iu6_t0_i1_isStore]
  port :iu_rv_iu6_t0_i1_s1_itag => [:rv0, :iu_rv_iu6_t0_i1_s1_itag]
  port :iu_rv_iu6_t0_i1_s2_itag => [:rv0, :iu_rv_iu6_t0_i1_s2_itag]
  port :iu_rv_iu6_t0_i1_s3_itag => [:rv0, :iu_rv_iu6_t0_i1_s3_itag]
  port :iu_rv_iu6_t0_i1_s1_dep_hit => [:rv0, :iu_rv_iu6_t0_i1_s1_dep_hit]
  port :iu_rv_iu6_t0_i1_s2_dep_hit => [:rv0, :iu_rv_iu6_t0_i1_s2_dep_hit]
  port :iu_rv_iu6_t0_i1_s3_dep_hit => [:rv0, :iu_rv_iu6_t0_i1_s3_dep_hit]
  port :cp_t0_next_itag => [:rv0, :cp_t0_next_itag]
  port [:rv0, :rv_iu_fx0_credit_free] => :rv_iu_fx0_credit_free
  port [:rv0, :rv_iu_fx1_credit_free] => :rv_iu_fx1_credit_free
  port [:rv0, :rv_iu_axu0_credit_free] => :rv_iu_axu0_credit_free
  port [:rv0, :rv_iu_axu1_credit_free] => :rv_iu_axu1_credit_free
  port :cp_flush => [:rv0, :cp_flush]
  port [:rv0, :rv_fx0_vld] => :rv_fx0_vld
  port [:rv0, :rv_fx0_s1_v] => :rv_fx0_s1_v
  port [:rv0, :rv_fx0_s1_p] => :rv_fx0_s1_p
  port [:rv0, :rv_fx0_s2_v] => :rv_fx0_s2_v
  port [:rv0, :rv_fx0_s2_p] => :rv_fx0_s2_p
  port [:rv0, :rv_fx0_s3_v] => :rv_fx0_s3_v
  port [:rv0, :rv_fx0_s3_p] => :rv_fx0_s3_p
  port [:rv0, :rv_fx0_ex0_itag] => :rv_fx0_ex0_itag
  port [:rv0, :rv_fx0_ex0_instr] => :rv_fx0_ex0_instr
  port [:rv0, :rv_fx0_ex0_ifar] => :rv_fx0_ex0_ifar
  port [:rv0, :rv_fx0_ex0_ucode] => :rv_fx0_ex0_ucode
  port [:rv0, :rv_fx0_ex0_ucode_cnt] => :rv_fx0_ex0_ucode_cnt
  port [:rv0, :rv_fx0_ex0_ord] => :rv_fx0_ex0_ord
  port [:rv0, :rv_fx0_ex0_t1_v] => :rv_fx0_ex0_t1_v
  port [:rv0, :rv_fx0_ex0_t1_p] => :rv_fx0_ex0_t1_p
  port [:rv0, :rv_fx0_ex0_t1_t] => :rv_fx0_ex0_t1_t
  port [:rv0, :rv_fx0_ex0_t2_v] => :rv_fx0_ex0_t2_v
  port [:rv0, :rv_fx0_ex0_t2_p] => :rv_fx0_ex0_t2_p
  port [:rv0, :rv_fx0_ex0_t2_t] => :rv_fx0_ex0_t2_t
  port [:rv0, :rv_fx0_ex0_t3_v] => :rv_fx0_ex0_t3_v
  port [:rv0, :rv_fx0_ex0_t3_p] => :rv_fx0_ex0_t3_p
  port [:rv0, :rv_fx0_ex0_t3_t] => :rv_fx0_ex0_t3_t
  port [:rv0, :rv_fx0_ex0_s1_v] => :rv_fx0_ex0_s1_v
  port [:rv0, :rv_fx0_ex0_s2_v] => :rv_fx0_ex0_s2_v
  port [:rv0, :rv_fx0_ex0_s2_t] => :rv_fx0_ex0_s2_t
  port [:rv0, :rv_fx0_ex0_s3_v] => :rv_fx0_ex0_s3_v
  port [:rv0, :rv_fx0_ex0_s3_t] => :rv_fx0_ex0_s3_t
  port [:rv0, :rv_fx0_ex0_fusion] => :rv_fx0_ex0_fusion
  port [:rv0, :rv_fx0_ex0_pred_bta] => :rv_fx0_ex0_pred_bta
  port [:rv0, :rv_fx0_ex0_bta_val] => :rv_fx0_ex0_bta_val
  port [:rv0, :rv_fx0_ex0_br_pred] => :rv_fx0_ex0_br_pred
  port [:rv0, :rv_fx0_ex0_ls_ptr] => :rv_fx0_ex0_ls_ptr
  port [:rv0, :rv_fx0_ex0_gshare] => :rv_fx0_ex0_gshare
  port [:rv0, :rv_fx0_ex0_bh_update] => :rv_fx0_ex0_bh_update
  port :fx0_rv_ord_complete => [:rv0, :fx0_rv_ord_complete]
  port :fx0_rv_ord_itag => [:rv0, :fx0_rv_ord_itag]
  port :fx0_rv_hold_all => [:rv0, :fx0_rv_hold_all]
  port [:rv0, :rv_fx1_vld] => :rv_fx1_vld
  port [:rv0, :rv_fx1_s1_v] => :rv_fx1_s1_v
  port [:rv0, :rv_fx1_s1_p] => :rv_fx1_s1_p
  port [:rv0, :rv_fx1_s2_v] => :rv_fx1_s2_v
  port [:rv0, :rv_fx1_s2_p] => :rv_fx1_s2_p
  port [:rv0, :rv_fx1_s3_v] => :rv_fx1_s3_v
  port [:rv0, :rv_fx1_s3_p] => :rv_fx1_s3_p
  port [:rv0, :rv_fx1_ex0_itag] => :rv_fx1_ex0_itag
  port [:rv0, :rv_fx1_ex0_instr] => :rv_fx1_ex0_instr
  port [:rv0, :rv_fx1_ex0_ucode] => :rv_fx1_ex0_ucode
  port [:rv0, :rv_fx1_ex0_t1_v] => :rv_fx1_ex0_t1_v
  port [:rv0, :rv_fx1_ex0_t1_p] => :rv_fx1_ex0_t1_p
  port [:rv0, :rv_fx1_ex0_t2_v] => :rv_fx1_ex0_t2_v
  port [:rv0, :rv_fx1_ex0_t2_p] => :rv_fx1_ex0_t2_p
  port [:rv0, :rv_fx1_ex0_t3_v] => :rv_fx1_ex0_t3_v
  port [:rv0, :rv_fx1_ex0_t3_p] => :rv_fx1_ex0_t3_p
  port [:rv0, :rv_fx1_ex0_s1_v] => :rv_fx1_ex0_s1_v
  port [:rv0, :rv_fx1_ex0_s3_t] => :rv_fx1_ex0_s3_t
  port [:rv0, :rv_fx1_ex0_isStore] => :rv_fx1_ex0_isStore
  port :fx1_rv_hold_all => [:rv0, :fx1_rv_hold_all]
  port [:rv0, :rv_lq_vld] => :rv_lq_vld
  port [:rv0, :rv_lq_isLoad] => :rv_lq_isLoad
  port [:rv0, :rv_lq_ex0_itag] => :rv_lq_ex0_itag
  port [:rv0, :rv_lq_ex0_instr] => :rv_lq_ex0_instr
  port [:rv0, :rv_lq_ex0_ucode] => :rv_lq_ex0_ucode
  port [:rv0, :rv_lq_ex0_ucode_cnt] => :rv_lq_ex0_ucode_cnt
  port [:rv0, :rv_lq_ex0_spec] => :rv_lq_ex0_spec
  port [:rv0, :rv_lq_ex0_t1_v] => :rv_lq_ex0_t1_v
  port [:rv0, :rv_lq_ex0_t1_p] => :rv_lq_ex0_t1_p
  port [:rv0, :rv_lq_ex0_t3_p] => :rv_lq_ex0_t3_p
  port [:rv0, :rv_lq_ex0_s1_v] => :rv_lq_ex0_s1_v
  port [:rv0, :rv_lq_ex0_s2_v] => :rv_lq_ex0_s2_v
  port [:rv0, :rv_lq_ex0_s2_t] => :rv_lq_ex0_s2_t
  port :lq_rv_itag0_vld => [:rv0, :lq_rv_itag0_vld]
  port :lq_rv_itag0 => [:rv0, :lq_rv_itag0]
  port :lq_rv_itag0_abort => [:rv0, :lq_rv_itag0_abort]
  port :lq_rv_itag1_vld => [:rv0, :lq_rv_itag1_vld]
  port :lq_rv_itag1 => [:rv0, :lq_rv_itag1]
  port :lq_rv_itag1_abort => [:rv0, :lq_rv_itag1_abort]
  port :lq_rv_itag1_restart => [:rv0, :lq_rv_itag1_restart]
  port :lq_rv_itag1_hold => [:rv0, :lq_rv_itag1_hold]
  port :lq_rv_itag1_cord => [:rv0, :lq_rv_itag1_cord]
  port :lq_rv_itag2_vld => [:rv0, :lq_rv_itag2_vld]
  port :lq_rv_itag2 => [:rv0, :lq_rv_itag2]
  port :lq_rv_clr_hold => [:rv0, :lq_rv_clr_hold]
  port :lq_rv_ord_complete => [:rv0, :lq_rv_ord_complete]
  port :lq_rv_hold_all => [:rv0, :lq_rv_hold_all]
  port [:rv0, :rv_lq_rv1_i0_vld] => :rv_lq_rv1_i0_vld
  port [:rv0, :rv_lq_rv1_i0_ucode_preissue] => :rv_lq_rv1_i0_ucode_preissue
  port [:rv0, :rv_lq_rv1_i0_2ucode] => :rv_lq_rv1_i0_2ucode
  port [:rv0, :rv_lq_rv1_i0_ucode_cnt] => :rv_lq_rv1_i0_ucode_cnt
  port [:rv0, :rv_lq_rv1_i0_s3_t] => :rv_lq_rv1_i0_s3_t
  port [:rv0, :rv_lq_rv1_i0_isLoad] => :rv_lq_rv1_i0_isLoad
  port [:rv0, :rv_lq_rv1_i0_isStore] => :rv_lq_rv1_i0_isStore
  port [:rv0, :rv_lq_rv1_i0_itag] => :rv_lq_rv1_i0_itag
  port [:rv0, :rv_lq_rv1_i0_rte_lq] => :rv_lq_rv1_i0_rte_lq
  port [:rv0, :rv_lq_rv1_i0_rte_sq] => :rv_lq_rv1_i0_rte_sq
  port [:rv0, :rv_lq_rv1_i0_ifar] => :rv_lq_rv1_i0_ifar
  port [:rv0, :rv_lq_rv1_i1_vld] => :rv_lq_rv1_i1_vld
  port [:rv0, :rv_lq_rv1_i1_ucode_preissue] => :rv_lq_rv1_i1_ucode_preissue
  port [:rv0, :rv_lq_rv1_i1_2ucode] => :rv_lq_rv1_i1_2ucode
  port [:rv0, :rv_lq_rv1_i1_ucode_cnt] => :rv_lq_rv1_i1_ucode_cnt
  port [:rv0, :rv_lq_rv1_i1_s3_t] => :rv_lq_rv1_i1_s3_t
  port [:rv0, :rv_lq_rv1_i1_isLoad] => :rv_lq_rv1_i1_isLoad
  port [:rv0, :rv_lq_rv1_i1_isStore] => :rv_lq_rv1_i1_isStore
  port [:rv0, :rv_lq_rv1_i1_itag] => :rv_lq_rv1_i1_itag
  port [:rv0, :rv_lq_rv1_i1_rte_lq] => :rv_lq_rv1_i1_rte_lq
  port [:rv0, :rv_lq_rv1_i1_rte_sq] => :rv_lq_rv1_i1_rte_sq
  port [:rv0, :rv_lq_rv1_i1_ifar] => :rv_lq_rv1_i1_ifar
  port [:rv0, :rv_lq_rvs_empty] => :rv_lq_rvs_empty
  port [:rv0, :rv_axu0_vld] => :rv_axu0_vld
  port [:rv0, :rv_axu0_s1_v] => :rv_axu0_s1_v
  port [:rv0, :rv_axu0_s1_p] => :rv_axu0_s1_p
  port [:rv0, :rv_axu0_s2_v] => :rv_axu0_s2_v
  port [:rv0, :rv_axu0_s2_p] => :rv_axu0_s2_p
  port [:rv0, :rv_axu0_s3_v] => :rv_axu0_s3_v
  port [:rv0, :rv_axu0_s3_p] => :rv_axu0_s3_p
  port [:rv0, :rv_axu0_ex0_itag] => :rv_axu0_ex0_itag
  port [:rv0, :rv_axu0_ex0_instr] => :rv_axu0_ex0_instr
  port [:rv0, :rv_axu0_ex0_ucode] => :rv_axu0_ex0_ucode
  port [:rv0, :rv_axu0_ex0_t1_v] => :rv_axu0_ex0_t1_v
  port [:rv0, :rv_axu0_ex0_t1_p] => :rv_axu0_ex0_t1_p
  port [:rv0, :rv_axu0_ex0_t2_p] => :rv_axu0_ex0_t2_p
  port [:rv0, :rv_axu0_ex0_t3_p] => :rv_axu0_ex0_t3_p
  port :axu0_rv_itag_vld => [:rv0, :axu0_rv_itag_vld]
  port :axu0_rv_itag => [:rv0, :axu0_rv_itag]
  port :axu0_rv_itag_abort => [:rv0, :axu0_rv_itag_abort]
  port :axu0_rv_ord_complete => [:rv0, :axu0_rv_ord_complete]
  port :axu0_rv_hold_all => [:rv0, :axu0_rv_hold_all]
  port :axu1_rv_itag_vld => [:rv0, :axu1_rv_itag_vld]
  port :axu1_rv_itag => [:rv0, :axu1_rv_itag]
  port :axu1_rv_itag_abort => [:rv0, :axu1_rv_itag_abort]
  port :axu1_rv_hold_all => [:rv0, :axu1_rv_hold_all]
  port :lq_rv_ex2_s1_abort => [:rv0, :lq_rv_ex2_s1_abort]
  port :lq_rv_ex2_s2_abort => [:rv0, :lq_rv_ex2_s2_abort]
  port :fx0_rv_ex2_s1_abort => [:rv0, :fx0_rv_ex2_s1_abort]
  port :fx0_rv_ex2_s2_abort => [:rv0, :fx0_rv_ex2_s2_abort]
  port :fx0_rv_ex2_s3_abort => [:rv0, :fx0_rv_ex2_s3_abort]
  port :fx1_rv_ex2_s1_abort => [:rv0, :fx1_rv_ex2_s1_abort]
  port :fx1_rv_ex2_s2_abort => [:rv0, :fx1_rv_ex2_s2_abort]
  port :fx1_rv_ex2_s3_abort => [:rv0, :fx1_rv_ex2_s3_abort]
  port :axu0_rv_ex2_s1_abort => [:rv0, :axu0_rv_ex2_s1_abort]
  port :axu0_rv_ex2_s2_abort => [:rv0, :axu0_rv_ex2_s2_abort]
  port :axu0_rv_ex2_s3_abort => [:rv0, :axu0_rv_ex2_s3_abort]
  port [:rv0, :rv_fx0_ex0_s1_fx0_sel] => :rv_fx0_ex0_s1_fx0_sel
  port [:rv0, :rv_fx0_ex0_s2_fx0_sel] => :rv_fx0_ex0_s2_fx0_sel
  port [:rv0, :rv_fx0_ex0_s3_fx0_sel] => :rv_fx0_ex0_s3_fx0_sel
  port [:rv0, :rv_fx0_ex0_s1_lq_sel] => :rv_fx0_ex0_s1_lq_sel
  port [:rv0, :rv_fx0_ex0_s2_lq_sel] => :rv_fx0_ex0_s2_lq_sel
  port [:rv0, :rv_fx0_ex0_s3_lq_sel] => :rv_fx0_ex0_s3_lq_sel
  port [:rv0, :rv_fx0_ex0_s1_fx1_sel] => :rv_fx0_ex0_s1_fx1_sel
  port [:rv0, :rv_fx0_ex0_s2_fx1_sel] => :rv_fx0_ex0_s2_fx1_sel
  port [:rv0, :rv_fx0_ex0_s3_fx1_sel] => :rv_fx0_ex0_s3_fx1_sel
  port [:rv0, :rv_lq_ex0_s1_fx0_sel] => :rv_lq_ex0_s1_fx0_sel
  port [:rv0, :rv_lq_ex0_s2_fx0_sel] => :rv_lq_ex0_s2_fx0_sel
  port [:rv0, :rv_lq_ex0_s1_lq_sel] => :rv_lq_ex0_s1_lq_sel
  port [:rv0, :rv_lq_ex0_s2_lq_sel] => :rv_lq_ex0_s2_lq_sel
  port [:rv0, :rv_lq_ex0_s1_fx1_sel] => :rv_lq_ex0_s1_fx1_sel
  port [:rv0, :rv_lq_ex0_s2_fx1_sel] => :rv_lq_ex0_s2_fx1_sel
  port [:rv0, :rv_fx1_ex0_s1_fx0_sel] => :rv_fx1_ex0_s1_fx0_sel
  port [:rv0, :rv_fx1_ex0_s2_fx0_sel] => :rv_fx1_ex0_s2_fx0_sel
  port [:rv0, :rv_fx1_ex0_s3_fx0_sel] => :rv_fx1_ex0_s3_fx0_sel
  port [:rv0, :rv_fx1_ex0_s1_lq_sel] => :rv_fx1_ex0_s1_lq_sel
  port [:rv0, :rv_fx1_ex0_s2_lq_sel] => :rv_fx1_ex0_s2_lq_sel
  port [:rv0, :rv_fx1_ex0_s3_lq_sel] => :rv_fx1_ex0_s3_lq_sel
  port [:rv0, :rv_fx1_ex0_s1_fx1_sel] => :rv_fx1_ex0_s1_fx1_sel
  port [:rv0, :rv_fx1_ex0_s2_fx1_sel] => :rv_fx1_ex0_s2_fx1_sel
  port [:rv0, :rv_fx1_ex0_s3_fx1_sel] => :rv_fx1_ex0_s3_fx1_sel
  port [:rv0, :rv_fx0_ex0_s1_rel_sel] => :rv_fx0_ex0_s1_rel_sel
  port [:rv0, :rv_fx0_ex0_s2_rel_sel] => :rv_fx0_ex0_s2_rel_sel
  port [:rv0, :rv_fx0_ex0_s3_rel_sel] => :rv_fx0_ex0_s3_rel_sel
  port [:rv0, :rv_lq_ex0_s1_rel_sel] => :rv_lq_ex0_s1_rel_sel
  port [:rv0, :rv_lq_ex0_s2_rel_sel] => :rv_lq_ex0_s2_rel_sel
  port [:rv0, :rv_fx1_ex0_s1_rel_sel] => :rv_fx1_ex0_s1_rel_sel
  port [:rv0, :rv_fx1_ex0_s2_rel_sel] => :rv_fx1_ex0_s2_rel_sel
  port [:rv0, :rv_fx1_ex0_s3_rel_sel] => :rv_fx1_ex0_s3_rel_sel
  port :xu0_gpr_ex6_we => [:rv0, :xu0_gpr_ex6_we]
  port :xu0_gpr_ex6_wa => [:rv0, :xu0_gpr_ex6_wa]
  port :xu0_gpr_ex6_wd => [:rv0, :xu0_gpr_ex6_wd]
  port :xu1_gpr_ex3_we => [:rv0, :xu1_gpr_ex3_we]
  port :xu1_gpr_ex3_wa => [:rv0, :xu1_gpr_ex3_wa]
  port :xu1_gpr_ex3_wd => [:rv0, :xu1_gpr_ex3_wd]
  port :lq_rv_gpr_ex6_we => [:rv0, :lq_rv_gpr_ex6_we]
  port :lq_rv_gpr_ex6_wa => [:rv0, :lq_rv_gpr_ex6_wa]
  port :lq_rv_gpr_ex6_wd => [:rv0, :lq_rv_gpr_ex6_wd]
  port :lq_rv_gpr_rel_we => [:rv0, :lq_rv_gpr_rel_we]
  port :lq_rv_gpr_rel_wa => [:rv0, :lq_rv_gpr_rel_wa]
  port :lq_rv_gpr_rel_wd => [:rv0, :lq_rv_gpr_rel_wd]
  port [:rv0, :rv_lq_gpr_ex1_r0d] => :rv_lq_gpr_ex1_r0d
  port [:rv0, :rv_lq_gpr_ex1_r1d] => :rv_lq_gpr_ex1_r1d
  port :pc_rv_trace_bus_enable => [:rv0, :pc_rv_trace_bus_enable]
  port :pc_rv_debug_mux_ctrls => [:rv0, :pc_rv_debug_mux_ctrls]
  port :pc_rv_event_bus_enable => [:rv0, :pc_rv_event_bus_enable]
  port :pc_rv_event_count_mode => [:rv0, :pc_rv_event_count_mode]
  port :pc_rv_event_mux_ctrls => [:rv0, :pc_rv_event_mux_ctrls]
  port :rv_event_bus_in => [:rv0, :rv_event_bus_in]
  port [:rv0, :rv_event_bus_out] => :rv_event_bus_out
  port [:rv0, :debug_bus_out] => :rv_debug_bus_out
  port :rv_debug_bus_in => [:rv0, :debug_bus_in]
  port :rv_coretrace_ctrls_in => [:rv0, :coretrace_ctrls_in]
  port [:rv0, :coretrace_ctrls_out] => :rv_coretrace_ctrls_out
  port :spr_msr_gs => [:rv0, :spr_msr_gs]
  port :spr_msr_pr => [:rv0, :spr_msr_pr]
  port :clk => [:rv0, :clk]
  port :rst => [:rv0, :rst]
  port :rp_rv_ccflush_dc => [:rv0, :rp_rv_ccflush_dc]
  port :rp_rv_func_sl_thold_3 => [:rv0, :rp_rv_func_sl_thold_3]
  port :rp_rv_gptr_sl_thold_3 => [:rv0, :rp_rv_gptr_sl_thold_3]
  port :rp_rv_sg_3 => [:rv0, :rp_rv_sg_3]
  port :rp_rv_fce_3 => [:rv0, :rp_rv_fce_3]
  port :an_ac_scan_diag_dc => [:rv0, :an_ac_scan_diag_dc]
  port :an_ac_scan_dis_dc_b => [:rv0, :an_ac_scan_dis_dc_b]
  port :scan_in_rv => [:rv0, :scan_in]
  port [:rv0, :scan_out] => :scan_out_rv

  instance :lq0, Lq
  port :spr_ccr2_en_trace => [:lq0, :xu_lq_spr_ccr2_en_trace]
  port :spr_ccr2_en_pc => [:lq0, :xu_lq_spr_ccr2_en_pc]
  port :spr_ccr2_en_ditc => [:lq0, :xu_lq_spr_ccr2_en_ditc]
  port :spr_ccr2_en_icswx => [:lq0, :xu_lq_spr_ccr2_en_icswx]
  port :spr_ccr2_dfrat => [:lq0, :xu_lq_spr_ccr2_dfrat]
  port :spr_ccr2_dfratsc => [:lq0, :xu_lq_spr_ccr2_dfratsc]
  port :lq0_xu_lq_spr_ccr2_ap => [:lq0, :xu_lq_spr_ccr2_ap]
  port :spr_ccr2_ucode_dis => [:lq0, :xu_lq_spr_ccr2_ucode_dis]
  port :spr_ccr2_notlb => [:lq0, :xu_lq_spr_ccr2_notlb]
  port :spr_xucr4_mmu_mchk => [:lq0, :xu_lq_spr_xucr4_mmu_mchk]
  port :spr_xucr4_mddmh => [:lq0, :xu_lq_spr_xucr4_mddmh]
  port :lq0_xu_lq_spr_xucr0_clkg_ctl => [:lq0, :xu_lq_spr_xucr0_clkg_ctl]
  port :spr_xucr0_wlk => [:lq0, :xu_lq_spr_xucr0_wlk]
  port :spr_xucr0_mbar_ack => [:lq0, :xu_lq_spr_xucr0_mbar_ack]
  port :spr_xucr0_tlbsync => [:lq0, :xu_lq_spr_xucr0_tlbsync]
  port :spr_xucr0_dc_dis => [:lq0, :xu_lq_spr_xucr0_dcdis]
  port :spr_xucr0_aflsta => [:lq0, :xu_lq_spr_xucr0_aflsta]
  port :spr_xucr0_flsta => [:lq0, :xu_lq_spr_xucr0_flsta]
  port :spr_xucr0_clfc => [:lq0, :xu_lq_spr_xucr0_clfc]
  port :spr_xucr0_cls => [:lq0, :xu_lq_spr_xucr0_cls]
  port :lq0_xu_lq_spr_xucr0_trace_um => [:lq0, :xu_lq_spr_xucr0_trace_um]
  port :spr_xucr0_cred => [:lq0, :xu_lq_spr_xucr0_cred]
  port :spr_xucr0_mddp => [:lq0, :xu_lq_spr_xucr0_mddp]
  port :spr_xucr0_mdcp => [:lq0, :xu_lq_spr_xucr0_mdcp]
  port :spr_dbcr0_dac1 => [:lq0, :xu_lq_spr_dbcr0_dac1]
  port :spr_dbcr0_dac2 => [:lq0, :xu_lq_spr_dbcr0_dac2]
  port :spr_dbcr0_dac3 => [:lq0, :xu_lq_spr_dbcr0_dac3]
  port :spr_dbcr0_dac4 => [:lq0, :xu_lq_spr_dbcr0_dac4]
  port :spr_dbcr0_idm => [:lq0, :xu_lq_spr_dbcr0_idm]
  port :xu_iu_epcr_duvd => [:lq0, :xu_lq_spr_epcr_duvd]
  port :spr_msr_cm => [:lq0, :xu_lq_spr_msr_cm]
  port :spr_msr_fp => [:lq0, :xu_lq_spr_msr_fp]
  port :spr_msr_spv => [:lq0, :xu_lq_spr_msr_spv]
  port :spr_msr_gs => [:lq0, :xu_lq_spr_msr_gs]
  port :spr_msr_pr => [:lq0, :xu_lq_spr_msr_pr]
  port :spr_msr_ds => [:lq0, :xu_lq_spr_msr_ds]
  port :spr_msr_de => [:lq0, :xu_lq_spr_msr_de]
  port :spr_msr_ucle => [:lq0, :xu_lq_spr_msr_ucle]
  port :spr_msrp_uclep => [:lq0, :xu_lq_spr_msrp_uclep]
  port :iu_lq_spr_iucr0_icbi_ack => [:lq0, :iu_lq_spr_iucr0_icbi_ack]
  port [:lq0, :lq_xu_spr_xucr0_cul] => :lq_xu_spr_xucr0_cul
  port [:lq0, :lq_xu_spr_xucr0_cslc_xuop] => :lq_xu_spr_xucr0_cslc_xuop
  port [:lq0, :lq_xu_spr_xucr0_cslc_binv] => :lq_xu_spr_xucr0_cslc_binv
  port [:lq0, :lq_xu_spr_xucr0_clo] => :lq_xu_spr_xucr0_clo
  port [:lq0, :lq_iu_spr_dbcr3_ivc] => :lq_iu_spr_dbcr3_ivc
  port :lq_slowspr_val_in => [:lq0, :slowspr_val_in]
  port :lq_slowspr_rw_in => [:lq0, :slowspr_rw_in]
  port :lq_slowspr_etid_in => [:lq0, :slowspr_etid_in]
  port :lq_slowspr_addr_in => [:lq0, :slowspr_addr_in]
  port :lq_slowspr_data_in => [:lq0, :slowspr_data_in]
  port :lq_slowspr_done_in => [:lq0, :slowspr_done_in]
  port [:lq0, :slowspr_val_out] => :lq_slowspr_val_out
  port [:lq0, :slowspr_rw_out] => :lq_slowspr_rw_out
  port [:lq0, :slowspr_etid_out] => :lq_slowspr_etid_out
  port [:lq0, :slowspr_addr_out] => :lq_slowspr_addr_out
  port [:lq0, :slowspr_data_out] => :lq_slowspr_data_out
  port [:lq0, :slowspr_done_out] => :lq_slowspr_done_out
  port :cp_flush => [:lq0, :iu_lq_cp_flush]
  port :iu_lq_recirc_val => [:lq0, :iu_lq_recirc_val]
  port :cp_t0_next_itag => [:lq0, :iu_lq_cp_next_itag_t0]
  port :cp_is_isync => [:lq0, :iu_lq_isync]
  port :cp_is_csync => [:lq0, :iu_lq_csync]
  port [:lq0, :lq0_iu_execute_vld] => :lq0_iu_execute_vld
  port [:lq0, :lq0_iu_recirc_val] => :lq0_iu_recirc_val
  port [:lq0, :lq0_iu_itag] => :lq0_iu_itag
  port [:lq0, :lq0_iu_flush2ucode] => :lq0_iu_flush2ucode
  port [:lq0, :lq0_iu_flush2ucode_type] => :lq0_iu_flush2ucode_type
  port [:lq0, :lq0_iu_exception_val] => :lq0_iu_exception_val
  port [:lq0, :lq0_iu_exception] => :lq0_iu_exception
  port [:lq0, :lq0_iu_dear_val] => :lq0_iu_dear_val
  port [:lq0, :lq0_iu_n_flush] => :lq0_iu_n_flush
  port [:lq0, :lq0_iu_np1_flush] => :lq0_iu_np1_flush
  port [:lq0, :lq0_iu_dacr_type] => :lq0_iu_dacr_type
  port [:lq0, :lq0_iu_dacrw] => :lq0_iu_dacrw
  port [:lq0, :lq0_iu_instr] => :lq0_iu_instr
  port [:lq0, :lq0_iu_eff_addr] => :lq0_iu_eff_addr
  port [:lq0, :lq1_iu_execute_vld] => :lq1_iu_execute_vld
  port [:lq0, :lq1_iu_itag] => :lq1_iu_itag
  port [:lq0, :lq1_iu_exception_val] => :lq1_iu_exception_val
  port [:lq0, :lq1_iu_exception] => :lq1_iu_exception
  port [:lq0, :lq1_iu_n_flush] => :lq1_iu_n_flush
  port [:lq0, :lq1_iu_np1_flush] => :lq1_iu_np1_flush
  port [:lq0, :lq1_iu_dacr_type] => :lq1_iu_dacr_type
  port [:lq0, :lq1_iu_dacrw] => :lq1_iu_dacrw
  port [:lq0, :lq1_iu_perf_events] => :lq1_iu_perf_events
  port [:lq0, :lq_iu_credit_free] => :lq_iu_credit_free
  port [:lq0, :sq_iu_credit_free] => :sq_iu_credit_free
  port :iu_lq_i0_completed => [:lq0, :iu_lq_i0_completed]
  port :iu_lq_t0_i0_completed_itag => [:lq0, :iu_lq_i0_completed_itag_t0]
  port :iu_lq_i1_completed => [:lq0, :iu_lq_i1_completed]
  port :iu_lq_t0_i1_completed_itag => [:lq0, :iu_lq_i1_completed_itag_t0]
  port :iu_lq_request => [:lq0, :iu_lq_request]
  port :iu_lq_cTag => [:lq0, :iu_lq_cTag]
  port :iu_lq_ra => [:lq0, :iu_lq_ra]
  port :iu_lq_wimge => [:lq0, :iu_lq_wimge]
  port :iu_lq_userdef => [:lq0, :iu_lq_userdef]
  port [:lq0, :lq_iu_icbi_val] => :lq_iu_icbi_val
  port [:lq0, :lq_iu_icbi_addr] => :lq_iu_icbi_addr
  port :iu_lq_icbi_complete => [:lq0, :iu_lq_icbi_complete]
  port [:lq0, :lq_iu_ici_val] => :lq_iu_ici_val
  port :xu_lq_act => [:lq0, :xu_lq_act]
  port :xu_lq_val => [:lq0, :xu_lq_val]
  port :xu_lq_is_eratre => [:lq0, :xu_lq_is_eratre]
  port :xu_lq_is_eratwe => [:lq0, :xu_lq_is_eratwe]
  port :xu_lq_is_eratsx => [:lq0, :xu_lq_is_eratsx]
  port :xu_lq_is_eratilx => [:lq0, :xu_lq_is_eratilx]
  port :xu_lq_ws => [:lq0, :xu_lq_ws]
  port :xu_lq_ra_entry => [:lq0, :xu_lq_ra_entry]
  port :xu_lq_rs_data => [:lq0, :xu_lq_rs_data]
  port :xu_lq_hold_req => [:lq0, :xu_lq_hold_req]
  port [:lq0, :lq_xu_ex5_data] => :lq_xu_ex5_data
  port [:lq0, :lq_xu_ord_par_err] => :lq_xu_ord_par_err
  port [:lq0, :lq_xu_ord_read_done] => :lq_xu_ord_read_done
  port [:lq0, :lq_xu_ord_write_done] => :lq_xu_ord_write_done
  port [:lq0, :lq_xu_dbell_val] => :lq_xu_dbell_val
  port [:lq0, :lq_xu_dbell_type] => :lq_xu_dbell_type
  port [:lq0, :lq_xu_dbell_brdcast] => :lq_xu_dbell_brdcast
  port [:lq0, :lq_xu_dbell_lpid_match] => :lq_xu_dbell_lpid_match
  port [:lq0, :lq_xu_dbell_pirtag] => :lq_xu_dbell_pirtag
  port :rv_lq_rv1_i0_vld => [:lq0, :rv_lq_rv1_i0_vld]
  port :rv_lq_rv1_i0_ucode_preissue => [:lq0, :rv_lq_rv1_i0_ucode_preissue]
  port :rv_lq_rv1_i0_2ucode => [:lq0, :rv_lq_rv1_i0_2ucode]
  port :rv_lq_rv1_i0_ucode_cnt => [:lq0, :rv_lq_rv1_i0_ucode_cnt]
  port :rv_lq_rv1_i0_s3_t => [:lq0, :rv_lq_rv1_i0_s3_t]
  port :rv_lq_rv1_i0_isLoad => [:lq0, :rv_lq_rv1_i0_isLoad]
  port :rv_lq_rv1_i0_isStore => [:lq0, :rv_lq_rv1_i0_isStore]
  port :rv_lq_rv1_i0_itag => [:lq0, :rv_lq_rv1_i0_itag]
  port :rv_lq_rv1_i0_rte_lq => [:lq0, :rv_lq_rv1_i0_rte_lq]
  port :rv_lq_rv1_i0_rte_sq => [:lq0, :rv_lq_rv1_i0_rte_sq]
  port :rv_lq_rv1_i0_ifar => [:lq0, :rv_lq_rv1_i0_ifar]
  port :rv_lq_rv1_i1_vld => [:lq0, :rv_lq_rv1_i1_vld]
  port :rv_lq_rv1_i1_ucode_preissue => [:lq0, :rv_lq_rv1_i1_ucode_preissue]
  port :rv_lq_rv1_i1_2ucode => [:lq0, :rv_lq_rv1_i1_2ucode]
  port :rv_lq_rv1_i1_ucode_cnt => [:lq0, :rv_lq_rv1_i1_ucode_cnt]
  port :rv_lq_rv1_i1_s3_t => [:lq0, :rv_lq_rv1_i1_s3_t]
  port :rv_lq_rv1_i1_isLoad => [:lq0, :rv_lq_rv1_i1_isLoad]
  port :rv_lq_rv1_i1_isStore => [:lq0, :rv_lq_rv1_i1_isStore]
  port :rv_lq_rv1_i1_itag => [:lq0, :rv_lq_rv1_i1_itag]
  port :rv_lq_rv1_i1_rte_lq => [:lq0, :rv_lq_rv1_i1_rte_lq]
  port :rv_lq_rv1_i1_rte_sq => [:lq0, :rv_lq_rv1_i1_rte_sq]
  port :rv_lq_rv1_i1_ifar => [:lq0, :rv_lq_rv1_i1_ifar]
  port :rv_lq_rvs_empty => [:lq0, :rv_lq_rvs_empty]
  port :rv_lq_vld => [:lq0, :rv_lq_vld]
  port :rv_lq_isLoad => [:lq0, :rv_lq_isLoad]
  port :rv_lq_ex0_itag => [:lq0, :rv_lq_ex0_itag]
  port :rv_lq_ex0_instr => [:lq0, :rv_lq_ex0_instr]
  port :lq0_rv_lq_ex0_ucode => [:lq0, :rv_lq_ex0_ucode]
  port :rv_lq_ex0_ucode_cnt => [:lq0, :rv_lq_ex0_ucode_cnt]
  port :rv_lq_ex0_t1_v => [:lq0, :rv_lq_ex0_t1_v]
  port :rv_lq_ex0_t1_p => [:lq0, :rv_lq_ex0_t1_p]
  port :rv_lq_ex0_t3_p => [:lq0, :rv_lq_ex0_t3_p]
  port :rv_lq_ex0_s1_v => [:lq0, :rv_lq_ex0_s1_v]
  port :rv_lq_ex0_s2_v => [:lq0, :rv_lq_ex0_s2_v]
  port [:lq0, :lq_rv_itag0_vld] => :lq_rv_itag0_vld
  port [:lq0, :lq_rv_itag0] => :lq_rv_itag0
  port [:lq0, :lq_rv_itag0_abort] => :lq_rv_itag0_abort
  port [:lq0, :lq_rv_ex2_s1_abort] => :lq_rv_ex2_s1_abort
  port [:lq0, :lq_rv_ex2_s2_abort] => :lq_rv_ex2_s2_abort
  port [:lq0, :lq_rv_hold_all] => :lq_rv_hold_all
  port [:lq0, :lq_rv_itag1_vld] => :lq_rv_itag1_vld
  port [:lq0, :lq_rv_itag1] => :lq_rv_itag1
  port [:lq0, :lq_rv_itag1_restart] => :lq_rv_itag1_restart
  port [:lq0, :lq_rv_itag1_abort] => :lq_rv_itag1_abort
  port [:lq0, :lq_rv_itag1_hold] => :lq_rv_itag1_hold
  port [:lq0, :lq_rv_itag1_cord] => :lq_rv_itag1_cord
  port [:lq0, :lq_rv_itag2_vld] => :lq_rv_itag2_vld
  port [:lq0, :lq_rv_itag2] => :lq_rv_itag2
  port [:lq0, :lq_rv_clr_hold] => :lq_rv_clr_hold
  port :rv_lq_ex0_s1_fx0_sel => [:lq0, :rv_lq_ex0_s1_xu0_sel]
  port :rv_lq_ex0_s2_fx0_sel => [:lq0, :rv_lq_ex0_s2_xu0_sel]
  port :rv_lq_ex0_s1_fx1_sel => [:lq0, :rv_lq_ex0_s1_xu1_sel]
  port :rv_lq_ex0_s2_fx1_sel => [:lq0, :rv_lq_ex0_s2_xu1_sel]
  port :rv_lq_ex0_s1_lq_sel => [:lq0, :rv_lq_ex0_s1_lq_sel]
  port :rv_lq_ex0_s2_lq_sel => [:lq0, :rv_lq_ex0_s2_lq_sel]
  port :rv_lq_ex0_s1_rel_sel => [:lq0, :rv_lq_ex0_s1_rel_sel]
  port :rv_lq_ex0_s2_rel_sel => [:lq0, :rv_lq_ex0_s2_rel_sel]
  port :xu_lq_xer_cp_rd => [:lq0, :xu_lq_xer_cp_rd]
  port :lq0_rv_lq_gpr_ex1_r0d => [:lq0, :rv_lq_gpr_ex1_r0d]
  port :lq0_rv_lq_gpr_ex1_r1d => [:lq0, :rv_lq_gpr_ex1_r1d]
  port [:lq0, :lq_rv_gpr_ex6_we] => :lq_rv_gpr_ex6_we
  port [:lq0, :lq_rv_gpr_ex6_wa] => :lq_rv_gpr_ex6_wa
  port [:lq0, :lq_rv_gpr_ex6_wd] => :lq_rv_gpr_ex6_wd
  port [:lq0, :lq_xu_gpr_ex5_we] => :lq_xu_gpr_ex5_we
  port [:lq0, :lq_xu_gpr_ex5_wa] => :lq_xu_gpr_ex5_wa
  port [:lq0, :lq_rv_gpr_rel_we] => :lq_rv_gpr_rel_we
  port [:lq0, :lq_xu_gpr_rel_we] => :lq_xu_gpr_rel_we
  port [:lq0, :lq_xu_axu_rel_we] => :lq_xu_axu_rel_we
  port [:lq0, :lq_xu_axu_rel_le] => :lq_xu_axu_rel_le
  port [:lq0, :lq_rv_gpr_rel_wa] => :lq_rv_gpr_rel_wa
  port [:lq0, :lq_xu_gpr_rel_wa] => :lq_xu_gpr_rel_wa
  port [:lq0, :lq_rv_gpr_rel_wd] => :lq_rv_gpr_rel_wd
  port [:lq0, :lq_xu_gpr_rel_wd] => :lq_xu_gpr_rel_wd
  port [:lq0, :lq_xu_cr_l2_we] => :lq_xu_cr_l2_we
  port [:lq0, :lq_xu_cr_l2_wa] => :lq_xu_cr_l2_wa
  port [:lq0, :lq_xu_cr_l2_wd] => :lq_xu_cr_l2_wd
  port [:lq0, :lq_xu_cr_ex5_we] => :lq_xu_cr_ex5_we
  port [:lq0, :lq_xu_cr_ex5_wa] => :lq_xu_cr_ex5_wa
  port [:lq0, :lq_xu_ex5_abort] => :lq_xu_ex5_abort
  port :xu0_lq_ex3_act => [:lq0, :xu0_lq_ex3_act]
  port :xu0_lq_ex3_abort => [:lq0, :xu0_lq_ex3_abort]
  port :xu0_lq_ex3_rt => [:lq0, :xu0_lq_ex3_rt]
  port :xu0_lq_ex4_rt => [:lq0, :xu0_lq_ex4_rt]
  port :xu0_lq_ex6_act => [:lq0, :xu0_lq_ex6_act]
  port :xu0_lq_ex6_rt => [:lq0, :xu0_lq_ex6_rt]
  port [:lq0, :lq_xu_ex5_act] => :lq_xu_ex5_act
  port [:lq0, :lq_xu_ex5_cr] => :lq_xu_ex5_cr
  port [:lq0, :lq_xu_ex5_rt] => :lq_xu_ex5_rt
  port :xu1_lq_ex3_act => [:lq0, :xu1_lq_ex3_act]
  port :xu1_lq_ex3_abort => [:lq0, :xu1_lq_ex3_abort]
  port :xu1_lq_ex3_rt => [:lq0, :xu1_lq_ex3_rt]
  port :xu1_lq_ex2_stq_val => [:lq0, :xu1_lq_ex2_stq_val]
  port :xu1_lq_ex2_stq_itag => [:lq0, :xu1_lq_ex2_stq_itag]
  port :xu1_lq_ex2_stq_size => [:lq0, :xu1_lq_ex2_stq_size]
  port :xu1_lq_ex2_stq_dvc1_cmp => [:lq0, :xu1_lq_ex2_stq_dvc1_cmp]
  port :xu1_lq_ex2_stq_dvc2_cmp => [:lq0, :xu1_lq_ex2_stq_dvc2_cmp]
  port :xu1_lq_ex3_illeg_lswx => [:lq0, :xu1_lq_ex3_illeg_lswx]
  port :xu1_lq_ex3_strg_noop => [:lq0, :xu1_lq_ex3_strg_noop]
  port :xu_lq_axu_ex_stq_val => [:lq0, :xu_lq_axu_ex_stq_val]
  port :xu_lq_axu_ex_stq_itag => [:lq0, :xu_lq_axu_ex_stq_itag]
  port :xu_lq_axu_exp1_stq_data => [:lq0, :xu_lq_axu_exp1_stq_data]
  port [:lq0, :lq_xu_axu_ex4_addr] => :lq_xu_axu_ex4_addr
  port [:lq0, :lq_xu_axu_ex5_we] => :lq_xu_axu_ex5_we
  port [:lq0, :lq_xu_axu_ex5_le] => :lq_xu_axu_ex5_le
  port :mm_lq_lsu_req => [:lq0, :mm_lq_lsu_req]
  port :mm_lq_lsu_ttype => [:lq0, :mm_lq_lsu_ttype]
  port :mm_lq_lsu_wimge => [:lq0, :mm_lq_lsu_wimge]
  port :mm_lq_lsu_u => [:lq0, :mm_lq_lsu_u]
  port :mm_lq_lsu_addr => [:lq0, :mm_lq_lsu_addr]
  port :mm_lq_lsu_lpid => [:lq0, :mm_lq_lsu_lpid]
  port :mm_lq_lsu_gs => [:lq0, :mm_lq_lsu_gs]
  port :mm_lq_lsu_ind => [:lq0, :mm_lq_lsu_ind]
  port :mm_lq_lsu_lbit => [:lq0, :mm_lq_lsu_lbit]
  port :mm_lq_lsu_lpidr => [:lq0, :mm_lq_lsu_lpidr]
  port [:lq0, :lq_mm_lsu_token] => :lq_mm_lsu_token
  port :mm_iu_hold_req => [:lq0, :mm_lq_hold_req]
  port :mm_iu_hold_done => [:lq0, :mm_lq_hold_done]
  port :mm_lq_t0_derat_pid => [:lq0, :mm_lq_pid_t0]
  port :mm_lq_t0_derat_mmucr0 => [:lq0, :mm_lq_mmucr0_t0]
  port :mm_lq_derat_mmucr1 => [:lq0, :mm_lq_mmucr1]
  port :mm_lq_derat_rel_val => [:lq0, :mm_lq_rel_val]
  port :mm_lq_derat_rel_data => [:lq0, :mm_lq_rel_data]
  port :mm_lq_derat_rel_emq => [:lq0, :mm_lq_rel_emq]
  port :mm_lq_derat_rel_itag => [:lq0, :mm_lq_itag]
  port :mm_xu_tlb_miss => [:lq0, :mm_lq_tlb_miss]
  port :mm_xu_tlb_inelig => [:lq0, :mm_lq_tlb_inelig]
  port :mm_xu_pt_fault => [:lq0, :mm_lq_pt_fault]
  port :mm_xu_lrat_miss => [:lq0, :mm_lq_lrat_miss]
  port :mm_tlb_multihit_err => [:lq0, :mm_lq_tlb_multihit]
  port :mm_tlb_par_err => [:lq0, :mm_lq_tlb_par_err]
  port :mm_lru_par_err => [:lq0, :mm_lq_lru_par_err]
  port :mm_lq_derat_snoop_coming => [:lq0, :mm_lq_snoop_coming]
  port :mm_lq_derat_snoop_val => [:lq0, :mm_lq_snoop_val]
  port :mm_lq_derat_snoop_attr => [:lq0, :mm_lq_snoop_attr]
  port :mm_lq_derat_snoop_vpn => [:lq0, :mm_lq_snoop_vpn]
  port [:lq0, :lq_mm_snoop_ack] => :lq_mm_derat_snoop_ack
  port [:lq0, :lq_mm_req] => :lq_mm_derat_req
  port [:lq0, :lq_mm_req_nonspec] => :lq_mm_derat_req_nonspec
  port [:lq0, :lq_mm_req_itag] => :lq_mm_derat_req_itag
  port [:lq0, :lq_mm_req_epn] => :lq_mm_derat_epn
  port [:lq0, :lq_mm_thdid] => :lq_mm_derat_thdid
  port [:lq0, :lq_mm_req_emq] => :lq_mm_derat_req_emq
  port [:lq0, :lq_mm_ttype] => :lq_mm_derat_ttype
  port [:lq0, :lq_mm_state] => :lq_mm_derat_state
  port [:lq0, :lq_mm_lpid] => :lq_mm_derat_lpid
  port [:lq0, :lq_mm_tid] => :lq_mm_derat_tid
  port [:lq0, :lq_mm_mmucr0_we] => :lq_mm_derat_mmucr0_we
  port [:lq0, :lq_mm_mmucr0] => :lq_mm_derat_mmucr0
  port [:lq0, :lq_mm_mmucr1_we] => :lq_mm_derat_mmucr1_we
  port [:lq0, :lq_mm_mmucr1] => :lq_mm_derat_mmucr1
  port [:lq0, :lq_mm_lmq_stq_empty] => :lq_mm_lmq_stq_empty
  port [:lq0, :lq_mm_perf_dtlb] => :lq_mm_perf_dtlb
  port [:lq0, :lq_xu_quiesce] => :lq_xu_quiesce
  port [:lq0, :lq_pc_ldq_quiesce] => :lq_pc_ldq_quiesce
  port [:lq0, :lq_pc_stq_quiesce] => :lq_pc_stq_quiesce
  port [:lq0, :lq_pc_pfetch_quiesce] => :lq_pc_pfetch_quiesce
  port :pc_lq_inj_dcachedir_ldp_parity => [:lq0, :pc_lq_inj_dcachedir_ldp_parity]
  port :pc_lq_inj_dcachedir_ldp_multihit => [:lq0, :pc_lq_inj_dcachedir_ldp_multihit]
  port :pc_lq_inj_dcachedir_stp_parity => [:lq0, :pc_lq_inj_dcachedir_stp_parity]
  port :pc_lq_inj_dcachedir_stp_multihit => [:lq0, :pc_lq_inj_dcachedir_stp_multihit]
  port :pc_lq_inj_dcache_parity => [:lq0, :pc_lq_inj_dcache_parity]
  port :pc_lq_inj_prefetcher_parity => [:lq0, :pc_lq_inj_prefetcher_parity]
  port :pc_lq_inj_relq_parity => [:lq0, :pc_lq_inj_relq_parity]
  port [:lq0, :lq_pc_err_derat_parity] => :lq_pc_err_derat_parity
  port [:lq0, :lq_pc_err_dir_ldp_parity] => :lq_pc_err_dcachedir_ldp_parity
  port [:lq0, :lq_pc_err_dir_stp_parity] => :lq_pc_err_dcachedir_stp_parity
  port [:lq0, :lq_pc_err_relq_parity] => :lq_pc_err_relq_parity
  port [:lq0, :lq_pc_err_dcache_parity] => :lq_pc_err_dcache_parity
  port [:lq0, :lq_pc_err_derat_multihit] => :lq_pc_err_derat_multihit
  port [:lq0, :lq_pc_err_dir_ldp_multihit] => :lq_pc_err_dcachedir_ldp_multihit
  port [:lq0, :lq_pc_err_dir_stp_multihit] => :lq_pc_err_dcachedir_stp_multihit
  port [:lq0, :lq_pc_err_invld_reld] => :lq_pc_err_invld_reld
  port [:lq0, :lq_pc_err_l2intrf_ecc] => :lq_pc_err_l2intrf_ecc
  port [:lq0, :lq_pc_err_l2intrf_ue] => :lq_pc_err_l2intrf_ue
  port [:lq0, :lq_pc_err_l2credit_overrun] => :lq_pc_err_l2credit_overrun
  port :pc_lq_ram_active => [:lq0, :pc_lq_ram_active]
  port [:lq0, :lq_pc_ram_data_val] => :lq_pc_ram_data_val
  port [:lq0, :lq_pc_ram_data] => :lq_pc_ram_data
  port [:lq0, :lq_pc_err_prefetcher_parity] => :lq_pc_err_prefetcher_parity
  port :pc_lq_trace_bus_enable => [:lq0, :pc_lq_trace_bus_enable]
  port :pc_lq_debug_mux1_ctrls => [:lq0, :pc_lq_debug_mux1_ctrls]
  port :pc_lq_debug_mux2_ctrls => [:lq0, :pc_lq_debug_mux2_ctrls]
  port :pc_lq_instr_trace_mode => [:lq0, :pc_lq_instr_trace_mode]
  port :pc_lq_instr_trace_tid => [:lq0, :pc_lq_instr_trace_tid]
  port :lq_debug_bus_in => [:lq0, :debug_bus_in]
  port :lq_coretrace_ctrls_in => [:lq0, :coretrace_ctrls_in]
  port [:lq0, :debug_bus_out] => :lq_debug_bus_out
  port [:lq0, :coretrace_ctrls_out] => :lq_coretrace_ctrls_out
  port :pc_lq_event_bus_enable => [:lq0, :pc_lq_event_bus_enable]
  port :pc_lq_event_count_mode => [:lq0, :pc_lq_event_count_mode]
  port :lq_event_bus_in => [:lq0, :event_bus_in]
  port [:lq0, :event_bus_out] => :lq_event_bus_out
  port :lq0_an_ac_coreid => [:lq0, :an_ac_coreid]
  port :an_ac_sync_ack => [:lq0, :an_ac_sync_ack]
  port :an_ac_stcx_complete => [:lq0, :an_ac_stcx_complete]
  port :an_ac_stcx_pass => [:lq0, :an_ac_stcx_pass]
  port :an_ac_icbi_ack => [:lq0, :an_ac_icbi_ack]
  port :an_ac_icbi_ack_thread => [:lq0, :an_ac_icbi_ack_thread]
  port :an_ac_back_inv => [:lq0, :an_ac_back_inv]
  port :an_ac_back_inv_addr => [:lq0, :an_ac_back_inv_addr]
  port :lq0_an_ac_back_inv_target_bit1 => [:lq0, :an_ac_back_inv_target_bit1]
  port :lq0_an_ac_back_inv_target_bit3 => [:lq0, :an_ac_back_inv_target_bit3]
  port :lq0_an_ac_back_inv_target_bit4 => [:lq0, :an_ac_back_inv_target_bit4]
  port :an_ac_flh2l2_gate => [:lq0, :an_ac_flh2l2_gate]
  port :an_ac_req_ld_pop => [:lq0, :an_ac_req_ld_pop]
  port :an_ac_req_st_pop => [:lq0, :an_ac_req_st_pop]
  port :an_ac_req_st_gather => [:lq0, :an_ac_req_st_gather]
  port :an_ac_reld_data_vld => [:lq0, :an_ac_reld_data_vld]
  port :an_ac_reld_core_tag => [:lq0, :an_ac_reld_core_tag]
  port :an_ac_reld_data => [:lq0, :an_ac_reld_data]
  port :an_ac_reld_qw => [:lq0, :an_ac_reld_qw]
  port :an_ac_reld_ecc_err => [:lq0, :an_ac_reld_ecc_err]
  port :an_ac_reld_ecc_err_ue => [:lq0, :an_ac_reld_ecc_err_ue]
  port :an_ac_reld_data_coming => [:lq0, :an_ac_reld_data_coming]
  port :an_ac_reld_ditc => [:lq0, :an_ac_reld_ditc]
  port :an_ac_reld_crit_qw => [:lq0, :an_ac_reld_crit_qw]
  port :an_ac_reld_l1_dump => [:lq0, :an_ac_reld_l1_dump]
  port :an_ac_req_spare_ctrl_a1 => [:lq0, :an_ac_req_spare_ctrl_a1]
  port [:lq0, :ac_an_req_pwr_token] => :ac_an_req_pwr_token
  port [:lq0, :ac_an_req] => :ac_an_req
  port [:lq0, :ac_an_req_ra] => :ac_an_req_ra
  port [:lq0, :ac_an_req_ttype] => :ac_an_req_ttype
  port [:lq0, :ac_an_req_thread] => :ac_an_req_thread
  port [:lq0, :ac_an_req_wimg_w] => :ac_an_req_wimg_w
  port [:lq0, :ac_an_req_wimg_i] => :ac_an_req_wimg_i
  port [:lq0, :ac_an_req_wimg_m] => :ac_an_req_wimg_m
  port [:lq0, :ac_an_req_wimg_g] => :ac_an_req_wimg_g
  port [:lq0, :ac_an_req_user_defined] => :ac_an_req_user_defined
  port [:lq0, :ac_an_req_spare_ctrl_a0] => :ac_an_req_spare_ctrl_a0
  port [:lq0, :ac_an_req_ld_core_tag] => :ac_an_req_ld_core_tag
  port [:lq0, :ac_an_req_ld_xfr_len] => :ac_an_req_ld_xfr_len
  port [:lq0, :ac_an_st_byte_enbl] => :ac_an_st_byte_enbl
  port [:lq0, :ac_an_st_data] => :ac_an_st_data
  port [:lq0, :ac_an_req_endian] => :ac_an_req_endian
  port [:lq0, :ac_an_st_data_pwr_token] => :ac_an_st_data_pwr_token
  port :clk => [:lq0, :clk]
  port :rst => [:lq0, :rst]
  port :pc_lq_init_reset => [:lq0, :pc_lq_init_reset]
  port :rp_lq_ccflush_dc => [:lq0, :pc_lq_ccflush_dc]
  port :rp_lq_gptr_sl_thold_3 => [:lq0, :pc_lq_gptr_sl_thold_3]
  port :rp_lq_time_sl_thold_3 => [:lq0, :pc_lq_time_sl_thold_3]
  port :rp_lq_repr_sl_thold_3 => [:lq0, :pc_lq_repr_sl_thold_3]
  port :lq0_pc_lq_bolt_sl_thold_3 => [:lq0, :pc_lq_bolt_sl_thold_3]
  port :rp_lq_abst_sl_thold_3 => [:lq0, :pc_lq_abst_sl_thold_3]
  port :rp_lq_abst_slp_sl_thold_3 => [:lq0, :pc_lq_abst_slp_sl_thold_3]
  port :rp_lq_func_sl_thold_3 => [:lq0, :pc_lq_func_sl_thold_3]
  port :rp_lq_func_slp_sl_thold_3 => [:lq0, :pc_lq_func_slp_sl_thold_3]
  port :rp_lq_cfg_sl_thold_3 => [:lq0, :pc_lq_cfg_sl_thold_3]
  port :rp_lq_cfg_slp_sl_thold_3 => [:lq0, :pc_lq_cfg_slp_sl_thold_3]
  port :rp_lq_regf_slp_sl_thold_3 => [:lq0, :pc_lq_regf_slp_sl_thold_3]
  port :rp_lq_func_nsl_thold_3 => [:lq0, :pc_lq_func_nsl_thold_3]
  port :rp_lq_func_slp_nsl_thold_3 => [:lq0, :pc_lq_func_slp_nsl_thold_3]
  port :rp_lq_ary_nsl_thold_3 => [:lq0, :pc_lq_ary_nsl_thold_3]
  port :rp_lq_ary_slp_nsl_thold_3 => [:lq0, :pc_lq_ary_slp_nsl_thold_3]
  port :rp_lq_sg_3 => [:lq0, :pc_lq_sg_3]
  port :rp_lq_fce_3 => [:lq0, :pc_lq_fce_3]
  port :lq0_pc_lq_abist_wl64_comp_ena => [:lq0, :pc_lq_abist_wl64_comp_ena]
  port :lq0_pc_lq_abist_g8t_wenb => [:lq0, :pc_lq_abist_g8t_wenb]
  port :lq0_pc_lq_abist_g8t1p_renb_0 => [:lq0, :pc_lq_abist_g8t1p_renb_0]
  port :lq0_pc_lq_abist_g8t_dcomp => [:lq0, :pc_lq_abist_g8t_dcomp]
  port :lq0_pc_lq_abist_g8t_bw_1 => [:lq0, :pc_lq_abist_g8t_bw_1]
  port :lq0_pc_lq_abist_g8t_bw_0 => [:lq0, :pc_lq_abist_g8t_bw_0]
  port :lq0_pc_lq_abist_di_0 => [:lq0, :pc_lq_abist_di_0]
  port :lq0_pc_lq_abist_waddr_0 => [:lq0, :pc_lq_abist_waddr_0]
  port :lq0_pc_lq_abist_ena_dc => [:lq0, :pc_lq_abist_ena_dc]
  port :lq0_pc_lq_abist_raw_dc_b => [:lq0, :pc_lq_abist_raw_dc_b]
  port :lq0_pc_lq_abist_g6t_bw => [:lq0, :pc_lq_abist_g6t_bw]
  port :lq0_pc_lq_abist_di_g6t_2r => [:lq0, :pc_lq_abist_di_g6t_2r]
  port :lq0_pc_lq_abist_wl256_comp_ena => [:lq0, :pc_lq_abist_wl256_comp_ena]
  port :lq0_pc_lq_abist_dcomp_g6t_2r => [:lq0, :pc_lq_abist_dcomp_g6t_2r]
  port :lq0_pc_lq_abist_raddr_0 => [:lq0, :pc_lq_abist_raddr_0]
  port :lq0_pc_lq_abist_g6t_r_wb => [:lq0, :pc_lq_abist_g6t_r_wb]
  port :lq0_pc_lq_bo_enable_3 => [:lq0, :pc_lq_bo_enable_3]
  port :lq0_pc_lq_bo_unload => [:lq0, :pc_lq_bo_unload]
  port :lq0_pc_lq_bo_repair => [:lq0, :pc_lq_bo_repair]
  port :lq0_pc_lq_bo_reset => [:lq0, :pc_lq_bo_reset]
  port :lq0_pc_lq_bo_shdata => [:lq0, :pc_lq_bo_shdata]
  port :lq0_pc_lq_bo_select => [:lq0, :pc_lq_bo_select]
  port :an_ac_lbist_ary_wrt_thru_dc => [:lq0, :an_ac_lbist_ary_wrt_thru_dc]
  port :an_ac_scan_dis_dc_b => [:lq0, :an_ac_scan_dis_dc_b]
  port :an_ac_scan_diag_dc => [:lq0, :an_ac_scan_diag_dc]
  port :an_ac_lbist_en_dc => [:lq0, :an_ac_lbist_en_dc]
  port :lq0_an_ac_atpg_en_dc => [:lq0, :an_ac_atpg_en_dc]
  port :lq0_an_ac_grffence_en_dc => [:lq0, :an_ac_grffence_en_dc]
  port :lq0_gptr_scan_in => [:lq0, :gptr_scan_in]
  port :lq0_abst_scan_in => [:lq0, :abst_scan_in]
  port :lq0_time_scan_in => [:lq0, :time_scan_in]
  port :lq0_repr_scan_in => [:lq0, :repr_scan_in]
  port :lq0_regf_scan_in => [:lq0, :regf_scan_in]
  port :lq0_ccfg_scan_in => [:lq0, :ccfg_scan_in]
  port :scan_in_lq => [:lq0, :func_scan_in]
  port [:lq0, :func_scan_out] => :scan_out_lq

  instance :mmu0, Mmq
  port :clk => [:mmu0, :clk]
  port :rst => [:mmu0, :rst]
  port :rp_mm_ccflush_dc => [:mmu0, :tc_ac_ccflush_dc]
  port :an_ac_scan_dis_dc_b => [:mmu0, :tc_ac_scan_dis_dc_b]
  port :an_ac_scan_diag_dc => [:mmu0, :tc_ac_scan_diag_dc]
  port :mmu0_tc_ac_lbist_en_dc => [:mmu0, :tc_ac_lbist_en_dc]
  port :rp_mm_gptr_sl_thold_3 => [:mmu0, :pc_mm_gptr_sl_thold_3]
  port :rp_mm_time_sl_thold_3 => [:mmu0, :pc_mm_time_sl_thold_3]
  port :rp_mm_repr_sl_thold_3 => [:mmu0, :pc_mm_repr_sl_thold_3]
  port :rp_mm_abst_sl_thold_3 => [:mmu0, :pc_mm_abst_sl_thold_3]
  port :rp_mm_abst_slp_sl_thold_3 => [:mmu0, :pc_mm_abst_slp_sl_thold_3]
  port :TEMP_rp_mm_func_sl_thold_3 => [:mmu0, :pc_mm_func_sl_thold_3]
  port :TEMP_rp_mm_func_slp_sl_thold_3 => [:mmu0, :pc_mm_func_slp_sl_thold_3]
  port :rp_mm_cfg_sl_thold_3 => [:mmu0, :pc_mm_cfg_sl_thold_3]
  port :rp_mm_cfg_slp_sl_thold_3 => [:mmu0, :pc_mm_cfg_slp_sl_thold_3]
  port :rp_mm_func_nsl_thold_3 => [:mmu0, :pc_mm_func_nsl_thold_3]
  port :rp_mm_func_slp_nsl_thold_3 => [:mmu0, :pc_mm_func_slp_nsl_thold_3]
  port :rp_mm_ary_nsl_thold_3 => [:mmu0, :pc_mm_ary_nsl_thold_3]
  port :rp_mm_ary_slp_nsl_thold_3 => [:mmu0, :pc_mm_ary_slp_nsl_thold_3]
  port :TEMP_rp_mm_sg_3 => [:mmu0, :pc_mm_sg_3]
  port :rp_mm_fce_3 => [:mmu0, :pc_mm_fce_3]
  port :mm_debug_bus_in => [:mmu0, :debug_bus_in]
  port [:mmu0, :debug_bus_out] => :mm_debug_bus_out
  port :mm_coretrace_ctrls_in => [:mmu0, :coretrace_ctrls_in]
  port [:mmu0, :coretrace_ctrls_out] => :mm_coretrace_ctrls_out
  port :pc_mm_debug_mux_ctrls => [:mmu0, :pc_mm_debug_mux1_ctrls]
  port :pc_mm_trace_bus_enable => [:mmu0, :pc_mm_trace_bus_enable]
  port :pc_mm_event_count_mode => [:mmu0, :pc_mm_event_count_mode]
  port :pc_mm_event_bus_enable => [:mmu0, :rp_mm_event_bus_enable_q]
  port :mm_event_bus_in => [:mmu0, :mm_event_bus_in]
  port [:mmu0, :mm_event_bus_out] => :mm_event_bus_out
  port :mmu0_pc_mm_abist_dcomp_g6t_2r => [:mmu0, :pc_mm_abist_dcomp_g6t_2r]
  port :mmu0_pc_mm_abist_di_0 => [:mmu0, :pc_mm_abist_di_0]
  port :mmu0_pc_mm_abist_di_g6t_2r => [:mmu0, :pc_mm_abist_di_g6t_2r]
  port :mmu0_pc_mm_abist_ena_dc => [:mmu0, :pc_mm_abist_ena_dc]
  port :mmu0_pc_mm_abist_g6t_r_wb => [:mmu0, :pc_mm_abist_g6t_r_wb]
  port :mmu0_pc_mm_abist_g8t1p_renb_0 => [:mmu0, :pc_mm_abist_g8t1p_renb_0]
  port :mmu0_pc_mm_abist_g8t_bw_0 => [:mmu0, :pc_mm_abist_g8t_bw_0]
  port :mmu0_pc_mm_abist_g8t_bw_1 => [:mmu0, :pc_mm_abist_g8t_bw_1]
  port :mmu0_pc_mm_abist_g8t_dcomp => [:mmu0, :pc_mm_abist_g8t_dcomp]
  port :mmu0_pc_mm_abist_g8t_wenb => [:mmu0, :pc_mm_abist_g8t_wenb]
  port :mmu0_pc_mm_abist_raddr_0 => [:mmu0, :pc_mm_abist_raddr_0]
  port :mmu0_pc_mm_abist_raw_dc_b => [:mmu0, :pc_mm_abist_raw_dc_b]
  port :mmu0_pc_mm_abist_waddr_0 => [:mmu0, :pc_mm_abist_waddr_0]
  port :mmu0_pc_mm_abist_wl128_comp_ena => [:mmu0, :pc_mm_abist_wl128_comp_ena]
  port :mmu0_pc_mm_bolt_sl_thold_3 => [:mmu0, :pc_mm_bolt_sl_thold_3]
  port :mmu0_pc_mm_bo_enable_3 => [:mmu0, :pc_mm_bo_enable_3]
  port :mmu0_pc_mm_bo_reset => [:mmu0, :pc_mm_bo_reset]
  port :mmu0_pc_mm_bo_unload => [:mmu0, :pc_mm_bo_unload]
  port :mmu0_pc_mm_bo_repair => [:mmu0, :pc_mm_bo_repair]
  port :mmu0_pc_mm_bo_shdata => [:mmu0, :pc_mm_bo_shdata]
  port :mmu0_pc_mm_bo_select => [:mmu0, :pc_mm_bo_select]
  port :iu_mm_ierat_req => [:mmu0, :iu_mm_ierat_req]
  port :iu_mm_ierat_epn => [:mmu0, :iu_mm_ierat_epn]
  port :iu_mm_ierat_thdid => [:mmu0, :iu_mm_ierat_thdid]
  port :iu_mm_ierat_state => [:mmu0, :iu_mm_ierat_state]
  port :iu_mm_ierat_tid => [:mmu0, :iu_mm_ierat_tid]
  port :iu_mm_ierat_req_nonspec => [:mmu0, :iu_mm_ierat_req_nonspec]
  port :mmu0_iu_mm_ierat_flush => [:mmu0, :iu_mm_ierat_flush]
  port [:mmu0, :mm_iu_ierat_rel_val] => :mm_iu_ierat_rel_val
  port [:mmu0, :mm_iu_ierat_rel_data] => :mm_iu_ierat_rel_data
  port [:mmu0, :mm_iu_ierat_snoop_coming] => :mm_iu_ierat_snoop_coming
  port [:mmu0, :mm_iu_ierat_snoop_val] => :mm_iu_ierat_snoop_val
  port [:mmu0, :mm_iu_ierat_snoop_attr] => :mm_iu_ierat_snoop_attr
  port [:mmu0, :mm_iu_ierat_snoop_vpn] => :mm_iu_ierat_snoop_vpn
  port :iu_mm_ierat_snoop_ack => [:mmu0, :iu_mm_ierat_snoop_ack]
  port [:mmu0, :mm_iu_t0_ierat_pid] => :mm_iu_t0_ierat_pid
  port [:mmu0, :mm_iu_t0_ierat_mmucr0] => :mm_iu_t0_ierat_mmucr0
  port :iu_mm_ierat_mmucr0 => [:mmu0, :iu_mm_ierat_mmucr0]
  port :iu_mm_ierat_mmucr0_we => [:mmu0, :iu_mm_ierat_mmucr0_we]
  port [:mmu0, :mm_iu_ierat_mmucr1] => :mm_iu_ierat_mmucr1
  port [:mmu0, :mm_iu_tlbwe_binv] => :mm_iu_tlbwe_binv
  port :iu_mm_ierat_mmucr1 => [:mmu0, :iu_mm_ierat_mmucr1]
  port :iu_mm_ierat_mmucr1_we => [:mmu0, :iu_mm_ierat_mmucr1_we]
  port :lq_mm_derat_req => [:mmu0, :xu_mm_derat_req]
  port :lq_mm_derat_epn => [:mmu0, :xu_mm_derat_epn]
  port :lq_mm_derat_thdid => [:mmu0, :xu_mm_derat_thdid]
  port :lq_mm_derat_ttype => [:mmu0, :xu_mm_derat_ttype]
  port :lq_mm_derat_state => [:mmu0, :xu_mm_derat_state]
  port :lq_mm_derat_lpid => [:mmu0, :xu_mm_derat_lpid]
  port :lq_mm_derat_tid => [:mmu0, :xu_mm_derat_tid]
  port :lq_mm_derat_req_nonspec => [:mmu0, :lq_mm_derat_req_nonspec]
  port :lq_mm_derat_req_itag => [:mmu0, :lq_mm_derat_req_itag]
  port :lq_mm_derat_req_emq => [:mmu0, :lq_mm_derat_req_emq]
  port [:mmu0, :mm_xu_derat_rel_val] => :mm_lq_derat_rel_val
  port [:mmu0, :mm_xu_derat_rel_data] => :mm_lq_derat_rel_data
  port [:mmu0, :mm_xu_derat_rel_itag] => :mm_lq_derat_rel_itag
  port [:mmu0, :mm_xu_derat_rel_emq] => :mm_lq_derat_rel_emq
  port [:mmu0, :mm_xu_derat_snoop_coming] => :mm_lq_derat_snoop_coming
  port [:mmu0, :mm_xu_derat_snoop_val] => :mm_lq_derat_snoop_val
  port [:mmu0, :mm_xu_derat_snoop_attr] => :mm_lq_derat_snoop_attr
  port [:mmu0, :mm_xu_derat_snoop_vpn] => :mm_lq_derat_snoop_vpn
  port :lq_mm_derat_snoop_ack => [:mmu0, :xu_mm_derat_snoop_ack]
  port [:mmu0, :mm_xu_t0_derat_pid] => :mm_lq_t0_derat_pid
  port [:mmu0, :mm_xu_t0_derat_mmucr0] => :mm_lq_t0_derat_mmucr0
  port :lq_mm_derat_mmucr0 => [:mmu0, :xu_mm_derat_mmucr0]
  port :lq_mm_derat_mmucr0_we => [:mmu0, :xu_mm_derat_mmucr0_we]
  port [:mmu0, :mm_xu_derat_mmucr1] => :mm_lq_derat_mmucr1
  port :lq_mm_derat_mmucr1 => [:mmu0, :xu_mm_derat_mmucr1]
  port :lq_mm_derat_mmucr1_we => [:mmu0, :xu_mm_derat_mmucr1_we]
  port :xu_mm_val => [:mmu0, :xu_mm_rf1_val]
  port :xu_mm_is_tlbre => [:mmu0, :xu_mm_rf1_is_tlbre]
  port :xu_mm_is_tlbwe => [:mmu0, :xu_mm_rf1_is_tlbwe]
  port :xu_mm_is_tlbsx => [:mmu0, :xu_mm_rf1_is_tlbsx]
  port :xu_mm_is_tlbsxr => [:mmu0, :xu_mm_rf1_is_tlbsxr]
  port :xu_mm_is_tlbsrx => [:mmu0, :xu_mm_rf1_is_tlbsrx]
  port :xu_mm_is_tlbivax => [:mmu0, :xu_mm_rf1_is_tlbivax]
  port :xu_mm_is_tlbilx => [:mmu0, :xu_mm_rf1_is_tlbilx]
  port :xu_iu_is_erativax => [:mmu0, :xu_mm_rf1_is_erativax]
  port :xu_iu_is_eratilx => [:mmu0, :xu_mm_rf1_is_eratilx]
  port :cp_is_isync => [:mmu0, :xu_mm_ex1_is_isync]
  port :cp_is_csync => [:mmu0, :xu_mm_ex1_is_csync]
  port :xu_iu_t => [:mmu0, :xu_mm_rf1_t]
  port :xu_iu_rs_is => [:mmu0, :xu_mm_ex1_rs_is]
  port :xu_mm_rb => [:mmu0, :xu_mm_ex2_eff_addr]
  port :spr_msr_gs => [:mmu0, :xu_mm_msr_gs]
  port :spr_msr_pr => [:mmu0, :xu_mm_msr_pr]
  port :spr_msr_is => [:mmu0, :xu_mm_msr_is]
  port :spr_msr_ds => [:mmu0, :xu_mm_msr_ds]
  port :spr_msr_cm => [:mmu0, :xu_mm_msr_cm]
  port :xu_mm_spr_epcr_dmiuh => [:mmu0, :xu_mm_spr_epcr_dmiuh]
  port :spr_epcr_dgtmi => [:mmu0, :xu_mm_spr_epcr_dgtmi]
  port :spr_ccr2_notlb => [:mmu0, :xu_mm_hid_mmu_mode]
  port :spr_xucr4_mmu_mchk => [:mmu0, :xu_mm_xucr4_mmu_mchk]
  port :lq_mm_lmq_stq_empty => [:mmu0, :xu_mm_lmq_stq_empty]
  port :iu_mm_lmq_empty => [:mmu0, :iu_mm_lmq_empty]
  port :cp_flush => [:mmu0, :xu_rf1_flush]
  port :cp_flush => [:mmu0, :xu_ex1_flush]
  port :cp_flush => [:mmu0, :xu_ex2_flush]
  port :cp_flush => [:mmu0, :xu_ex3_flush]
  port :cp_flush => [:mmu0, :xu_ex4_flush]
  port :cp_flush => [:mmu0, :xu_ex5_flush]
  port :cp_flush => [:mmu0, :xu_mm_ex4_flush]
  port :cp_flush => [:mmu0, :xu_mm_ex5_flush]
  port :mmu0_xu_mm_ierat_miss => [:mmu0, :xu_mm_ierat_miss]
  port :mmu0_xu_mm_ierat_flush => [:mmu0, :xu_mm_ierat_flush]
  port :lq_mm_perf_dtlb => [:mmu0, :lq_mm_perf_dtlb]
  port :iu_mm_perf_itlb => [:mmu0, :iu_mm_perf_itlb]
  port [:mmu0, :mm_xu_cr0_eq] => :mm_xu_cr0_eq
  port [:mmu0, :mm_xu_cr0_eq_valid] => :mm_xu_cr0_eq_valid
  port [:mmu0, :mm_xu_tlb_miss] => :mm_xu_tlb_miss
  port [:mmu0, :mm_xu_lrat_miss] => :mm_xu_lrat_miss
  port [:mmu0, :mm_xu_tlb_inelig] => :mm_xu_tlb_inelig
  port [:mmu0, :mm_xu_pt_fault] => :mm_xu_pt_fault
  port [:mmu0, :mm_xu_hv_priv] => :mm_xu_hv_priv
  port [:mmu0, :mm_xu_illeg_instr] => :mm_xu_illeg_instr
  port [:mmu0, :mm_xu_tlb_multihit_err] => :mm_tlb_multihit_err
  port [:mmu0, :mm_xu_tlb_par_err] => :mm_tlb_par_err
  port [:mmu0, :mm_xu_lru_par_err] => :mm_lru_par_err
  port [:mmu0, :mm_xu_local_snoop_reject] => :mm_iu_local_snoop_reject
  port [:mmu0, :mm_xu_ord_tlb_multihit] => :mm_xu_ord_tlb_multihit
  port [:mmu0, :mm_xu_ord_tlb_par_err] => :mm_xu_ord_tlb_par_err
  port [:mmu0, :mm_xu_ord_lru_par_err] => :mm_xu_ord_lru_par_err
  port [:mmu0, :mm_xu_tlb_miss_ored] => :mm_xu_tlb_miss_ored
  port [:mmu0, :mm_xu_lrat_miss_ored] => :mm_xu_lrat_miss_ored
  port [:mmu0, :mm_xu_tlb_inelig_ored] => :mm_xu_tlb_inelig_ored
  port [:mmu0, :mm_xu_pt_fault_ored] => :mm_xu_pt_fault_ored
  port [:mmu0, :mm_xu_hv_priv_ored] => :mm_xu_hv_priv_ored
  port [:mmu0, :mm_xu_illeg_instr_ored] => :mm_xu_illeg_instr_ored
  port [:mmu0, :mm_xu_cr0_eq_ored] => :mm_xu_cr0_eq_ored
  port [:mmu0, :mm_xu_cr0_eq_valid_ored] => :mm_xu_cr0_eq_valid_ored
  port [:mmu0, :mm_pc_tlb_multihit_err_ored] => :mm_pc_tlb_multihit_err_ored
  port [:mmu0, :mm_pc_tlb_par_err_ored] => :mm_pc_tlb_par_err_ored
  port [:mmu0, :mm_pc_lru_par_err_ored] => :mm_pc_lru_par_err_ored
  port [:mmu0, :mm_pc_local_snoop_reject_ored] => :mm_pc_local_snoop_reject_ored
  port :xu_mm_itag => [:mmu0, :xu_mm_rf1_itag]
  port [:mmu0, :mm_xu_ord_n_flush_req] => :mm_xu_ord_n_flush_req
  port [:mmu0, :mm_xu_ord_np1_flush_req] => :mm_xu_ord_np1_flush_req
  port [:mmu0, :mm_xu_ord_read_done] => :mm_xu_ord_read_done
  port [:mmu0, :mm_xu_ord_write_done] => :mm_xu_ord_write_done
  port [:mmu0, :mm_xu_ord_n_flush_req_ored] => :mm_xu_ord_n_flush_req_ored
  port [:mmu0, :mm_xu_ord_np1_flush_req_ored] => :mm_xu_ord_np1_flush_req_ored
  port [:mmu0, :mm_xu_ord_read_done_ored] => :mm_xu_ord_read_done_ored
  port [:mmu0, :mm_xu_ord_write_done_ored] => :mm_xu_ord_write_done_ored
  port [:mmu0, :mm_xu_itag] => :mm_xu_itag
  port :iu_mm_hold_ack => [:mmu0, :iu_mm_hold_ack]
  port [:mmu0, :mm_iu_hold_req] => :mm_iu_hold_req
  port [:mmu0, :mm_iu_hold_done] => :mm_iu_hold_done
  port [:mmu0, :mm_iu_flush_req] => :mm_iu_flush_req
  port :iu_mm_bus_snoop_hold_ack => [:mmu0, :iu_mm_bus_snoop_hold_ack]
  port [:mmu0, :mm_iu_bus_snoop_hold_req] => :mm_iu_bus_snoop_hold_req
  port [:mmu0, :mm_iu_bus_snoop_hold_done] => :mm_iu_bus_snoop_hold_done
  port [:mmu0, :mm_iu_tlbi_complete] => :mm_iu_tlbi_complete
  port [:mmu0, :mm_xu_quiesce] => :mm_xu_quiesce
  port [:mmu0, :mm_pc_tlb_req_quiesce] => :mm_pc_tlb_req_quiesce
  port [:mmu0, :mm_pc_tlb_ctl_quiesce] => :mm_pc_tlb_ctl_quiesce
  port [:mmu0, :mm_pc_htw_quiesce] => :mm_pc_htw_quiesce
  port [:mmu0, :mm_pc_inval_quiesce] => :mm_pc_inval_quiesce
  port :cp_mm_except_taken_t0 => [:mmu0, :cp_mm_except_taken_t0]
  port [:mmu0, :mm_xu_lsu_req] => :mm_lq_lsu_req
  port [:mmu0, :mm_xu_lsu_ttype] => :mm_lq_lsu_ttype
  port [:mmu0, :mm_xu_lsu_wimge] => :mm_lq_lsu_wimge
  port [:mmu0, :mm_xu_lsu_u] => :mm_lq_lsu_u
  port [:mmu0, :mm_xu_lsu_addr] => :mm_lq_lsu_addr
  port [:mmu0, :mm_xu_lsu_lpid] => :mm_lq_lsu_lpid
  port [:mmu0, :mm_xu_lsu_lpidr] => :mm_lq_lsu_lpidr
  port [:mmu0, :mm_xu_lsu_gs] => :mm_lq_lsu_gs
  port [:mmu0, :mm_xu_lsu_ind] => :mm_lq_lsu_ind
  port [:mmu0, :mm_xu_lsu_lbit] => :mm_lq_lsu_lbit
  port :lq_mm_lsu_token => [:mmu0, :xu_mm_lsu_token]
  port :mm_slowspr_val_in => [:mmu0, :slowspr_val_in]
  port :mm_slowspr_rw_in => [:mmu0, :slowspr_rw_in]
  port :mm_slowspr_etid_in => [:mmu0, :slowspr_etid_in]
  port :mm_slowspr_addr_in => [:mmu0, :slowspr_addr_in]
  port :mm_slowspr_data_in => [:mmu0, :slowspr_data_in]
  port :mm_slowspr_done_in => [:mmu0, :slowspr_done_in]
  port [:mmu0, :slowspr_val_out] => :mm_slowspr_val_out
  port [:mmu0, :slowspr_rw_out] => :mm_slowspr_rw_out
  port [:mmu0, :slowspr_etid_out] => :mm_slowspr_etid_out
  port [:mmu0, :slowspr_addr_out] => :mm_slowspr_addr_out
  port [:mmu0, :slowspr_data_out] => :mm_slowspr_data_out
  port [:mmu0, :slowspr_done_out] => :mm_slowspr_done_out
  port :mmu0_gptr_scan_in => [:mmu0, :gptr_scan_in]
  port :mmu0_time_scan_in => [:mmu0, :time_scan_in]
  port :mmu0_repr_scan_in => [:mmu0, :repr_scan_in]
  port :mmu0_abst_scan_in => [:mmu0, :abst_scan_in]
  port :mmu0_func_scan_in => [:mmu0, :func_scan_in]
  port :mmu0_bcfg_scan_in => [:mmu0, :bcfg_scan_in]
  port :mmu0_ccfg_scan_in => [:mmu0, :ccfg_scan_in]
  port :mmu0_dcfg_scan_in => [:mmu0, :dcfg_scan_in]
  port :ac_an_power_managed_int => [:mmu0, :ac_an_power_managed_imm]
  port :an_ac_lbist_ary_wrt_thru_dc => [:mmu0, :an_ac_lbist_ary_wrt_thru_dc]
  port :an_ac_back_inv => [:mmu0, :an_ac_back_inv]
  port :mmu0_an_ac_back_inv_target => [:mmu0, :an_ac_back_inv_target]
  port :an_ac_back_inv_addr => [:mmu0, :an_ac_back_inv_addr]
  port :an_ac_back_inv_local => [:mmu0, :an_ac_back_inv_local]
  port :an_ac_back_inv_lbit => [:mmu0, :an_ac_back_inv_lbit]
  port :an_ac_back_inv_gs => [:mmu0, :an_ac_back_inv_gs]
  port :an_ac_back_inv_ind => [:mmu0, :an_ac_back_inv_ind]
  port :an_ac_back_inv_lpar_id => [:mmu0, :an_ac_back_inv_lpar_id]
  port [:mmu0, :ac_an_back_inv_reject] => :ac_an_back_inv_reject
  port [:mmu0, :ac_an_lpar_id] => :ac_an_lpar_id
  port :an_ac_reld_core_tag => [:mmu0, :an_ac_reld_core_tag]
  port :an_ac_reld_data => [:mmu0, :an_ac_reld_data]
  port :an_ac_reld_data_vld => [:mmu0, :an_ac_reld_data_vld]
  port :an_ac_reld_ecc_err => [:mmu0, :an_ac_reld_ecc_err]
  port :an_ac_reld_ecc_err_ue => [:mmu0, :an_ac_reld_ecc_err_ue]
  port :an_ac_reld_qw => [:mmu0, :an_ac_reld_qw]
  port :an_ac_reld_ditc => [:mmu0, :an_ac_reld_ditc]
  port :an_ac_reld_crit_qw => [:mmu0, :an_ac_reld_crit_qw]

  instance :fupc, CFuPc
  port :clk => [:fupc, :clk]
  port :rst => [:fupc, :rst]
  port :fu_debug_bus_in => [:fupc, :fu_debug_bus_in]
  port [:fupc, :fu_debug_bus_out] => :fu_debug_bus_out
  port :fu_coretrace_ctrls_in => [:fupc, :fu_coretrace_ctrls_in]
  port [:fupc, :fu_coretrace_ctrls_out] => :fu_coretrace_ctrls_out
  port :fu_event_bus_in => [:fupc, :fu_event_bus_in]
  port [:fupc, :fu_event_bus_out] => :fu_event_bus_out
  port :pc_debug_bus_in => [:fupc, :pc_debug_bus_in]
  port [:fupc, :pc_debug_bus_out] => :pc_debug_bus_out
  port :pc_coretrace_ctrls_in => [:fupc, :pc_coretrace_ctrls_in]
  port [:fupc, :pc_coretrace_ctrls_out] => :pc_coretrace_ctrls_out
  port :fupc_fu_gptr_scan_in => [:fupc, :fu_gptr_scan_in]
  port :fupc_fu_time_scan_in => [:fupc, :fu_time_scan_in]
  port :fupc_fu_repr_scan_in => [:fupc, :fu_repr_scan_in]
  port :fupc_fu_bcfg_scan_in => [:fupc, :fu_bcfg_scan_in]
  port :fupc_fu_ccfg_scan_in => [:fupc, :fu_ccfg_scan_in]
  port :fupc_fu_dcfg_scan_in => [:fupc, :fu_dcfg_scan_in]
  port :fupc_fu_func_scan_in => [:fupc, :fu_func_scan_in]
  port :fupc_fu_abst_scan_in => [:fupc, :fu_abst_scan_in]
  port :fupc_pc_gptr_scan_in => [:fupc, :pc_gptr_scan_in]
  port :fupc_pc_ccfg_scan_in => [:fupc, :pc_ccfg_scan_in]
  port :fupc_pc_bcfg_scan_in => [:fupc, :pc_bcfg_scan_in]
  port :fupc_pc_dcfg_scan_in => [:fupc, :pc_dcfg_scan_in]
  port :fupc_pc_func_scan_in => [:fupc, :pc_func_scan_in]
  port :cp_flush => [:fupc, :cp_flush]
  port :fu_slowspr_addr_in => [:fupc, :fu_slowspr_addr_in]
  port :fu_slowspr_data_in => [:fupc, :fu_slowspr_data_in]
  port :fu_slowspr_done_in => [:fupc, :fu_slowspr_done_in]
  port :fu_slowspr_etid_in => [:fupc, :fu_slowspr_etid_in]
  port :fu_slowspr_rw_in => [:fupc, :fu_slowspr_rw_in]
  port :fu_slowspr_val_in => [:fupc, :fu_slowspr_val_in]
  port [:fupc, :fu_slowspr_addr_out] => :fu_slowspr_addr_out
  port [:fupc, :fu_slowspr_data_out] => :fu_slowspr_data_out
  port [:fupc, :fu_slowspr_done_out] => :fu_slowspr_done_out
  port [:fupc, :fu_slowspr_etid_out] => :fu_slowspr_etid_out
  port [:fupc, :fu_slowspr_rw_out] => :fu_slowspr_rw_out
  port [:fupc, :fu_slowspr_val_out] => :fu_slowspr_val_out
  port :pc_slowspr_addr_in => [:fupc, :pc_slowspr_addr_in]
  port :pc_slowspr_data_in => [:fupc, :pc_slowspr_data_in]
  port :pc_slowspr_done_in => [:fupc, :pc_slowspr_done_in]
  port :pc_slowspr_etid_in => [:fupc, :pc_slowspr_etid_in]
  port :pc_slowspr_rw_in => [:fupc, :pc_slowspr_rw_in]
  port :pc_slowspr_val_in => [:fupc, :pc_slowspr_val_in]
  port [:fupc, :pc_slowspr_addr_out] => :pc_slowspr_addr_out
  port [:fupc, :pc_slowspr_data_out] => :pc_slowspr_data_out
  port [:fupc, :pc_slowspr_done_out] => :pc_slowspr_done_out
  port [:fupc, :pc_slowspr_etid_out] => :pc_slowspr_etid_out
  port [:fupc, :pc_slowspr_rw_out] => :pc_slowspr_rw_out
  port [:fupc, :pc_slowspr_val_out] => :pc_slowspr_val_out
  port :cp_t0_next_itag => [:fupc, :cp_t0_next_itag]
  port :cp_t1_next_itag => [:fupc, :cp_t1_next_itag]
  port :cp_axu_i0_t1_v => [:fupc, :cp_axu_i0_t1_v]
  port :cp_axu_t0_i0_t1_t => [:fupc, :cp_axu_i0_t0_t1_t]
  port :cp_axu_t0_i0_t1_p => [:fupc, :cp_axu_i0_t0_t1_p]
  port :cp_axu_t1_i0_t1_t => [:fupc, :cp_axu_i0_t1_t1_t]
  port :cp_axu_t1_i0_t1_p => [:fupc, :cp_axu_i0_t1_t1_p]
  port :cp_axu_i1_t1_v => [:fupc, :cp_axu_i1_t1_v]
  port :cp_axu_t0_i1_t1_t => [:fupc, :cp_axu_i1_t0_t1_t]
  port :cp_axu_t0_i1_t1_p => [:fupc, :cp_axu_i1_t0_t1_p]
  port :cp_axu_t1_i1_t1_t => [:fupc, :cp_axu_i1_t1_t1_t]
  port :cp_axu_t1_i1_t1_p => [:fupc, :cp_axu_i1_t1_t1_p]
  port :cp_t0_flush_itag => [:fupc, :iu_xx_t0_zap_itag]
  port :cp_t1_flush_itag => [:fupc, :iu_xx_t1_zap_itag]
  port [:fupc, :axu0_iu_async_fex] => :axu0_iu_async_fex
  port [:fupc, :axu0_iu_perf_events] => :axu0_iu_perf_events
  port [:fupc, :axu0_iu_exception] => :axu0_iu_exception
  port [:fupc, :axu0_iu_exception_val] => :axu0_iu_exception_val
  port [:fupc, :axu0_iu_execute_vld] => :axu0_iu_execute_vld
  port [:fupc, :axu0_iu_flush2ucode] => :axu0_iu_flush2ucode
  port [:fupc, :axu0_iu_flush2ucode_type] => :axu0_iu_flush2ucode_type
  port [:fupc, :axu0_iu_itag] => :axu0_iu_itag
  port [:fupc, :axu0_iu_n_flush] => :axu0_iu_n_flush
  port [:fupc, :axu0_iu_n_np1_flush] => :axu0_iu_n_np1_flush
  port [:fupc, :axu0_iu_np1_flush] => :axu0_iu_np1_flush
  port [:fupc, :axu1_iu_perf_events] => :axu1_iu_perf_events
  port [:fupc, :axu1_iu_exception] => :axu1_iu_exception
  port [:fupc, :axu1_iu_exception_val] => :axu1_iu_exception_val
  port [:fupc, :axu1_iu_execute_vld] => :axu1_iu_execute_vld
  port [:fupc, :axu1_iu_flush2ucode] => :axu1_iu_flush2ucode
  port [:fupc, :axu1_iu_flush2ucode_type] => :axu1_iu_flush2ucode_type
  port [:fupc, :axu1_iu_itag] => :axu1_iu_itag
  port [:fupc, :axu1_iu_n_flush] => :axu1_iu_n_flush
  port [:fupc, :axu1_iu_np1_flush] => :axu1_iu_np1_flush
  port :xu_axu_lq_ex4_addr => [:fupc, :lq_fu_ex4_eff_addr]
  port :xu_axu_lq_ex5_le => [:fupc, :lq_fu_ex5_load_le]
  port :xu_axu_lq_ex5_wd => [:fupc, :lq_fu_ex5_load_data]
  port :xu_axu_lq_ex5_wa => [:fupc, :lq_fu_ex5_load_tag]
  port :xu_axu_lq_ex5_we => [:fupc, :lq_fu_ex5_load_val]
  port :xu_axu_lq_ex5_abort => [:fupc, :lq_fu_ex5_abort]
  port :xu_axu_lq_rel_we => [:fupc, :lq_gpr_rel_we]
  port :xu_axu_lq_rel_le => [:fupc, :lq_gpr_rel_le]
  port :xu_axu_lq_rel_wa => [:fupc, :lq_gpr_rel_wa]
  port :fupc_lq_gpr_rel_wd => [:fupc, :lq_gpr_rel_wd]
  port :lq_rv_itag0 => [:fupc, :lq_rv_itag0]
  port :lq_rv_itag0_vld => [:fupc, :lq_rv_itag0_vld]
  port :lq_rv_itag0_spec => [:fupc, :lq_rv_itag0_spec]
  port :lq_rv_itag1_restart => [:fupc, :lq_rv_itag1_restart]
  port [:fupc, :fu_lq_ex2_store_data_val] => :axu_xu_lq_ex_stq_val
  port [:fupc, :fu_lq_ex2_store_itag] => :axu_xu_lq_ex_stq_itag
  port [:fupc, :fu_lq_ex3_store_data] => :axu_xu_lq_exp1_stq_data
  port [:fupc, :fu_lq_ex3_sto_parity_err] => :axu_xu_lq_exp1_sto_parity_err
  port [:fupc, :fu_lq_ex3_abort] => :fu_lq_ex3_abort
  port :rv_axu0_vld => [:fupc, :rv_axu0_vld]
  port :rv_axu0_ex0_instr => [:fupc, :rv_axu0_ex0_instr]
  port :rv_axu0_ex0_itag => [:fupc, :rv_axu0_ex0_itag]
  port :rv_axu0_ex0_ucode => [:fupc, :rv_axu0_ex0_ucode]
  port :rv_axu0_ex0_t1_v => [:fupc, :rv_axu0_ex0_t1_v]
  port :rv_axu0_ex0_t1_p => [:fupc, :rv_axu0_ex0_t1_p]
  port :rv_axu0_ex0_t2_p => [:fupc, :rv_axu0_ex0_t2_p]
  port :rv_axu0_ex0_t3_p => [:fupc, :rv_axu0_ex0_t3_p]
  port :rv_axu0_s1_v => [:fupc, :rv_axu0_s1_v]
  port :rv_axu0_s1_p => [:fupc, :rv_axu0_s1_p]
  port :rv_axu0_s1_t => [:fupc, :rv_axu0_s1_t]
  port :rv_axu0_s2_v => [:fupc, :rv_axu0_s2_v]
  port :rv_axu0_s2_p => [:fupc, :rv_axu0_s2_p]
  port :rv_axu0_s2_t => [:fupc, :rv_axu0_s2_t]
  port :rv_axu0_s3_v => [:fupc, :rv_axu0_s3_v]
  port :rv_axu0_s3_p => [:fupc, :rv_axu0_s3_p]
  port :rv_axu0_s3_t => [:fupc, :rv_axu0_s3_t]
  port [:fupc, :axu0_rv_ex2_s1_abort] => :axu0_rv_ex2_s1_abort
  port [:fupc, :axu0_rv_ex2_s2_abort] => :axu0_rv_ex2_s2_abort
  port [:fupc, :axu0_rv_ex2_s3_abort] => :axu0_rv_ex2_s3_abort
  port [:fupc, :axu0_rv_itag] => :axu0_rv_itag
  port [:fupc, :axu0_rv_itag_vld] => :axu0_rv_itag_vld
  port [:fupc, :axu0_rv_itag_abort] => :axu0_rv_itag_abort
  port [:fupc, :axu0_rv_ord_complete] => :axu0_rv_ord_complete
  port [:fupc, :axu0_rv_hold_all] => :axu0_rv_hold_all
  port [:fupc, :axu1_rv_itag] => :axu1_rv_itag
  port [:fupc, :axu1_rv_itag_vld] => :axu1_rv_itag_vld
  port [:fupc, :axu1_rv_itag_abort] => :axu1_rv_itag_abort
  port [:fupc, :axu1_rv_hold_all] => :axu1_rv_hold_all
  port :fupc_pc_fu_abist_di_0 => [:fupc, :pc_fu_abist_di_0]
  port :fupc_pc_fu_abist_di_1 => [:fupc, :pc_fu_abist_di_1]
  port :fupc_pc_fu_abist_ena_dc => [:fupc, :pc_fu_abist_ena_dc]
  port :fupc_pc_fu_abist_grf_renb_0 => [:fupc, :pc_fu_abist_grf_renb_0]
  port :fupc_pc_fu_abist_grf_renb_1 => [:fupc, :pc_fu_abist_grf_renb_1]
  port :fupc_pc_fu_abist_grf_wenb_0 => [:fupc, :pc_fu_abist_grf_wenb_0]
  port :fupc_pc_fu_abist_grf_wenb_1 => [:fupc, :pc_fu_abist_grf_wenb_1]
  port :fupc_pc_fu_abist_raddr_0 => [:fupc, :pc_fu_abist_raddr_0]
  port :fupc_pc_fu_abist_raddr_1 => [:fupc, :pc_fu_abist_raddr_1]
  port :fupc_pc_fu_abist_raw_dc_b => [:fupc, :pc_fu_abist_raw_dc_b]
  port :fupc_pc_fu_abist_waddr_0 => [:fupc, :pc_fu_abist_waddr_0]
  port :fupc_pc_fu_abist_waddr_1 => [:fupc, :pc_fu_abist_waddr_1]
  port :fupc_pc_fu_abist_wl144_comp_ena => [:fupc, :pc_fu_abist_wl144_comp_ena]
  port :spr_msr_fe0 => [:fupc, :xu_fu_msr_fe0]
  port :spr_msr_fe1 => [:fupc, :xu_fu_msr_fe1]
  port :spr_msr_fp => [:fupc, :xu_fu_msr_fp]
  port :spr_msr_gs => [:fupc, :xu_fu_msr_gs]
  port :spr_msr_pr => [:fupc, :xu_fu_msr_pr]
  port [:fupc, :axu0_cr_w4e] => :axu0_cr_w4e
  port [:fupc, :axu0_cr_w4a] => :axu0_cr_w4a
  port [:fupc, :axu0_cr_w4d] => :axu0_cr_w4d
  port :an_ac_scom_sat_id => [:fupc, :an_ac_scom_sat_id]
  port :rp_pc_scom_dch_q => [:fupc, :an_ac_scom_dch]
  port :rp_pc_scom_cch_q => [:fupc, :an_ac_scom_cch]
  port [:fupc, :ac_an_scom_dch] => :pc_rp_scom_dch
  port [:fupc, :ac_an_scom_cch] => :pc_rp_scom_cch
  port [:fupc, :ac_an_special_attn] => :pc_rp_special_attn
  port [:fupc, :ac_an_checkstop] => :pc_rp_checkstop
  port [:fupc, :ac_an_local_checkstop] => :pc_rp_local_checkstop
  port [:fupc, :ac_an_recov_err] => :pc_rp_recov_err
  port [:fupc, :ac_an_trace_error] => :pc_rp_trace_error
  port [:fupc, :ac_an_livelock_active] => :pc_rp_livelock_active
  port :rp_pc_checkstop_q => [:fupc, :an_ac_checkstop]
  port :iu_pc_err_attention_instr => [:fupc, :iu_pc_err_attention_instr]
  port :iu_pc_err_icache_parity => [:fupc, :iu_pc_err_icache_parity]
  port :iu_pc_err_icachedir_parity => [:fupc, :iu_pc_err_icachedir_parity]
  port :iu_pc_err_icachedir_multihit => [:fupc, :iu_pc_err_icachedir_multihit]
  port :iu_pc_err_ierat_parity => [:fupc, :iu_pc_err_ierat_parity]
  port :iu_pc_err_ierat_multihit => [:fupc, :iu_pc_err_ierat_multihit]
  port :iu_pc_err_btb_parity => [:fupc, :iu_pc_err_btb_parity]
  port :iu_pc_err_cpArray_parity => [:fupc, :iu_pc_err_cpArray_parity]
  port :iu_pc_err_ucode_illegal => [:fupc, :iu_pc_err_ucode_illegal]
  port :iu_pc_err_mchk_disabled => [:fupc, :iu_pc_err_mchk_disabled]
  port :iu_pc_err_debug_event => [:fupc, :iu_pc_err_debug_event]
  port :lq_pc_err_dcache_parity => [:fupc, :lq_pc_err_dcache_parity]
  port :lq_pc_err_dcachedir_ldp_parity => [:fupc, :lq_pc_err_dcachedir_ldp_parity]
  port :lq_pc_err_dcachedir_stp_parity => [:fupc, :lq_pc_err_dcachedir_stp_parity]
  port :lq_pc_err_dcachedir_ldp_multihit => [:fupc, :lq_pc_err_dcachedir_ldp_multihit]
  port :lq_pc_err_dcachedir_stp_multihit => [:fupc, :lq_pc_err_dcachedir_stp_multihit]
  port :lq_pc_err_derat_parity => [:fupc, :lq_pc_err_derat_parity]
  port :lq_pc_err_derat_multihit => [:fupc, :lq_pc_err_derat_multihit]
  port :lq_pc_err_l2intrf_ecc => [:fupc, :lq_pc_err_l2intrf_ecc]
  port :lq_pc_err_l2intrf_ue => [:fupc, :lq_pc_err_l2intrf_ue]
  port :lq_pc_err_invld_reld => [:fupc, :lq_pc_err_invld_reld]
  port :lq_pc_err_l2credit_overrun => [:fupc, :lq_pc_err_l2credit_overrun]
  port :lq_pc_err_regfile_parity => [:fupc, :lq_pc_err_regfile_parity]
  port :lq_pc_err_regfile_ue => [:fupc, :lq_pc_err_regfile_ue]
  port :lq_pc_err_prefetcher_parity => [:fupc, :lq_pc_err_prefetcher_parity]
  port :lq_pc_err_relq_parity => [:fupc, :lq_pc_err_relq_parity]
  port :mm_pc_tlb_par_err_ored => [:fupc, :mm_pc_err_tlb_parity]
  port :mm_pc_tlb_multihit_err_ored => [:fupc, :mm_pc_err_tlb_multihit]
  port :mm_pc_lru_par_err_ored => [:fupc, :mm_pc_err_tlb_lru_parity]
  port :mm_pc_local_snoop_reject_ored => [:fupc, :mm_pc_err_local_snoop_reject]
  port :xu_pc_err_sprg_ecc => [:fupc, :xu_pc_err_sprg_ecc]
  port :xu_pc_err_sprg_ue => [:fupc, :xu_pc_err_sprg_ue]
  port :xu_pc_err_regfile_parity => [:fupc, :xu_pc_err_regfile_parity]
  port :xu_pc_err_regfile_ue => [:fupc, :xu_pc_err_regfile_ue]
  port :xu_pc_err_llbust_attempt => [:fupc, :xu_pc_err_llbust_attempt]
  port :xu_pc_err_llbust_failed => [:fupc, :xu_pc_err_llbust_failed]
  port :xu_pc_err_wdt_reset => [:fupc, :xu_pc_err_wdt_reset]
  port [:fupc, :pc_iu_inj_icache_parity] => :pc_iu_inj_icache_parity
  port [:fupc, :pc_iu_inj_icachedir_parity] => :pc_iu_inj_icachedir_parity
  port [:fupc, :pc_iu_inj_icachedir_multihit] => :pc_iu_inj_icachedir_multihit
  port [:fupc, :pc_iu_inj_cpArray_parity] => :pc_iu_inj_cpArray_parity
  port [:fupc, :pc_lq_inj_dcache_parity] => :pc_lq_inj_dcache_parity
  port [:fupc, :pc_lq_inj_dcachedir_ldp_parity] => :pc_lq_inj_dcachedir_ldp_parity
  port [:fupc, :pc_lq_inj_dcachedir_stp_parity] => :pc_lq_inj_dcachedir_stp_parity
  port [:fupc, :pc_lq_inj_dcachedir_ldp_multihit] => :pc_lq_inj_dcachedir_ldp_multihit
  port [:fupc, :pc_lq_inj_dcachedir_stp_multihit] => :pc_lq_inj_dcachedir_stp_multihit
  port [:fupc, :pc_lq_inj_prefetcher_parity] => :pc_lq_inj_prefetcher_parity
  port [:fupc, :pc_lq_inj_regfile_parity] => :pc_lq_inj_regfile_parity
  port [:fupc, :pc_lq_inj_relq_parity] => :pc_lq_inj_relq_parity
  port [:fupc, :pc_fx0_inj_regfile_parity] => :pc_fx0_inj_regfile_parity
  port [:fupc, :pc_fx1_inj_regfile_parity] => :pc_fx1_inj_regfile_parity
  port [:fupc, :pc_xu_inj_sprg_ecc] => :pc_xu_inj_sprg_ecc
  port [:fupc, :pc_xu_inj_llbust_attempt] => :pc_xu_inj_llbust_attempt
  port [:fupc, :pc_xu_inj_llbust_failed] => :pc_xu_inj_llbust_failed
  port :iu_pc_quiesce => [:fupc, :iu_pc_quiesce]
  port :iu_pc_icache_quiesce => [:fupc, :iu_pc_icache_quiesce]
  port :lq_pc_ldq_quiesce => [:fupc, :lq_pc_ldq_quiesce]
  port :lq_pc_stq_quiesce => [:fupc, :lq_pc_stq_quiesce]
  port :lq_pc_pfetch_quiesce => [:fupc, :lq_pc_pfetch_quiesce]
  port :mm_pc_tlb_req_quiesce => [:fupc, :mm_pc_tlb_req_quiesce]
  port :mm_pc_tlb_ctl_quiesce => [:fupc, :mm_pc_tlb_ctl_quiesce]
  port :mm_pc_htw_quiesce => [:fupc, :mm_pc_htw_quiesce]
  port :mm_pc_inval_quiesce => [:fupc, :mm_pc_inval_quiesce]
  port :iu_pc_fx0_credit_ok => [:fupc, :iu_pc_fx0_credit_ok]
  port :iu_pc_fx1_credit_ok => [:fupc, :iu_pc_fx1_credit_ok]
  port :iu_pc_axu0_credit_ok => [:fupc, :iu_pc_axu0_credit_ok]
  port :iu_pc_axu1_credit_ok => [:fupc, :iu_pc_axu1_credit_ok]
  port :iu_pc_lq_credit_ok => [:fupc, :iu_pc_lq_credit_ok]
  port :iu_pc_sq_credit_ok => [:fupc, :iu_pc_sq_credit_ok]
  port [:fupc, :pc_iu_ram_instr] => :pc_iu_ram_instr
  port [:fupc, :pc_iu_ram_instr_ext] => :pc_iu_ram_instr_ext
  port [:fupc, :pc_iu_ram_active] => :pc_iu_ram_active
  port [:fupc, :pc_iu_ram_issue] => :pc_iu_ram_issue
  port :iu_pc_ram_done => [:fupc, :iu_pc_ram_done]
  port :iu_pc_ram_interrupt => [:fupc, :iu_pc_ram_interrupt]
  port :iu_pc_ram_unsupported => [:fupc, :iu_pc_ram_unsupported]
  port [:fupc, :pc_xu_ram_active] => :pc_xu_ram_active
  port :xu_pc_ram_data_val => [:fupc, :xu_pc_ram_data_val]
  port :xu_pc_ram_data => [:fupc, :xu_pc_ram_data]
  port [:fupc, :pc_lq_ram_active] => :pc_lq_ram_active
  port :lq_pc_ram_data_val => [:fupc, :lq_pc_ram_data_val]
  port :lq_pc_ram_data => [:fupc, :lq_pc_ram_data]
  port [:fupc, :pc_xu_msrovride_enab] => :pc_xu_msrovride_enab
  port [:fupc, :pc_xu_msrovride_pr] => :pc_xu_msrovride_pr
  port [:fupc, :pc_xu_msrovride_gs] => :pc_xu_msrovride_gs
  port [:fupc, :pc_xu_msrovride_de] => :pc_xu_msrovride_de
  port [:fupc, :pc_iu_ram_flush_thread] => :pc_iu_ram_flush_thread
  port :rp_pc_debug_stop_q => [:fupc, :an_ac_debug_stop]
  port :xu_pc_running => [:fupc, :xu_pc_running]
  port :iu_pc_stop_dbg_event => [:fupc, :iu_pc_stop_dbg_event]
  port :xu_pc_stop_dnh_instr => [:fupc, :xu_pc_stop_dnh_instr]
  port :iu_pc_step_done => [:fupc, :iu_pc_step_done]
  port [:fupc, :pc_iu_stop] => :pc_iu_stop
  port [:fupc, :pc_iu_step] => :pc_iu_step
  port [:fupc, :pc_xu_extirpts_dis_on_stop] => :pc_xu_extirpts_dis_on_stop
  port [:fupc, :pc_xu_timebase_dis_on_stop] => :pc_xu_timebase_dis_on_stop
  port [:fupc, :pc_xu_decrem_dis_on_stop] => :pc_xu_decrem_dis_on_stop
  port [:fupc, :pc_iu_dbg_action] => :pc_iu_dbg_action_int
  port [:fupc, :pc_iu_spr_dbcr0_edm] => :pc_iu_spr_dbcr0_edm
  port [:fupc, :pc_xu_spr_dbcr0_edm] => :pc_xu_spr_dbcr0_edm
  port [:fupc, :pc_iu_trace_bus_enable] => :pc_iu_trace_bus_enable
  port [:fupc, :pc_rv_trace_bus_enable] => :pc_rv_trace_bus_enable
  port [:fupc, :pc_mm_trace_bus_enable] => :pc_mm_trace_bus_enable
  port [:fupc, :pc_xu_trace_bus_enable] => :pc_xu_trace_bus_enable
  port [:fupc, :pc_lq_trace_bus_enable] => :pc_lq_trace_bus_enable
  port [:fupc, :pc_iu_debug_mux1_ctrls] => :pc_iu_debug_mux1_ctrls
  port [:fupc, :pc_iu_debug_mux2_ctrls] => :pc_iu_debug_mux2_ctrls
  port [:fupc, :pc_rv_debug_mux_ctrls] => :pc_rv_debug_mux_ctrls
  port [:fupc, :pc_mm_debug_mux_ctrls] => :pc_mm_debug_mux_ctrls
  port [:fupc, :pc_xu_debug_mux_ctrls] => :pc_xu_debug_mux_ctrls
  port [:fupc, :pc_lq_debug_mux1_ctrls] => :pc_lq_debug_mux1_ctrls
  port [:fupc, :pc_lq_debug_mux2_ctrls] => :pc_lq_debug_mux2_ctrls
  port [:fupc, :pc_rv_event_mux_ctrls] => :pc_rv_event_mux_ctrls
  port [:fupc, :pc_iu_event_bus_enable] => :pc_iu_event_bus_enable
  port [:fupc, :pc_rv_event_bus_enable] => :pc_rv_event_bus_enable
  port [:fupc, :pc_mm_event_bus_enable] => :pc_mm_event_bus_enable
  port [:fupc, :pc_xu_event_bus_enable] => :pc_xu_event_bus_enable
  port [:fupc, :pc_lq_event_bus_enable] => :pc_lq_event_bus_enable
  port [:fupc, :pc_iu_event_count_mode] => :pc_iu_event_count_mode
  port [:fupc, :pc_rv_event_count_mode] => :pc_rv_event_count_mode
  port [:fupc, :pc_mm_event_count_mode] => :pc_mm_event_count_mode
  port [:fupc, :pc_xu_event_count_mode] => :pc_xu_event_count_mode
  port [:fupc, :pc_lq_event_count_mode] => :pc_lq_event_count_mode
  port [:fupc, :pc_iu_instr_trace_mode] => :pc_iu_instr_trace_mode
  port [:fupc, :pc_iu_instr_trace_tid] => :fupc_pc_iu_instr_trace_tid
  port [:fupc, :pc_lq_instr_trace_mode] => :pc_lq_instr_trace_mode
  port [:fupc, :pc_lq_instr_trace_tid] => :fupc_pc_lq_instr_trace_tid
  port [:fupc, :pc_xu_instr_trace_mode] => :pc_xu_instr_trace_mode
  port [:fupc, :pc_xu_instr_trace_tid] => :fupc_pc_xu_instr_trace_tid
  port :xu_pc_perfmon_alert => [:fupc, :xu_pc_perfmon_alert]
  port [:fupc, :pc_xu_spr_cesr1_pmae] => :pc_xu_spr_cesr1_pmae
  port [:fupc, :pc_lq_event_bus_seldbghi] => :pc_lq_event_bus_seldbghi
  port [:fupc, :pc_lq_event_bus_seldbglo] => :pc_lq_event_bus_seldbglo
  port [:fupc, :pc_lq_init_reset] => :pc_lq_init_reset
  port [:fupc, :pc_iu_init_reset] => :pc_iu_init_reset
  port [:fupc, :ac_an_pm_thread_running] => :pc_rp_pm_thread_running
  port :rp_pc_pm_thread_stop_q => [:fupc, :an_ac_pm_thread_stop]
  port :rp_pc_pm_fetch_halt_q => [:fupc, :an_ac_pm_fetch_halt]
  port [:fupc, :pc_iu_pm_fetch_halt] => :pc_iu_pm_fetch_halt
  port [:fupc, :ac_an_power_managed] => :pc_rp_power_managed
  port [:fupc, :ac_an_rvwinkle_mode] => :pc_rp_rvwinkle_mode
  port [:fupc, :pc_xu_pm_hold_thread] => :pc_xu_pm_hold_thread
  port :xu_pc_spr_ccr0_pme => [:fupc, :xu_pc_spr_ccr0_pme]
  port :xu_pc_spr_ccr0_we => [:fupc, :xu_pc_spr_ccr0_we]
  port :an_ac_gsd_test_enable_dc => [:fupc, :an_ac_gsd_test_enable_dc]
  port :an_ac_gsd_test_acmode_dc => [:fupc, :an_ac_gsd_test_acmode_dc]
  port :an_ac_ccflush_dc => [:fupc, :an_ac_ccflush_dc]
  port :an_ac_ccenable_dc => [:fupc, :an_ac_ccenable_dc]
  port :an_ac_lbist_en_dc => [:fupc, :an_ac_lbist_en_dc]
  port :an_ac_lbist_ip_dc => [:fupc, :an_ac_lbist_ip_dc]
  port :an_ac_lbist_ac_mode_dc => [:fupc, :an_ac_lbist_ac_mode_dc]
  port :an_ac_scan_diag_dc => [:fupc, :an_ac_scan_diag_dc]
  port :an_ac_scan_dis_dc_b => [:fupc, :an_ac_scan_dis_dc_b]
  port :rp_pc_rtim_sl_thold_7 => [:fupc, :an_ac_rtim_sl_thold_7]
  port :rp_pc_func_sl_thold_7 => [:fupc, :an_ac_func_sl_thold_7]
  port :rp_pc_func_nsl_thold_7 => [:fupc, :an_ac_func_nsl_thold_7]
  port :rp_pc_ary_nsl_thold_7 => [:fupc, :an_ac_ary_nsl_thold_7]
  port :rp_pc_sg_7 => [:fupc, :an_ac_sg_7]
  port :rp_pc_fce_7 => [:fupc, :an_ac_fce_7]
  port :an_ac_scan_type_dc => [:fupc, :an_ac_scan_type_dc]
  port [:fupc, :pc_rp_ccflush_out_dc] => :pc_rp_ccflush_out_dc
  port [:fupc, :pc_rp_gptr_sl_thold_4] => :pc_rp_gptr_sl_thold_4
  port [:fupc, :pc_rp_time_sl_thold_4] => :pc_rp_time_sl_thold_4
  port [:fupc, :pc_rp_repr_sl_thold_4] => :pc_rp_repr_sl_thold_4
  port [:fupc, :pc_rp_abst_sl_thold_4] => :pc_rp_abst_sl_thold_4
  port [:fupc, :pc_rp_abst_slp_sl_thold_4] => :pc_rp_abst_slp_sl_thold_4
  port [:fupc, :pc_rp_regf_sl_thold_4] => :pc_rp_regf_sl_thold_4
  port [:fupc, :pc_rp_regf_slp_sl_thold_4] => :pc_rp_regf_slp_sl_thold_4
  port [:fupc, :pc_rp_func_sl_thold_4] => :pc_rp_func_sl_thold_4
  port [:fupc, :pc_rp_func_slp_sl_thold_4] => :pc_rp_func_slp_sl_thold_4
  port [:fupc, :pc_rp_cfg_sl_thold_4] => :pc_rp_cfg_sl_thold_4
  port [:fupc, :pc_rp_cfg_slp_sl_thold_4] => :pc_rp_cfg_slp_sl_thold_4
  port [:fupc, :pc_rp_func_nsl_thold_4] => :pc_rp_func_nsl_thold_4
  port [:fupc, :pc_rp_func_slp_nsl_thold_4] => :pc_rp_func_slp_nsl_thold_4
  port [:fupc, :pc_rp_ary_nsl_thold_4] => :pc_rp_ary_nsl_thold_4
  port [:fupc, :pc_rp_ary_slp_nsl_thold_4] => :pc_rp_ary_slp_nsl_thold_4
  port [:fupc, :pc_rp_rtim_sl_thold_4] => :pc_rp_rtim_sl_thold_4
  port [:fupc, :pc_rp_sg_4] => :pc_rp_sg_4
  port [:fupc, :pc_rp_fce_4] => :pc_rp_fce_4

  instance :perv_rp, CPervRp
  port :clk => [:perv_rp, :clk]
  port :rst => [:perv_rp, :rst]
  port :an_ac_ccflush_dc => [:perv_rp, :an_ac_ccflush_dc]
  port :an_ac_rtim_sl_thold_8 => [:perv_rp, :rtim_sl_thold_8]
  port :an_ac_func_sl_thold_8 => [:perv_rp, :func_sl_thold_8]
  port :an_ac_func_nsl_thold_8 => [:perv_rp, :func_nsl_thold_8]
  port :an_ac_ary_nsl_thold_8 => [:perv_rp, :ary_nsl_thold_8]
  port :an_ac_sg_8 => [:perv_rp, :sg_8]
  port :an_ac_fce_8 => [:perv_rp, :fce_8]
  port [:perv_rp, :rtim_sl_thold_7] => :rp_pc_rtim_sl_thold_7
  port [:perv_rp, :func_sl_thold_7] => :rp_pc_func_sl_thold_7
  port [:perv_rp, :func_nsl_thold_7] => :rp_pc_func_nsl_thold_7
  port [:perv_rp, :ary_nsl_thold_7] => :rp_pc_ary_nsl_thold_7
  port [:perv_rp, :sg_7] => :rp_pc_sg_7
  port [:perv_rp, :fce_7] => :rp_pc_fce_7
  port :pc_rp_ccflush_out_dc => [:perv_rp, :pc_rp_ccflush_out_dc]
  port :pc_rp_gptr_sl_thold_4 => [:perv_rp, :pc_rp_gptr_sl_thold_4]
  port :pc_rp_time_sl_thold_4 => [:perv_rp, :pc_rp_time_sl_thold_4]
  port :pc_rp_repr_sl_thold_4 => [:perv_rp, :pc_rp_repr_sl_thold_4]
  port :pc_rp_abst_sl_thold_4 => [:perv_rp, :pc_rp_abst_sl_thold_4]
  port :pc_rp_abst_slp_sl_thold_4 => [:perv_rp, :pc_rp_abst_slp_sl_thold_4]
  port :pc_rp_regf_sl_thold_4 => [:perv_rp, :pc_rp_regf_sl_thold_4]
  port :pc_rp_regf_slp_sl_thold_4 => [:perv_rp, :pc_rp_regf_slp_sl_thold_4]
  port :pc_rp_func_sl_thold_4 => [:perv_rp, :pc_rp_func_sl_thold_4]
  port :pc_rp_func_slp_sl_thold_4 => [:perv_rp, :pc_rp_func_slp_sl_thold_4]
  port :pc_rp_cfg_sl_thold_4 => [:perv_rp, :pc_rp_cfg_sl_thold_4]
  port :pc_rp_cfg_slp_sl_thold_4 => [:perv_rp, :pc_rp_cfg_slp_sl_thold_4]
  port :pc_rp_func_nsl_thold_4 => [:perv_rp, :pc_rp_func_nsl_thold_4]
  port :pc_rp_func_slp_nsl_thold_4 => [:perv_rp, :pc_rp_func_slp_nsl_thold_4]
  port :pc_rp_ary_nsl_thold_4 => [:perv_rp, :pc_rp_ary_nsl_thold_4]
  port :pc_rp_ary_slp_nsl_thold_4 => [:perv_rp, :pc_rp_ary_slp_nsl_thold_4]
  port :pc_rp_rtim_sl_thold_4 => [:perv_rp, :pc_rp_rtim_sl_thold_4]
  port :pc_rp_sg_4 => [:perv_rp, :pc_rp_sg_4]
  port :pc_rp_fce_4 => [:perv_rp, :pc_rp_fce_4]
  port [:perv_rp, :rp_iu_ccflush_dc] => :rp_iu_ccflush_dc
  port [:perv_rp, :rp_iu_gptr_sl_thold_3] => :rp_iu_gptr_sl_thold_3
  port [:perv_rp, :rp_iu_time_sl_thold_3] => :rp_iu_time_sl_thold_3
  port [:perv_rp, :rp_iu_repr_sl_thold_3] => :rp_iu_repr_sl_thold_3
  port [:perv_rp, :rp_iu_abst_sl_thold_3] => :rp_iu_abst_sl_thold_3
  port [:perv_rp, :rp_iu_abst_slp_sl_thold_3] => :rp_iu_abst_slp_sl_thold_3
  port [:perv_rp, :rp_iu_regf_slp_sl_thold_3] => :rp_iu_regf_slp_sl_thold_3
  port [:perv_rp, :rp_iu_func_sl_thold_3] => :rp_iu_func_sl_thold_3
  port [:perv_rp, :rp_iu_func_slp_sl_thold_3] => :rp_iu_func_slp_sl_thold_3
  port [:perv_rp, :rp_iu_cfg_sl_thold_3] => :rp_iu_cfg_sl_thold_3
  port [:perv_rp, :rp_iu_cfg_slp_sl_thold_3] => :rp_iu_cfg_slp_sl_thold_3
  port [:perv_rp, :rp_iu_func_nsl_thold_3] => :rp_iu_func_nsl_thold_3
  port [:perv_rp, :rp_iu_func_slp_nsl_thold_3] => :rp_iu_func_slp_nsl_thold_3
  port [:perv_rp, :rp_iu_ary_nsl_thold_3] => :rp_iu_ary_nsl_thold_3
  port [:perv_rp, :rp_iu_ary_slp_nsl_thold_3] => :rp_iu_ary_slp_nsl_thold_3
  port [:perv_rp, :rp_iu_sg_3] => :rp_iu_sg_3
  port [:perv_rp, :rp_iu_fce_3] => :rp_iu_fce_3
  port [:perv_rp, :rp_rv_ccflush_dc] => :rp_rv_ccflush_dc
  port [:perv_rp, :rp_rv_gptr_sl_thold_3] => :rp_rv_gptr_sl_thold_3
  port [:perv_rp, :rp_rv_time_sl_thold_3] => :rp_rv_time_sl_thold_3
  port [:perv_rp, :rp_rv_repr_sl_thold_3] => :rp_rv_repr_sl_thold_3
  port [:perv_rp, :rp_rv_abst_sl_thold_3] => :rp_rv_abst_sl_thold_3
  port [:perv_rp, :rp_rv_abst_slp_sl_thold_3] => :rp_rv_abst_slp_sl_thold_3
  port [:perv_rp, :rp_rv_func_sl_thold_3] => :rp_rv_func_sl_thold_3
  port [:perv_rp, :rp_rv_func_slp_sl_thold_3] => :rp_rv_func_slp_sl_thold_3
  port [:perv_rp, :rp_rv_cfg_sl_thold_3] => :rp_rv_cfg_sl_thold_3
  port [:perv_rp, :rp_rv_cfg_slp_sl_thold_3] => :rp_rv_cfg_slp_sl_thold_3
  port [:perv_rp, :rp_rv_func_nsl_thold_3] => :rp_rv_func_nsl_thold_3
  port [:perv_rp, :rp_rv_func_slp_nsl_thold_3] => :rp_rv_func_slp_nsl_thold_3
  port [:perv_rp, :rp_rv_ary_nsl_thold_3] => :rp_rv_ary_nsl_thold_3
  port [:perv_rp, :rp_rv_ary_slp_nsl_thold_3] => :rp_rv_ary_slp_nsl_thold_3
  port [:perv_rp, :rp_rv_sg_3] => :rp_rv_sg_3
  port [:perv_rp, :rp_rv_fce_3] => :rp_rv_fce_3
  port [:perv_rp, :rp_xu_ccflush_dc] => :rp_xu_ccflush_dc
  port [:perv_rp, :rp_xu_gptr_sl_thold_3] => :rp_xu_gptr_sl_thold_3
  port [:perv_rp, :rp_xu_time_sl_thold_3] => :rp_xu_time_sl_thold_3
  port [:perv_rp, :rp_xu_repr_sl_thold_3] => :rp_xu_repr_sl_thold_3
  port [:perv_rp, :rp_xu_abst_sl_thold_3] => :rp_xu_abst_sl_thold_3
  port [:perv_rp, :rp_xu_abst_slp_sl_thold_3] => :rp_xu_abst_slp_sl_thold_3
  port [:perv_rp, :rp_xu_regf_slp_sl_thold_3] => :rp_xu_regf_slp_sl_thold_3
  port [:perv_rp, :rp_xu_func_sl_thold_3] => :rp_xu_func_sl_thold_3
  port [:perv_rp, :rp_xu_func_slp_sl_thold_3] => :rp_xu_func_slp_sl_thold_3
  port [:perv_rp, :rp_xu_cfg_sl_thold_3] => :rp_xu_cfg_sl_thold_3
  port [:perv_rp, :rp_xu_cfg_slp_sl_thold_3] => :rp_xu_cfg_slp_sl_thold_3
  port [:perv_rp, :rp_xu_func_nsl_thold_3] => :rp_xu_func_nsl_thold_3
  port [:perv_rp, :rp_xu_func_slp_nsl_thold_3] => :rp_xu_func_slp_nsl_thold_3
  port [:perv_rp, :rp_xu_ary_nsl_thold_3] => :rp_xu_ary_nsl_thold_3
  port [:perv_rp, :rp_xu_ary_slp_nsl_thold_3] => :rp_xu_ary_slp_nsl_thold_3
  port [:perv_rp, :rp_xu_sg_3] => :rp_xu_sg_3
  port [:perv_rp, :rp_xu_fce_3] => :rp_xu_fce_3
  port [:perv_rp, :rp_lq_ccflush_dc] => :rp_lq_ccflush_dc
  port [:perv_rp, :rp_lq_gptr_sl_thold_3] => :rp_lq_gptr_sl_thold_3
  port [:perv_rp, :rp_lq_time_sl_thold_3] => :rp_lq_time_sl_thold_3
  port [:perv_rp, :rp_lq_repr_sl_thold_3] => :rp_lq_repr_sl_thold_3
  port [:perv_rp, :rp_lq_abst_sl_thold_3] => :rp_lq_abst_sl_thold_3
  port [:perv_rp, :rp_lq_abst_slp_sl_thold_3] => :rp_lq_abst_slp_sl_thold_3
  port [:perv_rp, :rp_lq_regf_slp_sl_thold_3] => :rp_lq_regf_slp_sl_thold_3
  port [:perv_rp, :rp_lq_func_sl_thold_3] => :rp_lq_func_sl_thold_3
  port [:perv_rp, :rp_lq_func_slp_sl_thold_3] => :rp_lq_func_slp_sl_thold_3
  port [:perv_rp, :rp_lq_cfg_sl_thold_3] => :rp_lq_cfg_sl_thold_3
  port [:perv_rp, :rp_lq_cfg_slp_sl_thold_3] => :rp_lq_cfg_slp_sl_thold_3
  port [:perv_rp, :rp_lq_func_nsl_thold_3] => :rp_lq_func_nsl_thold_3
  port [:perv_rp, :rp_lq_func_slp_nsl_thold_3] => :rp_lq_func_slp_nsl_thold_3
  port [:perv_rp, :rp_lq_ary_nsl_thold_3] => :rp_lq_ary_nsl_thold_3
  port [:perv_rp, :rp_lq_ary_slp_nsl_thold_3] => :rp_lq_ary_slp_nsl_thold_3
  port [:perv_rp, :rp_lq_sg_3] => :rp_lq_sg_3
  port [:perv_rp, :rp_lq_fce_3] => :rp_lq_fce_3
  port [:perv_rp, :rp_mm_ccflush_dc] => :rp_mm_ccflush_dc
  port [:perv_rp, :rp_mm_gptr_sl_thold_3] => :rp_mm_gptr_sl_thold_3
  port [:perv_rp, :rp_mm_time_sl_thold_3] => :rp_mm_time_sl_thold_3
  port [:perv_rp, :rp_mm_repr_sl_thold_3] => :rp_mm_repr_sl_thold_3
  port [:perv_rp, :rp_mm_abst_sl_thold_3] => :rp_mm_abst_sl_thold_3
  port [:perv_rp, :rp_mm_abst_slp_sl_thold_3] => :rp_mm_abst_slp_sl_thold_3
  port [:perv_rp, :rp_mm_func_sl_thold_3] => :rp_mm_func_sl_thold_3
  port [:perv_rp, :rp_mm_func_slp_sl_thold_3] => :rp_mm_func_slp_sl_thold_3
  port [:perv_rp, :rp_mm_cfg_sl_thold_3] => :rp_mm_cfg_sl_thold_3
  port [:perv_rp, :rp_mm_cfg_slp_sl_thold_3] => :rp_mm_cfg_slp_sl_thold_3
  port [:perv_rp, :rp_mm_func_nsl_thold_3] => :rp_mm_func_nsl_thold_3
  port [:perv_rp, :rp_mm_func_slp_nsl_thold_3] => :rp_mm_func_slp_nsl_thold_3
  port [:perv_rp, :rp_mm_ary_nsl_thold_3] => :rp_mm_ary_nsl_thold_3
  port [:perv_rp, :rp_mm_ary_slp_nsl_thold_3] => :rp_mm_ary_slp_nsl_thold_3
  port [:perv_rp, :rp_mm_sg_3] => :rp_mm_sg_3
  port [:perv_rp, :rp_mm_fce_3] => :rp_mm_fce_3
  port :perv_rp_pc_bcfg_scan_in => [:perv_rp, :pc_bcfg_scan_in]
  port :perv_rp_pc_dcfg_scan_in => [:perv_rp, :pc_dcfg_scan_in]
  port :perv_rp_pc_bcfg_scan_out => [:perv_rp, :pc_bcfg_scan_out]
  port :perv_rp_pc_ccfg_scan_out => [:perv_rp, :pc_ccfg_scan_out]
  port :perv_rp_pc_dcfg_scan_out => [:perv_rp, :pc_dcfg_scan_out]
  port :perv_rp_pc_func_scan_in => [:perv_rp, :pc_func_scan_in]
  port :perv_rp_pc_func_scan_out => [:perv_rp, :pc_func_scan_out]
  port :perv_rp_fu_abst_scan_in => [:perv_rp, :fu_abst_scan_in]
  port :perv_rp_fu_abst_scan_out => [:perv_rp, :fu_abst_scan_out]
  port :perv_rp_fu_ccfg_scan_out => [:perv_rp, :fu_ccfg_scan_out]
  port :perv_rp_fu_bcfg_scan_out => [:perv_rp, :fu_bcfg_scan_out]
  port :perv_rp_fu_dcfg_scan_out => [:perv_rp, :fu_dcfg_scan_out]
  port :perv_rp_fu_func_scan_in => [:perv_rp, :fu_func_scan_in]
  port :perv_rp_fu_func_scan_out => [:perv_rp, :fu_func_scan_out]
  port :an_ac_scom_dch => [:perv_rp, :an_ac_scom_dch]
  port :an_ac_scom_cch => [:perv_rp, :an_ac_scom_cch]
  port :an_ac_checkstop => [:perv_rp, :an_ac_checkstop]
  port :an_ac_debug_stop => [:perv_rp, :an_ac_debug_stop]
  port :an_ac_pm_thread_stop => [:perv_rp, :an_ac_pm_thread_stop]
  port :an_ac_pm_fetch_halt => [:perv_rp, :an_ac_pm_fetch_halt]
  port [:perv_rp, :rp_pc_scom_dch_q] => :rp_pc_scom_dch_q
  port [:perv_rp, :rp_pc_scom_cch_q] => :rp_pc_scom_cch_q
  port [:perv_rp, :rp_pc_checkstop_q] => :rp_pc_checkstop_q
  port [:perv_rp, :rp_pc_debug_stop_q] => :rp_pc_debug_stop_q
  port [:perv_rp, :rp_pc_pm_thread_stop_q] => :rp_pc_pm_thread_stop_q
  port [:perv_rp, :rp_pc_pm_fetch_halt_q] => :rp_pc_pm_fetch_halt_q
  port :pc_rp_scom_dch => [:perv_rp, :pc_rp_scom_dch]
  port :pc_rp_scom_cch => [:perv_rp, :pc_rp_scom_cch]
  port :pc_rp_special_attn => [:perv_rp, :pc_rp_special_attn]
  port :pc_rp_checkstop => [:perv_rp, :pc_rp_checkstop]
  port :pc_rp_local_checkstop => [:perv_rp, :pc_rp_local_checkstop]
  port :pc_rp_recov_err => [:perv_rp, :pc_rp_recov_err]
  port :pc_rp_trace_error => [:perv_rp, :pc_rp_trace_error]
  port :pc_rp_pm_thread_running => [:perv_rp, :pc_rp_pm_thread_running]
  port :pc_rp_power_managed => [:perv_rp, :pc_rp_power_managed]
  port :pc_rp_rvwinkle_mode => [:perv_rp, :pc_rp_rvwinkle_mode]
  port :pc_rp_livelock_active => [:perv_rp, :pc_rp_livelock_active]
  port [:perv_rp, :ac_an_scom_dch_q] => :ac_an_scom_dch
  port [:perv_rp, :ac_an_scom_cch_q] => :ac_an_scom_cch
  port [:perv_rp, :ac_an_special_attn_q] => :ac_an_special_attn
  port [:perv_rp, :ac_an_checkstop_q] => :ac_an_checkstop
  port [:perv_rp, :ac_an_local_checkstop_q] => :ac_an_local_checkstop
  port [:perv_rp, :ac_an_recov_err_q] => :ac_an_recov_err
  port [:perv_rp, :ac_an_trace_error_q] => :ac_an_trace_error
  port [:perv_rp, :ac_an_pm_thread_running_q] => :ac_an_pm_thread_running
  port [:perv_rp, :ac_an_power_managed_q] => :ac_an_power_managed_int
  port [:perv_rp, :ac_an_rvwinkle_mode_q] => :ac_an_rvwinkle_mode
  port [:perv_rp, :ac_an_livelock_active_q] => :ac_an_livelock_active
  port :an_ac_scan_diag_dc => [:perv_rp, :scan_diag_dc]
  port :an_ac_scan_dis_dc_b => [:perv_rp, :scan_dis_dc_b]
  port :perv_rp_func_scan_in => [:perv_rp, :func_scan_in]
  port :perv_rp_gptr_scan_in => [:perv_rp, :gptr_scan_in]

  behavior do
    tidn <= lit(0, width: 64)
    tiup <= lit(0xffffffffffffffff, width: 64)
    spr_pvr_version_dc <= lit(76, width: 8)
    spr_pvr_revision_dc <= lit(1, width: 4)
    spr_pvr_revision_minor_dc <= lit(0, width: 4)
    ac_an_power_managed <= ac_an_power_managed_int
    xu_iu_hid_mmu_mode <= lit(1, width: 1)
    force_xhdl0 <= lit(0, width: 1)
    lq_rv_itag0_spec <= lit(0, width: 1)
    bx_xu_quiesce <= lit(1, width: 1)
    iu_lq_ls5_tlb_data <= lit(0, width: 64)
    lq_xu_ord_n_flush_req <= lit(0, width: 1)
    self.TEMP_rp_mm_func_sl_thold_3 <= rp_mm_func_sl_thold_3.replicate(2)
    self.TEMP_rp_mm_func_slp_sl_thold_3 <= rp_mm_func_slp_sl_thold_3.replicate(2)
    self.TEMP_rp_mm_sg_3 <= rp_mm_sg_3.replicate(2)
    lq_slowspr_val_in <= xu_slowspr_val_out
    lq_slowspr_rw_in <= xu_slowspr_rw_out
    lq_slowspr_etid_in <= xu_slowspr_etid_out
    lq_slowspr_addr_in <= xu_slowspr_addr_out
    lq_slowspr_data_in <= xu_slowspr_data_out
    lq_slowspr_done_in <= lit(0, width: 1)
    iu_slowspr_val_in <= lq_slowspr_val_out
    iu_slowspr_rw_in <= lq_slowspr_rw_out
    iu_slowspr_etid_in <= lq_slowspr_etid_out
    iu_slowspr_addr_in <= lq_slowspr_addr_out
    iu_slowspr_data_in <= lq_slowspr_data_out
    iu_slowspr_done_in <= lq_slowspr_done_out
    mm_slowspr_val_in <= iu_slowspr_val_out
    mm_slowspr_rw_in <= iu_slowspr_rw_out
    mm_slowspr_etid_in <= iu_slowspr_etid_out
    mm_slowspr_addr_in <= iu_slowspr_addr_out
    mm_slowspr_data_in <= iu_slowspr_data_out
    mm_slowspr_done_in <= iu_slowspr_done_out
    pc_slowspr_val_in <= mm_slowspr_val_out
    pc_slowspr_rw_in <= mm_slowspr_rw_out
    pc_slowspr_etid_in <= mm_slowspr_etid_out
    pc_slowspr_addr_in <= mm_slowspr_addr_out
    pc_slowspr_data_in <= mm_slowspr_data_out
    pc_slowspr_done_in <= mm_slowspr_done_out
    fu_slowspr_val_in <= pc_slowspr_val_out
    fu_slowspr_rw_in <= pc_slowspr_rw_out
    fu_slowspr_etid_in <= pc_slowspr_etid_out
    fu_slowspr_addr_in <= pc_slowspr_addr_out
    fu_slowspr_data_in <= pc_slowspr_data_out
    fu_slowspr_done_in <= pc_slowspr_done_out
    xu_slowspr_val_in <= fu_slowspr_val_out
    xu_slowspr_rw_in <= fu_slowspr_rw_out
    xu_slowspr_etid_in <= fu_slowspr_etid_out
    xu_slowspr_addr_in <= fu_slowspr_addr_out
    xu_slowspr_data_in <= fu_slowspr_data_out
    xu_slowspr_done_in <= fu_slowspr_done_out
    mm_debug_bus_in <= lit(0, width: 32)
    fu_debug_bus_in <= mm_debug_bus_out
    pc_debug_bus_in <= fu_debug_bus_out
    rv_debug_bus_in <= pc_debug_bus_out
    iu_debug_bus_in <= rv_debug_bus_out
    xu_debug_bus_in <= iu_debug_bus_out
    lq_debug_bus_in <= xu_debug_bus_out
    ac_an_debug_bus <= lq_debug_bus_out
    mm_coretrace_ctrls_in <= lit(0, width: 4)
    fu_coretrace_ctrls_in <= mm_coretrace_ctrls_out
    pc_coretrace_ctrls_in <= fu_coretrace_ctrls_out
    rv_coretrace_ctrls_in <= pc_coretrace_ctrls_out
    iu_coretrace_ctrls_in <= rv_coretrace_ctrls_out
    xu_coretrace_ctrls_in <= iu_coretrace_ctrls_out
    lq_coretrace_ctrls_in <= xu_coretrace_ctrls_out
    ac_an_coretrace_first_valid <= lq_coretrace_ctrls_out[3]
    ac_an_coretrace_valid <= lq_coretrace_ctrls_out[2]
    ac_an_coretrace_type <= lq_coretrace_ctrls_out[1..0]
    mm_event_bus_in <= lit(0, width: 4)
    fu_event_bus_in <= mm_event_bus_out
    rv_event_bus_in <= fu_event_bus_out
    xu_event_bus_in <= rv_event_bus_out
    lq_event_bus_in <= xu_event_bus_out
    iu_event_bus_in <= lq_event_bus_out
    ac_an_event_bus0 <= iu_event_bus0_out
    ac_an_event_bus1 <= iu_event_bus1_out
    iu_event_bus1_out <= lit(0, width: 4)
    xu_pc_err_regfile_parity <= lit(0, width: 1)
    xu_pc_err_regfile_ue <= lit(0, width: 1)
    lq_pc_err_regfile_parity <= lit(0, width: 1)
    lq_pc_err_regfile_ue <= lit(0, width: 1)
    iu_pc_err_cpArray_parity <= lit(0, width: 1)
    fx1_rv_hold_all <= lit(0, width: 1)
    mm_xu_local_snoop_reject <= reduce_or(mm_iu_local_snoop_reject)
    pc_iu_t0_dbg_action <= pc_iu_dbg_action_int
    mm_xu_t0_mmucr0_tlbsel <= mm_lq_t0_derat_mmucr0[15..14]
    iu_br_t0_flush_ifar <= cp_t0_flush_ifar[61..20]
    func_sl_thold_0_b <= (~rp_xu_func_sl_thold_3)
    func_slp_sl_thold_0_b <= (~rp_xu_func_slp_sl_thold_3)
    lq_rv_ord_complete <= lit(0, width: 1)
    rv_fx0_ex0_spec_flush <= lit(0, width: 1)
    rv_fx0_ex1_spec_flush <= lit(0, width: 1)
    rv_fx0_ex2_spec_flush <= lit(0, width: 1)
    rv_fx1_ex0_spec_flush <= lit(0, width: 1)
    rv_fx1_ex1_spec_flush <= lit(0, width: 1)
    rv_fx1_ex2_spec_flush <= lit(0, width: 1)
    iuq0_pc_iu_bolt_sl_thold_3 <= lit(0, width: 1)
    iuq0_clkoff_b <= lit(1, width: 1)
    iuq0_act_dis <= lit(0, width: 1)
    iuq0_d_mode <= lit(0, width: 1)
    iuq0_delay_lclkr <= lit(0, width: 1)
    iuq0_mpw1_b <= lit(0, width: 1)
    iuq0_mpw2_b <= lit(0, width: 1)
    iuq0_pc_iu_abist_dcomp_g6t_2r <= lit(0, width: 4)
    iuq0_pc_iu_abist_di_0 <= lit(0, width: 4)
    iuq0_pc_iu_abist_di_g6t_2r <= lit(0, width: 4)
    iuq0_pc_iu_abist_ena_dc <= lit(0, width: 1)
    iuq0_pc_iu_abist_g6t_bw <= lit(0, width: 2)
    iuq0_pc_iu_abist_g6t_r_wb <= lit(0, width: 1)
    iuq0_pc_iu_abist_g8t1p_renb_0 <= lit(0, width: 1)
    iuq0_pc_iu_abist_g8t_bw_0 <= lit(0, width: 1)
    iuq0_pc_iu_abist_g8t_bw_1 <= lit(0, width: 1)
    iuq0_pc_iu_abist_g8t_dcomp <= lit(0, width: 4)
    iuq0_pc_iu_abist_g8t_wenb <= lit(0, width: 1)
    iuq0_pc_iu_abist_raddr_0 <= lit(0, width: 9)
    iuq0_pc_iu_abist_raw_dc_b <= lit(0, width: 1)
    iuq0_pc_iu_abist_waddr_0 <= lit(0, width: 7)
    iuq0_pc_iu_abist_wl512_comp_ena <= lit(0, width: 1)
    iuq0_pc_iu_abist_wl128_comp_ena <= lit(0, width: 1)
    iuq0_an_ac_atpg_en_dc <= lit(0, width: 1)
    iuq0_an_ac_grffence_en_dc <= lit(0, width: 1)
    iuq0_pc_iu_bo_enable_3 <= lit(0, width: 1)
    iuq0_pc_iu_bo_reset <= lit(0, width: 1)
    iuq0_pc_iu_bo_unload <= lit(0, width: 1)
    iuq0_pc_iu_bo_repair <= lit(0, width: 1)
    iuq0_pc_iu_bo_shdata <= lit(0, width: 1)
    iuq0_pc_iu_bo_select <= lit(0, width: 5)
    iuq0_an_ac_back_inv_addr <= an_ac_back_inv_addr[41..6]
    iuq0_an_ac_back_inv_target <= an_ac_back_inv_target[4]
    xu0_clkoff_dc_b <= lit(1, width: 1)
    xu0_d_mode_dc <= lit(0, width: 1)
    xu0_delay_lclkr_dc <= lit(0, width: 1)
    xu0_mpw1_dc_b <= lit(0, width: 1)
    xu0_mpw2_dc_b <= lit(0, width: 1)
    xu0_func_sl_force <= lit(0, width: 1)
    xu0_scan_in <= lit(0, width: 1)
    xu0_rv_xu0_s3_fxu0_sel <= rv_fx0_ex0_s3_fx0_sel[9..0]
    xu0_rv_xu0_s3_fxu1_sel <= rv_fx0_ex0_s3_fx1_sel[4..0]
    xu0_rv_xu1_ex0_ucode <= rv_fx1_ex0_ucode[1]
    xu0_rv_xu1_s3_fxu0_sel <= rv_fx1_ex0_s3_fx0_sel[9..0]
    xu0_rv_xu1_s3_fxu1_sel <= rv_fx1_ex0_s3_fx1_sel[4..0]
    xu0_pc_xu_inj_wdt_reset <= lit(0, width: 1)
    xu0_bo_enable_2 <= lit(0, width: 1)
    xu0_pc_xu_bo_reset <= lit(0, width: 1)
    xu0_pc_xu_bo_unload <= lit(0, width: 1)
    xu0_pc_xu_bo_repair <= lit(0, width: 1)
    xu0_pc_xu_bo_shdata <= lit(0, width: 1)
    xu0_pc_xu_bo_select <= lit(0, width: 1)
    xu0_pc_xu_abist_ena_dc <= lit(0, width: 1)
    xu0_pc_xu_abist_g8t_wenb <= lit(0, width: 1)
    xu0_pc_xu_abist_waddr_0 <= lit(0, width: 6)
    xu0_pc_xu_abist_di_0 <= lit(0, width: 4)
    xu0_pc_xu_abist_g8t1p_renb_0 <= lit(0, width: 1)
    xu0_pc_xu_abist_raddr_0 <= lit(0, width: 6)
    xu0_pc_xu_abist_wl32_comp_ena <= lit(0, width: 1)
    xu0_pc_xu_abist_raw_dc_b <= lit(0, width: 1)
    xu0_pc_xu_abist_g8t_dcomp <= lit(0, width: 4)
    xu0_pc_xu_abist_g8t_bw_1 <= lit(0, width: 1)
    xu0_pc_xu_abist_g8t_bw_0 <= lit(0, width: 1)
    lq0_xu_lq_spr_ccr2_ap <= spr_ccr2_ap[3]
    lq0_xu_lq_spr_xucr0_clkg_ctl <= lit(0, width: 1)
    lq0_xu_lq_spr_xucr0_trace_um <= spr_xucr0_trace_um[3]
    lq0_rv_lq_ex0_ucode <= rv_lq_ex0_ucode[2..1]
    lq0_rv_lq_gpr_ex1_r0d <= rv_lq_gpr_ex1_r0d[71..8]
    lq0_rv_lq_gpr_ex1_r1d <= rv_lq_gpr_ex1_r1d[71..8]
    lq0_an_ac_coreid <= an_ac_coreid[1..0]
    lq0_an_ac_back_inv_target_bit1 <= an_ac_back_inv_target[3]
    lq0_an_ac_back_inv_target_bit3 <= an_ac_back_inv_target[1]
    lq0_an_ac_back_inv_target_bit4 <= an_ac_back_inv_target[0]
    lq0_pc_lq_bolt_sl_thold_3 <= lit(0, width: 1)
    lq0_pc_lq_abist_wl64_comp_ena <= lit(0, width: 1)
    lq0_pc_lq_abist_g8t_wenb <= lit(0, width: 1)
    lq0_pc_lq_abist_g8t1p_renb_0 <= lit(0, width: 1)
    lq0_pc_lq_abist_g8t_dcomp <= lit(0, width: 4)
    lq0_pc_lq_abist_g8t_bw_1 <= lit(0, width: 1)
    lq0_pc_lq_abist_g8t_bw_0 <= lit(0, width: 1)
    lq0_pc_lq_abist_di_0 <= lit(0, width: 4)
    lq0_pc_lq_abist_waddr_0 <= lit(0, width: 8)
    lq0_pc_lq_abist_ena_dc <= lit(0, width: 1)
    lq0_pc_lq_abist_raw_dc_b <= lit(0, width: 1)
    lq0_pc_lq_abist_g6t_bw <= lit(0, width: 2)
    lq0_pc_lq_abist_di_g6t_2r <= lit(0, width: 4)
    lq0_pc_lq_abist_wl256_comp_ena <= lit(0, width: 1)
    lq0_pc_lq_abist_dcomp_g6t_2r <= lit(0, width: 4)
    lq0_pc_lq_abist_raddr_0 <= lit(0, width: 8)
    lq0_pc_lq_abist_g6t_r_wb <= lit(0, width: 1)
    lq0_pc_lq_bo_enable_3 <= lit(0, width: 1)
    lq0_pc_lq_bo_unload <= lit(0, width: 1)
    lq0_pc_lq_bo_repair <= lit(0, width: 1)
    lq0_pc_lq_bo_reset <= lit(0, width: 1)
    lq0_pc_lq_bo_shdata <= lit(0, width: 1)
    lq0_pc_lq_bo_select <= lit(0, width: 14)
    lq0_an_ac_atpg_en_dc <= lit(0, width: 1)
    lq0_an_ac_grffence_en_dc <= lit(0, width: 1)
    lq0_gptr_scan_in <= lit(0, width: 1)
    lq0_abst_scan_in <= lit(0, width: 6)
    lq0_time_scan_in <= lit(0, width: 1)
    lq0_repr_scan_in <= lit(0, width: 1)
    lq0_regf_scan_in <= lit(0, width: 7)
    lq0_ccfg_scan_in <= lit(0, width: 1)
    mmu0_tc_ac_lbist_en_dc <= lit(0, width: 1)
    mmu0_pc_mm_abist_dcomp_g6t_2r <= lit(0, width: 4)
    mmu0_pc_mm_abist_di_0 <= lit(0, width: 4)
    mmu0_pc_mm_abist_di_g6t_2r <= lit(0, width: 4)
    mmu0_pc_mm_abist_ena_dc <= lit(0, width: 1)
    mmu0_pc_mm_abist_g6t_r_wb <= lit(0, width: 1)
    mmu0_pc_mm_abist_g8t1p_renb_0 <= lit(0, width: 1)
    mmu0_pc_mm_abist_g8t_bw_0 <= lit(0, width: 1)
    mmu0_pc_mm_abist_g8t_bw_1 <= lit(0, width: 1)
    mmu0_pc_mm_abist_g8t_dcomp <= lit(0, width: 4)
    mmu0_pc_mm_abist_g8t_wenb <= lit(0, width: 1)
    mmu0_pc_mm_abist_raddr_0 <= lit(0, width: 10)
    mmu0_pc_mm_abist_raw_dc_b <= lit(0, width: 1)
    mmu0_pc_mm_abist_waddr_0 <= lit(0, width: 10)
    mmu0_pc_mm_abist_wl128_comp_ena <= lit(0, width: 1)
    mmu0_pc_mm_bolt_sl_thold_3 <= lit(0, width: 1)
    mmu0_pc_mm_bo_enable_3 <= lit(0, width: 1)
    mmu0_pc_mm_bo_reset <= lit(0, width: 1)
    mmu0_pc_mm_bo_unload <= lit(0, width: 1)
    mmu0_pc_mm_bo_repair <= lit(0, width: 1)
    mmu0_pc_mm_bo_shdata <= lit(0, width: 1)
    mmu0_pc_mm_bo_select <= lit(0, width: 5)
    mmu0_iu_mm_ierat_flush <= lit(0, width: 1)
    mmu0_xu_mm_ierat_miss <= lit(1, width: 1)
    mmu0_xu_mm_ierat_flush <= lit(0, width: 1)
    mmu0_gptr_scan_in <= lit(0, width: 1)
    mmu0_time_scan_in <= lit(0, width: 1)
    mmu0_repr_scan_in <= lit(0, width: 1)
    mmu0_abst_scan_in <= lit(0, width: 2)
    mmu0_func_scan_in <= lit(0, width: 10)
    mmu0_bcfg_scan_in <= lit(0, width: 1)
    mmu0_ccfg_scan_in <= lit(0, width: 1)
    mmu0_dcfg_scan_in <= lit(0, width: 1)
    mmu0_an_ac_back_inv_target <= an_ac_back_inv_target[2]
    fupc_fu_gptr_scan_in <= lit(0, width: 1)
    fupc_fu_time_scan_in <= lit(0, width: 1)
    fupc_fu_repr_scan_in <= lit(0, width: 1)
    fupc_fu_bcfg_scan_in <= lit(0, width: 1)
    fupc_fu_ccfg_scan_in <= lit(0, width: 1)
    fupc_fu_dcfg_scan_in <= lit(0, width: 1)
    fupc_fu_func_scan_in <= lit(0, width: 4)
    fupc_fu_abst_scan_in <= lit(0, width: 1)
    fupc_pc_gptr_scan_in <= lit(0, width: 1)
    fupc_pc_ccfg_scan_in <= lit(0, width: 1)
    fupc_pc_bcfg_scan_in <= lit(0, width: 1)
    fupc_pc_dcfg_scan_in <= lit(0, width: 1)
    fupc_pc_func_scan_in <= lit(0, width: 2)
    fupc_lq_gpr_rel_wd <= xu_axu_lq_rel_wd[71..8]
    fupc_pc_fu_abist_di_0 <= lit(0, width: 4)
    fupc_pc_fu_abist_di_1 <= lit(0, width: 4)
    fupc_pc_fu_abist_ena_dc <= lit(0, width: 1)
    fupc_pc_fu_abist_grf_renb_0 <= lit(0, width: 1)
    fupc_pc_fu_abist_grf_renb_1 <= lit(0, width: 1)
    fupc_pc_fu_abist_grf_wenb_0 <= lit(0, width: 1)
    fupc_pc_fu_abist_grf_wenb_1 <= lit(0, width: 1)
    fupc_pc_fu_abist_raddr_0 <= lit(0, width: 10)
    fupc_pc_fu_abist_raddr_1 <= lit(0, width: 10)
    fupc_pc_fu_abist_raw_dc_b <= lit(0, width: 1)
    fupc_pc_fu_abist_waddr_0 <= lit(0, width: 10)
    fupc_pc_fu_abist_waddr_1 <= lit(0, width: 10)
    fupc_pc_fu_abist_wl144_comp_ena <= lit(0, width: 1)
    pc_lq_instr_trace_tid <= fupc_pc_lq_instr_trace_tid
    perv_rp_pc_bcfg_scan_in <= lit(0, width: 1)
    perv_rp_pc_dcfg_scan_in <= lit(0, width: 1)
    perv_rp_pc_bcfg_scan_out <= lit(0, width: 1)
    perv_rp_pc_ccfg_scan_out <= lit(0, width: 1)
    perv_rp_pc_dcfg_scan_out <= lit(0, width: 1)
    perv_rp_pc_func_scan_in <= lit(0, width: 2)
    perv_rp_pc_func_scan_out <= lit(0, width: 2)
    perv_rp_fu_abst_scan_in <= lit(0, width: 1)
    perv_rp_fu_abst_scan_out <= lit(0, width: 1)
    perv_rp_fu_ccfg_scan_out <= lit(0, width: 1)
    perv_rp_fu_bcfg_scan_out <= lit(0, width: 1)
    perv_rp_fu_dcfg_scan_out <= lit(0, width: 1)
    perv_rp_fu_func_scan_in <= lit(0, width: 4)
    perv_rp_fu_func_scan_out <= lit(0, width: 4)
    perv_rp_func_scan_in <= lit(0, width: 1)
    perv_rp_gptr_scan_in <= lit(0, width: 1)
    pc_xu_instr_trace_tid <= cat(fupc_pc_xu_instr_trace_tid, lit(0, width: 1))
    pc_iu_instr_trace_tid <= cat(fupc_pc_iu_instr_trace_tid, lit(0, width: 1))
    cp_axu_t1_i0_t1_p <= lit(0, width: 6)
    cp_axu_t1_i0_t1_t <= lit(0, width: 3)
    cp_axu_t1_i1_t1_p <= lit(0, width: 6)
    cp_axu_t1_i1_t1_t <= lit(0, width: 3)
    cp_t1_flush_itag <= lit(0, width: 7)
    cp_t1_next_itag <= lit(0, width: 7)
    rv_axu0_s1_t <= lit(0, width: 3)
    rv_axu0_s2_t <= lit(0, width: 3)
    rv_axu0_s3_t <= lit(0, width: 3)
    scan_in_ic <= lit(0, width: 1)
    scan_in_lq <= lit(0, width: 25)
    scan_in_rv <= lit(0, width: 1)
    scan_out <= lit(0, width: 1)
  end
end
